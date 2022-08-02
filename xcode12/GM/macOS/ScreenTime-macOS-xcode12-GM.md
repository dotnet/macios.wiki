#ScreenTime.framework

``` diff
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/ScreenTime.framework/Headers/STScreenTimeConfiguration.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/ScreenTime.framework/Headers/STScreenTimeConfiguration.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/ScreenTime.framework/Headers/STScreenTimeConfiguration.h	2020-08-13 13:16:39.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/ScreenTime.framework/Headers/STScreenTimeConfiguration.h	1969-12-31 19:00:00.000000000 -0500
@@ -1,39 +0,0 @@
-//
-//  STScreenTimeConfiguration.h
-//  ScreenTime
-//
-//  Copyright © 2019–2020 Apple Inc. All rights reserved.
-//
-
-#import <Foundation/Foundation.h>
-
-NS_ASSUME_NONNULL_BEGIN
-
-API_AVAILABLE(macos(11.0), ios(14.0))
-@interface STScreenTimeConfiguration : NSObject
-
-@property (readonly) BOOL enforcesChildRestrictions;
-
-- (instancetype)init NS_UNAVAILABLE;
-+ (instancetype)new NS_UNAVAILABLE;
-
-@end
-
-API_AVAILABLE(macos(11.0), ios(14.0))
-@interface STScreenTimeConfigurationObserver : NSObject
-
-- (instancetype)initWithUpdateQueue:(dispatch_queue_t)updateQueue NS_DESIGNATED_INITIALIZER NS_SWIFT_NAME(init(updateQueue:));
-- (void)startObserving;
-- (void)stopObserving;
-
-/// The current Screen Time configuration.
-///
-/// The configuration's properties are automatically updated via KVO on the update queue.
-@property (readonly, nullable, strong) STScreenTimeConfiguration *configuration;
-
-- (instancetype)init NS_UNAVAILABLE;
-+ (instancetype)new NS_UNAVAILABLE;
-
-@end
-
-NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/ScreenTime.framework/Headers/STWebHistory.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/ScreenTime.framework/Headers/STWebHistory.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/ScreenTime.framework/Headers/STWebHistory.h	2020-08-13 13:16:39.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/ScreenTime.framework/Headers/STWebHistory.h	1969-12-31 19:00:00.000000000 -0500
@@ -1,33 +0,0 @@
-//
-//  STWebHistory.h
-//  ScreenTime
-//
-//  Copyright © 2019–2020 Apple Inc. All rights reserved.
-//
-
-#import <Foundation/Foundation.h>
-
-NS_ASSUME_NONNULL_BEGIN
-
-API_AVAILABLE(macos(11.0), ios(14.0))
-@interface STWebHistory : NSObject
-
-/// Creates a web history that will delete web usage for the given bundle identifier.
-///
-/// Using a bundle identifier other than @c NSBundle.mainBundle.bundleIdentifier is only supported for
-/// web browsers that have been properly registered with Screen Time.
-///
-/// @param bundleIdentifier Used to facilitate deletion of a parent web browser's history from one of its
-/// helper processes or extensions.
-/// @param error Any error that occurred during initialization.
-- (nullable instancetype)initWithBundleIdentifier:(NSString *)bundleIdentifier error:(NSError **)error;
-// -init uses NSBundle.mainBundle.bundleIdentifier as the bundle identifier.
-
-/// @param url The URL for which to delete Screen Time usage history. The full URL is used, i.e. the scheme, path, et al. are significant.
-- (void)deleteHistoryForURL:(NSURL *)url NS_SWIFT_NAME(deleteHistory(for:));
-- (void)deleteHistoryDuringInterval:(NSDateInterval *)interval NS_SWIFT_NAME(deleteHistory(during:));
-- (void)deleteAllHistory;
-
-@end
-
-NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/ScreenTime.framework/Headers/STWebpageController.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/ScreenTime.framework/Headers/STWebpageController.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/ScreenTime.framework/Headers/STWebpageController.h	2020-08-13 13:16:39.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/ScreenTime.framework/Headers/STWebpageController.h	1969-12-31 19:00:00.000000000 -0500
@@ -1,55 +0,0 @@
-//
-//  STWebpageController.h
-//  ScreenTime
-//
-//  Copyright © 2019–2020 Apple Inc. All rights reserved.
-//
-
-#import <Foundation/Foundation.h>
-
-#if TARGET_OS_OSX
-#import <AppKit/AppKit.h>
-#elif TARGET_OS_IOS
-#import <UIKit/UIKit.h>
-#endif
-
-NS_ASSUME_NONNULL_BEGIN
-
-API_AVAILABLE(macos(11.0), ios(14.0))
-#if TARGET_OS_OSX
-@interface STWebpageController : NSViewController
-#elif TARGET_OS_IOS
-@interface STWebpageController : UIViewController
-#endif
-
-/// Suppresses the recording of web usage.
-///
-/// When this property is set to @c YES, the current usage recording is stopped, and no further usage is recorded in Screen Time.
-@property (nonatomic) BOOL suppressUsageRecording;
-
-@property (nullable, nonatomic, copy) NSURL *URL;
-/// Whether or not there are one or more videos that are currently playing in the webpage.
-@property (nonatomic) BOOL URLIsPlayingVideo NS_SWIFT_NAME(urlIsPlayingVideo);
-/// Whether or not the webpage has a video displayed in a floating Picture in Picture window.
-@property (nonatomic) BOOL URLIsPictureInPicture NS_SWIFT_NAME(urlIsPictureInPicture);
-/// If @c URL is blocked or not.
-///
-/// This property can be used for pausing media and ending any Picture in Picture video. It will change at a random delay (for user privacy reasons)
-/// after the URL should be blocked, and is KVO-compliant.
-@property (readonly) BOOL URLIsBlocked NS_SWIFT_NAME(urlIsBlocked);
-
-/// Changes the bundle identifier used to report web usage.
-///
-/// This is only supported for web browsers that have been properly registered with Screen Time.
-///
-/// @param bundleIdentifier Defaults to @c NSBundle.mainBundle.bundleIdentifier but can be changed to facilitate reporting web usage
-/// for a parent web browser from one of its helper processes or extensions.
-/// @param error Any error that occurred while changing the bundle identifier.
-- (BOOL)setBundleIdentifier:(NSString *)bundleIdentifier error:(NSError **)error;
-
-- (instancetype)initWithNibName:(nullable NSString *)nibNameOrNil bundle:(nullable NSBundle *)nibBundleOrNil NS_UNAVAILABLE;
-- (nullable instancetype)initWithCoder:(NSCoder *)aDecoder NS_UNAVAILABLE;
-
-@end
-
-NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/ScreenTime.framework/Headers/ScreenTime.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/ScreenTime.framework/Headers/ScreenTime.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/ScreenTime.framework/Headers/ScreenTime.h	2020-08-13 09:33:05.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/ScreenTime.framework/Headers/ScreenTime.h	1969-12-31 19:00:00.000000000 -0500
@@ -1,10 +0,0 @@
-//
-//  ScreenTime.h
-//  ScreenTime
-//
-//  Copyright © 2018–2020 Apple Inc. All rights reserved.
-//
-
-#import <ScreenTime/STScreenTimeConfiguration.h>
-#import <ScreenTime/STWebHistory.h>
-#import <ScreenTime/STWebpageController.h>

```