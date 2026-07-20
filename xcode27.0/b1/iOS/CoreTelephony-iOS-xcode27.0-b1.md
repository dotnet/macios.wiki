#CoreTelephony.framework
https://github.com/dotnet/macios/pull/26160

``` diff
diff -ruN /Applications/Xcode_26.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreTelephony.framework/Headers/CTQuickSwitch.h /Applications/Xcode_27.0.0-beta.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreTelephony.framework/Headers/CTQuickSwitch.h
--- /Applications/Xcode_26.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreTelephony.framework/Headers/CTQuickSwitch.h	1969-12-31 19:00:00
+++ /Applications/Xcode_27.0.0-beta.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreTelephony.framework/Headers/CTQuickSwitch.h	2026-06-05 00:41:56
@@ -0,0 +1,53 @@
+//
+//  CTQuickSwitch.h
+//  CFTelephony
+//
+//  Copyright © 2025 Apple Inc. All rights reserved.
+//
+
+#ifdef __OBJC__
+
+#import <Foundation/Foundation.h>
+#import <CoreTelephony/CoreTelephonyDefines.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+@class CTQuickSwitchManager;
+
+NS_SWIFT_NAME(CTQuickSwitchManager.State)
+typedef NS_ENUM(NSInteger, CTQuickSwitchState) {
+    CTQuickSwitchStateFailed,
+    CTQuickSwitchStateNotEnrolled,
+    CTQuickSwitchStateActive,
+    CTQuickSwitchStatePassive
+};
+
+CORETELEPHONY_CLASS_AVAILABLE(27_0)
+API_UNAVAILABLE(macos, tvos, watchos)
+NS_SWIFT_NAME(CTQuickSwitchManager.Delegate)
+@protocol CTQuickSwitchManagerDelegate <NSObject>
+@optional
+- (void)quickSwitchManager:(CTQuickSwitchManager *)quickSwitchManager didChangeToState:(CTQuickSwitchState)state;
+@end
+
+CORETELEPHONY_CLASS_AVAILABLE(27_0)
+API_UNAVAILABLE(macos, tvos, watchos)
+@interface CTQuickSwitchManager : NSObject
+
+@property (weak, nonatomic, nullable) id<CTQuickSwitchManagerDelegate> delegate;
+
+- (void)getPhoneNumberStateForSuffix:(NSString *)phoneNumberSuffix
+                 completion:(void (^)(CTQuickSwitchState state, NSError * _Nullable error))completionHandler;
+
+- (void)getDeviceState:(void (^)(CTQuickSwitchState state, NSError * _Nullable error))completionHandler
+    NS_SWIFT_ASYNC_NAME(getter:deviceState());
+
+- (void)registerForLaunchOnQuickSwitchStateEvents:(void (^)(NSError * _Nullable error))completionHandler;
+
+- (void)unregisterForLaunchOnQuickSwitchStateEvents:(void (^)(NSError * _Nullable error))completionHandler;
+
+@end
+
+NS_ASSUME_NONNULL_END
+
+#endif // __OBJC__
diff -ruN /Applications/Xcode_26.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreTelephony.framework/Headers/CTTelephonyNetworkInfo.h /Applications/Xcode_27.0.0-beta.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreTelephony.framework/Headers/CTTelephonyNetworkInfo.h
--- /Applications/Xcode_26.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreTelephony.framework/Headers/CTTelephonyNetworkInfo.h	2026-04-18 22:44:25
+++ /Applications/Xcode_27.0.0-beta.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreTelephony.framework/Headers/CTTelephonyNetworkInfo.h	2026-06-05 00:45:06
@@ -13,7 +13,6 @@
 
 NS_ASSUME_NONNULL_BEGIN
 
-
 /*
  * CTServiceRadioAccessTechnologyDataTechnologyDidChangeNotification
  *

```