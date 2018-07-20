#HealthKit.framework
https://github.com/xamarin/xamarin-macios/pull/4480

``` diff
diff -ruN /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/HealthKit.framework/Headers/HKHealthStore.h /Applications/Xcode10-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/HealthKit.framework/Headers/HKHealthStore.h
--- /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/HealthKit.framework/Headers/HKHealthStore.h	2018-06-29 18:41:56.000000000 +0200
+++ /Applications/Xcode10-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/HealthKit.framework/Headers/HKHealthStore.h	2018-07-12 11:49:14.000000000 +0200
@@ -43,6 +43,16 @@
 + (BOOL)isHealthDataAvailable;
 
 /*!
+ @method        supportsHealthRecords
+ @abstract      Returns YES if the Health Records feature is available.
+ @discussion    The Health Records feature is not available in all regions but may be present in unsupported regions
+                if accounts have already been configured. This can change as accounts are modified during device
+                restore or synchronization.
+                Call supportsHealthRecords before attempting to request authorization for any clinical types.
+ */
+- (BOOL)supportsHealthRecords API_AVAILABLE(ios(12.0)) __WATCHOS_PROHIBITED;
+
+/*!
  @method        authorizationStatusForType:
  @abstract      Returns the application's authorization status for the given object type.
  */

```