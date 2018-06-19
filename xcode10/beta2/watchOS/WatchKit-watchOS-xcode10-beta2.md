#WatchKit.framework

``` diff
diff -ruN /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/WatchKit.framework/Headers/WKInterfaceController.h /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/WatchKit.framework/Headers/WKInterfaceController.h
--- /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/WatchKit.framework/Headers/WKInterfaceController.h	2018-05-31 04:40:15.000000000 -0400
+++ /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/WatchKit.framework/Headers/WKInterfaceController.h	2018-06-14 05:00:27.000000000 -0400
@@ -160,8 +160,7 @@
 - (void)presentAddPassesControllerWithPasses:(NSArray <PKPass *> *)passes completion:(void(^)(void))completion WK_AVAILABLE_WATCHOS_ONLY(2.0);
 - (void)dismissAddPassesController WK_AVAILABLE_WATCHOS_ONLY(2.0);
 
-- (void)addMenuItemWithImage:(UIImage *)image title:(NSString *)title action:(
- SEL)action;           // all parameters must be non-nil
+- (void)addMenuItemWithImage:(UIImage *)image title:(NSString *)title action:(SEL)action;           // all parameters must be non-nil
 - (void)addMenuItemWithImageNamed:(NSString *)imageName title:(NSString *)title action:(SEL)action;
 - (void)addMenuItemWithItemIcon:(WKMenuItemIcon)itemIcon title:(NSString *)title action:(SEL)action;
 - (void)clearAllMenuItems;
@@ -186,7 +185,7 @@
 
 - (instancetype)init NS_DESIGNATED_INITIALIZER;
 
-// notificationActions can only be changed from within didReceiveNotification:
+// notificationActions can only be changed once didReceiveNotification: has been called
 @property (nonatomic, copy) NSArray<UNNotificationAction *> *notificationActions WK_AVAILABLE_WATCHOS_ONLY(5.0);
 
 - (void)didReceiveNotification:(UNNotification *)notification WK_AVAILABLE_WATCHOS_ONLY(5.0);

```