# ReplayKit.framework
## Sebastien

``` diff
diff -ruN /tmp/92554-22398/ReplayKit.framework/Headers/RPError.h /Applications/Xcode11-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ReplayKit.framework/Headers/RPError.h
--- /tmp/92554-22398/ReplayKit.framework/Headers/RPError.h	2019-07-02 15:15:35.000000000 -0400
+++ /Applications/Xcode11-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ReplayKit.framework/Headers/RPError.h	2019-06-28 09:40:06.000000000 -0400
@@ -8,7 +8,9 @@
 #import <Foundation/Foundation.h>
 extern NSString * const __nonnull RPRecordingErrorDomain;
 
-NS_ENUM_AVAILABLE_IOS(9_0) NS_ENUM_AVAILABLE_MAC(11_0)
+NS_ASSUME_NONNULL_BEGIN
+
+NS_ENUM_AVAILABLE_IOS(9_0) NS_ENUM_AVAILABLE_MAC(10_15)
 typedef NS_ENUM(NSInteger, RPRecordingErrorCode) {
     RPRecordingErrorUnknown = -5800,
     RPRecordingErrorUserDeclined = -5801, // The user declined app recording.
@@ -29,7 +31,7 @@
     RPRecordingErrorFailedNoMatchingApplicationContext = -5816, // Failed during recording context id does not match application
     RPRecordingErrorFailedMediaServicesFailure = -5817, // Failed during recording due to mediaservices failure
     RPRecordingErrorVideoMixingFailure = -5818, // Failed during recording due to audio/video mixing failure
-    RPRecordingErrorPhotoFailure = -5819, // Failed during saving to camera roll
+    RPRecordingErrorBroadcastSetupFailed = -5819, // Failed during saving to camera roll
     RPRecordingErrorFailedToObtainURL = -5820, // Failed to obtain video URL
     RPRecordingErrorFailedIncorrectTimeStamps = -5821, // Failed to due to malformed start and end time intervals
     RPRecordingErrorFailedToProcessFirstSample = -5822, // Failed to failure to process first sample buffer for the asset writer
@@ -39,6 +41,10 @@
     RPRecordingErrorFailedAssetWriterExportFailed = -5826, // Failed due to export session failing
     RPRecordingErrorFailedToRemoveFile = -5827, // Failed to properly remove temp file for recording
     RPRecordingErrorFailedAssetWriterExportCanceled = -5828, // Failed due to export session being canceled
-    RPRecordingErrorAttemptToStopNonRecording = -5829 // Failed due to attempting to stop a recording that wasn't in recording state
-
+    RPRecordingErrorAttemptToStopNonRecording = -5829, // Failed due to attempting to stop a recording that wasn't in recording state
+    RPRecordingErrorAttemptToStartInRecordingState = -5830, // Failed due to attempting to start a recording thats already in a recording state
+    RPRecordingErrorPhotoFailure = -5831, // Failed during saving to camera roll
+    RPRecordingErrorCodeSuccessful = 0 //Successfully saved video to camera roll
 };
+
+NS_ASSUME_NONNULL_END
diff -ruN /tmp/92554-22398/ReplayKit.framework/Headers/RPPreviewViewController.h /Applications/Xcode11-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ReplayKit.framework/Headers/RPPreviewViewController.h
--- /tmp/92554-22398/ReplayKit.framework/Headers/RPPreviewViewController.h	2019-07-02 15:15:35.000000000 -0400
+++ /Applications/Xcode11-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ReplayKit.framework/Headers/RPPreviewViewController.h	2019-06-28 09:40:06.000000000 -0400
@@ -16,11 +16,12 @@
 
 NS_CLASS_AVAILABLE_IOS(9_0)
 NS_ASSUME_NONNULL_BEGIN
+
+@protocol RPPreviewViewControllerDelegate;
+
 /*! @class RPPreviewViewController
  @abstract View controller that allows the user to preview/edit a movie recorded with ReplayKit. Passed into the completion handler supplied to [RPScreenRecorder stopRecordingWithHandler:].
  */
-@protocol RPPreviewViewControllerDelegate;
-
 @interface RPPreviewViewController : UIViewController
 @property (nonatomic, weak, nullable) id<RPPreviewViewControllerDelegate>previewControllerDelegate;
 @property (nonatomic, assign) RPPreviewViewControllerMode mode __IOS_PROHIBITED __TVOS_AVAILABLE(10_0);  // Set
diff -ruN /tmp/92554-22398/ReplayKit.framework/Headers/RPScreenRecorder.h /Applications/Xcode11-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ReplayKit.framework/Headers/RPScreenRecorder.h
--- /tmp/92554-22398/ReplayKit.framework/Headers/RPScreenRecorder.h	2019-07-02 15:15:35.000000000 -0400
+++ /Applications/Xcode11-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ReplayKit.framework/Headers/RPScreenRecorder.h	2019-06-28 09:38:18.000000000 -0400
@@ -46,17 +46,17 @@
  
  @abstract Starts app recording with a completion handler. Note that before recording actually starts, the user may be prompted with UI to confirm recording.
  @param microphoneEnabled Determines whether the microphone input should be included in the recorded movie audio.
- @result handler Called after user interactions are complete. Will be passed an optional NSError in the RPRecordingErrorDomain domain if there was an issue starting the recording.
+ @discussion handler Called after user interactions are complete. Will be passed an optional NSError in the RPRecordingErrorDomain domain if there was an issue starting the recording.
  */
 - (void)startRecordingWithMicrophoneEnabled:(BOOL)microphoneEnabled handler:(nullable void(^)(NSError * _Nullable error))handler API_DEPRECATED("Use microphoneEnabaled property", ios(9.0, 10.0));
 
 /*! @abstract Starts app recording with a completion handler. Note that before recording actually starts, the user may be prompted with UI to confirm recording.
- @result handler Called after user interactions are complete. Will be passed an optional NSError in the RPRecordingErrorDomain domain if there was an issue starting the recording.
+ @discussion handler Called after user interactions are complete. Will be passed an optional NSError in the RPRecordingErrorDomain domain if there was an issue starting the recording.
  */
 - (void)startRecordingWithHandler:(nullable void(^)(NSError * _Nullable error))handler API_AVAILABLE(ios(10.0), tvos(10.0));
 
 /*! @abstract Stops app recording with a completion handler.
- @result handler Called when the movie is ready. Will return an instance of RPPreviewViewController on success which should be presented using [UIViewController presentViewController:animated:completion:]. Will be passed an optional NSError in the RPRecordingErrorDomain domain if there was an issue stopping the recording.
+ @discussion handler Called when the movie is ready. Will return an instance of RPPreviewViewController on success which should be presented using [UIViewController presentViewController:animated:completion:]. Will be passed an optional NSError in the RPRecordingErrorDomain domain if there was an issue stopping the recording.
  */
 - (void)stopRecordingWithHandler:(nullable void(^)(RPPreviewViewController * _Nullable previewViewController, NSError * _Nullable error))handler;
 
@@ -65,12 +65,12 @@
 - (void)discardRecordingWithHandler:(void(^)(void))handler;
 
 /*! @abstract Starts screen and audio capture and continually calls the supplied handler with the current sampleBuffer and bufferType and passed it back to the application. Note that before recording actually starts, the user may be prompted with UI to confirm recording.
- @result handler Called continually with sampleBuffers and the bufferType. Will be passed an optional NSError in the RPRecordingErrorDomain domain if there was an issue starting the capture.
+ @discussion handler Called continually with sampleBuffers and the bufferType. Will be passed an optional NSError in the RPRecordingErrorDomain domain if there was an issue starting the capture.
  */
 - (void)startCaptureWithHandler:(nullable void(^)(CMSampleBufferRef sampleBuffer, RPSampleBufferType bufferType, NSError * _Nullable error))captureHandler completionHandler:(nullable void(^)(NSError * _Nullable error))completionHandler API_AVAILABLE(ios(11.0), tvos(11.0));
 
 /*! @abstract Stops screen capture with a completion handler
- @result handler Called after the screen capture has stopped. Will be passed an optional NSError in the RPRecordingErrorDomain domain if there was an issue stopping the capture
+ @discussion handler Called after the screen capture has stopped. Will be passed an optional NSError in the RPRecordingErrorDomain domain if there was an issue stopping the capture
  */
 - (void)stopCaptureWithHandler:(nullable void(^)(NSError * _Nullable error))handler API_AVAILABLE(ios(11.0), tvos(11.0));
 

```