#IOUSBHost.framework

``` diff
diff -ruN /tmp/4000-14591/IOUSBHost.framework/Headers/IOUSBHostDefinitions.h /Applications/Xcode11-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/IOUSBHost.framework/Headers/IOUSBHostDefinitions.h
--- /tmp/4000-14591/IOUSBHost.framework/Headers/IOUSBHostDefinitions.h	2019-09-10 16:33:11.000000000 -0400
+++ /Applications/Xcode11-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/IOUSBHost.framework/Headers/IOUSBHostDefinitions.h	2019-08-19 22:00:57.000000000 -0400
@@ -30,17 +30,19 @@
  *              This field must be initialized by the caller before the structure is submitted.
  * @field       completeCount The number of bytes actually transferred for this frame.
  *              IOUSBHostFamily will update this field upon completion of the frame.
+ * @field       reserved Reserved for future use.
  * @field       timeStamp The observed IOUSBHostTime for this frame's completion.  Note that
  *              interrupt latency and system load may result in more than one frame completing with
  *              the same timestamp.
  */
-typedef struct
+typedef struct IOUSBHostIsochronousFrame
 {
     IOReturn      status;
     uint32_t      requestCount;
     uint32_t      completeCount;
+    uint32_t      reserved;
     IOUSBHostTime timeStamp;
-} IOUSBHostIsochronousFrame;
+} __attribute__((packed)) IOUSBHostIsochronousFrame;
 
 /*!
  * @brief      Isochronous IO completion handler.
diff -ruN /tmp/4000-14591/IOUSBHost.framework/Headers/IOUSBHostIOSource.h /Applications/Xcode11-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/IOUSBHost.framework/Headers/IOUSBHostIOSource.h
--- /tmp/4000-14591/IOUSBHost.framework/Headers/IOUSBHostIOSource.h	2019-09-10 16:33:11.000000000 -0400
+++ /Applications/Xcode11-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/IOUSBHost.framework/Headers/IOUSBHostIOSource.h	2019-08-19 22:00:57.000000000 -0400
@@ -49,7 +49,7 @@
  *              speed and values set in the descriptors.  See USB 3.1 § 9.5 for more information on
  *              when these descriptors may be required.
  */
-typedef struct
+typedef struct IOUSBHostIOSourceDescriptors
 {
     uint16_t                                                  bcdUSB;
     IOUSBEndpointDescriptor                                   descriptor;

```