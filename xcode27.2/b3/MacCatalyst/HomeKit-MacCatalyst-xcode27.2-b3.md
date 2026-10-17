#HomeKit.framework

``` diff
diff -ruN /Applications/Xcode_27.1.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/iOSSupport/System/Library/Frameworks/HomeKit.framework/Headers/HMCalendarEvent.h /Applications/Xcode_27.2.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/iOSSupport/System/Library/Frameworks/HomeKit.framework/Headers/HMCalendarEvent.h
--- /Applications/Xcode_27.1.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/iOSSupport/System/Library/Frameworks/HomeKit.framework/Headers/HMCalendarEvent.h	2026-08-08 23:39:29
+++ /Applications/Xcode_27.2.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/iOSSupport/System/Library/Frameworks/HomeKit.framework/Headers/HMCalendarEvent.h	2026-10-04 04:14:58
@@ -14,7 +14,7 @@
  *
  * @note: Not all the fields in NSDateComponents are used to calculate the next fire date. Only Month, Day & Minutes are used. Other NSDateComponents such as
  *       year, weekday, quarter, week of the year / month are not used in calculation for next fire date.
- *       If its expected to fire on the same day, it should be at least 1 minute ahead or it could get scheduled for the next recurrent day.
+ *       If it's expected to fire on the same day, it should be at least 1 minute ahead or it could get scheduled for the next recurrent day.
  */
 HM_EXTERN NS_SWIFT_SENDABLE API_AVAILABLE(ios(11.0), watchos(4.0), tvos(11.0), macCatalyst(14.0)) API_UNAVAILABLE(macos)
 @interface HMCalendarEvent : HMTimeEvent<NSCopying, NSMutableCopying>
@@ -28,7 +28,7 @@
  *
  * @note: Not all the fields in NSDateComponents are used to calculate the next fire date. Only Month, Day & Minutes are used. Other NSDateComponents such as
  *       year, weekday, quarter, week of the year / month are not used in calculation for next fire date.
- *       If its expected to fire on the same day, it should be at least 1 minute ahead or it could get scheduled for the next recurrent day.
+ *       If it's expected to fire on the same day, it should be at least 1 minute ahead or it could get scheduled for the next recurrent day.
  *
  * @return Instance object representing the event trigger.
  */
@@ -40,7 +40,7 @@
  *
  * @note: Not all the fields in NSDateComponents are used to calculate the next fire date. Only Month, Day & Minutes are used. Other NSDateComponents such as
  *       year, weekday, quarter, week of the year / month are not used in calculation for next fire date.
- *       If its expected to fire on the same day, it should be at least 1 minute ahead or it could get scheduled for the next recurrent day.
+ *       If it's expected to fire on the same day, it should be at least 1 minute ahead or it could get scheduled for the next recurrent day.
  */
 @property (nonatomic, readonly, strong) NSDateComponents *fireDateComponents;
 
diff -ruN /Applications/Xcode_27.1.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/iOSSupport/System/Library/Frameworks/HomeKit.framework/Headers/HMError.h /Applications/Xcode_27.2.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/iOSSupport/System/Library/Frameworks/HomeKit.framework/Headers/HMError.h
--- /Applications/Xcode_27.1.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/iOSSupport/System/Library/Frameworks/HomeKit.framework/Headers/HMError.h	2026-08-12 00:07:48
+++ /Applications/Xcode_27.2.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/iOSSupport/System/Library/Frameworks/HomeKit.framework/Headers/HMError.h	2026-09-13 23:13:34
@@ -14,7 +14,7 @@
 
 /*!
  * @brief This enumeration describes the possible error constants that can be
- *        returned from the the HomeKit APIs.
+ *        returned from the HomeKit APIs.
  */
 typedef NS_ENUM(NSInteger, HMErrorCode) {
     HMErrorCodeUnexpectedError API_AVAILABLE(ios(11.2), watchos(4.2), tvos(11.2)) = -1,
diff -ruN /Applications/Xcode_27.1.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/iOSSupport/System/Library/Frameworks/HomeKit.framework/Headers/HMServiceGroup.h /Applications/Xcode_27.2.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/iOSSupport/System/Library/Frameworks/HomeKit.framework/Headers/HMServiceGroup.h
--- /Applications/Xcode_27.1.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/iOSSupport/System/Library/Frameworks/HomeKit.framework/Headers/HMServiceGroup.h	2026-08-08 23:39:29
+++ /Applications/Xcode_27.2.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/iOSSupport/System/Library/Frameworks/HomeKit.framework/Headers/HMServiceGroup.h	2026-10-04 04:14:58
@@ -51,7 +51,7 @@
 - (void)updateName:(NSString *)name completionHandler:(void (^)(NSError *__nullable error))completion API_UNAVAILABLE(watchos, tvos);
 
 /*!
- * @brief Adds an service to this service group. The service and the group must be part of the same
+ * @brief Adds a service to this service group. The service and the group must be part of the same
  *        home. A service can be added to multiple service groups, e.g., a light can be added
  *        to "Desk Lamps" as well as "Dimmable Lamps" service groups.
  *
@@ -64,7 +64,7 @@
 - (void)addService:(HMService *)service completionHandler:(void (^)(NSError *__nullable error))completion API_UNAVAILABLE(watchos, tvos);
 
 /*!
- * @brief Removes an service from this service group.
+ * @brief Removes a service from this service group.
  *
  * @param service Service to remove from this group.
  *

```