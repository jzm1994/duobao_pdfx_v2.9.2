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

import { Repository } from './Repository';
import { Document } from '../document/Document';
import { randomID } from '../utils/Random';
import { pdfService } from '@kit.PDFKit';

export class DocumentRepository extends Repository<Document> {
  register(pdfDocument: pdfService.PdfDocument, filePath: string): Document {
    const id = randomID();
    const document = new Document(id, pdfDocument, filePath);
    super.set(id, document);
    return document;
  }

  public close(id: string) {
    super.get(id).close();
    super.close(id);
  }
}