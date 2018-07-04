#MediaPlayer.framework
https://github.com/xamarin/xamarin-macios/pull/4387

``` diff
diff -ruN /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPMediaItem.h /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPMediaItem.h
--- /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPMediaItem.h	2018-05-31 00:11:28.000000000 -0400
+++ /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPMediaItem.h	2018-06-10 04:53:07.000000000 -0400
@@ -164,8 +164,7 @@
 
 //-----------------------------------------------------
 
-MP_API(ios(3.0), tvos(9.0), macos(10.12.2))
-MP_PROHIBITED(watchos)
+MP_API(ios(3.0), tvos(9.0), macos(10.12.2), watchos(5.0))
 @interface MPMediaItemArtwork : NSObject
 
 #if TARGET_OS_IPHONE

```