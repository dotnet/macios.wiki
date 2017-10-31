#AVFoundation.framework

``` diff
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVAsset.h /Applications/Xcode92-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVAsset.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVAsset.h	2017-08-15 00:41:47.000000000 -0400
+++ /Applications/Xcode92-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVAsset.h	2017-10-26 00:15:29.000000000 -0400
@@ -54,6 +54,10 @@
 @class AVMediaSelection;
 @class AVCompositionTrack;
 
+#if TARGET_OS_IPHONE
+@class AVDisplayCriteria;
+#endif // TARGET_OS_IPHONE
+
 @class AVAssetInternal;
 
 NS_CLASS_AVAILABLE(10_7, 4_0)
@@ -93,6 +97,14 @@
 */
 @property (nonatomic, readonly) CGSize naturalSize NS_DEPRECATED(10_7, 10_8, 4_0, 5_0);
 
+#if TARGET_OS_IPHONE
+/*!
+ @property	preferredDisplayCriteria
+ @abstract	Guides to a display mode that is optimal for playing this particular asset.
+ */
+@property (nonatomic, readonly) AVDisplayCriteria *preferredDisplayCriteria API_AVAILABLE(tvos(11.2)) API_UNAVAILABLE(ios, macos, watchos);
+#endif // TARGET_OS_IPHONE
+
 @end
 
 
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVAssetResourceLoader.h /Applications/Xcode92-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVAssetResourceLoader.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVAssetResourceLoader.h	2017-08-15 00:41:47.000000000 -0400
+++ /Applications/Xcode92-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVAssetResourceLoader.h	2017-10-26 00:21:08.000000000 -0400
@@ -271,6 +271,13 @@
 */
 @property (nonatomic, copy, nullable) NSString *contentType;
 
+/*!
+ @property		allowedContentTypes
+ @abstract		An array showing the types of data which will be accepted as a valid response for the requested resource.
+ @discussion	If allowedContentTypes is nonnil and the contentType property is not in allowedContentTypes, an exception will be raised.
+*/
+@property (nonatomic, readonly, nullable) NSArray <NSString *> *allowedContentTypes API_AVAILABLE(ios(11.2), tvos(11.2), macos(10.13.2), watchos(4.2));
+
 /*! 
  @property 		contentLength
  @abstract		Indicates the length of the requested resource, in bytes.
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVCaptureDevice.h /Applications/Xcode92-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVCaptureDevice.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVCaptureDevice.h	2017-08-15 00:41:48.000000000 -0400
+++ /Applications/Xcode92-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVCaptureDevice.h	2017-10-26 00:15:30.000000000 -0400
@@ -51,6 +51,7 @@
 
 @class AVCaptureDeviceFormat;
 @class AVCaptureDeviceInputSource;
+@class AVCaptureSystemPressureState;
 @class AVCaptureDeviceInternal;
 
 /*!
@@ -459,11 +460,12 @@
 
 /*!
  @constant AVCaptureDeviceTypeBuiltInDualCamera
-    A device that consists of two fixed focal length cameras, one wide and one telephoto. Note that devices of this type may only be discovered using an AVCaptureDeviceDiscoverySession.
+    A device that consists of two fixed focal length cameras, one wide and one telephoto. Note that devices of this type may only be discovered using an AVCaptureDeviceDiscoverySession or -[AVCaptureDevice defaultDeviceWithDeviceType:mediaType:position:].
  
-    A device of this device type supports the following new features:
+    A device of this device type supports the following features:
     - Auto switching from one camera to the other when zoom factor, light level, and focus position allow this.
     - Higher quality zoom for still captures by fusing images from both cameras.
+    - Depth data delivery by measuring the disparity of matched features between the wide and telephoto cameras.
  
     A device of this device type does not support the following features:
     - AVCaptureExposureModeCustom and manual exposure bracketing.
@@ -475,6 +477,12 @@
 AVF_EXPORT AVCaptureDeviceType const AVCaptureDeviceTypeBuiltInDualCamera NS_AVAILABLE_IOS(10_2) __TVOS_PROHIBITED;
 
 /*!
+ @constant AVCaptureDeviceTypeBuiltInTrueDepthCamera
+    A device that consists of two cameras, one YUV and one Infrared. The infrared camera provides high quality depth information that is synchronized and perspective corrected to frames produced by the YUV camera. While the resolution of the depth data and YUV frames may differ, their field of view and aspect ratio always match. Note that devices of this type may only be discovered using an AVCaptureDeviceDiscoverySession or -[AVCaptureDevice defaultDeviceWithDeviceType:mediaType:position:].
+ */
+AVF_EXPORT AVCaptureDeviceType const AVCaptureDeviceTypeBuiltInTrueDepthCamera NS_AVAILABLE_IOS(11_1) __TVOS_PROHIBITED;
+
+/*!
  @constant AVCaptureDeviceTypeBuiltInDuoCamera
     A deprecated synonym for AVCaptureDeviceTypeBuiltInDualCamera. Please use AVCaptureDeviceTypeBuiltInDualCamera instead.
  */
@@ -515,6 +523,21 @@
 @end
 
 
+@interface AVCaptureDevice (AVCaptureDeviceSystemPressure)
+
+/*!
+ @property systemPressureState
+ @abstract
+    A key-value observable property indicating the capture device's current system pressure state.
+ 
+ @discussion
+    This property indicates whether the capture device is currently subject to an elevated system pressure condition. When system pressure reaches AVCaptureSystemPressureLevelShutdown, the capture device cannot continue to provide input, so the AVCaptureSession becomes interrupted until the pressured state abates. System pressure can be effectively mitigated by lowering the device's activeVideoMinFrameDuration in response to changes in the systemPressureState. Clients are encouraged to implement frame rate throttling to bring system pressure down if their capture use case can tolerate a reduced frame rate.
+ */
+@property(nonatomic, readonly) AVCaptureSystemPressureState *systemPressureState API_AVAILABLE(ios(11.1)) API_UNAVAILABLE(macos, watchos, tvos);
+
+@end
+
+
 /*!
  @enum AVCaptureFlashMode
  @abstract
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVCaptureSession.h /Applications/Xcode92-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVCaptureSession.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVCaptureSession.h	2017-08-29 23:41:09.000000000 -0400
+++ /Applications/Xcode92-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVCaptureSession.h	2017-10-25 23:16:54.000000000 -0400
@@ -81,12 +81,15 @@
     An interruption caused by the video device temporarily being made unavailable, for instance, when stolen away by another AVCaptureSession.
  @constant AVCaptureSessionInterruptionReasonVideoDeviceNotAvailableWithMultipleForegroundApps
     An interruption caused when the app is running in a multi-app layout, causing resource contention and degraded recording quality of service. Given your present AVCaptureSession configuration, the session may only be run if your app occupies the full screen.
+ @constant AVCaptureSessionInterruptionReasonVideoDeviceNotAvailableDueToSystemPressure
+    An interruption caused by the video device temporarily being made unavailable due to system pressure, such as thermal duress. See AVCaptureDevice's AVCaptureSystemPressure category for more information.
  */
 typedef NS_ENUM(NSInteger, AVCaptureSessionInterruptionReason) {
     AVCaptureSessionInterruptionReasonVideoDeviceNotAvailableInBackground               = 1,
     AVCaptureSessionInterruptionReasonAudioDeviceInUseByAnotherClient                   = 2,
     AVCaptureSessionInterruptionReasonVideoDeviceInUseByAnotherClient                   = 3,
     AVCaptureSessionInterruptionReasonVideoDeviceNotAvailableWithMultipleForegroundApps = 4,
+    AVCaptureSessionInterruptionReasonVideoDeviceNotAvailableDueToSystemPressure NS_AVAILABLE_IOS(11_1) = 5,
 } NS_AVAILABLE_IOS(9_0) __TVOS_PROHIBITED;
 
 
@@ -101,6 +104,16 @@
 AVF_EXPORT NSString *const AVCaptureSessionInterruptionReasonKey NS_AVAILABLE_IOS(9_0) __TVOS_PROHIBITED;
 
 /*!
+ @constant AVCaptureSessionInterruptionSystemPressureStateKey
+ @abstract
+    The key used to provide an AVCaptureSystemPressureState indicating the system pressure level and contributing factors that caused the interruption.
+ 
+ @discussion
+    This key is only present when the AVCaptureSessionInterruptionReasonKey equals AVCaptureSessionInterruptionReasonVideoDeviceNotAvailableDueToSystemPressure.
+ */
+AVF_EXPORT NSString *const AVCaptureSessionInterruptionSystemPressureStateKey NS_AVAILABLE_IOS(11_1) __TVOS_PROHIBITED;
+
+/*!
  @constant AVCaptureSessionInterruptionEndedNotification
  @abstract
     Posted when an instance of AVCaptureSession ceases to be interrupted.
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVCaptureSystemPressure.h /Applications/Xcode92-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVCaptureSystemPressure.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVCaptureSystemPressure.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode92-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVCaptureSystemPressure.h	2017-10-25 23:16:54.000000000 -0400
@@ -0,0 +1,108 @@
+/*
+    File:  AVCaptureSystemPressure.h
+ 
+    Framework:  AVFoundation
+ 
+    Copyright 2017 Apple Inc. All rights reserved.
+*/
+
+#import <AVFoundation/AVBase.h>
+#import <Foundation/Foundation.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+/*!
+ @group AVCaptureSystemPressureLevel string constants
+ 
+ @discussion
+    The AVCaptureSystemPressureLevel string constants describe varying levels of system pressure that affect capture hardware availability and/or quality.
+ */
+typedef NSString *AVCaptureSystemPressureLevel NS_STRING_ENUM API_AVAILABLE(ios(11.1)) API_UNAVAILABLE(macos, watchos, tvos);
+
+/*!
+ @constant AVCaptureSystemPressureLevelNominal
+    System pressure level is normal (not pressured).
+ */
+AVF_EXPORT AVCaptureSystemPressureLevel const AVCaptureSystemPressureLevelNominal API_AVAILABLE(ios(11.1)) API_UNAVAILABLE(macos, watchos, tvos);
+
+/*!
+ @constant AVCaptureSystemPressureLevelFair
+    System pressure is slightly elevated.
+ */
+AVF_EXPORT AVCaptureSystemPressureLevel const AVCaptureSystemPressureLevelFair API_AVAILABLE(ios(11.1)) API_UNAVAILABLE(macos, watchos, tvos);
+
+/*!
+ @constant AVCaptureSystemPressureLevelSerious
+    System pressure is highly elevated. Capture performance may be impacted. Frame rate throttling is advised.
+ */
+AVF_EXPORT AVCaptureSystemPressureLevel const AVCaptureSystemPressureLevelSerious API_AVAILABLE(ios(11.1)) API_UNAVAILABLE(macos, watchos, tvos);
+
+/*!
+ @constant AVCaptureSystemPressureLevelCritical
+    System pressure is critically elevated. Capture quality and performance are significantly impacted. Frame rate throttling is highly advised.
+ */
+AVF_EXPORT AVCaptureSystemPressureLevel const AVCaptureSystemPressureLevelCritical API_AVAILABLE(ios(11.1)) API_UNAVAILABLE(macos, watchos, tvos);
+
+/*!
+ @constant AVCaptureSystemPressureLevelShutdown
+    System pressure is beyond critical. Capture must immediately stop.
+ */
+AVF_EXPORT AVCaptureSystemPressureLevel const AVCaptureSystemPressureLevelShutdown API_AVAILABLE(ios(11.1)) API_UNAVAILABLE(macos, watchos, tvos);
+
+/*!
+ @enum AVCaptureSystemPressureFactors
+ @abstract
+    Constants indicating factors contributing to the current system pressured state.
+ 
+ @constant AVCaptureSystemPressureFactorNone
+    Indicates that the system is not currently pressured.
+ @constant AVCaptureSystemPressureFactorSystemTemperature
+    Indicates that the entire system is currently experiencing an elevated thermal level.
+ @constant AVCaptureSystemPressureFactorPeakPower
+    Indicates that the system's peak power requirements exceed the battery's current capacity and may result in a system power off.
+ @constant AVCaptureSystemPressureFactorDepthModuleTemperature
+    Indicates that the module capturing depth information is operating at an elevated temperature. As system pressure increases, depth quality may become degraded.
+ */
+typedef NS_OPTIONS(NSUInteger, AVCaptureSystemPressureFactors) {
+    AVCaptureSystemPressureFactorNone                   = 0UL,
+    AVCaptureSystemPressureFactorSystemTemperature      = (1UL << 0),
+    AVCaptureSystemPressureFactorPeakPower              = (1UL << 1),
+    AVCaptureSystemPressureFactorDepthModuleTemperature = (1UL << 2),
+} API_AVAILABLE(ios(11.1)) API_UNAVAILABLE(macos, watchos, tvos);
+
+@class AVCaptureSystemPressureStateInternal;
+
+/*!
+ @class AVCaptureSystemPressureState
+ @abstract
+    A model object describing a system pressure level and contributing factors to the pressured state.
+ 
+ @discussion
+    Beginning in iOS 11.1, AVCaptureDevice can report its current system pressure state. System pressure refers to a state in which capture quality is degraded or capture hardware availability is limited due to factors such as overall system temperature, insufficient battery charge for current peak power requirements, or camera module temperature.
+ */
+API_AVAILABLE(ios(11.1)) API_UNAVAILABLE(macos, watchos, tvos)
+@interface AVCaptureSystemPressureState : NSObject
+{
+@private
+    AVCaptureSystemPressureStateInternal *_internal;
+}
+
+AV_INIT_UNAVAILABLE
+
+/*!
+ @property level
+ @discussion
+    An enumerated string value characterizing the pressure level to which the system is currently elevated.
+ */
+@property(atomic, readonly) AVCaptureSystemPressureLevel level;
+
+/*!
+ @property factors
+ @discussion
+    A bitmask of values indicating the factors contributing to the current system pressure level.
+ */
+@property(atomic, readonly) AVCaptureSystemPressureFactors factors;
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVContentKeySession.h /Applications/Xcode92-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVContentKeySession.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVContentKeySession.h	2017-08-04 23:11:26.000000000 -0400
+++ /Applications/Xcode92-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVContentKeySession.h	2017-10-26 01:28:51.000000000 -0400
@@ -431,7 +431,16 @@
  @abstract      Informs the receiver to process a persistable content key request.
  @discussion    When you receive an AVContentKeyRequest via -contentKeySession:didProvideContentKeyRequest: and you want the resulting key response to produce a key that can persist across multiple playback sessions, you must invoke -respondByRequestingPersistableContentKeyRequest on that AVContentKeyRequest in order to signal that you want to process an AVPersistableContentKeyRequest instead. If the underlying protocol supports persistable content keys, in response your delegate will receive an AVPersistableContentKeyRequest via -contentKeySession:didProvidePersistableContentKeyRequest:. NSInternalInconsistencyException will be raised, if you are attempting to create and use a persistable key but your AVContentKeySession delegate does not respond to contentKeySession:didProvidePersistableContentKeyRequest:.
  */
-- (void)respondByRequestingPersistableContentKeyRequest API_AVAILABLE(ios(10.3)) API_UNAVAILABLE(macos, tvos, watchos);
+- (void)respondByRequestingPersistableContentKeyRequest API_DEPRECATED("Use respondByRequestingPersistableContentKeyRequestAndReturnError: instead.", ios(10.3, 11.2)) API_UNAVAILABLE(macos, tvos, watchos);
+/*
+ @method		respondByRequestingPersistableContentKeyRequestAndReturnError:
+ @abstract		Informs the receiver to process a persistable content key request.
+ @param			outError
+				The error returned if a persistable content key request cannot be requested.
+ @result		YES if sucessful. If NO, this request should be responded to via processContentKeyResponse: or processContentKeyResponseError:.
+ @discussion	When you receive an AVContentKeyRequest via -contentKeySession:didProvideContentKeyRequest: and you want the resulting key response to produce a key that can persist across multiple playback sessions, you must invoke -respondByRequestingPersistableContentKeyRequest on that AVContentKeyRequest in order to signal that you want to process an AVPersistableContentKeyRequest instead. If the underlying protocol supports persistable content keys, in response your delegate will receive an AVPersistableContentKeyRequest via -contentKeySession:didProvidePersistableContentKeyRequest:. NSInternalInconsistencyException will be raised, if you are attempting to create and use a persistable key but your AVContentKeySession delegate does not respond to contentKeySession:didProvidePersistableContentKeyRequest:.
+*/
+- (BOOL)respondByRequestingPersistableContentKeyRequestAndReturnError:(NSError **)outError API_AVAILABLE(ios(11.2)) API_UNAVAILABLE(macos, tvos, watchos);
 
 @end
 
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVDisplayCriteria.h /Applications/Xcode92-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVDisplayCriteria.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVDisplayCriteria.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode92-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVDisplayCriteria.h	2017-10-25 23:15:24.000000000 -0400
@@ -0,0 +1,32 @@
+/*
+	File:  AVDisplayCriteria.h
+
+	Framework:  AVFoundation
+
+	Copyright 2017 Apple Inc. All rights reserved.
+
+*/
+
+#import <AVFoundation/AVBase.h>
+#import <Foundation/Foundation.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+@class AVDisplayCriteriaInternal;
+
+/*
+ @class			AVDisplayCriteria
+ @abstract		AVDisplayCriteria is an abstract set of properties that is used to guide the selection of a display mode.
+ @discussion	Certain display modes are more suitable for certain types of content.
+ */
+
+NS_CLASS_AVAILABLE_IOS(11_2) __IOS_PROHIBITED
+@interface AVDisplayCriteria : NSObject <NSCopying>
+{
+@private
+	AVDisplayCriteriaInternal *_displayCriteria;
+}
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVError.h /Applications/Xcode92-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVError.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVError.h	2017-08-01 01:06:06.000000000 -0400
+++ /Applications/Xcode92-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVError.h	2017-10-25 23:16:54.000000000 -0400
@@ -107,4 +107,5 @@
 	AVErrorContentNotUpdated NS_AVAILABLE(10_13, 11_0)	= -11866,
 	AVErrorNoLongerPlayable	 NS_AVAILABLE(10_13, 11_0)	= -11867,
 	AVErrorNoCompatibleAlternatesForExternalDisplay API_AVAILABLE(macos(10.13), ios(11.0), tvos(11.0)) __WATCHOS_PROHIBITED = -11868,
+	AVErrorNoSourceTrack API_AVAILABLE(macos(10.13.2), ios(11.2), tvos(11.2)) __WATCHOS_PROHIBITED = -11869,
 };
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVFoundation.apinotes /Applications/Xcode92-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVFoundation.apinotes
--- /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVFoundation.apinotes	2017-08-15 00:41:46.000000000 -0400
+++ /Applications/Xcode92-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVFoundation.apinotes	2017-10-26 00:21:07.000000000 -0400
@@ -181,6 +181,8 @@
     MethodKind: Class
     Availability: nonswift
     AvailabilityMsg: 'use object initializers instead'
+- Name: AVCaptureSystemPressureState
+  SwiftName: AVCaptureDevice.SystemPressureState
 - Name: AVCaptureVideoDataOutput
   Methods:
   - Selector: 'availableVideoCodecTypesForAssetWriterWithOutputFileType:'
@@ -528,6 +530,10 @@
   SwiftName: addMovieHeaderToDestination
 - Name: AVMusicSequenceLoadSMF_ChannelsToTracks
   SwiftName: smfChannelsToTracks
+- Name: AVPlayerHDRModeHDR10
+  SwiftName: hdr10
+- Name: AVPlayerHDRModeHLG
+  SwiftName: hlg
 Tags:
 - Name: AVCaptureAutoFocusRangeRestriction
   SwiftName: AVCaptureDevice.AutoFocusRangeRestriction
@@ -549,6 +555,8 @@
   SwiftName: AVCaptureOutput.DataDroppedReason
 - Name: AVCaptureSessionInterruptionReason
   SwiftName: AVCaptureSession.InterruptionReason
+- Name: AVCaptureSystemPressureFactors
+  SwiftName: AVCaptureSystemPressureState.Factors
 - Name: AVCaptureTorchMode
   SwiftName: AVCaptureDevice.TorchMode
 - Name: AVCaptureWhiteBalanceMode
@@ -559,6 +567,8 @@
   SwiftName: AVDepthData.Quality
 - Name: AVError
   NSErrorDomain: AVFoundationErrorDomain
+- Name: AVPlayerHDRMode
+  SwiftName: AVPlayer.HDRMode
 Typedefs:
 - Name: AVCaptureDeviceTransportControlsSpeed
   SwiftName: AVCaptureDevice.TransportControlsSpeed
@@ -566,6 +576,8 @@
   SwiftName: AVCaptureDevice.DeviceType
 - Name: AVCaptureSessionPreset
   SwiftName: AVCaptureSession.Preset
+- Name: AVCaptureSystemPressureLevel
+  SwiftName: AVCaptureSystemPressureState.Level
 - Name: AVCaptureWhiteBalanceChromaticityValues
   SwiftName: AVCaptureDevice.WhiteBalanceChromaticityValues
 - Name: AVCaptureWhiteBalanceGains
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVFoundation.h /Applications/Xcode92-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVFoundation.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVFoundation.h	2017-08-15 00:40:59.000000000 -0400
+++ /Applications/Xcode92-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVFoundation.h	2017-10-25 23:15:19.000000000 -0400
@@ -48,6 +48,7 @@
 #import <AVFoundation/AVCaptureInput.h>
 #import <AVFoundation/AVCaptureOutput.h>
 #import <AVFoundation/AVCaptureSession.h>
+#import <AVFoundation/AVCaptureSystemPressure.h>
 #import <AVFoundation/AVCaptureVideoPreviewLayer.h>
 #endif
 
@@ -85,9 +86,7 @@
 #import <AVFoundation/AVPlayerLooper.h>
 #import <AVFoundation/AVPlayerMediaSelectionCriteria.h>
 #import <AVFoundation/AVQueuedSampleBufferRendering.h>
-#if (TARGET_OS_EMBEDDED || TARGET_OS_IPHONE)
 #import <AVFoundation/AVRouteDetector.h>
-#endif
 #import <AVFoundation/AVSampleBufferAudioRenderer.h>
 #import <AVFoundation/AVSampleBufferDisplayLayer.h>
 #import <AVFoundation/AVSampleBufferRenderSynchronizer.h>
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVPlayer.h /Applications/Xcode92-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVPlayer.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVPlayer.h	2017-08-01 01:06:07.000000000 -0400
+++ /Applications/Xcode92-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVPlayer.h	2017-10-24 04:12:53.000000000 -0400
@@ -669,6 +669,45 @@
 
 @end
 
+/*!
+ @typedef AVPlayerHDRMode
+ @abstract  A bitfield type that specifies an HDR mode.
+ 
+ @constant	AVPlayerHDRModeHLG
+ @abstract	Indicates that HLG (Hybrid Log-Gamma) HDR mode is available.
+ @constant	AVPlayerHDRModeHDR10
+ @abstract	Indicates that HDR10 HDR mode is available.
+ @constant	AVPlayerHDRModeDolbyVision
+ @abstract	Indicates that Dolby Vision HDR mode is available.
+ */
+typedef NS_OPTIONS(NSInteger, AVPlayerHDRMode) {
+	AVPlayerHDRModeHLG				= 0x1,
+	AVPlayerHDRModeHDR10				= 0x2,
+	AVPlayerHDRModeDolbyVision		= 0x4,
+} API_AVAILABLE(ios(11.2), tvos(11.2)) API_UNAVAILABLE(macos, watchos);
+
+@interface AVPlayer (AVPlayerPlaybackCapabilities)
+
+/*!
+	 @property		availableHDRModes
+	 @abstract		An array of AVPlayerHDRMode values that indicates the HDR modes the device can play to an appropriate display.   A value of 0 indicates that no HDR modes are supported.
+ 
+	 @discussion
+		 This property indicates all of the HDR modes that the device can play.  Each value indicates that an appropriate HDR display is available for the specified HDR mode.  Additionally, the device must be capable of playing the specified HDR type.  This property does not indicate whether video contains HDR content, whether HDR video is currently playing, or whether video is playing on an HDR display.
+*/
+@property (class, nonatomic, readonly) AVPlayerHDRMode availableHDRModes API_AVAILABLE(ios(11.2), tvos(11.2)) API_UNAVAILABLE(macos, watchos);
+
+/*!
+	 @constant		AVPlayerAvailableHDRModesDidChangeNotification
+	 @abstract		A notification that fires whenever availableHDRModes changes.
+ 
+	 @discussion
+		 This notification fires when a value is added or removed from the list of availableHDRModes.  This can be caused by display connection/disconnection or resource changes.
+*/
+API_AVAILABLE(ios(11.2), tvos(11.2)) API_UNAVAILABLE(macos, watchos)
+AVF_EXPORT NSNotificationName const AVPlayerAvailableHDRModesDidChangeNotification;
+
+@end
 
 @interface AVPlayer (AVPlayerDeprecated)
 
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVSampleBufferAudioRenderer.h /Applications/Xcode92-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVSampleBufferAudioRenderer.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVSampleBufferAudioRenderer.h	2017-08-04 23:11:27.000000000 -0400
+++ /Applications/Xcode92-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVSampleBufferAudioRenderer.h	2017-10-24 04:12:53.000000000 -0400
@@ -63,7 +63,7 @@
  
 		If multiple AVSampleBufferAudioRenderers with different values for audioOutputDeviceUniqueID are attached to the same AVSampleBufferRenderSynchronizer, audio may not stay in sync during playback.  To avoid this, ensure that all synchronized AVSampleBufferAudioRenderers are using the same audio output device.
 */
-@property (nonatomic, copy, nullable) NSString *audioOutputDeviceUniqueID API_AVAILABLE(macos(10.13));
+@property (nonatomic, copy, nullable) NSString *audioOutputDeviceUniqueID API_AVAILABLE(macos(10.13)) API_UNAVAILABLE(ios, tvos, watchos);
 
 /*!
 	@property		audioTimePitchAlgorithm

```