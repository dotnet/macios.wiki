#HomeKit.framework

``` diff
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMAccessControl.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMAccessControl.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMAccessControl.h	2018-04-30 19:56:24.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMAccessControl.h	2018-05-30 21:11:00.000000000 -0700
@@ -6,13 +6,14 @@
 //
 
 #import <Foundation/Foundation.h>
+#import <HomeKit/HMDefines.h>
 
 NS_ASSUME_NONNULL_BEGIN
 
 /*!
  *  @abstract   The HMAccessControl class represents a generic access control.
  */
-API_AVAILABLE(ios(11.2), watchos(4.2), tvos(11.2))
+API_AVAILABLE(ios(11.2), watchos(4.2), tvos(11.2)) HM_MACOS_AVAILABILITY
 @interface HMAccessControl : NSObject
 
 - (instancetype)init NS_UNAVAILABLE;
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMAccessory+Camera.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMAccessory+Camera.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMAccessory+Camera.h	2018-04-30 19:56:24.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMAccessory+Camera.h	2018-05-30 21:11:00.000000000 -0700
@@ -6,6 +6,7 @@
 //
 
 #import <Foundation/Foundation.h>
+#import <HomeKit/HMDefines.h>
 #import <HomeKit/HMAccessory.h>
 
 @class HMCameraProfile;
@@ -24,7 +25,7 @@
  *             an HMCameraProfile object. If the accessory does not contain a camera, this property
  *             will be nil.
  */
-@property(readonly, copy, nonatomic, nullable) NSArray<HMCameraProfile *> *cameraProfiles __IOS_AVAILABLE(10_0) __WATCHOS_AVAILABLE(3_0) __TVOS_AVAILABLE(10_0);
+@property(readonly, copy, nonatomic, nullable) NSArray<HMCameraProfile *> *cameraProfiles API_AVAILABLE(ios(10.0), tvos(10.0), watchos(3.0));
 
 @end
 
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMAccessory.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMAccessory.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMAccessory.h	2018-04-30 19:17:28.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMAccessory.h	2018-05-30 21:11:26.000000000 -0700
@@ -23,7 +23,7 @@
  *             one relationship between a physical accessory and an object of this
  *             class. An accessory is composed of one or more services.
  */
-NS_CLASS_AVAILABLE_IOS(8_0) __WATCHOS_AVAILABLE(2_0) __TVOS_AVAILABLE(10_0)
+API_AVAILABLE(ios(8.0), tvos(10.0), watchos(2.0)) HM_MACOS_AVAILABILITY
 @interface HMAccessory : NSObject
 
 /*!
@@ -39,12 +39,12 @@
  *
  * @discussion Use uniqueIdentifier to obtain the identifier for this object.
  */
-@property(readonly, copy, nonatomic) NSUUID *identifier NS_DEPRECATED_IOS(8_0, 9_0) __WATCHOS_PROHIBITED __TVOS_PROHIBITED;
+@property(readonly, copy, nonatomic) NSUUID *identifier API_PROHIBITED(watchos, tvos) API_DEPRECATED("No longer supported.", ios(8.0, 9.0));
 
 /*!
  * @brief A unique identifier for the accessory.
  */
-@property(readonly, copy, nonatomic) NSUUID *uniqueIdentifier NS_AVAILABLE_IOS(9_0);
+@property(readonly, copy, nonatomic) NSUUID *uniqueIdentifier API_AVAILABLE(ios(9.0));
 
 /*!
  * @brief Delegate object that receives updates on the state of the accessory.
@@ -71,7 +71,7 @@
  * @discussion Use uniqueIdentifiersForBridgedAccessories to obtain the identifiers for the
  *             bridged accessories.
  */
-@property(readonly, copy, nonatomic, nullable) NSArray<NSUUID *> *identifiersForBridgedAccessories NS_DEPRECATED_IOS(8_0, 9_0) __WATCHOS_PROHIBITED __TVOS_PROHIBITED;
+@property(readonly, copy, nonatomic, nullable) NSArray<NSUUID *> *identifiersForBridgedAccessories API_PROHIBITED(watchos, tvos) API_DEPRECATED("No longer supported.", ios(8.0, 9.0));
 
 /*!
  * @brief If this accessory is a bridge, this property is an array of NSUUID objects that,
@@ -85,12 +85,12 @@
  *                  - An accessory behind a bridge would have its 'bridged' property set to TRUE and
  *                    its 'uniqueIdentifiersForBridgedAccessories' property set to nil.
  */
-@property(readonly, copy, nonatomic, nullable) NSArray<NSUUID *> *uniqueIdentifiersForBridgedAccessories NS_AVAILABLE_IOS(9_0);
+@property(readonly, copy, nonatomic, nullable) NSArray<NSUUID *> *uniqueIdentifiersForBridgedAccessories API_AVAILABLE(ios(9.0));
 
 /*!
  * @brief Category information for the accessory. 
  */
-@property(readonly, strong, nonatomic) HMAccessoryCategory *category NS_AVAILABLE_IOS(9_0);
+@property(readonly, strong, nonatomic) HMAccessoryCategory *category API_AVAILABLE(ios(9.0));
 
 /*!
  * @brief Room containing the accessory.
@@ -144,7 +144,7 @@
  *                   The NSError provides more information on the status of the request, error
  *                   will be nil on success.
  */
-- (void)updateName:(NSString *)name completionHandler:(void (^)(NSError * __nullable error))completion __WATCHOS_PROHIBITED __TVOS_PROHIBITED;
+- (void)updateName:(NSString *)name completionHandler:(void (^)(NSError * __nullable error))completion API_PROHIBITED(watchos, tvos);
 
 /*!
  * @brief This method is used to have an accessory identify itself.
@@ -162,7 +162,7 @@
  * @brief This defines the protocol for a delegate to receive updates about
  *        different aspects of an accessory
  */
-NS_AVAILABLE_IOS(8_0) __WATCHOS_AVAILABLE(2_0) __TVOS_AVAILABLE(10_0)
+API_AVAILABLE(ios(8.0), tvos(10.0), watchos(2.0)) HM_MACOS_AVAILABILITY
 @protocol HMAccessoryDelegate <NSObject>
 
 @optional
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMAccessoryBrowser.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMAccessoryBrowser.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMAccessoryBrowser.h	2018-04-30 19:56:24.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMAccessoryBrowser.h	2018-05-30 21:11:00.000000000 -0700
@@ -4,6 +4,7 @@
 // Copyright (c) 2013-2015 Apple Inc. All rights reserved.
 
 #import <Foundation/Foundation.h>
+#import <HomeKit/HMDefines.h>
 
 NS_ASSUME_NONNULL_BEGIN
 
@@ -16,7 +17,7 @@
  * @brief This class is used to discover new accessories in the home
  *        that have never been paired with and therefore not part of the home.
  */
-NS_CLASS_AVAILABLE_IOS(8_0) __WATCHOS_PROHIBITED __TVOS_PROHIBITED
+API_AVAILABLE(ios(8.0)) API_PROHIBITED(watchos, tvos) HM_MACOS_AVAILABILITY
 @interface HMAccessoryBrowser : NSObject
 
 /*!
@@ -63,7 +64,7 @@
 /*!
  * @brief This delegate receives updates about new accessories in the home.
  */
-NS_AVAILABLE_IOS(8_0) __WATCHOS_PROHIBITED __TVOS_PROHIBITED
+API_AVAILABLE(ios(8.0)) API_PROHIBITED(watchos, tvos) HM_MACOS_AVAILABILITY
 @protocol HMAccessoryBrowserDelegate <NSObject>
 
 @optional
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMAccessoryCategory.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMAccessoryCategory.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMAccessoryCategory.h	2018-04-30 19:56:24.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMAccessoryCategory.h	2018-05-30 21:11:00.000000000 -0700
@@ -6,6 +6,7 @@
 //
 
 #import <Foundation/Foundation.h>
+#import <HomeKit/HMDefines.h>
 #import <HomeKit/HMAccessoryCategoryTypes.h>
 
 NS_ASSUME_NONNULL_BEGIN
@@ -13,7 +14,7 @@
 /*!
  * @brief This class is used to represent an accessory category.
  */
-NS_CLASS_AVAILABLE_IOS(9_0) __WATCHOS_AVAILABLE(2_0) __TVOS_AVAILABLE(10_0)
+API_AVAILABLE(ios(9.0), tvos(10.0), watchos(2.0)) HM_MACOS_AVAILABILITY
 @interface HMAccessoryCategory : NSObject
 
 /*!
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMAccessoryCategoryTypes.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMAccessoryCategoryTypes.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMAccessoryCategoryTypes.h	2018-04-30 19:16:01.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMAccessoryCategoryTypes.h	2018-05-30 21:11:00.000000000 -0700
@@ -17,129 +17,129 @@
 /*!
  * @brief Category type for Other.
  */
-HM_EXTERN NSString * const HMAccessoryCategoryTypeOther NS_AVAILABLE_IOS(9_0) __WATCHOS_AVAILABLE(2_0) __TVOS_AVAILABLE(10_0);
+HM_EXTERN NSString * const HMAccessoryCategoryTypeOther API_AVAILABLE(ios(9.0), tvos(10.0), watchos(2.0)) HM_MACOS_AVAILABILITY;
 
 /*!
  * @brief Category type for Security System.
  */
-HM_EXTERN NSString * const HMAccessoryCategoryTypeSecuritySystem NS_AVAILABLE_IOS(9_0) __WATCHOS_AVAILABLE(2_0) __TVOS_AVAILABLE(10_0);
+HM_EXTERN NSString * const HMAccessoryCategoryTypeSecuritySystem API_AVAILABLE(ios(9.0), tvos(10.0), watchos(2.0)) HM_MACOS_AVAILABILITY;
 
 /*!
  * @brief Category type for Bridge.
  */
-HM_EXTERN NSString * const HMAccessoryCategoryTypeBridge NS_AVAILABLE_IOS(9_0) __WATCHOS_AVAILABLE(2_0) __TVOS_AVAILABLE(10_0);
+HM_EXTERN NSString * const HMAccessoryCategoryTypeBridge API_AVAILABLE(ios(9.0), tvos(10.0), watchos(2.0)) HM_MACOS_AVAILABILITY;
 
 /*!
  * @brief Category type for Door.
  */
-HM_EXTERN NSString * const HMAccessoryCategoryTypeDoor NS_AVAILABLE_IOS(9_0) __WATCHOS_AVAILABLE(2_0) __TVOS_AVAILABLE(10_0);
+HM_EXTERN NSString * const HMAccessoryCategoryTypeDoor API_AVAILABLE(ios(9.0), tvos(10.0), watchos(2.0)) HM_MACOS_AVAILABILITY;
 
 /*!
  * @brief Category type for Door Lock.
  */
-HM_EXTERN NSString * const HMAccessoryCategoryTypeDoorLock NS_AVAILABLE_IOS(9_0) __WATCHOS_AVAILABLE(2_0) __TVOS_AVAILABLE(10_0);
+HM_EXTERN NSString * const HMAccessoryCategoryTypeDoorLock API_AVAILABLE(ios(9.0), tvos(10.0), watchos(2.0)) HM_MACOS_AVAILABILITY;
 
 /*!
  * @brief Category type for Fan.
  */
-HM_EXTERN NSString * const HMAccessoryCategoryTypeFan NS_AVAILABLE_IOS(9_0) __WATCHOS_AVAILABLE(2_0) __TVOS_AVAILABLE(10_0);
+HM_EXTERN NSString * const HMAccessoryCategoryTypeFan API_AVAILABLE(ios(9.0), tvos(10.0), watchos(2.0)) HM_MACOS_AVAILABILITY;
 
 /*!
  * @brief Category type for Garage Door Opener.
  */
-HM_EXTERN NSString * const HMAccessoryCategoryTypeGarageDoorOpener NS_AVAILABLE_IOS(9_0) __WATCHOS_AVAILABLE(2_0) __TVOS_AVAILABLE(10_0);
+HM_EXTERN NSString * const HMAccessoryCategoryTypeGarageDoorOpener API_AVAILABLE(ios(9.0), tvos(10.0), watchos(2.0)) HM_MACOS_AVAILABILITY;
 
 /*
 * @brief Category type for IP Camera.
 */
-HM_EXTERN NSString * const HMAccessoryCategoryTypeIPCamera NS_AVAILABLE_IOS(10_0) __WATCHOS_AVAILABLE(3_0) __TVOS_AVAILABLE(10_0);
+HM_EXTERN NSString * const HMAccessoryCategoryTypeIPCamera API_AVAILABLE(ios(10.0), tvos(10.0), watchos(3.0)) HM_MACOS_AVAILABILITY;
 
 /*!
  * @brief Category type for Lightbulb.
  */
-HM_EXTERN NSString * const HMAccessoryCategoryTypeLightbulb NS_AVAILABLE_IOS(9_0) __WATCHOS_AVAILABLE(2_0) __TVOS_AVAILABLE(10_0);
+HM_EXTERN NSString * const HMAccessoryCategoryTypeLightbulb API_AVAILABLE(ios(9.0), tvos(10.0), watchos(2.0)) HM_MACOS_AVAILABILITY;
 
 /*!
  * @brief Category type for Outlet.
  */
-HM_EXTERN NSString * const HMAccessoryCategoryTypeOutlet NS_AVAILABLE_IOS(9_0) __WATCHOS_AVAILABLE(2_0) __TVOS_AVAILABLE(10_0);
+HM_EXTERN NSString * const HMAccessoryCategoryTypeOutlet API_AVAILABLE(ios(9.0), tvos(10.0), watchos(2.0)) HM_MACOS_AVAILABILITY;
 
 /*!
  * @brief Category type for Programmable Switch.
  */
-HM_EXTERN NSString * const HMAccessoryCategoryTypeProgrammableSwitch NS_AVAILABLE_IOS(9_0) __WATCHOS_AVAILABLE(2_0) __TVOS_AVAILABLE(10_0);
+HM_EXTERN NSString * const HMAccessoryCategoryTypeProgrammableSwitch API_AVAILABLE(ios(9.0), tvos(10.0), watchos(2.0)) HM_MACOS_AVAILABILITY;
 
 /*!
  * @brief Category type for Range Extender
  */
-HM_EXTERN NSString * const HMAccessoryCategoryTypeRangeExtender NS_AVAILABLE_IOS(9_3) __WATCHOS_AVAILABLE(2_2);
+HM_EXTERN NSString * const HMAccessoryCategoryTypeRangeExtender API_AVAILABLE(ios(9.3), watchos(2.2)) HM_MACOS_AVAILABILITY;
 
 /*!
  * @brief Category type for Sensor.
  */
-HM_EXTERN NSString * const HMAccessoryCategoryTypeSensor NS_AVAILABLE_IOS(9_0) __WATCHOS_AVAILABLE(2_0) __TVOS_AVAILABLE(10_0);
+HM_EXTERN NSString * const HMAccessoryCategoryTypeSensor API_AVAILABLE(ios(9.0), tvos(10.0), watchos(2.0)) HM_MACOS_AVAILABILITY;
 
 /*!
  * @brief Category type for Switch.
  */
-HM_EXTERN NSString * const HMAccessoryCategoryTypeSwitch NS_AVAILABLE_IOS(9_0) __WATCHOS_AVAILABLE(2_0) __TVOS_AVAILABLE(10_0);
+HM_EXTERN NSString * const HMAccessoryCategoryTypeSwitch API_AVAILABLE(ios(9.0), tvos(10.0), watchos(2.0)) HM_MACOS_AVAILABILITY;
 
 /*!
  * @brief Category type for Thermostat.
  */
-HM_EXTERN NSString * const HMAccessoryCategoryTypeThermostat NS_AVAILABLE_IOS(9_0) __WATCHOS_AVAILABLE(2_0) __TVOS_AVAILABLE(10_0);
+HM_EXTERN NSString * const HMAccessoryCategoryTypeThermostat API_AVAILABLE(ios(9.0), tvos(10.0), watchos(2.0)) HM_MACOS_AVAILABILITY;
 
 /*!
  * @brief Category type for Video Doorbell.
  */
-HM_EXTERN NSString * const HMAccessoryCategoryTypeVideoDoorbell NS_AVAILABLE_IOS(10_0) __WATCHOS_AVAILABLE(3_0) __TVOS_AVAILABLE(10_0);
+HM_EXTERN NSString * const HMAccessoryCategoryTypeVideoDoorbell API_AVAILABLE(ios(10.0), tvos(10.0), watchos(3.0)) HM_MACOS_AVAILABILITY;
 
 /*!
  * @brief Category type for Window.
  */
-HM_EXTERN NSString * const HMAccessoryCategoryTypeWindow NS_AVAILABLE_IOS(9_0) __WATCHOS_AVAILABLE(2_0) __TVOS_AVAILABLE(10_0);
+HM_EXTERN NSString * const HMAccessoryCategoryTypeWindow API_AVAILABLE(ios(9.0), tvos(10.0), watchos(2.0)) HM_MACOS_AVAILABILITY;
 
 /*!
  * @brief Category type for Window Covering.
  */
-HM_EXTERN NSString * const HMAccessoryCategoryTypeWindowCovering NS_AVAILABLE_IOS(9_0) __WATCHOS_AVAILABLE(2_0) __TVOS_AVAILABLE(10_0);
+HM_EXTERN NSString * const HMAccessoryCategoryTypeWindowCovering API_AVAILABLE(ios(9.0), tvos(10.0), watchos(2.0)) HM_MACOS_AVAILABILITY;
 
 /*!
  * @brief Category type for Air Purifier.
  */
-HM_EXTERN NSString * const HMAccessoryCategoryTypeAirPurifier NS_AVAILABLE_IOS(10_2) __WATCHOS_AVAILABLE(3_1_1) __TVOS_AVAILABLE(10_1);
+HM_EXTERN NSString * const HMAccessoryCategoryTypeAirPurifier API_AVAILABLE(ios(10.2), tvos(10.1), watchos(3.1.1)) HM_MACOS_AVAILABILITY;
 
 /*!
  * @brief Category type for Air Heater.
  */
-HM_EXTERN NSString * const HMAccessoryCategoryTypeAirHeater NS_AVAILABLE_IOS(10_2) __WATCHOS_AVAILABLE(3_1_1) __TVOS_AVAILABLE(10_1);
+HM_EXTERN NSString * const HMAccessoryCategoryTypeAirHeater API_AVAILABLE(ios(10.2), tvos(10.1), watchos(3.1.1)) HM_MACOS_AVAILABILITY;
 
 /*!
  * @brief Category type for Air Conditioner.
  */
-HM_EXTERN NSString * const HMAccessoryCategoryTypeAirConditioner NS_AVAILABLE_IOS(10_2) __WATCHOS_AVAILABLE(3_1_1) __TVOS_AVAILABLE(10_1);
+HM_EXTERN NSString * const HMAccessoryCategoryTypeAirConditioner API_AVAILABLE(ios(10.2), tvos(10.1), watchos(3.1.1)) HM_MACOS_AVAILABILITY;
 
 /*!
  * @brief Category type for Air Humidifier.
  */
-HM_EXTERN NSString * const HMAccessoryCategoryTypeAirHumidifier NS_AVAILABLE_IOS(10_2) __WATCHOS_AVAILABLE(3_1_1) __TVOS_AVAILABLE(10_1);
+HM_EXTERN NSString * const HMAccessoryCategoryTypeAirHumidifier API_AVAILABLE(ios(10.2), tvos(10.1), watchos(3.1.1)) HM_MACOS_AVAILABILITY;
 
 /*!
  * @brief Category type for Air Dehumidifier.
  */
-HM_EXTERN NSString * const HMAccessoryCategoryTypeAirDehumidifier NS_AVAILABLE_IOS(10_2) __WATCHOS_AVAILABLE(3_1_1) __TVOS_AVAILABLE(10_1);
+HM_EXTERN NSString * const HMAccessoryCategoryTypeAirDehumidifier API_AVAILABLE(ios(10.2), tvos(10.1), watchos(3.1.1)) HM_MACOS_AVAILABILITY;
 
 /*!
  * @brief Category type for Sprinkler.
  */
-HM_EXTERN NSString * const HMAccessoryCategoryTypeSprinkler API_AVAILABLE(ios(11.2), watchos(4.2), tvos(11.2));
+HM_EXTERN NSString * const HMAccessoryCategoryTypeSprinkler API_AVAILABLE(ios(11.2), watchos(4.2), tvos(11.2)) HM_MACOS_AVAILABILITY;
 
 /*!
  * @brief Category type for Faucet.
  */
-HM_EXTERN NSString * const HMAccessoryCategoryTypeFaucet API_AVAILABLE(ios(11.2), watchos(4.2), tvos(11.2));
+HM_EXTERN NSString * const HMAccessoryCategoryTypeFaucet API_AVAILABLE(ios(11.2), watchos(4.2), tvos(11.2)) HM_MACOS_AVAILABILITY;
 
 /*!
  * @brief Category type for Shower Head.
  */
-HM_EXTERN NSString * const HMAccessoryCategoryTypeShowerHead API_AVAILABLE(ios(11.2), watchos(4.2), tvos(11.2));
+HM_EXTERN NSString * const HMAccessoryCategoryTypeShowerHead API_AVAILABLE(ios(11.2), watchos(4.2), tvos(11.2)) HM_MACOS_AVAILABILITY;
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMAccessoryProfile.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMAccessoryProfile.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMAccessoryProfile.h	2018-04-30 19:56:24.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMAccessoryProfile.h	2018-05-30 21:11:00.000000000 -0700
@@ -6,6 +6,7 @@
 //
 
 #import <Foundation/Foundation.h>
+#import <HomeKit/HMDefines.h>
 
 @class HMAccessory;
 @class HMService;
@@ -15,7 +16,7 @@
 /*!
  * @abstract Represents a profile implemented by an accessory.
  */
-__IOS_AVAILABLE(10_0) __WATCHOS_AVAILABLE(3_0) __TVOS_AVAILABLE(10_0)
+API_AVAILABLE(ios(10.0), tvos(10.0), watchos(3.0)) HM_MACOS_AVAILABILITY
 @interface HMAccessoryProfile : NSObject
 
 - (instancetype)init NS_UNAVAILABLE;
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMAccessorySetupPayload.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMAccessorySetupPayload.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMAccessorySetupPayload.h	2018-04-30 19:56:24.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMAccessorySetupPayload.h	2018-05-30 21:11:00.000000000 -0700
@@ -6,8 +6,9 @@
 //
 
 #import <Foundation/Foundation.h>
+#import <HomeKit/HMDefines.h>
 
-API_AVAILABLE(ios(11.3)) __WATCHOS_PROHIBITED __TVOS_PROHIBITED
+API_AVAILABLE(ios(11.3)) API_PROHIBITED(watchos, tvos) HM_MACOS_AVAILABILITY
 @interface HMAccessorySetupPayload : NSObject
 
 - (instancetype)init NS_UNAVAILABLE;
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMAction.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMAction.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMAction.h	2018-04-30 19:56:24.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMAction.h	2018-05-30 21:11:00.000000000 -0700
@@ -4,19 +4,20 @@
 //  Copyright (c) 2014-2015 Apple Inc. All rights reserved.
 
 #import <Foundation/Foundation.h>
+#import <HomeKit/HMDefines.h>
 
 NS_ASSUME_NONNULL_BEGIN
 
 /*!
  * @brief This class is used to represent a generic action.
  */
-NS_CLASS_AVAILABLE_IOS(8_0) __WATCHOS_AVAILABLE(2_0) __TVOS_AVAILABLE(10_0)
+API_AVAILABLE(ios(8.0), tvos(10.0), watchos(2.0)) HM_MACOS_AVAILABILITY
 @interface HMAction : NSObject
 
 /*!
  * @brief A unique identifier for the action.
  */
-@property(readonly, copy, nonatomic) NSUUID *uniqueIdentifier NS_AVAILABLE_IOS(9_0);
+@property(readonly, copy, nonatomic) NSUUID *uniqueIdentifier API_AVAILABLE(ios(9.0));
 
 @end
 
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMActionSet.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMActionSet.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMActionSet.h	2018-03-14 02:34:41.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMActionSet.h	2018-05-30 21:11:00.000000000 -0700
@@ -15,7 +15,7 @@
  * @brief This class represents a collection of action objects that can be executed. 
  *        The order of execution of these actions is undefined.
  */             
-NS_CLASS_AVAILABLE_IOS(8_0) __WATCHOS_AVAILABLE(2_0) __TVOS_AVAILABLE(10_0)
+API_AVAILABLE(ios(8.0), tvos(10.0), watchos(2.0)) HM_MACOS_AVAILABILITY
 @interface HMActionSet : NSObject
 
 - (instancetype)init NS_UNAVAILABLE;
@@ -40,17 +40,17 @@
  *        Builtin action sets cannot be removed from the home. trigger-owned action sets cannot
  *        be executed, renamed or associated with another trigger.
  */
-@property(readonly, copy, nonatomic) NSString *actionSetType NS_AVAILABLE_IOS(9_0);
+@property(readonly, copy, nonatomic) NSString *actionSetType API_AVAILABLE(ios(9.0));
 
 /*!
  * @brief A unique identifier for the action set.
  */
-@property(readonly, copy, nonatomic) NSUUID *uniqueIdentifier NS_AVAILABLE_IOS(9_0);
+@property(readonly, copy, nonatomic) NSUUID *uniqueIdentifier API_AVAILABLE(ios(9.0));
 
 /*!
  * @brief Specifies the last execution date for the action set.
  */
-@property(readonly, copy, nonatomic, nullable) NSDate *lastExecutionDate NS_AVAILABLE_IOS(10_0) __TVOS_AVAILABLE(10_0) __WATCHOS_AVAILABLE(3_0);
+@property(readonly, copy, nonatomic, nullable) NSDate *lastExecutionDate API_AVAILABLE(ios(10.0), tvos(10.0), watchos(3.0));
 
 /*!
  * @brief This method is used to change the name of the action set.
@@ -61,7 +61,7 @@
  *                   The NSError provides more information on the status of the request, error
  *                   will be nil on success.
  */
-- (void)updateName:(NSString *)name completionHandler:(void (^)(NSError * __nullable error))completion __WATCHOS_PROHIBITED __TVOS_PROHIBITED;
+- (void)updateName:(NSString *)name completionHandler:(void (^)(NSError * __nullable error))completion API_PROHIBITED(watchos, tvos);
 
 /*!
  * @brief Adds an action to the action set.
@@ -72,7 +72,7 @@
  *                   The NSError provides more information on the status of the request, error
  *                   will be nil on success.
  */
-- (void)addAction:(HMAction *)action completionHandler:(void (^)(NSError * __nullable error))completion __WATCHOS_PROHIBITED __TVOS_PROHIBITED;
+- (void)addAction:(HMAction *)action completionHandler:(void (^)(NSError * __nullable error))completion API_PROHIBITED(watchos, tvos);
 
 /*!
  * @brief Removes an existing action from the action set.
@@ -83,34 +83,35 @@
  *                   The NSError provides more information on the status of the request, error
  *                   will be nil on success.
  */
-- (void)removeAction:(HMAction *)action completionHandler:(void (^)(NSError * __nullable error))completion __WATCHOS_PROHIBITED __TVOS_PROHIBITED;
+- (void)removeAction:(HMAction *)action completionHandler:(void (^)(NSError * __nullable error))completion API_PROHIBITED(watchos, tvos);
 
 @end
 
 /*!
  * @brief Builtin action set type for WakeUp.
  */
-HM_EXTERN NSString * const HMActionSetTypeWakeUp NS_AVAILABLE_IOS(9_0) __WATCHOS_AVAILABLE(2_0) __TVOS_AVAILABLE(10_0);
+
+HM_EXTERN NSString * const HMActionSetTypeWakeUp API_AVAILABLE(ios(9.0), tvos(10.0), watchos(2.0)) HM_MACOS_AVAILABILITY;
 
 /*!
  * @brief Type for builtin action set Sleep.
  */
-HM_EXTERN NSString * const HMActionSetTypeSleep NS_AVAILABLE_IOS(9_0) __WATCHOS_AVAILABLE(2_0) __TVOS_AVAILABLE(10_0);
+HM_EXTERN NSString * const HMActionSetTypeSleep API_AVAILABLE(ios(9.0), tvos(10.0), watchos(2.0)) HM_MACOS_AVAILABILITY;
 
 /*!
  * @brief Type for builtin action set HomeDeparture.
  */
-HM_EXTERN NSString * const HMActionSetTypeHomeDeparture NS_AVAILABLE_IOS(9_0) __WATCHOS_AVAILABLE(2_0) __TVOS_AVAILABLE(10_0);
+HM_EXTERN NSString * const HMActionSetTypeHomeDeparture API_AVAILABLE(ios(9.0), tvos(10.0), watchos(2.0)) HM_MACOS_AVAILABILITY;
 
 /*!
  * @brief Type for builtin action set HomeArrival.
  */
-HM_EXTERN NSString * const HMActionSetTypeHomeArrival NS_AVAILABLE_IOS(9_0) __WATCHOS_AVAILABLE(2_0) __TVOS_AVAILABLE(10_0);
+HM_EXTERN NSString * const HMActionSetTypeHomeArrival API_AVAILABLE(ios(9.0), tvos(10.0), watchos(2.0)) HM_MACOS_AVAILABILITY;
 
 /*!
  * @brief Type for user-defined action sets.
  */
-HM_EXTERN NSString * const HMActionSetTypeUserDefined NS_AVAILABLE_IOS(9_0) __WATCHOS_AVAILABLE(2_0) __TVOS_AVAILABLE(10_0);
+HM_EXTERN NSString * const HMActionSetTypeUserDefined API_AVAILABLE(ios(9.0), tvos(10.0), watchos(2.0)) HM_MACOS_AVAILABILITY;
 
 /*!
  * @brief Type for trigger-owned action sets.
@@ -119,6 +120,6 @@
  *             as part of the home. An action set of this type cannot be executed,
  *             renamed, or associated with a different trigger.
  */
-HM_EXTERN NSString * const HMActionSetTypeTriggerOwned __IOS_AVAILABLE(10_0) __WATCHOS_AVAILABLE(3_0) __TVOS_AVAILABLE(10_0);
+HM_EXTERN NSString * const HMActionSetTypeTriggerOwned API_AVAILABLE(ios(10.0), tvos(10.0), watchos(3.0)) HM_MACOS_AVAILABILITY;
 
 NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMCalendarEvent.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMCalendarEvent.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMCalendarEvent.h	2018-04-30 19:56:24.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMCalendarEvent.h	2018-05-30 21:11:00.000000000 -0700
@@ -5,13 +5,14 @@
 
 #import <Foundation/Foundation.h>
 #import <HomeKit/HMTimeEvent.h>
+#import <HomeKit/HMDefines.h>
 
 NS_ASSUME_NONNULL_BEGIN
 
 /*!
  * @brief This class is used to represent a calendar event.
  */
-API_AVAILABLE(ios(11.0), watchos(4.0), tvos(11.0))
+API_AVAILABLE(ios(11.0), watchos(4.0), tvos(11.0)) HM_MACOS_AVAILABILITY
 @interface HMCalendarEvent : HMTimeEvent <NSCopying, NSMutableCopying>
 
 - (instancetype)init NS_UNAVAILABLE;
@@ -40,7 +41,7 @@
 /*!
  * @brief This class is used to represent a calendar event.
  */
-API_AVAILABLE(ios(11.0), watchos(4.0), tvos(11.0))
+API_AVAILABLE(ios(11.0), watchos(4.0), tvos(11.0)) HM_MACOS_AVAILABILITY
 @interface HMMutableCalendarEvent : HMCalendarEvent
 
 - (instancetype)init NS_UNAVAILABLE;
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMCameraAudioControl.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMCameraAudioControl.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMCameraAudioControl.h	2018-04-30 19:56:24.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMCameraAudioControl.h	2018-05-30 21:11:00.000000000 -0700
@@ -6,12 +6,13 @@
 //
 
 #import <HomeKit/HMCameraControl.h>
+#import <HomeKit/HMDefines.h>
 
 @class HMCharacteristic;
 
 NS_ASSUME_NONNULL_BEGIN
 
-__IOS_AVAILABLE(10_0) __WATCHOS_AVAILABLE(3_0) __TVOS_AVAILABLE(10_0)
+API_AVAILABLE(ios(10.0), tvos(10.0), watchos(3.0)) HM_MACOS_AVAILABILITY
 @interface HMCameraAudioControl : HMCameraControl
 
 - (instancetype)init NS_UNAVAILABLE;
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMCameraControl.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMCameraControl.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMCameraControl.h	2018-04-30 19:56:24.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMCameraControl.h	2018-05-30 21:11:00.000000000 -0700
@@ -6,13 +6,14 @@
 //
 
 #import <Foundation/Foundation.h>
+#import <HomeKit/HMDefines.h>
 
 NS_ASSUME_NONNULL_BEGIN
 
 /*!
  * @abstract Represents a generic camera control.
  */
-__IOS_AVAILABLE(10_0) __WATCHOS_AVAILABLE(3_0) __TVOS_AVAILABLE(10_0)
+API_AVAILABLE(ios(10.0), tvos(10.0), watchos(3.0)) HM_MACOS_AVAILABILITY
 @interface HMCameraControl : NSObject
 
 @end
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMCameraDefines.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMCameraDefines.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMCameraDefines.h	2018-04-30 19:56:24.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMCameraDefines.h	2018-05-30 21:11:00.000000000 -0700
@@ -6,11 +6,12 @@
 //
 
 #import <Foundation/Foundation.h>
+#import <HomeKit/HMDefines.h>
 
 /*!
  * @abstract This enumeration describes the different states of a camera stream.
  */
-__IOS_AVAILABLE(10_0) __WATCHOS_AVAILABLE(3_0) __TVOS_AVAILABLE(10_0)
+API_AVAILABLE(ios(10.0), tvos(10.0), watchos(3.0)) HM_MACOS_AVAILABILITY
 typedef NS_ENUM(NSUInteger, HMCameraStreamState)
 {
     /*!
@@ -37,7 +38,7 @@
 /*!
  * @abstract This enumeration describes the setting for audio on the recipient of the camera stream.
  */
-__IOS_AVAILABLE(10_0) __WATCHOS_AVAILABLE(3_0) __TVOS_AVAILABLE(10_0)
+API_AVAILABLE(ios(10.0), tvos(10.0), watchos(3.0)) HM_MACOS_AVAILABILITY
 typedef NS_ENUM(NSUInteger, HMCameraAudioStreamSetting)
 {
     /*!
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMCameraProfile.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMCameraProfile.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMCameraProfile.h	2018-04-30 19:56:24.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMCameraProfile.h	2018-05-30 21:11:00.000000000 -0700
@@ -7,6 +7,7 @@
 
 #import <Foundation/Foundation.h>
 #import <HomeKit/HMAccessoryProfile.h>
+#import <HomeKit/HMDefines.h>
 
 NS_ASSUME_NONNULL_BEGIN
 
@@ -21,7 +22,7 @@
  *
  * @discussion Provides an interface to interact with a Camera in an Accessory.
  */
-__IOS_AVAILABLE(10_0) __WATCHOS_AVAILABLE(3_0) __TVOS_AVAILABLE(10_0)
+API_AVAILABLE(ios(10.0), tvos(10.0), watchos(3.0)) HM_MACOS_AVAILABILITY
 @interface HMCameraProfile : HMAccessoryProfile
 
 - (instancetype)init NS_UNAVAILABLE;
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMCameraSettingsControl.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMCameraSettingsControl.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMCameraSettingsControl.h	2018-04-30 19:56:24.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMCameraSettingsControl.h	2018-05-30 21:11:00.000000000 -0700
@@ -6,6 +6,7 @@
 //
 
 #import <HomeKit/HMCameraControl.h>
+#import <HomeKit/HMDefines.h>
 
 @class HMCharacteristic;
 
@@ -14,7 +15,7 @@
 /*!
  * @abstract This class can be used to control the settings on a camera.
  */
-__IOS_AVAILABLE(10_0) __WATCHOS_AVAILABLE(3_0) __TVOS_AVAILABLE(10_0)
+API_AVAILABLE(ios(10.0), tvos(10.0), watchos(3.0)) HM_MACOS_AVAILABILITY
 @interface HMCameraSettingsControl : HMCameraControl
 
 - (instancetype)init NS_UNAVAILABLE;
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMCameraSnapshot.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMCameraSnapshot.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMCameraSnapshot.h	2018-04-30 19:56:24.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMCameraSnapshot.h	2018-05-30 21:11:00.000000000 -0700
@@ -7,13 +7,14 @@
 
 #import <Foundation/Foundation.h>
 #import <HomeKit/HMCameraSource.h>
+#import <HomeKit/HMDefines.h>
 
 NS_ASSUME_NONNULL_BEGIN
 
 /*!
  * @abstract Represents a camera snapshot.
  */
-__IOS_AVAILABLE(10_0) __WATCHOS_AVAILABLE(3_0) __TVOS_AVAILABLE(10_0)
+API_AVAILABLE(ios(10.0), tvos(10.0), watchos(3.0)) HM_MACOS_AVAILABILITY
 @interface HMCameraSnapshot : HMCameraSource
 
 /*!
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMCameraSnapshotControl.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMCameraSnapshotControl.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMCameraSnapshotControl.h	2018-04-30 19:56:24.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMCameraSnapshotControl.h	2018-05-30 21:11:00.000000000 -0700
@@ -7,6 +7,7 @@
 
 #import <Foundation/Foundation.h>
 #import <HomeKit/HMCameraControl.h>
+#import <HomeKit/HMDefines.h>
 
 NS_ASSUME_NONNULL_BEGIN
 
@@ -16,7 +17,7 @@
 /*!
  * @abstract This class can be used to take an image snapshot from a camera.
  */
-__IOS_AVAILABLE(10_0) __WATCHOS_AVAILABLE(3_0) __TVOS_AVAILABLE(10_0)
+API_AVAILABLE(ios(10.0), tvos(10.0), watchos(3.0)) HM_MACOS_AVAILABILITY
 @interface HMCameraSnapshotControl : HMCameraControl
 
 /*!
@@ -40,7 +41,7 @@
 /*!
  * @brief This delegate receives updates on the camera snapshot.
  */
-__IOS_AVAILABLE(10_0) __WATCHOS_AVAILABLE(3_0) __TVOS_AVAILABLE(10_0)
+API_AVAILABLE(ios(10.0), tvos(10.0), watchos(3.0)) HM_MACOS_AVAILABILITY
 @protocol HMCameraSnapshotControlDelegate <NSObject>
 
 @optional
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMCameraSource.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMCameraSource.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMCameraSource.h	2018-04-30 19:56:24.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMCameraSource.h	2018-05-30 21:11:00.000000000 -0700
@@ -6,13 +6,14 @@
 //
 
 #import <Foundation/Foundation.h>
+#import <HomeKit/HMDefines.h>
 
 NS_ASSUME_NONNULL_BEGIN
 
 /*!
  * @brief Abstract class for source of data from a camera.
  */
-__IOS_AVAILABLE(10_0) __WATCHOS_AVAILABLE(3_0) __TVOS_AVAILABLE(10_0)
+API_AVAILABLE(ios(10.0), tvos(10.0), watchos(3.0)) HM_MACOS_AVAILABILITY
 @interface HMCameraSource : NSObject
 
 @end
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMCameraStream.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMCameraStream.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMCameraStream.h	2018-04-30 19:56:24.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMCameraStream.h	2018-05-30 21:11:00.000000000 -0700
@@ -6,6 +6,7 @@
 //
 
 #import <Foundation/Foundation.h>
+#import <HomeKit/HMDefines.h>
 #import <HomeKit/HMCameraSource.h>
 #import <HomeKit/HMCameraDefines.h>
 
@@ -14,13 +15,13 @@
 /*!
  * @abstract Represents a camera stream.
  */
-__IOS_AVAILABLE(10_0) __WATCHOS_AVAILABLE(3_0) __TVOS_AVAILABLE(10_0)
+API_AVAILABLE(ios(10.0), tvos(10.0), watchos(3.0)) HM_MACOS_AVAILABILITY
 @interface HMCameraStream : HMCameraSource
 
 /*!
  * @brief Represents the audio setting for the current stream.
  */
-@property (assign, nonatomic, readonly) HMCameraAudioStreamSetting audioStreamSetting __TVOS_PROHIBITED;
+@property (assign, nonatomic, readonly) HMCameraAudioStreamSetting audioStreamSetting API_PROHIBITED(tvos);
 
 /*!
  * @brief Sets the audio stream setting.
@@ -28,7 +29,7 @@
  * @param audioStreamSetting New audio stream setting.
  *
  */
-- (void)setAudioStreamSetting:(HMCameraAudioStreamSetting)audioStreamSetting __TVOS_PROHIBITED API_DEPRECATED_WITH_REPLACEMENT("updateAudioStreamSetting:completionHandler:", ios(10.0, 10.0), watchos(3.0, 3.0));
+- (void)setAudioStreamSetting:(HMCameraAudioStreamSetting)audioStreamSetting  API_DEPRECATED_WITH_REPLACEMENT("updateAudioStreamSetting:completionHandler:", ios(10.0, 10.0), watchos(3.0, 3.0)) API_PROHIBITED(tvos);
 
 /*!
  * @brief Updates the settings of the audio stream.
@@ -39,7 +40,7 @@
  *                   The NSError provides more information on the status of the request, error
  *                   will be nil on success.
  */
-- (void)updateAudioStreamSetting:(HMCameraAudioStreamSetting)audioStreamSetting completionHandler:(void (^)(NSError * __nullable error))completion __TVOS_PROHIBITED;
+- (void)updateAudioStreamSetting:(HMCameraAudioStreamSetting)audioStreamSetting completionHandler:(void (^)(NSError * __nullable error))completion API_PROHIBITED(tvos);
 
 @end
 
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMCameraStreamControl.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMCameraStreamControl.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMCameraStreamControl.h	2018-04-30 19:56:24.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMCameraStreamControl.h	2018-05-30 21:11:00.000000000 -0700
@@ -5,6 +5,7 @@
 //  Copyright © 2016 Apple Inc. All rights reserved.
 //
 
+#import <HomeKit/HMDefines.h>
 #import <HomeKit/HMCameraControl.h>
 #import <HomeKit/HMCameraDefines.h>
 
@@ -18,7 +19,7 @@
 /*!
  * @abstract This class can be used to control the stream from a camera.
  */
-__IOS_AVAILABLE(10_0) __WATCHOS_AVAILABLE(3_0) __TVOS_AVAILABLE(10_0)
+API_AVAILABLE(ios(10.0), tvos(10.0), watchos(3.0)) HM_MACOS_AVAILABILITY
 @interface HMCameraStreamControl : HMCameraControl
 
 /*!
@@ -52,7 +53,7 @@
 /*!
  * @brief This delegate receives updates on the camera stream.
  */
-__IOS_AVAILABLE(10_0) __WATCHOS_AVAILABLE(3_0) __TVOS_AVAILABLE(10_0)
+API_AVAILABLE(ios(10.0), tvos(10.0), watchos(3.0)) HM_MACOS_AVAILABILITY
 @protocol HMCameraStreamControlDelegate <NSObject>
 
 @optional
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMCameraView.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMCameraView.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMCameraView.h	2018-04-30 19:56:24.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMCameraView.h	2018-05-30 21:11:00.000000000 -0700
@@ -6,17 +6,21 @@
 //
 
 #import <Foundation/Foundation.h>
+#import <HomeKit/HMDefines.h>
 
-#import <UIKit/UIKit.h>
+#if __has_include(<UIKit/UIView.h>)
 
 @class HMCameraSource;
 
+#import <UIKit/UIKit.h>
+
 NS_ASSUME_NONNULL_BEGIN
 
 /*!
  * @abstract This view can render a camera source.
  */
-__IOS_AVAILABLE(10_0) __WATCHOS_PROHIBITED __TVOS_AVAILABLE(10_0)
+
+API_AVAILABLE(ios(10.0), tvos(10.0)) API_PROHIBITED(watchos)
 @interface HMCameraView : UIView
 
 /*!
@@ -27,3 +31,5 @@
 @end
 
 NS_ASSUME_NONNULL_END
+
+#endif
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMCharacteristic.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMCharacteristic.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMCharacteristic.h	2018-04-30 19:56:24.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMCharacteristic.h	2018-05-30 21:11:26.000000000 -0700
@@ -16,7 +16,7 @@
 /*!
  * @brief Represent a characteristic on a service of an accessory.
  */
-NS_CLASS_AVAILABLE_IOS(8_0) __WATCHOS_AVAILABLE(2_0) __TVOS_AVAILABLE(10_0)
+API_AVAILABLE(ios(8.0), tvos(10.0), watchos(2.0)) HM_MACOS_AVAILABILITY
 @interface HMCharacteristic : NSObject
 
 /*!
@@ -27,7 +27,7 @@
 /*!
  * @brief The localized description of the characteristic.
  */
-@property(readonly, copy, nonatomic) NSString *localizedDescription NS_AVAILABLE_IOS(9_0);
+@property(readonly, copy, nonatomic) NSString *localizedDescription API_AVAILABLE(ios(9.0));
 
 /*!
  * @brief Service that contains this characteristic.
@@ -65,7 +65,7 @@
 /*!
  * @brief A unique identifier for the characteristic.
  */
-@property(readonly, copy, nonatomic) NSUUID *uniqueIdentifier NS_AVAILABLE_IOS(9_0);
+@property(readonly, copy, nonatomic) NSUUID *uniqueIdentifier API_AVAILABLE(ios(9.0));
 
 
 /*!
@@ -114,7 +114,7 @@
  *                   The NSError provides more information on the status of the request, error
  *                   will be nil on success.
  */
-- (void)updateAuthorizationData:(nullable NSData *)data completionHandler:(void (^)(NSError * __nullable error))completion __WATCHOS_PROHIBITED __TVOS_PROHIBITED;
+- (void)updateAuthorizationData:(nullable NSData *)data completionHandler:(void (^)(NSError * __nullable error))completion API_PROHIBITED(watchos, tvos);
 
 @end
 
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMCharacteristicDefines.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMCharacteristicDefines.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMCharacteristicDefines.h	2018-04-30 19:56:24.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMCharacteristicDefines.h	2018-05-30 21:11:26.000000000 -0700
@@ -3,6 +3,8 @@
 //
 // Copyright (c) 2013-2015 Apple Inc. All rights reserved.
 
+#import <HomeKit/HMDefines.h>
+
 /*!
  * @group Characteristic Valid Values
  *
@@ -24,7 +26,7 @@
     HMCharacteristicValueDoorStateOpening,
     HMCharacteristicValueDoorStateClosing,
     HMCharacteristicValueDoorStateStopped,
-} NS_ENUM_AVAILABLE_IOS(8_0) __WATCHOS_AVAILABLE(2_0) __TVOS_AVAILABLE(10_0);
+} API_AVAILABLE(ios(8.0), tvos(10.0), watchos(2.0)) HM_MACOS_AVAILABILITY;
 
 /*!
  @enum      HMCharacteristicValueHeatingCooling
@@ -39,7 +41,7 @@
     HMCharacteristicValueHeatingCoolingHeat,
     HMCharacteristicValueHeatingCoolingCool,
     HMCharacteristicValueHeatingCoolingAuto,
-} NS_ENUM_AVAILABLE_IOS(8_0) __WATCHOS_AVAILABLE(2_0) __TVOS_AVAILABLE(10_0);
+} API_AVAILABLE(ios(8.0), tvos(10.0), watchos(2.0)) HM_MACOS_AVAILABILITY;
 
 /*!
  @enum      HMCharacteristicValueRotationDirection
@@ -50,7 +52,7 @@
 typedef NS_ENUM(NSInteger, HMCharacteristicValueRotationDirection) {
     HMCharacteristicValueRotationDirectionClockwise = 0,
     HMCharacteristicValueRotationDirectionCounterClockwise,
-} NS_ENUM_AVAILABLE_IOS(8_0) __WATCHOS_AVAILABLE(2_0) __TVOS_AVAILABLE(10_0);
+} API_AVAILABLE(ios(8.0), tvos(10.0), watchos(2.0)) HM_MACOS_AVAILABILITY;
 
 /*!
  @enum      HMCharacteristicValueTemperatureUnit
@@ -61,7 +63,7 @@
 typedef NS_ENUM(NSInteger, HMCharacteristicValueTemperatureUnit) {
     HMCharacteristicValueTemperatureUnitCelsius = 0,
     HMCharacteristicValueTemperatureUnitFahrenheit,
-} NS_ENUM_AVAILABLE_IOS(8_0) __WATCHOS_AVAILABLE(2_0) __TVOS_AVAILABLE(10_0);
+} API_AVAILABLE(ios(8.0), tvos(10.0), watchos(2.0)) HM_MACOS_AVAILABILITY;
 
 /*!
  @enum      HMCharacteristicValueLockMechanismState
@@ -76,7 +78,7 @@
     HMCharacteristicValueLockMechanismStateSecured,
     HMCharacteristicValueLockMechanismStateJammed,
     HMCharacteristicValueLockMechanismStateUnknown,
-} NS_ENUM_AVAILABLE_IOS(8_0) __WATCHOS_AVAILABLE(2_0) __TVOS_AVAILABLE(10_0);
+} API_AVAILABLE(ios(8.0), tvos(10.0), watchos(2.0)) HM_MACOS_AVAILABILITY;
 
 /*!
  @enum      HMCharacteristicValueLockMechanismLastKnownAction
@@ -105,7 +107,7 @@
     HMCharacteristicValueLockMechanismLastKnownActionSecuredWithAutomaticSecureTimeout,
     HMCharacteristicValueLockMechanismLastKnownActionSecuredUsingPhysicalMovement,
     HMCharacteristicValueLockMechanismLastKnownActionUnsecuredUsingPhysicalMovement,
-} NS_ENUM_AVAILABLE_IOS(8_0) __WATCHOS_AVAILABLE(2_0) __TVOS_AVAILABLE(10_0);
+} API_AVAILABLE(ios(8.0), tvos(10.0), watchos(2.0)) HM_MACOS_AVAILABILITY;
 
 
 /*!
@@ -117,7 +119,7 @@
 typedef NS_ENUM(NSInteger, HMCharacteristicValueAirParticulateSize) {
     HMCharacteristicValueAirParticulateSize2_5 = 0,
     HMCharacteristicValueAirParticulateSize10,
-} NS_ENUM_AVAILABLE_IOS(9_0) __WATCHOS_AVAILABLE(2_0) __TVOS_AVAILABLE(10_0);
+} API_AVAILABLE(ios(9.0), tvos(10.0), watchos(2.0)) HM_MACOS_AVAILABILITY;
 
 
 /*!
@@ -137,7 +139,7 @@
     HMCharacteristicValueAirQualityFair,
     HMCharacteristicValueAirQualityInferior,
     HMCharacteristicValueAirQualityPoor,
-} NS_ENUM_AVAILABLE_IOS(9_0) __WATCHOS_AVAILABLE(2_0) __TVOS_AVAILABLE(10_0);
+} API_AVAILABLE(ios(9.0), tvos(10.0), watchos(2.0)) HM_MACOS_AVAILABILITY;
 
 
 /*!
@@ -151,7 +153,7 @@
     HMCharacteristicValuePositionStateClosing = 0,
     HMCharacteristicValuePositionStateOpening,
     HMCharacteristicValuePositionStateStopped,
-} NS_ENUM_AVAILABLE_IOS(9_0) __WATCHOS_AVAILABLE(2_0) __TVOS_AVAILABLE(10_0);
+} API_AVAILABLE(ios(9.0), tvos(10.0), watchos(2.0)) HM_MACOS_AVAILABILITY;
 
 
 /*!
@@ -169,7 +171,7 @@
     HMCharacteristicValueCurrentSecuritySystemStateNightArm,
     HMCharacteristicValueCurrentSecuritySystemStateDisarmed,
     HMCharacteristicValueCurrentSecuritySystemStateTriggered,
-} NS_ENUM_AVAILABLE_IOS(9_0) __WATCHOS_AVAILABLE(2_0) __TVOS_AVAILABLE(10_0);
+} API_AVAILABLE(ios(9.0), tvos(10.0), watchos(2.0)) HM_MACOS_AVAILABILITY;
 
 
 /*!
@@ -185,7 +187,7 @@
     HMCharacteristicValueTargetSecuritySystemStateAwayArm,
     HMCharacteristicValueTargetSecuritySystemStateNightArm,
     HMCharacteristicValueTargetSecuritySystemStateDisarm,
-} NS_ENUM_AVAILABLE_IOS(9_0) __WATCHOS_AVAILABLE(2_0) __TVOS_AVAILABLE(10_0);
+} API_AVAILABLE(ios(9.0), tvos(10.0), watchos(2.0)) HM_MACOS_AVAILABILITY;
 
 /*!
  @enum      HMCharacteristicValueBatteryStatus
@@ -196,7 +198,7 @@
 typedef NS_ENUM(NSInteger, HMCharacteristicValueBatteryStatus) {
     HMCharacteristicValueBatteryStatusNormal = 0,
     HMCharacteristicValueBatteryStatusLow,
-} NS_ENUM_AVAILABLE_IOS(10_0) __WATCHOS_AVAILABLE(3_0) __TVOS_AVAILABLE(10_0);
+} API_AVAILABLE(ios(10.0), tvos(10.0), watchos(3.0)) HM_MACOS_AVAILABILITY;
 
 /*!
  @enum      HMCharacteristicValueJammedStatus
@@ -207,7 +209,7 @@
 typedef NS_ENUM(NSInteger, HMCharacteristicValueJammedStatus) {
     HMCharacteristicValueJammedStatusNone = 0,
     HMCharacteristicValueJammedStatusJammed,
-} NS_ENUM_AVAILABLE_IOS(10_0) __WATCHOS_AVAILABLE(3_0) __TVOS_AVAILABLE(10_0);
+} API_AVAILABLE(ios(10.0), tvos(10.0), watchos(3.0)) HM_MACOS_AVAILABILITY;
 
 /*!
  @enum      HMCharacteristicValueTamperStatus
@@ -218,7 +220,7 @@
 typedef NS_ENUM(NSInteger, HMCharacteristicValueTamperedStatus) {
     HMCharacteristicValueTamperedStatusNone = 0,
     HMCharacteristicValueTamperedStatusTampered,
-} NS_ENUM_AVAILABLE_IOS(10_0) __WATCHOS_AVAILABLE(3_0) __TVOS_AVAILABLE(10_0);
+} API_AVAILABLE(ios(10.0), tvos(10.0), watchos(3.0)) HM_MACOS_AVAILABILITY;
 
 /*!
  @enum      HMCharacteristicValueLeakDetectionStatus
@@ -229,7 +231,7 @@
 typedef NS_ENUM(NSInteger, HMCharacteristicValueLeakStatus) {
     HMCharacteristicValueLeakStatusNone = 0,
     HMCharacteristicValueLeakStatusDetected,
-} NS_ENUM_AVAILABLE_IOS(10_0) __WATCHOS_AVAILABLE(3_0) __TVOS_AVAILABLE(10_0);
+} API_AVAILABLE(ios(10.0), tvos(10.0), watchos(3.0)) HM_MACOS_AVAILABILITY;
 
 /*!
  @enum      HMCharacteristicValueSmokeDetectionStatus
@@ -240,7 +242,7 @@
 typedef NS_ENUM(NSInteger, HMCharacteristicValueSmokeDetectionStatus) {
     HMCharacteristicValueSmokeDetectionStatusNone = 0,
     HMCharacteristicValueSmokeDetectionStatusDetected,
-} NS_ENUM_AVAILABLE_IOS(10_0) __WATCHOS_AVAILABLE(3_0) __TVOS_AVAILABLE(10_0);
+} API_AVAILABLE(ios(10.0), tvos(10.0), watchos(3.0)) HM_MACOS_AVAILABILITY;
 
 /*!
  @enum      HMCharacteristicValueChargingState
@@ -252,8 +254,8 @@
 typedef NS_ENUM(NSInteger, HMCharacteristicValueChargingState) {
     HMCharacteristicValueChargingStateNone = 0,
     HMCharacteristicValueChargingStateInProgress,
-    HMCharacteristicValueChargingStateNotChargeable NS_ENUM_AVAILABLE_IOS(10_2) __WATCHOS_AVAILABLE(3_1_1) __TVOS_AVAILABLE(10_1),
-} NS_ENUM_AVAILABLE_IOS(10_0) __WATCHOS_AVAILABLE(3_0) __TVOS_AVAILABLE(10_0);
+    HMCharacteristicValueChargingStateNotChargeable  API_AVAILABLE(ios(10.2), tvos(10.1), watchos(3.1.1)),  
+} API_AVAILABLE(ios(10.0), tvos(10.0), watchos(3.0)) HM_MACOS_AVAILABILITY;
 
 
 /*!
@@ -265,7 +267,7 @@
 typedef NS_ENUM(NSInteger, HMCharacteristicValueContactState) {
     HMCharacteristicValueContactStateDetected = 0,
     HMCharacteristicValueContactStateNone,
-} NS_ENUM_AVAILABLE_IOS(10_0) __WATCHOS_AVAILABLE(3_0) __TVOS_AVAILABLE(10_0);
+} API_AVAILABLE(ios(10.0), tvos(10.0), watchos(3.0)) HM_MACOS_AVAILABILITY;
 
 /*!
  @enum      HMCharacteristicValueStatusFault
@@ -276,7 +278,7 @@
 typedef NS_ENUM(NSInteger, HMCharacteristicValueStatusFault) {
     HMCharacteristicValueStatusFaultNoFault = 0,
     HMCharacteristicValueStatusFaultGeneralFault,
-} NS_ENUM_AVAILABLE_IOS(10_0) __WATCHOS_AVAILABLE(3_0) __TVOS_AVAILABLE(10_0);
+} API_AVAILABLE(ios(10.0), tvos(10.0), watchos(3.0)) HM_MACOS_AVAILABILITY;
 
 /*!
  @enum      HMCharacteristicValueCarbonMonoxideDetectionStatus
@@ -287,7 +289,7 @@
 typedef NS_ENUM(NSInteger, HMCharacteristicValueCarbonMonoxideDetectionStatus) {
     HMCharacteristicValueCarbonMonoxideDetectionStatusNotDetected = 0,
     HMCharacteristicValueCarbonMonoxideDetectionStatusDetected,
-} NS_ENUM_AVAILABLE_IOS(10_0) __WATCHOS_AVAILABLE(3_0) __TVOS_AVAILABLE(10_0);
+} API_AVAILABLE(ios(10.0), tvos(10.0), watchos(3.0)) HM_MACOS_AVAILABILITY;
 
 /*!
  @enum      HMCharacteristicValueCarbonDioxideDetectionStatus
@@ -298,7 +300,7 @@
 typedef NS_ENUM(NSInteger, HMCharacteristicValueCarbonDioxideDetectionStatus) {
     HMCharacteristicValueCarbonDioxideDetectionStatusNotDetected = 0,
     HMCharacteristicValueCarbonDioxideDetectionStatusDetected,
-} NS_ENUM_AVAILABLE_IOS(10_0) __WATCHOS_AVAILABLE(3_0) __TVOS_AVAILABLE(10_0);
+} API_AVAILABLE(ios(10.0), tvos(10.0), watchos(3.0)) HM_MACOS_AVAILABILITY;
 
 /*!
  @enum      HMCharacteristicValueOccupancyStatus
@@ -309,7 +311,7 @@
 typedef NS_ENUM(NSInteger, HMCharacteristicValueOccupancyStatus) {
     HMCharacteristicValueOccupancyStatusNotOccupied = 0,
     HMCharacteristicValueOccupancyStatusOccupied,
-} NS_ENUM_AVAILABLE_IOS(10_0) __WATCHOS_AVAILABLE(3_0) __TVOS_AVAILABLE(10_0);
+} API_AVAILABLE(ios(10.0), tvos(10.0), watchos(3.0)) HM_MACOS_AVAILABILITY;
 
 /*!
  @enum      HMCharacteristicValueSecuritySystemAlarmType
@@ -320,7 +322,7 @@
 typedef NS_ENUM(NSInteger, HMCharacteristicValueSecuritySystemAlarmType) {
     HMCharacteristicValueSecuritySystemAlarmTypeNoAlarm = 0,
     HMCharacteristicValueSecuritySystemAlarmTypeUnknown,
-} NS_ENUM_AVAILABLE_IOS(10_0) __WATCHOS_AVAILABLE(3_0) __TVOS_AVAILABLE(10_0);
+} API_AVAILABLE(ios(10.0), tvos(10.0), watchos(3.0)) HM_MACOS_AVAILABILITY;
 
 
 /*!
@@ -332,7 +334,7 @@
 typedef NS_ENUM(NSInteger, HMCharacteristicValueLockPhysicalControlsState) {
     HMCharacteristicValueLockPhysicalControlsStateNotLocked = 0,
     HMCharacteristicValueLockPhysicalControlsStateLocked,
-} NS_ENUM_AVAILABLE_IOS(10_2) __WATCHOS_AVAILABLE(3_1_1) __TVOS_AVAILABLE(10_1);
+} API_AVAILABLE(ios(10.2), tvos(10.1), watchos(3.1.1)) HM_MACOS_AVAILABILITY;
 
 /*!
  @enum      HMCharacteristicValueCurrentAirPurifierState
@@ -345,7 +347,7 @@
     HMCharacteristicValueCurrentAirPurifierStateInactive = 0,
     HMCharacteristicValueCurrentAirPurifierStateIdle,
     HMCharacteristicValueCurrentAirPurifierStateActive,
-} NS_ENUM_AVAILABLE_IOS(10_2) __WATCHOS_AVAILABLE(3_1_1) __TVOS_AVAILABLE(10_1);
+} API_AVAILABLE(ios(10.2), tvos(10.1), watchos(3.1.1)) HM_MACOS_AVAILABILITY;
 
 /*!
  @enum      HMCharacteristicValueTargetAirPurifierState
@@ -356,7 +358,7 @@
 typedef NS_ENUM(NSInteger, HMCharacteristicValueTargetAirPurifierState) {
     HMCharacteristicValueTargetAirPurifierStateManual = 0,
     HMCharacteristicValueTargetAirPurifierStateAutomatic,
-} NS_ENUM_AVAILABLE_IOS(10_2) __WATCHOS_AVAILABLE(3_1_1) __TVOS_AVAILABLE(10_1);
+} API_AVAILABLE(ios(10.2), tvos(10.1), watchos(3.1.1)) HM_MACOS_AVAILABILITY;
 
 /*!
  @enum      HMCharacteristicValueCurrentSlatState
@@ -369,7 +371,7 @@
     HMCharacteristicValueCurrentSlatStateStationary = 0,
     HMCharacteristicValueCurrentSlatStateJammed,
     HMCharacteristicValueCurrentSlatStateOscillating,
-} NS_ENUM_AVAILABLE_IOS(10_2) __WATCHOS_AVAILABLE(3_1_1) __TVOS_AVAILABLE(10_1);
+} API_AVAILABLE(ios(10.2), tvos(10.1), watchos(3.1.1)) HM_MACOS_AVAILABILITY;
 
 /*!
  @enum      HMCharacteristicValueSlatType
@@ -380,7 +382,7 @@
 typedef NS_ENUM(NSInteger, HMCharacteristicValueSlatType) {
     HMCharacteristicValueSlatTypeHorizontal = 0,
     HMCharacteristicValueSlatTypeVertical,
-} NS_ENUM_AVAILABLE_IOS(10_2) __WATCHOS_AVAILABLE(3_1_1) __TVOS_AVAILABLE(10_1);
+} API_AVAILABLE(ios(10.2), tvos(10.1), watchos(3.1.1)) HM_MACOS_AVAILABILITY;
 
 /*!
  @enum      HMCharacteristicValueFilterChange
@@ -391,7 +393,7 @@
 typedef NS_ENUM(NSInteger, HMCharacteristicValueFilterChange) {
     HMCharacteristicValueFilterChangeNotNeeded = 0,
     HMCharacteristicValueFilterChangeNeeded,
-} NS_ENUM_AVAILABLE_IOS(10_2) __WATCHOS_AVAILABLE(3_1_1) __TVOS_AVAILABLE(10_1);
+} API_AVAILABLE(ios(10.2), tvos(10.1), watchos(3.1.1)) HM_MACOS_AVAILABILITY;
 
 /*!
  @enum      HMCharacteristicValueCurrentFanState
@@ -404,7 +406,7 @@
     HMCharacteristicValueCurrentFanStateInactive = 0,
     HMCharacteristicValueCurrentFanStateIdle,
     HMCharacteristicValueCurrentFanStateActive,
-} NS_ENUM_AVAILABLE_IOS(10_2) __WATCHOS_AVAILABLE(3_1_1) __TVOS_AVAILABLE(10_1);
+} API_AVAILABLE(ios(10.2), tvos(10.1), watchos(3.1.1)) HM_MACOS_AVAILABILITY;
 
 /*!
  @enum      HMCharacteristicValueTargetFanState
@@ -415,7 +417,7 @@
 typedef NS_ENUM(NSInteger, HMCharacteristicValueTargetFanState) {
     HMCharacteristicValueTargetFanStateManual = 0,
     HMCharacteristicValueTargetFanStateAutomatic,
-} NS_ENUM_AVAILABLE_IOS(10_2) __WATCHOS_AVAILABLE(3_1_1) __TVOS_AVAILABLE(10_1);
+} API_AVAILABLE(ios(10.2), tvos(10.1), watchos(3.1.1)) HM_MACOS_AVAILABILITY;
 
 /*!
  @enum      HMCharacteristicValueCurrentHeaterCoolerState
@@ -430,7 +432,7 @@
     HMCharacteristicValueCurrentHeaterCoolerStateIdle,
     HMCharacteristicValueCurrentHeaterCoolerStateHeating,
     HMCharacteristicValueCurrentHeaterCoolerStateCooling,
-} NS_ENUM_AVAILABLE_IOS(10_2) __WATCHOS_AVAILABLE(3_1_1) __TVOS_AVAILABLE(10_1);
+} API_AVAILABLE(ios(10.2), tvos(10.1), watchos(3.1.1)) HM_MACOS_AVAILABILITY;
 
 /*!
  @enum      HMCharacteristicValueTargetHeaterCoolerState
@@ -443,7 +445,7 @@
     HMCharacteristicValueTargetHeaterCoolerStateAutomatic = 0,
     HMCharacteristicValueTargetHeaterCoolerStateHeat,
     HMCharacteristicValueTargetHeaterCoolerStateCool,
-} NS_ENUM_AVAILABLE_IOS(10_2) __WATCHOS_AVAILABLE(3_1_1) __TVOS_AVAILABLE(10_1);
+} API_AVAILABLE(ios(10.2), tvos(10.1), watchos(3.1.1)) HM_MACOS_AVAILABILITY;
 
 /*!
  @enum      HMCharacteristicValueCurrentHumidifierDehumidifierState
@@ -458,7 +460,7 @@
     HMCharacteristicValueCurrentHumidifierDehumidifierStateIdle,
     HMCharacteristicValueCurrentHumidifierDehumidifierStateHumidifying,
     HMCharacteristicValueCurrentHumidifierDehumidifierStateDehumidifying,
-} NS_ENUM_AVAILABLE_IOS(10_2) __WATCHOS_AVAILABLE(3_1_1) __TVOS_AVAILABLE(10_1);
+} API_AVAILABLE(ios(10.2), tvos(10.1), watchos(3.1.1)) HM_MACOS_AVAILABILITY;
 
 /*!
  @enum      HMCharacteristicValueTargetHumidifierDehumidifierState
@@ -471,7 +473,7 @@
     HMCharacteristicValueTargetHumidifierDehumidifierStateAutomatic = 0,
     HMCharacteristicValueTargetHumidifierDehumidifierStateHumidify,
     HMCharacteristicValueTargetHumidifierDehumidifierStateDehumidify,
-} NS_ENUM_AVAILABLE_IOS(10_2) __WATCHOS_AVAILABLE(3_1_1) __TVOS_AVAILABLE(10_1);
+} API_AVAILABLE(ios(10.2), tvos(10.1), watchos(3.1.1)) HM_MACOS_AVAILABILITY;
 
 /*!
  @enum      HMCharacteristicValueSwingMode
@@ -482,7 +484,7 @@
 typedef NS_ENUM(NSInteger, HMCharacteristicValueSwingMode) {
     HMCharacteristicValueSwingModeDisabled = 0,
     HMCharacteristicValueSwingModeEnabled,
-} NS_ENUM_AVAILABLE_IOS(10_2) __WATCHOS_AVAILABLE(3_1_1) __TVOS_AVAILABLE(10_1);
+} API_AVAILABLE(ios(10.2), tvos(10.1), watchos(3.1.1)) HM_MACOS_AVAILABILITY;
 
 /*!
  @enum      HMCharacteristicValueActivationState
@@ -493,7 +495,7 @@
 typedef NS_ENUM(NSInteger, HMCharacteristicValueActivationState) {
     HMCharacteristicValueActivationStateInactive = 0,
     HMCharacteristicValueActivationStateActive,
-} NS_ENUM_AVAILABLE_IOS(10_2) __WATCHOS_AVAILABLE(3_1_1) __TVOS_AVAILABLE(10_1);
+} API_AVAILABLE(ios(10.2), tvos(10.1), watchos(3.1.1)) HM_MACOS_AVAILABILITY;
 
 /*!
  @enum      HMCharacteristicValueInputEvent
@@ -506,7 +508,7 @@
     HMCharacteristicValueInputEventSinglePress = 0,
     HMCharacteristicValueInputEventDoublePress,
     HMCharacteristicValueInputEventLongPress,
-} NS_ENUM_AVAILABLE_IOS(10_3) __WATCHOS_AVAILABLE(3_2) __TVOS_AVAILABLE(10_2);
+} API_AVAILABLE(ios(10.3), tvos(10.2), watchos(3.2)) HM_MACOS_AVAILABILITY;
 
 /*!
  @enum      HMCharacteristicValueLabelNamespace
@@ -517,7 +519,7 @@
 typedef NS_ENUM(NSInteger, HMCharacteristicValueLabelNamespace) {
     HMCharacteristicValueLabelNamespaceDot = 0,
     HMCharacteristicValueLabelNamespaceNumeral,
-} NS_ENUM_AVAILABLE_IOS(10_3) __WATCHOS_AVAILABLE(3_2) __TVOS_AVAILABLE(10_2);
+} API_AVAILABLE(ios(10.3), tvos(10.2), watchos(3.2)) HM_MACOS_AVAILABILITY;
 
 /*!
  @enum      HMCharacteristicValueProgramMode
@@ -530,7 +532,7 @@
     HMCharacteristicValueProgramModeNotScheduled = 0,
     HMCharacteristicValueProgramModeScheduled,
     HMCharacteristicValueProgramModeScheduleOverriddenToManual,
-} API_AVAILABLE(ios(11.2), watchos(4.2), tvos(11.2));
+} API_AVAILABLE(ios(11.2), watchos(4.2), tvos(11.2)) HM_MACOS_AVAILABILITY;
 
 /*!
  @enum      HMCharacteristicValueUsageState
@@ -541,7 +543,7 @@
 typedef NS_ENUM(NSInteger, HMCharacteristicValueUsageState) {
     HMCharacteristicValueUsageStateNotInUse = 0,
     HMCharacteristicValueUsageStateInUse,
-} API_AVAILABLE(ios(11.2), watchos(4.2), tvos(11.2));
+} API_AVAILABLE(ios(11.2), watchos(4.2), tvos(11.2)) HM_MACOS_AVAILABILITY;
 
 /*!
  @enum      HMCharacteristicValueValveType
@@ -556,7 +558,7 @@
     HMCharacteristicValueValveTypeIrrigation,
     HMCharacteristicValueValveTypeShowerHead,
     HMCharacteristicValueValveTypeWaterFaucet,
-} API_AVAILABLE(ios(11.2), watchos(4.2), tvos(11.2));
+} API_AVAILABLE(ios(11.2), watchos(4.2), tvos(11.2)) HM_MACOS_AVAILABILITY;
 
 /*!
  @enum      HMCharacteristicValueConfigurationState
@@ -567,4 +569,4 @@
 typedef NS_ENUM(NSInteger, HMCharacteristicValueConfigurationState) {
     HMCharacteristicValueConfigurationStateNotConfigured = 0,
     HMCharacteristicValueConfigurationStateConfigured,
-} API_AVAILABLE(ios(11.2), watchos(4.2), tvos(11.2));
+} API_AVAILABLE(ios(11.2), watchos(4.2), tvos(11.2)) HM_MACOS_AVAILABILITY;
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMCharacteristicEvent.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMCharacteristicEvent.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMCharacteristicEvent.h	2018-04-30 19:56:24.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMCharacteristicEvent.h	2018-05-30 21:11:00.000000000 -0700
@@ -4,6 +4,7 @@
 // Copyright (c) 2015 Apple Inc. All rights reserved.
 
 #import <Foundation/Foundation.h>
+#import <HomeKit/HMDefines.h>
 #import <HomeKit/HMEvent.h>
 
 NS_ASSUME_NONNULL_BEGIN
@@ -14,7 +15,7 @@
  * @brief This class represents an event that is evaluated based on the value of a characteristic
  *        set to a particular value.
  */
-NS_CLASS_AVAILABLE_IOS(9_0) __WATCHOS_AVAILABLE(2_0) __TVOS_AVAILABLE(10_0)
+API_AVAILABLE(ios(9.0), tvos(10.0), watchos(2.0)) HM_MACOS_AVAILABILITY
 @interface HMCharacteristicEvent<TriggerValueType : id<NSCopying>> : HMEvent <NSCopying, NSMutableCopying>
 
 - (instancetype)init NS_UNAVAILABLE;
@@ -32,7 +33,7 @@
  * @return Instance object representing the characteristic event.
  */
 - (instancetype)initWithCharacteristic:(HMCharacteristic *)characteristic
-                          triggerValue:(nullable TriggerValueType)triggerValue __WATCHOS_PROHIBITED __TVOS_PROHIBITED;
+                          triggerValue:(nullable TriggerValueType)triggerValue API_PROHIBITED(watchos, tvos);
 
 /*!
  * @brief The characteristic associated with the event.
@@ -56,18 +57,15 @@
  *                   The NSError provides more information on the status of the request, error
  *                   will be nil on success.
  */
-- (void)updateTriggerValue:(nullable TriggerValueType)triggerValue completionHandler:(void (^)(NSError * __nullable error))completion NS_DEPRECATED_IOS(9_0, 11_0) __WATCHOS_PROHIBITED __TVOS_PROHIBITED;
+- (void)updateTriggerValue:(nullable TriggerValueType)triggerValue completionHandler:(void (^)(NSError * __nullable error))completion API_PROHIBITED(watchos, tvos) API_DEPRECATED("No longer supported.", ios(9.0, 11.0));
 
 @end
 
-
-
-
 /*!
  * @brief This class represents an event that is evaluated based on the value of a characteristic
  *        set to a particular value.
  */
-API_AVAILABLE(ios(11.0), watchos(4.0), tvos(11.0))
+API_AVAILABLE(ios(11.0), watchos(4.0), tvos(11.0)) HM_MACOS_AVAILABILITY
 @interface HMMutableCharacteristicEvent<TriggerValueType : id<NSCopying>> : HMCharacteristicEvent
 
 - (instancetype)init NS_UNAVAILABLE;
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMCharacteristicMetadata.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMCharacteristicMetadata.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMCharacteristicMetadata.h	2018-04-30 19:17:28.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMCharacteristicMetadata.h	2018-05-31 01:39:46.000000000 -0700
@@ -15,7 +15,7 @@
  *		  further information about a characteristic’s value, which can be used
  * 		  for presentation purposes.
  */
-NS_CLASS_AVAILABLE_IOS(8_0) __WATCHOS_AVAILABLE(2_0) __TVOS_AVAILABLE(10_0)
+API_AVAILABLE(ios(8.0), tvos(10.0), watchos(2.0)) HM_MACOS_AVAILABILITY
 @interface HMCharacteristicMetadata : NSObject
 
 /*!
@@ -56,7 +56,7 @@
 /*!
  * @brief The subset of valid values supported by the characteristic when the format is unsigned integral type.
  */
-@property(readonly, copy, nonatomic, nullable) NSArray<NSNumber *> *validValues NS_AVAILABLE_IOS(10_0) __WATCHOS_AVAILABLE(3_0) __TVOS_AVAILABLE(10_0);;
+@property(readonly, copy, nonatomic, nullable) NSArray<NSNumber *> *validValues API_AVAILABLE(ios(10.0), tvos(10.0), watchos(3.0));
 
 @end
 
@@ -69,84 +69,84 @@
  *
  * @discussion The value is an NSNumber containing the boolean value.
  */
-HM_EXTERN NSString * const HMCharacteristicMetadataFormatBool NS_AVAILABLE_IOS(8_0) __WATCHOS_AVAILABLE(2_0) __TVOS_AVAILABLE(10_0);
+HM_EXTERN NSString * const HMCharacteristicMetadataFormatBool API_AVAILABLE(ios(8.0), tvos(10.0), watchos(2.0)) HM_MACOS_AVAILABILITY;
 
 /*!
  * @brief Describes that the value format is an integer.
  *
  * @discussion The value is an NSNumber containing a signed 32-bit integer with a range [-2147483648, 2147483647].
  */
-HM_EXTERN NSString * const HMCharacteristicMetadataFormatInt NS_AVAILABLE_IOS(8_0) __WATCHOS_AVAILABLE(2_0) __TVOS_AVAILABLE(10_0);
+HM_EXTERN NSString * const HMCharacteristicMetadataFormatInt API_AVAILABLE(ios(8.0), tvos(10.0), watchos(2.0)) HM_MACOS_AVAILABILITY;
 
 /*!
  * @brief Describes that the value format is a float.
  *
  * @discussion The value is an NSNumber containing a 32-bit float.
  */
-HM_EXTERN NSString * const HMCharacteristicMetadataFormatFloat NS_AVAILABLE_IOS(8_0) __WATCHOS_AVAILABLE(2_0) __TVOS_AVAILABLE(10_0);
+HM_EXTERN NSString * const HMCharacteristicMetadataFormatFloat API_AVAILABLE(ios(8.0), tvos(10.0), watchos(2.0)) HM_MACOS_AVAILABILITY;
 
 /*!
  * @brief Describes that the value format is a string.
  *
  * @discussion The value is an NSString.
  */
-HM_EXTERN NSString * const HMCharacteristicMetadataFormatString NS_AVAILABLE_IOS(8_0) __WATCHOS_AVAILABLE(2_0) __TVOS_AVAILABLE(10_0);
+HM_EXTERN NSString * const HMCharacteristicMetadataFormatString API_AVAILABLE(ios(8.0), tvos(10.0), watchos(2.0)) HM_MACOS_AVAILABILITY;
 
 /*!
  * @brief Describes that the value format is an array.
  *
  * @discussion The value is an NSArray.
  */
-HM_EXTERN NSString * const HMCharacteristicMetadataFormatArray NS_AVAILABLE_IOS(8_0) __WATCHOS_AVAILABLE(2_0) __TVOS_AVAILABLE(10_0);
+HM_EXTERN NSString * const HMCharacteristicMetadataFormatArray API_AVAILABLE(ios(8.0), tvos(10.0), watchos(2.0)) HM_MACOS_AVAILABILITY;
 
 /*!
  * @brief Describes that the value format is a dictionary.
  *
  * @discussion The value is an NSDictionary.
  */
-HM_EXTERN NSString * const HMCharacteristicMetadataFormatDictionary NS_AVAILABLE_IOS(8_0) __WATCHOS_AVAILABLE(2_0) __TVOS_AVAILABLE(10_0);
+HM_EXTERN NSString * const HMCharacteristicMetadataFormatDictionary API_AVAILABLE(ios(8.0), tvos(10.0), watchos(2.0)) HM_MACOS_AVAILABILITY;
 
 /*!
  * @brief Describes that the value format is an unsigned 8-bit integer.
  *
  * @discussion The value is an NSNumber containing an unsigned 8-bit integer with a range [0, 255].
  */
-HM_EXTERN NSString * const HMCharacteristicMetadataFormatUInt8 NS_AVAILABLE_IOS(8_0) __WATCHOS_AVAILABLE(2_0) __TVOS_AVAILABLE(10_0);
+HM_EXTERN NSString * const HMCharacteristicMetadataFormatUInt8 API_AVAILABLE(ios(8.0), tvos(10.0), watchos(2.0)) HM_MACOS_AVAILABILITY;
 
 /*!
  * @brief Describes that the value format is an unsigned 16-bit integer.
  *
  * @discussion The value is an NSNumber containing an unsigned 16-bit integer with a range [0, 65535].
  */
-HM_EXTERN NSString * const HMCharacteristicMetadataFormatUInt16 NS_AVAILABLE_IOS(8_0) __WATCHOS_AVAILABLE(2_0) __TVOS_AVAILABLE(10_0);
+HM_EXTERN NSString * const HMCharacteristicMetadataFormatUInt16 API_AVAILABLE(ios(8.0), tvos(10.0), watchos(2.0)) HM_MACOS_AVAILABILITY;
 
 /*!
  * @brief Describes that the value format is an unsigned 32-bit integer.
  *
  * @discussion The value is an NSNumber containing an unsigned 32-bit integer with a range [0, 4294967295].
  */
-HM_EXTERN NSString * const HMCharacteristicMetadataFormatUInt32 NS_AVAILABLE_IOS(8_0) __WATCHOS_AVAILABLE(2_0) __TVOS_AVAILABLE(10_0);
+HM_EXTERN NSString * const HMCharacteristicMetadataFormatUInt32 API_AVAILABLE(ios(8.0), tvos(10.0), watchos(2.0)) HM_MACOS_AVAILABILITY;
 
 /*!
  * @brief Describes that the value format is an unsigned 64-bit integer.
  *
  * @discussion The value is an NSNumber containing an unsigned 64-bit integer with a range [0, 18446744073709551615].
  */
-HM_EXTERN NSString * const HMCharacteristicMetadataFormatUInt64 NS_AVAILABLE_IOS(8_0) __WATCHOS_AVAILABLE(2_0) __TVOS_AVAILABLE(10_0);
+HM_EXTERN NSString * const HMCharacteristicMetadataFormatUInt64 API_AVAILABLE(ios(8.0), tvos(10.0), watchos(2.0)) HM_MACOS_AVAILABILITY;
 
 /*!
  * @brief Describes that the value format is a data blob.
  *
  * @discussion The value is an NSData containing the bytes of data.
  */
-HM_EXTERN NSString * const HMCharacteristicMetadataFormatData NS_AVAILABLE_IOS(8_0) __WATCHOS_AVAILABLE(2_0) __TVOS_AVAILABLE(10_0);
+HM_EXTERN NSString * const HMCharacteristicMetadataFormatData API_AVAILABLE(ios(8.0), tvos(10.0), watchos(2.0)) HM_MACOS_AVAILABILITY;
 
 /*!
  * @brief Describes that the value format is a TLV8.
  *
  * @discussion The value is an NSData containing a set of one or more TLV8's, which are packed type-length-value items with an 8-bit type, 8-bit length, and N-byte value.
  */
-HM_EXTERN NSString * const HMCharacteristicMetadataFormatTLV8 NS_AVAILABLE_IOS(8_0) __WATCHOS_AVAILABLE(2_0) __TVOS_AVAILABLE(10_0);
+HM_EXTERN NSString * const HMCharacteristicMetadataFormatTLV8 API_AVAILABLE(ios(8.0), tvos(10.0), watchos(2.0)) HM_MACOS_AVAILABILITY;
 
 
 /*!
@@ -156,42 +156,42 @@
 /*!
  * @brief Describes that the unit of the characteristic is in Celsius.
  */
-HM_EXTERN NSString * const HMCharacteristicMetadataUnitsCelsius NS_AVAILABLE_IOS(8_0) __WATCHOS_AVAILABLE(2_0) __TVOS_AVAILABLE(10_0);
+HM_EXTERN NSString * const HMCharacteristicMetadataUnitsCelsius API_AVAILABLE(ios(8.0), tvos(10.0), watchos(2.0)) HM_MACOS_AVAILABILITY;
 
 /*!
  * @brief Describes that the unit of the characteristic is in Fahrenheit.
  */
-HM_EXTERN NSString * const HMCharacteristicMetadataUnitsFahrenheit NS_AVAILABLE_IOS(8_0) __WATCHOS_AVAILABLE(2_0) __TVOS_AVAILABLE(10_0);
+HM_EXTERN NSString * const HMCharacteristicMetadataUnitsFahrenheit API_AVAILABLE(ios(8.0), tvos(10.0), watchos(2.0)) HM_MACOS_AVAILABILITY;
 
 /*!
  * @brief Describes that the unit of the characteristic is a percentage.
  */
-HM_EXTERN NSString * const HMCharacteristicMetadataUnitsPercentage NS_AVAILABLE_IOS(8_0) __WATCHOS_AVAILABLE(2_0) __TVOS_AVAILABLE(10_0);
+HM_EXTERN NSString * const HMCharacteristicMetadataUnitsPercentage API_AVAILABLE(ios(8.0), tvos(10.0), watchos(2.0)) HM_MACOS_AVAILABILITY;
 
 /*!
  * @brief Describes that the unit of the characteristic is arc degree.
  */
-HM_EXTERN NSString * const HMCharacteristicMetadataUnitsArcDegree NS_AVAILABLE_IOS(8_0) __WATCHOS_AVAILABLE(2_0) __TVOS_AVAILABLE(10_0);
+HM_EXTERN NSString * const HMCharacteristicMetadataUnitsArcDegree API_AVAILABLE(ios(8.0), tvos(10.0), watchos(2.0)) HM_MACOS_AVAILABILITY;
 
 /*!
  * @brief Describes that the unit of the characteristic is seconds.
  */
-HM_EXTERN NSString * const HMCharacteristicMetadataUnitsSeconds NS_AVAILABLE_IOS(8_3) __WATCHOS_AVAILABLE(2_0) __TVOS_AVAILABLE(10_0);
+HM_EXTERN NSString * const HMCharacteristicMetadataUnitsSeconds API_AVAILABLE(ios(8.3), tvos(10.0), watchos(2.0)) HM_MACOS_AVAILABILITY;
 
 /*!
  * @brief Describes that the unit of the characteristic is Lux (illuminance).
  */
-HM_EXTERN NSString * const HMCharacteristicMetadataUnitsLux NS_AVAILABLE_IOS(9_3) __WATCHOS_AVAILABLE(2_2) __TVOS_AVAILABLE(10_0);
+HM_EXTERN NSString * const HMCharacteristicMetadataUnitsLux API_AVAILABLE(ios(9.3), tvos(10.0), watchos(2.2)) HM_MACOS_AVAILABILITY;
 
 /*!
  * @brief Describes that the unit of the characteristic is parts per million.
  */
-HM_EXTERN NSString * const HMCharacteristicMetadataUnitsPartsPerMillion __IOS_AVAILABLE(10_0) __WATCHOS_AVAILABLE(3_0) __TVOS_AVAILABLE(10_0);
+HM_EXTERN NSString * const HMCharacteristicMetadataUnitsPartsPerMillion API_AVAILABLE(ios(10.0), tvos(10.0), watchos(3.0)) HM_MACOS_AVAILABILITY;
 
 /*!
  * @brief Describes that the unit of the characteristic is micrograms per cubic meter.
  */
-HM_EXTERN NSString * const HMCharacteristicMetadataUnitsMicrogramsPerCubicMeter __IOS_AVAILABLE(10_0) __WATCHOS_AVAILABLE(3_0) __TVOS_AVAILABLE(10_0);
+HM_EXTERN NSString * const HMCharacteristicMetadataUnitsMicrogramsPerCubicMeter API_AVAILABLE(ios(10.0), tvos(10.0), watchos(3.0)) HM_MACOS_AVAILABILITY;
 
 
 NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMCharacteristicThresholdRangeEvent.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMCharacteristicThresholdRangeEvent.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMCharacteristicThresholdRangeEvent.h	2018-04-30 19:56:24.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMCharacteristicThresholdRangeEvent.h	2018-05-30 21:11:00.000000000 -0700
@@ -4,6 +4,7 @@
 // Copyright (c) 2017 Apple Inc. All rights reserved.
 
 #import <Foundation/Foundation.h>
+#import <HomeKit/HMDefines.h>
 #import <HomeKit/HMEvent.h>
 
 NS_ASSUME_NONNULL_BEGIN
@@ -15,7 +16,7 @@
  * @brief This class represents an event when a characteristic's value falls within the specified 
  * number range.
  */
-API_AVAILABLE(ios(11.0), watchos(4.0), tvos(11.0))
+API_AVAILABLE(ios(11.0), watchos(4.0), tvos(11.0)) HM_MACOS_AVAILABILITY
 @interface HMCharacteristicThresholdRangeEvent : HMEvent <NSCopying, NSMutableCopying>
 
 - (instancetype)init NS_UNAVAILABLE;
@@ -50,7 +51,7 @@
  * @brief This class represents an event when a characteristic's value falls within the specified
  * number range.
  */
-API_AVAILABLE(ios(11.0), watchos(4.0), tvos(11.0))
+API_AVAILABLE(ios(11.0), watchos(4.0), tvos(11.0)) HM_MACOS_AVAILABILITY
 @interface HMMutableCharacteristicThresholdRangeEvent : HMCharacteristicThresholdRangeEvent
 
 - (instancetype)init NS_UNAVAILABLE;
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMCharacteristicTypes.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMCharacteristicTypes.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMCharacteristicTypes.h	2018-04-30 20:32:29.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMCharacteristicTypes.h	2018-05-30 21:11:26.000000000 -0700
@@ -15,22 +15,22 @@
  *        event connection provides unidirectional communication from the
  *        accessory to the controller.
  */
-HM_EXTERN NSString * const HMCharacteristicPropertySupportsEventNotification NS_AVAILABLE_IOS(8_0) __WATCHOS_AVAILABLE(2_0) __TVOS_AVAILABLE(10_0);
+HM_EXTERN NSString * const HMCharacteristicPropertySupportsEventNotification API_AVAILABLE(ios(8.0), tvos(10.0), watchos(2.0)) HM_MACOS_AVAILABILITY;
 
 /*!
  * @brief This constant specifies that the characteristic is readable.
  */
-HM_EXTERN NSString * const HMCharacteristicPropertyReadable NS_AVAILABLE_IOS(8_0) __WATCHOS_AVAILABLE(2_0) __TVOS_AVAILABLE(10_0);
+HM_EXTERN NSString * const HMCharacteristicPropertyReadable API_AVAILABLE(ios(8.0), tvos(10.0), watchos(2.0)) HM_MACOS_AVAILABILITY;
 
 /*!
  * @brief This constant specifies that the characteristic is writable.
  */
-HM_EXTERN NSString * const HMCharacteristicPropertyWritable NS_AVAILABLE_IOS(8_0) __WATCHOS_AVAILABLE(2_0) __TVOS_AVAILABLE(10_0);
+HM_EXTERN NSString * const HMCharacteristicPropertyWritable API_AVAILABLE(ios(8.0), tvos(10.0), watchos(2.0)) HM_MACOS_AVAILABILITY;
 
 /*!
  * @brief This constant specifies that the characteristic should be hidden from the user.
  */
-HM_EXTERN NSString * const HMCharacteristicPropertyHidden NS_AVAILABLE_IOS(9_3) __WATCHOS_AVAILABLE(2_2) __TVOS_AVAILABLE(10_0);
+HM_EXTERN NSString * const HMCharacteristicPropertyHidden API_AVAILABLE(ios(9.3), tvos(10.0), watchos(2.2)) HM_MACOS_AVAILABILITY;
 
 /*!
  * @group Accessory Service Characteristic Types
@@ -41,476 +41,476 @@
 /*!
  * @brief Characteristic type for power state. The value of the characteristic is a boolean.
  */
-HM_EXTERN NSString * const HMCharacteristicTypePowerState NS_AVAILABLE_IOS(8_0) __WATCHOS_AVAILABLE(2_0) __TVOS_AVAILABLE(10_0);
+HM_EXTERN NSString * const HMCharacteristicTypePowerState API_AVAILABLE(ios(8.0), tvos(10.0), watchos(2.0)) HM_MACOS_AVAILABILITY;
 
 /*!
  * @brief Characteristic type for hue. The value of the characteristic is a float value in arc degrees.
  */
-HM_EXTERN NSString * const HMCharacteristicTypeHue NS_AVAILABLE_IOS(8_0) __WATCHOS_AVAILABLE(2_0) __TVOS_AVAILABLE(10_0);
+HM_EXTERN NSString * const HMCharacteristicTypeHue API_AVAILABLE(ios(8.0), tvos(10.0), watchos(2.0)) HM_MACOS_AVAILABILITY;
 
 /*!
  * @brief Characteristic type for saturation. The value of the characteristic is a float value in percent.
  */
-HM_EXTERN NSString * const HMCharacteristicTypeSaturation NS_AVAILABLE_IOS(8_0) __WATCHOS_AVAILABLE(2_0) __TVOS_AVAILABLE(10_0);
+HM_EXTERN NSString * const HMCharacteristicTypeSaturation API_AVAILABLE(ios(8.0), tvos(10.0), watchos(2.0)) HM_MACOS_AVAILABILITY;
 
 /*!
  * @brief Characteristic type for brightness. The value of the characteristic is an int value in percent.
  */
-HM_EXTERN NSString * const HMCharacteristicTypeBrightness NS_AVAILABLE_IOS(8_0) __WATCHOS_AVAILABLE(2_0) __TVOS_AVAILABLE(10_0);
+HM_EXTERN NSString * const HMCharacteristicTypeBrightness API_AVAILABLE(ios(8.0), tvos(10.0), watchos(2.0)) HM_MACOS_AVAILABILITY;
 
 /*!
  * @brief Characteristic type for temperature units. The value of the characteristic is one of the values
  *        defined for HMCharacteristicValueTemperatureUnit.
  */
-HM_EXTERN NSString * const HMCharacteristicTypeTemperatureUnits NS_AVAILABLE_IOS(8_0) __WATCHOS_AVAILABLE(2_0) __TVOS_AVAILABLE(10_0);
+HM_EXTERN NSString * const HMCharacteristicTypeTemperatureUnits API_AVAILABLE(ios(8.0), tvos(10.0), watchos(2.0)) HM_MACOS_AVAILABILITY;
 
 /*!
  * @brief Characteristic type for current temperature. The value of the characteristic is a float value in Celsius.
  */
-HM_EXTERN NSString * const HMCharacteristicTypeCurrentTemperature NS_AVAILABLE_IOS(8_0) __WATCHOS_AVAILABLE(2_0) __TVOS_AVAILABLE(10_0);
+HM_EXTERN NSString * const HMCharacteristicTypeCurrentTemperature API_AVAILABLE(ios(8.0), tvos(10.0), watchos(2.0)) HM_MACOS_AVAILABILITY;
 
 /*!
  * @brief Characteristic type for target temperature. The value of the characteristic is a float value in Celsius.
  */
-HM_EXTERN NSString * const HMCharacteristicTypeTargetTemperature NS_AVAILABLE_IOS(8_0) __WATCHOS_AVAILABLE(2_0) __TVOS_AVAILABLE(10_0);
+HM_EXTERN NSString * const HMCharacteristicTypeTargetTemperature API_AVAILABLE(ios(8.0), tvos(10.0), watchos(2.0)) HM_MACOS_AVAILABILITY;
 
 /*!
  * @brief Characteristic type for heating/cooling mode. The value of the characteristic is one of the values
  *        defined for HMCharacteristicValueHeatingCooling and indicates the current heating/cooling mode.
  */
-HM_EXTERN NSString * const HMCharacteristicTypeCurrentHeatingCooling NS_AVAILABLE_IOS(8_0) __WATCHOS_AVAILABLE(2_0) __TVOS_AVAILABLE(10_0);
+HM_EXTERN NSString * const HMCharacteristicTypeCurrentHeatingCooling API_AVAILABLE(ios(8.0), tvos(10.0), watchos(2.0)) HM_MACOS_AVAILABILITY;
 
 /*!
  * @brief Characteristic type for target heating/cooling mode. The value of the characteristic is one of the values
  *        defined for HMCharacteristicValueHeatingCooling and indicates the target heating/cooling mode.
  */
-HM_EXTERN NSString * const HMCharacteristicTypeTargetHeatingCooling NS_AVAILABLE_IOS(8_0) __WATCHOS_AVAILABLE(2_0) __TVOS_AVAILABLE(10_0);
+HM_EXTERN NSString * const HMCharacteristicTypeTargetHeatingCooling API_AVAILABLE(ios(8.0), tvos(10.0), watchos(2.0)) HM_MACOS_AVAILABILITY;
 
 /*!
  * @brief Characteristic type for cooling threshold temperature. The value of the characteristic is a float value in Celsius.
  */
-HM_EXTERN NSString * const HMCharacteristicTypeCoolingThreshold NS_AVAILABLE_IOS(8_0) __WATCHOS_AVAILABLE(2_0) __TVOS_AVAILABLE(10_0);
+HM_EXTERN NSString * const HMCharacteristicTypeCoolingThreshold API_AVAILABLE(ios(8.0), tvos(10.0), watchos(2.0)) HM_MACOS_AVAILABILITY;
 
 /*!
  * @brief Characteristic type for heating threshold temperature. The value of the characteristic is a float value in Celsius.
  */
-HM_EXTERN NSString * const HMCharacteristicTypeHeatingThreshold NS_AVAILABLE_IOS(8_0) __WATCHOS_AVAILABLE(2_0) __TVOS_AVAILABLE(10_0);
+HM_EXTERN NSString * const HMCharacteristicTypeHeatingThreshold API_AVAILABLE(ios(8.0), tvos(10.0), watchos(2.0)) HM_MACOS_AVAILABILITY;
 
 /*!
  * @brief Characteristic type for current relative humidity. The value of the characteristic is a float value in percent.
  */
-HM_EXTERN NSString * const HMCharacteristicTypeCurrentRelativeHumidity NS_AVAILABLE_IOS(8_0) __WATCHOS_AVAILABLE(2_0) __TVOS_AVAILABLE(10_0);
+HM_EXTERN NSString * const HMCharacteristicTypeCurrentRelativeHumidity API_AVAILABLE(ios(8.0), tvos(10.0), watchos(2.0)) HM_MACOS_AVAILABILITY;
 
 /*!
  * @brief Characteristic type for target relative humidity. The value of the characteristic is a float value in percent.
  */
-HM_EXTERN NSString * const HMCharacteristicTypeTargetRelativeHumidity NS_AVAILABLE_IOS(8_0) __WATCHOS_AVAILABLE(2_0) __TVOS_AVAILABLE(10_0);
+HM_EXTERN NSString * const HMCharacteristicTypeTargetRelativeHumidity API_AVAILABLE(ios(8.0), tvos(10.0), watchos(2.0)) HM_MACOS_AVAILABILITY;
 
 /*!
  * @brief Characteristic type for current door state. The value of the characteristic is one of the values
  *        defined for HMCharacteristicValueDoorState and indicates the current door state.
  */
-HM_EXTERN NSString * const HMCharacteristicTypeCurrentDoorState NS_AVAILABLE_IOS(8_0) __WATCHOS_AVAILABLE(2_0) __TVOS_AVAILABLE(10_0);
+HM_EXTERN NSString * const HMCharacteristicTypeCurrentDoorState API_AVAILABLE(ios(8.0), tvos(10.0), watchos(2.0)) HM_MACOS_AVAILABILITY;
 
 /*!
  * @brief Characteristic type for target door state. The value of the characteristic is one of the values
  *        defined for HMCharacteristicValueDoorState and indicates the target door state.
  */
-HM_EXTERN NSString * const HMCharacteristicTypeTargetDoorState NS_AVAILABLE_IOS(8_0) __WATCHOS_AVAILABLE(2_0) __TVOS_AVAILABLE(10_0);
+HM_EXTERN NSString * const HMCharacteristicTypeTargetDoorState API_AVAILABLE(ios(8.0), tvos(10.0), watchos(2.0)) HM_MACOS_AVAILABILITY;
 
 /*!
  * @brief Characteristic type for obstruction detected. The value of the characteristic is a boolean value.
  */
-HM_EXTERN NSString * const HMCharacteristicTypeObstructionDetected NS_AVAILABLE_IOS(8_0) __WATCHOS_AVAILABLE(2_0) __TVOS_AVAILABLE(10_0);
+HM_EXTERN NSString * const HMCharacteristicTypeObstructionDetected API_AVAILABLE(ios(8.0), tvos(10.0), watchos(2.0)) HM_MACOS_AVAILABILITY;
 
 /*!
  * @brief Characteristic type for name. The value of the characteristic is a string.
  */
-HM_EXTERN NSString * const HMCharacteristicTypeName NS_AVAILABLE_IOS(8_0) __WATCHOS_AVAILABLE(2_0) __TVOS_AVAILABLE(10_0);
+HM_EXTERN NSString * const HMCharacteristicTypeName API_AVAILABLE(ios(8.0), tvos(10.0), watchos(2.0)) HM_MACOS_AVAILABILITY;
 
 /*!
  * @brief Characteristic type for manufacturer. The value of the characteristic is a string.
  */
-HM_EXTERN NSString * const HMCharacteristicTypeManufacturer API_DEPRECATED_WITH_REPLACEMENT("Use -[HMAccessory manufacturer] instead", ios(8.0,11.0), watchos(2.0,4.0), tvos(10.0,11.0));
+HM_EXTERN NSString * const HMCharacteristicTypeManufacturer API_DEPRECATED_WITH_REPLACEMENT("Use -[HMAccessory manufacturer] instead", ios(8.0,11.0), watchos(2.0,4.0), tvos(10.0,11.0)) HM_MACOS_AVAILABILITY;
 
 /*!
  * @brief Characteristic type for model. The value of the characteristic is a string.
  */
-HM_EXTERN NSString * const HMCharacteristicTypeModel API_DEPRECATED_WITH_REPLACEMENT("Use -[HMAccessory model] instead", ios(8.0,11.0), watchos(2.0,4.0), tvos(10.0,11.0));
+HM_EXTERN NSString * const HMCharacteristicTypeModel API_DEPRECATED_WITH_REPLACEMENT("Use -[HMAccessory model] instead", ios(8.0,11.0), watchos(2.0,4.0), tvos(10.0,11.0)) HM_MACOS_AVAILABILITY;
 
 /*!
  * @brief Characteristic type for serial number. The value of the characteristic is a string.
  */
-HM_EXTERN NSString * const HMCharacteristicTypeSerialNumber API_DEPRECATED("No longer supported", ios(8.0,11.0), watchos(2.0,4.0), tvos(10.0,11.0));
+HM_EXTERN NSString * const HMCharacteristicTypeSerialNumber API_DEPRECATED("No longer supported", ios(8.0,11.0), watchos(2.0,4.0), tvos(10.0,11.0)) HM_MACOS_AVAILABILITY;
 
 /*!
  * @brief Characteristic type for identify. The characteristic is write-only that takes a boolean.
  */
-HM_EXTERN NSString * const HMCharacteristicTypeIdentify NS_AVAILABLE_IOS(8_0) __WATCHOS_AVAILABLE(2_0) __TVOS_AVAILABLE(10_0);
+HM_EXTERN NSString * const HMCharacteristicTypeIdentify API_AVAILABLE(ios(8.0), tvos(10.0), watchos(2.0)) HM_MACOS_AVAILABILITY;
 
 /*!
  * @brief Characteristic type for rotation direction. The value of the characteristic is one of the values
  *        defined for HMCharacteristicValueRotationDirection and indicates the fan rotation direction.
  */
-HM_EXTERN NSString * const HMCharacteristicTypeRotationDirection NS_AVAILABLE_IOS(8_0) __WATCHOS_AVAILABLE(2_0) __TVOS_AVAILABLE(10_0);
+HM_EXTERN NSString * const HMCharacteristicTypeRotationDirection API_AVAILABLE(ios(8.0), tvos(10.0), watchos(2.0)) HM_MACOS_AVAILABILITY;
 
 /*!
  * @brief Characteristic type for rotation speed. The value of the characteristic is a float representing
  *        the percentage of maximum speed.
  */
-HM_EXTERN NSString * const HMCharacteristicTypeRotationSpeed NS_AVAILABLE_IOS(8_0) __WATCHOS_AVAILABLE(2_0) __TVOS_AVAILABLE(10_0);
+HM_EXTERN NSString * const HMCharacteristicTypeRotationSpeed API_AVAILABLE(ios(8.0), tvos(10.0), watchos(2.0)) HM_MACOS_AVAILABILITY;
 
 /*!
  * @brief Characteristic type for outlet in use. The value of the characteristic is a boolean, which is true
  *        if the outlet is in use.
  */
-HM_EXTERN NSString * const HMCharacteristicTypeOutletInUse NS_AVAILABLE_IOS(8_0) __WATCHOS_AVAILABLE(2_0) __TVOS_AVAILABLE(10_0);
+HM_EXTERN NSString * const HMCharacteristicTypeOutletInUse API_AVAILABLE(ios(8.0), tvos(10.0), watchos(2.0)) HM_MACOS_AVAILABILITY;
 
 /*!
  * @brief Characteristic type for version. The value of the characteristic is a string.
  */
-HM_EXTERN NSString * const HMCharacteristicTypeVersion NS_AVAILABLE_IOS(8_0) __WATCHOS_AVAILABLE(2_0) __TVOS_AVAILABLE(10_0);
+HM_EXTERN NSString * const HMCharacteristicTypeVersion API_AVAILABLE(ios(8.0), tvos(10.0), watchos(2.0)) HM_MACOS_AVAILABILITY;
 
 /*!
  * @brief Characteristic type for logs. The value of the characteristic is TLV8 data wrapped in an NSData.
  */
-HM_EXTERN NSString * const HMCharacteristicTypeLogs NS_AVAILABLE_IOS(8_0) __WATCHOS_AVAILABLE(2_0) __TVOS_AVAILABLE(10_0);
+HM_EXTERN NSString * const HMCharacteristicTypeLogs API_AVAILABLE(ios(8.0), tvos(10.0), watchos(2.0)) HM_MACOS_AVAILABILITY;
 
 /*!
  * @brief Characteristic type for audio feedback. The value of the characteristic is a boolean.
  */
-HM_EXTERN NSString * const HMCharacteristicTypeAudioFeedback NS_AVAILABLE_IOS(8_0) __WATCHOS_AVAILABLE(2_0) __TVOS_AVAILABLE(10_0);
+HM_EXTERN NSString * const HMCharacteristicTypeAudioFeedback API_AVAILABLE(ios(8.0), tvos(10.0), watchos(2.0)) HM_MACOS_AVAILABILITY;
 
 /*!
  * @brief Characteristic type for admin only access. The value of the characteristic is a boolean.
  */
-HM_EXTERN NSString * const HMCharacteristicTypeAdminOnlyAccess NS_AVAILABLE_IOS(8_0) __WATCHOS_AVAILABLE(2_0) __TVOS_AVAILABLE(10_0);
+HM_EXTERN NSString * const HMCharacteristicTypeAdminOnlyAccess API_AVAILABLE(ios(8.0), tvos(10.0), watchos(2.0)) HM_MACOS_AVAILABILITY;
 
 /*!
  * @brief Characteristic type for Security System Alarm Type. The value of the characteristic is a uint8.
  *        indicating the type of alarm triggered by a security system service. This characteristic has a value
  *        of 1 when the alarm type is not known and a value of 0 indicates that the alarm conditions are cleared.
  */
-HM_EXTERN NSString * const HMCharacteristicTypeSecuritySystemAlarmType NS_AVAILABLE_IOS(9_0) __WATCHOS_AVAILABLE(2_0) __TVOS_AVAILABLE(10_0);
+HM_EXTERN NSString * const HMCharacteristicTypeSecuritySystemAlarmType API_AVAILABLE(ios(9.0), tvos(10.0), watchos(2.0)) HM_MACOS_AVAILABILITY;
 
 /*!
  * @brief Characteristic type for motion detected. The value of the characteristic is a boolean.
  */
-HM_EXTERN NSString * const HMCharacteristicTypeMotionDetected NS_AVAILABLE_IOS(8_0) __WATCHOS_AVAILABLE(2_0) __TVOS_AVAILABLE(10_0);
+HM_EXTERN NSString * const HMCharacteristicTypeMotionDetected API_AVAILABLE(ios(8.0), tvos(10.0), watchos(2.0)) HM_MACOS_AVAILABILITY;
 
 /*!
  * @brief Characteristic type for current lock mechanism state. The value of the characteristic is one of the values
  *        defined for HMCharacteristicValueLockMechanismState.
  */
-HM_EXTERN NSString * const HMCharacteristicTypeCurrentLockMechanismState NS_AVAILABLE_IOS(8_0) __WATCHOS_AVAILABLE(2_0) __TVOS_AVAILABLE(10_0);
+HM_EXTERN NSString * const HMCharacteristicTypeCurrentLockMechanismState API_AVAILABLE(ios(8.0), tvos(10.0), watchos(2.0)) HM_MACOS_AVAILABILITY;
 
 /*!
  * @brief Characteristic type for target lock mechanism state. The value of the characteristic is either
  *        HMCharacteristicValueLockMechanismStateUnsecured, or HMCharacteristicValueLockMechanismStateSecured,
  *        as defined by HMCharacteristicValueLockMechanismState.
  */
-HM_EXTERN NSString * const HMCharacteristicTypeTargetLockMechanismState NS_AVAILABLE_IOS(8_0) __WATCHOS_AVAILABLE(2_0) __TVOS_AVAILABLE(10_0);
+HM_EXTERN NSString * const HMCharacteristicTypeTargetLockMechanismState API_AVAILABLE(ios(8.0), tvos(10.0), watchos(2.0)) HM_MACOS_AVAILABILITY;
 
 /*!
  * @brief Characteristic type for the last known action for a lock mechanism. The value of the characteristic is one of the values
  *        defined for HMCharacteristicValueLockMechanismLastKnownAction.
  */
-HM_EXTERN NSString * const HMCharacteristicTypeLockMechanismLastKnownAction NS_AVAILABLE_IOS(8_0) __WATCHOS_AVAILABLE(2_0) __TVOS_AVAILABLE(10_0);
+HM_EXTERN NSString * const HMCharacteristicTypeLockMechanismLastKnownAction API_AVAILABLE(ios(8.0), tvos(10.0), watchos(2.0)) HM_MACOS_AVAILABILITY;
 
 /*!
  * @brief Characteristic type for the control point for lock management. The characteristic is write-only that takes TLV8 data wrapped in an NSData.
  */
-HM_EXTERN NSString * const HMCharacteristicTypeLockManagementControlPoint NS_AVAILABLE_IOS(8_0) __WATCHOS_AVAILABLE(2_0) __TVOS_AVAILABLE(10_0);
+HM_EXTERN NSString * const HMCharacteristicTypeLockManagementControlPoint API_AVAILABLE(ios(8.0), tvos(10.0), watchos(2.0)) HM_MACOS_AVAILABILITY;
 
 /*!
  * @brief Characteristic type for the auto secure timeout for lock management. The value of the characteristic is an unsigned 
           32-bit integer representing the number of seconds.
  */
-HM_EXTERN NSString * const HMCharacteristicTypeLockManagementAutoSecureTimeout NS_AVAILABLE_IOS(8_0) __WATCHOS_AVAILABLE(2_0) __TVOS_AVAILABLE(10_0);
+HM_EXTERN NSString * const HMCharacteristicTypeLockManagementAutoSecureTimeout API_AVAILABLE(ios(8.0), tvos(10.0), watchos(2.0)) HM_MACOS_AVAILABILITY;
 
 /*!
  * @brief Characteristic type for density of air-particulate matter. The value of the characteristic is
  *        in units of micrograms/m^3.
  */
-HM_EXTERN NSString * const HMCharacteristicTypeAirParticulateDensity NS_AVAILABLE_IOS(9_0) __WATCHOS_AVAILABLE(2_0) __TVOS_AVAILABLE(10_0);
+HM_EXTERN NSString * const HMCharacteristicTypeAirParticulateDensity API_AVAILABLE(ios(9.0), tvos(10.0), watchos(2.0)) HM_MACOS_AVAILABILITY;
 
 /*!
  * @brief Characteristic type for size of air-particulate matter. The value of the characteristic is
  *        one of the values defined for HMCharacteristicValueAirParticulateSize.
  */
-HM_EXTERN NSString * const HMCharacteristicTypeAirParticulateSize NS_AVAILABLE_IOS(9_0) __WATCHOS_AVAILABLE(2_0) __TVOS_AVAILABLE(10_0);
+HM_EXTERN NSString * const HMCharacteristicTypeAirParticulateSize API_AVAILABLE(ios(9.0), tvos(10.0), watchos(2.0)) HM_MACOS_AVAILABILITY;
 
 /*!
  * @brief Characteristic type for air quality. The value of the characteristic is
  *        one of the values defined for HMCharacteristicValueAirQuality.
  */
-HM_EXTERN NSString * const HMCharacteristicTypeAirQuality NS_AVAILABLE_IOS(9_0) __WATCHOS_AVAILABLE(2_0) __TVOS_AVAILABLE(10_0);
+HM_EXTERN NSString * const HMCharacteristicTypeAirQuality API_AVAILABLE(ios(9.0), tvos(10.0), watchos(2.0)) HM_MACOS_AVAILABILITY;
 
 /*!
  * @brief Characteristic type for battery level. The value of the characteristic is an uint8
  *        value in percent.
  */
-HM_EXTERN NSString * const HMCharacteristicTypeBatteryLevel NS_AVAILABLE_IOS(9_0) __WATCHOS_AVAILABLE(2_0) __TVOS_AVAILABLE(10_0);
+HM_EXTERN NSString * const HMCharacteristicTypeBatteryLevel API_AVAILABLE(ios(9.0), tvos(10.0), watchos(2.0)) HM_MACOS_AVAILABILITY;
 
 /*!
  * @brief Characteristic type for carbon dioxide detected. The value of the characteristic is a uint8 value.
  *        A value of 0 indicates carbon dioxide levels are normal.
  */
-HM_EXTERN NSString * const HMCharacteristicTypeCarbonDioxideDetected NS_AVAILABLE_IOS(9_0) __WATCHOS_AVAILABLE(2_0) __TVOS_AVAILABLE(10_0);
+HM_EXTERN NSString * const HMCharacteristicTypeCarbonDioxideDetected API_AVAILABLE(ios(9.0), tvos(10.0), watchos(2.0)) HM_MACOS_AVAILABILITY;
 
 /*!
  * @brief Characteristic type for carbon dioxide level.
  *        The value of the characteristic is a float value in units of ppm.
  */
-HM_EXTERN NSString * const HMCharacteristicTypeCarbonDioxideLevel NS_AVAILABLE_IOS(9_0) __WATCHOS_AVAILABLE(2_0) __TVOS_AVAILABLE(10_0);
+HM_EXTERN NSString * const HMCharacteristicTypeCarbonDioxideLevel API_AVAILABLE(ios(9.0), tvos(10.0), watchos(2.0)) HM_MACOS_AVAILABILITY;
 
 /*!
  * @brief Characteristic type for carbon dioxide peak level.
  *        The value of the characteristic is a float value in units of ppm.
  */
-HM_EXTERN NSString * const HMCharacteristicTypeCarbonDioxidePeakLevel NS_AVAILABLE_IOS(9_0) __WATCHOS_AVAILABLE(2_0) __TVOS_AVAILABLE(10_0);
+HM_EXTERN NSString * const HMCharacteristicTypeCarbonDioxidePeakLevel API_AVAILABLE(ios(9.0), tvos(10.0), watchos(2.0)) HM_MACOS_AVAILABILITY;
 
 /*!
  * @brief Characteristic type for carbon monoxide detected. The value of the characteristic is a uint8 value.
  *        A value of 0 indicates carbon monoxide levels are normal.
  */
-HM_EXTERN NSString * const HMCharacteristicTypeCarbonMonoxideDetected NS_AVAILABLE_IOS(9_0) __WATCHOS_AVAILABLE(2_0) __TVOS_AVAILABLE(10_0);
+HM_EXTERN NSString * const HMCharacteristicTypeCarbonMonoxideDetected API_AVAILABLE(ios(9.0), tvos(10.0), watchos(2.0)) HM_MACOS_AVAILABILITY;
 
 /*!
  * @brief Characteristic type for carbon monoxide level.
  *        The value of the characteristic is a float value in units of ppm.
  */
-HM_EXTERN NSString * const HMCharacteristicTypeCarbonMonoxideLevel NS_AVAILABLE_IOS(9_0) __WATCHOS_AVAILABLE(2_0) __TVOS_AVAILABLE(10_0);
+HM_EXTERN NSString * const HMCharacteristicTypeCarbonMonoxideLevel API_AVAILABLE(ios(9.0), tvos(10.0), watchos(2.0)) HM_MACOS_AVAILABILITY;
 
 /*!
  * @brief Characteristic type for carbon monoxide peak level.
  *        The value of the characteristic is a float value in units of ppm.
  */
-HM_EXTERN NSString * const HMCharacteristicTypeCarbonMonoxidePeakLevel NS_AVAILABLE_IOS(9_0) __WATCHOS_AVAILABLE(2_0) __TVOS_AVAILABLE(10_0);
+HM_EXTERN NSString * const HMCharacteristicTypeCarbonMonoxidePeakLevel API_AVAILABLE(ios(9.0), tvos(10.0), watchos(2.0)) HM_MACOS_AVAILABILITY;
 
 /*!
  * @brief Characteristic type for Charging state. The value of the characteristic is a uint8.
  *        A value of 1 indicates charging is in progress.
  */
-HM_EXTERN NSString * const HMCharacteristicTypeChargingState NS_AVAILABLE_IOS(9_0) __WATCHOS_AVAILABLE(2_0) __TVOS_AVAILABLE(10_0);
+HM_EXTERN NSString * const HMCharacteristicTypeChargingState API_AVAILABLE(ios(9.0), tvos(10.0), watchos(2.0)) HM_MACOS_AVAILABILITY;
 
 /*!
  * @brief Characteristic type for Contact sensor state. The value of the characteristic is a uint8 value.
  *        A value of 0 indicates that contact is detected; a value of 1 indicates no contact is detected.
  */
-HM_EXTERN NSString * const HMCharacteristicTypeContactState NS_AVAILABLE_IOS(9_0) __WATCHOS_AVAILABLE(2_0) __TVOS_AVAILABLE(10_0);
+HM_EXTERN NSString * const HMCharacteristicTypeContactState API_AVAILABLE(ios(9.0), tvos(10.0), watchos(2.0)) HM_MACOS_AVAILABILITY;
 
 /*!
  * @brief Characteristic type for current horizontal tilt angle. The value is a float representing the angle in arc degrees.
  */
-HM_EXTERN NSString * const HMCharacteristicTypeCurrentHorizontalTilt NS_AVAILABLE_IOS(9_0) __WATCHOS_AVAILABLE(2_0) __TVOS_AVAILABLE(10_0);
+HM_EXTERN NSString * const HMCharacteristicTypeCurrentHorizontalTilt API_AVAILABLE(ios(9.0), tvos(10.0), watchos(2.0)) HM_MACOS_AVAILABILITY;
 
 /*!
  * @brief Characteristic type for current light level. The value of the characteristic in units of lux.
  */
-HM_EXTERN NSString * const HMCharacteristicTypeCurrentLightLevel NS_AVAILABLE_IOS(9_0) __WATCHOS_AVAILABLE(2_0) __TVOS_AVAILABLE(10_0);
+HM_EXTERN NSString * const HMCharacteristicTypeCurrentLightLevel API_AVAILABLE(ios(9.0), tvos(10.0), watchos(2.0)) HM_MACOS_AVAILABILITY;
 
 /*!
  * @brief Characteristic type for current position of a door/window. The value of the characteristic is an
  *        uint8 value in percent. A value of 0 indicates closed/most shade/least light allowed state and a
  *        value of 100 indicates open/no shade/most light allowed state.
  */
-HM_EXTERN NSString * const HMCharacteristicTypeCurrentPosition NS_AVAILABLE_IOS(9_0) __WATCHOS_AVAILABLE(2_0) __TVOS_AVAILABLE(10_0);
+HM_EXTERN NSString * const HMCharacteristicTypeCurrentPosition API_AVAILABLE(ios(9.0), tvos(10.0), watchos(2.0)) HM_MACOS_AVAILABILITY;
 
 /*!
  * @brief Characteristic type for current security system state. The value of the characteristic is one of
  *        the values defined for HMCharacteristicValueCurrentSecuritySystemState.
  */
-HM_EXTERN NSString * const HMCharacteristicTypeCurrentSecuritySystemState NS_AVAILABLE_IOS(9_0) __WATCHOS_AVAILABLE(2_0) __TVOS_AVAILABLE(10_0);
+HM_EXTERN NSString * const HMCharacteristicTypeCurrentSecuritySystemState API_AVAILABLE(ios(9.0), tvos(10.0), watchos(2.0)) HM_MACOS_AVAILABILITY;
 
 /*!
  * @brief Characteristic type for current vertical tilt angle. The value is a float representing the angle in arc degrees.
  */
-HM_EXTERN NSString * const HMCharacteristicTypeCurrentVerticalTilt NS_AVAILABLE_IOS(9_0) __WATCHOS_AVAILABLE(2_0) __TVOS_AVAILABLE(10_0);
+HM_EXTERN NSString * const HMCharacteristicTypeCurrentVerticalTilt API_AVAILABLE(ios(9.0), tvos(10.0), watchos(2.0)) HM_MACOS_AVAILABILITY;
 
 /*!
  * @brief Characteristic type for firmware version. The value of the characteristic is a string value
  *        describing the firmware version of the accessory.
  */
-HM_EXTERN NSString * const HMCharacteristicTypeFirmwareVersion API_DEPRECATED_WITH_REPLACEMENT("Use -[HMAccessory firmwareVersion] instead", ios(8.0,11.0), watchos(2.0,4.0), tvos(10.0,11.0));
+HM_EXTERN NSString * const HMCharacteristicTypeFirmwareVersion API_DEPRECATED_WITH_REPLACEMENT("Use -[HMAccessory firmwareVersion] instead", ios(8.0,11.0), watchos(2.0,4.0), tvos(10.0,11.0)) HM_MACOS_AVAILABILITY;
 
 /*!
  * @brief Characteristic type for hardware version. The value of the characteristic is a string value
  *        describing the hardware version of the accessory.
  */
-HM_EXTERN NSString * const HMCharacteristicTypeHardwareVersion NS_AVAILABLE_IOS(9_0) __WATCHOS_AVAILABLE(2_0) __TVOS_AVAILABLE(10_0);
+HM_EXTERN NSString * const HMCharacteristicTypeHardwareVersion API_AVAILABLE(ios(9.0), tvos(10.0), watchos(2.0)) HM_MACOS_AVAILABILITY;
 
 /*!
  * @brief Characteristic type for Hold Position. The value of the characteristic is a boolean
  *        indicating that the current position should be held/maintained.
  */
-HM_EXTERN NSString * const HMCharacteristicTypeHoldPosition NS_AVAILABLE_IOS(9_0) __WATCHOS_AVAILABLE(2_0) __TVOS_AVAILABLE(10_0);
+HM_EXTERN NSString * const HMCharacteristicTypeHoldPosition API_AVAILABLE(ios(9.0), tvos(10.0), watchos(2.0)) HM_MACOS_AVAILABILITY;
 
 /*!
  * @brief Characteristic type for programmable switch input event. The value of the characteristic is an int
  *        that can change based on the type of programmable switch. For a binary programmable switch, a value of 0
  *        indicates OFF (and 1 indicates ON). For a slider programmable switch, the value indicates the level.
  */
-HM_EXTERN NSString * const HMCharacteristicTypeInputEvent NS_AVAILABLE_IOS(9_0) __WATCHOS_AVAILABLE(2_0) __TVOS_AVAILABLE(10_0);
+HM_EXTERN NSString * const HMCharacteristicTypeInputEvent API_AVAILABLE(ios(9.0), tvos(10.0), watchos(2.0)) HM_MACOS_AVAILABILITY;
 
 /*!
  * @brief Characteristic type for leak detected. The value of the characteristic is a uint8 value.
  *        A value of 0 indicates no leak is detected; a value of 1 indicates that a leak is detected.
  */
-HM_EXTERN NSString * const HMCharacteristicTypeLeakDetected NS_AVAILABLE_IOS(9_0) __WATCHOS_AVAILABLE(2_0) __TVOS_AVAILABLE(10_0);
+HM_EXTERN NSString * const HMCharacteristicTypeLeakDetected API_AVAILABLE(ios(9.0), tvos(10.0), watchos(2.0)) HM_MACOS_AVAILABILITY;
 
 /*!
  * @brief Characteristic type for Occupancy Detected. The value of the characteristic is a uint8 value.
  *        A value of 0 indicates no occupancy is detected; a value of 1 indicates that occupancy is detected.
  */
-HM_EXTERN NSString * const HMCharacteristicTypeOccupancyDetected NS_AVAILABLE_IOS(9_0) __WATCHOS_AVAILABLE(2_0) __TVOS_AVAILABLE(10_0);
+HM_EXTERN NSString * const HMCharacteristicTypeOccupancyDetected API_AVAILABLE(ios(9.0), tvos(10.0), watchos(2.0)) HM_MACOS_AVAILABILITY;
 
 /*!
  * @brief Characteristic type for programmable switch output state. This value is to be used for presentation
  *        purposes. For a binary programmable switch, a value of 1 can be used to present a state of ON.
  */
-HM_EXTERN NSString * const HMCharacteristicTypeOutputState NS_AVAILABLE_IOS(9_0) __WATCHOS_AVAILABLE(2_0) __TVOS_AVAILABLE(10_0);
+HM_EXTERN NSString * const HMCharacteristicTypeOutputState API_AVAILABLE(ios(9.0), tvos(10.0), watchos(2.0)) HM_MACOS_AVAILABILITY;
 
 /*!
  * @brief Characteristic type for Position state. The value of the characteristic is one of the
  *        one of the values defined for HMCharacteristicValuePositionState.
  */
-HM_EXTERN NSString * const HMCharacteristicTypePositionState NS_AVAILABLE_IOS(9_0) __WATCHOS_AVAILABLE(2_0) __TVOS_AVAILABLE(10_0);
+HM_EXTERN NSString * const HMCharacteristicTypePositionState API_AVAILABLE(ios(9.0), tvos(10.0), watchos(2.0)) HM_MACOS_AVAILABILITY;
 
 /*!
  * @brief Characteristic type for Smoke Detected. The value of the characteristic is a uint8 value.
  *        A value of 0 indicates no smoke is detected; a value of 1 indicates that smoke is detected.
  */
-HM_EXTERN NSString * const HMCharacteristicTypeSmokeDetected NS_AVAILABLE_IOS(9_0) __WATCHOS_AVAILABLE(2_0) __TVOS_AVAILABLE(10_0);
+HM_EXTERN NSString * const HMCharacteristicTypeSmokeDetected API_AVAILABLE(ios(9.0), tvos(10.0), watchos(2.0)) HM_MACOS_AVAILABILITY;
 
 /*!
  * @brief Characteristic type for software version. The value of the characteristic is a string value
  *        describing the software version of the accessory.
  */
-HM_EXTERN NSString * const HMCharacteristicTypeSoftwareVersion NS_AVAILABLE_IOS(9_0) __WATCHOS_AVAILABLE(2_0) __TVOS_AVAILABLE(10_0);
+HM_EXTERN NSString * const HMCharacteristicTypeSoftwareVersion API_AVAILABLE(ios(9.0), tvos(10.0), watchos(2.0)) HM_MACOS_AVAILABILITY;
 
 /*!
  * @brief Characteristic type to indicate status of a service is active. The value of the characteristic is a boolean.
  */
-HM_EXTERN NSString * const HMCharacteristicTypeStatusActive NS_AVAILABLE_IOS(9_0) __WATCHOS_AVAILABLE(2_0) __TVOS_AVAILABLE(10_0);
+HM_EXTERN NSString * const HMCharacteristicTypeStatusActive API_AVAILABLE(ios(9.0), tvos(10.0), watchos(2.0)) HM_MACOS_AVAILABILITY;
 
 /*!
  * @brief Characteristic type to indicate status of a service is fault. The value of the characteristic is a uint8 value.
  */
-HM_EXTERN NSString * const HMCharacteristicTypeStatusFault NS_AVAILABLE_IOS(9_0) __WATCHOS_AVAILABLE(2_0) __TVOS_AVAILABLE(10_0);
+HM_EXTERN NSString * const HMCharacteristicTypeStatusFault API_AVAILABLE(ios(9.0), tvos(10.0), watchos(2.0)) HM_MACOS_AVAILABILITY;
 
 /*!
  * @brief Characteristic type to indicate status of a service is jammed. The value of the characteristic is a uint8 value.
  *        A value of 0 indicates that the service is not jammed; a value of 1 indicates that the service is jammed.
  */
-HM_EXTERN NSString * const HMCharacteristicTypeStatusJammed NS_AVAILABLE_IOS(9_0) __WATCHOS_AVAILABLE(2_0) __TVOS_AVAILABLE(10_0);
+HM_EXTERN NSString * const HMCharacteristicTypeStatusJammed API_AVAILABLE(ios(9.0), tvos(10.0), watchos(2.0)) HM_MACOS_AVAILABILITY;
 
 /*!
  * @brief Characteristic type to indicate status of a service is low battery. The value of the characteristic is a uint8 value.
  *        A value of 0 indicates battery level is normal; a value of 1 indicates that battery level is low.
  */
-HM_EXTERN NSString * const HMCharacteristicTypeStatusLowBattery NS_AVAILABLE_IOS(9_0) __WATCHOS_AVAILABLE(2_0) __TVOS_AVAILABLE(10_0);
+HM_EXTERN NSString * const HMCharacteristicTypeStatusLowBattery API_AVAILABLE(ios(9.0), tvos(10.0), watchos(2.0)) HM_MACOS_AVAILABILITY;
 
 /*!
  * @brief Characteristic type to indicate status of a service is tampered. The value of the characteristic is a uint8 value.
  *        A value of 0 indicates no tampering has been detected; a value of 1 indicates that a tampering has been detected.
  */
-HM_EXTERN NSString * const HMCharacteristicTypeStatusTampered NS_AVAILABLE_IOS(9_0) __WATCHOS_AVAILABLE(2_0) __TVOS_AVAILABLE(10_0);
+HM_EXTERN NSString * const HMCharacteristicTypeStatusTampered API_AVAILABLE(ios(9.0), tvos(10.0), watchos(2.0)) HM_MACOS_AVAILABILITY;
 
 /*!
  * @brief Characteristic type for target horizontal tilt angle. The value is a float representing the angle in arc degrees.
  */
-HM_EXTERN NSString * const HMCharacteristicTypeTargetHorizontalTilt NS_AVAILABLE_IOS(9_0) __WATCHOS_AVAILABLE(2_0) __TVOS_AVAILABLE(10_0);
+HM_EXTERN NSString * const HMCharacteristicTypeTargetHorizontalTilt API_AVAILABLE(ios(9.0), tvos(10.0), watchos(2.0)) HM_MACOS_AVAILABILITY;
 
 /*!
  * @brief Characteristic type for target security system state. The value of the characteristic is one of
  *        the values defined for HMCharacteristicValueTargetSecuritySystemState.
  */
-HM_EXTERN NSString * const HMCharacteristicTypeTargetSecuritySystemState NS_AVAILABLE_IOS(9_0) __WATCHOS_AVAILABLE(2_0) __TVOS_AVAILABLE(10_0);
+HM_EXTERN NSString * const HMCharacteristicTypeTargetSecuritySystemState API_AVAILABLE(ios(9.0), tvos(10.0), watchos(2.0)) HM_MACOS_AVAILABILITY;
 
 /*!
  * @brief Characteristic type for target position of a door/window/window covering. The value of the
  *        characteristic is an uint8 value in percent. A value of 0 indicates closed/most shade/least
  *        light allowed state and a value of 100 indicates open/no shade/most light allowed state.
  */
-HM_EXTERN NSString * const HMCharacteristicTypeTargetPosition NS_AVAILABLE_IOS(9_0) __WATCHOS_AVAILABLE(2_0) __TVOS_AVAILABLE(10_0);
+HM_EXTERN NSString * const HMCharacteristicTypeTargetPosition API_AVAILABLE(ios(9.0), tvos(10.0), watchos(2.0)) HM_MACOS_AVAILABILITY;
 
 /*!
  * @brief Characteristic type for target vertical tilt angle. The value is a float representing the angle in arc degrees.
  */
-HM_EXTERN NSString * const HMCharacteristicTypeTargetVerticalTilt NS_AVAILABLE_IOS(9_0) __WATCHOS_AVAILABLE(2_0) __TVOS_AVAILABLE(10_0);
+HM_EXTERN NSString * const HMCharacteristicTypeTargetVerticalTilt API_AVAILABLE(ios(9.0), tvos(10.0), watchos(2.0)) HM_MACOS_AVAILABILITY;
 
 /*!
  * @brief Characteristic type for streaming status. The value is a tlv8 data.
  */
-HM_EXTERN NSString * const HMCharacteristicTypeStreamingStatus NS_AVAILABLE_IOS(10_0) __WATCHOS_AVAILABLE(3_0) __TVOS_AVAILABLE(10_0);
+HM_EXTERN NSString * const HMCharacteristicTypeStreamingStatus API_AVAILABLE(ios(10.0), tvos(10.0), watchos(3.0)) HM_MACOS_AVAILABILITY;
 
 /*!
  * @brief Characteristic type for setup stream endpoint. The value is a tlv8 data.
  */
-HM_EXTERN NSString * const HMCharacteristicTypeSetupStreamEndpoint NS_AVAILABLE_IOS(10_0) __WATCHOS_AVAILABLE(3_0) __TVOS_AVAILABLE(10_0);
+HM_EXTERN NSString * const HMCharacteristicTypeSetupStreamEndpoint API_AVAILABLE(ios(10.0), tvos(10.0), watchos(3.0)) HM_MACOS_AVAILABILITY;
 
 /*!
  * @brief Characteristic type for supported video stream configuration. The value is a tlv8 data.
  */
-HM_EXTERN NSString * const HMCharacteristicTypeSupportedVideoStreamConfiguration NS_AVAILABLE_IOS(10_0) __WATCHOS_AVAILABLE(3_0) __TVOS_AVAILABLE(10_0);
+HM_EXTERN NSString * const HMCharacteristicTypeSupportedVideoStreamConfiguration API_AVAILABLE(ios(10.0), tvos(10.0), watchos(3.0)) HM_MACOS_AVAILABILITY;
 
 /*!
  * @brief Characteristic type for supported audio stream configuration. The value is a tlv8 data.
  */
-HM_EXTERN NSString * const HMCharacteristicTypeSupportedAudioStreamConfiguration NS_AVAILABLE_IOS(10_0) __WATCHOS_AVAILABLE(3_0) __TVOS_AVAILABLE(10_0);
+HM_EXTERN NSString * const HMCharacteristicTypeSupportedAudioStreamConfiguration API_AVAILABLE(ios(10.0), tvos(10.0), watchos(3.0)) HM_MACOS_AVAILABILITY;
 
 /*!
  * @brief Characteristic type for supported RTP stream configuration. The value is a tlv8 data.
  */
-HM_EXTERN NSString * const HMCharacteristicTypeSupportedRTPConfiguration NS_AVAILABLE_IOS(10_0) __WATCHOS_AVAILABLE(3_0) __TVOS_AVAILABLE(10_0);
+HM_EXTERN NSString * const HMCharacteristicTypeSupportedRTPConfiguration API_AVAILABLE(ios(10.0), tvos(10.0), watchos(3.0)) HM_MACOS_AVAILABILITY;
 
 /*!
  * @brief Characteristic type for selected stream configuration. The value is a tlv8 data.
  */
-HM_EXTERN NSString * const HMCharacteristicTypeSelectedStreamConfiguration NS_AVAILABLE_IOS(10_0) __WATCHOS_AVAILABLE(3_0) __TVOS_AVAILABLE(10_0);
+HM_EXTERN NSString * const HMCharacteristicTypeSelectedStreamConfiguration API_AVAILABLE(ios(10.0), tvos(10.0), watchos(3.0)) HM_MACOS_AVAILABILITY;
 
 /*!
  * @brief Characteristic type for volume control. The value is float.
  */
-HM_EXTERN NSString * const HMCharacteristicTypeVolume NS_AVAILABLE_IOS(10_0) __WATCHOS_AVAILABLE(3_0) __TVOS_AVAILABLE(10_0);
+HM_EXTERN NSString * const HMCharacteristicTypeVolume API_AVAILABLE(ios(10.0), tvos(10.0), watchos(3.0)) HM_MACOS_AVAILABILITY;
 
 /*!
  * @brief Characteristic type for mute control. The value is boolean.
  */
-HM_EXTERN NSString * const HMCharacteristicTypeMute NS_AVAILABLE_IOS(10_0) __WATCHOS_AVAILABLE(3_0) __TVOS_AVAILABLE(10_0);
+HM_EXTERN NSString * const HMCharacteristicTypeMute API_AVAILABLE(ios(10.0), tvos(10.0), watchos(3.0)) HM_MACOS_AVAILABILITY;
 
 /*!
  * @brief Characteristic type for camera night vision. The value is boolean.
  */
-HM_EXTERN NSString * const HMCharacteristicTypeNightVision NS_AVAILABLE_IOS(10_0) __WATCHOS_AVAILABLE(3_0) __TVOS_AVAILABLE(10_0);
+HM_EXTERN NSString * const HMCharacteristicTypeNightVision API_AVAILABLE(ios(10.0), tvos(10.0), watchos(3.0)) HM_MACOS_AVAILABILITY;
 
 /*!
  * @brief Characteristic type for camera optical zoom. The value is float.
  */
-HM_EXTERN NSString * const HMCharacteristicTypeOpticalZoom NS_AVAILABLE_IOS(10_0) __WATCHOS_AVAILABLE(3_0) __TVOS_AVAILABLE(10_0);
+HM_EXTERN NSString * const HMCharacteristicTypeOpticalZoom API_AVAILABLE(ios(10.0), tvos(10.0), watchos(3.0)) HM_MACOS_AVAILABILITY;
 
 /*!
  * @brief Characteristic type for camera digital zoom. The value is float.
  */
-HM_EXTERN NSString * const HMCharacteristicTypeDigitalZoom NS_AVAILABLE_IOS(10_0) __WATCHOS_AVAILABLE(3_0) __TVOS_AVAILABLE(10_0);
+HM_EXTERN NSString * const HMCharacteristicTypeDigitalZoom API_AVAILABLE(ios(10.0), tvos(10.0), watchos(3.0)) HM_MACOS_AVAILABILITY;
 
 /*!
  * @brief Characteristic type for camera image rotation. The value is float with valid values: 0, 90, 180 and 270
  */
-HM_EXTERN NSString * const HMCharacteristicTypeImageRotation NS_AVAILABLE_IOS(10_0) __WATCHOS_AVAILABLE(3_0) __TVOS_AVAILABLE(10_0);
+HM_EXTERN NSString * const HMCharacteristicTypeImageRotation API_AVAILABLE(ios(10.0), tvos(10.0), watchos(3.0)) HM_MACOS_AVAILABILITY;
 
 /*!
  * @brief Characteristic type for image mirroring. The value is boolean.
  */
-HM_EXTERN NSString * const HMCharacteristicTypeImageMirroring NS_AVAILABLE_IOS(10_0) __WATCHOS_AVAILABLE(3_0) __TVOS_AVAILABLE(10_0);
+HM_EXTERN NSString * const HMCharacteristicTypeImageMirroring API_AVAILABLE(ios(10.0), tvos(10.0), watchos(3.0)) HM_MACOS_AVAILABILITY;
 
 /*!
  * @brief Characteristic type for label namespace used to label the services on an accessory with
  *        multiple services of the same type. The value of the characteristic is one of the values
  *        defined for HMCharacteristicValueLabelNamespace.
  */
-HM_EXTERN NSString * const HMCharacteristicTypeLabelNamespace NS_AVAILABLE_IOS(10_3) __WATCHOS_AVAILABLE(3_2) __TVOS_AVAILABLE(10_2);
+HM_EXTERN NSString * const HMCharacteristicTypeLabelNamespace API_AVAILABLE(ios(10.3), tvos(10.2), watchos(3.2)) HM_MACOS_AVAILABILITY;
 
 /*!
  * @brief Characteristic type describing the index of the label for the service on accessory with multiple
@@ -520,205 +520,206 @@
  *        For a label namespace of HMCharacteristicValueLabelNamespaceNumeral, label index indicates the arabic
  *        numeral - 1, 2, 3, and so on.
  */
-HM_EXTERN NSString * const HMCharacteristicTypeLabelIndex NS_AVAILABLE_IOS(10_3) __WATCHOS_AVAILABLE(3_2) __TVOS_AVAILABLE(10_2);
+HM_EXTERN NSString * const HMCharacteristicTypeLabelIndex API_AVAILABLE(ios(10.3), tvos(10.2), watchos(3.2)) HM_MACOS_AVAILABILITY;
 
 /*!
- * @brief Characteristic type for active status. The value is boolean.
+ * @brief Characteristic type for active status. The value is one of the
+ *        values defined for HMCharacteristicValueActivationState.
  */
-HM_EXTERN NSString * const HMCharacteristicTypeActive NS_AVAILABLE_IOS(10_2) __WATCHOS_AVAILABLE(3_1_1) __TVOS_AVAILABLE(10_1);
+HM_EXTERN NSString * const HMCharacteristicTypeActive API_AVAILABLE(ios(10.2), tvos(10.1), watchos(3.1.1)) HM_MACOS_AVAILABILITY;
 
 /*!
  * @brief Characteristic type for air purifier current state. The value is
  *        one of the value defined for HMCharacteristicValueCurrentAirPurifierState.
  */
-HM_EXTERN NSString * const HMCharacteristicTypeCurrentAirPurifierState NS_AVAILABLE_IOS(10_2) __WATCHOS_AVAILABLE(3_1_1) __TVOS_AVAILABLE(10_1);
+HM_EXTERN NSString * const HMCharacteristicTypeCurrentAirPurifierState API_AVAILABLE(ios(10.2), tvos(10.1), watchos(3.1.1)) HM_MACOS_AVAILABILITY;
 
 /*!
  * @brief Characteristic type for air purifier target state. The value is
  *        one of the value defined for HMCharacteristicValueTargetAirPurifierState.
  */
-HM_EXTERN NSString * const HMCharacteristicTypeTargetAirPurifierState NS_AVAILABLE_IOS(10_2) __WATCHOS_AVAILABLE(3_1_1) __TVOS_AVAILABLE(10_1);
+HM_EXTERN NSString * const HMCharacteristicTypeTargetAirPurifierState API_AVAILABLE(ios(10.2), tvos(10.1), watchos(3.1.1)) HM_MACOS_AVAILABILITY;
 
 /*!
  * @brief Characteristic type for current fan state. The value is
  *        one of the values defined for HMCharacteristicValueCurrentFanState.
  */
-HM_EXTERN NSString * const HMCharacteristicTypeCurrentFanState NS_AVAILABLE_IOS(10_2) __WATCHOS_AVAILABLE(3_1_1) __TVOS_AVAILABLE(10_1);
+HM_EXTERN NSString * const HMCharacteristicTypeCurrentFanState API_AVAILABLE(ios(10.2), tvos(10.1), watchos(3.1.1)) HM_MACOS_AVAILABILITY;
 
 /*!
  * @brief Characteristic type for heater/cooler current state. The value is
  *        one of the values defined for HMCharacteristicValueCurrentHeaterCoolerState.
  */
-HM_EXTERN NSString * const HMCharacteristicTypeCurrentHeaterCoolerState NS_AVAILABLE_IOS(10_2) __WATCHOS_AVAILABLE(3_1_1) __TVOS_AVAILABLE(10_1);
+HM_EXTERN NSString * const HMCharacteristicTypeCurrentHeaterCoolerState API_AVAILABLE(ios(10.2), tvos(10.1), watchos(3.1.1)) HM_MACOS_AVAILABILITY;
 
 /*!
  * @brief Characteristic type for humidifier/dehumidifier current state. The value is
  *        one of the values defined for HMCharacteristicValueCurrentHumidifierDehumidifierState.
  */
-HM_EXTERN NSString * const HMCharacteristicTypeCurrentHumidifierDehumidifierState NS_AVAILABLE_IOS(10_2) __WATCHOS_AVAILABLE(3_1_1) __TVOS_AVAILABLE(10_1);
+HM_EXTERN NSString * const HMCharacteristicTypeCurrentHumidifierDehumidifierState API_AVAILABLE(ios(10.2), tvos(10.1), watchos(3.1.1)) HM_MACOS_AVAILABILITY;
 
 /*!
  * @brief Characteristic type for current slat state. The value is
  *        one of the values defined for HMCharacteristicValueCurrentSlatState.
  */
-HM_EXTERN NSString * const HMCharacteristicTypeCurrentSlatState NS_AVAILABLE_IOS(10_2) __WATCHOS_AVAILABLE(3_1_1) __TVOS_AVAILABLE(10_1);
+HM_EXTERN NSString * const HMCharacteristicTypeCurrentSlatState API_AVAILABLE(ios(10.2), tvos(10.1), watchos(3.1.1)) HM_MACOS_AVAILABILITY;
 
 /*!
  * @brief Characteristic type for water level. The value is in percentage units.
  */
-HM_EXTERN NSString * const HMCharacteristicTypeWaterLevel NS_AVAILABLE_IOS(10_2) __WATCHOS_AVAILABLE(3_1_1) __TVOS_AVAILABLE(10_1);
+HM_EXTERN NSString * const HMCharacteristicTypeWaterLevel API_AVAILABLE(ios(10.2), tvos(10.1), watchos(3.1.1)) HM_MACOS_AVAILABILITY;
 
 /*!
  * @brief Characteristic type for filter change indication. The value is
  *        one of the values defined for HMCharacteristicValueFilterChange.
  */
-HM_EXTERN NSString * const HMCharacteristicTypeFilterChangeIndication NS_AVAILABLE_IOS(10_2) __WATCHOS_AVAILABLE(3_1_1) __TVOS_AVAILABLE(10_1);
+HM_EXTERN NSString * const HMCharacteristicTypeFilterChangeIndication API_AVAILABLE(ios(10.2), tvos(10.1), watchos(3.1.1)) HM_MACOS_AVAILABILITY;
 
 /*!
  * @brief Characteristic type for filter life level. The value is in percentage units.
  */
-HM_EXTERN NSString * const HMCharacteristicTypeFilterLifeLevel NS_AVAILABLE_IOS(10_2) __WATCHOS_AVAILABLE(3_1_1) __TVOS_AVAILABLE(10_1);
+HM_EXTERN NSString * const HMCharacteristicTypeFilterLifeLevel API_AVAILABLE(ios(10.2), tvos(10.1), watchos(3.1.1)) HM_MACOS_AVAILABILITY;
 
 /*!
  * @brief Characteristic type for resetting filter change indication. The characteristic
  *        is write-only that takes a boolean value of 1.
  */
-HM_EXTERN NSString * const HMCharacteristicTypeFilterResetChangeIndication NS_AVAILABLE_IOS(10_2) __WATCHOS_AVAILABLE(3_1_1) __TVOS_AVAILABLE(10_1);
+HM_EXTERN NSString * const HMCharacteristicTypeFilterResetChangeIndication API_AVAILABLE(ios(10.2), tvos(10.1), watchos(3.1.1)) HM_MACOS_AVAILABILITY;
 
 /*!
  * @brief Characteristic type for locking physical controls. The value is
  *        one of the values defined for HMCharacteristicValueLockPhysicalControlsState.
  */
-HM_EXTERN NSString * const HMCharacteristicTypeLockPhysicalControls NS_AVAILABLE_IOS(10_2) __WATCHOS_AVAILABLE(3_1_1) __TVOS_AVAILABLE(10_1);
+HM_EXTERN NSString * const HMCharacteristicTypeLockPhysicalControls API_AVAILABLE(ios(10.2), tvos(10.1), watchos(3.1.1)) HM_MACOS_AVAILABILITY;
 
 /*!
  * @brief Characteristic type for swing mode. The value is
  *        one of the values defined for HMCharacteristicValueSwingMode.
  */
-HM_EXTERN NSString * const HMCharacteristicTypeSwingMode NS_AVAILABLE_IOS(10_2) __WATCHOS_AVAILABLE(3_1_1) __TVOS_AVAILABLE(10_1);
+HM_EXTERN NSString * const HMCharacteristicTypeSwingMode API_AVAILABLE(ios(10.2), tvos(10.1), watchos(3.1.1)) HM_MACOS_AVAILABILITY;
 
 /*!
  * @brief Characteristic type for target heater/cooler state. The value is
  *        one of the values defined for HMCharacteristicValueTargetHeaterCoolerState.
  */
-HM_EXTERN NSString * const HMCharacteristicTypeTargetHeaterCoolerState NS_AVAILABLE_IOS(10_2) __WATCHOS_AVAILABLE(3_1_1) __TVOS_AVAILABLE(10_1);
+HM_EXTERN NSString * const HMCharacteristicTypeTargetHeaterCoolerState API_AVAILABLE(ios(10.2), tvos(10.1), watchos(3.1.1)) HM_MACOS_AVAILABILITY;
 
 /*!
  * @brief Characteristic type for target humidifier/dehumidifier state. The value
  *        is one of the values defined for HMCharacteristicValueTargetHumidifierDehumidifierState.
  */
-HM_EXTERN NSString * const HMCharacteristicTypeTargetHumidifierDehumidifierState NS_AVAILABLE_IOS(10_2) __WATCHOS_AVAILABLE(3_1_1) __TVOS_AVAILABLE(10_1);
+HM_EXTERN NSString * const HMCharacteristicTypeTargetHumidifierDehumidifierState API_AVAILABLE(ios(10.2), tvos(10.1), watchos(3.1.1)) HM_MACOS_AVAILABILITY;
 
 /*!
  * @brief Characteristic type for target fan state. The value is
  *        one of the values defined for HMCharacteristicValueTargetFanState.
  */
-HM_EXTERN NSString * const HMCharacteristicTypeTargetFanState NS_AVAILABLE_IOS(10_2) __WATCHOS_AVAILABLE(3_1_1) __TVOS_AVAILABLE(10_1);
+HM_EXTERN NSString * const HMCharacteristicTypeTargetFanState API_AVAILABLE(ios(10.2), tvos(10.1), watchos(3.1.1)) HM_MACOS_AVAILABILITY;
 
 /*!
  * @brief Characteristic type for slat type. The value is
  *        one of the values defined for HMCharacteristicValueSlatType.
  */
-HM_EXTERN NSString * const HMCharacteristicTypeSlatType NS_AVAILABLE_IOS(10_2) __WATCHOS_AVAILABLE(3_1_1) __TVOS_AVAILABLE(10_1);
+HM_EXTERN NSString * const HMCharacteristicTypeSlatType API_AVAILABLE(ios(10.2), tvos(10.1), watchos(3.1.1)) HM_MACOS_AVAILABILITY;
 
 /*!
  * @brief Characteristic type for current tilt angle. The value is a float representing the angle in arc degrees.
  */
-HM_EXTERN NSString * const HMCharacteristicTypeCurrentTilt NS_AVAILABLE_IOS(10_2) __WATCHOS_AVAILABLE(3_1_1) __TVOS_AVAILABLE(10_1);
+HM_EXTERN NSString * const HMCharacteristicTypeCurrentTilt API_AVAILABLE(ios(10.2), tvos(10.1), watchos(3.1.1)) HM_MACOS_AVAILABILITY;
 
 /*!
  * @brief Characteristic type for target tilt angle. The value is a float representing the angle in arc degrees.
  */
-HM_EXTERN NSString * const HMCharacteristicTypeTargetTilt NS_AVAILABLE_IOS(10_2) __WATCHOS_AVAILABLE(3_1_1) __TVOS_AVAILABLE(10_1);
+HM_EXTERN NSString * const HMCharacteristicTypeTargetTilt API_AVAILABLE(ios(10.2), tvos(10.1), watchos(3.1.1)) HM_MACOS_AVAILABILITY;
 
 /*!
  * @brief Characteristic type for density of ozone. The value of the characteristic is
  *        in units of micrograms/m^3.
  */
-HM_EXTERN NSString * const HMCharacteristicTypeOzoneDensity NS_AVAILABLE_IOS(10_2) __WATCHOS_AVAILABLE(3_1_1) __TVOS_AVAILABLE(10_1);
+HM_EXTERN NSString * const HMCharacteristicTypeOzoneDensity API_AVAILABLE(ios(10.2), tvos(10.1), watchos(3.1.1)) HM_MACOS_AVAILABILITY;
 
 /*!
  * @brief Characteristic type for density of nitrogen dioxide. The value of the characteristic is
  *        in units of micrograms/m^3.
  */
-HM_EXTERN NSString * const HMCharacteristicTypeNitrogenDioxideDensity NS_AVAILABLE_IOS(10_2) __WATCHOS_AVAILABLE(3_1_1) __TVOS_AVAILABLE(10_1);
+HM_EXTERN NSString * const HMCharacteristicTypeNitrogenDioxideDensity API_AVAILABLE(ios(10.2), tvos(10.1), watchos(3.1.1)) HM_MACOS_AVAILABILITY;
 
 /*!
  * @brief Characteristic type for density of sulphur dioxide. The value of the characteristic is
  *        in units of micrograms/m^3.
  */
-HM_EXTERN NSString * const HMCharacteristicTypeSulphurDioxideDensity NS_AVAILABLE_IOS(10_2) __WATCHOS_AVAILABLE(3_1_1) __TVOS_AVAILABLE(10_1);
+HM_EXTERN NSString * const HMCharacteristicTypeSulphurDioxideDensity API_AVAILABLE(ios(10.2), tvos(10.1), watchos(3.1.1)) HM_MACOS_AVAILABILITY;
 
 /*!
  * @brief Characteristic type for density of air-particulate matter of size 2.5 micrograms. The
  *        value of the characteristic is in units of micrograms/m^3.
  */
-HM_EXTERN NSString * const HMCharacteristicTypePM2_5Density NS_AVAILABLE_IOS(10_2) __WATCHOS_AVAILABLE(3_1_1) __TVOS_AVAILABLE(10_1);
+HM_EXTERN NSString * const HMCharacteristicTypePM2_5Density API_AVAILABLE(ios(10.2), tvos(10.1), watchos(3.1.1)) HM_MACOS_AVAILABILITY;
 
 /*!
  * @brief Characteristic type for density of air-particulate matter of size 10 micrograms. The
  *        value of the characteristic is in units of micrograms/m^3.
  */
-HM_EXTERN NSString * const HMCharacteristicTypePM10Density NS_AVAILABLE_IOS(10_2) __WATCHOS_AVAILABLE(3_1_1) __TVOS_AVAILABLE(10_1);
+HM_EXTERN NSString * const HMCharacteristicTypePM10Density API_AVAILABLE(ios(10.2), tvos(10.1), watchos(3.1.1)) HM_MACOS_AVAILABILITY;
 
 /*!
  * @brief Characteristic type for density of volatile organic compounds. The value of the
  *        characteristic is in units of micrograms/m^3.
  */
-HM_EXTERN NSString * const HMCharacteristicTypeVolatileOrganicCompoundDensity NS_AVAILABLE_IOS(10_2) __WATCHOS_AVAILABLE(3_1_1) __TVOS_AVAILABLE(10_1);
+HM_EXTERN NSString * const HMCharacteristicTypeVolatileOrganicCompoundDensity API_AVAILABLE(ios(10.2), tvos(10.1), watchos(3.1.1)) HM_MACOS_AVAILABILITY;
 
 /*!
  * @brief Characteristic type for dehumidifier threshold. The value of the characteristic is
  *        a float value in percent.
  */
-HM_EXTERN NSString * const HMCharacteristicTypeDehumidifierThreshold NS_AVAILABLE_IOS(10_2) __WATCHOS_AVAILABLE(3_1_1) __TVOS_AVAILABLE(10_1);
+HM_EXTERN NSString * const HMCharacteristicTypeDehumidifierThreshold API_AVAILABLE(ios(10.2), tvos(10.1), watchos(3.1.1)) HM_MACOS_AVAILABILITY;
 
 /*!
  * @brief Characteristic type for humidifier threshold. The value of the characteristic is
  *        a float value in percent.
  */
-HM_EXTERN NSString * const HMCharacteristicTypeHumidifierThreshold NS_AVAILABLE_IOS(10_2) __WATCHOS_AVAILABLE(3_1_1) __TVOS_AVAILABLE(10_1);
+HM_EXTERN NSString * const HMCharacteristicTypeHumidifierThreshold API_AVAILABLE(ios(10.2), tvos(10.1), watchos(3.1.1)) HM_MACOS_AVAILABILITY;
 
 /*!
  * @brief Characteristic type for color temperature. The value of the characteristic is
  *        an int representing the mired value of the color temperature.
  */
-HM_EXTERN NSString * const HMCharacteristicTypeColorTemperature API_AVAILABLE(ios(11.0), watchos(4.0), tvos(11.0));
+HM_EXTERN NSString * const HMCharacteristicTypeColorTemperature API_AVAILABLE(ios(11.0), watchos(4.0), tvos(11.0)) HM_MACOS_AVAILABILITY;
 
 /*!
  * @brief Characteristic type for program mode. The value of the characteristic is one of the values defined
  *        for HMCharacteristicValueProgramMode.
  */
-HM_EXTERN NSString * const HMCharacteristicTypeProgramMode API_AVAILABLE(ios(11.2), watchos(4.2), tvos(11.2));
+HM_EXTERN NSString * const HMCharacteristicTypeProgramMode API_AVAILABLE(ios(11.2), watchos(4.2), tvos(11.2)) HM_MACOS_AVAILABILITY;
 
 /*!
  * @brief Characteristic type for in use. The value of the characteristic is one of the values
  *        defined for HMCharacteristicValueUsageState.
  */
-HM_EXTERN NSString * const HMCharacteristicTypeInUse API_AVAILABLE(ios(11.2), watchos(4.2), tvos(11.2));
+HM_EXTERN NSString * const HMCharacteristicTypeInUse API_AVAILABLE(ios(11.2), watchos(4.2), tvos(11.2)) HM_MACOS_AVAILABILITY;
 
 /*!
  * @brief Characteristic type for set duration. The value of the characteristic is an int value in
  *        seconds.
  */
-HM_EXTERN NSString * const HMCharacteristicTypeSetDuration API_AVAILABLE(ios(11.2), watchos(4.2), tvos(11.2));;
+HM_EXTERN NSString * const HMCharacteristicTypeSetDuration API_AVAILABLE(ios(11.2), watchos(4.2), tvos(11.2)) HM_MACOS_AVAILABILITY;;
 
 /*!
  * @brief Characteristic type for remaining duration. The value of the characteristic is an int value in
  *        seconds.
  */
-HM_EXTERN NSString * const HMCharacteristicTypeRemainingDuration API_AVAILABLE(ios(11.2), watchos(4.2), tvos(11.2));;
+HM_EXTERN NSString * const HMCharacteristicTypeRemainingDuration API_AVAILABLE(ios(11.2), watchos(4.2), tvos(11.2)) HM_MACOS_AVAILABILITY;;
 
 /*!
  * @brief Characteristic type for valve type. The value of the characteristic is one of the values
  *        defined for HMCharacteristicValueValveType.
  */
-HM_EXTERN NSString * const HMCharacteristicTypeValveType API_AVAILABLE(ios(11.2), watchos(4.2), tvos(11.2));;
+HM_EXTERN NSString * const HMCharacteristicTypeValveType API_AVAILABLE(ios(11.2), watchos(4.2), tvos(11.2)) HM_MACOS_AVAILABILITY;;
 
 /*!
  * @brief Characteristic type for is-configured. The value of the characteristic is one of the values
  *        defined for HMCharacteristicValueConfigurationState.
  */
-HM_EXTERN NSString * const HMCharacteristicTypeIsConfigured API_AVAILABLE(ios(11.2), watchos(4.2), tvos(11.2));;
+HM_EXTERN NSString * const HMCharacteristicTypeIsConfigured API_AVAILABLE(ios(11.2), watchos(4.2), tvos(11.2)) HM_MACOS_AVAILABILITY;;
 
 NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMCharacteristicWriteAction.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMCharacteristicWriteAction.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMCharacteristicWriteAction.h	2018-04-30 19:56:24.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMCharacteristicWriteAction.h	2018-05-30 21:11:00.000000000 -0700
@@ -4,6 +4,7 @@
 // Copyright (c) 2014-2015 Apple Inc. All rights reserved.
 
 #import <Foundation/Foundation.h>
+#import <HomeKit/HMDefines.h>
 #import <HomeKit/HMAction.h>
 
 NS_ASSUME_NONNULL_BEGIN
@@ -14,7 +15,7 @@
  * @brief This class is used to represent an entry in an action set that writes a specific
  *        value to a characteristic.
  */
-NS_CLASS_AVAILABLE_IOS(8_0) __WATCHOS_AVAILABLE(2_0) __TVOS_AVAILABLE(10_0)
+API_AVAILABLE(ios(8.0), tvos(10.0), watchos(2.0)) HM_MACOS_AVAILABILITY
 @interface HMCharacteristicWriteAction<TargetValueType : id<NSCopying>> : HMAction
 
 - (instancetype)init NS_UNAVAILABLE;
@@ -29,7 +30,7 @@
  * @return Instance object representing the characteristic write action.
  */
 - (instancetype)initWithCharacteristic:(HMCharacteristic *)characteristic
-                           targetValue:(TargetValueType)targetValue NS_DESIGNATED_INITIALIZER __WATCHOS_PROHIBITED __TVOS_PROHIBITED;
+                           targetValue:(TargetValueType)targetValue NS_DESIGNATED_INITIALIZER API_PROHIBITED(watchos, tvos);
 
 /*!
  * @brief The characteristic associated with the action.
@@ -50,7 +51,7 @@
  *                   The NSError provides more information on the status of the request, error
  *                   will be nil on success.
  */
-- (void)updateTargetValue:(TargetValueType)targetValue completionHandler:(void (^)(NSError * __nullable error))completion __WATCHOS_PROHIBITED __TVOS_PROHIBITED;
+- (void)updateTargetValue:(TargetValueType)targetValue completionHandler:(void (^)(NSError * __nullable error))completion API_PROHIBITED(watchos, tvos);
 
 @end
 
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMDefines.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMDefines.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMDefines.h	2018-04-30 19:56:24.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMDefines.h	2018-05-30 21:11:00.000000000 -0700
@@ -12,3 +12,7 @@
 #define HM_EXTERN   extern __attribute__((visibility ("default")))
 #endif
 #endif
+
+#ifndef HM_MACOS_AVAILABILITY
+#define HM_MACOS_AVAILABILITY API_PROHIBITED(macos)
+#endif
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMDurationEvent.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMDurationEvent.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMDurationEvent.h	2018-04-30 19:56:24.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMDurationEvent.h	2018-05-30 21:11:00.000000000 -0700
@@ -4,6 +4,7 @@
 //  Copyright (c) 2017 Apple Inc. All rights reserved.
 
 #import <Foundation/Foundation.h>
+#import <HomeKit/HMDefines.h>
 #import <HomeKit/HMTimeEvent.h>
 
 NS_ASSUME_NONNULL_BEGIN
@@ -11,7 +12,7 @@
 /*!
  * @brief This class is used to represent a duration of time.
  */
-API_AVAILABLE(ios(11.0), watchos(4.0), tvos(11.0))
+API_AVAILABLE(ios(11.0), watchos(4.0), tvos(11.0)) HM_MACOS_AVAILABILITY
 @interface HMDurationEvent : HMTimeEvent <NSCopying, NSMutableCopying>
 
 - (instancetype)init NS_UNAVAILABLE;
@@ -36,7 +37,7 @@
 /*!
  * @brief This class is used to represent a duration of time.
  */
-API_AVAILABLE(ios(11.0), watchos(4.0), tvos(11.0))
+API_AVAILABLE(ios(11.0), watchos(4.0), tvos(11.0)) HM_MACOS_AVAILABILITY
 @interface HMMutableDurationEvent : HMDurationEvent
 
 - (instancetype)init NS_UNAVAILABLE;
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMError.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMError.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMError.h	2018-04-30 19:16:01.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMError.h	2018-05-31 01:40:09.000000000 -0700
@@ -8,7 +8,7 @@
 
 NS_ASSUME_NONNULL_BEGIN
 
-HM_EXTERN NSString * const HMErrorDomain NS_AVAILABLE_IOS(8_0);
+HM_EXTERN NSString * const HMErrorDomain API_AVAILABLE(ios(8.0)) HM_MACOS_AVAILABILITY;
 
 /*!
  * @brief This enumeration describes the possible error constants that can be
@@ -98,18 +98,19 @@
     HMErrorCodeMissingEntitlement                      = 80,
     HMErrorCodeCannotUnblockNonBridgeAccessory         = 81,
     HMErrorCodeDeviceLocked                            = 82,
-    HMErrorCodeCannotRemoveBuiltinActionSet            NS_ENUM_AVAILABLE_IOS(9_0) = 83,
-    HMErrorCodeLocationForHomeDisabled                 NS_ENUM_AVAILABLE_IOS(9_0) = 84,
-    HMErrorCodeNotAuthorizedForLocationServices        NS_ENUM_AVAILABLE_IOS(9_0) = 85,
-    HMErrorCodeReferToUserManual                       NS_ENUM_AVAILABLE_IOS(9_3) = 86,
-    HMErrorCodeInvalidOrMissingAuthorizationData       NS_ENUM_AVAILABLE_IOS(10) = 87,
-    HMErrorCodeBridgedAccessoryNotReachable            NS_ENUM_AVAILABLE_IOS(10) = 88,
-    HMErrorCodeNotAuthorizedForMicrophoneAccess        NS_ENUM_AVAILABLE_IOS(10) = 89,
-    HMErrorCodeIncompatibleNetwork                     NS_ENUM_AVAILABLE_IOS(10_2) = 90,
-    HMErrorCodeNoHomeHub                               NS_ENUM_AVAILABLE_IOS(11_0) = 91,
-    HMErrorCodeNoCompatibleHomeHub                     NS_ENUM_AVAILABLE_IOS(11_0) = 92,
-    HMErrorCodeIncompatibleAccessory                   NS_ENUM_AVAILABLE_IOS(11_3) = 93,
-    HMErrorCodeIncompatibleHomeHub                     API_DEPRECATED_WITH_REPLACEMENT("HMErrorCodeNoCompatibleHomeHub", ios(11.0, 11.0), watchos(4.0, 4.0), tvos(11.0, 11.0)) = HMErrorCodeNoCompatibleHomeHub,
-} NS_AVAILABLE_IOS(8_0) __WATCHOS_AVAILABLE(2_0) __TVOS_AVAILABLE(10_0);
+    HMErrorCodeCannotRemoveBuiltinActionSet             API_AVAILABLE(ios(9.0))= 83,
+    HMErrorCodeLocationForHomeDisabled                  API_AVAILABLE(ios(9.0))= 84,
+    HMErrorCodeNotAuthorizedForLocationServices         API_AVAILABLE(ios(9.0))= 85,
+    HMErrorCodeReferToUserManual                        API_AVAILABLE(ios(9.3))= 86,
+    HMErrorCodeInvalidOrMissingAuthorizationData        API_AVAILABLE(ios(10))= 87,
+    HMErrorCodeBridgedAccessoryNotReachable             API_AVAILABLE(ios(10))= 88,
+    HMErrorCodeNotAuthorizedForMicrophoneAccess         API_AVAILABLE(ios(10))= 89,
+    HMErrorCodeIncompatibleNetwork                      API_AVAILABLE(ios(10.2))= 90,
+    HMErrorCodeNoHomeHub                                API_AVAILABLE(ios(11.0))= 91,
+    HMErrorCodeNoCompatibleHomeHub                      API_AVAILABLE(ios(11.0))= 92,
+    HMErrorCodeIncompatibleAccessory                    API_AVAILABLE(ios(11.3))= 93,
+    HMErrorCodeIncompatibleHomeHub                      API_DEPRECATED_WITH_REPLACEMENT("HMErrorCodeNoCompatibleHomeHub", ios(11.0, 11.0), watchos(4.0, 4.0), tvos(11.0, 11.0)) API_UNAVAILABLE(macos)= HMErrorCodeNoCompatibleHomeHub,
+    HMErrorCodeObjectWithSimilarNameExists              API_AVAILABLE(ios(12.0))= 95,
+} API_AVAILABLE(ios(8.0), tvos(10.0), watchos(2.0)) HM_MACOS_AVAILABILITY;
 
 NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMEvent.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMEvent.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMEvent.h	2018-04-30 19:56:24.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMEvent.h	2018-05-30 21:11:00.000000000 -0700
@@ -4,6 +4,7 @@
 //  Copyright (c) 2015 Apple Inc. All rights reserved.
 
 #import <Foundation/Foundation.h>
+#import <HomeKit/HMDefines.h>
 
 @class HMHome;
 
@@ -12,7 +13,7 @@
 /*!
  * @brief This class is used to represent a generic HomeKit event.
  */
-NS_CLASS_AVAILABLE_IOS(9_0) __WATCHOS_AVAILABLE(2_0) __TVOS_AVAILABLE(10_0)
+API_AVAILABLE(ios(9.0), tvos(10.0), watchos(2.0)) HM_MACOS_AVAILABILITY
 @interface HMEvent : NSObject
 
 /*!
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMEventTrigger.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMEventTrigger.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMEventTrigger.h	2018-03-14 03:02:24.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMEventTrigger.h	2018-05-31 01:41:07.000000000 -0700
@@ -6,6 +6,7 @@
 //
 
 #import <Foundation/Foundation.h>
+#import <HomeKit/HMDefines.h>
 #import <HomeKit/HMTrigger.h>
 #import <HomeKit/HMEventTriggerActivationState.h>
 #import <HomeKit/HMSignificantTimeEvent.h>
@@ -25,17 +26,17 @@
 /*!
  * @brief Specifies the key path for a characteristic in a NSPredicate
  */
-HM_EXTERN NSString * const HMCharacteristicKeyPath NS_AVAILABLE_IOS(9_0) __WATCHOS_AVAILABLE(2_0) __TVOS_AVAILABLE(10_0);
+HM_EXTERN NSString * const HMCharacteristicKeyPath API_AVAILABLE(ios(9.0), tvos(10.0), watchos(2.0)) HM_MACOS_AVAILABILITY;
 
 /*!
  * @brief Specifies the key path for a characteristic value in a NSPredicate
  */
-HM_EXTERN NSString * const HMCharacteristicValueKeyPath NS_AVAILABLE_IOS(9_0) __WATCHOS_AVAILABLE(2_0) __TVOS_AVAILABLE(10_0);
+HM_EXTERN NSString * const HMCharacteristicValueKeyPath API_AVAILABLE(ios(9.0), tvos(10.0), watchos(2.0)) HM_MACOS_AVAILABILITY;
 
 /*!
  * @brief Specifies the key path for a presence event in a NSPredicate
  */
-HM_EXTERN NSString * const HMPresenceKeyPath API_AVAILABLE(ios(11.0), watchos(4.0), tvos(11.0));
+HM_EXTERN NSString * const HMPresenceKeyPath API_AVAILABLE(ios(11.0), watchos(4.0), tvos(11.0)) HM_MACOS_AVAILABILITY;
 
 
 /*!
@@ -43,7 +44,7 @@
  *
  * @discussion This class represents a trigger that is based on events.
  */
-NS_CLASS_AVAILABLE_IOS(9_0) __WATCHOS_AVAILABLE(2_0) __TVOS_AVAILABLE(10_0)
+API_AVAILABLE(ios(9.0), tvos(10.0), watchos(2.0)) HM_MACOS_AVAILABILITY
 @interface HMEventTrigger : HMTrigger
 
 - (instancetype)init NS_UNAVAILABLE;
@@ -63,7 +64,7 @@
  */
 - (instancetype)initWithName:(NSString *)name
                       events:(NSArray<HMEvent *> *)events
-                   predicate:(nullable NSPredicate *)predicate __WATCHOS_PROHIBITED __TVOS_PROHIBITED;
+                   predicate:(nullable NSPredicate *)predicate API_PROHIBITED(watchos, tvos);
 
 /*!
  * @brief Initializes a new event trigger object.
@@ -87,7 +88,7 @@
                       events:(NSArray<HMEvent *> *)events
                    endEvents:(nullable NSArray<HMEvent *> *)endEvents
                  recurrences:(nullable NSArray<NSDateComponents *> *)recurrences
-                   predicate:(nullable NSPredicate *)predicate API_AVAILABLE(ios(11.0)) __WATCHOS_PROHIBITED __TVOS_PROHIBITED;
+                   predicate:(nullable NSPredicate *)predicate API_AVAILABLE(ios(11.0)) API_PROHIBITED(watchos, tvos);
 
 /*!
  * @brief The events associated with the trigger.
@@ -132,7 +133,7 @@
  *                   The NSError provides more information on the status of the request, error
  *                   will be nil on success.
  */
-- (void)addEvent:(HMEvent *)event completionHandler:(void (^)(NSError * __nullable error))completion API_DEPRECATED("Use updateEvents:completionHandler: instead", ios(9.0, 11.0)) __WATCHOS_PROHIBITED __TVOS_PROHIBITED;
+- (void)addEvent:(HMEvent *)event completionHandler:(void (^)(NSError * __nullable error))completion API_DEPRECATED("Use updateEvents:completionHandler: instead", ios(9.0, 11.0)) API_PROHIBITED(watchos, tvos);
 
 /*!
  * @brief Removes the specified event from the event trigger.
@@ -143,7 +144,7 @@
  *                   The NSError provides more information on the status of the request, error
  *                   will be nil on success.
  */
-- (void)removeEvent:(HMEvent *)event completionHandler:(void (^)(NSError * __nullable error))completion API_DEPRECATED("Use updateEvents:completionHandler: instead", ios(9.0, 11.0))  __WATCHOS_PROHIBITED __TVOS_PROHIBITED;
+- (void)removeEvent:(HMEvent *)event completionHandler:(void (^)(NSError * __nullable error))completion API_DEPRECATED("Use updateEvents:completionHandler: instead", ios(9.0, 11.0)) API_PROHIBITED(watchos, tvos);
 
 /*!
  * @brief Updates the set of events in the event trigger.
@@ -154,7 +155,7 @@
  *                   The NSError provides more information on the status of the request, error
  *                   will be nil on success.
  */
-- (void)updateEvents:(NSArray<HMEvent *> *)events completionHandler:(void (^)(NSError * __nullable error))completion API_AVAILABLE(ios(11.0)) __WATCHOS_PROHIBITED __TVOS_PROHIBITED;
+- (void)updateEvents:(NSArray<HMEvent *> *)events completionHandler:(void (^)(NSError * __nullable error))completion API_AVAILABLE(ios(11.0)) API_PROHIBITED(watchos, tvos);
 
 /*!
  * @brief Updates the set of events in the event trigger.
@@ -165,7 +166,7 @@
  *                   The NSError provides more information on the status of the request, error
  *                   will be nil on success.
  */
-- (void)updateEndEvents:(NSArray<HMEvent *> *)endEvents completionHandler:(void (^)(NSError * __nullable error))completion API_AVAILABLE(ios(11.0)) __WATCHOS_PROHIBITED __TVOS_PROHIBITED;
+- (void)updateEndEvents:(NSArray<HMEvent *> *)endEvents completionHandler:(void (^)(NSError * __nullable error))completion API_AVAILABLE(ios(11.0)) API_PROHIBITED(watchos, tvos);
 
 /*!
  * @brief This method replaces the predicate used to evaluate execution of the action sets associated with the trigger.
@@ -176,7 +177,7 @@
  *                   The NSError provides more information on the status of the request,
  *                   error will be nil on success. 
  */
-- (void)updatePredicate:(nullable NSPredicate *)predicate completionHandler:(void (^)(NSError * __nullable error))completion __WATCHOS_PROHIBITED __TVOS_PROHIBITED;
+- (void)updatePredicate:(nullable NSPredicate *)predicate completionHandler:(void (^)(NSError * __nullable error))completion API_PROHIBITED(watchos, tvos);
 
 /*!
  * @brief This method replaces the recurrences which secifies the days of the week when the trigger is to be evaluated.
@@ -187,7 +188,7 @@
  *                   The NSError provides more information on the status of the request,
  *                   error will be nil on success.
  */
-- (void)updateRecurrences:(nullable NSArray<NSDateComponents *> *)recurrences completionHandler:(void (^)(NSError * __nullable error))completion API_AVAILABLE(ios(11.0)) __WATCHOS_PROHIBITED __TVOS_PROHIBITED;
+- (void)updateRecurrences:(nullable NSArray<NSDateComponents *> *)recurrences completionHandler:(void (^)(NSError * __nullable error))completion API_AVAILABLE(ios(11.0)) API_PROHIBITED(watchos, tvos);
 
 /*!
  * @brief This method is used to update whether the event trigger repeats or not.
@@ -198,7 +199,7 @@
  *                   The NSError provides more information on the status of the request, error
  *                   will be nil on success.
  */
-- (void)updateExecuteOnce:(BOOL)executeOnce completionHandler:(void (^)(NSError * __nullable error))completion API_AVAILABLE(ios(11.0)) __WATCHOS_PROHIBITED __TVOS_PROHIBITED;
+- (void)updateExecuteOnce:(BOOL)executeOnce completionHandler:(void (^)(NSError * __nullable error))completion API_AVAILABLE(ios(11.0)) API_PROHIBITED(watchos, tvos);
 
 @end
 
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMEventTriggerActivationState.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMEventTriggerActivationState.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMEventTriggerActivationState.h	2018-04-30 19:56:24.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMEventTriggerActivationState.h	2018-05-30 21:11:00.000000000 -0700
@@ -6,13 +6,14 @@
 //
 
 #import <Foundation/Foundation.h>
+#import <HomeKit/HMDefines.h>
 
 NS_ASSUME_NONNULL_BEGIN
 
 /*!
  * @abstract This enumeration describes the current activation state of the event trigger.
  */
-API_AVAILABLE(ios(11.0), watchos(4.0), tvos(11.0))
+API_AVAILABLE(ios(11.0), watchos(4.0), tvos(11.0)) HM_MACOS_AVAILABILITY
 typedef NS_ENUM(NSUInteger, HMEventTriggerActivationState)
 {
     /*!
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMHome.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMHome.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMHome.h	2018-04-30 19:56:24.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMHome.h	2018-05-31 01:40:09.000000000 -0700
@@ -34,7 +34,7 @@
     HMHomeHubStateNotAvailable = 0,
     HMHomeHubStateConnected,
     HMHomeHubStateDisconnected
-} NS_ENUM_AVAILABLE_IOS(11_0);
+} API_AVAILABLE(ios(11.0)) HM_MACOS_AVAILABILITY;
 
 /*!
  * @brief Represents a home.
@@ -44,7 +44,7 @@
  *             all the rooms, zones, service groups, users, triggers, and action sets in
  *             the home.
  */
-NS_CLASS_AVAILABLE_IOS(8_0) __WATCHOS_AVAILABLE(2_0) __TVOS_AVAILABLE(10_0)
+API_AVAILABLE(ios(8.0), tvos(10.0), watchos(2.0)) HM_MACOS_AVAILABILITY
 @interface HMHome : NSObject
 
 - (instancetype)init NS_UNAVAILABLE;
@@ -72,7 +72,7 @@
 /*!
  * @brief A unique identifier for the home.
  */
-@property(readonly, copy, nonatomic) NSUUID *uniqueIdentifier NS_AVAILABLE_IOS(9_0);
+@property(readonly, copy, nonatomic) NSUUID *uniqueIdentifier API_AVAILABLE(ios(9.0));
 
 /*!
  * @brief This method is used to change the name of the home.
@@ -83,7 +83,7 @@
  *                   The NSError provides more information on the status of the request, error
  *                   will be nil on success.
  */
-- (void)updateName:(NSString *)name completionHandler:(void (^)(NSError * __nullable error))completion __WATCHOS_PROHIBITED __TVOS_PROHIBITED;
+- (void)updateName:(NSString *)name completionHandler:(void (^)(NSError * __nullable error))completion API_PROHIBITED(watchos, tvos);
 
 @end
 
@@ -104,7 +104,7 @@
  *                   The NSError provides more information on the status of the request, error
  *                   will be nil on success.
  */
-- (void)addAccessory:(HMAccessory *)accessory completionHandler:(void (^)(NSError * __nullable error))completion __WATCHOS_PROHIBITED __TVOS_PROHIBITED;
+- (void)addAccessory:(HMAccessory *)accessory completionHandler:(void (^)(NSError * __nullable error))completion API_PROHIBITED(watchos, tvos);
 
 /*!
  * @brief Removes an accessory from the home.
@@ -115,7 +115,7 @@
  *                   The NSError provides more information on the status of the request, error
  *                   will be nil on success.
  */
-- (void)removeAccessory:(HMAccessory *)accessory completionHandler:(void (^)(NSError * __nullable error))completion __WATCHOS_PROHIBITED __TVOS_PROHIBITED;
+- (void)removeAccessory:(HMAccessory *)accessory completionHandler:(void (^)(NSError * __nullable error))completion API_PROHIBITED(watchos, tvos);
 
 /*!
  * @brief Assigns a new room for the accessory.
@@ -131,7 +131,7 @@
  *                   The NSError provides more information on the status of the request, error
  *                   will be nil on success.
  */
-- (void)assignAccessory:(HMAccessory *)accessory toRoom:(HMRoom *)room completionHandler:(void (^)(NSError * __nullable error))completion __WATCHOS_PROHIBITED __TVOS_PROHIBITED;
+- (void)assignAccessory:(HMAccessory *)accessory toRoom:(HMRoom *)room completionHandler:(void (^)(NSError * __nullable error))completion API_PROHIBITED(watchos, tvos);
 
 /*!
  * @brief Queries all services that match the specified types.
@@ -156,7 +156,7 @@
  *                   The NSError provides more information on the status of the request, error
  *                   will be nil on success.
  */
-- (void)unblockAccessory:(HMAccessory *)accessory completionHandler:(void (^)(NSError * __nullable error))completion __WATCHOS_PROHIBITED __TVOS_PROHIBITED;
+- (void)unblockAccessory:(HMAccessory *)accessory completionHandler:(void (^)(NSError * __nullable error))completion API_PROHIBITED(watchos, tvos);
 
 /*!
  * @brief Find nearby accessories and add them to the home. During this process, each of the accessories added
@@ -166,7 +166,7 @@
  *                   The NSError provides more information on the status of the request, error
  *                   will be nil on success.
  */
-- (void)addAndSetupAccessoriesWithCompletionHandler:(void (^)(NSError * __nullable error))completion __IOS_AVAILABLE(10_0) __WATCHOS_PROHIBITED __TVOS_PROHIBITED;
+- (void)addAndSetupAccessoriesWithCompletionHandler:(void (^)(NSError * __nullable error))completion API_AVAILABLE(ios(10.0)) API_PROHIBITED(watchos, tvos);
 
 /*!
  * @brief Add accessory with the given setup payload to the home.
@@ -176,7 +176,7 @@
  *                   The NSError provides more information on the status of the request, error
  *                   will be nil on success.
  */
-- (void)addAndSetupAccessoriesWithPayload:(HMAccessorySetupPayload *)payload completionHandler:(void (^)(NSArray<HMAccessory *>* __nullable accessories, NSError * __nullable error))completion API_AVAILABLE(ios(11.3)) __WATCHOS_PROHIBITED __TVOS_PROHIBITED;
+- (void)addAndSetupAccessoriesWithPayload:(HMAccessorySetupPayload *)payload completionHandler:(void (^)(NSArray<HMAccessory *>* __nullable accessories, NSError * __nullable error))completion API_AVAILABLE(ios(11.3)) API_PROHIBITED(watchos, tvos);
 
 @end
 
@@ -186,12 +186,12 @@
 /*!
  * @brief HMUser object representing the current user of the home.
  */
-@property(readonly, strong, nonatomic) HMUser *currentUser NS_AVAILABLE_IOS(9_0);
+@property(readonly, strong, nonatomic) HMUser *currentUser API_AVAILABLE(ios(9.0));
 
 /*!
  * @brief Array of HMUser objects that represent all users associated with the home.
  */
-@property(readonly, copy, nonatomic) NSArray<HMUser *> *users NS_DEPRECATED_IOS(8_0, 9_0) __WATCHOS_PROHIBITED __TVOS_PROHIBITED;
+@property(readonly, copy, nonatomic) NSArray<HMUser *> *users API_PROHIBITED(watchos, tvos) API_DEPRECATED("No longer supported.", ios(8.0, 9.0));
 
 /*!
  * @brief Presents a view controller to manage users of the home.
@@ -204,7 +204,7 @@
  *                   will be nil on success. If the user does not have administrator privileges the error code will be set to
  *                   HMErrorCodeInsufficientPrivileges.
  */
-- (void)manageUsersWithCompletionHandler:(void (^)(NSError * __nullable error))completion NS_AVAILABLE_IOS(9_0) __WATCHOS_PROHIBITED __TVOS_PROHIBITED;
+- (void)manageUsersWithCompletionHandler:(void (^)(NSError * __nullable error))completion API_AVAILABLE(ios(9.0)) API_PROHIBITED(watchos, tvos);
 
 /*!
  * @brief Adds a user to the home.
@@ -215,7 +215,7 @@
  *                   will be nil on success. The userInfo dictionary will contain the HMUserFailedAccessoriesKey which provides
  *                   more details on the accessories that failed to add the user.
  */
-- (void)addUserWithCompletionHandler:(void (^)(HMUser * __nullable user, NSError * __nullable error))completion NS_DEPRECATED_IOS(8_0, 9_0) __WATCHOS_PROHIBITED __TVOS_PROHIBITED;
+- (void)addUserWithCompletionHandler:(void (^)(HMUser * __nullable user, NSError * __nullable error))completion API_PROHIBITED(watchos, tvos) API_DEPRECATED("No longer supported.", ios(8.0, 9.0));
 
 /*!
  * @brief Removes a user from the home.
@@ -227,12 +227,12 @@
  *                   will be nil on success. The userInfo dictionary will contain the HMUserFailedAccessoriesKey which provides
  *                   more details on the accessories that failed to remove the user.
  */
-- (void)removeUser:(HMUser *)user completionHandler:(void (^)(NSError * __nullable error))completion NS_DEPRECATED_IOS(8_0, 9_0) __WATCHOS_PROHIBITED __TVOS_PROHIBITED;
+- (void)removeUser:(HMUser *)user completionHandler:(void (^)(NSError * __nullable error))completion API_PROHIBITED(watchos, tvos) API_DEPRECATED("No longer supported.", ios(8.0, 9.0));
 
 /*!
  * @brief Retrieve the access level of the user associated with the home.
  */
-- (HMHomeAccessControl *)homeAccessControlForUser:(HMUser *)user NS_AVAILABLE_IOS(9_0);
+- (HMHomeAccessControl *)homeAccessControlForUser:(HMUser *)user API_AVAILABLE(ios(9.0));
 
 @end
 
@@ -254,7 +254,7 @@
  *                   The NSError provides more information on the status of the request, error
  *                   will be nil on success.
  */
-- (void)addRoomWithName:(NSString *)roomName completionHandler:(void (^)(HMRoom * __nullable room, NSError * __nullable error))completion __WATCHOS_PROHIBITED __TVOS_PROHIBITED;
+- (void)addRoomWithName:(NSString *)roomName completionHandler:(void (^)(HMRoom * __nullable room, NSError * __nullable error))completion API_PROHIBITED(watchos, tvos);
 
 /*!
  * @brief Removes a room from the home. 
@@ -269,7 +269,7 @@
  *                   The NSError provides more information on the status of the request, error
  *                   will be nil on success.
  */
-- (void)removeRoom:(HMRoom *)room completionHandler:(void (^)(NSError * __nullable error))completion __WATCHOS_PROHIBITED __TVOS_PROHIBITED;
+- (void)removeRoom:(HMRoom *)room completionHandler:(void (^)(NSError * __nullable error))completion API_PROHIBITED(watchos, tvos);
 
 /*!
  * @brief This method returns a room that represents the entire home. This can be used to assign a room
@@ -299,7 +299,7 @@
  *                   The NSError provides more information on the status of the request, error
  *                   will be nil on success.
  */
-- (void)addZoneWithName:(NSString *)zoneName completionHandler:(void (^)(HMZone * __nullable zone, NSError * __nullable error))completion __WATCHOS_PROHIBITED __TVOS_PROHIBITED;
+- (void)addZoneWithName:(NSString *)zoneName completionHandler:(void (^)(HMZone * __nullable zone, NSError * __nullable error))completion API_PROHIBITED(watchos, tvos);
 
 /*!
  * @brief Removes a zone from the home.
@@ -310,7 +310,7 @@
  *                   The NSError provides more information on the status of the request, error
  *                   will be nil on success.
  */
-- (void)removeZone:(HMZone *)zone completionHandler:(void (^)(NSError * __nullable error))completion __WATCHOS_PROHIBITED __TVOS_PROHIBITED;
+- (void)removeZone:(HMZone *)zone completionHandler:(void (^)(NSError * __nullable error))completion API_PROHIBITED(watchos, tvos);
 
 @end
 
@@ -332,7 +332,7 @@
  *                   The NSError provides more information on the status of the request, error
  *                   will be nil on success.
  */
-- (void)addServiceGroupWithName:(NSString *)serviceGroupName completionHandler:(void (^)(HMServiceGroup * __nullable group, NSError * __nullable error))completion __WATCHOS_PROHIBITED __TVOS_PROHIBITED;
+- (void)addServiceGroupWithName:(NSString *)serviceGroupName completionHandler:(void (^)(HMServiceGroup * __nullable group, NSError * __nullable error))completion API_PROHIBITED(watchos, tvos);
 
 /*!
  * @brief Removes a service group from the home.
@@ -343,7 +343,7 @@
  *                   The NSError provides more information on the status of the request, error
  *                   will be nil on success.
  */
-- (void)removeServiceGroup:(HMServiceGroup *)group completionHandler:(void (^)(NSError * __nullable error))completion __WATCHOS_PROHIBITED __TVOS_PROHIBITED;
+- (void)removeServiceGroup:(HMServiceGroup *)group completionHandler:(void (^)(NSError * __nullable error))completion API_PROHIBITED(watchos, tvos);
 
 @end
 
@@ -365,7 +365,7 @@
  *                   The NSError provides more information on the status of the request, error
  *                   will be nil on success.
  */
-- (void)addActionSetWithName:(NSString *)actionSetName completionHandler:(void (^)(HMActionSet * __nullable actionSet, NSError * __nullable error))completion __WATCHOS_PROHIBITED __TVOS_PROHIBITED;
+- (void)addActionSetWithName:(NSString *)actionSetName completionHandler:(void (^)(HMActionSet * __nullable actionSet, NSError * __nullable error))completion API_PROHIBITED(watchos, tvos);
 
 /*!
  * @brief Removes an existing action set from the home.
@@ -376,7 +376,7 @@
  *                   The NSError provides more information on the status of the request, error
  *                   will be nil on success.
  */
-- (void)removeActionSet:(HMActionSet *)actionSet completionHandler:(void (^)(NSError * __nullable error))completion __WATCHOS_PROHIBITED __TVOS_PROHIBITED;
+- (void)removeActionSet:(HMActionSet *)actionSet completionHandler:(void (^)(NSError * __nullable error))completion API_PROHIBITED(watchos, tvos);
 
 /*!
  * @brief Executes all the actions within an action set.
@@ -398,7 +398,7 @@
  * @return Reference to the built-in action set corresponding to type argument,
  *         nil if no matching action set is found.
  */
-- (nullable HMActionSet *)builtinActionSetOfType:(NSString *)actionSetType NS_AVAILABLE_IOS(9_0);
+- (nullable HMActionSet *)builtinActionSetOfType:(NSString *)actionSetType API_AVAILABLE(ios(9.0));
 
 @end
 
@@ -424,7 +424,7 @@
  *                   The NSError provides more information on the status of the request, error
  *                   will be nil on success.
  */
-- (void)addTrigger:(HMTrigger *)trigger completionHandler:(void (^)(NSError * __nullable error))completion __WATCHOS_PROHIBITED __TVOS_PROHIBITED;
+- (void)addTrigger:(HMTrigger *)trigger completionHandler:(void (^)(NSError * __nullable error))completion API_PROHIBITED(watchos, tvos);
 
 /*!
  * @brief Removes a trigger from the home. If the trigger is active, they are automatically deactivated.
@@ -435,7 +435,7 @@
  *                   The NSError provides more information on the status of the request, error
  *                   will be nil on success.
  */
-- (void)removeTrigger:(HMTrigger *)trigger completionHandler:(void (^)(NSError * __nullable error))completion __WATCHOS_PROHIBITED __TVOS_PROHIBITED;
+- (void)removeTrigger:(HMTrigger *)trigger completionHandler:(void (^)(NSError * __nullable error))completion API_PROHIBITED(watchos, tvos);
 
 @end
 
@@ -444,7 +444,7 @@
  * @brief This delegate receives update on the various accessories, action sets, groups and triggers 
  *        managed in the home.
  */
-NS_AVAILABLE_IOS(8_0) __WATCHOS_AVAILABLE(2_0) __TVOS_AVAILABLE(10_0)
+API_AVAILABLE(ios(8.0), tvos(10.0), watchos(2.0)) HM_MACOS_AVAILABILITY
 @protocol HMHomeDelegate <NSObject>
 
 @optional
@@ -753,6 +753,6 @@
  *             corresponding to the dictionary key is an NSError that provides more details on the
  *             underlying error for that accessory.
  */
-HM_EXTERN NSString * const HMUserFailedAccessoriesKey NS_AVAILABLE_IOS(8_0) __WATCHOS_AVAILABLE(2_0) __TVOS_AVAILABLE(10_0);
+HM_EXTERN NSString * const HMUserFailedAccessoriesKey API_AVAILABLE(ios(8.0), tvos(10.0), watchos(2.0)) HM_MACOS_AVAILABILITY;
 
 NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMHomeAccessControl.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMHomeAccessControl.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMHomeAccessControl.h	2018-04-30 19:56:24.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMHomeAccessControl.h	2018-05-30 21:11:00.000000000 -0700
@@ -5,6 +5,7 @@
 // Copyright (c) 2015 Apple Inc. All rights reserved.
 //
 
+#import <HomeKit/HMDefines.h>
 #import <HomeKit/HMAccessControl.h>
 
 NS_ASSUME_NONNULL_BEGIN
@@ -12,7 +13,7 @@
 /*!
  * @brief Represents the access control of a user associated with a home.
  */
-API_AVAILABLE(ios(9.0), watchos(2.0), tvos(10.0))
+API_AVAILABLE(ios(9.0), watchos(2.0), tvos(10.0)) HM_MACOS_AVAILABILITY
 @interface HMHomeAccessControl : HMAccessControl
 
 /*!
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMHomeManager.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMHomeManager.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMHomeManager.h	2018-04-30 19:17:28.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMHomeManager.h	2018-05-30 21:11:00.000000000 -0700
@@ -17,7 +17,7 @@
  *
  * @discussion This class is responsible for managing a collection of homes. 
  */
-NS_CLASS_AVAILABLE_IOS(8_0) __WATCHOS_AVAILABLE(2_0) __TVOS_AVAILABLE(10_0)
+API_AVAILABLE(ios(8.0), tvos(10.0), watchos(2.0)) HM_MACOS_AVAILABILITY
 @interface HMHomeManager : NSObject
 
 /*!
@@ -48,7 +48,7 @@
  *                   The NSError provides more information on the status of the request, error
  *                   will be nil on success.
  */
-- (void)updatePrimaryHome:(HMHome *)home completionHandler:(void (^)(NSError * __nullable error))completion __WATCHOS_PROHIBITED __TVOS_PROHIBITED;
+- (void)updatePrimaryHome:(HMHome *)home completionHandler:(void (^)(NSError * __nullable error))completion API_PROHIBITED(watchos, tvos);
 
 /*!
  * @brief Adds a new home to the collection.
@@ -60,7 +60,7 @@
  *                   will be nil on success.
  *
  */
-- (void)addHomeWithName:(NSString *)homeName completionHandler:(void (^)(HMHome * __nullable home, NSError * __nullable error))completion __WATCHOS_PROHIBITED __TVOS_PROHIBITED;
+- (void)addHomeWithName:(NSString *)homeName completionHandler:(void (^)(HMHome * __nullable home, NSError * __nullable error))completion API_PROHIBITED(watchos, tvos);
 
 /*!
  * @brief Removes an existing home from the collection.
@@ -71,14 +71,14 @@
  *                   The NSError provides more information on the status of the request, error
  *                   will be nil on success.
  */
-- (void)removeHome:(HMHome *)home completionHandler:(void (^)(NSError * __nullable error))completion __WATCHOS_PROHIBITED __TVOS_PROHIBITED;
+- (void)removeHome:(HMHome *)home completionHandler:(void (^)(NSError * __nullable error))completion API_PROHIBITED(watchos, tvos);
 
 @end
 
 /*!
  * @brief This delegate receives updates on homes being managed via the home manager.
  */
-NS_AVAILABLE_IOS(8_0) __WATCHOS_AVAILABLE(2_0) __TVOS_AVAILABLE(10_0)
+API_AVAILABLE(ios(8.0), tvos(10.0), watchos(2.0)) HM_MACOS_AVAILABILITY
 @protocol HMHomeManagerDelegate <NSObject>
 
 @optional
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMLocationEvent.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMLocationEvent.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMLocationEvent.h	2018-04-30 19:56:24.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMLocationEvent.h	2018-05-30 21:11:00.000000000 -0700
@@ -6,6 +6,7 @@
 //
 
 #import <Foundation/Foundation.h>
+#import <HomeKit/HMDefines.h>
 #import <HomeKit/HMEvent.h>
 
 NS_ASSUME_NONNULL_BEGIN
@@ -16,7 +17,7 @@
  * @brief This class represents an event that is evaluated based on entry to and/or
  *        exit from a Region
  */
-NS_CLASS_AVAILABLE_IOS(9_0) __WATCHOS_AVAILABLE(2_0) __TVOS_AVAILABLE(10_0)
+API_AVAILABLE(ios(9.0), tvos(10.0), watchos(2.0)) HM_MACOS_AVAILABILITY
 @interface HMLocationEvent : HMEvent <NSCopying, NSMutableCopying>
 
 - (instancetype)init NS_UNAVAILABLE;
@@ -28,7 +29,7 @@
  *
  * @return Instance object representing the location event.
  */
-- (instancetype)initWithRegion:(CLRegion *)region __WATCHOS_PROHIBITED __TVOS_PROHIBITED;
+- (instancetype)initWithRegion:(CLRegion *)region API_PROHIBITED(watchos, tvos);
 
 /*!
  * @brief Region on which events are triggered based on the properties notifyOnEntry and notifyOnExit.
@@ -45,7 +46,7 @@
  *                   The NSError provides more information on the status of the request, error
  *                   will be nil on success.
  */
-- (void)updateRegion:(CLRegion *)region completionHandler:(void (^)(NSError * __nullable error))completion NS_DEPRECATED_IOS(9_0, 11_0) __WATCHOS_PROHIBITED __TVOS_PROHIBITED;
+- (void)updateRegion:(CLRegion *)region completionHandler:(void (^)(NSError * __nullable error))completion API_PROHIBITED(watchos, tvos) API_DEPRECATED("No longer supported.", ios(9.0, 11.0));
 
 @end
 
@@ -54,7 +55,7 @@
  * @brief This class represents an event that is evaluated based on entry to and/or
  *        exit from a Region
  */
-API_AVAILABLE(ios(11.0), watchos(4.0), tvos(11.0))
+API_AVAILABLE(ios(11.0), watchos(4.0), tvos(11.0)) HM_MACOS_AVAILABILITY
 @interface HMMutableLocationEvent : HMLocationEvent
 
 - (instancetype)init NS_UNAVAILABLE;
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMNumberRange.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMNumberRange.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMNumberRange.h	2018-04-30 19:56:24.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMNumberRange.h	2018-05-30 21:11:00.000000000 -0700
@@ -4,6 +4,7 @@
 // Copyright (c) 2017 Apple Inc. All rights reserved.
 
 #import <Foundation/Foundation.h>
+#import <HomeKit/HMDefines.h>
 
 NS_ASSUME_NONNULL_BEGIN
 
@@ -11,7 +12,7 @@
  * @brief This class describes a range of numbers: [min, max]
  *
  */
-API_AVAILABLE(ios(11.0), watchos(4.0), tvos(11.0))
+API_AVAILABLE(ios(11.0), watchos(4.0), tvos(11.0)) HM_MACOS_AVAILABILITY
 @interface HMNumberRange : NSObject
 
 - (instancetype)init NS_UNAVAILABLE;
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMPresenceEvent.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMPresenceEvent.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMPresenceEvent.h	2018-04-30 19:56:24.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMPresenceEvent.h	2018-05-30 21:11:00.000000000 -0700
@@ -4,6 +4,7 @@
 //  Copyright (c) 2017 Apple Inc. All rights reserved.
 
 #import <Foundation/Foundation.h>
+#import <HomeKit/HMDefines.h>
 #import <HomeKit/HMEvent.h>
 #import <HomeKit/HMPresenceEventDefines.h>
 
@@ -12,7 +13,7 @@
 /*!
  * @brief This class is used to represent the presence of users in a home.
  */
-API_AVAILABLE(ios(11.0), watchos(4.0), tvos(11.0))
+API_AVAILABLE(ios(11.0), watchos(4.0), tvos(11.0)) HM_MACOS_AVAILABILITY
 @interface HMPresenceEvent : HMEvent <NSCopying, NSMutableCopying>
 
 - (instancetype)init NS_UNAVAILABLE;
@@ -44,7 +45,7 @@
 /*!
  * @brief This class is used to represent the presence of users in a home.
  */
-API_AVAILABLE(ios(11.0), watchos(4.0), tvos(11.0))
+API_AVAILABLE(ios(11.0), watchos(4.0), tvos(11.0)) HM_MACOS_AVAILABILITY
 @interface HMMutablePresenceEvent : HMPresenceEvent
 
 - (instancetype)init NS_UNAVAILABLE;
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMPresenceEventDefines.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMPresenceEventDefines.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMPresenceEventDefines.h	2018-04-30 19:56:24.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMPresenceEventDefines.h	2018-05-30 21:11:00.000000000 -0700
@@ -6,11 +6,12 @@
 //
 
 #import <Foundation/Foundation.h>
+#import <HomeKit/HMDefines.h>
 
 /*!
  * @abstract This enumeration describes the different types of presence events.
  */
-API_AVAILABLE(ios(11.0), watchos(4.0), tvos(11.0))
+API_AVAILABLE(ios(11.0), watchos(4.0), tvos(11.0)) HM_MACOS_AVAILABILITY
 typedef NS_ENUM(NSUInteger, HMPresenceEventType)
 {
     /*!
@@ -49,7 +50,7 @@
 /*!
  * @abstract This enumeration describes the different types of user sets in presence events.
  */
-API_AVAILABLE(ios(11.0), watchos(4.0), tvos(11.0))
+API_AVAILABLE(ios(11.0), watchos(4.0), tvos(11.0)) HM_MACOS_AVAILABILITY
 typedef NS_ENUM(NSUInteger, HMPresenceEventUserType)
 {
     /*!
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMRoom.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMRoom.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMRoom.h	2018-04-30 19:56:24.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMRoom.h	2018-05-30 21:11:00.000000000 -0700
@@ -4,6 +4,7 @@
 // Copyright (c) 2013-2015 Apple Inc. All rights reserved.
 
 #import <Foundation/Foundation.h>
+#import <HomeKit/HMDefines.h>
 
 NS_ASSUME_NONNULL_BEGIN
 
@@ -12,7 +13,7 @@
 /*!
  * @brief This class describes a room in the home.
  */
-NS_CLASS_AVAILABLE_IOS(8_0) __WATCHOS_AVAILABLE(2_0) __TVOS_AVAILABLE(10_0)
+API_AVAILABLE(ios(8.0), tvos(10.0), watchos(2.0)) HM_MACOS_AVAILABILITY
 @interface HMRoom : NSObject
 
 - (instancetype)init NS_UNAVAILABLE;
@@ -31,7 +32,7 @@
 /*!
  * @brief A unique identifier for the room.
  */
-@property(readonly, copy, nonatomic) NSUUID *uniqueIdentifier NS_AVAILABLE_IOS(9_0);
+@property(readonly, copy, nonatomic) NSUUID *uniqueIdentifier API_AVAILABLE(ios(9.0));
 
 /*!
  * @brief This method is used to change the name of the room.
@@ -42,7 +43,7 @@
  *                   The NSError provides more information on the status of the request, error
  *                   will be nil on success.
  */
-- (void)updateName:(NSString *)name completionHandler:(void (^)(NSError * __nullable error))completion __WATCHOS_PROHIBITED __TVOS_PROHIBITED;
+- (void)updateName:(NSString *)name completionHandler:(void (^)(NSError * __nullable error))completion API_PROHIBITED(watchos, tvos);
 
 @end
 
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMService.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMService.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMService.h	2018-04-30 19:17:28.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMService.h	2018-05-30 21:11:27.000000000 -0700
@@ -19,7 +19,7 @@
  *             A service is composed of one or more characteristics that can be 
  *             modified.
  */
-NS_CLASS_AVAILABLE_IOS(8_0) __WATCHOS_AVAILABLE(2_0) __TVOS_AVAILABLE(10_0)
+API_AVAILABLE(ios(8.0), tvos(10.0), watchos(2.0)) HM_MACOS_AVAILABILITY
 @interface HMService : NSObject
 
 /*!
@@ -35,7 +35,7 @@
 /*!
  * @brief The localized description of the service.
  */
-@property(readonly, copy, nonatomic) NSString *localizedDescription NS_AVAILABLE_IOS(9_0);
+@property(readonly, copy, nonatomic) NSString *localizedDescription API_AVAILABLE(ios(9.0));
 
 /*!
  * @brief Name for the service.
@@ -62,7 +62,7 @@
 /*!
  * @brief A unique identifier for the service.
  */
-@property(readonly, copy, nonatomic) NSUUID *uniqueIdentifier NS_AVAILABLE_IOS(9_0);
+@property(readonly, copy, nonatomic) NSUUID *uniqueIdentifier API_AVAILABLE(ios(9.0));
 
 /*!
  * @brief Indicates if this service supports user interaction or not.
@@ -70,14 +70,14 @@
  * @discussion Applications should use this property to filter out services that the users
  *             should not directly interact with, e.g. HMServiceTypeAccessoryInformation.
  */
-@property(readonly, getter=isUserInteractive, nonatomic) BOOL userInteractive NS_AVAILABLE_IOS(9_0);
+@property(readonly, getter=isUserInteractive, nonatomic) BOOL userInteractive API_AVAILABLE(ios(9.0));
 
 /*!
  * @brief Indicates if this services is the primary service.
  *
  * @discussion Applications should use this property to show the primary service on the accessory.
  */
-@property(readonly, getter=isPrimaryService, nonatomic) BOOL primaryService NS_AVAILABLE_IOS(10_0) __WATCHOS_AVAILABLE(3_0) __TVOS_AVAILABLE(10_0);
+@property(readonly, getter=isPrimaryService, nonatomic) BOOL primaryService API_AVAILABLE(ios(10.0), tvos(10.0), watchos(3.0));
 
 /*!
  * @brief Array of HMService objects that represents all the services that the service links to.
@@ -85,7 +85,7 @@
  * @discussion Applications should use this property to show logical grouping of services on the accessory.
  *             linkedServices will be nil when the service does not link to any other services.
  */
-@property(readonly, copy, nonatomic) NSArray<HMService *> * __nullable linkedServices NS_AVAILABLE_IOS(10_0) __WATCHOS_AVAILABLE(3_0) __TVOS_AVAILABLE(10_0);
+@property(readonly, copy, nonatomic) NSArray<HMService *> * __nullable linkedServices API_AVAILABLE(ios(10.0), tvos(10.0), watchos(3.0));
 
 /*!
  * @brief This method is used to change the name of the service.
@@ -98,7 +98,7 @@
  *                   The NSError provides more information on the status of the request, error
  *                   will be nil on success.
  */
-- (void)updateName:(NSString *)name completionHandler:(void (^)(NSError * __nullable error))completion __WATCHOS_PROHIBITED __TVOS_PROHIBITED;
+- (void)updateName:(NSString *)name completionHandler:(void (^)(NSError * __nullable error))completion API_PROHIBITED(watchos, tvos);
 
 /*!
  * @brief This method is used to set up the service type of the device connected to a contact sensor, switch or an outlet.
@@ -119,7 +119,7 @@
  *                   The NSError provides more information on the status of the request, error
  *                   will be nil on success.
  */
-- (void)updateAssociatedServiceType:(nullable NSString *)serviceType completionHandler:(void (^)(NSError * __nullable error))completion __WATCHOS_PROHIBITED __TVOS_PROHIBITED;
+- (void)updateAssociatedServiceType:(nullable NSString *)serviceType completionHandler:(void (^)(NSError * __nullable error))completion API_PROHIBITED(watchos, tvos);
 
 @end
 
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMServiceGroup.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMServiceGroup.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMServiceGroup.h	2018-04-30 19:56:24.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMServiceGroup.h	2018-05-30 21:11:00.000000000 -0700
@@ -4,6 +4,7 @@
 // Copyright (c) 2013-2015 Apple Inc. All rights reserved.
 
 #import <Foundation/Foundation.h>
+#import <HomeKit/HMDefines.h>
 
 NS_ASSUME_NONNULL_BEGIN
 
@@ -16,7 +17,7 @@
  *             This allows for association of a set of accessory services into a group.
  *             Eg. A collection of lights can be grouped as the "Desk Lamps" service group.
  */
-NS_CLASS_AVAILABLE_IOS(8_0) __WATCHOS_AVAILABLE(2_0) __TVOS_AVAILABLE(10_0)
+API_AVAILABLE(ios(8.0), tvos(10.0), watchos(2.0)) HM_MACOS_AVAILABILITY
 @interface HMServiceGroup : NSObject
 
 - (instancetype)init NS_UNAVAILABLE;
@@ -34,7 +35,7 @@
 /*!
  * @brief A unique identifier for the service group.
  */
-@property(readonly, copy, nonatomic) NSUUID *uniqueIdentifier NS_AVAILABLE_IOS(9_0);
+@property(readonly, copy, nonatomic) NSUUID *uniqueIdentifier API_AVAILABLE(ios(9.0));
 
 /*!
  * @brief This method is used to change the name of the service group.
@@ -45,7 +46,7 @@
  *                   The NSError provides more information on the status of the request, error
  *                   will be nil on success.
  */
-- (void)updateName:(NSString *)name completionHandler:(void (^)(NSError * __nullable error))completion __WATCHOS_PROHIBITED __TVOS_PROHIBITED;
+- (void)updateName:(NSString *)name completionHandler:(void (^)(NSError * __nullable error))completion API_PROHIBITED(watchos, tvos);
 
 /*!
  * @brief Adds an service to this service group. The service and the group must be part of the same
@@ -58,7 +59,7 @@
  *                   The NSError provides more information on the status of the request, error
  *                   will be nil on success.
  */
-- (void)addService:(HMService *)service completionHandler:(void (^)(NSError * __nullable error))completion __WATCHOS_PROHIBITED __TVOS_PROHIBITED;
+- (void)addService:(HMService *)service completionHandler:(void (^)(NSError * __nullable error))completion API_PROHIBITED(watchos, tvos);
 
 /*!
  * @brief Removes an service from this service group.
@@ -69,7 +70,7 @@
  *                   The NSError provides more information on the status of the request, error
  *                   will be nil on success.
  */
-- (void)removeService:(HMService *)service completionHandler:(void (^)(NSError * __nullable error))completion __WATCHOS_PROHIBITED __TVOS_PROHIBITED;
+- (void)removeService:(HMService *)service completionHandler:(void (^)(NSError * __nullable error))completion API_PROHIBITED(watchos, tvos);
 
 @end
 
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMServiceTypes.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMServiceTypes.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMServiceTypes.h	2018-04-30 19:17:28.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMServiceTypes.h	2018-05-31 01:40:31.000000000 -0700
@@ -18,211 +18,211 @@
 /*!
  * @brief Service type for lightbulb.
  */
-HM_EXTERN NSString * const HMServiceTypeLightbulb NS_AVAILABLE_IOS(8_0) __WATCHOS_AVAILABLE(2_0) __TVOS_AVAILABLE(10_0);
+HM_EXTERN NSString * const HMServiceTypeLightbulb API_AVAILABLE(ios(8.0), tvos(10.0), watchos(2.0)) HM_MACOS_AVAILABILITY;
 
 /*!
  * @brief Service type for switch.
  */
-HM_EXTERN NSString * const HMServiceTypeSwitch NS_AVAILABLE_IOS(8_0) __WATCHOS_AVAILABLE(2_0) __TVOS_AVAILABLE(10_0);
+HM_EXTERN NSString * const HMServiceTypeSwitch API_AVAILABLE(ios(8.0), tvos(10.0), watchos(2.0)) HM_MACOS_AVAILABILITY;
 
 /*!
  * @brief Service type for thermostat.
  */
-HM_EXTERN NSString * const HMServiceTypeThermostat NS_AVAILABLE_IOS(8_0) __WATCHOS_AVAILABLE(2_0) __TVOS_AVAILABLE(10_0);
+HM_EXTERN NSString * const HMServiceTypeThermostat API_AVAILABLE(ios(8.0), tvos(10.0), watchos(2.0)) HM_MACOS_AVAILABILITY;
 
 /*!
  * @brief Service type for garage door opener.
  */
-HM_EXTERN NSString * const HMServiceTypeGarageDoorOpener NS_AVAILABLE_IOS(8_0) __WATCHOS_AVAILABLE(2_0) __TVOS_AVAILABLE(10_0);
+HM_EXTERN NSString * const HMServiceTypeGarageDoorOpener API_AVAILABLE(ios(8.0), tvos(10.0), watchos(2.0)) HM_MACOS_AVAILABILITY;
 
 /*!
  * @brief Service type for accessory information.
  */
-HM_EXTERN NSString * const HMServiceTypeAccessoryInformation NS_AVAILABLE_IOS(8_0) __WATCHOS_AVAILABLE(2_0) __TVOS_AVAILABLE(10_0);
+HM_EXTERN NSString * const HMServiceTypeAccessoryInformation API_AVAILABLE(ios(8.0), tvos(10.0), watchos(2.0)) HM_MACOS_AVAILABILITY;
 
 /*!
  * @brief Service type for fan.
  */
-HM_EXTERN NSString * const HMServiceTypeFan NS_AVAILABLE_IOS(8_0) __WATCHOS_AVAILABLE(2_0) __TVOS_AVAILABLE(10_0);
+HM_EXTERN NSString * const HMServiceTypeFan API_AVAILABLE(ios(8.0), tvos(10.0), watchos(2.0)) HM_MACOS_AVAILABILITY;
 
 /*!
  * @brief Service type for outlet.
  */
-HM_EXTERN NSString * const HMServiceTypeOutlet NS_AVAILABLE_IOS(8_0) __WATCHOS_AVAILABLE(2_0) __TVOS_AVAILABLE(10_0);
+HM_EXTERN NSString * const HMServiceTypeOutlet API_AVAILABLE(ios(8.0), tvos(10.0), watchos(2.0)) HM_MACOS_AVAILABILITY;
 
 /*!
  * @brief Service type for lock mechanism.
  */
-HM_EXTERN NSString * const HMServiceTypeLockMechanism NS_AVAILABLE_IOS(8_0) __WATCHOS_AVAILABLE(2_0) __TVOS_AVAILABLE(10_0);
+HM_EXTERN NSString * const HMServiceTypeLockMechanism API_AVAILABLE(ios(8.0), tvos(10.0), watchos(2.0)) HM_MACOS_AVAILABILITY;
 
 /*!
  * @brief Service type for lock management.
  */
-HM_EXTERN NSString * const HMServiceTypeLockManagement NS_AVAILABLE_IOS(8_0) __WATCHOS_AVAILABLE(2_0) __TVOS_AVAILABLE(10_0);
+HM_EXTERN NSString * const HMServiceTypeLockManagement API_AVAILABLE(ios(8.0), tvos(10.0), watchos(2.0)) HM_MACOS_AVAILABILITY;
 
 /*!
  * @brief Service type for air quality sensor.
  */
-HM_EXTERN NSString * const HMServiceTypeAirQualitySensor NS_AVAILABLE_IOS(9_0) __WATCHOS_AVAILABLE(2_0) __TVOS_AVAILABLE(10_0);
+HM_EXTERN NSString * const HMServiceTypeAirQualitySensor API_AVAILABLE(ios(9.0), tvos(10.0), watchos(2.0)) HM_MACOS_AVAILABILITY;
 
 /*!
  * @brief Service type for battery.
  */
-HM_EXTERN NSString * const HMServiceTypeBattery NS_AVAILABLE_IOS(9_0) __WATCHOS_AVAILABLE(2_0) __TVOS_AVAILABLE(10_0);
+HM_EXTERN NSString * const HMServiceTypeBattery API_AVAILABLE(ios(9.0), tvos(10.0), watchos(2.0)) HM_MACOS_AVAILABILITY;
 
 /*!
  * @brief Service type for carbon dioxide sensor.
  */
-HM_EXTERN NSString * const HMServiceTypeCarbonDioxideSensor NS_AVAILABLE_IOS(9_0) __WATCHOS_AVAILABLE(2_0) __TVOS_AVAILABLE(10_0);
+HM_EXTERN NSString * const HMServiceTypeCarbonDioxideSensor API_AVAILABLE(ios(9.0), tvos(10.0), watchos(2.0)) HM_MACOS_AVAILABILITY;
 
 /*!
  * @brief Service type for carbon monoxide sensor.
  */
-HM_EXTERN NSString * const HMServiceTypeCarbonMonoxideSensor NS_AVAILABLE_IOS(9_0) __WATCHOS_AVAILABLE(2_0) __TVOS_AVAILABLE(10_0);
+HM_EXTERN NSString * const HMServiceTypeCarbonMonoxideSensor API_AVAILABLE(ios(9.0), tvos(10.0), watchos(2.0)) HM_MACOS_AVAILABILITY;
 
 /*!
  * @brief Service type for contact sensor.
  */
-HM_EXTERN NSString * const HMServiceTypeContactSensor NS_AVAILABLE_IOS(9_0) __WATCHOS_AVAILABLE(2_0) __TVOS_AVAILABLE(10_0);
+HM_EXTERN NSString * const HMServiceTypeContactSensor API_AVAILABLE(ios(9.0), tvos(10.0), watchos(2.0)) HM_MACOS_AVAILABILITY;
 
 /*!
  * @brief Service type for door.
  */
-HM_EXTERN NSString * const HMServiceTypeDoor NS_AVAILABLE_IOS(9_0) __WATCHOS_AVAILABLE(2_0) __TVOS_AVAILABLE(10_0);
+HM_EXTERN NSString * const HMServiceTypeDoor API_AVAILABLE(ios(9.0), tvos(10.0), watchos(2.0)) HM_MACOS_AVAILABILITY;
 
 /*!
  * @brief Service type for doorbell.
  */
-HM_EXTERN NSString * const HMServiceTypeDoorbell NS_AVAILABLE_IOS(10_0) __WATCHOS_AVAILABLE(3_0) __TVOS_AVAILABLE(10_0);
+HM_EXTERN NSString * const HMServiceTypeDoorbell API_AVAILABLE(ios(10.0), tvos(10.0), watchos(3.0)) HM_MACOS_AVAILABILITY;
 
 /*!
  * @brief Service type for humidity sensor.
  */
-HM_EXTERN NSString * const HMServiceTypeHumiditySensor NS_AVAILABLE_IOS(9_0) __WATCHOS_AVAILABLE(2_0) __TVOS_AVAILABLE(10_0);
+HM_EXTERN NSString * const HMServiceTypeHumiditySensor API_AVAILABLE(ios(9.0), tvos(10.0), watchos(2.0)) HM_MACOS_AVAILABILITY;
 
 /*!
  * @brief Service type for leak sensor.
  */
-HM_EXTERN NSString * const HMServiceTypeLeakSensor NS_AVAILABLE_IOS(9_0) __WATCHOS_AVAILABLE(2_0) __TVOS_AVAILABLE(10_0);
+HM_EXTERN NSString * const HMServiceTypeLeakSensor API_AVAILABLE(ios(9.0), tvos(10.0), watchos(2.0)) HM_MACOS_AVAILABILITY;
 
 /*!
  * @brief Service type for light sensor.
  */
-HM_EXTERN NSString * const HMServiceTypeLightSensor NS_AVAILABLE_IOS(9_0) __WATCHOS_AVAILABLE(2_0) __TVOS_AVAILABLE(10_0);
+HM_EXTERN NSString * const HMServiceTypeLightSensor API_AVAILABLE(ios(9.0), tvos(10.0), watchos(2.0)) HM_MACOS_AVAILABILITY;
 
 /*!
  * @brief Service type for motion sensor.
  */
-HM_EXTERN NSString * const HMServiceTypeMotionSensor NS_AVAILABLE_IOS(9_0) __WATCHOS_AVAILABLE(2_0) __TVOS_AVAILABLE(10_0);
+HM_EXTERN NSString * const HMServiceTypeMotionSensor API_AVAILABLE(ios(9.0), tvos(10.0), watchos(2.0)) HM_MACOS_AVAILABILITY;
 
 /*!
  * @brief Service type for occupancy sensor.
  */
-HM_EXTERN NSString * const HMServiceTypeOccupancySensor NS_AVAILABLE_IOS(9_0) __WATCHOS_AVAILABLE(2_0) __TVOS_AVAILABLE(10_0);
+HM_EXTERN NSString * const HMServiceTypeOccupancySensor API_AVAILABLE(ios(9.0), tvos(10.0), watchos(2.0)) HM_MACOS_AVAILABILITY;
 
 /*!
  * @brief Service type for security system.
  */
-HM_EXTERN NSString * const HMServiceTypeSecuritySystem NS_AVAILABLE_IOS(9_0) __WATCHOS_AVAILABLE(2_0) __TVOS_AVAILABLE(10_0);
+HM_EXTERN NSString * const HMServiceTypeSecuritySystem API_AVAILABLE(ios(9.0), tvos(10.0), watchos(2.0)) HM_MACOS_AVAILABILITY;
 
 /*!
  * @brief Service type for stateful programmable switch.
  */
-HM_EXTERN NSString * const HMServiceTypeStatefulProgrammableSwitch NS_AVAILABLE_IOS(9_0) __WATCHOS_AVAILABLE(2_0) __TVOS_AVAILABLE(10_0);
+HM_EXTERN NSString * const HMServiceTypeStatefulProgrammableSwitch API_AVAILABLE(ios(9.0), tvos(10.0), watchos(2.0)) HM_MACOS_AVAILABILITY;
 
 /*!
  * @brief Service type for stateless programmable switch.
  */
-HM_EXTERN NSString * const HMServiceTypeStatelessProgrammableSwitch NS_AVAILABLE_IOS(9_0) __WATCHOS_AVAILABLE(2_0) __TVOS_AVAILABLE(10_0);
+HM_EXTERN NSString * const HMServiceTypeStatelessProgrammableSwitch API_AVAILABLE(ios(9.0), tvos(10.0), watchos(2.0)) HM_MACOS_AVAILABILITY;
 
 /*!
  * @brief Service type for smoke sensor.
  */
-HM_EXTERN NSString * const HMServiceTypeSmokeSensor NS_AVAILABLE_IOS(9_0) __WATCHOS_AVAILABLE(2_0) __TVOS_AVAILABLE(10_0);
+HM_EXTERN NSString * const HMServiceTypeSmokeSensor API_AVAILABLE(ios(9.0), tvos(10.0), watchos(2.0)) HM_MACOS_AVAILABILITY;
 
 /*!
  * @brief Service type for temperature sensor.
  */
-HM_EXTERN NSString * const HMServiceTypeTemperatureSensor NS_AVAILABLE_IOS(9_0) __WATCHOS_AVAILABLE(2_0) __TVOS_AVAILABLE(10_0);
+HM_EXTERN NSString * const HMServiceTypeTemperatureSensor API_AVAILABLE(ios(9.0), tvos(10.0), watchos(2.0)) HM_MACOS_AVAILABILITY;
 
 /*!
  * @brief Service type for window.
  */
-HM_EXTERN NSString * const HMServiceTypeWindow NS_AVAILABLE_IOS(9_0) __WATCHOS_AVAILABLE(2_0) __TVOS_AVAILABLE(10_0);
+HM_EXTERN NSString * const HMServiceTypeWindow API_AVAILABLE(ios(9.0), tvos(10.0), watchos(2.0)) HM_MACOS_AVAILABILITY;
 
 /*!
  * @brief Service type for window covering.
  */
-HM_EXTERN NSString * const HMServiceTypeWindowCovering NS_AVAILABLE_IOS(9_0) __WATCHOS_AVAILABLE(2_0) __TVOS_AVAILABLE(10_0);
+HM_EXTERN NSString * const HMServiceTypeWindowCovering API_AVAILABLE(ios(9.0), tvos(10.0), watchos(2.0)) HM_MACOS_AVAILABILITY;
 
 /*!
  * @brief Service type for stream management.
  */
-HM_EXTERN NSString * const HMServiceTypeCameraRTPStreamManagement NS_AVAILABLE_IOS(10_0) __WATCHOS_AVAILABLE(3_0) __TVOS_AVAILABLE(10_0);
+HM_EXTERN NSString * const HMServiceTypeCameraRTPStreamManagement API_AVAILABLE(ios(10.0), tvos(10.0), watchos(3.0)) HM_MACOS_AVAILABILITY;
 
 /*!
  * @brief Service type for camera control.
  */
-HM_EXTERN NSString * const HMServiceTypeCameraControl NS_AVAILABLE_IOS(10_0) __WATCHOS_AVAILABLE(3_0) __TVOS_AVAILABLE(10_0);
+HM_EXTERN NSString * const HMServiceTypeCameraControl API_AVAILABLE(ios(10.0), tvos(10.0), watchos(3.0)) HM_MACOS_AVAILABILITY;
 
 /*!
  * @brief Service type for microphone.
  */
-HM_EXTERN NSString * const HMServiceTypeMicrophone NS_AVAILABLE_IOS(10_0) __WATCHOS_AVAILABLE(3_0) __TVOS_AVAILABLE(10_0);
+HM_EXTERN NSString * const HMServiceTypeMicrophone API_AVAILABLE(ios(10.0), tvos(10.0), watchos(3.0)) HM_MACOS_AVAILABILITY;
 
 /*!
  * @brief Service type for speaker.
  */
-HM_EXTERN NSString * const HMServiceTypeSpeaker NS_AVAILABLE_IOS(10_0) __WATCHOS_AVAILABLE(3_0) __TVOS_AVAILABLE(10_0);
+HM_EXTERN NSString * const HMServiceTypeSpeaker API_AVAILABLE(ios(10.0), tvos(10.0), watchos(3.0)) HM_MACOS_AVAILABILITY;
 
 /*!
  * @brief Service type for air purifier.
  */
-HM_EXTERN NSString * const HMServiceTypeAirPurifier NS_AVAILABLE_IOS(10_2) __WATCHOS_AVAILABLE(3_1_1) __TVOS_AVAILABLE(10_1);
+HM_EXTERN NSString * const HMServiceTypeAirPurifier API_AVAILABLE(ios(10.2), tvos(10.1), watchos(3.1.1)) HM_MACOS_AVAILABILITY;
 
 /*!
  * @brief Service type for ventilation fan.
  */
-HM_EXTERN NSString * const HMServiceTypeVentilationFan NS_AVAILABLE_IOS(10_2) __WATCHOS_AVAILABLE(3_1_1) __TVOS_AVAILABLE(10_1);
+HM_EXTERN NSString * const HMServiceTypeVentilationFan API_AVAILABLE(ios(10.2), tvos(10.1), watchos(3.1.1)) HM_MACOS_AVAILABILITY;
 
 /*!
  * @brief Service type for filter maintenance.
  */
-HM_EXTERN NSString * const HMServiceTypeFilterMaintenance NS_AVAILABLE_IOS(10_2) __WATCHOS_AVAILABLE(3_1_1) __TVOS_AVAILABLE(10_1);
+HM_EXTERN NSString * const HMServiceTypeFilterMaintenance API_AVAILABLE(ios(10.2), tvos(10.1), watchos(3.1.1)) HM_MACOS_AVAILABILITY;
 
 /*!
  * @brief Service type for heater/cooler.
  */
-HM_EXTERN NSString * const HMServiceTypeHeaterCooler NS_AVAILABLE_IOS(10_2) __WATCHOS_AVAILABLE(3_1_1) __TVOS_AVAILABLE(10_1);
+HM_EXTERN NSString * const HMServiceTypeHeaterCooler API_AVAILABLE(ios(10.2), tvos(10.1), watchos(3.1.1)) HM_MACOS_AVAILABILITY;
 
 /*!
  * @brief Service type for humidifier/dehumidifier.
  */
-HM_EXTERN NSString * const HMServiceTypeHumidifierDehumidifier NS_AVAILABLE_IOS(10_2) __WATCHOS_AVAILABLE(3_1_1) __TVOS_AVAILABLE(10_1);
+HM_EXTERN NSString * const HMServiceTypeHumidifierDehumidifier API_AVAILABLE(ios(10.2), tvos(10.1), watchos(3.1.1)) HM_MACOS_AVAILABILITY;
 
 /*!
  * @brief Service type for slats.
  */
-HM_EXTERN NSString * const HMServiceTypeSlats NS_AVAILABLE_IOS(10_2) __WATCHOS_AVAILABLE(3_1_1) __TVOS_AVAILABLE(10_1);
+HM_EXTERN NSString * const HMServiceTypeSlats API_AVAILABLE(ios(10.2), tvos(10.1), watchos(3.1.1)) HM_MACOS_AVAILABILITY;
 
 /*!
  * @brief Service type for label namespace when accessory supports multiple services of the same type.
  */
-HM_EXTERN NSString * const HMServiceTypeLabel NS_AVAILABLE_IOS(10_3) __WATCHOS_AVAILABLE(3_2) __TVOS_AVAILABLE(10_2);
+HM_EXTERN NSString * const HMServiceTypeLabel API_AVAILABLE(ios(10.3), tvos(10.2), watchos(3.2)) HM_MACOS_AVAILABILITY;
 
 /*!
  * @brief Service type for irrigation system.
  */
-HM_EXTERN NSString * const HMServiceTypeIrrigationSystem API_AVAILABLE(ios(11.2), watchos(4.2), tvos(11.2));
+HM_EXTERN NSString * const HMServiceTypeIrrigationSystem API_AVAILABLE(ios(11.2), watchos(4.2), tvos(11.2)) HM_MACOS_AVAILABILITY;
 
 /*!
  * @brief Service type for valve.
  */
-HM_EXTERN NSString * const HMServiceTypeValve API_AVAILABLE(ios(11.2), watchos(4.2), tvos(11.2));
+HM_EXTERN NSString * const HMServiceTypeValve API_AVAILABLE(ios(11.2), watchos(4.2), tvos(11.2)) HM_MACOS_AVAILABILITY;
 
 /*!
  * @brief Service type for faucet.
  */
-HM_EXTERN NSString * const HMServiceTypeFaucet API_AVAILABLE(ios(11.2), watchos(4.2), tvos(11.2));
+HM_EXTERN NSString * const HMServiceTypeFaucet API_AVAILABLE(ios(11.2), watchos(4.2), tvos(11.2)) HM_MACOS_AVAILABILITY;
 
 NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMSignificantEvents.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMSignificantEvents.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMSignificantEvents.h	2018-04-30 19:56:24.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMSignificantEvents.h	2018-05-30 21:11:00.000000000 -0700
@@ -13,17 +13,17 @@
 /*!
  * @brief Type corresponding to significant events.
  */
-typedef NSString * HMSignificantEvent NS_EXTENSIBLE_STRING_ENUM;
+typedef NSString * HMSignificantEvent NS_EXTENSIBLE_STRING_ENUM HM_MACOS_AVAILABILITY;
 
 /*!
  * @brief Event corresponding to sunrise
  */
-HM_EXTERN HMSignificantEvent const HMSignificantEventSunrise NS_AVAILABLE_IOS(9_0) __WATCHOS_AVAILABLE(2_0) __TVOS_AVAILABLE(10_0);
+HM_EXTERN HMSignificantEvent const HMSignificantEventSunrise API_AVAILABLE(ios(9.0), tvos(10.0), watchos(2.0)) HM_MACOS_AVAILABILITY;
 
 /*!
  * @brief Event corresponding to sunset
  */
-HM_EXTERN HMSignificantEvent const HMSignificantEventSunset NS_AVAILABLE_IOS(9_0) __WATCHOS_AVAILABLE(2_0) __TVOS_AVAILABLE(10_0);
+HM_EXTERN HMSignificantEvent const HMSignificantEventSunset API_AVAILABLE(ios(9.0), tvos(10.0), watchos(2.0)) HM_MACOS_AVAILABILITY;
 
 NS_ASSUME_NONNULL_END
 
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMSignificantTimeEvent.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMSignificantTimeEvent.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMSignificantTimeEvent.h	2018-04-30 19:56:24.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMSignificantTimeEvent.h	2018-05-30 21:11:00.000000000 -0700
@@ -4,6 +4,7 @@
 //  Copyright (c) 2017 Apple Inc. All rights reserved.
 
 #import <Foundation/Foundation.h>
+#import <HomeKit/HMDefines.h>
 #import <HomeKit/HMTimeEvent.h>
 #import <HomeKit/HMSignificantEvents.h>
 
@@ -12,7 +13,7 @@
 /*!
  * @brief This class is used to represent a significant time event.
  */
-API_AVAILABLE(ios(11.0), watchos(4.0), tvos(11.0))
+API_AVAILABLE(ios(11.0), watchos(4.0), tvos(11.0)) HM_MACOS_AVAILABILITY
 @interface HMSignificantTimeEvent : HMTimeEvent <NSCopying, NSMutableCopying>
 
 - (instancetype)init NS_UNAVAILABLE;
@@ -51,7 +52,7 @@
 /*!
  * @brief This class is used to represent a significant time event.
  */
-API_AVAILABLE(ios(11.0), watchos(4.0), tvos(11.0))
+API_AVAILABLE(ios(11.0), watchos(4.0), tvos(11.0)) HM_MACOS_AVAILABILITY
 @interface HMMutableSignificantTimeEvent : HMSignificantTimeEvent
 
 /*!
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMTimeEvent.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMTimeEvent.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMTimeEvent.h	2018-04-30 19:56:24.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMTimeEvent.h	2018-05-30 21:11:00.000000000 -0700
@@ -4,6 +4,7 @@
 // Copyright (c) 2017 Apple Inc. All rights reserved.
 
 #import <Foundation/Foundation.h>
+#import <HomeKit/HMDefines.h>
 #import <HomeKit/HMEvent.h>
 
 NS_ASSUME_NONNULL_BEGIN
@@ -11,7 +12,7 @@
 /*!
  * @brief This class is used to represent a generic time event.
  */
-API_AVAILABLE(ios(11.0), watchos(4.0), tvos(11.0))
+API_AVAILABLE(ios(11.0), watchos(4.0), tvos(11.0)) HM_MACOS_AVAILABILITY
 @interface HMTimeEvent : HMEvent
 
 @end
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMTimerTrigger.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMTimerTrigger.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMTimerTrigger.h	2018-03-14 03:02:24.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMTimerTrigger.h	2018-05-31 01:41:07.000000000 -0700
@@ -4,6 +4,7 @@
 // Copyright (c) 2013-2015 Apple Inc. All rights reserved.
 
 #import <Foundation/Foundation.h>
+#import <HomeKit/HMDefines.h>
 #import <HomeKit/HMTrigger.h>
 
 NS_ASSUME_NONNULL_BEGIN
@@ -13,7 +14,7 @@
  *
  * @discussion This class represents a trigger that is based on timers.
  */
-NS_CLASS_AVAILABLE_IOS(8_0) __WATCHOS_AVAILABLE(2_0) __TVOS_AVAILABLE(10_0)
+API_AVAILABLE(ios(8.0), tvos(10.0), watchos(2.0)) HM_MACOS_AVAILABILITY
 @interface HMTimerTrigger : HMTrigger
 
 - (instancetype)init NS_UNAVAILABLE;
@@ -48,7 +49,7 @@
                     fireDate:(NSDate *)fireDate
                     timeZone:(nullable NSTimeZone *)timeZone
                   recurrence:(nullable NSDateComponents *)recurrence
-          recurrenceCalendar:(nullable NSCalendar *)recurrenceCalendar NS_DESIGNATED_INITIALIZER __WATCHOS_PROHIBITED __TVOS_PROHIBITED;
+          recurrenceCalendar:(nullable NSCalendar *)recurrenceCalendar NS_DESIGNATED_INITIALIZER API_PROHIBITED(watchos, tvos);
 
 /*!
  * @brief Specifies when, in an absolute time, the trigger should fire the first time.
@@ -98,7 +99,7 @@
  *                   error will be nil on success. HMErrorCodeDateMustBeOnSpecifiedBoundaries will
  *                   be returned if the fireDate includes a seconds value other than 0.
  */
-- (void)updateFireDate:(NSDate *)fireDate completionHandler:(void (^)(NSError * __nullable error))completion __WATCHOS_PROHIBITED __TVOS_PROHIBITED;
+- (void)updateFireDate:(NSDate *)fireDate completionHandler:(void (^)(NSError * __nullable error))completion API_PROHIBITED(watchos, tvos);
 
 /*!
  * @brief This method is used to change the time zone of the fire date of a timer trigger.
@@ -110,7 +111,7 @@
  *                   The NSError provides more information on the status of the request,
  *                   error will be nil on success.
  */
-- (void)updateTimeZone:(nullable NSTimeZone *)timeZone completionHandler:(void (^)(NSError * __nullable error))completion __WATCHOS_PROHIBITED __TVOS_PROHIBITED;
+- (void)updateTimeZone:(nullable NSTimeZone *)timeZone completionHandler:(void (^)(NSError * __nullable error))completion API_PROHIBITED(watchos, tvos);
 
 /*!
  * @brief This method is used to change the recurrence interval for a timer trigger.
@@ -130,7 +131,7 @@
  *                   greater than 5 weeks. *                   error will be nil on success.
  */
 - (void)updateRecurrence:(nullable NSDateComponents *)recurrence
-       completionHandler:(void (^)(NSError * __nullable error))completion __WATCHOS_PROHIBITED __TVOS_PROHIBITED;
+       completionHandler:(void (^)(NSError * __nullable error))completion API_PROHIBITED(watchos, tvos);
 
 @end
 
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMTrigger.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMTrigger.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMTrigger.h	2018-04-30 19:56:24.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMTrigger.h	2018-05-30 21:11:00.000000000 -0700
@@ -16,7 +16,7 @@
  * @discussion This class describes a trigger which is an event that can
  *             be used to execute one or more action sets when the event fires.
  */
-NS_CLASS_AVAILABLE_IOS(8_0) __WATCHOS_AVAILABLE(2_0) __TVOS_AVAILABLE(10_0)
+API_AVAILABLE(ios(8.0), tvos(10.0), watchos(2.0)) HM_MACOS_AVAILABILITY
 @interface HMTrigger : NSObject
 
 - (instancetype)init NS_UNAVAILABLE;
@@ -47,7 +47,7 @@
 /*!
  * @brief A unique identifier for the trigger.
  */
-@property(readonly, copy, nonatomic) NSUUID *uniqueIdentifier NS_AVAILABLE_IOS(9_0);
+@property(readonly, copy, nonatomic) NSUUID *uniqueIdentifier API_AVAILABLE(ios(9.0));
 
 /*!
  * @brief This method is used to change the name of the trigger.
@@ -57,7 +57,7 @@
  * @param completion Block that is invoked once the request is processed.
  *                   The NSError provides more information on the status of the request.
  */
-- (void)updateName:(NSString *)name completionHandler:(void (^)(NSError * __nullable error))completion __WATCHOS_PROHIBITED __TVOS_PROHIBITED;
+- (void)updateName:(NSString *)name completionHandler:(void (^)(NSError * __nullable error))completion API_PROHIBITED(watchos, tvos);
 
 /*!
  * @brief Registers an action set to be executed when the trigger is fired.
@@ -68,7 +68,7 @@
  * @param completion Block that is invoked once the request is processed. 
  *                   The NSError provides more information on the status of the request.
  */
-- (void)addActionSet:(HMActionSet *)actionSet completionHandler:(void (^)(NSError * __nullable error))completion __WATCHOS_PROHIBITED __TVOS_PROHIBITED;
+- (void)addActionSet:(HMActionSet *)actionSet completionHandler:(void (^)(NSError * __nullable error))completion API_PROHIBITED(watchos, tvos);
 
 /*!
  * @brief De-registers an action set from the trigger.
@@ -78,7 +78,7 @@
  * @param completion Block that is invoked once the request is processed. 
  *                   The NSError provides more information on the status of the request.
  */
-- (void)removeActionSet:(HMActionSet *)actionSet completionHandler:(void (^)(NSError * __nullable error))completion __WATCHOS_PROHIBITED __TVOS_PROHIBITED;
+- (void)removeActionSet:(HMActionSet *)actionSet completionHandler:(void (^)(NSError * __nullable error))completion API_PROHIBITED(watchos, tvos);
 
 /*!
  * @brief Enables or disables the trigger. 
@@ -95,7 +95,7 @@
  * @param completion Block that is invoked once the request is processed. 
  *                   The NSError provides more information on the status of the request.
  */
-- (void)enable:(BOOL)enable completionHandler:(void (^)(NSError * __nullable error))completion __WATCHOS_PROHIBITED __TVOS_PROHIBITED;
+- (void)enable:(BOOL)enable completionHandler:(void (^)(NSError * __nullable error))completion API_PROHIBITED(watchos, tvos);
 
 @end
 
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMUser.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMUser.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMUser.h	2018-04-30 19:56:24.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMUser.h	2018-05-30 21:11:00.000000000 -0700
@@ -6,6 +6,7 @@
 //
 
 #import <Foundation/Foundation.h>
+#import <HomeKit/HMDefines.h>
 
 NS_ASSUME_NONNULL_BEGIN
 
@@ -14,7 +15,7 @@
 /*!
  * @brief This class describes a user in the home.
  */
-NS_CLASS_AVAILABLE_IOS(8_0) __WATCHOS_AVAILABLE(2_0) __TVOS_AVAILABLE(10_0)
+API_AVAILABLE(ios(8.0), tvos(10.0), watchos(2.0)) HM_MACOS_AVAILABILITY
 @interface HMUser : NSObject
 
 - (instancetype)init NS_UNAVAILABLE;
@@ -27,7 +28,7 @@
 /*!
  * @brief A unique identifier for the user.
  */
-@property(readonly, copy, nonatomic) NSUUID *uniqueIdentifier NS_AVAILABLE_IOS(9_0);
+@property(readonly, copy, nonatomic) NSUUID *uniqueIdentifier API_AVAILABLE(ios(9.0));
 
 @end
 
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMZone.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMZone.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMZone.h	2018-04-30 19:56:24.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMZone.h	2018-05-30 21:11:00.000000000 -0700
@@ -4,6 +4,7 @@
 // Copyright (c) 2013-2015 Apple Inc. All rights reserved.
 
 #import <Foundation/Foundation.h>
+#import <HomeKit/HMDefines.h>
 
 NS_ASSUME_NONNULL_BEGIN
 
@@ -17,7 +18,7 @@
  *             Eg. "Living Room" and "Kitchen" rooms can be grouped together
  *             in the "Downstairs" zone.
  */
-NS_CLASS_AVAILABLE_IOS(8_0) __WATCHOS_AVAILABLE(2_0) __TVOS_AVAILABLE(10_0)
+API_AVAILABLE(ios(8.0), tvos(10.0), watchos(2.0)) HM_MACOS_AVAILABILITY
 @interface HMZone : NSObject
 
 - (instancetype)init NS_UNAVAILABLE;
@@ -35,7 +36,7 @@
 /*!
  * @brief A unique identifier for the zone.
  */
-@property(readonly, copy, nonatomic) NSUUID *uniqueIdentifier NS_AVAILABLE_IOS(9_0);
+@property(readonly, copy, nonatomic) NSUUID *uniqueIdentifier API_AVAILABLE(ios(9.0));
 
 /*!
  * @brief This method is used to change the name of the zone.
@@ -46,7 +47,7 @@
  *                   The NSError provides more information on the status of the request, error
  *                   will be nil on success.
  */
-- (void)updateName:(NSString *)name completionHandler:(void (^)(NSError * __nullable error))completion __WATCHOS_PROHIBITED __TVOS_PROHIBITED;
+- (void)updateName:(NSString *)name completionHandler:(void (^)(NSError * __nullable error))completion API_PROHIBITED(watchos, tvos);
 
 /*!
  * @brief Adds a room to a zone.
@@ -60,7 +61,7 @@
  *                   The NSError provides more information on the status of the request, error
  *                   will be nil on success.
  */
-- (void)addRoom:(HMRoom *)room completionHandler:(void (^)(NSError * __nullable error))completion __WATCHOS_PROHIBITED __TVOS_PROHIBITED;
+- (void)addRoom:(HMRoom *)room completionHandler:(void (^)(NSError * __nullable error))completion API_PROHIBITED(watchos, tvos);
 
 /*!
  * @brief Removes a room from the zone.
@@ -71,7 +72,7 @@
  *                   The NSError provides more information on the status of the request, error
  *                   will be nil on success.
  */
-- (void)removeRoom:(HMRoom *)room completionHandler:(void (^)(NSError * __nullable error))completion __WATCHOS_PROHIBITED __TVOS_PROHIBITED;
+- (void)removeRoom:(HMRoom *)room completionHandler:(void (^)(NSError * __nullable error))completion API_PROHIBITED(watchos, tvos);
 
 @end
 
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HomeKit.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HomeKit.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HomeKit.h	2018-04-30 19:56:24.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HomeKit.h	2018-05-30 21:11:00.000000000 -0700
@@ -42,9 +42,8 @@
 #import <HomeKit/HMPresenceEventDefines.h>
 #import <HomeKit/HMAccessorySetupPayload.h>
 
-#if __has_include(<UIKit/UIView.h>)
 #import <HomeKit/HMCameraView.h>
-#endif
+
 #import <HomeKit/HMAccessory+Camera.h>
 #import <HomeKit/HMCameraProfile.h>
 #import <HomeKit/HMCameraControl.h>

```