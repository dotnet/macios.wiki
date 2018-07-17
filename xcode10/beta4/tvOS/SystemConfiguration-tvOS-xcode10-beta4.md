#SystemConfiguration.framework

``` diff
diff -ruN /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/SystemConfiguration.framework/Headers/CaptiveNetwork.h /Applications/Xcode10-beta4.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/SystemConfiguration.framework/Headers/CaptiveNetwork.h
--- /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/SystemConfiguration.framework/Headers/CaptiveNetwork.h	2018-06-29 16:31:31.000000000 +0200
+++ /Applications/Xcode10-beta4.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/SystemConfiguration.framework/Headers/CaptiveNetwork.h	2018-07-08 22:46:08.000000000 +0200
@@ -77,7 +77,7 @@
 CNSetSupportedSSIDs	(CFArrayRef	ssidArray)
     API_AVAILABLE(macos(10.8))
     API_DEPRECATED_WITH_REPLACEMENT("Replaced by <NetworkExtension/NEHotspotHelper.h>", ios(4.0,9.0))
-    API_PROHIBITED(tvos, watchos);
+    API_UNAVAILABLE(tvos, watchos);
 
 /*!
 	@function CNMarkPortalOnline
@@ -92,7 +92,7 @@
 CNMarkPortalOnline	(CFStringRef	interfaceName)
     API_AVAILABLE(macos(10.8))
     API_DEPRECATED_WITH_REPLACEMENT("Replaced by <NetworkExtension/NEHotspotHelper.h>", ios(4.0,9.0))
-    API_PROHIBITED(tvos, watchos);
+    API_UNAVAILABLE(tvos, watchos);
 
 /*!
 	@function CNMarkPortalOffline
@@ -105,7 +105,7 @@
 CNMarkPortalOffline	(CFStringRef	interfaceName)
     API_AVAILABLE(macos(10.8))
     API_DEPRECATED_WITH_REPLACEMENT("Replaced by <NetworkExtension/NEHotspotHelper.h>", ios(4.0,9.0))
-    API_PROHIBITED(tvos, watchos);
+    API_UNAVAILABLE(tvos, watchos);
 
 /*!
  @function CNCopySupportedInterfaces
@@ -117,7 +117,7 @@
 CFArrayRef __nullable
 CNCopySupportedInterfaces	(void)
     API_AVAILABLE(macos(10.8), ios(4.1))
-    API_PROHIBITED(tvos, watchos);
+    API_UNAVAILABLE(tvos, watchos);
 
 /*!
  @constant kCNNetworkInfoKeySSIDData
@@ -125,7 +125,7 @@
  */
 extern const CFStringRef kCNNetworkInfoKeySSIDData
     API_AVAILABLE(ios(4.1))
-    API_PROHIBITED(macos, tvos, watchos);
+    API_UNAVAILABLE(macos, tvos, watchos);
 
 /*!
  @constant kCNNetworkInfoKeySSID
@@ -133,7 +133,7 @@
  */
 extern const CFStringRef kCNNetworkInfoKeySSID
     API_AVAILABLE(ios(4.1))
-    API_PROHIBITED(macos, tvos, watchos);
+    API_UNAVAILABLE(macos, tvos, watchos);
 
 /*!
  @constant kCNNetworkInfoKeyBSSID
@@ -141,7 +141,7 @@
  */
 extern const CFStringRef kCNNetworkInfoKeyBSSID
     API_AVAILABLE(ios(4.1))
-    API_PROHIBITED(macos, tvos, watchos);
+    API_UNAVAILABLE(macos, tvos, watchos);
 
 /*!
  @function CNCopyCurrentNetworkInfo
@@ -165,7 +165,7 @@
 CFDictionaryRef __nullable
 CNCopyCurrentNetworkInfo	(CFStringRef	interfaceName)
     API_AVAILABLE(ios(4.1))
-    API_PROHIBITED(macos, tvos, watchos);
+    API_UNAVAILABLE(macos, tvos, watchos);
 
 __END_DECLS
 
diff -ruN /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/SystemConfiguration.framework/Headers/DHCPClientPreferences.h /Applications/Xcode10-beta4.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/SystemConfiguration.framework/Headers/DHCPClientPreferences.h
--- /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/SystemConfiguration.framework/Headers/DHCPClientPreferences.h	2018-06-29 18:41:26.000000000 +0200
+++ /Applications/Xcode10-beta4.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/SystemConfiguration.framework/Headers/DHCPClientPreferences.h	2018-07-12 06:46:50.000000000 +0200
@@ -22,9 +22,6 @@
  */
 
 #ifndef _DHCPCLIENTPREFERENCES_H
-#if	__has_include(<SystemConfiguration/_DHCPClientPreferences.h>)
-#include <SystemConfiguration/_DHCPClientPreferences.h>
-#else	// __has_include(<SystemConfiguration/_DHCPClientPreferences.h>)
 #define _DHCPCLIENTPREFERENCES_H
 
 #include <os/availability.h>
@@ -59,7 +56,7 @@
 Boolean
 DHCPClientPreferencesSetApplicationOptions	(CFStringRef			applicationID,
 						 const UInt8	* __nullable	options,
-						 CFIndex			count)		API_AVAILABLE(macos(10.1)) API_PROHIBITED(ios, tvos, watchos);
+						 CFIndex			count)		API_AVAILABLE(macos(10.1)) API_UNAVAILABLE(ios, tvos, watchos);
 
 /*!
 	@function DHCPClientPreferencesCopyApplicationOptions
@@ -76,12 +73,11 @@
 
 UInt8 * __nullable
 DHCPClientPreferencesCopyApplicationOptions	(CFStringRef	applicationID,
-						 CFIndex	*count)		API_AVAILABLE(macos(10.1)) API_PROHIBITED(ios, tvos, watchos);
+						 CFIndex	*count)		API_AVAILABLE(macos(10.1)) API_UNAVAILABLE(ios, tvos, watchos);
 
 __END_DECLS
 
 CF_ASSUME_NONNULL_END
 CF_IMPLICIT_BRIDGING_DISABLED
 
-#endif	// __has_include(<SystemConfiguration/_DHCPClientPreferences.h>)
 #endif	/* _DHCPCLIENTPREFERENCES_H */
diff -ruN /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/SystemConfiguration.framework/Headers/SCDynamicStore.h /Applications/Xcode10-beta4.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/SystemConfiguration.framework/Headers/SCDynamicStore.h
--- /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/SystemConfiguration.framework/Headers/SCDynamicStore.h	2018-06-29 16:31:31.000000000 +0200
+++ /Applications/Xcode10-beta4.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/SystemConfiguration.framework/Headers/SCDynamicStore.h	2018-07-12 06:47:16.000000000 +0200
@@ -22,9 +22,6 @@
  */
 
 #ifndef _SCDYNAMICSTORE_H
-#if	__has_include(<SystemConfiguration/_SCDynamicStore.h>)
-#include <SystemConfiguration/_SCDynamicStore.h>
-#else	// __has_include(<SystemConfiguration/_SCDynamicStore.h>)
 #define _SCDYNAMICSTORE_H
 
 #include <os/availability.h>
@@ -122,7 +119,7 @@
 	@discussion Returns the type identifier of all SCDynamicStore instances.
  */
 CFTypeID
-SCDynamicStoreGetTypeID			(void)				API_AVAILABLE(macos(10.1)) API_PROHIBITED(ios, tvos, watchos);
+SCDynamicStoreGetTypeID			(void)				API_AVAILABLE(macos(10.1)) API_UNAVAILABLE(ios, tvos, watchos);
 
 
 /*!
@@ -150,7 +147,7 @@
 					CFStringRef					name,
 					SCDynamicStoreCallBack		__nullable	callout,
 					SCDynamicStoreContext		* __nullable	context
-					)				API_AVAILABLE(macos(10.1)) API_PROHIBITED(ios, tvos, watchos);
+					)				API_AVAILABLE(macos(10.1)) API_UNAVAILABLE(ios, tvos, watchos);
 
 /*!
 	@function SCDynamicStoreCreateWithOptions
@@ -196,9 +193,9 @@
 					CFDictionaryRef			__nullable	storeOptions,
 					SCDynamicStoreCallBack		__nullable	callout,
 					SCDynamicStoreContext		* __nullable	context
-					)				API_AVAILABLE(macos(10.4)) API_PROHIBITED(ios, tvos, watchos);
+					)				API_AVAILABLE(macos(10.4)) API_UNAVAILABLE(ios, tvos, watchos);
 
-extern const CFStringRef	kSCDynamicStoreUseSessionKeys		API_AVAILABLE(macos(10.4)) API_PROHIBITED(ios, tvos, watchos);	/* CFBoolean */
+extern const CFStringRef	kSCDynamicStoreUseSessionKeys		API_AVAILABLE(macos(10.4)) API_UNAVAILABLE(ios, tvos, watchos);	/* CFBoolean */
 
 /*!
 	@function SCDynamicStoreCreateRunLoopSource
@@ -228,7 +225,7 @@
 					CFAllocatorRef			__nullable	allocator,
 					SCDynamicStoreRef				store,
 					CFIndex						order
-					)				API_AVAILABLE(macos(10.1)) API_PROHIBITED(ios, tvos, watchos);
+					)				API_AVAILABLE(macos(10.1)) API_UNAVAILABLE(ios, tvos, watchos);
 
 /*!
 	@function SCDynamicStoreSetDispatchQueue
@@ -244,7 +241,7 @@
 SCDynamicStoreSetDispatchQueue		(
 					SCDynamicStoreRef				store,
 					dispatch_queue_t		__nullable	queue
-					)				API_AVAILABLE(macos(10.6)) API_PROHIBITED(ios, tvos, watchos);
+					)				API_AVAILABLE(macos(10.6)) API_UNAVAILABLE(ios, tvos, watchos);
 
 /*!
 	@function SCDynamicStoreCopyKeyList
@@ -261,7 +258,7 @@
 SCDynamicStoreCopyKeyList		(
 					SCDynamicStoreRef		__nullable	store,
 					CFStringRef					pattern
-					)				API_AVAILABLE(macos(10.1)) API_PROHIBITED(ios, tvos, watchos);
+					)				API_AVAILABLE(macos(10.1)) API_UNAVAILABLE(ios, tvos, watchos);
 
 /*!
 	@function SCDynamicStoreAddValue
@@ -278,7 +275,7 @@
 					SCDynamicStoreRef		__nullable	store,
 					CFStringRef					key,
 					CFPropertyListRef				value
-					)				API_AVAILABLE(macos(10.1)) API_PROHIBITED(ios, tvos, watchos);
+					)				API_AVAILABLE(macos(10.1)) API_UNAVAILABLE(ios, tvos, watchos);
 
 /*!
 	@function SCDynamicStoreAddTemporaryValue
@@ -297,7 +294,7 @@
 					SCDynamicStoreRef		store,
 					CFStringRef			key,
 					CFPropertyListRef		value
-					)				API_AVAILABLE(macos(10.1)) API_PROHIBITED(ios, tvos, watchos);
+					)				API_AVAILABLE(macos(10.1)) API_UNAVAILABLE(ios, tvos, watchos);
 
 /*!
 	@function SCDynamicStoreCopyValue
@@ -312,7 +309,7 @@
 SCDynamicStoreCopyValue			(
 					SCDynamicStoreRef		__nullable	store,
 					CFStringRef					key
-					)				API_AVAILABLE(macos(10.1)) API_PROHIBITED(ios, tvos, watchos);
+					)				API_AVAILABLE(macos(10.1)) API_UNAVAILABLE(ios, tvos, watchos);
 
 /*!
 	@function SCDynamicStoreCopyMultiple
@@ -332,7 +329,7 @@
 					SCDynamicStoreRef		__nullable	store,
 					CFArrayRef			__nullable	keys,
 					CFArrayRef			__nullable	patterns
-					)				API_AVAILABLE(macos(10.1)) API_PROHIBITED(ios, tvos, watchos);
+					)				API_AVAILABLE(macos(10.1)) API_UNAVAILABLE(ios, tvos, watchos);
 
 /*!
 	@function SCDynamicStoreSetValue
@@ -348,7 +345,7 @@
 					SCDynamicStoreRef		__nullable	store,
 					CFStringRef					key,
 					CFPropertyListRef				value
-					)				API_AVAILABLE(macos(10.1)) API_PROHIBITED(ios, tvos, watchos);
+					)				API_AVAILABLE(macos(10.1)) API_UNAVAILABLE(ios, tvos, watchos);
 
 /*!
 	@function SCDynamicStoreSetMultiple
@@ -365,7 +362,7 @@
 					CFDictionaryRef			__nullable	keysToSet,
 					CFArrayRef			__nullable	keysToRemove,
 					CFArrayRef			__nullable	keysToNotify
-					)				API_AVAILABLE(macos(10.1)) API_PROHIBITED(ios, tvos, watchos);
+					)				API_AVAILABLE(macos(10.1)) API_UNAVAILABLE(ios, tvos, watchos);
 
 /*!
 	@function SCDynamicStoreRemoveValue
@@ -380,7 +377,7 @@
 SCDynamicStoreRemoveValue		(
 					SCDynamicStoreRef		__nullable	store,
 					CFStringRef					key
-					)				API_AVAILABLE(macos(10.1)) API_PROHIBITED(ios, tvos, watchos);
+					)				API_AVAILABLE(macos(10.1)) API_UNAVAILABLE(ios, tvos, watchos);
 
 /*!
 	@function SCDynamicStoreNotifyValue
@@ -396,7 +393,7 @@
 SCDynamicStoreNotifyValue		(
 					SCDynamicStoreRef		__nullable	store,
 					CFStringRef					key
-					)				API_AVAILABLE(macos(10.1)) API_PROHIBITED(ios, tvos, watchos);
+					)				API_AVAILABLE(macos(10.1)) API_UNAVAILABLE(ios, tvos, watchos);
 
 /*!
 	@function SCDynamicStoreSetNotificationKeys
@@ -415,7 +412,7 @@
 					SCDynamicStoreRef				store,
 					CFArrayRef			__nullable	keys,
 					CFArrayRef			__nullable	patterns
-					)				API_AVAILABLE(macos(10.1)) API_PROHIBITED(ios, tvos, watchos);
+					)				API_AVAILABLE(macos(10.1)) API_UNAVAILABLE(ios, tvos, watchos);
 
 /*!
 	@function SCDynamicStoreCopyNotifiedKeys
@@ -432,12 +429,11 @@
 CFArrayRef __nullable
 SCDynamicStoreCopyNotifiedKeys		(
 					SCDynamicStoreRef		store
-					)				API_AVAILABLE(macos(10.1)) API_PROHIBITED(ios, tvos, watchos);
+					)				API_AVAILABLE(macos(10.1)) API_UNAVAILABLE(ios, tvos, watchos);
 
 __END_DECLS
 
 CF_ASSUME_NONNULL_END
 CF_IMPLICIT_BRIDGING_DISABLED
 
-#endif	// __has_include(<SystemConfiguration/_SCDynamicStore.h>)
 #endif	/* _SCDYNAMICSTORE_H */
diff -ruN /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/SystemConfiguration.framework/Headers/SCDynamicStoreCopyDHCPInfo.h /Applications/Xcode10-beta4.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/SystemConfiguration.framework/Headers/SCDynamicStoreCopyDHCPInfo.h
--- /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/SystemConfiguration.framework/Headers/SCDynamicStoreCopyDHCPInfo.h	2018-06-29 18:41:26.000000000 +0200
+++ /Applications/Xcode10-beta4.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/SystemConfiguration.framework/Headers/SCDynamicStoreCopyDHCPInfo.h	2018-07-08 22:46:08.000000000 +0200
@@ -22,9 +22,6 @@
  */
 
 #ifndef _SCDYNAMICSTORECOPYDHCPINFO_H
-#if	__has_include(<SystemConfiguration/_SCDynamicStoreCopyDHCPInfo.h>)
-#include <SystemConfiguration/_SCDynamicStoreCopyDHCPInfo.h>
-#else	// __has_include(<SystemConfiguration/_SCDynamicStoreCopyDHCPInfo.h>)
 #define _SCDYNAMICSTORECOPYDHCPINFO_H
 
 #include <os/availability.h>
@@ -63,7 +60,7 @@
  */
 CFDictionaryRef __nullable
 SCDynamicStoreCopyDHCPInfo	(SCDynamicStoreRef	__nullable	store,
-				 CFStringRef		__nullable	serviceID)	API_AVAILABLE(macos(10.1)) API_PROHIBITED(ios, tvos, watchos);
+				 CFStringRef		__nullable	serviceID)	API_AVAILABLE(macos(10.1)) API_UNAVAILABLE(ios, tvos, watchos);
 
 /*!
 	@function DHCPInfoGetOptionData
@@ -80,7 +77,7 @@
  */
 CFDataRef __nullable
 DHCPInfoGetOptionData		(CFDictionaryRef	info,
-				 UInt8			code)		API_AVAILABLE(macos(10.1)) API_PROHIBITED(ios, tvos, watchos);
+				 UInt8			code)		API_AVAILABLE(macos(10.1)) API_UNAVAILABLE(ios, tvos, watchos);
 
 /*!
 	@function DHCPInfoGetLeaseStartTime
@@ -95,7 +92,7 @@
 		The return value must NOT be released.
  */
 CFDateRef __nullable
-DHCPInfoGetLeaseStartTime	(CFDictionaryRef	info)		API_AVAILABLE(macos(10.1)) API_PROHIBITED(ios, tvos, watchos);
+DHCPInfoGetLeaseStartTime	(CFDictionaryRef	info)		API_AVAILABLE(macos(10.1)) API_UNAVAILABLE(ios, tvos, watchos);
 
 
 /*!
@@ -112,12 +109,11 @@
 		The return value must NOT be released.
 */
 CFDateRef __nullable
-DHCPInfoGetLeaseExpirationTime	(CFDictionaryRef	info)		API_AVAILABLE(macos(10.8)) API_PROHIBITED(ios, tvos, watchos);
+DHCPInfoGetLeaseExpirationTime	(CFDictionaryRef	info)		API_AVAILABLE(macos(10.8)) API_UNAVAILABLE(ios, tvos, watchos);
 
 __END_DECLS
 
 CF_ASSUME_NONNULL_END
 CF_IMPLICIT_BRIDGING_DISABLED
 
-#endif	// __has_include(<SystemConfiguration/_SCDynamicStoreCopyDHCPInfo.h>)
 #endif	/* _SCDYNAMICSTORECOPYDHCPINFO_H */
diff -ruN /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/SystemConfiguration.framework/Headers/SCDynamicStoreCopySpecific.h /Applications/Xcode10-beta4.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/SystemConfiguration.framework/Headers/SCDynamicStoreCopySpecific.h
--- /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/SystemConfiguration.framework/Headers/SCDynamicStoreCopySpecific.h	2018-06-29 18:41:52.000000000 +0200
+++ /Applications/Xcode10-beta4.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/SystemConfiguration.framework/Headers/SCDynamicStoreCopySpecific.h	2018-07-12 06:46:50.000000000 +0200
@@ -22,9 +22,6 @@
  */
 
 #ifndef _SCDYNAMICSTORECOPYSPECIFIC_H
-#if	__has_include(<SystemConfiguration/_SCDynamicStoreCopySpecific.h>)
-#include <SystemConfiguration/_SCDynamicStoreCopySpecific.h>
-#else	// __has_include(<SystemConfiguration/_SCDynamicStoreCopySpecific.h>)
 #define _SCDYNAMICSTORECOPYSPECIFIC_H
 
 #include <os/availability.h>
@@ -64,7 +61,7 @@
 SCDynamicStoreCopyComputerName		(
 					SCDynamicStoreRef	__nullable	store,
 					CFStringEncoding	* __nullable	nameEncoding
-					)			API_AVAILABLE(macos(10.1)) API_PROHIBITED(ios, tvos, watchos);
+					)			API_AVAILABLE(macos(10.1)) API_UNAVAILABLE(ios, tvos, watchos);
 
 /*!
 	@function SCDynamicStoreCopyConsoleUser
@@ -108,7 +105,7 @@
 CFStringRef __nullable
 SCDynamicStoreCopyLocalHostName		(
 					SCDynamicStoreRef	__nullable	store
-					)			API_AVAILABLE(macos(10.1)) API_PROHIBITED(ios, tvos, watchos);
+					)			API_AVAILABLE(macos(10.1)) API_UNAVAILABLE(ios, tvos, watchos);
 
 /*!
 	@function SCDynamicStoreCopyLocation
@@ -209,12 +206,11 @@
 CFDictionaryRef __nullable
 SCDynamicStoreCopyProxies		(
 					SCDynamicStoreRef	__nullable	store
-					)			API_AVAILABLE(macos(10.1)) API_PROHIBITED(ios, tvos, watchos);
+					)			API_AVAILABLE(macos(10.1)) API_UNAVAILABLE(ios, tvos, watchos);
 
 __END_DECLS
 
 CF_ASSUME_NONNULL_END
 CF_IMPLICIT_BRIDGING_DISABLED
 
-#endif	// __has_include(<SystemConfiguration/_SCDynamicStoreCopySpecific.h>)
 #endif	/* _SCDYNAMICSTORECOPYSPECIFIC_H */
diff -ruN /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/SystemConfiguration.framework/Headers/SCDynamicStoreKey.h /Applications/Xcode10-beta4.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/SystemConfiguration.framework/Headers/SCDynamicStoreKey.h
--- /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/SystemConfiguration.framework/Headers/SCDynamicStoreKey.h	2018-06-29 16:31:31.000000000 +0200
+++ /Applications/Xcode10-beta4.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/SystemConfiguration.framework/Headers/SCDynamicStoreKey.h	2018-07-12 06:46:50.000000000 +0200
@@ -22,9 +22,6 @@
  */
 
 #ifndef _SCDYNAMICSTOREKEY_H
-#if	__has_include(<SystemConfiguration/_SCDynamicStoreKey.h>)
-#include <SystemConfiguration/_SCDynamicStoreKey.h>
-#else	// __has_include(<SystemConfiguration/_SCDynamicStoreKey.h>)
 #define _SCDYNAMICSTOREKEY_H
 
 #include <os/availability.h>
@@ -67,7 +64,7 @@
 						CFAllocatorRef	__nullable	allocator,
 						CFStringRef			fmt,
 						...
-						)		API_AVAILABLE(macos(10.1)) API_PROHIBITED(ios, tvos, watchos);
+						)		API_AVAILABLE(macos(10.1)) API_UNAVAILABLE(ios, tvos, watchos);
 
 /*!
 	@function SCDynamicStoreKeyCreateNetworkGlobalEntity
@@ -92,7 +89,7 @@
 						CFAllocatorRef	__nullable	allocator,
 						CFStringRef			domain,
 						CFStringRef			entity
-						)		API_AVAILABLE(macos(10.1)) API_PROHIBITED(ios, tvos, watchos);
+						)		API_AVAILABLE(macos(10.1)) API_UNAVAILABLE(ios, tvos, watchos);
 
 /*!
 	@function SCDynamicStoreKeyCreateNetworkInterface
@@ -114,7 +111,7 @@
 SCDynamicStoreKeyCreateNetworkInterface		(
 						CFAllocatorRef	__nullable	allocator,
 						CFStringRef			domain
-						)		API_AVAILABLE(macos(10.1)) API_PROHIBITED(ios, tvos, watchos);
+						)		API_AVAILABLE(macos(10.1)) API_UNAVAILABLE(ios, tvos, watchos);
 
 /*!
 	@function SCDynamicStoreKeyCreateNetworkInterfaceEntity
@@ -142,7 +139,7 @@
 						CFStringRef			domain,
 						CFStringRef			ifname,
 						CFStringRef	__nullable	entity
-						)		API_AVAILABLE(macos(10.1)) API_PROHIBITED(ios, tvos, watchos);
+						)		API_AVAILABLE(macos(10.1)) API_UNAVAILABLE(ios, tvos, watchos);
 
 /*!
 	@function SCDynamicStoreKeyCreateNetworkServiceEntity
@@ -171,7 +168,7 @@
 						CFStringRef			domain,
 						CFStringRef			serviceID,
 						CFStringRef	__nullable	entity
-						)		API_AVAILABLE(macos(10.1)) API_PROHIBITED(ios, tvos, watchos);
+						)		API_AVAILABLE(macos(10.1)) API_UNAVAILABLE(ios, tvos, watchos);
 
 /*!
 	@function SCDynamicStoreKeyCreateComputerName
@@ -189,7 +186,7 @@
 CFStringRef
 SCDynamicStoreKeyCreateComputerName		(
 						CFAllocatorRef	__nullable	allocator
-						)		API_AVAILABLE(macos(10.1)) API_PROHIBITED(ios, tvos, watchos);
+						)		API_AVAILABLE(macos(10.1)) API_UNAVAILABLE(ios, tvos, watchos);
 
 /*!
 	@function SCDynamicStoreKeyCreateConsoleUser
@@ -224,7 +221,7 @@
 CFStringRef
 SCDynamicStoreKeyCreateHostNames		(
 						CFAllocatorRef	__nullable	allocator
-						)		API_AVAILABLE(macos(10.2)) API_PROHIBITED(ios, tvos, watchos);
+						)		API_AVAILABLE(macos(10.2)) API_UNAVAILABLE(ios, tvos, watchos);
 
 /*!
 	@function SCDynamicStoreKeyCreateLocation
@@ -242,7 +239,7 @@
 CFStringRef
 SCDynamicStoreKeyCreateLocation			(
 						CFAllocatorRef	__nullable	allocator
-						)		API_AVAILABLE(macos(10.2)) API_PROHIBITED(ios, tvos, watchos);
+						)		API_AVAILABLE(macos(10.2)) API_UNAVAILABLE(ios, tvos, watchos);
 
 /*!
 	@function SCDynamicStoreKeyCreateProxies
@@ -260,12 +257,11 @@
 CFStringRef
 SCDynamicStoreKeyCreateProxies			(
 						CFAllocatorRef	__nullable	allocator
-						)		API_AVAILABLE(macos(10.1)) API_PROHIBITED(ios, tvos, watchos);
+						)		API_AVAILABLE(macos(10.1)) API_UNAVAILABLE(ios, tvos, watchos);
 
 __END_DECLS
 
 CF_ASSUME_NONNULL_END
 CF_IMPLICIT_BRIDGING_DISABLED
 
-#endif	// __has_include(<SystemConfiguration/_SCDynamicStoreKey.h>)
 #endif	/* _SCDYNAMICSTOREKEY_H */
diff -ruN /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/SystemConfiguration.framework/Headers/SCNetworkConfiguration.h /Applications/Xcode10-beta4.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/SystemConfiguration.framework/Headers/SCNetworkConfiguration.h
--- /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/SystemConfiguration.framework/Headers/SCNetworkConfiguration.h	2018-06-29 18:41:52.000000000 +0200
+++ /Applications/Xcode10-beta4.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/SystemConfiguration.framework/Headers/SCNetworkConfiguration.h	2018-07-08 22:46:08.000000000 +0200
@@ -22,9 +22,6 @@
  */
 
 #ifndef _SCNETWORKCONFIGURATION_H
-#if	__has_include(<SystemConfiguration/_SCNetworkConfiguration.h>)
-#include <SystemConfiguration/_SCNetworkConfiguration.h>
-#else	// __has_include(<SystemConfiguration/_SCNetworkConfiguration.h>)
 #define _SCNETWORKCONFIGURATION_H
 
 #include <os/availability.h>
@@ -68,84 +65,101 @@
 /*!
 	@const kSCNetworkInterfaceType6to4
  */
-extern const CFStringRef kSCNetworkInterfaceType6to4						API_AVAILABLE(macos(10.4)) API_PROHIBITED(ios, tvos, watchos);
+extern const CFStringRef kSCNetworkInterfaceType6to4						API_AVAILABLE(macos(10.4))
+												API_UNAVAILABLE(ios, tvos, watchos);
 
 /*!
 	@const kSCNetworkInterfaceTypeBluetooth
  */
-extern const CFStringRef kSCNetworkInterfaceTypeBluetooth					API_AVAILABLE(macos(10.4)) API_PROHIBITED(ios, tvos, watchos);
+extern const CFStringRef kSCNetworkInterfaceTypeBluetooth					API_AVAILABLE(macos(10.4))
+												API_UNAVAILABLE(ios, tvos, watchos);
 
 /*!
 	@const kSCNetworkInterfaceTypeBond
  */
-extern const CFStringRef kSCNetworkInterfaceTypeBond						API_AVAILABLE(macos(10.4)) API_PROHIBITED(ios, tvos, watchos);
+extern const CFStringRef kSCNetworkInterfaceTypeBond						API_AVAILABLE(macos(10.4))
+												API_UNAVAILABLE(ios, tvos, watchos);
 
 /*!
 	@const kSCNetworkInterfaceTypeEthernet
  */
-extern const CFStringRef kSCNetworkInterfaceTypeEthernet					API_AVAILABLE(macos(10.4)) API_PROHIBITED(ios, tvos, watchos);
+extern const CFStringRef kSCNetworkInterfaceTypeEthernet					API_AVAILABLE(macos(10.4))
+												API_UNAVAILABLE(ios, tvos, watchos);
 
 /*!
 	@const kSCNetworkInterfaceTypeFireWire
  */
-extern const CFStringRef kSCNetworkInterfaceTypeFireWire					API_AVAILABLE(macos(10.4)) API_PROHIBITED(ios, tvos, watchos);
+extern const CFStringRef kSCNetworkInterfaceTypeFireWire					API_AVAILABLE(macos(10.4))
+												API_UNAVAILABLE(ios, tvos, watchos);
 
 /*!
 	@const kSCNetworkInterfaceTypeIEEE80211
  */
-extern const CFStringRef kSCNetworkInterfaceTypeIEEE80211					API_AVAILABLE(macos(10.4)) API_PROHIBITED(ios, tvos, watchos);	// IEEE 802.11, AirPort
+extern const CFStringRef kSCNetworkInterfaceTypeIEEE80211					API_AVAILABLE(macos(10.4))
+												API_UNAVAILABLE(ios, tvos, watchos);	// IEEE 802.11, AirPort
 
 /*!
 	@const kSCNetworkInterfaceTypeIPSec
  */
-extern const CFStringRef kSCNetworkInterfaceTypeIPSec						API_AVAILABLE(macos(10.5)) API_PROHIBITED(ios, tvos, watchos);
+extern const CFStringRef kSCNetworkInterfaceTypeIPSec						API_AVAILABLE(macos(10.5))
+												API_UNAVAILABLE(ios, tvos, watchos);
 
 /*!
 	@const kSCNetworkInterfaceTypeIrDA
  */
-extern const CFStringRef kSCNetworkInterfaceTypeIrDA						API_AVAILABLE(macos(10.4)) API_PROHIBITED(ios, tvos, watchos);
+extern const CFStringRef kSCNetworkInterfaceTypeIrDA						API_AVAILABLE(macos(10.4))
+												API_UNAVAILABLE(ios, tvos, watchos);
 
 /*!
 	@const kSCNetworkInterfaceTypeL2TP
  */
-extern const CFStringRef kSCNetworkInterfaceTypeL2TP						API_AVAILABLE(macos(10.4)) API_PROHIBITED(ios, tvos, watchos);
+extern const CFStringRef kSCNetworkInterfaceTypeL2TP						API_AVAILABLE(macos(10.4))
+												API_UNAVAILABLE(ios, tvos, watchos);
 
 /*!
 	@const kSCNetworkInterfaceTypeModem
  */
-extern const CFStringRef kSCNetworkInterfaceTypeModem						API_AVAILABLE(macos(10.4)) API_PROHIBITED(ios, tvos, watchos);
+extern const CFStringRef kSCNetworkInterfaceTypeModem						API_AVAILABLE(macos(10.4))
+												API_UNAVAILABLE(ios, tvos, watchos);
 
 /*!
 	@const kSCNetworkInterfaceTypePPP
  */
-extern const CFStringRef kSCNetworkInterfaceTypePPP						API_AVAILABLE(macos(10.4)) API_PROHIBITED(ios, tvos, watchos);
+extern const CFStringRef kSCNetworkInterfaceTypePPP						API_AVAILABLE(macos(10.4))
+												API_UNAVAILABLE(ios, tvos, watchos);
 
 /*!
 	@const kSCNetworkInterfaceTypePPTP
  */
-extern const CFStringRef kSCNetworkInterfaceTypePPTP						API_DEPRECATED("No longer supported", macos(10.4,10.12)) API_PROHIBITED(ios, tvos, watchos);
+extern const CFStringRef kSCNetworkInterfaceTypePPTP						API_DEPRECATED("No longer supported", macos(10.4,10.12))
+												API_UNAVAILABLE(ios, tvos, watchos);
+
 
 /*!
 	@const kSCNetworkInterfaceTypeSerial
  */
-extern const CFStringRef kSCNetworkInterfaceTypeSerial						API_AVAILABLE(macos(10.4)) API_PROHIBITED(ios, tvos, watchos);
+extern const CFStringRef kSCNetworkInterfaceTypeSerial						API_AVAILABLE(macos(10.4))
+												API_UNAVAILABLE(ios, tvos, watchos);
 
 /*!
 	@const kSCNetworkInterfaceTypeVLAN
  */
-extern const CFStringRef kSCNetworkInterfaceTypeVLAN						API_AVAILABLE(macos(10.4)) API_PROHIBITED(ios, tvos, watchos);
+extern const CFStringRef kSCNetworkInterfaceTypeVLAN						API_AVAILABLE(macos(10.4))
+												API_UNAVAILABLE(ios, tvos, watchos);
 
 /*!
 	@const kSCNetworkInterfaceTypeWWAN
  */
-extern const CFStringRef kSCNetworkInterfaceTypeWWAN						API_AVAILABLE(macos(10.5)) API_PROHIBITED(ios, tvos, watchos);
+extern const CFStringRef kSCNetworkInterfaceTypeWWAN						API_AVAILABLE(macos(10.5))
+												API_UNAVAILABLE(ios, tvos, watchos);
 
 /* special network interfaces (and types) */
 
 /*!
 	@const kSCNetworkInterfaceTypeIPv4
  */
-extern const CFStringRef kSCNetworkInterfaceTypeIPv4						API_AVAILABLE(macos(10.4)) API_PROHIBITED(ios, tvos, watchos);
+extern const CFStringRef kSCNetworkInterfaceTypeIPv4						API_AVAILABLE(macos(10.4))
+												API_UNAVAILABLE(ios, tvos, watchos);
 
 /*!
 	@const kSCNetworkInterfaceIPv4
@@ -153,7 +167,8 @@
 		interfaces (e.g. 6to4, IPSec, PPTP, L2TP) over an existing
 		IPv4 network.
  */
-extern const SCNetworkInterfaceRef kSCNetworkInterfaceIPv4					API_AVAILABLE(macos(10.4)) API_PROHIBITED(ios, tvos, watchos);
+extern const SCNetworkInterfaceRef kSCNetworkInterfaceIPv4					API_AVAILABLE(macos(10.4))
+												API_UNAVAILABLE(ios, tvos, watchos);
 
 /*!
 	@group Interface configuration (Bond)
@@ -240,22 +255,26 @@
 /*!
 	@const kSCNetworkProtocolTypeDNS
  */
-extern const CFStringRef kSCNetworkProtocolTypeDNS						API_AVAILABLE(macos(10.4)) API_PROHIBITED(ios, tvos, watchos);
+extern const CFStringRef kSCNetworkProtocolTypeDNS						API_AVAILABLE(macos(10.4))
+												API_UNAVAILABLE(ios, tvos, watchos);
 
 /*!
 	@const kSCNetworkProtocolTypeIPv4
  */
-extern const CFStringRef kSCNetworkProtocolTypeIPv4						API_AVAILABLE(macos(10.4)) API_PROHIBITED(ios, tvos, watchos);
+extern const CFStringRef kSCNetworkProtocolTypeIPv4						API_AVAILABLE(macos(10.4))
+												API_UNAVAILABLE(ios, tvos, watchos);
 
 /*!
 	@const kSCNetworkProtocolTypeIPv6
  */
-extern const CFStringRef kSCNetworkProtocolTypeIPv6						API_AVAILABLE(macos(10.4)) API_PROHIBITED(ios, tvos, watchos);
+extern const CFStringRef kSCNetworkProtocolTypeIPv6						API_AVAILABLE(macos(10.4))
+												API_UNAVAILABLE(ios, tvos, watchos);
 
 /*!
 	@const kSCNetworkProtocolTypeProxies
  */
-extern const CFStringRef kSCNetworkProtocolTypeProxies						API_AVAILABLE(macos(10.4)) API_PROHIBITED(ios, tvos, watchos);
+extern const CFStringRef kSCNetworkProtocolTypeProxies						API_AVAILABLE(macos(10.4))
+												API_UNAVAILABLE(ios, tvos, watchos);
 
 /*!
 	@const kSCNetworkProtocolTypeSMB
@@ -311,7 +330,8 @@
 	@discussion Returns the type identifier of all SCNetworkInterface instances.
  */
 CFTypeID
-SCNetworkInterfaceGetTypeID			(void)						API_AVAILABLE(macos(10.4)) API_PROHIBITED(ios, tvos, watchos);
+SCNetworkInterfaceGetTypeID			(void)						API_AVAILABLE(macos(10.4))
+												API_UNAVAILABLE(ios, tvos, watchos);
 
 /*!
 	@function SCNetworkInterfaceCopyAll
@@ -320,7 +340,8 @@
 		You must release the returned value.
  */
 CFArrayRef /* of SCNetworkInterfaceRef's */
-SCNetworkInterfaceCopyAll			(void)						API_AVAILABLE(macos(10.4)) API_PROHIBITED(ios, tvos, watchos);
+SCNetworkInterfaceCopyAll			(void)						API_AVAILABLE(macos(10.4))
+												API_UNAVAILABLE(ios, tvos, watchos);
 
 /*!
 	@function SCNetworkInterfaceGetSupportedInterfaceTypes
@@ -331,7 +352,8 @@
 		NULL if no interface types are supported.
  */
 CFArrayRef /* of kSCNetworkInterfaceTypeXXX CFStringRef's */ __nullable
-SCNetworkInterfaceGetSupportedInterfaceTypes	(SCNetworkInterfaceRef		interface)	API_AVAILABLE(macos(10.4)) API_PROHIBITED(ios, tvos, watchos);
+SCNetworkInterfaceGetSupportedInterfaceTypes	(SCNetworkInterfaceRef		interface)	API_AVAILABLE(macos(10.4))
+												API_UNAVAILABLE(ios, tvos, watchos);
 
 /*!
 	@function SCNetworkInterfaceGetSupportedProtocolTypes
@@ -342,7 +364,8 @@
 		NULL if no protocol types are supported.
  */
 CFArrayRef /* of kSCNetworkProtocolTypeXXX CFStringRef's */ __nullable
-SCNetworkInterfaceGetSupportedProtocolTypes	(SCNetworkInterfaceRef		interface)	API_AVAILABLE(macos(10.4)) API_PROHIBITED(ios, tvos, watchos);
+SCNetworkInterfaceGetSupportedProtocolTypes	(SCNetworkInterfaceRef		interface)	API_AVAILABLE(macos(10.4))
+												API_UNAVAILABLE(ios, tvos, watchos);
 
 /*!
 	@function SCNetworkInterfaceCreateWithInterface
@@ -357,7 +380,8 @@
  */
 SCNetworkInterfaceRef __nullable
 SCNetworkInterfaceCreateWithInterface		(SCNetworkInterfaceRef		interface,
-						 CFStringRef			interfaceType)	API_AVAILABLE(macos(10.4)) API_PROHIBITED(ios, tvos, watchos);
+						 CFStringRef			interfaceType)	API_AVAILABLE(macos(10.4))
+												API_UNAVAILABLE(ios, tvos, watchos);
 
 /*!
 	@function SCNetworkInterfaceGetBSDName
@@ -368,7 +392,8 @@
 		NULL if no BSD name is available.
  */
 CFStringRef __nullable
-SCNetworkInterfaceGetBSDName			(SCNetworkInterfaceRef		interface)	API_AVAILABLE(macos(10.4)) API_PROHIBITED(ios, tvos, watchos);
+SCNetworkInterfaceGetBSDName			(SCNetworkInterfaceRef		interface)	API_AVAILABLE(macos(10.4))
+												API_UNAVAILABLE(ios, tvos, watchos);
 
 /*!
 	@function SCNetworkInterfaceGetConfiguration
@@ -379,7 +404,8 @@
 		or an error was encountered.
  */
 CFDictionaryRef __nullable
-SCNetworkInterfaceGetConfiguration		(SCNetworkInterfaceRef		interface)	API_AVAILABLE(macos(10.4)) API_PROHIBITED(ios, tvos, watchos);
+SCNetworkInterfaceGetConfiguration		(SCNetworkInterfaceRef		interface)	API_AVAILABLE(macos(10.4))
+												API_UNAVAILABLE(ios, tvos, watchos);
 
 /*!
 	@function SCNetworkInterfaceGetExtendedConfiguration
@@ -392,7 +418,8 @@
  */
 CFDictionaryRef __nullable
 SCNetworkInterfaceGetExtendedConfiguration	(SCNetworkInterfaceRef		interface,
-						 CFStringRef			extendedType)	API_AVAILABLE(macos(10.5)) API_PROHIBITED(ios, tvos, watchos);
+						 CFStringRef			extendedType)	API_AVAILABLE(macos(10.5))
+												API_UNAVAILABLE(ios, tvos, watchos);
 
 /*!
 	@function SCNetworkInterfaceGetHardwareAddressString
@@ -401,7 +428,8 @@
 	@result A string representing the hardware (MAC) address for the interface.
  */
 CFStringRef __nullable
-SCNetworkInterfaceGetHardwareAddressString	(SCNetworkInterfaceRef		interface)	API_AVAILABLE(macos(10.4)) API_PROHIBITED(ios, tvos, watchos);
+SCNetworkInterfaceGetHardwareAddressString	(SCNetworkInterfaceRef		interface)	API_AVAILABLE(macos(10.4))
+												API_UNAVAILABLE(ios, tvos, watchos);
 
 /*!
 	@function SCNetworkInterfaceGetInterface
@@ -411,7 +439,8 @@
 		NULL if this is a leaf interface.
  */
 SCNetworkInterfaceRef __nullable
-SCNetworkInterfaceGetInterface			(SCNetworkInterfaceRef		interface)	API_AVAILABLE(macos(10.4)) API_PROHIBITED(ios, tvos, watchos);
+SCNetworkInterfaceGetInterface			(SCNetworkInterfaceRef		interface)	API_AVAILABLE(macos(10.4))
+												API_UNAVAILABLE(ios, tvos, watchos);
 
 /*!
 	@function SCNetworkInterfaceGetInterfaceType
@@ -420,7 +449,8 @@
 	@result The interface type.
  */
 CFStringRef __nullable
-SCNetworkInterfaceGetInterfaceType		(SCNetworkInterfaceRef		interface)	API_AVAILABLE(macos(10.4)) API_PROHIBITED(ios, tvos, watchos);
+SCNetworkInterfaceGetInterfaceType		(SCNetworkInterfaceRef		interface)	API_AVAILABLE(macos(10.4))
+												API_UNAVAILABLE(ios, tvos, watchos);
 
 /*!
 	@function SCNetworkInterfaceGetLocalizedDisplayName
@@ -431,7 +461,8 @@
 		NULL if no name is available.
  */
 CFStringRef __nullable
-SCNetworkInterfaceGetLocalizedDisplayName	(SCNetworkInterfaceRef		interface)	API_AVAILABLE(macos(10.4)) API_PROHIBITED(ios, tvos, watchos);
+SCNetworkInterfaceGetLocalizedDisplayName	(SCNetworkInterfaceRef		interface)	API_AVAILABLE(macos(10.4))
+												API_UNAVAILABLE(ios, tvos, watchos);
 
 /*!
 	@function SCNetworkInterfaceSetConfiguration
@@ -442,7 +473,8 @@
  */
 Boolean
 SCNetworkInterfaceSetConfiguration		(SCNetworkInterfaceRef		interface,
-						 CFDictionaryRef __nullable	config)		API_AVAILABLE(macos(10.4)) API_PROHIBITED(ios, tvos, watchos);
+						 CFDictionaryRef __nullable	config)		API_AVAILABLE(macos(10.4))
+												API_UNAVAILABLE(ios, tvos, watchos);
 
 /*!
 	@function SCNetworkInterfaceSetExtendedConfiguration
@@ -454,7 +486,8 @@
 Boolean
 SCNetworkInterfaceSetExtendedConfiguration	(SCNetworkInterfaceRef		interface,
 						 CFStringRef			extendedType,
-						 CFDictionaryRef __nullable	config)		API_AVAILABLE(macos(10.5)) API_PROHIBITED(ios, tvos, watchos);
+						 CFDictionaryRef __nullable	config)		API_AVAILABLE(macos(10.5))
+												API_UNAVAILABLE(ios, tvos, watchos);
 
 #pragma mark -
 
@@ -483,7 +516,8 @@
 						 CFDictionaryRef		__nullable	* __nullable	current,
 						 CFDictionaryRef		__nullable	* __nullable	active,
 						 CFArrayRef			__nullable	* __nullable	available,
-						 Boolean					filter)		API_AVAILABLE(macos(10.5)) API_PROHIBITED(ios, tvos, watchos);
+						 Boolean					filter)		API_AVAILABLE(macos(10.5))
+												API_UNAVAILABLE(ios, tvos, watchos);
 
 /*!
 	@function SCNetworkInterfaceCopyMediaSubTypes
@@ -495,7 +529,8 @@
 		100baseTX, etc).  NULL if no subtypes are available.
  */
 CFArrayRef __nullable
-SCNetworkInterfaceCopyMediaSubTypes		(CFArrayRef			available)	API_AVAILABLE(macos(10.5)) API_PROHIBITED(ios, tvos, watchos);
+SCNetworkInterfaceCopyMediaSubTypes		(CFArrayRef			available)	API_AVAILABLE(macos(10.5))
+												API_UNAVAILABLE(ios, tvos, watchos);
 
 /*!
 	@function SCNetworkInterfaceCopyMediaSubTypeOptions
@@ -510,7 +545,8 @@
  */
 CFArrayRef __nullable
 SCNetworkInterfaceCopyMediaSubTypeOptions	(CFArrayRef			available,
-						 CFStringRef			subType)	API_AVAILABLE(macos(10.5)) API_PROHIBITED(ios, tvos, watchos);
+						 CFStringRef			subType)	API_AVAILABLE(macos(10.5))
+												API_UNAVAILABLE(ios, tvos, watchos);
 
 /*!
 	@function SCNetworkInterfaceCopyMTU
@@ -532,7 +568,8 @@
 SCNetworkInterfaceCopyMTU			(SCNetworkInterfaceRef			interface,
 						 int			* __nullable	mtu_cur,
 						 int			* __nullable	mtu_min,
-						 int			* __nullable	mtu_max)	API_AVAILABLE(macos(10.5)) API_PROHIBITED(ios, tvos, watchos);
+						 int			* __nullable	mtu_max)	API_AVAILABLE(macos(10.5))
+												API_UNAVAILABLE(ios, tvos, watchos);
 
 /*!
 	@function SCNetworkInterfaceSetMediaOptions
@@ -546,7 +583,8 @@
 Boolean
 SCNetworkInterfaceSetMediaOptions		(SCNetworkInterfaceRef		interface,
 						 CFStringRef			subtype,
-						 CFArrayRef			options)	API_AVAILABLE(macos(10.5)) API_PROHIBITED(ios, tvos, watchos);
+						 CFArrayRef			options)	API_AVAILABLE(macos(10.5))
+												API_UNAVAILABLE(ios, tvos, watchos);
 
 /*!
 	@function SCNetworkInterfaceSetMTU
@@ -558,7 +596,8 @@
  */
 Boolean
 SCNetworkInterfaceSetMTU			(SCNetworkInterfaceRef		interface,
-						 int				mtu)		API_AVAILABLE(macos(10.5)) API_PROHIBITED(ios, tvos, watchos);
+						 int				mtu)		API_AVAILABLE(macos(10.5))
+												API_UNAVAILABLE(ios, tvos, watchos);
 
 /*!
 	@function SCNetworkInterfaceForceConfigurationRefresh
@@ -581,7 +620,8 @@
 	@result Returns TRUE if the notification was sent; FALSE otherwise.
  */
 Boolean
-SCNetworkInterfaceForceConfigurationRefresh	(SCNetworkInterfaceRef		interface)	API_AVAILABLE(macos(10.5)) API_PROHIBITED(ios, tvos, watchos);
+SCNetworkInterfaceForceConfigurationRefresh	(SCNetworkInterfaceRef		interface)	API_AVAILABLE(macos(10.5))
+												API_UNAVAILABLE(ios, tvos, watchos);
 
 /*!
 	@group Interface configuration (Bond)
@@ -743,7 +783,8 @@
 		You must release the returned value.
  */
 CFArrayRef /* of SCVLANInterfaceRef's */
-SCVLANInterfaceCopyAll				(SCPreferencesRef		prefs)		API_AVAILABLE(macos(10.5)) API_PROHIBITED(ios, tvos, watchos);
+SCVLANInterfaceCopyAll				(SCPreferencesRef		prefs)		API_AVAILABLE(macos(10.5))
+												API_UNAVAILABLE(ios, tvos, watchos);
 
 /*!
 	@function SCVLANInterfaceCopyAvailablePhysicalInterfaces
@@ -753,7 +794,8 @@
 		You must release the returned value.
  */
 CFArrayRef /* of SCNetworkInterfaceRef's */
-SCVLANInterfaceCopyAvailablePhysicalInterfaces	(void)						API_AVAILABLE(macos(10.5)) API_PROHIBITED(ios, tvos, watchos);
+SCVLANInterfaceCopyAvailablePhysicalInterfaces	(void)						API_AVAILABLE(macos(10.5))
+												API_UNAVAILABLE(ios, tvos, watchos);
 
 /*!
 	@function SCVLANInterfaceCreate
@@ -769,7 +811,8 @@
 SCVLANInterfaceRef __nullable
 SCVLANInterfaceCreate				(SCPreferencesRef		prefs,
 						 SCNetworkInterfaceRef		physical,
-						 CFNumberRef			tag)		API_AVAILABLE(macos(10.5)) API_PROHIBITED(ios, tvos, watchos);
+						 CFNumberRef			tag)		API_AVAILABLE(macos(10.5))
+												API_UNAVAILABLE(ios, tvos, watchos);
 
 /*!
 	@function SCVLANInterfaceRemove
@@ -778,7 +821,8 @@
 	@result TRUE if the interface was removed; FALSE if an error was encountered.
  */
 Boolean
-SCVLANInterfaceRemove				(SCVLANInterfaceRef		vlan)		API_AVAILABLE(macos(10.5)) API_PROHIBITED(ios, tvos, watchos);
+SCVLANInterfaceRemove				(SCVLANInterfaceRef		vlan)		API_AVAILABLE(macos(10.5))
+												API_UNAVAILABLE(ios, tvos, watchos);
 
 /*!
 	@function SCVLANInterfaceGetPhysicalInterface
@@ -787,7 +831,8 @@
 	@result The list of interfaces.
  */
 SCNetworkInterfaceRef __nullable
-SCVLANInterfaceGetPhysicalInterface		(SCVLANInterfaceRef		vlan)		API_AVAILABLE(macos(10.5)) API_PROHIBITED(ios, tvos, watchos);
+SCVLANInterfaceGetPhysicalInterface		(SCVLANInterfaceRef		vlan)		API_AVAILABLE(macos(10.5))
+												API_UNAVAILABLE(ios, tvos, watchos);
 
 /*!
 	@function SCVLANInterfaceGetTag
@@ -796,7 +841,8 @@
 	@result The tag.
  */
 CFNumberRef __nullable
-SCVLANInterfaceGetTag				(SCVLANInterfaceRef		vlan)		API_AVAILABLE(macos(10.5)) API_PROHIBITED(ios, tvos, watchos);
+SCVLANInterfaceGetTag				(SCVLANInterfaceRef		vlan)		API_AVAILABLE(macos(10.5))
+												API_UNAVAILABLE(ios, tvos, watchos);
 
 /*!
 	@function SCVLANInterfaceGetOptions
@@ -806,7 +852,8 @@
 		NULL if no changes to the default configuration have been saved.
  */
 CFDictionaryRef __nullable
-SCVLANInterfaceGetOptions			(SCVLANInterfaceRef		vlan)		API_AVAILABLE(macos(10.5)) API_PROHIBITED(ios, tvos, watchos);
+SCVLANInterfaceGetOptions			(SCVLANInterfaceRef		vlan)		API_AVAILABLE(macos(10.5))
+												API_UNAVAILABLE(ios, tvos, watchos);
 
 /*!
 	@function SCVLANInterfaceSetPhysicalInterfaceAndTag
@@ -821,7 +868,8 @@
 Boolean
 SCVLANInterfaceSetPhysicalInterfaceAndTag	(SCVLANInterfaceRef		vlan,
 						 SCNetworkInterfaceRef		physical,
-						 CFNumberRef			tag)		API_AVAILABLE(macos(10.5)) API_PROHIBITED(ios, tvos, watchos);
+						 CFNumberRef			tag)		API_AVAILABLE(macos(10.5))
+												API_UNAVAILABLE(ios, tvos, watchos);
 
 /*!
 	@function SCVLANInterfaceSetLocalizedDisplayName
@@ -832,7 +880,8 @@
  */
 Boolean
 SCVLANInterfaceSetLocalizedDisplayName		(SCVLANInterfaceRef		vlan,
-						 CFStringRef			newName)	API_AVAILABLE(macos(10.5)) API_PROHIBITED(ios, tvos, watchos);
+						 CFStringRef			newName)	API_AVAILABLE(macos(10.5))
+												API_UNAVAILABLE(ios, tvos, watchos);
 
 /*!
 	@function SCVLANInterfaceSetOptions
@@ -843,7 +892,8 @@
  */
 Boolean
 SCVLANInterfaceSetOptions			(SCVLANInterfaceRef		vlan,
-						 CFDictionaryRef		newOptions)	API_AVAILABLE(macos(10.5)) API_PROHIBITED(ios, tvos, watchos);
+						 CFDictionaryRef		newOptions)	API_AVAILABLE(macos(10.5))
+												API_UNAVAILABLE(ios, tvos, watchos);
 
 
 /* --------------------------------------------------------------------------------
@@ -862,7 +912,8 @@
 	@discussion Returns the type identifier of all SCNetworkProtocol instances.
  */
 CFTypeID
-SCNetworkProtocolGetTypeID			(void)						API_AVAILABLE(macos(10.4)) API_PROHIBITED(ios, tvos, watchos);
+SCNetworkProtocolGetTypeID			(void)						API_AVAILABLE(macos(10.4))
+												API_UNAVAILABLE(ios, tvos, watchos);
 
 /*!
 	@function SCNetworkProtocolGetConfiguration
@@ -873,7 +924,8 @@
 		or an error was encountered.
  */
 CFDictionaryRef __nullable
-SCNetworkProtocolGetConfiguration		(SCNetworkProtocolRef		protocol)	API_AVAILABLE(macos(10.4)) API_PROHIBITED(ios, tvos, watchos);
+SCNetworkProtocolGetConfiguration		(SCNetworkProtocolRef		protocol)	API_AVAILABLE(macos(10.4))
+												API_UNAVAILABLE(ios, tvos, watchos);
 
 /*!
 	@function SCNetworkProtocolGetEnabled
@@ -882,7 +934,8 @@
 	@result TRUE if the protocol is enabled.
  */
 Boolean
-SCNetworkProtocolGetEnabled			(SCNetworkProtocolRef		protocol)	API_AVAILABLE(macos(10.4)) API_PROHIBITED(ios, tvos, watchos);
+SCNetworkProtocolGetEnabled			(SCNetworkProtocolRef		protocol)	API_AVAILABLE(macos(10.4))
+												API_UNAVAILABLE(ios, tvos, watchos);
 
 /*!
 	@function SCNetworkProtocolGetProtocolType
@@ -891,7 +944,8 @@
 	@result The protocol type.
  */
 CFStringRef __nullable
-SCNetworkProtocolGetProtocolType		(SCNetworkProtocolRef		protocol)	API_AVAILABLE(macos(10.4)) API_PROHIBITED(ios, tvos, watchos);
+SCNetworkProtocolGetProtocolType		(SCNetworkProtocolRef		protocol)	API_AVAILABLE(macos(10.4))
+												API_UNAVAILABLE(ios, tvos, watchos);
 
 /*!
 	@function SCNetworkProtocolSetConfiguration
@@ -902,7 +956,8 @@
  */
 Boolean
 SCNetworkProtocolSetConfiguration		(SCNetworkProtocolRef		protocol,
-						 CFDictionaryRef __nullable	config)		API_AVAILABLE(macos(10.4)) API_PROHIBITED(ios, tvos, watchos);
+						 CFDictionaryRef __nullable	config)		API_AVAILABLE(macos(10.4))
+												API_UNAVAILABLE(ios, tvos, watchos);
 
 /*!
 	@function SCNetworkProtocolSetEnabled
@@ -913,7 +968,8 @@
  */
 Boolean
 SCNetworkProtocolSetEnabled			(SCNetworkProtocolRef		protocol,
-						 Boolean			enabled)	API_AVAILABLE(macos(10.4)) API_PROHIBITED(ios, tvos, watchos);
+						 Boolean			enabled)	API_AVAILABLE(macos(10.4))
+												API_UNAVAILABLE(ios, tvos, watchos);
 
 /* --------------------------------------------------------------------------------
  * SERVICES
@@ -931,7 +987,8 @@
 	@discussion Returns the type identifier of all SCNetworkService instances.
  */
 CFTypeID
-SCNetworkServiceGetTypeID			(void)						API_AVAILABLE(macos(10.4)) API_PROHIBITED(ios, tvos, watchos);
+SCNetworkServiceGetTypeID			(void)						API_AVAILABLE(macos(10.4))
+												API_UNAVAILABLE(ios, tvos, watchos);
 
 /*!
 	@function SCNetworkServiceAddProtocolType
@@ -946,7 +1003,8 @@
  */
 Boolean
 SCNetworkServiceAddProtocolType			(SCNetworkServiceRef		service,
-						 CFStringRef			protocolType)	API_AVAILABLE(macos(10.4)) API_PROHIBITED(ios, tvos, watchos);
+						 CFStringRef			protocolType)	API_AVAILABLE(macos(10.4))
+												API_UNAVAILABLE(ios, tvos, watchos);
 
 /*!
 	@function SCNetworkServiceCopyAll
@@ -956,7 +1014,8 @@
 		You must release the returned value.
  */
 CFArrayRef /* of SCNetworkServiceRef's */ __nullable
-SCNetworkServiceCopyAll				(SCPreferencesRef		prefs)		API_AVAILABLE(macos(10.4)) API_PROHIBITED(ios, tvos, watchos);
+SCNetworkServiceCopyAll				(SCPreferencesRef		prefs)		API_AVAILABLE(macos(10.4))
+												API_UNAVAILABLE(ios, tvos, watchos);
 
 /*!
 	@function SCNetworkServiceCopyProtocols
@@ -966,7 +1025,8 @@
 		You must release the returned value.
  */
 CFArrayRef /* of SCNetworkProtocolRef's */ __nullable
-SCNetworkServiceCopyProtocols			(SCNetworkServiceRef		service)	API_AVAILABLE(macos(10.4)) API_PROHIBITED(ios, tvos, watchos);
+SCNetworkServiceCopyProtocols			(SCNetworkServiceRef		service)	API_AVAILABLE(macos(10.4))
+												API_UNAVAILABLE(ios, tvos, watchos);
 
 /*!
 	@function SCNetworkServiceCreate
@@ -978,7 +1038,8 @@
  */
 SCNetworkServiceRef __nullable
 SCNetworkServiceCreate				(SCPreferencesRef		prefs,
-						 SCNetworkInterfaceRef		interface)	API_AVAILABLE(macos(10.4)) API_PROHIBITED(ios, tvos, watchos);
+						 SCNetworkInterfaceRef		interface)	API_AVAILABLE(macos(10.4))
+												API_UNAVAILABLE(ios, tvos, watchos);
 
 /*!
 	@function SCNetworkServiceCopy
@@ -992,7 +1053,8 @@
  */
 SCNetworkServiceRef __nullable
 SCNetworkServiceCopy				(SCPreferencesRef		prefs,
-						 CFStringRef			serviceID)	API_AVAILABLE(macos(10.4)) API_PROHIBITED(ios, tvos, watchos);
+						 CFStringRef			serviceID)	API_AVAILABLE(macos(10.4))
+												API_UNAVAILABLE(ios, tvos, watchos);
 
 /*!
 	@function SCNetworkServiceEstablishDefaultConfiguration
@@ -1004,7 +1066,8 @@
 	@result TRUE if the configuration was updated; FALSE if an error was encountered.
 */
 Boolean
-SCNetworkServiceEstablishDefaultConfiguration	(SCNetworkServiceRef		service)	API_AVAILABLE(macos(10.5)) API_PROHIBITED(ios, tvos, watchos);
+SCNetworkServiceEstablishDefaultConfiguration	(SCNetworkServiceRef		service)	API_AVAILABLE(macos(10.5))
+												API_UNAVAILABLE(ios, tvos, watchos);
 
 /*!
 	@function SCNetworkServiceGetEnabled
@@ -1013,7 +1076,8 @@
 	@result TRUE if the service is enabled.
  */
 Boolean
-SCNetworkServiceGetEnabled			(SCNetworkServiceRef		service)	API_AVAILABLE(macos(10.4)) API_PROHIBITED(ios, tvos, watchos);
+SCNetworkServiceGetEnabled			(SCNetworkServiceRef		service)	API_AVAILABLE(macos(10.4))
+												API_UNAVAILABLE(ios, tvos, watchos);
 
 /*!
 	@function SCNetworkServiceGetInterface
@@ -1023,7 +1087,8 @@
 		NULL if an error was encountered.
  */
 SCNetworkInterfaceRef __nullable
-SCNetworkServiceGetInterface			(SCNetworkServiceRef		service)	API_AVAILABLE(macos(10.4)) API_PROHIBITED(ios, tvos, watchos);
+SCNetworkServiceGetInterface			(SCNetworkServiceRef		service)	API_AVAILABLE(macos(10.4))
+												API_UNAVAILABLE(ios, tvos, watchos);
 
 /*!
 	@function SCNetworkServiceGetName
@@ -1032,7 +1097,8 @@
 	@result The [user specified] name.
  */
 CFStringRef __nullable
-SCNetworkServiceGetName				(SCNetworkServiceRef		service)	API_AVAILABLE(macos(10.4)) API_PROHIBITED(ios, tvos, watchos);
+SCNetworkServiceGetName				(SCNetworkServiceRef		service)	API_AVAILABLE(macos(10.4))
+												API_UNAVAILABLE(ios, tvos, watchos);
 
 /*!
 	@function SCNetworkServiceCopyProtocol
@@ -1045,7 +1111,8 @@
  */
 SCNetworkProtocolRef __nullable
 SCNetworkServiceCopyProtocol			(SCNetworkServiceRef		service,
-						 CFStringRef			protocolType)	API_AVAILABLE(macos(10.4)) API_PROHIBITED(ios, tvos, watchos);
+						 CFStringRef			protocolType)	API_AVAILABLE(macos(10.4))
+												API_UNAVAILABLE(ios, tvos, watchos);
 
 /*!
 	@function SCNetworkServiceGetServiceID
@@ -1054,7 +1121,8 @@
 	@result The service identifier.
  */
 CFStringRef __nullable
-SCNetworkServiceGetServiceID			(SCNetworkServiceRef		service)	API_AVAILABLE(macos(10.4)) API_PROHIBITED(ios, tvos, watchos);
+SCNetworkServiceGetServiceID			(SCNetworkServiceRef		service)	API_AVAILABLE(macos(10.4))
+												API_UNAVAILABLE(ios, tvos, watchos);
 
 /*!
 	@function SCNetworkServiceRemove
@@ -1063,7 +1131,8 @@
 	@result TRUE if the service was removed; FALSE if an error was encountered.
  */
 Boolean
-SCNetworkServiceRemove				(SCNetworkServiceRef		service)	API_AVAILABLE(macos(10.4)) API_PROHIBITED(ios, tvos, watchos);
+SCNetworkServiceRemove				(SCNetworkServiceRef		service)	API_AVAILABLE(macos(10.4))
+												API_UNAVAILABLE(ios, tvos, watchos);
 
 /*!
 	@function SCNetworkServiceRemoveProtocolType
@@ -1075,7 +1144,8 @@
  */
 Boolean
 SCNetworkServiceRemoveProtocolType		(SCNetworkServiceRef		service,
-						 CFStringRef			protocolType)	API_AVAILABLE(macos(10.4)) API_PROHIBITED(ios, tvos, watchos);
+						 CFStringRef			protocolType)	API_AVAILABLE(macos(10.4))
+												API_UNAVAILABLE(ios, tvos, watchos);
 
 /*!
 	@function SCNetworkServiceSetEnabled
@@ -1086,7 +1156,8 @@
  */
 Boolean
 SCNetworkServiceSetEnabled			(SCNetworkServiceRef		service,
-						 Boolean			enabled)	API_AVAILABLE(macos(10.4)) API_PROHIBITED(ios, tvos, watchos);
+						 Boolean			enabled)	API_AVAILABLE(macos(10.4))
+												API_UNAVAILABLE(ios, tvos, watchos);
 
 /*!
 	@function SCNetworkServiceSetName
@@ -1102,7 +1173,8 @@
  */
 Boolean
 SCNetworkServiceSetName				(SCNetworkServiceRef		service,
-						 CFStringRef __nullable		name)		API_AVAILABLE(macos(10.4)) API_PROHIBITED(ios, tvos, watchos);
+						 CFStringRef __nullable		name)		API_AVAILABLE(macos(10.4))
+												API_UNAVAILABLE(ios, tvos, watchos);
 
 
 /* --------------------------------------------------------------------------------
@@ -1121,7 +1193,8 @@
 	@discussion Returns the type identifier of all SCNetworkSet instances.
  */
 CFTypeID
-SCNetworkSetGetTypeID				(void)						API_AVAILABLE(macos(10.4)) API_PROHIBITED(ios, tvos, watchos);
+SCNetworkSetGetTypeID				(void)						API_AVAILABLE(macos(10.4))
+												API_UNAVAILABLE(ios, tvos, watchos);
 
 /*!
 	@function SCNetworkSetAddService
@@ -1138,7 +1211,8 @@
  */
 Boolean
 SCNetworkSetAddService				(SCNetworkSetRef		set,
-						 SCNetworkServiceRef		service)	API_AVAILABLE(macos(10.4)) API_PROHIBITED(ios, tvos, watchos);
+						 SCNetworkServiceRef		service)	API_AVAILABLE(macos(10.4))
+												API_UNAVAILABLE(ios, tvos, watchos);
 
 /*!
 	@function SCNetworkSetContainsInterface
@@ -1150,7 +1224,8 @@
  */
 Boolean
 SCNetworkSetContainsInterface			(SCNetworkSetRef		set,
-						 SCNetworkInterfaceRef		interface)	API_AVAILABLE(macos(10.5)) API_PROHIBITED(ios, tvos, watchos);
+						 SCNetworkInterfaceRef		interface)	API_AVAILABLE(macos(10.5))
+												API_UNAVAILABLE(ios, tvos, watchos);
 
 /*!
 	@function SCNetworkSetCopyAll
@@ -1160,7 +1235,8 @@
 		You must release the returned value.
  */
 CFArrayRef /* of SCNetworkSetRef's */ __nullable
-SCNetworkSetCopyAll				(SCPreferencesRef		prefs)		API_AVAILABLE(macos(10.4)) API_PROHIBITED(ios, tvos, watchos);
+SCNetworkSetCopyAll				(SCPreferencesRef		prefs)		API_AVAILABLE(macos(10.4))
+												API_UNAVAILABLE(ios, tvos, watchos);
 
 /*!
 	@function SCNetworkSetCopyCurrent
@@ -1169,7 +1245,8 @@
 	@result The current set; NULL if no current set has been defined.
  */
 SCNetworkSetRef __nullable
-SCNetworkSetCopyCurrent				(SCPreferencesRef		prefs)		API_AVAILABLE(macos(10.4)) API_PROHIBITED(ios, tvos, watchos);
+SCNetworkSetCopyCurrent				(SCPreferencesRef		prefs)		API_AVAILABLE(macos(10.4))
+												API_UNAVAILABLE(ios, tvos, watchos);
 
 /*!
 	@function SCNetworkSetCopyServices
@@ -1179,7 +1256,8 @@
 		You must release the returned value.
  */
 CFArrayRef /* of SCNetworkServiceRef's */ __nullable
-SCNetworkSetCopyServices			(SCNetworkSetRef		set)		API_AVAILABLE(macos(10.4)) API_PROHIBITED(ios, tvos, watchos);
+SCNetworkSetCopyServices			(SCNetworkSetRef		set)		API_AVAILABLE(macos(10.4))
+												API_UNAVAILABLE(ios, tvos, watchos);
 
 /*!
 	@function SCNetworkSetCreate
@@ -1189,7 +1267,8 @@
 		You must release the returned value.
  */
 SCNetworkSetRef __nullable
-SCNetworkSetCreate				(SCPreferencesRef		prefs)		API_AVAILABLE(macos(10.4)) API_PROHIBITED(ios, tvos, watchos);
+SCNetworkSetCreate				(SCPreferencesRef		prefs)		API_AVAILABLE(macos(10.4))
+												API_UNAVAILABLE(ios, tvos, watchos);
 
 /*!
 	@function SCNetworkSetCopy
@@ -1203,7 +1282,8 @@
  */
 SCNetworkSetRef __nullable
 SCNetworkSetCopy				(SCPreferencesRef		prefs,
-						 CFStringRef			setID)		API_AVAILABLE(macos(10.4)) API_PROHIBITED(ios, tvos, watchos);
+						 CFStringRef			setID)		API_AVAILABLE(macos(10.4))
+												API_UNAVAILABLE(ios, tvos, watchos);
 
 /*!
 	@function SCNetworkSetGetName
@@ -1212,7 +1292,8 @@
 	@result The [user specified] name.
  */
 CFStringRef __nullable
-SCNetworkSetGetName				(SCNetworkSetRef		set)		API_AVAILABLE(macos(10.4)) API_PROHIBITED(ios, tvos, watchos);
+SCNetworkSetGetName				(SCNetworkSetRef		set)		API_AVAILABLE(macos(10.4))
+												API_UNAVAILABLE(ios, tvos, watchos);
 
 /*!
 	@function SCNetworkSetGetSetID
@@ -1221,7 +1302,8 @@
 	@result The set identifier.
  */
 CFStringRef __nullable
-SCNetworkSetGetSetID				(SCNetworkSetRef		set)		API_AVAILABLE(macos(10.4)) API_PROHIBITED(ios, tvos, watchos);
+SCNetworkSetGetSetID				(SCNetworkSetRef		set)		API_AVAILABLE(macos(10.4))
+												API_UNAVAILABLE(ios, tvos, watchos);
 
 /*!
 	@function SCNetworkSetGetServiceOrder
@@ -1234,7 +1316,8 @@
 		was encountered.
  */
 CFArrayRef /* of serviceID CFStringRef's */ __nullable
-SCNetworkSetGetServiceOrder			(SCNetworkSetRef		set)		API_AVAILABLE(macos(10.4)) API_PROHIBITED(ios, tvos, watchos);
+SCNetworkSetGetServiceOrder			(SCNetworkSetRef		set)		API_AVAILABLE(macos(10.4))
+												API_UNAVAILABLE(ios, tvos, watchos);
 
 /*!
 	@function SCNetworkSetRemove
@@ -1243,7 +1326,8 @@
 	@result TRUE if the set was removed; FALSE if an error was encountered.
  */
 Boolean
-SCNetworkSetRemove				(SCNetworkSetRef		set)		API_AVAILABLE(macos(10.4)) API_PROHIBITED(ios, tvos, watchos);
+SCNetworkSetRemove				(SCNetworkSetRef		set)		API_AVAILABLE(macos(10.4))
+												API_UNAVAILABLE(ios, tvos, watchos);
 
 /*!
 	@function SCNetworkSetRemoveService
@@ -1255,7 +1339,8 @@
  */
 Boolean
 SCNetworkSetRemoveService			(SCNetworkSetRef		set,
-						 SCNetworkServiceRef		service)	API_AVAILABLE(macos(10.4)) API_PROHIBITED(ios, tvos, watchos);
+						 SCNetworkServiceRef		service)	API_AVAILABLE(macos(10.4))
+												API_UNAVAILABLE(ios, tvos, watchos);
 
 /*!
 	@function SCNetworkSetSetCurrent
@@ -1265,7 +1350,8 @@
 		FALSE if an error was encountered.
  */
 Boolean
-SCNetworkSetSetCurrent				(SCNetworkSetRef		set)		API_AVAILABLE(macos(10.4)) API_PROHIBITED(ios, tvos, watchos);
+SCNetworkSetSetCurrent				(SCNetworkSetRef		set)		API_AVAILABLE(macos(10.4))
+												API_UNAVAILABLE(ios, tvos, watchos);
 
 /*!
 	@function SCNetworkSetSetName
@@ -1280,7 +1366,8 @@
  */
 Boolean
 SCNetworkSetSetName				(SCNetworkSetRef		set,
-						 CFStringRef __nullable		name)		API_AVAILABLE(macos(10.4)) API_PROHIBITED(ios, tvos, watchos);
+						 CFStringRef __nullable		name)		API_AVAILABLE(macos(10.4))
+												API_UNAVAILABLE(ios, tvos, watchos);
 
 /*!
 	@function SCNetworkSetSetServiceOrder
@@ -1291,7 +1378,8 @@
  */
 Boolean
 SCNetworkSetSetServiceOrder			(SCNetworkSetRef		set,
-						 CFArrayRef			newOrder)	API_AVAILABLE(macos(10.4)) API_PROHIBITED(ios, tvos, watchos);	/* serviceID CFStringRef's */
+						 CFArrayRef			newOrder)	API_AVAILABLE(macos(10.4))
+												API_UNAVAILABLE(ios, tvos, watchos);	/* serviceID CFStringRef's */
 
 
 __END_DECLS
@@ -1299,5 +1387,4 @@
 CF_ASSUME_NONNULL_END
 CF_IMPLICIT_BRIDGING_DISABLED
 
-#endif	// __has_include(<SystemConfiguration/_SCNetworkConfiguration.h>)
 #endif	/* _SCNETWORKCONFIGURATION_H */
diff -ruN /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/SystemConfiguration.framework/Headers/SCNetworkConnection.h /Applications/Xcode10-beta4.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/SystemConfiguration.framework/Headers/SCNetworkConnection.h
--- /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/SystemConfiguration.framework/Headers/SCNetworkConnection.h	2018-06-29 18:41:26.000000000 +0200
+++ /Applications/Xcode10-beta4.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/SystemConfiguration.framework/Headers/SCNetworkConnection.h	2018-07-08 22:46:08.000000000 +0200
@@ -22,9 +22,6 @@
  */
 
 #ifndef _SCNETWORKCONNECTION_H
-#if	__has_include(<SystemConfiguration/_SCNetworkConnection.h>)
-#include <SystemConfiguration/_SCNetworkConnection.h>
-#else	// __has_include(<SystemConfiguration/_SCNetworkConnection.h>)
 #define _SCNETWORKCONNECTION_H
 
 #include <os/availability.h>
@@ -216,6 +213,7 @@
 		"best" SCNetworkConnection.
  */
 #define kSCNetworkConnectionSelectionOptionOnDemandHostName	CFSTR("OnDemandHostName")	// CFString
+												// API_AVAILABLE(macos(4.0))
 												
 
 /*!
@@ -224,6 +222,7 @@
 		already been issued for the specified OnDemand host name.
  */
 #define kSCNetworkConnectionSelectionOptionOnDemandRetry	CFSTR("OnDemandRetry")		// CFBoolean
+												// API_AVAILABLE(macos(4.0))
 												
 
 __BEGIN_DECLS
@@ -234,7 +233,7 @@
 		instances.
  */
 CFTypeID
-SCNetworkConnectionGetTypeID			(void)			API_AVAILABLE(macos(10.3)) API_PROHIBITED(ios, tvos, watchos);
+SCNetworkConnectionGetTypeID			(void)			API_AVAILABLE(macos(10.3)) API_UNAVAILABLE(ios, tvos, watchos);
 
 
 /*!
@@ -257,7 +256,7 @@
 						CFDictionaryRef				  __nullable	selectionOptions,
 						CFStringRef		__nonnull	* __nullable	serviceID,
 						CFDictionaryRef		__nonnull	* __nullable	userOptions
-						)			API_AVAILABLE(macos(10.3)) API_PROHIBITED(ios, tvos, watchos);
+						)			API_AVAILABLE(macos(10.3)) API_UNAVAILABLE(ios, tvos, watchos);
 
 
 /*!
@@ -287,7 +286,7 @@
 						CFStringRef					serviceID,
 						SCNetworkConnectionCallBack	__nullable	callout,
 						SCNetworkConnectionContext	* __nullable	context
-						)			API_AVAILABLE(macos(10.3)) API_PROHIBITED(ios, tvos, watchos);
+						)			API_AVAILABLE(macos(10.3)) API_UNAVAILABLE(ios, tvos, watchos);
 
 
 /*!
@@ -299,7 +298,7 @@
 CFStringRef __nullable
 SCNetworkConnectionCopyServiceID		(
 						SCNetworkConnectionRef		connection
-						)			API_AVAILABLE(macos(10.3)) API_PROHIBITED(ios, tvos, watchos);
+						)			API_AVAILABLE(macos(10.3)) API_UNAVAILABLE(ios, tvos, watchos);
 
 
 /*!
@@ -322,7 +321,7 @@
 SCNetworkConnectionStatus
 SCNetworkConnectionGetStatus			(
 						SCNetworkConnectionRef		connection
-						)			API_AVAILABLE(macos(10.3)) API_PROHIBITED(ios, tvos, watchos);
+						)			API_AVAILABLE(macos(10.3)) API_UNAVAILABLE(ios, tvos, watchos);
 
 
 /*!
@@ -370,7 +369,7 @@
 CFDictionaryRef __nullable
 SCNetworkConnectionCopyExtendedStatus		(
 						SCNetworkConnectionRef		connection
-						)			API_AVAILABLE(macos(10.3)) API_PROHIBITED(ios, tvos, watchos);
+						)			API_AVAILABLE(macos(10.3)) API_UNAVAILABLE(ios, tvos, watchos);
 
 
 /*!
@@ -412,7 +411,7 @@
 CFDictionaryRef __nullable
 SCNetworkConnectionCopyStatistics		(
 						SCNetworkConnectionRef		connection
-						)			API_AVAILABLE(macos(10.3)) API_PROHIBITED(ios, tvos, watchos);
+						)			API_AVAILABLE(macos(10.3)) API_UNAVAILABLE(ios, tvos, watchos);
 
 
 /*!
@@ -464,7 +463,7 @@
 						SCNetworkConnectionRef				connection,
 						CFDictionaryRef			__nullable	userOptions,
 						Boolean						linger
-						)			API_AVAILABLE(macos(10.3)) API_PROHIBITED(ios, tvos, watchos);
+						)			API_AVAILABLE(macos(10.3)) API_UNAVAILABLE(ios, tvos, watchos);
 
 
 /*!
@@ -490,7 +489,7 @@
 SCNetworkConnectionStop				(
 						SCNetworkConnectionRef		connection,
 						Boolean				forceDisconnect
-						)			API_AVAILABLE(macos(10.3)) API_PROHIBITED(ios, tvos, watchos);
+						)			API_AVAILABLE(macos(10.3)) API_UNAVAILABLE(ios, tvos, watchos);
 
 
 /*!
@@ -506,7 +505,7 @@
 CFDictionaryRef __nullable
 SCNetworkConnectionCopyUserOptions		(
 						SCNetworkConnectionRef		connection
-						)			API_AVAILABLE(macos(10.3)) API_PROHIBITED(ios, tvos, watchos);
+						)			API_AVAILABLE(macos(10.3)) API_UNAVAILABLE(ios, tvos, watchos);
 
 
 /*!
@@ -524,7 +523,7 @@
 						SCNetworkConnectionRef		connection,
 						CFRunLoopRef			runLoop,
 						CFStringRef			runLoopMode
-						)			API_AVAILABLE(macos(10.3)) API_PROHIBITED(ios, tvos, watchos);
+						)			API_AVAILABLE(macos(10.3)) API_UNAVAILABLE(ios, tvos, watchos);
 
 
 /*!
@@ -542,7 +541,7 @@
 						SCNetworkConnectionRef		connection,
 						CFRunLoopRef			runLoop,
 						CFStringRef			runLoopMode
-						)			API_AVAILABLE(macos(10.3)) API_PROHIBITED(ios, tvos, watchos);
+						)			API_AVAILABLE(macos(10.3)) API_UNAVAILABLE(ios, tvos, watchos);
 
 
 /*!
@@ -559,12 +558,11 @@
 SCNetworkConnectionSetDispatchQueue		(
 						 SCNetworkConnectionRef				connection,
 						 dispatch_queue_t		__nullable	queue
-						 )			API_AVAILABLE(macos(10.6)) API_PROHIBITED(ios, tvos, watchos);
+						 )			API_AVAILABLE(macos(10.6)) API_UNAVAILABLE(ios, tvos, watchos);
 
 __END_DECLS
 
 CF_ASSUME_NONNULL_END
 CF_IMPLICIT_BRIDGING_DISABLED
 
-#endif	// __has_include(<SystemConfiguration/_SCNetworkConnection.h>)
 #endif	/* _SCNETWORKCONNECTION_H */
diff -ruN /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/SystemConfiguration.framework/Headers/SCPreferences.h /Applications/Xcode10-beta4.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/SystemConfiguration.framework/Headers/SCPreferences.h
--- /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/SystemConfiguration.framework/Headers/SCPreferences.h	2018-06-29 18:41:52.000000000 +0200
+++ /Applications/Xcode10-beta4.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/SystemConfiguration.framework/Headers/SCPreferences.h	2018-07-08 22:46:08.000000000 +0200
@@ -22,9 +22,6 @@
  */
 
 #ifndef _SCPREFERENCES_H
-#if	__has_include(<SystemConfiguration/_SCPreferences.h>)
-#include <SystemConfiguration/_SCPreferences.h>
-#else	// __has_include(<SystemConfiguration/_SCPreferences.h>)
 #define _SCPREFERENCES_H
 
 #include <os/availability.h>
@@ -87,9 +84,11 @@
  */
 typedef CF_OPTIONS(uint32_t, SCPreferencesNotification) {
 	kSCPreferencesNotificationCommit
-		API_AVAILABLE(macos(4.0)) API_PROHIBITED(ios, tvos, watchos)	= 1<<0,
+		API_AVAILABLE(macos(4.0))
+		API_UNAVAILABLE(ios, tvos, watchos)	= 1<<0,
 	kSCPreferencesNotificationApply
-		API_AVAILABLE(macos(4.0)) API_PROHIBITED(ios, tvos, watchos)	= 1<<1
+		API_AVAILABLE(macos(4.0))
+		API_UNAVAILABLE(ios, tvos, watchos)	= 1<<1
 };
 
 /*!
@@ -142,7 +141,7 @@
 	@discussion Returns the type identifier of all SCPreferences instances.
  */
 CFTypeID
-SCPreferencesGetTypeID			(void)			API_AVAILABLE(macos(10.1)) API_PROHIBITED(ios, tvos, watchos);
+SCPreferencesGetTypeID			(void)			API_AVAILABLE(macos(10.1)) API_UNAVAILABLE(ios, tvos, watchos);
 
 /*!
 	@function SCPreferencesCreate
@@ -166,7 +165,7 @@
 					CFAllocatorRef		__nullable	allocator,
 					CFStringRef				name,
 					CFStringRef		__nullable	prefsID
-					)			API_AVAILABLE(macos(10.1)) API_PROHIBITED(ios, tvos, watchos);
+					)			API_AVAILABLE(macos(10.1)) API_UNAVAILABLE(ios, tvos, watchos);
 
 
 /*!
@@ -195,7 +194,7 @@
 					CFStringRef				name,
 					CFStringRef		__nullable	prefsID,
 					AuthorizationRef	__nullable	authorization
-					)			API_AVAILABLE(macos(10.5)) API_PROHIBITED(ios, tvos, watchos);
+					)			API_AVAILABLE(macos(10.5)) API_UNAVAILABLE(ios, tvos, watchos);
 
 /*!
 	@function SCPreferencesLock
@@ -216,7 +215,7 @@
 SCPreferencesLock			(
 					SCPreferencesRef	prefs,
 					Boolean			wait
-					)			API_AVAILABLE(macos(10.1)) API_PROHIBITED(ios, tvos, watchos);
+					)			API_AVAILABLE(macos(10.1)) API_UNAVAILABLE(ios, tvos, watchos);
 
 /*!
 	@function SCPreferencesCommitChanges
@@ -238,7 +237,7 @@
 Boolean
 SCPreferencesCommitChanges		(
 					SCPreferencesRef	prefs
-					)			API_AVAILABLE(macos(10.1)) API_PROHIBITED(ios, tvos, watchos);
+					)			API_AVAILABLE(macos(10.1)) API_UNAVAILABLE(ios, tvos, watchos);
 
 /*!
 	@function SCPreferencesApplyChanges
@@ -251,7 +250,7 @@
 Boolean
 SCPreferencesApplyChanges		(
 					SCPreferencesRef	prefs
-					)			API_AVAILABLE(macos(10.1)) API_PROHIBITED(ios, tvos, watchos);
+					)			API_AVAILABLE(macos(10.1)) API_UNAVAILABLE(ios, tvos, watchos);
 
 /*!
 	@function SCPreferencesUnlock
@@ -267,7 +266,7 @@
 Boolean
 SCPreferencesUnlock			(
 					SCPreferencesRef	prefs
-					)			API_AVAILABLE(macos(10.1)) API_PROHIBITED(ios, tvos, watchos);
+					)			API_AVAILABLE(macos(10.1)) API_UNAVAILABLE(ios, tvos, watchos);
 
 /*!
 	@function SCPreferencesGetSignature
@@ -280,7 +279,7 @@
 CFDataRef __nullable
 SCPreferencesGetSignature		(
 					SCPreferencesRef	prefs
-					)			API_AVAILABLE(macos(10.1)) API_PROHIBITED(ios, tvos, watchos);
+					)			API_AVAILABLE(macos(10.1)) API_UNAVAILABLE(ios, tvos, watchos);
 
 /*!
 	@function SCPreferencesCopyKeyList
@@ -292,7 +291,7 @@
 CFArrayRef __nullable
 SCPreferencesCopyKeyList		(
 					SCPreferencesRef	prefs
-					)			API_AVAILABLE(macos(10.1)) API_PROHIBITED(ios, tvos, watchos);
+					)			API_AVAILABLE(macos(10.1)) API_UNAVAILABLE(ios, tvos, watchos);
 
 /*!
 	@function SCPreferencesGetValue
@@ -312,7 +311,7 @@
 SCPreferencesGetValue			(
 					SCPreferencesRef	prefs,
 					CFStringRef		key
-					)			API_AVAILABLE(macos(10.1)) API_PROHIBITED(ios, tvos, watchos);
+					)			API_AVAILABLE(macos(10.1)) API_UNAVAILABLE(ios, tvos, watchos);
 
 /*!
 	@function SCPreferencesAddValue
@@ -334,7 +333,7 @@
 					SCPreferencesRef	prefs,
 					CFStringRef		key,
 					CFPropertyListRef	value
-					)			API_AVAILABLE(macos(10.1)) API_PROHIBITED(ios, tvos, watchos);
+					)			API_AVAILABLE(macos(10.1)) API_UNAVAILABLE(ios, tvos, watchos);
 
 /*!
 	@function SCPreferencesSetValue
@@ -355,7 +354,7 @@
 					SCPreferencesRef	prefs,
 					CFStringRef		key,
 					CFPropertyListRef	value
-					)			API_AVAILABLE(macos(10.1)) API_PROHIBITED(ios, tvos, watchos);
+					)			API_AVAILABLE(macos(10.1)) API_UNAVAILABLE(ios, tvos, watchos);
 
 /*!
 	@function SCPreferencesRemoveValue
@@ -373,7 +372,7 @@
 SCPreferencesRemoveValue		(
 					SCPreferencesRef	prefs,
 					CFStringRef		key
-					)			API_AVAILABLE(macos(10.1)) API_PROHIBITED(ios, tvos, watchos);
+					)			API_AVAILABLE(macos(10.1)) API_UNAVAILABLE(ios, tvos, watchos);
 
 /*!
 	@function SCPreferencesSetCallback
@@ -393,7 +392,7 @@
 					SCPreferencesRef			prefs,
 					SCPreferencesCallBack	__nullable	callout,
 					SCPreferencesContext	* __nullable	context
-					)			API_AVAILABLE(macos(10.4)) API_PROHIBITED(ios, tvos, watchos);
+					)			API_AVAILABLE(macos(10.4)) API_UNAVAILABLE(ios, tvos, watchos);
 
 /*!
 	@function SCPreferencesScheduleWithRunLoop
@@ -413,7 +412,7 @@
 					SCPreferencesRef	prefs,
 					CFRunLoopRef		runLoop,
 					CFStringRef		runLoopMode
-					)			API_AVAILABLE(macos(10.4)) API_PROHIBITED(ios, tvos, watchos);
+					)			API_AVAILABLE(macos(10.4)) API_UNAVAILABLE(ios, tvos, watchos);
 
 /*!
 	@function SCPreferencesUnscheduleFromRunLoop
@@ -433,7 +432,7 @@
 					SCPreferencesRef	prefs,
 					CFRunLoopRef		runLoop,
 					CFStringRef		runLoopMode
-					)			API_AVAILABLE(macos(10.4)) API_PROHIBITED(ios, tvos, watchos);
+					)			API_AVAILABLE(macos(10.4)) API_UNAVAILABLE(ios, tvos, watchos);
 
 /*!
 	@function SCPreferencesSetDispatchQueue
@@ -448,7 +447,7 @@
 SCPreferencesSetDispatchQueue		(
 					 SCPreferencesRef			prefs,
 					 dispatch_queue_t	__nullable	queue
-					 )			API_AVAILABLE(macos(10.6)) API_PROHIBITED(ios, tvos, watchos);
+					 )			API_AVAILABLE(macos(10.6)) API_UNAVAILABLE(ios, tvos, watchos);
 
 /*!
 	@function SCPreferencesSynchronize
@@ -464,12 +463,11 @@
 void
 SCPreferencesSynchronize		(
 					SCPreferencesRef	prefs
-					)			API_AVAILABLE(macos(10.4)) API_PROHIBITED(ios, tvos, watchos);
+					)			API_AVAILABLE(macos(10.4)) API_UNAVAILABLE(ios, tvos, watchos);
 
 __END_DECLS
 
 CF_ASSUME_NONNULL_END
 CF_IMPLICIT_BRIDGING_DISABLED
 
-#endif	// __has_include(<SystemConfiguration/_SCPreferences.h>)
 #endif	/* _SCPREFERENCES_H */
diff -ruN /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/SystemConfiguration.framework/Headers/SCPreferencesPath.h /Applications/Xcode10-beta4.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/SystemConfiguration.framework/Headers/SCPreferencesPath.h
--- /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/SystemConfiguration.framework/Headers/SCPreferencesPath.h	2018-06-29 16:30:55.000000000 +0200
+++ /Applications/Xcode10-beta4.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/SystemConfiguration.framework/Headers/SCPreferencesPath.h	2018-07-12 06:47:16.000000000 +0200
@@ -22,9 +22,6 @@
  */
 
 #ifndef _SCPREFERENCESPATH_H
-#if	__has_include(<SystemConfiguration/_SCPreferencesPath.h>)
-#include <SystemConfiguration/_SCPreferencesPath.h>
-#else	// __has_include(<SystemConfiguration/_SCPreferencesPath.h>)
 #define _SCPREFERENCESPATH_H
 
 #include <os/availability.h>
@@ -96,7 +93,7 @@
 SCPreferencesPathCreateUniqueChild	(
 					SCPreferencesRef	prefs,
 					CFStringRef		prefix
-					)			API_AVAILABLE(macos(10.1)) API_PROHIBITED(ios, tvos, watchos);
+					)			API_AVAILABLE(macos(10.1)) API_UNAVAILABLE(ios, tvos, watchos);
 
 /*!
 	@function SCPreferencesPathGetValue
@@ -111,7 +108,7 @@
 SCPreferencesPathGetValue		(
 					SCPreferencesRef	prefs,
 					CFStringRef		path
-					)			API_AVAILABLE(macos(10.1)) API_PROHIBITED(ios, tvos, watchos);
+					)			API_AVAILABLE(macos(10.1)) API_UNAVAILABLE(ios, tvos, watchos);
 
 /*!
 	@function SCPreferencesPathGetLink
@@ -126,7 +123,7 @@
 SCPreferencesPathGetLink		(
 					SCPreferencesRef	prefs,
 					CFStringRef		path
-					)			API_AVAILABLE(macos(10.1)) API_PROHIBITED(ios, tvos, watchos);
+					)			API_AVAILABLE(macos(10.1)) API_UNAVAILABLE(ios, tvos, watchos);
 
 /*!
 	@function SCPreferencesPathSetValue
@@ -142,7 +139,7 @@
 					SCPreferencesRef	prefs,
 					CFStringRef		path,
 					CFDictionaryRef		value
-					)			API_AVAILABLE(macos(10.1)) API_PROHIBITED(ios, tvos, watchos);
+					)			API_AVAILABLE(macos(10.1)) API_UNAVAILABLE(ios, tvos, watchos);
 
 /*!
 	@function SCPreferencesPathSetLink
@@ -159,7 +156,7 @@
 					SCPreferencesRef	prefs,
 					CFStringRef		path,
 					CFStringRef		link
-					)			API_AVAILABLE(macos(10.1)) API_PROHIBITED(ios, tvos, watchos);
+					)			API_AVAILABLE(macos(10.1)) API_UNAVAILABLE(ios, tvos, watchos);
 
 /*!
 	@function SCPreferencesPathRemoveValue
@@ -172,12 +169,11 @@
 SCPreferencesPathRemoveValue		(
 					SCPreferencesRef	prefs,
 					CFStringRef		path
-					)			API_AVAILABLE(macos(10.1)) API_PROHIBITED(ios, tvos, watchos);
+					)			API_AVAILABLE(macos(10.1)) API_UNAVAILABLE(ios, tvos, watchos);
 
 __END_DECLS
 
 CF_ASSUME_NONNULL_END
 CF_IMPLICIT_BRIDGING_DISABLED
 
-#endif	// __has_include(<SystemConfiguration/_SCPreferencesPath.h>)
 #endif	/* _SCPREFERENCESPATH_H */
diff -ruN /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/SystemConfiguration.framework/Headers/SCPreferencesSetSpecific.h /Applications/Xcode10-beta4.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/SystemConfiguration.framework/Headers/SCPreferencesSetSpecific.h
--- /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/SystemConfiguration.framework/Headers/SCPreferencesSetSpecific.h	2018-06-29 18:41:26.000000000 +0200
+++ /Applications/Xcode10-beta4.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/SystemConfiguration.framework/Headers/SCPreferencesSetSpecific.h	2018-07-12 06:46:50.000000000 +0200
@@ -22,9 +22,6 @@
  */
 
 #ifndef _SCPREFERENCESSETSPECIFIC_H
-#if	__has_include(<SystemConfiguration/_SCPreferencesSetSpecific.h>)
-#include <SystemConfiguration/_SCPreferencesSetSpecific.h>
-#else	// __has_include(<SystemConfiguration/_SCPreferencesSetSpecific.h>)
 #define _SCPREFERENCESSETSPECIFIC_H
 
 #include <os/availability.h>
@@ -67,7 +64,7 @@
 					SCPreferencesRef	prefs,
 					CFStringRef __nullable	name,
 					CFStringEncoding	nameEncoding
-					)			API_AVAILABLE(macos(10.1)) API_PROHIBITED(ios, tvos, watchos);
+					)			API_AVAILABLE(macos(10.1)) API_UNAVAILABLE(ios, tvos, watchos);
 
 /*!
 	@function SCPreferencesSetLocalHostName
@@ -88,12 +85,11 @@
 SCPreferencesSetLocalHostName		(
 					SCPreferencesRef	prefs,
 					CFStringRef __nullable	name
-					)			API_AVAILABLE(macos(10.2)) API_PROHIBITED(ios, tvos, watchos);
+					)			API_AVAILABLE(macos(10.2)) API_UNAVAILABLE(ios, tvos, watchos);
 
 __END_DECLS
 
 CF_ASSUME_NONNULL_END
 CF_IMPLICIT_BRIDGING_DISABLED
 
-#endif	// __has_include(<SystemConfiguration/_SCPreferencesSetSpecific.h>)
 #endif	/* _SCPREFERENCESSETSPECIFIC_H */
diff -ruN /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/SystemConfiguration.framework/Headers/SCSchemaDefinitions.h /Applications/Xcode10-beta4.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/SystemConfiguration.framework/Headers/SCSchemaDefinitions.h
--- /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/SystemConfiguration.framework/Headers/SCSchemaDefinitions.h	2018-06-29 18:41:53.000000000 +0200
+++ /Applications/Xcode10-beta4.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/SystemConfiguration.framework/Headers/SCSchemaDefinitions.h	2018-07-12 11:48:51.000000000 +0200
@@ -412,9 +412,6 @@
 
 
 #ifndef	_SCSCHEMADEFINITIONS_H
-#if	__has_include(<SystemConfiguration/_SCSchemaDefinitions.h>)
-#include <SystemConfiguration/_SCSchemaDefinitions.h>
-#else	// __has_include(<SystemConfiguration/_SCSchemaDefinitions.h>)
 #define	_SCSCHEMADEFINITIONS_H
 
 #include <os/availability.h>
@@ -432,41 +429,41 @@
   @const kSCResvLink
   @discussion Value is a CFString
  */
-extern const CFStringRef kSCResvLink                                        API_AVAILABLE(macos(10.1)) API_PROHIBITED(ios, tvos, watchos);
+extern const CFStringRef kSCResvLink                                        API_AVAILABLE(macos(10.1)) API_UNAVAILABLE(ios, tvos, watchos);
 #define kSCResvLink kSCResvLink
 
 /*!
   @const kSCResvInactive
  */
-extern const CFStringRef kSCResvInactive                                    API_AVAILABLE(macos(10.1)) API_PROHIBITED(ios, tvos, watchos);
+extern const CFStringRef kSCResvInactive                                    API_AVAILABLE(macos(10.1)) API_UNAVAILABLE(ios, tvos, watchos);
 #define kSCResvInactive kSCResvInactive
 
 /*!
   @const kSCPropInterfaceName
   @discussion Value is a CFString
  */
-extern const CFStringRef kSCPropInterfaceName                               API_AVAILABLE(macos(10.1)) API_PROHIBITED(ios, tvos, watchos);
+extern const CFStringRef kSCPropInterfaceName                               API_AVAILABLE(macos(10.1)) API_UNAVAILABLE(ios, tvos, watchos);
 #define kSCPropInterfaceName kSCPropInterfaceName
 
 /*!
   @const kSCPropMACAddress
   @discussion Value is a CFString
  */
-extern const CFStringRef kSCPropMACAddress                                  API_AVAILABLE(macos(10.1)) API_PROHIBITED(ios, tvos, watchos);
+extern const CFStringRef kSCPropMACAddress                                  API_AVAILABLE(macos(10.1)) API_UNAVAILABLE(ios, tvos, watchos);
 #define kSCPropMACAddress kSCPropMACAddress
 
 /*!
   @const kSCPropUserDefinedName
   @discussion Value is a CFString
  */
-extern const CFStringRef kSCPropUserDefinedName                             API_AVAILABLE(macos(10.1)) API_PROHIBITED(ios, tvos, watchos);
+extern const CFStringRef kSCPropUserDefinedName                             API_AVAILABLE(macos(10.1)) API_UNAVAILABLE(ios, tvos, watchos);
 #define kSCPropUserDefinedName kSCPropUserDefinedName
 
 /*!
   @const kSCPropVersion
   @discussion Value is a CFString
  */
-extern const CFStringRef kSCPropVersion                                     API_AVAILABLE(macos(10.1)) API_PROHIBITED(ios, tvos, watchos);
+extern const CFStringRef kSCPropVersion                                     API_AVAILABLE(macos(10.1)) API_UNAVAILABLE(ios, tvos, watchos);
 #define kSCPropVersion kSCPropVersion
 
 /*!
@@ -477,28 +474,28 @@
   @const kSCPrefCurrentSet
   @discussion Value is a CFString
  */
-extern const CFStringRef kSCPrefCurrentSet                                  API_AVAILABLE(macos(10.1)) API_PROHIBITED(ios, tvos, watchos);
+extern const CFStringRef kSCPrefCurrentSet                                  API_AVAILABLE(macos(10.1)) API_UNAVAILABLE(ios, tvos, watchos);
 #define kSCPrefCurrentSet kSCPrefCurrentSet
 
 /*!
   @const kSCPrefNetworkServices
   @discussion Value is a CFDictionary
  */
-extern const CFStringRef kSCPrefNetworkServices                             API_AVAILABLE(macos(10.1)) API_PROHIBITED(ios, tvos, watchos);
+extern const CFStringRef kSCPrefNetworkServices                             API_AVAILABLE(macos(10.1)) API_UNAVAILABLE(ios, tvos, watchos);
 #define kSCPrefNetworkServices kSCPrefNetworkServices
 
 /*!
   @const kSCPrefSets
   @discussion Value is a CFDictionary
  */
-extern const CFStringRef kSCPrefSets                                        API_AVAILABLE(macos(10.1)) API_PROHIBITED(ios, tvos, watchos);
+extern const CFStringRef kSCPrefSets                                        API_AVAILABLE(macos(10.1)) API_UNAVAILABLE(ios, tvos, watchos);
 #define kSCPrefSets kSCPrefSets
 
 /*!
   @const kSCPrefSystem
   @discussion Value is a CFDictionary
  */
-extern const CFStringRef kSCPrefSystem                                      API_AVAILABLE(macos(10.1)) API_PROHIBITED(ios, tvos, watchos);
+extern const CFStringRef kSCPrefSystem                                      API_AVAILABLE(macos(10.1)) API_UNAVAILABLE(ios, tvos, watchos);
 #define kSCPrefSystem kSCPrefSystem
 
 /*!
@@ -508,49 +505,49 @@
 /*!
   @const kSCCompNetwork
  */
-extern const CFStringRef kSCCompNetwork                                     API_AVAILABLE(macos(10.1)) API_PROHIBITED(ios, tvos, watchos);
+extern const CFStringRef kSCCompNetwork                                     API_AVAILABLE(macos(10.1)) API_UNAVAILABLE(ios, tvos, watchos);
 #define kSCCompNetwork kSCCompNetwork
 
 /*!
   @const kSCCompService
  */
-extern const CFStringRef kSCCompService                                     API_AVAILABLE(macos(10.1)) API_PROHIBITED(ios, tvos, watchos);
+extern const CFStringRef kSCCompService                                     API_AVAILABLE(macos(10.1)) API_UNAVAILABLE(ios, tvos, watchos);
 #define kSCCompService kSCCompService
 
 /*!
   @const kSCCompGlobal
  */
-extern const CFStringRef kSCCompGlobal                                      API_AVAILABLE(macos(10.1)) API_PROHIBITED(ios, tvos, watchos);
+extern const CFStringRef kSCCompGlobal                                      API_AVAILABLE(macos(10.1)) API_UNAVAILABLE(ios, tvos, watchos);
 #define kSCCompGlobal kSCCompGlobal
 
 /*!
   @const kSCCompHostNames
  */
-extern const CFStringRef kSCCompHostNames                                   API_AVAILABLE(macos(10.2)) API_PROHIBITED(ios, tvos, watchos);
+extern const CFStringRef kSCCompHostNames                                   API_AVAILABLE(macos(10.2)) API_UNAVAILABLE(ios, tvos, watchos);
 #define kSCCompHostNames kSCCompHostNames
 
 /*!
   @const kSCCompInterface
  */
-extern const CFStringRef kSCCompInterface                                   API_AVAILABLE(macos(10.1)) API_PROHIBITED(ios, tvos, watchos);
+extern const CFStringRef kSCCompInterface                                   API_AVAILABLE(macos(10.1)) API_UNAVAILABLE(ios, tvos, watchos);
 #define kSCCompInterface kSCCompInterface
 
 /*!
   @const kSCCompSystem
  */
-extern const CFStringRef kSCCompSystem                                      API_AVAILABLE(macos(10.1)) API_PROHIBITED(ios, tvos, watchos);
+extern const CFStringRef kSCCompSystem                                      API_AVAILABLE(macos(10.1)) API_UNAVAILABLE(ios, tvos, watchos);
 #define kSCCompSystem kSCCompSystem
 
 /*!
   @const kSCCompUsers
  */
-extern const CFStringRef kSCCompUsers                                       API_AVAILABLE(macos(10.1)) API_PROHIBITED(ios, tvos, watchos);
+extern const CFStringRef kSCCompUsers                                       API_AVAILABLE(macos(10.1)) API_UNAVAILABLE(ios, tvos, watchos);
 #define kSCCompUsers kSCCompUsers
 
 /*!
   @const kSCCompAnyRegex
  */
-extern const CFStringRef kSCCompAnyRegex                                    API_AVAILABLE(macos(10.1)) API_PROHIBITED(ios, tvos, watchos);
+extern const CFStringRef kSCCompAnyRegex                                    API_AVAILABLE(macos(10.1)) API_UNAVAILABLE(ios, tvos, watchos);
 #define kSCCompAnyRegex kSCCompAnyRegex
 
 /*!
@@ -561,119 +558,119 @@
   @const kSCEntNetAirPort
   @discussion Value is a CFDictionary
  */
-extern const CFStringRef kSCEntNetAirPort                                   API_AVAILABLE(macos(10.1)) API_PROHIBITED(ios, tvos, watchos);
+extern const CFStringRef kSCEntNetAirPort                                   API_AVAILABLE(macos(10.1)) API_UNAVAILABLE(ios, tvos, watchos);
 #define kSCEntNetAirPort kSCEntNetAirPort
 
 /*!
   @const kSCEntNetDHCP
   @discussion Value is a CFDictionary
  */
-extern const CFStringRef kSCEntNetDHCP                                      API_AVAILABLE(macos(10.1)) API_PROHIBITED(ios, tvos, watchos);
+extern const CFStringRef kSCEntNetDHCP                                      API_AVAILABLE(macos(10.1)) API_UNAVAILABLE(ios, tvos, watchos);
 #define kSCEntNetDHCP kSCEntNetDHCP
 
 /*!
   @const kSCEntNetDNS
   @discussion Value is a CFDictionary
  */
-extern const CFStringRef kSCEntNetDNS                                       API_AVAILABLE(macos(10.1)) API_PROHIBITED(ios, tvos, watchos);
+extern const CFStringRef kSCEntNetDNS                                       API_AVAILABLE(macos(10.1)) API_UNAVAILABLE(ios, tvos, watchos);
 #define kSCEntNetDNS kSCEntNetDNS
 
 /*!
   @const kSCEntNetEthernet
   @discussion Value is a CFDictionary
  */
-extern const CFStringRef kSCEntNetEthernet                                  API_AVAILABLE(macos(10.1)) API_PROHIBITED(ios, tvos, watchos);
+extern const CFStringRef kSCEntNetEthernet                                  API_AVAILABLE(macos(10.1)) API_UNAVAILABLE(ios, tvos, watchos);
 #define kSCEntNetEthernet kSCEntNetEthernet
 
 /*!
   @const kSCEntNetFireWire
   @discussion Value is a CFDictionary
  */
-extern const CFStringRef kSCEntNetFireWire                                  API_AVAILABLE(macos(10.3)) API_PROHIBITED(ios, tvos, watchos);
+extern const CFStringRef kSCEntNetFireWire                                  API_AVAILABLE(macos(10.3)) API_UNAVAILABLE(ios, tvos, watchos);
 #define kSCEntNetFireWire kSCEntNetFireWire
 
 /*!
   @const kSCEntNetInterface
   @discussion Value is a CFDictionary
  */
-extern const CFStringRef kSCEntNetInterface                                 API_AVAILABLE(macos(10.1)) API_PROHIBITED(ios, tvos, watchos);
+extern const CFStringRef kSCEntNetInterface                                 API_AVAILABLE(macos(10.1)) API_UNAVAILABLE(ios, tvos, watchos);
 #define kSCEntNetInterface kSCEntNetInterface
 
 /*!
   @const kSCEntNetIPSec
   @discussion Value is a CFDictionary
  */
-extern const CFStringRef kSCEntNetIPSec                                     API_AVAILABLE(macos(10.5)) API_PROHIBITED(ios, tvos, watchos);
+extern const CFStringRef kSCEntNetIPSec                                     API_AVAILABLE(macos(10.5)) API_UNAVAILABLE(ios, tvos, watchos);
 #define kSCEntNetIPSec kSCEntNetIPSec
 
 /*!
   @const kSCEntNetIPv4
   @discussion Value is a CFDictionary
  */
-extern const CFStringRef kSCEntNetIPv4                                      API_AVAILABLE(macos(10.1)) API_PROHIBITED(ios, tvos, watchos);
+extern const CFStringRef kSCEntNetIPv4                                      API_AVAILABLE(macos(10.1)) API_UNAVAILABLE(ios, tvos, watchos);
 #define kSCEntNetIPv4 kSCEntNetIPv4
 
 /*!
   @const kSCEntNetIPv6
   @discussion Value is a CFDictionary
  */
-extern const CFStringRef kSCEntNetIPv6                                      API_AVAILABLE(macos(10.1)) API_PROHIBITED(ios, tvos, watchos);
+extern const CFStringRef kSCEntNetIPv6                                      API_AVAILABLE(macos(10.1)) API_UNAVAILABLE(ios, tvos, watchos);
 #define kSCEntNetIPv6 kSCEntNetIPv6
 
 /*!
   @const kSCEntNetL2TP
   @discussion Value is a CFDictionary
  */
-extern const CFStringRef kSCEntNetL2TP                                      API_AVAILABLE(macos(10.3)) API_PROHIBITED(ios, tvos, watchos);
+extern const CFStringRef kSCEntNetL2TP                                      API_AVAILABLE(macos(10.3)) API_UNAVAILABLE(ios, tvos, watchos);
 #define kSCEntNetL2TP kSCEntNetL2TP
 
 /*!
   @const kSCEntNetLink
   @discussion Value is a CFDictionary
  */
-extern const CFStringRef kSCEntNetLink                                      API_AVAILABLE(macos(10.1)) API_PROHIBITED(ios, tvos, watchos);
+extern const CFStringRef kSCEntNetLink                                      API_AVAILABLE(macos(10.1)) API_UNAVAILABLE(ios, tvos, watchos);
 #define kSCEntNetLink kSCEntNetLink
 
 /*!
   @const kSCEntNetModem
   @discussion Value is a CFDictionary
  */
-extern const CFStringRef kSCEntNetModem                                     API_AVAILABLE(macos(10.1)) API_PROHIBITED(ios, tvos, watchos);
+extern const CFStringRef kSCEntNetModem                                     API_AVAILABLE(macos(10.1)) API_UNAVAILABLE(ios, tvos, watchos);
 #define kSCEntNetModem kSCEntNetModem
 
 /*!
   @const kSCEntNetPPP
   @discussion Value is a CFDictionary
  */
-extern const CFStringRef kSCEntNetPPP                                       API_AVAILABLE(macos(10.1)) API_PROHIBITED(ios, tvos, watchos);
+extern const CFStringRef kSCEntNetPPP                                       API_AVAILABLE(macos(10.1)) API_UNAVAILABLE(ios, tvos, watchos);
 #define kSCEntNetPPP kSCEntNetPPP
 
 /*!
   @const kSCEntNetPPPoE
   @discussion Value is a CFDictionary
  */
-extern const CFStringRef kSCEntNetPPPoE                                     API_AVAILABLE(macos(10.1)) API_PROHIBITED(ios, tvos, watchos);
+extern const CFStringRef kSCEntNetPPPoE                                     API_AVAILABLE(macos(10.1)) API_UNAVAILABLE(ios, tvos, watchos);
 #define kSCEntNetPPPoE kSCEntNetPPPoE
 
 /*!
   @const kSCEntNetPPPSerial
   @discussion Value is a CFDictionary
  */
-extern const CFStringRef kSCEntNetPPPSerial                                 API_AVAILABLE(macos(10.3)) API_PROHIBITED(ios, tvos, watchos);
+extern const CFStringRef kSCEntNetPPPSerial                                 API_AVAILABLE(macos(10.3)) API_UNAVAILABLE(ios, tvos, watchos);
 #define kSCEntNetPPPSerial kSCEntNetPPPSerial
 
 /*!
   @const kSCEntNetPPTP
   @discussion Value is a CFDictionary
  */
-extern const CFStringRef kSCEntNetPPTP                                      API_DEPRECATED("No longer supported", macos(10.3,10.12)) API_PROHIBITED(ios, tvos, watchos);
+extern const CFStringRef kSCEntNetPPTP                                      API_DEPRECATED("No longer supported", macos(10.3,10.12)) API_UNAVAILABLE(ios, tvos, watchos);
 #define kSCEntNetPPTP kSCEntNetPPTP
 
 /*!
   @const kSCEntNetProxies
   @discussion Value is a CFDictionary
  */
-extern const CFStringRef kSCEntNetProxies                                   API_AVAILABLE(macos(10.1)) API_PROHIBITED(ios, tvos, watchos);
+extern const CFStringRef kSCEntNetProxies                                   API_AVAILABLE(macos(10.1)) API_UNAVAILABLE(ios, tvos, watchos);
 #define kSCEntNetProxies kSCEntNetProxies
 
 /*!
@@ -687,7 +684,7 @@
   @const kSCEntNet6to4
   @discussion Value is a CFDictionary
  */
-extern const CFStringRef kSCEntNet6to4                                      API_AVAILABLE(macos(10.3)) API_PROHIBITED(ios, tvos, watchos);
+extern const CFStringRef kSCEntNet6to4                                      API_AVAILABLE(macos(10.3)) API_UNAVAILABLE(ios, tvos, watchos);
 #define kSCEntNet6to4 kSCEntNet6to4
 
 /*!
@@ -698,21 +695,21 @@
   @const kSCPropNetOverridePrimary
   @discussion Value is a CFNumber (0 or 1)
  */
-extern const CFStringRef kSCPropNetOverridePrimary                          API_AVAILABLE(macos(10.2)) API_PROHIBITED(ios, tvos, watchos);
+extern const CFStringRef kSCPropNetOverridePrimary                          API_AVAILABLE(macos(10.2)) API_UNAVAILABLE(ios, tvos, watchos);
 #define kSCPropNetOverridePrimary kSCPropNetOverridePrimary
 
 /*!
   @const kSCPropNetServiceOrder
   @discussion Value is a CFArray[CFString]
  */
-extern const CFStringRef kSCPropNetServiceOrder                             API_AVAILABLE(macos(10.1)) API_PROHIBITED(ios, tvos, watchos);
+extern const CFStringRef kSCPropNetServiceOrder                             API_AVAILABLE(macos(10.1)) API_UNAVAILABLE(ios, tvos, watchos);
 #define kSCPropNetServiceOrder kSCPropNetServiceOrder
 
 /*!
   @const kSCPropNetPPPOverridePrimary
   @discussion Value is a CFNumber (0 or 1)
  */
-extern const CFStringRef kSCPropNetPPPOverridePrimary                       API_AVAILABLE(macos(10.1)) API_PROHIBITED(ios, tvos, watchos);
+extern const CFStringRef kSCPropNetPPPOverridePrimary                       API_AVAILABLE(macos(10.1)) API_UNAVAILABLE(ios, tvos, watchos);
 #define kSCPropNetPPPOverridePrimary kSCPropNetPPPOverridePrimary
 
 /*!
@@ -723,7 +720,7 @@
   @const kSCPropNetInterfaces
   @discussion Value is a CFArray[CFString]
  */
-extern const CFStringRef kSCPropNetInterfaces                               API_AVAILABLE(macos(10.2)) API_PROHIBITED(ios, tvos, watchos);
+extern const CFStringRef kSCPropNetInterfaces                               API_AVAILABLE(macos(10.2)) API_UNAVAILABLE(ios, tvos, watchos);
 #define kSCPropNetInterfaces kSCPropNetInterfaces
 
 /*!
@@ -734,7 +731,7 @@
   @const kSCPropNetLocalHostName
   @discussion Value is a CFString
  */
-extern const CFStringRef kSCPropNetLocalHostName                            API_AVAILABLE(macos(10.2)) API_PROHIBITED(ios, tvos, watchos);
+extern const CFStringRef kSCPropNetLocalHostName                            API_AVAILABLE(macos(10.2)) API_UNAVAILABLE(ios, tvos, watchos);
 #define kSCPropNetLocalHostName kSCPropNetLocalHostName
 
 /*!
@@ -745,85 +742,85 @@
   @const kSCPropNetAirPortAllowNetCreation
   @discussion Value is a CFNumber (0 or 1)
  */
-extern const CFStringRef kSCPropNetAirPortAllowNetCreation                  API_DEPRECATED("No longer supported", macos(10.2,10.9)) API_PROHIBITED(ios, tvos, watchos);
+extern const CFStringRef kSCPropNetAirPortAllowNetCreation                  API_DEPRECATED("No longer supported", macos(10.2,10.9)) API_UNAVAILABLE(ios, tvos, watchos);
 #define kSCPropNetAirPortAllowNetCreation kSCPropNetAirPortAllowNetCreation
 
 /*!
   @const kSCPropNetAirPortAuthPassword
   @discussion Value is a CFData
  */
-extern const CFStringRef kSCPropNetAirPortAuthPassword                      API_DEPRECATED("No longer supported", macos(10.1,10.9)) API_PROHIBITED(ios, tvos, watchos);
+extern const CFStringRef kSCPropNetAirPortAuthPassword                      API_DEPRECATED("No longer supported", macos(10.1,10.9)) API_UNAVAILABLE(ios, tvos, watchos);
 #define kSCPropNetAirPortAuthPassword kSCPropNetAirPortAuthPassword
 
 /*!
   @const kSCPropNetAirPortAuthPasswordEncryption
   @discussion Value is a CFString
  */
-extern const CFStringRef kSCPropNetAirPortAuthPasswordEncryption            API_DEPRECATED("No longer supported", macos(10.1,10.9)) API_PROHIBITED(ios, tvos, watchos);
+extern const CFStringRef kSCPropNetAirPortAuthPasswordEncryption            API_DEPRECATED("No longer supported", macos(10.1,10.9)) API_UNAVAILABLE(ios, tvos, watchos);
 #define kSCPropNetAirPortAuthPasswordEncryption kSCPropNetAirPortAuthPasswordEncryption
 
 /*!
   @const kSCPropNetAirPortJoinMode
   @discussion Value is a CFString
  */
-extern const CFStringRef kSCPropNetAirPortJoinMode                          API_DEPRECATED("No longer supported", macos(10.2,10.9)) API_PROHIBITED(ios, tvos, watchos);
+extern const CFStringRef kSCPropNetAirPortJoinMode                          API_DEPRECATED("No longer supported", macos(10.2,10.9)) API_UNAVAILABLE(ios, tvos, watchos);
 #define kSCPropNetAirPortJoinMode kSCPropNetAirPortJoinMode
 
 /*!
   @const kSCPropNetAirPortPowerEnabled
   @discussion Value is a CFNumber (0 or 1)
  */
-extern const CFStringRef kSCPropNetAirPortPowerEnabled                      API_DEPRECATED("No longer supported", macos(10.1,10.9)) API_PROHIBITED(ios, tvos, watchos);
+extern const CFStringRef kSCPropNetAirPortPowerEnabled                      API_DEPRECATED("No longer supported", macos(10.1,10.9)) API_UNAVAILABLE(ios, tvos, watchos);
 #define kSCPropNetAirPortPowerEnabled kSCPropNetAirPortPowerEnabled
 
 /*!
   @const kSCPropNetAirPortPreferredNetwork
   @discussion Value is a CFString
  */
-extern const CFStringRef kSCPropNetAirPortPreferredNetwork                  API_DEPRECATED("No longer supported", macos(10.1,10.9)) API_PROHIBITED(ios, tvos, watchos);
+extern const CFStringRef kSCPropNetAirPortPreferredNetwork                  API_DEPRECATED("No longer supported", macos(10.1,10.9)) API_UNAVAILABLE(ios, tvos, watchos);
 #define kSCPropNetAirPortPreferredNetwork kSCPropNetAirPortPreferredNetwork
 
 /*!
   @const kSCPropNetAirPortSavePasswords
   @discussion Value is a CFNumber (0 or 1)
  */
-extern const CFStringRef kSCPropNetAirPortSavePasswords                     API_DEPRECATED("No longer supported", macos(10.2,10.9)) API_PROHIBITED(ios, tvos, watchos);
+extern const CFStringRef kSCPropNetAirPortSavePasswords                     API_DEPRECATED("No longer supported", macos(10.2,10.9)) API_UNAVAILABLE(ios, tvos, watchos);
 #define kSCPropNetAirPortSavePasswords kSCPropNetAirPortSavePasswords
 
 /*!
   @const kSCValNetAirPortJoinModeAutomatic
  */
-extern const CFStringRef kSCValNetAirPortJoinModeAutomatic                  API_DEPRECATED("No longer supported", macos(10.3,10.9)) API_PROHIBITED(ios, tvos, watchos);
+extern const CFStringRef kSCValNetAirPortJoinModeAutomatic                  API_DEPRECATED("No longer supported", macos(10.3,10.9)) API_UNAVAILABLE(ios, tvos, watchos);
 #define kSCValNetAirPortJoinModeAutomatic kSCValNetAirPortJoinModeAutomatic
 
 /*!
   @const kSCValNetAirPortJoinModePreferred
  */
-extern const CFStringRef kSCValNetAirPortJoinModePreferred                  API_DEPRECATED("No longer supported", macos(10.2,10.9)) API_PROHIBITED(ios, tvos, watchos);
+extern const CFStringRef kSCValNetAirPortJoinModePreferred                  API_DEPRECATED("No longer supported", macos(10.2,10.9)) API_UNAVAILABLE(ios, tvos, watchos);
 #define kSCValNetAirPortJoinModePreferred kSCValNetAirPortJoinModePreferred
 
 /*!
   @const kSCValNetAirPortJoinModeRanked
  */
-extern const CFStringRef kSCValNetAirPortJoinModeRanked                     API_DEPRECATED("No longer supported", macos(10.4,10.9)) API_PROHIBITED(ios, tvos, watchos);
+extern const CFStringRef kSCValNetAirPortJoinModeRanked                     API_DEPRECATED("No longer supported", macos(10.4,10.9)) API_UNAVAILABLE(ios, tvos, watchos);
 #define kSCValNetAirPortJoinModeRanked kSCValNetAirPortJoinModeRanked
 
 /*!
   @const kSCValNetAirPortJoinModeRecent
  */
-extern const CFStringRef kSCValNetAirPortJoinModeRecent                     API_DEPRECATED("No longer supported", macos(10.2,10.9)) API_PROHIBITED(ios, tvos, watchos);
+extern const CFStringRef kSCValNetAirPortJoinModeRecent                     API_DEPRECATED("No longer supported", macos(10.2,10.9)) API_UNAVAILABLE(ios, tvos, watchos);
 #define kSCValNetAirPortJoinModeRecent kSCValNetAirPortJoinModeRecent
 
 /*!
   @const kSCValNetAirPortJoinModeStrongest
  */
-extern const CFStringRef kSCValNetAirPortJoinModeStrongest                  API_DEPRECATED("No longer supported", macos(10.2,10.9)) API_PROHIBITED(ios, tvos, watchos);
+extern const CFStringRef kSCValNetAirPortJoinModeStrongest                  API_DEPRECATED("No longer supported", macos(10.2,10.9)) API_UNAVAILABLE(ios, tvos, watchos);
 #define kSCValNetAirPortJoinModeStrongest kSCValNetAirPortJoinModeStrongest
 
 /*!
   @const kSCValNetAirPortAuthPasswordEncryptionKeychain
  */
-extern const CFStringRef kSCValNetAirPortAuthPasswordEncryptionKeychain     API_DEPRECATED("No longer supported", macos(10.3,10.9)) API_PROHIBITED(ios, tvos, watchos);
+extern const CFStringRef kSCValNetAirPortAuthPasswordEncryptionKeychain     API_DEPRECATED("No longer supported", macos(10.3,10.9)) API_UNAVAILABLE(ios, tvos, watchos);
 #define kSCValNetAirPortAuthPasswordEncryptionKeychain kSCValNetAirPortAuthPasswordEncryptionKeychain
 
 /*!
@@ -834,70 +831,70 @@
   @const kSCPropNetDNSDomainName
   @discussion Value is a CFString
  */
-extern const CFStringRef kSCPropNetDNSDomainName                            API_AVAILABLE(macos(10.1)) API_PROHIBITED(ios, tvos, watchos);
+extern const CFStringRef kSCPropNetDNSDomainName                            API_AVAILABLE(macos(10.1)) API_UNAVAILABLE(ios, tvos, watchos);
 #define kSCPropNetDNSDomainName kSCPropNetDNSDomainName
 
 /*!
   @const kSCPropNetDNSOptions
   @discussion Value is a CFString
  */
-extern const CFStringRef kSCPropNetDNSOptions                               API_AVAILABLE(macos(10.4)) API_PROHIBITED(ios, tvos, watchos);
+extern const CFStringRef kSCPropNetDNSOptions                               API_AVAILABLE(macos(10.4)) API_UNAVAILABLE(ios, tvos, watchos);
 #define kSCPropNetDNSOptions kSCPropNetDNSOptions
 
 /*!
   @const kSCPropNetDNSSearchDomains
   @discussion Value is a CFArray[CFString]
  */
-extern const CFStringRef kSCPropNetDNSSearchDomains                         API_AVAILABLE(macos(10.1)) API_PROHIBITED(ios, tvos, watchos);
+extern const CFStringRef kSCPropNetDNSSearchDomains                         API_AVAILABLE(macos(10.1)) API_UNAVAILABLE(ios, tvos, watchos);
 #define kSCPropNetDNSSearchDomains kSCPropNetDNSSearchDomains
 
 /*!
   @const kSCPropNetDNSSearchOrder
   @discussion Value is a CFNumber
  */
-extern const CFStringRef kSCPropNetDNSSearchOrder                           API_AVAILABLE(macos(10.4)) API_PROHIBITED(ios, tvos, watchos);
+extern const CFStringRef kSCPropNetDNSSearchOrder                           API_AVAILABLE(macos(10.4)) API_UNAVAILABLE(ios, tvos, watchos);
 #define kSCPropNetDNSSearchOrder kSCPropNetDNSSearchOrder
 
 /*!
   @const kSCPropNetDNSServerAddresses
   @discussion Value is a CFArray[CFString]
  */
-extern const CFStringRef kSCPropNetDNSServerAddresses                       API_AVAILABLE(macos(10.1)) API_PROHIBITED(ios, tvos, watchos);
+extern const CFStringRef kSCPropNetDNSServerAddresses                       API_AVAILABLE(macos(10.1)) API_UNAVAILABLE(ios, tvos, watchos);
 #define kSCPropNetDNSServerAddresses kSCPropNetDNSServerAddresses
 
 /*!
   @const kSCPropNetDNSServerPort
   @discussion Value is a CFNumber
  */
-extern const CFStringRef kSCPropNetDNSServerPort                            API_AVAILABLE(macos(10.4)) API_PROHIBITED(ios, tvos, watchos);
+extern const CFStringRef kSCPropNetDNSServerPort                            API_AVAILABLE(macos(10.4)) API_UNAVAILABLE(ios, tvos, watchos);
 #define kSCPropNetDNSServerPort kSCPropNetDNSServerPort
 
 /*!
   @const kSCPropNetDNSServerTimeout
   @discussion Value is a CFNumber
  */
-extern const CFStringRef kSCPropNetDNSServerTimeout                         API_AVAILABLE(macos(10.4)) API_PROHIBITED(ios, tvos, watchos);
+extern const CFStringRef kSCPropNetDNSServerTimeout                         API_AVAILABLE(macos(10.4)) API_UNAVAILABLE(ios, tvos, watchos);
 #define kSCPropNetDNSServerTimeout kSCPropNetDNSServerTimeout
 
 /*!
   @const kSCPropNetDNSSortList
   @discussion Value is a CFArray[CFString]
  */
-extern const CFStringRef kSCPropNetDNSSortList                              API_AVAILABLE(macos(10.1)) API_PROHIBITED(ios, tvos, watchos);
+extern const CFStringRef kSCPropNetDNSSortList                              API_AVAILABLE(macos(10.1)) API_UNAVAILABLE(ios, tvos, watchos);
 #define kSCPropNetDNSSortList kSCPropNetDNSSortList
 
 /*!
   @const kSCPropNetDNSSupplementalMatchDomains
   @discussion Value is a CFArray[CFString]
  */
-extern const CFStringRef kSCPropNetDNSSupplementalMatchDomains              API_AVAILABLE(macos(10.4)) API_PROHIBITED(ios, tvos, watchos);
+extern const CFStringRef kSCPropNetDNSSupplementalMatchDomains              API_AVAILABLE(macos(10.4)) API_UNAVAILABLE(ios, tvos, watchos);
 #define kSCPropNetDNSSupplementalMatchDomains kSCPropNetDNSSupplementalMatchDomains
 
 /*!
   @const kSCPropNetDNSSupplementalMatchOrders
   @discussion Value is a CFArray[CFNumber]
  */
-extern const CFStringRef kSCPropNetDNSSupplementalMatchOrders               API_AVAILABLE(macos(10.4)) API_PROHIBITED(ios, tvos, watchos);
+extern const CFStringRef kSCPropNetDNSSupplementalMatchOrders               API_AVAILABLE(macos(10.4)) API_UNAVAILABLE(ios, tvos, watchos);
 #define kSCPropNetDNSSupplementalMatchOrders kSCPropNetDNSSupplementalMatchOrders
 
 /*!
@@ -908,21 +905,21 @@
   @const kSCPropNetEthernetMediaSubType
   @discussion Value is a CFString
  */
-extern const CFStringRef kSCPropNetEthernetMediaSubType                     API_AVAILABLE(macos(10.2)) API_PROHIBITED(ios, tvos, watchos);
+extern const CFStringRef kSCPropNetEthernetMediaSubType                     API_AVAILABLE(macos(10.2)) API_UNAVAILABLE(ios, tvos, watchos);
 #define kSCPropNetEthernetMediaSubType kSCPropNetEthernetMediaSubType
 
 /*!
   @const kSCPropNetEthernetMediaOptions
   @discussion Value is a CFArray[CFString]
  */
-extern const CFStringRef kSCPropNetEthernetMediaOptions                     API_AVAILABLE(macos(10.2)) API_PROHIBITED(ios, tvos, watchos);
+extern const CFStringRef kSCPropNetEthernetMediaOptions                     API_AVAILABLE(macos(10.2)) API_UNAVAILABLE(ios, tvos, watchos);
 #define kSCPropNetEthernetMediaOptions kSCPropNetEthernetMediaOptions
 
 /*!
   @const kSCPropNetEthernetMTU
   @discussion Value is a CFNumber
  */
-extern const CFStringRef kSCPropNetEthernetMTU                              API_AVAILABLE(macos(10.2)) API_PROHIBITED(ios, tvos, watchos);
+extern const CFStringRef kSCPropNetEthernetMTU                              API_AVAILABLE(macos(10.2)) API_UNAVAILABLE(ios, tvos, watchos);
 #define kSCPropNetEthernetMTU kSCPropNetEthernetMTU
 
 /*!
@@ -937,89 +934,89 @@
   @const kSCPropNetInterfaceDeviceName
   @discussion Value is a CFString
  */
-extern const CFStringRef kSCPropNetInterfaceDeviceName                      API_AVAILABLE(macos(10.1)) API_PROHIBITED(ios, tvos, watchos);
+extern const CFStringRef kSCPropNetInterfaceDeviceName                      API_AVAILABLE(macos(10.1)) API_UNAVAILABLE(ios, tvos, watchos);
 #define kSCPropNetInterfaceDeviceName kSCPropNetInterfaceDeviceName
 
 /*!
   @const kSCPropNetInterfaceHardware
   @discussion Value is a CFString
  */
-extern const CFStringRef kSCPropNetInterfaceHardware                        API_AVAILABLE(macos(10.1)) API_PROHIBITED(ios, tvos, watchos);
+extern const CFStringRef kSCPropNetInterfaceHardware                        API_AVAILABLE(macos(10.1)) API_UNAVAILABLE(ios, tvos, watchos);
 #define kSCPropNetInterfaceHardware kSCPropNetInterfaceHardware
 
 /*!
   @const kSCPropNetInterfaceType
   @discussion Value is a CFString
  */
-extern const CFStringRef kSCPropNetInterfaceType                            API_AVAILABLE(macos(10.1)) API_PROHIBITED(ios, tvos, watchos);
+extern const CFStringRef kSCPropNetInterfaceType                            API_AVAILABLE(macos(10.1)) API_UNAVAILABLE(ios, tvos, watchos);
 #define kSCPropNetInterfaceType kSCPropNetInterfaceType
 
 /*!
   @const kSCPropNetInterfaceSubType
   @discussion Value is a CFString
  */
-extern const CFStringRef kSCPropNetInterfaceSubType                         API_AVAILABLE(macos(10.1)) API_PROHIBITED(ios, tvos, watchos);
+extern const CFStringRef kSCPropNetInterfaceSubType                         API_AVAILABLE(macos(10.1)) API_UNAVAILABLE(ios, tvos, watchos);
 #define kSCPropNetInterfaceSubType kSCPropNetInterfaceSubType
 
 /*!
   @const kSCPropNetInterfaceSupportsModemOnHold
   @discussion Value is a CFNumber (0 or 1)
  */
-extern const CFStringRef kSCPropNetInterfaceSupportsModemOnHold             API_DEPRECATED("No longer supported", macos(10.2,10.13)) API_PROHIBITED(ios, tvos, watchos);
+extern const CFStringRef kSCPropNetInterfaceSupportsModemOnHold             API_DEPRECATED("No longer supported", macos(10.2,10.13)) API_UNAVAILABLE(ios, tvos, watchos);
 #define kSCPropNetInterfaceSupportsModemOnHold kSCPropNetInterfaceSupportsModemOnHold
 
 /*!
   @const kSCValNetInterfaceTypeEthernet
  */
-extern const CFStringRef kSCValNetInterfaceTypeEthernet                     API_AVAILABLE(macos(10.1)) API_PROHIBITED(ios, tvos, watchos);
+extern const CFStringRef kSCValNetInterfaceTypeEthernet                     API_AVAILABLE(macos(10.1)) API_UNAVAILABLE(ios, tvos, watchos);
 #define kSCValNetInterfaceTypeEthernet kSCValNetInterfaceTypeEthernet
 
 /*!
   @const kSCValNetInterfaceTypeFireWire
  */
-extern const CFStringRef kSCValNetInterfaceTypeFireWire                     API_AVAILABLE(macos(10.3)) API_PROHIBITED(ios, tvos, watchos);
+extern const CFStringRef kSCValNetInterfaceTypeFireWire                     API_AVAILABLE(macos(10.3)) API_UNAVAILABLE(ios, tvos, watchos);
 #define kSCValNetInterfaceTypeFireWire kSCValNetInterfaceTypeFireWire
 
 /*!
   @const kSCValNetInterfaceTypePPP
  */
-extern const CFStringRef kSCValNetInterfaceTypePPP                          API_AVAILABLE(macos(10.1)) API_PROHIBITED(ios, tvos, watchos);
+extern const CFStringRef kSCValNetInterfaceTypePPP                          API_AVAILABLE(macos(10.1)) API_UNAVAILABLE(ios, tvos, watchos);
 #define kSCValNetInterfaceTypePPP kSCValNetInterfaceTypePPP
 
 /*!
   @const kSCValNetInterfaceType6to4
  */
-extern const CFStringRef kSCValNetInterfaceType6to4                         API_AVAILABLE(macos(10.3)) API_PROHIBITED(ios, tvos, watchos);
+extern const CFStringRef kSCValNetInterfaceType6to4                         API_AVAILABLE(macos(10.3)) API_UNAVAILABLE(ios, tvos, watchos);
 #define kSCValNetInterfaceType6to4 kSCValNetInterfaceType6to4
 
 /*!
   @const kSCValNetInterfaceTypeIPSec
  */
-extern const CFStringRef kSCValNetInterfaceTypeIPSec                        API_AVAILABLE(macos(10.6)) API_PROHIBITED(ios, tvos, watchos);
+extern const CFStringRef kSCValNetInterfaceTypeIPSec                        API_AVAILABLE(macos(10.6)) API_UNAVAILABLE(ios, tvos, watchos);
 #define kSCValNetInterfaceTypeIPSec kSCValNetInterfaceTypeIPSec
 
 /*!
   @const kSCValNetInterfaceSubTypePPPoE
  */
-extern const CFStringRef kSCValNetInterfaceSubTypePPPoE                     API_AVAILABLE(macos(10.1)) API_PROHIBITED(ios, tvos, watchos);
+extern const CFStringRef kSCValNetInterfaceSubTypePPPoE                     API_AVAILABLE(macos(10.1)) API_UNAVAILABLE(ios, tvos, watchos);
 #define kSCValNetInterfaceSubTypePPPoE kSCValNetInterfaceSubTypePPPoE
 
 /*!
   @const kSCValNetInterfaceSubTypePPPSerial
  */
-extern const CFStringRef kSCValNetInterfaceSubTypePPPSerial                 API_AVAILABLE(macos(10.1)) API_PROHIBITED(ios, tvos, watchos);
+extern const CFStringRef kSCValNetInterfaceSubTypePPPSerial                 API_AVAILABLE(macos(10.1)) API_UNAVAILABLE(ios, tvos, watchos);
 #define kSCValNetInterfaceSubTypePPPSerial kSCValNetInterfaceSubTypePPPSerial
 
 /*!
   @const kSCValNetInterfaceSubTypePPTP
  */
-extern const CFStringRef kSCValNetInterfaceSubTypePPTP                      API_DEPRECATED("No longer supported", macos(10.2,10.12)) API_PROHIBITED(ios, tvos, watchos);
+extern const CFStringRef kSCValNetInterfaceSubTypePPTP                      API_DEPRECATED("No longer supported", macos(10.2,10.12)) API_UNAVAILABLE(ios, tvos, watchos);
 #define kSCValNetInterfaceSubTypePPTP kSCValNetInterfaceSubTypePPTP
 
 /*!
   @const kSCValNetInterfaceSubTypeL2TP
  */
-extern const CFStringRef kSCValNetInterfaceSubTypeL2TP                      API_AVAILABLE(macos(10.3)) API_PROHIBITED(ios, tvos, watchos);
+extern const CFStringRef kSCValNetInterfaceSubTypeL2TP                      API_AVAILABLE(macos(10.3)) API_UNAVAILABLE(ios, tvos, watchos);
 #define kSCValNetInterfaceSubTypeL2TP kSCValNetInterfaceSubTypeL2TP
 
 /*!
@@ -1030,133 +1027,133 @@
   @const kSCPropNetIPSecAuthenticationMethod
   @discussion Value is a CFString
  */
-extern const CFStringRef kSCPropNetIPSecAuthenticationMethod                API_AVAILABLE(macos(10.5)) API_PROHIBITED(ios, tvos, watchos);
+extern const CFStringRef kSCPropNetIPSecAuthenticationMethod                API_AVAILABLE(macos(10.5)) API_UNAVAILABLE(ios, tvos, watchos);
 #define kSCPropNetIPSecAuthenticationMethod kSCPropNetIPSecAuthenticationMethod
 
 /*!
   @const kSCPropNetIPSecLocalCertificate
   @discussion Value is a CFData
  */
-extern const CFStringRef kSCPropNetIPSecLocalCertificate                    API_AVAILABLE(macos(10.5)) API_PROHIBITED(ios, tvos, watchos);
+extern const CFStringRef kSCPropNetIPSecLocalCertificate                    API_AVAILABLE(macos(10.5)) API_UNAVAILABLE(ios, tvos, watchos);
 #define kSCPropNetIPSecLocalCertificate kSCPropNetIPSecLocalCertificate
 
 /*!
   @const kSCPropNetIPSecLocalIdentifier
   @discussion Value is a CFString
  */
-extern const CFStringRef kSCPropNetIPSecLocalIdentifier                     API_AVAILABLE(macos(10.5)) API_PROHIBITED(ios, tvos, watchos);
+extern const CFStringRef kSCPropNetIPSecLocalIdentifier                     API_AVAILABLE(macos(10.5)) API_UNAVAILABLE(ios, tvos, watchos);
 #define kSCPropNetIPSecLocalIdentifier kSCPropNetIPSecLocalIdentifier
 
 /*!
   @const kSCPropNetIPSecLocalIdentifierType
   @discussion Value is a CFString
  */
-extern const CFStringRef kSCPropNetIPSecLocalIdentifierType                 API_AVAILABLE(macos(10.5)) API_PROHIBITED(ios, tvos, watchos);
+extern const CFStringRef kSCPropNetIPSecLocalIdentifierType                 API_AVAILABLE(macos(10.5)) API_UNAVAILABLE(ios, tvos, watchos);
 #define kSCPropNetIPSecLocalIdentifierType kSCPropNetIPSecLocalIdentifierType
 
 /*!
   @const kSCPropNetIPSecSharedSecret
   @discussion Value is a CFString
  */
-extern const CFStringRef kSCPropNetIPSecSharedSecret                        API_AVAILABLE(macos(10.5)) API_PROHIBITED(ios, tvos, watchos);
+extern const CFStringRef kSCPropNetIPSecSharedSecret                        API_AVAILABLE(macos(10.5)) API_UNAVAILABLE(ios, tvos, watchos);
 #define kSCPropNetIPSecSharedSecret kSCPropNetIPSecSharedSecret
 
 /*!
   @const kSCPropNetIPSecSharedSecretEncryption
   @discussion Value is a CFString
  */
-extern const CFStringRef kSCPropNetIPSecSharedSecretEncryption              API_AVAILABLE(macos(10.5)) API_PROHIBITED(ios, tvos, watchos);
+extern const CFStringRef kSCPropNetIPSecSharedSecretEncryption              API_AVAILABLE(macos(10.5)) API_UNAVAILABLE(ios, tvos, watchos);
 #define kSCPropNetIPSecSharedSecretEncryption kSCPropNetIPSecSharedSecretEncryption
 
 /*!
   @const kSCPropNetIPSecConnectTime
   @discussion Value is a CFNumber
  */
-extern const CFStringRef kSCPropNetIPSecConnectTime                         API_AVAILABLE(macos(10.6)) API_PROHIBITED(ios, tvos, watchos);
+extern const CFStringRef kSCPropNetIPSecConnectTime                         API_AVAILABLE(macos(10.6)) API_UNAVAILABLE(ios, tvos, watchos);
 #define kSCPropNetIPSecConnectTime kSCPropNetIPSecConnectTime
 
 /*!
   @const kSCPropNetIPSecRemoteAddress
   @discussion Value is a CFString
  */
-extern const CFStringRef kSCPropNetIPSecRemoteAddress                       API_AVAILABLE(macos(10.6)) API_PROHIBITED(ios, tvos, watchos);
+extern const CFStringRef kSCPropNetIPSecRemoteAddress                       API_AVAILABLE(macos(10.6)) API_UNAVAILABLE(ios, tvos, watchos);
 #define kSCPropNetIPSecRemoteAddress kSCPropNetIPSecRemoteAddress
 
 /*!
   @const kSCPropNetIPSecStatus
   @discussion Value is a CFNumber
  */
-extern const CFStringRef kSCPropNetIPSecStatus                              API_AVAILABLE(macos(10.6)) API_PROHIBITED(ios, tvos, watchos);
+extern const CFStringRef kSCPropNetIPSecStatus                              API_AVAILABLE(macos(10.6)) API_UNAVAILABLE(ios, tvos, watchos);
 #define kSCPropNetIPSecStatus kSCPropNetIPSecStatus
 
 /*!
   @const kSCPropNetIPSecXAuthEnabled
   @discussion Value is a CFNumber (0 or 1)
  */
-extern const CFStringRef kSCPropNetIPSecXAuthEnabled                        API_AVAILABLE(macos(10.6)) API_PROHIBITED(ios, tvos, watchos);
+extern const CFStringRef kSCPropNetIPSecXAuthEnabled                        API_AVAILABLE(macos(10.6)) API_UNAVAILABLE(ios, tvos, watchos);
 #define kSCPropNetIPSecXAuthEnabled kSCPropNetIPSecXAuthEnabled
 
 /*!
   @const kSCPropNetIPSecXAuthName
   @discussion Value is a CFString
  */
-extern const CFStringRef kSCPropNetIPSecXAuthName                           API_AVAILABLE(macos(10.6)) API_PROHIBITED(ios, tvos, watchos);
+extern const CFStringRef kSCPropNetIPSecXAuthName                           API_AVAILABLE(macos(10.6)) API_UNAVAILABLE(ios, tvos, watchos);
 #define kSCPropNetIPSecXAuthName kSCPropNetIPSecXAuthName
 
 /*!
   @const kSCPropNetIPSecXAuthPassword
   @discussion Value is a CFString
  */
-extern const CFStringRef kSCPropNetIPSecXAuthPassword                       API_AVAILABLE(macos(10.6)) API_PROHIBITED(ios, tvos, watchos);
+extern const CFStringRef kSCPropNetIPSecXAuthPassword                       API_AVAILABLE(macos(10.6)) API_UNAVAILABLE(ios, tvos, watchos);
 #define kSCPropNetIPSecXAuthPassword kSCPropNetIPSecXAuthPassword
 
 /*!
   @const kSCPropNetIPSecXAuthPasswordEncryption
   @discussion Value is a CFString
  */
-extern const CFStringRef kSCPropNetIPSecXAuthPasswordEncryption             API_AVAILABLE(macos(10.6)) API_PROHIBITED(ios, tvos, watchos);
+extern const CFStringRef kSCPropNetIPSecXAuthPasswordEncryption             API_AVAILABLE(macos(10.6)) API_UNAVAILABLE(ios, tvos, watchos);
 #define kSCPropNetIPSecXAuthPasswordEncryption kSCPropNetIPSecXAuthPasswordEncryption
 
 /*!
   @const kSCValNetIPSecAuthenticationMethodSharedSecret
  */
-extern const CFStringRef kSCValNetIPSecAuthenticationMethodSharedSecret     API_AVAILABLE(macos(10.5)) API_PROHIBITED(ios, tvos, watchos);
+extern const CFStringRef kSCValNetIPSecAuthenticationMethodSharedSecret     API_AVAILABLE(macos(10.5)) API_UNAVAILABLE(ios, tvos, watchos);
 #define kSCValNetIPSecAuthenticationMethodSharedSecret kSCValNetIPSecAuthenticationMethodSharedSecret
 
 /*!
   @const kSCValNetIPSecAuthenticationMethodCertificate
  */
-extern const CFStringRef kSCValNetIPSecAuthenticationMethodCertificate      API_AVAILABLE(macos(10.5)) API_PROHIBITED(ios, tvos, watchos);
+extern const CFStringRef kSCValNetIPSecAuthenticationMethodCertificate      API_AVAILABLE(macos(10.5)) API_UNAVAILABLE(ios, tvos, watchos);
 #define kSCValNetIPSecAuthenticationMethodCertificate kSCValNetIPSecAuthenticationMethodCertificate
 
 /*!
   @const kSCValNetIPSecAuthenticationMethodHybrid
  */
-extern const CFStringRef kSCValNetIPSecAuthenticationMethodHybrid           API_AVAILABLE(macos(10.5)) API_PROHIBITED(ios, tvos, watchos);
+extern const CFStringRef kSCValNetIPSecAuthenticationMethodHybrid           API_AVAILABLE(macos(10.5)) API_UNAVAILABLE(ios, tvos, watchos);
 #define kSCValNetIPSecAuthenticationMethodHybrid kSCValNetIPSecAuthenticationMethodHybrid
 
 /*!
   @const kSCValNetIPSecLocalIdentifierTypeKeyID
  */
-extern const CFStringRef kSCValNetIPSecLocalIdentifierTypeKeyID             API_AVAILABLE(macos(10.5)) API_PROHIBITED(ios, tvos, watchos);
+extern const CFStringRef kSCValNetIPSecLocalIdentifierTypeKeyID             API_AVAILABLE(macos(10.5)) API_UNAVAILABLE(ios, tvos, watchos);
 #define kSCValNetIPSecLocalIdentifierTypeKeyID kSCValNetIPSecLocalIdentifierTypeKeyID
 
 /*!
   @const kSCValNetIPSecSharedSecretEncryptionKeychain
  */
-extern const CFStringRef kSCValNetIPSecSharedSecretEncryptionKeychain       API_AVAILABLE(macos(10.5)) API_PROHIBITED(ios, tvos, watchos);
+extern const CFStringRef kSCValNetIPSecSharedSecretEncryptionKeychain       API_AVAILABLE(macos(10.5)) API_UNAVAILABLE(ios, tvos, watchos);
 #define kSCValNetIPSecSharedSecretEncryptionKeychain kSCValNetIPSecSharedSecretEncryptionKeychain
 
 /*!
   @const kSCValNetIPSecXAuthPasswordEncryptionKeychain
  */
-extern const CFStringRef kSCValNetIPSecXAuthPasswordEncryptionKeychain      API_AVAILABLE(macos(10.6)) API_PROHIBITED(ios, tvos, watchos);
+extern const CFStringRef kSCValNetIPSecXAuthPasswordEncryptionKeychain      API_AVAILABLE(macos(10.6)) API_UNAVAILABLE(ios, tvos, watchos);
 #define kSCValNetIPSecXAuthPasswordEncryptionKeychain kSCValNetIPSecXAuthPasswordEncryptionKeychain
 
 /*!
   @const kSCValNetIPSecXAuthPasswordEncryptionPrompt
  */
-extern const CFStringRef kSCValNetIPSecXAuthPasswordEncryptionPrompt        API_AVAILABLE(macos(10.6)) API_PROHIBITED(ios, tvos, watchos);
+extern const CFStringRef kSCValNetIPSecXAuthPasswordEncryptionPrompt        API_AVAILABLE(macos(10.6)) API_UNAVAILABLE(ios, tvos, watchos);
 #define kSCValNetIPSecXAuthPasswordEncryptionPrompt kSCValNetIPSecXAuthPasswordEncryptionPrompt
 
 /*!
@@ -1167,91 +1164,91 @@
   @const kSCPropNetIPv4Addresses
   @discussion Value is a CFArray[CFString]
  */
-extern const CFStringRef kSCPropNetIPv4Addresses                            API_AVAILABLE(macos(10.1)) API_PROHIBITED(ios, tvos, watchos);
+extern const CFStringRef kSCPropNetIPv4Addresses                            API_AVAILABLE(macos(10.1)) API_UNAVAILABLE(ios, tvos, watchos);
 #define kSCPropNetIPv4Addresses kSCPropNetIPv4Addresses
 
 /*!
   @const kSCPropNetIPv4ConfigMethod
   @discussion Value is a CFString
  */
-extern const CFStringRef kSCPropNetIPv4ConfigMethod                         API_AVAILABLE(macos(10.1)) API_PROHIBITED(ios, tvos, watchos);
+extern const CFStringRef kSCPropNetIPv4ConfigMethod                         API_AVAILABLE(macos(10.1)) API_UNAVAILABLE(ios, tvos, watchos);
 #define kSCPropNetIPv4ConfigMethod kSCPropNetIPv4ConfigMethod
 
 /*!
   @const kSCPropNetIPv4DHCPClientID
   @discussion Value is a CFString
  */
-extern const CFStringRef kSCPropNetIPv4DHCPClientID                         API_AVAILABLE(macos(10.1)) API_PROHIBITED(ios, tvos, watchos);
+extern const CFStringRef kSCPropNetIPv4DHCPClientID                         API_AVAILABLE(macos(10.1)) API_UNAVAILABLE(ios, tvos, watchos);
 #define kSCPropNetIPv4DHCPClientID kSCPropNetIPv4DHCPClientID
 
 /*!
   @const kSCPropNetIPv4Router
   @discussion Value is a CFString
  */
-extern const CFStringRef kSCPropNetIPv4Router                               API_AVAILABLE(macos(10.1)) API_PROHIBITED(ios, tvos, watchos);
+extern const CFStringRef kSCPropNetIPv4Router                               API_AVAILABLE(macos(10.1)) API_UNAVAILABLE(ios, tvos, watchos);
 #define kSCPropNetIPv4Router kSCPropNetIPv4Router
 
 /*!
   @const kSCPropNetIPv4SubnetMasks
   @discussion Value is a CFArray[CFString]
  */
-extern const CFStringRef kSCPropNetIPv4SubnetMasks                          API_AVAILABLE(macos(10.1)) API_PROHIBITED(ios, tvos, watchos);
+extern const CFStringRef kSCPropNetIPv4SubnetMasks                          API_AVAILABLE(macos(10.1)) API_UNAVAILABLE(ios, tvos, watchos);
 #define kSCPropNetIPv4SubnetMasks kSCPropNetIPv4SubnetMasks
 
 /*!
   @const kSCPropNetIPv4DestAddresses
   @discussion Value is a CFArray[CFString]
  */
-extern const CFStringRef kSCPropNetIPv4DestAddresses                        API_AVAILABLE(macos(10.1)) API_PROHIBITED(ios, tvos, watchos);
+extern const CFStringRef kSCPropNetIPv4DestAddresses                        API_AVAILABLE(macos(10.1)) API_UNAVAILABLE(ios, tvos, watchos);
 #define kSCPropNetIPv4DestAddresses kSCPropNetIPv4DestAddresses
 
 /*!
   @const kSCPropNetIPv4BroadcastAddresses
   @discussion Value is a CFArray[CFString]
  */
-extern const CFStringRef kSCPropNetIPv4BroadcastAddresses                   API_AVAILABLE(macos(10.1)) API_PROHIBITED(ios, tvos, watchos);
+extern const CFStringRef kSCPropNetIPv4BroadcastAddresses                   API_AVAILABLE(macos(10.1)) API_UNAVAILABLE(ios, tvos, watchos);
 #define kSCPropNetIPv4BroadcastAddresses kSCPropNetIPv4BroadcastAddresses
 
 /*!
   @const kSCValNetIPv4ConfigMethodAutomatic
  */
-extern const CFStringRef kSCValNetIPv4ConfigMethodAutomatic                 API_AVAILABLE(macos(10.6)) API_PROHIBITED(ios, tvos, watchos);
+extern const CFStringRef kSCValNetIPv4ConfigMethodAutomatic                 API_AVAILABLE(macos(10.6)) API_UNAVAILABLE(ios, tvos, watchos);
 #define kSCValNetIPv4ConfigMethodAutomatic kSCValNetIPv4ConfigMethodAutomatic
 
 /*!
   @const kSCValNetIPv4ConfigMethodBOOTP
  */
-extern const CFStringRef kSCValNetIPv4ConfigMethodBOOTP                     API_AVAILABLE(macos(10.1)) API_PROHIBITED(ios, tvos, watchos);
+extern const CFStringRef kSCValNetIPv4ConfigMethodBOOTP                     API_AVAILABLE(macos(10.1)) API_UNAVAILABLE(ios, tvos, watchos);
 #define kSCValNetIPv4ConfigMethodBOOTP kSCValNetIPv4ConfigMethodBOOTP
 
 /*!
   @const kSCValNetIPv4ConfigMethodDHCP
  */
-extern const CFStringRef kSCValNetIPv4ConfigMethodDHCP                      API_AVAILABLE(macos(10.1)) API_PROHIBITED(ios, tvos, watchos);
+extern const CFStringRef kSCValNetIPv4ConfigMethodDHCP                      API_AVAILABLE(macos(10.1)) API_UNAVAILABLE(ios, tvos, watchos);
 #define kSCValNetIPv4ConfigMethodDHCP kSCValNetIPv4ConfigMethodDHCP
 
 /*!
   @const kSCValNetIPv4ConfigMethodINFORM
  */
-extern const CFStringRef kSCValNetIPv4ConfigMethodINFORM                    API_AVAILABLE(macos(10.1)) API_PROHIBITED(ios, tvos, watchos);
+extern const CFStringRef kSCValNetIPv4ConfigMethodINFORM                    API_AVAILABLE(macos(10.1)) API_UNAVAILABLE(ios, tvos, watchos);
 #define kSCValNetIPv4ConfigMethodINFORM kSCValNetIPv4ConfigMethodINFORM
 
 /*!
   @const kSCValNetIPv4ConfigMethodLinkLocal
  */
-extern const CFStringRef kSCValNetIPv4ConfigMethodLinkLocal                 API_AVAILABLE(macos(10.2)) API_PROHIBITED(ios, tvos, watchos);
+extern const CFStringRef kSCValNetIPv4ConfigMethodLinkLocal                 API_AVAILABLE(macos(10.2)) API_UNAVAILABLE(ios, tvos, watchos);
 #define kSCValNetIPv4ConfigMethodLinkLocal kSCValNetIPv4ConfigMethodLinkLocal
 
 /*!
   @const kSCValNetIPv4ConfigMethodManual
  */
-extern const CFStringRef kSCValNetIPv4ConfigMethodManual                    API_AVAILABLE(macos(10.1)) API_PROHIBITED(ios, tvos, watchos);
+extern const CFStringRef kSCValNetIPv4ConfigMethodManual                    API_AVAILABLE(macos(10.1)) API_UNAVAILABLE(ios, tvos, watchos);
 #define kSCValNetIPv4ConfigMethodManual kSCValNetIPv4ConfigMethodManual
 
 /*!
   @const kSCValNetIPv4ConfigMethodPPP
  */
-extern const CFStringRef kSCValNetIPv4ConfigMethodPPP                       API_AVAILABLE(macos(10.1)) API_PROHIBITED(ios, tvos, watchos);
+extern const CFStringRef kSCValNetIPv4ConfigMethodPPP                       API_AVAILABLE(macos(10.1)) API_UNAVAILABLE(ios, tvos, watchos);
 #define kSCValNetIPv4ConfigMethodPPP kSCValNetIPv4ConfigMethodPPP
 
 /*!
@@ -1262,72 +1259,72 @@
   @const kSCPropNetIPv6Addresses
   @discussion Value is a CFArray[CFString]
  */
-extern const CFStringRef kSCPropNetIPv6Addresses                            API_AVAILABLE(macos(10.1)) API_PROHIBITED(ios, tvos, watchos);
+extern const CFStringRef kSCPropNetIPv6Addresses                            API_AVAILABLE(macos(10.1)) API_UNAVAILABLE(ios, tvos, watchos);
 #define kSCPropNetIPv6Addresses kSCPropNetIPv6Addresses
 
 /*!
   @const kSCPropNetIPv6ConfigMethod
   @discussion Value is a CFString
  */
-extern const CFStringRef kSCPropNetIPv6ConfigMethod                         API_AVAILABLE(macos(10.1)) API_PROHIBITED(ios, tvos, watchos);
+extern const CFStringRef kSCPropNetIPv6ConfigMethod                         API_AVAILABLE(macos(10.1)) API_UNAVAILABLE(ios, tvos, watchos);
 #define kSCPropNetIPv6ConfigMethod kSCPropNetIPv6ConfigMethod
 
 /*!
   @const kSCPropNetIPv6DestAddresses
   @discussion Value is a CFArray[CFString]
  */
-extern const CFStringRef kSCPropNetIPv6DestAddresses                        API_AVAILABLE(macos(10.3)) API_PROHIBITED(ios, tvos, watchos);
+extern const CFStringRef kSCPropNetIPv6DestAddresses                        API_AVAILABLE(macos(10.3)) API_UNAVAILABLE(ios, tvos, watchos);
 #define kSCPropNetIPv6DestAddresses kSCPropNetIPv6DestAddresses
 
 /*!
   @const kSCPropNetIPv6Flags
   @discussion Value is a CFNumber
  */
-extern const CFStringRef kSCPropNetIPv6Flags                                API_AVAILABLE(macos(10.3)) API_PROHIBITED(ios, tvos, watchos);
+extern const CFStringRef kSCPropNetIPv6Flags                                API_AVAILABLE(macos(10.3)) API_UNAVAILABLE(ios, tvos, watchos);
 #define kSCPropNetIPv6Flags kSCPropNetIPv6Flags
 
 /*!
   @const kSCPropNetIPv6PrefixLength
   @discussion Value is a CFArray[CFNumber]
  */
-extern const CFStringRef kSCPropNetIPv6PrefixLength                         API_AVAILABLE(macos(10.3)) API_PROHIBITED(ios, tvos, watchos);
+extern const CFStringRef kSCPropNetIPv6PrefixLength                         API_AVAILABLE(macos(10.3)) API_UNAVAILABLE(ios, tvos, watchos);
 #define kSCPropNetIPv6PrefixLength kSCPropNetIPv6PrefixLength
 
 /*!
   @const kSCPropNetIPv6Router
   @discussion Value is a CFString
  */
-extern const CFStringRef kSCPropNetIPv6Router                               API_AVAILABLE(macos(10.3)) API_PROHIBITED(ios, tvos, watchos);
+extern const CFStringRef kSCPropNetIPv6Router                               API_AVAILABLE(macos(10.3)) API_UNAVAILABLE(ios, tvos, watchos);
 #define kSCPropNetIPv6Router kSCPropNetIPv6Router
 
 /*!
   @const kSCValNetIPv6ConfigMethodAutomatic
  */
-extern const CFStringRef kSCValNetIPv6ConfigMethodAutomatic                 API_AVAILABLE(macos(10.3)) API_PROHIBITED(ios, tvos, watchos);
+extern const CFStringRef kSCValNetIPv6ConfigMethodAutomatic                 API_AVAILABLE(macos(10.3)) API_UNAVAILABLE(ios, tvos, watchos);
 #define kSCValNetIPv6ConfigMethodAutomatic kSCValNetIPv6ConfigMethodAutomatic
 
 /*!
   @const kSCValNetIPv6ConfigMethodLinkLocal
  */
-extern const CFStringRef kSCValNetIPv6ConfigMethodLinkLocal                 API_AVAILABLE(macos(10.7)) API_PROHIBITED(ios, tvos, watchos);
+extern const CFStringRef kSCValNetIPv6ConfigMethodLinkLocal                 API_AVAILABLE(macos(10.7)) API_UNAVAILABLE(ios, tvos, watchos);
 #define kSCValNetIPv6ConfigMethodLinkLocal kSCValNetIPv6ConfigMethodLinkLocal
 
 /*!
   @const kSCValNetIPv6ConfigMethodManual
  */
-extern const CFStringRef kSCValNetIPv6ConfigMethodManual                    API_AVAILABLE(macos(10.3)) API_PROHIBITED(ios, tvos, watchos);
+extern const CFStringRef kSCValNetIPv6ConfigMethodManual                    API_AVAILABLE(macos(10.3)) API_UNAVAILABLE(ios, tvos, watchos);
 #define kSCValNetIPv6ConfigMethodManual kSCValNetIPv6ConfigMethodManual
 
 /*!
   @const kSCValNetIPv6ConfigMethodRouterAdvertisement
  */
-extern const CFStringRef kSCValNetIPv6ConfigMethodRouterAdvertisement       API_AVAILABLE(macos(10.3)) API_PROHIBITED(ios, tvos, watchos);
+extern const CFStringRef kSCValNetIPv6ConfigMethodRouterAdvertisement       API_AVAILABLE(macos(10.3)) API_UNAVAILABLE(ios, tvos, watchos);
 #define kSCValNetIPv6ConfigMethodRouterAdvertisement kSCValNetIPv6ConfigMethodRouterAdvertisement
 
 /*!
   @const kSCValNetIPv6ConfigMethod6to4
  */
-extern const CFStringRef kSCValNetIPv6ConfigMethod6to4                      API_AVAILABLE(macos(10.3)) API_PROHIBITED(ios, tvos, watchos);
+extern const CFStringRef kSCValNetIPv6ConfigMethod6to4                      API_AVAILABLE(macos(10.3)) API_UNAVAILABLE(ios, tvos, watchos);
 #define kSCValNetIPv6ConfigMethod6to4 kSCValNetIPv6ConfigMethod6to4
 
 /*!
@@ -1338,7 +1335,7 @@
   @const kSCPropNet6to4Relay
   @discussion Value is a CFString
  */
-extern const CFStringRef kSCPropNet6to4Relay                                API_AVAILABLE(macos(10.3)) API_PROHIBITED(ios, tvos, watchos);
+extern const CFStringRef kSCPropNet6to4Relay                                API_AVAILABLE(macos(10.3)) API_UNAVAILABLE(ios, tvos, watchos);
 #define kSCPropNet6to4Relay kSCPropNet6to4Relay
 
 /*!
@@ -1349,14 +1346,14 @@
   @const kSCPropNetLinkActive
   @discussion Value is a CFBoolean
  */
-extern const CFStringRef kSCPropNetLinkActive                               API_AVAILABLE(macos(10.1)) API_PROHIBITED(ios, tvos, watchos);
+extern const CFStringRef kSCPropNetLinkActive                               API_AVAILABLE(macos(10.1)) API_UNAVAILABLE(ios, tvos, watchos);
 #define kSCPropNetLinkActive kSCPropNetLinkActive
 
 /*!
   @const kSCPropNetLinkDetaching
   @discussion Value is a CFBoolean
  */
-extern const CFStringRef kSCPropNetLinkDetaching                            API_AVAILABLE(macos(10.2)) API_PROHIBITED(ios, tvos, watchos);
+extern const CFStringRef kSCPropNetLinkDetaching                            API_AVAILABLE(macos(10.2)) API_UNAVAILABLE(ios, tvos, watchos);
 #define kSCPropNetLinkDetaching kSCPropNetLinkDetaching
 
 /*!
@@ -1367,151 +1364,151 @@
   @const kSCPropNetModemAccessPointName
   @discussion Value is a CFString
  */
-extern const CFStringRef kSCPropNetModemAccessPointName                     API_AVAILABLE(macos(10.5)) API_PROHIBITED(ios, tvos, watchos);
+extern const CFStringRef kSCPropNetModemAccessPointName                     API_AVAILABLE(macos(10.5)) API_UNAVAILABLE(ios, tvos, watchos);
 #define kSCPropNetModemAccessPointName kSCPropNetModemAccessPointName
 
 /*!
   @const kSCPropNetModemConnectionPersonality
   @discussion Value is a CFString
  */
-extern const CFStringRef kSCPropNetModemConnectionPersonality               API_AVAILABLE(macos(10.5)) API_PROHIBITED(ios, tvos, watchos);
+extern const CFStringRef kSCPropNetModemConnectionPersonality               API_AVAILABLE(macos(10.5)) API_UNAVAILABLE(ios, tvos, watchos);
 #define kSCPropNetModemConnectionPersonality kSCPropNetModemConnectionPersonality
 
 /*!
   @const kSCPropNetModemConnectionScript
   @discussion Value is a CFString
  */
-extern const CFStringRef kSCPropNetModemConnectionScript                    API_AVAILABLE(macos(10.1)) API_PROHIBITED(ios, tvos, watchos);
+extern const CFStringRef kSCPropNetModemConnectionScript                    API_AVAILABLE(macos(10.1)) API_UNAVAILABLE(ios, tvos, watchos);
 #define kSCPropNetModemConnectionScript kSCPropNetModemConnectionScript
 
 /*!
   @const kSCPropNetModemConnectSpeed
   @discussion Value is a CFNumber
  */
-extern const CFStringRef kSCPropNetModemConnectSpeed                        API_AVAILABLE(macos(10.2)) API_PROHIBITED(ios, tvos, watchos);
+extern const CFStringRef kSCPropNetModemConnectSpeed                        API_AVAILABLE(macos(10.2)) API_UNAVAILABLE(ios, tvos, watchos);
 #define kSCPropNetModemConnectSpeed kSCPropNetModemConnectSpeed
 
 /*!
   @const kSCPropNetModemDataCompression
   @discussion Value is a CFNumber (0 or 1)
  */
-extern const CFStringRef kSCPropNetModemDataCompression                     API_AVAILABLE(macos(10.1)) API_PROHIBITED(ios, tvos, watchos);
+extern const CFStringRef kSCPropNetModemDataCompression                     API_AVAILABLE(macos(10.1)) API_UNAVAILABLE(ios, tvos, watchos);
 #define kSCPropNetModemDataCompression kSCPropNetModemDataCompression
 
 /*!
   @const kSCPropNetModemDeviceContextID
   @discussion Value is a CFString
  */
-extern const CFStringRef kSCPropNetModemDeviceContextID                     API_AVAILABLE(macos(10.5)) API_PROHIBITED(ios, tvos, watchos);
+extern const CFStringRef kSCPropNetModemDeviceContextID                     API_AVAILABLE(macos(10.5)) API_UNAVAILABLE(ios, tvos, watchos);
 #define kSCPropNetModemDeviceContextID kSCPropNetModemDeviceContextID
 
 /*!
   @const kSCPropNetModemDeviceModel
   @discussion Value is a CFString
  */
-extern const CFStringRef kSCPropNetModemDeviceModel                         API_AVAILABLE(macos(10.5)) API_PROHIBITED(ios, tvos, watchos);
+extern const CFStringRef kSCPropNetModemDeviceModel                         API_AVAILABLE(macos(10.5)) API_UNAVAILABLE(ios, tvos, watchos);
 #define kSCPropNetModemDeviceModel kSCPropNetModemDeviceModel
 
 /*!
   @const kSCPropNetModemDeviceVendor
   @discussion Value is a CFString
  */
-extern const CFStringRef kSCPropNetModemDeviceVendor                        API_AVAILABLE(macos(10.5)) API_PROHIBITED(ios, tvos, watchos);
+extern const CFStringRef kSCPropNetModemDeviceVendor                        API_AVAILABLE(macos(10.5)) API_UNAVAILABLE(ios, tvos, watchos);
 #define kSCPropNetModemDeviceVendor kSCPropNetModemDeviceVendor
 
 /*!
   @const kSCPropNetModemDialMode
   @discussion Value is a CFString
  */
-extern const CFStringRef kSCPropNetModemDialMode                            API_AVAILABLE(macos(10.1)) API_PROHIBITED(ios, tvos, watchos);
+extern const CFStringRef kSCPropNetModemDialMode                            API_AVAILABLE(macos(10.1)) API_UNAVAILABLE(ios, tvos, watchos);
 #define kSCPropNetModemDialMode kSCPropNetModemDialMode
 
 /*!
   @const kSCPropNetModemErrorCorrection
   @discussion Value is a CFNumber (0 or 1)
  */
-extern const CFStringRef kSCPropNetModemErrorCorrection                     API_AVAILABLE(macos(10.1)) API_PROHIBITED(ios, tvos, watchos);
+extern const CFStringRef kSCPropNetModemErrorCorrection                     API_AVAILABLE(macos(10.1)) API_UNAVAILABLE(ios, tvos, watchos);
 #define kSCPropNetModemErrorCorrection kSCPropNetModemErrorCorrection
 
 /*!
   @const kSCPropNetModemHoldCallWaitingAudibleAlert
   @discussion Value is a CFNumber (0 or 1)
  */
-extern const CFStringRef kSCPropNetModemHoldCallWaitingAudibleAlert         API_AVAILABLE(macos(10.2)) API_PROHIBITED(ios, tvos, watchos);
+extern const CFStringRef kSCPropNetModemHoldCallWaitingAudibleAlert         API_AVAILABLE(macos(10.2)) API_UNAVAILABLE(ios, tvos, watchos);
 #define kSCPropNetModemHoldCallWaitingAudibleAlert kSCPropNetModemHoldCallWaitingAudibleAlert
 
 /*!
   @const kSCPropNetModemHoldDisconnectOnAnswer
   @discussion Value is a CFNumber (0 or 1)
  */
-extern const CFStringRef kSCPropNetModemHoldDisconnectOnAnswer              API_AVAILABLE(macos(10.2)) API_PROHIBITED(ios, tvos, watchos);
+extern const CFStringRef kSCPropNetModemHoldDisconnectOnAnswer              API_AVAILABLE(macos(10.2)) API_UNAVAILABLE(ios, tvos, watchos);
 #define kSCPropNetModemHoldDisconnectOnAnswer kSCPropNetModemHoldDisconnectOnAnswer
 
 /*!
   @const kSCPropNetModemHoldEnabled
   @discussion Value is a CFNumber (0 or 1)
  */
-extern const CFStringRef kSCPropNetModemHoldEnabled                         API_AVAILABLE(macos(10.2)) API_PROHIBITED(ios, tvos, watchos);
+extern const CFStringRef kSCPropNetModemHoldEnabled                         API_AVAILABLE(macos(10.2)) API_UNAVAILABLE(ios, tvos, watchos);
 #define kSCPropNetModemHoldEnabled kSCPropNetModemHoldEnabled
 
 /*!
   @const kSCPropNetModemHoldReminder
   @discussion Value is a CFNumber (0 or 1)
  */
-extern const CFStringRef kSCPropNetModemHoldReminder                        API_AVAILABLE(macos(10.2)) API_PROHIBITED(ios, tvos, watchos);
+extern const CFStringRef kSCPropNetModemHoldReminder                        API_AVAILABLE(macos(10.2)) API_UNAVAILABLE(ios, tvos, watchos);
 #define kSCPropNetModemHoldReminder kSCPropNetModemHoldReminder
 
 /*!
   @const kSCPropNetModemHoldReminderTime
   @discussion Value is a CFNumber
  */
-extern const CFStringRef kSCPropNetModemHoldReminderTime                    API_AVAILABLE(macos(10.2)) API_PROHIBITED(ios, tvos, watchos);
+extern const CFStringRef kSCPropNetModemHoldReminderTime                    API_AVAILABLE(macos(10.2)) API_UNAVAILABLE(ios, tvos, watchos);
 #define kSCPropNetModemHoldReminderTime kSCPropNetModemHoldReminderTime
 
 /*!
   @const kSCPropNetModemNote
   @discussion Value is a CFString
  */
-extern const CFStringRef kSCPropNetModemNote                                API_AVAILABLE(macos(10.2)) API_PROHIBITED(ios, tvos, watchos);
+extern const CFStringRef kSCPropNetModemNote                                API_AVAILABLE(macos(10.2)) API_UNAVAILABLE(ios, tvos, watchos);
 #define kSCPropNetModemNote kSCPropNetModemNote
 
 /*!
   @const kSCPropNetModemPulseDial
   @discussion Value is a CFNumber (0 or 1)
  */
-extern const CFStringRef kSCPropNetModemPulseDial                           API_AVAILABLE(macos(10.1)) API_PROHIBITED(ios, tvos, watchos);
+extern const CFStringRef kSCPropNetModemPulseDial                           API_AVAILABLE(macos(10.1)) API_UNAVAILABLE(ios, tvos, watchos);
 #define kSCPropNetModemPulseDial kSCPropNetModemPulseDial
 
 /*!
   @const kSCPropNetModemSpeaker
   @discussion Value is a CFNumber (0 or 1)
  */
-extern const CFStringRef kSCPropNetModemSpeaker                             API_AVAILABLE(macos(10.1)) API_PROHIBITED(ios, tvos, watchos);
+extern const CFStringRef kSCPropNetModemSpeaker                             API_AVAILABLE(macos(10.1)) API_UNAVAILABLE(ios, tvos, watchos);
 #define kSCPropNetModemSpeaker kSCPropNetModemSpeaker
 
 /*!
   @const kSCPropNetModemSpeed
   @discussion Value is a CFNumber
  */
-extern const CFStringRef kSCPropNetModemSpeed                               API_AVAILABLE(macos(10.1)) API_PROHIBITED(ios, tvos, watchos);
+extern const CFStringRef kSCPropNetModemSpeed                               API_AVAILABLE(macos(10.1)) API_UNAVAILABLE(ios, tvos, watchos);
 #define kSCPropNetModemSpeed kSCPropNetModemSpeed
 
 /*!
   @const kSCValNetModemDialModeIgnoreDialTone
  */
-extern const CFStringRef kSCValNetModemDialModeIgnoreDialTone               API_AVAILABLE(macos(10.1)) API_PROHIBITED(ios, tvos, watchos);
+extern const CFStringRef kSCValNetModemDialModeIgnoreDialTone               API_AVAILABLE(macos(10.1)) API_UNAVAILABLE(ios, tvos, watchos);
 #define kSCValNetModemDialModeIgnoreDialTone kSCValNetModemDialModeIgnoreDialTone
 
 /*!
   @const kSCValNetModemDialModeManual
  */
-extern const CFStringRef kSCValNetModemDialModeManual                       API_AVAILABLE(macos(10.1)) API_PROHIBITED(ios, tvos, watchos);
+extern const CFStringRef kSCValNetModemDialModeManual                       API_AVAILABLE(macos(10.1)) API_UNAVAILABLE(ios, tvos, watchos);
 #define kSCValNetModemDialModeManual kSCValNetModemDialModeManual
 
 /*!
   @const kSCValNetModemDialModeWaitForDialTone
  */
-extern const CFStringRef kSCValNetModemDialModeWaitForDialTone              API_AVAILABLE(macos(10.1)) API_PROHIBITED(ios, tvos, watchos);
+extern const CFStringRef kSCValNetModemDialModeWaitForDialTone              API_AVAILABLE(macos(10.1)) API_UNAVAILABLE(ios, tvos, watchos);
 #define kSCValNetModemDialModeWaitForDialTone kSCValNetModemDialModeWaitForDialTone
 
 /*!
@@ -1522,404 +1519,404 @@
   @const kSCPropNetPPPACSPEnabled
   @discussion Value is a CFNumber (0 or 1)
  */
-extern const CFStringRef kSCPropNetPPPACSPEnabled                           API_AVAILABLE(macos(10.3)) API_PROHIBITED(ios, tvos, watchos);
+extern const CFStringRef kSCPropNetPPPACSPEnabled                           API_AVAILABLE(macos(10.3)) API_UNAVAILABLE(ios, tvos, watchos);
 #define kSCPropNetPPPACSPEnabled kSCPropNetPPPACSPEnabled
 
 /*!
   @const kSCPropNetPPPConnectTime
   @discussion Value is a CFNumber
  */
-extern const CFStringRef kSCPropNetPPPConnectTime                           API_AVAILABLE(macos(10.2)) API_PROHIBITED(ios, tvos, watchos);
+extern const CFStringRef kSCPropNetPPPConnectTime                           API_AVAILABLE(macos(10.2)) API_UNAVAILABLE(ios, tvos, watchos);
 #define kSCPropNetPPPConnectTime kSCPropNetPPPConnectTime
 
 /*!
   @const kSCPropNetPPPDeviceLastCause
   @discussion Value is a CFNumber
  */
-extern const CFStringRef kSCPropNetPPPDeviceLastCause                       API_AVAILABLE(macos(10.2)) API_PROHIBITED(ios, tvos, watchos);
+extern const CFStringRef kSCPropNetPPPDeviceLastCause                       API_AVAILABLE(macos(10.2)) API_UNAVAILABLE(ios, tvos, watchos);
 #define kSCPropNetPPPDeviceLastCause kSCPropNetPPPDeviceLastCause
 
 /*!
   @const kSCPropNetPPPDialOnDemand
   @discussion Value is a CFNumber (0 or 1)
  */
-extern const CFStringRef kSCPropNetPPPDialOnDemand                          API_AVAILABLE(macos(10.1)) API_PROHIBITED(ios, tvos, watchos);
+extern const CFStringRef kSCPropNetPPPDialOnDemand                          API_AVAILABLE(macos(10.1)) API_UNAVAILABLE(ios, tvos, watchos);
 #define kSCPropNetPPPDialOnDemand kSCPropNetPPPDialOnDemand
 
 /*!
   @const kSCPropNetPPPDisconnectOnFastUserSwitch
   @discussion Value is a CFNumber (0 or 1)
  */
-extern const CFStringRef kSCPropNetPPPDisconnectOnFastUserSwitch            API_AVAILABLE(macos(10.4)) API_PROHIBITED(ios, tvos, watchos);
+extern const CFStringRef kSCPropNetPPPDisconnectOnFastUserSwitch            API_AVAILABLE(macos(10.4)) API_UNAVAILABLE(ios, tvos, watchos);
 #define kSCPropNetPPPDisconnectOnFastUserSwitch kSCPropNetPPPDisconnectOnFastUserSwitch
 
 /*!
   @const kSCPropNetPPPDisconnectOnIdle
   @discussion Value is a CFNumber (0 or 1)
  */
-extern const CFStringRef kSCPropNetPPPDisconnectOnIdle                      API_AVAILABLE(macos(10.1)) API_PROHIBITED(ios, tvos, watchos);
+extern const CFStringRef kSCPropNetPPPDisconnectOnIdle                      API_AVAILABLE(macos(10.1)) API_UNAVAILABLE(ios, tvos, watchos);
 #define kSCPropNetPPPDisconnectOnIdle kSCPropNetPPPDisconnectOnIdle
 
 /*!
   @const kSCPropNetPPPDisconnectOnIdleTimer
   @discussion Value is a CFNumber
  */
-extern const CFStringRef kSCPropNetPPPDisconnectOnIdleTimer                 API_AVAILABLE(macos(10.1)) API_PROHIBITED(ios, tvos, watchos);
+extern const CFStringRef kSCPropNetPPPDisconnectOnIdleTimer                 API_AVAILABLE(macos(10.1)) API_UNAVAILABLE(ios, tvos, watchos);
 #define kSCPropNetPPPDisconnectOnIdleTimer kSCPropNetPPPDisconnectOnIdleTimer
 
 /*!
   @const kSCPropNetPPPDisconnectOnLogout
   @discussion Value is a CFNumber (0 or 1)
  */
-extern const CFStringRef kSCPropNetPPPDisconnectOnLogout                    API_AVAILABLE(macos(10.1)) API_PROHIBITED(ios, tvos, watchos);
+extern const CFStringRef kSCPropNetPPPDisconnectOnLogout                    API_AVAILABLE(macos(10.1)) API_UNAVAILABLE(ios, tvos, watchos);
 #define kSCPropNetPPPDisconnectOnLogout kSCPropNetPPPDisconnectOnLogout
 
 /*!
   @const kSCPropNetPPPDisconnectOnSleep
   @discussion Value is a CFNumber (0 or 1)
  */
-extern const CFStringRef kSCPropNetPPPDisconnectOnSleep                     API_AVAILABLE(macos(10.2)) API_PROHIBITED(ios, tvos, watchos);
+extern const CFStringRef kSCPropNetPPPDisconnectOnSleep                     API_AVAILABLE(macos(10.2)) API_UNAVAILABLE(ios, tvos, watchos);
 #define kSCPropNetPPPDisconnectOnSleep kSCPropNetPPPDisconnectOnSleep
 
 /*!
   @const kSCPropNetPPPDisconnectTime
   @discussion Value is a CFNumber
  */
-extern const CFStringRef kSCPropNetPPPDisconnectTime                        API_AVAILABLE(macos(10.3)) API_PROHIBITED(ios, tvos, watchos);
+extern const CFStringRef kSCPropNetPPPDisconnectTime                        API_AVAILABLE(macos(10.3)) API_UNAVAILABLE(ios, tvos, watchos);
 #define kSCPropNetPPPDisconnectTime kSCPropNetPPPDisconnectTime
 
 /*!
   @const kSCPropNetPPPIdleReminderTimer
   @discussion Value is a CFNumber
  */
-extern const CFStringRef kSCPropNetPPPIdleReminderTimer                     API_AVAILABLE(macos(10.1)) API_PROHIBITED(ios, tvos, watchos);
+extern const CFStringRef kSCPropNetPPPIdleReminderTimer                     API_AVAILABLE(macos(10.1)) API_UNAVAILABLE(ios, tvos, watchos);
 #define kSCPropNetPPPIdleReminderTimer kSCPropNetPPPIdleReminderTimer
 
 /*!
   @const kSCPropNetPPPIdleReminder
   @discussion Value is a CFNumber (0 or 1)
  */
-extern const CFStringRef kSCPropNetPPPIdleReminder                          API_AVAILABLE(macos(10.1)) API_PROHIBITED(ios, tvos, watchos);
+extern const CFStringRef kSCPropNetPPPIdleReminder                          API_AVAILABLE(macos(10.1)) API_UNAVAILABLE(ios, tvos, watchos);
 #define kSCPropNetPPPIdleReminder kSCPropNetPPPIdleReminder
 
 /*!
   @const kSCPropNetPPPLastCause
   @discussion Value is a CFNumber
  */
-extern const CFStringRef kSCPropNetPPPLastCause                             API_AVAILABLE(macos(10.2)) API_PROHIBITED(ios, tvos, watchos);
+extern const CFStringRef kSCPropNetPPPLastCause                             API_AVAILABLE(macos(10.2)) API_UNAVAILABLE(ios, tvos, watchos);
 #define kSCPropNetPPPLastCause kSCPropNetPPPLastCause
 
 /*!
   @const kSCPropNetPPPLogfile
   @discussion Value is a CFString
  */
-extern const CFStringRef kSCPropNetPPPLogfile                               API_AVAILABLE(macos(10.1)) API_PROHIBITED(ios, tvos, watchos);
+extern const CFStringRef kSCPropNetPPPLogfile                               API_AVAILABLE(macos(10.1)) API_UNAVAILABLE(ios, tvos, watchos);
 #define kSCPropNetPPPLogfile kSCPropNetPPPLogfile
 
 /*!
   @const kSCPropNetPPPPlugins
   @discussion Value is a CFArray[CFString]
  */
-extern const CFStringRef kSCPropNetPPPPlugins                               API_AVAILABLE(macos(10.2)) API_PROHIBITED(ios, tvos, watchos);
+extern const CFStringRef kSCPropNetPPPPlugins                               API_AVAILABLE(macos(10.2)) API_UNAVAILABLE(ios, tvos, watchos);
 #define kSCPropNetPPPPlugins kSCPropNetPPPPlugins
 
 /*!
   @const kSCPropNetPPPRetryConnectTime
   @discussion Value is a CFNumber
  */
-extern const CFStringRef kSCPropNetPPPRetryConnectTime                      API_AVAILABLE(macos(10.3)) API_PROHIBITED(ios, tvos, watchos);
+extern const CFStringRef kSCPropNetPPPRetryConnectTime                      API_AVAILABLE(macos(10.3)) API_UNAVAILABLE(ios, tvos, watchos);
 #define kSCPropNetPPPRetryConnectTime kSCPropNetPPPRetryConnectTime
 
 /*!
   @const kSCPropNetPPPSessionTimer
   @discussion Value is a CFNumber
  */
-extern const CFStringRef kSCPropNetPPPSessionTimer                          API_AVAILABLE(macos(10.1)) API_PROHIBITED(ios, tvos, watchos);
+extern const CFStringRef kSCPropNetPPPSessionTimer                          API_AVAILABLE(macos(10.1)) API_UNAVAILABLE(ios, tvos, watchos);
 #define kSCPropNetPPPSessionTimer kSCPropNetPPPSessionTimer
 
 /*!
   @const kSCPropNetPPPStatus
   @discussion Value is a CFNumber
  */
-extern const CFStringRef kSCPropNetPPPStatus                                API_AVAILABLE(macos(10.2)) API_PROHIBITED(ios, tvos, watchos);
+extern const CFStringRef kSCPropNetPPPStatus                                API_AVAILABLE(macos(10.2)) API_UNAVAILABLE(ios, tvos, watchos);
 #define kSCPropNetPPPStatus kSCPropNetPPPStatus
 
 /*!
   @const kSCPropNetPPPUseSessionTimer
   @discussion Value is a CFNumber (0 or 1)
  */
-extern const CFStringRef kSCPropNetPPPUseSessionTimer                       API_AVAILABLE(macos(10.2)) API_PROHIBITED(ios, tvos, watchos);
+extern const CFStringRef kSCPropNetPPPUseSessionTimer                       API_AVAILABLE(macos(10.2)) API_UNAVAILABLE(ios, tvos, watchos);
 #define kSCPropNetPPPUseSessionTimer kSCPropNetPPPUseSessionTimer
 
 /*!
   @const kSCPropNetPPPVerboseLogging
   @discussion Value is a CFNumber (0 or 1)
  */
-extern const CFStringRef kSCPropNetPPPVerboseLogging                        API_AVAILABLE(macos(10.1)) API_PROHIBITED(ios, tvos, watchos);
+extern const CFStringRef kSCPropNetPPPVerboseLogging                        API_AVAILABLE(macos(10.1)) API_UNAVAILABLE(ios, tvos, watchos);
 #define kSCPropNetPPPVerboseLogging kSCPropNetPPPVerboseLogging
 
 /*!
   @const kSCPropNetPPPAuthEAPPlugins
   @discussion Value is a CFArray[CFString]
  */
-extern const CFStringRef kSCPropNetPPPAuthEAPPlugins                        API_AVAILABLE(macos(10.3)) API_PROHIBITED(ios, tvos, watchos);
+extern const CFStringRef kSCPropNetPPPAuthEAPPlugins                        API_AVAILABLE(macos(10.3)) API_UNAVAILABLE(ios, tvos, watchos);
 #define kSCPropNetPPPAuthEAPPlugins kSCPropNetPPPAuthEAPPlugins
 
 /*!
   @const kSCPropNetPPPAuthName
   @discussion Value is a CFString
  */
-extern const CFStringRef kSCPropNetPPPAuthName                              API_AVAILABLE(macos(10.1)) API_PROHIBITED(ios, tvos, watchos);
+extern const CFStringRef kSCPropNetPPPAuthName                              API_AVAILABLE(macos(10.1)) API_UNAVAILABLE(ios, tvos, watchos);
 #define kSCPropNetPPPAuthName kSCPropNetPPPAuthName
 
 /*!
   @const kSCPropNetPPPAuthPassword
   @discussion Value is a CFString
  */
-extern const CFStringRef kSCPropNetPPPAuthPassword                          API_AVAILABLE(macos(10.1)) API_PROHIBITED(ios, tvos, watchos);
+extern const CFStringRef kSCPropNetPPPAuthPassword                          API_AVAILABLE(macos(10.1)) API_UNAVAILABLE(ios, tvos, watchos);
 #define kSCPropNetPPPAuthPassword kSCPropNetPPPAuthPassword
 
 /*!
   @const kSCPropNetPPPAuthPasswordEncryption
   @discussion Value is a CFString
  */
-extern const CFStringRef kSCPropNetPPPAuthPasswordEncryption                API_AVAILABLE(macos(10.1)) API_PROHIBITED(ios, tvos, watchos);
+extern const CFStringRef kSCPropNetPPPAuthPasswordEncryption                API_AVAILABLE(macos(10.1)) API_UNAVAILABLE(ios, tvos, watchos);
 #define kSCPropNetPPPAuthPasswordEncryption kSCPropNetPPPAuthPasswordEncryption
 
 /*!
   @const kSCPropNetPPPAuthPrompt
   @discussion Value is a CFString
  */
-extern const CFStringRef kSCPropNetPPPAuthPrompt                            API_AVAILABLE(macos(10.3)) API_PROHIBITED(ios, tvos, watchos);
+extern const CFStringRef kSCPropNetPPPAuthPrompt                            API_AVAILABLE(macos(10.3)) API_UNAVAILABLE(ios, tvos, watchos);
 #define kSCPropNetPPPAuthPrompt kSCPropNetPPPAuthPrompt
 
 /*!
   @const kSCPropNetPPPAuthProtocol
   @discussion Value is a CFArray[CFString]
  */
-extern const CFStringRef kSCPropNetPPPAuthProtocol                          API_AVAILABLE(macos(10.1)) API_PROHIBITED(ios, tvos, watchos);
+extern const CFStringRef kSCPropNetPPPAuthProtocol                          API_AVAILABLE(macos(10.1)) API_UNAVAILABLE(ios, tvos, watchos);
 #define kSCPropNetPPPAuthProtocol kSCPropNetPPPAuthProtocol
 
 /*!
   @const kSCValNetPPPAuthPasswordEncryptionKeychain
  */
-extern const CFStringRef kSCValNetPPPAuthPasswordEncryptionKeychain         API_AVAILABLE(macos(10.3)) API_PROHIBITED(ios, tvos, watchos);
+extern const CFStringRef kSCValNetPPPAuthPasswordEncryptionKeychain         API_AVAILABLE(macos(10.3)) API_UNAVAILABLE(ios, tvos, watchos);
 #define kSCValNetPPPAuthPasswordEncryptionKeychain kSCValNetPPPAuthPasswordEncryptionKeychain
 
 /*!
   @const kSCValNetPPPAuthPasswordEncryptionToken
  */
-extern const CFStringRef kSCValNetPPPAuthPasswordEncryptionToken            API_AVAILABLE(macos(10.5)) API_PROHIBITED(ios, tvos, watchos);
+extern const CFStringRef kSCValNetPPPAuthPasswordEncryptionToken            API_AVAILABLE(macos(10.5)) API_UNAVAILABLE(ios, tvos, watchos);
 #define kSCValNetPPPAuthPasswordEncryptionToken kSCValNetPPPAuthPasswordEncryptionToken
 
 /*!
   @const kSCValNetPPPAuthPromptBefore
   @discussion Value is a CFString
  */
-extern const CFStringRef kSCValNetPPPAuthPromptBefore                       API_AVAILABLE(macos(10.3)) API_PROHIBITED(ios, tvos, watchos);
+extern const CFStringRef kSCValNetPPPAuthPromptBefore                       API_AVAILABLE(macos(10.3)) API_UNAVAILABLE(ios, tvos, watchos);
 #define kSCValNetPPPAuthPromptBefore kSCValNetPPPAuthPromptBefore
 
 /*!
   @const kSCValNetPPPAuthPromptAfter
   @discussion Value is a CFString
  */
-extern const CFStringRef kSCValNetPPPAuthPromptAfter                        API_AVAILABLE(macos(10.3)) API_PROHIBITED(ios, tvos, watchos);
+extern const CFStringRef kSCValNetPPPAuthPromptAfter                        API_AVAILABLE(macos(10.3)) API_UNAVAILABLE(ios, tvos, watchos);
 #define kSCValNetPPPAuthPromptAfter kSCValNetPPPAuthPromptAfter
 
 /*!
   @const kSCValNetPPPAuthProtocolCHAP
   @discussion Value is a CFString
  */
-extern const CFStringRef kSCValNetPPPAuthProtocolCHAP                       API_AVAILABLE(macos(10.1)) API_PROHIBITED(ios, tvos, watchos);
+extern const CFStringRef kSCValNetPPPAuthProtocolCHAP                       API_AVAILABLE(macos(10.1)) API_UNAVAILABLE(ios, tvos, watchos);
 #define kSCValNetPPPAuthProtocolCHAP kSCValNetPPPAuthProtocolCHAP
 
 /*!
   @const kSCValNetPPPAuthProtocolEAP
   @discussion Value is a CFString
  */
-extern const CFStringRef kSCValNetPPPAuthProtocolEAP                        API_AVAILABLE(macos(10.3)) API_PROHIBITED(ios, tvos, watchos);
+extern const CFStringRef kSCValNetPPPAuthProtocolEAP                        API_AVAILABLE(macos(10.3)) API_UNAVAILABLE(ios, tvos, watchos);
 #define kSCValNetPPPAuthProtocolEAP kSCValNetPPPAuthProtocolEAP
 
 /*!
   @const kSCValNetPPPAuthProtocolMSCHAP1
   @discussion Value is a CFString
  */
-extern const CFStringRef kSCValNetPPPAuthProtocolMSCHAP1                    API_AVAILABLE(macos(10.3)) API_PROHIBITED(ios, tvos, watchos);
+extern const CFStringRef kSCValNetPPPAuthProtocolMSCHAP1                    API_AVAILABLE(macos(10.3)) API_UNAVAILABLE(ios, tvos, watchos);
 #define kSCValNetPPPAuthProtocolMSCHAP1 kSCValNetPPPAuthProtocolMSCHAP1
 
 /*!
   @const kSCValNetPPPAuthProtocolMSCHAP2
   @discussion Value is a CFString
  */
-extern const CFStringRef kSCValNetPPPAuthProtocolMSCHAP2                    API_AVAILABLE(macos(10.3)) API_PROHIBITED(ios, tvos, watchos);
+extern const CFStringRef kSCValNetPPPAuthProtocolMSCHAP2                    API_AVAILABLE(macos(10.3)) API_UNAVAILABLE(ios, tvos, watchos);
 #define kSCValNetPPPAuthProtocolMSCHAP2 kSCValNetPPPAuthProtocolMSCHAP2
 
 /*!
   @const kSCValNetPPPAuthProtocolPAP
   @discussion Value is a CFString
  */
-extern const CFStringRef kSCValNetPPPAuthProtocolPAP                        API_AVAILABLE(macos(10.1)) API_PROHIBITED(ios, tvos, watchos);
+extern const CFStringRef kSCValNetPPPAuthProtocolPAP                        API_AVAILABLE(macos(10.1)) API_UNAVAILABLE(ios, tvos, watchos);
 #define kSCValNetPPPAuthProtocolPAP kSCValNetPPPAuthProtocolPAP
 
 /*!
   @const kSCPropNetPPPCommAlternateRemoteAddress
   @discussion Value is a CFString
  */
-extern const CFStringRef kSCPropNetPPPCommAlternateRemoteAddress            API_AVAILABLE(macos(10.1)) API_PROHIBITED(ios, tvos, watchos);
+extern const CFStringRef kSCPropNetPPPCommAlternateRemoteAddress            API_AVAILABLE(macos(10.1)) API_UNAVAILABLE(ios, tvos, watchos);
 #define kSCPropNetPPPCommAlternateRemoteAddress kSCPropNetPPPCommAlternateRemoteAddress
 
 /*!
   @const kSCPropNetPPPCommConnectDelay
   @discussion Value is a CFNumber
  */
-extern const CFStringRef kSCPropNetPPPCommConnectDelay                      API_AVAILABLE(macos(10.1)) API_PROHIBITED(ios, tvos, watchos);
+extern const CFStringRef kSCPropNetPPPCommConnectDelay                      API_AVAILABLE(macos(10.1)) API_UNAVAILABLE(ios, tvos, watchos);
 #define kSCPropNetPPPCommConnectDelay kSCPropNetPPPCommConnectDelay
 
 /*!
   @const kSCPropNetPPPCommDisplayTerminalWindow
   @discussion Value is a CFNumber (0 or 1)
  */
-extern const CFStringRef kSCPropNetPPPCommDisplayTerminalWindow             API_AVAILABLE(macos(10.1)) API_PROHIBITED(ios, tvos, watchos);
+extern const CFStringRef kSCPropNetPPPCommDisplayTerminalWindow             API_AVAILABLE(macos(10.1)) API_UNAVAILABLE(ios, tvos, watchos);
 #define kSCPropNetPPPCommDisplayTerminalWindow kSCPropNetPPPCommDisplayTerminalWindow
 
 /*!
   @const kSCPropNetPPPCommRedialCount
   @discussion Value is a CFNumber
  */
-extern const CFStringRef kSCPropNetPPPCommRedialCount                       API_AVAILABLE(macos(10.1)) API_PROHIBITED(ios, tvos, watchos);
+extern const CFStringRef kSCPropNetPPPCommRedialCount                       API_AVAILABLE(macos(10.1)) API_UNAVAILABLE(ios, tvos, watchos);
 #define kSCPropNetPPPCommRedialCount kSCPropNetPPPCommRedialCount
 
 /*!
   @const kSCPropNetPPPCommRedialEnabled
   @discussion Value is a CFNumber (0 or 1)
  */
-extern const CFStringRef kSCPropNetPPPCommRedialEnabled                     API_AVAILABLE(macos(10.1)) API_PROHIBITED(ios, tvos, watchos);
+extern const CFStringRef kSCPropNetPPPCommRedialEnabled                     API_AVAILABLE(macos(10.1)) API_UNAVAILABLE(ios, tvos, watchos);
 #define kSCPropNetPPPCommRedialEnabled kSCPropNetPPPCommRedialEnabled
 
 /*!
   @const kSCPropNetPPPCommRedialInterval
   @discussion Value is a CFNumber
  */
-extern const CFStringRef kSCPropNetPPPCommRedialInterval                    API_AVAILABLE(macos(10.1)) API_PROHIBITED(ios, tvos, watchos);
+extern const CFStringRef kSCPropNetPPPCommRedialInterval                    API_AVAILABLE(macos(10.1)) API_UNAVAILABLE(ios, tvos, watchos);
 #define kSCPropNetPPPCommRedialInterval kSCPropNetPPPCommRedialInterval
 
 /*!
   @const kSCPropNetPPPCommRemoteAddress
   @discussion Value is a CFString
  */
-extern const CFStringRef kSCPropNetPPPCommRemoteAddress                     API_AVAILABLE(macos(10.1)) API_PROHIBITED(ios, tvos, watchos);
+extern const CFStringRef kSCPropNetPPPCommRemoteAddress                     API_AVAILABLE(macos(10.1)) API_UNAVAILABLE(ios, tvos, watchos);
 #define kSCPropNetPPPCommRemoteAddress kSCPropNetPPPCommRemoteAddress
 
 /*!
   @const kSCPropNetPPPCommTerminalScript
   @discussion Value is a CFString
  */
-extern const CFStringRef kSCPropNetPPPCommTerminalScript                    API_AVAILABLE(macos(10.1)) API_PROHIBITED(ios, tvos, watchos);
+extern const CFStringRef kSCPropNetPPPCommTerminalScript                    API_AVAILABLE(macos(10.1)) API_UNAVAILABLE(ios, tvos, watchos);
 #define kSCPropNetPPPCommTerminalScript kSCPropNetPPPCommTerminalScript
 
 /*!
   @const kSCPropNetPPPCommUseTerminalScript
   @discussion Value is a CFNumber (0 or 1)
  */
-extern const CFStringRef kSCPropNetPPPCommUseTerminalScript                 API_AVAILABLE(macos(10.2)) API_PROHIBITED(ios, tvos, watchos);
+extern const CFStringRef kSCPropNetPPPCommUseTerminalScript                 API_AVAILABLE(macos(10.2)) API_UNAVAILABLE(ios, tvos, watchos);
 #define kSCPropNetPPPCommUseTerminalScript kSCPropNetPPPCommUseTerminalScript
 
 /*!
   @const kSCPropNetPPPCCPEnabled
   @discussion Value is a CFNumber (0 or 1)
  */
-extern const CFStringRef kSCPropNetPPPCCPEnabled                            API_AVAILABLE(macos(10.2)) API_PROHIBITED(ios, tvos, watchos);
+extern const CFStringRef kSCPropNetPPPCCPEnabled                            API_AVAILABLE(macos(10.2)) API_UNAVAILABLE(ios, tvos, watchos);
 #define kSCPropNetPPPCCPEnabled kSCPropNetPPPCCPEnabled
 
 /*!
   @const kSCPropNetPPPCCPMPPE40Enabled
   @discussion Value is a CFNumber (0 or 1)
  */
-extern const CFStringRef kSCPropNetPPPCCPMPPE40Enabled                      API_AVAILABLE(macos(10.4)) API_PROHIBITED(ios, tvos, watchos);
+extern const CFStringRef kSCPropNetPPPCCPMPPE40Enabled                      API_AVAILABLE(macos(10.4)) API_UNAVAILABLE(ios, tvos, watchos);
 #define kSCPropNetPPPCCPMPPE40Enabled kSCPropNetPPPCCPMPPE40Enabled
 
 /*!
   @const kSCPropNetPPPCCPMPPE128Enabled
   @discussion Value is a CFNumber (0 or 1)
  */
-extern const CFStringRef kSCPropNetPPPCCPMPPE128Enabled                     API_AVAILABLE(macos(10.4)) API_PROHIBITED(ios, tvos, watchos);
+extern const CFStringRef kSCPropNetPPPCCPMPPE128Enabled                     API_AVAILABLE(macos(10.4)) API_UNAVAILABLE(ios, tvos, watchos);
 #define kSCPropNetPPPCCPMPPE128Enabled kSCPropNetPPPCCPMPPE128Enabled
 
 /*!
   @const kSCPropNetPPPIPCPCompressionVJ
   @discussion Value is a CFNumber (0 or 1)
  */
-extern const CFStringRef kSCPropNetPPPIPCPCompressionVJ                     API_AVAILABLE(macos(10.1)) API_PROHIBITED(ios, tvos, watchos);
+extern const CFStringRef kSCPropNetPPPIPCPCompressionVJ                     API_AVAILABLE(macos(10.1)) API_UNAVAILABLE(ios, tvos, watchos);
 #define kSCPropNetPPPIPCPCompressionVJ kSCPropNetPPPIPCPCompressionVJ
 
 /*!
   @const kSCPropNetPPPIPCPUsePeerDNS
   @discussion Value is a CFNumber (0 or 1)
  */
-extern const CFStringRef kSCPropNetPPPIPCPUsePeerDNS                        API_AVAILABLE(macos(10.4)) API_PROHIBITED(ios, tvos, watchos);
+extern const CFStringRef kSCPropNetPPPIPCPUsePeerDNS                        API_AVAILABLE(macos(10.4)) API_UNAVAILABLE(ios, tvos, watchos);
 #define kSCPropNetPPPIPCPUsePeerDNS kSCPropNetPPPIPCPUsePeerDNS
 
 /*!
   @const kSCPropNetPPPLCPEchoEnabled
   @discussion Value is a CFNumber (0 or 1)
  */
-extern const CFStringRef kSCPropNetPPPLCPEchoEnabled                        API_AVAILABLE(macos(10.1)) API_PROHIBITED(ios, tvos, watchos);
+extern const CFStringRef kSCPropNetPPPLCPEchoEnabled                        API_AVAILABLE(macos(10.1)) API_UNAVAILABLE(ios, tvos, watchos);
 #define kSCPropNetPPPLCPEchoEnabled kSCPropNetPPPLCPEchoEnabled
 
 /*!
   @const kSCPropNetPPPLCPEchoFailure
   @discussion Value is a CFNumber
  */
-extern const CFStringRef kSCPropNetPPPLCPEchoFailure                        API_AVAILABLE(macos(10.1)) API_PROHIBITED(ios, tvos, watchos);
+extern const CFStringRef kSCPropNetPPPLCPEchoFailure                        API_AVAILABLE(macos(10.1)) API_UNAVAILABLE(ios, tvos, watchos);
 #define kSCPropNetPPPLCPEchoFailure kSCPropNetPPPLCPEchoFailure
 
 /*!
   @const kSCPropNetPPPLCPEchoInterval
   @discussion Value is a CFNumber
  */
-extern const CFStringRef kSCPropNetPPPLCPEchoInterval                       API_AVAILABLE(macos(10.1)) API_PROHIBITED(ios, tvos, watchos);
+extern const CFStringRef kSCPropNetPPPLCPEchoInterval                       API_AVAILABLE(macos(10.1)) API_UNAVAILABLE(ios, tvos, watchos);
 #define kSCPropNetPPPLCPEchoInterval kSCPropNetPPPLCPEchoInterval
 
 /*!
   @const kSCPropNetPPPLCPCompressionACField
   @discussion Value is a CFNumber (0 or 1)
  */
-extern const CFStringRef kSCPropNetPPPLCPCompressionACField                 API_AVAILABLE(macos(10.1)) API_PROHIBITED(ios, tvos, watchos);
+extern const CFStringRef kSCPropNetPPPLCPCompressionACField                 API_AVAILABLE(macos(10.1)) API_UNAVAILABLE(ios, tvos, watchos);
 #define kSCPropNetPPPLCPCompressionACField kSCPropNetPPPLCPCompressionACField
 
 /*!
   @const kSCPropNetPPPLCPCompressionPField
   @discussion Value is a CFNumber (0 or 1)
  */
-extern const CFStringRef kSCPropNetPPPLCPCompressionPField                  API_AVAILABLE(macos(10.1)) API_PROHIBITED(ios, tvos, watchos);
+extern const CFStringRef kSCPropNetPPPLCPCompressionPField                  API_AVAILABLE(macos(10.1)) API_UNAVAILABLE(ios, tvos, watchos);
 #define kSCPropNetPPPLCPCompressionPField kSCPropNetPPPLCPCompressionPField
 
 /*!
   @const kSCPropNetPPPLCPMRU
   @discussion Value is a CFNumber
  */
-extern const CFStringRef kSCPropNetPPPLCPMRU                                API_AVAILABLE(macos(10.1)) API_PROHIBITED(ios, tvos, watchos);
+extern const CFStringRef kSCPropNetPPPLCPMRU                                API_AVAILABLE(macos(10.1)) API_UNAVAILABLE(ios, tvos, watchos);
 #define kSCPropNetPPPLCPMRU kSCPropNetPPPLCPMRU
 
 /*!
   @const kSCPropNetPPPLCPMTU
   @discussion Value is a CFNumber
  */
-extern const CFStringRef kSCPropNetPPPLCPMTU                                API_AVAILABLE(macos(10.1)) API_PROHIBITED(ios, tvos, watchos);
+extern const CFStringRef kSCPropNetPPPLCPMTU                                API_AVAILABLE(macos(10.1)) API_UNAVAILABLE(ios, tvos, watchos);
 #define kSCPropNetPPPLCPMTU kSCPropNetPPPLCPMTU
 
 /*!
   @const kSCPropNetPPPLCPReceiveACCM
   @discussion Value is a CFNumber
  */
-extern const CFStringRef kSCPropNetPPPLCPReceiveACCM                        API_AVAILABLE(macos(10.1)) API_PROHIBITED(ios, tvos, watchos);
+extern const CFStringRef kSCPropNetPPPLCPReceiveACCM                        API_AVAILABLE(macos(10.1)) API_UNAVAILABLE(ios, tvos, watchos);
 #define kSCPropNetPPPLCPReceiveACCM kSCPropNetPPPLCPReceiveACCM
 
 /*!
   @const kSCPropNetPPPLCPTransmitACCM
   @discussion Value is a CFNumber
  */
-extern const CFStringRef kSCPropNetPPPLCPTransmitACCM                       API_AVAILABLE(macos(10.1)) API_PROHIBITED(ios, tvos, watchos);
+extern const CFStringRef kSCPropNetPPPLCPTransmitACCM                       API_AVAILABLE(macos(10.1)) API_UNAVAILABLE(ios, tvos, watchos);
 #define kSCPropNetPPPLCPTransmitACCM kSCPropNetPPPLCPTransmitACCM
 
 /*!
@@ -1938,39 +1935,39 @@
   @const kSCPropNetL2TPIPSecSharedSecret
   @discussion Value is a CFString
  */
-extern const CFStringRef kSCPropNetL2TPIPSecSharedSecret                    API_AVAILABLE(macos(10.3)) API_PROHIBITED(ios, tvos, watchos);
+extern const CFStringRef kSCPropNetL2TPIPSecSharedSecret                    API_AVAILABLE(macos(10.3)) API_UNAVAILABLE(ios, tvos, watchos);
 #define kSCPropNetL2TPIPSecSharedSecret kSCPropNetL2TPIPSecSharedSecret
 
 /*!
   @const kSCPropNetL2TPIPSecSharedSecretEncryption
   @discussion Value is a CFString
  */
-extern const CFStringRef kSCPropNetL2TPIPSecSharedSecretEncryption          API_AVAILABLE(macos(10.3)) API_PROHIBITED(ios, tvos, watchos);
+extern const CFStringRef kSCPropNetL2TPIPSecSharedSecretEncryption          API_AVAILABLE(macos(10.3)) API_UNAVAILABLE(ios, tvos, watchos);
 #define kSCPropNetL2TPIPSecSharedSecretEncryption kSCPropNetL2TPIPSecSharedSecretEncryption
 
 /*!
   @const kSCPropNetL2TPTransport
   @discussion Value is a CFString
  */
-extern const CFStringRef kSCPropNetL2TPTransport                            API_AVAILABLE(macos(10.3)) API_PROHIBITED(ios, tvos, watchos);
+extern const CFStringRef kSCPropNetL2TPTransport                            API_AVAILABLE(macos(10.3)) API_UNAVAILABLE(ios, tvos, watchos);
 #define kSCPropNetL2TPTransport kSCPropNetL2TPTransport
 
 /*!
   @const kSCValNetL2TPIPSecSharedSecretEncryptionKeychain
  */
-extern const CFStringRef kSCValNetL2TPIPSecSharedSecretEncryptionKeychain   API_AVAILABLE(macos(10.3)) API_PROHIBITED(ios, tvos, watchos);
+extern const CFStringRef kSCValNetL2TPIPSecSharedSecretEncryptionKeychain   API_AVAILABLE(macos(10.3)) API_UNAVAILABLE(ios, tvos, watchos);
 #define kSCValNetL2TPIPSecSharedSecretEncryptionKeychain kSCValNetL2TPIPSecSharedSecretEncryptionKeychain
 
 /*!
   @const kSCValNetL2TPTransportIP
  */
-extern const CFStringRef kSCValNetL2TPTransportIP                           API_AVAILABLE(macos(10.3)) API_PROHIBITED(ios, tvos, watchos);
+extern const CFStringRef kSCValNetL2TPTransportIP                           API_AVAILABLE(macos(10.3)) API_UNAVAILABLE(ios, tvos, watchos);
 #define kSCValNetL2TPTransportIP kSCValNetL2TPTransportIP
 
 /*!
   @const kSCValNetL2TPTransportIPSec
  */
-extern const CFStringRef kSCValNetL2TPTransportIPSec                        API_AVAILABLE(macos(10.3)) API_PROHIBITED(ios, tvos, watchos);
+extern const CFStringRef kSCValNetL2TPTransportIPSec                        API_AVAILABLE(macos(10.3)) API_UNAVAILABLE(ios, tvos, watchos);
 #define kSCValNetL2TPTransportIPSec kSCValNetL2TPTransportIPSec
 
 /*!
@@ -1981,175 +1978,175 @@
   @const kSCPropNetProxiesExceptionsList
   @discussion Value is a CFArray[CFString]
  */
-extern const CFStringRef kSCPropNetProxiesExceptionsList                    API_AVAILABLE(macos(10.1)) API_PROHIBITED(ios, tvos, watchos);
+extern const CFStringRef kSCPropNetProxiesExceptionsList                    API_AVAILABLE(macos(10.1)) API_UNAVAILABLE(ios, tvos, watchos);
 #define kSCPropNetProxiesExceptionsList kSCPropNetProxiesExceptionsList
 
 /*!
   @const kSCPropNetProxiesExcludeSimpleHostnames
   @discussion Value is a CFNumber (0 or 1)
  */
-extern const CFStringRef kSCPropNetProxiesExcludeSimpleHostnames            API_AVAILABLE(macos(10.4)) API_PROHIBITED(ios, tvos, watchos);
+extern const CFStringRef kSCPropNetProxiesExcludeSimpleHostnames            API_AVAILABLE(macos(10.4)) API_UNAVAILABLE(ios, tvos, watchos);
 #define kSCPropNetProxiesExcludeSimpleHostnames kSCPropNetProxiesExcludeSimpleHostnames
 
 /*!
   @const kSCPropNetProxiesFTPEnable
   @discussion Value is a CFNumber (0 or 1)
  */
-extern const CFStringRef kSCPropNetProxiesFTPEnable                         API_AVAILABLE(macos(10.1)) API_PROHIBITED(ios, tvos, watchos);
+extern const CFStringRef kSCPropNetProxiesFTPEnable                         API_AVAILABLE(macos(10.1)) API_UNAVAILABLE(ios, tvos, watchos);
 #define kSCPropNetProxiesFTPEnable kSCPropNetProxiesFTPEnable
 
 /*!
   @const kSCPropNetProxiesFTPPassive
   @discussion Value is a CFNumber (0 or 1)
  */
-extern const CFStringRef kSCPropNetProxiesFTPPassive                        API_AVAILABLE(macos(10.1)) API_PROHIBITED(ios, tvos, watchos);
+extern const CFStringRef kSCPropNetProxiesFTPPassive                        API_AVAILABLE(macos(10.1)) API_UNAVAILABLE(ios, tvos, watchos);
 #define kSCPropNetProxiesFTPPassive kSCPropNetProxiesFTPPassive
 
 /*!
   @const kSCPropNetProxiesFTPPort
   @discussion Value is a CFNumber
  */
-extern const CFStringRef kSCPropNetProxiesFTPPort                           API_AVAILABLE(macos(10.1)) API_PROHIBITED(ios, tvos, watchos);
+extern const CFStringRef kSCPropNetProxiesFTPPort                           API_AVAILABLE(macos(10.1)) API_UNAVAILABLE(ios, tvos, watchos);
 #define kSCPropNetProxiesFTPPort kSCPropNetProxiesFTPPort
 
 /*!
   @const kSCPropNetProxiesFTPProxy
   @discussion Value is a CFString
  */
-extern const CFStringRef kSCPropNetProxiesFTPProxy                          API_AVAILABLE(macos(10.1)) API_PROHIBITED(ios, tvos, watchos);
+extern const CFStringRef kSCPropNetProxiesFTPProxy                          API_AVAILABLE(macos(10.1)) API_UNAVAILABLE(ios, tvos, watchos);
 #define kSCPropNetProxiesFTPProxy kSCPropNetProxiesFTPProxy
 
 /*!
   @const kSCPropNetProxiesGopherEnable
   @discussion Value is a CFNumber (0 or 1)
  */
-extern const CFStringRef kSCPropNetProxiesGopherEnable                      API_AVAILABLE(macos(10.1)) API_PROHIBITED(ios, tvos, watchos);
+extern const CFStringRef kSCPropNetProxiesGopherEnable                      API_AVAILABLE(macos(10.1)) API_UNAVAILABLE(ios, tvos, watchos);
 #define kSCPropNetProxiesGopherEnable kSCPropNetProxiesGopherEnable
 
 /*!
   @const kSCPropNetProxiesGopherPort
   @discussion Value is a CFNumber
  */
-extern const CFStringRef kSCPropNetProxiesGopherPort                        API_AVAILABLE(macos(10.1)) API_PROHIBITED(ios, tvos, watchos);
+extern const CFStringRef kSCPropNetProxiesGopherPort                        API_AVAILABLE(macos(10.1)) API_UNAVAILABLE(ios, tvos, watchos);
 #define kSCPropNetProxiesGopherPort kSCPropNetProxiesGopherPort
 
 /*!
   @const kSCPropNetProxiesGopherProxy
   @discussion Value is a CFString
  */
-extern const CFStringRef kSCPropNetProxiesGopherProxy                       API_AVAILABLE(macos(10.1)) API_PROHIBITED(ios, tvos, watchos);
+extern const CFStringRef kSCPropNetProxiesGopherProxy                       API_AVAILABLE(macos(10.1)) API_UNAVAILABLE(ios, tvos, watchos);
 #define kSCPropNetProxiesGopherProxy kSCPropNetProxiesGopherProxy
 
 /*!
   @const kSCPropNetProxiesHTTPEnable
   @discussion Value is a CFNumber (0 or 1)
  */
-extern const CFStringRef kSCPropNetProxiesHTTPEnable                        API_AVAILABLE(macos(10.1)) API_PROHIBITED(ios, tvos, watchos);
+extern const CFStringRef kSCPropNetProxiesHTTPEnable                        API_AVAILABLE(macos(10.1)) API_UNAVAILABLE(ios, tvos, watchos);
 #define kSCPropNetProxiesHTTPEnable kSCPropNetProxiesHTTPEnable
 
 /*!
   @const kSCPropNetProxiesHTTPPort
   @discussion Value is a CFNumber
  */
-extern const CFStringRef kSCPropNetProxiesHTTPPort                          API_AVAILABLE(macos(10.1)) API_PROHIBITED(ios, tvos, watchos);
+extern const CFStringRef kSCPropNetProxiesHTTPPort                          API_AVAILABLE(macos(10.1)) API_UNAVAILABLE(ios, tvos, watchos);
 #define kSCPropNetProxiesHTTPPort kSCPropNetProxiesHTTPPort
 
 /*!
   @const kSCPropNetProxiesHTTPProxy
   @discussion Value is a CFString
  */
-extern const CFStringRef kSCPropNetProxiesHTTPProxy                         API_AVAILABLE(macos(10.1)) API_PROHIBITED(ios, tvos, watchos);
+extern const CFStringRef kSCPropNetProxiesHTTPProxy                         API_AVAILABLE(macos(10.1)) API_UNAVAILABLE(ios, tvos, watchos);
 #define kSCPropNetProxiesHTTPProxy kSCPropNetProxiesHTTPProxy
 
 /*!
   @const kSCPropNetProxiesHTTPSEnable
   @discussion Value is a CFNumber (0 or 1)
  */
-extern const CFStringRef kSCPropNetProxiesHTTPSEnable                       API_AVAILABLE(macos(10.1)) API_PROHIBITED(ios, tvos, watchos);
+extern const CFStringRef kSCPropNetProxiesHTTPSEnable                       API_AVAILABLE(macos(10.1)) API_UNAVAILABLE(ios, tvos, watchos);
 #define kSCPropNetProxiesHTTPSEnable kSCPropNetProxiesHTTPSEnable
 
 /*!
   @const kSCPropNetProxiesHTTPSPort
   @discussion Value is a CFNumber
  */
-extern const CFStringRef kSCPropNetProxiesHTTPSPort                         API_AVAILABLE(macos(10.1)) API_PROHIBITED(ios, tvos, watchos);
+extern const CFStringRef kSCPropNetProxiesHTTPSPort                         API_AVAILABLE(macos(10.1)) API_UNAVAILABLE(ios, tvos, watchos);
 #define kSCPropNetProxiesHTTPSPort kSCPropNetProxiesHTTPSPort
 
 /*!
   @const kSCPropNetProxiesHTTPSProxy
   @discussion Value is a CFString
  */
-extern const CFStringRef kSCPropNetProxiesHTTPSProxy                        API_AVAILABLE(macos(10.1)) API_PROHIBITED(ios, tvos, watchos);
+extern const CFStringRef kSCPropNetProxiesHTTPSProxy                        API_AVAILABLE(macos(10.1)) API_UNAVAILABLE(ios, tvos, watchos);
 #define kSCPropNetProxiesHTTPSProxy kSCPropNetProxiesHTTPSProxy
 
 /*!
   @const kSCPropNetProxiesRTSPEnable
   @discussion Value is a CFNumber (0 or 1)
  */
-extern const CFStringRef kSCPropNetProxiesRTSPEnable                        API_AVAILABLE(macos(10.1)) API_PROHIBITED(ios, tvos, watchos);
+extern const CFStringRef kSCPropNetProxiesRTSPEnable                        API_AVAILABLE(macos(10.1)) API_UNAVAILABLE(ios, tvos, watchos);
 #define kSCPropNetProxiesRTSPEnable kSCPropNetProxiesRTSPEnable
 
 /*!
   @const kSCPropNetProxiesRTSPPort
   @discussion Value is a CFNumber
  */
-extern const CFStringRef kSCPropNetProxiesRTSPPort                          API_AVAILABLE(macos(10.1)) API_PROHIBITED(ios, tvos, watchos);
+extern const CFStringRef kSCPropNetProxiesRTSPPort                          API_AVAILABLE(macos(10.1)) API_UNAVAILABLE(ios, tvos, watchos);
 #define kSCPropNetProxiesRTSPPort kSCPropNetProxiesRTSPPort
 
 /*!
   @const kSCPropNetProxiesRTSPProxy
   @discussion Value is a CFString
  */
-extern const CFStringRef kSCPropNetProxiesRTSPProxy                         API_AVAILABLE(macos(10.1)) API_PROHIBITED(ios, tvos, watchos);
+extern const CFStringRef kSCPropNetProxiesRTSPProxy                         API_AVAILABLE(macos(10.1)) API_UNAVAILABLE(ios, tvos, watchos);
 #define kSCPropNetProxiesRTSPProxy kSCPropNetProxiesRTSPProxy
 
 /*!
   @const kSCPropNetProxiesSOCKSEnable
   @discussion Value is a CFNumber (0 or 1)
  */
-extern const CFStringRef kSCPropNetProxiesSOCKSEnable                       API_AVAILABLE(macos(10.1)) API_PROHIBITED(ios, tvos, watchos);
+extern const CFStringRef kSCPropNetProxiesSOCKSEnable                       API_AVAILABLE(macos(10.1)) API_UNAVAILABLE(ios, tvos, watchos);
 #define kSCPropNetProxiesSOCKSEnable kSCPropNetProxiesSOCKSEnable
 
 /*!
   @const kSCPropNetProxiesSOCKSPort
   @discussion Value is a CFNumber
  */
-extern const CFStringRef kSCPropNetProxiesSOCKSPort                         API_AVAILABLE(macos(10.1)) API_PROHIBITED(ios, tvos, watchos);
+extern const CFStringRef kSCPropNetProxiesSOCKSPort                         API_AVAILABLE(macos(10.1)) API_UNAVAILABLE(ios, tvos, watchos);
 #define kSCPropNetProxiesSOCKSPort kSCPropNetProxiesSOCKSPort
 
 /*!
   @const kSCPropNetProxiesSOCKSProxy
   @discussion Value is a CFString
  */
-extern const CFStringRef kSCPropNetProxiesSOCKSProxy                        API_AVAILABLE(macos(10.1)) API_PROHIBITED(ios, tvos, watchos);
+extern const CFStringRef kSCPropNetProxiesSOCKSProxy                        API_AVAILABLE(macos(10.1)) API_UNAVAILABLE(ios, tvos, watchos);
 #define kSCPropNetProxiesSOCKSProxy kSCPropNetProxiesSOCKSProxy
 
 /*!
   @const kSCPropNetProxiesProxyAutoConfigEnable
   @discussion Value is a CFNumber (0 or 1)
  */
-extern const CFStringRef kSCPropNetProxiesProxyAutoConfigEnable             API_AVAILABLE(macos(10.4)) API_PROHIBITED(ios, tvos, watchos);
+extern const CFStringRef kSCPropNetProxiesProxyAutoConfigEnable             API_AVAILABLE(macos(10.4)) API_UNAVAILABLE(ios, tvos, watchos);
 #define kSCPropNetProxiesProxyAutoConfigEnable kSCPropNetProxiesProxyAutoConfigEnable
 
 /*!
   @const kSCPropNetProxiesProxyAutoConfigJavaScript
   @discussion Value is a CFString
  */
-extern const CFStringRef kSCPropNetProxiesProxyAutoConfigJavaScript         API_AVAILABLE(macos(10.7)) API_PROHIBITED(ios, tvos, watchos);
+extern const CFStringRef kSCPropNetProxiesProxyAutoConfigJavaScript         API_AVAILABLE(macos(10.7)) API_UNAVAILABLE(ios, tvos, watchos);
 #define kSCPropNetProxiesProxyAutoConfigJavaScript kSCPropNetProxiesProxyAutoConfigJavaScript
 
 /*!
   @const kSCPropNetProxiesProxyAutoConfigURLString
   @discussion Value is a CFString
  */
-extern const CFStringRef kSCPropNetProxiesProxyAutoConfigURLString          API_AVAILABLE(macos(10.4)) API_PROHIBITED(ios, tvos, watchos);
+extern const CFStringRef kSCPropNetProxiesProxyAutoConfigURLString          API_AVAILABLE(macos(10.4)) API_UNAVAILABLE(ios, tvos, watchos);
 #define kSCPropNetProxiesProxyAutoConfigURLString kSCPropNetProxiesProxyAutoConfigURLString
 
 /*!
   @const kSCPropNetProxiesProxyAutoDiscoveryEnable
   @discussion Value is a CFNumber (0 or 1)
  */
-extern const CFStringRef kSCPropNetProxiesProxyAutoDiscoveryEnable          API_AVAILABLE(macos(10.4)) API_PROHIBITED(ios, tvos, watchos);
+extern const CFStringRef kSCPropNetProxiesProxyAutoDiscoveryEnable          API_AVAILABLE(macos(10.4)) API_UNAVAILABLE(ios, tvos, watchos);
 #define kSCPropNetProxiesProxyAutoDiscoveryEnable kSCPropNetProxiesProxyAutoDiscoveryEnable
 
 /*!
@@ -2233,14 +2230,14 @@
   @const kSCPropSystemComputerName
   @discussion Value is a CFString
  */
-extern const CFStringRef kSCPropSystemComputerName                          API_AVAILABLE(macos(10.1)) API_PROHIBITED(ios, tvos, watchos);
+extern const CFStringRef kSCPropSystemComputerName                          API_AVAILABLE(macos(10.1)) API_UNAVAILABLE(ios, tvos, watchos);
 #define kSCPropSystemComputerName kSCPropSystemComputerName
 
 /*!
   @const kSCPropSystemComputerNameEncoding
   @discussion Value is a CFNumber
  */
-extern const CFStringRef kSCPropSystemComputerNameEncoding                  API_AVAILABLE(macos(10.1)) API_PROHIBITED(ios, tvos, watchos);
+extern const CFStringRef kSCPropSystemComputerNameEncoding                  API_AVAILABLE(macos(10.1)) API_UNAVAILABLE(ios, tvos, watchos);
 #define kSCPropSystemComputerNameEncoding kSCPropSystemComputerNameEncoding
 
 /*!
@@ -2250,31 +2247,31 @@
 /*!
   @const kSCDynamicStoreDomainFile
  */
-extern const CFStringRef kSCDynamicStoreDomainFile                          API_AVAILABLE(macos(10.1)) API_PROHIBITED(ios, tvos, watchos);
+extern const CFStringRef kSCDynamicStoreDomainFile                          API_AVAILABLE(macos(10.1)) API_UNAVAILABLE(ios, tvos, watchos);
 #define kSCDynamicStoreDomainFile kSCDynamicStoreDomainFile
 
 /*!
   @const kSCDynamicStoreDomainPlugin
  */
-extern const CFStringRef kSCDynamicStoreDomainPlugin                        API_AVAILABLE(macos(10.1)) API_PROHIBITED(ios, tvos, watchos);
+extern const CFStringRef kSCDynamicStoreDomainPlugin                        API_AVAILABLE(macos(10.1)) API_UNAVAILABLE(ios, tvos, watchos);
 #define kSCDynamicStoreDomainPlugin kSCDynamicStoreDomainPlugin
 
 /*!
   @const kSCDynamicStoreDomainSetup
  */
-extern const CFStringRef kSCDynamicStoreDomainSetup                         API_AVAILABLE(macos(10.1)) API_PROHIBITED(ios, tvos, watchos);
+extern const CFStringRef kSCDynamicStoreDomainSetup                         API_AVAILABLE(macos(10.1)) API_UNAVAILABLE(ios, tvos, watchos);
 #define kSCDynamicStoreDomainSetup kSCDynamicStoreDomainSetup
 
 /*!
   @const kSCDynamicStoreDomainState
  */
-extern const CFStringRef kSCDynamicStoreDomainState                         API_AVAILABLE(macos(10.1)) API_PROHIBITED(ios, tvos, watchos);
+extern const CFStringRef kSCDynamicStoreDomainState                         API_AVAILABLE(macos(10.1)) API_UNAVAILABLE(ios, tvos, watchos);
 #define kSCDynamicStoreDomainState kSCDynamicStoreDomainState
 
 /*!
   @const kSCDynamicStoreDomainPrefs
  */
-extern const CFStringRef kSCDynamicStoreDomainPrefs                         API_AVAILABLE(macos(10.1)) API_PROHIBITED(ios, tvos, watchos);
+extern const CFStringRef kSCDynamicStoreDomainPrefs                         API_AVAILABLE(macos(10.1)) API_UNAVAILABLE(ios, tvos, watchos);
 #define kSCDynamicStoreDomainPrefs kSCDynamicStoreDomainPrefs
 
 /*!
@@ -2285,13 +2282,13 @@
   @const kSCDynamicStorePropSetupCurrentSet
   @discussion Value is a CFString
  */
-extern const CFStringRef kSCDynamicStorePropSetupCurrentSet                 API_AVAILABLE(macos(10.1)) API_PROHIBITED(ios, tvos, watchos);
+extern const CFStringRef kSCDynamicStorePropSetupCurrentSet                 API_AVAILABLE(macos(10.1)) API_UNAVAILABLE(ios, tvos, watchos);
 #define kSCDynamicStorePropSetupCurrentSet kSCDynamicStorePropSetupCurrentSet
 
 /*!
   @const kSCDynamicStorePropSetupLastUpdated
  */
-extern const CFStringRef kSCDynamicStorePropSetupLastUpdated                API_AVAILABLE(macos(10.1)) API_PROHIBITED(ios, tvos, watchos);
+extern const CFStringRef kSCDynamicStorePropSetupLastUpdated                API_AVAILABLE(macos(10.1)) API_UNAVAILABLE(ios, tvos, watchos);
 #define kSCDynamicStorePropSetupLastUpdated kSCDynamicStorePropSetupLastUpdated
 
 /*!
@@ -2302,28 +2299,28 @@
   @const kSCDynamicStorePropNetInterfaces
   @discussion Value is a CFArray[CFString]
  */
-extern const CFStringRef kSCDynamicStorePropNetInterfaces                   API_AVAILABLE(macos(10.1)) API_PROHIBITED(ios, tvos, watchos);
+extern const CFStringRef kSCDynamicStorePropNetInterfaces                   API_AVAILABLE(macos(10.1)) API_UNAVAILABLE(ios, tvos, watchos);
 #define kSCDynamicStorePropNetInterfaces kSCDynamicStorePropNetInterfaces
 
 /*!
   @const kSCDynamicStorePropNetPrimaryInterface
   @discussion Value is a CFString
  */
-extern const CFStringRef kSCDynamicStorePropNetPrimaryInterface             API_AVAILABLE(macos(10.1)) API_PROHIBITED(ios, tvos, watchos);
+extern const CFStringRef kSCDynamicStorePropNetPrimaryInterface             API_AVAILABLE(macos(10.1)) API_UNAVAILABLE(ios, tvos, watchos);
 #define kSCDynamicStorePropNetPrimaryInterface kSCDynamicStorePropNetPrimaryInterface
 
 /*!
   @const kSCDynamicStorePropNetPrimaryService
   @discussion Value is a CFString
  */
-extern const CFStringRef kSCDynamicStorePropNetPrimaryService               API_AVAILABLE(macos(10.1)) API_PROHIBITED(ios, tvos, watchos);
+extern const CFStringRef kSCDynamicStorePropNetPrimaryService               API_AVAILABLE(macos(10.1)) API_UNAVAILABLE(ios, tvos, watchos);
 #define kSCDynamicStorePropNetPrimaryService kSCDynamicStorePropNetPrimaryService
 
 /*!
   @const kSCDynamicStorePropNetServiceIDs
   @discussion Value is a CFArray[CFString]
  */
-extern const CFStringRef kSCDynamicStorePropNetServiceIDs                   API_AVAILABLE(macos(10.1)) API_PROHIBITED(ios, tvos, watchos);
+extern const CFStringRef kSCDynamicStorePropNetServiceIDs                   API_AVAILABLE(macos(10.1)) API_UNAVAILABLE(ios, tvos, watchos);
 #define kSCDynamicStorePropNetServiceIDs kSCDynamicStorePropNetServiceIDs
 
 /*!
@@ -2349,5 +2346,4 @@
 
 CF_ASSUME_NONNULL_END
 
-#endif	// __has_include(<SystemConfiguration/_SCSchemaDefinitions.h>)
 #endif	/* _SCSCHEMADEFINITIONS_H */
diff -ruN /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/SystemConfiguration.framework/Headers/SystemConfiguration.h /Applications/Xcode10-beta4.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/SystemConfiguration.framework/Headers/SystemConfiguration.h
--- /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/SystemConfiguration.framework/Headers/SystemConfiguration.h	2018-06-29 16:31:31.000000000 +0200
+++ /Applications/Xcode10-beta4.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/SystemConfiguration.framework/Headers/SystemConfiguration.h	2018-07-12 11:48:51.000000000 +0200
@@ -22,9 +22,6 @@
  */
 
 #ifndef _SYSTEMCONFIGURATION_H
-#if	__has_include(<SystemConfiguration/_SystemConfiguration.h>)
-#include <SystemConfiguration/_SystemConfiguration.h>
-#else	// __has_include(<SystemConfiguration/_SystemConfiguration.h>)
 #define _SYSTEMCONFIGURATION_H
 
 #include <os/availability.h>
@@ -110,9 +107,13 @@
 	 * SCNetworkConnection error codes
 	 */
 	kSCStatusConnectionNoService
-		API_AVAILABLE(macos(6.0)) API_PROHIBITED(ios, tvos, watchos)	= 5001,	/* Network service for connection not available */
+		API_AVAILABLE(macos(6.0))
+		API_UNAVAILABLE(ios, tvos, watchos)
+						= 5001,	/* Network service for connection not available */
 	kSCStatusConnectionIgnore
-		API_AVAILABLE(macos(9.0)) API_PROHIBITED(ios, tvos, watchos)	= 5002, /* Network connection information not available at this time */
+		API_AVAILABLE(macos(9.0))
+		API_UNAVAILABLE(ios, tvos, watchos)
+						= 5002, /* Network connection information not available at this time */
 };
 
 
@@ -179,5 +180,4 @@
 CF_ASSUME_NONNULL_END
 CF_IMPLICIT_BRIDGING_DISABLED
 
-#endif	// __has_include(<SystemConfiguration/_SystemConfiguration.h>)
 #endif	/* _SYSTEMCONFIGURATION_H */

```