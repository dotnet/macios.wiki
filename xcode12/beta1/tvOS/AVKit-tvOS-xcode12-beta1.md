#AVKit.framework
https://github.com/xamarin/xamarin-macios/pull/9005

``` diff
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVKit.framework/Headers/AVKit.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVKit.framework/Headers/AVKit.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVKit.framework/Headers/AVKit.h	2020-03-06 13:47:47.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVKit.framework/Headers/AVKit.h	2020-06-18 10:46:48.000000000 -0400
@@ -3,7 +3,7 @@
 	
 	Framework:  AVKit
 	
-	Copyright © 2015-2019 Apple Inc. All rights reserved.
+	Copyright © 2015-2020 Apple Inc. All rights reserved.
 	
 	To report bugs, go to:  http://developer.apple.com/bugreporter/
 	
@@ -17,6 +17,7 @@
 #import <AVKit/AVError.h>
 #import <AVKit/AVInterstitialTimeRange.h>
 #import <AVKit/AVNavigationMarkersGroup.h>
+#import <AVKit/AVPictureInPictureController.h>
 #import <AVKit/AVPlayerItem.h>
 #import <AVKit/AVPlayerViewController.h>
 #import <AVKit/AVRoutePickerView.h>
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVKit.framework/Headers/AVPictureInPictureController.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVKit.framework/Headers/AVPictureInPictureController.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVKit.framework/Headers/AVPictureInPictureController.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVKit.framework/Headers/AVPictureInPictureController.h	2020-06-18 10:46:48.000000000 -0400
@@ -0,0 +1,215 @@
+/*
+	File:  AVPictureInPictureController.h
+	
+	Framework:  AVKit
+	
+	Copyright © 2015-2020 Apple Inc. All rights reserved.
+	
+ */
+
+#import <Foundation/Foundation.h>
+#import <AVFoundation/AVFoundation.h>
+
+#import <AVKit/AVKitDefines.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+#if TARGET_OS_IPHONE
+@class UIImage;
+@class UITraitCollection;
+#elif TARGET_OS_OSX
+@class NSImage;
+#endif // TARGET_OS_IPHONE
+
+@protocol AVPictureInPictureControllerDelegate;
+
+/*!
+	@class		AVPictureInPictureController
+	@abstract	AVPictureInPictureController is a subclass of NSObject that can be used to present the contents of an AVPlayerLayer or AVPlayerView floating on top of applications.
+ */
+
+API_AVAILABLE(ios(9.0), macos(10.15), tvos(14.0)) API_UNAVAILABLE(watchos)
+@interface AVPictureInPictureController : NSObject
+
+/*!
+	@method		isPictureInPictureSupported
+	@abstract	Whether or not Picture in Picture is supported on the current device.
+	@discussion	When NO, all initializers will return nil.
+ */
++ (BOOL)isPictureInPictureSupported;
+
+#if TARGET_OS_IPHONE
+/*!
+	@method		pictureInPictureButtonStartImageCompatibleWithTraitCollection:
+	@param		traitCollection
+				Traits that describe the image to retrieve, pass nil to use traits that describe the main screen.
+	@abstract	System default Picture in Picture start template image for use in client's Picture in Picture button.
+ */
++ (UIImage *)pictureInPictureButtonStartImageCompatibleWithTraitCollection:(nullable UITraitCollection *)traitCollection;
+
+/*!
+	@method		pictureInPictureButtonStopImageCompatibleWithTraitCollection:
+	@param		traitCollection
+				Traits that describe the image to retrieve, pass nil to use traits that describe the main screen.
+	@abstract	System default Picture in Picture stop template image for use in client's Picture in Picture button.
+ */
++ (UIImage *)pictureInPictureButtonStopImageCompatibleWithTraitCollection:(nullable UITraitCollection *)traitCollection;
+
+/*!
+	@property	pictureInPictureButtonStartImage
+	@abstract	System default Picture in Picture start template image for use in client's Picture in Picture button.
+ */
+@property (class, nonatomic, readonly) UIImage *pictureInPictureButtonStartImage API_AVAILABLE(ios(13.0), tvos(14.0));
+
+/*!
+ 	@property	pictureInPictureButtonStopImage
+ 	@abstract	System default Picture in Picture stop template image for use in client's Picture in Picture button.
+ */
+@property (class, nonatomic, readonly) UIImage *pictureInPictureButtonStopImage API_AVAILABLE(ios(13.0), tvos(14.0));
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
+ */
+- (nullable instancetype)initWithPlayerLayer:(AVPlayerLayer *)playerLayer NS_DESIGNATED_INITIALIZER;
+
+/*!
+	@property	playerLayer
+	@abstract	The receiver's player layer.
+ */
+@property (nonatomic, readonly) AVPlayerLayer *playerLayer;
+
+/*!
+	@property	delegate
+	@abstract	The receiver's delegate.
+ */
+@property (nonatomic, weak, nullable) id <AVPictureInPictureControllerDelegate> delegate;
+
+/*!
+	@method		startPictureInPicture
+	@abstract	Start Picture in Picture for the provided AVPlayerLayer if possible.
+	@discussion	Receiver will call -pictureInPictureControllerWillStartPictureInPicture: if Picture in Picture is currently possible and -pictureInPictureControllerDidStartPictureInPicture: after a successful start. If starting Picture in Picture fails, -pictureInPictureControllerFailedToStartPictureInPicture:withError: is called on the delegate instead. Client can stop Picture in Picture by calling -stopPictureInPicture. In addition the user can stop Picture in Picture through user interaction. It is also possible that Picture in Picture is stopped by the Picture in Picture controller at any time. In all these cases receiver calls -pictureInPictureControllerWillStopPictureInPicture: on the delegate and -pictureInPictureControllerDidStopPictureInPicture:after the stop animation completed.
+ */
+- (void)startPictureInPicture;
+
+/*!
+	@method		stopPictureInPicture
+	@abstract	Stop the local Picture in Picture if currently active. On tvOS, this can also stop Picture in Picture sessions for other applications.
+	@discussion	See startPictureInPicture for details.
+ */
+- (void)stopPictureInPicture;
+
+/*!
+	@property	pictureInPicturePossible
+	@abstract	Whether or not Picture in Picture is currently possible.
+ */
+@property (nonatomic, readonly, getter = isPictureInPicturePossible) BOOL pictureInPicturePossible;
+
+/*!
+	@property	pictureInPictureActive
+	@abstract	Whether or not Picture in Picture is currently active.
+ */
+@property (nonatomic, readonly, getter = isPictureInPictureActive) BOOL pictureInPictureActive;
+
+/*!
+	@property	pictureInPictureSuspended
+	@abstract	Whether or not Picture in Picture is currently suspended.
+ */
+@property (nonatomic, readonly, getter = isPictureInPictureSuspended) BOOL pictureInPictureSuspended;
+
+/*!
+	@property	canStopPictureInPicture
+	@abstract	Whether or not any Picture in Picture is active, and can be stopped.
+	@discussion	When true, stopPictureInPicture will stop the active Picture in Picture session. Apps should re-inspect the system-provided picture in picture start button image when this property changes. Observable.
+ */
+@property (nonatomic, readonly) BOOL canStopPictureInPicture API_AVAILABLE(tvos(14.0)) API_UNAVAILABLE(ios, macos, watchos);
+
+/*!
+	@property	requiresLinearPlayback
+	@abstract	Disables certain user operations (fast forward, forward skip, and scrubbing).
+	@discussion	This can be used to temporarily enforce playback of mandatory content (such as legalese or advertisements).
+ */
+@property (nonatomic) BOOL requiresLinearPlayback API_AVAILABLE(ios(14.0), macos(10.16), tvos(14.0)) API_UNAVAILABLE(watchos);
+
+@end
+
+
+/*!
+	@protocol	AVPictureInPictureControllerDelegate
+	@abstract	A protocol for delegates of AVPictureInPictureController.
+ */
+
+API_AVAILABLE(ios(9.0), macos(10.15), tvos(14.0)) API_UNAVAILABLE(watchos)
+@protocol AVPictureInPictureControllerDelegate <NSObject>
+@optional
+
+/*!
+	@method		pictureInPictureControllerWillStartPictureInPicture:
+	@param		pictureInPictureController
+				The Picture in Picture controller.
+	@abstract	Delegate can implement this method to be notified when Picture in Picture will start.
+ */
+- (void)pictureInPictureControllerWillStartPictureInPicture:(AVPictureInPictureController *)pictureInPictureController;
+
+/*!
+	@method		pictureInPictureControllerDidStartPictureInPicture:
+	@param		pictureInPictureController
+				The Picture in Picture controller.
+	@abstract	Delegate can implement this method to be notified when Picture in Picture did start.
+ */
+- (void)pictureInPictureControllerDidStartPictureInPicture:(AVPictureInPictureController *)pictureInPictureController;
+
+/*!
+	@method		pictureInPictureController:failedToStartPictureInPictureWithError:
+	@param		pictureInPictureController
+				The Picture in Picture controller.
+	@param		error
+				An error describing why it failed.
+	@abstract	Delegate can implement this method to be notified when Picture in Picture failed to start.
+ */
+- (void)pictureInPictureController:(AVPictureInPictureController *)pictureInPictureController failedToStartPictureInPictureWithError:(NSError *)error;
+
+/*!
+	@method		pictureInPictureControllerWillStopPictureInPicture:
+	@param		pictureInPictureController
+				The Picture in Picture controller.
+	@abstract	Delegate can implement this method to be notified when Picture in Picture will stop.
+ */
+- (void)pictureInPictureControllerWillStopPictureInPicture:(AVPictureInPictureController *)pictureInPictureController;
+
+/*!
+	@method		pictureInPictureControllerDidStopPictureInPicture:
+	@param		pictureInPictureController
+				The Picture in Picture controller.
+	@abstract	Delegate can implement this method to be notified when Picture in Picture did stop.
+ */
+- (void)pictureInPictureControllerDidStopPictureInPicture:(AVPictureInPictureController *)pictureInPictureController;
+
+/*!
+	@method		pictureInPictureController:restoreUserInterfaceForPictureInPictureStopWithCompletionHandler:
+	@param		pictureInPictureController
+				The Picture in Picture controller.
+	@param		completionHandler
+				The completion handler the delegate needs to call after restore.
+	@abstract	Delegate can implement this method to restore the user interface before Picture in Picture stops.
+ */
+- (void)pictureInPictureController:(AVPictureInPictureController *)pictureInPictureController restoreUserInterfaceForPictureInPictureStopWithCompletionHandler:(void (^)(BOOL restored))completionHandler;
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVKit.framework/Headers/AVPlayerViewController.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVKit.framework/Headers/AVPlayerViewController.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVKit.framework/Headers/AVPlayerViewController.h	2020-03-06 13:49:15.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVKit.framework/Headers/AVPlayerViewController.h	2020-06-18 10:48:18.000000000 -0400
@@ -3,7 +3,7 @@
 	
 	Framework:  AVKit
 	
-	Copyright © 2015-2019 Apple Inc. All rights reserved.
+	Copyright © 2015-2020 Apple Inc. All rights reserved.
  */
 
 #import <AVFoundation/AVFoundation.h>
@@ -53,6 +53,12 @@
 @property (nonatomic) BOOL appliesPreferredDisplayCriteriaAutomatically API_AVAILABLE(tvos(11.2));
 
 /*!
+	@property	allowsPictureInPicturePlayback
+	@abstract	Whether or not the receiver allows Picture in Picture playback. Allowed by default.
+ */
+@property (nonatomic) BOOL allowsPictureInPicturePlayback API_AVAILABLE(tvos(14.0));
+
+/*!
 	@property	videoGravity
 	@abstract	A string defining how the video is displayed within an AVPlayerLayer bounds rect.
 	@discussion	Options are AVLayerVideoGravityResizeAspect, AVLayerVideoGravityResizeAspectFill and AVLayerVideoGravityResize. AVLayerVideoGravityResizeAspect is default.
@@ -330,7 +336,7 @@
  				The player view controller.
 	@return		A view controller describing the channel that will be displayed; it will fill the screen until the new channel is ready.
 	@abstract	Clients should provide a view controller describing the layout of the channel interstice.
-	@discussion This method will be called when the user initiates, but has not yet committed, a change in channel.  Clients must also implement playerViewController:skipToNextChannel:. This method may be called while a previous channel interstice is visible (on screen, or transitioning).
+	@discussion This method will be called when the user initiates, but has not yet committed, a change in channel. Clients must also implement playerViewController:skipToNextChannel:. This method may be called while a previous channel interstice is visible (on screen, or transitioning).
  */
 - (UIViewController *)nextChannelInterstitialViewControllerForPlayerViewController:(AVPlayerViewController *)playerViewController API_AVAILABLE(tvos(13.0));
 
@@ -340,7 +346,7 @@
  				The player view controller.
 	@return		A view controller describing the channel that will be displayed; it will fill the screen until the new channel is ready.
 	@abstract	Clients should provide a view controller describing the layout of the channel interstice.
-	@discussion This method will be called when the user initiates, but has not yet committed, a change in channel.  Clients must also implement playerViewController:skipToPreviousChannel:. This method may be called while a previous channel interstice is visible (on screen, or transitioning).
+	@discussion This method will be called when the user initiates, but has not yet committed, a change in channel. Clients must also implement playerViewController:skipToPreviousChannel:. This method may be called while a previous channel interstice is visible (on screen, or transitioning).
  */
 - (UIViewController *)previousChannelInterstitialViewControllerForPlayerViewController:(AVPlayerViewController *)playerViewController API_AVAILABLE(tvos(13.0));
 
@@ -378,6 +384,67 @@
  */
 - (void)playerViewController:(AVPlayerViewController *)playerViewController willTransitionToVisibilityOfTransportBar:(BOOL)visible withAnimationCoordinator:(id<AVPlayerViewControllerAnimationCoordinator>)coordinator API_AVAILABLE(tvos(11.0));
 
+/*!
+	@method		playerViewControllerWillStartPictureInPicture:
+	@param		playerViewController
+				The player view controller.
+	@abstract	Delegate can implement this method to be notified when Picture in Picture will start.
+ */
+- (void)playerViewControllerWillStartPictureInPicture:(AVPlayerViewController *)playerViewController;
+
+/*!
+	@method		playerViewControllerDidStartPictureInPicture:
+	@param		playerViewController
+				The player view controller.
+	@abstract	Delegate can implement this method to be notified when Picture in Picture did start.
+ */
+- (void)playerViewControllerDidStartPictureInPicture:(AVPlayerViewController *)playerViewController;
+
+/*!
+	@method		playerViewController:failedToStartPictureInPictureWithError:
+	@param		playerViewController
+				The player view controller.
+	@param		error
+				An error describing why it failed.
+	@abstract	Delegate can implement this method to be notified when Picture in Picture failed to start.
+ */
+- (void)playerViewController:(AVPlayerViewController *)playerViewController failedToStartPictureInPictureWithError:(NSError *)error;
+
+/*!
+	@method		playerViewControllerWillStopPictureInPicture:
+	@param		playerViewController
+				The player view controller.
+	@abstract	Delegate can implement this method to be notified when Picture in Picture will stop.
+ */
+- (void)playerViewControllerWillStopPictureInPicture:(AVPlayerViewController *)playerViewController;
+
+/*!
+	@method		playerViewControllerDidStopPictureInPicture:
+	@param		playerViewController
+				The player view controller.
+	@abstract	Delegate can implement this method to be notified when Picture in Picture did stop.
+ */
+- (void)playerViewControllerDidStopPictureInPicture:(AVPlayerViewController *)playerViewController;
+
+/*!
+	@method		playerViewControllerShouldAutomaticallyDismissAtPictureInPictureStart:
+	@param		playerViewController
+				The player view controller.
+	@abstract	Delegate can implement this method and return NO to prevent player view controller from automatically being dismissed when Picture in Picture starts.
+ */
+- (BOOL)playerViewControllerShouldAutomaticallyDismissAtPictureInPictureStart:(AVPlayerViewController *)playerViewController;
+
+/*!
+	@method		playerViewController:restoreUserInterfaceForPictureInPictureStopWithCompletionHandler:
+	@param		playerViewController
+				The player view controller.
+	@param		completionHandler
+				The completion handler the delegate needs to call after restore.
+	@abstract	Delegate can implement this method to restore the user interface before Picture in Picture stops.
+ */
+- (void)playerViewController:(AVPlayerViewController *)playerViewController restoreUserInterfaceForPictureInPictureStopWithCompletionHandler:(void (^)(BOOL restored))completionHandler;
+
+
 @end
 
 @protocol AVPlayerViewControllerAnimationCoordinator <NSObject>
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVKit.framework/Headers/AVRoutePickerView.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVKit.framework/Headers/AVRoutePickerView.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVKit.framework/Headers/AVRoutePickerView.h	2020-03-06 13:47:47.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVKit.framework/Headers/AVRoutePickerView.h	2020-06-18 10:46:48.000000000 -0400
@@ -16,6 +16,7 @@
 /*!
 	@class		AVRoutePickerView
 	@abstract	AVRoutePickerView is a subclass of UIView that displays controls for picking playback routes.
+	@discussion	Media from AVPlayer or AVSampleBufferAudioRenderer can be routed to compatible AirPlay destinations.
  */
 
 API_AVAILABLE(ios(11.0), tvos(11.0)) API_UNAVAILABLE(macos, watchos)

```