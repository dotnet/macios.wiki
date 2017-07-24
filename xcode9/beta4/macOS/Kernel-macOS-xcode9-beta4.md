#Kernel.framework

``` diff
diff -ruN /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/IOKit/hidsystem/IOHIDSystem.h /Applications/Xcode9-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/IOKit/hidsystem/IOHIDSystem.h
--- /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/IOKit/hidsystem/IOHIDSystem.h	2017-06-29 23:40:09.000000000 -0400
+++ /Applications/Xcode9-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/IOKit/hidsystem/IOHIDSystem.h	2017-07-13 23:26:54.000000000 -0400
@@ -219,6 +219,7 @@
   bool genericNotificationHandler(void * ref, IOService * newService, IONotifier * notifier );
 
   static bool handlePublishNotification( void * target, IOService * newService );
+  static bool handleTerminationNotification( void * target, IOService * newService );
 
   static void makeNumberParamProperty( OSDictionary * dict, const char * key,
                             unsigned long long number, unsigned int bits );
@@ -493,8 +494,8 @@
 static	IOReturn	doEvClose (IOHIDSystem *self);
         IOReturn	evCloseGated (void);
 
-static	IOReturn	doUnregisterScreen (IOHIDSystem *self, void * arg0, void *arg1);
-        IOReturn	unregisterScreenGated (int index, bool internal);
+static	IOReturn	doUnregisterScreen (IOHIDSystem *self, void * arg0);
+        IOReturn	unregisterScreenGated (int index);
 
 static	IOReturn	doSetDisplayBounds (IOHIDSystem *self, void * arg0, void * arg1);
         IOReturn	setDisplayBoundsGated (UInt32 index, IOGBounds *bounds);
diff -ruN /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/IOKit/usb/IOUSBHostFamily.h /Applications/Xcode9-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/IOKit/usb/IOUSBHostFamily.h
--- /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/IOKit/usb/IOUSBHostFamily.h	2017-06-29 23:42:03.000000000 -0400
+++ /Applications/Xcode9-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/IOKit/usb/IOUSBHostFamily.h	2017-07-13 23:29:12.000000000 -0400
@@ -370,6 +370,7 @@
 #define kUSBHostPropertySleepPortCurrentLimit                   "kUSBSleepPortCurrentLimit"
 #define kUSBHostPropertyFailedRemoteWake                        "kUSBFailedRemoteWake"
 #define kUSBHostPropertyBusCurrentPoolID                        "UsbBusCurrentPoolID"
+#define kUSBHostPropertyUserClientEntitlementRequired           "UsbUserClientEntitlementRequired"
 
 // Legacy power properties
 #define kAppleMaxPortCurrent                "AAPL,current-available"
diff -ruN /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/IOKit/usb/StandardUSB.h /Applications/Xcode9-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/IOKit/usb/StandardUSB.h
--- /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/IOKit/usb/StandardUSB.h	2017-06-29 23:42:03.000000000 -0400
+++ /Applications/Xcode9-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/IOKit/usb/StandardUSB.h	2017-07-13 23:29:12.000000000 -0400
@@ -397,7 +397,16 @@
     
     enum
     {
-        kUSB20ExtensionCapabilityLPM = StandardUSBBit(1)
+        kUSB20ExtensionCapabilityLPM = StandardUSBBit(1),
+        
+        // From USB 2.0 ECN Errata for Link Power Management.
+        kUSB20ExtensionCapabilityBESLSupport    = StandardUSBBit(2),
+        kUSB20ExtensionCapabilityBESLValid      = StandardUSBBit(3),
+        kUSB20ExtensionCapabilityBESLDValid     = StandardUSBBit(4),
+        kUSB20ExtensionCapabilityBESL           = StandardUSBBitRange( 8, 11),
+        kUSB20ExtensionCapabilityBESLPhase      = StandardUSBBitRangePhase( 8, 11),
+        kUSB20ExtensionCapabilityBESLD          = StandardUSBBitRange(12, 15),
+        kUSB20ExtensionCapabilityBESLDPhase     = StandardUSBBitRangePhase(12, 15)
     };
     
         
diff -ruN /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/IOKit/usb/USB.h /Applications/Xcode9-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/IOKit/usb/USB.h
--- /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/IOKit/usb/USB.h	2017-06-23 22:56:48.000000000 -0400
+++ /Applications/Xcode9-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/IOKit/usb/USB.h	2017-07-13 19:45:00.000000000 -0400
@@ -1320,6 +1320,7 @@
 #define kConfigurationDescriptorOverride		"ConfigurationDescriptorOverride"
 #define kOverrideIfAtLocationID					"OverrideIfAtLocationID"
 #define kOverrideAllowLowPower                  "kOverrideAllowLowPower"
+#define kUSBUserClientEntitlementRequired       "UsbUserClientEntitlementRequired"
 /*! @/defineblock */
 
 /*!
diff -ruN /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/TargetConditionals.h /Applications/Xcode9-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/TargetConditionals.h
--- /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/TargetConditionals.h	2017-06-29 20:10:24.000000000 -0400
+++ /Applications/Xcode9-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/TargetConditionals.h	2017-07-07 16:15:41.000000000 -0400
@@ -66,13 +66,23 @@
               TARGET_OS_IOS             - Generated code will run under iOS 
               TARGET_OS_TV              - Generated code will run under Apple TV OS
               TARGET_OS_WATCH           - Generated code will run under Apple Watch OS
-                 TARGET_OS_BRIDGE          - Generated code will run under Bridge devices
+              TARGET_OS_BRIDGE          - Generated code will run under Bridge devices
            TARGET_OS_SIMULATOR      - Generated code will run under a simulator
            TARGET_OS_EMBEDDED       - Generated code for firmware
        
         TARGET_IPHONE_SIMULATOR   - DEPRECATED: Same as TARGET_OS_SIMULATOR
         TARGET_OS_NANO            - DEPRECATED: Same as TARGET_OS_WATCH
 
+      +------------------------------------------------+
+      |                TARGET_OS_MAC                   |
+      | +---+  +-------------------------------------+ |
+      | |   |  |          TARGET_OS_IPHONE           | |
+      | |OSX|  | +-----+ +----+ +-------+ +--------+ | |
+      | |   |  | | IOS | | TV | | WATCH | | BRIDGE | | |
+      | |   |  | +-----+ +----+ +-------+ +--------+ | |
+      | +---+  +-------------------------------------+ |
+      +------------------------------------------------+
+
     TARGET_RT_* 
     These conditionals specify in which runtime the generated code will
     run. This is needed when the OS and CPU support more than one runtime
diff -ruN /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/kern/debug.h /Applications/Xcode9-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/kern/debug.h
--- /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/kern/debug.h	2017-06-29 22:45:29.000000000 -0400
+++ /Applications/Xcode9-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/kern/debug.h	2017-07-17 19:58:48.000000000 -0400
@@ -238,12 +238,13 @@
 	STACKSHOT_THREAD_WAITINFO                  = 0x1000000,
 	STACKSHOT_THREAD_GROUP                     = 0x2000000,
 	STACKSHOT_SAVE_JETSAM_COALITIONS           = 0x4000000,
+	STACKSHOT_INSTRS_CYCLES                    = 0x8000000,
 };
 
-#define STACKSHOT_THREAD_SNAPSHOT_MAGIC 	0xfeedface
-#define STACKSHOT_TASK_SNAPSHOT_MAGIC   	0xdecafbad
-#define STACKSHOT_MEM_AND_IO_SNAPSHOT_MAGIC	0xbfcabcde
-#define STACKSHOT_MICRO_SNAPSHOT_MAGIC		0x31c54011
+#define STACKSHOT_THREAD_SNAPSHOT_MAGIC     0xfeedface
+#define STACKSHOT_TASK_SNAPSHOT_MAGIC       0xdecafbad
+#define STACKSHOT_MEM_AND_IO_SNAPSHOT_MAGIC 0xbfcabcde
+#define STACKSHOT_MICRO_SNAPSHOT_MAGIC      0x31c54011
 
 #define KF_INITIALIZED (0x1)
 #define KF_SERIAL_OVRD (0x2)
diff -ruN /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/kern/kcdata.h /Applications/Xcode9-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/kern/kcdata.h
--- /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/kern/kcdata.h	2017-06-29 22:45:29.000000000 -0400
+++ /Applications/Xcode9-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/kern/kcdata.h	2017-07-17 19:58:48.000000000 -0400
@@ -472,7 +472,8 @@
 #define STACKSHOT_KCTYPE_THREAD_GROUP_SNAPSHOT 0x91eu /* struct thread_group_snapshot */
 #define STACKSHOT_KCTYPE_THREAD_GROUP 0x91fu          /* uint64_t */
 #define STACKSHOT_KCTYPE_JETSAM_COALITION_SNAPSHOT 0x920u /* struct jetsam_coalition_snapshot */
-#define STACKSHOT_KCTYPE_JETSAM_COALITION 0x921u	/* uint64_t */
+#define STACKSHOT_KCTYPE_JETSAM_COALITION 0x921u      /* uint64_t */
+#define STACKSHOT_KCTYPE_INSTRS_CYCLES 0x923u         /* struct instrs_cycles_snapshot */
 
 #define STACKSHOT_KCTYPE_THREAD_POLICY_VERSION 0x922u /* THREAD_POLICY_INTERNAL_STRUCT_VERSION in uint32 */
 
@@ -672,6 +673,10 @@
 	uint64_t jcs_leader_task_uniqueid;
 } __attribute__((packed));
 
+struct instrs_cycles_snapshot {
+	uint64_t ics_instructions;
+	uint64_t ics_cycles;
+} __attribute__((packed));
 
 struct thread_delta_snapshot_v2 {
 	uint64_t  tds_thread_id;
diff -ruN /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/kern/locks.h /Applications/Xcode9-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/kern/locks.h
--- /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/kern/locks.h	2017-06-29 22:45:32.000000000 -0400
+++ /Applications/Xcode9-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/kern/locks.h	2017-07-17 19:58:52.000000000 -0400
@@ -190,14 +190,22 @@
 
 #if MACH_ASSERT
 #define LCK_MTX_ASSERT(lck,type) lck_mtx_assert((lck),(type))
+#define LCK_SPIN_ASSERT(lck,type) lck_spin_assert((lck),(type))
+#define LCK_RW_ASSERT(lck,type) lck_rw_assert((lck),(type))
 #else /* MACH_ASSERT */
 #define LCK_MTX_ASSERT(lck,type)
+#define LCK_SPIN_ASSERT(lck,type)
+#define LCK_RW_ASSERT(lck,type)
 #endif /* MACH_ASSERT */
 
 #if DEBUG
 #define LCK_MTX_ASSERT_DEBUG(lck,type) lck_mtx_assert((lck),(type))
+#define LCK_SPIN_ASSERT_DEBUG(lck,type) lck_spin_assert((lck),(type))
+#define LCK_RW_ASSERT_DEBUG(lck,type) lck_rw_assert((lck),(type))
 #else /* DEBUG */
 #define LCK_MTX_ASSERT_DEBUG(lck,type)
+#define LCK_SPIN_ASSERT_DEBUG(lck,type)
+#define LCK_RW_ASSERT_DEBUG(lck,type)
 #endif /* DEBUG */
 
 __END_DECLS
diff -ruN /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/libkern/c++/OSData.h /Applications/Xcode9-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/libkern/c++/OSData.h
--- /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/libkern/c++/OSData.h	2017-06-29 22:45:15.000000000 -0400
+++ /Applications/Xcode9-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/libkern/c++/OSData.h	2017-07-17 19:58:47.000000000 -0400
@@ -379,7 +379,7 @@
     *
     * @abstract
     * Deallocates or releases any resources
-    * used by the OSDictionary instance.
+    * used by the OSData instance.
     *
     * @discussion
     * This function should not be called directly;
diff -ruN /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/libkern/c++/OSMetaClass.h /Applications/Xcode9-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/libkern/c++/OSMetaClass.h
--- /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/libkern/c++/OSMetaClass.h	2017-06-29 22:45:16.000000000 -0400
+++ /Applications/Xcode9-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/libkern/c++/OSMetaClass.h	2017-07-17 19:58:48.000000000 -0400
@@ -916,13 +916,14 @@
     * @abstract
     * Look up a metaclass in the run-time type information system.
     *
-    * @param name The name of the desired class's metaclass. 
+    * @param name The name of the desired class's metaclass.
     *
     * @result
     * A pointer to the metaclass object if found, <code>NULL</code> otherwise.
     */
     static const OSMetaClass * getMetaClassWithName(const OSSymbol * name);
 
+
 protected:
    /*!
     * @function retain
diff -ruN /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/mach/exc.defs /Applications/Xcode9-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/mach/exc.defs
--- /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/mach/exc.defs	2017-06-29 22:45:45.000000000 -0400
+++ /Applications/Xcode9-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/mach/exc.defs	2017-07-17 19:59:20.000000000 -0400
@@ -75,25 +75,15 @@
 type exception_type_t		= int;
 
 routine		exception_raise(
-#if	KERNEL_USER
-			exception_port	: mach_port_move_send_t;
-			thread		: mach_port_move_send_t;
-			task		: mach_port_move_send_t;
-#else	/* KERNEL_USER */
 			exception_port	: mach_port_t;
 			thread		: mach_port_t;
 			task		: mach_port_t;
-#endif	/* KERNEL_USER */
 			exception	: exception_type_t;
 			code		: exception_data_t
 			);
 
 routine		exception_raise_state(
-#if	KERNEL_USER
-			exception_port	: mach_port_move_send_t;
-#else	/* KERNEL_USER */
 			exception_port	: mach_port_t;
-#endif	/* KERNEL_USER */
 			exception	: exception_type_t;
 			code		: exception_data_t, const;
 		  inout flavor		: int;
@@ -101,15 +91,9 @@
 		    out new_state	: thread_state_t);
 
 routine		exception_raise_state_identity(
-#if	KERNEL_USER
-			exception_port  : mach_port_move_send_t;
-			thread		: mach_port_move_send_t;
-			task		: mach_port_move_send_t;
-#else	/* KERNEL_USER */
 			exception_port  : mach_port_t;
 			thread          : mach_port_t;
 			task            : mach_port_t;
-#endif	/* KERNEL_USER */
 			exception       : exception_type_t;
 			code            : exception_data_t;
 		  inout flavor          : int;
diff -ruN /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/mach/mach_exc.defs /Applications/Xcode9-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/mach/mach_exc.defs
--- /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/mach/mach_exc.defs	2017-06-29 22:45:45.000000000 -0400
+++ /Applications/Xcode9-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/mach/mach_exc.defs	2017-07-17 19:59:20.000000000 -0400
@@ -75,25 +75,15 @@
 type exception_type_t		= int;
 
 routine		mach_exception_raise(
-#if	KERNEL_USER
-			exception_port	: mach_port_move_send_t;
-			thread		: mach_port_move_send_t;
-			task		: mach_port_move_send_t;
-#else	/* KERNEL_USER */
 			exception_port	: mach_port_t;
 			thread		: mach_port_t;
 			task		: mach_port_t;
-#endif	/* KERNEL_USER */
 			exception	: exception_type_t;
 			code		: mach_exception_data_t
 			);
 
 routine		mach_exception_raise_state(
-#if	KERNEL_USER
-			exception_port	: mach_port_move_send_t;
-#else	/* KERNEL_USER */
 			exception_port	: mach_port_t;
-#endif	/* KERNEL_USER */
 			exception	: exception_type_t;
 			code		: mach_exception_data_t, const;
 		  inout flavor		: int;
@@ -101,15 +91,9 @@
 		    out new_state	: thread_state_t);
 
 routine		mach_exception_raise_state_identity(
-#if	KERNEL_USER
-			exception_port  : mach_port_move_send_t;
-			thread		: mach_port_move_send_t;
-			task		: mach_port_move_send_t;
-#else	/* KERNEL_USER */
 			exception_port  : mach_port_t;
 			thread          : mach_port_t;
 			task            : mach_port_t;
-#endif	/* KERNEL_USER */
 			exception       : exception_type_t;
 			code            : mach_exception_data_t;
 		  inout flavor          : int;
diff -ruN /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/mach/mach_host.defs /Applications/Xcode9-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/mach/mach_host.defs
--- /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/mach/mach_host.defs	2017-06-29 22:45:45.000000000 -0400
+++ /Applications/Xcode9-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/mach/mach_host.defs	2017-07-17 19:59:21.000000000 -0400
@@ -157,18 +157,8 @@
 		host		: host_t;
 	out	modules		: kmod_args_t);
 
-/*
- *	Returns information about the memory allocation zones.
- *      Supported in all kernels..
- *
- *	DEPRECATED!  Use mach_zone_info() instead.
- */
-routine host_zone_info(
-		host		: host_priv_t;
-	out	names		: zone_name_array_t,
-					Dealloc;
-	out	info		: zone_info_array_t,
-					Dealloc);
+
+skip; /* was host_zone_info */
 
 /*
  *	Returns information about the global VP table.
@@ -246,7 +236,7 @@
 /*
  *	Returns information about the memory allocation zones.
  *      Data returned is compatible with various caller and kernel
- *	address space sizes (unlike host_zone_info()).
+ *	address space sizes.
  */
 routine mach_zone_info(
 		host		: host_priv_t;
diff -ruN /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/mach/mach_host.h /Applications/Xcode9-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/mach/mach_host.h
--- /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/mach/mach_host.h	2017-06-29 22:45:48.000000000 -0400
+++ /Applications/Xcode9-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/mach/mach_host.h	2017-07-17 19:59:22.000000000 -0400
@@ -174,21 +174,6 @@
 	mach_msg_type_number_t *modulesCnt
 );
 
-/* Routine host_zone_info */
-#ifdef	mig_external
-mig_external
-#else
-extern
-#endif	/* mig_external */
-kern_return_t host_zone_info
-(
-	host_priv_t host,
-	zone_name_array_t *names,
-	mach_msg_type_number_t *namesCnt,
-	zone_info_array_t *info,
-	mach_msg_type_number_t *infoCnt
-);
-
 /* Routine host_virtual_physical_table_info */
 #ifdef	mig_external
 mig_external
@@ -526,16 +511,6 @@
 #endif
 	typedef struct {
 		mach_msg_header_t Head;
-	} __Request__host_zone_info_t __attribute__((unused));
-#ifdef  __MigPackStructs
-#pragma pack()
-#endif
-
-#ifdef  __MigPackStructs
-#pragma pack(4)
-#endif
-	typedef struct {
-		mach_msg_header_t Head;
 	} __Request__host_virtual_physical_table_info_t __attribute__((unused));
 #ifdef  __MigPackStructs
 #pragma pack()
@@ -745,7 +720,6 @@
 	__Request__host_get_io_master_t Request_host_get_io_master;
 	__Request__host_get_clock_service_t Request_host_get_clock_service;
 	__Request__kmod_get_info_t Request_kmod_get_info;
-	__Request__host_zone_info_t Request_host_zone_info;
 	__Request__host_virtual_physical_table_info_t Request_host_virtual_physical_table_info;
 	__Request__processor_set_default_t Request_processor_set_default;
 	__Request__processor_set_create_t Request_processor_set_create;
@@ -893,24 +867,6 @@
 		mach_msg_header_t Head;
 		/* start of the kernel processed data */
 		mach_msg_body_t msgh_body;
-		mach_msg_ool_descriptor_t names;
-		mach_msg_ool_descriptor_t info;
-		/* end of the kernel processed data */
-		NDR_record_t NDR;
-		mach_msg_type_number_t namesCnt;
-		mach_msg_type_number_t infoCnt;
-	} __Reply__host_zone_info_t __attribute__((unused));
-#ifdef  __MigPackStructs
-#pragma pack()
-#endif
-
-#ifdef  __MigPackStructs
-#pragma pack(4)
-#endif
-	typedef struct {
-		mach_msg_header_t Head;
-		/* start of the kernel processed data */
-		mach_msg_body_t msgh_body;
 		mach_msg_ool_descriptor_t info;
 		/* end of the kernel processed data */
 		NDR_record_t NDR;
@@ -1151,7 +1107,6 @@
 	__Reply__host_get_io_master_t Reply_host_get_io_master;
 	__Reply__host_get_clock_service_t Reply_host_get_clock_service;
 	__Reply__kmod_get_info_t Reply_kmod_get_info;
-	__Reply__host_zone_info_t Reply_host_zone_info;
 	__Reply__host_virtual_physical_table_info_t Reply_host_virtual_physical_table_info;
 	__Reply__processor_set_default_t Reply_processor_set_default;
 	__Reply__processor_set_create_t Reply_processor_set_create;
@@ -1181,7 +1136,6 @@
     { "host_get_io_master", 205 },\
     { "host_get_clock_service", 206 },\
     { "kmod_get_info", 207 },\
-    { "host_zone_info", 208 },\
     { "host_virtual_physical_table_info", 209 },\
     { "processor_set_default", 213 },\
     { "processor_set_create", 214 },\
diff -ruN /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/netinet/tcp.h /Applications/Xcode9-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/netinet/tcp.h
--- /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/netinet/tcp.h	2017-06-29 22:45:25.000000000 -0400
+++ /Applications/Xcode9-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/netinet/tcp.h	2017-07-17 19:58:56.000000000 -0400
@@ -267,7 +267,8 @@
 			tcpi_tfo_heuristics_disable:1, /* TFO-heuristics disabled it */
 			tcpi_tfo_send_blackhole:1, /* A sending-blackhole got detected */
 			tcpi_tfo_recv_blackhole:1, /* A receiver-blackhole got detected */
-			__pad2:18;
+			tcpi_tfo_onebyte_proxy:1, /* A proxy acknowledges all but one byte of the SYN */
+			__pad2:17;
         u_int64_t	tcpi_txpackets __attribute__((aligned(8)));
         u_int64_t	tcpi_txbytes __attribute__((aligned(8)));
         u_int64_t	tcpi_txretransmitbytes __attribute__((aligned(8)));
diff -ruN /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/sys/kdebug.h /Applications/Xcode9-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/sys/kdebug.h
--- /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/sys/kdebug.h	2017-06-29 22:46:17.000000000 -0400
+++ /Applications/Xcode9-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/sys/kdebug.h	2017-07-17 19:59:51.000000000 -0400
@@ -558,21 +558,22 @@
 #define	DBG_TRACE_INFO	    2
 
 /* The Kernel Debug events: */
-#define	TRACE_DATA_NEWTHREAD			(TRACEDBG_CODE(DBG_TRACE_DATA, 1))
-#define	TRACE_DATA_EXEC				(TRACEDBG_CODE(DBG_TRACE_DATA, 2))
-#define	TRACE_DATA_THREAD_TERMINATE		(TRACEDBG_CODE(DBG_TRACE_DATA, 3))
-#define	TRACE_DATA_THREAD_TERMINATE_PID		(TRACEDBG_CODE(DBG_TRACE_DATA, 4))
-#define	TRACE_STRING_GLOBAL			(TRACEDBG_CODE(DBG_TRACE_STRING, 0))
-#define	TRACE_STRING_NEWTHREAD			(TRACEDBG_CODE(DBG_TRACE_STRING, 1))
-#define	TRACE_STRING_EXEC			(TRACEDBG_CODE(DBG_TRACE_STRING, 2))
-#define	TRACE_STRING_PROC_EXIT			(TRACEDBG_CODE(DBG_TRACE_STRING, 3))
-#define	TRACE_STRING_THREADNAME			(TRACEDBG_CODE(DBG_TRACE_STRING, 4))
-#define	TRACE_STRING_THREADNAME_PREV		(TRACEDBG_CODE(DBG_TRACE_STRING, 5))
-#define	TRACE_PANIC				(TRACEDBG_CODE(DBG_TRACE_INFO, 0))
-#define	TRACE_TIMESTAMPS			(TRACEDBG_CODE(DBG_TRACE_INFO, 1))
-#define	TRACE_LOST_EVENTS			(TRACEDBG_CODE(DBG_TRACE_INFO, 2))
-#define	TRACE_WRITING_EVENTS			(TRACEDBG_CODE(DBG_TRACE_INFO, 3))
-#define	TRACE_INFO_STRING			(TRACEDBG_CODE(DBG_TRACE_INFO, 4))
+#define TRACE_DATA_NEWTHREAD            (TRACEDBG_CODE(DBG_TRACE_DATA, 1))
+#define TRACE_DATA_EXEC                 (TRACEDBG_CODE(DBG_TRACE_DATA, 2))
+#define TRACE_DATA_THREAD_TERMINATE     (TRACEDBG_CODE(DBG_TRACE_DATA, 3))
+#define TRACE_DATA_THREAD_TERMINATE_PID (TRACEDBG_CODE(DBG_TRACE_DATA, 4))
+#define TRACE_STRING_GLOBAL             (TRACEDBG_CODE(DBG_TRACE_STRING, 0))
+#define TRACE_STRING_NEWTHREAD          (TRACEDBG_CODE(DBG_TRACE_STRING, 1))
+#define TRACE_STRING_EXEC               (TRACEDBG_CODE(DBG_TRACE_STRING, 2))
+#define TRACE_STRING_PROC_EXIT          (TRACEDBG_CODE(DBG_TRACE_STRING, 3))
+#define TRACE_STRING_THREADNAME         (TRACEDBG_CODE(DBG_TRACE_STRING, 4))
+#define TRACE_STRING_THREADNAME_PREV    (TRACEDBG_CODE(DBG_TRACE_STRING, 5))
+#define TRACE_PANIC                     (TRACEDBG_CODE(DBG_TRACE_INFO, 0))
+#define TRACE_TIMESTAMPS                (TRACEDBG_CODE(DBG_TRACE_INFO, 1))
+#define TRACE_LOST_EVENTS               (TRACEDBG_CODE(DBG_TRACE_INFO, 2))
+#define TRACE_WRITING_EVENTS            (TRACEDBG_CODE(DBG_TRACE_INFO, 3))
+#define TRACE_INFO_STRING               (TRACEDBG_CODE(DBG_TRACE_INFO, 4))
+#define TRACE_RETROGRADE_EVENTS         (TRACEDBG_CODE(DBG_TRACE_INFO, 5))
 
 /* The Kernel Debug Sub Classes for DBG_CORESTORAGE */
 #define DBG_CS_IO	0
@@ -712,7 +713,8 @@
 #define ATM_VALUE_DIFF_MAILBOX			0x2
 
 /* Kernel Debug Sub Classes for daemons (DBG_DAEMON) */
-#define DBG_DAEMON_COREDUET			0x1
+#define DBG_DAEMON_COREDUET 0x1
+#define DBG_DAEMON_POWERD   0x2
 
 /* Subclasses for the user space allocator */
 #define DBG_UMALLOC_EXTERNAL			0x1
@@ -757,6 +759,7 @@
 
 /* Kernel Debug Macros for specific daemons */
 #define COREDUETDBG_CODE(code) DAEMONDBG_CODE(DBG_DAEMON_COREDUET, code)
+#define POWERDDBG_CODE(code) DAEMONDBG_CODE(DBG_DAEMON_POWERD, code)
 
 /*
  * To use kdebug in the kernel:
diff -ruN /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/sys/kdebugevents.h /Applications/Xcode9-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/sys/kdebugevents.h
--- /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/sys/kdebugevents.h	2017-06-29 22:46:24.000000000 -0400
+++ /Applications/Xcode9-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/sys/kdebugevents.h	2017-07-17 19:59:56.000000000 -0400
@@ -1741,6 +1741,7 @@
         {0x7020008, "TRACE_LOST_EVENTS"},
         {0x702000c, "TRACE_WRITING_EVENTS"},
         {0x7020010, "TRACE_INFO_STRING"},
+        {0x7020014, "TRACE_RETROGRADE_EVENTS"},
         {0x8000000, "USER_TEST"},
         {0x8000004, "USER_run"},
         {0x8000008, "USER_join"},
@@ -2276,7 +2277,6 @@
         {0xff000334, "MSG_host_get_io_master"},
         {0xff000338, "MSG_host_get_clock_service"},
         {0xff00033c, "MSG_kmod_get_info"},
-        {0xff000340, "MSG_host_zone_info"},
         {0xff000344, "MSG_host_virtual_physical_table_info"},
         {0xff000348, "MSG_host_ipc_hash_info"},
         {0xff00034c, "MSG_enable_bluebox"},
diff -ruN /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/sys/syscall.h /Applications/Xcode9-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/sys/syscall.h
--- /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/sys/syscall.h	2017-06-29 22:46:24.000000000 -0400
+++ /Applications/Xcode9-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/sys/syscall.h	2017-07-17 19:59:55.000000000 -0400
@@ -29,7 +29,7 @@
  * System call switch table.
  *
  * DO NOT EDIT-- this file is automatically generated.
- * created from /BuildRoot/Library/Caches/com.apple.xbs/Sources/xnu/xnu-4532.0.0.0.1/bsd/kern/syscalls.master
+ * created from /BuildRoot/Library/Caches/com.apple.xbs/Sources/xnu/xnu-4556.0.0.1.1/bsd/kern/syscalls.master
  */
 
 #ifndef _SYS_SYSCALL_H_
diff -ruN /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/sys/sysproto.h /Applications/Xcode9-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/sys/sysproto.h
--- /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/sys/sysproto.h	2017-06-29 22:46:24.000000000 -0400
+++ /Applications/Xcode9-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/sys/sysproto.h	2017-07-17 19:59:55.000000000 -0400
@@ -29,7 +29,7 @@
  * System call switch table.
  *
  * DO NOT EDIT-- this file is automatically generated.
- * created from /BuildRoot/Library/Caches/com.apple.xbs/Sources/xnu/xnu-4532.0.0.0.1/bsd/kern/syscalls.master
+ * created from /BuildRoot/Library/Caches/com.apple.xbs/Sources/xnu/xnu-4556.0.0.1.1/bsd/kern/syscalls.master
  */
 
 #ifndef _SYS_SYSPROTO_H_
diff -ruN /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/sys/vnode_if.h /Applications/Xcode9-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/sys/vnode_if.h
--- /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/sys/vnode_if.h	2017-06-29 22:46:22.000000000 -0400
+++ /Applications/Xcode9-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/sys/vnode_if.h	2017-07-17 19:59:54.000000000 -0400
@@ -1352,6 +1352,9 @@
 
 enum nsoperation	{ NS_OPEN, NS_CREATE, NS_DELETE };
 
+/* a_flags for vnop_getnamedstream_args: */
+#define NS_GETRAWENCRYPTED 0x00000001
+
 struct vnop_getnamedstream_args {
 	struct vnodeop_desc *a_desc;
 	vnode_t a_vp;
@@ -1374,7 +1377,7 @@
  @param operation Operation to perform.  In HFS and AFP, this parameter is only considered as follows:
  if the resource fork has not been opened and the operation is not NS_OPEN, fail with ENOATTR.  Currently
  only passed as NS_OPEN by VFS.
- @param flags Currently unused.
+ @param flags Flags used to control getnamedstream behavior. Currently only used for raw-encrypted-requests.
  @param ctx Context to authenticate for getting named stream.
  @return 0 for success, else an error code.
  */
diff -ruN /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/vecLib/vBasicOps.h /Applications/Xcode9-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/vecLib/vBasicOps.h
--- /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/vecLib/vBasicOps.h	2017-06-29 22:57:57.000000000 -0400
+++ /Applications/Xcode9-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/vecLib/vBasicOps.h	2017-07-13 23:25:19.000000000 -0400
@@ -3,7 +3,7 @@
  
      Contains:   Basic Algebraic Operations for AltiVec
  
-     Version:    vecLib-621.0
+     Version:    vecLib-622.0
  
      Copyright:  Copyright (c) 1999-2017 by Apple Inc. All rights reserved.
  
diff -ruN /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/vecLib/vDSP.h /Applications/Xcode9-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/vecLib/vDSP.h
--- /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/vecLib/vDSP.h	2017-06-29 22:57:57.000000000 -0400
+++ /Applications/Xcode9-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/vecLib/vDSP.h	2017-07-13 23:25:19.000000000 -0400
@@ -3,7 +3,7 @@
 
     Contains:   AltiVec DSP Interfaces
 
-    Version:    vecLib-621.0
+    Version:    vecLib-622.0
 
     Copyright:  Copyright (c) 2000-2017 by Apple Inc. All rights reserved.
 
@@ -244,7 +244,7 @@
     vDSP_Version0 is a major version number.
     vDSP_Version1 is a minor version number.
 */
-#define vDSP_Version0   621
+#define vDSP_Version0   622
 #define vDSP_Version1   0
 
 
diff -ruN /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/vecLib/vForce.h /Applications/Xcode9-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/vecLib/vForce.h
--- /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/vecLib/vForce.h	2017-06-29 22:57:57.000000000 -0400
+++ /Applications/Xcode9-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/vecLib/vForce.h	2017-07-13 23:25:19.000000000 -0400
@@ -1,5 +1,5 @@
 /*
-vForce.h (from vecLib-621.0)
+vForce.h (from vecLib-622.0)
 Copyright (c) 1999-2017 by Apple Inc. All rights reserved.
 
 @APPLE_LICENSE_HEADER_START@
diff -ruN /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/vecLib/vecLib.h /Applications/Xcode9-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/vecLib/vecLib.h
--- /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/vecLib/vecLib.h	2017-06-29 22:57:57.000000000 -0400
+++ /Applications/Xcode9-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/vecLib/vecLib.h	2017-07-13 23:25:19.000000000 -0400
@@ -3,7 +3,7 @@
  
      Contains:   Master include for vecLib framework
  
-     Version:    vecLib-621.0
+     Version:    vecLib-622.0
  
      Copyright:  Copyright (c) 2000-2017 by Apple Inc. All rights reserved.
  
diff -ruN /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/vecLib/vecLibTypes.h /Applications/Xcode9-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/vecLib/vecLibTypes.h
--- /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/vecLib/vecLibTypes.h	2017-06-29 22:57:57.000000000 -0400
+++ /Applications/Xcode9-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Kernel.framework/Headers/vecLib/vecLibTypes.h	2017-07-13 23:25:19.000000000 -0400
@@ -3,7 +3,7 @@
  
      Contains:   Master include for vecLib framework
  
-     Version:    vecLib-621.0
+     Version:    vecLib-622.0
  
      Copyright:  Copyright (c) 2000-2017 by Apple Inc. All rights reserved.
  

```