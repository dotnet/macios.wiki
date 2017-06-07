#ImageCaptureCore.framework
## not bound
``` diff
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/ImageCaptureCore.framework/Headers/ICDevice.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/ImageCaptureCore.framework/Headers/ICDevice.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/ImageCaptureCore.framework/Headers/ICDevice.h	2016-09-19 19:01:22.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/ImageCaptureCore.framework/Headers/ICDevice.h	2017-05-07 03:56:36.000000000 -0400
@@ -280,7 +280,7 @@
   @abstract This message is sent when the sharing state of a device has changes.
   @discusson Any Image Capture client application can choose to share the device over the network using the sharing or webSharing facility in Image Capture.
 */
-- (void)deviceDidChangeSharingState:(ICDevice*)device;
+- (void)deviceDidChangeSharingState:(ICDevice*)device NS_DEPRECATED(10_4, 10_13, NA, NA);
 
 /*! 
   @method device:didReceiveStatusInformation:
@@ -390,14 +390,14 @@
     @abstract ￼Indicates whether the device is shared using the Image Capture device sharing facility. This value will change when sharing of this device is enabled or disabled.
 
 */
-@property(readonly, getter=isShared)    BOOL                  shared;
+@property(readonly, getter=isShared)    BOOL                  shared NS_DEPRECATED(10_4, 10_13, NA, NA);
 
 /*!
     @property hasConfigurableWiFiInterface
     @abstract ￼Indicates whether the device can be configured for use on a WiFi network.
 
 */
-@property(readonly)                     BOOL                  hasConfigurableWiFiInterface;
+@property(readonly)                     BOOL                  hasConfigurableWiFiInterface NS_DEPRECATED(10_4, 10_13, NA, NA);
 
 /*!
     @property transportType
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/ImageCaptureCore.framework/Headers/ICDeviceBrowser.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/ImageCaptureCore.framework/Headers/ICDeviceBrowser.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/ImageCaptureCore.framework/Headers/ICDeviceBrowser.h	2016-09-19 19:01:22.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/ImageCaptureCore.framework/Headers/ICDeviceBrowser.h	2017-05-07 03:56:36.000000000 -0400
@@ -13,7 +13,7 @@
 
 /*!
     @header ICDeviceBrowser
-    @discussion The ICDeviceBrowser object is used to find devices such as digital cameras and scanners that are supported by Image Capture. These device may be directly attached to the USB or FireWire bus on the host computer, shared by other computers, or available over a TCP/IP network. This object communicates with an Image Capture agent process asynchronously to accomplish this.
+    @discussion The ICDeviceBrowser object is used to find devices such as digital cameras and scanners that are supported by Image Capture. These device may be directly attached to the USB or FireWire bus on the host computer or available over a TCP/IP network. This object communicates with an Image Capture agent process asynchronously to accomplish this.
 */
 
 #import <ImageCaptureCore/ICDevice.h>
@@ -63,7 +63,7 @@
   @abstract This message is sent when the sharing state of a device has changes.
   @discusson Any Image Capture client application can choose to share the device over the network using the sharing or webSharing facility in Image Capture.
 */
-- (void)deviceBrowser:( ICDeviceBrowser*)browser deviceDidChangeSharingState:( ICDevice*)device;
+- (void)deviceBrowser:( ICDeviceBrowser*)browser deviceDidChangeSharingState:( ICDevice*)device NS_DEPRECATED(10_4, 10_13, NA, NA);
 
 /*! 
   @method deviceBrowser:requestsSelectDevice:
@@ -85,7 +85,7 @@
 //-------------------------------------------------------------------------------------------------------------- ICDeviceBrowser
 /*! 
   @class ICDeviceBrowser
-  @abstract The ICDeviceBrowser object is used to find devices such as digital cameras and scanners that are supported by Image Capture. These device may be directly attached to the USB or FireWire bus on the host computer, shared by other computers, or available over a TCP/IP network. This object communicates with an Image Capture agent process asynchronously to accomplish this.
+  @abstract The ICDeviceBrowser object is used to find devices such as digital cameras and scanners that are supported by Image Capture. These device may be directly attached to the USB or FireWire bus on the host computer, or available over a TCP/IP network. This object communicates with an Image Capture agent process asynchronously to accomplish this.
 */
 @interface ICDeviceBrowser : NSObject
 {
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/ImageCaptureCore.framework/Headers/ICScannerDevice.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/ImageCaptureCore.framework/Headers/ICScannerDevice.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/ImageCaptureCore.framework/Headers/ICScannerDevice.h	2016-05-03 18:21:23.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/ImageCaptureCore.framework/Headers/ICScannerDevice.h	2017-05-07 03:56:36.000000000 -0400
@@ -189,6 +189,27 @@
 */
 @property(copy)     NSString*                   documentUTI;
 
+/*!
+ @property defaultUsername
+ @abstract If the device is protected, instead of prompting the user for a username, this property
+        can be set to default to a specific username as a convience.  The value will persist until
+        reset by setting it to nil.
+ 
+ */
+@property(copy)     NSString*                   defaultUsername;
+
+
+/*!
+ @method requestOpenSessionWithCredentials:
+ @abstract This message requests to open a session on the protected device with the authorized username and
+           passcode.  If the device reports back a failure of credentials, they can be provided here for the
+           launch.
+           A client MUST open a session on a device in order to use the device.
+ @discussion Make sure the receiver's delegate is set prior to sending this message; otherwise this message will be ignored. This request is completed when the delegate receives a "device:didOpenSessionWithError:" message. No more messages will be sent to the delegate if this request fails.
+ */
+
+- (void)requestOpenSessionWithCredentials:(NSString*)username password:(NSString*)password;
+
 /*! 
   @method requestSelectFunctionalUnit:delegate:selector:contextInfo:
   @abstract Requests the scanner device to select a functional unit.

```