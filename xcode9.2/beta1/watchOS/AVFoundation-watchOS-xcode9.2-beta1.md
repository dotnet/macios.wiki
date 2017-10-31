#AVFoundation.framework

``` diff
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVCaptureSystemPressure.h /Applications/Xcode92-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVCaptureSystemPressure.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVCaptureSystemPressure.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode92-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVCaptureSystemPressure.h	2017-10-25 23:16:54.000000000 -0400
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
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVContentKeySession.h /Applications/Xcode92-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVContentKeySession.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVContentKeySession.h	2017-08-04 23:11:26.000000000 -0400
+++ /Applications/Xcode92-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVContentKeySession.h	2017-10-26 01:28:51.000000000 -0400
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
 
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVDisplayCriteria.h /Applications/Xcode92-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVDisplayCriteria.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVDisplayCriteria.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode92-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVDisplayCriteria.h	2017-10-26 01:28:51.000000000 -0400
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
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVFoundation.apinotes /Applications/Xcode92-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVFoundation.apinotes
--- /Applications/Xcode.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVFoundation.apinotes	2017-08-15 00:41:46.000000000 -0400
+++ /Applications/Xcode92-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVFoundation.apinotes	2017-10-26 00:21:07.000000000 -0400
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
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVFoundation.h /Applications/Xcode92-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVFoundation.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVFoundation.h	2017-08-04 23:45:32.000000000 -0400
+++ /Applications/Xcode92-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVFoundation.h	2017-10-26 01:28:48.000000000 -0400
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
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVSampleBufferAudioRenderer.h /Applications/Xcode92-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVSampleBufferAudioRenderer.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVSampleBufferAudioRenderer.h	2017-08-04 23:11:27.000000000 -0400
+++ /Applications/Xcode92-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVSampleBufferAudioRenderer.h	2017-10-24 04:12:53.000000000 -0400
@@ -63,7 +63,7 @@
  
 		If multiple AVSampleBufferAudioRenderers with different values for audioOutputDeviceUniqueID are attached to the same AVSampleBufferRenderSynchronizer, audio may not stay in sync during playback.  To avoid this, ensure that all synchronized AVSampleBufferAudioRenderers are using the same audio output device.
 */
-@property (nonatomic, copy, nullable) NSString *audioOutputDeviceUniqueID API_AVAILABLE(macos(10.13));
+@property (nonatomic, copy, nullable) NSString *audioOutputDeviceUniqueID API_AVAILABLE(macos(10.13)) API_UNAVAILABLE(ios, tvos, watchos);
 
 /*!
 	@property		audioTimePitchAlgorithm

```