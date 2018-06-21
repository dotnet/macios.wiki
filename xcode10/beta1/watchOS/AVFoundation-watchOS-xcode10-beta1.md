#AVFoundation.framework
https://github.com/xamarin/xamarin-macios/pull/4313

``` diff
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVBase.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVBase.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVBase.h	2018-03-14 01:06:13.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVBase.h	2018-05-19 02:18:57.000000000 -0700
@@ -197,3 +197,5 @@
 	#define __TVOS_PROHIBITED
 #endif
 #endif
+
+
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVCameraCalibrationData.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVCameraCalibrationData.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVCameraCalibrationData.h	2018-02-26 21:54:25.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVCameraCalibrationData.h	2018-05-31 01:40:19.000000000 -0700
@@ -23,7 +23,7 @@
  @discussion
     When rendering effects to images produced by cameras, or performing computer vision tasks such as correcting images for geometric distortions, it is necessary to characterize the camera's calibration information, such as its pixel focal length, principal point, lens distortion characteristics, etc. AVCameraCalibrationData provides this information.
  */
-NS_CLASS_AVAILABLE(10_13, 11_0) __TVOS_AVAILABLE(11_0) __WATCHOS_PROHIBITED
+API_AVAILABLE(macos(10.13), ios(11.0), tvos(11.0)) __WATCHOS_PROHIBITED
 @interface AVCameraCalibrationData : NSObject
 {
 @private
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVCaptureDataOutputSynchronizer.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVCaptureDataOutputSynchronizer.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVCaptureDataOutputSynchronizer.h	2018-03-14 01:06:13.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVCaptureDataOutputSynchronizer.h	2018-05-30 21:11:18.000000000 -0700
@@ -29,7 +29,7 @@
  
     Note that the AVCaptureDataOutputSynchronizer overrides each data output's -setSampleBufferDelegate:queue:, -setDepthDataDelegate:queue:, or -setMetadataObjectsDelegate:queue: method call. -[AVCaptureVideoDataOutput alwaysDiscardsLateVideoFrames] and -[AVCaptureDepthData alwaysDiscardsLateDepthData] properties are honored.
  */
-NS_CLASS_AVAILABLE_IOS(11_0) __TVOS_PROHIBITED __WATCHOS_PROHIBITED
+API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(macos) __WATCHOS_PROHIBITED __TVOS_PROHIBITED
 @interface AVCaptureDataOutputSynchronizer : NSObject
 {
 @private
@@ -97,7 +97,7 @@
 @end
 
 
-NS_AVAILABLE_IOS(11_0) __TVOS_PROHIBITED __WATCHOS_PROHIBITED
+API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(macos) __WATCHOS_PROHIBITED __TVOS_PROHIBITED
 @protocol AVCaptureDataOutputSynchronizerDelegate <NSObject>
 
 @required
@@ -132,7 +132,7 @@
  @discussion
     AVCaptureDataOutputSynchronizer's -dataOutputSynchronizer:didOutputSynchronizedDataCollection: delegate method delivers a collection of AVCaptureSynchronizedData objects which can be iterated by use AVCaptureOutput. AVCaptureSynchronizedDataCollection supports object subscripting and fast enumeration of the data outputs as keys.
  */
-NS_CLASS_AVAILABLE_IOS(11_0) __TVOS_PROHIBITED __WATCHOS_PROHIBITED
+API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(macos) __WATCHOS_PROHIBITED __TVOS_PROHIBITED
 @interface AVCaptureSynchronizedDataCollection : NSObject <NSFastEnumeration>
 {
 @private
@@ -194,7 +194,7 @@
  @discussion
     AVCaptureDataOutputSynchronizer's -dataOutputSynchronizer:didOutputSynchronizedData: delegate callback delivers a dictionary of key/value pairs, with the keys being the AVCaptureOutput instances returning data, and the values being concrete subclasses of AVCaptureSynchronizedData.
  */
-NS_CLASS_AVAILABLE_IOS(11_0) __TVOS_PROHIBITED __WATCHOS_PROHIBITED
+API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(macos) __WATCHOS_PROHIBITED __TVOS_PROHIBITED
 @interface AVCaptureSynchronizedData : NSObject
 {
 @private
@@ -228,7 +228,7 @@
  @discussion
     Synchronized sample buffer data is valid for the duration of AVCaptureDataOutputSynchronizer's -dataOutputSynchronizer:didOutputSynchronizedData: delegate callback. To extend the sample buffer data beyond the callback, you must CFRetain it, and later call CFRelease when you're done with it.
  */
-NS_CLASS_AVAILABLE_IOS(11_0) __TVOS_PROHIBITED __WATCHOS_PROHIBITED
+API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(macos) __WATCHOS_PROHIBITED __TVOS_PROHIBITED
 @interface AVCaptureSynchronizedSampleBufferData : AVCaptureSynchronizedData
 {
 @private
@@ -280,7 +280,7 @@
  @discussion
     A single AVCaptureMetadataOutput may be configured to deliver multiple kinds of metadata objects (such as QRCodes and detected faces). AVCaptureSynchronizedMetadataObjectData's -metadataObjects array may contain multiple AVMetadataObject subclasses, depending on how the AVCaptureMetadataOutput was configured. All synchronized metadata objects share a common timestamp.
  */
-NS_CLASS_AVAILABLE_IOS(11_0) __TVOS_PROHIBITED __WATCHOS_PROHIBITED
+API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(macos) __WATCHOS_PROHIBITED __TVOS_PROHIBITED
 @interface AVCaptureSynchronizedMetadataObjectData : AVCaptureSynchronizedData
 {
 @private
@@ -312,7 +312,7 @@
  @discussion
     Depth data, like video, may be dropped if not serviced in a timely fashion.
  */
-NS_CLASS_AVAILABLE_IOS(11_0) __TVOS_PROHIBITED __WATCHOS_PROHIBITED
+API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(macos) __WATCHOS_PROHIBITED __TVOS_PROHIBITED
 @interface AVCaptureSynchronizedDepthData : AVCaptureSynchronizedData
 {
 @private
@@ -325,7 +325,7 @@
     An instance of AVDepthData.
  
  @discussion
-    If depthDataWasDropped is YES, the returned depthData was dropped before it could be delivered to you, and thus this AVDepthDAta is a shell containing format information and calibration data, but no actual pixel map data. This property is never nil. If a data output has no data to return, it is simply not present in the dictionary of synchronized data returned by AVCaptureDataOutputSynchronizer's -dataOutputSynchronizer:didOutputSynchronizedData: delegate callback.
+    If depthDataWasDropped is YES, the returned depthData was dropped before it could be delivered to you, and thus this AVDepthData is a shell containing format information and calibration data, but no actual pixel map data. This property is never nil. If a data output has no data to return, it is simply not present in the dictionary of synchronized data returned by AVCaptureDataOutputSynchronizer's -dataOutputSynchronizer:didOutputSynchronizedData: delegate callback.
  */
 @property(readonly) AVDepthData *depthData;
 
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVCaptureDepthDataOutput.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVCaptureDepthDataOutput.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVCaptureDepthDataOutput.h	2018-03-14 00:32:57.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVCaptureDepthDataOutput.h	2018-05-31 01:40:56.000000000 -0700
@@ -3,7 +3,7 @@
  
     Framework:  AVFoundation
  
-    Copyright 2016-2017 Apple Inc. All rights reserved.
+    Copyright 2016-2018 Apple Inc. All rights reserved.
 */
 
 #import <AVFoundation/AVMediaFormat.h>
@@ -28,7 +28,7 @@
  
     AVCaptureDepthDataOutput always provides depth data in the format expressed by its source's -[AVCaptureDevice activeDepthDataFormat] property. If you wish to receive depth data in another format, you may choose from the -[AVCaptureDevice activeFormat]'s -[AVCaptureDeviceFormat supportedDepthDataFormats], and set it using -[AVCaptureDevice setActiveDepthDataFormat:].
  */
-NS_CLASS_AVAILABLE_IOS(11_0) __TVOS_PROHIBITED __WATCHOS_PROHIBITED
+API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(macos) __WATCHOS_PROHIBITED __TVOS_PROHIBITED
 @interface AVCaptureDepthDataOutput : AVCaptureOutput
 {
 @private
@@ -56,7 +56,7 @@
  
     A serial dispatch queue must be used to guarantee that depth data will be delivered in order. The callbackQueue parameter may not be NULL, except when setting the delegate to nil.
  */
-- (void)setDelegate:(id<AVCaptureDepthDataOutputDelegate>)delegate callbackQueue:(dispatch_queue_t)callbackQueue;
+- (void)setDelegate:(nullable id<AVCaptureDepthDataOutputDelegate>)delegate callbackQueue:(nullable dispatch_queue_t)callbackQueue;
 
 /*!
  @property delegate
@@ -66,7 +66,7 @@
  @discussion
     The value of this property is an object conforming to the AVCaptureDepthDataOutputDelegate protocol that receives depth data as it is captured. The delegate is set using the setDelegate:queue: method.
  */
-@property(nonatomic, readonly) id<AVCaptureDepthDataOutputDelegate> delegate;
+@property(nonatomic, readonly, nullable) id<AVCaptureDepthDataOutputDelegate> delegate;
 
 /*!
  @property delegateCallbackQueue
@@ -76,7 +76,7 @@
  @discussion
     The value of this property is a dispatch_queue_t. The queue is set using the setDelegate:queue: method.
  */
-@property(nonatomic, readonly) dispatch_queue_t delegateCallbackQueue;
+@property(nonatomic, readonly, nullable) dispatch_queue_t delegateCallbackQueue;
 
 /*!
  @property alwaysDiscardsLateDepthData
@@ -106,7 +106,7 @@
  @abstract
     Defines an interface for delegates of AVCaptureDepthDataOutput to receive captured depth data and be notified of late depth data that were dropped.
  */
-NS_AVAILABLE_IOS(11_0) __TVOS_PROHIBITED __WATCHOS_PROHIBITED
+API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(macos) __WATCHOS_PROHIBITED __TVOS_PROHIBITED
 @protocol AVCaptureDepthDataOutputDelegate <NSObject>
 
 @optional
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVCaptureOutputBase.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVCaptureOutputBase.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVCaptureOutputBase.h	2018-04-27 21:39:41.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVCaptureOutputBase.h	2018-05-31 01:39:33.000000000 -0700
@@ -30,7 +30,7 @@
 
     Concrete AVCaptureOutput instances can be added to an AVCaptureSession using the -[AVCaptureSession addOutput:] and -[AVCaptureSession addOutputWithNoConnections:] methods.
  */
-NS_CLASS_AVAILABLE(10_7, 4_0) __TVOS_PROHIBITED __WATCHOS_PROHIBITED
+API_AVAILABLE(macos(10.7), ios(4.0)) __WATCHOS_PROHIBITED __TVOS_PROHIBITED
 @interface AVCaptureOutput : NSObject
 {
 @private
@@ -60,7 +60,7 @@
  @discussion
     This convenience method returns the first AVCaptureConnection in the receiver's connections array that has an AVCaptureInputPort of the specified mediaType. If no connection with the specified mediaType is found, nil is returned.
  */
-- (nullable AVCaptureConnection *)connectionWithMediaType:(AVMediaType)mediaType NS_AVAILABLE(10_7, 5_0);
+- (nullable AVCaptureConnection *)connectionWithMediaType:(AVMediaType)mediaType API_AVAILABLE(ios(5.0));
 
 /*!
  @method transformedMetadataObjectForMetadataObject:connection:
@@ -81,7 +81,7 @@
  
     transformedMetadataObjectForMetadataObject:connection: alters the visual properties of the provided metadata object to match the physical rotation / mirroring of the sample buffers provided by the receiver through the indicated connection. I.e., for video data output, adjusted metadata object coordinates are rotated/mirrored. For still image and movie file output, they are not.
  */
-- (nullable AVMetadataObject *)transformedMetadataObjectForMetadataObject:(AVMetadataObject *)metadataObject connection:(AVCaptureConnection *)connection NS_AVAILABLE_IOS(6_0);
+- (nullable AVMetadataObject *)transformedMetadataObjectForMetadataObject:(AVMetadataObject *)metadataObject connection:(AVCaptureConnection *)connection API_AVAILABLE(ios(6.0)) API_UNAVAILABLE(macos);
 
 /*!
  @method metadataOutputRectOfInterestForRect:
@@ -96,7 +96,7 @@
  @discussion
     AVCaptureMetadataOutput rectOfInterest is expressed as a CGRect where {0,0} represents the top left of the picture area, and {1,1} represents the bottom right on an unrotated picture. This convenience method converts a rectangle in the coordinate space of the receiver to a rectangle of interest in the coordinate space of an AVCaptureMetadataOutput whose AVCaptureDevice is providing input to the receiver. The conversion takes orientation, mirroring, and scaling into consideration. See -transformedMetadataObjectForMetadataObject:connection: for a full discussion of how orientation and mirroring are applied to sample buffers passing through the output.
  */
-- (CGRect)metadataOutputRectOfInterestForRect:(CGRect)rectInOutputCoordinates NS_AVAILABLE_IOS(7_0);
+- (CGRect)metadataOutputRectOfInterestForRect:(CGRect)rectInOutputCoordinates API_AVAILABLE(ios(7.0)) API_UNAVAILABLE(macos);
 
 /*!
  @method rectForMetadataOutputRectOfInterest:
@@ -111,7 +111,7 @@
  @discussion
     AVCaptureMetadataOutput rectOfInterest is expressed as a CGRect where {0,0} represents the top left of the picture area, and {1,1} represents the bottom right on an unrotated picture. This convenience method converts a rectangle in the coordinate space of an AVCaptureMetadataOutput whose AVCaptureDevice is providing input to the coordinate space of the receiver. The conversion takes orientation, mirroring, and scaling into consideration. See -transformedMetadataObjectForMetadataObject:connection: for a full discussion of how orientation and mirroring are applied to sample buffers passing through the output.
  */
-- (CGRect)rectForMetadataOutputRectOfInterest:(CGRect)rectInMetadataOutputCoordinates NS_AVAILABLE_IOS(7_0);
+- (CGRect)rectForMetadataOutputRectOfInterest:(CGRect)rectInMetadataOutputCoordinates API_AVAILABLE(ios(7.0)) API_UNAVAILABLE(macos);
 
 @end
 
@@ -135,6 +135,6 @@
     AVCaptureOutputDataDroppedReasonLateData      = 1,
     AVCaptureOutputDataDroppedReasonOutOfBuffers  = 2,
     AVCaptureOutputDataDroppedReasonDiscontinuity = 3,
-} NS_AVAILABLE_IOS(11_0) __TVOS_PROHIBITED __WATCHOS_PROHIBITED;
+} API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(macos) __WATCHOS_PROHIBITED __TVOS_PROHIBITED;
 
 NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVCaptureSessionPreset.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVCaptureSessionPreset.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVCaptureSessionPreset.h	2018-04-27 21:44:29.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVCaptureSessionPreset.h	2018-05-19 02:18:57.000000000 -0700
@@ -17,7 +17,7 @@
  @discussion
     Clients may use an AVCaptureSessionPreset to set the format for output on an AVCaptureSession.
  */
-typedef NSString * AVCaptureSessionPreset NS_STRING_ENUM NS_AVAILABLE(10_7, 4_0) __TVOS_PROHIBITED __WATCHOS_PROHIBITED;
+typedef NSString * AVCaptureSessionPreset NS_STRING_ENUM API_AVAILABLE(macos(10.7), ios(4.0)) __WATCHOS_PROHIBITED __TVOS_PROHIBITED;
 
 /*!
  @constant AVCaptureSessionPresetPhoto
@@ -27,7 +27,7 @@
  @discussion
     Clients may set an AVCaptureSession instance's sessionPreset to AVCaptureSessionPresetPhoto for full resolution photo quality output.
  */
-AVF_EXPORT AVCaptureSessionPreset const AVCaptureSessionPresetPhoto NS_AVAILABLE(10_7, 4_0) __TVOS_PROHIBITED __WATCHOS_PROHIBITED;
+AVF_EXPORT AVCaptureSessionPreset const AVCaptureSessionPresetPhoto API_AVAILABLE(macos(10.7), ios(4.0)) __WATCHOS_PROHIBITED __TVOS_PROHIBITED;
 
 /*!
  @constant AVCaptureSessionPresetHigh
@@ -37,7 +37,7 @@
  @discussion
     Clients may set an AVCaptureSession instance's sessionPreset to AVCaptureSessionPresetHigh to achieve high quality video and audio output. AVCaptureSessionPresetHigh is the default sessionPreset value.
  */
-AVF_EXPORT AVCaptureSessionPreset const AVCaptureSessionPresetHigh NS_AVAILABLE(10_7, 4_0) __TVOS_PROHIBITED __WATCHOS_PROHIBITED;
+AVF_EXPORT AVCaptureSessionPreset const AVCaptureSessionPresetHigh API_AVAILABLE(macos(10.7), ios(4.0)) __WATCHOS_PROHIBITED __TVOS_PROHIBITED;
 
 /*!
  @constant AVCaptureSessionPresetMedium
@@ -47,7 +47,7 @@
  @discussion
     Clients may set an AVCaptureSession instance's sessionPreset to AVCaptureSessionPresetMedium to achieve output video and audio bitrates suitable for sharing over WiFi.
  */
-AVF_EXPORT AVCaptureSessionPreset const AVCaptureSessionPresetMedium NS_AVAILABLE(10_7, 4_0) __TVOS_PROHIBITED __WATCHOS_PROHIBITED;
+AVF_EXPORT AVCaptureSessionPreset const AVCaptureSessionPresetMedium API_AVAILABLE(macos(10.7), ios(4.0)) __WATCHOS_PROHIBITED __TVOS_PROHIBITED;
 
 /*!
  @constant AVCaptureSessionPresetLow
@@ -57,7 +57,7 @@
  @discussion
     Clients may set an AVCaptureSession instance's sessionPreset to AVCaptureSessionPresetLow to achieve output video and audio bitrates suitable for sharing over 3G.
  */
-AVF_EXPORT AVCaptureSessionPreset const AVCaptureSessionPresetLow NS_AVAILABLE(10_7, 4_0) __TVOS_PROHIBITED __WATCHOS_PROHIBITED;
+AVF_EXPORT AVCaptureSessionPreset const AVCaptureSessionPresetLow API_AVAILABLE(macos(10.7), ios(4.0)) __WATCHOS_PROHIBITED __TVOS_PROHIBITED;
 
 /*!
  @constant AVCaptureSessionPreset320x240
@@ -67,7 +67,7 @@
  @discussion
     Clients may set an AVCaptureSession instance's sessionPreset to AVCaptureSessionPreset320x240 to achieve 320x240 output.
  */
-AVF_EXPORT AVCaptureSessionPreset const AVCaptureSessionPreset320x240 NS_AVAILABLE_MAC(10_7) __TVOS_PROHIBITED __WATCHOS_PROHIBITED;
+AVF_EXPORT AVCaptureSessionPreset const AVCaptureSessionPreset320x240 API_AVAILABLE(macos(10.7)) API_UNAVAILABLE(ios, watchos, tvos);
 
 /*!
  @constant AVCaptureSessionPreset352x288
@@ -77,7 +77,7 @@
  @discussion
     Clients may set an AVCaptureSession instance's sessionPreset to AVCaptureSessionPreset352x288 to achieve CIF quality (352x288) output.
  */
-AVF_EXPORT AVCaptureSessionPreset const AVCaptureSessionPreset352x288 NS_AVAILABLE(10_7, 5_0) __TVOS_PROHIBITED __WATCHOS_PROHIBITED;
+AVF_EXPORT AVCaptureSessionPreset const AVCaptureSessionPreset352x288 API_AVAILABLE(macos(10.7), ios(5.0)) __WATCHOS_PROHIBITED __TVOS_PROHIBITED;
 
 /*!
  @constant AVCaptureSessionPreset640x480
@@ -87,7 +87,7 @@
  @discussion
     Clients may set an AVCaptureSession instance's sessionPreset to AVCaptureSessionPreset640x480 to achieve VGA quality (640x480) output.
  */
-AVF_EXPORT AVCaptureSessionPreset const AVCaptureSessionPreset640x480 NS_AVAILABLE(10_7, 4_0) __TVOS_PROHIBITED __WATCHOS_PROHIBITED;
+AVF_EXPORT AVCaptureSessionPreset const AVCaptureSessionPreset640x480 API_AVAILABLE(macos(10.7), ios(4.0)) __WATCHOS_PROHIBITED __TVOS_PROHIBITED;
 
 /*!
  @constant AVCaptureSessionPreset960x540
@@ -97,7 +97,7 @@
  @discussion
     Clients may set an AVCaptureSession instance's sessionPreset to AVCaptureSessionPreset960x540 to achieve quarter HD quality (960x540) output.
  */
-AVF_EXPORT AVCaptureSessionPreset const AVCaptureSessionPreset960x540 NS_AVAILABLE_MAC(10_7) __TVOS_PROHIBITED __WATCHOS_PROHIBITED;
+AVF_EXPORT AVCaptureSessionPreset const AVCaptureSessionPreset960x540 API_AVAILABLE(macos(10.7)) API_UNAVAILABLE(ios, watchos, tvos);
 
 /*!
  @constant AVCaptureSessionPreset1280x720
@@ -107,7 +107,7 @@
  @discussion
     Clients may set an AVCaptureSession instance's sessionPreset to AVCaptureSessionPreset1280x720 to achieve 1280x720 output.
  */
-AVF_EXPORT AVCaptureSessionPreset const AVCaptureSessionPreset1280x720 NS_AVAILABLE(10_7, 4_0) __TVOS_PROHIBITED __WATCHOS_PROHIBITED;
+AVF_EXPORT AVCaptureSessionPreset const AVCaptureSessionPreset1280x720 API_AVAILABLE(macos(10.7), ios(4.0)) __WATCHOS_PROHIBITED __TVOS_PROHIBITED;
 
 /*!
  @constant AVCaptureSessionPreset1920x1080
@@ -117,7 +117,7 @@
  @discussion
     Clients may set an AVCaptureSession instance's sessionPreset to AVCaptureSessionPreset1920x1080 to achieve 1920x1080 output.
  */
-AVF_EXPORT AVCaptureSessionPreset const AVCaptureSessionPreset1920x1080 NS_AVAILABLE_IOS(5_0) __TVOS_PROHIBITED __WATCHOS_PROHIBITED;
+AVF_EXPORT AVCaptureSessionPreset const AVCaptureSessionPreset1920x1080 API_AVAILABLE(ios(5.0)) API_UNAVAILABLE(macos) __WATCHOS_PROHIBITED __TVOS_PROHIBITED;
 
 /*!
  @constant AVCaptureSessionPreset3840x2160
@@ -127,7 +127,7 @@
  @discussion
     Clients may set an AVCaptureSession instance's sessionPreset to AVCaptureSessionPreset3840x2160 to achieve 3840x2160 output.
  */
-AVF_EXPORT AVCaptureSessionPreset const AVCaptureSessionPreset3840x2160 NS_AVAILABLE_IOS(9_0) __TVOS_PROHIBITED __WATCHOS_PROHIBITED;
+AVF_EXPORT AVCaptureSessionPreset const AVCaptureSessionPreset3840x2160 API_AVAILABLE(ios(9.0)) API_UNAVAILABLE(macos) __WATCHOS_PROHIBITED __TVOS_PROHIBITED;
 
 /*!
  @constant AVCaptureSessionPresetiFrame960x540
@@ -137,7 +137,7 @@
  @discussion
     Clients may set an AVCaptureSession instance's sessionPreset to AVCaptureSessionPresetiFrame960x540 to achieve 960x540 quality iFrame H.264 video at ~30 Mbits/sec with AAC audio. QuickTime movies captured in iFrame format are optimal for editing applications.
  */
-AVF_EXPORT AVCaptureSessionPreset const AVCaptureSessionPresetiFrame960x540 NS_AVAILABLE(10_9, 5_0) __TVOS_PROHIBITED __WATCHOS_PROHIBITED;
+AVF_EXPORT AVCaptureSessionPreset const AVCaptureSessionPresetiFrame960x540 API_AVAILABLE(macos(10.9), ios(5.0)) __WATCHOS_PROHIBITED __TVOS_PROHIBITED;
 
 /*!
  @constant AVCaptureSessionPresetiFrame1280x720
@@ -147,7 +147,7 @@
  @discussion
     Clients may set an AVCaptureSession instance's sessionPreset to AVCaptureSessionPresetiFrame1280x720 to achieve 1280x720 quality iFrame H.264 video at ~40 Mbits/sec with AAC audio. QuickTime movies captured in iFrame format are optimal for editing applications.
  */
-AVF_EXPORT AVCaptureSessionPreset const AVCaptureSessionPresetiFrame1280x720 NS_AVAILABLE(10_9, 5_0) __TVOS_PROHIBITED __WATCHOS_PROHIBITED;
+AVF_EXPORT AVCaptureSessionPreset const AVCaptureSessionPresetiFrame1280x720 API_AVAILABLE(macos(10.9), ios(5.0)) __WATCHOS_PROHIBITED __TVOS_PROHIBITED;
 
 /*!
  @constant AVCaptureSessionPresetInputPriority
@@ -157,6 +157,6 @@
  @discussion
     By calling -setSessionPreset:, clients can easily configure an AVCaptureSession to produce a desired quality of service level. The session configures its inputs and outputs optimally to produce the QoS level indicated. Clients who need to ensure a particular input format is chosen can use AVCaptureDevice's -setActiveFormat: method. When a client sets the active format on a device, the associated session's -sessionPreset property automatically changes to AVCaptureSessionPresetInputPriority. This change indicates that the input format selected by the client now dictates the quality of service level provided at the outputs. When a client sets the session preset to anything other than AVCaptureSessionPresetInputPriority, the session resumes responsibility for configuring inputs and outputs, and is free to change its inputs' activeFormat as needed.
  */
-AVF_EXPORT AVCaptureSessionPreset const AVCaptureSessionPresetInputPriority NS_AVAILABLE_IOS(7_0) __TVOS_PROHIBITED __WATCHOS_PROHIBITED;
+AVF_EXPORT AVCaptureSessionPreset const AVCaptureSessionPresetInputPriority API_AVAILABLE(ios(7.0)) API_UNAVAILABLE(macos) __WATCHOS_PROHIBITED __TVOS_PROHIBITED;
 
 NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVCaptureSystemPressure.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVCaptureSystemPressure.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVCaptureSystemPressure.h	2018-04-27 21:39:41.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVCaptureSystemPressure.h	2018-05-31 01:40:56.000000000 -0700
@@ -17,37 +17,37 @@
  @discussion
     The AVCaptureSystemPressureLevel string constants describe varying levels of system pressure that affect capture hardware availability and/or quality.
  */
-typedef NSString *AVCaptureSystemPressureLevel NS_STRING_ENUM API_AVAILABLE(ios(11.1)) API_UNAVAILABLE(macos, watchos, tvos);
+typedef NSString *AVCaptureSystemPressureLevel NS_STRING_ENUM API_AVAILABLE(ios(11.1)) API_UNAVAILABLE(macos, watchos, tvos) ;
 
 /*!
  @constant AVCaptureSystemPressureLevelNominal
     System pressure level is normal (not pressured).
  */
-AVF_EXPORT AVCaptureSystemPressureLevel const AVCaptureSystemPressureLevelNominal API_AVAILABLE(ios(11.1)) API_UNAVAILABLE(macos, watchos, tvos);
+AVF_EXPORT AVCaptureSystemPressureLevel const AVCaptureSystemPressureLevelNominal API_AVAILABLE(ios(11.1)) API_UNAVAILABLE(macos, watchos, tvos) ;
 
 /*!
  @constant AVCaptureSystemPressureLevelFair
     System pressure is slightly elevated.
  */
-AVF_EXPORT AVCaptureSystemPressureLevel const AVCaptureSystemPressureLevelFair API_AVAILABLE(ios(11.1)) API_UNAVAILABLE(macos, watchos, tvos);
+AVF_EXPORT AVCaptureSystemPressureLevel const AVCaptureSystemPressureLevelFair API_AVAILABLE(ios(11.1)) API_UNAVAILABLE(macos, watchos, tvos) ;
 
 /*!
  @constant AVCaptureSystemPressureLevelSerious
     System pressure is highly elevated. Capture performance may be impacted. Frame rate throttling is advised.
  */
-AVF_EXPORT AVCaptureSystemPressureLevel const AVCaptureSystemPressureLevelSerious API_AVAILABLE(ios(11.1)) API_UNAVAILABLE(macos, watchos, tvos);
+AVF_EXPORT AVCaptureSystemPressureLevel const AVCaptureSystemPressureLevelSerious API_AVAILABLE(ios(11.1)) API_UNAVAILABLE(macos, watchos, tvos) ;
 
 /*!
  @constant AVCaptureSystemPressureLevelCritical
     System pressure is critically elevated. Capture quality and performance are significantly impacted. Frame rate throttling is highly advised.
  */
-AVF_EXPORT AVCaptureSystemPressureLevel const AVCaptureSystemPressureLevelCritical API_AVAILABLE(ios(11.1)) API_UNAVAILABLE(macos, watchos, tvos);
+AVF_EXPORT AVCaptureSystemPressureLevel const AVCaptureSystemPressureLevelCritical API_AVAILABLE(ios(11.1)) API_UNAVAILABLE(macos, watchos, tvos) ;
 
 /*!
  @constant AVCaptureSystemPressureLevelShutdown
     System pressure is beyond critical. Capture must immediately stop.
  */
-AVF_EXPORT AVCaptureSystemPressureLevel const AVCaptureSystemPressureLevelShutdown API_AVAILABLE(ios(11.1)) API_UNAVAILABLE(macos, watchos, tvos);
+AVF_EXPORT AVCaptureSystemPressureLevel const AVCaptureSystemPressureLevelShutdown API_AVAILABLE(ios(11.1)) API_UNAVAILABLE(macos, watchos, tvos) ;
 
 /*!
  @enum AVCaptureSystemPressureFactors
@@ -68,7 +68,7 @@
     AVCaptureSystemPressureFactorSystemTemperature      = (1UL << 0),
     AVCaptureSystemPressureFactorPeakPower              = (1UL << 1),
     AVCaptureSystemPressureFactorDepthModuleTemperature = (1UL << 2),
-} API_AVAILABLE(ios(11.1)) API_UNAVAILABLE(macos, watchos, tvos);
+} API_AVAILABLE(ios(11.1)) API_UNAVAILABLE(macos, watchos, tvos) ;
 
 @class AVCaptureSystemPressureStateInternal;
 
@@ -80,7 +80,7 @@
  @discussion
     Beginning in iOS 11.1, AVCaptureDevice can report its current system pressure state. System pressure refers to a state in which capture quality is degraded or capture hardware availability is limited due to factors such as overall system temperature, insufficient battery charge for current peak power requirements, or camera module temperature.
  */
-API_AVAILABLE(ios(11.1)) API_UNAVAILABLE(macos, watchos, tvos)
+API_AVAILABLE(ios(11.1)) API_UNAVAILABLE(macos, watchos, tvos) 
 @interface AVCaptureSystemPressureState : NSObject
 {
 @private
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVContentKeySession.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVContentKeySession.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVContentKeySession.h	2018-03-14 01:06:13.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVContentKeySession.h	2018-05-31 01:40:02.000000000 -0700
@@ -1,7 +1,7 @@
 /*
     File: AVContentKeySession.h
 
-    Copyright (c) 2015-2017 Apple Inc. All rights reserved.
+    Copyright (c) 2015-2018 Apple Inc. All rights reserved.
 */
 
 #import <AVFoundation/AVBase.h>
@@ -32,25 +32,26 @@
  @group         AVContentKeySystem string constants
  @brief         Used by AVContentKeySession to determine the method of key delivery
  */
-typedef NSString *AVContentKeySystem NS_STRING_ENUM API_AVAILABLE(macos(10.12.4), ios(10.3), tvos(10.2)) API_UNAVAILABLE(watchos);
+typedef NSString *AVContentKeySystem NS_STRING_ENUM API_AVAILABLE(macos(10.12.4), ios(10.3), tvos(10.2)) __WATCHOS_PROHIBITED;
 
 /*!
  @constant      AVContentKeySystemFairPlayStreaming
  @discussion    Used to specify FairPlay Streaming (FPS) as the method of key delivery.
  */
-AVF_EXPORT AVContentKeySystem const AVContentKeySystemFairPlayStreaming API_AVAILABLE(macos(10.12.4), ios(10.3), tvos(10.2)) API_UNAVAILABLE(watchos);
+AVF_EXPORT AVContentKeySystem const AVContentKeySystemFairPlayStreaming API_AVAILABLE(macos(10.12.4), ios(10.3), tvos(10.2)) __WATCHOS_PROHIBITED;
 
 /*!
  @constant      AVContentKeySystemClearKey
  @discussion    Used to specify clear key as the method of key delivery.
  */
-AVF_EXPORT AVContentKeySystem const AVContentKeySystemClearKey API_AVAILABLE(macos(10.13), ios(11.0), tvos(11.0)) API_UNAVAILABLE(watchos);
+AVF_EXPORT AVContentKeySystem const AVContentKeySystemClearKey API_AVAILABLE(macos(10.13), ios(11.0), tvos(11.0)) __WATCHOS_PROHIBITED;
 
-API_AVAILABLE(macos(10.12.4), ios(10.3), tvos(10.2)) API_UNAVAILABLE(watchos)
+API_AVAILABLE(macos(10.12.4), ios(10.3), tvos(10.2)) __WATCHOS_PROHIBITED
 @interface AVContentKeySession : NSObject {
 @private
     AVContentKeySessionInternal *_session;
 }
+AV_INIT_UNAVAILABLE
 
 /*!
  @method        contentKeySessionWithKeySystem:
@@ -60,7 +61,7 @@
  @result        A new AVContentKeySession.
  @discussion    This method returns an AVContentKeySession instance that is capable of managing collection of media content keys corresponding to the input keySystem. An NSInvalidArgumentException will be raised if the value of keySystem is unsupported.
  */
-+ (instancetype)contentKeySessionWithKeySystem:(AVContentKeySystem)keySystem API_AVAILABLE(macos(10.13), ios(11.0), tvos(11.0)) API_UNAVAILABLE(watchos);
++ (instancetype)contentKeySessionWithKeySystem:(AVContentKeySystem)keySystem API_AVAILABLE(macos(10.13), ios(11.0), tvos(11.0)) __WATCHOS_PROHIBITED;
 
 /*!
  @method        contentKeySessionWithKeySystem:storageDirectoryAtURL:
@@ -154,7 +155,7 @@
                 Once the secure token is ready, this block will be called with the token or an error describing the failure.
  */
 - (void)makeSecureTokenForExpirationDateOfPersistableContentKey:(NSData *)persistableContentKeyData
-											  completionHandler:(void (^)(NSData * _Nullable secureTokenData, NSError * _Nullable error))handler API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(macosx, tvos, watchos);
+											  completionHandler:(void (^)(NSData * _Nullable secureTokenData, NSError * _Nullable error))handler API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(macos, tvos, watchos);
 
 @end
 
@@ -215,27 +216,27 @@
  @group         AVContentKeyRequestRetryReason string constants
  @brief         Used to specify a reason for asking the client to retry a content key request.
  */
-typedef NSString *AVContentKeyRequestRetryReason NS_STRING_ENUM API_AVAILABLE(macos(10.12.4), ios(10.3), tvos(10.2)) API_UNAVAILABLE(watchos);
+typedef NSString *AVContentKeyRequestRetryReason NS_STRING_ENUM API_AVAILABLE(macos(10.12.4), ios(10.3), tvos(10.2)) __WATCHOS_PROHIBITED;
 
 /*!
  @constant      AVContentKeyRequestRetryReasonTimedOut
  @discussion    Indicates that the content key request should be retried because the key response was not set soon enough either due the initial request/response was taking too long, or a lease was expiring in the meantime.
  */
-AVF_EXPORT AVContentKeyRequestRetryReason const AVContentKeyRequestRetryReasonTimedOut API_AVAILABLE(macos(10.12.4), ios(10.3), tvos(10.2)) API_UNAVAILABLE(watchos);
+AVF_EXPORT AVContentKeyRequestRetryReason const AVContentKeyRequestRetryReasonTimedOut API_AVAILABLE(macos(10.12.4), ios(10.3), tvos(10.2)) __WATCHOS_PROHIBITED;
 
 /*!
  @constant      AVContentKeyRequestRetryReasonReceivedResponseWithExpiredLease
  @discussion    Indicates that the content key request should be retried because a key response with expired lease was set on the previous content key request.
  */
-AVF_EXPORT AVContentKeyRequestRetryReason const AVContentKeyRequestRetryReasonReceivedResponseWithExpiredLease API_AVAILABLE(macos(10.12.4), ios(10.3), tvos(10.2)) API_UNAVAILABLE(watchos);
+AVF_EXPORT AVContentKeyRequestRetryReason const AVContentKeyRequestRetryReasonReceivedResponseWithExpiredLease API_AVAILABLE(macos(10.12.4), ios(10.3), tvos(10.2)) __WATCHOS_PROHIBITED;
 
 /*!
  @constant      AVContentKeyRequestRetryReasonReceivedObsoleteContentKey
  @discussion    Indicates that the content key request should be retried because an obsolete key response was set on the previous content key request.
  */
-AVF_EXPORT AVContentKeyRequestRetryReason const AVContentKeyRequestRetryReasonReceivedObsoleteContentKey API_AVAILABLE(macos(10.12.4), ios(10.3), tvos(10.2)) API_UNAVAILABLE(watchos);
+AVF_EXPORT AVContentKeyRequestRetryReason const AVContentKeyRequestRetryReasonReceivedObsoleteContentKey API_AVAILABLE(macos(10.12.4), ios(10.3), tvos(10.2)) __WATCHOS_PROHIBITED;
 
-API_AVAILABLE(macos(10.12.4), ios(10.3), tvos(10.2)) API_UNAVAILABLE(watchos)
+API_AVAILABLE(macos(10.12.4), ios(10.3), tvos(10.2)) __WATCHOS_PROHIBITED
 @protocol AVContentKeySessionDelegate <NSObject>
 
 /*!
@@ -317,12 +318,34 @@
 - (BOOL)contentKeySession:(AVContentKeySession *)session shouldRetryContentKeyRequest:(AVContentKeyRequest *)keyRequest reason:(AVContentKeyRequestRetryReason)retryReason;
 
 /*!
+ @method        contentKeySession:contentKeyRequestDidSucceed:
+ @abstract      Informs the receiver that the response to content key request was successfully processed.
+ @param         session
+                The instance of AVContentKeySession that initiated the content key request.
+ @param         keyRequest
+                The instance of AVContentKeyRequest whose response was successfully processed.
+ @discussion    Will be invoked by an AVContentKeySession when it is certain that the response client provided via -[AVContentKeyRequest processContentKeyResponse:] was successfully processed by the system.
+ */
+@optional
+- (void)contentKeySession:(AVContentKeySession *)session contentKeyRequestDidSucceed:(AVContentKeyRequest *)keyRequest API_AVAILABLE(macos(10.14), ios(12.0), tvos(12.0)) __WATCHOS_PROHIBITED;
+
+/*!
  @method        contentKeySessionContentProtectionSessionIdentifierDidChange:
  @abstract      Informs the receiver that the value of -[AVContentKeySession contentProtectionSessionIdentifier] has changed.
 */
 @optional
 - (void)contentKeySessionContentProtectionSessionIdentifierDidChange:(AVContentKeySession *)session;
 
+
+/*!
+ @method        contentKeySessionDidGenerateExpiredSessionReport:
+ @abstract      Notifies the sender that a expired session report has been generated
+ @param         session
+                An instance of AVContentKeySession that recorded the generation of an expired session report.
+ @discussion    Will be invoked by an AVContentKeySession when an expired session report is added to the storageURL
+*/
+@optional
+- (void)contentKeySessionDidGenerateExpiredSessionReport:(AVContentKeySession *)session API_AVAILABLE(macos(10.14), ios(12.0), tvos(12.0)) __WATCHOS_PROHIBITED;
 @end
 
 
@@ -347,11 +370,11 @@
 	AVContentKeyRequestStatusRetried,
     AVContentKeyRequestStatusCancelled,
     AVContentKeyRequestStatusFailed
-} API_AVAILABLE(macos(10.12.4), ios(10.3), tvos(10.2)) API_UNAVAILABLE(watchos);
+} API_AVAILABLE(macos(10.12.4), ios(10.3), tvos(10.2)) __WATCHOS_PROHIBITED;
 
 @class AVContentKeyRequestInternal;
 
-API_AVAILABLE(macos(10.12.4), ios(10.3), tvos(10.2)) API_UNAVAILABLE(watchos)
+API_AVAILABLE(macos(10.12.4), ios(10.3), tvos(10.2)) __WATCHOS_PROHIBITED
 @interface AVContentKeyRequest : NSObject
 {
 @private
@@ -397,7 +420,7 @@
  @param         appIdentifier
                 An opaque identifier for the application. The value of this identifier depends on the particular system used to provide the content key.
  @param         contentIdentifier
-                An opaque identifier for the content. The value of this identifier depends on the particular system used to provide the content key.
+                An optional opaque identifier for the content. The value of this identifier depends on the particular system used to provide the content key.
  @param         options
                 Additional information necessary to obtain the key, or nil if none. See AVContentKeyRequest*Key below.
  @param         handler
@@ -405,7 +428,7 @@
  @discussion    If option AVContentKeyRequestProtocolVersionsKey is not specified the default protocol version of 1 is assumed.
 */
 - (void)makeStreamingContentKeyRequestDataForApp:(NSData *)appIdentifier
-                               contentIdentifier:(NSData *)contentIdentifier
+                               contentIdentifier:(nullable NSData *)contentIdentifier
                                          options:(nullable NSDictionary<NSString *, id> *)options
                                completionHandler:(void (^)(NSData * _Nullable contentKeyRequestData, NSError * _Nullable error))handler;
 
@@ -444,7 +467,7 @@
 
 @end
 
-API_AVAILABLE(ios(10.3)) API_UNAVAILABLE(macos, tvos, watchos)
+API_AVAILABLE(ios(10.3), tvos(10.3)) __WATCHOS_PROHIBITED
 @interface AVPersistableContentKeyRequest : AVContentKeyRequest
 
 /*!
@@ -481,7 +504,7 @@
  @class         AVContentKeyResponse
  @abstract      AVContentKeyResponse is used to represent the data returned from the key server when requesting a key for decrypting content.
 */
-API_AVAILABLE(macos(10.12.4), ios(10.3), tvos(10.2)) API_UNAVAILABLE(watchos)
+API_AVAILABLE(macos(10.12.4), ios(10.3), tvos(10.2)) __WATCHOS_PROHIBITED
 @interface AVContentKeyResponse : NSObject
 {
 @private
@@ -509,7 +532,7 @@
  @result		A new AVContentKeyResponse holding Clear Key data.
  @discussion	The object created by this method is typically used with an AVContentKeyRequest created by an AVContentKeySession using keySystem AVContentKeySystemClearKey. It is passed to AVContentKeyRequest -processContentKeyResponse: in order to supply the decryptor with key data.
 */
-+ (instancetype)contentKeyResponseWithClearKeyData:(NSData *)keyData initializationVector:(nullable NSData *)initializationVector API_AVAILABLE(macos(10.13), ios(11.0), tvos(11.0)) API_UNAVAILABLE(watchos);
++ (instancetype)contentKeyResponseWithClearKeyData:(NSData *)keyData initializationVector:(nullable NSData *)initializationVector API_AVAILABLE(macos(10.13), ios(11.0), tvos(11.0)) __WATCHOS_PROHIBITED;
 
 @end
 
@@ -518,7 +541,7 @@
  @constant      AVContentKeyRequestProtocolVersionsKey
  @abstract      Specifies the versions of the content protection protocol supported by the application as an NSArray of one or more NSNumber objects.
  */
-AVF_EXPORT NSString *const AVContentKeyRequestProtocolVersionsKey API_AVAILABLE(macos(10.12.4), ios(10.3), tvos(10.2)) API_UNAVAILABLE(watchos);
+AVF_EXPORT NSString *const AVContentKeyRequestProtocolVersionsKey API_AVAILABLE(macos(10.12.4), ios(10.3), tvos(10.2)) __WATCHOS_PROHIBITED;
 
 /*!
   @protocol      AVContentKeyRecipient
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVDepthData.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVDepthData.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVDepthData.h	2018-03-14 01:06:13.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVDepthData.h	2018-05-31 01:40:19.000000000 -0700
@@ -30,7 +30,7 @@
 typedef NS_ENUM(NSInteger, AVDepthDataQuality) {
     AVDepthDataQualityLow    = 0,
     AVDepthDataQualityHigh   = 1,
-} NS_AVAILABLE(10_13, 11_0) __TVOS_AVAILABLE(11_0) __WATCHOS_PROHIBITED;
+} API_AVAILABLE(macos(10.13), ios(11.0), tvos(11.0)) __WATCHOS_PROHIBITED;
 
 /*
  @enum AVDepthDataAccuracy
@@ -48,7 +48,7 @@
 typedef NS_ENUM(NSInteger, AVDepthDataAccuracy) {
     AVDepthDataAccuracyRelative    = 0,
     AVDepthDataAccuracyAbsolute    = 1,
-} NS_AVAILABLE(10_13, 11_0) __TVOS_AVAILABLE(11_0) __WATCHOS_PROHIBITED;
+} API_AVAILABLE(macos(10.13), ios(11.0), tvos(11.0)) __WATCHOS_PROHIBITED;
 
 @class AVDepthDataInternal;
 
@@ -71,7 +71,7 @@
  
     When capturing depth data from a camera using AVCaptureDepthDataOutput, AVDepthData objects are delivered to your AVCaptureDepthDataOutputDelegate in a streaming fashion. When capturing depth data along with photos using AVCapturePhotoOutput, depth data is delivered to your AVCapturePhotoCaptureDelegate as a property of an AVCapturePhoto (see -[AVCapturePhotoCaptureDelegate captureOutput:didFinishProcessingPhoto:error:]). When working with image files containing depth information, AVDepthData may be instantiated using information obtained from ImageIO. When editing images containing depth information, derivative AVDepthData objects may be instantiated reflecting the edits that have been performed.
  */
-NS_CLASS_AVAILABLE(10_13, 11_0) __TVOS_AVAILABLE(11_0) __WATCHOS_PROHIBITED
+API_AVAILABLE(macos(10.13), ios(11.0), tvos(11.0)) __WATCHOS_PROHIBITED
 @interface AVDepthData : NSObject
 {
 @private
@@ -93,7 +93,7 @@
     An AVDepthData instance, or nil if the auxiliary data info dictionary was malformed.
  
  @discussion
-    When using ImageIO framework's CGImageSource API to read from a HEIF, JPEG, or DNG file containing depth data, AVDepthData can be instantiated using the result of CGImageSourceCopyAuxiliaryDataInfoAtIndex, which returns a CFDictionary of primitive map information.
+    When using ImageIO framework's CGImageSource API to read from a HEIF or JPEG file containing depth data, AVDepthData can be instantiated using the result of CGImageSourceCopyAuxiliaryDataInfoAtIndex, which returns a CFDictionary of primitive map information.
  */
 + (nullable instancetype)depthDataFromDictionaryRepresentation:(NSDictionary *)imageSourceAuxDataInfoDictionary error:(NSError * _Nullable * _Nullable)outError;
 
@@ -165,7 +165,7 @@
     A dictionary of CGImageDestination compatible depth information, or nil if the auxDataType is unsupported.
  
  @discussion
-    When using ImageIO framework's CGImageDestination API to write depth data to a HEIF, JPEG, or DNG file, you may use this method to generate a dictionary of primitive map information consumed by CGImageDestinationAddAuxiliaryDataInfo.
+    When using ImageIO framework's CGImageDestination API to write depth data to a HEIF or JPEG file, you may use this method to generate a dictionary of primitive map information consumed by CGImageDestinationAddAuxiliaryDataInfo.
  */
 - (nullable NSDictionary *)dictionaryRepresentationForAuxiliaryDataType:(NSString * _Nullable * _Nullable)outAuxDataType;
 
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVFoundation.apinotes /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVFoundation.apinotes
--- /Applications/Xcode94.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVFoundation.apinotes	2018-03-14 00:32:55.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVFoundation.apinotes	2018-05-22 23:34:14.000000000 -0700
@@ -24,6 +24,28 @@
   - Selector: 'appendTimedMetadataGroup:'
     SwiftName: append(_:)
     MethodKind: Instance
+- Name: AVAudioSession
+  Methods:
+  # AVAudioSession setActive
+  - Selector: 'setActive:error:'
+    MethodKind: Instance
+    Availability: nonswift
+  - Selector: 'setActive:withOptions:error:'
+    SwiftName: setActive(_:options:)
+    MethodKind: Instance
+  # AVAudioSession setCategory
+  - Selector: 'setCategory:error:'
+    MethodKind: Instance
+    Availability: nonswift
+  - Selector: 'setCategory:withOptions:error:'
+    MethodKind: Instance
+    Availability: nonswift
+  - Selector: 'setCategory:mode:options:error:'
+    SwiftName: setCategory(_:mode:options:)
+    MethodKind: Instance
+  - Selector: 'setCategory:mode:routeSharingPolicy:options:error:'
+    SwiftName: setCategory(_:mode:policy:options:)
+    MethodKind: Instance
 - Name: AVCaptureAudioDataOutput
   Methods:
   - Selector: 'new'
@@ -175,6 +197,12 @@
   - Name: availablePreviewPhotoPixelFormatTypes
     PropertyKind: Instance
     SwiftPrivate: true
+- Name: AVCaptureScreenInput
+  Methods:
+    - Selector: 'new'
+      MethodKind: Class
+      Availability: nonswift
+      AvailabilityMsg: 'use object initializers instead'
 - Name: AVCaptureStillImageOutput
   Methods:
   - Selector: 'new'
@@ -535,6 +563,36 @@
 - Name: AVPlayerHDRModeHLG
   SwiftName: hlg
 Tags:
+- Name: AVAssetExportSessionStatus
+  SwiftName: AVAssetExportSession.Status
+- Name: AVAssetImageGeneratorResult
+  SwiftName: AVAssetImageGenerator.Result
+- Name: AVAssetReaderStatus
+  SwiftName: AVAssetReader.Status
+- Name: AVAssetWriterStatus
+  SwiftName: AVAssetWriter.Status
+- Name: AVAudioSessionCategoryOptions
+  SwiftName: AVAudioSession.CategoryOptions
+- Name: AVAudioSessionErrorCode
+  SwiftName: AVAudioSession.ErrorCode
+- Name: AVAudioSessionInterruptionOptions
+  SwiftName: AVAudioSession.InterruptionOptions
+- Name: AVAudioSessionInterruptionType
+  SwiftName: AVAudioSession.InterruptionType
+- Name: AVAudioSessionIOType
+  SwiftName: AVAudioSession.IOType
+- Name: AVAudioSessionPortOverride
+  SwiftName: AVAudioSession.PortOverride
+- Name: AVAudioSessionRecordPermission
+  SwiftName: AVAudioSession.RecordPermission
+- Name: AVAudioSessionRouteChangeReason
+  SwiftName: AVAudioSession.RouteChangeReason
+- Name: AVAudioSessionRouteSharingPolicy
+  SwiftName: AVAudioSession.RouteSharingPolicy
+- Name: AVAudioSessionSetActiveOptions
+  SwiftName: AVAudioSession.SetActiveOptions
+- Name: AVAudioSessionSilenceSecondaryAudioHintType
+  SwiftName: AVAudioSession.SilenceSecondaryAudioHintType
 - Name: AVCaptureAutoFocusRangeRestriction
   SwiftName: AVCaptureDevice.AutoFocusRangeRestriction
 - Name: AVCaptureAutoFocusSystem
@@ -561,15 +619,47 @@
   SwiftName: AVCaptureDevice.TorchMode
 - Name: AVCaptureWhiteBalanceMode
   SwiftName: AVCaptureDevice.WhiteBalanceMode
+- Name: AVContentKeyRequestStatus
+  SwiftName: AVContentKeyRequest.Status
 - Name: AVDepthDataAccuracy
   SwiftName: AVDepthData.Accuracy
 - Name: AVDepthDataQuality
   SwiftName: AVDepthData.Quality
 - Name: AVError
   NSErrorDomain: AVFoundationErrorDomain
+- Name: AVPlayerActionAtItemEnd
+  SwiftName: AVPlayer.ActionAtItemEnd
 - Name: AVPlayerHDRMode
   SwiftName: AVPlayer.HDRMode
+- Name: AVPlayerItemStatus
+  SwiftName: AVPlayerItem.Status
+- Name: AVPlayerLooperStatus
+  SwiftName: AVPlayerLooper.Status
+- Name: AVPlayerStatus
+  SwiftName: AVPlayer.Status
+- Name: AVPlayerTimeControlStatus
+  SwiftName: AVPlayer.TimeControlStatus
+- Name: AVSampleBufferRequestDirection
+  SwiftName: AVSampleBufferRequest.Direction
+- Name: AVSampleBufferRequestMode
+  SwiftName: AVSampleBufferRequest.Mode
 Typedefs:
+- Name: AVAssetImageGeneratorApertureMode
+  SwiftName: AVAssetImageGenerator.ApertureMode
+- Name: AVAssetWriterInputMediaDataLocation
+  SwiftName: AVAssetWriterInput.MediaDataLocation
+- Name: AVAudioSessionCategory
+  SwiftName: AVAudioSession.Category
+- Name: AVAudioSessionLocation
+  SwiftName: AVAudioSession.Location
+- Name: AVAudioSessionMode
+  SwiftName: AVAudioSession.Mode
+- Name: AVAudioSessionOrientation
+  SwiftName: AVAudioSession.Orientation
+- Name: AVAudioSessionPolarPattern
+  SwiftName: AVAudioSession.PolarPattern
+- Name: AVAudioSessionPort
+  SwiftName: AVAudioSession.Port
 - Name: AVCaptureDeviceTransportControlsSpeed
   SwiftName: AVCaptureDevice.TransportControlsSpeed
 - Name: AVCaptureDeviceType
@@ -584,13 +674,29 @@
   SwiftName: AVCaptureDevice.WhiteBalanceGains
 - Name: AVCaptureWhiteBalanceTemperatureAndTintValues
   SwiftName: AVCaptureDevice.WhiteBalanceTemperatureAndTintValues
+- Name: AVContentKeyRequestRetryReason
+  SwiftName: AVContentKeyRequest.RetryReason
 - Name: AVMetadataObjectType
   SwiftName: AVMetadataObject.ObjectType
+- Name: AVPlayerItemLegibleOutputTextStylingResolution
+  SwiftName: AVPlayerItemLegibleOutput.TextStylingResolution
 - Name: AVPlayerWaitingReason
   SwiftName: AVPlayer.WaitingReason
 - Name: AVTrackAssociationType
   SwiftName: AVAssetTrack.AssociationType
 Globals:
+# AVAudioSession
+- Name: AVAudioSessionInterruptionNotification
+  SwiftName: AVAudioSession.interruptionNotification
+- Name: AVAudioSessionMediaServicesWereLostNotification
+  SwiftName: AVAudioSession.mediaServicesWereLostNotification
+- Name: AVAudioSessionRouteChangeNotification
+  SwiftName: AVAudioSession.routeChangeNotification
+- Name: AVAudioSessionSilenceSecondaryAudioHintNotification
+  SwiftName: AVAudioSession.silenceSecondaryAudioHintNotification
+- Name: AVAudioSessionMediaServicesWereResetNotification
+  SwiftName: AVAudioSession.mediaServicesWereResetNotification
+
 # AVCaptureDevice constants
 - Name: AVCaptureExposureDurationCurrent
   SwiftName: AVCaptureDevice.currentExposureDuration
@@ -2185,3 +2291,198 @@
     SwiftName: AVPlayerWaitingWhileEvaluatingBufferingRateReason
   - Name: AVPlayerWaitingWithNoItemToPlayReason
     SwiftName: AVPlayerWaitingWithNoItemToPlayReason
+
+- Version: 4
+  Classes:
+  - Name: AVAssetReaderOutput
+    Properties:
+    - Name: mediaType
+      PropertyKind: Instance
+      Type: 'NSString *'
+      Nullability: N
+  - Name: AVAudioSession
+    Methods:
+    # AVAudioSession setActive
+    - Selector: 'setActive:error:'
+      SwiftName: setActive(_:)
+      MethodKind: Instance
+    - Selector: 'setActive:withOptions:error:'
+      SwiftName: setActive(_:with options:)
+      MethodKind: Instance
+    # AVAudioSession setCategory
+    - Selector: 'setCategory:error:'
+      SwiftName: setCategory(_:)
+      MethodKind: Instance
+    - Selector: 'setCategory:withOptions:error:'
+      SwiftName: setCategory(_:with options:)
+      MethodKind: Instance
+    - Selector: 'setCategory:mode:options:error:'
+      SwiftName: setCategory(_:mode:options:)
+      MethodKind: Instance
+    - Selector: 'setCategory:mode:routeSharingPolicy:options:error:'
+      SwiftName: setCategory(_:mode:routeSharingPolicy:options:)
+      MethodKind: Instance
+    Properties:
+    - Name: recordPermission
+      PropertyKind: Instance
+      SwiftImportAsAccessors: true
+  - Name: AVCaptureDepthDataOutput
+    Methods:
+    - Selector: 'setDelegate:callbackQueue:'
+      MethodKind: Instance
+      Parameters:
+      - Position: 0
+        Nullability: N
+      - Position: 1
+        Nullability: N
+    Properties:
+    - Name: delegate
+      PropertyKind: Instance
+      Nullability: N
+    - Name: delegateCallbackQueue
+      PropertyKind: Instance
+      Nullability: N
+  - Name: AVCaptureScreenInput
+    Methods:
+    - Selector: 'initWithDisplayID:'
+      MethodKind: Instance
+      NullabilityOfRet: N
+    - Selector: 'new'
+      MethodKind: Class
+      Availability: available
+      NullabilityOfRet: N
+  - Name: AVContentKeyRequest
+    Methods:
+    - Selector: 'makeStreamingContentKeyRequestDataForApp:contentIdentifier:options:completionHandler:'
+      MethodKind: Instance
+      Parameters:
+      - Position: 1
+        Nullability: N
+  - Name: AVMediaSelectionOption
+    Properties:
+    - Name: mediaType
+      PropertyKind: Instance
+      Type: 'NSString *'
+      Nullability: N
+  - Name: AVPlayerMediaSelectionCriteria
+    Properties:
+    - Name: preferredMediaCharacteristics
+      PropertyKind: Instance
+      Type: 'NSArray<NSString *> *'
+      Nullability: O
+  Enumerators:
+  # AVAudioSession Error Codes
+  - Name: AVAudioSessionErrorCodeNone
+    SwiftName: codeNone
+  - Name: AVAudioSessionErrorCodeMediaServicesFailed
+    SwiftName: codeMediaServicesFailed
+  - Name: AVAudioSessionErrorCodeIsBusy
+    SwiftName: codeIsBusy
+  - Name: AVAudioSessionErrorCodeIncompatibleCategory
+    SwiftName: codeIncompatibleCategory
+  - Name: AVAudioSessionErrorCodeCannotInterruptOthers
+    SwiftName: codeCannotInterruptOthers
+  - Name: AVAudioSessionErrorCodeMissingEntitlement
+    SwiftName: codeMissingEntitlement
+  - Name: AVAudioSessionErrorCodeSiriIsRecording
+    SwiftName: codeSiriIsRecording
+  - Name: AVAudioSessionErrorCodeCannotStartPlaying
+    SwiftName: codeCannotStartPlaying
+  - Name: AVAudioSessionErrorCodeCannotStartRecording
+    SwiftName: codeCannotStartRecording
+  - Name: AVAudioSessionErrorCodeBadParam
+    SwiftName: codeBadParam
+  - Name: AVAudioSessionErrorCodeInsufficientPriority
+    SwiftName: insufficientPriority
+  - Name: AVAudioSessionErrorCodeResourceNotAvailable
+    SwiftName: codeResourceNotAvailable
+  - Name: AVAudioSessionErrorCodeUnspecified
+    SwiftName: codeUnspecified
+  Tags:
+  - Name: AVAssetExportSessionStatus
+    SwiftName: AVAssetExportSessionStatus
+  - Name: AVAssetImageGeneratorResult
+    SwiftName: AVAssetImageGeneratorResult
+  - Name: AVAssetReaderStatus
+    SwiftName: AVAssetReaderStatus
+  - Name: AVAssetWriterStatus
+    SwiftName: AVAssetWriterStatus
+# AVAudioSession Options and Enums
+  - Name: AVAudioSessionCategoryOptions
+    SwiftName: AVAudioSessionCategoryOptions
+  - Name: AVAudioSessionErrorCode
+    SwiftName: AVAudioSessionErrorCode
+  - Name: AVAudioSessionInterruptionOptions
+    SwiftName: AVAudioSessionInterruptionOptions
+  - Name: AVAudioSessionInterruptionType
+    SwiftName: AVAudioSessionInterruptionType
+  - Name: AVAudioSessionIOType
+    SwiftName: AVAudioSessionIOType
+  - Name: AVAudioSessionPortOverride
+    SwiftName: AVAudioSessionPortOverride
+  - Name: AVAudioSessionRecordPermission
+    SwiftName: AVAudioSessionRecordPermission
+  - Name: AVAudioSessionRouteChangeReason
+    SwiftName: AVAudioSessionRouteChangeReason
+  - Name: AVAudioSessionRouteSharingPolicy
+    SwiftName: AVAudioSessionRouteSharingPolicy
+  - Name: AVAudioSessionSetActiveOptions
+    SwiftName: AVAudioSessionSetActiveOptions
+  - Name: AVAudioSessionSilenceSecondaryAudioHintType
+    SwiftName: AVAudioSessionSilenceSecondaryAudioHintType
+  - Name: AVContentKeyRequestStatus
+    SwiftName: AVContentKeyRequestStatus
+  - Name: AVPlayerStatus
+    SwiftName: AVPlayerStatus
+  - Name: AVPlayerTimeControlStatus
+    SwiftName: AVPlayerTimeControlStatus
+  - Name: AVPlayerActionAtItemEnd
+    SwiftName: AVPlayerActionAtItemEnd
+  - Name: AVPlayerItemStatus
+    SwiftName: AVPlayerItemStatus
+  - Name: AVPlayerLooperStatus
+    SwiftName: AVPlayerLooperStatus
+  - Name: AVSampleBufferRequestDirection
+    SwiftName: AVSampleBufferRequestDirection
+  - Name: AVSampleBufferRequestMode
+    SwiftName: AVSampleBufferRequestMode
+  Typedefs:
+  # AVAudioSession String Enums
+  - Name: AVAssetWriterInputMediaDataLocation
+    SwiftName: AVAssetWriterInputMediaDataLocation
+  - Name: AVAudioSessionCategory
+    SwiftName: AVAudioSessionCategory
+    SwiftWrapper: none
+  - Name: AVAudioSessionLocation
+    SwiftName: AVAudioSessionLocation
+    SwiftWrapper: none
+  - Name: AVAudioSessionMode
+    SwiftName: AVAudioSessionMode
+    SwiftWrapper: none
+  - Name: AVAudioSessionOrientation
+    SwiftName: AVAudioSessionOrientation
+    SwiftWrapper: none
+  - Name: AVAudioSessionPolarPattern
+    SwiftName: AVAudioSessionPolarPattern
+    SwiftWrapper: none
+  - Name: AVAudioSessionPort
+    SwiftName: AVAudioSessionPort
+    SwiftWrapper: none
+  - Name: AVAssetImageGeneratorApertureMode
+    SwiftName: AVAssetImageGeneratorApertureMode
+  - Name: AVContentKeyRequestRetryReason
+    SwiftName: AVContentKeyRequestRetryReason
+  - Name: AVPlayerItemLegibleOutputTextStylingResolution
+    SwiftName: AVPlayerItemLegibleOutputTextStylingResolution
+  Globals:
+  # AVAudioSession
+  - Name: AVAudioSessionInterruptionNotification
+    SwiftName: AVAudioSessionInterruption
+  - Name: AVAudioSessionMediaServicesWereLostNotification
+    SwiftName: AVAudioSessionMediaServicesWereLost
+  - Name: AVAudioSessionMediaServicesWereResetNotification
+    SwiftName: AVAudioSessionMediaServicesWereReset
+  - Name: AVAudioSessionRouteChangeNotification
+    SwiftName: AVAudioSessionRouteChange
+  - Name: AVAudioSessionSilenceSecondaryAudioHintNotification
+    SwiftName: AVAudioSessionSilenceSecondaryAudioHint
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVFoundation.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVFoundation.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVFoundation.h	2018-03-14 01:06:11.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVFoundation.h	2018-05-31 01:39:33.000000000 -0700
@@ -3,7 +3,7 @@
 
 	Framework:  AVFoundation
  
-	Copyright 2010-2015 Apple Inc. All rights reserved.
+	Copyright 2010-2018 Apple Inc. All rights reserved.
 
 	To report bugs, go to:  http://developer.apple.com/bugreporter/
 
@@ -38,9 +38,13 @@
 #import <AVFoundation/AVAudioProcessingSettings.h>
 
 #if TARGET_OS_IPHONE
+#if __has_include(<AVFoundation/AVAssetDownloadTask.h>)
 #import <AVFoundation/AVAssetDownloadTask.h>
+#endif
+#if __has_include(<AVFoundation/AVAssetDownloadStorageManager.h>)
 #import <AVFoundation/AVAssetDownloadStorageManager.h>
 #endif
+#endif
 
 #if (TARGET_OS_IPHONE || defined(__MAC_10_7))
 #import <AVFoundation/AVCaptureDataOutputSynchronizer.h>
@@ -56,6 +60,7 @@
 #import <AVFoundation/AVCompositionTrack.h>
 #import <AVFoundation/AVCompositionTrackSegment.h>
 #import <AVFoundation/AVDepthData.h>
+#import <AVFoundation/AVPortraitEffectsMatte.h>
 #import <AVFoundation/AVError.h>
 #endif
 
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVPortraitEffectsMatte.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVPortraitEffectsMatte.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVPortraitEffectsMatte.h	1969-12-31 16:00:00.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVPortraitEffectsMatte.h	2018-05-31 01:40:02.000000000 -0700
@@ -0,0 +1,121 @@
+/*
+    File:  AVPortraitMatte.h
+ 
+    Framework:  AVFoundation
+ 
+    Copyright 2018 Apple Inc. All rights reserved.
+*/
+
+#import <AVFoundation/AVBase.h>
+#import <Foundation/Foundation.h>
+#import <CoreVideo/CVPixelBufferPool.h>
+#import <ImageIO/CGImageProperties.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+@class AVPortraitEffectsMatteInternal;
+
+/*!
+ @class AVPortraitEffectsMatte
+ @abstract
+    An object wrapping a matting image used for high quality rendering of portrait style effects onto an image (i.e. shallow depth of field, stage lighting, etc).
+ 
+ @discussion
+    The pixel data in the matting image is represented in CVPixelBuffers as kCVPixelFormatType_OneComponent8 ('L008'). It's stored in image files as an auxiliary image, accessible using CGImageSourceCopyAuxiliaryDataInfoAtIndex with the data type kCGImageAuxiliaryDataTypePortraitEffectsMatte (see <ImageIO/CGImageProperties.h>).
+ */
+API_AVAILABLE(macos(10.14), ios(12.0), tvos(12.0), watchos(5.0))
+@interface AVPortraitEffectsMatte : NSObject
+{
+@private
+    AVPortraitEffectsMatteInternal *_internal;
+}
+
+AV_INIT_UNAVAILABLE
+
+/*!
+ @method portraitEffectsMatteFromDictionaryRepresentation:error:
+ @abstract
+    Returns an AVPortraitEffectsMatte instance from auxiliary image information in an image file.
+ 
+ @param imageSourceAuxDataInfoDictionary
+    A dictionary of primitive portrait effects matte related information obtained from CGImageSourceCopyAuxiliaryDataInfoAtIndex.
+ @param outError
+    On return, if the portrait effects matte cannot be created, points to an NSError describing the problem.
+ @result
+    An AVPortraitEffectsMatte instance, or nil if the auxiliary data info dictionary was malformed.
+ 
+ @discussion
+    When using ImageIO framework's CGImageSource API to read from a HEIF or JPEG file containing a portrait effects matte, AVPortraitEffectsMatte can be instantiated using the result of CGImageSourceCopyAuxiliaryDataInfoAtIndex, which returns a CFDictionary of primitive map information.
+ */
++ (nullable instancetype)portraitEffectsMatteFromDictionaryRepresentation:(NSDictionary *)imageSourceAuxDataInfoDictionary error:(NSError * _Nullable * _Nullable)outError;
+
+/*!
+ @method portraitEffectsMatteByApplyingExifOrientation:
+ @abstract
+    Returns a derivative AVPortraitEffectsMatte instance in which the specified Exif orientation has been applied.
+ 
+ @param exifOrientation
+    One of the 8 standard Exif orientation tags expressing how the portrait effects matte should be rotated / mirrored.
+ @result
+    An AVPortraitEffectsMatte instance.
+ 
+ @discussion
+    When applying simple 90 degree rotation or mirroring edits to media containing a portrait effects matte, you may use this initializer to create a derivative copy of the portrait effects matte in which the specified orientation is applied. This method throws an NSInvalidArgumentException if you pass an unrecognized exifOrientation.
+ */
+- (instancetype)portraitEffectsMatteByApplyingExifOrientation:(CGImagePropertyOrientation)exifOrientation;
+
+/*!
+ @method portraitEffectsMatteByReplacingPortraitEffectsMatteWithPixelBuffer:error:
+ @abstract
+    Returns an AVPortraitEffectsMatte instance wrapping the replacement pixel buffer.
+ 
+ @param pixelBuffer
+    A pixel buffer containing a portrait effects matting image, represented as kCVPixelFormatType_OneComponent8 with kCVImageBufferColorPrimaries_ITU_R_709_2 color primaries and a kCVImageBufferTransferFunction_Linear transfer function.
+ @param outError
+    On return, if the AVPortraitEffectsMatte cannot be created, points to an NSError describing the problem.
+ @result
+    An AVPortraitEffectsMatte instance, or nil if the pixel buffer is malformed.
+ 
+ @discussion
+    When applying complex edits to media containing a portrait effects matte, you may create a derivative matte with arbitrary transforms applied to it, then use this initializer to create a new AVPortraitEffectsMatte.
+ */
+- (nullable instancetype)portraitEffectsMatteByReplacingPortraitEffectsMatteWithPixelBuffer:(CVPixelBufferRef)pixelBuffer error:(NSError * _Nullable * _Nullable)outError;
+
+/*!
+ @method dictionaryRepresentationForAuxiliaryDataType:
+ @abstract
+    Returns a dictionary of primitive map information to be used when writing an image file with a portrait effects matte.
+ 
+ @param outAuxDataType
+    On output, the auxiliary data type to be used when calling CGImageDestinationAddAuxiliaryDataInfo. Currently the only supported auxiliary data type is kCGImageAuxiliaryDataTypePortraitEffectsMatte.
+ @result
+    A dictionary of CGImageDestination compatible portrait effects matte information, or nil if the auxDataType is unsupported.
+ 
+ @discussion
+    When using ImageIO framework's CGImageDestination API to write portrait effects matte information to a HEIF or JPEG file, you may use this method to generate a dictionary of primitive map information consumed by CGImageDestinationAddAuxiliaryDataInfo.
+ */
+- (nullable NSDictionary *)dictionaryRepresentationForAuxiliaryDataType:(NSString * _Nullable * _Nullable)outAuxDataType;
+
+/*!
+ @property pixelFormatType
+ @abstract
+    Specifies the pixel format type of this object's internal matting image.
+ 
+ @discussion
+    Currently the only supported CV pixel format type for the matting image is kCVPixelFormatType_OneComponent8.
+ */
+@property(readonly) OSType pixelFormatType;
+
+/*!
+ @property mattingImage
+ @abstract
+    Provides access to the portrait effects matte's internal image.
+ 
+ @discussion
+    The pixel format can be queried using the pixelFormatType property.
+ */
+@property(readonly) __attribute__((NSObject)) CVPixelBufferRef mattingImage NS_RETURNS_INNER_POINTER;
+
+@end
+
+NS_ASSUME_NONNULL_END

```