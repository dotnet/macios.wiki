#IOKit.framework

``` diff
diff -ruN /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/IOKit.framework/Headers/hid/IOHIDKeys.h /Applications/Xcode83-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/IOKit.framework/Headers/hid/IOHIDKeys.h
--- /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/IOKit.framework/Headers/hid/IOHIDKeys.h	2017-01-16 20:47:42.000000000 -0500
+++ /Applications/Xcode83-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/IOKit.framework/Headers/hid/IOHIDKeys.h	2017-01-31 23:07:09.000000000 -0500
@@ -466,6 +466,13 @@
 
 #define kKeyboardUsageMapKey        "KeyboardUsageMap"
 
+/*!
+ @defined kIOHIDDeviceOpenedByEventSystemKey
+ @abstract Property set when correcponding event service object opened by HID event system
+ @discussion boolean value
+ 
+ */
+#define  kIOHIDDeviceOpenedByEventSystemKey "DeviceOpenedByEventSystem"
 __END_DECLS
 
 #endif /* !_IOKIT_HID_IOHIDKEYS_H_ */
diff -ruN /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/IOKit.framework/Headers/hidsystem/IOHIDShared.h /Applications/Xcode83-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/IOKit.framework/Headers/hidsystem/IOHIDShared.h
--- /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/IOKit.framework/Headers/hidsystem/IOHIDShared.h	2016-05-03 18:21:23.000000000 -0400
+++ /Applications/Xcode83-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/IOKit.framework/Headers/hidsystem/IOHIDShared.h	2017-01-31 23:07:09.000000000 -0500
@@ -261,6 +261,23 @@
 #endif
 #endif /* !KERNEL */
 
+
+/*!
+ @defined kIOHIDOpenedByEventSystem
+ @abstract option passed to open for IOHIDInterface  if opened by IOHIDEventDriver
+ */
+enum {
+    kIOHIDOpenedByEventSystem = 0x10000
+};
+
+/*!
+ @defined kIOHIDMessageOpenedByEventSystem
+ @abstract message to IOHIDInterface and /or IOHIDDevice if instance of corresponding  IOHIDEventService opened by event system and ready to receive events
+ */
+
+#define kIOHIDMessageOpenedByEventSystem  iokit_vendor_specific_msg(1)
+
+
 __END_DECLS
 
 
diff -ruN /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/IOKit.framework/Headers/pwr_mgt/IOPMKeys.h /Applications/Xcode83-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/IOKit.framework/Headers/pwr_mgt/IOPMKeys.h
--- /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/IOKit.framework/Headers/pwr_mgt/IOPMKeys.h	2017-01-16 00:31:57.000000000 -0500
+++ /Applications/Xcode83-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/IOKit.framework/Headers/pwr_mgt/IOPMKeys.h	2017-01-30 01:57:51.000000000 -0500
@@ -92,6 +92,12 @@
 #define kIOPMPowerEventAppNameKey                       "scheduledby"
 
 /*!
+ @define kIOPMPowerEventAppPIDKey
+ @abstract Key for the PID the App that scheduled the power event. Value is a CFNumber integer.
+ */
+#define kIOPMPowerEventAppPIDKey                       "appPID"
+
+/*!
     @define kIOPMPowerEventTypeKey 
     @abstract Key for the type of power event. Value is a CFStringRef, with the c-string value of one of the "kIOPMAuto" strings.
 */

```