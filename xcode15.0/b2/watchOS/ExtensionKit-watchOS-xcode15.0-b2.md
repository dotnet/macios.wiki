#ExtensionKit.framework
https://github.com/xamarin/xamarin-macios/pull/18929

``` diff
diff -ruN /Applications/Xcode_15.0.0-beta.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/ExtensionKit.framework/Headers/EXHostViewController.h /Applications/Xcode_15.0.0-beta2.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/ExtensionKit.framework/Headers/EXHostViewController.h
--- /Applications/Xcode_15.0.0-beta.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/ExtensionKit.framework/Headers/EXHostViewController.h	2023-05-23 02:23:15
+++ /Applications/Xcode_15.0.0-beta2.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/ExtensionKit.framework/Headers/EXHostViewController.h	2023-06-10 06:34:13
@@ -18,8 +18,8 @@
 
 @protocol EXHostViewControllerDelegate;
 
-API_AVAILABLE(macos(13.0), ios(17.0))
-API_AVAILABLE(watchos(9.0), tvos(16.0))
+API_AVAILABLE(macos(13.0))
+API_UNAVAILABLE(ios, watchos, tvos)
 #if defined(TARGET_OS_XR) && TARGET_OS_XR
 API_UNAVAILABLE(xros)
 #endif
@@ -50,8 +50,8 @@
 
 @end
 
-API_AVAILABLE(macos(13.0), ios(17.0))
-API_AVAILABLE(watchos(9.0), tvos(16.0))
+API_AVAILABLE(macos(13.0))
+API_UNAVAILABLE(ios, watchos, tvos)
 #if defined(TARGET_OS_XR) && TARGET_OS_XR
 API_UNAVAILABLE(xros)
 #endif

```
