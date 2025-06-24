#PDFKit.framework

``` diff
diff -ruN /Applications/Xcode_26.0.0-beta.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/iOSSupport/System/Library/Frameworks/PDFKit.framework/Headers/PDFAnnotationUtilities.h /Applications/Xcode_26.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/iOSSupport/System/Library/Frameworks/PDFKit.framework/Headers/PDFAnnotationUtilities.h
--- /Applications/Xcode_26.0.0-beta.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/iOSSupport/System/Library/Frameworks/PDFKit.framework/Headers/PDFAnnotationUtilities.h	2025-05-25 04:43:08
+++ /Applications/Xcode_26.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/iOSSupport/System/Library/Frameworks/PDFKit.framework/Headers/PDFAnnotationUtilities.h	2025-06-14 03:37:22
@@ -241,12 +241,6 @@
 // Used by annotations type(s): /Widget (field type(s): /Btn).
 @property (nonatomic, copy) NSString *buttonWidgetStateString;
 
-// This is a property that holds the annotations that would represent the signature that was used to sign this widget.
-// It changes with the platform.
-// On iOS this field holds a struct that represents a PPK Signature
-// On OSX this field holds the AKSignatureAnnotation
-@property (nonatomic, copy, nullable) id signatureAnnotationForRendering;
-
 // Used to tell if an annotation is open or closed.
 // Used by annotations type(s): /Popup.
 @property (nonatomic, getter=isOpen) BOOL open;
diff -ruN /Applications/Xcode_26.0.0-beta.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/iOSSupport/System/Library/Frameworks/PDFKit.framework/Headers/PDFPage.h /Applications/Xcode_26.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/iOSSupport/System/Library/Frameworks/PDFKit.framework/Headers/PDFPage.h
--- /Applications/Xcode_26.0.0-beta.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/iOSSupport/System/Library/Frameworks/PDFKit.framework/Headers/PDFPage.h	2025-05-25 03:24:04
+++ /Applications/Xcode_26.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/iOSSupport/System/Library/Frameworks/PDFKit.framework/Headers/PDFPage.h	2025-06-14 04:09:07
@@ -29,9 +29,7 @@
     kPDFIconArea =          (1UL << 6),
     kPDFPopupArea =         (1UL << 7),
     kPDFImageArea =         (1UL << 8),
-    kPDFTableArea =         (1UL << 9),
-    kPDFTableResizeArea =   (1UL << 10),
-
+    
     kPDFAnyArea =           NSIntegerMax
 };
 
@@ -147,12 +145,6 @@
 - (NSInteger)characterIndexAtPoint:(PDFPoint)point;
 
 // -------- selections
-
-// Custom function to handle the copying of entire table cells within annotated/detected tables
-- (nullable PDFSelection *)selectionForTableRect:(PDFRect)tableRect;
-
-// Returns a selection representing table cells between startPoint and endPoint
-- (nullable PDFSelection *)tableSelectionFromPoint:(PDFPoint)startPoint toPoint:(PDFPoint)endPoint;
 
 // Given a rect in page-space, returns a selection representing enclosed text on page.
 - (nullable PDFSelection *)selectionForRect:(PDFRect)rect;

```