#Security.framework
https://github.com/xamarin/xamarin-macios/pull/4251

``` diff
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Security.framework/Headers/AuthorizationPlugin.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/Security.framework/Headers/AuthorizationPlugin.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Security.framework/Headers/AuthorizationPlugin.h	2018-03-14 16:59:41.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/Security.framework/Headers/AuthorizationPlugin.h	2018-05-22 22:39:29.000000000 -0700
@@ -255,7 +255,7 @@
 	 userful for kSecUseAuthenticationContext for SecItem calls.
      Caller is responsible for outValue release	 */
     OSStatus (*GetLAContext)(AuthorizationEngineRef inEngine,
-        CFTypeRef __nullable * __nullable outValue) __OSX_AVAILABLE_STARTING(__MAC_10_13, __PHONE_NA);
+        CFTypeRef __nullable * __nullable outValue) __OSX_AVAILABLE_STARTING(__MAC_10_13, __IPHONE_NA);
 
     /*
 	 Available only on systems with callback version 2 or higher
@@ -265,14 +265,14 @@
      Caller is responsible for outValue release */
     OSStatus (*GetTokenIdentities)(AuthorizationEngineRef inEngine,
         CFTypeRef context,
-        CFArrayRef __nullable * __nullable outValue) __OSX_AVAILABLE_STARTING(__MAC_10_13, __PHONE_NA);
+        CFArrayRef __nullable * __nullable outValue) __OSX_AVAILABLE_STARTING(__MAC_10_13, __IPHONE_NA);
 
     /*
      Available only on systems with callback version 3 or higher
      Constructs TKTokenWatcher object.
      Caller is responsible for outValue release     */
     OSStatus (*GetTKTokenWatcher)(AuthorizationEngineRef inEngine,
-        CFTypeRef __nullable * __nullable outValue)  __OSX_AVAILABLE_STARTING(__MAC_10_13_4, __PHONE_NA);
+        CFTypeRef __nullable * __nullable outValue)  __OSX_AVAILABLE_STARTING(__MAC_10_13_4, __IPHONE_NA);
 
 } AuthorizationCallbacks;
 
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Security.framework/Headers/CMSDecoder.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/Security.framework/Headers/CMSDecoder.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Security.framework/Headers/CMSDecoder.h	2018-03-14 16:59:41.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/Security.framework/Headers/CMSDecoder.h	2018-05-22 22:39:29.000000000 -0700
@@ -318,6 +318,8 @@
 	CFAbsoluteTime      *signingTime)			/* RETURNED */
     __OSX_AVAILABLE_STARTING(__MAC_10_8, __IPHONE_NA);
 
+#define TIMESTAMPING_SUPPORTED 1
+#if TIMESTAMPING_SUPPORTED
 /*
  * Obtain the timestamp of signer 'signerIndex' of a CMS message, if
  * present. This timestamp is an authenticated timestamp provided by
@@ -368,6 +370,7 @@
 	size_t				signerIndex,                            /* usually 0 */
 	CFArrayRef * __nonnull CF_RETURNS_RETAINED certificateRefs) /* RETURNED */
     __OSX_AVAILABLE_STARTING(__MAC_10_8, __IPHONE_NA);
+#endif // TIMESTAMPING_SUPPORTED
 
 CF_ASSUME_NONNULL_END
 
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Security.framework/Headers/CMSEncoder.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/Security.framework/Headers/CMSEncoder.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Security.framework/Headers/CMSEncoder.h	2018-03-14 16:59:41.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/Security.framework/Headers/CMSEncoder.h	2018-05-22 22:39:29.000000000 -0700
@@ -268,6 +268,10 @@
      */
     kCMSAttrAppleCodesigningHashAgility = 0x0010,
     kCMSAttrAppleCodesigningHashAgilityV2 = 0x0020,
+    /*
+     * Include the expiration time.
+     */
+    kCMSAttrAppleExpirationTime         = 0x0040,
 };
 
 /*
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Security.framework/Headers/CSCommon.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/Security.framework/Headers/CSCommon.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Security.framework/Headers/CSCommon.h	2018-03-14 16:59:41.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/Security.framework/Headers/CSCommon.h	2018-05-22 22:39:30.000000000 -0700
@@ -123,6 +123,8 @@
     errSecCSBadTeamIdentifier =         -66997, /* a Team Identifier is wrong or inappropriate */
     errSecCSSignatureUntrusted =        -66996, /* signature is valid but signer is not trusted */
 	errSecMultipleExecSegments =		-66995, /* the image contains multiple executable segments */
+	errSecCSInvalidEntitlements =		-66994, /* invalid entitlement plist */
+	errSecCSInvalidRuntimeVersion =     -66993, /* an invalid runtime version was explicitly set */
 };
 
 /*
@@ -245,6 +247,9 @@
 	immediately	if it becomes invalid.
 	@constant kSecCodeSignatureForceExpiration
 	Forces the kSecCSConsiderExpiration flag on all validations of the code.
+	@constant kSecCodeSignatureRuntime
+	Instructs the kernel to apply runtime hardening policies as required by the
+	hardened runtime version
  */
 typedef CF_OPTIONS(uint32_t, SecCodeSignatureFlags) {
 	kSecCodeSignatureHost = 0x0001,			/* may host guest code */
@@ -255,6 +260,7 @@
 	kSecCodeSignatureRestrict = 0x0800, /* restrict dyld loading */
 	kSecCodeSignatureEnforcement = 0x1000, /* enforce code signing */
 	kSecCodeSignatureLibraryValidation = 0x2000, /* library validation required */
+	kSecCodeSignatureRuntime = 0x10000, /* apply runtime hardening policies */
 };
 
 /*!
@@ -296,11 +302,20 @@
 	This bit can only be set. Code that has the kill flag set will never be dynamically invalid
 	(and live). Note however that a change in static validity does not necessarily trigger instant
 	death.
+
+	@constant kSecCodeStatusDebugged
+	Indicated that code has been debugged by another process that was allowed to do so. The debugger
+	causes this to be set when it attachs.
+
+	@constant kSecCodeStatusPlatform
+	Indicates the code is platform code, shipping with the operating system and signed by Apple.
 */
 typedef CF_OPTIONS(uint32_t, SecCodeStatus) {
-	kSecCodeStatusValid =	0x0001,
-	kSecCodeStatusHard =	0x0100,
-	kSecCodeStatusKill =	0x0200,
+	kSecCodeStatusValid     = 0x00000001,
+	kSecCodeStatusHard      = 0x00000100,
+	kSecCodeStatusKill      = 0x00000200,
+	kSecCodeStatusDebugged  = 0x10000000,
+	kSecCodeStatusPlatform  = 0x04000000,
 };
 
 
@@ -337,6 +352,7 @@
 	kSecCodeSignatureHashSHA256						=  2,	/* SHA-256 */
 	kSecCodeSignatureHashSHA256Truncated			=  3,	/* SHA-256 truncated to first 20 bytes */
 	kSecCodeSignatureHashSHA384						=  4,	/* SHA-384 */
+    kSecCodeSignatureHashSHA512                     =  5,   /* SHA-512 */
 };
 
 CF_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Security.framework/Headers/SecAccess.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/Security.framework/Headers/SecAccess.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Security.framework/Headers/SecAccess.h	2018-03-14 16:59:41.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/Security.framework/Headers/SecAccess.h	2018-05-22 22:39:30.000000000 -0700
@@ -127,7 +127,7 @@
 	@param accessRef On return, a pointer to the new access reference.
 	@result A result code.  See "Security Error Codes" (SecBase.h).
 */
-OSStatus SecAccessCreate(CFStringRef descriptor, CFArrayRef __nullable trustedlist, SecAccessRef * __nonnull CF_RETURNS_RETAINED accessRef);
+OSStatus SecAccessCreate(CFStringRef descriptor, CFArrayRef __nullable trustedlist, SecAccessRef * __nonnull CF_RETURNS_RETAINED accessRef) API_UNAVAILABLE(ios);
 
 /*!
 	@function SecAccessCreateFromOwnerAndACL
@@ -189,7 +189,7 @@
 	@param aclList On return, a pointer to a new created CFArray of SecACL instances.  The caller is responsible for calling CFRelease on this array.
 	@result A result code.  See "Security Error Codes" (SecBase.h).
 */
-OSStatus SecAccessCopyACLList(SecAccessRef accessRef, CFArrayRef * __nonnull CF_RETURNS_RETAINED aclList);
+OSStatus SecAccessCopyACLList(SecAccessRef accessRef, CFArrayRef * __nonnull CF_RETURNS_RETAINED aclList) API_UNAVAILABLE(ios);
 
 /*!
 	@function SecAccessCopySelectedACLList
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Security.framework/Headers/SecAsn1Types.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/Security.framework/Headers/SecAsn1Types.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Security.framework/Headers/SecAsn1Types.h	2018-03-14 16:59:41.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/Security.framework/Headers/SecAsn1Types.h	2018-05-22 22:39:30.000000000 -0700
@@ -48,9 +48,7 @@
 #pragma clang diagnostic push
 #pragma clang diagnostic ignored "-Wdeprecated-declarations"
 
-#if TARGET_OS_EMBEDDED || TARGET_IPHONE_SIMULATOR
-/* @@@ We need something that tells us which platform we are building
-   for that let's us distinguish if we are doing an emulator build. */
+#if !TARGET_OS_OSX
 
 typedef struct {
     size_t Length;
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Security.framework/Headers/SecBase.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/Security.framework/Headers/SecBase.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Security.framework/Headers/SecBase.h	2018-03-13 23:03:31.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/Security.framework/Headers/SecBase.h	2018-05-31 01:40:14.000000000 -0700
@@ -30,28 +30,27 @@
 
 // Truth table for following declarations:
 //
-//                            TARGET_OS_OSX  TARGET_OS_OSX    TARGET_OS_IPHONE    TARGET_OS_IPHONE
-//                                           SEC_IOS_ON_OSX                       SEC_IOS_ON_OSX
-// ===================================================================================================
-// SEC_OS_IPHONE                0             1                1                   1
-// SEC_OS_IPHONE_INCLUDES       0             0                1                   1
-// SEC_OS_OSX                   1             0                0                   0
-// SEC_OS_OSX_INCLUDES          1             1                0                   0
+
+//                                          SEC_IOS_ON_OSX                      SEC_IOS_ON_OSX
+// =================================================================================================================
+// SEC_OS_IPHONE            0               1               1                   1                   1
+// SEC_OS_OSX               1               0               0                   0                   0
+// SEC_OS_OSX_INCLUDES      1               1               0                   0                   0
 
 #if TARGET_OS_OSX
   #ifdef SEC_IOS_ON_OSX
     #define SEC_OS_IPHONE 1
-    #define SEC_OS_IPHONE_INCLUDES 0
 
     #define SEC_OS_OSX 0
     #define SEC_OS_OSX_INCLUDES 1
   #endif // SEC_IOS_ON_OSX
 #endif // TARGET_OS_OSX
 
+
+
 #ifndef SEC_OS_IPHONE
     // block above did not fire; set flags to current platform
     #define SEC_OS_IPHONE TARGET_OS_IPHONE
-    #define SEC_OS_IPHONE_INCLUDES TARGET_OS_IPHONE
 
     #define SEC_OS_OSX TARGET_OS_OSX
     #define SEC_OS_OSX_INCLUDES TARGET_OS_OSX
@@ -115,31 +114,29 @@
 */
 typedef struct CF_BRIDGED_TYPE(id) SECTYPE(SecAccessControl) *SecAccessControlRef;
 
-#if SEC_OS_OSX_INCLUDES
-
 /*!
     @typedef SecKeychainRef
     @abstract Contains information about a keychain.
 */
-typedef struct CF_BRIDGED_TYPE(id) SECTYPE(SecKeychain) *SecKeychainRef;
+typedef struct CF_BRIDGED_TYPE(id) SECTYPE(SecKeychain) *SecKeychainRef API_PROHIBITED(ios);
 
 /*!
     @typedef SecKeychainItemRef
     @abstract Contains information about a keychain item.
 */
-typedef struct CF_BRIDGED_TYPE(id) SECTYPE(SecKeychainItem) *SecKeychainItemRef;
+typedef struct CF_BRIDGED_TYPE(id) SECTYPE(SecKeychainItem) *SecKeychainItemRef API_UNAVAILABLE(ios);
 
 /*!
     @typedef SecKeychainSearchRef
     @abstract Contains information about a keychain search.
 */
-typedef struct CF_BRIDGED_TYPE(id) SECTYPE(SecKeychainSearch) *SecKeychainSearchRef;
+typedef struct CF_BRIDGED_TYPE(id) SECTYPE(SecKeychainSearch) *SecKeychainSearchRef API_UNAVAILABLE(ios);
 
 /*!
     @typedef SecKeychainAttrType
     @abstract Represents a keychain attribute type.
 */
-typedef OSType SecKeychainAttrType;
+typedef OSType SecKeychainAttrType API_UNAVAILABLE(ios);
 
 /*!
     @struct SecKeychainAttribute
@@ -148,19 +145,19 @@
     @field length The length of the buffer pointed to by data.
     @field data A pointer to the attribute data.
 */
-struct SecKeychainAttribute
+struct API_UNAVAILABLE(ios) SecKeychainAttribute
 {
     SecKeychainAttrType tag;
     UInt32 length;
     void * __nullable data;
 };
-typedef struct SecKeychainAttribute SecKeychainAttribute;
+typedef struct SecKeychainAttribute SecKeychainAttribute API_UNAVAILABLE(ios);
 
 /*!
     @typedef SecKeychainAttributePtr
     @abstract Represents a pointer to a keychain attribute structure.
 */
-typedef SecKeychainAttribute *SecKeychainAttributePtr;
+typedef SecKeychainAttribute *SecKeychainAttributePtr API_UNAVAILABLE(ios);
 
 /*!
     @typedef SecKeychainAttributeList
@@ -168,42 +165,42 @@
     @field count An unsigned 32-bit integer that represents the number of keychain attributes in the array.
     @field attr A pointer to the first keychain attribute in the array.
 */
-struct SecKeychainAttributeList
+struct API_UNAVAILABLE(ios) SecKeychainAttributeList
 {
     UInt32 count;
     SecKeychainAttribute * __nullable attr;
 };
-typedef struct SecKeychainAttributeList  SecKeychainAttributeList;
+typedef struct SecKeychainAttributeList SecKeychainAttributeList API_UNAVAILABLE(ios);
 
 /*!
     @typedef SecKeychainStatus
     @abstract Represents the status of a keychain.
 */
-typedef UInt32 SecKeychainStatus;
+typedef UInt32 SecKeychainStatus API_UNAVAILABLE(ios);
 
 /*!
     @typedef SecTrustedApplicationRef
     @abstract Contains information about a trusted application.
 */
-typedef struct CF_BRIDGED_TYPE(id) SECTYPE(SecTrustedApplication) *SecTrustedApplicationRef;
+typedef struct CF_BRIDGED_TYPE(id) SECTYPE(SecTrustedApplication) *SecTrustedApplicationRef API_UNAVAILABLE(ios);
 
 /*!
     @typedef SecAccessRef
     @abstract Contains information about an access.
 */
-typedef struct CF_BRIDGED_TYPE(id) SECTYPE(SecAccess) *SecAccessRef;
+typedef struct CF_BRIDGED_TYPE(id) SECTYPE(SecAccess) *SecAccessRef API_UNAVAILABLE(ios);
 
 /*!
     @typedef SecACLRef
     @abstract Contains information about an access control list (ACL) entry.
 */
-typedef struct CF_BRIDGED_TYPE(id) SECTYPE(SecTrust) *SecACLRef;
+typedef struct CF_BRIDGED_TYPE(id) SECTYPE(SecTrust) *SecACLRef API_UNAVAILABLE(ios);
 
 /*!
     @typedef SecPasswordRef
     @abstract Contains information about a password.
 */
-typedef struct CF_BRIDGED_TYPE(id) SECTYPE(SecPassword) *SecPasswordRef;
+typedef struct CF_BRIDGED_TYPE(id) SECTYPE(SecPassword) *SecPasswordRef API_UNAVAILABLE(ios);
 
 /*!
     @typedef SecKeychainAttributeInfo
@@ -213,15 +210,13 @@
     @field format A pointer to the first CSSM_DB_ATTRIBUTE_FORMAT in the array.
     @discussion Each tag and format item form a pair.
 */
-struct SecKeychainAttributeInfo
+struct API_UNAVAILABLE(ios) SecKeychainAttributeInfo
 {
     UInt32 count;
     UInt32 *tag;
     UInt32 * __nullable format;
 };
-typedef struct SecKeychainAttributeInfo  SecKeychainAttributeInfo;
-
-#endif // SEC_OS_OSX_INCLUDES
+typedef struct SecKeychainAttributeInfo SecKeychainAttributeInfo API_UNAVAILABLE(ios);
 
 /*!
     @function SecCopyErrorMessageString
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Security.framework/Headers/SecCertificate.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/Security.framework/Headers/SecCertificate.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Security.framework/Headers/SecCertificate.h	2018-05-01 21:15:46.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/Security.framework/Headers/SecCertificate.h	2018-05-30 21:11:05.000000000 -0700
@@ -49,7 +49,7 @@
 
 #include <Security/cssmtype.h>
 #include <Security/x509defs.h>
-#endif
+#endif // SEC_OS_OSX
 
 __BEGIN_DECLS
 
@@ -145,16 +145,27 @@
 CFDataRef SecCertificateCopyNormalizedSubjectSequence(SecCertificateRef certificate)
     __OSX_AVAILABLE_STARTING(__MAC_10_12_4, __IPHONE_10_3);
 
+/*!
+ @function SecCertificateCopyKey
+ @abstract Retrieves the public key for a given certificate.
+ @param certificate A reference to the certificate from which to retrieve the public key.
+ @result A reference to the public key for the specified certificate. Your code must release this reference by calling the CFRelease function. If the public key has an encoding issue or uses an unsupported algorithm, the returned reference will be null.
+ */
+__nullable CF_RETURNS_RETAINED
+SecKeyRef SecCertificateCopyKey(SecCertificateRef certificate)
+    API_AVAILABLE(macos(10.14), ios(12.0), watchos(5.0), tvos(12.0));
+
 #if TARGET_OS_IPHONE
 /*!
  @function SecCertificateCopyPublicKey
  @abstract Retrieves the public key for a given certificate.
  @param certificate A reference to the certificate from which to retrieve the public key.
  @result A reference to the public key for the specified certificate. Your code must release this reference by calling the CFRelease function.
+ @discussion NOTE: Deprecated in iOS 12.0; use SecCertificateCopyKey instead for cross-platform availability.
  */
 __nullable
 SecKeyRef SecCertificateCopyPublicKey(SecCertificateRef certificate)
-    __OSX_AVAILABLE_STARTING(__MAC_NA, __IPHONE_10_3);
+    API_DEPRECATED_WITH_REPLACEMENT("SecCertificateCopyKey", ios(10.3, 12.0)) API_UNAVAILABLE(macos);
 #endif
 
 #if TARGET_OS_OSX
@@ -164,9 +175,10 @@
  @param certificate A reference to the certificate from which to retrieve the public key.
  @param key On return, a reference to the public key for the specified certificate. Your code must release this reference by calling the CFRelease function.
  @result A result code. See "Security Error Codes" (SecBase.h).
+ @discussion NOTE: Deprecated in macOS 10.14; use SecCertificateCopyKey instead for cross-platform availability.
  */
 OSStatus SecCertificateCopyPublicKey(SecCertificateRef certificate, SecKeyRef * __nonnull CF_RETURNS_RETAINED key)
-    __OSX_AVAILABLE_STARTING(__MAC_10_3, __IPHONE_NA);
+    API_DEPRECATED_WITH_REPLACEMENT("SecCertificateCopyKey", macos(10.3, 10.14)) API_UNAVAILABLE(ios);
 #endif
 
 /*!
@@ -189,7 +201,7 @@
  */
 __nullable
 CFDataRef SecCertificateCopySerialNumber(SecCertificateRef certificate)
-    __OSX_AVAILABLE_BUT_DEPRECATED_MSG(__MAC_NA, __MAC_NA, __IPHONE_10_3, __IPHONE_11_0, "SecCertificateCopySerialNumber is deprecated. Use SecCertificateCopySerialNumberData instead.");
+    API_DEPRECATED_WITH_REPLACEMENT("SecCertificateCopySerialNumberData", ios(10.3, 11.0)) API_UNAVAILABLE(macos);
 #endif
 
 #if TARGET_OS_OSX
@@ -202,7 +214,7 @@
  */
 __nullable
 CFDataRef SecCertificateCopySerialNumber(SecCertificateRef certificate, CFErrorRef *error)
-    __OSX_AVAILABLE_BUT_DEPRECATED_MSG(__MAC_10_7, __MAC_10_13, __IPHONE_NA, __IPHONE_NA, "SecCertificateCopySerialNumber is deprecated. Use SecCertificateCopySerialNumberData instead.");
+    API_DEPRECATED_WITH_REPLACEMENT("SecCertificateCopySerialNumberData", macos(10.7, 10.13)) API_UNAVAILABLE(ios);
 #endif
 
 /*
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Security.framework/Headers/SecCode.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/Security.framework/Headers/SecCode.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Security.framework/Headers/SecCode.h	2018-03-14 16:59:41.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/Security.framework/Headers/SecCode.h	2018-05-22 22:39:30.000000000 -0700
@@ -455,6 +455,7 @@
 extern const CFStringRef kSecCodeInfoTrust;			/* Signing */
 extern const CFStringRef kSecCodeInfoUnique;		/* generic */
 extern const CFStringRef kSecCodeInfoCdHashes;		/* generic */
+extern const CFStringRef kSecCodeInfoRuntimeVersion; /*generic */
 
 OSStatus SecCodeCopySigningInformation(SecStaticCodeRef code, SecCSFlags flags,
 	CFDictionaryRef * __nonnull CF_RETURNS_RETAINED information);
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Security.framework/Headers/SecImportExport.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/Security.framework/Headers/SecImportExport.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Security.framework/Headers/SecImportExport.h	2018-05-01 21:15:53.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/Security.framework/Headers/SecImportExport.h	2018-05-22 22:39:30.000000000 -0700
@@ -314,7 +314,7 @@
      SecItemImportExportFlags               flags,                   /* kSecItemPemArmour, etc. */
      const SecItemImportExportKeyParameters * __nullable keyParams,  /* optional */
      CFDataRef * __nonnull CF_RETURNS_RETAINED exportedData)         /* external representation returned here */
-          API_AVAILABLE(macos(10.7), ios(NA), bridgeos(NA));
+          API_AVAILABLE(macos(10.7), ios(NA));
 /*
  * SecKeychainItemImport()
  *
@@ -640,7 +640,7 @@
      const SecItemImportExportKeyParameters * __nullable keyParams, /* optional */
      SecKeychainRef __nullable               importKeychain,        /* optional */
      CFArrayRef * __nullable CF_RETURNS_RETAINED outItems)          /* optional */
-          API_AVAILABLE(macos(10.7), ios(NA), bridgeos(NA));
+          API_AVAILABLE(macos(10.7), ios(NA));
 #endif /* SEC_OS_OSX */
 
 /*!
@@ -653,9 +653,9 @@
 extern const CFStringRef kSecImportExportPassphrase
     API_AVAILABLE(macos(10.6), ios(2.0));
 extern const CFStringRef kSecImportExportKeychain
-    API_AVAILABLE(macos(10.7), ios(NA), bridgeos(NA));
+    API_AVAILABLE(macos(10.7), ios(NA));
 extern const CFStringRef kSecImportExportAccess
-    API_AVAILABLE(macos(10.7), ios(NA), bridgeos(NA));
+    API_AVAILABLE(macos(10.7), ios(NA));
 
 /*!
     @enum Import/Export item description
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Security.framework/Headers/SecItem.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/Security.framework/Headers/SecItem.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Security.framework/Headers/SecItem.h	2018-05-01 21:16:01.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/Security.framework/Headers/SecItem.h	2018-05-31 01:40:14.000000000 -0700
@@ -449,7 +449,7 @@
 extern const CFStringRef kSecAttrAccessible
     API_AVAILABLE(macos(10.9), ios(4.0));
 extern const CFStringRef kSecAttrAccess
-    API_AVAILABLE(macos(10.7), ios(NA), bridgeos(NA));
+    API_AVAILABLE(macos(10.7), ios(NA));
 extern const CFStringRef kSecAttrAccessControl
     API_AVAILABLE(macos(10.10), ios(8.0));
 extern const CFStringRef kSecAttrAccessGroup
@@ -523,11 +523,11 @@
 extern const CFStringRef kSecAttrKeyType
     API_AVAILABLE(macos(10.6), ios(2.0));
 extern const CFStringRef kSecAttrPRF
-    API_AVAILABLE(macos(10.7), ios(NA), bridgeos(NA));
+    API_AVAILABLE(macos(10.7), ios(NA));
 extern const CFStringRef kSecAttrSalt
-    API_AVAILABLE(macos(10.7), ios(NA), bridgeos(NA));
+    API_AVAILABLE(macos(10.7), ios(NA));
 extern const CFStringRef kSecAttrRounds
-    API_AVAILABLE(macos(10.7), ios(NA), bridgeos(NA));
+    API_AVAILABLE(macos(10.7), ios(NA));
 extern const CFStringRef kSecAttrKeySizeInBits
     API_AVAILABLE(macos(10.6), ios(2.0));
 extern const CFStringRef kSecAttrEffectiveKeySize
@@ -783,21 +783,21 @@
 extern const CFStringRef kSecAttrKeyTypeRSA
     API_AVAILABLE(macos(10.7), ios(2.0));
 extern const CFStringRef kSecAttrKeyTypeDSA
-    API_AVAILABLE(macos(10.7), ios(NA), bridgeos(NA));
+    API_AVAILABLE(macos(10.7), ios(NA));
 extern const CFStringRef kSecAttrKeyTypeAES
-    API_AVAILABLE(macos(10.7), ios(NA), bridgeos(NA));
+    API_AVAILABLE(macos(10.7), ios(NA));
 extern const CFStringRef kSecAttrKeyTypeDES
-    API_AVAILABLE(macos(10.7), ios(NA), bridgeos(NA));
+    API_AVAILABLE(macos(10.7), ios(NA));
 extern const CFStringRef kSecAttrKeyType3DES
-    API_AVAILABLE(macos(10.7), ios(NA), bridgeos(NA));
+    API_AVAILABLE(macos(10.7), ios(NA));
 extern const CFStringRef kSecAttrKeyTypeRC4
-    API_AVAILABLE(macos(10.7), ios(NA), bridgeos(NA));
+    API_AVAILABLE(macos(10.7), ios(NA));
 extern const CFStringRef kSecAttrKeyTypeRC2
-    API_AVAILABLE(macos(10.7), ios(NA), bridgeos(NA));
+    API_AVAILABLE(macos(10.7), ios(NA));
 extern const CFStringRef kSecAttrKeyTypeCAST
-    API_AVAILABLE(macos(10.7), ios(NA), bridgeos(NA));
+    API_AVAILABLE(macos(10.7), ios(NA));
 extern const CFStringRef kSecAttrKeyTypeECDSA
-    API_AVAILABLE(macos(10.7), ios(NA), bridgeos(NA));
+    API_AVAILABLE(macos(10.7), ios(NA));
 extern const CFStringRef kSecAttrKeyTypeEC
     API_AVAILABLE(macos(10.9), ios(4.0));
 extern const CFStringRef kSecAttrKeyTypeECSECPrimeRandom
@@ -814,15 +814,15 @@
      @constant kSecAttrPRFHmacAlgSHA512
 */
 extern const CFStringRef kSecAttrPRFHmacAlgSHA1
-    API_AVAILABLE(macos(10.7), ios(NA), bridgeos(NA));
+    API_AVAILABLE(macos(10.7), ios(NA));
 extern const CFStringRef kSecAttrPRFHmacAlgSHA224
-    API_AVAILABLE(macos(10.7), ios(NA), bridgeos(NA));
+    API_AVAILABLE(macos(10.7), ios(NA));
 extern const CFStringRef kSecAttrPRFHmacAlgSHA256
-    API_AVAILABLE(macos(10.7), ios(NA), bridgeos(NA));
+    API_AVAILABLE(macos(10.7), ios(NA));
 extern const CFStringRef kSecAttrPRFHmacAlgSHA384
-    API_AVAILABLE(macos(10.7), ios(NA), bridgeos(NA));
+    API_AVAILABLE(macos(10.7), ios(NA));
 extern const CFStringRef kSecAttrPRFHmacAlgSHA512
-      API_AVAILABLE(macos(10.7), ios(NA), bridgeos(NA));
+      API_AVAILABLE(macos(10.7), ios(NA));
 
 
 /*!
@@ -902,17 +902,17 @@
 extern const CFStringRef kSecMatchSubjectContains
     API_AVAILABLE(macos(10.6), ios(2.0));
 extern const CFStringRef kSecMatchSubjectStartsWith
-    API_AVAILABLE(macos(10.7), ios(NA), bridgeos(NA));
+    API_AVAILABLE(macos(10.7), ios(NA));
 extern const CFStringRef kSecMatchSubjectEndsWith
-    API_AVAILABLE(macos(10.7), ios(NA), bridgeos(NA));
+    API_AVAILABLE(macos(10.7), ios(NA));
 extern const CFStringRef kSecMatchSubjectWholeString
-    API_AVAILABLE(macos(10.7), ios(NA), bridgeos(NA));
+    API_AVAILABLE(macos(10.7), ios(NA));
 extern const CFStringRef kSecMatchCaseInsensitive
     API_AVAILABLE(macos(10.6), ios(2.0));
 extern const CFStringRef kSecMatchDiacriticInsensitive
-    API_AVAILABLE(macos(10.7), ios(NA), bridgeos(NA));
+    API_AVAILABLE(macos(10.7), ios(NA));
 extern const CFStringRef kSecMatchWidthInsensitive
-    API_AVAILABLE(macos(10.7), ios(NA), bridgeos(NA));
+    API_AVAILABLE(macos(10.7), ios(NA));
 extern const CFStringRef kSecMatchTrustedOnly
     API_AVAILABLE(macos(10.6), ios(2.0));
 extern const CFStringRef kSecMatchValidOnDate
@@ -1023,7 +1023,7 @@
 extern const CFStringRef kSecUseItemList
     API_AVAILABLE(macos(10.6), ios(2.0));
 extern const CFStringRef kSecUseKeychain
-    API_AVAILABLE(macos(10.7), ios(NA), bridgeos(NA));
+    API_AVAILABLE(macos(10.7), ios(NA));
 extern const CFStringRef kSecUseOperationPrompt
     API_AVAILABLE(macos(10.10), ios(8.0));
 extern const CFStringRef kSecUseNoAuthenticationUI
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Security.framework/Headers/SecKeychain.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/Security.framework/Headers/SecKeychain.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Security.framework/Headers/SecKeychain.h	2018-03-14 16:59:41.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/Security.framework/Headers/SecKeychain.h	2018-05-22 22:39:30.000000000 -0700
@@ -249,14 +249,14 @@
 	@field pid The id of the process that generated this event.
 	@discussion The SecKeychainCallbackInfo type represents a structure that contains information about the keychain event for which your application is being notified. For information on how to write a keychain event callback function, see SecKeychainCallback. 
 */
-struct SecKeychainCallbackInfo 
+struct API_UNAVAILABLE(ios) SecKeychainCallbackInfo
 {
     UInt32                          version;
     SecKeychainItemRef __nonnull	item;
     SecKeychainRef __nonnull		keychain;
 	pid_t                           pid;
 };
-typedef struct SecKeychainCallbackInfo SecKeychainCallbackInfo;
+typedef struct SecKeychainCallbackInfo SecKeychainCallbackInfo API_UNAVAILABLE(ios);
 									
 /*!
 	@function SecKeychainGetTypeID
@@ -296,7 +296,7 @@
     @param keychain On return, a pointer to a keychain reference. The memory that keychain occupies must be released by calling CFRelease when finished with it.
 	@result A result code.  See "Security Error Codes" (SecBase.h). In addition, errSecParam (-50) may be returned if the keychain parameter is invalid (NULL).
 */
-OSStatus SecKeychainCreate(const char *pathName, UInt32 passwordLength, const void * __nullable password, Boolean promptUser, SecAccessRef __nullable initialAccess, SecKeychainRef * __nonnull CF_RETURNS_RETAINED keychain);
+OSStatus SecKeychainCreate(const char *pathName, UInt32 passwordLength, const void * __nullable password, Boolean promptUser, SecAccessRef __nullable initialAccess, SecKeychainRef * __nonnull CF_RETURNS_RETAINED keychain) API_UNAVAILABLE(ios);
 
 /*!
 	@function SecKeychainDelete
@@ -304,7 +304,7 @@
     @param keychainOrArray A single keychain reference or a reference to an array of keychains to delete. IMPORTANT: SecKeychainDelete does not dispose the memory occupied by keychain references; use the CFRelease function when you are completely finished with a keychain.
 	@result A result code.  See "Security Error Codes" (SecBase.h). In addition, errSecInvalidKeychain (-25295) may be returned if the keychain parameter is invalid (NULL).
 */
-OSStatus SecKeychainDelete(SecKeychainRef __nullable keychainOrArray);
+OSStatus SecKeychainDelete(SecKeychainRef __nullable keychainOrArray) API_UNAVAILABLE(ios);
 
 /*!
 	@function SecKeychainSetSettings
@@ -313,7 +313,7 @@
  	@param newSettings A pointer to the new keychain settings.
 	@result A result code.  See "Security Error Codes" (SecBase.h).
 */
-OSStatus SecKeychainSetSettings(SecKeychainRef __nullable keychain, const SecKeychainSettings *newSettings);
+OSStatus SecKeychainSetSettings(SecKeychainRef __nullable keychain, const SecKeychainSettings *newSettings) API_UNAVAILABLE(ios);
 
 /*!
 	@function SecKeychainCopySettings
@@ -322,7 +322,7 @@
     @param outSettings  A pointer to a keychain settings structure. Since this structure is versioned, you must preallocate it and fill in the version of the structure.
  @result A result code.  See "Security Error Codes" (SecBase.h).
 */
-OSStatus SecKeychainCopySettings(SecKeychainRef __nullable keychain, SecKeychainSettings *outSettings);
+OSStatus SecKeychainCopySettings(SecKeychainRef __nullable keychain, SecKeychainSettings *outSettings) API_UNAVAILABLE(ios);
 
 /*!
 	@function SecKeychainUnlock
@@ -334,7 +334,7 @@
 	@result A result code.  See "Security Error Codes" (SecBase.h).
 	@discussion In most cases, your application does not need to call the SecKeychainUnlock function directly, since most Keychain Manager functions that require an unlocked keychain call SecKeychainUnlock automatically. If your application needs to verify that a keychain is unlocked, call the function SecKeychainGetStatus. 
 */
-OSStatus SecKeychainUnlock(SecKeychainRef __nullable keychain, UInt32 passwordLength, const void * __nullable password, Boolean usePassword);
+OSStatus SecKeychainUnlock(SecKeychainRef __nullable keychain, UInt32 passwordLength, const void * __nullable password, Boolean usePassword) API_UNAVAILABLE(ios);
 
 /*!
 	@function SecKeychainLock
@@ -342,14 +342,14 @@
     @param keychain A reference to the keychain to lock.
 	@result A result code.  See "Security Error Codes" (SecBase.h).
 */
-OSStatus SecKeychainLock(SecKeychainRef	__nullable keychain);
+OSStatus SecKeychainLock(SecKeychainRef	__nullable keychain) API_UNAVAILABLE(ios);
 
 /*!
 	@function SecKeychainLockAll
 	@abstract Locks all keychains belonging to the current user.
 	@result A result code.  See "Security Error Codes" (SecBase.h).
 */
-OSStatus SecKeychainLockAll(void);
+OSStatus SecKeychainLockAll(void) API_UNAVAILABLE(ios);
 
 /*!
 	@function SecKeychainCopyDefault
@@ -357,7 +357,7 @@
 	@param keychain On return, a pointer to the default keychain reference.
 	@result A result code.  See "Security Error Codes" (SecBase.h).
 */
-OSStatus SecKeychainCopyDefault(SecKeychainRef * __nonnull CF_RETURNS_RETAINED keychain);
+OSStatus SecKeychainCopyDefault(SecKeychainRef * __nonnull CF_RETURNS_RETAINED keychain) API_UNAVAILABLE(ios);
 
 /*!
 	@function SecKeychainSetDefault
@@ -365,7 +365,7 @@
 	@param keychain A reference to the keychain to set as default.
 	@result A result code.  See "Security Error Codes" (SecBase.h). In addition, errSecParam (-50) may be returned if the keychain parameter is invalid (NULL).
 */
-OSStatus SecKeychainSetDefault(SecKeychainRef __nullable keychain);
+OSStatus SecKeychainSetDefault(SecKeychainRef __nullable keychain) API_UNAVAILABLE(ios);
 
 /*!
 	@function SecKeychainCopySearchList
@@ -373,7 +373,7 @@
 	@param searchList The returned list of keychains to search. When finished with the array, you must call CFRelease() to release the memory.
 	@result A result code.  See "Security Error Codes" (SecBase.h). In addition, errSecParam (-50) may be returned if the keychain list is not specified (NULL).
 */
-OSStatus SecKeychainCopySearchList(CFArrayRef * __nonnull CF_RETURNS_RETAINED searchList);
+OSStatus SecKeychainCopySearchList(CFArrayRef * __nonnull CF_RETURNS_RETAINED searchList) API_UNAVAILABLE(ios);
 
 /*!
 	@function SecKeychainSetSearchList
@@ -381,7 +381,7 @@
 	@param searchList The list of keychains to use in a search list when the SecKeychainCopySearchList function is called. An empty array clears the search list.
 	@result A result code.  See "Security Error Codes" (SecBase.h). In addition, errSecParam (-50) may be returned if the keychain list is not specified (NULL).
 */
-OSStatus SecKeychainSetSearchList(CFArrayRef searchList);
+OSStatus SecKeychainSetSearchList(CFArrayRef searchList) API_UNAVAILABLE(ios);
 
 
 /*
@@ -410,7 +410,7 @@
 	@param keychainStatus On return, a pointer to the status of the specified keychain.  See KeychainStatus for valid status constants.
     @result A result code.  See "Security Error Codes" (SecBase.h).
 */
-OSStatus SecKeychainGetStatus(SecKeychainRef __nullable keychain, SecKeychainStatus *keychainStatus);
+OSStatus SecKeychainGetStatus(SecKeychainRef __nullable keychain, SecKeychainStatus *keychainStatus) API_UNAVAILABLE(ios);
 
 /*!
 	@function SecKeychainGetPath
@@ -420,7 +420,7 @@
 	@param pathName On return, the POSIX path to the keychain.
     @result A result code.  See "Security Error Codes" (SecBase.h).
 */
-OSStatus SecKeychainGetPath(SecKeychainRef __nullable keychain, UInt32 *ioPathLength, char *pathName);
+OSStatus SecKeychainGetPath(SecKeychainRef __nullable keychain, UInt32 *ioPathLength, char *pathName) API_UNAVAILABLE(ios);
 
 #pragma mark ---- Keychain Item Attribute Information ----
 /*!
@@ -432,7 +432,7 @@
     @result A result code.  See "Security Error Codes" (SecBase.h). In addition, errSecParam (-50) may be returned if not enough valid parameters were supplied (NULL).
 	@discussion Warning, this call returns more attributes than are support by the old style Keychain API and passing them into older calls will yield an invalid attribute error. The recommended call to retrieve the attribute values is the SecKeychainItemCopyAttributesAndData function.
 */
-OSStatus SecKeychainAttributeInfoForItemID(SecKeychainRef __nullable keychain,  UInt32 itemID, SecKeychainAttributeInfo * __nullable * __nonnull info);
+OSStatus SecKeychainAttributeInfoForItemID(SecKeychainRef __nullable keychain,  UInt32 itemID, SecKeychainAttributeInfo * __nullable * __nonnull info) API_UNAVAILABLE(ios);
 
 /*!
 	@function SecKeychainFreeAttributeInfo
@@ -440,7 +440,7 @@
 	@param info A pointer to the keychain attribute information to release.
     @result A result code.  See "Security Error Codes" (SecBase.h). In addition, errSecParam (-50) may be returned if not enough valid parameters were supplied (NULL).
 */
-OSStatus SecKeychainFreeAttributeInfo(SecKeychainAttributeInfo *info);
+OSStatus SecKeychainFreeAttributeInfo(SecKeychainAttributeInfo *info) API_UNAVAILABLE(ios);
 
 #pragma mark ---- Keychain Manager Callbacks ----
  
@@ -459,7 +459,7 @@
 
 	To add your callback function, use the SecKeychainAddCallback function.  To remove your callback function, use the SecKeychainRemoveCallback function.
 */
-typedef OSStatus (*SecKeychainCallback)(SecKeychainEvent keychainEvent, SecKeychainCallbackInfo *info, void * __nullable context);
+typedef OSStatus (*SecKeychainCallback)(SecKeychainEvent keychainEvent, SecKeychainCallbackInfo *info, void * __nullable context) API_UNAVAILABLE(ios);
 
 /*!
 	@function SecKeychainAddCallback
@@ -469,7 +469,7 @@
 	@param userContext A pointer to application-defined storage that will be passed to your callback function. Your application can use this to associate any particular call of SecKeychainAddCallback with any particular call of your keychain event callback function.
     @result A result code.  See "Security Error Codes" (SecBase.h).
 */
-OSStatus SecKeychainAddCallback(SecKeychainCallback callbackFunction, SecKeychainEventMask eventMask, void * __nullable userContext);
+OSStatus SecKeychainAddCallback(SecKeychainCallback callbackFunction, SecKeychainEventMask eventMask, void * __nullable userContext) API_UNAVAILABLE(ios);
 
 /*!
 	@function SecKeychainRemoveCallback
@@ -477,7 +477,7 @@
 	@param callbackFunction The callback function pointer to remove 
 	@result A result code.  See "Security Error Codes" (SecBase.h).
 */
-OSStatus SecKeychainRemoveCallback(SecKeychainCallback callbackFunction);
+OSStatus SecKeychainRemoveCallback(SecKeychainCallback callbackFunction) API_UNAVAILABLE(ios);
 
 #pragma mark ---- High Level Keychain Manager Calls ----
 /*!
@@ -501,7 +501,7 @@
 	@result A result code.  See "Security Error Codes" (SecBase.h).
 	@discussion The SecKeychainAddInternetPassword function adds a new Internet server password to the specified keychain. Required parameters to identify the password are serverName and accountName (you cannot pass NULL for both parameters). In addition, some protocols may require an optional securityDomain when authentication is requested. SecKeychainAddInternetPassword optionally returns a reference to the newly added item. 
 */
-OSStatus SecKeychainAddInternetPassword(SecKeychainRef __nullable keychain, UInt32 serverNameLength, const char * __nullable serverName, UInt32 securityDomainLength, const char * __nullable securityDomain, UInt32 accountNameLength, const char * __nullable accountName, UInt32 pathLength, const char * __nullable path, UInt16 port, SecProtocolType protocol, SecAuthenticationType authenticationType, UInt32 passwordLength, const void *passwordData, SecKeychainItemRef * __nullable CF_RETURNS_RETAINED itemRef);
+OSStatus SecKeychainAddInternetPassword(SecKeychainRef __nullable keychain, UInt32 serverNameLength, const char * __nullable serverName, UInt32 securityDomainLength, const char * __nullable securityDomain, UInt32 accountNameLength, const char * __nullable accountName, UInt32 pathLength, const char * __nullable path, UInt16 port, SecProtocolType protocol, SecAuthenticationType authenticationType, UInt32 passwordLength, const void *passwordData, SecKeychainItemRef * __nullable CF_RETURNS_RETAINED itemRef) API_UNAVAILABLE(ios);
 
 /*!
 	@function SecKeychainFindInternetPassword
@@ -524,7 +524,7 @@
 	@result A result code.  See "Security Error Codes" (SecBase.h).
 	@discussion The SecKeychainFindInternetPassword function finds the first Internet password item which matches the attributes you provide. Most attributes are optional; you should pass only as many as you need to narrow the search sufficiently for your application's intended use. SecKeychainFindInternetPassword optionally returns a reference to the found item.
 */
-OSStatus SecKeychainFindInternetPassword(CFTypeRef __nullable keychainOrArray, UInt32 serverNameLength, const char * __nullable serverName, UInt32 securityDomainLength, const char * __nullable securityDomain, UInt32 accountNameLength, const char * __nullable accountName, UInt32 pathLength, const char * __nullable path, UInt16 port, SecProtocolType protocol, SecAuthenticationType authenticationType, UInt32 * __nullable passwordLength, void * __nullable * __nullable passwordData, SecKeychainItemRef * __nullable CF_RETURNS_RETAINED itemRef);
+OSStatus SecKeychainFindInternetPassword(CFTypeRef __nullable keychainOrArray, UInt32 serverNameLength, const char * __nullable serverName, UInt32 securityDomainLength, const char * __nullable securityDomain, UInt32 accountNameLength, const char * __nullable accountName, UInt32 pathLength, const char * __nullable path, UInt16 port, SecProtocolType protocol, SecAuthenticationType authenticationType, UInt32 * __nullable passwordLength, void * __nullable * __nullable passwordData, SecKeychainItemRef * __nullable CF_RETURNS_RETAINED itemRef) API_UNAVAILABLE(ios);
 
 /*!
 	@function SecKeychainAddGenericPassword
@@ -540,7 +540,7 @@
 	@result A result code. See "Security Error Codes" (SecBase.h).
 	@discussion The SecKeychainAddGenericPassword function adds a new generic password to the default keychain. Required parameters to identify the password are serviceName and accountName, which are application-defined strings. SecKeychainAddGenericPassword optionally returns a reference to the newly added item. 
 */
-OSStatus SecKeychainAddGenericPassword(SecKeychainRef __nullable keychain, UInt32 serviceNameLength, const char * __nullable serviceName, UInt32 accountNameLength, const char * __nullable accountName, UInt32 passwordLength, const void *passwordData, SecKeychainItemRef * __nullable CF_RETURNS_RETAINED itemRef);
+OSStatus SecKeychainAddGenericPassword(SecKeychainRef __nullable keychain, UInt32 serviceNameLength, const char * __nullable serviceName, UInt32 accountNameLength, const char * __nullable accountName, UInt32 passwordLength, const void *passwordData, SecKeychainItemRef * __nullable CF_RETURNS_RETAINED itemRef) API_UNAVAILABLE(ios);
 
 /*!
 	@function SecKeychainFindGenericPassword
@@ -556,7 +556,7 @@
 	@result A result code.  See "Security Error Codes" (SecBase.h).
 	@discussion The SecKeychainFindGenericPassword function finds the first generic password item which matches the attributes you provide. Most attributes are optional; you should pass only as many as you need to narrow the search sufficiently for your application's intended use. SecKeychainFindGenericPassword optionally returns a reference to the found item. 
 */
-OSStatus SecKeychainFindGenericPassword(CFTypeRef __nullable keychainOrArray,  UInt32 serviceNameLength, const char * __nullable serviceName, UInt32 accountNameLength, const char * __nullable accountName, UInt32 * __nullable passwordLength, void * __nullable * __nullable passwordData, SecKeychainItemRef * __nullable CF_RETURNS_RETAINED itemRef);
+OSStatus SecKeychainFindGenericPassword(CFTypeRef __nullable keychainOrArray,  UInt32 serviceNameLength, const char * __nullable serviceName, UInt32 accountNameLength, const char * __nullable accountName, UInt32 * __nullable passwordLength, void * __nullable * __nullable passwordData, SecKeychainItemRef * __nullable CF_RETURNS_RETAINED itemRef) API_UNAVAILABLE(ios);
 
 #pragma mark ---- Managing User Interaction ----
 /*!
@@ -565,7 +565,7 @@
 	@param state A boolean representing the state of user interaction.  You should pass TRUE to allow user interaction, and FALSE to disallow user interaction
 	@result A result code.  See "Security Error Codes" (SecBase.h).
 */
-OSStatus SecKeychainSetUserInteractionAllowed(Boolean state);
+OSStatus SecKeychainSetUserInteractionAllowed(Boolean state) API_UNAVAILABLE(ios);
 
 /*!
 	@function SecKeychainGetUserInteractionAllowed
@@ -573,7 +573,7 @@
 	@param state On return, a pointer to the current state of user interaction.  If this is TRUE then user interaction is allowed, if it is FALSE, then user interaction is not allowed.
 	@result A result code.  See "Security Error Codes" (SecBase.h).
 */
-OSStatus SecKeychainGetUserInteractionAllowed(Boolean *state);
+OSStatus SecKeychainGetUserInteractionAllowed(Boolean *state) API_UNAVAILABLE(ios);
 
 #pragma mark ---- CSSM Bridge Functions ----
 /*!
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Security.framework/Headers/SecKeychainItem.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/Security.framework/Headers/SecKeychainItem.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Security.framework/Headers/SecKeychainItem.h	2018-03-14 16:59:41.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/Security.framework/Headers/SecKeychainItem.h	2018-05-22 22:39:30.000000000 -0700
@@ -160,7 +160,7 @@
     @result A result code. See "Security Error Codes" (SecBase.h).
 	@discussion The keychain item is written to the keychain's permanent data store. If the keychain item has not previously been added to a keychain, a call to the SecKeychainItemModifyContent function does nothing and returns errSecSuccess.
 */
-OSStatus SecKeychainItemModifyAttributesAndData(SecKeychainItemRef itemRef, const SecKeychainAttributeList * __nullable attrList, UInt32 length, const void * __nullable data);
+OSStatus SecKeychainItemModifyAttributesAndData(SecKeychainItemRef itemRef, const SecKeychainAttributeList * __nullable attrList, UInt32 length, const void * __nullable data) API_UNAVAILABLE(ios);
 
 /*!
 	@function SecKeychainItemCreateFromContent
@@ -176,7 +176,7 @@
 */
 OSStatus SecKeychainItemCreateFromContent(SecItemClass itemClass, SecKeychainAttributeList *attrList,
 		UInt32 length, const void * __nullable data, SecKeychainRef __nullable keychainRef,
-		SecAccessRef __nullable initialAccess, SecKeychainItemRef * __nullable CF_RETURNS_RETAINED itemRef);
+		SecAccessRef __nullable initialAccess, SecKeychainItemRef * __nullable CF_RETURNS_RETAINED itemRef) API_UNAVAILABLE(ios);
 
 /*!
 	@function SecKeychainItemModifyContent
@@ -187,7 +187,7 @@
 	@param data A pointer to a buffer containing the data to store. Pass NULL if you don't need to modify the data.
     @result A result code.  See "Security Error Codes" (SecBase.h).
 */
-OSStatus SecKeychainItemModifyContent(SecKeychainItemRef itemRef, const SecKeychainAttributeList * __nullable attrList, UInt32 length, const void * __nullable data);
+OSStatus SecKeychainItemModifyContent(SecKeychainItemRef itemRef, const SecKeychainAttributeList * __nullable attrList, UInt32 length, const void * __nullable data) API_UNAVAILABLE(ios);
 
 /*!
 	@function SecKeychainItemCopyContent
@@ -199,7 +199,7 @@
 	@param outData On return, a pointer to a buffer containing the data in this item. Pass NULL if you don't need to retrieve the data. You must call SecKeychainItemFreeContent when you no longer need the data.
     @result A result code. See "Security Error Codes" (SecBase.h). In addition, errSecParam (-50) may be returned if not enough valid parameters are supplied.
 */
-OSStatus SecKeychainItemCopyContent(SecKeychainItemRef itemRef, SecItemClass * __nullable itemClass, SecKeychainAttributeList * __nullable attrList, UInt32 * __nullable length, void * __nullable * __nullable outData);
+OSStatus SecKeychainItemCopyContent(SecKeychainItemRef itemRef, SecItemClass * __nullable itemClass, SecKeychainAttributeList * __nullable attrList, UInt32 * __nullable length, void * __nullable * __nullable outData) API_UNAVAILABLE(ios);
 
 /*!
 	@function SecKeychainItemFreeContent
@@ -207,7 +207,7 @@
 	@param attrList A pointer to the attribute list to release. Pass NULL to ignore this parameter.
     @param data A pointer to the data buffer to release. Pass NULL to ignore this parameter.
 */
-OSStatus SecKeychainItemFreeContent(SecKeychainAttributeList * __nullable attrList, void * __nullable data);
+OSStatus SecKeychainItemFreeContent(SecKeychainAttributeList * __nullable attrList, void * __nullable data) API_UNAVAILABLE(ios);
 
 /*!
 	@function SecKeychainItemCopyAttributesAndData
@@ -220,7 +220,7 @@
 	@param outData On return, a pointer to a buffer containing the data in this item. Pass NULL if you don't need to retrieve the data. You must call SecKeychainItemFreeAttributesAndData when you no longer need the data.
     @result A result code. See "Security Error Codes" (SecBase.h). In addition, errSecParam (-50) may be returned if not enough valid parameters are supplied.
 */
-OSStatus SecKeychainItemCopyAttributesAndData(SecKeychainItemRef itemRef, SecKeychainAttributeInfo * __nullable info, SecItemClass * __nullable itemClass, SecKeychainAttributeList * __nullable * __nullable attrList, UInt32 * __nullable length, void * __nullable * __nullable outData);
+OSStatus SecKeychainItemCopyAttributesAndData(SecKeychainItemRef itemRef, SecKeychainAttributeInfo * __nullable info, SecItemClass * __nullable itemClass, SecKeychainAttributeList * __nullable * __nullable attrList, UInt32 * __nullable length, void * __nullable * __nullable outData) API_UNAVAILABLE(ios);
 
 /*!
 	@function SecKeychainItemFreeAttributesAndData
@@ -229,7 +229,7 @@
     @param data A pointer to the data buffer to release. Pass NULL to ignore this parameter.
     @result A result code. See "Security Error Codes" (SecBase.h).
 */
-OSStatus SecKeychainItemFreeAttributesAndData(SecKeychainAttributeList * __nullable attrList, void * __nullable data);
+OSStatus SecKeychainItemFreeAttributesAndData(SecKeychainAttributeList * __nullable attrList, void * __nullable data) API_UNAVAILABLE(ios);
 
 /*!
 	@function SecKeychainItemDelete
@@ -238,7 +238,7 @@
     @result A result code. See "Security Error Codes" (SecBase.h).
 	@discussion If itemRef has not previously been added to the keychain, SecKeychainItemDelete does nothing and returns errSecSuccess. IMPORTANT: SecKeychainItemDelete does not dispose the memory occupied by the item reference itself; use the CFRelease function when you are completely finished with an item.
 */
-OSStatus SecKeychainItemDelete(SecKeychainItemRef itemRef);
+OSStatus SecKeychainItemDelete(SecKeychainItemRef itemRef) API_UNAVAILABLE(ios);
 
 /*!
 	@function SecKeychainItemCopyKeychain
@@ -247,7 +247,7 @@
 	@param keychainRef On return, the keychain reference for the specified item. Release this reference by calling the CFRelease function.
     @result A result code. See "Security Error Codes" (SecBase.h).
 */
-OSStatus SecKeychainItemCopyKeychain(SecKeychainItemRef itemRef, SecKeychainRef * __nonnull CF_RETURNS_RETAINED keychainRef);
+OSStatus SecKeychainItemCopyKeychain(SecKeychainItemRef itemRef, SecKeychainRef * __nonnull CF_RETURNS_RETAINED keychainRef) API_UNAVAILABLE(ios);
 
 /*!
 	@function SecKeychainItemCreateCopy
@@ -259,7 +259,7 @@
     @result A result code. See "Security Error Codes" (SecBase.h).
 */
 OSStatus SecKeychainItemCreateCopy(SecKeychainItemRef itemRef, SecKeychainRef __nullable destKeychainRef,
-	SecAccessRef __nullable initialAccess, SecKeychainItemRef * __nonnull CF_RETURNS_RETAINED itemCopy);
+	SecAccessRef __nullable initialAccess, SecKeychainItemRef * __nonnull CF_RETURNS_RETAINED itemCopy) API_UNAVAILABLE(ios);
 
 /*!
     @function SecKeychainItemCreatePersistentReference
@@ -268,7 +268,7 @@
     @param persistentItemRef On return, a CFDataRef containing a persistent reference. You must release this data reference by calling the CFRelease function.
     @result A result code. See "Security Error Codes" (SecBase.h).
 */
-OSStatus SecKeychainItemCreatePersistentReference(SecKeychainItemRef itemRef, CFDataRef * __nonnull CF_RETURNS_RETAINED persistentItemRef);
+OSStatus SecKeychainItemCreatePersistentReference(SecKeychainItemRef itemRef, CFDataRef * __nonnull CF_RETURNS_RETAINED persistentItemRef) API_UNAVAILABLE(ios);
 
 
 /*!
@@ -278,7 +278,7 @@
     @param itemRef On return, a SecKeychainItemRef for the keychain item described by the persistent reference. You must release this item reference by calling the CFRelease function.
     @result A result code. See "Security Error Codes" (SecBase.h).
 */
-OSStatus SecKeychainItemCopyFromPersistentReference(CFDataRef persistentItemRef, SecKeychainItemRef * __nonnull CF_RETURNS_RETAINED itemRef);
+OSStatus SecKeychainItemCopyFromPersistentReference(CFDataRef persistentItemRef, SecKeychainItemRef * __nonnull CF_RETURNS_RETAINED itemRef) API_UNAVAILABLE(ios);
 
 
 #pragma mark ---- CSSM Bridge Functions ----
@@ -312,7 +312,7 @@
     @param access On return, a reference to the keychain item's access.
     @result A result code. See "Security Error Codes" (SecBase.h).
 */
-OSStatus SecKeychainItemCopyAccess(SecKeychainItemRef itemRef, SecAccessRef * __nonnull CF_RETURNS_RETAINED access);
+OSStatus SecKeychainItemCopyAccess(SecKeychainItemRef itemRef, SecAccessRef * __nonnull CF_RETURNS_RETAINED access) API_UNAVAILABLE(ios);
 
 /*!
 	@function SecKeychainItemSetAccess
@@ -321,7 +321,7 @@
     @param access A reference to an access to replace the keychain item's current access.
     @result A result code. See "Security Error Codes" (SecBase.h).
 */
-OSStatus SecKeychainItemSetAccess(SecKeychainItemRef itemRef, SecAccessRef access);
+OSStatus SecKeychainItemSetAccess(SecKeychainItemRef itemRef, SecAccessRef access) API_UNAVAILABLE(ios);
 
 CF_ASSUME_NONNULL_END
 
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Security.framework/Headers/SecProtocol.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/Security.framework/Headers/SecProtocol.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Security.framework/Headers/SecProtocol.h	1969-12-31 16:00:00.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/Security.framework/Headers/SecProtocol.h	2018-05-22 22:39:30.000000000 -0700
@@ -0,0 +1,32 @@
+/*
+ * Copyright (c) 2018 Apple Inc. All Rights Reserved.
+ *
+ * @APPLE_LICENSE_HEADER_START@
+ *
+ * This file contains Original Code and/or Modifications of Original Code
+ * as defined in and that are subject to the Apple Public Source License
+ * Version 2.0 (the 'License'). You may not use this file except in
+ * compliance with the License. Please obtain a copy of the License at
+ * http://www.opensource.apple.com/apsl/ and read it before using this
+ * file.
+ *
+ * The Original Code and all software distributed under the License are
+ * distributed on an 'AS IS' basis, WITHOUT WARRANTY OF ANY KIND, EITHER
+ * EXPRESS OR IMPLIED, AND APPLE HEREBY DISCLAIMS ALL SUCH WARRANTIES,
+ * INCLUDING WITHOUT LIMITATION, ANY WARRANTIES OF MERCHANTABILITY,
+ * FITNESS FOR A PARTICULAR PURPOSE, QUIET ENJOYMENT OR NON-INFRINGEMENT.
+ * Please see the License for the specific language governing rights and
+ * limitations under the License.
+ *
+ * @APPLE_LICENSE_HEADER_END@
+ */
+
+#ifndef SecProtocol_h
+#define SecProtocol_h
+
+#include <Security/SecProtocolObject.h>
+#include <Security/SecProtocolTypes.h>
+#include <Security/SecProtocolOptions.h>
+#include <Security/SecProtocolMetadata.h>
+
+#endif // SecProtocol_h
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Security.framework/Headers/SecProtocolMetadata.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/Security.framework/Headers/SecProtocolMetadata.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Security.framework/Headers/SecProtocolMetadata.h	1969-12-31 16:00:00.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/Security.framework/Headers/SecProtocolMetadata.h	2018-05-31 01:40:14.000000000 -0700
@@ -0,0 +1,323 @@
+/*
+ * Copyright (c) 2018 Apple Inc. All Rights Reserved.
+ *
+ * @APPLE_LICENSE_HEADER_START@
+ *
+ * This file contains Original Code and/or Modifications of Original Code
+ * as defined in and that are subject to the Apple Public Source License
+ * Version 2.0 (the 'License'). You may not use this file except in
+ * compliance with the License. Please obtain a copy of the License at
+ * http://www.opensource.apple.com/apsl/ and read it before using this
+ * file.
+ *
+ * The Original Code and all software distributed under the License are
+ * distributed on an 'AS IS' basis, WITHOUT WARRANTY OF ANY KIND, EITHER
+ * EXPRESS OR IMPLIED, AND APPLE HEREBY DISCLAIMS ALL SUCH WARRANTIES,
+ * INCLUDING WITHOUT LIMITATION, ANY WARRANTIES OF MERCHANTABILITY,
+ * FITNESS FOR A PARTICULAR PURPOSE, QUIET ENJOYMENT OR NON-INFRINGEMENT.
+ * Please see the License for the specific language governing rights and
+ * limitations under the License.
+ *
+ * @APPLE_LICENSE_HEADER_END@
+ */
+
+#ifndef SecProtocolMetadata_h
+#define SecProtocolMetadata_h
+
+#include <Security/SecProtocolObject.h>
+#include <Security/SecProtocolTypes.h>
+#include <Security/SecBase.h>
+#include <Security/SecureTransport.h>
+
+#include <dispatch/dispatch.h>
+#include <os/object.h>
+
+/*!
+ * The following diagram shows how clients interact with sec_protocol_options
+ * and sec_protocol_metadata when configuring and using network security protocols.
+ *
+ *                    +--------+
+ *                    | Client |
+ *                    +-+---/ \+
+ *                      |    |
+ *        +-------------+    +-------------+
+ *        | (1) set             (2) get    |
+ *        | options             metadata   |
+ * +-----\ /---------------+  +------------+----------+
+ * | sec_protocol_options  |  | sec_protocol_metadata |
+ * +-----------------------+  +-----------------------+
+ *
+ * Clients configure security protocols with `sec_protocol_options` instances.
+ * And they inspect protocol instances using `sec_protocol_metadata` instances.
+ */
+
+#ifndef SEC_OBJECT_IMPL
+/*!
+ * A `sec_protocol_metadata` instance conatins read-only properties of a connected and configured
+ * security protocol. Clients use this object to read information about a protocol instance. Properties
+ * include, for example, the negotiated TLS version, ciphersuite, and peer certificates.
+ */
+SEC_OBJECT_DECL(sec_protocol_metadata);
+#endif // !SEC_OBJECT_IMPL
+
+__BEGIN_DECLS
+
+SEC_ASSUME_NONNULL_BEGIN
+
+/*!
+ * @function sec_protocol_metadata_get_negotiated_protocol
+ *
+ * @abstract
+ *      Get the application protocol negotiated, e.g., via the TLS ALPN extension.
+ *
+ * @param metadata
+ *      A `sec_protocol_metadata_t` instance.
+ *
+ * @return A NULL-terminated string carrying the negotiated protocol.
+ */
+API_AVAILABLE(macos(10.14), ios(12.0), watchos(5.0), tvos(12.0))
+const char * _Nullable
+sec_protocol_metadata_get_negotiated_protocol(sec_protocol_metadata_t metadata);
+
+/*!
+ * @function sec_protocol_metadata_copy_peer_public_key
+ *
+ * @abstract
+ *      Get the protocol instance peer's public key.
+ *
+ * @param metadata
+ *      A `sec_protocol_metadata_t` instance.
+ *
+ * @return A `dispatch_data_t` containing the peer's raw public key.
+ */
+API_AVAILABLE(macos(10.14), ios(12.0), watchos(5.0), tvos(12.0))
+SEC_RETURNS_RETAINED _Nullable dispatch_data_t
+sec_protocol_metadata_copy_peer_public_key(sec_protocol_metadata_t metadata);
+
+/*!
+ * @function sec_protocol_metadata_get_negotiated_protocol_version
+ *
+ * @abstract
+ *      Get the negotiated TLS version.
+ *
+ * @param metadata
+ *      A `sec_protocol_metadata_t` instance.
+ *
+ * @return A SSLProtocol enum of the TLS version.
+ */
+API_AVAILABLE(macos(10.14), ios(12.0), watchos(5.0), tvos(12.0))
+SSLProtocol
+sec_protocol_metadata_get_negotiated_protocol_version(sec_protocol_metadata_t metadata);
+
+/*!
+ * @function sec_protocol_metadata_get_negotiated_ciphersuite
+ *
+ * @abstract
+ *      Get the negotiated TLS ciphersuite.
+ *
+ * @param metadata
+ *      A `sec_protocol_metadata_t` instance.
+ *
+ * @return A SSLCipherSuite.
+ */
+API_AVAILABLE(macos(10.14), ios(12.0), watchos(5.0), tvos(12.0))
+SSLCipherSuite
+sec_protocol_metadata_get_negotiated_ciphersuite(sec_protocol_metadata_t metadata);
+
+/*!
+ * @function sec_protocol_metadata_get_early_data_accepted
+ *
+ * @abstract
+ *      Determine if early data was accepted by the peer.
+ *
+ * @param metadata
+ *      A `sec_protocol_metadata_t` instance.
+ *
+ * @return A bool indicating if early data was accepted.
+ */
+API_AVAILABLE(macos(10.14), ios(12.0), watchos(5.0), tvos(12.0))
+bool
+sec_protocol_metadata_get_early_data_accepted(sec_protocol_metadata_t metadata);
+
+#ifdef __BLOCKS__
+/*!
+ * @function sec_protocol_metadata_access_peer_certificate_chain
+ *
+ * @abstract
+ *      Get the certificate chain of the protocol instance peer.
+ *
+ * @param metadata
+ *      A `sec_protocol_metadata_t` instance.
+ *
+ * @param handler
+ *      A block to invoke one or more times with sec_certificate_t objects
+ *
+ * @return Returns true if the peer certificates were accessible, false otherwise.
+ */
+API_AVAILABLE(macos(10.14), ios(12.0), watchos(5.0), tvos(12.0))
+bool
+sec_protocol_metadata_access_peer_certificate_chain(sec_protocol_metadata_t metadata,
+                                                    void (^handler)(sec_certificate_t certificate));
+
+/*!
+ * @function sec_protocol_metadata_copy_ocsp_response
+ *
+ * @abstract
+ *      Get the OCSP response from the protocol instance peer.
+ *
+ * @param metadata
+ *      A `sec_protocol_metadata_t` instance.
+ *
+ * @param handler
+ *      A block to invoke one or more times with OCSP data
+ *
+ * @return Returns true if the OSCP response was accessible, false otherwise.
+ */
+API_AVAILABLE(macos(10.14), ios(12.0), watchos(5.0), tvos(12.0))
+bool
+sec_protocol_metadata_access_ocsp_response(sec_protocol_metadata_t metadata,
+                                           void (^handler)(dispatch_data_t ocsp_data));
+
+/*!
+ * @function sec_protocol_metadata_access_supported_signature_algorithms
+ *
+ * @abstract
+ *      Get the signature algorithms supported by the peer. Clients may call this
+ *      in response to a challenge block.
+ *
+ * @param metadata
+ *      A `sec_protocol_metadata_t` instance.
+ *
+ * @param handler
+ *      A block to invoke one or more times with OCSP data
+ *
+ * @return Returns true if the supported signature list was accessible, false otherwise.
+ */
+API_AVAILABLE(macos(10.14), ios(12.0), watchos(5.0), tvos(12.0))
+bool
+sec_protocol_metadata_access_supported_signature_algorithms(sec_protocol_metadata_t metadata,
+                                                            void (^handler)(uint16_t signature_algorithm));
+
+/*!
+ * @function sec_protocol_metadata_access_distinguished_names
+ *
+ * @abstract
+ *      Get the X.509 Distinguished Names from the protocol instance peer.
+ *
+ * @param metadata
+ *      A `sec_protocol_metadata_t` instance.
+ *
+ * @param handler
+ *      A block to invoke one or more times with distinguished_name data
+ *
+ * @return Returns true if the distinguished names were accessible, false otherwise.
+ */
+API_AVAILABLE(macos(10.14), ios(12.0), watchos(5.0), tvos(12.0))
+bool
+sec_protocol_metadata_access_distinguished_names(sec_protocol_metadata_t metadata,
+                                                 void (^handler)(dispatch_data_t distinguished_name));
+#endif // __BLOCKS__
+
+/*!
+ * @function sec_protocol_metadata_peers_are_equal
+ *
+ * @abstract
+ *      Compare peer information for two `sec_protocol_metadata` instances.
+ *      This comparison does not include protocol configuration options, e.g., ciphersuites.
+ *
+ * @param metadataA
+ *      A `sec_protocol_metadata_t` instance.
+ *
+ * @param metadataB
+ *      A `sec_protocol_metadata_t` instance.
+ *
+ * @return Returns true if both metadata values refer to the same peer, and false otherwise.
+ */
+API_AVAILABLE(macos(10.14), ios(12.0), watchos(5.0), tvos(12.0))
+bool
+sec_protocol_metadata_peers_are_equal(sec_protocol_metadata_t metadataA, sec_protocol_metadata_t metadataB);
+
+/*!
+ * @function sec_protocol_metadata_challenge_parameters_are_equal
+ *
+ * @abstract
+ *      Compare challenge-relevant information for two `sec_protocol_metadata` instances.
+ *
+ *      This comparison includes all information relevant to a challenge request, including:
+ *      distinguished names, signature algorithms, and supported certificate types.
+ *      See Section 7.4.4 of RFC5246 for more details.
+ *
+ * @param metadataA
+ *      A `sec_protocol_metadata_t` instance.
+ *
+ * @param metadataB
+ *      A `sec_protocol_metadata_t` instance.
+ *
+ * @return Returns true if both metadata values have the same challenge parameters.
+ */
+API_AVAILABLE(macos(10.14), ios(12.0), watchos(5.0), tvos(12.0))
+bool
+sec_protocol_metadata_challenge_parameters_are_equal(sec_protocol_metadata_t metadataA, sec_protocol_metadata_t metadataB);
+
+/*!
+ * @function sec_protocol_metadata_create_secret
+ *
+ * @abstract
+ *      Export a secret, e.g., a cryptographic key, derived from the protocol metadata using a label string.
+ *
+ * @param metadata
+ *      A `sec_protocol_metadata_t` instance.
+ *
+ * @param label_len
+ *      Length of the KDF label string.
+ *
+ * @param label
+ *      KDF label string.
+ *
+ * @param exporter_length
+ *      Length of the secret to be exported.
+ *
+ * @return Returns a dispatch_data_t object carrying the exported secret.
+ */
+API_AVAILABLE(macos(10.14), ios(12.0), watchos(5.0), tvos(12.0))
+SEC_RETURNS_RETAINED _Nullable dispatch_data_t
+sec_protocol_metadata_create_secret(sec_protocol_metadata_t metadata, size_t label_len,
+                                    const char *label, size_t exporter_length);
+
+/*!
+ * @function sec_protocol_metadata_create_secret_with_context
+ *
+ * @abstract
+ *      Export a secret, e.g., a cryptographic key, derived from the protocol metadata using a label and context string.
+ *
+ * @param metadata
+ *      A `sec_protocol_metadata_t` instance.
+ *
+ * @param label_len
+ *      Length of the KDF label string.
+ *
+ * @param label
+ *      KDF label string.
+ *
+ * @param context_len
+ *      Length of the KDF context string.
+ *
+ * @param context
+ *      Constant opaque context value
+ *
+ * @param exporter_length
+ *      Length of the secret to be exported.
+ *
+ * @return Returns a dispatch_data_t object carrying the exported secret.
+ */
+API_AVAILABLE(macos(10.14), ios(12.0), watchos(5.0), tvos(12.0))
+SEC_RETURNS_RETAINED _Nullable dispatch_data_t
+sec_protocol_metadata_create_secret_with_context(sec_protocol_metadata_t metadata, size_t label_len,
+                                                 const char *label, size_t context_len,
+                                                 const uint8_t *context, size_t exporter_length);
+
+SEC_ASSUME_NONNULL_END
+
+__END_DECLS
+
+#endif // SecProtocolMetadata_h
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Security.framework/Headers/SecProtocolObject.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/Security.framework/Headers/SecProtocolObject.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Security.framework/Headers/SecProtocolObject.h	1969-12-31 16:00:00.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/Security.framework/Headers/SecProtocolObject.h	2018-05-22 22:39:30.000000000 -0700
@@ -0,0 +1,71 @@
+/*
+ * Copyright (c) 2018 Apple Inc. All Rights Reserved.
+ *
+ * @APPLE_LICENSE_HEADER_START@
+ *
+ * This file contains Original Code and/or Modifications of Original Code
+ * as defined in and that are subject to the Apple Public Source License
+ * Version 2.0 (the 'License'). You may not use this file except in
+ * compliance with the License. Please obtain a copy of the License at
+ * http://www.opensource.apple.com/apsl/ and read it before using this
+ * file.
+ *
+ * The Original Code and all software distributed under the License are
+ * distributed on an 'AS IS' basis, WITHOUT WARRANTY OF ANY KIND, EITHER
+ * EXPRESS OR IMPLIED, AND APPLE HEREBY DISCLAIMS ALL SUCH WARRANTIES,
+ * INCLUDING WITHOUT LIMITATION, ANY WARRANTIES OF MERCHANTABILITY,
+ * FITNESS FOR A PARTICULAR PURPOSE, QUIET ENJOYMENT OR NON-INFRINGEMENT.
+ * Please see the License for the specific language governing rights and
+ * limitations under the License.
+ *
+ * @APPLE_LICENSE_HEADER_END@
+ */
+
+#ifndef SecProtocolObject_h
+#define SecProtocolObject_h
+
+#include <sys/cdefs.h>
+#include <os/object.h>
+
+#if OS_OBJECT_USE_OBJC
+#  define SEC_OBJECT_DECL(type) OS_OBJECT_DECL(type)
+#else // OS_OBJECT_USE_OBJC
+#  define SEC_OBJECT_DECL(type)                \
+struct type;                        \
+typedef    struct type *type##_t
+#endif // OS_OBJECT_USE_OBJC
+
+#if __has_feature(assume_nonnull)
+#  define SEC_ASSUME_NONNULL_BEGIN _Pragma("clang assume_nonnull begin")
+#  define SEC_ASSUME_NONNULL_END   _Pragma("clang assume_nonnull end")
+#else // !__has_feature(assume_nonnull)
+#  define SEC_ASSUME_NONNULL_BEGIN
+#  define SEC_ASSUME_NONNULL_END
+#endif // !__has_feature(assume_nonnull)
+
+#if defined(__OBJC__) && __has_attribute(ns_returns_retained)
+#  define SEC_RETURNS_RETAINED __attribute__((__ns_returns_retained__))
+#else // __OBJC__ && ns_returns_retained
+#  define SEC_RETURNS_RETAINED
+#endif // __OBJC__ && ns_returns_retained
+
+#if !OS_OBJECT_USE_OBJC_RETAIN_RELEASE
+__BEGIN_DECLS
+__attribute__((visibility("default"))) void *sec_retain(void *obj);
+__attribute__((visibility("default"))) void sec_release(void *obj);
+__END_DECLS
+#else // !OS_OBJECT_USE_OBJC_RETAIN_RELEASE
+#undef sec_retain
+#undef sec_release
+#define sec_retain(object) [(object) retain]
+#define sec_release(object) [(object) release]
+#endif // !OS_OBJECT_USE_OBJC_RETAIN_RELEASE
+
+#ifndef SEC_OBJECT_IMPL
+/*!
+ * A `sec_object` is a generic, ARC-able type wrapper for common CoreFoundation Security types.
+ */
+SEC_OBJECT_DECL(sec_object);
+#endif // !SEC_OBJECT_IMPL
+
+#endif // SecProtocolObject_h
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Security.framework/Headers/SecProtocolOptions.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/Security.framework/Headers/SecProtocolOptions.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Security.framework/Headers/SecProtocolOptions.h	1969-12-31 16:00:00.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/Security.framework/Headers/SecProtocolOptions.h	2018-05-22 22:39:30.000000000 -0700
@@ -0,0 +1,495 @@
+/*
+ * Copyright (c) 2018 Apple Inc. All Rights Reserved.
+ *
+ * @APPLE_LICENSE_HEADER_START@
+ *
+ * This file contains Original Code and/or Modifications of Original Code
+ * as defined in and that are subject to the Apple Public Source License
+ * Version 2.0 (the 'License'). You may not use this file except in
+ * compliance with the License. Please obtain a copy of the License at
+ * http://www.opensource.apple.com/apsl/ and read it before using this
+ * file.
+ *
+ * The Original Code and all software distributed under the License are
+ * distributed on an 'AS IS' basis, WITHOUT WARRANTY OF ANY KIND, EITHER
+ * EXPRESS OR IMPLIED, AND APPLE HEREBY DISCLAIMS ALL SUCH WARRANTIES,
+ * INCLUDING WITHOUT LIMITATION, ANY WARRANTIES OF MERCHANTABILITY,
+ * FITNESS FOR A PARTICULAR PURPOSE, QUIET ENJOYMENT OR NON-INFRINGEMENT.
+ * Please see the License for the specific language governing rights and
+ * limitations under the License.
+ *
+ * @APPLE_LICENSE_HEADER_END@
+ */
+
+#ifndef SecProtocolOptions_h
+#define SecProtocolOptions_h
+
+#include <Security/SecProtocolObject.h>
+#include <Security/SecBase.h>
+#include <Security/SecureTransport.h>
+#include <Security/SecTrust.h>
+#include <Security/SecCertificate.h>
+#include <Security/SecIdentity.h>
+#include <Security/SecProtocolMetadata.h>
+
+#include <dispatch/dispatch.h>
+#include <os/object.h>
+
+/*!
+ * The following diagram shows how clients interact with sec_protocol_options
+ * and sec_protocol_metadata when configuring and using network security protocols.
+ *
+ *                    +--------+
+ *                    | Client |
+ *                    +-+---/ \+
+ *                      |    |
+ *        +-------------+    +-------------+
+ *        | (1) set             (2) get    |
+ *        | options             metadata   |
+ * +-----\ /---------------+  +------------+----------+
+ * | sec_protocol_options  |  | sec_protocol_metadata |
+ * +-----------------------+  +-----------------------+
+ *
+ * Clients configure security protocols with `sec_protocol_options` instances.
+ * And they inspect protocol instances using `sec_protocol_metadata` instances.
+ */
+
+#ifndef SEC_OBJECT_IMPL
+/*!
+ * A `sec_protocol_options` instance is a container of options for security protocol instances,
+ * such as TLS. Protocol options are used to configure security protocols in the network stack.
+ * For example, clients may set the maximum and minimum allowed TLS versions through protocol
+ * options.
+ */
+SEC_OBJECT_DECL(sec_protocol_options);
+#endif // !SEC_OBJECT_IMPL
+
+__BEGIN_DECLS
+
+SEC_ASSUME_NONNULL_BEGIN
+
+/*!
+ * @function sec_protocol_options_set_local_identity
+ *
+ * @abstract
+ *      Set the local identity to be used for this protocol instance.
+ *
+ * @param options
+ *      A `sec_protocol_options_t` instance.
+ *
+ * @param identity
+ *      A `sec_identity_t` instance carrying the private key and certificate.
+ */
+API_AVAILABLE(macos(10.14), ios(12.0), watchos(5.0), tvos(12.0))
+void
+sec_protocol_options_set_local_identity(sec_protocol_options_t options, sec_identity_t identity);
+
+/*!
+ * @function sec_protocol_options_add_tls_ciphersuite
+ *
+ * @abstract
+ *      Add a TLS ciphersuite to the set of enabled ciphersuites.
+ *
+ * @param options
+ *      A `sec_protocol_options_t` instance.
+ *
+ * @param ciphersuite
+ *      A SSLCipherSuite value.
+ */
+API_AVAILABLE(macos(10.14), ios(12.0), watchos(5.0), tvos(12.0))
+void
+sec_protocol_options_add_tls_ciphersuite(sec_protocol_options_t options, SSLCipherSuite ciphersuite);
+
+/*!
+ * @function sec_protocol_options_add_tls_ciphersuite_group
+ *
+ * @abstract
+ *      Add a TLS ciphersuite group to the set of enabled ciphersuites.
+ *
+ * @param options
+ *      A `sec_protocol_options_t` instance.
+ *
+ * @param group
+ *      A SSLCipherSuiteGroup value.
+ */
+API_AVAILABLE(macos(10.14), ios(12.0), watchos(5.0), tvos(12.0))
+void
+sec_protocol_options_add_tls_ciphersuite_group(sec_protocol_options_t options, SSLCiphersuiteGroup group);
+
+/*!
+ * @function sec_protocol_options_set_tls_min_version
+ *
+ * @abstract
+ *      Set the minimum support TLS version.
+ *
+ * @param options
+ *      A `sec_protocol_options_t` instance.
+ *
+ * @param version
+ *      A SSLProtocol enum value.
+ */
+API_AVAILABLE(macos(10.14), ios(12.0), watchos(5.0), tvos(12.0))
+void
+sec_protocol_options_set_tls_min_version(sec_protocol_options_t options, SSLProtocol version);
+
+/*!
+ * @function sec_protocol_options_set_tls_max_version
+ *
+ * @abstract
+ *      Set the maximum support TLS version.
+ *
+ * @param options
+ *      A `sec_protocol_options_t` instance.
+ *
+ * @param version
+ *      A SSLProtocol enum value.
+ */
+API_AVAILABLE(macos(10.14), ios(12.0), watchos(5.0), tvos(12.0))
+void
+sec_protocol_options_set_tls_max_version(sec_protocol_options_t options, SSLProtocol version);
+
+/*!
+ * @function sec_protocol_options_add_tls_application_protocol
+ *
+ * @abstract
+ *      Add an application protocol supported by clients of this protocol instance.
+ *
+ * @param options
+ *      A `sec_protocol_options_t` instance.
+ *
+ * @param application_protocol
+ *      A NULL-terminated string defining the application protocol.
+ */
+API_AVAILABLE(macos(10.14), ios(12.0), watchos(5.0), tvos(12.0))
+void
+sec_protocol_options_add_tls_application_protocol(sec_protocol_options_t options, const char *application_protocol);
+
+/*!
+ * @function sec_protocol_options_set_tls_server_name
+ *
+ * @abstract
+ *      Set the server (domain) name to be used in the TLS SNI. This will override
+ *      the server name obtained from the endpoint.
+ *
+ * @param options
+ *      A `sec_protocol_options_t` instance.
+ *
+ * @param server_name
+ *      A NULL-terminated string carrying the server (domain) name.
+ */
+API_AVAILABLE(macos(10.14), ios(12.0), watchos(5.0), tvos(12.0))
+void
+sec_protocol_options_set_tls_server_name(sec_protocol_options_t options, const char *server_name);
+
+/*!
+ * @function sec_protocol_options_set_tls_diffie_hellman_parameters
+ *
+ * @abstract
+ *      Set the supported Diffie-Hellman parameters.
+ *
+ * @param options
+ *      A `sec_protocol_options_t` instance.
+ *
+ * @param params
+ *      A dispatch_data_t containing legacy Diffie-Hellman parameters.
+ */
+API_AVAILABLE(macos(10.14), ios(12.0), watchos(5.0), tvos(12.0))
+void
+sec_protocol_options_set_tls_diffie_hellman_parameters(sec_protocol_options_t options, dispatch_data_t params);
+
+/*!
+ * @function sec_protocol_options_add_pre_shared_key
+ *
+ * @abstract
+ *      Add a pre-shared key (PSK) and its identity to the options.
+ *
+ * @param options
+ *      A `sec_protocol_options_t` instance.
+ *
+ * @param psk
+ *      A dispatch_data_t containing a PSK blob.
+ *
+ * @param psk_identity
+ *      A dispatch_data_t containing a PSK identity blob.
+ */
+API_AVAILABLE(macos(10.14), ios(12.0), watchos(5.0), tvos(12.0))
+void
+sec_protocol_options_add_pre_shared_key(sec_protocol_options_t options, dispatch_data_t psk, dispatch_data_t psk_identity);
+
+/*!
+ * @function sec_protocol_options_set_tls_tickets_enabled
+ *
+ * @abstract
+ *      Enable or disable TLS session ticket support.
+ *
+ * @param options
+ *      A `sec_protocol_options_t` instance.
+ *
+ * @param tickets_enabled
+ *      Flag to enable or disable TLS session ticket support.
+ */
+API_AVAILABLE(macos(10.14), ios(12.0), watchos(5.0), tvos(12.0))
+void
+sec_protocol_options_set_tls_tickets_enabled(sec_protocol_options_t options, bool tickets_enabled);
+
+/*!
+ * @function sec_protocol_options_set_tls_is_fallback_attempt
+ *
+ * @abstract
+ *      Signal if this is a TLS fallback attempt.
+ *
+ *      A fallback attempt is one following a previously failed TLS connection
+ *      due to version or parameter incompatibility, e.g., when speaking to a server
+ *      that does not support a client-offered ciphersuite.
+ *
+ *      Clients MUST NOT enable fallback for fresh connections.
+ *
+ * @param options
+ *      A `sec_protocol_options_t` instance.
+ *
+ * @param is_fallback_attempt
+ *      Set a flag indicating that this is a TLS fallback attempt.
+ */
+API_AVAILABLE(macos(10.14), ios(12.0), watchos(5.0), tvos(12.0))
+void
+sec_protocol_options_set_tls_is_fallback_attempt(sec_protocol_options_t options, bool is_fallback_attempt);
+
+/*!
+ * @function sec_protocol_options_set_tls_resumption_enabled
+ *
+ * @abstract
+ *      Enable or disable TLS session resumption.
+ *
+ * @param options
+ *      A `sec_protocol_options_t` instance.
+ *
+ * @param resumption_enabled
+ *      Flag to enable or disable TLS session resumption.
+ */
+API_AVAILABLE(macos(10.14), ios(12.0), watchos(5.0), tvos(12.0))
+void
+sec_protocol_options_set_tls_resumption_enabled(sec_protocol_options_t options, bool resumption_enabled);
+
+/*!
+ * @function sec_protocol_options_set_tls_false_start_enabled
+ *
+ * @abstract
+ *      Enable or disable TLS False Start.
+ *
+ * @param options
+ *      A `sec_protocol_options_t` instance.
+ *
+ * @param false_start_enabled
+ *      Flag to enable or disable TLS False Start.
+ */
+API_AVAILABLE(macos(10.14), ios(12.0), watchos(5.0), tvos(12.0))
+void
+sec_protocol_options_set_tls_false_start_enabled(sec_protocol_options_t options, bool false_start_enabled);
+
+/*!
+ * @function nw_protocol_options_set_tls_ocsp_enabled
+ *
+ * @abstract
+ *      Enable or disable OCSP support.
+ *
+ * @param options
+ *      A `sec_protocol_options_t` instance.
+ *
+ * @param ocsp_enabled
+ *      Flag to enable or disable OCSP support.
+ */
+API_AVAILABLE(macos(10.14), ios(12.0), watchos(5.0), tvos(12.0))
+void
+sec_protocol_options_set_tls_ocsp_enabled(sec_protocol_options_t options, bool ocsp_enabled);
+
+/*!
+ * @function sec_protocol_options_set_tls_sct_enabled
+ *
+ * @abstract
+ *      Enable or disable SCT (signed certificate timestamp) support.
+ *
+ * @param options
+ *      A `sec_protocol_options_t` instance.
+ *
+ * @param sct_enabled
+ *      Flag to enable or disable SCT support.
+ */
+API_AVAILABLE(macos(10.14), ios(12.0), watchos(5.0), tvos(12.0))
+void
+sec_protocol_options_set_tls_sct_enabled(sec_protocol_options_t options, bool sct_enabled);
+
+/*!
+ * @function sec_protocol_options_set_tls_renegotiation_enabled
+ *
+ * @abstract
+ *      Enable or disable TLS (1.2 and prior) session renegotiation. This defaults to `true`.
+ *
+ * @param options
+ *      A `sec_protocol_options_t` instance.
+ *
+ * @param renegotiation_enabled
+ *      Flag to enable or disable TLS (1.2 and prior) session renegotiation.
+ */
+API_AVAILABLE(macos(10.14), ios(12.0), watchos(5.0), tvos(12.0))
+void
+sec_protocol_options_set_tls_renegotiation_enabled(sec_protocol_options_t options, bool renegotiation_enabled);
+
+/*!
+ * @function sec_protocol_options_set_peer_authentication_required
+ *
+ * @abstract
+ *      Enable or disable peer authentication. Clients default to true, whereas servers default to false.
+ *
+ * @param options
+ *      A `sec_protocol_options_t` instance.
+ *
+ * @param peer_authentication_required
+ *      Flag to enable or disable mandatory peer authentication.
+ */
+API_AVAILABLE(macos(10.14), ios(12.0), watchos(5.0), tvos(12.0))
+void
+sec_protocol_options_set_peer_authentication_required(sec_protocol_options_t options, bool peer_authentication_required);
+
+#ifdef __BLOCKS__
+
+/*!
+ * @block sec_protocol_key_update_complete_t
+ *
+ * @abstract
+ *      Block to be invoked when a key update event is handled.
+ */
+typedef void (^sec_protocol_key_update_complete_t)(void);
+
+/*!
+ * @block sec_protocol_key_update_t
+ *
+ * @abstract
+ *      Block to be invoked when the protocol key MUST be updated.
+ *
+ * @param metadata
+ *      A `sec_protocol_metadata_t` instance.
+ *
+ * @param complete
+ *      A `sec_protocol_key_update_complete_t` to be invoked when the key update is complete.
+ */
+typedef void (^sec_protocol_key_update_t)(sec_protocol_metadata_t metadata, sec_protocol_key_update_complete_t complete);
+
+/*!
+ * @block sec_protocol_challenge_complete_t
+ *
+ * @abstract
+ *      Block to be invoked when an identity (authentication) challenge is complete.
+ *
+ * @param identity
+ *      A `sec_identity_t` containing the identity to use for this challenge.
+ */
+typedef void (^sec_protocol_challenge_complete_t)(sec_identity_t identity);
+
+/*!
+ * @block sec_protocol_challenge_t
+ *
+ * @abstract
+ *      Block to be invoked when the protocol instance is issued a challenge (e.g., a TLS certificate request).
+ *
+ * @param metadata
+ *      A `sec_protocol_metadata_t` instance.
+ *
+ * @param complete
+ *      A `sec_protocol_challenge_complete_t` to be invoked when the challenge is complete.
+ */
+typedef void (^sec_protocol_challenge_t)(sec_protocol_metadata_t metadata, sec_protocol_challenge_complete_t complete);
+
+/*!
+ * @block sec_protocol_verify_complete_t
+ *
+ * @abstract
+ *      Block to be invoked when verification is complete.
+ *
+ * @param result
+ *      A `bool` indicating if verification succeeded or failed.
+ */
+typedef void (^sec_protocol_verify_complete_t)(bool result);
+
+/*!
+ * @block sec_protocol_verify_t
+ *
+ * @abstract
+ *      Block to be invoked when the protocol instance must verify the peer.
+ *
+ *      NOTE: this may be called one or more times for a given connection.
+ *
+ * @param metadata
+ *      A `sec_protocol_metadata_t` instance.
+ *
+ * @param trust_ref
+ *      A `sec_trust_t` instance.
+ *
+ * @param complete
+ *      A `sec_protocol_verify_finish_t` to be invoked when verification is complete.
+ */
+typedef void (^sec_protocol_verify_t)(sec_protocol_metadata_t metadata, sec_trust_t trust_ref, sec_protocol_verify_complete_t complete);
+
+/*!
+ * @function sec_protocol_options_set_key_update_block
+ *
+ * @abstract
+ *      Set the key update block.
+ *
+ * @param options
+ *      A `sec_protocol_options_t` instance.
+ *
+ * @param key_update_block
+ *      A `sec_protocol_key_update_t` block.
+ *
+ * @params key_update_queue
+ *      A `dispatch_queue_t` on which the key update block should be called.
+ */
+API_AVAILABLE(macos(10.14), ios(12.0), watchos(5.0), tvos(12.0))
+void
+sec_protocol_options_set_key_update_block(sec_protocol_options_t options, sec_protocol_key_update_t key_update_block, dispatch_queue_t key_update_queue);
+
+/*!
+ * @function sec_protocol_options_set_challenge_block
+ *
+ * @abstract
+ *      Set the challenge block.
+ *
+ * @param options
+ *      A `sec_protocol_options_t` instance.
+ *
+ * @params challenge_block
+ *      A `sec_protocol_challenge_t` block.
+ *
+ * @params challenge_queue
+ *      A `dispatch_queue_t` on which the challenge block should be called.
+ */
+API_AVAILABLE(macos(10.14), ios(12.0), watchos(5.0), tvos(12.0))
+void
+sec_protocol_options_set_challenge_block(sec_protocol_options_t options, sec_protocol_challenge_t challenge_block, dispatch_queue_t challenge_queue);
+
+/*!
+ * @function sec_protocol_options_set_verify_block
+ *
+ * @abstract
+ *      Set the verify block.
+ *
+ * @param options
+ *      A `sec_protocol_options_t` instance.
+ *
+ * @params verify_block
+ *      A `sec_protocol_verify_t` block.
+ *
+ * @params verify_block_queue
+ *      A `dispatch_queue_t` on which the verify block should be called.
+ */
+API_AVAILABLE(macos(10.14), ios(12.0), watchos(5.0), tvos(12.0))
+void
+sec_protocol_options_set_verify_block(sec_protocol_options_t options, sec_protocol_verify_t verify_block, dispatch_queue_t verify_block_queue);
+
+#endif // __BLOCKS__
+
+SEC_ASSUME_NONNULL_END
+
+__END_DECLS
+
+#endif // SecProtocolOptions_h
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Security.framework/Headers/SecProtocolTypes.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/Security.framework/Headers/SecProtocolTypes.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Security.framework/Headers/SecProtocolTypes.h	1969-12-31 16:00:00.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/Security.framework/Headers/SecProtocolTypes.h	2018-05-31 01:41:17.000000000 -0700
@@ -0,0 +1,172 @@
+/*
+ * Copyright (c) 2018 Apple Inc. All Rights Reserved.
+ *
+ * @APPLE_LICENSE_HEADER_START@
+ *
+ * This file contains Original Code and/or Modifications of Original Code
+ * as defined in and that are subject to the Apple Public Source License
+ * Version 2.0 (the 'License'). You may not use this file except in
+ * compliance with the License. Please obtain a copy of the License at
+ * http://www.opensource.apple.com/apsl/ and read it before using this
+ * file.
+ *
+ * The Original Code and all software distributed under the License are
+ * distributed on an 'AS IS' basis, WITHOUT WARRANTY OF ANY KIND, EITHER
+ * EXPRESS OR IMPLIED, AND APPLE HEREBY DISCLAIMS ALL SUCH WARRANTIES,
+ * INCLUDING WITHOUT LIMITATION, ANY WARRANTIES OF MERCHANTABILITY,
+ * FITNESS FOR A PARTICULAR PURPOSE, QUIET ENJOYMENT OR NON-INFRINGEMENT.
+ * Please see the License for the specific language governing rights and
+ * limitations under the License.
+ *
+ * @APPLE_LICENSE_HEADER_END@
+ */
+
+#ifndef SecProtocolTypes_h
+#define SecProtocolTypes_h
+
+#include <Security/SecProtocolObject.h>
+#include <Security/SecTrust.h>
+#include <Security/SecCertificate.h>
+#include <Security/SecIdentity.h>
+
+#ifndef SEC_OBJECT_IMPL
+/*!
+ * These are os_object compatible and ARC-able wrappers around existing CoreFoundation
+ * Security types, including: SecTrustRef, SecIdentityRef, and SecCertificateRef. They allow
+ * clients to use these types in os_object-type APIs and data structures. The underlying
+ * CoreFoundation types may be extracted and used by clients as needed.
+ */
+SEC_OBJECT_DECL(sec_trust);
+SEC_OBJECT_DECL(sec_identity);
+SEC_OBJECT_DECL(sec_certificate);
+#endif // !SEC_OBJECT_IMPL
+
+SEC_ASSUME_NONNULL_BEGIN
+
+/*!
+ * @function sec_trust_create
+ *
+ * @abstract
+ *      Create an ARC-able `sec_trust_t` instance from a `SecTrustRef`.
+ *
+ * @param trust
+ *      A `SecTrustRef` instance.
+ *
+ * @return a `sec_trust_t` instance.
+ */
+API_AVAILABLE(macos(10.14), ios(12.0), watchos(5.0), tvos(12.0))
+SEC_RETURNS_RETAINED _Nullable sec_trust_t
+sec_trust_create(SecTrustRef __nonnull trust);
+
+/*!
+ * @function sec_trust_copy_ref
+ *
+ * @abstract
+ *      Copy a retained reference to the underlying `SecTrustRef` instance.
+ *
+ * @param trust
+ *      A `sec_trust_t` instance.
+ *
+ * @return The underlying `SecTrustRef` instance.
+ */
+API_AVAILABLE(macos(10.14), ios(12.0), watchos(5.0), tvos(12.0))
+SecTrustRef
+sec_trust_copy_ref(sec_trust_t __nonnull trust);
+
+/*!
+ * @function sec_identity_create
+ *
+ * @abstract
+ *      Create an ARC-able `sec_identity_t` instance from a `SecIdentityRef`.
+ *
+ * @param identity
+ *      A `SecIdentityRef` instance.
+ *
+ * @return a `sec_identity_t` instance.
+ */
+API_AVAILABLE(macos(10.14), ios(12.0), watchos(5.0), tvos(12.0))
+SEC_RETURNS_RETAINED _Nullable sec_identity_t
+sec_identity_create(SecIdentityRef __nonnull identity);
+
+/*!
+ * @function sec_identity_create_with_certificates
+ *
+ * @abstract
+ *      Create an ARC-able `sec_identity_t` instance from a `SecIdentityRef` and
+ *      array of SecCertificateRef instances.
+ *
+ * @param identity
+ *      A `SecIdentityRef` instance.
+ *
+ * @param certificates
+ *      An array of `SecCertificateRef` instances.
+ *
+ * @return a `sec_identity_t` instance.
+ */
+API_AVAILABLE(macos(10.14), ios(12.0), watchos(5.0), tvos(12.0))
+SEC_RETURNS_RETAINED _Nullable sec_identity_t
+sec_identity_create_with_certificates(SecIdentityRef __nonnull identity, CFArrayRef __nonnull certificates);
+
+/*!
+ * @function sec_identity_copy_ref
+ *
+ * @abstract
+ *      Copy a retained reference to the underlying `SecIdentityRef` instance.
+ *
+ * @param identity
+ *      A `sec_identity_t` instance.
+ *
+ * @return The underlying `SecIdentityRef` instance.
+ */
+API_AVAILABLE(macos(10.14), ios(12.0), watchos(5.0), tvos(12.0))
+SecIdentityRef
+sec_identity_copy_ref(sec_identity_t __nonnull identity);
+
+/*!
+ * @function sec_identity_copy_certificates_ref
+ *
+ * @abstract
+ *      Copy a retained reference to the underlying `CFArrayRef` container of `SecCertificateRef` types.
+ *
+ * @param identity
+ *      A `sec_identity_t` instance.
+ *
+ * @return The underlying `CFArrayRef` container with `SecCertificateRef` instances.
+ */
+API_AVAILABLE(macos(10.14), ios(12.0), watchos(5.0), tvos(12.0))
+CFArrayRef
+sec_identity_copy_certificates_ref(sec_identity_t __nonnull identity);
+
+/*!
+ * @function sec_certificate_create
+ *
+ * @abstract
+ *      Create an ARC-able `sec_certificate_t` instance from a `SecCertificateRef`.
+ *
+ * @param certificate
+ *      A `SecCertificateRef` instance.
+ *
+ * @return a `sec_certificate_t` instance.
+ */
+API_AVAILABLE(macos(10.14), ios(12.0), watchos(5.0), tvos(12.0))
+SEC_RETURNS_RETAINED _Nullable sec_certificate_t
+sec_certificate_create(SecCertificateRef __nonnull certificate);
+
+/*!
+ * @function sec_certificate_copy_ref
+ *
+ * @abstract
+ *      Copy a retained reference to the underlying `SecCertificateRef` instance.
+ *
+ * @param certificate
+ *      A `sec_certificate_t` instance.
+ *
+ * @return The underlying `SecCertificateRef` instance.
+ */
+API_AVAILABLE(macos(10.14), ios(12.0), watchos(5.0), tvos(12.0))
+SecCertificateRef
+sec_certificate_copy_ref(sec_certificate_t __nonnull certificate);
+
+SEC_ASSUME_NONNULL_END
+
+#endif // SecProtocolTypes_h
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Security.framework/Headers/SecRandom.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/Security.framework/Headers/SecRandom.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Security.framework/Headers/SecRandom.h	2018-03-14 16:59:41.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/Security.framework/Headers/SecRandom.h	2018-05-22 22:39:30.000000000 -0700
@@ -52,9 +52,25 @@
 
 /*!
      @function SecRandomCopyBytes
-     @abstract Return count random bytes in *bytes, allocated by the caller.
-        It is critical to check the return value for error
+
+     @abstract
+     Return count random bytes in *bytes, allocated by the caller. It
+     is critical to check the return value for error.
+
+     @param rnd
+     Only @p kSecRandomDefault is supported.
+
+     @param count
+     The number of bytes to generate.
+
+     @param bytes
+     A buffer to fill with random output.
+
      @result Return 0 on success, any other value on failure.
+
+     @discussion
+     If @p rnd is unrecognized or unsupported, @p kSecRandomDefault is
+     used.
 */
 int SecRandomCopyBytes(SecRandomRef __nullable rnd, size_t count, void *bytes)
     __attribute__ ((warn_unused_result))
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Security.framework/Headers/SecSharedCredential.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/Security.framework/Headers/SecSharedCredential.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Security.framework/Headers/SecSharedCredential.h	1969-12-31 16:00:00.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/Security.framework/Headers/SecSharedCredential.h	2018-05-31 01:39:51.000000000 -0700
@@ -0,0 +1,109 @@
+/*
+ * Copyright (c) 2014-2016 Apple Inc. All Rights Reserved.
+ *
+ * @APPLE_LICENSE_HEADER_START@
+ *
+ * This file contains Original Code and/or Modifications of Original Code
+ * as defined in and that are subject to the Apple Public Source License
+ * Version 2.0 (the 'License'). You may not use this file except in
+ * compliance with the License. Please obtain a copy of the License at
+ * http://www.opensource.apple.com/apsl/ and read it before using this
+ * file.
+ *
+ * The Original Code and all software distributed under the License are
+ * distributed on an 'AS IS' basis, WITHOUT WARRANTY OF ANY KIND, EITHER
+ * EXPRESS OR IMPLIED, AND APPLE HEREBY DISCLAIMS ALL SUCH WARRANTIES,
+ * INCLUDING WITHOUT LIMITATION, ANY WARRANTIES OF MERCHANTABILITY,
+ * FITNESS FOR A PARTICULAR PURPOSE, QUIET ENJOYMENT OR NON-INFRINGEMENT.
+ * Please see the License for the specific language governing rights and
+ * limitations under the License.
+ *
+ * @APPLE_LICENSE_HEADER_END@
+ */
+
+/*!
+ @header SecSharedCredential
+ SecSharedCredential defines CoreFoundation-based functions for
+ storing and requesting shared password-based credentials.
+ These credentials are currently able to be shared with Safari and
+ applications which have a 'com.apple.developer.associated-domains'
+ entitlement that includes the domain being requested.
+ */
+
+#ifndef _SECURITY_SECSHAREDCREDENTIAL_H_
+#define _SECURITY_SECSHAREDCREDENTIAL_H_
+
+#include <Security/SecItem.h>
+#include <CoreFoundation/CoreFoundation.h>
+#include <AvailabilityMacros.h>
+
+__BEGIN_DECLS
+
+CF_ASSUME_NONNULL_BEGIN
+CF_IMPLICIT_BRIDGING_ENABLED
+
+#ifdef __BLOCKS__
+
+/*!
+    @enum Credential Key Constants
+    @discussion Predefined key constants used to get values in a dictionary
+        of credentials returned by SecRequestWebCredential.
+    @constant kSecSharedPassword Specifies a dictionary key whose value is a
+        shared password. You use this key to get a value of type CFStringRef
+        that contains a password.
+*/
+extern const CFStringRef kSecSharedPassword API_AVAILABLE(ios(8.0)) API_UNAVAILABLE(macos, tvos, watchos);
+
+/*!
+ @function SecAddSharedWebCredential
+ @abstract Asynchronously store (or update) a shared password for a website.
+ @param fqdn The fully qualified domain name of the website requiring the password.
+ @param account The account name associated with this password.
+ @param password The password to be stored. Pass NULL to remove a shared password if it exists.
+ @param completionHandler A block which will be invoked when the function has completed. If the shared password was successfully added (or removed), the CFErrorRef parameter passed to the block will be NULL. If the error parameter is non-NULL, an error occurred and the error reference will hold the result. Note: the error reference will be automatically released after this handler is called, though you may optionally retain it for as long as needed.
+ @discussion This function adds a shared password item which will be accessible by Safari and applications that have the specified fully-qualified domain name in their 'com.apple.developer.associated-domains' entitlement. If a shared password item already exists for the specified website and account, it will be updated with the provided password. To remove a password, pass NULL for the password parameter.
+
+ Note: since a request involving shared web credentials may potentially require user interaction or other verification to be approved, this function is dispatched asynchronously; your code provides a completion handler that will be called once the results (if any) are available.
+ */
+void SecAddSharedWebCredential(CFStringRef fqdn, CFStringRef account, CFStringRef __nullable password,
+    void (^completionHandler)(CFErrorRef __nullable error)) API_AVAILABLE(ios(8.0)) API_UNAVAILABLE(macos, tvos, watchos);
+
+/*!
+ @function SecRequestSharedWebCredential
+ @abstract Asynchronously obtain one or more shared passwords for a website.
+ @param fqdn (Optional) Fully qualified domain name of the website for which passwords are being requested. If NULL is passed in this argument, the domain name(s) listed in the calling application's 'com.apple.developer.associated-domains' entitlement are searched implicitly.
+ @param account (Optional) Account name for which passwords are being requested. The account may be NULL to request all shared credentials which are available for the site, allowing the caller to discover an existing account.
+ @param completionHandler A block which will be called to deliver the requested credentials. If no matching items were found, the credentials array will be empty, and the CFErrorRef parameter will provide the error result. Note: the credentials and error references will be automatically released after this handler is called, though you may optionally retain either for as long as needed.
+ @discussion This function requests one or more shared passwords for a given website, depending on whether the optional account parameter is supplied. To obtain results, the website specified in the fqdn parameter must be one which matches an entry in the calling application's 'com.apple.developer.associated-domains' entitlement.
+
+ If matching shared password items are found, the credentials provided to the completionHandler will be a CFArrayRef containing CFDictionaryRef entries. Each dictionary entry will contain the following pairs (see Security/SecItem.h):
+        key: kSecAttrServer     value: CFStringRef (the website)
+        key: kSecAttrAccount    value: CFStringRef (the account)
+        key: kSecSharedPassword value: CFStringRef (the password)
+
+ If the found item specifies a non-standard port number (i.e. other than 443 for https), the following key may also be present:
+        key: kSecAttrPort       value: CFNumberRef (the port number)
+
+ Note: since a request involving shared web credentials may potentially require user interaction or other verification to be approved, this function is dispatched asynchronously; your code provides a completion handler that will be called once the results (if any) are available.
+ */
+void SecRequestSharedWebCredential(CFStringRef __nullable fqdn, CFStringRef __nullable account,
+    void (^completionHandler)(CFArrayRef __nullable credentials, CFErrorRef __nullable error)) API_AVAILABLE(ios(8.0)) API_UNAVAILABLE(macos, tvos, watchos);
+
+/*!
+ @function SecCreateSharedWebCredentialPassword
+ @abstract Returns a randomly generated password.
+ @return CFStringRef password in the form xxx-xxx-xxx-xxx where x is taken from the sets "abcdefghkmnopqrstuvwxy", "ABCDEFGHJKLMNPQRSTUVWXYZ", "3456789" with at least one character from each set being present.
+*/
+__nullable
+CFStringRef SecCreateSharedWebCredentialPassword(void) API_AVAILABLE(ios(8.0)) API_UNAVAILABLE(macos, tvos, watchos);
+
+
+#endif /* __BLOCKS__ */
+
+CF_IMPLICIT_BRIDGING_DISABLED
+CF_ASSUME_NONNULL_END
+
+__END_DECLS
+
+#endif /* !_SECURITY_SECSHAREDCREDENTIAL_H_ */
+
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Security.framework/Headers/SecStaticCode.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/Security.framework/Headers/SecStaticCode.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Security.framework/Headers/SecStaticCode.h	2018-03-14 16:59:41.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/Security.framework/Headers/SecStaticCode.h	2018-05-22 22:39:30.000000000 -0700
@@ -179,6 +179,7 @@
 	kSecCSRestrictToAppLike = 1 << 8,
 	kSecCSRestrictSidebandData = 1 << 9,
     kSecCSUseSoftwareSigningCert = 1 << 10,
+	kSecCSValidatePEH = 1 << 11,
 };
 
 OSStatus SecStaticCodeCheckValidity(SecStaticCodeRef staticCode, SecCSFlags flags,
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Security.framework/Headers/SecTask.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/Security.framework/Headers/SecTask.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Security.framework/Headers/SecTask.h	2018-03-14 16:59:41.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/Security.framework/Headers/SecTask.h	2018-05-22 22:39:30.000000000 -0700
@@ -29,9 +29,7 @@
 #include <CoreFoundation/CoreFoundation.h>
 #include <mach/message.h>
 
-#if SEC_OS_IPHONE_INCLUDES
 #include <sys/cdefs.h>
-#endif
 
 #if SEC_OS_OSX
 #include <Security/SecCode.h>
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Security.framework/Headers/SecTrust.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/Security.framework/Headers/SecTrust.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Security.framework/Headers/SecTrust.h	2018-03-13 23:37:04.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/Security.framework/Headers/SecTrust.h	2018-05-31 01:39:51.000000000 -0700
@@ -43,7 +43,7 @@
     @typedef SecTrustResultType
     @abstract Specifies the trust result type.
     @discussion SecTrustResultType results have two dimensions.  They specify
-    both whether evaluation suceeded and whether this is because of a user
+    both whether evaluation succeeded and whether this is because of a user
     decision.  The commonly expected result is kSecTrustResultUnspecified,
     which indicates a positive result that wasn't decided by the user.  The
     common failure is kSecTrustResultRecoverableTrustFailure, which means a
@@ -348,7 +348,7 @@
     dispatch queue, or in a separate thread from your application's main
     run loop. Alternatively, you can use the SecTrustEvaluateAsync function.
  */
-OSStatus SecTrustEvaluate(SecTrustRef trust, SecTrustResultType * __nullable result)
+OSStatus SecTrustEvaluate(SecTrustRef trust, SecTrustResultType *result)
     __OSX_AVAILABLE_STARTING(__MAC_10_3, __IPHONE_2_0);
 
 #ifdef __BLOCKS__
@@ -368,6 +368,31 @@
 #endif
 
 /*!
+     @function SecTrustEvaluateWithError
+     @abstract Evaluates a trust reference synchronously.
+     @param trust A reference to the trust object to evaluate.
+     @param error A pointer to an error object
+     @result A boolean value indicating whether the certificate is trusted
+     @discussion This function will completely evaluate trust before returning,
+     possibly including network access to fetch intermediate certificates or to
+     perform revocation checking. Since this function can block during those
+     operations, you should call it from within a function that is placed on a
+     dispatch queue, or in a separate thread from your application's main
+     run loop.
+     If the certificate is trusted and the result is true, the error will be set to NULL.
+     If the certificate is not trusted or the evaluation was unable to complete, the result
+     will be false and the error will be set with a description of the failure.
+     The error contains a code for the most serious error encountered (if multiple trust
+     failures occurred). The localized description indicates the certificate with the most
+     serious problem and the type of error. The underlying error contains a localized
+     description of each certificate in the chain that had an error and all errors found
+     with that certificate.
+ */
+__attribute__((warn_unused_result)) bool
+SecTrustEvaluateWithError(SecTrustRef trust, CFErrorRef _Nullable * _Nullable CF_RETURNS_RETAINED error)
+    API_AVAILABLE(macos(10.14), ios(12.0), tvos(12.0), watchos(5.0));
+
+/*!
     @function SecTrustGetTrustResult
     @param trust A reference to a trust object.
     @param result A pointer to the result from the most recent call to
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Security.framework/Headers/SecTrustedApplication.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/Security.framework/Headers/SecTrustedApplication.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Security.framework/Headers/SecTrustedApplication.h	2018-03-14 16:59:41.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/Security.framework/Headers/SecTrustedApplication.h	2018-05-22 22:39:30.000000000 -0700
@@ -56,7 +56,7 @@
     @param app On return, a pointer to the trusted application reference.
     @result A result code.  See "Security Error Codes" (SecBase.h).
 */
-OSStatus SecTrustedApplicationCreateFromPath(const char * __nullable path, SecTrustedApplicationRef * __nonnull CF_RETURNS_RETAINED app);
+OSStatus SecTrustedApplicationCreateFromPath(const char * __nullable path, SecTrustedApplicationRef * __nonnull CF_RETURNS_RETAINED app) API_UNAVAILABLE(ios);
 
 /*!
 	@function SecTrustedApplicationCopyData
@@ -65,7 +65,7 @@
 	@param data On return, a pointer to a data reference of the trusted application.
 	@result A result code.  See "Security Error Codes" (SecBase.h).
 */
-OSStatus SecTrustedApplicationCopyData(SecTrustedApplicationRef appRef, CFDataRef * __nonnull CF_RETURNS_RETAINED data);
+OSStatus SecTrustedApplicationCopyData(SecTrustedApplicationRef appRef, CFDataRef * __nonnull CF_RETURNS_RETAINED data) API_UNAVAILABLE(ios);
 
 /*!
 	@function SecTrustedApplicationSetData
@@ -74,7 +74,7 @@
 	@param data A reference to the data to set in the trusted application.
 	@result A result code.  See "Security Error Codes" (SecBase.h).
 */
-OSStatus SecTrustedApplicationSetData(SecTrustedApplicationRef appRef, CFDataRef data);
+OSStatus SecTrustedApplicationSetData(SecTrustedApplicationRef appRef, CFDataRef data) API_UNAVAILABLE(ios);
 
 CF_ASSUME_NONNULL_END
 
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Security.framework/Headers/SecureTransport.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/Security.framework/Headers/SecureTransport.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Security.framework/Headers/SecureTransport.h	2018-05-01 21:07:58.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/Security.framework/Headers/SecureTransport.h	2018-05-30 21:11:30.000000000 -0700
@@ -191,6 +191,18 @@
 };
 
 /*
+ * Convenience ciphersuite groups that collate ciphersuites of comparable security
+ * properties into a single alias.
+ */
+typedef CF_ENUM(int, SSLCiphersuiteGroup) {
+    kSSLCiphersuiteGroupDefault,
+    kSSLCiphersuiteGroupCompatibility,
+    kSSLCiphersuiteGroupLegacy,
+    kSSLCiphersuiteGroupATS,
+    kSSLCiphersuiteGroupATSCompatibility,
+};
+
+/*
  * R/W functions. The application using this library provides
  * these functions via SSLSetIOFuncs().
  *
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Security.framework/Headers/Security.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/Security.framework/Headers/Security.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Security.framework/Headers/Security.h	2018-03-14 16:59:41.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/Security.framework/Headers/Security.h	2018-05-22 22:39:30.000000000 -0700
@@ -34,10 +34,9 @@
 #include <Security/SecRandom.h>
 #include <Security/SecImportExport.h>
 #include <Security/SecTrust.h>
-
-#if SEC_OS_IPHONE_INCLUDES
 #include <Security/SecSharedCredential.h>
-#endif
+#include <Security/SecProtocolOptions.h>
+#include <Security/SecProtocolMetadata.h>
 
 #if SEC_OS_OSX_INCLUDES
 #include <Security/AuthSession.h>
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Security.framework/Headers/cssmaci.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/Security.framework/Headers/cssmaci.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Security.framework/Headers/cssmaci.h	2018-03-14 16:59:41.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/Security.framework/Headers/cssmaci.h	2018-05-22 22:39:30.000000000 -0700
@@ -35,7 +35,7 @@
 #pragma clang diagnostic push
 #pragma clang diagnostic ignored "-Wdeprecated-declarations"
 
-typedef struct cssm_spi_ac_funcs {
+typedef struct DEPRECATED_IN_MAC_OS_X_VERSION_10_7_AND_LATER cssm_spi_ac_funcs {
     CSSM_RETURN (CSSMACI *AuthCompute)
         (CSSM_AC_HANDLE ACHandle,
          const CSSM_TUPLEGROUP *BaseAuthorizations,
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Security.framework/Headers/cssmapple.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/Security.framework/Headers/cssmapple.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Security.framework/Headers/cssmapple.h	2018-03-14 16:59:41.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/Security.framework/Headers/cssmapple.h	2018-05-22 22:39:30.000000000 -0700
@@ -1080,7 +1080,7 @@
 	CSSM_CERT_STATUS_TRUST_SETTINGS_IGNORED_ERROR	= 0x00000800
 };
 
-typedef struct {
+typedef struct DEPRECATED_IN_MAC_OS_X_VERSION_10_7_AND_LATER {
 	CSSM_TP_APPLE_CERT_STATUS	StatusBits;
 	uint32 						NumStatusCodes;
 	CSSM_RETURN 				*StatusCodes;
@@ -1096,7 +1096,7 @@
     /* CRLReason code if cert is revoked */
     sint32                      CrlReason;
 #endif /* SEC_OS_IPHONE */
-} CSSM_TP_APPLE_EVIDENCE_INFO;
+} CSSM_TP_APPLE_EVIDENCE_INFO DEPRECATED_IN_MAC_OS_X_VERSION_10_7_AND_LATER;
 
 #if SEC_OS_OSX
 
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Security.framework/Headers/cssmcli.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/Security.framework/Headers/cssmcli.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Security.framework/Headers/cssmcli.h	2018-03-14 16:59:41.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/Security.framework/Headers/cssmcli.h	2018-05-22 22:39:30.000000000 -0700
@@ -35,7 +35,7 @@
 #pragma clang diagnostic push
 #pragma clang diagnostic ignored "-Wdeprecated-declarations"
 
-typedef struct cssm_spi_cl_funcs {
+typedef struct DEPRECATED_IN_MAC_OS_X_VERSION_10_7_AND_LATER cssm_spi_cl_funcs {
     CSSM_RETURN (CSSMCLI *CertCreateTemplate)
         (CSSM_CL_HANDLE CLHandle,
          uint32 NumberOfFields,
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Security.framework/Headers/cssmcspi.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/Security.framework/Headers/cssmcspi.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Security.framework/Headers/cssmcspi.h	2018-03-14 16:59:41.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/Security.framework/Headers/cssmcspi.h	2018-05-22 22:39:31.000000000 -0700
@@ -36,7 +36,7 @@
 #pragma clang diagnostic push
 #pragma clang diagnostic ignored "-Wdeprecated-declarations"
 
-typedef struct cssm_spi_csp_funcs {
+typedef struct DEPRECATED_IN_MAC_OS_X_VERSION_10_7_AND_LATER cssm_spi_csp_funcs {
     CSSM_RETURN (CSSMCSPI *EventNotify)
         (CSSM_CSP_HANDLE CSPHandle,
          CSSM_CONTEXT_EVENT Event,
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Security.framework/Headers/cssmdli.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/Security.framework/Headers/cssmdli.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Security.framework/Headers/cssmdli.h	2018-03-14 16:59:41.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/Security.framework/Headers/cssmdli.h	2018-05-22 22:39:31.000000000 -0700
@@ -35,7 +35,7 @@
 #pragma clang diagnostic push
 #pragma clang diagnostic ignored "-Wdeprecated-declarations"
 
-typedef struct cssm_spi_dl_funcs {
+typedef struct DEPRECATED_IN_MAC_OS_X_VERSION_10_7_AND_LATER cssm_spi_dl_funcs {
     CSSM_RETURN (CSSMDLI *DbOpen)
         (CSSM_DL_HANDLE DLHandle,
          const char *DbName,
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Security.framework/Headers/cssmkrapi.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/Security.framework/Headers/cssmkrapi.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Security.framework/Headers/cssmkrapi.h	2018-03-14 16:59:41.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/Security.framework/Headers/cssmkrapi.h	2018-05-22 22:39:31.000000000 -0700
@@ -43,7 +43,7 @@
     char *Name; /* name string */
 } CSSM_KR_NAME DEPRECATED_IN_MAC_OS_X_VERSION_10_7_AND_LATER;
 
-typedef struct cssm_kr_profile {
+typedef struct DEPRECATED_IN_MAC_OS_X_VERSION_10_7_AND_LATER cssm_kr_profile {
     CSSM_KR_NAME UserName; /* name of the user */
     CSSM_CERTGROUP_PTR UserCertificate; /* public key certificate of the user */
     CSSM_CERTGROUP_PTR KRSCertChain; /* cert chain for the KRSP coordinator */
@@ -58,7 +58,7 @@
     CSSM_DATA_PTR KRSPExtensions; /* reserved for extensions specific to KRSPs */
 } CSSM_KR_PROFILE DEPRECATED_IN_MAC_OS_X_VERSION_10_7_AND_LATER, *CSSM_KR_PROFILE_PTR DEPRECATED_IN_MAC_OS_X_VERSION_10_7_AND_LATER;
 
-typedef struct cssm_kr_wrappedproductinfo {
+typedef struct DEPRECATED_IN_MAC_OS_X_VERSION_10_7_AND_LATER cssm_kr_wrappedproductinfo {
     CSSM_VERSION StandardVersion;
     CSSM_STRING StandardDescription;
     CSSM_VERSION ProductVersion;
@@ -67,11 +67,11 @@
     uint32 ProductFlags;
 } CSSM_KR_WRAPPEDPRODUCT_INFO DEPRECATED_IN_MAC_OS_X_VERSION_10_7_AND_LATER, *CSSM_KR_WRAPPEDPRODUCT_INFO_PTR DEPRECATED_IN_MAC_OS_X_VERSION_10_7_AND_LATER;
 
-typedef struct cssm_krsubservice {
+typedef struct DEPRECATED_IN_MAC_OS_X_VERSION_10_7_AND_LATER cssm_krsubservice {
     uint32 SubServiceId;
     char *Description; /* Description of this sub service */
     CSSM_KR_WRAPPEDPRODUCT_INFO WrappedProduct;
-} CSSM_KRSUBSERVICE, *CSSM_KRSUBSERVICE_PTR;
+} CSSM_KRSUBSERVICE DEPRECATED_IN_MAC_OS_X_VERSION_10_7_AND_LATER, *CSSM_KRSUBSERVICE_PTR DEPRECATED_IN_MAC_OS_X_VERSION_10_7_AND_LATER;
 
 typedef uint32 CSSM_KR_POLICY_TYPE;
 #define CSSM_KR_INDIV_POLICY			(0x00000001)
@@ -89,7 +89,7 @@
 #define CSSM_KR_OPTIMIZE				(0x00000010)
 #define CSSM_KR_DROP_WORKFACTOR			(0x00000020)
 
-typedef struct cssm_kr_policy_list_item {
+typedef struct DEPRECATED_IN_MAC_OS_X_VERSION_10_7_AND_LATER cssm_kr_policy_list_item {
     struct kr_policy_list_item *next;
     CSSM_ALGORITHMS AlgorithmId;
     CSSM_ENCRYPT_MODE Mode;
@@ -100,7 +100,7 @@
     CSSM_CONTEXT_TYPE AlgClass;
 } CSSM_KR_POLICY_LIST_ITEM DEPRECATED_IN_MAC_OS_X_VERSION_10_7_AND_LATER, *CSSM_KR_POLICY_LIST_ITEM_PTR DEPRECATED_IN_MAC_OS_X_VERSION_10_7_AND_LATER;
 
-typedef struct cssm_kr_policy_info {
+typedef struct DEPRECATED_IN_MAC_OS_X_VERSION_10_7_AND_LATER cssm_kr_policy_info {
     CSSM_BOOL krbNotAllowed;
     uint32 numberOfEntries;
     CSSM_KR_POLICY_LIST_ITEM *policyEntry;
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Security.framework/Headers/cssmkrspi.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/Security.framework/Headers/cssmkrspi.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Security.framework/Headers/cssmkrspi.h	2018-03-14 16:59:41.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/Security.framework/Headers/cssmkrspi.h	2018-05-22 22:39:31.000000000 -0700
@@ -38,7 +38,7 @@
 
 /* Data types for Key Recovery SPI */
 
-typedef struct cssm_spi_kr_funcs {
+typedef struct DEPRECATED_IN_MAC_OS_X_VERSION_10_7_AND_LATER cssm_spi_kr_funcs {
     CSSM_RETURN (CSSMKRI *RegistrationRequest)
         (CSSM_KRSP_HANDLE KRSPHandle,
          CSSM_CC_HANDLE KRRegistrationContextHandle,
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Security.framework/Headers/cssmspi.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/Security.framework/Headers/cssmspi.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Security.framework/Headers/cssmspi.h	2018-03-14 16:59:41.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/Security.framework/Headers/cssmspi.h	2018-05-22 22:39:31.000000000 -0700
@@ -41,7 +41,7 @@
      void *CssmNotifyCallbackCtx,
      uint32 SubserviceId,
      CSSM_SERVICE_TYPE ServiceType,
-     CSSM_MODULE_EVENT EventType);
+     CSSM_MODULE_EVENT EventType) DEPRECATED_IN_MAC_OS_X_VERSION_10_7_AND_LATER;
 
 typedef uint32 CSSM_CONTEXT_EVENT;
 enum {
@@ -50,7 +50,7 @@
     CSSM_CONTEXT_EVENT_UPDATE = 3
 };
 
-typedef struct cssm_module_funcs {
+typedef struct DEPRECATED_IN_MAC_OS_X_VERSION_10_7_AND_LATER cssm_module_funcs {
     CSSM_SERVICE_TYPE ServiceType;
     uint32 NumberOfServiceFuncs;
     const CSSM_PROC_ADDR *ServiceFuncs;
@@ -74,7 +74,7 @@
      size_t num,
      size_t size) DEPRECATED_IN_MAC_OS_X_VERSION_10_7_AND_LATER;
 
-typedef struct cssm_upcalls {
+typedef struct DEPRECATED_IN_MAC_OS_X_VERSION_10_7_AND_LATER cssm_upcalls {
     CSSM_UPCALLS_MALLOC malloc_func;
     CSSM_UPCALLS_FREE free_func;
     CSSM_UPCALLS_REALLOC realloc_func;
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Security.framework/Headers/cssmtpi.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/Security.framework/Headers/cssmtpi.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Security.framework/Headers/cssmtpi.h	2018-03-14 16:59:41.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/Security.framework/Headers/cssmtpi.h	2018-05-22 22:39:31.000000000 -0700
@@ -35,7 +35,7 @@
 #pragma clang diagnostic push
 #pragma clang diagnostic ignored "-Wdeprecated-declarations"
 
-typedef struct cssm_spi_tp_funcs {
+typedef struct DEPRECATED_IN_MAC_OS_X_VERSION_10_7_AND_LATER cssm_spi_tp_funcs {
     CSSM_RETURN (CSSMTPI *SubmitCredRequest)
         (CSSM_TP_HANDLE TPHandle,
          const CSSM_TP_AUTHORITY_ID *PreferredAuthority,
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Security.framework/Headers/cssmtype.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/Security.framework/Headers/cssmtype.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Security.framework/Headers/cssmtype.h	2018-03-14 16:59:41.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/Security.framework/Headers/cssmtype.h	2018-05-22 22:39:31.000000000 -0700
@@ -141,7 +141,7 @@
 
 typedef CSSM_SERVICE_MASK CSSM_SERVICE_TYPE;
 
-typedef struct cssm_subservice_uid {
+typedef struct DEPRECATED_IN_MAC_OS_X_VERSION_10_7_AND_LATER cssm_subservice_uid {
     CSSM_GUID Guid;
     CSSM_VERSION Version;
     uint32 SubserviceId;
@@ -160,7 +160,7 @@
      void* AppNotifyCallbackCtx,
      uint32 SubserviceId,
      CSSM_SERVICE_TYPE ServiceType,
-     CSSM_MODULE_EVENT EventType);
+     CSSM_MODULE_EVENT EventType) DEPRECATED_IN_MAC_OS_X_VERSION_10_7_AND_LATER;
 
 typedef uint32 CSSM_ATTACH_FLAGS;
 enum {
@@ -195,7 +195,7 @@
     CSSM_ADDR_NAME =					4 /* char* - qualified by access method */
 };
 
-typedef struct cssm_net_address {
+typedef struct DEPRECATED_IN_MAC_OS_X_VERSION_10_7_AND_LATER cssm_net_address {
     CSSM_NET_ADDRESS_TYPE AddressType;
     CSSM_DATA Address;
 } CSSM_NET_ADDRESS DEPRECATED_IN_MAC_OS_X_VERSION_10_7_AND_LATER, *CSSM_NET_ADDRESS_PTR DEPRECATED_IN_MAC_OS_X_VERSION_10_7_AND_LATER;
@@ -217,9 +217,9 @@
 };
 
 typedef CSSM_RETURN (CSSMAPI *CSSM_CALLBACK)
-    (CSSM_DATA_PTR OutData, void *CallerCtx);
+    (CSSM_DATA_PTR OutData, void *CallerCtx) DEPRECATED_IN_MAC_OS_X_VERSION_10_7_AND_LATER;
 
-typedef struct cssm_crypto_data {
+typedef struct DEPRECATED_IN_MAC_OS_X_VERSION_10_7_AND_LATER cssm_crypto_data {
     CSSM_DATA Param;
     CSSM_CALLBACK Callback;
     void *CallerCtx;
@@ -386,7 +386,7 @@
     CSSM_LIST_ELEMENT_PTR Tail;	/* tail of the list */
 } CSSM_LIST DEPRECATED_IN_MAC_OS_X_VERSION_10_7_AND_LATER, *CSSM_LIST_PTR DEPRECATED_IN_MAC_OS_X_VERSION_10_7_AND_LATER;
 
-typedef struct cssm_list_element {
+typedef struct DEPRECATED_IN_MAC_OS_X_VERSION_10_7_AND_LATER cssm_list_element {
     struct cssm_list_element *NextElement;	/* next list element */
 	CSSM_WORDID_TYPE WordID;	/* integer identifier associated */
 								/* with a Word value */
@@ -395,9 +395,9 @@
         CSSM_LIST Sublist;		/* sublist */
         CSSM_DATA Word;		/* a byte-string */
     } Element;
-} CSSM_LIST_ELEMENT;
+} CSSM_LIST_ELEMENT DEPRECATED_IN_MAC_OS_X_VERSION_10_7_AND_LATER;
 
-typedef struct {				/* 5-tuple definition */
+typedef struct DEPRECATED_IN_MAC_OS_X_VERSION_10_7_AND_LATER {				/* 5-tuple definition */
 	CSSM_LIST Issuer;			/* issuer, or empty if ACL */
 	CSSM_LIST Subject;			/* subject */
 	CSSM_BOOL Delegate;			/* permission to delegate */
@@ -405,7 +405,7 @@
 	CSSM_LIST ValidityPeriod;	/* validity information (dates) */
 } CSSM_TUPLE DEPRECATED_IN_MAC_OS_X_VERSION_10_7_AND_LATER, *CSSM_TUPLE_PTR DEPRECATED_IN_MAC_OS_X_VERSION_10_7_AND_LATER;
 
-typedef struct cssm_tuplegroup {
+typedef struct DEPRECATED_IN_MAC_OS_X_VERSION_10_7_AND_LATER cssm_tuplegroup {
     uint32 NumberOfTuples;
     CSSM_TUPLE_PTR Tuples;
 } CSSM_TUPLEGROUP DEPRECATED_IN_MAC_OS_X_VERSION_10_7_AND_LATER, *CSSM_TUPLEGROUP_PTR DEPRECATED_IN_MAC_OS_X_VERSION_10_7_AND_LATER;
@@ -424,12 +424,12 @@
 	CSSM_SAMPLE_TYPE_THRESHOLD =			CSSM_WORDID_THRESHOLD
 };
 
-typedef struct cssm_sample {
+typedef struct DEPRECATED_IN_MAC_OS_X_VERSION_10_7_AND_LATER cssm_sample {
     CSSM_LIST TypedSample;
     const CSSM_SUBSERVICE_UID *Verifier;
 } CSSM_SAMPLE DEPRECATED_IN_MAC_OS_X_VERSION_10_7_AND_LATER, *CSSM_SAMPLE_PTR DEPRECATED_IN_MAC_OS_X_VERSION_10_7_AND_LATER;
 
-typedef struct cssm_samplegroup {
+typedef struct DEPRECATED_IN_MAC_OS_X_VERSION_10_7_AND_LATER cssm_samplegroup {
     uint32 NumberOfSamples;
     const CSSM_SAMPLE *Samples;
 } CSSM_SAMPLEGROUP DEPRECATED_IN_MAC_OS_X_VERSION_10_7_AND_LATER, *CSSM_SAMPLEGROUP_PTR DEPRECATED_IN_MAC_OS_X_VERSION_10_7_AND_LATER;
@@ -460,14 +460,14 @@
     void *AllocRef;
 } CSSM_MEMORY_FUNCS DEPRECATED_IN_MAC_OS_X_VERSION_10_7_AND_LATER, *CSSM_MEMORY_FUNCS_PTR DEPRECATED_IN_MAC_OS_X_VERSION_10_7_AND_LATER;
 
-typedef CSSM_MEMORY_FUNCS CSSM_API_MEMORY_FUNCS;
-typedef CSSM_API_MEMORY_FUNCS *CSSM_API_MEMORY_FUNCS_PTR;
+typedef CSSM_MEMORY_FUNCS CSSM_API_MEMORY_FUNCS DEPRECATED_IN_MAC_OS_X_VERSION_10_7_AND_LATER;
+typedef CSSM_API_MEMORY_FUNCS *CSSM_API_MEMORY_FUNCS_PTR DEPRECATED_IN_MAC_OS_X_VERSION_10_7_AND_LATER;
 
 typedef CSSM_RETURN (CSSMAPI * CSSM_CHALLENGE_CALLBACK)
     (const CSSM_LIST *Challenge,
      CSSM_SAMPLEGROUP_PTR Response,
      void *CallerCtx,
-     const CSSM_MEMORY_FUNCS *MemFuncs);
+     const CSSM_MEMORY_FUNCS *MemFuncs) DEPRECATED_IN_MAC_OS_X_VERSION_10_7_AND_LATER;
 
 typedef uint32 CSSM_CERT_TYPE, *CSSM_CERT_TYPE_PTR;
 enum {
@@ -508,7 +508,7 @@
 	CSSM_CL_CUSTOM_CERT_ENCODING =		0x8000
 };
 
-typedef struct cssm_encoded_cert {
+typedef struct DEPRECATED_IN_MAC_OS_X_VERSION_10_7_AND_LATER cssm_encoded_cert {
     CSSM_CERT_TYPE CertType;			/* type of certificate */
     CSSM_CERT_ENCODING CertEncoding;	/* encoding for this packed cert */
     CSSM_DATA CertBlob;					/* packed cert */
@@ -540,7 +540,7 @@
     void *ParsedCert; /* parsed cert (to be typecast) */
 } CSSM_PARSED_CERT DEPRECATED_IN_MAC_OS_X_VERSION_10_7_AND_LATER, *CSSM_PARSED_CERT_PTR DEPRECATED_IN_MAC_OS_X_VERSION_10_7_AND_LATER;
 
-typedef struct cssm_cert_pair {
+typedef struct DEPRECATED_IN_MAC_OS_X_VERSION_10_7_AND_LATER cssm_cert_pair {
     CSSM_ENCODED_CERT EncodedCert; /* an encoded certificate blob */
     CSSM_PARSED_CERT ParsedCert; /* equivalent parsed certificate */
 } CSSM_CERT_PAIR DEPRECATED_IN_MAC_OS_X_VERSION_10_7_AND_LATER, *CSSM_CERT_PAIR_PTR DEPRECATED_IN_MAC_OS_X_VERSION_10_7_AND_LATER;
@@ -553,7 +553,7 @@
 	CSSM_CERTGROUP_CERT_PAIR =			0x03
 };
 
-typedef struct cssm_certgroup {
+typedef struct DEPRECATED_IN_MAC_OS_X_VERSION_10_7_AND_LATER cssm_certgroup {
     CSSM_CERT_TYPE CertType;
     CSSM_CERT_ENCODING CertEncoding;
     uint32 NumCerts; /* # of certificates in this list */
@@ -569,15 +569,15 @@
     CSSM_CERTGROUP_TYPE CertGroupType;
     /* type of structure in the GroupList */
     void *Reserved; /* reserved for implementation dependent use */
-} CSSM_CERTGROUP, *CSSM_CERTGROUP_PTR;
+} CSSM_CERTGROUP DEPRECATED_IN_MAC_OS_X_VERSION_10_7_AND_LATER, *CSSM_CERTGROUP_PTR DEPRECATED_IN_MAC_OS_X_VERSION_10_7_AND_LATER;
 
-typedef struct cssm_base_certs {
+typedef struct DEPRECATED_IN_MAC_OS_X_VERSION_10_7_AND_LATER cssm_base_certs {
     CSSM_TP_HANDLE TPHandle;
     CSSM_CL_HANDLE CLHandle;
     CSSM_CERTGROUP Certs;
 } CSSM_BASE_CERTS DEPRECATED_IN_MAC_OS_X_VERSION_10_7_AND_LATER, *CSSM_BASE_CERTS_PTR DEPRECATED_IN_MAC_OS_X_VERSION_10_7_AND_LATER;
 
-typedef struct cssm_access_credentials {
+typedef struct DEPRECATED_IN_MAC_OS_X_VERSION_10_7_AND_LATER cssm_access_credentials {
     CSSM_STRING EntryTag;
     CSSM_BASE_CERTS BaseCerts;
     CSSM_SAMPLEGROUP Samples;
@@ -637,12 +637,12 @@
     CSSM_ACL_AUTHORIZATION_TAG *AuthTags;
 } CSSM_AUTHORIZATIONGROUP DEPRECATED_IN_MAC_OS_X_VERSION_10_7_AND_LATER, *CSSM_AUTHORIZATIONGROUP_PTR DEPRECATED_IN_MAC_OS_X_VERSION_10_7_AND_LATER;
 
-typedef struct cssm_acl_validity_period {
+typedef struct DEPRECATED_IN_MAC_OS_X_VERSION_10_7_AND_LATER cssm_acl_validity_period {
     CSSM_DATA StartDate;
     CSSM_DATA EndDate;
 } CSSM_ACL_VALIDITY_PERIOD DEPRECATED_IN_MAC_OS_X_VERSION_10_7_AND_LATER, *CSSM_ACL_VALIDITY_PERIOD_PTR DEPRECATED_IN_MAC_OS_X_VERSION_10_7_AND_LATER;
 
-typedef struct cssm_acl_entry_prototype {
+typedef struct DEPRECATED_IN_MAC_OS_X_VERSION_10_7_AND_LATER cssm_acl_entry_prototype {
     CSSM_LIST TypedSubject;
     CSSM_BOOL Delegate;
     CSSM_AUTHORIZATIONGROUP Authorization;
@@ -650,7 +650,7 @@
     CSSM_STRING EntryTag;
 } CSSM_ACL_ENTRY_PROTOTYPE DEPRECATED_IN_MAC_OS_X_VERSION_10_7_AND_LATER, *CSSM_ACL_ENTRY_PROTOTYPE_PTR DEPRECATED_IN_MAC_OS_X_VERSION_10_7_AND_LATER;
 
-typedef struct cssm_acl_owner_prototype {
+typedef struct DEPRECATED_IN_MAC_OS_X_VERSION_10_7_AND_LATER cssm_acl_owner_prototype {
     CSSM_LIST TypedSubject;
     CSSM_BOOL Delegate;
 } CSSM_ACL_OWNER_PROTOTYPE DEPRECATED_IN_MAC_OS_X_VERSION_10_7_AND_LATER, *CSSM_ACL_OWNER_PROTOTYPE_PTR DEPRECATED_IN_MAC_OS_X_VERSION_10_7_AND_LATER;
@@ -659,22 +659,22 @@
     (const CSSM_LIST *SubjectRequest,
      CSSM_LIST_PTR SubjectResponse,
      void *CallerContext,
-     const CSSM_MEMORY_FUNCS *MemFuncs);
+     const CSSM_MEMORY_FUNCS *MemFuncs) DEPRECATED_IN_MAC_OS_X_VERSION_10_7_AND_LATER;
 
-typedef struct cssm_acl_entry_input {
+typedef struct DEPRECATED_IN_MAC_OS_X_VERSION_10_7_AND_LATER cssm_acl_entry_input {
     CSSM_ACL_ENTRY_PROTOTYPE Prototype;
     CSSM_ACL_SUBJECT_CALLBACK Callback;
     void *CallerContext;
 } CSSM_ACL_ENTRY_INPUT DEPRECATED_IN_MAC_OS_X_VERSION_10_7_AND_LATER, *CSSM_ACL_ENTRY_INPUT_PTR DEPRECATED_IN_MAC_OS_X_VERSION_10_7_AND_LATER;
 
-typedef struct cssm_resource_control_context {
+typedef struct DEPRECATED_IN_MAC_OS_X_VERSION_10_7_AND_LATER cssm_resource_control_context {
     CSSM_ACCESS_CREDENTIALS_PTR AccessCred;
     CSSM_ACL_ENTRY_INPUT InitialAclEntry;
 } CSSM_RESOURCE_CONTROL_CONTEXT DEPRECATED_IN_MAC_OS_X_VERSION_10_7_AND_LATER, *CSSM_RESOURCE_CONTROL_CONTEXT_PTR DEPRECATED_IN_MAC_OS_X_VERSION_10_7_AND_LATER;
 
 typedef CSSM_HANDLE CSSM_ACL_HANDLE;
 
-typedef struct cssm_acl_entry_info {
+typedef struct DEPRECATED_IN_MAC_OS_X_VERSION_10_7_AND_LATER cssm_acl_entry_info {
     CSSM_ACL_ENTRY_PROTOTYPE EntryPublicInfo;
     CSSM_ACL_HANDLE EntryHandle;
 } CSSM_ACL_ENTRY_INFO DEPRECATED_IN_MAC_OS_X_VERSION_10_7_AND_LATER, *CSSM_ACL_ENTRY_INFO_PTR DEPRECATED_IN_MAC_OS_X_VERSION_10_7_AND_LATER;
@@ -686,7 +686,7 @@
 	CSSM_ACL_EDIT_MODE_REPLACE =		3
 };
 
-typedef struct cssm_acl_edit {
+typedef struct DEPRECATED_IN_MAC_OS_X_VERSION_10_7_AND_LATER cssm_acl_edit {
     CSSM_ACL_EDIT_MODE EditMode;
     CSSM_ACL_HANDLE OldEntryHandle;
     const CSSM_ACL_ENTRY_INPUT *NewEntry;
@@ -985,7 +985,7 @@
 	CSSM_ALGMODE_VENDOR_DEFINED =		CSSM_ALGMODE_NONE + 0x80000000
 };
 
-typedef struct cssm_keyheader {
+typedef struct DEPRECATED_IN_MAC_OS_X_VERSION_10_7_AND_LATER cssm_keyheader {
     CSSM_HEADERVERSION HeaderVersion; /* Key header version */
     CSSM_GUID CspId; /* GUID of CSP generating the key */
     CSSM_KEYBLOB_TYPE BlobType; /* See BlobType enum */
@@ -1002,12 +1002,12 @@
     uint32 Reserved;
 } CSSM_KEYHEADER DEPRECATED_IN_MAC_OS_X_VERSION_10_7_AND_LATER, *CSSM_KEYHEADER_PTR DEPRECATED_IN_MAC_OS_X_VERSION_10_7_AND_LATER;
 
-typedef struct cssm_key {
+typedef struct DEPRECATED_IN_MAC_OS_X_VERSION_10_7_AND_LATER cssm_key {
     CSSM_KEYHEADER KeyHeader; /* Fixed length key header */
     CSSM_DATA KeyData; /* Variable length key data */
 } CSSM_KEY DEPRECATED_IN_MAC_OS_X_VERSION_10_7_AND_LATER, *CSSM_KEY_PTR DEPRECATED_IN_MAC_OS_X_VERSION_10_7_AND_LATER;
 
-typedef CSSM_KEY CSSM_WRAP_KEY, *CSSM_WRAP_KEY_PTR;
+typedef CSSM_KEY CSSM_WRAP_KEY DEPRECATED_IN_MAC_OS_X_VERSION_10_7_AND_LATER, *CSSM_WRAP_KEY_PTR DEPRECATED_IN_MAC_OS_X_VERSION_10_7_AND_LATER;
 
 typedef uint32 CSSM_CSPTYPE;
 enum {
@@ -1121,10 +1121,10 @@
 
 typedef CSSM_ALGORITHMS CSSM_KEY_TYPE;
 
-typedef struct cssm_context_attribute {
+typedef struct DEPRECATED_IN_MAC_OS_X_VERSION_10_7_AND_LATER cssm_context_attribute {
     CSSM_ATTRIBUTE_TYPE AttributeType;
     uint32 AttributeLength;
-    union cssm_context_attribute_value {
+    union DEPRECATED_IN_MAC_OS_X_VERSION_10_7_AND_LATER cssm_context_attribute_value {
         char *String;
         uint32 Uint32;
         CSSM_ACCESS_CREDENTIALS_PTR AccessCredentials;
@@ -1138,9 +1138,9 @@
         CSSM_DL_DB_HANDLE_PTR DLDBHandle;
         struct cssm_kr_profile *KRProfile;
     } Attribute;
-} CSSM_CONTEXT_ATTRIBUTE, *CSSM_CONTEXT_ATTRIBUTE_PTR;
+} CSSM_CONTEXT_ATTRIBUTE DEPRECATED_IN_MAC_OS_X_VERSION_10_7_AND_LATER, *CSSM_CONTEXT_ATTRIBUTE_PTR DEPRECATED_IN_MAC_OS_X_VERSION_10_7_AND_LATER;
 
-typedef struct cssm_context {
+typedef struct DEPRECATED_IN_MAC_OS_X_VERSION_10_7_AND_LATER cssm_context {
     CSSM_CONTEXT_TYPE ContextType;
     CSSM_ALGORITHMS AlgorithmType;
     uint32 NumberOfAttributes;
@@ -1198,7 +1198,7 @@
 	CSSM_PKCS_OAEP_PSOURCE_Pspecified =		CSSM_PKCS_OAEP_PSOURCE_NONE + 1
 };
 
-typedef struct cssm_pkcs1_oaep_params {
+typedef struct DEPRECATED_IN_MAC_OS_X_VERSION_10_7_AND_LATER cssm_pkcs1_oaep_params {
     uint32 HashAlgorithm;
     CSSM_DATA HashParams;
     CSSM_PKCS_OAEP_MGF MGF;
@@ -1227,7 +1227,7 @@
 	CSSM_VALUE_NOT_AVAILABLE =		-1
 };
 
-typedef struct cssm_pkcs5_pbkdf1_params {
+typedef struct DEPRECATED_IN_MAC_OS_X_VERSION_10_7_AND_LATER cssm_pkcs5_pbkdf1_params {
     CSSM_DATA Passphrase;
     CSSM_DATA InitVector;
 } CSSM_PKCS5_PBKDF1_PARAMS DEPRECATED_IN_MAC_OS_X_VERSION_10_7_AND_LATER, *CSSM_PKCS5_PBKDF1_PARAMS_PTR DEPRECATED_IN_MAC_OS_X_VERSION_10_7_AND_LATER;
@@ -1237,12 +1237,12 @@
 	CSSM_PKCS5_PBKDF2_PRF_HMAC_SHA1 =	0
 };
 
-typedef struct cssm_pkcs5_pbkdf2_params {
+typedef struct DEPRECATED_IN_MAC_OS_X_VERSION_10_7_AND_LATER cssm_pkcs5_pbkdf2_params {
 	CSSM_DATA Passphrase;
 	CSSM_PKCS5_PBKDF2_PRF PseudoRandomFunction;
 } CSSM_PKCS5_PBKDF2_PARAMS DEPRECATED_IN_MAC_OS_X_VERSION_10_7_AND_LATER, *CSSM_PKCS5_PBKDF2_PARAMS_PTR DEPRECATED_IN_MAC_OS_X_VERSION_10_7_AND_LATER;
 
-typedef struct cssm_kea_derive_params {
+typedef struct DEPRECATED_IN_MAC_OS_X_VERSION_10_7_AND_LATER cssm_kea_derive_params {
     CSSM_DATA Rb;
     CSSM_DATA Yb;
 } CSSM_KEA_DERIVE_PARAMS DEPRECATED_IN_MAC_OS_X_VERSION_10_7_AND_LATER, *CSSM_KEA_DERIVE_PARAMS_PTR DEPRECATED_IN_MAC_OS_X_VERSION_10_7_AND_LATER;
@@ -1250,7 +1250,7 @@
 
 /* Data Types for Trust Policy Services  */
 
-typedef struct cssm_tp_authority_id {
+typedef struct DEPRECATED_IN_MAC_OS_X_VERSION_10_7_AND_LATER cssm_tp_authority_id {
     CSSM_DATA *AuthorityCert;
     CSSM_NET_ADDRESS_PTR AuthorityLocation;
 } CSSM_TP_AUTHORITY_ID DEPRECATED_IN_MAC_OS_X_VERSION_10_7_AND_LATER, *CSSM_TP_AUTHORITY_ID_PTR DEPRECATED_IN_MAC_OS_X_VERSION_10_7_AND_LATER;
@@ -1270,18 +1270,18 @@
 typedef CSSM_RETURN (CSSMAPI * CSSM_TP_VERIFICATION_RESULTS_CALLBACK)
 	(CSSM_MODULE_HANDLE ModuleHandle,
 	 void *CallerCtx,
-	 CSSM_DATA_PTR VerifiedCert);
+	 CSSM_DATA_PTR VerifiedCert) DEPRECATED_IN_MAC_OS_X_VERSION_10_7_AND_LATER;
 
 /* From CL */
-typedef CSSM_DATA CSSM_OID, *CSSM_OID_PTR;
+typedef CSSM_DATA CSSM_OID DEPRECATED_IN_MAC_OS_X_VERSION_10_7_AND_LATER, *CSSM_OID_PTR DEPRECATED_IN_MAC_OS_X_VERSION_10_7_AND_LATER;
 
-typedef struct cssm_field {
+typedef struct DEPRECATED_IN_MAC_OS_X_VERSION_10_7_AND_LATER cssm_field {
     CSSM_OID FieldOid;
     CSSM_DATA FieldValue;
 } CSSM_FIELD DEPRECATED_IN_MAC_OS_X_VERSION_10_7_AND_LATER, *CSSM_FIELD_PTR DEPRECATED_IN_MAC_OS_X_VERSION_10_7_AND_LATER;
 
 /* TP Again. */
-typedef struct cssm_tp_policyinfo {
+typedef struct DEPRECATED_IN_MAC_OS_X_VERSION_10_7_AND_LATER cssm_tp_policyinfo {
     uint32 NumberOfPolicyIds;
     CSSM_FIELD_PTR PolicyIds;
     void *PolicyControl;
@@ -1313,13 +1313,13 @@
 typedef char *CSSM_TIMESTRING;
 
 /* From DL. */
-typedef struct cssm_dl_db_list {
+typedef struct DEPRECATED_IN_MAC_OS_X_VERSION_10_7_AND_LATER cssm_dl_db_list {
     uint32 NumHandles;
     CSSM_DL_DB_HANDLE_PTR DLDBHandle;
 } CSSM_DL_DB_LIST DEPRECATED_IN_MAC_OS_X_VERSION_10_7_AND_LATER, *CSSM_DL_DB_LIST_PTR DEPRECATED_IN_MAC_OS_X_VERSION_10_7_AND_LATER;
 
 /* TP Again. */
-typedef struct cssm_tp_callerauth_context {
+typedef struct DEPRECATED_IN_MAC_OS_X_VERSION_10_7_AND_LATER cssm_tp_callerauth_context {
     CSSM_TP_POLICYINFO Policy;
     CSSM_TIMESTRING VerifyTime;
     CSSM_TP_STOP_ON VerificationAbortOn;
@@ -1367,7 +1367,7 @@
     CSSM_CRL_ENCODING_MULTIPLE =		0x7FFE
 };
 
-typedef struct cssm_encoded_crl {
+typedef struct DEPRECATED_IN_MAC_OS_X_VERSION_10_7_AND_LATER cssm_encoded_crl {
     CSSM_CRL_TYPE CrlType; /* type of CRL */
     CSSM_CRL_ENCODING CrlEncoding; /* encoding for this packed CRL */
     CSSM_DATA CrlBlob; /* packed CRL */
@@ -1381,7 +1381,7 @@
     void *ParsedCrl; /* parsed CRL (to be typecast) */
 } CSSM_PARSED_CRL DEPRECATED_IN_MAC_OS_X_VERSION_10_7_AND_LATER, *CSSM_PARSED_CRL_PTR DEPRECATED_IN_MAC_OS_X_VERSION_10_7_AND_LATER;
 
-typedef struct cssm_crl_pair {
+typedef struct DEPRECATED_IN_MAC_OS_X_VERSION_10_7_AND_LATER cssm_crl_pair {
     CSSM_ENCODED_CRL EncodedCrl; /* an encoded CRL blob */
     CSSM_PARSED_CRL ParsedCrl; /* equivalent parsed CRL */
 } CSSM_CRL_PAIR DEPRECATED_IN_MAC_OS_X_VERSION_10_7_AND_LATER, *CSSM_CRL_PAIR_PTR DEPRECATED_IN_MAC_OS_X_VERSION_10_7_AND_LATER;
@@ -1394,7 +1394,7 @@
 	CSSM_CRLGROUP_CRL_PAIR =		0x03
 };
 
-typedef struct cssm_crlgroup {
+typedef struct DEPRECATED_IN_MAC_OS_X_VERSION_10_7_AND_LATER cssm_crlgroup {
     CSSM_CRL_TYPE CrlType;
     CSSM_CRL_ENCODING CrlEncoding;
     uint32 NumberOfCrls;
@@ -1405,9 +1405,9 @@
         CSSM_CRL_PAIR_PTR PairCrlList;
     } GroupCrlList;
     CSSM_CRLGROUP_TYPE CrlGroupType;
-} CSSM_CRLGROUP, *CSSM_CRLGROUP_PTR;
+} CSSM_CRLGROUP DEPRECATED_IN_MAC_OS_X_VERSION_10_7_AND_LATER, *CSSM_CRLGROUP_PTR DEPRECATED_IN_MAC_OS_X_VERSION_10_7_AND_LATER;
 
-typedef struct cssm_fieldgroup {
+typedef struct DEPRECATED_IN_MAC_OS_X_VERSION_10_7_AND_LATER cssm_fieldgroup {
     int NumberOfFields;		/* number of fields in the array */
     CSSM_FIELD_PTR Fields;	/* array of fields */
 } CSSM_FIELDGROUP DEPRECATED_IN_MAC_OS_X_VERSION_10_7_AND_LATER, *CSSM_FIELDGROUP_PTR DEPRECATED_IN_MAC_OS_X_VERSION_10_7_AND_LATER;
@@ -1426,24 +1426,24 @@
 	CSSM_EVIDENCE_FORM_TUPLEGROUP =		0x9
 };
 
-typedef struct cssm_evidence {
+typedef struct DEPRECATED_IN_MAC_OS_X_VERSION_10_7_AND_LATER cssm_evidence {
     CSSM_EVIDENCE_FORM EvidenceForm;
     void *Evidence; /* Evidence content */
 } CSSM_EVIDENCE DEPRECATED_IN_MAC_OS_X_VERSION_10_7_AND_LATER, *CSSM_EVIDENCE_PTR DEPRECATED_IN_MAC_OS_X_VERSION_10_7_AND_LATER;
 
-typedef struct cssm_tp_verify_context {
+typedef struct DEPRECATED_IN_MAC_OS_X_VERSION_10_7_AND_LATER cssm_tp_verify_context {
     CSSM_TP_ACTION Action;
     CSSM_DATA ActionData;
     CSSM_CRLGROUP Crls;
     CSSM_TP_CALLERAUTH_CONTEXT_PTR Cred;
 } CSSM_TP_VERIFY_CONTEXT DEPRECATED_IN_MAC_OS_X_VERSION_10_7_AND_LATER, *CSSM_TP_VERIFY_CONTEXT_PTR DEPRECATED_IN_MAC_OS_X_VERSION_10_7_AND_LATER;
 
-typedef struct cssm_tp_verify_context_result {
+typedef struct DEPRECATED_IN_MAC_OS_X_VERSION_10_7_AND_LATER cssm_tp_verify_context_result {
     uint32 NumberOfEvidences;
     CSSM_EVIDENCE_PTR Evidence;
 } CSSM_TP_VERIFY_CONTEXT_RESULT DEPRECATED_IN_MAC_OS_X_VERSION_10_7_AND_LATER, *CSSM_TP_VERIFY_CONTEXT_RESULT_PTR DEPRECATED_IN_MAC_OS_X_VERSION_10_7_AND_LATER;
 
-typedef struct cssm_tp_request_set {
+typedef struct DEPRECATED_IN_MAC_OS_X_VERSION_10_7_AND_LATER cssm_tp_request_set {
     uint32 NumberOfRequests;
     void *Requests;
 } CSSM_TP_REQUEST_SET DEPRECATED_IN_MAC_OS_X_VERSION_10_7_AND_LATER, *CSSM_TP_REQUEST_SET_PTR DEPRECATED_IN_MAC_OS_X_VERSION_10_7_AND_LATER;
@@ -1465,7 +1465,7 @@
 	   submit-retrieve function pair */
 };
 
-typedef struct cssm_tp_confirm_response {
+typedef struct DEPRECATED_IN_MAC_OS_X_VERSION_10_7_AND_LATER cssm_tp_confirm_response {
     uint32 NumberOfResponses;
     CSSM_TP_CONFIRM_STATUS_PTR Responses;
 } CSSM_TP_CONFIRM_RESPONSE DEPRECATED_IN_MAC_OS_X_VERSION_10_7_AND_LATER, *CSSM_TP_CONFIRM_RESPONSE_PTR DEPRECATED_IN_MAC_OS_X_VERSION_10_7_AND_LATER;
@@ -1479,7 +1479,7 @@
 	CSSM_ELAPSED_TIME_COMPLETE =		-2
 };
 
-typedef struct cssm_tp_certissue_input {
+typedef struct DEPRECATED_IN_MAC_OS_X_VERSION_10_7_AND_LATER cssm_tp_certissue_input {
     CSSM_SUBSERVICE_UID CSPSubserviceUid;
     CSSM_CL_HANDLE CLHandle;
     uint32 NumberOfTemplateFields;
@@ -1514,7 +1514,7 @@
 	   a revocation of the certificate */
 };
 
-typedef struct cssm_tp_certissue_output {
+typedef struct DEPRECATED_IN_MAC_OS_X_VERSION_10_7_AND_LATER cssm_tp_certissue_output {
     CSSM_TP_CERTISSUE_STATUS IssueStatus;
     CSSM_CERTGROUP_PTR CertGroup;
     CSSM_TP_SERVICES PerformedServiceRequests;
@@ -1571,7 +1571,7 @@
 	   jurisdiction of this certificate */
 };
 
-typedef struct cssm_tp_certchange_input {
+typedef struct DEPRECATED_IN_MAC_OS_X_VERSION_10_7_AND_LATER cssm_tp_certchange_input {
     CSSM_TP_CERTCHANGE_ACTION Action;
     CSSM_TP_CERTCHANGE_REASON Reason;
     CSSM_CL_HANDLE CLHandle;
@@ -1604,12 +1604,12 @@
 	   the cert state */
 };
 
-typedef struct cssm_tp_certchange_output {
+typedef struct DEPRECATED_IN_MAC_OS_X_VERSION_10_7_AND_LATER cssm_tp_certchange_output {
     CSSM_TP_CERTCHANGE_STATUS ActionStatus;
     CSSM_FIELD RevokeInfo;
 } CSSM_TP_CERTCHANGE_OUTPUT DEPRECATED_IN_MAC_OS_X_VERSION_10_7_AND_LATER, *CSSM_TP_CERTCHANGE_OUTPUT_PTR DEPRECATED_IN_MAC_OS_X_VERSION_10_7_AND_LATER;
 
-typedef struct cssm_tp_certverify_input {
+typedef struct DEPRECATED_IN_MAC_OS_X_VERSION_10_7_AND_LATER cssm_tp_certverify_input {
     CSSM_CL_HANDLE CLHandle;
     CSSM_DATA_PTR Cert;
     CSSM_TP_VERIFY_CONTEXT_PTR VerifyContext;
@@ -1636,13 +1636,13 @@
 	CSSM_TP_CERTVERIFY_UNKNOWN_CRITICAL_EXT =		0x10
 };
 
-typedef struct cssm_tp_certverify_output {
+typedef struct DEPRECATED_IN_MAC_OS_X_VERSION_10_7_AND_LATER cssm_tp_certverify_output {
     CSSM_TP_CERTVERIFY_STATUS VerifyStatus;
     uint32 NumberOfEvidence;
     CSSM_EVIDENCE_PTR Evidence;
 } CSSM_TP_CERTVERIFY_OUTPUT DEPRECATED_IN_MAC_OS_X_VERSION_10_7_AND_LATER, *CSSM_TP_CERTVERIFY_OUTPUT_PTR DEPRECATED_IN_MAC_OS_X_VERSION_10_7_AND_LATER;
 
-typedef struct cssm_tp_certnotarize_input {
+typedef struct DEPRECATED_IN_MAC_OS_X_VERSION_10_7_AND_LATER cssm_tp_certnotarize_input {
     CSSM_CL_HANDLE CLHandle;
     uint32 NumberOfFields;
     CSSM_FIELD_PTR MoreFields;
@@ -1678,13 +1678,13 @@
 	   not authorized */
 };
 
-typedef struct cssm_tp_certnotarize_output {
+typedef struct DEPRECATED_IN_MAC_OS_X_VERSION_10_7_AND_LATER cssm_tp_certnotarize_output {
     CSSM_TP_CERTNOTARIZE_STATUS NotarizeStatus;
     CSSM_CERTGROUP_PTR NotarizedCertGroup;
     CSSM_TP_SERVICES PerformedServiceRequests;
 } CSSM_TP_CERTNOTARIZE_OUTPUT DEPRECATED_IN_MAC_OS_X_VERSION_10_7_AND_LATER, *CSSM_TP_CERTNOTARIZE_OUTPUT_PTR DEPRECATED_IN_MAC_OS_X_VERSION_10_7_AND_LATER;
 
-typedef struct cssm_tp_certreclaim_input {
+typedef struct DEPRECATED_IN_MAC_OS_X_VERSION_10_7_AND_LATER cssm_tp_certreclaim_input {
     CSSM_CL_HANDLE CLHandle;
     uint32 NumberOfSelectionFields;
     CSSM_FIELD_PTR SelectionFields;
@@ -1712,13 +1712,13 @@
 	   authorized */
 };
 
-typedef struct cssm_tp_certreclaim_output {
+typedef struct DEPRECATED_IN_MAC_OS_X_VERSION_10_7_AND_LATER cssm_tp_certreclaim_output {
     CSSM_TP_CERTRECLAIM_STATUS ReclaimStatus;
     CSSM_CERTGROUP_PTR ReclaimedCertGroup;
     CSSM_LONG_HANDLE KeyCacheHandle;
 } CSSM_TP_CERTRECLAIM_OUTPUT DEPRECATED_IN_MAC_OS_X_VERSION_10_7_AND_LATER, *CSSM_TP_CERTRECLAIM_OUTPUT_PTR DEPRECATED_IN_MAC_OS_X_VERSION_10_7_AND_LATER;
 
-typedef struct cssm_tp_crlissue_input {
+typedef struct DEPRECATED_IN_MAC_OS_X_VERSION_10_7_AND_LATER cssm_tp_crlissue_input {
     CSSM_CL_HANDLE CLHandle;
     uint32 CrlIdentifier;
     CSSM_TIMESTRING CrlThisTime;
@@ -1760,7 +1760,7 @@
 	   next CRL has been returned. */
 };
 
-typedef struct cssm_tp_crlissue_output {
+typedef struct DEPRECATED_IN_MAC_OS_X_VERSION_10_7_AND_LATER cssm_tp_crlissue_output {
     CSSM_TP_CRLISSUE_STATUS IssueStatus;
     CSSM_ENCODED_CRL_PTR Crl;
     CSSM_TIMESTRING CrlNextTime;
@@ -1810,12 +1810,12 @@
     CSSM_CERT_BUNDLE_ENCODING_PGP =				0x05
 };
 
-typedef struct cssm_cert_bundle_header {
+typedef struct DEPRECATED_IN_MAC_OS_X_VERSION_10_7_AND_LATER cssm_cert_bundle_header {
     CSSM_CERT_BUNDLE_TYPE BundleType;
     CSSM_CERT_BUNDLE_ENCODING BundleEncoding;
 } CSSM_CERT_BUNDLE_HEADER DEPRECATED_IN_MAC_OS_X_VERSION_10_7_AND_LATER, *CSSM_CERT_BUNDLE_HEADER_PTR DEPRECATED_IN_MAC_OS_X_VERSION_10_7_AND_LATER;
 
-typedef struct cssm_cert_bundle {
+typedef struct DEPRECATED_IN_MAC_OS_X_VERSION_10_7_AND_LATER cssm_cert_bundle {
     CSSM_CERT_BUNDLE_HEADER BundleHeader;
     CSSM_DATA Bundle;
 } CSSM_CERT_BUNDLE DEPRECATED_IN_MAC_OS_X_VERSION_10_7_AND_LATER, *CSSM_CERT_BUNDLE_PTR DEPRECATED_IN_MAC_OS_X_VERSION_10_7_AND_LATER;
@@ -1846,17 +1846,17 @@
     CSSM_DB_ATTRIBUTE_FORMAT_COMPLEX =			8
 };
 
-typedef struct cssm_db_attribute_info {
+typedef struct DEPRECATED_IN_MAC_OS_X_VERSION_10_7_AND_LATER cssm_db_attribute_info {
     CSSM_DB_ATTRIBUTE_NAME_FORMAT AttributeNameFormat;
-    union cssm_db_attribute_label {
+    union DEPRECATED_IN_MAC_OS_X_VERSION_10_7_AND_LATER cssm_db_attribute_label {
         char *AttributeName;		/* e.g., "record label" */
         CSSM_OID AttributeOID;		/* e.g., CSSMOID_RECORDLABEL */
         uint32 AttributeID;			/* e.g., FOUR_CHAR_CODE('recl') */
     } Label;
     CSSM_DB_ATTRIBUTE_FORMAT AttributeFormat;
-} CSSM_DB_ATTRIBUTE_INFO, *CSSM_DB_ATTRIBUTE_INFO_PTR;
+} CSSM_DB_ATTRIBUTE_INFO DEPRECATED_IN_MAC_OS_X_VERSION_10_7_AND_LATER, *CSSM_DB_ATTRIBUTE_INFO_PTR DEPRECATED_IN_MAC_OS_X_VERSION_10_7_AND_LATER;
 
-typedef struct cssm_db_attribute_data {
+typedef struct DEPRECATED_IN_MAC_OS_X_VERSION_10_7_AND_LATER cssm_db_attribute_data {
     CSSM_DB_ATTRIBUTE_INFO Info;
     uint32 NumberOfValues;
     CSSM_DATA_PTR Value;
@@ -1899,20 +1899,20 @@
 	CSSM_DB_CERT_USE_PRIVACY =			0x00000020	/* use cert for confidentiality only */
 };
 
-typedef struct cssm_db_record_attribute_info {
+typedef struct DEPRECATED_IN_MAC_OS_X_VERSION_10_7_AND_LATER cssm_db_record_attribute_info {
     CSSM_DB_RECORDTYPE DataRecordType;
     uint32 NumberOfAttributes;
     CSSM_DB_ATTRIBUTE_INFO_PTR AttributeInfo;
 } CSSM_DB_RECORD_ATTRIBUTE_INFO DEPRECATED_IN_MAC_OS_X_VERSION_10_7_AND_LATER, *CSSM_DB_RECORD_ATTRIBUTE_INFO_PTR DEPRECATED_IN_MAC_OS_X_VERSION_10_7_AND_LATER;
 
-typedef struct cssm_db_record_attribute_data {
+typedef struct DEPRECATED_IN_MAC_OS_X_VERSION_10_7_AND_LATER cssm_db_record_attribute_data {
     CSSM_DB_RECORDTYPE DataRecordType;
     uint32 SemanticInformation;
     uint32 NumberOfAttributes;
     CSSM_DB_ATTRIBUTE_DATA_PTR AttributeData;
 } CSSM_DB_RECORD_ATTRIBUTE_DATA DEPRECATED_IN_MAC_OS_X_VERSION_10_7_AND_LATER, *CSSM_DB_RECORD_ATTRIBUTE_DATA_PTR DEPRECATED_IN_MAC_OS_X_VERSION_10_7_AND_LATER;
 
-typedef struct cssm_db_parsing_module_info {
+typedef struct DEPRECATED_IN_MAC_OS_X_VERSION_10_7_AND_LATER cssm_db_parsing_module_info {
     CSSM_DB_RECORDTYPE RecordType;
     CSSM_SUBSERVICE_UID ModuleSubserviceUid;
 } CSSM_DB_PARSING_MODULE_INFO DEPRECATED_IN_MAC_OS_X_VERSION_10_7_AND_LATER, *CSSM_DB_PARSING_MODULE_INFO_PTR DEPRECATED_IN_MAC_OS_X_VERSION_10_7_AND_LATER;
@@ -1930,18 +1930,18 @@
     CSSM_DB_INDEX_ON_RECORD =			2
 };
 
-typedef struct cssm_db_index_info {
+typedef struct DEPRECATED_IN_MAC_OS_X_VERSION_10_7_AND_LATER cssm_db_index_info {
     CSSM_DB_INDEX_TYPE IndexType;
     CSSM_DB_INDEXED_DATA_LOCATION IndexedDataLocation;
     CSSM_DB_ATTRIBUTE_INFO Info;
 } CSSM_DB_INDEX_INFO DEPRECATED_IN_MAC_OS_X_VERSION_10_7_AND_LATER, *CSSM_DB_INDEX_INFO_PTR DEPRECATED_IN_MAC_OS_X_VERSION_10_7_AND_LATER;
 
-typedef struct cssm_db_unique_record {
+typedef struct DEPRECATED_IN_MAC_OS_X_VERSION_10_7_AND_LATER cssm_db_unique_record {
     CSSM_DB_INDEX_INFO RecordLocator;
     CSSM_DATA RecordIdentifier;
 } CSSM_DB_UNIQUE_RECORD DEPRECATED_IN_MAC_OS_X_VERSION_10_7_AND_LATER, *CSSM_DB_UNIQUE_RECORD_PTR DEPRECATED_IN_MAC_OS_X_VERSION_10_7_AND_LATER;
 
-typedef struct cssm_db_record_index_info {
+typedef struct DEPRECATED_IN_MAC_OS_X_VERSION_10_7_AND_LATER cssm_db_record_index_info {
     CSSM_DB_RECORDTYPE DataRecordType;
     uint32 NumberOfIndexes;
     CSSM_DB_INDEX_INFO_PTR IndexInfo;
@@ -1962,7 +1962,7 @@
 	CSSM_DB_MODIFY_ATTRIBUTE_REPLACE =	CSSM_DB_MODIFY_ATTRIBUTE_NONE + 3
 };
 
-typedef struct cssm_dbinfo {
+typedef struct DEPRECATED_IN_MAC_OS_X_VERSION_10_7_AND_LATER cssm_dbinfo {
     /* meta information about each record type stored in this
     data store including meta information about record
     attributes and indexes */
@@ -1994,7 +1994,7 @@
     CSSM_DB_OR =						2
 };
 
-typedef struct cssm_selection_predicate {
+typedef struct DEPRECATED_IN_MAC_OS_X_VERSION_10_7_AND_LATER cssm_selection_predicate {
     CSSM_DB_OPERATOR DbOperator;
     CSSM_DB_ATTRIBUTE_DATA Attribute;
 } CSSM_SELECTION_PREDICATE DEPRECATED_IN_MAC_OS_X_VERSION_10_7_AND_LATER, *CSSM_SELECTION_PREDICATE_PTR DEPRECATED_IN_MAC_OS_X_VERSION_10_7_AND_LATER;
@@ -2007,7 +2007,7 @@
 	CSSM_QUERY_SIZELIMIT_NONE =			0
 };
 
-typedef struct cssm_query_limits {
+typedef struct DEPRECATED_IN_MAC_OS_X_VERSION_10_7_AND_LATER cssm_query_limits {
     uint32 TimeLimit; /* in seconds */
     uint32 SizeLimit; /* max. number of records to return */
 } CSSM_QUERY_LIMITS DEPRECATED_IN_MAC_OS_X_VERSION_10_7_AND_LATER, *CSSM_QUERY_LIMITS_PTR DEPRECATED_IN_MAC_OS_X_VERSION_10_7_AND_LATER;
@@ -2017,7 +2017,7 @@
 	CSSM_QUERY_RETURN_DATA =			0x01
 };
 
-typedef struct cssm_query {
+typedef struct DEPRECATED_IN_MAC_OS_X_VERSION_10_7_AND_LATER cssm_query {
     CSSM_DB_RECORDTYPE RecordType;
     CSSM_DB_CONJUNCTIVE Conjunctive;
     uint32 NumSelectionPredicates;
@@ -2062,7 +2062,7 @@
 	CSSM_DB_FILESYSTEMSCAN_MODE =		1
 };
 
-typedef struct cssm_db_schema_attribute_info {
+typedef struct DEPRECATED_IN_MAC_OS_X_VERSION_10_7_AND_LATER cssm_db_schema_attribute_info {
     uint32 AttributeId;
     char *AttributeName;
     CSSM_OID AttributeNameID;
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Security.framework/Headers/emmspi.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/Security.framework/Headers/emmspi.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Security.framework/Headers/emmspi.h	2018-03-14 16:59:41.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/Security.framework/Headers/emmspi.h	2018-05-22 22:39:31.000000000 -0700
@@ -37,7 +37,7 @@
 #pragma clang diagnostic push
 #pragma clang diagnostic ignored "-Wdeprecated-declarations"
 
-typedef struct cssm_state_funcs {
+typedef struct DEPRECATED_IN_MAC_OS_X_VERSION_10_7_AND_LATER cssm_state_funcs {
     CSSM_RETURN (CSSMAPI *cssm_GetAttachFunctions)
         (CSSM_MODULE_HANDLE hAddIn,
          CSSM_SERVICE_MASK AddinType,
@@ -63,7 +63,7 @@
         (const CSSM_MANAGER_EVENT_NOTIFICATION *EventDescription);
 } CSSM_STATE_FUNCS DEPRECATED_IN_MAC_OS_X_VERSION_10_7_AND_LATER, *CSSM_STATE_FUNCS_PTR DEPRECATED_IN_MAC_OS_X_VERSION_10_7_AND_LATER;
 
-typedef struct cssm_manager_registration_info {
+typedef struct DEPRECATED_IN_MAC_OS_X_VERSION_10_7_AND_LATER cssm_manager_registration_info {
     /* loading, unloading, dispatch table, and event notification */
     CSSM_RETURN (CSSMAPI *Initialize)
         (uint32 VerMajor,
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Security.framework/Headers/emmtype.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/Security.framework/Headers/emmtype.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Security.framework/Headers/emmtype.h	2018-03-14 16:59:41.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/Security.framework/Headers/emmtype.h	2018-05-22 22:39:31.000000000 -0700
@@ -41,7 +41,7 @@
 #define CSSM_MANAGER_SERVICE_REQUEST 1
 #define CSSM_MANAGER_REPLY 2
 
-typedef struct cssm_manager_event_notification {
+typedef struct DEPRECATED_IN_MAC_OS_X_VERSION_10_7_AND_LATER cssm_manager_event_notification {
     CSSM_SERVICE_MASK DestinationModuleManagerType;
     CSSM_SERVICE_MASK SourceModuleManagerType;
     CSSM_MANAGER_EVENT_TYPES Event;
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Security.framework/Headers/mds.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/Security.framework/Headers/mds.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Security.framework/Headers/mds.h	2018-03-14 16:59:41.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/Security.framework/Headers/mds.h	2018-05-22 22:39:31.000000000 -0700
@@ -38,9 +38,9 @@
 
 typedef CSSM_DL_HANDLE MDS_HANDLE;
 
-typedef CSSM_DL_DB_HANDLE MDS_DB_HANDLE;
+typedef CSSM_DL_DB_HANDLE MDS_DB_HANDLE DEPRECATED_IN_MAC_OS_X_VERSION_10_7_AND_LATER;
 
-typedef struct mds_funcs {
+typedef struct DEPRECATED_IN_MAC_OS_X_VERSION_10_7_AND_LATER mds_funcs {
     CSSM_RETURN (CSSMAPI *DbOpen)
         (MDS_HANDLE MdsHandle,
          const char *DbName,
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Security.framework/Headers/x509defs.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/Security.framework/Headers/x509defs.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Security.framework/Headers/x509defs.h	2018-03-14 16:59:41.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/Security.framework/Headers/x509defs.h	2018-05-22 22:39:31.000000000 -0700
@@ -70,42 +70,42 @@
 
 /* Data Structures for X.509 Certificates */
 
-typedef struct cssm_x509_algorithm_identifier {
+typedef struct DEPRECATED_IN_MAC_OS_X_VERSION_10_7_AND_LATER cssm_x509_algorithm_identifier {
     CSSM_OID algorithm;
     CSSM_DATA parameters;
 } CSSM_X509_ALGORITHM_IDENTIFIER DEPRECATED_IN_MAC_OS_X_VERSION_10_7_AND_LATER, *CSSM_X509_ALGORITHM_IDENTIFIER_PTR DEPRECATED_IN_MAC_OS_X_VERSION_10_7_AND_LATER;
 
 /* X509 Distinguished name structure */
-typedef struct cssm_x509_type_value_pair {
+typedef struct DEPRECATED_IN_MAC_OS_X_VERSION_10_7_AND_LATER cssm_x509_type_value_pair {
     CSSM_OID type;
     CSSM_BER_TAG valueType; /* The Tag to be used when */
     /*this value is BER encoded */
     CSSM_DATA value;
 } CSSM_X509_TYPE_VALUE_PAIR DEPRECATED_IN_MAC_OS_X_VERSION_10_7_AND_LATER, *CSSM_X509_TYPE_VALUE_PAIR_PTR DEPRECATED_IN_MAC_OS_X_VERSION_10_7_AND_LATER;
 
-typedef struct cssm_x509_rdn {
+typedef struct DEPRECATED_IN_MAC_OS_X_VERSION_10_7_AND_LATER cssm_x509_rdn {
     uint32 numberOfPairs;
     CSSM_X509_TYPE_VALUE_PAIR_PTR AttributeTypeAndValue;
 } CSSM_X509_RDN DEPRECATED_IN_MAC_OS_X_VERSION_10_7_AND_LATER, *CSSM_X509_RDN_PTR DEPRECATED_IN_MAC_OS_X_VERSION_10_7_AND_LATER;
 
-typedef struct cssm_x509_name {
+typedef struct DEPRECATED_IN_MAC_OS_X_VERSION_10_7_AND_LATER cssm_x509_name {
     uint32 numberOfRDNs;
     CSSM_X509_RDN_PTR RelativeDistinguishedName;
 } CSSM_X509_NAME DEPRECATED_IN_MAC_OS_X_VERSION_10_7_AND_LATER, *CSSM_X509_NAME_PTR DEPRECATED_IN_MAC_OS_X_VERSION_10_7_AND_LATER;
 
 /* Public key info struct */
-typedef struct cssm_x509_subject_public_key_info {
+typedef struct DEPRECATED_IN_MAC_OS_X_VERSION_10_7_AND_LATER cssm_x509_subject_public_key_info {
     CSSM_X509_ALGORITHM_IDENTIFIER algorithm;
     CSSM_DATA subjectPublicKey;
 } CSSM_X509_SUBJECT_PUBLIC_KEY_INFO DEPRECATED_IN_MAC_OS_X_VERSION_10_7_AND_LATER, *CSSM_X509_SUBJECT_PUBLIC_KEY_INFO_PTR DEPRECATED_IN_MAC_OS_X_VERSION_10_7_AND_LATER;
 
-typedef struct cssm_x509_time {
+typedef struct DEPRECATED_IN_MAC_OS_X_VERSION_10_7_AND_LATER cssm_x509_time {
     CSSM_BER_TAG timeType;
     CSSM_DATA time;
 } CSSM_X509_TIME DEPRECATED_IN_MAC_OS_X_VERSION_10_7_AND_LATER, *CSSM_X509_TIME_PTR DEPRECATED_IN_MAC_OS_X_VERSION_10_7_AND_LATER;
 
 /* Validity struct */
-typedef struct x509_validity {
+typedef struct DEPRECATED_IN_MAC_OS_X_VERSION_10_7_AND_LATER x509_validity {
     CSSM_X509_TIME notBefore;
     CSSM_X509_TIME notAfter;
 } CSSM_X509_VALIDITY DEPRECATED_IN_MAC_OS_X_VERSION_10_7_AND_LATER, *CSSM_X509_VALIDITY_PTR DEPRECATED_IN_MAC_OS_X_VERSION_10_7_AND_LATER;
@@ -114,7 +114,7 @@
 #define CSSM_X509_OPTION_NOT_PRESENT CSSM_FALSE
 typedef CSSM_BOOL CSSM_X509_OPTION;
 
-typedef struct cssm_x509ext_basicConstraints {
+typedef struct DEPRECATED_IN_MAC_OS_X_VERSION_10_7_AND_LATER cssm_x509ext_basicConstraints {
     CSSM_BOOL cA;
     CSSM_X509_OPTION pathLenConstraintPresent;
     uint32 pathLenConstraint;
@@ -126,22 +126,22 @@
     CSSM_X509_DATAFORMAT_PAIR
 } CSSM_X509EXT_DATA_FORMAT;
 
-typedef struct cssm_x509_extensionTagAndValue {
+typedef struct DEPRECATED_IN_MAC_OS_X_VERSION_10_7_AND_LATER cssm_x509_extensionTagAndValue {
     CSSM_BER_TAG type;
     CSSM_DATA value;
 } CSSM_X509EXT_TAGandVALUE DEPRECATED_IN_MAC_OS_X_VERSION_10_7_AND_LATER, *CSSM_X509EXT_TAGandVALUE_PTR DEPRECATED_IN_MAC_OS_X_VERSION_10_7_AND_LATER;
 
-typedef struct cssm_x509ext_pair {
+typedef struct DEPRECATED_IN_MAC_OS_X_VERSION_10_7_AND_LATER cssm_x509ext_pair {
     CSSM_X509EXT_TAGandVALUE tagAndValue;
     void *parsedValue;
 } CSSM_X509EXT_PAIR DEPRECATED_IN_MAC_OS_X_VERSION_10_7_AND_LATER, *CSSM_X509EXT_PAIR_PTR DEPRECATED_IN_MAC_OS_X_VERSION_10_7_AND_LATER;
 
 /* Extension structure */
-typedef struct cssm_x509_extension {
+typedef struct DEPRECATED_IN_MAC_OS_X_VERSION_10_7_AND_LATER cssm_x509_extension {
     CSSM_OID extnId;
     CSSM_BOOL critical;
     CSSM_X509EXT_DATA_FORMAT format;
-    union cssm_x509ext_value {
+    union DEPRECATED_IN_MAC_OS_X_VERSION_10_7_AND_LATER cssm_x509ext_value {
         CSSM_X509EXT_TAGandVALUE *tagAndValue;
         void *parsedValue;
         CSSM_X509EXT_PAIR *valuePair;
@@ -149,13 +149,13 @@
     CSSM_DATA BERvalue;
 } CSSM_X509_EXTENSION DEPRECATED_IN_MAC_OS_X_VERSION_10_7_AND_LATER, *CSSM_X509_EXTENSION_PTR DEPRECATED_IN_MAC_OS_X_VERSION_10_7_AND_LATER;
 
-typedef struct cssm_x509_extensions {
+typedef struct DEPRECATED_IN_MAC_OS_X_VERSION_10_7_AND_LATER cssm_x509_extensions {
     uint32 numberOfExtensions;
     CSSM_X509_EXTENSION_PTR extensions;
 } CSSM_X509_EXTENSIONS DEPRECATED_IN_MAC_OS_X_VERSION_10_7_AND_LATER, *CSSM_X509_EXTENSIONS_PTR DEPRECATED_IN_MAC_OS_X_VERSION_10_7_AND_LATER;
 
 /* X509V3 certificate structure */
-typedef struct cssm_x509_tbs_certificate {
+typedef struct DEPRECATED_IN_MAC_OS_X_VERSION_10_7_AND_LATER cssm_x509_tbs_certificate {
     CSSM_DATA version;
     CSSM_DATA serialNumber;
     CSSM_X509_ALGORITHM_IDENTIFIER signature;
@@ -169,28 +169,28 @@
 } CSSM_X509_TBS_CERTIFICATE DEPRECATED_IN_MAC_OS_X_VERSION_10_7_AND_LATER, *CSSM_X509_TBS_CERTIFICATE_PTR DEPRECATED_IN_MAC_OS_X_VERSION_10_7_AND_LATER;
 
 /* Signature structure */
-typedef struct cssm_x509_signature {
+typedef struct DEPRECATED_IN_MAC_OS_X_VERSION_10_7_AND_LATER cssm_x509_signature {
     CSSM_X509_ALGORITHM_IDENTIFIER algorithmIdentifier;
     CSSM_DATA encrypted;
 } CSSM_X509_SIGNATURE DEPRECATED_IN_MAC_OS_X_VERSION_10_7_AND_LATER, *CSSM_X509_SIGNATURE_PTR DEPRECATED_IN_MAC_OS_X_VERSION_10_7_AND_LATER;
 
 /* Signed certificate structure */
-typedef struct cssm_x509_signed_certificate {
+typedef struct DEPRECATED_IN_MAC_OS_X_VERSION_10_7_AND_LATER cssm_x509_signed_certificate {
     CSSM_X509_TBS_CERTIFICATE certificate;
     CSSM_X509_SIGNATURE signature;
 } CSSM_X509_SIGNED_CERTIFICATE DEPRECATED_IN_MAC_OS_X_VERSION_10_7_AND_LATER, *CSSM_X509_SIGNED_CERTIFICATE_PTR DEPRECATED_IN_MAC_OS_X_VERSION_10_7_AND_LATER;
 
-typedef struct cssm_x509ext_policyQualifierInfo {
+typedef struct DEPRECATED_IN_MAC_OS_X_VERSION_10_7_AND_LATER cssm_x509ext_policyQualifierInfo {
     CSSM_OID policyQualifierId;
     CSSM_DATA value;
 } CSSM_X509EXT_POLICYQUALIFIERINFO DEPRECATED_IN_MAC_OS_X_VERSION_10_7_AND_LATER, *CSSM_X509EXT_POLICYQUALIFIERINFO_PTR DEPRECATED_IN_MAC_OS_X_VERSION_10_7_AND_LATER;
 
-typedef struct cssm_x509ext_policyQualifiers {
+typedef struct DEPRECATED_IN_MAC_OS_X_VERSION_10_7_AND_LATER cssm_x509ext_policyQualifiers {
     uint32 numberOfPolicyQualifiers;
     CSSM_X509EXT_POLICYQUALIFIERINFO *policyQualifier;
 } CSSM_X509EXT_POLICYQUALIFIERS DEPRECATED_IN_MAC_OS_X_VERSION_10_7_AND_LATER, *CSSM_X509EXT_POLICYQUALIFIERS_PTR DEPRECATED_IN_MAC_OS_X_VERSION_10_7_AND_LATER;
 
-typedef struct cssm_x509ext_policyInfo {
+typedef struct DEPRECATED_IN_MAC_OS_X_VERSION_10_7_AND_LATER cssm_x509ext_policyInfo {
     CSSM_OID policyIdentifier;
     CSSM_X509EXT_POLICYQUALIFIERS policyQualifiers;
 } CSSM_X509EXT_POLICYINFO DEPRECATED_IN_MAC_OS_X_VERSION_10_7_AND_LATER, *CSSM_X509EXT_POLICYINFO_PTR DEPRECATED_IN_MAC_OS_X_VERSION_10_7_AND_LATER;
@@ -199,19 +199,19 @@
 /* Data Structures for X.509 Certificate Revocations Lists */
 
 /* x509V2 entry in the CRL revokedCertificates sequence */
-typedef struct cssm_x509_revoked_cert_entry {
+typedef struct DEPRECATED_IN_MAC_OS_X_VERSION_10_7_AND_LATER cssm_x509_revoked_cert_entry {
     CSSM_DATA certificateSerialNumber;
     CSSM_X509_TIME revocationDate;
     CSSM_X509_EXTENSIONS extensions;
 } CSSM_X509_REVOKED_CERT_ENTRY DEPRECATED_IN_MAC_OS_X_VERSION_10_7_AND_LATER, *CSSM_X509_REVOKED_CERT_ENTRY_PTR DEPRECATED_IN_MAC_OS_X_VERSION_10_7_AND_LATER;
 
-typedef struct cssm_x509_revoked_cert_list {
+typedef struct DEPRECATED_IN_MAC_OS_X_VERSION_10_7_AND_LATER cssm_x509_revoked_cert_list {
     uint32 numberOfRevokedCertEntries;
     CSSM_X509_REVOKED_CERT_ENTRY_PTR revokedCertEntry;
 } CSSM_X509_REVOKED_CERT_LIST DEPRECATED_IN_MAC_OS_X_VERSION_10_7_AND_LATER, *CSSM_X509_REVOKED_CERT_LIST_PTR DEPRECATED_IN_MAC_OS_X_VERSION_10_7_AND_LATER;
 
 /* x509v2 Certificate Revocation List (CRL) (unsigned) structure */
-typedef struct cssm_x509_tbs_certlist {
+typedef struct DEPRECATED_IN_MAC_OS_X_VERSION_10_7_AND_LATER cssm_x509_tbs_certlist {
     CSSM_DATA version;
     CSSM_X509_ALGORITHM_IDENTIFIER signature;
     CSSM_X509_NAME issuer;
@@ -221,7 +221,7 @@
     CSSM_X509_EXTENSIONS extensions;
 } CSSM_X509_TBS_CERTLIST DEPRECATED_IN_MAC_OS_X_VERSION_10_7_AND_LATER, *CSSM_X509_TBS_CERTLIST_PTR DEPRECATED_IN_MAC_OS_X_VERSION_10_7_AND_LATER;
 
-typedef struct cssm_x509_signed_crl {
+typedef struct DEPRECATED_IN_MAC_OS_X_VERSION_10_7_AND_LATER cssm_x509_signed_crl {
     CSSM_X509_TBS_CERTLIST tbsCertList;
     CSSM_X509_SIGNATURE signature;
 } CSSM_X509_SIGNED_CRL DEPRECATED_IN_MAC_OS_X_VERSION_10_7_AND_LATER, *CSSM_X509_SIGNED_CRL_PTR DEPRECATED_IN_MAC_OS_X_VERSION_10_7_AND_LATER;

```