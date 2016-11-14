#HomeKit.framework

``` diff
diff -ruN /Applications/Xcode82-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMCharacteristicTypes.h /Applications/Xcode82-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMCharacteristicTypes.h
--- /Applications/Xcode82-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMCharacteristicTypes.h	2016-10-24 06:59:08.000000000 +0200
+++ /Applications/Xcode82-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMCharacteristicTypes.h	2016-11-10 08:46:13.000000000 +0100
@@ -517,6 +517,12 @@
 HM_EXTERN NSString * const HMCharacteristicTypeCurrentAirPurifierState NS_AVAILABLE_IOS(10_2) __WATCHOS_AVAILABLE(3_1_1) __TVOS_AVAILABLE(10_1);
 
 /*!
+ * @brief Characteristic type for air purifier target state. The value is
+ *        one of the value defined for HMCharacteristicValueTargetAirPurifierState.
+ */
+HM_EXTERN NSString * const HMCharacteristicTypeTargetAirPurifierState NS_AVAILABLE_IOS(10_2) __WATCHOS_AVAILABLE(3_1_1) __TVOS_AVAILABLE(10_1);
+
+/*!
  * @brief Characteristic type for current fan state. The value is
  *        one of the values defined for HMCharacteristicValueCurrentFanState.
  */
@@ -621,10 +627,10 @@
 HM_EXTERN NSString * const HMCharacteristicTypeNitrogenDioxideDensity NS_AVAILABLE_IOS(10_2) __WATCHOS_AVAILABLE(3_1_1) __TVOS_AVAILABLE(10_1);
 
 /*!
- * @brief Characteristic type for density of suplhur dioxide. The value of the characteristic is
+ * @brief Characteristic type for density of sulphur dioxide. The value of the characteristic is
  *        in units of micrograms/m^3.
  */
-HM_EXTERN NSString * const HMCharacteristicTypeSuplhurDioxideDensity NS_AVAILABLE_IOS(10_2) __WATCHOS_AVAILABLE(3_1_1) __TVOS_AVAILABLE(10_1);
+HM_EXTERN NSString * const HMCharacteristicTypeSulphurDioxideDensity NS_AVAILABLE_IOS(10_2) __WATCHOS_AVAILABLE(3_1_1) __TVOS_AVAILABLE(10_1);
 
 /*!
  * @brief Characteristic type for density of air-particulate matter of size 2.5 micrograms. The
diff -ruN /Applications/Xcode82-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMServiceTypes.h /Applications/Xcode82-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMServiceTypes.h
--- /Applications/Xcode82-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMServiceTypes.h	2016-10-23 09:20:42.000000000 +0200
+++ /Applications/Xcode82-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMServiceTypes.h	2016-11-10 07:08:01.000000000 +0100
@@ -201,8 +201,8 @@
 HM_EXTERN NSString * const HMServiceTypeHumidifierDehumidifier NS_AVAILABLE_IOS(10_2) __WATCHOS_AVAILABLE(3_1_1) __TVOS_AVAILABLE(10_1);
 
 /*!
- * @brief Service type for slat(s).
+ * @brief Service type for slats.
  */
-HM_EXTERN NSString * const HMServiceTypeSlat NS_AVAILABLE_IOS(10_2) __WATCHOS_AVAILABLE(3_1_1) __TVOS_AVAILABLE(10_1);
+HM_EXTERN NSString * const HMServiceTypeSlats NS_AVAILABLE_IOS(10_2) __WATCHOS_AVAILABLE(3_1_1) __TVOS_AVAILABLE(10_1);
 
 NS_ASSUME_NONNULL_END

```