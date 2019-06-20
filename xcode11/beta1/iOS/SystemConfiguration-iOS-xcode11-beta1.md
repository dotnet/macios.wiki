# SystemConfiguration.framework
## Sebastien

``` diff
diff -ruN /tmp/68177-12107/SystemConfiguration.framework/Headers/SCNetworkConfiguration.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/SystemConfiguration.framework/Headers/SCNetworkConfiguration.h
--- /tmp/68177-12107/SystemConfiguration.framework/Headers/SCNetworkConfiguration.h	2019-06-05 16:44:59.000000000 -0700
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/SystemConfiguration.framework/Headers/SCNetworkConfiguration.h	2019-06-01 13:41:01.000000000 -0700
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
diff -ruN /tmp/68177-12107/SystemConfiguration.framework/Headers/SCSchemaDefinitions.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/SystemConfiguration.framework/Headers/SCSchemaDefinitions.h
--- /tmp/68177-12107/SystemConfiguration.framework/Headers/SCSchemaDefinitions.h	2019-06-05 16:44:59.000000000 -0700
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/SystemConfiguration.framework/Headers/SCSchemaDefinitions.h	2019-06-01 22:38:53.000000000 -0700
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