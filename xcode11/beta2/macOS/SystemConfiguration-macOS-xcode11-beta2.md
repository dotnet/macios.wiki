# SystemConfiguration.framework
## Sebastien

``` diff
diff -ruN /tmp/62023-8627/SystemConfiguration.framework/Headers/CaptiveNetwork.h /Applications/Xcode11-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/SystemConfiguration.framework/Headers/CaptiveNetwork.h
--- /tmp/62023-8627/SystemConfiguration.framework/Headers/CaptiveNetwork.h	2019-06-17 14:07:28.000000000 -0400
+++ /Applications/Xcode11-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/SystemConfiguration.framework/Headers/CaptiveNetwork.h	2019-06-14 04:56:02.000000000 -0400
@@ -164,7 +164,6 @@
  */
 CFDictionaryRef __nullable
 CNCopyCurrentNetworkInfo	(CFStringRef	interfaceName)
-    API_DEPRECATED_WITH_REPLACEMENT("Replaced by <WiFi/WiFi.h>", ios(4.1, API_TO_BE_DEPRECATED))
     API_AVAILABLE(ios(4.1))
     API_UNAVAILABLE(macos, tvos, watchos);
 

```