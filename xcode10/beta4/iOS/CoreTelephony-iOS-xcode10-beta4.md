#CoreTelephony.framework

``` diff
diff -ruN /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreTelephony.framework/Headers/CTTelephonyNetworkInfo.h /Applications/Xcode10-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreTelephony.framework/Headers/CTTelephonyNetworkInfo.h
--- /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreTelephony.framework/Headers/CTTelephonyNetworkInfo.h	2018-06-29 16:30:39.000000000 +0200
+++ /Applications/Xcode10-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreTelephony.framework/Headers/CTTelephonyNetworkInfo.h	2018-07-12 11:48:36.000000000 +0200
@@ -11,6 +11,7 @@
 
 NS_ASSUME_NONNULL_BEGIN
 
+
 /*
  * CTRadioAccessTechnologyDataTechnologyDidChangeNotification
  *
@@ -19,6 +20,7 @@
  */
 CORETELEPHONY_EXTERN NSString * const CTRadioAccessTechnologyDidChangeNotification __OSX_AVAILABLE_STARTING(__MAC_NA,__IPHONE_7_0);
 
+
 /*
  * Radio Access Technology values
  */
@@ -45,6 +47,7 @@
 CORETELEPHONY_CLASS_AVAILABLE(4_0)
 @interface CTTelephonyNetworkInfo : NSObject
 
+
 /*
  * subscriberCellularProvider
  *
@@ -74,6 +77,7 @@
  */
 @property (nonatomic, readonly, retain, nullable) NSString* currentRadioAccessTechnology __OSX_AVAILABLE_STARTING(__MAC_NA,__IPHONE_7_0);
 
+
 @end
 
 NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreTelephony.framework/Headers/CoreTelephonyDefines.h /Applications/Xcode10-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreTelephony.framework/Headers/CoreTelephonyDefines.h
--- /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreTelephony.framework/Headers/CoreTelephonyDefines.h	2018-06-29 16:30:39.000000000 +0200
+++ /Applications/Xcode10-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreTelephony.framework/Headers/CoreTelephonyDefines.h	2018-07-12 11:48:36.000000000 +0200
@@ -20,10 +20,10 @@
 #define CORETELEPHONY_CLASS_AVAILABLE(_iphoneIntro) __attribute__((visibility("default"))) NS_CLASS_AVAILABLE(NA, _iphoneIntro)
 #define CORETELEPHONY_CLASS_DEPRECATED(_introOS, _deprecatedOS, _msg) __attribute__((visibility("default"))) NS_CLASS_DEPRECATED_IOS(_introOS, _deprecatedOS, _msg)
 
-#include <Availability.h> // Must include this header before attempting to check and define API_PROHIBITED
+#include <Availability.h> // Must include this header before attempting to check and define SPI_AVAILABLE
 
-#ifndef API_PROHIBITED
-#define API_PROHIBITED(x) API_AVAILABLE(x(10.13))
+#ifndef SPI_AVAILABLE
+#define SPI_AVAILABLE(...) API_AVAILABLE(macos(10.13))
 #endif
 
 #include <CoreFoundation/CoreFoundation.h>	// need this for SInt32

```