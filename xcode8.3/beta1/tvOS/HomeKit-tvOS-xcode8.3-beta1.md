#HomeKit.framework

``` diff
diff -ruN /Applications/Xcode82.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMCharacteristicDefines.h /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMCharacteristicDefines.h
--- /Applications/Xcode82.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMCharacteristicDefines.h	2016-11-09 23:44:47.000000000 -0500
+++ /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMCharacteristicDefines.h	2017-01-17 03:52:21.000000000 -0500
@@ -322,6 +322,7 @@
     HMCharacteristicValueSecuritySystemAlarmTypeUnknown,
 } NS_ENUM_AVAILABLE_IOS(10_0) __WATCHOS_AVAILABLE(3_0) __TVOS_AVAILABLE(10_0);
 
+
 /*!
  @enum      HMCharacteristicValueLockPhysicalControlsState
 
@@ -493,3 +494,27 @@
     HMCharacteristicValueActivationStateInactive = 0,
     HMCharacteristicValueActivationStateActive,
 } NS_ENUM_AVAILABLE_IOS(10_2) __WATCHOS_AVAILABLE(3_1_1) __TVOS_AVAILABLE(10_1);
+
+/*!
+ @enum      HMCharacteristicValueInputEvent
+
+ @constant  HMCharacteristicValueInputEventSinglePress              Single tap or press.
+ @constant  HMCharacteristicValueInputEventDoublePress              Double tap or press.
+ @constant  HMCharacteristicValueInputEventLongPress                Long press.
+ */
+typedef NS_ENUM(NSInteger, HMCharacteristicValueInputEvent) {
+    HMCharacteristicValueInputEventSinglePress = 0,
+    HMCharacteristicValueInputEventDoublePress,
+    HMCharacteristicValueInputEventLongPress,
+} NS_ENUM_AVAILABLE_IOS(10_3) __WATCHOS_AVAILABLE(3_2) __TVOS_AVAILABLE(10_2);
+
+/*!
+ @enum      HMCharacteristicValueLabelNamespace
+
+ @constant  HMCharacteristicValueLabelNamespaceDot                      Service labels are dots.
+ @constant  HMCharacteristicValueLabelNamespaceNumeral                  Service labels are Arabic numerals.
+ */
+typedef NS_ENUM(NSInteger, HMCharacteristicValueLabelNamespace) {
+    HMCharacteristicValueLabelNamespaceDot = 0,
+    HMCharacteristicValueLabelNamespaceNumeral,
+} NS_ENUM_AVAILABLE_IOS(10_3) __WATCHOS_AVAILABLE(3_2) __TVOS_AVAILABLE(10_2);
diff -ruN /Applications/Xcode82.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMCharacteristicTypes.h /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMCharacteristicTypes.h
--- /Applications/Xcode82.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMCharacteristicTypes.h	2016-11-10 01:34:17.000000000 -0500
+++ /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMCharacteristicTypes.h	2017-01-17 03:25:04.000000000 -0500
@@ -506,6 +506,23 @@
 HM_EXTERN NSString * const HMCharacteristicTypeImageMirroring NS_AVAILABLE_IOS(10_0) __WATCHOS_AVAILABLE(3_0) __TVOS_AVAILABLE(10_0);
 
 /*!
+ * @brief Characteristic type for label namespace used to label the services on an accessory with
+ *        multiple services of the same type. The value of the characteristic is one of the values
+ *        defined for HMCharacteristicValueLabelNamespace.
+ */
+HM_EXTERN NSString * const HMCharacteristicTypeLabelNamespace NS_AVAILABLE_IOS(10_3) __WATCHOS_AVAILABLE(3_2) __TVOS_AVAILABLE(10_2);
+
+/*!
+ * @brief Characteristic type describing the index of the label for the service on accessory with multiple
+ *        instances of the same service. The value is an integer and starts from 1.
+ *        For a label namespace of HMCharacteristicValueLabelNamespaceDot, label index indicates the
+ *        number of dots - ., .., ..., and so on.
+ *        For a label namespace of HMCharacteristicValueLabelNamespaceNumeral, label index indicates the arabic
+ *        numeral - 1, 2, 3, and so on.
+ */
+HM_EXTERN NSString * const HMCharacteristicTypeLabelIndex NS_AVAILABLE_IOS(10_3) __WATCHOS_AVAILABLE(3_2) __TVOS_AVAILABLE(10_2);
+
+/*!
  * @brief Characteristic type for active status. The value is boolean.
  */
 HM_EXTERN NSString * const HMCharacteristicTypeActive NS_AVAILABLE_IOS(10_2) __WATCHOS_AVAILABLE(3_1_1) __TVOS_AVAILABLE(10_1);
diff -ruN /Applications/Xcode82.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMServiceTypes.h /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMServiceTypes.h
--- /Applications/Xcode82.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMServiceTypes.h	2016-11-30 01:35:30.000000000 -0500
+++ /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMServiceTypes.h	2017-01-13 05:57:21.000000000 -0500
@@ -205,4 +205,9 @@
  */
 HM_EXTERN NSString * const HMServiceTypeSlats NS_AVAILABLE_IOS(10_2) __WATCHOS_AVAILABLE(3_1_1) __TVOS_AVAILABLE(10_1);
 
+/*!
+ * @brief Service type for label namespace when accessory supports multiple services of the same type.
+ */
+HM_EXTERN NSString * const HMServiceTypeLabel NS_AVAILABLE_IOS(10_3) __WATCHOS_AVAILABLE(3_2) __TVOS_AVAILABLE(10_2);
+
 NS_ASSUME_NONNULL_END

```