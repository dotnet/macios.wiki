#ImageCaptureCore.framework

``` diff
diff -ruN /Applications/Xcode114-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ImageCaptureCore.framework/Headers/ICCameraDevice.h /Applications/Xcode114-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ImageCaptureCore.framework/Headers/ICCameraDevice.h
--- /Applications/Xcode114-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ImageCaptureCore.framework/Headers/ICCameraDevice.h	2020-02-03 05:19:06.000000000 -0500
+++ /Applications/Xcode114-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ImageCaptureCore.framework/Headers/ICCameraDevice.h	2020-02-13 14:27:58.000000000 -0500
@@ -68,7 +68,7 @@
  */
 IMAGECAPTURE_EXTERN ICDeviceCapability const ICCameraDeviceCanAcceptPTPCommands IC_AVAILABLE(macos(10.4), ios(13.0));
 
-typedef NSString* ICUploadOption NS_TYPED_ENUM IC_AVAILABLE (macos (10.15), ios (13.0));
+typedef NSString* ICUploadOption NS_TYPED_ENUM IC_AVAILABLE (macos (10.4), ios (13.0));
 
 typedef NSString* ICDeleteResult NS_TYPED_ENUM IC_AVAILABLE (macos (10.15), ios (13.0));
 
@@ -76,19 +76,19 @@
   @const      ICDeleteSuccessful
   @discussion The value for this key should be an NSArray<ICCameraItem*>*
  */
-IMAGECAPTURE_EXTERN ICDeleteResult const ICDeleteSuccessful IC_AVAILABLE(macos(10.4), ios(13.0));
+IMAGECAPTURE_EXTERN ICDeleteResult const ICDeleteSuccessful IC_AVAILABLE(macos(10.15), ios(13.0));
 
 /*!
   @const      ICDeleteCanceled
   @discussion The value for this key should be an NSArray<ICCameraItem*>*
  */
-IMAGECAPTURE_EXTERN ICDeleteResult const ICDeleteCanceled IC_AVAILABLE(macos(10.4), ios(13.0));
+IMAGECAPTURE_EXTERN ICDeleteResult const ICDeleteCanceled IC_AVAILABLE(macos(10.15), ios(13.0));
 
 /*!
   @const      ICDeleteFailed
   @discussion The value for this key should be an NSArray<ICCameraItem*>*
  */
-IMAGECAPTURE_EXTERN ICDeleteResult const ICDeleteFailed IC_AVAILABLE(macos(10.4), ios(13.0));
+IMAGECAPTURE_EXTERN ICDeleteResult const ICDeleteFailed IC_AVAILABLE(macos(10.15), ios(13.0));
 
 typedef NSString* ICDeleteError NS_TYPED_ENUM IC_AVAILABLE (macos (10.15), ios (13.0));
 
@@ -96,25 +96,25 @@
   @const      ICDeleteErrorReadOnly
   @discussion The value for this key should be an ICCameraItem*
  */
-IMAGECAPTURE_EXTERN ICDeleteError const ICDeleteErrorReadOnly IC_AVAILABLE(macos(10.4), ios(13.0));
+IMAGECAPTURE_EXTERN ICDeleteError const ICDeleteErrorReadOnly IC_AVAILABLE(macos(10.15), ios(13.0));
 
 /*!
   @const      ICDeleteErrorFileMissing
   @discussion The value for this key should be an ICCameraItem*
  */
-IMAGECAPTURE_EXTERN ICDeleteError const ICDeleteErrorFileMissing IC_AVAILABLE(macos(10.4), ios(13.0));
+IMAGECAPTURE_EXTERN ICDeleteError const ICDeleteErrorFileMissing IC_AVAILABLE(macos(10.15), ios(13.0));
 
 /*!
   @const      ICDeleteErrorDeviceMissing
   @discussion The value for this key should be an ICCameraItem*
  */
-IMAGECAPTURE_EXTERN ICDeleteError const ICDeleteErrorDeviceMissing IC_AVAILABLE(macos(10.4), ios(13.0));
+IMAGECAPTURE_EXTERN ICDeleteError const ICDeleteErrorDeviceMissing IC_AVAILABLE(macos(10.15), ios(13.0));
 
 /*!
   @const      ICDeleteErrorDeviceMissing
   @discussion The value for this key should be an ICCameraItem*
  */
-IMAGECAPTURE_EXTERN ICDeleteError const ICDeleteErrorCanceled IC_AVAILABLE(macos(10.4), ios(13.0));
+IMAGECAPTURE_EXTERN ICDeleteError const ICDeleteErrorCanceled IC_AVAILABLE(macos(10.15), ios(13.0));
 
 //--------------------------------------------------------------------------------------------------------- Forward Declarations
 
diff -ruN /Applications/Xcode114-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ImageCaptureCore.framework/Headers/ICCameraItem.h /Applications/Xcode114-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ImageCaptureCore.framework/Headers/ICCameraItem.h
--- /Applications/Xcode114-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ImageCaptureCore.framework/Headers/ICCameraItem.h	2020-02-03 05:16:38.000000000 -0500
+++ /Applications/Xcode114-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ImageCaptureCore.framework/Headers/ICCameraItem.h	2020-02-10 02:53:08.000000000 -0500
@@ -52,7 +52,7 @@
 IMAGECAPTURE_EXTERN ICCameraItemThumbnailOption const ICImageSourceThumbnailMaxPixelSize IC_AVAILABLE(macos(10.15), ios(13.0));
 IMAGECAPTURE_EXTERN ICCameraItemThumbnailOption const ICImageSourceShouldCache IC_AVAILABLE(macos(10.15), ios(13.0));
 
-typedef NSString* ICDownloadOption NS_TYPED_ENUM IC_AVAILABLE(macos(10.15), ios(13.0));
+typedef NSString* ICDownloadOption NS_TYPED_ENUM IC_AVAILABLE(macos(10.4), ios(13.0));
 
 //------------------------------------------------------------------------------------------------------------------------------
 // Allowed keys in the options dictionary used when downloading a file from the camera
diff -ruN /Applications/Xcode114-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ImageCaptureCore.framework/Headers/ICDevice.h /Applications/Xcode114-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ImageCaptureCore.framework/Headers/ICDevice.h
--- /Applications/Xcode114-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ImageCaptureCore.framework/Headers/ICDevice.h	2020-02-03 05:19:06.000000000 -0500
+++ /Applications/Xcode114-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ImageCaptureCore.framework/Headers/ICDevice.h	2020-02-13 14:27:58.000000000 -0500
@@ -80,7 +80,7 @@
 
 CF_ASSUME_NONNULL_BEGIN
 
-typedef NSString* ICDeviceTransport NS_TYPED_ENUM IC_AVAILABLE(macos(10.15), ios(13.0));
+typedef NSString* ICDeviceTransport NS_TYPED_ENUM IC_AVAILABLE(macos(10.4), ios(13.0));
 
 //------------------------------------------------------------------------------------------------------------------------------
 // Constants used to identify the transport type used by a device.

```