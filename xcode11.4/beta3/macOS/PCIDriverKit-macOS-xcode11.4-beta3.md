#PCIDriverKit.framework

``` diff
diff -ruN /Applications/Xcode114-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PCIDriverKit.framework/Headers/IOPCIDevice.h /Applications/Xcode114-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PCIDriverKit.framework/Headers/IOPCIDevice.h
--- /Applications/Xcode114-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PCIDriverKit.framework/Headers/IOPCIDevice.h	2020-02-10 01:10:59.000000000 -0500
+++ /Applications/Xcode114-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PCIDriverKit.framework/Headers/IOPCIDevice.h	2020-02-27 06:06:42.000000000 -0500
@@ -36,7 +36,7 @@
 #include <DriverKit/IOService.h>  /* .iig include */
 #include <DriverKit/IOMemoryDescriptor.h>  /* .iig include */
 
-/* source class IOPCIDevice IOPCIDevice.iig:36-260 */
+/* source class IOPCIDevice IOPCIDevice.iig:36-285 */
 
 #if __DOCUMENTATION__
 #define KERNEL IIG_KERNEL
@@ -52,7 +52,6 @@
 class KERNEL IOPCIDevice : public IOService
 {
 public:
-
 #pragma mark IOService Overrides
     virtual bool
     init() override;
@@ -60,6 +59,32 @@
     virtual void
     free() override;
 
+#pragma mark Session Management
+    /*!
+     * @brief       Open a session to the IOPCIDevice
+     * @discussion  This method opens a session to an IOPCIDevice for exclusive access and
+     *              allow access to the PCI Device's configuration and aperture space.
+     * @param       forClient The IOService that is opening a session.
+     * @param       options See IOService.h
+     * @return      KERN_SUCCESS is successful see IOReturn.h for error codes.
+     */
+    kern_return_t
+    Open(IOService*   forClient,
+         IOOptionBits options) LOCALONLY;
+
+
+    /*!
+     * @brief       Close a session to the IOPCIDevice
+     * @discussion  This method closes an open session to an IOPCIDevice. Closing the open session will also turn off the Bus Master Enable and
+     *              Memory Space Enable bits defined in the command register in the PCI spec
+     * @param       forClient The IOService that is closing its session.
+     * @param       options See IOService.h
+     * @return      KERN_SUCCESS is successful see IOReturn.h for error codes.
+     */
+    void
+    Close(IOService*   forClient,
+          IOOptionBits options) LOCALONLY;
+
 #pragma mark Memory Accessors
     /*!
      * @brief       Reads a 32-bit value from the PCI device's configuration space.
@@ -271,8 +296,9 @@
 #undef KERNEL
 #else /* __DOCUMENTATION__ */
 
-/* generated class IOPCIDevice IOPCIDevice.iig:36-260 */
+/* generated class IOPCIDevice IOPCIDevice.iig:36-285 */
 
+#define IOPCIDevice__ManageSession_ID            0xd395e45429887c65ULL
 #define IOPCIDevice__CopyDeviceMemoryWithIndex_ID            0x8fbfd4a80b3ed3f1ULL
 #define IOPCIDevice__MemoryAccess_ID            0x8d1327073fe3df0bULL
 #define IOPCIDevice_FindPCICapability_ID            0xa41ed348e89e5c78ULL
@@ -280,15 +306,22 @@
 #define IOPCIDevice_HasPCIPowerManagement_ID            0xbad854791f46fcc0ULL
 #define IOPCIDevice_EnablePCIPowerManagement_ID            0xfb030cc994f3e061ULL
 
+#define IOPCIDevice__ManageSession_Args \
+        IOService * forClient, \
+        bool openClient, \
+        IOOptionBits openOptions
+
 #define IOPCIDevice__CopyDeviceMemoryWithIndex_Args \
         uint64_t memoryIndex, \
-        IOMemoryDescriptor ** returnMemory
+        IOMemoryDescriptor ** returnMemory, \
+        IOService * forClient
 
 #define IOPCIDevice__MemoryAccess_Args \
         uint64_t operation, \
         uint64_t offset, \
         uint64_t data, \
         uint64_t * readData, \
+        IOService * forClient, \
         IOOptionBits options
 
 #define IOPCIDevice_FindPCICapability_Args \
@@ -318,9 +351,17 @@
     _Dispatch(IOPCIDevice * self, const IORPC rpc);\
 \
     kern_return_t\
+    _ManageSession(\
+        IOService * forClient,\
+        bool openClient,\
+        IOOptionBits openOptions,\
+        OSDispatchMethod supermethod = NULL);\
+\
+    kern_return_t\
     _CopyDeviceMemoryWithIndex(\
         uint64_t memoryIndex,\
         IOMemoryDescriptor ** returnMemory,\
+        IOService * forClient,\
         OSDispatchMethod supermethod = NULL);\
 \
     kern_return_t\
@@ -329,9 +370,20 @@
         uint64_t offset,\
         uint64_t data,\
         uint64_t * readData,\
+        IOService * forClient,\
         IOOptionBits options,\
         OSDispatchMethod supermethod = NULL);\
 \
+    kern_return_t\
+    Open(\
+        IOService * forClient,\
+        IOOptionBits options);\
+\
+    void\
+    Close(\
+        IOService * forClient,\
+        IOOptionBits options);\
+\
     void\
     ConfigurationRead32(\
         uint64_t offset,\
@@ -442,6 +494,12 @@
 public:\
     /* _Invoke methods */\
 \
+    typedef kern_return_t (*_ManageSession_Handler)(OSMetaClassBase * target, IOPCIDevice__ManageSession_Args);\
+    static kern_return_t\
+    _ManageSession_Invoke(const IORPC rpc,\
+        OSMetaClassBase * target,\
+        _ManageSession_Handler func);\
+\
     typedef kern_return_t (*_CopyDeviceMemoryWithIndex_Handler)(OSMetaClassBase * target, IOPCIDevice__CopyDeviceMemoryWithIndex_Args);\
     static kern_return_t\
     _CopyDeviceMemoryWithIndex_Invoke(const IORPC rpc,\
@@ -486,6 +544,9 @@
     /* _Impl methods */\
 \
     kern_return_t\
+    _ManageSession_Impl(IOPCIDevice__ManageSession_Args);\
+\
+    kern_return_t\
     _CopyDeviceMemoryWithIndex_Impl(IOPCIDevice__CopyDeviceMemoryWithIndex_Args);\
 \
     kern_return_t\
@@ -573,10 +634,9 @@
 
 #endif /* !__DOCUMENTATION__ */
 
-/* IOPCIDevice.iig:262-264 */
+/* IOPCIDevice.iig:287-288 */
 
-// TODO: hide this
 #pragma mark Private Class Extension
-/* IOPCIDevice.iig:280- */
+/* IOPCIDevice.iig:311- */
 
 #endif /* ! _IOKIT_UIOPCIDEVICE_H */
diff -ruN /Applications/Xcode114-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PCIDriverKit.framework/Headers/IOPCIDevice.iig /Applications/Xcode114-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PCIDriverKit.framework/Headers/IOPCIDevice.iig
--- /Applications/Xcode114-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PCIDriverKit.framework/Headers/IOPCIDevice.iig	2020-02-12 03:02:29.000000000 -0500
+++ /Applications/Xcode114-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PCIDriverKit.framework/Headers/IOPCIDevice.iig	2020-02-27 06:06:32.000000000 -0500
@@ -44,7 +44,6 @@
 class KERNEL IOPCIDevice : public IOService
 {
 public:
-
 #pragma mark IOService Overrides
     virtual bool
     init() override;
@@ -52,6 +51,32 @@
     virtual void
     free() override;
 
+#pragma mark Session Management
+    /*!
+     * @brief       Open a session to the IOPCIDevice
+     * @discussion  This method opens a session to an IOPCIDevice for exclusive access and
+     *              allow access to the PCI Device's configuration and aperture space.
+     * @param       forClient The IOService that is opening a session.
+     * @param       options See IOService.h
+     * @return      KERN_SUCCESS is successful see IOReturn.h for error codes.
+     */
+    kern_return_t
+    Open(IOService*   forClient,
+         IOOptionBits options) LOCALONLY;
+
+
+    /*!
+     * @brief       Close a session to the IOPCIDevice
+     * @discussion  This method closes an open session to an IOPCIDevice. Closing the open session will also turn off the Bus Master Enable and
+     *              Memory Space Enable bits defined in the command register in the PCI spec
+     * @param       forClient The IOService that is closing its session.
+     * @param       options See IOService.h
+     * @return      KERN_SUCCESS is successful see IOReturn.h for error codes.
+     */
+    void
+    Close(IOService*   forClient,
+          IOOptionBits options) LOCALONLY;
+
 #pragma mark Memory Accessors
     /*!
      * @brief       Reads a 32-bit value from the PCI device's configuration space.
@@ -260,7 +285,6 @@
 
 };
 
-// TODO: hide this
 #pragma mark Private Class Extension
 class
     EXTENDS (IOPCIDevice)IOPCIDevicePrivate
@@ -270,11 +294,18 @@
                   uint64_t     offset,
                   uint64_t     data,
                   uint64_t*    readData,
-                  IOOptionBits options);
+                  IOService*   forClient,
+                  IOOptionBits options) final;
 
     virtual kern_return_t
     _CopyDeviceMemoryWithIndex(uint64_t             memoryIndex,
-                               IOMemoryDescriptor** returnMemory);
+                               IOMemoryDescriptor** returnMemory,
+                               IOService*           forClient) final;
+
+    virtual kern_return_t
+    _ManageSession(IOService*   forClient,
+                   bool         openClient,
+                   IOOptionBits openOptions) final;
 
 };
 

```