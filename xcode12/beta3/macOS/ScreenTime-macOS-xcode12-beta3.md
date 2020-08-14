#ScreenTime.framework
https://github.com/xamarin/xamarin-macios/pull/9379

``` diff
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/ScreenTime.framework/Headers/STScreenTimeConfiguration.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/ScreenTime.framework/Headers/STScreenTimeConfiguration.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/ScreenTime.framework/Headers/STScreenTimeConfiguration.h	2020-06-11 00:22:32.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/ScreenTime.framework/Headers/STScreenTimeConfiguration.h	2020-07-17 06:22:45.000000000 -0400
@@ -2,14 +2,14 @@
 //  STScreenTimeConfiguration.h
 //  ScreenTime
 //
-//  Copyright © 2019 Apple Inc. All rights reserved.
+//  Copyright © 2019–2020 Apple Inc. All rights reserved.
 //
 
 #import <Foundation/Foundation.h>
 
 NS_ASSUME_NONNULL_BEGIN
 
-API_AVAILABLE(macos(10.16), ios(14.0))
+API_AVAILABLE(macos(11.0), ios(14.0))
 @interface STScreenTimeConfiguration : NSObject
 
 @property (readonly) BOOL enforcesChildRestrictions;
@@ -19,7 +19,7 @@
 
 @end
 
-API_AVAILABLE(macos(10.16), ios(14.0))
+API_AVAILABLE(macos(11.0), ios(14.0))
 @interface STScreenTimeConfigurationObserver : NSObject
 
 - (instancetype)initWithUpdateQueue:(dispatch_queue_t)updateQueue NS_DESIGNATED_INITIALIZER NS_SWIFT_NAME(init(updateQueue:));
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/ScreenTime.framework/Headers/STWebHistory.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/ScreenTime.framework/Headers/STWebHistory.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/ScreenTime.framework/Headers/STWebHistory.h	2020-06-11 00:22:32.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/ScreenTime.framework/Headers/STWebHistory.h	2020-07-17 06:22:45.000000000 -0400
@@ -2,14 +2,14 @@
 //  STWebHistory.h
 //  ScreenTime
 //
-//  Copyright © 2019 Apple Inc. All rights reserved.
+//  Copyright © 2019–2020 Apple Inc. All rights reserved.
 //
 
 #import <Foundation/Foundation.h>
 
 NS_ASSUME_NONNULL_BEGIN
 
-API_AVAILABLE(macos(10.16), ios(14.0))
+API_AVAILABLE(macos(11.0), ios(14.0))
 @interface STWebHistory : NSObject
 
 /// Creates a web history that will delete web usage for the given bundle identifier.
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/ScreenTime.framework/Headers/STWebpageController.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/ScreenTime.framework/Headers/STWebpageController.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/ScreenTime.framework/Headers/STWebpageController.h	2020-06-11 00:22:32.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/ScreenTime.framework/Headers/STWebpageController.h	2020-07-17 06:22:45.000000000 -0400
@@ -2,7 +2,7 @@
 //  STWebpageController.h
 //  ScreenTime
 //
-//  Copyright © 2019 Apple Inc. All rights reserved.
+//  Copyright © 2019–2020 Apple Inc. All rights reserved.
 //
 
 #import <Foundation/Foundation.h>
@@ -15,7 +15,7 @@
 
 NS_ASSUME_NONNULL_BEGIN
 
-API_AVAILABLE(macos(10.16), ios(14.0))
+API_AVAILABLE(macos(11.0), ios(14.0))
 #if TARGET_OS_OSX
 @interface STWebpageController : NSViewController
 #elif TARGET_OS_IOS
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/ScreenTime.framework/Headers/ScreenTime.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/ScreenTime.framework/Headers/ScreenTime.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/ScreenTime.framework/Headers/ScreenTime.h	2020-06-11 00:22:32.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/ScreenTime.framework/Headers/ScreenTime.h	2020-07-17 02:24:46.000000000 -0400
@@ -2,7 +2,7 @@
 //  ScreenTime.h
 //  ScreenTime
 //
-//  Copyright © 2018-2019 Apple Inc. All rights reserved.
+//  Copyright © 2018–2020 Apple Inc. All rights reserved.
 //
 
 #import <ScreenTime/STScreenTimeConfiguration.h>

```