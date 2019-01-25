#MediaPlayer.framework
https://github.com/xamarin/xamarin-macios/pull/5483

``` diff
diff -ruN /Applications/Xcode101.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPPlayableContentManager.h /Applications/Xcode102-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPPlayableContentManager.h
--- /Applications/Xcode101.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPPlayableContentManager.h	2018-10-16 01:39:14.000000000 -0400
+++ /Applications/Xcode102-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPPlayableContentManager.h	2019-01-22 13:13:34.000000000 -0500
@@ -26,7 +26,7 @@
 @property (nonatomic, readonly) MPPlayableContentManagerContext *context MP_API(ios(8.4));
 
 /// Tells the content manager which MPContentItems are currently playing based on their identifiers.
-@property (nonatomic, strong) NSArray<NSString *> *nowPlayingIdentifiers MP_API(ios(10.0));
+@property (nonatomic, copy) NSArray<NSString *> *nowPlayingIdentifiers MP_API(ios(10.0));
 
 /// Returns the application's instance of the content manager.
 + (instancetype)sharedContentManager;

```