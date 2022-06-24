#HomeKit.framework

``` diff
diff -ruN /Applications/Xcode_14.0.0-beta.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMAccessory.h /Applications/Xcode_14.0.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMAccessory.h
--- /Applications/Xcode_14.0.0-beta.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMAccessory.h	2022-05-31 15:05:25.000000000 -0400
+++ /Applications/Xcode_14.0.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMAccessory.h	2022-06-17 15:29:59.000000000 -0400
@@ -16,7 +16,6 @@
 @class HMCharacteristic;
 @class HMAccessoryCategory;
 @class HMAccessoryProfile;
-@class HMFWiFiNetworkInfo;
 @protocol HMAccessoryDelegate;
 
 /*!
@@ -246,15 +245,6 @@
  */
 - (void)accessory:(HMAccessory *)accessory didUpdateFirmwareVersion:(NSString *)firmwareVersion API_AVAILABLE(ios(11.0), watchos(4.0), tvos(11.0));
 
-/*!
- * @brief Informs the delegate when the WiFi network has been changed for an accessory.
- *
- * @param accessory Sender of the message.
- *
- * @param wifiNetworkInfo The newly updated WiFi network information.
- */
-- (void)accessory:(HMAccessory *)accessory didUpdateWifiNetworkInfo:(HMFWiFiNetworkInfo *)wifiNetworkInfo;
-
 @end
 
 NS_ASSUME_NONNULL_END

```