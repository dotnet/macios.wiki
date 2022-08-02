#AVKit.framework

``` diff
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AVKit.framework/Headers/AVPictureInPictureController.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AVKit.framework/Headers/AVPictureInPictureController.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AVKit.framework/Headers/AVPictureInPictureController.h	2020-08-21 12:56:23.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AVKit.framework/Headers/AVPictureInPictureController.h	2020-08-10 13:41:29.000000000 -0400
@@ -3,7 +3,7 @@
 	
 	Framework:  AVKit
 	
-	Copyright © 2015-2020 Apple Inc. All rights reserved.
+	Copyright © 2015-2019 Apple Inc. All rights reserved.
 	
  */
 
@@ -28,7 +28,7 @@
 	@abstract	AVPictureInPictureController is a subclass of NSObject that can be used to present the contents of an AVPlayerLayer or AVPlayerView floating on top of applications.
  */
 
-API_AVAILABLE(ios(9.0), macos(10.15), tvos(14.0)) API_UNAVAILABLE(watchos)
+API_AVAILABLE(ios(9.0), macos(10.15)) API_UNAVAILABLE(tvos) API_UNAVAILABLE(watchos)
 @interface AVPictureInPictureController : NSObject
 
 /*!
@@ -59,13 +59,13 @@
 	@property	pictureInPictureButtonStartImage
 	@abstract	System default Picture in Picture start template image for use in client's Picture in Picture button.
  */
-@property (class, nonatomic, readonly) UIImage *pictureInPictureButtonStartImage API_AVAILABLE(ios(13.0), tvos(14.0));
+@property (class, nonatomic, readonly) UIImage *pictureInPictureButtonStartImage API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(tvos);
 
 /*!
  	@property	pictureInPictureButtonStopImage
  	@abstract	System default Picture in Picture stop template image for use in client's Picture in Picture button.
  */
-@property (class, nonatomic, readonly) UIImage *pictureInPictureButtonStopImage API_AVAILABLE(ios(13.0), tvos(14.0));
+@property (class, nonatomic, readonly) UIImage *pictureInPictureButtonStopImage API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(tvos);
 #elif TARGET_OS_OSX
 /*!
 	@property	pictureInPictureButtonStartImage
@@ -109,8 +109,8 @@
 
 /*!
 	@method		stopPictureInPicture
-	@abstract	Stop the local Picture in Picture if currently active. On tvOS, this can also stop Picture in Picture sessions for other applications.
-	@discussion	See startPictureInPicture for details.
+	@abstract	Stop Picture in Picture for the provided AVPlayerLayer if currently active.
+	@discussion	See -startPictureInPicture for details.
  */
 - (void)stopPictureInPicture;
 
@@ -132,20 +132,6 @@
  */
 @property (nonatomic, readonly, getter = isPictureInPictureSuspended) BOOL pictureInPictureSuspended;
 
-/*!
-	@property	canStopPictureInPicture
-	@abstract	Whether or not any Picture in Picture is active, and can be stopped.
-	@discussion	When true, stopPictureInPicture will stop the active Picture in Picture session. Apps should re-inspect the system-provided picture in picture start button image when this property changes. Observable.
- */
-@property (nonatomic, readonly) BOOL canStopPictureInPicture API_AVAILABLE(tvos(14.0)) API_UNAVAILABLE(ios, macos, watchos);
-
-/*!
-	@property	requiresLinearPlayback
-	@abstract	Disables certain user operations (fast forward, forward skip, and scrubbing).
-	@discussion	This can be used to temporarily enforce playback of mandatory content (such as legalese or advertisements).
- */
-@property (nonatomic) BOOL requiresLinearPlayback API_AVAILABLE(ios(14.0), macos(11.0), tvos(14.0)) API_UNAVAILABLE(watchos);
-
 @end
 
 
@@ -154,7 +140,7 @@
 	@abstract	A protocol for delegates of AVPictureInPictureController.
  */
 
-API_AVAILABLE(ios(9.0), macos(10.15), tvos(14.0)) API_UNAVAILABLE(watchos)
+API_AVAILABLE(ios(9.0), macos(10.15)) API_UNAVAILABLE(tvos) API_UNAVAILABLE(watchos)
 @protocol AVPictureInPictureControllerDelegate <NSObject>
 @optional
 
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AVKit.framework/Headers/AVRoutePickerView.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AVKit.framework/Headers/AVRoutePickerView.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AVKit.framework/Headers/AVRoutePickerView.h	2020-08-13 13:16:59.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AVKit.framework/Headers/AVRoutePickerView.h	2020-08-10 13:39:55.000000000 -0400
@@ -25,10 +25,10 @@
  				Highlighted state of the active picker. The picker has this state when it is highlighted and AirPlay is active.
  */
 typedef NS_ENUM(NSInteger, AVRoutePickerViewButtonState) {
-	AVRoutePickerViewButtonStateNormal = 0,
-	AVRoutePickerViewButtonStateNormalHighlighted = 1,
-	AVRoutePickerViewButtonStateActive = 2,
-	AVRoutePickerViewButtonStateActiveHighlighted = 3
+	AVRoutePickerViewButtonStateNormal,
+	AVRoutePickerViewButtonStateNormalHighlighted,
+	AVRoutePickerViewButtonStateActive,
+	AVRoutePickerViewButtonStateActiveHighlighted
 } NS_SWIFT_NAME(AVRoutePickerView.ButtonState) API_AVAILABLE(macos(10.15));
 
 /*!
@@ -74,7 +74,7 @@
  	@property 	player
  	@abstract	The player for which to perform routing operations.
  */
-@property (nonatomic, strong, nullable) AVPlayer *player;
+@property (nonatomic, nullable) AVPlayer *player;
 
 @end
 

```