

<p align="center">
  <h1 align="center"> <code>pdfx</code> </h1>
</p>






This project is based on [pdfx@2.9.2](https://pub.dev/packages/pdfx/versions/2.9.2)

## 1. Installation and Usage

### 1.1 Installation

Go to the project directory and add the following dependencies in pubspec.yaml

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

Execute Command

```bash
flutter pub get
```

<!-- tabs:end -->

### 1.2 Usage

For use cases [example](./example)

## 2. Constraints

### 2.1 Compatibility

This document is verified based on the following versions:

1. Flutter: 3.27.5-ohos-0.0.1; SDK: 5.0.0(12); IDE: DevEco Studio: 5.1.0.828; ROM: 5.1.0.130 SP8;
2. Flutter: 3.35.7-ohos-0.0.1; SDK: 6.0.1(21); IDE: DevEco Studio: 6.0.1.260; ROM: 6.0.0.120 SP6;

### 2.2 **Permission Requirements**

The following permissions include the `system_basic` permission, but the default application permission is `normal`. Only the `normal` permission can be used. Therefore, the error **9568289 ** may be reported during the installation of the HAP package. For details, see [Document](https://developer.huawei.com/consumer/en/doc/harmonyos-guides-V5/bm-tool-V5#EN_TOPIC_0000001884757326__安装hap时提示code9568289-error-install-failed-due-to-grant-request-permissions-failed) Change the application level to `system_basic`.

####  2.2.1 **Add permissions to the module.json5 file in the entry directory.**

Open  `entry/src/main/module.json5` and add the following information:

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

#### 2.2.2 **Add the reason for applying for the preceding permission to the entry directory.**

Open  `entry/src/main/resources/base/element/string.json` and add the following information:

```json
{
  "string": [
    {
      "name": "network_reason",
      "value": "use network"
    },
  ]
}
```



## 3. API

> [!TIP] If the value of **ohos Support** is **yes**, it means that the ohos platform supports this property; **no** means the opposite; The usage method is the same on different platforms and the effect is the same as that of iOS or Android.
>
> | Name                                                         | return value                              | Description                                                  | Type     | ohos Support |
> | ------------------------------------------------------------ | ----------------------------------------- | ------------------------------------------------------------ | -------- | ------------ |
> | PdfDocument.openFile(String filePath, {String? password})    | Future<[PdfDocument](#PdfDocument)>       | Opening the specified file.                                  | function | yes          |
> | PdfDocument.openAsset(String name, {String? password})       | Future<[PdfDocument](#PdfDocument)>       | Opening the specified asset.                                 | function | yes          |
> | PdfDocument.openData(FutureOr<Uint8List> data,     {String? password}) | Future<[PdfDocument](#PdfDocument)>       | Opening the PDF on memory.                                   | function | yes          |
> | PdfDocument.getPage(int pageNumber, {bool autoCloseAndroid = false, }) | Future<[PdfPage](#PdfPage)>               | Get page object. The first page is 1.                        | function | yes          |
> | PdfPage.render({required double width,required double height,   [PdfPageImageFormat](#PdfPageImageFormat) format = PdfPageImageFormat.jpeg,   String? backgroundColor,   Rect? cropRect,   int quality = 100,   bool forPrint = false,   @visibleForTesting bool removeTempFile = true, }) | Future<[PdfPageImage](#PdfPageImage)?>    | Render a full image of specified PDF file.                   | function | yes          |
> | PdfPage. createTexture()                                     | Future<[PdfPageTexture](#PdfPageTexture)> | Create a new Flutter `Texture`.                              | function | yes          |
> | PdfPage.close()                                              | Future<void>                              | Before open another page it is necessary to close the previous. | function | yes          |
> | PdfPageTexture.dispose()                                     | Future<void>                              | Release the object.                                          | function | yes          |
> | PdfPageTexture.updateRect({required String documentId,int destinationX = 0,int destinationY = 0,int? width,int? height,int sourceX = 0,int sourceY = 0,int? textureWidth,int? textureHeight,double? fullWidth,double? fullHeight,String? backgroundColor,bool allowAntiAliasing = true, }) | Future<bool>                              | Update texture's sub-rectangle                               | function | yes          |

## 4. Properties

### PdfDocument

| Name       | Description                  | Type   | ohos Support |
| ---------- | ---------------------------- | ------ | ------------ |
| sourceName | Needed for toString method   | String | yes          |
| id         | Document unique id.          | String | yes          |
| pagesCount | All pages count in document. | int    | yes          |

### PdfPage

| Name             | Description                  | Type                        | ohos Support |
| ---------------- | ---------------------------- | --------------------------- | ------------ |
| document         | PDF page image renderer      | [PdfDocument](#PdfDocument) | yes          |
| id               | Page unique id.              | String?                     | yes          |
| pageNumber       | Page number in document.     | int                         | yes          |
| width            | Page source width in pixels  | double                      | yes          |
| height           | Page source height in pixels | double                      | yes          |
| autoCloseAndroid |                              | bool                        | yes          |

### PdfPageImageFormat

| Name | Type | ohos Support |
| ---- | ---- | ------------ |
| jpeg | int  | yes          |
| png  | int  | yes          |
| webp | int  | yes          |

### PdfPageImage

| Name       | Description                            | Type                                      | ohos Support |
| ---------- | -------------------------------------- | ----------------------------------------- | ------------ |
| id         | Page unique id.                        | String?                                   | yes          |
| pageNumber | Page number.                           | int                                       | yes          |
| width      | Width of the rendered area in pixels.  | int?                                      | yes          |
| height     | Height of the rendered area in pixels. | int?                                      | yes          |
| bytes      | Image bytes                            | Uint8List                                 | yes          |
| format     | Target compression format              | [PdfPageImageFormat](#PdfPageImageFormat) | yes          |
| quality    | Target compression format quality      | int                                       | yes          |

### PdfPageTexture 

| Name       | Description     | Type    | ohos Support |
| ---------- | --------------- | ------- | ------------ |
| id         | Page unique id. | int     | yes          |
| pageId     | Page id.        | String? | yes          |
| pageNumber | Page number.    | int     | yes          |

## 5. Known Issues

## 6. **Others**

## 7. **License**

This project is licensed under [The MIT License (MIT)](https://gitcode.com/openharmony-sig/flutter_pdfx/blob/br_pdfx-v2.9.2_ohos/LICENSE).



> Template version: v0.0.1