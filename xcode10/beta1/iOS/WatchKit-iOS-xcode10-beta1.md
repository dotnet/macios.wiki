#WatchKit.framework
https://github.com/xamarin/xamarin-macios/pull/4204

``` diff
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/WatchKit.framework/Headers/WKExtension.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/WatchKit.framework/Headers/WKExtension.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/WatchKit.framework/Headers/WKExtension.h	2018-04-27 20:07:28.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/WatchKit.framework/Headers/WKExtension.h	2018-05-31 01:40:46.000000000 -0700
@@ -35,7 +37,8 @@
 } WK_AVAILABLE_WATCHOS_ONLY(3.0);
 @property (nonatomic, readonly) WKApplicationState applicationState WK_AVAILABLE_WATCHOS_ONLY(3.0);
 @property (nonatomic, readonly) BOOL isApplicationRunningInDock WK_AVAILABLE_WATCHOS_ONLY(4.0);
-@property (nonatomic, getter=isAutorotating) BOOL autorotating WK_AVAILABLE_WATCHOS_ONLY(4.0);	  // default is NO
+@property (nonatomic, getter=isAutorotating) BOOL autorotating WK_AVAILABLE_WATCHOS_ONLY(4.0);	  // enables autorotation, default is NO
+@property (nonatomic, readonly, getter=isAutorotated) BOOL autorotated WK_AVAILABLE_WATCHOS_ONLY(4.2);  // is the UI currently autorotated?
 
 // when frontmostTimeoutExtended is YES, default time for "ON SCREEN WAKE SHOW LAST APP" setting of 2 minutes will be extended to 8 minutes for this app
 @property (nonatomic, getter=isFrontmostTimeoutExtended) BOOL frontmostTimeoutExtended WK_AVAILABLE_WATCHOS_ONLY(4.0);
```