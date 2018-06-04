#ImageCaptureCore.framework

``` diff
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/ImageCaptureCore.framework/Headers/ICCameraDevice.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/ImageCaptureCore.framework/Headers/ICCameraDevice.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/ImageCaptureCore.framework/Headers/ICCameraDevice.h	2017-12-12 22:07:10.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/ImageCaptureCore.framework/Headers/ICCameraDevice.h	2018-05-17 19:38:22.000000000 -0700
@@ -18,6 +18,7 @@
 
 #import <ImageCaptureCore/ICDevice.h>
 #import <ImageCaptureCore/ICCameraItem.h>
+#import <ImageCaptureCore/ImageCapturePlatform.h>
 
 CF_ASSUME_NONNULL_BEGIN
 
@@ -29,49 +30,49 @@
     @abstract   ICCameraDeviceCanTakePicture
     @discussion Indicates that the camera can capture a picture while it is connected, if the client sends a 'requestTakePicture' message to it.
 */
-extern NSString *const ICCameraDeviceCanTakePicture;
+IMAGECAPTURE_EXTERN NSString* const ICCameraDeviceCanTakePicture;
 
 /*!
     @const      ICCameraDeviceCanTakePictureUsingShutterReleaseOnCamera
     @abstract   ICCameraDeviceCanTakePictureUsingShutterReleaseOnCamera
     @discussion Indicates that the camera can capture a picture while it is connected, if the user presses the shutter release on the camera.
 */
-extern NSString *const ICCameraDeviceCanTakePictureUsingShutterReleaseOnCamera;
+IMAGECAPTURE_EXTERN NSString* const ICCameraDeviceCanTakePictureUsingShutterReleaseOnCamera;
 
 /*!
     @const      ICCameraDeviceCanDeleteOneFile
     @abstract   ICCameraDeviceCanDeleteOneFile
     @discussion Indicates that the camera can delete a file at a time while it is connected.
 */
-extern NSString *const ICCameraDeviceCanDeleteOneFile;
+IMAGECAPTURE_EXTERN NSString* const ICCameraDeviceCanDeleteOneFile;
 
 /*!
     @const      ICCameraDeviceCanDeleteAllFiles
     @abstract   ICCameraDeviceCanDeleteAllFiles
-    @discussion Indicates that the camera can delete all files in a single operation while it is connected. 
+    @discussion Indicates that the camera can delete all files in a single operation while it is connected.
 */
-extern NSString *const ICCameraDeviceCanDeleteAllFiles;
+IMAGECAPTURE_EXTERN NSString* const ICCameraDeviceCanDeleteAllFiles;
 
 /*!
     @const      ICCameraDeviceCanSyncClock
     @abstract   ICCameraDeviceCanSyncClock
     @discussion Indicates that the camera can synchronize its date and time with that of the host computer.
 */
-extern NSString *const ICCameraDeviceCanSyncClock;
+IMAGECAPTURE_EXTERN NSString* const ICCameraDeviceCanSyncClock;
 
 /*!
     @const      ICCameraDeviceCanReceiveFile
     @abstract   ICCameraDeviceCanReceiveFile
     @discussion Indicates that the host can upload files to the camera.
 */
-extern NSString *const ICCameraDeviceCanReceiveFile;
+IMAGECAPTURE_EXTERN NSString* const ICCameraDeviceCanReceiveFile;
 
 /*!
     @const      ICCameraDeviceCanAcceptPTPCommands
     @abstract   ICCameraDeviceCanAcceptPTPCommands
     @discussion Indicates that the camera can accept PTP commands.
 */
-extern NSString *const ICCameraDeviceCanAcceptPTPCommands;
+IMAGECAPTURE_EXTERN NSString* const ICCameraDeviceCanAcceptPTPCommands;
 
 //------------------------------------------------------------------------------------------------------------------------------
 // Allowed keys in the options dictionary used when downloading a file from the camera
@@ -81,139 +82,139 @@
     @abstract   ICDownloadsDirectoryURL
     @discussion The value for this key should be an NSURL object referencing a writable directory. The downloaded files will be saved in that directory.
 */
-extern NSString *const ICDownloadsDirectoryURL;
+IMAGECAPTURE_EXTERN NSString* const ICDownloadsDirectoryURL;
 
 /*!
     @const      ICSaveAsFilename
     @abstract   ICSaveAsFilename
     @discussion The value for this key should be an NSString object containing the name to be used for the downloaded file.
 */
-extern NSString *const ICSaveAsFilename;
+IMAGECAPTURE_EXTERN NSString* const ICSaveAsFilename;
 
 /*!
     @const      ICSavedFilename
     @abstract   ICSavedFilename
-    @discussion The value for this key will be an NSString object containing the actual name of the saved file. The options dictionary returned in didDownloadFile:error:options:contextInfo: will have this key. 
+    @discussion The value for this key will be an NSString object containing the actual name of the saved file. The options dictionary returned in didDownloadFile:error:options:contextInfo: will have this key.
 */
-extern NSString *const ICSavedFilename;
+IMAGECAPTURE_EXTERN NSString* const ICSavedFilename;
 
 /*!
     @const      ICSavedAncillaryFiles
     @abstract   ICSavedAncillaryFiles
     @discussion The value for this key will be an NSArray object containing names of files associated with the primary file that is downloaded. The options dictionary returned in didDownloadFile:error:options:contextInfo: may have this key.
 */
-extern NSString *const ICSavedAncillaryFiles;
+IMAGECAPTURE_EXTERN NSString* const ICSavedAncillaryFiles;
 
 /*!
     @const      ICOverwrite
     @abstract   ICOverwrite
     @discussion The value for this key should be an NSNumber object representing a boolean value. If this value is YES, the downloaded file will overwrite an existing file with the same name and extension.
 */
-extern NSString *const ICOverwrite;
+IMAGECAPTURE_EXTERN NSString* const ICOverwrite;
 
 /*!
     @const      ICDeleteAfterSuccessfulDownload
     @abstract   ICDeleteAfterSuccessfulDownload
     @discussion The value for this key should be an NSNumber object representing a boolean value. If this value is YES, the file will be deleted from the device after it is succcessfully downloaded.
 */
-extern NSString *const ICDeleteAfterSuccessfulDownload;
+IMAGECAPTURE_EXTERN NSString* const ICDeleteAfterSuccessfulDownload;
 
 /*!
     @const      ICDownloadSidecarFiles
     @abstract   ICDownloadSidecarFiles
     @discussion The value for this key should be an NSNumber object representing a boolean value. If this value is YES, all sidecar files will be downloaded along with the media file.
 */
-extern NSString *const ICDownloadSidecarFiles;
+IMAGECAPTURE_EXTERN NSString* const ICDownloadSidecarFiles;
 
 //--------------------------------------------------------------------------------------------------------- Forward Declarations
 
 @class ICCameraDevice;
 
 //------------------------------------------------------------------------------------------------------- ICCameraDeviceDelegate
-/*! 
+/*!
   @protocol ICCameraDeviceDelegate  <ICDeviceDelegate>
   @abstract A delegate of ICCameraDevice must conform to ICCameraDeviceDelegate protocol.
   @discussion The ICCameraDeviceDelegate protocol inherits from the ICDeviceDelegate protocol.
 */
 
-@protocol ICCameraDeviceDelegate  <ICDeviceDelegate>
-
-@optional
+@protocol ICCameraDeviceDelegate <ICDeviceDelegate>
 
-/*! 
+/*!
   @method cameraDevice:didAddItem:
   @abstract This message is sent when an object is added to the device.
   @discussion The object may be an instance of ICCameraFolder or ICCameraFile class.
 */
-- (void)cameraDevice:( ICCameraDevice*)camera didAddItem:( ICCameraItem*)item;
+- (void)cameraDevice:(ICCameraDevice*)camera didAddItem:(ICCameraItem*)item;
 
-/*! 
- @method cameraDevice:didAddItems:
- @abstract This message is sent when an object or objects are added to the device.  Instead of
- receive one message per object, an NSArray of objects is sent.
- @discussion The objects may be instances of ICCameraFolder or ICCameraFile class.
+/*!
+ @method cameraDevice:didRemoveItem:
+ @abstract This message is sent when an object is removed from the device.
+ @discussion The object may be an instance of ICCameraFolder or ICCameraFile class.
  */
-- (void)cameraDevice:( ICCameraDevice*)camera didAddItems:( NSArray<ICCameraItem*>*)items;
-
-/*! 
-  @method cameraDevice:didRemoveItem:
-  @abstract This message is sent when an object is removed from the device.
-  @discussion The object may be an instance of ICCameraFolder or ICCameraFile class.
-*/
-- (void)cameraDevice:( ICCameraDevice*)camera didRemoveItem:( ICCameraItem*)item;
-
-/*! 
-  @method cameraDevice:didRemoveItems:
-  @abstract This message is sent when an object or objects are removed from the device.
-  @discussion The objects may be instances of ICCameraFolder or ICCameraFile class. This method supercedes 'cameraDevice:didRemoveItem:' method described above.
-*/
-- (void)cameraDevice:( ICCameraDevice*)camera didRemoveItems:( NSArray<ICCameraItem*>*) items;
+- (void)cameraDevice:(ICCameraDevice*)camera didRemoveItem:(ICCameraItem*)item;
 
-/*! 
+/*!
  @method cameraDevice:didRenameItems:
  @abstract This message is sent when an object or objects are renamed on the device.
- @discussion The objects may be instances of ICCameraFolder or ICCameraFile class. 
+ @discussion The objects may be instances of ICCameraFolder or ICCameraFile class.
  */
-- (void)cameraDevice:( ICCameraDevice*)camera didRenameItems:( NSArray<ICCameraItem*> *) items;
+- (void)cameraDevice:(ICCameraDevice*)camera didRenameItems:(NSArray<ICCameraItem*>*)items;
 
-/*! 
+/*!
   @method cameraDevice:didCompleteDeleteFilesWithError:
   @abstract This message is sent after the camera device completes a delete operation initiated by sending a 'requestDeleteFiles:' message to that device.
   @discusson This message is sent after the camera device completes a delete operation initiated by sending a 'requestDeleteFiles:' message to that device.
 */
-- (void)cameraDevice:( ICCameraDevice*)scanner didCompleteDeleteFilesWithError:(nullable NSError*)error;
+- (void)cameraDevice:(ICCameraDevice*)scanner didCompleteDeleteFilesWithError:(nullable NSError*)error;
 
-/*! 
+/*!
   @method cameraDeviceDidChangeCapability:
-  @abstract This message is sent when the capability of a device changes.
-  @discussion This usually happens when the device module takes control or yields control of the device.
+  @abstract This message is sent when a capability of a device changes.
+  @discussion Detailed capabilitiy descriptions are provided at the top of this header file.
 */
-- (void)cameraDeviceDidChangeCapability:( ICCameraDevice*)camera;
+- (void)cameraDeviceDidChangeCapability:(ICCameraDevice*)camera;
 
-/*! 
+/*!
   @method cameraDevice:didReceiveThumbnailForItem:
   @abstract This message is sent when the thumbnail requested for an item on a device is available.
 */
-- (void)cameraDevice:( ICCameraDevice*)camera didReceiveThumbnailForItem:( ICCameraItem*)item;
+- (void)cameraDevice:(ICCameraDevice*)camera didReceiveThumbnailForItem:(ICCameraItem*)item;
 
-/*! 
+/*!
   @method cameraDevice:didReceiveMetadataForItem:
   @abstract This message is sent when the metadata requested for an item on a device is available.
 */
-- (void)cameraDevice:( ICCameraDevice*)camera didReceiveMetadataForItem:( ICCameraItem*)item;
+- (void)cameraDevice:(ICCameraDevice*)camera didReceiveMetadataForItem:(ICCameraItem*)item;
 
-/*! 
+/*!
   @method cameraDevice:didReceivePTPEvent:
   @abstract This message is sent to the delegate to convey a PTP event.
 */
-- (void)cameraDevice:( ICCameraDevice*)camera didReceivePTPEvent:( NSData*)eventData;
+- (void)cameraDevice:(ICCameraDevice*)camera didReceivePTPEvent:(NSData*)eventData;
 
-/*! 
+/*!
   @method deviceDidBecomeReadyWithCompleteContentCatalog:
   @abstract This message is sent when the camera device is done enumerating its content and is ready to receive requests.
   @discussion A session must be opened on the device in order to enumerate its content and make it ready to receive requests.
 */
-- (void)deviceDidBecomeReadyWithCompleteContentCatalog:( ICDevice*)device;
+- (void)deviceDidBecomeReadyWithCompleteContentCatalog:(ICDevice*)device;
+
+@optional
+
+/*!
+ @method cameraDevice:didAddItems:
+ @abstract This message is sent when an object or objects are added to the device.  Instead of
+ receiving one message per object, an NSArray of objects is sent.
+ @discussion The objects may be instances of ICCameraFolder or ICCameraFile class.
+ */
+- (void)cameraDevice:(ICCameraDevice*)camera didAddItems:(NSArray<ICCameraItem*>*)items;
+
+/*!
+ @method cameraDevice:didRemoveItems:
+ @abstract This message is sent when an object or objects are removed from the device.
+ @discussion The objects may be instances of ICCameraFolder or ICCameraFile class. This method supercedes 'cameraDevice:didRemoveItem:' method described above.
+ */
+- (void)cameraDevice:(ICCameraDevice*)camera didRemoveItems:(NSArray<ICCameraItem*>*)items;
 
 /*!
  @method cameraDevice:shouldGetThumbnailOfItem:
@@ -221,19 +222,19 @@
  If the request is no longer wanted, eg: the item is no longer displayed on the screen, the client can return NO and abort sending
  a request down to the camera device, speeding up the exection queue.
  */
-- (BOOL)cameraDevice:( ICCameraDevice*)cameraDevice shouldGetThumbnailOfItem:( ICCameraItem*)item;
+- (BOOL)cameraDevice:(ICCameraDevice*)cameraDevice shouldGetThumbnailOfItem:(ICCameraItem*)item;
 
 /*!
  @abstract This message is sent when the camera device is about to execute queued requests for the metadata of a specific item.
  If the request is no longer wanted, eg: the item is no longer displayed on the screen, the client can return NO and abort sending
  a request down to the camera device, speeding up the execution queue.
  */
-- (BOOL)cameraDevice:( ICCameraDevice*)cameraDevice shouldGetMetadataOfItem:( ICCameraItem*)item;
+- (BOOL)cameraDevice:(ICCameraDevice*)cameraDevice shouldGetMetadataOfItem:(ICCameraItem*)item;
 
 @end
 
 //----------------------------------------------------------------------------------------------- ICCameraDeviceDownloadDelegate
-/*! 
+/*!
   @protocol ICCameraDeviceDownloadDelegate <NSObject>
   @abstract The object passed in as 'downloadDelegate' in the 'requestDownloadFile:options:downloadDelegate:didDownloadSelector:contextInfo:' message must conform to ICCameraDeviceDownloadDelegate protocol.
 */
@@ -242,18 +243,18 @@
 
 @optional
 
-/*! 
+/*!
   @method didDownloadFile:error:options:contextInfo:
   @abstract This message is sent to the delegate when the requested download operation is complete.
 */
-- (void)didDownloadFile:( ICCameraFile*)file error:(nullable NSError*)error options:(nullable NSDictionary<NSString*,id>*)options contextInfo:(nullable void*)contextInfo;
+- (void)didDownloadFile:(ICCameraFile*)file error:(nullable NSError*)error options:(nullable NSDictionary<NSString*, id>*)options contextInfo:(nullable void*)contextInfo;
 
-/*! 
+/*!
   @method didReceiveDownloadProgressForFile:downloadedBytes:maxBytes:
   @abstract This message is sent to the delegate to provide status of the download operation.
 */
 
-- (void)didReceiveDownloadProgressForFile:( ICCameraFile*)file downloadedBytes:(off_t)downloadedBytes maxBytes:(off_t)maxBytes;
+- (void)didReceiveDownloadProgressForFile:(ICCameraFile*)file downloadedBytes:(off_t)downloadedBytes maxBytes:(off_t)maxBytes;
 
 @end
 
@@ -262,7 +263,7 @@
     @class ICCameraDevice
     @abstract ICCameraDevice is a concrete subclass of ICDevice class. ICDeviceBrowser creates instances of this class.
 */
-
+IMAGECAPTURE_CLASS_AVAILABLE( 10_4, NA )
 @interface ICCameraDevice : ICDevice
 {
 @private
@@ -274,142 +275,142 @@
     @abstract Indicates if the device has reported battery charge level￼.
 
 */
-@property(readonly)   BOOL            batteryLevelAvailable;
+@property (readonly) BOOL batteryLevelAvailable;
 
 /*!
     @property batteryLevel
     @abstract ￼Indicates the battery charge level. Its value ranges from 0 to 100.
 
 */
-@property(readonly)   NSUInteger      batteryLevel;
+@property (readonly) NSUInteger batteryLevel;
 
 /*!
     @property contentCatalogPercentCompleted
     @abstract ￼Indicates the percentage of content cataloging completed on the device. Its value ranges from 0 to 100.
 
 */
-@property(readonly)   NSUInteger      contentCatalogPercentCompleted;
+@property (readonly) NSUInteger contentCatalogPercentCompleted;
 
 /*!
     @property contents
     @abstract ￼Contents of the camera. The structure of the elements in this array will reflect the folder structure of the storage reported by the camera. Each item in this array will correspond to a storage on the camera.
 
 */
-@property(readonly, nullable)   NSArray<ICCameraItem*>*        contents;
+@property (readonly, nullable) NSArray<ICCameraItem*>* contents;
 
 /*!
     @property mediaFiles
     @abstract ￼The property mediaFiles represents all image, movie and audio files on the camera. These files are returned as a single array without regard to the folder hierarchy used to store these files on the camera.
 
 */
-@property(readonly, nullable)   NSArray<ICCameraItem*>*        mediaFiles;
+@property (readonly, nullable) NSArray<ICCameraItem*>* mediaFiles;
 
 /*!
     @property timeOffset
     @abstract Indicates the time offset, in seconds, between the camera's clock and the computer's clock￼. This value is positive if the camera's clock is ahead of the computer's clock. This property should be ignored if the camera's capabilities property does not contain ICCameraDeviceCanSyncClock.
 
 */
-@property(readonly)   NSTimeInterval  timeOffset;
+@property (readonly) NSTimeInterval timeOffset;
 
 /*!
     @property isAccessRestrictedAppleDevice
     @abstract Set to YES if the device is made by Apple and is pass-coded locked and connected to an untrusted host.
 
 */
-@property(readonly)   BOOL            isAccessRestrictedAppleDevice;
+@property (readonly) BOOL isAccessRestrictedAppleDevice;
 
 /*!
     @property mountPoint
     @abstract Filesystem mount point for a device with transportType of ICTransportTypeMassStorage. This will be NULL for all other devices.
 
 */
-@property(readonly, nullable)   NSString*       mountPoint;
+@property (readonly, nullable) NSString* mountPoint;
 
 /*!
     @property tetheredCaptureEnabled
-    @abstract This property is set to YES when tethered capture is enabled on the device. 
+    @abstract This property is set to YES when tethered capture is enabled on the device.
     @discussion Use 'requestEnableTethering' and 'requestDisableTethering' to enable or disable tethered capture on the device.
 
 */
-@property(readonly)             BOOL            tetheredCaptureEnabled;
+@property (readonly) BOOL tetheredCaptureEnabled;
 
-/*! 
+/*!
   @method filesOfType:
-  @abstract This method returns an array of files on the camera of type fileType. 
+  @abstract This method returns an array of files on the camera of type fileType.
   @discussion The fileType string is one of the following Uniform Type Identifier strings: kUTTypeImage, kUTTypeMovie, kUTTypeAudio, or kUTTypeData.
 */
-- (nullable NSArray<NSString*>*)filesOfType:( NSString*)fileUTType;
+- (nullable NSArray<NSString*>*)filesOfType:(NSString*)fileUTType;
 
-/*! 
+/*!
   @method requestSyncClock
   @abstract Synchronize camera's clock with the computer's clock. You should send this request only if the camera has the 'ICCameraDeviceCanSyncClock' capability.
 */
 - (void)requestSyncClock;
 
-/*! 
+/*!
   @method requestEnableTethering
   @abstract Send this message to enable tethered capture on the camera device if the camera has the 'ICCameraDeviceCanTakePicture' capability.
 */
 - (void)requestEnableTethering;
 
-/*! 
+/*!
   @method requestDisableTethering
   @abstract Send this message to disable tethered capture on the camera device if the camera has the 'ICCameraDeviceCanTakePicture' capability and if your process has already sent a 'requestEnableTethering' to it.
 */
 - (void)requestDisableTethering;
 
-/*! 
+/*!
   @method requestTakePicture
   @abstract Capture a new image using the camera, the camera capabilities include 'ICCameraDeviceCanTakePicture'.
   @discussion You MUST send 'requestEnableTethering' message to the camera before sending 'requestTakePicture' message.
 */
 - (void)requestTakePicture;
 
-/*! 
+/*!
   @method requestDeleteFiles
   @abstract Deletes files.
 */
-- (void)requestDeleteFiles:( NSArray<ICCameraItem*>*)files;
+- (void)requestDeleteFiles:(NSArray<ICCameraItem*>*)files;
 
-/*! 
+/*!
   @method cancelDelete
   @abstract Cancels the current delete operation started by sending a 'requestDeleteFiles:'.
 */
 - (void)cancelDelete;
 
-/*! 
+/*!
   @method requestDownloadFile:options:downloadDelegate:didDownloadSelector:contextInfo:
   @abstract Download a file from the camera. Please refer to the top of this header for information about the options.
   @discussion The downloadDelegate passed must not be nil. When this request is completed, the didDownloadSelector of the downloadDelegate object is called.The didDownloadSelector should have the same signature as: - (void)didDownloadFile:(ICCameraFile*)file error:(NSError*)error options:(NSDictionary*)options contextInfo:(void*)contextInfo. The content of error returned should be examined to determine if the request completed successfully. Please see discussion above for 'ICCameraDeviceDownloadDelegate' protocol for more information.
 */
-- (void)requestDownloadFile:( ICCameraFile*)file options:(nullable NSDictionary<NSString*,id>*)options downloadDelegate:( id<ICCameraDeviceDownloadDelegate>)downloadDelegate didDownloadSelector:( SEL)selector contextInfo:(nullable void*)contextInfo;
+- (void)requestDownloadFile:(ICCameraFile*)file options:(nullable NSDictionary<NSString*, id>*)options downloadDelegate:(id<ICCameraDeviceDownloadDelegate>)downloadDelegate didDownloadSelector:(SEL)selector contextInfo:(nullable void*)contextInfo;
 
-/*! 
+/*!
   @method cancelDownload
   @abstract Cancels the current download operation.
 */
 - (void)cancelDownload;
 
-/*! 
+/*!
   @method requestUploadFile:options:uploadDelegate:didUploadSelector:contextInfo:
   @abstract Upload a file at fileURL to the camera. The options dictionary is not used in this version.
   @discussion The uploadDelegate passed must not be nil. When this request is completed, the didUploadSelector of the uploadDelegate object is called. The didUploadSelector should have the same signature as: - (void)didUploadFile:(NSURL*)fileURL error:(NSError*)error contextInfo:(void*)contextInfo. The content of error returned should be examined to determine if the request completed successfully.
 */
-- (void)requestUploadFile:( NSURL*)fileURL options:(nullable NSDictionary<NSString*,id>*)options uploadDelegate:( id)uploadDelegate didUploadSelector:( SEL)selector contextInfo:(nullable void*)contextInfo;
+- (void)requestUploadFile:(NSURL*)fileURL options:(nullable NSDictionary<NSString*, id>*)options uploadDelegate:(id)uploadDelegate didUploadSelector:(SEL)selector contextInfo:(nullable void*)contextInfo;
 
-/*! 
+/*!
   @method requestReadDataFromFile:atOffset:length:readDelegate:didReadDataSelector:contextInfo:
   @abstract This method asynchronously reads data of a specified length from a specified offset.
   @discussion The readDelegate passed must not be nil. When this request is completed, the didReadDataSelector of the readDelegate object is called. The didReadDataSelector should have the same signature as: - (void)didReadData:(NSData*)data fromFile:(ICCameraFile*)file error:(NSError*)error contextInfo:(void*)contextInfo. The content of error returned should be examined to determine if the request completed successfully.
 */
-- (void)requestReadDataFromFile:( ICCameraFile*)file atOffset:(off_t)offset length:(off_t)length readDelegate:( id)readDelegate didReadDataSelector:( SEL)selector contextInfo:(nullable void*)contextInfo;
+- (void)requestReadDataFromFile:(ICCameraFile*)file atOffset:(off_t)offset length:(off_t)length readDelegate:(id)readDelegate didReadDataSelector:(SEL)selector contextInfo:(nullable void*)contextInfo;
 
-/*! 
+/*!
   @method requestSendPTPCommand:outData:sendCommandDelegate:sendCommandDelegate:contextInfo:
   @abstract This method asynchronously sends a PTP command to a camera.
   @discussion This should be sent only if the 'capabilities' property contains 'ICCameraDeviceCanAcceptPTPCommands'. All PTP cameras have this capability. The response to this command will be delivered using didSendCommandSelector of sendCommandDelegate. The didSendCommandSelector should have the same signature as: - (void)didSendPTPCommand:(NSData*)command inData:(NSData*)data response:(NSData*)response error:(NSError*)error contextInfo:(void*)contextInfo. The content of error returned should be examined to determine if the request completed successfully.
 */
-- (void)requestSendPTPCommand:( NSData*)command outData:( NSData*)data sendCommandDelegate:( id)sendCommandDelegate didSendCommandSelector:( SEL)selector contextInfo:(nullable void*)contextInfo;
+- (void)requestSendPTPCommand:(NSData*)command outData:(NSData*)data sendCommandDelegate:(id)sendCommandDelegate didSendCommandSelector:(SEL)selector contextInfo:(nullable void*)contextInfo;
 
 CF_ASSUME_NONNULL_END
 
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/ImageCaptureCore.framework/Headers/ICCameraItem.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/ImageCaptureCore.framework/Headers/ICCameraItem.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/ImageCaptureCore.framework/Headers/ICCameraItem.h	2017-12-12 22:07:10.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/ImageCaptureCore.framework/Headers/ICCameraItem.h	2018-05-17 19:38:22.000000000 -0700
@@ -13,11 +13,13 @@
 
 /*!
     @header ICCameraItem
-    @abstract ICCameraItem is an abstract class that represents an item in an ICCameraDevice object. ICCameraDevice object creates instances of two concrete subclasses of ICCameraItem: ICCameraFolder and ICCameraFile.
+    @abstract ICCameraItem is an abstract class that represents an item in an ICCameraDevice object. ICCameraDevice object
+   creates instances of two concrete subclasses of ICCameraItem: ICCameraFolder and ICCameraFile.
 */
 
 //------------------------------------------------------------------------------------------------------------------------------
 
+#import <ImageCaptureCore/ImageCapturePlatform.h>
 #import <ImageCaptureCore/ICCommonConstants.h>
 
 //------------------------------------------------------------------------------------------------------------------------------
@@ -26,16 +28,18 @@
 @class ICCameraFolder;
 
 //----------------------------------------------------------------------------------------------------------------- ICCameraItem
-/*! 
+/*!
   @class ICCameraItem
-  @abstract ICCameraItem is an abstract class that represents an item in an ICCameraDevice object. ICCameraDevice object creates instances of two concrete subclasses of ICCameraItem: ICCameraFolder and ICCameraFile.
+  @abstract ICCameraItem is an abstract class that represents an item in an ICCameraDevice object. ICCameraDevice object creates
+  instances of two concrete subclasses of ICCameraItem: ICCameraFolder and ICCameraFile.
 */
 CF_ASSUME_NONNULL_BEGIN
 
+IMAGECAPTURE_CLASS_AVAILABLE( 10_4, NA )
 @interface ICCameraItem : NSObject
 {
 @private
-    id  _itemProperties;
+    id _itemProperties;
 }
 
 /*!
@@ -43,125 +47,139 @@
     @abstract ￼Parent device of this folder.
 
 */
-@property(readonly)                                             ICCameraDevice* device;
+@property (readonly) ICCameraDevice* device;
 
 /*!
     @property parentFolder
     @abstract ￼Parent folder of this folder. The root folder's parentFolder is nil.
 
 */
-@property(readonly)                                             ICCameraFolder* parentFolder;
+@property (readonly) ICCameraFolder* parentFolder;
 
 /*!
     @property name
     @abstract ￼Name of this folder.
 
 */
-@property(readonly)                                             NSString*       name;
+@property (readonly) NSString* name;
 
 /*!
     @property UTI
-    @abstract ￼Item UTI. This is an Uniform Type Identifier string. It is one of: kUTTypeFolder, kUTTypeImage, kUTTypeMovie, kUTTypeAudio, or kUTTypeData.
+    @abstract ￼Item UTI. This is an Uniform Type Identifier string. It is one of: kUTTypeFolder, kUTTypeImage, kUTTypeMovie,
+   kUTTypeAudio, or kUTTypeData.
 
 */
-@property(readonly)                                             NSString*       UTI;
+@property (readonly) NSString* UTI;
 
 /*!
     @property fileSystemPath
     @abstract ￼The file system path of the item for items on a device with transportType of ICTransportTypeMassStorage.
 
 */
-@property(nullable,readonly)                                             NSString*       fileSystemPath;
+@property (nullable, readonly) NSString* fileSystemPath;
 
 /*!
     @property locked
     @abstract ￼Indicates the protection state of this folder. It is locked if the storage card in the camera is locked.
 
 */
-@property(readonly, getter=isLocked)                            BOOL            locked;
+@property (readonly, getter=isLocked) BOOL locked;
 
 /*!
     @property raw
     @abstract ￼Indicates if the file is a raw image file.
 
 */
-@property(readonly, getter=isRaw)                               BOOL            raw;
+@property (readonly, getter=isRaw) BOOL raw;
 
 /*!
     @property inTemporaryStore
-    @abstract ￼Indicates if this folder is in a temporary store. A temporary store may be used by the device when images are captures on the device when it is tethered to the computer.
+    @abstract ￼Indicates if this folder is in a temporary store. A temporary store may be used by the device when images are
+   captures on the device when it is tethered to the computer.
 
 */
-@property(readonly, getter=isInTemporaryStore)                  BOOL            inTemporaryStore;
+@property (readonly, getter=isInTemporaryStore) BOOL inTemporaryStore;
 
 /*!
     @property creationDate
     @abstract ￼Creation date of this file. This information is usually the same as the EXIF creation date.
 
 */
-@property(nullable,readonly)                                             NSDate*         creationDate;
+@property (nullable, readonly) NSDate* creationDate;
 
 /*!
     @property modificationDate
     @abstract ￼Modification date of this file. This information is usually the same as the EXIF modification date.
 
 */
-@property(nullable,readonly)                                             NSDate*         modificationDate;
+@property (nullable, readonly) NSDate* modificationDate;
 
 /*!
     @property thumbnailIfAvailable
-    @abstract ￼Thumbnail for the item if one is readily available. If one is not readily available, accessing this property will send a message to the device requesting a thumbnail for the file. The delegate of the device will be notified via method "cameraDevice:didReceiveThumbnailForItem:", if this method is implemented on by the delegate.
+    @abstract ￼Thumbnail for the item if one is readily available. If one is not readily available, accessing this property will
+   send a message to the device requesting a thumbnail for the file. The delegate of the device will be notified via method
+   "cameraDevice:didReceiveThumbnailForItem:", if this method is implemented on by the delegate.
 
 */
-@property(nullable,readonly)                                             CGImageRef      thumbnailIfAvailable;
+@property (nullable, readonly)
+CGImageRef thumbnailIfAvailable;
 
 /*!
  @property largeThumbnailIfAvailable
- @abstract Large thumbnail for the item if one is readily available. If one is not readily available, accessing this property will send a message to the device requesting a thumbnail for the file. The delegate of the device will be notified via method "cameraDevice:didReceiveThumbnailForItem:", if this method is implemented on by the delegate.
- 
+ @abstract Large thumbnail for the item if one is readily available. If one is not readily available, accessing this property
+ will send a message to the device requesting a thumbnail for the file. The delegate of the device will be notified via method
+ "cameraDevice:didReceiveThumbnailForItem:", if this method is implemented on by the delegate.
+
  */
-@property(nullable,readonly)                                             CGImageRef      largeThumbnailIfAvailable;
+@property (nullable, readonly)
+CGImageRef largeThumbnailIfAvailable;
 
 /*!
     @property metadataIfAvailable
-    @abstract ￼Metadata for the file if one is readily available. If one is not readily available, accessing this property will send a message to the device requesting a thumbnail for the file. The delegate of the device will be notified via method "cameraDevice:didReceiveMetadataForItem:", if this method is implemented on by the delegate.
+    @abstract ￼Metadata for the file if one is readily available. If one is not readily available, accessing this property will
+   send a message to the device requesting a thumbnail for the file. The delegate of the device will be notified via method
+   "cameraDevice:didReceiveMetadataForItem:", if this method is implemented on by the delegate.
 
 */
-@property(nullable,readonly)                                             NSDictionary<NSString*,id>*   metadataIfAvailable;
+@property (nullable, readonly) NSDictionary<NSString*, id>* metadataIfAvailable;
 
 /*!
     @property userData
-    @abstract ￼A mutable dictionary to store arbitrary key-value pairs associated with a camera item object. This can be used by view objects that bind to this object to store "house-keeping" information.
+    @abstract ￼A mutable dictionary to store arbitrary key-value pairs associated with a camera item object. This can be used by
+   view objects that bind to this object to store "house-keeping" information.
 
 */
-@property(nullable,readonly)                                             NSMutableDictionary*  userData;
+@property (nullable, readonly) NSMutableDictionary* userData;
 
 /*!
     @property ptpObjectHandle
-    @abstract PTP object handle value if the item is on a camera that uses PTP protocol. The value of this property is set to 0 if the camera does not use PTP protocol.
+    @abstract PTP object handle value if the item is on a camera that uses PTP protocol. The value of this property is set to 0
+   if the camera does not use PTP protocol.
 
 */
-@property(readonly)                                             unsigned int    ptpObjectHandle;
+@property (readonly) unsigned int ptpObjectHandle;
 
 /*!
  @property addedAfterContentCatalogCompleted
- @abstract This property is set if the file is captured on the device after the device's content is fully enumerated. This does not apply to files added as a result of adding a new store to the device. 
- 
+ @abstract This property is set if the file is captured on the device after the device's content is fully enumerated. This does
+ not apply to files added as a result of adding a new store to the device.
+
  */
-@property(readonly, getter=wasAddedAfterContentCatalogCompleted) BOOL           addedAfterContentCatalogCompleted;
+@property (readonly, getter=wasAddedAfterContentCatalogCompleted) BOOL addedAfterContentCatalogCompleted;
 
 @end
 
 //--------------------------------------------------------------------------------------------------------------- ICCameraFolder
-/*! 
+/*!
   @class ICCameraFolder
   @abstract This class represents a folder on an ICCameraDevice object.
 */
 
+IMAGECAPTURE_CLASS_AVAILABLE( 10_4, NA )
 @interface ICCameraFolder : ICCameraItem
 {
 @private
-    id  _folderProperties;
+    id _folderProperties;
 }
 
 /*!
@@ -169,20 +187,21 @@
     @abstract ￼A list of items contained by this folder.
 
 */
-@property(readonly)   NSArray<ICCameraItem*>*      contents;
+@property (readonly) NSArray<ICCameraItem*>* contents;
 
 @end
 
 //----------------------------------------------------------------------------------------------------------------- ICCameraFile
-/*! 
+/*!
   @class ICCameraFile
   @abstract This class represents a file on an ICCameraDevice object.
 */
 
+IMAGECAPTURE_CLASS_AVAILABLE( 10_4, NA )
 @interface ICCameraFile : ICCameraItem
 {
 @private
-    id  _fileProperties;
+    id _fileProperties;
 }
 
 /*!
@@ -190,33 +209,34 @@
     @abstract ￼Size of file in bytes.
 
 */
-@property(readonly)   off_t                 fileSize;
+@property (readonly) off_t fileSize;
 
 /*!
     @property orientation
     @abstract ￼Desired orientation of image to use when it is downloaded.
-    @discussion This property is set to ICEXIFOrientation1 initially. If the format of this file supports EXIF orientation tag, then this property will be updated to match the value of that tag, when the thumbnail or metadata for this file is received. 
+    @discussion This property is set to ICEXIFOrientation1 initially. If the format of this file supports EXIF orientation tag,
+   then this property will be updated to match the value of that tag, when the thumbnail or metadata for this file is received.
 
 */
-@property(readwrite)  ICEXIFOrientationType orientation;
+@property (readwrite) ICEXIFOrientationType orientation;
 
 /*!
     @property duration
     @abstract ￼Duration of audio/video file in seconds.
 
 */
-@property(readonly)   double                duration;
+@property (readonly) double duration;
 
 /*!
     @property sidecarFiles
-    @abstract This property is NULL if there are no sidecar files associated with this file. Otherwise it is an array of ICCameraFile instances of sidecar files associated with this file. An example of a sidecar file is a file with the same base name as this file and having an extension XMP.
+    @abstract This property is NULL if there are no sidecar files associated with this file. Otherwise it is an array of
+   ICCameraFile instances of sidecar files associated with this file. An example of a sidecar file is a file with the same base
+   name as this file and having an extension XMP.
 
 */
-@property(readonly)    NSArray<ICCameraItem*>*      sidecarFiles;
+@property (readonly) NSArray<ICCameraItem*>* sidecarFiles;
 
 CF_ASSUME_NONNULL_END
 
 @end
 
-//------------------------------------------------------------------------------------------------------------------------------
-
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/ImageCaptureCore.framework/Headers/ICCommonConstants.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/ImageCaptureCore.framework/Headers/ICCommonConstants.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/ImageCaptureCore.framework/Headers/ICCommonConstants.h	2017-12-12 22:07:10.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/ImageCaptureCore.framework/Headers/ICCommonConstants.h	2018-05-17 19:38:22.000000000 -0700
@@ -35,6 +35,7 @@
 
 */
 
+
 typedef NS_ENUM(NSUInteger, ICEXIFOrientationType)
 {
     ICEXIFOrientation1  = 1,    // Normal
@@ -49,6 +50,19 @@
 
 //------------------------------------------------------------------------------------------------------------------------------
 
+typedef enum ICReturnCodeOffset
+{
+    ICReturnCodeThumbnailOffset           = -21000,
+    ICReturnCodeMetadataOffset            = -21050,
+    ICReturnCodeDownloadOffset            = -21100,
+    ICReturnCodeDeleteOffset              = -21150,
+    ICReturnCodeExFATOffset               = -21200,
+    ICReturnCodePTPOffset                 = -21250,
+    ICReturnCodeSystemOffset              = -21300,
+} ICReturnCodeOffset;
+
+//------------------------------------------------------------------------------------------------------------------------------
+
 /*!
     @ICReturnCode
     @discussion
@@ -114,6 +128,7 @@
     @constant ICReturnDeviceSoftwareNotAvailable
         Software for the device is not available from Apple.
 */
+
 typedef NS_ENUM( NSInteger, ICReturnCode )
 {
     ICReturnSuccess                               = 0,
@@ -150,7 +165,29 @@
     ICReturnDeviceCouldNotUnpair                  = -9952,
     ICReturnDeviceNeedsCredentials                = -9953,
     ICReturnDeviceIsBusyEnumerating               = -9954,
-    ICReturnDeviceCommandGeneralFailure           = -9955
+    ICReturnDeviceCommandGeneralFailure           = -9955,
+    ICReturnDeviceFailedToCompleteTransfer        = -9956,
+    ICReturnDeviceFailedToSendData                = -9957,
+    ICReturnSessionNotOpened                      = -9958,
+    // Thumbnails
+    ICReturnThumbnailNotAvailable               = ICReturnCodeThumbnailOffset,
+    ICReturnThumbnailAlreadyFetching            = ICReturnCodeThumbnailOffset -1,
+    ICReturnThumbnailCanceled                   = ICReturnCodeThumbnailOffset -2,
+    ICReturnThumbnailInvalid                    = ICReturnCodeThumbnailOffset -3,
+    
+    ICReturnErrorDeviceEjected                  = ICReturnCodeSystemOffset,
+    
+    // Metadata
+    ICReturnMetadataNotAvailable                = ICReturnCodeMetadataOffset,
+    ICReturnMetadataAlreadyFetching             = ICReturnCodeMetadataOffset -1,
+    ICReturnMetadataCanceled                    = ICReturnCodeMetadataOffset -2,
+    ICReturnMetadataInvalid                     = ICReturnCodeMetadataOffset -3,
+    
+    
+    // Multi Error
+    ICReturnMultiErrorDictionary                = -30000,
 };
 
-////------------------------------------------------------------------------------------------------------------------------------
+#define ICReturnDeviceIsAccessRestrictedAppleDevice ICReturnDeviceIsPasscodeLocked
+
+//------------------------------------------------------------------------------------------------------------------------------
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/ImageCaptureCore.framework/Headers/ICDevice.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/ImageCaptureCore.framework/Headers/ICDevice.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/ImageCaptureCore.framework/Headers/ICDevice.h	2017-12-12 22:07:10.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/ImageCaptureCore.framework/Headers/ICDevice.h	2018-05-17 19:38:22.000000000 -0700
@@ -11,17 +11,18 @@
 
 #pragma once
 
+/*!
+    @header ICDevice
+    ICDevice is an abstract class that represents a device supported by Image Capture. ImageCaptureCore defines two concrete subclasses of ICDevice, ICCameraDevice and ICScannerDevice. ICDeviceBrowser creates instances of these two subclasses to represent cameras and scanners it finds.
+*/
+
+#import <ImageCaptureCore/ImageCapturePlatform.h>
 #import <Foundation/NSObjCRuntime.h>
+#import <CoreGraphics/CGImage.h>
 #import <objc/NSObject.h>
 
 @class NSError, NSDictionary, NSData, NSMutableDictionary;
 
-#import <CoreGraphics/CGImage.h>
-
-/*!
-    @header ICDevice
-    ICDevice is an abstract class that represents a device supported by Image Capture. ImageCaptureCore defines two concrete subclasses of ICDevice, ICCameraDevice and ICScannerDevice. ICDeviceBrowser creates instances of these two subclasses to represent cameras and scanners it finds.
-*/
 
 //------------------------------------------------------------------------------------------------------------------------------
 
@@ -35,6 +36,7 @@
   @constant ICDeviceTypeScanner Scanner device.
 */
 
+IMAGECAPTURE_ENUM_AVAILABLE( 10_4, NA )
 typedef NS_ENUM(NSUInteger, ICDeviceType)
 {
     ICDeviceTypeCamera  = 0x00000001,
@@ -50,6 +52,7 @@
   @constant ICDeviceLocationTypeBluetooth Device found as a paired Bluetooth device.
 */
 
+IMAGECAPTURE_ENUM_AVAILABLE( 10_4, NA )
 typedef NS_ENUM(NSUInteger, ICDeviceLocationType)
 {
     ICDeviceLocationTypeLocal     = 0x00000100,
@@ -64,7 +67,7 @@
   @constant ICDeviceTypeMaskCamera Mask to detect a camera device.
   @constant ICDeviceTypeMaskScanner Mask to detect a scanner device.
 */
-
+IMAGECAPTURE_ENUM_AVAILABLE( 10_4, NA )
 typedef NS_ENUM(NSUInteger, ICDeviceTypeMask)
 {
     ICDeviceTypeMaskCamera  = 0x00000001,
@@ -80,7 +83,7 @@
   @constant ICDeviceLocationTypeMaskBluetooth Mask to detect paired Bluetooth device.
   @constant ICDeviceLocationTypeMaskRemote Mask to detect a remote (shared, Bonjour, Bluetooth) device.
 */
-
+IMAGECAPTURE_ENUM_AVAILABLE( 10_4, NA )
 typedef NS_ENUM( NSUInteger, ICDeviceLocationTypeMask )
 {
     ICDeviceLocationTypeMaskLocal     = 0x00000100,
@@ -99,35 +102,35 @@
     @abstract   ICTransportTypeUSB
     @discussion Indicates that the device uses USB transport.
 */
-extern NSString* const ICTransportTypeUSB;
+IMAGECAPTURE_EXTERN NSString* const ICTransportTypeUSB;
 
 /*!
     @const      ICTransportTypeFireWire
     @abstract   ICTransportTypeFireWire
     @discussion Indicates that the device uses FireWire transport.
 */
-extern NSString *const ICTransportTypeFireWire;
+IMAGECAPTURE_EXTERN NSString *const ICTransportTypeFireWire;
 
 /*!
     @const      ICTransportTypeBluetooth
     @abstract   ICTransportTypeBluetooth
     @discussion Indicates that the device uses Bluetooth transport.
 */
-extern NSString *const ICTransportTypeBluetooth;
+IMAGECAPTURE_EXTERN NSString *const ICTransportTypeBluetooth;
 
 /*!
     @const      ICTransportTypeTCPIP
     @abstract   ICTransportTypeTCPIP
     @discussion Indicates that the device uses TCP/IP transport. These devices are discovered using Bonjour.
 */
-extern NSString *const ICTransportTypeTCPIP;
+IMAGECAPTURE_EXTERN NSString *const ICTransportTypeTCPIP;
 
 /*!
     @const      ICTransportTypeMassStorage
     @abstract   ICTransportTypeMassStorage
     @discussion Indicates that the device use mounts as a mass-storage volume.
 */
-extern NSString *const ICTransportTypeMassStorage;
+IMAGECAPTURE_EXTERN NSString *const ICTransportTypeMassStorage;
 
 //------------------------------------------------------------------------------------------------------------------------------
 // Constants used for device location description.
@@ -136,28 +139,28 @@
     @abstract   ICDeviceLocationDescriptionUSB
     @discussion This description is returned for locationDescription property of a device connected to a USB port.
 */
-extern NSString *const ICDeviceLocationDescriptionUSB;
+IMAGECAPTURE_EXTERN NSString *const ICDeviceLocationDescriptionUSB;
 
 /*!
     @const      ICDeviceLocationDescriptionFireWire
     @abstract   ICDeviceLocationDescriptionFireWire
     @discussion This description is returned for locationDescription property of a device connected to a FireWire port.
 */
-extern NSString *const ICDeviceLocationDescriptionFireWire;
+IMAGECAPTURE_EXTERN NSString *const ICDeviceLocationDescriptionFireWire;
 
 /*!
     @const      ICDeviceLocationDescriptionBluetooth
     @abstract   ICDeviceLocationDescriptionBluetooth
     @discussion This description is returned for locationDescription property of a device connected via Bluetooth.
 */
-extern NSString *const ICDeviceLocationDescriptionBluetooth;
+IMAGECAPTURE_EXTERN NSString *const ICDeviceLocationDescriptionBluetooth;
 
 /*!
     @const      ICDeviceLocationDescriptionMassStorage
     @abstract   ICDeviceLocationDescriptionMassStorage
     @discussion This description is returned for locationDescription property of a device that is mounted as a mass-storage volume.
 */
-extern NSString *const ICDeviceLocationDescriptionMassStorage;
+IMAGECAPTURE_EXTERN NSString *const ICDeviceLocationDescriptionMassStorage;
 
 //------------------------------------------------------------------------------------------------------------------------------
 // Constants used to identify button-press on a device.
@@ -166,42 +169,42 @@
     @abstract   ICButtonTypeScan
     @discussion Indicates that the "Scan" button on the device was pressed.
 */
-extern NSString *const ICButtonTypeScan;
+IMAGECAPTURE_EXTERN NSString *const ICButtonTypeScan;
 
 /*!
     @const      ICButtonTypeMail
     @abstract   ICButtonTypeMail
     @discussion Indicates that the "Mail" button on the device was pressed.
 */
-extern NSString *const ICButtonTypeMail;
+IMAGECAPTURE_EXTERN NSString *const ICButtonTypeMail;
 
 /*!
     @const      ICButtonTypeCopy
     @abstract   ICButtonTypeCopy
     @discussion Indicates that the "Copy" button on the device was pressed.
 */
-extern NSString *const ICButtonTypeCopy;
+IMAGECAPTURE_EXTERN NSString *const ICButtonTypeCopy;
 
 /*!
     @const      ICButtonTypeWeb
     @abstract   ICButtonTypeWeb
     @discussion Indicates that the "Web" button on the device was pressed.
 */
-extern NSString *const ICButtonTypeWeb;
+IMAGECAPTURE_EXTERN NSString *const ICButtonTypeWeb;
 
 /*!
     @const      ICButtonTypePrint
     @abstract   ICButtonTypePrint
     @discussion Indicates that the "Print" button on the device was pressed.
 */
-extern NSString *const ICButtonTypePrint;
+IMAGECAPTURE_EXTERN NSString *const ICButtonTypePrint;
 
 /*!
     @const      ICButtonTypeTransfer
     @abstract   ICButtonTypeTransfer
     @discussion Indicates that the "Transfer" button on the device was pressed.
 */
-extern NSString *const ICButtonTypeTransfer;
+IMAGECAPTURE_EXTERN NSString *const ICButtonTypeTransfer;
 
 //------------------------------------------------------------------------------------------------------------------------------
 // Constants used for device status notifications.
@@ -210,21 +213,21 @@
     @abstract   ICStatusNotificationKey
     @discussion Key for a non-localized notification string.
 */
-extern NSString *const ICStatusNotificationKey;
+IMAGECAPTURE_EXTERN NSString *const ICStatusNotificationKey;
 
 /*!
     @const      ICStatusCodeKey
     @abstract   ICStatusCodeKey
     @discussion One of values defined in ICReturnCode.
 */
-extern NSString *const ICStatusCodeKey;
+IMAGECAPTURE_EXTERN NSString *const ICStatusCodeKey;
 
 /*!
     @const      ICLocalizedStatusNotificationKey
     @abstract   ICLocalizedStatusNotificationKey
     @discussion Key for a localized notification string.
 */
-extern NSString *const ICLocalizedStatusNotificationKey;
+IMAGECAPTURE_EXTERN NSString *const ICLocalizedStatusNotificationKey;
 
 //------------------------------------------------------------------------------------------------------------------------------
 // Constants used to describe capabilities of a device
@@ -233,7 +236,7 @@
     @abstract   ICDeviceCanEjectOrDisconnect
     @discussion Indicates either the device is mounted as a mass-storage volume and can be ejected or the it is a remote device with an active connection that can be disconnected.
 */
-extern NSString *const ICDeviceCanEjectOrDisconnect;
+IMAGECAPTURE_EXTERN NSString *const ICDeviceCanEjectOrDisconnect;
 
 
 //------------------------------------------------------------------------------------------------------------- ICDeviceDelegate
@@ -323,6 +326,7 @@
   @abstract ICDevice is an abstract class that represents a device supported by Image Capture facility. ImageCaptureCore defines two concrete subclasses of ICDevice, ICCameraDevice and ICScannerDevice. ICDeviceBrowser creates instances of these two subclasses to represent cameras and scanners it finds.
 */
 
+IMAGECAPTURE_CLASS_AVAILABLE( 10_4, NA )
 @interface ICDevice : NSObject
 {
 @private
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/ImageCaptureCore.framework/Headers/ICDeviceBrowser.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/ImageCaptureCore.framework/Headers/ICDeviceBrowser.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/ImageCaptureCore.framework/Headers/ICDeviceBrowser.h	2017-12-12 22:07:10.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/ImageCaptureCore.framework/Headers/ICDeviceBrowser.h	2018-05-17 19:38:22.000000000 -0700
@@ -26,118 +26,119 @@
 CF_ASSUME_NONNULL_BEGIN
 
 //------------------------------------------------------------------------------------------------------ ICDeviceBrowserDelegate
-/*! 
+/*!
   @protocol ICDeviceBrowserDelegate <NSObject>
-  @abstract A delegate of ICDeviceBrowser must conform to ICDeviceBrowserDelegate protocol. 
+  @abstract A delegate of ICDeviceBrowser must conform to ICDeviceBrowserDelegate protocol.
 */
 
 @protocol ICDeviceBrowserDelegate <NSObject>
 
 @required
 
-/*! 
+/*!
   @method deviceBrowser:didAddDevice:moreComing:
   @abstract This message is sent to the delegate to inform that a device has been added.
-  @discussion If several devices are found during the initial search, then this message is sent once for each device with the value of 'moreComing' set to YES in each message except the last one. 
+  @discussion If several devices are found during the initial search, then this message is sent once for each device with the value of 'moreComing' set to YES in each message except the last one.
 */
-- (void)deviceBrowser:( ICDeviceBrowser*)browser didAddDevice:( ICDevice*)device moreComing:(BOOL)moreComing;
+- (void)deviceBrowser:(ICDeviceBrowser*)browser didAddDevice:(ICDevice*)device moreComing:(BOOL)moreComing;
 
-/*! 
+/*!
   @method deviceBrowser:didRemoveDevice:moreGoing:
   @abstract This message is sent to the delegate to inform that a device has been removed.
-  @discussion If several devices are removed at the same time, then this message is sent once for each device with the value of 'moreGoing' set to YES in each message except the last one. 
+  @discussion If several devices are removed at the same time, then this message is sent once for each device with the value of 'moreGoing' set to YES in each message except the last one.
 */
-- (void)deviceBrowser:( ICDeviceBrowser*)browser didRemoveDevice:( ICDevice*)device moreGoing:(BOOL)moreGoing;
+- (void)deviceBrowser:(ICDeviceBrowser*)browser didRemoveDevice:(ICDevice*)device moreGoing:(BOOL)moreGoing;
 
 @optional
 
-/*! 
+/*!
   @method deviceBrowser:deviceDidChangeName:
   @abstract This message is sent if the name of a device changes.
   @discussion This happens if the device module overrides the default name of the device reported by the device's transport layer, or if the name of the filesystem volume mounted by the device is changed by the user.
 */
-- (void)deviceBrowser:( ICDeviceBrowser*)browser deviceDidChangeName:( ICDevice*)device;
+- (void)deviceBrowser:(ICDeviceBrowser*)browser deviceDidChangeName:(ICDevice*)device;
 
-/*! 
+/*!
   @method deviceBrowser:deviceDidChangeSharingState:
   @abstract This message is sent when the sharing state of a device has changes.
   @discusson Any Image Capture client application can choose to share the device over the network using the sharing or webSharing facility in Image Capture.
 */
-- (void)deviceBrowser:( ICDeviceBrowser*)browser deviceDidChangeSharingState:( ICDevice*)device NS_DEPRECATED(10_4, 10_13, NA, NA);
+- (void)deviceBrowser:(ICDeviceBrowser*)browser deviceDidChangeSharingState:(ICDevice*)device NS_DEPRECATED(10_4, 10_13, NA, NA);
 
-/*! 
+/*!
   @method deviceBrowser:requestsSelectDevice:
   @abstract This message is sent when an event that occurred on the device may be of interest to the client application.
   @discussion In Mac OS X 10.6, this message is sent when a button is pressed on a device and the current application is the target for that button press. In the case of the button-press event, if a session is open on the device, this message will not be sent to the browser delegate, instead the message 'device:didReceiveButtonPress:' is sent to the device delegate.
 */
-- (void)deviceBrowser:( ICDeviceBrowser*)browser requestsSelectDevice:( ICDevice*)device;
+- (void)deviceBrowser:(ICDeviceBrowser*)browser requestsSelectDevice:(ICDevice*)device;
 
 @optional
-/*! 
+/*!
   @method deviceBrowserDidEnumerateLocalDevices:
   @abstract This message is sent after the device browser completes sending 'deviceBrowser:didAddDevice:moreComing:' message for all local devices.
   @discusson Detecting locally connected devices (USB and FireWire devices) is faster than detecting devices connected using a network protocol. An Image Capture client application may use this message to update its user interface to let the user know that it has completed looking for locally connected devices and then start looking for network devices.
 */
-- (void)deviceBrowserDidEnumerateLocalDevices:( ICDeviceBrowser*)browser;
+- (void)deviceBrowserDidEnumerateLocalDevices:(ICDeviceBrowser*)browser;
 
 @end
 
 //-------------------------------------------------------------------------------------------------------------- ICDeviceBrowser
-/*! 
+/*!
   @class ICDeviceBrowser
   @abstract The ICDeviceBrowser object is used to find devices such as digital cameras and scanners that are supported by Image Capture. These device may be directly attached to the USB or FireWire bus on the host computer, or available over a TCP/IP network. This object communicates with an Image Capture agent process asynchronously to accomplish this.
 */
+IMAGECAPTURE_CLASS_AVAILABLE( 10_4, NA )
 @interface ICDeviceBrowser : NSObject
 {
 @private
     id _privateData;
 }
 
-/*! 
+/*!
   @property delegate
   @abstract The delegate. It must conform to ICDeviceBrowserDelegate protocol. The messages this delegate can expect to receive are described by ICDeviceBrowserDelegate protocol.
 */
-@property(assign, nullable)          id <ICDeviceBrowserDelegate>  delegate;
+@property (assign, nullable) id<ICDeviceBrowserDelegate> delegate;
 
-/*! 
+/*!
   @property browsing
   @abstract Indicates whether the device browser is browsing for devices.
 */
-@property(readonly, getter=isBrowsing)  BOOL                          browsing;
+@property (readonly, getter=isBrowsing) BOOL browsing;
 
-/*! 
+/*!
   @property browsedDeviceTypeMask
   @abstract A mask whose set bits indicate the type of device(s) being browsed after the receiver receives the start message. This property can be changed while the browser is browsing for devices. This property can be constructed by OR'd values of ICDeviceTypeMask with values of ICDeviceLocationTypeMask.
 */
-@property(readwrite)                    ICDeviceTypeMask              browsedDeviceTypeMask;
+@property (readwrite) ICDeviceTypeMask browsedDeviceTypeMask;
 
-/*! 
+/*!
   @property devices
   @abstract All devices found by the browser. This property will change as devices appear and disappear. This array is empty before the first invocation of the delegate method 'deviceBrowser:didAddDevice:moreComing:'.
 */
-@property(readonly,nullable)            NSArray<ICDevice*>*                      devices;
+@property (readonly, nullable) NSArray<ICDevice*>* devices;
 
 /*!
     @method preferredDevice
     @abstract This method returns a device object that should be selected by the client application when it is launched.
     @discussion If the client application that calls this method is the auto-launch application associated with a device and that device is the last device attached (through USB, FireWire or network), then that device will be the preferred device. The best place to call this method is in the implmentation of the ICDeviceBrowser delegate method "deviceBrowser:didAddDevice:moreComing:", if the "moreComing" parameter passed to the delegate is "NO"; or in the delegate method "deviceBrowserDidEnumerateLocalDevices:".
 */
-- ( nullable ICDevice*)preferredDevice;
+- (nullable ICDevice*)preferredDevice;
 
-/*! 
+/*!
   @method init
   @abstract This is the designated initializer.
 */
-- ( id)init;
+- (id)init;
 
-/*! 
+/*!
   @method start:
   @abstract This message tells the receiver to start looking for devices.
   @discussion Make sure that the receiver's delegate is set prior to sending this message; otherwise this message will be ignored. The messages the delegate can expect to receive are described by ICDeviceBrowserDelegate protocol.
 */
 - (void)start;
 
-/*! 
+/*!
   @method stop:
   @abstract This method tells the receiver to stop looking for devices.
   @discussion This will free all device instances that are not in use.
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/ImageCaptureCore.framework/Headers/ICScannerBandData.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/ImageCaptureCore.framework/Headers/ICScannerBandData.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/ImageCaptureCore.framework/Headers/ICScannerBandData.h	2017-12-12 22:07:10.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/ImageCaptureCore.framework/Headers/ICScannerBandData.h	2018-05-17 19:38:22.000000000 -0700
@@ -15,6 +15,7 @@
 
 //------------------------------------------------------------------------------------------------------------ ICScannerBandData
 
+IMAGECAPTURE_CLASS_AVAILABLE( 10_4, NA )
 @interface ICScannerBandData : NSObject
 {
     NSUInteger              _fullImageWidth;
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/ImageCaptureCore.framework/Headers/ICScannerDevice.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/ImageCaptureCore.framework/Headers/ICScannerDevice.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/ImageCaptureCore.framework/Headers/ICScannerDevice.h	2017-12-12 22:07:10.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/ImageCaptureCore.framework/Headers/ICScannerDevice.h	2018-05-17 19:38:22.000000000 -0700
@@ -29,21 +29,21 @@
     @abstract   ICScannerStatusWarmingUp
     @discussion A non-localized notification string to indicate that the scanner is warming up.
 */
-extern NSString *const ICScannerStatusWarmingUp;
+IMAGECAPTURE_EXTERN NSString* const ICScannerStatusWarmingUp;
 
 /*!
     @const      ICScannerStatusWarmUpDone
     @abstract   ICScannerStatusWarmUpDone
     @discussion A non-localized notification string to indicate that the scanner has warmed up.
 */
-extern NSString *const ICScannerStatusWarmUpDone;
+IMAGECAPTURE_EXTERN NSString* const ICScannerStatusWarmUpDone;
 
 /*!
     @const      ICScannerStatusRequestsOverviewScan
     @abstract   ICScannerStatusRequestsOverviewScan
     @discussion A non-localized notification string to indicate that the scanner is requesting an overview scan to be performed.
 */
-extern NSString *const ICScannerStatusRequestsOverviewScan;
+IMAGECAPTURE_EXTERN NSString* const ICScannerStatusRequestsOverviewScan;
 
 //-------------------------------------------------------------------------------------------------------------------- Constants
 /*!
@@ -53,11 +53,11 @@
   @constant ICScannerTransferModeMemoryBased Transfer the scan as data.
 */
 
-typedef NS_ENUM(NSUInteger, ICScannerTransferMode)
-{
-    ICScannerTransferModeFileBased    = 0,
-    ICScannerTransferModeMemoryBased  = 1
-    
+IMAGECAPTURE_ENUM_AVAILABLE( 10_7, NA )
+typedef NS_ENUM( NSUInteger, ICScannerTransferMode ) {
+    ICScannerTransferModeFileBased   = 0,
+    ICScannerTransferModeMemoryBased = 1
+
 };
 
 //--------------------------------------------------------------------------------------------------------- Forward Declarations
@@ -65,75 +65,74 @@
 @class ICScannerDevice;
 
 //------------------------------------------------------------------------------------------------------ ICScannerDeviceDelegate
-/*! 
+/*!
   @protocol ICScannerDeviceDelegate <ICDeviceDelegate>
   @abstract A delegate of ICScannerDevice must conform to ICScannerDeviceDelegate protocol.
   @discussion The ICScannerDeviceDelegate protocol inherits from the ICDeviceDelegate protocol.
 */
 
-@protocol ICScannerDeviceDelegate  <ICDeviceDelegate>
+@protocol ICScannerDeviceDelegate <ICDeviceDelegate>
 
 @optional
 
-/*! 
+/*!
   @method scannerDeviceDidBecomeAvailable:
   @abstract This message is sent when another client closes an open session on the scanner.
   @discusson Scanners require exclusive access, only one client can open a session on a scanner. The scanner is available if it does not have a session opened by another client. Attempting to open a session on a scanner that already has an open session for another client will result in an error. A client that wants to open a session on a scanner as soon as it is available should implement this method and send "requestOpenSession" message to scanner object from that method.
 */
-- (void)scannerDeviceDidBecomeAvailable:( ICScannerDevice*)scanner;
+- (void)scannerDeviceDidBecomeAvailable:(ICScannerDevice*)scanner;
 
-/*! 
+/*!
   @method scannerDevice:didSelectFunctionalUnit:error:
   @abstract This message is sent when a functional unit is selected on the scanner device.
   @discusson A functional unit is selected immediately after the scanner device is instantiated and in response to "requestSelectFunctionalUnit:" message.
 */
-- (void)scannerDevice:( ICScannerDevice*)scanner didSelectFunctionalUnit:( ICScannerFunctionalUnit*)functionalUnit error:(nullable NSError*)error;
+- (void)scannerDevice:(ICScannerDevice*)scanner didSelectFunctionalUnit:(ICScannerFunctionalUnit*)functionalUnit error:(nullable NSError*)error;
 
-/*! 
+/*!
   @method scannerDevice:didScanToURL:data:
   @abstract This message is sent when the scanner device receives the requested scan. If selectedFunctionalUnit is a document feeder, then this message will be sent once for each scanned page.
   @discusson This method has been deprecated and superceded by the didScanToURL: method for file based transfer, along with the didScanToBandData: for memory based transfer.
 */
-- (void)scannerDevice:( ICScannerDevice*)scanner didScanToURL:( NSURL*)url data:( NSData*)data NS_DEPRECATED(10_6, 10_7, NA, NA);
+- (void)scannerDevice:(ICScannerDevice*)scanner didScanToURL:(NSURL*)url data:(NSData*)data NS_DEPRECATED( 10_6, 10_7, NA, NA );
 
-/*! 
+/*!
  @method scannerDevice:didScanToURL:
  @abstract This message is sent when the scanner device receives the requested scan. If selectedFunctionalUnit is a document feeder, then this message will be sent once for each scanned page.
  @discusson This message is sent when the scanner device receives the requested scan. If selectedFunctionalUnit is a document feeder, then this message will be sent once for each scanned page.
  */
-- (void)scannerDevice:( ICScannerDevice*)scanner didScanToURL:( NSURL*)url;
+- (void)scannerDevice:(ICScannerDevice*)scanner didScanToURL:(NSURL*)url;
 
-/*! 
+/*!
  @method scannerDevice:didScanToBandData:
  @abstract This message is sent when the scanner device receives the requested scan progress notification and a band of data is sent for each notification received.
  @discusson In memory transfer mode, this will send a band of size that has been selected by the client via the maxMemoryBandSize property.
  */
-- (void)scannerDevice:( ICScannerDevice*)scanner didScanToBandData:( ICScannerBandData*)data;
+- (void)scannerDevice:(ICScannerDevice*)scanner didScanToBandData:(ICScannerBandData*)data;
 
-/*! 
+/*!
   @method scannerDevice:didCompleteOverviewScanWithError:
   @abstract This message is sent after the scanner device completes an overview scan.
   @discusson This message is sent after the scanner device completes an overview scan.
 */
-- (void)scannerDevice:( ICScannerDevice*)scanner didCompleteOverviewScanWithError:(nullable NSError*)error;
+- (void)scannerDevice:(ICScannerDevice*)scanner didCompleteOverviewScanWithError:(nullable NSError*)error;
 
-/*! 
+/*!
   @method scannerDevice:didCompleteScanWithError:
   @abstract This message is sent after the scanner device completes a scan.
   @discusson This message is sent after the scanner device completes a scan.
 */
-- (void)scannerDevice:( ICScannerDevice*)scanner didCompleteScanWithError:(nullable NSError*)error;
+- (void)scannerDevice:(ICScannerDevice*)scanner didCompleteScanWithError:(nullable NSError*)error;
 
 @end
 
 //------------------------------------------------------------------------------------------------------------------------------
-/*! 
+/*!
   @class ICScannerDevice
   @abstract ICScannerDevice is a concrete subclass of ICDevice class. ICDeviceBrowser creates instances of this class.
   @discussion In this release, an instance of ICScannerDevice class is intended to be used by the ICScannerDeviceView object. The ICScannerDeviceView class encapsulates the complexities of setting scan parameters, performing scans and saving the result. The developer should consider using ICScannerDeviceView instead of building their own views using the ICScannerDevice object.
 */
-
-
+__attribute__((visibility("default")))
 @interface ICScannerDevice : ICDevice
 {
 @private
@@ -145,49 +144,49 @@
     @abstract ￼An array of functional unit types available on this scanner device. This is an array of NSNumber objects whose values are of type ICScannerFunctionalUnitType.
 
 */
-@property(readonly) NSArray<NSNumber*>*                    availableFunctionalUnitTypes;
+@property ( readonly ) NSArray<NSNumber*>* availableFunctionalUnitTypes;
 
 /*!
     @property selectedFunctionalUnit
     @abstract ￼The currently selected functional unit on the scanner device.
 
 */
-@property(readonly) ICScannerFunctionalUnit*    selectedFunctionalUnit;
+@property ( readonly ) ICScannerFunctionalUnit* selectedFunctionalUnit;
 
 /*!
     @property transferMode
     @abstract ￼The transfer mode for scanned document.
 
 */
-@property           ICScannerTransferMode       transferMode;
+@property ICScannerTransferMode transferMode;
 
 /*!
  @property maxMemoryBandSize
  @abstract ￼The total maximum band size requested when performing a ICScannerTransferModeMemoryBased.
  
  */
-@property           UInt32                      maxMemoryBandSize;
+@property UInt32 maxMemoryBandSize;
 
 /*!
     @property downloadsDirectory
     @abstract ￼The downloads directory.
 
 */
-@property(retain)   NSURL*             downloadsDirectory;
+@property ( retain ) NSURL* downloadsDirectory;
 
 /*!
     @property documentName
     @abstract ￼The document name.
 
 */
-@property(copy)     NSString*                   documentName;
+@property ( copy ) NSString* documentName;
 
 /*!
     @property documentUTI
     @abstract ￼The document UTI. Currently supported UTIs are: kUTTypeJPEG, kUTTypeJPEG2000, kUTTypeTIFF, kUTTypePNG etc.
 
 */
-@property(copy)     NSString*                   documentUTI;
+@property ( copy ) NSString* documentUTI;
 
 /*!
  @property defaultUsername
@@ -196,8 +195,7 @@
         reset by setting it to nil.
  
  */
-@property(copy)     NSString*                   defaultUsername;
-
+@property ( copy ) NSString* defaultUsername;
 
 /*!
  @method requestOpenSessionWithCredentials:
@@ -210,28 +208,28 @@
 
 - (void)requestOpenSessionWithCredentials:(NSString*)username password:(NSString*)password;
 
-/*! 
+/*!
   @method requestSelectFunctionalUnit:delegate:selector:contextInfo:
   @abstract Requests the scanner device to select a functional unit.
   @discussion When this request is completed, the delegate will be notified using the 'scannerDevice:didSelectFunctionalUnit:error:' message.
 */
 - (void)requestSelectFunctionalUnit:(ICScannerFunctionalUnitType)type;
 
-/*! 
+/*!
   @method requestOverviewScan
   @abstract Starts an overview scan on selectedFunctionalUnit.
   @discussion When this request is completed, the delegate will be notified using the 'scannerDevice:didCompleteOverviewScanWithError:' message. The content of error returned should be examined to determine if the request completed successfully.
 */
 - (void)requestOverviewScan;
 
-/*! 
+/*!
   @method requestScan
   @abstract Starts a scan on selectedFunctionalUnit.
   @discussion When this request is completed, the delegate will be notified using the 'scannerDevice:didCompleteScanWithError:' message. The content of error returned should be examined to determine if the request completed successfully.
 */
 - (void)requestScan;
 
-/*! 
+/*!
   @method cancelScan
   @abstract Cancels the current scan operation started by sending a 'requestOverviewScan' or 'requestScan'.
 */
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/ImageCaptureCore.framework/Headers/ICScannerFunctionalUnits.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/ImageCaptureCore.framework/Headers/ICScannerFunctionalUnits.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/ImageCaptureCore.framework/Headers/ICScannerFunctionalUnits.h	2017-12-12 22:07:10.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/ImageCaptureCore.framework/Headers/ICScannerFunctionalUnits.h	2018-05-17 19:38:22.000000000 -0700
@@ -18,6 +18,7 @@
 
 //------------------------------------------------------------------------------------------------------------------------------
 
+#import <ImageCaptureCore/ImageCapturePlatform.h>
 #import <ImageCaptureCore/ICCommonConstants.h>
 
 //-------------------------------------------------------------------------------------------------------------------- Constants
@@ -30,6 +31,7 @@
   @constant ICScannerFunctionalUnitTypeDocumentFeeder Document feeder functional unit.
 */
 
+IMAGECAPTURE_ENUM_AVAILABLE( 10_4, NA )
 typedef NS_ENUM(NSUInteger, ICScannerFunctionalUnitType)
 {
     ICScannerFunctionalUnitTypeFlatbed              = 0,
@@ -49,6 +51,7 @@
   @constant ICScannerMeasurementUnitPixels      
 */
 
+IMAGECAPTURE_ENUM_AVAILABLE( 10_4, NA )
 typedef NS_ENUM(NSUInteger, ICScannerMeasurementUnit)
 {
     ICScannerMeasurementUnitInches      = 0,
@@ -67,6 +70,7 @@
   @constant ICScannerBitDepth16Bits Image with 16 bits per channel.
 */
 
+IMAGECAPTURE_ENUM_AVAILABLE( 10_4, NA )
 typedef NS_ENUM(NSUInteger, ICScannerBitDepth)
 {
     ICScannerBitDepth1Bit   = 1,
@@ -81,6 +85,7 @@
   @constant ICScannerColorDataFormatTypePlanar For multi-channel data (e.g., RGB) each channel is transferred sequentially.
 */
 
+IMAGECAPTURE_ENUM_AVAILABLE( 10_4, NA )
 typedef NS_ENUM(NSUInteger, ICScannerColorDataFormatType)
 {
     ICScannerColorDataFormatTypeChunky  = 0,
@@ -101,6 +106,7 @@
   @constant ICScannerPixelDataTypeCIEXYZ Color image in CIEXYZ color space.
 */
 
+IMAGECAPTURE_ENUM_AVAILABLE( 10_4, NA )
 typedef NS_ENUM(NSUInteger, ICScannerPixelDataType)
 {
     ICScannerPixelDataTypeBW      = 0,
@@ -194,6 +200,7 @@
   @constant ICScannerDocumentTypeLF             Large Format,                     100.00 mm x  120.00 mm
 */
 
+IMAGECAPTURE_ENUM_AVAILABLE( 10_4, NA )
 typedef NS_ENUM(NSUInteger, ICScannerDocumentType)
 {
     ICScannerDocumentTypeDefault      = 0,
@@ -279,6 +286,7 @@
   @constant ICScannerStateOverviewScanInProgress The scanner functional unit is performing an overview scan.
 */
 
+IMAGECAPTURE_ENUM_AVAILABLE( 10_4, NA )
 typedef NS_ENUM(unsigned int, ICScannerFunctionalUnitState)
 {
     ICScannerFunctionalUnitStateReady                  = (1 << 0),
@@ -294,6 +302,7 @@
   @constant ICScannerFeatureTypeBoolean The value of this feature can be YES or NO.
 */
 
+IMAGECAPTURE_ENUM_AVAILABLE( 10_4, NA )
 typedef NS_ENUM(NSUInteger, ICScannerFeatureType)
 {
     ICScannerFeatureTypeEnumeration = 0,
@@ -309,6 +318,7 @@
     @discussion The scanner functional units may have one or more instances of these classes to allow users to choose scanner-specific settings or operations before performing a scan.
 */
 
+IMAGECAPTURE_CLASS_AVAILABLE( 10_4, NA )
 @interface ICScannerFeature : NSObject
 {
 @private
@@ -348,11 +358,11 @@
 /*!
     @class ICScannerFeatureEnumeration
     @abstract ICScannerFeatureEnumeration object is used to represent a feature of a scanner functional unit that can have one of several discrete values.
-    @discussion 
 */
 
 NS_ASSUME_NONNULL_BEGIN
 
+IMAGECAPTURE_CLASS_AVAILABLE( 10_4, NA )
 @interface ICScannerFeatureEnumeration : ICScannerFeature
 {
 @private
@@ -399,9 +409,9 @@
 /*!
     @class ICScannerFeatureRange
     @abstract ICScannerFeatureRange object is used to represent a property of a scanner functional unit whose value lies within a range.
-    @discussion 
 */
 
+IMAGECAPTURE_CLASS_AVAILABLE( 10_4, NA )
 @interface ICScannerFeatureRange : ICScannerFeature
 {
 @private
@@ -448,9 +458,9 @@
 /*!
     @class ICScannerFeatureBoolean
     @abstract ICScannerFeatureBoolean object is used to represent a property of a scanner functional unit whose value can be YES or NO.
-    @discussion 
 */
 
+IMAGECAPTURE_CLASS_AVAILABLE( 10_4, NA )
 @interface ICScannerFeatureBoolean : ICScannerFeature
 {
 @private
@@ -469,9 +479,9 @@
 /*!
     @class ICScannerFeatureTemplate
     @abstract ICScannerFeatureTemplate object is used to define a group of one or more rectangular scan areas that can be used with a scanner functional unit.
-    @discussion 
 */
 
+IMAGECAPTURE_CLASS_AVAILABLE( 10_4, NA )
 @interface ICScannerFeatureTemplate : ICScannerFeature
 {
 @private
@@ -487,6 +497,7 @@
     @abstract ICScannerFunctionalUnit is an abstract class that represents a scanner functiona unit. ImageCaptureCore defines three concrete subclasses of ICScannerFunctionalUnit: ICScannerFunctionalUnitFlatbed, ICScannerFunctionalUnitPositiveTransparency, ICScannerFunctionalUnitNegativeTransparency and ICScannerFunctionalUnitDocumentFeeder. ICScannerDevice creates instances of these concrete subclasses.
 */
 
+IMAGECAPTURE_CLASS_AVAILABLE( 10_4, NA )
 @interface ICScannerFunctionalUnit : NSObject
 {
 @private
@@ -713,6 +724,7 @@
     @discussion This represents the flatbed  unit on the scanner.
 */
 
+IMAGECAPTURE_CLASS_AVAILABLE( 10_4, NA )
 @interface ICScannerFunctionalUnitFlatbed : ICScannerFunctionalUnit
 {
 @private
@@ -749,6 +761,7 @@
     @discussion This represents the transparency unit on the scanner for scanning postives
 */
 
+IMAGECAPTURE_CLASS_AVAILABLE( 10_4, NA )
 @interface ICScannerFunctionalUnitPositiveTransparency : ICScannerFunctionalUnit
 {
 @private
@@ -785,6 +798,7 @@
     @discussion This represents the transparency unit on the scanner for scanning negatives.
 */
 
+IMAGECAPTURE_CLASS_AVAILABLE( 10_4, NA )
 @interface ICScannerFunctionalUnitNegativeTransparency : ICScannerFunctionalUnit
 {
 @private
@@ -821,6 +835,7 @@
     @discussion This represents the document feeder unit on the scanner.
 */
 
+IMAGECAPTURE_CLASS_AVAILABLE( 10_4, NA )
 @interface ICScannerFunctionalUnitDocumentFeeder : ICScannerFunctionalUnit
 {
 @private
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/ImageCaptureCore.framework/Headers/ImageCaptureCore.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/ImageCaptureCore.framework/Headers/ImageCaptureCore.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/ImageCaptureCore.framework/Headers/ImageCaptureCore.h	2017-12-12 22:07:10.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/ImageCaptureCore.framework/Headers/ImageCaptureCore.h	2018-05-17 19:38:22.000000000 -0700
@@ -11,6 +11,8 @@
 
 #pragma once
 
+#import <ImageCaptureCore/ImageCapturePlatform.h>
+
 #import <Foundation/Foundation.h>
 #import <ImageCaptureCore/ICCommonConstants.h>
 #import <ImageCaptureCore/ICDeviceBrowser.h>
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/ImageCaptureCore.framework/Headers/ImageCapturePlatform.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/ImageCaptureCore.framework/Headers/ImageCapturePlatform.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/ImageCaptureCore.framework/Headers/ImageCapturePlatform.h	1969-12-31 16:00:00.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/ImageCaptureCore.framework/Headers/ImageCapturePlatform.h	2018-05-17 19:38:22.000000000 -0700
@@ -0,0 +1,100 @@
+//
+//  ImageCapturePlatform.h
+//  ImageCapture
+//
+
+#import <TargetConditionals.h>
+
+#if TARGET_OS_IPHONE
+    #define IMAGECAPTURE_PLATFORM_IOS
+#elif TARGET_OS_SIMULATOR
+    #define IMAGECAPTURE_PLATFORM_SIM
+#else
+    #define IMAGECAPTURE_PLATFORM_OSX
+#endif
+
+#if (TARGET_OS_IPHONE && !TARGET_OS_SIMULATOR)
+    #define IMAGECAPTURE_IOS
+#endif
+
+#if (!TARGET_OS_IPHONE && TARGET_OS_SIMULATOR)
+    #define IMAGECAPTURE_SIM
+#endif
+
+#if ( (TARGET_OS_IPHONE || TARGET_OS_OSX ) && !TARGET_OS_SIMULATOR )
+    #define IMAGECAPTURE_IOS_OSX
+#endif
+
+#if (TARGET_OS_IPHONE || TARGET_OS_SIMULATOR)
+    #define IMAGECAPTURE_IOS_SIM
+#endif
+
+#ifndef IMAGECAPTURE_EXTERN
+    #ifdef __cplusplus
+        #define IMAGECAPTURE_EXTERN extern "C" __attribute__((visibility ("default")))
+    #else
+        #define IMAGECAPTURE_EXTERN extern __attribute__((visibility ("default")))
+    #endif
+#endif
+
+// Deprecation &  macros
+#if defined(IMAGECAPTURE_INTERNAL_BUILD)
+
+// Suppressed macros for internal builds still implementing and testing deprecated methods
+#define IMAGECAPTURE_AVAILABLE(_macIntro, _iosIntro) \
+NS_AVAILABLE(_macIntro, _iosIntro)
+
+#define IMAGECAPTURE_DEPRECATED(_macIntro, _macDep, _iosIntro, _iosDep) \
+NS_AVAILABLE(_macIntro, _iosIntro)
+
+#define IMAGECAPTURE_CLASS_AVAILABLE(_macIntro, _iosIntro) \
+NS_CLASS_AVAILABLE(_macIntro, _iosIntro)
+
+#define IMAGECAPTURE_CLASS_DEPRECATED(_macIntro, _macDep, _iosIntro, _iosDep) \
+NS_CLASS_AVAILABLE(_macIntro, _iosIntro)
+
+#define IMAGECAPTURE_ENUM_AVAILABLE(_macIntro, _iosIntro) \
+NS_ENUM_AVAILABLE(_macIntro, _iosIntro)
+
+#define IMAGECAPTURE_ENUM_DEPRECATED(_macIntro, _macDep, _iosIntro, _iosDep) \
+NS_ENUM_AVAILABLE(_macIntro, _iosIntro)
+
+// External builds
+#else
+
+#define IMAGECAPTURE_AVAILABLE(_macIntro, _iosIntro) \
+NS_AVAILABLE(_macIntro, _iosIntro)
+
+#define IMAGECAPTURE_DEPRECATED(_macIntro, _macDep, _iosIntro, _iosDep) \
+NS_DEPRECATED(_macIntro, _macDep, _iosIntro, _iosDep)
+
+#define IMAGECAPTURE_CLASS_AVAILABLE(_macIntro, _iosIntro) \
+NS_CLASS_AVAILABLE(_macIntro, _iosIntro)
+
+#define IMAGECAPTURE_CLASS_DEPRECATED(_macIntro, _macDep, _iosIntro, _iosDep) \
+NS_CLASS_DEPRECATED(_macIntro, _macDep, _iosIntro, _iosDep)
+
+#define IMAGECAPTURE_ENUM_AVAILABLE(_macIntro, _iosIntro) \
+NS_ENUM_AVAILABLE(_macIntro, _iosIntro)
+
+#define IMAGECAPTURE_ENUM_DEPRECATED(_macIntro, _macDep, _iosIntro, _iosDep) \
+NS_ENUM_DEPRECATED(_macIntro, _macDep, _iosIntro, _iosDep)
+
+#endif
+
+#if defined(IMAGECAPTURE_PLATFORM_OSX)
+
+// OSX Headers
+#import <Cocoa/Cocoa.h>
+
+#elif defined(IMAGECAPTURE_PLATFORM_IOS) || defined(IMAGECAPTURE_PLATFORM_SIM)
+
+// iOS Headers
+#import <Foundation/Foundation.h>
+
+#else
+
+#error "Failure: ImageCapture -- unsupported platform"
+
+#endif
+

```