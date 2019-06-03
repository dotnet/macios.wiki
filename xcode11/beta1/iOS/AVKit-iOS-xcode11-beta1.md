#AVKit.framework

``` diff
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/AVKit.framework/Headers/AVKit.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/AVKit.framework/Headers/AVKit.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/AVKit.framework/Headers/AVKit.h	2018-10-19 17:05:46.000000000 -0400
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/AVKit.framework/Headers/AVKit.h	2019-06-01 16:42:10.000000000 -0400
@@ -14,9 +14,12 @@
 #if TARGET_OS_IPHONE
 #import <AVKit/AVError.h>
 #import <AVKit/AVPictureInPictureController.h>
+#import <AVKit/AVPlayerItem+AVKitAdditions.h>
 #import <AVKit/AVPlayerViewController.h>
-#import <AVKit/AVRoutePickerView.h>
+#import <AVKit/AVPlaybackRouteSelecting.h>
 #else
 #import <AVKit/AVCaptureView.h>
+#import <AVKit/AVPictureInPictureController.h>
 #import <AVKit/AVPlayerView.h>
 #endif // TARGET_OS_IPHONE
+#import <AVKit/AVRoutePickerView.h>
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/AVKit.framework/Headers/AVPictureInPictureController.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/AVKit.framework/Headers/AVPictureInPictureController.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/AVKit.framework/Headers/AVPictureInPictureController.h	2018-10-19 17:06:22.000000000 -0400
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/AVKit.framework/Headers/AVPictureInPictureController.h	2019-05-22 05:04:43.000000000 -0400
@@ -14,16 +14,21 @@
 
 NS_ASSUME_NONNULL_BEGIN
 
+#if TARGET_OS_IPHONE
 @class UIImage;
 @class UITraitCollection;
+#elif TARGET_OS_OSX
+@class NSImage;
+#endif // TARGET_OS_IPHONE
+
 @protocol AVPictureInPictureControllerDelegate;
 
 /*!
 	@class		AVPictureInPictureController
-	@abstract	AVPictureInPictureController is a subclass of NSObject that can be used to present the contents of an AVPlayerLayer floating on top of applications.
+	@abstract	AVPictureInPictureController is a subclass of NSObject that can be used to present the contents of an AVPlayerLayer or AVPlayerView floating on top of applications.
  */
 
-API_AVAILABLE(ios(9.0))
+API_AVAILABLE(ios(9.0), macos(10.15), tvos(13.0)) API_UNAVAILABLE(watchos)
 @interface AVPictureInPictureController : NSObject
 
 /*!
@@ -33,6 +38,7 @@
  */
 + (BOOL)isPictureInPictureSupported;
 
+#if TARGET_OS_IPHONE
 /*!
 	@method		pictureInPictureButtonStartImageCompatibleWithTraitCollection:
 	@param		traitCollection
@@ -50,10 +56,35 @@
 + (UIImage *)pictureInPictureButtonStopImageCompatibleWithTraitCollection:(nullable UITraitCollection *)traitCollection;
 
 /*!
-	@method		initWithPlayerLayer:
-	@param		playerLayer
-				The player layer from which to source the media content for the Picture in Picture controller.
-	@abstract	Designated initializer.
+	@property	pictureInPictureButtonStartImage
+	@abstract	System default Picture in Picture start template image for use in client's Picture in Picture button.
+ */
+@property (class, nonatomic, readonly) UIImage *pictureInPictureButtonStartImage API_AVAILABLE(ios(13.0), tvos(13.0));
+
+/*!
+ 	@property	pictureInPictureButtonStopImage
+ 	@abstract	System default Picture in Picture stop template image for use in client's Picture in Picture button.
+ */
+@property (class, nonatomic, readonly) UIImage *pictureInPictureButtonStopImage API_AVAILABLE(ios(13.0), tvos(13.0));
+#elif TARGET_OS_OSX
+/*!
+	@property	pictureInPictureButtonStartImage
+	@abstract	System default Picture in Picture start template image for use in client's Picture in Picture button.
+ */
+@property (class, nonatomic, readonly) NSImage *pictureInPictureButtonStartImage;
+
+/*!
+	@property	pictureInPictureButtonStopImage
+ 	@abstract	System default Picture in Picture stop template image for use in client's Picture in Picture button.
+ */
+@property (class, nonatomic, readonly) NSImage *pictureInPictureButtonStopImage;
+#endif // TARGET_OS_IPHONE
+
+/*!
+ @method		initWithPlayerLayer:
+ @param			playerLayer
+ 				The player layer from which to source the media content for the Picture in Picture controller.
+ @abstract		Designated initializer.
  */
 - (nullable instancetype)initWithPlayerLayer:(AVPlayerLayer *)playerLayer NS_DESIGNATED_INITIALIZER;
 
@@ -109,6 +140,7 @@
 	@abstract	A protocol for delegates of AVPictureInPictureController.
  */
 
+API_AVAILABLE(ios(9.0), tvos(13.0), macos(10.15)) API_UNAVAILABLE(watchos)
 @protocol AVPictureInPictureControllerDelegate <NSObject>
 @optional
 
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/AVKit.framework/Headers/AVPlaybackRouteSelecting.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/AVKit.framework/Headers/AVPlaybackRouteSelecting.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/AVKit.framework/Headers/AVPlaybackRouteSelecting.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/AVKit.framework/Headers/AVPlaybackRouteSelecting.h	2019-06-01 16:42:10.000000000 -0400
@@ -0,0 +1,46 @@
+/*
+ File:  AVPlaybackRouteSelecting.h
+ 
+ Framework:  AVKit
+ 
+ Copyright © 2019 Apple Inc. All rights reserved.
+ 
+ */
+
+#import <AVFoundation/AVFoundation.h>
+
+@class AVAudioSession;
+
+NS_ASSUME_NONNULL_BEGIN
+
+/*!
+ 	@constant	AVAudioSessionRouteSelectionNone
+ 				Indicates no route was selected.
+ 	@constant	AVAudioSessionRouteSelectionLocal
+ 				Indicates that the local device was selected.
+ 	@constant	AVAudioSessionRouteSelectionExternal
+ 				Indicates that an external device was selected.
+ */
+typedef NS_ENUM(NSInteger, AVAudioSessionRouteSelection) {
+	AVAudioSessionRouteSelectionNone = 0,
+	AVAudioSessionRouteSelectionLocal = 1,
+	AVAudioSessionRouteSelectionExternal = 2
+} NS_SWIFT_NAME(AVAudioSession.RouteSelection) API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(macos, tvos, watchos);
+
+
+API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(macos, tvos, watchos)
+@interface AVAudioSession (AVPlaybackRouteSelecting)
+
+/*!
+ 	@method		prepareRouteSelectionForPlaybackWithCompletionHandler:
+ 	@param		completionHandler
+ 				Once any potential routing is complete, the completion handler is called with the selected route type and with a BOOL indicating whether playback should begin or not.
+ 	@abstract	A call to this method is an indication that playback is about to start. This gives the receiver an opportunity to prompt the user to pick an output destination if necessary.
+ 				The receiver will only prompt if the audio session has been configured with a long-form video route sharing policy. 
+ 	@discussion	Presenting playback UI (e.g. AVPlayerViewController) and commencing playback should be performed in the completionHandler.
+ */
+- (void)prepareRouteSelectionForPlaybackWithCompletionHandler:(void (^)(BOOL shouldStartPlayback, AVAudioSessionRouteSelection routeSelection))completionHandler;
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/AVKit.framework/Headers/AVPlayerItem+AVKitAdditions.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/AVKit.framework/Headers/AVPlayerItem+AVKitAdditions.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/AVKit.framework/Headers/AVPlayerItem+AVKitAdditions.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/AVKit.framework/Headers/AVPlayerItem+AVKitAdditions.h	2019-06-01 16:42:09.000000000 -0400
@@ -0,0 +1,27 @@
+/*
+ File:  AVPlayerItem+AVKitAdditions.h
+ 
+ Framework:  AVKit
+ 
+ Copyright © 2019 Apple Inc. All rights reserved.
+ 
+ */
+
+#import <AVFoundation/AVPlayerItem.h>
+
+@class AVMetadataItem;
+
+NS_ASSUME_NONNULL_BEGIN
+
+@interface AVPlayerItem (AVKitAdditions)
+
+/*!
+ 	@property 	externalMetadata
+ 	@abstract 	Supplements metadata contained in the asset.
+ 	@discussion AVPlayerViewController will publish this metadata as now playing info when AVPlayerViewController.updatesNowPlayingInfoCenter is YES.
+ */
+@property (nonatomic, copy) NSArray<AVMetadataItem *> *externalMetadata API_AVAILABLE(ios(12.0));
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/AVKit.framework/Headers/AVPlayerViewController.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/AVKit.framework/Headers/AVPlayerViewController.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/AVKit.framework/Headers/AVPlayerViewController.h	2018-10-19 17:06:22.000000000 -0400
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/AVKit.framework/Headers/AVPlayerViewController.h	2019-06-01 16:39:41.000000000 -0400
@@ -19,7 +19,7 @@
 	@abstract	AVPlayerViewController is a subclass of UIViewController that can be used to display the visual content of an AVPlayer object and the standard playback controls.
  */
 
-API_AVAILABLE(ios(8.0))
+API_AVAILABLE(ios(8.0)) API_UNAVAILABLE(macos, watchos, tvos)
 @interface AVPlayerViewController : UIViewController
 
 /*!
@@ -87,6 +87,13 @@
 @property (nonatomic) BOOL exitsFullScreenWhenPlaybackEnds API_AVAILABLE(ios(11.0));
 
 /*!
+ 	@property	pixelBufferAttributes
+ 	@abstract	The client requirements for the visual output during playback.
+ 	@discussion	Pixel buffer attribute keys are defined in <CoreVideo/CVPixelBuffer.h>
+ */
+@property (nonatomic, copy, nullable) NSDictionary<NSString *,id> *pixelBufferAttributes API_AVAILABLE(ios(9.0));
+
+/*!
 	@property	delegate
 	@abstract	The receiver's delegate.
  */
@@ -104,6 +111,28 @@
 @optional
 
 /*!
+ 	@method		playerViewController:willBeginFullScreenPresentationWithAnimationCoordinator:
+ 	@param		playerViewController
+ 				The player view controller.
+ 	@param		coordinator
+ 				An object conforming to UIViewControllerTransitionCoordinator.
+ 	@abstract	Informs the delegate that AVPlayerViewController is about to start displaying its contents full screen.
+ 	@discussion	This method will not be called if a playerViewController is embedded inside a view controller that is being presented. If the receiver is embedded in a parent view controller, its content will be presented in a new full screen view controller and perhaps in a new window. Use the coordinator to determine whether the playerViewController or its full screen counterpart is being transitioned. Transitions can be interrupted -- use a completion block of one of the coordinator's animation methods to determine whether it has completed.
+ */
+- (void)playerViewController:(AVPlayerViewController *)playerViewController willBeginFullScreenPresentationWithAnimationCoordinator:(id<UIViewControllerTransitionCoordinator>)coordinator API_AVAILABLE(ios(12.0));
+
+/*!
+ 	@method		playerViewController:willEndFullScreenPresentationWithAnimationCoordinator:
+ 	@param		playerViewController
+ 				The player view controller.
+	@param		coordinator
+				An object conforming to UIViewControllerTransitionCoordinator.
+	@abstract	Informs the delegate that AVPlayerViewController is about to stop displaying its contents full screen.
+	@discussion	See the discussion of -[AVPlayerViewControllerDelegatePrivate playerViewController:willBeginFullScreenPresentationWithAnimationCoordinator:].
+ */
+- (void)playerViewController:(AVPlayerViewController *)playerViewController willEndFullScreenPresentationWithAnimationCoordinator:(id<UIViewControllerTransitionCoordinator>)coordinator API_AVAILABLE(ios(12.0));
+
+/*!
 	@method		playerViewControllerWillStartPictureInPicture:
 	@param		playerViewController
 				The player view controller.
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/AVKit.framework/Headers/AVRoutePickerView.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/AVKit.framework/Headers/AVRoutePickerView.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/AVKit.framework/Headers/AVRoutePickerView.h	2018-10-19 17:05:46.000000000 -0400
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/AVKit.framework/Headers/AVRoutePickerView.h	2019-06-01 16:42:10.000000000 -0400
@@ -18,7 +18,7 @@
 	@abstract	AVRoutePickerView is a subclass of UIView that displays controls for picking playback routes.
  */
 
-API_AVAILABLE(ios(11.0), tvos(11.0))
+API_AVAILABLE(ios(11.0), tvos(11.0)) API_UNAVAILABLE(macos, watchos)
 @interface AVRoutePickerView : UIView
 
 /*!
@@ -53,6 +53,12 @@
  */
 @property (nonatomic) AVRoutePickerViewButtonStyle routePickerButtonStyle API_AVAILABLE(tvos(11.0)) API_UNAVAILABLE(ios);
 
+/*!
+ 	@property	prioritizesVideoDevices
+ 	@abstract	Whether or not the route picker should sort video capable output devices to the top of the list.
+ */
+@property (nonatomic) BOOL prioritizesVideoDevices API_AVAILABLE(ios(13.0), tvos(13.0));
+
 @end
 
 

```