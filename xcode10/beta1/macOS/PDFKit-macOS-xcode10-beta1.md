#PDFKit.framework
https://github.com/xamarin/xamarin-macios/pull/4439

``` diff
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Quartz.framework/Frameworks/PDFKit.framework/Headers/PDFView.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/Quartz.framework/Frameworks/PDFKit.framework/Headers/PDFView.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Quartz.framework/Frameworks/PDFKit.framework/Headers/PDFView.h	2018-02-19 21:06:08.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/Quartz.framework/Frameworks/PDFKit.framework/Headers/PDFView.h	2018-05-25 17:54:54.000000000 -0700
@@ -147,7 +147,7 @@
 
 // Toggle displaying or not displaying page breaks (spacing) between pages. This spacing value
 // is defined by the pageBreakMargins property. If displaysPageBreaks is NO, then pageBreakMargins
-// will always return { 0.0, 0.0, 0.0, 0.0 }
+// will always return { 0.0, 0.0, 0.0, 0.0 }. Default is YES.
 @property (nonatomic) BOOL displaysPageBreaks;
 
 // If displaysPageBreaks is enabled, you may customize the spacing between pages by defining margins for

```