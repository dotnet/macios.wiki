#MediaPlayer.framework

``` diff
diff -ruN /tmp/22092-5719/MediaPlayer.framework/Headers/MPNowPlayingInfoCenter.h /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPNowPlayingInfoCenter.h
--- /tmp/22092-5719/MediaPlayer.framework/Headers/MPNowPlayingInfoCenter.h	2019-07-29 14:47:39.000000000 -0400
+++ /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPNowPlayingInfoCenter.h	2019-07-25 17:56:58.000000000 -0400
@@ -67,7 +67,7 @@
 /// the application's audio session. This property must be set every time
 /// the app begins or halts playback, otherwise remote control functionality may
 /// not work as expected.
-@property (nonatomic) MPNowPlayingPlaybackState playbackState MP_API(macos(10.12.2), ios(13.0), uikitformac(13.0));
+@property (nonatomic) MPNowPlayingPlaybackState playbackState MP_API(macos(10.12.2), ios(13.0), macCatalyst(13.0));
 
 @end
 

```