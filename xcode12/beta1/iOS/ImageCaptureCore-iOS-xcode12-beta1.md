#ImageCaptureCore.framework

``` diff
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ImageCaptureCore.framework/Headers/ICCameraDevice.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ImageCaptureCore.framework/Headers/ICCameraDevice.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ImageCaptureCore.framework/Headers/ICCameraDevice.h	2020-05-02 22:37:48.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ImageCaptureCore.framework/Headers/ICCameraDevice.h	2020-06-18 10:43:25.000000000 -0400
@@ -68,6 +68,12 @@
  */
 IMAGECAPTURE_EXTERN ICDeviceCapability const ICCameraDeviceCanAcceptPTPCommands IC_AVAILABLE(macos(10.4), ios(13.0));
 
+/*!
+ @const      ICCameraDeviceSupportsHEIF
+ @discussion Indicates that the camera supports HEIF transcoding, and can change the presentation of converted assets and original assets on the fly.
+ */
+IMAGECAPTURE_EXTERN ICDeviceCapability const ICCameraDeviceSupportsHEIF IC_AVAILABLE(macos(10.11), ios(14.0));
+
 typedef NSString* ICUploadOption NS_TYPED_ENUM IC_AVAILABLE (macos (10.4), ios (13.0));
 
 typedef NSString* ICDeleteResult NS_TYPED_ENUM IC_AVAILABLE (macos (10.15), ios (13.0));
@@ -116,6 +122,19 @@
  */
 IMAGECAPTURE_EXTERN ICDeleteError const ICDeleteErrorCanceled IC_AVAILABLE(macos(10.15), ios(13.0));
 
+//-------------------------------------------------------------------------------------------------------------------- Constants
+/*!
+  @ICMediaPresentation
+  @abstract
+  @constant ICMediaPresentationConvertedAssets presents the device media contents
+  @constant ICScannerTransferModeMemoryBased Transfer the scan as data.
+*/
+
+typedef NS_ENUM( NSUInteger, ICMediaPresentation ) {
+    ICMediaPresentationConvertedAssets   = 1,
+    ICMediaPresentationOriginalAssets    = 2,
+} IC_AVAILABLE(macos(10.11), ios(14.0));
+
 //--------------------------------------------------------------------------------------------------------- Forward Declarations
 
 @protocol ICDeviceDelegate;
@@ -177,6 +196,18 @@
 @property (nonatomic, readonly, nullable) NSString* mountPoint IC_AVAILABLE(macos(10.4)) IC_UNAVAILABLE(ios);
 
 /*!
+  @property mediaPresentation
+  @abstract The media presentation describes the visible assets from a device that may contain multiple formats of each media asset.  The asigngments are of the type ICMediaPresentation enumeration.  This property is available only if the capability ICCameraDeviceSupportsHEIF is  present.
+
+  @discussion A device supporting this capability can specify the
+  following presentations:
+
+  ICMediaPresentationConverted - The default behavior for applications retrieving images from a device supporting HEIF is to show only converted JPG from HEIF originals, and only H264 encoded video assets from HEVC.
+  ICMediaPresentationOriginal - This presentation will show only original images from a device supporting HEIF and HEVC.  Burned in renders are always exported in JPG, as are burned in effects for MOV clips.
+ */
+@property (nonatomic, readwrite) ICMediaPresentation mediaPresentation IC_AVAILABLE(macos(10.11), ios(14.0));
+
+/*!
   @method filesOfType:
   @abstract This method returns an array of files on the camera of type fileType.
   @discussion The fileType string is one of the following Uniform Type Identifier strings: kUTTypeImage, kUTTypeMovie, kUTTypeAudio, or kUTTypeData.
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ImageCaptureCore.framework/Headers/ICCameraItem.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ImageCaptureCore.framework/Headers/ICCameraItem.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ImageCaptureCore.framework/Headers/ICCameraItem.h	2020-05-02 22:37:48.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ImageCaptureCore.framework/Headers/ICCameraItem.h	2020-06-18 10:43:25.000000000 -0400
@@ -106,6 +106,14 @@
 */
 IMAGECAPTURE_EXTERN ICDownloadOption const ICDownloadSidecarFiles IC_AVAILABLE(macos(10.4), ios(13.0));
 
+/*!
+  @const      ICTruncateAfterSuccessfulDownload
+  @discussion The value for this key should be an NSNumber object representing a boolean value. If this value is YES, and the file is a JPG converted from HEIC on device,
+  the padding will be stripped from the end of the file.  Note that the file size property of the ICCameraItem object will not be updated to reflect the newly truncated image.  This
+  option has no effect for images coming from devices without the ability to convert from HEIC to JPG.
+*/
+IMAGECAPTURE_EXTERN ICDownloadOption const ICTruncateAfterSuccessfulDownload IC_AVAILABLE(macos(10.16), ios(14.0));
+
 //----------------------------------------------------------------------------------------------------------------- ICCameraItem
 /*!
  @class ICCameraItem
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ImageCaptureCore.framework/Headers/ICDevice.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ImageCaptureCore.framework/Headers/ICDevice.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ImageCaptureCore.framework/Headers/ICDevice.h	2020-05-02 22:37:48.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ImageCaptureCore.framework/Headers/ICDevice.h	2020-06-18 10:43:25.000000000 -0400
@@ -226,11 +226,17 @@
 
 /*!
  @property icon
- @abstract ￼Icon image for the device.
+ @abstract ￼Icon image for the device class.  If there is no custom icon present from a device manufacturer, this will be a rendered version of the system symbol for the device class.  Using a rendered system symbol instead of the systemSymbolName is discouraged.
  */
 @property (nonatomic, readonly, nullable) CGImageRef icon IC_AVAILABLE(macos(10.4), ios(13.0));
 
 /*!
+@property systemSymbolName
+@abstract ￼Standard system symbol used to represent the device class.  Using the symbol to render an appropriate device icon will ensure proper scaling for high resolution devices.
+*/
+@property (nonatomic, readonly, copy, nullable) NSString* systemSymbolName IC_AVAILABLE(macos(10.16)) IC_UNAVAILABLE(ios);
+
+/*!
  @property transportType
  @abstract ￼The transport type used by the device. The possible values are: ICTransportTypeUSB or ICTransportTypeMassStorage.
  */

```