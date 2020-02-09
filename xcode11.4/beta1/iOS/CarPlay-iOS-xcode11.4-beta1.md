#CarPlay.framework
##Alex [D]

To be commited:
https://github.com/dalexsoto/xamarin-macios/commit/e4cbbda148c3702115dd9fc3b0aa12aafa8b2a53

``` diff
diff -ruN /Applications/Xcode1131.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPDashboardButton.h /Applications/Xcode114-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPDashboardButton.h
--- /Applications/Xcode1131.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPDashboardButton.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode114-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPDashboardButton.h	2020-02-03 05:19:05.000000000 -0500
@@ -0,0 +1,52 @@
+//
+//  CPDashboardButton.h
+//  CarPlay
+//
+//  Copyright © 2019 Apple Inc. All rights reserved.
+//
+
+#import <UIKit/UIKit.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+API_AVAILABLE(ios(13.4)) API_UNAVAILABLE(macos, watchos, tvos)
+@interface CPDashboardButton : NSObject <NSSecureCoding>
+
++ (instancetype)new NS_UNAVAILABLE;
+- (instancetype)init NS_UNAVAILABLE;
+
+/**
+ Initialize a button with title variants, optional subtitle variants, and image.
+
+ @param titleVariants An array of title variants for this button, arranged from longest to shortest. You must provide at least one title.
+ @param subtitleVariants An array of subtitle variants for this button, arranged from longest to shortest.
+ @param image The image displayed on the button. It must be non-nil for the button to be displayed.
+ @param handler A block to execute when the user selects the button. The block has no return value and takes the selected button as its only parameter.
+ The image must be non-nil and the title must be a non-zero length string for the button to be displayed.
+ */
+- (instancetype)initWithTitleVariants:(NSArray <NSString *> *)titleVariants subtitleVariants:(NSArray <NSString *> *)subtitleVariants image:(UIImage *)image handler:(void (^ _Nullable)(CPDashboardButton *barButton))handler NS_DESIGNATED_INITIALIZER;
+
+/**
+ The image displayed on the button. Maximum supported size is 30x30 points.
+
+ @discussion Animated images are not supported. If an animated image is assigned, only the first image will be used.
+ */
+@property (nonatomic, readonly) UIImage *image;
+
+/**
+ An array of title variants for this button, arranged from most to least preferred.
+ The system will select a title from your list of provided variants that fits the available space.
+ The variant strings should be provided as localized, displayable content.
+ */
+@property (nonatomic, readonly) NSArray <NSString *> *titleVariants;
+
+/**
+An array of subtitle variants for this button, arranged from most to least preferred.
+The system will select a title from your list of provided variants that fits the available space.
+The variant strings should be provided as localized, displayable content.
+*/
+@property (nonatomic, readonly) NSArray <NSString *> *subtitleVariants;
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode1131.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPDashboardController.h /Applications/Xcode114-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPDashboardController.h
--- /Applications/Xcode1131.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPDashboardController.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode114-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPDashboardController.h	2020-02-03 05:19:05.000000000 -0500
@@ -0,0 +1,30 @@
+//
+//  CPDashboardController.h
+//  CarPlay
+//
+//  Copyright © 2019 Apple Inc. All rights reserved.
+//
+
+#import <Foundation/Foundation.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+@class CPDashboardButton;
+
+API_AVAILABLE(ios(13.4)) API_UNAVAILABLE(macos, watchos, tvos)
+@interface CPDashboardController : NSObject
+
+- (instancetype)init NS_UNAVAILABLE;
++ (instancetype)new NS_UNAVAILABLE;
+
+/**
+ An array of dashboard buttons to be displayed on the dashboard widget.
+ @note The dashboard controller may display a maximum of 2 buttons. Setting more than 2 buttons to this
+ property will only display the first 2 buttons. The system will manage hiding and showing these buttons when
+ navigation is active or inactive.
+ */
+@property (nonatomic, copy) NSArray<CPDashboardButton *> *shortcutButtons;
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode1131.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPTemplateApplicationDashboardScene.h /Applications/Xcode114-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPTemplateApplicationDashboardScene.h
--- /Applications/Xcode1131.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPTemplateApplicationDashboardScene.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode114-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPTemplateApplicationDashboardScene.h	2020-02-03 05:19:06.000000000 -0500
@@ -0,0 +1,60 @@
+//
+//  CPTemplateApplicationDashboardScene.h
+//  CarPlay
+//
+//  Copyright © 2019 Apple Inc. All rights reserved.
+//
+
+#import <CarPlay/CarPlay.h>
+#import <CarPlay/CPDashboardController.h>
+
+NS_ASSUME_NONNULL_BEGIN
+@class CPTemplateApplicationDashboardScene;
+@class CPDashboardController;
+
+API_AVAILABLE(ios(13.4)) API_UNAVAILABLE(macos, watchos, tvos)
+@protocol CPTemplateApplicationDashboardSceneDelegate <UISceneDelegate>
+
+@optional
+
+/**
+The Dashboard navigation widget has connected and is ready to present content.
+
+Your app should create its view controller and assign it to the @c rootViewController property
+of this window.
+
+@note The dashboardController object will be strongly retained by the CPTemplateApplicationDashboardScene, the delegate does not need to retain it.
+*/
+- (void)templateApplicationDashboardScene:(CPTemplateApplicationDashboardScene *)templateApplicationDashboardScene didConnectDashboardController:(CPDashboardController *)dashboardController toWindow:(UIWindow *)window;
+
+/**
+The Dashboard navigation widget has disconnected.
+*/
+- (void)templateApplicationDashboardScene:(CPTemplateApplicationDashboardScene *)templateApplicationDashboardScene didDisconnectDashboardController:(CPDashboardController *)dashboardController fromWindow:(UIWindow *)window;
+
+@end
+
+API_AVAILABLE(ios(13.4)) API_UNAVAILABLE(macos, watchos, tvos)
+@interface CPTemplateApplicationDashboardScene : UIScene
+
+/**
+   The delegate for a CPTemplateApplicationDashboardScene must conform to the CPTemplateApplicationDashboardSceneDelegate protocol.
+*/
+@property (nullable, nonatomic, strong) id<CPTemplateApplicationDashboardSceneDelegate> delegate;
+
+/**
+   The dashboardController object for this scene.
+*/
+@property (nonnull, nonatomic, strong, readonly) CPDashboardController *dashboardController;
+
+/**
+   The UIWindow created for this CPTemplateApplicationDashboardScene
+*/
+@property (nonnull, nonatomic, strong, readonly) UIWindow *dashboardWindow;
+
+@end
+
+// A session role which defines a typical interactive application in the CarPlay dashboard
+extern UISceneSessionRole const CPTemplateApplicationDashboardSceneSessionRoleApplication API_AVAILABLE(ios(13.4));
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode1131.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CarPlay.apinotes /Applications/Xcode114-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CarPlay.apinotes
--- /Applications/Xcode1131.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CarPlay.apinotes	2019-10-09 18:36:59.000000000 -0400
+++ /Applications/Xcode114-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CarPlay.apinotes	2020-01-27 14:49:37.000000000 -0500
@@ -26,6 +26,15 @@
   - Selector: 'templateApplicationScene:didDisconnectInterfaceController:fromWindow:'
     SwiftName: 'templateApplicationScene(_:didDisconnect:from:)'
     MethodKind: Instance
+- Name: CPTemplateApplicationDashboardSceneDelegate
+  Methods:
+  - Selector: 'templateApplicationDashboardScene:didDisconnectDashboardController:fromWindow:'
+    SwiftName: 'templateApplicationDashboardScene(_:didDisconnect:from:)'
+    MethodKind: Instance
+  - Selector: 'templateApplicationDashboardScene:didConnectDashboardController:toWindow:'
+    SwiftName: 'templateApplicationDashboardScene(_:didConnect:to:)'
+    MethodKind: Instance
+
 
 Tags:
 - Name: CPAlertActionStyle
diff -ruN /Applications/Xcode1131.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CarPlay.h /Applications/Xcode114-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CarPlay.h
--- /Applications/Xcode1131.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CarPlay.h	2019-11-04 22:26:29.000000000 -0500
+++ /Applications/Xcode114-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CarPlay.h	2020-02-03 05:19:05.000000000 -0500
@@ -12,6 +12,8 @@
 #import <CarPlay/CPAlertTemplate.h>
 #import <CarPlay/CPBarButton.h>
 #import <CarPlay/CPBarButtonProviding.h>
+#import <CarPlay/CPDashboardButton.h>
+#import <CarPlay/CPDashboardController.h>
 #import <CarPlay/CPGridButton.h>
 #import <CarPlay/CPGridTemplate.h>
 #import <CarPlay/CPImageSet.h>
@@ -28,6 +30,7 @@
 #import <CarPlay/CPSessionConfiguration.h>
 #import <CarPlay/CPTemplate.h>
 #import <CarPlay/CPTemplateApplicationScene.h>
+#import <CarPlay/CPTemplateApplicationDashboardScene.h>
 #import <CarPlay/CPTravelEstimates.h>
 #import <CarPlay/CPTrip.h>
 #import <CarPlay/CPTripPreviewTextConfiguration.h>
 ```
 