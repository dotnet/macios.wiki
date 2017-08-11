#ReplayKit.framework
## Sebastien

``` diff
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/ReplayKit.framework/Headers/RPBroadcast.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/ReplayKit.framework/Headers/RPBroadcast.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/ReplayKit.framework/Headers/RPBroadcast.h	2016-10-31 19:35:36.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/ReplayKit.framework/Headers/RPBroadcast.h	2017-05-20 03:18:45.000000000 -0400
@@ -21,12 +21,14 @@
 
 @protocol RPBroadcastActivityViewControllerDelegate;
 @protocol RPBroadcastControllerDelegate;
+@protocol RPBroadcastViewControllerDelegate;
 @class RPBroadcastController;
+@class RPBroadcastViewController;
 
 /*! @class RPBroadcastActivityViewController
  @abstract View controller that presents the user with a list of broadcast services installed on the device.
  */
-NS_CLASS_AVAILABLE_IOS(10_0)
+API_AVAILABLE(ios(10.0),tvos(10.0))
 @interface RPBroadcastActivityViewController : UIViewController
 
 /*  @abstract Loads a RPBroadcastActivityViewController instance and returns it in the handler block.
@@ -38,12 +40,25 @@
  @param broadcastActivityViewController The RPBroadcastActivityViewController which can be presented.
  @param error Optional error in the RPRecordingErrorCode domain which is supplied in the event the view controller could not be loaded.
  */
-+ (void)loadBroadcastActivityViewControllerWithHandler:(nonnull void(^)(RPBroadcastActivityViewController * __nullable broadcastActivityViewController, NSError * __nullable error))handler;
++ (void)loadBroadcastActivityViewControllerWithHandler:(void(^)(RPBroadcastActivityViewController * _Nullable broadcastActivityViewController, NSError * _Nullable error))handler;
+
+/*  @abstract Loads a RPBroadcastActivityViewController instance and returns it in the handler block.
+ 
+ The view controller will present the user with a view that shows the preferred streaming extension service and allow the user to set up a broadcast with the service through the service's UI.
+ 
+ The RPBroadcastActivityViewController can be presented using [UIViewController presentViewController:animated:completion:] and should be dismissed when the delegate's broadcastActivityViewController:didFinishWithBroadcastController:error: method is called. Note that on large screen devices such as iPad, the default presentation style for view controllers is a popover. For an instance of RPBroadcastActivityViewController to present properly on iPad, it needs to have its popoverPresentationController's sourceRect and sourceView configured.
+ 
+ @param preferredExtension The extension bundle identifier for the preferred broadcast extension service 
+ @param broadcastActivityViewController The RPBroadcastActivityViewController which can be presented, returns nil if ther eis no matching extension.
+ @param error Optional error in the RPRecordingErrorCode domain which is supplied in the event the view controller could not be loaded.
+ */
++ (void)loadBroadcastActivityViewControllerWithPreferredExtension:(NSString * _Nullable)preferredExtension handler:(nonnull void(^)(RPBroadcastActivityViewController * _Nullable broadcastActivityViewController, NSError * _Nullable error))handler API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(tvos);
 
 /*  @abstract Delegate that is notified when the activity view controller is complete. */
 @property (nonatomic, weak, nullable) id<RPBroadcastActivityViewControllerDelegate> delegate;
 @end
 
+API_AVAILABLE(ios(10.0),tvos(10.0))
 @protocol RPBroadcastActivityViewControllerDelegate <NSObject>
 
 /*  @abstract Called when the view controller is finished.
@@ -51,13 +66,13 @@
  @param broadcastController An RPBroadcastController instance that can be used to start and stop broadcasts to a user selected service.
  @param error Optional error in the RPRecordingErrorCode domain. A nil error signifies that the user has successfully set up the broadcast with a broadcast service and is ready to start broadcasting.
  */
-- (void)broadcastActivityViewController:(RPBroadcastActivityViewController *)broadcastActivityViewController didFinishWithBroadcastController:(nullable RPBroadcastController *)broadcastController error:(nullable NSError *)error;
+- (void)broadcastActivityViewController:(RPBroadcastActivityViewController *)broadcastActivityViewController didFinishWithBroadcastController:(nullable RPBroadcastController *)broadcastController error:(nullable NSError *)error API_AVAILABLE(ios(10.0), tvos(10.0));
 @end
 
 /*! @class RPBroadcastController
  @abstract Available once a user has successfully initiated a broadcast using an RPBroadcastActivityViewController. Can be used to start, pause and stop a broadcast.
  */
-NS_CLASS_AVAILABLE_IOS(10_0)
+API_AVAILABLE(ios(10.0),tvos(10.0))
 @interface RPBroadcastController : NSObject
 /*  @abstract Indicates whether the controller is currently broadcasting. */
 @property (nonatomic, readonly, getter=isBroadcasting) BOOL broadcasting;
@@ -70,11 +85,13 @@
 /*  @abstract Delegate which will be notified when an error occurs during broadcast. */
 @property (nonatomic, weak) id<RPBroadcastControllerDelegate> delegate;
 /*  @abstract bundleID of the broadcast extension which was selected by the user. */
-@property (nonatomic, readonly) NSString *broadcastExtensionBundleID;
+@property (nonatomic, readonly) NSString *broadcastExtensionBundleID API_DEPRECATED("No longer supported",ios(10.0,11.0),tvos(10.0,11.0));
+/*  @abstract view controller for controlling broadcast service UI. */
+@property (nonatomic, readonly, nullable) RPBroadcastViewController *broadcastViewController API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(tvos);
 /*  @abstract Start the broadcast.
  @param error Optional error in the RPRecordingErrorCode domain. A nil error signifies that broadcasting has started successfully.
  */
-- (void)startBroadcastWithHandler:(void(^)(NSError * __nullable error))handler;
+- (void)startBroadcastWithHandler:(void(^)(NSError * _Nullable error))handler;
 
 /*  @abstract Pause the broadcast. The broadcast will pause immediately. */
 - (void)pauseBroadcast;
@@ -85,9 +102,10 @@
 /*  @abstract Finish the broadcast.
  @param error Optional error in the RPRecordingErrorCode domain. A nil error signifies that broadcasting has finished successfully.
  */
-- (void)finishBroadcastWithHandler:(void(^)(NSError * __nullable error))handler;
+- (void)finishBroadcastWithHandler:(void(^)(NSError * _Nullable error))handler;
 @end
 
+API_AVAILABLE(ios(10.0),tvos(10.0))
 @protocol RPBroadcastControllerDelegate <NSObject>
 @optional
 
@@ -96,12 +114,33 @@
  @param error Required error in the RPRecordingErrorCode domain.
  */
 
-- (void)broadcastController:(RPBroadcastController *)broadcastController didFinishWithError:(NSError * __nullable)error;
+- (void)broadcastController:(RPBroadcastController *)broadcastController didFinishWithError:(nullable NSError *)error;
 /*  @abstract Called when the broadcast service has data to pass back to broadcasting app.
  @param broadcastController The controller instance.
  @param serviceInfo NSDictionary instance with keys and values defined by the broadcasting service.
  */
 - (void)broadcastController:(RPBroadcastController *)broadcastController didUpdateServiceInfo:(NSDictionary <NSString *, NSObject <NSCoding> *> *)serviceInfo;
+
+/*  @abstract Called when the broadcast service has updated broadcastURL.
+ @param broadcastController The controller instance.
+ @param broadcastURL NSURL instance with URL of the resource where broacast can be viewed. Defined by broadcast service. 
+ */
+- (void)broadcastController:(RPBroadcastController *)broadcastController didUpdateBroadcastURL:(NSURL *)broadcastURL API_AVAILABLE(ios(11.0), tvos(11.0));
+@end
+
+/*! @class RPBroadcastViewController
+ @abstract View controller that allows host app to present view from broadcast extension.
+ */
+API_AVAILABLE(ios(11.0))
+@interface RPBroadcastViewController : UIViewController
+/* @abstract Delegate that is notified when the activity view controller is complete. */
+@property (nonatomic, weak, nullable) id<RPBroadcastViewControllerDelegate>delegate;
+@end
+
+API_AVAILABLE(ios(11.0))
+@protocol RPBroadcastViewControllerDelegate <NSObject>
+/* @abstract Called when the view controller is finished. */
+- (void)broadcastViewController:(RPBroadcastViewController *)broadcastViewController didFinishWithError:(nullable NSError *)error;
 @end
 
 NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/ReplayKit.framework/Headers/RPBroadcastConfiguration.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/ReplayKit.framework/Headers/RPBroadcastConfiguration.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/ReplayKit.framework/Headers/RPBroadcastConfiguration.h	2016-08-03 02:54:24.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/ReplayKit.framework/Headers/RPBroadcastConfiguration.h	2017-05-20 03:18:45.000000000 -0400
@@ -7,7 +7,7 @@
 
 #import <Foundation/Foundation.h>
 
-NS_CLASS_AVAILABLE_IOS(10_0)
+API_DEPRECATED("No longer supported", ios(10.0,11.0), tvos(10.0,11.0))
 
 NS_ASSUME_NONNULL_BEGIN
 @interface RPBroadcastConfiguration : NSObject <NSCoding, NSSecureCoding>
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/ReplayKit.framework/Headers/RPBroadcastExtension.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/ReplayKit.framework/Headers/RPBroadcastExtension.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/ReplayKit.framework/Headers/RPBroadcastExtension.h	2016-10-31 19:35:36.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/ReplayKit.framework/Headers/RPBroadcastExtension.h	2017-05-20 03:18:45.000000000 -0400
@@ -22,31 +22,43 @@
  */
 - (void)loadBroadcastingApplicationInfoWithCompletion:(void(^)(NSString *bundleID, NSString *displayName, UIImage * __nullable appIcon))handler;
 
-/*! @abstract Method to be called when the extension should finish.
+/*! @abstract Method to be called when the extension should finish. Deprecated.
     @param broadcastURL URL that can be used to redirect the user to the ongoing or completed broadcast. This URL is made available to the running application via a property in RPBroadcastController.
     @param broadcastConfiguration Configuration to use for generating movie clips
     @param setupInfo Dictionary that can be used to share any setup information required by the upload extension. The values and keys in this dictionary are to be defined by the extension developer.
  */
-- (void)completeRequestWithBroadcastURL:(NSURL *)broadcastURL broadcastConfiguration:(RPBroadcastConfiguration *)broadcastConfiguration setupInfo:(nullable NSDictionary <NSString *, NSObject <NSCoding> *> *)setupInfo;
+- (void)completeRequestWithBroadcastURL:(NSURL *)broadcastURL broadcastConfiguration:(RPBroadcastConfiguration *)broadcastConfiguration setupInfo:(nullable NSDictionary <NSString *, NSObject <NSCoding> *> *)setupInfo API_DEPRECATED("No longer supported", ios(10.0,11.0),tvos(10.0,11.0));
+
+/*! @abstract Method to be called when the extension should finish.
+    @param broadcastURL URL that can be used to redirect the user to the ongoing or completed broadcast. This URL is made available to the running application via a property in RPBroadcastController.
+    @param setupInfo Dictionary that can be used to share any setup information required by the upload extension. The values and keys in this dictionary are to be defined by the extension developer.
+ */
+- (void)completeRequestWithBroadcastURL:(NSURL *)broadcastURL setupInfo:(nullable NSDictionary <NSString *, NSObject <NSCoding> *> *)setupInfo API_AVAILABLE(ios(11.0),tvos(11.0));
+
 @end
 
 /*!
  @class RPBroadcastProcessExtension
  @abstract Base class for extensions that are responsible for handling video and audio data.
  */
-NS_CLASS_AVAILABLE_IOS(10_0)
+API_AVAILABLE(ios(10.0),tvos(10.0))
 @interface RPBroadcastHandler : NSObject <NSExtensionRequestHandling>
 /*! @abstract Call this method, supplying it with a dictionary defined by the service, to populate the serviceInfo property on RPBroadcastController. This can be used to communicate viewing stats or messages back to the broadcasting app.
  @param serviceInfo Dictionary that can be passed back to the broadcasting app that may contain information about the ongoing broadcast.
  */
 - (void)updateServiceInfo:(NSDictionary<NSString *, NSObject <NSCoding> *> *)serviceInfo;
+
+/*! @abstract Call this method, supplying it with a URL to update the broadcastURL property on RPBroadcastController.
+ @param broadcastURL URL of the resource where broadcast can be viewed which will be passed to the broadcasting app.
+ */
+- (void)updateBroadcastURL:(NSURL *)broadcastURL API_AVAILABLE(ios(11.0), tvos(11.0));
 @end
 
 /*! 
     @class RPBroadcastMP4ClipHandler
     @abstract Subclass this class to handle movie clips as they are recorded by ReplayKit during the broadcast flow. ReplayKit will call processMP4ClipWithURL when a movie clip is available for processing.
  */
-NS_CLASS_AVAILABLE_IOS(10_0)
+API_DEPRECATED("No longer supported, use RPBroadcastSampleHandler instead.", ios(10.0,11.0),tvos(10.0,11.0))
 @interface RPBroadcastMP4ClipHandler : RPBroadcastHandler
 /*! @abstract Method which ReplayKit will call when an MP4 movie clip is ready for processing.
  @param mp4ClipURL URL that points to the location of the movie clip recorded by ReplayKit. Note that the URL may be nil in certain cases such as an error.
@@ -62,7 +74,7 @@
 - (void)finishedProcessingMP4ClipWithUpdatedBroadcastConfiguration:(nullable RPBroadcastConfiguration *)broadcastConfiguration error:(nullable NSError *)error;
 @end
 
-NS_ENUM_AVAILABLE_IOS(10_0)
+API_AVAILABLE(ios(10.0),tvos(10.0))
 typedef NS_ENUM(NSInteger, RPSampleBufferType) {
     RPSampleBufferTypeVideo = 1,
     RPSampleBufferTypeAudioApp,
@@ -73,11 +85,11 @@
  @class RPBroadcastSampleHandler
  @abstract Subclass this class to handle CMSampleBuffer objects as they are captured by ReplayKit. To enable this mode of handling, set the RPBroadcastProcessMode in the extension's info.plist to RPBroadcastProcessModeSampleBuffer.
  */
-NS_CLASS_AVAILABLE_IOS(10_0)
+API_AVAILABLE(ios(10.0),tvos(10.0))
 @interface RPBroadcastSampleHandler : RPBroadcastHandler
 
 /*! @abstract Method is called when the RPBroadcastController startBroadcast method is called from the broadcasting application.
-    @param serviceInfo Dictionary that can be supplied by the UI extension to the sample handler.
+    @param setupInfo Dictionary that can be supplied by the UI extension to the sample handler.
  */
 - (void)broadcastStartedWithSetupInfo:(nullable NSDictionary <NSString *, NSObject *> *)setupInfo;
 
@@ -102,5 +114,15 @@
 - (void)finishBroadcastWithError:(NSError *)error;
 
 @end
+
+/*!
+ @class RPBroadcastExtensionViewController
+ @abstract Subclass this class to implement UIViewController for broadcast extension that can be presented by the host app during broadcast.
+ */
+API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(tvos)
+@interface RPBroadcastExtensionViewController : UIViewController
+/*! @abstract Method that should be used to initialize super in subclass's init method */
+- (instancetype)initWithBroadcastHandler:(RPBroadcastHandler * _Nonnull)broadcastHandler;
+@end
 NS_ASSUME_NONNULL_END
 
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/ReplayKit.framework/Headers/RPError.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/ReplayKit.framework/Headers/RPError.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/ReplayKit.framework/Headers/RPError.h	2016-08-03 02:54:24.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/ReplayKit.framework/Headers/RPError.h	2017-05-20 03:18:45.000000000 -0400
@@ -19,5 +19,8 @@
     RPRecordingErrorInterrupted = -5806, // Recording interrupted by other app
     RPRecordingErrorContentResize = -5807, // Recording interrupted by multitasking and Content Resizing
     RPRecordingErrorBroadcastInvalidSession = -5808, // Attempted to start a broadcast without a prior session
-    RPRecordingErrorSystemDormancy = -5809 // Recording was forced to end when user pressed the power button
+    RPRecordingErrorSystemDormancy = -5809, // Recording was forced to end when user pressed the power button
+    RPRecordingErrorEntitlements = -5810, // Recording failed due to missing entitlements
+    RPRecordingErrorActivePhoneCall = -5811 // Recording unable to to record due to active phone call
+
 };
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/ReplayKit.framework/Headers/RPScreenRecorder.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/ReplayKit.framework/Headers/RPScreenRecorder.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/ReplayKit.framework/Headers/RPScreenRecorder.h	2016-09-23 21:47:05.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/ReplayKit.framework/Headers/RPScreenRecorder.h	2017-05-20 03:11:07.000000000 -0400
@@ -16,9 +16,18 @@
 #import <Foundation/Foundation.h>
 #import <UIKit/UIKit.h>
 #import "RPPreviewViewController.h"
+#import "RPBroadcastExtension.h"
+
 NS_ASSUME_NONNULL_BEGIN
 
-NS_CLASS_AVAILABLE_IOS(9_0)
+API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(tvos)
+typedef NS_ENUM(NSInteger, RPCameraPosition) {
+    RPCameraPositionFront = 1,
+    RPCameraPositionBack,
+};
+
+API_AVAILABLE(ios(9.0), tvos(10.0))
+
 @protocol RPScreenRecorderDelegate;
 @class RPBroadcastActivityViewController;
 
@@ -30,7 +39,7 @@
 /* @abstract Shared instance of the screen recorder. */
 + (RPScreenRecorder *)sharedRecorder;
 
-- (instancetype)init NS_UNAVAILABLE; // Use sharedRecorder instead
+- (instancetype)init API_UNAVAILABLE(ios,tvos); // Use sharedRecorder instead
 
 /*! 
  Deprecated. Use startRecordingWithHandler: instead.
@@ -39,22 +48,32 @@
  @param microphoneEnabled Determines whether the microphone input should be included in the recorded movie audio.
  @result handler Called after user interactions are complete. Will be passed an optional NSError in the RPRecordingErrorDomain domain if there was an issue starting the recording.
  */
-- (void)startRecordingWithMicrophoneEnabled:(BOOL)microphoneEnabled handler:(nullable void(^)(NSError * __nullable error))handler NS_DEPRECATED_IOS(9_0, 10_0);
+- (void)startRecordingWithMicrophoneEnabled:(BOOL)microphoneEnabled handler:(nullable void(^)(NSError * _Nullable error))handler API_DEPRECATED("Use microphoneEnabaled property", ios(9.0, 10.0));
 
 /*! @abstract Starts app recording with a completion handler. Note that before recording actually starts, the user may be prompted with UI to confirm recording.
  @result handler Called after user interactions are complete. Will be passed an optional NSError in the RPRecordingErrorDomain domain if there was an issue starting the recording.
  */
-- (void)startRecordingWithHandler:(nullable void(^)(NSError * __nullable error))handler NS_AVAILABLE_IOS(10_0);
+- (void)startRecordingWithHandler:(nullable void(^)(NSError * _Nullable error))handler API_AVAILABLE(ios(10.0), tvos(10.0));
 
 /*! @abstract Stops app recording with a completion handler.
  @result handler Called when the movie is ready. Will return an instance of RPPreviewViewController on success which should be presented using [UIViewController presentViewController:animated:completion:]. Will be passed an optional NSError in the RPRecordingErrorDomain domain if there was an issue stopping the recording.
  */
-- (void)stopRecordingWithHandler:(nullable void(^)(RPPreviewViewController * __nullable previewViewController, NSError * __nullable error))handler;
+- (void)stopRecordingWithHandler:(nullable void(^)(RPPreviewViewController * _Nullable previewViewController, NSError * _Nullable error))handler;
 
 /*! @abstract Discards the current recording. This can only be called after the handler block in stopRecordingWithHandler: is executed.
  */
 - (void)discardRecordingWithHandler:(void(^)(void))handler;
 
+/*! @abstract Starts screen and audio capture and continually calls the supplied handler with the current sampleBuffer and bufferType and passed it back to the application. Note that before recording actually starts, the user may be prompted with UI to confirm recording.
+ @result handler Called continually with sampleBuffers and the bufferType. Will be passed an optional NSError in the RPRecordingErrorDomain domain if there was an issue starting the capture.
+ */
+- (void)startCaptureWithHandler:(nullable void(^)(CMSampleBufferRef sampleBuffer, RPSampleBufferType bufferType, NSError * _Nullable error))captureHandler completionHandler:(nullable void(^)(NSError * _Nullable error))completionHandler API_AVAILABLE(ios(11.0), tvos(11.0));
+
+/*! @abstract Stops screen capture with a completion handler
+ @result handler Called after the screen capture has stopped. Will be passed an optional NSError in the RPRecordingErrorDomain domain if there was an issue stopping the capture
+ */
+- (void)stopCaptureWithHandler:(nullable void(^)(NSError * _Nullable error))handler API_AVAILABLE(ios(11.0), tvos(11.0));
+
 /* @abstract Delegate instance for RPScreenRecorder. */
 @property (nonatomic, weak, nullable) id<RPScreenRecorderDelegate> delegate;
 
@@ -65,16 +84,20 @@
 @property (nonatomic, readonly, getter=isRecording) BOOL recording;
 
 /* @abstract Specify or query whether the microphone should be enabled during recording. Can be used for key value observing. Default is NO. */
-@property (nonatomic, getter=isMicrophoneEnabled) BOOL microphoneEnabled __TVOS_PROHIBITED;
+@property (nonatomic, getter=isMicrophoneEnabled) BOOL microphoneEnabled API_UNAVAILABLE(tvos);
 
 /* @abstract Specify or query whether the camera should be enabled during recording. Can be used for key value observing. Default is NO. */
-@property (nonatomic, getter=isCameraEnabled) BOOL cameraEnabled NS_AVAILABLE_IOS(10_0) __TVOS_PROHIBITED;
+@property (nonatomic, getter=isCameraEnabled) BOOL cameraEnabled API_AVAILABLE(ios(10.0)) API_UNAVAILABLE(tvos);
+
+/* @abstract Specify or query camera position. Can be used for key value observing. Default is RPCameraPositionFront. */
+@property (nonatomic) RPCameraPosition cameraPosition API_AVAILABLE(ios(11.0)) API_UNAVAILABLE(tvos);
 
-/* @abstract A UIView instance that renders the front facing camera contents. This will be nil if the camera has not been enabled */
-@property (nonatomic, readonly, nullable) UIView *cameraPreviewView NS_AVAILABLE_IOS(10_0) __TVOS_PROHIBITED;
+/* @abstract A UIView instance that renders the front or back facing camera contents. This will be nil if the camera has not been enabled */
+@property (nonatomic, readonly, nullable) UIView *cameraPreviewView API_AVAILABLE(ios(10.0)) API_UNAVAILABLE(tvos);
 
 @end
 
+API_AVAILABLE(ios(9.0), tvos(10.0))
 @protocol RPScreenRecorderDelegate <NSObject>
 @optional
 
@@ -83,7 +106,8 @@
  @param error An NSError describing why recording has stopped in the RPRecordingErrorDomain.
  @param previewViewController If a partial movie is available before it was stopped, an instance of RPPreviewViewController will be returned.
  */
-- (void)screenRecorder:(RPScreenRecorder *)screenRecorder didStopRecordingWithError:(NSError *)error previewViewController:(nullable RPPreviewViewController *)previewViewController;
+- (void)screenRecorder:(RPScreenRecorder *)screenRecorder didStopRecordingWithError:(NSError *)error previewViewController:(nullable RPPreviewViewController *)previewViewController API_DEPRECATED("No longer supported", ios(9.0, 10.0), tvos(10.0,10.0));
+- (void)screenRecorder:(RPScreenRecorder *)screenRecorder didStopRecordingWithPreviewViewController:(nullable RPPreviewViewController *)previewViewController error:(nullable NSError *)error API_AVAILABLE(ios(11.0), tvos(11.0));
 
 /*! @abstract Called when the recorder becomes available or stops being available. Check the screen recorder's availability property to check the current availability state. Possible reasons for the recorder to be unavailable include an in-progress Airplay/TVOut session or unsupported hardware.
  @param screenRecorder The instance of the screen recorder.

```