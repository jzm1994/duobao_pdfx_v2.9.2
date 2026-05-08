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

import StandardMessageCodec from '@ohos/flutter_ohos/src/main/ets/plugin/common/StandardMessageCodec';
import { ByteBuffer } from '@ohos/flutter_ohos/src/main/ets/util/ByteBuffer';
import MessageCodec from '@ohos/flutter_ohos/src/main/ets/plugin/common/MessageCodec';
import { BinaryMessenger } from '@ohos/flutter_ohos/src/main/ets/plugin/common/BinaryMessenger';
import BasicMessageChannel, { Reply } from '@ohos/flutter_ohos/src/main/ets/plugin/common/BasicMessageChannel';


export class OpenDataMessage {
  private data: Uint8Array = new Uint8Array;

  setData(data: Uint8Array) {
    this.data = data;
  }

  getData(): Uint8Array {
    return this.data;
  }

  private passwordPdfx: string = "";

  setPassword(passwordPdfx: string) {
    this.passwordPdfx = passwordPdfx;
  }

  getPassword(): string {
    return this.passwordPdfx;
  }

  public static Builder(): OpenDataMessageBuilder {
    const builder: OpenDataMessageBuilder = {
      data: new Uint8Array,
      setData(data: Uint8Array): OpenDataMessageBuilder {
        builder.data = data;
        return builder;
      },

      build(): OpenDataMessage {
        const pigeonReturn = new OpenDataMessage();
        pigeonReturn.setData(builder.data);
        return pigeonReturn;
      }
    };
    return builder;
  }

  private constructor() {
  }


  toMap(): Map<string, Object> {
    const toMapResult = new Map<string, Object>();
    toMapResult.set("data", this.data);
    return toMapResult;
  }

  static fromMap(map: Map<String, Object>): OpenDataMessage {

    const pigeonResult = new OpenDataMessage();
    const data = map.get("data") as Uint8Array;
    pigeonResult.setData(data);
    return pigeonResult;
  }
}

interface OpenDataMessageBuilder {
  data: Uint8Array;
  setData: (data: Uint8Array) => OpenDataMessageBuilder;
  build: () => OpenDataMessage;
}

export class OpenPathMessage {
  private path?: string;

  setPath(path: string) {
    this.path = path;
  }

  getPath(): string | undefined {
    return this.path;
  }

  private passwordPdfx: string = "";

  setPassword(passwordPdfx: string) {
    this.passwordPdfx = passwordPdfx;
  }

  getPassword(): string {
    return this.passwordPdfx;
  }

  constructor() {
  }

  public static Builder(): OpenPathMessageBuilder {
    const builder: OpenPathMessageBuilder = {
      path: "",
      setPath(path: string): OpenPathMessageBuilder {
        builder.path = path;
        return builder;
      },
      passwordPdfx: "",
      setPassword(passwordPdfx: string): OpenPathMessageBuilder {
        builder.passwordPdfx = passwordPdfx;
        return builder;
      },
      build(): OpenPathMessage {
        const pigeonReturn = new OpenPathMessage();
        pigeonReturn.setPath(builder.path);
        pigeonReturn.setPassword(builder.path);
        return pigeonReturn;
      }
    };
    return builder;
  }


  toMap(): Map<string, Object> {
    const toMapResult = new Map<string, Object>();
    toMapResult.set("path", this.path!);
    toMapResult.set("password", this.passwordPdfx);
    return toMapResult;
  }

  static fromMap(map: Map<String, Object>): OpenPathMessage {
    const pigeonResult = new OpenPathMessage();
    const path = map.get("path") as string;
    pigeonResult.setPath(path);
    const passwordPdfx = map.get("password") as string;
    pigeonResult.setPassword(passwordPdfx);
    return pigeonResult;
  }
}

interface OpenPathMessageBuilder {
  path: string;
  setPath: (path: string) => OpenPathMessageBuilder;
  passwordPdfx: string;
  setPassword: (passwordPdfx: string) => OpenPathMessageBuilder;
  build: () => OpenPathMessage;
}


export class OpenReply {
  public id?: string;
  public pagesCount?: number;

  constructor(id?: string, pagesCount?: number) {
    this.id = id;
    this.pagesCount = pagesCount;
  }

  toMap(): Map<string, Object> {
    const toMapResult = new Map<string, Object>();
    toMapResult.set("id", this.id!);
    toMapResult.set("pagesCount", this.pagesCount!);
    return toMapResult;
  }

  static fromMap(map: Map<String, Object>): OpenReply {
    const path = map.get("id") as string;
    const pagesCount = map.get("pagesCount") as number;
    return new OpenReply(path, pagesCount);
  }
}

export class IdMessage {
  private id: string;

  public getId(): string {
    return this.id;
  }

  public setId(setterArg: string) {
    this.id = setterArg;
  }

  constructor(id: string) {
    this.id = id;
  }

  toMap(): Map<string, Object> {
    const toMapResult = new Map<string, Object>();
    toMapResult.set("id", this.id);
    return toMapResult;
  }

  static fromMap(map: Map<String, Object>): IdMessage {
    const path = map.get("id") as string;
    return new IdMessage(path);
  }
}


export class GetPageMessage {
  public documentId: string;
  public pageNumber: number;
  public autoCloseOhos: boolean;

  constructor(documentId: string, pageNumber: number, autoCloseOhos: boolean) {
    this.documentId = documentId;
    this.pageNumber = pageNumber;
    this.autoCloseOhos = autoCloseOhos;
  }

  toMap(): Map<string, Object> {
    const toMapResult = new Map<string, Object>();
    toMapResult.set("documentId", this.documentId);
    toMapResult.set("pageNumber", this.pageNumber);
    toMapResult.set("autoCloseOhos", this.autoCloseOhos);
    return toMapResult;
  }

  static fromMap(map: Map<String, Object>): GetPageMessage {
    const documentId = map.get("documentId") as string;
    const pageNumber = map.get("pageNumber") as number;
    const autoCloseOhos = map.get("autoCloseOhos") as boolean;
    return new GetPageMessage(documentId, pageNumber, autoCloseOhos);
  }
}

export class GetPageReply {
  public id?: string;
  public width?: number;
  public height?: number;

  constructor(id?: string, width?: number, height?: number) {
    this.id = id;
    this.width = width;
    this.height = height;
  }

  public getId() {
    return this.id;
  }

  public setId(setterArg: string) {
    this.id = setterArg;
  }

  public getWidth() {
    return this.width;
  }

  public setWidth(setterArg: number) {
    this.width = setterArg;
  }

  public getHeight() {
    return this.height;
  }

  public setHeight(setterArg: number) {
    this.height = setterArg;
  }

  toMap(): Map<string, Object> {
    const toMapResult = new Map<string, Object>();
    toMapResult.set("id", this.id!);
    toMapResult.set("width", this.width!);
    toMapResult.set("height", this.height!);
    return toMapResult;
  }

  static fromMap(map: Map<String, Object>): GetPageReply {
    const id = map.get("id") as string;
    const width = map.get("width") as number;
    const height = map.get("height") as number;
    return new GetPageReply(id, width, height);
  }
}

export class RenderPageMessage {
  private pageId: string;

  public getPageId(): string {
    return this.pageId;
  }

  public setPageId(setterArg: string) {
    this.pageId = setterArg;
  }

  private width: number;

  public getWidth(): number {
    return this.width;
  }

  public setWidth(setterArg: number) {
    this.width = setterArg;
  }

  private height: number;

  public getHeight(): number {
    return this.height;
  }

  public setHeight(setterArg: number) {
    this.height = setterArg;
  }

  private format: number;

  public getFormat() {
    return this.format;
  }

  public setFormat(setterArg: number) {
    this.format = setterArg;
  }

  private backgroundColor: string;

  public getBackgroundColor() {
    return this.backgroundColor;
  }

  public setBackgroundColor(setterArg: string) {
    this.backgroundColor = setterArg;
  }

  private crop: boolean;

  public getCrop() {
    return this.crop;
  }

  public setCrop(setterArg: boolean) {
    this.crop = setterArg;
  }

  private cropX: number;

  public getCropX() {
    return this.cropX;
  }

  public setCropX(setterArg: number) {
    this.cropX = setterArg;
  }

  private cropY: number;

  public getCropY() {
    return this.cropY;
  }

  public setCropY(setterArg: number) {
    this.cropY = setterArg;
  }

  private cropHeight: number;

  public getCropHeight() {
    return this.cropHeight;
  }

  public setCropHeight(setterArg: number) {
    this.cropHeight = setterArg;
  }

  private cropWidth: number;

  public getCropWidth() {
    return this.cropWidth;
  }

  public setCropWidth(setterArg: number) {
    this.cropWidth = setterArg;
  }

  private quality: number;

  public getQuality(): number {
    return this.quality;
  }

  public setQuality(setterArg: number) {
    this.quality = setterArg;
  }

  private forPrint: boolean;

  public getForPrint() {
    return this.forPrint;
  }

  public setForPrint(setterArg: boolean) {
    this.forPrint = setterArg;
  }

  constructor(pageId: string, width: number, height: number, format: number, backgroundColor: string, crop: boolean,
    cropX: number, cropY: number, cropHeight: number, cropWidth: number, quality: number, forPrint: boolean) {
    this.pageId = pageId;
    this.width = width;
    this.height = height;
    this.format = format;
    this.backgroundColor = backgroundColor;
    this.crop = crop;
    this.cropX = cropX;
    this.cropY = cropY;
    this.cropHeight = cropHeight;
    this.cropWidth = cropWidth;
    this.quality = quality;
    this.forPrint = forPrint;
  }

  toMap(): Map<string, Object> {
    const toMapResult = new Map<string, Object>();
    toMapResult.set("pageId", this.pageId);
    toMapResult.set("width", this.width);
    toMapResult.set("height", this.height);
    toMapResult.set("format", this.format);
    toMapResult.set("backgroundColor", this.backgroundColor);
    toMapResult.set("crop", this.crop);
    toMapResult.set("cropX", this.cropX);
    toMapResult.set("cropY", this.cropY);
    toMapResult.set("cropHeight", this.cropHeight);
    toMapResult.set("cropWidth", this.cropWidth);
    toMapResult.set("quality", this.quality);
    toMapResult.set("forPrint", this.forPrint);

    return toMapResult;
  }

  static fromMap(map: Map<String, Object>): RenderPageMessage {
    const pageId = map.get("pageId") as string;
    const width = map.get("width") as number;
    const height = map.get("height") as number;
    const format = map.get("format") as number;
    const backgroundColor = map.get("backgroundColor") as string;
    const crop = map.get("crop") as boolean;
    const cropX = map.get("cropX") as number;
    const cropY = map.get("cropY") as number;
    const cropHeight = map.get("cropHeight") as number;
    const cropWidth = map.get("cropWidth") as number;
    const quality = map.get("quality") as number;
    const forPrint = map.get("forPrint") as boolean;
    return new RenderPageMessage(pageId, width, height, format, backgroundColor, crop, cropX, cropY, cropHeight,
      cropWidth, quality, forPrint);
  }
}

export class RenderPageReply {
  private width?: number;

  public getWidth(): number | undefined {
    return this.width;
  }

  public setWidth(setterArg: number) {
    this.width = setterArg;
  }

  private height?: number;

  public getHeight(): number | undefined {
    return this.height;
  }

  public setHeight(setterArg: number) {
    this.height = setterArg;
  }

  private path?: string;

  public getPath(): string | undefined {
    return this.path;
  }

  public setPath(setterArg: string) {
    this.path = setterArg;
  }

  private data?: Uint8Array;

  public getData() {
    return this.data;
  }

  public setData(setterArg: Uint8Array) {
    this.data = setterArg;
  }

  // constructor(width: number, height: number, path: string, data: Uint8Array) {
  //   this.width = width;
  //   this.height = height;
  //   this.path = path;
  //   this.data = data;
  // }


  toMap(): Map<string, Object> {
    const toMapResult = new Map<string, Object>();
    toMapResult.set("width", this.width!);
    toMapResult.set("height", this.height!);
    toMapResult.set("path", this.path!);
    toMapResult.set("data", this.data!);
    return toMapResult;
  }

  static fromMap(map: Map<String, Object>): RenderPageReply {
    const pigeonResult: RenderPageReply = new RenderPageReply();
    const width = map.get("width") as number;
    pigeonResult.setWidth(width);
    const height = map.get("height") as number;
    pigeonResult.setHeight(height);
    const path = map.get("path") as string;
    pigeonResult.setPath(path);
    const data = map.get("data") as Uint8Array;
    pigeonResult.setData(data);
    return pigeonResult;
  }
}

export class RegisterTextureReply {
  private id: number;

  constructor(id: number) {
    this.id = id;
  }

  public getId(): number {
    return this.id;
  }

  public setId(setterArg: number) {
    this.id = setterArg;
  }

  toMap(): Map<string, Object> {
    const toMapResult = new Map<string, Object>();
    toMapResult.set("id", this.id);
    return toMapResult;
  }

  static fromMap(map: Map<String, Object>): RegisterTextureReply {
    const id = map.get("id") as number;
    return new RegisterTextureReply(id);
  }
}

export class UpdateTextureMessage {
  private documentId: string;

  public getDocumentId(): string {
    return this.documentId;
  }

  public setDocumentId(setterArg: string) {
    this.documentId = setterArg;
  }

  private pageNumber: number;

  public getPageNumber(): number {
    return this.pageNumber;
  }

  public setPageNumber(setterArg: number) {
    this.pageNumber = setterArg;
  }

  private pageId: string;

  public getPageId() {
    return this.pageId;
  }

  public setPageId(setterArg: string) {
    this.pageId = setterArg;
  }

  private textureId: number;

  public getTextureId(): number {
    return this.textureId;
  }

  public setTextureId(setterArg: number) {
    this.textureId = setterArg;
  }

  private width: number;

  public getWidth(): number {
    return this.width;
  }

  public setWidth(setterArg: number) {
    this.width = setterArg;
  }

  private height: number;

  public getHeight(): number {
    return this.height;
  }

  public setHeight(setterArg: number) {
    this.height = setterArg;
  }

  private backgroundColor: string;
  private sourceX: number;

  public getSourceX(): number {
    return this.sourceX;
  }

  public setSourceX(setterArg: number) {
    this.sourceX = setterArg;
  }

  private sourceY: number;

  public getSourceY(): number {
    return this.sourceY;
  }

  public setSourceY(setterArg: number) {
    this.sourceY = setterArg;
  }

  private destinationX: number;
  private destinationY: number;
  private fullWidth: number;
  private fullHeight: number;
  private textureWidth: number;
  private textureHeight: number;
  private allowAntiAliasing: boolean;

  constructor(documentId: string, pageNumber: number, pageId: string, textureId: number, width: number, height: number,
    backgroundColor: string, sourceX: number, sourceY: number, destinationX: number, destinationY: number,
    fullWidth: number, fullHeight: number, textureWidth: number, textureHeight: number, allowAntiAliasing: boolean) {
    this.documentId = documentId;
    this.pageNumber = pageNumber;
    this.pageId = pageId;
    this.textureId = textureId;
    this.width = width;
    this.height = height;
    this.backgroundColor = backgroundColor;
    this.sourceX = sourceX;
    this.sourceY = sourceY;
    this.destinationX = destinationX;
    this.destinationY = destinationY;
    this.fullWidth = fullWidth;
    this.fullHeight = fullHeight;
    this.textureWidth = textureWidth;
    this.textureHeight = textureHeight;
    this.allowAntiAliasing = allowAntiAliasing;
  }

  toMap(): Map<string, Object> {
    const toMapResult = new Map<string, Object>();
    toMapResult.set("documentId", this.documentId);
    toMapResult.set("pageNumber", this.pageNumber);
    toMapResult.set("pageId", this.pageId);
    toMapResult.set("textureId", this.textureId);
    toMapResult.set("width", this.width);
    toMapResult.set("height", this.height);
    toMapResult.set("backgroundColor", this.backgroundColor);
    toMapResult.set("sourceX", this.sourceX);
    toMapResult.set("sourceY", this.sourceY);
    toMapResult.set("destinationX", this.destinationX);
    toMapResult.set("destinationY", this.destinationY);
    toMapResult.set("fullWidth", this.fullWidth);
    toMapResult.set("fullHeight", this.fullHeight);
    toMapResult.set("textureWidth", this.textureWidth);
    toMapResult.set("textureHeight", this.textureHeight);
    toMapResult.set("allowAntiAliasing", this.allowAntiAliasing);
    return toMapResult;
  }

  static fromMap(map: Map<String, Object>): UpdateTextureMessage {
    const documentId = map.get("documentId") as string;
    const pageNumber = map.get("pageNumber") as number;
    const pageId = map.get("pageId") as string;
    const textureId = map.get("textureId") as number;
    const width = map.get("width") as number;
    const height = map.get("height") as number;
    const backgroundColor = map.get("backgroundColor") as string;
    const sourceX = map.get("sourceX") as number;
    const sourceY = map.get("sourceY") as number;
    const destinationX = map.get("destinationX") as number;
    const destinationY = map.get("destinationY") as number;
    const fullWidth = map.get("fullWidth") as number;
    const fullHeight = map.get("fullHeight") as number;
    const textureWidth = map.get("textureWidth") as number;
    const textureHeight = map.get("textureHeight") as number;
    const allowAntiAliasing = map.get("allowAntiAliasing") as boolean;
    return new UpdateTextureMessage(documentId, pageNumber, pageId, textureId, width, height, backgroundColor, sourceX,
      sourceY,
      destinationX, destinationY, fullWidth, fullHeight, textureWidth, textureHeight, allowAntiAliasing);
  }
}

export class ResizeTextureMessage {
  private textureId: number;

  public getTextureId(): number {
    return this.textureId;
  }

  public setTextureId(setterArg: number) {
    this.textureId = setterArg;
  }

  private width: number;

  public getWidth(): number {
    return this.width;
  }

  public setWidth(setterArg: number) {
    this.width = setterArg;
  }

  private height: number;

  public getHeight(): number {
    return this.height;
  }

  public setHeight(setterArg: number) {
    this.height = setterArg;
  }

  constructor(textureId: number, width: number, height: number) {
    this.textureId = textureId;
    this.width = width;
    this.height = height;
  }

  toMap(): Map<string, Object> {
    const toMapResult = new Map<string, Object>();
    toMapResult.set("textureId", this.textureId);
    toMapResult.set("width", this.width);
    toMapResult.set("height", this.height);
    return toMapResult;
  }

  static fromMap(map: Map<String, Object>): ResizeTextureMessage {
    const textureId = map.get("textureId") as number;
    const width = map.get("width") as number;
    const height = map.get("height") as number;
    return new ResizeTextureMessage(textureId, width, height);
  }
}

export class UnregisterTextureMessage {
  private id: number;

  constructor(id: number) {
    this.id = id;
  }

  public getId(): number {
    return this.id;
  }

  public setId(setterArg: number) {
    this.id = setterArg;
  }

  toMap(): Map<string, Object> {
    const toMapResult = new Map<string, Object>();
    toMapResult.set("id", this.id);
    return toMapResult;
  }

  static fromMap(map: Map<String, Object>): UnregisterTextureMessage {
    const id = map.get("id") as number;
    return new UnregisterTextureMessage(id);
  }
}

export interface Result<T> {
  success: (result: T) => void;
  error: (error: Error) => void;
}

export class PdfxApiCodec extends StandardMessageCodec {
  public static INSTANCE: PdfxApiCodec = new PdfxApiCodec();

  readValueOfType(type: number, buffer: ByteBuffer): ESObject {
    switch (type) {
      case 128:
        return GetPageMessage.fromMap(super.readValue(buffer));

      case 129:
        return GetPageReply.fromMap(super.readValue(buffer));

      case 130:
        return IdMessage.fromMap(super.readValue(buffer));

      case 131:
        return OpenDataMessage.fromMap(super.readValue(buffer));

      case 132:
        return OpenPathMessage.fromMap(super.readValue(buffer));

      case 133:
        return OpenReply.fromMap(super.readValue(buffer));

      case 134:
        return RegisterTextureReply.fromMap(super.readValue(buffer));

      case 135:
        return RenderPageMessage.fromMap(super.readValue(buffer));

      case 136:
        return RenderPageReply.fromMap(super.readValue(buffer));

      case 137:
        return ResizeTextureMessage.fromMap(super.readValue(buffer));

      case 138:
        return UnregisterTextureMessage.fromMap(super.readValue(buffer));

      case 139:
        return UpdateTextureMessage.fromMap(super.readValue(buffer));

      default:
        return super.readValueOfType(type, buffer);

    }

  }

  writeValue(stream: ByteBuffer, value: ESObject): ESObject {

    if (value instanceof GetPageMessage) {
      stream.writeInt8(128);
      super.writeValue(stream, value.toMap());
    } else
      if (value instanceof GetPageReply) {
        stream.writeInt8(129);
        super.writeValue(stream, value.toMap());
      } else
      if (value instanceof IdMessage) {
        stream.writeInt8(130);
        super.writeValue(stream, value.toMap());
      } else
      if (value instanceof OpenDataMessage) {
        stream.writeInt8(131);
        super.writeValue(stream, value.toMap());
      } else
      if (value instanceof OpenPathMessage) {
        stream.writeInt8(132);
        super.writeValue(stream, value.toMap());
      } else
      if (value instanceof OpenReply) {
        stream.writeInt8(133);
        super.writeValue(stream, value.toMap());
      } else
      if (value instanceof RegisterTextureReply) {
        stream.writeInt8(134);
        super.writeValue(stream, value.toMap());
      } else
      if (value instanceof RenderPageMessage) {
        stream.writeInt8(135);
        super.writeValue(stream, value.toMap());
      } else
      if (value instanceof RenderPageReply) {
        stream.writeInt8(136);
        super.writeValue(stream, value.toMap());
      } else
      if (value instanceof ResizeTextureMessage) {
        stream.writeInt8(137);
        super.writeValue(stream, value.toMap());
      } else
      if (value instanceof UnregisterTextureMessage) {
        stream.writeInt8(138);
        super.writeValue(stream, value.toMap());
      } else
      if (value instanceof UpdateTextureMessage) {
        stream.writeInt8(139);
        super.writeValue(stream, value.toMap());
      } else {
      super.writeValue(stream, value);
    }

  }
}

export abstract class PdfxApi {
  abstract openDocumentData(message: OpenDataMessage, result: Result<OpenReply>): void;

  abstract openDocumentFile(message: OpenPathMessage, result: Result<OpenReply>): void;

  abstract openDocumentAsset(message: OpenPathMessage, result: Result<OpenReply>): void;

  abstract closeDocument(message: IdMessage): void;

  abstract getPage(message: GetPageMessage, result: Result<GetPageReply>): void;

  abstract renderPage(message: RenderPageMessage, result: Result<RenderPageReply>): void;

  abstract closePage(message: IdMessage): void;

  abstract registerTexture(): RegisterTextureReply;

  abstract updateTexture(message: UpdateTextureMessage, result: Result<void>): void;

  abstract resizeTexture(message: ResizeTextureMessage, result: Result<void>): void;

  abstract unregisterTexture(message: UnregisterTextureMessage): void;

  static getCodec(): MessageCodec<Object> {
    return PdfxApiCodec.INSTANCE;
  }

  static setup(binaryMessenger: BinaryMessenger, api: PdfxApi | null): void {

    {
      const channel: BasicMessageChannel<ESObject> =
        new BasicMessageChannel<ESObject>(binaryMessenger, "dev.flutter.pigeon.PdfxApi.openDocumentData",
          PdfxApi.getCodec());
      if (api != null) {
        channel.setMessageHandler(
          {
            onMessage: (message: ESObject, reply: Reply<ESObject>) => {
              let wrapped: Map<String, Object> = new Map<string, Object>();
              try {
                const args: Array<ESObject> = message;
                const messageArg: OpenDataMessage = args[0];
                if (messageArg == null) {
                  throw new Error("messageArg unexpectedly null.")
                }

                const resultCallback: Result<OpenReply> =
                  {
                    success: (result: OpenReply): void => {
                      wrapped.set("result", result);
                      reply.reply(wrapped);
                    },

                    error: (error: Error): void => {
                      wrapped.set("error", PdfxApi.wrapError(error));
                      reply.reply(wrapped);
                    }
                  };
                api.openDocumentData(messageArg, resultCallback);
              } catch (err) {
                wrapped.set("error", PdfxApi.wrapError(err));
                reply.reply(wrapped);
              }
            }
          });
      } else {
        channel.setMessageHandler(null);
      }
    }

    {
      const channel: BasicMessageChannel<ESObject> =
        new BasicMessageChannel<ESObject>(binaryMessenger, "dev.flutter.pigeon.PdfxApi.openDocumentFile",
          PdfxApi.getCodec());
      if (api != null) {
        channel.setMessageHandler(
          {
            onMessage: (message: ESObject, reply: Reply<ESObject>) => {
              let wrapped: Map<String, Object> = new Map<string, Object>();
              try {
                const args: Array<ESObject> = message;
                const messageArg: OpenPathMessage = args[0];
                if (messageArg == null) {
                  throw new Error("messageArg unexpectedly null.")
                }

                const resultCallback: Result<OpenReply> =
                  {
                    success: (result: OpenReply): void => {
                      wrapped.set("result", result);
                      reply.reply(wrapped);
                    },

                    error: (error: Error): void => {
                      wrapped.set("error", PdfxApi.wrapError(error));
                      reply.reply(wrapped);
                    }
                  };
                api.openDocumentFile(messageArg, resultCallback);
              } catch (err) {
                wrapped.set("error", PdfxApi.wrapError(err));
                reply.reply(wrapped);
              }
            }
          });
      } else {
        channel.setMessageHandler(null);
      }
    }

    {
      const channel: BasicMessageChannel<ESObject> =
        new BasicMessageChannel<ESObject>(binaryMessenger, "dev.flutter.pigeon.PdfxApi.openDocumentAsset",
          PdfxApi.getCodec());
      if (api != null) {
        channel.setMessageHandler(
          {
            onMessage: (message: ESObject, reply: Reply<ESObject>) => {
              let wrapped: Map<String, Object> = new Map<string, Object>();
              try {
                const args: Array<ESObject> = message;
                const messageArg: OpenPathMessage = args[0];
                if (messageArg == null) {
                  throw new Error("messageArg unexpectedly null.")
                }

                const resultCallback: Result<OpenReply> =
                  {
                    success: (result: OpenReply): void => {
                      wrapped.set("result", result);
                      reply.reply(wrapped);
                    },

                    error: (error: Error): void => {
                      wrapped.set("error", PdfxApi.wrapError(error));
                      reply.reply(wrapped);
                    }
                  };
                api.openDocumentAsset(messageArg, resultCallback);
              } catch (err) {
                wrapped.set("error", PdfxApi.wrapError(err));
                reply.reply(wrapped);
              }
            }
          });
      } else {
        channel.setMessageHandler(null);
      }
    }

    {
      const channel: BasicMessageChannel<ESObject> =
        new BasicMessageChannel<ESObject>(binaryMessenger, "dev.flutter.pigeon.PdfxApi.closeDocument",
          PdfxApi.getCodec());
      if (api != null) {
        channel.setMessageHandler(
          {
            onMessage: (message: ESObject, reply: Reply<ESObject>) => {
              let wrapped: Map<String, Object> = new Map<string, Object>();
              try {
                const args: Array<ESObject> = message;
                const messageArg: IdMessage = args[0];
                if (messageArg == null) {
                  throw new Error("messageArg unexpectedly null.")
                }
                api.closeDocument(messageArg);
              } catch (err) {
                wrapped.set("error", PdfxApi.wrapError(err));
              }
              reply.reply(wrapped);
            }
          });
      } else {
        channel.setMessageHandler(null);
      }
    }


    {
      const channel: BasicMessageChannel<ESObject> =
        new BasicMessageChannel<ESObject>(binaryMessenger, "dev.flutter.pigeon.PdfxApi.getPage", PdfxApi.getCodec());
      if (api != null) {
        channel.setMessageHandler(
          {
            onMessage: (message: ESObject, reply: Reply<ESObject>) => {
              let wrapped: Map<String, Object> = new Map<string, Object>();
              try {
                const args: Array<ESObject> = message;
                const messageArg: GetPageMessage = args[0];
                if (messageArg == null) {
                  throw new Error("messageArg unexpectedly null.")
                }

                const resultCallback: Result<GetPageReply> =
                  {
                    success: (result: GetPageReply): void => {
                      wrapped.set("result", result);
                      reply.reply(wrapped);
                    },

                    error: (error: Error): void => {
                      wrapped.set("error", PdfxApi.wrapError(error));
                      reply.reply(wrapped);
                    }
                  };
                api.getPage(messageArg, resultCallback);
              } catch (err) {
                wrapped.set("error", PdfxApi.wrapError(err));
                reply.reply(wrapped);
              }
            }
          });
      } else {
        channel.setMessageHandler(null);
      }
    }

    {
      const channel: BasicMessageChannel<ESObject> =
        new BasicMessageChannel<ESObject>(binaryMessenger, "dev.flutter.pigeon.PdfxApi.renderPage", PdfxApi.getCodec());
      if (api != null) {
        channel.setMessageHandler(
          {
            onMessage: (message: ESObject, reply: Reply<ESObject>) => {
              let wrapped: Map<String, Object> = new Map<string, Object>();
              try {
                const args: Array<ESObject> = message;
                const messageArg: RenderPageMessage = args[0];
                if (messageArg == null) {
                  throw new Error("messageArg unexpectedly null.")
                }

                const resultCallback: Result<RenderPageReply> =
                  {
                    success: (result: RenderPageReply): void => {
                      wrapped.set("result", result);
                      reply.reply(wrapped);
                    },

                    error: (error: Error): void => {
                      wrapped.set("error", PdfxApi.wrapError(error));
                      reply.reply(wrapped);
                    }
                  };
                api.renderPage(messageArg, resultCallback);
              } catch (err) {
                wrapped.set("error", PdfxApi.wrapError(err));
                reply.reply(wrapped);
              }
            }
          });
      } else {
        channel.setMessageHandler(null);
      }
    }

    {
      const channel: BasicMessageChannel<ESObject> =
        new BasicMessageChannel<ESObject>(binaryMessenger, "dev.flutter.pigeon.PdfxApi.closePage", PdfxApi.getCodec());
      if (api != null) {
        channel.setMessageHandler(
          {
            onMessage: (message: ESObject, reply: Reply<ESObject>) => {
              let wrapped: Map<String, Object> = new Map<string, Object>();
              try {
                const args: Array<ESObject> = message;
                const messageArg: IdMessage = args[0];
                if (messageArg == null) {
                  throw new Error("messageArg unexpectedly null.")
                }
                api.closePage(messageArg);
                wrapped.set("result", null);
              } catch (err) {
                wrapped.set("error", PdfxApi.wrapError(err));
              }
              reply.reply(wrapped);
            }
          });
      } else {
        channel.setMessageHandler(null);
      }
    }

    {
      const channel: BasicMessageChannel<ESObject> =
        new BasicMessageChannel<ESObject>(binaryMessenger, "dev.flutter.pigeon.PdfxApi.registerTexture",
          PdfxApi.getCodec());
      if (api != null) {
        channel.setMessageHandler(
          {
            onMessage: (message: ESObject, reply: Reply<ESObject>) => {
              let wrapped: Map<String, Object> = new Map<string, Object>();
              try {
                const output = api.registerTexture();
                wrapped.set("result", output);
              } catch (err) {
                wrapped.set("error", PdfxApi.wrapError(err));
              }
              reply.reply(wrapped);
            }
          });
      } else {
        channel.setMessageHandler(null);
      }
    }

    {
      const channel: BasicMessageChannel<ESObject> =
        new BasicMessageChannel<ESObject>(binaryMessenger, "dev.flutter.pigeon.PdfxApi.updateTexture",
          PdfxApi.getCodec());
      if (api != null) {
        channel.setMessageHandler(
          {
            onMessage: (message: ESObject, reply: Reply<ESObject>) => {
              let wrapped: Map<String, Object> = new Map<string, Object>();
              try {
                const args: Array<ESObject> = message;
                const messageArg: UpdateTextureMessage = args[0];
                if (messageArg == null) {
                  throw new Error("messageArg unexpectedly null.")
                }

                const resultCallback: Result<void> =
                  {
                    success: (result: void): void => {
                      wrapped.set("result", null);
                      reply.reply(wrapped);
                    },

                    error: (error: Error): void => {
                      wrapped.set("error", PdfxApi.wrapError(error));
                      reply.reply(wrapped);
                    }
                  };
                api.updateTexture(messageArg, resultCallback);
              } catch (err) {
                wrapped.set("error", PdfxApi.wrapError(err));
                reply.reply(wrapped);
              }
            }
          });
      } else {
        channel.setMessageHandler(null);
      }
    }

    {
      const channel: BasicMessageChannel<ESObject> =
        new BasicMessageChannel<ESObject>(binaryMessenger, "dev.flutter.pigeon.PdfxApi.resizeTexture",
          PdfxApi.getCodec());
      if (api != null) {
        channel.setMessageHandler(
          {
            onMessage: (message: ESObject, reply: Reply<ESObject>) => {
              let wrapped: Map<String, Object> = new Map<string, Object>();
              try {
                const args: Array<ESObject> = message;
                const messageArg: ResizeTextureMessage = args[0];
                if (messageArg == null) {
                  throw new Error("messageArg unexpectedly null.")
                }

                const resultCallback: Result<void> =
                  {
                    success: (result: void): void => {
                      wrapped.set("result", null);
                      reply.reply(wrapped);
                    },

                    error: (error: Error): void => {
                      wrapped.set("error", PdfxApi.wrapError(error));
                      reply.reply(wrapped);
                    }
                  };
                api.resizeTexture(messageArg, resultCallback);
              } catch (err) {
                wrapped.set("error", PdfxApi.wrapError(err));
                reply.reply(wrapped);
              }
            }
          });
      } else {
        channel.setMessageHandler(null);
      }
    }

    {
      const channel: BasicMessageChannel<ESObject> =
        new BasicMessageChannel<ESObject>(binaryMessenger, "dev.flutter.pigeon.PdfxApi.unregisterTexture",
          PdfxApi.getCodec());
      if (api != null) {
        channel.setMessageHandler(
          {
            onMessage: (message: ESObject, reply: Reply<ESObject>) => {
              let wrapped: Map<String, Object> = new Map<string, Object>();
              try {
                const args: Array<ESObject> = message;
                const messageArg: UnregisterTextureMessage = args[0];
                if (messageArg == null) {
                  throw new Error("messageArg unexpectedly null.")
                }

                api.unregisterTexture(messageArg);
                wrapped.set("result", null);
              } catch (err) {
                wrapped.set("error", PdfxApi.wrapError(err));
                reply.reply(wrapped);
              }
            }
          });
      } else {
        channel.setMessageHandler(null);
      }
    }

  }


  static wrapError(exception: Error): Map<String, ESObject> {
    const errorMap: Map<String, ESObject> = new Map<string, ESObject>();
    errorMap.set("message", exception.message);
    errorMap.set("code", exception.name);
    errorMap.set("details", exception.stack);
    return errorMap;
  }
}

