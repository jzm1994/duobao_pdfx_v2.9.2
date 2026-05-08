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

export class Document {
  readonly id: string;
  private pdfDocument: pdfService.PdfDocument;
  private filePath: string;

  constructor(id: string, pdfDocument: pdfService.PdfDocument, filePath: string) {
    this.id = id;
    this.pdfDocument = pdfDocument;
    this.filePath = filePath;
  }

  public getFilePath(): string {
    return this.filePath;
  }

  public Id() {
    return this.id;
  }

  public pageCount() {
    return this.pdfDocument.getPageCount();
  }

  public infoMap(): Map<string, Object> {
    const resultMap = new Map<string, Object>();
    resultMap.set('id', this.id);
    resultMap.set('pagesCount', this.pageCount());
    return resultMap;
  }

  public close() {
    // this.pdfDocument.close();
    // this.fileDescriptor.close();
  }

  public openPage(pageNumber: number): pdfService.PdfPage {
    return this.pdfDocument.getPage(pageNumber - 1);
  }
}