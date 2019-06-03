#WatchConnectivity.framework

``` diff
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/WatchConnectivity.framework/Headers/WCError.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/WatchConnectivity.framework/Headers/WCError.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/WatchConnectivity.framework/Headers/WCError.h	2018-10-19 17:06:12.000000000 -0400
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/WatchConnectivity.framework/Headers/WCError.h	2019-06-01 16:43:07.000000000 -0400
@@ -29,8 +29,10 @@
 	WCErrorCodeFileAccessDenied                     = 7013,
 	WCErrorCodeDeliveryFailed                       = 7014,
 	WCErrorCodeInsufficientSpace                    = 7015,
-	WCErrorCodeSessionInactive						__IOS_AVAILABLE(9.3) __WATCHOS_AVAILABLE(2.2) = 7016,
-	WCErrorCodeTransferTimedOut						__IOS_AVAILABLE(9.3) __WATCHOS_AVAILABLE(2.2) = 7017,
+	WCErrorCodeSessionInactive                      __IOS_AVAILABLE(9.3) __WATCHOS_AVAILABLE(2.2) = 7016,
+	WCErrorCodeTransferTimedOut                     __IOS_AVAILABLE(9.3) __WATCHOS_AVAILABLE(2.2) = 7017,
+	WCErrorCodeCompanionAppNotInstalled             __IOS_AVAILABLE(13.0) __WATCHOS_AVAILABLE(6.0) = 7018,
+	WCErrorCodeWatchOnlyApp                         __IOS_AVAILABLE(13.0) __WATCHOS_AVAILABLE(6.0) = 7019,
 } NS_ENUM_AVAILABLE_IOS(9.0);
 
 NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/WatchConnectivity.framework/Headers/WCSession.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/WatchConnectivity.framework/Headers/WCSession.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/WatchConnectivity.framework/Headers/WCSession.h	2018-10-19 17:07:39.000000000 -0400
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/WatchConnectivity.framework/Headers/WCSession.h	2019-06-01 16:44:15.000000000 -0400
@@ -18,7 +18,7 @@
 	WCSessionActivationStateActivated     = 2,
 } __IOS_AVAILABLE(9.3) __WATCHOS_AVAILABLE(2.2);
 
-/** -------------------------------- WCSession ----------------------------------
+/** -------------------------------- WCSession --------------------------------
  *  The default session is used to communicate between two counterpart apps
  *  (i.e. iOS app and its native WatchKit extension). The session provides
  *  methods for sending, receiving, and tracking state.
@@ -27,7 +27,7 @@
  *  activate. This will allow the system to populate the state properties and
  *  deliver any outstanding background transfers.
  */
-NS_CLASS_AVAILABLE_IOS(9.0)
+API_AVAILABLE(ios(9.0), uikitformac(13.0), watchos(2.0)) API_UNAVAILABLE(macos, tvos)
 @interface WCSession : NSObject
 
 /** Check if session is supported on this iOS device. Session is always available on WatchOS */
@@ -72,7 +72,12 @@
 /** Use this directory to persist any data specific to the selected Watch. The location of the URL will change when the selected Watch changes. This directory will be deleted upon next launch if the watch app is uninstalled for the selected Watch, or that Watch is unpaired. If the watch app is not installed for the selected Watch the value will be nil. */
 @property (nonatomic, readonly, nullable) NSURL *watchDirectoryURL __WATCHOS_UNAVAILABLE;
 
+/** ------------------------- Watch App State ---------------------------
+ *  State specific to the Watch app.
+ */
 
+/** Check if the companion app is installed on the paired iPhone. This only applies to Watch apps that can run independently. */
+@property (nonatomic, readonly, getter=isCompanionAppInstalled) BOOL companionAppInstalled __IOS_UNAVAILABLE __WATCHOS_AVAILABLE(6.0);
 
 /** -------------------------- Interactive Messaging ---------------------------
  *  Interactive messages can only be sent between two actively running apps.
@@ -151,6 +156,9 @@
 /** Called when any of the Watch state properties change. */
 - (void)sessionWatchStateDidChange:(WCSession *)session __WATCHOS_UNAVAILABLE;
 
+/** Called when the installed state of the Companion app changes. */
+- (void)sessionCompanionAppInstalledDidChange:(WCSession *)session __IOS_UNAVAILABLE __WATCHOS_AVAILABLE(6.0);
+
 /** ------------------------- Interactive Messaging ------------------------- */
 
 /** Called when the reachable state of the counterpart app changes. The receiver should check the reachable property on receiving this delegate callback. */

```