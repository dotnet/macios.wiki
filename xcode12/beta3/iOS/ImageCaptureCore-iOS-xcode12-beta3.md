#ImageCaptureCore.framework

``` diff
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ImageCaptureCore.framework/Headers/ICCameraItem.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ImageCaptureCore.framework/Headers/ICCameraItem.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ImageCaptureCore.framework/Headers/ICCameraItem.h	2020-07-01 15:14:15.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ImageCaptureCore.framework/Headers/ICCameraItem.h	2020-07-17 06:24:23.000000000 -0400
@@ -112,7 +112,7 @@
   the padding will be stripped from the end of the file.  Note that the file size property of the ICCameraItem object will not be updated to reflect the newly truncated image.  This
   option has no effect for images coming from devices without the ability to convert from HEIC to JPG.
 */
-IMAGECAPTURE_EXTERN ICDownloadOption const ICTruncateAfterSuccessfulDownload IC_AVAILABLE(macos(10.16), ios(14.0));
+IMAGECAPTURE_EXTERN ICDownloadOption const ICTruncateAfterSuccessfulDownload IC_AVAILABLE(macos(11.0), ios(14.0));
 
 //----------------------------------------------------------------------------------------------------------------- ICCameraItem
 /*!
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ImageCaptureCore.framework/Headers/ICDevice.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ImageCaptureCore.framework/Headers/ICDevice.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ImageCaptureCore.framework/Headers/ICDevice.h	2020-07-01 15:12:45.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ImageCaptureCore.framework/Headers/ICDevice.h	2020-07-17 21:42:44.000000000 -0400
@@ -234,7 +234,7 @@
 @property systemSymbolName
 @abstract ￼Standard system symbol used to represent the device class.  Using the symbol to render an appropriate device icon will ensure proper scaling for high resolution devices.
 */
-@property (nonatomic, readonly, copy, nullable) NSString* systemSymbolName IC_AVAILABLE(macos(10.16)) IC_UNAVAILABLE(ios);
+@property (nonatomic, readonly, copy, nullable) NSString* systemSymbolName IC_AVAILABLE(macos(11.0)) IC_UNAVAILABLE(ios);
 
 /*!
  @property transportType

```