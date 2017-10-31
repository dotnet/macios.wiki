#HomeKit.framework

``` diff
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMAccessControl.h /Applications/Xcode92-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMAccessControl.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMAccessControl.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode92-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMAccessControl.h	2017-10-26 00:16:49.000000000 -0400
@@ -0,0 +1,22 @@
+//
+//  HMAccessControl.h
+//  HomeKit
+//
+//  Copyright © 2017 Apple Inc. All rights reserved.
+//
+
+#import <Foundation/Foundation.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+/*!
+ *  @abstract   The HMAccessControl class represents a generic access control.
+ */
+API_AVAILABLE(ios(11.2), watchos(4.2), tvos(11.2))
+@interface HMAccessControl : NSObject
+
+- (instancetype)init NS_UNAVAILABLE;
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMAccessoryCategoryTypes.h /Applications/Xcode92-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMAccessoryCategoryTypes.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMAccessoryCategoryTypes.h	2017-08-17 22:59:07.000000000 -0400
+++ /Applications/Xcode92-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMAccessoryCategoryTypes.h	2017-10-26 02:39:45.000000000 -0400
@@ -128,3 +128,18 @@
  * @brief Category type for Air Dehumidifier.
  */
 HM_EXTERN NSString * const HMAccessoryCategoryTypeAirDehumidifier NS_AVAILABLE_IOS(10_2) __WATCHOS_AVAILABLE(3_1_1) __TVOS_AVAILABLE(10_1);
+
+/*!
+ * @brief Category type for Sprinkler.
+ */
+HM_EXTERN NSString * const HMAccessoryCategoryTypeSprinkler API_AVAILABLE(ios(11.2), watchos(4.2), tvos(11.2));
+
+/*!
+ * @brief Category type for Faucet.
+ */
+HM_EXTERN NSString * const HMAccessoryCategoryTypeFaucet API_AVAILABLE(ios(11.2), watchos(4.2), tvos(11.2));
+
+/*!
+ * @brief Category type for Shower Head.
+ */
+HM_EXTERN NSString * const HMAccessoryCategoryTypeShowerHead API_AVAILABLE(ios(11.2), watchos(4.2), tvos(11.2));
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMCharacteristicDefines.h /Applications/Xcode92-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMCharacteristicDefines.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMCharacteristicDefines.h	2017-08-18 00:27:16.000000000 -0400
+++ /Applications/Xcode92-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMCharacteristicDefines.h	2017-10-26 03:01:54.000000000 -0400
@@ -518,3 +518,53 @@
     HMCharacteristicValueLabelNamespaceDot = 0,
     HMCharacteristicValueLabelNamespaceNumeral,
 } NS_ENUM_AVAILABLE_IOS(10_3) __WATCHOS_AVAILABLE(3_2) __TVOS_AVAILABLE(10_2);
+
+/*!
+ @enum      HMCharacteristicValueProgramMode
+ 
+ @constant  HMCharacteristicValueProgramModeNotScheduled                No programs scheduled.
+ @constant  HMCharacteristicValueProgramModeScheduled                   Program scheduled.
+ @constant  HMCharacteristicValueProgramModeScheduleOverriddenToManual  Schedule currently overridden to manual mode.
+ */
+typedef NS_ENUM(NSInteger, HMCharacteristicValueProgramMode) {
+    HMCharacteristicValueProgramModeNotScheduled = 0,
+    HMCharacteristicValueProgramModeScheduled,
+    HMCharacteristicValueProgramModeScheduleOverriddenToManual,
+} API_AVAILABLE(ios(11.2), watchos(4.2), tvos(11.2));
+
+/*!
+ @enum      HMCharacteristicValueUsageState
+ 
+ @constant  HMCharacteristicValueUsageStateNotInUse        Not in use.
+ @constant  HMCharacteristicValueUsageStateInUse           Currently in use.
+ */
+typedef NS_ENUM(NSInteger, HMCharacteristicValueUsageState) {
+    HMCharacteristicValueUsageStateNotInUse = 0,
+    HMCharacteristicValueUsageStateInUse,
+} API_AVAILABLE(ios(11.2), watchos(4.2), tvos(11.2));
+
+/*!
+ @enum      HMCharacteristicValueValveType
+ 
+ @constant  HMCharacteristicValueValveTypeGenericValve    Generic Valve.
+ @constant  HMCharacteristicValueValveTypeIrrigation      Irrigation.
+ @constant  HMCharacteristicValueValveTypeShowerHead      Shower Head.
+ @constant  HMCharacteristicValueValveTypeWaterFaucet     Water Faucet.
+ */
+typedef NS_ENUM(NSInteger, HMCharacteristicValueValveType) {
+    HMCharacteristicValueValveTypeGenericValve = 0,
+    HMCharacteristicValueValveTypeIrrigation,
+    HMCharacteristicValueValveTypeShowerHead,
+    HMCharacteristicValueValveTypeWaterFaucet,
+} API_AVAILABLE(ios(11.2), watchos(4.2), tvos(11.2));
+
+/*!
+ @enum      HMCharacteristicValueConfigurationState
+ 
+ @constant  HMCharacteristicValueConfigurationStateNotConfigured   Not Configured.
+ @constant  HMCharacteristicValueConfigurationStateConfigured      Configured.
+ */
+typedef NS_ENUM(NSInteger, HMCharacteristicValueConfigurationState) {
+    HMCharacteristicValueConfigurationStateNotConfigured = 0,
+    HMCharacteristicValueConfigurationStateConfigured,
+} API_AVAILABLE(ios(11.2), watchos(4.2), tvos(11.2));
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMCharacteristicTypes.h /Applications/Xcode92-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMCharacteristicTypes.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMCharacteristicTypes.h	2017-08-25 05:25:32.000000000 -0400
+++ /Applications/Xcode92-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMCharacteristicTypes.h	2017-10-26 00:39:43.000000000 -0400
@@ -685,4 +685,40 @@
  */
 HM_EXTERN NSString * const HMCharacteristicTypeColorTemperature API_AVAILABLE(ios(11.0), watchos(4.0), tvos(11.0));
 
+/*!
+ * @brief Characteristic type for program mode. The value of the characteristic is one of the values defined
+ *        for HMCharacteristicValueProgramMode.
+ */
+HM_EXTERN NSString * const HMCharacteristicTypeProgramMode API_AVAILABLE(ios(11.2), watchos(4.2), tvos(11.2));
+
+/*!
+ * @brief Characteristic type for in use. The value of the characteristic is one of the values
+ *        defined for HMCharacteristicValueUsageState.
+ */
+HM_EXTERN NSString * const HMCharacteristicTypeInUse API_AVAILABLE(ios(11.2), watchos(4.2), tvos(11.2));
+
+/*!
+ * @brief Characteristic type for set duration. The value of the characteristic is an int value in
+ *        seconds.
+ */
+HM_EXTERN NSString * const HMCharacteristicTypeSetDuration API_AVAILABLE(ios(11.2), watchos(4.2), tvos(11.2));;
+
+/*!
+ * @brief Characteristic type for remaining duration. The value of the characteristic is an int value in
+ *        seconds.
+ */
+HM_EXTERN NSString * const HMCharacteristicTypeRemainingDuration API_AVAILABLE(ios(11.2), watchos(4.2), tvos(11.2));;
+
+/*!
+ * @brief Characteristic type for valve type. The value of the characteristic is one of the values
+ *        defined for HMCharacteristicValueValveType.
+ */
+HM_EXTERN NSString * const HMCharacteristicTypeValveType API_AVAILABLE(ios(11.2), watchos(4.2), tvos(11.2));;
+
+/*!
+ * @brief Characteristic type for is-configured. The value of the characteristic is one of the values
+ *        defined for HMCharacteristicValueConfigurationState.
+ */
+HM_EXTERN NSString * const HMCharacteristicTypeIsConfigured API_AVAILABLE(ios(11.2), watchos(4.2), tvos(11.2));;
+
 NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMError.h /Applications/Xcode92-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMError.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMError.h	2017-08-17 22:59:07.000000000 -0400
+++ /Applications/Xcode92-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMError.h	2017-10-26 03:01:54.000000000 -0400
@@ -15,6 +15,7 @@
  *        returned from the the HomeKit APIs.
  */
 typedef NS_ENUM(NSInteger, HMErrorCode) {
+    HMErrorCodeUnexpectedError                         API_AVAILABLE(ios(11.2), watchos(4.2), tvos(11.2)) = -1,
     HMErrorCodeAlreadyExists                           = 1,
     HMErrorCodeNotFound                                = 2,
     HMErrorCodeInvalidParameter                        = 3,
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMHomeAccessControl.h /Applications/Xcode92-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMHomeAccessControl.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMHomeAccessControl.h	2017-08-17 22:59:07.000000000 -0400
+++ /Applications/Xcode92-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMHomeAccessControl.h	2017-10-26 00:16:49.000000000 -0400
@@ -1,9 +1,11 @@
+//
 // HMHomeAccessControl.h
 // HomeKit
 //
 // Copyright (c) 2015 Apple Inc. All rights reserved.
+//
 
-#import <Foundation/Foundation.h>
+#import <HomeKit/HMAccessControl.h>
 
 NS_ASSUME_NONNULL_BEGIN
 
@@ -11,9 +13,7 @@
  * @brief Represents the access control of a user associated with a home.
  */
 API_AVAILABLE(ios(9.0), watchos(2.0), tvos(10.0))
-@interface HMHomeAccessControl : NSObject
-
-- (instancetype)init NS_UNAVAILABLE;
+@interface HMHomeAccessControl : HMAccessControl
 
 /*!
  * @brief Specifies if the user has administrative privileges for the home.
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMServiceTypes.h /Applications/Xcode92-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMServiceTypes.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMServiceTypes.h	2017-08-25 05:25:32.000000000 -0400
+++ /Applications/Xcode92-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMServiceTypes.h	2017-10-26 00:44:54.000000000 -0400
@@ -210,4 +210,19 @@
  */
 HM_EXTERN NSString * const HMServiceTypeLabel NS_AVAILABLE_IOS(10_3) __WATCHOS_AVAILABLE(3_2) __TVOS_AVAILABLE(10_2);
 
+/*!
+ * @brief Service type for irrigation system.
+ */
+HM_EXTERN NSString * const HMServiceTypeIrrigationSystem API_AVAILABLE(ios(11.2), watchos(4.2), tvos(11.2));
+
+/*!
+ * @brief Service type for valve.
+ */
+HM_EXTERN NSString * const HMServiceTypeValve API_AVAILABLE(ios(11.2), watchos(4.2), tvos(11.2));
+
+/*!
+ * @brief Service type for faucet.
+ */
+HM_EXTERN NSString * const HMServiceTypeFaucet API_AVAILABLE(ios(11.2), watchos(4.2), tvos(11.2));
+
 NS_ASSUME_NONNULL_END

```