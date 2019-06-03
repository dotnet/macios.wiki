#NetFS.framework

``` diff
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/NetFS.framework/Headers/NetFS.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/NetFS.framework/Headers/NetFS.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/NetFS.framework/Headers/NetFS.h	2018-08-17 18:53:47.000000000 -0400
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/NetFS.framework/Headers/NetFS.h	2019-05-18 20:34:25.000000000 -0400
@@ -9,9 +9,13 @@
 #include <CoreFoundation/CoreFoundation.h>
 
 #ifdef __cplusplus
-extern "C" {
+#define NETFS_EXPORT    extern "C" __attribute__((visibility ("default")))
+#else
+#define NETFS_EXPORT    extern __attribute__((visibility ("default")))
 #endif
 
+API_UNAVAILABLE_BEGIN(ios, tvos, watchos)
+
 typedef SInt32 netfsError;
 
 /*
@@ -245,7 +249,6 @@
 //#define kNetFSMountedByKerberosKey	CFSTR("MountedByKerberos")	/* defined for OpenSession above */
 //#define kNetFSMountedMultiUserKey	CFSTR("MountedMultiUser")	/* defined for OpenSession above */
 
-
 /*
  ********************************
  *
@@ -304,7 +307,7 @@
  *	kNetAuthErrorAlreadyClosed	-6005
  *
  */
-int
+NETFS_EXPORT int
 NetFSMountURLSync(
 	CFURLRef url,				// URL to mount, e.g. nfs://server/path
 	CFURLRef mountpath,			// Path for the mountpoint
@@ -333,7 +336,7 @@
  *
  * The return result is as described above for NetFSMountURLSync().
  */
-int
+NETFS_EXPORT int
 NetFSMountURLAsync(
 	CFURLRef url,				// URL to mount, e.g. nfs://server/path
 	CFURLRef mountpath,			// Path for the mountpoint
@@ -350,7 +353,7 @@
  * The AsyncRequestID is that returned by NetFSMountURLAsync().
  * The NetFSMountURLBlock is not called.
  */
-int
+NETFS_EXPORT int
 NetFSMountURLCancel(AsyncRequestID requestID) 	__OSX_AVAILABLE_STARTING(__MAC_10_8, __IPHONE_NA);
 
 /*
@@ -395,7 +398,7 @@
  * responds first, it may lose out if a protocol earlier in the list
  * responds within the timeout.
  */
-CFStringRef
+NETFS_EXPORT CFStringRef
 NetFSMountURLProbe(CFStringRef hostname);
         
 /*
@@ -406,11 +409,9 @@
  * The return value is a CFURLRef of the server, or NULL if localPathURL
  * isn't a mounted network share.
  */
-CFURLRef
+NETFS_EXPORT CFURLRef
 NetFSCopyURLForRemountingVolume(CFURLRef localPathURL);
 
-#ifdef __cplusplus
-}
-#endif
+API_UNAVAILABLE_END
 
 #endif /* !_NETFS_H_ */
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/NetFS.framework/Headers/NetFSPlugin.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/NetFS.framework/Headers/NetFSPlugin.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/NetFS.framework/Headers/NetFSPlugin.h	2018-08-17 18:53:47.000000000 -0400
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/NetFS.framework/Headers/NetFSPlugin.h	2019-05-18 20:34:25.000000000 -0400
@@ -4,10 +4,10 @@
  *  Copyright (c) 2008-2009 Apple Inc. All rights reserved.
  */
 
-#include <CoreFoundation/CoreFoundation.h>
+#include <NetFS/NetFS.h>
 #include <CoreFoundation/CFPlugInCOM.h>
 
-#include <NetFS/NetFS.h>
+API_UNAVAILABLE_BEGIN(ios, tvos, watchos)
 
 /* NetFS Type UUID: 02FE7D14-4E91-481E-946C-CE233C798CC0 */
 #define kNetFSTypeID (CFUUIDGetConstantUUIDWithBytes(NULL, 0x02, 0xfe, 0x7d, 0x14, 0x4e, 0x91, 0x48, 0x1e, 0x94, 0x6c, 0xce, 0x23, 0x3c, 0x79, 0x8c, 0xc0))
@@ -15,10 +15,6 @@
 /* NetFS Interface UUID: 8F34B6C4-F2E4-4ECD-8625-E5665811DE37 */
 #define kfs_NetFSMountInterfaceID_V1 (CFUUIDGetConstantUUIDWithBytes(NULL, 0x8f, 0x34, 0xb6, 0xc4, 0xf2, 0xe4, 0x4e, 0xcd, 0x86, 0x25, 0xe5, 0x66, 0x58, 0x11, 0xde, 0x37))
 
-#ifdef __cplusplus
-extern "C" {
-#endif
-
 typedef struct NetFSMountInterface_V1 {
     IUNKNOWN_C_GUTS;
     netfsError (*CreateSessionRef)(void **out_SessionRef);
@@ -50,13 +46,12 @@
     UInt32 _refCount;
 } NetFSInterface;
 
-ULONG NetFSInterface_AddRef(void *);
-ULONG NetFSInterface_Release(void *);
-NetFSInterface *NetFS_CreateInterface(CFUUIDRef factoryID, void *interfaceFTbl);
+NETFS_EXPORT ULONG NetFSInterface_AddRef(void *);
+NETFS_EXPORT ULONG NetFSInterface_Release(void *);
+NETFS_EXPORT NetFSInterface *NetFS_CreateInterface(CFUUIDRef factoryID, void *interfaceFTbl);
 
 /* this cannot be called from a plugin! */
-HRESULT NetFSQueryInterface(void *, REFIID iid, LPVOID *ppv);
+NETFS_EXPORT HRESULT NetFSQueryInterface(void *, REFIID iid, LPVOID *ppv);
+
+API_UNAVAILABLE_END
 
-#ifdef __cplusplus
-}
-#endif
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/NetFS.framework/Headers/NetFSUtil.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/NetFS.framework/Headers/NetFSUtil.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/NetFS.framework/Headers/NetFSUtil.h	2018-08-17 18:53:47.000000000 -0400
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/NetFS.framework/Headers/NetFSUtil.h	2019-05-18 20:34:25.000000000 -0400
@@ -4,19 +4,17 @@
  *  Copyright (c) 2007-2009 Apple Inc. All rights reserved.
  */
 
-#include <CoreFoundation/CoreFoundation.h>
-
-#ifdef __cplusplus
-extern "C" {
-#endif
+#include <NetFS/NetFS.h>
 
 /*
  * Get a C string from a CFStringRef.
  * The string is allocated with malloc(), and must be freed when it's
  * no longer needed.
  */
-extern char *NetFSCFStringtoCString(CFStringRef);
 
-#ifdef __cplusplus
-}
-#endif
+API_UNAVAILABLE_BEGIN(ios, tvos, watchos)
+
+NETFS_EXPORT char *NetFSCFStringtoCString(CFStringRef);
+
+API_UNAVAILABLE_END
+

```