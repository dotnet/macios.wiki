#PDFKit.framework
https://github.com/xamarin/xamarin-macios/pull/9046

``` diff
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PDFKit.framework/Headers/PDFAnnotationUtilities.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PDFKit.framework/Headers/PDFAnnotationUtilities.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PDFKit.framework/Headers/PDFAnnotationUtilities.h	2020-02-29 03:54:16.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PDFKit.framework/Headers/PDFAnnotationUtilities.h	2020-06-06 22:35:53.000000000 -0400
@@ -39,7 +39,8 @@
 {
     kPDFMarkupTypeHighlight = 0,
     kPDFMarkupTypeStrikeOut = 1,
-    kPDFMarkupTypeUnderline = 2
+    kPDFMarkupTypeUnderline = 2,
+    kPDFMarkupTypeRedact    = 3
 };
 
 // Type of control.

```