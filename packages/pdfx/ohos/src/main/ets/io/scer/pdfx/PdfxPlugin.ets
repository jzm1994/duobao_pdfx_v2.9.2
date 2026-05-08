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

import {
  FlutterPlugin,
  FlutterPluginBinding
} from '@ohos/flutter_ohos/src/main/ets/embedding/engine/plugins/FlutterPlugin';
import { Messages } from './Messages';
import { DocumentRepository } from './resources/DocumentRepository';
import { PageRepository } from './resources/PageRepository';

import { PdfxApi } from './Pigeon';

const TAG: string = "PdfxPlugin";

export class PdfxPlugin implements FlutterPlugin {
  private readonly documents = new DocumentRepository();
  private readonly pages = new PageRepository();

  getUniqueClassName(): string {
    return TAG;
  }

  onAttachedToEngine(binding: FlutterPluginBinding): void {
    PdfxApi.setup(
      binding.getBinaryMessenger(),
      new Messages(binding, this.documents, this.pages));
  }

  onDetachedFromEngine(binding: FlutterPluginBinding): void {
    PdfxApi.setup(binding.getBinaryMessenger(), null)
    this.documents.clear();
    this.pages.clear();
  }
}