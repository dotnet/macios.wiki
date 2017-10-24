#AVFoundation.framework
##mandel

``` diff
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVCaptureDevice.h /Applications/Xcode91-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVCaptureDevice.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVCaptureDevice.h	2017-08-01 01:06:06.000000000 -0400
+++ /Applications/Xcode91-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVCaptureDevice.h	2017-09-16 01:14:22.000000000 -0400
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
+AVF_EXPORT AVCaptureDeviceType const AVCaptureDeviceTypeBuiltInTrueDepthCamera NS_AVAILABLE_IOS(11_0) __TVOS_PROHIBITED;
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
+@property(nonatomic, readonly) AVCaptureSystemPressureState *systemPressureState API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(macos, watchos, tvos);
+
+@end
+
+
 /*!
  @enum AVCaptureFlashMode
  @abstract
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVCaptureSession.h /Applications/Xcode91-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVCaptureSession.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVCaptureSession.h	2017-08-15 00:41:00.000000000 -0400
+++ /Applications/Xcode91-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVCaptureSession.h	2017-09-16 01:19:28.000000000 -0400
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
+    AVCaptureSessionInterruptionReasonVideoDeviceNotAvailableDueToSystemPressure NS_AVAILABLE_IOS(11_0) = 5,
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
+AVF_EXPORT NSString *const AVCaptureSessionInterruptionSystemPressureStateKey NS_AVAILABLE_IOS(11_0) __TVOS_PROHIBITED;
+
+/*!
  @constant AVCaptureSessionInterruptionEndedNotification
  @abstract
     Posted when an instance of AVCaptureSession ceases to be interrupted.
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVCaptureSystemPressure.h /Applications/Xcode91-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVCaptureSystemPressure.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVCaptureSystemPressure.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode91-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVCaptureSystemPressure.h	2017-09-16 01:14:22.000000000 -0400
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
+typedef NSString *AVCaptureSystemPressureLevel NS_STRING_ENUM API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(macos, watchos, tvos);
+
+/*!
+ @constant AVCaptureSystemPressureLevelNominal
+    System pressure level is normal (not pressured).
+ */
+AVF_EXPORT AVCaptureSystemPressureLevel const AVCaptureSystemPressureLevelNominal API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(macos, watchos, tvos);
+
+/*!
+ @constant AVCaptureSystemPressureLevelFair
+    System pressure is slightly elevated.
+ */
+AVF_EXPORT AVCaptureSystemPressureLevel const AVCaptureSystemPressureLevelFair API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(macos, watchos, tvos);
+
+/*!
+ @constant AVCaptureSystemPressureLevelSerious
+    System pressure is highly elevated. Capture performance may be impacted. Frame rate throttling is advised.
+ */
+AVF_EXPORT AVCaptureSystemPressureLevel const AVCaptureSystemPressureLevelSerious API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(macos, watchos, tvos);
+
+/*!
+ @constant AVCaptureSystemPressureLevelCritical
+    System pressure is critically elevated. Capture quality and performance are significantly impacted. Frame rate throttling is highly advised.
+ */
+AVF_EXPORT AVCaptureSystemPressureLevel const AVCaptureSystemPressureLevelCritical API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(macos, watchos, tvos);
+
+/*!
+ @constant AVCaptureSystemPressureLevelShutdown
+    System pressure is beyond critical. Capture must immediately stop.
+ */
+AVF_EXPORT AVCaptureSystemPressureLevel const AVCaptureSystemPressureLevelShutdown API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(macos, watchos, tvos);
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
+} API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(macos, watchos, tvos);
+
+@class AVCaptureSystemPressureStateInternal;
+
+/*!
+ @class AVCaptureSystemPressureState
+ @abstract
+    A model object describing a system pressure level and contributing factors to the pressured state.
+ 
+ @discussion
+    Beginning in iOS 11.0, AVCaptureDevice can report its current system pressure state. System pressure refers to a state in which capture quality is degraded or capture hardware availability is limited due to factors such as overall system temperature, insufficient battery charge for current peak power requirements, or camera module temperature.
+ */
+API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(macos, watchos, tvos)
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
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVFoundation.apinotes /Applications/Xcode91-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVFoundation.apinotes
--- /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVFoundation.apinotes	2017-08-15 00:40:59.000000000 -0400
+++ /Applications/Xcode91-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVFoundation.apinotes	2017-09-16 01:14:21.000000000 -0400
@@ -181,6 +181,8 @@
     MethodKind: Class
     Availability: nonswift
     AvailabilityMsg: 'use object initializers instead'
+- Name: AVCaptureSystemPressureState
+  SwiftName: AVCaptureDevice.SystemPressureState
 - Name: AVCaptureVideoDataOutput
   Methods:
   - Selector: 'availableVideoCodecTypesForAssetWriterWithOutputFileType:'
@@ -549,6 +551,8 @@
   SwiftName: AVCaptureOutput.DataDroppedReason
 - Name: AVCaptureSessionInterruptionReason
   SwiftName: AVCaptureSession.InterruptionReason
+- Name: AVCaptureSystemPressureFactors
+  SwiftName: AVCaptureSystemPressureState.Factors
 - Name: AVCaptureTorchMode
   SwiftName: AVCaptureDevice.TorchMode
 - Name: AVCaptureWhiteBalanceMode
@@ -566,6 +570,8 @@
   SwiftName: AVCaptureDevice.DeviceType
 - Name: AVCaptureSessionPreset
   SwiftName: AVCaptureSession.Preset
+- Name: AVCaptureSystemPressureLevel
+  SwiftName: AVCaptureSystemPressureState.Level
 - Name: AVCaptureWhiteBalanceChromaticityValues
   SwiftName: AVCaptureDevice.WhiteBalanceChromaticityValues
 - Name: AVCaptureWhiteBalanceGains
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVFoundation.h /Applications/Xcode91-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVFoundation.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVFoundation.h	2017-08-29 23:41:08.000000000 -0400
+++ /Applications/Xcode91-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVFoundation.h	2017-09-16 01:19:27.000000000 -0400
@@ -48,6 +48,7 @@
 #import <AVFoundation/AVCaptureInput.h>
 #import <AVFoundation/AVCaptureOutput.h>
 #import <AVFoundation/AVCaptureSession.h>
+#import <AVFoundation/AVCaptureSystemPressure.h>
 #import <AVFoundation/AVCaptureVideoPreviewLayer.h>
 #endif
 

```