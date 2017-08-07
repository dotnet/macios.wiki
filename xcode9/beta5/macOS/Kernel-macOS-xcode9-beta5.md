#Kernel.framework

``` diff
diff -ruN /Applications/Xcode9-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/IOKit/IOKitDebug.h /Applications/Xcode9-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/IOKit/IOKitDebug.h
--- /Applications/Xcode9-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/IOKit/IOKitDebug.h	2017-07-17 19:58:58.000000000 -0400
+++ /Applications/Xcode9-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/IOKit/IOKitDebug.h	2017-08-01 21:12:47.000000000 -0400
@@ -91,6 +91,29 @@
 };
 
 enum {
+	kIOKitDebugUserOptions = 0
+                           | kIOLogAttach
+                           | kIOLogProbe
+                           | kIOLogStart
+                           | kIOLogRegister
+                           | kIOLogMatch
+                           | kIOLogConfig
+                           | kIOLogYield
+                           | kIOLogPower
+                           | kIOLogMapping
+                           | kIOLogCatalogue
+                           | kIOLogTracePower
+                           | kIOLogDebugPower
+                           | kOSLogRegistryMods
+                           | kIOLogPMRootDomain
+                           | kOSRegistryModsMode
+                           | kIOLogHibernate
+                           | kIOSleepWakeWdogOff
+                           | kIOKextSpinDump
+                           | kIOWaitQuietPanics
+};
+
+enum {
 	kIOTraceInterrupts		= 		0x00000001ULL,	// Trace primary interrupts
 	kIOTraceWorkLoops		=		0x00000002ULL,	// Trace workloop activity
 	kIOTraceEventSources	=		0x00000004ULL,	// Trace non-passive event sources
@@ -143,7 +166,9 @@
     size_t    size;
     uint64_t  value;
     uint32_t  options;
-    uint32_t  reserved[3];
+    uint32_t  tag;
+    uint32_t  zsize;
+    uint32_t  reserved[8];
 };
 typedef struct IOKitDiagnosticsParameters IOKitDiagnosticsParameters;
 
@@ -166,72 +191,6 @@
 #define kIOWireTrackingName	"IOWire"
 #define kIOMapTrackingName	"IOMap"
 
-#if KERNEL && IOTRACKING
-
-struct IOTrackingQueue;
-struct IOTrackingCallSite;
-
-struct IOTracking
-{
-    queue_chain_t        link;
-    IOTrackingCallSite * site;
-#if !defined(__LP64__)
-    uint32_t             flags;
-#endif
-};
-
-struct IOTrackingAddress
-{
-    IOTracking    tracking;
-    uintptr_t     address;
-    size_t        size;
-#if defined(__LP64__)
-    uint32_t      flags;
-#endif
-};
-
-struct IOTrackingUser
-{
-    queue_chain_t link;
-    pid_t         btPID;
-    uint8_t       user32;
-    uint8_t       userCount;
-    uintptr_t     bt[kIOTrackingCallSiteBTs];
-    uintptr_t     btUser[kIOTrackingCallSiteBTs];
-};
-
-enum
-{
-    kIOTrackingQueueTypeDefaultOn = 0x00000001,
-    kIOTrackingQueueTypeAlloc     = 0x00000002,
-    kIOTrackingQueueTypeMap       = 0x00000004,
-    kIOTrackingQueueTypeUser      = 0x00000008,
-};
-
-
-void              IOTrackingInit(void);
-IOTrackingQueue * IOTrackingQueueAlloc(const char * name, uintptr_t btEntry,
-					size_t allocSize, size_t minCaptureSize,
-					uint32_t type, uint32_t numSiteQs);
-void              IOTrackingQueueFree(IOTrackingQueue * head);
-void              IOTrackingAdd(IOTrackingQueue * head, IOTracking * mem, size_t size, bool address);
-void              IOTrackingRemove(IOTrackingQueue * head, IOTracking * mem, size_t size);
-void              IOTrackingAddUser(IOTrackingQueue * queue, IOTrackingUser * mem, vm_size_t size);
-void              IOTrackingRemoveUser(IOTrackingQueue * head, IOTrackingUser * tracking);
-
-void              IOTrackingAlloc(IOTrackingQueue * head, uintptr_t address, size_t size);
-void              IOTrackingFree(IOTrackingQueue * head, uintptr_t address, size_t size);
-void              IOTrackingReset(IOTrackingQueue * head);
-void              IOTrackingAccumSize(IOTrackingQueue * head, IOTracking * mem, size_t size);
-kern_return_t     IOTrackingDebug(uint32_t selector, uint32_t options,
-				  const char * names, size_t namesLen, 
-				  size_t size, OSObject ** result);
-
-extern IOTrackingQueue * gIOMallocTracking;
-extern IOTrackingQueue * gIOWireTracking;
-extern IOTrackingQueue * gIOMapTracking;
-
-#endif /* KERNEL && IOTRACKING */
 
 enum
 {
diff -ruN /Applications/Xcode9-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/IOKit/graphics/IOFramebuffer.h /Applications/Xcode9-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/IOKit/graphics/IOFramebuffer.h
--- /Applications/Xcode9-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/IOKit/graphics/IOFramebuffer.h	2017-07-13 23:24:32.000000000 -0400
+++ /Applications/Xcode9-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/IOKit/graphics/IOFramebuffer.h	2017-08-01 21:23:24.000000000 -0400
@@ -976,6 +976,9 @@
     IONotifier * addFramebufferNotificationWithOptions(IOFramebufferNotificationHandler handler,
                                                        OSObject * target, void * ref,
                                                        IOSelect groupID, IOIndex groupPriority, IOSelect events);
+
+    void resetLimitState(void);
+    void sendLimitState(const uint32_t line);
 };
 
 #endif /* ! _IOKIT_IOFRAMEBUFFER_H */
diff -ruN /Applications/Xcode9-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/IOKit/graphics/IOGraphicsTypes.h /Applications/Xcode9-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/IOKit/graphics/IOGraphicsTypes.h
--- /Applications/Xcode9-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/IOKit/graphics/IOGraphicsTypes.h	2017-07-13 23:24:32.000000000 -0400
+++ /Applications/Xcode9-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/IOKit/graphics/IOGraphicsTypes.h	2017-08-01 21:23:24.000000000 -0400
@@ -31,7 +31,7 @@
 extern "C" {
 #endif
 
-#define IOGRAPHICSTYPES_REV     55
+#define IOGRAPHICSTYPES_REV     56
 
 typedef SInt32  IOIndex;
 typedef UInt32  IOSelect;
@@ -279,6 +279,7 @@
     kIOFBVariableRefreshRate            = 'vrr?',
 
     kIOFBLimitHDCPAttribute             = 'hdcp',
+    kIOFBLimitHDCPStateAttribute        = 'sHDC',
 
     kIOFBStop                           = 'stop',
 
@@ -287,6 +288,13 @@
     kIOFBBlueGammaScaleAttribute        = 'gslb',    // as of IOGRAPHICSTYPES_REV 54
 };
 
+enum {
+    kIOFBHDCPLimit_AllowAll             = 0,
+    kIOFBHDCPLimit_NoHDCP1x             = 1 << 0,
+    kIOFBHDCPLimit_NoHDCP20Type0        = 1 << 1,
+    kIOFBHDCPLimit_NoHDCP20Type1        = 1 << 2,   // Default case
+};
+
 // <rdar://problem/29184178> IOGraphics: Implement display state attribute for deteriming display state post wake
 // kIOFBDisplayState
 enum {
diff -ruN /Applications/Xcode9-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/IOKit/pci/IOPCIBridge.h /Applications/Xcode9-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/IOKit/pci/IOPCIBridge.h
--- /Applications/Xcode9-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/IOKit/pci/IOPCIBridge.h	2017-07-13 23:22:09.000000000 -0400
+++ /Applications/Xcode9-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/IOKit/pci/IOPCIBridge.h	2017-08-01 21:21:21.000000000 -0400
@@ -93,8 +93,6 @@
 	void updateWakeReason(IOPCIDevice * device);
 
 protected:
-    static void nvLocation( IORegistryEntry * entry,
-                            UInt8 * busNum, UInt8 * deviceNum, UInt8 * functionNum );
 #if !defined(__LP64__) || defined(__x86_64__)
     static SInt32 compareAddressCell( UInt32 cellCount, UInt32 cleft[], UInt32 cright[] );
 #else
diff -ruN /Applications/Xcode9-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/IOKit/storage/IOGUIDPartitionScheme.h /Applications/Xcode9-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/IOKit/storage/IOGUIDPartitionScheme.h
--- /Applications/Xcode9-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/IOKit/storage/IOGUIDPartitionScheme.h	2017-07-13 23:22:14.000000000 -0400
+++ /Applications/Xcode9-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/IOKit/storage/IOGUIDPartitionScheme.h	2017-08-01 21:21:16.000000000 -0400
@@ -89,6 +89,26 @@
 
 #define GPT_ENT_ATTR_PLATFORM 0x00000001
 
+/*!
+ * @defined kIOGUIDPartitionSchemeUUIDKey
+ * @abstract
+ * A property of IOGUIDPartitionSchemeGUID objects
+ * @discussion
+ * The kIOGUIDPartitionSchemeUUIDKey property has an OSString value and contains
+ * a persistent GUID for the disk define in GPT header
+ */
+#define kIOGUIDPartitionSchemeUUIDKey	"UUID"
+
+/*!
+ * @defined kIOMediaGPTPartitionAttributesKey
+ * @abstrat
+ * A property of IOMedia objects for GPT partitions
+ * @discussion
+ * The kIOMediaGPTPartitionAttributesKey property has an OSNumber value of 64bit
+ * GPT partition attributes
+ */
+#define kIOMediaGPTPartitionAttributesKey "GPT Attributes"
+
 #pragma pack(pop)                        /* (reset to default struct packing) */
 
 #ifdef KERNEL
diff -ruN /Applications/Xcode9-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/IOKit/usb/IOUSBHostFamily.h /Applications/Xcode9-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/IOKit/usb/IOUSBHostFamily.h
--- /Applications/Xcode9-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/IOKit/usb/IOUSBHostFamily.h	2017-07-13 23:29:12.000000000 -0400
+++ /Applications/Xcode9-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/IOKit/usb/IOUSBHostFamily.h	2017-08-01 21:29:38.000000000 -0400
@@ -408,7 +408,7 @@
 #define kUSBHostDescriptorOverrideProductStringIndex            "UsbDescriptorOverrideProductStringIndex"
 #define kUSBHostDescriptorOverrideSerialNumberStringIndex       "UsbDescriptorOverrideSerialNumberStringIndex"
 #define kUSBHostDevicePropertyDeviceECID                        "kUSBDeviceECID"
-#define kUSBHostDevicePropertyDisableLPM                        "kUSBHostDeviceDisableLPM"
+#define kUSBHostDevicePropertyEnableLPM                         "kUSBHostDeviceEnableLPM"
 #define kUSBHostDevicePropertyDisablePortLPM                    "kUSBHostDeviceDisablePortLPM"         // Disable port initiated LPM for this device
 
 #define kUSBHostBillboardDevicePropertyNumberOfAlternateModes   "bNumberOfAlternateModes"
diff -ruN /Applications/Xcode9-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/kern/cs_blobs.h /Applications/Xcode9-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/kern/cs_blobs.h
--- /Applications/Xcode9-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/kern/cs_blobs.h	2017-07-17 19:58:48.000000000 -0400
+++ /Applications/Xcode9-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/kern/cs_blobs.h	2017-08-01 21:12:45.000000000 -0400
@@ -118,8 +118,14 @@
 
 	CS_CDHASH_LEN = 20,						/* always - larger hashes are truncated */
 	CS_HASH_MAX_SIZE = 48, /* max size of the hash we'll support */
-};
 
+/*
+ * Currently only to support Legacy VPN plugins,
+ * but intended to replace all the various platform code, dev code etc. bits.
+ */
+	CS_SIGNER_TYPE_UNKNOWN = 0,
+	CS_SIGNER_TYPE_LEGACYVPN = 5,
+};
 
 #define KERNEL_HAVE_CS_CODEDIRECTORY 1
 #define KERNEL_CS_CODEDIRECTORY_HAVE_PLATFORM 1
diff -ruN /Applications/Xcode9-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/kern/monotonic.h /Applications/Xcode9-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/kern/monotonic.h
--- /Applications/Xcode9-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/kern/monotonic.h	2017-07-17 19:58:49.000000000 -0400
+++ /Applications/Xcode9-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/kern/monotonic.h	2017-08-01 21:12:46.000000000 -0400
@@ -4,7 +4,6 @@
 #include <stdbool.h>
 #include <stdint.h>
 
-extern bool mt_task_thread_counting;
 extern bool mt_debug;
 extern _Atomic uint64_t mt_pmis;
 extern _Atomic uint64_t mt_retrograde;
diff -ruN /Applications/Xcode9-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/kern/thread_group.h /Applications/Xcode9-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/kern/thread_group.h
--- /Applications/Xcode9-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/kern/thread_group.h	2017-07-17 19:58:57.000000000 -0400
+++ /Applications/Xcode9-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/kern/thread_group.h	2017-08-01 21:12:50.000000000 -0400
@@ -45,8 +45,8 @@
 #include <kern/queue.h>
 #include <machine/machine_routines.h>
 
-#define THREAD_GROUP_MAX 	(CONFIG_TASK_MAX + 10)
-#define	THREAD_GROUP_MAXNAME	(16)
+#define THREAD_GROUP_MAX                (CONFIG_TASK_MAX + 10)
+#define THREAD_GROUP_MAXNAME            (16)
 
 #define	THREAD_GROUP_SYSTEM	0	// kernel (-VM) + launchd
 #define	THREAD_GROUP_BACKGROUND	1	// background daemons
@@ -55,30 +55,38 @@
 
 #define THREAD_GROUP_INVALID	UINT64_MAX
 
-void		thread_group_init(void);
-void		thread_group_resync(boolean_t create);
-thread_group_t	thread_group_create_and_retain(void);
-void		thread_group_init_thread(thread_t t, task_t task);
-void		thread_group_set_name(thread_group_t tg, const char *name);
-thread_group_t	thread_group_find_by_name_and_retain(char *name);
-thread_group_t	thread_group_find_by_id_and_retain(uint64_t id);
-thread_group_t	thread_group_retain(thread_group_t tg);
-void		thread_group_release(thread_group_t tg);
-thread_group_t	thread_group_get(thread_t t);
+/* Thread group flags */
+#define THREAD_GROUP_FLAGS_EFFICIENT    0x1
+#define THREAD_GROUP_FLAGS_UI_APP       0x2
+#define THREAD_GROUP_FLAGS_VALID        (THREAD_GROUP_FLAGS_EFFICIENT | THREAD_GROUP_FLAGS_UI_APP)
+
+void            thread_group_init(void);
+void            thread_group_resync(boolean_t create);
+thread_group_t  thread_group_create_and_retain(void);
+void            thread_group_init_thread(thread_t t, task_t task);
+void            thread_group_set_name(thread_group_t tg, const char *name);
+void            thread_group_flags_update_lock(void);
+void            thread_group_flags_update_unlock(void);
+void            thread_group_set_flags(thread_group_t tg, uint64_t flags);
+void            thread_group_clear_flags(thread_group_t tg, uint64_t flags);
+void            thread_group_set_flags_locked(thread_group_t tg, uint64_t flags);
+void            thread_group_clear_flags_locked(thread_group_t tg, uint64_t flags);
+thread_group_t  thread_group_find_by_name_and_retain(char *name);
+thread_group_t  thread_group_find_by_id_and_retain(uint64_t id);
+thread_group_t  thread_group_retain(thread_group_t tg);
+void            thread_group_release(thread_group_t tg);
+thread_group_t  thread_group_get(thread_t t);
 thread_group_t  thread_group_get_home_group(thread_t t);
-void		thread_group_set_bank(thread_t t, thread_group_t tg);
-void		thread_group_set_work_interval(thread_t t, thread_group_t tg);
-uint64_t	thread_group_get_id(thread_group_t tg);
-uint32_t	thread_group_count(void);
-#if DEBUG || DEVELOPMENT
-const char*	thread_group_get_name(thread_group_t tg);
-#endif
-void 		*thread_group_get_machine_data(thread_group_t tg);
-uint32_t	thread_group_machine_data_size(void);
-cluster_type_t	thread_group_recommendation(thread_group_t tg);
+void            thread_group_set_bank(thread_t t, thread_group_t tg);
+void            thread_group_set_work_interval(thread_t t, thread_group_t tg);
+uint64_t        thread_group_get_id(thread_group_t tg);
+uint32_t        thread_group_count(void);
+const char *    thread_group_get_name(thread_group_t tg);
+void *          thread_group_get_machine_data(thread_group_t tg);
+uint32_t        thread_group_machine_data_size(void);
+cluster_type_t  thread_group_recommendation(thread_group_t tg);
 
 typedef         void (*thread_group_iterate_fn_t)(void*, int, thread_group_t);
-
 kern_return_t	thread_group_iterate_stackshot(thread_group_iterate_fn_t callout, void *arg);
 
 
diff -ruN /Applications/Xcode9-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/sys/attr.h /Applications/Xcode9-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/sys/attr.h
--- /Applications/Xcode9-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/sys/attr.h	2017-07-17 19:59:49.000000000 -0400
+++ /Applications/Xcode9-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/sys/attr.h	2017-08-01 21:13:37.000000000 -0400
@@ -314,6 +314,8 @@
  *
  * VOL_CAP_INT_CLONE: When set, the volume supports clones.
  *
+ * VOL_CAP_INT_SNAPSHOT: When set, the volume supports snapshots.
+ *
  * VOL_CAP_INT_RENAME_SWAP: When set, the volume supports swapping
  * file system objects.
  *
@@ -337,6 +339,7 @@
 #define VOL_CAP_INT_NAMEDSTREAMS		0x00002000
 #define VOL_CAP_INT_EXTENDED_ATTR		0x00004000
 #define VOL_CAP_INT_CLONE			0x00010000
+#define VOL_CAP_INT_SNAPSHOT			0x00020000
 #define VOL_CAP_INT_RENAME_SWAP			0x00040000
 #define VOL_CAP_INT_RENAME_EXCL			0x00080000
 
diff -ruN /Applications/Xcode9-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/sys/kdebug.h /Applications/Xcode9-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/sys/kdebug.h
--- /Applications/Xcode9-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/sys/kdebug.h	2017-07-17 19:59:51.000000000 -0400
+++ /Applications/Xcode9-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/sys/kdebug.h	2017-08-01 21:13:39.000000000 -0400
@@ -35,6 +35,7 @@
 
 #include <sys/appleapiopts.h>
 #include <sys/cdefs.h>
+
 __BEGIN_DECLS
 
 #ifdef __APPLE_API_UNSTABLE
@@ -276,11 +277,12 @@
 #define MACH_IPC_KMSG_LINK			0xb	/* link a kernel kmsg pointer to user mach_msg_header_t */
 
 /* Codes for thread groups (DBG_MACH_THREAD_GROUP) */
-#define MACH_THREAD_GROUP_NEW			0x0
-#define MACH_THREAD_GROUP_FREE			0x1
-#define MACH_THREAD_GROUP_SET			0x2
-#define MACH_THREAD_GROUP_NAME			0x3
-#define MACH_THREAD_GROUP_NAME_FREE		0x4
+#define MACH_THREAD_GROUP_NEW           0x0
+#define MACH_THREAD_GROUP_FREE          0x1
+#define MACH_THREAD_GROUP_SET           0x2
+#define MACH_THREAD_GROUP_NAME          0x3
+#define MACH_THREAD_GROUP_NAME_FREE     0x4
+#define MACH_THREAD_GROUP_FLAGS         0x5
 
 /* Codes for coalitions (DBG_MACH_COALITION) */
 #define	MACH_COALITION_NEW                      0x0
@@ -585,7 +587,9 @@
 /* Sub-class codes for CoreGraphics (DBG_CG) are defined in its component. */
 
 /* The Kernel Debug Sub Classes for DBG_MONOTONIC */
-#define DBG_MT_CPU 1
+#define DBG_MT_INSTRS_CYCLES 1
+#define DBG_MT_TMPTH 0xfe
+#define DBG_MT_TMPCPU 0xff
 
 /* The Kernel Debug Sub Classes for DBG_MISC */
 #define DBG_EVENT	0x10
diff -ruN /Applications/Xcode9-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/sys/kdebugevents.h /Applications/Xcode9-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/sys/kdebugevents.h
--- /Applications/Xcode9-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/sys/kdebugevents.h	2017-07-17 19:59:56.000000000 -0400
+++ /Applications/Xcode9-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/sys/kdebugevents.h	2017-08-01 21:13:45.000000000 -0400
@@ -383,6 +383,7 @@
         {0x1a60008, "THREAD_GROUP_SET"},
         {0x1a6000c, "THREAD_GROUP_NAME"},
         {0x1a60010, "THREAD_GROUP_NAME_FREE"},
+        {0x1a60014, "THREAD_GROUP_FLAGS"},
         {0x1a70000, "COALITION_NEW"},
         {0x1a70004, "COALITION_FREE"},
         {0x1a70008, "COALITION_ADOPT"},
@@ -1799,130 +1800,10 @@
         {0xa008000, "P_CS_SYNC_DISK"},
         {0xa008004, "P_CS_WaitForBuffer"},
         {0xa008008, "P_CS_NoBuffer"},
-        {0xb000000, "AFP_asp_tcp_usr_send"},
-        {0xb000004, "AFP_asp_tcp_usr_send_after_Request"},
-        {0xb000008, "AFP_asp_tcp_usr_send_after_FindDSIReq"},
-        {0xb00000c, "AFP_asp_tcp_usr_send_after_Reply"},
-        {0xb000010, "AFP_asp_tcp_slowtimo"},
-        {0xb000014, "AFP_asp_tcp_usr_control"},
-        {0xb000018, "AFP_asp_tcp_fasttimo"},
-        {0xb000020, "AFP_Send"},
-        {0xb000024, "AFP_Send_before_sosend"},
-        {0xb000028, "AFP_Send_after_sosend"},
-        {0xb00002c, "AFP_Send_before_write"},
-        {0xb000030, "AFP_Send_after_write"},
-        {0xb000040, "AFP_Reply"},
-        {0xb000044, "AFP_Reply_rcvdAlready"},
-        {0xb000048, "AFP_Reply_before_RcvLock"},
-        {0xb00004c, "AFP_Reply_fail_RcvLock"},
-        {0xb000050, "AFP_Reply_before_ReadDSIHdr"},
-        {0xb000054, "AFP_Reply_after_ReadDSIHdr"},
-        {0xb000058, "AFP_Reply_fail_ReadDSIHdr"},
-        {0xb00005c, "AFP_Reply_after_FindDSIReqInfo"},
-        {0xb000060, "AFP_Reply_SetAFPCmd"},
-        {0xb000064, "AFP_Reply_before_ReadDSIPacket"},
-        {0xb000068, "AFP_Reply_setRcvdReplyLen"},
-        {0xb000070, "AFP_SendReply"},
-        {0xb000080, "AFP_CreateDSIHeader"},
-        {0xb000084, "AFP_CreateDSIHeader_after_GetReqID"},
-        {0xb000090, "AFP_Request"},
-        {0xb0000a0, "AFP_ReceiveLock"},
-        {0xb0000b0, "AFP_ReceiveWakeUp"},
-        {0xb0000c0, "AFP_ReceiveUnLock"},
-        {0xb0000e0, "AFP_SendLock"},
-        {0xb0000e4, "AFP_SendUnLock"},
-        {0xb0000f0, "AFP_SendQueueLock"},
-        {0xb000100, "AFP_SendQueueUnLock"},
-        {0xb000110, "AFP_ReadDSIHeader"},
-        {0xb000120, "AFP_Receive"},
-        {0xb000124, "AFP_Receive_before_sorcv"},
-        {0xb000128, "AFP_Receive_after_sorcv"},
-        {0xb000130, "AFP_ReadDSIPacket"},
-        {0xb000140, "AFP_DoCopyOut"},
-        {0xb000150, "AFP_DoCopyIn"},
-        {0xb000160, "AFP_CheckRcvTickle"},
-        {0xb000164, "AFP_CheckRcvTickleTO"},
-        {0xb000170, "AFP_CheckSendTickle"},
-        {0xb000180, "AFP_CheckIncomingPkts"},
-        {0xb000190, "AFP_ProcessOptions"},
-        {0xb000200, "AFP_FindDSIReqInfo"},
-        {0xb000204, "AFP_FindDSIReqInfo_foundReqInfo"},
-        {0xb000208, "AFP_FindDSIReqInfo_flags"},
-        {0xb00020c, "AFP_FindDSIReqLeave"},
-        {0xb000210, "AFP_UsrDisconnect"},
-        {0xc000000, "AFPVFS_UserReply"},
-        {0xc000004, "AFPVFS_UserReplyGetMbuf"},
-        {0xc000008, "AFPVFS_UserReplysosend"},
-        {0xc000010, "AFPVFS_UserCommand"},
-        {0xc000018, "AFPVFS_UserCommandsosend"},
-        {0xc000020, "AFPVFS_ReadFork"},
-        {0xc000024, "AFPVFS_ReadForkFillQPB"},
-        {0xc000028, "AFPVFS_ReadForkNbrRequests"},
-        {0xc00002c, "AFPVFS_ReadForkSendQPB"},
-        {0xc000030, "AFPVFS_ReadForkSendErr"},
-        {0xc000040, "AFPVFS_ReadForkGetReply"},
-        {0xc000044, "AFPVFS_ReadForkGetReplyResult"},
-        {0xc000050, "AFPVFS_WriteFork"},
-        {0xc000054, "AFPVFS_WriteForkFillQPB"},
-        {0xc000058, "AFPVFS_WriteForkNbrRequests"},
-        {0xc00005c, "AFPVFS_WriteForkSendQPB"},
-        {0xc000060, "AFPVFS_WriteForkSendErr"},
-        {0xc000064, "AFPVFS_WriteForkGetReply"},
-        {0xc000068, "AFPVFS_WriteForkGetReplyResult"},
-        {0xc000070, "AFPVFS_GetAttr"},
-        {0xc000080, "AFPVFS_SetAttr"},
-        {0xc000090, "AFPVFS_GetAttrList"},
-        {0xc0000a0, "AFPVFS_SetAttrList"},
-        {0xc0000b0, "AFPVFS_FSCTL"},
-        {0xc0000c0, "AFPVFS_LookUp"},
-        {0xc0000d0, "AFPVFS_CacheLookUp"},
-        {0xc0000e0, "AFPVFS_Write"},
-        {0xc0000e4, "AFPVFS_WriteNoCluster"},
-        {0xc0000e8, "AFPVFS_WriteDone"},
-        {0xc0000f0, "AFPVFS_DoWrite"},
-        {0xc000100, "AFPVFS_Lock"},
-        {0xc000110, "AFPVFS_Statfs"},
-        {0xc000120, "AFPVFS_Sync"},
-        {0xc000130, "AFPVFS_VGet"},
-        {0xc000140, "AFPVFS_FlushFiles"},
-        {0xc000150, "AFPVFS_Create"},
-        {0xc000160, "AFPVFS_Mknod"},
-        {0xc000170, "AFPVFS_Open"},
-        {0xc000180, "AFPVFS_Close"},
-        {0xc000190, "AFPVFS_Access"},
-        {0xc000194, "AFPVFS_AccessUID"},
-        {0xc000198, "AFPVFS_AccessGID"},
-        {0xc00019c, "AFPVFS_AccessWID"},
-        {0xc0001a0, "AFPVFS_Writeperm"},
-        {0xc0001b0, "AFPVFS_Chmod"},
-        {0xc0001c0, "AFPVFS_Chflags"},
-        {0xc0001d0, "AFPVFS_Exchange"},
-        {0xc0001e0, "AFPVFS_Chid"},
-        {0xc0001f0, "AFPVFS_Fsync"},
-        {0xc000200, "AFPVFS_Remove"},
-        {0xc000210, "AFPVFS_Rename"},
-        {0xc000220, "AFPVFS_Copyfile"},
-        {0xc000230, "AFPVFS_Mkdir"},
-        {0xc000240, "AFPVFS_Symlink"},
-        {0xc000250, "AFPVFS_Readdir"},
-        {0xc000260, "AFPVFS_Readdirattr"},
-        {0xc000264, "AFPVFS_Readdirattr1"},
-        {0xc000268, "AFPVFS_Readdirattr2"},
-        {0xc00026c, "AFPVFS_Readdirattr3"},
-        {0xc000270, "AFPVFS_Readlink"},
-        {0xc000280, "AFPVFS_Abortop"},
-        {0xc000290, "AFPVFS_Inactive"},
-        {0xc0002a0, "AFPVFS_Reclaim"},
-        {0xc0002b0, "AFPVFS_Unlock"},
-        {0xc0002c0, "AFPVFS_Islocked"},
-        {0xc0002d0, "AFPVFS_Pathconf"},
-        {0xc0002e0, "AFPVFS_Update"},
-        {0xc0002f0, "AFPVFS_Makenode"},
-        {0xc000300, "AFPVFS_Allocate"},
-        {0xc000310, "AFPVFS_Search"},
-        {0xc000320, "AFPVFS_Reconnect"},
-        {0xc0003e0, "AFPVFS_Rmdir"},
-        {0xc0003f0, "AFPVFS_Vinit"},
+        {0xc010000, "MT_InstrsCycles"},
+        {0xc010004, "MT_InsCyc_CPU_CSwitch"},
+        {0xcfe0000, "MT_TmpThread"},
+        {0xcff0000, "MT_TmpCPU"},
         {0x11000000, "DNC_PURGE1"},
         {0x11000004, "DNC_PURGE2"},
         {0x11000008, "DNC_FOUND"},
diff -ruN /Applications/Xcode9-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/sys/syscall.h /Applications/Xcode9-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/sys/syscall.h
--- /Applications/Xcode9-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/sys/syscall.h	2017-07-17 19:59:55.000000000 -0400
+++ /Applications/Xcode9-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/sys/syscall.h	2017-08-01 21:13:45.000000000 -0400
@@ -29,7 +29,7 @@
  * System call switch table.
  *
  * DO NOT EDIT-- this file is automatically generated.
- * created from /BuildRoot/Library/Caches/com.apple.xbs/Sources/xnu/xnu-4556.0.0.1.1/bsd/kern/syscalls.master
+ * created from /BuildRoot/Library/Caches/com.apple.xbs/Sources/xnu/xnu-4570.1.24.1.2/bsd/kern/syscalls.master
  */
 
 #ifndef _SYS_SYSCALL_H_
diff -ruN /Applications/Xcode9-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/sys/sysproto.h /Applications/Xcode9-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/sys/sysproto.h
--- /Applications/Xcode9-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/sys/sysproto.h	2017-07-17 19:59:55.000000000 -0400
+++ /Applications/Xcode9-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/sys/sysproto.h	2017-08-01 21:13:45.000000000 -0400
@@ -29,7 +29,7 @@
  * System call switch table.
  *
  * DO NOT EDIT-- this file is automatically generated.
- * created from /BuildRoot/Library/Caches/com.apple.xbs/Sources/xnu/xnu-4556.0.0.1.1/bsd/kern/syscalls.master
+ * created from /BuildRoot/Library/Caches/com.apple.xbs/Sources/xnu/xnu-4570.1.24.1.2/bsd/kern/syscalls.master
  */
 
 #ifndef _SYS_SYSPROTO_H_
diff -ruN /Applications/Xcode9-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/sys/vnode.h /Applications/Xcode9-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/sys/vnode.h
--- /Applications/Xcode9-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/sys/vnode.h	2017-07-17 19:59:54.000000000 -0400
+++ /Applications/Xcode9-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/sys/vnode.h	2017-08-01 21:13:43.000000000 -0400
@@ -1,5 +1,5 @@
 /*
- * Copyright (c) 2000-2016 Apple Inc. All rights reserved.
+ * Copyright (c) 2000-2017 Apple Inc. All rights reserved.
  *
  * @APPLE_OSREFERENCE_LICENSE_HEADER_START@
  * 
@@ -550,7 +550,8 @@
 #define VNODE_READDIR_NAMEMAX     0x0008   /* For extended readdir, try to limit names to NAME_MAX bytes */
 
 /* VNOP_CLONEFILE flags: */
-#define VNODE_CLONEFILE_DEFAULT   0x0000
+#define VNODE_CLONEFILE_DEFAULT       0x0000
+#define VNODE_CLONEFILE_NOOWNERCOPY   0x0001 /* Don't copy ownership information */
 
 
 #define	NULLVP	((struct vnode *)NULL)
diff -ruN /Applications/Xcode9-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/sys/vnode_if.h /Applications/Xcode9-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/sys/vnode_if.h
--- /Applications/Xcode9-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/sys/vnode_if.h	2017-07-17 19:59:54.000000000 -0400
+++ /Applications/Xcode9-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/sys/vnode_if.h	2017-08-01 21:13:43.000000000 -0400
@@ -1103,6 +1103,7 @@
 			vnode_t sdvp, /* source directory vnode pointer (optional) */
 			mount_t mp, /* mount point of filesystem */
 			dir_clone_authorizer_op_t vattr_op, /* specific operation requested : setup, authorization or cleanup  */
+			uint32_t flags, /* needs to have the value passed to a_flags */
 			vfs_context_t ctx, 		/* As passed to VNOP */
 			void *reserved);		/* Always NULL */
 	void *a_reserved;		/* Currently unused */

```