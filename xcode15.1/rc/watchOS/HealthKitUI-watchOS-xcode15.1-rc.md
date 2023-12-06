#HealthKitUI.framework

``` diff
diff -ruN /Applications/Xcode_15.1.0-beta3.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/HealthKitUI.framework/Headers/HKActivityRingView.h /Applications/Xcode_15.1.0-rc.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/HealthKitUI.framework/Headers/HKActivityRingView.h
--- /Applications/Xcode_15.1.0-beta3.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/HealthKitUI.framework/Headers/HKActivityRingView.h	1969-12-31 19:00:00
+++ /Applications/Xcode_15.1.0-rc.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/HealthKitUI.framework/Headers/HKActivityRingView.h	2023-11-12 06:21:38
@@ -0,0 +1,33 @@
+//
+//  HKActivityRingView.h
+//  HealthKitUI
+//
+//  Copyright (c) 2015 Apple. All rights reserved.
+//
+
+#import <Foundation/Foundation.h>
+#import <HealthKit/HealthKit.h>
+#import <os/availability.h>
+#import <UIKit/UIKit.h>
+
+@class HKActivitySummary;
+
+NS_ASSUME_NONNULL_BEGIN
+#if __has_include(<UIKit/UIView.h>)
+
+HK_EXTERN API_AVAILABLE(ios(9.3), macCatalyst(13.0), macos(13.0)) API_UNAVAILABLE(watchos)
+@interface HKActivityRingView : UIView
+
+/**
+ @property      activitySummary
+ @abstract      The activity summary that is currently being displayed in the activity ring view
+ @discussion    Setting this property directly will not animate ring changes
+ */
+@property (nonatomic, strong, nullable) HKActivitySummary *activitySummary;
+
+- (void)setActivitySummary:(nullable HKActivitySummary *)activitySummary animated:(BOOL)animated;
+
+@end
+
+#endif
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_15.1.0-beta3.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/HealthKitUI.framework/Headers/HKHealthStore+UIKit.h /Applications/Xcode_15.1.0-rc.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/HealthKitUI.framework/Headers/HKHealthStore+UIKit.h
--- /Applications/Xcode_15.1.0-beta3.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/HealthKitUI.framework/Headers/HKHealthStore+UIKit.h	1969-12-31 19:00:00
+++ /Applications/Xcode_15.1.0-rc.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/HealthKitUI.framework/Headers/HKHealthStore+UIKit.h	2023-11-12 06:21:38
@@ -0,0 +1,27 @@
+//
+//  HKHealthStore+UIKit.h
+//  HealthKit
+//
+//  Copyright © 2023 Apple. All rights reserved.
+//
+
+#import <Foundation/Foundation.h>
+#import <HealthKit/HealthKit.h>
+#import <os/availability.h>
+#import <UIKit/UIKit.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+#if __has_include(<UIKit/UIView.h>)
+@interface HKHealthStore (UIKit)
+
+/*!
+@property      authorizationViewControllerPresenter
+@abstract      The view controller from which HealthKit authorization sheets will be presented
+@discussion    This property can be set before requesting authorization or running a query like HKDocumentQuery for a better user-experience. Since this property will ensure to infer the correct hosting view controller to show the authorization sheet.
+*/
+@property (nonatomic, weak, nullable) UIViewController *authorizationViewControllerPresenter API_AVAILABLE(ios(17.0));
+
+@end
+#endif
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_15.1.0-beta3.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/HealthKitUI.framework/Headers/HealthKitUI.h /Applications/Xcode_15.1.0-rc.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/HealthKitUI.framework/Headers/HealthKitUI.h
--- /Applications/Xcode_15.1.0-beta3.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/HealthKitUI.framework/Headers/HealthKitUI.h	1969-12-31 19:00:00
+++ /Applications/Xcode_15.1.0-rc.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/HealthKitUI.framework/Headers/HealthKitUI.h	2023-11-12 06:21:38
@@ -0,0 +1,9 @@
+//
+//  HealthKitUI.h
+//  HealthKitUI
+//
+//  Copyright (c) 2015 Apple. All rights reserved.
+//
+
+#import <HealthKitUI/HKActivityRingView.h>
+#import <HealthKitUI/HKHealthStore+UIKit.h>

```