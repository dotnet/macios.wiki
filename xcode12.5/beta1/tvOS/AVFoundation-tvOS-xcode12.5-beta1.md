#AVFoundation.framework
https://github.com/xamarin/xamarin-macios/pull/10886
``` diff
diff -ruN /Applications/Xcode_12.4.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVAssetDownloadTask.h /Applications/Xcode_12.5.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVAssetDownloadTask.h
--- /Applications/Xcode_12.4.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVAssetDownloadTask.h	2020-11-30 07:05:49.000000000 -0500
+++ /Applications/Xcode_12.5.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVAssetDownloadTask.h	2021-01-28 15:22:53.000000000 -0500
@@ -51,6 +51,14 @@
 AVF_EXPORT NSString *const AVAssetDownloadTaskMediaSelectionPrefersMultichannelKey API_AVAILABLE(macos(10.15), ios(13.0)) API_UNAVAILABLE(tvos, watchos);
 
 /*!
+@constant		AVAssetDownloadTaskPrefersLosslessAudioKey
+@abstract		Download the specified media selections in lossless audio representation.
+				The value for this key should be an NSNumber representing a BOOL.
+@discussion		By default AVAssetDownloadTask will prefer lossy audio representation.
+ */
+AVF_EXPORT NSString *const AVAssetDownloadTaskPrefersLosslessAudioKey API_AVAILABLE(macos(11.3), ios(14.5)) API_UNAVAILABLE(tvos, watchos);
+
+/*!
 @constant		AVAssetDownloadTaskPrefersHDRKey
 @abstract		Download the specified media selections with or without HDR content.
 				The value for this key should be an NSNumber representing a BOOL.
diff -ruN /Applications/Xcode_12.4.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVCaptureDevice.h /Applications/Xcode_12.5.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVCaptureDevice.h
--- /Applications/Xcode_12.4.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVCaptureDevice.h	2021-01-08 12:23:05.000000000 -0500
+++ /Applications/Xcode_12.5.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVCaptureDevice.h	2021-01-28 15:34:00.000000000 -0500
@@ -427,7 +427,7 @@
  @discussion
     The AVCaptureDeviceType string constants are intended to be used in combination with the AVCaptureDeviceDiscoverySession class to obtain a list of devices matching certain search criteria.
  */
-typedef NSString *AVCaptureDeviceType NS_STRING_ENUM API_AVAILABLE(macos(10.15), ios(10.0)) __WATCHOS_PROHIBITED __TVOS_PROHIBITED;
+typedef NSString *AVCaptureDeviceType NS_TYPED_ENUM API_AVAILABLE(macos(10.15), ios(10.0)) __WATCHOS_PROHIBITED __TVOS_PROHIBITED;
 
 /*!
  @constant AVCaptureDeviceTypeExternalUnknown
diff -ruN /Applications/Xcode_12.4.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVCaptureSessionPreset.h /Applications/Xcode_12.5.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVCaptureSessionPreset.h
--- /Applications/Xcode_12.4.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVCaptureSessionPreset.h	2020-11-30 01:05:09.000000000 -0500
+++ /Applications/Xcode_12.5.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVCaptureSessionPreset.h	2021-01-28 15:09:57.000000000 -0500
@@ -18,7 +18,7 @@
  @discussion
     Clients may use an AVCaptureSessionPreset to set the format for output on an AVCaptureSession.
  */
-typedef NSString * AVCaptureSessionPreset NS_STRING_ENUM API_AVAILABLE(macos(10.7), ios(4.0)) __WATCHOS_PROHIBITED __TVOS_PROHIBITED;
+typedef NSString * AVCaptureSessionPreset NS_TYPED_ENUM API_AVAILABLE(macos(10.7), ios(4.0)) __WATCHOS_PROHIBITED __TVOS_PROHIBITED;
 
 /*!
  @constant AVCaptureSessionPresetPhoto
diff -ruN /Applications/Xcode_12.4.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVCaptureSystemPressure.h /Applications/Xcode_12.5.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVCaptureSystemPressure.h
--- /Applications/Xcode_12.4.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVCaptureSystemPressure.h	2020-11-30 01:05:09.000000000 -0500
+++ /Applications/Xcode_12.5.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVCaptureSystemPressure.h	2021-01-28 15:13:28.000000000 -0500
@@ -18,7 +18,7 @@
  @discussion
     The AVCaptureSystemPressureLevel string constants describe varying levels of system pressure that affect capture hardware availability and/or quality.
  */
-typedef NSString *AVCaptureSystemPressureLevel NS_STRING_ENUM API_AVAILABLE(ios(11.1)) API_UNAVAILABLE(macos) API_UNAVAILABLE(watchos, tvos);
+typedef NSString *AVCaptureSystemPressureLevel NS_TYPED_ENUM API_AVAILABLE(ios(11.1)) API_UNAVAILABLE(macos) API_UNAVAILABLE(watchos, tvos);
 
 /*!
  @constant AVCaptureSystemPressureLevelNominal
diff -ruN /Applications/Xcode_12.4.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVContentKeySession.h /Applications/Xcode_12.5.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVContentKeySession.h
--- /Applications/Xcode_12.4.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVContentKeySession.h	2020-11-30 01:06:45.000000000 -0500
+++ /Applications/Xcode_12.5.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVContentKeySession.h	2021-01-28 15:13:27.000000000 -0500
@@ -7,6 +7,7 @@
 
 #import <AVFoundation/AVBase.h>
 #import <Foundation/Foundation.h>
+#import <CoreMedia/CMSampleBuffer.h>
 
 NS_ASSUME_NONNULL_BEGIN
 
@@ -28,6 +29,8 @@
 @class AVPersistableContentKeyRequest;
 @protocol AVContentKeyRecipient;
 @protocol AVContentKeySessionDelegate;
+@class AVContentKeySpecifier;
+@class AVContentKey;
 
 /*!
  @group         AVContentKeySystem string constants
@@ -478,6 +481,19 @@
 @property (readonly) BOOL canProvidePersistableContentKey;
 
 /*
+ @property      contentKeySpecifier
+ @abstract      Specifies the requested content key.
+*/
+@property (readonly) AVContentKeySpecifier *contentKeySpecifier API_AVAILABLE(macos(11.3), ios(14.5), tvos(14.5), watchos(7.4));
+
+/*
+ @property      contentKey
+ @abstract      Represents an AVContentKey that results from an invocation of -processContentKeyResponse:.
+ @discussion    Before the receiver achieves the status AVContentKeyRequestReceivedResponse, the value of this property will be nil. Once that status has been achieved, the value of this property becomes a non-nil AVContentKey that can be provided to content key recipients that apply content keys manually to objects that require them, such as CMSampleBuffers, or to initiate renewal. A non-nil value does not indicate that the content key is valid; authorization failures may yet be possible.
+*/
+@property (readonly, nullable) AVContentKey *contentKey API_AVAILABLE(macos(11.3), ios(14.5), tvos(14.5), watchos(7.4));
+
+/*
  @constant      AVContentKeyRequestRequiresValidationDataInSecureTokenKey
  @abstract      Request secure token to have extended validation data. The value for the key should be previously created offline key using -[AVContentKeyRequest persistableContentKeyFromKeyVendorResponse:options:error:].
  */
@@ -636,6 +652,14 @@
 API_AVAILABLE(macos(10.12.4), ios(10.3), tvos(10.2), watchos(7.0))
 @protocol AVContentKeyRecipient
 
+@optional
+/*!
+ @method        contentKeySession:didProvideContentKey:
+ @abstract      Informs the receiver that an AVContentKey has been obtained as the result of an invocation of -[AVContentKeyRequest processContentKeyResponse:].
+ @discussion    The recipient may employ the AVContentKey for use with objects that support manual attachment of keys, such as CMSampleBuffer via an invocation of AVSampleBufferAttachContentKey.
+*/
+- (void)contentKeySession:(AVContentKeySession *)contentKeySession didProvideContentKey:(AVContentKey *)contentKey API_AVAILABLE(macos(11.3), ios(14.5), tvos(14.5), watchos(7.4));
+
 @required
 
 /*!
@@ -647,6 +671,80 @@
 
 @end
 
+API_AVAILABLE(macos(11.3), ios(14.5), tvos(14.5), watchos(7.4))
+@interface AVContentKeySpecifier : NSObject
+
+/*!
+ @method        contentKeySpecifierForKeySystem:identifier:options:
+ @abstract      Creates a new instance of AVContentKeySpecifier.
+ @param         keySystem
+                A valid key system for content keys.
+ @param         contentKeyIdentifier
+                Container and protocol-specific key identifier.
+ @param         options
+                Additional information necessary to obtain the key, can be empty if none needed.
+ @result        A new AVContentKeySpecifier
+ @discussion    This method returns an AVContentKeySpecifier instance that represents a content key in a specific content key system.
+ */
++ (instancetype)contentKeySpecifierForKeySystem:(AVContentKeySystem)keySystem identifier:(id)contentKeyIdentifier options:(NSDictionary<NSString *, id> *)options;
+
+/*!
+ @method        initForKeySystem:identifier:options:
+ @abstract      Initialize an instance of AVContentKeySpecifier.
+ @param         keySystem
+                A valid key system for content keys.
+ @param         contentKeyIdentifier
+                Container and protocol-specific key identifier.
+ @param         options
+                Additional information necessary to obtain the key, can be empty if none needed.
+ @result        An instance of AVContentKeySpecifier
+ @discussion    This method returns an AVContentKeySpecifier instance that represents a content key in a specific content key system.
+ */
+- (instancetype)initForKeySystem:(AVContentKeySystem)keySystem identifier:(id)contentKeyIdentifier options:(NSDictionary<NSString *, id> *)options;
+
+/*!
+ @property      keySystem
+ @abstract      A valid key system for content keys.
+*/
+@property (readonly) AVContentKeySystem keySystem;
+
+/*!
+ @property      identifier
+ @abstract      Container and protocol-specific key identifier.
+*/
+@property (readonly) id identifier;
+
+/*
+ @property      options
+ @abstract      Additional information necessary to obtain the key, can be empty if none needed.
+ */
+@property (readonly) NSDictionary<NSString *, id> *options;
+
+@end
+
+API_AVAILABLE(macos(11.3), ios(14.5), tvos(14.5), watchos(7.4))
+@interface AVContentKey : NSObject
+
+/*
+ @property      contentKeySpecifier
+ @abstract      Specifies the content key.
+ */
+@property  (readonly) AVContentKeySpecifier *contentKeySpecifier;
+@end
+
+/*!
+ @function      AVSampleBufferAttachContentKey
+ @abstract      Attaches an AVContentKey to a CMSampleBuffer for the purpose of content decryption.
+ @param         sbuf
+                The sample buffer to which the content key is to be attached.
+ @param         contentKey
+                The content key to be attached.
+ @param         errorOut
+                If the result is NO and errorOut is non-NULL, the location referenced by errorOut receives an instance of NSError that describes the reason for failure to attach the content key.
+ @discussion    The client is expected to attach AVContentKeys to CMSampleBuffers that have been created by the client for enqueueing with AVSampleBufferDisplayLayer or AVSampleBufferAudioRenderer, for which the AVContentKeySpecifier matches indications of suitability that are available to the client according to the content key system that's in use.
+*/
+BOOL AVSampleBufferAttachContentKey(CMSampleBufferRef sbuf, AVContentKey *contentKey, NSError * _Nullable * _Nullable outError) API_AVAILABLE(macos(11.3), ios(14.5), tvos(14.5), watchos(7.4));
+
 NS_ASSUME_NONNULL_END
 
 #else
diff -ruN /Applications/Xcode_12.4.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVError.h /Applications/Xcode_12.5.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVError.h
--- /Applications/Xcode_12.4.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVError.h	2020-11-30 01:05:08.000000000 -0500
+++ /Applications/Xcode_12.5.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVError.h	2021-01-28 15:31:27.000000000 -0500
@@ -95,7 +95,7 @@
     AVErrorAirPlayReceiverRequiresInternet API_AVAILABLE(macos(10.10), ios(8.3), tvos(9.0), watchos(1.3)) = -11857,
     AVErrorVideoCompositorFailed API_AVAILABLE(macos(10.11), ios(9.0), tvos(9.0), watchos(2.0)) = -11858,
 	AVErrorRecordingAlreadyInProgress API_AVAILABLE(ios(9.0), tvos(9.0), watchos(2.0)) API_UNAVAILABLE(macos) = -11859, // on iOS, AVCaptureMovieFileOutput only supports one recording at a time
-	AVErrorCreateContentKeyRequestFailed API_AVAILABLE(macos(10.11)) API_UNAVAILABLE(ios) API_UNAVAILABLE(tvos, watchos) = -11860,
+	AVErrorCreateContentKeyRequestFailed API_AVAILABLE(macos(10.11)) API_UNAVAILABLE(ios, tvos) API_UNAVAILABLE(watchos) = -11860,
 	AVErrorUnsupportedOutputSettings API_AVAILABLE(macos(10.12), ios(10.0), tvos(10.0), watchos(3.0)) = -11861,
 	AVErrorOperationNotAllowed API_AVAILABLE(macos(10.12), ios(10.0), tvos(10.0), watchos(3.0)) = -11862,
 	AVErrorContentIsUnavailable API_AVAILABLE(macos(10.13), ios(11.0), tvos(11.0), watchos(4.0)) = -11863,
diff -ruN /Applications/Xcode_12.4.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVFCore.h /Applications/Xcode_12.5.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVFCore.h
--- /Applications/Xcode_12.4.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVFCore.h	2020-11-30 01:02:07.000000000 -0500
+++ /Applications/Xcode_12.5.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVFCore.h	2021-01-28 15:26:54.000000000 -0500
@@ -61,6 +61,7 @@
 #import <AVFoundation/AVPlayerLayer.h>
 #import <AVFoundation/AVPlayerLooper.h>
 #import <AVFoundation/AVPlayerMediaSelectionCriteria.h>
+#import <AVFoundation/AVPlayerInterstitialEventController.h>
 #import <AVFoundation/AVQueuedSampleBufferRendering.h>
 #import <AVFoundation/AVRouteDetector.h>
 #import <AVFoundation/AVSampleBufferAudioRenderer.h>
diff -ruN /Applications/Xcode_12.4.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVFoundation.apinotes /Applications/Xcode_12.5.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVFoundation.apinotes
--- /Applications/Xcode_12.4.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVFoundation.apinotes	2020-11-30 00:17:26.000000000 -0500
+++ /Applications/Xcode_12.5.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVFoundation.apinotes	2021-01-29 03:09:03.000000000 -0500
@@ -304,6 +304,10 @@
   Properties:
   - Name: 'outputObscuredDueToInsufficientExternalProtection'
     SwiftName: isOutputObscuredDueToInsufficientExternalProtection
+- Name: AVSampleBufferDisplayLayer
+  Properties:
+  - Name: 'outputObscuredDueToInsufficientExternalProtection'
+    SwiftName: isOutputObscuredDueToInsufficientExternalProtection
 - Name: AVPlayerItem
   Methods:
   - Selector: 'selectMediaOption:inMediaSelectionGroup:'
diff -ruN /Applications/Xcode_12.4.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVMetadataObject.h /Applications/Xcode_12.5.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVMetadataObject.h
--- /Applications/Xcode_12.4.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVMetadataObject.h	2021-01-08 12:23:04.000000000 -0500
+++ /Applications/Xcode_12.5.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVMetadataObject.h	2021-01-28 15:13:27.000000000 -0500
@@ -20,7 +20,7 @@
  @discussion
     Constants indicating the type of an AVMetadataObject.
  */
-typedef NSString * AVMetadataObjectType NS_STRING_ENUM API_AVAILABLE(macos(10.10), ios(6.0)) API_UNAVAILABLE(tvos, watchos);
+typedef NSString * AVMetadataObjectType NS_TYPED_ENUM API_AVAILABLE(macos(10.10), ios(6.0)) API_UNAVAILABLE(tvos, watchos);
 
 
 #pragma mark - AVMetadataObject
diff -ruN /Applications/Xcode_12.4.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVPlayerInterstitialEventController.h /Applications/Xcode_12.5.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVPlayerInterstitialEventController.h
--- /Applications/Xcode_12.4.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVPlayerInterstitialEventController.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_12.5.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVPlayerInterstitialEventController.h	2021-01-28 15:33:58.000000000 -0500
@@ -0,0 +1,292 @@
+#if !__has_include(<AVFCore/AVPlayerInterstitialEventController.h>)
+/*
+	File:  AVPlayerInterstitialEventController.h
+
+	Framework:  AVFoundation
+ 
+   Copyright:  2020 by Apple Inc., all rights reserved.
+
+*/
+
+#import <AVFoundation/AVPlayer.h>
+#import <AVFoundation/AVPlayerItem.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+/*!
+  @enum         AVPlayerInterstitialEventRestrictions
+  @abstract     These constants can be specified when creating AVPlayerInterstitialEvents in order to configure their behavior.
+ 
+  @constant     AVPlayerInterstitialEventRestrictionNone
+	Indicates that the user may freely employ playback controls, as available, both within the primary content and in the interstitial content specified for the event.
+  @constant     AVPlayerInterstitialEventRestrictionConstrainsSeekingForwardInPrimaryContent
+	Indicates that seeking within the primary content from a date prior to the date of the event to a date subsequent to the date of the event is not permitted.
+  @constant     AVPlayerInterstitialEventRestrictionRequiresPlaybackAtPreferredRateForAdvancement
+	Indicates that advancing the currentTime within an interstitial item, either by seeking ahead or by setting the playback rate to a value greater than the item's asset's preferredRate, is not permitted.
+*/
+typedef NS_OPTIONS(NSUInteger, AVPlayerInterstitialEventRestrictions) {
+	AVPlayerInterstitialEventRestrictionNone = 0UL,
+	AVPlayerInterstitialEventRestrictionConstrainsSeekingForwardInPrimaryContent = (1UL << 0),
+	AVPlayerInterstitialEventRestrictionRequiresPlaybackAtPreferredRateForAdvancement = (1UL << 2),
+	
+	AVPlayerInterstitialEventRestrictionDefaultPolicy = AVPlayerInterstitialEventRestrictionNone
+} NS_SWIFT_NAME(AVPlayerInterstitialEvent.Restrictions) API_AVAILABLE(macos(11.3), ios(14.5), tvos(14.5));
+
+/*!
+  @class        AVPlayerInterstitialEvent
+
+  @abstract
+    An AVPlayerInterstitialEvent provides instructions for temporarily suspending the playback of primary content in order to play alternative interstitial content instead, resuming playback of the primary content when playback of the interstitial content is complete or is canceled.
+    
+  @discussion
+    The primary content is specified as an instance of AVPlayerItem, designated as the primary item of the interstitial event.
+
+    The timing of interstitial playback is specified as a date within the date range of the primary item. Interstitial events are currently possible only for items with an intrinsic mapping from their timeline to real-time dates.
+
+    The alternative interstitial content is specified as an array of one or more AVPlayerItems that will be used as templates for the creation of items for interstitial playback. In other words, these template items are not the actual items that will be played during interstitial playback; instead they are used to generate the items that are to be played, with property values that match the configuration of your template items.
+
+    If you wish to observe the scheduling and progress of interstitial events, use an AVPlayerInterstitialEventObserver. If you wish to specify your own schedule of interstitial events, use an AVPlayerInterstitialEventController.
+
+*/
+API_AVAILABLE(macos(11.3), ios(14.5), tvos(14.5))
+@interface AVPlayerInterstitialEvent : NSObject
+
+AV_INIT_UNAVAILABLE
+/*!
+  @method       interstitialEventWithPrimaryItem:time:templateItems:restrictions:resumptionOffset:
+  @abstract     Returns an instance of AVPlayerInterstitialEvent for use in scheduling interstitial playback.
+  @param        primaryItem
+                An AVPlayerItem representing the primary content during the playback of which the interstitial event should occur. The primaryItem must have an AVAsset that provides an intrinsic mapping from its timeline to real-time dates.
+  @param        time
+                The time within the duration of the primary item at which playback of the primary content should be temporarily suspended and the interstitial items played.
+  @param        templateItems
+                An array of AVPlayerItems with configurations that will be reproduced for the playback of interstitial content.
+  @param        restrictions
+                Indicates restrictions on the use of end user playback controls that are imposed by the event.
+  @param        resumptionOffset
+                Specifies the offset in time at which playback of the primary item should resume after interstitial playback has finished. Definite numeric values are supported. The value kCMTimeIndefinite can also be used, in order to specify that the effective resumption time offset should accord with the wallclock time elapsed during interstitial playback.
+  @result       An instance of AVPlayerInterstitialEvent.
+*/
++ (instancetype)interstitialEventWithPrimaryItem:(AVPlayerItem *)primaryItem time:(CMTime)time templateItems:(NSArray<AVPlayerItem *> *)templateItems restrictions:(AVPlayerInterstitialEventRestrictions)restrictions resumptionOffset:(CMTime)resumptionOffset;
+
++ (instancetype)playerInterstitialEventWithPrimaryItem:(AVPlayerItem *)primaryItem time:(CMTime)time interstitialTemplateItems:(NSArray<AVPlayerItem *> *)interstitialTemplateItems restrictions:(AVPlayerInterstitialEventRestrictions)restrictions resumptionOffset:(CMTime)resumptionOffset;// COMPATIBILITY SHIM - 72562501
+
+/*!
+  @method       interstitialEventWithPrimaryItem:date:templateItems:restrictions:resumptionOffset:
+  @abstract     Returns an instance of AVPlayerInterstitialEvent for use in scheduling interstitial playback.
+  @param        primaryItem
+                An AVPlayerItem representing the primary content during the playback of which the interstitial event should occur. The primaryItem must have an AVAsset that provides an intrinsic mapping from its timeline to real-time dates.
+  @param        date
+                The date within the date range of the primary item at which playback of the primary content should be temporarily suspended and the interstitial items played.
+  @param        templateItems
+                An array of AVPlayerItems with configurations that will be reproduced for the playback of interstitial content.
+  @param        restrictions
+                Indicates restrictions on the use of end user playback controls that are imposed by the event.
+  @param        resumptionOffset
+                Specifies the offset in time at which playback of the primary item should resume after interstitial playback has finished. Definite numeric values are supported. The value kCMTimeIndefinite can also be used, in order to specify that the effective resumption time offset should accord with the wallclock time elapsed during interstitial playback.
+  @result       An instance of AVPlayerInterstitialEvent.
+*/
++ (instancetype)interstitialEventWithPrimaryItem:(AVPlayerItem *)primaryItem date:(NSDate *)date templateItems:(NSArray<AVPlayerItem *> *)templateItems restrictions:(AVPlayerInterstitialEventRestrictions)restrictions resumptionOffset:(CMTime)resumptionOffset;
+
++ (instancetype)playerInterstitialEventWithPrimaryItem:(AVPlayerItem *)primaryItem date:(NSDate *)date interstitialTemplateItems:(NSArray<AVPlayerItem *> *)interstitialTemplateItems restrictions:(AVPlayerInterstitialEventRestrictions)restrictions resumptionOffset:(CMTime)resumptionOffset;// COMPATIBILITY SHIM - 72562501
+
+/*!
+  @property     primaryItem
+  @abstract     An AVPlayerItem representing the primary content during the playback of which the interstitial event should occur. The primaryItem must have an AVAsset that provides an intrinsic mapping from its timeline to real-time dates.
+*/
+@property (nonatomic, readonly, weak) AVPlayerItem *primaryItem;
+
+/*!
+  @property     time
+  @abstract     The time within the duration of the primary item at which playback of the primary content should be temporarily suspended and the interstitial items played.
+  @discussion	Will have a value equal to kCMTimeInvalid if the event was initialized with a date instead of a time.
+*/
+@property (nonatomic, readonly) CMTime time;
+
+/*!
+  @property     date
+  @abstract     The date within the date range of the primary item at which playback of the primary content should be temporarily suspended and the interstitial items played.
+  @discussion	Will have a value of nil if the event was initialized with a time instead of a date.
+*/
+@property (nonatomic, readonly, nullable) NSDate *date;
+
+/*!
+  @property     templateItems
+  @abstract     An array of AVPlayerItems with configurations that will be reproduced for the playback of interstitial content.
+*/
+@property (nonatomic, readonly) NSArray<AVPlayerItem *> *templateItems;
+@property (nonatomic, readonly) NSArray<AVPlayerItem *> *interstitialTemplateItems;// COMPATIBILITY SHIM - 72562501
+
+/*!
+  @property     restrictions
+  @abstract     Indicates restrictions on the use of end user playback controls that are imposed by the event.
+*/
+@property (nonatomic, readonly) AVPlayerInterstitialEventRestrictions restrictions;
+
+/*!
+  @property     resumptionOffset
+  @abstract     Specifies the offset in time at which playback of the primary item should resume after interstitial playback has finished.
+  @discussion
+    Definite numeric values are supported. The value kCMTimeIndefinite can also be used, in order to specify that the effective resumption time offset should accord with the wallclock time elapsed during interstitial playback; this value is typically suitable for live broadcasts. The default value is kCMTimeZero.
+*/
+@property (nonatomic, readonly) CMTime resumptionOffset;
+
+@end
+
+/*!
+  @class        AVPlayerInterstitialEventObserver
+
+  @abstract
+    An AVPlayerInterstitialEventObserver allows you to observe the scheduling and progress of interstitial events, specified either intrinsically within the content of primary items, such as via use of directives carried by HLS media playlists, or via use of an AVPlayerInterstitialEventController.
+    
+  @discussion
+    The schedule of interstitial events is provided as an array of AVPlayerInterstitialEvents. For each AVPlayerInterstitialEvent, when the primary player's current item is the primary item of the interstitial event and its currentDate reaches the date of the event, playback of the primary item by the primary player is temporarily suspended, i.e. its timeControlStatus changes to AVPlayerTimeControlStatusWaitingToPlayAtSpecifiedRate and its reasonForWaitingToPlay will change to AVPlayerWaitingDuringInterstitialEventReason. During this suspension, playback of items that replicate the interstitial template items of the event are played by the interstitial player, which temporarily assumes the output configuration of the primary player; for example, its visual content will be routed to AVPlayerLayers that reference the primary player. Once the interstitial player has advanced through playback of the interstitial items specified by the event or its current item otherwise becomes nil, playback of the primary content will resume, at an offset from the time at which it was suspended as specified by the event.
+  
+*/
+API_AVAILABLE(macos(11.3), ios(14.5), tvos(14.5))
+@interface AVPlayerInterstitialEventObserver : NSObject
+
+/*!
+  @method       interstitialEventObserverWithPrimaryPlayer:
+  @abstract     Returns an instance of AVPlayerInterstitialEvent for use in observing and scheduling interstitial playback.
+  @param        primaryPlayer
+                The AVPlayer that will play the primaryItems of the receiver's interstitial events.
+  @result       An instance of AVPlayerInterstitialEventObserver.
+*/
++ (instancetype)interstitialEventObserverWithPrimaryPlayer:(AVPlayer *)primaryPlayer;
++ (instancetype)playerInterstitialEventObserverWithPrimaryPlayer:(AVPlayer *)primaryPlayer;// COMPATIBILITY SHIM - 72562501
+
+- (instancetype)initWithPrimaryPlayer:(AVPlayer *)primaryPlayer  NS_DESIGNATED_INITIALIZER;
+
+/*!
+  @property     primaryPlayer
+  @abstract     The AVPlayer that will play the primaryItems of the receiver's interstitial events.
+*/
+@property (nonatomic, readonly, weak) AVPlayer *primaryPlayer;
+
+/*!
+  @property     interstitialPlayer
+  @abstract     The AVQueuePlayer that will play interstitial items during suspension of playback of primary items.
+*/
+@property (nonatomic, readonly, weak) AVQueuePlayer *interstitialPlayer;
+
+/*!
+  @property     events
+  @abstract     Provides the current schedule of interstitial events, specified either intrinsically within the content of primary items, such as via use of directives carried by HLS media playlists, or via use of an AVPlayerInterstitialEventController.
+  @discussion
+    When interstitial events follow a schedule specified intrinsically within the content of primary items, the value of this property will typically change whenever the currentItem of the primaryPlayer changes. For HLS content that specifies interstitials via the use of DATERANGE tags, the value of this property may also change whenever the set of DATERANGE tags in the currentItem's media playlist changes.
+    When interstitial events follow a schedule specified via use of an AVPlayerInterstitialEventController, the value of this property changes only when a new schedule is set on the AVPlayerInterstitialEventController.
+*/
+@property (readonly) NSArray<AVPlayerInterstitialEvent *> *events;
+@property (readonly) NSArray<AVPlayerInterstitialEvent *> *interstitialEvents;// COMPATIBILITY SHIM - 72562501
+
+/*!
+  @property     currentEvent
+  @abstract     The current interstitial event. Has a value of nil during playback of primary content by the primary player.
+*/
+@property (readonly, nullable) AVPlayerInterstitialEvent *currentEvent;
+
+@end
+
+/*!
+  @constant     AVPlayerInterstitialEventObserverEventsDidChangeNotification
+  @abstract     A notification that's posted whenever the value of events of an AVPlayerInterstitialEventObserver is changed.
+*/
+AVF_EXPORT NSNotificationName const AVPlayerInterstitialEventObserverEventsDidChangeNotification API_AVAILABLE(macos(11.3), ios(14.5), tvos(14.5));
+
+/*!
+  @constant     AVPlayerInterstitialEventObserverCurrentEventDidChangeNotification
+  @abstract     A notification that's posted whenever the currentEvent of an AVPlayerInterstitialEventObserver changes.
+*/
+AVF_EXPORT NSNotificationName const AVPlayerInterstitialEventObserverCurrentEventDidChangeNotification API_AVAILABLE(macos(11.3), ios(14.5), tvos(14.5));
+
+
+
+/*!
+  @class        AVPlayerInterstitialEventController
+
+  @abstract
+    An AVPlayerInterstitialEventController allows you to specify a schedule of interstitial events for items played by a primary player.
+    By creating an instance of AVPlayerInterstitialEventController and setting a schedule of interstitial events, you pre-empt directives the are intrinsic to the items played by the primary player, if any exist, causing them to be ignored.
+    
+  @discussion
+    The schedule of interstitial events is specified as an array of AVPlayerInterstitialEvents. For each AVPlayerInterstitialEvent, when the primary player's current item is the primary item of the interstitial event and its currentDate reaches the date of the event, playback of the primary item by the primary player is temporarily suspended, i.e. its timeControlStatus changes to AVPlayerTimeControlStatusWaitingToPlayAtSpecifiedRate and its reasonForWaitingToPlay will change to AVPlayerWaitingDuringInterstitialEventReason. During this suspension, playback of items that replicate the interstitial template items of the event are played by the interstitial player, which temporarily assumes the output configuration of the primary player; for example, its visual content will be routed to AVPlayerLayers that reference the primary player. Once the interstitial player has advanced through playback of the interstitial items specified by the event or its current item otherwise becomes nil, playback of the primary content will resume, at an offset from the time at which it was suspended as specified by the event.
+
+*/
+API_AVAILABLE(macos(11.3), ios(14.5), tvos(14.5))
+@interface AVPlayerInterstitialEventController : AVPlayerInterstitialEventObserver
+
+/*!
+  @method       interstitialEventControllerWithPrimaryPlayer
+  @abstract     Returns an instance of AVPlayerInterstitialEvent for use in observing and scheduling interstitial playback.
+  @param        primaryPlayer
+                The AVPlayer that will play the primaryItems of the receiver's interstitial events.
+  @result       An instance of AVPlayerInterstitialEventController.
+*/
++ (instancetype)interstitialEventControllerWithPrimaryPlayer:(AVPlayer *)primaryPlayer;
++ (instancetype)playerInterstitialEventControllerWithPrimaryPlayer:(AVPlayer *)primaryPlayer;// COMPATIBILITY SHIM - 72562501
+
+- (instancetype)initWithPrimaryPlayer:(AVPlayer *)primaryPlayer;
+
+/*!
+  @property     events
+  @abstract     Specifies the current schedule of interstitial events.
+  @discussion
+    Setting this property to a non-nil value cancels and overrides all previously scheduled future interstitial events, including those that are intrinsically specified by the content of primary items, such as directives carried by HLS media playlists. Setting it to nil causes its value to be reset in accordance with the content of the current primary item.
+
+    If you change the value of events during an interstitial event and the current event is not included in the new value of events, the current event is nevertheless allowed to continue until completion. If you wish to cancel the current event, use -cancelCurrentEventWithResumptionOffset:.
+
+    If interstitial events are scheduled with dates that coincide either with the date of another scheduled interstitial event or with the date range of the primary content that's omitted according to the resumption offset of another scheduled interstitial event, the primary content will remain suspended until all coinciding interstitial events have been completed. The effective resumption offset will be the sum of the resumption offsets of the coinciding interstitial events. (Note that the sum of a numeric CMTime and kCMTimeIndefinite is kCMTimeIndefinite.)
+
+    If interstitial events are scheduled for the same date, they are ordered according to their position in the events array.
+*/
+@property (copy, null_resettable) NSArray<AVPlayerInterstitialEvent *> *events;
+@property (copy, null_resettable) NSArray<AVPlayerInterstitialEvent *> *interstitialEvents;// COMPATIBILITY SHIM - 72562501
+
+/*!
+  @method       cancelCurrentEventWithResumptionOffset:
+  @abstract     Causes the playback of any and all interstitial content currently in progress to be abandoned and the playback of primary content to be resumed.
+  @param        resumptionOffset
+                Specifies the offset in time at which playback of the primary player's current item should resume after interstitial playback has finished. To specify that the effective resumption time offset should accord with the wallclock time elapsed during interstitial playback, pass a value of kCMTimeIndefinite.
+  @discussion
+    If invoked during the handling of coinciding interstitial events, they will all be canceled.           
+    When you cancel interstitial events via the use of this method, the value of resumptionOffset that you pass overrides the events' resumptionOffset.
+    Has no effect while currentEvent is nil.
+*/
+- (void)cancelCurrentEventWithResumptionOffset:(CMTime)resumptionOffset;
+
+@end
+
+@interface AVPlayer (AVPlayerInterstitialSupport)
+
+/*!
+ @constant AVPlayerWaitingDuringInterstitialEventReason
+ @abstract Indicates that the player is waiting for the completion of an interstitial event.
+ @discussion
+    The player is waiting for playback because an interstitial event is currently in progress. Interstitial events can be monitored via use of an AVPlayerInterstitialEventObserver.
+ */
+AVF_EXPORT AVPlayerWaitingReason const AVPlayerWaitingDuringInterstitialEventReason API_AVAILABLE(macos(11.3), ios(14.5), tvos(14.5));
+
+@end
+
+@interface AVPlayerItem (AVPlayerInterstitialSupport)
+
+/*!
+  @property     automaticallyHandlesInterstitialEvents
+  @abstract     Allows interstitials to be played according to a schedule that's specified by server-side directives. The default value is YES. A value of NO prevents automatic scheduling of future server-side interstitial events. Events specified by an AVPlayerInterstitialEventController override server-side events, regardless of the value of this property.
+*/
+@property (nonatomic) BOOL automaticallyHandlesInterstitialEvents API_AVAILABLE(macos(11.3), ios(14.5), tvos(14.5));
+
+/*!
+  @property     templatePlayerItem
+  @abstract     If the item was created automatically according to a template item for looping, for interstitial playback, or for other purposes, indicates the AVPlayerItem that was used as the template.
+*/
+@property (nonatomic, readonly, nullable) AVPlayerItem *templatePlayerItem API_AVAILABLE(macos(11.4), ios(14.5), tvos(14.5));
+
+@end
+
+NS_ASSUME_NONNULL_END
+
+#else
+#import <AVFCore/AVPlayerInterstitialEventController.h>
+#endif
diff -ruN /Applications/Xcode_12.4.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVPlayerItem.h /Applications/Xcode_12.5.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVPlayerItem.h
--- /Applications/Xcode_12.4.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVPlayerItem.h	2021-01-08 12:25:05.000000000 -0500
+++ /Applications/Xcode_12.5.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVPlayerItem.h	2021-01-28 15:09:57.000000000 -0500
@@ -663,6 +663,29 @@
  */
 @property (nonatomic) BOOL startsOnFirstEligibleVariant API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0), watchos(7.0));
 
+/*!
+  @enum			AVVariantPreferences
+  @abstract		These constants can be used in any combination as the value of variantPreferences.
+
+  @constant		AVVariantPreferenceNone
+	Indicates that only the basic behaviors of the player for choosing among variants should be applied, including considerations of available bandwidth, compatibility of the indicated codec or codecs, the dimensions of visual output, and the number of available audio output channels.
+  @constant		AVVariantPreferenceScalabilityToLosslessAudio
+	Directs the item to permit the use of variants with lossless audio encodings, if sufficient bandwidth is available for their use.
+*/
+typedef NS_OPTIONS(NSUInteger, AVVariantPreferences) {
+	AVVariantPreferenceNone							= 0,
+	AVVariantPreferenceScalabilityToLosslessAudio	= 1U << 0,
+} API_AVAILABLE(macos(11.3), ios(14.5), tvos(14.5), watchos(7.4));
+
+/*!
+	@property		variantPreferences
+	@abstract		Indicates preferences for variant switching.
+	@discussion
+		Changing variant preferences during playback may result in a variant switch.
+		The default value is AVVariantPreferenceNone.
+*/
+@property AVVariantPreferences variantPreferences API_AVAILABLE(macos(11.3), ios(14.5), tvos(14.5), watchos(7.4));
+
 @end
 
 
diff -ruN /Applications/Xcode_12.4.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVQueuedSampleBufferRendering.h /Applications/Xcode_12.5.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVQueuedSampleBufferRendering.h
--- /Applications/Xcode_12.4.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVQueuedSampleBufferRendering.h	2021-01-08 12:23:06.000000000 -0500
+++ /Applications/Xcode_12.5.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVQueuedSampleBufferRendering.h	2021-01-28 15:09:59.000000000 -0500
@@ -113,6 +113,13 @@
 */
 - (void)stopRequestingMediaData;
 
+/*!
+    @property	hasSufficientMediaDataForReliablePlaybackStart
+    @abstract	Indicates whether the enqueued media data meets the renderer's preroll level.
+    @discussion	Clients should fetch the value of this property to learn if the renderer has had enough media data enqueued to start playback reliably. Starting playback when this property is NO may prevent smooth playback following an immediate start.
+ */
+@property (nonatomic, readonly) BOOL hasSufficientMediaDataForReliablePlaybackStart API_AVAILABLE(macos(11.3), ios(14.5), tvos(14.5), watchos(7.4));
+
 @end
 
 NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_12.4.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVSampleBufferDisplayLayer.h /Applications/Xcode_12.5.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVSampleBufferDisplayLayer.h
--- /Applications/Xcode_12.4.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVSampleBufferDisplayLayer.h	2020-11-30 07:05:50.000000000 -0500
+++ /Applications/Xcode_12.5.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVSampleBufferDisplayLayer.h	2021-01-28 15:22:57.000000000 -0500
@@ -31,6 +31,7 @@
 AVF_EXPORT NSString *const AVSampleBufferDisplayLayerFailedToDecodeNotificationErrorKey API_AVAILABLE(macos(10.10), ios(8.0), tvos(10.2)) API_UNAVAILABLE(watchos); // NSError
 
 AVF_EXPORT NSNotificationName const AVSampleBufferDisplayLayerRequiresFlushToResumeDecodingDidChangeNotification API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0)) API_UNAVAILABLE(watchos); // see requiresFlushToResumeDecoding property
+AVF_EXPORT NSNotificationName const AVSampleBufferDisplayLayerOutputObscuredDueToInsufficientExternalProtectionDidChangeNotification API_AVAILABLE(macos(11.3), ios(14.5), tvos(14.5), watchos(7.4)); // see outputObscuredDueToInsufficientExternalProtection property
 
 API_AVAILABLE(macos(10.8), ios(8.0), tvos(10.2)) API_UNAVAILABLE(watchos)
 @interface AVSampleBufferDisplayLayer : CALayer
@@ -222,6 +223,29 @@
 
 @end
 
+@interface AVSampleBufferDisplayLayer (ProtectedContent)
+
+/*!
+ @property      outputObscuredDueToInsufficientExternalProtection
+ @abstract      Whether or not decoded output is being obscured due to insufficient external protection.
+ 
+ @discussion
+	 The value of this property indicates whether the layer is purposefully obscuring its visual output
+	 because the requirement for an external protection mechanism is not met by the current device
+	 configuration. The change of this property can be observed through AVSampleBufferDisplayLayerOutputObscuredDueToInsufficientExternalProtectionDidChangeNotification
+	 
+	 It is highly recommended that clients whose content requires external
+	 protection observe this property and set the playback rate to zero and display an appropriate user
+	 interface when the value changes to YES.
+	 
+	 Note that the value of this property is dependent on the external protection requirements of the
+	 media being displayed by the layer. These requirements are inherent to the content itself and cannot
+	 be externally specified. If the content does not require external protection, the value of this
+	 property will be NO.
+ */
+@property (nonatomic, readonly) BOOL outputObscuredDueToInsufficientExternalProtection API_AVAILABLE(macos(11.3), ios(14.5), tvos(14.5), watchos(7.4));
+@end
+
 NS_ASSUME_NONNULL_END
 
 #endif  // __has_include(<QuartzCore/CoreAnimation.h>)
diff -ruN /Applications/Xcode_12.4.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVSampleBufferRenderSynchronizer.h /Applications/Xcode_12.5.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVSampleBufferRenderSynchronizer.h
--- /Applications/Xcode_12.4.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVSampleBufferRenderSynchronizer.h	2020-11-30 01:05:10.000000000 -0500
+++ /Applications/Xcode_12.5.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVSampleBufferRenderSynchronizer.h	2021-01-28 15:22:50.000000000 -0500
@@ -76,6 +76,46 @@
 */
 - (void)setRate:(float)rate time:(CMTime)time;
 
+/*!
+	@method			setRate:time:atHostTime:
+	@abstract		Simultaneously sets the playback rate and the relationship between the current time and host time.
+	@param			rate
+		A new timebase rate to set.  Must be greater than or equal to 0.0
+	@param			time
+		A new timebase time to set.  Must be greater than or equal to kCMTimeZero, or kCMTimeInvalid
+	@param			hostTime
+		A new hostTime to set.  Must be greater than or equal to kCMTimeZero, or kCMTimeInvalid
+	@discussion
+		You can use this function to synchronize playback with an external activity.
+ 
+		The timebase is adjusted so that its time will be (or was) time when host time is (or was) hostTime.
+		In other words: if hostTime is in the past, the timebase's time will be interpolated as though the timebase has been running at the requested rate since that time.  If hostTime is in the future, the timebase will immediately start running at the requested rate from an earlier time so that it will reach the requested time at the requested hostTime.
+		It is a responsibility of the client to ensure that proper time and hostTime is set.  This method will not attempt to validate improper time, hostTime values.
+		In addition, it is also the caller’s responsibility to enqueue samples in the connected renderers that match the timeline defined here.
+		Note that any buffers that are in the past of the defined timeline will still be processed by the renderers.
+
+		The recommended approach is to use the output presentation time of the first buffer enqueued in the renderers as time and and an associated hostTime in the future.
+		Example use:
+		CMTime startTime = …;
+		__block CMTime nextBufferTime = startTime;
+		[renderer requestMediaDataWhenReadyOnQueue:queue usingBlock:^{
+			…
+			CMSampleBufferRef sampleBuffer = [self generateSampleBufferFor: nextBufferTime];
+			[renderer enqueueSampleBuffer:sampleBuffer];
+			...
+		}];
+		CMTime inOneSecond = CMTimeAdd(CMClockGetTime(CMClockGetHostTimeClock()), CMTimeMake(1, 1));
+		[synchronizer setRate:rate time:startTime atHostTime:inOneSecond];
+*/
+- (void)setRate:(float)rate time:(CMTime)time atHostTime:(CMTime)hostTime API_AVAILABLE(macos(11.3), ios(14.5), tvos(14.5), watchos(7.4));
+
+/*!
+    @property	delaysRateChangeUntilHasSufficientMediaData
+    @abstract	Indicates whether the playback should be started immediately on rate change request.
+    @discussion	If set to YES, playback will be delayed if the value of hasSufficientMediaDataForReliablePlaybackStart of any added renderer is NO. If set to NO, playback will attempt to start immediately regardless of the value of hasSufficientMediaDataForReliablePlaybackStart of added renderers. Default is YES.
+ */
+@property (nonatomic) BOOL delaysRateChangeUntilHasSufficientMediaData API_AVAILABLE(macos(11.3), ios(14.5), tvos(14.5), watchos(7.4));
+
 @end
 
 @interface AVSampleBufferRenderSynchronizer (AVSampleBufferRenderSynchronizerRendererManagement)
diff -ruN /Applications/Xcode_12.4.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVSemanticSegmentationMatte.h /Applications/Xcode_12.5.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVSemanticSegmentationMatte.h
--- /Applications/Xcode_12.4.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVSemanticSegmentationMatte.h	2020-11-30 07:07:04.000000000 -0500
+++ /Applications/Xcode_12.5.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVSemanticSegmentationMatte.h	2021-01-28 15:31:29.000000000 -0500
@@ -20,7 +20,7 @@
  @discussion
     AVSemanticSegmentationMatteType string constants describe specific types of semantic segmentation matting images that may be captured and stored along with a primary image and may be used to improve the rendering of various effects on that image.
  */
-typedef NSString *AVSemanticSegmentationMatteType NS_STRING_ENUM;
+typedef NSString *AVSemanticSegmentationMatteType NS_TYPED_ENUM;
 
 /*!
  @constant AVSemanticSegmentationMatteTypeSkin

```