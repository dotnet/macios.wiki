#Photos.framework
https://github.com/dotnet/macios/pull/27247

``` diff
diff -ruN /Applications/Xcode_27.2.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Photos.framework/Headers/PhotosTypes.h /Applications/Xcode_27.3.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Photos.framework/Headers/PhotosTypes.h
--- /Applications/Xcode_27.2.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Photos.framework/Headers/PhotosTypes.h	2026-10-10 10:17:28
+++ /Applications/Xcode_27.3.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Photos.framework/Headers/PhotosTypes.h	2026-11-04 09:32:02
@@ -132,6 +132,13 @@
     PHAssetEditOperationContent     = 2,
     PHAssetEditOperationProperties  = 3,
 
+    /// Whether Live Photo video playback can be enabled or disabled for the asset.
+    ///
+    /// If true, use ``/Photos/PHAssetChangeRequest/setLivePhotoVideoPlaybackEnabled:`` to change the setting.
+    /// This is false for an asset that is not a Live Photo, or a Live Photo whose video was hidden by an
+    /// edit without a paired video (that video cannot be restored without discarding the edit)
+    PHAssetEditOperationSetLivePhotoVideoPlaybackEnabled API_AVAILABLE(macos(27.3), ios(27.3), tvos(27.3), visionos(27.3)) = 4,
+
 };
 
 typedef NS_ENUM(NSInteger, PHAssetPlaybackStyle) {

```