#WatchKit.framework
https://github.com/xamarin/xamarin-macios/pull/4799

``` diff
diff -ruN /Applications/Xcode10-beta6.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/WatchKit.framework/Headers/WKCrownSequencer.h /Applications/Xcode10GM.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/WatchKit.framework/Headers/WKCrownSequencer.h
--- /Applications/Xcode10-beta6.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/WatchKit.framework/Headers/WKCrownSequencer.h	2018-08-10 17:40:06.000000000 -0400
+++ /Applications/Xcode10GM.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/WatchKit.framework/Headers/WKCrownSequencer.h	2018-08-29 05:55:19.000000000 -0400
@@ -18,6 +18,7 @@
 @property (nonatomic, weak, nullable) id<WKCrownDelegate> delegate;
 @property (nonatomic, readonly) double rotationsPerSecond;
 @property (nonatomic, readonly, getter=isIdle) BOOL idle;
+@property (nonatomic, getter=isHapticFeedbackEnabled) BOOL hapticFeedbackEnabled WK_AVAILABLE_WATCHOS_ONLY(5.0); // enabled by default
 
 
 - (instancetype)init NS_UNAVAILABLE;
diff -ruN /Applications/Xcode10-beta6.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/WatchKit.framework/Headers/WKInterfaceController.h /Applications/Xcode10GM.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/WatchKit.framework/Headers/WKInterfaceController.h
--- /Applications/Xcode10-beta6.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/WatchKit.framework/Headers/WKInterfaceController.h	2018-08-10 17:40:29.000000000 -0400
+++ /Applications/Xcode10GM.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/WatchKit.framework/Headers/WKInterfaceController.h	2018-08-29 05:55:19.000000000 -0400
@@ -95,6 +95,9 @@
 @property (nonatomic, readonly) CGRect contentFrame;
 @property (nonatomic, strong, readonly) WKCrownSequencer *crownSequencer;
 
+@property (nonatomic,readonly) UIEdgeInsets contentSafeAreaInsets WK_AVAILABLE_WATCHOS_ONLY(5.0);
+@property (nonatomic,readonly) NSDirectionalEdgeInsets systemMinimumLayoutMargins WK_AVAILABLE_WATCHOS_ONLY(5.0);
+@property (nonatomic, getter=isTableScrollingHapticFeedbackEnabled) BOOL tableScrollingHapticFeedbackEnabled WK_AVAILABLE_WATCHOS_ONLY(5.0); // enabled by default
 
 - (void)willActivate;      // Called when watch interface is active and able to be updated. Can be called when interface is not visible.
 - (void)didDeactivate;     // Called when watch interface is no longer active and cannot be updated.

```