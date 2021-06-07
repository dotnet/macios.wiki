#UserNotificationsUI.framework

``` diff
diff -ruN /Applications/Xcode_12.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UserNotificationsUI.framework/Headers/UNNotificationContentExtension.h /Applications/Xcode_13.0.0-beta.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UserNotificationsUI.framework/Headers/UNNotificationContentExtension.h
--- /Applications/Xcode_12.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UserNotificationsUI.framework/Headers/UNNotificationContentExtension.h	2021-03-16 08:46:19.000000000 -0400
+++ /Applications/Xcode_13.0.0-beta.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/UserNotificationsUI.framework/Headers/UNNotificationContentExtension.h	2021-06-02 12:45:54.000000000 -0400
@@ -7,10 +7,10 @@
 
 #import <TargetConditionals.h>
 
-#if TARGET_OS_IOS
-#import <UIKit/UIKit.h>
-#else
+#if TARGET_OS_OSX
 #import <AppKit/AppKit.h>
+#else
+#import <UIKit/UIKit.h>
 #endif
 
 @class UNNotification;
@@ -21,17 +21,17 @@
     UNNotificationContentExtensionMediaPlayPauseButtonTypeNone,
     UNNotificationContentExtensionMediaPlayPauseButtonTypeDefault,
     UNNotificationContentExtensionMediaPlayPauseButtonTypeOverlay,
-} __API_AVAILABLE(ios(10.0), macCatalyst(14.0), macos(11.0)) __API_UNAVAILABLE(tvos, watchos);
+} API_AVAILABLE(ios(10.0), macCatalyst(14.0), macos(11.0)) API_UNAVAILABLE(watchos, tvos);
 
 typedef NS_ENUM(NSUInteger, UNNotificationContentExtensionResponseOption) {
     UNNotificationContentExtensionResponseOptionDoNotDismiss,
     UNNotificationContentExtensionResponseOptionDismiss,
     UNNotificationContentExtensionResponseOptionDismissAndForwardAction,
-} __API_AVAILABLE(ios(10.0), macCatalyst(14.0), macos(11.0)) __API_UNAVAILABLE(tvos, watchos);
+} API_AVAILABLE(ios(10.0), macCatalyst(14.0), macos(11.0)) API_UNAVAILABLE(watchos, tvos);
 
 NS_ASSUME_NONNULL_BEGIN
 
-__API_AVAILABLE(ios(10.0), macCatalyst(14.0), macos(11.0)) __API_UNAVAILABLE(tvos, watchos)
+API_AVAILABLE(ios(10.0), macCatalyst(14.0), macos(11.0)) API_UNAVAILABLE(watchos, tvos)
 @protocol UNNotificationContentExtension <NSObject>
 
 // This will be called to send the notification to be displayed by
@@ -59,10 +59,10 @@
 @property (nonatomic, readonly, assign) CGRect mediaPlayPauseButtonFrame;
 
 // The tint color to use for the button.
-#if TARGET_OS_IOS
-@property (nonatomic, readonly, copy) UIColor *mediaPlayPauseButtonTintColor;
-#else
+#if TARGET_OS_OSX
 @property (nonatomic, readonly, copy) NSColor *mediaPlayPauseButtonTintColor;
+#else
+@property (nonatomic, readonly, copy) UIColor *mediaPlayPauseButtonTintColor;
 #endif
 
 // Called when the user taps the play or pause button.
@@ -74,17 +74,17 @@
 
 @interface NSExtensionContext (UNNotificationContentExtension)
 
-@property (nonatomic, copy) NSArray <UNNotificationAction *> *notificationActions __API_AVAILABLE(ios(12.0), macCatalyst(14.0), macos(11.0)) __API_UNAVAILABLE(tvos, watchos);
+@property (nonatomic, copy) NSArray <UNNotificationAction *> *notificationActions API_AVAILABLE(ios(12.0), macCatalyst(14.0), macos(11.0)) API_UNAVAILABLE(watchos, tvos);
 
 // Opens the corresponding applicaton and delivers it the default notification action response
-- (void)performNotificationDefaultAction __API_AVAILABLE(ios(12.0), macCatalyst(14.0), macos(11.0)) __API_UNAVAILABLE(tvos, watchos);
+- (void)performNotificationDefaultAction API_AVAILABLE(ios(12.0), macCatalyst(14.0), macos(11.0)) API_UNAVAILABLE(watchos, tvos);
 
-- (void)dismissNotificationContentExtension __API_AVAILABLE(ios(12.0), macCatalyst(14.0), macos(11.0)) __API_UNAVAILABLE(tvos, watchos);
+- (void)dismissNotificationContentExtension API_AVAILABLE(ios(12.0), macCatalyst(14.0), macos(11.0)) API_UNAVAILABLE(watchos, tvos);
 
 // Call these methods when the playback state changes in the content
 // extension to update the state of the media control button.
-- (void)mediaPlayingStarted __API_AVAILABLE(ios(10.0), macCatalyst(14.0), macos(11.0)) __API_UNAVAILABLE(tvos, watchos);
-- (void)mediaPlayingPaused __API_AVAILABLE(ios(10.0), macCatalyst(14.0), macos(11.0)) __API_UNAVAILABLE(tvos, watchos);
+- (void)mediaPlayingStarted API_AVAILABLE(ios(10.0), macCatalyst(14.0), macos(11.0)) API_UNAVAILABLE(watchos, tvos);
+- (void)mediaPlayingPaused API_AVAILABLE(ios(10.0), macCatalyst(14.0), macos(11.0)) API_UNAVAILABLE(watchos, tvos);
 
 @end
 

```