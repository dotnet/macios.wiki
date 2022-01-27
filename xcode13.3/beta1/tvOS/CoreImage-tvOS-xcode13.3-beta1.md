#CoreImage.framework

``` diff
diff -ruN /Applications/Xcode_13.2.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreImage.framework/Headers/CIContext.h /Applications/Xcode_13.3.0-beta.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreImage.framework/Headers/CIContext.h
--- /Applications/Xcode_13.2.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreImage.framework/Headers/CIContext.h	2021-11-19 10:26:36.000000000 -0500
+++ /Applications/Xcode_13.3.0-beta.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreImage.framework/Headers/CIContext.h	2022-01-25 13:16:47.000000000 -0500
@@ -232,10 +232,9 @@
 
 #if COREIMAGE_SUPPORTS_IOSURFACE
 /* Render 'image' to the given IOSurface.
- * The 'bounds' parameter has the following behavior:
- *    The 'image' is rendered into 'surface' so that
- *      point (0,0) of 'image' aligns to the lower left corner of 'surface'.
- *      The 'bounds' acts like a clip rect to limit what region of 'surface' is modified.
+ * Point (0,0) in the image coordinate sysyem will align to the lower left corner of 'surface'.
+ * The 'bounds' parameter acts as a clip rect to limit what region of 'surface' is modified.
+ * If 'colorSpace' is nil, CI will not color match to the destination.
  */
 - (void)render:(CIImage *)image
    toIOSurface:(IOSurfaceRef)surface
@@ -253,12 +252,8 @@
 toCVPixelBuffer:(CVPixelBufferRef)buffer NS_AVAILABLE(10_11,5_0);
 
 /* Render 'image' to the given CVPixelBufferRef.
- * The 'bounds' parameter has the following behavior:
- *    In OS X and iOS 9 and later:  The 'image' is rendered into 'buffer' so that
- *      point (0,0) of 'image' aligns to the lower left corner of 'buffer'.
- *      The 'bounds' acts like a clip rect to limit what region of 'buffer' is modified.
- *    In iOS 8 and earlier: The 'bounds' parameter acts to specify the region of 'image' to render.
- *      This region (regardless of its origin) is rendered at upper-left corner of 'buffer'.
+ * Point (0,0) in the image coordinate sysyem will align to the lower left corner of 'buffer'.
+ * The 'bounds' parameter acts as a clip rect to limit what region of 'buffer' is modified.
  * If 'colorSpace' is nil, CI will not color match to the destination.
  */
 - (void)render:(CIImage *)image

```