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
import { Params } from '@ohos/flutter_ohos/src/main/ets/plugin/platform/PlatformView';
import { PdfViewPlatformView } from './PdfxView'

const TAG = '[PDFKit_LOG_TAG]';
@Entry
@Component
struct PDFPreview {
  @Prop params: Params;
  _pixelMap: image.PixelMap | undefined = undefined;

  aboutToDisappear(): void {
    this._pixelMap?.release(() => {
      this._pixelMap = undefined;
    })
  }

  build() {
    Column() {
      Image(this._pixelMap)
    }
  }
}

@Builder
export function PdfBuilder(params: Params) {
  PDFPreview({ params: params, _pixelMap: (params.platformView as PdfViewPlatformView).getPixelMap() });
}
