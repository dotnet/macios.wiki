#CoreMediaIO.framework

``` diff
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/CoreMediaIO.framework/Headers/CMIOHardwareDevice.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/CoreMediaIO.framework/Headers/CMIOHardwareDevice.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/CoreMediaIO.framework/Headers/CMIOHardwareDevice.h	2016-10-07 22:34:03.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/CoreMediaIO.framework/Headers/CMIOHardwareDevice.h	2017-05-20 22:10:55.000000000 -0400
@@ -460,8 +460,10 @@
                         If the register's offset is relative to the initial unit space, then the qualifier should be the value returned by kCMIODevicePropertyIIDCInitialUnitSpace + offset.
                         If the register's offset is relative to the initial register space, then the qualifier should be $F0000000 + offset.
                         Changes in this property never result in a property changed notification.
-   @constant       kCMIODevicePropertyCanSwitchFrameRatesWithoutFrameDrops
+    @constant       kCMIODevicePropertyCanSwitchFrameRatesWithoutFrameDrops
                         A UInt32 where a value of 0 indicates the device's streams will drop frames when altering frame rates, and a value of 1 means that they won't.
+    @constant       kCMIODevicePropertyLocation
+                        A UInt32 indicating the location of the device (for values see kCMIODevicePropertyLocationUnknown, etc., below).
 */
 enum
 {
@@ -492,7 +494,31 @@
     kCMIODevicePropertyLinkedAndSyncedCoreAudioDeviceUID    = 'plsd',
     kCMIODevicePropertyIIDCInitialUnitSpace                 = 'iuns',
     kCMIODevicePropertyIIDCCSRData                          = 'csrd',
-    kCMIODevicePropertyCanSwitchFrameRatesWithoutFrameDrops = 'frnd'
+    kCMIODevicePropertyCanSwitchFrameRatesWithoutFrameDrops = 'frnd',
+    kCMIODevicePropertyLocation                             = 'dloc'
+};
+
+/*!
+    @enum           kCMIODevicePropertyLocation Values
+    @abstract       The kCMIODevicePropertyLocation returns an indication of the device's physical placement.
+    @constant       kCMIODevicePropertyLocationUnknown
+                        The device location is unknown.
+    @constant       kCMIODevicePropertyLocationBuiltInDisplay
+                        The device is located in the computer's built-in display.
+    @constant       kCMIODevicePropertyLocationExternalDisplay
+                        The device is located in an external display.
+    @constant       kCMIODevicePropertyLocationExternalDevice
+                        The device is an external to the computer and connected with a cable.
+    @constant       kCMIODevicePropertyLocationExternalWirelessDevice
+                        The device is an external to the computer and connected via a wireless protocol.
+*/
+enum
+{
+    kCMIODevicePropertyLocationUnknown = 0,
+    kCMIODevicePropertyLocationBuiltInDisplay = 1,
+    kCMIODevicePropertyLocationExternalDisplay = 2,
+    kCMIODevicePropertyLocationExternalDevice = 3,
+    kCMIODevicePropertyLocationExternalWirelessDevice = 4,
 };
 
 //---------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/CoreMediaIO.framework/Headers/CMIOHardwareSystem.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/CoreMediaIO.framework/Headers/CMIOHardwareSystem.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/CoreMediaIO.framework/Headers/CMIOHardwareSystem.h	2016-05-03 18:21:22.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/CoreMediaIO.framework/Headers/CMIOHardwareSystem.h	2017-05-20 22:10:55.000000000 -0400
@@ -100,6 +100,8 @@
                         This property is never settable.
     @constant       kCMIOHardwarePropertyAllowScreenCaptureDevices
                         A UInt32 where 1 means that screen capture devices will be presented to the process. A 0 means screen capture devices will be ignored. By default, this property is 1.
+	@constant       kCMIOHardwarePropertyAllowWirelessScreenCaptureDevices
+						A UInt32 where 1 means that wireless screen capture devices will be presented to the process. A 0 means wireless screen capture devices will be ignored. By default, this property is 0.
 */
 enum
 {
@@ -114,7 +116,8 @@
     kCMIOHardwarePropertyPlugInForBundleID              = 'pibi',
     kCMIOHardwarePropertyUserSessionIsActiveOrHeadless  = 'user',
     kCMIOHardwarePropertySuspendedBySystem              = 'sbys',
-    kCMIOHardwarePropertyAllowScreenCaptureDevices      = 'yes '
+    kCMIOHardwarePropertyAllowScreenCaptureDevices      = 'yes ',
+    kCMIOHardwarePropertyAllowWirelessScreenCaptureDevices = 'wscd'
 };
 
 //---------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/CoreMediaIO.framework/Headers/CMIOSampleBuffer.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/CoreMediaIO.framework/Headers/CMIOSampleBuffer.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/CoreMediaIO.framework/Headers/CMIOSampleBuffer.h	2016-05-03 18:21:22.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/CoreMediaIO.framework/Headers/CMIOSampleBuffer.h	2017-05-20 22:10:55.000000000 -0400
@@ -299,6 +299,9 @@
 					kCMIOSampleBufferAttachment_MouseAndKeyboardModifiersKey_CursorPositionX
 					kCMIOSampleBufferAttachment_MouseAndKeyboardModifiersKey_CursorPositionY
 					kCMIOSampleBufferAttachment_MouseAndKeyboardModifiersKey_MouseButtonState
+					kCMIOSampleBufferAttachment_MouseAndKeyboardModifiersKey_CursorIsVisible
+					kCMIOSampleBufferAttachment_MouseAndKeyboardModifiersKey_CursorFrameRect
+					kCMIOSampleBufferAttachment_MouseAndKeyboardModifiersKey_CursorReference
 					kCMIOSampleBufferAttachment_MouseAndKeyboardModifiersKey_KeyboardModifiers
 */
 extern CFStringRef kCMIOSampleBufferAttachmentKey_MouseAndKeyboardModifiers;
@@ -329,6 +332,31 @@
 				captured.
 */
 extern CFStringRef kCMIOSampleBufferAttachment_MouseAndKeyboardModifiersKey_MouseButtonState;
+	
+/*!
+	@const		kCMIOSampleBufferAttachment_MouseAndKeyboardModifiersKey_CursorIsVisible
+	@discussion	Used to look up a CFBoolean from the CFDictionary specified by
+				kCMIOSampleBufferAttachmentKey_MouseAndKeyModifiers.  It specifies
+				the visibility of the mouse cursor when the screen was
+				captured.
+*/
+extern CFStringRef kCMIOSampleBufferAttachment_MouseAndKeyboardModifiersKey_CursorIsVisible;
+
+/*!
+	@const		kCMIOSampleBufferAttachment_MouseAndKeyboardModifiersKey_CursorFrameRect
+	@discussion	Used to look up a CFDictionary representation of a CGRect from the CFDictionary specified by
+				kCMIOSampleBufferAttachmentKey_MouseAndKeyModifiers.  It specifies
+				the frame CGRect as dictionary of the mouse cursor when the screen was captured.
+ */
+extern CFStringRef kCMIOSampleBufferAttachment_MouseAndKeyboardModifiersKey_CursorFrameRect;
+	
+/*!
+	@const		kCMIOSampleBufferAttachment_MouseAndKeyboardModifiersKey_CursorReference
+	@discussion	Used to look up a NSCursor reference from the CFDictionary specified by
+				kCMIOSampleBufferAttachmentKey_MouseAndKeyModifiers.  It specifies
+				the NSCursor when the screen was captured.
+*/
+extern CFStringRef kCMIOSampleBufferAttachment_MouseAndKeyboardModifiersKey_CursorReference;
 
 /*!
 	@const		kCMIOSampleBufferAttachment_MouseAndKeyboardModifiersKey_KeyboardModifiers

```