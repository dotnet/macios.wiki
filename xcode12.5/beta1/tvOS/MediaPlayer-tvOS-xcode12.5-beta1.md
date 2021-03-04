# MediaPlayer.framework
https://github.com/xamarin/xamarin-macios/pull/10780

``` diff
diff -ruN /Applications/Xcode_12.4.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPMediaItem.h /Applications/Xcode_12.5.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPMediaItem.h
--- /Applications/Xcode_12.4.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPMediaItem.h	2021-01-08 12:23:34.000000000 -0500
+++ /Applications/Xcode_12.5.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPMediaItem.h	2021-01-29 12:53:49.000000000 -0500
@@ -198,6 +198,10 @@
     MP_API(ios(10.3), tvos(10.3), watchos(5.0), macos(10.13));
 @property (nonatomic, readonly) NSString *playbackStoreID MP_API(ios(10.3));
 
+MP_EXTERN NSString * const MPMediaItemPropertyIsPreorder
+    MP_API(ios(14.5), tvos(14.5), watchos(7.3), macos(11.3));
+@property (nonatomic, readonly, getter=isPreorder) BOOL preorder MP_API(ios(10.3));
+
 @end
 
 //-----------------------------------------------------

```