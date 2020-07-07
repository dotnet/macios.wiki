#ReplayKit.framework

``` diff
diff -ruN /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/ReplayKit.framework/Headers/RPBroadcast.h /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/ReplayKit.framework/Headers/RPBroadcast.h
--- /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/ReplayKit.framework/Headers/RPBroadcast.h	2020-06-18 10:44:45.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/ReplayKit.framework/Headers/RPBroadcast.h	2020-07-01 15:13:27.000000000 -0400
@@ -74,7 +74,7 @@
 /*! @class RPBroadcastActivityViewController
  @abstract View controller that presents the user with a list of broadcast services installed on the device.
  */
-API_AVAILABLE(ios(10.0), tvos(10.0), macCatalyst(10.15))
+API_AVAILABLE(ios(10.0), tvos(10.0))
 @interface RPBroadcastActivityViewController : UIViewController
 
 /*  @abstract Loads a RPBroadcastActivityViewController instance and returns it in the handler block.
@@ -119,7 +119,7 @@
 /*! @class RPBroadcastController
  @abstract Available once a user has successfully initiated a broadcast using an RPBroadcastActivityViewController. Can be used to start, pause and stop a broadcast.
  */
-API_AVAILABLE(ios(10.0), tvos(10.0), macCatalyst(10.15), macos(10.16))
+API_AVAILABLE(ios(10.0), tvos(10.0), macos(10.16))
 @interface RPBroadcastController : NSObject
 /*  @abstract Indicates whether the controller is currently broadcasting. */
 @property (nonatomic, readonly, getter = isBroadcasting) BOOL broadcasting;
@@ -150,7 +150,7 @@
 - (void)finishBroadcastWithHandler:(void (^)(NSError *_Nullable error))handler;
 @end
 
-API_AVAILABLE(ios(10.0), tvos(10.0), macCatalyst(10.15), macos(10.16))
+API_AVAILABLE(ios(10.0), tvos(10.0), macos(10.16))
 @protocol RPBroadcastControllerDelegate <NSObject>
 @optional
 
@@ -177,7 +177,7 @@
 /*! @class RPSystemBroadcastPickerView
  @abstract View that presents the user with a button for starting iOS system broadcast using preferred broadcast service.
  */
-API_AVAILABLE(ios(12.0),macCatalyst(10.15)) API_UNAVAILABLE(tvos, macos)
+API_AVAILABLE(ios(12.0)) API_UNAVAILABLE(tvos, macos)
 @interface RPSystemBroadcastPickerView : UIView <NSCoding>
 /*  @abstract Bundle identifier of extension that should be used for broadcast. Default is nil which means that all extensions will be presented */
 @property (nonatomic, strong, nullable) NSString *preferredExtension;
diff -ruN /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/ReplayKit.framework/Headers/RPBroadcastExtension.h /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/ReplayKit.framework/Headers/RPBroadcastExtension.h
--- /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/ReplayKit.framework/Headers/RPBroadcastExtension.h	2020-06-18 10:49:54.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/ReplayKit.framework/Headers/RPBroadcastExtension.h	2020-07-01 15:15:57.000000000 -0400
@@ -40,7 +40,7 @@
     @param setupInfo Dictionary that can be used to share any setup information required by the upload extension. The values and keys in this dictionary are to be defined by the extension developer.
  */
 #if !TARGET_OS_OSX
-- (void)completeRequestWithBroadcastURL:(NSURL *)broadcastURL broadcastConfiguration:(RPBroadcastConfiguration *)broadcastConfiguration setupInfo:(nullable NSDictionary <NSString *, NSObject <NSCoding> *> *)setupInfo API_DEPRECATED("No longer supported", ios(10.0, 11.0), tvos(10.0, 11.0), macCatalyst(10.15, 10.15)) API_UNAVAILABLE(macos);
+- (void)completeRequestWithBroadcastURL:(NSURL *)broadcastURL broadcastConfiguration:(RPBroadcastConfiguration *)broadcastConfiguration setupInfo:(nullable NSDictionary <NSString *, NSObject <NSCoding> *> *)setupInfo API_DEPRECATED("No longer supported", ios(10.0, 11.0), tvos(10.0, 11.0)) API_UNAVAILABLE(macos);
 
 /*! @abstract Method to be called when the extension should finish.
     @param broadcastURL URL that can be used to redirect the user to the ongoing or completed broadcast. This URL is made available to the running application via a property in RPBroadcastController.
@@ -48,7 +48,7 @@
  */
 #endif
 
-- (void)completeRequestWithBroadcastURL:(NSURL *)broadcastURL setupInfo:(nullable NSDictionary <NSString *, NSObject <NSCoding> *> *)setupInfo API_AVAILABLE(ios(11.0), tvos(11.0), macCatalyst(10.15), macos(10.16));
+- (void)completeRequestWithBroadcastURL:(NSURL *)broadcastURL setupInfo:(nullable NSDictionary <NSString *, NSObject <NSCoding> *> *)setupInfo API_AVAILABLE(ios(11.0), tvos(11.0), macos(10.16));
 
 @end
 
@@ -56,7 +56,7 @@
  @class RPBroadcastProcessExtension
  @abstract Base class for extensions that are responsible for handling video and audio data.
  */
-API_AVAILABLE(ios(10.0), tvos(10.0), macCatalyst(10.15), macos(10.16))
+API_AVAILABLE(ios(10.0), tvos(10.0), macos(10.16))
 @interface RPBroadcastHandler : NSObject <NSExtensionRequestHandling>
 /*! @abstract Call this method, supplying it with a dictionary defined by the service, to populate the serviceInfo property on RPBroadcastController. This can be used to communicate viewing stats or messages back to the broadcasting app.
  @param serviceInfo Dictionary that can be passed back to the broadcasting app that may contain information about the ongoing broadcast.
@@ -66,7 +66,7 @@
 /*! @abstract Call this method, supplying it with a URL to update the broadcastURL property on RPBroadcastController.
  @param broadcastURL URL of the resource where broadcast can be viewed which will be passed to the broadcasting app.
  */
-- (void)updateBroadcastURL:(NSURL *)broadcastURL API_AVAILABLE(ios(11.0), tvos(11.0), macCatalyst(10.15), macos(10.16));
+- (void)updateBroadcastURL:(NSURL *)broadcastURL API_AVAILABLE(ios(11.0), tvos(11.0), macos(10.16));
 @end
 
 #if !TARGET_OS_OSX
@@ -74,7 +74,7 @@
     @class RPBroadcastMP4ClipHandler
     @abstract Subclass this class to handle movie clips as they are recorded by ReplayKit during the broadcast flow. ReplayKit will call processMP4ClipWithURL when a movie clip is available for processing.
  */
-API_DEPRECATED("No longer supported, use RPBroadcastSampleHandler instead.", ios(10.0, 11.0), tvos(10.0, 11.0), macCatalyst(10.15, 10.15)) API_UNAVAILABLE(macos)
+API_DEPRECATED("No longer supported, use RPBroadcastSampleHandler instead.", ios(10.0, 11.0), tvos(10.0, 11.0)) API_UNAVAILABLE(macos)
 @interface RPBroadcastMP4ClipHandler : RPBroadcastHandler
 /*! @abstract Method which ReplayKit will call when an MP4 movie clip is ready for processing.
  @param mp4ClipURL URL that points to the location of the movie clip recorded by ReplayKit. Note that the URL may be nil in certain cases such as an error.
@@ -91,7 +91,7 @@
 @end
 #endif // !TARGET_OS_OSX
 
-API_AVAILABLE(ios(10.0), tvos(10.0), macCatalyst(10.15), macos(10.16))
+API_AVAILABLE(ios(10.0), tvos(10.0), macos(10.16))
 typedef NS_ENUM (NSInteger, RPSampleBufferType) {
     RPSampleBufferTypeVideo = 1,
     RPSampleBufferTypeAudioApp,
@@ -102,21 +102,21 @@
  @key RPVideoSampleOrientationKey
  @abstract Use this key in conjunction with CMGetAttachment on CMSampleBufferRef to get the orientation for the sample. The orientation will follow the enum CGImagePropertyOrientation
  */
-API_AVAILABLE(ios(11.0), tvos(11.0), macCatalyst(10.15), macos(10.16))
+API_AVAILABLE(ios(11.0), tvos(11.0), macos(10.16))
 extern NSString * const RPVideoSampleOrientationKey;
 
 /*!
  @key RPApplicationInfoBundleIdentifierKey
  @abstract Use this key to retrieve bundle identifier from dictionary provided by broadcastAnnotatedWithApplicationInfo
  */
-API_AVAILABLE(ios(11.2), macCatalyst(10.15), macos(10.16)) API_UNAVAILABLE(tvos)
+API_AVAILABLE(ios(11.2), macos(10.16)) API_UNAVAILABLE(tvos)
 extern NSString * const RPApplicationInfoBundleIdentifierKey;
 
 /*!
  @class RPBroadcastSampleHandler
  @abstract Subclass this class to handle CMSampleBuffer objects as they are captured by ReplayKit. To enable this mode of handling, set the RPBroadcastProcessMode in the extension's info.plist to RPBroadcastProcessModeSampleBuffer.
  */
-API_AVAILABLE(ios(10.0), tvos(10.0), macCatalyst(10.15), macos(10.16))
+API_AVAILABLE(ios(10.0), tvos(10.0), macos(10.16))
 @interface RPBroadcastSampleHandler : RPBroadcastHandler
 
 /*! @abstract Method is called when the RPBroadcastController startBroadcast method is called from the broadcasting application.
diff -ruN /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/ReplayKit.framework/Headers/RPScreenRecorder.h /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/ReplayKit.framework/Headers/RPScreenRecorder.h
--- /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/ReplayKit.framework/Headers/RPScreenRecorder.h	2020-06-18 10:49:54.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/ReplayKit.framework/Headers/RPScreenRecorder.h	2020-07-01 15:15:53.000000000 -0400
@@ -57,7 +57,7 @@
 /*! @abstract Starts app recording with a completion handler. Note that before recording actually starts, the user may be prompted with UI to confirm recording.
  @discussion handler Called after user interactions are complete. Will be passed an optional NSError in the RPRecordingErrorDomain domain if there was an issue starting the recording.
  */
-- (void)startRecordingWithHandler:(nullable void (^)(NSError *_Nullable error))handler API_AVAILABLE(ios(10.0), tvos(10.0), macCatalyst(10.15), macos(10.16));
+- (void)startRecordingWithHandler:(nullable void (^)(NSError *_Nullable error))handler API_AVAILABLE(ios(10.0), tvos(10.0), macos(10.16));
 
 /*! @abstract Stops app recording with a completion handler.
  @discussion handler Called when the movie is ready. Will return an instance of RPPreviewViewController on success which should be presented using [UIViewController presentViewController:animated:completion:]. Will be passed an optional NSError in the RPRecordingErrorDomain domain if there was an issue stopping the recording.
@@ -68,7 +68,7 @@
  @param url Output URL for app recording movie.
  @discussion handler Called when  movie is written to specified output URL. Will be passed an optional NSError in the RPRecordingErrorDomain domain if there was an issue stopping the recording and writing the output URL.
  */
-- (void)stopRecordingWithOutputURL:(NSURL *)url completionHandler:(nullable void (^)(NSError *_Nullable error))completionHandler NS_SWIFT_NAME(stopRecording(withOutput:completionHandler:)) API_AVAILABLE(ios(14.0), tvos(14.0), macCatalyst(10.16), macos(10.16));
+- (void)stopRecordingWithOutputURL:(NSURL *)url completionHandler:(nullable void (^)(NSError *_Nullable error))completionHandler NS_SWIFT_NAME(stopRecording(withOutput:completionHandler:)) API_AVAILABLE(ios(14.0), tvos(14.0), macCatalyst(14.0), macos(10.16));
 
 /*! @abstract Discards the current recording. This can only be called after the handler block in stopRecordingWithHandler: is executed.
  */
@@ -77,12 +77,12 @@
 /*! @abstract Starts screen and audio capture and continually calls the supplied handler with the current sampleBuffer and bufferType and passed it back to the application. Note that before recording actually starts, the user may be prompted with UI to confirm recording.
  @discussion handler Called continually with sampleBuffers and the bufferType. Will be passed an optional NSError in the RPRecordingErrorDomain domain if there was an issue starting the capture.
  */
-- (void)startCaptureWithHandler:(nullable void (^)(CMSampleBufferRef sampleBuffer, RPSampleBufferType bufferType, NSError *_Nullable error))captureHandler completionHandler:(nullable void (^)(NSError *_Nullable error))completionHandler API_AVAILABLE(ios(11.0), tvos(11.0), macCatalyst(10.15), macos(10.16));
+- (void)startCaptureWithHandler:(nullable void (^)(CMSampleBufferRef sampleBuffer, RPSampleBufferType bufferType, NSError *_Nullable error))captureHandler completionHandler:(nullable void (^)(NSError *_Nullable error))completionHandler API_AVAILABLE(ios(11.0), tvos(11.0), macos(10.16));
 
 /*! @abstract Stops screen capture with a completion handler
  @discussion handler Called after the screen capture has stopped. Will be passed an optional NSError in the RPRecordingErrorDomain domain if there was an issue stopping the capture
  */
-- (void)stopCaptureWithHandler:(nullable void (^)(NSError *_Nullable error))handler API_AVAILABLE(ios(11.0), tvos(11.0), macCatalyst(10.15), macos(10.16));
+- (void)stopCaptureWithHandler:(nullable void (^)(NSError *_Nullable error))handler API_AVAILABLE(ios(11.0), tvos(11.0), macos(10.16));
 
 /* @abstract Delegate instance for RPScreenRecorder. */
 @property (nonatomic, weak, nullable) id<RPScreenRecorderDelegate> delegate;
@@ -97,20 +97,20 @@
 @property (nonatomic, getter = isMicrophoneEnabled) BOOL microphoneEnabled API_UNAVAILABLE(tvos);
 
 /* @abstract Specify or query whether the camera should be enabled during recording. Can be used for key value observing. Default is NO. */
-@property (nonatomic, getter = isCameraEnabled) BOOL cameraEnabled API_AVAILABLE(ios(10.0), macCatalyst(10.15), macos(10.16)) API_UNAVAILABLE(tvos);
+@property (nonatomic, getter = isCameraEnabled) BOOL cameraEnabled API_AVAILABLE(ios(10.0), macos(10.16)) API_UNAVAILABLE(tvos);
 
 /* @abstract Specify or query camera position. Can be used for key value observing. Default is RPCameraPositionFront. */
-@property (nonatomic) RPCameraPosition cameraPosition API_AVAILABLE(ios(11.0), macCatalyst(10.15), macos(10.16)) API_UNAVAILABLE(tvos);
+@property (nonatomic) RPCameraPosition cameraPosition API_AVAILABLE(ios(11.0), macos(10.16)) API_UNAVAILABLE(tvos);
 
 /* @abstract A UIView instance that renders the front or back facing camera contents. This will be nil if the camera has not been enabled */
 #if !TARGET_OS_OSX
 @property (nonatomic, readonly, nullable) UIView *cameraPreviewView API_AVAILABLE(ios(10.0)) API_UNAVAILABLE(tvos, macos);
 #else
-@property (nonatomic, readonly, nullable) NSView *cameraPreviewView API_AVAILABLE(ios(10.0), macCatalyst(10.15), macos(10.16)) API_UNAVAILABLE(tvos);
+@property (nonatomic, readonly, nullable) NSView *cameraPreviewView API_AVAILABLE(ios(10.0), macos(10.16)) API_UNAVAILABLE(tvos);
 #endif
 @end
 
-API_AVAILABLE(ios(9.0), tvos(10.0), macCatalyst(10.15), macos(10.16))
+API_AVAILABLE(ios(9.0), tvos(10.0), macos(10.16))
 @protocol RPScreenRecorderDelegate <NSObject>
 @optional
 
@@ -119,8 +119,8 @@
  @param error An NSError describing why recording has stopped in the RPRecordingErrorDomain.
  @param previewViewController If a partial movie is available before it was stopped, an instance of RPPreviewViewController will be returned.
  */
-- (void)screenRecorder:(RPScreenRecorder *)screenRecorder didStopRecordingWithError:(NSError *)error previewViewController:(nullable RPPreviewViewController *)previewViewController API_DEPRECATED("No longer supported", ios(9.0, 10.0), tvos(10.0, 10.0), macCatalyst(10.15, 10.15)) API_UNAVAILABLE(macos);
-- (void)screenRecorder:(RPScreenRecorder *)screenRecorder didStopRecordingWithPreviewViewController:(nullable RPPreviewViewController *)previewViewController error:(nullable NSError *)error API_AVAILABLE(ios(11.0), tvos(11.0), macCatalyst(10.15), macos(10.16));
+- (void)screenRecorder:(RPScreenRecorder *)screenRecorder didStopRecordingWithError:(NSError *)error previewViewController:(nullable RPPreviewViewController *)previewViewController API_DEPRECATED("No longer supported", ios(9.0, 10.0), tvos(10.0, 10.0)) API_UNAVAILABLE(macos);
+- (void)screenRecorder:(RPScreenRecorder *)screenRecorder didStopRecordingWithPreviewViewController:(nullable RPPreviewViewController *)previewViewController error:(nullable NSError *)error API_AVAILABLE(ios(11.0), tvos(11.0), macos(10.16));
 
 /*! @abstract Called when the recorder becomes available or stops being available. Check the screen recorder's availability property to check the current availability state. Possible reasons for the recorder to be unavailable include an in-progress Airplay/TVOut session or unsupported hardware.
  @param screenRecorder The instance of the screen recorder.

```