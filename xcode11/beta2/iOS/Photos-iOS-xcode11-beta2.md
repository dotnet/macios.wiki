#Photos.framework
https://github.com/xamarin/xamarin-macios/pull/6521

``` diff
diff -ruN /tmp/59035-583/Photos.framework/Headers/PhotosTypes.h /Applications/Xcode11-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Photos.framework/Headers/PhotosTypes.h
--- /tmp/59035-583/Photos.framework/Headers/PhotosTypes.h	2019-06-17 14:07:05.000000000 -0400
+++ /Applications/Xcode11-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Photos.framework/Headers/PhotosTypes.h	2019-06-13 23:52:38.000000000 -0400
@@ -169,6 +169,7 @@
     PHAssetResourceTypePairedVideo API_AVAILABLE(ios(9.1)) = 9,
     PHAssetResourceTypeFullSizePairedVideo API_AVAILABLE(macos(10.15), ios(10)) = 10,
     PHAssetResourceTypeAdjustmentBasePairedVideo API_AVAILABLE(macos(10.15), ios(10)) = 11,
+    PHAssetResourceTypeAdjustmentBaseVideo API_AVAILABLE(macos(10.15), ios(13)) = 12,
 } API_AVAILABLE(ios(9));
 
 API_AVAILABLE_END

```