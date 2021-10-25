#OpenScripting.framework

``` diff
diff -ruN /Applications/Xcode_13.0.0-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Carbon.framework/Frameworks/OpenScripting.framework/Headers/OSA.h /Applications/Xcode_13.1.0-rc.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Carbon.framework/Frameworks/OpenScripting.framework/Headers/OSA.h
--- /Applications/Xcode_13.0.0-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Carbon.framework/Frameworks/OpenScripting.framework/Headers/OSA.h	2021-08-07 05:19:55.000000000 -0400
+++ /Applications/Xcode_13.1.0-rc.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Carbon.framework/Frameworks/OpenScripting.framework/Headers/OSA.h	2021-09-18 08:42:54.000000000 -0400
@@ -146,6 +146,8 @@
 typedef CALLBACK_API( OSErr , OSASendProcPtr )(const AppleEvent *theAppleEvent, AppleEvent *reply, AESendMode sendMode, AESendPriority sendPriority, SInt32 timeOutInTicks, AEIdleUPP idleProc, AEFilterUPP filterProc, SRefCon refCon);
 typedef STACK_UPP_TYPE(OSACreateAppleEventProcPtr)              OSACreateAppleEventUPP;
 typedef STACK_UPP_TYPE(OSASendProcPtr)                          OSASendUPP;
+
+#if !__LP64__
 /*
  *  NewOSACreateAppleEventUPP()
  *  
@@ -228,6 +230,7 @@
   AEFilterUPP         filterProc,
   SRefCon             refCon,
   OSASendUPP          userUPP)                                __OSX_AVAILABLE_STARTING(__MAC_10_0, __IPHONE_NA);
+#endif
 
 #if __MACH__
   #ifdef __cplusplus
@@ -905,6 +908,7 @@
 */
 typedef CALLBACK_API( OSErr , OSAActiveProcPtr )(SRefCon refCon);
 typedef STACK_UPP_TYPE(OSAActiveProcPtr)                        OSAActiveUPP;
+#if !__LP64__
 /*
  *  NewOSAActiveUPP()
  *  
@@ -939,6 +943,7 @@
 InvokeOSAActiveUPP(
   SRefCon       refCon,
   OSAActiveUPP  userUPP)                                      __OSX_AVAILABLE_STARTING(__MAC_10_0, __IPHONE_NA);
+#endif
 
 #if __MACH__
   #ifdef __cplusplus

```