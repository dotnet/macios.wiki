#OSServices.framework

``` diff
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/CoreServices.framework/Frameworks/OSServices.framework/Headers/CSIdentity.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/CoreServices.framework/Frameworks/OSServices.framework/Headers/CSIdentity.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/CoreServices.framework/Frameworks/OSServices.framework/Headers/CSIdentity.h	2018-03-05 21:00:43.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/CoreServices.framework/Frameworks/OSServices.framework/Headers/CSIdentity.h	2018-05-19 00:10:53.000000000 -0700
@@ -20,16 +20,16 @@
 #endif
 
 #ifndef __CSIDENTITYBASE__
-#if TARGET_OS_IPHONE || TARGET_IPHONE_SIMULATOR
-#include <MobileCoreServices/CSIdentityBase.h>
+#if TARGET_OS_IPHONE && (TARGET_OS_EMBEDDED || TARGET_OS_SIMULATOR || !0)
+#include <CoreServices/CSIdentityBase.h>
 #else
 #include <OSServices/CSIdentityBase.h>
 #endif
 #endif
 
 #ifndef __CSIDENTITYAUTHORITY__
-#if TARGET_OS_IPHONE || TARGET_IPHONE_SIMULATOR
-#include <MobileCoreServices/CSIdentityAuthority.h>
+#if TARGET_OS_IPHONE && (TARGET_OS_EMBEDDED || TARGET_OS_SIMULATOR || !0)
+#include <CoreServices/CSIdentityAuthority.h>
 #else
 #include <OSServices/CSIdentityAuthority.h>
 #endif
@@ -41,14 +41,13 @@
 
 #ifndef __AUTHORIZATION__
 #include <Security/Security.h>
-#if !TARGET_OS_IPHONE && !TARGET_IPHONE_SIMULATOR
+#if TARGET_OS_OSX
 #include <Security/Authorization.h>
 #endif
 #endif
 
-
-
 #include <Availability.h>
+#include <ConditionalMacros.h>
 
 #if PRAGMA_ONCE
 #pragma once
@@ -1301,7 +1300,7 @@
  */
 
 
-#if !TARGET_OS_IPHONE && !TARGET_IPHONE_SIMULATOR
+#if TARGET_OS_OSX
 /*
  *  CSIdentityCommit()
  *  
@@ -1343,7 +1342,7 @@
   AuthorizationRef   authorization,       /* can be NULL */
   CFErrorRef *       error)               /* can be NULL */   __OSX_AVAILABLE_STARTING(__MAC_10_5,__IPHONE_NA);
 	
-#endif // !TARGET_OS_IPHONE && !TARGET_IPHONE_SIMULATOR
+#endif // TARGET_OS_OSX
 
 
 /*
@@ -1359,7 +1358,7 @@
 };
 
 
-typedef CALLBACK_API_C( void , CSIdentityStatusUpdatedCallback )(CSIdentityRef identity, CFIndex status, CFErrorRef error, void *info);
+typedef void (*CSIdentityStatusUpdatedCallback)(CSIdentityRef identity, CFIndex status, CFErrorRef error, void *info);
 
 /*
  *  CSIdentityClientContext
@@ -1413,7 +1412,7 @@
 typedef struct CSIdentityClientContext  CSIdentityClientContext;
 
 
-#if !TARGET_OS_IPHONE && !TARGET_IPHONE_SIMULATOR
+#if TARGET_OS_OSX
 /*
  *  CSIdentityCommitAsynchronously()
  *  
@@ -1465,7 +1464,7 @@
   CFRunLoopRef                     runLoop,
   CFStringRef                      runLoopMode,
   AuthorizationRef                 authorization)       /* can be NULL */ __OSX_AVAILABLE_STARTING(__MAC_10_5,__IPHONE_NA);
-#endif // !TARGET_OS_IPHONE && !TARGET_IPHONE_SIMULATOR
+#endif // TARGET_OS_OSX
 
 
 /*
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/CoreServices.framework/Frameworks/OSServices.framework/Headers/CSIdentityQuery.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/CoreServices.framework/Frameworks/OSServices.framework/Headers/CSIdentityQuery.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/CoreServices.framework/Frameworks/OSServices.framework/Headers/CSIdentityQuery.h	2018-03-05 21:00:43.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/CoreServices.framework/Frameworks/OSServices.framework/Headers/CSIdentityQuery.h	2018-05-19 00:10:53.000000000 -0700
@@ -477,7 +477,7 @@
  *    info:
  *      Any other information you want passed to the callback function
  */
-typedef CALLBACK_API_C( void , CSIdentityQueryReceiveEventCallback )(CSIdentityQueryRef query, CSIdentityQueryEvent event, CFArrayRef identities, CFErrorRef error, void *info);
+typedef void (*CSIdentityQueryReceiveEventCallback)(CSIdentityQueryRef query, CSIdentityQueryEvent event, CFArrayRef identities, CFErrorRef error, void *info);
 
 /*
  *  CSIdentityQueryClientContext
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/CoreServices.framework/Frameworks/OSServices.framework/Headers/OSServices.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/CoreServices.framework/Frameworks/OSServices.framework/Headers/OSServices.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/CoreServices.framework/Frameworks/OSServices.framework/Headers/OSServices.h	2018-03-05 21:00:43.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/CoreServices.framework/Frameworks/OSServices.framework/Headers/OSServices.h	2018-05-19 00:10:53.000000000 -0700
@@ -19,9 +19,11 @@
 #include <CoreFoundation/CoreFoundation.h>
 #endif
 
+#if TARGET_OS_OSX
 #ifndef __CARBONCORE__
 #include <CarbonCore/CarbonCore.h>
 #endif
+#endif
 
 #ifndef __CSIDENTITY__
 #include <OSServices/CSIdentity.h>
@@ -39,29 +41,41 @@
 #include <OSServices/CSIdentityQuery.h>
 #endif
 
+#if TARGET_OS_OSX
 #ifndef __ICONSTORAGE__
 #include <OSServices/IconStorage.h>
 #endif
+#endif
 
+#if TARGET_OS_OSX
 #ifndef __POWER__
 #include <OSServices/Power.h>
 #endif
+#endif
 
+#if TARGET_OS_OSX
 #ifndef __SECURITYCORE__
 #include <OSServices/SecurityCore.h>
 #endif
+#endif
 
+#if TARGET_OS_OSX
 #ifndef __WSMETHODINVOCATION__
 #include <OSServices/WSMethodInvocation.h>
 #endif
+#endif
 
+#if TARGET_OS_OSX
 #ifndef __WSPROTOCOLHANDLER__
 #include <OSServices/WSProtocolHandler.h>
 #endif
+#endif
 
+#if TARGET_OS_OSX
 #ifndef __WSTYPES__
 #include <OSServices/WSTypes.h>
 #endif
+#endif
 
 
 #endif /* __OSSERVICES__ */
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/CoreServices.framework/Frameworks/OSServices.framework/Headers/WSMethodInvocation.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/CoreServices.framework/Frameworks/OSServices.framework/Headers/WSMethodInvocation.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/CoreServices.framework/Frameworks/OSServices.framework/Headers/WSMethodInvocation.h	2018-03-05 21:00:43.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/CoreServices.framework/Frameworks/OSServices.framework/Headers/WSMethodInvocation.h	2018-05-19 00:10:53.000000000 -0700
@@ -527,8 +527,13 @@
  *    outRef:
  *      a CFDictionaryRef containing the result of the execution or a
  *      fault, and optional debug information.
+ *
+ *  Availability:
+ *    Mac OS X:         in version 10.2 and later but deprecated in 10.8
+ *    CarbonLib:        not available
+ *    Non-Carbon CFM:   not available
  */
-typedef CALLBACK_API( void , WSMethodInvocationCallBackProcPtr )(WSMethodInvocationRef invocation, void *info, CFDictionaryRef outRef);
+typedef void(*WSMethodInvocationCallBackProcPtr)(WSMethodInvocationRef invocation, void *info, CFDictionaryRef outRef) __OSX_AVAILABLE_BUT_DEPRECATED(__MAC_10_2,__MAC_10_8,__IPHONE_NA,__IPHONE_NA);
 
 	
 	
@@ -704,8 +709,13 @@
  *  Result:
  *    a CFStringRef containing valid XML.  The caller of this callback
  *    will release the string.
+ *
+ *  Availability:
+ *    Mac OS X:         in version 10.2 and later but deprecated in 10.8
+ *    CarbonLib:        not available
+ *    Non-Carbon CFM:   not available
  */
-typedef CALLBACK_API( CFStringRef , WSMethodInvocationSerializationProcPtr )(WSMethodInvocationRef invocation, CFTypeRef obj, void *info);
+typedef CFStringRef(*WSMethodInvocationSerializationProcPtr)(WSMethodInvocationRef invocation, CFTypeRef obj, void *info) __OSX_AVAILABLE_BUT_DEPRECATED(__MAC_10_2,__MAC_10_8,__IPHONE_NA,__IPHONE_NA);
 
 	
 	
@@ -779,8 +789,13 @@
  *  Result:
  *    a CFTypeRef representing the deserialized data, or NULL to allow
  *    the default deserializers to act.
+ *
+ *  Availability:
+ *    Mac OS X:         in version 10.2 and later but deprecated in 10.8
+ *    CarbonLib:        not available
+ *    Non-Carbon CFM:   not available
  */
-typedef CALLBACK_API( CFTypeRef , WSMethodInvocationDeserializationProcPtr )(WSMethodInvocationRef invocation, CFXMLTreeRef msgRoot, CFXMLTreeRef deserializeRoot, void *info);
+typedef CFTypeRef(*WSMethodInvocationDeserializationProcPtr)(WSMethodInvocationRef invocation, CFXMLTreeRef msgRoot, CFXMLTreeRef deserializeRoot, void *info) __OSX_AVAILABLE_BUT_DEPRECATED(__MAC_10_2,__MAC_10_8,__IPHONE_NA,__IPHONE_NA);
 
 	
 	
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/CoreServices.framework/Frameworks/OSServices.framework/Headers/WSProtocolHandler.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/CoreServices.framework/Frameworks/OSServices.framework/Headers/WSProtocolHandler.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/CoreServices.framework/Frameworks/OSServices.framework/Headers/WSProtocolHandler.h	2018-03-05 21:00:43.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/CoreServices.framework/Frameworks/OSServices.framework/Headers/WSProtocolHandler.h	2018-05-19 00:10:53.000000000 -0700
@@ -418,8 +418,13 @@
  *  Result:
  *    a CFStringRef containing valid XML.  The caller of this callback
  *    will release the string.
+ *
+ *  Availability:
+ *    Mac OS X:         in version 10.3 and later but deprecated in 10.8
+ *    CarbonLib:        not available
+ *    Non-Carbon CFM:   not available
  */
-typedef CALLBACK_API( CFStringRef , WSProtocolHandlerSerializationProcPtr )(WSProtocolHandlerRef protocol, CFTypeRef obj, void *info);
+typedef CFStringRef(*WSProtocolHandlerSerializationProcPtr)(WSProtocolHandlerRef protocol, CFTypeRef obj, void *info)__OSX_AVAILABLE_BUT_DEPRECATED(__MAC_10_3,__MAC_10_8,__IPHONE_NA,__IPHONE_NA);
 
 	
 	
@@ -494,8 +499,13 @@
  *  Result:
  *    a CFTypeRef representing the deserialized data, or NULL to allow
  *    the default deserializers to act.
+ *
+ *  Availability:
+ *    Mac OS X:         in version 10.3 and later but deprecated in 10.8
+ *    CarbonLib:        not available
+ *    Non-Carbon CFM:   not available
  */
-typedef CALLBACK_API( CFTypeRef , WSProtocolHandlerDeserializationProcPtr )(WSProtocolHandlerRef protocol, CFXMLTreeRef msgRoot, CFXMLTreeRef deserializeRoot, void *info);
+typedef CFTypeRef(*WSProtocolHandlerDeserializationProcPtr)(WSProtocolHandlerRef protocol, CFXMLTreeRef msgRoot, CFXMLTreeRef deserializeRoot, void *info)__OSX_AVAILABLE_BUT_DEPRECATED(__MAC_10_3,__MAC_10_8,__IPHONE_NA,__IPHONE_NA);
 
 	
 	
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/CoreServices.framework/Frameworks/OSServices.framework/Headers/WSTypes.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/CoreServices.framework/Frameworks/OSServices.framework/Headers/WSTypes.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/CoreServices.framework/Frameworks/OSServices.framework/Headers/WSTypes.h	2018-03-05 21:00:43.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/CoreServices.framework/Frameworks/OSServices.framework/Headers/WSTypes.h	2018-05-19 00:10:53.000000000 -0700
@@ -120,9 +120,9 @@
 };
 typedef enum WSTypeID WSTypeID;
 
-typedef CALLBACK_API( void *, WSClientContextRetainCallBackProcPtr )(void * info);
-typedef CALLBACK_API( void , WSClientContextReleaseCallBackProcPtr )(void * info);
-typedef CALLBACK_API( CFStringRef , WSClientContextCopyDescriptionCallBackProcPtr )(void * info);
+typedef void *(*WSClientContextRetainCallBackProcPtr)(void * info) __OSX_AVAILABLE_BUT_DEPRECATED(__MAC_10_2,__MAC_10_8,__IPHONE_NA,__IPHONE_NA);
+typedef void (*WSClientContextReleaseCallBackProcPtr)(void * info) __OSX_AVAILABLE_BUT_DEPRECATED(__MAC_10_2,__MAC_10_8,__IPHONE_NA,__IPHONE_NA);
+typedef CFStringRef (*WSClientContextCopyDescriptionCallBackProcPtr)(void * info) __OSX_AVAILABLE_BUT_DEPRECATED(__MAC_10_2,__MAC_10_8,__IPHONE_NA,__IPHONE_NA);
 
 /*
  *  WSClientContext
@@ -160,7 +160,7 @@
    */
   WSClientContextCopyDescriptionCallBackProcPtr  copyDescription;
 };
-typedef struct WSClientContext          WSClientContext;
+typedef struct WSClientContext          WSClientContext __OSX_AVAILABLE_BUT_DEPRECATED(__MAC_10_2,__MAC_10_8,__IPHONE_NA,__IPHONE_NA);
 /*
     Web Service protocol types.  These constant strings specify the type
     of web service method invocation created.  These are passed to

```