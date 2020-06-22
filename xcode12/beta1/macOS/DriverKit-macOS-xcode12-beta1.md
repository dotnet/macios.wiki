#DriverKit.framework

``` diff
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/DriverKit.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/DriverKit.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/DriverKit.h	2020-02-29 04:36:48.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/DriverKit.h	2020-06-06 07:22:27.000000000 -0400
@@ -1,4 +1,4 @@
-/* iig(DriverKit-73.100.4) generated from DriverKit.iig */
+/* iig(DriverKit-103.0.0.0.1) generated from DriverKit.iig */
 
 /* DriverKit.iig:1- */
 /*
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/IOBufferMemoryDescriptor.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/IOBufferMemoryDescriptor.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/IOBufferMemoryDescriptor.h	2020-03-05 01:28:00.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/IOBufferMemoryDescriptor.h	2020-06-13 21:16:55.000000000 -0400
@@ -1,4 +1,4 @@
-/* iig(DriverKit-73.100.4) generated from IOBufferMemoryDescriptor.iig */
+/* iig(DriverKit-103.0.0.0.1) generated from IOBufferMemoryDescriptor.iig */
 
 /* IOBufferMemoryDescriptor.iig:1-40 */
 /*
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/IODataQueueDispatchSource.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/IODataQueueDispatchSource.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/IODataQueueDispatchSource.h	2020-03-05 01:28:00.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/IODataQueueDispatchSource.h	2020-06-13 21:00:09.000000000 -0400
@@ -1,4 +1,4 @@
-/* iig(DriverKit-73.100.4) generated from IODataQueueDispatchSource.iig */
+/* iig(DriverKit-103.0.0.0.1) generated from IODataQueueDispatchSource.iig */
 
 /* IODataQueueDispatchSource.iig:1-37 */
 /*
@@ -409,12 +409,24 @@
     static kern_return_t\
     DataAvailable_Invoke(const IORPC rpc,\
         OSMetaClassBase * target,\
+        DataAvailable_Handler func,\
+        const OSMetaClass * targetActionClass);\
+\
+    static kern_return_t\
+    DataAvailable_Invoke(const IORPC rpc,\
+        OSMetaClassBase * target,\
         DataAvailable_Handler func);\
 \
     typedef void (*DataServiced_Handler)(OSMetaClassBase * target, IODataQueueDispatchSource_DataServiced_Args);\
     static kern_return_t\
     DataServiced_Invoke(const IORPC rpc,\
         OSMetaClassBase * target,\
+        DataServiced_Handler func,\
+        const OSMetaClass * targetActionClass);\
+\
+    static kern_return_t\
+    DataServiced_Invoke(const IORPC rpc,\
+        OSMetaClassBase * target,\
         DataServiced_Handler func);\
 \
 
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/IODispatchQueue.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/IODispatchQueue.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/IODispatchQueue.h	2020-03-05 01:39:43.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/IODispatchQueue.h	2020-06-13 21:16:55.000000000 -0400
@@ -1,4 +1,4 @@
-/* iig(DriverKit-73.100.4) generated from IODispatchQueue.iig */
+/* iig(DriverKit-103.0.0.0.1) generated from IODispatchQueue.iig */
 
 /* IODispatchQueue.iig:1-41 */
 /*
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/IODispatchSource.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/IODispatchSource.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/IODispatchSource.h	2020-03-05 01:28:00.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/IODispatchSource.h	2020-06-13 21:00:09.000000000 -0400
@@ -1,4 +1,4 @@
-/* iig(DriverKit-73.100.4) generated from IODispatchSource.iig */
+/* iig(DriverKit-103.0.0.0.1) generated from IODispatchSource.iig */
 
 /* IODispatchSource.iig:1-36 */
 /*
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/IOInterruptDispatchSource.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/IOInterruptDispatchSource.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/IOInterruptDispatchSource.h	2020-03-05 01:28:00.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/IOInterruptDispatchSource.h	2020-06-13 21:00:09.000000000 -0400
@@ -1,4 +1,4 @@
-/* iig(DriverKit-73.100.4) generated from IOInterruptDispatchSource.iig */
+/* iig(DriverKit-103.0.0.0.1) generated from IOInterruptDispatchSource.iig */
 
 /* IOInterruptDispatchSource.iig:1-39 */
 /*
@@ -228,6 +228,12 @@
     static kern_return_t\
     InterruptOccurred_Invoke(const IORPC rpc,\
         OSMetaClassBase * target,\
+        InterruptOccurred_Handler func,\
+        const OSMetaClass * targetActionClass);\
+\
+    static kern_return_t\
+    InterruptOccurred_Invoke(const IORPC rpc,\
+        OSMetaClassBase * target,\
         InterruptOccurred_Handler func);\
 \
 
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/IOKitKeys.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/IOKitKeys.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/IOKitKeys.h	2020-03-05 01:39:43.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/IOKitKeys.h	2020-06-13 21:16:56.000000000 -0400
@@ -110,6 +110,9 @@
 // Property is an array of strings containing CFBundleIdentifiers of service being opened
 #define kIODriverKitUserClientEntitlementsKey "com.apple.developer.driverkit.userclient-access"
 
+// Entitlement of a dext that allows any task to open one of its IOUserClients
+#define kIODriverKitUserClientEntitlementAllowAnyKey "com.apple.developer.driverkit.allow-any-userclient-access"
+
 // Other DriverKit entitlements
 #define kIODriverKitUSBTransportEntitlementKey "com.apple.developer.driverkit.transport.usb"
 #define kIODriverKitHIDTransportEntitlementKey "com.apple.developer.driverkit.transport.hid"
@@ -121,6 +124,10 @@
 #define kIONVRAMReadAccessKey           "com.apple.private.iokit.nvram-read-access"
 // Entitlement required to write nvram properties as non-root user
 #define kIONVRAMWriteAccessKey           "com.apple.private.iokit.nvram-write-access"
+// Entitlement required to set properties on the IOResources object as non-root user
+#define kIOResourcesSetPropertyKey       "com.apple.private.iokit.ioresources.setproperty"
+// Entitlement required to read/write to the system nvram region
+#define kIONVRAMSystemAllowKey           "com.apple.private.iokit.system-nvram-allow"
 
 // When possible, defer matching of this driver until kextd has started.
 #define kIOMatchDeferKey                                "IOMatchDefer"
@@ -134,9 +141,11 @@
 // key to find IOMappers
 #define kIOMapperIDKey                          "IOMapperID"
 
+
 #define kIOUserClientCrossEndianKey             "IOUserClientCrossEndian"
 #define kIOUserClientCrossEndianCompatibleKey   "IOUserClientCrossEndianCompatible"
 #define kIOUserClientSharedInstanceKey          "IOUserClientSharedInstance"
+#define kIOUserClientDefaultLockingKey                  "IOUserClientDefaultLocking"
 // diagnostic string describing the creating task
 #define kIOUserClientCreatorKey         "IOUserClientCreator"
 // the expected cdhash value of the userspace driver executable
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/IOLib.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/IOLib.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/IOLib.h	2020-02-29 04:36:48.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/IOLib.h	2020-06-06 07:22:27.000000000 -0400
@@ -192,7 +192,7 @@
 
 /*!
  * @function OSSynchronizeIO
- * Performs an mfence instruction on intel architecture machines.
+ * Performs an mfence instruction on an Intel-based Mac computer.
  */
 void
 OSSynchronizeIO(void);
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/IOMemoryDescriptor.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/IOMemoryDescriptor.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/IOMemoryDescriptor.h	2020-03-05 01:28:00.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/IOMemoryDescriptor.h	2020-06-13 21:00:09.000000000 -0400
@@ -1,4 +1,4 @@
-/* iig(DriverKit-73.100.4) generated from IOMemoryDescriptor.iig */
+/* iig(DriverKit-103.0.0.0.1) generated from IOMemoryDescriptor.iig */
 
 /* IOMemoryDescriptor.iig:1-71 */
 /*
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/IOMemoryMap.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/IOMemoryMap.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/IOMemoryMap.h	2020-03-05 01:39:43.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/IOMemoryMap.h	2020-06-13 21:00:09.000000000 -0400
@@ -1,4 +1,4 @@
-/* iig(DriverKit-73.100.4) generated from IOMemoryMap.iig */
+/* iig(DriverKit-103.0.0.0.1) generated from IOMemoryMap.iig */
 
 /* IOMemoryMap.iig:1-46 */
 /*
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/IOService.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/IOService.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/IOService.h	2020-03-05 01:28:00.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/IOService.h	2020-06-13 21:16:55.000000000 -0400
@@ -1,4 +1,4 @@
-/* iig(DriverKit-73.100.4) generated from IOService.iig */
+/* iig(DriverKit-103.0.0.0.1) generated from IOService.iig */
 
 /* IOService.iig:1-60 */
 /*
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/IOServiceNotificationDispatchSource.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/IOServiceNotificationDispatchSource.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/IOServiceNotificationDispatchSource.h	2020-03-05 01:39:43.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/IOServiceNotificationDispatchSource.h	2020-06-13 21:16:55.000000000 -0400
@@ -1,4 +1,4 @@
-/* iig(DriverKit-73.100.4) generated from IOServiceNotificationDispatchSource.iig */
+/* iig(DriverKit-103.0.0.0.1) generated from IOServiceNotificationDispatchSource.iig */
 
 /* IOServiceNotificationDispatchSource.iig:1-45 */
 /*
@@ -247,6 +247,12 @@
     static kern_return_t\
     ServiceNotificationReady_Invoke(const IORPC rpc,\
         OSMetaClassBase * target,\
+        ServiceNotificationReady_Handler func,\
+        const OSMetaClass * targetActionClass);\
+\
+    static kern_return_t\
+    ServiceNotificationReady_Invoke(const IORPC rpc,\
+        OSMetaClassBase * target,\
         ServiceNotificationReady_Handler func);\
 \
     typedef kern_return_t (*CopyNextNotification_Handler)(OSMetaClassBase * target, IOServiceNotificationDispatchSource_CopyNextNotification_Args);\
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/IOTimerDispatchSource.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/IOTimerDispatchSource.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/IOTimerDispatchSource.h	2020-02-29 04:36:48.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/IOTimerDispatchSource.h	2020-06-06 07:22:27.000000000 -0400
@@ -1,4 +1,4 @@
-/* iig(DriverKit-73.100.4) generated from IOTimerDispatchSource.iig */
+/* iig(DriverKit-103.0.0.0.1) generated from IOTimerDispatchSource.iig */
 
 /* IOTimerDispatchSource.iig:1-69 */
 /*
@@ -287,6 +287,12 @@
     static kern_return_t\
     TimerOccurred_Invoke(const IORPC rpc,\
         OSMetaClassBase * target,\
+        TimerOccurred_Handler func,\
+        const OSMetaClass * targetActionClass);\
+\
+    static kern_return_t\
+    TimerOccurred_Invoke(const IORPC rpc,\
+        OSMetaClassBase * target,\
         TimerOccurred_Handler func);\
 \
 
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/IOTypes.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/IOTypes.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/IOTypes.h	2020-03-05 01:39:43.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/IOTypes.h	2020-06-13 21:16:55.000000000 -0400
@@ -79,8 +79,10 @@
 
 #if !defined(__arm__) && !defined(__i386__) && !(defined(__x86_64__) && !defined(KERNEL)) && !(defined(__arm64__) && !defined(__LP64__))
 typedef IOByteCount64           IOByteCount;
+#define PRIIOByteCount                  PRIu64
 #else
 typedef IOByteCount32           IOByteCount;
+#define PRIIOByteCount                  PRIu32
 #endif
 
 typedef IOVirtualAddress    IOLogicalAddress;
@@ -179,33 +181,35 @@
 	kIOPostedWrite              = 6,
 	kIORealTimeCache            = 7,
 	kIOPostedReordered          = 8,
+	kIOPostedCombinedReordered  = 9,
 };
 
 // IOMemory mapping options
 enum {
-	kIOMapAnywhere              = 0x00000001,
+	kIOMapAnywhere                = 0x00000001,
 
-	kIOMapCacheMask             = 0x00000f00,
-	kIOMapCacheShift            = 8,
-	kIOMapDefaultCache          = kIODefaultCache       << kIOMapCacheShift,
-	kIOMapInhibitCache          = kIOInhibitCache       << kIOMapCacheShift,
-	kIOMapWriteThruCache        = kIOWriteThruCache     << kIOMapCacheShift,
-	kIOMapCopybackCache         = kIOCopybackCache      << kIOMapCacheShift,
-	kIOMapWriteCombineCache     = kIOWriteCombineCache  << kIOMapCacheShift,
-	kIOMapCopybackInnerCache    = kIOCopybackInnerCache << kIOMapCacheShift,
-	kIOMapPostedWrite           = kIOPostedWrite        << kIOMapCacheShift,
-	kIOMapRealTimeCache         = kIORealTimeCache      << kIOMapCacheShift,
-	kIOMapPostedReordered       = kIOPostedReordered    << kIOMapCacheShift,
-
-	kIOMapUserOptionsMask       = 0x00000fff,
-
-	kIOMapReadOnly              = 0x00001000,
-
-	kIOMapStatic                = 0x01000000,
-	kIOMapReference             = 0x02000000,
-	kIOMapUnique                = 0x04000000,
-	kIOMapPrefault              = 0x10000000,
-	kIOMapOverwrite     = 0x20000000
+	kIOMapCacheMask               = 0x00000f00,
+	kIOMapCacheShift              = 8,
+	kIOMapDefaultCache            = kIODefaultCache            << kIOMapCacheShift,
+	kIOMapInhibitCache            = kIOInhibitCache            << kIOMapCacheShift,
+	kIOMapWriteThruCache          = kIOWriteThruCache          << kIOMapCacheShift,
+	kIOMapCopybackCache           = kIOCopybackCache           << kIOMapCacheShift,
+	kIOMapWriteCombineCache       = kIOWriteCombineCache       << kIOMapCacheShift,
+	kIOMapCopybackInnerCache      = kIOCopybackInnerCache      << kIOMapCacheShift,
+	kIOMapPostedWrite             = kIOPostedWrite             << kIOMapCacheShift,
+	kIOMapRealTimeCache           = kIORealTimeCache           << kIOMapCacheShift,
+	kIOMapPostedReordered         = kIOPostedReordered         << kIOMapCacheShift,
+	kIOMapPostedCombinedReordered = kIOPostedCombinedReordered << kIOMapCacheShift,
+
+	kIOMapUserOptionsMask         = 0x00000fff,
+
+	kIOMapReadOnly                = 0x00001000,
+
+	kIOMapStatic                  = 0x01000000,
+	kIOMapReference               = 0x02000000,
+	kIOMapUnique                  = 0x04000000,
+	kIOMapPrefault                = 0x10000000,
+	kIOMapOverwrite               = 0x20000000
 };
 
 /*! @enum Scale Factors
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/IOUserClient.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/IOUserClient.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/IOUserClient.h	2020-03-05 01:39:43.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/IOUserClient.h	2020-06-13 21:00:09.000000000 -0400
@@ -1,4 +1,4 @@
-/* iig(DriverKit-73.100.4) generated from IOUserClient.iig */
+/* iig(DriverKit-103.0.0.0.1) generated from IOUserClient.iig */
 
 /* IOUserClient.iig:1-154 */
 /*
@@ -368,6 +368,12 @@
     static kern_return_t\
     AsyncCompletion_Invoke(const IORPC rpc,\
         OSMetaClassBase * target,\
+        AsyncCompletion_Handler func,\
+        const OSMetaClass * targetActionClass);\
+\
+    static kern_return_t\
+    AsyncCompletion_Invoke(const IORPC rpc,\
+        OSMetaClassBase * target,\
         AsyncCompletion_Handler func);\
 \
     typedef kern_return_t (*CopyClientMemoryForType_Handler)(OSMetaClassBase * target, IOUserClient_CopyClientMemoryForType_Args);\
@@ -465,6 +471,82 @@
 };
 
 
+#define OSAction_IOUserClient_KernelCompletion_Methods \
+\
+public:\
+\
+    virtual kern_return_t\
+    Dispatch(const IORPC rpc) APPLE_KEXT_OVERRIDE;\
+\
+    static kern_return_t\
+    _Dispatch(OSAction_IOUserClient_KernelCompletion * self, const IORPC rpc);\
+\
+\
+protected:\
+    /* _Impl methods */\
+\
+\
+public:\
+    /* _Invoke methods */\
+\
+
+
+#define OSAction_IOUserClient_KernelCompletion_KernelMethods \
+\
+protected:\
+    /* _Impl methods */\
+\
+
+
+#define OSAction_IOUserClient_KernelCompletion_VirtualMethods \
+\
+public:\
+\
+
+
+
+extern OSMetaClass          * gOSAction_IOUserClient_KernelCompletionMetaClass;
+extern const OSClassLoadInformation OSAction_IOUserClient_KernelCompletion_Class;
+
+class OSAction_IOUserClient_KernelCompletionMetaClass : public OSMetaClass
+{
+public:
+    virtual kern_return_t
+    New(OSObject * instance) override;
+    virtual kern_return_t
+    Dispatch(const IORPC rpc) override;
+};
+
+
+class OSAction_IOUserClient_KernelCompletionInterface : public OSInterface
+{
+public:
+};
+
+struct OSAction_IOUserClient_KernelCompletion_IVars;
+struct OSAction_IOUserClient_KernelCompletion_LocalIVars;
+
+class OSAction_IOUserClient_KernelCompletion : public OSAction, public OSAction_IOUserClient_KernelCompletionInterface
+{
+
+    friend class OSAction_IOUserClient_KernelCompletionMetaClass;
+
+public:
+    union
+    {
+        OSAction_IOUserClient_KernelCompletion_IVars * ivars;
+        OSAction_IOUserClient_KernelCompletion_LocalIVars * lvars;
+    };
+    virtual const OSMetaClass *
+    getMetaClass() const APPLE_KEXT_OVERRIDE { return OSTypeID(OSAction_IOUserClient_KernelCompletion); };
+
+    using super = OSAction;
+
+    OSAction_IOUserClient_KernelCompletion_Methods
+
+    OSAction_IOUserClient_KernelCompletion_VirtualMethods
+};
+
 #endif /* !__DOCUMENTATION__ */
 
 /* IOUserClient.iig:270- */
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/IOUserServer.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/IOUserServer.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/IOUserServer.h	2020-03-05 01:39:43.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/IOUserServer.h	2020-06-13 21:16:55.000000000 -0400
@@ -1,4 +1,4 @@
-/* iig(DriverKit-73.100.4) generated from IOUserServer.iig */
+/* iig(DriverKit-103.0.0.0.1) generated from IOUserServer.iig */
 
 /* IOUserServer.iig:1-36 */
 /*
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/OSAction.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/OSAction.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/OSAction.h	2020-03-05 01:39:43.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/OSAction.h	2020-06-13 21:00:09.000000000 -0400
@@ -1,6 +1,6 @@
-/* iig(DriverKit-73.100.4) generated from OSAction.iig */
+/* iig(DriverKit-103.0.0.0.1) generated from OSAction.iig */
 
-/* OSAction.iig:1-37 */
+/* OSAction.iig:1-38 */
 /*
  * Copyright (c) 2019-2019 Apple Inc. All rights reserved.
  *
@@ -37,8 +37,9 @@
 typedef void (^OSActionCancelHandler)(void);
 typedef void (^OSActionAbortedHandler)(void);
 struct OSActionWaitToken;
+class OSString;
 
-/* source class OSAction OSAction.iig:38-160 */
+/* source class OSAction OSAction.iig:39-170 */
 
 #if __DOCUMENTATION__
 #define KERNEL IIG_KERNEL
@@ -90,6 +91,15 @@
 		uint64_t        msgid,
 		size_t          referenceSize,
 		OSAction     ** action) LOCAL;
+
+     static kern_return_t
+     CreateWithTypeName(
+          OSObject      * target,
+          uint64_t        targetmsgid,
+          uint64_t        msgid,
+          size_t          referenceSize,
+          OSString      * typeName,
+          OSAction     ** action) LOCAL;
 #endif
 
 	virtual void
@@ -171,9 +181,10 @@
 #undef KERNEL
 #else /* __DOCUMENTATION__ */
 
-/* generated class OSAction OSAction.iig:38-160 */
+/* generated class OSAction OSAction.iig:39-170 */
 
 #define OSAction_Create_ID            0xaa1fc3ce85ce5497ULL
+#define OSAction_CreateWithTypeName_ID            0xa0c5b3ed5a8ea283ULL
 #define OSAction_Aborted_ID            0xbfb95094c657d68fULL
 
 #define OSAction_Create_Args \
@@ -183,6 +194,14 @@
         size_t referenceSize, \
         OSAction ** action
 
+#define OSAction_CreateWithTypeName_Args \
+        OSObject * target, \
+        uint64_t targetmsgid, \
+        uint64_t msgid, \
+        size_t referenceSize, \
+        OSString * typeName, \
+        OSAction ** action
+
 #define OSAction_Aborted_Args \
 
 
@@ -204,6 +223,15 @@
         size_t referenceSize,\
         OSAction ** action);\
 \
+    static kern_return_t\
+    CreateWithTypeName(\
+        OSObject * target,\
+        uint64_t targetmsgid,\
+        uint64_t msgid,\
+        size_t referenceSize,\
+        OSString * typeName,\
+        OSAction ** action);\
+\
     void *\
     GetReference(\
 );\
@@ -241,6 +269,9 @@
     static kern_return_t\
     Create_Call(OSAction_Create_Args);\
 \
+    static kern_return_t\
+    CreateWithTypeName_Call(OSAction_CreateWithTypeName_Args);\
+\
     void\
     Aborted_Impl(OSAction_Aborted_Args);\
 \
@@ -253,6 +284,11 @@
     Create_Invoke(const IORPC rpc,\
         Create_Handler func);\
 \
+    typedef kern_return_t (*CreateWithTypeName_Handler)(OSAction_CreateWithTypeName_Args);\
+    static kern_return_t\
+    CreateWithTypeName_Invoke(const IORPC rpc,\
+        CreateWithTypeName_Handler func);\
+\
     typedef void (*Aborted_Handler)(OSMetaClassBase * targetOSAction_Aborted_Args);\
     static kern_return_t\
     Aborted_Invoke(const IORPC rpc,\
@@ -269,6 +305,9 @@
     static kern_return_t\
     Create_Impl(OSAction_Create_Args);\
 \
+    static kern_return_t\
+    CreateWithTypeName_Impl(OSAction_CreateWithTypeName_Args);\
+\
 
 
 #define OSAction_VirtualMethods \
@@ -326,6 +365,6 @@
 
 #endif /* !__DOCUMENTATION__ */
 
-/* OSAction.iig:162- */
+/* OSAction.iig:172- */
 
 #endif /* ! _IOKIT_OSACTION_H */
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/OSAction.iig /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/OSAction.iig
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/OSAction.iig	2020-03-05 01:25:17.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/OSAction.iig	2020-06-13 20:59:28.000000000 -0400
@@ -34,6 +34,7 @@
 typedef void (^OSActionCancelHandler)(void);
 typedef void (^OSActionAbortedHandler)(void);
 struct OSActionWaitToken;
+class OSString;
 
 /*!
  * @class OSAction
@@ -82,6 +83,15 @@
 		uint64_t        msgid,
 		size_t          referenceSize,
 		OSAction     ** action) LOCAL;
+
+     static kern_return_t
+     CreateWithTypeName(
+          OSObject      * target,
+          uint64_t        targetmsgid,
+          uint64_t        msgid,
+          size_t          referenceSize,
+          OSString      * typeName,
+          OSAction     ** action) LOCAL;
 #endif
 
 	virtual void
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/OSArray.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/OSArray.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/OSArray.h	2020-02-29 04:36:48.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/OSArray.h	2020-06-06 07:23:11.000000000 -0400
@@ -1,4 +1,4 @@
-/* iig(DriverKit-73.100.4) generated from OSArray.iig */
+/* iig(DriverKit-103.0.0.0.1) generated from OSArray.iig */
 
 /* OSArray.iig:1-36 */
 /*
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/OSBoolean.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/OSBoolean.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/OSBoolean.h	2020-02-29 04:36:48.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/OSBoolean.h	2020-06-06 07:23:11.000000000 -0400
@@ -1,4 +1,4 @@
-/* iig(DriverKit-73.100.4) generated from OSBoolean.iig */
+/* iig(DriverKit-103.0.0.0.1) generated from OSBoolean.iig */
 
 /* OSBoolean.iig:1-64 */
 /*
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/OSCollection.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/OSCollection.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/OSCollection.h	2020-02-29 04:37:09.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/OSCollection.h	2020-06-06 07:23:11.000000000 -0400
@@ -1,4 +1,4 @@
-/* iig(DriverKit-73.100.4) generated from OSCollection.iig */
+/* iig(DriverKit-103.0.0.0.1) generated from OSCollection.iig */
 
 /* OSCollection.iig:1-42 */
 /*
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/OSContainer.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/OSContainer.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/OSContainer.h	2020-02-29 04:36:48.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/OSContainer.h	2020-06-06 07:22:27.000000000 -0400
@@ -1,4 +1,4 @@
-/* iig(DriverKit-73.100.4) generated from OSContainer.iig */
+/* iig(DriverKit-103.0.0.0.1) generated from OSContainer.iig */
 
 /* OSContainer.iig:1-37 */
 /*
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/OSData.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/OSData.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/OSData.h	2020-02-29 04:37:09.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/OSData.h	2020-06-06 07:23:11.000000000 -0400
@@ -1,4 +1,4 @@
-/* iig(DriverKit-73.100.4) generated from OSData.iig */
+/* iig(DriverKit-103.0.0.0.1) generated from OSData.iig */
 
 /* OSData.iig:1-37 */
 /*
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/OSDictionary.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/OSDictionary.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/OSDictionary.h	2020-02-29 04:36:48.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/OSDictionary.h	2020-06-06 07:23:11.000000000 -0400
@@ -1,4 +1,4 @@
-/* iig(DriverKit-73.100.4) generated from OSDictionary.iig */
+/* iig(DriverKit-103.0.0.0.1) generated from OSDictionary.iig */
 
 /* OSDictionary.iig:1-42 */
 /*
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/OSNumber.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/OSNumber.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/OSNumber.h	2020-02-29 04:36:48.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/OSNumber.h	2020-06-06 07:23:11.000000000 -0400
@@ -1,4 +1,4 @@
-/* iig(DriverKit-73.100.4) generated from OSNumber.iig */
+/* iig(DriverKit-103.0.0.0.1) generated from OSNumber.iig */
 
 /* OSNumber.iig:1-36 */
 /*
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/OSObject.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/OSObject.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/OSObject.h	2020-03-05 01:39:43.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/OSObject.h	2020-06-13 21:00:09.000000000 -0400
@@ -1,4 +1,4 @@
-/* iig(DriverKit-73.100.4) generated from OSObject.iig */
+/* iig(DriverKit-103.0.0.0.1) generated from OSObject.iig */
 
 /* OSObject.iig:1-145 */
 /*
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/OSSerialization.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/OSSerialization.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/OSSerialization.h	2020-02-29 04:37:09.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/OSSerialization.h	2020-06-06 07:22:27.000000000 -0400
@@ -1,4 +1,4 @@
-/* iig(DriverKit-73.100.4) generated from OSSerialization.iig */
+/* iig(DriverKit-103.0.0.0.1) generated from OSSerialization.iig */
 
 /* OSSerialization.iig:1-38 */
 /*
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/OSString.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/OSString.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/OSString.h	2020-02-29 04:37:09.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DriverKit.framework/Headers/OSString.h	2020-06-06 07:22:27.000000000 -0400
@@ -1,4 +1,4 @@
-/* iig(DriverKit-73.100.4) generated from OSString.iig */
+/* iig(DriverKit-103.0.0.0.1) generated from OSString.iig */
 
 /* OSString.iig:1-40 */
 /*

```