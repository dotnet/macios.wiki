#PDFKit.framework

``` diff
diff -ruN /tmp/4000-14591/PDFKit.framework/Headers/PDFKitPlatform.h /Applications/Xcode11-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PDFKit.framework/Headers/PDFKitPlatform.h
--- /tmp/4000-14591/PDFKit.framework/Headers/PDFKitPlatform.h	2019-09-10 16:31:51.000000000 -0400
+++ /Applications/Xcode11-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PDFKit.framework/Headers/PDFKitPlatform.h	2019-08-19 22:59:10.000000000 -0400
@@ -62,6 +62,7 @@
 #define PDFKitPlatformButton                                    NSButton
 #define PDFKitPlatformButtonCell                                NSButtonCell
 #define PDFKitPlatformAccessibilityElement                      NSAccessibilityElement
+#define PDFKitResponder                                         NSResponder
 
 // Geometry types
 #define PDFPoint                                                NSPoint

```