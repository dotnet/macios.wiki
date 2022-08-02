#ScreenTime.framework
https://github.com/xamarin/xamarin-macios/pull/9430

``` diff
diff -ruN /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ScreenTime.framework/Headers/STWebHistory.h /Applications/Xcode_12.0.0-beta5.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ScreenTime.framework/Headers/STWebHistory.h
--- /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ScreenTime.framework/Headers/STWebHistory.h	2020-07-31 13:11:42.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta5.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ScreenTime.framework/Headers/STWebHistory.h	2020-08-13 13:10:44.000000000 -0400
@@ -13,7 +13,14 @@
 @interface STWebHistory : NSObject
 
 /// Creates a web history that will delete web usage for the given bundle identifier.
-- (instancetype)initWithBundleIdentifier:(NSString *)bundleIdentifier NS_DESIGNATED_INITIALIZER;
+///
+/// Using a bundle identifier other than @c NSBundle.mainBundle.bundleIdentifier is only supported for
+/// web browsers that have been properly registered with Screen Time.
+///
+/// @param bundleIdentifier Used to facilitate deletion of a parent web browser's history from one of its
+/// helper processes or extensions.
+/// @param error Any error that occurred during initialization.
+- (nullable instancetype)initWithBundleIdentifier:(NSString *)bundleIdentifier error:(NSError **)error;
 // -init uses NSBundle.mainBundle.bundleIdentifier as the bundle identifier.
 
 /// @param url The URL for which to delete Screen Time usage history. The full URL is used, i.e. the scheme, path, et al. are significant.
diff -ruN /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ScreenTime.framework/Headers/STWebpageController.h /Applications/Xcode_12.0.0-beta5.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ScreenTime.framework/Headers/STWebpageController.h
--- /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ScreenTime.framework/Headers/STWebpageController.h	2020-07-31 13:11:42.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta5.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ScreenTime.framework/Headers/STWebpageController.h	2020-08-13 13:10:44.000000000 -0400
@@ -40,8 +40,12 @@
 
 /// Changes the bundle identifier used to report web usage.
 ///
-/// The bundle identifier defaults to @c NSBundle.mainBundle.bundleIdentifier but can be changed to facilitate the web UI being in a helper process.
-@property (nonatomic, copy) NSString *bundleIdentifier;
+/// This is only supported for web browsers that have been properly registered with Screen Time.
+///
+/// @param bundleIdentifier Defaults to @c NSBundle.mainBundle.bundleIdentifier but can be changed to facilitate reporting web usage
+/// for a parent web browser from one of its helper processes or extensions.
+/// @param error Any error that occurred while changing the bundle identifier.
+- (BOOL)setBundleIdentifier:(NSString *)bundleIdentifier error:(NSError **)error;
 
 - (instancetype)initWithNibName:(nullable NSString *)nibNameOrNil bundle:(nullable NSBundle *)nibBundleOrNil NS_UNAVAILABLE;
 - (nullable instancetype)initWithCoder:(NSCoder *)aDecoder NS_UNAVAILABLE;

```