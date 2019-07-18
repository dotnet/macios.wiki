#Photos.framework
https://github.com/xamarin/xamarin-macios/pull/6521

``` diff
diff -ruN /tmp/25765-3964/Photos.framework/Headers/PhotosTypes.h /Applications/Xcode11-beta4.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Photos.framework/Headers/PhotosTypes.h
--- /tmp/25765-3964/Photos.framework/Headers/PhotosTypes.h	2019-07-17 15:22:55.000000000 -0400
+++ /Applications/Xcode11-beta4.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Photos.framework/Headers/PhotosTypes.h	2019-07-12 11:17:52.000000000 -0400
@@ -138,6 +138,7 @@
     PHAssetMediaSubtypePhotoLive API_AVAILABLE(ios(9.1)) = (1UL << 3),
     PHAssetMediaSubtypePhotoDepthEffect API_AVAILABLE(macos(10.12.2), ios(10.2), tvos(10.1)) = (1UL << 4),
 
+    
     // Video subtypes
     PHAssetMediaSubtypeVideoStreamed      = (1UL << 16),
     PHAssetMediaSubtypeVideoHighFrameRate = (1UL << 17),
@@ -170,6 +171,7 @@
     PHAssetResourceTypeFullSizePairedVideo API_AVAILABLE(macos(10.15), ios(10)) = 10,
     PHAssetResourceTypeAdjustmentBasePairedVideo API_AVAILABLE(macos(10.15), ios(10)) = 11,
     PHAssetResourceTypeAdjustmentBaseVideo API_AVAILABLE(macos(10.15), ios(13)) = 12,
+
 } API_AVAILABLE(ios(9));
 
 API_AVAILABLE_END

```