#WatchKit.framework

``` diff
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/WatchKit.framework/Headers/WKAudioFileAsset.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/WatchKit.framework/Headers/WKAudioFileAsset.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/WatchKit.framework/Headers/WKAudioFileAsset.h	2018-10-19 17:07:16.000000000 -0400
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/WatchKit.framework/Headers/WKAudioFileAsset.h	2019-05-31 04:00:13.000000000 -0400
@@ -20,7 +20,7 @@
 
 NS_ASSUME_NONNULL_BEGIN
 
-WK_AVAILABLE_WATCHOS_ONLY(2.0)
+WK_DEPRECATED_WATCHOS(2_0, 6_0, "Use AVFoundation's AVPlayer and AVQueuePlayer instead")
 @interface WKAudioFileAsset : NSObject
 
 - (instancetype)init NS_UNAVAILABLE;
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/WatchKit.framework/Headers/WKAudioFilePlayer.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/WatchKit.framework/Headers/WKAudioFilePlayer.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/WatchKit.framework/Headers/WKAudioFilePlayer.h	2018-10-19 17:07:16.000000000 -0400
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/WatchKit.framework/Headers/WKAudioFilePlayer.h	2019-05-31 04:00:14.000000000 -0400
@@ -25,10 +25,10 @@
 typedef NS_ENUM(NSInteger, WKAudioFilePlayerStatus) {
     WKAudioFilePlayerStatusUnknown,
     WKAudioFilePlayerStatusReadyToPlay,
-    WKAudioFilePlayerStatusFailed
-} WK_AVAILABLE_WATCHOS_ONLY(2.0);
+    WKAudioFilePlayerStatusFailed // Reset state and recreate all your WKAudioFile objects if this error is returned.
+} WK_DEPRECATED_WATCHOS(2_0, 6_0, "Use AVFoundation's AVPlayer and AVQueuePlayer instead");
 
-WK_AVAILABLE_WATCHOS_ONLY(2.0)
+WK_DEPRECATED_WATCHOS(2_0, 6_0, "Use AVFoundation's AVPlayer and AVQueuePlayer instead")
 @interface WKAudioFilePlayer : NSObject
 
 - (instancetype)init NS_UNAVAILABLE;
@@ -43,6 +43,7 @@
 @property(nonatomic, readonly, nullable) WKAudioFilePlayerItem *currentItem;
 
 @property (nonatomic, readonly) WKAudioFilePlayerStatus status;
+/* Always check for the error returned by methods in this class and its subclasses. */
 @property (nonatomic, readonly, nullable) NSError *error;
 
 /* indicates the current rate of playback; 0.0 means "stopped", 1.0 means "play at the natural rate of the current item" */
@@ -63,7 +64,7 @@
  This class provides the functionality of AVQueuePlayer for Watch OS apps. Only file-based assets are allowed.
  */
 
-WK_AVAILABLE_WATCHOS_ONLY(2.0)
+WK_DEPRECATED_WATCHOS(2_0, 6_0, "Use AVFoundation's AVPlayer and AVQueuePlayer instead")
 @interface WKAudioFileQueuePlayer : WKAudioFilePlayer
 + (instancetype)queuePlayerWithItems:(NSArray<WKAudioFilePlayerItem *> *)items;
 
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/WatchKit.framework/Headers/WKAudioFilePlayerItem.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/WatchKit.framework/Headers/WKAudioFilePlayerItem.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/WatchKit.framework/Headers/WKAudioFilePlayerItem.h	2018-10-19 17:07:16.000000000 -0400
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/WatchKit.framework/Headers/WKAudioFilePlayerItem.h	2019-05-31 04:00:13.000000000 -0400
@@ -22,17 +22,17 @@
 
 NS_ASSUME_NONNULL_BEGIN
 
-WKI_EXTERN NSString *const WKAudioFilePlayerItemTimeJumpedNotification WK_AVAILABLE_WATCHOS_ONLY(2.0);
-WKI_EXTERN NSString *const WKAudioFilePlayerItemDidPlayToEndTimeNotification WK_AVAILABLE_WATCHOS_ONLY(2.0);
-WKI_EXTERN NSString *const WKAudioFilePlayerItemFailedToPlayToEndTimeNotification WK_AVAILABLE_WATCHOS_ONLY(2.0);
+WKI_EXTERN NSString *const WKAudioFilePlayerItemTimeJumpedNotification WK_DEPRECATED_WATCHOS(2_0, 6_0, "Use AVFoundation's AVPlayer and AVQueuePlayer instead");
+WKI_EXTERN NSString *const WKAudioFilePlayerItemDidPlayToEndTimeNotification WK_DEPRECATED_WATCHOS(2_0, 6_0, "Use AVFoundation's AVPlayer and AVQueuePlayer instead");
+WKI_EXTERN NSString *const WKAudioFilePlayerItemFailedToPlayToEndTimeNotification WK_DEPRECATED_WATCHOS(2_0, 6_0, "Use AVFoundation's AVPlayer and AVQueuePlayer instead");
 
 typedef NS_ENUM(NSInteger, WKAudioFilePlayerItemStatus) {
     WKAudioFilePlayerItemStatusUnknown,
     WKAudioFilePlayerItemStatusReadyToPlay,
-    WKAudioFilePlayerItemStatusFailed
-} WK_AVAILABLE_WATCHOS_ONLY(2.0);
+    WKAudioFilePlayerItemStatusFailed // Reset state and recreate all your WKAudioFile objects if this error is returned.
+} WK_DEPRECATED_WATCHOS(2_0, 6_0, "Use AVFoundation's AVPlayer and AVQueuePlayer instead");
 
-WK_AVAILABLE_WATCHOS_ONLY(2.0)
+WK_DEPRECATED_WATCHOS(2_0, 6_0, "Use AVFoundation's AVPlayer and AVQueuePlayer instead")
 @interface WKAudioFilePlayerItem : NSObject
 
 - (instancetype)init NS_UNAVAILABLE;
@@ -41,10 +41,11 @@
 
 @property (nonatomic, readonly) WKAudioFileAsset *asset;
 @property (nonatomic, readonly) WKAudioFilePlayerItemStatus status;
+/* Always check for the error returned by methods in this class. */
 @property (nonatomic, readonly, nullable) NSError *error;
 @property (nonatomic, readonly) NSTimeInterval currentTime;
 
-- (void)setCurrentTime:(NSTimeInterval)currentTime WK_AVAILABLE_WATCHOS_ONLY(3.2);
+- (void)setCurrentTime:(NSTimeInterval)currentTime WK_DEPRECATED_WATCHOS(3_2, 6_0, "Use AVFoundation's AVPlayer and AVQueuePlayer instead");
 
 @end
 
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/WatchKit.framework/Headers/WKExtendedRuntimeSession.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/WatchKit.framework/Headers/WKExtendedRuntimeSession.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/WatchKit.framework/Headers/WKExtendedRuntimeSession.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/WatchKit.framework/Headers/WKExtendedRuntimeSession.h	2019-05-31 04:00:13.000000000 -0400
@@ -0,0 +1,151 @@
+//
+//  WKExtendedRuntimeSession.h
+//  WatchKit
+//
+//  Copyright © 2018 Apple Inc. All rights reserved.
+//
+
+#import <WatchKit/WatchKit.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+/** Defines the potential states the session can be in */
+typedef NS_ENUM(NSInteger, WKExtendedRuntimeSessionState) {
+    /** Start has never been called on the session. */
+    WKExtendedRuntimeSessionStateNotStarted,
+    
+    /** The session has been successfully scheduled to start at a future date, as specified by date passed to startAtDate. */
+    WKExtendedRuntimeSessionStateScheduled,
+    
+    /** The session is actively running. */
+    WKExtendedRuntimeSessionStateRunning,
+    
+    /** The session is not running. Either the session ended, or hit an error. See WKExtendedRuntimeSessionInvalidationReason for a list of reasons why the session could be invalid. */
+    WKExtendedRuntimeSessionStateInvalid,
+} WK_AVAILABLE_WATCHOS_ONLY(6.0);
+
+
+/** Defines the reasons for which a session may become invalid. */
+typedef NS_ENUM(NSInteger, WKExtendedRuntimeSessionInvalidationReason) {
+    /** The session ended normally, likely through a direct call to invalidate. */
+    WKExtendedRuntimeSessionInvalidationReasonNone,
+    
+    /** A session for this application has already been started, and is currently running, another session can not be started. */
+    WKExtendedRuntimeSessionInvalidationReasonSessionInProgress,
+    
+    /** The session hit its time limit, as noted by its expiration date. */
+    WKExtendedRuntimeSessionInvalidationReasonExpired,
+    
+    /**
+     The application has lost frontmost status, so the session ended.
+     Examples of actions by the user which cause the session to lose frontmost status include:
+     User pressing digital crown, tapping on a notification to go to another application,
+     switching applications through the dock, or any other apps entering the foreground.
+     */
+    WKExtendedRuntimeSessionInvalidationReasonResignedFrontmost,
+    
+    /** The session did not end normally, and there is an error returned with more information. */
+    WKExtendedRuntimeSessionInvalidationReasonError = -1,
+} WK_AVAILABLE_WATCHOS_ONLY(6.0);
+
+WKI_EXTERN NSString * const WKExtendedRuntimeSessionErrorDomain WK_AVAILABLE_WATCHOS_ONLY(6.0);
+typedef NS_ENUM(NSInteger, WKExtendedRuntimeSessionErrorCode)  {
+    WKExtendedRuntimeSessionErrorUnknown = 1,
+    WKExtendedRuntimeSessionErrorScheduledTooFarInAdvance = 2,  // sessions can't be scheduled more than 36 hours in advance
+    WKExtendedRuntimeSessionErrorMustBeActiveToStartOrSchedule = 3,  // the app must be active to start or schedule a session
+    WKExtendedRuntimeSessionErrorNotYetStarted = 4, // invalidate has been called on a session which never started
+    WKExtendedRuntimeSessionErrorExceededResourceLimits = 5, // the session has exceeded granted resource limits
+    WKExtendedRuntimeSessionErrorBARDisabled = 6, // the BAR switch for the application is disabled
+    WKExtendedRuntimeSessionErrorNotApprovedToStartSession = 7, // the app is missing a valid plist key or entitlement in order to start a session
+    WKExtendedRuntimeSessionErrorNotApprovedToSchedule = 8, // the app does not have appropriate permissions to call startAtDate
+} WK_AVAILABLE_WATCHOS_ONLY(6.0);
+
+@protocol WKExtendedRuntimeSessionDelegate;
+
+WK_AVAILABLE_WATCHOS_ONLY(6.0)
+@interface WKExtendedRuntimeSession : NSObject
+
+/**
+ * @method session
+ * @discussion
+ * This method will create a session, with the capabilities granted for the appropriate session type specified in the "Background Modes" capability in Xcode.
+ */
++ (WKExtendedRuntimeSession *)session;
+
+/**
+ * Setting a delegate on the session provides you with updates on when the session begins,
+ * ends, or, encounters an error. Be sure to set a delegate before calling start, to receive the sessionDidStart callback.
+ */
+@property (nonatomic, weak) id<WKExtendedRuntimeSessionDelegate> delegate;
+
+/**
+ * The current state of the session.
+ */
+@property (nonatomic, readonly) WKExtendedRuntimeSessionState state;
+
+/**
+ * The date at which the session will no longer receive runtime.
+ * Use this date to figure out how much time there is left to run before the end of the session.
+ * If the session has not yet started, this value will be nil. If the session successfully starts,
+ * this date will then be valid, even after the session gets invalidated.
+ */
+@property (nonatomic, readonly, nullable) NSDate *expirationDate;
+
+/**
+ * @method start
+ * @discussion
+ * Starts the session.
+ */
+- (void)start;
+
+/**
+ * @method startAtDate:
+ * @param  date A date in the future when the session should start running.
+ * @discussion
+ * Use this method to schedule the session to run at future date. Calling this API must be done while the application is in the foreground, but the session will start at the appropriate date regardless of application state. This method can only be used for the alarm background mode.
+ */
+- (void)startAtDate:(NSDate *)date;
+
+/**
+ *  @method invalidate
+ *  @discussion
+ *  This method will end a session early before its expiration date.
+ *  If this method is called on a session scheduled through startAtDate, the session will no longer be scheduled to run.
+ *  Once invalidate is called on a session, it can no longer run.
+ */
+- (void)invalidate;
+
+@end
+
+WK_AVAILABLE_WATCHOS_ONLY(6.0)
+@protocol WKExtendedRuntimeSessionDelegate <NSObject>
+
+/**
+ *  @method extendedRuntimeSession:didInvalidateWithReason:error:
+ *  @param  extendedRuntimeSession The session which has been invalidated
+ *  @param  reason The termination reason explaining why the session has been invalidated.
+ *  @param  error If reason is WKExtendedRuntimeSessionInvalidationReasonError, this object will represent that error.
+ *  @discussion
+ *  This is called if a session fails to start, or when it ends once it has started. See WKExtendedRuntimeSeesionInvalidationReason for the
+ *  reasons this may be called.
+ */
+- (void)extendedRuntimeSession:(WKExtendedRuntimeSession *)extendedRuntimeSession didInvalidateWithReason:(WKExtendedRuntimeSessionInvalidationReason)reason error:(NSError * _Nullable)error;
+
+/**
+ *  @method extendedRuntimeSessionDidStart:
+ *  @param  extendedRuntimeSession The session which started
+ *  @discussion Called when the session has started successfully.
+ */
+- (void)extendedRuntimeSessionDidStart:(WKExtendedRuntimeSession *)extendedRuntimeSession;
+
+/**
+ *  @method extendedRuntimeSessionWillExpire:
+ *  @param  extendedRuntimeSession The session which is about to expire.
+ *  @discussion Delegate method provided to application to signify the session will expire soon.
+ *  All tasks must be completed before the expiration date.
+ */
+- (void)extendedRuntimeSessionWillExpire:(WKExtendedRuntimeSession *)extendedRuntimeSession;
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/WatchKit.framework/Headers/WKExtension.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/WatchKit.framework/Headers/WKExtension.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/WatchKit.framework/Headers/WKExtension.h	2018-10-19 17:07:16.000000000 -0400
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/WatchKit.framework/Headers/WKExtension.h	2019-05-31 04:00:13.000000000 -0400
@@ -16,6 +16,7 @@
 @class UNNotification;
 @class UILocalNotification;
 @class WKRefreshBackgroundTask;
+@class WKExtendedRuntimeSession;
 @class INIntent, INIntentResponse;
 
 WK_AVAILABLE_WATCHOS_ONLY(2.0)
@@ -25,7 +26,7 @@
 
 - (void)openSystemURL:(NSURL *)url;
 
-@property (nonatomic, weak, nullable) id<WKExtensionDelegate> delegate;
+@property (nonatomic, weak, readonly, nullable) id<WKExtensionDelegate> delegate;
 @property (nonatomic, readonly, nullable) WKInterfaceController *rootInterfaceController;
 @property (nonatomic, readonly, nullable) WKInterfaceController *visibleInterfaceController WK_AVAILABLE_WATCHOS_ONLY(4.0); // in the cases when queried after an app launch we will return the instance of the last visible interface controller
 
@@ -34,6 +35,13 @@
     WKApplicationStateInactive,
     WKApplicationStateBackground,
 } WK_AVAILABLE_WATCHOS_ONLY(3.0);
+
+typedef NS_ENUM(NSUInteger, WKBackgroundFetchResult) {
+    WKBackgroundFetchResultNewData,
+    WKBackgroundFetchResultNoData,
+    WKBackgroundFetchResultFailed
+} WK_AVAILABLE_WATCHOS_ONLY(6.0);
+
 @property (nonatomic, readonly) WKApplicationState applicationState WK_AVAILABLE_WATCHOS_ONLY(3.0);
 @property (nonatomic, readonly) BOOL isApplicationRunningInDock WK_AVAILABLE_WATCHOS_ONLY(4.0);
 @property (nonatomic, getter=isAutorotating) BOOL autorotating WK_AVAILABLE_WATCHOS_ONLY(4.0);	  // enables autorotation, default is NO
@@ -45,6 +53,15 @@
 // Only an application which is in an active workout or location session and is foreground is allowed to enable water lock
 - (void)enableWaterLock WK_AVAILABLE_WATCHOS_ONLY(4.0);
 
+// Calling this will result in either didRegisterForRemoteNotificationsWithDeviceToken: or didFailToRegisterForRemoteNotificationsWithError: to be called on the extension delegate. Note: these callbacks will be made only if the application has successfully registered for user notifications with UNUserNotificationCenter, or if it is enabled for Background App Refresh.
+- (void)registerForRemoteNotifications WK_AVAILABLE_WATCHOS_ONLY(6.0);
+
+- (void)unregisterForRemoteNotifications WK_AVAILABLE_WATCHOS_ONLY(6.0);
+
+// Returns YES if the application is currently registered for remote notifications, taking into account any systemwide settings; doesn't relate to connectivity.
+@property(nonatomic, readonly, getter=isRegisteredForRemoteNotifications) BOOL registeredForRemoteNotifications WK_AVAILABLE_WATCHOS_ONLY(6.0);
+
+
 @end
 
 WK_AVAILABLE_WATCHOS_ONLY(2.0)
@@ -64,6 +81,9 @@
 // app crashed while in a workout
 - (void)handleActiveWorkoutRecovery WK_AVAILABLE_WATCHOS_ONLY(5.0);
 
+// app had a WKExtendedRuntimeSession already running or scheduled at the time it was launched. To recover the session, set a delegate on it before this method returns. If no delegate is set, the session will be ended.
+- (void)handleExtendedRuntimeSession:(WKExtendedRuntimeSession *)extendedRuntimeSession WK_AVAILABLE_WATCHOS_ONLY(6.0);
+
 // app brought frontmost due to auto-launching audio apps
 - (void)handleRemoteNowPlayingActivity WK_AVAILABLE_WATCHOS_ONLY(5.0);
 
@@ -75,6 +95,15 @@
 
 - (void)deviceOrientationDidChange WK_AVAILABLE_WATCHOS_ONLY(4.0); // called when WKInterfaceDeviceWristLocation, WKInterfaceDeviceCrownOrientation, or autorotated value changes
 
+- (void)didRegisterForRemoteNotificationsWithDeviceToken:(NSData *)deviceToken WK_AVAILABLE_WATCHOS_ONLY(6.0);
+
+- (void)didFailToRegisterForRemoteNotificationsWithError:(NSError *)error WK_AVAILABLE_WATCHOS_ONLY(6.0);
+
+/*! This delegate method offers an opportunity for applications with the "remote-notification" background mode to fetch appropriate new data in response to an incoming remote notification. You should call the fetchCompletionHandler as soon as you're finished performing that operation, so the system can accurately estimate its power and data cost.
+
+ This method will be invoked even if the application was launched or resumed because of the remote background notification.!*/
+- (void)didReceiveRemoteNotification:(NSDictionary *)userInfo fetchCompletionHandler:(void (^)(WKBackgroundFetchResult result))completionHandler WK_AVAILABLE_WATCHOS_ONLY(6.0);
+
 // deprecated
 - (void)handleActionWithIdentifier:(nullable NSString *)identifier forRemoteNotification:(NSDictionary *)remoteNotification WK_DEPRECATED_WATCHOS(2.0, 3.0, "use UNUserNotificationCenterDelegate");
 - (void)handleActionWithIdentifier:(nullable NSString *)identifier forLocalNotification:(UILocalNotification *)localNotification WK_DEPRECATED_WATCHOS(2.0, 3.0, "use UNUserNotificationCenterDelegate");
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/WatchKit.framework/Headers/WKInterfaceActivityRing.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/WatchKit.framework/Headers/WKInterfaceActivityRing.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/WatchKit.framework/Headers/WKInterfaceActivityRing.h	2018-10-19 17:07:16.000000000 -0400
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/WatchKit.framework/Headers/WKInterfaceActivityRing.h	2019-05-31 04:00:12.000000000 -0400
@@ -16,6 +16,7 @@
 WK_AVAILABLE_WATCHOS_ONLY(2.2)
 @interface WKInterfaceActivityRing : WKInterfaceObject
 
+- (instancetype)init WK_AVAILABLE_WATCHOS_ONLY(6.0);
 - (void)setActivitySummary:(nullable  HKActivitySummary *)activitySummary animated:(BOOL)animated;
 
 @end
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/WatchKit.framework/Headers/WKInterfaceAuthorizationAppleIDButton.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/WatchKit.framework/Headers/WKInterfaceAuthorizationAppleIDButton.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/WatchKit.framework/Headers/WKInterfaceAuthorizationAppleIDButton.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/WatchKit.framework/Headers/WKInterfaceAuthorizationAppleIDButton.h	2019-05-31 04:00:13.000000000 -0400
@@ -0,0 +1,19 @@
+//
+//  WKInterfaceAuthorizationAppleIDButton.h
+//  WatchKit
+//
+//  Copyright © 2019 Apple Inc. All rights reserved.
+//
+
+#import <Foundation/Foundation.h>
+#import <WatchKit/WKDefines.h>
+#import <WatchKit/WKInterfaceObject.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+WK_AVAILABLE_WATCHOS_ONLY(6.0)
+@interface WKInterfaceAuthorizationAppleIDButton : WKInterfaceObject
+- (instancetype)initWithTarget:(nullable id)target action:(SEL)action;
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/WatchKit.framework/Headers/WKInterfaceController.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/WatchKit.framework/Headers/WKInterfaceController.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/WatchKit.framework/Headers/WKInterfaceController.h	2018-10-19 17:07:16.000000000 -0400
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/WatchKit.framework/Headers/WKInterfaceController.h	2019-05-31 04:00:14.000000000 -0400
@@ -50,7 +50,7 @@
 typedef NS_ENUM(NSInteger, WKTextInputMode)  {
     WKTextInputModePlain,		// text (no emoji) from dictation + suggestions
     WKTextInputModeAllowEmoji, 		// text plus non-animated emoji from dictation + suggestions
-    WKTextInputModeAllowAnimatedEmoji,	// all text, animated emoji (GIF data)
+    WKTextInputModeAllowAnimatedEmoji API_DEPRECATED("Animated Emojis are no longer supported. Use WKTextInputModeAllowEmoji instead", watchos(2.0, 6.0))
 };
 
 typedef NS_ENUM(NSInteger, WKAlertControllerStyle) {
@@ -133,7 +133,7 @@
 - (void)presentTextInputControllerWithSuggestionsForLanguage:(NSArray * __nullable (^ __nullable)(NSString *inputLanguage))suggestionsHandler allowedInputMode:(WKTextInputMode)inputMode completion:(void(^)(NSArray * __nullable results))completion; // will never go straight to dictation because allows for switching input language
 - (void)dismissTextInputController;
 
-WKI_EXTERN NSString *const UIUserNotificationActionResponseTypedTextKey;
+WKI_EXTERN NSString *const UIUserNotificationActionResponseTypedTextKey WK_DEPRECATED_WATCHOS(2.0, 3.0, "use UNUserNotificationCenterDelegate's userNotificationCenter:didReceiveNotificationResponse:withCompletionHandler:");
 
 WKI_EXTERN NSString *const WKMediaPlayerControllerOptionsAutoplayKey WK_AVAILABLE_WATCHOS_ONLY(2.0);      // NSNumber containing BOOL
 WKI_EXTERN NSString *const WKMediaPlayerControllerOptionsStartTimeKey WK_AVAILABLE_WATCHOS_ONLY(2.0);     // NSNumber containing NSTimeInterval
@@ -176,8 +176,6 @@
 
 // deprecated
 - (void)updateUserActivity:(NSString *)type userInfo:(nullable NSDictionary *)userInfo webpageURL:(nullable NSURL *)webpageURL WK_DEPRECATED_WATCHOS(2.0, 5.0, "use updateUserActivity:");
-- (void)handleActionWithIdentifier:(nullable NSString *)identifier forRemoteNotification:(NSDictionary *)remoteNotification WK_DEPRECATED_WATCHOS_IOS(2.0, 3.0, 8.2, 10.0, "use UNUserNotificationCenterDelegate");
-- (void)handleActionWithIdentifier:(nullable NSString *)identifier forLocalNotification:(UILocalNotification *)localNotification WK_DEPRECATED_WATCHOS_IOS(2.0, 3.0, 8.2, 10.0, "use UNUserNotificationCenterDelegate");
 + (void)reloadRootControllersWithNames:(NSArray<NSString*> *)names contexts:(nullable NSArray *)contexts WK_DEPRECATED_WATCHOS(2.0, 4.0, "use reloadRootPageControllersWithNames:contexts:orientation:pageIndex:");
 - (void)handleUserActivity:(nullable NSDictionary *)userInfo WK_DEPRECATED_WATCHOS(2.0, 4.0, "use WKExtensionDelegate's handleUserActivity:"); // called on root controller(s) with user info
 
@@ -205,10 +203,6 @@
 // deprecated
 - (void)dismissController WK_DEPRECATED_WATCHOS(2.0, 5.0, "use performDismissAction");
 - (void)didReceiveNotification:(UNNotification *)notification withCompletion:(void(^)(WKUserNotificationInterfaceType interface)) completionHandler WK_DEPRECATED_WATCHOS(3.0, 5.0, "use didReceiveNotification:");
-- (void)didReceiveRemoteNotification:(NSDictionary *)remoteNotification withCompletion:(void(^)(WKUserNotificationInterfaceType interface)) completionHandler WK_DEPRECATED_WATCHOS_IOS(2.0, 3.0, 8.2, 10.0, "use didReceiveNotification:");
-- (void)didReceiveLocalNotification:(UILocalNotification *)localNotification withCompletion:(void(^)(WKUserNotificationInterfaceType interface)) completionHandler WK_DEPRECATED_WATCHOS_IOS(2.0, 3.0, 8.2, 10.0, "use didReceiveNotification:");
-- (nonnull NSArray<NSString *> *)suggestionsForResponseToActionWithIdentifier:(NSString *)identifier forRemoteNotification:(NSDictionary *)remoteNotification inputLanguage:(NSString *)inputLanguage WK_AVAILABLE_WATCHOS_ONLY(2.0) WK_DEPRECATED_WATCHOS(2.0, 3.0, "use suggestionsForResponseToActionWithIdentifier:forNotification:inputLanguage:");
-- (nonnull NSArray<NSString *> *)suggestionsForResponseToActionWithIdentifier:(NSString *)identifier forLocalNotification:(UILocalNotification *)localNotification inputLanguage:(NSString *)inputLanguage WK_AVAILABLE_WATCHOS_ONLY(2.0) WK_DEPRECATED_WATCHOS(2.0, 3.0, "use suggestionsForResponseToActionWithIdentifier:forNotification:inputLanguage:");
 
 @end
 
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/WatchKit.framework/Headers/WKInterfaceDevice.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/WatchKit.framework/Headers/WKInterfaceDevice.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/WatchKit.framework/Headers/WKInterfaceDevice.h	2018-10-19 17:07:39.000000000 -0400
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/WatchKit.framework/Headers/WKInterfaceDevice.h	2019-05-31 03:58:40.000000000 -0400
@@ -85,6 +85,9 @@
 
 @property (nonatomic,readonly) WKWaterResistanceRating waterResistanceRating WK_AVAILABLE_WATCHOS_ONLY(3.0);
 
+// Audio Streaming is supported on Apple Watch Series 3 and later.
+@property (nonatomic,readonly) BOOL supportsAudioStreaming WK_AVAILABLE_WATCHOS_ONLY(6.0);
+
 - (void)playHaptic:(WKHapticType)type WK_AVAILABLE_WATCHOS_ONLY(2.0);
 @end
 
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/WatchKit.framework/Headers/WKInterfaceHMCamera.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/WatchKit.framework/Headers/WKInterfaceHMCamera.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/WatchKit.framework/Headers/WKInterfaceHMCamera.h	2018-10-19 17:07:16.000000000 -0400
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/WatchKit.framework/Headers/WKInterfaceHMCamera.h	2019-05-31 04:00:13.000000000 -0400
@@ -8,12 +8,18 @@
 #import <WatchKit/WatchKit.h>
 #import <HomeKit/HomeKit.h>
 
+NS_ASSUME_NONNULL_BEGIN
+
 @class HMCameraSource;
 
 WK_AVAILABLE_WATCHOS_ONLY(3.0)
 @interface WKInterfaceHMCamera : WKInterfaceObject
 
+- (instancetype)init WK_AVAILABLE_WATCHOS_ONLY(6.0);
+
 // Pass nil to clear out the camera source.
 - (void)setCameraSource:(nullable HMCameraSource *)cameraSource;
 
 @end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/WatchKit.framework/Headers/WKInterfaceInlineMovie.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/WatchKit.framework/Headers/WKInterfaceInlineMovie.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/WatchKit.framework/Headers/WKInterfaceInlineMovie.h	2018-10-19 17:07:16.000000000 -0400
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/WatchKit.framework/Headers/WKInterfaceInlineMovie.h	2019-05-31 04:00:14.000000000 -0400
@@ -18,6 +18,8 @@
 
 @interface WKInterfaceInlineMovie : WKInterfaceObject
 
+- (instancetype)init WK_AVAILABLE_WATCHOS_ONLY(6.0);
+
 - (void)setMovieURL:(NSURL *)URL;
 - (void)setVideoGravity:(WKVideoGravity)videoGravity;	// default is WKVideoGravityResizeAspect
 - (void)setLoops:(BOOL)loops;                           // default is NO
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/WatchKit.framework/Headers/WKInterfaceMap.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/WatchKit.framework/Headers/WKInterfaceMap.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/WatchKit.framework/Headers/WKInterfaceMap.h	2018-10-19 17:07:16.000000000 -0400
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/WatchKit.framework/Headers/WKInterfaceMap.h	2019-05-31 04:00:13.000000000 -0400
@@ -22,6 +22,8 @@
 WK_CLASS_AVAILABLE_IOS(8_2)
 @interface WKInterfaceMap : WKInterfaceObject
 
+- (instancetype)init WK_AVAILABLE_WATCHOS_ONLY(6.0);
+
 - (void)setVisibleMapRect:(MKMapRect)mapRect;
 - (void)setRegion:(MKCoordinateRegion)coordinateRegion;
 
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/WatchKit.framework/Headers/WKInterfaceMovie.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/WatchKit.framework/Headers/WKInterfaceMovie.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/WatchKit.framework/Headers/WKInterfaceMovie.h	2018-10-19 17:07:16.000000000 -0400
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/WatchKit.framework/Headers/WKInterfaceMovie.h	2019-05-31 04:00:13.000000000 -0400
@@ -17,6 +17,8 @@
 WK_AVAILABLE_WATCHOS_ONLY(2.0)
 @interface WKInterfaceMovie : WKInterfaceObject
 
+- (instancetype)init WK_AVAILABLE_WATCHOS_ONLY(6.0);
+
 - (void)setMovieURL:(NSURL *)URL;
 - (void)setVideoGravity:(WKVideoGravity)videoGravity;	// default is WKVideoGravityResizeAspect
 - (void)setLoops:(BOOL)loops;
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/WatchKit.framework/Headers/WKInterfacePaymentButton.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/WatchKit.framework/Headers/WKInterfacePaymentButton.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/WatchKit.framework/Headers/WKInterfacePaymentButton.h	2018-10-19 17:07:16.000000000 -0400
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/WatchKit.framework/Headers/WKInterfacePaymentButton.h	2019-05-31 04:00:12.000000000 -0400
@@ -13,6 +13,7 @@
 
 WK_AVAILABLE_WATCHOS_ONLY(3.0)
 @interface WKInterfacePaymentButton : WKInterfaceObject
+- (instancetype)initWithTarget:(nullable id)target action:(SEL)action WK_AVAILABLE_WATCHOS_ONLY(6.0);
 @end
 
 NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/WatchKit.framework/Headers/WKInterfaceSCNScene.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/WatchKit.framework/Headers/WKInterfaceSCNScene.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/WatchKit.framework/Headers/WKInterfaceSCNScene.h	2018-10-19 17:07:16.000000000 -0400
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/WatchKit.framework/Headers/WKInterfaceSCNScene.h	2019-05-31 04:00:12.000000000 -0400
@@ -15,6 +15,8 @@
 WK_AVAILABLE_WATCHOS_ONLY(3.0)
 @interface WKInterfaceSCNScene : WKInterfaceObject <SCNSceneRenderer>
 
+- (instancetype)init WK_AVAILABLE_WATCHOS_ONLY(6.0);
+
 /*!
  @property scene
  @abstract Specifies the scene of the receiver
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/WatchKit.framework/Headers/WKInterfaceSKScene.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/WatchKit.framework/Headers/WKInterfaceSKScene.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/WatchKit.framework/Headers/WKInterfaceSKScene.h	2018-10-19 17:07:16.000000000 -0400
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/WatchKit.framework/Headers/WKInterfaceSKScene.h	2019-05-31 04:00:12.000000000 -0400
@@ -16,6 +16,8 @@
 WK_AVAILABLE_WATCHOS_ONLY(3.0)
 @interface WKInterfaceSKScene : WKInterfaceObject
 
+- (instancetype)init WK_AVAILABLE_WATCHOS_ONLY(6.0);
+
 /**
  Pause the entire interface
  */
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/WatchKit.framework/Headers/WKInterfaceTextField.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/WatchKit.framework/Headers/WKInterfaceTextField.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/WatchKit.framework/Headers/WKInterfaceTextField.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/WatchKit.framework/Headers/WKInterfaceTextField.h	2019-05-31 04:00:13.000000000 -0400
@@ -0,0 +1,56 @@
+//
+//  WKInterfaceTextField.h
+//  WatchKit
+//
+//  Copyright © 2019 Apple Inc. All rights reserved.
+//
+
+#import <WatchKit/WatchKit.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+typedef NSString * WKTextContentType NS_TYPED_ENUM;
+
+WKI_EXTERN WKTextContentType const WKTextContentTypeName;
+WKI_EXTERN WKTextContentType const WKTextContentTypeNamePrefix;
+WKI_EXTERN WKTextContentType const WKTextContentTypeGivenName;
+WKI_EXTERN WKTextContentType const WKTextContentTypeMiddleName;
+WKI_EXTERN WKTextContentType const WKTextContentTypeFamilyName;
+WKI_EXTERN WKTextContentType const WKTextContentTypeNameSuffix;
+WKI_EXTERN WKTextContentType const WKTextContentTypeNickname;
+WKI_EXTERN WKTextContentType const WKTextContentTypeJobTitle;
+WKI_EXTERN WKTextContentType const WKTextContentTypeOrganizationName;
+WKI_EXTERN WKTextContentType const WKTextContentTypeLocation;
+WKI_EXTERN WKTextContentType const WKTextContentTypeFullStreetAddress;
+WKI_EXTERN WKTextContentType const WKTextContentTypeStreetAddressLine1;
+WKI_EXTERN WKTextContentType const WKTextContentTypeStreetAddressLine2;
+WKI_EXTERN WKTextContentType const WKTextContentTypeAddressCity;
+WKI_EXTERN WKTextContentType const WKTextContentTypeAddressState;
+WKI_EXTERN WKTextContentType const WKTextContentTypeAddressCityAndState;
+WKI_EXTERN WKTextContentType const WKTextContentTypeSublocality;
+WKI_EXTERN WKTextContentType const WKTextContentTypeCountryName;
+WKI_EXTERN WKTextContentType const WKTextContentTypePostalCode;
+WKI_EXTERN WKTextContentType const WKTextContentTypeTelephoneNumber;
+WKI_EXTERN WKTextContentType const WKTextContentTypeEmailAddress;
+WKI_EXTERN WKTextContentType const WKTextContentTypeURL;
+WKI_EXTERN WKTextContentType const WKTextContentTypeCreditCardNumber;
+WKI_EXTERN WKTextContentType const WKTextContentTypeUsername;
+WKI_EXTERN WKTextContentType const WKTextContentTypePassword;
+WKI_EXTERN WKTextContentType const WKTextContentTypeNewPassword;
+WKI_EXTERN WKTextContentType const WKTextContentTypeOneTimeCode;
+
+WK_AVAILABLE_WATCHOS_ONLY(6.0)
+@interface WKInterfaceTextField : WKInterfaceObject
+
+- (void)setText:(nullable NSString *)text;
+- (void)setAttributedText:(nullable NSAttributedString *)attributedText;
+- (void)setPlaceholder:(nullable NSString *)placeholder;
+- (void)setAttributedPlaceholder:(nullable NSAttributedString *)attributedPlaceholder;
+- (void)setTextColor:(nullable UIColor *)color;
+- (void)setEnabled:(BOOL)enabled;
+- (void)setTextContentType:(nullable WKTextContentType)textContentType;
+- (void)setSecureTextEntry:(BOOL)secureTextEntry;
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/WatchKit.framework/Headers/WKInterfaceVolumeControl.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/WatchKit.framework/Headers/WKInterfaceVolumeControl.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/WatchKit.framework/Headers/WKInterfaceVolumeControl.h	2018-10-19 17:07:16.000000000 -0400
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/WatchKit.framework/Headers/WKInterfaceVolumeControl.h	2019-05-31 04:00:14.000000000 -0400
@@ -16,8 +16,16 @@
 WK_AVAILABLE_WATCHOS_ONLY(5.0)
 @interface WKInterfaceVolumeControl : WKInterfaceObject
 
+- (instancetype)init WK_AVAILABLE_WATCHOS_ONLY(6.0);
 - (void)setTintColor:(nullable UIColor *)tintColor;
 
+// Make the volume control focused so Digital Crown input is directed to it
+- (void)focus WK_AVAILABLE_WATCHOS_ONLY(6.0);
+
+// Resigns focus from the volume control. If the volume control is nested in a scrollable
+// view, the Digital Crown input will be used for scrolling.
+- (void)resignFocus WK_AVAILABLE_WATCHOS_ONLY(6.0);
+
 @end
 
 NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/WatchKit.framework/Headers/WatchKit.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/WatchKit.framework/Headers/WatchKit.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/WatchKit.framework/Headers/WatchKit.h	2018-10-19 17:07:16.000000000 -0400
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/WatchKit.framework/Headers/WatchKit.h	2019-05-31 04:00:13.000000000 -0400
@@ -20,10 +20,12 @@
 #import <WatchKit/WKInterfaceTable.h>
 #import <WatchKit/WKInterfaceMap.h>
 #import <WatchKit/WKInterfacePaymentButton.h>
+#import <WatchKit/WKInterfaceAuthorizationAppleIDButton.h>
 #import <WatchKit/WKInterfaceSeparator.h>
 #import <WatchKit/WKInterfaceSlider.h>
 #import <WatchKit/WKInterfaceSwitch.h>
 #import <WatchKit/WKInterfaceVolumeControl.h>
+#import <WatchKit/WKInterfaceTextField.h>
 #import <WatchKit/WKAlertAction.h>
 #import <WatchKit/WKExtension.h>
 #import <WatchKit/WKAudioFileAsset.h>
@@ -40,4 +42,4 @@
 #import <WatchKit/WKGestureRecognizer.h>
 #import <WatchKit/WKCrownSequencer.h>
 #import <WatchKit/WKBackgroundTask.h>
-
+#import <WatchKit/WKExtendedRuntimeSession.h>

```