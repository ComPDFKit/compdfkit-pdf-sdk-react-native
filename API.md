# ComPDFKit React Native API

## TypeScript

ComPDFKit React Native supports TypeScript. Types used in this document will be described using TypeScript types. Type information is automatically provided when encoding, and the exact type aliases and constants used in our custom types can be found in the [CPDFConfiguration](./src/configuration/CPDFConfiguration.ts) and [CPDFOptions](./src/configuration/CPDFOptions.ts) source folders.

## Image Annotations

`CPDFImageAnnotation` now supports multiple image source formats through factory methods aligned with the Flutter SDK.

Supported factories:

| API | Description |
| --- | --- |
| `CPDFImageAnnotation.fromBase64(...)` | Create an image annotation from a raw Base64 string. |
| `CPDFImageAnnotation.fromDataUri(...)` | Create an image annotation from a `data:image/...;base64,...` string. |
| `CPDFImageAnnotation.fromPath(...)` | Create an image annotation from a local file path. |
| `CPDFImageAnnotation.fromAsset(...)` | Create an image annotation from a bundled asset path. |
| `CPDFImageAnnotation.fromUri(...)` | Create an image annotation from a platform URI string. |

The legacy `image` constructor field remains supported for backward compatibility, but new integrations should prefer the factory methods above.

## ComPDFKit

ComPDFKit contains static methods for global library initialization, configuration, and utility methods.

### init_

Initialize the ComPDFKit SDK offline using your ComPDFKit commercial license key. Please contact our sales to obtain a trial license.

Parameters:

| Name    | Type   | Description                |
| ------- | ------ | -------------------------- |
| license | String | Your ComPDFKit license key |

Returns a Promise.

| Name   | Type    | Description                                                                    |
| ------ | ------- | ------------------------------------------------------------------------------ |
| result | boolean | Returns ``true`` if initialization is successful, otherwise returns ``false``. |

```tsx
ComPDFKit.init_('your compdfkit license')
```

### initialize

Use your ComPDFKit commercial license key to initialize the ComPDFKit SDK using online authentication. Please contact our sales to obtain a trial license.

Parameters:

| Name                 | Type   | Description                                                 |
| -------------------- | ------ | ----------------------------------------------------------- |
| androidOnlineLicense | string | Your ComPDFKit for React Native Android online license key. |
| iosOnlineLicense     | string | Your ComPDFKit for React Native iOS online license key.     |

Returns a Promise.

| Name   | Type    | Description                                                                    |
| ------ | ------- | ------------------------------------------------------------------------------ |
| result | boolean | Returns ``true`` if initialization is successful, otherwise returns ``false``. |

```tsx
ComPDFKit.initialize('android online license', 'ios online license')
```

### initWithPath

Initializes the ComPDFKit SDK using a license XML file. This method automatically detects whether to use **offline** or **online** verification.

Parameters:

| Name        | Type   | Description                  |
| ----------- | ------ | ---------------------------- |
| licensePath | string | Path to the license XML file |

Returns a Promise.

| Name   | Type    | Description                                                                    |
| ------ | ------- | ------------------------------------------------------------------------------ |
| result | boolean | Returns ``true`` if initialization is successful, otherwise returns ``false``. |

```tsx
// Android: Place the XML file under android/app/src/main/assets
await ComPDFKit.initWithPath('assets://license_key_android.xml')

// iOS: Place the XML file in the iOS root directory (next to AppDelegate)
await ComPDFKit.initWithPath('license_key_ios.xml')

// Alternatively, use an absolute file path
await ComPDFKit.initWithPath('/data/data/your.package.name/files/license_key.xml')
```

### getVersionCode

Get the version number of the ComPDFKit SDK.

For example: '2.0.1'

Returns a Promise.

| Name        | Type   | Description                              |
| ----------- | ------ | ---------------------------------------- |
| versionCode | String | the version number of the ComPDFKit SDK. |

```tsx
ComPDFKit.getVersionCode().then((versionCode : string) => {
  console.log('ComPDFKit SDK Version:', versionCode)
})
```

### getSDKBuildTag

Get the build tag of the ComPDFKit PDF SDK.

For example: "build_beta_2.0.0_42db96987_202404081007"

Returns a Promise.

| Name     | Type   | Description                             |
| -------- | ------ | --------------------------------------- |
| buildTag | String | the build tag of the ComPDFKit PDF SDK. |

```tsx
ComPDFKit.getSDKBuildTag().then((buildTag : string) => {
  console.log('ComPDFKit Build Tag:', buildTag)
})
```

### openDocument

Used to present a PDF document.

Parameters:

| Name          | Type   | Description                                                                  |
| ------------- | ------ | ---------------------------------------------------------------------------- |
| document      | string | The path to the PDF document to be presented.                                |
| password      | string | PDF document password.                                                       |
| configuration | string | Configuration objects to customize the appearance and behavior of ComPDFKit. |

* (Android) For local storage file path:

```tsx
document = '/storage/emulated/0/Download/PDF_document.pdf'
ComPDFKit.openDocument(document, '', ComPDFKit.getDefaultConfig({}))
```

* (Android) For content Uri:

```tsx
document = 'content://...'
ComPDFKit.openDocument(document, '', ComPDFKit.getDefaultConfig({}))
```

* (Android) For assets path:

```tsx
document = "file:///android_asset/..."
ComPDFKit.openDocument(document, '', ComPDFKit.getDefaultConfig({}))
```

* (iOS) For app bundle file path:

```tsx
document = 'pdf_document.pdf'
ComPDFKit.openDocument(document, '', ComPDFKit.getDefaultConfig({}))
```

### getDefaultConfig

When using the `ComPDFKit.openDocument` method or the `CPDFReaderView` UI component to display a PDF file, you need to pass configuration parameters to customize the UI features and PDF view properties. `ComPDFKit` provides default configuration parameters through `ComPDFKit.getDefaultConfig`. You can retrieve them using the following example:

```tsx
ComPDFKit.getDefaultConfig({})
```

You can modify certain parameters to meet your requirements. Here are some usage examples:

1. Setting the initial display mode and available mode list. The following code is an example that enables only the viewer mode and annotation mode:

```tsx
ComPDFKit.getDefaultConfig({
  modeConfig: {
    initialViewMode: CPDFViewMode.VIEWER,
    availableViewModes: [
      CPDFViewMode.VIEWER,
      CPDFViewMode.ANNOTATIONS
    ]
  }
})
```

2. Setting the enabled annotation types and the default annotation attribute values list. For example, enabling only note annotations and setting the color and transparency of note annotations:

```tsx
ComPDFKit.getDefaultConfig({
  annotationsConfig:{
    availableType:[
      CPDFAnnotationType.NOTE
    ],
    availableTools:[
      CPDFConfigTool.SETTING,
      CPDFConfigTool.UNDO,
      CPDFConfigTool.REDO
    ],
    initAttribute:{
      note:{
        color: '#1460F3',
        alpha: 255
      }
    }
  }
})
```

3.Setting the display mode and page turning direction:

```tsx
ComPDFKit.getDefaultConfig({
  readerViewConfig:{
    displayMode: CPDFDisplayMode.DOUBLE_PAGE,
    verticalMode: false
  }
})
```

For more configuration parameter descriptions, please see [CPDFCONFIGURATION.md](./CONFIGURATION.md).

### removeSignFileList

Delete the signature saved in the electronic signature annotation list.

Returns a Promise.

| Name   | Type    | Description                                                                   |
| ------ | ------- | ----------------------------------------------------------------------------- |
| result | boolean | Returns `true` if the deletion was successful, otherwise returns `false`. |

```tsx
ComPDFKit.removeSignFileList();
```

### pickFile

Opens the system file picker to select a PDF document.

Returns a Promise.

| Name   | Type   | Description                        |
| ------ | ------ | ---------------------------------- |
| result | string | Returns the selected PDF file path |

```tsx
String? path = ComPDFKit.pickFile();
```

### setImportFontDir

Imports font files to support displaying additional languages.
mported fonts will appear in the font list for FreeText annotations and text editing.

**Note:** Fonts must be imported before initializing the SDK.

steps to import fonts:

1. Copy the fonts you want to import into a custom folder.
2. Call `setImportFontDir` with the folder path as a parameter.
3. Initialize the SDK using `ComPDFKit.init_`.

Parameters:

| Name       | Type   | Description                                             |
| ---------- | ------ | ------------------------------------------------------- |
| fontDir    | string | The path to the folder containing font files to import. |
| addSysFont | string | Whether to include system fonts in the font list.       |

Returns a Promise.

| Name   | Type | Description                                                |
| ------ | ---- | ---------------------------------------------------------- |
| result | bool | Returns true if the setting is successful, otherwise false |

```tsx
// Set the font directory
ComPDFKit.setImportFontDir('fontdir', true);
// Initialize the ComPDFKit SDK
ComPDFKit.init_('your license key');
```

### createUri

This method is supported only on the Android platform. It is used to create a URI for saving a file on the Android device.
The file is saved in the `Downloads` directory by default, but you can specify a subdirectory within `Downloads` using the [childDirectoryName] parameter. If the [childDirectoryName] is not provided, the file will be saved directly in the `Downloads` directory.
The [fileName] parameter is required to specify the name of the file (e.g., `test.pdf`).

Parameters:

| Name               | Type   | Description                                                   |
| ------------------ | ------ | ------------------------------------------------------------- |
| fileName           | string | specifies the name of the file, for example `test.pdf`.     |
| childDirectoryName | string | specifies a subdirectory within the `Downloads` folder.     |
| mimeType           | string | the MIME type of the file, defaulting to `application/pdf`. |

Returns a Promise.

| Name | Type   | Description                           |
| ---- | ------ | ------------------------------------- |
| uri  | string | Returns the uri used to save the file |

```tsx
const uri: string = await ComPDFKit.createUri('test.pdf', '', 'application/pdf');
```

## CPDFReaderView - Props

### Layout and System Bars (Android 15+)

`CPDFReaderView` fills exactly the frame your React Native layout gives it and does not add padding for the status bar, navigation bar, or display cutout. Apps targeting Android SDK 35 or higher are drawn edge-to-edge on Android 15 and later (the opt-out was removed in Android 16), so a reader that extends to the bottom of the screen puts its bottom toolbar under the navigation bar, where it cannot be tapped.

Keep the reader inside the safe area in your layout, for example with `react-native-safe-area-context`:

```tsx
import { SafeAreaView } from 'react-native-safe-area-context';

<SafeAreaView style={{ flex: 1 }}>
  <CPDFReaderView
    document={document}
    configuration={ComPDFKit.getDefaultConfig({})}
    style={{ flex: 1 }}
  />
</SafeAreaView>
```

`SafeAreaView` avoids all edges by default, which also covers the side navigation bar and display cutout in landscape. If you use `edges`, include `'bottom'` (and `'left'`/`'right'` for landscape) whenever the reader reaches that edge of the screen. The `SafeAreaView` exported by `react-native` has no effect on Android.

### Open Document

`CPDFReaderView` is a React component designed to display PDF documents. Below are details about the required `document` prop.

#### document

Specifies the path or URI of the PDF document to be displayed.

* **Type:** `string`
* **Required:** Yes

**Usage Examples:

* (Android) For local storage file path:

```tsx
<CPDFReaderView
	document={'/storage/emulated/0/Download/PDF_document.pdf'}/>
```

* (Android) For content Uri:

```tsx
<CPDFReaderView
	document={'content://...'}/>
```

* (Android) For assets path:

```tsx
<CPDFReaderView
	document={'file:///android_asset/...'}/>
```

* (iOS) For app bundle file path:

```tsx
<CPDFReaderView
	document={'pdf_document.pdf'}/>
```

#### password

The password to open the document is an optional parameter.

* **Type:** `string`

**Usage Examples:**

```tsx
<CPDFReaderView
	document={'pdf_document.pdf'}
  password={'password'}/>
```

#### configuration

Used to pass configuration parameters when rendering a PDF file to customize UI features and PDF view properties. `ComPDFKit` provides default configuration parameters through `ComPDFKit.getDefaultConfig`.

* **Type:**`string`
* **Required:** Yes

**Usage Examples:**

```tsx
<CPDFReaderView
  document={samplePDF}
  configuration={ComPDFKit.getDefaultConfig({

  })}
  style={{flex:1}}
  />
```

#### onViewCreated

Used to callback when the `CPDFReaderView` component has been created and is now in a usable state.
**Usage Examples:**

```tsx
<CPDFReaderView
  document={samplePDF}
  configuration={ComPDFKit.getDefaultConfig({})}
  style={{flex:1}}
  onViewCreated={()=>{
    // you can use pdfReaderRef to call API methods
  }}
  />
```

#### onIOSClickBackPressed

Invoked when the user taps the back button located on the left side of the top navigation bar.

```tsx
<CPDFReaderView
  document={samplePDF}
  configuration={ComPDFKit.getDefaultConfig({})}
  style={{flex:1}}
  onIOSClickBackPressed={()=>{
    // handle back button press
  }}
  />
```

#### onTapMainDocArea

Invoked when the user taps the main document area.
When `uiVisibilityMode` is set to `automatic`, this callback can be used to toggle the visibility of the top and bottom toolbars.

```tsx
<CPDFReaderView
  document={samplePDF}
  configuration={ComPDFKit.getDefaultConfig({})}
  style={{flex:1}}
  onTapMainDocArea={()=>{
    // handle tap on main document area
  }}
  />
```

#### onFullScreenChanged

Invoked when the full-screen mode is toggled.

```tsx
<CPDFReaderView
  document={samplePDF}
  configuration={ComPDFKit.getDefaultConfig({})}
  style={{flex:1}}
  onFullScreenChanged={(isFullScreen:boolean)=>{
    // handle full-screen mode change
  }}
  />
```

### Document

#### open

Reopens a specified document in the current `CPDFReaderView` component.

Parameters:

| Name     | Type   | Description                                                |
| -------- | ------ | ---------------------------------------------------------- |
| document | string | The file path of the PDF document.                         |
| password | string | The password for the document, which can be null or empty. |

Returns a Promise.

| Name   | Type | Description                                                                                      |
| ------ | ---- | ------------------------------------------------------------------------------------------------ |
| result | bool | A promise that resolves to `true` if the document is successfully opened, otherwise `false`. |

```tsx
await pdfReaderRef.current?._pdfDocument.open(document, 'password');
```

#### hasChange

Checks whether the document has been modified.

Returns a Promise.

Promise Parameters:

| Name      | Type    | Description                                                                                |
| --------- | ------- | ------------------------------------------------------------------------------------------ |
| hasChange | boolean | `true`: The document has been modified,   `false`: The document has not been modified. |

```tsx
const hasChange = await pdfReaderRef.current?.hasChange();
```

#### save

Save the current document changes.

Returns a Promise.

Promise Parameters:

| Name   | Type    | Description                                                     |
| ------ | ------- | --------------------------------------------------------------- |
| result | boolean | **true**: Save successful,``**false**: Save failed. |

```js
const saveResult = await pdfReaderRef.current.save();
```

#### saveAs

Saves the document to the specified directory.

Parameters:

| Name           | Type    | Description                                                        |
| -------------- | ------- | ------------------------------------------------------------------ |
| savePath       | string  | Specifies the path where the document should be saved.             |
| removeSecurity | boolean | Whether to remove the document's password.                         |
| fontSubset     | boolean | Whether to embed font subsets into PDF. Defaults to**true**. |

Returns a Promise.

| Name   | Type | Description                                                                  |
| ------ | ---- | ---------------------------------------------------------------------------- |
| result | bool | Returns `true` if the document is saved successfully, otherwise `false`. |

```tsx
const savePath = '/data/user/0/com.compdfkit.flutter.example/cache/temp/PDF_Document.pdf';
// android platfrom support uri, for example:
const savePath = 'content://media/external/file/1000045118';
const removeSecurity = false;
const fontSubset = true;
const result = await pdfReaderRef.current?._pdfDocument.saveAs(savePath, removeSecurity, fontSubset);
```

#### createWatermark

Creates a text or image watermark in the current document. This API modifies the in-memory document only; call `save()` or `saveAs()` when you need to persist the change.

```tsx
import { createTextWatermark, createImageWatermark } from '@compdfkit_pdf_sdk/react_native';

await pdfReaderRef.current?._pdfDocument.createWatermark(
  createTextWatermark({
    textContent: 'Confidential',
    pages: [0, 1],
    textColor: '#FF0000',
    fontSize: 28,
    opacity: 0.75,
  })
);

await pdfReaderRef.current?._pdfDocument.createWatermark(
  createImageWatermark({
    imagePath: '/path/to/logo.png',
    pages: [0],
    scale: 0.5,
  })
);
```

#### removeAllWatermarks

Removes all watermarks in the current document.

```tsx
const removedAll = await pdfReaderRef.current?._pdfDocument.removeAllWatermarks();
```

#### onSaveDocument

function, optional

This function will be called when the document is saved.

Parameters:

| Name       | Type | Description             |
| ---------- | ---- | ----------------------- |
| pageNumber | int  | the current page number |

```tsx
<CPDFReaderView
	onSaveDocument={()=>{}}
	/>
```

#### getFileName

Gets the file name of the PDF document.

Returns a Promise.

| Name   | Type   | Description                             |
| ------ | ------ | --------------------------------------- |
| result | string | Gets the file name of the PDF document. |

```tsx
const fileName = await pdfReaderRef.current?._pdfDocument.getFileName();
```

#### isImageDoc

Checks if the PDF document is an image document. This is a time-consuming operation that depends on the document size.

Returns a Promise.

| Name   | Type    | Description                                                                              |
| ------ | ------- | ---------------------------------------------------------------------------------------- |
| result | boolean | Return `true` if the document is a scanned image document, otherwise return `false`. |

```tsx
const isImageDoc = await pdfReaderRef.current?._pdfDocument.isImageDoc();
```

#### getDocumentPath

Retrieves the path of the current document.

Returns a Promise.

| Name | Type   | Description                                 |
| ---- | ------ | ------------------------------------------- |
| path | string | Retrieves the path of the current document. |

```tsx
const documentPath = await pdfReaderRef.current?._pdfDocument.getDocumentPath();
```

#### getPdfStandardType

Returns the PDF standard the current document declares conformance with. A plain PDF
resolves to `'pdf'`.

Returns a Promise.

| Name | Type                  | Description                                                                                                                                                                                            |
| ---- | --------------------- | ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------ |
| type | CPDFPdfStandardType   | One of `pdf`, `pdf_a_1a`, `pdf_a_1b`, `pdf_a_2a`, `pdf_a_2u`, `pdf_a_2b`, `pdf_a_3a`, `pdf_a_3u`, `pdf_a_3b`, `pdf_x_1a`, `pdf_x_3`, `pdf_x_4`, `pdf_e_1`, `pdf_e_2`, `pdf_ua_1`, `pdf_vt_1`, `pdf_vt_2`. |

```tsx
const standard = await pdfReaderRef.current?._pdfDocument.getPdfStandardType();
```

#### convertToPdfStandard

Converts the document to the given PDF standard and writes the result to `outputPath`.
The opened document, its file, and the reader stay unchanged; no reload happens. On iOS the SDK
converts a copy of the in-memory document, so pending ink and content edits are committed and
included. On Android a separately opened copy of the source file is converted, so unsaved changes
are not included; save first.

`outputPath` must be writable, its parent directory must already exist, and it must differ
from the current document path. Encrypted documents must be saved without a password first.

On iOS, `pdf` and `pdf_e_2` are not conversion targets and reject with `UNSUPPORTED_PDF_STANDARD`.

Returns a Promise.

| Name       | Type                    | Description                                                                                                                                            |
| ---------- | ----------------------- | ------------------------------------------------------------------------------------------------------------------------------------------------------ |
| outputPath | string                  | Destination path of the converted copy.                                                                                                                 |
| type       | CPDFPdfStandardType     | Target standard.                                                                                                                                        |
| fontSubset | boolean                 | Optional, defaults to `true`. The only setting the native entry point accepts: the ICC output intent is produced by the SDK itself. |
| result     | boolean                 | Whether the converted copy was written.                                                                                                                 |

Error codes: `INVALID_OUTPUT_PATH`, `DOCUMENT_INVALID`, `ENCRYPTED_DOCUMENT_NOT_CONVERTIBLE`,
`PDF_STANDARD_CONVERT_FAILED`, `PDF_STANDARD_SAVE_FAILED`, `UNSUPPORTED_PDF_STANDARD` (iOS only).

```tsx
await pdfReaderRef.current?._pdfDocument.convertToPdfStandard(
  '/documents/contract-pdfa2b.pdf',
  'pdf_a_2b',
);
```
### Viewer

#### setMargins

Set the current PDF view margin.

Parameters:

| Name   | Type | Description   |
| ------ | ---- | ------------- |
| left   | int  | margin left   |
| top    | int  | margin top    |
| right  | int  | margin right  |
| bottom | int  | margin bottom |

```tsx
await pdfReaderRef.current?.setMargins(10,10,10,10);
```

#### setPageSpacing

Sets the spacing between pages. This method is supported only on the `Android` platform.

- For the `iOS` platform, use the `setMargins`method instead.The spacing between pages is equal to the value of `CPDFEdgeInsets.top`.

Parameters:

| Name        | Type | Description                         |
| ----------- | ---- | ----------------------------------- |
| pageSpacing | int  | The space between pages, in pixels. |

```tsx
await pdfReaderRef.current?.setPageSpacing(10);
```

> Note: This method only supports the Android platform.

#### setScale

Set the page scale, Value Range: **1.0~5.0**

Parameters:

| Name  | Type   | Description |
| ----- | ------ | ----------- |
| scale | number | scale value |

```tsx
await pdfReaderRef.current?.setScale(2.0);
```

#### getScale

Get the current page scale

Returns a Promise.

| Name   | Type   | Description                                 |
| ------ | ------ | ------------------------------------------- |
| result | number | Returns the zoom ratio of the current page. |

```tsx
const scale = await pdfReaderRef.current?.getScale();
```

#### setCanScale

Whether allow to scale.

Parameters:

| Name     | Type    | Description |
| -------- | ------- | ----------- |
| canScale | boolean | scale value |

```tsx
await pdfReaderRef.current?.setCanScale(false);
```

> Note: This method only supports the Android platform.

#### setReadBackgroundColor

Sets background color of reader.

Parameters:

| Name  | Type       | Description |
| ----- | ---------- | ----------- |
| theme | CPDFThemes |             |

```tsx
await pdfReaderRef.current?.setReadBackgroundColor(CPDFThemes.LIGHT);
```

**Explanation of Themes**

| Mode   | Description                                                                                                                                 | Option Values     |
| ------ | ------------------------------------------------------------------------------------------------------------------------------------------- | ----------------- |
| LIGHT  | Uses a white background and black text, suitable for reading in well-lit environments.                                                      | CPDFThemes.LIGHT  |
| DARK   | Uses a dark background and light text, suitable for reading in low-light environments.                                                      | CPDFThemes.DARK   |
| SEPIA  | Use a beige background for users who are used to reading on paper.                                                                          | CPDFThemes.SEPIA  |
| RESEDA | Soft light green background reduces discomfort from high brightness and strong contrast when reading, effectively relieving visual fatigue. | CPDFThemes.RESEDA |

#### getReadBackgroundColor

Get background color of reader.

Returns a Promise.

| Name   | Type       | Description |
| ------ | ---------- | ----------- |
| result | CPDFThemes |             |

```tsx
CPDFThemes theme = await pdfReaderRef.current?.getReadBackgroundColor();
```

#### setFormFieldHighlight

Sets whether to display highlight Form Field.

Parameters:

| Name                 | Type    | Description                           |
| -------------------- | ------- | ------------------------------------- |
| isFormFieldHighlight | boolean | true to display highlight Form Field. |

```tsx
await pdfReaderRef.current?.setFormFieldHighlight(true);
```

#### isFormFieldHighlight

Whether to display highlight Form Field.

Returns a Promise.

| Name   | Type    | Description                              |
| ------ | ------- | ---------------------------------------- |
| result | boolean | Is the form field currently highlighted? |

```tsx
const isFormFieldHighlight = await pdfReaderRef.current?.isFormFieldHighlight();
```

#### setLinkHighlight

Sets whether to display highlight Link.

Parameters:

| Name            | Type    | Description                |
| --------------- | ------- | -------------------------- |
| isLinkHighlight | boolean | Whether to highlight Link. |

```tsx
await pdfReaderRef.current?.setLinkHighlight(true);
```

#### isLinkHighlight

Whether to display highlight Link.

Returns a Promise.

| Name   | Type    | Description |
| ------ | ------- | ----------- |
| result | boolean |             |

```tsx
const isLinkHighlight = await pdfReaderRef.current?.isLinkHighlight();
```

#### setVerticalMode

Sets whether it is vertical scroll mode.

Parameters:

| Name           | Type    | Description                         |
| -------------- | ------- | ----------------------------------- |
| isVerticalMode | boolean | Whether it is vertical scroll mode. |

```tsx
await pdfReaderRef.current?.setVerticalMode(true);
```

#### isVerticalMode

Whether it is vertical scroll mode.

Returns a Promise.

| Name   | Type    | Description                                                                    |
| ------ | ------- | ------------------------------------------------------------------------------ |
| result | boolean | Returns `true` for vertical scrolling and `false` for horizontal scrolling |

```tsx
await pdfReaderRef.current?.isVerticalMode();
```

#### setContinueMode

Sets whether it is continuous scroll mode.

Parameters:

| Name           | Type    | Description                           |
| -------------- | ------- | ------------------------------------- |
| isContinueMode | boolean | Whether it is continuous scroll mode. |

```tsx
await pdfReaderRef.current?.setContinueMode(true);
```

#### isContinueMode

Whether it is continuous scroll mode.

Returns a Promise.

| Name   | Type    | Description                                                                        |
| ------ | ------- | ---------------------------------------------------------------------------------- |
| result | boolean | Returns `true` if the page is scrolled continuously, otherwise returns `false` |

```tsx
await pdfReaderRef.current?.isContinueMode();
```

#### setDoublePageMode

Sets whether it is double page mode.

Parameters:

| Name             | Type    | Description                     |
| ---------------- | ------- | ------------------------------- |
| isDoublePageMode | boolean | Whether it is double page mode. |

```tsx
await pdfReaderRef.current?.setDoublePageMode(true);
```

#### isDoublePageMode

Whether it is double page mode.

Returns a Promise.

| Name   | Type    | Description                                                                     |
| ------ | ------- | ------------------------------------------------------------------------------- |
| result | boolean | Returns `true` if double page display is enabled, otherwise returns `false` |

```tsx
await pdfReaderRef.current?.isDoublePageMode();
```

```tsx
await pdfReaderRef.current?.isContinueMode();
```

#### setCoverPageMode

Sets whether it is cover page mode.

Parameters:

| Name            | Type    | Description                                   |
| --------------- | ------- | --------------------------------------------- |
| isCoverPageMode | boolean | Whether to display the document in cover form |

```tsx
await pdfReaderRef.current?.setCoverPageMode(true);
```

#### isCoverPageMode

Whether it is cover page mode.

Returns a Promise.

| Name   | Type    | Description                                                                      |
| ------ | ------- | -------------------------------------------------------------------------------- |
| result | boolean | Returns `true` if the document cover is displayed, otherwise returns `false` |

```tsx
await pdfReaderRef.current?.isCoverPageMode();
```

#### setCropMode

Sets whether it is crop mode.

Parameters:

| Name       | Type    | Description              |
| ---------- | ------- | ------------------------ |
| isCropMode | boolean | Whether it is crop mode. |

```tsx
await pdfReaderRef.current?.setCropMode(true);
```

#### isCropMode

Whether it is cover page mode.

Returns a Promise.

| Name   | Type    | Description                                                                        |
| ------ | ------- | ---------------------------------------------------------------------------------- |
| result | boolean | Returns `true` if the current mode is clipping mode, otherwise returns `false` |

```tsx
await pdfReaderRef.current?.isCropMode();
```

#### setPageSameWidth

In the single page mode, set whether all pages keep the same width and the original page keeps the same width as readerView.

Parameters:

| Name            | Type    | Description                                                                                                                         |
| --------------- | ------- | ----------------------------------------------------------------------------------------------------------------------------------- |
| isPageSameWidth | boolean | true: All pages keep the same width, the original state keeps the same width as readerView; false: Show in the actual width of page |

```tsx
await pdfReaderRef.current?.setPageSameWidth(true);
```

> Note: This method only supports the Android platform.

#### isPageInScreen

Gets whether the specified `pageIndex` is displayed on the screen

Parameters:

| Name      | Type | Description |
| --------- | ---- | ----------- |
| pageIndex | int  | page index  |

```tsx
const isPageInScreen = await pdfReaderRef.current?.isPageInScreen(1);
```

> Note: This method only supports the Android platform.

#### setFixedScroll

Sets whether to fix the position of the non-swipe direction when zooming in for reading.

Parameters:

| Name          | Type    | Description              |
| ------------- | ------- | ------------------------ |
| isFixedScroll | boolean | Whether to fix scrolling |

```tsx
await pdfReaderRef.current?.setFixedScroll(true);
```

> Note: This method only supports the Android platform.

#### setViewMode

Switch the mode displayed by the current CPDFReaderWidget.

Parameters:

| Name     | Type         | Description              |
| -------- | ------------ | ------------------------ |
| viewMode | CPDFViewMode | The view mode to display |

```tsx
await pdfReaderRef.current?.setViewMode(CPDFViewMode.VIEWER);
```

> The old method name `setPreviewMode` is still available as a deprecated alias for backward compatibility.

#### getViewMode

Get the currently displayed mode.

Returns a Promise.

| Name     | Type         | Description                               |
| -------- | ------------ | ----------------------------------------- |
| viewMode | CPDFViewMode | Returns the currently displayed view mode |

```tsx
const mode = await pdfReaderRef.current?.getViewMode();
```

> The old method name `getPreviewMode` is still available as a deprecated alias for backward compatibility.

#### showThumbnailView

Displays the thumbnail view. When [editMode] is `true`,  the page enters edit mode, allowing operations such as insert, delete, extract, etc.

Returns a Promise.

| Name     | Type    | Description                 |
| -------- | ------- | --------------------------- |
| editMode | boolean | Whether to enable edit mode |

```tsx
await pdfReaderRef.current?.showThumbnailView(true);
```

#### showBotaView

Displays the BOTA view, which includes the document outline, bookmarks, and annotation list.

```tsx
await pdfReaderRef.current?.showBotaView();
```

#### showAddWatermarkView

Displays the BOTA view, which includes the document outline, bookmarks, and annotation list.

```tsx
await pdfReaderRef.current?.showAddWatermarkView();
```

#### showSecurityView

Displays the document security settings view, allowing users to configure document security options.

```tsx
await pdfReaderRef.current?.showSecurityView();
```

#### showDisplaySettingView

Displays the display settings view, where users can configure options such as scroll direction, scroll mode, and themes.

```tsx
await pdfReaderRef.current?.showDisplaySettingView();
```

#### showDocumentInfoView

Displays the native document information view.

- Android: opens the native document info dialog.
- iOS: currently reserved only; calling it resolves immediately and does not show a dialog.

```tsx
await pdfReaderRef.current?.showDocumentInfoView();
```

#### enterSnipMode

Enters snip mode, allowing users to capture screenshots.

```tsx
await pdfReaderRef.current?.enterSnipMode();
```

#### exitSnipMode

Enters snip mode, allowing users to capture screenshots.

```tsx
await pdfReaderRef.current?.exitSnipMode();
```

#### printDocument

Invokes the system's print service to print the current document.

```tsx
await pdfReaderRef.current?._pdfDocument.printDocument();
```

#### renderPage

Renders the specified page to a base64-encoded image string.

Parameters:

| Name            | Type   | Description                                                                        |
| --------------- | ------ | ---------------------------------------------------------------------------------- |
| pageIndex       | number | the index of the page to render                                                    |
| width           | number | the width of the rendered image                                                    |
| height          | number | the height of the rendered image                                                   |
| backgroundColor | string | the background color of the rendered page.**only Android Platform support.** |
| drawAnnot       | bool   | whether to draw annotations.**only Android Platform support.**               |
| drawForm        | bool   | whether to draw forms.**only Android Platform support.**                     |

```tsx
// get pageSize
const pageSize =await pdfReaderRef.current?._pdfDocument.getPageSize(pageIndex);
const base64Image = await pdfReaderRef.current?._pdfDocument.renderPage(0, pageSize.width, pageSize.height, '#FFFFFF', true, true);

<Image
    style={{width: '100%', height: '100%'}}
    source={{uri: CPDFImageUtil.base64ToUri(base64Image)}}/>
```

#### renderAnnotationAppearance

Renders the current appearance of an annotation to a base64-encoded image string.

Parameters:

| Name | Type | Description |
| --------------- | ------ | ---------------------------------------------------------------------------------- |
| annotation | CPDFAnnotation | The target annotation to render. The annotation must include a valid page and uuid. |
| options.scale | number | Render scale multiplier. Defaults to 3.0. Ignored when both targetWidth and targetHeight are provided. |
| options.targetWidth | number | Optional target width in pixels. When only width is provided, height is resolved proportionally. |
| options.targetHeight | number | Optional target height in pixels. When only height is provided, width is resolved proportionally. |
| options.compression | 'png' \| 'jpeg' | Output image compression format. Defaults to png. |
| options.quality | number | JPEG quality from 1 to 100. Defaults to 100. PNG ignores this value. |

```tsx
const page = pdfReaderRef.current?._pdfDocument.pageAtIndex(0);
const annotations = await page?.getAnnotations();
const annotation = annotations?.[0];

if (annotation) {
  const base64Image = await pdfReaderRef.current?._pdfDocument.renderAnnotationAppearance(
    annotation,
    {
      scale: 4,
      compression: 'png',
      quality: 100,
    }
  );

  <Image
      style={{width: '100%', height: '100%'}}
      source={{uri: CPDFImageUtil.base64ToUri(base64Image)}}/>
}
```

#### dismissContextMenu

Dismiss the context menu if it is displayed.

```tsx
await pdfReaderRef.current?.dismissContextMenu();
```

#### showSearchTextView

Displays the text search view, allowing users to search for text within the document.

```tsx
await pdfReaderRef.current?.showSearchTextView();
```

#### hideSearchTextView

Hides the text search view if it is currently displayed.

```tsx
await pdfReaderRef.current?.hideSearchTextView();
```

### Page

#### setDisplayPageIndex

Jump to the index page.

Parameters:

| Name      | Type        | Description                                                                |
| --------- | ----------- | -------------------------------------------------------------------------- |
| pageIndex | int         | Jump to page number                                                        |
| rectList  | CPDFRectF[] | The rects to be visible in the page. The rect is in PDF coordinate system. |

```tsx
await pdfReaderRef.current?.setDisplayPageIndex(1);

// jump to page number 1, and display the specified area of the page
const rectList = [new CPDFRectF(0,0,100,100)];
// Clear the rectangles drawn on the page
await pdfReaderRef.current?.clearDisplayRect();
```

#### getCurrentPageIndex

get current page index.

Returns a Promise.

Promise Parameters:

| Name      | Type | Description                                            |
| --------- | ---- | ------------------------------------------------------ |
| pageIndex | int  | Returns the page index of the current document display |

```tsx
const pageIndex = await pdfReaderRef.current?.getCurrentPageIndex();
```

#### onPageChanged

function, optional

This function is called when the page number has been changed.

Parameters:

| Name       | Type | Description             |
| ---------- | ---- | ----------------------- |
| pageNumber | int  | the current page number |

```tsx
<CPDFReaderView
	onPageChanged={(pageIndex:number)=>{
	}}
  />
```

#### getPageCount

Get the total number of pages in the current document

Returns a Promise.

Promise Parameters:

| Name  | Type | Description                                           |
| ----- | ---- | ----------------------------------------------------- |
| count | int  | Get the total number of pages in the current document |

```tsx
const pageCount = await pdfReaderRef.current?._pdfDocument.getPageCount();
```

#### getPageSize

Get the size of the specified page.

Parameters:

| Name      | Type   | Description           |
| --------- | ------ | --------------------- |
| pageIndex | number | specified page index. |

```tsx
const pageSize = await pdfReaderRef.current?._pdfDocument.getPageSize(0);
```

#### importDocument

Imports another PDF document and inserts it at a specified position in the current document.

Parameters:

| Name           | Type          | Description                                                                                                                                                                              |
| -------------- | ------------- | ---------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| filePath       | string        | The path of the PDF document to import. Must be a valid, accessible path on the device.                                                                                                  |
| pages          | Array[number] | The collection of pages to import, represented as an array of integers. If `null` or an empty array is passed, the entire document will be imported.                                   |
| insertPosition | number        | The position to insert the external document into the current document. This value must be provided. If not specified, the document will be inserted at the end of the current document. |
| password       | string        | The password for the document, if it is encrypted. If the document is not encrypted, an empty string `''` can be passed.                                                               |

Returns a Promise.

| Name   | Type | Description                                                                                                                                                                   |
| ------ | ---- | ----------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| result | bool | Returns a `Promise<boolean>` indicating whether the document import was successful.`<br>`\- `true` indicates success `<br>`\- `false` or an error indicates failure |

```tsx
// Define the file path of the document to import
// For local files (e.g., from app cache):
const filePath = '/data/user/0/com.compdfkit.flutter.example/cache/temp/PDF_Document.pdf';
// For Android content URIs (e.g., from media storage):
const filePath = 'content://media/external/file/1000045118';

// Specify the pages to import. An empty array [] imports all pages.
// In this example, only the first page (index 0) is imported.
const pages = [0];

// Define the position to insert the imported pages.
// 0 means inserting at the beginning of the document.
const insertPosition = 0;

// Provide the document password if encrypted. Leave empty if not required.
const password = '';

// Import the document into the PDF reader.
const importResult = await pdfReaderRef.current?._pdfDocument.importDocument(
  filePath,
  pages,
  insertPosition,
  password
);
```

#### splitDocumentPages

Splits the specified pages from the current document and saves them as a new document.

This function extracts the given pages from the current PDF document and saves them as a new document at the provided save path.

Parameters:

| Name     | Type          | Description                                    |
| -------- | ------------- | ---------------------------------------------- |
| savePath | string        | The path where the new document will be saved. |
| pages    | Array[number] | Pages to extract from the current document.    |

Returns a Promise.

| Name   | Type | Description                                                                                   |
| ------ | ---- | --------------------------------------------------------------------------------------------- |
| result | bool | A Promise that resolves to `true` if the operation is successful, or `false` if it fails. |

```tsx
const savePath = '/data/user/0/com.compdfkit.flutter.example/cache/temp/PDF_Document.pdf';
// Pages to extract from the current document
const pages = [0, 1, 2];
const result = await pdfReaderRef.current?.splitDocumentPages(savePath, pages);
```

#### extractImages

Extracts images from the current document into an output directory.

The `directoryPath` argument is a directory path, not a single file path. The SDK writes images directly into this directory, creates it when needed, and does not clear existing files, create an extra child directory, or filter old files already in the directory.

Parameters:

| Name          | Type                | Description                                                          |
| ------------- | ------------------- | -------------------------------------------------------------------- |
| directoryPath | string              | The actual output directory where extracted images will be saved.    |
| pages         | Array[number] \| null | Zero-based page indexes. Empty, omitted, or null means all pages. |

Returns a Promise.

| Name          | Type          | Description                                               |
| ------------- | ------------- | --------------------------------------------------------- |
| success       | bool          | Whether the native extraction operation completed.        |
| count         | number        | Number of files returned from the output directory scan.  |
| directoryPath | string        | The output directory used for extraction.                 |
| imagePaths    | Array[string] | Full paths of image files found in the output directory.  |

```tsx
const directoryPath = '/data/user/0/com.example/files/extracted-images';
const result = await pdfReaderRef.current?._pdfDocument.extractImages(
  directoryPath,
  [0, 2]
);
```

#### insertBlankPage

Inserts a blank page at the specified index in the document.

This method allows adding a blank page of a specified size at a specific index within the PDF document.
It is useful for document editing scenarios where page insertion is needed.

Parameters:

| Name      | Type         | Description                                                                                          |
| --------- | ------------ | ---------------------------------------------------------------------------------------------------- |
| pageIndex | number       | The index position where the blank page will be inserted. Must be a valid index within the document. |
| pageSize  | CPDFPageSize | The size of the blank page to insert. Defaults to A4 size if not specified.                          |

Returns a Promise.

| Name   | Type | Description                                                                                                                                                                          |
| ------ | ---- | ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------ |
| result | bool | A Promise that resolves to a boolean value indicating the success or failure of the blank page insertion. Resolves to `true` if the insertion was successful, `false` otherwise. |

```tsx
const pageSize = CPDFPageSize.a4;
// Custom page size
// const pageSize = new CPDFPageSize(500, 800);
const result = await pdfRef.current?._pdfDocument.insertBlankPage(0, pageSize);
```

### Annotations

#### import Annotations

Imports annotations from the specified XFDF file into the current PDF document.

Parameters:

| Name     | Type   | Description                                                                                                                                                                                                                  |
| -------- | ------ | ---------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| xfdfFile | string | Path of the XFDF file to be imported.``The Android platform supports the following paths:``- **assets file**:'file:///android_assets/test.xfdf'``- **file path**: '/data/xxx.xfdf'``- **Uri**: 'content://xxxx' |

Returns a Promise.

Promise Parameters:

| Name   | Type    | Description                                                         |
| ------ | ------- | ------------------------------------------------------------------- |
| result | boolean | **true**: import successful,``**false**: import failed. |

```tsx
const result = await pdfReaderRef.current.importAnnotations('xxx.xfdf');
```

#### export Annotations

Exports annotations from the current PDF document to an XFDF file.

Returns a Promise.

Promise Parameters:

| Name     | Type   | Description                                                                             |
| -------- | ------ | --------------------------------------------------------------------------------------- |
| xfdfPath | string | The path of the XFDF file if export is successful; an empty string if the export fails. |

```tsx
const exportXfdfFilePath = await pdfReaderRef.current?.exportAnnotations();
```

#### removeAllAnnotations

Delete all comments in the current document.

Returns a Promise.

Promise Parameters:

| Name   | Type    | Description |
| ------ | ------- | ----------- |
| result | boolean | true, false |

```tsx
const removeResult = await pdfReaderRef.current?.removeAllAnnotations();
```

#### getAnnotations

Retrieves all annotations on the current page.

This method fetches all annotations present on the current page of the PDF document  and returns a list of corresponding CPDFAnnotation instances.

Promise Parameters:

| Name        | Type             | Description                                                                                             |
| ----------- | ---------------- | ------------------------------------------------------------------------------------------------------- |
| annotations | CPDFAnnotation[] | A promise that resolves with all annotations on the current page, or an empty array if retrieval fails. |

```tsx
// Page index, where 0 represents the first page
const pageIndex = 0;

// Retrieve the page object from the document
const page = pdfReaderRef?.current?._pdfDocument.pageAtIndex(pageIndex);

// Fetch all annotations on the specified page
const annotations = await page?.getAnnotations();
```

#### removeAnnotation

Removes the specified annotation from the PDF document

Parameters:

| Name       | Type           | Description                   |
| ---------- | -------------- | ----------------------------- |
| annotation | CPDFAnnotation | The annotation to be removed. |

Returns a Promise.

Promise Parameters:

| Name   | Type    | Description                                                             |
| ------ | ------- | ----------------------------------------------------------------------- |
| result | boolean | **true**: remove successful,<br />**false**: remove failed. |

```tsx
await pdfReaderRef?.current?._pdfDocument.removeAnnotation(annotation);
// or use
const pageIndex = 0;
const page = pdfReaderRef?.current?._pdfDocument.pageAtIndex(pageIndex);
const widgets = await page?.getWidgets();
const widgetToRemove = widgets[0];
await page?.removeWidget(widgetToRemove);
```

#### flattenAllPages

Flatten all pages of the current document.

Parameters:

| Name       | Type    | Description                                                              |
| ---------- | ------- | ------------------------------------------------------------------------ |
| savePath   | string  | The path to save the flattened document. On Android, you can pass a Uri. |
| fontSubset | boolean | Whether to include the font subset when saving.                          |

Returns a Promise.

| Name   | Type    | Description                                                                        |
| ------ | ------- | ---------------------------------------------------------------------------------- |
| result | boolean | Returns 'true' if the flattened document is saved successfully, otherwise 'false'. |

```tsx
const savePath = 'file:///storage/emulated/0/Download/flatten.pdf';
// or use Uri on the Android Platform.
const savePath = await ComPDFKit.createUri('flatten_test.pdf', 'compdfkit', 'application/pdf');
const fontSubset = true;
const result = await pdfReaderRef.current?._pdfDocument.flattenAllPages(savePath, fontSubset);
```

#### getAnnotationMode

Get the type of annotation added to the current touch page. This method is only available in `CPDFViewMode.ANNOTATIONS` mode.

Returns a Promise.

| Name   | Type               | Description                                                |
| ------ | ------------------ | ---------------------------------------------------------- |
| result | CPDFAnnotationType | Returns the annotation type currently selected for drawing |

```tsx
const annotationMode = await pdfReaderRef.current?.getAnnotationMode();
```

#### setAnnotationMode

Used to add a specified annotation type when touching the page in annotation mode, This method is only available in `CPDFViewMode.ANNOTATIONS` mode.

Parameters:

| Name | Type               | Description                              |
| ---- | ------------------ | ---------------------------------------- |
| type | CPDFAnnotationType | type The type of annotation mode to set. |

Returns a Promise.

| Name   | Type | Description |
| ------ | ---- | ----------- |
| result | void |             |

```tsx
await pdfReaderRef.current?.setAnnotationMode(CPDFAnnotationType.HIGHLIGHT);
```

#### History Manager

Manages the undo and redo history for PDF annotation actions within a viewer component. including checking if undo/redo actions are available and performing those actions. It also allows registering a listener to monitor changes in the annotation history state.

```tsx
const historyManager = pdfReader._annotationsHistoryManager;
 historyManager.setOnHistoryStateChangedListener((canUndo, canRedo) => {
   // Update UI based on undo/redo availability
 });

await historyManager.canUndo();

await historyManager.canRedo();

await historyManager.undo();

await historyManager.redo();
```

#### saveCurrentInk

Saves the current ink annotation being drawn on the page.

Returns a Promise.

```tsx
await pdfReaderRef.current?.saveCurrentInk();
```

#### saveCurrentPencil

Saves the current pencil annotation being drawn on the page.

Returns a Promise.

```tsx
await pdfReaderRef.current?.saveCurrentPencil();
```

### Forms

#### setFormCreationMode

Sets the form creation mode for adding form fields to the PDF document. This method is only available in `CPDFViewMode.FORMS` mode.

Parameters:

| Name | Type           | Description                       |
| ---- | -------------- | --------------------------------- |
| type | CPDFWidgetType | The type of form field to create. |

```tsx
await pdfReaderRef.current?.setFormCreationMode(CPDFWidgetType.CHECKBOX);
```

#### getFormCreationMode

Gets the current form creation mode. This method is only available in `CPDFViewMode.FORMS` mode.

Returns a Promise.

```tsx
const formCreationMode = await pdfReaderRef.current?.getFormCreationMode();
```

#### exitFormCreationMode

Exits the form creation mode. This method is only available in `CPDFViewMode.FORMS` mode.

```tsx
await pdfReaderRef.current?.exitFormCreationMode();
```

#### importWidgets

Imports the form data from the specified XFDF file into the current PDF document.

The API only imports form data and modifies the form content through the corresponding form name.

Parameters:

| Name     | Type   | Description                                                                                                                                                                                                                                        |
| -------- | ------ | -------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| xfdfFile | string | Path of the XFDF file to be imported.The Android platform supports the following paths:`<br>`- **assets file**:'file:///android_assets/test.xfdf'`<br>`- **file path**: '/data/xxx.xfdf'`<br>`- **Uri**: 'content://xxxx' |

Returns a Promise.

Promise Parameters:

| Name   | Type    | Description                                                         |
| ------ | ------- | ------------------------------------------------------------------- |
| result | boolean | **true**: import successful,``**false**: import failed. |

```tsx
const result = await pdfReaderRef.current.importWidgets('xxx.xfdf');
```

#### exportWidgets

exports the form data from the current PDF document to an XFDF file.

Returns a Promise.

Promise Parameters:

| Name     | Type   | Description                                                                             |
| -------- | ------ | --------------------------------------------------------------------------------------- |
| xfdfPath | string | The path of the XFDF file if export is successful; an empty string if the export fails. |

```tsx
const exportXfdfFilePath = await pdfReaderRef.current?.exportWidgets();
```

#### getWidgets

Retrieves all form widgets on the current page.

This method fetches all form widgets present on the current page of the PDF document and returns a list of corresponding CPDFWidget instances.

Returns a Promise.

**Promise Parameters:**

| Name    | Type         | Description                                                         |
| ------- | ------------ | ------------------------------------------------------------------- |
| widgets | CPDFWidget[] | **true**: import successful,``**false**: import failed. |

```tsx
const pageIndex = 0;
const page = pdfReaderRef?.current?._pdfDocument.pageAtIndex(pageIndex);
const widgets = await page?.getWidgets();
```

**Related Widgets**

| Class                 | Description                     |
| --------------------- | ------------------------------- |
| CPDFWidget            | Base class for all form widgets |
| CPDFTextWidget        | Text input field widget         |
| CPDFSignatureWidget   | Signature widget                |
| CPDFRadiobuttonWidget | Radio button widget             |
| CPDFPushbuttonWidget  | Button widget                   |
| CPDFListboxWidget     | List box widget                 |
| CPDFCheckboxWidget    | Checkbox widget                 |
| CPDFComboboxWidget    | Combo box widget                |

#### Required Form Fields

Each `CPDFWidget` returned by `getWidgets` exposes a read-only `isRequired` property, which reflects the PDF field flag `Ff` bit 2 (`Required`).

| Property   | Type    | Description                                                                                                                                                                                                     |
| ---------- | ------- | --------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| isRequired | boolean | Whether the field is marked as required. Read-only: it is ignored when the widget is written back. Defaults to `false` when the flag is absent or the native SDK cannot read it. Available since 3.2.1. |

PDF viewers do not enforce required fields, so check them in the app before submitting a form. For radio button groups the flag is stored on the parent field, so every button in the group reports `true`; treat the group as filled when any button in it is checked.

```tsx
const page = pdfReaderRef.current?._pdfDocument.pageAtIndex(0);
const widgets = await page?.getWidgets();
const emptyRequiredFields = widgets?.filter(
  widget => widget.isRequired && widget.type === 'textField' && !(widget as CPDFTextWidget).text,
);
```

#### Fill Form Fields

ComPDFKit supports programmatically filling form fields in a PDF document.

The steps to fill in form fields using code are as follows:

1. Get the page object of the form to be filled in from CPDFDocument.
2. Retrieve all forms from the page object.
3. Traverse all forms to find the one to be filled in.
4. Modify the form field contents as needed.

This example shows how to fill in form fields:

```tsx
const pageIndex = 0;
// Retrieve the page object of the first page
const cpdfPage: CPDFPage = pdfReaderRef?.current?._pdfDocument.pageAtIndex(pageIndex);

// Retrieve all form widgets on the current page
const widgets = await page?.getWidgets();

// Fill in the text field content
// Assume that there is a text field form on the current page and retrieve the CPDFTextWidget object
const textWidget = widgets[0] as CPDFTextWidget;
// Set the text field content to "Hello World"
await textWidget.setText('Hello World');
// Refresh the appearance of the form to apply changes, this step is necessary
await textWidget.updateAp();

// Modify the radio button's checked state
const radioButtonWidget = widgets[0] as CPDFRadiobuttonWidget;
// Set the radio button to checked
await radioButtonWidget.setChecked(true);
// Refresh the appearance of the radio button
await radioButtonWidget.updateAp();

// Modify the checkbox's checked state
const checkboxWidget = widgets[0] as CPDFCheckboxWidget;
// Set the checkbox to checked
await checkboxWidget.setChecked(true);
// Refresh the appearance of the checkbox
await checkboxWidget.updateAp();

// Add an electronic signature to the signature form
const signatureWidget = widgets[0] as CPDFSignatureWidget;
// Android-supported URI format:
await signatureWidget.addImageSignature('content://media/external/images/media/123');
// Or file path:
await signatureWidget.addImageSignature('/path/to/image');
// Refresh the appearance of the signature form
await signatureWidget.updateAp();
```

#### removeWidget

Removes the specified widget from the PDF document

Parameters:

| Name   | Type       | Description               |
| ------ | ---------- | ------------------------- |
| widget | CPDFWidget | The widget to be removed. |

Returns a Promise.

Promise Parameters:

| Name   | Type    | Description                                                             |
| ------ | ------- | ----------------------------------------------------------------------- |
| result | boolean | **true**: remove successful,<br />**false**: remove failed. |

```tsx
await pdfReaderRef?.current?._pdfDocument.removeWidget(widget);
// or use
const pageIndex = 0;
const page = pdfReaderRef?.current?._pdfDocument.pageAtIndex(pageIndex);
const annotations = await page?.getAnnotations();
const annotationToRemove = annotations[0];
await page?.removeAnnotation(annotationToRemove);
```

### Security

#### isEncrypted

Checks if the PDF document is encrypted.

Returns a Promise.

| Name   | Type    | Description                       |
| ------ | ------- | --------------------------------- |
| result | boolean | Is the current document encrypted |

```tsx
const isEncrypted = await pdfReaderRef.current?._pdfDocument.isEncrypted();
```

#### getPermissions

Gets the current document's permissions.

There are three types of permissions:

No restrictions: `CPDFDocumentPermissions.NONE`If the document has an open password and an owner password,using the open password will grant `CPDFDocumentPermissions.USER` permissions, and using the owner password will grant `CPDFDocumentPermissions.OWNER` permissions.

Returns a Promise.

| Name   | Type                    | Description                              |
| ------ | ----------------------- | ---------------------------------------- |
| result | CPDFDocumentPermissions | Gets the current document's permissions. |

```tsx
const permissions = await pdfReaderRef.current?._pdfDocument.getPermissions();
```

#### checkOwnerUnlocked

Check if owner permissions are unlocked

Returns a Promise.

| Name   | Type    | Description |
| ------ | ------- | ----------- |
| result | boolean |             |

```tsx
const unlocked = await pdfReaderRef.current?._pdfDocument.checkOwnerUnlocked();
```

#### checkOwnerPassword

Whether the owner password is correct. If the password is correct, the document will be unlocked with full owner permissions.

Parameters:

| Name     | Type   | Description                                 |
| -------- | ------ | ------------------------------------------- |
| password | string | password The owner password to be verified. |

Returns a Promise.

| Name   | Type    | Description                                                                                |
| ------ | ------- | ------------------------------------------------------------------------------------------ |
| result | boolean | A promise that resolves to `true` if the owner password is correct, otherwise `false`. |

```tsx
const check = await pdfReaderRef.current?._pdfDocument.checkOwnerPassword('ownerPassword');
```

#### setPassword

This method sets the document password, including the user password for access restrictions and the owner password for granting permissions.

- To enable permissions like printing or copying, the owner password must be set; otherwise, the settings will not take effect.

Parameters:

| Name           | Type                    | Description                                                             |
| -------------- | ----------------------- | ----------------------------------------------------------------------- |
| userPassword   | string                  | The user password for document access restrictions.                     |
| ownerPassword  | string                  | The owner password to grant permissions (e.g., printing, copying).      |
| allowsPrinting | boolean                 | Whether printing is allowed (true or false).                            |
| allowsCopying  | boolean                 | Whether copying is allowed (true or false).                             |
| encryptAlgo    | CPDFDocumentEncryptAlgo | The encryption algorithm to use (e.g.,`CPDFDocumentEncryptAlgo.rc4`). |

Returns a Promise.

| Name   | Type    | Description                                                                                   |
| ------ | ------- | --------------------------------------------------------------------------------------------- |
| result | boolean | A promise that resolves to `true` if the password is successfully set, otherwise `false`. |

```tsx
const success = await pdfReaderRef.current?._pdfDocument.setPassword(
  'user_password',
  'owner_password',
  false,
  false,
  CPDFDocumentEncryptAlgo.rc4
);
```

#### removePassword

Remove the user password and owner permission password. set in the document, and perform an incremental save.

Returns a Promise.

| Name   | Type    | Description                                                              |
| ------ | ------- | ------------------------------------------------------------------------ |
| result | boolean | Returns `true` if password removal is successful, otherwise `false`. |

```tsx
const check = await pdfReaderRef.current?._pdfDocument.checkOwnerPassword('ownerPassword');
```

#### getEncryptAlgo

Get the encryption algorithm of the current document

Returns a Promise.

| Name   | Type                    | Description     |
| ------ | ----------------------- | --------------- |
| result | CPDFDocumentEncryptAlgo | Encryption Type |

```tsx
const encryptAlgo = await pdfReaderRef.current?._pdfDocument.getEncryptAlgo();
```

#### verifyDigitalSignatureStatus

Verifies the status of all digital signatures in the document. If the document contains a digital signature, a status bar will be displayed at the top of the document.

```tsx
await pdfReaderRef.current?.verifyDigitalSignatureStatus();
```

#### hideDigitalSignStatusView

Hides the digital signature status bar if it is currently displayed.

```tsx
await pdfReaderRef.current?.hideDigitalSignStatusView();
```

### Document Processing (3.2.0)

#### Header & Footer, Bates, and Background

These settings are written into the document; the reader refreshes once after each update or clear. `pages` are zero-based page indexes. Colors use `#RRGGBB`.

- `CPDFDocument.getHeaderFooter()`, `updateHeaderFooter(value)`, `clearHeaderFooter()` manage text in six slots (`header_left`, `header_center`, `header_right`, `footer_left`, `footer_center`, `footer_right`). `<<1>>` in a slot's text is replaced with the page number.
- `CPDFDocument.getBates()`, `updateBates(value)`, `clearBates()` manage Bates numbering with the same six slots, plus `pageOffset` and `rule`. On iOS the SDK always uses `pageOffset: 0` and `rule: 'v2'`.
- `CPDFDocument.getBackground()`, `updateBackground(value)`, `clearBackground()` manage a `color` or `image` background with opacity, scale, rotation, alignment, offsets, and whether it is shown when viewing and printing.

The getters resolve `null` when the document has no such content.

Background `rotation` uses clockwise degrees from `0` to `360` on both platforms, like watermarks. For example, `rotation: 15` tilts an image background 15° clockwise. Android converts this to the core SDK's counterclockwise radians internally. Reapply the intended degree value to backgrounds created with the earlier Android bridge, which incorrectly passed degrees as radians. The iOS 3.2.0 SDK rounds rotation readback upward and can report 16° after setting 15°; this does not change the rendered angle.

```tsx
await pdfReaderRef.current?._pdfDocument.updateHeaderFooter({
  pages: [0, 1, 2],
  margin: { left: 36, top: 36, right: 36, bottom: 36 },
  slots: [{ position: 'footer_center', text: 'Page <<1>>', fontSize: 10 }],
});
```

#### Optimization

`optimizeSaveAsCopy(outputPath, options?, fontSubset?, onProgress?)` writes an optimized copy without changing the source file. When `options` is omitted, the native defaults are used; `getOptimizeOptions()` returns them as a starting point. `onProgress(pageIndex)` is called for each processed page. `cancelOptimize()` stops the run in progress, which then resolves with `cancelled: true`.

The opened document is reloaded from its source when the run ends, so unsaved changes are lost; save first. Only one run per reader may be in flight (on iOS, one across all readers); a second call rejects with `OPTIMIZE_ALREADY_RUNNING`.

Image recompression is supported on Android and iOS and requires the `compress_images` flag. Each image group's `quality` takes precedence over `imageQuality`, including the default values returned by `getOptimizeOptions()`. Set all three group qualities when applying one quality level to the whole document. Lower values reduce image detail and file size; a quality of 100 skips image recompression.

```tsx
const options = await document.getOptimizeOptions();
options.imageQuality = 25;
for (const group of [options.colorImageOptions, options.grayscaleImageOptions, options.monochromeImageOptions]) {
  group.quality = 25;
}
await document.optimizeSaveAsCopy('/documents/compressed.pdf', options);
```

Platform differences: iOS ignores `fontSubset`; on iOS the `flate` algorithm maps to JPEG 2000, and `none` / `run_length` keep that image group's default. Earlier iOS 3.2.0 development builds had an image recompression defect; use a build containing the October 13, 2026 core-library update or later.

Error codes: `DOCUMENT_INVALID`, `INVALID_OUTPUT_PATH`, `INVALID_OPTIMIZE_OPTIONS`, `OPTIMIZE_ALREADY_RUNNING`, `OPTIMIZE_FAILED`, `OPTIMIZE_RESTORE_FAILED`. `OPTIMIZE_RESTORE_FAILED` means the copy may have been written but the opened document could not be reloaded and still holds the optimized content; do not save it, close and reopen the document instead.

#### Redaction

`CPDFRedactAnnotation` marks an area for redaction. Add, read, update, and delete it through the normal annotation APIs (`CPDFDocument.addAnnotations`, `CPDFPage.getAnnotations`, `CPDFDocument.updateAnnotation`, `CPDFPage.removeAnnotation`). Its properties are `overlayText`, `fillColor`, `outlineColor` (absent when there is no border), `textAttribute` (overlay text font, size, and color), and `alignment`. Colors use `#RRGGBB`.

`CPDFDocument.applyRedaction(annotation)` applies one redaction read from the document and `applyRedactions()` applies all of them. Applying is permanent: the covered content is removed and can no longer be displayed, searched, or copied, and the area is filled with `fillColor` and `overlayText`. Both resolve `false` when there is nothing to apply; `applyRedaction` rejects a redaction without `page` and `uuid`. Ask the user to confirm before applying, and save the document to keep the result.

#### Certificates

`ComPDFKit.generatePkcs12Certificate(request)`, `checkPkcs12CertificatePassword(path, password)`, `loadPkcs12Certificate(path, password)`, and `addTrustedCertificate(path, password)` create, validate, inspect, and trust PKCS#12 certificates. `configureTrustedCertificateDirectories(options)` rejects with `UNSUPPORTED_CERTIFICATE_DIRECTORY_CONFIGURATION` on both platforms because the native SDKs manage certificate directories inside the application sandbox. Passwords are runtime-only values and must not be persisted or logged.

In the example app, open **Security → Certificate Management**. Generate a development certificate or choose an existing `.p12` / `.pfx` file, then select **Unlock certificate** to load its metadata. **View certificate details** shows its identity, validity, and fingerprints. Add it to the trusted certificates only after confirming the trust dialog. Generated files use the temporary directory; selected files are copied to the app cache before native access. The example holds the password in memory until the certificate is replaced or the workflow is closed.

`checkPkcs12CertificatePassword()` returning `false` does not uniquely identify an incorrect password: unreadable, damaged, or unsupported PKCS#12 files can produce the same result. The current iOS 3.2.0 binary was verified to reject a legacy RC2-40/3DES PKCS#12 file that Apple Security can import with the same password. The example therefore reports an opening failure that includes password and format compatibility as possible causes. Repeatedly changing the password will not resolve unsupported certificate encryption.

#### Digital Signatures

`CPDFDocument.getDigitalSignatures()` lists the signatures in the document with their bounds, DocMDP permission (`CPDFSignaturePermission`), signers, and signer certificates. Post-signing `modifications` are reported on iOS only; Android returns an empty list. `verifyDigitalSignature(index)` reports signature validity, document integrity, certificate trust and expiry, and timestamp trust. `writeSignature(pageIndex, uuid, outputPath, config)` signs a signature field with a PKCS#12 certificate and writes a new file without overwriting the current document.

Error codes: `invalid_document`, `signature_widget_not_found`, `certificate_not_found`, `invalid_certificate_password`, `invalid_signature_config`, `invalid_output_path`, `signature_write_failed`, `signature_verification_failed`. On iOS, certificate `keyType` is empty because the SDK does not expose the public-key type.

### ContentEditor

#### changeEditType

Changes the type of content editing to be performed on the PDF document.

Parameters:

| Name      | Type           | Description                                                                 |
| --------- | -------------- | --------------------------------------------------------------------------- |
| editTypes | CPDFEditType[] | An array of `CPDFEditType` values representing the desired editing modes. |

```tsx
const manager = pdfReaderRef.current._editManager;
// only edit text
await manager.changeEditType([CPDFEditType.TEXT]);

// only edit image
await manager.changeEditType([CPDFEditType.IMAGE]);

// only edit path.
await manager.changeEditType([CPDFEditType.PATH]);

// edit text, image, path
await manager.changeEditType([CPDFEditType.TEXT, CPDFEditType.IMAGE, CPDFEditType.PATH]);

// none
await manager.changeEditType([CPDFEditType.NONE]);
```

#### CPDFEditorHistoryManager

Manages the undo and redo history for PDF content editing actions within a viewer component. including checking if undo/redo actions are available and performing those actions. It also allows registering a listener to monitor changes in the content editing history state.

```tsx
// Get the content editor manager from the PDF reader
const editManager = pdfReaderRef.current._editManager;
const historyManager = editManager.historyManager;

// Set a listener to monitor changes in the undo/redo state
historyManager.setOnHistoryStateChangedListener((pageIndex, canUndo, canRedo) => {
});

// Check if undo is possible
const canUndo = await historyManager.canUndo();

// Check if redo is possible
const canRedo = await historyManager.canRedo();

// Perform an undo operation
await historyManager.undo();

// Perform a redo operation
await historyManager.redo();
```


### Signature timestamps and long-term validation

`CPDFSignatureWidget.isSigned` is a read-only native state. It is undefined on older bridges; do not interpret undefined as an unsigned field. Intercept `signaturesFields` actions and operate on the selected widget's page and UUID. See the [field-driven example](example/src/features/security/digital_signature/README.md).

Configure annotation action interception through `annotationsConfig` and handle
intercepted annotations with `CPDFReaderView.onInterceptAnnotationActionCallback`.
See [annotation configuration](CONFIGURATION.md#annotationsconfig) for the
supported options, legacy compatibility, and native SDK requirements.

`CPDFSignatureConfig.timestampServerUrl` optionally requests an embedded RFC 3161 timestamp on Android/iOS. Use an absolute HTTP(S) URL. Network or timestamp failures reject; no fallback to an untimestamped signature occurs. `appearance.content` accepts either the existing key/value array or a multiline string.

`verifyDigitalSignature(signatureIndex)` uses the native index returned with metadata, not a filtered list position. Its additional optional fields are `timestampSource` (0 none, 1 local clock, 2 embedded, 3 document), `embeddedTimestampValid`, and `ltvEnabled`. Missing fields mean unavailable. Existing verification booleans retain their semantics.

```ts
const readiness = await document.getLtvReadiness();
// Readiness describes document evidence; it does not establish signer trust.
const result = await document.addSignatureLtv('/tmp/signed-ltv.pdf', {
  trustedCertificatePath: '/tmp/signer-chain-root.pem',
  appendDocumentTimestamp: true,
  timestampServerUrl: 'http://timestamp.digicert.com',
  timestampOutputPath: '/tmp/signed-lta.pdf',
});
if (result.success) {
  // Inspect warnings and confirm the final output exists before opening it.
  const finalPath = result.finalPath;
}
```

Save pending reader edits first (`await reader.save()`). LTV reads the saved source and requires local output files in existing directories, distinct from the source and each other. `ocspUrls`/`crlUrls` optionally provide evidence sources. Results include native errors/warnings; failed runs expose no usable output path. These APIs require matching 3.2.0 native builds with LTV/PAdES support. The iOS development sample uses the existing local SDK Podfile option.
