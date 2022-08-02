#CFNetwork.framework
https://github.com/xamarin/xamarin-macios/pull/9293

``` diff
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CFNetwork.framework/Headers/CFNetServices.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CFNetwork.framework/Headers/CFNetServices.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CFNetwork.framework/Headers/CFNetServices.h	2020-06-06 06:23:39.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CFNetwork.framework/Headers/CFNetServices.h	2020-07-17 06:24:04.000000000 -0400
@@ -141,7 +141,12 @@
    * The given CFNetServiceResolveWithTimeout has hit the timeout
    * before a successful resolve.
    */
-  kCFNetServicesErrorTimeout	= -72007L
+  kCFNetServicesErrorTimeout	= -72007L,
+
+  /*
+   * Missing required configuration for local network access.
+   */
+  kCFNetServicesErrorMissingRequiredConfiguration API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0)) API_UNAVAILABLE(watchos) = -72008L,
 };
 
 

```