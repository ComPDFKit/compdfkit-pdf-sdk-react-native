## 3.4.0
1. Added support for ComPDF SDK for iOS V3.4.0.
2. Added support for ComPDF SDK for Android V3.4.0 (`com.compdf:compdfkit-tools:3.4.0`).
3. Migrated Android native Maven dependencies to the ComPDF Maven repository (`https://maven.compdf.com/repository/maven-releases/`) and updated the Expo config plugin to automatically inject the repository into `android/build.gradle`.
4. Improved Android reader scrolling performance by merging layout requests and scheduling them on the animation frame, fixing dropped frames during fling.
5. Fixed an iOS `xcodebuild archive` duplicate signature (`File exists`) error under SwiftPM integration by sharing the Pods build output directory for `react-native-compdfkit-pdf`.

## 3.3.0
1. Added support for ComPDF SDK for iOS V3.3.0.
2. Added support for ComPDF SDK for Android V3.3.0.
3. Migrated iOS native SDK integration to Swift Package Manager (SwiftPM) and removed CocoaPods support.
4. Added Expo config plugin options `spmPath`, `spmUrl`, and `spmBranch` for specifying the Swift Package source; the `useGitPods` option is deprecated.
5. Fixed a potential crash on Android when document image type detection and page rendering execute concurrently.
6. Fixed an issue on Android where the text searcher could continue accessing invalid text data after a page text object was closed or reloaded.
7. Fixed a potential infinite recursion crash on Android when reading PDF outlines containing circular references.
8. Fixed a crash on Android when signature verification reports contained Chinese signature field names.
9. Fixed image export failures, undo failures after text replacement, and several memory leaks during content editing on iOS.
10. Fixed issues on iOS with reading options and determining the selected index in combo box and list box form fields.
11. Fixed lost transparency in image watermarks and dark edges in semi-transparent document background images on iOS.
12. Fixed an issue on iOS where saving reported success without permission to change security settings, as well as potential crashes in some certificate operations and UI hangs during timestamp requests.

## 3.2.1
1. Added support for ComPDF SDK for iOS V3.2.1.
2. Added support for ComPDF SDK for Android V3.2.1.
3. Raised the minimum supported iOS version to iOS 15.0.
4. Added the read-only `isRequired` property to `CPDFWidget` to indicate whether a form field is required. It defaults to `false` when the Required flag is absent.
5. Added configuration options to intercept default actions for Note and Link annotations while retaining support for the existing switches.
6. Fixed an issue on Android where extracting selected text could return extra characters at the end.
7. Fixed an issue on Android where tapping a blank area in content editing mode could not create text or insert an image.
8. Improved Line annotation hit detection on Android to reduce accidental selection when tapping blank areas near a line.
9. Standardized the spacing between selection borders and the contents of selected annotations and form fields on Android.
10. Fixed an issue on iOS where annotations marked Hidden or NoView could still be drawn or selected by tapping.
11. Improved interactions with read-only and locked annotations on iOS. Notes with locked contents can still be opened for viewing, but their contents cannot be edited.
12. Improved the built-in iOS reader layout on foldable devices and in iPad Split View and windowed modes. The layout now adapts to the current window size and safe areas.
13. Fixed a potential crash when retrieving page text while the page was rendering on iOS.
14. Fixed potential crashes caused by threading issues in watermark, header and footer, and document background operations on iOS.

## 3.2.0
1. Added support for ComPDFKit PDF SDK for iOS V3.2.0.
2. Added support for ComPDFKit PDF SDK for Android V3.2.0.
3. Added APIs for reading, setting, updating, and clearing headers and footers.
4. Added Bates numbering APIs for reading, setting, updating, and clearing document numbering.
5. Added APIs for reading, setting, updating, and clearing document backgrounds.
6. Added PDF standard detection and conversion APIs for PDF/A, PDF/X, PDF/E, PDF/UA, and PDF/VT, with conversion targets depending on platform support.
7. Added document compression APIs with image compression settings, progress callbacks, cancellation, and saving as a copy, plus font subsetting on Android.
8. Added PKCS#12 certificate management APIs for generating certificates, validating passwords, reading certificate information, and adding trusted certificates.
9. Added digital signature APIs for listing signatures, reading signature and certificate information, verifying signatures, and signing signature fields with a certificate to create a signed copy.
10. Added signature field signing status and digital signature permission information, along with signature appearance configuration.
11. Added RFC 3161 signature timestamp support and document-level APIs for checking long-term validation (LTV) readiness, adding validation evidence, and applying long-term archival (LTA) timestamps.
12. Added annotation and form creation settings to control continuous creation and automatic selection of newly created objects.
13. Added redaction annotation APIs for creating, reading, updating, and deleting redaction annotations, with support for permanently removing content in the covered areas.
14. Upgraded the example app and development toolchain to React Native 0.85.3 and set the library's minimum React Native peer dependency to 0.76.
15. Added and improved examples for headers and footers, Bates numbering, document backgrounds, PDF standard conversion, document compression, certificate management, digital signatures, and redaction annotations.
16. Improved navigation bar insets on Android 15 and later, along with safe-area layouts for popup menus and BOTA modals in the example app.
17. Updated the example app for Xcode 27 and iOS 27 lifecycle support and simulator launching.
18. Fixed swapped top and bottom bounds in text line rectangles on iOS, aligning them with PDF page coordinates.
19. Fixed a surfaceId exception during reader event dispatch on Android.
20. Fixed incorrect search highlight positions after switching documents on Android.
21. Fixed an issue where creating an empty FreeText annotation marked the document as modified on Android.
22. Fixed issues where annotations could disappear or undo/redo could stop working after deleting annotations or replies, or changing annotation order on Android.
23. Fixed incorrect paste type detection after copying images in content editing mode on Android.
24. Fixed incorrect appearances of underline and strikeout annotations on rotated pages on Android.
25. Fixed Arabic text rendering issues in content editing and FreeText annotations on Android.
26. Improved text editing on Android to preserve text box dimensions when changing the font size.
27. Fixed an issue where replacing all matching text in content editing mode did not complete in a single operation on Android.
28. Fixed a potential crash when undoing content edits on Android.

## 3.0.2
1. Added support for ComPDF PDF SDK for iOS V3.0.2.
2. Added support for ComPDF PDF SDK for Android V3.0.2.
3. Updated PDFium third-party dependencies and fixed known security vulnerabilities.
4. Fixed an issue where the rectangle bounds for text search during content editing were incorrect.


## 3.0.1
1. Added support for ComPDF PDF SDK for iOS V3.0.1.
2. Added support for ComPDF PDF SDK for Android V3.0.1.
3. Fixed an issue where text selection and highlight regions were calculated with incorrect heights and extended beyond the top of the text on some rotated pages with hidden OCR text layers.
4. Improved text selection calculations for rotated pages and scanned OCR documents, resulting in more accurate text selection, selection handle dragging, and Markup annotation placement.
5. Fixed an issue on iOS where tapping the page to enter full-screen mode immediately exited full-screen mode.


## 3.0.0
1. Added support for ComPDF PDF SDK for iOS V3.0.0.
2. Added support for ComPDF PDF SDK for Android V3.0.0.
3. Added APIs for deleting, editing, and updating watermarks.
4. Added Android accessibility support for TalkBack and hardware keyboard navigation, configurable through `CPDFReaderViewConfig.accessibilityConfig`.
5. Raised the minimum Android version to Android 6.0 (API 23).
6. Added Japanese language support.
7. Added hybrid Undo/Redo history support for Ink annotations, allowing strokes and document annotation operations to be undone and redone in their actual operation order.
8. Added mutually exclusive selection support for RadioButton form fields within the same group on Android.
9. Added multithreaded PDF page rendering support on Android.
10. Added `pageSameWidth` preview mode and maximum zoom scale configuration for PDFView on iOS.
11. Fixed the UI layering of drag controls while zooming in content editing and annotation modes on iOS.
12. Improved text selection and page scrolling interactions on iOS.
13. Improved inconsistent appearance stream (AP) rendering for text annotations on iOS.
14. Fixed incorrect watermark rotation angles and watermark property updates not taking effect after repeated changes on iOS.
15. Fixed an issue that prevented opening web links on certain iOS versions.
16. Fixed page same-width display not taking effect in landscape continuous reading mode on Android.
17. Improved current page number callback behavior in Android two-page reading mode.
18. Improved Android reader gesture recognition to prevent swiping from unintentionally triggering page turns when pages are zoomed in.
19. Fixed incorrect page position and sizing when switching fullscreen mode on Android.
20. Fixed text and Markup selections being removed while scrolling or double-tap zooming on Android.


## 2.6.10
1. Added support for ComPDFKit PDF SDK for iOS V2.6.10
2. Added support for ComPDFKit PDF SDK for Android V2.6.10
3. Fixed an issue where unsigned signature field labels did not rotate with the page.


## 2.6.9
1. Added support for ComPDFKit PDF SDK for iOS V2.6.9.
2. Added support for ComPDFKit PDF SDK for Android V2.6.9.
3. Added APIs for managing annotation replies and review states.
4. Added page text extraction APIs and image extraction APIs.
5. Added a page copy API.
6. Added document watermark APIs for creating text or image watermarks, removing all watermarks, and opening the native Add Watermark view.
7. Added support for intercepting form widget click actions.
8. Added support for intercepting Note annotation creation and automatically showing the edit dialog after Note annotation creation.
9. Added `mainToolbarTitleVisible` configuration to show or hide the main toolbar mode-switch title.
10. Added a callback event for discarded Pencil drawings on iOS.
11. Added and improved examples for content extraction, page copy, annotation replies and review states, form widget action interception, and Note annotation creation.
12. Fixed an Android crash caused by a `getPageCount` lifecycle race.
13. Fixed an issue on iOS where the bottom toolbar state could be incorrect after search ends.
14. Fixed Android form dialogs appearing after programmatic annotation or widget additions.

## 2.6.8
1. Upgraded the iOS ComPDFKit PDF SDK to version 2.6.8.
2. Upgraded the Android ComPDFKit PDF SDK to version 2.6.8.
3. Added a new callback event for Pencil drawing completion on iOS.
4. Added document watermark APIs for creating, reading, updating, and removing text or image watermarks.
5. Optimized the scrollbar layout logic. In horizontal scrolling mode, the scrollbar will now be displayed at the bottom.
6. Optimized the progress synchronization of the side slider on Android to ensure it follows the page progress in real time.
7. Optimized the selection state detection logic for image annotations on Android.
8. Reverted the related changes for exception handling during native library loading on Android.
9. Fixed an issue where HTML rich text content in text fields was displayed incorrectly on Android.
10. Fixed a potential crash issue when switching content editing modes on Android.
11. Fixed an issue on Android where image annotations could not be added via the camera on some devices in the Tools module.
12. Fixed an issue where highlighted areas of text search results were inaccurate in some documents on Android.
13. Fixed an issue on iOS where the watermark and security share system dialog would immediately close after being opened.
14. Fixed an issue on iOS where the system drawing panel was not closed in time when switching between `ink` and `pencil` using `controller.setAnnotationMode()`.
15. Fixed an issue on iOS where the back and settings buttons in the search toolbar were not displayed after setting `mainToolbarVisible=false`.
16. Fixed `CPDFReaderView` command Promise errors on iOS New Architecture.


## 2.6.6
1. Added the features support for ComPDF PDF SDK for iOS V2.6.6.
2. Added the features support for ComPDF PDF SDK for Android V2.6.6.
3. Added the reader controller API to open the document information view.
4. Added event callbacks for closing annotation, form, and content editing property panels.
5. Added event callback for the search back button click.
6. Removed the default storage permission request logic when opening CPDFReaderView on Android.
7. Fixed a crash when clicking the rotate icon on a stamp annotation on Android.
8. Fixed an issue on iOS where setting the default border width for content editing had no effect.
9. Fixed an issue on iOS where the top toolbar was displayed after clicking Share in the snapshot feature.


## 2.6.5
* Upgraded iOS ComPDF PDF SDK to 2.6.5
* Upgraded Android ComPDF PDF SDK to 2.6.5
* Refactored the Example project for clearer usage demonstrations
* Added annotation appearance rendering API
* Added support for multiple image annotation creation methods
* Improved SDK compatibility to support lower React Native versions
* Added official Expo config plugin to auto-inject iOS pods during expo prebuild and EAS Build, while maintaining RN CLI compatibility
* Optimized preloading in iOS non-continuous page mode to reduce blank time during page transitions
* Updated the More menu UI on iOS
* Adapted to minimum device requirements for newer Xcode versions on iOS
* Optimized Android online license verification for improved concurrency safety and stability
* Improved touch handling logic in Android editing mode to reduce crash risks
* Fixed a potential crash in CPDFPageView on Android caused by invalid page state during touch events
* Fixed an issue on Android where images might not be visible when dragged on rotated pages
* Fixed an issue on Android where editing text could cause incorrect text layering
* Fixed an issue on iOS where page position could be lost after device rotation
* Fixed abnormal zoom rendering in iOS non-continuous mode
* Fixed an issue where COPY menu content appeared empty on iOS

## 2.6.4
* Optimize URI navigation logic to support custom schemes
* Fixed an issue on iOS where controller.addEventListener(CPDFEvent.editorSelectionDeselected, (event) {}) was not working properly.

## 2.6.3
* Fixed an issue with the `document.open()` API on iOS.
* Fixed TypeScript TS1205 errors when using the library in projects with `isolatedModules` enabled (e.g., Expo projects) by using `export type` for type-only re-exports.

## 2.6.2
* Added the features support for ComPDFKit PDF SDK for iOS V2.6.2.
* Added the features support for ComPDFKit PDF SDK for Android V2.6.2.
* Added support for customizing click actions for note and hyperlink annotations.
* Fixed an issue on Android where CPDFPageView.onDetachedFromWindow() could cause crashes and ANR under specific scenarios.
* Optimized Android obfuscation configuration by enabling ProGuard optimization options to improve build stability and code security.

## 2.6.1
* Fixed a crash issue when editing text in some document contents.

## 2.6.0
* Added the features support for ComPDFKit PDF SDK for iOS V2.6.0.
* Added the features support for ComPDFKit PDF SDK for Android V2.6.0.
* Added a dynamic font loading API.
* Added double-tap zoom support for pages.
* Added APIs for outlines and bookmarks.
* Added APIs for creating annotations and forms.
* Added APIs for creating text and images in content editing mode.
* Added APIs for modifying annotation and form properties.
* Added callback APIs for annotation, form, and content editing interactions.
* Added support for custom top toolbar menus.
* Added support for custom context menus.
* Added support for creating custom content for signature and stamp annotations.
* Added APIs to retrieve document information and permission details.
* Added an API to retrieve available font lists.
* Added APIs to customize selected annotation and form borders and selected text styles.
* Added APIs for inserting, deleting, and moving pages.
* Added an API to specify the initial page when opening a document.
* Fixed an input abnormality issue on Android when using certain input methods in content editing mode.
* Fixed a zoom jitter issue on Android in documents with a large number of pages.


## 2.5.3
* Added the features support for ComPDFKit PDF SDK for iOS V2.5.3.
* Added the features support for ComPDFKit PDF SDK for Android V2.5.3.
* Added support for displaying 3D annotations.
* Fixed a null pointer exception when calling CPDFPage.getEditPage() on Android.
* Fixed inconsistent color retrieval between FreeText annotations and content editing text on Android.
* Fixed a memory leak issue in CPDFPageView on Android.
* Fixed an italic text display issue in content editing mode on Android.
* Fixed an issue where the font size became smaller after changing the text color in content editing mode on Android.
* Fixed an appearance refresh issue when initializing Push Button widgets on iOS.
* Fixed an issue where ink annotations were not saved when exiting directly on iOS.
* Fixed an issue where cross-page search highlights were not displayed on iOS.
* Fixed an issue where setting the mainToolbarVisible property caused the bottom toolbar to be hidden on iOS.

## 2.5.2-1
* Fixed the issue where adding a signature could not be saved.


## 2.5.1
* Added the features support for ComPDFKit PDF SDK for iOS V2.5.1.
* Added the features support for ComPDFKit PDF SDK for Android V2.5.1.
* Adapted to Androidx Material version 1.13.0
* Added API for page rotation
* Android: Fixed crash issue when searching text containing special characters


## 2.5.0
* Added the features support for ComPDFKit PDF SDK for iOS V2.5.0.
* Added the features support for ComPDFKit PDF SDK for Android V2.5.0.
* Added Spanish language support.
* Added API to render PDF pages as images
* Added API for creating forms
* Added watermark configuration options
* Added configurable border color for search results
* Added configurable highlight color for search results
* Added rectangle drawing when jumping to a page
* Added API to set content editing types
* Added configuration for page editing menu options
* Added UI mode configuration
* Added bottom toolbar UI configuration
* Added BOTA interface configuration
* Added control for showing and hiding the search view
* Added API to save ongoing Ink annotations
* Added API to hide the context menu
* Added theme mode configuration on iOS
* Added signature method configuration on iOS
* Added Pencil annotation toolbar configuration on iOS
* Fixed crash on Android caused by empty arrays in shape annotation properties
* Fixed issue where FreeText input was not properly centered on Android
* Fixed inconsistency between FreeText font size and the configured value on Android
* Fixed an issue where some documents crashed when opened on Android.
* Fixed an issue where content edits were not saved correctly on Android.
* Fixed issue where imported FreeText annotations might not display on iOS
* Fixed issue where the watermark toolbar would not appear when the top toolbar was hidden on iOS

## 2.4.7
* Added the features support for ComPDFKit PDF SDK for iOS V2.4.7.
* Added the features support for ComPDFKit PDF SDK for Android V2.4.7.
* Automatically hide the quick scroll bar when the document contains only one page.
* Fixed an OOM crash issue caused by importing fonts on the Android platform.
* Fixed a display issue with circle annotations when opacity was set to 0 on the Android platform.
* Fixed a potential crash when modifying properties of circle and line annotations on the Android platform.
* Fixed an issue where some documents failed to correctly trigger callbacks for the first or last page.

## 2.4.6
* Updated iOS ComPDFKit PDF SDK to version 2.4.6.
* Updated Android ComPDFKit PDF SDK to version 2.4.6.
* Added compatibility for Android 15 and Android 16.
* Optimized page layout and zoom logic for an improved reading experience.
* Added pinch-to-zoom and page dragging while drawing annotations.
* Added support for filling out forms in annotation mode on Android.
* Introduced a new API for text search.
* Optimized the bottom toolbar UI in signature mode on iOS.
* Added JSON configuration to enable/disable error prompts and adjusted the display logic for scan document prompts on iOS.
* Added JSON configuration to enable/disable Ink drawing drag and mode-switch buttons.
* Unified setting of background color of blank area in theme.
* Added API for setting component background color.
* Removed the dependency on the prop-types library.
* Fixed a crash caused by entering Emoji characters on Android.
* Resolved crashes when verifying digital signatures in certain documents on Android.
* Fixed an issue where adding digital signatures failed in some documents on Android.
* Fixed an issue where pages always aligned to the left after setting horizontal margins on Android.
* Fixed page jumping issues in vertical scrolling mode when horizontal margins were set on Android.
* Fixed an issue where FreeText annotations did not fully display after being saved on Android.
* Resolved a crash caused by `InitOutFont` during SDK initialization on Android.
* Fixed an issue where `save()` did not save ongoing Ink and Pencil annotations on iOS.
* Fixed an issue where the top text was not vertically centered on iOS.
* Fixed flickering when opening a document multiple times on iOS.
* Fixed lagging when scrolling in content editing mode on iOS.

## 2.4.4
* Fixed the “Super expression must either be null or a function” error caused by incorrect class inheritance when using the Hermes engine.

## 2.4.3
* Added the features support for ComPDFKit PDF SDK for iOS V2.4.3.
* Added the features support for ComPDFKit PDF SDK for Android V2.4.3.
* Fixed a crash issue when exporting annotation files in certain documents
* Fixed an issue where selecting an annotation would unexpectedly switch the current drawing annotation type
* Fixed an issue where deleted text content in some documents was not saved properly
* Optimized the flickering issue when jumping to a specific page
* Improved the page navigation logic during annotation undo and redo operations

## 2.4.1
* Added the features support for ComPDFKit PDF SDK for iOS V2.4.1.
* Added the features support for ComPDFKit PDF SDK for Android V2.4.1.
* Added API to switch between different annotation types in annotation mode.
* Added Undo and Redo APIs for annotation actions.
* Added configuration option to hide the bottom annotation toolbar in annotation mode.
* Added support for context menu configuration.
* Added callback for tapping on the PDF page area.
* Adapted Android platform to support 16KB page sizes.
* Fixed an issue where some APIs became unresponsive, causing blocking behavior.
* Fixed an issue where the read-only (`readOnly`) setting had no effect on Android.
* Fixed a bug where the `page.removeAnnotation()` API could not delete annotations on Android.
* Fixed an issue where `getReadBackgroundColor()` returned the wrong color on iOS.

## 2.4.1-beta.1
* Fixed a build failure caused by incorrect package name `com.compdfkitpdf` generated during auto-linking.

## 2.4.0
* Added the features support for ComPDFKit PDF SDK for iOS V2.4.0.
* Added the features support for ComPDFKit PDF SDK for Android V2.4.0.
* Added configuration options for signature methods in signature form fields on Android.
* Added a document save reminder when exiting the interface on Android.
* Added functionality to erase existing Ink annotations on Android.
* Added APIs to delete annotations and form fields.
* Added an API to insert blank pages.
* Enhanced annotation property data.
* Enhanced form field property data.
* Fixed OOM crash issues on some devices during SDK initialization.
* Fixed an issue where signature appearance was not correctly displayed after digital signing.
* Fixed an issue where images failed to display after adding a watermark to certain documents.
* Fixed an issue that prevented inserting PNG images when inserting pages.
* Fixed incorrect handling of `ActionType_GoToR` and `ActionType_Launch` in hyperlink annotations.
* Fixed an issue where long input in electronic signatures within `ComPDFKit_Tools` caused incomplete display after saving.
* Fixed blurry display issue after zooming in on text annotations.
* Fixed jump behavior of `CPDFReaderView.setScale() `scaling method.
* Fixed a font inconsistency issue during content editing when adding text to already selected text with an existing device font.

## 2.3.0
* Added the features support for ComPDFKit PDF SDK for iOS iOS V2.3.0.
* Added the features support for ComPDFKit PDF SDK for Android Android V2.3.0.
* Added import/export form data API, supporting XFDF format files.
* Added the ability to create text input fields and insert images by clicking on a page area in content editing mode.
* Added navigation system print API.
* Added import PDF document API.
* Added split PDF document API.
* Added fill form content API.
* Added `saveAs` API.
* Added API to retrieve all annotations and form data on a page.
* Added document flattening API.
* Fixed a crash issue when editing or deleting text in certain documents.
* Fixed the border display issue after completing a free text annotation.
* Fixed an issue where the LaBan Key input method could not delete the last character while editing text.
* Fixed text garbling issues in content editing mode.
* Fixed an issue where form field content was not displayed in some documents.
* Fixed the issue that the zoomed-in page area did not follow the zooming when jumping to draw a rectangular area.
* Fixed the issue of Chinese garbled characters in the form name.
* Fixed the issue where the prompt did not appear for scanned PDF documents on iOS.

## 2.3.0-beta.1
* Added import/export interface for form data in XFDF format files.
* Added the ability to create text input boxes and insert images by clicking on the page area in content editing mode.
* Added a system print API for navigation.
* Fixed issue where editing or deleting text in some documents caused crashes.
* Fixed issue with the border appearing after completing FreeText annotation.
* Fixed issue where the LaBan Key input method deletes the last character when editing text.
* Fixed the issue of text garbling in content editing mode.

## 2.2.2
* Added the features support for ComPDFKit PDF SDK for iOS iOS V2.2.2.
* Added the features support for ComPDFKit PDF SDK for Android Android V2.2.2.
* Added the ability to save a watermark to the current PDF when adding it.
* Fixed the inaccurate judgment issue in the `hasChange()` method.
* Fixed an issue where some document text fields in forms were not displaying content.
* Fixed an issue on the Android platform where Ink annotations became smaller after drawing.
* Fixed an issue on the Android platform where the pen size shrank when drawing Ink annotations after zooming in on a page.
* Fixed an input issue with the LaBan Key input method on the Android platform.
* Fixed a potential crash issue on the Android platform when enabling the rotate function.
* Fixed a crash issue on the Android platform when importing XFDF annotations.

## 2.2.1
* Added the features support for ComPDFKit PDF SDK for iOS [iOS V2.2.1](https://www.compdf.com/pdf-sdk/changelog-ios#v2-2-1).
* Added the features support for ComPDFKit PDF SDK for Android [Android V2.2.1](https://www.compdf.com/pdf-sdk/changelog-android#v2-2-1).
* Added API for importing fonts.
* Added API for security settings.
* Added view-related APIs, including opening thumbnail lists, preview settings, watermark editing, and security settings.
* Fixed the issue with the `CPDFReaderView` UI component on Android, which caused the Activity theme to be abnormal.
* Fixed an issue where certain documents could crash when importing XFDF annotations.
* Fixed an issue on iOS where the author information for Ink annotations was not displayed.
* Fixed a crash in iOS 18 when editing content in the context menu.
* Fixed a crash on certain Android devices when initializing the SDK.
* Fixed a crash on Android related to screenshot functionality.
* Optimize the screenshot function of the Android platform to improve the quality of image capture
* Fixed an issue on Android with the LaBan Key input method.
* Fixed an issue on Android where the modified date was not updated when saving a modified document.
* Fixed a crash on Android related to the undo operation in content editing.
* Fixed an issue on Android where form background color was transparent when highlighting forms was not enabled.
* Fixed an issue on Android where annotation text would display incorrectly when editing text in highlighted comment areas.
* Fixed an issue on Android where cloud comment borders were displayed incorrectly in graphic annotations.
  For detailed information about the new interfaces, please refer to `CPDFReaderView.tsx` and `CPDFDocument.tsx`.

## 2.2.0

* Added features support for ComPDFKit PDF SDK for [Android V2.2.0](https://www.compdf.com/pdf-sdk/changelog-android#v2-2-0).
* Added features support for ComPDFKit PDF SDK for [iOS V2.2.0](https://www.compdf.com/pdf-sdk/changelog-ios#v2-2-0).
* Added import and export annotation interfaces.
* Added delete all annotations interface.
* Added get page number interface and page number listener callback.
* Added save document callback.
* Optimized document saving logic on iOS platform.

## 2.1.3-2

* Added the features support for ComPDFKit PDF SDK for Android V2.1.3.
* Fixed crash issue when opening certain documents.
* Fixed crash issue when adding mark annotations to some documents.
* Fixed potential crash during SDK initialization.
* Fixed incomplete display of underline annotations.
* Fixed abnormal annotation display after rotating the page.
* Fixed crash when releasing watermarks.
* Fixed memory leak in the property window of the ComPDFKit_Tools module.

## 2.1.3-1

* Added the features support for ComPDFKit PDF SDK for iOS V2.1.3.
* iOS annotation toolbar image button adaptation for iPad.
* RN iOS sandbox structure modification.


## 2.1.2
* Added `CPDFReaderView` UI component.
* Optimize document opening speed.


## 2.1.1
* Added the features support for ComPDFKit PDF SDK for iOS V2.1.1.
* Added the features support for ComPDFKit PDF SDK for Android V2.1.1.
* Optimized the logic for selecting text by long press.
* Fixed low text contrast issue in dark mode for some documents.
* Fixed crash issues with some documents.


## 2.1.0
* Added the features support for ComPDFKit PDF SDK for iOS V2.1.0.
* Added the features support for ComPDFKit PDF SDK for Android V2.1.0.
* Added annotation reply functionality.
* Optimized text aggregation logic for content editing.
* Added font subsetting.
* Added screenshot feature.
* Android platform adaptation for **Laban Key Keyboard**.
* Fixed an issue with the Ink annotation color display on Android.


## 2.0.1 - 13 May 2024
* Provide dependency methods from GitHub and npm.
* Added the features support for ComPDFKit PDF SDK for iOS V2.0.1.
* Added the features support for ComPDFKit PDF SDK for Android V2.0.1.
* Fix the issue of continuous memory growth.

## 2.0.1-beta.2 - 13 May 2024
* Adjust some document description errors.

## 2.0.1-beta.1 - 10 May 2024
* Provide dependency methods from GitHub and npm.
* Added the features support for ComPDFKit PDF SDK for iOS V2.0.1.
* Added the features support for ComPDFKit PDF SDK for Android V2.0.1.
* Fix the issue of continuous memory growth.
