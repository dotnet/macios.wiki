#HomeKit.framework

``` diff
diff -ruN /Applications/Xcode_13.3.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMAccessory.h /Applications/Xcode_14.0.0-beta.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMAccessory.h
--- /Applications/Xcode_13.3.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMAccessory.h	2022-02-23 07:14:07.000000000 -0500
+++ /Applications/Xcode_14.0.0-beta.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMAccessory.h	2022-05-31 15:05:25.000000000 -0400
@@ -16,6 +16,7 @@
 @class HMCharacteristic;
 @class HMAccessoryCategory;
 @class HMAccessoryProfile;
+@class HMFWiFiNetworkInfo;
 @protocol HMAccessoryDelegate;
 
 /*!
@@ -245,6 +246,15 @@
  */
 - (void)accessory:(HMAccessory *)accessory didUpdateFirmwareVersion:(NSString *)firmwareVersion API_AVAILABLE(ios(11.0), watchos(4.0), tvos(11.0));
 
+/*!
+ * @brief Informs the delegate when the WiFi network has been changed for an accessory.
+ *
+ * @param accessory Sender of the message.
+ *
+ * @param wifiNetworkInfo The newly updated WiFi network information.
+ */
+- (void)accessory:(HMAccessory *)accessory didUpdateWifiNetworkInfo:(HMFWiFiNetworkInfo *)wifiNetworkInfo;
+
 @end
 
 NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_13.3.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMAccessorySetupResult.h /Applications/Xcode_14.0.0-beta.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMAccessorySetupResult.h
--- /Applications/Xcode_13.3.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMAccessorySetupResult.h	2022-02-23 07:11:11.000000000 -0500
+++ /Applications/Xcode_14.0.0-beta.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMAccessorySetupResult.h	2022-06-03 18:07:56.000000000 -0400
@@ -7,6 +7,7 @@
 //
 
 #import <Foundation/Foundation.h>
+#import <HomeKit/HMDefines.h>
 
 NS_ASSUME_NONNULL_BEGIN
 
diff -ruN /Applications/Xcode_13.3.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMCalendarEvent.h /Applications/Xcode_14.0.0-beta.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMCalendarEvent.h
--- /Applications/Xcode_13.3.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMCalendarEvent.h	2022-02-23 07:11:08.000000000 -0500
+++ /Applications/Xcode_14.0.0-beta.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMCalendarEvent.h	2022-06-03 18:07:53.000000000 -0400
@@ -10,7 +10,11 @@
 NS_ASSUME_NONNULL_BEGIN
 
 /*!
- * @brief This class is used to represent a calendar event.
+ * @brief A calendar event which fires at an absolute time. It can also be used to set up a recurring events which will fire at a scheduled time.
+ *
+ * @note: Not all the fields in NSDateComponents are used to calculate the next fire date. Only Month, Day & Minutes are used. Other NSDateComponents such as
+ *       year, weekday, quarter, week of the year / month are not used in calculation for next fire date.
+ *       If its expected to fire on the same day, it should be at least 1 minute ahead or it could get scheduled for the next recurrent day.
  */
 HM_EXTERN API_AVAILABLE(ios(11.0), watchos(4.0), tvos(11.0), macCatalyst(14.0)) API_UNAVAILABLE(macos)
 @interface HMCalendarEvent : HMTimeEvent <NSCopying, NSMutableCopying>
@@ -22,6 +26,10 @@
  *
  * @param fireDateComponents The date component that specifies the time when the event is fired
  *
+ * @note: Not all the fields in NSDateComponents are used to calculate the next fire date. Only Month, Day & Minutes are used. Other NSDateComponents such as
+ *       year, weekday, quarter, week of the year / month are not used in calculation for next fire date.
+ *       If its expected to fire on the same day, it should be at least 1 minute ahead or it could get scheduled for the next recurrent day.
+ *
  * @return Instance object representing the event trigger.
  */
 - (instancetype)initWithFireDateComponents:(NSDateComponents *)fireDateComponents;
@@ -29,6 +37,10 @@
 
 /*!
  * @brief The date component that specifies the time when the event is fired
+ *
+ * @note: Not all the fields in NSDateComponents are used to calculate the next fire date. Only Month, Day & Minutes are used. Other NSDateComponents such as
+ *       year, weekday, quarter, week of the year / month are not used in calculation for next fire date.
+ *       If its expected to fire on the same day, it should be at least 1 minute ahead or it could get scheduled for the next recurrent day.
  */
 @property(readonly, strong, nonatomic) NSDateComponents *fireDateComponents;
 
diff -ruN /Applications/Xcode_13.3.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMTimerTrigger.h /Applications/Xcode_14.0.0-beta.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMTimerTrigger.h
--- /Applications/Xcode_13.3.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMTimerTrigger.h	2022-02-23 07:57:21.000000000 -0500
+++ /Applications/Xcode_14.0.0-beta.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/HomeKit.framework/Headers/HMTimerTrigger.h	2022-05-31 15:02:57.000000000 -0400
@@ -26,6 +26,7 @@
  * @param name Name for the trigger.
  *
  * @param fireDate The initial fire date for the timer trigger. The seconds value must be zero.
+ *                 Date should be at least 1 minute ahead for reliable firing.
  *                 HMErrorCodeDateMustBeOnSpecifiedBoundaries will be returned when adding the trigger
  *                 to a home if the fireDate includes a seconds value other than 0.
  *
@@ -58,6 +59,8 @@
  * @discussion Timer triggers are only set at the top of the minute. When the timer trigger fires,
  *             it will typically fire within 1 minute of the scheduled fire date or calculated
  *             recurrence fire date, depending on how the system is managing its resources.
+ *
+ * @note Should be at least 1 minute ahead for reliable firing.
  */
 @property(readonly, copy, nonatomic) NSDate *fireDate;
 

```