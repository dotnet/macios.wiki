#ImageCaptureCore.framework

``` diff
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/ImageCaptureCore.framework/Headers/ICCameraFile.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/ImageCaptureCore.framework/Headers/ICCameraFile.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/ImageCaptureCore.framework/Headers/ICCameraFile.h	2020-06-06 08:30:45.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/ImageCaptureCore.framework/Headers/ICCameraFile.h	2020-07-17 21:40:44.000000000 -0400
@@ -83,7 +83,7 @@
  @property firstPicked
  @abstract True if file is a firstPicked nil otherwise.
  */
-@property (nonatomic, readonly) BOOL firstPicked IC_AVAILABLE(macos(10.4), ios(13.0));
+@property (nonatomic, readonly) BOOL firstPicked IC_AVAILABLE(macos(10.13), ios(13.0));
 
 /*!
  @property originatingAssetID
@@ -95,7 +95,7 @@
  @property groupUUID
  @abstract groupUUID of file if present, nil if file has no groupUUID.
  */
-@property (nonatomic, readonly, nullable) NSString* groupUUID IC_AVAILABLE(macos(10.4), ios(13.0));
+@property (nonatomic, readonly, nullable) NSString* groupUUID IC_AVAILABLE(macos(10.13), ios(13.0));
 
 /*!
  @property gpsString
@@ -107,7 +107,7 @@
  @property relatedUUID
  @abstract Internal related UUID for dbg/aae/etc.
  */
-@property (nonatomic, readonly, nullable) NSString* relatedUUID IC_AVAILABLE(macos(10.4), ios(13.0));
+@property (nonatomic, readonly, nullable) NSString* relatedUUID IC_AVAILABLE(macos(10.11), ios(13.0));
 
 /*!
  @property burstUUID
@@ -119,13 +119,13 @@
  @property burstFavorite
  @abstract True if burst favorite, ignored if not in a burst or not a burst favorite.
  */
-@property (nonatomic, readonly) BOOL burstFavorite IC_AVAILABLE(macos(10.4), ios(13.0));
+@property (nonatomic, readonly) BOOL burstFavorite IC_AVAILABLE(macos(10.10), ios(13.0));
 
 /*!
  @property burstPicked
  @abstract True if burst user picked, ignored if not in a burst or not a burst user picked.
  */
-@property (nonatomic, readonly) BOOL burstPicked IC_AVAILABLE(macos(10.4), ios(13.0));
+@property (nonatomic, readonly) BOOL burstPicked IC_AVAILABLE(macos(10.10), ios(13.0));
 
 /*!
  @property sidecarFiles
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/ImageCaptureCore.framework/Headers/ICCameraItem.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/ImageCaptureCore.framework/Headers/ICCameraItem.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/ImageCaptureCore.framework/Headers/ICCameraItem.h	2020-07-01 15:14:15.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/ImageCaptureCore.framework/Headers/ICCameraItem.h	2020-07-17 06:24:23.000000000 -0400
@@ -112,7 +112,7 @@
   the padding will be stripped from the end of the file.  Note that the file size property of the ICCameraItem object will not be updated to reflect the newly truncated image.  This
   option has no effect for images coming from devices without the ability to convert from HEIC to JPG.
 */
-IMAGECAPTURE_EXTERN ICDownloadOption const ICTruncateAfterSuccessfulDownload IC_AVAILABLE(macos(10.16), ios(14.0));
+IMAGECAPTURE_EXTERN ICDownloadOption const ICTruncateAfterSuccessfulDownload IC_AVAILABLE(macos(11.0), ios(14.0));
 
 //----------------------------------------------------------------------------------------------------------------- ICCameraItem
 /*!
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/ImageCaptureCore.framework/Headers/ICDevice.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/ImageCaptureCore.framework/Headers/ICDevice.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/ImageCaptureCore.framework/Headers/ICDevice.h	2020-07-01 15:12:45.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/ImageCaptureCore.framework/Headers/ICDevice.h	2020-07-17 21:42:44.000000000 -0400
@@ -234,7 +234,7 @@
 @property systemSymbolName
 @abstract ￼Standard system symbol used to represent the device class.  Using the symbol to render an appropriate device icon will ensure proper scaling for high resolution devices.
 */
-@property (nonatomic, readonly, copy, nullable) NSString* systemSymbolName IC_AVAILABLE(macos(10.16)) IC_UNAVAILABLE(ios);
+@property (nonatomic, readonly, copy, nullable) NSString* systemSymbolName IC_AVAILABLE(macos(11.0)) IC_UNAVAILABLE(ios);
 
 /*!
  @property transportType
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/ImageCaptureCore.framework/Headers/ICDeviceBrowser.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/ImageCaptureCore.framework/Headers/ICDeviceBrowser.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/ImageCaptureCore.framework/Headers/ICDeviceBrowser.h	2020-06-06 08:30:45.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/ImageCaptureCore.framework/Headers/ICDeviceBrowser.h	2020-07-17 21:40:44.000000000 -0400
@@ -28,6 +28,15 @@
 
 NS_ASSUME_NONNULL_BEGIN
 
+typedef NSString* ICAuthorizationStatus NS_TYPED_ENUM IC_AVAILABLE (macos (10.15), ios (13.0));
+
+#pragma mark - Contents/Control Authorization Status
+
+IMAGECAPTURE_EXTERN ICAuthorizationStatus const ICAuthorizationStatusNotDetermined IC_UNAVAILABLE(macos) IC_AVAILABLE(ios(14.0));
+IMAGECAPTURE_EXTERN ICAuthorizationStatus const ICAuthorizationStatusRestricted IC_UNAVAILABLE(macos) IC_AVAILABLE(ios(14.0));
+IMAGECAPTURE_EXTERN ICAuthorizationStatus const ICAuthorizationStatusDenied IC_UNAVAILABLE(macos) IC_AVAILABLE(ios(14.0));
+IMAGECAPTURE_EXTERN ICAuthorizationStatus const ICAuthorizationStatusAuthorized IC_UNAVAILABLE(macos) IC_AVAILABLE(ios(14.0));
+
 //------------------------------------------------------------------------------------------------------ ICDeviceBrowserDelegate
 /*!
   @protocol ICDeviceBrowserDelegate <NSObject>
@@ -82,6 +91,41 @@
  */
 - (void)deviceBrowserDidEnumerateLocalDevices:(ICDeviceBrowser*) browser IC_AVAILABLE(macos(10.4)) IC_UNAVAILABLE(ios);
 
+#pragma mark - Device Operation Queue
+
+/*!
+  @method deviceBrowserWillSuspendOperations:
+  @abstract This message is sent to the delegate to inform that operations on devices in the browser will be suspended shortly.
+  @discussion Attached devices may require time to prepare the device for suspended communication.  This delegate method is called
+    when the application is switched into the background.
+ */
+- (void)deviceBrowserWillSuspendOperations:(ICDeviceBrowser*)browser IC_UNAVAILABLE(macos) IC_AVAILABLE(ios(14.0));
+
+/*!
+ @method deviceBrowserDidSuspendOperations:
+ @abstract This message is sent to the delegate to inform that operations on devices in the browser have been suspended.
+ @discussion All communcation with the attached device will remain suspended until the application has entered the foreground.
+   In no way does this suspension modify the state of the connected device, nor does it issue a close session of any kind.  State should always be
+ managed by the application.
+ 
+*/
+- (void)deviceBrowserDidSuspendOperations:(ICDeviceBrowser*)browser IC_UNAVAILABLE(macos) IC_AVAILABLE(ios(14.0));
+
+/*!
+ @method deviceBrowserDidCancelSuspendOperations:
+ @abstract This message is sent to the delegate to inform that operations on devices in the browser have resumed before the suspension timeout.
+ @discussion All communcation with the attached device will remain available as the application was switched back to the foreground before the
+  suspension timeout.
+*/
+- (void)deviceBrowserDidCancelSuspendOperations:(ICDeviceBrowser*)browser IC_UNAVAILABLE(macos) IC_AVAILABLE(ios(14.0));
+
+/*!
+ @method deviceBrowserDidResumeOperations:
+ @abstract This message is sent to the delegate to inform that operations on devices in the browser have resumed.
+ @discussion All communcation with the attached device has been resumed as the application has now entered the foreground.
+*/
+- (void)deviceBrowserDidResumeOperations:(ICDeviceBrowser*)browser IC_UNAVAILABLE(macos) IC_AVAILABLE(ios(14.0));
+
 @end
 
 //-------------------------------------------------------------------------------------------------------------- ICDeviceBrowser
@@ -109,6 +153,12 @@
 @property (readonly, getter = isBrowsing) BOOL browsing;
 
 /*!
+  @property suspended
+  @abstract Indicates whether the  devices in the browser have suspended communication.
+ */
+@property (readonly, getter = isSuspended) BOOL suspended IC_UNAVAILABLE(macos) IC_AVAILABLE(ios(14.0));
+
+/*!
   @property browsedDeviceTypeMask
   @abstract A mask whose set bits indicate the type of device(s) being browsed after the receiver receives the start message. This property can be changed while the browser is browsing for devices. This property can be constructed by OR'd values of ICDeviceTypeMask with values of ICDeviceLocationTypeMask.
  */
@@ -147,6 +197,36 @@
  */
 - (void)stop IC_AVAILABLE(macos(10.4), ios(13.0));
 
+#pragma mark - Authorization Status
+
+/*!
+ @method contentsAuthorizationStatus
+ @abstract This method returns a constant indicating whether the app has permission to acces the contents of an attached media device.
+ @discussion A constant indicating authorization status.
+*/
+- (ICAuthorizationStatus)contentsAuthorizationStatus IC_UNAVAILABLE(macos) IC_AVAILABLE(ios(14.0));
+
+/*!
+ @method requestContentsAuthorizationWithCompletion:
+ @abstract This method requests the user’s permission, if needed, for accessing the conents of an external media device.
+ @discussion A constant indicating authorization status.
+*/
+- (void)requestContentsAuthorizationWithCompletion:(void (^)(ICAuthorizationStatus status)) completion IC_UNAVAILABLE(macos) IC_AVAILABLE(ios(14.0));
+
+/*!
+ @method controlAuthorizationStatus
+ @abstract This method returns a constant indicating whether the app has permission to control the attached camera device.
+ @discussion A constant indicating authorization status.
+*/
+- (ICAuthorizationStatus)controlAuthorizationStatus IC_UNAVAILABLE(macos) IC_AVAILABLE(ios(14.0));
+
+/*!
+ @method requestControlAuthorizationWithCompletion:
+ @abstract This method requests the user’s permission, if needed, for controlling the attached camera device.
+ @discussion A constant indicating authorization status.
+*/
+- (void)requestControlAuthorizationWithCompletion:(void (^)(ICAuthorizationStatus status)) completion IC_UNAVAILABLE(macos) IC_AVAILABLE(ios(14.0));
+
 @end
 
 NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/ImageCaptureCore.framework/Headers/ImageCaptureConstants.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/ImageCaptureCore.framework/Headers/ImageCaptureConstants.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/ImageCaptureCore.framework/Headers/ImageCaptureConstants.h	2020-06-06 08:30:45.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/ImageCaptureCore.framework/Headers/ImageCaptureConstants.h	2020-07-17 21:40:44.000000000 -0400
@@ -12,9 +12,9 @@
 #pragma once
 
 #import <Foundation/Foundation.h>
+#import <ImageCaptureCore/ImageCapturePlatform.h>
 
-
-#define   ICRunLoopMode   @"com.apple.ImageCaptureCore"
+IMAGECAPTURE_EXTERN NSString* const ICRunLoopMode IC_DEPRECATED("ICRunLoopMode has been deprecated and may break in future releases.", macos(10.4, 10.15)) IC_UNAVAILABLE(ios);
 
 //------------------------------------------------------------------------------------------------------------------------------
 /*!
@@ -93,6 +93,7 @@
     ICReturnConnectionEjectFailed = -21346,                     // Device reports eject has failed.
     ICReturnConnectionFailedToOpen = -21345,                    // Failed to open a connection to the device.
     ICReturnConnectionFailedToOpenDevice = -21344,              // Failed to open the device.
+    ICReturnConnectionNotAuthorizedToOpenDevice = -21343,       // Not authorized to open device.
 };
 
 typedef NS_ERROR_ENUM (ICErrorDomain, ICReturnPTPDeviceErrorCode)

```