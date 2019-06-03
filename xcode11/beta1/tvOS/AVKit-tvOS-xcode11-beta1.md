#AVKit.framework

``` diff
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVKit.framework/Headers/AVContentProposal.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVKit.framework/Headers/AVContentProposal.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVKit.framework/Headers/AVContentProposal.h	2018-10-16 01:39:05.000000000 -0400
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVKit.framework/Headers/AVContentProposal.h	2019-06-02 01:37:52.000000000 -0400
@@ -3,7 +3,7 @@
 	
 	Framework:  AVKit
 	
-	Copyright © 2016 Apple Inc. All rights reserved.
+	Copyright © 2016-2019 Apple Inc. All rights reserved.
 	
  */
 
@@ -21,7 +21,7 @@
 	@abstract	AVContentProposal describes content proposed to follow the current item (for example, the next episode of the same series).
  */
 
-API_AVAILABLE(tvos(10.0))
+API_AVAILABLE(tvos(10.0)) API_UNAVAILABLE(macos, ios, watchos)
 @interface AVContentProposal : NSObject <NSCopying>
 
 /*!
@@ -55,7 +55,7 @@
 	@abstract	The URL for the proposed content, or nil.
 	@discussion	If the URL is nil, then the AVContentProposalDelegate must handle content proposal acceptance.
  */
-@property (nonatomic, readwrite, nullable) NSURL *URL;
+@property (nonatomic, readwrite, nullable, strong) NSURL *URL;
 
 /*!
 	@property	metadata
@@ -90,7 +90,7 @@
 	@description When null, no content will be proposed following this item. Only one item can have proposed "next" content at a time. Clients should also implement the AVPlayerViewControllerDelegate
  method 'playerViewController:didAcceptProposal:'.
  */
-@property (nonatomic, nullable) AVContentProposal *nextContentProposal API_AVAILABLE(tvos(10.0));
+@property (nonatomic, strong, nullable) AVContentProposal *nextContentProposal API_AVAILABLE(tvos(10.0));
 
 @end
 
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVKit.framework/Headers/AVContentProposalViewController.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVKit.framework/Headers/AVContentProposalViewController.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVKit.framework/Headers/AVContentProposalViewController.h	2018-10-16 01:39:05.000000000 -0400
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVKit.framework/Headers/AVContentProposalViewController.h	2019-06-02 01:37:52.000000000 -0400
@@ -3,7 +3,7 @@
 	
 	Framework:  AVKit
 	
-	Copyright © 2016 Apple Inc. All rights reserved.
+	Copyright © 2016-2019 Apple Inc. All rights reserved.
  */
 
 #import <AVKit/AVPlayerViewController.h>
@@ -19,7 +19,7 @@
 	AVContentProposalActionDefer
 };
 
-API_AVAILABLE(tvos(10.0))
+API_AVAILABLE(tvos(10.0)) API_UNAVAILABLE(macos, ios, watchos)
 @interface AVContentProposalViewController : UIViewController
 
 /*!
@@ -55,7 +55,7 @@
 	@abstract	The date that this content proposal is scheduled to be automatically accepted.
 	@discussion	When this value is nil, automatic acceptance is not scheduled. It is scheduled when the proposal is presented, and may be unscheduled if the user cancels automatic acceptance, manually accepts, or otherwise dismisses the proposal. During presentation, clients should set this property to nil to indicate that automatic acceptance has been canceled.
  */
-@property (nonatomic, nullable) NSDate *dateOfAutomaticAcceptance;
+@property (nonatomic, nullable, strong) NSDate *dateOfAutomaticAcceptance;
 
 /*!
 	@method		dismissContentProposalForAction:animated:completion:
@@ -78,7 +78,7 @@
 	@abstract	The view controller responsible for the presentation of content proposals.
 	@discussion	This should be set to a custom subclass of AVContentProposalViewController.
  */
-@property (nonatomic, null_resettable) __kindof AVContentProposalViewController *contentProposalViewController API_AVAILABLE(tvos(10.0));
+@property (nonatomic, strong, null_resettable) __kindof AVContentProposalViewController *contentProposalViewController API_AVAILABLE(tvos(10.0));
 
 @end
 
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVKit.framework/Headers/AVDisplayManager.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVKit.framework/Headers/AVDisplayManager.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVKit.framework/Headers/AVDisplayManager.h	2018-10-16 01:39:05.000000000 -0400
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVKit.framework/Headers/AVDisplayManager.h	2019-06-02 01:37:52.000000000 -0400
@@ -32,7 +32,7 @@
 AVKIT_EXTERN NSNotificationName const AVDisplayManagerModeSwitchSettingsChangedNotification API_AVAILABLE(tvos(11.3));
 
 
-API_AVAILABLE(tvos(11.2))
+API_AVAILABLE(tvos(11.2)) API_UNAVAILABLE(macos, ios, watchos)
 @interface AVDisplayManager : NSObject
 
 /*!
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVKit.framework/Headers/AVError.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVKit.framework/Headers/AVError.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVKit.framework/Headers/AVError.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVKit.framework/Headers/AVError.h	2019-06-02 01:37:52.000000000 -0400
@@ -0,0 +1,40 @@
+/*
+	File:  AVError.h
+ 
+	Framework:  AVKit
+ 
+	Copyright © 2015-2019 Apple Inc. All rights reserved.
+ 
+ */
+
+#import <Foundation/Foundation.h>
+
+#import <AVKit/AVKitDefines.h>
+
+/*!
+ @constant	AVKitErrorDomain
+ @abstract	Domain for errors from AVKit APIs.
+ */
+AVKIT_EXTERN NSString * const AVKitErrorDomain API_AVAILABLE(ios(9.0), tvos(13.0)) API_UNAVAILABLE(macos, watchos);
+
+
+/*!
+	@constant	AVKitErrorUnknown
+	Unknown error.
+	@constant	AVKitErrorPictureInPictureStartFailed
+	Failed to start Picture in Picture.
+ 	@constant	AVKitErrorContentRatingUnkonwn
+ 	Media content rating missing or unrecognized.
+ 	@constant	AVKitErrorDisallowedByPasscode
+ 	Restriction settings disallow access to this content, but the user can override by entering the passcode.
+ 	@constant	AVKitErrorDisallowedByProfile
+ 	An installed profile sets restriction settings that disallow access to this content; the user cannot override by entering the passcode (they may be able to override in Settings).
+ */
+typedef NS_ENUM(NSInteger, AVKitError) {
+	AVKitErrorUnknown						= -1000,
+	AVKitErrorPictureInPictureStartFailed	= -1001,
+
+	AVKitErrorContentRatingUnknown     		= -1100,
+	AVKitErrorContentDisallowedByPasscode 	= -1101,
+	AVKitErrorContentDisallowedByProfile 	= -1102,
+} API_AVAILABLE(ios(9.0), tvos(13.0)) API_UNAVAILABLE(macos, watchos);
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVKit.framework/Headers/AVInterstitialTimeRange.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVKit.framework/Headers/AVInterstitialTimeRange.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVKit.framework/Headers/AVInterstitialTimeRange.h	2018-10-16 01:39:05.000000000 -0400
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVKit.framework/Headers/AVInterstitialTimeRange.h	2019-06-02 01:37:52.000000000 -0400
@@ -18,7 +18,7 @@
 	@discussion	An AVInterstitialTimeRange identifies a portion of an asset as an interstitial. When the asset is presented, the time range of this interstitial content will be collapsed in the user interface timeline to a single dot, scrubbing will skip over this range, and the duration will be subtracted from the time remaining in the video as displayed to the user.
  */
 
-API_AVAILABLE(tvos(9.0))
+API_AVAILABLE(tvos(9.0)) API_UNAVAILABLE(macos, ios, watchos)
 @interface AVInterstitialTimeRange : NSObject <NSCopying, NSSecureCoding>
 
 /*!
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVKit.framework/Headers/AVKit.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVKit.framework/Headers/AVKit.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVKit.framework/Headers/AVKit.h	2018-10-16 01:39:05.000000000 -0400
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVKit.framework/Headers/AVKit.h	2019-06-02 01:37:52.000000000 -0400
@@ -3,7 +3,7 @@
 	
 	Framework:  AVKit
 	
-	Copyright © 2015-2017 Apple Inc. All rights reserved.
+	Copyright © 2015-2019 Apple Inc. All rights reserved.
 	
 	To report bugs, go to:  http://developer.apple.com/bugreporter/
 	
@@ -14,6 +14,7 @@
 #import <AVKit/AVContentProposal.h>
 #import <AVKit/AVContentProposalViewController.h>
 #import <AVKit/AVDisplayManager.h>
+#import <AVKit/AVError.h>
 #import <AVKit/AVInterstitialTimeRange.h>
 #import <AVKit/AVNavigationMarkersGroup.h>
 #import <AVKit/AVPlayerItem.h>
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVKit.framework/Headers/AVNavigationMarkersGroup.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVKit.framework/Headers/AVNavigationMarkersGroup.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVKit.framework/Headers/AVNavigationMarkersGroup.h	2018-10-16 01:39:05.000000000 -0400
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVKit.framework/Headers/AVNavigationMarkersGroup.h	2019-06-02 01:37:52.000000000 -0400
@@ -20,7 +20,7 @@
 	@abstract	AVNavigationMarkersGroup represents a group of navigation markers.
  */
 
-API_AVAILABLE(tvos(9.0))
+API_AVAILABLE(tvos(9.0)) API_UNAVAILABLE(macos, ios, watchos)
 @interface AVNavigationMarkersGroup : NSObject
 
 /*!
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVKit.framework/Headers/AVPlayerItem.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVKit.framework/Headers/AVPlayerItem.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVKit.framework/Headers/AVPlayerItem.h	2018-10-16 01:39:05.000000000 -0400
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVKit.framework/Headers/AVPlayerItem.h	2019-06-02 01:39:37.000000000 -0400
@@ -3,7 +3,7 @@
 	
 	Framework:  AVKit
 	
-	Copyright © 2015-2017 Apple Inc. All rights reserved.
+	Copyright © 2015-2019 Apple Inc. All rights reserved.
 	
  */
 
@@ -69,7 +69,6 @@
  */
 AVKIT_EXTERN NSString *const AVKitMetadataIdentifierApproximateEndDate API_AVAILABLE(tvos(11.0));
 
-
 @interface AVPlayerItem (AVPlayerViewControllerAdditions)
 
 /*!
@@ -111,6 +110,26 @@
 
 @end
 
+
+@interface AVPlayerItem (AVPlaybackRestrictions)
+/*!
+	@method		requestPlaybackRestrictionsAuthorization:
+	@param		completion
+		The specified handler is called when the request is complete with the status of the request. An error indicates why the authorization request failed.
+	@abstract	Determines whether this item is subject to parental restrictions, and, if so, prompts the user to enter the restrictions passcode.
+ @discussion Clients of AVPlayerViewController can call this method to present the passcode prompt prior to giving the player item to the AVPlayerViewController (or while the AVPlayerViewController is not presented or on-screen). If this item is restricted, the user may be prompted to enter the Restrictions passcode; this prompt will obscure some or all application views, until the completion handler is called. If the request is rejected, the client should cancel playback. If access is restricted by a profile, the client should present an error message. Clients should avoid starting playback until the handler has been called with an appropriate status. The media content rating should be provided with a metadata item for AVMetadataIdentifieriTunesMetadataContentRating or AVMetadataIdentifier3GPUserDataMediaRating. Both the asset metadata and the player item external metadata will be consulted. Clients that need to know what the current restriction level is can consult the "com.apple.content-rating.MovieRating" and/or "com.apple.content-rating.TVShowRating" values of standardUserDefaults; this method will only present the passcode prompt when necessary.
+ */
+- (void)requestPlaybackRestrictionsAuthorization:(void (^)(BOOL isAuthorized, NSError * _Nullable error))completion API_AVAILABLE(tvos(13.0)) API_UNAVAILABLE(macos, ios, watchos);
+
+/*!
+ 	@method		cancelPlaybackRestrictionsAuthorizationRequest
+	@abstract	Cancels pending request, dismissing the passcode entry view if it is currently displayed; the request's completion block will be notified of the cancellation.
+	@discussion	This method should only be used by clients who call requestPlaybackRestrictionsAuthorization:. If the player item is associated with a presented AVPlayerViewController, the player view controller may also be dismissed (in this case, most clients should just dismiss the AVPlayerViewController directly).
+ */
+- (void)cancelPlaybackRestrictionsAuthorizationRequest API_AVAILABLE(tvos(13.0)) API_UNAVAILABLE(macos, ios, watchos);
+
+@end
+
 //
 // The following APIs are deprecated.
 // These will stop working (have no effect) in a future release.
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVKit.framework/Headers/AVPlayerViewController.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVKit.framework/Headers/AVPlayerViewController.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVKit.framework/Headers/AVPlayerViewController.h	2018-10-16 01:39:32.000000000 -0400
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVKit.framework/Headers/AVPlayerViewController.h	2019-06-02 01:39:37.000000000 -0400
@@ -3,7 +3,7 @@
 	
 	Framework:  AVKit
 	
-	Copyright © 2015-2017 Apple Inc. All rights reserved.
+	Copyright © 2015-2019 Apple Inc. All rights reserved.
  */
 
 #import <AVFoundation/AVFoundation.h>
@@ -21,7 +21,7 @@
 	@abstract	AVPlayerViewController is a subclass of UIViewController that can be used to display the visual content of an AVPlayer object and the standard playback controls.
  */
 
-API_AVAILABLE(tvos(9.0))
+API_AVAILABLE(tvos(9.0)) API_UNAVAILABLE(macos, ios, watchos)
 @interface AVPlayerViewController : UIViewController
 
 /*!
@@ -78,6 +78,13 @@
 @property (nonatomic, readonly) UILayoutGuide *unobscuredContentGuide API_AVAILABLE(tvos(11.0));
 
 /*!
+ 	@property	pixelBufferAttributes
+ 	@abstract	The client requirements for the visual output during playback.
+ 	@discussion	Pixel buffer attribute keys are defined in <CoreVideo/CVPixelBuffer.h>
+ */
+@property (nonatomic, copy, nullable) NSDictionary<NSString *,id> *pixelBufferAttributes API_AVAILABLE(tvos(11.0));
+
+/*!
 	@property	delegate
 	@abstract	The object that acts as the delegate of the AVPlayerViewController.
  */
@@ -163,7 +170,15 @@
 	@abstract	A view controller to be displayed alongside system-provided info and settings panels.
 	@discussion	Use this property to provide client-specific content and controls in an additional info view. Implement -preferredContentSize to provide the desired view size.
  */
-@property (nonatomic, nullable) UIViewController *customInfoViewController API_AVAILABLE(tvos(11.0));
+@property (nonatomic, strong, nullable) UIViewController *customInfoViewController API_AVAILABLE(tvos(11.0));
+
+/*!
+	@property	customOverlayViewController
+	@abstract	A view controller containing custom, possibly interactive content, to be presented over the player view controller upon user request.
+	@discussion	The custom overlay view controller can be accessed by swiping up during playback when the transport bar is hidden, or in response to selecting a button when the transport bar is visible. Clients should provide a view controller here rather than installing their own swipe gesture recognizer.
+ */
+@property (nonatomic, strong, nullable) UIViewController *customOverlayViewController API_AVAILABLE(tvos(13.0));
+
 
 @end
 
@@ -288,6 +303,48 @@
 - (void)skipToPreviousItemForPlayerViewController:(AVPlayerViewController *)playerViewController API_AVAILABLE(tvos(10.0));
 
 /*!
+	@method		playerViewController:skipToNextChannel:
+	@param		playerViewController
+ 				The player view controller.
+	@param		completion
+ 				A block that should be called to dismiss the channel interstice.
+	@abstract	Should change the player item to reflect the content of the next channel, and call the completion block when ready.
+	@discussion	Each call to this method should advance one channel relative to the previous request, even if the prior request has not yet completed.
+*/
+- (void)playerViewController:(AVPlayerViewController *)playerViewController skipToNextChannel:(void (^)(BOOL success))completion API_AVAILABLE(tvos(13.0));
+
+/*!
+	@method		playerViewController:skipToPreviousChannel:
+	@param		playerViewController
+ 				The player view controller.
+	@param		completion
+ 				A block that should be called to dismiss the channel interstice.
+	@abstract	Should change the player item to reflect the content of the previous channel, and call the completion block when ready.
+	@discussion	Each call to this method should advance one channel relative to the previous request, even if the prior request has not yet completed.
+*/
+- (void)playerViewController:(AVPlayerViewController *)playerViewController skipToPreviousChannel:(void (^)(BOOL success))completion API_AVAILABLE(tvos(13.0));
+
+/*!
+	@method		nextChannelInterstitialViewControllerForPlayerViewController:
+	@param		playerViewController
+ 				The player view controller.
+	@return		A view controller describing the channel that will be displayed; it will fill the screen until the new channel is ready.
+	@abstract	Clients should provide a view controller describing the layout of the channel interstice.
+	@discussion This method will be called when the user initiates, but has not yet committed, a change in channel.  Clients must also implement playerViewController:skipToNextChannel:. This method may be called while a previous channel interstice is visible (on screen, or transitioning).
+ */
+- (UIViewController *)nextChannelInterstitialViewControllerForPlayerViewController:(AVPlayerViewController *)playerViewController API_AVAILABLE(tvos(13.0));
+
+/*!
+	@method		previousChannelInterstitialViewControllerForPlayerViewController:
+	@param		playerViewController
+ 				The player view controller.
+	@return		A view controller describing the channel that will be displayed; it will fill the screen until the new channel is ready.
+	@abstract	Clients should provide a view controller describing the layout of the channel interstice.
+	@discussion This method will be called when the user initiates, but has not yet committed, a change in channel.  Clients must also implement playerViewController:skipToPreviousChannel:. This method may be called while a previous channel interstice is visible (on screen, or transitioning).
+ */
+- (UIViewController *)previousChannelInterstitialViewControllerForPlayerViewController:(AVPlayerViewController *)playerViewController API_AVAILABLE(tvos(13.0));
+
+/*!
 	@method		playerViewController:shouldPresentContentProposal:
 	@abstract	Should return YES, if implemented, to allow presentation of the content proposal.
 	@discussion	The delegate may wish to create a custom view controller when this is called.
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVKit.framework/Headers/AVRoutePickerView.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVKit.framework/Headers/AVRoutePickerView.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVKit.framework/Headers/AVRoutePickerView.h	2018-10-16 01:39:05.000000000 -0400
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVKit.framework/Headers/AVRoutePickerView.h	2019-06-02 01:37:52.000000000 -0400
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