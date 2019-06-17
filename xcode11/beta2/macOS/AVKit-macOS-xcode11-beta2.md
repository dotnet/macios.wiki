#AVKit.framework

``` diff
diff -ruN /tmp/62023-8627/AVKit.framework/Headers/AVKit.h /Applications/Xcode11-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AVKit.framework/Headers/AVKit.h
--- /tmp/62023-8627/AVKit.framework/Headers/AVKit.h	2019-06-17 14:07:46.000000000 -0400
+++ /Applications/Xcode11-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AVKit.framework/Headers/AVKit.h	2019-06-08 18:32:33.000000000 -0400
@@ -14,6 +14,7 @@
 #if TARGET_OS_IPHONE
 #import <AVKit/AVError.h>
 #import <AVKit/AVPictureInPictureController.h>
+#import <AVKit/AVPlayerItem+AVKitAdditions.h>
 #import <AVKit/AVPlayerViewController.h>
 #import <AVKit/AVPlaybackRouteSelecting.h>
 #else
diff -ruN /tmp/62023-8627/AVKit.framework/Headers/AVPictureInPictureController.h /Applications/Xcode11-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AVKit.framework/Headers/AVPictureInPictureController.h
--- /tmp/62023-8627/AVKit.framework/Headers/AVPictureInPictureController.h	2019-06-17 14:07:46.000000000 -0400
+++ /Applications/Xcode11-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AVKit.framework/Headers/AVPictureInPictureController.h	2019-06-08 18:32:33.000000000 -0400
@@ -3,7 +3,7 @@
 	
 	Framework:  AVKit
 	
-	Copyright © 2015-2017 Apple Inc. All rights reserved.
+	Copyright © 2015-2019 Apple Inc. All rights reserved.
 	
  */
 
@@ -28,7 +28,7 @@
 	@abstract	AVPictureInPictureController is a subclass of NSObject that can be used to present the contents of an AVPlayerLayer or AVPlayerView floating on top of applications.
  */
 
-API_AVAILABLE(ios(9.0), macos(10.15), tvos(13.0)) API_UNAVAILABLE(watchos)
+API_AVAILABLE(ios(9.0), macos(10.15)) API_UNAVAILABLE(tvos) API_UNAVAILABLE(watchos)
 @interface AVPictureInPictureController : NSObject
 
 /*!
@@ -59,13 +59,13 @@
 	@property	pictureInPictureButtonStartImage
 	@abstract	System default Picture in Picture start template image for use in client's Picture in Picture button.
  */
-@property (class, nonatomic, readonly) UIImage *pictureInPictureButtonStartImage API_AVAILABLE(ios(13.0), tvos(13.0));
+@property (class, nonatomic, readonly) UIImage *pictureInPictureButtonStartImage API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(tvos);
 
 /*!
  	@property	pictureInPictureButtonStopImage
  	@abstract	System default Picture in Picture stop template image for use in client's Picture in Picture button.
  */
-@property (class, nonatomic, readonly) UIImage *pictureInPictureButtonStopImage API_AVAILABLE(ios(13.0), tvos(13.0));
+@property (class, nonatomic, readonly) UIImage *pictureInPictureButtonStopImage API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(tvos);
 #elif TARGET_OS_OSX
 /*!
 	@property	pictureInPictureButtonStartImage
@@ -140,7 +140,7 @@
 	@abstract	A protocol for delegates of AVPictureInPictureController.
  */
 
-API_AVAILABLE(ios(9.0), tvos(13.0), macos(10.15)) API_UNAVAILABLE(watchos)
+API_AVAILABLE(ios(9.0), macos(10.15)) API_UNAVAILABLE(tvos) API_UNAVAILABLE(watchos)
 @protocol AVPictureInPictureControllerDelegate <NSObject>
 @optional
 

```