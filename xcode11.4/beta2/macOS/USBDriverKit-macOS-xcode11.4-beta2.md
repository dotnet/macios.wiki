#USBDriverKit.framework

``` diff
diff -ruN /Applications/Xcode114-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/USBDriverKit.framework/Headers/IOUSBHostDevice.h /Applications/Xcode114-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/USBDriverKit.framework/Headers/IOUSBHostDevice.h
--- /Applications/Xcode114-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/USBDriverKit.framework/Headers/IOUSBHostDevice.h	2020-01-31 01:24:01.000000000 -0500
+++ /Applications/Xcode114-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/USBDriverKit.framework/Headers/IOUSBHostDevice.h	2020-02-12 03:05:05.000000000 -0500
@@ -1,4 +1,4 @@
-/* iig(DriverKit-73.100.3) generated from IOUSBHostDevice.iig */
+/* iig(DriverKit-73.100.4) generated from IOUSBHostDevice.iig */
 
 /* IOUSBHostDevice.iig:1-38 */
 /*
@@ -39,7 +39,7 @@
 
 class IOUSBHostInterface;
 
-/* source class IOUSBHostDevice IOUSBHostDevice.iig:39-380 */
+/* source class IOUSBHostDevice IOUSBHostDevice.iig:39-376 */
 
 #if __DOCUMENTATION__
 #define KERNEL IIG_KERNEL
@@ -223,11 +223,7 @@
      *  <code>
      *  OSAction *callback;
      *
-     *  ret = OSAction::Create(this,
-     *                     <YourDriver>_DeviceRequestComplete_ID,
-     *                     IOUSBHostDevice_CompleteAsyncDeviceRequest_ID,
-     *                     sizeof(<YourDriver>CallbackContext),
-     *                     &callback);
+     *  ret = CreateActionDeviceRequestComplete(sizeof(<YourDriver>CallbackContext), &callback);
      *  </code>
      * @param       completionTimeoutMs Timeout of the request in milliseconds.  If 0, the request will never timeout.
      * @return      KERN_SUCCESS if the completion will be called in the future, otherwise error
@@ -385,7 +381,7 @@
 #undef KERNEL
 #else /* __DOCUMENTATION__ */
 
-/* generated class IOUSBHostDevice IOUSBHostDevice.iig:39-380 */
+/* generated class IOUSBHostDevice IOUSBHostDevice.iig:39-376 */
 
 #define IOUSBHostDevice__GetDescriptor_ID            0xc769617535436f0eULL
 #define IOUSBHostDevice_Open_ID            0xe139dec6668972a6ULL
@@ -915,10 +911,10 @@
 
 #endif /* !__DOCUMENTATION__ */
 
-/* IOUSBHostDevice.iig:382-383 */
+/* IOUSBHostDevice.iig:378-379 */
 
 
-/* IOUSBHostDevice.iig:396- */
+/* IOUSBHostDevice.iig:392- */
 
 
 #endif /* ! _IOKIT_IOUSBHOSTDEVICE_H */
diff -ruN /Applications/Xcode114-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/USBDriverKit.framework/Headers/IOUSBHostDevice.iig /Applications/Xcode114-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/USBDriverKit.framework/Headers/IOUSBHostDevice.iig
--- /Applications/Xcode114-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/USBDriverKit.framework/Headers/IOUSBHostDevice.iig	2020-01-31 01:22:39.000000000 -0500
+++ /Applications/Xcode114-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/USBDriverKit.framework/Headers/IOUSBHostDevice.iig	2020-02-10 01:20:19.000000000 -0500
@@ -221,11 +221,7 @@
      *  <code>
      *  OSAction *callback;
      *
-     *  ret = OSAction::Create(this,
-     *                     <YourDriver>_DeviceRequestComplete_ID,
-     *                     IOUSBHostDevice_CompleteAsyncDeviceRequest_ID,
-     *                     sizeof(<YourDriver>CallbackContext),
-     *                     &callback);
+     *  ret = CreateActionDeviceRequestComplete(sizeof(<YourDriver>CallbackContext), &callback);
      *  </code>
      * @param       completionTimeoutMs Timeout of the request in milliseconds.  If 0, the request will never timeout.
      * @return      KERN_SUCCESS if the completion will be called in the future, otherwise error
diff -ruN /Applications/Xcode114-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/USBDriverKit.framework/Headers/IOUSBHostInterface.h /Applications/Xcode114-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/USBDriverKit.framework/Headers/IOUSBHostInterface.h
--- /Applications/Xcode114-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/USBDriverKit.framework/Headers/IOUSBHostInterface.h	2020-01-31 01:24:01.000000000 -0500
+++ /Applications/Xcode114-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/USBDriverKit.framework/Headers/IOUSBHostInterface.h	2020-02-10 01:21:22.000000000 -0500
@@ -1,4 +1,4 @@
-/* iig(DriverKit-73.100.3) generated from IOUSBHostInterface.iig */
+/* iig(DriverKit-73.100.4) generated from IOUSBHostInterface.iig */
 
 /* IOUSBHostInterface.iig:1-39 */
 /*
@@ -40,7 +40,7 @@
 #include <USBDriverKit/IOUSBHostDevice.h>  /* .iig include */
 #include <DriverKit/IOBufferMemoryDescriptor.h>  /* .iig include */
 
-/* source class IOUSBHostInterface IOUSBHostInterface.iig:40-264 */
+/* source class IOUSBHostInterface IOUSBHostInterface.iig:40-260 */
 
 #if __DOCUMENTATION__
 #define KERNEL IIG_KERNEL
@@ -209,11 +209,7 @@
      *  <code>
      *  OSAction *callback;
      *
-     *  ret = OSAction::Create(this,
-     *                     <YourDriver>_DeviceRequestComplete_ID,
-     *                     IOUSBHostDevice_CompleteAsyncDeviceRequest_ID,
-     *                     sizeof(<YourDriver>CallbackContext),
-     *                     &callback);
+     *  ret = CreateActionDeviceRequestComplete(sizeof(<YourDriver>CallbackContext), &callback);
      *  </code>
      * @param       completionTimeoutMs Timeout of the request in milliseconds.  If 0, the request will never timeout.
      * @return      KERN_SUCCESS if the completion will be called in the future, otherwise error
@@ -270,7 +266,7 @@
 #undef KERNEL
 #else /* __DOCUMENTATION__ */
 
-/* generated class IOUSBHostInterface IOUSBHostInterface.iig:40-264 */
+/* generated class IOUSBHostInterface IOUSBHostInterface.iig:40-260 */
 
 #define IOUSBHostInterface__GetInterfaceDescriptorHeader_ID            0x9434ede8968ad899ULL
 #define IOUSBHostInterface_Open_ID            0xe1d4ddd5e2cbe425ULL
@@ -642,10 +638,10 @@
 
 #endif /* !__DOCUMENTATION__ */
 
-/* IOUSBHostInterface.iig:266-267 */
+/* IOUSBHostInterface.iig:262-263 */
 
 
-/* IOUSBHostInterface.iig:274- */
+/* IOUSBHostInterface.iig:270- */
 
 #endif /* ! _IOKIT_IOUSBHOSTINTERFACE_H */
 
diff -ruN /Applications/Xcode114-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/USBDriverKit.framework/Headers/IOUSBHostInterface.iig /Applications/Xcode114-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/USBDriverKit.framework/Headers/IOUSBHostInterface.iig
--- /Applications/Xcode114-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/USBDriverKit.framework/Headers/IOUSBHostInterface.iig	2020-01-25 21:11:15.000000000 -0500
+++ /Applications/Xcode114-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/USBDriverKit.framework/Headers/IOUSBHostInterface.iig	2020-02-12 03:04:45.000000000 -0500
@@ -206,11 +206,7 @@
      *  <code>
      *  OSAction *callback;
      *
-     *  ret = OSAction::Create(this,
-     *                     <YourDriver>_DeviceRequestComplete_ID,
-     *                     IOUSBHostDevice_CompleteAsyncDeviceRequest_ID,
-     *                     sizeof(<YourDriver>CallbackContext),
-     *                     &callback);
+     *  ret = CreateActionDeviceRequestComplete(sizeof(<YourDriver>CallbackContext), &callback);
      *  </code>
      * @param       completionTimeoutMs Timeout of the request in milliseconds.  If 0, the request will never timeout.
      * @return      KERN_SUCCESS if the completion will be called in the future, otherwise error
diff -ruN /Applications/Xcode114-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/USBDriverKit.framework/Headers/IOUSBHostPipe.h /Applications/Xcode114-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/USBDriverKit.framework/Headers/IOUSBHostPipe.h
--- /Applications/Xcode114-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/USBDriverKit.framework/Headers/IOUSBHostPipe.h	2020-01-31 01:24:01.000000000 -0500
+++ /Applications/Xcode114-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/USBDriverKit.framework/Headers/IOUSBHostPipe.h	2020-02-10 01:21:22.000000000 -0500
@@ -1,4 +1,4 @@
-/* iig(DriverKit-73.100.3) generated from IOUSBHostPipe.iig */
+/* iig(DriverKit-73.100.4) generated from IOUSBHostPipe.iig */
 
 /* IOUSBHostPipe.iig:1-95 */
 /*

```