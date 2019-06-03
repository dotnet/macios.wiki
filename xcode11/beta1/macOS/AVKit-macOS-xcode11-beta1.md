#AVKit.framework

``` diff
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AVKit.framework/Headers/AVKit.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AVKit.framework/Headers/AVKit.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AVKit.framework/Headers/AVKit.h	2018-09-29 18:27:45.000000000 -0400
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AVKit.framework/Headers/AVKit.h	2019-05-22 05:04:43.000000000 -0400
@@ -15,8 +15,10 @@
 #import <AVKit/AVError.h>
 #import <AVKit/AVPictureInPictureController.h>
 #import <AVKit/AVPlayerViewController.h>
-#import <AVKit/AVRoutePickerView.h>
+#import <AVKit/AVPlaybackRouteSelecting.h>
 #else
 #import <AVKit/AVCaptureView.h>
+#import <AVKit/AVPictureInPictureController.h>
 #import <AVKit/AVPlayerView.h>
 #endif // TARGET_OS_IPHONE
+#import <AVKit/AVRoutePickerView.h>
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AVKit.framework/Headers/AVPictureInPictureController.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AVKit.framework/Headers/AVPictureInPictureController.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AVKit.framework/Headers/AVPictureInPictureController.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AVKit.framework/Headers/AVPictureInPictureController.h	2019-05-22 05:04:43.000000000 -0400
@@ -0,0 +1,201 @@
+/*
+	File:  AVPictureInPictureController.h
+	
+	Framework:  AVKit
+	
+	Copyright © 2015-2017 Apple Inc. All rights reserved.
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
+API_AVAILABLE(ios(9.0), macos(10.15), tvos(13.0)) API_UNAVAILABLE(watchos)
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
+	@abstract	Stop Picture in Picture for the provided AVPlayerLayer if currently active.
+	@discussion	See -startPictureInPicture for details.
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
+@end
+
+
+/*!
+	@protocol	AVPictureInPictureControllerDelegate
+	@abstract	A protocol for delegates of AVPictureInPictureController.
+ */
+
+API_AVAILABLE(ios(9.0), tvos(13.0), macos(10.15)) API_UNAVAILABLE(watchos)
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
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AVKit.framework/Headers/AVPlayerView.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AVKit.framework/Headers/AVPlayerView.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AVKit.framework/Headers/AVPlayerView.h	2018-09-29 18:27:45.000000000 -0400
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AVKit.framework/Headers/AVPlayerView.h	2019-05-22 05:04:43.000000000 -0400
@@ -24,7 +24,7 @@
 	@property	player
 	@abstract	The player from which to source the media content for the view.
  */
-@property (nullable) AVPlayer *player;
+@property (nullable, strong) AVPlayer *player;
 
 /*!
 	@constant	AVPlayerViewControlsStyleNone
@@ -112,6 +112,12 @@
  */
 @property BOOL showsFullScreenToggleButton;
 
+/*!
+	@property    showsTimecodes
+	@abstract    If timecodes are available, allow the AVPlayerView controls to enter timecode mode. Default is NO.
+ */
+@property BOOL showsTimecodes API_AVAILABLE(macos(10.15));
+
 @end
 
 
@@ -159,4 +165,90 @@
 
 @end
 
+
+@protocol AVPlayerViewPictureInPictureDelegate;
+
+@interface AVPlayerView (AVPlayerViewPictureInPictureSupport)
+
+/*!
+ 	@property	allowsPictureInPicturePlayback
+ 	@abstract	Whether or not the receiver allows Picture in Picture playback. Default is NO.
+ */
+@property (nonatomic) BOOL allowsPictureInPicturePlayback API_AVAILABLE(macos(10.15));
+
+/*!
+ 	@property	pictureInPictureDelegate
+ 	@abstract	A delegate for customizing Picture in Picture playback experience.
+ */
+@property (nonatomic, nullable, weak) id<AVPlayerViewPictureInPictureDelegate> pictureInPictureDelegate API_AVAILABLE(macos(10.15));
+
+@end
+
+
+API_AVAILABLE(macos(10.15))
+@protocol AVPlayerViewPictureInPictureDelegate <NSObject>
+@optional
+
+/*!
+ 	@method		playerViewWillStartPictureInPicture:
+ 	@param		playerView
+ 				The player view.
+ 	@abstract	Delegate can implement this method to be notified when Picture in Picture will start.
+ */
+- (void)playerViewWillStartPictureInPicture:(AVPlayerView *)playerView;
+
+/*!
+ 	@method		playerViewDidStartPictureInPicture:
+ 	@param		playerView
+ 				The player view.
+ 	@abstract	Delegate can implement this method to be notified when Picture in Picture did start.
+ */
+- (void)playerViewDidStartPictureInPicture:(AVPlayerView *)playerView;
+
+/*!
+ 	@method		playerView:failedToStartPictureInPictureWithError:
+ 	@param		playerView
+ 				The player view.
+ 	@param		error
+ 				An error describing why it failed.
+ 	@abstract	Delegate can implement this method to be notified when Picture in Picture failed to start.
+ */
+- (void)playerView:(AVPlayerView *)playerView failedToStartPictureInPictureWithError:(NSError *)error;
+
+/*!
+ 	@method		playerViewWillStopPictureInPicture:
+ 	@param		playerView
+ 				The player view.
+ 	@abstract	Delegate can implement this method to be notified when Picture in Picture will stop.
+ */
+- (void)playerViewWillStopPictureInPicture:(AVPlayerView *)playerView;
+
+/*!
+ 	@method		playerViewDidStopPictureInPicture:
+ 	@param		playerView
+ 				The player view.
+ 	@abstract	Delegate can implement this method to be notified when Picture in Picture did stop.
+ */
+- (void)playerViewDidStopPictureInPicture:(AVPlayerView *)playerView;
+
+/*!
+ 	@method		playerView:restoreUserInterfaceForPictureInPictureStopWithCompletionHandler:
+ 	@param		playerView
+ 				The player view.
+ 	@param		completionHandler
+ 				The completion handler the delegate needs to call after restore.
+ 	@abstract	Delegate can implement this method to restore the user interface before Picture in Picture stops.
+ */
+- (void)playerView:(AVPlayerView *)playerView restoreUserInterfaceForPictureInPictureStopWithCompletionHandler:(void (^)(BOOL restored))completionHandler;
+
+/*!
+ 	@method		playerViewShouldAutomaticallyDismissAtPictureInPictureStart:
+ 	@param		playerView
+ 				The player view.
+ 	@abstract	Delegate can implement this method and return NO to prevent player view from automatically being miniaturized or losing focus when Picture in Picture starts.
+ */
+- (BOOL)playerViewShouldAutomaticallyDismissAtPictureInPictureStart:(AVPlayerView *)playerView;
+
+@end
+
 NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AVKit.framework/Headers/AVRoutePickerView.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AVKit.framework/Headers/AVRoutePickerView.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AVKit.framework/Headers/AVRoutePickerView.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AVKit.framework/Headers/AVRoutePickerView.h	2019-05-22 05:04:43.000000000 -0400
@@ -0,0 +1,103 @@
+/*
+	File:  AVRoutePickerView.h
+	
+	Framework:  AVKit
+	
+	Copyright © 2017 Apple Inc. All rights reserved.
+	
+ */
+
+#import <AVFoundation/AVFoundation.h>
+#import <Cocoa/Cocoa.h>
+
+@protocol AVRoutePickerViewDelegate;
+
+NS_ASSUME_NONNULL_BEGIN
+
+/*!
+ 	@constant	AVRoutePickerViewButtonStateNormal
+				Normal or default state of the picker.
+ 	@constant	AVRoutePickerViewButtonStateNormalHighlighted
+ 				Highlighted state of the picker. The picker has this state when a mouse-down event occurs inside the button. It loses this highlight when a mouse-up event occurs.
+ 	@constant	AVRoutePickerViewButtonStateActive
+ 				Active state of the picker. The picker has this state when AirPlay is active.
+ 	@constant	AVRoutePickerViewButtonStateActiveHighlighted
+ 				Highlighted state of the active picker. The picker has this state when it is highlighted and AirPlay is active.
+ */
+typedef NS_ENUM(NSInteger, AVRoutePickerViewButtonState) {
+	AVRoutePickerViewButtonStateNormal,
+	AVRoutePickerViewButtonStateNormalHighlighted,
+	AVRoutePickerViewButtonStateActive,
+	AVRoutePickerViewButtonStateActiveHighlighted
+} NS_SWIFT_NAME(AVRoutePickerView.ButtonState) API_AVAILABLE(macos(10.15));
+
+/*!
+	@class		AVRoutePickerView
+	@abstract	AVRoutePickerView is a subclass of NSView that displays controls for picking playback routes.
+ */
+
+API_AVAILABLE(macos(10.15))
+@interface AVRoutePickerView : NSView
+
+/*!
+	@property	delegate
+	@abstract	The route picker view's delegate.
+ */
+@property (nonatomic, nullable, weak) id<AVRoutePickerViewDelegate> delegate;
+
+/*!
+	@method		routePickerButtonColorForState:
+	@param		state
+				The state for which to get the picker button color.
+	@abstract	Returns the color of the picker button for a given state.
+ */
+- (NSColor *)routePickerButtonColorForState:(AVRoutePickerViewButtonState)state;
+
+/*!
+	@method		setRoutePickerButtonColor:forState:
+	@param		color
+				The color the button should have for a given state.
+	@param		state
+				The state for which to set the color of the button image.
+	@abstract	Sets the color of the picker button for a given state.
+	@discussion	If set to nil, the default color will be used for the given state.
+ */
+- (void)setRoutePickerButtonColor:(nullable NSColor *)color forState:(AVRoutePickerViewButtonState)state;
+
+/*!
+	@property	routePickerButtonBordered
+	@abstract	Whether or not the picker button has a border. Default is YES.
+ */
+@property (nonatomic, getter = isRoutePickerButtonBordered) BOOL routePickerButtonBordered;
+
+/*!
+ 	@property 	player
+ 	@abstract	The player for which to perform routing operations.
+ */
+@property (nonatomic, nullable) AVPlayer *player;
+
+@end
+
+
+/*!
+	@protocol	AVRoutePickerViewDelegate
+	@abstract	Defines an interface for delegates of AVRoutePickerView.
+ */
+@protocol AVRoutePickerViewDelegate <NSObject>
+@optional
+
+/*!
+	@method		routePickerViewWillBeginPresentingRoutes:
+	@abstract	Informs the delegate that the route picker view will start presenting routes to the user.
+ */
+- (void)routePickerViewWillBeginPresentingRoutes:(AVRoutePickerView *)routePickerView;
+
+/*!
+	@method		routePickerViewDidEndPresentingRoutes:
+	@abstract	Informs the delegate that the route picker view finished presenting routes to the user.
+ */
+- (void)routePickerViewDidEndPresentingRoutes:(AVRoutePickerView *)routePickerView;
+
+@end
+
+NS_ASSUME_NONNULL_END

```