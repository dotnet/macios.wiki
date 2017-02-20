#HomeKit.framework
##Vincent

``` diff
diff -ruN /Applications/Xcode83-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMCharacteristicDefines.h /Applications/Xcode83-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMCharacteristicDefines.h
--- /Applications/Xcode83-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMCharacteristicDefines.h	2017-01-28 05:41:35.000000000 -0500
+++ /Applications/Xcode83-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMCharacteristicDefines.h	2017-02-09 22:08:44.000000000 -0500
@@ -259,12 +259,12 @@
 /*!
  @enum      HMCharacteristicValueContactState
 
- @constant  HMCharacteristicValueContactStateNone               Contact is not detected.
  @constant  HMCharacteristicValueContactStateDetected           Contact is detected.
+ @constant  HMCharacteristicValueContactStateNone               Contact is not detected.
  */
 typedef NS_ENUM(NSInteger, HMCharacteristicValueContactState) {
-    HMCharacteristicValueContactStateNone = 0,
-    HMCharacteristicValueContactStateDetected,
+    HMCharacteristicValueContactStateDetected = 0,
+    HMCharacteristicValueContactStateNone,
 } NS_ENUM_AVAILABLE_IOS(10_0) __WATCHOS_AVAILABLE(3_0) __TVOS_AVAILABLE(10_0);
 
 /*!

```