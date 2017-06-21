#AVKit.framework

``` diff
diff -ruN /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVKit.framework/Headers/AVContentProposalViewController.h /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVKit.framework/Headers/AVContentProposalViewController.h
--- /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVKit.framework/Headers/AVContentProposalViewController.h	2017-05-22 00:05:33.000000000 -0400
+++ /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVKit.framework/Headers/AVContentProposalViewController.h	2017-06-16 00:13:58.000000000 -0400
@@ -23,49 +23,49 @@
 @interface AVContentProposalViewController : UIViewController
 
 /*!
-	@property contentProposal
-	@abstract The associated content proposal.
-	@discussion This property is set by the AVPlayerViewController; clients should normally not set this property.
+	@property	contentProposal
+	@abstract	The associated content proposal.
+	@discussion	This property is set by the AVPlayerViewController; clients should normally not set this property.
  */
 @property (nonatomic, readonly, nullable) AVContentProposal *contentProposal;
 
 /*!
-	@property playerViewController
-	@abstract The playerViewController presenting this content proposal.
-	@discussion This property will be set during presentation of the content proposal. It may be nil at other times.
+	@property	playerViewController
+	@abstract	The playerViewController presenting this content proposal.
+	@discussion	This property will be set during presentation of the content proposal. It may be nil at other times.
  */
 @property (nonatomic, readonly, weak, nullable) AVPlayerViewController *playerViewController;
 
 /*!
-	@property preferredPlayerViewFrame
-	@abstract Contains the desired frame of the player view during presentation of the content proposal.
-	@discussion By default, this returns the entire screen bounds, but custom view controllers may return a smaller rectangle, or CGRectZero to hide the player view completely.
+	@property	preferredPlayerViewFrame
+	@abstract	Contains the desired frame of the player view during presentation of the content proposal.
+	@discussion	By default, this returns the entire screen bounds, but custom view controllers may return a smaller rectangle, or CGRectZero to hide the player view completely.
  */
 @property (nonatomic, readonly) CGRect preferredPlayerViewFrame;
 
 /*!
-	@property playerLayoutGuide
-	@abstract Contains a layer guide that tracks the size and location of the player view.
-	@discussion The view controller can constrain its views using the anchors of the playerLayoutGuide, which has the same size and position as the player view.
+	@property	playerLayoutGuide
+	@abstract	Contains a layer guide that tracks the size and location of the player view.
+	@discussion	The view controller can constrain its views using the anchors of the playerLayoutGuide, which has the same size and position as the player view.
  */
 @property (nonatomic, readonly) UILayoutGuide *playerLayoutGuide;
 
 /*!
-	@property dateOfAutomaticAcceptance
-	@abstract The date that this content proposal is scheduled to be automatically accepted.
-	@discussion When this value is nil, automatic acceptance is not scheduled. It is scheduled when the proposal is presented, and may be unscheduled if the user cancels automatic acceptance, manually accepts, or otherwise dismisses the proposal. During presentation, clients should set this property to nil to indicate that automatic acceptance has been canceled.
+	@property	dateOfAutomaticAcceptance
+	@abstract	The date that this content proposal is scheduled to be automatically accepted.
+	@discussion	When this value is nil, automatic acceptance is not scheduled. It is scheduled when the proposal is presented, and may be unscheduled if the user cancels automatic acceptance, manually accepts, or otherwise dismisses the proposal. During presentation, clients should set this property to nil to indicate that automatic acceptance has been canceled.
  */
 @property (nonatomic, nullable) NSDate *dateOfAutomaticAcceptance;
 
 /*!
-	@method dismissContentProposalForAction:animated:completion:
-	@param	action
-			Indicates whether the user accepts or rejects the content proposal, or has deferred the decision.
-	@param	animated
-			YES if animation should be employed, NO if the presentation should be dismissed immediately.
-	@param	completion
-			An optional block that will be called when the proposal has been hidden.
-	@discussion The user is leaving the presentation. For action AVContentProposalActionDefer, the video will resume playing, or if it has ended, will replay from the beginning. For AVContentProposalActionAccept, the proposed content will begin to play; for AVContentProposalActionReject, the player view controller will be dismissed.
+	@method		dismissContentProposalForAction:animated:completion:
+	@param		action
+				Indicates whether the user accepts or rejects the content proposal, or has deferred the decision.
+	@param		animated
+				YES if animation should be employed, NO if the presentation should be dismissed immediately.
+	@param		block
+				An optional block that will be called when the proposal has been hidden.
+	@discussion	The user is leaving the presentation. For action AVContentProposalActionDefer, the video will resume playing, or if it has ended, will replay from the beginning. For AVContentProposalActionAccept, the proposed content will begin to play; for AVContentProposalActionReject, the player view controller will be dismissed.
  */
 - (void)dismissContentProposalForAction:(AVContentProposalAction)action animated:(BOOL)animated completion:(nullable void (^)(void))block;
 
@@ -74,9 +74,9 @@
 @interface AVPlayerViewController (AVContentProposalViewController)
 
 /*!
-	@property contentProposalViewController
-	@abstract The view controller responsible for the presentation of content proposals.
-	@discussion This should be set to a custom subclass of AVContentProposalViewController.
+	@property	contentProposalViewController
+	@abstract	The view controller responsible for the presentation of content proposals.
+	@discussion	This should be set to a custom subclass of AVContentProposalViewController.
  */
 @property (nonatomic, null_resettable) __kindof AVContentProposalViewController *contentProposalViewController API_AVAILABLE(tvos(10.0));
 
diff -ruN /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVKit.framework/Headers/AVKit.h /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVKit.framework/Headers/AVKit.h
--- /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVKit.framework/Headers/AVKit.h	2017-05-22 00:05:33.000000000 -0400
+++ /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVKit.framework/Headers/AVKit.h	2017-06-16 00:13:58.000000000 -0400
@@ -17,3 +17,4 @@
 #import <AVKit/AVNavigationMarkersGroup.h>
 #import <AVKit/AVPlayerItem.h>
 #import <AVKit/AVPlayerViewController.h>
+#import <AVKit/AVRoutePickerView.h>
diff -ruN /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVKit.framework/Headers/AVPlayerViewController.h /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVKit.framework/Headers/AVPlayerViewController.h
--- /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVKit.framework/Headers/AVPlayerViewController.h	2017-05-22 00:02:45.000000000 -0400
+++ /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVKit.framework/Headers/AVPlayerViewController.h	2017-06-16 00:13:58.000000000 -0400
@@ -103,9 +103,9 @@
 
 /*!
 	@constant	AVPlayerViewControllerSkippingBehaviorDefault
-	@abstract	The default skipping behavior.
+				The default skipping behavior.
 	@constant	AVPlayerViewControllerSkippingBehaviorSkipItem
-	@abstract	Skip to next/previous item (as in a playlist).
+				Skip to next/previous item (as in a playlist).
  */
 typedef NS_ENUM(NSInteger, AVPlayerViewControllerSkippingBehavior) {
 	AVPlayerViewControllerSkippingBehaviorDefault = 0,
@@ -116,23 +116,23 @@
 @interface AVPlayerViewController (AVPlayerViewControllerSkippingBehavior)
 
 /*!
-	@property skippingBehavior
-	@abstract Specifies the behavior triggered by skipping gestures. AVPlayerViewControllerSkippingBehaviorDefault is the default value.
-	@discussion Use this property to override the default skipping behavior.
+	@property	skippingBehavior
+	@abstract	Specifies the behavior triggered by skipping gestures. AVPlayerViewControllerSkippingBehaviorDefault is the default value.
+	@discussion	Use this property to override the default skipping behavior.
  */
 @property (nonatomic) AVPlayerViewControllerSkippingBehavior skippingBehavior API_AVAILABLE(tvos(10.0));
 
 /*!
-	@property skipForwardEnabled
-	@abstract Indicates whether forward-skipping is available.
-	@discussion This property affects the appearance of the forward-skipping indicator. The behavior associated with forward-skipping is identified by the skippingBehavior property.
+	@property	skipForwardEnabled
+	@abstract	Indicates whether forward-skipping is available.
+	@discussion	This property affects the appearance of the forward-skipping indicator. The behavior associated with forward-skipping is identified by the skippingBehavior property.
  */
 @property (nonatomic, getter = isSkipForwardEnabled) BOOL skipForwardEnabled API_AVAILABLE(tvos(10.0));
 
 /*!
-	@property skipBackwardEnabled
-	@abstract Indicates whether backward-skipping is available.
-	@discussion This property affects the appearance of the backward-skipping indicator. The behavior associated with backward-skipping is identified by the skippingBehavior property.
+	@property	skipBackwardEnabled
+	@abstract	Indicates whether backward-skipping is available.
+	@discussion	This property affects the appearance of the backward-skipping indicator. The behavior associated with backward-skipping is identified by the skippingBehavior property.
  */
 @property (nonatomic, getter = isSkipBackwardEnabled) BOOL skipBackwardEnabled API_AVAILABLE(tvos(10.0));
 
@@ -151,7 +151,7 @@
 /*!
 	@property	playbackControlsIncludeInfoViews
 	@abstract	Whether or not the receiver shows the views for video metadata, navigation markers, and playback settings when requested by the user. Default is YES.
-	@discussion Clients can set this property to NO, and showsPlaybackControls to YES, to selectively prevent the information and setting panels from being displayed. Changing the value of this property does not immediately change the visiblity of the info views.
+	@discussion	Clients can set this property to NO, and showsPlaybackControls to YES, to selectively prevent the information and setting panels from being displayed. Changing the value of this property does not immediately change the visiblity of the info views.
  */
 @property (nonatomic) BOOL playbackControlsIncludeInfoViews API_AVAILABLE(tvos(11.0));
 
diff -ruN /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVKit.framework/Headers/AVRoutePickerView.h /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVKit.framework/Headers/AVRoutePickerView.h
--- /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVKit.framework/Headers/AVRoutePickerView.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVKit.framework/Headers/AVRoutePickerView.h	2017-06-16 00:13:58.000000000 -0400
@@ -0,0 +1,81 @@
+/*
+ File:  AVRoutePickerView.h
+ 
+ Framework:  AVKit
+ 
+ Copyright © 2017 Apple Inc. All rights reserved.
+ 
+ */
+
+#import <UIKit/UIKit.h>
+
+@protocol AVRoutePickerViewDelegate;
+
+NS_ASSUME_NONNULL_BEGIN
+
+/*!
+	@class		AVRoutePickerView
+	@abstract	AVRoutePickerView is a subclass of UIView that displays controls for picking playback routes.
+ */
+
+API_AVAILABLE(ios(11.0), tvos(11.0))
+@interface AVRoutePickerView : UIView
+
+/*!
+	@property	delegate
+	@abstract	The route picker view's delegate.
+ */
+@property (nonatomic, nullable, weak) id<AVRoutePickerViewDelegate> delegate;
+
+/*!
+	@property	activeTintColor
+	@abstract	The view's tint color when AirPlay is active.
+ */
+@property (nonatomic, null_resettable) UIColor *activeTintColor;
+
+/*!
+	@constant	AVRoutePickerViewButtonStyleSystem
+				A system style for the route picker button.
+	@constant	AVRoutePickerViewButtonStylePlain
+				A plain style for the route picker button, which has the same appearance as the system style without the blurred background view.
+	@constant	AVRoutePickerViewButtonStyleCustom
+				A custom style for the route picker button, which allows customizing the background view and focused appearance.
+ */
+typedef NS_ENUM(NSInteger, AVRoutePickerViewButtonStyle) {
+	AVRoutePickerViewButtonStyleSystem,
+	AVRoutePickerViewButtonStylePlain,
+	AVRoutePickerViewButtonStyleCustom
+} API_AVAILABLE(tvos(11.0)) API_UNAVAILABLE(ios);
+
+/*!
+	@property	routePickerButtonStyle
+	@abstract	The route picker button style.
+ */
+@property (nonatomic) AVRoutePickerViewButtonStyle routePickerButtonStyle API_AVAILABLE(tvos(11.0)) API_UNAVAILABLE(ios);
+
+@end
+
+
+/*!
+	@protocol	AVRoutePickerViewDelegate
+	@abstract	Defines an interface for delegates of AVRoutePickerView.
+ */
+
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