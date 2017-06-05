#AVKit.framework

``` diff
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVKit.framework/Headers/AVContentProposal.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVKit.framework/Headers/AVContentProposal.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVKit.framework/Headers/AVContentProposal.h	2016-08-11 00:50:28.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVKit.framework/Headers/AVContentProposal.h	2017-05-22 00:05:33.000000000 -0400
@@ -21,7 +21,7 @@
 	@abstract	AVContentProposal describes content proposed to follow the current item (for example, the next episode of the same series).
  */
 
-NS_CLASS_AVAILABLE_IOS(10_0)
+API_AVAILABLE(tvos(10.0))
 @interface AVContentProposal : NSObject <NSCopying>
 
 /*!
@@ -90,7 +90,7 @@
 	@description When null, no content will be proposed following this item. Only one item can have proposed "next" content at a time. Clients should also implement the AVPlayerViewControllerDelegate
  method 'playerViewController:didAcceptProposal:'.
  */
-@property (nonatomic, nullable) AVContentProposal *nextContentProposal NS_AVAILABLE_IOS(10_0);
+@property (nonatomic, nullable) AVContentProposal *nextContentProposal API_AVAILABLE(tvos(10.0));
 
 @end
 
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVKit.framework/Headers/AVContentProposalViewController.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVKit.framework/Headers/AVContentProposalViewController.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVKit.framework/Headers/AVContentProposalViewController.h	2016-08-11 00:50:28.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVKit.framework/Headers/AVContentProposalViewController.h	2017-05-22 00:05:33.000000000 -0400
@@ -19,7 +19,7 @@
 	AVContentProposalActionDefer
 };
 
-NS_CLASS_AVAILABLE_IOS(10_0)
+API_AVAILABLE(tvos(10.0))
 @interface AVContentProposalViewController : UIViewController
 
 /*!
@@ -78,7 +78,7 @@
 	@abstract The view controller responsible for the presentation of content proposals.
 	@discussion This should be set to a custom subclass of AVContentProposalViewController.
  */
-@property (nonatomic, null_resettable) __kindof AVContentProposalViewController *contentProposalViewController NS_AVAILABLE_IOS(10_0);
+@property (nonatomic, null_resettable) __kindof AVContentProposalViewController *contentProposalViewController API_AVAILABLE(tvos(10.0));
 
 @end
 
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVKit.framework/Headers/AVInterstitialTimeRange.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVKit.framework/Headers/AVInterstitialTimeRange.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVKit.framework/Headers/AVInterstitialTimeRange.h	2016-08-11 00:50:28.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVKit.framework/Headers/AVInterstitialTimeRange.h	2017-05-22 00:05:33.000000000 -0400
@@ -18,7 +18,7 @@
 	@discussion	An AVInterstitialTimeRange identifies a portion of an asset as an interstitial. When the asset is presented, the time range of this interstitial content will be collapsed in the user interface timeline to a single dot, scrubbing will skip over this range, and the duration will be subtracted from the time remaining in the video as displayed to the user.
  */
 
-NS_CLASS_AVAILABLE_IOS(9_0)
+API_AVAILABLE(tvos(9.0))
 @interface AVInterstitialTimeRange : NSObject <NSCopying, NSSecureCoding>
 
 /*!
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVKit.framework/Headers/AVNavigationMarkersGroup.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVKit.framework/Headers/AVNavigationMarkersGroup.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVKit.framework/Headers/AVNavigationMarkersGroup.h	2016-08-11 00:50:28.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVKit.framework/Headers/AVNavigationMarkersGroup.h	2017-05-22 00:05:33.000000000 -0400
@@ -20,7 +20,7 @@
 	@abstract	AVNavigationMarkersGroup represents a group of navigation markers.
  */
 
-NS_CLASS_AVAILABLE_IOS(9_0)
+API_AVAILABLE(tvos(9.0))
 @interface AVNavigationMarkersGroup : NSObject
 
 /*!
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVKit.framework/Headers/AVPlayerItem.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVKit.framework/Headers/AVPlayerItem.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVKit.framework/Headers/AVPlayerItem.h	2016-11-07 19:35:53.000000000 -0500
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVKit.framework/Headers/AVPlayerItem.h	2017-05-22 00:02:45.000000000 -0400
@@ -12,8 +12,6 @@
 
 NS_ASSUME_NONNULL_BEGIN
 
-#define AVKIT_DEPRECATED __attribute__((deprecated))
-
 @class AVInterstitialTimeRange;
 @class AVMetadataItem;
 @class AVNavigationMarkersGroup;
@@ -23,20 +21,47 @@
  @constant AVKitMetadataIdentifierExternalContentIdentifier
  @abstract AVKit will publish the value of this metadata item to MPNowPlayingInfoPropertyExternalContentIdentifier.
  */
-AVKIT_EXTERN NSString *const AVKitMetadataIdentifierExternalContentIdentifier NS_AVAILABLE_IOS(10_1);
+AVKIT_EXTERN NSString *const AVKitMetadataIdentifierExternalContentIdentifier API_AVAILABLE(tvos(10.1));
 
 /*!
  @constant AVKitMetadataIdentifierExternalUserProfileIdentifier
  @abstract AVKit will publish the value of this metadata item to MPNowPlayingInfoPropertyExternalUserProfileIdentifier.
  */
-AVKIT_EXTERN NSString *const AVKitMetadataIdentifierExternalUserProfileIdentifier NS_AVAILABLE_IOS(10_1);
+AVKIT_EXTERN NSString *const AVKitMetadataIdentifierExternalUserProfileIdentifier API_AVAILABLE(tvos(10.1));
 
 /*!
  @constant AVKitMetadataIdentifierPlaybackProgress
  @abstract AVKit will publish the value of this metadata item to MPNowPlayingInfoPropertyPlaybackProgress.
  */
-AVKIT_EXTERN NSString *const AVKitMetadataIdentifierPlaybackProgress NS_AVAILABLE_IOS(10_1);
+AVKIT_EXTERN NSString *const AVKitMetadataIdentifierPlaybackProgress API_AVAILABLE(tvos(10.1));
+
+/*!
+ @constant AVKitMetadataIdentifierExactStartDate
+ @abstract The starting date for a live stream.
+ @discussion This is an exact date; for rough estimates, use AVKitMetadataIdentifierApproximateStartDate.
+ */
+AVKIT_EXTERN NSString *const AVKitMetadataIdentifierExactStartDate API_AVAILABLE(tvos(11.0));
+
+/*!
+ @constant AVKitMetadataIdentifierApproximateStartDate
+ @abstract The approximate starting date for a live stream.
+ @discussion This is an estimate; when the exact date is known, use AVKitMetadataIdentifierExactStartDate. No starting time will be displayed in the user interface, but the transport time scale will be adjusted to reflect the estimate.
+ */
+AVKIT_EXTERN NSString *const AVKitMetadataIdentifierApproximateStartDate API_AVAILABLE(tvos(11.0));
+
+/*!
+ @constant AVKitMetadataIdentifierExactEndDate
+ @abstract The ending date for a live stream.
+ @discussion This is an exact date; for rough estimates, use AVKitMetadataIdentifierApproximateEndDate.
+ */
+AVKIT_EXTERN NSString *const AVKitMetadataIdentifierExactEndDate API_AVAILABLE(tvos(11.0));
 
+/*!
+ @constant AVKitMetadataIdentifierApproximateEndDate
+ @abstract The approximate ending date for a live stream.
+ @discussion This is an estimate; when the exact date is known, use AVKitMetadataIdentifierExactEndDate. No ending time will be displayed in the user interface, but the transport time scale will be adjusted to reflect the estimate.
+ */
+AVKIT_EXTERN NSString *const AVKitMetadataIdentifierApproximateEndDate API_AVAILABLE(tvos(11.0));
 
 @interface AVPlayerItem (AVPlayerViewControllerAdditions)
 
@@ -83,14 +108,14 @@
 	@abstract	An array of BCP 47 language codes that supplements the list of subtitle options that will be presented to the user.
 	@discussion	This list is strictly for non-standard, application-rendered subtitles, that cannot be handled by AVFoundation. Most clients should not need to set this property. The application should implement the playerViewController:didSelectExternalSubtitleOptionLanguage: method of its AVPlayerViewControllerDelegate to be notified when one of these languages has been chosen by the user.
  */
-@property (nonatomic, copy) NSArray<NSString *> *externalSubtitleOptionLanguages NS_SWIFT_UNAVAILABLE("External subtitle options are not supported") AVKIT_DEPRECATED; /* BCP 47 language codes */
+@property (nonatomic, copy) NSArray<NSString *> *externalSubtitleOptionLanguages NS_SWIFT_UNAVAILABLE("External subtitle options are not supported") API_DEPRECATED("Not supported", tvos(9.0, 9.0)); /* BCP 47 language codes */
 
 /*!
 	@property	selectedExternalSubtitleOptionLanguage
 	@abstract	Specifies BCP 47 language code of the external subtitle option language marked in the user interface.
 	@discussion	If anything other than an external subtitle option is selected (including "Off"), then this property should be set to an empty string. If the value is not an empty string, it should be an element of the externalSubtitleOptionLanguages array.
  */
-@property (nonatomic, copy) NSString *selectedExternalSubtitleOptionLanguage NS_SWIFT_UNAVAILABLE("External subtitle options are not supported") AVKIT_DEPRECATED; /* BCP 47 language code */
+@property (nonatomic, copy) NSString *selectedExternalSubtitleOptionLanguage NS_SWIFT_UNAVAILABLE("External subtitle options are not supported") API_DEPRECATED("Not supported", tvos(9.0, 9.0)); /* BCP 47 language code */
 
 @end
 
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVKit.framework/Headers/AVPlayerViewController.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVKit.framework/Headers/AVPlayerViewController.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVKit.framework/Headers/AVPlayerViewController.h	2016-08-11 00:46:54.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVKit.framework/Headers/AVPlayerViewController.h	2017-05-22 00:02:45.000000000 -0400
@@ -3,7 +3,7 @@
 	
 	Framework:  AVKit
 	
-	Copyright © 2015-2016 Apple Inc. All rights reserved.
+	Copyright © 2015-2017 Apple Inc. All rights reserved.
  */
 
 #import <CoreMedia/CoreMedia.h>
@@ -17,13 +17,14 @@
 @class AVMediaSelectionGroup;
 @class AVInterstitialTimeRange;
 @protocol AVPlayerViewControllerDelegate;
+@protocol AVPlayerViewControllerAnimationCoordinator;
 
 /*!
 	@class		AVPlayerViewController
 	@abstract	AVPlayerViewController is a subclass of UIViewController that can be used to display the visual content of an AVPlayer object and the standard playback controls.
  */
 
-NS_CLASS_AVAILABLE_IOS(9_0)
+API_AVAILABLE(tvos(9.0))
 @interface AVPlayerViewController : UIViewController
 
 /*!
@@ -68,6 +69,12 @@
 @property (nonatomic, readonly, nullable) UIView *contentOverlayView;
 
 /*!
+	@property	unobscuredContentGuide
+	@abstract	A layout guide representing an area that will not be permanently obscured by fixed-position playback controls when they are visible.
+ */
+@property (nonatomic, readonly) UILayoutGuide *unobscuredContentGuide API_AVAILABLE(tvos(11.0));
+
+/*!
 	@property	delegate
 	@abstract	The object that acts as the delegate of the AVPlayerViewController.
  */
@@ -108,26 +115,52 @@
 
 @interface AVPlayerViewController (AVPlayerViewControllerSkippingBehavior)
 
-/*
+/*!
 	@property skippingBehavior
 	@abstract Specifies the behavior triggered by skipping gestures. AVPlayerViewControllerSkippingBehaviorDefault is the default value.
 	@discussion Use this property to override the default skipping behavior.
  */
-@property (nonatomic) AVPlayerViewControllerSkippingBehavior skippingBehavior NS_AVAILABLE_IOS(10_0);
+@property (nonatomic) AVPlayerViewControllerSkippingBehavior skippingBehavior API_AVAILABLE(tvos(10.0));
 
-/*
+/*!
 	@property skipForwardEnabled
 	@abstract Indicates whether forward-skipping is available.
 	@discussion This property affects the appearance of the forward-skipping indicator. The behavior associated with forward-skipping is identified by the skippingBehavior property.
  */
-@property (nonatomic, getter = isSkipForwardEnabled) BOOL skipForwardEnabled NS_AVAILABLE_IOS(10_0);
+@property (nonatomic, getter = isSkipForwardEnabled) BOOL skipForwardEnabled API_AVAILABLE(tvos(10.0));
 
-/*
+/*!
 	@property skipBackwardEnabled
 	@abstract Indicates whether backward-skipping is available.
 	@discussion This property affects the appearance of the backward-skipping indicator. The behavior associated with backward-skipping is identified by the skippingBehavior property.
  */
-@property (nonatomic, getter = isSkipBackwardEnabled) BOOL skipBackwardEnabled NS_AVAILABLE_IOS(10_0);
+@property (nonatomic, getter = isSkipBackwardEnabled) BOOL skipBackwardEnabled API_AVAILABLE(tvos(10.0));
+
+@end
+
+
+@interface AVPlayerViewController (AVPlayerViewControllerControls)
+
+/*!
+	@property	playbackControlsIncludeTransportBar
+	@abstract	Whether or not the receiver shows the transport bar and related controls during user interaction. Default is YES.
+	@discussion	Clients can set this property to NO, and set showsPlaybackControls to YES, to selectively prevent the transport bar from being displayed duration user interaction. Changing the value of this property does not immediately change the visiblity of the transport bar.
+ */
+@property (nonatomic) BOOL playbackControlsIncludeTransportBar API_AVAILABLE(tvos(11.0));
+
+/*!
+	@property	playbackControlsIncludeInfoViews
+	@abstract	Whether or not the receiver shows the views for video metadata, navigation markers, and playback settings when requested by the user. Default is YES.
+	@discussion Clients can set this property to NO, and showsPlaybackControls to YES, to selectively prevent the information and setting panels from being displayed. Changing the value of this property does not immediately change the visiblity of the info views.
+ */
+@property (nonatomic) BOOL playbackControlsIncludeInfoViews API_AVAILABLE(tvos(11.0));
+
+/*!
+	@property	customInfoViewController
+	@abstract	A view controller to be displayed alongside system-provided info and settings panels.
+	@discussion	Use this property to provide client-specific content and controls in an additional info view. Implement -preferredContentSize to provide the desired view size.
+ */
+@property (nonatomic, nullable) UIViewController *customInfoViewController API_AVAILABLE(tvos(11.0));
 
 @end
 
@@ -141,6 +174,31 @@
 @optional
 
 /*!
+	@method		playerViewControllerShouldDismiss:
+	@param		playerViewController
+				The player view controller.
+	@abstract	The delegate can implement this method to be notified when the player view controller is about to be dismissed.
+	@discussion	The player view controller will dismiss itself (with animation) if allowed and if it is possible to do so automatically. If the player view controller is embedded in another view, it may be necessary for the delegate to implement dismissal.
+ */
+- (BOOL)playerViewControllerShouldDismiss:(AVPlayerViewController *)playerViewController API_AVAILABLE(tvos(11.0));
+
+/*!
+	@method		playerViewControllerWillBeginDismissalTransition:
+	@param		playerViewController
+				The player view controller.
+	@abstract	The delegate can implement this method to be notified when the player view controller is being dismissed and is about to start the dismissal transition.
+ */
+- (void)playerViewControllerWillBeginDismissalTransition:(AVPlayerViewController *)playerViewController API_AVAILABLE(tvos(11.0));
+
+/*!
+	@method		playerViewControllerDidEndDismissalTransition:
+	@param		playerViewController
+				The player view controller.
+	@abstract	The delegate can implement this method to be notified when the player view controller is being dismissed and has completed the the dismissal transition.
+ */
+- (void)playerViewControllerDidEndDismissalTransition:(AVPlayerViewController *)playerViewController API_AVAILABLE(tvos(11.0));
+
+/*!
 	@method		playerViewController:willPresentInterstitialTimeRange:
 	@param		playerViewController
 				The player view controller.
@@ -184,7 +242,7 @@
 	@abstract	The delegate can implement this method to be notified when the user has skipped, scrubbed, or otherwise navigated to a new time, and wants to resume playback at the target time.
 	@discussion	This delegate method is delivered for (and only for) user-initiated changes to the playback time. If the user skips/scrubs several times before resuming playback, this method is only called once. This method should not be used to disable scrubbing; use the requiresLinearPlayback property of the AVPlayerViewController instead.
  */
-- (CMTime)playerViewController:(AVPlayerViewController *)playerViewController timeToSeekAfterUserNavigatedFromTime:(CMTime)oldTime toTime:(CMTime)targetTime NS_AVAILABLE_IOS(10_0);
+- (CMTime)playerViewController:(AVPlayerViewController *)playerViewController timeToSeekAfterUserNavigatedFromTime:(CMTime)oldTime toTime:(CMTime)targetTime API_AVAILABLE(tvos(10.0));
 
 /*!
 	@method		playerViewController:didSelectMediaSelectionOption:inMediaSelectionGroup:
@@ -216,7 +274,7 @@
 				The player view controller.
 	@discussion	Clients that request non-default skipping behavior should implement this method. The delegate should update the playerViewController’s player to play the next player item.
  */
-- (void)skipToNextItemForPlayerViewController:(AVPlayerViewController *)playerViewController NS_AVAILABLE_IOS(10_0);
+- (void)skipToNextItemForPlayerViewController:(AVPlayerViewController *)playerViewController API_AVAILABLE(tvos(10.0));
 
 /*!
 	@method		skipToPreviousItemForPlayerViewController:
@@ -224,28 +282,50 @@
 				The player view controller.
 	@discussion	The delegate should update the playerViewController’s player to play the previous player item.
  */
-- (void)skipToPreviousItemForPlayerViewController:(AVPlayerViewController *)playerViewController NS_AVAILABLE_IOS(10_0);
+- (void)skipToPreviousItemForPlayerViewController:(AVPlayerViewController *)playerViewController API_AVAILABLE(tvos(10.0));
 
 /*!
 	@method		playerViewController:shouldPresentContentProposal:
 	@abstract	Should return YES, if implemented, to allow presentation of the content proposal.
 	@discussion	The delegate may wish to create a custom view controller when this is called.
  */
-- (BOOL)playerViewController:(AVPlayerViewController *)playerViewController shouldPresentContentProposal:(AVContentProposal *)proposal NS_AVAILABLE_IOS(10_0);
+- (BOOL)playerViewController:(AVPlayerViewController *)playerViewController shouldPresentContentProposal:(AVContentProposal *)proposal API_AVAILABLE(tvos(10.0));
 
 /*!
 	@method		playerViewController:didAcceptContentProposal:
 	@abstract	The delegate should replace the current player item with the next item.
 	@discussion	Clients must implement this method when setting the nextContentProposal property of AVPlayerViewController. The delegate should create a new AVPlayerItem and update the AVPlayer or AVQueuePlayer.
  */
-- (void)playerViewController:(AVPlayerViewController *)playerViewController didAcceptContentProposal:(AVContentProposal *)proposal NS_AVAILABLE_IOS(10_0);
+- (void)playerViewController:(AVPlayerViewController *)playerViewController didAcceptContentProposal:(AVContentProposal *)proposal API_AVAILABLE(tvos(10.0));
 
 /*!
 	@method		playerViewController:didRejectContentProposal:
 	@abstract	The delegate should react to the user rejecting the content proposal, typically by dismissing the player view controller.
 	@discussion	If the client does not implement this method, the player view controller will be dismissed.
  */
-- (void)playerViewController:(AVPlayerViewController *)playerViewController didRejectContentProposal:(AVContentProposal *)proposal NS_AVAILABLE_IOS(10_0);
+- (void)playerViewController:(AVPlayerViewController *)playerViewController didRejectContentProposal:(AVContentProposal *)proposal API_AVAILABLE(tvos(10.0));
+
+/*!
+	@method		playerViewController:willTransitionToVisibilityOfTransportBar:withAnimationCoordinator:
+	@abstract	Called when the visibility of the transport bar changes.
+	@param		playerViewController
+				The player view controller.
+	@param		visible
+				Whether the transport bar will become visible.
+	@param		coordinator
+				An object conforming to AVPlayerViewControllerAnimationCoordinator.
+	@discussion	Use the animation coordinator to synchronize animations with transport bar visibility.
+ */
+- (void)playerViewController:(AVPlayerViewController *)playerViewController willTransitionToVisibilityOfTransportBar:(BOOL)visible withAnimationCoordinator:(id<AVPlayerViewControllerAnimationCoordinator>)coordinator API_AVAILABLE(tvos(11.0));
+
+@end
+
+@protocol AVPlayerViewControllerAnimationCoordinator <NSObject>
+/*!
+	@method		addCoordinatedAnimations:completion:
+	@abstract	Add animations to be performed alongside the playback controls visibility animation.
+ */
+- (void)addCoordinatedAnimations:(void (^_Nullable)(void))animations completion:(void (^_Nullable)(BOOL finished))completion API_AVAILABLE(tvos(11.0));
 
 @end
 

```