#CarPlay.framework
https://github.com/xamarin/xamarin-macios/pull/4217

``` diff
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPAlert.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPAlert.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPAlert.h	1969-12-31 16:00:00.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPAlert.h	2018-05-31 01:40:21.000000000 -0700
@@ -0,0 +1,45 @@
+//
+//  CPAlert.h
+//  CarPlay
+//
+//  Copyright © 2018 Apple Inc. All rights reserved.
+//
+
+#import <CarPlay/CPAlertAction.h>
+#import <Foundation/Foundation.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+API_AVAILABLE(ios(12.0)) API_UNAVAILABLE(macos, watchos, tvos)
+typedef NS_ENUM(NSUInteger, CPAlertStyle) {
+    CPAlertStyleActionSheet = 0, // Alert is presented as a modal action sheet
+    CPAlertStyleFullScreen       // Alert is presented full-screen modally
+};
+
+/**
+ @c CPAlert represents a modal alert that must be dismissed with a button press
+ before the user may return to using the app.
+ */
+API_AVAILABLE(ios(12.0)) API_UNAVAILABLE(macos, watchos, tvos)
+@interface CPAlert : NSObject <NSSecureCoding>
+
+/**
+ Initialize a @c CPAlert by specifying a list of title variants, a presentation style, and at least one action.
+ */
+- (instancetype)initWithTitleVariants:(NSArray <NSString *> *)title
+                                style:(CPAlertStyle)style
+                              actions:(NSArray <CPAlertAction *> *)actions;
+
+- (instancetype)init NS_UNAVAILABLE;
++ (instancetype)new NS_UNAVAILABLE;
+
+@property (nonatomic, copy, readonly) NSArray <NSString *> *titleVariants;
+@property (nonatomic, readonly) CPAlertStyle style;
+
+#pragma mark - Actions
+
+@property (nonatomic, strong, readonly) NSArray <CPAlertAction *> *actions;
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPAlertAction.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPAlertAction.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPAlertAction.h	1969-12-31 16:00:00.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPAlertAction.h	2018-05-31 01:40:21.000000000 -0700
@@ -0,0 +1,50 @@
+//
+//  CPAlertAction.h
+//  CarPlay
+//
+//  Copyright © 2018 Apple Inc. All rights reserved.
+//
+
+#import <Foundation/Foundation.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+API_AVAILABLE(ios(12.0)) API_UNAVAILABLE(macos, watchos, tvos)
+typedef NS_ENUM(NSUInteger, CPAlertActionStyle) {
+    CPAlertActionStyleDefault = 0, // A style that indicates a default action.
+    CPAlertActionStyleCancel,     // A style that indicates the action will cancel and leave data unchanged.
+    CPAlertActionStyleDestructive // A style that indicates the button might change or delete data.
+};
+
+/**
+ @c CPAlertAction represents a single action that appears inside of a CPAlert.
+
+ The style of the parent @c CPAlert and the style of the @c CPAlertAction will together
+ determine the action's appearance.
+
+ The action has a customizable title, style, and a block callback
+ that is invoked when the user taps this button.
+ */
+API_AVAILABLE(ios(12.0)) API_UNAVAILABLE(macos, watchos, tvos)
+@interface CPAlertAction : NSObject <NSSecureCoding>
+
+typedef void (^CPAlertActionHandler) (CPAlertAction *);
+
+- (instancetype)init NS_UNAVAILABLE;
++ (instancetype)new NS_UNAVAILABLE;
+
+/**
+ Create an alert action with a title, display style, and a callback handler that is invoked
+ when the user taps this action.
+ */
+- (instancetype)initWithTitle:(NSString *)title
+                        style:(CPAlertActionStyle)style
+                      handler:(CPAlertActionHandler)handler;
+
+@property (nonatomic, copy, readonly) NSString *title;
+@property (nonatomic, assign, readonly) CPAlertActionStyle style;
+@property (nonatomic, copy, readonly) CPAlertActionHandler handler;
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPBarButton.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPBarButton.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPBarButton.h	1969-12-31 16:00:00.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPBarButton.h	2018-05-31 01:40:21.000000000 -0700
@@ -0,0 +1,70 @@
+//
+//  CPBarButton.h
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
+ Specifies the style of a @c CPBarButton
+ */
+typedef NS_ENUM(NSUInteger, CPBarButtonType) {
+    CPBarButtonTypeText,
+    CPBarButtonTypeImage,
+    // TODO: System bar button types?
+} API_AVAILABLE(ios(12.0)) API_UNAVAILABLE(macos, watchos, tvos);
+
+/**
+ A button for placement in a navigation bar.
+ */
+API_AVAILABLE(ios(12.0)) API_UNAVAILABLE(macos, watchos, tvos)
+@interface CPBarButton : NSObject <NSSecureCoding>
+
++ (instancetype)new NS_UNAVAILABLE;
+- (instancetype)init NS_UNAVAILABLE;
+
+/**
+ Initialize a new bar button of the specified type.
+
+ @param type The button type. See @c CPBarButtonType for the possible values.
+ @param handler A block to execute when the user selects the button. The block has no return value and takes the selected button as its only parameter.
+ */
+- (instancetype)initWithType:(CPBarButtonType)type handler:(void (^ _Nullable)(CPBarButton *barButton))handler NS_DESIGNATED_INITIALIZER;
+
+/**
+ A Boolean value indicating whether the button is enabled.
+
+ @discussion Set the value of this property to @c YES to enable the button or @c NO to disable it. The default value of this property is @c YES.
+ */
+@property (nonatomic, assign, getter=isEnabled) BOOL enabled;
+
+/**
+ The button type.
+
+ @discussion See @c CPBarButtonType for the possible values.
+ */
+@property (nonatomic, readonly, assign) CPBarButtonType buttonType;
+
+/**
+ The image displayed on the button.
+
+ @discussion Animated images are not supported. If an animated image is assigned, only the first image will be used.
+
+ @note The setter has no effect unless the button is of type @c CPBarButtonTypeImage
+ */
+@property (nullable, nonatomic, strong) UIImage *image;
+
+/**
+ The title displayed on the button.
+
+ @note The setter has no effect unless the button is of type @c CPBarButtonTypeText
+ */
+@property (nullable, nonatomic, copy) NSString *title;
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPBarButtonProviding.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPBarButtonProviding.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPBarButtonProviding.h	1969-12-31 16:00:00.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPBarButtonProviding.h	2018-05-31 01:40:21.000000000 -0700
@@ -0,0 +1,34 @@
+//
+//  CPBarButtonProviding.h
+//  CarPlay
+//
+//  Copyright © 2018 Apple Inc. All rights reserved.
+//
+
+#import <CarPlay/CPBarButton.h>
+#import <Foundation/Foundation.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+API_AVAILABLE(ios(12.0)) API_UNAVAILABLE(macos, watchos, tvos)
+@protocol CPBarButtonProviding <NSObject>
+
+/**
+ An array of bar buttons to be displayed on the leading side of the navigation bar.
+
+ @note The navigation bar may display a maximum of 2 buttons in the leading space.
+ Setting more than 2 buttons to this property will only display the first 2 buttons.
+ */
+@property (nonatomic, strong) NSArray<CPBarButton *> *leadingNavigationBarButtons;
+
+/**
+ An array of bar buttons to be displayed on the trailing side of the navigation bar.
+
+ @note The navigation bar may display a maximum of 2 buttons in the trailing space.
+ Setting more than 2 buttons to this property will only display the first 2 buttons.
+ */
+@property (nonatomic, strong) NSArray<CPBarButton *> *trailingNavigationBarButtons;
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPGridButton.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPGridButton.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPGridButton.h	1969-12-31 16:00:00.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPGridButton.h	2018-05-31 01:40:21.000000000 -0700
@@ -0,0 +1,52 @@
+//
+//  CPGridButton.h
+//  CarPlay
+//
+//  Copyright © 2018 Apple Inc. All rights reserved.
+//
+
+#import <UIKit/UIKit.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+API_AVAILABLE(ios(12.0)) API_UNAVAILABLE(macos, watchos, tvos)
+@interface CPGridButton : NSObject <NSSecureCoding>
+
++ (instancetype)new NS_UNAVAILABLE;
+- (instancetype)init NS_UNAVAILABLE;
+
+/**
+ Initialize a button with a title and image.
+
+ @param titleVariants An array of title variants for this button, arranged from most to least preferred. You must provide at least one title.
+ @param image The image displayed on the button. It must be non-nil for the button to be displayed.
+ @param handler A block to execute when the user selects the button. The block has no return value and takes the selected button as its only parameter.
+
+ The image must be non-nil and the title must be a non-zero length string for the button to be displayed.
+ */
+- (instancetype)initWithTitleVariants:(NSArray <NSString *> *)titleVariants image:(UIImage *)image handler:(void (^ _Nullable)(CPGridButton *barButton))handler NS_DESIGNATED_INITIALIZER;
+
+/**
+ A Boolean value indicating whether the button is enabled.
+
+ @discussion Set the value of this property to @c YES to enable the button or @c NO to disable it. The default value of this property is @c YES.
+ */
+@property (nonatomic, assign, getter=isEnabled) BOOL enabled;
+
+/**
+ The image displayed on the button.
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
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPGridTemplate.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPGridTemplate.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPGridTemplate.h	1969-12-31 16:00:00.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPGridTemplate.h	2018-05-31 01:40:21.000000000 -0700
@@ -0,0 +1,38 @@
+//
+//  CPGridTemplate.h
+//  CarPlay
+//
+//  Copyright © 2018 Apple Inc. All rights reserved.
+//
+
+#import <CarPlay/CPBarButtonProviding.h>
+#import <CarPlay/CPGridButton.h>
+#import <CarPlay/CPTemplate.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+API_AVAILABLE(ios(12.0)) API_UNAVAILABLE(macos, watchos, tvos)
+@interface CPGridTemplate : CPTemplate <CPBarButtonProviding>
+
+/**
+ Initialize a grid template with an array of @c CPGridButton and a title.
+ @note A grid template will only display the first 8 buttons in the provided gridButtons array.
+ A grid template presenting more than 4 buttons will balance the buttons between 2 rows.
+ */
+- (instancetype)initWithTitle:(nullable NSString *)title gridButtons:(NSArray <CPGridButton *> *)gridButtons;
+- (instancetype)init NS_UNAVAILABLE;
++ (instancetype)new NS_UNAVAILABLE;
+
+/**
+ Array of grid buttons displayed on the template
+ */
+@property (nonatomic, readonly) NSArray <CPGridButton *> *gridButtons;
+
+/**
+ Title shown in template's navigation bar
+ */
+@property (nonatomic, readonly) NSString *title;
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPInterfaceController.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPInterfaceController.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPInterfaceController.h	1969-12-31 16:00:00.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPInterfaceController.h	2018-05-31 01:40:21.000000000 -0700
@@ -0,0 +1,157 @@
+//
+//  CPInterfaceController.h
+//  CarPlay
+//
+//  Copyright © 2018 Apple Inc. All rights reserved.
+//
+
+#import <CarPlay/CPAlert.h>
+#import <CarPlay/CPTemplate.h>
+#import <UIKit/UIKit.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+@class CPManeuver, CPNavigationAlert;
+@protocol CPInterfaceControllerDelegate;
+
+API_AVAILABLE(ios(12.0)) API_UNAVAILABLE(macos, watchos, tvos)
+@interface CPInterfaceController : NSObject
+
+- (instancetype)init NS_UNAVAILABLE;
++ (instancetype)new NS_UNAVAILABLE;
+
+/**
+ The delegate for this interface controller.
+ */
+@property (nonatomic, weak) id<CPInterfaceControllerDelegate> delegate;
+
+#pragma mark - Templates
+
+/**
+ Set the root template. If no existing templates exist in the template navigation hierarchy, the animated flag will be ignored.
+ If there is an existing template navigation hierarchy, the existing stack will be replaced by the new root template.
+ */
+- (void)setRootTemplate:(__kindof CPTemplate *)rootTemplate animated:(BOOL)animated;
+
+/**
+ Push a new template onto the template navigation hierarchy, showing it immediately.
+ */
+- (void)pushTemplate:(__kindof CPTemplate *)templateToPush animated:(BOOL)animated;
+
+/**
+ Pop back a single level in the template navigation hierarchy.
+ */
+- (void)popTemplateAnimated:(BOOL)animated;
+
+/**
+ Pop back to the first template in the template navigation hierarchy.
+ */
+- (void)popToRootTemplateAnimated:(BOOL)animated;
+
+/**
+ Pop back to a specified template.
+ 
+ targetTemplate must exist in the current template navigation hierarchy.
+ */
+- (void)popToTemplate:(__kindof CPTemplate *)targetTemplate animated:(BOOL)animated;
+
+/**
+ Returns the root template.
+ */
+@property (nonatomic, readonly) __kindof CPTemplate *rootTemplate;
+
+/**
+ The top template in the navigation hierarchy.
+
+ @warning Reading this property will synchronously perform an IPC call to retrieve the current top-most template.
+ */
+@property (nullable, nonatomic, readonly, strong) CPTemplate *topTemplate;
+
+/**
+ The current stack of templates in the navigation hierarchy.
+
+ @warning Reading this property will synchronously perform an IPC call to retrieve the current stack of templates.
+ */
+@property (nonatomic, readonly, strong) NSArray<CPTemplate *> *templates;
+
+#pragma mark - Alerts
+
+/**
+ Display a modal alert. The alert requires the user to select a button before continuing.
+ 
+ @note Only one alert may be presented at a time. To present subsequent alerts, you
+ must manually dismiss the current alert.
+
+ @warning The alert must have at least one button/action or it will not be displayed.
+ */
+- (void)presentAlert:(CPAlert *)alert;
+
+/**
+ Dismiss any currently-visible @c CPAlert, optionally animating the dismissal.
+
+ @note If there is no currently-presented @c CPAlert, then this method has no effect.
+ */
+- (void)dismissAlertAnimated:(BOOL)animated;
+
+@end
+
+
+/**
+ */
+API_AVAILABLE(ios(12.0)) API_UNAVAILABLE(macos, watchos, tvos)
+@protocol CPInterfaceControllerDelegate <NSObject>
+
+@optional
+
+- (void)templateWillAppear:(CPTemplate *)aTemplate animated:(BOOL)animated;
+- (void)templateDidAppear:(CPTemplate *)aTemplate animated:(BOOL)animated;
+- (void)templateWillDisappear:(CPTemplate *)aTemplate animated:(BOOL)animated;
+- (void)templateDidDisappear:(CPTemplate *)aTemplate animated:(BOOL)animated;
+
+@end
+
+
+/**
+ A set of methods that are called by the @c UIApplication singleton in response to CarPlay lifecycle events.
+
+ @discussion This must be implemented by the same object that serves as your application's delegate object.
+ */
+API_AVAILABLE(ios(12.0)) API_UNAVAILABLE(macos, watchos, tvos)
+@protocol CPApplicationDelegate <UIApplicationDelegate>
+
+@required
+
+/**
+ The CarPlay screen has connected and is ready to present content.
+
+ @discussion When this method is invoked, you should create your view controller and assign it to the
+ @c rootViewController property of this window.
+
+ @note It is the responsibility of the delegate to maintain a reference to the interface controller beyond the scope of this method.
+ */
+- (void)application:(UIApplication *)application didConnectCarInterfaceController:(CPInterfaceController *)interfaceController toWindow:(UIWindow *)window;
+
+/**
+ The CarPlay screen has disconnected.
+ */
+- (void)application:(UIApplication *)application didDisconnectCarInterfaceController:(CPInterfaceController *)interfaceController fromWindow:(UIWindow *)window;
+
+@optional
+
+/**
+ If your application posts a @c CPNavigationAlert while backgrounded, a notification banner may be presented to the user.
+ If the user taps on that banner, your application will launch on the car screen and this method will be called
+ with the alert the user tapped.
+ */
+- (void)application:(UIApplication *)application didSelectNavigationAlert:(CPNavigationAlert *)navigationAlert;
+
+/**
+ If your application posts a @c CPManeuver while backgrounded, a notification banner may be presented to the user.
+ If the user taps on that banner, your application will launch on the car screen and this method will be called
+ with the maneuver the user tapped.
+ */
+- (void)application:(UIApplication *)application didSelectManeuver:(CPManeuver *)maneuver;
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPListItem.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPListItem.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPListItem.h	1969-12-31 16:00:00.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPListItem.h	2018-05-31 01:40:21.000000000 -0700
@@ -0,0 +1,83 @@
+//
+//  CPListItem.h
+//  CarPlay
+//
+//  Copyright © 2018 Apple Inc. All rights reserved.
+//
+
+#import <Foundation/Foundation.h>
+#import <UIKit/UIKit.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+extern CGSize const CPMaximumListItemImageSize; // 44 x 44
+
+/**
+ @c CPListItem describes a single object appearing in a list template.
+ Each @c CPListItem is displayed in a single cell in the list.
+ */
+API_AVAILABLE(ios(12.0)) API_UNAVAILABLE(macos, watchos, tvos)
+@interface CPListItem : NSObject <NSSecureCoding>
+
+/**
+ Initialize a list item with text, detailtext, an image, and a disclosure indicator.
+
+ @note The maximum image size is 44 points by 44 points. If you supply a larger image,
+ it will be scaled down to this size.
+ */
+- (instancetype)initWithText:(nullable NSString *)text
+                  detailText:(nullable NSString *)detailText
+                       image:(nullable UIImage *)image
+    showsDisclosureIndicator:(BOOL)showsDisclosureIndicator;
+
+/**
+ Initialize a list item with text, detail text, and an image.
+
+ @note The maximum image size is 44 points by 44 points. If you supply a larger image,
+ it will be scaled down to this size.
+ */
+- (instancetype)initWithText:(nullable NSString *)text
+                  detailText:(nullable NSString *)detailText
+                       image:(nullable UIImage *)image;
+
+/**
+ Initialize a list item with text and detail text.
+ */
+- (instancetype)initWithText:(nullable NSString *)text
+                  detailText:(nullable NSString *)detailText;
+
+/**
+ The primary text shown in a cell displaying this list item.
+ */
+@property (nullable, nonatomic, readonly, copy) NSString *text;
+
+/**
+ Any extra text displayed below the primary text in a cell displaying this list item.
+ */
+@property (nullable, nonatomic, readonly, copy) NSString *detailText;
+
+/**
+ An image displayed on the leading side of a cell displaying this list item.
+
+ @discussion Animated images are not supported. If an animated image is assigned, only the first image will be used.
+
+ TODO: guidance for image dimensions
+ */
+@property (nullable, nonatomic, readonly, strong) UIImage *image;
+
+/**
+ If YES, a cell displaying this list item will render with a disclosure indicator
+ in the trailing side of the cell.
+
+ Defaults to NO.
+ */
+@property (nonatomic, readonly, assign) BOOL showsDisclosureIndicator;
+
+/**
+ Any custom user info related to this item.
+ */
+@property (nullable, nonatomic, strong) id userInfo;
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPListSection.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPListSection.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPListSection.h	1969-12-31 16:00:00.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPListSection.h	2018-05-31 01:40:21.000000000 -0700
@@ -0,0 +1,53 @@
+//
+//  CPListSection.h
+//  CarPlay
+//
+//  Copyright © 2018 Apple Inc. All rights reserved.
+//
+
+#import <CarPlay/CPListItem.h>
+#import <Foundation/Foundation.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+/**
+ @c CPListSection models a single section of items appearing in a @c CPListTemplate.
+ */
+API_AVAILABLE(ios(12.0)) API_UNAVAILABLE(macos, watchos, tvos)
+@interface CPListSection : NSObject <NSSecureCoding>
+
+/**
+ Create a section with a list of items and an optional header and identifier.
+ */
+- (instancetype)initWithItems:(NSArray<CPListItem *> *)items
+                       header:(nullable NSString *)header
+            sectionIndexTitle:(nullable NSString *)sectionIndexTitle;
+
+/**
+ Create a section by specifying a list of items.
+ */
+- (instancetype)initWithItems:(NSArray <CPListItem *> *)items;
+
+- (instancetype)init NS_UNAVAILABLE;
++ (instancetype)new NS_UNAVAILABLE;
+
+/**
+ * Optional string to use for a header in this section.
+ */
+@property (nullable, nonatomic, readonly, copy) NSString *header;
+
+/**
+ An optional section index title to use in a table displaying this section.
+ The system will enforce a maximum length of 1 for each section index title - in other words,
+ you must choose single-character section index titles.
+ */
+@property (nullable, nonatomic, readonly, copy) NSString *sectionIndexTitle;
+
+/**
+ Items appearing in this section.
+ */
+@property (nonatomic, readonly, copy) NSArray <CPListItem *> *items;
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPListTemplate.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPListTemplate.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPListTemplate.h	1969-12-31 16:00:00.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPListTemplate.h	2018-05-31 01:40:21.000000000 -0700
@@ -0,0 +1,71 @@
+//
+//  CPListTemplate.h
+//  CarPlay
+//
+//  Copyright © 2018 Apple Inc. All rights reserved.
+//
+
+#import <CarPlay/CPBarButtonProviding.h>
+#import <CarPlay/CPListItem.h>
+#import <CarPlay/CPListSection.h>
+#import <CarPlay/CPTemplate.h>
+#import <Foundation/Foundation.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+@protocol CPListTemplateDelegate;
+
+API_AVAILABLE(ios(12.0)) API_UNAVAILABLE(macos, watchos, tvos)
+@interface CPListTemplate : CPTemplate <CPBarButtonProviding>
+
+- (instancetype)init NS_UNAVAILABLE;
++ (instancetype)new NS_UNAVAILABLE;
+
+/**
+ Initialize a list template with one or more sections of items.
+ */
+- (instancetype)initWithSections:(NSArray <CPListSection *> *)sections;
+
+/**
+ The list template's delegate is informed of list selection events.
+ */
+@property (nullable, nonatomic, weak) id<CPListTemplateDelegate> delegate;
+
+/**
+ The sections displayed in this list.
+ */
+@property (nonatomic, readonly, copy) NSArray <CPListSection *> *sections;
+
+/**
+ Title shown in the navigation bar while this template is visible.
+ */
+@property (nullable, nonatomic, copy) NSString *title;
+
+/**
+ Update the list of sections displayed in this list template, reloading
+ the table view displaying this list.
+ */
+- (void)updateSections:(NSArray <CPListSection *> *)sections;
+
+@end
+
+API_AVAILABLE(ios(12.0)) API_UNAVAILABLE(macos, watchos, tvos)
+@protocol CPListTemplateDelegate <NSObject>
+
+/**
+ The user has selected an item in the list template.
+ 
+ Your app has an opportunity to perform any necessary operations to prepare for completing
+ this item selection. The list template will display a spinner after a short delay.
+ 
+ You must call the completion block after your app has finished loading and updated its UI.
+ 
+ @param listTemplate The list template containing this item
+ @param item The item selected by the user
+ @param completionHandler A completion block you must call after you have updated your UI.
+ */
+- (void)listTemplate:(CPListTemplate *)listTemplate didSelectListItem:(CPListItem *)item completionHandler:(void (^)(void))completionHandler;
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPManeuver.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPManeuver.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPManeuver.h	1969-12-31 16:00:00.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPManeuver.h	2018-05-31 01:40:22.000000000 -0700
@@ -0,0 +1,42 @@
+//
+//  CPManeuver.h
+//  CarPlay
+//
+//  Copyright © 2018 Apple Inc. All rights reserved.
+//
+
+#import <Foundation/Foundation.h>
+#import <UIKit/UIKit.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+/**
+ @c CPManeuver describes a navigation instruction.
+ */
+API_AVAILABLE(ios(12.0)) API_UNAVAILABLE(macos, watchos, tvos)
+@interface CPManeuver : NSObject <NSCopying, NSSecureCoding>
+
+/**
+ The symbol is an image representing the maneuver.
+ */
+@property (nullable, nonatomic, strong) UIImage *symbol;
+
+/**
+ instructionVariants is an array of @c NSString representing the instruction for this maneuver, arranged from most to least preferred. You must provide at least one variant.
+ The variant strings should be provided as localized, displayable content.
+ */
+@property (nonatomic, copy) NSArray<NSString *> *instructionVariants;
+
+/**
+ distanceFromPreviousManeuver represents the distance from the active maneuver. Used when providing a secondary maneuver to @c CPNavigationSession.
+ */
+@property (nullable, nonatomic, copy) NSMeasurement<NSUnitLength *> *distanceFromPreviousManeuver;
+
+/**
+ Any custom user info related to this maneuver.
+ */
+@property (nullable, nonatomic, strong) id userInfo;
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPMapButton.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPMapButton.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPMapButton.h	1969-12-31 16:00:00.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPMapButton.h	2018-05-31 01:40:22.000000000 -0700
@@ -0,0 +1,54 @@
+//
+//  CPMapButton.h
+//  CarPlay
+//
+//  Copyright © 2018 Apple Inc. All rights reserved.
+//
+
+#import <UIKit/UIKit.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+API_AVAILABLE(ios(12.0)) API_UNAVAILABLE(macos, watchos, tvos)
+@interface CPMapButton : NSObject <NSSecureCoding>
+
+/**
+ Initializes a new map button.
+
+ @param handler A block to execute when the user selects the button. The block has no return value and takes the selected button as its only parameter.
+ */
+- (instancetype)initWithHandler:(void (^ _Nullable)(CPMapButton *mapButton))handler NS_DESIGNATED_INITIALIZER;
+
+/**
+ A Boolean value indicating whether the button is enabled.
+
+ @discussion Set the value of this property to @c YES to enable the button or @c NO to disable it. The default value of this property is @c YES.
+ */
+@property (nonatomic, assign, getter=isEnabled) BOOL enabled;
+
+/**
+ A Boolean value indicating whether the button is hidden.
+
+ @discussion Setting the value of this property to @c YES hides the button and setting it to @c NO shows it. The default value is @c NO.
+ */
+@property (nonatomic, assign, getter=isHidden) BOOL hidden;
+
+/**
+ The image displayed on the button.
+
+ @discussion Animated images are not supported. If an animated image is assigned, only the first image will be used.
+ */
+@property (nullable, nonatomic, strong) UIImage *image;
+
+/**
+ The image displayed on the button when focused.
+
+ @discussion The button will automatically create a focused image using the alpha values from the source image.
+
+ @note If unspecified, the button will use the default @c image
+ */
+@property (nullable, nonatomic, strong) UIImage *focusedImage;
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPMapTemplate.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPMapTemplate.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPMapTemplate.h	1969-12-31 16:00:00.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPMapTemplate.h	2018-05-31 01:40:22.000000000 -0700
@@ -0,0 +1,220 @@
+//
+//  CPMapTemplate.h
+//  CarPlay
+//
+//  Copyright © 2018 Apple Inc. All rights reserved.
+//
+
+
+#import <CarPlay/CPBarButtonProviding.h>
+#import <CarPlay/CPMapButton.h>
+#import <CarPlay/CPNavigationAlert.h>
+#import <CarPlay/CPNavigationSession.h>
+#import <CarPlay/CPTemplate.h>
+#import <CarPlay/CPTrip.h>
+#import <Foundation/Foundation.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+typedef NS_OPTIONS(NSUInteger, CPPanDirection) {
+    CPPanDirectionNone = 0,
+    CPPanDirectionLeft = 1 << 0,
+    CPPanDirectionRight = 1 << 1,
+    CPPanDirectionUp = 1 << 2,
+    CPPanDirectionDown = 1 << 3,
+} API_AVAILABLE(ios(12.0)) API_UNAVAILABLE(macos, watchos, tvos);
+
+@protocol CPMapTemplateDelegate;
+
+API_AVAILABLE(ios(12.0)) API_UNAVAILABLE(macos, watchos, tvos)
+@interface CPMapTemplate : CPTemplate <CPBarButtonProviding>
+
+/**
+ An array of bar buttons to be displayed on the trailing bottom corner of the map template.
+ @note The map template may display a maximum of 3 buttons. Setting more than 3 buttons to this
+ property will only display the first 3 buttons.
+ */
+@property (nonatomic, strong) NSArray<CPMapButton *> *mapButtons;
+
+/**
+ * Display a preview for a trip. Used to provide an overview for the upcoming trip or can show multiple trip options,
+ * such as for search results. Trip previews can appear over an active navigation session.
+ */
+- (void)showTripPreviews:(NSArray<CPTrip *> *)tripPreviews;
+
+/**
+ * Stop displaying any currently shown trip previews.
+ */
+- (void)hideTripPreviews;
+
+/**
+ * Updates the arrival time, time remaining and distance remaining estimates for a trip preview or actively navigating trip.
+ */
+- (void)updateTravelEstimates:(CPTravelEstimates *)estimates forTrip:(CPTrip *)trip;
+
+/**
+ * Begins guidance for a trip.
+ @return CPNavigationSession maintain a reference to the navigation session to perform guidance updates
+ */
+- (CPNavigationSession *)startNavigationSessionForTrip:(CPTrip *)trip;
+
+/**
+ Automatically shows and hides the navigation bar. Defaults to YES.
+ */
+@property (nonatomic, assign) BOOL automaticallyHidesNavigationBar;
+
+/**
+ Hides the map buttons when hiding the navigation bar. Defaults to YES.
+ */
+@property (nonatomic, assign) BOOL hidesButtonsWithNavigationBar;
+
+@property (nullable, nonatomic, weak) id<CPMapTemplateDelegate> mapDelegate;
+
+
+#pragma mark - Panning
+
+/**
+ Shows the panning interface on the map interface if not already visible.
+ @note when showing the panning interface, all mapButtons will be hidden by the system.
+ The system will not provide a button to dismiss the UI. You are required to provide
+ a button in the map template navigation bar that will dismiss the panning interface.
+ */
+- (void)showPanningInterfaceAnimated:(BOOL)animated;
+
+/**
+ Dismisses the panning interface on the map interface if it is visible.
+ @note When dismissing the panning interface, mapButtons previously hidden by the system will no longer be hidden.
+ */
+- (void)dismissPanningInterfaceAnimated:(BOOL)animated;
+
+#pragma mark - Navigation Alerts
+
+/**
+ The currently-visible navigation alert, if any.
+ */
+@property (nullable, nonatomic, readonly, strong) CPNavigationAlert *currentNavigationAlert;
+
+/**
+ Display a navigation alert on this map template. Your @c CPMapTemplateDelegate will be notified
+ of navigation alert lifecycle events.
+
+ @param navigationAlert The navigation alert to display.
+ @param animated YES to animate the presentation of this alert, or NO to display it immediately.
+
+ @warning If a navigation alert is already visible, this method has no effect.
+ You must dismiss the currently-visible navigation alert before presenting a new alert.
+ */
+- (void)presentNavigationAlert:(CPNavigationAlert *)navigationAlert animated:(BOOL)animated;
+
+/**
+ Dismiss the currently-visible navigation alert on this map template.
+
+ @param animated Whether the dismissal should be animated (YES) or not (NO).
+ @param completion A block invoked after the alert has been dismissed. The BOOL argument
+ in the completion block indicates whether any visible alert was dismissed (YES) or
+ if no action was taken because there was no alert to dismiss (NO).
+ */
+- (void)dismissNavigationAlertAnimated:(BOOL)animated completion:(void (^)(BOOL))completion;
+
+@end
+
+API_AVAILABLE(ios(12.0)) API_UNAVAILABLE(macos, watchos, tvos)
+@protocol CPMapTemplateDelegate <NSObject>
+@optional
+
+#pragma mark - Notification Policy
+/**
+ Determines if the maneuver should be presented as a notification when the app is in the background.
+ @return YES if the maneuver should appear as a notification, otherwise NO
+ */
+- (BOOL)mapTemplate:(CPMapTemplate *)mapTemplate shouldShowNotificationForManeuver:(CPManeuver *)maneuver;
+
+/**
+ Determines if the updated distance remaining for the maneuver should be presented as a notification when the app is in the background.
+  @return YES if the updated estimates should appear in the notification, otherwise NO
+ */
+- (BOOL)mapTemplate:(CPMapTemplate *)mapTemplate shouldUpdateNotificationForManeuver:(CPManeuver *)maneuver withTravelEstimates:(CPTravelEstimates *)travelEstimates;
+
+/**
+ Determines if the navigation alert should be presented as a notification when the app is in the background.
+  @return YES if the alert should appear as a notification, otherwise NO
+ */
+- (BOOL)mapTemplate:(CPMapTemplate *)mapTemplate shouldShowNotificationForNavigationAlert:(CPNavigationAlert *)navigationAlert;
+
+#pragma mark - Panning
+/**
+ This will be called when the pan interface appears on the map interface.
+ */
+- (void)mapTemplateDidShowPanningInterface:(CPMapTemplate *)mapTemplate;
+
+/**
+ This will be called when the pan interface will disappear on the map interface.
+ */
+- (void)mapTemplateWillDismissPanningInterface:(CPMapTemplate *)mapTemplate;
+
+/**
+ This will be called when the pan interface disappears on the map interface.
+ */
+- (void)mapTemplateDidDismissPanningInterface:(CPMapTemplate *)mapTemplate;
+
+/**
+ Called when a pan button is pressed/selected for an extended duration.
+ */
+- (void)mapTemplate:(CPMapTemplate *)mapTemplate panBeganWithDirection:(CPPanDirection)direction;
+
+/**
+ Called when a pan button is released after an extended duration.
+ */
+- (void)mapTemplate:(CPMapTemplate *)mapTemplate panEndedWithDirection:(CPPanDirection)direction;
+
+/**
+ Called when a pan button is pressed/selected momentarily.
+ */
+- (void)mapTemplate:(CPMapTemplate *)mapTemplate panWithDirection:(CPPanDirection)direction;
+
+
+#pragma mark - Alerts
+
+/**
+ Called when the map interface is about to display a navigation alert.
+ */
+- (void)mapTemplate:(CPMapTemplate *)mapTemplate willShowNavigationAlert:(CPNavigationAlert *)navigationAlert;
+
+/**
+ Called when the map interface has displayed a navigation alert.
+
+ To take action in response to button presses on the navigation alert, see -[CPAlertAction handler].
+ */
+- (void)mapTemplate:(CPMapTemplate *)mapTemplate didShowNavigationAlert:(CPNavigationAlert *)navigationAlert;
+
+/**
+ Called when the map interface is preparing to dismiss a navigation alert.
+ */
+- (void)mapTemplate:(CPMapTemplate *)mapTemplate willDismissNavigationAlert:(CPNavigationAlert *)navigationAlert dismissalContext:(CPNavigationAlertDismissalContext)dismissalContext;
+
+/**
+ Called when the map interface has completed dismissal of a navigation alert.
+ */
+- (void)mapTemplate:(CPMapTemplate *)mapTemplate didDismissNavigationAlert:(CPNavigationAlert *)navigationAlert dismissalContext:(CPNavigationAlertDismissalContext)dismissalContext;
+
+
+#pragma mark - Trips
+
+/**
+ Called when the user has selected a route choice to preview.
+ */
+- (void)mapTemplate:(CPMapTemplate *)mapTemplate selectedPreviewForTrip:(CPTrip *)trip usingRouteChoice:(CPRouteChoice *)routeChoice;
+
+/**
+ Called when the user has selected a route choice to navigate.
+ */
+- (void)mapTemplate:(CPMapTemplate *)mapTemplate startedTrip:(CPTrip *)trip usingRouteChoice:(CPRouteChoice *)routeChoice;
+
+/**
+ Called when navigation has been canceled by the system.
+ */
+- (void)mapTemplateDidCancelNavigation:(CPMapTemplate *)mapTemplate;
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPNavigationAlert.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPNavigationAlert.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPNavigationAlert.h	1969-12-31 16:00:00.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPNavigationAlert.h	2018-05-31 01:40:22.000000000 -0700
@@ -0,0 +1,87 @@
+//
+//  CPNavigationAlert.h
+//  CarPlay
+//
+//  Copyright © 2018 Apple Inc. All rights reserved.
+//
+
+#import <CarPlay/CPAlertAction.h>
+#import <Foundation/Foundation.h>
+#import <UIKit/UIKit.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+API_AVAILABLE(ios(12.0)) API_UNAVAILABLE(macos, watchos, tvos)
+typedef NS_ENUM(NSUInteger, CPNavigationAlertPriority) {
+    CPNavigationAlertPriorityDefault = 0, // An alert with default priority.
+    CPNavigationAlertPriorityHigh,        // A high-priority alert will display as a banner if your app is backgrounded.
+};
+
+/**
+ Reasons why your navigation alert was dismissed.
+ */
+API_AVAILABLE(ios(12.0)) API_UNAVAILABLE(macos, watchos, tvos)
+typedef NS_ENUM(NSUInteger, CPNavigationAlertDismissalContext) {
+    CPNavigationAlertDismissalContextTimeout = 0,    // The banner was visible long enough to reach its timeout.
+    CPNavigationAlertDismissalContextUserDismissed,  // The banner was dismissed in response to a user button press.
+    CPNavigationAlertDismissalContextSystemDismissed // The banner was dismissed because of a request by the app.
+};
+
+/**
+ Your @c CPNavigationAlert may specify a duration for which the alert will be visible onscreen,
+ or 0 for an alert that is visible indefinitely.
+
+ For non-indefinite alerts, this is the minimum duration the alert will be visible.
+ */
+static NSTimeInterval const CPNavigationAlertMinimumDuration = 10;
+
+/**
+ @c CPNavigationAlert is a banner alert that can display map or navigation-related information to the user.
+
+ If the app is backgrounded, a navigation alert with a high priority will display as a banner.
+*/
+API_AVAILABLE(ios(12.0)) API_UNAVAILABLE(macos, watchos, tvos)
+@interface CPNavigationAlert : NSObject <NSSecureCoding>
+
+/**
+ Fully specify a @c CPNavigationAlert with a title, image, priority, primary and secondary action,
+ and duration.
+
+ @param titleVariants An array of titles. The system will select a title that fits in the available space. The variant strings should be provided as localized, displayable content.
+
+ @param subtitleVariants An array of subtitles. The system will select a subtitle that fits in the available space. The variant strings should be provided as localized, displayable content.
+
+ @param image An optional image to display in this navigation alert. Animated images are not supported.
+ If an animated image is provided, only the first image will be used.
+
+ @param priority The priority for this navigation alert. A high-priority alert will display
+ a banner if it is presented while your app is backgrounded.
+
+ @param primaryAction The alert must include at least one action button.
+
+ @param secondaryAction An optional secondary button to display on the trailing edge of this alert.
+
+ @param duration The duration for which this alert should be visible. Specify 0 for an alert
+ that displays indefinitely.
+
+ @return an initialized @c CPNavigationAlert.
+ */
+- (instancetype)initWithTitleVariants:(NSArray <NSString *> *)titleVariants
+                     subtitleVariants:(nullable NSArray <NSString *> *)subtitleVariants
+                                image:(nullable UIImage *)image
+                             priority:(CPNavigationAlertPriority)priority
+                        primaryAction:(CPAlertAction *)primaryAction
+                      secondaryAction:(nullable CPAlertAction *)secondaryAction
+                             duration:(NSTimeInterval)duration;
+
+@property (nonatomic, readonly) CPNavigationAlertPriority alertPriority;
+@property (nonatomic, readonly, copy) NSArray <NSString *> *titleVariants;
+@property (nonatomic, readonly, copy) NSArray <NSString *> *subtitleVariants;
+@property (nullable, nonatomic, readonly, copy) UIImage *image;
+@property (nonatomic, readonly, strong) CPAlertAction *primaryAction;
+@property (nullable, nonatomic, readonly, strong) CPAlertAction *secondaryAction;
+@property (nonatomic, readonly) NSTimeInterval duration;
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPNavigationSession.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPNavigationSession.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPNavigationSession.h	1969-12-31 16:00:00.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPNavigationSession.h	2018-05-31 01:40:22.000000000 -0700
@@ -0,0 +1,99 @@
+//
+//  CPNavigationSession.h
+//  CarPlay
+//
+//  Copyright © 2018 Apple Inc. All rights reserved.
+//
+
+#import <CarPlay/CPManeuver.h>
+#import <CarPlay/CPTrip.h>
+#import <Foundation/Foundation.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+/**
+ @c CPTravelEstimates describes the time and distance remaining for the active navigation session.
+ */
+API_AVAILABLE(ios(12.0)) API_UNAVAILABLE(macos, watchos, tvos)
+@interface CPTravelEstimates : NSObject <NSSecureCoding>
+
+/**
+ Initialize a @c CPTravelEstimates with distance and time remaining.
+ */
+- (instancetype)initWithDistanceRemaining:(NSMeasurement<NSUnitLength *> *)distance timeRemaining:(NSTimeInterval)time NS_DESIGNATED_INITIALIZER;
+
+- (instancetype)init NS_UNAVAILABLE;
++ (instancetype)new NS_UNAVAILABLE;
+
+/**
+ Distance remaining.
+ */
+@property (nonatomic, readonly, copy) NSMeasurement<NSUnitLength *> *distanceRemaining;
+
+/**
+ Time remaining.
+ */
+@property (nonatomic, readonly, assign) NSTimeInterval timeRemaining;
+
+@end
+
+
+API_AVAILABLE(ios(12.0)) API_UNAVAILABLE(macos, watchos, tvos)
+typedef NS_ENUM(NSUInteger, CPTripPauseReason) {
+    CPTripPauseReasonArrived          = 1,
+    CPTripPauseReasonLoading          = 2,
+    CPTripPauseReasonLocating         = 3,
+    CPTripPauseReasonRerouting        = 4,
+    CPTripPauseReasonProceedToRoute   = 5,
+};
+
+/**
+ @c CPNavigationSession represents the active navigation session. A @c CPNavigationSession will be created for you
+ when calling startNavigationSessionForTrip: on @c CYMapTemplate
+ */
+API_AVAILABLE(ios(12.0)) API_UNAVAILABLE(macos, watchos, tvos)
+@interface CPNavigationSession : NSObject
+
+- (instancetype)init NS_UNAVAILABLE;
++ (instancetype)new NS_UNAVAILABLE;
+
+/**
+ Pause the current trip.
+ 
+ @param reason The reason navigation was paused.
+ */
+- (void)pauseTripForReason:(CPTripPauseReason)reason;
+
+/**
+ Finish the trip.
+ */
+- (void)finishTrip;
+
+/**
+ Cancel the trip.
+ */
+- (void)cancelTrip;
+
+/**
+ The next maneuvers that should be performed to follow the current route.
+ Multiple maneuvers are displayed simultaneously, however the system may limit the number of maneuvers shown at the same time.
+ */
+@property (nonatomic, readwrite, copy) NSArray<CPManeuver *> *upcomingManeuvers;
+
+/**
+ The trip associated with this navigation session.
+ */
+@property (nonatomic, readonly, strong) CPTrip *trip;
+
+/**
+ Update the travel estimates for the active navigation session and maneuver.
+ 
+ @param estimates The updated travel estimates.
+ @param maneuver The maneuver pertaining to this update.
+ */
+- (void)updateTravelEstimates:(CPTravelEstimates *)estimates forManeuver:(CPManeuver *)maneuver;
+
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPSearchTemplate.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPSearchTemplate.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPSearchTemplate.h	1969-12-31 16:00:00.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPSearchTemplate.h	2018-05-31 01:40:22.000000000 -0700
@@ -0,0 +1,55 @@
+//
+//  CPSearchTemplate.h
+//  CarPlay
+//
+//  Copyright © 2018 Apple Inc. All rights reserved.
+//
+
+#import <CarPlay/CPListItem.h>
+#import <CarPlay/CPTemplate.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+@protocol CPSearchTemplateDelegate;
+
+
+API_AVAILABLE(ios(12.0)) API_UNAVAILABLE(macos, watchos, tvos)
+@interface CPSearchTemplate : CPTemplate
+
+@property (nullable, nonatomic, weak) id<CPSearchTemplateDelegate> delegate;
+
+@end
+
+API_AVAILABLE(ios(12.0)) API_UNAVAILABLE(macos, watchos, tvos)
+@protocol CPSearchTemplateDelegate <NSObject>
+
+/**
+ The user has entered characters in the search text field.
+ 
+ @param searchTemplate The search template in use by the user
+ @param searchText The search text entered by the user
+ @param completionHandler You must call the completionHandler with updated search results
+ */
+- (void)searchTemplate:(CPSearchTemplate *)searchTemplate updatedSearchText:(NSString *)searchText completionHandler:(void (^)(NSArray <CPListItem *> *searchResults))completionHandler;
+
+/**
+ The user has selected an item in the search result list.
+ 
+ @param searchTemplate The search template in use by the user
+ @param item The item selected by the user
+ @param completionHandler You must call the completionHandler when you have handled the row selection in the search result
+ */
+- (void)searchTemplate:(CPSearchTemplate *)searchTemplate selectedResult:(CPListItem *)item completionHandler:(void (^)(void))completionHandler;
+
+@optional
+
+/**
+ The user has selected the keyboard's search button. Generally, you should push a @c CPListTemplate containing the current search results.
+
+ @param searchTemplate The search template in use by the user
+ */
+- (void)searchTemplateSearchButtonPressed:(CPSearchTemplate *)searchTemplate;
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPSessionConfiguration.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPSessionConfiguration.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPSessionConfiguration.h	1969-12-31 16:00:00.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPSessionConfiguration.h	2018-05-31 01:40:22.000000000 -0700
@@ -0,0 +1,41 @@
+//
+//  CPSessionConfiguration.h
+//  CarPlay
+//
+//  Copyright © 2018 Apple Inc. All rights reserved.
+//
+
+#import <Foundation/Foundation.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+API_AVAILABLE(ios(12.0)) API_UNAVAILABLE(macos, watchos, tvos)
+typedef NS_OPTIONS(NSUInteger, CPLimitableUserInterface) {
+    CPLimitableUserInterfaceKeyboard        = 1 << 0,
+    CPLimitableUserInterfaceLists           = 1 << 1,
+};
+
+@protocol CPSessionConfigurationDelegate;
+
+API_AVAILABLE(ios(12.0)) API_UNAVAILABLE(macos, watchos, tvos)
+@interface CPSessionConfiguration : NSObject
+
+- (instancetype)initWithDelegate:(id <CPSessionConfigurationDelegate>)delegate NS_DESIGNATED_INITIALIZER;
+- (instancetype)init NS_UNAVAILABLE;
++ (instancetype)new NS_UNAVAILABLE;
+
+// A bitmask of what type of user interfaces are limited
+@property (nonatomic, readonly) CPLimitableUserInterface limitedUserInterfaces;
+@property (nonatomic, weak) id<CPSessionConfigurationDelegate> delegate;
+
+@end
+
+API_AVAILABLE(ios(12.0)) API_UNAVAILABLE(macos, watchos, tvos)
+@protocol CPSessionConfigurationDelegate <NSObject>
+
+// This delegate is called whenever the types of limited user interfaces have changed.
+- (void)sessionConfiguration:(CPSessionConfiguration *)sessionConfiguration limitedUserInterfacesChanged:(CPLimitableUserInterface)limitedUserInterfaces;
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPTemplate.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPTemplate.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPTemplate.h	1969-12-31 16:00:00.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPTemplate.h	2018-05-31 01:40:22.000000000 -0700
@@ -0,0 +1,20 @@
+//
+//  CPTemplate.h
+//  CarPlay
+//
+//  Copyright © 2018 Apple Inc. All rights reserved.
+//
+
+#import <Foundation/Foundation.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+/**
+ Abstract superclass for a template object.
+ */
+API_AVAILABLE(ios(12.0)) API_UNAVAILABLE(macos, watchos, tvos)
+@interface CPTemplate : NSObject <NSSecureCoding>
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPTrip.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPTrip.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPTrip.h	1969-12-31 16:00:00.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPTrip.h	2018-05-31 01:40:22.000000000 -0700
@@ -0,0 +1,84 @@
+//
+//  CPTrip.h
+//  CarPlay
+//
+//  Copyright © 2018 Apple Inc. All rights reserved.
+//
+
+#import <Foundation/Foundation.h>
+#import <MapKit/MapKit.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+/**
+ @c CPRouteChoice describes a possible route for a @c CPTrip.
+ */
+API_AVAILABLE(ios(12.0)) API_UNAVAILABLE(macos, watchos, tvos)
+@interface CPRouteChoice : NSObject <NSCopying, NSSecureCoding>
+
+/**
+ Initialize a @c CPRouteChoice with summary variants and additional information variants.
+ The variant strings should be provided as localized, displayable content.
+ */
+- (instancetype)initWithSummaryVariants:(NSArray<NSString *> *)summaryVariants additionalInformationVariants:(NSArray<NSString *> *)additionalInformationVariants NS_DESIGNATED_INITIALIZER;
+
+- (instancetype)init NS_UNAVAILABLE;
++ (instancetype)new NS_UNAVAILABLE;
+
+/**
+ summaryVariants is an array of summary variants for this route choice, arranged from most to least preferred. You must provide at least one variant.
+ The system will select the first variant that fits the available space. The variant strings should be provided as localized, displayable content.
+ Example: "Via I-280 S"
+ */
+@property (nonatomic, readonly, copy) NSArray<NSString *> *summaryVariants;
+
+/**
+ additionalInformationVariants is an array of additional information variants for this route choice, arranged from most to least preferred. You must provide at least one variant.
+ The system will select the first variant that fits the available space. The variant strings should be provided as localized, displayable content.
+ Examples: "Fastest Route", "Avoids Tolls"
+ */
+@property (nullable, nonatomic, readonly, copy) NSArray<NSString *> *additionalInformationVariants;
+
+/**
+ Any custom user info related to this route choice.
+ */
+@property (nullable, nonatomic, strong) id userInfo;
+
+@end
+
+/**
+ @c CPTrip represents an origin and destination with route choices.
+ */
+API_AVAILABLE(ios(12.0)) API_UNAVAILABLE(macos, watchos, tvos)
+@interface CPTrip : NSObject <NSSecureCoding>
+
+/**
+ Initialize a @c CPTrip with an origin item, destination item, and route choices.
+ */
+- (instancetype)initWithOrigin:(MKMapItem *)origin destination:(MKMapItem *)destination routeChoices:(NSArray<CPRouteChoice *> *)routeChoices NS_DESIGNATED_INITIALIZER;
+- (instancetype)init NS_UNAVAILABLE;
++ (instancetype)new NS_UNAVAILABLE;
+
+/**
+ @c MKMapItem representing the origin for the trip.
+ */
+@property (nonatomic, readonly, strong) MKMapItem *origin;
+
+/**
+ @c MKMapItem representing the destination for the trip.
+ */
+@property (nonatomic, readonly, strong) MKMapItem *destination;
+
+/**
+ Array of @c CPRouteChoices for the trip.
+ */
+@property (nonatomic, readonly, copy) NSArray<CPRouteChoice *> *routeChoices;
+
+/**
+ Any custom user info related to this trip.
+ */
+@property (nullable, nonatomic, strong) id userInfo;
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPVoiceControlTemplate.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPVoiceControlTemplate.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPVoiceControlTemplate.h	1969-12-31 16:00:00.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPVoiceControlTemplate.h	2018-05-31 01:40:22.000000000 -0700
@@ -0,0 +1,32 @@
+//
+//  CPVoiceControlTemplate.h
+//  CarPlay
+//
+//  Copyright © 2018 Apple Inc. All rights reserved.
+//
+
+#import <CarPlay/CPTemplate.h>
+#import <UIKit/UIKit.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+API_AVAILABLE(ios(12.0)) API_UNAVAILABLE(macos, watchos, tvos)
+@interface CPVoiceControlTemplate : CPTemplate
+
+/**
+ Initialize a voice control template with a title.
+
+ @param titleVariants The title for this template. The variant strings should be provided as localized, displayable content.
+ @param animatedImage An image to be animated while this template is visible. The system
+ enforces a minimum cycle duration of 0.3 seconds and a maximum cycle duration of 5 seconds.
+ */
+- (instancetype)initWithTitleVariants:(NSArray <NSString *> *)titleVariants
+                        animatedImage:(UIImage *)animatedImage;
+
+@property (nullable, nonatomic, readonly, copy) NSArray <NSString *> *titleVariants;
+
+@property (nullable, nonatomic, readonly, strong) UIImage *animatedImage;
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CarPlay.apinotes /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CarPlay.apinotes
--- /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CarPlay.apinotes	1969-12-31 16:00:00.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CarPlay.apinotes	2018-05-22 19:34:58.000000000 -0700
@@ -0,0 +1,34 @@
+---
+Name: CarPlay
+Classes:
+- Name: CPMapTemplate
+  Methods:
+  - Selector: 'presentNavigationAlert:animated:'
+    SwiftName: 'present(navigationAlert:animated:)'
+    MethodKind: Instance
+
+  - Selector: 'updateTravelEstimates:forTrip:'
+    SwiftName: 'updateEstimates(_:for:)'
+    MethodKind: Instance
+
+- Name: CPNavigationSession
+  Methods:
+  - Selector: 'updateTravelEstimates:forManeuver:'
+    SwiftName: 'updateEstimates(_:for:)'
+    MethodKind: Instance
+
+Tags:
+- Name: CPAlertStyle
+  SwiftName: CPAlert.Style
+- Name: CPAlertActionStyle
+  SwiftName: CPAlertAction.Style
+- Name: CPBarButtonType
+  SwiftName: CPBarButton.Type
+- Name: CPPanDirection
+  SwiftName: CPMapTemplate.PanDirection
+- Name: CPNavigationAlertPriority
+  SwiftName: CPNavigationAlert.Priority
+- Name: CPNavigationAlertDismissalContext
+  SwiftName: CPNavigationAlert.DismissalContext
+- Name: CPTripPauseReason
+  SwiftName: CPNavigationSession.PauseReason
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CarPlay.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CarPlay.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CarPlay.h	1969-12-31 16:00:00.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CarPlay.h	2018-05-31 01:40:22.000000000 -0700
@@ -0,0 +1,29 @@
+//
+//  CarPlay.h
+//  CarPlay
+//
+//  Copyright © 2018 Apple Inc. All rights reserved.
+//
+
+#import <UIKit/UIKit.h>
+
+#import <CarPlay/CPAlert.h>
+#import <CarPlay/CPAlertAction.h>
+#import <CarPlay/CPBarButton.h>
+#import <CarPlay/CPBarButtonProviding.h>
+#import <CarPlay/CPGridButton.h>
+#import <CarPlay/CPGridTemplate.h>
+#import <CarPlay/CPInterfaceController.h>
+#import <CarPlay/CPListItem.h>
+#import <CarPlay/CPListSection.h>
+#import <CarPlay/CPListTemplate.h>
+#import <CarPlay/CPManeuver.h>
+#import <CarPlay/CPMapButton.h>
+#import <CarPlay/CPMapTemplate.h>
+#import <CarPlay/CPNavigationAlert.h>
+#import <CarPlay/CPNavigationSession.h>
+#import <CarPlay/CPSearchTemplate.h>
+#import <CarPlay/CPSessionConfiguration.h>
+#import <CarPlay/CPTemplate.h>
+#import <CarPlay/CPTrip.h>
+#import <CarPlay/CPVoiceControlTemplate.h>

```