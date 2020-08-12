#WatchKit.framework
https://github.com/xamarin/xamarin-macios/pull/9327

``` diff
diff -ruN /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/WatchKit.framework/Headers/WKExtension.h /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/WatchKit.framework/Headers/WKExtension.h
--- /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/WatchKit.framework/Headers/WKExtension.h	2020-07-17 15:49:36.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/WatchKit.framework/Headers/WKExtension.h	2020-07-31 11:55:15.000000000 -0400
@@ -114,6 +114,13 @@
 // the resulting CKShare and its associated record(s), which will appear in the CKContainer's shared database in a zone matching that of the record's owner.
 - (void)userDidAcceptCloudKitShareWithMetadata:(CKShareMetadata *)cloudKitShareMetadata WK_AVAILABLE_WATCHOS_ONLY(7.0);
 
+// These notifications are sent out after the equivalent delegate message is called
+WKI_EXTERN NSNotificationName const WKApplicationDidFinishLaunchingNotification NS_SWIFT_NAME(WKExtension.applicationDidFinishLaunchingNotification) WK_AVAILABLE_WATCHOS_ONLY(7.0);
+WKI_EXTERN NSNotificationName const WKApplicationDidBecomeActiveNotification NS_SWIFT_NAME(WKExtension.applicationDidBecomeActiveNotification) WK_AVAILABLE_WATCHOS_ONLY(7.0);
+WKI_EXTERN NSNotificationName const WKApplicationWillResignActiveNotification NS_SWIFT_NAME(WKExtension.applicationWillResignActiveNotification) WK_AVAILABLE_WATCHOS_ONLY(7.0);
+WKI_EXTERN NSNotificationName const WKApplicationWillEnterForegroundNotification NS_SWIFT_NAME(WKExtension.applicationWillEnterForegroundNotification) WK_AVAILABLE_WATCHOS_ONLY(7.0);
+WKI_EXTERN NSNotificationName const WKApplicationDidEnterBackgroundNotification NS_SWIFT_NAME(WKExtension.applicationDidEnterBackgroundNotification)  WK_AVAILABLE_WATCHOS_ONLY(7.0);
+
 // deprecated
 - (void)handleActionWithIdentifier:(nullable NSString *)identifier forRemoteNotification:(NSDictionary *)remoteNotification WK_DEPRECATED_WATCHOS(2.0, 3.0, "use UNUserNotificationCenterDelegate");
 - (void)handleActionWithIdentifier:(nullable NSString *)identifier forLocalNotification:(UILocalNotification *)localNotification WK_DEPRECATED_WATCHOS(2.0, 3.0, "use UNUserNotificationCenterDelegate");

```