#CoreTelephony.framework
https://github.com/dotnet/macios/pull/26160

``` diff
diff -ruN /Applications/Xcode_27.0.0-beta.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreTelephony.framework/Headers/CTCellularPlanStatus.h /Applications/Xcode_27.0.0-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreTelephony.framework/Headers/CTCellularPlanStatus.h
--- /Applications/Xcode_27.0.0-beta.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreTelephony.framework/Headers/CTCellularPlanStatus.h	2026-06-05 00:41:56
+++ /Applications/Xcode_27.0.0-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreTelephony.framework/Headers/CTCellularPlanStatus.h	2026-06-13 08:34:09
@@ -12,11 +12,42 @@
 
 NS_ASSUME_NONNULL_BEGIN
 
+NS_SWIFT_NAME(CTCellularPlanStatus.Availability)
+typedef NS_ENUM(NSInteger, CTCellularPlanStatusAvailability) {
+    CTCellularPlanStatusAvailabilityUnavailable = 0,
+    CTCellularPlanStatusAvailabilityAvailable,
+} __API_AVAILABLE(ios(27.0)) API_UNAVAILABLE(macos, tvos, watchos);
+
+NS_SWIFT_NAME(CTCellularPlanStatus.AvailabilityConfidence)
+typedef NS_ENUM(NSInteger, CTCellularPlanStatusAvailabilityConfidence) {
+    CTCellularPlanStatusAvailabilityConfidenceLow = 0,
+    CTCellularPlanStatusAvailabilityConfidenceHigh,
+} __API_AVAILABLE(ios(27.0)) API_UNAVAILABLE(macos, tvos, watchos);
+
+NS_SWIFT_NAME(CTCellularPlanStatus.Authorization)
+typedef NS_ENUM(NSInteger, CTCellularPlanStatusAuthorization) {
+    CTCellularPlanStatusAuthorizationNotAuthorized,
+    CTCellularPlanStatusAuthorizationAuthorized,
+    CTCellularPlanStatusAuthorizationRestricted,
+} __API_AVAILABLE(ios(27.0)) API_UNAVAILABLE(macos, tvos, watchos);
+
 CORETELEPHONY_CLASS_AVAILABLE(19_0)
 @interface CTCellularPlanStatus : NSObject
 
-+ (void) getTokenWithCompletion:(void (^)(NSString * _Nullable token, NSError* _Nullable error))completionHandler __API_AVAILABLE(ios(26.0)) API_UNAVAILABLE(macos, tvos, watchos);
-+ (void) checkValidityOfToken:(NSString *)token completionHandler:(void (^)(BOOL isValid, NSError* _Nullable error))completionHandler __API_AVAILABLE(ios(26.0)) API_UNAVAILABLE(macos, tvos, watchos);
++ (void)getTokenWithCompletion:(void (^)(NSString * _Nullable token, NSError * _Nullable error))completionHandler __API_AVAILABLE(ios(26.0)) API_UNAVAILABLE(macos, tvos, watchos);
++ (void)checkValidityOfToken:(NSString *)token completionHandler:(void (^)(BOOL isValid, NSError * _Nullable error))completionHandler __API_AVAILABLE(ios(26.0)) API_UNAVAILABLE(macos, tvos, watchos);
+
++ (void)requestAuthorizationForPhoneNumber:(NSString *)phoneNumber
+    completion:(void (^)(CTCellularPlanStatusAuthorization status, NSError * _Nullable error))completionHandler
+    __API_AVAILABLE(ios(27.0)) API_UNAVAILABLE(macos, tvos, watchos);
+
++ (void)getAuthorizationStatusForPhoneNumber:(NSString *)phoneNumber
+    completion:(void (^)(CTCellularPlanStatusAuthorization status, NSError * _Nullable error))completionHandler
+    __API_AVAILABLE(ios(27.0)) API_UNAVAILABLE(macos, tvos, watchos);
+
++ (void)getStatusHintForPhoneNumber:(NSString *)phoneNumber
+    completion:(void (^)(CTCellularPlanStatusAvailability, CTCellularPlanStatusAvailabilityConfidence, NSError * _Nullable error))completionHandler
+    __API_AVAILABLE(ios(27.0)) API_UNAVAILABLE(macos, tvos, watchos);
 
 @end
 
diff -ruN /Applications/Xcode_27.0.0-beta.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreTelephony.framework/Headers/CTQuickSwitch.h /Applications/Xcode_27.0.0-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreTelephony.framework/Headers/CTQuickSwitch.h
--- /Applications/Xcode_27.0.0-beta.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreTelephony.framework/Headers/CTQuickSwitch.h	2026-06-05 00:41:56
+++ /Applications/Xcode_27.0.0-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreTelephony.framework/Headers/CTQuickSwitch.h	2026-06-13 08:34:10
@@ -42,9 +42,9 @@
 - (void)getDeviceState:(void (^)(CTQuickSwitchState state, NSError * _Nullable error))completionHandler
     NS_SWIFT_ASYNC_NAME(getter:deviceState());
 
-- (void)registerForLaunchOnQuickSwitchStateEvents:(void (^)(NSError * _Nullable error))completionHandler;
++ (void)registerForLaunchOnQuickSwitchStateEvents:(void (^)(NSError * _Nullable error))completionHandler;
 
-- (void)unregisterForLaunchOnQuickSwitchStateEvents:(void (^)(NSError * _Nullable error))completionHandler;
++ (void)unregisterForLaunchOnQuickSwitchStateEvents:(void (^)(NSError * _Nullable error))completionHandler;
 
 @end
 

```