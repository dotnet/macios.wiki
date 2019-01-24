#CarPlay.framework

``` diff
diff -ruN /Applications/Xcode101.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPBarButtonProviding.h /Applications/Xcode102-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPBarButtonProviding.h
--- /Applications/Xcode101.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPBarButtonProviding.h	2018-10-19 17:05:48.000000000 -0400
+++ /Applications/Xcode102-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPBarButtonProviding.h	2019-01-22 12:26:18.000000000 -0500
@@ -29,6 +29,8 @@
  */
 @property (nonatomic, strong) NSArray<CPBarButton *> *trailingNavigationBarButtons;
 
+@property (nonatomic, strong, nullable) CPBarButton *backButton;
+
 @end
 
 NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode101.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPGridTemplate.h /Applications/Xcode102-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPGridTemplate.h
--- /Applications/Xcode101.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPGridTemplate.h	2018-10-19 17:05:48.000000000 -0400
+++ /Applications/Xcode102-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPGridTemplate.h	2019-01-22 12:26:18.000000000 -0500
@@ -20,6 +20,7 @@
  A grid template presenting more than 4 buttons will balance the buttons between 2 rows.
  */
 - (instancetype)initWithTitle:(nullable NSString *)title gridButtons:(NSArray <CPGridButton *> *)gridButtons;
+
 - (instancetype)init NS_UNAVAILABLE;
 + (instancetype)new NS_UNAVAILABLE;
 
diff -ruN /Applications/Xcode101.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPManeuver.h /Applications/Xcode102-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPManeuver.h
--- /Applications/Xcode101.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPManeuver.h	2018-10-19 17:05:48.000000000 -0400
+++ /Applications/Xcode102-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CarPlay.framework/Headers/CPManeuver.h	2019-01-22 12:26:19.000000000 -0500
@@ -24,6 +24,11 @@
 @property (nullable, nonatomic, strong) CPImageSet *symbolSet;
 
 /**
+ junctionImage is a @c UIImage used to display a junction for the maneuver.
+ */
+@property (nullable, nonatomic, strong) UIImage *junctionImage;
+
+/**
  instructionVariants is an array of @c NSString representing the instruction for this maneuver, arranged from most to least preferred. You must provide at least one variant.
  The variant strings should be provided as localized, displayable content.
  */

```