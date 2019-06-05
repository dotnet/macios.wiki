#OSServices.framework

``` diff
diff -ruN /tmp/70810-24984/CoreServices.framework/Frameworks/OSServices.framework/Headers/CSIdentity.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreServices.framework/Frameworks/OSServices.framework/Headers/CSIdentity.h
--- /tmp/70810-24984/CoreServices.framework/Frameworks/OSServices.framework/Headers/CSIdentity.h	2019-06-05 16:45:32.000000000 -0700
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreServices.framework/Frameworks/OSServices.framework/Headers/CSIdentity.h	2019-06-01 13:49:34.000000000 -0700
@@ -20,7 +20,7 @@
 #endif
 
 #ifndef __CSIDENTITYBASE__
-#if TARGET_OS_IPHONE && (TARGET_OS_EMBEDDED || TARGET_OS_SIMULATOR || !0)
+#if TARGET_OS_IPHONE && (TARGET_OS_EMBEDDED || TARGET_OS_SIMULATOR || !TARGET_OS_UIKITFORMAC)
 #include <CoreServices/CSIdentityBase.h>
 #else
 #include <OSServices/CSIdentityBase.h>
@@ -28,7 +28,7 @@
 #endif
 
 #ifndef __CSIDENTITYAUTHORITY__
-#if TARGET_OS_IPHONE && (TARGET_OS_EMBEDDED || TARGET_OS_SIMULATOR || !0)
+#if TARGET_OS_IPHONE && (TARGET_OS_EMBEDDED || TARGET_OS_SIMULATOR || !TARGET_OS_UIKITFORMAC)
 #include <CoreServices/CSIdentityAuthority.h>
 #else
 #include <OSServices/CSIdentityAuthority.h>
@@ -116,7 +116,7 @@
  *    CarbonLib:        not available
  *    Non-Carbon CFM:   not available
  */
-extern const CFStringRef kCSIdentityGeneratePosixName                __OSX_AVAILABLE_STARTING(__MAC_10_5,__IPHONE_NA);
+extern const CFStringRef kCSIdentityGeneratePosixName                API_AVAILABLE( macos(10.5) ) API_UNAVAILABLE( ios, tvos, watchos );
 
 
 /*
@@ -182,7 +182,7 @@
  *    Non-Carbon CFM:   not available
  */
 extern CFTypeID 
-CSIdentityGetTypeID(void)                                     __OSX_AVAILABLE_STARTING(__MAC_10_5,__IPHONE_5_0);
+CSIdentityGetTypeID(void)                                     API_AVAILABLE( ios(5.0), macos(10.5), tvos(9.0), watchos(1.0) );
 
 
 
@@ -250,7 +250,7 @@
   CFStringRef              fullName,
   CFStringRef              posixName,
   CSIdentityFlags          flags,
-  CSIdentityAuthorityRef   authority)                         __OSX_AVAILABLE_STARTING(__MAC_10_5,__IPHONE_NA);
+  CSIdentityAuthorityRef   authority)                         API_AVAILABLE( macos(10.5) ) API_UNAVAILABLE( ios, tvos, watchos );
 
 
 
@@ -283,7 +283,7 @@
 extern CSIdentityRef 
 CSIdentityCreateCopy(
   CFAllocatorRef   allocator,
-  CSIdentityRef    identity)                                  __OSX_AVAILABLE_STARTING(__MAC_10_5,__IPHONE_5_0);
+  CSIdentityRef    identity)                                  API_AVAILABLE( ios(5.0), macos(10.5), tvos(9.0), watchos(1.0) );
 
 
 
@@ -315,7 +315,7 @@
  *    Non-Carbon CFM:   not available
  */
 extern CSIdentityClass 
-CSIdentityGetClass(CSIdentityRef identity)                    __OSX_AVAILABLE_STARTING(__MAC_10_5,__IPHONE_5_0);
+CSIdentityGetClass(CSIdentityRef identity)                    API_AVAILABLE( ios(5.0), macos(10.5), tvos(9.0), watchos(1.0) );
 
 
 
@@ -342,7 +342,7 @@
  *    Non-Carbon CFM:   not available
  */
 extern CSIdentityAuthorityRef 
-CSIdentityGetAuthority(CSIdentityRef identity)                __OSX_AVAILABLE_STARTING(__MAC_10_5,__IPHONE_5_0);
+CSIdentityGetAuthority(CSIdentityRef identity)                API_AVAILABLE( ios(5.0), macos(10.5), tvos(9.0), watchos(1.0) );
 
 
 
@@ -370,7 +370,7 @@
  *    Non-Carbon CFM:   not available
  */
 extern CFUUIDRef 
-CSIdentityGetUUID(CSIdentityRef identity)                     __OSX_AVAILABLE_STARTING(__MAC_10_5,__IPHONE_NA);
+CSIdentityGetUUID(CSIdentityRef identity)                     API_AVAILABLE( macos(10.5) ) API_UNAVAILABLE( ios, tvos, watchos );
 
 
 
@@ -402,7 +402,7 @@
  *    Non-Carbon CFM:   not available
  */
 extern CFStringRef 
-CSIdentityGetFullName(CSIdentityRef identity)                 __OSX_AVAILABLE_STARTING(__MAC_10_5,__IPHONE_5_0);
+CSIdentityGetFullName(CSIdentityRef identity)                 API_AVAILABLE( ios(5.0), macos(10.5), tvos(9.0), watchos(1.0) );
 
 
 
@@ -429,7 +429,7 @@
  *    Non-Carbon CFM:   not available
  */
 extern id_t 
-CSIdentityGetPosixID(CSIdentityRef identity)                  __OSX_AVAILABLE_STARTING(__MAC_10_5,__IPHONE_NA);
+CSIdentityGetPosixID(CSIdentityRef identity)                  API_AVAILABLE( macos(10.5) ) API_UNAVAILABLE( ios, tvos, watchos );
 
 
 
@@ -462,7 +462,7 @@
  *    Non-Carbon CFM:   not available
  */
 extern CFStringRef 
-CSIdentityGetPosixName(CSIdentityRef identity)                __OSX_AVAILABLE_STARTING(__MAC_10_5,__IPHONE_5_0);
+CSIdentityGetPosixName(CSIdentityRef identity)                API_AVAILABLE( ios(5.0), macos(10.5), tvos(9.0), watchos(1.0) );
 
 
 
@@ -491,7 +491,7 @@
  *    Non-Carbon CFM:   not available
  */
 extern CFStringRef 
-CSIdentityGetEmailAddress(CSIdentityRef identity)             __OSX_AVAILABLE_STARTING(__MAC_10_5,__IPHONE_NA);
+CSIdentityGetEmailAddress(CSIdentityRef identity)             API_AVAILABLE( macos(10.5) ) API_UNAVAILABLE( ios, tvos, watchos );
 
 
 
@@ -521,7 +521,7 @@
  *    Non-Carbon CFM:   not available
  */
 extern CFURLRef 
-CSIdentityGetImageURL(CSIdentityRef identity)                 __OSX_AVAILABLE_STARTING(__MAC_10_5,__IPHONE_NA);
+CSIdentityGetImageURL(CSIdentityRef identity)                 API_AVAILABLE( macos(10.5) ) API_UNAVAILABLE( ios, tvos, watchos );
 
 
 
@@ -550,7 +550,7 @@
  *    Non-Carbon CFM:   not available
  */
 extern CFDataRef 
-CSIdentityGetImageData(CSIdentityRef identity)                __OSX_AVAILABLE_STARTING(__MAC_10_5,__IPHONE_NA);
+CSIdentityGetImageData(CSIdentityRef identity)                API_AVAILABLE( macos(10.5) ) API_UNAVAILABLE( ios, tvos, watchos );
 
 
 
@@ -579,7 +579,7 @@
  *    Non-Carbon CFM:   not available
  */
 extern CFStringRef 
-CSIdentityGetImageDataType(CSIdentityRef identity)            __OSX_AVAILABLE_STARTING(__MAC_10_5,__IPHONE_NA);
+CSIdentityGetImageDataType(CSIdentityRef identity)            API_AVAILABLE( macos(10.5) ) API_UNAVAILABLE( ios, tvos, watchos );
 
 
 
@@ -614,7 +614,7 @@
  *    Non-Carbon CFM:   not available
  */
 extern CFArrayRef 
-CSIdentityGetAliases(CSIdentityRef identity)                  __OSX_AVAILABLE_STARTING(__MAC_10_5,__IPHONE_NA);
+CSIdentityGetAliases(CSIdentityRef identity)                  API_AVAILABLE( macos(10.5) ) API_UNAVAILABLE( ios, tvos, watchos );
 
 
 
@@ -647,7 +647,7 @@
 extern Boolean 
 CSIdentityIsMemberOfGroup(
   CSIdentityRef   identity,
-  CSIdentityRef   group)                                      __OSX_AVAILABLE_STARTING(__MAC_10_5,__IPHONE_NA);
+  CSIdentityRef   group)                                      API_AVAILABLE( macos(10.5) ) API_UNAVAILABLE( ios, tvos, watchos );
 
 
 
@@ -674,7 +674,7 @@
  *    Non-Carbon CFM:   not available
  */
 extern Boolean 
-CSIdentityIsHidden(CSIdentityRef identity)                    __OSX_AVAILABLE_STARTING(__MAC_10_5,__IPHONE_NA);
+CSIdentityIsHidden(CSIdentityRef identity)                    API_AVAILABLE( macos(10.5) ) API_UNAVAILABLE( ios, tvos, watchos );
 
 
 
@@ -719,7 +719,7 @@
 extern CFDataRef 
 CSIdentityCreatePersistentReference(
   CFAllocatorRef   allocator,
-  CSIdentityRef    identity)                                  __OSX_AVAILABLE_STARTING(__MAC_10_5,__IPHONE_5_0);
+  CSIdentityRef    identity)                                  API_AVAILABLE( ios(5.0), macos(10.5), tvos(9.0), watchos(1.0) );
 
 
 
@@ -758,7 +758,7 @@
  *    Non-Carbon CFM:   not available
  */
 extern Boolean 
-CSIdentityIsEnabled(CSIdentityRef user)                       __OSX_AVAILABLE_STARTING(__MAC_10_5,__IPHONE_NA);
+CSIdentityIsEnabled(CSIdentityRef user)                       API_AVAILABLE( macos(10.5) ) API_UNAVAILABLE( ios, tvos, watchos );
 
 
 
@@ -790,7 +790,7 @@
 extern Boolean 
 CSIdentityAuthenticateUsingPassword(
   CSIdentityRef   user,
-  CFStringRef     password)                                   __OSX_AVAILABLE_STARTING(__MAC_10_5,__IPHONE_NA);
+  CFStringRef     password)                                   API_AVAILABLE( macos(10.5) ) API_UNAVAILABLE( ios, tvos, watchos );
 
 
 
@@ -823,7 +823,7 @@
  *    Non-Carbon CFM:   not available
  */
 extern SecCertificateRef 
-CSIdentityGetCertificate(CSIdentityRef user)                  __OSX_AVAILABLE_STARTING(__MAC_10_5,__IPHONE_NA);
+CSIdentityGetCertificate(CSIdentityRef user)                  API_AVAILABLE( macos(10.5) ) API_UNAVAILABLE( ios, tvos, watchos );
 
 
 
@@ -866,7 +866,7 @@
 extern CSIdentityQueryRef 
 CSIdentityCreateGroupMembershipQuery(
   CFAllocatorRef   allocator,
-  CSIdentityRef    group)                                     __OSX_AVAILABLE_STARTING(__MAC_10_5,__IPHONE_NA);
+  CSIdentityRef    group)                                     API_AVAILABLE( macos(10.5) ) API_UNAVAILABLE( ios, tvos, watchos );
 
 
 
@@ -904,7 +904,7 @@
 extern void 
 CSIdentitySetFullName(
   CSIdentityRef   identity,
-  CFStringRef     fullName)                                   __OSX_AVAILABLE_STARTING(__MAC_10_5,__IPHONE_NA);
+  CFStringRef     fullName)                                   API_AVAILABLE( macos(10.5) ) API_UNAVAILABLE( ios, tvos, watchos );
 
 
 
@@ -937,7 +937,7 @@
 extern void 
 CSIdentitySetEmailAddress(
   CSIdentityRef   identity,
-  CFStringRef     emailAddress)       /* can be NULL */       __OSX_AVAILABLE_STARTING(__MAC_10_5,__IPHONE_NA);
+  CFStringRef     emailAddress)       /* can be NULL */       API_AVAILABLE( macos(10.5) ) API_UNAVAILABLE( ios, tvos, watchos );
 
 
 
@@ -970,7 +970,7 @@
 extern void 
 CSIdentitySetImageURL(
   CSIdentityRef   identity,
-  CFURLRef        url)            /* can be NULL */           __OSX_AVAILABLE_STARTING(__MAC_10_5,__IPHONE_NA);
+  CFURLRef        url)            /* can be NULL */           API_AVAILABLE( macos(10.5) ) API_UNAVAILABLE( ios, tvos, watchos );
 
 
 
@@ -1007,7 +1007,7 @@
 CSIdentitySetImageData(
   CSIdentityRef   identity,
   CFDataRef       imageData,           /* can be NULL */
-  CFStringRef     imageDataType)       /* can be NULL */      __OSX_AVAILABLE_STARTING(__MAC_10_5,__IPHONE_NA);
+  CFStringRef     imageDataType)       /* can be NULL */      API_AVAILABLE( macos(10.5) ) API_UNAVAILABLE( ios, tvos, watchos );
 
 
 
@@ -1039,7 +1039,7 @@
 extern void 
 CSIdentityAddAlias(
   CSIdentityRef   identity,
-  CFStringRef     alias)                                      __OSX_AVAILABLE_STARTING(__MAC_10_5,__IPHONE_NA);
+  CFStringRef     alias)                                      API_AVAILABLE( macos(10.5) ) API_UNAVAILABLE( ios, tvos, watchos );
 
 
 
@@ -1071,7 +1071,7 @@
 extern void 
 CSIdentityRemoveAlias(
   CSIdentityRef   identity,
-  CFStringRef     alias)                                      __OSX_AVAILABLE_STARTING(__MAC_10_5,__IPHONE_NA);
+  CFStringRef     alias)                                      API_AVAILABLE( macos(10.5) ) API_UNAVAILABLE( ios, tvos, watchos );
 
 
 
@@ -1110,7 +1110,7 @@
 extern void 
 CSIdentityAddMember(
   CSIdentityRef   group,
-  CSIdentityRef   member)                                     __OSX_AVAILABLE_STARTING(__MAC_10_5,__IPHONE_NA);
+  CSIdentityRef   member)                                     API_AVAILABLE( macos(10.5) ) API_UNAVAILABLE( ios, tvos, watchos );
 
 
 
@@ -1142,7 +1142,7 @@
 extern void 
 CSIdentityRemoveMember(
   CSIdentityRef   group,
-  CSIdentityRef   member)                                     __OSX_AVAILABLE_STARTING(__MAC_10_5,__IPHONE_NA);
+  CSIdentityRef   member)                                     API_AVAILABLE( macos(10.5) ) API_UNAVAILABLE( ios, tvos, watchos );
 
 
 
@@ -1184,7 +1184,7 @@
 extern void 
 CSIdentitySetIsEnabled(
   CSIdentityRef   user,
-  Boolean         isEnabled)                                  __OSX_AVAILABLE_STARTING(__MAC_10_5,__IPHONE_NA);
+  Boolean         isEnabled)                                  API_AVAILABLE( macos(10.5) ) API_UNAVAILABLE( ios, tvos, watchos );
 
 
 
@@ -1220,7 +1220,7 @@
 extern void 
 CSIdentitySetPassword(
   CSIdentityRef   user,
-  CFStringRef     password)       /* can be NULL */           __OSX_AVAILABLE_STARTING(__MAC_10_5,__IPHONE_NA);
+  CFStringRef     password)       /* can be NULL */           API_AVAILABLE( macos(10.5) ) API_UNAVAILABLE( ios, tvos, watchos );
 
 
 
@@ -1256,7 +1256,7 @@
 extern void 
 CSIdentitySetCertificate(
   CSIdentityRef       user,
-  SecCertificateRef   certificate)       /* can be NULL */    __OSX_AVAILABLE_STARTING(__MAC_10_5,__IPHONE_NA);
+  SecCertificateRef   certificate)       /* can be NULL */    API_AVAILABLE( macos(10.5) ) API_UNAVAILABLE( ios, tvos, watchos );
 
 
 
@@ -1288,7 +1288,7 @@
  *    Non-Carbon CFM:   not available
  */
 extern void 
-CSIdentityDelete(CSIdentityRef identity)                      __OSX_AVAILABLE_STARTING(__MAC_10_5,__IPHONE_NA);
+CSIdentityDelete(CSIdentityRef identity)                      API_AVAILABLE( macos(10.5) ) API_UNAVAILABLE( ios, tvos, watchos );
 
 
 
@@ -1340,7 +1340,7 @@
 CSIdentityCommit(
   CSIdentityRef      identity,
   AuthorizationRef   authorization,       /* can be NULL */
-  CFErrorRef *       error)               /* can be NULL */   __OSX_AVAILABLE_STARTING(__MAC_10_5,__IPHONE_NA);
+  CFErrorRef *       error)               /* can be NULL */   API_AVAILABLE( macos(10.5) ) API_UNAVAILABLE( ios, tvos, watchos );
 	
 #endif // TARGET_OS_OSX
 
@@ -1463,7 +1463,7 @@
   const CSIdentityClientContext *  clientContext,
   CFRunLoopRef                     runLoop,
   CFStringRef                      runLoopMode,
-  AuthorizationRef                 authorization)       /* can be NULL */ __OSX_AVAILABLE_STARTING(__MAC_10_5,__IPHONE_NA);
+  AuthorizationRef                 authorization)       /* can be NULL */ API_AVAILABLE( macos(10.5) ) API_UNAVAILABLE( ios, tvos, watchos );
 #endif // TARGET_OS_OSX
 
 
@@ -1490,7 +1490,7 @@
  *    Non-Carbon CFM:   not available
  */
 extern Boolean 
-CSIdentityIsCommitting(CSIdentityRef identity)                __OSX_AVAILABLE_STARTING(__MAC_10_5,__IPHONE_NA);
+CSIdentityIsCommitting(CSIdentityRef identity)                API_AVAILABLE( macos(10.5) ) API_UNAVAILABLE( ios, tvos, watchos );
 
 
 
@@ -1521,7 +1521,7 @@
  *    Non-Carbon CFM:   not available
  */
 extern void 
-CSIdentityRemoveClient(CSIdentityRef identity)                __OSX_AVAILABLE_STARTING(__MAC_10_5,__IPHONE_NA);
+CSIdentityRemoveClient(CSIdentityRef identity)                API_AVAILABLE( macos(10.5) ) API_UNAVAILABLE( ios, tvos, watchos );
 
 
 
diff -ruN /tmp/70810-24984/CoreServices.framework/Frameworks/OSServices.framework/Headers/CSIdentityAuthority.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreServices.framework/Frameworks/OSServices.framework/Headers/CSIdentityAuthority.h
--- /tmp/70810-24984/CoreServices.framework/Frameworks/OSServices.framework/Headers/CSIdentityAuthority.h	2019-06-05 16:45:32.000000000 -0700
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreServices.framework/Frameworks/OSServices.framework/Headers/CSIdentityAuthority.h	2019-05-24 21:36:44.000000000 -0700
@@ -58,7 +58,7 @@
  *    Non-Carbon CFM:   not available
  */
 extern CFTypeID 
-CSIdentityAuthorityGetTypeID(void)                            __OSX_AVAILABLE_STARTING(__MAC_10_5,__IPHONE_5_0);
+CSIdentityAuthorityGetTypeID(void)                            API_AVAILABLE( ios(5.0), macos(10.5), tvos(9.0), watchos(1.0) );
 
 
 
@@ -86,7 +86,7 @@
  *    Non-Carbon CFM:   not available
  */
 extern CSIdentityAuthorityRef 
-CSGetDefaultIdentityAuthority(void)                           __OSX_AVAILABLE_STARTING(__MAC_10_5,__IPHONE_NA);
+CSGetDefaultIdentityAuthority(void)                           API_AVAILABLE( macos(10.5) ) API_UNAVAILABLE( ios, tvos, watchos );
 
 
 
@@ -109,7 +109,7 @@
  *    Non-Carbon CFM:   not available
  */
 extern CSIdentityAuthorityRef 
-CSGetLocalIdentityAuthority(void)                             __OSX_AVAILABLE_STARTING(__MAC_10_5,__IPHONE_NA);
+CSGetLocalIdentityAuthority(void)                             API_AVAILABLE( macos(10.5) ) API_UNAVAILABLE( ios, tvos, watchos );
 
 
 
@@ -137,7 +137,7 @@
  *    Non-Carbon CFM:   not available
  */
 extern CSIdentityAuthorityRef 
-CSGetManagedIdentityAuthority(void)                           __OSX_AVAILABLE_STARTING(__MAC_10_5,__IPHONE_NA);
+CSGetManagedIdentityAuthority(void)                           API_AVAILABLE( macos(10.5) ) API_UNAVAILABLE( ios, tvos, watchos );
 
 
 
@@ -164,7 +164,7 @@
  *    Non-Carbon CFM:   not available
  */
 extern CFStringRef 
-CSIdentityAuthorityCopyLocalizedName(CSIdentityAuthorityRef authority) __OSX_AVAILABLE_STARTING(__MAC_10_5,__IPHONE_5_0);
+CSIdentityAuthorityCopyLocalizedName(CSIdentityAuthorityRef authority) API_AVAILABLE( ios(5.0), macos(10.5), tvos(9.0), watchos(1.0) );
 
 
 
diff -ruN /tmp/70810-24984/CoreServices.framework/Frameworks/OSServices.framework/Headers/CSIdentityBase.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreServices.framework/Frameworks/OSServices.framework/Headers/CSIdentityBase.h
--- /tmp/70810-24984/CoreServices.framework/Frameworks/OSServices.framework/Headers/CSIdentityBase.h	2019-06-05 16:45:32.000000000 -0700
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreServices.framework/Frameworks/OSServices.framework/Headers/CSIdentityBase.h	2019-05-24 21:36:43.000000000 -0700
@@ -48,7 +48,7 @@
  *    CarbonLib:        not available
  *    Non-Carbon CFM:   not available
  */
-extern const CFStringRef kCSIdentityErrorDomain							__OSX_AVAILABLE_STARTING( __MAC_10_5,__IPHONE_5_0 ); 
+extern const CFStringRef kCSIdentityErrorDomain							API_AVAILABLE( ios(5.0 ), macos(10.5), tvos(9.0), watchos(4.0) ); 
 
 /*
  *  CSIdentity error codes
diff -ruN /tmp/70810-24984/CoreServices.framework/Frameworks/OSServices.framework/Headers/CSIdentityQuery.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreServices.framework/Frameworks/OSServices.framework/Headers/CSIdentityQuery.h
--- /tmp/70810-24984/CoreServices.framework/Frameworks/OSServices.framework/Headers/CSIdentityQuery.h	2019-06-05 16:45:32.000000000 -0700
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreServices.framework/Frameworks/OSServices.framework/Headers/CSIdentityQuery.h	2019-05-24 21:36:44.000000000 -0700
@@ -50,7 +50,7 @@
  *    Non-Carbon CFM:   not available
  */
 extern CFTypeID 
-CSIdentityQueryGetTypeID(void)                                __OSX_AVAILABLE_STARTING(__MAC_10_5,__IPHONE_5_0);
+CSIdentityQueryGetTypeID(void)                                API_AVAILABLE( ios(5.0), macos(10.5), tvos(9.0), watchos(1.0) );
 
 
 
@@ -142,7 +142,7 @@
 CSIdentityQueryCreate(
   CFAllocatorRef           allocator,
   CSIdentityClass          identityClass,
-  CSIdentityAuthorityRef   authority)                         __OSX_AVAILABLE_STARTING(__MAC_10_5,__IPHONE_NA);
+  CSIdentityAuthorityRef   authority)                         API_AVAILABLE( macos(10.5) ) API_UNAVAILABLE( ios, tvos, watchos );
 
 
 
@@ -190,7 +190,7 @@
   CFStringRef                             name,
   CSIdentityQueryStringComparisonMethod   comparisonMethod,
   CSIdentityClass                         identityClass,
-  CSIdentityAuthorityRef                  authority)          __OSX_AVAILABLE_STARTING(__MAC_10_5,__IPHONE_5_0);
+  CSIdentityAuthorityRef                  authority)          API_AVAILABLE( ios(5.0), macos(10.5), tvos(9.0), watchos(1.0) );
 
 
 
@@ -229,7 +229,7 @@
 CSIdentityQueryCreateForUUID(
   CFAllocatorRef           allocator,
   CFUUIDRef                uuid,
-  CSIdentityAuthorityRef   authority)                         __OSX_AVAILABLE_STARTING(__MAC_10_5,__IPHONE_NA);
+  CSIdentityAuthorityRef   authority)                         API_AVAILABLE( macos(10.5) ) API_UNAVAILABLE( ios, tvos, watchos );
 
 
 
@@ -272,7 +272,7 @@
   CFAllocatorRef           allocator,
   id_t                     posixID,
   CSIdentityClass          identityClass,
-  CSIdentityAuthorityRef   authority)                         __OSX_AVAILABLE_STARTING(__MAC_10_5,__IPHONE_NA);
+  CSIdentityAuthorityRef   authority)                         API_AVAILABLE( macos(10.5) ) API_UNAVAILABLE( ios, tvos, watchos );
 
 
 
@@ -309,7 +309,7 @@
 extern CSIdentityQueryRef 
 CSIdentityQueryCreateForPersistentReference(
   CFAllocatorRef   allocator,
-  CFDataRef        referenceData)                             __OSX_AVAILABLE_STARTING(__MAC_10_5,__IPHONE_5_0);
+  CFDataRef        referenceData)                             API_AVAILABLE( ios(5.0), macos(10.5), tvos(9.0), watchos(1.0) );
 
 
 
@@ -336,7 +336,7 @@
  *    Non-Carbon CFM:   not available
  */
 extern CSIdentityQueryRef 
-CSIdentityQueryCreateForCurrentUser(CFAllocatorRef allocator) __OSX_AVAILABLE_STARTING(__MAC_10_5,__IPHONE_NA);
+CSIdentityQueryCreateForCurrentUser(CFAllocatorRef allocator) API_AVAILABLE( macos(10.5) ) API_UNAVAILABLE( ios, tvos, watchos );
 
 
 
@@ -367,7 +367,7 @@
  *    Non-Carbon CFM:   not available
  */
 extern CFArrayRef 
-CSIdentityQueryCopyResults(CSIdentityQueryRef query)          __OSX_AVAILABLE_STARTING(__MAC_10_5,__IPHONE_5_0);
+CSIdentityQueryCopyResults(CSIdentityQueryRef query)          API_AVAILABLE( ios(5.0), macos(10.5), tvos(9.0), watchos(1.0) );
 
 
 
@@ -405,7 +405,7 @@
 CSIdentityQueryExecute(
   CSIdentityQueryRef     query,
   CSIdentityQueryFlags   flags,
-  CFErrorRef *           error)       /* can be NULL */       __OSX_AVAILABLE_STARTING(__MAC_10_5,__IPHONE_5_0);
+  CFErrorRef *           error)       /* can be NULL */       API_AVAILABLE( ios(5.0), macos(10.5), tvos(9.0), watchos(1.0) );
 
 
 
@@ -535,7 +535,7 @@
   CSIdentityQueryFlags                  flags,
   const CSIdentityQueryClientContext *  clientContext,
   CFRunLoopRef                          runLoop,
-  CFStringRef                           runLoopMode)          __OSX_AVAILABLE_STARTING(__MAC_10_5,__IPHONE_5_0);
+  CFStringRef                           runLoopMode)          API_AVAILABLE( ios(5.0), macos(10.5), tvos(9.0), watchos(1.0) );
 
 
 
@@ -565,7 +565,7 @@
  *    Non-Carbon CFM:   not available
  */
 extern void 
-CSIdentityQueryStop(CSIdentityQueryRef query)                 __OSX_AVAILABLE_STARTING(__MAC_10_5,__IPHONE_5_0);
+CSIdentityQueryStop(CSIdentityQueryRef query)                 API_AVAILABLE( ios(5.0), macos(10.5), tvos(9.0), watchos(1.0) );
 
 
 
diff -ruN /tmp/70810-24984/CoreServices.framework/Frameworks/OSServices.framework/Headers/IconStorage.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreServices.framework/Frameworks/OSServices.framework/Headers/IconStorage.h
--- /tmp/70810-24984/CoreServices.framework/Frameworks/OSServices.framework/Headers/IconStorage.h	2019-06-05 16:45:32.000000000 -0700
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreServices.framework/Frameworks/OSServices.framework/Headers/IconStorage.h	2019-05-24 21:36:44.000000000 -0700
@@ -107,7 +107,6 @@
     kIconFamilyType               = 'icns'
 };
 
-
 struct IconFamilyElement {
 	OSType              elementType;            /* 'ICN#', 'icl8', etc...*/
 	SInt32              elementSize;            /* Size of this element*/
@@ -123,6 +122,7 @@
 typedef struct IconFamilyResource       IconFamilyResource;
 typedef IconFamilyResource*             IconFamilyPtr;
 typedef IconFamilyPtr*                  IconFamilyHandle;
+
 /*  Icon Variants */
 /* These can be used as an element of an 'icns' icon family */
 /* or as a parameter to GetIconRefVariant */
@@ -137,6 +137,5 @@
 
 #pragma pack(pop)
 
-
 #endif /* __ICONSTORAGE__ */
 
diff -ruN /tmp/70810-24984/CoreServices.framework/Frameworks/OSServices.framework/Headers/IconStorage.r /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreServices.framework/Frameworks/OSServices.framework/Headers/IconStorage.r
--- /tmp/70810-24984/CoreServices.framework/Frameworks/OSServices.framework/Headers/IconStorage.r	2019-02-27 02:59:40.000000000 -0800
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreServices.framework/Frameworks/OSServices.framework/Headers/IconStorage.r	2019-05-24 21:34:11.000000000 -0700
@@ -67,6 +67,5 @@
 #define kOpenIconVariant 				'open'
 #define kOpenDropIconVariant 			'odrp'
 
-
 #endif /* __ICONSTORAGE_R__ */
 
diff -ruN /tmp/70810-24984/CoreServices.framework/Frameworks/OSServices.framework/Headers/KeychainCore.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreServices.framework/Frameworks/OSServices.framework/Headers/KeychainCore.h
--- /tmp/70810-24984/CoreServices.framework/Frameworks/OSServices.framework/Headers/KeychainCore.h	2019-06-05 16:45:32.000000000 -0700
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreServices.framework/Frameworks/OSServices.framework/Headers/KeychainCore.h	2019-05-24 21:36:44.000000000 -0700
@@ -275,7 +275,7 @@
  *    Non-Carbon CFM:   in KeychainLib 1.0 and later
  */
 extern OSStatus 
-KCGetKeychainManagerVersion(UInt32 * returnVers)              __OSX_AVAILABLE_BUT_DEPRECATED(__MAC_10_0,__MAC_10_6,__IPHONE_NA,__IPHONE_NA);
+KCGetKeychainManagerVersion(UInt32 * returnVers)              API_DEPRECATED("No longer supported", macos(10.0,10.6) ) API_UNAVAILABLE( ios, tvos, watchos );
 
 
 #if TARGET_RT_MAC_CFM
@@ -306,7 +306,7 @@
  *    Non-Carbon CFM:   in KeychainLib 2.0 and later
  */
 extern OSStatus 
-KCSetInteractionAllowed(Boolean state)                        __OSX_AVAILABLE_BUT_DEPRECATED(__MAC_10_0,__MAC_10_6,__IPHONE_NA,__IPHONE_NA);
+KCSetInteractionAllowed(Boolean state)                        API_DEPRECATED("No longer supported", macos(10.0,10.6) ) API_UNAVAILABLE( ios, tvos, watchos );
 
 
 /*
@@ -321,7 +321,7 @@
  *    Non-Carbon CFM:   in KeychainLib 2.0 and later
  */
 extern Boolean 
-KCIsInteractionAllowed(void)                                  __OSX_AVAILABLE_BUT_DEPRECATED(__MAC_10_0,__MAC_10_6,__IPHONE_NA,__IPHONE_NA);
+KCIsInteractionAllowed(void)                                  API_DEPRECATED("No longer supported", macos(10.0,10.6) ) API_UNAVAILABLE( ios, tvos, watchos );
 
 
 /* Creating references to keychains */
@@ -340,7 +340,7 @@
 extern OSStatus 
 KCMakeKCRefFromFSSpec(
   FSSpec *  keychainFSSpec,
-  KCRef *   keychain)                                         __OSX_AVAILABLE_BUT_DEPRECATED(__MAC_10_0,__MAC_10_5,__IPHONE_NA,__IPHONE_NA);
+  KCRef *   keychain)                                         API_DEPRECATED("No longer supported", macos(10.0,10.5) ) API_UNAVAILABLE( ios, tvos, watchos );
 
 
 #endif  /* !__LP64__ */
@@ -359,7 +359,7 @@
 extern OSStatus 
 KCMakeKCRefFromFSRef(
   FSRef *  keychainFSRef,
-  KCRef *  keychain)                                          __OSX_AVAILABLE_BUT_DEPRECATED(__MAC_10_0,__MAC_10_6,__IPHONE_NA,__IPHONE_NA);
+  KCRef *  keychain)                                          API_DEPRECATED("No longer supported", macos(10.0,10.6) ) API_UNAVAILABLE( ios, tvos, watchos );
 
 
 /*
@@ -376,7 +376,7 @@
 extern OSStatus 
 KCMakeKCRefFromAlias(
   AliasHandle   keychainAlias,
-  KCRef *       keychain)                                     __OSX_AVAILABLE_BUT_DEPRECATED(__MAC_10_0,__MAC_10_6,__IPHONE_NA,__IPHONE_NA);
+  KCRef *       keychain)                                     API_DEPRECATED("No longer supported", macos(10.0,10.6) ) API_UNAVAILABLE( ios, tvos, watchos );
 
 
 /*
@@ -393,7 +393,7 @@
 extern OSStatus 
 KCMakeAliasFromKCRef(
   KCRef          keychain,
-  AliasHandle *  keychainAlias)                               __OSX_AVAILABLE_BUT_DEPRECATED(__MAC_10_0,__MAC_10_6,__IPHONE_NA,__IPHONE_NA);
+  AliasHandle *  keychainAlias)                               API_DEPRECATED("No longer supported", macos(10.0,10.6) ) API_UNAVAILABLE( ios, tvos, watchos );
 
 
 /*
@@ -408,7 +408,7 @@
  *    Non-Carbon CFM:   in KeychainLib 2.0 and later
  */
 extern OSStatus 
-KCReleaseKeychain(KCRef * keychain)                           __OSX_AVAILABLE_BUT_DEPRECATED(__MAC_10_0,__MAC_10_6,__IPHONE_NA,__IPHONE_NA);
+KCReleaseKeychain(KCRef * keychain)                           API_DEPRECATED("No longer supported", macos(10.0,10.6) ) API_UNAVAILABLE( ios, tvos, watchos );
 
 
 /* Specifying the default keychain */
@@ -424,7 +424,7 @@
  *    Non-Carbon CFM:   in KeychainLib 2.0 and later
  */
 extern OSStatus 
-KCGetDefaultKeychain(KCRef * keychain)                        __OSX_AVAILABLE_BUT_DEPRECATED(__MAC_10_0,__MAC_10_6,__IPHONE_NA,__IPHONE_NA);
+KCGetDefaultKeychain(KCRef * keychain)                        API_DEPRECATED("No longer supported", macos(10.0,10.6) ) API_UNAVAILABLE( ios, tvos, watchos );
 
 
 /*
@@ -439,7 +439,7 @@
  *    Non-Carbon CFM:   in KeychainLib 2.0 and later
  */
 extern OSStatus 
-KCSetDefaultKeychain(KCRef keychain)                          __OSX_AVAILABLE_BUT_DEPRECATED(__MAC_10_0,__MAC_10_6,__IPHONE_NA,__IPHONE_NA);
+KCSetDefaultKeychain(KCRef keychain)                          API_DEPRECATED("No longer supported", macos(10.0,10.6) ) API_UNAVAILABLE( ios, tvos, watchos );
 
 
 /* Getting information about a keychain */
@@ -457,7 +457,7 @@
 extern OSStatus 
 KCGetStatus(
   KCRef     keychain,             /* can be NULL */
-  UInt32 *  keychainStatus)                                   __OSX_AVAILABLE_BUT_DEPRECATED(__MAC_10_0,__MAC_10_6,__IPHONE_NA,__IPHONE_NA);
+  UInt32 *  keychainStatus)                                   API_DEPRECATED("No longer supported", macos(10.0,10.6) ) API_UNAVAILABLE( ios, tvos, watchos );
 
 
 /*
@@ -474,7 +474,7 @@
 extern OSStatus 
 KCGetKeychain(
   KCItemRef   item,
-  KCRef *     keychain)                                       __OSX_AVAILABLE_BUT_DEPRECATED(__MAC_10_0,__MAC_10_6,__IPHONE_NA,__IPHONE_NA);
+  KCRef *     keychain)                                       API_DEPRECATED("No longer supported", macos(10.0,10.6) ) API_UNAVAILABLE( ios, tvos, watchos );
 
 
 /*
@@ -491,7 +491,7 @@
 extern OSStatus 
 KCGetKeychainName(
   KCRef       keychain,
-  StringPtr   keychainName)                                   __OSX_AVAILABLE_BUT_DEPRECATED(__MAC_10_0,__MAC_10_6,__IPHONE_NA,__IPHONE_NA);
+  StringPtr   keychainName)                                   API_DEPRECATED("No longer supported", macos(10.0,10.6) ) API_UNAVAILABLE( ios, tvos, watchos );
 
 
 /* Enumerating available keychains */
@@ -507,7 +507,7 @@
  *    Non-Carbon CFM:   in KeychainLib 1.0 and later
  */
 extern UInt16 
-KCCountKeychains(void)                                        __OSX_AVAILABLE_BUT_DEPRECATED(__MAC_10_0,__MAC_10_6,__IPHONE_NA,__IPHONE_NA);
+KCCountKeychains(void)                                        API_DEPRECATED("No longer supported", macos(10.0,10.6) ) API_UNAVAILABLE( ios, tvos, watchos );
 
 
 /*
@@ -524,7 +524,7 @@
 extern OSStatus 
 KCGetIndKeychain(
   UInt16   index,
-  KCRef *  keychain)                                          __OSX_AVAILABLE_BUT_DEPRECATED(__MAC_10_0,__MAC_10_6,__IPHONE_NA,__IPHONE_NA);
+  KCRef *  keychain)                                          API_DEPRECATED("No longer supported", macos(10.0,10.6) ) API_UNAVAILABLE( ios, tvos, watchos );
 
 
 typedef CALLBACK_API( OSStatus , KCCallbackProcPtr )(KCEvent keychainEvent, KCCallbackInfo *info, void *userContext);
@@ -538,7 +538,7 @@
  *    Non-Carbon CFM:   available as macro/inline
  */
 extern KCCallbackUPP
-NewKCCallbackUPP(KCCallbackProcPtr userRoutine)               __OSX_AVAILABLE_BUT_DEPRECATED(__MAC_10_0,__MAC_10_6,__IPHONE_NA,__IPHONE_NA);
+NewKCCallbackUPP(KCCallbackProcPtr userRoutine)               API_DEPRECATED("No longer supported", macos(10.0,10.6) ) API_UNAVAILABLE( ios, tvos, watchos );
 
 /*
  *  DisposeKCCallbackUPP()   *** DEPRECATED ***
@@ -549,7 +549,7 @@
  *    Non-Carbon CFM:   available as macro/inline
  */
 extern void
-DisposeKCCallbackUPP(KCCallbackUPP userUPP)                   __OSX_AVAILABLE_BUT_DEPRECATED(__MAC_10_0,__MAC_10_6,__IPHONE_NA,__IPHONE_NA);
+DisposeKCCallbackUPP(KCCallbackUPP userUPP)                   API_DEPRECATED("No longer supported", macos(10.0,10.6) ) API_UNAVAILABLE( ios, tvos, watchos );
 
 /*
  *  InvokeKCCallbackUPP()   *** DEPRECATED ***
@@ -564,7 +564,7 @@
   KCEvent           keychainEvent,
   KCCallbackInfo *  info,
   void *            userContext,
-  KCCallbackUPP     userUPP)                                  __OSX_AVAILABLE_BUT_DEPRECATED(__MAC_10_0,__MAC_10_6,__IPHONE_NA,__IPHONE_NA);
+  KCCallbackUPP     userUPP)                                  API_DEPRECATED("No longer supported", macos(10.0,10.6) ) API_UNAVAILABLE( ios, tvos, watchos );
 
 #if __MACH__
   #ifdef __cplusplus
@@ -600,7 +600,7 @@
   UInt32                maxLength,
   void *                passwordData,
   UInt32 *              actualLength,
-  KCItemRef *           item)                  /* can be NULL */ __OSX_AVAILABLE_BUT_DEPRECATED(__MAC_10_0,__MAC_10_6,__IPHONE_NA,__IPHONE_NA);
+  KCItemRef *           item)                  /* can be NULL */ API_DEPRECATED("No longer supported", macos(10.0,10.6) ) API_UNAVAILABLE( ios, tvos, watchos );
 
 
 /*
@@ -625,7 +625,7 @@
   UInt32           maxLength,
   void *           passwordData,
   UInt32 *         actualLength,
-  KCItemRef *      item)                 /* can be NULL */    __OSX_AVAILABLE_BUT_DEPRECATED(__MAC_10_0,__MAC_10_6,__IPHONE_NA,__IPHONE_NA);
+  KCItemRef *      item)                 /* can be NULL */    API_DEPRECATED("No longer supported", macos(10.0,10.6) ) API_UNAVAILABLE( ios, tvos, watchos );
 
 
 /*
@@ -651,7 +651,7 @@
   UInt32           maxLength,
   void *           passwordData,
   UInt32 *         actualLength,
-  KCItemRef *      item)                 /* can be NULL */    __OSX_AVAILABLE_BUT_DEPRECATED(__MAC_10_0,__MAC_10_6,__IPHONE_NA,__IPHONE_NA);
+  KCItemRef *      item)                 /* can be NULL */    API_DEPRECATED("No longer supported", macos(10.0,10.6) ) API_UNAVAILABLE( ios, tvos, watchos );
 
 
 /*
@@ -672,7 +672,7 @@
   UInt32           maxLength,
   void *           passwordData,
   UInt32 *         actualLength,
-  KCItemRef *      item)               /* can be NULL */      __OSX_AVAILABLE_BUT_DEPRECATED(__MAC_10_0,__MAC_10_6,__IPHONE_NA,__IPHONE_NA);
+  KCItemRef *      item)               /* can be NULL */      API_DEPRECATED("No longer supported", macos(10.0,10.6) ) API_UNAVAILABLE( ios, tvos, watchos );
 
 
 /* Keychain Manager callbacks */
@@ -691,7 +691,7 @@
 KCAddCallback(
   KCCallbackUPP   callbackProc,
   KCEventMask     eventMask,
-  void *          userContext)                                __OSX_AVAILABLE_BUT_DEPRECATED(__MAC_10_0,__MAC_10_6,__IPHONE_NA,__IPHONE_NA);
+  void *          userContext)                                API_DEPRECATED("No longer supported", macos(10.0,10.6) ) API_UNAVAILABLE( ios, tvos, watchos );
 
 
 /*
@@ -706,7 +706,7 @@
  *    Non-Carbon CFM:   in KeychainLib 1.0 and later
  */
 extern OSStatus 
-KCRemoveCallback(KCCallbackUPP callbackProc)                  __OSX_AVAILABLE_BUT_DEPRECATED(__MAC_10_0,__MAC_10_6,__IPHONE_NA,__IPHONE_NA);
+KCRemoveCallback(KCCallbackUPP callbackProc)                  API_DEPRECATED("No longer supported", macos(10.0,10.6) ) API_UNAVAILABLE( ios, tvos, watchos );
 
 
 /* Creating and editing a keychain item */
@@ -727,7 +727,7 @@
   OSType        itemCreator,
   UInt32        length,
   const void *  data,
-  KCItemRef *   item)                                         __OSX_AVAILABLE_BUT_DEPRECATED(__MAC_10_0,__MAC_10_6,__IPHONE_NA,__IPHONE_NA);
+  KCItemRef *   item)                                         API_DEPRECATED("No longer supported", macos(10.0,10.6) ) API_UNAVAILABLE( ios, tvos, watchos );
 
 
 /*
@@ -744,7 +744,7 @@
 extern OSStatus 
 KCSetAttribute(
   KCItemRef      item,
-  KCAttribute *  attr)                                        __OSX_AVAILABLE_BUT_DEPRECATED(__MAC_10_0,__MAC_10_6,__IPHONE_NA,__IPHONE_NA);
+  KCAttribute *  attr)                                        API_DEPRECATED("No longer supported", macos(10.0,10.6) ) API_UNAVAILABLE( ios, tvos, watchos );
 
 
 /*
@@ -762,7 +762,7 @@
 KCGetAttribute(
   KCItemRef      item,
   KCAttribute *  attr,
-  UInt32 *       actualLength)                                __OSX_AVAILABLE_BUT_DEPRECATED(__MAC_10_0,__MAC_10_6,__IPHONE_NA,__IPHONE_NA);
+  UInt32 *       actualLength)                                API_DEPRECATED("No longer supported", macos(10.0,10.6) ) API_UNAVAILABLE( ios, tvos, watchos );
 
 
 /*
@@ -780,7 +780,7 @@
 KCSetData(
   KCItemRef     item,
   UInt32        length,
-  const void *  data)                                         __OSX_AVAILABLE_BUT_DEPRECATED(__MAC_10_0,__MAC_10_6,__IPHONE_NA,__IPHONE_NA);
+  const void *  data)                                         API_DEPRECATED("No longer supported", macos(10.0,10.6) ) API_UNAVAILABLE( ios, tvos, watchos );
 
 
 /* Managing keychain items */
@@ -796,7 +796,7 @@
  *    Non-Carbon CFM:   in KeychainLib 1.0 and later
  */
 extern OSStatus 
-KCUpdateItem(KCItemRef item)                                  __OSX_AVAILABLE_BUT_DEPRECATED(__MAC_10_0,__MAC_10_6,__IPHONE_NA,__IPHONE_NA);
+KCUpdateItem(KCItemRef item)                                  API_DEPRECATED("No longer supported", macos(10.0,10.6) ) API_UNAVAILABLE( ios, tvos, watchos );
 
 
 /*
@@ -811,7 +811,7 @@
  *    Non-Carbon CFM:   in KeychainLib 1.0 and later
  */
 extern OSStatus 
-KCReleaseItem(KCItemRef * item)                               __OSX_AVAILABLE_BUT_DEPRECATED(__MAC_10_0,__MAC_10_6,__IPHONE_NA,__IPHONE_NA);
+KCReleaseItem(KCItemRef * item)                               API_DEPRECATED("No longer supported", macos(10.0,10.6) ) API_UNAVAILABLE( ios, tvos, watchos );
 
 
 /*
@@ -829,7 +829,7 @@
 KCCopyItem(
   KCItemRef    item,
   KCRef        destKeychain,
-  KCItemRef *  copy)                                          __OSX_AVAILABLE_BUT_DEPRECATED(__MAC_10_0,__MAC_10_6,__IPHONE_NA,__IPHONE_NA);
+  KCItemRef *  copy)                                          API_DEPRECATED("No longer supported", macos(10.0,10.6) ) API_UNAVAILABLE( ios, tvos, watchos );
 
 
 /* Searching and enumerating keychain items */
@@ -850,7 +850,7 @@
   KCRef                    keychain,       /* can be NULL */
   const KCAttributeList *  attrList,       /* can be NULL */
   KCSearchRef *            search,
-  KCItemRef *              item)                              __OSX_AVAILABLE_BUT_DEPRECATED(__MAC_10_0,__MAC_10_6,__IPHONE_NA,__IPHONE_NA);
+  KCItemRef *              item)                              API_DEPRECATED("No longer supported", macos(10.0,10.6) ) API_UNAVAILABLE( ios, tvos, watchos );
 
 
 /*
@@ -867,7 +867,7 @@
 extern OSStatus 
 KCFindNextItem(
   KCSearchRef   search,
-  KCItemRef *   item)                                         __OSX_AVAILABLE_BUT_DEPRECATED(__MAC_10_0,__MAC_10_6,__IPHONE_NA,__IPHONE_NA);
+  KCItemRef *   item)                                         API_DEPRECATED("No longer supported", macos(10.0,10.6) ) API_UNAVAILABLE( ios, tvos, watchos );
 
 
 /*
@@ -882,7 +882,7 @@
  *    Non-Carbon CFM:   in KeychainLib 1.0 and later
  */
 extern OSStatus 
-KCReleaseSearch(KCSearchRef * search)                         __OSX_AVAILABLE_BUT_DEPRECATED(__MAC_10_0,__MAC_10_6,__IPHONE_NA,__IPHONE_NA);
+KCReleaseSearch(KCSearchRef * search)                         API_DEPRECATED("No longer supported", macos(10.0,10.6) ) API_UNAVAILABLE( ios, tvos, watchos );
 
 
 /* Managing keychain items */
@@ -898,7 +898,7 @@
  *    Non-Carbon CFM:   in KeychainLib 1.0 and later
  */
 extern OSStatus 
-KCDeleteItem(KCItemRef item)                                  __OSX_AVAILABLE_BUT_DEPRECATED(__MAC_10_0,__MAC_10_6,__IPHONE_NA,__IPHONE_NA);
+KCDeleteItem(KCItemRef item)                                  API_DEPRECATED("No longer supported", macos(10.0,10.6) ) API_UNAVAILABLE( ios, tvos, watchos );
 
 
 /*
@@ -917,7 +917,7 @@
   KCItemRef   item,
   UInt32      maxLength,
   void *      data,
-  UInt32 *    actualLength)                                   __OSX_AVAILABLE_BUT_DEPRECATED(__MAC_10_0,__MAC_10_6,__IPHONE_NA,__IPHONE_NA);
+  UInt32 *    actualLength)                                   API_DEPRECATED("No longer supported", macos(10.0,10.6) ) API_UNAVAILABLE( ios, tvos, watchos );
 
 
 /* Locking a keychain */
@@ -933,7 +933,7 @@
  *    Non-Carbon CFM:   in KeychainLib 1.0 and later
  */
 extern OSStatus 
-KCLock(KCRef keychain)                                        __OSX_AVAILABLE_BUT_DEPRECATED(__MAC_10_0,__MAC_10_6,__IPHONE_NA,__IPHONE_NA);
+KCLock(KCRef keychain)                                        API_DEPRECATED("No longer supported", macos(10.0,10.6) ) API_UNAVAILABLE( ios, tvos, watchos );
 
 
 /* Routines that use "C" strings */
@@ -951,7 +951,7 @@
 extern OSStatus 
 kcgetkeychainname(
   KCRef   keychain,
-  char *  keychainName)                                       __OSX_AVAILABLE_BUT_DEPRECATED(__MAC_10_0,__MAC_10_6,__IPHONE_NA,__IPHONE_NA);
+  char *  keychainName)                                       API_DEPRECATED("No longer supported", macos(10.0,10.6) ) API_UNAVAILABLE( ios, tvos, watchos );
 
 
 /*
@@ -975,7 +975,7 @@
   UInt32                maxLength,
   void *                passwordData,
   UInt32 *              actualLength,
-  KCItemRef *           item)                  /* can be NULL */ __OSX_AVAILABLE_BUT_DEPRECATED(__MAC_10_0,__MAC_10_6,__IPHONE_NA,__IPHONE_NA);
+  KCItemRef *           item)                  /* can be NULL */ API_DEPRECATED("No longer supported", macos(10.0,10.6) ) API_UNAVAILABLE( ios, tvos, watchos );
 
 
 /*
@@ -1000,7 +1000,7 @@
   UInt32        maxLength,
   void *        passwordData,
   UInt32 *      actualLength,
-  KCItemRef *   item)                 /* can be NULL */       __OSX_AVAILABLE_BUT_DEPRECATED(__MAC_10_0,__MAC_10_6,__IPHONE_NA,__IPHONE_NA);
+  KCItemRef *   item)                 /* can be NULL */       API_DEPRECATED("No longer supported", macos(10.0,10.6) ) API_UNAVAILABLE( ios, tvos, watchos );
 
 
 /*
@@ -1026,7 +1026,7 @@
   UInt32        maxLength,
   void *        passwordData,
   UInt32 *      actualLength,
-  KCItemRef *   item)                 /* can be NULL */       __OSX_AVAILABLE_BUT_DEPRECATED(__MAC_10_0,__MAC_10_6,__IPHONE_NA,__IPHONE_NA);
+  KCItemRef *   item)                 /* can be NULL */       API_DEPRECATED("No longer supported", macos(10.0,10.6) ) API_UNAVAILABLE( ios, tvos, watchos );
 
 
 /*
@@ -1047,7 +1047,7 @@
   UInt32        maxLength,
   void *        passwordData,
   UInt32 *      actualLength,
-  KCItemRef *   item)               /* can be NULL */         __OSX_AVAILABLE_BUT_DEPRECATED(__MAC_10_0,__MAC_10_6,__IPHONE_NA,__IPHONE_NA);
+  KCItemRef *   item)               /* can be NULL */         API_DEPRECATED("No longer supported", macos(10.0,10.6) ) API_UNAVAILABLE( ios, tvos, watchos );
 
 
 
diff -ruN /tmp/70810-24984/CoreServices.framework/Frameworks/OSServices.framework/Headers/Power.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreServices.framework/Frameworks/OSServices.framework/Headers/Power.h
--- /tmp/70810-24984/CoreServices.framework/Frameworks/OSServices.framework/Headers/Power.h	2019-06-05 16:45:32.000000000 -0700
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreServices.framework/Frameworks/OSServices.framework/Headers/Power.h	2019-05-24 21:36:43.000000000 -0700
@@ -112,7 +112,7 @@
  *    Non-Carbon CFM:   available as macro/inline
  */
 extern SleepQUPP
-NewSleepQUPP(SleepQProcPtr userRoutine)                       __OSX_AVAILABLE_BUT_DEPRECATED(__MAC_10_0,__MAC_10_5,__IPHONE_NA,__IPHONE_NA);
+NewSleepQUPP(SleepQProcPtr userRoutine)                       API_DEPRECATED("No longer supported", macos(10.0,10.5) ) API_UNAVAILABLE( ios, tvos, watchos );
 
 
 /*
@@ -124,7 +124,7 @@
  *    Non-Carbon CFM:   available as macro/inline
  */
 extern void
-DisposeSleepQUPP(SleepQUPP userUPP)                           __OSX_AVAILABLE_BUT_DEPRECATED(__MAC_10_0,__MAC_10_5,__IPHONE_NA,__IPHONE_NA);
+DisposeSleepQUPP(SleepQUPP userUPP)                           API_DEPRECATED("No longer supported", macos(10.0,10.5) ) API_UNAVAILABLE( ios, tvos, watchos );
 
 
 /*
@@ -139,7 +139,7 @@
 InvokeSleepQUPP(
   long          message,
   SleepQRecPtr  qRecPtr,
-  SleepQUPP     userUPP)                                      __OSX_AVAILABLE_BUT_DEPRECATED(__MAC_10_0,__MAC_10_5,__IPHONE_NA,__IPHONE_NA);
+  SleepQUPP     userUPP)                                      API_DEPRECATED("No longer supported", macos(10.0,10.5) ) API_UNAVAILABLE( ios, tvos, watchos );
 
 
 #ifdef __cplusplus
@@ -178,7 +178,7 @@
  *    Non-Carbon CFM:   in InterfaceLib 7.1 and later
  */
 extern long 
-GetCPUSpeed(void)                                             __OSX_AVAILABLE_BUT_DEPRECATED(__MAC_10_0,__MAC_10_8,__IPHONE_NA,__IPHONE_NA);
+GetCPUSpeed(void)                                             API_DEPRECATED("No longer supported", macos(10.0,10.8) ) API_UNAVAILABLE( ios, tvos, watchos );
 
 
 /*
@@ -201,7 +201,7 @@
  *    Non-Carbon CFM:   in InterfaceLib 7.1 and later
  */
 extern void 
-SleepQInstall(SleepQRecPtr qRecPtr)                           __OSX_AVAILABLE_BUT_DEPRECATED(__MAC_10_0,__MAC_10_8,__IPHONE_NA,__IPHONE_NA);
+SleepQInstall(SleepQRecPtr qRecPtr)                           API_DEPRECATED("No longer supported", macos(10.0,10.8) ) API_UNAVAILABLE( ios, tvos, watchos );
 
 
 /*
@@ -224,7 +224,7 @@
  *    Non-Carbon CFM:   in InterfaceLib 7.1 and later
  */
 extern void 
-SleepQRemove(SleepQRecPtr qRecPtr)                            __OSX_AVAILABLE_BUT_DEPRECATED(__MAC_10_0,__MAC_10_8,__IPHONE_NA,__IPHONE_NA);
+SleepQRemove(SleepQRecPtr qRecPtr)                            API_DEPRECATED("No longer supported", macos(10.0,10.8) ) API_UNAVAILABLE( ios, tvos, watchos );
 
 
 /*
@@ -246,7 +246,7 @@
  *    Non-Carbon CFM:   in PowerMgrLib 1.0 and later
  */
 extern short 
-MaximumProcessorSpeed(void)                                   __OSX_AVAILABLE_BUT_DEPRECATED(__MAC_10_0,__MAC_10_8,__IPHONE_NA,__IPHONE_NA);
+MaximumProcessorSpeed(void)                                   API_DEPRECATED("No longer supported", macos(10.0,10.8) ) API_UNAVAILABLE( ios, tvos, watchos );
 
 
 /*
@@ -269,7 +269,7 @@
  *    Non-Carbon CFM:   in PowerMgrLib 1.0 and later
  */
 extern short 
-MinimumProcessorSpeed(void)                                   __OSX_AVAILABLE_BUT_DEPRECATED(__MAC_10_1,__MAC_10_8,__IPHONE_NA,__IPHONE_NA);
+MinimumProcessorSpeed(void)                                   API_DEPRECATED("No longer supported", macos(10.1,10.8) ) API_UNAVAILABLE( ios, tvos, watchos );
 
 
 /*
@@ -294,7 +294,7 @@
  *    Non-Carbon CFM:   in PowerMgrLib 1.0 and later
  */
 extern short 
-CurrentProcessorSpeed(void)                                   __OSX_AVAILABLE_BUT_DEPRECATED(__MAC_10_0,__MAC_10_8,__IPHONE_NA,__IPHONE_NA);
+CurrentProcessorSpeed(void)                                   API_DEPRECATED("No longer supported", macos(10.0,10.8) ) API_UNAVAILABLE( ios, tvos, watchos );
 
 
 /*
@@ -315,7 +315,7 @@
  *    Non-Carbon CFM:   in PowerMgrLib 1.0 and later
  */
 extern short 
-BatteryCount(void)                                            __OSX_AVAILABLE_BUT_DEPRECATED(__MAC_10_0,__MAC_10_8,__IPHONE_NA,__IPHONE_NA);
+BatteryCount(void)                                            API_DEPRECATED("No longer supported", macos(10.0,10.8) ) API_UNAVAILABLE( ios, tvos, watchos );
 
 
 /*
@@ -364,7 +364,7 @@
  *    Non-Carbon CFM:   in PowerMgrLib 1.0 and later
  */
 extern OSErr 
-UpdateSystemActivity(UInt8 activity)                          __OSX_AVAILABLE_BUT_DEPRECATED(__MAC_10_0,__MAC_10_8,__IPHONE_NA,__IPHONE_NA);
+UpdateSystemActivity(UInt8 activity)                          API_DEPRECATED("No longer supported", macos(10.0,10.8) ) API_UNAVAILABLE( ios, tvos, watchos );
 
 
 #pragma pack(pop)
diff -ruN /tmp/70810-24984/CoreServices.framework/Frameworks/OSServices.framework/Headers/WSMethodInvocation.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreServices.framework/Frameworks/OSServices.framework/Headers/WSMethodInvocation.h
--- /tmp/70810-24984/CoreServices.framework/Frameworks/OSServices.framework/Headers/WSMethodInvocation.h	2019-06-05 16:45:32.000000000 -0700
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreServices.framework/Frameworks/OSServices.framework/Headers/WSMethodInvocation.h	2019-05-24 21:36:43.000000000 -0700
@@ -53,13 +53,13 @@
     kWSMethodInvocationResult will always return the correct
     parameter.  (This won't work for multi-value returns, however.)
 */
-extern CFStringRef kWSMethodInvocationResult                         __OSX_AVAILABLE_BUT_DEPRECATED(__MAC_10_2,__MAC_10_8,__IPHONE_NA,__IPHONE_NA);
+extern CFStringRef kWSMethodInvocationResult                         API_DEPRECATED("No longer supported", macos(10.2,10.8) ) API_UNAVAILABLE( ios, tvos, watchos );
 /*
     Dictionary entries if the result is a fault
 */
-extern CFStringRef kWSFaultString  /* a CFString */                  __OSX_AVAILABLE_BUT_DEPRECATED(__MAC_10_2,__MAC_10_8,__IPHONE_NA,__IPHONE_NA);
-extern CFStringRef kWSFaultCode    /* a CFNumber */                  __OSX_AVAILABLE_BUT_DEPRECATED(__MAC_10_2,__MAC_10_8,__IPHONE_NA,__IPHONE_NA);
-extern CFStringRef kWSFaultExtra   /* a CFString or CFDictionary, or NULL */   __OSX_AVAILABLE_BUT_DEPRECATED(__MAC_10_2,__MAC_10_8,__IPHONE_NA,__IPHONE_NA);
+extern CFStringRef kWSFaultString  /* a CFString */                  API_DEPRECATED("No longer supported", macos(10.2,10.8) ) API_UNAVAILABLE( ios, tvos, watchos );
+extern CFStringRef kWSFaultCode    /* a CFNumber */                  API_DEPRECATED("No longer supported", macos(10.2,10.8) ) API_UNAVAILABLE( ios, tvos, watchos );
+extern CFStringRef kWSFaultExtra   /* a CFString or CFDictionary, or NULL */   API_DEPRECATED("No longer supported", macos(10.2,10.8) ) API_UNAVAILABLE( ios, tvos, watchos );
 
 /*
     If the result is a fault, and if the value of kWSFaultString in
@@ -69,10 +69,10 @@
     <CoreFoundation/CFStream.h> for details on what the domain and
     error numbers mean.
 */
-extern CFStringRef kWSNetworkStreamFaultString                       __OSX_AVAILABLE_BUT_DEPRECATED(__MAC_10_2,__MAC_10_8,__IPHONE_NA,__IPHONE_NA);
-extern CFStringRef kWSStreamErrorMessage   /* A CFString (for debug purposes only) */ __OSX_AVAILABLE_BUT_DEPRECATED(__MAC_10_2,__MAC_10_8,__IPHONE_NA,__IPHONE_NA);
-extern CFStringRef kWSStreamErrorDomain    /* A CFNumberRef */       __OSX_AVAILABLE_BUT_DEPRECATED(__MAC_10_2,__MAC_10_8,__IPHONE_NA,__IPHONE_NA);
-extern CFStringRef kWSStreamErrorError     /* A CFNumberRef */       __OSX_AVAILABLE_BUT_DEPRECATED(__MAC_10_2,__MAC_10_8,__IPHONE_NA,__IPHONE_NA);
+extern CFStringRef kWSNetworkStreamFaultString                       API_DEPRECATED("No longer supported", macos(10.2,10.8) ) API_UNAVAILABLE( ios, tvos, watchos );
+extern CFStringRef kWSStreamErrorMessage   /* A CFString (for debug purposes only) */ API_DEPRECATED("No longer supported", macos(10.2,10.8) ) API_UNAVAILABLE( ios, tvos, watchos );
+extern CFStringRef kWSStreamErrorDomain    /* A CFNumberRef */       API_DEPRECATED("No longer supported", macos(10.2,10.8) ) API_UNAVAILABLE( ios, tvos, watchos );
+extern CFStringRef kWSStreamErrorError     /* A CFNumberRef */       API_DEPRECATED("No longer supported", macos(10.2,10.8) ) API_UNAVAILABLE( ios, tvos, watchos );
 
 /* 
     For HTTP[S] based invocations, you can specify a CFHTTPMessageRef
@@ -89,17 +89,17 @@
    
     See: <CFNetwork/CFHTTPMessage.h> for more information.
 */
-extern CFStringRef kWSHTTPMessage           /* CFHTTPMessageRef */   __OSX_AVAILABLE_BUT_DEPRECATED(__MAC_10_2,__MAC_10_8,__IPHONE_NA,__IPHONE_NA);
-extern CFStringRef kWSHTTPResponseMessage   /* CFHTTPMessageRef */   __OSX_AVAILABLE_BUT_DEPRECATED(__MAC_10_2,__MAC_10_8,__IPHONE_NA,__IPHONE_NA);
+extern CFStringRef kWSHTTPMessage           /* CFHTTPMessageRef */   API_DEPRECATED("No longer supported", macos(10.2,10.8) ) API_UNAVAILABLE( ios, tvos, watchos );
+extern CFStringRef kWSHTTPResponseMessage   /* CFHTTPMessageRef */   API_DEPRECATED("No longer supported", macos(10.2,10.8) ) API_UNAVAILABLE( ios, tvos, watchos );
 /*
     To avoid having to create an entire CFHTTPMessageRef, these properties are
     individually settable.  If they are set, they will override any CFHTTPMessageRef
     previously specified.
 */
-extern CFStringRef kWSHTTPExtraHeaders       /* a CFDictionary of { key (CFString), val (CFString) } pairs */ __OSX_AVAILABLE_BUT_DEPRECATED(__MAC_10_2,__MAC_10_8,__IPHONE_NA,__IPHONE_NA);
-extern CFStringRef kWSHTTPVersion            /* "http/1.1" */        __OSX_AVAILABLE_BUT_DEPRECATED(__MAC_10_2,__MAC_10_8,__IPHONE_NA,__IPHONE_NA);
-extern CFStringRef kWSHTTPProxy              /* CFURLRef */          __OSX_AVAILABLE_BUT_DEPRECATED(__MAC_10_2,__MAC_10_8,__IPHONE_NA,__IPHONE_NA);
-extern CFStringRef kWSHTTPFollowsRedirects   /* kCFBooleanFalse */   __OSX_AVAILABLE_BUT_DEPRECATED(__MAC_10_2,__MAC_10_8,__IPHONE_NA,__IPHONE_NA);
+extern CFStringRef kWSHTTPExtraHeaders       /* a CFDictionary of { key (CFString), val (CFString) } pairs */ API_DEPRECATED("No longer supported", macos(10.2,10.8) ) API_UNAVAILABLE( ios, tvos, watchos );
+extern CFStringRef kWSHTTPVersion            /* "http/1.1" */        API_DEPRECATED("No longer supported", macos(10.2,10.8) ) API_UNAVAILABLE( ios, tvos, watchos );
+extern CFStringRef kWSHTTPProxy              /* CFURLRef */          API_DEPRECATED("No longer supported", macos(10.2,10.8) ) API_UNAVAILABLE( ios, tvos, watchos );
+extern CFStringRef kWSHTTPFollowsRedirects   /* kCFBooleanFalse */   API_DEPRECATED("No longer supported", macos(10.2,10.8) ) API_UNAVAILABLE( ios, tvos, watchos );
 /* 
     SOCKS proxy support.  WSMethodInvocation uses the same flags as
     CFSocketStream.h in configuring SOCKS proxy support.  You can set
@@ -113,19 +113,19 @@
     name of the flag is the same as the the field in the result
     dictionary.
 */
-extern CFStringRef kWSDebugOutgoingHeaders   /* kCFBooleanFalse */   __OSX_AVAILABLE_BUT_DEPRECATED(__MAC_10_2,__MAC_10_8,__IPHONE_NA,__IPHONE_NA);
-extern CFStringRef kWSDebugOutgoingBody      /* kCFBooleanFalse */   __OSX_AVAILABLE_BUT_DEPRECATED(__MAC_10_2,__MAC_10_8,__IPHONE_NA,__IPHONE_NA);
-extern CFStringRef kWSDebugIncomingHeaders   /* kCFBooleanFalse */   __OSX_AVAILABLE_BUT_DEPRECATED(__MAC_10_2,__MAC_10_8,__IPHONE_NA,__IPHONE_NA);
-extern CFStringRef kWSDebugIncomingBody      /* kCFBooleanFalse */   __OSX_AVAILABLE_BUT_DEPRECATED(__MAC_10_2,__MAC_10_8,__IPHONE_NA,__IPHONE_NA);
+extern CFStringRef kWSDebugOutgoingHeaders   /* kCFBooleanFalse */   API_DEPRECATED("No longer supported", macos(10.2,10.8) ) API_UNAVAILABLE( ios, tvos, watchos );
+extern CFStringRef kWSDebugOutgoingBody      /* kCFBooleanFalse */   API_DEPRECATED("No longer supported", macos(10.2,10.8) ) API_UNAVAILABLE( ios, tvos, watchos );
+extern CFStringRef kWSDebugIncomingHeaders   /* kCFBooleanFalse */   API_DEPRECATED("No longer supported", macos(10.2,10.8) ) API_UNAVAILABLE( ios, tvos, watchos );
+extern CFStringRef kWSDebugIncomingBody      /* kCFBooleanFalse */   API_DEPRECATED("No longer supported", macos(10.2,10.8) ) API_UNAVAILABLE( ios, tvos, watchos );
 /*
     Extra properties for SOAP messages.  These apply to the message
     namespace and format itself.  Individual message elements can
     be modified using the kWSRecord constants below.
 */
-extern CFStringRef kWSSOAPBodyEncodingStyle   /* CFStringRef { kWSSOAPStyleDoc, kWSSOAPStyleRPC } */ __OSX_AVAILABLE_BUT_DEPRECATED(__MAC_10_2,__MAC_10_8,__IPHONE_NA,__IPHONE_NA);
-extern CFStringRef kWSSOAPMethodNamespaceURI  /* CFStringRef */      __OSX_AVAILABLE_BUT_DEPRECATED(__MAC_10_2,__MAC_10_8,__IPHONE_NA,__IPHONE_NA);
-extern CFStringRef kWSSOAPStyleDoc                                   __OSX_AVAILABLE_BUT_DEPRECATED(__MAC_10_2,__MAC_10_8,__IPHONE_NA,__IPHONE_NA);
-extern CFStringRef kWSSOAPStyleRPC                                   __OSX_AVAILABLE_BUT_DEPRECATED(__MAC_10_2,__MAC_10_8,__IPHONE_NA,__IPHONE_NA);
+extern CFStringRef kWSSOAPBodyEncodingStyle   /* CFStringRef { kWSSOAPStyleDoc, kWSSOAPStyleRPC } */ API_DEPRECATED("No longer supported", macos(10.2,10.8) ) API_UNAVAILABLE( ios, tvos, watchos );
+extern CFStringRef kWSSOAPMethodNamespaceURI  /* CFStringRef */      API_DEPRECATED("No longer supported", macos(10.2,10.8) ) API_UNAVAILABLE( ios, tvos, watchos );
+extern CFStringRef kWSSOAPStyleDoc                                   API_DEPRECATED("No longer supported", macos(10.2,10.8) ) API_UNAVAILABLE( ios, tvos, watchos );
+extern CFStringRef kWSSOAPStyleRPC                                   API_DEPRECATED("No longer supported", macos(10.2,10.8) ) API_UNAVAILABLE( ios, tvos, watchos );
 
 /*
     For SOAP messages, this is an array of CFStringRefs which
@@ -133,28 +133,28 @@
     message.  These are only applicable to the Header of a SOAP
     message.
 */
-extern CFStringRef kWSSOAPMessageHeaders        /* CFArrayRef */     __OSX_AVAILABLE_BUT_DEPRECATED(__MAC_10_2,__MAC_10_8,__IPHONE_NA,__IPHONE_NA);
+extern CFStringRef kWSSOAPMessageHeaders        /* CFArrayRef */     API_DEPRECATED("No longer supported", macos(10.2,10.8) ) API_UNAVAILABLE( ios, tvos, watchos );
 
 /* 
     When serializing a record (dictionary) these keys present in
     the dictionary can modify the behavior of the serialization.
 */
-extern CFStringRef kWSRecordParameterOrder      /* CFArrayRef of CFStringRef */ __OSX_AVAILABLE_BUT_DEPRECATED(__MAC_10_2,__MAC_10_8,__IPHONE_NA,__IPHONE_NA);
-extern CFStringRef kWSRecordNamespaceURI        /* CFStringRef */    __OSX_AVAILABLE_BUT_DEPRECATED(__MAC_10_2,__MAC_10_8,__IPHONE_NA,__IPHONE_NA);
-extern CFStringRef kWSRecordType                /* CFStringRef */    __OSX_AVAILABLE_BUT_DEPRECATED(__MAC_10_2,__MAC_10_8,__IPHONE_NA,__IPHONE_NA);
+extern CFStringRef kWSRecordParameterOrder      /* CFArrayRef of CFStringRef */ API_DEPRECATED("No longer supported", macos(10.2,10.8) ) API_UNAVAILABLE( ios, tvos, watchos );
+extern CFStringRef kWSRecordNamespaceURI        /* CFStringRef */    API_DEPRECATED("No longer supported", macos(10.2,10.8) ) API_UNAVAILABLE( ios, tvos, watchos );
+extern CFStringRef kWSRecordType                /* CFStringRef */    API_DEPRECATED("No longer supported", macos(10.2,10.8) ) API_UNAVAILABLE( ios, tvos, watchos );
 
 /*
     Specifies that the result parameter will be found as this name.  This
     forces the deserializer to alias the named output parameter to kWSMethodInvocationResult
 */
-extern CFStringRef kWSMethodInvocationResultParameterName            __OSX_AVAILABLE_BUT_DEPRECATED(__MAC_10_2,__MAC_10_8,__IPHONE_NA,__IPHONE_NA);
+extern CFStringRef kWSMethodInvocationResultParameterName            API_DEPRECATED("No longer supported", macos(10.2,10.8) ) API_UNAVAILABLE( ios, tvos, watchos );
 /* 
     Specifies a timeout (as CFNumber) which specifies in seconds the
     amount of time to wait for the invocation to complete.  If the
     invocation times out before the server results are returned, 
     a fault will be returned with the error code errWSTimeoutError.  
 */
-extern CFStringRef kWSMethodInvocationTimeoutValue                   __OSX_AVAILABLE_BUT_DEPRECATED(__MAC_10_2,__MAC_10_8,__IPHONE_NA,__IPHONE_NA);
+extern CFStringRef kWSMethodInvocationTimeoutValue                   API_DEPRECATED("No longer supported", macos(10.2,10.8) ) API_UNAVAILABLE( ios, tvos, watchos );
 #ifdef __cplusplus
 }
 #endif
@@ -199,7 +199,7 @@
  *    Non-Carbon CFM:   not available
  */
 extern CFTypeID 
-WSMethodInvocationGetTypeID(void)                             __OSX_AVAILABLE_BUT_DEPRECATED(__MAC_10_2,__MAC_10_8,__IPHONE_NA,__IPHONE_NA);
+WSMethodInvocationGetTypeID(void)                             API_DEPRECATED("No longer supported", macos(10.2,10.8) ) API_UNAVAILABLE( ios, tvos, watchos );
 
 
 
@@ -239,7 +239,7 @@
 WSMethodInvocationCreate(
   CFURLRef      url,
   CFStringRef   methodName,
-  CFStringRef   protocol)                                     __OSX_AVAILABLE_BUT_DEPRECATED(__MAC_10_2,__MAC_10_8,__IPHONE_NA,__IPHONE_NA);
+  CFStringRef   protocol)                                     API_DEPRECATED("No longer supported", macos(10.2,10.8) ) API_UNAVAILABLE( ios, tvos, watchos );
 
 
 
@@ -268,7 +268,7 @@
  *    Non-Carbon CFM:   not available
  */
 extern WSMethodInvocationRef 
-WSMethodInvocationCreateFromSerialization(CFDataRef contract) __OSX_AVAILABLE_BUT_DEPRECATED(__MAC_10_2,__MAC_10_8,__IPHONE_NA,__IPHONE_NA);
+WSMethodInvocationCreateFromSerialization(CFDataRef contract) API_DEPRECATED("No longer supported", macos(10.2,10.8) ) API_UNAVAILABLE( ios, tvos, watchos );
 
 
 
@@ -296,7 +296,7 @@
  *    Non-Carbon CFM:   not available
  */
 extern CFDataRef 
-WSMethodInvocationCopySerialization(WSMethodInvocationRef invocation) __OSX_AVAILABLE_BUT_DEPRECATED(__MAC_10_2,__MAC_10_8,__IPHONE_NA,__IPHONE_NA);
+WSMethodInvocationCopySerialization(WSMethodInvocationRef invocation) API_DEPRECATED("No longer supported", macos(10.2,10.8) ) API_UNAVAILABLE( ios, tvos, watchos );
 
 
 
@@ -335,7 +335,7 @@
 WSMethodInvocationSetParameters(
   WSMethodInvocationRef   invocation,
   CFDictionaryRef         parameters,
-  CFArrayRef              parameterOrder)  /* can be NULL */  __OSX_AVAILABLE_BUT_DEPRECATED(__MAC_10_2,__MAC_10_8,__IPHONE_NA,__IPHONE_NA);
+  CFArrayRef              parameterOrder)  /* can be NULL */  API_DEPRECATED("No longer supported", macos(10.2,10.8) ) API_UNAVAILABLE( ios, tvos, watchos );
 
 
 /*
@@ -371,7 +371,7 @@
 extern CFDictionaryRef 
 WSMethodInvocationCopyParameters(
   WSMethodInvocationRef   invocation,
-  CFArrayRef *            parameterOrder)  /* can be NULL */  __OSX_AVAILABLE_BUT_DEPRECATED(__MAC_10_2,__MAC_10_8,__IPHONE_NA,__IPHONE_NA);
+  CFArrayRef *            parameterOrder)  /* can be NULL */  API_DEPRECATED("No longer supported", macos(10.2,10.8) ) API_UNAVAILABLE( ios, tvos, watchos );
 
 
 /*
@@ -412,7 +412,7 @@
 WSMethodInvocationSetProperty(
   WSMethodInvocationRef   invocation,
   CFStringRef             propertyName,
-  CFTypeRef               propertyValue)                      __OSX_AVAILABLE_BUT_DEPRECATED(__MAC_10_2,__MAC_10_8,__IPHONE_NA,__IPHONE_NA);
+  CFTypeRef               propertyValue)                      API_DEPRECATED("No longer supported", macos(10.2,10.8) ) API_UNAVAILABLE( ios, tvos, watchos );
 
 
 
@@ -447,7 +447,7 @@
 extern CFTypeRef 
 WSMethodInvocationCopyProperty(
   WSMethodInvocationRef   invocation,
-  CFStringRef             propertyName)                       __OSX_AVAILABLE_BUT_DEPRECATED(__MAC_10_2,__MAC_10_8,__IPHONE_NA,__IPHONE_NA);
+  CFStringRef             propertyName)                       API_DEPRECATED("No longer supported", macos(10.2,10.8) ) API_UNAVAILABLE( ios, tvos, watchos );
 
 
 
@@ -479,7 +479,7 @@
  *    Non-Carbon CFM:   not available
  */
 extern CF_RETURNS_RETAINED CFDictionaryRef 
-WSMethodInvocationInvoke(WSMethodInvocationRef invocation)    __OSX_AVAILABLE_BUT_DEPRECATED(__MAC_10_2,__MAC_10_8,__IPHONE_NA,__IPHONE_NA);
+WSMethodInvocationInvoke(WSMethodInvocationRef invocation)    API_DEPRECATED("No longer supported", macos(10.2,10.8) ) API_UNAVAILABLE( ios, tvos, watchos );
 
 
 
@@ -533,7 +533,7 @@
  *    CarbonLib:        not available
  *    Non-Carbon CFM:   not available
  */
-typedef void(*WSMethodInvocationCallBackProcPtr)(WSMethodInvocationRef invocation, void *info, CFDictionaryRef outRef) __OSX_AVAILABLE_BUT_DEPRECATED(__MAC_10_2,__MAC_10_8,__IPHONE_NA,__IPHONE_NA);
+typedef void(*WSMethodInvocationCallBackProcPtr)(WSMethodInvocationRef invocation, void *info, CFDictionaryRef outRef) API_DEPRECATED("No longer supported", macos(10.2,10.8) ) API_UNAVAILABLE( ios, tvos, watchos );
 
 	
 	
@@ -568,7 +568,7 @@
 WSMethodInvocationSetCallBack(
   WSMethodInvocationRef               invocation,
   WSMethodInvocationCallBackProcPtr   clientCB,
-  WSClientContext *                   context)                __OSX_AVAILABLE_BUT_DEPRECATED(__MAC_10_2,__MAC_10_8,__IPHONE_NA,__IPHONE_NA);
+  WSClientContext *                   context)                API_DEPRECATED("No longer supported", macos(10.2,10.8) ) API_UNAVAILABLE( ios, tvos, watchos );
 
 
 
@@ -601,7 +601,7 @@
 WSMethodInvocationScheduleWithRunLoop(
   WSMethodInvocationRef   invocation,
   CFRunLoopRef            runLoop,
-  CFStringRef             runLoopMode)                        __OSX_AVAILABLE_BUT_DEPRECATED(__MAC_10_2,__MAC_10_8,__IPHONE_NA,__IPHONE_NA);
+  CFStringRef             runLoopMode)                        API_DEPRECATED("No longer supported", macos(10.2,10.8) ) API_UNAVAILABLE( ios, tvos, watchos );
 
 
 
@@ -636,7 +636,7 @@
 WSMethodInvocationUnscheduleFromRunLoop(
   WSMethodInvocationRef   invocation,
   CFRunLoopRef            runLoop,
-  CFStringRef             runLoopMode)                        __OSX_AVAILABLE_BUT_DEPRECATED(__MAC_10_2,__MAC_10_8,__IPHONE_NA,__IPHONE_NA);
+  CFStringRef             runLoopMode)                        API_DEPRECATED("No longer supported", macos(10.2,10.8) ) API_UNAVAILABLE( ios, tvos, watchos );
 
 
 
@@ -672,7 +672,7 @@
  *    Non-Carbon CFM:   not available
  */
 extern Boolean 
-WSMethodResultIsFault(CFDictionaryRef methodResult)           __OSX_AVAILABLE_BUT_DEPRECATED(__MAC_10_2,__MAC_10_8,__IPHONE_NA,__IPHONE_NA);
+WSMethodResultIsFault(CFDictionaryRef methodResult)           API_DEPRECATED("No longer supported", macos(10.2,10.8) ) API_UNAVAILABLE( ios, tvos, watchos );
 
 
 
@@ -715,7 +715,7 @@
  *    CarbonLib:        not available
  *    Non-Carbon CFM:   not available
  */
-typedef CFStringRef(*WSMethodInvocationSerializationProcPtr)(WSMethodInvocationRef invocation, CFTypeRef obj, void *info) __OSX_AVAILABLE_BUT_DEPRECATED(__MAC_10_2,__MAC_10_8,__IPHONE_NA,__IPHONE_NA);
+typedef CFStringRef(*WSMethodInvocationSerializationProcPtr)(WSMethodInvocationRef invocation, CFTypeRef obj, void *info) API_DEPRECATED("No longer supported", macos(10.2,10.8) ) API_UNAVAILABLE( ios, tvos, watchos );
 
 	
 	
@@ -756,7 +756,7 @@
   WSMethodInvocationRef                    invocation,
   CFTypeID                                 objType,
   WSMethodInvocationSerializationProcPtr   serializationProc,
-  WSClientContext *                        context)           __OSX_AVAILABLE_BUT_DEPRECATED(__MAC_10_2,__MAC_10_8,__IPHONE_NA,__IPHONE_NA);
+  WSClientContext *                        context)           API_DEPRECATED("No longer supported", macos(10.2,10.8) ) API_UNAVAILABLE( ios, tvos, watchos );
 
 
 
@@ -795,7 +795,7 @@
  *    CarbonLib:        not available
  *    Non-Carbon CFM:   not available
  */
-typedef CFTypeRef(*WSMethodInvocationDeserializationProcPtr)(WSMethodInvocationRef invocation, CFXMLTreeRef msgRoot, CFXMLTreeRef deserializeRoot, void *info) __OSX_AVAILABLE_BUT_DEPRECATED(__MAC_10_2,__MAC_10_8,__IPHONE_NA,__IPHONE_NA);
+typedef CFTypeRef(*WSMethodInvocationDeserializationProcPtr)(WSMethodInvocationRef invocation, CFXMLTreeRef msgRoot, CFXMLTreeRef deserializeRoot, void *info) API_DEPRECATED("No longer supported", macos(10.2,10.8) ) API_UNAVAILABLE( ios, tvos, watchos );
 
 	
 	
@@ -841,7 +841,7 @@
   CFStringRef                                typeNamespace,
   CFStringRef                                typeName,
   WSMethodInvocationDeserializationProcPtr   deserializationProc,
-  WSClientContext *                          context)         __OSX_AVAILABLE_BUT_DEPRECATED(__MAC_10_2,__MAC_10_8,__IPHONE_NA,__IPHONE_NA);
+  WSClientContext *                          context)         API_DEPRECATED("No longer supported", macos(10.2,10.8) ) API_UNAVAILABLE( ios, tvos, watchos );
 
 
 
diff -ruN /tmp/70810-24984/CoreServices.framework/Frameworks/OSServices.framework/Headers/WSProtocolHandler.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreServices.framework/Frameworks/OSServices.framework/Headers/WSProtocolHandler.h
--- /tmp/70810-24984/CoreServices.framework/Frameworks/OSServices.framework/Headers/WSProtocolHandler.h	2019-06-05 16:45:32.000000000 -0700
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreServices.framework/Frameworks/OSServices.framework/Headers/WSProtocolHandler.h	2019-05-24 21:36:44.000000000 -0700
@@ -74,7 +74,7 @@
  *    Non-Carbon CFM:   not available
  */
 extern CFTypeID 
-WSProtocolHandlerGetTypeID(void)                              __OSX_AVAILABLE_BUT_DEPRECATED(__MAC_10_3,__MAC_10_8,__IPHONE_NA,__IPHONE_NA);
+WSProtocolHandlerGetTypeID(void)                              API_DEPRECATED("No longer supported", macos(10.3,10.8) ) API_UNAVAILABLE( ios, tvos, watchos );
 
 
 /*
@@ -108,7 +108,7 @@
 extern WSProtocolHandlerRef 
 WSProtocolHandlerCreate(
   CFAllocatorRef   allocator,
-  CFStringRef      protocol)                                  __OSX_AVAILABLE_BUT_DEPRECATED(__MAC_10_3,__MAC_10_8,__IPHONE_NA,__IPHONE_NA);
+  CFStringRef      protocol)                                  API_DEPRECATED("No longer supported", macos(10.3,10.8) ) API_UNAVAILABLE( ios, tvos, watchos );
 
 
 
@@ -150,7 +150,7 @@
 extern CFDictionaryRef 
 WSProtocolHandlerCopyRequestDictionary(
   WSProtocolHandlerRef   ref,
-  CFDataRef              data)                                __OSX_AVAILABLE_BUT_DEPRECATED(__MAC_10_3,__MAC_10_8,__IPHONE_NA,__IPHONE_NA);
+  CFDataRef              data)                                API_DEPRECATED("No longer supported", macos(10.3,10.8) ) API_UNAVAILABLE( ios, tvos, watchos );
 
 
 
@@ -191,7 +191,7 @@
 WSProtocolHandlerCopyReplyDictionary(
   WSProtocolHandlerRef   ref,
   CFStringRef            methodName,
-  CFDataRef              data)                                __OSX_AVAILABLE_BUT_DEPRECATED(__MAC_10_3,__MAC_10_8,__IPHONE_NA,__IPHONE_NA);
+  CFDataRef              data)                                API_DEPRECATED("No longer supported", macos(10.3,10.8) ) API_UNAVAILABLE( ios, tvos, watchos );
 
 
 /*
@@ -229,7 +229,7 @@
 WSProtocolHandlerCopyReplyDocument(
   WSProtocolHandlerRef   ref,
   CFDictionaryRef        methodContext,
-  CFTypeRef              resultValue)                         __OSX_AVAILABLE_BUT_DEPRECATED(__MAC_10_3,__MAC_10_8,__IPHONE_NA,__IPHONE_NA);
+  CFTypeRef              resultValue)                         API_DEPRECATED("No longer supported", macos(10.3,10.8) ) API_UNAVAILABLE( ios, tvos, watchos );
 
 
 /*
@@ -267,7 +267,7 @@
 WSProtocolHandlerCopyFaultDocument(
   WSProtocolHandlerRef   ref,
   CFDictionaryRef        methodContext,
-  CFDictionaryRef        faultDict)                           __OSX_AVAILABLE_BUT_DEPRECATED(__MAC_10_3,__MAC_10_8,__IPHONE_NA,__IPHONE_NA);
+  CFDictionaryRef        faultDict)                           API_DEPRECATED("No longer supported", macos(10.3,10.8) ) API_UNAVAILABLE( ios, tvos, watchos );
 
 
 /*
@@ -313,7 +313,7 @@
   CFStringRef            methodName,
   CFDictionaryRef        methodParams,
   CFArrayRef             methodParamOrder,
-  CFDictionaryRef        methodExtras)                        __OSX_AVAILABLE_BUT_DEPRECATED(__MAC_10_3,__MAC_10_8,__IPHONE_NA,__IPHONE_NA);
+  CFDictionaryRef        methodExtras)                        API_DEPRECATED("No longer supported", macos(10.3,10.8) ) API_UNAVAILABLE( ios, tvos, watchos );
 
 
 
@@ -348,7 +348,7 @@
 extern CFTypeRef 
 WSProtocolHandlerCopyProperty(
   WSProtocolHandlerRef   ref,
-  CFStringRef            propertyName)                        __OSX_AVAILABLE_BUT_DEPRECATED(__MAC_10_3,__MAC_10_8,__IPHONE_NA,__IPHONE_NA);
+  CFStringRef            propertyName)                        API_DEPRECATED("No longer supported", macos(10.3,10.8) ) API_UNAVAILABLE( ios, tvos, watchos );
 
 
 /*
@@ -380,7 +380,7 @@
 WSProtocolHandlerSetProperty(
   WSProtocolHandlerRef   ref,
   CFStringRef            propertyName,
-  CFTypeRef              propertyValue)                       __OSX_AVAILABLE_BUT_DEPRECATED(__MAC_10_3,__MAC_10_8,__IPHONE_NA,__IPHONE_NA);
+  CFTypeRef              propertyValue)                       API_DEPRECATED("No longer supported", macos(10.3,10.8) ) API_UNAVAILABLE( ios, tvos, watchos );
 
 
 /*
@@ -424,7 +424,7 @@
  *    CarbonLib:        not available
  *    Non-Carbon CFM:   not available
  */
-typedef CFStringRef(*WSProtocolHandlerSerializationProcPtr)(WSProtocolHandlerRef protocol, CFTypeRef obj, void *info)__OSX_AVAILABLE_STARTING(__MAC_10_3,__IPHONE_NA);
+typedef CFStringRef(*WSProtocolHandlerSerializationProcPtr)(WSProtocolHandlerRef protocol, CFTypeRef obj, void *info)API_AVAILABLE( macos(10.3) ) API_UNAVAILABLE( ios, tvos, watchos );
 
 	
 	
@@ -465,7 +465,7 @@
   WSProtocolHandlerRef                    protocol,
   CFTypeID                                objType,
   WSProtocolHandlerSerializationProcPtr   serializationProc,
-  WSClientContext *                       context)            __OSX_AVAILABLE_BUT_DEPRECATED(__MAC_10_3,__MAC_10_8,__IPHONE_NA,__IPHONE_NA);
+  WSClientContext *                       context)            API_DEPRECATED("No longer supported", macos(10.3,10.8) ) API_UNAVAILABLE( ios, tvos, watchos );
 
 
 
@@ -505,7 +505,7 @@
  *    CarbonLib:        not available
  *    Non-Carbon CFM:   not available
  */
-typedef CFTypeRef(*WSProtocolHandlerDeserializationProcPtr)(WSProtocolHandlerRef protocol, CFXMLTreeRef msgRoot, CFXMLTreeRef deserializeRoot, void *info)__OSX_AVAILABLE_STARTING(__MAC_10_3, __IPHONE_NA);
+typedef CFTypeRef(*WSProtocolHandlerDeserializationProcPtr)(WSProtocolHandlerRef protocol, CFXMLTreeRef msgRoot, CFXMLTreeRef deserializeRoot, void *info)API_AVAILABLE( macos(10.3) ) API_UNAVAILABLE( ios, tvos, watchos );
 
 	
 	
@@ -551,7 +551,7 @@
   CFStringRef                               typeNamespace,
   CFStringRef                               typeName,
   WSProtocolHandlerDeserializationProcPtr   deserializationProc,
-  WSClientContext *                         context)          __OSX_AVAILABLE_BUT_DEPRECATED(__MAC_10_3,__MAC_10_8,__IPHONE_NA,__IPHONE_NA);
+  WSClientContext *                         context)          API_DEPRECATED("No longer supported", macos(10.3,10.8) ) API_UNAVAILABLE( ios, tvos, watchos );
 
 
 
diff -ruN /tmp/70810-24984/CoreServices.framework/Frameworks/OSServices.framework/Headers/WSTypes.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreServices.framework/Frameworks/OSServices.framework/Headers/WSTypes.h
--- /tmp/70810-24984/CoreServices.framework/Frameworks/OSServices.framework/Headers/WSTypes.h	2019-06-05 16:45:32.000000000 -0700
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreServices.framework/Frameworks/OSServices.framework/Headers/WSTypes.h	2019-05-24 21:36:44.000000000 -0700
@@ -120,9 +120,9 @@
 };
 typedef enum WSTypeID WSTypeID;
 
-typedef void *(*WSClientContextRetainCallBackProcPtr)(void * info) __OSX_AVAILABLE_STARTING(__MAC_10_2,__IPHONE_NA);
-typedef void (*WSClientContextReleaseCallBackProcPtr)(void * info) __OSX_AVAILABLE_STARTING(__MAC_10_2,__IPHONE_NA);
-typedef CFStringRef (*WSClientContextCopyDescriptionCallBackProcPtr)(void * info) __OSX_AVAILABLE_STARTING(__MAC_10_2,__IPHONE_NA);
+typedef void *(*WSClientContextRetainCallBackProcPtr)(void * info) API_AVAILABLE( macos(10.2) ) API_UNAVAILABLE( ios, tvos, watchos );
+typedef void (*WSClientContextReleaseCallBackProcPtr)(void * info) API_AVAILABLE( macos(10.2) ) API_UNAVAILABLE( ios, tvos, watchos );
+typedef CFStringRef (*WSClientContextCopyDescriptionCallBackProcPtr)(void * info) API_AVAILABLE( macos(10.2) ) API_UNAVAILABLE( ios, tvos, watchos );
 
 /*
  *  WSClientContext
@@ -133,7 +133,7 @@
  *    retained.  When the callback is made, the info pointer is passed
  *    to the callback.
  */
-struct WSClientContext {
+struct API_AVAILABLE( macos(10.2) ) API_UNAVAILABLE( ios, tvos, watchos ) WSClientContext {
 
   /*
    * set to zero (0)
@@ -160,7 +160,7 @@
    */
   WSClientContextCopyDescriptionCallBackProcPtr  copyDescription;
 };
-typedef struct WSClientContext          WSClientContext __OSX_AVAILABLE_STARTING(__MAC_10_2,__IPHONE_NA);
+typedef struct WSClientContext          WSClientContext API_AVAILABLE( macos(10.2) ) API_UNAVAILABLE( ios, tvos, watchos );
 /*
     Web Service protocol types.  These constant strings specify the type
     of web service method invocation created.  These are passed to
@@ -172,9 +172,9 @@
     SOAP 1.1:   <http://www.w3.org/TR/SOAP/>
     SOAP 1.2:   <http://www.w3.org/2002/ws/>
 */
-extern CFStringRef kWSXMLRPCProtocol                                 __OSX_AVAILABLE_BUT_DEPRECATED(__MAC_10_2,__MAC_10_8,__IPHONE_NA,__IPHONE_NA);
-extern CFStringRef kWSSOAP1999Protocol                               __OSX_AVAILABLE_BUT_DEPRECATED(__MAC_10_2,__MAC_10_8,__IPHONE_NA,__IPHONE_NA);
-extern CFStringRef kWSSOAP2001Protocol                               __OSX_AVAILABLE_BUT_DEPRECATED(__MAC_10_2,__MAC_10_8,__IPHONE_NA,__IPHONE_NA);
+extern CFStringRef kWSXMLRPCProtocol                                 API_DEPRECATED("No longer supported", macos(10.2,10.8) ) API_UNAVAILABLE( ios, tvos, watchos );
+extern CFStringRef kWSSOAP1999Protocol                               API_DEPRECATED("No longer supported", macos(10.2,10.8) ) API_UNAVAILABLE( ios, tvos, watchos );
+extern CFStringRef kWSSOAP2001Protocol                               API_DEPRECATED("No longer supported", macos(10.2,10.8) ) API_UNAVAILABLE( ios, tvos, watchos );
 
 
 /*
@@ -203,7 +203,7 @@
  *    Non-Carbon CFM:   not available
  */
 extern WSTypeID 
-WSGetWSTypeIDFromCFType(CFTypeRef ref)                        __OSX_AVAILABLE_BUT_DEPRECATED(__MAC_10_2,__MAC_10_8,__IPHONE_NA,__IPHONE_NA);
+WSGetWSTypeIDFromCFType(CFTypeRef ref)                        API_DEPRECATED("No longer supported", macos(10.2,10.8) ) API_UNAVAILABLE( ios, tvos, watchos );
 
 
 /*
@@ -231,7 +231,7 @@
  *    Non-Carbon CFM:   not available
  */
 extern CFTypeID 
-WSGetCFTypeIDFromWSTypeID(WSTypeID typeID)                    __OSX_AVAILABLE_BUT_DEPRECATED(__MAC_10_2,__MAC_10_8,__IPHONE_NA,__IPHONE_NA);
+WSGetCFTypeIDFromWSTypeID(WSTypeID typeID)                    API_DEPRECATED("No longer supported", macos(10.2,10.8) ) API_UNAVAILABLE( ios, tvos, watchos );
 
 
 

```