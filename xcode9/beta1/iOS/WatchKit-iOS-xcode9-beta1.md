#WatchKit.framework
## Sebastien

``` diff
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/WatchKit.framework/Headers/WKBackgroundTask.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/WatchKit.framework/Headers/WKBackgroundTask.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/WatchKit.framework/Headers/WKBackgroundTask.h	2016-11-03 22:53:05.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/WatchKit.framework/Headers/WKBackgroundTask.h	2017-05-20 04:18:23.000000000 -0400
@@ -27,21 +27,34 @@
 @interface WKRefreshBackgroundTask : NSObject
 @property (readonly, nullable) id<NSSecureCoding> userInfo;
 
-- (void)setTaskCompleted;   // developer should call this when this task has been completed
+- (void)setTaskCompleted   WK_DEPRECATED_WATCHOS(3_0, 4_0, "Use -setTaskCompletedWithSnapshot: instead, pass NO to duplicate existing behavior");
+
+// When completing a non-snapshot task the developer has the option of requesting an immediate snapshot refresh
+// This request counts against the standard snapshot budget and will overwrite requests made through scheduleSnapshotRefreshWithPreferredDate
+// Your app will receive a WKSnapshotRefreshBackgroundTask when the snapshot is run.
+- (void)setTaskCompletedWithSnapshot:(BOOL)refreshSnapshot  WK_AVAILABLE_WATCHOS_ONLY(4.0);
 @end
 
 WK_AVAILABLE_WATCHOS_ONLY(3.0)
 @interface WKApplicationRefreshBackgroundTask : WKRefreshBackgroundTask
 @end
 
+typedef NS_ENUM(NSUInteger, WKSnapshotReason) {
+    WKSnapshotReasonAppScheduled = 0,      // app scheduled snapshot. provided only when app is in dock.
+    WKSnapshotReasonReturnToDefaultState,  // app should return to its default state.
+    WKSnapshotReasonComplicationUpdate,    // complication update triggered a snapshot. provided only when app is an enabled complication.
+    WKSnapshotReasonPrelaunch,             // app has been prelaunched.
+    WKSnapshotReasonAppBackgrounded        // app returned to the background after being in the foreground.
+} WK_AVAILABLE_WATCHOS_ONLY(4.0);
+
 WK_AVAILABLE_WATCHOS_ONLY(3.0)
 @interface WKSnapshotRefreshBackgroundTask : WKRefreshBackgroundTask
-@property (readonly) BOOL returnToDefaultState;
+@property (readonly) BOOL returnToDefaultState WK_DEPRECATED_WATCHOS(3_0, 4_0, "Use reasonForSnapshot instead, WKSnapshotReasonReturnToPrimaryUI is equivalent to returnToDefaultState=true");
+@property (readonly) WKSnapshotReason reasonForSnapshot WK_AVAILABLE_WATCHOS_ONLY(4.0);
 
 // developer should call setTaskCompletedWithDefaultStateRestored when preparation for snapshot has been completed
 // restoredDefaultState             -   YES if the app is its default state
 // estimatedSnapshotExpiration      -      Date at which the snapshot should be scheduled for replacement.
-//                                         If nil then the snapshot needs to be replaced asap.
 //                                         Use [NSDate distantFuture] if the snapshot doesn't need to be replaced.
 // userInfo                         -   Will be returned with the task that eventually runs
 - (void)setTaskCompletedWithDefaultStateRestored:(BOOL)restoredDefaultState
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/WatchKit.framework/Headers/WKExtension.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/WatchKit.framework/Headers/WKExtension.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/WatchKit.framework/Headers/WKExtension.h	2017-02-20 21:02:09.000000000 -0500
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/WatchKit.framework/Headers/WKExtension.h	2017-05-20 04:18:24.000000000 -0400
@@ -26,6 +26,7 @@
 
 @property (nonatomic, weak, nullable) id<WKExtensionDelegate> delegate;
 @property (nonatomic, readonly, nullable) WKInterfaceController *rootInterfaceController;
+@property (nonatomic, readonly, nullable) WKInterfaceController *visibleInterfaceController WK_AVAILABLE_WATCHOS_ONLY(4.0); // in the cases when queried after an app launch we will return the instance of the last visible interface controller
 
 typedef NS_ENUM(NSInteger, WKApplicationState) {
     WKApplicationStateActive,
@@ -33,6 +34,14 @@
     WKApplicationStateBackground,
 } WK_AVAILABLE_WATCHOS_ONLY(3.0);
 @property (nonatomic, readonly) WKApplicationState applicationState WK_AVAILABLE_WATCHOS_ONLY(3.0);
+@property (nonatomic, readonly) BOOL isApplicationRunningInDock WK_AVAILABLE_WATCHOS_ONLY(4.0);
+@property (nonatomic, getter=isAutorotating) BOOL autorotating WK_AVAILABLE_WATCHOS_ONLY(4.0);	  // default is NO
+
+// when frontmostTimeoutExtended is YES, default time for "ON SCREEN WAKE SHOW LAST APP" setting of 2 minutes will be extended to 8 minutes for this app
+@property (nonatomic, getter=isFrontmostTimeoutExtended) BOOL frontmostTimeoutExtended WK_AVAILABLE_WATCHOS_ONLY(4.0);
+
+// Only an application which is in an active workout or location session and is foreground is allowed to enable water lock
+- (void)enableWaterLock WK_AVAILABLE_WATCHOS_ONLY(4.0);
 
 @end
 
@@ -55,6 +64,8 @@
 
 - (void)handleBackgroundTasks:(NSSet <WKRefreshBackgroundTask *> *)backgroundTasks WK_AVAILABLE_WATCHOS_ONLY(3.0);
 
+- (void)deviceOrientationDidChange WK_AVAILABLE_WATCHOS_ONLY(4.0); // called when WKInterfaceDeviceWristLocation or WKInterfaceDeviceCrownOrientation changes
+
 // deprecated
 - (void)handleActionWithIdentifier:(nullable NSString *)identifier forRemoteNotification:(NSDictionary *)remoteNotification WK_DEPRECATED_WATCHOS(2.0, 3.0, "use UNUserNotificationCenterDelegate");
 - (void)handleActionWithIdentifier:(nullable NSString *)identifier forLocalNotification:(UILocalNotification *)localNotification WK_DEPRECATED_WATCHOS(2.0, 3.0, "use UNUserNotificationCenterDelegate");
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/WatchKit.framework/Headers/WKInterfaceController.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/WatchKit.framework/Headers/WKInterfaceController.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/WatchKit.framework/Headers/WKInterfaceController.h	2016-11-03 22:53:05.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/WatchKit.framework/Headers/WKInterfaceController.h	2017-05-20 04:18:23.000000000 -0400
@@ -15,6 +15,7 @@
 @class WKInterfaceTable;
 @class WKInterfacePicker;
 @class WKCrownSequencer;
+@class WKInterfaceObject;
 @class UIImage;
 @class UILocalNotification;
 @class PKPass;
@@ -56,6 +57,17 @@
     WKAlertControllerStyleActionSheet,
 } WK_AVAILABLE_WATCHOS_ONLY(2.0);
 
+typedef NS_ENUM(NSInteger, WKPageOrientation) {
+    WKPageOrientationHorizontal,
+    WKPageOrientationVertical,
+} WK_AVAILABLE_WATCHOS_ONLY(4.0);
+
+typedef NS_ENUM(NSInteger, WKInterfaceScrollPosition) {
+    WKInterfaceScrollPositionTop,
+    WKInterfaceScrollPositionCenteredVertically,
+    WKInterfaceScrollPositionBottom
+} WK_AVAILABLE_WATCHOS_ONLY(4.0);
+
 
 typedef NS_ENUM(NSInteger, WKVideoGravity)  {
 	WKVideoGravityResizeAspect,
@@ -93,15 +105,20 @@
 
 - (void)table:(WKInterfaceTable *)table didSelectRowAtIndex:(NSInteger)rowIndex;  // row selection if controller has WKInterfaceTable property
 - (void)handleActionWithIdentifier:(nullable NSString *)identifier forNotification:(UNNotification *)notification WK_AVAILABLE_IOS_ONLY(10.0); // when the app is launched from a notification. If launched from app icon in notification UI, identifier will be empty
-- (void)handleUserActivity:(nullable NSDictionary *)userInfo; // called on root controller(s) with user info
+- (void)handleUserActivity:(nullable NSDictionary *)userInfo WK_DEPRECATED_WATCHOS(2.0, 4.0, "use WKExtensionDelegate's handleUserActivity:"); // called on root controller(s) with user info
 
 - (void)setTitle:(nullable NSString *)title;        // title of controller. displayed when controller active
 
-- (void)pushControllerWithName:(NSString *)name context:(nullable id)context;  // context passed to child controller via initWithContext:
+- (void)pushControllerWithName:(NSString *)name context:(nullable id)context;  // context passed to child controller via awakeWithContext:
 - (void)popController;
 - (void)popToRootController;
+- (void)scrollToObject:(WKInterfaceObject *)object atScrollPosition:(WKInterfaceScrollPosition)scrollPosition animated:(BOOL)animated WK_AVAILABLE_WATCHOS_ONLY(4.0);
+- (void)interfaceDidScrollToTop WK_AVAILABLE_WATCHOS_ONLY(4.0); // Called when user tapped on status bar for scroll-to-top gesture and scrolling animation finished. May be called immediately if already at top
+- (void)interfaceOffsetDidScrollToTop WK_AVAILABLE_WATCHOS_ONLY(4.0); // called when user scrolled to the top of the interface controller and scrolling animation finished
+- (void)interfaceOffsetDidScrollToBottom WK_AVAILABLE_WATCHOS_ONLY(4.0); // called when user scrolled to the bottom of the interface controller and scrolling animation finished
 
-+ (void)reloadRootControllersWithNames:(NSArray<NSString*> *)names contexts:(nullable NSArray *)contexts;
++ (void)reloadRootControllersWithNames:(NSArray<NSString*> *)names contexts:(nullable NSArray *)contexts WK_DEPRECATED_WATCHOS(2.0, 4.0, "use reloadRootPageControllersWithNames:contexts:orientation:pageIndex:");
++ (void)reloadRootPageControllersWithNames:(NSArray<NSString*> *)names contexts:(nullable NSArray *)contexts orientation:(WKPageOrientation)orientation pageIndex:(NSInteger)pageIndex WK_AVAILABLE_WATCHOS_ONLY(4.0);
 - (void)becomeCurrentPage;
 
 - (void)presentControllerWithName:(NSString *)name context:(nullable id)context; // modal presentation
@@ -109,7 +126,7 @@
 - (void)dismissController;
 
 - (void)presentTextInputControllerWithSuggestions:(nullable NSArray<NSString*> *)suggestions allowedInputMode:(WKTextInputMode)inputMode completion:(void(^)(NSArray * __nullable results))completion; // results is nil if cancelled
-- (void)presentTextInputControllerWithSuggestionsForLanguage:(NSArray * __nullable (^ __nullable)(NSString *inputLanguage))suggestionsHandler allowedInputMode:(WKTextInputMode)inputMode completion:(void(^)(NSArray * __nullable results))completion;
+- (void)presentTextInputControllerWithSuggestionsForLanguage:(NSArray * __nullable (^ __nullable)(NSString *inputLanguage))suggestionsHandler allowedInputMode:(WKTextInputMode)inputMode completion:(void(^)(NSArray * __nullable results))completion; // will never go straight to dictation because allows for switching input language
 - (void)dismissTextInputController;
 
 WKI_EXTERN NSString *const UIUserNotificationActionResponseTypedTextKey WK_AVAILABLE_WATCHOS_ONLY(2.0);
@@ -153,8 +170,8 @@
 
 + (BOOL)openParentApplication:(NSDictionary *)userInfo reply:(nullable void(^)(NSDictionary * replyInfo, NSError * __nullable error)) reply WK_AVAILABLE_IOS_ONLY(8.2);    // launches containing iOS application on the phone. userInfo must be non-nil
 
-- (void)beginGlanceUpdates WK_AVAILABLE_WATCHOS_ONLY(2.0);
-- (void)endGlanceUpdates WK_AVAILABLE_WATCHOS_ONLY(2.0);
+- (void)beginGlanceUpdates WK_DEPRECATED_WATCHOS(2.0, 4.0, "Glances are no longer supported");
+- (void)endGlanceUpdates WK_DEPRECATED_WATCHOS(2.0, 4.0, "Glances are no longer supported");
 
 // deprecated
 - (void)handleActionWithIdentifier:(nullable NSString *)identifier forRemoteNotification:(NSDictionary *)remoteNotification WK_DEPRECATED_WATCHOS_IOS(2.0, 3.0, 8.2, 10.0, "use UNUserNotificationCenterDelegate");
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/WatchKit.framework/Headers/WKInterfaceDevice.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/WatchKit.framework/Headers/WKInterfaceDevice.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/WatchKit.framework/Headers/WKInterfaceDevice.h	2016-11-03 22:53:05.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/WatchKit.framework/Headers/WKInterfaceDevice.h	2017-05-20 02:39:31.000000000 -0400
@@ -54,6 +54,13 @@
 } WK_AVAILABLE_WATCHOS_ONLY(3.0);
 #endif
 
+typedef NS_ENUM(NSInteger, WKInterfaceDeviceBatteryState) {
+    WKInterfaceDeviceBatteryStateUnknown,
+    WKInterfaceDeviceBatteryStateUnplugged,   // on battery, discharging
+    WKInterfaceDeviceBatteryStateCharging,    // plugged in, less than 100%
+    WKInterfaceDeviceBatteryStateFull,        // plugged in, at 100%
+} WK_AVAILABLE_WATCHOS_ONLY(4.0);
+
 @interface WKInterfaceDevice : NSObject
 
 + (WKInterfaceDevice *)currentDevice;
@@ -66,6 +73,9 @@
 
 @property (nonatomic, readonly) CGRect screenBounds;
 @property (nonatomic, readonly) CGFloat screenScale;
+@property (nonatomic,getter=isBatteryMonitoringEnabled) BOOL batteryMonitoringEnabled WK_AVAILABLE_WATCHOS_ONLY(4.0); // default is NO
+@property (nonatomic, readonly) float batteryLevel WK_AVAILABLE_WATCHOS_ONLY(4.0); // 0 .. 1.0. -1.0 if WKInterfaceDeviceBatteryStateUnknown
+@property (nonatomic, readonly) WKInterfaceDeviceBatteryState batteryState WK_AVAILABLE_WATCHOS_ONLY(4.0); // WKInterfaceDeviceBatteryStateUnknown if monitoring disabled
 @property (nonatomic, readonly, copy)  NSString *preferredContentSizeCategory;
 @property (nonatomic, readonly) WKInterfaceLayoutDirection layoutDirection WK_AVAILABLE_WATCHOS_ONLY(2.1);
 
@@ -85,7 +95,6 @@
 #endif
 
 - (void)playHaptic:(WKHapticType)type WK_AVAILABLE_WATCHOS_ONLY(2.0);
-
 @end
 
 NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/WatchKit.framework/Headers/WatchKit.apinotes /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/WatchKit.framework/Headers/WatchKit.apinotes
--- /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/WatchKit.framework/Headers/WatchKit.apinotes	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/WatchKit.framework/Headers/WatchKit.apinotes	2017-05-20 04:18:23.000000000 -0400
@@ -0,0 +1,30 @@
+---
+Name: WatchKit
+Classes:
+- Name: WKInterfaceController
+  Methods:
+  - Selector: 'pushControllerWithName:context:'
+    SwiftName: 'pushController(withName:context:)'
+    MethodKind: Instance
+  - Selector: 'presentControllerWithName:context:'
+    SwiftName: 'presentController(withName:context:)'
+    MethodKind: Instance
+  - Selector: 'presentControllerWithNames:contexts:'
+    SwiftName: 'presentController(withNames:contexts:)'
+    MethodKind: Instance
+Enumerators:
+- Name: WatchKitUnknownError
+  SwiftName: unknown
+- Name: WatchKitApplicationDelegateWatchKitRequestReplyNotCalledError
+  SwiftName: applicationDelegateWatchKitRequestReplyNotCalled
+- Name: WatchKitInvalidArgumentError
+  SwiftName: invalidArgument
+- Name: WatchKitMediaPlayerError
+  SwiftName: mediaPlayerFailed
+- Name: WatchKitDownloadError
+  SwiftName: downloadFailed
+- Name: WatchKitRecordingFailedError
+  SwiftName: recordingFailed
+Tags:
+- Name: WatchKitErrorCode
+  NSErrorDomain: WatchKitErrorDomain

```