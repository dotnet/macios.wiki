#Metal.framework
## Mandel PR3353

``` diff
diff -ruN /Applications/Xcode92.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLResource.h /Applications/Xcode93-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLResource.h
--- /Applications/Xcode92.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLResource.h	2017-08-05 01:29:59.000000000 -0400
+++ /Applications/Xcode93-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Metal.framework/Headers/MTLResource.h	2018-01-10 22:45:53.000000000 -0500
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