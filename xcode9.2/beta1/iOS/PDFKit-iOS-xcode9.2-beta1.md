#PDFKit.framework

``` diff
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PDFKit.framework/Headers/PDFAnnotationUtilities.h /Applications/Xcode92-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PDFKit.framework/Headers/PDFAnnotationUtilities.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PDFKit.framework/Headers/PDFAnnotationUtilities.h	2017-08-05 01:23:30.000000000 -0400
+++ /Applications/Xcode92-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PDFKit.framework/Headers/PDFAnnotationUtilities.h	2017-10-26 00:29:52.000000000 -0400
@@ -126,6 +126,10 @@
 // Used by annotations type(s): /FreeText, /Widget (field type(s): /Btn, /Ch, and /Tx).
 @property (nonatomic, copy, nullable) PDFKitPlatformColor *fontColor;
 
+// Interior color of the annotation.
+// Used by annotations type(s): /Circle, /Line, /Square.
+@property (nonatomic, copy, nullable) PDFKitPlatformColor *interiorColor;
+
 // Alignment of text within annotation bounds.  Supported: NSLeftTextAlignment, NSRightTextAlignment and
 // NSCenterTextAlignment.
 // Used by annotations type(s): /FreeText, /Widget (field type(s): /Tx).
@@ -270,6 +274,11 @@
 // Used by annotations type(s): /Widget (field type(s): /Btn, /Ch, /Tx).
 @property (nonatomic, copy, nullable) PDFKitPlatformColor *backgroundColor;
 
+// Name of stamp annotation. Standard stamps include names like, "Approved", "Draft", "TopSecret", etc.
+// The name must be representable as ASCII. Very little is rendered if the annotation has no appearance stream.
+// Used by annotations type(s): /Stamp
+@property (nonatomic, copy, nullable) NSString *stampName;
+
 @end
 
 NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PDFKit.framework/Headers/PDFOutline.h /Applications/Xcode92-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PDFKit.framework/Headers/PDFOutline.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PDFKit.framework/Headers/PDFOutline.h	2017-08-03 19:23:00.000000000 -0400
+++ /Applications/Xcode92-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PDFKit.framework/Headers/PDFOutline.h	2017-10-24 03:54:19.000000000 -0400
@@ -47,7 +47,7 @@
 @property (nonatomic, readonly) NSUInteger index PDFKIT_AVAILABLE(10_5, 11_0);
 
 // PDFOutline child at index. Will throw exception if index is out of range.
-- (PDFOutline *)childAtIndex:(NSUInteger)index;
+- (nullable PDFOutline *)childAtIndex:(NSUInteger)index;
 
 // To build up a PDFOutline hierarchy, you call this method to add children outline items. For the simplest of outlines 
 // you would, at the very least, have to add items to the outline root item.
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PDFKit.framework/Headers/PDFPage.h /Applications/Xcode92-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PDFKit.framework/Headers/PDFPage.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PDFKit.framework/Headers/PDFPage.h	2017-08-05 01:19:33.000000000 -0400
+++ /Applications/Xcode92-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PDFKit.framework/Headers/PDFPage.h	2017-10-26 00:29:52.000000000 -0400
@@ -148,7 +148,7 @@
 // NOTE: External page links are not preserved.
 // NOTE: Versions of PDFKit before SnowLeopard did not return autorelease data for -[dataRepresentation]. You had to 
 // release the data yourself. Beginning with apps compiled on SnowLeopard the data returned is autoreleased.
-@property (nonatomic, readonly) NSData *dataRepresentation;
+@property (nonatomic, readonly, nullable) NSData *dataRepresentation;
 
 @end
 

```