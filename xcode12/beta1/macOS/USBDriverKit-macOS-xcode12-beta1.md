#USBDriverKit.framework

``` diff
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/USBDriverKit.framework/Headers/AppleUSBDefinitions.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/USBDriverKit.framework/Headers/AppleUSBDefinitions.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/USBDriverKit.framework/Headers/AppleUSBDefinitions.h	2020-03-05 01:26:25.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/USBDriverKit.framework/Headers/AppleUSBDefinitions.h	2020-06-13 20:57:05.000000000 -0400
@@ -470,7 +470,7 @@
 
 /*!
  * @typedef    IOUSBDeviceCapabilityDescriptorHeader
- * @discussion USB BOS descriptor.  See the USB Specification at
+ * @discussion Device Capability descriptor.  See the USB Specification at
  *             <a href="http://www.usb.org" target="_blank">http://www.usb.org</a>.
  *             USB 3.0 9.6.2: Binary Device Object Store (BOS)
  */
@@ -479,7 +479,6 @@
     uint8_t bLength;
     uint8_t bDescriptorType;
     uint8_t bDevCapabilityType;
-    uint8_t bNumDeviceCaps;
 } __attribute__((packed));
 
 typedef struct IOUSBDeviceCapabilityDescriptorHeader IOUSBDeviceCapabilityDescriptorHeader;
@@ -567,7 +566,7 @@
     uint32_t bmAttributes;
     uint16_t wFunctionalitySupport;
     uint16_t wReserved;
-    uint32_t bmSublinkSpeedAttr[1];
+    uint32_t bmSublinkSpeedAttr[];
 } __attribute__((packed));
 
 typedef struct IOUSBDeviceCapabilitySuperSpeedPlusUSB IOUSBDeviceCapabilitySuperSpeedPlusUSB;
@@ -1154,7 +1153,7 @@
     kIOUSB30LinkStatePollingDeadline = (kIOUSB30LinkStatePollingLFPSTimeout + 1 + kIOUSB30LinkStatePollingActiveTimeout + kIOUSB30LinkStatePollingConfigurationTimeout + kIOUSB30LinkStatePollingIdleTimeout),
 
     // USB 3.0 7.5.9 and 7.5.10
-    kIOUSB30LinkStateSSResumeDeadline = (kIOUSB30LinkStateU3NoLFPSResponseTimeout + kIOUSB30LinkStateRecoveryActiveTimeout + kIOUSB30LinkStateRecoveryConfigurationTimeout + kIOUSB30LinkStateRecoveryIdleTimeout),
+    kIOUSB30LinkStateSSResumeDeadline = (kIOUSB30LinkStateU3WakeupRetryDelay /* accomodation for retimer */ + kIOUSB30LinkStateU3NoLFPSResponseTimeout + kIOUSB30LinkStateRecoveryActiveTimeout + kIOUSB30LinkStateRecoveryConfigurationTimeout + kIOUSB30LinkStateRecoveryIdleTimeout),
 };
 
 // USB 3.1 Table 8-18
@@ -1183,6 +1182,12 @@
     kIOUSB30HubPortStatusCodeCount    = 3
 };
 
+// USB 3.2 E.1.2
+enum
+{
+    kIOUSB30RetimerDepthLimit = 4
+};
+
 /*!
  * @typedef    IOUSB30HubPortStatusExt
  * @discussion See the USB Specification at <a href="http://www.usb.org"TARGET="_blank">http://www.usb.org</a>.
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/USBDriverKit.framework/Headers/IOUSBHostDevice.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/USBDriverKit.framework/Headers/IOUSBHostDevice.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/USBDriverKit.framework/Headers/IOUSBHostDevice.h	2020-02-29 01:26:10.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/USBDriverKit.framework/Headers/IOUSBHostDevice.h	2020-06-13 20:57:06.000000000 -0400
@@ -1,4 +1,4 @@
-/* iig(DriverKit-73.100.4) generated from IOUSBHostDevice.iig */
+/* iig(DriverKit-103.0.0.0.1) generated from IOUSBHostDevice.iig */
 
 /* IOUSBHostDevice.iig:1-38 */
 /*
@@ -650,6 +650,12 @@
     static kern_return_t\
     CompleteAsyncDeviceRequest_Invoke(const IORPC rpc,\
         OSMetaClassBase * target,\
+        CompleteAsyncDeviceRequest_Handler func,\
+        const OSMetaClass * targetActionClass);\
+\
+    static kern_return_t\
+    CompleteAsyncDeviceRequest_Invoke(const IORPC rpc,\
+        OSMetaClassBase * target,\
         CompleteAsyncDeviceRequest_Handler func);\
 \
     typedef kern_return_t (*AsyncDeviceRequest_Handler)(OSMetaClassBase * target, IOUSBHostDevice_AsyncDeviceRequest_Args);\
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/USBDriverKit.framework/Headers/IOUSBHostFamilyDefinitions.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/USBDriverKit.framework/Headers/IOUSBHostFamilyDefinitions.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/USBDriverKit.framework/Headers/IOUSBHostFamilyDefinitions.h	2020-03-05 01:26:25.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/USBDriverKit.framework/Headers/IOUSBHostFamilyDefinitions.h	2020-06-13 20:57:05.000000000 -0400
@@ -64,6 +64,7 @@
  */
 #define kUSBHostMessageConfigurationSet             iokit_usbhost_msg(0x00) // 0xe0005000  IOUSBHostDevice -> clients upon a setConfiguration call.
 #define kUSBHostMessageRenegotiateCurrent           iokit_usbhost_msg(0x01) // 0xe0005001  Request clients to renegotiate bus current allocations
+#define kUSBHostMessageControllerException          iokit_usbhost_msg(0x02) // 0xe0005002  A fatal problem has occurred with an AppleUSBUserHCI controller
 
 #define kUSBHostReturnPipeStalled                   iokit_usbhost_err(0x0)  // 0xe0005000  Pipe has issued a STALL handshake.  Use clearStall to clear this condition.
 #define kUSBHostReturnNoPower                       iokit_usbhost_err(0x1)  // 0xe0005001  A setConfiguration call was not able to succeed because all configurations require more power than is available.
@@ -156,6 +157,11 @@
     kIOUSBHostPortStatusTestMode                   = IOUSBHostFamilyBit(15)
 };
 
+#pragma mark Entitlements
+#define kIOUSBTransportDextEntitlement                          "com.apple.developer.driverkit.transport.usb"
+#define kIOUSBHostVMEntitlement                                 "com.apple.vm.device-access"
+#define kIOUSBHostControllerInterfaceEntitlement                "com.apple.usb.hostcontrollerinterface"
+
 #pragma mark Registry property names
 
 #define kUSBHostMatchingPropertySpeed                           "USBSpeed"
@@ -188,7 +194,8 @@
 #define kUSBHostPropertyUserClientEnableReset                   "kUSBLegacyForceReEnumerate"    // TODO: Rename this
 #define kUSBHostPropertyUserClientOwningTaskName                "UsbUserClientOwningTaskName"
 #define kUSBHostPropertyForcePower                              "UsbForcePower"
-#define kUSBHostPropertyForcceLinkSpeed                         "UsbLinkSpeed"
+#define kUSBHostPropertyForceLinkSpeed                          "UsbLinkSpeed"
+#define kUSBHostPropertyForceHardwareException                  "UsbHardwareException"
 
 #define kUSBHostDevicePropertyVendorString                      "kUSBVendorString"
 #define kUSBHostDevicePropertySerialNumberString                "kUSBSerialNumberString"
@@ -244,6 +251,7 @@
 #define kUSBHostPortPropertyUsbCPortNumber                      "UsbCPortNumber"
 #define kUSBHostPortPropertyCompanionPortNumber                 "UsbCompanionPortNumber"                // OSData  key to set/get the port number of the companion port
 #define kUSBHostPortPropertyPowerSource                         "UsbPowerSource"
+#define kUSBHostPortPropertyUSB3Mode                            "Usb3Mode"
 
 #define kUSBHostHubPropertyPowerSupply                          "kUSBHubPowerSupply"                    // OSNumber mA available for downstream ports, 0 for bus-powered
 #define kUSBHostHubPropertyIdlePolicy                           "kUSBHubIdlePolicy"                     // OSNumber ms to be used as device idle policy
@@ -273,8 +281,6 @@
 #define kUSBHostPortPropertyCardReader                          "kUSBHostPortPropertyCardReader"
 #define kUSBHostPortPropertyCardReaderValidateDescriptors       "kUSBHostPortPropertyCardReaderValidateDescriptors"
 
-#define kUSBHostPortPropertyOffset                              "kUSBHostPortPropertyOffset"
-
 #define kIOUSBHostDeviceClassName                               "IOUSBHostDevice"
 #define kIOUSBHostInterfaceClassName                            "IOUSBHostInterface"
 
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/USBDriverKit.framework/Headers/IOUSBHostInterface.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/USBDriverKit.framework/Headers/IOUSBHostInterface.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/USBDriverKit.framework/Headers/IOUSBHostInterface.h	2020-02-29 01:26:10.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/USBDriverKit.framework/Headers/IOUSBHostInterface.h	2020-06-06 05:42:24.000000000 -0400
@@ -1,4 +1,4 @@
-/* iig(DriverKit-73.100.4) generated from IOUSBHostInterface.iig */
+/* iig(DriverKit-103.0.0.0.1) generated from IOUSBHostInterface.iig */
 
 /* IOUSBHostInterface.iig:1-39 */
 /*
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/USBDriverKit.framework/Headers/IOUSBHostPipe.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/USBDriverKit.framework/Headers/IOUSBHostPipe.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/USBDriverKit.framework/Headers/IOUSBHostPipe.h	2020-02-29 01:26:10.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/USBDriverKit.framework/Headers/IOUSBHostPipe.h	2020-06-13 20:57:06.000000000 -0400
@@ -1,4 +1,4 @@
-/* iig(DriverKit-73.100.4) generated from IOUSBHostPipe.iig */
+/* iig(DriverKit-103.0.0.0.1) generated from IOUSBHostPipe.iig */
 
 /* IOUSBHostPipe.iig:1-95 */
 /*
@@ -621,6 +621,12 @@
     static kern_return_t\
     CompleteAsyncIO_Invoke(const IORPC rpc,\
         OSMetaClassBase * target,\
+        CompleteAsyncIO_Handler func,\
+        const OSMetaClass * targetActionClass);\
+\
+    static kern_return_t\
+    CompleteAsyncIO_Invoke(const IORPC rpc,\
+        OSMetaClassBase * target,\
         CompleteAsyncIO_Handler func);\
 \
     typedef kern_return_t (*AsyncIO_Handler)(OSMetaClassBase * target, IOUSBHostPipe_AsyncIO_Args);\
@@ -639,6 +645,12 @@
     static kern_return_t\
     CompleteAsyncIsochIO_Invoke(const IORPC rpc,\
         OSMetaClassBase * target,\
+        CompleteAsyncIsochIO_Handler func,\
+        const OSMetaClass * targetActionClass);\
+\
+    static kern_return_t\
+    CompleteAsyncIsochIO_Invoke(const IORPC rpc,\
+        OSMetaClassBase * target,\
         CompleteAsyncIsochIO_Handler func);\
 \
     typedef kern_return_t (*IsochIO_Handler)(OSMetaClassBase * target, IOUSBHostPipe_IsochIO_Args);\
@@ -669,6 +681,12 @@
     static kern_return_t\
     CompleteAsyncIOBundled_Invoke(const IORPC rpc,\
         OSMetaClassBase * target,\
+        CompleteAsyncIOBundled_Handler func,\
+        const OSMetaClass * targetActionClass);\
+\
+    static kern_return_t\
+    CompleteAsyncIOBundled_Invoke(const IORPC rpc,\
+        OSMetaClassBase * target,\
         CompleteAsyncIOBundled_Handler func);\
 \
 

```