#UserNotificationsUI.framework

``` diff
diff -ruN /Applications/Xcode_12.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UserNotificationsUI.framework/Headers/UNNotificationContentExtension.h /Applications/Xcode_13.0.0-beta.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UserNotificationsUI.framework/Headers/UNNotificationContentExtension.h
--- /Applications/Xcode_12.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UserNotificationsUI.framework/Headers/UNNotificationContentExtension.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_13.0.0-beta.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UserNotificationsUI.framework/Headers/UNNotificationContentExtension.h	2021-06-02 05:34:18.000000000 -0400
@@ -0,0 +1,91 @@
+//
+//  UNNotificationContentExtension.h
+//  UserNotificationsUI
+//
+//  Copyright © 2015 Apple. All rights reserved.
+//
+
+#import <TargetConditionals.h>
+
+#if TARGET_OS_OSX
+#import <AppKit/AppKit.h>
+#else
+#import <UIKit/UIKit.h>
+#endif
+
+@class UNNotification;
+@class UNNotificationAction;
+@class UNNotificationResponse;
+
+typedef NS_ENUM(NSUInteger, UNNotificationContentExtensionMediaPlayPauseButtonType) {
+    UNNotificationContentExtensionMediaPlayPauseButtonTypeNone,
+    UNNotificationContentExtensionMediaPlayPauseButtonTypeDefault,
+    UNNotificationContentExtensionMediaPlayPauseButtonTypeOverlay,
+} API_AVAILABLE(ios(10.0), macCatalyst(14.0), macos(11.0)) API_UNAVAILABLE(watchos, tvos);
+
+typedef NS_ENUM(NSUInteger, UNNotificationContentExtensionResponseOption) {
+    UNNotificationContentExtensionResponseOptionDoNotDismiss,
+    UNNotificationContentExtensionResponseOptionDismiss,
+    UNNotificationContentExtensionResponseOptionDismissAndForwardAction,
+} API_AVAILABLE(ios(10.0), macCatalyst(14.0), macos(11.0)) API_UNAVAILABLE(watchos, tvos);
+
+NS_ASSUME_NONNULL_BEGIN
+
+API_AVAILABLE(ios(10.0), macCatalyst(14.0), macos(11.0)) API_UNAVAILABLE(watchos, tvos)
+@protocol UNNotificationContentExtension <NSObject>
+
+// This will be called to send the notification to be displayed by
+// the extension. If the extension is being displayed and more related
+// notifications arrive (eg. more messages for the same conversation)
+// the same method will be called for each new notification.
+- (void)didReceiveNotification:(UNNotification *)notification;
+
+@optional
+
+// If implemented, the method will be called when the user taps on one
+// of the notification actions. The completion handler can be called
+// after handling the action to dismiss the notification and forward the
+// action to the app if necessary.
+- (void)didReceiveNotificationResponse:(UNNotificationResponse *)response completionHandler:(void (^)(UNNotificationContentExtensionResponseOption option))completion;
+
+// Implementing this method and returning a button type other that "None" will
+// make the notification attempt to draw a play/pause button correctly styled
+// for that type.
+@property (nonatomic, readonly, assign) UNNotificationContentExtensionMediaPlayPauseButtonType mediaPlayPauseButtonType;
+
+// Implementing this method and returning a non-empty frame will make
+// the notification draw a button that allows the user to play and pause
+// media content embedded in the notification.
+@property (nonatomic, readonly, assign) CGRect mediaPlayPauseButtonFrame;
+
+// The tint color to use for the button.
+#if TARGET_OS_OSX
+@property (nonatomic, readonly, copy) NSColor *mediaPlayPauseButtonTintColor;
+#else
+@property (nonatomic, readonly, copy) UIColor *mediaPlayPauseButtonTintColor;
+#endif
+
+// Called when the user taps the play or pause button.
+- (void)mediaPlay;
+- (void)mediaPause;
+
+@end
+
+
+@interface NSExtensionContext (UNNotificationContentExtension)
+
+@property (nonatomic, copy) NSArray <UNNotificationAction *> *notificationActions API_AVAILABLE(ios(12.0), macCatalyst(14.0), macos(11.0)) API_UNAVAILABLE(watchos, tvos);
+
+// Opens the corresponding applicaton and delivers it the default notification action response
+- (void)performNotificationDefaultAction API_AVAILABLE(ios(12.0), macCatalyst(14.0), macos(11.0)) API_UNAVAILABLE(watchos, tvos);
+
+- (void)dismissNotificationContentExtension API_AVAILABLE(ios(12.0), macCatalyst(14.0), macos(11.0)) API_UNAVAILABLE(watchos, tvos);
+
+// Call these methods when the playback state changes in the content
+// extension to update the state of the media control button.
+- (void)mediaPlayingStarted API_AVAILABLE(ios(10.0), macCatalyst(14.0), macos(11.0)) API_UNAVAILABLE(watchos, tvos);
+- (void)mediaPlayingPaused API_AVAILABLE(ios(10.0), macCatalyst(14.0), macos(11.0)) API_UNAVAILABLE(watchos, tvos);
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_12.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UserNotificationsUI.framework/Headers/UserNotificationsUI.h /Applications/Xcode_13.0.0-beta.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UserNotificationsUI.framework/Headers/UserNotificationsUI.h
--- /Applications/Xcode_12.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UserNotificationsUI.framework/Headers/UserNotificationsUI.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_13.0.0-beta.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UserNotificationsUI.framework/Headers/UserNotificationsUI.h	2021-06-01 22:11:24.000000000 -0400
@@ -0,0 +1,8 @@
+//
+//  UserNotificationsUI.h
+//  UserNotificationsUI
+//
+//  Copyright © 2015 Apple. All rights reserved.
+//
+
+#import <UserNotificationsUI/UNNotificationContentExtension.h>

```