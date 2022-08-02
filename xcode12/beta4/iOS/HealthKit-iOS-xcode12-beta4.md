#HealthKit.framework
https://github.com/xamarin/xamarin-macios/pull/9283

``` diff
diff -ruN /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/HealthKit.framework/Headers/HKDefines.h /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/HealthKit.framework/Headers/HKDefines.h
--- /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/HealthKit.framework/Headers/HKDefines.h	2020-07-17 15:49:12.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/HealthKit.framework/Headers/HKDefines.h	2020-07-31 13:10:23.000000000 -0400
@@ -33,6 +33,8 @@
  @constant  HKErrorUserExitedWorkoutSession     User exited the application while a workout session was running.
  @constant  HKErrorRequiredAuthorizationDenied  The user has not granted the application authorization to access
                                                 required data types.
+ @constant  HKErrorNoData                       No data is available for the requested query and predicate, and so the
+                                                query's result could not be meaningfully computed.
  */
 typedef NS_ENUM(NSInteger, HKErrorCode) {
     HKNoError = 0,
@@ -46,6 +48,7 @@
     HKErrorAnotherWorkoutSessionStarted     API_AVAILABLE(ios(9.0), watchos(2.0)),
     HKErrorUserExitedWorkoutSession         API_AVAILABLE(ios(9.0), watchos(2.0)),
     HKErrorRequiredAuthorizationDenied      API_AVAILABLE(ios(12.0), watchos(5.0)),
+    HKErrorNoData                           API_AVAILABLE(ios(14.0), watchos(7.0)),
 } API_AVAILABLE(ios(8.0), watchos(2.0));
 
 /*!

```