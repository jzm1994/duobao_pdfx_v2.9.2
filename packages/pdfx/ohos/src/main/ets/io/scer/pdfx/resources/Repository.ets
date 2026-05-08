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


import { HashMap } from '@kit.ArkTS'

export abstract class Repository<T> {
  private items: HashMap<string, T> = new HashMap();

  get(id: string): T {
    if (!this.exist(id)) {
      throw Error('');
    }
    return this.items.get(id);
  }

  set(id: string, item: T) {
    this.items.set(id, item);
  }

  clear() {
    this.items.clear();
  }

  private exist(id: string): boolean {
    return this.items.hasKey(id);
  }

  protected close(id: string) {
    this.items.remove(id);
  }
}