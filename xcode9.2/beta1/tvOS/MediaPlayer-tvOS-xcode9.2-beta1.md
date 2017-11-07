# MediaPlayer.framework
## Sebastien

``` diff
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPNowPlayingInfoCenter.h /Applications/Xcode92-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPNowPlayingInfoCenter.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPNowPlayingInfoCenter.h	2017-10-02 23:06:39.000000000 -0400
+++ /Applications/Xcode92-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPNowPlayingInfoCenter.h	2017-10-26 00:36:57.000000000 -0400
@@ -55,17 +55,19 @@
 /// Returns the default now playing info center.
 /// The default center holds now playing info about the current application.
 + (MPNowPlayingInfoCenter *)defaultCenter;
++ (instancetype)new NS_UNAVAILABLE;
+- (instancetype)init NS_UNAVAILABLE;
 
 /// The current now playing info for the center.
 /// Setting the info to nil will clear it.
-@property (copy, nullable) NSDictionary<NSString *, id> *nowPlayingInfo;
+@property (nonatomic, copy, nullable) NSDictionary<NSString *, id> *nowPlayingInfo;
 
 /// The current playback state of the app.
 /// This only applies on macOS, where playback state cannot be determined by
 /// the application's audio session. This property must be set every time
 /// the app begins or halts playback, otherwise remote control functionality may
 /// not work as expected.
-@property (assign) MPNowPlayingPlaybackState playbackState MP_API(macos(10.12.2));
+@property (nonatomic) MPNowPlayingPlaybackState playbackState MP_API(macos(10.12.2));
 
 @end
 

```