# UserNotifications.framework
## Sebastien

``` diff
diff -ruN /tmp/92554-22398/UserNotifications.framework/Headers/UNNotificationContent.h /Applications/Xcode11-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UserNotifications.framework/Headers/UNNotificationContent.h
--- /tmp/92554-22398/UserNotifications.framework/Headers/UNNotificationContent.h	2019-07-02 15:16:24.000000000 -0400
+++ /Applications/Xcode11-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UserNotifications.framework/Headers/UNNotificationContent.h	2019-06-28 06:36:29.000000000 -0400
@@ -55,7 +55,7 @@
 @property (NS_NONATOMIC_IOSONLY, readonly, assign) NSUInteger summaryArgumentCount __API_AVAILABLE(ios(12.0)) __API_UNAVAILABLE(watchos, tvos);
 
 // An identifier for the content of the notification used by the system to customize the scene to be activated when tapping on a notification.
-@property (NS_NONATOMIC_IOSONLY, readonly, copy, nullable) NSString *targetContentIdentifier __API_AVAILABLE(ios(13_0)); // default nil
+@property (NS_NONATOMIC_IOSONLY, readonly, copy, nullable) NSString *targetContentIdentifier __API_AVAILABLE(ios(13.0)); // default nil
 
 @end
 
@@ -102,7 +102,7 @@
 @property (NS_NONATOMIC_IOSONLY, assign) NSUInteger summaryArgumentCount __API_AVAILABLE(ios(12.0)) __API_UNAVAILABLE(watchos, tvos);
 
 // An identifier for the content of the notification used by the system to customize the scene to be activated when tapping on a notification.
-@property (NS_NONATOMIC_IOSONLY, copy, nullable) NSString *targetContentIdentifier __API_AVAILABLE(ios(13_0)); // default nil
+@property (NS_NONATOMIC_IOSONLY, copy, nullable) NSString *targetContentIdentifier __API_AVAILABLE(ios(13.0)); // default nil
 
 @end
 
diff -ruN /tmp/92554-22398/UserNotifications.framework/Headers/UNNotificationSettings.h /Applications/Xcode11-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UserNotifications.framework/Headers/UNNotificationSettings.h
--- /tmp/92554-22398/UserNotifications.framework/Headers/UNNotificationSettings.h	2019-07-02 15:16:24.000000000 -0400
+++ /Applications/Xcode11-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UserNotifications.framework/Headers/UNNotificationSettings.h	2019-06-28 09:40:59.000000000 -0400
@@ -51,17 +51,6 @@
     UNAlertStyleAlert,
 } __API_AVAILABLE(macos(10.14), ios(10.0)) __API_UNAVAILABLE(watchos, tvos);
 
-typedef NS_ENUM(NSInteger, UNNotificationGroupingSetting) {
-    // Notifications are grouped by thread identifier.
-    UNNotificationGroupingSettingDefault,
-    
-    // Notifications are grouped by source.
-    UNNotificationGroupingSettingSource,
-    
-    // Notifications are not grouped.
-    UNNotificationGroupingSettingOff
-} __API_UNAVAILABLE(macos, ios, watchos, tvos);
-
 __API_AVAILABLE(macos(10.14), ios(10.0), watchos(3.0), tvos(10.0))
 @interface UNNotificationSettings : NSObject <NSCopying, NSSecureCoding>
 
@@ -85,8 +74,6 @@
 
 @property (NS_NONATOMIC_IOSONLY, readonly) UNNotificationSetting announcementSetting __API_AVAILABLE(ios(13.0), watchos(6.0)) __API_UNAVAILABLE(macos, tvos);
 
-@property (NS_NONATOMIC_IOSONLY, readonly, assign) UNNotificationGroupingSetting groupingSetting __API_UNAVAILABLE(macos, ios, watchos, tvos);
-
 - (instancetype)init NS_UNAVAILABLE;
 
 @end

```