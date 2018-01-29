#Metal.framework
## Mandel PR3353

``` diff
diff -ruN /Applications/Xcode92.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLCaptureManager.h /Applications/Xcode93-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLCaptureManager.h
--- /Applications/Xcode92.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLCaptureManager.h	2017-08-07 21:50:11.000000000 -0400
+++ /Applications/Xcode93-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLCaptureManager.h	2018-01-12 22:28:11.000000000 -0500
@@ -42,7 +42,7 @@
 - (void)startCaptureWithDevice:(id<MTLDevice>)device;
 // Starts capturing, for the given command queue, command buffers that are created after invoking this method and committed before invoking -[stopCapture] or clicking Xcode’s stop capture button.
 - (void)startCaptureWithCommandQueue:(id<MTLCommandQueue>)commandQueue;
-// Start a capture with the given scope: from the scope's begin until its end (or Xcode’s stop capture button is pressed), restricting the capture to the scope's device(s) and, if selected, the scope's command queue
+// Start a capture with the given scope: from the scope's begin until its end, restricting the capture to the scope's device(s) and, if selected, the scope's command queue
 - (void)startCaptureWithScope:(id<MTLCaptureScope>)captureScope;
 
 // Stops a capture started from startCaptureWithDevice:/startCaptureWithCommandQueue:/startCaptureWithScope: or from Xcode’s capture button
diff -ruN /Applications/Xcode92.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLResource.h /Applications/Xcode93-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLResource.h
--- /Applications/Xcode92.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLResource.h	2017-08-05 01:29:59.000000000 -0400
+++ /Applications/Xcode93-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLResource.h	2018-01-10 22:45:53.000000000 -0500
@@ -133,13 +133,18 @@
  they are also passed directly into MTLBuffer creation methods.
 */
 
-#define MTLResourceCPUCacheModeShift 0
-#define MTLResourceCPUCacheModeMask  (0xfUL << MTLResourceCPUCacheModeShift)
-#define MTLResourceStorageModeShift  4
-#define MTLResourceStorageModeMask   (0xfUL << MTLResourceStorageModeShift)
+#define MTLResourceCPUCacheModeShift            0
+#define MTLResourceCPUCacheModeMask             (0xfUL << MTLResourceCPUCacheModeShift)
 
-#define MTLResourceHazardTrackingModeShift  8
-#define MTLResourceHazardTrackingModeMask   (0x1UL << MTLResourceHazardTrackingModeShift)
+#define MTLResourceStorageModeShift             4
+#define MTLResourceStorageModeMask              (0xfUL << MTLResourceStorageModeShift)
+
+#define MTLResourceHazardTrackingModeShift      8
+#define MTLResourceHazardTrackingModeMask       (0x1UL << MTLResourceHazardTrackingModeShift)
+
+#define MTLResourceReservedPrivateBitsShift     16
+#define MTLResourceReservedPrivateBit1         (0x1UL << MTLResourceReservedPrivateBitsShift)
+#define MTLResourceReservedPrivateBitsMask     (0xfUL << MTLResourceReservedPrivateBitsShift)
 
 typedef NS_OPTIONS(NSUInteger, MTLResourceOptions)
 {

```