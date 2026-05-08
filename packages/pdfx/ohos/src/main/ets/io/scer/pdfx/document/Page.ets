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

import { pdfService } from '@kit.PDFKit';
import { image } from '@kit.ImageKit';
import { fileIo } from '@kit.CoreFileKit';  // 添加 fileIo 导入

class Data {
  readonly width: number;
  readonly height: number;
  readonly path: string;

  constructor(width: number, height: number, path: string) {
    this.width = width;
    this.height = height;
    this.path = path;
  }
}

export class Page {
  readonly id: string;
  private readonly _documentId: string;
  private readonly pageRenderer: pdfService.PdfPage;

  // 添加缺少的属性定义
  private cachedPixelMap: image.PixelMap | null = null;
  private tempFiles: string[] = [];
  private isClosed: boolean = false;

  constructor(id: string, documentId: string, pageRenderer: pdfService.PdfPage) {
    this.id = id;
    this._documentId = documentId;
    this.pageRenderer = pageRenderer;
  }

  public get documentId(): string {
    return this._documentId;
  }

  /** Page number in document (0-indexed) */
  public getPageNumber(): number {
    return this.pageRenderer.getIndex();
  }

  /** Page number in document */
  private getNumber(): number {
    return this.pageRenderer.getIndex();
  }

  public getWidth(): number {
    return this.pageRenderer.getWidth();
  }

  public getHeight(): number {
    return this.pageRenderer.getHeight();
  }

  public infoMap(): Map<string, Object> {
    const resultMap = new Map<string, Object>();
    resultMap.set('documentId', this._documentId);
    resultMap.set('id', this.id);
    resultMap.set('pageNumber', this.getNumber());
    resultMap.set('width', this.getWidth());
    resultMap.set('height', this.getHeight());
    return resultMap;
  }

  public close() {
    try {
      // 释放PixelMap资源
      if (this.cachedPixelMap) {
        this.cachedPixelMap.release();
        this.cachedPixelMap = null;
      }

      // 清理临时文件
      if (this.tempFiles && this.tempFiles.length > 0) {
        this.tempFiles.forEach((file: string) => {
          try {
            fileIo.unlinkSync(file);
          } catch (e) {  // 移除类型注解
            console.warn(`Failed to delete temp file: ${file}`);
          }
        });
        this.tempFiles = [];
      }

      // 标记为已关闭
      this.isClosed = true;
    } catch (error) {  // 移除类型注解
      console.error('Error closing page:', error);
    }
  }

  // 异步渲染方法
  async renderAsync(width: number, height: number, scale: number): Promise<image.PixelMap> {
    return new Promise((resolve, reject) => {
      setTimeout(() => {
        try {
          const pdfMatrix = new pdfService.PdfMatrix();
          pdfMatrix.width = Math.ceil(width * scale);
          pdfMatrix.height = Math.ceil(height * scale);
          pdfMatrix.rotate = 0;

          const pixelMap = this.pageRenderer.getCustomPagePixelMap(pdfMatrix, false, true);
          resolve(pixelMap);
        } catch (error) {
          reject(error);
        }
      }, 0);
    });
  }

  // 带进度回调的渲染方法
  async renderWithProgress(
    width: number,
    height: number,
    scale: number,
    progressCallback?: (progress: number) => void
  ): Promise<image.PixelMap> {
    return new Promise((resolve, reject) => {
      progressCallback?.(0);

      setTimeout(() => {
        try {
          progressCallback?.(50);

          const pdfMatrix = new pdfService.PdfMatrix();
          pdfMatrix.width = Math.ceil(width * scale);
          pdfMatrix.height = Math.ceil(height * scale);
          pdfMatrix.rotate = 0;

          const pixelMap = this.pageRenderer.getCustomPagePixelMap(pdfMatrix, false, true);

          progressCallback?.(100);
          resolve(pixelMap);
        } catch (error) {
          reject(error);
        }
      }, 0);
    });
  }

  // 同步渲染方法（保持向后兼容）
  render(width: number, height: number, scale: number): image.PixelMap {
    const pdfMatrix = new pdfService.PdfMatrix();
    pdfMatrix.width = Math.ceil(width * scale);
    pdfMatrix.height = Math.ceil(height * scale);
    pdfMatrix.rotate = 0;
    return this.pageRenderer.getCustomPagePixelMap(pdfMatrix, false, true);
  }
}

