#CarPlay.framework

``` diff
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPInterfaceController.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPInterfaceController.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPInterfaceController.h	2018-10-19 17:05:48.000000000 -0400
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPInterfaceController.h	2019-06-01 16:43:06.000000000 -0400
@@ -26,6 +26,12 @@
  */
 @property (nonatomic, weak) id<CPInterfaceControllerDelegate> delegate;
 
+/**
+ Set the preferred interface style to UIUserInterfaceStyleDark for all templates. Set this value to YES prior to setting a root template
+ or pushing any templates for first appearance to have style UIUserInterfaceStyleDark.
+ */
+@property (nonatomic, assign) BOOL prefersDarkUserInterfaceStyle API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(macos, watchos, tvos);
+
 #pragma mark - Templates
 
 /**
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPManeuver.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPManeuver.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPManeuver.h	2019-03-14 11:40:07.000000000 -0400
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPManeuver.h	2019-06-01 16:43:06.000000000 -0400
@@ -21,10 +21,17 @@
 /**
  symbolSet is a @c CPImageSet representing the maneuver.
  */
-@property (nullable, nonatomic, strong) CPImageSet *symbolSet;
+@property (nullable, nonatomic, strong) CPImageSet *symbolSet API_DEPRECATED_WITH_REPLACEMENT("symbolImage", ios(12.0, 13.0)) API_UNAVAILABLE(macos, watchos, tvos);
+
+/**
+ symbolImage is a @c UIImage representing the maneuver. Provide variants for UIUserInterfaceStyleLight and UIUserInterfaceStyleDark that will be used against light backgrounds and dark backgrounds.
+ */
+@property (nullable, nonatomic, strong) UIImage *symbolImage;
 
 /**
  junctionImage is a @c UIImage used to display a junction for the maneuver.
+ 
+ @note The maximum image size is 140 points by 100 points. If necessary, images will be scaled down to fit while maintaining the aspect ratio.
  */
 @property (nullable, nonatomic, strong) UIImage *junctionImage;
 
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPMapTemplate.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPMapTemplate.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPMapTemplate.h	2018-10-19 17:06:24.000000000 -0400
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPMapTemplate.h	2019-06-01 16:43:07.000000000 -0400
@@ -59,7 +59,7 @@
 @property (nonatomic, strong) UIColor *guidanceBackgroundColor;
 
 /**
- The style used to display trip estimates during active navigation. Default is CPTripEstimateStyleDark.
+ The style used to display trip estimates during active navigation. If not set, will update automatically with changes to UIUserInterfaceStyle.
  */
 @property (nonatomic, assign) CPTripEstimateStyle tripEstimateStyle;
 
@@ -168,7 +168,7 @@
  in the completion block indicates whether any visible alert was dismissed (YES) or
  if no action was taken because there was no alert to dismiss (NO).
  */
-- (void)dismissNavigationAlertAnimated:(BOOL)animated completion:(void (^)(BOOL))completion;
+- (void)dismissNavigationAlertAnimated:(BOOL)animated completion:(void (^)(BOOL dismissed))completion;
 
 @end
 
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPNavigationAlert.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPNavigationAlert.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPNavigationAlert.h	2018-10-19 17:05:48.000000000 -0400
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPNavigationAlert.h	2019-06-01 16:40:37.000000000 -0400
@@ -60,6 +60,13 @@
                              imageSet:(nullable CPImageSet *)imageSet
                         primaryAction:(CPAlertAction *)primaryAction
                       secondaryAction:(nullable CPAlertAction *)secondaryAction
+                             duration:(NSTimeInterval)duration API_DEPRECATED_WITH_REPLACEMENT("initWithTitleVariants:subtitleVariants:image:primaryAction:secondaryAction:duration", ios(12.0, 13.0)) API_UNAVAILABLE(macos, watchos, tvos);
+
+- (instancetype)initWithTitleVariants:(NSArray <NSString *> *)titleVariants
+                     subtitleVariants:(nullable NSArray <NSString *> *)subtitleVariants
+                                image:(nullable UIImage *)image
+                        primaryAction:(CPAlertAction *)primaryAction
+                      secondaryAction:(nullable CPAlertAction *)secondaryAction
                              duration:(NSTimeInterval)duration;
 
 /**
@@ -77,6 +84,7 @@
 @property (nonatomic, readonly, copy) NSArray <NSString *> *titleVariants;
 @property (nonatomic, readonly, copy) NSArray <NSString *> *subtitleVariants;
 @property (nullable, nonatomic, readonly, copy) CPImageSet *imageSet;
+@property (nullable, nonatomic, readonly, copy) UIImage *image;
 @property (nonatomic, readonly, strong) CPAlertAction *primaryAction;
 @property (nullable, nonatomic, readonly, strong) CPAlertAction *secondaryAction;
 @property (nonatomic, readonly) NSTimeInterval duration;
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPWindow.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPWindow.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPWindow.h	2018-10-19 17:05:48.000000000 -0400
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPWindow.h	2019-06-01 16:43:06.000000000 -0400
@@ -9,6 +9,8 @@
 
 NS_ASSUME_NONNULL_BEGIN
 
+@class CPTemplateApplicationScene;
+
 /**
  @c CPWindow is the main window for content presented on the car screen.
  */
@@ -20,6 +22,16 @@
  */
 @property (nonatomic, readonly) UILayoutGuide *mapButtonSafeAreaLayoutGuide;
 
+/**
+ @c windowScene is not available for CPWindow's
+ */
+@property(nullable, nonatomic, weak) UIWindowScene *windowScene NS_UNAVAILABLE;
+
+/**
+ @c back-reference to the CPTemplateApplicationScene containing this CPWindow
+ */
+@property(nullable, nonatomic, weak) CPTemplateApplicationScene *templateApplicationScene;
+
 @end
 
 NS_ASSUME_NONNULL_END

```