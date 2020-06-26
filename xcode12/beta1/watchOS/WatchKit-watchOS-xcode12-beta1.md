# WatchKit.framework
https://github.com/xamarin/xamarin-macios/pull/8967

``` diff
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/WatchKit.framework/Headers/WKAlertAction.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/WatchKit.framework/Headers/WKAlertAction.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/WatchKit.framework/Headers/WKAlertAction.h	2020-03-09 19:12:58.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/WatchKit.framework/Headers/WKAlertAction.h	2020-06-18 10:56:49.000000000 -0400
@@ -16,7 +16,7 @@
     WKAlertActionStyleDestructive
 } WK_AVAILABLE_WATCHOS_ONLY(2.0);
 
-typedef void (^WKAlertActionHandler)(void) WK_AVAILABLE_WATCHOS_ONLY(2.0);
+typedef void (^WKAlertActionHandler)(void);
 
 WK_AVAILABLE_WATCHOS_ONLY(2.0)
 @interface WKAlertAction : NSObject
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/WatchKit.framework/Headers/WKBackgroundTask.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/WatchKit.framework/Headers/WKBackgroundTask.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/WatchKit.framework/Headers/WKBackgroundTask.h	2020-03-09 19:11:19.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/WatchKit.framework/Headers/WKBackgroundTask.h	2020-06-18 10:56:49.000000000 -0400
@@ -5,7 +5,6 @@
 //  Copyright (c) 2016 Apple. All rights reserved.
 //
 
-#import <ClockKit/ClockKit.h>
 #import <WatchKit/WatchKit.h>
 #import <WatchKit/WKExtension.h>
 
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/WatchKit.framework/Headers/WKDefines.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/WatchKit.framework/Headers/WKDefines.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/WatchKit.framework/Headers/WKDefines.h	2020-03-09 19:12:58.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/WatchKit.framework/Headers/WKDefines.h	2020-06-18 10:56:49.000000000 -0400
@@ -14,11 +14,11 @@
 #endif
 
 #define WK_CLASS_AVAILABLE_IOS(_iOSIntro)   NS_CLASS_AVAILABLE_IOS(_iOSIntro)
-#define WK_AVAILABLE_WATCHOS_ONLY(_watchOSIntro) __WATCHOS_AVAILABLE(_watchOSIntro) __IOS_UNAVAILABLE
+#define WK_AVAILABLE_WATCHOS_ONLY(_watchOSIntro) __WATCHOS_AVAILABLE(_watchOSIntro) __IOS_UNAVAILABLE __attribute__((visibility("default")))
 #define WK_AVAILABLE_IOS_ONLY(_iOSIntro) __IOS_AVAILABLE(_iOSIntro) __WATCHOS_UNAVAILABLE
-#define WK_AVAILABLE_WATCHOS_IOS(_watchOSIntro,_iOSIntro) __WATCHOS_AVAILABLE(_watchOSIntro) __IOS_AVAILABLE(_iOSIntro)
-#define WK_DEPRECATED_WATCHOS(_watchOSIntro,_watchOSDep,_msg) __WATCHOS_DEPRECATED(_watchOSIntro,_watchOSDep,_msg)
-#define WK_DEPRECATED_WITH_REPLACEMENT(_watchOSIntro,_watchOSDep,replacement) __API_DEPRECATED_WITH_REPLACEMENT(replacement,watchos(_watchOSIntro,_watchOSDep))
+#define WK_AVAILABLE_WATCHOS_IOS(_watchOSIntro,_iOSIntro) __WATCHOS_AVAILABLE(_watchOSIntro) __IOS_AVAILABLE(_iOSIntro) __attribute__((visibility("default")))
+#define WK_DEPRECATED_WATCHOS(_watchOSIntro,_watchOSDep,_msg) __WATCHOS_DEPRECATED(_watchOSIntro,_watchOSDep,_msg) __attribute__((visibility("default")))
+#define WK_DEPRECATED_WITH_REPLACEMENT(_watchOSIntro,_watchOSDep,replacement) __API_DEPRECATED_WITH_REPLACEMENT(replacement,watchos(_watchOSIntro,_watchOSDep)) __attribute__((visibility("default")))
 #if TARGET_WATCH_OS
 #define WK_DEPRECATED_WATCHOS_IOS(_watchOSIntro,_watchOSDep,_iOSIntro,_iOSDep,_msg) __WATCHOS_DEPRECATED(_watchOSIntro,_watchOSDep,_msg)
 #else
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/WatchKit.framework/Headers/WKExtendedRuntimeSession.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/WatchKit.framework/Headers/WKExtendedRuntimeSession.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/WatchKit.framework/Headers/WKExtendedRuntimeSession.h	2020-03-09 19:11:19.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/WatchKit.framework/Headers/WKExtendedRuntimeSession.h	2020-06-18 10:55:51.000000000 -0400
@@ -44,6 +44,7 @@
      */
     WKExtendedRuntimeSessionInvalidationReasonResignedFrontmost,
     
+
     /** The session did not end normally, and there is an error returned with more information. */
     WKExtendedRuntimeSessionInvalidationReasonError = -1,
 } WK_AVAILABLE_WATCHOS_ONLY(6.0);
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/WatchKit.framework/Headers/WKExtension.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/WatchKit.framework/Headers/WKExtension.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/WatchKit.framework/Headers/WKExtension.h	2020-03-09 19:12:58.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/WatchKit.framework/Headers/WKExtension.h	2020-06-18 10:56:49.000000000 -0400
@@ -18,6 +18,8 @@
 @class WKRefreshBackgroundTask;
 @class WKExtendedRuntimeSession;
 @class INIntent, INIntentResponse;
+@class UIColor;
+@class CKShareMetadata;
 
 WK_AVAILABLE_WATCHOS_ONLY(2.0)
 @interface WKExtension : NSObject
@@ -48,7 +50,7 @@
 @property (nonatomic, readonly, getter=isAutorotated) BOOL autorotated WK_AVAILABLE_WATCHOS_ONLY(4.2);  // is the UI currently autorotated?
 
 // when frontmostTimeoutExtended is YES, default time for "ON SCREEN WAKE SHOW LAST APP" setting of 2 minutes will be extended to 8 minutes for this app
-@property (nonatomic, getter=isFrontmostTimeoutExtended) BOOL frontmostTimeoutExtended WK_AVAILABLE_WATCHOS_ONLY(4.0);
+@property (nonatomic, getter=isFrontmostTimeoutExtended) BOOL frontmostTimeoutExtended WK_DEPRECATED_WATCHOS(4.0, 7.0, "No longer supported");
 
 // Only an application which is in an active workout or location session and is foreground is allowed to enable water lock
 - (void)enableWaterLock WK_DEPRECATED_WITH_REPLACEMENT(4.0, 6.1, "-[WKInterfaceDevice enableWaterLock]");
@@ -61,6 +63,8 @@
 // Returns YES if the application is currently registered for remote notifications, taking into account any systemwide settings; doesn't relate to connectivity.
 @property(nonatomic, readonly, getter=isRegisteredForRemoteNotifications) BOOL registeredForRemoteNotifications WK_AVAILABLE_WATCHOS_ONLY(6.0);
 
+// returns the global tint color as set in Interface.storyboard or via Asset Catalog
+@property (nonatomic, readonly) UIColor *globalTintColor;
 
 @end
 
@@ -104,6 +108,12 @@
  This method will be invoked even if the application was launched or resumed because of the remote background notification.!*/
 - (void)didReceiveRemoteNotification:(NSDictionary *)userInfo fetchCompletionHandler:(void (^)(WKBackgroundFetchResult result))completionHandler WK_AVAILABLE_WATCHOS_ONLY(6.0);
 
+// Called after the user indicates they want to accept a CloudKit sharing invitation in your application
+// and the window scene is already connected.
+// You should use the CKShareMetadata object's shareURL and containerIdentifier to schedule a CKAcceptSharesOperation, then start using
+// the resulting CKShare and its associated record(s), which will appear in the CKContainer's shared database in a zone matching that of the record's owner.
+- (void)userDidAcceptCloudKitShareWithMetadata:(CKShareMetadata *)cloudKitShareMetadata WK_AVAILABLE_WATCHOS_ONLY(7.0);
+
 // deprecated
 - (void)handleActionWithIdentifier:(nullable NSString *)identifier forRemoteNotification:(NSDictionary *)remoteNotification WK_DEPRECATED_WATCHOS(2.0, 3.0, "use UNUserNotificationCenterDelegate");
 - (void)handleActionWithIdentifier:(nullable NSString *)identifier forLocalNotification:(UILocalNotification *)localNotification WK_DEPRECATED_WATCHOS(2.0, 3.0, "use UNUserNotificationCenterDelegate");
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/WatchKit.framework/Headers/WKGestureRecognizer.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/WatchKit.framework/Headers/WKGestureRecognizer.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/WatchKit.framework/Headers/WKGestureRecognizer.h	2020-03-09 19:12:59.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/WatchKit.framework/Headers/WKGestureRecognizer.h	2020-06-18 10:56:49.000000000 -0400
@@ -10,7 +10,6 @@
 #import <CoreGraphics/CGGeometry.h>
 #import <WatchKit/WKDefines.h>
 
-WK_AVAILABLE_WATCHOS_ONLY(3.0)
 typedef NS_ENUM(NSInteger, WKGestureRecognizerState) {
     WKGestureRecognizerStatePossible,   // = UIGestureRecognizerStatePossible
     WKGestureRecognizerStateBegan,      // = UIGestureRecognizerStateBegan
@@ -19,15 +18,14 @@
     WKGestureRecognizerStateCancelled,  // = UIGestureRecognizerStateCancelled
     WKGestureRecognizerStateFailed,     // = UIGestureRecognizerStateFailed
     WKGestureRecognizerStateRecognized  // = UIGestureRecognizerStateRecognized
-};
+} WK_AVAILABLE_WATCHOS_ONLY(3.0);
 
-WK_AVAILABLE_WATCHOS_ONLY(3.0)
 typedef NS_OPTIONS(NSUInteger, WKSwipeGestureRecognizerDirection) {
     WKSwipeGestureRecognizerDirectionRight = 1 << 0,    // = UISwipeGestureRecognizerDirectionRight
     WKSwipeGestureRecognizerDirectionLeft  = 1 << 1,    // = UISwipeGestureRecognizerDirectionLeft
     WKSwipeGestureRecognizerDirectionUp    = 1 << 2,    // = UISwipeGestureRecognizerDirectionUp
     WKSwipeGestureRecognizerDirectionDown  = 1 << 3     // = UISwipeGestureRecognizerDirectionDown
-};
+} WK_AVAILABLE_WATCHOS_ONLY(3.0);
 
 
 NS_ASSUME_NONNULL_BEGIN
@@ -43,7 +41,6 @@
 
 @end
 
-
 WK_AVAILABLE_WATCHOS_ONLY(3.0)
 @interface WKTapGestureRecognizer : WKGestureRecognizer
 
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/WatchKit.framework/Headers/WKInterfaceAuthorizationAppleIDButton.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/WatchKit.framework/Headers/WKInterfaceAuthorizationAppleIDButton.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/WatchKit.framework/Headers/WKInterfaceAuthorizationAppleIDButton.h	2020-03-09 19:12:58.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/WatchKit.framework/Headers/WKInterfaceAuthorizationAppleIDButton.h	2020-06-18 10:56:49.000000000 -0400
@@ -11,13 +11,12 @@
 
 NS_ASSUME_NONNULL_BEGIN
 
-WK_AVAILABLE_WATCHOS_ONLY(6.0)
-
 typedef NS_ENUM(NSInteger, WKInterfaceAuthorizationAppleIDButtonStyle) {
     WKInterfaceAuthorizationAppleIDButtonStyleDefault,
     WKInterfaceAuthorizationAppleIDButtonStyleWhite,
-} NS_SWIFT_NAME(WKInterfaceAuthorizationAppleIDButton.Style);
+} NS_SWIFT_NAME(WKInterfaceAuthorizationAppleIDButton.Style) WK_AVAILABLE_WATCHOS_ONLY(6.0);
 
+WK_AVAILABLE_WATCHOS_ONLY(6.0)
 @interface WKInterfaceAuthorizationAppleIDButton : WKInterfaceObject
 - (instancetype)initWithTarget:(nullable id)target action:(SEL)action WK_DEPRECATED_WATCHOS(6.0, 6.1, "Use initWithStyle:target:action:");
 - (instancetype)initWithStyle:(WKInterfaceAuthorizationAppleIDButtonStyle)style target:(nullable id)target action:(SEL)action WK_AVAILABLE_WATCHOS_ONLY(6.1);
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/WatchKit.framework/Headers/WKInterfaceController.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/WatchKit.framework/Headers/WKInterfaceController.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/WatchKit.framework/Headers/WKInterfaceController.h	2020-03-09 19:11:20.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/WatchKit.framework/Headers/WKInterfaceController.h	2020-06-18 10:55:52.000000000 -0400
@@ -45,7 +45,7 @@
     WKMenuItemIconShuffle,      // swapped arrows
     WKMenuItemIconSpeaker,      // speaker icon
     WKMenuItemIconTrash,        // trash icon
-} NS_ENUM_AVAILABLE_IOS(8_2);
+} NS_ENUM_AVAILABLE_IOS(8_2) WK_DEPRECATED_WATCHOS(2.0, 7.0, "");
 
 typedef NS_ENUM(NSInteger, WKTextInputMode)  {
     WKTextInputModePlain,		// text (no emoji) from dictation + suggestions
@@ -133,8 +133,6 @@
 - (void)presentTextInputControllerWithSuggestionsForLanguage:(NSArray * __nullable (^ __nullable)(NSString *inputLanguage))suggestionsHandler allowedInputMode:(WKTextInputMode)inputMode completion:(void(^)(NSArray * __nullable results))completion; // will never go straight to dictation because allows for switching input language
 - (void)dismissTextInputController;
 
-WKI_EXTERN NSString *const UIUserNotificationActionResponseTypedTextKey WK_DEPRECATED_WATCHOS(2.0, 3.0, "use UNUserNotificationCenterDelegate's userNotificationCenter:didReceiveNotificationResponse:withCompletionHandler:");
-
 WKI_EXTERN NSString *const WKMediaPlayerControllerOptionsAutoplayKey WK_AVAILABLE_WATCHOS_ONLY(2.0);      // NSNumber containing BOOL
 WKI_EXTERN NSString *const WKMediaPlayerControllerOptionsStartTimeKey WK_AVAILABLE_WATCHOS_ONLY(2.0);     // NSNumber containing NSTimeInterval
 WKI_EXTERN NSString *const WKMediaPlayerControllerOptionsVideoGravityKey WK_AVAILABLE_WATCHOS_ONLY(2.0);  // NSNumber containing WKVideoGravity
@@ -163,11 +161,6 @@
 - (void)presentAddPassesControllerWithPasses:(NSArray <PKPass *> *)passes completion:(void(^)(void))completion WK_AVAILABLE_WATCHOS_ONLY(2.0);
 - (void)dismissAddPassesController WK_AVAILABLE_WATCHOS_ONLY(2.0);
 
-- (void)addMenuItemWithImage:(UIImage *)image title:(NSString *)title action:(SEL)action;           // all parameters must be non-nil
-- (void)addMenuItemWithImageNamed:(NSString *)imageName title:(NSString *)title action:(SEL)action;
-- (void)addMenuItemWithItemIcon:(WKMenuItemIcon)itemIcon title:(NSString *)title action:(SEL)action;
-- (void)clearAllMenuItems;
-
 - (void)updateUserActivity:(NSUserActivity *)userActivity WK_AVAILABLE_WATCHOS_ONLY(5.0);
 - (void)invalidateUserActivity;
 
@@ -179,6 +172,11 @@
 + (void)reloadRootControllersWithNames:(NSArray<NSString*> *)names contexts:(nullable NSArray *)contexts WK_DEPRECATED_WATCHOS(2.0, 4.0, "use reloadRootPageControllersWithNames:contexts:orientation:pageIndex:");
 - (void)handleUserActivity:(nullable NSDictionary *)userInfo WK_DEPRECATED_WATCHOS(2.0, 4.0, "use WKExtensionDelegate's handleUserActivity:"); // called on root controller(s) with user info
 
+- (void)addMenuItemWithImage:(UIImage *)image title:(NSString *)title action:(SEL)action WK_DEPRECATED_WATCHOS(2.0, 7.0, "");
+- (void)addMenuItemWithImageNamed:(NSString *)imageName title:(NSString *)title action:(SEL)action WK_DEPRECATED_WATCHOS(2.0, 7.0, "");
+- (void)addMenuItemWithItemIcon:(WKMenuItemIcon)itemIcon title:(NSString *)title action:(SEL)action WK_DEPRECATED_WATCHOS(2.0, 7.0, "");
+- (void)clearAllMenuItems WK_DEPRECATED_WATCHOS(2.0, 7.0, "");
+
 @end
 
 WK_CLASS_AVAILABLE_IOS(8_2)
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/WatchKit.framework/Headers/WKInterfaceDevice.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/WatchKit.framework/Headers/WKInterfaceDevice.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/WatchKit.framework/Headers/WKInterfaceDevice.h	2020-03-09 19:12:58.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/WatchKit.framework/Headers/WKInterfaceDevice.h	2020-06-18 10:56:49.000000000 -0400
@@ -22,7 +22,11 @@
     WKHapticTypeRetry,
     WKHapticTypeStart,
     WKHapticTypeStop,
-    WKHapticTypeClick
+    WKHapticTypeClick,
+    // The following types can only be used while the app has an active navigation session running:
+    WKHapticTypeNavigationLeftTurn WK_AVAILABLE_WATCHOS_ONLY(7.0),
+    WKHapticTypeNavigationRightTurn WK_AVAILABLE_WATCHOS_ONLY(7.0),
+    WKHapticTypeNavigationGenericManeuver WK_AVAILABLE_WATCHOS_ONLY(7.0),
 } WK_AVAILABLE_WATCHOS_ONLY(2.0);
 
 typedef NS_ENUM(NSInteger, WKInterfaceLayoutDirection) {
@@ -60,6 +64,7 @@
     WKInterfaceDeviceBatteryStateFull,        // charged, at 100%
 } WK_AVAILABLE_WATCHOS_ONLY(4.0);
 
+WK_AVAILABLE_WATCHOS_ONLY(2.0)
 @interface WKInterfaceDevice : NSObject
 
 + (WKInterfaceDevice *)currentDevice;
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/WatchKit.framework/Headers/WKInterfaceHMCamera.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/WatchKit.framework/Headers/WKInterfaceHMCamera.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/WatchKit.framework/Headers/WKInterfaceHMCamera.h	2020-03-09 19:12:58.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/WatchKit.framework/Headers/WKInterfaceHMCamera.h	2020-06-18 10:56:49.000000000 -0400
@@ -15,7 +15,7 @@
 WK_AVAILABLE_WATCHOS_ONLY(3.0)
 @interface WKInterfaceHMCamera : WKInterfaceObject
 
-- (instancetype)init WK_AVAILABLE_WATCHOS_ONLY(6.0);
+- (instancetype)init WK_DEPRECATED_WATCHOS(6.0, 7.0, "Use HomeKit.CameraView instead.");
 
 // Pass nil to clear out the camera source.
 - (void)setCameraSource:(nullable HMCameraSource *)cameraSource;
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/WatchKit.framework/Headers/WKInterfaceMap.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/WatchKit.framework/Headers/WKInterfaceMap.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/WatchKit.framework/Headers/WKInterfaceMap.h	2020-03-09 19:12:58.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/WatchKit.framework/Headers/WKInterfaceMap.h	2020-06-18 10:56:49.000000000 -0400
@@ -27,7 +27,7 @@
 WK_CLASS_AVAILABLE_IOS(8_2)
 @interface WKInterfaceMap : WKInterfaceObject
 
-- (instancetype)init WK_AVAILABLE_WATCHOS_ONLY(6.0);
+- (instancetype)init WK_DEPRECATED_WATCHOS(6.0, 7.0, "Use MapKit.MapView instead.");
 
 - (void)setShowsUserLocation:(BOOL)showsUserLocation WK_AVAILABLE_WATCHOS_ONLY(6.1);
 - (void)setShowsUserHeading:(BOOL)showsUserHeading WK_AVAILABLE_WATCHOS_ONLY(6.1);
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/WatchKit.framework/Headers/WKInterfaceMovie.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/WatchKit.framework/Headers/WKInterfaceMovie.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/WatchKit.framework/Headers/WKInterfaceMovie.h	2020-03-09 19:12:59.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/WatchKit.framework/Headers/WKInterfaceMovie.h	2020-06-18 10:56:49.000000000 -0400
@@ -17,7 +17,7 @@
 WK_AVAILABLE_WATCHOS_ONLY(2.0)
 @interface WKInterfaceMovie : WKInterfaceObject
 
-- (instancetype)init WK_AVAILABLE_WATCHOS_ONLY(6.0);
+- (instancetype)init WK_DEPRECATED_WATCHOS(6.0, 7.0, "Use AVKit.VideoPlayer instead.");
 
 - (void)setMovieURL:(NSURL *)URL;
 - (void)setVideoGravity:(WKVideoGravity)videoGravity;	// default is WKVideoGravityResizeAspect
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/WatchKit.framework/Headers/WKInterfaceSCNScene.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/WatchKit.framework/Headers/WKInterfaceSCNScene.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/WatchKit.framework/Headers/WKInterfaceSCNScene.h	2020-03-09 19:12:57.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/WatchKit.framework/Headers/WKInterfaceSCNScene.h	2020-06-18 10:56:48.000000000 -0400
@@ -15,7 +15,7 @@
 WK_AVAILABLE_WATCHOS_ONLY(3.0)
 @interface WKInterfaceSCNScene : WKInterfaceObject <SCNSceneRenderer>
 
-- (instancetype)init WK_AVAILABLE_WATCHOS_ONLY(6.0);
+- (instancetype)init WK_DEPRECATED_WATCHOS(6.0, 7.0, "Use SceneKit.SceneView instead.");
 
 /*!
  @property scene
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/WatchKit.framework/Headers/WKInterfaceSKScene.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/WatchKit.framework/Headers/WKInterfaceSKScene.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/WatchKit.framework/Headers/WKInterfaceSKScene.h	2020-03-09 19:12:58.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/WatchKit.framework/Headers/WKInterfaceSKScene.h	2020-06-18 10:56:49.000000000 -0400
@@ -16,7 +16,7 @@
 WK_AVAILABLE_WATCHOS_ONLY(3.0)
 @interface WKInterfaceSKScene : WKInterfaceObject
 
-- (instancetype)init WK_AVAILABLE_WATCHOS_ONLY(6.0);
+- (instancetype)init WK_DEPRECATED_WATCHOS(6.0, 7.0, "Use SpriteKit.SpriteView instead.");
 
 /**
  Pause the entire interface

```