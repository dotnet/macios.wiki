#DiskArbitration.framework

``` diff
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DiskArbitration.framework/Headers/DASession.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DiskArbitration.framework/Headers/DASession.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DiskArbitration.framework/Headers/DASession.h	2020-02-29 02:13:24.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DiskArbitration.framework/Headers/DASession.h	2020-06-06 06:04:21.000000000 -0400
@@ -134,16 +134,6 @@
 
 extern void DAApprovalSessionUnscheduleFromRunLoop( DAApprovalSessionRef session, CFRunLoopRef runLoop, CFStringRef runLoopMode ) CF_SWIFT_UNAVAILABLE( "Use DASessionSetDispatchQueue instead" );
 
-/*
- * Helper functions used by framework for storing callback information in the session's register dictionary
- *
- */
-extern CFMutableDictionaryRef DACallbackCreate( CFAllocatorRef   allocator, mach_vm_offset_t address, mach_vm_offset_t context);
-extern SInt32 DAAddCallbackToSession(DASessionRef session, CFMutableDictionaryRef callback);
-extern void DARemoveCallbackFromSessionWithKey(DASessionRef session, SInt32 index);
-extern SInt32 DARemoveCallbackFromSession(DASessionRef session, mach_vm_offset_t address, mach_vm_offset_t context);
-extern CFMutableDictionaryRef DAGetCallbackFromSession(DASessionRef session, SInt32 index);
-
 #endif /* !__DISKARBITRATIOND__ */
 
 CF_IMPLICIT_BRIDGING_DISABLED
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DiskArbitration.framework/Headers/DiskArbitration.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DiskArbitration.framework/Headers/DiskArbitration.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DiskArbitration.framework/Headers/DiskArbitration.h	2020-02-29 02:13:24.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/DiskArbitration.framework/Headers/DiskArbitration.h	2020-06-06 06:04:21.000000000 -0400
@@ -243,6 +243,8 @@
  * @param      disk      The disk object.
  * @param      dissenter A dissenter object on failure or NULL on success.
  * @param      context   The user-defined context parameter given to the mount function.
+ * @discussion
+ * If the disk is already mounted, then status code in the dissenter object will be set to kDAReturnBusy
  */
 
 typedef void ( *DADiskMountCallback )( DADiskRef disk, DADissenterRef __nullable dissenter, void * __nullable context );
@@ -279,7 +281,7 @@
                                       DADiskMountOptions             options,
                                       DADiskMountCallback __nullable callback,
                                       void * __nullable              context,
-                                      CFStringRef                    arguments[] );
+                                      CFStringRef __nullable         arguments[_Nullable] );
 
 /*!
  * @typedef    DADiskMountApprovalCallback

```