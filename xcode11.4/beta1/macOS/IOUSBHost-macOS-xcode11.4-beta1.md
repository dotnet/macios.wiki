#IOUSBHost.framework

``` diff
diff -ruN /Applications/Xcode1131.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/IOUSBHost.framework/Headers/IOUSBHostObject.h /Applications/Xcode114-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/IOUSBHost.framework/Headers/IOUSBHostObject.h
--- /Applications/Xcode1131.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/IOUSBHost.framework/Headers/IOUSBHostObject.h	2019-10-17 19:37:28.000000000 -0400
+++ /Applications/Xcode114-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/IOUSBHost.framework/Headers/IOUSBHostObject.h	2020-01-31 01:24:01.000000000 -0500
@@ -36,7 +36,7 @@
  * @param      queue A serial queue that all asynchronous io will be serviced. By
  *             default a serial queue will be created on behalf of the client. Setting
  *             a queue will create a dispatch source event handler for the target queue to service
- *             all underlying io and notifications.
+ *             all underlying io.
  * @param      interestHandler IOUSBHostInterestHandler a generalInterest IOService handler. This is
  *             to handle underlying service state changes such as termination. See
  *             IOServiceAddInterestNotification in IOKitLib for more details. All notifications will be serviced
@@ -63,7 +63,7 @@
  * @param      queue A serial queue that all asynchronous io will be serviced. By
  *             default a serial queue will be created on behalf of the client. Setting
  *             a queue will create a dispatch source event handler for the target queue to service
- *             all underlying io and notifications.
+ *             all underlying io.
  * @param      interestHandler IOUSBHostInterestHandler a generalInterest IOService handler. This is
  *             to handle underlying service state changes such as termination. See
  *             IOServiceAddInterestNotification in IOKitLib for more details. All notifications will be serviced

```