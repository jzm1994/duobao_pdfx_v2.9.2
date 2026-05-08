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
import { Page } from '../document/Page';
import { randomID } from '../utils/Random';
import { Repository } from './Repository';

export class PageRepository extends Repository<Page> {
  public register(documentId: string, pageRenderer: pdfService.PdfPage): Page {
    const id = randomID();
    const page = new Page(id, documentId, pageRenderer);
    super.set(id, page);
    return page;
  }

  public close(id: string) {
    super.get(id).close();
    super.close(id);
  }
}
