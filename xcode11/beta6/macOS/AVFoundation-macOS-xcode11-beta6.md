#AVFoundation.framework
https://github.com/xamarin/xamarin-macios/pull/6852

``` diff
diff -ruN /tmp/94691-22895/AVFoundation.framework/Headers/AVCaptureDevice.h /Applications/Xcode11-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVCaptureDevice.h
--- /tmp/94691-22895/AVFoundation.framework/Headers/AVCaptureDevice.h	2019-08-19 19:26:20.000000000 -0400
+++ /Applications/Xcode11-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVCaptureDevice.h	2019-08-08 04:09:16.000000000 -0400
@@ -460,6 +460,7 @@
     - Auto switching from one camera to the other when zoom factor, light level, and focus position allow this.
     - Higher quality zoom for still captures by fusing images from both cameras.
     - Depth data delivery by measuring the disparity of matched features between the wide and telephoto cameras.
+    - Delivery of photos from constituent devices (wide and telephoto cameras) via a single photo capture request.
  
     A device of this device type does not support the following features:
     - AVCaptureExposureModeCustom and manual exposure bracketing.
@@ -470,6 +471,7 @@
  */
 AVF_EXPORT AVCaptureDeviceType const AVCaptureDeviceTypeBuiltInDualCamera API_AVAILABLE(ios(10.2)) API_UNAVAILABLE(macos) __WATCHOS_PROHIBITED __TVOS_PROHIBITED;
 
+
 /*!
  @constant AVCaptureDeviceTypeBuiltInTrueDepthCamera
     A device that consists of two cameras, one YUV and one Infrared. The infrared camera provides high quality depth information that is synchronized and perspective corrected to frames produced by the YUV camera. While the resolution of the depth data and YUV frames may differ, their field of view and aspect ratio always match. Note that devices of this type may only be discovered using an AVCaptureDeviceDiscoverySession or -[AVCaptureDevice defaultDeviceWithDeviceType:mediaType:position:].
@@ -1141,6 +1143,34 @@
 @end
 
 
+@interface AVCaptureDevice (AVCaptureDeviceToneMapping)
+
+/*!
+ @property globalToneMappingEnabled
+ @abstract
+    Indicates whether the receiver should use global tone mapping.
+ 
+ @discussion
+    Tone mapping is a technique used by the device to map the pixel levels in high dynamic range images to a more limited dynamic range (such as 16 bit to 8 bit), while still retaining as close an appearance as possible. Normally the device employs adaptive, local tone curves to preserve highest image quality and adapt quickly to changing lighting conditions.
+ 
+    This property indicates to the receiver to use a global tone map. If set to YES, the tone map is adjusted dynamically depending on the current scene and the same tone map is applied to all pixels in an image. If set to its default value of NO, different tone maps may be applied to different pixels in an image.
+ 
+    globalToneMappingEnabled may only be set to YES if the receiver's activeFormat.isGlobalToneMappingSupported property returns YES, otherwise an NSGenericException is thrown. Setting globalToneMappingEnabled throws an NSGenericException if called without first obtaining exclusive access to the receiver using lockForConfiguration:.
+ 
+    When global tone mapping is enabled, an AVCapturePhotoOutput connected to the AVCaptureDeviceInput’s session disables all forms of still image fusion, resulting in still images with no automatic stabilization applied.
+ 
+    The receiver’s globalToneMappingEnabled resets to its default value of NO under the following conditions:
+     - The receiver’s activeFormat changes
+     - The receiver’s AVCaptureDeviceInput’s session’s sessionPreset changes
+     - The receiver’s AVCaptureDeviceInput is added to a session
+ 
+    Clients can observe automatic changes to the receiver's globalToneMappingEnabled by key value observing this property.
+ */
+@property(nonatomic, getter=isGlobalToneMappingEnabled) BOOL globalToneMappingEnabled API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(macos) API_UNAVAILABLE(tvos, watchos);
+
+@end
+
+
 /*!
  @enum AVCaptureWhiteBalanceMode
  @abstract
@@ -2080,6 +2110,16 @@
 @property(nonatomic, readonly) float maxISO API_AVAILABLE(ios(8.0)) API_UNAVAILABLE(macos);
 
 /*!
+ @property globalToneMappingSupported
+ @abstract
+    A property indicating whether the format supports global tone mapping.
+ 
+ @discussion
+    globalToneMappingSupported is a BOOL indicating whether the format supports global tone mapping. See AVCaptureDevice's globalToneMappingEnabled property.
+ */
+@property(nonatomic, readonly, getter=isGlobalToneMappingSupported) BOOL globalToneMappingSupported API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(macos) API_UNAVAILABLE(tvos, watchos);
+
+/*!
  @property videoHDRSupported
  @abstract
     A property indicating whether the format supports high dynamic range streaming.
diff -ruN /tmp/94691-22895/AVFoundation.framework/Headers/AVCapturePhotoOutput.h /Applications/Xcode11-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVCapturePhotoOutput.h
--- /tmp/94691-22895/AVFoundation.framework/Headers/AVCapturePhotoOutput.h	2019-08-19 19:26:19.000000000 -0400
+++ /Applications/Xcode11-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVCapturePhotoOutput.h	2019-08-06 20:59:16.000000000 -0400
@@ -1527,7 +1527,7 @@
     An AVCameraCalibrationData object representing the calibration information for the camera providing the photo.
 
  @discussion
-    Camera calibration data is only present if you call -[AVCapturePhotoSettings setCameraCalibrationDataDeliveryEnabled:YES]. When requesting dualCameraDualPhotoDeliveryEnabled plus cameraCalibrationDataDeliveryEnabled, camera calibration information is delivered with both photos. Telephoto camera calibration data is presented with the telephoto AVCapturePhoto, and wide-angle camera calibration data is presented with the wide AVCapturePhoto.
+    Camera calibration data is only present if you set AVCapturePhotoSettings.setCameraCalibrationDataDeliveryEnabled to YES. When requesting dualCameraDualPhotoDeliveryEnabled plus cameraCalibrationDataDeliveryEnabled, camera calibration information is delivered with both photos. Telephoto camera calibration data is presented with the telephoto AVCapturePhoto, and wide-angle camera calibration data is presented with the wide AVCapturePhoto.
  */
 @property(nullable, readonly) AVCameraCalibrationData *cameraCalibrationData API_UNAVAILABLE(macos);
 
diff -ruN /tmp/94691-22895/AVFoundation.framework/Headers/AVCaptureSession.h /Applications/Xcode11-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVCaptureSession.h
--- /tmp/94691-22895/AVFoundation.framework/Headers/AVCaptureSession.h	2019-08-19 19:26:19.000000000 -0400
+++ /Applications/Xcode11-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVCaptureSession.h	2019-08-06 21:10:32.000000000 -0400
@@ -520,7 +520,7 @@
         - The max frame rate supported by the source devices' active formats. The higher the max frame rate, the higher the cost.
         - Whether the source devices' active formats are binned or not. Binned formats require substantially less hardware bandwidth, and therefore result in a lower cost.
         - The number of sources configured to deliver streaming disparity / depth via AVCaptureDepthDataOutput. The higher the number of cameras configured to produce depth, the higher the cost.
-    In order to reduce hardwareCost, consider picking an activeFormat with a reduced field of view, or a binned format. You may also use AVCaptureDeviceInput's videoMinFrameDurationOverride property to artificially limit the max frame rate (which is the reciprocal of the min frame duration) of a source device to a lower value. By doing so, you only pay the hardware cost for the max frame rate you intend to use.
+    In order to reduce hardwareCost, consider picking a sensor-cropped activeFormat, or a binned format. You may also use AVCaptureDeviceInput's videoMinFrameDurationOverride property to artificially limit the max frame rate (which is the reciprocal of the min frame duration) of a source device to a lower value. By doing so, you only pay the hardware cost for the max frame rate you intend to use.
  */
 @property(nonatomic, readonly) float hardwareCost;
 
diff -ruN /tmp/94691-22895/AVFoundation.framework/Headers/AVDepthData.h /Applications/Xcode11-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVDepthData.h
--- /tmp/94691-22895/AVFoundation.framework/Headers/AVDepthData.h	2019-08-19 19:26:20.000000000 -0400
+++ /Applications/Xcode11-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVDepthData.h	2019-08-05 02:21:37.000000000 -0400
@@ -225,7 +225,7 @@
     The calibration data of the camera with which AVDepthData map's values are aligned.
  
  @discussion
-    See AVCameraCalibrationData for more information.
+    See AVCameraCalibrationData for more information. This property may return nil if no camera calibration data is available for the depth data.
  */
 @property(nullable, readonly) AVCameraCalibrationData *cameraCalibrationData;
 
diff -ruN /tmp/94691-22895/AVFoundation.framework/Headers/AVFoundation.apinotes /Applications/Xcode11-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVFoundation.apinotes
--- /tmp/94691-22895/AVFoundation.framework/Headers/AVFoundation.apinotes	2019-07-21 22:50:39.000000000 -0400
+++ /Applications/Xcode11-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVFoundation.apinotes	2019-07-31 02:55:37.000000000 -0400
@@ -2484,34 +2484,6 @@
       PropertyKind: Instance
       Type: 'NSArray<NSString *> *'
       Nullability: O
-  Enumerators:
-  # AVAudioSession Error Codes
-  - Name: AVAudioSessionErrorCodeNone
-    SwiftName: codeNone
-  - Name: AVAudioSessionErrorCodeMediaServicesFailed
-    SwiftName: codeMediaServicesFailed
-  - Name: AVAudioSessionErrorCodeIsBusy
-    SwiftName: codeIsBusy
-  - Name: AVAudioSessionErrorCodeIncompatibleCategory
-    SwiftName: codeIncompatibleCategory
-  - Name: AVAudioSessionErrorCodeCannotInterruptOthers
-    SwiftName: codeCannotInterruptOthers
-  - Name: AVAudioSessionErrorCodeMissingEntitlement
-    SwiftName: codeMissingEntitlement
-  - Name: AVAudioSessionErrorCodeSiriIsRecording
-    SwiftName: codeSiriIsRecording
-  - Name: AVAudioSessionErrorCodeCannotStartPlaying
-    SwiftName: codeCannotStartPlaying
-  - Name: AVAudioSessionErrorCodeCannotStartRecording
-    SwiftName: codeCannotStartRecording
-  - Name: AVAudioSessionErrorCodeBadParam
-    SwiftName: codeBadParam
-  - Name: AVAudioSessionErrorCodeInsufficientPriority
-    SwiftName: insufficientPriority
-  - Name: AVAudioSessionErrorCodeResourceNotAvailable
-    SwiftName: codeResourceNotAvailable
-  - Name: AVAudioSessionErrorCodeUnspecified
-    SwiftName: codeUnspecified
   Tags:
   - Name: AVAssetExportSessionStatus
     SwiftName: AVAssetExportSessionStatus
@@ -2524,8 +2496,6 @@
 # AVAudioSession Options and Enums
   - Name: AVAudioSessionCategoryOptions
     SwiftName: AVAudioSessionCategoryOptions
-  - Name: AVAudioSessionErrorCode
-    SwiftName: AVAudioSessionErrorCode
   - Name: AVAudioSessionInterruptionOptions
     SwiftName: AVAudioSessionInterruptionOptions
   - Name: AVAudioSessionInterruptionType

```