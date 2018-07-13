#PDFKit.framework
https://github.com/xamarin/xamarin-macios/pull/4439

``` diff
diff -ruN /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Quartz.framework/Frameworks/PDFKit.framework/Headers/PDFView.h /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Quartz.framework/Frameworks/PDFKit.framework/Headers/PDFView.h
--- /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Quartz.framework/Frameworks/PDFKit.framework/Headers/PDFView.h	2018-05-25 20:54:54.000000000 -0400
+++ /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Quartz.framework/Frameworks/PDFKit.framework/Headers/PDFView.h	2018-06-09 04:11:31.000000000 -0400
@@ -171,6 +171,9 @@
 // Allows setting the interpolation quality for images drawn into the PDFView context. 
 @property (nonatomic) PDFInterpolationQuality interpolationQuality PDFKIT_AVAILABLE(10_7, 11_0);
 
+// Specifies if shadows should be drawn around page borders in a PDFView. Defaults to YES.
+@property (nonatomic, setter=enablePageShadows:) BOOL pageShadowsEnabled;
+
 
 // -------- delegate
 

```