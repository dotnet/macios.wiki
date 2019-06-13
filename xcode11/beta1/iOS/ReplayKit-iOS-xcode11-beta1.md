# ReplayKit.framework
https://github.com/xamarin/xamarin-macios/pull/6281

``` diff
diff -ruN /tmp/68177-12107/ReplayKit.framework/Headers/RPBroadcastExtension.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ReplayKit.framework/Headers/RPBroadcastExtension.h
--- /tmp/68177-12107/ReplayKit.framework/Headers/RPBroadcastExtension.h	2019-06-05 16:44:55.000000000 -0700
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ReplayKit.framework/Headers/RPBroadcastExtension.h	2019-06-01 22:39:36.000000000 -0700
@@ -5,11 +5,12 @@
 //  Copyright © 2016 Apple Inc. All rights reserved.
 //
 
-#import "RPBroadcastConfiguration.h"
 #import <Foundation/Foundation.h>
 #import <AVFoundation/AVFoundation.h>
 #import <UIKit/UIKit.h>
 
+#import <ReplayKit/RPBroadcastConfiguration.h>
+
 NS_ASSUME_NONNULL_BEGIN
 /*! 
     @category NSExtensionContext (RPBroadcastExtension)
diff -ruN /tmp/68177-12107/ReplayKit.framework/Headers/RPError.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ReplayKit.framework/Headers/RPError.h
--- /tmp/68177-12107/ReplayKit.framework/Headers/RPError.h	2019-06-05 16:44:55.000000000 -0700
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ReplayKit.framework/Headers/RPError.h	2019-06-01 13:41:52.000000000 -0700
@@ -8,7 +8,7 @@
 #import <Foundation/Foundation.h>
 extern NSString * const __nonnull RPRecordingErrorDomain;
 
-NS_ENUM_AVAILABLE_IOS(9_0)
+NS_ENUM_AVAILABLE_IOS(9_0) NS_ENUM_AVAILABLE_MAC(11_0)
 typedef NS_ENUM(NSInteger, RPRecordingErrorCode) {
     RPRecordingErrorUnknown = -5800,
     RPRecordingErrorUserDeclined = -5801, // The user declined app recording.
@@ -28,5 +28,6 @@
     RPRecordingErrorFailedApplicationConnectionInterrupted = -5815, // Failed during recording appliation connection interrupted
     RPRecordingErrorFailedNoMatchingApplicationContext = -5816, // Failed during recording context id does not match application
     RPRecordingErrorFailedMediaServicesFailure = -5817, // Failed during recording due to mediaservices failure
-    RPRecordingErrorVideoMixingFailure = -5818 // Failed during recording due to audio/video mixing failure
+    RPRecordingErrorVideoMixingFailure = -5818, // Failed during recording due to audio/video mixing failure
+    RPRecordingErrorPhotoFailure = -5819 // Failed during saving to camera roll
 };
diff -ruN /tmp/68177-12107/ReplayKit.framework/Headers/RPPreviewViewController.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ReplayKit.framework/Headers/RPPreviewViewController.h
--- /tmp/68177-12107/ReplayKit.framework/Headers/RPPreviewViewController.h	2019-06-05 16:44:55.000000000 -0700
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ReplayKit.framework/Headers/RPPreviewViewController.h	2019-06-01 13:41:52.000000000 -0700
@@ -1,5 +1,5 @@
 //
-//  RPVideoPreviewViewController.h
+//  RPPreviewViewController.h
 //  ReplayKit
 //
 //  Copyright © 2015 Apple Inc. All rights reserved.
diff -ruN /tmp/68177-12107/ReplayKit.framework/Headers/RPScreenRecorder.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ReplayKit.framework/Headers/RPScreenRecorder.h
--- /tmp/68177-12107/ReplayKit.framework/Headers/RPScreenRecorder.h	2019-06-05 16:44:55.000000000 -0700
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ReplayKit.framework/Headers/RPScreenRecorder.h	2019-05-18 20:55:19.000000000 -0700
@@ -15,8 +15,8 @@
 
 #import <Foundation/Foundation.h>
 #import <UIKit/UIKit.h>
-#import "RPPreviewViewController.h"
-#import "RPBroadcastExtension.h"
+#import <ReplayKit/RPPreviewViewController.h>
+#import <ReplayKit/RPBroadcastExtension.h>
 
 NS_ASSUME_NONNULL_BEGIN
 

```