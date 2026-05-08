

<p align="center">
  <h1 align="center"> <code>pdfx</code> </h1>
</p>




本项目基于 [pdfx@2.9.2](https://pub.dev/packages/pdfx/versions/2.9.2) 开发。

## 1. 安装与使用

### 1.1 安装方式

进入到工程目录并在 pubspec.yaml 中添加以下依赖：

<!-- tabs:start -->

#### pubspec.yaml

```yaml
dependencies:
  pdfx:
    git: 
      url: https://gitcode.com/openharmony-sig/flutter_pdfx.git
      path: packages/pdfx
      ref: br_pdfx-v2.9.2_ohos
```

执行命令

```bash
flutter pub get
```

<!-- tabs:end -->

### 1.2 使用案例

使用案例详见 [example](./example)

## 2. 约束与限制

### 2.1 兼容性

在以下版本中已测试通过

1. Flutter: 3.27.5-ohos-0.0.1; SDK: 5.0.0(12); IDE: DevEco Studio: 5.1.0.828; ROM: 5.1.0.130 SP8;
2. Flutter: 3.35.7-ohos-0.0.1; SDK: 6.0.1(21); IDE: DevEco Studio: 6.0.1.260; ROM: 6.0.0.120 SP6;

### 2.2 权限要求

以下权限中有`system_basic` 权限，而默认的应用权限是 `normal` ，只能使用 `normal` 等级的权限，所以可能会在安装hap包时报错**9568289**，请参考 [文档](https://developer.huawei.com/consumer/cn/doc/harmonyos-guides-V5/bm-tool-V5#ZH-CN_TOPIC_0000001884757326__安装hap时提示code9568289-error-install-failed-due-to-grant-request-permissions-failed) 修改应用等级为 `system_basic`

####  2.2.1 在 entry 目录下的module.json5中添加权限

打开 `entry/src/main/module.json5`，添加：

```json
"requestPermissions": [
  {
    "name": "ohos.permission.INTERNET",
    "reason": "$string:network_reason",
    "usedScene": {
      "abilities": [
        "EntryAbility"
      ],
      "when":"inuse"
    }
  },
]
```

#### 2.2.2 在 entry 目录下添加申请以上权限的原因

打开 `entry/src/main/resources/base/element/string.json`，添加：

```json
{
  "string": [
    {
      "name": "network_reason",
      "value": "使用网络"
    },
  ]
}
```

## 3. API

> [!TIP] "ohos Support"列为 yes 表示 ohos 平台支持该属性，no 则表示不支持。使用方法跨平台一致，效果对标 IOS 或 Android 的效果。

| Name                                                         | return value                              | Description                              | Type     | ohos Support |
| ------------------------------------------------------------ | ----------------------------------------- | ---------------------------------------- | -------- | ------------ |
| PdfDocument.openFile(String filePath, {String? password})    | Future<[PdfDocument](#PdfDocument)>       | 打开指定文件                             | function | yes          |
| PdfDocument.openAsset(String name, {String? password})       | Future<[PdfDocument](#PdfDocument)>       | 打开资源文件                             | function | yes          |
| PdfDocument.openData(FutureOr<Uint8List> data,     {String? password}) | Future<[PdfDocument](#PdfDocument)>       | 在内存中打开PDF文件                      | function | yes          |
| PdfDocument.getPage(int pageNumber, {bool autoCloseAndroid = false, }) | Future<[PdfPage](#PdfPage)>               | 获取页面对象                             | function | yes          |
| PdfPage.render({required double width,required double height,   [PdfPageImageFormat](#PdfPageImageFormat) format = PdfPageImageFormat.jpeg,   String? backgroundColor,   Rect? cropRect,   int quality = 100,   bool forPrint = false,   @visibleForTesting bool removeTempFile = true, }) | Future<[PdfPageImage](#PdfPageImage)?>    | 渲染指定PDF文件的完整图像                | function | yes          |
| PdfPage. createTexture()                                     | Future<[PdfPageTexture](#PdfPageTexture)> | 创建一个新的 Flutter `Texture`           | function | yes          |
| PdfPage.close()                                              | Future<void>                              | 在打开另一个页面之前，必须关闭前一个页面 | function | yes          |
| PdfPageTexture.dispose()                                     | Future<void>                              | 释放该对象                               | function | yes          |
| PdfPageTexture.updateRect({required String documentId,int destinationX = 0,int destinationY = 0,int? width,int? height,int sourceX = 0,int sourceY = 0,int? textureWidth,int? textureHeight,double? fullWidth,double? fullHeight,String? backgroundColor,bool allowAntiAliasing = true, }) | Future<bool>                              | 更新纹理的子矩形                         | function | yes          |

## 4. 属性

### PdfDocument

| Name       | Description                  | Type   | ohos Support |
| ---------- | ---------------------------- | ------ | ------------ |
| sourceName | Needed for toString method   | String | yes          |
| id         | Document unique id.          | String | yes          |
| pagesCount | All pages count in document. | int    | yes          |

### PdfPage

| Name       | Description                | Type                        | ohos Support |
| ---------- | -------------------------- | --------------------------- | ------------ |
| document   | PDF页面图像渲染器          | [PdfDocument](#PdfDocument) | yes          |
| id         | 页面唯一标识符             | String?                     | yes          |
| pageNumber | 页码                       | int                         | yes          |
| width      | 页面源宽度（以像素为单位） | double                      | yes          |
| height     | 页面源高度（以像素为单位） | double                      | yes          |

### PdfPageImageFormat

| Name | Type | ohos Support |
| ---- | ---- | ------------ |
| jpeg | int  | yes          |
| png  | int  | yes          |
| webp | int  | yes          |

### PdfPageImage

| Name       | Description                | Type                                      | ohos Support |
| ---------- | -------------------------- | ----------------------------------------- | ------------ |
| id         | 页面唯一标识符             | String?                                   | yes          |
| pageNumber | 页码                       | int                                       | yes          |
| width      | 页面源宽度（以像素为单位） | int?                                      | yes          |
| height     | 页面源高度（以像素为单位） | int?                                      | yes          |
| bytes      | 图像字节                   | Uint8List                                 | yes          |
| format     | 目标格式                   | [PdfPageImageFormat](#PdfPageImageFormat) | yes          |
| quality    | 目标格式质量               | int                                       | yes          |

### PdfPageTexture 

| Name       | Description    | Type    | ohos Support |
| ---------- | -------------- | ------- | ------------ |
| id         | 页面唯一标识符 | int     | yes          |
| pageId     | 页面ID         | String? | yes          |
| pageNumber | 页码           | int     | yes          |

## 5. 遗留问题

## 6. 其他

## 7. 开源协议

本项目基于 [The MIT License (MIT)](https://gitcode.com/openharmony-sig/flutter_pdfx/blob/br_pdfx-v2.9.2_ohos/LICENSE) ，请自由地享受和参与开源。



> 模板版本: v0.0.1  
