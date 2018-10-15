#CoreTelephony.framework

``` diff
diff -ruN /Applications/Xcode101-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreTelephony.framework/Headers/CTTelephonyNetworkInfo.h /Applications/Xcode101-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreTelephony.framework/Headers/CTTelephonyNetworkInfo.h
--- /Applications/Xcode101-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreTelephony.framework/Headers/CTTelephonyNetworkInfo.h	2018-09-28 12:06:09.000000000 -0400
+++ /Applications/Xcode101-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreTelephony.framework/Headers/CTTelephonyNetworkInfo.h	2018-10-10 22:38:35.000000000 -0400
@@ -32,7 +32,6 @@
 CORETELEPHONY_EXTERN NSString * const CTRadioAccessTechnologyDidChangeNotification __OSX_AVAILABLE_BUT_DEPRECATED_MSG(__MAC_NA, __MAC_NA,
     __IPHONE_7_0, __IPHONE_12_0, "Replaced by CTServiceRadioAccessTechnologyDidChangeNotification");
 
-
 /*
  * Radio Access Technology values
  */
@@ -59,7 +58,6 @@
 CORETELEPHONY_CLASS_AVAILABLE(4_0)
 @interface CTTelephonyNetworkInfo : NSObject
 
-
 /*
  * serviceSubscriberCellularProviders
  *
@@ -77,7 +75,7 @@
  *   home cellular service provider for the service.
  */
 @property(readonly, retain, nullable) CTCarrier *subscriberCellularProvider __OSX_AVAILABLE_BUT_DEPRECATED_MSG(__MAC_NA, __MAC_NA, __IPHONE_4_0, __IPHONE_12_0,
-	"Replaced by serviceSubscriberCellularProviders");
+    "Replaced by serviceSubscriberCellularProviders");
 
 /*
  * serviceSubscriberCellularProvidersDidUpdateNotifier
@@ -102,7 +100,7 @@
  *   updated information.
  */
 @property(nonatomic, copy, nullable) void (^subscriberCellularProviderDidUpdateNotifier)(CTCarrier*) __OSX_AVAILABLE_BUT_DEPRECATED_MSG(__MAC_NA, __MAC_NA, __IPHONE_4_0, __IPHONE_12_0,
-	"Replaced by serviceSubscriberCellularProvidersDidUpdateNotifier");
+    "Replaced by serviceSubscriberCellularProvidersDidUpdateNotifier");
 
 /*
  * serviceCurrentRadioAccessTechnology
@@ -121,8 +119,7 @@
  *   if the device is not registered on any network.
  */
 @property (nonatomic, readonly, retain, nullable) NSString* currentRadioAccessTechnology __OSX_AVAILABLE_BUT_DEPRECATED_MSG(__MAC_NA, __MAC_NA, __IPHONE_7_0, __IPHONE_12_0,
-	"Replaced by serviceCurrentRadioAccessTechnology");
-
+    "Replaced by serviceCurrentRadioAccessTechnology");
 
 @end
 

```