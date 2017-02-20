#Kernel.framework

``` diff
diff -ruN /Applications/Xcode83-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/Kernel.framework/Headers/IOKit/graphics/IOFramebuffer.h /Applications/Xcode83-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/Kernel.framework/Headers/IOKit/graphics/IOFramebuffer.h
--- /Applications/Xcode83-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/Kernel.framework/Headers/IOKit/graphics/IOFramebuffer.h	2017-01-31 22:26:35.000000000 -0500
+++ /Applications/Xcode83-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/Kernel.framework/Headers/IOKit/graphics/IOFramebuffer.h	2017-02-11 18:42:37.000000000 -0500
@@ -284,11 +284,23 @@
     @result an IOReturn code. If kIOReturnSuccces, the result of the transaction is returned in the requests result field.
 */
     virtual IOReturn doI2CRequest( UInt32 bus, struct IOI2CBusTiming * timing, struct IOI2CRequest * request );
-
-private:
     OSMetaClassDeclareReservedUsed(IOFramebuffer, 0);
 
-    OSMetaClassDeclareReservedUnused(IOFramebuffer, 1);
+/*! @function setGammaTable
+    @abstract Set the gamma table to be used by the framebuffer.
+    @discussion IOFramebuffer subclasses should implement this method to allow a gamma table to be set.
+    @param channelCount Defines the number of channels in the supplied data. OS X will pass three for separate R, G, B data, or one if the same data should apply to all channels.
+    @param dataCount The number of data entries per channel.
+    @param dataWidth The number of bits in each entry. 8 for Mac OS X 10.1 and earlier, 16 for later releases.
+    @param data The packed array of correction data. Data is passed for the R (or single) channel followed by the G & B channels. Each entry is one or two bytes (if dataWidth > 8).
+    @param syncToVBL 0 don't sync to VBL, else sync.
+    @result an IOReturn code.
+ */
+    virtual IOReturn setGammaTable( UInt32 channelCount, UInt32 dataCount,
+                                   UInt32 dataWidth, void * data, bool syncToVBL );
+    OSMetaClassDeclareReservedUsed(IOFramebuffer, 1);
+
+private:
     OSMetaClassDeclareReservedUnused(IOFramebuffer, 2);
     OSMetaClassDeclareReservedUnused(IOFramebuffer, 3);
     OSMetaClassDeclareReservedUnused(IOFramebuffer, 4);
diff -ruN /Applications/Xcode83-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/Kernel.framework/Headers/IOKit/graphics/IOGraphicsTypes.h /Applications/Xcode83-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/Kernel.framework/Headers/IOKit/graphics/IOGraphicsTypes.h
--- /Applications/Xcode83-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/Kernel.framework/Headers/IOKit/graphics/IOGraphicsTypes.h	2017-01-31 22:26:35.000000000 -0500
+++ /Applications/Xcode83-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/Kernel.framework/Headers/IOKit/graphics/IOGraphicsTypes.h	2017-02-11 18:42:37.000000000 -0500
@@ -31,7 +31,7 @@
 extern "C" {
 #endif
 
-#define IOGRAPHICSTYPES_REV     45
+#define IOGRAPHICSTYPES_REV     46
 
 typedef SInt32  IOIndex;
 typedef UInt32  IOSelect;
@@ -218,6 +218,11 @@
 
 //// CLUTs
 
+// IOFBSetGamma Sync Types
+#define kIOFBSetGammaSyncNotSpecified       -1
+#define kIOFBSetGammaSyncNoSync             0
+#define kIOFBSetGammaSyncVerticalBlankSync  1
+
 typedef UInt16 IOColorComponent;
 
 /*!
diff -ruN /Applications/Xcode83-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/Kernel.framework/Headers/IOKit/ndrvsupport/IONDRVFramebuffer.h /Applications/Xcode83-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/Kernel.framework/Headers/IOKit/ndrvsupport/IONDRVFramebuffer.h
--- /Applications/Xcode83-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/Kernel.framework/Headers/IOKit/ndrvsupport/IONDRVFramebuffer.h	2017-01-31 22:26:35.000000000 -0500
+++ /Applications/Xcode83-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/Kernel.framework/Headers/IOKit/ndrvsupport/IONDRVFramebuffer.h	2017-02-11 18:42:37.000000000 -0500
@@ -266,6 +266,9 @@
     //// Gamma
 
     virtual IOReturn setGammaTable( UInt32 channelCount, UInt32 dataCount,
+                                   UInt32 dataWidth, void * data, bool syncToVBL );
+
+    virtual IOReturn setGammaTable( UInt32 channelCount, UInt32 dataCount,
                     UInt32 dataWidth, void * data );
 
     //// Display mode timing information
diff -ruN /Applications/Xcode83-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/Kernel.framework/Headers/IOKit/pci/IOPCIBridge.h /Applications/Xcode83-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/Kernel.framework/Headers/IOKit/pci/IOPCIBridge.h
--- /Applications/Xcode83-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/Kernel.framework/Headers/IOKit/pci/IOPCIBridge.h	2017-01-31 22:10:23.000000000 -0500
+++ /Applications/Xcode83-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/Kernel.framework/Headers/IOKit/pci/IOPCIBridge.h	2017-02-11 18:27:01.000000000 -0500
@@ -390,6 +390,8 @@
 
     virtual IOReturn requestProbe( IOOptionBits options );
 
+    virtual void systemWillShutdown(IOOptionBits specifier);
+
     virtual void saveBridgeState( void );
 
     virtual void restoreBridgeState( void );
diff -ruN /Applications/Xcode83-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/Kernel.framework/Headers/i386/machine_routines.h /Applications/Xcode83-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/Kernel.framework/Headers/i386/machine_routines.h
--- /Applications/Xcode83-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/Kernel.framework/Headers/i386/machine_routines.h	2017-01-31 21:55:43.000000000 -0500
+++ /Applications/Xcode83-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/Kernel.framework/Headers/i386/machine_routines.h	2017-02-11 13:04:16.000000000 -0500
@@ -62,5 +62,4 @@
 vm_offset_t ml_stack_remaining(void);
 
 __END_DECLS
-
 #endif /* _I386_MACHINE_ROUTINES_H_ */
diff -ruN /Applications/Xcode83-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/Kernel.framework/Headers/sys/mount.h /Applications/Xcode83-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/Kernel.framework/Headers/sys/mount.h
--- /Applications/Xcode83-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/Kernel.framework/Headers/sys/mount.h	2017-01-31 21:56:40.000000000 -0500
+++ /Applications/Xcode83-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/Kernel.framework/Headers/sys/mount.h	2017-02-11 13:05:07.000000000 -0500
@@ -746,6 +746,12 @@
 #define VFSIOC_REVERT_SNAPSHOT  _IOW('V', 2, struct fs_snapshot_revert_args)
 #define VFSCTL_REVERT_SNAPSHOT  IOCBASECMD(VFSIOC_REVERT_SNAPSHOT)
 
+struct fs_snapshot_root_args {
+    struct componentname *sr_cnp;
+};  
+#define VFSIOC_ROOT_SNAPSHOT  _IOW('V', 3, struct fs_snapshot_root_args)
+#define VFSCTL_ROOT_SNAPSHOT  IOCBASECMD(VFSIOC_ROOT_SNAPSHOT)
+
 
 /*
  * flags passed into vfs_iterate
diff -ruN /Applications/Xcode83-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/Kernel.framework/Headers/sys/syscall.h /Applications/Xcode83-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/Kernel.framework/Headers/sys/syscall.h
--- /Applications/Xcode83-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/Kernel.framework/Headers/sys/syscall.h	2017-01-31 21:56:45.000000000 -0500
+++ /Applications/Xcode83-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/Kernel.framework/Headers/sys/syscall.h	2017-02-11 13:05:11.000000000 -0500
@@ -29,7 +29,7 @@
  * System call switch table.
  *
  * DO NOT EDIT-- this file is automatically generated.
- * created from /Library/Caches/com.apple.xbs/Sources/xnu/xnu-3789.50.195.1.1/bsd/kern/syscalls.master
+ * created from /Library/Caches/com.apple.xbs/Sources/xnu/xnu-3789.50.208/bsd/kern/syscalls.master
  */
 
 #ifndef _SYS_SYSCALL_H_
diff -ruN /Applications/Xcode83-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/Kernel.framework/Headers/sys/sysproto.h /Applications/Xcode83-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/Kernel.framework/Headers/sys/sysproto.h
--- /Applications/Xcode83-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/Kernel.framework/Headers/sys/sysproto.h	2017-01-31 21:56:45.000000000 -0500
+++ /Applications/Xcode83-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/Kernel.framework/Headers/sys/sysproto.h	2017-02-11 13:05:11.000000000 -0500
@@ -29,7 +29,7 @@
  * System call switch table.
  *
  * DO NOT EDIT-- this file is automatically generated.
- * created from /Library/Caches/com.apple.xbs/Sources/xnu/xnu-3789.50.195.1.1/bsd/kern/syscalls.master
+ * created from /Library/Caches/com.apple.xbs/Sources/xnu/xnu-3789.50.208/bsd/kern/syscalls.master
  */
 
 #ifndef _SYS_SYSPROTO_H_

```