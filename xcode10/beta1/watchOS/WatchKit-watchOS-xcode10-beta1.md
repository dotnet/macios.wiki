#WatchKit.framework

``` diff
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/WatchKit.framework/Headers/WKAccessibility.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/WatchKit.framework/Headers/WKAccessibility.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/WatchKit.framework/Headers/WKAccessibility.h	2018-03-14 03:44:10.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/WatchKit.framework/Headers/WKAccessibility.h	2018-05-31 01:39:52.000000000 -0700
@@ -10,10 +10,10 @@
 
 NS_ASSUME_NONNULL_BEGIN
 
-WKI_EXTERN BOOL WKAccessibilityIsVoiceOverRunning() WK_AVAILABLE_WATCHOS_ONLY(2.0);
+WKI_EXTERN BOOL WKAccessibilityIsVoiceOverRunning(void) WK_AVAILABLE_WATCHOS_ONLY(2.0);
 WKI_EXTERN NSString *const WKAccessibilityVoiceOverStatusChanged WK_AVAILABLE_WATCHOS_ONLY(2.0);
 
-WKI_EXTERN BOOL WKAccessibilityIsReduceMotionEnabled() WK_AVAILABLE_WATCHOS_ONLY(4.0);
+WKI_EXTERN BOOL WKAccessibilityIsReduceMotionEnabled(void) WK_AVAILABLE_WATCHOS_ONLY(4.0);
 WKI_EXTERN NSString *const WKAccessibilityReduceMotionStatusDidChangeNotification WK_AVAILABLE_WATCHOS_ONLY(4.0);
 
 NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/WatchKit.framework/Headers/WKBackgroundTask.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/WatchKit.framework/Headers/WKBackgroundTask.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/WatchKit.framework/Headers/WKBackgroundTask.h	2018-03-14 03:05:34.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/WatchKit.framework/Headers/WKBackgroundTask.h	2018-05-31 01:40:15.000000000 -0700
@@ -5,8 +5,6 @@
 //  Copyright (c) 2016 Apple. All rights reserved.
 //
 
-#if TARGET_OS_WATCH
-
 #import <ClockKit/ClockKit.h>
 #import <WatchKit/WatchKit.h>
 #import <WatchKit/WKExtension.h>
@@ -75,6 +73,14 @@
 @interface WKWatchConnectivityRefreshBackgroundTask : WKRefreshBackgroundTask
 @end
 
+WK_AVAILABLE_WATCHOS_ONLY(5.0)
+@interface WKRelevantShortcutRefreshBackgroundTask : WKRefreshBackgroundTask
+@end
+
+WK_AVAILABLE_WATCHOS_ONLY(5.0)
+@interface WKIntentDidRunRefreshBackgroundTask : WKRefreshBackgroundTask
+@end
+
 @interface WKExtension (WKBackgroundTasks)
 
 // there can only be one background refresh request at any given time. Scheduling a second request will cancel the previously scheduled request
@@ -89,4 +95,3 @@
 
 NS_ASSUME_NONNULL_END
 
-#endif //TARGET_OS_WATCH
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/WatchKit.framework/Headers/WKCrownSequencer.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/WatchKit.framework/Headers/WKCrownSequencer.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/WatchKit.framework/Headers/WKCrownSequencer.h	2018-03-14 03:44:10.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/WatchKit.framework/Headers/WKCrownSequencer.h	2018-05-31 01:39:52.000000000 -0700
@@ -5,6 +5,9 @@
 //  Copyright © 2016 Apple Inc. All rights reserved.
 //
 
+#import <Foundation/Foundation.h>
+#import <WatchKit/WKDefines.h>
+
 NS_ASSUME_NONNULL_BEGIN
 
 @protocol WKCrownDelegate;
@@ -16,6 +19,7 @@
 @property (nonatomic, readonly) double rotationsPerSecond;
 @property (nonatomic, readonly, getter=isIdle) BOOL idle;
 
+
 - (instancetype)init NS_UNAVAILABLE;
 // Sets this sequencer as focused, automatically resigns focus of any WKPickerViews
 - (void)focus;
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/WatchKit.framework/Headers/WKExtension.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/WatchKit.framework/Headers/WKExtension.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/WatchKit.framework/Headers/WKExtension.h	2018-03-14 03:44:10.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/WatchKit.framework/Headers/WKExtension.h	2018-05-31 01:40:15.000000000 -0700
@@ -5,9 +5,9 @@
 //  Copyright (c) 2015 Apple Inc. All rights reserved.
 //
 
-#if TARGET_OS_WATCH
-
 #import <WatchKit/WKDefines.h>
+#import <WatchKit/WKInterfaceController.h>
+#import <Foundation/Foundation.h>
 
 NS_ASSUME_NONNULL_BEGIN
 
@@ -16,6 +16,7 @@
 @class UNNotification;
 @class UILocalNotification;
 @class WKRefreshBackgroundTask;
+@class INIntent, INIntentResponse;
 
 WK_AVAILABLE_WATCHOS_ONLY(2.0)
 @interface WKExtension : NSObject
@@ -60,8 +61,15 @@
 // iOS app started a workout. -[HKHealthStore startWorkoutSession:] should be called from here
 - (void)handleWorkoutConfiguration:(HKWorkoutConfiguration *)workoutConfiguration WK_AVAILABLE_WATCHOS_ONLY(3.0);
 
+// app crashed while in a workout
+- (void)handleActiveWorkoutRecovery WK_AVAILABLE_WATCHOS_ONLY(5.0);
+
+// app brought frontmost due to auto-launching audio apps
+- (void)handleRemoteNowPlayingActivity WK_AVAILABLE_WATCHOS_ONLY(5.0);
+
 - (void)handleUserActivity:(nullable NSDictionary *)userInfo;
 - (void)handleActivity:(NSUserActivity *)userActivity WK_AVAILABLE_WATCHOS_ONLY(3.2);
+- (void)handleIntent:(INIntent *)intent completionHandler:(void(^)(INIntentResponse *intentResponse))completionHandler WK_AVAILABLE_WATCHOS_ONLY(5.0);
 
 - (void)handleBackgroundTasks:(NSSet <WKRefreshBackgroundTask *> *)backgroundTasks WK_AVAILABLE_WATCHOS_ONLY(3.0);
 
@@ -79,4 +87,3 @@
 
 NS_ASSUME_NONNULL_END
 
-#endif // TARGET_OS_WATCH
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/WatchKit.framework/Headers/WKGestureRecognizer.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/WatchKit.framework/Headers/WKGestureRecognizer.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/WatchKit.framework/Headers/WKGestureRecognizer.h	2018-03-14 03:44:10.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/WatchKit.framework/Headers/WKGestureRecognizer.h	2018-05-31 01:39:52.000000000 -0700
@@ -5,10 +5,11 @@
 //  Copyright © 2015 Apple Inc. All rights reserved.
 //
 
-
+#import <Foundation/Foundation.h>
+#import <CoreGraphics/CGBase.h>
+#import <CoreGraphics/CGGeometry.h>
 #import <WatchKit/WKDefines.h>
 
-
 WK_AVAILABLE_WATCHOS_ONLY(3.0)
 typedef NS_ENUM(NSInteger, WKGestureRecognizerState) {
     WKGestureRecognizerStatePossible,   // = UIGestureRecognizerStatePossible
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/WatchKit.framework/Headers/WKInterfaceController.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/WatchKit.framework/Headers/WKInterfaceController.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/WatchKit.framework/Headers/WKInterfaceController.h	2018-03-14 03:44:10.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/WatchKit.framework/Headers/WKInterfaceController.h	2018-05-31 01:40:15.000000000 -0700
@@ -8,6 +8,7 @@
 #import <Foundation/Foundation.h>
 #import <CoreGraphics/CoreGraphics.h>
 #import <WatchKit/WKDefines.h>
+#import <UIKit/UIGeometry.h>
 
 NS_ASSUME_NONNULL_BEGIN
 
@@ -20,6 +21,7 @@
 @class UILocalNotification;
 @class PKPass;
 @class UNNotification;
+@class UNNotificationAction;
 
 typedef NS_ENUM(NSInteger, WKUserNotificationInterfaceType)  {
     WKUserNotificationInterfaceTypeDefault,
@@ -93,6 +95,7 @@
 @property (nonatomic, readonly) CGRect contentFrame;
 @property (nonatomic, strong, readonly) WKCrownSequencer *crownSequencer;
 
+
 - (void)willActivate;      // Called when watch interface is active and able to be updated. Can be called when interface is not visible.
 - (void)didDeactivate;     // Called when watch interface is no longer active and cannot be updated.
 
@@ -105,7 +108,6 @@
 
 - (void)table:(WKInterfaceTable *)table didSelectRowAtIndex:(NSInteger)rowIndex;  // row selection if controller has WKInterfaceTable property
 - (void)handleActionWithIdentifier:(nullable NSString *)identifier forNotification:(UNNotification *)notification WK_AVAILABLE_IOS_ONLY(10.0); // when the app is launched from a notification. If launched from app icon in notification UI, identifier will be empty
-- (void)handleUserActivity:(nullable NSDictionary *)userInfo WK_DEPRECATED_WATCHOS(2.0, 4.0, "use WKExtensionDelegate's handleUserActivity:"); // called on root controller(s) with user info
 
 - (void)setTitle:(nullable NSString *)title;        // title of controller. displayed when controller active
 
@@ -117,7 +119,6 @@
 - (void)interfaceOffsetDidScrollToTop WK_AVAILABLE_WATCHOS_ONLY(4.0); // called when user scrolled to the top of the interface controller and scrolling animation finished
 - (void)interfaceOffsetDidScrollToBottom WK_AVAILABLE_WATCHOS_ONLY(4.0); // called when user scrolled to the bottom of the interface controller and scrolling animation finished
 
-+ (void)reloadRootControllersWithNames:(NSArray<NSString*> *)names contexts:(nullable NSArray *)contexts WK_DEPRECATED_WATCHOS(2.0, 4.0, "use reloadRootPageControllersWithNames:contexts:orientation:pageIndex:");
 + (void)reloadRootPageControllersWithNames:(NSArray<NSString*> *)names contexts:(nullable NSArray *)contexts orientation:(WKPageOrientation)orientation pageIndex:(NSInteger)pageIndex WK_AVAILABLE_WATCHOS_ONLY(4.0);
 - (void)becomeCurrentPage;
 
@@ -129,7 +130,7 @@
 - (void)presentTextInputControllerWithSuggestionsForLanguage:(NSArray * __nullable (^ __nullable)(NSString *inputLanguage))suggestionsHandler allowedInputMode:(WKTextInputMode)inputMode completion:(void(^)(NSArray * __nullable results))completion; // will never go straight to dictation because allows for switching input language
 - (void)dismissTextInputController;
 
-WKI_EXTERN NSString *const UIUserNotificationActionResponseTypedTextKey WK_AVAILABLE_WATCHOS_ONLY(2.0);
+WKI_EXTERN NSString *const UIUserNotificationActionResponseTypedTextKey;
 
 WKI_EXTERN NSString *const WKMediaPlayerControllerOptionsAutoplayKey WK_AVAILABLE_WATCHOS_ONLY(2.0);      // NSNumber containing BOOL
 WKI_EXTERN NSString *const WKMediaPlayerControllerOptionsStartTimeKey WK_AVAILABLE_WATCHOS_ONLY(2.0);     // NSNumber containing NSTimeInterval
@@ -165,17 +166,18 @@
 - (void)addMenuItemWithItemIcon:(WKMenuItemIcon)itemIcon title:(NSString *)title action:(SEL)action;
 - (void)clearAllMenuItems;
 
-- (void)updateUserActivity:(NSString *)type userInfo:(nullable NSDictionary *)userInfo webpageURL:(nullable NSURL *)webpageURL;  // provide type and info to Handoff. userInfo and webpageUrl are passed to the application receiving the Handoff
+- (void)updateUserActivity:(NSUserActivity *)userActivity WK_AVAILABLE_WATCHOS_ONLY(5.0);
 - (void)invalidateUserActivity;
 
-+ (BOOL)openParentApplication:(NSDictionary *)userInfo reply:(nullable void(^)(NSDictionary * replyInfo, NSError * __nullable error)) reply WK_AVAILABLE_IOS_ONLY(8.2);    // launches containing iOS application on the phone. userInfo must be non-nil
-
 - (void)beginGlanceUpdates WK_DEPRECATED_WATCHOS(2.0, 4.0, "Glances are no longer supported");
 - (void)endGlanceUpdates WK_DEPRECATED_WATCHOS(2.0, 4.0, "Glances are no longer supported");
 
 // deprecated
+- (void)updateUserActivity:(NSString *)type userInfo:(nullable NSDictionary *)userInfo webpageURL:(nullable NSURL *)webpageURL WK_DEPRECATED_WATCHOS(3.0, 5.0, "use updateUserActivity:");
 - (void)handleActionWithIdentifier:(nullable NSString *)identifier forRemoteNotification:(NSDictionary *)remoteNotification WK_DEPRECATED_WATCHOS_IOS(2.0, 3.0, 8.2, 10.0, "use UNUserNotificationCenterDelegate");
 - (void)handleActionWithIdentifier:(nullable NSString *)identifier forLocalNotification:(UILocalNotification *)localNotification WK_DEPRECATED_WATCHOS_IOS(2.0, 3.0, 8.2, 10.0, "use UNUserNotificationCenterDelegate");
++ (void)reloadRootControllersWithNames:(NSArray<NSString*> *)names contexts:(nullable NSArray *)contexts WK_DEPRECATED_WATCHOS(2.0, 4.0, "use reloadRootPageControllersWithNames:contexts:orientation:pageIndex:");
+- (void)handleUserActivity:(nullable NSDictionary *)userInfo WK_DEPRECATED_WATCHOS(2.0, 4.0, "use WKExtensionDelegate's handleUserActivity:"); // called on root controller(s) with user info
 
 @end
 
@@ -184,14 +186,25 @@
 
 - (instancetype)init NS_DESIGNATED_INITIALIZER;
 
-- (void)didReceiveNotification:(UNNotification *)notification withCompletion:(void(^)(WKUserNotificationInterfaceType interface)) completionHandler WK_AVAILABLE_WATCHOS_IOS(3.0, 10.0);
+// notificationActions can only be changed from within didReceiveNotification:
+@property (nonatomic, copy) NSArray<UNNotificationAction *> *notificationActions WK_AVAILABLE_WATCHOS_ONLY(5.0);
+
+- (void)didReceiveNotification:(UNNotification *)notification WK_AVAILABLE_WATCHOS_ONLY(5.0);
 
 // Subclasses can implement to return an array of suggestions to use as text responses to a notification.
 - (nonnull NSArray<NSString *> *)suggestionsForResponseToActionWithIdentifier:(NSString *)identifier forNotification:(UNNotification *)notification inputLanguage:(NSString *)inputLanguage WK_AVAILABLE_WATCHOS_ONLY(3.0);
 
+// Opens the corresponding applicaton and delivers it the default notification action response
+- (void)performNotificationDefaultAction WK_AVAILABLE_WATCHOS_ONLY(5.0);
+
+// dismiss the UI from the WKUserNotificationInterfaceController
+- (void)performDismissAction WK_AVAILABLE_WATCHOS_ONLY(5.0);
+
 // deprecated
-- (void)didReceiveRemoteNotification:(NSDictionary *)remoteNotification withCompletion:(void(^)(WKUserNotificationInterfaceType interface)) completionHandler WK_DEPRECATED_WATCHOS_IOS(2.0, 3.0, 8.2, 10.0, "use didReceiveNotification:withCompletion:");
-- (void)didReceiveLocalNotification:(UILocalNotification *)localNotification withCompletion:(void(^)(WKUserNotificationInterfaceType interface)) completionHandler WK_DEPRECATED_WATCHOS_IOS(2.0, 3.0, 8.2, 10.0, "use didReceiveNotification:withCompletion:");
+- (void)dismissController WK_DEPRECATED_WATCHOS(2.0, 5.0, "use performDismissAction");
+- (void)didReceiveNotification:(UNNotification *)notification withCompletion:(void(^)(WKUserNotificationInterfaceType interface)) completionHandler WK_DEPRECATED_WATCHOS(3.0, 5.0, "use didReceiveNotification:");
+- (void)didReceiveRemoteNotification:(NSDictionary *)remoteNotification withCompletion:(void(^)(WKUserNotificationInterfaceType interface)) completionHandler WK_DEPRECATED_WATCHOS_IOS(2.0, 3.0, 8.2, 10.0, "use didReceiveNotification:");
+- (void)didReceiveLocalNotification:(UILocalNotification *)localNotification withCompletion:(void(^)(WKUserNotificationInterfaceType interface)) completionHandler WK_DEPRECATED_WATCHOS_IOS(2.0, 3.0, 8.2, 10.0, "use didReceiveNotification:");
 - (nonnull NSArray<NSString *> *)suggestionsForResponseToActionWithIdentifier:(NSString *)identifier forRemoteNotification:(NSDictionary *)remoteNotification inputLanguage:(NSString *)inputLanguage WK_AVAILABLE_WATCHOS_ONLY(2.0) WK_DEPRECATED_WATCHOS(2.0, 3.0, "use suggestionsForResponseToActionWithIdentifier:forNotification:inputLanguage:");
 - (nonnull NSArray<NSString *> *)suggestionsForResponseToActionWithIdentifier:(NSString *)identifier forLocalNotification:(UILocalNotification *)localNotification inputLanguage:(NSString *)inputLanguage WK_AVAILABLE_WATCHOS_ONLY(2.0) WK_DEPRECATED_WATCHOS(2.0, 3.0, "use suggestionsForResponseToActionWithIdentifier:forNotification:inputLanguage:");
 
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/WatchKit.framework/Headers/WKInterfaceDevice.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/WatchKit.framework/Headers/WKInterfaceDevice.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/WatchKit.framework/Headers/WKInterfaceDevice.h	2018-04-27 20:02:05.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/WatchKit.framework/Headers/WKInterfaceDevice.h	2018-05-31 01:40:15.000000000 -0700
@@ -5,6 +5,7 @@
 //  Copyright (c) 2014-2015 Apple Inc. All rights reserved.
 //
 
+#import <Foundation/Foundation.h>
 #import <CoreGraphics/CoreGraphics.h>
 #import <WatchKit/WKDefines.h>
 
@@ -47,30 +48,22 @@
     WKInterfaceDeviceCrownOrientationRight,
 } WK_AVAILABLE_WATCHOS_ONLY(3.0);
 
-#if TARGET_OS_WATCH
 typedef NS_ENUM(NSInteger, WKWaterResistanceRating) {
     WKWaterResistanceRatingIPX7 NS_SWIFT_NAME(ipx7),
     WKWaterResistanceRatingWR50 NS_SWIFT_NAME(wr50),
 } WK_AVAILABLE_WATCHOS_ONLY(3.0);
-#endif
 
 typedef NS_ENUM(NSInteger, WKInterfaceDeviceBatteryState) {
     WKInterfaceDeviceBatteryStateUnknown,
     WKInterfaceDeviceBatteryStateUnplugged,   // on battery, discharging
-    WKInterfaceDeviceBatteryStateCharging,    // plugged in, less than 100%
-    WKInterfaceDeviceBatteryStateFull,        // plugged in, at 100%
+    WKInterfaceDeviceBatteryStateCharging,    // charging, less than 100%
+    WKInterfaceDeviceBatteryStateFull,        // charged, at 100%
 } WK_AVAILABLE_WATCHOS_ONLY(4.0);
 
 @interface WKInterfaceDevice : NSObject
 
 + (WKInterfaceDevice *)currentDevice;
 
-- (BOOL)addCachedImage:(UIImage *)image name:(NSString *)name WK_AVAILABLE_IOS_ONLY(8.2);
-- (BOOL)addCachedImageWithData:(NSData *)imageData name:(NSString *)name WK_AVAILABLE_IOS_ONLY(8.2);
-- (void)removeCachedImageWithName:(NSString *)name WK_AVAILABLE_IOS_ONLY(8.2);
-- (void)removeAllCachedImages WK_AVAILABLE_IOS_ONLY(8.2);
-@property (nonatomic, readonly, strong) NSDictionary<NSString*, NSNumber*> *cachedImages WK_AVAILABLE_IOS_ONLY(8.2); // name and size of cached images
-
 @property (nonatomic, readonly) CGRect screenBounds;
 @property (nonatomic, readonly) CGFloat screenScale;
 @property (nonatomic,getter=isBatteryMonitoringEnabled) BOOL batteryMonitoringEnabled WK_AVAILABLE_WATCHOS_ONLY(4.0); // default is NO
@@ -90,9 +83,7 @@
 @property(nonatomic, readonly, copy) NSString *localizedModel WK_AVAILABLE_WATCHOS_IOS(2.0,9.0); // localized version of model
 @property(nonatomic, readonly, copy) NSString *systemName     WK_AVAILABLE_WATCHOS_IOS(2.0,9.0); // e.g. @"watchOS"
 
-#if TARGET_OS_WATCH
 @property (nonatomic,readonly) WKWaterResistanceRating waterResistanceRating WK_AVAILABLE_WATCHOS_ONLY(3.0);
-#endif
 
 - (void)playHaptic:(WKHapticType)type WK_AVAILABLE_WATCHOS_ONLY(2.0);
 @end
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/WatchKit.framework/Headers/WKInterfaceInlineMovie.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/WatchKit.framework/Headers/WKInterfaceInlineMovie.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/WatchKit.framework/Headers/WKInterfaceInlineMovie.h	2018-03-14 03:44:10.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/WatchKit.framework/Headers/WKInterfaceInlineMovie.h	2018-05-31 01:39:53.000000000 -0700
@@ -8,6 +8,7 @@
 #import <Foundation/Foundation.h>
 #import <WatchKit/WKDefines.h>
 #import <WatchKit/WKInterfaceObject.h>
+#import <WatchKit/WKInterfaceController.h>
 
 @class WKImage;
 
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/WatchKit.framework/Headers/WKInterfaceObject.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/WatchKit.framework/Headers/WKInterfaceObject.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/WatchKit.framework/Headers/WKInterfaceObject.h	2018-03-14 03:44:10.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/WatchKit.framework/Headers/WKInterfaceObject.h	2018-05-31 01:39:53.000000000 -0700
@@ -7,11 +7,7 @@
 
 #import <Foundation/Foundation.h>
 #import <CoreGraphics/CoreGraphics.h>
-#if TARGET_OS_WATCH
 #import <UIKit/UIAccessibilityConstants.h>
-#else
-#import <UIKit/UIAccessibility.h>
-#endif
 #import <WatchKit/WKDefines.h>
 #import <WatchKit/WKInterfaceDevice.h>
 
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/WatchKit.framework/Headers/WatchKit.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/WatchKit.framework/Headers/WatchKit.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/WatchKit.framework/Headers/WatchKit.h	2018-03-14 03:44:10.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/WatchKit.framework/Headers/WatchKit.h	2018-05-31 01:39:53.000000000 -0700
@@ -23,7 +23,6 @@
 #import <WatchKit/WKInterfaceSeparator.h>
 #import <WatchKit/WKInterfaceSlider.h>
 #import <WatchKit/WKInterfaceSwitch.h>
-#if TARGET_OS_WATCH
 #import <WatchKit/WKAlertAction.h>
 #import <WatchKit/WKExtension.h>
 #import <WatchKit/WKAudioFileAsset.h>
@@ -40,4 +39,4 @@
 #import <WatchKit/WKGestureRecognizer.h>
 #import <WatchKit/WKCrownSequencer.h>
 #import <WatchKit/WKBackgroundTask.h>
-#endif
+

```