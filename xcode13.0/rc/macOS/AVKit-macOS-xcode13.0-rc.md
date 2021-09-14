#AVKit.framework

``` diff
diff -ruN /Applications/Xcode_13.0.0-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AVKit.framework/Headers/AVKit.h /Applications/Xcode_13.0.0-rc.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AVKit.framework/Headers/AVKit.h
--- /Applications/Xcode_13.0.0-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AVKit.framework/Headers/AVKit.h	2021-08-02 03:14:20.000000000 -0400
+++ /Applications/Xcode_13.0.0-rc.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AVKit.framework/Headers/AVKit.h	2021-03-16 04:44:08.000000000 -0400
@@ -9,39 +9,17 @@
 	
  */
 
-#import <Availability.h>
-#import <TargetConditionals.h>
-
-#if TARGET_OS_OSX || TARGET_OS_MACCATALYST
 #import <AVKit/AVKitDefines.h>
-#if __has_include(<AVKit/AVKitCore.h>)
-#import <AVKit/AVKitCore.h>
-#else
-#import <AVKit/AVKitCore.h>
-#endif // __has_include(<AVKit/AVKitCore.h>)
-
-#else
-#import <AVKit/AVKitDefines.h>
-
-#endif // TARGET_OS_OSX || TARGET_OS_MACCATALYST
-
 
 #if TARGET_OS_IPHONE
 #import <AVKit/AVError.h>
 #import <AVKit/AVPictureInPictureController.h>
-#import <AVKit/AVPictureInPictureController_AVSampleBufferDisplayLayerSupport.h>
-#import <AVKit/AVPictureInPictureController_VideoCallSupport.h>
 #import <AVKit/AVPlayerItem+AVKitAdditions.h>
 #import <AVKit/AVPlayerViewController.h>
 #import <AVKit/AVPlaybackRouteSelecting.h>
-#import <AVKit/AVRoutePickerView.h>
-
 #else
-
 #import <AVKit/AVCaptureView.h>
 #import <AVKit/AVPictureInPictureController.h>
-#import <AVKit/AVPictureInPictureController_AVSampleBufferDisplayLayerSupport.h>
 #import <AVKit/AVPlayerView.h>
-#import <AVKit/AVRoutePickerView.h>
-
 #endif // TARGET_OS_IPHONE
+#import <AVKit/AVRoutePickerView.h>
diff -ruN /Applications/Xcode_13.0.0-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AVKit.framework/Headers/AVKitCore.h /Applications/Xcode_13.0.0-rc.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AVKit.framework/Headers/AVKitCore.h
--- /Applications/Xcode_13.0.0-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AVKit.framework/Headers/AVKitCore.h	2021-08-02 03:14:20.000000000 -0400
+++ /Applications/Xcode_13.0.0-rc.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AVKit.framework/Headers/AVKitCore.h	1969-12-31 19:00:00.000000000 -0500
@@ -1,9 +0,0 @@
-//
-//  AVKitCore.h
-//  AVKitCore
-//
-//  Created by Jake DesJarlais on 10/29/20.
-//  Copyright © 2020 Apple Inc. All rights reserved.
-//
-
-#import <AVKit/AVKitDefines.h>
diff -ruN /Applications/Xcode_13.0.0-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AVKit.framework/Headers/AVKitDefines.h /Applications/Xcode_13.0.0-rc.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AVKit.framework/Headers/AVKitDefines.h
--- /Applications/Xcode_13.0.0-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AVKit.framework/Headers/AVKitDefines.h	2021-08-07 05:20:38.000000000 -0400
+++ /Applications/Xcode_13.0.0-rc.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AVKit.framework/Headers/AVKitDefines.h	2021-03-16 04:44:08.000000000 -0400
@@ -1,4 +1,3 @@
-#if !__has_include(<AVKitCore/AVKitDefines.h>)
 /*
 	File:  AVKitDefines.h
 	
@@ -16,17 +15,3 @@
 #else
 #define AVKIT_EXTERN	extern __attribute__((visibility ("default")))
 #endif
-
-#if !TARGET_IS_AVKITMACHELPER
-#define AVKIT_ONLY_EXTERN AVKIT_EXTERN
-#define AVKIT_ONLY_API_AVAILABLE(...) API_AVAILABLE(__VA_ARGS__)
-#else
-#define AVKIT_ONLY_EXTERN extern __attribute__((visibility ("hidden")))
-#define AVKIT_ONLY_API_AVAILABLE(...)
-#endif
-
-#define PLATFORM_SUPPORTS_AVKITCORE (TARGET_OS_OSX || TARGET_OS_MACCATALYST)
-
-#else
-#import <AVKitCore/AVKitDefines.h>
-#endif
diff -ruN /Applications/Xcode_13.0.0-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AVKit.framework/Headers/AVPictureInPictureController.h /Applications/Xcode_13.0.0-rc.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AVKit.framework/Headers/AVPictureInPictureController.h
--- /Applications/Xcode_13.0.0-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AVKit.framework/Headers/AVPictureInPictureController.h	2021-08-07 05:20:38.000000000 -0400
+++ /Applications/Xcode_13.0.0-rc.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AVKit.framework/Headers/AVPictureInPictureController.h	2021-08-03 21:53:06.000000000 -0400
@@ -12,7 +12,6 @@
 
 #import <AVKit/AVKitDefines.h>
 
-
 NS_ASSUME_NONNULL_BEGIN
 
 #if TARGET_OS_IPHONE
@@ -22,7 +21,6 @@
 @class NSImage;
 #endif // TARGET_OS_IPHONE
 
-@class AVPictureInPictureControllerContentSource;
 @protocol AVPictureInPictureControllerDelegate;
 
 /*!
@@ -83,26 +81,12 @@
 #endif // TARGET_OS_IPHONE
 
 /*!
-	@method     initWithContentSource:
-	@param      contentSource
-				The content source to be shown in Picture in Picture.
-	@abstract   Use this initializer for content that may be a sample buffer display layer or a player layer.
- */
-- (instancetype)initWithContentSource:(AVPictureInPictureControllerContentSource *)contentSource API_AVAILABLE(ios(15.0), tvos(15.0), macos(12.0)) API_UNAVAILABLE(watchos) NS_DESIGNATED_INITIALIZER;
-
-/*!
-	@method		initWithPlayerLayer:
-	@param		playerLayer
-				The player layer from which to source the media content for the Picture in Picture controller.
-	@abstract	Initialize the picture in picture controller with a player layer.
+ @method		initWithPlayerLayer:
+ @param			playerLayer
+ 				The player layer from which to source the media content for the Picture in Picture controller.
+ @abstract		Designated initializer.
  */
-- (nullable instancetype)initWithPlayerLayer:(AVPlayerLayer *)playerLayer;
-
-/*!
-	@property   contentSource
-	@abstract   The receiver's content source. Can be changed while Picture in Picture is active, but the new content source must be ready for display (in the case of AVPlayerLayer, that means AVPlayerLayer.isReadyForDisplay must return YES), otherwise Picture in Picture will stop.
- */
-@property (nonatomic, strong, nullable) AVPictureInPictureControllerContentSource *contentSource API_AVAILABLE(ios(15.0), tvos(15.0), macos(12.0)) API_UNAVAILABLE(watchos);
+- (nullable instancetype)initWithPlayerLayer:(AVPlayerLayer *)playerLayer NS_DESIGNATED_INITIALIZER;
 
 /*!
 	@property	playerLayer
@@ -162,42 +146,6 @@
  */
 @property (nonatomic) BOOL requiresLinearPlayback API_AVAILABLE(ios(14.0), macos(11.0), tvos(14.0)) API_UNAVAILABLE(watchos);
 
-/*!
-	@property    canStartPictureInPictureAutomaticallyFromInline
-	@abstract    Indicates whether Picture in Picture should be allowed to start automatically when transitioning to background when the receiver’s content is embedded inline. Default is NO.
-	@discussion  This property must only be set to YES for content intended to be the user's primary focus.
- */
-@property (nonatomic) BOOL canStartPictureInPictureAutomaticallyFromInline API_AVAILABLE(ios(14.2)) API_UNAVAILABLE(watchos, tvos, macos);
-
-@end
-
-
-/*!
-	@class      AVPictureInPictureControllerContentSource
-	@abstract   A content source for AVPictureInPictureController.
-	@discussion Create a content source with an appropriate layer, and use it to initialize the AVPictureInPictureController.
- */
-API_AVAILABLE(ios(15.0), tvos(15.0), macos(12.0)) API_UNAVAILABLE(watchos)
-NS_SWIFT_NAME(AVPictureInPictureController.ContentSource)
-@interface AVPictureInPictureControllerContentSource : NSObject
-
-- (instancetype)init NS_UNAVAILABLE;
-+ (instancetype)new NS_UNAVAILABLE;
-
-/*!
-	@method     initWithPlayerLayer:
-	@param      playerLayer
-				The player layer to be shown in Picture in Picture.
-	@abstract   Use this initializer for a content source with a player layer.
-*/
-- (instancetype)initWithPlayerLayer:(AVPlayerLayer *)playerLayer;
-
-/*!
-	@property   playerLayer
-	@abstract   The receiver's player layer.
-*/
-@property (nonatomic, nullable, readonly) AVPlayerLayer *playerLayer;
-
 @end
 
 
diff -ruN /Applications/Xcode_13.0.0-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AVKit.framework/Headers/AVPictureInPictureController_AVSampleBufferDisplayLayerSupport.h /Applications/Xcode_13.0.0-rc.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AVKit.framework/Headers/AVPictureInPictureController_AVSampleBufferDisplayLayerSupport.h
--- /Applications/Xcode_13.0.0-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AVKit.framework/Headers/AVPictureInPictureController_AVSampleBufferDisplayLayerSupport.h	2021-08-07 05:20:37.000000000 -0400
+++ /Applications/Xcode_13.0.0-rc.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AVKit.framework/Headers/AVPictureInPictureController_AVSampleBufferDisplayLayerSupport.h	1969-12-31 19:00:00.000000000 -0500
@@ -1,135 +0,0 @@
-/*
-	File: AVPictureInPictureController_AVSampleBufferDisplayLayerSupport.h
- 
-	Framework: AVKit
- 
-	Copyright © 2020 Apple Inc. All rights reserved.
- */
-
-#import <AVFoundation/AVSampleBufferDisplayLayer.h>
-#import <AVKit/AVPictureInPictureController.h>
-
-NS_ASSUME_NONNULL_BEGIN
-
-@class AVPictureInPictureControllerContentSource;
-@class AVPictureInPicturePlaybackState;
-@protocol AVPictureInPictureSampleBufferPlaybackDelegate;
-
-@interface AVPictureInPictureController ()
-
-/*!
-	@method		invalidatePlaybackState
-	@abstract	Informs Picture in Picture controller that it should request an updated playback state from its sampleBufferPlaybackDelegate.
-	@discussion	This should always be called whenever playback is paused or unpaused, or the underlying content duration changes.
-*/
-- (void)invalidatePlaybackState API_AVAILABLE(ios(15.0), tvos(15.0), macos(12.0)) API_UNAVAILABLE(watchos);
-
-@end
-
-
-/*!
-	@protocol	AVPictureInPictureSampleBufferPlaybackDelegate
-	@abstract	A protocol for controlling playback from an AVSampleBufferDisplayLayer in Picture in Picture.
-*/
-API_AVAILABLE(ios(15.0), tvos(15.0), macos(12.0)) API_UNAVAILABLE(watchos)
-@protocol AVPictureInPictureSampleBufferPlaybackDelegate <NSObject>
-
-/*!
-	@method		pictureInPictureController:setPlaying:
-	@param		pictureInPictureController
-				The Picture in Picture controller.
-	@param		playing
-				Whether the content should play or pause.
-	@abstract	Informs delegate that the user initiated a request to play or pause the content.
-*/
-- (void)pictureInPictureController:(AVPictureInPictureController *)pictureInPictureController setPlaying:(BOOL)playing NS_SWIFT_NAME(pictureInPictureController(_:setPlaying:));
-
-/*!
-	@method		pictureInPictureControllerTimeRangeForPlayback:
-	@param		pictureInPictureController
-				The Picture in Picture controller.
-	@abstract	Allows delegate to inform Picture in Picture controller of the current playable time range. May be called multiple times during playback. Time ranges with finite duration should always contain the current time of the sample buffer display layer's timebase.
-	@discussion	Clients should return a time range with a duration of kCMTimeInfinity to indicate live content. When there is no content to play, they should return kCMTimeRangeInvalid. This method will be called whenever -[AVPictureInPictureController invalidatePlaybackState] is called and at other times as needed by the system.
-	@returns	A CMTimeRange indicating the content's time range.
-*/
-- (CMTimeRange)pictureInPictureControllerTimeRangeForPlayback:(AVPictureInPictureController *)pictureInPictureController NS_SWIFT_NAME(pictureInPictureControllerTimeRangeForPlayback(_:));
-
-/*!
-	@method		pictureInPictureControllerIsPlaybackPaused:
-	@param		pictureInPictureController
-				The Picture in Picture controller.
-	@abstract	Allows delegate to indicate whether the playback UI should reflect a playing or paused state, regardless of what the current playback rate might be. May be called multiple times during playback.
-	@discussion	This method will be called whenever -[AVPictureInPictureController invalidatePlaybackState] is called and at other times as needed by the system.
-	@returns	A boolean value indicating whether or not the playback UI should indicate playback has been paused or is playing.
-*/
-- (BOOL)pictureInPictureControllerIsPlaybackPaused:(AVPictureInPictureController *)pictureInPictureController NS_SWIFT_NAME(pictureInPictureControllerIsPlaybackPaused(_:));
-
-/*!
-	@method		pictureInPictureController:didTransitionToRenderSize:
-	@param		pictureInPictureController
-				The Picture in Picture controller.
-	@param		newRenderSize
-				The rendered size, in pixels, of Picture in Picture content.
-	@abstract	This method is called when the system Picture in Picture window changes size. Delegate take the new render size and AVPictureInPictureController.isPictureInPictureActive into account when choosing media variants in order to avoid uncessary decoding overhead.
-*/
-- (void)pictureInPictureController:(AVPictureInPictureController *)pictureInPictureController didTransitionToRenderSize:(CMVideoDimensions)newRenderSize NS_SWIFT_NAME(pictureInPictureController(_:didTransitionToRenderSize:));
-
-/*!
-	@method		pictureInPictureController:skipByInterval:completionHandler:
-	@param		pictureInPictureController
-				The Picture in Picture controller.
-	@param		skipInterval
-				The interval by which to skip playback.
-	@param		completionHandler
-				A closure that must be invoked to indicate that the skip operation has completed.
-	@abstract	Informs delegate that the user has requested skipping forward or backward by the time indicated by the interval.
-	@discussion	Clients may choose to seek by a different interval for efficiency reasons (for example, seeking to a keyframe) or if the requested interval falls outside of the playable timeline. Clients must invoke the completion handler to indicate the seek operation has finished or failed. By the time the completion handler has been invoked, the timebase should reflect the current time and playback rate. Failure to invoke this completion handler is an application error and will result in playback UI permanently stuck in a “seeking” state.
-*/
-- (void)pictureInPictureController:(AVPictureInPictureController *)pictureInPictureController skipByInterval:(CMTime)skipInterval completionHandler:(void (^)(void))completionHandler NS_SWIFT_NAME(pictureInPictureController(_:skipByInterval:completion:));
-
-
-@optional
-
-/*!
-	@method		pictureInPictureControllerShouldProhibitBackgroundAudioPlayback:
-	@param		pictureInPictureController
-				The Picture in Picture controller.
-	@abstract	Allows the delegate to indicate whether background audio playback should always be prohibited.
-	@discussion	If implemented, this optional method will be called once for each invocation of invalidatePlaybackState to allow the delegate to indicate whether or not audio playback should be prohibited when the picture in picture window is in the background.
- 
-				Note that background in this context has a seperate meaning from application background used in UIKit. Here, background defines the state of the picture in picture window itself rather than the application.
-	@returns	A boolean value indicating whether or not background audio playback is always prohibited.
-*/
-- (BOOL)pictureInPictureControllerShouldProhibitBackgroundAudioPlayback:(AVPictureInPictureController *)pictureInPictureController NS_SWIFT_NAME(pictureInPictureControllerShouldProhibitBackgroundAudioPlayback(_:));
-
-@end
-
-
-API_AVAILABLE(ios(15.0), tvos(15.0), macos(12.0)) API_UNAVAILABLE(watchos)
-@interface AVPictureInPictureControllerContentSource (AVSampleBufferDisplayLayerSupport)
-
-/*!
-	@method		initWithSampleBufferDisplayLayer:
-	@param		sampleBufferDisplayLayer
-				The sample buffer display layer to be shown in Picture in Picture.
-	@param		playbackDelegate
-				The playback delegate for controlling sample buffer display layer's playback in Picture in Picture.
-	@abstract	Use this initializer for a content source with a sample buffer display layer and playback delegate.
-*/
-- (instancetype)initWithSampleBufferDisplayLayer:(AVSampleBufferDisplayLayer *)sampleBufferDisplayLayer playbackDelegate:(id<AVPictureInPictureSampleBufferPlaybackDelegate>)playbackDelegate;
-
-/*!
-	@property	sampleBufferDisplayLayer
-	@abstract	The receiver's sample buffer display layer.
-*/
-@property (nonatomic, nullable, readonly) AVSampleBufferDisplayLayer *sampleBufferDisplayLayer;
-
-/*!
-	@property	sampleBufferPlaybackDelegate
-	@abstract	The receiver's sample buffer playback delegate.
-*/
-@property (nonatomic, nullable, weak, readonly) id<AVPictureInPictureSampleBufferPlaybackDelegate> sampleBufferPlaybackDelegate;
-
-@end
-
-NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_13.0.0-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AVKit.framework/Headers/AVPlayerView.h /Applications/Xcode_13.0.0-rc.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AVKit.framework/Headers/AVPlayerView.h
--- /Applications/Xcode_13.0.0-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AVKit.framework/Headers/AVPlayerView.h	2021-08-07 05:20:38.000000000 -0400
+++ /Applications/Xcode_13.0.0-rc.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AVKit.framework/Headers/AVPlayerView.h	2021-08-03 21:49:24.000000000 -0400
@@ -10,19 +10,13 @@
 #import <AppKit/AppKit.h>
 #import <AVFoundation/AVFoundation.h>
 
-
 NS_ASSUME_NONNULL_BEGIN
 
-@protocol AVPlayerViewDelegate;
-@protocol AVPlayerViewPictureInPictureDelegate;
-
-
-// MARK: -
-
 /*!
 	@class		AVPlayerView
 	@abstract	AVPlayerView is a subclass of NSView that can be used to display the visual content of an AVPlayer object and the standard playback controls.
  */
+
 API_AVAILABLE(macosx(10.9))
 @interface AVPlayerView : NSView
 
@@ -55,7 +49,6 @@
 /*!
 	@property	controlsStyle
 	@abstract	The style of the playback controls pane currently associated with the view.
- 	@discussion	After macOS 11, the floating style controls will always be used when presenting in fullscreen and AVPlayerViewControlsStyleNone is not specified.
  */
 @property AVPlayerViewControlsStyle controlsStyle;
 
@@ -90,17 +83,9 @@
  */
 @property BOOL updatesNowPlayingInfoCenter API_AVAILABLE(macosx(10.13));
 
-/*!
-	@property	delegate
-	@abstract	The receiver's delegate.
- */
-@property (nonatomic, readwrite, nullable, weak) id<AVPlayerViewDelegate> delegate API_AVAILABLE(macos(12.0));
-
 @end
 
 
-// MARK: -
-
 @interface AVPlayerView (AVPlayerViewCustomization)
 
 /*!
@@ -136,8 +121,6 @@
 @end
 
 
-// MARK: -
-
 @interface AVPlayerView (AVPlayerViewTrimming)
 
 /*!
@@ -168,8 +151,6 @@
 @end
 
 
-// MARK: -
-
 @interface AVPlayerView (AVPlayerViewChapterIndicator)
 
 /*!
@@ -185,7 +166,7 @@
 @end
 
 
-// MARK: -
+@protocol AVPlayerViewPictureInPictureDelegate;
 
 @interface AVPlayerView (AVPlayerViewPictureInPictureSupport)
 
@@ -204,63 +185,6 @@
 @end
 
 
-// MARK: -
-
-/*!
-	@protocol	AVPlayerViewDelegate
-	@abstract	A protocol for delegates of AVPlayerView.
- */
-API_AVAILABLE(macos(12.0))
-@protocol AVPlayerViewDelegate <NSObject>
-@optional
-
-/*!
-	@method		playerViewWillEnterFullScreen:
-	@param		playerView
-				The player view.
-	@abstract	The delegate can implement this method to be notified when the AVPlayerView will enter full screen.
- */
-- (void)playerViewWillEnterFullScreen:(AVPlayerView *)playerView;
-
-/*!
-	@method		playerViewDidEnterFullScreen:
-	@param		playerView
-				The player view.
-	@abstract	The delegate can implement this method to be notified when the AVPlayerView did enter full screen.
- */
-- (void)playerViewDidEnterFullScreen:(AVPlayerView *)playerView;
-
-/*!
-	@method		playerViewWillExitFullScreen:
-	@param		playerView
-				The player view.
-	@abstract	The delegate can implement this method to be notified when the AVPlayerView will exit full screen.
- */
-- (void)playerViewWillExitFullScreen:(AVPlayerView *)playerView;
-
-/*!
-	@method		playerViewDidExitFullScreen:
-	@param		playerView
-				The player view.
-	@abstract	The delegate can implement this method to be notified when the AVPlayerView did exit full screen.
- */
-- (void)playerViewDidExitFullScreen:(AVPlayerView *)playerView;
-
-/*!
-	@method		playerView:restoreUserInterfaceForFullScreenExitWithCompletionHandler:
-	@param		playerView
-				The player view.
-	@param		completionHandler
- 				The completion handler the delegate must call after restoring the interface for an exit full screen transition.
-	@abstract	The delegate can implement this method to restore the user interface before exiting fullscreen.
- */
-- (void)playerView:(AVPlayerView *)playerView restoreUserInterfaceForFullScreenExitWithCompletionHandler:(void (^)(BOOL restored))completionHandler;
-
-@end
-
-
-// MARK: -
-
 API_AVAILABLE(macos(10.15))
 @protocol AVPlayerViewPictureInPictureDelegate <NSObject>
 @optional
diff -ruN /Applications/Xcode_13.0.0-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AVKit.framework/Headers/AVRoutePickerView.h /Applications/Xcode_13.0.0-rc.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AVKit.framework/Headers/AVRoutePickerView.h
--- /Applications/Xcode_13.0.0-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AVKit.framework/Headers/AVRoutePickerView.h	2021-08-07 05:20:38.000000000 -0400
+++ /Applications/Xcode_13.0.0-rc.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AVKit.framework/Headers/AVRoutePickerView.h	2021-08-03 21:49:24.000000000 -0400
@@ -10,18 +10,10 @@
 #import <AVFoundation/AVFoundation.h>
 #import <Cocoa/Cocoa.h>
 
-#import <AVKit/AVKitDefines.h>
-
-
 @protocol AVRoutePickerViewDelegate;
 
 NS_ASSUME_NONNULL_BEGIN
 
-#if TARGET_IS_AVKITMACHELPER
-#define AVRoutePickerView AVMacHelperRoutePickerView
-#endif // TARGET_IS_AVKITMACHELPER
-
-
 /*!
  	@constant	AVRoutePickerViewButtonStateNormal
 				Normal or default state of the picker.
@@ -44,7 +36,7 @@
 	@abstract	AVRoutePickerView is a subclass of NSView that displays controls for picking playback routes.
  */
 
-AVKIT_ONLY_API_AVAILABLE(macos(10.15))
+API_AVAILABLE(macos(10.15))
 @interface AVRoutePickerView : NSView
 
 /*!

```