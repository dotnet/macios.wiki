#WatchKit.framework
## Whitney

``` diff
diff -ruN /Applications/Xcode111-GM.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/WatchKit.framework/Headers/WKDefines.h /Applications/Xcode112-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/WatchKit.framework/Headers/WKDefines.h
--- /Applications/Xcode111-GM.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/WatchKit.framework/Headers/WKDefines.h	2019-09-11 21:46:12.000000000 -0400
+++ /Applications/Xcode112-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/WatchKit.framework/Headers/WKDefines.h	2019-09-26 05:50:34.000000000 -0400
@@ -18,6 +18,7 @@
 #define WK_AVAILABLE_IOS_ONLY(_iOSIntro) __IOS_AVAILABLE(_iOSIntro) __WATCHOS_UNAVAILABLE
 #define WK_AVAILABLE_WATCHOS_IOS(_watchOSIntro,_iOSIntro) __WATCHOS_AVAILABLE(_watchOSIntro) __IOS_AVAILABLE(_iOSIntro)
 #define WK_DEPRECATED_WATCHOS(_watchOSIntro,_watchOSDep,_msg) __WATCHOS_DEPRECATED(_watchOSIntro,_watchOSDep,_msg)
+#define WK_DEPRECATED_WITH_REPLACEMENT(_watchOSIntro,_watchOSDep,replacement) __API_DEPRECATED_WITH_REPLACEMENT(replacement,watchos(_watchOSIntro,_watchOSDep))
 #if TARGET_WATCH_OS
 #define WK_DEPRECATED_WATCHOS_IOS(_watchOSIntro,_watchOSDep,_iOSIntro,_iOSDep,_msg) __WATCHOS_DEPRECATED(_watchOSIntro,_watchOSDep,_msg)
 #else
diff -ruN /Applications/Xcode111-GM.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/WatchKit.framework/Headers/WKExtension.h /Applications/Xcode112-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/WatchKit.framework/Headers/WKExtension.h
--- /Applications/Xcode111-GM.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/WatchKit.framework/Headers/WKExtension.h	2019-09-11 21:46:12.000000000 -0400
+++ /Applications/Xcode112-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/WatchKit.framework/Headers/WKExtension.h	2019-09-26 05:50:34.000000000 -0400
@@ -51,7 +51,7 @@
 @property (nonatomic, getter=isFrontmostTimeoutExtended) BOOL frontmostTimeoutExtended WK_AVAILABLE_WATCHOS_ONLY(4.0);
 
 // Only an application which is in an active workout or location session and is foreground is allowed to enable water lock
-- (void)enableWaterLock WK_AVAILABLE_WATCHOS_ONLY(4.0);
+- (void)enableWaterLock WK_DEPRECATED_WITH_REPLACEMENT(4.0, 6.1, "-[WKInterfaceDevice enableWaterLock]");
 
 // Calling this will result in either didRegisterForRemoteNotificationsWithDeviceToken: or didFailToRegisterForRemoteNotificationsWithError: to be called on the extension delegate. Note: these callbacks will be made only if the application has successfully registered for user notifications with UNUserNotificationCenter, or if it is enabled for Background App Refresh.
 - (void)registerForRemoteNotifications WK_AVAILABLE_WATCHOS_ONLY(6.0);
diff -ruN /Applications/Xcode111-GM.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/WatchKit.framework/Headers/WKInterfaceAuthorizationAppleIDButton.h /Applications/Xcode112-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/WatchKit.framework/Headers/WKInterfaceAuthorizationAppleIDButton.h
--- /Applications/Xcode111-GM.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/WatchKit.framework/Headers/WKInterfaceAuthorizationAppleIDButton.h	2019-09-11 21:46:11.000000000 -0400
+++ /Applications/Xcode112-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/WatchKit.framework/Headers/WKInterfaceAuthorizationAppleIDButton.h	2019-09-26 05:50:34.000000000 -0400
@@ -12,8 +12,15 @@
 NS_ASSUME_NONNULL_BEGIN
 
 WK_AVAILABLE_WATCHOS_ONLY(6.0)
+
+typedef NS_ENUM(NSInteger, WKInterfaceAuthorizationAppleIDButtonStyle) {
+    WKInterfaceAuthorizationAppleIDButtonStyleDefault,
+    WKInterfaceAuthorizationAppleIDButtonStyleWhite,
+} NS_SWIFT_NAME(WKInterfaceAuthorizationAppleIDButton.Style);
+
 @interface WKInterfaceAuthorizationAppleIDButton : WKInterfaceObject
-- (instancetype)initWithTarget:(nullable id)target action:(SEL)action;
+- (instancetype)initWithTarget:(nullable id)target action:(SEL)action WK_DEPRECATED_WATCHOS(6.0, 6.1, "Use initWithStyle:target:action:");
+- (instancetype)initWithStyle:(WKInterfaceAuthorizationAppleIDButtonStyle)style target:(nullable id)target action:(SEL)action WK_AVAILABLE_WATCHOS_ONLY(6.1);
 @end
 
 NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode111-GM.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/WatchKit.framework/Headers/WKInterfaceDevice.h /Applications/Xcode112-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/WatchKit.framework/Headers/WKInterfaceDevice.h
--- /Applications/Xcode111-GM.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/WatchKit.framework/Headers/WKInterfaceDevice.h	2019-09-11 21:46:11.000000000 -0400
+++ /Applications/Xcode112-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/WatchKit.framework/Headers/WKInterfaceDevice.h	2019-09-26 05:48:56.000000000 -0400
@@ -84,11 +84,16 @@
 @property(nonatomic, readonly, copy) NSString *systemName     WK_AVAILABLE_WATCHOS_IOS(2.0,9.0); // e.g. @"watchOS"
 
 @property (nonatomic,readonly) WKWaterResistanceRating waterResistanceRating WK_AVAILABLE_WATCHOS_ONLY(3.0);
+@property (nonatomic, readonly, getter=isWaterLockEnabled) BOOL waterLockEnabled WK_AVAILABLE_WATCHOS_ONLY(6.1);
 
 // Audio Streaming is supported on Apple Watch Series 3 and later.
 @property (nonatomic,readonly) BOOL supportsAudioStreaming WK_AVAILABLE_WATCHOS_ONLY(6.0);
 
 - (void)playHaptic:(WKHapticType)type WK_AVAILABLE_WATCHOS_ONLY(2.0);
+
+// Only an application which is in an active workout or location session and is foreground is allowed to enable water lock
+- (void)enableWaterLock WK_AVAILABLE_WATCHOS_ONLY(6.1);
+
 @end
 
 NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode111-GM.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/WatchKit.framework/Headers/WKInterfaceMap.h /Applications/Xcode112-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/WatchKit.framework/Headers/WKInterfaceMap.h
--- /Applications/Xcode111-GM.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/WatchKit.framework/Headers/WKInterfaceMap.h	2019-09-11 21:46:12.000000000 -0400
+++ /Applications/Xcode112-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/WatchKit.framework/Headers/WKInterfaceMap.h	2019-09-26 05:50:34.000000000 -0400
@@ -19,11 +19,20 @@
     WKInterfaceMapPinColorPurple,
 } NS_ENUM_AVAILABLE_IOS(8_2);
 
+typedef NS_ENUM(NSInteger, WKInterfaceMapUserTrackingMode) {
+    WKInterfaceMapUserTrackingModeNone = 0, // the user's location is not followed
+    WKInterfaceMapUserTrackingModeFollow // the map follows the user's location
+} NS_SWIFT_NAME(WKInterfaceMap.UserTrackingMode) WK_AVAILABLE_WATCHOS_ONLY(6.1);
+
 WK_CLASS_AVAILABLE_IOS(8_2)
 @interface WKInterfaceMap : WKInterfaceObject
 
 - (instancetype)init WK_AVAILABLE_WATCHOS_ONLY(6.0);
 
+- (void)setShowsUserLocation:(BOOL)showsUserLocation WK_AVAILABLE_WATCHOS_ONLY(6.1);
+- (void)setShowsUserHeading:(BOOL)showsUserHeading WK_AVAILABLE_WATCHOS_ONLY(6.1);
+- (void)setUserTrackingMode:(WKInterfaceMapUserTrackingMode)mode animated:(BOOL)animated WK_AVAILABLE_WATCHOS_ONLY(6.1);
+
 - (void)setVisibleMapRect:(MKMapRect)mapRect;
 - (void)setRegion:(MKCoordinateRegion)coordinateRegion;
 

```