# SystemConfiguration.framework
https://github.com/xamarin/xamarin-macios/pull/9520

``` diff
diff -ruN /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/SystemConfiguration.framework/Headers/CaptiveNetwork.h /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/SystemConfiguration.framework/Headers/CaptiveNetwork.h
--- /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/SystemConfiguration.framework/Headers/CaptiveNetwork.h	2020-07-16 19:36:39.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/SystemConfiguration.framework/Headers/CaptiveNetwork.h	2020-07-31 13:13:20.000000000 -0400
@@ -154,7 +154,7 @@
 	- An application will receive a pseudo network information if it is linked against an SDK before iOS 13.0, and if it fails to meet any of the
 	  above 3 requirements.
 	- An application will receive NULL if it is linked against iOS 13.0 SDK or above, and if it fails to meet any of the above 3 requirements.
-	- On Mac Catalyst platform, to receive BSSID of the current Wi-Fi network, an application must have "com.apple.developer.networking.wifi-info"
+	- On Mac Catalyst platform, to receive current Wi-Fi network information, an application must have "com.apple.developer.networking.wifi-info"
 	 entitlement and user's authorization to access location.
 
 	Network Information dictionary will contain the following keys, and values:
@@ -176,8 +176,8 @@
  */
 CFDictionaryRef __nullable
 CNCopyCurrentNetworkInfo	(CFStringRef	interfaceName)
-API_AVAILABLE(ios(4.1), watchos(7.0), macCatalyst(14.0))
-    API_UNAVAILABLE(macos, tvos);
+API_AVAILABLE(ios(4.1), macCatalyst(14.0))
+    API_UNAVAILABLE(macos, tvos, watchos);
 
 __END_DECLS
 

```