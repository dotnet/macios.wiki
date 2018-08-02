#AVFoundation.framework
https://github.com/xamarin/xamarin-macios/pull/4554

``` diff
diff -ruN /Applications/Xcode10-beta4.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVCameraCalibrationData.h /Applications/Xcode10-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVCameraCalibrationData.h
--- /Applications/Xcode10-beta4.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVCameraCalibrationData.h	2018-07-12 05:48:29.000000000 -0400
+++ /Applications/Xcode10-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVCameraCalibrationData.h	2018-07-27 12:34:46.000000000 -0400
@@ -88,8 +88,10 @@
  
  @discussion
     Images captured by a camera are geometrically warped by radial distortions in the lens. In order to project from the 2D image plane back into the 3D world, the images must be distortion corrected, or made rectilinear. Lens distortion is modeled using a one-dimensional lookup table of 32-bit float values evenly distributed along a radius from the center of the distortion to the farthest corner, with each value representing an elongation or compression of the radius (0.0 for any given point indicates no elongation). This model assumes radially symmetric lens distortion. When dealing with AVDepthData, the disparity / depth map representations are geometrically distorted to align with images produced by the camera. For more information, see the reference implementation below.
+ 
+    If the camera lacks the calibration data needed to accurately characterize lens distortions, this property's value is nil.
  */
-@property(nonatomic, readonly) NSData *lensDistortionLookupTable;
+@property(nullable, nonatomic, readonly) NSData *lensDistortionLookupTable;
 
 /*!
  @property inverseLensDistortionLookupTable
@@ -98,8 +100,10 @@
  
  @discussion
     See lensDistortionLookupTable. If you've rectified an image by removing the distortions characterized by the lensDistortionLookupTable, and now wish to go back to geometrically distorted, you may use the inverseLensDistortionLookupTable. For more information, see the reference implementation below.
+ 
+    If the camera lacks the calibration data needed to accurately characterize lens distortions, this property's value is nil.
  */
-@property(nonatomic, readonly) NSData *inverseLensDistortionLookupTable;
+@property(nullable, nonatomic, readonly) NSData *inverseLensDistortionLookupTable;
 
 /*!
  @property lensDistortionCenter
@@ -108,6 +112,8 @@
  
  @discussion
     Due to geometric distortions in the image, the center of the distortion may not be equal to the optical center (principal point) of the lens. When making an image rectilinear, the distortion center should be used rather than the optical center of the image. For more information, see the reference implementation below.
+ 
+    If the camera lacks the calibration data needed to accurately characterize lens distortions, this property's value is set to CGPointZero and should not be used.
  */
 @property(nonatomic, readonly) CGPoint lensDistortionCenter;
 
diff -ruN /Applications/Xcode10-beta4.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVFoundation.apinotes /Applications/Xcode10-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVFoundation.apinotes
--- /Applications/Xcode10-beta4.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVFoundation.apinotes	2018-07-11 02:45:14.000000000 -0400
+++ /Applications/Xcode10-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVFoundation.apinotes	2018-07-25 02:01:52.000000000 -0400
@@ -1056,6 +1056,10 @@
 - Name: AVVideoCodecTypeAppleProRes422
   SwiftName: proRes422
 
+# AVSampleBufferRenderSynchronizer
+- Name: AVSampleBufferRenderSynchronizerRateDidChangeNotification
+  SwiftName: AVSampleBufferRenderSynchronizer.rateDidChangeNotification
+
 SwiftVersions:
 - Version: 3
   Classes:
@@ -2345,6 +2349,14 @@
     - Name: recordPermission
       PropertyKind: Instance
       SwiftImportAsAccessors: true
+  - Name: AVCameraCalibrationData
+    Properties:
+    - Name: inverseLensDistortionLookupTable
+      PropertyKind: Instance
+      Nullability: N
+    - Name: lensDistortionLookupTable
+      PropertyKind: Instance
+      Nullability: N
   - Name: AVCaptureDepthDataOutput
     Methods:
     - Selector: 'setDelegate:callbackQueue:'
@@ -2388,6 +2400,20 @@
       Parameters:
       - Position: 1
         Nullability: N
+  - Name: AVMediaSelectionGroup
+    Methods:
+    - Selector: 'mediaSelectionOptionsFromArray:withMediaCharacteristics:'
+      MethodKind: Class
+      Parameters:
+      - Position: 1
+        Type: 'NSArray<NSString *> *'
+        Nullability: N
+    - Selector: 'mediaSelectionOptionsFromArray:withoutMediaCharacteristics:'
+      MethodKind: Class
+      Parameters:
+      - Position: 1
+        Type: 'NSArray<NSString *> *'
+        Nullability: N
   - Name: AVMediaSelectionOption
     Properties:
     - Name: mediaType
@@ -2416,6 +2442,12 @@
       - Position: 1
         Type: 'NSString *'
         Nullability: N
+  - Name: AVPlayerItemTrack
+    Properties:
+    - Name: assetTrack
+      PropertyKind: Instance
+      Type: 'AVAssetTrack *'
+      Nullability: N
   - Name: AVPlayerMediaSelectionCriteria
     Properties:
     - Name: preferredMediaCharacteristics
diff -ruN /Applications/Xcode10-beta4.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVMediaSelectionGroup.h /Applications/Xcode10-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVMediaSelectionGroup.h
--- /Applications/Xcode10-beta4.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVMediaSelectionGroup.h	2018-07-12 00:46:36.000000000 -0400
+++ /Applications/Xcode10-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVMediaSelectionGroup.h	2018-07-27 10:06:36.000000000 -0400
@@ -116,7 +116,7 @@
   @result		An instance of NSArray containing the media selection options of the specified NSArray that match the specified
 				media characteristics.
 */
-+ (NSArray<AVMediaSelectionOption *> *)mediaSelectionOptionsFromArray:(NSArray<AVMediaSelectionOption *> *)mediaSelectionOptions withMediaCharacteristics:(NSArray<NSString *> *)mediaCharacteristics;
++ (NSArray<AVMediaSelectionOption *> *)mediaSelectionOptionsFromArray:(NSArray<AVMediaSelectionOption *> *)mediaSelectionOptions withMediaCharacteristics:(NSArray<AVMediaCharacteristic> *)mediaCharacteristics;
 
 /*!
   @method		mediaSelectionOptionsFromArray:withoutMediaCharacteristics:
@@ -128,7 +128,7 @@
   @result		An instance of NSArray containing the media selection options of the specified NSArray that lack the specified
 				media characteristics.
 */
-+ (NSArray<AVMediaSelectionOption *> *)mediaSelectionOptionsFromArray:(NSArray<AVMediaSelectionOption *> *)mediaSelectionOptions withoutMediaCharacteristics:(NSArray<NSString *> *)mediaCharacteristics;
++ (NSArray<AVMediaSelectionOption *> *)mediaSelectionOptionsFromArray:(NSArray<AVMediaSelectionOption *> *)mediaSelectionOptions withoutMediaCharacteristics:(NSArray<AVMediaCharacteristic> *)mediaCharacteristics;
 
 @end
 
diff -ruN /Applications/Xcode10-beta4.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVPlayerItem.h /Applications/Xcode10-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVPlayerItem.h
--- /Applications/Xcode10-beta4.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVPlayerItem.h	2018-07-11 22:06:51.000000000 -0400
+++ /Applications/Xcode10-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVPlayerItem.h	2018-07-28 01:16:09.000000000 -0400
@@ -3,7 +3,7 @@
 
 	Framework:  AVFoundation
  
-	Copyright 2010-2017 Apple Inc. All rights reserved.
+	Copyright 2010-2018 Apple Inc. All rights reserved.
 
 */
 
@@ -283,7 +283,7 @@
  @method			currentTime
  @abstract			Returns the current time of the item.
  @result			A CMTime
- @discussion		Returns the current time of the item.
+ @discussion		Returns the current time of the item. Not key-value observable; use -[AVPlayer addPeriodicTimeObserverForInterval:queue:usingBlock:] instead.
  */
 - (CMTime)currentTime;
 
diff -ruN /Applications/Xcode10-beta4.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVPlayerItemTrack.h /Applications/Xcode10-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVPlayerItemTrack.h
--- /Applications/Xcode10-beta4.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVPlayerItemTrack.h	2018-07-12 00:46:36.000000000 -0400
+++ /Applications/Xcode10-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVPlayerItemTrack.h	2018-07-27 10:06:36.000000000 -0400
@@ -3,7 +3,7 @@
 
 	Framework:  AVFoundation
  
-	Copyright 2010-2013 Apple Inc. All rights reserved.
+	Copyright 2010-2018 Apple Inc. All rights reserved.
 
 */
 
@@ -44,7 +44,7 @@
 	Clients must serialize their access to the resulting AVAssetTrack and related objects on the associated AVPlayer's
 	notification queue.  By default, this queue is the main queue.
 */
-@property (nonatomic, readonly) AVAssetTrack *assetTrack;
+@property (nonatomic, readonly, nullable) AVAssetTrack *assetTrack;
 
 /*!
  @property		enabled
diff -ruN /Applications/Xcode10-beta4.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVSampleBufferRenderSynchronizer.h /Applications/Xcode10-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVSampleBufferRenderSynchronizer.h
--- /Applications/Xcode10-beta4.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVSampleBufferRenderSynchronizer.h	2018-07-12 00:47:03.000000000 -0400
+++ /Applications/Xcode10-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVSampleBufferRenderSynchronizer.h	2018-07-23 00:58:23.000000000 -0400
@@ -3,7 +3,7 @@
 
 	Framework:  AVFoundation
  
-	Copyright 2013-2017 Apple Inc. All rights reserved.
+	Copyright 2013-2018 Apple Inc. All rights reserved.
 
 */
 
@@ -48,6 +48,22 @@
 @property (nonatomic, readwrite) float rate;
 
 /*!
+	@constant		AVSampleBufferRenderSynchronizerRateDidChangeNotification
+	@abstract		A notification that fires whenever the value of the "rate" property changes.
+	@discussion
+		The rate can change as a result of setting the rate property, either by directly setting the property or calling -setRate:time:.  The rate can also change at any time, without any action by the client of the render synchronizer.  For example, on iOS if the app's playback is interrupted (e.g. by a phone call or another non-mixable app starting playback), the rate will automatically be set to zero.  This notification will be sent in all of those cases.
+ */
+AVF_EXPORT NSNotificationName const AVSampleBufferRenderSynchronizerRateDidChangeNotification API_AVAILABLE(macos(10.14), ios(12.0), tvos(12.0)) __WATCHOS_PROHIBITED;
+
+/*!
+	@method			currentTime
+	@abstract		Returns the current time of the synchronizer.
+	@result			A CMTime
+	@discussion		Returns the current time of the synchronizer. Not key-value observable; use -addPeriodicTimeObserverForInterval:queue:usingBlock: instead.
+*/
+- (CMTime)currentTime API_AVAILABLE(macos(10.14), ios(12.0), tvos(12.0)) __WATCHOS_PROHIBITED;
+
+/*!
 	@method			setRate:time:
 	@abstract		Sets the timebase's time and rate.
 	@param			rate

```