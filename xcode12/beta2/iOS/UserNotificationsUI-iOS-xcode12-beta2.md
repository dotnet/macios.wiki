#UserNotificationsUI.framework
https://github.com/xamarin/xamarin-macios/pull/9035

``` diff
diff -ruN /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UserNotificationsUI.framework/Headers/UNNotificationContentExtension.h /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UserNotificationsUI.framework/Headers/UNNotificationContentExtension.h
--- /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UserNotificationsUI.framework/Headers/UNNotificationContentExtension.h	2020-06-18 10:42:48.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UserNotificationsUI.framework/Headers/UNNotificationContentExtension.h	2020-07-01 15:13:27.000000000 -0400
@@ -21,17 +21,17 @@
     UNNotificationContentExtensionMediaPlayPauseButtonTypeNone,
     UNNotificationContentExtensionMediaPlayPauseButtonTypeDefault,
     UNNotificationContentExtensionMediaPlayPauseButtonTypeOverlay,
-} __API_AVAILABLE(ios(10.0)) __API_UNAVAILABLE(macCatalyst, macos) __API_UNAVAILABLE(tvos, watchos);
+} __API_AVAILABLE(ios(10.0), macCatalyst(14.0), macos(10.16)) __API_UNAVAILABLE(tvos, watchos);
 
 typedef NS_ENUM(NSUInteger, UNNotificationContentExtensionResponseOption) {
     UNNotificationContentExtensionResponseOptionDoNotDismiss,
     UNNotificationContentExtensionResponseOptionDismiss,
     UNNotificationContentExtensionResponseOptionDismissAndForwardAction,
-} __API_AVAILABLE(ios(10.0)) __API_UNAVAILABLE(macCatalyst, macos) __API_UNAVAILABLE(tvos, watchos);
+} __API_AVAILABLE(ios(10.0), macCatalyst(14.0), macos(10.16)) __API_UNAVAILABLE(tvos, watchos);
 
 NS_ASSUME_NONNULL_BEGIN
 
-__API_AVAILABLE(ios(10.0)) __API_UNAVAILABLE(macCatalyst, macos) __API_UNAVAILABLE(tvos, watchos)
+__API_AVAILABLE(ios(10.0), macCatalyst(14.0), macos(10.16)) __API_UNAVAILABLE(tvos, watchos)
 @protocol UNNotificationContentExtension <NSObject>
 
 // This will be called to send the notification to be displayed by
@@ -74,17 +74,17 @@
 
 @interface NSExtensionContext (UNNotificationContentExtension)
 
-@property (nonatomic, copy) NSArray <UNNotificationAction *> *notificationActions __API_AVAILABLE(ios(12.0), macCatalyst(10.16), macos(10.16)) __API_UNAVAILABLE(tvos, watchos);
+@property (nonatomic, copy) NSArray <UNNotificationAction *> *notificationActions __API_AVAILABLE(ios(12.0), macCatalyst(14.0), macos(10.16)) __API_UNAVAILABLE(tvos, watchos);
 
 // Opens the corresponding applicaton and delivers it the default notification action response
-- (void)performNotificationDefaultAction __API_AVAILABLE(ios(12.0), macCatalyst(10.16), macos(10.16)) __API_UNAVAILABLE(tvos, watchos);
+- (void)performNotificationDefaultAction __API_AVAILABLE(ios(12.0), macCatalyst(14.0), macos(10.16)) __API_UNAVAILABLE(tvos, watchos);
 
-- (void)dismissNotificationContentExtension __API_AVAILABLE(ios(12.0), macCatalyst(10.16), macos(10.16)) __API_UNAVAILABLE(tvos, watchos);
+- (void)dismissNotificationContentExtension __API_AVAILABLE(ios(12.0), macCatalyst(14.0), macos(10.16)) __API_UNAVAILABLE(tvos, watchos);
 
 // Call these methods when the playback state changes in the content
 // extension to update the state of the media control button.
-- (void)mediaPlayingStarted __API_AVAILABLE(ios(10.0), macCatalyst(10.16), macos(10.16)) __API_UNAVAILABLE(tvos, watchos);
-- (void)mediaPlayingPaused __API_AVAILABLE(ios(10.0), macCatalyst(10.16), macos(10.16)) __API_UNAVAILABLE(tvos, watchos);
+- (void)mediaPlayingStarted __API_AVAILABLE(ios(10.0), macCatalyst(14.0), macos(10.16)) __API_UNAVAILABLE(tvos, watchos);
+- (void)mediaPlayingPaused __API_AVAILABLE(ios(10.0), macCatalyst(14.0), macos(10.16)) __API_UNAVAILABLE(tvos, watchos);
 
 @end
 

```