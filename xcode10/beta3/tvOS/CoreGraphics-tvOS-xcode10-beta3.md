#CoreGraphics.framework

``` diff
diff -ruN /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreGraphics.framework/Headers/CGImage.h /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreGraphics.framework/Headers/CGImage.h
--- /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreGraphics.framework/Headers/CGImage.h	2018-06-14 08:49:26.000000000 -0400
+++ /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreGraphics.framework/Headers/CGImage.h	2018-06-29 12:41:53.000000000 -0400
@@ -85,7 +85,10 @@
     CGColorRenderingIntent intent)
     CG_AVAILABLE_STARTING(10.0, 2.0);
 
-/* Create an image mask. */
+/* Create an image mask. Legal values for bits per component are 1, 2, 4 and 8.
+ * Bits per pixel must be either the same as bits per component or 8, with
+ * exception of 8 bits per component where bits per pixel can be also 16 or 32.
+ */
 
 CG_EXTERN CGImageRef __nullable CGImageMaskCreate(size_t width, size_t height,
     size_t bitsPerComponent, size_t bitsPerPixel, size_t bytesPerRow,

```