# SystemConfiguration.framework
## Sebastien

``` diff
diff -ruN /tmp/70810-24984/SystemConfiguration.framework/Headers/CaptiveNetwork.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/SystemConfiguration.framework/Headers/CaptiveNetwork.h
--- /tmp/70810-24984/SystemConfiguration.framework/Headers/CaptiveNetwork.h	2019-06-05 16:45:35.000000000 -0700
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/SystemConfiguration.framework/Headers/CaptiveNetwork.h	2019-05-18 18:16:36.000000000 -0700
@@ -164,6 +164,7 @@
  */
 CFDictionaryRef __nullable
 CNCopyCurrentNetworkInfo	(CFStringRef	interfaceName)
+    API_DEPRECATED_WITH_REPLACEMENT("Replaced by <WiFi/WiFi.h>", ios(4.1, API_TO_BE_DEPRECATED))
     API_AVAILABLE(ios(4.1))
     API_UNAVAILABLE(macos, tvos, watchos);
 
diff -ruN /tmp/70810-24984/SystemConfiguration.framework/Headers/SCNetworkConfiguration.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/SystemConfiguration.framework/Headers/SCNetworkConfiguration.h
--- /tmp/70810-24984/SystemConfiguration.framework/Headers/SCNetworkConfiguration.h	2019-06-05 16:45:34.000000000 -0700
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/SystemConfiguration.framework/Headers/SCNetworkConfiguration.h	2019-06-01 13:41:01.000000000 -0700
@@ -577,13 +577,15 @@
 		media subtype and options.
 	@param interface The desired network interface.
 	@param subtype The desired media subtype (e.g. "autoselect", "100baseTX", ...).
+		If NULL, no specific media subtype will be requested.
 	@param options The desired media options (e.g. "half-duplex", "full-duplex", ...).
+		If NULL, no specific media options will be requested.
 	@result TRUE if the configuration was updated; FALSE if an error was encountered.
  */
 Boolean
-SCNetworkInterfaceSetMediaOptions		(SCNetworkInterfaceRef		interface,
-						 CFStringRef			subtype,
-						 CFArrayRef			options)	API_AVAILABLE(macos(10.5))
+SCNetworkInterfaceSetMediaOptions		(SCNetworkInterfaceRef			interface,
+						 CFStringRef		__nullable	subtype,
+						 CFArrayRef		__nullable	options)	API_AVAILABLE(macos(10.5))
 												API_UNAVAILABLE(ios, tvos, watchos);
 
 /*!
diff -ruN /tmp/70810-24984/SystemConfiguration.framework/Headers/SCSchemaDefinitions.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/SystemConfiguration.framework/Headers/SCSchemaDefinitions.h
--- /tmp/70810-24984/SystemConfiguration.framework/Headers/SCSchemaDefinitions.h	2019-06-05 16:45:35.000000000 -0700
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/SystemConfiguration.framework/Headers/SCSchemaDefinitions.h	2019-06-01 22:38:53.000000000 -0700
@@ -1617,7 +1615,7 @@
   @const kSCPropNetPPPPlugins
   @discussion Value is a CFArray[CFString]
  */
-extern const CFStringRef kSCPropNetPPPPlugins                               API_AVAILABLE(macos(10.2)) API_UNAVAILABLE(ios, tvos, watchos);
+extern const CFStringRef kSCPropNetPPPPlugins                               API_DEPRECATED("No longer supported", macos(10.2,10.15)) API_UNAVAILABLE(ios, tvos, watchos);
 #define kSCPropNetPPPPlugins kSCPropNetPPPPlugins
 
 /*!
@@ -1659,7 +1657,7 @@
   @const kSCPropNetPPPAuthEAPPlugins
   @discussion Value is a CFArray[CFString]
  */
-extern const CFStringRef kSCPropNetPPPAuthEAPPlugins                        API_AVAILABLE(macos(10.3)) API_UNAVAILABLE(ios, tvos, watchos);
+extern const CFStringRef kSCPropNetPPPAuthEAPPlugins                        API_DEPRECATED("No longer supported", macos(10.3,10.15)) API_UNAVAILABLE(ios, tvos, watchos);
 #define kSCPropNetPPPAuthEAPPlugins kSCPropNetPPPAuthEAPPlugins
 
 /*!

```