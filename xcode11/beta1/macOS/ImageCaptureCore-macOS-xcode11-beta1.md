#ImageCaptureCore.framework

``` diff
diff -ruN /tmp/70810-24984/ImageCaptureCore.framework/Headers/ICCameraDevice.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/ImageCaptureCore.framework/Headers/ICCameraDevice.h
--- /tmp/70810-24984/ImageCaptureCore.framework/Headers/ICCameraDevice.h	2019-06-05 16:45:55.000000000 -0700
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/ImageCaptureCore.framework/Headers/ICCameraDevice.h	2019-06-01 13:40:37.000000000 -0700
@@ -3,7 +3,7 @@
 //  ICCameraDevice.h
 //  ImageCaptureCore
 //
-//  Copyright (c) 2008 Apple Inc., all rights reserved.
+//  Copyright (c) 2008-2019 Apple Inc., all rights reserved.
 //
 //  Best viewed with the following settings: Tab width 4, Indent width 2, Wrap lines, Indent wrapped lines by 3, Page guide 128.
 //
@@ -11,410 +11,491 @@
 
 #pragma once
 
-/*!
-    @header ICCameraDevice
-    ICCameraDevice is a concrete subclass of ICDevice class. ICDeviceBrowser creates instances of this class.
-*/
+#import <ImageCaptureCore/ImageCapturePlatform.h>
 
-#import <ImageCaptureCore/ICDevice.h>
 #import <ImageCaptureCore/ICCameraItem.h>
-#import <ImageCaptureCore/ImageCapturePlatform.h>
+#import <ImageCaptureCore/ICDevice.h>
+#import <CoreGraphics/CoreGraphics.h>
+
+@class ICCameraFile;
 
 CF_ASSUME_NONNULL_BEGIN
 
+@protocol ICCameraDeviceDownloadDelegate;
+
 //------------------------------------------------------------------------------------------------------------------------------
 // Constants used to describe capabilities of a camera
 
 /*!
-    @const      ICCameraDeviceCanTakePicture
-    @abstract   ICCameraDeviceCanTakePicture
-    @discussion Indicates that the camera can capture a picture while it is connected, if the client sends a 'requestTakePicture' message to it.
+  @const      ICCameraDeviceCanTakePicture
+  @abstract   ICCameraDeviceCanTakePicture
+  @discussion Indicates that the camera can capture a picture while it is connected, if the client sends a 'requestTakePicture' message to it.
 */
-IMAGECAPTURE_EXTERN NSString* const ICCameraDeviceCanTakePicture;
+IMAGECAPTURE_EXTERN ICDeviceCapability const ICCameraDeviceCanTakePicture IC_AVAILABLE(macos(10.4), ios(13.0));
 
 /*!
-    @const      ICCameraDeviceCanTakePictureUsingShutterReleaseOnCamera
-    @abstract   ICCameraDeviceCanTakePictureUsingShutterReleaseOnCamera
-    @discussion Indicates that the camera can capture a picture while it is connected, if the user presses the shutter release on the camera.
+  @const      ICCameraDeviceCanTakePictureUsingShutterReleaseOnCamera
+  @abstract   ICCameraDeviceCanTakePictureUsingShutterReleaseOnCamera
+  @discussion Indicates that the camera can capture a picture while it is connected, if the user presses the shutter release on the camera.
 */
-IMAGECAPTURE_EXTERN NSString* const ICCameraDeviceCanTakePictureUsingShutterReleaseOnCamera;
+IMAGECAPTURE_EXTERN ICDeviceCapability const ICCameraDeviceCanTakePictureUsingShutterReleaseOnCamera IC_AVAILABLE(macos(10.4), ios(13.0));
 
 /*!
-    @const      ICCameraDeviceCanDeleteOneFile
-    @abstract   ICCameraDeviceCanDeleteOneFile
-    @discussion Indicates that the camera can delete a file at a time while it is connected.
+  @const      ICCameraDeviceCanDeleteOneFile
+  @abstract   ICCameraDeviceCanDeleteOneFile
+  @discussion Indicates that the camera can delete a file at a time while it is connected.
 */
-IMAGECAPTURE_EXTERN NSString* const ICCameraDeviceCanDeleteOneFile;
+IMAGECAPTURE_EXTERN ICDeviceCapability const ICCameraDeviceCanDeleteOneFile IC_AVAILABLE(macos(10.4), ios(13.0));
 
 /*!
-    @const      ICCameraDeviceCanDeleteAllFiles
-    @abstract   ICCameraDeviceCanDeleteAllFiles
-    @discussion Indicates that the camera can delete all files in a single operation while it is connected.
+  @const      ICCameraDeviceCanDeleteAllFiles
+  @abstract   ICCameraDeviceCanDeleteAllFiles
+  @discussion Indicates that the camera can delete all files in a single operation while it is connected.
 */
-IMAGECAPTURE_EXTERN NSString* const ICCameraDeviceCanDeleteAllFiles;
+IMAGECAPTURE_EXTERN ICDeviceCapability const ICCameraDeviceCanDeleteAllFiles IC_AVAILABLE(macos(10.4), ios(13.0));
 
 /*!
-    @const      ICCameraDeviceCanSyncClock
-    @abstract   ICCameraDeviceCanSyncClock
-    @discussion Indicates that the camera can synchronize its date and time with that of the host computer.
+  @const      ICCameraDeviceCanSyncClock
+  @abstract   ICCameraDeviceCanSyncClock
+  @discussion Indicates that the camera can synchronize its date and time with that of the host computer.
 */
-IMAGECAPTURE_EXTERN NSString* const ICCameraDeviceCanSyncClock;
+IMAGECAPTURE_EXTERN ICDeviceCapability const ICCameraDeviceCanSyncClock IC_AVAILABLE(macos(10.4), ios(13.0));
 
 /*!
-    @const      ICCameraDeviceCanReceiveFile
-    @abstract   ICCameraDeviceCanReceiveFile
-    @discussion Indicates that the host can upload files to the camera.
+  @const      ICCameraDeviceCanReceiveFile
+  @abstract   ICCameraDeviceCanReceiveFile
+  @discussion Indicates that the host can upload files to the camera.
 */
-IMAGECAPTURE_EXTERN NSString* const ICCameraDeviceCanReceiveFile;
+IMAGECAPTURE_EXTERN ICDeviceCapability const ICCameraDeviceCanReceiveFile IC_AVAILABLE(macos(10.4), ios(13.0));
 
 /*!
-    @const      ICCameraDeviceCanAcceptPTPCommands
-    @abstract   ICCameraDeviceCanAcceptPTPCommands
-    @discussion Indicates that the camera can accept PTP commands.
+  @const      ICCameraDeviceCanAcceptPTPCommands
+  @abstract   ICCameraDeviceCanAcceptPTPCommands
+  @discussion Indicates that the camera can accept PTP commands.
 */
-IMAGECAPTURE_EXTERN NSString* const ICCameraDeviceCanAcceptPTPCommands;
+IMAGECAPTURE_EXTERN ICDeviceCapability const ICCameraDeviceCanAcceptPTPCommands IC_AVAILABLE(macos(10.4), ios(13.0));
 
-//------------------------------------------------------------------------------------------------------------------------------
-// Allowed keys in the options dictionary used when downloading a file from the camera
+typedef NSString* ICUploadOption NS_TYPED_ENUM IC_AVAILABLE(macos(10.15), ios(13.0));
+
+typedef NSString* ICDeleteResult NS_TYPED_ENUM IC_AVAILABLE(macos(10.15), ios(13.0));
 
 /*!
-    @const      ICDownloadsDirectoryURL
-    @abstract   ICDownloadsDirectoryURL
-    @discussion The value for this key should be an NSURL object referencing a writable directory. The downloaded files will be saved in that directory.
+  @const      ICDeleteSuccessful
+  @abstract   ICDeleteSuccessful
+  @discussion The value for this key should be an NSArray<ICCameraItem*>*
 */
-IMAGECAPTURE_EXTERN NSString* const ICDownloadsDirectoryURL;
+IMAGECAPTURE_EXTERN ICDeleteResult const ICDeleteSuccessful IC_AVAILABLE(macos(10.4), ios(13.0));
 
 /*!
-    @const      ICSaveAsFilename
-    @abstract   ICSaveAsFilename
-    @discussion The value for this key should be an NSString object containing the name to be used for the downloaded file.
+  @const      ICDeleteCanceled
+  @abstract   ICDeleteCanceled
+  @discussion The value for this key should be an NSArray<ICCameraItem*>*
 */
-IMAGECAPTURE_EXTERN NSString* const ICSaveAsFilename;
+IMAGECAPTURE_EXTERN ICDeleteResult const ICDeleteCanceled IC_AVAILABLE(macos(10.4), ios(13.0));
 
 /*!
-    @const      ICSavedFilename
-    @abstract   ICSavedFilename
-    @discussion The value for this key will be an NSString object containing the actual name of the saved file. The options dictionary returned in didDownloadFile:error:options:contextInfo: will have this key.
+  @const      ICDeleteFailed
+  @abstract   ICDeleteFailed
+  @discussion The value for this key should be an NSArray<ICCameraItem*>*
 */
-IMAGECAPTURE_EXTERN NSString* const ICSavedFilename;
+IMAGECAPTURE_EXTERN ICDeleteResult const ICDeleteFailed IC_AVAILABLE(macos(10.4), ios(13.0));
+
+typedef NSString* ICDeleteError NS_TYPED_ENUM IC_AVAILABLE(macos(10.15), ios(13.0));
 
 /*!
-    @const      ICSavedAncillaryFiles
-    @abstract   ICSavedAncillaryFiles
-    @discussion The value for this key will be an NSArray object containing names of files associated with the primary file that is downloaded. The options dictionary returned in didDownloadFile:error:options:contextInfo: may have this key.
+  @const      ICDeleteErrorReadOnly
+  @abstract   ICDeleteErrorReadOnly
+  @discussion The value for this key should be an ICCameraItem*
 */
-IMAGECAPTURE_EXTERN NSString* const ICSavedAncillaryFiles;
+IMAGECAPTURE_EXTERN ICDeleteError const ICDeleteErrorReadOnly IC_AVAILABLE(macos(10.4), ios(13.0));
 
 /*!
-    @const      ICOverwrite
-    @abstract   ICOverwrite
-    @discussion The value for this key should be an NSNumber object representing a boolean value. If this value is YES, the downloaded file will overwrite an existing file with the same name and extension.
+  @const      ICDeleteErrorFileMissing
+  @abstract   ICDeleteErrorFileMissing
+  @discussion The value for this key should be an ICCameraItem*
 */
-IMAGECAPTURE_EXTERN NSString* const ICOverwrite;
+IMAGECAPTURE_EXTERN ICDeleteError const ICDeleteErrorFileMissing IC_AVAILABLE(macos(10.4), ios(13.0));
 
 /*!
-    @const      ICDeleteAfterSuccessfulDownload
-    @abstract   ICDeleteAfterSuccessfulDownload
-    @discussion The value for this key should be an NSNumber object representing a boolean value. If this value is YES, the file will be deleted from the device after it is succcessfully downloaded.
+  @const      ICDeleteErrorDeviceMissing
+  @abstract   ICDeleteErrorDeviceMissing
+  @discussion The value for this key should be an ICCameraItem*
 */
-IMAGECAPTURE_EXTERN NSString* const ICDeleteAfterSuccessfulDownload;
+IMAGECAPTURE_EXTERN ICDeleteError const ICDeleteErrorDeviceMissing IC_AVAILABLE(macos(10.4), ios(13.0));
 
 /*!
-    @const      ICDownloadSidecarFiles
-    @abstract   ICDownloadSidecarFiles
-    @discussion The value for this key should be an NSNumber object representing a boolean value. If this value is YES, all sidecar files will be downloaded along with the media file.
+  @const      ICDeleteErrorDeviceMissing
+  @abstract   ICDeleteErrorDeviceMissing
+  @discussion The value for this key should be an ICCameraItem*
 */
-IMAGECAPTURE_EXTERN NSString* const ICDownloadSidecarFiles;
+IMAGECAPTURE_EXTERN ICDeleteError const ICDeleteErrorCanceled IC_AVAILABLE(macos(10.4), ios(13.0));
 
 //--------------------------------------------------------------------------------------------------------- Forward Declarations
 
-@class ICCameraDevice;
+@protocol ICDeviceDelegate;
 
-//------------------------------------------------------------------------------------------------------- ICCameraDeviceDelegate
+//--------------------------------------------------------------------------------------------------------------- ICCameraDevice
 /*!
-  @protocol ICCameraDeviceDelegate  <ICDeviceDelegate>
-  @abstract A delegate of ICCameraDevice must conform to ICCameraDeviceDelegate protocol.
-  @discussion The ICCameraDeviceDelegate protocol inherits from the ICDeviceDelegate protocol.
+  @class ICCameraDevice
+  @abstract ICCameraDevice is a concrete subclass of ICDevice class. ICDeviceBrowser creates instances of this class.
 */
+IC_AVAILABLE(macos(10.4), ios(13.0))
+@interface ICCameraDevice : ICDevice
 
-@protocol ICCameraDeviceDelegate <ICDeviceDelegate>
+/*!
+  @property contentCatalogPercentCompleted
+  @abstract ￼Indicates the percentage of content cataloging completed on the device. Its value ranges from 0 to 100.
+*/
+@property (nonatomic, readonly) NSUInteger contentCatalogPercentCompleted IC_AVAILABLE(macos(10.14), ios(13.0));
 
 /*!
-  @method cameraDevice:didAddItem:
-  @abstract This message is sent when an object is added to the device.
-  @discussion The object may be an instance of ICCameraFolder or ICCameraFile class.
+  @property contents
+  @abstract ￼Contents of the camera. The structure of the elements in this array will reflect the folder structure of the storage reported by the camera. Each item in this array will correspond to a storage on the camera.
 */
-- (void)cameraDevice:(ICCameraDevice*)camera didAddItem:(ICCameraItem*)item;
+@property (nonatomic, readonly, nullable) NSArray<ICCameraItem*>* contents IC_AVAILABLE(macos(10.4), ios(13.0));
 
 /*!
- @method cameraDevice:didRemoveItem:
- @abstract This message is sent when an object is removed from the device.
- @discussion The object may be an instance of ICCameraFolder or ICCameraFile class.
+  @property mediaFiles
+  @abstract ￼The property mediaFiles represents all image, movie and audio files on the camera. These files are returned as a single array without regard to the folder hierarchy used to store these files on the camera.
+*/
+@property (nonatomic, readonly, nullable) NSArray<ICCameraItem*>* mediaFiles IC_AVAILABLE(macos(10.4), ios(13.0));
+
+/*!
+ @property ejectable
+ @abstract ￼Indicates whether the device can be 'soft' removed or disconnected.
  */
-- (void)cameraDevice:(ICCameraDevice*)camera didRemoveItem:(ICCameraItem*)item;
+@property (nonatomic, readonly, getter=isEjectable) BOOL ejectable IC_AVAILABLE(macos(10.4), ios(13.0));
 
 /*!
- @method cameraDevice:didRenameItems:
- @abstract This message is sent when an object or objects are renamed on the device.
- @discussion The objects may be instances of ICCameraFolder or ICCameraFile class.
+ @property locked
+ @abstract ￼Indicates whether the device is locked.  A locked device does not allow for deletion of any asset.
  */
-- (void)cameraDevice:(ICCameraDevice*)camera didRenameItems:(NSArray<ICCameraItem*>*)items;
+@property (nonatomic, readonly, getter=isLocked) BOOL locked IC_AVAILABLE(macos(10.4), ios(13.0));
 
 /*!
-  @method cameraDevice:didCompleteDeleteFilesWithError:
-  @abstract This message is sent after the camera device completes a delete operation initiated by sending a 'requestDeleteFiles:' message to that device.
-  @discusson This message is sent after the camera device completes a delete operation initiated by sending a 'requestDeleteFiles:' message to that device.
+  @property accessRestrictedAppleDevice
+  @abstract Set to YES if the device is made by Apple and is pass-coded locked and connected to an untrusted host.
 */
-- (void)cameraDevice:(ICCameraDevice*)scanner didCompleteDeleteFilesWithError:(nullable NSError*)error;
+@property (nonatomic, readonly, getter=isAccessRestrictedAppleDevice) BOOL accessRestrictedAppleDevice IC_AVAILABLE(macos(10.4), ios(13.0));
 
 /*!
-  @method cameraDeviceDidChangeCapability:
-  @abstract This message is sent when a capability of a device changes.
-  @discussion Detailed capabilitiy descriptions are provided at the top of this header file.
+  @property iCloudPhotosEnabled
+  @abstract Set to YES if the device is made by Apple and is pass-coded locked and connected to an untrusted host.
 */
-- (void)cameraDeviceDidChangeCapability:(ICCameraDevice*)camera;
+@property (nonatomic, readonly) BOOL iCloudPhotosEnabled IC_AVAILABLE(macos(10.4), ios(13.0));
 
 /*!
-  @method cameraDevice:didReceiveThumbnailForItem:
-  @abstract This message is sent when the thumbnail requested for an item on a device is available.
+  @property mountPoint
+  @abstract Filesystem mount point for a device with transportType of ICTransportTypeMassStorage. This will be NULL for all other devices.
 */
-- (void)cameraDevice:(ICCameraDevice*)camera didReceiveThumbnailForItem:(ICCameraItem*)item;
+@property (nonatomic, readonly, nullable) NSString* mountPoint IC_AVAILABLE(macos(10.4));
 
 /*!
-  @method cameraDevice:didReceiveMetadataForItem:
-  @abstract This message is sent when the metadata requested for an item on a device is available.
+  @property tetheredCaptureEnabled
+  @abstract This property is set to YES when tethered capture is enabled on the device.
+  @discussion Use 'requestEnableTethering' and 'requestDisableTethering' to enable or disable tethered capture on the device.
 */
-- (void)cameraDevice:(ICCameraDevice*)camera didReceiveMetadataForItem:(ICCameraItem*)item;
+@property (nonatomic, readonly) BOOL tetheredCaptureEnabled IC_AVAILABLE(macos(10.4));
 
 /*!
-  @method cameraDevice:didReceivePTPEvent:
-  @abstract This message is sent to the delegate to convey a PTP event.
+  @method filesOfType:
+  @abstract This method returns an array of files on the camera of type fileType.
+  @discussion The fileType string is one of the following Uniform Type Identifier strings: kUTTypeImage, kUTTypeMovie, kUTTypeAudio, or kUTTypeData.
 */
-- (void)cameraDevice:(ICCameraDevice*)camera didReceivePTPEvent:(NSData*)eventData;
+- (nullable NSArray<NSString*>*)filesOfType:(NSString*)fileUTType IC_AVAILABLE(macos(10.4), ios(13.0));
 
 /*!
-  @method deviceDidBecomeReadyWithCompleteContentCatalog:
-  @abstract This message is sent when the camera device is done enumerating its content and is ready to receive requests.
-  @discussion A session must be opened on the device in order to enumerate its content and make it ready to receive requests.
+  @method requestSyncClock
+  @abstract Synchronize camera's clock with the computer's clock. You should send this request only if the camera has the 'ICCameraDeviceCanSyncClock' capability.
 */
-- (void)deviceDidBecomeReadyWithCompleteContentCatalog:(ICDevice*)device;
+- (void)requestSyncClock;
 
-@optional
+/*!
+  @method requestDeleteFiles
+  @abstract Deletes files.
+*/
+- (void)requestDeleteFiles:(NSArray<ICCameraItem*>*)files IC_AVAILABLE(macos(10.4), ios(13.0));
 
 /*!
- @method cameraDevice:didAddItems:
- @abstract This message is sent when an object or objects are added to the device.  Instead of
- receiving one message per object, an NSArray of objects is sent.
- @discussion The objects may be instances of ICCameraFolder or ICCameraFile class.
+  @method requestDeleteFiles:deleteFailed:completion
+  @abstract Allows for deletion of an array of ICCameraItem objects, with the added ability to catch delete failures using the
+  'deleteFailed' block, and a completion block that will return the overall state of the request.
+ 
+ The deleteFailed block will return:
+       - NSDictionary<ICDeleteError, ICCameraItem*>*
+ 
+ The completion block will return:
+   — error:
+       - nil if successful
+       - NSError* with an code set to ICReturnDeleteFilesFailed if any file failed.
+ 
+   - result: NSDictionary<ICDeleteResult, NSArray<ICCameraItem*>*>* result
+       - ICDeleteSuccessful: NSArray<ICCameraItem*>* success
+       - ICDeleteFailed: NSArray<ICCameraItem*>* failed
  */
-- (void)cameraDevice:(ICCameraDevice*)camera didAddItems:(NSArray<ICCameraItem*>*)items;
+- (NSProgress*)requestDeleteFiles:(NSArray<ICCameraItem*>*)files
+              deleteFailed:(void (^)(NSDictionary<ICDeleteError, ICCameraItem*>*))deleteFailed
+                completion:(void (^)(NSDictionary<ICDeleteResult, NSArray<ICCameraItem*>*>* result, NSError* _Nullable error))completion IC_AVAILABLE(macos(10.15), ios(13.0));
+
+/*!
+  @method requestDownloadFile:options:downloadDelegate:didDownloadSelector:contextInfo:
+  @abstract Download a file from the camera. Please refer to the top of this header for information about the options.
+ @discussion The downloadDelegate passed must not be nil. When this request is completed, the didDownloadSelector of the downloadDelegate object is called.The didDownloadSelector should have the same signature as: - (void)didDownloadFile:(ICCameraFile*)file error:(NSError*)error options:(NSDictionary*)options contextInfo:(void*)contextInfo. The content of error returned should be examined to determine if the request completed successfully.
+*/
+- (void)requestDownloadFile:(ICCameraFile*)file
+                    options:(NSDictionary<ICDownloadOption, id>*)options
+           downloadDelegate:(id<ICCameraDeviceDownloadDelegate>)downloadDelegate
+        didDownloadSelector:(SEL)selector
+                contextInfo:(void*)contextInfo IC_AVAILABLE(macos(10.4), ios(13.0));
 
 /*!
- @method cameraDevice:didRemoveItems:
- @abstract This message is sent when an object or objects are removed from the device.
- @discussion The objects may be instances of ICCameraFolder or ICCameraFile class. This method supercedes 'cameraDevice:didRemoveItem:' method described above.
+  @method cancelDownload
+  @abstract Cancels the current download operation.
+*/
+- (void)cancelDownload IC_AVAILABLE(macos(10.4));
+
+/*!
+ @property timeOffset
+ @abstract Indicates the time offset, in seconds, between the camera's clock and the computer's clock￼. This value is positive if the camera's clock is ahead of the computer's clock. This property should be ignored if the camera's capabilities property does not contain ICCameraDeviceCanSyncClock.
  */
-- (void)cameraDevice:(ICCameraDevice*)camera didRemoveItems:(NSArray<ICCameraItem*>*)items;
+@property (readonly) NSTimeInterval timeOffset IC_AVAILABLE(macos(10.4));
 
 /*!
- @method cameraDevice:shouldGetThumbnailOfItem:
- @abstract This message is sent when the camera device is about to execute queued requests for the thumbnail of a specific item.
- If the request is no longer wanted, eg: the item is no longer displayed on the screen, the client can return NO and abort sending
- a request down to the camera device, speeding up the exection queue.
+ @property batteryLevelAvailable
+ @abstract Indicates if the device has reported battery charge level￼.
  */
-- (BOOL)cameraDevice:(ICCameraDevice*)cameraDevice shouldGetThumbnailOfItem:(ICCameraItem*)item;
+@property (readonly) BOOL batteryLevelAvailable IC_AVAILABLE(macos(10.4));
 
 /*!
- @abstract This message is sent when the camera device is about to execute queued requests for the metadata of a specific item.
- If the request is no longer wanted, eg: the item is no longer displayed on the screen, the client can return NO and abort sending
- a request down to the camera device, speeding up the execution queue.
+ @property batteryLevel
+ @abstract ￼Indicates the battery charge level. Its value ranges from 0 to 100.
  */
-- (BOOL)cameraDevice:(ICCameraDevice*)cameraDevice shouldGetMetadataOfItem:(ICCameraItem*)item;
+@property (readonly) NSUInteger batteryLevel IC_AVAILABLE(macos(10.4));
 
-@end
+/*!
+ @method cancelDelete
+ @abstract Cancels the current delete operation started by sending a 'requestDeleteFiles:'.
+ */
+- (void)cancelDelete IC_AVAILABLE(macos(10.4)) IC_UNAVAILABLE(ios);
 
-//----------------------------------------------------------------------------------------------- ICCameraDeviceDownloadDelegate
 /*!
-  @protocol ICCameraDeviceDownloadDelegate <NSObject>
-  @abstract The object passed in as 'downloadDelegate' in the 'requestDownloadFile:options:downloadDelegate:didDownloadSelector:contextInfo:' message must conform to ICCameraDeviceDownloadDelegate protocol.
-*/
+ @method requestEnableTethering
+ @abstract Send this message to enable tethered capture on the camera device if the camera has the 'ICCameraDeviceCanTakePicture' capability.
+ */
+- (void)requestEnableTethering IC_AVAILABLE(macos(10.4)) IC_UNAVAILABLE(ios);
 
-@protocol ICCameraDeviceDownloadDelegate <NSObject>
+/*!
+ @method requestDisableTethering
+ @abstract Send this message to disable tethered capture on the camera device if the camera has the 'ICCameraDeviceCanTakePicture' capability and if your process has already sent a 'requestEnableTethering' to it.
+ */
+- (void)requestDisableTethering IC_AVAILABLE(macos(10.4)) IC_UNAVAILABLE(ios);
 
-@optional
+/*!
+ @method requestTakePicture
+ @abstract Capture a new image using the camera, the camera capabilities include 'ICCameraDeviceCanTakePicture'.
+ @discussion You MUST send 'requestEnableTethering' message to the camera before sending 'requestTakePicture' message.
+ */
+- (void)requestTakePicture IC_AVAILABLE(macos(10.4)) IC_UNAVAILABLE(ios);
 
 /*!
-  @method didDownloadFile:error:options:contextInfo:
-  @abstract This message is sent to the delegate when the requested download operation is complete.
+  @method requestUploadFile:options:uploadDelegate:didUploadSelector:contextInfo:
+  @abstract Upload a file at fileURL to the camera. The options dictionary is not used in this version.
+  @discussion The uploadDelegate passed must not be nil. When this request is completed, the didUploadSelector of the uploadDelegate object is called. The didUploadSelector should have the same signature as: - (void)didUploadFile:(NSURL*)fileURL error:(NSError*)error contextInfo:(void*)contextInfo. The content of error returned should be examined to determine if the request completed successfully.
 */
-- (void)didDownloadFile:(ICCameraFile*)file error:(nullable NSError*)error options:(nullable NSDictionary<NSString*, id>*)options contextInfo:(nullable void*)contextInfo;
+- (void)requestUploadFile:(NSURL*)fileURL
+                  options:(NSDictionary<ICUploadOption, id>*)options
+           uploadDelegate:(id)uploadDelegate
+        didUploadSelector:(SEL)selector
+              contextInfo:(void*)contextInfo IC_AVAILABLE(macos(10.4)) IC_UNAVAILABLE(ios);
 
 /*!
-  @method didReceiveDownloadProgressForFile:downloadedBytes:maxBytes:
-  @abstract This message is sent to the delegate to provide status of the download operation.
+  @method requestReadDataFromFile:atOffset:length:readDelegate:didReadDataSelector:contextInfo:
+  @abstract This method asynchronously reads data of a specified length from a specified offset.
+  @discussion The readDelegate passed must not be nil. When this request is completed, the didReadDataSelector of the readDelegate object is called. The didReadDataSelector should have the same signature as: - (void)didReadData:(NSData*)data fromFile:(ICCameraFile*)file error:(NSError*)error contextInfo:(void*)contextInfo. The content of error returned should be examined to determine if the request completed successfully.
 */
+- (void)requestReadDataFromFile:(ICCameraFile*)file
+                       atOffset:(off_t)offset
+                         length:(off_t)length
+                   readDelegate:(id)readDelegate
+            didReadDataSelector:(SEL)selector
+                    contextInfo:(void*)contextInfo IC_AVAILABLE(macos(10.4)) IC_UNAVAILABLE(ios);
 
-- (void)didReceiveDownloadProgressForFile:(ICCameraFile*)file downloadedBytes:(off_t)downloadedBytes maxBytes:(off_t)maxBytes;
+/*!
+  @method requestSendPTPCommand:outData:sendCommandDelegate:sendCommandDelegate:contextInfo:
+  @abstract This method asynchronously sends a PTP command to a camera.
+  @discussion This should be sent only if the 'capabilities' property contains 'ICCameraDeviceCanAcceptPTPCommands'. All PTP cameras have this capability. The response to this command will be delivered using didSendCommandSelector of sendCommandDelegate. The didSendCommandSelector should have the same signature as: - (void)didSendPTPCommand:(NSData*)command inData:(NSData*)data response:(NSData*)response error:(NSError*)error contextInfo:(void*)contextInfo. The content of error returned should be examined to determine if the request completed successfully.
+*/
+- (void)requestSendPTPCommand:(NSData*)command
+                      outData:(NSData*)data
+          sendCommandDelegate:(id)sendCommandDelegate
+       didSendCommandSelector:(SEL)selector
+                  contextInfo:(void*)contextInfo IC_AVAILABLE(macos(10.4)) IC_UNAVAILABLE(ios);
 
 @end
 
-//--------------------------------------------------------------------------------------------------------------- ICCameraDevice
+//------------------------------------------------------------------------------------------------------- ICCameraDeviceDelegate
 /*!
-    @class ICCameraDevice
-    @abstract ICCameraDevice is a concrete subclass of ICDevice class. ICDeviceBrowser creates instances of this class.
+  @protocol ICCameraDeviceDelegate  <ICDeviceDelegate>
+  @abstract A delegate of ICCameraDevice must conform to ICCameraDeviceDelegate protocol.
+  @discussion The ICCameraDeviceDelegate protocol inherits from the ICDeviceDelegate protocol.
 */
-IMAGECAPTURE_CLASS_AVAILABLE( 10_4, NA )
-@interface ICCameraDevice : ICDevice
-{
-@private
-    id _cameraProperties;
-}
+@protocol ICCameraDeviceDelegate <ICDeviceDelegate>
 
 /*!
-    @property batteryLevelAvailable
-    @abstract Indicates if the device has reported battery charge level￼.
-
+  @method cameraDevice:didAddItems:
+  @abstract This message is sent when objects are added to the device.
+  @discussion The objects in items are instances ICCameraFile class.
 */
-@property (readonly) BOOL batteryLevelAvailable;
-
+- (void)cameraDevice:(ICCameraDevice*)camera didAddItems:(NSArray<ICCameraItem*>*)items IC_AVAILABLE(macos(10.4), ios(13.0));
 /*!
-    @property batteryLevel
-    @abstract ￼Indicates the battery charge level. Its value ranges from 0 to 100.
-
+  @method cameraDevice:didRemoveItems:
+  @abstract This message is sent when objects are removed from the device.
+  @discussion The objects in items are instances ICCameraFile class.
 */
-@property (readonly) NSUInteger batteryLevel;
+- (void)cameraDevice:(ICCameraDevice*)camera didRemoveItems:(NSArray<ICCameraItem*>*)items IC_AVAILABLE(macos(10.4), ios(13.0));
 
 /*!
-    @property contentCatalogPercentCompleted
-    @abstract ￼Indicates the percentage of content cataloging completed on the device. Its value ranges from 0 to 100.
-
+  @method cameraDevice:didReceiveThumbnail:forItem:error:
+  @abstract This message is sent when the thumbnail requested for an item on a device is available.
 */
-@property (readonly) NSUInteger contentCatalogPercentCompleted;
+- (void)cameraDevice:(ICCameraDevice*)camera
+    didReceiveThumbnail:(nullable CGImageRef)thumbnail
+                forItem:(ICCameraItem*)item
+                  error:(nullable NSError*)error IC_AVAILABLE(macos(10.15), ios(13.0));
 
 /*!
-    @property contents
-    @abstract ￼Contents of the camera. The structure of the elements in this array will reflect the folder structure of the storage reported by the camera. Each item in this array will correspond to a storage on the camera.
-
-*/
-@property (readonly, nullable) NSArray<ICCameraItem*>* contents;
+ @method cameraDevice:didReceiveMetadata:forItem:error:
+ @abstract This message is sent when the metadata requested for an item on a device is available.
+ */
+- (void)cameraDevice:(ICCameraDevice*)camera
+    didReceiveMetadata:(nullable NSDictionary*)metadata
+               forItem:(ICCameraItem*)item
+                 error:(nullable NSError*)error IC_AVAILABLE(macos(10.15), ios(13.0));
 
 /*!
-    @property mediaFiles
-    @abstract ￼The property mediaFiles represents all image, movie and audio files on the camera. These files are returned as a single array without regard to the folder hierarchy used to store these files on the camera.
+ @method cameraDevice:didRenameItems:
+ @abstract This message is sent when an object or objects are renamed on the device.
+ @discussion The objects may be instances of ICCameraFolder or ICCameraFile class.
+ */
+- (void)cameraDevice:(ICCameraDevice*)camera didRenameItems:(NSArray<ICCameraItem*>*)items IC_AVAILABLE(macos(10.4), ios(13.0));
 
+/*!
+  @method cameraDeviceDidChangeCapability:
+  @abstract This message is sent when a capability of a device changes.
+  @discussion Detailed capabilitiy descriptions are provided at the top of this header file.
 */
-@property (readonly, nullable) NSArray<ICCameraItem*>* mediaFiles;
+- (void)cameraDeviceDidChangeCapability:(ICCameraDevice*)camera IC_AVAILABLE(macos(10.4), ios(13.0));
 
 /*!
-    @property timeOffset
-    @abstract Indicates the time offset, in seconds, between the camera's clock and the computer's clock￼. This value is positive if the camera's clock is ahead of the computer's clock. This property should be ignored if the camera's capabilities property does not contain ICCameraDeviceCanSyncClock.
-
+  @method cameraDevice:didReceivePTPEvent:
+  @abstract This message is sent to the delegate to convey a PTP event.
 */
-@property (readonly) NSTimeInterval timeOffset;
+- (void)cameraDevice:(ICCameraDevice*)camera didReceivePTPEvent:(NSData*)eventData IC_AVAILABLE(macos(10.4));
 
 /*!
-    @property isAccessRestrictedAppleDevice
-    @abstract Set to YES if the device is made by Apple and is pass-coded locked and connected to an untrusted host.
-
+  @method deviceDidBecomeReadyWithCompleteContentCatalog:
+  @abstract This message is sent when the camera device is done enumerating its content and is ready to receive requests.
+  @discussion A session must be opened on the device in order to enumerate its content and make it ready to receive requests.
 */
-@property (readonly) BOOL isAccessRestrictedAppleDevice;
+- (void)deviceDidBecomeReadyWithCompleteContentCatalog:(ICCameraDevice*)device IC_AVAILABLE(macos(10.4), ios(13.0));
 
 /*!
-    @property mountPoint
-    @abstract Filesystem mount point for a device with transportType of ICTransportTypeMassStorage. This will be NULL for all other devices.
-
-*/
-@property (readonly, nullable) NSString* mountPoint;
+ @method deviceDidRemoveAccessRestriction:
+ @abstract This message is sent when an Apple device has been unlocked, paired to the host, and media is available.
+ */
+- (void)cameraDeviceDidRemoveAccessRestriction:(ICDevice*)device;
 
 /*!
-    @property tetheredCaptureEnabled
-    @abstract This property is set to YES when tethered capture is enabled on the device.
-    @discussion Use 'requestEnableTethering' and 'requestDisableTethering' to enable or disable tethered capture on the device.
+ @method deviceDidEnableAccessRestriction:
+ @abstract This message is sent when an Apple device has been locked, and media is unavailable until the restriction
+ has been removed.
+ */
+- (void)cameraDeviceDidEnableAccessRestriction:(ICDevice*)device;
 
-*/
-@property (readonly) BOOL tetheredCaptureEnabled;
+@optional
 
 /*!
-  @method filesOfType:
-  @abstract This method returns an array of files on the camera of type fileType.
-  @discussion The fileType string is one of the following Uniform Type Identifier strings: kUTTypeImage, kUTTypeMovie, kUTTypeAudio, or kUTTypeData.
-*/
-- (nullable NSArray<NSString*>*)filesOfType:(NSString*)fileUTType;
+ @method cameraDevice:shouldGetThumbnailOfItem:
+ @abstract This message is sent when the camera device is about to execute queued requests for the thumbnail of a specific item.
+ If the request is no longer wanted, eg: the item is no longer displayed on the screen, the client can return NO and abort sending
+ a request down to the camera device, speeding up the exection queue.
+ */
+- (BOOL)cameraDevice:(ICCameraDevice*)cameraDevice shouldGetThumbnailOfItem:(ICCameraItem*)item IC_AVAILABLE(macos(10.4), ios(13.0));
 
 /*!
-  @method requestSyncClock
-  @abstract Synchronize camera's clock with the computer's clock. You should send this request only if the camera has the 'ICCameraDeviceCanSyncClock' capability.
-*/
-- (void)requestSyncClock;
+ @abstract This message is sent when the camera device is about to execute queued requests for the metadata of a specific item.
+ If the request is no longer wanted, eg: the item is no longer displayed on the screen, the client can return NO and abort sending
+ a request down to the camera device, speeding up the execution queue.
+ */
+- (BOOL)cameraDevice:(ICCameraDevice*)cameraDevice shouldGetMetadataOfItem:(ICCameraItem*)item IC_AVAILABLE(macos(10.4), ios(13.0));
 
 /*!
-  @method requestEnableTethering
-  @abstract Send this message to enable tethered capture on the camera device if the camera has the 'ICCameraDeviceCanTakePicture' capability.
+  @method cameraDevice:didCompleteDeleteFilesWithError:
+  @abstract This message is sent after the camera device completes a delete operation initiated by sending a 'requestDeleteFiles:' message to that device.
+  @discusson This message is sent after the camera device completes a delete operation initiated by sending a 'requestDeleteFiles:' message to that device.
 */
-- (void)requestEnableTethering;
+- (void)cameraDevice:(ICCameraDevice*)camera didCompleteDeleteFilesWithError:(nullable NSError*)error IC_AVAILABLE(macos(10.4), ios(13.0));
 
-/*!
-  @method requestDisableTethering
-  @abstract Send this message to disable tethered capture on the camera device if the camera has the 'ICCameraDeviceCanTakePicture' capability and if your process has already sent a 'requestEnableTethering' to it.
-*/
-- (void)requestDisableTethering;
+#pragma mark - Deprecated
 
 /*!
-  @method requestTakePicture
-  @abstract Capture a new image using the camera, the camera capabilities include 'ICCameraDeviceCanTakePicture'.
-  @discussion You MUST send 'requestEnableTethering' message to the camera before sending 'requestTakePicture' message.
+  @method cameraDevice:didAddItem:
+  @abstract This message is sent when an object is added to the device.
+  @discussion The object may be an instance of ICCameraFolder or ICCameraFile class.
 */
-- (void)requestTakePicture;
+- (void)cameraDevice:(ICCameraDevice*)camera
+          didAddItem:(ICCameraItem*)item IC_DEPRECATED_WITH_REPLACEMENT("Implement cameraDevice:didAddItems:", macos(10.4, 10.15));
 
 /*!
-  @method requestDeleteFiles
-  @abstract Deletes files.
-*/
-- (void)requestDeleteFiles:(NSArray<ICCameraItem*>*)files;
+ @method cameraDevice:didRemoveItem:
+ @abstract This message is sent when an object is removed from the device.
+ @discussion The object may be an instance of ICCameraFolder or ICCameraFile class.
+ */
+- (void)cameraDevice:(ICCameraDevice*)camera
+       didRemoveItem:(ICCameraItem*)item IC_DEPRECATED_WITH_REPLACEMENT("Implement cameraDevice:didRemoveItems:", macos(10.4, 10.15));
 
 /*!
-  @method cancelDelete
-  @abstract Cancels the current delete operation started by sending a 'requestDeleteFiles:'.
+  @method cameraDevice:didReceiveThumbnailForItem:
+  @abstract This message is sent when the thumbnail requested for an item on a device is available.
 */
-- (void)cancelDelete;
+- (void)cameraDevice:(ICCameraDevice*)camera
+    didReceiveThumbnailForItem:(ICCameraItem*)item
+    IC_DEPRECATED_WITH_REPLACEMENT("Implement cameraDevice:didReceiveThumbnail:forItem:error:", macos(10.4, 10.15));
 
 /*!
-  @method requestDownloadFile:options:downloadDelegate:didDownloadSelector:contextInfo:
-  @abstract Download a file from the camera. Please refer to the top of this header for information about the options.
-  @discussion The downloadDelegate passed must not be nil. When this request is completed, the didDownloadSelector of the downloadDelegate object is called.The didDownloadSelector should have the same signature as: - (void)didDownloadFile:(ICCameraFile*)file error:(NSError*)error options:(NSDictionary*)options contextInfo:(void*)contextInfo. The content of error returned should be examined to determine if the request completed successfully. Please see discussion above for 'ICCameraDeviceDownloadDelegate' protocol for more information.
+  @method cameraDevice:didReceiveMetadataForItem:
+  @abstract This message is sent when the metadata requested for an item on a device is available.
 */
-- (void)requestDownloadFile:(ICCameraFile*)file options:(nullable NSDictionary<NSString*, id>*)options downloadDelegate:(id<ICCameraDeviceDownloadDelegate>)downloadDelegate didDownloadSelector:(SEL)selector contextInfo:(nullable void*)contextInfo;
+- (void)cameraDevice:(ICCameraDevice*)camera
+    didReceiveMetadataForItem:(ICCameraItem*)item
+    IC_DEPRECATED_WITH_REPLACEMENT("Implement cameraDevice:didReceiveMetadata:forItem:error:", macos(10.4, 10.15));
 
-/*!
-  @method cancelDownload
-  @abstract Cancels the current download operation.
-*/
-- (void)cancelDownload;
+@end
 
 /*!
-  @method requestUploadFile:options:uploadDelegate:didUploadSelector:contextInfo:
-  @abstract Upload a file at fileURL to the camera. The options dictionary is not used in this version.
-  @discussion The uploadDelegate passed must not be nil. When this request is completed, the didUploadSelector of the uploadDelegate object is called. The didUploadSelector should have the same signature as: - (void)didUploadFile:(NSURL*)fileURL error:(NSError*)error contextInfo:(void*)contextInfo. The content of error returned should be examined to determine if the request completed successfully.
+  @protocol ICCameraDeviceDownloadDelegate <NSObject>
+  @abstract The object passed in as 'downloadDelegate' in the 'requestDownloadFile:options:downloadDelegate:didDownloadSelector:contextInfo:' message must conform to ICCameraDeviceDownloadDelegate protocol.
 */
-- (void)requestUploadFile:(NSURL*)fileURL options:(nullable NSDictionary<NSString*, id>*)options uploadDelegate:(id)uploadDelegate didUploadSelector:(SEL)selector contextInfo:(nullable void*)contextInfo;
+@protocol ICCameraDeviceDownloadDelegate <NSObject>
+
+@optional
 
 /*!
-  @method requestReadDataFromFile:atOffset:length:readDelegate:didReadDataSelector:contextInfo:
-  @abstract This method asynchronously reads data of a specified length from a specified offset.
-  @discussion The readDelegate passed must not be nil. When this request is completed, the didReadDataSelector of the readDelegate object is called. The didReadDataSelector should have the same signature as: - (void)didReadData:(NSData*)data fromFile:(ICCameraFile*)file error:(NSError*)error contextInfo:(void*)contextInfo. The content of error returned should be examined to determine if the request completed successfully.
+  @method didDownloadFile:error:options:contextInfo:
+  @abstract This message is sent to the delegate when the requested download operation is complete.
 */
-- (void)requestReadDataFromFile:(ICCameraFile*)file atOffset:(off_t)offset length:(off_t)length readDelegate:(id)readDelegate didReadDataSelector:(SEL)selector contextInfo:(nullable void*)contextInfo;
+- (void)didDownloadFile:(ICCameraFile*)file
+                  error:(nullable NSError*)error
+                options:(NSDictionary<NSString*, id>*)options
+            contextInfo:(void*)contextInfo IC_AVAILABLE(macos(10.4));
 
 /*!
-  @method requestSendPTPCommand:outData:sendCommandDelegate:sendCommandDelegate:contextInfo:
-  @abstract This method asynchronously sends a PTP command to a camera.
-  @discussion This should be sent only if the 'capabilities' property contains 'ICCameraDeviceCanAcceptPTPCommands'. All PTP cameras have this capability. The response to this command will be delivered using didSendCommandSelector of sendCommandDelegate. The didSendCommandSelector should have the same signature as: - (void)didSendPTPCommand:(NSData*)command inData:(NSData*)data response:(NSData*)response error:(NSError*)error contextInfo:(void*)contextInfo. The content of error returned should be examined to determine if the request completed successfully.
+  @method didReceiveDownloadProgressForFile:downloadedBytes:maxBytes:
+  @abstract This message is sent to the delegate to provide status of the download operation.
 */
-- (void)requestSendPTPCommand:(NSData*)command outData:(NSData*)data sendCommandDelegate:(id)sendCommandDelegate didSendCommandSelector:(SEL)selector contextInfo:(nullable void*)contextInfo;
-
-CF_ASSUME_NONNULL_END
+- (void)didReceiveDownloadProgressForFile:(ICCameraFile*)file downloadedBytes:(off_t)downloadedBytes maxBytes:(off_t)maxBytes IC_AVAILABLE(macos(10.4), ios(13.0));
 
 @end
 
-//------------------------------------------------------------------------------------------------------------------------------
+NS_ASSUME_NONNULL_END
 
diff -ruN /tmp/70810-24984/ImageCaptureCore.framework/Headers/ICCameraFile.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/ImageCaptureCore.framework/Headers/ICCameraFile.h
--- /tmp/70810-24984/ImageCaptureCore.framework/Headers/ICCameraFile.h	1969-12-31 16:00:00.000000000 -0800
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/ImageCaptureCore.framework/Headers/ICCameraFile.h	2019-06-01 22:40:26.000000000 -0700
@@ -0,0 +1,228 @@
+//------------------------------------------------------------------------------------------------------------------------------
+//
+//  ICCameraFile.h
+//  ImageCaptureCore
+//
+//  Copyright (c) 2008-2019 Apple Inc., all rights reserved.
+//
+//  Best viewed with the following settings: Tab width 4, Indent width 2, Wrap lines, Indent wrapped lines by 3, Page guide 128.
+//
+//------------------------------------------------------------------------------------------------------------------------------
+
+#pragma once
+
+#import <ImageCaptureCore/ICCameraItem.h>
+
+CF_ASSUME_NONNULL_BEGIN
+
+//----------------------------------------------------------------------------------------------------------------- ICCameraFile
+/*!
+ @class ICCameraFile
+ @abstract This class represents a file on an ICCameraDevice object.
+ */
+IC_AVAILABLE(macos(10.4), ios(13.0))
+@interface ICCameraFile : ICCameraItem {
+}
+
+/*!
+ @property width
+ @abstract Width of an image or movie frame.
+ */
+@property (nonatomic, readonly) NSInteger width IC_AVAILABLE(macos(10.4), ios(13.0));
+
+/*!
+ @property height
+ @abstract Height of an image or movie frame.
+ */
+@property (nonatomic, readonly) NSInteger height IC_AVAILABLE(macos(10.4), ios(13.0));
+
+/*!
+ @property originalFilename
+ @abstract Original filename on disk
+ */
+@property (nonatomic, readonly, nullable) NSString* originalFilename IC_AVAILABLE(macos(10.4), ios(13.0));
+
+/*!
+ @property createdFilename
+ @abstract Created filename
+ */
+@property (nonatomic, readonly, nullable) NSString* createdFilename IC_AVAILABLE(macos(10.4), ios(13.0));
+
+/*!
+ @property fileSize
+ @abstract ￼Size of file in bytes.
+ */
+@property (nonatomic, readonly) off_t fileSize IC_AVAILABLE(macos(10.4), ios(13.0));
+
+/*!
+ @property orientation
+ @abstract ￼Desired orientation of image to use when it is downloaded.
+ @discussion This property is set to ICEXIFOrientation1 initially. If the format of this file supports EXIF orientation tag, then this property will be updated to match the value of that tag, when the thumbnail or metadata for this file is received.
+ */
+@property (nonatomic, readwrite) ICEXIFOrientationType orientation IC_AVAILABLE(macos(10.4), ios(13.0));
+
+/*!
+ @property duration
+ @abstract ￼Duration of audio/video file in seconds.
+ */
+@property (nonatomic, readonly) double duration IC_AVAILABLE(macos(10.4), ios(13.0));
+
+/*!
+ @property highFramerate
+ @abstract True if file is a slo-mo or high framerate video file, nil otherwise.
+ */
+@property (nonatomic, readonly) BOOL highFramerate IC_AVAILABLE(macos(10.4), ios(13.0));
+
+/*!
+ @property timeLapse
+ @abstract True if file is a time-lapse video file, nil otherwise.
+ */
+@property (nonatomic, readonly) BOOL timeLapse IC_AVAILABLE(macos(10.4), ios(13.0));
+
+/*!
+ @property firstPicked
+ @abstract True if file is a firstPicked nil otherwise.
+ */
+@property (nonatomic, readonly) BOOL firstPicked IC_AVAILABLE(macos(10.4), ios(13.0));
+
+/*!
+ @property originatingAssetID
+ @abstract originatingAssetID of file if present, nil if not a HEIF or HVEC.
+ */
+@property (nonatomic, readonly, nullable) NSString* originatingAssetID IC_AVAILABLE(macos(10.4), ios(13.0));
+
+/*!
+ @property groupUUID
+ @abstract groupUUID of file if present, nil if file has no groupUUID.
+ */
+@property (nonatomic, readonly, nullable) NSString* groupUUID IC_AVAILABLE(macos(10.4), ios(13.0));
+
+/*!
+ @property gpsString
+ @abstract GPS String in standard format.
+ */
+@property (nonatomic, readonly, nullable) NSString* gpsString IC_AVAILABLE(macos(10.4), ios(13.0));
+
+/*!
+ @property relatedUUID
+ @abstract Internal related UUID for dbg/aae/etc.
+ */
+@property (nonatomic, readonly, nullable) NSString* relatedUUID IC_AVAILABLE(macos(10.4), ios(13.0));
+
+/*!
+ @property burstUUID
+ @abstract burstUUID of file if present, nil if not in a burst.
+ */
+@property (nonatomic, readonly, nullable) NSString* burstUUID IC_AVAILABLE(macos(10.4), ios(13.0));
+
+/*!
+ @property burstFavorite
+ @abstract True if burst favorite, ignored if not in a burst or not a burst favorite.
+ */
+@property (nonatomic, readonly) BOOL burstFavorite IC_AVAILABLE(macos(10.4), ios(13.0));
+
+/*!
+ @property burstPicked
+ @abstract True if burst user picked, ignored if not in a burst or not a burst user picked.
+ */
+@property (nonatomic, readonly) BOOL burstPicked IC_AVAILABLE(macos(10.4), ios(13.0));
+
+/*!
+ @property sidecarFiles
+ @abstract This property is NULL if there are no sidecar files associated with this file. Otherwise it is an array of
+ ICCameraFile instances of sidecar files associated with this file. An example of a sidecar file is a file with the same base
+ name as this file and having an extension XMP.
+ */
+@property (nonatomic, readonly, nullable) NSArray<ICCameraItem*>* sidecarFiles IC_AVAILABLE(macos(10.4), ios(13.0));
+
+/*!
+ @property pairedRawImage
+ @abstract A single item subset of the sidecarFiles array, which contains the logical RAW compliment of a JPG or other
+ format image.
+ */
+@property (nonatomic, readonly, nullable) ICCameraFile* pairedRawImage IC_AVAILABLE(macos(10.4), ios(13.0));
+
+/*!
+ @property fileCreationDate
+ @abstract Properties will either represent the actual file creation
+ date, or nil.
+ */
+@property (nonatomic, readonly, nullable) NSDate* fileCreationDate IC_AVAILABLE(macos(10.4), ios(13.0));
+
+/*!
+ @property fileModificationDate
+ @abstract Properties will either represent the actual file modification
+ date, or nil.
+ */
+@property (nonatomic, readonly, nullable) NSDate* fileModificationDate IC_AVAILABLE(macos(10.4), ios(13.0));
+
+/*!
+ @property exifCreationDate
+ @abstract Properties will either represent the exif creation
+ date, or nil.
+ */
+@property (nonatomic, readonly, nullable) NSDate* exifCreationDate IC_AVAILABLE(macos(10.4), ios(13.0));
+
+/*!
+ @property exifModificationDate
+ @abstract Properties will either represent the exif modification
+ date, or nil.
+ */
+@property (nonatomic, readonly, nullable) NSDate* exifModificationDate IC_AVAILABLE(macos(10.4), ios(13.0));
+
+#pragma mark - Block API
+
+/*!
+ @method requestThumbnailDataWithOptions:completion
+ @abstract ￼Perform a thumbnail request and execute the block callback in place of the delegate.
+ @param options: Options dictionary
+ 
+ - 'kCGImageSourceThumbnailMaxPixelSize' - Request a width different from the embedded EXIF thumbnail
+ 
+ @param completion: Completion block called with an NSData* object representing the JPG, and an NSError* for status.
+ */
+- (void)requestThumbnailDataWithOptions:(NSDictionary<ICCameraItemThumbnailOption, id>*)options
+                             completion:(void (^)(NSData* _Nullable, NSError* _Nullable))completion IC_AVAILABLE(macos(10.15), ios(13.0));
+
+/*!
+ @method requestMetadataDictionaryWithOptions:completion
+ @abstract ￼Perform a metadata request and execute the block callback in place of the delegate.
+ @param options: Options dictionary
+ @param completion: Completion block called with an NSDictionary* object containing the metadata, and an NSError* for status.
+ */
+- (void)requestMetadataDictionaryWithOptions:(NSDictionary<ICCameraItemMetadataOption, id>*)options
+                                  completion:(void (^)(NSDictionary* _Nullable, NSError* _Nullable))completion IC_AVAILABLE(macos(10.15), ios(13.0));
+
+/*!
+ @method requestDownloadWithOptions:progressDelegate:completion
+ @abstract ￼Perform a download request and execute the block callback in place of the delegate.
+ @param options: Dictionary Keys:
+ 
+ - `ICDownloadsDirectoryURL`
+ - `ICSaveAsFilename`
+ - `ICOverwriteExistingFile`
+ - `ICDeleteAfterDownload`
+ - `ICAdjustCreationDate`
+ 
+ @param completion: Completion block to executed after request has returned,
+ @param filename: The name of the file as written to disk.
+ @param error:
+ */
+- (NSProgress* _Nullable)requestDownloadWithOptions:(NSDictionary<ICDownloadOption, id>*)options
+                                         completion:(void (^)(NSString* _Nullable filename, NSError* _Nullable error))completion
+    IC_AVAILABLE(macos(10.15), ios(13.0));
+
+/*!
+ @method requestReadDataAtOffset:length:completion
+ @abstract This method asynchronously reads data of a specified length from a specified offset.
+ @param offset: The offset into the file to start reading from
+ @param length: The length of data to be read.
+ @param completion: Completion block called with an NSData* object representing the data, and an NSError* for status.
+ */
+- (void)requestReadDataAtOffset:(off_t)offset
+                         length:(off_t)length
+                     completion:(void (^)(NSData* _Nullable, NSError* _Nullable))completion IC_AVAILABLE(macos(10.15))IC_UNAVAILABLE(ios);
+
+@end
+
+CF_ASSUME_NONNULL_END
diff -ruN /tmp/70810-24984/ImageCaptureCore.framework/Headers/ICCameraFolder.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/ImageCaptureCore.framework/Headers/ICCameraFolder.h
--- /tmp/70810-24984/ImageCaptureCore.framework/Headers/ICCameraFolder.h	1969-12-31 16:00:00.000000000 -0800
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/ImageCaptureCore.framework/Headers/ICCameraFolder.h	2019-05-23 22:31:23.000000000 -0700
@@ -0,0 +1,36 @@
+//------------------------------------------------------------------------------------------------------------------------------
+//
+//  ICCameraFolder.h
+//  ImageCaptureCore
+//
+//  Copyright (c) 2008-2019 Apple Inc., all rights reserved.
+//
+//  Best viewed with the following settings: Tab width 4, Indent width 2, Wrap lines, Indent wrapped lines by 3, Page guide 128.
+//
+//------------------------------------------------------------------------------------------------------------------------------
+
+#pragma once
+
+#import <ImageCaptureCore/ICCameraItem.h>
+
+CF_ASSUME_NONNULL_BEGIN
+
+//--------------------------------------------------------------------------------------------------------------- ICCameraFolder
+/*!
+ @class ICCameraFolder
+ @abstract This class represents a folder on an ICCameraDevice object.
+ */
+IC_AVAILABLE(macos(10.4), ios(13.0))
+@interface ICCameraFolder : ICCameraItem
+{
+}
+
+/*!
+ @property contents
+ @abstract ￼A list of items contained by this folder.
+ */
+@property (nonatomic, readonly, nullable) NSArray<ICCameraItem*>* contents IC_AVAILABLE(macos(10.4), ios(13.0));
+
+@end
+
+CF_ASSUME_NONNULL_END
diff -ruN /tmp/70810-24984/ImageCaptureCore.framework/Headers/ICCameraItem.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/ImageCaptureCore.framework/Headers/ICCameraItem.h
--- /tmp/70810-24984/ImageCaptureCore.framework/Headers/ICCameraItem.h	2019-06-05 16:45:55.000000000 -0700
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/ImageCaptureCore.framework/Headers/ICCameraItem.h	2019-05-23 22:31:23.000000000 -0700
@@ -3,7 +3,7 @@
 //  ICCameraItem.h
 //  ImageCaptureCore
 //
-//  Copyright (c) 2008 Apple Inc., all rights reserved.
+//  Copyright (c) 2008-2019 Apple Inc., all rights reserved.
 //
 //  Best viewed with the following settings: Tab width 4, Indent width 2, Wrap lines, Indent wrapped lines by 3, Page guide 128.
 //
@@ -11,21 +11,16 @@
 
 #pragma once
 
-/*!
-    @header ICCameraItem
-    @abstract ICCameraItem is an abstract class that represents an item in an ICCameraDevice object. ICCameraDevice object
-   creates instances of two concrete subclasses of ICCameraItem: ICCameraFolder and ICCameraFile.
-*/
-
-//------------------------------------------------------------------------------------------------------------------------------
-
 #import <ImageCaptureCore/ImageCapturePlatform.h>
-#import <ImageCaptureCore/ICCommonConstants.h>
-
-//------------------------------------------------------------------------------------------------------------------------------
+#import <ImageCaptureCore/ImageCaptureConstants.h>
+#import <ImageCaptureCore/ICDevice.h>
+#import <CoreGraphics/CoreGraphics.h>
 
 @class ICCameraDevice;
 @class ICCameraFolder;
+@class ICCameraFile;
+
+CF_ASSUME_NONNULL_BEGIN
 
 //----------------------------------------------------------------------------------------------------------------- ICCameraItem
 /*!
@@ -33,210 +28,221 @@
   @abstract ICCameraItem is an abstract class that represents an item in an ICCameraDevice object. ICCameraDevice object creates
   instances of two concrete subclasses of ICCameraItem: ICCameraFolder and ICCameraFile.
 */
-CF_ASSUME_NONNULL_BEGIN
 
-IMAGECAPTURE_CLASS_AVAILABLE( 10_4, NA )
-@interface ICCameraItem : NSObject
-{
-@private
-    id _itemProperties;
-}
+@protocol ICCameraDeviceDownloadDelegate;
 
-/*!
-    @property device
-    @abstract ￼Parent device of this folder.
+typedef NSString* ICCameraItemMetadataOption NS_TYPED_ENUM IC_AVAILABLE(macos(10.15), ios(13.0));
+typedef NSString* ICCameraItemThumbnailOption NS_TYPED_ENUM IC_AVAILABLE(macos(10.15), ios(13.0));
 
-*/
-@property (readonly) ICCameraDevice* device;
+IMAGECAPTURE_EXTERN ICCameraItemThumbnailOption const ICImageSourceThumbnailMaxPixelSize IC_AVAILABLE(macos(10.15), ios(13.0));
+IMAGECAPTURE_EXTERN ICCameraItemThumbnailOption const ICImageSourceShouldCache IC_AVAILABLE(macos(10.15), ios(13.0));
 
-/*!
-    @property parentFolder
-    @abstract ￼Parent folder of this folder. The root folder's parentFolder is nil.
+typedef NSString* ICDownloadOption NS_TYPED_ENUM IC_AVAILABLE(macos(10.15), ios(13.0));
 
-*/
-@property (readonly) ICCameraFolder* parentFolder;
+//------------------------------------------------------------------------------------------------------------------------------
+// Allowed keys in the options dictionary used when downloading a file from the camera
 
 /*!
-    @property name
-    @abstract ￼Name of this folder.
-
+  @const      ICDownloadsDirectoryURL
+  @abstract   ICDownloadsDirectoryURL
+  @discussion The value for this key should be an NSURL object referencing a writable directory. The downloaded files will be saved in that directory.
 */
-@property (readonly) NSString* name;
+IMAGECAPTURE_EXTERN ICDownloadOption const ICDownloadsDirectoryURL IC_AVAILABLE(macos(10.4), ios(13.0));
 
 /*!
-    @property UTI
-    @abstract ￼Item UTI. This is an Uniform Type Identifier string. It is one of: kUTTypeFolder, kUTTypeImage, kUTTypeMovie,
-   kUTTypeAudio, or kUTTypeData.
-
+  @const      ICSaveAsFilename
+  @abstract   ICSaveAsFilename
+  @discussion The value for this key should be an NSString object containing the name to be used for the downloaded file.
 */
-@property (readonly) NSString* UTI;
+IMAGECAPTURE_EXTERN ICDownloadOption const ICSaveAsFilename IC_AVAILABLE(macos(10.4), ios(13.0));
 
 /*!
-    @property fileSystemPath
-    @abstract ￼The file system path of the item for items on a device with transportType of ICTransportTypeMassStorage.
-
+  @const      ICSavedFilename
+  @abstract   ICSavedFilename
+  @discussion The value for this key will be an NSString object containing the actual name of the saved file. The options dictionary returned in didDownloadFile:error:options:contextInfo: will have this key.
 */
-@property (nullable, readonly) NSString* fileSystemPath;
+IMAGECAPTURE_EXTERN ICDownloadOption const ICSavedFilename IC_AVAILABLE(macos(10.4), ios(13.0));
 
 /*!
-    @property locked
-    @abstract ￼Indicates the protection state of this folder. It is locked if the storage card in the camera is locked.
+  @const      ICSavedAncillaryFiles
+  @abstract   ICSavedAncillaryFiles
+  @discussion The value for this key will be an NSArray object containing names of files associated with the primary file that is downloaded. The options dictionary returned in didDownloadFile:error:options:contextInfo: may have this key.
+*/
+IMAGECAPTURE_EXTERN ICDownloadOption const ICSavedAncillaryFiles IC_AVAILABLE(macos(10.4), ios(13.0));
 
+/*!
+  @const      ICOverwrite
+  @abstract   ICOverwrite
+  @discussion The value for this key should be an NSNumber object representing a boolean value. If this value is YES, the downloaded file will overwrite an existing file with the same name and extension.
 */
-@property (readonly, getter=isLocked) BOOL locked;
+IMAGECAPTURE_EXTERN ICDownloadOption const ICOverwrite IC_AVAILABLE(macos(10.4), ios(13.0));
 
 /*!
-    @property raw
-    @abstract ￼Indicates if the file is a raw image file.
+  @const      ICDeleteAfterSuccessfulDownload
+  @abstract   ICDeleteAfterSuccessfulDownload
+  @discussion The value for this key should be an NSNumber object representing a boolean value. If this value is YES, the file will be deleted from the device after it is succcessfully downloaded.
+*/
+IMAGECAPTURE_EXTERN ICDownloadOption const ICDeleteAfterSuccessfulDownload IC_AVAILABLE(macos(10.4), ios(13.0));
 
+/*!
+  @const      ICDownloadSidecarFiles
+  @abstract   ICDownloadSidecarFiles
+  @discussion The value for this key should be an NSNumber object representing a boolean value. If this value is YES, all sidecar files will be downloaded along with the media file.
 */
-@property (readonly, getter=isRaw) BOOL raw;
+IMAGECAPTURE_EXTERN ICDownloadOption const ICDownloadSidecarFiles IC_AVAILABLE(macos(10.4), ios(13.0));
+
+IC_AVAILABLE(macos(10.4), ios(13.0))
+@interface ICCameraItem : NSObject
+{
+}
 
 /*!
-    @property inTemporaryStore
-    @abstract ￼Indicates if this folder is in a temporary store. A temporary store may be used by the device when images are
-   captures on the device when it is tethered to the computer.
+  @property device
+  @abstract ￼Parent device of this item.
+*/
+@property (nonatomic, readonly, nullable) ICCameraDevice* device IC_AVAILABLE(macos(10.4), ios(13.0));
 
+/*!
+  @property parentFolder
+  @abstract ￼Parent folder of this folder. The root folder's parentFolder is nil.
 */
-@property (readonly, getter=isInTemporaryStore) BOOL inTemporaryStore;
+@property (nonatomic, readonly, nullable) ICCameraFolder* parentFolder IC_AVAILABLE(macos(10.4),ios(13.0));
 
 /*!
-    @property creationDate
-    @abstract ￼Creation date of this file. This information is usually the same as the EXIF creation date.
+  @property name
+  @abstract ￼Name of this item.
+*/
+@property (nonatomic, readonly, nullable) NSString* name IC_AVAILABLE(macos(10.4),ios(13.0));
 
+/*!
+  @property UTI
+  @abstract ￼Item UTI. This is an Uniform Type Identifier string. It is one of: kUTTypeFolder, kUTTypeImage, kUTTypeMovie, kUTTypeAudio, or kUTTypeData.
 */
-@property (nullable, readonly) NSDate* creationDate;
+@property (nonatomic, readonly, nullable) NSString* UTI IC_AVAILABLE(macos(10.4),ios(13.0));
 
 /*!
-    @property modificationDate
-    @abstract ￼Modification date of this file. This information is usually the same as the EXIF modification date.
+  @property fileSystemPath
+  @abstract ￼The file system path of the item for items on a device with transportType of ICTransportTypeMassStorage.
+*/
+@property (nonatomic, readonly, nullable) NSString* fileSystemPath IC_AVAILABLE(macos(10.4),ios(13.0));
 
+/*!
+  @property locked
+  @abstract ￼Indicates the protection state of this item. It is locked if the storage card in the camera is locked.
 */
-@property (nullable, readonly) NSDate* modificationDate;
+@property (nonatomic, readonly, getter=isLocked) BOOL locked IC_AVAILABLE(macos(10.4),ios(13.0));
 
 /*!
-    @property thumbnailIfAvailable
-    @abstract ￼Thumbnail for the item if one is readily available. If one is not readily available, accessing this property will
-   send a message to the device requesting a thumbnail for the file. The delegate of the device will be notified via method
-   "cameraDevice:didReceiveThumbnailForItem:", if this method is implemented on by the delegate.
+  @property raw
+  @abstract ￼Indicates if the file is a raw image file.
+*/
+@property (nonatomic, readonly, getter=isRaw) BOOL raw IC_AVAILABLE(macos(10.4), ios(13.0));
 
+/*!
+  @property inTemporaryStore
+  @abstract ￼Indicates if this folder is in a temporary store. A temporary store may be used by the device when images are
+   captures on the device when it is tethered to the computer.
 */
-@property (nullable, readonly)
-CGImageRef thumbnailIfAvailable;
+@property (nonatomic, readonly, getter=isInTemporaryStore) BOOL inTemporaryStore IC_AVAILABLE(macos(10.4), ios(13.0));
 
 /*!
- @property largeThumbnailIfAvailable
- @abstract Large thumbnail for the item if one is readily available. If one is not readily available, accessing this property
- will send a message to the device requesting a thumbnail for the file. The delegate of the device will be notified via method
- "cameraDevice:didReceiveThumbnailForItem:", if this method is implemented on by the delegate.
+  @property creationDate
+  @abstract ￼Creation date of this file. This information is usually the same as the EXIF creation date.
+*/
+@property (nonatomic, readonly, nullable) NSDate* creationDate IC_AVAILABLE(macos(10.4), ios(13.0));
 
- */
-@property (nullable, readonly)
-CGImageRef largeThumbnailIfAvailable;
+/*!
+  @property modificationDate
+  @abstract ￼Modification date of this file. This information is usually the same as the EXIF modification date.
+*/
+@property (nonatomic, readonly, nullable) NSDate* modificationDate IC_AVAILABLE(macos(10.4), ios(13.0));
 
 /*!
-    @property metadataIfAvailable
-    @abstract ￼Metadata for the file if one is readily available. If one is not readily available, accessing this property will
-   send a message to the device requesting a thumbnail for the file. The delegate of the device will be notified via method
-   "cameraDevice:didReceiveMetadataForItem:", if this method is implemented on by the delegate.
+ @property thumbnail
+ @abstract ￼Thumbnail for the item. The value of this property is NULL unless a 'requestThumbnail' message is sent to this object.
+*/
+@property (nonatomic, readonly, nullable) CGImageRef thumbnail IC_AVAILABLE(macos(10.4), ios(13.0));
 
+/*!
+ @property metadata
+ @abstract ￼Metadata for the item. The value of this property is NULL unless a 'requestMetadata' message is sent to this object.
 */
-@property (nullable, readonly) NSDictionary<NSString*, id>* metadataIfAvailable;
+@property (nonatomic, readonly, nullable) NSDictionary* metadata IC_AVAILABLE(macos(10.4), ios(13.0));
 
 /*!
-    @property userData
-    @abstract ￼A mutable dictionary to store arbitrary key-value pairs associated with a camera item object. This can be used by
+  @property userData
+  @abstract ￼A mutable dictionary to store arbitrary key-value pairs associated with a camera item object. This can be used by
    view objects that bind to this object to store "house-keeping" information.
-
 */
-@property (nullable, readonly) NSMutableDictionary* userData;
+@property (nonatomic, readonly, nullable) NSMutableDictionary* userData IC_AVAILABLE(macos(10.4), ios(13.0));
 
 /*!
-    @property ptpObjectHandle
-    @abstract PTP object handle value if the item is on a camera that uses PTP protocol. The value of this property is set to 0
+  @property ptpObjectHandle
+  @abstract PTP object handle value if the item is on a camera that uses PTP protocol. The value of this property is set to 0
    if the camera does not use PTP protocol.
-
 */
-@property (readonly) unsigned int ptpObjectHandle;
+@property (nonatomic, readonly) unsigned int ptpObjectHandle IC_AVAILABLE(macos(10.4), ios(13.0));
 
 /*!
  @property addedAfterContentCatalogCompleted
  @abstract This property is set if the file is captured on the device after the device's content is fully enumerated. This does
  not apply to files added as a result of adding a new store to the device.
-
  */
-@property (readonly, getter=wasAddedAfterContentCatalogCompleted) BOOL addedAfterContentCatalogCompleted;
-
-@end
+@property (nonatomic, readonly, getter=wasAddedAfterContentCatalogCompleted) BOOL addedAfterContentCatalogCompleted IC_AVAILABLE(macos(10.4),ios(13.0));
 
-//--------------------------------------------------------------------------------------------------------------- ICCameraFolder
 /*!
-  @class ICCameraFolder
-  @abstract This class represents a folder on an ICCameraDevice object.
+  @method requestThumbnail
+  @abstract This method requests thumbnail for the item. If one is not readily available, accessing this property will send a message to the device requesting a thumbnail for the file. The delegate of the device will be notified via method "cameraDevice:didReceiveThumbnail:forItem:error:", if this method is implemented by the delegate.
 */
-
-IMAGECAPTURE_CLASS_AVAILABLE( 10_4, NA )
-@interface ICCameraFolder : ICCameraItem
-{
-@private
-    id _folderProperties;
-}
+- (void)requestThumbnail IC_AVAILABLE(macos(10.15), ios(13.0));
 
 /*!
-    @property contents
-    @abstract ￼A list of items contained by this folder.
-
+ @method requestMetadata
+ @abstract ￼Metadata for the file if one is readily available. If one is not readily available, accessing this property will send a message to the device requesting metadata for the file. The delegate of the device will be notified via method "cameraDevice:didReceiveMetadata:forItem:error:", if this method is implemented by the delegate.
 */
-@property (readonly) NSArray<ICCameraItem*>* contents;
+- (void)requestMetadata  IC_AVAILABLE(macos(10.15), ios(13.0));
 
-@end
-
-//----------------------------------------------------------------------------------------------------------------- ICCameraFile
 /*!
-  @class ICCameraFile
-  @abstract This class represents a file on an ICCameraDevice object.
+ @method flushThumbnailCache
+ @abstract ￼Deletes cached thumbnail for the item.
 */
-
-IMAGECAPTURE_CLASS_AVAILABLE( 10_4, NA )
-@interface ICCameraFile : ICCameraItem
-{
-@private
-    id _fileProperties;
-}
+- (void)flushThumbnailCache  IC_AVAILABLE(macos(10.15), ios(13.0));
 
 /*!
-    @property fileSize
-    @abstract ￼Size of file in bytes.
-
+ @method flushMetadataCache
+ @abstract ￼Deletes cached metadata for the item.
 */
-@property (readonly) off_t fileSize;
+- (void)flushMetadataCache IC_AVAILABLE(macos(10.15), ios(13.0));
 
-/*!
-    @property orientation
-    @abstract ￼Desired orientation of image to use when it is downloaded.
-    @discussion This property is set to ICEXIFOrientation1 initially. If the format of this file supports EXIF orientation tag,
-   then this property will be updated to match the value of that tag, when the thumbnail or metadata for this file is received.
-
-*/
-@property (readwrite) ICEXIFOrientationType orientation;
+#pragma mark - Deprecated
 
 /*!
-    @property duration
-    @abstract ￼Duration of audio/video file in seconds.
-
+ @property thumbnailIfAvailable
+ @abstract ￼Thumbnail for the item if one is readily available. If one is not readily available, accessing this property will
+ send a message to the device requesting a thumbnail for the file. The delegate of the device will be notified via method
+ "cameraDevice:didReceiveThumbnailForItem:", if this method is implemented on by the delegate.
 */
-@property (readonly) double duration;
+@property (nullable, readonly) CGImageRef thumbnailIfAvailable IC_DEPRECATED_WITH_REPLACEMENT(
+    "Use requestThumbnail, or requestThumbnailWithOptions:completion", macos(10.4,10.15));
 
 /*!
-    @property sidecarFiles
-    @abstract This property is NULL if there are no sidecar files associated with this file. Otherwise it is an array of
-   ICCameraFile instances of sidecar files associated with this file. An example of a sidecar file is a file with the same base
-   name as this file and having an extension XMP.
+ @property largeThumbnailIfAvailable
+ @abstract Large thumbnail for the item if one is readily available. If one is not readily available, accessing this property
+ will send a message to the device requesting a thumbnail for the file. The delegate of the device will be notified via method
+ "cameraDevice:didReceiveThumbnailForItem:", if this method is implemented on by the delegate.
+ */
+@property (nullable, readonly) CGImageRef largeThumbnailIfAvailable IC_DEPRECATED_WITH_REPLACEMENT(
+    "Use requestThumbnail, or requestThumbnailWithOptions:completion", macos(10.4, 10.15));
 
+/*!
+ @property metadataIfAvailable
+ @abstract ￼Metadata for the file if one is readily available. If one is not readily available, accessing this property will
+ send a message to the device requesting metadata for the file. The delegate of the device will be notified via method
+ "cameraDevice:didReceiveMetadataForItem:", if this method is implemented on by the delegate.
 */
-@property (readonly) NSArray<ICCameraItem*>* sidecarFiles;
-
-CF_ASSUME_NONNULL_END
+@property (nullable, readonly) NSDictionary<NSString*, id>* metadataIfAvailable IC_DEPRECATED_WITH_REPLACEMENT(
+    "Use requestMetadata for the delegate based API, or requestMetadataDictionaryWithOptions:completion", macos(10.4, 10.15));
 
 @end
 
+CF_ASSUME_NONNULL_END
diff -ruN /tmp/70810-24984/ImageCaptureCore.framework/Headers/ICCommonConstants.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/ImageCaptureCore.framework/Headers/ICCommonConstants.h
--- /tmp/70810-24984/ImageCaptureCore.framework/Headers/ICCommonConstants.h	2019-06-05 16:45:55.000000000 -0700
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/ImageCaptureCore.framework/Headers/ICCommonConstants.h	1969-12-31 16:00:00.000000000 -0800
@@ -1,193 +0,0 @@
-//------------------------------------------------------------------------------------------------------------------------------
-//
-//  ICCommonConstants.h
-//  ImageCaptureCore
-//
-//  Copyright (c) 2008 Apple, Inc., all rights reserved.
-//
-//  Best viewed with the following settings: Tab width 4, Indent width 2, Wrap lines, Indent wrapped lines by 3, Page guide 128.
-//
-//------------------------------------------------------------------------------------------------------------------------------
-
-#pragma once
-
-#import <Foundation/Foundation.h>
-
-//------------------------------------------------------------------------------------------------------------------------------
-/*!
-  @ICEXIFOrientationType
-  @abstract Type representing EXIF Orientation tag value
-  @discussion The meaning of this value is defined by the EXIF specification. Here is what the letter F would look like if it were tagged correctly and displayed by a program that ignores the orientation tag (thus showing the stored image):
-
-               1             2             3             4
-
-            8888888       8888888            88       88
-            88                 88            88       88
-            8888             8888          8888       8888
-            88                 88            88       88
-            88                 88       8888888       8888888
-
-               5             6             7             8
-
-            8888888888    88                    88    8888888888
-            88  88        88  88            88  88        88  88
-            88            8888888888    8888888888            88
-
-*/
-
-
-typedef NS_ENUM(NSUInteger, ICEXIFOrientationType)
-{
-    ICEXIFOrientation1  = 1,    // Normal
-    ICEXIFOrientation2  = 2,    // Flipped horizontally
-    ICEXIFOrientation3  = 3,    // Rotated 180°
-    ICEXIFOrientation4  = 4,    // Flipped vertically
-    ICEXIFOrientation5  = 5,    // Rotated 90° CCW and flipped vertically
-    ICEXIFOrientation6  = 6,    // Rotated 90° CCW
-    ICEXIFOrientation7  = 7,    // Rotated 90° CW and flipped vertically
-    ICEXIFOrientation8  = 8     // Rotated 90° CW
-};
-
-//------------------------------------------------------------------------------------------------------------------------------
-
-typedef enum ICReturnCodeOffset
-{
-    ICReturnCodeThumbnailOffset           = -21000,
-    ICReturnCodeMetadataOffset            = -21050,
-    ICReturnCodeDownloadOffset            = -21100,
-    ICReturnCodeDeleteOffset              = -21150,
-    ICReturnCodeExFATOffset               = -21200,
-    ICReturnCodePTPOffset                 = -21250,
-    ICReturnCodeSystemOffset              = -21300,
-} ICReturnCodeOffset;
-
-//------------------------------------------------------------------------------------------------------------------------------
-
-/*!
-    @ICReturnCode
-    @discussion
-        Definition of codes returned by APIs in ImageCaptureCore framework
-    @constant ICReturnSuccess
-        Operation successful.
-    @constant ICReturnInvalidParam
-        An invalid parameter was found.
-    @constant ICReturnCommunicationTimedOut
-        Communication between different components of Image Capture timed out.
-    @constant ICReturnScanOperationCanceled
-        The scan operation is canceled.
-    @constant ICReturnScannerInUseByLocalUser
-        Scanner is being used by a local user.
-    @constant ICReturnScannerInUseByRemoteUser
-        Scanner is being used by a remote user.
-    @constant ICReturnDeviceFailedToOpenSession
-        Failed to open a session on a specified device.
-    @constant ICReturnDeviceFailedToCloseSession
-        Failed to close a session on a specified device.
-    @constant ICReturnScannerFailedToSelectFunctionalUnit
-        Failed to select a functional unit on the specified scanner.
-    @constant ICReturnScannerFailedToCompleteOverviewScan
-        Overview scan operation failed to complete on the specified scanner.
-    @constant ICReturnScannerFailedToCompleteScan
-        Scan operation failed to complete on the specified scanner.
-    @constant ICReturnReceivedUnsolicitedScannerStatusInfo
-        An unsolicited status information was received from a scanner.
-    @constant ICReturnReceivedUnsolicitedScannerErrorInfo
-        An unsolicited error information was received from a scanner.
-    @constant ICReturnDownloadFailed
-        A non-specific error occurred while downloading a file.
-    @constant ICReturnUploadFailed
-        A non-specific error occurred while updownloading a file.
-    @constant ICReturnFailedToCompletePassThroughCommand
-        Failed to complete a pass-through (e.g., PTP pass-through) command.
-    @constant ICReturnDownloadCanceled
-        A download operation was canceled.
-    @constant ICReturnFailedToEnabeTethering
-        Failed to enable tethered-capture on a camera device.
-    @constant ICReturnFailedToDisabeTethering
-        Failed to disable tethered-capture on a camera device.
-    @constant ICReturnFailedToCompleteSendMessageRequest
-        A request to send a message to a device failed.
-    @constant ICReturnDeleteFilesFailed
-        A request to delete files failed.
-    @constant ICReturnDeleteFilesCanceled
-        A request to delete files was canceled.
-    @constant ICReturnDeviceIsPasscodeLocked
-        The device is locked with a passcode. Its contents cannot be seen unless it is unlocked.
-    @constant ICReturnDeviceFailedToTakePicture
-        Failed to take a tethered-capture picture on a camera device.
-    @constant ICReturnDeviceSoftwareNotInstalled
-        Failed to open session because software to communicate with the device is not installed.
-    @constant ICReturnDeviceSoftwareIsBeingInstalled
-        Failed to open session because software to communicate with the device is being installed.
-    @constant ICReturnDeviceSoftwareInstallationCompleted
-        Software installation for the device has completed successfully.
-    @constant ICReturnDeviceSoftwareInstallationCanceled
-        Software installation for the device has been canceled.
-    @constant ICReturnDeviceSoftwareInstallationFailed
-        Software installation for the device failed.
-    @constant ICReturnDeviceSoftwareNotAvailable
-        Software for the device is not available from Apple.
-*/
-
-typedef NS_ENUM( NSInteger, ICReturnCode )
-{
-    ICReturnSuccess                               = 0,
-    ICReturnInvalidParam                          = -9922,
-    ICReturnCommunicationTimedOut                 = -9923,
-    ICReturnScanOperationCanceled                 = -9924,
-    ICReturnScannerInUseByLocalUser               = -9925,
-    ICReturnScannerInUseByRemoteUser              = -9926,
-    ICReturnDeviceFailedToOpenSession             = -9927,
-    ICReturnDeviceFailedToCloseSession            = -9928,
-    ICReturnScannerFailedToSelectFunctionalUnit   = -9929,
-    ICReturnScannerFailedToCompleteOverviewScan   = -9930,
-    ICReturnScannerFailedToCompleteScan           = -9931,
-    ICReturnReceivedUnsolicitedScannerStatusInfo  = -9932,
-    ICReturnReceivedUnsolicitedScannerErrorInfo   = -9933,
-    ICReturnDownloadFailed                        = -9934,
-    ICReturnUploadFailed                          = -9935,
-    ICReturnFailedToCompletePassThroughCommand    = -9936,
-    ICReturnDownloadCanceled                      = -9937,
-    ICReturnFailedToEnabeTethering                = -9938,
-    ICReturnFailedToDisabeTethering               = -9939,
-    ICReturnFailedToCompleteSendMessageRequest    = -9940,
-    ICReturnDeleteFilesFailed                     = -9941,
-    ICReturnDeleteFilesCanceled                   = -9942,
-    ICReturnDeviceIsPasscodeLocked                = -9943,
-    ICReturnDeviceFailedToTakePicture             = -9944,
-    ICReturnDeviceSoftwareNotInstalled            = -9945,
-    ICReturnDeviceSoftwareIsBeingInstalled        = -9946,
-    ICReturnDeviceSoftwareInstallationCompleted   = -9947,
-    ICReturnDeviceSoftwareInstallationCanceled    = -9948,
-    ICReturnDeviceSoftwareInstallationFailed      = -9949,
-    ICReturnDeviceSoftwareNotAvailable            = -9950,
-    ICReturnDeviceCouldNotPair                    = -9951,
-    ICReturnDeviceCouldNotUnpair                  = -9952,
-    ICReturnDeviceNeedsCredentials                = -9953,
-    ICReturnDeviceIsBusyEnumerating               = -9954,
-    ICReturnDeviceCommandGeneralFailure           = -9955,
-    ICReturnDeviceFailedToCompleteTransfer        = -9956,
-    ICReturnDeviceFailedToSendData                = -9957,
-    ICReturnSessionNotOpened                      = -9958,
-    // Thumbnails
-    ICReturnThumbnailNotAvailable               = ICReturnCodeThumbnailOffset,
-    ICReturnThumbnailAlreadyFetching            = ICReturnCodeThumbnailOffset -1,
-    ICReturnThumbnailCanceled                   = ICReturnCodeThumbnailOffset -2,
-    ICReturnThumbnailInvalid                    = ICReturnCodeThumbnailOffset -3,
-    
-    ICReturnErrorDeviceEjected                  = ICReturnCodeSystemOffset,
-    
-    // Metadata
-    ICReturnMetadataNotAvailable                = ICReturnCodeMetadataOffset,
-    ICReturnMetadataAlreadyFetching             = ICReturnCodeMetadataOffset -1,
-    ICReturnMetadataCanceled                    = ICReturnCodeMetadataOffset -2,
-    ICReturnMetadataInvalid                     = ICReturnCodeMetadataOffset -3,
-    
-    
-    // Multi Error
-    ICReturnMultiErrorDictionary                = -30000,
-};
-
-#define ICReturnDeviceIsAccessRestrictedAppleDevice ICReturnDeviceIsPasscodeLocked
-
-//------------------------------------------------------------------------------------------------------------------------------
diff -ruN /tmp/70810-24984/ImageCaptureCore.framework/Headers/ICDevice.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/ImageCaptureCore.framework/Headers/ICDevice.h
--- /tmp/70810-24984/ImageCaptureCore.framework/Headers/ICDevice.h	2019-06-05 16:45:55.000000000 -0700
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/ImageCaptureCore.framework/Headers/ICDevice.h	2019-06-01 22:40:26.000000000 -0700
@@ -3,7 +3,7 @@
 //  ICDevice.h
 //  ImageCaptureCore
 //
-//  Copyright (c) 2008 Apple, Inc., all rights reserved.
+//  Copyright (c) 2008-2019 Apple Inc., all rights reserved.
 //
 //  Best viewed with the following settings: Tab width 4, Indent width 2, Wrap lines, Indent wrapped lines by 3, Page guide 128.
 //
@@ -11,79 +11,62 @@
 
 #pragma once
 
-/*!
-    @header ICDevice
-    ICDevice is an abstract class that represents a device supported by Image Capture. ImageCaptureCore defines two concrete subclasses of ICDevice, ICCameraDevice and ICScannerDevice. ICDeviceBrowser creates instances of these two subclasses to represent cameras and scanners it finds.
-*/
-
 #import <ImageCaptureCore/ImageCapturePlatform.h>
-#import <Foundation/NSObjCRuntime.h>
 #import <CoreGraphics/CGImage.h>
-#import <objc/NSObject.h>
-
-@class NSError, NSDictionary, NSData, NSMutableDictionary;
-
 
-//------------------------------------------------------------------------------------------------------------------------------
-
-@class  ICDevice;
+@protocol ICDeviceDelegate;
 
 //------------------------------------------------------------------------------------------------------------------------------
 /*!
-  @ICDeviceType
-  @abstract Image Capture Device Types
-  @constant ICDeviceTypeCamera Camera device.
-  @constant ICDeviceTypeScanner Scanner device.
-*/
+ @const ICDeviceType
+ @abstract Image Capture Device Types
+ @constant ICDeviceTypeCamera Camera device.
+ @constant ICDeviceTypeScanner Scanner device.
+ */
 
-IMAGECAPTURE_ENUM_AVAILABLE( 10_4, NA )
 typedef NS_ENUM(NSUInteger, ICDeviceType)
 {
     ICDeviceTypeCamera  = 0x00000001,
     ICDeviceTypeScanner = 0x00000002
-};
+} IC_AVAILABLE(macos(10.4),ios(13.0));
 
 /*!
-  @ICDeviceLocationType
-  @abstract Image Capture Device Location Types
-  @constant ICDeviceLocationTypeLocal Device found directly attached to the Macintosh via its USB or FireWire port.
-  @constant ICDeviceLocationTypeShared Device found over the network by searching for devices shared by other Macintosh hosts.
-  @constant ICDeviceLocationTypeBonjour Device found over the network by searching for Bonjour services supported by Image Capture.
-  @constant ICDeviceLocationTypeBluetooth Device found as a paired Bluetooth device.
-*/
-
-IMAGECAPTURE_ENUM_AVAILABLE( 10_4, NA )
+ @const ICDeviceLocationType
+ @abstract Image Capture Device Location Types
+ @constant ICDeviceLocationTypeLocal Device found directly attached to the Macintosh via its USB or FireWire port.
+ @constant ICDeviceLocationTypeShared Device found over the network by searching for devices shared by other Macintosh hosts.
+ @constant ICDeviceLocationTypeBonjour Device found over the network by searching for Bonjour services supported by Image Capture.
+ @constant ICDeviceLocationTypeBluetooth Device found as a paired Bluetooth device.
+ */
 typedef NS_ENUM(NSUInteger, ICDeviceLocationType)
 {
     ICDeviceLocationTypeLocal     = 0x00000100,
     ICDeviceLocationTypeShared    = 0x00000200,
     ICDeviceLocationTypeBonjour   = 0x00000400,
     ICDeviceLocationTypeBluetooth = 0x00000800
-};
+}  IC_AVAILABLE(macos(10.4)) IC_UNAVAILABLE(ios);
 
 /*!
-  @ICDeviceTypeMask
-  @abstract Image Capture Device Type Mask
-  @constant ICDeviceTypeMaskCamera Mask to detect a camera device.
-  @constant ICDeviceTypeMaskScanner Mask to detect a scanner device.
-*/
-IMAGECAPTURE_ENUM_AVAILABLE( 10_4, NA )
+ @const ICDeviceTypeMask
+ @abstract Image Capture Device Type Mask
+ @constant ICDeviceTypeMaskCamera Mask to detect a camera device.
+ @constant ICDeviceTypeMaskScanner Mask to detect a scanner device.
+ */
 typedef NS_ENUM(NSUInteger, ICDeviceTypeMask)
 {
     ICDeviceTypeMaskCamera  = 0x00000001,
     ICDeviceTypeMaskScanner = 0x00000002
-};
+} IC_AVAILABLE(macos(10.4)) IC_UNAVAILABLE(ios);
 
 /*!
-  @ICDeviceLocationTypeMask
-  @abstract Image Capture Device Location Type Mask
-  @constant ICDeviceLocationTypeMaskLocal Mask to detect a local (e.g., USB or FireWire) device.
-  @constant ICDeviceLocationTypeMaskShared Mask to detect a device by another Macintosh host.
-  @constant ICDeviceLocationTypeMaskBonjour Mask to detect a network device that publishes a Bonjour service.
-  @constant ICDeviceLocationTypeMaskBluetooth Mask to detect paired Bluetooth device.
-  @constant ICDeviceLocationTypeMaskRemote Mask to detect a remote (shared, Bonjour, Bluetooth) device.
-*/
-IMAGECAPTURE_ENUM_AVAILABLE( 10_4, NA )
+ @const ICDeviceLocationTypeMask
+ @abstract Image Capture Device Location Type Mask
+ @constant ICDeviceLocationTypeMaskLocal Mask to detect a local (e.g., USB or FireWire) device.
+ @constant ICDeviceLocationTypeMaskShared Mask to detect a device by another Macintosh host.
+ @constant ICDeviceLocationTypeMaskBonjour Mask to detect a network device that publishes a Bonjour service.
+ @constant ICDeviceLocationTypeMaskBluetooth Mask to detect paired Bluetooth device.
+ @constant ICDeviceLocationTypeMaskRemote Mask to detect a remote (shared, Bonjour, Bluetooth) device.
+ */
 typedef NS_ENUM( NSUInteger, ICDeviceLocationTypeMask )
 {
     ICDeviceLocationTypeMaskLocal     = 0x00000100,
@@ -91,453 +74,418 @@
     ICDeviceLocationTypeMaskBonjour   = 0x00000400,
     ICDeviceLocationTypeMaskBluetooth = 0x00000800,
     ICDeviceLocationTypeMaskRemote    = 0x0000FE00
-};
+} IC_AVAILABLE(macos(10.4)) IC_UNAVAILABLE(ios);
+
+@class ICDevice,ICCameraDevice,NSError, NSDictionary, NSData, NSMutableDictionary;
 
-NS_ASSUME_NONNULL_BEGIN
+CF_ASSUME_NONNULL_BEGIN
+
+typedef NSString* ICDeviceTransport NS_TYPED_ENUM IC_AVAILABLE(macos(10.15), ios(13.0));
 
 //------------------------------------------------------------------------------------------------------------------------------
 // Constants used to identify the transport type used by a device.
-/*!
-    @const      ICTransportTypeUSB
-    @abstract   ICTransportTypeUSB
-    @discussion Indicates that the device uses USB transport.
-*/
-IMAGECAPTURE_EXTERN NSString* const ICTransportTypeUSB;
-
-/*!
-    @const      ICTransportTypeFireWire
-    @abstract   ICTransportTypeFireWire
-    @discussion Indicates that the device uses FireWire transport.
-*/
-IMAGECAPTURE_EXTERN NSString *const ICTransportTypeFireWire;
-
-/*!
-    @const      ICTransportTypeBluetooth
-    @abstract   ICTransportTypeBluetooth
-    @discussion Indicates that the device uses Bluetooth transport.
-*/
-IMAGECAPTURE_EXTERN NSString *const ICTransportTypeBluetooth;
-
-/*!
-    @const      ICTransportTypeTCPIP
-    @abstract   ICTransportTypeTCPIP
-    @discussion Indicates that the device uses TCP/IP transport. These devices are discovered using Bonjour.
-*/
-IMAGECAPTURE_EXTERN NSString *const ICTransportTypeTCPIP;
-
-/*!
-    @const      ICTransportTypeMassStorage
-    @abstract   ICTransportTypeMassStorage
-    @discussion Indicates that the device use mounts as a mass-storage volume.
-*/
-IMAGECAPTURE_EXTERN NSString *const ICTransportTypeMassStorage;
 
-//------------------------------------------------------------------------------------------------------------------------------
-// Constants used for device location description.
 /*!
-    @const      ICDeviceLocationDescriptionUSB
-    @abstract   ICDeviceLocationDescriptionUSB
-    @discussion This description is returned for locationDescription property of a device connected to a USB port.
-*/
-IMAGECAPTURE_EXTERN NSString *const ICDeviceLocationDescriptionUSB;
-
-/*!
-    @const      ICDeviceLocationDescriptionFireWire
-    @abstract   ICDeviceLocationDescriptionFireWire
-    @discussion This description is returned for locationDescription property of a device connected to a FireWire port.
-*/
-IMAGECAPTURE_EXTERN NSString *const ICDeviceLocationDescriptionFireWire;
-
-/*!
-    @const      ICDeviceLocationDescriptionBluetooth
-    @abstract   ICDeviceLocationDescriptionBluetooth
-    @discussion This description is returned for locationDescription property of a device connected via Bluetooth.
-*/
-IMAGECAPTURE_EXTERN NSString *const ICDeviceLocationDescriptionBluetooth;
-
-/*!
-    @const      ICDeviceLocationDescriptionMassStorage
-    @abstract   ICDeviceLocationDescriptionMassStorage
-    @discussion This description is returned for locationDescription property of a device that is mounted as a mass-storage volume.
-*/
-IMAGECAPTURE_EXTERN NSString *const ICDeviceLocationDescriptionMassStorage;
+ @const      ICTransportTypeUSB
+ @abstract   ICTransportTypeUSB
+ @discussion Indicates that the device uses USB transport.
+ */
+IMAGECAPTURE_EXTERN ICDeviceTransport const ICTransportTypeUSB IC_AVAILABLE(macos(10.4),ios(13.0));
 
-//------------------------------------------------------------------------------------------------------------------------------
-// Constants used to identify button-press on a device.
 /*!
-    @const      ICButtonTypeScan
-    @abstract   ICButtonTypeScan
-    @discussion Indicates that the "Scan" button on the device was pressed.
-*/
-IMAGECAPTURE_EXTERN NSString *const ICButtonTypeScan;
+ @const      ICTransportTypeFireWire
+ @abstract   ICTransportTypeFireWire
+ @discussion Indicates that the device uses FireWire transport.
+ */
+IMAGECAPTURE_EXTERN ICDeviceTransport const ICTransportTypeFireWire IC_AVAILABLE(macos(10.4)) IC_UNAVAILABLE(ios);
 
 /*!
-    @const      ICButtonTypeMail
-    @abstract   ICButtonTypeMail
-    @discussion Indicates that the "Mail" button on the device was pressed.
-*/
-IMAGECAPTURE_EXTERN NSString *const ICButtonTypeMail;
+ @const      ICTransportTypeBluetooth
+ @abstract   ICTransportTypeBluetooth
+ @discussion Indicates that the device uses Bluetooth transport.
+ */
+IMAGECAPTURE_EXTERN ICDeviceTransport const ICTransportTypeBluetooth IC_AVAILABLE(macos(10.4)) IC_UNAVAILABLE(ios);
 
 /*!
-    @const      ICButtonTypeCopy
-    @abstract   ICButtonTypeCopy
-    @discussion Indicates that the "Copy" button on the device was pressed.
-*/
-IMAGECAPTURE_EXTERN NSString *const ICButtonTypeCopy;
+ @const      ICTransportTypeMassStorage
+ @abstract   ICTransportTypeMassStorage
+ @discussion Indicates that the device use mounts as a mass-storage volume.
+ */
+IMAGECAPTURE_EXTERN ICDeviceTransport const ICTransportTypeMassStorage IC_AVAILABLE(macos(10.4),ios(13.0));
 
 /*!
-    @const      ICButtonTypeWeb
-    @abstract   ICButtonTypeWeb
-    @discussion Indicates that the "Web" button on the device was pressed.
-*/
-IMAGECAPTURE_EXTERN NSString *const ICButtonTypeWeb;
+ @const      ICTransportTypeExFAT
+ @abstract   ICTransportTypeExFAT
+ @discussion Indicates that the device use mounts as a exFat storage volume.
+ */
+IMAGECAPTURE_EXTERN ICDeviceTransport const ICTransportTypeExFAT IC_AVAILABLE(ios(10.0)) IC_UNAVAILABLE(macos);
 
 /*!
-    @const      ICButtonTypePrint
-    @abstract   ICButtonTypePrint
-    @discussion Indicates that the "Print" button on the device was pressed.
-*/
-IMAGECAPTURE_EXTERN NSString *const ICButtonTypePrint;
+ @const      ICTransportTypeTCPIP
+ @abstract   ICTransportTypeTCPIP
+ @discussion Indicates that the device uses TCP/IP transport. These devices are discovered using Bonjour.
+ */
+IMAGECAPTURE_EXTERN ICDeviceTransport const ICTransportTypeTCPIP IC_AVAILABLE(macos(10.4),ios(13.0));
 
-/*!
-    @const      ICButtonTypeTransfer
-    @abstract   ICButtonTypeTransfer
-    @discussion Indicates that the "Transfer" button on the device was pressed.
-*/
-IMAGECAPTURE_EXTERN NSString *const ICButtonTypeTransfer;
+typedef NSString* ICDeviceStatus NS_TYPED_ENUM;
 
 //------------------------------------------------------------------------------------------------------------------------------
 // Constants used for device status notifications.
 /*!
-    @const      ICStatusNotificationKey
-    @abstract   ICStatusNotificationKey
-    @discussion Key for a non-localized notification string.
-*/
-IMAGECAPTURE_EXTERN NSString *const ICStatusNotificationKey;
-
-/*!
-    @const      ICStatusCodeKey
-    @abstract   ICStatusCodeKey
-    @discussion One of values defined in ICReturnCode.
-*/
-IMAGECAPTURE_EXTERN NSString *const ICStatusCodeKey;
-
-/*!
-    @const      ICLocalizedStatusNotificationKey
-    @abstract   ICLocalizedStatusNotificationKey
-    @discussion Key for a localized notification string.
-*/
-IMAGECAPTURE_EXTERN NSString *const ICLocalizedStatusNotificationKey;
+ @const      ICStatusNotificationKey
+ @abstract   ICStatusNotificationKey
+ @discussion Key for a non-localized notification string.
+ */
+IMAGECAPTURE_EXTERN ICDeviceStatus const ICStatusNotificationKey IC_AVAILABLE(macos(10.4),ios(13.0));
+
+/*!
+ @const      ICStatusCodeKey
+ @abstract   ICStatusCodeKey
+ @discussion One of values defined in ICReturnCode.
+ */
+IMAGECAPTURE_EXTERN ICDeviceStatus const ICStatusCodeKey IC_AVAILABLE(macos(10.4)) IC_UNAVAILABLE(ios);
+
+/*!
+ @const      ICLocalizedStatusNotificationKey
+ @abstract   ICLocalizedStatusNotificationKey
+ @discussion Key for a localized notification string.
+ */
+IMAGECAPTURE_EXTERN ICDeviceStatus const ICLocalizedStatusNotificationKey IC_AVAILABLE(macos(10.4)) IC_UNAVAILABLE(ios);
+
+typedef NSString* ICDeviceCapability NS_TYPED_ENUM;
 
 //------------------------------------------------------------------------------------------------------------------------------
 // Constants used to describe capabilities of a device
 /*!
-    @const      ICDeviceCanEjectOrDisconnect
-    @abstract   ICDeviceCanEjectOrDisconnect
-    @discussion Indicates either the device is mounted as a mass-storage volume and can be ejected or the it is a remote device with an active connection that can be disconnected.
-*/
-IMAGECAPTURE_EXTERN NSString *const ICDeviceCanEjectOrDisconnect;
+ @const      ICDeviceCanEjectOrDisconnect
+ @abstract   ICDeviceCanEjectOrDisconnect
+ @discussion Indicates either the device is mounted as a mass-storage volume and can be ejected or the it is a remote device with an active connection that can be disconnected.
+ */
+IMAGECAPTURE_EXTERN ICDeviceCapability const ICDeviceCanEjectOrDisconnect IC_AVAILABLE(macos(10.4), ios(13.0));
 
+typedef NSString* ICSessionOptions NS_TYPED_ENUM IC_AVAILABLE(macos(10.15),ios(13.0));
 
-//------------------------------------------------------------------------------------------------------------- ICDeviceDelegate
-/*! 
-  @protocol ICDeviceDelegate <NSObject>
-  @abstract A delegate of ICDevice must conform to ICDeviceDelegate protocol.
-*/
-
-@protocol ICDeviceDelegate <NSObject>
-
-@required
-
-/*! 
-  @method didRemoveDevice:
-  @abstract This message is sent to the delegate to inform that a device has been removed.
-*/
-- (void)didRemoveDevice:(ICDevice*)device;
-
-@optional
+IMAGECAPTURE_EXTERN ICSessionOptions const ICEnumerationChronologicalOrder IC_AVAILABLE(macos(10.15),ios(13.0));
 
-/*! 
-  @method device:didOpenSessionWithError:
-  @abstract This message is sent when a session is opened on a device.
-  @discussion This message completes the process initiated by the message "requestOpenSession" sent to the device object.
-*/
-- (void)device:(ICDevice*)device didOpenSessionWithError:(nullable NSError*)error;
-
-/*! 
-  @method deviceDidBecomeReady:
-  @abstract This message is sent when the device is ready to receive requests.
-  @discusson A camera device is ready, when it is ready to receive requests. A scanner device is ready when its functional units are found and the default functional unit is selected for use and is ready to receive requests. The device will become ready to receive requests only after a session is opened.
-*/
-- (void)deviceDidBecomeReady:(ICDevice*)device;
-
-/*! 
-  @method device:didCloseSessionWithError:
-  @abstract This message is sent when a session is closed on a device.
-  @discussion This message completes the process initiated by the message "requestCloseSession" sent to the device object. This message is also sent if the device module in control of the device ceases to control the device.
-*/
-- (void)device:(ICDevice*)device didCloseSessionWithError:(nullable NSError*)error;
-
-/*! 
-  @method deviceDidChangeName:
-  @abstract This message is sent if the name of a device changes.
-  @discussion This happens if the device module overrides the default name of the device reported by the device's transport layer, or if the name of the filesystem volume mounted by the device is changed by the user.
-*/
-- (void)deviceDidChangeName:(ICDevice*)device;
-
-/*! 
-  @method deviceDidChangeSharingState:
-  @abstract This message is sent when the sharing state of a device has changes.
-  @discusson Any Image Capture client application can choose to share the device over the network using the sharing or webSharing facility in Image Capture.
-*/
-- (void)deviceDidChangeSharingState:(ICDevice*)device NS_DEPRECATED(10_4, 10_13, NA, NA);
-
-/*! 
-  @method device:didReceiveStatusInformation:
-  @abstract This message is sent to the device delegate when status information is received from a camera or a scanner. In Mac OS X 10.6 this delegate is not called for camera devices. This may change in the future releases of Mac OS X.
-  @discussion The 'status' dictionary contains two keys, ICStatusNotificationKey and ICLocalizedStatusNotificationKey, which are defined above. If type of 'device' is ICDeviceTypeScanner, the value of ICStatusNotificationKey will be one of the values defined in ICScannerDevice.h (e.g., ICScannerStatusWarmingUp, ICScannerStatusWarmUpDone, or ICScannerStatusRequestsOverviewScan); the value of ICLocalizedStatusNotificationKey will be a localized status information string suitable for displaying to the user. */
-- (void)device:(ICDevice*)device didReceiveStatusInformation:( NSDictionary<NSString*,id>*)status;
-
-/*! 
-  @method device:didEncounterError:
-  @abstract This message is sent to the device delegate when a camera or scanner device encounters an error.
-*/
-- (void)device:(ICDevice*)device didEncounterError:(nullable NSError*)error;
-
-/*! 
-  @method device:didReceiveButtonPress:
-  @abstract This message is sent to the device delegate if a button is pressed on the device.
-  @discussion This message is sent only if a session is open on the device. The value of 'buttonType' argument is one of the ICButtonType* values defined above.
-*/
-- (void)device:(ICDevice*)device didReceiveButtonPress:( NSString*)buttonType;
-
-/*! 
-  @method device:didReceiveCustomNotification:data:
-  @abstract This message is sent to the device delegate the device sends a custom notification 'notification' with an arbitrary byte buffer 'data'.
-  @discussion This message is sent only if a session is open on the device.
-*/
-- (void)device:(ICDevice*)device didReceiveCustomNotification:(NSDictionary<NSString*,id>*)notification data:(NSData*)data;
+typedef NSString* ICDeviceLocationOptions NS_TYPED_ENUM;
 
-@end
+//------------------------------------------------------------------------------------------------------------------------------
+// Constants used for device location description.
+/*!
+ @const      ICDeviceLocationDescriptionUSB
+ @abstract   ICDeviceLocationDescriptionUSB
+ @discussion This description is returned for locationDescription property of a device connected to a USB port.
+ */
+IMAGECAPTURE_EXTERN ICDeviceLocationOptions const ICDeviceLocationDescriptionUSB IC_AVAILABLE(macos(10.4)) IC_UNAVAILABLE(ios);
+/*!
+ @const      ICDeviceLocationDescriptionFireWire
+ @abstract   ICDeviceLocationDescriptionFireWire
+ @discussion This description is returned for locationDescription property of a device connected to a FireWire port.
+ */
+IMAGECAPTURE_EXTERN ICDeviceLocationOptions const ICDeviceLocationDescriptionFireWire IC_AVAILABLE(macos(10.4)) IC_UNAVAILABLE(ios);
+/*!
+ @const      ICDeviceLocationDescriptionBluetooth
+ @abstract   ICDeviceLocationDescriptionBluetooth
+ @discussion This description is returned for locationDescription property of a device connected via Bluetooth.
+ */
+IMAGECAPTURE_EXTERN ICDeviceLocationOptions const ICDeviceLocationDescriptionBluetooth IC_AVAILABLE(macos(10.4)) IC_UNAVAILABLE(ios);
+/*!
+ @const      ICDeviceLocationDescriptionMassStorage
+ @abstract   ICDeviceLocationDescriptionMassStorage
+ @discussion This description is returned for locationDescription property of a device that is mounted as a mass-storage volume.
+ */
+IMAGECAPTURE_EXTERN ICDeviceLocationOptions const ICDeviceLocationDescriptionMassStorage IC_AVAILABLE(macos(10.4)) IC_UNAVAILABLE(ios);
 
 //--------------------------------------------------------------------------------------------------------------------- ICDevice
-/*! 
-  @class ICDevice
-  @abstract ICDevice is an abstract class that represents a device supported by Image Capture facility. ImageCaptureCore defines two concrete subclasses of ICDevice, ICCameraDevice and ICScannerDevice. ICDeviceBrowser creates instances of these two subclasses to represent cameras and scanners it finds.
-*/
-
-IMAGECAPTURE_CLASS_AVAILABLE( 10_4, NA )
+/*!
+ @class ICDevice
+ @abstract ICDevice is an abstract class that represents a device supported by Image Capture facility. ImageCaptureCore defines two concrete subclasses of ICDevice, ICCameraDevice and ICScannerDevice. ICDeviceBrowser creates instances of these two subclasses to represent cameras and scanners it finds.
+ */
+IC_AVAILABLE(macos(10.4), ios(13.0))
 @interface ICDevice : NSObject
-{
-@private
-    id _deviceProperties;
-}
-
-/*! 
-  @property delegate
-  @abstract The delegate to receive messages once a session is opened on the device.
-  @discussion The delegate must conform to ICDeviceDelegate protocol. In addition it should respond to selectors defined in ICCameraDeviceDelegate or ICScannerDeviceDelegate protocols in order to effectively interact with the device object. The messages this delegate can expect to receive are described by these protocols. NOTES: (1) The delegate is not retain by the ICDevice instance. Therefore the delegate property of the ICDevice instance must be set to NULL before the delegate is released. (2) Since communication with the device object is done asynchronously, changing the delegate after opening a session may result in unexpected behavior; e.g., expected delegate method(s) may not be invoked.
-*/
-@property(assign,nullable)               id <ICDeviceDelegate> delegate;
 
 /*!
-    @property type
-    @abstract ￼The type of the device as defined by ICDeviceType OR'd with its ICDeviceLocationType. The type of this device can be obtained by AND'ing the value retuned by this property with an appropriate ICDeviceTypeMask. The location type of this device can be obtained by AND'ing the value retuned by this property with an appropriate ICDeviceLocationTypeMask.
+ @property delegate
+ @abstract The delegate to receive messages once a session is opened on the device. It must conform to ICDeviceDelegate protocol. In addition it should respond to selectors defined in ICCameraDeviceDelegate protocol in order to effectively interact with the device object. The messages this delegate can expect to receive are described by these protocols.
+ */
+@property (nonatomic, readwrite, assign, nullable) id <ICDeviceDelegate> delegate IC_AVAILABLE(macos(10.4),ios(13.0));
 
-*/
-@property(readonly)                     ICDeviceType          type;
+/*!
+ @property type
+ @abstract ￼The type of the device as defined by ICDeviceType OR'd with its ICDeviceLocationType. The type of this device can be obtained by AND'ing the value retuned by this property with an appropriate ICDeviceTypeMask. The location type of this device can be obtained by AND'ing the value retuned by this property with an appropriate ICDeviceLocationTypeMask.
+ */
+@property (nonatomic, readonly) ICDeviceType type IC_AVAILABLE(macos(10.4),ios(13.0));
 
 /*!
-    @property name
-    @abstract ￼Name of the device as reported by the device module or by the device transport when a device module is not in control of this device. This name may change if the device module overrides the default name of the device reported by the device's transport, or if the name of the filesystem volume mounted by the device is changed by the user.
+ @property capabilities
+ @abstract ￼The capabilities of the device as reported by the device module.
+ */
+@property (nonatomic, readonly) NSArray<NSString*>* capabilities IC_AVAILABLE(macos(10.4), ios(13.0));
 
-*/
-@property(readonly,nullable)            NSString*             name;
+/*!
+ @property name
+ @abstract ￼Name of the device as reported by the device module or by the device transport when a device module is not in control of this device. This name may change if the device module overrides the default name of the device reported by the device's transport, or if the name of the filesystem volume mounted by the device is changed by the user.
+ */
+@property (nonatomic, readonly, copy, nullable) NSString* name IC_AVAILABLE(macos(10.4), ios(13.0));
 
 /*!
-    @property icon
-    @abstract ￼Icon image for the device.
+ @property productKind
+ @abstract ￼Type of the device. Possible values are: @"iPhone", @"iPod", @"Camera".
+ */
+@property (nonatomic, readonly, copy, nullable) NSString* productKind IC_AVAILABLE(macos(10.4), ios(13.0));
 
-*/
-@property(readonly,nullable)            CGImageRef            icon;
+/*!
+ @property icon
+ @abstract ￼Icon image for the device.
+ */
+@property (nonatomic, readonly, nullable) CGImageRef icon IC_AVAILABLE(macos(10.4), ios(13.0));
 
 /*!
-    @property capabilities
-    @abstract ￼The capabilities of the device as reported by the device module.
+ @property transportType
+ @abstract ￼The transport type used by the device. The possible values are: ICTransportTypeUSB or ICTransportTypeMassStorage.
+ */
+@property (nonatomic, readonly, copy, nullable) NSString* transportType IC_AVAILABLE(macos(10.4), ios(13.0));
 
-*/
-@property(readonly, nonnull)            NSArray<NSString*>*   capabilities;
+/*!
+ @property UUIDString
+ @abstract ￼A string representation of the Universally Unique ID of the device.
+ */
+@property (nonatomic, readonly, copy, nullable) NSString* UUIDString IC_AVAILABLE(macos(10.4), ios(13.0));
 
 /*!
-    @property modulePath
-    @abstract ￼Filesystem path of the device module that is associated with this device. Camera-specific capabilities are defined in ICCameraDevice.h and scanner-specific capabilities are defined in ICScannerDevice.h.
+ @property locationDescription
+ @abstract ￼A non-localized location description string for the device.
+ @discussion The value returned in one of the location description strings defined above, or location obtained from the Bonjour TXT record of a network device.
+ */
+@property (nonatomic, readonly, nullable) NSString* locationDescription IC_AVAILABLE(macos(10.4)) IC_UNAVAILABLE(ios);
 
-*/
-@property(readonly, nonnull)            NSString*             modulePath;
+/*!
+ @property hasOpenSession
+ @abstract ￼Indicates whether the device has an open session.
+ */
+@property (nonatomic, readonly) BOOL hasOpenSession IC_AVAILABLE(macos(10.4), ios(13.0));
 
 /*!
-    @property moduleVersion
-    @abstract ￼The bundle version of the device module associated with this device. This may change if an existing device module associated with this device is updated or a new device module for this device is installed.
+ @property userData
+ @abstract ￼Client convenience bookkeeping object retained by the framework.
+ */
+@property (nonatomic, readonly, nullable) NSMutableDictionary* userData IC_AVAILABLE(macos(10.4), ios(13.0));
 
-*/
-@property(readonly)             NSString*             moduleVersion;
+/*!
+ @property modulePath
+ @abstract ￼Filesystem path of the device module that is associated with this device. Camera-specific capabilities are defined in ICCameraDevice.h and scanner-specific capabilities are defined in ICScannerDevice.h.
+ */
+@property (nonatomic, readonly ) NSString* modulePath IC_AVAILABLE(macos(10.4)) IC_UNAVAILABLE(ios);
 
 /*!
-    @property moduleExecutableArchitecture
-    @abstract ￼Executable Architecture of the device module in control of this device. This is equal to a value as defined in NSBundle.h or CFBundle.h.
+ @property moduleVersion
+ @abstract ￼The bundle version of the device module associated with this device. This may change if an existing device module associated with this device is updated or a new device module for this device is installed.
+ */
+@property (nonatomic, readonly, nullable) NSString* moduleVersion IC_AVAILABLE(macos(10.4)) IC_UNAVAILABLE(ios);
 
-*/
-@property(readonly)                     int                   moduleExecutableArchitecture; 
+/*!
+ @property serialNumberString
+ @abstract ￼The serial number of the device. This will be NULL if the device does not provide a serial number.
+ */
+@property (nonatomic, readonly, nullable) NSString* serialNumberString IC_AVAILABLE(macos(10.4)) IC_UNAVAILABLE(ios);
 
 /*!
-    @property remote
-    @abstract ￼Indicates whether the device is a remote device published by Image Capture device sharing facility.
+ @property usbLocationID
+ @abstract ￼The USB location of which the device is occupying.
+ */
+@property (nonatomic, readonly) int usbLocationID IC_AVAILABLE(macos(10.4),ios(13.0));
 
-*/
-@property(readonly, getter=isRemote)    BOOL                  remote;
+/*!
+ @property usbProductID
+ @abstract ￼The USB PID associated with the device attached.
+ */
+@property (nonatomic, readonly) int usbProductID IC_AVAILABLE(macos(10.4),ios(13.0));
 
 /*!
-    @property shared
-    @abstract ￼Indicates whether the device is shared using the Image Capture device sharing facility. This value will change when sharing of this device is enabled or disabled.
+ @property usbVendorID
+ @abstract ￼The USB VID associated with the device attached.
+ */
+@property (nonatomic, readonly) int usbVendorID IC_AVAILABLE(macos(10.4),ios(13.0));
 
-*/
-@property(readonly, getter=isShared)    BOOL                  shared NS_DEPRECATED(10_4, 10_13, NA, NA);
+
+#pragma mark - Delegate API
 
 /*!
-    @property hasConfigurableWiFiInterface
-    @abstract ￼Indicates whether the device can be configured for use on a WiFi network.
+ @method requestOpenSession
+ @abstract This message requests to open a session on the device.
+ @discussion Make sure the receiver's delegate is set prior to sending this message; otherwise this message will be ignored. This request is completed when the delegate receives a "device:didOpenSessionWithError:" message. No more messages will be sent to the delegate if this request fails.
+ */
+- (void)requestOpenSession IC_AVAILABLE(macos(10.4), ios(13.0));
 
-*/
-@property(readonly)                     BOOL                  hasConfigurableWiFiInterface NS_DEPRECATED(10_4, 10_13, NA, NA);
+/*!
+ @method requestCloseSession
+ @abstract This message requests to close a previously opened session on this device.
+ @discussion This request is completed when the delegate receives a "device:didCloseSessionWithError:" message. This will be the last message sent to the delegate.
+ */
+- (void)requestCloseSession IC_AVAILABLE(macos(10.4), ios(13.0));
 
 /*!
-    @property transportType
-    @abstract ￼The transport type used by the device. The possible values are: ICTransportTypeUSB, ICTransportTypeFireWire, ICTransportTypeBluetooth, ICTransportTypeTCPIP, or ICTransportTypeMassStorage.
+ @method requestEject
+ @abstract Eject the media if permitted by the device, or disconnect from a remote device.
+ */
+- (void)requestEject IC_AVAILABLE(macos(10.4), ios(13.0));
 
-*/
-@property(readonly)             NSString*             transportType;
+#pragma mark - Block API
 
 /*!
-    @property usbLocationID
-    @abstract ￼The USB location ID of a USB device in the IOKit registry. This will be 0 for non-USB devices.
+ @method requestOpenSessionWithOptions:completion
+ @abstract This message requests to open a session on the device.
+ @discussion This request will execute the completion handler provided upon return.
+ */
+- (void)requestOpenSessionWithOptions:(NSDictionary<ICSessionOptions, id>*)options
+                           completion:(void (^)(NSError* _Nullable error))completion IC_AVAILABLE(macos(10.15), ios(13.0));
 
-*/
-@property(readonly)                     int                   usbLocationID;
+/*!
+ @method requestCloseSessionWithOptions:completion
+ @abstract This message requests to close a previously opened session on this device.
+ @discussion This request will execute the completion handler provided upon return. This will be the last message sent to the delegate.
+ */
+- (void)requestCloseSessionWithOptions:(NSDictionary<ICSessionOptions, id>*)options
+                            completion:(void (^)(NSError* _Nullable error))completion IC_AVAILABLE(macos(10.15), ios(13.0));
 
 /*!
-    @property usbProductID
-    @abstract ￼The USB product ID of a USB device in the IOKit registry. This will be 0 for non-USB devices.
+ @method requestEjectWithCompletion:
+ @abstract Eject the media, or disconnect the device - if permitted by the device.
+ @discussion This request will execute the completion handler provided upon return.
+ */
+- (void)requestEjectWithCompletion:(void (^)(NSError* _Nullable error))completion IC_AVAILABLE(macos(10.15), ios(13.0));
 
-*/
-@property(readonly)                     int                   usbProductID;
+#pragma mark - macOS only
 
 /*!
-    @property usbVendorID
-    @abstract ￼The USB vendor ID of a USB device in the IOKit registry. This will be 0 for non-USB devices.
-
-*/
-@property(readonly)                     int                   usbVendorID;
+ @property autolaunchApplicationPath
+ @abstract ￼Filesystem path of an application that is to be automatically launched when this device is added.
+ */
+@property (nonatomic, readwrite, copy, nullable) NSString* autolaunchApplicationPath IC_AVAILABLE(macos(10.4)) IC_UNAVAILABLE(ios);
 
 /*!
-    @property fwGUID
-    @abstract ￼The FireWire GUID of a FireWire device in the IOKit registry. This will be 0 for non-FireWire devices.
+ @property remote
+ @abstract ￼Indicates whether the device is a remote device published by Image Capture device sharing facility.
+ @property name
+ @abstract ￼Name of the device as reported by the device module or by the device transport when a device module is not in control of this device. This name may change if the device module overrides the default name of the device reported by the device's transport, or if the name of the filesystem volume mounted by the device is changed by the user.
+ */
+@property (readonly, getter=isRemote) BOOL remote IC_AVAILABLE(macos(10.4)) IC_UNAVAILABLE(ios);
 
-*/
-@property(readonly)                     long long             fwGUID;
+/*!
+ @property persistentIDString
+ @abstract ￼A string representation of the persistent ID of the device.
+ @method requestCloseSessionWithOptions
+ @abstract This message requests to open a session on the device.
+ @discussion This request will execute the completion handler provided upon return.
+ */
+@property (nonatomic, readonly, nullable) NSString* persistentIDString IC_AVAILABLE(macos(10.4)) IC_UNAVAILABLE(ios);
 
 /*!
-    @property serialNumberString
-    @abstract ￼The serial number of the device. This will be NULL if the device does not provide a serial number.
+ @method requestSendMessage:outData:maxReturnDataSize:sendMessageDelegate:didSendMessageSelector:contextInfo:
+ @abstract This method asynchronously sends an arbitrary message with optional data to a device.
+ @discussion This method allows developers to send a private message from a client application to a device module. This method is the functional equivalent of calling ICAObjectSendMessage() found in ImageCaptureCore.framework, which has been deprecated in Mac OS X 10.6. The response to this command will be delivered using didSendMessageSelector of sendMessageDelegate. The didSendMessageSelector should have the same signature as: - (void)didSendMessage:(UInt32)messageCode inData:(NSData*)data error:(NSError*)error contextInfo:(void*)contextInfo. The content of error returned should be examined to determine if the request completed successfully. NOTE: This method SHOULD NOT BE USED to send PTP pass-through commands to a PTP camera. Please refer to 'requestSendPTPCommand:outData:sendCommandDelegate:sendCommandDelegate:contextInfo:' defined in ICCameraDevice.h for sending PTP pass-through commands.
+ */
+- (void)requestSendMessage:(unsigned int)messageCode outData:(NSData*)data maxReturnedDataSize:(unsigned int)maxReturnedDataSize sendMessageDelegate:(id)sendMessageDelegate didSendMessageSelector:(SEL)selector contextInfo:(void*)contextInfo IC_AVAILABLE(macos(10.4)) IC_UNAVAILABLE(ios);
 
-*/
-@property(readonly,nullable)            NSString*             serialNumberString;
+#pragma mark - Deprecated
 
 /*!
-    @property locationDescription
-    @abstract ￼A non-localized location description string for the device.
-    @discussion The value returned in one of the location description strings defined above, or location obtained from the Bonjour TXT record of a network device.
+ @method requestEjectOrDisconnect
+ @abstract Eject the media if permitted by the device, or disconnect from a remote device.
+ */
+- (void)requestEjectOrDisconnect IC_DEPRECATED_WITH_REPLACEMENT("Use requestEject, or requestEjectWithCompletion:", macos(10.4,10.15)) IC_UNAVAILABLE(ios);
 
-*/
-@property(readonly,nullable)            NSString*             locationDescription;
+/*!
+ @method requestYield
+ @abstract This message requests the device module in control of this device to yield control.
+ @discussion This message should be used only if the client is planning on communicating with the device directly. The device module may not yield control of the device if it has an open session.
+ */
+- (void)requestYield IC_DEPRECATED("Requesting a device yield is no longer avaialble", macos(10.4,10.15)) IC_UNAVAILABLE(ios);
 
 /*!
-    @property hasOpenSession
-    @abstract ￼Indicates whether the device has an open session.
+ @method moduleExecutableArchitecture
+ @abstract Reports the device module servicing the requests executable architecture.
+ */
+@property (readonly) int moduleExecutableArchitecture IC_DEPRECATED("Module executable architecture is no longer available",macos(10.4,10.15)) IC_UNAVAILABLE(ios);
 
-*/
-@property(readonly)                     BOOL                  hasOpenSession;
+@end
 
+//------------------------------------------------------------------------------------------------------------- ICDeviceDelegate
 /*!
-    @property UUIDString
-    @abstract ￼A string representation of the Universally Unique ID of the device.
+ @protocol ICDeviceDelegate <NSObject>
+ @abstract A delegate of ICDevice must conform to ICDeviceDelegate protocol.
+ */
 
-*/
-@property(readonly,nullable)            NSString*             UUIDString;
+@protocol ICDeviceDelegate <NSObject>
+
+@required
 
 /*!
-    @property persistentIDString
-    @abstract ￼A string representation of the persistent ID of the device.
+ @method device:didCloseSessionWithError:
+ @abstract This message is sent when a session is closed on a device.
+ @discussion This message completes the process initiated by the message "requestCloseSession" sent to the device object. This message is also sent if the device module in control of the device ceases to control the device.
+ */
+- (void)device:(ICDevice*)device didCloseSessionWithError:(NSError*)error IC_AVAILABLE(macos(10.4),ios(13.0));
+
+/*!
+ @method didRemoveDevice:
+ @abstract This message is sent to the delegate to inform that a device has been removed.
+ */
+- (void)didRemoveDevice:(ICDevice*)device IC_AVAILABLE(macos(10.4),ios(13.0));
+
+/*!
+ @method device:didOpenSessionWithError:
+ @abstract This message is sent when a session is opened on a device.
+ @discussion This message completes the process initiated by the message "requestOpenSession" sent to the device object.
+ */
+- (void)device:(ICDevice*)device didOpenSessionWithError:(NSError* _Nullable) error IC_AVAILABLE(macos(10.4),ios(13.0));
 
-*/
-@property(readonly,nullable)            NSString*             persistentIDString;
+@optional
 
 /*!
-    @property buttonPressed
-    @abstract ￼A string object with one of the ICButtonType* values defined above.
+ @method deviceDidBecomeReady:
+ @abstract This message is sent when the device is ready to receive requests.
+ */
+- (void)deviceDidBecomeReady:(ICDevice*)device IC_AVAILABLE(macos(10.4),ios(13.0));
 
-*/
-@property(readonly)             NSString*             buttonPressed;
 
 /*!
-    @property autolaunchApplicationPath
-    @abstract ￼Filesystem path of an application that is to be automatically launched when this device is added.
-
-*/
-@property(readwrite,copy,nullable)      NSString*             autolaunchApplicationPath;
+ @method deviceDidChangeName:
+ @abstract This message is sent if the name of a device changes.
+ @discussion This happens if the device module overrides the default name of the device reported by the device's transport layer, or if the name of the filesystem volume mounted by the device is changed by the user.
+ */
+- (void)deviceDidChangeName:(ICDevice*)device IC_AVAILABLE(macos(10.4)) IC_UNAVAILABLE(ios);
 
 /*!
-    @property userData
-    @abstract ￼A mutable dictionary to store arbitrary key-value pairs associated with a device object. This can be used by view objects that bind to this object to store "house-keeping" information.
+ @method device:didReceiveStatusInformation:
+ @abstract This message is sent to the device delegate when status information is received from a device.
+ @discussion The 'status' dictionary contains two keys, ICStatusNotificationKey and ICLocalizedStatusNotificationKey, which are defined above.  Status information keys are located in their respective ICDevice type class header. */
+- (void)device:(ICDevice*)device didReceiveStatusInformation:( NSDictionary<ICDeviceStatus,id>*)status IC_AVAILABLE(macos(10.4),ios(13.0));
 
-*/
-@property(readonly,nullable)            NSMutableDictionary*  userData;
+/*!
+ @method device:didEncounterError:
+ @abstract This message is sent to the device delegate a device encounters an error.
+ */
+- (void)device:(ICDevice*)device didEncounterError:(NSError* _Nullable) error IC_AVAILABLE(macos(10.4),ios(13.0));
 
-/*! 
-  @method requestOpenSession:
-  @abstract This message requests to open a session on the device. A client MUST open a session on a device in order to use the device.
-  @discussion Make sure the receiver's delegate is set prior to sending this message; otherwise this message will be ignored. This request is completed when the delegate receives a "device:didOpenSessionWithError:" message. No more messages will be sent to the delegate if this request fails.
-*/
-- (void)requestOpenSession;
+/*!
+ @method device:didEjectWithError:
+ @abstract This message is sent to the device delegate when the eject has completed.
+ */
+- (void)device:(ICDevice*)device didEjectWithError:(NSError* _Nullable) error IC_AVAILABLE(macos(10.4),ios(13.0));
 
-/*! 
-  @method requestCloseSession
-  @abstract This message requests to close a previously opened session on this device.
-  @discussion This request is completed when the delegate receives a "device:didCloseSessionWithError:" message. This will be the last message sent to the delegate.
-*/
-- (void)requestCloseSession;
+#pragma mark - ICDeviceDelegate Deprecated
 
-/*! 
-  @method requestYield
-  @abstract This message requests the device module in control of this device to yield control.
-  @discussion This message should be used only if the client is planning on communiting with the device directly. The device module may not yield control of the device if it has an open session.
-*/
-- (void)requestYield;
+/*!
+ @method deviceDidChangeSharingState:
+ @abstract This message is sent when the sharing state of a device has changes.
+ @discusson Any Image Capture client application can choose to share the device over the network using the sharing or webSharing facility in Image Capture.
+ */
+- (void)deviceDidChangeSharingState:(ICDevice*)device IC_AVAILABLE(macos(10.4)) IC_UNAVAILABLE(ios);
 
-/*! 
-  @method requestSendMessage:outData:maxReturnDataSize:sendMessageDelegate:didSendMessageSelector:contextInfo:
-  @abstract This method asynchronously sends an arbitrary message with optional data to a device.
-  @discussion This method allows developers to send a private message from a client application to a device module. This method is the functional equivalent of calling ICAObjectSendMessage() found in ImageCapture.framework, which has been deprecated in Mac OS X 10.6. The response to this command will be delivered using didSendMessageSelector of sendMessageDelegate. The didSendMessageSelector should have the same signature as: - (void)didSendMessage:(UInt32)messageCode inData:(NSData*)data error:(NSError*)error contextInfo:(void*)contextInfo. The content of error returned should be examined to determine if the request completed successfully. NOTE: This method SHOULD NOT BE USED to send PTP pass-through commands to a PTP camera. Please refer to 'requestSendPTPCommand:outData:sendCommandDelegate:sendCommandDelegate:contextInfo:' defined in ICCameraDevice.h for sending PTP pass-through commands.
-*/
-- (void)requestSendMessage:(unsigned int)messageCode outData:(NSData*)data maxReturnedDataSize:(unsigned int)maxReturnedDataSize sendMessageDelegate:(id)sendMessageDelegate didSendMessageSelector:(SEL)selector contextInfo:(nullable void*)contextInfo;
+@end
 
-/*! 
-  @method requestEjectOrDisconnect
-  @abstract Eject the media if permitted by the device, or disconnect from a remote device.
-*/
-- (void)requestEjectOrDisconnect;
 
-NS_ASSUME_NONNULL_END
 
-@end
+CF_ASSUME_NONNULL_END
 
-//------------------------------------------------------------------------------------------------------------------------------
diff -ruN /tmp/70810-24984/ImageCaptureCore.framework/Headers/ICDeviceBrowser.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/ImageCaptureCore.framework/Headers/ICDeviceBrowser.h
--- /tmp/70810-24984/ImageCaptureCore.framework/Headers/ICDeviceBrowser.h	2019-06-05 16:45:55.000000000 -0700
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/ImageCaptureCore.framework/Headers/ICDeviceBrowser.h	2019-06-01 22:40:26.000000000 -0700
@@ -3,7 +3,7 @@
 //  ICDeviceBrowser.h
 //  ImageCaptureCore
 //
-//  Copyright (c) 2008 Apple, Inc., all rights reserved.
+//  Copyright (c) 2008-2019 Apple, Inc., all rights reserved.
 //
 //  Best viewed with the following settings: Tab width 4, Indent width 2, Wrap lines, Indent wrapped lines by 3, Page guide 128.
 //
@@ -12,18 +12,21 @@
 #pragma once
 
 /*!
-    @header ICDeviceBrowser
-    @discussion The ICDeviceBrowser object is used to find devices such as digital cameras and scanners that are supported by Image Capture. These device may be directly attached to the USB or FireWire bus on the host computer or available over a TCP/IP network. This object communicates with an Image Capture agent process asynchronously to accomplish this.
+  @header ICDeviceBrowser
+  @discussion The ICDeviceBrowser object is used to discover devices that vend media to Image Capture.
 */
 
+#import <ImageCaptureCore/ImageCapturePlatform.h>
 #import <ImageCaptureCore/ICDevice.h>
 
 //------------------------------------------------------------------------------------------------------------------------------
 // Forward declarations
 
+@class ICDevice;
+@class ICCameraDevice;
 @class ICDeviceBrowser;
 
-CF_ASSUME_NONNULL_BEGIN
+NS_ASSUME_NONNULL_BEGIN
 
 //------------------------------------------------------------------------------------------------------ ICDeviceBrowserDelegate
 /*!
@@ -40,14 +43,14 @@
   @abstract This message is sent to the delegate to inform that a device has been added.
   @discussion If several devices are found during the initial search, then this message is sent once for each device with the value of 'moreComing' set to YES in each message except the last one.
 */
-- (void)deviceBrowser:(ICDeviceBrowser*)browser didAddDevice:(ICDevice*)device moreComing:(BOOL)moreComing;
+- (void)deviceBrowser:(ICDeviceBrowser*)browser didAddDevice:(ICDevice*)device moreComing:(BOOL)moreComing IC_AVAILABLE(macos(10.4),ios(13.0));
 
 /*!
   @method deviceBrowser:didRemoveDevice:moreGoing:
   @abstract This message is sent to the delegate to inform that a device has been removed.
   @discussion If several devices are removed at the same time, then this message is sent once for each device with the value of 'moreGoing' set to YES in each message except the last one.
 */
-- (void)deviceBrowser:(ICDeviceBrowser*)browser didRemoveDevice:(ICDevice*)device moreGoing:(BOOL)moreGoing;
+- (void)deviceBrowser:(ICDeviceBrowser*)browser didRemoveDevice:(ICDevice*)device moreGoing:(BOOL)moreGoing IC_AVAILABLE(macos(10.4),ios(13.0));
 
 @optional
 
@@ -56,7 +59,7 @@
   @abstract This message is sent if the name of a device changes.
   @discussion This happens if the device module overrides the default name of the device reported by the device's transport layer, or if the name of the filesystem volume mounted by the device is changed by the user.
 */
-- (void)deviceBrowser:(ICDeviceBrowser*)browser deviceDidChangeName:(ICDevice*)device;
+- (void)deviceBrowser:(ICDeviceBrowser*)browser deviceDidChangeName:(ICDevice*)device IC_AVAILABLE(macos(10.4),ios(13.0));
 
 /*!
   @method deviceBrowser:deviceDidChangeSharingState:
@@ -70,15 +73,14 @@
   @abstract This message is sent when an event that occurred on the device may be of interest to the client application.
   @discussion In Mac OS X 10.6, this message is sent when a button is pressed on a device and the current application is the target for that button press. In the case of the button-press event, if a session is open on the device, this message will not be sent to the browser delegate, instead the message 'device:didReceiveButtonPress:' is sent to the device delegate.
 */
-- (void)deviceBrowser:(ICDeviceBrowser*)browser requestsSelectDevice:(ICDevice*)device;
+- (void)deviceBrowser:(ICDeviceBrowser*)browser requestsSelectDevice:(ICDevice*)device IC_AVAILABLE(macos(10.4));
 
-@optional
 /*!
   @method deviceBrowserDidEnumerateLocalDevices:
   @abstract This message is sent after the device browser completes sending 'deviceBrowser:didAddDevice:moreComing:' message for all local devices.
   @discusson Detecting locally connected devices (USB and FireWire devices) is faster than detecting devices connected using a network protocol. An Image Capture client application may use this message to update its user interface to let the user know that it has completed looking for locally connected devices and then start looking for network devices.
 */
-- (void)deviceBrowserDidEnumerateLocalDevices:(ICDeviceBrowser*)browser;
+- (void)deviceBrowserDidEnumerateLocalDevices:(ICDeviceBrowser*)browser IC_AVAILABLE(macos(10.4));
 
 @end
 
@@ -87,7 +89,7 @@
   @class ICDeviceBrowser
   @abstract The ICDeviceBrowser object is used to find devices such as digital cameras and scanners that are supported by Image Capture. These device may be directly attached to the USB or FireWire bus on the host computer, or available over a TCP/IP network. This object communicates with an Image Capture agent process asynchronously to accomplish this.
 */
-IMAGECAPTURE_CLASS_AVAILABLE( 10_4, NA )
+IC_AVAILABLE(macos(10.4), ios(13.0))
 @interface ICDeviceBrowser : NSObject
 {
 @private
@@ -110,43 +112,41 @@
   @property browsedDeviceTypeMask
   @abstract A mask whose set bits indicate the type of device(s) being browsed after the receiver receives the start message. This property can be changed while the browser is browsing for devices. This property can be constructed by OR'd values of ICDeviceTypeMask with values of ICDeviceLocationTypeMask.
 */
-@property (readwrite) ICDeviceTypeMask browsedDeviceTypeMask;
+@property (readwrite) ICDeviceTypeMask browsedDeviceTypeMask IC_AVAILABLE(macos(10.4)) IC_UNAVAILABLE(ios);
 
 /*!
   @property devices
   @abstract All devices found by the browser. This property will change as devices appear and disappear. This array is empty before the first invocation of the delegate method 'deviceBrowser:didAddDevice:moreComing:'.
 */
-@property (readonly, nullable) NSArray<ICDevice*>* devices;
+@property (readonly, nullable) NSArray<ICDevice*>* devices IC_AVAILABLE(macos(10.4),ios(13.0));
 
 /*!
-    @method preferredDevice
-    @abstract This method returns a device object that should be selected by the client application when it is launched.
-    @discussion If the client application that calls this method is the auto-launch application associated with a device and that device is the last device attached (through USB, FireWire or network), then that device will be the preferred device. The best place to call this method is in the implmentation of the ICDeviceBrowser delegate method "deviceBrowser:didAddDevice:moreComing:", if the "moreComing" parameter passed to the delegate is "NO"; or in the delegate method "deviceBrowserDidEnumerateLocalDevices:".
+  @method preferredDevice
+  @abstract This method returns a device object that should be selected by the client application when it is launched.
+  @discussion If the client application that calls this method is the auto-launch application associated with a device and that device is the last device attached (through USB, FireWire or network), then that device will be the preferred device. The best place to call this method is in the implmentation of the ICDeviceBrowser delegate method "deviceBrowser:didAddDevice:moreComing:", if the "moreComing" parameter passed to the delegate is "NO"; or in the delegate method "deviceBrowserDidEnumerateLocalDevices:".
 */
-- (nullable ICDevice*)preferredDevice;
+- (nullable ICDevice*)preferredDevice IC_AVAILABLE(macos(10.4)) IC_UNAVAILABLE(ios);
 
 /*!
   @method init
   @abstract This is the designated initializer.
 */
-- (id)init;
+- (id)init IC_AVAILABLE(macos(10.4),ios(13.0));
 
 /*!
   @method start:
   @abstract This message tells the receiver to start looking for devices.
   @discussion Make sure that the receiver's delegate is set prior to sending this message; otherwise this message will be ignored. The messages the delegate can expect to receive are described by ICDeviceBrowserDelegate protocol.
 */
-- (void)start;
+- (void)start IC_AVAILABLE(macos(10.4),ios(13.0));
 
 /*!
   @method stop:
   @abstract This method tells the receiver to stop looking for devices.
   @discussion This will free all device instances that are not in use.
 */
-- (void)stop;
-
-CF_ASSUME_NONNULL_END
+- (void)stop IC_AVAILABLE(macos(10.4),ios(13.0));
 
 @end
 
-//------------------------------------------------------------------------------------------------------------------------------
+NS_ASSUME_NONNULL_END
diff -ruN /tmp/70810-24984/ImageCaptureCore.framework/Headers/ICScannerBandData.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/ImageCaptureCore.framework/Headers/ICScannerBandData.h
--- /tmp/70810-24984/ImageCaptureCore.framework/Headers/ICScannerBandData.h	2019-06-05 16:45:55.000000000 -0700
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/ImageCaptureCore.framework/Headers/ICScannerBandData.h	2019-05-23 22:31:23.000000000 -0700
@@ -12,117 +12,90 @@
 #pragma once
 
 #import <ImageCaptureCore/ICScannerFunctionalUnits.h>
+#import <ImageCaptureCore/ImageCapturePlatform.h>
 
 //------------------------------------------------------------------------------------------------------------ ICScannerBandData
 
-IMAGECAPTURE_CLASS_AVAILABLE( 10_4, NA )
+IC_AVAILABLE(macos(10.4)) IC_UNAVAILABLE(ios)
 @interface ICScannerBandData : NSObject
-{
-    NSUInteger              _fullImageWidth;
-    NSUInteger              _fullImageHeight;
-    NSUInteger              _bitsPerPixel;
-    NSUInteger              _bitsPerComponent;
-    NSUInteger              _numComponents;
-    BOOL                    _bigEndian;
-    ICScannerPixelDataType  _pixelDataType;
-    NSString*               _colorSyncProfilePath;
-    NSUInteger              _bytesPerRow;
-    NSUInteger              _dataStartRow;
-    NSUInteger              _dataNumRows;
-    NSUInteger              _dataSize;
-    NSData*                 _dataBuffer;
-}
 
 /*!
  @property fullImageWidth
  @abstract Describes the full image width of the banded image.
- 
- */
-@property(readonly)                         NSUInteger              fullImageWidth;
+*/
+@property(readonly)                         NSUInteger              fullImageWidth IC_AVAILABLE(macos(10.4)) IC_UNAVAILABLE(ios);
 
 /*!
  @property fullImageHeight
  @abstract Describes the full image height of the banded image.
- 
- */
-@property(readonly)                         NSUInteger              fullImageHeight;
+*/
+@property(readonly)                         NSUInteger              fullImageHeight IC_AVAILABLE(macos(10.4)) IC_UNAVAILABLE(ios);
 
 /*!
  @property bitsPerPixel
  @abstract Describes the number of bits per pixel for banded the image.
- 
- */
-@property(readonly)                         NSUInteger              bitsPerPixel;
+*/
+@property(readonly)                         NSUInteger              bitsPerPixel IC_AVAILABLE(macos(10.4)) IC_UNAVAILABLE(ios);
 
 /*!
  @property bitsPerComponent
  @abstract Describes the number of bits per component for the banded image.
- 
- */
-@property(readonly)                         NSUInteger              bitsPerComponent;
+*/
+@property(readonly)                         NSUInteger              bitsPerComponent IC_AVAILABLE(macos(10.4)) IC_UNAVAILABLE(ios);
 
 /*!
  @property numComponents
  @abstract Describes how many components are contained within the banded image.
- 
- */
-@property(readonly)                         NSUInteger              numComponents;
+*/
+@property(readonly)                         NSUInteger              numComponents IC_AVAILABLE(macos(10.4)) IC_UNAVAILABLE(ios);
 
 /*!
  @property bigEndian
  @abstract Describes if the banded image data is reported in big endian.
- 
- */
-@property(readonly,getter=isBigEndian)      BOOL                    bigEndian;
+*/
+@property(readonly,getter=isBigEndian)      BOOL                    bigEndian IC_AVAILABLE(macos(10.4)) IC_UNAVAILABLE(ios);
 
 /*!
  @property pixelDataType
  @abstract Type of pixel data that is contained in the band.
- 
- */
-@property(readonly)                         ICScannerPixelDataType  pixelDataType;
+*/
+@property(readonly)                         ICScannerPixelDataType  pixelDataType IC_AVAILABLE(macos(10.4)) IC_UNAVAILABLE(ios);
 
 /*!
  @property colorSyncProfilePath
  @abstract Returns the path to the color profile matching the banded data.
- 
- */
-@property(readonly, retain, nullable)       NSString*               colorSyncProfilePath;
+*/
+@property(readonly, retain, nullable)       NSString*               colorSyncProfilePath IC_AVAILABLE(macos(10.4)) IC_UNAVAILABLE(ios);
 
 /*!
  @property bytesPerRow
  @abstract Descries how many bytes are in each image band row.
- 
- */
-@property(readonly)                         NSUInteger              bytesPerRow;
+*/
+@property(readonly)                         NSUInteger              bytesPerRow IC_AVAILABLE(macos(10.4)) IC_UNAVAILABLE(ios);
 
 /*!
  @property dataStartRow
  @abstract Describes the start row of the image band.
- 
- */
-@property(readonly)                         NSUInteger              dataStartRow;
+*/
+@property(readonly)                         NSUInteger              dataStartRow IC_AVAILABLE(macos(10.4)) IC_UNAVAILABLE(ios);
 
 /*!
  @property dataNumRows
  @abstract Describes the number of rows contained in the image band.
- 
- */
-@property(readonly)                         NSUInteger              dataNumRows;
+*/
+@property(readonly)                         NSUInteger              dataNumRows IC_AVAILABLE(macos(10.4)) IC_UNAVAILABLE(ios);
 
 /*!
  @property dataSize
  @abstract Describes the actual data size of the image band buffer.
- 
- */
-@property(readonly)                         NSUInteger              dataSize;
+*/
+@property(readonly)                         NSUInteger              dataSize IC_AVAILABLE(macos(10.4)) IC_UNAVAILABLE(ios);
 
 /*!
  @property dataBuffer
  @abstract The pointer to the data buffer object.
- 
- */
-@property(readonly, retain, nullable)       NSData*                 dataBuffer;
+*/
+@property(readonly, retain, nullable)       NSData*                 dataBuffer IC_AVAILABLE(macos(10.4)) IC_UNAVAILABLE(ios);
 
 @end
 
diff -ruN /tmp/70810-24984/ImageCaptureCore.framework/Headers/ICScannerDevice.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/ImageCaptureCore.framework/Headers/ICScannerDevice.h
--- /tmp/70810-24984/ImageCaptureCore.framework/Headers/ICScannerDevice.h	2019-06-05 16:45:55.000000000 -0700
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/ImageCaptureCore.framework/Headers/ICScannerDevice.h	2019-06-01 22:38:35.000000000 -0700
@@ -12,38 +12,85 @@
 #pragma once
 
 /*!
-    @header ICScannerDevice
+  @header ICScannerDevice
     ICScannerDevice is a concrete subclass of ICDevice class. ICDeviceBrowser creates instances of this class. In this release, an instance of ICScannerDevice class is intended to be used by the IKScannerDeviceView object. The IKScannerDeviceView class encapsulates the complexities of setting scan parameters, performing scans and saving the result. The developer should consider using IKScannerDeviceView instead of building their own views using the ICScannerDevice object.
 */
 
 #import <ImageCaptureCore/ICDevice.h>
 #import <ImageCaptureCore/ICScannerFunctionalUnits.h>
 #import <ImageCaptureCore/ICScannerBandData.h>
+#import <ImageCaptureCore/ImageCapturePlatform.h>
 
-CF_ASSUME_NONNULL_BEGIN
+NS_ASSUME_NONNULL_BEGIN
+
+//------------------------------------------------------------------------------------------------------------------------------
+// Constants used to identify button-press on a device.
+/*!
+ @const      ICButtonTypeScan
+ @abstract   ICButtonTypeScan
+ @discussion Indicates that the "Scan" button on the device was pressed.
+ */
+IMAGECAPTURE_EXTERN NSString *const ICButtonTypeScan IC_AVAILABLE(macos(10.4)) IC_UNAVAILABLE(ios);
+
+/*!
+ @const      ICButtonTypeMail
+ @abstract   ICButtonTypeMail
+ @discussion Indicates that the "Mail" button on the device was pressed.
+ */
+IMAGECAPTURE_EXTERN NSString *const ICButtonTypeMail IC_AVAILABLE(macos(10.4)) IC_UNAVAILABLE(ios);
+
+/*!
+ @const      ICButtonTypeCopy
+ @abstract   ICButtonTypeCopy
+ @discussion Indicates that the "Copy" button on the device was pressed.
+ */
+IMAGECAPTURE_EXTERN NSString *const ICButtonTypeCopy IC_AVAILABLE(macos(10.4)) IC_UNAVAILABLE(ios);
+
+/*!
+ @const      ICButtonTypeWeb
+ @abstract   ICButtonTypeWeb
+ @discussion Indicates that the "Web" button on the device was pressed.
+ */
+IMAGECAPTURE_EXTERN NSString *const ICButtonTypeWeb IC_AVAILABLE(macos(10.4)) IC_UNAVAILABLE(ios);
+
+/*!
+ @const      ICButtonTypePrint
+ @abstract   ICButtonTypePrint
+ @discussion Indicates that the "Print" button on the device was pressed.
+ */
+IMAGECAPTURE_EXTERN NSString *const ICButtonTypePrint IC_AVAILABLE(macos(10.4)) IC_UNAVAILABLE(ios);
+
+/*!
+ @const      ICButtonTypeTransfer
+ @abstract   ICButtonTypeTransfer
+ @discussion Indicates that the "Transfer" button on the device was pressed.
+ */
+
+
+IMAGECAPTURE_EXTERN NSString *const ICButtonTypeTransfer IC_AVAILABLE(macos(10.4)) IC_UNAVAILABLE(ios);
 
 //------------------------------------------------------------------------------------------------------------------------------
 // Constants used for device status notifications.
 /*!
-    @const      ICScannerStatusWarmingUp
-    @abstract   ICScannerStatusWarmingUp
-    @discussion A non-localized notification string to indicate that the scanner is warming up.
+  @const      ICScannerStatusWarmingUp
+  @abstract   ICScannerStatusWarmingUp
+  @discussion A non-localized notification string to indicate that the scanner is warming up.
 */
-IMAGECAPTURE_EXTERN NSString* const ICScannerStatusWarmingUp;
+IMAGECAPTURE_EXTERN NSString* const ICScannerStatusWarmingUp IC_AVAILABLE(macos(10.4)) IC_UNAVAILABLE(ios);
 
 /*!
-    @const      ICScannerStatusWarmUpDone
-    @abstract   ICScannerStatusWarmUpDone
-    @discussion A non-localized notification string to indicate that the scanner has warmed up.
+  @const      ICScannerStatusWarmUpDone
+  @abstract   ICScannerStatusWarmUpDone
+  @discussion A non-localized notification string to indicate that the scanner has warmed up.
 */
-IMAGECAPTURE_EXTERN NSString* const ICScannerStatusWarmUpDone;
+IMAGECAPTURE_EXTERN NSString* const ICScannerStatusWarmUpDone IC_AVAILABLE(macos(10.4)) IC_UNAVAILABLE(ios);
 
 /*!
-    @const      ICScannerStatusRequestsOverviewScan
-    @abstract   ICScannerStatusRequestsOverviewScan
-    @discussion A non-localized notification string to indicate that the scanner is requesting an overview scan to be performed.
+  @const      ICScannerStatusRequestsOverviewScan
+  @abstract   ICScannerStatusRequestsOverviewScan
+  @discussion A non-localized notification string to indicate that the scanner is requesting an overview scan to be performed.
 */
-IMAGECAPTURE_EXTERN NSString* const ICScannerStatusRequestsOverviewScan;
+IMAGECAPTURE_EXTERN NSString* const ICScannerStatusRequestsOverviewScan IC_AVAILABLE(macos(10.4)) IC_UNAVAILABLE(ios);
 
 //-------------------------------------------------------------------------------------------------------------------- Constants
 /*!
@@ -53,12 +100,10 @@
   @constant ICScannerTransferModeMemoryBased Transfer the scan as data.
 */
 
-IMAGECAPTURE_ENUM_AVAILABLE( 10_7, NA )
 typedef NS_ENUM( NSUInteger, ICScannerTransferMode ) {
     ICScannerTransferModeFileBased   = 0,
     ICScannerTransferModeMemoryBased = 1
-
-};
+} IC_AVAILABLE(macos(10.7)) IC_UNAVAILABLE(ios);
 
 //--------------------------------------------------------------------------------------------------------- Forward Declarations
 
@@ -71,6 +116,7 @@
   @discussion The ICScannerDeviceDelegate protocol inherits from the ICDeviceDelegate protocol.
 */
 
+IC_AVAILABLE(macos(10.4)) IC_UNAVAILABLE(ios)
 @protocol ICScannerDeviceDelegate <ICDeviceDelegate>
 
 @optional
@@ -80,49 +126,49 @@
   @abstract This message is sent when another client closes an open session on the scanner.
   @discusson Scanners require exclusive access, only one client can open a session on a scanner. The scanner is available if it does not have a session opened by another client. Attempting to open a session on a scanner that already has an open session for another client will result in an error. A client that wants to open a session on a scanner as soon as it is available should implement this method and send "requestOpenSession" message to scanner object from that method.
 */
-- (void)scannerDeviceDidBecomeAvailable:(ICScannerDevice*)scanner;
+- (void)scannerDeviceDidBecomeAvailable:(ICScannerDevice*)scanner IC_AVAILABLE(macos(10.4)) IC_UNAVAILABLE(ios);
 
 /*!
   @method scannerDevice:didSelectFunctionalUnit:error:
   @abstract This message is sent when a functional unit is selected on the scanner device.
   @discusson A functional unit is selected immediately after the scanner device is instantiated and in response to "requestSelectFunctionalUnit:" message.
 */
-- (void)scannerDevice:(ICScannerDevice*)scanner didSelectFunctionalUnit:(ICScannerFunctionalUnit*)functionalUnit error:(nullable NSError*)error;
+- (void)scannerDevice:(ICScannerDevice*)scanner didSelectFunctionalUnit:(ICScannerFunctionalUnit*)functionalUnit error:(nullable NSError*)error IC_AVAILABLE(macos(10.4)) IC_UNAVAILABLE(ios);
 
 /*!
   @method scannerDevice:didScanToURL:data:
   @abstract This message is sent when the scanner device receives the requested scan. If selectedFunctionalUnit is a document feeder, then this message will be sent once for each scanned page.
   @discusson This method has been deprecated and superceded by the didScanToURL: method for file based transfer, along with the didScanToBandData: for memory based transfer.
 */
-- (void)scannerDevice:(ICScannerDevice*)scanner didScanToURL:(NSURL*)url data:(NSData*)data NS_DEPRECATED( 10_6, 10_7, NA, NA );
+- (void)scannerDevice:(ICScannerDevice*)scanner didScanToURL:(NSURL*)url data:(NSData*)data IC_DEPRECATED("Use didScanToURL: for file URLs and didScanToBandData: for memory based transfers",macos(10.6,10.7)) IC_UNAVAILABLE(ios);
 
 /*!
  @method scannerDevice:didScanToURL:
  @abstract This message is sent when the scanner device receives the requested scan. If selectedFunctionalUnit is a document feeder, then this message will be sent once for each scanned page.
  @discusson This message is sent when the scanner device receives the requested scan. If selectedFunctionalUnit is a document feeder, then this message will be sent once for each scanned page.
  */
-- (void)scannerDevice:(ICScannerDevice*)scanner didScanToURL:(NSURL*)url;
+- (void)scannerDevice:(ICScannerDevice*)scanner didScanToURL:(NSURL*)url IC_AVAILABLE(macos(10.7)) IC_UNAVAILABLE(ios);
 
 /*!
  @method scannerDevice:didScanToBandData:
  @abstract This message is sent when the scanner device receives the requested scan progress notification and a band of data is sent for each notification received.
  @discusson In memory transfer mode, this will send a band of size that has been selected by the client via the maxMemoryBandSize property.
  */
-- (void)scannerDevice:(ICScannerDevice*)scanner didScanToBandData:(ICScannerBandData*)data;
+- (void)scannerDevice:(ICScannerDevice*)scanner didScanToBandData:(ICScannerBandData*)data IC_AVAILABLE(macos(10.7)) IC_UNAVAILABLE(ios);
 
 /*!
   @method scannerDevice:didCompleteOverviewScanWithError:
   @abstract This message is sent after the scanner device completes an overview scan.
   @discusson This message is sent after the scanner device completes an overview scan.
 */
-- (void)scannerDevice:(ICScannerDevice*)scanner didCompleteOverviewScanWithError:(nullable NSError*)error;
+- (void)scannerDevice:(ICScannerDevice*)scanner didCompleteOverviewScanWithError:(nullable NSError*)error IC_AVAILABLE(macos(10.4)) IC_UNAVAILABLE(ios);
 
 /*!
   @method scannerDevice:didCompleteScanWithError:
   @abstract This message is sent after the scanner device completes a scan.
   @discusson This message is sent after the scanner device completes a scan.
 */
-- (void)scannerDevice:(ICScannerDevice*)scanner didCompleteScanWithError:(nullable NSError*)error;
+- (void)scannerDevice:(ICScannerDevice*)scanner didCompleteScanWithError:(nullable NSError*)error IC_AVAILABLE(macos(10.4)) IC_UNAVAILABLE(ios);
 
 @end
 
@@ -133,6 +179,7 @@
   @discussion In this release, an instance of ICScannerDevice class is intended to be used by the ICScannerDeviceView object. The ICScannerDeviceView class encapsulates the complexities of setting scan parameters, performing scans and saving the result. The developer should consider using ICScannerDeviceView instead of building their own views using the ICScannerDevice object.
 */
 __attribute__((visibility("default")))
+IC_AVAILABLE(macos(10.4)) IC_UNAVAILABLE(ios)
 @interface ICScannerDevice : ICDevice
 {
 @private
@@ -140,62 +187,55 @@
 }
 
 /*!
-    @property availableFunctionalUnitTypes
-    @abstract ￼An array of functional unit types available on this scanner device. This is an array of NSNumber objects whose values are of type ICScannerFunctionalUnitType.
-
+  @property availableFunctionalUnitTypes
+  @abstract ￼An array of functional unit types available on this scanner device. This is an array of NSNumber objects whose values are of type ICScannerFunctionalUnitType.
 */
-@property ( readonly ) NSArray<NSNumber*>* availableFunctionalUnitTypes;
+@property ( readonly ) NSArray<NSNumber*>* availableFunctionalUnitTypes IC_AVAILABLE(macos(10.4)) IC_UNAVAILABLE(ios);
 
 /*!
-    @property selectedFunctionalUnit
-    @abstract ￼The currently selected functional unit on the scanner device.
-
+  @property selectedFunctionalUnit
+  @abstract ￼The currently selected functional unit on the scanner device.
 */
-@property ( readonly ) ICScannerFunctionalUnit* selectedFunctionalUnit;
+@property ( readonly ) ICScannerFunctionalUnit* selectedFunctionalUnit IC_AVAILABLE(macos(10.4)) IC_UNAVAILABLE(ios);
 
 /*!
-    @property transferMode
-    @abstract ￼The transfer mode for scanned document.
-
+  @property transferMode
+  @abstract ￼The transfer mode for scanned document.
 */
-@property ICScannerTransferMode transferMode;
+@property ICScannerTransferMode transferMode IC_AVAILABLE(macos(10.4)) IC_UNAVAILABLE(ios);
 
 /*!
  @property maxMemoryBandSize
  @abstract ￼The total maximum band size requested when performing a ICScannerTransferModeMemoryBased.
  
  */
-@property UInt32 maxMemoryBandSize;
+@property UInt32 maxMemoryBandSize IC_AVAILABLE(macos(10.4)) IC_UNAVAILABLE(ios);
 
 /*!
-    @property downloadsDirectory
-    @abstract ￼The downloads directory.
-
+  @property downloadsDirectory
+  @abstract ￼The downloads directory.
 */
-@property ( retain ) NSURL* downloadsDirectory;
+@property ( retain ) NSURL* downloadsDirectory IC_AVAILABLE(macos(10.4)) IC_UNAVAILABLE(ios);
 
 /*!
-    @property documentName
-    @abstract ￼The document name.
-
+  @property documentName
+  @abstract ￼The document name.
 */
-@property ( copy ) NSString* documentName;
+@property ( copy ) NSString* documentName IC_AVAILABLE(macos(10.4)) IC_UNAVAILABLE(ios);
 
 /*!
-    @property documentUTI
-    @abstract ￼The document UTI. Currently supported UTIs are: kUTTypeJPEG, kUTTypeJPEG2000, kUTTypeTIFF, kUTTypePNG etc.
-
+  @property documentUTI
+  @abstract ￼The document UTI. Currently supported UTIs are: kUTTypeJPEG, kUTTypeJPEG2000, kUTTypeTIFF, kUTTypePNG etc.
 */
-@property ( copy ) NSString* documentUTI;
+@property ( copy ) NSString* documentUTI IC_AVAILABLE(macos(10.4)) IC_UNAVAILABLE(ios);
 
 /*!
  @property defaultUsername
  @abstract If the device is protected, instead of prompting the user for a username, this property
         can be set to default to a specific username as a convience.  The value will persist until
         reset by setting it to nil.
- 
  */
-@property ( copy ) NSString* defaultUsername;
+@property ( copy ) NSString* defaultUsername IC_AVAILABLE(macos(10.4)) IC_UNAVAILABLE(ios);
 
 /*!
  @method requestOpenSessionWithCredentials:
@@ -205,35 +245,34 @@
            A client MUST open a session on a device in order to use the device.
  @discussion Make sure the receiver's delegate is set prior to sending this message; otherwise this message will be ignored. This request is completed when the delegate receives a "device:didOpenSessionWithError:" message. No more messages will be sent to the delegate if this request fails.
  */
-
-- (void)requestOpenSessionWithCredentials:(NSString*)username password:(NSString*)password;
+- (void)requestOpenSessionWithCredentials:(NSString*)username password:(NSString*)password IC_AVAILABLE(macos(10.4)) IC_UNAVAILABLE(ios);
 
 /*!
   @method requestSelectFunctionalUnit:delegate:selector:contextInfo:
   @abstract Requests the scanner device to select a functional unit.
   @discussion When this request is completed, the delegate will be notified using the 'scannerDevice:didSelectFunctionalUnit:error:' message.
 */
-- (void)requestSelectFunctionalUnit:(ICScannerFunctionalUnitType)type;
+- (void)requestSelectFunctionalUnit:(ICScannerFunctionalUnitType)type IC_AVAILABLE(macos(10.4)) IC_UNAVAILABLE(ios);
 
 /*!
   @method requestOverviewScan
   @abstract Starts an overview scan on selectedFunctionalUnit.
   @discussion When this request is completed, the delegate will be notified using the 'scannerDevice:didCompleteOverviewScanWithError:' message. The content of error returned should be examined to determine if the request completed successfully.
 */
-- (void)requestOverviewScan;
+- (void)requestOverviewScan IC_AVAILABLE(macos(10.4)) IC_UNAVAILABLE(ios);
 
 /*!
   @method requestScan
   @abstract Starts a scan on selectedFunctionalUnit.
   @discussion When this request is completed, the delegate will be notified using the 'scannerDevice:didCompleteScanWithError:' message. The content of error returned should be examined to determine if the request completed successfully.
 */
-- (void)requestScan;
+- (void)requestScan IC_AVAILABLE(macos(10.4)) IC_UNAVAILABLE(ios);
 
 /*!
   @method cancelScan
   @abstract Cancels the current scan operation started by sending a 'requestOverviewScan' or 'requestScan'.
 */
-- (void)cancelScan;
+- (void)cancelScan IC_AVAILABLE(macos(10.4)) IC_UNAVAILABLE(ios);
 
 NS_ASSUME_NONNULL_END
 
diff -ruN /tmp/70810-24984/ImageCaptureCore.framework/Headers/ICScannerFunctionalUnits.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/ImageCaptureCore.framework/Headers/ICScannerFunctionalUnits.h
--- /tmp/70810-24984/ImageCaptureCore.framework/Headers/ICScannerFunctionalUnits.h	2019-06-05 16:45:55.000000000 -0700
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/ImageCaptureCore.framework/Headers/ICScannerFunctionalUnits.h	2019-06-01 13:43:07.000000000 -0700
@@ -1,3 +1,4 @@
+
 //------------------------------------------------------------------------------------------------------------------------------
 //
 //  ICScannerFunctionalUnits.h
@@ -12,14 +13,15 @@
 #pragma once
 
 /*!
-    @header ICScannerFunctionalUnit
-    @abstract ICScannerFunctionalUnit is an abstract class that represents a scanner functiona unit. ImageCaptureCore defines three concrete subclasses of ICScannerFunctionalUnit: ICScannerFunctionalUnitFlatbed, ICScannerFunctionalUnitPositiveTransparency, ICScannerFunctionalUnitNegativeTransparency and ICScannerFunctionalUnitDocumentFeeder. ICScannerDevice creates instances of these concrete subclasses.
+  @header ICScannerFunctionalUnit
+  @abstract ICScannerFunctionalUnit is an abstract class that represents a scanner functiona unit. ImageCaptureCore defines three concrete subclasses of ICScannerFunctionalUnit: ICScannerFunctionalUnitFlatbed, ICScannerFunctionalUnitPositiveTransparency, ICScannerFunctionalUnitNegativeTransparency and ICScannerFunctionalUnitDocumentFeeder. ICScannerDevice creates instances of these concrete subclasses.
 */
 
 //------------------------------------------------------------------------------------------------------------------------------
 
 #import <ImageCaptureCore/ImageCapturePlatform.h>
-#import <ImageCaptureCore/ICCommonConstants.h>
+#import <ImageCaptureCore/ImageCaptureConstants.h>
+#import <Foundation/Foundation.h>
 
 //-------------------------------------------------------------------------------------------------------------------- Constants
 /*!
@@ -31,14 +33,13 @@
   @constant ICScannerFunctionalUnitTypeDocumentFeeder Document feeder functional unit.
 */
 
-IMAGECAPTURE_ENUM_AVAILABLE( 10_4, NA )
 typedef NS_ENUM(NSUInteger, ICScannerFunctionalUnitType)
 {
     ICScannerFunctionalUnitTypeFlatbed              = 0,
     ICScannerFunctionalUnitTypePositiveTransparency = 1,
     ICScannerFunctionalUnitTypeNegativeTransparency = 2,
     ICScannerFunctionalUnitTypeDocumentFeeder       = 3
-};
+} IC_AVAILABLE(macos(10.4)) IC_UNAVAILABLE(ios);
 
 /*!
   @ICScannerMeasurementUnit
@@ -48,10 +49,9 @@
   @constant ICScannerMeasurementUnitPicas       1 pica  = .42333333    cm or 1/6    inches
   @constant ICScannerMeasurementUnitPoints      1 point = .0352777775  cm or 1/72   inches
   @constant ICScannerMeasurementUnitTwips       1 twip  = .0001763888  cm or 1/1440 inches
-  @constant ICScannerMeasurementUnitPixels      
+  @constant ICScannerMeasurementUnitPixels
 */
 
-IMAGECAPTURE_ENUM_AVAILABLE( 10_4, NA )
 typedef NS_ENUM(NSUInteger, ICScannerMeasurementUnit)
 {
     ICScannerMeasurementUnitInches      = 0,
@@ -60,7 +60,7 @@
     ICScannerMeasurementUnitPoints      = 3,
     ICScannerMeasurementUnitTwips       = 4,
     ICScannerMeasurementUnitPixels      = 5
-};
+} IC_AVAILABLE(macos(10.4)) IC_UNAVAILABLE(ios);
 
 /*!
   @ICScannerBitDepth
@@ -70,13 +70,12 @@
   @constant ICScannerBitDepth16Bits Image with 16 bits per channel.
 */
 
-IMAGECAPTURE_ENUM_AVAILABLE( 10_4, NA )
 typedef NS_ENUM(NSUInteger, ICScannerBitDepth)
 {
     ICScannerBitDepth1Bit   = 1,
     ICScannerBitDepth8Bits  = 8,
     ICScannerBitDepth16Bits = 16
-};
+} IC_AVAILABLE(macos(10.4)) IC_UNAVAILABLE(ios);
 
 /*!
   @ICScannerColorDataFormatType
@@ -85,12 +84,11 @@
   @constant ICScannerColorDataFormatTypePlanar For multi-channel data (e.g., RGB) each channel is transferred sequentially.
 */
 
-IMAGECAPTURE_ENUM_AVAILABLE( 10_4, NA )
 typedef NS_ENUM(NSUInteger, ICScannerColorDataFormatType)
 {
     ICScannerColorDataFormatTypeChunky  = 0,
     ICScannerColorDataFormatTypePlanar  = 1
-};
+} IC_AVAILABLE(macos(10.4)) IC_UNAVAILABLE(ios);
 
 /*!
   @ICScannerPixelDataType
@@ -106,7 +104,6 @@
   @constant ICScannerPixelDataTypeCIEXYZ Color image in CIEXYZ color space.
 */
 
-IMAGECAPTURE_ENUM_AVAILABLE( 10_4, NA )
 typedef NS_ENUM(NSUInteger, ICScannerPixelDataType)
 {
     ICScannerPixelDataTypeBW      = 0,
@@ -118,7 +115,7 @@
     ICScannerPixelDataTypeYUV     = 6,
     ICScannerPixelDataTypeYUVK    = 7,
     ICScannerPixelDataTypeCIEXYZ  = 8
-};
+} IC_AVAILABLE(macos(10.4)) IC_UNAVAILABLE(ios);
 
 /*!
   @ICScannerDocumentType
@@ -153,7 +150,7 @@
   @constant ICScannerDocumentTypeISOB2          ISO B2,                           500.00 mm x  707.00 mm
   @constant ICScannerDocumentTypeISOB5          ISO B5,                           176.00 mm x  250.00 mm
   @constant ICScannerDocumentTypeISOB7          ISO B7,                            88.00 mm x  125.00 mm
-  @constant ICScannerDocumentTypeISOB8          ISO B8,                            62.00 mm x   88.00 mm     
+  @constant ICScannerDocumentTypeISOB8          ISO B8,                            62.00 mm x   88.00 mm
   @constant ICScannerDocumentTypeISOB9          ISO B9,                            44.00 mm x   62.00 mm
   @constant ICScannerDocumentTypeISOB10         ISO B10,                           31.00 mm x   44.00 mm
   @constant ICScannerDocumentTypeJISB0          JIS B0,                          1030.00 mm x 1456.00 mm
@@ -162,20 +159,20 @@
   @constant ICScannerDocumentTypeJISB3          JIS B3,                           364.00 mm x  515.00 mm
   @constant ICScannerDocumentTypeJISB4          JIS B4,                           257.00 mm x  364.00 mm
   @constant ICScannerDocumentTypeJISB6          JIS B6,                           128.00 mm x  182.00 mm
-  @constant ICScannerDocumentTypeJISB7          JIS B7,                            91.00 mm x  128.00 mm 
+  @constant ICScannerDocumentTypeJISB7          JIS B7,                            91.00 mm x  128.00 mm
   @constant ICScannerDocumentTypeJISB8          JIS B8,                            64.00 mm x   91.00 mm
   @constant ICScannerDocumentTypeJISB9          JIS B9,                            45.00 mm x   64.00 mm
   @constant ICScannerDocumentTypeJISB10         JIS B10,                           32.00 mm x   45.00 mm
   @constant ICScannerDocumentTypeC0             C0,                               917.00 mm x 1297.00 mm
   @constant ICScannerDocumentTypeC1             C1,                               648.00 mm x  917.00 mm
-  @constant ICScannerDocumentTypeC2             C2,                               458.00 mm x  648.00 mm 
-  @constant ICScannerDocumentTypeC3             C3,                               324.00 mm x  458.00 mm 
+  @constant ICScannerDocumentTypeC2             C2,                               458.00 mm x  648.00 mm
+  @constant ICScannerDocumentTypeC3             C3,                               324.00 mm x  458.00 mm
   @constant ICScannerDocumentTypeC7             C7,                                81.00 mm x  114.00 mm
-  @constant ICScannerDocumentTypeC8             C8,                                57.00 mm x   81.00 mm 
+  @constant ICScannerDocumentTypeC8             C8,                                57.00 mm x   81.00 mm
   @constant ICScannerDocumentTypeC9             C9,                                40.00 mm x   57.00 mm
   @constant ICScannerDocumentTypeC10            C10,                               28.00 mm x   40.00 mm
   @constant ICScannerDocumentTypeUSStatement    US Statement,     5.5” x  8.5”,   139.70 mm x  215.90 mm
-  @constant ICScannerDocumentTypeBusinessCard   Business Card,                     90.00 mm x   55.00 mm 
+  @constant ICScannerDocumentTypeBusinessCard   Business Card,                     90.00 mm x   55.00 mm
 
   @constant ICScannerDocumentTypeE              Japanese E,      3.25" x 4.75"     82.55 mm x  120.65 mm      11:16
   @constant ICScannerDocumentType3R             3R,              3.5"  x 5"        88.90 mm x  127.00 mm       7:10
@@ -200,7 +197,6 @@
   @constant ICScannerDocumentTypeLF             Large Format,                     100.00 mm x  120.00 mm
 */
 
-IMAGECAPTURE_ENUM_AVAILABLE( 10_4, NA )
 typedef NS_ENUM(NSUInteger, ICScannerDocumentType)
 {
     ICScannerDocumentTypeDefault      = 0,
@@ -276,7 +272,7 @@
     ICScannerDocumentType135          = 76,
     ICScannerDocumentTypeMF           = 77,
     ICScannerDocumentTypeLF           = 78
-};
+} IC_AVAILABLE(macos(10.4)) IC_UNAVAILABLE(ios);
 
 /*!
   @ICScannerFunctionalUnitState
@@ -286,13 +282,12 @@
   @constant ICScannerStateOverviewScanInProgress The scanner functional unit is performing an overview scan.
 */
 
-IMAGECAPTURE_ENUM_AVAILABLE( 10_4, NA )
-typedef NS_ENUM(unsigned int, ICScannerFunctionalUnitState)
+typedef NS_ENUM(NSUInteger, ICScannerFunctionalUnitState)
 {
     ICScannerFunctionalUnitStateReady                  = (1 << 0),
     ICScannerFunctionalUnitStateScanInProgress         = (1 << 1),
     ICScannerFunctionalUnitStateOverviewScanInProgress = (1 << 2)
-};
+}IC_AVAILABLE(macos(10.4)) IC_UNAVAILABLE(ios);
 
 /*!
   @ICScannerFeatureType
@@ -302,23 +297,22 @@
   @constant ICScannerFeatureTypeBoolean The value of this feature can be YES or NO.
 */
 
-IMAGECAPTURE_ENUM_AVAILABLE( 10_4, NA )
 typedef NS_ENUM(NSUInteger, ICScannerFeatureType)
 {
     ICScannerFeatureTypeEnumeration = 0,
     ICScannerFeatureTypeRange       = 1,
     ICScannerFeatureTypeBoolean     = 2,
     ICScannerFeatureTypeTemplate    = 3
-};
+}IC_AVAILABLE(macos(10.4)) IC_UNAVAILABLE(ios);
 
 //------------------------------------------------------------------------------------------------------------- ICScannerFeature
 /*!
-    @class ICScannerFeature
-    @abstract ICScannerFeature class is an abstract base class used to describe a scanner feature. ImageCaptureCore defines three concrete subclasses of ICScannerFeature: ICScannerFeatureEnumeration, ICScannerFeatureRange and ICScannerFeatureBoolean.
-    @discussion The scanner functional units may have one or more instances of these classes to allow users to choose scanner-specific settings or operations before performing a scan.
+  @class ICScannerFeature
+  @abstract ICScannerFeature class is an abstract base class used to describe a scanner feature. ImageCaptureCore defines three concrete subclasses of ICScannerFeature: ICScannerFeatureEnumeration, ICScannerFeatureRange and ICScannerFeatureBoolean.
+  @discussion The scanner functional units may have one or more instances of these classes to allow users to choose scanner-specific settings or operations before performing a scan.
 */
 
-IMAGECAPTURE_CLASS_AVAILABLE( 10_4, NA )
+IC_AVAILABLE(macos(10.4)) IC_UNAVAILABLE(ios)
 @interface ICScannerFeature : NSObject
 {
 @private
@@ -326,43 +320,39 @@
 }
 
 /*!
-    @property type
-    @abstract ￼Scanner feature type.
-
+  @property type
+  @abstract ￼Scanner feature type.
 */
-@property(readonly)   ICScannerFeatureType      type;
+@property (readonly) ICScannerFeatureType type;
 
 /*!
-    @property internalName
-    @abstract ￼The internal name of this feature.
-
+  @property internalName
+  @abstract ￼The internal name of this feature.
 */
-@property(readonly,nullable)   NSString*                 internalName;
+@property (readonly, nullable) NSString* internalName;
 
 /*!
-    @property humanReadableName
-    @abstract The human readable name of this feature.
-
+  @property humanReadableName
+  @abstract The human readable name of this feature.
 */
-@property(readonly,nullable)   NSString*                 humanReadableName;
+@property (readonly, nullable) NSString* humanReadableName;
 
 /*!
-    @property tooltip
-    @abstract ￼Tooltip text describing the feature.
-
+  @property tooltip
+  @abstract ￼Tooltip text describing the feature.
 */
-@property(readonly,nullable)   NSString*                 tooltip;
+@property (readonly, nullable) NSString* tooltip;
 @end
 
-//-------------------------------------------------------------------------------------------------- ICScannerFeatureEnumeration
-/*!
-    @class ICScannerFeatureEnumeration
-    @abstract ICScannerFeatureEnumeration object is used to represent a feature of a scanner functional unit that can have one of several discrete values.
+    //-------------------------------------------------------------------------------------------------- ICScannerFeatureEnumeration
+    /*!
+  @class ICScannerFeatureEnumeration
+  @abstract ICScannerFeatureEnumeration object is used to represent a feature of a scanner functional unit that can have one of several discrete values.
 */
 
 NS_ASSUME_NONNULL_BEGIN
 
-IMAGECAPTURE_CLASS_AVAILABLE( 10_4, NA )
+IC_AVAILABLE(macos(10.4)) IC_UNAVAILABLE(ios)
 @interface ICScannerFeatureEnumeration : ICScannerFeature
 {
 @private
@@ -370,48 +360,43 @@
 }
 
 /*!
-    @property currentValue
-    @abstract The current value. The current value can be set to one of the possible values in the "values" property below￼.
-
+  @property currentValue
+  @abstract The current value. The current value can be set to one of the possible values in the "values" property below￼.
 */
-@property(assign)     id        currentValue;
+@property (assign) id currentValue;
 
 /*!
-    @property defaultValue
-    @abstract ￼The default value. The default value can be set to one of the possible values in the "values" property below.
-
+  @property defaultValue
+  @abstract ￼The default value. The default value can be set to one of the possible values in the "values" property below.
 */
-@property(readonly)   id        defaultValue;
+@property (readonly) id defaultValue;
 
 /*!
-    @property values
-    @abstract An array of possible values. All items in this array must be of same type￼.
-
+  @property values
+  @abstract An array of possible values. All items in this array must be of same type￼.
 */
-@property(readonly)   NSArray<NSNumber*>*  values;
+@property (readonly) NSArray<NSNumber*>* values;
 
 /*!
-    @property menuItemLabels
-    @abstract ￼The human readable menu item labels to be used in a menu to allow the user to select the current value from an array of possible values.
-
+  @property menuItemLabels
+  @abstract ￼The human readable menu item labels to be used in a menu to allow the user to select the current value from an array of possible values.
 */
-@property(readonly)   NSArray<NSString*>*  menuItemLabels;
+@property (readonly) NSArray<NSString*>* menuItemLabels;
 
 /*!
-    @property menuItemLabelsTooltips
-    @abstract ￼Tooltip text associated with the menu items.
-
+  @property menuItemLabelsTooltips
+  @abstract ￼Tooltip text associated with the menu items.
 */
-@property(readonly)   NSArray<NSString*>*  menuItemLabelsTooltips;
+@property (readonly) NSArray<NSString*>* menuItemLabelsTooltips;
 @end
 
-//-------------------------------------------------------------------------------------------------------- ICScannerFeatureRange
-/*!
-    @class ICScannerFeatureRange
-    @abstract ICScannerFeatureRange object is used to represent a property of a scanner functional unit whose value lies within a range.
+    //-------------------------------------------------------------------------------------------------------- ICScannerFeatureRange
+    /*!
+  @class ICScannerFeatureRange
+  @abstract ICScannerFeatureRange object is used to represent a property of a scanner functional unit whose value lies within a range.
 */
 
-IMAGECAPTURE_CLASS_AVAILABLE( 10_4, NA )
+IC_AVAILABLE(macos(10.4)) IC_UNAVAILABLE(ios)
 @interface ICScannerFeatureRange : ICScannerFeature
 {
 @private
@@ -419,48 +404,43 @@
 }
 
 /*!
-    @property currentValue
-    @abstract ￼The current value. Attempting to set the current value to a value that is not coincident with a step will result in a value corresponding to the nearest step being assigned to the current value.
-
+  @property currentValue
+  @abstract ￼The current value. Attempting to set the current value to a value that is not coincident with a step will result in a value corresponding to the nearest step being assigned to the current value.
 */
-@property(assign)     CGFloat currentValue;
+@property (assign) CGFloat currentValue;
 
 /*!
-    @property defaultValue
-    @abstract The default value￼. Attempting to set the default value to a value that is not coincident with a step will result in a value corresponding to the nearest step being assigned to the default value.
-
+  @property defaultValue
+  @abstract The default value￼. Attempting to set the default value to a value that is not coincident with a step will result in a value corresponding to the nearest step being assigned to the default value.
 */
-@property(readonly)   CGFloat defaultValue;
+@property (readonly) CGFloat defaultValue;
 
 /*!
-    @property minValue
-    @abstract The minimum value.
-
+  @property minValue
+  @abstract The minimum value.
 */
-@property(readonly)   CGFloat minValue;
+@property (readonly) CGFloat minValue;
 
 /*!
-    @property maxValue
-    @abstract ￼The maximum value.
-
+  @property maxValue
+  @abstract ￼The maximum value.
 */
-@property(readonly)   CGFloat maxValue;
+@property (readonly) CGFloat maxValue;
 
 /*!
-    @property stepSize
-    @abstract ￼The step size.
-
+  @property stepSize
+  @abstract ￼The step size.
 */
-@property(readonly)   CGFloat stepSize;
+@property (readonly) CGFloat stepSize;
 @end
 
-//----------------------------------------------------------------------------------------------------- ICScannerFeatureBoolean
-/*!
-    @class ICScannerFeatureBoolean
-    @abstract ICScannerFeatureBoolean object is used to represent a property of a scanner functional unit whose value can be YES or NO.
+    //----------------------------------------------------------------------------------------------------- ICScannerFeatureBoolean
+    /*!
+  @class ICScannerFeatureBoolean
+  @abstract ICScannerFeatureBoolean object is used to represent a property of a scanner functional unit whose value can be YES or NO.
 */
 
-IMAGECAPTURE_CLASS_AVAILABLE( 10_4, NA )
+IC_AVAILABLE(macos(10.4)) IC_UNAVAILABLE(ios)
 @interface ICScannerFeatureBoolean : ICScannerFeature
 {
 @private
@@ -468,263 +448,230 @@
 }
 
 /*!
-    @property value
-    @abstract ￼The value of this feature.
-
+  @property value
+  @abstract ￼The value of this feature.
 */
-@property(readwrite)  BOOL    value;
+@property (readwrite) BOOL value;
 @end
 
-//---------------------------------------------------------------------------------------------------- ICScannerFeatureTemplate
-/*!
-    @class ICScannerFeatureTemplate
-    @abstract ICScannerFeatureTemplate object is used to define a group of one or more rectangular scan areas that can be used with a scanner functional unit.
+    //---------------------------------------------------------------------------------------------------- ICScannerFeatureTemplate
+    /*!
+  @class ICScannerFeatureTemplate
+  @abstract ICScannerFeatureTemplate object is used to define a group of one or more rectangular scan areas that can be used with a scanner functional unit.
 */
 
-IMAGECAPTURE_CLASS_AVAILABLE( 10_4, NA )
-@interface ICScannerFeatureTemplate : ICScannerFeature
+    IC_AVAILABLE(macos(10.4)) IC_UNAVAILABLE(ios) @interface ICScannerFeatureTemplate : ICScannerFeature
 {
 @private
     id _tvProps;
 }
 
-@property(readonly) NSArray<NSMutableArray*>*  targets;
+@property (readonly) NSArray<NSMutableArray*>* targets;
 @end
 
-//------------------------------------------------------------------------------------------------------ ICScannerFunctionalUnit
-/*!
-    @class ICScannerFunctionalUnit
-    @abstract ICScannerFunctionalUnit is an abstract class that represents a scanner functiona unit. ImageCaptureCore defines three concrete subclasses of ICScannerFunctionalUnit: ICScannerFunctionalUnitFlatbed, ICScannerFunctionalUnitPositiveTransparency, ICScannerFunctionalUnitNegativeTransparency and ICScannerFunctionalUnitDocumentFeeder. ICScannerDevice creates instances of these concrete subclasses.
+    //------------------------------------------------------------------------------------------------------ ICScannerFunctionalUnit
+    /*!
+  @class ICScannerFunctionalUnit
+  @abstract ICScannerFunctionalUnit is an abstract class that represents a scanner functiona unit. ImageCaptureCore defines three concrete subclasses of ICScannerFunctionalUnit: ICScannerFunctionalUnitFlatbed, ICScannerFunctionalUnitPositiveTransparency, ICScannerFunctionalUnitNegativeTransparency and ICScannerFunctionalUnitDocumentFeeder. ICScannerDevice creates instances of these concrete subclasses.
 */
 
-IMAGECAPTURE_CLASS_AVAILABLE( 10_4, NA )
-@interface ICScannerFunctionalUnit : NSObject
+    IC_AVAILABLE(macos(10.4)) IC_UNAVAILABLE(ios) @interface ICScannerFunctionalUnit : NSObject
 {
 @private
     id _fuProps;
 }
 
 /*!
-    @property type
-    @abstract ￼Functional unit type.
-
+  @property type
+  @abstract ￼Functional unit type.
 */
-@property(readonly)   ICScannerFunctionalUnitType   type;
+@property (readonly) ICScannerFunctionalUnitType type;
 
 /*!
-    @property pixelDataType
-    @abstract ￼The pixel data type.
-
+  @property pixelDataType
+  @abstract ￼The pixel data type.
 */
-@property(readwrite)  ICScannerPixelDataType        pixelDataType;
+@property (readwrite) ICScannerPixelDataType pixelDataType;
 
 /*!
-    @property supportedBitDepths
-    @abstract ￼Supported bit depths. The values in this set are valid values defined by ICScannerBitDepth.
-
+  @property supportedBitDepths
+  @abstract ￼Supported bit depths. The values in this set are valid values defined by ICScannerBitDepth.
 */
-@property(readonly)   NSIndexSet*                   supportedBitDepths;
+@property (readonly) NSIndexSet* supportedBitDepths;
 
 /*!
-    @property bitDepth
-    @abstract ￼The bit depth to use when performing the final scan. This will always be one of the supported bit depths.
-
+  @property bitDepth
+  @abstract ￼The bit depth to use when performing the final scan. This will always be one of the supported bit depths.
 */
-@property(readwrite)  ICScannerBitDepth             bitDepth;
+@property (readwrite) ICScannerBitDepth bitDepth;
 
 /*!
-    @property supportedMeasurementUnits
-    @abstract ￼Supported measurement units. The values in this set are valid values defined by ICScannerMeasurementUnit.
-
+  @property supportedMeasurementUnits
+  @abstract ￼Supported measurement units. The values in this set are valid values defined by ICScannerMeasurementUnit.
 */
-@property(readonly)   NSIndexSet*                   supportedMeasurementUnits;
+@property (readonly) NSIndexSet* supportedMeasurementUnits;
 
 /*!
-    @property measurementUnit
-    @abstract ￼Current measurement unit. This will always be one of the supported measurement units.
-
+  @property measurementUnit
+  @abstract ￼Current measurement unit. This will always be one of the supported measurement units.
 */
-@property(readwrite)  ICScannerMeasurementUnit      measurementUnit;
+@property (readwrite) ICScannerMeasurementUnit measurementUnit;
 
 /*!
-    @property supportedResolutions
-    @abstract ￼Supported scan resolutions in DPI.
-
+  @property supportedResolutions
+  @abstract ￼Supported scan resolutions in DPI.
 */
-@property(readonly)   NSIndexSet*                   supportedResolutions;
+@property (readonly) NSIndexSet* supportedResolutions;
 
 /*!
-    @property preferredResolutions
-    @abstract ￼Preferred scan resolutions in DPI.
-
+  @property preferredResolutions
+  @abstract ￼Preferred scan resolutions in DPI.
 */
-@property(readonly)   NSIndexSet*                   preferredResolutions;
+@property (readonly) NSIndexSet* preferredResolutions;
 
 /*!
-    @property resolution
-    @abstract ￼Current scan resolution. This will always be one of the supported resolution values.
-
+  @property resolution
+  @abstract ￼Current scan resolution. This will always be one of the supported resolution values.
 */
-@property(readwrite)  NSUInteger                    resolution;
+@property (readwrite) NSUInteger resolution;
 
 /*!
-    @property nativeXResolution
-    @abstract ￼Optical resolution along the X axis.
-
+  @property nativeXResolution
+  @abstract ￼Optical resolution along the X axis.
 */
-@property(readonly)  NSUInteger                     nativeXResolution;
+@property (readonly) NSUInteger nativeXResolution;
 
 /*!
-    @property nativeYResolution
-    @abstract ￼Optical resolution along the Y axis.
-
+  @property nativeYResolution
+  @abstract ￼Optical resolution along the Y axis.
 */
-@property(readonly)  NSUInteger                     nativeYResolution;
+@property (readonly) NSUInteger nativeYResolution;
 
 /*!
-    @property supportedScaleFactors
-    @abstract ￼Supported scale factors in percentage.
-
+  @property supportedScaleFactors
+  @abstract ￼Supported scale factors in percentage.
 */
-@property(readonly)   NSIndexSet*                   supportedScaleFactors;
+@property (readonly) NSIndexSet* supportedScaleFactors;
 
 /*!
-    @property preferredScaleFactors
-    @abstract ￼Preferred scale factors in percentage.
-
+  @property preferredScaleFactors
+  @abstract ￼Preferred scale factors in percentage.
 */
-@property(readonly)   NSIndexSet*                   preferredScaleFactors;
+@property (readonly) NSIndexSet* preferredScaleFactors;
 
 /*!
-    @property scaleFactor
-    @abstract ￼Current scale factor. This will always be one of the supported scale factor values.
-
+  @property scaleFactor
+  @abstract ￼Current scale factor. This will always be one of the supported scale factor values.
 */
-@property(readwrite)  NSUInteger                    scaleFactor;
+@property (readwrite) NSUInteger scaleFactor;
 
 /*!
-    @property templates
-    @abstract An array of objects of type ICScannerFeatureTemplate.
-
+  @property templates
+  @abstract An array of objects of type ICScannerFeatureTemplate.
 */
-@property(readonly)   NSArray<ICScannerFeatureTemplate*>*                      templates;
+@property (readonly) NSArray<ICScannerFeatureTemplate*>* templates;
 
 /*!
-    @property vendorFeatures
-    @abstract An array of objects of type ICScannerFeature.
-
+  @property vendorFeatures
+  @abstract An array of objects of type ICScannerFeature.
 */
-@property(readonly,nullable)   NSArray<ICScannerFeature*>*                      vendorFeatures;
+@property (readonly, nullable) NSArray<ICScannerFeature*>* vendorFeatures;
 
 /*!
-    @property physicalSize
-    @abstract ￼Physical size of the scan area in current measurement unit.
-
+  @property physicalSize
+  @abstract ￼Physical size of the scan area in current measurement unit.
 */
-@property(readonly)   NSSize                        physicalSize;
+@property (readonly) ICSize physicalSize;
 
 /*!
-    @property scanArea
-    @abstract ￼This property along with scanAreaOrientation describes the area to be scanned.
-
+  @property scanArea
+  @abstract ￼This property along with scanAreaOrientation describes the area to be scanned.
 */
-@property(readwrite)  NSRect                        scanArea;
+@property (readwrite) ICRect scanArea;
 
 /*!
-    @property scanAreaOrientation
-    @abstract ￼Desired orientation of the scan area. This property along with scanArea describes the area to be scanned.
-    @discussion This property is set to ICEXIFOrientation1 initially. This property is not used by the ICScannerFunctionalUnitDocumentFeeder subclass.
-
+  @property scanAreaOrientation
+  @abstract ￼Desired orientation of the scan area. This property along with scanArea describes the area to be scanned.
+  @discussion This property is set to ICEXIFOrientation1 initially. This property is not used by the ICScannerFunctionalUnitDocumentFeeder subclass.
 */
-@property(readwrite)  ICEXIFOrientationType         scanAreaOrientation;
+@property (readwrite) ICEXIFOrientationType scanAreaOrientation;
 
 /*!
-    @property acceptsThresholdForBlackAndWhiteScanning
-    @abstract ￼Indicates if this functional unit accepts threshold value to be used when performing a scan in black & white.
-
+  @property acceptsThresholdForBlackAndWhiteScanning
+  @abstract ￼Indicates if this functional unit accepts threshold value to be used when performing a scan in black & white.
 */
-@property(readonly)   BOOL                          acceptsThresholdForBlackAndWhiteScanning;
+@property (readonly) BOOL acceptsThresholdForBlackAndWhiteScanning;
 
 /*!
-    @property usesThresholdForBlackAndWhiteScanning
-    @abstract ￼Indicates if this functional unit uses threshold value to be used when performing a scan in black & white.
-
+  @property usesThresholdForBlackAndWhiteScanning
+  @abstract ￼Indicates if this functional unit uses threshold value to be used when performing a scan in black & white.
 */
-@property(readwrite)  BOOL                          usesThresholdForBlackAndWhiteScanning;
+@property (readwrite) BOOL usesThresholdForBlackAndWhiteScanning;
 
 /*!
-    @property defaultThresholdForBlackAndWhiteScanning
-    @abstract ￼Default threshold value used when performing a scan in black & white. This value is from 0 to 255.
-
+  @property defaultThresholdForBlackAndWhiteScanning
+  @abstract ￼Default threshold value used when performing a scan in black & white. This value is from 0 to 255.
 */
-@property(readonly)   unsigned char                 defaultThresholdForBlackAndWhiteScanning;
+@property (readonly) unsigned char defaultThresholdForBlackAndWhiteScanning;
 
 /*!
-    @property thresholdForBlackAndWhiteScanning
-    @abstract ￼Threshold value to be used when performing a scan in black & white. This value should be from 0 to 255.
-
+  @property thresholdForBlackAndWhiteScanning
+  @abstract ￼Threshold value to be used when performing a scan in black & white. This value should be from 0 to 255.
 */
-@property(readwrite)  unsigned char                 thresholdForBlackAndWhiteScanning;
+@property (readwrite) unsigned char thresholdForBlackAndWhiteScanning;
 
 /*!
-    @property state
-    @abstract ￼Indicates the current state of the functional unit.
-
+  @property state
+  @abstract ￼Indicates the current state of the functional unit.
 */
-@property(readonly)   ICScannerFunctionalUnitState  state;
+@property (readonly) ICScannerFunctionalUnitState state;
 
 /*!
-    @property scanInProgress
-    @abstract ￼Indicates if a scan is in progress.
-
+  @property scanInProgress
+  @abstract ￼Indicates if a scan is in progress.
 */
-@property(readonly)   BOOL                          scanInProgress;
+@property (readonly) BOOL scanInProgress;
 
 /*!
-    @property scanProgressPercentDone
-    @abstract ￼Indicates percentage of scan completed.
-
+  @property scanProgressPercentDone
+  @abstract ￼Indicates percentage of scan completed.
 */
-@property(readonly)   CGFloat                       scanProgressPercentDone;
+@property (readonly) CGFloat scanProgressPercentDone;
 
 /*!
-    @property canPerformOverviewScan
-    @abstract ￼Indicates if this functional unit can perfrom an overview scan. Not all functional units can perform an overview scan. For example, a document feeder or a sheet feeder unit cannot perform an overview scan.
-
+  @property canPerformOverviewScan
+  @abstract ￼Indicates if this functional unit can perfrom an overview scan. Not all functional units can perform an overview scan. For example, a document feeder or a sheet feeder unit cannot perform an overview scan.
 */
-@property(readonly)   BOOL                          canPerformOverviewScan;
+@property (readonly) BOOL canPerformOverviewScan;
 
 /*!
-    @property overviewScanInProgress
-    @abstract ￼Indicates if an overview scan is in progress.
-
+  @property overviewScanInProgress
+  @abstract ￼Indicates if an overview scan is in progress.
 */
-@property(readonly)   BOOL                          overviewScanInProgress;
+@property (readonly) BOOL overviewScanInProgress;
 
 /*!
-    @property overviewImage
-    @abstract ￼Overview scan image. This property will be NULL for functional units that do not support overview scans.
-
+  @property overviewImage
+  @abstract ￼Overview scan image. This property will be NULL for functional units that do not support overview scans.
 */
-@property(readonly,nullable)   CGImageRef                    overviewImage;
+@property (readonly, nullable) CGImageRef overviewImage;
 
 /*!
-    @property overviewResolution
-    @abstract ￼Overview image resolution. Value assigned to this will be contrained by resolutions allowed by the device.
-
+  @property overviewResolution
+  @abstract ￼Overview image resolution. Value assigned to this will be contrained by resolutions allowed by the device.
 */
-@property(readwrite)  NSUInteger                    overviewResolution;
+@property (readwrite) NSUInteger overviewResolution;
 
 @end
 
-//----------------------------------------------------------------------------------------------- ICScannerFunctionalUnitFlatbed
-/*!
-    @class ICScannerFunctionalUnitFlatbed
-    @abstract ICScannerFunctionalUnitFlatbed is a concrete subclass of ICScannerFunctionalUnit class. ICScannerDevice creates instances of this class.
-    @discussion This represents the flatbed  unit on the scanner.
+    //----------------------------------------------------------------------------------------------- ICScannerFunctionalUnitFlatbed
+    /*!
+  @class ICScannerFunctionalUnitFlatbed
+  @abstract ICScannerFunctionalUnitFlatbed is a concrete subclass of ICScannerFunctionalUnit class. ICScannerDevice creates instances of this class.
+  @discussion This represents the flatbed  unit on the scanner.
 */
 
-IMAGECAPTURE_CLASS_AVAILABLE( 10_4, NA )
+IC_AVAILABLE(macos(10.4)) IC_UNAVAILABLE(ios)
 @interface ICScannerFunctionalUnitFlatbed : ICScannerFunctionalUnit
 {
 @private
@@ -732,36 +679,33 @@
 }
 
 /*!
-    @property supportedDocumentTypes
-    @abstract ￼Supported document types. The values in this set are valid values defined by ICScannerDocumentType.
-
+  @property supportedDocumentTypes
+  @abstract ￼Supported document types. The values in this set are valid values defined by ICScannerDocumentType.
 */
-@property(readonly, nonnull)   NSIndexSet*                   supportedDocumentTypes;
+@property (readonly, nonnull) NSIndexSet* supportedDocumentTypes;
 
 /*!
-    @property documentType
-    @abstract ￼Current document type. This will always be one of the supported document types.
-
+  @property documentType
+  @abstract ￼Current document type. This will always be one of the supported document types.
 */
-@property(readwrite)  ICScannerDocumentType         documentType;
+@property (readwrite) ICScannerDocumentType documentType;
 
 /*!
-    @property documentSize
-    @abstract ￼Document size of the current document type expressed in current measurement unit.
-
+  @property documentSize
+  @abstract ￼Document size of the current document type expressed in current measurement unit.
 */
-@property(readonly) NSSize                          documentSize;
+@property (readonly) ICSize documentSize;
 
 @end
 
-//---------------------------------------------------------------------------------- ICScannerFunctionalUnitPositiveTransparency
-/*!
-    @class ICScannerFunctionalUnitPositiveTransparency
-    @abstract ICScannerFunctionalUnitPositiveTransparency is a concrete subclass of ICScannerFunctionalUnit class. ICScannerDevice creates instances of this class.
-    @discussion This represents the transparency unit on the scanner for scanning postives
+    //---------------------------------------------------------------------------------- ICScannerFunctionalUnitPositiveTransparency
+    /*!
+  @class ICScannerFunctionalUnitPositiveTransparency
+  @abstract ICScannerFunctionalUnitPositiveTransparency is a concrete subclass of ICScannerFunctionalUnit class. ICScannerDevice creates instances of this class.
+  @discussion This represents the transparency unit on the scanner for scanning postives
 */
 
-IMAGECAPTURE_CLASS_AVAILABLE( 10_4, NA )
+IC_AVAILABLE(macos(10.4)) IC_UNAVAILABLE(ios)
 @interface ICScannerFunctionalUnitPositiveTransparency : ICScannerFunctionalUnit
 {
 @private
@@ -769,36 +713,33 @@
 }
 
 /*!
-    @property supportedDocumentTypes
-    @abstract ￼Supported document types. The values in this set are valid values defined by ICScannerDocumentType.
-
+  @property supportedDocumentTypes
+  @abstract ￼Supported document types. The values in this set are valid values defined by ICScannerDocumentType.
 */
-@property(readonly)   NSIndexSet*                   supportedDocumentTypes;
+@property (readonly) NSIndexSet* supportedDocumentTypes;
 
 /*!
-    @property documentType
-    @abstract ￼Current document type. This will always be one of the supported document types.
-
+  @property documentType
+  @abstract ￼Current document type. This will always be one of the supported document types.
 */
-@property(readwrite)  ICScannerDocumentType         documentType;
+@property (readwrite) ICScannerDocumentType documentType;
 
 /*!
-    @property documentSize
-    @abstract ￼Document size of the current document type expressed in current measurement unit.
-
+  @property documentSize
+  @abstract ￼Document size of the current document type expressed in current measurement unit.
 */
-@property(readonly) NSSize                          documentSize;
+@property (readonly) ICSize documentSize;
 
 @end
 
-//---------------------------------------------------------------------------------- ICScannerFunctionalUnitNegativeTransparency
-/*!
-    @class ICScannerFunctionalUnitNegativeTransparency
-    @abstract ICScannerFunctionalUnitNegativeTransparency is a concrete subclass of ICScannerFunctionalUnit class. ICScannerDevice creates instances of this class.
-    @discussion This represents the transparency unit on the scanner for scanning negatives.
+    //---------------------------------------------------------------------------------- ICScannerFunctionalUnitNegativeTransparency
+    /*!
+  @class ICScannerFunctionalUnitNegativeTransparency
+  @abstract ICScannerFunctionalUnitNegativeTransparency is a concrete subclass of ICScannerFunctionalUnit class. ICScannerDevice creates instances of this class.
+  @discussion This represents the transparency unit on the scanner for scanning negatives.
 */
 
-IMAGECAPTURE_CLASS_AVAILABLE( 10_4, NA )
+IC_AVAILABLE(macos(10.4)) IC_UNAVAILABLE(ios)
 @interface ICScannerFunctionalUnitNegativeTransparency : ICScannerFunctionalUnit
 {
 @private
@@ -806,36 +747,33 @@
 }
 
 /*!
-    @property supportedDocumentTypes
-    @abstract ￼Supported document types. The values in this set are valid values defined by ICScannerDocumentType.
-
+  @property supportedDocumentTypes
+  @abstract ￼Supported document types. The values in this set are valid values defined by ICScannerDocumentType.
 */
-@property(readonly)   NSIndexSet*                   supportedDocumentTypes;
+@property (readonly) NSIndexSet* supportedDocumentTypes;
 
 /*!
-    @property documentType
-    @abstract ￼Current document type. This will always be one of the supported document types.
-
+  @property documentType
+  @abstract ￼Current document type. This will always be one of the supported document types.
 */
-@property(readwrite)  ICScannerDocumentType         documentType;
+@property (readwrite) ICScannerDocumentType documentType;
 
 /*!
-    @property documentSize
-    @abstract ￼Document size of the current document type expressed in current measurement unit.
-
+  @property documentSize
+  @abstract ￼Document size of the current document type expressed in current measurement unit.
 */
-@property(readonly) NSSize                          documentSize;
+@property (readonly) ICSize documentSize;
 
 @end
 
-//---------------------------------------------------------------------------------------- ICScannerFunctionalUnitDocumentFeeder
-/*!
-    @class ICScannerFunctionalUnitDocumentFeeder
-    @abstract ICScannerFunctionalUnitDocumentFeeder is a concrete subclass of ICScannerFunctionalUnit class. ICScannerDevice creates instances of this class.
-    @discussion This represents the document feeder unit on the scanner.
+    //---------------------------------------------------------------------------------------- ICScannerFunctionalUnitDocumentFeeder
+    /*!
+  @class ICScannerFunctionalUnitDocumentFeeder
+  @abstract ICScannerFunctionalUnitDocumentFeeder is a concrete subclass of ICScannerFunctionalUnit class. ICScannerDevice creates instances of this class.
+  @discussion This represents the document feeder unit on the scanner.
 */
 
-IMAGECAPTURE_CLASS_AVAILABLE( 10_4, NA )
+IC_AVAILABLE(macos(10.4)) IC_UNAVAILABLE(ios)
 @interface ICScannerFunctionalUnitDocumentFeeder : ICScannerFunctionalUnit
 {
 @private
@@ -843,70 +781,62 @@
 }
 
 /*!
-    @property supportedDocumentTypes
-    @abstract ￼Supported document types. The values in this set are valid values defined by ICScannerDocumentType.
-
+  @property supportedDocumentTypes
+  @abstract ￼Supported document types. The values in this set are valid values defined by ICScannerDocumentType.
 */
-@property(readonly)   NSIndexSet*                   supportedDocumentTypes;
+@property (readonly) NSIndexSet* supportedDocumentTypes;
 
 /*!
-    @property documentType
-    @abstract ￼Current document type. This will always be one of the supported document types.
-
+  @property documentType
+  @abstract ￼Current document type. This will always be one of the supported document types.
 */
-@property(readwrite)  ICScannerDocumentType         documentType;
+@property (readwrite) ICScannerDocumentType documentType;
 
 /*!
-    @property documentSize
-    @abstract ￼Document size of the current document type expressed in current measurement unit.
-
+  @property documentSize
+  @abstract ￼Document size of the current document type expressed in current measurement unit.
 */
-@property(readonly) NSSize                          documentSize;
+@property (readonly) ICSize documentSize;
 
 /*!
-    @property supportsDuplexScanning
-    @abstract ￼Indicates whether duplex scanning is supported.
-
+  @property supportsDuplexScanning
+  @abstract ￼Indicates whether duplex scanning is supported.
 */
-@property(readonly)   BOOL                          supportsDuplexScanning;
+@property (readonly) BOOL supportsDuplexScanning;
 
 /*!
-    @property duplexScanningEnabled
-    @abstract ￼Indicates whether duplex scanning is enabled.
-
+  @property duplexScanningEnabled
+  @abstract ￼Indicates whether duplex scanning is enabled.
 */
-@property(readwrite)  BOOL                          duplexScanningEnabled;
+@property (readwrite) BOOL duplexScanningEnabled;
 
 /*!
-    @property documentLoaded
-    @abstract ￼Indicates whether the feeder has documents to scan.
-    @discussion This value will change when the document is loaded or removed from the feeder, if the scanner module has the capability to detect this state.
-
+  @property documentLoaded
+  @abstract ￼Indicates whether the feeder has documents to scan.
+  @discussion This value will change when the document is loaded or removed from the feeder, if the scanner module has the capability to detect this state.
 */
-@property(readonly)   BOOL                          documentLoaded;
+@property (readonly) BOOL documentLoaded;
 
 /*!
-    @property oddPageOrientation
-    @abstract ￼Desired orientation of the odd pages of the scanned document.
-    @discussion This property is set to ICEXIFOrientation1 initially. 
-
+  @property oddPageOrientation
+  @abstract ￼Desired orientation of the odd pages of the scanned document.
+  @discussion This property is set to ICEXIFOrientation1 initially.
 */
-@property(readwrite)  ICEXIFOrientationType         oddPageOrientation;
+@property (readwrite) ICEXIFOrientationType oddPageOrientation;
 
 /*!
-    @property evenPageOrientation
-    @abstract ￼Desired orientation of the even pages of the scanned document.
-    @discussion This property is set to ICEXIFOrientation1 initially. 
-
+  @property evenPageOrientation
+  @abstract ￼Desired orientation of the even pages of the scanned document.
+  @discussion This property is set to ICEXIFOrientation1 initially.
 */
-@property(readwrite)  ICEXIFOrientationType         evenPageOrientation;
+@property (readwrite) ICEXIFOrientationType evenPageOrientation;
 
 /*!
  @property reverseFeederPageOrder
  @abstract ￼Indicates whether the document feeder reads pages from back to front.
  
  */
-@property(readonly)   BOOL                          reverseFeederPageOrder;
+@property (readonly) BOOL reverseFeederPageOrder;
 
 NS_ASSUME_NONNULL_END
 
diff -ruN /tmp/70810-24984/ImageCaptureCore.framework/Headers/ImageCaptureConstants.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/ImageCaptureCore.framework/Headers/ImageCaptureConstants.h
--- /tmp/70810-24984/ImageCaptureCore.framework/Headers/ImageCaptureConstants.h	1969-12-31 16:00:00.000000000 -0800
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/ImageCaptureCore.framework/Headers/ImageCaptureConstants.h	2019-06-01 13:43:07.000000000 -0700
@@ -0,0 +1,248 @@
+//------------------------------------------------------------------------------------------------------------------------------
+//
+//  ImageCaptureConstants.h
+//  ImageCaptureCore
+//
+//  Copyright (c) 2008 Apple, Inc., all rights reserved.
+//
+//  Best viewed with the following settings: Tab width 4, Indent width 2, Wrap lines, Indent wrapped lines by 3, Page guide 128.
+//
+//------------------------------------------------------------------------------------------------------------------------------
+
+#pragma once
+
+#import <Foundation/Foundation.h>
+
+
+#define   ICRunLoopMode   @"com.apple.ImageCaptureCore"
+
+//------------------------------------------------------------------------------------------------------------------------------
+/*!
+  @ICEXIFOrientationType
+  @abstract Type representing EXIF Orientation tag value
+  @discussion The meaning of this value is defined by the EXIF specification. Here is what the letter F would look like if it were tagged correctly and displayed by a program that ignores the orientation tag (thus showing the stored image):
+
+               1             2             3             4
+
+            8888888       8888888            88       88
+            88                 88            88       88
+            8888             8888          8888       8888
+            88                 88            88       88
+            88                 88       8888888       8888888
+
+               5             6             7             8
+
+            8888888888    88                    88    8888888888
+            88  88        88  88            88  88        88  88
+            88            8888888888    8888888888            88
+
+*/
+
+extern NSErrorDomain const ICErrorDomain API_AVAILABLE(macos(10.15), ios(13.0));
+
+typedef NS_ENUM(NSUInteger, ICEXIFOrientationType)
+{
+    ICEXIFOrientation1  = 1,    // Normal
+    ICEXIFOrientation2  = 2,    // Flipped horizontally
+    ICEXIFOrientation3  = 3,    // Rotated 180°
+    ICEXIFOrientation4  = 4,    // Flipped vertically
+    ICEXIFOrientation5  = 5,    // Rotated 90° CCW and flipped vertically
+    ICEXIFOrientation6  = 6,    // Rotated 90° CCW
+    ICEXIFOrientation7  = 7,    // Rotated 90° CW and flipped vertically
+    ICEXIFOrientation8  = 8     // Rotated 90° CW
+};
+
+//------------------------------------------------------------------------------------------------------------------------------
+
+typedef NS_ENUM(NSInteger)
+{
+    ICReturnCodeThumbnailOffset           = -21000,
+    ICReturnCodeMetadataOffset            = -21050,
+    ICReturnCodeDownloadOffset            = -21100,
+    ICReturnCodeDeleteOffset              = -21150,
+    ICReturnCodeExFATOffset               = -21200,
+    ICReturnCodePTPOffset                 = -21250,
+    ICReturnCodeSystemOffset              = -21300,
+    ICReturnCodeDeviceOffset              = -21350,
+    ICReturnCodeDeviceConnection          = -21400,
+} ICReturnCodeOffset;
+
+
+typedef NS_ERROR_ENUM(ICErrorDomain, ICReturnThumbnailErrorCode) {
+
+    /* Item does not have thumbnail available. */
+    ICReturnThumbnailNotAvailable               = ICReturnCodeThumbnailOffset,
+    /* Item thumbnail request is being serviced. */
+    ICReturnThumbnailAlreadyFetching            = ICReturnCodeThumbnailOffset -1,
+    /* Item thumbnail request has been canceled. */
+    ICReturnThumbnailCanceled                   = ICReturnCodeThumbnailOffset -2,
+    /* Item thumbnail request completed with invalid result. */
+    ICReturnThumbnailInvalid                    = ICReturnCodeThumbnailOffset -3,
+};
+
+typedef NS_ERROR_ENUM(ICErrorDomain, ICReturnMetadataErrorCode) {
+
+    /* Item does not have metadata available. */
+    ICReturnMetadataNotAvailable                = ICReturnCodeMetadataOffset,
+    /* Item metadata request is being serviced. */
+    ICReturnMetadataAlreadyFetching             = ICReturnCodeMetadataOffset -1,
+    /* Item metadata request has been canceled. */
+    ICReturnMetadataCanceled                    = ICReturnCodeMetadataOffset -2,
+    /* Item metadata request completed with invalid result. */
+    ICReturnMetadataInvalid                     = ICReturnCodeMetadataOffset -3,
+};
+
+typedef NS_ERROR_ENUM(ICErrorDomain, ICReturnConnectionErrorCode) {
+
+    /* Device driver exited without request. */
+    ICReturnConnectionDriverExited                  = ICReturnCodeDeviceOffset,
+    /* Device closed session without request. */
+    ICReturnConnectionClosedSessionSuddenly         = ICReturnCodeDeviceOffset -1,
+    /* Device ejected without request. */
+    ICReturnConnectionEjectedSuddenly               = ICReturnCodeDeviceOffset -2,
+    /* Device reports session is already open. */
+    ICReturnConnectionSessionAlreadyOpen            = ICReturnCodeDeviceOffset -3,
+    /* Device reports eject has failed. */
+    ICReturnConnectionEjectFailed                   = ICReturnCodeDeviceOffset -4,
+    /* Failed to open a connection to the device. */
+    ICReturnConnectionFailedToOpen                  = ICReturnCodeDeviceConnection,
+    /* Failed to open the device. */
+    ICReturnConnectionFailedToOpenDevice            = ICReturnCodeDeviceConnection -1,
+};
+
+typedef NS_ERROR_ENUM(ICErrorDomain, ICLegacyReturnCode)
+{
+    /* An error occurred in communication between different components of Image Capture framework. */
+    ICLegacyReturnCodeCommunicationErr                = -9900,
+    /* The specified device is not found. */
+    ICLegacyReturnCodeDeviceNotFoundErr               = -9901,
+    /* The specified device is not open. */
+    ICLegacyReturnCodeDeviceNotOpenErr                = -9902,
+    /* Encountered a corrupt file */
+    ICLegacyReturnCodeFileCorruptedErr                = -9903,
+    /* There is Pending I/O */
+    ICLegacyReturnCodeIOPendingErr                    = -9904,
+    /* The specified object is invalid */
+    ICLegacyReturnCodeInvalidObjectErr                = -9905,
+    /* The specified property is invalid */
+    ICLegacyReturnCodeInvalidPropertyErr              = -9906,
+    /* The index of the object specified is outside of the available object indexes */
+    ICLegacyReturnCodeIndexOutOfRangeErr              = -9907,
+    /* Specifi property type not found on object */
+    ICLegacyReturnCodePropertyTypeNotFoundErr         = -9908,
+    /* Unable to yield device to a secondary process */
+    ICLegacyReturnCodeCannotYieldDevice               = -9909,
+    /* Device does not support data type */
+    ICLegacyReturnCodeDataTypeNotFoundErr             = -9910,
+    /* Unable to allocate memory */
+    ICLegacyReturnCodeDeviceMemoryAllocationErr       = -9911,
+    /* Generic internal error */
+    ICLegacyReturnCodeDeviceInternalErr               = -9912,
+    /* Generic parameter invalid error */
+    ICLegacyReturnCodeDeviceInvalidParamErr           = -9913,
+    /* Device already opened */
+    ICLegacyReturnCodeDeviceAlreadyOpenErr            = -9914,
+    /* Device USB locationID is not valid */
+    ICLegacyReturnCodeDeviceLocationIDNotFoundErr     = -9915,
+    /* Device FireWire GUID is not valid */
+    ICLegacyReturnCodeDeviceGUIDNotFoundErr           = -9916,
+    /* Device IOService point is not valid */
+    ICLegacyReturnCodeDeviceIOServicePathNotFoundErr  = -9917,
+    /* Device is not supported under ICA */
+    ICLegacyReturnCodeDeviceUnsupportedErr            = -9918,
+    /* Generic framework internal error */
+    ICLegacyReturnCodeFrameworkInternalErr            = -9919,
+    /* Generic ImageCaptureExtension internal error */
+    ICLegacyReturnCodeExtensionInternalErr            = -9920,
+    /* Session is invalid */
+    ICLegacyReturnCodeInvalidSessionErr               = -9921,
+};
+
+
+typedef NS_ERROR_ENUM(ICErrorDomain, ICReturnCode) {
+
+    /* Operation successful. */
+    ICReturnSuccess                               = 0,
+    /* An invalid parameter was found. */
+    ICReturnInvalidParam                          = -9922,
+    /* Communication between different components of Image Capture timed out. */
+    ICReturnCommunicationTimedOut                 = -9923,
+    /* The scan operation is canceled. */
+    ICReturnScanOperationCanceled                 = -9924,
+    /*  Scanner is being used by a local user. */
+    ICReturnScannerInUseByLocalUser               = -9925,
+    /* Scanner is being used by a remote user. */
+    ICReturnScannerInUseByRemoteUser              = -9926,
+    /* Failed to open a session on a specified device. */
+    ICReturnDeviceFailedToOpenSession             = -9927,
+    /* Failed to close a session on a specified device. */
+    ICReturnDeviceFailedToCloseSession            = -9928,
+    /* Failed to select a functional unit on the specified scanner. */
+    ICReturnScannerFailedToSelectFunctionalUnit   = -9929,
+    /* Overview scan operation failed to complete on the specified scanner. */
+    ICReturnScannerFailedToCompleteOverviewScan   = -9930,
+    /* Scan operation failed to complete on the specified scanner. */
+    ICReturnScannerFailedToCompleteScan           = -9931,
+    /* An unsolicited status information was received from a scanner. */
+    ICReturnReceivedUnsolicitedScannerStatusInfo  = -9932,
+    /* An unsolicited error information was received from a scanner. */
+    ICReturnReceivedUnsolicitedScannerErrorInfo   = -9933,
+    /* A non-specific error occurred while downloading a file. */
+    ICReturnDownloadFailed                        = -9934,
+    /* A non-specific error occurred while updownloading a file. */
+    ICReturnUploadFailed                          = -9935,
+    /* Failed to complete a pass-through (e.g., PTP pass-through) command. */
+    ICReturnFailedToCompletePassThroughCommand    = -9936,
+    /* A download operation was canceled. */
+    ICReturnDownloadCanceled                      = -9937,
+    /* Failed to enable tethered-capture on a camera device. */
+    ICReturnFailedToEnabeTethering                = -9938,
+    /* Failed to disable tethered-capture on a camera device. */
+    ICReturnFailedToDisabeTethering               = -9939,
+    /* A request to send a message to a device failed. */
+    ICReturnFailedToCompleteSendMessageRequest    = -9940,
+    /* A request to delete files failed. */
+    ICReturnDeleteFilesFailed                     = -9941,
+    /*  A request to delete files was canceled. */
+    ICReturnDeleteFilesCanceled                   = -9942,
+    /* The device is locked with a passcode. Its contents cannot be seen unless it is unlocked. */
+    ICReturnDeviceIsPasscodeLocked                = -9943,
+    /* Failed to take a tethered-capture picture on a camera device. */
+    ICReturnDeviceFailedToTakePicture             = -9944,
+    /* Failed to open session because software to communicate with the device is not installed. */
+    ICReturnDeviceSoftwareNotInstalled            = -9945,
+    /*  Failed to open session because software to communicate with the device is being installed. */
+    ICReturnDeviceSoftwareIsBeingInstalled        = -9946,
+    /* Software installation for the device has completed successfully. */
+    ICReturnDeviceSoftwareInstallationCompleted   = -9947,
+    /* Software installation for the device has been canceled. */
+    ICReturnDeviceSoftwareInstallationCanceled    = -9948,
+    /* Software installation for the device failed. */
+    ICReturnDeviceSoftwareInstallationFailed      = -9949,
+    /* Software for the device is not available from Apple. */
+    ICReturnDeviceSoftwareNotAvailable            = -9950,
+    /* A pairing request for a Apple Device failed. */
+    ICReturnDeviceCouldNotPair                    = -9951,
+    /* A unpairing request for a Apple Device failed. */
+    ICReturnDeviceCouldNotUnpair                  = -9952,
+    /* The device reports credentials are required to open the device. */
+    ICReturnDeviceNeedsCredentials                = -9953,
+    /* The device is currently enumerating assets. */
+    ICReturnDeviceIsBusyEnumerating               = -9954,
+    /* The device has experienced a general failure. */
+    ICReturnDeviceCommandGeneralFailure           = -9955,
+    /* Failed to complete a data transaction. */
+    ICReturnDeviceFailedToCompleteTransfer        = -9956,
+    /* Failed to send data. */
+    ICReturnDeviceFailedToSendData                = -9957,
+    /* Session is not open. */
+    ICReturnSessionNotOpened                      = -9958,
+    /* EXFAT volume is invalid, and cannot be enumerated. */
+    ICReturnExFATVolumeInvalid                  = ICReturnCodeExFATOffset,
+    /* Multierror */
+    ICReturnMultiErrorDictionary                = -30000,
+};
+
+#define ICReturnDeviceIsAccessRestrictedAppleDevice ICReturnDeviceIsPasscodeLocked
+
+//------------------------------------------------------------------------------------------------------------------------------
diff -ruN /tmp/70810-24984/ImageCaptureCore.framework/Headers/ImageCaptureCore.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/ImageCaptureCore.framework/Headers/ImageCaptureCore.h
--- /tmp/70810-24984/ImageCaptureCore.framework/Headers/ImageCaptureCore.h	2019-06-05 16:45:55.000000000 -0700
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/ImageCaptureCore.framework/Headers/ImageCaptureCore.h	2019-05-23 22:31:23.000000000 -0700
@@ -3,7 +3,7 @@
 //  ImageCaptureCore.h
 //  ImageCaptureCore
 //
-//  Copyright (c) 2008 Apple Inc., all rights reserved.
+//  Copyright (c) 2008-2019 Apple Inc., all rights reserved.
 //
 //  Best viewed with the following settings: Tab width 4, Indent width 2, Wrap lines, Indent wrapped lines by 3, Page guide 128.
 //
@@ -13,14 +13,14 @@
 
 #import <ImageCaptureCore/ImageCapturePlatform.h>
 
-#import <Foundation/Foundation.h>
-#import <ImageCaptureCore/ICCommonConstants.h>
-#import <ImageCaptureCore/ICDeviceBrowser.h>
 #import <ImageCaptureCore/ICDevice.h>
 #import <ImageCaptureCore/ICCameraItem.h>
+#import <ImageCaptureCore/ICCameraFile.h>
+#import <ImageCaptureCore/ICCameraFolder.h>
 #import <ImageCaptureCore/ICCameraDevice.h>
-#import <ImageCaptureCore/ICScannerFunctionalUnits.h>
+#import <ImageCaptureCore/ICDeviceBrowser.h>
 #import <ImageCaptureCore/ICScannerDevice.h>
+#import <ImageCaptureCore/ICScannerFunctionalUnits.h>
 #import <ImageCaptureCore/ICScannerBandData.h>
 
 //------------------------------------------------------------------------------------------------------------------------------
diff -ruN /tmp/70810-24984/ImageCaptureCore.framework/Headers/ImageCapturePlatform.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/ImageCaptureCore.framework/Headers/ImageCapturePlatform.h
--- /tmp/70810-24984/ImageCaptureCore.framework/Headers/ImageCapturePlatform.h	2019-06-05 16:45:55.000000000 -0700
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/ImageCaptureCore.framework/Headers/ImageCapturePlatform.h	2019-05-23 22:31:23.000000000 -0700
@@ -7,25 +7,31 @@
 
 #if TARGET_OS_IPHONE
     #define IMAGECAPTURE_PLATFORM_IOS
-#elif TARGET_OS_SIMULATOR
+#elif ( TARGET_OS_SIMULATOR  )
     #define IMAGECAPTURE_PLATFORM_SIM
+#elif ( TARGET_OS_TV  )
+    #define IMAGECAPTURE_PLATFORM_TV
 #else
     #define IMAGECAPTURE_PLATFORM_OSX
 #endif
 
-#if (TARGET_OS_IPHONE && !TARGET_OS_SIMULATOR)
+#if (TARGET_OS_IPHONE && !( TARGET_OS_SIMULATOR ) && !( TARGET_OS_TV ) )
     #define IMAGECAPTURE_IOS
 #endif
 
-#if (!TARGET_OS_IPHONE && TARGET_OS_SIMULATOR)
+#if (!TARGET_OS_IPHONE && ( TARGET_OS_SIMULATOR || TARGET_OS_TV ) )
     #define IMAGECAPTURE_SIM
 #endif
 
-#if ( (TARGET_OS_IPHONE || TARGET_OS_OSX ) && !TARGET_OS_SIMULATOR )
+#if ( (TARGET_OS_IPHONE || TARGET_OS_OSX ) && !TARGET_OS_SIMULATOR && !TARGET_OS_TV )
     #define IMAGECAPTURE_IOS_OSX
 #endif
 
-#if (TARGET_OS_IPHONE || TARGET_OS_SIMULATOR)
+#if ( (TARGET_OS_IPHONE || TARGET_OS_OSX || TARGET_OS_SIMULATOR ) && !TARGET_OS_TV )
+#define IMAGECAPTURE_IOS_OSX_SIM
+#endif
+
+#if (TARGET_OS_IPHONE || TARGET_OS_SIMULATOR  )
     #define IMAGECAPTURE_IOS_SIM
 #endif
 
@@ -41,57 +47,52 @@
 #if defined(IMAGECAPTURE_INTERNAL_BUILD)
 
 // Suppressed macros for internal builds still implementing and testing deprecated methods
-#define IMAGECAPTURE_AVAILABLE(_macIntro, _iosIntro) \
-NS_AVAILABLE(_macIntro, _iosIntro)
-
-#define IMAGECAPTURE_DEPRECATED(_macIntro, _macDep, _iosIntro, _iosDep) \
-NS_AVAILABLE(_macIntro, _iosIntro)
-
-#define IMAGECAPTURE_CLASS_AVAILABLE(_macIntro, _iosIntro) \
-NS_CLASS_AVAILABLE(_macIntro, _iosIntro)
+#define IC_AVAILABLE(args...) \
+API_AVAILABLE(args)
 
-#define IMAGECAPTURE_CLASS_DEPRECATED(_macIntro, _macDep, _iosIntro, _iosDep) \
-NS_CLASS_AVAILABLE(_macIntro, _iosIntro)
+#define IC_UNAVAILABLE(args...) \
+API_UNAVAILABLE(args)
 
-#define IMAGECAPTURE_ENUM_AVAILABLE(_macIntro, _iosIntro) \
-NS_ENUM_AVAILABLE(_macIntro, _iosIntro)
+#define IC_DEPRECATED( args... )
 
-#define IMAGECAPTURE_ENUM_DEPRECATED(_macIntro, _macDep, _iosIntro, _iosDep) \
-NS_ENUM_AVAILABLE(_macIntro, _iosIntro)
+#define IC_DEPRECATED_WITH_REPLACEMENT(msg, args... )
 
 // External builds
 #else
 
-#define IMAGECAPTURE_AVAILABLE(_macIntro, _iosIntro) \
-NS_AVAILABLE(_macIntro, _iosIntro)
+#define IC_AVAILABLE(args...) \
+API_AVAILABLE(args)
 
-#define IMAGECAPTURE_DEPRECATED(_macIntro, _macDep, _iosIntro, _iosDep) \
-NS_DEPRECATED(_macIntro, _macDep, _iosIntro, _iosDep)
+#define IC_UNAVAILABLE(args...) \
+API_UNAVAILABLE(args)
 
-#define IMAGECAPTURE_CLASS_AVAILABLE(_macIntro, _iosIntro) \
-NS_CLASS_AVAILABLE(_macIntro, _iosIntro)
+#define IC_DEPRECATED( args... ) \
+API_DEPRECATED( args )
 
-#define IMAGECAPTURE_CLASS_DEPRECATED(_macIntro, _macDep, _iosIntro, _iosDep) \
-NS_CLASS_DEPRECATED(_macIntro, _macDep, _iosIntro, _iosDep)
-
-#define IMAGECAPTURE_ENUM_AVAILABLE(_macIntro, _iosIntro) \
-NS_ENUM_AVAILABLE(_macIntro, _iosIntro)
-
-#define IMAGECAPTURE_ENUM_DEPRECATED(_macIntro, _macDep, _iosIntro, _iosDep) \
-NS_ENUM_DEPRECATED(_macIntro, _macDep, _iosIntro, _iosDep)
+#define IC_DEPRECATED_WITH_REPLACEMENT( args... ) \
+API_DEPRECATED_WITH_REPLACEMENT( args )
 
 #endif
 
 #if defined(IMAGECAPTURE_PLATFORM_OSX)
 
-// OSX Headers
+// macOS
 #import <Cocoa/Cocoa.h>
+#import <Foundation/NSGeometry.h>
+
+#define ICPoint                                                NSPoint
+#define ICRect                                                 NSRect
+#define ICSize                                                 NSSize
 
 #elif defined(IMAGECAPTURE_PLATFORM_IOS) || defined(IMAGECAPTURE_PLATFORM_SIM)
 
-// iOS Headers
+// iOS
 #import <Foundation/Foundation.h>
 
+#define ICPoint                                                CGPoint
+#define ICRect                                                 CGRect
+#define ICSize                                                 CGSize
+
 #else
 
 #error "Failure: ImageCapture -- unsupported platform"

```