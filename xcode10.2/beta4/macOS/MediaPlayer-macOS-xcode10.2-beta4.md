# MediaPlayer.framework
https://github.com/xamarin/xamarin-macios/pull/5717

``` diff
diff -ruN /Applications/Xcode102-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPError.h /Applications/Xcode102-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPError.h
--- /Applications/Xcode102-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPError.h	2019-02-12 01:46:42.000000000 -0500
+++ /Applications/Xcode102-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MediaPlayer.framework/Headers/MPError.h	2019-02-24 02:34:19.000000000 -0500
@@ -22,6 +22,6 @@
     MPErrorNotSupported,                            // the request is not supported (ex: trying to add items to a smart playlist)
     MPErrorCancelled MP_API(ios(10.1)),             // the request was cancelled before it could complete
     MPErrorRequestTimedOut MP_API(ios(10.3)),
-} MP_API(ios(9.3)) MP_PROHIBITED(watchos);
+} MP_API(ios(9.3), macos(10.14.2)) MP_PROHIBITED(watchos);
 
 NS_ASSUME_NONNULL_END

```