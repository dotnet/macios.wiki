#HomeKit.framework
https://github.com/xamarin/xamarin-macios/pull/9270

``` diff
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMAccessControl.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMAccessControl.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMAccessControl.h	2020-03-06 13:48:35.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMAccessControl.h	2020-06-18 10:47:26.000000000 -0400
@@ -13,7 +13,7 @@
 /*!
  *  @abstract   The HMAccessControl class represents a generic access control.
  */
-HM_EXTERN API_AVAILABLE(ios(11.2), watchos(4.2), tvos(11.2)) API_UNAVAILABLE(macos)
+HM_EXTERN API_AVAILABLE(ios(11.2), watchos(4.2), tvos(11.2), macCatalyst(14.0)) API_UNAVAILABLE(macos)
 @interface HMAccessControl : NSObject
 
 - (instancetype)init NS_UNAVAILABLE;
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMAccessory+Camera.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMAccessory+Camera.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMAccessory+Camera.h	2020-03-06 13:48:36.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMAccessory+Camera.h	2020-06-18 10:47:26.000000000 -0400
@@ -25,7 +25,7 @@
  *             an HMCameraProfile object. If the accessory does not contain a camera, this property
  *             will be nil.
  */
-@property(readonly, copy, nonatomic, nullable) NSArray<HMCameraProfile *> *cameraProfiles API_AVAILABLE(ios(10.0), watchos(3.0), tvos(10.0));
+@property(readonly, copy, nonatomic, nullable) NSArray<HMCameraProfile *> *cameraProfiles API_AVAILABLE(ios(10.0), watchos(3.0), tvos(10.0), macCatalyst(14.0)) API_UNAVAILABLE(macos);
 
 @end
 
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMAccessory.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMAccessory.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMAccessory.h	2020-05-02 22:40:57.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMAccessory.h	2020-06-18 10:43:34.000000000 -0400
@@ -25,7 +25,7 @@
  *             one relationship between a physical accessory and an object of this
  *             class. An accessory is composed of one or more services.
  */
-HM_EXTERN API_AVAILABLE(ios(8.0), watchos(2.0), tvos(10.0)) API_UNAVAILABLE(macos)
+HM_EXTERN API_AVAILABLE(ios(8.0), watchos(2.0), tvos(10.0), macCatalyst(14.0)) API_UNAVAILABLE(macos)
 @interface HMAccessory : NSObject
 
 /*!
@@ -164,7 +164,7 @@
  * @brief This defines the protocol for a delegate to receive updates about
  *        different aspects of an accessory
  */
-HM_EXTERN API_AVAILABLE(ios(8.0), watchos(2.0), tvos(10.0)) API_UNAVAILABLE(macos)
+HM_EXTERN API_AVAILABLE(ios(8.0), watchos(2.0), tvos(10.0), macCatalyst(14.0)) API_UNAVAILABLE(macos)
 @protocol HMAccessoryDelegate <NSObject>
 
 @optional
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMAccessoryBrowser.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMAccessoryBrowser.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMAccessoryBrowser.h	2020-03-06 13:48:36.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMAccessoryBrowser.h	2020-06-18 10:47:26.000000000 -0400
@@ -19,7 +19,7 @@
  * @brief This class is used to discover new accessories in the home
  *        that have never been paired with and therefore not part of the home.
  */
-HM_EXTERN API_AVAILABLE(ios(8.0)) API_UNAVAILABLE(macos, watchos, tvos)
+HM_EXTERN API_AVAILABLE(ios(8.0)) API_UNAVAILABLE(macos, watchos, tvos, macCatalyst)
 @interface HMAccessoryBrowser : NSObject
 
 /*!
@@ -66,7 +66,7 @@
 /*!
  * @brief This delegate receives updates about new accessories in the home.
  */
-HM_EXTERN API_AVAILABLE(ios(8.0)) API_UNAVAILABLE(macos, watchos, tvos) 
+HM_EXTERN API_AVAILABLE(ios(8.0)) API_UNAVAILABLE(macos, watchos, tvos, macCatalyst) 
 @protocol HMAccessoryBrowserDelegate <NSObject>
 
 @optional
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMAccessoryCategory.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMAccessoryCategory.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMAccessoryCategory.h	2020-03-06 13:48:36.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMAccessoryCategory.h	2020-06-18 10:47:26.000000000 -0400
@@ -14,7 +14,7 @@
 /*!
  * @brief This class is used to represent an accessory category.
  */
-HM_EXTERN API_AVAILABLE(ios(9.0), watchos(2.0), tvos(10.0)) API_UNAVAILABLE(macos)
+HM_EXTERN API_AVAILABLE(ios(9.0), watchos(2.0), tvos(10.0), macCatalyst(14.0)) API_UNAVAILABLE(macos)
 @interface HMAccessoryCategory : NSObject
 
 /*!
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMAccessoryCategoryTypes.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMAccessoryCategoryTypes.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMAccessoryCategoryTypes.h	2020-03-06 13:50:10.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMAccessoryCategoryTypes.h	2020-06-18 10:48:52.000000000 -0400
@@ -17,129 +17,129 @@
 /*!
  * @brief Category type for Other.
  */
-HM_EXTERN NSString * const HMAccessoryCategoryTypeOther API_AVAILABLE(ios(9.0), watchos(2.0), tvos(10.0)) API_UNAVAILABLE(macos);
+HM_EXTERN NSString * const HMAccessoryCategoryTypeOther API_AVAILABLE(ios(9.0), watchos(2.0), tvos(10.0), macCatalyst(14.0)) API_UNAVAILABLE(macos);
 
 /*!
  * @brief Category type for Security System.
  */
-HM_EXTERN NSString * const HMAccessoryCategoryTypeSecuritySystem API_AVAILABLE(ios(9.0), watchos(2.0), tvos(10.0)) API_UNAVAILABLE(macos);
+HM_EXTERN NSString * const HMAccessoryCategoryTypeSecuritySystem API_AVAILABLE(ios(9.0), watchos(2.0), tvos(10.0), macCatalyst(14.0)) API_UNAVAILABLE(macos);
 
 /*!
  * @brief Category type for Bridge.
  */
-HM_EXTERN NSString * const HMAccessoryCategoryTypeBridge API_AVAILABLE(ios(9.0), watchos(2.0), tvos(10.0)) API_UNAVAILABLE(macos);
+HM_EXTERN NSString * const HMAccessoryCategoryTypeBridge API_AVAILABLE(ios(9.0), watchos(2.0), tvos(10.0), macCatalyst(14.0)) API_UNAVAILABLE(macos);
 
 /*!
  * @brief Category type for Door.
  */
-HM_EXTERN NSString * const HMAccessoryCategoryTypeDoor API_AVAILABLE(ios(9.0), watchos(2.0), tvos(10.0)) API_UNAVAILABLE(macos);
+HM_EXTERN NSString * const HMAccessoryCategoryTypeDoor API_AVAILABLE(ios(9.0), watchos(2.0), tvos(10.0), macCatalyst(14.0)) API_UNAVAILABLE(macos);
 
 /*!
  * @brief Category type for Door Lock.
  */
-HM_EXTERN NSString * const HMAccessoryCategoryTypeDoorLock API_AVAILABLE(ios(9.0), watchos(2.0), tvos(10.0)) API_UNAVAILABLE(macos);
+HM_EXTERN NSString * const HMAccessoryCategoryTypeDoorLock API_AVAILABLE(ios(9.0), watchos(2.0), tvos(10.0), macCatalyst(14.0)) API_UNAVAILABLE(macos);
 
 /*!
  * @brief Category type for Fan.
  */
-HM_EXTERN NSString * const HMAccessoryCategoryTypeFan API_AVAILABLE(ios(9.0), watchos(2.0), tvos(10.0)) API_UNAVAILABLE(macos);
+HM_EXTERN NSString * const HMAccessoryCategoryTypeFan API_AVAILABLE(ios(9.0), watchos(2.0), tvos(10.0), macCatalyst(14.0)) API_UNAVAILABLE(macos);
 
 /*!
  * @brief Category type for Garage Door Opener.
  */
-HM_EXTERN NSString * const HMAccessoryCategoryTypeGarageDoorOpener API_AVAILABLE(ios(9.0), watchos(2.0), tvos(10.0)) API_UNAVAILABLE(macos);
+HM_EXTERN NSString * const HMAccessoryCategoryTypeGarageDoorOpener API_AVAILABLE(ios(9.0), watchos(2.0), tvos(10.0), macCatalyst(14.0)) API_UNAVAILABLE(macos);
 
 /*
 * @brief Category type for IP Camera.
 */
-HM_EXTERN NSString * const HMAccessoryCategoryTypeIPCamera API_AVAILABLE(ios(10.0), watchos(3.0), tvos(10.0)) API_UNAVAILABLE(macos);
+HM_EXTERN NSString * const HMAccessoryCategoryTypeIPCamera API_AVAILABLE(ios(10.0), watchos(3.0), tvos(10.0), macCatalyst(14.0)) API_UNAVAILABLE(macos);
 
 /*!
  * @brief Category type for Lightbulb.
  */
-HM_EXTERN NSString * const HMAccessoryCategoryTypeLightbulb API_AVAILABLE(ios(9.0), watchos(2.0), tvos(10.0)) API_UNAVAILABLE(macos);
+HM_EXTERN NSString * const HMAccessoryCategoryTypeLightbulb API_AVAILABLE(ios(9.0), watchos(2.0), tvos(10.0), macCatalyst(14.0)) API_UNAVAILABLE(macos);
 
 /*!
  * @brief Category type for Outlet.
  */
-HM_EXTERN NSString * const HMAccessoryCategoryTypeOutlet API_AVAILABLE(ios(9.0), watchos(2.0), tvos(10.0)) API_UNAVAILABLE(macos);
+HM_EXTERN NSString * const HMAccessoryCategoryTypeOutlet API_AVAILABLE(ios(9.0), watchos(2.0), tvos(10.0), macCatalyst(14.0)) API_UNAVAILABLE(macos);
 
 /*!
  * @brief Category type for Programmable Switch.
  */
-HM_EXTERN NSString * const HMAccessoryCategoryTypeProgrammableSwitch API_AVAILABLE(ios(9.0), watchos(2.0), tvos(10.0)) API_UNAVAILABLE(macos);
+HM_EXTERN NSString * const HMAccessoryCategoryTypeProgrammableSwitch API_AVAILABLE(ios(9.0), watchos(2.0), tvos(10.0), macCatalyst(14.0)) API_UNAVAILABLE(macos);
 
 /*!
  * @brief Category type for Range Extender
  */
-HM_EXTERN NSString * const HMAccessoryCategoryTypeRangeExtender API_AVAILABLE(ios(9.3), watchos(2.2)) API_UNAVAILABLE(macos);
+HM_EXTERN NSString * const HMAccessoryCategoryTypeRangeExtender API_AVAILABLE(ios(9.3), watchos(2.2), macCatalyst(14.0)) API_UNAVAILABLE(macos);
 
 /*!
  * @brief Category type for Sensor.
  */
-HM_EXTERN NSString * const HMAccessoryCategoryTypeSensor API_AVAILABLE(ios(9.0), watchos(2.0), tvos(10.0)) API_UNAVAILABLE(macos);
+HM_EXTERN NSString * const HMAccessoryCategoryTypeSensor API_AVAILABLE(ios(9.0), watchos(2.0), tvos(10.0), macCatalyst(14.0)) API_UNAVAILABLE(macos);
 
 /*!
  * @brief Category type for Switch.
  */
-HM_EXTERN NSString * const HMAccessoryCategoryTypeSwitch API_AVAILABLE(ios(9.0), watchos(2.0), tvos(10.0)) API_UNAVAILABLE(macos);
+HM_EXTERN NSString * const HMAccessoryCategoryTypeSwitch API_AVAILABLE(ios(9.0), watchos(2.0), tvos(10.0), macCatalyst(14.0)) API_UNAVAILABLE(macos);
 
 /*!
  * @brief Category type for Thermostat.
  */
-HM_EXTERN NSString * const HMAccessoryCategoryTypeThermostat API_AVAILABLE(ios(9.0), watchos(2.0), tvos(10.0)) API_UNAVAILABLE(macos);
+HM_EXTERN NSString * const HMAccessoryCategoryTypeThermostat API_AVAILABLE(ios(9.0), watchos(2.0), tvos(10.0), macCatalyst(14.0)) API_UNAVAILABLE(macos);
 
 /*!
  * @brief Category type for Video Doorbell.
  */
-HM_EXTERN NSString * const HMAccessoryCategoryTypeVideoDoorbell API_AVAILABLE(ios(10.0), watchos(3.0), tvos(10.0)) API_UNAVAILABLE(macos);
+HM_EXTERN NSString * const HMAccessoryCategoryTypeVideoDoorbell API_AVAILABLE(ios(10.0), watchos(3.0), tvos(10.0), macCatalyst(14.0)) API_UNAVAILABLE(macos);
 
 /*!
  * @brief Category type for Window.
  */
-HM_EXTERN NSString * const HMAccessoryCategoryTypeWindow API_AVAILABLE(ios(9.0), watchos(2.0), tvos(10.0)) API_UNAVAILABLE(macos);
+HM_EXTERN NSString * const HMAccessoryCategoryTypeWindow API_AVAILABLE(ios(9.0), watchos(2.0), tvos(10.0), macCatalyst(14.0)) API_UNAVAILABLE(macos);
 
 /*!
  * @brief Category type for Window Covering.
  */
-HM_EXTERN NSString * const HMAccessoryCategoryTypeWindowCovering API_AVAILABLE(ios(9.0), watchos(2.0), tvos(10.0)) API_UNAVAILABLE(macos);
+HM_EXTERN NSString * const HMAccessoryCategoryTypeWindowCovering API_AVAILABLE(ios(9.0), watchos(2.0), tvos(10.0), macCatalyst(14.0)) API_UNAVAILABLE(macos);
 
 /*!
  * @brief Category type for Air Purifier.
  */
-HM_EXTERN NSString * const HMAccessoryCategoryTypeAirPurifier API_AVAILABLE(ios(10.2), watchos(3.1.1), tvos(10.1)) API_UNAVAILABLE(macos);
+HM_EXTERN NSString * const HMAccessoryCategoryTypeAirPurifier API_AVAILABLE(ios(10.2), watchos(3.1.1), tvos(10.1), macCatalyst(14.0)) API_UNAVAILABLE(macos);
 
 /*!
  * @brief Category type for Air Heater.
  */
-HM_EXTERN NSString * const HMAccessoryCategoryTypeAirHeater API_AVAILABLE(ios(10.2), watchos(3.1.1), tvos(10.1)) API_UNAVAILABLE(macos);
+HM_EXTERN NSString * const HMAccessoryCategoryTypeAirHeater API_AVAILABLE(ios(10.2), watchos(3.1.1), tvos(10.1), macCatalyst(14.0)) API_UNAVAILABLE(macos);
 
 /*!
  * @brief Category type for Air Conditioner.
  */
-HM_EXTERN NSString * const HMAccessoryCategoryTypeAirConditioner API_AVAILABLE(ios(10.2), watchos(3.1.1), tvos(10.1)) API_UNAVAILABLE(macos);
+HM_EXTERN NSString * const HMAccessoryCategoryTypeAirConditioner API_AVAILABLE(ios(10.2), watchos(3.1.1), tvos(10.1), macCatalyst(14.0)) API_UNAVAILABLE(macos);
 
 /*!
  * @brief Category type for Air Humidifier.
  */
-HM_EXTERN NSString * const HMAccessoryCategoryTypeAirHumidifier API_AVAILABLE(ios(10.2), watchos(3.1.1), tvos(10.1)) API_UNAVAILABLE(macos);
+HM_EXTERN NSString * const HMAccessoryCategoryTypeAirHumidifier API_AVAILABLE(ios(10.2), watchos(3.1.1), tvos(10.1), macCatalyst(14.0)) API_UNAVAILABLE(macos);
 
 /*!
  * @brief Category type for Air Dehumidifier.
  */
-HM_EXTERN NSString * const HMAccessoryCategoryTypeAirDehumidifier API_AVAILABLE(ios(10.2), watchos(3.1.1), tvos(10.1)) API_UNAVAILABLE(macos);
+HM_EXTERN NSString * const HMAccessoryCategoryTypeAirDehumidifier API_AVAILABLE(ios(10.2), watchos(3.1.1), tvos(10.1), macCatalyst(14.0)) API_UNAVAILABLE(macos);
 
 /*!
  * @brief Category type for Sprinkler.
  */
-HM_EXTERN NSString * const HMAccessoryCategoryTypeSprinkler API_AVAILABLE(ios(11.2), watchos(4.2), tvos(11.2)) API_UNAVAILABLE(macos);
+HM_EXTERN NSString * const HMAccessoryCategoryTypeSprinkler API_AVAILABLE(ios(11.2), watchos(4.2), tvos(11.2), macCatalyst(14.0)) API_UNAVAILABLE(macos);
 
 /*!
  * @brief Category type for Faucet.
  */
-HM_EXTERN NSString * const HMAccessoryCategoryTypeFaucet API_AVAILABLE(ios(11.2), watchos(4.2), tvos(11.2)) API_UNAVAILABLE(macos);
+HM_EXTERN NSString * const HMAccessoryCategoryTypeFaucet API_AVAILABLE(ios(11.2), watchos(4.2), tvos(11.2), macCatalyst(14.0)) API_UNAVAILABLE(macos);
 
 /*!
  * @brief Category type for Shower Head.
  */
-HM_EXTERN NSString * const HMAccessoryCategoryTypeShowerHead API_AVAILABLE(ios(11.2), watchos(4.2), tvos(11.2)) API_UNAVAILABLE(macos);
+HM_EXTERN NSString * const HMAccessoryCategoryTypeShowerHead API_AVAILABLE(ios(11.2), watchos(4.2), tvos(11.2), macCatalyst(14.0)) API_UNAVAILABLE(macos);
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMAccessoryProfile.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMAccessoryProfile.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMAccessoryProfile.h	2020-03-06 13:48:35.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMAccessoryProfile.h	2020-06-18 10:47:26.000000000 -0400
@@ -16,7 +16,7 @@
 /*!
  * @abstract Represents a profile implemented by an accessory.
  */
-HM_EXTERN API_AVAILABLE(ios(10.0), watchos(3.0), tvos(10.0)) API_UNAVAILABLE(macos)
+HM_EXTERN API_AVAILABLE(ios(10.0), watchos(3.0), tvos(10.0), macCatalyst(14.0)) API_UNAVAILABLE(macos)
 @interface HMAccessoryProfile : NSObject
 
 - (instancetype)init NS_UNAVAILABLE;
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMAccessorySetupPayload.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMAccessorySetupPayload.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMAccessorySetupPayload.h	2020-03-06 13:48:35.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMAccessorySetupPayload.h	2020-06-18 10:47:26.000000000 -0400
@@ -10,11 +10,11 @@
 
 NS_ASSUME_NONNULL_BEGIN
 
-HM_EXTERN API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(macos, watchos, tvos)
+HM_EXTERN API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(macos, watchos, tvos, macCatalyst)
 @interface HMAccessoryOwnershipToken : NSObject
 
-- (nullable instancetype)init NS_UNAVAILABLE;
-+ (nullable instancetype)new NS_UNAVAILABLE;
+- (instancetype)init NS_UNAVAILABLE;
++ (instancetype)new NS_UNAVAILABLE;
 
 /*!
  * @brief Creates a new accessory ownership token to add an accessory to the home.
@@ -30,11 +30,11 @@
 
 @end
 
-HM_EXTERN API_AVAILABLE(ios(11.3)) API_UNAVAILABLE(macos, watchos, tvos)
+HM_EXTERN API_AVAILABLE(ios(11.3)) API_UNAVAILABLE(macos, watchos, tvos, macCatalyst)
 @interface HMAccessorySetupPayload : NSObject
 
-- (nullable instancetype)init NS_UNAVAILABLE;
-+ (nullable instancetype)new NS_UNAVAILABLE;
+- (instancetype)init NS_UNAVAILABLE;
++ (instancetype)new NS_UNAVAILABLE;
 
 /*!
  * @brief Creates a new accessory setup payload to add an accessory to the home.
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMAction.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMAction.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMAction.h	2020-03-06 13:48:36.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMAction.h	2020-06-18 10:47:26.000000000 -0400
@@ -11,7 +11,7 @@
 /*!
  * @brief This class is used to represent a generic action.
  */
-HM_EXTERN API_AVAILABLE(ios(8.0), watchos(2.0), tvos(10.0)) API_UNAVAILABLE(macos)
+HM_EXTERN API_AVAILABLE(ios(8.0), watchos(2.0), tvos(10.0), macCatalyst(14.0)) API_UNAVAILABLE(macos)
 @interface HMAction : NSObject
 
 /*!
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMActionSet.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMActionSet.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMActionSet.h	2020-03-06 13:50:12.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMActionSet.h	2020-06-18 10:43:34.000000000 -0400
@@ -18,7 +18,7 @@
  * @brief This class represents a collection of action objects that can be executed. 
  *        The order of execution of these actions is undefined.
  */             
-HM_EXTERN API_AVAILABLE(ios(8.0), watchos(2.0), tvos(10.0)) API_UNAVAILABLE(macos)
+HM_EXTERN API_AVAILABLE(ios(8.0), watchos(2.0), tvos(10.0), macCatalyst(14.0)) API_UNAVAILABLE(macos)
 @interface HMActionSet : NSObject
 
 - (instancetype)init NS_UNAVAILABLE;
@@ -64,7 +64,7 @@
  *                   The NSError provides more information on the status of the request, error
  *                   will be nil on success.
  */
-- (void)updateName:(NSString *)name completionHandler:(void (^)(NSError * __nullable error))completion API_UNAVAILABLE(watchos, tvos);
+- (void)updateName:(NSString *)name completionHandler:(HMErrorBlock)completion API_UNAVAILABLE(watchos, tvos);
 
 /*!
  * @brief Adds an action to the action set.
@@ -75,7 +75,7 @@
  *                   The NSError provides more information on the status of the request, error
  *                   will be nil on success.
  */
-- (void)addAction:(HMAction *)action completionHandler:(void (^)(NSError * __nullable error))completion API_UNAVAILABLE(watchos, tvos);
+- (void)addAction:(HMAction *)action completionHandler:(HMErrorBlock)completion API_UNAVAILABLE(watchos, tvos);
 
 /*!
  * @brief Removes an existing action from the action set.
@@ -86,7 +86,7 @@
  *                   The NSError provides more information on the status of the request, error
  *                   will be nil on success.
  */
-- (void)removeAction:(HMAction *)action completionHandler:(void (^)(NSError * __nullable error))completion API_UNAVAILABLE(watchos, tvos);
+- (void)removeAction:(HMAction *)action completionHandler:(HMErrorBlock)completion API_UNAVAILABLE(watchos, tvos);
 
 @end
 
@@ -94,27 +94,27 @@
  * @brief Builtin action set type for WakeUp.
  */
 
-HM_EXTERN NSString * const HMActionSetTypeWakeUp API_AVAILABLE(ios(9.0), watchos(2.0), tvos(10.0)) API_UNAVAILABLE(macos);
+HM_EXTERN NSString * const HMActionSetTypeWakeUp API_AVAILABLE(ios(9.0), watchos(2.0), tvos(10.0), macCatalyst(14.0)) API_UNAVAILABLE(macos);
 
 /*!
  * @brief Type for builtin action set Sleep.
  */
-HM_EXTERN NSString * const HMActionSetTypeSleep API_AVAILABLE(ios(9.0), watchos(2.0), tvos(10.0)) API_UNAVAILABLE(macos);
+HM_EXTERN NSString * const HMActionSetTypeSleep API_AVAILABLE(ios(9.0), watchos(2.0), tvos(10.0), macCatalyst(14.0)) API_UNAVAILABLE(macos);
 
 /*!
  * @brief Type for builtin action set HomeDeparture.
  */
-HM_EXTERN NSString * const HMActionSetTypeHomeDeparture API_AVAILABLE(ios(9.0), watchos(2.0), tvos(10.0)) API_UNAVAILABLE(macos);
+HM_EXTERN NSString * const HMActionSetTypeHomeDeparture API_AVAILABLE(ios(9.0), watchos(2.0), tvos(10.0), macCatalyst(14.0)) API_UNAVAILABLE(macos);
 
 /*!
  * @brief Type for builtin action set HomeArrival.
  */
-HM_EXTERN NSString * const HMActionSetTypeHomeArrival API_AVAILABLE(ios(9.0), watchos(2.0), tvos(10.0)) API_UNAVAILABLE(macos);
+HM_EXTERN NSString * const HMActionSetTypeHomeArrival API_AVAILABLE(ios(9.0), watchos(2.0), tvos(10.0), macCatalyst(14.0)) API_UNAVAILABLE(macos);
 
 /*!
  * @brief Type for user-defined action sets.
  */
-HM_EXTERN NSString * const HMActionSetTypeUserDefined API_AVAILABLE(ios(9.0), watchos(2.0), tvos(10.0)) API_UNAVAILABLE(macos);
+HM_EXTERN NSString * const HMActionSetTypeUserDefined API_AVAILABLE(ios(9.0), watchos(2.0), tvos(10.0), macCatalyst(14.0)) API_UNAVAILABLE(macos);
 
 /*!
  * @brief Type for trigger-owned action sets.
@@ -123,6 +123,6 @@
  *             as part of the home. An action set of this type cannot be executed,
  *             renamed, or associated with a different trigger.
  */
-HM_EXTERN NSString * const HMActionSetTypeTriggerOwned API_AVAILABLE(ios(10.0), watchos(3.0), tvos(10.0)) API_UNAVAILABLE(macos);
+HM_EXTERN NSString * const HMActionSetTypeTriggerOwned API_AVAILABLE(ios(10.0), watchos(3.0), tvos(10.0), macCatalyst(14.0)) API_UNAVAILABLE(macos);
 
 NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMAddAccessoryRequest.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMAddAccessoryRequest.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMAddAccessoryRequest.h	2020-03-06 13:48:36.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMAddAccessoryRequest.h	2020-06-18 10:47:26.000000000 -0400
@@ -16,7 +16,7 @@
 @class HMAccessorySetupPayload;
 @class HMHome;
 
-HM_EXTERN API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(macos, watchos, tvos)
+HM_EXTERN API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(macos, watchos, tvos, macCatalyst)
 @interface HMAddAccessoryRequest : NSObject
 
 /*!
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMCalendarEvent.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMCalendarEvent.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMCalendarEvent.h	2020-03-06 13:48:35.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMCalendarEvent.h	2020-06-18 10:47:26.000000000 -0400
@@ -12,7 +12,7 @@
 /*!
  * @brief This class is used to represent a calendar event.
  */
-HM_EXTERN API_AVAILABLE(ios(11.0), watchos(4.0), tvos(11.0)) API_UNAVAILABLE(macos)
+HM_EXTERN API_AVAILABLE(ios(11.0), watchos(4.0), tvos(11.0), macCatalyst(14.0)) API_UNAVAILABLE(macos)
 @interface HMCalendarEvent : HMTimeEvent <NSCopying, NSMutableCopying>
 
 - (instancetype)init NS_UNAVAILABLE;
@@ -34,14 +34,10 @@
 
 @end
 
-
-
-
-
 /*!
  * @brief This class is used to represent a calendar event.
  */
-HM_EXTERN API_AVAILABLE(ios(11.0), watchos(4.0), tvos(11.0)) API_UNAVAILABLE(macos)
+HM_EXTERN API_AVAILABLE(ios(11.0), watchos(4.0), tvos(11.0), macCatalyst(14.0)) API_UNAVAILABLE(macos)
 @interface HMMutableCalendarEvent : HMCalendarEvent
 
 - (instancetype)init NS_UNAVAILABLE;
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMCameraAudioControl.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMCameraAudioControl.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMCameraAudioControl.h	2020-03-06 13:48:36.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMCameraAudioControl.h	2020-06-18 10:47:26.000000000 -0400
@@ -12,7 +12,7 @@
 
 NS_ASSUME_NONNULL_BEGIN
 
-HM_EXTERN API_AVAILABLE(ios(10.0), watchos(3.0), tvos(10.0)) API_UNAVAILABLE(macos)
+HM_EXTERN API_AVAILABLE(ios(10.0), watchos(3.0), tvos(10.0), macCatalyst(14.0)) API_UNAVAILABLE(macos)
 @interface HMCameraAudioControl : HMCameraControl
 
 - (instancetype)init NS_UNAVAILABLE;
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMCameraControl.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMCameraControl.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMCameraControl.h	2020-03-06 13:48:36.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMCameraControl.h	2020-06-18 10:47:27.000000000 -0400
@@ -13,7 +13,7 @@
 /*!
  * @abstract Represents a generic camera control.
  */
-HM_EXTERN API_AVAILABLE(ios(10.0), watchos(3.0), tvos(10.0)) API_UNAVAILABLE(macos)
+HM_EXTERN API_AVAILABLE(ios(10.0), watchos(3.0), tvos(10.0), macCatalyst(14.0)) API_UNAVAILABLE(macos)
 @interface HMCameraControl : NSObject
 
 @end
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMCameraDefines.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMCameraDefines.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMCameraDefines.h	2020-03-06 13:48:36.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMCameraDefines.h	2020-06-18 10:47:26.000000000 -0400
@@ -11,7 +11,7 @@
 /*!
  * @abstract This enumeration describes the different states of a camera stream.
  */
-API_AVAILABLE(ios(10.0), watchos(3.0), tvos(10.0)) API_UNAVAILABLE(macos)
+API_AVAILABLE(ios(10.0), watchos(3.0), tvos(10.0), macCatalyst(14.0)) API_UNAVAILABLE(macos)
 typedef NS_ENUM(NSUInteger, HMCameraStreamState)
 {
     /*!
@@ -38,7 +38,7 @@
 /*!
  * @abstract This enumeration describes the setting for audio on the recipient of the camera stream.
  */
-API_AVAILABLE(ios(10.0), watchos(3.0), tvos(10.0)) API_UNAVAILABLE(macos)
+API_AVAILABLE(ios(10.0), watchos(3.0), tvos(10.0), macCatalyst(14.0)) API_UNAVAILABLE(macos)
 typedef NS_ENUM(NSUInteger, HMCameraAudioStreamSetting)
 {
     /*!
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMCameraProfile.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMCameraProfile.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMCameraProfile.h	2020-03-06 13:48:36.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMCameraProfile.h	2020-06-18 10:47:26.000000000 -0400
@@ -22,7 +22,7 @@
  *
  * @discussion Provides an interface to interact with a Camera in an Accessory.
  */
-HM_EXTERN API_AVAILABLE(ios(10.0), watchos(3.0), tvos(10.0)) API_UNAVAILABLE(macos)
+HM_EXTERN API_AVAILABLE(ios(10.0), watchos(3.0), tvos(10.0), macCatalyst(14.0)) API_UNAVAILABLE(macos)
 @interface HMCameraProfile : HMAccessoryProfile
 
 - (instancetype)init NS_UNAVAILABLE;
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMCameraSettingsControl.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMCameraSettingsControl.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMCameraSettingsControl.h	2020-03-06 13:48:35.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMCameraSettingsControl.h	2020-06-18 10:47:26.000000000 -0400
@@ -15,7 +15,7 @@
 /*!
  * @abstract This class can be used to control the settings on a camera.
  */
-HM_EXTERN API_AVAILABLE(ios(10.0), watchos(3.0), tvos(10.0)) API_UNAVAILABLE(macos)
+HM_EXTERN API_AVAILABLE(ios(10.0), watchos(3.0), tvos(10.0), macCatalyst(14.0)) API_UNAVAILABLE(macos)
 @interface HMCameraSettingsControl : HMCameraControl
 
 - (instancetype)init NS_UNAVAILABLE;
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMCameraSnapshot.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMCameraSnapshot.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMCameraSnapshot.h	2020-03-06 13:48:35.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMCameraSnapshot.h	2020-06-18 10:47:26.000000000 -0400
@@ -14,7 +14,7 @@
 /*!
  * @abstract Represents a camera snapshot.
  */
-HM_EXTERN API_AVAILABLE(ios(10.0), watchos(3.0), tvos(10.0)) API_UNAVAILABLE(macos)
+HM_EXTERN API_AVAILABLE(ios(10.0), watchos(3.0), tvos(10.0), macCatalyst(14.0)) API_UNAVAILABLE(macos)
 @interface HMCameraSnapshot : HMCameraSource
 
 /*!
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMCameraSnapshotControl.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMCameraSnapshotControl.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMCameraSnapshotControl.h	2020-03-06 13:48:36.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMCameraSnapshotControl.h	2020-06-18 10:47:26.000000000 -0400
@@ -17,7 +17,7 @@
 /*!
  * @abstract This class can be used to take an image snapshot from a camera.
  */
-HM_EXTERN API_AVAILABLE(ios(10.0), watchos(3.0), tvos(10.0)) API_UNAVAILABLE(macos)
+HM_EXTERN API_AVAILABLE(ios(10.0), watchos(3.0), tvos(10.0), macCatalyst(14.0)) API_UNAVAILABLE(macos)
 @interface HMCameraSnapshotControl : HMCameraControl
 
 /*!
@@ -41,7 +41,7 @@
 /*!
  * @brief This delegate receives updates on the camera snapshot.
  */
-API_AVAILABLE(ios(10.0), watchos(3.0), tvos(10.0)) API_UNAVAILABLE(macos)
+API_AVAILABLE(ios(10.0), watchos(3.0), tvos(10.0), macCatalyst(14.0)) API_UNAVAILABLE(macos)
 @protocol HMCameraSnapshotControlDelegate <NSObject>
 
 @optional
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMCameraSource.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMCameraSource.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMCameraSource.h	2020-03-06 13:48:35.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMCameraSource.h	2020-06-18 10:47:26.000000000 -0400
@@ -13,7 +13,7 @@
 /*!
  * @brief Abstract class for source of data from a camera.
  */
-HM_EXTERN API_AVAILABLE(ios(10.0), watchos(3.0), tvos(10.0)) API_UNAVAILABLE(macos)
+HM_EXTERN API_AVAILABLE(ios(10.0), watchos(3.0), tvos(10.0), macCatalyst(14.0)) API_UNAVAILABLE(macos)
 @interface HMCameraSource : NSObject
 
 @end
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMCameraStream.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMCameraStream.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMCameraStream.h	2020-03-06 13:48:35.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMCameraStream.h	2020-06-18 10:47:26.000000000 -0400
@@ -15,7 +15,7 @@
 /*!
  * @abstract Represents a camera stream.
  */
-HM_EXTERN API_AVAILABLE(ios(10.0), watchos(3.0), tvos(10.0)) API_UNAVAILABLE(macos)
+HM_EXTERN API_AVAILABLE(ios(10.0), watchos(3.0), tvos(10.0), macCatalyst(14.0)) API_UNAVAILABLE(macos)
 @interface HMCameraStream : HMCameraSource
 
 /*!
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMCameraStreamControl.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMCameraStreamControl.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMCameraStreamControl.h	2020-03-06 13:48:36.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMCameraStreamControl.h	2020-06-18 10:47:26.000000000 -0400
@@ -19,7 +19,7 @@
 /*!
  * @abstract This class can be used to control the stream from a camera.
  */
-HM_EXTERN API_AVAILABLE(ios(10.0), watchos(3.0), tvos(10.0)) API_UNAVAILABLE(macos)
+HM_EXTERN API_AVAILABLE(ios(10.0), watchos(3.0), tvos(10.0), macCatalyst(14.0)) API_UNAVAILABLE(macos)
 @interface HMCameraStreamControl : HMCameraControl
 
 /*!
@@ -53,7 +53,7 @@
 /*!
  * @brief This delegate receives updates on the camera stream.
  */
-API_AVAILABLE(ios(10.0), watchos(3.0), tvos(10.0)) API_UNAVAILABLE(macos)
+API_AVAILABLE(ios(10.0), watchos(3.0), tvos(10.0), macCatalyst(14.0)) API_UNAVAILABLE(macos)
 @protocol HMCameraStreamControlDelegate <NSObject>
 
 @optional
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMCameraView.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMCameraView.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMCameraView.h	2020-03-06 13:48:35.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMCameraView.h	2020-06-18 10:47:26.000000000 -0400
@@ -20,7 +20,7 @@
  * @abstract This view can render a camera source.
  */
 
-HM_EXTERN API_AVAILABLE(ios(10.0), tvos(10.0)) API_UNAVAILABLE(watchos)
+HM_EXTERN API_AVAILABLE(ios(10.0), tvos(10.0), macCatalyst(14.0)) API_UNAVAILABLE(watchos)
 @interface HMCameraView : UIView
 
 /*!
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMCharacteristic.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMCharacteristic.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMCharacteristic.h	2020-05-02 22:40:55.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMCharacteristic.h	2020-06-18 10:47:26.000000000 -0400
@@ -18,7 +18,7 @@
 /*!
  * @brief Represent a characteristic on a service of an accessory.
  */
-HM_EXTERN API_AVAILABLE(ios(8.0), watchos(2.0), tvos(10.0)) API_UNAVAILABLE(macos)
+HM_EXTERN API_AVAILABLE(ios(8.0), watchos(2.0), tvos(10.0), macCatalyst(14.0)) API_UNAVAILABLE(macos)
 @interface HMCharacteristic : NSObject
 
 /*!
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMCharacteristicDefines.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMCharacteristicDefines.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMCharacteristicDefines.h	2020-05-02 22:38:09.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMCharacteristicDefines.h	2020-06-18 10:43:33.000000000 -0400
@@ -8,81 +8,6 @@
 #import <HomeKit/HMDefines.h>
 
 /*!
- * @group Characteristic Valid Values
- *
- * @brief These constants define valid values for characteristic types supported by the HomeKit Accessory Profile for HomeKit based accessories.
- */
-
-/*!
- @enum      HMCharacteristicValueDoorState
-
- @constant  HMCharacteristicValueDoorStateOpen          Door is fully open.
- @constant  HMCharacteristicValueDoorStateClosed        Door is fully closed.
- @constant  HMCharacteristicValueDoorStateOpening       Door is actively opening.
- @constant  HMCharacteristicValueDoorStateClosing       Door is actively closed.
- @constant  HMCharacteristicValueDoorStateStopped       Door is not moving, and is not fully open nor fully closed.
- */
-typedef NS_ENUM(NSInteger, HMCharacteristicValueDoorState) {
-    HMCharacteristicValueDoorStateOpen = 0,
-    HMCharacteristicValueDoorStateClosed,
-    HMCharacteristicValueDoorStateOpening,
-    HMCharacteristicValueDoorStateClosing,
-    HMCharacteristicValueDoorStateStopped,
-} API_AVAILABLE(ios(8.0), watchos(2.0), tvos(10.0)) API_UNAVAILABLE(macos);
-
-/*!
- @enum      HMCharacteristicValueHeatingCooling
-
- @constant  HMCharacteristicValueHeatingCoolingOff      Heating/cooling is off.
- @constant  HMCharacteristicValueHeatingCoolingHeat     Heating/cooling is heating.
- @constant  HMCharacteristicValueHeatingCoolingCool     Heating/cooling is cooling.
- @constant  HMCharacteristicValueHeatingCoolingAuto     Heating/cooling is auto.
- */
-typedef NS_ENUM(NSInteger, HMCharacteristicValueHeatingCooling) {
-    HMCharacteristicValueHeatingCoolingOff = 0,
-    HMCharacteristicValueHeatingCoolingHeat,
-    HMCharacteristicValueHeatingCoolingCool,
-    HMCharacteristicValueHeatingCoolingAuto,
-} API_AVAILABLE(ios(8.0), watchos(2.0), tvos(10.0)) API_UNAVAILABLE(macos);
-
-/*!
- @enum      HMCharacteristicValueRotationDirection
-
- @constant  HMCharacteristicValueRotationDirectionClockwise             Clockwise rotation.
- @constant  HMCharacteristicValueRotationDirectionCounterClockwise      Counter-clockwise rotation.
- */
-typedef NS_ENUM(NSInteger, HMCharacteristicValueRotationDirection) {
-    HMCharacteristicValueRotationDirectionClockwise = 0,
-    HMCharacteristicValueRotationDirectionCounterClockwise,
-} API_AVAILABLE(ios(8.0), watchos(2.0), tvos(10.0)) API_UNAVAILABLE(macos);
-
-/*!
- @enum      HMCharacteristicValueTemperatureUnit
-
- @constant  HMCharacteristicValueTemperatureUnitCelsius                 Temperature unit in Celsius.
- @constant  HMCharacteristicValueTemperatureUnitFahrenheit              Temperature unit in Fahrenheit.
- */
-typedef NS_ENUM(NSInteger, HMCharacteristicValueTemperatureUnit) {
-    HMCharacteristicValueTemperatureUnitCelsius = 0,
-    HMCharacteristicValueTemperatureUnitFahrenheit,
-} API_AVAILABLE(ios(8.0), watchos(2.0), tvos(10.0)) API_UNAVAILABLE(macos);
-
-/*!
- @enum      HMCharacteristicValueLockMechanismState
-
- @constant  HMCharacteristicValueLockMechanismStateUnsecured            Lock mechanism is unsecured.
- @constant  HMCharacteristicValueLockMechanismStateSecured              Lock mechanism is secured.
- @constant  HMCharacteristicValueLockMechanismStateJammed               Lock mechanism is jammed.
- @constant  HMCharacteristicValueLockMechanismStateUnknown              Lock mechanism is unknown.
- */
-typedef NS_ENUM(NSInteger, HMCharacteristicValueLockMechanismState) {
-    HMCharacteristicValueLockMechanismStateUnsecured = 0,
-    HMCharacteristicValueLockMechanismStateSecured,
-    HMCharacteristicValueLockMechanismStateJammed,
-    HMCharacteristicValueLockMechanismStateUnknown,
-} API_AVAILABLE(ios(8.0), watchos(2.0), tvos(10.0)) API_UNAVAILABLE(macos);
-
-/*!
  @enum      HMCharacteristicValueLockMechanismLastKnownAction
 
  @constant  HMCharacteristicValueLockMechanismLastKnownActionSecuredUsingPhysicalMovementInterior       Last known action was secured using physical movement, interior.
@@ -109,7 +34,7 @@
     HMCharacteristicValueLockMechanismLastKnownActionSecuredWithAutomaticSecureTimeout,
     HMCharacteristicValueLockMechanismLastKnownActionSecuredUsingPhysicalMovement,
     HMCharacteristicValueLockMechanismLastKnownActionUnsecuredUsingPhysicalMovement,
-} API_AVAILABLE(ios(8.0), watchos(2.0), tvos(10.0)) API_UNAVAILABLE(macos);
+} API_AVAILABLE(ios(8.0), watchos(2.0), tvos(10.0), macCatalyst(14.0)) API_UNAVAILABLE(macos);
 
 
 /*!
@@ -121,7 +46,7 @@
 typedef NS_ENUM(NSInteger, HMCharacteristicValueAirParticulateSize) {
     HMCharacteristicValueAirParticulateSize2_5 = 0,
     HMCharacteristicValueAirParticulateSize10,
-} API_AVAILABLE(ios(9.0), watchos(2.0), tvos(10.0)) API_UNAVAILABLE(macos);
+} API_AVAILABLE(ios(9.0), watchos(2.0), tvos(10.0), macCatalyst(14.0)) API_UNAVAILABLE(macos);
 
 
 /*!
@@ -141,7 +66,7 @@
     HMCharacteristicValueAirQualityFair,
     HMCharacteristicValueAirQualityInferior,
     HMCharacteristicValueAirQualityPoor,
-} API_AVAILABLE(ios(9.0), watchos(2.0), tvos(10.0)) API_UNAVAILABLE(macos);
+} API_AVAILABLE(ios(9.0), watchos(2.0), tvos(10.0), macCatalyst(14.0)) API_UNAVAILABLE(macos);
 
 
 /*!
@@ -155,7 +80,7 @@
     HMCharacteristicValuePositionStateClosing = 0,
     HMCharacteristicValuePositionStateOpening,
     HMCharacteristicValuePositionStateStopped,
-} API_AVAILABLE(ios(9.0), watchos(2.0), tvos(10.0)) API_UNAVAILABLE(macos);
+} API_AVAILABLE(ios(9.0), watchos(2.0), tvos(10.0), macCatalyst(14.0)) API_UNAVAILABLE(macos);
 
 
 /*!
@@ -173,7 +98,7 @@
     HMCharacteristicValueCurrentSecuritySystemStateNightArm,
     HMCharacteristicValueCurrentSecuritySystemStateDisarmed,
     HMCharacteristicValueCurrentSecuritySystemStateTriggered,
-} API_AVAILABLE(ios(9.0), watchos(2.0), tvos(10.0)) API_UNAVAILABLE(macos);
+} API_AVAILABLE(ios(9.0), watchos(2.0), tvos(10.0), macCatalyst(14.0)) API_UNAVAILABLE(macos);
 
 
 /*!
@@ -189,18 +114,7 @@
     HMCharacteristicValueTargetSecuritySystemStateAwayArm,
     HMCharacteristicValueTargetSecuritySystemStateNightArm,
     HMCharacteristicValueTargetSecuritySystemStateDisarm,
-} API_AVAILABLE(ios(9.0), watchos(2.0), tvos(10.0)) API_UNAVAILABLE(macos);
-
-/*!
- @enum      HMCharacteristicValueBatteryStatus
-
- @constant  HMCharacteristicValueBatteryStatusNormal        Battery status is normal.
- @constant  HMCharacteristicValueBatteryStatusLow           Battery status is low.
- */
-typedef NS_ENUM(NSInteger, HMCharacteristicValueBatteryStatus) {
-    HMCharacteristicValueBatteryStatusNormal = 0,
-    HMCharacteristicValueBatteryStatusLow,
-} API_AVAILABLE(ios(10.0), watchos(3.0), tvos(10.0)) API_UNAVAILABLE(macos);
+} API_AVAILABLE(ios(9.0), watchos(2.0), tvos(10.0), macCatalyst(14.0)) API_UNAVAILABLE(macos);
 
 /*!
  @enum      HMCharacteristicValueJammedStatus
@@ -211,7 +125,7 @@
 typedef NS_ENUM(NSInteger, HMCharacteristicValueJammedStatus) {
     HMCharacteristicValueJammedStatusNone = 0,
     HMCharacteristicValueJammedStatusJammed,
-} API_AVAILABLE(ios(10.0), watchos(3.0), tvos(10.0)) API_UNAVAILABLE(macos);
+} API_AVAILABLE(ios(10.0), watchos(3.0), tvos(10.0), macCatalyst(14.0)) API_UNAVAILABLE(macos);
 
 /*!
  @enum      HMCharacteristicValueTamperStatus
@@ -222,7 +136,7 @@
 typedef NS_ENUM(NSInteger, HMCharacteristicValueTamperedStatus) {
     HMCharacteristicValueTamperedStatusNone = 0,
     HMCharacteristicValueTamperedStatusTampered,
-} API_AVAILABLE(ios(10.0), watchos(3.0), tvos(10.0)) API_UNAVAILABLE(macos);
+} API_AVAILABLE(ios(10.0), watchos(3.0), tvos(10.0), macCatalyst(14.0)) API_UNAVAILABLE(macos);
 
 /*!
  @enum      HMCharacteristicValueLeakDetectionStatus
@@ -233,32 +147,7 @@
 typedef NS_ENUM(NSInteger, HMCharacteristicValueLeakStatus) {
     HMCharacteristicValueLeakStatusNone = 0,
     HMCharacteristicValueLeakStatusDetected,
-} API_AVAILABLE(ios(10.0), watchos(3.0), tvos(10.0)) API_UNAVAILABLE(macos);
-
-/*!
- @enum      HMCharacteristicValueSmokeDetectionStatus
-
- @constant  HMCharacteristicValueSmokeDetectionStatusNone       Smoke is not detected.
- @constant  HMCharacteristicValueSmokeDetectionStatusDetected   Smoke is detected.
- */
-typedef NS_ENUM(NSInteger, HMCharacteristicValueSmokeDetectionStatus) {
-    HMCharacteristicValueSmokeDetectionStatusNone = 0,
-    HMCharacteristicValueSmokeDetectionStatusDetected,
-} API_AVAILABLE(ios(10.0), watchos(3.0), tvos(10.0)) API_UNAVAILABLE(macos);
-
-/*!
- @enum      HMCharacteristicValueChargingState
-
- @constant  HMCharacteristicValueChargingStateNone              Charging is not in progress.
- @constant  HMCharacteristicValueChargingStateInProgress        Charging is in progress.
- @constant  HMCharacteristicValueChargingStateNotChargeable     Charging is not supported.
- */
-typedef NS_ENUM(NSInteger, HMCharacteristicValueChargingState) {
-    HMCharacteristicValueChargingStateNone = 0,
-    HMCharacteristicValueChargingStateInProgress,
-    HMCharacteristicValueChargingStateNotChargeable  API_AVAILABLE(ios(10.2), watchos(3.1.1), tvos(10.1)),  
-} API_AVAILABLE(ios(10.0), watchos(3.0), tvos(10.0)) API_UNAVAILABLE(macos);
-
+} API_AVAILABLE(ios(10.0), watchos(3.0), tvos(10.0), macCatalyst(14.0)) API_UNAVAILABLE(macos);
 
 /*!
  @enum      HMCharacteristicValueContactState
@@ -269,18 +158,18 @@
 typedef NS_ENUM(NSInteger, HMCharacteristicValueContactState) {
     HMCharacteristicValueContactStateDetected = 0,
     HMCharacteristicValueContactStateNone,
-} API_AVAILABLE(ios(10.0), watchos(3.0), tvos(10.0)) API_UNAVAILABLE(macos);
+} API_AVAILABLE(ios(10.0), watchos(3.0), tvos(10.0), macCatalyst(14.0)) API_UNAVAILABLE(macos);
 
 /*!
  @enum      HMCharacteristicValueStatusFault
- 
+
  @constant  HMCharacteristicValueStatusFaultNoFault               No Fault.
  @constant  HMCharacteristicValueStatusFaultGeneralFault          General Fault.
  */
 typedef NS_ENUM(NSInteger, HMCharacteristicValueStatusFault) {
     HMCharacteristicValueStatusFaultNoFault = 0,
     HMCharacteristicValueStatusFaultGeneralFault,
-} API_AVAILABLE(ios(10.0), watchos(3.0), tvos(10.0)) API_UNAVAILABLE(macos);
+} API_AVAILABLE(ios(10.0), watchos(3.0), tvos(10.0), macCatalyst(14.0)) API_UNAVAILABLE(macos);
 
 /*!
  @enum      HMCharacteristicValueCarbonMonoxideDetectionStatus
@@ -291,7 +180,7 @@
 typedef NS_ENUM(NSInteger, HMCharacteristicValueCarbonMonoxideDetectionStatus) {
     HMCharacteristicValueCarbonMonoxideDetectionStatusNotDetected = 0,
     HMCharacteristicValueCarbonMonoxideDetectionStatusDetected,
-} API_AVAILABLE(ios(10.0), watchos(3.0), tvos(10.0)) API_UNAVAILABLE(macos);
+} API_AVAILABLE(ios(10.0), watchos(3.0), tvos(10.0), macCatalyst(14.0)) API_UNAVAILABLE(macos);
 
 /*!
  @enum      HMCharacteristicValueCarbonDioxideDetectionStatus
@@ -302,7 +191,7 @@
 typedef NS_ENUM(NSInteger, HMCharacteristicValueCarbonDioxideDetectionStatus) {
     HMCharacteristicValueCarbonDioxideDetectionStatusNotDetected = 0,
     HMCharacteristicValueCarbonDioxideDetectionStatusDetected,
-} API_AVAILABLE(ios(10.0), watchos(3.0), tvos(10.0)) API_UNAVAILABLE(macos);
+} API_AVAILABLE(ios(10.0), watchos(3.0), tvos(10.0), macCatalyst(14.0)) API_UNAVAILABLE(macos);
 
 /*!
  @enum      HMCharacteristicValueOccupancyStatus
@@ -313,7 +202,7 @@
 typedef NS_ENUM(NSInteger, HMCharacteristicValueOccupancyStatus) {
     HMCharacteristicValueOccupancyStatusNotOccupied = 0,
     HMCharacteristicValueOccupancyStatusOccupied,
-} API_AVAILABLE(ios(10.0), watchos(3.0), tvos(10.0)) API_UNAVAILABLE(macos);
+} API_AVAILABLE(ios(10.0), watchos(3.0), tvos(10.0), macCatalyst(14.0)) API_UNAVAILABLE(macos);
 
 /*!
  @enum      HMCharacteristicValueSecuritySystemAlarmType
@@ -324,19 +213,7 @@
 typedef NS_ENUM(NSInteger, HMCharacteristicValueSecuritySystemAlarmType) {
     HMCharacteristicValueSecuritySystemAlarmTypeNoAlarm = 0,
     HMCharacteristicValueSecuritySystemAlarmTypeUnknown,
-} API_AVAILABLE(ios(10.0), watchos(3.0), tvos(10.0)) API_UNAVAILABLE(macos);
-
-
-/*!
- @enum      HMCharacteristicValueLockPhysicalControlsState
-
- @constant  HMCharacteristicValueLockPhysicalControlsStateNotLocked     Physical controls not locked.
- @constant  HMCharacteristicValueLockPhysicalControlsStateLocked        Physical controls locked.
- */
-typedef NS_ENUM(NSInteger, HMCharacteristicValueLockPhysicalControlsState) {
-    HMCharacteristicValueLockPhysicalControlsStateNotLocked = 0,
-    HMCharacteristicValueLockPhysicalControlsStateLocked,
-} API_AVAILABLE(ios(10.2), watchos(3.1.1), tvos(10.1)) API_UNAVAILABLE(macos);
+} API_AVAILABLE(ios(10.0), watchos(3.0), tvos(10.0), macCatalyst(14.0)) API_UNAVAILABLE(macos);
 
 /*!
  @enum      HMCharacteristicValueCurrentAirPurifierState
@@ -349,7 +226,7 @@
     HMCharacteristicValueCurrentAirPurifierStateInactive = 0,
     HMCharacteristicValueCurrentAirPurifierStateIdle,
     HMCharacteristicValueCurrentAirPurifierStateActive,
-} API_AVAILABLE(ios(10.2), watchos(3.1.1), tvos(10.1)) API_UNAVAILABLE(macos);
+} API_AVAILABLE(ios(10.2), watchos(3.1.1), tvos(10.1), macCatalyst(14.0)) API_UNAVAILABLE(macos);
 
 /*!
  @enum      HMCharacteristicValueTargetAirPurifierState
@@ -360,7 +237,7 @@
 typedef NS_ENUM(NSInteger, HMCharacteristicValueTargetAirPurifierState) {
     HMCharacteristicValueTargetAirPurifierStateManual = 0,
     HMCharacteristicValueTargetAirPurifierStateAutomatic,
-} API_AVAILABLE(ios(10.2), watchos(3.1.1), tvos(10.1)) API_UNAVAILABLE(macos);
+} API_AVAILABLE(ios(10.2), watchos(3.1.1), tvos(10.1), macCatalyst(14.0)) API_UNAVAILABLE(macos);
 
 /*!
  @enum      HMCharacteristicValueCurrentSlatState
@@ -373,7 +250,7 @@
     HMCharacteristicValueCurrentSlatStateStationary = 0,
     HMCharacteristicValueCurrentSlatStateJammed,
     HMCharacteristicValueCurrentSlatStateOscillating,
-} API_AVAILABLE(ios(10.2), watchos(3.1.1), tvos(10.1)) API_UNAVAILABLE(macos);
+} API_AVAILABLE(ios(10.2), watchos(3.1.1), tvos(10.1), macCatalyst(14.0)) API_UNAVAILABLE(macos);
 
 /*!
  @enum      HMCharacteristicValueSlatType
@@ -384,7 +261,7 @@
 typedef NS_ENUM(NSInteger, HMCharacteristicValueSlatType) {
     HMCharacteristicValueSlatTypeHorizontal = 0,
     HMCharacteristicValueSlatTypeVertical,
-} API_AVAILABLE(ios(10.2), watchos(3.1.1), tvos(10.1)) API_UNAVAILABLE(macos);
+} API_AVAILABLE(ios(10.2), watchos(3.1.1), tvos(10.1), macCatalyst(14.0)) API_UNAVAILABLE(macos);
 
 /*!
  @enum      HMCharacteristicValueFilterChange
@@ -395,122 +272,7 @@
 typedef NS_ENUM(NSInteger, HMCharacteristicValueFilterChange) {
     HMCharacteristicValueFilterChangeNotNeeded = 0,
     HMCharacteristicValueFilterChangeNeeded,
-} API_AVAILABLE(ios(10.2), watchos(3.1.1), tvos(10.1)) API_UNAVAILABLE(macos);
-
-/*!
- @enum      HMCharacteristicValueCurrentFanState
-
- @constant  HMCharacteristicValueCurrentFanStateInactive            Inactive.
- @constant  HMCharacteristicValueCurrentFanStateIdle                Idle.
- @constant  HMCharacteristicValueCurrentFanStateActive              Active.
- */
-typedef NS_ENUM(NSInteger, HMCharacteristicValueCurrentFanState) {
-    HMCharacteristicValueCurrentFanStateInactive = 0,
-    HMCharacteristicValueCurrentFanStateIdle,
-    HMCharacteristicValueCurrentFanStateActive,
-} API_AVAILABLE(ios(10.2), watchos(3.1.1), tvos(10.1)) API_UNAVAILABLE(macos);
-
-/*!
- @enum      HMCharacteristicValueTargetFanState
-
- @constant  HMCharacteristicValueTargetFanStateManual       Fan is in manual mode.
- @constant  HMCharacteristicValueTargetFanStateAutomatic    Fan is in automatic mode.
- */
-typedef NS_ENUM(NSInteger, HMCharacteristicValueTargetFanState) {
-    HMCharacteristicValueTargetFanStateManual = 0,
-    HMCharacteristicValueTargetFanStateAutomatic,
-} API_AVAILABLE(ios(10.2), watchos(3.1.1), tvos(10.1)) API_UNAVAILABLE(macos);
-
-/*!
- @enum      HMCharacteristicValueCurrentHeaterCoolerState
-
- @constant  HMCharacteristicValueCurrentHeaterCoolerStateInactive   Inactive.
- @constant  HMCharacteristicValueCurrentHeaterCoolerStateIdle       Idle.
- @constant  HMCharacteristicValueCurrentHeaterCoolerStateHeating    Heating.
- @constant  HMCharacteristicValueCurrentHeaterCoolerStateCooling    Cooling.
- */
-typedef NS_ENUM(NSInteger, HMCharacteristicValueCurrentHeaterCoolerState) {
-    HMCharacteristicValueCurrentHeaterCoolerStateInactive = 0,
-    HMCharacteristicValueCurrentHeaterCoolerStateIdle,
-    HMCharacteristicValueCurrentHeaterCoolerStateHeating,
-    HMCharacteristicValueCurrentHeaterCoolerStateCooling,
-} API_AVAILABLE(ios(10.2), watchos(3.1.1), tvos(10.1)) API_UNAVAILABLE(macos);
-
-/*!
- @enum      HMCharacteristicValueTargetHeaterCoolerState
-
- @constant  HMCharacteristicValueTargetHeaterCoolerStateAutomatic       Automatic mode.
- @constant  HMCharacteristicValueTargetHeaterCoolerStateHeat            Heat mode.
- @constant  HMCharacteristicValueTargetHeaterCoolerStateCool            Cool mode.
- */
-typedef NS_ENUM(NSInteger, HMCharacteristicValueTargetHeaterCoolerState) {
-    HMCharacteristicValueTargetHeaterCoolerStateAutomatic = 0,
-    HMCharacteristicValueTargetHeaterCoolerStateHeat,
-    HMCharacteristicValueTargetHeaterCoolerStateCool,
-} API_AVAILABLE(ios(10.2), watchos(3.1.1), tvos(10.1)) API_UNAVAILABLE(macos);
-
-/*!
- @enum      HMCharacteristicValueCurrentHumidifierDehumidifierState
-
- @constant  HMCharacteristicValueCurrentHumidifierDehumidifierStateInactive         Inactive.
- @constant  HMCharacteristicValueCurrentHumidifierDehumidifierStateIdle             Idle.
- @constant  HMCharacteristicValueCurrentHumidifierDehumidifierStateHumidifying      Humidifying.
- @constant  HMCharacteristicValueCurrentHumidifierDehumidifierStateDehumidifying    Dehumidifying.
- */
-typedef NS_ENUM(NSInteger, HMCharacteristicValueCurrentHumidifierDehumidifierState) {
-    HMCharacteristicValueCurrentHumidifierDehumidifierStateInactive = 0,
-    HMCharacteristicValueCurrentHumidifierDehumidifierStateIdle,
-    HMCharacteristicValueCurrentHumidifierDehumidifierStateHumidifying,
-    HMCharacteristicValueCurrentHumidifierDehumidifierStateDehumidifying,
-} API_AVAILABLE(ios(10.2), watchos(3.1.1), tvos(10.1)) API_UNAVAILABLE(macos);
-
-/*!
- @enum      HMCharacteristicValueTargetHumidifierDehumidifierState
-
- @constant  HMCharacteristicValueTargetHumidifierDehumidifierStateAutomatic             Automatic mode.
- @constant  HMCharacteristicValueTargetHumidifierDehumidifierStateHumidify              Humidify mode.
- @constant  HMCharacteristicValueTargetHumidifierDehumidifierStateDehumidify            Dehumidify mode.
- */
-typedef NS_ENUM(NSInteger, HMCharacteristicValueTargetHumidifierDehumidifierState) {
-    HMCharacteristicValueTargetHumidifierDehumidifierStateAutomatic = 0,
-    HMCharacteristicValueTargetHumidifierDehumidifierStateHumidify,
-    HMCharacteristicValueTargetHumidifierDehumidifierStateDehumidify,
-} API_AVAILABLE(ios(10.2), watchos(3.1.1), tvos(10.1)) API_UNAVAILABLE(macos);
-
-/*!
- @enum      HMCharacteristicValueSwingMode
-
- @constant  HMCharacteristicValueSwingModeDisabled                  Swing mode is disabled.
- @constant  HMCharacteristicValueSwingModeEnabled                   Swing mode is enabled.
- */
-typedef NS_ENUM(NSInteger, HMCharacteristicValueSwingMode) {
-    HMCharacteristicValueSwingModeDisabled = 0,
-    HMCharacteristicValueSwingModeEnabled,
-} API_AVAILABLE(ios(10.2), watchos(3.1.1), tvos(10.1)) API_UNAVAILABLE(macos);
-
-/*!
- @enum      HMCharacteristicValueActivationState
-
- @constant  HMCharacteristicValueActivationStateInactive            Service is inactive.
- @constant  HMCharacteristicValueActivationStateActive              Service is active.
- */
-typedef NS_ENUM(NSInteger, HMCharacteristicValueActivationState) {
-    HMCharacteristicValueActivationStateInactive = 0,
-    HMCharacteristicValueActivationStateActive,
-} API_AVAILABLE(ios(10.2), watchos(3.1.1), tvos(10.1)) API_UNAVAILABLE(macos);
-
-/*!
- @enum      HMCharacteristicValueInputEvent
-
- @constant  HMCharacteristicValueInputEventSinglePress              Single tap or press.
- @constant  HMCharacteristicValueInputEventDoublePress              Double tap or press.
- @constant  HMCharacteristicValueInputEventLongPress                Long press.
- */
-typedef NS_ENUM(NSInteger, HMCharacteristicValueInputEvent) {
-    HMCharacteristicValueInputEventSinglePress = 0,
-    HMCharacteristicValueInputEventDoublePress,
-    HMCharacteristicValueInputEventLongPress,
-} API_AVAILABLE(ios(10.3), watchos(3.2), tvos(10.2)) API_UNAVAILABLE(macos);
+} API_AVAILABLE(ios(10.2), watchos(3.1.1), tvos(10.1), macCatalyst(14.0)) API_UNAVAILABLE(macos);
 
 /*!
  @enum      HMCharacteristicValueLabelNamespace
@@ -521,11 +283,11 @@
 typedef NS_ENUM(NSInteger, HMCharacteristicValueLabelNamespace) {
     HMCharacteristicValueLabelNamespaceDot = 0,
     HMCharacteristicValueLabelNamespaceNumeral,
-} API_AVAILABLE(ios(10.3), watchos(3.2), tvos(10.2)) API_UNAVAILABLE(macos);
+} API_AVAILABLE(ios(10.3), watchos(3.2), tvos(10.2), macCatalyst(14.0)) API_UNAVAILABLE(macos);
 
 /*!
  @enum      HMCharacteristicValueProgramMode
- 
+
  @constant  HMCharacteristicValueProgramModeNotScheduled                No programs scheduled.
  @constant  HMCharacteristicValueProgramModeScheduled                   Program scheduled.
  @constant  HMCharacteristicValueProgramModeScheduleOverriddenToManual  Schedule currently overridden to manual mode.
@@ -534,22 +296,22 @@
     HMCharacteristicValueProgramModeNotScheduled = 0,
     HMCharacteristicValueProgramModeScheduled,
     HMCharacteristicValueProgramModeScheduleOverriddenToManual,
-} API_AVAILABLE(ios(11.2), watchos(4.2), tvos(11.2)) API_UNAVAILABLE(macos);
+} API_AVAILABLE(ios(11.2), watchos(4.2), tvos(11.2), macCatalyst(14.0)) API_UNAVAILABLE(macos);
 
 /*!
  @enum      HMCharacteristicValueUsageState
- 
+
  @constant  HMCharacteristicValueUsageStateNotInUse        Not in use.
  @constant  HMCharacteristicValueUsageStateInUse           Currently in use.
  */
 typedef NS_ENUM(NSInteger, HMCharacteristicValueUsageState) {
     HMCharacteristicValueUsageStateNotInUse = 0,
     HMCharacteristicValueUsageStateInUse,
-} API_AVAILABLE(ios(11.2), watchos(4.2), tvos(11.2)) API_UNAVAILABLE(macos);
+} API_AVAILABLE(ios(11.2), watchos(4.2), tvos(11.2), macCatalyst(14.0)) API_UNAVAILABLE(macos);
 
 /*!
  @enum      HMCharacteristicValueValveType
- 
+
  @constant  HMCharacteristicValueValveTypeGenericValve    Generic Valve.
  @constant  HMCharacteristicValueValveTypeIrrigation      Irrigation.
  @constant  HMCharacteristicValueValveTypeShowerHead      Shower Head.
@@ -560,15 +322,282 @@
     HMCharacteristicValueValveTypeIrrigation,
     HMCharacteristicValueValveTypeShowerHead,
     HMCharacteristicValueValveTypeWaterFaucet,
-} API_AVAILABLE(ios(11.2), watchos(4.2), tvos(11.2)) API_UNAVAILABLE(macos);
+} API_AVAILABLE(ios(11.2), watchos(4.2), tvos(11.2), macCatalyst(14.0)) API_UNAVAILABLE(macos);
+
+
+/*!
+ @enum      HMCharacteristicValueDoorState
+
+ @constant  HMCharacteristicValueDoorStateOpen     The door is fully open.
+ @constant  HMCharacteristicValueDoorStateClosed   The door is fully closed.
+ @constant  HMCharacteristicValueDoorStateOpening  The door is actively opening.
+ @constant  HMCharacteristicValueDoorStateClosing  The door is actively closing.
+ @constant  HMCharacteristicValueDoorStateStopped  The door is not moving, and it is not fully open nor fully closed.
+*/
+typedef NS_ENUM(NSInteger, HMCharacteristicValueDoorState) {
+    HMCharacteristicValueDoorStateOpen = 0,
+    HMCharacteristicValueDoorStateClosed = 1,
+    HMCharacteristicValueDoorStateOpening = 2,
+    HMCharacteristicValueDoorStateClosing = 3,
+    HMCharacteristicValueDoorStateStopped = 4,
+} API_AVAILABLE(ios(8.0), watchos(2.0), tvos(10.0), macCatalyst(14.0)) API_UNAVAILABLE(macos);
+
+/*!
+ @enum      HMCharacteristicValueCurrentHeatingCooling
+
+ @constant  HMCharacteristicValueCurrentHeatingCoolingOff   Off.
+ @constant  HMCharacteristicValueCurrentHeatingCoolingHeat  The Heater is currently on.
+ @constant  HMCharacteristicValueCurrentHeatingCoolingCool  Cooler is currently on.
+*/
+typedef NS_ENUM(NSInteger, HMCharacteristicValueCurrentHeatingCooling) {
+    HMCharacteristicValueCurrentHeatingCoolingOff = 0,
+    HMCharacteristicValueCurrentHeatingCoolingHeat = 1,
+    HMCharacteristicValueCurrentHeatingCoolingCool = 2,
+} API_AVAILABLE(ios(8.0), watchos(2.0), tvos(10.0), macCatalyst(14.0)) API_UNAVAILABLE(macos);
+
+/*!
+ @enum      HMCharacteristicValueLockMechanismState
+
+ @constant  HMCharacteristicValueLockMechanismStateUnsecured  Unsecured.
+ @constant  HMCharacteristicValueLockMechanismStateSecured    Secured.
+ @constant  HMCharacteristicValueLockMechanismStateJammed     Jammed.
+ @constant  HMCharacteristicValueLockMechanismStateUnknown    Unknown.
+*/
+typedef NS_ENUM(NSInteger, HMCharacteristicValueLockMechanismState) {
+    HMCharacteristicValueLockMechanismStateUnsecured = 0,
+    HMCharacteristicValueLockMechanismStateSecured = 1,
+    HMCharacteristicValueLockMechanismStateJammed = 2,
+    HMCharacteristicValueLockMechanismStateUnknown = 3,
+} API_AVAILABLE(ios(8.0), watchos(2.0), tvos(10.0), macCatalyst(14.0)) API_UNAVAILABLE(macos);
+
+/*!
+ @enum      HMCharacteristicValueTargetLockMechanismState
+
+ @constant  HMCharacteristicValueTargetLockMechanismStateUnsecured  Unsecured.
+ @constant  HMCharacteristicValueTargetLockMechanismStateSecured    Secured.
+*/
+typedef NS_ENUM(NSInteger, HMCharacteristicValueTargetLockMechanismState) {
+    HMCharacteristicValueTargetLockMechanismStateUnsecured = 0,
+    HMCharacteristicValueTargetLockMechanismStateSecured = 1,
+} API_AVAILABLE(ios(8.0), watchos(2.0), tvos(10.0), macCatalyst(14.0)) API_UNAVAILABLE(macos);
+
+/*!
+ @enum      HMCharacteristicValueRotationDirection
+
+ @constant  HMCharacteristicValueRotationDirectionClockwise         Clockwise.
+ @constant  HMCharacteristicValueRotationDirectionCounterClockwise  Counter-clockwise.
+*/
+typedef NS_ENUM(NSInteger, HMCharacteristicValueRotationDirection) {
+    HMCharacteristicValueRotationDirectionClockwise = 0,
+    HMCharacteristicValueRotationDirectionCounterClockwise = 1,
+} API_AVAILABLE(ios(8.0), watchos(2.0), tvos(10.0), macCatalyst(14.0)) API_UNAVAILABLE(macos);
+
+/*!
+ @enum      HMCharacteristicValueTargetDoorState
+
+ @constant  HMCharacteristicValueTargetDoorStateOpen    Open.
+ @constant  HMCharacteristicValueTargetDoorStateClosed  Closed.
+*/
+typedef NS_ENUM(NSInteger, HMCharacteristicValueTargetDoorState) {
+    HMCharacteristicValueTargetDoorStateOpen = 0,
+    HMCharacteristicValueTargetDoorStateClosed = 1,
+} API_AVAILABLE(ios(8.0), watchos(2.0), tvos(10.0), macCatalyst(14.0)) API_UNAVAILABLE(macos);
+
+/*!
+ @enum      HMCharacteristicValueHeatingCooling
+
+ @constant  HMCharacteristicValueHeatingCoolingOff   Off.
+ @constant  HMCharacteristicValueHeatingCoolingHeat  If the current temperature is below the target temperature then turn on heating.
+ @constant  HMCharacteristicValueHeatingCoolingCool  If the current temperature is above the target temperature then turn on cooling.
+ @constant  HMCharacteristicValueHeatingCoolingAuto  Turn on heating or cooling to maintain temperature within the heating and cooling threshold of the target temperature.
+*/
+typedef NS_ENUM(NSInteger, HMCharacteristicValueHeatingCooling) {
+    HMCharacteristicValueHeatingCoolingOff = 0,
+    HMCharacteristicValueHeatingCoolingHeat = 1,
+    HMCharacteristicValueHeatingCoolingCool = 2,
+    HMCharacteristicValueHeatingCoolingAuto = 3,
+} API_AVAILABLE(ios(8.0), watchos(2.0), tvos(10.0), macCatalyst(14.0)) API_UNAVAILABLE(macos);
+
+/*!
+ @enum      HMCharacteristicValueTemperatureUnit
+
+ @constant  HMCharacteristicValueTemperatureUnitCelsius     Celsius.
+ @constant  HMCharacteristicValueTemperatureUnitFahrenheit  Fahrenheit.
+*/
+typedef NS_ENUM(NSInteger, HMCharacteristicValueTemperatureUnit) {
+    HMCharacteristicValueTemperatureUnitCelsius = 0,
+    HMCharacteristicValueTemperatureUnitFahrenheit = 1,
+} API_AVAILABLE(ios(8.0), watchos(2.0), tvos(10.0), macCatalyst(14.0)) API_UNAVAILABLE(macos);
+
+/*!
+ @enum      HMCharacteristicValueInputEvent
+
+ @constant  HMCharacteristicValueInputEventSinglePress  Single tap or press.
+ @constant  HMCharacteristicValueInputEventDoublePress  Double tap or press.
+ @constant  HMCharacteristicValueInputEventLongPress    Long Press.
+*/
+typedef NS_ENUM(NSInteger, HMCharacteristicValueInputEvent) {
+    HMCharacteristicValueInputEventSinglePress = 0,
+    HMCharacteristicValueInputEventDoublePress = 1,
+    HMCharacteristicValueInputEventLongPress = 2,
+} API_AVAILABLE(ios(10.3), watchos(3.2), tvos(10.2), macCatalyst(14.0)) API_UNAVAILABLE(macos);
+
+/*!
+ @enum      HMCharacteristicValueSmokeDetectionStatus
+
+ @constant  HMCharacteristicValueSmokeDetectionStatusNone      Smoke is not detected.
+ @constant  HMCharacteristicValueSmokeDetectionStatusDetected  Smoke is detected.
+*/
+typedef NS_ENUM(NSInteger, HMCharacteristicValueSmokeDetectionStatus) {
+    HMCharacteristicValueSmokeDetectionStatusNone = 0,
+    HMCharacteristicValueSmokeDetectionStatusDetected = 1,
+} API_AVAILABLE(ios(10.0), watchos(3.0), tvos(10.0)) API_UNAVAILABLE(macos);
+
+/*!
+ @enum      HMCharacteristicValueBatteryStatus
+
+ @constant  HMCharacteristicValueBatteryStatusNormal  Battery level is normal.
+ @constant  HMCharacteristicValueBatteryStatusLow     Battery level is low.
+*/
+typedef NS_ENUM(NSInteger, HMCharacteristicValueBatteryStatus) {
+    HMCharacteristicValueBatteryStatusNormal = 0,
+    HMCharacteristicValueBatteryStatusLow = 1,
+} API_AVAILABLE(ios(10.0), watchos(3.0), tvos(10.0), macCatalyst(14.0)) API_UNAVAILABLE(macos);
+
+/*!
+ @enum      HMCharacteristicValueChargingState
+
+ @constant  HMCharacteristicValueChargingStateNone           Not Charging.
+ @constant  HMCharacteristicValueChargingStateInProgress     Charging.
+ @constant  HMCharacteristicValueChargingStateNotChargeable  Not Chargeable.
+*/
+typedef NS_ENUM(NSInteger, HMCharacteristicValueChargingState) {
+    HMCharacteristicValueChargingStateNone = 0,
+    HMCharacteristicValueChargingStateInProgress = 1,
+    HMCharacteristicValueChargingStateNotChargeable = 2,
+} API_AVAILABLE(ios(10.0), watchos(3.0), tvos(10.0), macCatalyst(14.0)) API_UNAVAILABLE(macos);
+
+/*!
+ @enum      HMCharacteristicValueLockPhysicalControlsState
+
+ @constant  HMCharacteristicValueLockPhysicalControlsStateNotLocked  Physical controls not locked.
+ @constant  HMCharacteristicValueLockPhysicalControlsStateLocked     Physical controls locked.
+*/
+typedef NS_ENUM(NSInteger, HMCharacteristicValueLockPhysicalControlsState) {
+    HMCharacteristicValueLockPhysicalControlsStateNotLocked = 0,
+    HMCharacteristicValueLockPhysicalControlsStateLocked = 1,
+} API_AVAILABLE(ios(10.2), watchos(3.1.1), tvos(10.1), macCatalyst(14.0)) API_UNAVAILABLE(macos);
+
+/*!
+ @enum      HMCharacteristicValueCurrentFanState
+
+ @constant  HMCharacteristicValueCurrentFanStateInactive  Inactive.
+ @constant  HMCharacteristicValueCurrentFanStateIdle      Idle.
+ @constant  HMCharacteristicValueCurrentFanStateActive    Blowing Air.
+*/
+typedef NS_ENUM(NSInteger, HMCharacteristicValueCurrentFanState) {
+    HMCharacteristicValueCurrentFanStateInactive = 0,
+    HMCharacteristicValueCurrentFanStateIdle = 1,
+    HMCharacteristicValueCurrentFanStateActive = 2,
+} API_AVAILABLE(ios(10.2), watchos(3.1.1), tvos(10.1), macCatalyst(14.0)) API_UNAVAILABLE(macos);
+
+/*!
+ @enum      HMCharacteristicValueActivationState
+
+ @constant  HMCharacteristicValueActivationStateInactive  Inactive.
+ @constant  HMCharacteristicValueActivationStateActive    Active.
+*/
+typedef NS_ENUM(NSInteger, HMCharacteristicValueActivationState) {
+    HMCharacteristicValueActivationStateInactive = 0,
+    HMCharacteristicValueActivationStateActive = 1,
+} API_AVAILABLE(ios(10.2), watchos(3.1.1), tvos(10.1), macCatalyst(14.0)) API_UNAVAILABLE(macos);
+
+/*!
+ @enum      HMCharacteristicValueCurrentHeaterCoolerState
+
+ @constant  HMCharacteristicValueCurrentHeaterCoolerStateInactive  Inactive.
+ @constant  HMCharacteristicValueCurrentHeaterCoolerStateIdle      Idle.
+ @constant  HMCharacteristicValueCurrentHeaterCoolerStateHeating   Heating.
+ @constant  HMCharacteristicValueCurrentHeaterCoolerStateCooling   Cooling.
+*/
+typedef NS_ENUM(NSInteger, HMCharacteristicValueCurrentHeaterCoolerState) {
+    HMCharacteristicValueCurrentHeaterCoolerStateInactive = 0,
+    HMCharacteristicValueCurrentHeaterCoolerStateIdle = 1,
+    HMCharacteristicValueCurrentHeaterCoolerStateHeating = 2,
+    HMCharacteristicValueCurrentHeaterCoolerStateCooling = 3,
+} API_AVAILABLE(ios(10.2), watchos(3.1.1), tvos(10.1), macCatalyst(14.0)) API_UNAVAILABLE(macos);
+
+/*!
+ @enum      HMCharacteristicValueTargetHeaterCoolerState
+
+ @constant  HMCharacteristicValueTargetHeaterCoolerStateAutomatic  Heat or Cool.
+ @constant  HMCharacteristicValueTargetHeaterCoolerStateHeat       Heat.
+ @constant  HMCharacteristicValueTargetHeaterCoolerStateCool       Cool.
+*/
+typedef NS_ENUM(NSInteger, HMCharacteristicValueTargetHeaterCoolerState) {
+    HMCharacteristicValueTargetHeaterCoolerStateAutomatic = 0,
+    HMCharacteristicValueTargetHeaterCoolerStateHeat = 1,
+    HMCharacteristicValueTargetHeaterCoolerStateCool = 2,
+} API_AVAILABLE(ios(10.2), watchos(3.1.1), tvos(10.1), macCatalyst(14.0)) API_UNAVAILABLE(macos);
+
+/*!
+ @enum      HMCharacteristicValueCurrentHumidifierDehumidifierState
+
+ @constant  HMCharacteristicValueCurrentHumidifierDehumidifierStateInactive       Inactive.
+ @constant  HMCharacteristicValueCurrentHumidifierDehumidifierStateIdle           Idle.
+ @constant  HMCharacteristicValueCurrentHumidifierDehumidifierStateHumidifying    Humidifying.
+ @constant  HMCharacteristicValueCurrentHumidifierDehumidifierStateDehumidifying  Dehumidifying.
+*/
+typedef NS_ENUM(NSInteger, HMCharacteristicValueCurrentHumidifierDehumidifierState) {
+    HMCharacteristicValueCurrentHumidifierDehumidifierStateInactive = 0,
+    HMCharacteristicValueCurrentHumidifierDehumidifierStateIdle = 1,
+    HMCharacteristicValueCurrentHumidifierDehumidifierStateHumidifying = 2,
+    HMCharacteristicValueCurrentHumidifierDehumidifierStateDehumidifying = 3,
+} API_AVAILABLE(ios(10.2), watchos(3.1.1), tvos(10.1), macCatalyst(14.0)) API_UNAVAILABLE(macos);
+
+/*!
+ @enum      HMCharacteristicValueTargetHumidifierDehumidifierState
+
+ @constant  HMCharacteristicValueTargetHumidifierDehumidifierStateAutomatic   Humidifier or Dehumidifier.
+ @constant  HMCharacteristicValueTargetHumidifierDehumidifierStateHumidify    Humidifier.
+ @constant  HMCharacteristicValueTargetHumidifierDehumidifierStateDehumidify  Dehumidifier.
+*/
+typedef NS_ENUM(NSInteger, HMCharacteristicValueTargetHumidifierDehumidifierState) {
+    HMCharacteristicValueTargetHumidifierDehumidifierStateAutomatic = 0,
+    HMCharacteristicValueTargetHumidifierDehumidifierStateHumidify = 1,
+    HMCharacteristicValueTargetHumidifierDehumidifierStateDehumidify = 2,
+} API_AVAILABLE(ios(10.2), watchos(3.1.1), tvos(10.1), macCatalyst(14.0)) API_UNAVAILABLE(macos);
+
+/*!
+ @enum      HMCharacteristicValueSwingMode
+
+ @constant  HMCharacteristicValueSwingModeDisabled  Swing mode is disabled.
+ @constant  HMCharacteristicValueSwingModeEnabled   Swing mode is enabled.
+*/
+typedef NS_ENUM(NSInteger, HMCharacteristicValueSwingMode) {
+    HMCharacteristicValueSwingModeDisabled = 0,
+    HMCharacteristicValueSwingModeEnabled = 1,
+} API_AVAILABLE(ios(10.2), watchos(3.1.1), tvos(10.1), macCatalyst(14.0)) API_UNAVAILABLE(macos);
+
+/*!
+ @enum      HMCharacteristicValueTargetFanState
+
+ @constant  HMCharacteristicValueTargetFanStateManual     Manual.
+ @constant  HMCharacteristicValueTargetFanStateAutomatic  Automatic.
+*/
+typedef NS_ENUM(NSInteger, HMCharacteristicValueTargetFanState) {
+    HMCharacteristicValueTargetFanStateManual = 0,
+    HMCharacteristicValueTargetFanStateAutomatic = 1,
+} API_AVAILABLE(ios(10.2), watchos(3.1.1), tvos(10.1), macCatalyst(14.0)) API_UNAVAILABLE(macos);
 
 /*!
  @enum      HMCharacteristicValueConfigurationState
- 
- @constant  HMCharacteristicValueConfigurationStateNotConfigured   Not Configured.
- @constant  HMCharacteristicValueConfigurationStateConfigured      Configured.
- */
+
+ @constant  HMCharacteristicValueConfigurationStateNotConfigured  Not Configured.
+ @constant  HMCharacteristicValueConfigurationStateConfigured     Configured.
+*/
 typedef NS_ENUM(NSInteger, HMCharacteristicValueConfigurationState) {
     HMCharacteristicValueConfigurationStateNotConfigured = 0,
-    HMCharacteristicValueConfigurationStateConfigured,
-} API_AVAILABLE(ios(11.2), watchos(4.2), tvos(11.2)) API_UNAVAILABLE(macos);
+    HMCharacteristicValueConfigurationStateConfigured = 1,
+} API_AVAILABLE(ios(11.2), watchos(4.2), tvos(11.2), macCatalyst(14.0)) API_UNAVAILABLE(macos);
+
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMCharacteristicEvent.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMCharacteristicEvent.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMCharacteristicEvent.h	2020-03-06 13:48:35.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMCharacteristicEvent.h	2020-06-18 10:47:26.000000000 -0400
@@ -17,7 +17,7 @@
  * @brief This class represents an event that is evaluated based on the value of a characteristic
  *        set to a particular value.
  */
-HM_EXTERN API_AVAILABLE(ios(9.0), watchos(2.0), tvos(10.0)) API_UNAVAILABLE(macos)
+HM_EXTERN API_AVAILABLE(ios(9.0), watchos(2.0), tvos(10.0), macCatalyst(14.0)) API_UNAVAILABLE(macos)
 @interface HMCharacteristicEvent<TriggerValueType : id<NSCopying>> : HMEvent <NSCopying, NSMutableCopying>
 
 - (instancetype)init NS_UNAVAILABLE;
@@ -67,7 +67,7 @@
  * @brief This class represents an event that is evaluated based on the value of a characteristic
  *        set to a particular value.
  */
-HM_EXTERN API_AVAILABLE(ios(11.0), watchos(4.0), tvos(11.0)) API_UNAVAILABLE(macos)
+HM_EXTERN API_AVAILABLE(ios(11.0), watchos(4.0), tvos(11.0), macCatalyst(14.0)) API_UNAVAILABLE(macos)
 @interface HMMutableCharacteristicEvent<TriggerValueType : id<NSCopying>> : HMCharacteristicEvent
 
 - (instancetype)init NS_UNAVAILABLE;
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMCharacteristicMetadata.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMCharacteristicMetadata.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMCharacteristicMetadata.h	2020-05-02 22:38:10.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMCharacteristicMetadata.h	2020-06-18 10:55:54.000000000 -0400
@@ -15,7 +15,7 @@
  *		  further information about a characteristic’s value, which can be used
  * 		  for presentation purposes.
  */
-HM_EXTERN API_AVAILABLE(ios(8.0), watchos(2.0), tvos(10.0)) API_UNAVAILABLE(macos)
+HM_EXTERN API_AVAILABLE(ios(8.0), watchos(2.0), tvos(10.0), macCatalyst(14.0)) API_UNAVAILABLE(macos)
 @interface HMCharacteristicMetadata : NSObject
 
 /*!
@@ -69,84 +69,84 @@
  *
  * @discussion The value is an NSNumber containing the boolean value.
  */
-HM_EXTERN NSString * const HMCharacteristicMetadataFormatBool API_AVAILABLE(ios(8.0), watchos(2.0), tvos(10.0)) API_UNAVAILABLE(macos);
+HM_EXTERN NSString * const HMCharacteristicMetadataFormatBool API_AVAILABLE(ios(8.0), watchos(2.0), tvos(10.0), macCatalyst(14.0)) API_UNAVAILABLE(macos);
 
 /*!
  * @brief Describes that the value format is an integer.
  *
  * @discussion The value is an NSNumber containing a signed 32-bit integer with a range [-2147483648, 2147483647].
  */
-HM_EXTERN NSString * const HMCharacteristicMetadataFormatInt API_AVAILABLE(ios(8.0), watchos(2.0), tvos(10.0)) API_UNAVAILABLE(macos);
+HM_EXTERN NSString * const HMCharacteristicMetadataFormatInt API_AVAILABLE(ios(8.0), watchos(2.0), tvos(10.0), macCatalyst(14.0)) API_UNAVAILABLE(macos);
 
 /*!
  * @brief Describes that the value format is a float.
  *
  * @discussion The value is an NSNumber containing a 32-bit float.
  */
-HM_EXTERN NSString * const HMCharacteristicMetadataFormatFloat API_AVAILABLE(ios(8.0), watchos(2.0), tvos(10.0)) API_UNAVAILABLE(macos);
+HM_EXTERN NSString * const HMCharacteristicMetadataFormatFloat API_AVAILABLE(ios(8.0), watchos(2.0), tvos(10.0), macCatalyst(14.0)) API_UNAVAILABLE(macos);
 
 /*!
  * @brief Describes that the value format is a string.
  *
  * @discussion The value is an NSString.
  */
-HM_EXTERN NSString * const HMCharacteristicMetadataFormatString API_AVAILABLE(ios(8.0), watchos(2.0), tvos(10.0)) API_UNAVAILABLE(macos);
+HM_EXTERN NSString * const HMCharacteristicMetadataFormatString API_AVAILABLE(ios(8.0), watchos(2.0), tvos(10.0), macCatalyst(14.0)) API_UNAVAILABLE(macos);
 
 /*!
  * @brief Describes that the value format is an array.
  *
  * @discussion The value is an NSArray.
  */
-HM_EXTERN NSString * const HMCharacteristicMetadataFormatArray API_AVAILABLE(ios(8.0), watchos(2.0), tvos(10.0)) API_UNAVAILABLE(macos);
+HM_EXTERN NSString * const HMCharacteristicMetadataFormatArray API_AVAILABLE(ios(8.0), watchos(2.0), tvos(10.0), macCatalyst(14.0)) API_UNAVAILABLE(macos);
 
 /*!
  * @brief Describes that the value format is a dictionary.
  *
  * @discussion The value is an NSDictionary.
  */
-HM_EXTERN NSString * const HMCharacteristicMetadataFormatDictionary API_AVAILABLE(ios(8.0), watchos(2.0), tvos(10.0)) API_UNAVAILABLE(macos);
+HM_EXTERN NSString * const HMCharacteristicMetadataFormatDictionary API_AVAILABLE(ios(8.0), watchos(2.0), tvos(10.0), macCatalyst(14.0)) API_UNAVAILABLE(macos);
 
 /*!
  * @brief Describes that the value format is an unsigned 8-bit integer.
  *
  * @discussion The value is an NSNumber containing an unsigned 8-bit integer with a range [0, 255].
  */
-HM_EXTERN NSString * const HMCharacteristicMetadataFormatUInt8 API_AVAILABLE(ios(8.0), watchos(2.0), tvos(10.0)) API_UNAVAILABLE(macos);
+HM_EXTERN NSString * const HMCharacteristicMetadataFormatUInt8 API_AVAILABLE(ios(8.0), watchos(2.0), tvos(10.0), macCatalyst(14.0)) API_UNAVAILABLE(macos);
 
 /*!
  * @brief Describes that the value format is an unsigned 16-bit integer.
  *
  * @discussion The value is an NSNumber containing an unsigned 16-bit integer with a range [0, 65535].
  */
-HM_EXTERN NSString * const HMCharacteristicMetadataFormatUInt16 API_AVAILABLE(ios(8.0), watchos(2.0), tvos(10.0)) API_UNAVAILABLE(macos);
+HM_EXTERN NSString * const HMCharacteristicMetadataFormatUInt16 API_AVAILABLE(ios(8.0), watchos(2.0), tvos(10.0), macCatalyst(14.0)) API_UNAVAILABLE(macos);
 
 /*!
  * @brief Describes that the value format is an unsigned 32-bit integer.
  *
  * @discussion The value is an NSNumber containing an unsigned 32-bit integer with a range [0, 4294967295].
  */
-HM_EXTERN NSString * const HMCharacteristicMetadataFormatUInt32 API_AVAILABLE(ios(8.0), watchos(2.0), tvos(10.0)) API_UNAVAILABLE(macos);
+HM_EXTERN NSString * const HMCharacteristicMetadataFormatUInt32 API_AVAILABLE(ios(8.0), watchos(2.0), tvos(10.0), macCatalyst(14.0)) API_UNAVAILABLE(macos);
 
 /*!
  * @brief Describes that the value format is an unsigned 64-bit integer.
  *
  * @discussion The value is an NSNumber containing an unsigned 64-bit integer with a range [0, 18446744073709551615].
  */
-HM_EXTERN NSString * const HMCharacteristicMetadataFormatUInt64 API_AVAILABLE(ios(8.0), watchos(2.0), tvos(10.0)) API_UNAVAILABLE(macos);
+HM_EXTERN NSString * const HMCharacteristicMetadataFormatUInt64 API_AVAILABLE(ios(8.0), watchos(2.0), tvos(10.0), macCatalyst(14.0)) API_UNAVAILABLE(macos);
 
 /*!
  * @brief Describes that the value format is a data blob.
  *
  * @discussion The value is an NSData containing the bytes of data.
  */
-HM_EXTERN NSString * const HMCharacteristicMetadataFormatData API_AVAILABLE(ios(8.0), watchos(2.0), tvos(10.0)) API_UNAVAILABLE(macos);
+HM_EXTERN NSString * const HMCharacteristicMetadataFormatData API_AVAILABLE(ios(8.0), watchos(2.0), tvos(10.0), macCatalyst(14.0)) API_UNAVAILABLE(macos);
 
 /*!
  * @brief Describes that the value format is a TLV8.
  *
  * @discussion The value is an NSData containing a set of one or more TLV8's, which are packed type-length-value items with an 8-bit type, 8-bit length, and N-byte value.
  */
-HM_EXTERN NSString * const HMCharacteristicMetadataFormatTLV8 API_AVAILABLE(ios(8.0), watchos(2.0), tvos(10.0)) API_UNAVAILABLE(macos);
+HM_EXTERN NSString * const HMCharacteristicMetadataFormatTLV8 API_AVAILABLE(ios(8.0), watchos(2.0), tvos(10.0), macCatalyst(14.0)) API_UNAVAILABLE(macos);
 
 
 /*!
@@ -156,42 +156,42 @@
 /*!
  * @brief Describes that the unit of the characteristic is in Celsius.
  */
-HM_EXTERN NSString * const HMCharacteristicMetadataUnitsCelsius API_AVAILABLE(ios(8.0), watchos(2.0), tvos(10.0)) API_UNAVAILABLE(macos);
+HM_EXTERN NSString * const HMCharacteristicMetadataUnitsCelsius API_AVAILABLE(ios(8.0), watchos(2.0), tvos(10.0), macCatalyst(14.0)) API_UNAVAILABLE(macos);
 
 /*!
  * @brief Describes that the unit of the characteristic is in Fahrenheit.
  */
-HM_EXTERN NSString * const HMCharacteristicMetadataUnitsFahrenheit API_AVAILABLE(ios(8.0), watchos(2.0), tvos(10.0)) API_UNAVAILABLE(macos);
+HM_EXTERN NSString * const HMCharacteristicMetadataUnitsFahrenheit API_AVAILABLE(ios(8.0), watchos(2.0), tvos(10.0), macCatalyst(14.0)) API_UNAVAILABLE(macos);
 
 /*!
  * @brief Describes that the unit of the characteristic is a percentage.
  */
-HM_EXTERN NSString * const HMCharacteristicMetadataUnitsPercentage API_AVAILABLE(ios(8.0), watchos(2.0), tvos(10.0)) API_UNAVAILABLE(macos);
+HM_EXTERN NSString * const HMCharacteristicMetadataUnitsPercentage API_AVAILABLE(ios(8.0), watchos(2.0), tvos(10.0), macCatalyst(14.0)) API_UNAVAILABLE(macos);
 
 /*!
  * @brief Describes that the unit of the characteristic is arc degree.
  */
-HM_EXTERN NSString * const HMCharacteristicMetadataUnitsArcDegree API_AVAILABLE(ios(8.0), watchos(2.0), tvos(10.0)) API_UNAVAILABLE(macos);
+HM_EXTERN NSString * const HMCharacteristicMetadataUnitsArcDegree API_AVAILABLE(ios(8.0), watchos(2.0), tvos(10.0), macCatalyst(14.0)) API_UNAVAILABLE(macos);
 
 /*!
  * @brief Describes that the unit of the characteristic is seconds.
  */
-HM_EXTERN NSString * const HMCharacteristicMetadataUnitsSeconds API_AVAILABLE(ios(8.3), watchos(2.0), tvos(10.0)) API_UNAVAILABLE(macos);
+HM_EXTERN NSString * const HMCharacteristicMetadataUnitsSeconds API_AVAILABLE(ios(8.3), watchos(2.0), tvos(10.0), macCatalyst(14.0)) API_UNAVAILABLE(macos);
 
 /*!
  * @brief Describes that the unit of the characteristic is Lux (illuminance).
  */
-HM_EXTERN NSString * const HMCharacteristicMetadataUnitsLux API_AVAILABLE(ios(9.3), watchos(2.2), tvos(10.0)) API_UNAVAILABLE(macos);
+HM_EXTERN NSString * const HMCharacteristicMetadataUnitsLux API_AVAILABLE(ios(9.3), watchos(2.2), tvos(10.0), macCatalyst(14.0)) API_UNAVAILABLE(macos);
 
 /*!
  * @brief Describes that the unit of the characteristic is parts per million.
  */
-HM_EXTERN NSString * const HMCharacteristicMetadataUnitsPartsPerMillion API_AVAILABLE(ios(10.0), watchos(3.0), tvos(10.0)) API_UNAVAILABLE(macos);
+HM_EXTERN NSString * const HMCharacteristicMetadataUnitsPartsPerMillion API_AVAILABLE(ios(10.0), watchos(3.0), tvos(10.0), macCatalyst(14.0)) API_UNAVAILABLE(macos);
 
 /*!
  * @brief Describes that the unit of the characteristic is micrograms per cubic meter.
  */
-HM_EXTERN NSString * const HMCharacteristicMetadataUnitsMicrogramsPerCubicMeter API_AVAILABLE(ios(10.0), watchos(3.0), tvos(10.0)) API_UNAVAILABLE(macos);
+HM_EXTERN NSString * const HMCharacteristicMetadataUnitsMicrogramsPerCubicMeter API_AVAILABLE(ios(10.0), watchos(3.0), tvos(10.0), macCatalyst(14.0)) API_UNAVAILABLE(macos);
 
 
 NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMCharacteristicThresholdRangeEvent.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMCharacteristicThresholdRangeEvent.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMCharacteristicThresholdRangeEvent.h	2020-03-06 13:48:36.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMCharacteristicThresholdRangeEvent.h	2020-06-18 10:47:26.000000000 -0400
@@ -18,7 +18,7 @@
  * @brief This class represents an event when a characteristic's value falls within the specified 
  * number range.
  */
-HM_EXTERN API_AVAILABLE(ios(11.0), watchos(4.0), tvos(11.0)) API_UNAVAILABLE(macos)
+HM_EXTERN API_AVAILABLE(ios(11.0), watchos(4.0), tvos(11.0), macCatalyst(14.0)) API_UNAVAILABLE(macos)
 @interface HMCharacteristicThresholdRangeEvent : HMEvent <NSCopying, NSMutableCopying>
 
 - (instancetype)init NS_UNAVAILABLE;
@@ -53,7 +53,7 @@
  * @brief This class represents an event when a characteristic's value falls within the specified
  * number range.
  */
-HM_EXTERN API_AVAILABLE(ios(11.0), watchos(4.0), tvos(11.0)) API_UNAVAILABLE(macos)
+HM_EXTERN API_AVAILABLE(ios(11.0), watchos(4.0), tvos(11.0), macCatalyst(14.0)) API_UNAVAILABLE(macos)
 @interface HMMutableCharacteristicThresholdRangeEvent : HMCharacteristicThresholdRangeEvent
 
 - (instancetype)init NS_UNAVAILABLE;
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMCharacteristicTypes.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMCharacteristicTypes.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMCharacteristicTypes.h	2020-05-02 22:38:10.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMCharacteristicTypes.h	2020-06-18 10:47:26.000000000 -0400
@@ -1,7 +1,8 @@
+//
 //  HMCharacteristicTypes.h
 //  HomeKit
 //
-//  Copyright © 2015 Apple Inc. All rights reserved.
+//  Copyright (c) 2013-2015 Apple Inc. All rights reserved.
 //
 
 #import <Foundation/Foundation.h>
@@ -15,22 +16,22 @@
  *        event connection provides unidirectional communication from the
  *        accessory to the controller.
  */
-HM_EXTERN NSString * const HMCharacteristicPropertySupportsEventNotification API_AVAILABLE(ios(8.0), watchos(2.0), tvos(10.0)) API_UNAVAILABLE(macos);
+HM_EXTERN NSString * const HMCharacteristicPropertySupportsEventNotification API_AVAILABLE(ios(8.0), watchos(2.0), tvos(10.0), macCatalyst(14.0)) API_UNAVAILABLE(macos);
 
 /*!
  * @brief This constant specifies that the characteristic is readable.
  */
-HM_EXTERN NSString * const HMCharacteristicPropertyReadable API_AVAILABLE(ios(8.0), watchos(2.0), tvos(10.0)) API_UNAVAILABLE(macos);
+HM_EXTERN NSString * const HMCharacteristicPropertyReadable API_AVAILABLE(ios(8.0), watchos(2.0), tvos(10.0), macCatalyst(14.0)) API_UNAVAILABLE(macos);
 
 /*!
  * @brief This constant specifies that the characteristic is writable.
  */
-HM_EXTERN NSString * const HMCharacteristicPropertyWritable API_AVAILABLE(ios(8.0), watchos(2.0), tvos(10.0)) API_UNAVAILABLE(macos);
+HM_EXTERN NSString * const HMCharacteristicPropertyWritable API_AVAILABLE(ios(8.0), watchos(2.0), tvos(10.0), macCatalyst(14.0)) API_UNAVAILABLE(macos);
 
 /*!
  * @brief This constant specifies that the characteristic should be hidden from the user.
  */
-HM_EXTERN NSString * const HMCharacteristicPropertyHidden API_AVAILABLE(ios(9.3), watchos(2.2), tvos(10.0)) API_UNAVAILABLE(macos);
+HM_EXTERN NSString * const HMCharacteristicPropertyHidden API_AVAILABLE(ios(9.3), watchos(2.2), tvos(10.0), macCatalyst(14.0)) API_UNAVAILABLE(macos);
 
 /*!
  * @group Accessory Service Characteristic Types
@@ -39,478 +40,312 @@
  */
 
 /*!
- * @brief Characteristic type for power state. The value of the characteristic is a boolean.
- */
-HM_EXTERN NSString * const HMCharacteristicTypePowerState API_AVAILABLE(ios(8.0), watchos(2.0), tvos(10.0)) API_UNAVAILABLE(macos);
-
-/*!
- * @brief Characteristic type for hue. The value of the characteristic is a float value in arc degrees.
- */
-HM_EXTERN NSString * const HMCharacteristicTypeHue API_AVAILABLE(ios(8.0), watchos(2.0), tvos(10.0)) API_UNAVAILABLE(macos);
-
-/*!
- * @brief Characteristic type for saturation. The value of the characteristic is a float value in percent.
- */
-HM_EXTERN NSString * const HMCharacteristicTypeSaturation API_AVAILABLE(ios(8.0), watchos(2.0), tvos(10.0)) API_UNAVAILABLE(macos);
-
-/*!
- * @brief Characteristic type for brightness. The value of the characteristic is an int value in percent.
- */
-HM_EXTERN NSString * const HMCharacteristicTypeBrightness API_AVAILABLE(ios(8.0), watchos(2.0), tvos(10.0)) API_UNAVAILABLE(macos);
-
-/*!
- * @brief Characteristic type for temperature units. The value of the characteristic is one of the values
- *        defined for HMCharacteristicValueTemperatureUnit.
- */
-HM_EXTERN NSString * const HMCharacteristicTypeTemperatureUnits API_AVAILABLE(ios(8.0), watchos(2.0), tvos(10.0)) API_UNAVAILABLE(macos);
-
-/*!
- * @brief Characteristic type for current temperature. The value of the characteristic is a float value in Celsius.
- */
-HM_EXTERN NSString * const HMCharacteristicTypeCurrentTemperature API_AVAILABLE(ios(8.0), watchos(2.0), tvos(10.0)) API_UNAVAILABLE(macos);
-
-/*!
- * @brief Characteristic type for target temperature. The value of the characteristic is a float value in Celsius.
- */
-HM_EXTERN NSString * const HMCharacteristicTypeTargetTemperature API_AVAILABLE(ios(8.0), watchos(2.0), tvos(10.0)) API_UNAVAILABLE(macos);
-
-/*!
- * @brief Characteristic type for heating/cooling mode. The value of the characteristic is one of the values
- *        defined for HMCharacteristicValueHeatingCooling and indicates the current heating/cooling mode.
- */
-HM_EXTERN NSString * const HMCharacteristicTypeCurrentHeatingCooling API_AVAILABLE(ios(8.0), watchos(2.0), tvos(10.0)) API_UNAVAILABLE(macos);
-
-/*!
- * @brief Characteristic type for target heating/cooling mode. The value of the characteristic is one of the values
- *        defined for HMCharacteristicValueHeatingCooling and indicates the target heating/cooling mode.
- */
-HM_EXTERN NSString * const HMCharacteristicTypeTargetHeatingCooling API_AVAILABLE(ios(8.0), watchos(2.0), tvos(10.0)) API_UNAVAILABLE(macos);
-
-/*!
- * @brief Characteristic type for cooling threshold temperature. The value of the characteristic is a float value in Celsius.
- */
-HM_EXTERN NSString * const HMCharacteristicTypeCoolingThreshold API_AVAILABLE(ios(8.0), watchos(2.0), tvos(10.0)) API_UNAVAILABLE(macos);
-
-/*!
- * @brief Characteristic type for heating threshold temperature. The value of the characteristic is a float value in Celsius.
- */
-HM_EXTERN NSString * const HMCharacteristicTypeHeatingThreshold API_AVAILABLE(ios(8.0), watchos(2.0), tvos(10.0)) API_UNAVAILABLE(macos);
-
-/*!
- * @brief Characteristic type for current relative humidity. The value of the characteristic is a float value in percent.
- */
-HM_EXTERN NSString * const HMCharacteristicTypeCurrentRelativeHumidity API_AVAILABLE(ios(8.0), watchos(2.0), tvos(10.0)) API_UNAVAILABLE(macos);
-
-/*!
  * @brief Characteristic type for target relative humidity. The value of the characteristic is a float value in percent.
  */
-HM_EXTERN NSString * const HMCharacteristicTypeTargetRelativeHumidity API_AVAILABLE(ios(8.0), watchos(2.0), tvos(10.0)) API_UNAVAILABLE(macos);
-
-/*!
- * @brief Characteristic type for current door state. The value of the characteristic is one of the values
- *        defined for HMCharacteristicValueDoorState and indicates the current door state.
- */
-HM_EXTERN NSString * const HMCharacteristicTypeCurrentDoorState API_AVAILABLE(ios(8.0), watchos(2.0), tvos(10.0)) API_UNAVAILABLE(macos);
-
-/*!
- * @brief Characteristic type for target door state. The value of the characteristic is one of the values
- *        defined for HMCharacteristicValueDoorState and indicates the target door state.
- */
-HM_EXTERN NSString * const HMCharacteristicTypeTargetDoorState API_AVAILABLE(ios(8.0), watchos(2.0), tvos(10.0)) API_UNAVAILABLE(macos);
-
-/*!
- * @brief Characteristic type for obstruction detected. The value of the characteristic is a boolean value.
- */
-HM_EXTERN NSString * const HMCharacteristicTypeObstructionDetected API_AVAILABLE(ios(8.0), watchos(2.0), tvos(10.0)) API_UNAVAILABLE(macos);
-
-/*!
- * @brief Characteristic type for name. The value of the characteristic is a string.
- */
-HM_EXTERN NSString * const HMCharacteristicTypeName API_AVAILABLE(ios(8.0), watchos(2.0), tvos(10.0)) API_UNAVAILABLE(macos);
+HM_EXTERN NSString * const HMCharacteristicTypeTargetRelativeHumidity API_AVAILABLE(ios(8.0), watchos(2.0), tvos(10.0), macCatalyst(14.0)) API_UNAVAILABLE(macos);
 
 /*!
  * @brief Characteristic type for manufacturer. The value of the characteristic is a string.
  */
-HM_EXTERN NSString * const HMCharacteristicTypeManufacturer API_DEPRECATED_WITH_REPLACEMENT("Use -[HMAccessory manufacturer] instead", ios(8.0, 11.0), watchos(2.0, 4.0), tvos(10.0, 11.0)) API_UNAVAILABLE(macos);
+HM_EXTERN NSString * const HMCharacteristicTypeManufacturer API_DEPRECATED_WITH_REPLACEMENT("Use -[HMAccessory manufacturer] instead", ios(8.0, 11.0), watchos(2.0, 4.0), tvos(10.0, 11.0)) API_UNAVAILABLE(macos, macCatalyst);
 
 /*!
  * @brief Characteristic type for model. The value of the characteristic is a string.
  */
-HM_EXTERN NSString * const HMCharacteristicTypeModel API_DEPRECATED_WITH_REPLACEMENT("Use -[HMAccessory model] instead", ios(8.0, 11.0), watchos(2.0, 4.0), tvos(10.0, 11.0)) API_UNAVAILABLE(macos);
+HM_EXTERN NSString * const HMCharacteristicTypeModel API_DEPRECATED_WITH_REPLACEMENT("Use -[HMAccessory model] instead", ios(8.0, 11.0), watchos(2.0, 4.0), tvos(10.0, 11.0)) API_UNAVAILABLE(macos, macCatalyst);
 
 /*!
  * @brief Characteristic type for serial number. The value of the characteristic is a string.
  */
-HM_EXTERN NSString * const HMCharacteristicTypeSerialNumber API_DEPRECATED("No longer supported", ios(8.0, 11.0), watchos(2.0, 4.0), tvos(10.0, 11.0)) API_UNAVAILABLE(macos);
+HM_EXTERN NSString * const HMCharacteristicTypeSerialNumber API_DEPRECATED("No longer supported", ios(8.0, 11.0), watchos(2.0, 4.0), tvos(10.0, 11.0)) API_UNAVAILABLE(macos, macCatalyst);
 
 /*!
  * @brief Characteristic type for identify. The characteristic is write-only that takes a boolean.
  */
-HM_EXTERN NSString * const HMCharacteristicTypeIdentify API_AVAILABLE(ios(8.0), watchos(2.0), tvos(10.0)) API_UNAVAILABLE(macos);
-
-/*!
- * @brief Characteristic type for rotation direction. The value of the characteristic is one of the values
- *        defined for HMCharacteristicValueRotationDirection and indicates the fan rotation direction.
- */
-HM_EXTERN NSString * const HMCharacteristicTypeRotationDirection API_AVAILABLE(ios(8.0), watchos(2.0), tvos(10.0)) API_UNAVAILABLE(macos);
-
-/*!
- * @brief Characteristic type for rotation speed. The value of the characteristic is a float representing
- *        the percentage of maximum speed.
- */
-HM_EXTERN NSString * const HMCharacteristicTypeRotationSpeed API_AVAILABLE(ios(8.0), watchos(2.0), tvos(10.0)) API_UNAVAILABLE(macos);
+HM_EXTERN NSString * const HMCharacteristicTypeIdentify API_AVAILABLE(ios(8.0), watchos(2.0), tvos(10.0), macCatalyst(14.0)) API_UNAVAILABLE(macos);
 
 /*!
  * @brief Characteristic type for outlet in use. The value of the characteristic is a boolean, which is true
  *        if the outlet is in use.
  */
-HM_EXTERN NSString * const HMCharacteristicTypeOutletInUse API_AVAILABLE(ios(8.0), watchos(2.0), tvos(10.0)) API_UNAVAILABLE(macos);
-
-/*!
- * @brief Characteristic type for version. The value of the characteristic is a string.
- */
-HM_EXTERN NSString * const HMCharacteristicTypeVersion API_AVAILABLE(ios(8.0), watchos(2.0), tvos(10.0)) API_UNAVAILABLE(macos);
+HM_EXTERN NSString * const HMCharacteristicTypeOutletInUse API_AVAILABLE(ios(8.0), watchos(2.0), tvos(10.0), macCatalyst(14.0)) API_UNAVAILABLE(macos);
 
 /*!
  * @brief Characteristic type for logs. The value of the characteristic is TLV8 data wrapped in an NSData.
  */
-HM_EXTERN NSString * const HMCharacteristicTypeLogs API_AVAILABLE(ios(8.0), watchos(2.0), tvos(10.0)) API_UNAVAILABLE(macos);
+HM_EXTERN NSString * const HMCharacteristicTypeLogs API_AVAILABLE(ios(8.0), watchos(2.0), tvos(10.0), macCatalyst(14.0)) API_UNAVAILABLE(macos);
 
 /*!
  * @brief Characteristic type for audio feedback. The value of the characteristic is a boolean.
  */
-HM_EXTERN NSString * const HMCharacteristicTypeAudioFeedback API_AVAILABLE(ios(8.0), watchos(2.0), tvos(10.0)) API_UNAVAILABLE(macos);
+HM_EXTERN NSString * const HMCharacteristicTypeAudioFeedback API_AVAILABLE(ios(8.0), watchos(2.0), tvos(10.0), macCatalyst(14.0)) API_UNAVAILABLE(macos);
 
 /*!
  * @brief Characteristic type for admin only access. The value of the characteristic is a boolean.
  */
-HM_EXTERN NSString * const HMCharacteristicTypeAdminOnlyAccess API_AVAILABLE(ios(8.0), watchos(2.0), tvos(10.0)) API_UNAVAILABLE(macos);
+HM_EXTERN NSString * const HMCharacteristicTypeAdminOnlyAccess API_AVAILABLE(ios(8.0), watchos(2.0), tvos(10.0), macCatalyst(14.0)) API_UNAVAILABLE(macos);
 
 /*!
  * @brief Characteristic type for Security System Alarm Type. The value of the characteristic is a uint8.
  *        indicating the type of alarm triggered by a security system service. This characteristic has a value
  *        of 1 when the alarm type is not known and a value of 0 indicates that the alarm conditions are cleared.
  */
-HM_EXTERN NSString * const HMCharacteristicTypeSecuritySystemAlarmType API_AVAILABLE(ios(9.0), watchos(2.0), tvos(10.0)) API_UNAVAILABLE(macos);
+HM_EXTERN NSString * const HMCharacteristicTypeSecuritySystemAlarmType API_AVAILABLE(ios(9.0), watchos(2.0), tvos(10.0), macCatalyst(14.0)) API_UNAVAILABLE(macos);
 
 /*!
  * @brief Characteristic type for motion detected. The value of the characteristic is a boolean.
  */
-HM_EXTERN NSString * const HMCharacteristicTypeMotionDetected API_AVAILABLE(ios(8.0), watchos(2.0), tvos(10.0)) API_UNAVAILABLE(macos);
-
-/*!
- * @brief Characteristic type for current lock mechanism state. The value of the characteristic is one of the values
- *        defined for HMCharacteristicValueLockMechanismState.
- */
-HM_EXTERN NSString * const HMCharacteristicTypeCurrentLockMechanismState API_AVAILABLE(ios(8.0), watchos(2.0), tvos(10.0)) API_UNAVAILABLE(macos);
-
-/*!
- * @brief Characteristic type for target lock mechanism state. The value of the characteristic is either
- *        HMCharacteristicValueLockMechanismStateUnsecured, or HMCharacteristicValueLockMechanismStateSecured,
- *        as defined by HMCharacteristicValueLockMechanismState.
- */
-HM_EXTERN NSString * const HMCharacteristicTypeTargetLockMechanismState API_AVAILABLE(ios(8.0), watchos(2.0), tvos(10.0)) API_UNAVAILABLE(macos);
+HM_EXTERN NSString * const HMCharacteristicTypeMotionDetected API_AVAILABLE(ios(8.0), watchos(2.0), tvos(10.0), macCatalyst(14.0)) API_UNAVAILABLE(macos);
 
 /*!
  * @brief Characteristic type for the last known action for a lock mechanism. The value of the characteristic is one of the values
  *        defined for HMCharacteristicValueLockMechanismLastKnownAction.
  */
-HM_EXTERN NSString * const HMCharacteristicTypeLockMechanismLastKnownAction API_AVAILABLE(ios(8.0), watchos(2.0), tvos(10.0)) API_UNAVAILABLE(macos);
+HM_EXTERN NSString * const HMCharacteristicTypeLockMechanismLastKnownAction API_AVAILABLE(ios(8.0), watchos(2.0), tvos(10.0), macCatalyst(14.0)) API_UNAVAILABLE(macos);
 
 /*!
  * @brief Characteristic type for the control point for lock management. The characteristic is write-only that takes TLV8 data wrapped in an NSData.
  */
-HM_EXTERN NSString * const HMCharacteristicTypeLockManagementControlPoint API_AVAILABLE(ios(8.0), watchos(2.0), tvos(10.0)) API_UNAVAILABLE(macos);
+HM_EXTERN NSString * const HMCharacteristicTypeLockManagementControlPoint API_AVAILABLE(ios(8.0), watchos(2.0), tvos(10.0), macCatalyst(14.0)) API_UNAVAILABLE(macos);
 
 /*!
- * @brief Characteristic type for the auto secure timeout for lock management. The value of the characteristic is an unsigned 
+ * @brief Characteristic type for the auto secure timeout for lock management. The value of the characteristic is an unsigned
           32-bit integer representing the number of seconds.
  */
-HM_EXTERN NSString * const HMCharacteristicTypeLockManagementAutoSecureTimeout API_AVAILABLE(ios(8.0), watchos(2.0), tvos(10.0)) API_UNAVAILABLE(macos);
+HM_EXTERN NSString * const HMCharacteristicTypeLockManagementAutoSecureTimeout API_AVAILABLE(ios(8.0), watchos(2.0), tvos(10.0), macCatalyst(14.0)) API_UNAVAILABLE(macos);
 
 /*!
  * @brief Characteristic type for density of air-particulate matter. The value of the characteristic is
  *        in units of micrograms/m^3.
  */
-HM_EXTERN NSString * const HMCharacteristicTypeAirParticulateDensity API_AVAILABLE(ios(9.0), watchos(2.0), tvos(10.0)) API_UNAVAILABLE(macos);
+HM_EXTERN NSString * const HMCharacteristicTypeAirParticulateDensity API_AVAILABLE(ios(9.0), watchos(2.0), tvos(10.0), macCatalyst(14.0)) API_UNAVAILABLE(macos);
 
 /*!
  * @brief Characteristic type for size of air-particulate matter. The value of the characteristic is
  *        one of the values defined for HMCharacteristicValueAirParticulateSize.
  */
-HM_EXTERN NSString * const HMCharacteristicTypeAirParticulateSize API_AVAILABLE(ios(9.0), watchos(2.0), tvos(10.0)) API_UNAVAILABLE(macos);
+HM_EXTERN NSString * const HMCharacteristicTypeAirParticulateSize API_AVAILABLE(ios(9.0), watchos(2.0), tvos(10.0), macCatalyst(14.0)) API_UNAVAILABLE(macos);
 
 /*!
  * @brief Characteristic type for air quality. The value of the characteristic is
  *        one of the values defined for HMCharacteristicValueAirQuality.
  */
-HM_EXTERN NSString * const HMCharacteristicTypeAirQuality API_AVAILABLE(ios(9.0), watchos(2.0), tvos(10.0)) API_UNAVAILABLE(macos);
-
-/*!
- * @brief Characteristic type for battery level. The value of the characteristic is an uint8
- *        value in percent.
- */
-HM_EXTERN NSString * const HMCharacteristicTypeBatteryLevel API_AVAILABLE(ios(9.0), watchos(2.0), tvos(10.0)) API_UNAVAILABLE(macos);
+HM_EXTERN NSString * const HMCharacteristicTypeAirQuality API_AVAILABLE(ios(9.0), watchos(2.0), tvos(10.0), macCatalyst(14.0)) API_UNAVAILABLE(macos);
 
 /*!
  * @brief Characteristic type for carbon dioxide detected. The value of the characteristic is a uint8 value.
  *        A value of 0 indicates carbon dioxide levels are normal.
  */
-HM_EXTERN NSString * const HMCharacteristicTypeCarbonDioxideDetected API_AVAILABLE(ios(9.0), watchos(2.0), tvos(10.0)) API_UNAVAILABLE(macos);
+HM_EXTERN NSString * const HMCharacteristicTypeCarbonDioxideDetected API_AVAILABLE(ios(9.0), watchos(2.0), tvos(10.0), macCatalyst(14.0)) API_UNAVAILABLE(macos);
 
 /*!
  * @brief Characteristic type for carbon dioxide level.
  *        The value of the characteristic is a float value in units of ppm.
  */
-HM_EXTERN NSString * const HMCharacteristicTypeCarbonDioxideLevel API_AVAILABLE(ios(9.0), watchos(2.0), tvos(10.0)) API_UNAVAILABLE(macos);
+HM_EXTERN NSString * const HMCharacteristicTypeCarbonDioxideLevel API_AVAILABLE(ios(9.0), watchos(2.0), tvos(10.0), macCatalyst(14.0)) API_UNAVAILABLE(macos);
 
 /*!
  * @brief Characteristic type for carbon dioxide peak level.
  *        The value of the characteristic is a float value in units of ppm.
  */
-HM_EXTERN NSString * const HMCharacteristicTypeCarbonDioxidePeakLevel API_AVAILABLE(ios(9.0), watchos(2.0), tvos(10.0)) API_UNAVAILABLE(macos);
+HM_EXTERN NSString * const HMCharacteristicTypeCarbonDioxidePeakLevel API_AVAILABLE(ios(9.0), watchos(2.0), tvos(10.0), macCatalyst(14.0)) API_UNAVAILABLE(macos);
 
 /*!
  * @brief Characteristic type for carbon monoxide detected. The value of the characteristic is a uint8 value.
  *        A value of 0 indicates carbon monoxide levels are normal.
  */
-HM_EXTERN NSString * const HMCharacteristicTypeCarbonMonoxideDetected API_AVAILABLE(ios(9.0), watchos(2.0), tvos(10.0)) API_UNAVAILABLE(macos);
+HM_EXTERN NSString * const HMCharacteristicTypeCarbonMonoxideDetected API_AVAILABLE(ios(9.0), watchos(2.0), tvos(10.0), macCatalyst(14.0)) API_UNAVAILABLE(macos);
 
 /*!
  * @brief Characteristic type for carbon monoxide level.
  *        The value of the characteristic is a float value in units of ppm.
  */
-HM_EXTERN NSString * const HMCharacteristicTypeCarbonMonoxideLevel API_AVAILABLE(ios(9.0), watchos(2.0), tvos(10.0)) API_UNAVAILABLE(macos);
+HM_EXTERN NSString * const HMCharacteristicTypeCarbonMonoxideLevel API_AVAILABLE(ios(9.0), watchos(2.0), tvos(10.0), macCatalyst(14.0)) API_UNAVAILABLE(macos);
 
 /*!
  * @brief Characteristic type for carbon monoxide peak level.
  *        The value of the characteristic is a float value in units of ppm.
  */
-HM_EXTERN NSString * const HMCharacteristicTypeCarbonMonoxidePeakLevel API_AVAILABLE(ios(9.0), watchos(2.0), tvos(10.0)) API_UNAVAILABLE(macos);
-
-/*!
- * @brief Characteristic type for Charging state. The value of the characteristic is a uint8.
- *        A value of 1 indicates charging is in progress.
- */
-HM_EXTERN NSString * const HMCharacteristicTypeChargingState API_AVAILABLE(ios(9.0), watchos(2.0), tvos(10.0)) API_UNAVAILABLE(macos);
+HM_EXTERN NSString * const HMCharacteristicTypeCarbonMonoxidePeakLevel API_AVAILABLE(ios(9.0), watchos(2.0), tvos(10.0), macCatalyst(14.0)) API_UNAVAILABLE(macos);
 
 /*!
  * @brief Characteristic type for Contact sensor state. The value of the characteristic is a uint8 value.
  *        A value of 0 indicates that contact is detected; a value of 1 indicates no contact is detected.
  */
-HM_EXTERN NSString * const HMCharacteristicTypeContactState API_AVAILABLE(ios(9.0), watchos(2.0), tvos(10.0)) API_UNAVAILABLE(macos);
+HM_EXTERN NSString * const HMCharacteristicTypeContactState API_AVAILABLE(ios(9.0), watchos(2.0), tvos(10.0), macCatalyst(14.0)) API_UNAVAILABLE(macos);
 
 /*!
  * @brief Characteristic type for current horizontal tilt angle. The value is a float representing the angle in arc degrees.
  */
-HM_EXTERN NSString * const HMCharacteristicTypeCurrentHorizontalTilt API_AVAILABLE(ios(9.0), watchos(2.0), tvos(10.0)) API_UNAVAILABLE(macos);
-
-/*!
- * @brief Characteristic type for current light level. The value of the characteristic in units of lux.
- */
-HM_EXTERN NSString * const HMCharacteristicTypeCurrentLightLevel API_AVAILABLE(ios(9.0), watchos(2.0), tvos(10.0)) API_UNAVAILABLE(macos);
+HM_EXTERN NSString * const HMCharacteristicTypeCurrentHorizontalTilt API_AVAILABLE(ios(9.0), watchos(2.0), tvos(10.0), macCatalyst(14.0)) API_UNAVAILABLE(macos);
 
 /*!
  * @brief Characteristic type for current position of a door/window. The value of the characteristic is an
  *        uint8 value in percent. A value of 0 indicates closed/most shade/least light allowed state and a
  *        value of 100 indicates open/no shade/most light allowed state.
  */
-HM_EXTERN NSString * const HMCharacteristicTypeCurrentPosition API_AVAILABLE(ios(9.0), watchos(2.0), tvos(10.0)) API_UNAVAILABLE(macos);
+HM_EXTERN NSString * const HMCharacteristicTypeCurrentPosition API_AVAILABLE(ios(9.0), watchos(2.0), tvos(10.0), macCatalyst(14.0)) API_UNAVAILABLE(macos);
 
 /*!
  * @brief Characteristic type for current security system state. The value of the characteristic is one of
  *        the values defined for HMCharacteristicValueCurrentSecuritySystemState.
  */
-HM_EXTERN NSString * const HMCharacteristicTypeCurrentSecuritySystemState API_AVAILABLE(ios(9.0), watchos(2.0), tvos(10.0)) API_UNAVAILABLE(macos);
+HM_EXTERN NSString * const HMCharacteristicTypeCurrentSecuritySystemState API_AVAILABLE(ios(9.0), watchos(2.0), tvos(10.0), macCatalyst(14.0)) API_UNAVAILABLE(macos);
 
 /*!
  * @brief Characteristic type for current vertical tilt angle. The value is a float representing the angle in arc degrees.
  */
-HM_EXTERN NSString * const HMCharacteristicTypeCurrentVerticalTilt API_AVAILABLE(ios(9.0), watchos(2.0), tvos(10.0)) API_UNAVAILABLE(macos);
+HM_EXTERN NSString * const HMCharacteristicTypeCurrentVerticalTilt API_AVAILABLE(ios(9.0), watchos(2.0), tvos(10.0), macCatalyst(14.0)) API_UNAVAILABLE(macos);
 
 /*!
  * @brief Characteristic type for firmware version. The value of the characteristic is a string value
  *        describing the firmware version of the accessory.
  */
-HM_EXTERN NSString * const HMCharacteristicTypeFirmwareVersion API_DEPRECATED_WITH_REPLACEMENT("Use -[HMAccessory firmwareVersion] instead", ios(8.0, 11.0), watchos(2.0, 4.0), tvos(10.0, 11.0)) API_UNAVAILABLE(macos);
+HM_EXTERN NSString * const HMCharacteristicTypeFirmwareVersion API_DEPRECATED_WITH_REPLACEMENT("Use -[HMAccessory firmwareVersion] instead", ios(8.0, 11.0), watchos(2.0, 4.0), tvos(10.0, 11.0)) API_UNAVAILABLE(macos, macCatalyst);
 
 /*!
  * @brief Characteristic type for hardware version. The value of the characteristic is a string value
  *        describing the hardware version of the accessory.
  */
-HM_EXTERN NSString * const HMCharacteristicTypeHardwareVersion API_AVAILABLE(ios(9.0), watchos(2.0), tvos(10.0)) API_UNAVAILABLE(macos);
+HM_EXTERN NSString * const HMCharacteristicTypeHardwareVersion API_AVAILABLE(ios(9.0), watchos(2.0), tvos(10.0), macCatalyst(14.0)) API_UNAVAILABLE(macos);
 
 /*!
  * @brief Characteristic type for Hold Position. The value of the characteristic is a boolean
  *        indicating that the current position should be held/maintained.
  */
-HM_EXTERN NSString * const HMCharacteristicTypeHoldPosition API_AVAILABLE(ios(9.0), watchos(2.0), tvos(10.0)) API_UNAVAILABLE(macos);
-
-/*!
- * @brief Characteristic type for programmable switch input event. The value of the characteristic is an int
- *        that can change based on the type of programmable switch. For a binary programmable switch, a value of 0
- *        indicates OFF (and 1 indicates ON). For a slider programmable switch, the value indicates the level.
- */
-HM_EXTERN NSString * const HMCharacteristicTypeInputEvent API_AVAILABLE(ios(9.0), watchos(2.0), tvos(10.0)) API_UNAVAILABLE(macos);
+HM_EXTERN NSString * const HMCharacteristicTypeHoldPosition API_AVAILABLE(ios(9.0), watchos(2.0), tvos(10.0), macCatalyst(14.0)) API_UNAVAILABLE(macos);
 
 /*!
  * @brief Characteristic type for leak detected. The value of the characteristic is a uint8 value.
  *        A value of 0 indicates no leak is detected; a value of 1 indicates that a leak is detected.
  */
-HM_EXTERN NSString * const HMCharacteristicTypeLeakDetected API_AVAILABLE(ios(9.0), watchos(2.0), tvos(10.0)) API_UNAVAILABLE(macos);
+HM_EXTERN NSString * const HMCharacteristicTypeLeakDetected API_AVAILABLE(ios(9.0), watchos(2.0), tvos(10.0), macCatalyst(14.0)) API_UNAVAILABLE(macos);
 
 /*!
  * @brief Characteristic type for Occupancy Detected. The value of the characteristic is a uint8 value.
  *        A value of 0 indicates no occupancy is detected; a value of 1 indicates that occupancy is detected.
  */
-HM_EXTERN NSString * const HMCharacteristicTypeOccupancyDetected API_AVAILABLE(ios(9.0), watchos(2.0), tvos(10.0)) API_UNAVAILABLE(macos);
+HM_EXTERN NSString * const HMCharacteristicTypeOccupancyDetected API_AVAILABLE(ios(9.0), watchos(2.0), tvos(10.0), macCatalyst(14.0)) API_UNAVAILABLE(macos);
 
 /*!
  * @brief Characteristic type for programmable switch output state. This value is to be used for presentation
  *        purposes. For a binary programmable switch, a value of 1 can be used to present a state of ON.
  */
-HM_EXTERN NSString * const HMCharacteristicTypeOutputState API_AVAILABLE(ios(9.0), watchos(2.0), tvos(10.0)) API_UNAVAILABLE(macos);
+HM_EXTERN NSString * const HMCharacteristicTypeOutputState API_AVAILABLE(ios(9.0), watchos(2.0), tvos(10.0), macCatalyst(14.0)) API_UNAVAILABLE(macos);
 
 /*!
  * @brief Characteristic type for Position state. The value of the characteristic is one of the
  *        one of the values defined for HMCharacteristicValuePositionState.
  */
-HM_EXTERN NSString * const HMCharacteristicTypePositionState API_AVAILABLE(ios(9.0), watchos(2.0), tvos(10.0)) API_UNAVAILABLE(macos);
-
-/*!
- * @brief Characteristic type for Smoke Detected. The value of the characteristic is a uint8 value.
- *        A value of 0 indicates no smoke is detected; a value of 1 indicates that smoke is detected.
- */
-HM_EXTERN NSString * const HMCharacteristicTypeSmokeDetected API_AVAILABLE(ios(9.0), watchos(2.0), tvos(10.0)) API_UNAVAILABLE(macos);
+HM_EXTERN NSString * const HMCharacteristicTypePositionState API_AVAILABLE(ios(9.0), watchos(2.0), tvos(10.0), macCatalyst(14.0)) API_UNAVAILABLE(macos);
 
 /*!
  * @brief Characteristic type for software version. The value of the characteristic is a string value
  *        describing the software version of the accessory.
  */
-HM_EXTERN NSString * const HMCharacteristicTypeSoftwareVersion API_AVAILABLE(ios(9.0), watchos(2.0), tvos(10.0)) API_UNAVAILABLE(macos);
+HM_EXTERN NSString * const HMCharacteristicTypeSoftwareVersion API_AVAILABLE(ios(9.0), watchos(2.0), tvos(10.0), macCatalyst(14.0)) API_UNAVAILABLE(macos);
 
 /*!
  * @brief Characteristic type to indicate status of a service is active. The value of the characteristic is a boolean.
  */
-HM_EXTERN NSString * const HMCharacteristicTypeStatusActive API_AVAILABLE(ios(9.0), watchos(2.0), tvos(10.0)) API_UNAVAILABLE(macos);
+HM_EXTERN NSString * const HMCharacteristicTypeStatusActive API_AVAILABLE(ios(9.0), watchos(2.0), tvos(10.0), macCatalyst(14.0)) API_UNAVAILABLE(macos);
 
 /*!
  * @brief Characteristic type to indicate status of a service is fault. The value of the characteristic is a uint8 value.
  */
-HM_EXTERN NSString * const HMCharacteristicTypeStatusFault API_AVAILABLE(ios(9.0), watchos(2.0), tvos(10.0)) API_UNAVAILABLE(macos);
+HM_EXTERN NSString * const HMCharacteristicTypeStatusFault API_AVAILABLE(ios(9.0), watchos(2.0), tvos(10.0), macCatalyst(14.0)) API_UNAVAILABLE(macos);
 
 /*!
  * @brief Characteristic type to indicate status of a service is jammed. The value of the characteristic is a uint8 value.
  *        A value of 0 indicates that the service is not jammed; a value of 1 indicates that the service is jammed.
  */
-HM_EXTERN NSString * const HMCharacteristicTypeStatusJammed API_AVAILABLE(ios(9.0), watchos(2.0), tvos(10.0)) API_UNAVAILABLE(macos);
-
-/*!
- * @brief Characteristic type to indicate status of a service is low battery. The value of the characteristic is a uint8 value.
- *        A value of 0 indicates battery level is normal; a value of 1 indicates that battery level is low.
- */
-HM_EXTERN NSString * const HMCharacteristicTypeStatusLowBattery API_AVAILABLE(ios(9.0), watchos(2.0), tvos(10.0)) API_UNAVAILABLE(macos);
+HM_EXTERN NSString * const HMCharacteristicTypeStatusJammed API_AVAILABLE(ios(9.0), watchos(2.0), tvos(10.0), macCatalyst(14.0)) API_UNAVAILABLE(macos);
 
 /*!
  * @brief Characteristic type to indicate status of a service is tampered. The value of the characteristic is a uint8 value.
  *        A value of 0 indicates no tampering has been detected; a value of 1 indicates that a tampering has been detected.
  */
-HM_EXTERN NSString * const HMCharacteristicTypeStatusTampered API_AVAILABLE(ios(9.0), watchos(2.0), tvos(10.0)) API_UNAVAILABLE(macos);
+HM_EXTERN NSString * const HMCharacteristicTypeStatusTampered API_AVAILABLE(ios(9.0), watchos(2.0), tvos(10.0), macCatalyst(14.0)) API_UNAVAILABLE(macos);
 
 /*!
  * @brief Characteristic type for target horizontal tilt angle. The value is a float representing the angle in arc degrees.
  */
-HM_EXTERN NSString * const HMCharacteristicTypeTargetHorizontalTilt API_AVAILABLE(ios(9.0), watchos(2.0), tvos(10.0)) API_UNAVAILABLE(macos);
+HM_EXTERN NSString * const HMCharacteristicTypeTargetHorizontalTilt API_AVAILABLE(ios(9.0), watchos(2.0), tvos(10.0), macCatalyst(14.0)) API_UNAVAILABLE(macos);
 
 /*!
  * @brief Characteristic type for target security system state. The value of the characteristic is one of
  *        the values defined for HMCharacteristicValueTargetSecuritySystemState.
  */
-HM_EXTERN NSString * const HMCharacteristicTypeTargetSecuritySystemState API_AVAILABLE(ios(9.0), watchos(2.0), tvos(10.0)) API_UNAVAILABLE(macos);
+HM_EXTERN NSString * const HMCharacteristicTypeTargetSecuritySystemState API_AVAILABLE(ios(9.0), watchos(2.0), tvos(10.0), macCatalyst(14.0)) API_UNAVAILABLE(macos);
 
 /*!
  * @brief Characteristic type for target position of a door/window/window covering. The value of the
  *        characteristic is an uint8 value in percent. A value of 0 indicates closed/most shade/least
  *        light allowed state and a value of 100 indicates open/no shade/most light allowed state.
  */
-HM_EXTERN NSString * const HMCharacteristicTypeTargetPosition API_AVAILABLE(ios(9.0), watchos(2.0), tvos(10.0)) API_UNAVAILABLE(macos);
+HM_EXTERN NSString * const HMCharacteristicTypeTargetPosition API_AVAILABLE(ios(9.0), watchos(2.0), tvos(10.0), macCatalyst(14.0)) API_UNAVAILABLE(macos);
 
 /*!
  * @brief Characteristic type for target vertical tilt angle. The value is a float representing the angle in arc degrees.
  */
-HM_EXTERN NSString * const HMCharacteristicTypeTargetVerticalTilt API_AVAILABLE(ios(9.0), watchos(2.0), tvos(10.0)) API_UNAVAILABLE(macos);
+HM_EXTERN NSString * const HMCharacteristicTypeTargetVerticalTilt API_AVAILABLE(ios(9.0), watchos(2.0), tvos(10.0), macCatalyst(14.0)) API_UNAVAILABLE(macos);
 
 /*!
  * @brief Characteristic type for streaming status. The value is a tlv8 data.
  */
-HM_EXTERN NSString * const HMCharacteristicTypeStreamingStatus API_AVAILABLE(ios(10.0), watchos(3.0), tvos(10.0)) API_UNAVAILABLE(macos);
+HM_EXTERN NSString * const HMCharacteristicTypeStreamingStatus API_AVAILABLE(ios(10.0), watchos(3.0), tvos(10.0), macCatalyst(14.0)) API_UNAVAILABLE(macos);
 
 /*!
  * @brief Characteristic type for setup stream endpoint. The value is a tlv8 data.
  */
-HM_EXTERN NSString * const HMCharacteristicTypeSetupStreamEndpoint API_AVAILABLE(ios(10.0), watchos(3.0), tvos(10.0)) API_UNAVAILABLE(macos);
+HM_EXTERN NSString * const HMCharacteristicTypeSetupStreamEndpoint API_AVAILABLE(ios(10.0), watchos(3.0), tvos(10.0), macCatalyst(14.0)) API_UNAVAILABLE(macos);
 
 /*!
  * @brief Characteristic type for supported video stream configuration. The value is a tlv8 data.
  */
-HM_EXTERN NSString * const HMCharacteristicTypeSupportedVideoStreamConfiguration API_AVAILABLE(ios(10.0), watchos(3.0), tvos(10.0)) API_UNAVAILABLE(macos);
+HM_EXTERN NSString * const HMCharacteristicTypeSupportedVideoStreamConfiguration API_AVAILABLE(ios(10.0), watchos(3.0), tvos(10.0), macCatalyst(14.0)) API_UNAVAILABLE(macos);
 
 /*!
  * @brief Characteristic type for supported audio stream configuration. The value is a tlv8 data.
  */
-HM_EXTERN NSString * const HMCharacteristicTypeSupportedAudioStreamConfiguration API_AVAILABLE(ios(10.0), watchos(3.0), tvos(10.0)) API_UNAVAILABLE(macos);
+HM_EXTERN NSString * const HMCharacteristicTypeSupportedAudioStreamConfiguration API_AVAILABLE(ios(10.0), watchos(3.0), tvos(10.0), macCatalyst(14.0)) API_UNAVAILABLE(macos);
 
 /*!
  * @brief Characteristic type for supported RTP stream configuration. The value is a tlv8 data.
  */
-HM_EXTERN NSString * const HMCharacteristicTypeSupportedRTPConfiguration API_AVAILABLE(ios(10.0), watchos(3.0), tvos(10.0)) API_UNAVAILABLE(macos);
+HM_EXTERN NSString * const HMCharacteristicTypeSupportedRTPConfiguration API_AVAILABLE(ios(10.0), watchos(3.0), tvos(10.0), macCatalyst(14.0)) API_UNAVAILABLE(macos);
 
 /*!
  * @brief Characteristic type for selected stream configuration. The value is a tlv8 data.
  */
-HM_EXTERN NSString * const HMCharacteristicTypeSelectedStreamConfiguration API_AVAILABLE(ios(10.0), watchos(3.0), tvos(10.0)) API_UNAVAILABLE(macos);
-
-/*!
- * @brief Characteristic type for volume control. The value is float.
- */
-HM_EXTERN NSString * const HMCharacteristicTypeVolume API_AVAILABLE(ios(10.0), watchos(3.0), tvos(10.0)) API_UNAVAILABLE(macos);
-
-/*!
- * @brief Characteristic type for mute control. The value is boolean.
- */
-HM_EXTERN NSString * const HMCharacteristicTypeMute API_AVAILABLE(ios(10.0), watchos(3.0), tvos(10.0)) API_UNAVAILABLE(macos);
-
-/*!
- * @brief Characteristic type for camera night vision. The value is boolean.
- */
-HM_EXTERN NSString * const HMCharacteristicTypeNightVision API_AVAILABLE(ios(10.0), watchos(3.0), tvos(10.0)) API_UNAVAILABLE(macos);
+HM_EXTERN NSString * const HMCharacteristicTypeSelectedStreamConfiguration API_AVAILABLE(ios(10.0), watchos(3.0), tvos(10.0), macCatalyst(14.0)) API_UNAVAILABLE(macos);
 
 /*!
  * @brief Characteristic type for camera optical zoom. The value is float.
  */
-HM_EXTERN NSString * const HMCharacteristicTypeOpticalZoom API_AVAILABLE(ios(10.0), watchos(3.0), tvos(10.0)) API_UNAVAILABLE(macos);
+HM_EXTERN NSString * const HMCharacteristicTypeOpticalZoom API_AVAILABLE(ios(10.0), watchos(3.0), tvos(10.0), macCatalyst(14.0)) API_UNAVAILABLE(macos);
 
 /*!
  * @brief Characteristic type for camera digital zoom. The value is float.
  */
-HM_EXTERN NSString * const HMCharacteristicTypeDigitalZoom API_AVAILABLE(ios(10.0), watchos(3.0), tvos(10.0)) API_UNAVAILABLE(macos);
+HM_EXTERN NSString * const HMCharacteristicTypeDigitalZoom API_AVAILABLE(ios(10.0), watchos(3.0), tvos(10.0), macCatalyst(14.0)) API_UNAVAILABLE(macos);
 
 /*!
  * @brief Characteristic type for camera image rotation. The value is float with valid values: 0, 90, 180 and 270
  */
-HM_EXTERN NSString * const HMCharacteristicTypeImageRotation API_AVAILABLE(ios(10.0), watchos(3.0), tvos(10.0)) API_UNAVAILABLE(macos);
+HM_EXTERN NSString * const HMCharacteristicTypeImageRotation API_AVAILABLE(ios(10.0), watchos(3.0), tvos(10.0), macCatalyst(14.0)) API_UNAVAILABLE(macos);
 
 /*!
  * @brief Characteristic type for image mirroring. The value is boolean.
  */
-HM_EXTERN NSString * const HMCharacteristicTypeImageMirroring API_AVAILABLE(ios(10.0), watchos(3.0), tvos(10.0)) API_UNAVAILABLE(macos);
+HM_EXTERN NSString * const HMCharacteristicTypeImageMirroring API_AVAILABLE(ios(10.0), watchos(3.0), tvos(10.0), macCatalyst(14.0)) API_UNAVAILABLE(macos);
 
 /*!
  * @brief Characteristic type for label namespace used to label the services on an accessory with
  *        multiple services of the same type. The value of the characteristic is one of the values
  *        defined for HMCharacteristicValueLabelNamespace.
  */
-HM_EXTERN NSString * const HMCharacteristicTypeLabelNamespace API_AVAILABLE(ios(10.3), watchos(3.2), tvos(10.2)) API_UNAVAILABLE(macos);
+HM_EXTERN NSString * const HMCharacteristicTypeLabelNamespace API_AVAILABLE(ios(10.3), watchos(3.2), tvos(10.2), macCatalyst(14.0)) API_UNAVAILABLE(macos);
 
 /*!
  * @brief Characteristic type describing the index of the label for the service on accessory with multiple
@@ -520,206 +355,344 @@
  *        For a label namespace of HMCharacteristicValueLabelNamespaceNumeral, label index indicates the arabic
  *        numeral - 1, 2, 3, and so on.
  */
-HM_EXTERN NSString * const HMCharacteristicTypeLabelIndex API_AVAILABLE(ios(10.3), watchos(3.2), tvos(10.2)) API_UNAVAILABLE(macos);
-
-/*!
- * @brief Characteristic type for active status. The value is one of the
- *        values defined for HMCharacteristicValueActivationState.
- */
-HM_EXTERN NSString * const HMCharacteristicTypeActive API_AVAILABLE(ios(10.2), watchos(3.1.1), tvos(10.1)) API_UNAVAILABLE(macos);
+HM_EXTERN NSString * const HMCharacteristicTypeLabelIndex API_AVAILABLE(ios(10.3), watchos(3.2), tvos(10.2), macCatalyst(14.0)) API_UNAVAILABLE(macos);
 
 /*!
  * @brief Characteristic type for air purifier current state. The value is
  *        one of the value defined for HMCharacteristicValueCurrentAirPurifierState.
  */
-HM_EXTERN NSString * const HMCharacteristicTypeCurrentAirPurifierState API_AVAILABLE(ios(10.2), watchos(3.1.1), tvos(10.1)) API_UNAVAILABLE(macos);
+HM_EXTERN NSString * const HMCharacteristicTypeCurrentAirPurifierState API_AVAILABLE(ios(10.2), watchos(3.1.1), tvos(10.1), macCatalyst(14.0)) API_UNAVAILABLE(macos);
 
 /*!
  * @brief Characteristic type for air purifier target state. The value is
  *        one of the value defined for HMCharacteristicValueTargetAirPurifierState.
  */
-HM_EXTERN NSString * const HMCharacteristicTypeTargetAirPurifierState API_AVAILABLE(ios(10.2), watchos(3.1.1), tvos(10.1)) API_UNAVAILABLE(macos);
+HM_EXTERN NSString * const HMCharacteristicTypeTargetAirPurifierState API_AVAILABLE(ios(10.2), watchos(3.1.1), tvos(10.1), macCatalyst(14.0)) API_UNAVAILABLE(macos);
 
 /*!
- * @brief Characteristic type for current fan state. The value is
- *        one of the values defined for HMCharacteristicValueCurrentFanState.
+ * @brief Characteristic type for current slat state. The value is
+ *        one of the values defined for HMCharacteristicValueCurrentSlatState.
  */
-HM_EXTERN NSString * const HMCharacteristicTypeCurrentFanState API_AVAILABLE(ios(10.2), watchos(3.1.1), tvos(10.1)) API_UNAVAILABLE(macos);
+HM_EXTERN NSString * const HMCharacteristicTypeCurrentSlatState API_AVAILABLE(ios(10.2), watchos(3.1.1), tvos(10.1), macCatalyst(14.0)) API_UNAVAILABLE(macos);
 
 /*!
- * @brief Characteristic type for heater/cooler current state. The value is
- *        one of the values defined for HMCharacteristicValueCurrentHeaterCoolerState.
+ * @brief Characteristic type for filter change indication. The value is
+ *        one of the values defined for HMCharacteristicValueFilterChange.
  */
-HM_EXTERN NSString * const HMCharacteristicTypeCurrentHeaterCoolerState API_AVAILABLE(ios(10.2), watchos(3.1.1), tvos(10.1)) API_UNAVAILABLE(macos);
+HM_EXTERN NSString * const HMCharacteristicTypeFilterChangeIndication API_AVAILABLE(ios(10.2), watchos(3.1.1), tvos(10.1), macCatalyst(14.0)) API_UNAVAILABLE(macos);
 
 /*!
- * @brief Characteristic type for humidifier/dehumidifier current state. The value is
- *        one of the values defined for HMCharacteristicValueCurrentHumidifierDehumidifierState.
+ * @brief Characteristic type for filter life level. The value is in percentage units.
  */
-HM_EXTERN NSString * const HMCharacteristicTypeCurrentHumidifierDehumidifierState API_AVAILABLE(ios(10.2), watchos(3.1.1), tvos(10.1)) API_UNAVAILABLE(macos);
+HM_EXTERN NSString * const HMCharacteristicTypeFilterLifeLevel API_AVAILABLE(ios(10.2), watchos(3.1.1), tvos(10.1), macCatalyst(14.0)) API_UNAVAILABLE(macos);
 
 /*!
- * @brief Characteristic type for current slat state. The value is
- *        one of the values defined for HMCharacteristicValueCurrentSlatState.
+ * @brief Characteristic type for resetting filter change indication. The characteristic
+ *        is write-only that takes a boolean value of 1.
  */
-HM_EXTERN NSString * const HMCharacteristicTypeCurrentSlatState API_AVAILABLE(ios(10.2), watchos(3.1.1), tvos(10.1)) API_UNAVAILABLE(macos);
+HM_EXTERN NSString * const HMCharacteristicTypeFilterResetChangeIndication API_AVAILABLE(ios(10.2), watchos(3.1.1), tvos(10.1), macCatalyst(14.0)) API_UNAVAILABLE(macos);
 
 /*!
- * @brief Characteristic type for water level. The value is in percentage units.
+ * @brief Characteristic type for slat type. The value is
+ *        one of the values defined for HMCharacteristicValueSlatType.
  */
-HM_EXTERN NSString * const HMCharacteristicTypeWaterLevel API_AVAILABLE(ios(10.2), watchos(3.1.1), tvos(10.1)) API_UNAVAILABLE(macos);
+HM_EXTERN NSString * const HMCharacteristicTypeSlatType API_AVAILABLE(ios(10.2), watchos(3.1.1), tvos(10.1), macCatalyst(14.0)) API_UNAVAILABLE(macos);
 
 /*!
- * @brief Characteristic type for filter change indication. The value is
- *        one of the values defined for HMCharacteristicValueFilterChange.
+ * @brief Characteristic type for current tilt angle. The value is a float representing the angle in arc degrees.
  */
-HM_EXTERN NSString * const HMCharacteristicTypeFilterChangeIndication API_AVAILABLE(ios(10.2), watchos(3.1.1), tvos(10.1)) API_UNAVAILABLE(macos);
+HM_EXTERN NSString * const HMCharacteristicTypeCurrentTilt API_AVAILABLE(ios(10.2), watchos(3.1.1), tvos(10.1), macCatalyst(14.0)) API_UNAVAILABLE(macos);
 
 /*!
- * @brief Characteristic type for filter life level. The value is in percentage units.
+ * @brief Characteristic type for target tilt angle. The value is a float representing the angle in arc degrees.
  */
-HM_EXTERN NSString * const HMCharacteristicTypeFilterLifeLevel API_AVAILABLE(ios(10.2), watchos(3.1.1), tvos(10.1)) API_UNAVAILABLE(macos);
+HM_EXTERN NSString * const HMCharacteristicTypeTargetTilt API_AVAILABLE(ios(10.2), watchos(3.1.1), tvos(10.1), macCatalyst(14.0)) API_UNAVAILABLE(macos);
 
 /*!
- * @brief Characteristic type for resetting filter change indication. The characteristic
- *        is write-only that takes a boolean value of 1.
+ * @brief Characteristic type for density of ozone. The value of the characteristic is
+ *        in units of micrograms/m^3.
  */
-HM_EXTERN NSString * const HMCharacteristicTypeFilterResetChangeIndication API_AVAILABLE(ios(10.2), watchos(3.1.1), tvos(10.1)) API_UNAVAILABLE(macos);
+HM_EXTERN NSString * const HMCharacteristicTypeOzoneDensity API_AVAILABLE(ios(10.2), watchos(3.1.1), tvos(10.1), macCatalyst(14.0)) API_UNAVAILABLE(macos);
 
 /*!
- * @brief Characteristic type for locking physical controls. The value is
- *        one of the values defined for HMCharacteristicValueLockPhysicalControlsState.
+ * @brief Characteristic type for density of nitrogen dioxide. The value of the characteristic is
+ *        in units of micrograms/m^3.
  */
-HM_EXTERN NSString * const HMCharacteristicTypeLockPhysicalControls API_AVAILABLE(ios(10.2), watchos(3.1.1), tvos(10.1)) API_UNAVAILABLE(macos);
+HM_EXTERN NSString * const HMCharacteristicTypeNitrogenDioxideDensity API_AVAILABLE(ios(10.2), watchos(3.1.1), tvos(10.1), macCatalyst(14.0)) API_UNAVAILABLE(macos);
 
 /*!
- * @brief Characteristic type for swing mode. The value is
- *        one of the values defined for HMCharacteristicValueSwingMode.
+ * @brief Characteristic type for density of sulphur dioxide. The value of the characteristic is
+ *        in units of micrograms/m^3.
  */
-HM_EXTERN NSString * const HMCharacteristicTypeSwingMode API_AVAILABLE(ios(10.2), watchos(3.1.1), tvos(10.1)) API_UNAVAILABLE(macos);
+HM_EXTERN NSString * const HMCharacteristicTypeSulphurDioxideDensity API_AVAILABLE(ios(10.2), watchos(3.1.1), tvos(10.1), macCatalyst(14.0)) API_UNAVAILABLE(macos);
 
 /*!
- * @brief Characteristic type for target heater/cooler state. The value is
- *        one of the values defined for HMCharacteristicValueTargetHeaterCoolerState.
+ * @brief Characteristic type for density of air-particulate matter of size 2.5 micrograms. The
+ *        value of the characteristic is in units of micrograms/m^3.
  */
-HM_EXTERN NSString * const HMCharacteristicTypeTargetHeaterCoolerState API_AVAILABLE(ios(10.2), watchos(3.1.1), tvos(10.1)) API_UNAVAILABLE(macos);
+HM_EXTERN NSString * const HMCharacteristicTypePM2_5Density API_AVAILABLE(ios(10.2), watchos(3.1.1), tvos(10.1), macCatalyst(14.0)) API_UNAVAILABLE(macos);
 
 /*!
- * @brief Characteristic type for target humidifier/dehumidifier state. The value
- *        is one of the values defined for HMCharacteristicValueTargetHumidifierDehumidifierState.
+ * @brief Characteristic type for density of air-particulate matter of size 10 micrograms. The
+ *        value of the characteristic is in units of micrograms/m^3.
  */
-HM_EXTERN NSString * const HMCharacteristicTypeTargetHumidifierDehumidifierState API_AVAILABLE(ios(10.2), watchos(3.1.1), tvos(10.1)) API_UNAVAILABLE(macos);
+HM_EXTERN NSString * const HMCharacteristicTypePM10Density API_AVAILABLE(ios(10.2), watchos(3.1.1), tvos(10.1), macCatalyst(14.0)) API_UNAVAILABLE(macos);
 
 /*!
- * @brief Characteristic type for target fan state. The value is
- *        one of the values defined for HMCharacteristicValueTargetFanState.
+ * @brief Characteristic type for density of volatile organic compounds. The value of the
+ *        characteristic is in units of micrograms/m^3.
  */
-HM_EXTERN NSString * const HMCharacteristicTypeTargetFanState API_AVAILABLE(ios(10.2), watchos(3.1.1), tvos(10.1)) API_UNAVAILABLE(macos);
+HM_EXTERN NSString * const HMCharacteristicTypeVolatileOrganicCompoundDensity API_AVAILABLE(ios(10.2), watchos(3.1.1), tvos(10.1), macCatalyst(14.0)) API_UNAVAILABLE(macos);
 
 /*!
- * @brief Characteristic type for slat type. The value is
- *        one of the values defined for HMCharacteristicValueSlatType.
+ * @brief Characteristic type for program mode. The value of the characteristic is one of the values defined
+ *        for HMCharacteristicValueProgramMode.
  */
-HM_EXTERN NSString * const HMCharacteristicTypeSlatType API_AVAILABLE(ios(10.2), watchos(3.1.1), tvos(10.1)) API_UNAVAILABLE(macos);
+HM_EXTERN NSString * const HMCharacteristicTypeProgramMode API_AVAILABLE(ios(11.2), watchos(4.2), tvos(11.2), macCatalyst(14.0)) API_UNAVAILABLE(macos);
 
 /*!
- * @brief Characteristic type for current tilt angle. The value is a float representing the angle in arc degrees.
+ * @brief Characteristic type for in use. The value of the characteristic is one of the values
+ *        defined for HMCharacteristicValueUsageState.
  */
-HM_EXTERN NSString * const HMCharacteristicTypeCurrentTilt API_AVAILABLE(ios(10.2), watchos(3.1.1), tvos(10.1)) API_UNAVAILABLE(macos);
+HM_EXTERN NSString * const HMCharacteristicTypeInUse API_AVAILABLE(ios(11.2), watchos(4.2), tvos(11.2), macCatalyst(14.0)) API_UNAVAILABLE(macos);
 
 /*!
- * @brief Characteristic type for target tilt angle. The value is a float representing the angle in arc degrees.
+ * @brief Characteristic type for set duration. The value of the characteristic is an int value in
+ *        seconds.
  */
-HM_EXTERN NSString * const HMCharacteristicTypeTargetTilt API_AVAILABLE(ios(10.2), watchos(3.1.1), tvos(10.1)) API_UNAVAILABLE(macos);
+HM_EXTERN NSString * const HMCharacteristicTypeSetDuration API_AVAILABLE(ios(11.2), watchos(4.2), tvos(11.2), macCatalyst(14.0)) API_UNAVAILABLE(macos);
 
 /*!
- * @brief Characteristic type for density of ozone. The value of the characteristic is
- *        in units of micrograms/m^3.
+ * @brief Characteristic type for remaining duration. The value of the characteristic is an int value in
+ *        seconds.
  */
-HM_EXTERN NSString * const HMCharacteristicTypeOzoneDensity API_AVAILABLE(ios(10.2), watchos(3.1.1), tvos(10.1)) API_UNAVAILABLE(macos);
+HM_EXTERN NSString * const HMCharacteristicTypeRemainingDuration API_AVAILABLE(ios(11.2), watchos(4.2), tvos(11.2), macCatalyst(14.0)) API_UNAVAILABLE(macos);
 
 /*!
- * @brief Characteristic type for density of nitrogen dioxide. The value of the characteristic is
- *        in units of micrograms/m^3.
+ * @brief Characteristic type for valve type. The value of the characteristic is one of the values
+ *        defined for HMCharacteristicValueValveType.
  */
-HM_EXTERN NSString * const HMCharacteristicTypeNitrogenDioxideDensity API_AVAILABLE(ios(10.2), watchos(3.1.1), tvos(10.1)) API_UNAVAILABLE(macos);
+HM_EXTERN NSString * const HMCharacteristicTypeValveType API_AVAILABLE(ios(11.2), watchos(4.2), tvos(11.2), macCatalyst(14.0)) API_UNAVAILABLE(macos);
+
 
 /*!
- * @brief Characteristic type for density of sulphur dioxide. The value of the characteristic is
- *        in units of micrograms/m^3.
+ * @brief Characteristic type for brightness. The value of the characteristic is an int value in percent.
  */
-HM_EXTERN NSString * const HMCharacteristicTypeSulphurDioxideDensity API_AVAILABLE(ios(10.2), watchos(3.1.1), tvos(10.1)) API_UNAVAILABLE(macos);
+HM_EXTERN NSString * const HMCharacteristicTypeBrightness API_AVAILABLE(ios(8.0), watchos(2.0), tvos(10.0), macCatalyst(14.0)) API_UNAVAILABLE(macos);
 
 /*!
- * @brief Characteristic type for density of air-particulate matter of size 2.5 micrograms. The
- *        value of the characteristic is in units of micrograms/m^3.
+ * @brief Characteristic type for cooling threshold. The value of the characteristic is a float value in Celsius.
  */
-HM_EXTERN NSString * const HMCharacteristicTypePM2_5Density API_AVAILABLE(ios(10.2), watchos(3.1.1), tvos(10.1)) API_UNAVAILABLE(macos);
+HM_EXTERN NSString * const HMCharacteristicTypeCoolingThreshold API_AVAILABLE(ios(8.0), watchos(2.0), tvos(10.0), macCatalyst(14.0)) API_UNAVAILABLE(macos);
 
 /*!
- * @brief Characteristic type for density of air-particulate matter of size 10 micrograms. The
- *        value of the characteristic is in units of micrograms/m^3.
+ * @brief Characteristic type for current door state. The value of the characteristic is one of the values defined for HMCharacteristicValueDoorState.
  */
-HM_EXTERN NSString * const HMCharacteristicTypePM10Density API_AVAILABLE(ios(10.2), watchos(3.1.1), tvos(10.1)) API_UNAVAILABLE(macos);
+HM_EXTERN NSString * const HMCharacteristicTypeCurrentDoorState API_AVAILABLE(ios(8.0), watchos(2.0), tvos(10.0), macCatalyst(14.0)) API_UNAVAILABLE(macos);
 
 /*!
- * @brief Characteristic type for density of volatile organic compounds. The value of the
- *        characteristic is in units of micrograms/m^3.
+ * @brief Characteristic type for current heating/cooling. The value of the characteristic is one of the values defined for HMCharacteristicValueCurrentHeatingCooling.
  */
-HM_EXTERN NSString * const HMCharacteristicTypeVolatileOrganicCompoundDensity API_AVAILABLE(ios(10.2), watchos(3.1.1), tvos(10.1)) API_UNAVAILABLE(macos);
+HM_EXTERN NSString * const HMCharacteristicTypeCurrentHeatingCooling API_AVAILABLE(ios(8.0), watchos(2.0), tvos(10.0), macCatalyst(14.0)) API_UNAVAILABLE(macos);
 
 /*!
- * @brief Characteristic type for dehumidifier threshold. The value of the characteristic is
- *        a float value in percent.
+ * @brief Characteristic type for current relative humidity. The value of the characteristic is a float value in percent.
  */
-HM_EXTERN NSString * const HMCharacteristicTypeDehumidifierThreshold API_AVAILABLE(ios(10.2), watchos(3.1.1), tvos(10.1)) API_UNAVAILABLE(macos);
+HM_EXTERN NSString * const HMCharacteristicTypeCurrentRelativeHumidity API_AVAILABLE(ios(8.0), watchos(2.0), tvos(10.0), macCatalyst(14.0)) API_UNAVAILABLE(macos);
 
 /*!
- * @brief Characteristic type for humidifier threshold. The value of the characteristic is
- *        a float value in percent.
+ * @brief Characteristic type for current temperature. The value of the characteristic is a float value in Celsius.
  */
-HM_EXTERN NSString * const HMCharacteristicTypeHumidifierThreshold API_AVAILABLE(ios(10.2), watchos(3.1.1), tvos(10.1)) API_UNAVAILABLE(macos);
+HM_EXTERN NSString * const HMCharacteristicTypeCurrentTemperature API_AVAILABLE(ios(8.0), watchos(2.0), tvos(10.0), macCatalyst(14.0)) API_UNAVAILABLE(macos);
 
 /*!
- * @brief Characteristic type for color temperature. The value of the characteristic is
- *        an int representing the mired value of the color temperature.
+ * @brief Characteristic type for heating threshold. The value of the characteristic is a float value in Celsius.
  */
-HM_EXTERN NSString * const HMCharacteristicTypeColorTemperature API_AVAILABLE(ios(11.0), watchos(4.0), tvos(11.0)) API_UNAVAILABLE(macos);
+HM_EXTERN NSString * const HMCharacteristicTypeHeatingThreshold API_AVAILABLE(ios(8.0), watchos(2.0), tvos(10.0), macCatalyst(14.0)) API_UNAVAILABLE(macos);
 
 /*!
- * @brief Characteristic type for program mode. The value of the characteristic is one of the values defined
- *        for HMCharacteristicValueProgramMode.
+ * @brief Characteristic type for hue. The value of the characteristic is a float value in arc degrees.
  */
-HM_EXTERN NSString * const HMCharacteristicTypeProgramMode API_AVAILABLE(ios(11.2), watchos(4.2), tvos(11.2)) API_UNAVAILABLE(macos);
+HM_EXTERN NSString * const HMCharacteristicTypeHue API_AVAILABLE(ios(8.0), watchos(2.0), tvos(10.0), macCatalyst(14.0)) API_UNAVAILABLE(macos);
 
 /*!
- * @brief Characteristic type for in use. The value of the characteristic is one of the values
- *        defined for HMCharacteristicValueUsageState.
+ * @brief Characteristic type for current lock mechanism state. The value of the characteristic is one of the values defined for HMCharacteristicValueLockMechanismState.
  */
-HM_EXTERN NSString * const HMCharacteristicTypeInUse API_AVAILABLE(ios(11.2), watchos(4.2), tvos(11.2)) API_UNAVAILABLE(macos);
+HM_EXTERN NSString * const HMCharacteristicTypeCurrentLockMechanismState API_AVAILABLE(ios(8.0), watchos(2.0), tvos(10.0), macCatalyst(14.0)) API_UNAVAILABLE(macos);
 
 /*!
- * @brief Characteristic type for set duration. The value of the characteristic is an int value in
- *        seconds.
+ * @brief Characteristic type for target lock mechanism state. The value of the characteristic is one of the values defined for HMCharacteristicValueTargetLockMechanismState.
  */
-HM_EXTERN NSString * const HMCharacteristicTypeSetDuration API_AVAILABLE(ios(11.2), watchos(4.2), tvos(11.2)) API_UNAVAILABLE(macos);
+HM_EXTERN NSString * const HMCharacteristicTypeTargetLockMechanismState API_AVAILABLE(ios(8.0), watchos(2.0), tvos(10.0), macCatalyst(14.0)) API_UNAVAILABLE(macos);
 
 /*!
- * @brief Characteristic type for remaining duration. The value of the characteristic is an int value in
- *        seconds.
+ * @brief Characteristic type for name. The value of the characteristic is a string.
  */
-HM_EXTERN NSString * const HMCharacteristicTypeRemainingDuration API_AVAILABLE(ios(11.2), watchos(4.2), tvos(11.2)) API_UNAVAILABLE(macos);
+HM_EXTERN NSString * const HMCharacteristicTypeName API_AVAILABLE(ios(8.0), watchos(2.0), tvos(10.0), macCatalyst(14.0)) API_UNAVAILABLE(macos);
 
 /*!
- * @brief Characteristic type for valve type. The value of the characteristic is one of the values
- *        defined for HMCharacteristicValueValveType.
+ * @brief Characteristic type for obstruction detected. The value of the characteristic is a boolean.
+ */
+HM_EXTERN NSString * const HMCharacteristicTypeObstructionDetected API_AVAILABLE(ios(8.0), watchos(2.0), tvos(10.0), macCatalyst(14.0)) API_UNAVAILABLE(macos);
+
+/*!
+ * @brief Characteristic type for power state. The value of the characteristic is a boolean.
+ */
+HM_EXTERN NSString * const HMCharacteristicTypePowerState API_AVAILABLE(ios(8.0), watchos(2.0), tvos(10.0), macCatalyst(14.0)) API_UNAVAILABLE(macos);
+
+/*!
+ * @brief Characteristic type for rotation direction. The value of the characteristic is one of the values defined for HMCharacteristicValueRotationDirection.
+ */
+HM_EXTERN NSString * const HMCharacteristicTypeRotationDirection API_AVAILABLE(ios(8.0), watchos(2.0), tvos(10.0), macCatalyst(14.0)) API_UNAVAILABLE(macos);
+
+/*!
+ * @brief Characteristic type for rotation speed. The value of the characteristic is a float.
+ */
+HM_EXTERN NSString * const HMCharacteristicTypeRotationSpeed API_AVAILABLE(ios(8.0), watchos(2.0), tvos(10.0), macCatalyst(14.0)) API_UNAVAILABLE(macos);
+
+/*!
+ * @brief Characteristic type for saturation. The value of the characteristic is a float value in percent.
+ */
+HM_EXTERN NSString * const HMCharacteristicTypeSaturation API_AVAILABLE(ios(8.0), watchos(2.0), tvos(10.0), macCatalyst(14.0)) API_UNAVAILABLE(macos);
+
+/*!
+ * @brief Characteristic type for target door state. The value of the characteristic is one of the values defined for HMCharacteristicValueTargetDoorState.
+ */
+HM_EXTERN NSString * const HMCharacteristicTypeTargetDoorState API_AVAILABLE(ios(8.0), watchos(2.0), tvos(10.0), macCatalyst(14.0)) API_UNAVAILABLE(macos);
+
+/*!
+ * @brief Characteristic type for target heating/cooling. The value of the characteristic is one of the values defined for HMCharacteristicValueHeatingCooling.
+ */
+HM_EXTERN NSString * const HMCharacteristicTypeTargetHeatingCooling API_AVAILABLE(ios(8.0), watchos(2.0), tvos(10.0), macCatalyst(14.0)) API_UNAVAILABLE(macos);
+
+/*!
+ * @brief Characteristic type for target temperature. The value of the characteristic is a float value in Celsius.
+ */
+HM_EXTERN NSString * const HMCharacteristicTypeTargetTemperature API_AVAILABLE(ios(8.0), watchos(2.0), tvos(10.0), macCatalyst(14.0)) API_UNAVAILABLE(macos);
+
+/*!
+ * @brief Characteristic type for temperature units. The value of the characteristic is one of the values defined for HMCharacteristicValueTemperatureUnit.
+ */
+HM_EXTERN NSString * const HMCharacteristicTypeTemperatureUnits API_AVAILABLE(ios(8.0), watchos(2.0), tvos(10.0), macCatalyst(14.0)) API_UNAVAILABLE(macos);
+
+/*!
+ * @brief Characteristic type for version. The value of the characteristic is a string.
+ */
+HM_EXTERN NSString * const HMCharacteristicTypeVersion API_AVAILABLE(ios(8.0), watchos(2.0), tvos(10.0), macCatalyst(14.0)) API_UNAVAILABLE(macos);
+
+/*!
+ * @brief Characteristic type for battery level. The value of the characteristic is a uint8 value in percent.
+ */
+HM_EXTERN NSString * const HMCharacteristicTypeBatteryLevel API_AVAILABLE(ios(9.0), watchos(2.0), tvos(10.0), macCatalyst(14.0)) API_UNAVAILABLE(macos);
+
+/*!
+ * @brief Characteristic type for current light level. The value of the characteristic is a float value in lux.
+ */
+HM_EXTERN NSString * const HMCharacteristicTypeCurrentLightLevel API_AVAILABLE(ios(9.0), watchos(2.0), tvos(10.0), macCatalyst(14.0)) API_UNAVAILABLE(macos);
+
+/*!
+ * @brief Characteristic type for input event. The value of the characteristic is one of the values defined for HMCharacteristicValueInputEvent.
+ */
+HM_EXTERN NSString * const HMCharacteristicTypeInputEvent API_AVAILABLE(ios(9.0), watchos(2.0), tvos(10.0), macCatalyst(14.0)) API_UNAVAILABLE(macos);
+
+/*!
+ * @brief Characteristic type for smoke detected. The value of the characteristic is one of the values defined for HMCharacteristicValueSmokeDetectionStatus.
+ */
+HM_EXTERN NSString * const HMCharacteristicTypeSmokeDetected API_AVAILABLE(ios(9.0), watchos(2.0), tvos(10.0), macCatalyst(14.0)) API_UNAVAILABLE(macos);
+
+/*!
+ * @brief Characteristic type for status low battery. The value of the characteristic is one of the values defined for HMCharacteristicValueBatteryStatus.
+ */
+HM_EXTERN NSString * const HMCharacteristicTypeStatusLowBattery API_AVAILABLE(ios(9.0), watchos(2.0), tvos(10.0), macCatalyst(14.0)) API_UNAVAILABLE(macos);
+
+/*!
+ * @brief Characteristic type for charging state. The value of the characteristic is one of the values defined for HMCharacteristicValueChargingState.
+ */
+HM_EXTERN NSString * const HMCharacteristicTypeChargingState API_AVAILABLE(ios(9.0), watchos(2.0), tvos(10.0), macCatalyst(14.0)) API_UNAVAILABLE(macos);
+
+/*!
+ * @brief Characteristic type for lock physical controls. The value of the characteristic is one of the values defined for HMCharacteristicValueLockPhysicalControlsState.
+ */
+HM_EXTERN NSString * const HMCharacteristicTypeLockPhysicalControls API_AVAILABLE(ios(10.2), watchos(3.1.1), tvos(10.1), macCatalyst(14.0)) API_UNAVAILABLE(macos);
+
+/*!
+ * @brief Characteristic type for current fan state. The value of the characteristic is one of the values defined for HMCharacteristicValueCurrentFanState.
+ */
+HM_EXTERN NSString * const HMCharacteristicTypeCurrentFanState API_AVAILABLE(ios(10.2), watchos(3.1.1), tvos(10.1), macCatalyst(14.0)) API_UNAVAILABLE(macos);
+
+/*!
+ * @brief Characteristic type for active. The value of the characteristic is one of the values defined for HMCharacteristicValueActivationState.
+ */
+HM_EXTERN NSString * const HMCharacteristicTypeActive API_AVAILABLE(ios(10.2), watchos(3.1.1), tvos(10.1), macCatalyst(14.0)) API_UNAVAILABLE(macos);
+
+/*!
+ * @brief Characteristic type for current heater-cooler state. The value of the characteristic is one of the values defined for HMCharacteristicValueCurrentHeaterCoolerState.
+ */
+HM_EXTERN NSString * const HMCharacteristicTypeCurrentHeaterCoolerState API_AVAILABLE(ios(10.2), watchos(3.1.1), tvos(10.1), macCatalyst(14.0)) API_UNAVAILABLE(macos);
+
+/*!
+ * @brief Characteristic type for target heater-cooler state. The value of the characteristic is one of the values defined for HMCharacteristicValueTargetHeaterCoolerState.
+ */
+HM_EXTERN NSString * const HMCharacteristicTypeTargetHeaterCoolerState API_AVAILABLE(ios(10.2), watchos(3.1.1), tvos(10.1), macCatalyst(14.0)) API_UNAVAILABLE(macos);
+
+/*!
+ * @brief Characteristic type for current humidifier-dehumidifier state. The value of the characteristic is one of the values defined for HMCharacteristicValueCurrentHumidifierDehumidifierState.
+ */
+HM_EXTERN NSString * const HMCharacteristicTypeCurrentHumidifierDehumidifierState API_AVAILABLE(ios(10.2), watchos(3.1.1), tvos(10.1), macCatalyst(14.0)) API_UNAVAILABLE(macos);
+
+/*!
+ * @brief Characteristic type for target humidifier-dehumidifier state. The value of the characteristic is one of the values defined for HMCharacteristicValueTargetHumidifierDehumidifierState.
+ */
+HM_EXTERN NSString * const HMCharacteristicTypeTargetHumidifierDehumidifierState API_AVAILABLE(ios(10.2), watchos(3.1.1), tvos(10.1), macCatalyst(14.0)) API_UNAVAILABLE(macos);
+
+/*!
+ * @brief Characteristic type for water level. The value of the characteristic is a float value in percent.
+ */
+HM_EXTERN NSString * const HMCharacteristicTypeWaterLevel API_AVAILABLE(ios(10.2), watchos(3.1.1), tvos(10.1), macCatalyst(14.0)) API_UNAVAILABLE(macos);
+
+/*!
+ * @brief Characteristic type for swing mode. The value of the characteristic is one of the values defined for HMCharacteristicValueSwingMode.
+ */
+HM_EXTERN NSString * const HMCharacteristicTypeSwingMode API_AVAILABLE(ios(10.2), watchos(3.1.1), tvos(10.1), macCatalyst(14.0)) API_UNAVAILABLE(macos);
+
+/*!
+ * @brief Characteristic type for target fan state. The value of the characteristic is one of the values defined for HMCharacteristicValueTargetFanState.
+ */
+HM_EXTERN NSString * const HMCharacteristicTypeTargetFanState API_AVAILABLE(ios(10.2), watchos(3.1.1), tvos(10.1), macCatalyst(14.0)) API_UNAVAILABLE(macos);
+
+/*!
+ * @brief Characteristic type for dehumidifier threshold. The value of the characteristic is a float value in percent.
+ */
+HM_EXTERN NSString * const HMCharacteristicTypeDehumidifierThreshold API_AVAILABLE(ios(10.2), watchos(3.1.1), tvos(10.1), macCatalyst(14.0)) API_UNAVAILABLE(macos);
+
+/*!
+ * @brief Characteristic type for humidifier threshold. The value of the characteristic is a float value in percent.
+ */
+HM_EXTERN NSString * const HMCharacteristicTypeHumidifierThreshold API_AVAILABLE(ios(10.2), watchos(3.1.1), tvos(10.1), macCatalyst(14.0)) API_UNAVAILABLE(macos);
+
+/*!
+ * @brief Characteristic type for color temperature. The value of the characteristic is an int.
+ */
+HM_EXTERN NSString * const HMCharacteristicTypeColorTemperature API_AVAILABLE(ios(11.0), watchos(4.0), tvos(11.0), macCatalyst(14.0)) API_UNAVAILABLE(macos);
+
+/*!
+ * @brief Characteristic type for is configured. The value of the characteristic is one of the values defined for HMCharacteristicValueConfigurationState.
+ */
+HM_EXTERN NSString * const HMCharacteristicTypeIsConfigured API_AVAILABLE(ios(11.2), watchos(4.2), tvos(11.2), macCatalyst(14.0)) API_UNAVAILABLE(macos);
+
+/*!
+ * @brief Characteristic type for volume. The value of the characteristic is a uint8 value in percent.
+ */
+HM_EXTERN NSString * const HMCharacteristicTypeVolume API_AVAILABLE(ios(10.0), watchos(3.0), tvos(10.0), macCatalyst(14.0)) API_UNAVAILABLE(macos);
+
+/*!
+ * @brief Characteristic type for mute. The value of the characteristic is a boolean.
  */
-HM_EXTERN NSString * const HMCharacteristicTypeValveType API_AVAILABLE(ios(11.2), watchos(4.2), tvos(11.2)) API_UNAVAILABLE(macos);
+HM_EXTERN NSString * const HMCharacteristicTypeMute API_AVAILABLE(ios(10.0), watchos(3.0), tvos(10.0), macCatalyst(14.0)) API_UNAVAILABLE(macos);
 
 /*!
- * @brief Characteristic type for is-configured. The value of the characteristic is one of the values
- *        defined for HMCharacteristicValueConfigurationState.
+ * @brief Characteristic type for night vision. The value of the characteristic is a boolean.
  */
-HM_EXTERN NSString * const HMCharacteristicTypeIsConfigured API_AVAILABLE(ios(11.2), watchos(4.2), tvos(11.2)) API_UNAVAILABLE(macos);
+HM_EXTERN NSString * const HMCharacteristicTypeNightVision API_AVAILABLE(ios(10.0), watchos(3.0), tvos(10.0), macCatalyst(14.0)) API_UNAVAILABLE(macos);
 
 NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMCharacteristicWriteAction.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMCharacteristicWriteAction.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMCharacteristicWriteAction.h	2020-03-06 13:48:36.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMCharacteristicWriteAction.h	2020-06-18 10:47:26.000000000 -0400
@@ -17,7 +17,7 @@
  * @brief This class is used to represent an entry in an action set that writes a specific
  *        value to a characteristic.
  */
-HM_EXTERN API_AVAILABLE(ios(8.0), watchos(2.0), tvos(10.0)) API_UNAVAILABLE(macos)
+HM_EXTERN API_AVAILABLE(ios(8.0), watchos(2.0), tvos(10.0), macCatalyst(14.0)) API_UNAVAILABLE(macos)
 @interface HMCharacteristicWriteAction<TargetValueType : id<NSCopying>> : HMAction
 
 - (instancetype)init NS_UNAVAILABLE;
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMDefines.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMDefines.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMDefines.h	2020-03-06 13:48:36.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMDefines.h	2020-06-18 10:47:26.000000000 -0400
@@ -16,4 +16,4 @@
 /*!
  * @brief A generic handler for callbacks containing a single error parameter.
  */
-typedef void (^HMErrorBlock)(NSError * _Nullable error) API_AVAILABLE(ios(13.0), watchos(6.0), tvos(13.0)) API_UNAVAILABLE(macos);
+typedef void (^HMErrorBlock)(NSError * _Nullable error) API_AVAILABLE(ios(13.0), watchos(6.0), tvos(13.0), macCatalyst(14.0)) API_UNAVAILABLE(macos);
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMDurationEvent.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMDurationEvent.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMDurationEvent.h	2020-03-06 13:48:35.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMDurationEvent.h	2020-06-18 10:47:26.000000000 -0400
@@ -12,7 +12,7 @@
 /*!
  * @brief This class is used to represent a duration of time.
  */
-HM_EXTERN API_AVAILABLE(ios(11.0), watchos(4.0), tvos(11.0)) API_UNAVAILABLE(macos)
+HM_EXTERN API_AVAILABLE(ios(11.0), watchos(4.0), tvos(11.0), macCatalyst(14.0)) API_UNAVAILABLE(macos)
 @interface HMDurationEvent : HMTimeEvent <NSCopying, NSMutableCopying>
 
 - (instancetype)init NS_UNAVAILABLE;
@@ -37,7 +37,7 @@
 /*!
  * @brief This class is used to represent a duration of time.
  */
-HM_EXTERN API_AVAILABLE(ios(11.0), watchos(4.0), tvos(11.0)) API_UNAVAILABLE(macos)
+HM_EXTERN API_AVAILABLE(ios(11.0), watchos(4.0), tvos(11.0), macCatalyst(14.0)) API_UNAVAILABLE(macos)
 @interface HMMutableDurationEvent : HMDurationEvent
 
 - (instancetype)init NS_UNAVAILABLE;
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMError.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMError.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMError.h	2020-05-02 22:40:57.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMError.h	2020-06-18 10:42:19.000000000 -0400
@@ -10,7 +10,7 @@
 
 NS_ASSUME_NONNULL_BEGIN
 
-HM_EXTERN NSString * const HMErrorDomain API_AVAILABLE(ios(8.0)) API_UNAVAILABLE(macos);
+HM_EXTERN NSString * const HMErrorDomain API_AVAILABLE(ios(8.0), macCatalyst(14.0)) API_UNAVAILABLE(macos);
 
 /*!
  * @brief This enumeration describes the possible error constants that can be
@@ -111,11 +111,15 @@
     HMErrorCodeNoHomeHub                               API_AVAILABLE(ios(11.0)) = 91,
     HMErrorCodeNoCompatibleHomeHub                     API_AVAILABLE(ios(11.0)) = 92,
     HMErrorCodeIncompatibleAccessory                   API_AVAILABLE(ios(11.3)) = 93,
-    HMErrorCodeIncompatibleHomeHub                     API_DEPRECATED_WITH_REPLACEMENT("HMErrorCodeNoCompatibleHomeHub", ios(11.0, 11.0), watchos(4.0, 4.0), tvos(11.0, 11.0)) API_UNAVAILABLE(macos) = HMErrorCodeNoCompatibleHomeHub,
+    HMErrorCodeIncompatibleHomeHub                     API_DEPRECATED_WITH_REPLACEMENT("HMErrorCodeNoCompatibleHomeHub", ios(11.0, 11.0), watchos(4.0, 4.0), tvos(11.0, 11.0)) API_UNAVAILABLE(macos, macCatalyst) = HMErrorCodeNoCompatibleHomeHub,
     HMErrorCodeObjectWithSimilarNameExists             API_AVAILABLE(ios(12.0)) = 95,
     HMErrorCodeOwnershipFailure                        API_AVAILABLE(ios(13.0)) = 96,
     HMErrorCodeMaximumAccessoriesOfTypeInHome          API_AVAILABLE(ios(13.0)) = 97,
     HMErrorCodeWiFiCredentialGenerationFailed          API_AVAILABLE(ios(13.0)) = 98,
-} API_AVAILABLE(ios(8.0), watchos(2.0), tvos(10.0)) API_UNAVAILABLE(macos);
+    HMErrorCodeEnterpriseNetworkNotSupported           API_AVAILABLE(ios(14.0)) = 99,
+    HMErrorCodeTimedOutWaitingForAccessory             API_AVAILABLE(ios(14.0)) = 100,
+    HMErrorCodeAccessoryCommunicationFailure           API_AVAILABLE(ios(14.0)) = 101,
+    HMErrorCodeFailedToJoinNetwork                     API_AVAILABLE(ios(14.0)) = 102,
+} API_AVAILABLE(ios(8.0), watchos(2.0), tvos(10.0), macCatalyst(14.0)) API_UNAVAILABLE(macos);
 
 NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMEvent.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMEvent.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMEvent.h	2020-03-06 13:48:36.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMEvent.h	2020-06-18 10:47:26.000000000 -0400
@@ -15,7 +15,7 @@
 /*!
  * @brief This class is used to represent a generic HomeKit event.
  */
-HM_EXTERN API_AVAILABLE(ios(9.0), watchos(2.0), tvos(10.0)) API_UNAVAILABLE(macos)
+HM_EXTERN API_AVAILABLE(ios(9.0), watchos(2.0), tvos(10.0), macCatalyst(14.0)) API_UNAVAILABLE(macos)
 @interface HMEvent : NSObject
 
 /*!
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMEventTrigger.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMEventTrigger.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMEventTrigger.h	2020-05-02 22:38:12.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMEventTrigger.h	2020-06-18 10:42:19.000000000 -0400
@@ -26,17 +26,17 @@
 /*!
  * @brief Specifies the key path for a characteristic in a NSPredicate
  */
-HM_EXTERN NSString * const HMCharacteristicKeyPath API_AVAILABLE(ios(9.0), watchos(2.0), tvos(10.0)) API_UNAVAILABLE(macos);
+HM_EXTERN NSString * const HMCharacteristicKeyPath API_AVAILABLE(ios(9.0), watchos(2.0), tvos(10.0), macCatalyst(14.0)) API_UNAVAILABLE(macos);
 
 /*!
  * @brief Specifies the key path for a characteristic value in a NSPredicate
  */
-HM_EXTERN NSString * const HMCharacteristicValueKeyPath API_AVAILABLE(ios(9.0), watchos(2.0), tvos(10.0)) API_UNAVAILABLE(macos);
+HM_EXTERN NSString * const HMCharacteristicValueKeyPath API_AVAILABLE(ios(9.0), watchos(2.0), tvos(10.0), macCatalyst(14.0)) API_UNAVAILABLE(macos);
 
 /*!
  * @brief Specifies the key path for a presence event in a NSPredicate
  */
-HM_EXTERN NSString * const HMPresenceKeyPath API_AVAILABLE(ios(11.0), watchos(4.0), tvos(11.0)) API_UNAVAILABLE(macos);
+HM_EXTERN NSString * const HMPresenceKeyPath API_AVAILABLE(ios(11.0), watchos(4.0), tvos(11.0), macCatalyst(14.0)) API_UNAVAILABLE(macos);
 
 
 /*!
@@ -44,7 +44,7 @@
  *
  * @discussion This class represents a trigger that is based on events.
  */
-HM_EXTERN API_AVAILABLE(ios(9.0), watchos(2.0), tvos(10.0)) API_UNAVAILABLE(macos)
+HM_EXTERN API_AVAILABLE(ios(9.0), watchos(2.0), tvos(10.0), macCatalyst(14.0)) API_UNAVAILABLE(macos)
 @interface HMEventTrigger : HMTrigger
 
 - (instancetype)init NS_UNAVAILABLE;
@@ -226,7 +226,7 @@
  *
  * @return Predicate object representing a condition to evaluate before executing the action set.
  */
-+ (NSPredicate *)predicateForEvaluatingTriggerOccurringBeforeSignificantEvent:(HMSignificantTimeEvent *)significantEvent API_AVAILABLE(ios(11.0), watchos(4.0), tvos(11.0));
++ (NSPredicate *)predicateForEvaluatingTriggerOccurringBeforeSignificantEvent:(HMSignificantTimeEvent *)significantEvent API_AVAILABLE(ios(11.0), watchos(4.0), tvos(11.0), macCatalyst(14.0));
 
 /*!
  * @brief Creates a predicate that will evaluate whether the event occurred after a significant event.
@@ -250,7 +250,7 @@
  *
  * @return Predicate object representing a condition to evaluate before executing the action set.
  */
-+ (NSPredicate *)predicateForEvaluatingTriggerOccurringAfterSignificantEvent:(HMSignificantTimeEvent *)significantEvent API_AVAILABLE(ios(11.0), watchos(4.0), tvos(11.0));
++ (NSPredicate *)predicateForEvaluatingTriggerOccurringAfterSignificantEvent:(HMSignificantTimeEvent *)significantEvent API_AVAILABLE(ios(11.0), watchos(4.0), tvos(11.0), macCatalyst(14.0));
 
 /*!
  * @brief Creates a predicate that will evaluate whether the event occurred between two significant events.
@@ -262,7 +262,7 @@
  * @return Predicate object representing a condition to evaluate before executing the action set.
  */
 + (NSPredicate *)predicateForEvaluatingTriggerOccurringBetweenSignificantEvent:(HMSignificantTimeEvent *)firstSignificantEvent
-                                                        secondSignificantEvent:(HMSignificantTimeEvent *)secondSignificantEvent API_AVAILABLE(ios(11.0), watchos(4.0), tvos(11.0));
+                                                        secondSignificantEvent:(HMSignificantTimeEvent *)secondSignificantEvent API_AVAILABLE(ios(11.0), watchos(4.0), tvos(11.0), macCatalyst(14.0));
 
 /*!
  * @brief Creates a predicate that will evaluate whether the event occurred before the time specified.
@@ -301,7 +301,7 @@
  * @return Predicate object representing a condition to evaluate before executing the action set.
  */
 + (NSPredicate *)predicateForEvaluatingTriggerOccurringBetweenDateWithComponents:(NSDateComponents *)firstDateComponents
-                                                        secondDateWithComponents:(NSDateComponents *)secondDateWithComponents API_AVAILABLE(ios(11.0), watchos(4.0), tvos(11.0));
+                                                        secondDateWithComponents:(NSDateComponents *)secondDateWithComponents API_AVAILABLE(ios(11.0), watchos(4.0), tvos(11.0), macCatalyst(14.0));
 
 /*!
  * @brief Creates a predicate that will evaluate whether a characteristic value is related to the specified value.
@@ -327,7 +327,7 @@
  *
  * @return Predicate object representing a condition to evaluate before executing the action set.
  */
-+ (NSPredicate *)predicateForEvaluatingTriggerWithPresence:(HMPresenceEvent *)presenceEvent API_AVAILABLE(ios(11.0), watchos(4.0), tvos(11.0));
++ (NSPredicate *)predicateForEvaluatingTriggerWithPresence:(HMPresenceEvent *)presenceEvent API_AVAILABLE(ios(11.0), watchos(4.0), tvos(11.0), macCatalyst(14.0));
 
 @end
 
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMEventTriggerActivationState.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMEventTriggerActivationState.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMEventTriggerActivationState.h	2020-03-06 13:48:35.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMEventTriggerActivationState.h	2020-06-18 10:47:26.000000000 -0400
@@ -13,7 +13,7 @@
 /*!
  * @abstract This enumeration describes the current activation state of the event trigger.
  */
-API_AVAILABLE(ios(11.0), watchos(4.0), tvos(11.0)) API_UNAVAILABLE(macos)
+API_AVAILABLE(ios(11.0), watchos(4.0), tvos(11.0), macCatalyst(14.0)) API_UNAVAILABLE(macos)
 typedef NS_ENUM(NSUInteger, HMEventTriggerActivationState)
 {
     /*!
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMHome.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMHome.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMHome.h	2020-03-06 13:48:35.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMHome.h	2020-06-18 10:42:19.000000000 -0400
@@ -36,7 +36,7 @@
     HMHomeHubStateNotAvailable = 0,
     HMHomeHubStateConnected,
     HMHomeHubStateDisconnected
-} API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(macos);
+} API_AVAILABLE(ios(11.0), macCatalyst(14.0)) API_UNAVAILABLE(macos);
 
 /*!
  * @brief Represents a home.
@@ -46,7 +46,7 @@
  *             all the rooms, zones, service groups, users, triggers, and action sets in
  *             the home.
  */
-HM_EXTERN API_AVAILABLE(ios(8.0), watchos(2.0), tvos(10.0)) API_UNAVAILABLE(macos)
+HM_EXTERN API_AVAILABLE(ios(8.0), watchos(2.0), tvos(10.0), macCatalyst(14.0)) API_UNAVAILABLE(macos)
 @interface HMHome : NSObject
 
 - (instancetype)init NS_UNAVAILABLE;
@@ -168,7 +168,7 @@
  *                   The NSError provides more information on the status of the request, error
  *                   will be nil on success.
  */
-- (void)addAndSetupAccessoriesWithCompletionHandler:(void (^)(NSError * __nullable error))completion API_AVAILABLE(ios(10.0)) API_UNAVAILABLE(watchos, tvos);
+- (void)addAndSetupAccessoriesWithCompletionHandler:(void (^)(NSError * __nullable error))completion API_AVAILABLE(ios(10.0)) API_UNAVAILABLE(macos, macCatalyst) API_UNAVAILABLE(watchos, tvos);
 
 /*!
  * @brief Add accessory with the given setup payload to the home.
@@ -179,12 +179,12 @@
  *                   The NSError provides more information on the status of the request, error
  *                   will be nil on success.
  */
-- (void)addAndSetupAccessoriesWithPayload:(HMAccessorySetupPayload *)payload completionHandler:(void (^)(NSArray<HMAccessory *>* __nullable accessories, NSError * __nullable error))completion API_AVAILABLE(ios(11.3)) API_UNAVAILABLE(watchos, tvos);
+- (void)addAndSetupAccessoriesWithPayload:(HMAccessorySetupPayload *)payload completionHandler:(void (^)(NSArray<HMAccessory *>* __nullable accessories, NSError * __nullable error))completion API_AVAILABLE(ios(11.3)) API_UNAVAILABLE(macos, macCatalyst) API_UNAVAILABLE(watchos, tvos);
 
 /*!
  * @brief True if this home supports all of the requirements for adding a network router.
  */
-@property (readonly, assign, nonatomic) BOOL supportsAddingNetworkRouter API_AVAILABLE(ios(13.2), watchos(6.1), tvos(13.2)) API_UNAVAILABLE(macos);
+@property (readonly, assign, nonatomic) BOOL supportsAddingNetworkRouter API_AVAILABLE(ios(13.2), watchos(6.1), tvos(13.2)) API_UNAVAILABLE(macCatalyst, macos);
 
 @end
 
@@ -194,12 +194,12 @@
 /*!
  * @brief HMUser object representing the current user of the home.
  */
-@property(readonly, strong, nonatomic) HMUser *currentUser API_AVAILABLE(ios(9.0));
+@property(readonly, strong, nonatomic) HMUser *currentUser API_AVAILABLE(ios(9.0), macCatalyst(14.0));
 
 /*!
  * @brief Array of HMUser objects that represent all users associated with the home.
  */
-@property(readonly, copy, nonatomic) NSArray<HMUser *> *users API_DEPRECATED("No longer supported.", ios(8.0, 9.0)) API_UNAVAILABLE(watchos, tvos);
+@property(readonly, copy, nonatomic) NSArray<HMUser *> *users API_DEPRECATED("No longer supported.", ios(8.0, 9.0)) API_UNAVAILABLE(watchos, tvos, macCatalyst);
 
 /*!
  * @brief Presents a view controller to manage users of the home.
@@ -212,7 +212,7 @@
  *                   will be nil on success. If the user does not have administrator privileges the error code will be set to
  *                   HMErrorCodeInsufficientPrivileges.
  */
-- (void)manageUsersWithCompletionHandler:(void (^)(NSError * __nullable error))completion API_AVAILABLE(ios(9.0)) API_UNAVAILABLE(watchos, tvos);
+- (void)manageUsersWithCompletionHandler:(void (^)(NSError * __nullable error))completion API_AVAILABLE(ios(9.0), macCatalyst(14.0)) API_UNAVAILABLE(watchos, tvos);
 
 /*!
  * @brief Adds a user to the home.
@@ -223,7 +223,7 @@
  *                   will be nil on success. The userInfo dictionary will contain the HMUserFailedAccessoriesKey which provides
  *                   more details on the accessories that failed to add the user.
  */
-- (void)addUserWithCompletionHandler:(void (^)(HMUser * __nullable user, NSError * __nullable error))completion API_DEPRECATED_WITH_REPLACEMENT("-manageUsersWithCompletionHandler:", ios(8.0, 9.0)) API_UNAVAILABLE(macos, watchos, tvos);
+- (void)addUserWithCompletionHandler:(void (^)(HMUser * __nullable user, NSError * __nullable error))completion API_DEPRECATED_WITH_REPLACEMENT("-manageUsersWithCompletionHandler:", ios(8.0, 9.0)) API_UNAVAILABLE(watchos, tvos, macos, macCatalyst);
 
 /*!
  * @brief Removes a user from the home.
@@ -240,7 +240,7 @@
 /*!
  * @brief Retrieve the access level of the user associated with the home.
  */
-- (HMHomeAccessControl *)homeAccessControlForUser:(HMUser *)user API_AVAILABLE(ios(9.0));
+- (HMHomeAccessControl *)homeAccessControlForUser:(HMUser *)user API_AVAILABLE(ios(9.0), macCatalyst(14.0));
 
 @end
 
@@ -452,7 +452,7 @@
  * @brief This delegate receives update on the various accessories, action sets, groups and triggers 
  *        managed in the home.
  */
-API_AVAILABLE(ios(8.0), watchos(2.0), tvos(10.0)) API_UNAVAILABLE(macos)
+API_AVAILABLE(ios(8.0), watchos(2.0), tvos(10.0), macCatalyst(14.0)) API_UNAVAILABLE(macos)
 @protocol HMHomeDelegate <NSObject>
 
 @optional
@@ -771,6 +771,6 @@
  *             corresponding to the dictionary key is an NSError that provides more details on the
  *             underlying error for that accessory.
  */
-HM_EXTERN NSString * const HMUserFailedAccessoriesKey API_AVAILABLE(ios(8.0), watchos(2.0), tvos(10.0)) API_UNAVAILABLE(macos);
+HM_EXTERN NSString * const HMUserFailedAccessoriesKey API_AVAILABLE(ios(8.0), watchos(2.0), tvos(10.0), macCatalyst(14.0)) API_UNAVAILABLE(macos);
 
 NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMHomeAccessControl.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMHomeAccessControl.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMHomeAccessControl.h	2020-03-06 13:48:36.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMHomeAccessControl.h	2020-06-18 10:47:27.000000000 -0400
@@ -13,7 +13,7 @@
 /*!
  * @brief Represents the access control of a user associated with a home.
  */
-HM_EXTERN API_AVAILABLE(ios(9.0), watchos(2.0), tvos(10.0)) API_UNAVAILABLE(macos)
+HM_EXTERN API_AVAILABLE(ios(9.0), watchos(2.0), tvos(10.0), macCatalyst(14.0)) API_UNAVAILABLE(macos)
 @interface HMHomeAccessControl : HMAccessControl
 
 /*!
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMHomeManager.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMHomeManager.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMHomeManager.h	2020-05-02 22:38:12.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMHomeManager.h	2020-06-18 10:47:27.000000000 -0400
@@ -27,14 +27,14 @@
     HMHomeManagerAuthorizationStatusDetermined  = (1 << 0),
     HMHomeManagerAuthorizationStatusRestricted  = (1 << 1),
     HMHomeManagerAuthorizationStatusAuthorized  = (1 << 2),
-} API_AVAILABLE(ios(13.0), watchos(6.0), tvos(13.0)) API_UNAVAILABLE(macos);
+} API_AVAILABLE(ios(13.0), watchos(6.0), tvos(13.0), macCatalyst(14.0)) API_UNAVAILABLE(macos);
 
 /*!
  *  @abstract   Manages collection of one or more homes.
  *
  *  @discussion This class is responsible for managing a collection of homes.
  */
-HM_EXTERN API_AVAILABLE(ios(8.0), watchos(2.0), tvos(10.0)) API_UNAVAILABLE(macos)
+HM_EXTERN API_AVAILABLE(ios(8.0), watchos(2.0), tvos(10.0), macCatalyst(14.0)) API_UNAVAILABLE(macos)
 @interface HMHomeManager : NSObject
 
 /*!
@@ -101,7 +101,7 @@
 /*!
  *  @abstract   This delegate receives updates on homes being managed via the home manager.
  */
-API_AVAILABLE(ios(8.0), watchos(2.0), tvos(10.0)) API_UNAVAILABLE(macos)
+API_AVAILABLE(ios(8.0), watchos(2.0), tvos(10.0), macCatalyst(14.0)) API_UNAVAILABLE(macos)
 @protocol HMHomeManagerDelegate <NSObject>
 
 @optional
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMLocationEvent.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMLocationEvent.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMLocationEvent.h	2020-03-06 13:48:36.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMLocationEvent.h	2020-06-18 10:47:26.000000000 -0400
@@ -17,7 +17,7 @@
  * @brief This class represents an event that is evaluated based on entry to and/or
  *        exit from a Region
  */
-HM_EXTERN API_AVAILABLE(ios(9.0), watchos(2.0), tvos(10.0)) API_UNAVAILABLE(macos)
+HM_EXTERN API_AVAILABLE(ios(9.0), watchos(2.0), tvos(10.0), macCatalyst(14.0)) API_UNAVAILABLE(macos)
 @interface HMLocationEvent : HMEvent <NSCopying, NSMutableCopying>
 
 - (instancetype)init NS_UNAVAILABLE;
@@ -55,7 +55,7 @@
  * @brief This class represents an event that is evaluated based on entry to and/or
  *        exit from a Region
  */
-HM_EXTERN API_AVAILABLE(ios(11.0), watchos(4.0), tvos(11.0)) API_UNAVAILABLE(macos)
+HM_EXTERN API_AVAILABLE(ios(11.0), watchos(4.0), tvos(11.0), macCatalyst(14.0)) API_UNAVAILABLE(macos)
 @interface HMMutableLocationEvent : HMLocationEvent
 
 - (instancetype)init NS_UNAVAILABLE;
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMNetworkConfigurationProfile.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMNetworkConfigurationProfile.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMNetworkConfigurationProfile.h	2020-03-06 13:48:36.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMNetworkConfigurationProfile.h	2020-06-18 10:47:26.000000000 -0400
@@ -14,7 +14,7 @@
 
 @protocol HMNetworkConfigurationProfileDelegate;
 
-HM_EXTERN API_AVAILABLE(ios(13.0), watchos(6.0), tvos(13.0)) API_UNAVAILABLE(macos)
+HM_EXTERN API_AVAILABLE(ios(13.0), watchos(6.0), tvos(13.0), macCatalyst(14.0)) API_UNAVAILABLE(macos)
 @interface HMNetworkConfigurationProfile : HMAccessoryProfile
 
 /*!
@@ -29,7 +29,7 @@
 
 @end
 
-API_AVAILABLE(ios(13.0), watchos(6.0), tvos(13.0)) API_UNAVAILABLE(macos)
+API_AVAILABLE(ios(13.0), watchos(6.0), tvos(13.0), macCatalyst(14.0)) API_UNAVAILABLE(macos)
 @protocol HMNetworkConfigurationProfileDelegate <NSObject>
 
 @optional
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMNumberRange.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMNumberRange.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMNumberRange.h	2020-03-06 13:48:36.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMNumberRange.h	2020-06-18 10:47:26.000000000 -0400
@@ -14,7 +14,7 @@
  * @brief This class describes a range of numbers: [min, max]
  *
  */
-HM_EXTERN API_AVAILABLE(ios(11.0), watchos(4.0), tvos(11.0)) API_UNAVAILABLE(macos)
+HM_EXTERN API_AVAILABLE(ios(11.0), watchos(4.0), tvos(11.0), macCatalyst(14.0)) API_UNAVAILABLE(macos)
 @interface HMNumberRange : NSObject
 
 - (instancetype)init NS_UNAVAILABLE;
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMPresenceEvent.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMPresenceEvent.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMPresenceEvent.h	2020-03-06 13:48:35.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMPresenceEvent.h	2020-06-18 10:47:26.000000000 -0400
@@ -13,7 +13,7 @@
 /*!
  * @brief This class is used to represent the presence of users in a home.
  */
-HM_EXTERN API_AVAILABLE(ios(11.0), watchos(4.0), tvos(11.0)) API_UNAVAILABLE(macos)
+HM_EXTERN API_AVAILABLE(ios(11.0), watchos(4.0), tvos(11.0), macCatalyst(14.0)) API_UNAVAILABLE(macos)
 @interface HMPresenceEvent : HMEvent <NSCopying, NSMutableCopying>
 
 - (instancetype)init NS_UNAVAILABLE;
@@ -45,7 +45,7 @@
 /*!
  * @brief This class is used to represent the presence of users in a home.
  */
-HM_EXTERN API_AVAILABLE(ios(11.0), watchos(4.0), tvos(11.0)) API_UNAVAILABLE(macos)
+HM_EXTERN API_AVAILABLE(ios(11.0), watchos(4.0), tvos(11.0), macCatalyst(14.0)) API_UNAVAILABLE(macos)
 @interface HMMutablePresenceEvent : HMPresenceEvent
 
 - (instancetype)init NS_UNAVAILABLE;
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMPresenceEventDefines.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMPresenceEventDefines.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMPresenceEventDefines.h	2020-03-06 13:48:36.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMPresenceEventDefines.h	2020-06-18 10:47:26.000000000 -0400
@@ -11,7 +11,7 @@
 /*!
  * @abstract This enumeration describes the different types of presence events.
  */
-API_AVAILABLE(ios(11.0), watchos(4.0), tvos(11.0)) API_UNAVAILABLE(macos)
+API_AVAILABLE(ios(11.0), watchos(4.0), tvos(11.0), macCatalyst(14.0)) API_UNAVAILABLE(macos)
 typedef NS_ENUM(NSUInteger, HMPresenceEventType)
 {
     /*!
@@ -50,7 +50,7 @@
 /*!
  * @abstract This enumeration describes the different types of user sets in presence events.
  */
-API_AVAILABLE(ios(11.0), watchos(4.0), tvos(11.0)) API_UNAVAILABLE(macos)
+API_AVAILABLE(ios(11.0), watchos(4.0), tvos(11.0), macCatalyst(14.0)) API_UNAVAILABLE(macos)
 typedef NS_ENUM(NSUInteger, HMPresenceEventUserType)
 {
     /*!
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMRoom.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMRoom.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMRoom.h	2020-03-06 13:48:36.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMRoom.h	2020-06-18 10:47:26.000000000 -0400
@@ -15,7 +15,7 @@
 /*!
  * @brief This class describes a room in the home.
  */
-HM_EXTERN API_AVAILABLE(ios(8.0), watchos(2.0), tvos(10.0)) API_UNAVAILABLE(macos)
+HM_EXTERN API_AVAILABLE(ios(8.0), watchos(2.0), tvos(10.0), macCatalyst(14.0)) API_UNAVAILABLE(macos)
 @interface HMRoom : NSObject
 
 - (instancetype)init NS_UNAVAILABLE;
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMService.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMService.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMService.h	2020-03-09 19:13:04.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMService.h	2020-06-18 10:48:53.000000000 -0400
@@ -20,7 +20,7 @@
  *             A service is composed of one or more characteristics that can be 
  *             modified.
  */
-HM_EXTERN API_AVAILABLE(ios(8.0), watchos(2.0), tvos(10.0)) API_UNAVAILABLE(macos)
+HM_EXTERN API_AVAILABLE(ios(8.0), watchos(2.0), tvos(10.0), macCatalyst(14.0)) API_UNAVAILABLE(macos)
 @interface HMService : NSObject
 
 /*!
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMServiceGroup.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMServiceGroup.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMServiceGroup.h	2020-03-06 13:48:35.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMServiceGroup.h	2020-06-18 10:47:26.000000000 -0400
@@ -19,7 +19,7 @@
  *             This allows for association of a set of accessory services into a group.
  *             Eg. A collection of lights can be grouped as the "Desk Lamps" service group.
  */
-HM_EXTERN API_AVAILABLE(ios(8.0), watchos(2.0), tvos(10.0)) API_UNAVAILABLE(macos)
+HM_EXTERN API_AVAILABLE(ios(8.0), watchos(2.0), tvos(10.0), macCatalyst(14.0)) API_UNAVAILABLE(macos)
 @interface HMServiceGroup : NSObject
 
 - (instancetype)init NS_UNAVAILABLE;
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMServiceTypes.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMServiceTypes.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMServiceTypes.h	2020-03-09 19:13:04.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMServiceTypes.h	2020-06-18 10:56:53.000000000 -0400
@@ -1,7 +1,8 @@
+//
 //  HMServiceTypes.h
 //  HomeKit
 //
-//  Copyright © 2015 Apple Inc. All rights reserved.
+//  Copyright (c) 2013-2015 Apple Inc. All rights reserved.
 //
 
 #import <Foundation/Foundation.h>
@@ -16,213 +17,214 @@
 NS_ASSUME_NONNULL_BEGIN
 
 /*!
- * @brief Service type for lightbulb.
- */
-HM_EXTERN NSString * const HMServiceTypeLightbulb API_AVAILABLE(ios(8.0), watchos(2.0), tvos(10.0)) API_UNAVAILABLE(macos);
-
-/*!
  * @brief Service type for switch.
  */
-HM_EXTERN NSString * const HMServiceTypeSwitch API_AVAILABLE(ios(8.0), watchos(2.0), tvos(10.0)) API_UNAVAILABLE(macos);
+HM_EXTERN NSString * const HMServiceTypeSwitch API_AVAILABLE(ios(8.0), watchos(2.0), tvos(10.0), macCatalyst(14.0)) API_UNAVAILABLE(macos);
 
 /*!
  * @brief Service type for thermostat.
  */
-HM_EXTERN NSString * const HMServiceTypeThermostat API_AVAILABLE(ios(8.0), watchos(2.0), tvos(10.0)) API_UNAVAILABLE(macos);
-
-/*!
- * @brief Service type for garage door opener.
- */
-HM_EXTERN NSString * const HMServiceTypeGarageDoorOpener API_AVAILABLE(ios(8.0), watchos(2.0), tvos(10.0)) API_UNAVAILABLE(macos);
+HM_EXTERN NSString * const HMServiceTypeThermostat API_AVAILABLE(ios(8.0), watchos(2.0), tvos(10.0), macCatalyst(14.0)) API_UNAVAILABLE(macos);
 
 /*!
  * @brief Service type for accessory information.
  */
-HM_EXTERN NSString * const HMServiceTypeAccessoryInformation API_AVAILABLE(ios(8.0), watchos(2.0), tvos(10.0)) API_UNAVAILABLE(macos);
-
-/*!
- * @brief Service type for fan.
- */
-HM_EXTERN NSString * const HMServiceTypeFan API_AVAILABLE(ios(8.0), watchos(2.0), tvos(10.0)) API_UNAVAILABLE(macos);
+HM_EXTERN NSString * const HMServiceTypeAccessoryInformation API_AVAILABLE(ios(8.0), watchos(2.0), tvos(10.0), macCatalyst(14.0)) API_UNAVAILABLE(macos);
 
 /*!
  * @brief Service type for outlet.
  */
-HM_EXTERN NSString * const HMServiceTypeOutlet API_AVAILABLE(ios(8.0), watchos(2.0), tvos(10.0)) API_UNAVAILABLE(macos);
-
-/*!
- * @brief Service type for lock mechanism.
- */
-HM_EXTERN NSString * const HMServiceTypeLockMechanism API_AVAILABLE(ios(8.0), watchos(2.0), tvos(10.0)) API_UNAVAILABLE(macos);
+HM_EXTERN NSString * const HMServiceTypeOutlet API_AVAILABLE(ios(8.0), watchos(2.0), tvos(10.0), macCatalyst(14.0)) API_UNAVAILABLE(macos);
 
 /*!
  * @brief Service type for lock management.
  */
-HM_EXTERN NSString * const HMServiceTypeLockManagement API_AVAILABLE(ios(8.0), watchos(2.0), tvos(10.0)) API_UNAVAILABLE(macos);
+HM_EXTERN NSString * const HMServiceTypeLockManagement API_AVAILABLE(ios(8.0), watchos(2.0), tvos(10.0), macCatalyst(14.0)) API_UNAVAILABLE(macos);
 
 /*!
  * @brief Service type for air quality sensor.
  */
-HM_EXTERN NSString * const HMServiceTypeAirQualitySensor API_AVAILABLE(ios(9.0), watchos(2.0), tvos(10.0)) API_UNAVAILABLE(macos);
-
-/*!
- * @brief Service type for battery.
- */
-HM_EXTERN NSString * const HMServiceTypeBattery API_AVAILABLE(ios(9.0), watchos(2.0), tvos(10.0)) API_UNAVAILABLE(macos);
+HM_EXTERN NSString * const HMServiceTypeAirQualitySensor API_AVAILABLE(ios(9.0), watchos(2.0), tvos(10.0), macCatalyst(14.0)) API_UNAVAILABLE(macos);
 
 /*!
  * @brief Service type for carbon dioxide sensor.
  */
-HM_EXTERN NSString * const HMServiceTypeCarbonDioxideSensor API_AVAILABLE(ios(9.0), watchos(2.0), tvos(10.0)) API_UNAVAILABLE(macos);
+HM_EXTERN NSString * const HMServiceTypeCarbonDioxideSensor API_AVAILABLE(ios(9.0), watchos(2.0), tvos(10.0), macCatalyst(14.0)) API_UNAVAILABLE(macos);
 
 /*!
  * @brief Service type for carbon monoxide sensor.
  */
-HM_EXTERN NSString * const HMServiceTypeCarbonMonoxideSensor API_AVAILABLE(ios(9.0), watchos(2.0), tvos(10.0)) API_UNAVAILABLE(macos);
+HM_EXTERN NSString * const HMServiceTypeCarbonMonoxideSensor API_AVAILABLE(ios(9.0), watchos(2.0), tvos(10.0), macCatalyst(14.0)) API_UNAVAILABLE(macos);
 
 /*!
  * @brief Service type for contact sensor.
  */
-HM_EXTERN NSString * const HMServiceTypeContactSensor API_AVAILABLE(ios(9.0), watchos(2.0), tvos(10.0)) API_UNAVAILABLE(macos);
+HM_EXTERN NSString * const HMServiceTypeContactSensor API_AVAILABLE(ios(9.0), watchos(2.0), tvos(10.0), macCatalyst(14.0)) API_UNAVAILABLE(macos);
 
 /*!
  * @brief Service type for door.
  */
-HM_EXTERN NSString * const HMServiceTypeDoor API_AVAILABLE(ios(9.0), watchos(2.0), tvos(10.0)) API_UNAVAILABLE(macos);
-
-/*!
- * @brief Service type for doorbell.
- */
-HM_EXTERN NSString * const HMServiceTypeDoorbell API_AVAILABLE(ios(10.0), watchos(3.0), tvos(10.0)) API_UNAVAILABLE(macos);
+HM_EXTERN NSString * const HMServiceTypeDoor API_AVAILABLE(ios(9.0), watchos(2.0), tvos(10.0), macCatalyst(14.0)) API_UNAVAILABLE(macos);
 
 /*!
  * @brief Service type for humidity sensor.
  */
-HM_EXTERN NSString * const HMServiceTypeHumiditySensor API_AVAILABLE(ios(9.0), watchos(2.0), tvos(10.0)) API_UNAVAILABLE(macos);
+HM_EXTERN NSString * const HMServiceTypeHumiditySensor API_AVAILABLE(ios(9.0), watchos(2.0), tvos(10.0), macCatalyst(14.0)) API_UNAVAILABLE(macos);
 
 /*!
  * @brief Service type for leak sensor.
  */
-HM_EXTERN NSString * const HMServiceTypeLeakSensor API_AVAILABLE(ios(9.0), watchos(2.0), tvos(10.0)) API_UNAVAILABLE(macos);
+HM_EXTERN NSString * const HMServiceTypeLeakSensor API_AVAILABLE(ios(9.0), watchos(2.0), tvos(10.0), macCatalyst(14.0)) API_UNAVAILABLE(macos);
 
 /*!
  * @brief Service type for light sensor.
  */
-HM_EXTERN NSString * const HMServiceTypeLightSensor API_AVAILABLE(ios(9.0), watchos(2.0), tvos(10.0)) API_UNAVAILABLE(macos);
+HM_EXTERN NSString * const HMServiceTypeLightSensor API_AVAILABLE(ios(9.0), watchos(2.0), tvos(10.0), macCatalyst(14.0)) API_UNAVAILABLE(macos);
 
 /*!
  * @brief Service type for motion sensor.
  */
-HM_EXTERN NSString * const HMServiceTypeMotionSensor API_AVAILABLE(ios(9.0), watchos(2.0), tvos(10.0)) API_UNAVAILABLE(macos);
+HM_EXTERN NSString * const HMServiceTypeMotionSensor API_AVAILABLE(ios(9.0), watchos(2.0), tvos(10.0), macCatalyst(14.0)) API_UNAVAILABLE(macos);
 
 /*!
  * @brief Service type for occupancy sensor.
  */
-HM_EXTERN NSString * const HMServiceTypeOccupancySensor API_AVAILABLE(ios(9.0), watchos(2.0), tvos(10.0)) API_UNAVAILABLE(macos);
+HM_EXTERN NSString * const HMServiceTypeOccupancySensor API_AVAILABLE(ios(9.0), watchos(2.0), tvos(10.0), macCatalyst(14.0)) API_UNAVAILABLE(macos);
 
 /*!
  * @brief Service type for security system.
  */
-HM_EXTERN NSString * const HMServiceTypeSecuritySystem API_AVAILABLE(ios(9.0), watchos(2.0), tvos(10.0)) API_UNAVAILABLE(macos);
+HM_EXTERN NSString * const HMServiceTypeSecuritySystem API_AVAILABLE(ios(9.0), watchos(2.0), tvos(10.0), macCatalyst(14.0)) API_UNAVAILABLE(macos);
 
 /*!
  * @brief Service type for stateful programmable switch.
  */
-HM_EXTERN NSString * const HMServiceTypeStatefulProgrammableSwitch API_AVAILABLE(ios(9.0), watchos(2.0), tvos(10.0)) API_UNAVAILABLE(macos);
+HM_EXTERN NSString * const HMServiceTypeStatefulProgrammableSwitch API_AVAILABLE(ios(9.0), watchos(2.0), tvos(10.0), macCatalyst(14.0)) API_UNAVAILABLE(macos);
 
 /*!
  * @brief Service type for stateless programmable switch.
  */
-HM_EXTERN NSString * const HMServiceTypeStatelessProgrammableSwitch API_AVAILABLE(ios(9.0), watchos(2.0), tvos(10.0)) API_UNAVAILABLE(macos);
+HM_EXTERN NSString * const HMServiceTypeStatelessProgrammableSwitch API_AVAILABLE(ios(9.0), watchos(2.0), tvos(10.0), macCatalyst(14.0)) API_UNAVAILABLE(macos);
 
 /*!
  * @brief Service type for smoke sensor.
  */
-HM_EXTERN NSString * const HMServiceTypeSmokeSensor API_AVAILABLE(ios(9.0), watchos(2.0), tvos(10.0)) API_UNAVAILABLE(macos);
+HM_EXTERN NSString * const HMServiceTypeSmokeSensor API_AVAILABLE(ios(9.0), watchos(2.0), tvos(10.0), macCatalyst(14.0)) API_UNAVAILABLE(macos);
 
 /*!
  * @brief Service type for temperature sensor.
  */
-HM_EXTERN NSString * const HMServiceTypeTemperatureSensor API_AVAILABLE(ios(9.0), watchos(2.0), tvos(10.0)) API_UNAVAILABLE(macos);
+HM_EXTERN NSString * const HMServiceTypeTemperatureSensor API_AVAILABLE(ios(9.0), watchos(2.0), tvos(10.0), macCatalyst(14.0)) API_UNAVAILABLE(macos);
 
 /*!
  * @brief Service type for window.
  */
-HM_EXTERN NSString * const HMServiceTypeWindow API_AVAILABLE(ios(9.0), watchos(2.0), tvos(10.0)) API_UNAVAILABLE(macos);
+HM_EXTERN NSString * const HMServiceTypeWindow API_AVAILABLE(ios(9.0), watchos(2.0), tvos(10.0), macCatalyst(14.0)) API_UNAVAILABLE(macos);
 
 /*!
  * @brief Service type for window covering.
  */
-HM_EXTERN NSString * const HMServiceTypeWindowCovering API_AVAILABLE(ios(9.0), watchos(2.0), tvos(10.0)) API_UNAVAILABLE(macos);
+HM_EXTERN NSString * const HMServiceTypeWindowCovering API_AVAILABLE(ios(9.0), watchos(2.0), tvos(10.0), macCatalyst(14.0)) API_UNAVAILABLE(macos);
 
 /*!
  * @brief Service type for stream management.
  */
-HM_EXTERN NSString * const HMServiceTypeCameraRTPStreamManagement API_AVAILABLE(ios(10.0), watchos(3.0), tvos(10.0)) API_UNAVAILABLE(macos);
+HM_EXTERN NSString * const HMServiceTypeCameraRTPStreamManagement API_AVAILABLE(ios(10.0), watchos(3.0), tvos(10.0), macCatalyst(14.0)) API_UNAVAILABLE(macos);
 
 /*!
  * @brief Service type for camera control.
  */
-HM_EXTERN NSString * const HMServiceTypeCameraControl API_AVAILABLE(ios(10.0), watchos(3.0), tvos(10.0)) API_UNAVAILABLE(macos);
+HM_EXTERN NSString * const HMServiceTypeCameraControl API_AVAILABLE(ios(10.0), watchos(3.0), tvos(10.0), macCatalyst(14.0)) API_UNAVAILABLE(macos);
 
 /*!
  * @brief Service type for microphone.
  */
-HM_EXTERN NSString * const HMServiceTypeMicrophone API_AVAILABLE(ios(10.0), watchos(3.0), tvos(10.0)) API_UNAVAILABLE(macos);
+HM_EXTERN NSString * const HMServiceTypeMicrophone API_AVAILABLE(ios(10.0), watchos(3.0), tvos(10.0), macCatalyst(14.0)) API_UNAVAILABLE(macos);
 
 /*!
  * @brief Service type for speaker.
  */
-HM_EXTERN NSString * const HMServiceTypeSpeaker API_AVAILABLE(ios(10.0), watchos(3.0), tvos(10.0)) API_UNAVAILABLE(macos);
+HM_EXTERN NSString * const HMServiceTypeSpeaker API_AVAILABLE(ios(10.0), watchos(3.0), tvos(10.0), macCatalyst(14.0)) API_UNAVAILABLE(macos);
 
 /*!
  * @brief Service type for air purifier.
  */
-HM_EXTERN NSString * const HMServiceTypeAirPurifier API_AVAILABLE(ios(10.2), watchos(3.1.1), tvos(10.1)) API_UNAVAILABLE(macos);
+HM_EXTERN NSString * const HMServiceTypeAirPurifier API_AVAILABLE(ios(10.2), watchos(3.1.1), tvos(10.1), macCatalyst(14.0)) API_UNAVAILABLE(macos);
 
 /*!
- * @brief Service type for ventilation fan.
+ * @brief Service type for filter maintenance.
  */
-HM_EXTERN NSString * const HMServiceTypeVentilationFan API_AVAILABLE(ios(10.2), watchos(3.1.1), tvos(10.1)) API_UNAVAILABLE(macos);
+HM_EXTERN NSString * const HMServiceTypeFilterMaintenance API_AVAILABLE(ios(10.2), watchos(3.1.1), tvos(10.1), macCatalyst(14.0)) API_UNAVAILABLE(macos);
 
 /*!
- * @brief Service type for filter maintenance.
+ * @brief Service type for slats.
  */
-HM_EXTERN NSString * const HMServiceTypeFilterMaintenance API_AVAILABLE(ios(10.2), watchos(3.1.1), tvos(10.1)) API_UNAVAILABLE(macos);
+HM_EXTERN NSString * const HMServiceTypeSlats API_AVAILABLE(ios(10.2), watchos(3.1.1), tvos(10.1), macCatalyst(14.0)) API_UNAVAILABLE(macos);
 
 /*!
- * @brief Service type for heater/cooler.
+ * @brief Service type for label namespace when accessory supports multiple services of the same type.
  */
-HM_EXTERN NSString * const HMServiceTypeHeaterCooler API_AVAILABLE(ios(10.2), watchos(3.1.1), tvos(10.1)) API_UNAVAILABLE(macos);
+HM_EXTERN NSString * const HMServiceTypeLabel API_AVAILABLE(ios(10.3), watchos(3.2), tvos(10.2), macCatalyst(14.0)) API_UNAVAILABLE(macos);
 
 /*!
- * @brief Service type for humidifier/dehumidifier.
+ * @brief Service type for irrigation system.
  */
-HM_EXTERN NSString * const HMServiceTypeHumidifierDehumidifier API_AVAILABLE(ios(10.2), watchos(3.1.1), tvos(10.1)) API_UNAVAILABLE(macos);
+HM_EXTERN NSString * const HMServiceTypeIrrigationSystem API_AVAILABLE(ios(11.2), watchos(4.2), tvos(11.2), macCatalyst(14.0)) API_UNAVAILABLE(macos);
 
 /*!
- * @brief Service type for slats.
+ * @brief Service type for valve.
  */
-HM_EXTERN NSString * const HMServiceTypeSlats API_AVAILABLE(ios(10.2), watchos(3.1.1), tvos(10.1)) API_UNAVAILABLE(macos);
+HM_EXTERN NSString * const HMServiceTypeValve API_AVAILABLE(ios(11.2), watchos(4.2), tvos(11.2), macCatalyst(14.0)) API_UNAVAILABLE(macos);
 
 /*!
- * @brief Service type for label namespace when accessory supports multiple services of the same type.
+ * @brief Service type for faucet.
  */
-HM_EXTERN NSString * const HMServiceTypeLabel API_AVAILABLE(ios(10.3), watchos(3.2), tvos(10.2)) API_UNAVAILABLE(macos);
+HM_EXTERN NSString * const HMServiceTypeFaucet API_AVAILABLE(ios(11.2), watchos(4.2), tvos(11.2), macCatalyst(14.0)) API_UNAVAILABLE(macos);
+
 
 /*!
- * @brief Service type for irrigation system.
+ * @brief Service type for fan.
  */
-HM_EXTERN NSString * const HMServiceTypeIrrigationSystem API_AVAILABLE(ios(11.2), watchos(4.2), tvos(11.2)) API_UNAVAILABLE(macos);
+HM_EXTERN NSString * const HMServiceTypeFan API_AVAILABLE(ios(8.0), watchos(2.0), tvos(10.0), macCatalyst(14.0)) API_UNAVAILABLE(macos);
 
 /*!
- * @brief Service type for valve.
+ * @brief Service type for garage door opener.
  */
-HM_EXTERN NSString * const HMServiceTypeValve API_AVAILABLE(ios(11.2), watchos(4.2), tvos(11.2)) API_UNAVAILABLE(macos);
+HM_EXTERN NSString * const HMServiceTypeGarageDoorOpener API_AVAILABLE(ios(8.0), watchos(2.0), tvos(10.0), macCatalyst(14.0)) API_UNAVAILABLE(macos);
 
 /*!
- * @brief Service type for faucet.
+ * @brief Service type for lightbulb.
+ */
+HM_EXTERN NSString * const HMServiceTypeLightbulb API_AVAILABLE(ios(8.0), watchos(2.0), tvos(10.0), macCatalyst(14.0)) API_UNAVAILABLE(macos);
+
+/*!
+ * @brief Service type for lock mechanism.
+ */
+HM_EXTERN NSString * const HMServiceTypeLockMechanism API_AVAILABLE(ios(8.0), watchos(2.0), tvos(10.0), macCatalyst(14.0)) API_UNAVAILABLE(macos);
+
+/*!
+ * @brief Service type for battery.
+ */
+HM_EXTERN NSString * const HMServiceTypeBattery API_AVAILABLE(ios(9.0), watchos(2.0), tvos(10.0), macCatalyst(14.0)) API_UNAVAILABLE(macos);
+
+/*!
+ * @brief Service type for ventilation fan.
+ */
+HM_EXTERN NSString * const HMServiceTypeVentilationFan API_AVAILABLE(ios(10.2), watchos(3.1.1), tvos(10.1), macCatalyst(14.0)) API_UNAVAILABLE(macos);
+
+/*!
+ * @brief Service type for heater/cooler.
+ */
+HM_EXTERN NSString * const HMServiceTypeHeaterCooler API_AVAILABLE(ios(10.2), watchos(3.1.1), tvos(10.1), macCatalyst(14.0)) API_UNAVAILABLE(macos);
+
+/*!
+ * @brief Service type for humidifier-dehumidifier.
+ */
+HM_EXTERN NSString * const HMServiceTypeHumidifierDehumidifier API_AVAILABLE(ios(10.2), watchos(3.1.1), tvos(10.1), macCatalyst(14.0)) API_UNAVAILABLE(macos);
+
+/*!
+ * @brief Service type for doorbell.
  */
-HM_EXTERN NSString * const HMServiceTypeFaucet API_AVAILABLE(ios(11.2), watchos(4.2), tvos(11.2)) API_UNAVAILABLE(macos);
+HM_EXTERN NSString * const HMServiceTypeDoorbell API_AVAILABLE(ios(10.0), watchos(3.0), tvos(10.0), macCatalyst(14.0)) API_UNAVAILABLE(macos);
 
 NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMSignificantEvents.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMSignificantEvents.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMSignificantEvents.h	2020-03-06 13:48:35.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMSignificantEvents.h	2020-06-18 10:47:26.000000000 -0400
@@ -18,12 +18,12 @@
 /*!
  * @brief Event corresponding to sunrise
  */
-HM_EXTERN HMSignificantEvent const HMSignificantEventSunrise API_AVAILABLE(ios(9.0), watchos(2.0), tvos(10.0)) API_UNAVAILABLE(macos);
+HM_EXTERN HMSignificantEvent const HMSignificantEventSunrise API_AVAILABLE(ios(9.0), watchos(2.0), tvos(10.0), macCatalyst(14.0)) API_UNAVAILABLE(macos);
 
 /*!
  * @brief Event corresponding to sunset
  */
-HM_EXTERN HMSignificantEvent const HMSignificantEventSunset API_AVAILABLE(ios(9.0), watchos(2.0), tvos(10.0)) API_UNAVAILABLE(macos);
+HM_EXTERN HMSignificantEvent const HMSignificantEventSunset API_AVAILABLE(ios(9.0), watchos(2.0), tvos(10.0), macCatalyst(14.0)) API_UNAVAILABLE(macos);
 
 NS_ASSUME_NONNULL_END
 
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMSignificantTimeEvent.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMSignificantTimeEvent.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMSignificantTimeEvent.h	2020-03-06 13:48:36.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMSignificantTimeEvent.h	2020-06-18 10:47:26.000000000 -0400
@@ -12,7 +12,7 @@
 /*!
  * @brief This class is used to represent a significant time event.
  */
-HM_EXTERN API_AVAILABLE(ios(11.0), watchos(4.0), tvos(11.0)) API_UNAVAILABLE(macos)
+HM_EXTERN API_AVAILABLE(ios(11.0), watchos(4.0), tvos(11.0), macCatalyst(14.0)) API_UNAVAILABLE(macos)
 @interface HMSignificantTimeEvent : HMTimeEvent <NSCopying, NSMutableCopying>
 
 - (instancetype)init NS_UNAVAILABLE;
@@ -51,7 +51,7 @@
 /*!
  * @brief This class is used to represent a significant time event.
  */
-HM_EXTERN API_AVAILABLE(ios(11.0), watchos(4.0), tvos(11.0)) API_UNAVAILABLE(macos)
+HM_EXTERN API_AVAILABLE(ios(11.0), watchos(4.0), tvos(11.0), macCatalyst(14.0)) API_UNAVAILABLE(macos)
 @interface HMMutableSignificantTimeEvent : HMSignificantTimeEvent
 
 /*!
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMTimeEvent.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMTimeEvent.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMTimeEvent.h	2020-03-06 13:48:36.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMTimeEvent.h	2020-06-18 10:47:27.000000000 -0400
@@ -13,7 +13,7 @@
 /*!
  * @brief This class is used to represent a generic time event.
  */
-HM_EXTERN API_AVAILABLE(ios(11.0), watchos(4.0), tvos(11.0)) API_UNAVAILABLE(macos)
+HM_EXTERN API_AVAILABLE(ios(11.0), watchos(4.0), tvos(11.0), macCatalyst(14.0)) API_UNAVAILABLE(macos)
 @interface HMTimeEvent : HMEvent
 
 @end
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMTimerTrigger.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMTimerTrigger.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMTimerTrigger.h	2020-03-09 19:11:23.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMTimerTrigger.h	2020-06-18 10:47:26.000000000 -0400
@@ -15,7 +15,7 @@
  *
  * @discussion This class represents a trigger that is based on timers.
  */
-HM_EXTERN API_AVAILABLE(ios(8.0), watchos(2.0), tvos(10.0)) API_UNAVAILABLE(macos)
+HM_EXTERN API_AVAILABLE(ios(8.0), watchos(2.0), tvos(10.0), macCatalyst(14.0)) API_UNAVAILABLE(macos)
 @interface HMTimerTrigger : HMTrigger
 
 - (instancetype)init NS_UNAVAILABLE;
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMTrigger.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMTrigger.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMTrigger.h	2020-03-06 13:48:36.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMTrigger.h	2020-06-18 10:47:26.000000000 -0400
@@ -18,7 +18,7 @@
  * @discussion This class describes a trigger which is an event that can
  *             be used to execute one or more action sets when the event fires.
  */
-HM_EXTERN API_AVAILABLE(ios(8.0), watchos(2.0), tvos(10.0)) API_UNAVAILABLE(macos)
+HM_EXTERN API_AVAILABLE(ios(8.0), watchos(2.0), tvos(10.0), macCatalyst(14.0)) API_UNAVAILABLE(macos)
 @interface HMTrigger : NSObject
 
 - (instancetype)init NS_UNAVAILABLE;
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMUser.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMUser.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMUser.h	2020-03-06 13:48:35.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMUser.h	2020-06-18 10:47:26.000000000 -0400
@@ -15,7 +15,7 @@
 /*!
  * @brief This class describes a user in the home.
  */
-HM_EXTERN API_AVAILABLE(ios(8.0), watchos(2.0), tvos(10.0)) API_UNAVAILABLE(macos)
+HM_EXTERN API_AVAILABLE(ios(8.0), watchos(2.0), tvos(10.0), macCatalyst(14.0)) API_UNAVAILABLE(macos)
 @interface HMUser : NSObject
 
 - (instancetype)init NS_UNAVAILABLE;
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMZone.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMZone.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMZone.h	2020-03-06 13:48:36.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMZone.h	2020-06-18 10:47:26.000000000 -0400
@@ -20,7 +20,7 @@
  *             Eg. "Living Room" and "Kitchen" rooms can be grouped together
  *             in the "Downstairs" zone.
  */
-HM_EXTERN API_AVAILABLE(ios(8.0), watchos(2.0), tvos(10.0)) API_UNAVAILABLE(macos)
+HM_EXTERN API_AVAILABLE(ios(8.0), watchos(2.0), tvos(10.0), macCatalyst(14.0)) API_UNAVAILABLE(macos)
 @interface HMZone : NSObject
 
 - (instancetype)init NS_UNAVAILABLE;
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HomeKit.apinotes /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HomeKit.apinotes
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HomeKit.apinotes	2020-02-26 00:07:17.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HomeKit.apinotes	2020-06-18 03:05:55.000000000 -0400
@@ -35,21 +35,21 @@
     SwiftName: 'servicesWithTypes(_:)'
     MethodKind: Instance
   - Selector: 'addRoomWithName:completionHandler:'
-    SwiftName: 'addRoom(name:completionHandler:NSError?):)'
+    SwiftName: 'addRoom(name:completionHandler:)'
     MethodKind: Instance
   - Selector: 'addZoneWithName:completionHandler:'
-    SwiftName: 'addZone(name:completionHandler:NSError?):)'
+    SwiftName: 'addZone(name:completionHandler:)'
     MethodKind: Instance
   - Selector: 'addServiceGroupWithName:completionHandler:'
-    SwiftName: 'addServiceGroup(name:completionHandler:NSError?):)'
+    SwiftName: 'addServiceGroup(name:completionHandler:)'
     MethodKind: Instance
   - Selector: 'addActionSetWithName:completionHandler:'
-    SwiftName: 'addActionSet(name:completionHandler:NSError?):)'
+    SwiftName: 'addActionSet(name:completionHandler:)'
     MethodKind: Instance
 - Name: HMHomeManager
   Methods:
   - Selector: 'addHomeWithName:completionHandler:'
-    SwiftName: 'addHome(name:completionHandler:NSError?):)'
+    SwiftName: 'addHome(name:completionHandler:)'
     MethodKind: Instance
 - Name: HMTimerTrigger
   Methods:

```