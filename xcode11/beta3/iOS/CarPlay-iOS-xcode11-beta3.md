#CarPlay.framework
https://github.com/xamarin/xamarin-macios/pull/6512

``` diff
diff -ruN /tmp/92554-22398/CarPlay.framework/Headers/CPInterfaceController.h /Applications/Xcode11-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPInterfaceController.h
--- /tmp/92554-22398/CarPlay.framework/Headers/CPInterfaceController.h	2019-07-02 15:15:34.000000000 -0400
+++ /Applications/Xcode11-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPInterfaceController.h	2019-06-28 09:39:15.000000000 -0400
@@ -125,7 +125,7 @@
 
  @discussion This must be implemented by the same object that serves as your application's delegate object.
  */
-API_AVAILABLE(ios(12.0)) API_UNAVAILABLE(macos, watchos, tvos)
+API_DEPRECATED_WITH_REPLACEMENT("CPTemplateApplicationSceneDelegate", ios(12.0, 13.0)) API_UNAVAILABLE(macos, watchos, tvos)
 @protocol CPApplicationDelegate <UIApplicationDelegate>
 
 @required
diff -ruN /tmp/92554-22398/CarPlay.framework/Headers/CPSessionConfiguration.h /Applications/Xcode11-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPSessionConfiguration.h
--- /tmp/92554-22398/CarPlay.framework/Headers/CPSessionConfiguration.h	2019-07-02 15:15:34.000000000 -0400
+++ /Applications/Xcode11-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPSessionConfiguration.h	2019-06-28 09:41:22.000000000 -0400
@@ -14,6 +14,11 @@
     CPLimitableUserInterfaceLists           = 1 << 1,
 } API_AVAILABLE(ios(12.0)) API_UNAVAILABLE(macos, watchos, tvos);
 
+typedef NS_OPTIONS(NSUInteger, CPAmbientLightStatus) {
+    CPAmbientLightStatusLight = 1 << 0,
+    CPAmbientLightStatusDark  = 1 << 1,
+} API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(macos, watchos, tvos);
+
 @protocol CPSessionConfigurationDelegate;
 
 API_AVAILABLE(ios(12.0)) API_UNAVAILABLE(macos, watchos, tvos)
@@ -25,6 +30,10 @@
 
 // A bitmask of what type of user interfaces are limited
 @property (nonatomic, readonly) CPLimitableUserInterface limitedUserInterfaces;
+
+// The current ambient light status as provided by the car.
+@property (nonatomic, readonly) CPAmbientLightStatus ambientLightStatus API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(macos, watchos, tvos);
+
 @property (nonatomic, weak) id<CPSessionConfigurationDelegate> delegate;
 
 @end
@@ -32,8 +41,10 @@
 API_AVAILABLE(ios(12.0)) API_UNAVAILABLE(macos, watchos, tvos)
 @protocol CPSessionConfigurationDelegate <NSObject>
 
+@optional
 // This delegate is called whenever the types of limited user interfaces have changed.
 - (void)sessionConfiguration:(CPSessionConfiguration *)sessionConfiguration limitedUserInterfacesChanged:(CPLimitableUserInterface)limitedUserInterfaces;
+- (void)sessionConfiguration:(CPSessionConfiguration *)sessionConfiguration ambientLightStatusChanged:(CPAmbientLightStatus)ambientLightStatus API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(macos, watchos, tvos);
 
 @end
 
diff -ruN /tmp/92554-22398/CarPlay.framework/Headers/CPTemplateApplicationScene.h /Applications/Xcode11-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPTemplateApplicationScene.h
--- /tmp/92554-22398/CarPlay.framework/Headers/CPTemplateApplicationScene.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode11-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPTemplateApplicationScene.h	2019-06-28 09:41:22.000000000 -0400
@@ -0,0 +1,76 @@
+//
+//  CPTemplateApplicationScene.h
+//  CarPlay
+//
+//  Copyright © 2019 Apple Inc. All rights reserved.
+//
+
+#import <UIKit/UIKit.h>
+#import <CarPlay/CPInterfaceController.h>
+#import <CarPlay/CPWindow.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+@class CPTemplateApplicationScene;
+
+API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(macos, watchos, tvos)
+@protocol CPTemplateApplicationSceneDelegate <UISceneDelegate>
+
+@optional
+
+/**
+ The CarPlay screen has connected and is ready to present content.
+ 
+ Your app should create its view controller and assign it to the @c rootViewController property
+ of this window.
+ 
+ @note The interfaceController object will be strongly retained by the CPTemplateApplicationScene, the delegate does not need to retain it.
+ */
+- (void)templateApplicationScene:(CPTemplateApplicationScene *)templateApplicationScene didConnectInterfaceController:(CPInterfaceController *)interfaceController toWindow:(CPWindow *)window;
+
+/**
+ The CarPlay screen has disconnected.
+ */
+- (void)templateApplicationScene:(CPTemplateApplicationScene *)templateApplicationScene didDisconnectInterfaceController:(CPInterfaceController *)interfaceController fromWindow:(CPWindow *)window;
+
+/**
+ If your application posts a @c CPNavigationAlert while backgrounded, a notification banner may be presented to the user.
+ If the user taps on that banner, your application will launch on the car screen and this method will be called
+ with the alert the user tapped.
+ */
+- (void)templateApplicationScene:(CPTemplateApplicationScene *)templateApplicationScene didSelectNavigationAlert:(CPNavigationAlert *)navigationAlert;
+
+/**
+ If your application posts a @c CPManeuver while backgrounded, a notification banner may be presented to the user.
+ If the user taps on that banner, your application will launch on the car screen and this method will be called
+ with the maneuver the user tapped.
+ */
+- (void)templateApplicationScene:(CPTemplateApplicationScene *)templateApplicationScene didSelectManeuver:(CPManeuver *)maneuver;
+
+@end
+
+
+API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(macos, watchos, tvos)
+@interface CPTemplateApplicationScene : UIScene
+
+/**
+    The delegate for a CPTemplateApplicationScene must conform to the CPTemplateApplicationSceneDelegate protocol.
+ */
+@property (nullable, nonatomic, strong) id<CPTemplateApplicationSceneDelegate> delegate;
+
+/**
+    The interfaceController object for this scene.
+ */
+@property (nonnull, nonatomic, strong, readonly) CPInterfaceController *interfaceController;
+
+/**
+    The CPWindow created for this CPTemplateApplicationScene
+ */
+@property (nonnull, nonatomic, strong, readonly) CPWindow *carWindow;
+
+@end
+
+// A session role which defines a typical interactive application on the car display
+extern UISceneSessionRole const CPTemplateApplicationSceneSessionRoleApplication API_AVAILABLE(ios(13.0));
+
+NS_ASSUME_NONNULL_END
diff -ruN /tmp/92554-22398/CarPlay.framework/Headers/CarPlay.apinotes /Applications/Xcode11-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CarPlay.apinotes
--- /tmp/92554-22398/CarPlay.framework/Headers/CarPlay.apinotes	2019-06-09 03:51:47.000000000 -0400
+++ /Applications/Xcode11-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CarPlay.apinotes	2019-06-24 11:20:05.000000000 -0400
@@ -17,6 +17,16 @@
     SwiftName: 'updateEstimates(_:for:)'
     MethodKind: Instance
 
+Protocols:
+- Name: CPTemplateApplicationSceneDelegate
+  Methods:
+  - Selector: 'templateApplicationScene:didConnectInterfaceController:toWindow:'
+    SwiftName: 'templateApplicationScene(_:didConnect:to:)'
+    MethodKind: Instance
+  - Selector: 'templateApplicationScene:didDisconnectInterfaceController:fromWindow:'
+    SwiftName: 'templateApplicationScene(_:didDisconnect:from:)'
+    MethodKind: Instance
+
 Tags:
 - Name: CPAlertActionStyle
   SwiftName: CPAlertAction.Style
@@ -28,3 +38,7 @@
   SwiftName: CPNavigationAlert.DismissalContext
 - Name: CPTripPauseReason
   SwiftName: CPNavigationSession.PauseReason
+
+Globals:
+- Name: CPTemplateApplicationSceneSessionRoleApplication
+  SwiftName: carTemplateApplication
diff -ruN /tmp/92554-22398/CarPlay.framework/Headers/CarPlay.h /Applications/Xcode11-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CarPlay.h
--- /tmp/92554-22398/CarPlay.framework/Headers/CarPlay.h	2019-07-02 15:15:34.000000000 -0400
+++ /Applications/Xcode11-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CarPlay.h	2019-06-28 09:41:22.000000000 -0400
@@ -27,6 +27,7 @@
 #import <CarPlay/CPSearchTemplate.h>
 #import <CarPlay/CPSessionConfiguration.h>
 #import <CarPlay/CPTemplate.h>
+#import <CarPlay/CPTemplateApplicationScene.h>
 #import <CarPlay/CPTravelEstimates.h>
 #import <CarPlay/CPTrip.h>
 #import <CarPlay/CPTripPreviewTextConfiguration.h>

```