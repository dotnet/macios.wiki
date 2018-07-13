#PDFKit.framework
https://github.com/xamarin/xamarin-macios/pull/4439

``` diff
diff -ruN /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PDFKit.framework/Headers/PDFView.h /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PDFKit.framework/Headers/PDFView.h
--- /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PDFKit.framework/Headers/PDFView.h	2018-06-14 08:50:16.000000000 -0400
+++ /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/PDFKit.framework/Headers/PDFView.h	2018-06-29 10:31:28.000000000 -0400
@@ -172,7 +172,7 @@
 @property (nonatomic) PDFInterpolationQuality interpolationQuality PDFKIT_AVAILABLE(10_7, 11_0);
 
 // Specifies if shadows should be drawn around page borders in a PDFView. Defaults to YES.
-@property (nonatomic, setter=enablePageShadows:) BOOL pageShadowsEnabled;
+@property (nonatomic, setter=enablePageShadows:) BOOL pageShadowsEnabled PDFKIT_AVAILABLE(10_14, 12_0);
 
 
 // Changes the underlying scroll view to use a UIPageViewController as a way to layout and navigate

```