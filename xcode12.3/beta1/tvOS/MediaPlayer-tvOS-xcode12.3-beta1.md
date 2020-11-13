#MediaPlayer.framework

``` diff
diff -ruN /Applications/Xcode_12.2.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPRemoteCommandEvent.h /Applications/Xcode_12.3.0-beta.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPRemoteCommandEvent.h
--- /Applications/Xcode_12.2.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPRemoteCommandEvent.h	2020-08-10 13:41:15.000000000 -0400
+++ /Applications/Xcode_12.3.0-beta.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPRemoteCommandEvent.h	2020-11-10 17:13:24.000000000 -0500
@@ -76,8 +76,7 @@
 ///
 /// For like/dislike, a "negative like" might be treated differently from a
 /// dislike command. The app might want to remove the "like" flag from the
-/// current track, but not blacklist and skip to the next track as it would for
-/// a dislike command.
+/// current track, but not treat it as a dislike command.
 @property (nonatomic, readonly, getter = isNegative) BOOL negative;
 
 @end

```