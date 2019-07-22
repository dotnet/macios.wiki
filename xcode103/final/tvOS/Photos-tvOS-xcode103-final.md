#Photos.framework

``` diff
diff -ruN /tmp/33810-18733/Photos.framework/Headers/PHLivePhotoEditingContext.h /Applications/Xcode103.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Photos.framework/Headers/PHLivePhotoEditingContext.h
--- /tmp/33810-18733/Photos.framework/Headers/PHLivePhotoEditingContext.h	2019-07-22 14:17:17.000000000 -0500
+++ /Applications/Xcode103.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Photos.framework/Headers/PHLivePhotoEditingContext.h	2019-07-11 10:29:09.000000000 -0500
@@ -21,7 +21,7 @@
 
 typedef NSString * const PHLivePhotoEditingOption NS_STRING_ENUM;
 
-API_AVAILABLE(macos(10.12), ios(10.0))
+NS_AVAILABLE(10_12, 10_0)
 @interface PHLivePhotoEditingContext : NSObject
 
 /// Initializer from the specified live photo input
@@ -84,7 +84,7 @@
     
     /// Indicates a video frame
     PHLivePhotoFrameTypeVideo,
-} API_AVAILABLE(macos(10.12), ios(10.0));
+} NS_ENUM_AVAILABLE(10_12, 10_0);
 
 /// Protocol that describes a single frame of a live photo
 @protocol PHLivePhotoFrame
@@ -111,6 +111,6 @@
 /// If set to NO (the default) the live photo will always be rendered before playback
 /// If set to YES, the editing context might still choose to render first for performance reasons
 /// This option is ignored by the saveLivePhotoToOutput method
-extern PHLivePhotoEditingOption PHLivePhotoShouldRenderAtPlaybackTime API_AVAILABLE(macos(10.12), ios(11.0));
+extern PHLivePhotoEditingOption PHLivePhotoShouldRenderAtPlaybackTime NS_AVAILABLE(10_12, 11_0);
 
 NS_ASSUME_NONNULL_END

```