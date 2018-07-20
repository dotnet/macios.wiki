#CarPlay.framework
https://github.com/xamarin/xamarin-macios/pull/4459

``` diff
diff -ruN /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPInterfaceController.h /Applications/Xcode10-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPInterfaceController.h
--- /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPInterfaceController.h	2018-06-29 16:30:35.000000000 +0200
+++ /Applications/Xcode10-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPInterfaceController.h	2018-07-12 11:49:06.000000000 +0200
@@ -7,7 +7,7 @@
 
 #import <CarPlay/CPAlertTemplate.h>
 #import <CarPlay/CPTemplate.h>
-#import <CarPlay/CPMapContentWindow.h>
+#import <CarPlay/CPWindow.h>
 #import <UIKit/UIKit.h>
 
 NS_ASSUME_NONNULL_BEGIN
@@ -127,17 +127,17 @@
 /**
  The CarPlay screen has connected and is ready to present content.
 
- @discussion When this method is invoked, you should create your view controller and assign it to the
- @c rootViewController property of this window.
+ Your app should create its view controller and assign it to the @c rootViewController property
+ of this window.
 
  @note It is the responsibility of the delegate to maintain a reference to the interface controller beyond the scope of this method.
  */
-- (void)application:(UIApplication *)application didConnectCarInterfaceController:(CPInterfaceController *)interfaceController toWindow:(CPMapContentWindow *)window;
+- (void)application:(UIApplication *)application didConnectCarInterfaceController:(CPInterfaceController *)interfaceController toWindow:(CPWindow *)window;
 
 /**
  The CarPlay screen has disconnected.
  */
-- (void)application:(UIApplication *)application didDisconnectCarInterfaceController:(CPInterfaceController *)interfaceController fromWindow:(CPMapContentWindow *)window;
+- (void)application:(UIApplication *)application didDisconnectCarInterfaceController:(CPInterfaceController *)interfaceController fromWindow:(CPWindow *)window;
 
 @optional
 
diff -ruN /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPListTemplate.h /Applications/Xcode10-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPListTemplate.h
--- /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPListTemplate.h	2018-06-29 16:30:35.000000000 +0200
+++ /Applications/Xcode10-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPListTemplate.h	2018-07-12 11:48:31.000000000 +0200
@@ -22,9 +22,10 @@
 + (instancetype)new NS_UNAVAILABLE;
 
 /**
- Initialize a list template with one or more sections of items.
+ Initialize a list template with one or more sections of items and an optional title.
  */
-- (instancetype)initWithSections:(NSArray <CPListSection *> *)sections;
+- (instancetype)initWithTitle:(nullable NSString *)title
+                     sections:(NSArray <CPListSection *> *)sections;
 
 /**
  The list template's delegate is informed of list selection events.
@@ -39,7 +40,7 @@
 /**
  Title shown in the navigation bar while this template is visible.
  */
-@property (nullable, nonatomic, copy) NSString *title;
+@property (nullable, nonatomic, readonly, copy) NSString *title;
 
 /**
  Update the list of sections displayed in this list template, reloading
diff -ruN /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPMapContentWindow.h /Applications/Xcode10-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPMapContentWindow.h
--- /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPMapContentWindow.h	2018-06-29 16:30:35.000000000 +0200
+++ /Applications/Xcode10-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPMapContentWindow.h	1970-01-01 01:00:00.000000000 +0100
@@ -1,25 +0,0 @@
-//
-//  CPMapContentWindow.h
-//  CarPlay
-//
-//  Copyright © 2018 Apple Inc. All rights reserved.
-//
-
-#import <UIKit/UIKit.h>
-
-NS_ASSUME_NONNULL_BEGIN
-
-/**
- @c CPMapContentWindow is used to display mapping related content.
- */
-API_AVAILABLE(ios(12.0)) API_UNAVAILABLE(macos, watchos, tvos)
-@interface CPMapContentWindow : UIWindow
-
-/**
- @c mapButtonSafeAreaLayoutGuide can be used to layout content that appears above the map buttons presented on the map template.
- */
-@property (nonatomic, readonly) UILayoutGuide *mapButtonSafeAreaLayoutGuide;
-
-@end
-
-NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPWindow.h /Applications/Xcode10-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPWindow.h
--- /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPWindow.h	1970-01-01 01:00:00.000000000 +0100
+++ /Applications/Xcode10-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPWindow.h	2018-07-12 11:48:31.000000000 +0200
@@ -0,0 +1,25 @@
+//
+//  CPWindow.h
+//  CarPlay
+//
+//  Copyright © 2018 Apple Inc. All rights reserved.
+//
+
+#import <UIKit/UIKit.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+/**
+ @c CPWindow is the main window for content presented on the car screen.
+ */
+API_AVAILABLE(ios(12.0)) API_UNAVAILABLE(macos, watchos, tvos)
+@interface CPWindow : UIWindow
+
+/**
+ @c mapButtonSafeAreaLayoutGuide can be used to layout content that appears above the map buttons presented on the map template.
+ */
+@property (nonatomic, readonly) UILayoutGuide *mapButtonSafeAreaLayoutGuide;
+
+@end
+
+NS_ASSUME_NONNULL_END

```