#PDFKit.framework

``` diff
diff -ruN /tmp/59035-583/PDFKit.framework/Headers/PDFKit.apinotes /Applications/Xcode11-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PDFKit.framework/Headers/PDFKit.apinotes
--- /tmp/59035-583/PDFKit.framework/Headers/PDFKit.apinotes	2019-05-20 04:42:28.000000000 -0400
+++ /Applications/Xcode11-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PDFKit.framework/Headers/PDFKit.apinotes	2019-06-09 00:22:59.000000000 -0400
@@ -1,44 +1,5 @@
 Name: PDFKit
 Classes:
-  - Name: PDFAction
-    Properties:
-      - Name:            type
-        PropertyKind:    Instance
-        SwiftImportAsAccessors: true
-  - Name: PDFThumbnailView
-    Properties:
-      - Name:            selectedPages
-        PropertyKind:    Instance
-        SwiftImportAsAccessors: true
-  - Name: PDFView
-    Properties:
-      - Name:            canGoBack
-        PropertyKind:    Instance
-        SwiftImportAsAccessors: true
-      - Name:            canGoForward
-        PropertyKind:    Instance
-        SwiftImportAsAccessors: true
-      - Name:            canGoToFirstPage
-        PropertyKind:    Instance
-        SwiftImportAsAccessors: true
-      - Name:            canGoToLastPage
-        PropertyKind:    Instance
-        SwiftImportAsAccessors: true
-      - Name:            canGoToNextPage
-        PropertyKind:    Instance
-        SwiftImportAsAccessors: true
-      - Name:            canGoToPreviousPage
-        PropertyKind:    Instance
-        SwiftImportAsAccessors: true
-      - Name:            canZoomIn
-        PropertyKind:    Instance
-        SwiftImportAsAccessors: true
-      - Name:            canZoomOut
-        PropertyKind:    Instance
-        SwiftImportAsAccessors: true
-      - Name:            visiblePages
-        PropertyKind:    Instance
-        SwiftImportAsAccessors: true
   - Name: PDFDocument
     Methods:
       - Selector:        "findString:withOptions:"

```