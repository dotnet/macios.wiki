#CarPlay.framework
https://github.com/xamarin/xamarin-macios/pull/4396

``` diff
diff -ruN /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPActionSheetTemplate.h /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPActionSheetTemplate.h
--- /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPActionSheetTemplate.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPActionSheetTemplate.h	2018-06-29 10:30:34.000000000 -0400
@@ -0,0 +1,39 @@
+//
+//  CPActionSheetTemplate.h
+//  CarPlay
+//
+//  Copyright © 2018 Apple Inc. All rights reserved.
+//
+
+#import <CarPlay/CPAlertAction.h>
+#import <CarPlay/CPTemplate.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+/**
+ @c CPActionSheetTemplate represents an action sheet that must be dismissed with a button press
+ before the user may return to using the app.
+ */
+API_AVAILABLE(ios(12.0)) API_UNAVAILABLE(macos, watchos, tvos)
+@interface CPActionSheetTemplate : CPTemplate
+
+/**
+ Initialize a @c CPActionSheetTemplate with a title and/or message, and at least one action.
+
+ @param title The title of the action sheet.
+ @param message Descriptive message that provides more detail about the reason for the action sheet.
+ @param actions The actions for the action sheet.
+ */
+- (instancetype)initWithTitle:(nullable NSString *)title message:(nullable NSString *)message actions:(NSArray<CPAlertAction *> *)actions;
+
+- (instancetype)init NS_UNAVAILABLE;
++ (instancetype)new NS_UNAVAILABLE;
+
+@property (nonatomic, copy, readonly, nullable) NSString *title;
+@property (nonatomic, copy, readonly, nullable) NSString *message;
+
+@property (nonatomic, strong, readonly) NSArray<CPAlertAction *> *actions;
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPAlert.h /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPAlert.h
--- /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPAlert.h	2018-06-14 08:49:23.000000000 -0400
+++ /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPAlert.h	1969-12-31 19:00:00.000000000 -0500
@@ -1,54 +0,0 @@
-//
-//  CPAlert.h
-//  CarPlay
-//
-//  Copyright © 2018 Apple Inc. All rights reserved.
-//
-
-#import <CarPlay/CPAlertAction.h>
-#import <Foundation/Foundation.h>
-
-NS_ASSUME_NONNULL_BEGIN
-
-API_AVAILABLE(ios(12.0)) API_UNAVAILABLE(macos, watchos, tvos)
-typedef NS_ENUM(NSUInteger, CPAlertStyle) {
-    CPAlertStyleActionSheet = 0, // Alert is presented as a modal action sheet
-    CPAlertStyleFullScreen       // Alert is presented full-screen modally
-};
-
-/**
- @c CPAlert represents a modal alert that must be dismissed with a button press
- before the user may return to using the app.
- */
-API_AVAILABLE(ios(12.0)) API_UNAVAILABLE(macos, watchos, tvos)
-@interface CPAlert : NSObject <NSSecureCoding>
-
-/**
- Initialize a @c CPAlert by specifying a list of title variants, a presentation style, and at least one action.
-
- @param titleVariants a list of title variants
- @param message an optional message
- @param style the alert presentation style
- @param actions the alert actions
-
- @note @c CPAlertStyleActionSheet only supports a single title variant. Message is only supported by @c CPAlertStyleActionSheet.
- */
-- (instancetype)initWithTitleVariants:(NSArray<NSString *> *)titleVariants
-                              message:(nullable NSString *)message
-                                style:(CPAlertStyle)style
-                              actions:(NSArray <CPAlertAction *> *)actions;
-
-- (instancetype)init NS_UNAVAILABLE;
-+ (instancetype)new NS_UNAVAILABLE;
-
-@property (nonatomic, copy, readonly) NSArray<NSString *> *titleVariants;
-@property (nonatomic, copy, readonly, nullable) NSString *message;
-@property (nonatomic, readonly) CPAlertStyle style;
-
-#pragma mark - Actions
-
-@property (nonatomic, strong, readonly) NSArray <CPAlertAction *> *actions;
-
-@end
-
-NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPAlertAction.h /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPAlertAction.h
--- /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPAlertAction.h	2018-06-14 08:49:23.000000000 -0400
+++ /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPAlertAction.h	2018-06-29 10:30:34.000000000 -0400
@@ -9,17 +9,16 @@
 
 NS_ASSUME_NONNULL_BEGIN
 
-API_AVAILABLE(ios(12.0)) API_UNAVAILABLE(macos, watchos, tvos)
 typedef NS_ENUM(NSUInteger, CPAlertActionStyle) {
     CPAlertActionStyleDefault = 0, // A style that indicates a default action.
     CPAlertActionStyleCancel,     // A style that indicates the action will cancel and leave data unchanged.
     CPAlertActionStyleDestructive // A style that indicates the button might change or delete data.
-};
+} API_AVAILABLE(ios(12.0)) API_UNAVAILABLE(macos, watchos, tvos);
 
 /**
- @c CPAlertAction represents a single action that appears inside of a CPAlert.
+ @c CPAlertAction represents a single action that appears inside of a @c CPActionSheetTemplate or @c CPAlertTemplate.
 
- The style of the parent @c CPAlert and the style of the @c CPAlertAction will together
+ The style of the parent template and the style of the @c CPAlertAction will together
  determine the action's appearance.
 
  The action has a customizable title, style, and a block callback
diff -ruN /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPAlertTemplate.h /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPAlertTemplate.h
--- /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPAlertTemplate.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPAlertTemplate.h	2018-06-29 10:30:34.000000000 -0400
@@ -0,0 +1,42 @@
+//
+//  CPAlertTemplate.h
+//  CarPlay
+//
+//  Copyright © 2018 Apple Inc. All rights reserved.
+//
+
+#import <CarPlay/CPAlertAction.h>
+#import <CarPlay/CPTemplate.h>
+#import <Foundation/Foundation.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+/**
+ @c CPAlertTemplate represents a modal alert that must be dismissed with a button press
+ before the user may return to using the app.
+ */
+API_AVAILABLE(ios(12.0)) API_UNAVAILABLE(macos, watchos, tvos)
+@interface CPAlertTemplate : CPTemplate
+
+/**
+ Initialize a @c CPAlertTemplate by specifying a list of title variants and at least one action.
+
+ @param titleVariants a list of title variants
+ @param actions the alert actions
+
+ */
+- (instancetype)initWithTitleVariants:(NSArray<NSString *> *)titleVariants
+                              actions:(NSArray <CPAlertAction *> *)actions;
+
+- (instancetype)init NS_UNAVAILABLE;
++ (instancetype)new NS_UNAVAILABLE;
+
+@property (nonatomic, copy, readonly) NSArray<NSString *> *titleVariants;
+
+#pragma mark - Actions
+
+@property (nonatomic, strong, readonly) NSArray <CPAlertAction *> *actions;
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPBarButton.h /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPBarButton.h
--- /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPBarButton.h	2018-06-14 08:49:23.000000000 -0400
+++ /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPBarButton.h	2018-06-29 10:30:34.000000000 -0400
@@ -15,7 +15,6 @@
 typedef NS_ENUM(NSUInteger, CPBarButtonType) {
     CPBarButtonTypeText,
     CPBarButtonTypeImage,
-    // TODO: System bar button types?
 } API_AVAILABLE(ios(12.0)) API_UNAVAILABLE(macos, watchos, tvos);
 
 /**
diff -ruN /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPInterfaceController.h /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPInterfaceController.h
--- /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPInterfaceController.h	2018-06-14 08:49:23.000000000 -0400
+++ /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPInterfaceController.h	2018-06-29 10:30:35.000000000 -0400
@@ -5,7 +5,7 @@
 //  Copyright © 2018 Apple Inc. All rights reserved.
 //
 
-#import <CarPlay/CPAlert.h>
+#import <CarPlay/CPAlertTemplate.h>
 #import <CarPlay/CPTemplate.h>
 #import <CarPlay/CPMapContentWindow.h>
 #import <UIKit/UIKit.h>
@@ -57,42 +57,44 @@
 - (void)popToTemplate:(__kindof CPTemplate *)targetTemplate animated:(BOOL)animated;
 
 /**
- Returns the root template.
+ Present a template modally over the navigation hierarchy. Only one template may be presented at a time.
+
+ @note Supported template types: @c CPActionSheetTemplate, @c CPAlertTemplate, @c CPVoiceControlTemplate
  */
-@property (nonatomic, readonly) __kindof CPTemplate *rootTemplate;
+- (void)presentTemplate:(__kindof CPTemplate *)templateToPresent animated:(BOOL)animated;
 
 /**
- The top template in the navigation hierarchy.
+ Dismiss the current modally-presented template, optionally animating the dismissal.
 
- @warning Reading this property will synchronously perform an IPC call to retrieve the current top-most template.
+ @note If there is no current modally-presented template, this method will have no effect.
  */
-@property (nullable, nonatomic, readonly, strong) CPTemplate *topTemplate;
+- (void)dismissTemplateAnimated:(BOOL)animated;
 
 /**
- The current stack of templates in the navigation hierarchy.
+ The current modally-presented template.
 
- @warning Reading this property will synchronously perform an IPC call to retrieve the current stack of templates.
+ @warning Reading this property may synchronously perform an IPC call to retrieve the current presented template.
  */
-@property (nonatomic, readonly, strong) NSArray<CPTemplate *> *templates;
+@property (nonatomic, readonly, nullable) __kindof CPTemplate *presentedTemplate;
 
-#pragma mark - Alerts
+/**
+ Returns the root template.
+ */
+@property (nonatomic, readonly) __kindof CPTemplate *rootTemplate;
 
 /**
- Display a modal alert. The alert requires the user to select a button before continuing.
- 
- @note Only one alert may be presented at a time. To present subsequent alerts, you
- must manually dismiss the current alert.
+ The top template in the navigation hierarchy.
 
- @warning The alert must have at least one button/action or it will not be displayed.
+ @warning Reading this property may synchronously perform an IPC call to retrieve the current top-most template.
  */
-- (void)presentAlert:(CPAlert *)alert;
+@property (nullable, nonatomic, readonly, strong) CPTemplate *topTemplate;
 
 /**
- Dismiss any currently-visible @c CPAlert, optionally animating the dismissal.
+ The current stack of templates in the navigation hierarchy.
 
- @note If there is no currently-presented @c CPAlert, then this method has no effect.
+ @warning Reading this property may synchronously perform an IPC call to retrieve the current stack of templates.
  */
-- (void)dismissAlertAnimated:(BOOL)animated;
+@property (nonatomic, readonly, strong) NSArray<CPTemplate *> *templates;
 
 @end
 
diff -ruN /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPListItem.h /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPListItem.h
--- /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPListItem.h	2018-06-14 08:49:23.000000000 -0400
+++ /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPListItem.h	2018-06-29 10:30:35.000000000 -0400
@@ -60,8 +60,6 @@
  An image displayed on the leading side of a cell displaying this list item.
 
  @discussion Animated images are not supported. If an animated image is assigned, only the first image will be used.
-
- TODO: guidance for image dimensions
  */
 @property (nullable, nonatomic, readonly, strong) UIImage *image;
 
diff -ruN /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPMapContentWindow.h /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPMapContentWindow.h
--- /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPMapContentWindow.h	2018-06-14 08:49:23.000000000 -0400
+++ /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPMapContentWindow.h	2018-06-29 10:30:35.000000000 -0400
@@ -9,8 +9,15 @@
 
 NS_ASSUME_NONNULL_BEGIN
 
+/**
+ @c CPMapContentWindow is used to display mapping related content.
+ */
+API_AVAILABLE(ios(12.0)) API_UNAVAILABLE(macos, watchos, tvos)
 @interface CPMapContentWindow : UIWindow
 
+/**
+ @c mapButtonSafeAreaLayoutGuide can be used to layout content that appears above the map buttons presented on the map template.
+ */
 @property (nonatomic, readonly) UILayoutGuide *mapButtonSafeAreaLayoutGuide;
 
 @end
diff -ruN /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPMapTemplate.h /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPMapTemplate.h
--- /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPMapTemplate.h	2018-06-14 08:49:59.000000000 -0400
+++ /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPMapTemplate.h	2018-06-29 10:31:11.000000000 -0400
@@ -8,7 +8,6 @@
 
 #import <CarPlay/CPBarButtonProviding.h>
 #import <CarPlay/CPMapButton.h>
-#import <CarPlay/CPMapTemplateConfiguration.h>
 #import <CarPlay/CPNavigationAlert.h>
 #import <CarPlay/CPNavigationSession.h>
 #import <CarPlay/CPTemplate.h>
@@ -41,29 +40,49 @@
     CPTimeRemainingColorRed,
 } API_AVAILABLE(ios(12.0)) API_UNAVAILABLE(macos, watchos, tvos);
 
+typedef NS_ENUM(NSUInteger, CPTripEstimateStyle) {
+    CPTripEstimateStyleLight = 0,
+    CPTripEstimateStyleDark
+} API_AVAILABLE(ios(12.0)) API_UNAVAILABLE(macos, watchos, tvos);
+
 @protocol CPMapTemplateDelegate;
 
 API_AVAILABLE(ios(12.0)) API_UNAVAILABLE(macos, watchos, tvos)
 @interface CPMapTemplate : CPTemplate <CPBarButtonProviding>
 
-- (instancetype)initWithConfiguration:(nullable CPMapTemplateConfiguration *)configuration;
+/**
+ Background color to use when displaying guidance. The system will automatically determine if the provided
+ color meets contrast requirements. If the provided color does not meet contrast requirements, the system
+ default will be used. Font color will automatically be adjusted by the system to correspond with this color.
+ Alpha values will be ignored.
+ */
+@property (nonatomic, strong) UIColor *guidanceBackgroundColor;
 
-@property (nonatomic, readonly) CPMapTemplateConfiguration *configuration;
+/**
+ The style used to display trip estimates during active navigation. Default is CPTripEstimateStyleDark.
+ */
+@property (nonatomic, assign) CPTripEstimateStyle tripEstimateStyle;
 
 /**
  An array of bar buttons to be displayed on the trailing bottom corner of the map template.
- @note The map template may display a maximum of 3 buttons. Setting more than 3 buttons to this
- property will only display the first 3 buttons.
+ @note The map template may display a maximum of 4 buttons. Setting more than 4 buttons to this
+ property will only display the first 4 buttons.
  */
 @property (nonatomic, strong) NSArray<CPMapButton *> *mapButtons;
 
 /**
  * Display a preview for a trip. Used to provide an overview for the upcoming trip or can show multiple trip options,
- * such as for search results. Trip previews can appear over an active navigation session.
+ * such as for search results. Trip previews can appear over an active navigation session. Number of trips will be
+ * limited to 12.
  */
 - (void)showTripPreviews:(NSArray<CPTrip *> *)tripPreviews textConfiguration:(nullable CPTripPreviewTextConfiguration *)textConfiguration;
 
 /**
+ * Display the route choices for a single trip. Trip previews can appear over an active navigation session.
+ */
+- (void)showRouteChoicesPreviewForTrip:(CPTrip *)tripPreview textConfiguration:(nullable CPTripPreviewTextConfiguration *)textConfiguration;
+
+/**
  * Stop displaying any currently shown trip previews.
  */
 - (void)hideTripPreviews;
@@ -101,8 +120,12 @@
 
 /**
  Shows the panning interface on the map interface if not already visible.
- @note when showing the panning interface, all mapButtons will be hidden by the system.
- The system will not provide a button to dismiss the UI. You are required to provide
+
+ When showing the panning interface, a maximum of two mapButtons will be visible.
+ If more than two mapButtons are visible when the template transitions to panning mode,
+ the system will hide one or more map buttons beginning from the end of the mapButtons array.
+
+ @note The system will not provide a button to dismiss the UI. You are required to provide
  a button in the map template navigation bar that will dismiss the panning interface.
  */
 - (void)showPanningInterfaceAnimated:(BOOL)animated;
@@ -211,7 +234,7 @@
 /**
  Called when a pan gesture changes. May not be called when connected to some CarPlay systems.
  */
-- (void)mapTemplate:(CPMapTemplate *)mapTemplate didUpdatePanGestureWithDelta:(CGPoint)delta velocity:(CGPoint)velocity;
+- (void)mapTemplate:(CPMapTemplate *)mapTemplate didUpdatePanGestureWithTranslation:(CGPoint)translation velocity:(CGPoint)velocity;
 
 /**
  Called when a pan gesture ends. May not be called when connected to some CarPlay systems.
diff -ruN /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPMapTemplateConfiguration.h /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPMapTemplateConfiguration.h
--- /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPMapTemplateConfiguration.h	2018-06-14 08:49:23.000000000 -0400
+++ /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPMapTemplateConfiguration.h	1969-12-31 19:00:00.000000000 -0500
@@ -1,47 +0,0 @@
-//
-//  CPMapTemplateConfiguration.h
-//  CarPlay
-//
-//  Copyright © 2018 Apple Inc. All rights reserved.
-//
-
-#import <UIKit/UIKit.h>
-
-NS_ASSUME_NONNULL_BEGIN
-
-API_AVAILABLE(ios(12.0)) API_UNAVAILABLE(macos, watchos, tvos)
-typedef NS_ENUM(NSUInteger, CPTripEstimateStyle) {
-    CPTripEstimateStyleLight = 0,
-    CPTripEstimateStyleDark
-};
-
-@interface CPMapTemplateConfiguration : NSObject <NSSecureCoding>
-
-/**
- Initialize a configuration with a background color for guidance and a style for displaying the trip estimates.
- 
- @param guidanceBackgroundColor A color to use for the background of the guidance card. Alpha values will be ignored. If the color doesn't have sufficient
- contrast with the system font colors, the default background color will be used.
- @param tripEstimateStyle The style used to display trip estimates during active navigation.
- 
- The image must be non-nil and the title must be a non-zero length string for the button to be displayed.
- */
-- (instancetype)initWithGuidanceBackgroundColor:(UIColor *)guidanceBackgroundColor tripEstimateStyle:(CPTripEstimateStyle)tripEstimateStyle;
-
-+ (instancetype)new NS_UNAVAILABLE;
-- (instancetype)init NS_UNAVAILABLE;
-
-/**
- Background color to use when displaying guidance. The system will automatically determine if the provided
- color meets contrast requirements. If the provided color does not meet contrast requirements, the system
- default will be used. Font color will automatically be adjusted by the system to correspond with this color.
- Alpha values will be ignored.
- 
- If not set, the system will default to the system black color.
- */
-@property (nonatomic, readonly) UIColor *guidanceBackgroundColor;
-@property (nonatomic, readonly) CPTripEstimateStyle tripEstimateStyle;
-
-@end
-
-NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPNavigationAlert.h /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPNavigationAlert.h
--- /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPNavigationAlert.h	2018-06-14 08:49:23.000000000 -0400
+++ /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPNavigationAlert.h	2018-06-29 10:30:35.000000000 -0400
@@ -15,12 +15,11 @@
 /**
  Reasons why your navigation alert was dismissed.
  */
-API_AVAILABLE(ios(12.0)) API_UNAVAILABLE(macos, watchos, tvos)
 typedef NS_ENUM(NSUInteger, CPNavigationAlertDismissalContext) {
     CPNavigationAlertDismissalContextTimeout = 0,    // The banner was visible long enough to reach its timeout.
     CPNavigationAlertDismissalContextUserDismissed,  // The banner was dismissed in response to a user button press.
     CPNavigationAlertDismissalContextSystemDismissed // The banner was dismissed because of a request by the app.
-};
+} API_AVAILABLE(ios(12.0)) API_UNAVAILABLE(macos, watchos, tvos);
 
 /**
  Your @c CPNavigationAlert may specify a duration for which the alert will be visible onscreen,
@@ -32,14 +31,12 @@
 
 /**
  @c CPNavigationAlert is a banner alert that can display map or navigation-related information to the user.
-
- If the app is backgrounded, a navigation alert with a high priority will display as a banner.
 */
 API_AVAILABLE(ios(12.0)) API_UNAVAILABLE(macos, watchos, tvos)
 @interface CPNavigationAlert : NSObject <NSSecureCoding>
 
 /**
- Fully specify a @c CPNavigationAlert with a title, image, priority, primary and secondary action,
+ Fully specify a @c CPNavigationAlert with a title, image, primary and secondary action,
  and duration.
 
  @param titleVariants An array of titles. The system will select a title that fits in the available space. The variant strings should be provided as localized, displayable content.
diff -ruN /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPNavigationSession.h /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPNavigationSession.h
--- /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPNavigationSession.h	2018-06-14 08:49:23.000000000 -0400
+++ /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPNavigationSession.h	2018-06-29 10:30:35.000000000 -0400
@@ -12,14 +12,13 @@
 
 NS_ASSUME_NONNULL_BEGIN
 
-API_AVAILABLE(ios(12.0)) API_UNAVAILABLE(macos, watchos, tvos)
 typedef NS_ENUM(NSUInteger, CPTripPauseReason) {
     CPTripPauseReasonArrived          = 1,
     CPTripPauseReasonLoading          = 2,
     CPTripPauseReasonLocating         = 3,
     CPTripPauseReasonRerouting        = 4,
     CPTripPauseReasonProceedToRoute   = 5,
-};
+} API_AVAILABLE(ios(12.0)) API_UNAVAILABLE(macos, watchos, tvos);
 
 /**
  @c CPNavigationSession represents the active navigation session. A @c CPNavigationSession will be created for you
diff -ruN /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPSessionConfiguration.h /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPSessionConfiguration.h
--- /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPSessionConfiguration.h	2018-06-14 08:49:23.000000000 -0400
+++ /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPSessionConfiguration.h	2018-06-29 10:30:35.000000000 -0400
@@ -9,11 +9,10 @@
 
 NS_ASSUME_NONNULL_BEGIN
 
-API_AVAILABLE(ios(12.0)) API_UNAVAILABLE(macos, watchos, tvos)
 typedef NS_OPTIONS(NSUInteger, CPLimitableUserInterface) {
     CPLimitableUserInterfaceKeyboard        = 1 << 0,
     CPLimitableUserInterfaceLists           = 1 << 1,
-};
+} API_AVAILABLE(ios(12.0)) API_UNAVAILABLE(macos, watchos, tvos);
 
 @protocol CPSessionConfigurationDelegate;
 
diff -ruN /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPVoiceControlTemplate.h /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPVoiceControlTemplate.h
--- /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPVoiceControlTemplate.h	2018-06-14 08:49:23.000000000 -0400
+++ /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPVoiceControlTemplate.h	2018-06-29 10:30:35.000000000 -0400
@@ -61,7 +61,7 @@
  */
 - (instancetype)initWithVoiceControlStates:(NSArray <CPVoiceControlState *> *)voiceControlStates;
 
-@property (nullable, nonatomic, readonly, copy) NSArray <CPVoiceControlState *> *voiceControlStates;
+@property (nonatomic, readonly, copy) NSArray <CPVoiceControlState *> *voiceControlStates;
 
 /**
  Switch the voice control template to the state corresponding with a particular identifier.
diff -ruN /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CarPlay.apinotes /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CarPlay.apinotes
--- /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CarPlay.apinotes	2018-06-10 00:23:56.000000000 -0400
+++ /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CarPlay.apinotes	2018-06-25 02:33:42.000000000 -0400
@@ -18,8 +18,6 @@
     MethodKind: Instance
 
 Tags:
-- Name: CPAlertStyle
-  SwiftName: CPAlert.Style
 - Name: CPAlertActionStyle
   SwiftName: CPAlertAction.Style
 - Name: CPBarButtonType
diff -ruN /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CarPlay.h /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CarPlay.h
--- /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CarPlay.h	2018-06-14 08:49:23.000000000 -0400
+++ /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CarPlay.h	2018-06-29 10:30:35.000000000 -0400
@@ -7,8 +7,9 @@
 
 #import <UIKit/UIKit.h>
 
-#import <CarPlay/CPAlert.h>
+#import <CarPlay/CPActionSheetTemplate.h>
 #import <CarPlay/CPAlertAction.h>
+#import <CarPlay/CPAlertTemplate.h>
 #import <CarPlay/CPBarButton.h>
 #import <CarPlay/CPBarButtonProviding.h>
 #import <CarPlay/CPGridButton.h>

```