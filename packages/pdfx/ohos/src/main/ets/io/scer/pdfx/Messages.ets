/**
 * Copyright (c) 2024 Huawei Device Co., Ltd.
 * Licensed under the Apache License, Version 2.0 (the "License");
 * you may not use this file except in compliance with the License.
 * You may obtain a copy of the License at
 *
 *     http://www.apache.org/licenses/LICENSE-2.0
 *
 * Unless required by applicable law or agreed to in writing, software
 * distributed under the License is distributed on an "AS IS" BASIS,
 * WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
 * See the License for the specific language governing permissions and
 * limitations under the License.
 */

import { PlatformViewsController } from '@ohos/flutter_ohos';
import { FlutterPluginBinding } from '@ohos/flutter_ohos/src/main/ets/embedding/engine/plugins/FlutterPlugin';
import {
  GetPageMessage,
  GetPageReply,
  IdMessage,
  OpenDataMessage,
  OpenPathMessage,
  OpenReply,
  PdfxApi,
  RegisterTextureReply,
  RenderPageMessage,
  RenderPageReply,
  ResizeTextureMessage,
  Result,
  UnregisterTextureMessage,
  UpdateTextureMessage
} from './Pigeon';

import { PdfViewPlatformView } from './PdfxView'
import { common } from '@kit.AbilityKit';
import fs from '@ohos.file.fs';
import fileIo from '@ohos.file.fs';
import { BusinessError } from '@kit.BasicServicesKit';
import { randomFilename } from './utils/Random';
import { pdfService } from '@kit.PDFKit';
import { PageRepository } from './resources/PageRepository';
import { DocumentRepository } from './resources/DocumentRepository';
import { image } from '@kit.ImageKit';
import { TextureRegistry } from '@ohos/flutter_ohos';
import { Page } from './document/Page';
import { taskpool } from '@kit.ArkTS';

const TAG = "Messages";

// TaskPool 子线程渲染：加载 PDF → 渲染页面 → 保存图片文件，避免阻塞 UI 线程
@Concurrent
async function renderPdfPageInTaskPool(
  filePath: string,
  pageNumber: number,
  width: number,
  height: number,
  scale: number,
  outputDir: string,
  format: string,
  quality: number
): Promise<string> {
  const pdfDocument = new pdfService.PdfDocument();
  pdfDocument.loadDocument(filePath);

  const page = pdfDocument.getPage(pageNumber);
  const pdfMatrix = new pdfService.PdfMatrix();
  pdfMatrix.width = Math.ceil(width * scale);
  pdfMatrix.height = Math.ceil(height * scale);
  pdfMatrix.rotate = 0;

  const pixelMap = page.getCustomPagePixelMap(pdfMatrix, false, true);

  const tempFile = outputDir + "/" + Date.now() + "_" + Math.floor(Math.random() * 100000) + "." + format;
  const imagePacker = image.createImagePacker();
  const packOpts: image.PackingOption = {
    format: 'image/' + format,
    quality: quality
  };
  const file = fs.openSync(tempFile, fs.OpenMode.READ_WRITE | fs.OpenMode.CREATE);

  await imagePacker.packToFile(pixelMap, file.fd, packOpts);
  imagePacker.release();
  fs.closeSync(file);
  pixelMap.release();

  return tempFile;
}

export class Messages extends PdfxApi {
  private binding: FlutterPluginBinding;
  private documents: DocumentRepository;
  private pages: PageRepository;
  private platformViewController: PlatformViewsController | null;
  private textures: Map<number, number> = new Map();
  private platformViews: Map<number, PdfViewPlatformView> = new Map();
  private pixelMaps: Map<number, image.PixelMap> = new Map();
  private textureRegistry: TextureRegistry;

  constructor(binding: FlutterPluginBinding,
    documents: DocumentRepository,
    pages: PageRepository) {
    super();
    this.binding = binding;
    this.documents = documents;
    this.pages = pages;
    this.platformViewController = this.binding.getFlutterEngine().getPlatformViewsController();
    this.textureRegistry = this.binding.getTextureRegistry();
  }

  // 异步文档数据加载
  async openDocumentData(message: OpenDataMessage, result: Result<OpenReply>): Promise<void> {
    this.cleanAll();
    const resultResponse = new OpenReply();

    try {
      const data = message.getData();
      if (!data) {
        throw new Error('Document data is required');
      }

      // 异步文件写入
      const filePath = await this.writeDataToTempFileAsync(data);

      // 异步PDF文档加载
      const pdfDocument = await this.loadPdfDocumentAsync(filePath, message.getPassword());

      const document = this.documents.register(pdfDocument, filePath);
      resultResponse.id = document.Id();
      resultResponse.pagesCount = document.pageCount();
      result.success(resultResponse);
    } catch (e) {
      result.error(e);
    }
  }

  // 异步文件写入（支持大文件分块处理）
  private async writeDataToTempFileAsync(data: Uint8Array): Promise<string> {
    return new Promise((resolve, reject) => {
      const filePath = getContext(this).tempDir + '/' + randomFilename();
      const file = fs.openSync(filePath, fs.OpenMode.CREATE | fs.OpenMode.READ_WRITE);

      // 大文件分块写入
      const chunkSize = 1024 * 1024; // 1MB chunks
      let offset = 0;

      const writeChunk = () => {
        if (offset >= data.length) {
          fs.closeSync(file);
          resolve(filePath);
          return;
        }

        const chunk = data.slice(offset, Math.min(offset + chunkSize, data.length));

        // 使用setTimeout实现异步写入，避免阻塞UI
        setTimeout(() => {
          try {
            fs.writeSync(file.fd, chunk.buffer);
            offset += chunk.length;
            writeChunk();
          } catch (error) {
            fs.closeSync(file);
            reject(error);
          }
        }, 0);
      };

      writeChunk();
    });
  }

  // 异步PDF文档加载
  private async loadPdfDocumentAsync(filePath: string, password?: string): Promise<pdfService.PdfDocument> {
    return new Promise((resolve, reject) => {
      setTimeout(() => {
        try {
          const pdfDocument = new pdfService.PdfDocument();
          pdfDocument.loadDocument(filePath, password);
          resolve(pdfDocument);
        } catch (error) {
          reject(error);
        }
      }, 0);
    });
  }

  // 异步文件路径加载
  async openDocumentFile(message: OpenPathMessage, result: Result<OpenReply>): Promise<void> {
    this.cleanAll();
    const resultResponse = new OpenReply();

    try {
      const path = message.getPath();
      if (!path) {
        throw new Error('File path is required');
      }

      const pdfDocument = await this.loadPdfDocumentAsync(path, message.getPassword());

      const document = this.documents.register(pdfDocument, path);
      resultResponse.id = document.Id();
      resultResponse.pagesCount = document.pageCount();
      result.success(resultResponse);
    } catch (e) {
      result.error(e);
    }
  }

  // 异步资源文件加载
  async openDocumentAsset(message: OpenPathMessage, result: Result<OpenReply>): Promise<void> {
    this.cleanAll();
    const resultResponse: OpenReply = new OpenReply();

    try {
      const assetPath = message.getPath();
      if (!assetPath) {
        throw new Error('Asset path is required');
      }

      const path = await this.copyResourceFileAsync(assetPath);
      const pdfDocument = await this.loadPdfDocumentAsync(path, message.getPassword());
      const document = this.documents.register(pdfDocument, path);

      resultResponse.id = document.Id();
      resultResponse.pagesCount = document.pageCount();
      result.success(resultResponse);
    } catch (e) {
      result.error(e);
    }
  }

  // 异步资源文件复制
  private async copyResourceFileAsync(asset: string): Promise<string> {
    return new Promise((resolve, reject) => {
      setTimeout(() => {
        try {
          const filePath = this.copyResourceFile(asset);
          resolve(filePath);
        } catch (error) {
          reject(error);
        }
      }, 0);
    });
  }

  closeDocument(message: IdMessage): void {
    try {
      const id = message.getId();
      this.documents.close(id!!);
    } catch (e) {
      throw new Error();
    }
  }

  // 异步页面渲染：使用 TaskPool 在子线程执行，不阻塞 UI 线程
  async renderPage(message: RenderPageMessage, result: Result<RenderPageReply>): Promise<void> {
    const resultResponse = new RenderPageReply();
    const pageId = message.getPageId();
    const width = message.getWidth();
    const height = message.getHeight();
    const format = message.getFormat();
    const quality = message.getQuality();

    try {
      const page = this.pages.get(pageId);
      const documentId = page.documentId;
      const filePath = this.documents.get(documentId).getFilePath();
      const pageNumber = page.getPageNumber();

      const formatStr = (): string => {
        switch (format) {
          case 0: return 'jpeg';
          case 1: return 'png';
          case 2: return 'webp';
          default: return 'jpeg';
        }
      };

      const tempDir = getContext().tempDir + '/pdf_renderer_cache';
      if (!fs.accessSync(tempDir)) {
        fs.mkdirSync(tempDir);
      }

      const task = new taskpool.Task(renderPdfPageInTaskPool,
        filePath, pageNumber, width, height, 2.0,
        tempDir, formatStr(), quality);
      const imagePath = await taskpool.execute(task) as string;

      resultResponse.setPath(imagePath);
      resultResponse.setWidth(width);
      resultResponse.setHeight(height);
      result.success(resultResponse);
    } catch (e) {
      result.error(e);
    }
  }

  // 异步页面渲染
  private async renderPageAsync(page: Page, width: number, height: number): Promise<image.PixelMap> {
    return new Promise<image.PixelMap>((resolve, reject) => {
      setTimeout(() => {
        try {
          const pixelMap = page.render(width, height, 2.0);
          resolve(pixelMap);
        } catch (error) {  
          reject(error);
        }
      }, 0);
    });
  }

  // 异步图片保存
  private async savePixelMapAsync(pixelMap: image.PixelMap, format: number, quality: number): Promise<string> {
    return new Promise<string>((resolve, reject) => {
      const tempOutFileExtension = (): string => {
        switch (format) {
          case 0: return 'jpeg';
          case 1: return 'png';
          case 2: return 'webp';
          default: return 'jpeg';
        }
      };

      const tempDir = getContext().tempDir + '/pdf_renderer_cache';
      if (!fs.accessSync(tempDir)) {
        fs.mkdirSync(tempDir);
      }

      const imagePacker = image.createImagePacker();
      const packOpts: image.PackingOption = {
        format: 'image/' + tempOutFileExtension(),
        quality: quality
      };

      const tempFile = tempDir + "/" + randomFilename() + "." + tempOutFileExtension();
      const file = fs.openSync(tempFile, fs.OpenMode.READ_WRITE | fs.OpenMode.CREATE);

      imagePacker.packToFile(pixelMap, file.fd, packOpts)
        .then(() => {
          imagePacker.release(() => {
            fileIo.close(file.fd);
            resolve(file.path);
          });
        })
        .catch((err: BusinessError) => {
          reject(err);
        });
    });
  }

  // 进度回调通知
  private notifyProgress(stage: string, progress: number): void {
    // 可以通过Flutter通道发送进度更新
    console.info(`Progress: ${stage} - ${progress}%`);
    // TODO: 实现Flutter进度回调
  }

  closePage(message: IdMessage): void {
    try {
      const id = message.getId();
      this.pages.close(id);
    } catch (e) {
      throw new Error();
    }
  }

  getPage(message: GetPageMessage, result: Result<GetPageReply>): void {
    const resultResponse = new GetPageReply()
    try {
      const documentId = message.documentId!!;
      const pageNumber = message.pageNumber!!;

      if (message.autoCloseOhos!!) {
        const page = this.documents.get(documentId).openPage(pageNumber);
        resultResponse.width = page.getWidth();
        resultResponse.height = page.getHeight();

      } else {
        const pageRenderer = this.documents.get(documentId).openPage(pageNumber);
        const page = this.pages.register(documentId, pageRenderer);
        resultResponse.id = page.id;
        resultResponse.width = page.getWidth() + 0.1;
        resultResponse.height = page.getHeight() + 0.1;
      }
      result.success(resultResponse)
    } catch (e) {
      result.error(e)
    }
  }

  registerTexture(): RegisterTextureReply {
    const textureId = this.textureRegistry.getTextureId();
    const surfaceTexture = this.textureRegistry.registerTexture(textureId);

    this.textures.set(textureId, surfaceTexture.getSurfaceId());

    const platformView: PdfViewPlatformView = new PdfViewPlatformView();
    this.platformViews.set(textureId, platformView);

    return new RegisterTextureReply(textureId);
  }

  updateTexture(message: UpdateTextureMessage, result: Result<void>) {
    try {
      const textureId = message.getTextureId();
      const pageId = message.getPageId();
      const surfaceId = this.textures.get(textureId);

      let pixelMap = this.pixelMaps.get(textureId)
      if (pixelMap === undefined) {
        pixelMap = this.pages.get(pageId).render(message.getWidth(), message.getHeight(), 3.0);
        this.pixelMaps.set(textureId, pixelMap);
      }

      // 找到textureId对应的platformView
      let platformView = this.platformViews.get(textureId);
      platformView?.setPixelMap(pixelMap);
      this.platformViewController?.render(surfaceId, platformView,
        message.getWidth(),
        message.getHeight(),
        message.getSourceX(),
        message.getSourceY());
      result.success(undefined);
    } catch (e) {
      result.error(e);
    }
  }


  unregisterTexture(message: UnregisterTextureMessage): void {
    try {
      const textureId = message.getId();

      let surfaceId = this.textures.get(textureId);
      this.textures.delete(textureId);
      this.platformViews.delete(textureId);

      this.pixelMaps.get(textureId)?.release();
      this.pixelMaps.delete(textureId);

      this.platformViewController?.dispose(surfaceId);

      this.textureRegistry.unregisterTexture(textureId);

    } catch (e) {
      console.error(e)
    }
  }

  cleanAll() {
    this.textures.forEach((value, key) => {
      this.unregisterTexture((new UnregisterTextureMessage(key)))
    })
  }

  resizeTexture(message: ResizeTextureMessage, result: Result<void>): void {
    const texId = message.getTextureId();
    const width = message.getWidth();
    const height = message.getHeight();
    const tex = this.textures.get(texId);
    // todo:改变对应的纹理刷新宽高
    result.success()
  }

  openDataDocument() {

  }


  copyResourceFile(asset: string): string {
    let context = getContext() as common.UIAbilityContext;
    let dir = context.filesDir;
    let filePath = dir + '/' + asset.replace('/', '');
    let res = fs.accessSync(filePath);
    if (res) {
      console.info(TAG, "file exist 0");
    } else {
      console.info(TAG, "file not exist");
      let newAsset = "flutter_assets/" + asset;
      let content = context.resourceManager.getRawFileContentSync(newAsset);
      let fdSand = fs.openSync(filePath, fs.OpenMode.WRITE_ONLY | fs.OpenMode.CREATE | fs.OpenMode.TRUNC);
      fs.writeSync(fdSand.fd, content.buffer);
      fs.closeSync(fdSand.fd);
    }
    return filePath;
  }
}
