#AVFoundation.framework
https://github.com/xamarin/xamarin-macios/pull/6852

``` diff
diff -ruN /tmp/20144-16294/AVFoundation.framework/Headers/AVCaptureSession.h /Applications/Xcode11-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVCaptureSession.h
--- /tmp/20144-16294/AVFoundation.framework/Headers/AVCaptureSession.h	2019-07-17 15:21:29.000000000 -0400
+++ /Applications/Xcode11-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVCaptureSession.h	2019-07-11 18:42:18.000000000 -0400
@@ -514,6 +514,13 @@
  
  @discussion
     The value of this property is a float from 0.0 => 1.0 indicating how much of the session's available hardware is in use as a percentage, given the currently connected inputs and outputs and the features for which you've opted in. When your hardwareCost is greater than 1.0, the capture session cannot run your desired configuration due to hardware constraints, so you receive an AVCaptureSessionRuntimeErrorNotification when attempting to start it running. Default value is 0.
+ 
+    Contributors to hardwareCost include:
+        - Whether the source devices' active formats use the full sensor (4:3) or a crop (16:9). Cropped formats require lower hardware bandwidth, and therefore lower the cost.
+        - The max frame rate supported by the source devices' active formats. The higher the max frame rate, the higher the cost.
+        - Whether the source devices' active formats are binned or not. Binned formats require substantially less hardware bandwidth, and therefore result in a lower cost.
+        - The number of sources configured to deliver streaming disparity / depth via AVCaptureDepthDataOutput. The higher the number of cameras configured to produce depth, the higher the cost.
+    In order to reduce hardwareCost, consider picking an activeFormat with a reduced field of view, or a binned format. You may also use AVCaptureDeviceInput's videoMinFrameDurationOverride property to artificially limit the max frame rate (which is the reciprocal of the min frame duration) of a source device to a lower value. By doing so, you only pay the hardware cost for the max frame rate you intend to use.
  */
 @property(nonatomic, readonly) float hardwareCost;
 
diff -ruN /tmp/20144-16294/AVFoundation.framework/Headers/AVCompositionTrack.h /Applications/Xcode11-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVCompositionTrack.h
--- /tmp/20144-16294/AVFoundation.framework/Headers/AVCompositionTrack.h	2019-07-17 15:21:30.000000000 -0400
+++ /Applications/Xcode11-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVCompositionTrack.h	2019-07-11 10:32:40.000000000 -0400
@@ -265,7 +265,7 @@
 					A CMFormatDescription occurring in the underlying asset track.
 	@param			replacementFormatDescription
 					A CMFormatDescription to replace the specified format description or NULL to indicate that a previous replacement of originalFormatDescription should be cancelled.
-	@discussion     You can use this method to make surgical changes to a track's format descriptions, such as adding format description extensions to a format description or changing the audio channel layout of an audio track. You should note that a format description can have extensions of type kCMFormatDescriptionExtension_VerbatimSampleDescription and kCMFormatDescriptionExtension_VerbatimISOSampleEntry; if you modify a copy of a format description, you should delete those extensions from the copy or your changes might be ignored.
+	@discussion     You can use this method to make surgical changes to a track's format descriptions, such as adding format description extensions to a format description or changing the audio channel layout of an audio track. You should note that a format description can have extensions of type kCMFormatDescriptionExtension_VerbatimSampleDescription and kCMFormatDescriptionExtension_VerbatimISOSampleEntry; if you modify a copy of a format description, you should delete those extensions from the copy or your changes might be ignored. Also note that format description replacements are not transferred when performing editing operations on AVMutableCompositionTrack objects; for instance, inserting a range of a composition track into another composition track does not transfer any replacement format descriptions.
 */
 - (void)replaceFormatDescription:(CMFormatDescriptionRef)originalFormatDescription withFormatDescription:(nullable CMFormatDescriptionRef)replacementFormatDescription API_AVAILABLE(macos(10.15), ios(13.0), tvos(13.0), watchos(6.0));
 
diff -ruN /tmp/20144-16294/AVFoundation.framework/Headers/AVFoundation.apinotes /Applications/Xcode11-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVFoundation.apinotes
--- /tmp/20144-16294/AVFoundation.framework/Headers/AVFoundation.apinotes	2019-06-24 03:43:02.000000000 -0400
+++ /Applications/Xcode11-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AVFoundation.framework/Headers/AVFoundation.apinotes	2019-07-09 02:35:24.000000000 -0400
@@ -602,8 +602,6 @@
   SwiftName: AVAssetWriter.Status
 - Name: AVAudioSessionCategoryOptions
   SwiftName: AVAudioSession.CategoryOptions
-- Name: AVAudioSessionErrorCode
-  SwiftName: AVAudioSession.ErrorCode
 - Name: AVAudioSessionInterruptionOptions
   SwiftName: AVAudioSession.InterruptionOptions
 - Name: AVAudioSessionInterruptionType

```