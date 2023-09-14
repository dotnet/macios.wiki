#AVKit.framework
https://github.com/xamarin/xamarin-macios/pull/19022

``` diff
diff -ruN /Applications/Xcode_15.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AVKit.framework/Headers/AVKit.h /Applications/Xcode_15.0.0-beta7.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AVKit.framework/Headers/AVKit.h
--- /Applications/Xcode_15.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AVKit.framework/Headers/AVKit.h	2023-08-01 09:02:22
+++ /Applications/Xcode_15.0.0-beta7.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AVKit.framework/Headers/AVKit.h	2023-08-15 21:17:27
@@ -55,7 +55,7 @@
 #import <AVKit/AVPlaybackSpeed.h>
 #endif
 
-#endif // TARGET_OS_IOS && !TARGET_OS_XR
+#endif // TARGET_OS_IOS && !TARGET_OS_VISION
 
 
 #if TARGET_OS_TV
@@ -91,4 +91,4 @@
 #import <AVKit/AVRoutePickerView.h>
 #import <AVKit/UIWindow_AVAdditions.h>
 
-#endif // TARGET_OS_XR
+#endif // TARGET_OS_VISION

```