#CarPlay.framework
https://github.com/xamarin/xamarin-macios/pull/4294

``` diff
diff -ruN /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPAlert.h /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPAlert.h
--- /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPAlert.h	2018-05-31 04:40:21.000000000 -0400
+++ /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPAlert.h	2018-06-14 08:49:23.000000000 -0400
@@ -25,15 +25,24 @@
 
 /**
  Initialize a @c CPAlert by specifying a list of title variants, a presentation style, and at least one action.
+
+ @param titleVariants a list of title variants
+ @param message an optional message
+ @param style the alert presentation style
+ @param actions the alert actions
+
+ @note @c CPAlertStyleActionSheet only supports a single title variant. Message is only supported by @c CPAlertStyleActionSheet.
  */
-- (instancetype)initWithTitleVariants:(NSArray <NSString *> *)title
+- (instancetype)initWithTitleVariants:(NSArray<NSString *> *)titleVariants
+                              message:(nullable NSString *)message
                                 style:(CPAlertStyle)style
                               actions:(NSArray <CPAlertAction *> *)actions;
 
 - (instancetype)init NS_UNAVAILABLE;
 + (instancetype)new NS_UNAVAILABLE;
 
-@property (nonatomic, copy, readonly) NSArray <NSString *> *titleVariants;
+@property (nonatomic, copy, readonly) NSArray<NSString *> *titleVariants;
+@property (nonatomic, copy, readonly, nullable) NSString *message;
 @property (nonatomic, readonly) CPAlertStyle style;
 
 #pragma mark - Actions
diff -ruN /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPImageSet.h /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPImageSet.h
--- /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPImageSet.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPImageSet.h	2018-06-14 08:49:23.000000000 -0400
@@ -0,0 +1,26 @@
+//
+//  CPImageSet.h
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
+API_AVAILABLE(ios(12.0)) API_UNAVAILABLE(macos, watchos, tvos)
+
+@interface CPImageSet : NSObject <NSSecureCoding>
+
+- (instancetype)initWithLightContentImage:(UIImage *)lightImage darkContentImage:(UIImage *)darkImage;
+- (instancetype)init NS_UNAVAILABLE;
++ (instancetype)new NS_UNAVAILABLE;
+
+@property (nonatomic, readonly) UIImage *lightContentImage;
+@property (nonatomic, readonly) UIImage *darkContentImage;
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPInterfaceController.h /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPInterfaceController.h
--- /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPInterfaceController.h	2018-05-31 04:40:21.000000000 -0400
+++ /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPInterfaceController.h	2018-06-14 08:49:23.000000000 -0400
@@ -7,6 +7,7 @@
 
 #import <CarPlay/CPAlert.h>
 #import <CarPlay/CPTemplate.h>
+#import <CarPlay/CPMapContentWindow.h>
 #import <UIKit/UIKit.h>
 
 NS_ASSUME_NONNULL_BEGIN
@@ -129,12 +130,12 @@
 
  @note It is the responsibility of the delegate to maintain a reference to the interface controller beyond the scope of this method.
  */
-- (void)application:(UIApplication *)application didConnectCarInterfaceController:(CPInterfaceController *)interfaceController toWindow:(UIWindow *)window;
+- (void)application:(UIApplication *)application didConnectCarInterfaceController:(CPInterfaceController *)interfaceController toWindow:(CPMapContentWindow *)window;
 
 /**
  The CarPlay screen has disconnected.
  */
-- (void)application:(UIApplication *)application didDisconnectCarInterfaceController:(CPInterfaceController *)interfaceController fromWindow:(UIWindow *)window;
+- (void)application:(UIApplication *)application didDisconnectCarInterfaceController:(CPInterfaceController *)interfaceController fromWindow:(CPMapContentWindow *)window;
 
 @optional
 
diff -ruN /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPManeuver.h /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPManeuver.h
--- /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPManeuver.h	2018-05-31 04:40:22.000000000 -0400
+++ /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPManeuver.h	2018-06-14 08:49:23.000000000 -0400
@@ -5,7 +5,9 @@
 //  Copyright © 2018 Apple Inc. All rights reserved.
 //
 
+#import <CarPlay/CPImageSet.h>
 #import <Foundation/Foundation.h>
+#import <CarPlay/CPTravelEstimates.h>
 #import <UIKit/UIKit.h>
 
 NS_ASSUME_NONNULL_BEGIN
@@ -17,9 +19,9 @@
 @interface CPManeuver : NSObject <NSCopying, NSSecureCoding>
 
 /**
- The symbol is an image representing the maneuver.
+ symbolSet is a @c CPImageSet representing the maneuver.
  */
-@property (nullable, nonatomic, strong) UIImage *symbol;
+@property (nullable, nonatomic, strong) CPImageSet *symbolSet;
 
 /**
  instructionVariants is an array of @c NSString representing the instruction for this maneuver, arranged from most to least preferred. You must provide at least one variant.
@@ -28,9 +30,24 @@
 @property (nonatomic, copy) NSArray<NSString *> *instructionVariants;
 
 /**
- distanceFromPreviousManeuver represents the distance from the active maneuver. Used when providing a secondary maneuver to @c CPNavigationSession.
+   initialTravelEstimates represents the estimates beginning from the end of the preceding maneuver.
+*/
+@property (nullable, nonatomic, strong) CPTravelEstimates *initialTravelEstimates;
+
+/**
+ attributedInstructionVariants is an array of @c NSAttributedString representing the instruction for this maneuver,
+ arranged from most to least preferred.
+ 
+ @c attributedInstructionVariants will be preferred over instructionVariants. You must provide at least one variant for each maneuver.
+ 
+ Only one attribute is presently supported: text attachments. You may annotate a maneuver instruction with an image
+ by including a text attachment. The maximum text attachment image size is 64x16 points.
+
+ @warning All attributes other than text attachment attributes will be removed from your attributed string.
+
+ @see +[NSAttributedString attributedStringWithAttachment:], -[NSTextAttachment image]
  */
-@property (nullable, nonatomic, copy) NSMeasurement<NSUnitLength *> *distanceFromPreviousManeuver;
+@property (nonatomic, copy) NSArray<NSAttributedString *> *attributedInstructionVariants;
 
 /**
  Any custom user info related to this maneuver.
diff -ruN /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPMapContentWindow.h /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPMapContentWindow.h
--- /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPMapContentWindow.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPMapContentWindow.h	2018-06-14 08:49:23.000000000 -0400
@@ -0,0 +1,18 @@
+//
+//  CPMapContentWindow.h
+//  CarPlay
+//
+//  Copyright © 2018 Apple Inc. All rights reserved.
+//
+
+#import <UIKit/UIKit.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+@interface CPMapContentWindow : UIWindow
+
+@property (nonatomic, readonly) UILayoutGuide *mapButtonSafeAreaLayoutGuide;
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPMapTemplate.h /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPMapTemplate.h
--- /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPMapTemplate.h	2018-05-31 04:40:22.000000000 -0400
+++ /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPMapTemplate.h	2018-06-14 08:49:59.000000000 -0400
@@ -8,15 +8,17 @@
 
 #import <CarPlay/CPBarButtonProviding.h>
 #import <CarPlay/CPMapButton.h>
+#import <CarPlay/CPMapTemplateConfiguration.h>
 #import <CarPlay/CPNavigationAlert.h>
 #import <CarPlay/CPNavigationSession.h>
 #import <CarPlay/CPTemplate.h>
 #import <CarPlay/CPTrip.h>
+#import <CarPlay/CPTripPreviewTextConfiguration.h>
 #import <Foundation/Foundation.h>
 
 NS_ASSUME_NONNULL_BEGIN
 
-typedef NS_OPTIONS(NSUInteger, CPPanDirection) {
+typedef NS_OPTIONS(NSInteger, CPPanDirection) {
     CPPanDirectionNone = 0,
     CPPanDirectionLeft = 1 << 0,
     CPPanDirectionRight = 1 << 1,
@@ -24,11 +26,30 @@
     CPPanDirectionDown = 1 << 3,
 } API_AVAILABLE(ios(12.0)) API_UNAVAILABLE(macos, watchos, tvos);
 
+typedef NS_OPTIONS(NSInteger, CPManeuverDisplayStyle) {
+    CPManeuverDisplayStyleDefault,
+    CPManeuverDisplayStyleLeadingSymbol,
+    CPManeuverDisplayStyleTrailingSymbol,
+    CPManeuverDisplayStyleSymbolOnly,
+    CPManeuverDisplayStyleInstructionOnly
+} API_AVAILABLE(ios(12.0)) API_UNAVAILABLE(macos, watchos, tvos);
+
+typedef NS_ENUM(NSUInteger, CPTimeRemainingColor) {
+    CPTimeRemainingColorDefault = 0,
+    CPTimeRemainingColorGreen,
+    CPTimeRemainingColorOrange,
+    CPTimeRemainingColorRed,
+} API_AVAILABLE(ios(12.0)) API_UNAVAILABLE(macos, watchos, tvos);
+
 @protocol CPMapTemplateDelegate;
 
 API_AVAILABLE(ios(12.0)) API_UNAVAILABLE(macos, watchos, tvos)
 @interface CPMapTemplate : CPTemplate <CPBarButtonProviding>
 
+- (instancetype)initWithConfiguration:(nullable CPMapTemplateConfiguration *)configuration;
+
+@property (nonatomic, readonly) CPMapTemplateConfiguration *configuration;
+
 /**
  An array of bar buttons to be displayed on the trailing bottom corner of the map template.
  @note The map template may display a maximum of 3 buttons. Setting more than 3 buttons to this
@@ -40,7 +61,7 @@
  * Display a preview for a trip. Used to provide an overview for the upcoming trip or can show multiple trip options,
  * such as for search results. Trip previews can appear over an active navigation session.
  */
-- (void)showTripPreviews:(NSArray<CPTrip *> *)tripPreviews;
+- (void)showTripPreviews:(NSArray<CPTrip *> *)tripPreviews textConfiguration:(nullable CPTripPreviewTextConfiguration *)textConfiguration;
 
 /**
  * Stop displaying any currently shown trip previews.
@@ -48,11 +69,16 @@
 - (void)hideTripPreviews;
 
 /**
- * Updates the arrival time, time remaining and distance remaining estimates for a trip preview or actively navigating trip.
+ * Updates the arrival time, time remaining and distance remaining estimates for a trip preview or actively navigating trip with the default color for time remaining.
  */
 - (void)updateTravelEstimates:(CPTravelEstimates *)estimates forTrip:(CPTrip *)trip;
 
 /**
+ * Updates the arrival time, time remaining and distance remaining estimates for a trip preview or actively navigating trip with a specified color for time remaining.
+ */
+- (void)updateTravelEstimates:(CPTravelEstimates *)estimates forTrip:(CPTrip *)trip withTimeRemainingColor:(CPTimeRemainingColor)timeRemainingColor;
+
+/**
  * Begins guidance for a trip.
  @return CPNavigationSession maintain a reference to the navigation session to perform guidance updates
  */
@@ -87,6 +113,11 @@
  */
 - (void)dismissPanningInterfaceAnimated:(BOOL)animated;
 
+/**
+ Returns YES when the panning interface is visible.
+ */
+@property (nonatomic, readonly, getter=isPanningInterfaceVisible) BOOL panningInterfaceVisible;
+
 #pragma mark - Navigation Alerts
 
 /**
@@ -172,6 +203,20 @@
  */
 - (void)mapTemplate:(CPMapTemplate *)mapTemplate panWithDirection:(CPPanDirection)direction;
 
+/**
+ Called when a pan gesture begins. May not be called when connected to some CarPlay systems.
+ */
+- (void)mapTemplateDidBeginPanGesture:(CPMapTemplate *)mapTemplate;
+
+/**
+ Called when a pan gesture changes. May not be called when connected to some CarPlay systems.
+ */
+- (void)mapTemplate:(CPMapTemplate *)mapTemplate didUpdatePanGestureWithDelta:(CGPoint)delta velocity:(CGPoint)velocity;
+
+/**
+ Called when a pan gesture ends. May not be called when connected to some CarPlay systems.
+ */
+- (void)mapTemplate:(CPMapTemplate *)mapTemplate didEndPanGestureWithVelocity:(CGPoint)velocity;
 
 #pragma mark - Alerts
 
@@ -215,6 +260,13 @@
  */
 - (void)mapTemplateDidCancelNavigation:(CPMapTemplate *)mapTemplate;
 
+#pragma mark - Display Style
+/**
+ Changes the visual layout of the maneuver.
+ @return a CPManeuverDisplayStyle value representing the style to be used for displaying the maneuver
+ */
+- (CPManeuverDisplayStyle)mapTemplate:(CPMapTemplate *)mapTemplate displayStyleForManeuver:(CPManeuver *)maneuver;
+
 @end
 
 NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPMapTemplateConfiguration.h /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPMapTemplateConfiguration.h
--- /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPMapTemplateConfiguration.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPMapTemplateConfiguration.h	2018-06-14 08:49:23.000000000 -0400
@@ -0,0 +1,47 @@
+//
+//  CPMapTemplateConfiguration.h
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
+typedef NS_ENUM(NSUInteger, CPTripEstimateStyle) {
+    CPTripEstimateStyleLight = 0,
+    CPTripEstimateStyleDark
+};
+
+@interface CPMapTemplateConfiguration : NSObject <NSSecureCoding>
+
+/**
+ Initialize a configuration with a background color for guidance and a style for displaying the trip estimates.
+ 
+ @param guidanceBackgroundColor A color to use for the background of the guidance card. Alpha values will be ignored. If the color doesn't have sufficient
+ contrast with the system font colors, the default background color will be used.
+ @param tripEstimateStyle The style used to display trip estimates during active navigation.
+ 
+ The image must be non-nil and the title must be a non-zero length string for the button to be displayed.
+ */
+- (instancetype)initWithGuidanceBackgroundColor:(UIColor *)guidanceBackgroundColor tripEstimateStyle:(CPTripEstimateStyle)tripEstimateStyle;
+
++ (instancetype)new NS_UNAVAILABLE;
+- (instancetype)init NS_UNAVAILABLE;
+
+/**
+ Background color to use when displaying guidance. The system will automatically determine if the provided
+ color meets contrast requirements. If the provided color does not meet contrast requirements, the system
+ default will be used. Font color will automatically be adjusted by the system to correspond with this color.
+ Alpha values will be ignored.
+ 
+ If not set, the system will default to the system black color.
+ */
+@property (nonatomic, readonly) UIColor *guidanceBackgroundColor;
+@property (nonatomic, readonly) CPTripEstimateStyle tripEstimateStyle;
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPNavigationAlert.h /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPNavigationAlert.h
--- /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPNavigationAlert.h	2018-05-31 04:40:22.000000000 -0400
+++ /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPNavigationAlert.h	2018-06-14 08:49:23.000000000 -0400
@@ -6,17 +6,12 @@
 //
 
 #import <CarPlay/CPAlertAction.h>
+#import <CarPlay/CPImageSet.h>
 #import <Foundation/Foundation.h>
 #import <UIKit/UIKit.h>
 
 NS_ASSUME_NONNULL_BEGIN
 
-API_AVAILABLE(ios(12.0)) API_UNAVAILABLE(macos, watchos, tvos)
-typedef NS_ENUM(NSUInteger, CPNavigationAlertPriority) {
-    CPNavigationAlertPriorityDefault = 0, // An alert with default priority.
-    CPNavigationAlertPriorityHigh,        // A high-priority alert will display as a banner if your app is backgrounded.
-};
-
 /**
  Reasons why your navigation alert was dismissed.
  */
@@ -33,7 +28,7 @@
 
  For non-indefinite alerts, this is the minimum duration the alert will be visible.
  */
-static NSTimeInterval const CPNavigationAlertMinimumDuration = 10;
+static NSTimeInterval const CPNavigationAlertMinimumDuration = 5;
 
 /**
  @c CPNavigationAlert is a banner alert that can display map or navigation-related information to the user.
@@ -51,11 +46,8 @@
 
  @param subtitleVariants An array of subtitles. The system will select a subtitle that fits in the available space. The variant strings should be provided as localized, displayable content.
 
- @param image An optional image to display in this navigation alert. Animated images are not supported.
- If an animated image is provided, only the first image will be used.
-
- @param priority The priority for this navigation alert. A high-priority alert will display
- a banner if it is presented while your app is backgrounded.
+ @param imageSet An optional @c CPImageSet to display in this navigation alert. Animated images are not supported.
+ If an animated image is provided, only the first image from each image set will be used.
 
  @param primaryAction The alert must include at least one action button.
 
@@ -68,16 +60,26 @@
  */
 - (instancetype)initWithTitleVariants:(NSArray <NSString *> *)titleVariants
                      subtitleVariants:(nullable NSArray <NSString *> *)subtitleVariants
-                                image:(nullable UIImage *)image
-                             priority:(CPNavigationAlertPriority)priority
+                             imageSet:(nullable CPImageSet *)imageSet
                         primaryAction:(CPAlertAction *)primaryAction
                       secondaryAction:(nullable CPAlertAction *)secondaryAction
                              duration:(NSTimeInterval)duration;
 
-@property (nonatomic, readonly) CPNavigationAlertPriority alertPriority;
+/**
+ The navigation alert may be updated with new title and subtitle variants, either
+ after it has already been displayed on screen, or before its initial presentation on screen.
+
+ Updating an alert that has been already been dismissed has no effect.
+
+ @param newTitleVariants an updated array of title variants
+ @param newSubtitleVariants an updated array of subtitle variants
+ */
+- (void)updateTitleVariants:(NSArray <NSString *> *)newTitleVariants
+           subtitleVariants:(NSArray <NSString *> *)newSubtitleVariants;
+
 @property (nonatomic, readonly, copy) NSArray <NSString *> *titleVariants;
 @property (nonatomic, readonly, copy) NSArray <NSString *> *subtitleVariants;
-@property (nullable, nonatomic, readonly, copy) UIImage *image;
+@property (nullable, nonatomic, readonly, copy) CPImageSet *imageSet;
 @property (nonatomic, readonly, strong) CPAlertAction *primaryAction;
 @property (nullable, nonatomic, readonly, strong) CPAlertAction *secondaryAction;
 @property (nonatomic, readonly) NSTimeInterval duration;
diff -ruN /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPNavigationSession.h /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPNavigationSession.h
--- /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPNavigationSession.h	2018-05-31 04:40:22.000000000 -0400
+++ /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPNavigationSession.h	2018-06-14 08:49:23.000000000 -0400
@@ -6,38 +6,12 @@
 //
 
 #import <CarPlay/CPManeuver.h>
+#import <CarPlay/CPTravelEstimates.h>
 #import <CarPlay/CPTrip.h>
 #import <Foundation/Foundation.h>
 
 NS_ASSUME_NONNULL_BEGIN
 
-/**
- @c CPTravelEstimates describes the time and distance remaining for the active navigation session.
- */
-API_AVAILABLE(ios(12.0)) API_UNAVAILABLE(macos, watchos, tvos)
-@interface CPTravelEstimates : NSObject <NSSecureCoding>
-
-/**
- Initialize a @c CPTravelEstimates with distance and time remaining.
- */
-- (instancetype)initWithDistanceRemaining:(NSMeasurement<NSUnitLength *> *)distance timeRemaining:(NSTimeInterval)time NS_DESIGNATED_INITIALIZER;
-
-- (instancetype)init NS_UNAVAILABLE;
-+ (instancetype)new NS_UNAVAILABLE;
-
-/**
- Distance remaining.
- */
-@property (nonatomic, readonly, copy) NSMeasurement<NSUnitLength *> *distanceRemaining;
-
-/**
- Time remaining.
- */
-@property (nonatomic, readonly, assign) NSTimeInterval timeRemaining;
-
-@end
-
-
 API_AVAILABLE(ios(12.0)) API_UNAVAILABLE(macos, watchos, tvos)
 typedef NS_ENUM(NSUInteger, CPTripPauseReason) {
     CPTripPauseReasonArrived          = 1,
@@ -61,8 +35,9 @@
  Pause the current trip.
  
  @param reason The reason navigation was paused.
+ @param description An optional description of the pause reason. If @c nil, a system-provided string will be used.
  */
-- (void)pauseTripForReason:(CPTripPauseReason)reason;
+- (void)pauseTripForReason:(CPTripPauseReason)reason description:(nullable NSString *)description;
 
 /**
  Finish the trip.
diff -ruN /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPTravelEstimates.h /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPTravelEstimates.h
--- /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPTravelEstimates.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPTravelEstimates.h	2018-06-14 08:49:23.000000000 -0400
@@ -0,0 +1,38 @@
+//
+//  CPTravelEstimates.h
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
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPTrip.h /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPTrip.h
--- /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPTrip.h	2018-05-31 04:40:22.000000000 -0400
+++ /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPTrip.h	2018-06-14 08:49:23.000000000 -0400
@@ -17,10 +17,10 @@
 @interface CPRouteChoice : NSObject <NSCopying, NSSecureCoding>
 
 /**
- Initialize a @c CPRouteChoice with summary variants and additional information variants.
+ Initialize a @c CPRouteChoice with summary variants, additional information variants, and selection summary variants.
  The variant strings should be provided as localized, displayable content.
  */
-- (instancetype)initWithSummaryVariants:(NSArray<NSString *> *)summaryVariants additionalInformationVariants:(NSArray<NSString *> *)additionalInformationVariants NS_DESIGNATED_INITIALIZER;
+- (instancetype)initWithSummaryVariants:(NSArray<NSString *> *)summaryVariants additionalInformationVariants:(NSArray<NSString *> *)additionalInformationVariants selectionSummaryVariants:(NSArray<NSString *> *)selectionSummaryVariants NS_DESIGNATED_INITIALIZER;
 
 - (instancetype)init NS_UNAVAILABLE;
 + (instancetype)new NS_UNAVAILABLE;
@@ -33,6 +33,12 @@
 @property (nonatomic, readonly, copy) NSArray<NSString *> *summaryVariants;
 
 /**
+ selectionSummaryVariants is an array of summary variants for this route choice, arranged from most to least preferred. You must provide at least one variant.
+ The system will select the first variant that fits the available space.
+ */
+@property (nullable, nonatomic, readonly, copy) NSArray<NSString *> *selectionSummaryVariants;
+
+/**
  additionalInformationVariants is an array of additional information variants for this route choice, arranged from most to least preferred. You must provide at least one variant.
  The system will select the first variant that fits the available space. The variant strings should be provided as localized, displayable content.
  Examples: "Fastest Route", "Avoids Tolls"
diff -ruN /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPTripPreviewTextConfiguration.h /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPTripPreviewTextConfiguration.h
--- /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPTripPreviewTextConfiguration.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPTripPreviewTextConfiguration.h	2018-06-14 08:49:23.000000000 -0400
@@ -0,0 +1,25 @@
+//
+//  CPTripPreviewTextConfiguration.h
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
+@interface CPTripPreviewTextConfiguration : NSObject <NSSecureCoding>
+
+- (instancetype)initWithStartButtonTitle:(nullable NSString *)startButtonTitle
+             additionalRoutesButtonTitle:(nullable NSString *)additionalRoutesButtonTitle
+                     overviewButtonTitle:(nullable NSString *)overviewButtonTitle;
+
+@property (nonatomic, copy, readonly, nullable) NSString *startButtonTitle;
+@property (nonatomic, copy, readonly, nullable) NSString *additionalRoutesButtonTitle;
+@property (nonatomic, copy, readonly, nullable) NSString *overviewButtonTitle;
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPVoiceControlTemplate.h /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPVoiceControlTemplate.h
--- /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPVoiceControlTemplate.h	2018-05-31 04:40:22.000000000 -0400
+++ /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPVoiceControlTemplate.h	2018-06-14 08:49:23.000000000 -0400
@@ -10,22 +10,75 @@
 
 NS_ASSUME_NONNULL_BEGIN
 
+/**
+ @c CPVoiceControlState encapsulates the title variants and image(s) for a single voice control
+ state, like listening, loading, or recognized.
+
+ Your app may initialize the voice control template with one or more states, and
+ you may call @c activateVoiceControlState: to switch between states you've defined.
+ */
 API_AVAILABLE(ios(12.0)) API_UNAVAILABLE(macos, watchos, tvos)
-@interface CPVoiceControlTemplate : CPTemplate
+@interface CPVoiceControlState : NSObject <NSSecureCoding>
 
 /**
- Initialize a voice control template with a title.
+ Initialize a voice control state with a title and image.
 
- @param titleVariants The title for this template. The variant strings should be provided as localized, displayable content.
- @param animatedImage An image to be animated while this template is visible. The system
+ @param identifier A custom identifier you can use to identify this voice control state. You'll also
+ switch to this state by specifying this identifier.
+ @param titleVariants An array of title variants. The Voice Control template will select the longest
+ variant that fits your specified content.
+ @param image An image to be animated while this template is visible. The system
  enforces a minimum cycle duration of 0.3 seconds and a maximum cycle duration of 5 seconds.
+ @param repeats For an animated image, YES if the animation should repeat indefinitely, NO
+ to run the animation only once.
  */
-- (instancetype)initWithTitleVariants:(NSArray <NSString *> *)titleVariants
-                        animatedImage:(UIImage *)animatedImage;
+- (instancetype)initWithIdentifier:(NSString *)identifier
+                     titleVariants:(nullable NSArray <NSString *> *)titleVariants
+                             image:(nullable UIImage *)image
+                           repeats:(BOOL)repeats;
 
 @property (nullable, nonatomic, readonly, copy) NSArray <NSString *> *titleVariants;
 
-@property (nullable, nonatomic, readonly, strong) UIImage *animatedImage;
+@property (nullable, nonatomic, readonly, strong) UIImage *image;
+
+@property (nonatomic, readonly, copy) NSString *identifier;
+
+@property (nonatomic, readonly) BOOL repeats;
+
+@end
+
+API_AVAILABLE(ios(12.0)) API_UNAVAILABLE(macos, watchos, tvos)
+@interface CPVoiceControlTemplate : CPTemplate
+
+/**
+ Initialize a voice control template with a list of voice control states.
+
+ @param voiceControlStates An array of voice control states for this template. Your app can switch between these states after the template is presented.
+
+ @note By default, the Voice Control template will begin on the first state specified.
+
+ @warning You may specify a maximum of 5 voice control states. If you specify more than 5, only the first 5 will be available.
+ */
+- (instancetype)initWithVoiceControlStates:(NSArray <CPVoiceControlState *> *)voiceControlStates;
+
+@property (nullable, nonatomic, readonly, copy) NSArray <CPVoiceControlState *> *voiceControlStates;
+
+/**
+ Switch the voice control template to the state corresponding with a particular identifier.
+
+ @param identifier An identifier corresponding to one of the voice control states used to initialize this template.
+
+ @warning You must first present this voice control template through your @c CPInterfaceController before
+ activating a voice control state, otherwise this method will have no effect.
+ When the Voice Control template is first presented, the first state you specify in
+ @c initWithVoiceControlStates: will be visible.
+ */
+- (void)activateVoiceControlStateWithIdentifier:(NSString *)identifier;
+
+/**
+ The currently-active voice control state identifier.
+ */
+@property (nonatomic, readonly, copy, nullable) NSString *activeStateIdentifier;
 
 @end
 
diff -ruN /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CarPlay.apinotes /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CarPlay.apinotes
--- /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CarPlay.apinotes	2018-05-22 22:34:58.000000000 -0400
+++ /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CarPlay.apinotes	2018-06-10 00:23:56.000000000 -0400
@@ -26,8 +26,6 @@
   SwiftName: CPBarButton.Type
 - Name: CPPanDirection
   SwiftName: CPMapTemplate.PanDirection
-- Name: CPNavigationAlertPriority
-  SwiftName: CPNavigationAlert.Priority
 - Name: CPNavigationAlertDismissalContext
   SwiftName: CPNavigationAlert.DismissalContext
 - Name: CPTripPauseReason
diff -ruN /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CarPlay.h /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CarPlay.h
--- /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CarPlay.h	2018-05-31 04:40:22.000000000 -0400
+++ /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CarPlay.h	2018-06-14 08:49:23.000000000 -0400
@@ -13,6 +13,7 @@
 #import <CarPlay/CPBarButtonProviding.h>
 #import <CarPlay/CPGridButton.h>
 #import <CarPlay/CPGridTemplate.h>
+#import <CarPlay/CPImageSet.h>
 #import <CarPlay/CPInterfaceController.h>
 #import <CarPlay/CPListItem.h>
 #import <CarPlay/CPListSection.h>
@@ -25,5 +26,7 @@
 #import <CarPlay/CPSearchTemplate.h>
 #import <CarPlay/CPSessionConfiguration.h>
 #import <CarPlay/CPTemplate.h>
+#import <CarPlay/CPTravelEstimates.h>
 #import <CarPlay/CPTrip.h>
+#import <CarPlay/CPTripPreviewTextConfiguration.h>
 #import <CarPlay/CPVoiceControlTemplate.h>

```