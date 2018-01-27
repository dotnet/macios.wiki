#Security.framework
## Alex PR3344

``` diff
diff -ruN /Applications/Xcode92.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Security.framework/Headers/AuthSession.h /Applications/Xcode93-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Security.framework/Headers/AuthSession.h
--- /Applications/Xcode92.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Security.framework/Headers/AuthSession.h	2017-08-15 22:27:45.000000000 -0400
+++ /Applications/Xcode93-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Security.framework/Headers/AuthSession.h	2018-01-18 00:52:10.000000000 -0500
@@ -119,8 +119,8 @@
     errSessionAuthorizationDenied           = -60502, /* you are not allowed to do this */
     errSessionValueNotSet                   = -60503, /* the session attribute you requested has not been set */
 
-    errSessionInternal                      = errAuthorizationInternal,	/* internal error */
-	errSessionInvalidFlags                  = errAuthorizationInvalidFlags /* invalid flags/options */
+    errSessionInternal                      = -60008, /* internal error */
+	errSessionInvalidFlags                  = -60011, /* invalid flags/options */
 };
 
 
diff -ruN /Applications/Xcode92.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Security.framework/Headers/AuthorizationPlugin.h /Applications/Xcode93-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Security.framework/Headers/AuthorizationPlugin.h
--- /Applications/Xcode92.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Security.framework/Headers/AuthorizationPlugin.h	2017-08-15 22:27:45.000000000 -0400
+++ /Applications/Xcode93-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Security.framework/Headers/AuthorizationPlugin.h	2018-01-18 00:52:10.000000000 -0500
@@ -176,7 +176,7 @@
     interface.
 */
 enum {
-    kAuthorizationCallbacksVersion = 2
+    kAuthorizationCallbacksVersion = 3
 };
 
 
@@ -194,8 +194,9 @@
     @field SetHintValue     Write value to hints.  AuthorizationValue and data are copied.
     @field GetArguments     Read arguments passed.  AuthorizationValueVector does not own data.
     @field GetSessionId     Read SessionId.
-    @field GetLAContext     Returns authenticated LAContext which can be used for operations with Tokens which would normally require PIN. Caller owns returned context and is responsible for release.
-    @field GetTokenIdentities Returns array of identities. Caller owns returned array and is reponsible for release.
+    @field GetLAContext     Returns LAContext which will have LACredentialCTKPIN credential set if PIN is available otherwise context without credentials is returned. LAContext can be used for operations with Tokens which would normally require PIN. Caller owns returned context and is responsible for release.
+    @field GetTokenIdentities   Returns array of identities. Caller owns returned array and is reponsible for release.
+    @field GetTKTokenWatcher    Returns TKTokenWatcher object. Caller owns returned context and is responsible for release.
 */
 typedef struct AuthorizationCallbacks {
 
@@ -254,19 +255,25 @@
 	 userful for kSecUseAuthenticationContext for SecItem calls.
      Caller is responsible for outValue release	 */
     OSStatus (*GetLAContext)(AuthorizationEngineRef inEngine,
-    CFTypeRef __nullable * __nullable outValue) __OSX_AVAILABLE_STARTING(__MAC_10_13, __PHONE_NA);
+        CFTypeRef __nullable * __nullable outValue) __OSX_AVAILABLE_STARTING(__MAC_10_13, __PHONE_NA);
 
     /*
 	 Available only on systems with callback version 2 or higher
 	 Returns array of available identities available on tokens. Each array item consists of two
      elements. The first one is SecIdentityRef and the second one is textual description of that identity
-	 context parameter may contain CFTypeRef returned by GetLAContext. Returned identities
-	 will contain PIN in such case so crypto operations won't display PIN prompt.
+	 context parameter may contain CFTypeRef returned by GetLAContext.
      Caller is responsible for outValue release */
     OSStatus (*GetTokenIdentities)(AuthorizationEngineRef inEngine,
         CFTypeRef context,
         CFArrayRef __nullable * __nullable outValue) __OSX_AVAILABLE_STARTING(__MAC_10_13, __PHONE_NA);
 
+    /*
+     Available only on systems with callback version 3 or higher
+     Constructs TKTokenWatcher object.
+     Caller is responsible for outValue release     */
+    OSStatus (*GetTKTokenWatcher)(AuthorizationEngineRef inEngine,
+        CFTypeRef __nullable * __nullable outValue)  __OSX_AVAILABLE_STARTING(__MAC_10_13_4, __PHONE_NA);
+
 } AuthorizationCallbacks;
 
 
diff -ruN /Applications/Xcode92.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Security.framework/Headers/CMSEncoder.h /Applications/Xcode93-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Security.framework/Headers/CMSEncoder.h
--- /Applications/Xcode92.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Security.framework/Headers/CMSEncoder.h	2017-08-15 22:27:45.000000000 -0400
+++ /Applications/Xcode93-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Security.framework/Headers/CMSEncoder.h	2018-01-18 00:52:10.000000000 -0500
@@ -266,7 +266,8 @@
     /*
      * Include the Apple Codesigning Hash Agility.
      */
-    kCMSAttrAppleCodesigningHashAgility = 0x0010
+    kCMSAttrAppleCodesigningHashAgility = 0x0010,
+    kCMSAttrAppleCodesigningHashAgilityV2 = 0x0020,
 };
 
 /*
diff -ruN /Applications/Xcode92.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Security.framework/Headers/CSCommon.h /Applications/Xcode93-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Security.framework/Headers/CSCommon.h
--- /Applications/Xcode92.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Security.framework/Headers/CSCommon.h	2017-08-15 22:27:45.000000000 -0400
+++ /Applications/Xcode93-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Security.framework/Headers/CSCommon.h	2018-01-18 00:52:10.000000000 -0500
@@ -84,8 +84,8 @@
 	errSecCSStaticCodeChanged =			-67034,	/* the code on disk does not match what is running */
 	errSecCSDBDenied =					-67033,	/* permission to use a database denied */
 	errSecCSDBAccess =					-67032,	/* cannot access a database */
-	errSecCSSigDBDenied = errSecCSDBDenied,
-	errSecCSSigDBAccess = errSecCSDBAccess,
+	errSecCSSigDBDenied =               -67033, /* permission to use a database denied */
+	errSecCSSigDBAccess =               -67032, /* cannot access a database */
 	errSecCSHostProtocolInvalidAttribute = -67031, /* host returned invalid or inconsistent guest attributes */
 	errSecCSInfoPlistFailed =			-67030,	/* invalid Info.plist (plist or signature have been modified) */
 	errSecCSNoMainExecutable =			-67029,	/* the code has no main executable file */
diff -ruN /Applications/Xcode92.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Security.framework/Headers/SecAccessControl.h /Applications/Xcode93-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Security.framework/Headers/SecAccessControl.h
--- /Applications/Xcode92.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Security.framework/Headers/SecAccessControl.h	2017-11-04 01:19:22.000000000 -0400
+++ /Applications/Xcode93-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Security.framework/Headers/SecAccessControl.h	2018-01-18 00:46:31.000000000 -0500
@@ -46,18 +46,57 @@
 CFTypeID SecAccessControlGetTypeID(void)
 __OSX_AVAILABLE_STARTING(__MAC_10_10, __IPHONE_8_0);
 
+/*!
+ @typedef SecAccessControlCreateFlags
+ 
+ @constant kSecAccessControlUserPresence
+ User presence policy using biometry or Passcode. Biometry does not have to be available or enrolled. Item is still
+ accessible by Touch ID even if fingers are added or removed. Item is still accessible by Face ID if user is re-enrolled.
+ 
+ @constant kSecAccessControlBiometryAny
+ Constraint: Touch ID (any finger) or Face ID. Touch ID or Face ID must be available. With Touch ID
+ at least one finger must be enrolled. With Face ID user has to be enrolled. Item is still accessible by Touch ID even
+ if fingers are added or removed. Item is still accessible by Face ID if user is re-enrolled.
+
+ @constant kSecAccessControlTouchIDAny
+ Deprecated, please use kSecAccessControlBiometryAny instead.
+ 
+ @constant kSecAccessControlBiometryCurrentSet
+ Constraint: Touch ID from the set of currently enrolled fingers. Touch ID must be available and at least one finger must
+ be enrolled. When fingers are added or removed, the item is invalidated. When Face ID is re-enrolled this item is invalidated.
+
+ @constant kSecAccessControlTouchIDCurrentSet
+ Deprecated, please use kSecAccessControlBiometryCurrentSet instead.
+ 
+ @constant kSecAccessControlDevicePasscode
+ Constraint: Device passcode
+ 
+ @constant kSecAccessControlOr
+ Constraint logic operation: when using more than one constraint, at least one of them must be satisfied.
+ 
+ @constant kSecAccessControlAnd
+ Constraint logic operation: when using more than one constraint, all must be satisfied.
+ 
+ @constant kSecAccessControlPrivateKeyUsage
+ Create access control for private key operations (i.e. sign operation)
+ 
+ @constant kSecAccessControlApplicationPassword
+ Security: Application provided password for data encryption key generation. This is not a constraint but additional item
+ encryption mechanism.
+*/
 typedef CF_OPTIONS(CFOptionFlags, SecAccessControlCreateFlags) {
-    kSecAccessControlUserPresence           = 1 << 0,                                 // User presence policy using biometry or Passcode. Biometry does not have to be available or enrolled. Item is still accessible by Touch ID even if fingers are added or removed. Item is still accessible by Face ID if user is re-enrolled.
-    kSecAccessControlTouchIDAny             CF_ENUM_AVAILABLE(10_12_1, 9_0) = 1u << 1,   // Constraint: Touch ID (any finger) or Face ID. Touch ID or Face ID must be available. With Touch ID at least one finger must be enrolled. With Face ID user has to be enrolled. Item is still accessible by Touch ID even if fingers are added or removed. Item is still accessible by Face ID if user is re-enrolled.
-    kSecAccessControlTouchIDCurrentSet      CF_ENUM_AVAILABLE(10_12_1, 9_0) = 1u << 3,   // Constraint: Touch ID from the set of currently enrolled fingers. Touch ID must be available and at least one finger must be enrolled. When fingers are added or removed, the item is invalidated. When Face ID is re-enrolled this item is invalidated.
-    kSecAccessControlDevicePasscode         CF_ENUM_AVAILABLE(10_11, 9_0) = 1u << 4,   // Constraint: Device passcode
-    kSecAccessControlOr                     CF_ENUM_AVAILABLE(10_12_1, 9_0) = 1u << 14,  // Constraint logic operation: when using more than one constraint, at least one of them must be satisfied.
-    kSecAccessControlAnd                    CF_ENUM_AVAILABLE(10_12_1, 9_0) = 1u << 15,  // Constraint logic operation: when using more than one constraint, all must be satisfied.
-    kSecAccessControlPrivateKeyUsage        CF_ENUM_AVAILABLE(10_12_1, 9_0) = 1u << 30,  // Create access control for private key operations (i.e. sign operation)
-    kSecAccessControlApplicationPassword    CF_ENUM_AVAILABLE(10_12_1, 9_0) = 1u << 31,  // Security: Application provided password for data encryption key generation. This is not a constraint but additional item encryption mechanism.
+    kSecAccessControlUserPresence           = 1u << 0,
+    kSecAccessControlBiometryAny            CF_ENUM_AVAILABLE(10_13_4, 11_3) = 1u << 1,
+    kSecAccessControlTouchIDAny             API_DEPRECATED_WITH_REPLACEMENT("kSecAccessControlBiometryAny", macos(10.12.1, 10.13.4), ios(9.0, 11.3)) = 1u << 1,
+    kSecAccessControlBiometryCurrentSet     CF_ENUM_AVAILABLE(10_13_4, 11_3) = 1u << 3,
+    kSecAccessControlTouchIDCurrentSet      API_DEPRECATED_WITH_REPLACEMENT("kSecAccessControlBiometryCurrentSet", macos(10.12.1, 10.13.4), ios(9.0, 11.3)) = 1u << 3,
+    kSecAccessControlDevicePasscode         CF_ENUM_AVAILABLE(10_11, 9_0) = 1u << 4,
+    kSecAccessControlOr                     CF_ENUM_AVAILABLE(10_12_1, 9_0) = 1u << 14,
+    kSecAccessControlAnd                    CF_ENUM_AVAILABLE(10_12_1, 9_0) = 1u << 15,
+    kSecAccessControlPrivateKeyUsage        CF_ENUM_AVAILABLE(10_12_1, 9_0) = 1u << 30,
+    kSecAccessControlApplicationPassword    CF_ENUM_AVAILABLE(10_12_1, 9_0) = 1u << 31,
 } __OSX_AVAILABLE_STARTING(__MAC_10_10, __IPHONE_8_0);
 
-
 /*!
  @function SecAccessControlCreateWithFlags
  @abstract Creates new access control object based on protection type and additional flags.
diff -ruN /Applications/Xcode92.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Security.framework/Headers/SecBase.h /Applications/Xcode93-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Security.framework/Headers/SecBase.h
--- /Applications/Xcode92.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Security.framework/Headers/SecBase.h	2017-08-10 01:55:52.000000000 -0400
+++ /Applications/Xcode93-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Security.framework/Headers/SecBase.h	2018-01-13 02:38:06.000000000 -0500
@@ -221,6 +221,8 @@
 };
 typedef struct SecKeychainAttributeInfo  SecKeychainAttributeInfo;
 
+#endif // SEC_OS_OSX_INCLUDES
+
 /*!
     @function SecCopyErrorMessageString
     @abstract Returns a string describing the specified error result code.
@@ -230,9 +232,7 @@
 */
 __nullable
 CFStringRef SecCopyErrorMessageString(OSStatus status, void * __nullable reserved)
-    __OSX_AVAILABLE_STARTING(__MAC_10_3, __IPHONE_NA);
-
-#endif // SEC_OS_OSX_INCLUDES
+    __OSX_AVAILABLE_STARTING(__MAC_10_3, __IPHONE_11_3);
 
 #undef SECTYPE
 
@@ -310,11 +310,11 @@
 {
     errSecSuccess                            = 0,       /* No error. */
     errSecUnimplemented                      = -4,      /* Function or operation not implemented. */
-    errSecDskFull                            = -34,
-    errSecIO                                 = -36,     /*I/O error (bummers)*/
-    errSecOpWr                               = -49,     /*file already open with write permission*/
+    errSecDskFull                            = -34,     /* Disk Full error. */
+    errSecIO                                 = -36,     /* I/O error. */
+    errSecOpWr                               = -49,     /* File already open with write permission. */
     errSecParam                              = -50,     /* One or more parameters passed to a function were not valid. */
-    errSecWrPerm                             = -61,     /* write permissions error*/
+    errSecWrPerm                             = -61,     /* Write permissions error. */
     errSecAllocate                           = -108,    /* Failed to allocate memory. */
     errSecUserCanceled                       = -128,    /* User canceled the operation. */
     errSecBadReq                             = -909,    /* Bad parameter or invalid state for operation. */
@@ -344,7 +344,7 @@
     errSecInteractionNotAllowed              = -25308,    /* User interaction is not allowed. */
     errSecReadOnlyAttr                       = -25309,    /* The specified attribute could not be modified. */
     errSecWrongSecVersion                    = -25310,    /* This keychain was created by a different version of the system software and cannot be opened. */
-    errSecKeySizeNotAllowed                  = -25311,    /* This item specifies a key size which is too large. */
+    errSecKeySizeNotAllowed                  = -25311,    /* This item specifies a key size which is too large or too small. */
     errSecNoStorageModule                    = -25312,    /* A required component (data storage module) could not be loaded. You may need to restart your computer. */
     errSecNoCertificateModule                = -25313,    /* A required component (certificate module) could not be loaded. You may need to restart your computer. */
     errSecNoPolicyModule                     = -25314,    /* A required component (policy module) could not be loaded. You may need to restart your computer. */
@@ -633,7 +633,7 @@
     errSecInvalidStopOnPolicy                = -67840,    /* The stop-on policy was not valid. */
     errSecInvalidTuple                       = -67841,    /* The tuple was not valid. */
     errSecMultipleValuesUnsupported          = -67842,    /* Multiple values are not supported. */
-    errSecNotTrusted                         = -67843,    /* The trust policy was not trusted. */
+    errSecNotTrusted                         = -67843,    /* The certificate was not trusted. */
     errSecNoDefaultAuthority                 = -67844,    /* No default authority was detected. */
     errSecRejectedForm                       = -67845,    /* The trust policy had a rejected form. */
     errSecRequestLost                        = -67846,    /* The request was lost. */
diff -ruN /Applications/Xcode92.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Security.framework/Headers/SecCode.h /Applications/Xcode93-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Security.framework/Headers/SecCode.h
--- /Applications/Xcode92.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Security.framework/Headers/SecCode.h	2017-08-15 22:27:45.000000000 -0400
+++ /Applications/Xcode93-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Security.framework/Headers/SecCode.h	2018-01-18 00:52:10.000000000 -0500
@@ -131,6 +131,7 @@
 extern const CFStringRef kSecGuestAttributeArchitecture;
 extern const CFStringRef kSecGuestAttributeSubarchitecture;
 
+#if TARGET_OS_OSX
 /*!
 	@function SecCodeCopyGuestWithAttributes
 	This is the omnibus API function for obtaining dynamic code references.
@@ -188,6 +189,7 @@
 
 OSStatus SecCodeCopyGuestWithAttributes(SecCodeRef __nullable host,
 	CFDictionaryRef __nullable attributes,	SecCSFlags flags, SecCodeRef * __nonnull CF_RETURNS_RETAINED guest);
+#endif // TARGET_OS_OSX
 
 
 /*!
diff -ruN /Applications/Xcode92.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Security.framework/Headers/SecDigestTransform.h /Applications/Xcode93-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Security.framework/Headers/SecDigestTransform.h
--- /Applications/Xcode92.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Security.framework/Headers/SecDigestTransform.h	2017-08-15 22:27:45.000000000 -0400
+++ /Applications/Xcode93-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Security.framework/Headers/SecDigestTransform.h	2018-01-18 00:52:10.000000000 -0500
@@ -140,7 +140,7 @@
 	@result			The CFTypeID
 */
 
-CFTypeID SecDigestTransformGetTypeID()
+    CFTypeID SecDigestTransformGetTypeID(void)
 										 __OSX_AVAILABLE_STARTING(__MAC_10_7,__IPHONE_NA);
 
 CF_IMPLICIT_BRIDGING_DISABLED
diff -ruN /Applications/Xcode92.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Security.framework/Headers/SecEncryptTransform.h /Applications/Xcode93-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Security.framework/Headers/SecEncryptTransform.h
--- /Applications/Xcode92.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Security.framework/Headers/SecEncryptTransform.h	2017-08-15 22:27:45.000000000 -0400
+++ /Applications/Xcode93-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Security.framework/Headers/SecEncryptTransform.h	2018-01-18 00:52:10.000000000 -0500
@@ -172,7 +172,7 @@
 	@return			the CFTypeID
 */
 
-	CFTypeID SecDecryptTransformGetTypeID()
+    CFTypeID SecDecryptTransformGetTypeID(void)
 	__OSX_AVAILABLE_STARTING(__MAC_10_7,__IPHONE_NA);
 
 /*!
@@ -181,7 +181,7 @@
 	@return			the CFTypeID
 */
 
-	CFTypeID SecEncryptTransformGetTypeID()
+    CFTypeID SecEncryptTransformGetTypeID(void)
 	__OSX_AVAILABLE_STARTING(__MAC_10_7,__IPHONE_NA);
 
 CF_IMPLICIT_BRIDGING_DISABLED
diff -ruN /Applications/Xcode92.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Security.framework/Headers/SecImportExport.h /Applications/Xcode93-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Security.framework/Headers/SecImportExport.h
--- /Applications/Xcode92.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Security.framework/Headers/SecImportExport.h	2017-08-12 00:38:41.000000000 -0400
+++ /Applications/Xcode93-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Security.framework/Headers/SecImportExport.h	2018-01-13 01:31:49.000000000 -0500
@@ -251,7 +251,7 @@
 OSStatus SecKeychainItemExport(
      CFTypeRef                              keychainItemOrArray,
      SecExternalFormat                      outputFormat,
-     SecItemImportExportFlags               flags,                  /* kSecItemPemArmor, etc. */
+     SecItemImportExportFlags               flags,                  /* kSecItemPemArmour, etc. */
      const SecKeyImportExportParameters * __nullable keyParams,     /* optional */
      CFDataRef * __nonnull CF_RETURNS_RETAINED exportedData)        /* external representation returned here */
           DEPRECATED_IN_MAC_OS_X_VERSION_10_7_AND_LATER;
@@ -311,10 +311,10 @@
 OSStatus SecItemExport(
      CFTypeRef                              secItemOrArray,
      SecExternalFormat                      outputFormat,
-     SecItemImportExportFlags               flags,                   /* kSecItemPemArmor, etc. */
+     SecItemImportExportFlags               flags,                   /* kSecItemPemArmour, etc. */
      const SecItemImportExportKeyParameters * __nullable keyParams,  /* optional */
      CFDataRef * __nonnull CF_RETURNS_RETAINED exportedData)         /* external representation returned here */
-          __OSX_AVAILABLE_STARTING(__MAC_10_7, __IPHONE_NA);
+          API_AVAILABLE(macos(10.7), ios(NA), bridgeos(NA));
 /*
  * SecKeychainItemImport()
  *
@@ -351,7 +351,7 @@
  * be unwise for an application to count on that ability.
  *
  * PEM formatting is determined internally via inspection of the incoming
- * data, so the kSecItemPemArmuor in the flags field is ignored.
+ * data, so the kSecItemPemArmour in the flags field is ignored.
  *
  * Zero, one, or both of the following occurs upon successful completion
  * of this function:
@@ -510,7 +510,7 @@
  * be unwise for an application to count on that ability.
  *
  * PEM formatting is determined internally via inspection of the incoming
- * data, so the kSecItemPemArmuor in the flags field is ignored.
+ * data, so the kSecItemPemArmour in the flags field is ignored.
  *
  * Zero, one, or both of the following occurs upon successful completion
  * of this function:
@@ -640,7 +640,7 @@
      const SecItemImportExportKeyParameters * __nullable keyParams, /* optional */
      SecKeychainRef __nullable               importKeychain,        /* optional */
      CFArrayRef * __nullable CF_RETURNS_RETAINED outItems)          /* optional */
-          __OSX_AVAILABLE_STARTING(__MAC_10_7, __IPHONE_NA);
+          API_AVAILABLE(macos(10.7), ios(NA), bridgeos(NA));
 #endif /* SEC_OS_OSX */
 
 /*!
@@ -651,11 +651,11 @@
      @constant kSecImportExportAccess On OSX, specifies an access represented by a SecAccessRef for the initial access (ACL) of a key imported from PKCS#12 format.
 */
 extern const CFStringRef kSecImportExportPassphrase
-    __OSX_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_2_0);
+    API_AVAILABLE(macos(10.6), ios(2.0));
 extern const CFStringRef kSecImportExportKeychain
-    __OSX_AVAILABLE_STARTING(__MAC_10_7, __IPHONE_NA);
+    API_AVAILABLE(macos(10.7), ios(NA), bridgeos(NA));
 extern const CFStringRef kSecImportExportAccess
-    __OSX_AVAILABLE_STARTING(__MAC_10_7, __IPHONE_NA);
+    API_AVAILABLE(macos(10.7), ios(NA), bridgeos(NA));
 
 /*!
     @enum Import/Export item description
@@ -674,15 +674,15 @@
         certificates for this item's identity
 */
 extern const CFStringRef kSecImportItemLabel
-    __OSX_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_2_0);
+    API_AVAILABLE(macos(10.6), ios(2.0));
 extern const CFStringRef kSecImportItemKeyID
-    __OSX_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_2_0);
+    API_AVAILABLE(macos(10.6), ios(2.0));
 extern const CFStringRef kSecImportItemTrust
-    __OSX_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_2_0);
+    API_AVAILABLE(macos(10.6), ios(2.0));
 extern const CFStringRef kSecImportItemCertChain
-    __OSX_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_2_0);
+    API_AVAILABLE(macos(10.6), ios(2.0));
 extern const CFStringRef kSecImportItemIdentity
-    __OSX_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_2_0);
+    API_AVAILABLE(macos(10.6), ios(2.0));
 
 /*!
      @function SecPKCS12Import
@@ -700,7 +700,7 @@
        incorrect password was supplied, or data in the container is damaged.
 */
 OSStatus SecPKCS12Import(CFDataRef pkcs12_data, CFDictionaryRef options, CFArrayRef * __nonnull CF_RETURNS_RETAINED items)
-     __OSX_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_2_0);
+     API_AVAILABLE(macos(10.6), ios(2.0));
 
 
 CF_IMPLICIT_BRIDGING_DISABLED
diff -ruN /Applications/Xcode92.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Security.framework/Headers/SecItem.h /Applications/Xcode93-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Security.framework/Headers/SecItem.h
--- /Applications/Xcode92.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Security.framework/Headers/SecItem.h	2017-08-10 01:55:55.000000000 -0400
+++ /Applications/Xcode93-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Security.framework/Headers/SecItem.h	2018-01-18 00:52:10.000000000 -0500
@@ -51,7 +51,7 @@
         that contains the item class code.
 */
 extern const CFStringRef kSecClass
-    __OSX_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_2_0);
+    API_AVAILABLE(macos(10.6), ios(2.0));
 
 /*!
     @enum Class Value Constants
@@ -66,15 +66,15 @@
     @constant kSecClassIdentity Specifies identity items.
 */
 extern const CFStringRef kSecClassInternetPassword
-    __OSX_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_2_0);
+    API_AVAILABLE(macos(10.6), ios(2.0));
 extern const CFStringRef kSecClassGenericPassword
-    __OSX_AVAILABLE_STARTING(__MAC_10_7, __IPHONE_2_0);
+    API_AVAILABLE(macos(10.7), ios(2.0));
 extern const CFStringRef kSecClassCertificate
-    __OSX_AVAILABLE_STARTING(__MAC_10_7, __IPHONE_2_0);
+    API_AVAILABLE(macos(10.7), ios(2.0));
 extern const CFStringRef kSecClassKey
-    __OSX_AVAILABLE_STARTING(__MAC_10_7, __IPHONE_2_0);
+    API_AVAILABLE(macos(10.7), ios(2.0));
 extern const CFStringRef kSecClassIdentity
-    __OSX_AVAILABLE_STARTING(__MAC_10_7, __IPHONE_2_0);
+    API_AVAILABLE(macos(10.7), ios(2.0));
 
 /*!
     @enum Attribute Key Constants
@@ -447,113 +447,113 @@
         backed by device's Secure Enclave. iOS only.
  */
 extern const CFStringRef kSecAttrAccessible
-    __OSX_AVAILABLE_STARTING(__MAC_10_9, __IPHONE_4_0);
+    API_AVAILABLE(macos(10.9), ios(4.0));
 extern const CFStringRef kSecAttrAccess
-    __OSX_AVAILABLE_STARTING(__MAC_10_7, __IPHONE_NA);
+    API_AVAILABLE(macos(10.7), ios(NA), bridgeos(NA));
 extern const CFStringRef kSecAttrAccessControl
-    __OSX_AVAILABLE_STARTING(__MAC_10_10, __IPHONE_8_0);
+    API_AVAILABLE(macos(10.10), ios(8.0));
 extern const CFStringRef kSecAttrAccessGroup
-    __OSX_AVAILABLE_STARTING(__MAC_10_9, __IPHONE_3_0);
+    API_AVAILABLE(macos(10.9), ios(3.0));
 extern const CFStringRef kSecAttrSynchronizable
-    __OSX_AVAILABLE_STARTING(__MAC_10_9, __IPHONE_7_0);
+    API_AVAILABLE(macos(10.9), ios(7.0));
 extern const CFStringRef kSecAttrSynchronizableAny
-    __OSX_AVAILABLE_STARTING(__MAC_10_9, __IPHONE_7_0);
+    API_AVAILABLE(macos(10.9), ios(7.0));
 extern const CFStringRef kSecAttrCreationDate
-    __OSX_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_2_0);
+    API_AVAILABLE(macos(10.6), ios(2.0));
 extern const CFStringRef kSecAttrModificationDate
-    __OSX_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_2_0);
+    API_AVAILABLE(macos(10.6), ios(2.0));
 extern const CFStringRef kSecAttrDescription
-    __OSX_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_2_0);
+    API_AVAILABLE(macos(10.6), ios(2.0));
 extern const CFStringRef kSecAttrComment
-    __OSX_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_2_0);
+    API_AVAILABLE(macos(10.6), ios(2.0));
 extern const CFStringRef kSecAttrCreator
-    __OSX_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_2_0);
+    API_AVAILABLE(macos(10.6), ios(2.0));
 extern const CFStringRef kSecAttrType
-    __OSX_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_2_0);
+    API_AVAILABLE(macos(10.6), ios(2.0));
 extern const CFStringRef kSecAttrLabel
-    __OSX_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_2_0);
+    API_AVAILABLE(macos(10.6), ios(2.0));
 extern const CFStringRef kSecAttrIsInvisible
-    __OSX_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_2_0);
+    API_AVAILABLE(macos(10.6), ios(2.0));
 extern const CFStringRef kSecAttrIsNegative
-    __OSX_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_2_0);
+    API_AVAILABLE(macos(10.6), ios(2.0));
 extern const CFStringRef kSecAttrAccount
-    __OSX_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_2_0);
+    API_AVAILABLE(macos(10.6), ios(2.0));
 extern const CFStringRef kSecAttrService
-    __OSX_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_2_0);
+    API_AVAILABLE(macos(10.6), ios(2.0));
 extern const CFStringRef kSecAttrGeneric
-    __OSX_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_2_0);
+    API_AVAILABLE(macos(10.6), ios(2.0));
 extern const CFStringRef kSecAttrSecurityDomain
-    __OSX_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_2_0);
+    API_AVAILABLE(macos(10.6), ios(2.0));
 extern const CFStringRef kSecAttrServer
-    __OSX_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_2_0);
+    API_AVAILABLE(macos(10.6), ios(2.0));
 extern const CFStringRef kSecAttrProtocol
-    __OSX_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_2_0);
+    API_AVAILABLE(macos(10.6), ios(2.0));
 extern const CFStringRef kSecAttrAuthenticationType
-    __OSX_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_2_0);
+    API_AVAILABLE(macos(10.6), ios(2.0));
 extern const CFStringRef kSecAttrPort
-    __OSX_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_2_0);
+    API_AVAILABLE(macos(10.6), ios(2.0));
 extern const CFStringRef kSecAttrPath
-    __OSX_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_2_0);
+    API_AVAILABLE(macos(10.6), ios(2.0));
 extern const CFStringRef kSecAttrSubject
-    __OSX_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_2_0);
+    API_AVAILABLE(macos(10.6), ios(2.0));
 extern const CFStringRef kSecAttrIssuer
-    __OSX_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_2_0);
+    API_AVAILABLE(macos(10.6), ios(2.0));
 extern const CFStringRef kSecAttrSerialNumber
-    __OSX_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_2_0);
+    API_AVAILABLE(macos(10.6), ios(2.0));
 extern const CFStringRef kSecAttrSubjectKeyID
-    __OSX_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_2_0);
+    API_AVAILABLE(macos(10.6), ios(2.0));
 extern const CFStringRef kSecAttrPublicKeyHash
-    __OSX_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_2_0);
+    API_AVAILABLE(macos(10.6), ios(2.0));
 extern const CFStringRef kSecAttrCertificateType
-    __OSX_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_2_0);
+    API_AVAILABLE(macos(10.6), ios(2.0));
 extern const CFStringRef kSecAttrCertificateEncoding
-    __OSX_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_2_0);
+    API_AVAILABLE(macos(10.6), ios(2.0));
 extern const CFStringRef kSecAttrKeyClass
-    __OSX_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_2_0);
+    API_AVAILABLE(macos(10.6), ios(2.0));
 extern const CFStringRef kSecAttrApplicationLabel
-    __OSX_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_2_0);
+    API_AVAILABLE(macos(10.6), ios(2.0));
 extern const CFStringRef kSecAttrIsPermanent
-    __OSX_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_2_0);
+    API_AVAILABLE(macos(10.6), ios(2.0));
 extern const CFStringRef kSecAttrIsSensitive
-    __OSX_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_2_0);
+    API_AVAILABLE(macos(10.6), ios(2.0));
 extern const CFStringRef kSecAttrIsExtractable
-    __OSX_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_2_0);
+    API_AVAILABLE(macos(10.6), ios(2.0));
 extern const CFStringRef kSecAttrApplicationTag
-    __OSX_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_2_0);
+    API_AVAILABLE(macos(10.6), ios(2.0));
 extern const CFStringRef kSecAttrKeyType
-    __OSX_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_2_0);
+    API_AVAILABLE(macos(10.6), ios(2.0));
 extern const CFStringRef kSecAttrPRF
-    __OSX_AVAILABLE_STARTING(__MAC_10_7, __IPHONE_NA);
+    API_AVAILABLE(macos(10.7), ios(NA), bridgeos(NA));
 extern const CFStringRef kSecAttrSalt
-    __OSX_AVAILABLE_STARTING(__MAC_10_7, __IPHONE_NA);
+    API_AVAILABLE(macos(10.7), ios(NA), bridgeos(NA));
 extern const CFStringRef kSecAttrRounds
-    __OSX_AVAILABLE_STARTING(__MAC_10_7, __IPHONE_NA);
+    API_AVAILABLE(macos(10.7), ios(NA), bridgeos(NA));
 extern const CFStringRef kSecAttrKeySizeInBits
-    __OSX_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_2_0);
+    API_AVAILABLE(macos(10.6), ios(2.0));
 extern const CFStringRef kSecAttrEffectiveKeySize
-    __OSX_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_2_0);
+    API_AVAILABLE(macos(10.6), ios(2.0));
 extern const CFStringRef kSecAttrCanEncrypt
-    __OSX_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_2_0);
+    API_AVAILABLE(macos(10.6), ios(2.0));
 extern const CFStringRef kSecAttrCanDecrypt
-    __OSX_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_2_0);
+    API_AVAILABLE(macos(10.6), ios(2.0));
 extern const CFStringRef kSecAttrCanDerive
-    __OSX_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_2_0);
+    API_AVAILABLE(macos(10.6), ios(2.0));
 extern const CFStringRef kSecAttrCanSign
-    __OSX_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_2_0);
+    API_AVAILABLE(macos(10.6), ios(2.0));
 extern const CFStringRef kSecAttrCanVerify
-    __OSX_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_2_0);
+    API_AVAILABLE(macos(10.6), ios(2.0));
 extern const CFStringRef kSecAttrCanWrap
-    __OSX_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_2_0);
+    API_AVAILABLE(macos(10.6), ios(2.0));
 extern const CFStringRef kSecAttrCanUnwrap
-    __OSX_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_2_0);
+    API_AVAILABLE(macos(10.6), ios(2.0));
 extern const CFStringRef kSecAttrSyncViewHint
-    __OSX_AVAILABLE_STARTING(__MAC_10_11, __IPHONE_9_0);
+    API_AVAILABLE(macos(10.11), ios(9.0));
 extern const CFStringRef kSecAttrTokenID
-    __OSX_AVAILABLE_STARTING(__MAC_10_12, __IPHONE_9_0);
+    API_AVAILABLE(macos(10.12), ios(9.0));
 extern const CFStringRef kSecAttrPersistantReference
-    __OSX_AVAILABLE(10.13) __IOS_AVAILABLE(11.0) __TVOS_AVAILABLE(11.0) __WATCHOS_AVAILABLE(4.0);
+    API_AVAILABLE(macos(10.13), ios(11.0), tvos(11.0), watchos(4.0));
 extern const CFStringRef kSecAttrPersistentReference
-__OSX_AVAILABLE(10.13) __IOS_AVAILABLE(11.0) __TVOS_AVAILABLE(11.0) __WATCHOS_AVAILABLE(4.0);
+    API_AVAILABLE(macos(10.13), ios(11.0), tvos(11.0), watchos(4.0));
 
 /*!
     @enum kSecAttrAccessible Value Constants
@@ -604,19 +604,19 @@
         restored to a new device, these items will be missing.
 */
 extern const CFStringRef kSecAttrAccessibleWhenUnlocked
-    __OSX_AVAILABLE_STARTING(__MAC_10_9, __IPHONE_4_0);
+    API_AVAILABLE(macos(10.9), ios(4.0));
 extern const CFStringRef kSecAttrAccessibleAfterFirstUnlock
-    __OSX_AVAILABLE_STARTING(__MAC_10_9, __IPHONE_4_0);
+    API_AVAILABLE(macos(10.9), ios(4.0));
 extern const CFStringRef kSecAttrAccessibleAlways
-    __OSX_AVAILABLE_STARTING(__MAC_10_9, __IPHONE_4_0);
+    API_AVAILABLE(macos(10.9), ios(4.0));
 extern const CFStringRef kSecAttrAccessibleWhenPasscodeSetThisDeviceOnly
-    __OSX_AVAILABLE_STARTING(__MAC_10_10, __IPHONE_8_0);
+    API_AVAILABLE(macos(10.10), ios(8.0));
 extern const CFStringRef kSecAttrAccessibleWhenUnlockedThisDeviceOnly
-    __OSX_AVAILABLE_STARTING(__MAC_10_9, __IPHONE_4_0);
+    API_AVAILABLE(macos(10.9), ios(4.0));
 extern const CFStringRef kSecAttrAccessibleAfterFirstUnlockThisDeviceOnly
-    __OSX_AVAILABLE_STARTING(__MAC_10_9, __IPHONE_4_0);
+    API_AVAILABLE(macos(10.9), ios(4.0));
 extern const CFStringRef kSecAttrAccessibleAlwaysThisDeviceOnly
-    __OSX_AVAILABLE_STARTING(__MAC_10_9, __IPHONE_4_0);
+    API_AVAILABLE(macos(10.9), ios(4.0));
 
 /*!
     @enum kSecAttrProtocol Value Constants
@@ -656,67 +656,67 @@
     @constant kSecAttrProtocolPOP3S.
 */
 extern const CFStringRef kSecAttrProtocolFTP
-    __OSX_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_2_0);
+    API_AVAILABLE(macos(10.6), ios(2.0));
 extern const CFStringRef kSecAttrProtocolFTPAccount
-    __OSX_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_2_0);
+    API_AVAILABLE(macos(10.6), ios(2.0));
 extern const CFStringRef kSecAttrProtocolHTTP
-    __OSX_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_2_0);
+    API_AVAILABLE(macos(10.6), ios(2.0));
 extern const CFStringRef kSecAttrProtocolIRC
-    __OSX_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_2_0);
+    API_AVAILABLE(macos(10.6), ios(2.0));
 extern const CFStringRef kSecAttrProtocolNNTP
-    __OSX_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_2_0);
+    API_AVAILABLE(macos(10.6), ios(2.0));
 extern const CFStringRef kSecAttrProtocolPOP3
-    __OSX_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_2_0);
+    API_AVAILABLE(macos(10.6), ios(2.0));
 extern const CFStringRef kSecAttrProtocolSMTP
-    __OSX_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_2_0);
+    API_AVAILABLE(macos(10.6), ios(2.0));
 extern const CFStringRef kSecAttrProtocolSOCKS
-    __OSX_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_2_0);
+    API_AVAILABLE(macos(10.6), ios(2.0));
 extern const CFStringRef kSecAttrProtocolIMAP
-    __OSX_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_2_0);
+    API_AVAILABLE(macos(10.6), ios(2.0));
 extern const CFStringRef kSecAttrProtocolLDAP
-    __OSX_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_2_0);
+    API_AVAILABLE(macos(10.6), ios(2.0));
 extern const CFStringRef kSecAttrProtocolAppleTalk
-    __OSX_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_2_0);
+    API_AVAILABLE(macos(10.6), ios(2.0));
 extern const CFStringRef kSecAttrProtocolAFP
-    __OSX_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_2_0);
+    API_AVAILABLE(macos(10.6), ios(2.0));
 extern const CFStringRef kSecAttrProtocolTelnet
-    __OSX_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_2_0);
+    API_AVAILABLE(macos(10.6), ios(2.0));
 extern const CFStringRef kSecAttrProtocolSSH
-    __OSX_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_2_0);
+    API_AVAILABLE(macos(10.6), ios(2.0));
 extern const CFStringRef kSecAttrProtocolFTPS
-    __OSX_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_2_0);
+    API_AVAILABLE(macos(10.6), ios(2.0));
 extern const CFStringRef kSecAttrProtocolHTTPS
-    __OSX_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_2_0);
+    API_AVAILABLE(macos(10.6), ios(2.0));
 extern const CFStringRef kSecAttrProtocolHTTPProxy
-    __OSX_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_2_0);
+    API_AVAILABLE(macos(10.6), ios(2.0));
 extern const CFStringRef kSecAttrProtocolHTTPSProxy
-    __OSX_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_2_0);
+    API_AVAILABLE(macos(10.6), ios(2.0));
 extern const CFStringRef kSecAttrProtocolFTPProxy
-    __OSX_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_2_0);
+    API_AVAILABLE(macos(10.6), ios(2.0));
 extern const CFStringRef kSecAttrProtocolSMB
-    __OSX_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_2_0);
+    API_AVAILABLE(macos(10.6), ios(2.0));
 extern const CFStringRef kSecAttrProtocolRTSP
-    __OSX_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_2_0);
+    API_AVAILABLE(macos(10.6), ios(2.0));
 extern const CFStringRef kSecAttrProtocolRTSPProxy
-    __OSX_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_2_0);
+    API_AVAILABLE(macos(10.6), ios(2.0));
 extern const CFStringRef kSecAttrProtocolDAAP
-    __OSX_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_2_0);
+    API_AVAILABLE(macos(10.6), ios(2.0));
 extern const CFStringRef kSecAttrProtocolEPPC
-    __OSX_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_2_0);
+    API_AVAILABLE(macos(10.6), ios(2.0));
 extern const CFStringRef kSecAttrProtocolIPP
-    __OSX_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_2_0);
+    API_AVAILABLE(macos(10.6), ios(2.0));
 extern const CFStringRef kSecAttrProtocolNNTPS
-    __OSX_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_2_0);
+    API_AVAILABLE(macos(10.6), ios(2.0));
 extern const CFStringRef kSecAttrProtocolLDAPS
-    __OSX_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_2_0);
+    API_AVAILABLE(macos(10.6), ios(2.0));
 extern const CFStringRef kSecAttrProtocolTelnetS
-    __OSX_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_2_0);
+    API_AVAILABLE(macos(10.6), ios(2.0));
 extern const CFStringRef kSecAttrProtocolIMAPS
-    __OSX_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_2_0);
+    API_AVAILABLE(macos(10.6), ios(2.0));
 extern const CFStringRef kSecAttrProtocolIRCS
-    __OSX_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_2_0);
+    API_AVAILABLE(macos(10.6), ios(2.0));
 extern const CFStringRef kSecAttrProtocolPOP3S
-    __OSX_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_2_0);
+    API_AVAILABLE(macos(10.6), ios(2.0));
 
 /*!
     @enum kSecAttrAuthenticationType Value Constants
@@ -733,21 +733,21 @@
     @constant kSecAttrAuthenticationTypeDefault.
 */
 extern const CFStringRef kSecAttrAuthenticationTypeNTLM
-    __OSX_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_2_0);
+    API_AVAILABLE(macos(10.6), ios(2.0));
 extern const CFStringRef kSecAttrAuthenticationTypeMSN
-    __OSX_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_2_0);
+    API_AVAILABLE(macos(10.6), ios(2.0));
 extern const CFStringRef kSecAttrAuthenticationTypeDPA
-    __OSX_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_2_0);
+    API_AVAILABLE(macos(10.6), ios(2.0));
 extern const CFStringRef kSecAttrAuthenticationTypeRPA
-    __OSX_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_2_0);
+    API_AVAILABLE(macos(10.6), ios(2.0));
 extern const CFStringRef kSecAttrAuthenticationTypeHTTPBasic
-    __OSX_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_2_0);
+    API_AVAILABLE(macos(10.6), ios(2.0));
 extern const CFStringRef kSecAttrAuthenticationTypeHTTPDigest
-    __OSX_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_2_0);
+    API_AVAILABLE(macos(10.6), ios(2.0));
 extern const CFStringRef kSecAttrAuthenticationTypeHTMLForm
-    __OSX_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_2_0);
+    API_AVAILABLE(macos(10.6), ios(2.0));
 extern const CFStringRef kSecAttrAuthenticationTypeDefault
-    __OSX_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_2_0);
+    API_AVAILABLE(macos(10.6), ios(2.0));
 
 /*!
     @enum kSecAttrKeyClass Value Constants
@@ -759,11 +759,11 @@
     @constant kSecAttrKeyClassSymmetric.
 */
 extern const CFStringRef kSecAttrKeyClassPublic
-    __OSX_AVAILABLE_STARTING(__MAC_10_7, __IPHONE_2_0);
+    API_AVAILABLE(macos(10.7), ios(2.0));
 extern const CFStringRef kSecAttrKeyClassPrivate
-    __OSX_AVAILABLE_STARTING(__MAC_10_7, __IPHONE_2_0);
+    API_AVAILABLE(macos(10.7), ios(2.0));
 extern const CFStringRef kSecAttrKeyClassSymmetric
-    __OSX_AVAILABLE_STARTING(__MAC_10_7, __IPHONE_2_0);
+    API_AVAILABLE(macos(10.7), ios(2.0));
 
 /*!
     @enum kSecAttrKeyType Value Constants
@@ -781,27 +781,27 @@
     @constant kSecAttrKeyTypeECDSA (deprecated; use kSecAttrKeyTypeEC instead.) (OSX only)
 */
 extern const CFStringRef kSecAttrKeyTypeRSA
-    __OSX_AVAILABLE_STARTING(__MAC_10_7, __IPHONE_2_0);
+    API_AVAILABLE(macos(10.7), ios(2.0));
 extern const CFStringRef kSecAttrKeyTypeDSA
-    __OSX_AVAILABLE_STARTING(__MAC_10_7, __IPHONE_NA);
+    API_AVAILABLE(macos(10.7), ios(NA), bridgeos(NA));
 extern const CFStringRef kSecAttrKeyTypeAES
-    __OSX_AVAILABLE_STARTING(__MAC_10_7, __IPHONE_NA);
+    API_AVAILABLE(macos(10.7), ios(NA), bridgeos(NA));
 extern const CFStringRef kSecAttrKeyTypeDES
-    __OSX_AVAILABLE_STARTING(__MAC_10_7, __IPHONE_NA);
+    API_AVAILABLE(macos(10.7), ios(NA), bridgeos(NA));
 extern const CFStringRef kSecAttrKeyType3DES
-    __OSX_AVAILABLE_STARTING(__MAC_10_7, __IPHONE_NA);
+    API_AVAILABLE(macos(10.7), ios(NA), bridgeos(NA));
 extern const CFStringRef kSecAttrKeyTypeRC4
-    __OSX_AVAILABLE_STARTING(__MAC_10_7, __IPHONE_NA);
+    API_AVAILABLE(macos(10.7), ios(NA), bridgeos(NA));
 extern const CFStringRef kSecAttrKeyTypeRC2
-    __OSX_AVAILABLE_STARTING(__MAC_10_7, __IPHONE_NA);
+    API_AVAILABLE(macos(10.7), ios(NA), bridgeos(NA));
 extern const CFStringRef kSecAttrKeyTypeCAST
-    __OSX_AVAILABLE_STARTING(__MAC_10_7, __IPHONE_NA);
+    API_AVAILABLE(macos(10.7), ios(NA), bridgeos(NA));
 extern const CFStringRef kSecAttrKeyTypeECDSA
-    __OSX_AVAILABLE_STARTING(__MAC_10_7, __IPHONE_NA);
+    API_AVAILABLE(macos(10.7), ios(NA), bridgeos(NA));
 extern const CFStringRef kSecAttrKeyTypeEC
-    __OSX_AVAILABLE_STARTING(__MAC_10_9, __IPHONE_4_0);
+    API_AVAILABLE(macos(10.9), ios(4.0));
 extern const CFStringRef kSecAttrKeyTypeECSECPrimeRandom
-    __OSX_AVAILABLE_STARTING(__MAC_10_12, __IPHONE_10_0);
+    API_AVAILABLE(macos(10.12), ios(10.0));
 
 /*
      @enum kSecAttrPRF Value Constants
@@ -814,15 +814,15 @@
      @constant kSecAttrPRFHmacAlgSHA512
 */
 extern const CFStringRef kSecAttrPRFHmacAlgSHA1
-    __OSX_AVAILABLE_STARTING(__MAC_10_7, __IPHONE_NA);
+    API_AVAILABLE(macos(10.7), ios(NA), bridgeos(NA));
 extern const CFStringRef kSecAttrPRFHmacAlgSHA224
-    __OSX_AVAILABLE_STARTING(__MAC_10_7, __IPHONE_NA);
+    API_AVAILABLE(macos(10.7), ios(NA), bridgeos(NA));
 extern const CFStringRef kSecAttrPRFHmacAlgSHA256
-    __OSX_AVAILABLE_STARTING(__MAC_10_7, __IPHONE_NA);
+    API_AVAILABLE(macos(10.7), ios(NA), bridgeos(NA));
 extern const CFStringRef kSecAttrPRFHmacAlgSHA384
-    __OSX_AVAILABLE_STARTING(__MAC_10_7, __IPHONE_NA);
+    API_AVAILABLE(macos(10.7), ios(NA), bridgeos(NA));
 extern const CFStringRef kSecAttrPRFHmacAlgSHA512
-      __OSX_AVAILABLE_STARTING(__MAC_10_7, __IPHONE_NA);
+      API_AVAILABLE(macos(10.7), ios(NA), bridgeos(NA));
 
 
 /*!
@@ -890,39 +890,39 @@
         key.
 */
 extern const CFStringRef kSecMatchPolicy
-    __OSX_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_2_0);
+    API_AVAILABLE(macos(10.6), ios(2.0));
 extern const CFStringRef kSecMatchItemList
-    __OSX_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_2_0);
+    API_AVAILABLE(macos(10.6), ios(2.0));
 extern const CFStringRef kSecMatchSearchList
-    __OSX_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_2_0);
+    API_AVAILABLE(macos(10.6), ios(2.0));
 extern const CFStringRef kSecMatchIssuers
-    __OSX_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_2_0);
+    API_AVAILABLE(macos(10.6), ios(2.0));
 extern const CFStringRef kSecMatchEmailAddressIfPresent
-    __OSX_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_2_0);
+    API_AVAILABLE(macos(10.6), ios(2.0));
 extern const CFStringRef kSecMatchSubjectContains
-    __OSX_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_2_0);
+    API_AVAILABLE(macos(10.6), ios(2.0));
 extern const CFStringRef kSecMatchSubjectStartsWith
-    __OSX_AVAILABLE_STARTING(__MAC_10_7, __IPHONE_NA);
+    API_AVAILABLE(macos(10.7), ios(NA), bridgeos(NA));
 extern const CFStringRef kSecMatchSubjectEndsWith
-    __OSX_AVAILABLE_STARTING(__MAC_10_7, __IPHONE_NA);
+    API_AVAILABLE(macos(10.7), ios(NA), bridgeos(NA));
 extern const CFStringRef kSecMatchSubjectWholeString
-    __OSX_AVAILABLE_STARTING(__MAC_10_7, __IPHONE_NA);
+    API_AVAILABLE(macos(10.7), ios(NA), bridgeos(NA));
 extern const CFStringRef kSecMatchCaseInsensitive
-    __OSX_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_2_0);
+    API_AVAILABLE(macos(10.6), ios(2.0));
 extern const CFStringRef kSecMatchDiacriticInsensitive
-    __OSX_AVAILABLE_STARTING(__MAC_10_7, __IPHONE_NA);
+    API_AVAILABLE(macos(10.7), ios(NA), bridgeos(NA));
 extern const CFStringRef kSecMatchWidthInsensitive
-    __OSX_AVAILABLE_STARTING(__MAC_10_7, __IPHONE_NA);
+    API_AVAILABLE(macos(10.7), ios(NA), bridgeos(NA));
 extern const CFStringRef kSecMatchTrustedOnly
-    __OSX_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_2_0);
+    API_AVAILABLE(macos(10.6), ios(2.0));
 extern const CFStringRef kSecMatchValidOnDate
-    __OSX_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_2_0);
+    API_AVAILABLE(macos(10.6), ios(2.0));
 extern const CFStringRef kSecMatchLimit
-    __OSX_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_2_0);
+    API_AVAILABLE(macos(10.6), ios(2.0));
 extern const CFStringRef kSecMatchLimitOne
-    __OSX_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_2_0);
+    API_AVAILABLE(macos(10.6), ios(2.0));
 extern const CFStringRef kSecMatchLimitAll
-    __OSX_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_2_0);
+    API_AVAILABLE(macos(10.6), ios(2.0));
 
 
 /*!
@@ -952,13 +952,13 @@
         persistent reference to an item (CFDataRef) should be returned.
 */
 extern const CFStringRef kSecReturnData
-    __OSX_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_2_0);
+    API_AVAILABLE(macos(10.6), ios(2.0));
 extern const CFStringRef kSecReturnAttributes
-    __OSX_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_2_0);
+    API_AVAILABLE(macos(10.6), ios(2.0));
 extern const CFStringRef kSecReturnRef
-    __OSX_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_2_0);
+    API_AVAILABLE(macos(10.6), ios(2.0));
 extern const CFStringRef kSecReturnPersistentRef
-    __OSX_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_2_0);
+    API_AVAILABLE(macos(10.6), ios(2.0));
 
 
 /*!
@@ -979,11 +979,11 @@
         even a different application) to retrieve the item referenced by it.
 */
 extern const CFStringRef kSecValueData
-    __OSX_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_2_0);
+    API_AVAILABLE(macos(10.6), ios(2.0));
 extern const CFStringRef kSecValueRef
-    __OSX_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_2_0);
+    API_AVAILABLE(macos(10.6), ios(2.0));
 extern const CFStringRef kSecValuePersistentRef
-    __OSX_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_2_0);
+    API_AVAILABLE(macos(10.6), ios(2.0));
 
 
 /*!
@@ -1021,17 +1021,17 @@
           keychain operations.
 */
 extern const CFStringRef kSecUseItemList
-    __OSX_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_2_0);
+    API_AVAILABLE(macos(10.6), ios(2.0));
 extern const CFStringRef kSecUseKeychain
-    __OSX_AVAILABLE_STARTING(__MAC_10_7, __IPHONE_NA);
+    API_AVAILABLE(macos(10.7), ios(NA), bridgeos(NA));
 extern const CFStringRef kSecUseOperationPrompt
-    __OSX_AVAILABLE_STARTING(__MAC_10_10, __IPHONE_8_0);
+    API_AVAILABLE(macos(10.10), ios(8.0));
 extern const CFStringRef kSecUseNoAuthenticationUI
-    __OSX_AVAILABLE_BUT_DEPRECATED_MSG(__MAC_10_10, __MAC_10_11, __IPHONE_8_0, __IPHONE_9_0, "Use a kSecUseAuthenticationUI instead.");
+    API_DEPRECATED("Use kSecUseAuthenticationUI instead.", macos(10.10, 10.11), ios(8.0, 9.0));
 extern const CFStringRef kSecUseAuthenticationUI
-    __OSX_AVAILABLE_STARTING(__MAC_10_11, __IPHONE_9_0);
+    API_AVAILABLE(macos(10.11), ios(9.0));
 extern const CFStringRef kSecUseAuthenticationContext
-    __OSX_AVAILABLE_STARTING(__MAC_10_11, __IPHONE_9_0);
+    API_AVAILABLE(macos(10.11), ios(9.0));
 
 /*!
     @enum kSecUseAuthenticationUI Value Constants
@@ -1049,11 +1049,11 @@
         only with SecItemCopyMatching.
 */
 extern const CFStringRef kSecUseAuthenticationUIAllow
-    __OSX_AVAILABLE_STARTING(__MAC_10_11, __IPHONE_9_0);
+    API_AVAILABLE(macos(10.11), ios(9.0));
 extern const CFStringRef kSecUseAuthenticationUIFail
-    __OSX_AVAILABLE_STARTING(__MAC_10_11, __IPHONE_9_0);
+    API_AVAILABLE(macos(10.11), ios(9.0));
 extern const CFStringRef kSecUseAuthenticationUISkip
-    __OSX_AVAILABLE_STARTING(__MAC_10_11, __IPHONE_9_0);
+    API_AVAILABLE(macos(10.11), ios(9.0));
 
 /*!
      @enum kSecAttrTokenID Value Constants
@@ -1069,7 +1069,7 @@
          possible to import pregenerated keys to kSecAttrTokenIDSecureEnclave token.
 */
 extern const CFStringRef kSecAttrTokenIDSecureEnclave
-    __OSX_AVAILABLE_STARTING(__MAC_10_12, __IPHONE_9_0);
+    API_AVAILABLE(macos(10.12), ios(9.0));
 
 /*!
      @enum kSecAttrAccessGroup Value Constants
@@ -1082,7 +1082,7 @@
          be able to access items from external tokens.
 */
 extern const CFStringRef kSecAttrAccessGroupToken
-    __OSX_AVAILABLE_STARTING(__MAC_10_12, __IPHONE_10_0);
+    API_AVAILABLE(macos(10.12), ios(10.0));
 
 /*!
     @function SecItemCopyMatching
@@ -1147,7 +1147,7 @@
     of the same type.
 */
 OSStatus SecItemCopyMatching(CFDictionaryRef query, CFTypeRef * __nullable CF_RETURNS_RETAINED result)
-    __OSX_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_2_0);
+    API_AVAILABLE(macos(10.6), ios(2.0));
 
 /*!
     @function SecItemAdd
@@ -1188,7 +1188,7 @@
         On OSX, the added item is returned.
 */
 OSStatus SecItemAdd(CFDictionaryRef attributes, CFTypeRef * __nullable CF_RETURNS_RETAINED result)
-    __OSX_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_2_0);
+    API_AVAILABLE(macos(10.6), ios(2.0));
 
 /*!
     @function SecItemUpdate
@@ -1207,7 +1207,7 @@
         pairs to the query dictionary.
 */
 OSStatus SecItemUpdate(CFDictionaryRef query, CFDictionaryRef attributesToUpdate)
-    __OSX_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_2_0);
+    API_AVAILABLE(macos(10.6), ios(2.0));
 
 /*!
     @function SecItemDelete
@@ -1238,7 +1238,7 @@
         undefined.
 */
 OSStatus SecItemDelete(CFDictionaryRef query)
-    __OSX_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_2_0);
+    API_AVAILABLE(macos(10.6), ios(2.0));
 
 CF_IMPLICIT_BRIDGING_DISABLED
 CF_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode92.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Security.framework/Headers/SecPolicy.h /Applications/Xcode93-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Security.framework/Headers/SecPolicy.h
--- /Applications/Xcode92.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Security.framework/Headers/SecPolicy.h	2017-08-10 01:12:06.000000000 -0400
+++ /Applications/Xcode93-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Security.framework/Headers/SecPolicy.h	2018-01-13 02:44:51.000000000 -0500
@@ -68,7 +68,7 @@
     __OSX_AVAILABLE_STARTING(__MAC_10_7, __IPHONE_7_0);
 extern const CFStringRef kSecPolicyAppleIPsec
     __OSX_AVAILABLE_STARTING(__MAC_10_7, __IPHONE_7_0);
-#if TARGET_OS_MAC && !TARGET_OS_IPHONE
+#if TARGET_OS_OSX
 extern const CFStringRef kSecPolicyAppleiChat
     __OSX_AVAILABLE_BUT_DEPRECATED(__MAC_10_7, __MAC_10_9, __IPHONE_NA, __IPHONE_NA);
 #endif
diff -ruN /Applications/Xcode92.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Security.framework/Headers/SecureTransport.h /Applications/Xcode93-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Security.framework/Headers/SecureTransport.h
--- /Applications/Xcode92.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Security.framework/Headers/SecureTransport.h	2017-08-10 01:46:25.000000000 -0400
+++ /Applications/Xcode93-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Security.framework/Headers/SecureTransport.h	2018-01-18 00:52:10.000000000 -0500
@@ -290,6 +290,26 @@
 
     /* non-fatal result codes */
     errSSLClientHelloReceived   = -9851,    /* SNI */
+
+    /* fatal errors resulting from transport or networking errors */
+    errSSLTransportReset        = -9852,    /* transport (socket) shutdown, e.g., TCP RST or FIN. */
+    errSSLNetworkTimeout        = -9853,    /* network timeout triggered */
+
+    /* fatal errors resulting from software misconfiguration */
+    errSSLConfigurationFailed   = -9854,    /* TLS configuration failed */
+
+    /* additional errors */
+    errSSLUnsupportedExtension  = -9855,    /* unsupported TLS extension */
+    errSSLUnexpectedMessage     = -9856,    /* peer rejected unexpected message */
+    errSSLDecompressFail        = -9857,    /* decompression failed */
+    errSSLHandshakeFail         = -9858,    /* handshake failed */
+    errSSLDecodeError           = -9859,    /* decode failed */
+    errSSLInappropriateFallback = -9860,    /* inappropriate fallback */
+    errSSLMissingExtension      = -9861,    /* missing extension */
+    errSSLBadCertificateStatusResponse = -9862, /* bad OCSP response */
+    errSSLCertificateRequired   = -9863,    /* certificate required */
+    errSSLUnknownPSKIdentity    = -9864,    /* unknown PSK identity */
+    errSSLUnrecognizedName      = -9865,    /* unknown or unrecognized name */
 };
 
 /* DEPRECATED aliases for errSSLPeerAuthCompleted */
diff -ruN /Applications/Xcode92.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Security.framework/Headers/cssmapple.h /Applications/Xcode93-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Security.framework/Headers/cssmapple.h
--- /Applications/Xcode92.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Security.framework/Headers/cssmapple.h	2017-08-15 22:27:45.000000000 -0400
+++ /Applications/Xcode93-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Security.framework/Headers/cssmapple.h	2018-01-18 00:52:10.000000000 -0500
@@ -291,77 +291,76 @@
 };
 
 enum {
-	CSSMERR_CSSM_NO_USER_INTERACTION = CSSM_CSSM_BASE_ERROR + CSSM_ERRCODE_NO_USER_INTERACTION,
-	CSSMERR_AC_NO_USER_INTERACTION = CSSM_AC_BASE_ERROR + CSSM_ERRCODE_NO_USER_INTERACTION,
-	CSSMERR_CSP_NO_USER_INTERACTION = CSSM_CSP_BASE_ERROR + CSSM_ERRCODE_NO_USER_INTERACTION,
-	CSSMERR_CL_NO_USER_INTERACTION = CSSM_CL_BASE_ERROR + CSSM_ERRCODE_NO_USER_INTERACTION,
-	CSSMERR_DL_NO_USER_INTERACTION = CSSM_DL_BASE_ERROR + CSSM_ERRCODE_NO_USER_INTERACTION,
-	CSSMERR_TP_NO_USER_INTERACTION = CSSM_TP_BASE_ERROR + CSSM_ERRCODE_NO_USER_INTERACTION,
-
-	CSSMERR_CSSM_USER_CANCELED = CSSM_CSSM_BASE_ERROR + CSSM_ERRCODE_USER_CANCELED,
-	CSSMERR_AC_USER_CANCELED = CSSM_AC_BASE_ERROR + CSSM_ERRCODE_USER_CANCELED,
-	CSSMERR_CSP_USER_CANCELED = CSSM_CSP_BASE_ERROR + CSSM_ERRCODE_USER_CANCELED,
-	CSSMERR_CL_USER_CANCELED = CSSM_CL_BASE_ERROR + CSSM_ERRCODE_USER_CANCELED,
-	CSSMERR_DL_USER_CANCELED = CSSM_DL_BASE_ERROR + CSSM_ERRCODE_USER_CANCELED,
-	CSSMERR_TP_USER_CANCELED = CSSM_TP_BASE_ERROR + CSSM_ERRCODE_USER_CANCELED,
-
-	CSSMERR_CSSM_SERVICE_NOT_AVAILABLE = CSSM_CSSM_BASE_ERROR + CSSM_ERRCODE_SERVICE_NOT_AVAILABLE,
-	CSSMERR_AC_SERVICE_NOT_AVAILABLE = CSSM_AC_BASE_ERROR + CSSM_ERRCODE_SERVICE_NOT_AVAILABLE,
-	CSSMERR_CSP_SERVICE_NOT_AVAILABLE = CSSM_CSP_BASE_ERROR + CSSM_ERRCODE_SERVICE_NOT_AVAILABLE,
-	CSSMERR_CL_SERVICE_NOT_AVAILABLE = CSSM_CL_BASE_ERROR + CSSM_ERRCODE_SERVICE_NOT_AVAILABLE,
-	CSSMERR_DL_SERVICE_NOT_AVAILABLE = CSSM_DL_BASE_ERROR + CSSM_ERRCODE_SERVICE_NOT_AVAILABLE,
-	CSSMERR_TP_SERVICE_NOT_AVAILABLE = CSSM_TP_BASE_ERROR + CSSM_ERRCODE_SERVICE_NOT_AVAILABLE,
-
-	CSSMERR_CSSM_INSUFFICIENT_CLIENT_IDENTIFICATION = CSSM_CSSM_BASE_ERROR + CSSM_ERRCODE_INSUFFICIENT_CLIENT_IDENTIFICATION,
-	CSSMERR_AC_INSUFFICIENT_CLIENT_IDENTIFICATION = CSSM_AC_BASE_ERROR + CSSM_ERRCODE_INSUFFICIENT_CLIENT_IDENTIFICATION,
-	CSSMERR_CSP_INSUFFICIENT_CLIENT_IDENTIFICATION = CSSM_CSP_BASE_ERROR + CSSM_ERRCODE_INSUFFICIENT_CLIENT_IDENTIFICATION,
-	CSSMERR_CL_INSUFFICIENT_CLIENT_IDENTIFICATION = CSSM_CL_BASE_ERROR + CSSM_ERRCODE_INSUFFICIENT_CLIENT_IDENTIFICATION,
-	CSSMERR_DL_INSUFFICIENT_CLIENT_IDENTIFICATION = CSSM_DL_BASE_ERROR + CSSM_ERRCODE_INSUFFICIENT_CLIENT_IDENTIFICATION,
-	CSSMERR_TP_INSUFFICIENT_CLIENT_IDENTIFICATION = CSSM_TP_BASE_ERROR + CSSM_ERRCODE_INSUFFICIENT_CLIENT_IDENTIFICATION,
-
-	CSSMERR_CSSM_DEVICE_RESET = CSSM_CSSM_BASE_ERROR + CSSM_ERRCODE_DEVICE_RESET,
-	CSSMERR_AC_DEVICE_RESET = CSSM_AC_BASE_ERROR + CSSM_ERRCODE_DEVICE_RESET,
-	CSSMERR_CSP_DEVICE_RESET = CSSM_CSP_BASE_ERROR + CSSM_ERRCODE_DEVICE_RESET,
-	CSSMERR_CL_DEVICE_RESET = CSSM_CL_BASE_ERROR + CSSM_ERRCODE_DEVICE_RESET,
-	CSSMERR_DL_DEVICE_RESET = CSSM_DL_BASE_ERROR + CSSM_ERRCODE_DEVICE_RESET,
-	CSSMERR_TP_DEVICE_RESET = CSSM_TP_BASE_ERROR + CSSM_ERRCODE_DEVICE_RESET,
-
-	CSSMERR_CSSM_DEVICE_FAILED = CSSM_CSSM_BASE_ERROR + CSSM_ERRCODE_DEVICE_FAILED,
-	CSSMERR_AC_DEVICE_FAILED = CSSM_AC_BASE_ERROR + CSSM_ERRCODE_DEVICE_FAILED,
-	CSSMERR_CSP_DEVICE_FAILED = CSSM_CSP_BASE_ERROR + CSSM_ERRCODE_DEVICE_FAILED,
-	CSSMERR_CL_DEVICE_FAILED = CSSM_CL_BASE_ERROR + CSSM_ERRCODE_DEVICE_FAILED,
-	CSSMERR_DL_DEVICE_FAILED = CSSM_DL_BASE_ERROR + CSSM_ERRCODE_DEVICE_FAILED,
-	CSSMERR_TP_DEVICE_FAILED = CSSM_TP_BASE_ERROR + CSSM_ERRCODE_DEVICE_FAILED,
-
-	CSSMERR_CSSM_IN_DARK_WAKE = CSSM_CSSM_BASE_ERROR + CSSM_ERRCODE_IN_DARK_WAKE,
-	CSSMERR_AC_IN_DARK_WAKE = CSSM_AC_BASE_ERROR + CSSM_ERRCODE_IN_DARK_WAKE,
-	CSSMERR_CSP_IN_DARK_WAKE = CSSM_CSP_BASE_ERROR + CSSM_ERRCODE_IN_DARK_WAKE,
-	CSSMERR_CL_IN_DARK_WAKE = CSSM_CL_BASE_ERROR + CSSM_ERRCODE_IN_DARK_WAKE,
-	CSSMERR_DL_IN_DARK_WAKE = CSSM_DL_BASE_ERROR + CSSM_ERRCODE_IN_DARK_WAKE,
-	CSSMERR_TP_IN_DARK_WAKE = CSSM_TP_BASE_ERROR + CSSM_ERRCODE_IN_DARK_WAKE
+	CSSMERR_CSSM_NO_USER_INTERACTION =  -2147417888,
+	CSSMERR_AC_NO_USER_INTERACTION =    -2147405600,
+	CSSMERR_CSP_NO_USER_INTERACTION =   -2147415840,
+	CSSMERR_CL_NO_USER_INTERACTION =    -2147411744,
+	CSSMERR_DL_NO_USER_INTERACTION =    -2147413792,
+	CSSMERR_TP_NO_USER_INTERACTION =    -2147409696,
+
+	CSSMERR_CSSM_USER_CANCELED =        -2147417887,
+	CSSMERR_AC_USER_CANCELED =          -2147405599,
+	CSSMERR_CSP_USER_CANCELED =         -2147415839,
+	CSSMERR_CL_USER_CANCELED =          -2147411743,
+	CSSMERR_DL_USER_CANCELED =          -2147413791,
+	CSSMERR_TP_USER_CANCELED =          -2147409695,
+
+	CSSMERR_CSSM_SERVICE_NOT_AVAILABLE =    -2147417886,
+	CSSMERR_AC_SERVICE_NOT_AVAILABLE =      -2147405598,
+	CSSMERR_CSP_SERVICE_NOT_AVAILABLE =     -2147415838,
+	CSSMERR_CL_SERVICE_NOT_AVAILABLE =      -2147411742,
+	CSSMERR_DL_SERVICE_NOT_AVAILABLE =      -2147413790,
+	CSSMERR_TP_SERVICE_NOT_AVAILABLE =      -2147409694,
+
+	CSSMERR_CSSM_INSUFFICIENT_CLIENT_IDENTIFICATION =   -2147417885,
+	CSSMERR_AC_INSUFFICIENT_CLIENT_IDENTIFICATION =     -2147405597,
+	CSSMERR_CSP_INSUFFICIENT_CLIENT_IDENTIFICATION =    -2147415837,
+	CSSMERR_CL_INSUFFICIENT_CLIENT_IDENTIFICATION =     -2147411741,
+	CSSMERR_DL_INSUFFICIENT_CLIENT_IDENTIFICATION =     -2147413789,
+	CSSMERR_TP_INSUFFICIENT_CLIENT_IDENTIFICATION =     -2147409693,
+
+	CSSMERR_CSSM_DEVICE_RESET =     -2147417884,
+	CSSMERR_AC_DEVICE_RESET =       -2147405596,
+	CSSMERR_CSP_DEVICE_RESET =      -2147415836,
+	CSSMERR_CL_DEVICE_RESET =       -2147411740,
+	CSSMERR_DL_DEVICE_RESET =       -2147413788,
+	CSSMERR_TP_DEVICE_RESET =       -2147409692,
+
+	CSSMERR_CSSM_DEVICE_FAILED =    -2147417883,
+	CSSMERR_AC_DEVICE_FAILED =      -2147405595,
+	CSSMERR_CSP_DEVICE_FAILED =     -2147415835,
+	CSSMERR_CL_DEVICE_FAILED =      -2147411739,
+	CSSMERR_DL_DEVICE_FAILED =      -2147413787,
+	CSSMERR_TP_DEVICE_FAILED =      -2147409691,
+
+	CSSMERR_CSSM_IN_DARK_WAKE =     -2147417882,
+	CSSMERR_AC_IN_DARK_WAKE =       -2147405594,
+	CSSMERR_CSP_IN_DARK_WAKE =      -2147415834,
+	CSSMERR_CL_IN_DARK_WAKE =       -2147411738,
+	CSSMERR_DL_IN_DARK_WAKE =       -2147413786,
+	CSSMERR_TP_IN_DARK_WAKE =       -2147409690,
 };
 
 /* AppleCSPDL, AppleCSP private error codes. */
 enum {
-	CSSMERR_CSP_APPLE_ADD_APPLICATION_ACL_SUBJECT = CSSM_CSP_PRIVATE_ERROR + 0,
-	/*
-	 * An attempt was made to use a public key which is incomplete due to
-	 * the lack of algorithm-specific parameters.
-	 */
-	CSSMERR_CSP_APPLE_PUBLIC_KEY_INCOMPLETE = CSSM_CSP_PRIVATE_ERROR + 1,
+	CSSMERR_CSP_APPLE_ADD_APPLICATION_ACL_SUBJECT = -2147415040,
+	/* An attempt was made to use a public key which is incomplete due to
+       the lack of algorithm-specific parameters. */
+	CSSMERR_CSP_APPLE_PUBLIC_KEY_INCOMPLETE = -2147415039,
 
 	/* a code signature match failed */
-	CSSMERR_CSP_APPLE_SIGNATURE_MISMATCH = CSSM_CSP_PRIVATE_ERROR + 2,
+	CSSMERR_CSP_APPLE_SIGNATURE_MISMATCH = -2147415038,
 
-	/* Key StartDate/EndDate invalid */
-	CSSMERR_CSP_APPLE_INVALID_KEY_START_DATE = CSSM_CSP_PRIVATE_ERROR + 3,
-	CSSMERR_CSP_APPLE_INVALID_KEY_END_DATE = CSSM_CSP_PRIVATE_ERROR + 4,
+	/* Key start date invalid */
+	CSSMERR_CSP_APPLE_INVALID_KEY_START_DATE = -2147415037,
+	/* Key end date invalid */
+	CSSMERR_CSP_APPLE_INVALID_KEY_END_DATE = -2147415036,
 
 	/* Keychain Syncing error codes */
-	CSSMERR_CSPDL_APPLE_DL_CONVERSION_ERROR = CSSM_CSP_PRIVATE_ERROR + 5,
+	CSSMERR_CSPDL_APPLE_DL_CONVERSION_ERROR = -2147415035,
 
 	/* SSLv2 padding check: rollback attack detected */
-	CSSMERR_CSP_APPLE_SSLv2_ROLLBACK = CSSM_CSP_PRIVATE_ERROR + 6
+	CSSMERR_CSP_APPLE_SSLv2_ROLLBACK = -2147415034,
 };
 
 
@@ -420,182 +419,188 @@
 	/* The OpenParameters argument passed to CSSM_DL_DbCreate or CSSM_DL_DbOpen
 	   was neither NULL nor a pointer to a valid CSSM_APPLEDL_OPEN_PARAMETERS
 	   structure. */
-	CSSMERR_APPLEDL_INVALID_OPEN_PARAMETERS =		CSSM_DL_PRIVATE_ERROR + 0,
+	CSSMERR_APPLEDL_INVALID_OPEN_PARAMETERS =		-2147412992,
 
 	/* an operation failed because the disk was full */
-	CSSMERR_APPLEDL_DISK_FULL = 					CSSM_DL_PRIVATE_ERROR + 1,
+	CSSMERR_APPLEDL_DISK_FULL = 					-2147412991,
 
 	/* an operation failed because a disk quota was exceeded */
-	CSSMERR_APPLEDL_QUOTA_EXCEEDED =				CSSM_DL_PRIVATE_ERROR + 2,
+	CSSMERR_APPLEDL_QUOTA_EXCEEDED =				-2147412990,
 
 	/* an operation failed because a file was too large */
-	CSSMERR_APPLEDL_FILE_TOO_BIG = 					CSSM_DL_PRIVATE_ERROR + 3,
+	CSSMERR_APPLEDL_FILE_TOO_BIG = 					-2147412989,
+
+    /* a keychain database's internal information ("blob") is invalid */
+    CSSMERR_APPLEDL_INVALID_DATABASE_BLOB =			-2147412988,
 
     /* a keychain database's internal information ("blob") is invalid */
-    CSSMERR_APPLEDL_INVALID_DATABASE_BLOB =			CSSM_DL_PRIVATE_ERROR + 4,
-    CSSMERR_APPLEDL_INVALID_KEY_BLOB =				CSSM_DL_PRIVATE_ERROR + 5,
+    CSSMERR_APPLEDL_INVALID_KEY_BLOB =				-2147412987,
+
+    /* the internal data format version for a database's internal information ("blob") is invalid */
+    CSSMERR_APPLEDL_INCOMPATIBLE_DATABASE_BLOB =	-2147412986,
 
     /* the internal data format version for a database's internal information ("blob") is invalid */
-    CSSMERR_APPLEDL_INCOMPATIBLE_DATABASE_BLOB =	CSSM_DL_PRIVATE_ERROR + 6,
-    CSSMERR_APPLEDL_INCOMPATIBLE_KEY_BLOB =			CSSM_DL_PRIVATE_ERROR + 7,
+    CSSMERR_APPLEDL_INCOMPATIBLE_KEY_BLOB =			-2147412985,
 };
 
 /* Apple X509TP private error codes. */
 enum
 {
 	/* Host name mismatch */
-	CSSMERR_APPLETP_HOSTNAME_MISMATCH =				CSSM_TP_PRIVATE_ERROR + 0,
+	CSSMERR_APPLETP_HOSTNAME_MISMATCH =				-2147408896,
 	/* Non-understood extension with Critical flag true */
-	CSSMERR_APPLETP_UNKNOWN_CRITICAL_EXTEN =		CSSM_TP_PRIVATE_ERROR + 1,
+	CSSMERR_APPLETP_UNKNOWN_CRITICAL_EXTEN =		-2147408895,
 	/* Basic Constraints extension required per policy, but not present */
-	CSSMERR_APPLETP_NO_BASIC_CONSTRAINTS =			CSSM_TP_PRIVATE_ERROR + 2,
+	CSSMERR_APPLETP_NO_BASIC_CONSTRAINTS =			-2147408894,
 	/* Invalid BasicConstraints.CA */
-	CSSMERR_APPLETP_INVALID_CA =					CSSM_TP_PRIVATE_ERROR + 3,
+	CSSMERR_APPLETP_INVALID_CA =					-2147408893,
 	/* Invalid Authority Key ID */
-	CSSMERR_APPLETP_INVALID_AUTHORITY_ID =			CSSM_TP_PRIVATE_ERROR + 4,
+	CSSMERR_APPLETP_INVALID_AUTHORITY_ID =			-2147408892,
 	/* Invalid Subject Key ID */
-	CSSMERR_APPLETP_INVALID_SUBJECT_ID =			CSSM_TP_PRIVATE_ERROR + 5,
+	CSSMERR_APPLETP_INVALID_SUBJECT_ID =			-2147408891,
 	/* Invalid Key Usage for policy */
-	CSSMERR_APPLETP_INVALID_KEY_USAGE =				CSSM_TP_PRIVATE_ERROR + 6,
+	CSSMERR_APPLETP_INVALID_KEY_USAGE =				-2147408890,
 	/* Invalid Extended Key Usage for policy */
-	CSSMERR_APPLETP_INVALID_EXTENDED_KEY_USAGE =	CSSM_TP_PRIVATE_ERROR + 7,
+	CSSMERR_APPLETP_INVALID_EXTENDED_KEY_USAGE =	-2147408889,
 	/* Invalid Subject/Authority Key ID Linkage */
-	CSSMERR_APPLETP_INVALID_ID_LINKAGE =			CSSM_TP_PRIVATE_ERROR + 8,
+	CSSMERR_APPLETP_INVALID_ID_LINKAGE =			-2147408888,
 	/* PathLengthConstraint exceeded */
-	CSSMERR_APPLETP_PATH_LEN_CONSTRAINT =			CSSM_TP_PRIVATE_ERROR + 9,
+	CSSMERR_APPLETP_PATH_LEN_CONSTRAINT =			-2147408887,
 	/* Cert group terminated at a root cert which did not self-verify */
-	CSSMERR_APPLETP_INVALID_ROOT =					CSSM_TP_PRIVATE_ERROR + 10,
-	/* CRL expired/not valid yet */
-	CSSMERR_APPLETP_CRL_EXPIRED =					CSSM_TP_PRIVATE_ERROR + 11,
-	CSSMERR_APPLETP_CRL_NOT_VALID_YET =				CSSM_TP_PRIVATE_ERROR + 12,
+	CSSMERR_APPLETP_INVALID_ROOT =					-2147408886,
+	/* CRL expired */
+	CSSMERR_APPLETP_CRL_EXPIRED =					-2147408885,
+    /* CRL not valid yet */
+	CSSMERR_APPLETP_CRL_NOT_VALID_YET =				-2147408884,
 	/* Cannot find appropriate CRL */
-	CSSMERR_APPLETP_CRL_NOT_FOUND =					CSSM_TP_PRIVATE_ERROR + 13,
+	CSSMERR_APPLETP_CRL_NOT_FOUND =					-2147408883,
 	/* specified CRL server down */
-	CSSMERR_APPLETP_CRL_SERVER_DOWN =				CSSM_TP_PRIVATE_ERROR + 14,
+	CSSMERR_APPLETP_CRL_SERVER_DOWN =				-2147408882,
 	/* illegible CRL distribution point URL */
-	CSSMERR_APPLETP_CRL_BAD_URI =					CSSM_TP_PRIVATE_ERROR + 15,
-	/* Unknown critical cert/CRL extension */
-	CSSMERR_APPLETP_UNKNOWN_CERT_EXTEN =			CSSM_TP_PRIVATE_ERROR + 16,
-	CSSMERR_APPLETP_UNKNOWN_CRL_EXTEN =				CSSM_TP_PRIVATE_ERROR + 17,
+	CSSMERR_APPLETP_CRL_BAD_URI =					-2147408881,
+	/* Unknown critical cert extension */
+	CSSMERR_APPLETP_UNKNOWN_CERT_EXTEN =			-2147408880,
+    /* Unknown critical CRL extension */
+	CSSMERR_APPLETP_UNKNOWN_CRL_EXTEN =				-2147408879,
 	/* CRL not verifiable to anchor or root */
-	CSSMERR_APPLETP_CRL_NOT_TRUSTED =				CSSM_TP_PRIVATE_ERROR + 18,
+	CSSMERR_APPLETP_CRL_NOT_TRUSTED =				-2147408878,
 	/* CRL verified to untrusted root */
-	CSSMERR_APPLETP_CRL_INVALID_ANCHOR_CERT =		CSSM_TP_PRIVATE_ERROR + 19,
+	CSSMERR_APPLETP_CRL_INVALID_ANCHOR_CERT =		-2147408877,
 	/* CRL failed policy verification */
-	CSSMERR_APPLETP_CRL_POLICY_FAIL =				CSSM_TP_PRIVATE_ERROR + 20,
+	CSSMERR_APPLETP_CRL_POLICY_FAIL =				-2147408876,
 	/* IssuingDistributionPoint extension violation */
-	CSSMERR_APPLETP_IDP_FAIL =						CSSM_TP_PRIVATE_ERROR + 21,
+	CSSMERR_APPLETP_IDP_FAIL =						-2147408875,
 	/* Cert not found at specified issuerAltName */
-	CSSMERR_APPLETP_CERT_NOT_FOUND_FROM_ISSUER =	CSSM_TP_PRIVATE_ERROR + 22,
+	CSSMERR_APPLETP_CERT_NOT_FOUND_FROM_ISSUER =	-2147408874,
 	/* Bad cert obtained from specified issuerAltName */
-	CSSMERR_APPLETP_BAD_CERT_FROM_ISSUER =			CSSM_TP_PRIVATE_ERROR + 23,
+	CSSMERR_APPLETP_BAD_CERT_FROM_ISSUER =			-2147408873,
 	/* S/MIME Email address mismatch */
-	CSSMERR_APPLETP_SMIME_EMAIL_ADDRS_NOT_FOUND =	CSSM_TP_PRIVATE_ERROR + 24,
+	CSSMERR_APPLETP_SMIME_EMAIL_ADDRS_NOT_FOUND =	-2147408872,
 	/* Appropriate S/MIME ExtendedKeyUsage not found */
-	CSSMERR_APPLETP_SMIME_BAD_EXT_KEY_USE =			CSSM_TP_PRIVATE_ERROR + 25,
+	CSSMERR_APPLETP_SMIME_BAD_EXT_KEY_USE =			-2147408871,
 	/* S/MIME KeyUsage incompatibility */
-	CSSMERR_APPLETP_SMIME_BAD_KEY_USE =	  			CSSM_TP_PRIVATE_ERROR + 26,
+	CSSMERR_APPLETP_SMIME_BAD_KEY_USE =	  			-2147408870,
 	/* S/MIME, cert with KeyUsage flagged !critical */
-	CSSMERR_APPLETP_SMIME_KEYUSAGE_NOT_CRITICAL =	CSSM_TP_PRIVATE_ERROR + 27,
+	CSSMERR_APPLETP_SMIME_KEYUSAGE_NOT_CRITICAL =	-2147408869,
 	/* S/MIME, leaf with empty subject name and no email addrs
-	 * in SubjectAltName */
-	CSSMERR_APPLETP_SMIME_NO_EMAIL_ADDRS =			CSSM_TP_PRIVATE_ERROR + 28,
+	   in SubjectAltName */
+	CSSMERR_APPLETP_SMIME_NO_EMAIL_ADDRS =			-2147408868,
 	/* S/MIME, leaf with empty subject name, SubjectAltName
-	 * not critical */
-	CSSMERR_APPLETP_SMIME_SUBJ_ALT_NAME_NOT_CRIT =	CSSM_TP_PRIVATE_ERROR + 29,
+	   not critical */
+	CSSMERR_APPLETP_SMIME_SUBJ_ALT_NAME_NOT_CRIT =	-2147408867,
 	/* Appropriate SSL ExtendedKeyUsage not found */
-	CSSMERR_APPLETP_SSL_BAD_EXT_KEY_USE =			CSSM_TP_PRIVATE_ERROR + 30,
+	CSSMERR_APPLETP_SSL_BAD_EXT_KEY_USE =			-2147408866,
 	/* unparseable OCSP response */
-	CSSMERR_APPLETP_OCSP_BAD_RESPONSE =				CSSM_TP_PRIVATE_ERROR + 31,
+	CSSMERR_APPLETP_OCSP_BAD_RESPONSE =				-2147408865,
 	/* unparseable OCSP request */
-	CSSMERR_APPLETP_OCSP_BAD_REQUEST =				CSSM_TP_PRIVATE_ERROR + 32,
+	CSSMERR_APPLETP_OCSP_BAD_REQUEST =				-2147408864,
 	/* OCSP service unavailable */
-	CSSMERR_APPLETP_OCSP_UNAVAILABLE =				CSSM_TP_PRIVATE_ERROR + 33,
+	CSSMERR_APPLETP_OCSP_UNAVAILABLE =				-2147408863,
 	/* OCSP status: cert unrecognized */
-	CSSMERR_APPLETP_OCSP_STATUS_UNRECOGNIZED =		CSSM_TP_PRIVATE_ERROR + 34,
+	CSSMERR_APPLETP_OCSP_STATUS_UNRECOGNIZED =		-2147408862,
 	/* revocation check not successful for each cert */
-	CSSMERR_APPLETP_INCOMPLETE_REVOCATION_CHECK =	CSSM_TP_PRIVATE_ERROR + 35,
+	CSSMERR_APPLETP_INCOMPLETE_REVOCATION_CHECK =	-2147408861,
 	/* general network error */
-	CSSMERR_APPLETP_NETWORK_FAILURE =				CSSM_TP_PRIVATE_ERROR + 36,
+	CSSMERR_APPLETP_NETWORK_FAILURE =				-2147408860,
 	/* OCSP response not verifiable to anchor or root */
-	CSSMERR_APPLETP_OCSP_NOT_TRUSTED =				CSSM_TP_PRIVATE_ERROR + 37,
+	CSSMERR_APPLETP_OCSP_NOT_TRUSTED =				-2147408859,
 	/* OCSP response verified to untrusted root */
-	CSSMERR_APPLETP_OCSP_INVALID_ANCHOR_CERT =		CSSM_TP_PRIVATE_ERROR + 38,
+	CSSMERR_APPLETP_OCSP_INVALID_ANCHOR_CERT =		-2147408858,
 	/* OCSP response signature error */
-	CSSMERR_APPLETP_OCSP_SIG_ERROR =				CSSM_TP_PRIVATE_ERROR + 39,
+	CSSMERR_APPLETP_OCSP_SIG_ERROR =				-2147408857,
 	/* No signer for OCSP response found */
-	CSSMERR_APPLETP_OCSP_NO_SIGNER =				CSSM_TP_PRIVATE_ERROR + 40,
+	CSSMERR_APPLETP_OCSP_NO_SIGNER =				-2147408856,
 	/* OCSP responder status: malformed request */
-	CSSMERR_APPLETP_OCSP_RESP_MALFORMED_REQ =		CSSM_TP_PRIVATE_ERROR + 41,
+	CSSMERR_APPLETP_OCSP_RESP_MALFORMED_REQ =		-2147408855,
 	/* OCSP responder status: internal error */
-	CSSMERR_APPLETP_OCSP_RESP_INTERNAL_ERR =		CSSM_TP_PRIVATE_ERROR + 42,
+	CSSMERR_APPLETP_OCSP_RESP_INTERNAL_ERR =		-2147408854,
 	/* OCSP responder status: try later */
-	CSSMERR_APPLETP_OCSP_RESP_TRY_LATER =			CSSM_TP_PRIVATE_ERROR + 43,
+	CSSMERR_APPLETP_OCSP_RESP_TRY_LATER =			-2147408853,
 	/* OCSP responder status: signature required */
-	CSSMERR_APPLETP_OCSP_RESP_SIG_REQUIRED =		CSSM_TP_PRIVATE_ERROR + 44,
+	CSSMERR_APPLETP_OCSP_RESP_SIG_REQUIRED =		-2147408852,
 	/* OCSP responder status: unauthorized */
-	CSSMERR_APPLETP_OCSP_RESP_UNAUTHORIZED =		CSSM_TP_PRIVATE_ERROR + 45,
+	CSSMERR_APPLETP_OCSP_RESP_UNAUTHORIZED =		-2147408851,
 	/* OCSP response nonce did not match request */
-	CSSMERR_APPLETP_OCSP_NONCE_MISMATCH =			CSSM_TP_PRIVATE_ERROR + 46,
+	CSSMERR_APPLETP_OCSP_NONCE_MISMATCH =			-2147408850,
 	/* Illegal cert chain length for Code Signing  */
-	CSSMERR_APPLETP_CS_BAD_CERT_CHAIN_LENGTH =		CSSM_TP_PRIVATE_ERROR + 47,
+	CSSMERR_APPLETP_CS_BAD_CERT_CHAIN_LENGTH =		-2147408849,
 	/* Missing Basic Constraints for Code Signing */
-	CSSMERR_APPLETP_CS_NO_BASIC_CONSTRAINTS =		CSSM_TP_PRIVATE_ERROR + 48,
+	CSSMERR_APPLETP_CS_NO_BASIC_CONSTRAINTS =		-2147408848,
 	/* Bad PathLengthConstraint for Code Signing */
-	CSSMERR_APPLETP_CS_BAD_PATH_LENGTH =			CSSM_TP_PRIVATE_ERROR + 49,
+	CSSMERR_APPLETP_CS_BAD_PATH_LENGTH =			-2147408847,
 	/* Missing ExtendedKeyUsage for Code Signing */
-	CSSMERR_APPLETP_CS_NO_EXTENDED_KEY_USAGE =		CSSM_TP_PRIVATE_ERROR + 50,
+	CSSMERR_APPLETP_CS_NO_EXTENDED_KEY_USAGE =		-2147408846,
 	/* Development style Code Signing Cert Detected */
-	CSSMERR_APPLETP_CODE_SIGN_DEVELOPMENT =			CSSM_TP_PRIVATE_ERROR + 51,
+	CSSMERR_APPLETP_CODE_SIGN_DEVELOPMENT =			-2147408845,
 	/* Illegal cert chain length for Resource Signing  */
-	CSSMERR_APPLETP_RS_BAD_CERT_CHAIN_LENGTH =		CSSM_TP_PRIVATE_ERROR + 52,
+	CSSMERR_APPLETP_RS_BAD_CERT_CHAIN_LENGTH =		-2147408844,
 	/* Bad extended key usage for Resource Signing */
-	CSSMERR_APPLETP_RS_BAD_EXTENDED_KEY_USAGE =		CSSM_TP_PRIVATE_ERROR + 53,
+	CSSMERR_APPLETP_RS_BAD_EXTENDED_KEY_USAGE =		-2147408843,
 	/* Trust Setting: deny */
-	CSSMERR_APPLETP_TRUST_SETTING_DENY =			CSSM_TP_PRIVATE_ERROR + 54,
+	CSSMERR_APPLETP_TRUST_SETTING_DENY =			-2147408842,
 	/* Invalid empty SubjectName */
-	CSSMERR_APPLETP_INVALID_EMPTY_SUBJECT = 		CSSM_TP_PRIVATE_ERROR + 55,
+	CSSMERR_APPLETP_INVALID_EMPTY_SUBJECT = 		-2147408841,
 	/* Unknown critical Qualified Cert Statement ID */
-	CSSMERR_APPLETP_UNKNOWN_QUAL_CERT_STATEMENT = 	CSSM_TP_PRIVATE_ERROR + 56,
+	CSSMERR_APPLETP_UNKNOWN_QUAL_CERT_STATEMENT = 	-2147408840,
 	/* Missing required extension */
-	CSSMERR_APPLETP_MISSING_REQUIRED_EXTENSION =    CSSM_TP_PRIVATE_ERROR + 57,
+	CSSMERR_APPLETP_MISSING_REQUIRED_EXTENSION =    -2147408839,
 	/* Extended key usage not marked critical */
-	CSSMERR_APPLETP_EXT_KEYUSAGE_NOT_CRITICAL =     CSSM_TP_PRIVATE_ERROR + 58,
+	CSSMERR_APPLETP_EXT_KEYUSAGE_NOT_CRITICAL =     -2147408838,
 	/* Required name or identifier not present */
-	CSSMERR_APPLETP_IDENTIFIER_MISSING =            CSSM_TP_PRIVATE_ERROR + 59,
+	CSSMERR_APPLETP_IDENTIFIER_MISSING =            -2147408837,
 	/* Certificate authority pinning mismatch */
-	CSSMERR_APPLETP_CA_PIN_MISMATCH =               CSSM_TP_PRIVATE_ERROR + 60
+	CSSMERR_APPLETP_CA_PIN_MISMATCH =               -2147408836,
 };
 
 /* Apple .mac TP private error codes. */
 enum
 {
 	/* cert request queued */
-	CSSMERR_APPLE_DOTMAC_REQ_QUEUED =				CSSM_TP_PRIVATE_ERROR + 100,
+	CSSMERR_APPLE_DOTMAC_REQ_QUEUED =				-2147408796,
 	/* cert request redirected */
-	CSSMERR_APPLE_DOTMAC_REQ_REDIRECT =				CSSM_TP_PRIVATE_ERROR + 101,
+	CSSMERR_APPLE_DOTMAC_REQ_REDIRECT =				-2147408795,
 	/* general server-reported error */
-	CSSMERR_APPLE_DOTMAC_REQ_SERVER_ERR =			CSSM_TP_PRIVATE_ERROR + 102,
+	CSSMERR_APPLE_DOTMAC_REQ_SERVER_ERR =			-2147408794,
 	/* server-reported parameter error */
-	CSSMERR_APPLE_DOTMAC_REQ_SERVER_PARAM =			CSSM_TP_PRIVATE_ERROR + 103,
+	CSSMERR_APPLE_DOTMAC_REQ_SERVER_PARAM =			-2147408793,
 	/* server-reported authorization error */
-	CSSMERR_APPLE_DOTMAC_REQ_SERVER_AUTH =			CSSM_TP_PRIVATE_ERROR + 104,
+	CSSMERR_APPLE_DOTMAC_REQ_SERVER_AUTH =			-2147408792,
 	/* server-reported unimplemented */
-	CSSMERR_APPLE_DOTMAC_REQ_SERVER_UNIMPL =		CSSM_TP_PRIVATE_ERROR + 105,
+	CSSMERR_APPLE_DOTMAC_REQ_SERVER_UNIMPL =		-2147408791,
 	/* server-reported not available */
-	CSSMERR_APPLE_DOTMAC_REQ_SERVER_NOT_AVAIL =		CSSM_TP_PRIVATE_ERROR + 106,
+	CSSMERR_APPLE_DOTMAC_REQ_SERVER_NOT_AVAIL =		-2147408790,
 	/* server-reported already exists */
-	CSSMERR_APPLE_DOTMAC_REQ_SERVER_ALREADY_EXIST = CSSM_TP_PRIVATE_ERROR + 107,
+	CSSMERR_APPLE_DOTMAC_REQ_SERVER_ALREADY_EXIST = -2147408789,
 	/* server-reported service error */
-	CSSMERR_APPLE_DOTMAC_REQ_SERVER_SERVICE_ERROR = CSSM_TP_PRIVATE_ERROR + 108,
+	CSSMERR_APPLE_DOTMAC_REQ_SERVER_SERVICE_ERROR = -2147408788,
 	/* request already pending for specified user */
-	CSSMERR_APPLE_DOTMAC_REQ_IS_PENDING	=			CSSM_TP_PRIVATE_ERROR + 109,
+	CSSMERR_APPLE_DOTMAC_REQ_IS_PENDING	=			-2147408787,
 	/* no request pending for specified user */
-	CSSMERR_APPLE_DOTMAC_NO_REQ_PENDING	=			CSSM_TP_PRIVATE_ERROR + 110,
+	CSSMERR_APPLE_DOTMAC_NO_REQ_PENDING	=			-2147408786,
 	/* CSR failed to verify */
-	CSSMERR_APPLE_DOTMAC_CSR_VERIFY_FAIL =			CSSM_TP_PRIVATE_ERROR + 111,
+	CSSMERR_APPLE_DOTMAC_CSR_VERIFY_FAIL =			-2147408785,
 	/* server reported failed consistency check */
-	CSSMERR_APPLE_DOTMAC_FAILED_CONSISTENCY_CHECK =	CSSM_TP_PRIVATE_ERROR + 112
+	CSSMERR_APPLE_DOTMAC_FAILED_CONSISTENCY_CHECK =	-2147408784,
 };
 
 enum
diff -ruN /Applications/Xcode92.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Security.framework/Headers/cssmerr.h /Applications/Xcode93-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Security.framework/Headers/cssmerr.h
--- /Applications/Xcode92.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Security.framework/Headers/cssmerr.h	2017-08-15 22:27:45.000000000 -0400
+++ /Applications/Xcode93-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Security.framework/Headers/cssmerr.h	2018-01-18 00:52:10.000000000 -0500
@@ -89,16 +89,11 @@
 
 /* General Error Values. */
 enum {
-	CSSMERR_CSSM_INVALID_ADDIN_HANDLE =
-		CSSM_CSSM_BASE_ERROR + CSSM_ERRORCODE_COMMON_EXTENT + 1,
-	CSSMERR_CSSM_NOT_INITIALIZED =
-		CSSM_CSSM_BASE_ERROR + CSSM_ERRORCODE_COMMON_EXTENT + 2,
-	CSSMERR_CSSM_INVALID_HANDLE_USAGE =
-		CSSM_CSSM_BASE_ERROR + CSSM_ERRORCODE_COMMON_EXTENT + 3,
-	CSSMERR_CSSM_PVC_REFERENT_NOT_FOUND =
-		CSSM_CSSM_BASE_ERROR + CSSM_ERRORCODE_COMMON_EXTENT + 4,
-	CSSMERR_CSSM_FUNCTION_INTEGRITY_FAIL =
-		CSSM_CSSM_BASE_ERROR + CSSM_ERRORCODE_COMMON_EXTENT + 5
+	CSSMERR_CSSM_INVALID_ADDIN_HANDLE =     -2147417855,
+	CSSMERR_CSSM_NOT_INITIALIZED =          -2147417854,
+	CSSMERR_CSSM_INVALID_HANDLE_USAGE =     -2147417853,
+	CSSMERR_CSSM_PVC_REFERENT_NOT_FOUND =   -2147417852,
+	CSSMERR_CSSM_FUNCTION_INTEGRITY_FAIL =  -2147417851,
 };
 
 /* Common Error Codes For All Module Types. */
@@ -175,155 +170,102 @@
 
 /* CSSM Error Values Derived from Common Error Codes For All Module Types. */
 enum {
-	CSSMERR_CSSM_INTERNAL_ERROR =
-		CSSM_CSSM_BASE_ERROR + CSSM_ERRCODE_INTERNAL_ERROR,
-	CSSMERR_CSSM_MEMORY_ERROR =
-		CSSM_CSSM_BASE_ERROR + CSSM_ERRCODE_MEMORY_ERROR,
-	CSSMERR_CSSM_MDS_ERROR =
-		CSSM_CSSM_BASE_ERROR + CSSM_ERRCODE_MDS_ERROR,
-	CSSMERR_CSSM_INVALID_POINTER =
-		CSSM_CSSM_BASE_ERROR + CSSM_ERRCODE_INVALID_POINTER,
-	CSSMERR_CSSM_INVALID_INPUT_POINTER =
-		CSSM_CSSM_BASE_ERROR + CSSM_ERRCODE_INVALID_INPUT_POINTER,
-	CSSMERR_CSSM_INVALID_OUTPUT_POINTER =
-		CSSM_CSSM_BASE_ERROR + CSSM_ERRCODE_INVALID_OUTPUT_POINTER,
-	CSSMERR_CSSM_FUNCTION_NOT_IMPLEMENTED =
-		CSSM_CSSM_BASE_ERROR + CSSM_ERRCODE_FUNCTION_NOT_IMPLEMENTED,
-	CSSMERR_CSSM_SELF_CHECK_FAILED =
-		CSSM_CSSM_BASE_ERROR + CSSM_ERRCODE_SELF_CHECK_FAILED,
-	CSSMERR_CSSM_OS_ACCESS_DENIED =
-		CSSM_CSSM_BASE_ERROR + CSSM_ERRCODE_OS_ACCESS_DENIED,
-	CSSMERR_CSSM_FUNCTION_FAILED =
-		CSSM_CSSM_BASE_ERROR + CSSM_ERRCODE_FUNCTION_FAILED,
-	CSSMERR_CSSM_MODULE_MANIFEST_VERIFY_FAILED =
-		CSSM_CSSM_BASE_ERROR + CSSM_ERRCODE_MODULE_MANIFEST_VERIFY_FAILED,
-	CSSMERR_CSSM_INVALID_GUID =
-		CSSM_CSSM_BASE_ERROR + CSSM_ERRCODE_INVALID_GUID
+	CSSMERR_CSSM_INTERNAL_ERROR =                   -2147418111,
+	CSSMERR_CSSM_MEMORY_ERROR =                     -2147418110,
+	CSSMERR_CSSM_MDS_ERROR =                        -2147418109,
+	CSSMERR_CSSM_INVALID_POINTER =                  -2147418108,
+	CSSMERR_CSSM_INVALID_INPUT_POINTER =            -2147418107,
+	CSSMERR_CSSM_INVALID_OUTPUT_POINTER =           -2147418106,
+	CSSMERR_CSSM_FUNCTION_NOT_IMPLEMENTED =         -2147418105,
+	CSSMERR_CSSM_SELF_CHECK_FAILED =                -2147418104,
+	CSSMERR_CSSM_OS_ACCESS_DENIED =                 -2147418103,
+	CSSMERR_CSSM_FUNCTION_FAILED =                  -2147418102,
+	CSSMERR_CSSM_MODULE_MANIFEST_VERIFY_FAILED =    -2147418101,
+	CSSMERR_CSSM_INVALID_GUID =                     -2147418100,
 };
 
 /* CSSM Error Values for Specific Data Types. */
 enum {
-	CSSMERR_CSSM_INVALID_CONTEXT_HANDLE =
-		CSSM_CSSM_BASE_ERROR + CSSM_ERRCODE_INVALID_CONTEXT_HANDLE,
-	CSSMERR_CSSM_INCOMPATIBLE_VERSION =
-		CSSM_CSSM_BASE_ERROR + CSSM_ERRCODE_INCOMPATIBLE_VERSION,
-	CSSMERR_CSSM_PRIVILEGE_NOT_GRANTED =
-		CSSM_CSSM_BASE_ERROR + CSSM_ERRCODE_PRIVILEGE_NOT_GRANTED
+	CSSMERR_CSSM_INVALID_CONTEXT_HANDLE =           -2147418048,
+	CSSMERR_CSSM_INCOMPATIBLE_VERSION =             -2147418047,
+	CSSMERR_CSSM_PRIVILEGE_NOT_GRANTED =            -2147418037,
 };
 
 /* CSSM Module-Specific Error Values */
 enum {
 	CSSM_CSSM_BASE_CSSM_ERROR =
 		CSSM_CSSM_BASE_ERROR + CSSM_ERRORCODE_COMMON_EXTENT + 0x10,
-	CSSMERR_CSSM_SCOPE_NOT_SUPPORTED =				CSSM_CSSM_BASE_CSSM_ERROR + 1,
-	CSSMERR_CSSM_PVC_ALREADY_CONFIGURED =			CSSM_CSSM_BASE_CSSM_ERROR + 2,
-	CSSMERR_CSSM_INVALID_PVC =						CSSM_CSSM_BASE_CSSM_ERROR + 3,
-	CSSMERR_CSSM_EMM_LOAD_FAILED =					CSSM_CSSM_BASE_CSSM_ERROR + 4,
-	CSSMERR_CSSM_EMM_UNLOAD_FAILED =				CSSM_CSSM_BASE_CSSM_ERROR + 5,
-	CSSMERR_CSSM_ADDIN_LOAD_FAILED =				CSSM_CSSM_BASE_CSSM_ERROR + 6,
-	CSSMERR_CSSM_INVALID_KEY_HIERARCHY =			CSSM_CSSM_BASE_CSSM_ERROR + 7,
-	CSSMERR_CSSM_ADDIN_UNLOAD_FAILED =				CSSM_CSSM_BASE_CSSM_ERROR + 8,
-	CSSMERR_CSSM_LIB_REF_NOT_FOUND =				CSSM_CSSM_BASE_CSSM_ERROR + 9,
-	CSSMERR_CSSM_INVALID_ADDIN_FUNCTION_TABLE =		CSSM_CSSM_BASE_CSSM_ERROR + 10,
-	CSSMERR_CSSM_EMM_AUTHENTICATE_FAILED =			CSSM_CSSM_BASE_CSSM_ERROR + 11,
-	CSSMERR_CSSM_ADDIN_AUTHENTICATE_FAILED =		CSSM_CSSM_BASE_CSSM_ERROR + 12,
-	CSSMERR_CSSM_INVALID_SERVICE_MASK =				CSSM_CSSM_BASE_CSSM_ERROR + 13,
-	CSSMERR_CSSM_MODULE_NOT_LOADED =				CSSM_CSSM_BASE_CSSM_ERROR + 14,
-	CSSMERR_CSSM_INVALID_SUBSERVICEID =				CSSM_CSSM_BASE_CSSM_ERROR + 15,
-	CSSMERR_CSSM_BUFFER_TOO_SMALL =					CSSM_CSSM_BASE_CSSM_ERROR + 16,
-	CSSMERR_CSSM_INVALID_ATTRIBUTE =				CSSM_CSSM_BASE_CSSM_ERROR + 17,
-	CSSMERR_CSSM_ATTRIBUTE_NOT_IN_CONTEXT =			CSSM_CSSM_BASE_CSSM_ERROR + 18,
-	CSSMERR_CSSM_MODULE_MANAGER_INITIALIZE_FAIL =	CSSM_CSSM_BASE_CSSM_ERROR + 19,
-	CSSMERR_CSSM_MODULE_MANAGER_NOT_FOUND =			CSSM_CSSM_BASE_CSSM_ERROR + 20,
-	CSSMERR_CSSM_EVENT_NOTIFICATION_CALLBACK_NOT_FOUND = CSSM_CSSM_BASE_CSSM_ERROR + 21
+	CSSMERR_CSSM_SCOPE_NOT_SUPPORTED =				-2147417839,
+	CSSMERR_CSSM_PVC_ALREADY_CONFIGURED =			-2147417838,
+	CSSMERR_CSSM_INVALID_PVC =						-2147417837,
+	CSSMERR_CSSM_EMM_LOAD_FAILED =					-2147417836,
+	CSSMERR_CSSM_EMM_UNLOAD_FAILED =				-2147417835,
+	CSSMERR_CSSM_ADDIN_LOAD_FAILED =				-2147417834,
+	CSSMERR_CSSM_INVALID_KEY_HIERARCHY =			-2147417833,
+	CSSMERR_CSSM_ADDIN_UNLOAD_FAILED =				-2147417832,
+	CSSMERR_CSSM_LIB_REF_NOT_FOUND =				-2147417831,
+	CSSMERR_CSSM_INVALID_ADDIN_FUNCTION_TABLE =		-2147417830,
+	CSSMERR_CSSM_EMM_AUTHENTICATE_FAILED =			-2147417829,
+	CSSMERR_CSSM_ADDIN_AUTHENTICATE_FAILED =		-2147417828,
+	CSSMERR_CSSM_INVALID_SERVICE_MASK =				-2147417827,
+	CSSMERR_CSSM_MODULE_NOT_LOADED =				-2147417826,
+	CSSMERR_CSSM_INVALID_SUBSERVICEID =				-2147417825,
+	CSSMERR_CSSM_BUFFER_TOO_SMALL =					-2147417824,
+	CSSMERR_CSSM_INVALID_ATTRIBUTE =				-2147417823,
+	CSSMERR_CSSM_ATTRIBUTE_NOT_IN_CONTEXT =			-2147417822,
+	CSSMERR_CSSM_MODULE_MANAGER_INITIALIZE_FAIL =	-2147417821,
+	CSSMERR_CSSM_MODULE_MANAGER_NOT_FOUND =			-2147417820,
+	CSSMERR_CSSM_EVENT_NOTIFICATION_CALLBACK_NOT_FOUND = -2147417819,
 };
 
 /* CSP Error Values Derived from Common Error Codes For All Module Types. */
 enum {
-	CSSMERR_CSP_INTERNAL_ERROR =
-		CSSM_CSP_BASE_ERROR + CSSM_ERRCODE_INTERNAL_ERROR,
-	CSSMERR_CSP_MEMORY_ERROR =
-		CSSM_CSP_BASE_ERROR + CSSM_ERRCODE_MEMORY_ERROR,
-	CSSMERR_CSP_MDS_ERROR =
-		CSSM_CSP_BASE_ERROR + CSSM_ERRCODE_MDS_ERROR,
-	CSSMERR_CSP_INVALID_POINTER =
-		CSSM_CSP_BASE_ERROR + CSSM_ERRCODE_INVALID_POINTER,
-	CSSMERR_CSP_INVALID_INPUT_POINTER =
-		CSSM_CSP_BASE_ERROR + CSSM_ERRCODE_INVALID_INPUT_POINTER,
-	CSSMERR_CSP_INVALID_OUTPUT_POINTER =
-		CSSM_CSP_BASE_ERROR + CSSM_ERRCODE_INVALID_OUTPUT_POINTER,
-	CSSMERR_CSP_FUNCTION_NOT_IMPLEMENTED =
-		CSSM_CSP_BASE_ERROR + CSSM_ERRCODE_FUNCTION_NOT_IMPLEMENTED,
-	CSSMERR_CSP_SELF_CHECK_FAILED =
-		CSSM_CSP_BASE_ERROR + CSSM_ERRCODE_SELF_CHECK_FAILED,
-	CSSMERR_CSP_OS_ACCESS_DENIED =
-		CSSM_CSP_BASE_ERROR + CSSM_ERRCODE_OS_ACCESS_DENIED,
-	CSSMERR_CSP_FUNCTION_FAILED =
-		CSSM_CSP_BASE_ERROR + CSSM_ERRCODE_FUNCTION_FAILED
+	CSSMERR_CSP_INTERNAL_ERROR =                    -2147416063,
+	CSSMERR_CSP_MEMORY_ERROR =                      -2147416062,
+	CSSMERR_CSP_MDS_ERROR =                         -2147416061,
+    CSSMERR_CSP_INVALID_POINTER =                   -2147416060,
+	CSSMERR_CSP_INVALID_INPUT_POINTER =             -2147416059,
+	CSSMERR_CSP_INVALID_OUTPUT_POINTER =            -2147416058,
+	CSSMERR_CSP_FUNCTION_NOT_IMPLEMENTED =          -2147416057,
+	CSSMERR_CSP_SELF_CHECK_FAILED =                 -2147416056,
+	CSSMERR_CSP_OS_ACCESS_DENIED =                  -2147416055,
+	CSSMERR_CSP_FUNCTION_FAILED =                   -2147416054,
 };
 
 /* CSP Error Values Derived from ACL-based Error Codes. */
 enum {
-	CSSMERR_CSP_OPERATION_AUTH_DENIED =
-		CSSM_CSP_BASE_ERROR + CSSM_ERRCODE_OPERATION_AUTH_DENIED,
-	CSSMERR_CSP_OBJECT_USE_AUTH_DENIED =
-		CSSM_CSP_BASE_ERROR + CSSM_ERRCODE_OBJECT_USE_AUTH_DENIED,
-	CSSMERR_CSP_OBJECT_MANIP_AUTH_DENIED =
-		CSSM_CSP_BASE_ERROR + CSSM_ERRCODE_OBJECT_MANIP_AUTH_DENIED,
-	CSSMERR_CSP_OBJECT_ACL_NOT_SUPPORTED =
-		CSSM_CSP_BASE_ERROR + CSSM_ERRCODE_OBJECT_ACL_NOT_SUPPORTED,
-	CSSMERR_CSP_OBJECT_ACL_REQUIRED =
-		CSSM_CSP_BASE_ERROR + CSSM_ERRCODE_OBJECT_ACL_REQUIRED,
-	CSSMERR_CSP_INVALID_ACCESS_CREDENTIALS =
-		CSSM_CSP_BASE_ERROR + CSSM_ERRCODE_INVALID_ACCESS_CREDENTIALS,
-	CSSMERR_CSP_INVALID_ACL_BASE_CERTS =
-		CSSM_CSP_BASE_ERROR + CSSM_ERRCODE_INVALID_ACL_BASE_CERTS,
-	CSSMERR_CSP_ACL_BASE_CERTS_NOT_SUPPORTED =
-		CSSM_CSP_BASE_ERROR + CSSM_ERRCODE_ACL_BASE_CERTS_NOT_SUPPORTED,
-	CSSMERR_CSP_INVALID_SAMPLE_VALUE =
-		CSSM_CSP_BASE_ERROR + CSSM_ERRCODE_INVALID_SAMPLE_VALUE,
-	CSSMERR_CSP_SAMPLE_VALUE_NOT_SUPPORTED =
-		CSSM_CSP_BASE_ERROR + CSSM_ERRCODE_SAMPLE_VALUE_NOT_SUPPORTED,
-	CSSMERR_CSP_INVALID_ACL_SUBJECT_VALUE =
-		CSSM_CSP_BASE_ERROR + CSSM_ERRCODE_INVALID_ACL_SUBJECT_VALUE,
-	CSSMERR_CSP_ACL_SUBJECT_TYPE_NOT_SUPPORTED =
-		CSSM_CSP_BASE_ERROR + CSSM_ERRCODE_ACL_SUBJECT_TYPE_NOT_SUPPORTED,
-	CSSMERR_CSP_INVALID_ACL_CHALLENGE_CALLBACK =
-		CSSM_CSP_BASE_ERROR + CSSM_ERRCODE_INVALID_ACL_CHALLENGE_CALLBACK,
-	CSSMERR_CSP_ACL_CHALLENGE_CALLBACK_FAILED =
-		CSSM_CSP_BASE_ERROR + CSSM_ERRCODE_ACL_CHALLENGE_CALLBACK_FAILED,
-	CSSMERR_CSP_INVALID_ACL_ENTRY_TAG =
-		CSSM_CSP_BASE_ERROR + CSSM_ERRCODE_INVALID_ACL_ENTRY_TAG,
-	CSSMERR_CSP_ACL_ENTRY_TAG_NOT_FOUND =
-		CSSM_CSP_BASE_ERROR + CSSM_ERRCODE_ACL_ENTRY_TAG_NOT_FOUND,
-	CSSMERR_CSP_INVALID_ACL_EDIT_MODE =
-		CSSM_CSP_BASE_ERROR + CSSM_ERRCODE_INVALID_ACL_EDIT_MODE,
-	CSSMERR_CSP_ACL_CHANGE_FAILED =
-		CSSM_CSP_BASE_ERROR + CSSM_ERRCODE_ACL_CHANGE_FAILED,
-	CSSMERR_CSP_INVALID_NEW_ACL_ENTRY =
-		CSSM_CSP_BASE_ERROR + CSSM_ERRCODE_INVALID_NEW_ACL_ENTRY,
-	CSSMERR_CSP_INVALID_NEW_ACL_OWNER =
-		CSSM_CSP_BASE_ERROR + CSSM_ERRCODE_INVALID_NEW_ACL_OWNER,
-	CSSMERR_CSP_ACL_DELETE_FAILED =
-		CSSM_CSP_BASE_ERROR + CSSM_ERRCODE_ACL_DELETE_FAILED,
-	CSSMERR_CSP_ACL_REPLACE_FAILED =
-		CSSM_CSP_BASE_ERROR + CSSM_ERRCODE_ACL_REPLACE_FAILED,
-	CSSMERR_CSP_ACL_ADD_FAILED =
-		CSSM_CSP_BASE_ERROR + CSSM_ERRCODE_ACL_ADD_FAILED
+	CSSMERR_CSP_OPERATION_AUTH_DENIED =             -2147416032,
+	CSSMERR_CSP_OBJECT_USE_AUTH_DENIED =            -2147416031,
+	CSSMERR_CSP_OBJECT_MANIP_AUTH_DENIED =          -2147416030,
+	CSSMERR_CSP_OBJECT_ACL_NOT_SUPPORTED =          -2147416029,
+	CSSMERR_CSP_OBJECT_ACL_REQUIRED =               -2147416028,
+	CSSMERR_CSP_INVALID_ACCESS_CREDENTIALS =        -2147416027,
+	CSSMERR_CSP_INVALID_ACL_BASE_CERTS =            -2147416026,
+	CSSMERR_CSP_ACL_BASE_CERTS_NOT_SUPPORTED =      -2147416025,
+	CSSMERR_CSP_INVALID_SAMPLE_VALUE =              -2147416024,
+	CSSMERR_CSP_SAMPLE_VALUE_NOT_SUPPORTED =        -2147416023,
+	CSSMERR_CSP_INVALID_ACL_SUBJECT_VALUE =         -2147416022,
+	CSSMERR_CSP_ACL_SUBJECT_TYPE_NOT_SUPPORTED =    -2147416021,
+	CSSMERR_CSP_INVALID_ACL_CHALLENGE_CALLBACK =    -2147416020,
+	CSSMERR_CSP_ACL_CHALLENGE_CALLBACK_FAILED =     -2147416019,
+	CSSMERR_CSP_INVALID_ACL_ENTRY_TAG =             -2147416018,
+	CSSMERR_CSP_ACL_ENTRY_TAG_NOT_FOUND =           -2147416017,
+	CSSMERR_CSP_INVALID_ACL_EDIT_MODE =             -2147416016,
+	CSSMERR_CSP_ACL_CHANGE_FAILED =                 -2147416015,
+	CSSMERR_CSP_INVALID_NEW_ACL_ENTRY =             -2147416014,
+	CSSMERR_CSP_INVALID_NEW_ACL_OWNER =             -2147416013,
+	CSSMERR_CSP_ACL_DELETE_FAILED =                 -2147416012,
+	CSSMERR_CSP_ACL_REPLACE_FAILED =                -2147416011,
+	CSSMERR_CSP_ACL_ADD_FAILED =                    -2147416010,
 };
 
 /* CSP Error Values for Specific Data Types. */
 enum {
-	CSSMERR_CSP_INVALID_CONTEXT_HANDLE =
-		CSSM_CSP_BASE_ERROR + CSSM_ERRCODE_INVALID_CONTEXT_HANDLE,
-	CSSMERR_CSP_PRIVILEGE_NOT_GRANTED =
-		CSSM_CSP_BASE_ERROR + CSSM_ERRCODE_PRIVILEGE_NOT_GRANTED,
-	CSSMERR_CSP_INVALID_DATA =
-		CSSM_CSP_BASE_ERROR + CSSM_ERRCODE_INVALID_DATA,
-	CSSMERR_CSP_INVALID_PASSTHROUGH_ID =
-		CSSM_CSP_BASE_ERROR + CSSM_ERRCODE_INVALID_PASSTHROUGH_ID,
-	CSSMERR_CSP_INVALID_CRYPTO_DATA =
-		CSSM_CSP_BASE_ERROR + CSSM_ERRCODE_INVALID_CRYPTO_DATA
+	CSSMERR_CSP_INVALID_CONTEXT_HANDLE =            -2147416000,
+	CSSMERR_CSP_PRIVILEGE_NOT_GRANTED =             -2147415989,
+	CSSMERR_CSP_INVALID_DATA =                      -2147415994,
+	CSSMERR_CSP_INVALID_PASSTHROUGH_ID =            -2147415978,
+	CSSMERR_CSP_INVALID_CRYPTO_DATA =               -2147415976,
 };
 
 /* CSP Module-Specific Error Values */
@@ -331,488 +273,375 @@
 	/* General CSP Error Values */
 	CSSM_CSP_BASE_CSP_ERROR =
 		CSSM_CSP_BASE_ERROR + CSSM_ERRORCODE_COMMON_EXTENT,
-	CSSMERR_CSP_INPUT_LENGTH_ERROR =				CSSM_CSP_BASE_CSP_ERROR + 1,
-	CSSMERR_CSP_OUTPUT_LENGTH_ERROR =				CSSM_CSP_BASE_CSP_ERROR + 2,
-	CSSMERR_CSP_PRIVILEGE_NOT_SUPPORTED =			CSSM_CSP_BASE_CSP_ERROR + 3,
-	CSSMERR_CSP_DEVICE_ERROR =						CSSM_CSP_BASE_CSP_ERROR + 4,
-	CSSMERR_CSP_DEVICE_MEMORY_ERROR =				CSSM_CSP_BASE_CSP_ERROR + 5,
-	CSSMERR_CSP_ATTACH_HANDLE_BUSY =				CSSM_CSP_BASE_CSP_ERROR + 6,
-	CSSMERR_CSP_NOT_LOGGED_IN =						CSSM_CSP_BASE_CSP_ERROR + 7,
-	CSSMERR_CSP_INVALID_KEY =						CSSM_CSP_BASE_CSP_ERROR + 16,
-	CSSMERR_CSP_INVALID_KEY_REFERENCE =				CSSM_CSP_BASE_CSP_ERROR + 17,
-	CSSMERR_CSP_INVALID_KEY_CLASS =					CSSM_CSP_BASE_CSP_ERROR + 18,
-	CSSMERR_CSP_ALGID_MISMATCH =					CSSM_CSP_BASE_CSP_ERROR + 19,
-	CSSMERR_CSP_KEY_USAGE_INCORRECT =				CSSM_CSP_BASE_CSP_ERROR + 20,
-	CSSMERR_CSP_KEY_BLOB_TYPE_INCORRECT =			CSSM_CSP_BASE_CSP_ERROR + 21,
-	CSSMERR_CSP_KEY_HEADER_INCONSISTENT =			CSSM_CSP_BASE_CSP_ERROR + 22,
-	CSSMERR_CSP_UNSUPPORTED_KEY_FORMAT =			CSSM_CSP_BASE_CSP_ERROR + 23,
-	CSSMERR_CSP_UNSUPPORTED_KEY_SIZE =				CSSM_CSP_BASE_CSP_ERROR + 24,
-	CSSMERR_CSP_INVALID_KEY_POINTER =				CSSM_CSP_BASE_CSP_ERROR + 25,
-	CSSMERR_CSP_INVALID_KEYUSAGE_MASK =				CSSM_CSP_BASE_CSP_ERROR + 26,
-	CSSMERR_CSP_UNSUPPORTED_KEYUSAGE_MASK =			CSSM_CSP_BASE_CSP_ERROR + 27,
-	CSSMERR_CSP_INVALID_KEYATTR_MASK =				CSSM_CSP_BASE_CSP_ERROR + 28,
-	CSSMERR_CSP_UNSUPPORTED_KEYATTR_MASK =			CSSM_CSP_BASE_CSP_ERROR + 29,
-	CSSMERR_CSP_INVALID_KEY_LABEL =					CSSM_CSP_BASE_CSP_ERROR + 30,
-	CSSMERR_CSP_UNSUPPORTED_KEY_LABEL =				CSSM_CSP_BASE_CSP_ERROR + 31,
-	CSSMERR_CSP_INVALID_KEY_FORMAT =				CSSM_CSP_BASE_CSP_ERROR + 32,
-
-	/* CSP Vector of Buffers Error Values. */
-	CSSMERR_CSP_INVALID_DATA_COUNT =				CSSM_CSP_BASE_CSP_ERROR + 40,
-	CSSMERR_CSP_VECTOR_OF_BUFS_UNSUPPORTED =		CSSM_CSP_BASE_CSP_ERROR + 41,
-	CSSMERR_CSP_INVALID_INPUT_VECTOR =				CSSM_CSP_BASE_CSP_ERROR + 42,
-	CSSMERR_CSP_INVALID_OUTPUT_VECTOR =				CSSM_CSP_BASE_CSP_ERROR + 43,
-
-	/* CSP Cryptographic Context Error Values. */
-	CSSMERR_CSP_INVALID_CONTEXT =					CSSM_CSP_BASE_CSP_ERROR + 48,
-	CSSMERR_CSP_INVALID_ALGORITHM =					CSSM_CSP_BASE_CSP_ERROR + 49,
-	CSSMERR_CSP_INVALID_ATTR_KEY = 					CSSM_CSP_BASE_CSP_ERROR + 54,
-	CSSMERR_CSP_MISSING_ATTR_KEY = 					CSSM_CSP_BASE_CSP_ERROR + 55,
-	CSSMERR_CSP_INVALID_ATTR_INIT_VECTOR = 			CSSM_CSP_BASE_CSP_ERROR + 56,
-	CSSMERR_CSP_MISSING_ATTR_INIT_VECTOR = 			CSSM_CSP_BASE_CSP_ERROR + 57,
-	CSSMERR_CSP_INVALID_ATTR_SALT = 				CSSM_CSP_BASE_CSP_ERROR + 58,
-	CSSMERR_CSP_MISSING_ATTR_SALT = 				CSSM_CSP_BASE_CSP_ERROR + 59,
-	CSSMERR_CSP_INVALID_ATTR_PADDING = 				CSSM_CSP_BASE_CSP_ERROR + 60,
-	CSSMERR_CSP_MISSING_ATTR_PADDING = 				CSSM_CSP_BASE_CSP_ERROR + 61,
-	CSSMERR_CSP_INVALID_ATTR_RANDOM = 				CSSM_CSP_BASE_CSP_ERROR + 62,
-	CSSMERR_CSP_MISSING_ATTR_RANDOM = 				CSSM_CSP_BASE_CSP_ERROR + 63,
-	CSSMERR_CSP_INVALID_ATTR_SEED = 				CSSM_CSP_BASE_CSP_ERROR + 64,
-	CSSMERR_CSP_MISSING_ATTR_SEED = 				CSSM_CSP_BASE_CSP_ERROR + 65,
-	CSSMERR_CSP_INVALID_ATTR_PASSPHRASE = 			CSSM_CSP_BASE_CSP_ERROR + 66,
-	CSSMERR_CSP_MISSING_ATTR_PASSPHRASE = 			CSSM_CSP_BASE_CSP_ERROR + 67,
-	CSSMERR_CSP_INVALID_ATTR_KEY_LENGTH = 			CSSM_CSP_BASE_CSP_ERROR + 68,
-	CSSMERR_CSP_MISSING_ATTR_KEY_LENGTH = 			CSSM_CSP_BASE_CSP_ERROR + 69,
-	CSSMERR_CSP_INVALID_ATTR_BLOCK_SIZE = 			CSSM_CSP_BASE_CSP_ERROR + 70,
-	CSSMERR_CSP_MISSING_ATTR_BLOCK_SIZE = 			CSSM_CSP_BASE_CSP_ERROR + 71,
-	CSSMERR_CSP_INVALID_ATTR_OUTPUT_SIZE = 			CSSM_CSP_BASE_CSP_ERROR + 100,
-	CSSMERR_CSP_MISSING_ATTR_OUTPUT_SIZE = 			CSSM_CSP_BASE_CSP_ERROR + 101,
-	CSSMERR_CSP_INVALID_ATTR_ROUNDS = 				CSSM_CSP_BASE_CSP_ERROR + 102,
-	CSSMERR_CSP_MISSING_ATTR_ROUNDS = 				CSSM_CSP_BASE_CSP_ERROR + 103,
-	CSSMERR_CSP_INVALID_ATTR_ALG_PARAMS = 			CSSM_CSP_BASE_CSP_ERROR + 104,
-	CSSMERR_CSP_MISSING_ATTR_ALG_PARAMS = 			CSSM_CSP_BASE_CSP_ERROR + 105,
-	CSSMERR_CSP_INVALID_ATTR_LABEL = 				CSSM_CSP_BASE_CSP_ERROR + 106,
-	CSSMERR_CSP_MISSING_ATTR_LABEL = 				CSSM_CSP_BASE_CSP_ERROR + 107,
-	CSSMERR_CSP_INVALID_ATTR_KEY_TYPE = 			CSSM_CSP_BASE_CSP_ERROR + 108,
-	CSSMERR_CSP_MISSING_ATTR_KEY_TYPE = 			CSSM_CSP_BASE_CSP_ERROR + 109,
-	CSSMERR_CSP_INVALID_ATTR_MODE = 				CSSM_CSP_BASE_CSP_ERROR + 110,
-	CSSMERR_CSP_MISSING_ATTR_MODE = 				CSSM_CSP_BASE_CSP_ERROR + 111,
-	CSSMERR_CSP_INVALID_ATTR_EFFECTIVE_BITS = 		CSSM_CSP_BASE_CSP_ERROR + 112,
-	CSSMERR_CSP_MISSING_ATTR_EFFECTIVE_BITS = 		CSSM_CSP_BASE_CSP_ERROR + 113,
-	CSSMERR_CSP_INVALID_ATTR_START_DATE = 			CSSM_CSP_BASE_CSP_ERROR + 114,
-	CSSMERR_CSP_MISSING_ATTR_START_DATE = 			CSSM_CSP_BASE_CSP_ERROR + 115,
-	CSSMERR_CSP_INVALID_ATTR_END_DATE = 			CSSM_CSP_BASE_CSP_ERROR + 116,
-	CSSMERR_CSP_MISSING_ATTR_END_DATE = 			CSSM_CSP_BASE_CSP_ERROR + 117,
-	CSSMERR_CSP_INVALID_ATTR_VERSION = 				CSSM_CSP_BASE_CSP_ERROR + 118,
-	CSSMERR_CSP_MISSING_ATTR_VERSION = 				CSSM_CSP_BASE_CSP_ERROR + 119,
-	CSSMERR_CSP_INVALID_ATTR_PRIME = 				CSSM_CSP_BASE_CSP_ERROR + 120,
-	CSSMERR_CSP_MISSING_ATTR_PRIME = 				CSSM_CSP_BASE_CSP_ERROR + 121,
-	CSSMERR_CSP_INVALID_ATTR_BASE = 				CSSM_CSP_BASE_CSP_ERROR + 122,
-	CSSMERR_CSP_MISSING_ATTR_BASE = 				CSSM_CSP_BASE_CSP_ERROR + 123,
-	CSSMERR_CSP_INVALID_ATTR_SUBPRIME = 			CSSM_CSP_BASE_CSP_ERROR + 124,
-	CSSMERR_CSP_MISSING_ATTR_SUBPRIME = 			CSSM_CSP_BASE_CSP_ERROR + 125,
-	CSSMERR_CSP_INVALID_ATTR_ITERATION_COUNT = 		CSSM_CSP_BASE_CSP_ERROR + 126,
-	CSSMERR_CSP_MISSING_ATTR_ITERATION_COUNT = 		CSSM_CSP_BASE_CSP_ERROR + 127,
-	CSSMERR_CSP_INVALID_ATTR_DL_DB_HANDLE = 		CSSM_CSP_BASE_CSP_ERROR + 128,
-	CSSMERR_CSP_MISSING_ATTR_DL_DB_HANDLE = 		CSSM_CSP_BASE_CSP_ERROR + 129,
-	CSSMERR_CSP_INVALID_ATTR_ACCESS_CREDENTIALS = 	CSSM_CSP_BASE_CSP_ERROR + 130,
-	CSSMERR_CSP_MISSING_ATTR_ACCESS_CREDENTIALS = 	CSSM_CSP_BASE_CSP_ERROR + 131,
-	CSSMERR_CSP_INVALID_ATTR_PUBLIC_KEY_FORMAT = 	CSSM_CSP_BASE_CSP_ERROR + 132,
-	CSSMERR_CSP_MISSING_ATTR_PUBLIC_KEY_FORMAT = 	CSSM_CSP_BASE_CSP_ERROR + 133,
-	CSSMERR_CSP_INVALID_ATTR_PRIVATE_KEY_FORMAT = 	CSSM_CSP_BASE_CSP_ERROR + 134,
-	CSSMERR_CSP_MISSING_ATTR_PRIVATE_KEY_FORMAT = 	CSSM_CSP_BASE_CSP_ERROR + 135,
-	CSSMERR_CSP_INVALID_ATTR_SYMMETRIC_KEY_FORMAT = CSSM_CSP_BASE_CSP_ERROR + 136,
-	CSSMERR_CSP_MISSING_ATTR_SYMMETRIC_KEY_FORMAT = CSSM_CSP_BASE_CSP_ERROR + 137,
-	CSSMERR_CSP_INVALID_ATTR_WRAPPED_KEY_FORMAT = 	CSSM_CSP_BASE_CSP_ERROR + 138,
-	CSSMERR_CSP_MISSING_ATTR_WRAPPED_KEY_FORMAT = 	CSSM_CSP_BASE_CSP_ERROR + 139,
-
-	/* CSP Staged Cryptographic API Error Values. */
-	CSSMERR_CSP_STAGED_OPERATION_IN_PROGRESS =		CSSM_CSP_BASE_CSP_ERROR + 72,
-	CSSMERR_CSP_STAGED_OPERATION_NOT_STARTED =		CSSM_CSP_BASE_CSP_ERROR + 73,
-	CSSMERR_CSP_VERIFY_FAILED =						CSSM_CSP_BASE_CSP_ERROR + 74,
-	CSSMERR_CSP_INVALID_SIGNATURE =					CSSM_CSP_BASE_CSP_ERROR + 75,
-	CSSMERR_CSP_QUERY_SIZE_UNKNOWN =				CSSM_CSP_BASE_CSP_ERROR + 76,
-	CSSMERR_CSP_BLOCK_SIZE_MISMATCH =				CSSM_CSP_BASE_CSP_ERROR + 77,
-	CSSMERR_CSP_PRIVATE_KEY_NOT_FOUND =				CSSM_CSP_BASE_CSP_ERROR + 78,
-	CSSMERR_CSP_PUBLIC_KEY_INCONSISTENT =			CSSM_CSP_BASE_CSP_ERROR + 79,
-	CSSMERR_CSP_DEVICE_VERIFY_FAILED =				CSSM_CSP_BASE_CSP_ERROR + 80,
-	CSSMERR_CSP_INVALID_LOGIN_NAME =				CSSM_CSP_BASE_CSP_ERROR + 81,
-	CSSMERR_CSP_ALREADY_LOGGED_IN =					CSSM_CSP_BASE_CSP_ERROR + 82,
-	CSSMERR_CSP_PRIVATE_KEY_ALREADY_EXISTS =		CSSM_CSP_BASE_CSP_ERROR + 83,
-	CSSMERR_CSP_KEY_LABEL_ALREADY_EXISTS =			CSSM_CSP_BASE_CSP_ERROR + 84,
-	CSSMERR_CSP_INVALID_DIGEST_ALGORITHM =			CSSM_CSP_BASE_CSP_ERROR + 85,
-	CSSMERR_CSP_CRYPTO_DATA_CALLBACK_FAILED =		CSSM_CSP_BASE_CSP_ERROR + 86
+	CSSMERR_CSP_INPUT_LENGTH_ERROR =				-2147415807,
+	CSSMERR_CSP_OUTPUT_LENGTH_ERROR =				-2147415806,
+	CSSMERR_CSP_PRIVILEGE_NOT_SUPPORTED =			-2147415805,
+	CSSMERR_CSP_DEVICE_ERROR =						-2147415804,
+	CSSMERR_CSP_DEVICE_MEMORY_ERROR =				-2147415803,
+	CSSMERR_CSP_ATTACH_HANDLE_BUSY =				-2147415802,
+	CSSMERR_CSP_NOT_LOGGED_IN =						-2147415801,
+	CSSMERR_CSP_INVALID_KEY =						-2147415792,
+	CSSMERR_CSP_INVALID_KEY_REFERENCE =				-2147415791,
+	CSSMERR_CSP_INVALID_KEY_CLASS =					-2147415790,
+	CSSMERR_CSP_ALGID_MISMATCH =					-2147415789,
+	CSSMERR_CSP_KEY_USAGE_INCORRECT =				-2147415788,
+	CSSMERR_CSP_KEY_BLOB_TYPE_INCORRECT =			-2147415787,
+	CSSMERR_CSP_KEY_HEADER_INCONSISTENT =			-2147415786,
+	CSSMERR_CSP_UNSUPPORTED_KEY_FORMAT =			-2147415785,
+	CSSMERR_CSP_UNSUPPORTED_KEY_SIZE =				-2147415784,
+	CSSMERR_CSP_INVALID_KEY_POINTER =				-2147415783,
+	CSSMERR_CSP_INVALID_KEYUSAGE_MASK =				-2147415782,
+	CSSMERR_CSP_UNSUPPORTED_KEYUSAGE_MASK =			-2147415781,
+	CSSMERR_CSP_INVALID_KEYATTR_MASK =				-2147415780,
+	CSSMERR_CSP_UNSUPPORTED_KEYATTR_MASK =			-2147415779,
+	CSSMERR_CSP_INVALID_KEY_LABEL =					-2147415778,
+	CSSMERR_CSP_UNSUPPORTED_KEY_LABEL =				-2147415777,
+	CSSMERR_CSP_INVALID_KEY_FORMAT =				-2147415776,
+
+	CSSMERR_CSP_INVALID_DATA_COUNT =				-2147415768,
+	CSSMERR_CSP_VECTOR_OF_BUFS_UNSUPPORTED =		-2147415767,
+	CSSMERR_CSP_INVALID_INPUT_VECTOR =				-2147415766,
+	CSSMERR_CSP_INVALID_OUTPUT_VECTOR =				-2147415765,
+
+	CSSMERR_CSP_INVALID_CONTEXT =					-2147415760,
+	CSSMERR_CSP_INVALID_ALGORITHM =					-2147415759,
+	CSSMERR_CSP_INVALID_ATTR_KEY = 					-2147415754,
+	CSSMERR_CSP_MISSING_ATTR_KEY = 					-2147415753,
+	CSSMERR_CSP_INVALID_ATTR_INIT_VECTOR = 			-2147415752,
+	CSSMERR_CSP_MISSING_ATTR_INIT_VECTOR = 			-2147415751,
+	CSSMERR_CSP_INVALID_ATTR_SALT = 				-2147415750,
+	CSSMERR_CSP_MISSING_ATTR_SALT = 				-2147415749,
+	CSSMERR_CSP_INVALID_ATTR_PADDING = 				-2147415748,
+	CSSMERR_CSP_MISSING_ATTR_PADDING = 				-2147415747,
+	CSSMERR_CSP_INVALID_ATTR_RANDOM = 				-2147415746,
+	CSSMERR_CSP_MISSING_ATTR_RANDOM = 				-2147415745,
+	CSSMERR_CSP_INVALID_ATTR_SEED = 				-2147415744,
+	CSSMERR_CSP_MISSING_ATTR_SEED = 				-2147415743,
+	CSSMERR_CSP_INVALID_ATTR_PASSPHRASE = 			-2147415742,
+	CSSMERR_CSP_MISSING_ATTR_PASSPHRASE = 			-2147415741,
+	CSSMERR_CSP_INVALID_ATTR_KEY_LENGTH = 			-2147415740,
+	CSSMERR_CSP_MISSING_ATTR_KEY_LENGTH = 			-2147415739,
+	CSSMERR_CSP_INVALID_ATTR_BLOCK_SIZE = 			-2147415738,
+	CSSMERR_CSP_MISSING_ATTR_BLOCK_SIZE = 			-2147415737,
+	CSSMERR_CSP_INVALID_ATTR_OUTPUT_SIZE = 			-2147415708,
+	CSSMERR_CSP_MISSING_ATTR_OUTPUT_SIZE = 			-2147415707,
+	CSSMERR_CSP_INVALID_ATTR_ROUNDS = 				-2147415706,
+	CSSMERR_CSP_MISSING_ATTR_ROUNDS = 				-2147415705,
+	CSSMERR_CSP_INVALID_ATTR_ALG_PARAMS = 			-2147415704,
+	CSSMERR_CSP_MISSING_ATTR_ALG_PARAMS = 			-2147415703,
+	CSSMERR_CSP_INVALID_ATTR_LABEL = 				-2147415702,
+	CSSMERR_CSP_MISSING_ATTR_LABEL = 				-2147415701,
+	CSSMERR_CSP_INVALID_ATTR_KEY_TYPE = 			-2147415700,
+	CSSMERR_CSP_MISSING_ATTR_KEY_TYPE = 			-2147415699,
+	CSSMERR_CSP_INVALID_ATTR_MODE = 				-2147415698,
+	CSSMERR_CSP_MISSING_ATTR_MODE = 				-2147415697,
+	CSSMERR_CSP_INVALID_ATTR_EFFECTIVE_BITS = 		-2147415696,
+	CSSMERR_CSP_MISSING_ATTR_EFFECTIVE_BITS = 		-2147415695,
+	CSSMERR_CSP_INVALID_ATTR_START_DATE = 			-2147415694,
+	CSSMERR_CSP_MISSING_ATTR_START_DATE = 			-2147415693,
+	CSSMERR_CSP_INVALID_ATTR_END_DATE = 			-2147415692,
+	CSSMERR_CSP_MISSING_ATTR_END_DATE = 			-2147415691,
+	CSSMERR_CSP_INVALID_ATTR_VERSION = 				-2147415690,
+	CSSMERR_CSP_MISSING_ATTR_VERSION = 				-2147415689,
+	CSSMERR_CSP_INVALID_ATTR_PRIME = 				-2147415688,
+	CSSMERR_CSP_MISSING_ATTR_PRIME = 				-2147415687,
+	CSSMERR_CSP_INVALID_ATTR_BASE = 				-2147415686,
+	CSSMERR_CSP_MISSING_ATTR_BASE = 				-2147415685,
+	CSSMERR_CSP_INVALID_ATTR_SUBPRIME = 			-2147415684,
+	CSSMERR_CSP_MISSING_ATTR_SUBPRIME = 			-2147415683,
+	CSSMERR_CSP_INVALID_ATTR_ITERATION_COUNT = 		-2147415682,
+	CSSMERR_CSP_MISSING_ATTR_ITERATION_COUNT = 		-2147415681,
+	CSSMERR_CSP_INVALID_ATTR_DL_DB_HANDLE = 		-2147415680,
+	CSSMERR_CSP_MISSING_ATTR_DL_DB_HANDLE = 		-2147415679,
+	CSSMERR_CSP_INVALID_ATTR_ACCESS_CREDENTIALS = 	-2147415678,
+	CSSMERR_CSP_MISSING_ATTR_ACCESS_CREDENTIALS = 	-2147415677,
+	CSSMERR_CSP_INVALID_ATTR_PUBLIC_KEY_FORMAT = 	-2147415676,
+	CSSMERR_CSP_MISSING_ATTR_PUBLIC_KEY_FORMAT = 	-2147415675,
+	CSSMERR_CSP_INVALID_ATTR_PRIVATE_KEY_FORMAT = 	-2147415674,
+	CSSMERR_CSP_MISSING_ATTR_PRIVATE_KEY_FORMAT = 	-2147415673,
+	CSSMERR_CSP_INVALID_ATTR_SYMMETRIC_KEY_FORMAT = -2147415672,
+	CSSMERR_CSP_MISSING_ATTR_SYMMETRIC_KEY_FORMAT = -2147415671,
+	CSSMERR_CSP_INVALID_ATTR_WRAPPED_KEY_FORMAT = 	-2147415670,
+	CSSMERR_CSP_MISSING_ATTR_WRAPPED_KEY_FORMAT = 	-2147415669,
+
+	CSSMERR_CSP_STAGED_OPERATION_IN_PROGRESS =		-2147415736,
+	CSSMERR_CSP_STAGED_OPERATION_NOT_STARTED =		-2147415735,
+	CSSMERR_CSP_VERIFY_FAILED =						-2147415734,
+	CSSMERR_CSP_INVALID_SIGNATURE =					-2147415733,
+	CSSMERR_CSP_QUERY_SIZE_UNKNOWN =				-2147415732,
+	CSSMERR_CSP_BLOCK_SIZE_MISMATCH =				-2147415731,
+	CSSMERR_CSP_PRIVATE_KEY_NOT_FOUND =				-2147415730,
+	CSSMERR_CSP_PUBLIC_KEY_INCONSISTENT =			-2147415729,
+	CSSMERR_CSP_DEVICE_VERIFY_FAILED =				-2147415728,
+	CSSMERR_CSP_INVALID_LOGIN_NAME =				-2147415727,
+	CSSMERR_CSP_ALREADY_LOGGED_IN =					-2147415726,
+	CSSMERR_CSP_PRIVATE_KEY_ALREADY_EXISTS =		-2147415725,
+	CSSMERR_CSP_KEY_LABEL_ALREADY_EXISTS =			-2147415724,
+	CSSMERR_CSP_INVALID_DIGEST_ALGORITHM =			-2147415723,
+	CSSMERR_CSP_CRYPTO_DATA_CALLBACK_FAILED =		-2147415722,
 };
 
 
 /* TP Error Values Derived from Common Error Codes For All Module Types. */
 enum {
-	CSSMERR_TP_INTERNAL_ERROR =
-		CSSM_TP_BASE_ERROR + CSSM_ERRCODE_INTERNAL_ERROR,
-	CSSMERR_TP_MEMORY_ERROR =
-		CSSM_TP_BASE_ERROR + CSSM_ERRCODE_MEMORY_ERROR,
-	CSSMERR_TP_MDS_ERROR =
-		CSSM_TP_BASE_ERROR + CSSM_ERRCODE_MDS_ERROR,
-	CSSMERR_TP_INVALID_POINTER =
-		CSSM_TP_BASE_ERROR + CSSM_ERRCODE_INVALID_POINTER,
-	CSSMERR_TP_INVALID_INPUT_POINTER =
-		CSSM_TP_BASE_ERROR + CSSM_ERRCODE_INVALID_INPUT_POINTER,
-	CSSMERR_TP_INVALID_OUTPUT_POINTER =
-		CSSM_TP_BASE_ERROR + CSSM_ERRCODE_INVALID_OUTPUT_POINTER,
-	CSSMERR_TP_FUNCTION_NOT_IMPLEMENTED =
-		CSSM_TP_BASE_ERROR + CSSM_ERRCODE_FUNCTION_NOT_IMPLEMENTED,
-	CSSMERR_TP_SELF_CHECK_FAILED =
-		CSSM_TP_BASE_ERROR + CSSM_ERRCODE_SELF_CHECK_FAILED,
-	CSSMERR_TP_OS_ACCESS_DENIED =
-		CSSM_TP_BASE_ERROR + CSSM_ERRCODE_OS_ACCESS_DENIED,
-	CSSMERR_TP_FUNCTION_FAILED =
-		CSSM_TP_BASE_ERROR + CSSM_ERRCODE_FUNCTION_FAILED,
-	CSSMERR_TP_INVALID_CONTEXT_HANDLE =
-		CSSM_TP_BASE_ERROR + CSSM_ERRCODE_INVALID_CONTEXT_HANDLE,
-	CSSMERR_TP_INVALID_DATA =
-		CSSM_TP_BASE_ERROR + CSSM_ERRCODE_INVALID_DATA,
-	CSSMERR_TP_INVALID_DB_LIST =
-		CSSM_TP_BASE_ERROR + CSSM_ERRCODE_INVALID_DB_LIST,
-	CSSMERR_TP_INVALID_CERTGROUP_POINTER =
-		CSSM_TP_BASE_ERROR + CSSM_ERRCODE_INVALID_CERTGROUP_POINTER,
-	CSSMERR_TP_INVALID_CERT_POINTER =
-		CSSM_TP_BASE_ERROR + CSSM_ERRCODE_INVALID_CERT_POINTER,
-	CSSMERR_TP_INVALID_CRL_POINTER =
-		CSSM_TP_BASE_ERROR + CSSM_ERRCODE_INVALID_CRL_POINTER,
-	CSSMERR_TP_INVALID_FIELD_POINTER =
-		CSSM_TP_BASE_ERROR + CSSM_ERRCODE_INVALID_FIELD_POINTER,
-	CSSMERR_TP_INVALID_NETWORK_ADDR =
-		CSSM_TP_BASE_ERROR + CSSM_ERRCODE_INVALID_NETWORK_ADDR,
-	CSSMERR_TP_CRL_ALREADY_SIGNED =
-		CSSM_TP_BASE_ERROR + CSSM_ERRCODE_CRL_ALREADY_SIGNED,
-	CSSMERR_TP_INVALID_NUMBER_OF_FIELDS =
-		CSSM_TP_BASE_ERROR + CSSM_ERRCODE_INVALID_NUMBER_OF_FIELDS,
-	CSSMERR_TP_VERIFICATION_FAILURE =
-		CSSM_TP_BASE_ERROR + CSSM_ERRCODE_VERIFICATION_FAILURE,
-	CSSMERR_TP_INVALID_DB_HANDLE =
-		CSSM_TP_BASE_ERROR + CSSM_ERRCODE_INVALID_DB_HANDLE,
-	CSSMERR_TP_UNKNOWN_FORMAT =
-		CSSM_TP_BASE_ERROR + CSSM_ERRCODE_UNKNOWN_FORMAT,
-	CSSMERR_TP_UNKNOWN_TAG =
-		CSSM_TP_BASE_ERROR + CSSM_ERRCODE_UNKNOWN_TAG,
-	CSSMERR_TP_INVALID_PASSTHROUGH_ID =
-		CSSM_TP_BASE_ERROR + CSSM_ERRCODE_INVALID_PASSTHROUGH_ID,
-	CSSMERR_TP_INVALID_CSP_HANDLE =
-		CSSM_TP_BASE_ERROR + CSSM_ERRCODE_INVALID_CSP_HANDLE,
-	CSSMERR_TP_INVALID_DL_HANDLE =
-		CSSM_TP_BASE_ERROR + CSSM_ERRCODE_INVALID_DL_HANDLE,
-	CSSMERR_TP_INVALID_CL_HANDLE =
-		CSSM_TP_BASE_ERROR + CSSM_ERRCODE_INVALID_CL_HANDLE,
-	CSSMERR_TP_INVALID_DB_LIST_POINTER =
-		CSSM_TP_BASE_ERROR + CSSM_ERRCODE_INVALID_DB_LIST_POINTER
+	CSSMERR_TP_INTERNAL_ERROR =                 -2147409919,
+	CSSMERR_TP_MEMORY_ERROR =                   -2147409918,
+	CSSMERR_TP_MDS_ERROR =                      -2147409917,
+	CSSMERR_TP_INVALID_POINTER =                -2147409916,
+	CSSMERR_TP_INVALID_INPUT_POINTER =          -2147409915,
+	CSSMERR_TP_INVALID_OUTPUT_POINTER =         -2147409914,
+	CSSMERR_TP_FUNCTION_NOT_IMPLEMENTED =       -2147409913,
+	CSSMERR_TP_SELF_CHECK_FAILED =              -2147409912,
+	CSSMERR_TP_OS_ACCESS_DENIED =               -2147409911,
+	CSSMERR_TP_FUNCTION_FAILED =                -2147409910,
+	CSSMERR_TP_INVALID_CONTEXT_HANDLE =         -2147409856,
+	CSSMERR_TP_INVALID_DATA =                   -2147409850,
+	CSSMERR_TP_INVALID_DB_LIST =                -2147409844,
+	CSSMERR_TP_INVALID_CERTGROUP_POINTER =      -2147409854,
+	CSSMERR_TP_INVALID_CERT_POINTER =           -2147409853,
+	CSSMERR_TP_INVALID_CRL_POINTER =            -2147409852,
+	CSSMERR_TP_INVALID_FIELD_POINTER =          -2147409851,
+	CSSMERR_TP_INVALID_NETWORK_ADDR =           -2147409833,
+	CSSMERR_TP_CRL_ALREADY_SIGNED =             -2147409849,
+	CSSMERR_TP_INVALID_NUMBER_OF_FIELDS =       -2147409848,
+	CSSMERR_TP_VERIFICATION_FAILURE =           -2147409847,
+	CSSMERR_TP_INVALID_DB_HANDLE =              -2147409846,
+	CSSMERR_TP_UNKNOWN_FORMAT =                 -2147409842,
+	CSSMERR_TP_UNKNOWN_TAG =                    -2147409841,
+	CSSMERR_TP_INVALID_PASSTHROUGH_ID =         -2147409834,
+	CSSMERR_TP_INVALID_CSP_HANDLE =             -2147409840,
+	CSSMERR_TP_INVALID_DL_HANDLE =              -2147409839,
+	CSSMERR_TP_INVALID_CL_HANDLE =              -2147409838,
+	CSSMERR_TP_INVALID_DB_LIST_POINTER =        -2147409843,
 };
 
 /* TP Module-Specific Error Values */
 enum {
 	CSSM_TP_BASE_TP_ERROR =
 		CSSM_TP_BASE_ERROR + CSSM_ERRORCODE_COMMON_EXTENT,
-	CSSMERR_TP_INVALID_CALLERAUTH_CONTEXT_POINTER =	CSSM_TP_BASE_TP_ERROR + 1,
-	CSSMERR_TP_INVALID_IDENTIFIER_POINTER =			CSSM_TP_BASE_TP_ERROR + 2,
-	CSSMERR_TP_INVALID_KEYCACHE_HANDLE =			CSSM_TP_BASE_TP_ERROR + 3,
-	CSSMERR_TP_INVALID_CERTGROUP =					CSSM_TP_BASE_TP_ERROR + 4,
-	CSSMERR_TP_INVALID_CRLGROUP =					CSSM_TP_BASE_TP_ERROR + 5,
-	CSSMERR_TP_INVALID_CRLGROUP_POINTER =			CSSM_TP_BASE_TP_ERROR + 6,
-	CSSMERR_TP_AUTHENTICATION_FAILED =				CSSM_TP_BASE_TP_ERROR + 7,
-	CSSMERR_TP_CERTGROUP_INCOMPLETE =				CSSM_TP_BASE_TP_ERROR + 8,
-	CSSMERR_TP_CERTIFICATE_CANT_OPERATE =			CSSM_TP_BASE_TP_ERROR + 9,
-	CSSMERR_TP_CERT_EXPIRED =						CSSM_TP_BASE_TP_ERROR + 10,
-	CSSMERR_TP_CERT_NOT_VALID_YET =					CSSM_TP_BASE_TP_ERROR + 11,
-	CSSMERR_TP_CERT_REVOKED =						CSSM_TP_BASE_TP_ERROR + 12,
-	CSSMERR_TP_CERT_SUSPENDED =						CSSM_TP_BASE_TP_ERROR + 13,
-	CSSMERR_TP_INSUFFICIENT_CREDENTIALS =			CSSM_TP_BASE_TP_ERROR + 14,
-	CSSMERR_TP_INVALID_ACTION =						CSSM_TP_BASE_TP_ERROR + 15,
-	CSSMERR_TP_INVALID_ACTION_DATA =				CSSM_TP_BASE_TP_ERROR + 16,
-	CSSMERR_TP_INVALID_ANCHOR_CERT =				CSSM_TP_BASE_TP_ERROR + 18,
-	CSSMERR_TP_INVALID_AUTHORITY =					CSSM_TP_BASE_TP_ERROR + 19,
-	CSSMERR_TP_VERIFY_ACTION_FAILED =				CSSM_TP_BASE_TP_ERROR + 20,
-	CSSMERR_TP_INVALID_CERTIFICATE =				CSSM_TP_BASE_TP_ERROR + 21,
-	CSSMERR_TP_INVALID_CERT_AUTHORITY =				CSSM_TP_BASE_TP_ERROR + 22,
-	CSSMERR_TP_INVALID_CRL_AUTHORITY =				CSSM_TP_BASE_TP_ERROR + 23,
-	CSSMERR_TP_INVALID_CRL_ENCODING =				CSSM_TP_BASE_TP_ERROR + 24,
-	CSSMERR_TP_INVALID_CRL_TYPE =					CSSM_TP_BASE_TP_ERROR + 25,
-	CSSMERR_TP_INVALID_CRL =						CSSM_TP_BASE_TP_ERROR + 26,
-	CSSMERR_TP_INVALID_FORM_TYPE =					CSSM_TP_BASE_TP_ERROR + 27,
-	CSSMERR_TP_INVALID_ID =							CSSM_TP_BASE_TP_ERROR + 28,
-	CSSMERR_TP_INVALID_IDENTIFIER =					CSSM_TP_BASE_TP_ERROR + 29,
-	CSSMERR_TP_INVALID_INDEX =						CSSM_TP_BASE_TP_ERROR + 30,
-	CSSMERR_TP_INVALID_NAME =						CSSM_TP_BASE_TP_ERROR + 31,
-	CSSMERR_TP_INVALID_POLICY_IDENTIFIERS =			CSSM_TP_BASE_TP_ERROR + 32,
-	CSSMERR_TP_INVALID_TIMESTRING =					CSSM_TP_BASE_TP_ERROR + 33,
-	CSSMERR_TP_INVALID_REASON =						CSSM_TP_BASE_TP_ERROR + 34,
-	CSSMERR_TP_INVALID_REQUEST_INPUTS =				CSSM_TP_BASE_TP_ERROR + 35,
-	CSSMERR_TP_INVALID_RESPONSE_VECTOR =			CSSM_TP_BASE_TP_ERROR + 36,
-	CSSMERR_TP_INVALID_SIGNATURE =					CSSM_TP_BASE_TP_ERROR + 37,
-	CSSMERR_TP_INVALID_STOP_ON_POLICY =				CSSM_TP_BASE_TP_ERROR + 38,
-	CSSMERR_TP_INVALID_CALLBACK =					CSSM_TP_BASE_TP_ERROR + 39,
-	CSSMERR_TP_INVALID_TUPLE =						CSSM_TP_BASE_TP_ERROR + 40,
-	CSSMERR_TP_NOT_SIGNER =							CSSM_TP_BASE_TP_ERROR + 41,
-	CSSMERR_TP_NOT_TRUSTED =						CSSM_TP_BASE_TP_ERROR + 42,
-	CSSMERR_TP_NO_DEFAULT_AUTHORITY =				CSSM_TP_BASE_TP_ERROR + 43,
-	CSSMERR_TP_REJECTED_FORM =						CSSM_TP_BASE_TP_ERROR + 44,
-	CSSMERR_TP_REQUEST_LOST =						CSSM_TP_BASE_TP_ERROR + 45,
-	CSSMERR_TP_REQUEST_REJECTED =					CSSM_TP_BASE_TP_ERROR + 46,
-	CSSMERR_TP_UNSUPPORTED_ADDR_TYPE =				CSSM_TP_BASE_TP_ERROR + 47,
-	CSSMERR_TP_UNSUPPORTED_SERVICE =				CSSM_TP_BASE_TP_ERROR + 48,
-	CSSMERR_TP_INVALID_TUPLEGROUP_POINTER =			CSSM_TP_BASE_TP_ERROR + 49,
-	CSSMERR_TP_INVALID_TUPLEGROUP =					CSSM_TP_BASE_TP_ERROR + 50
+	CSSMERR_TP_INVALID_CALLERAUTH_CONTEXT_POINTER =	-2147409663,
+	CSSMERR_TP_INVALID_IDENTIFIER_POINTER =			-2147409662,
+	CSSMERR_TP_INVALID_KEYCACHE_HANDLE =			-2147409661,
+	CSSMERR_TP_INVALID_CERTGROUP =					-2147409660,
+	CSSMERR_TP_INVALID_CRLGROUP =					-2147409659,
+	CSSMERR_TP_INVALID_CRLGROUP_POINTER =			-2147409658,
+	CSSMERR_TP_AUTHENTICATION_FAILED =				-2147409657,
+	CSSMERR_TP_CERTGROUP_INCOMPLETE =				-2147409656,
+	CSSMERR_TP_CERTIFICATE_CANT_OPERATE =			-2147409655,
+	CSSMERR_TP_CERT_EXPIRED =						-2147409654,
+	CSSMERR_TP_CERT_NOT_VALID_YET =					-2147409653,
+	CSSMERR_TP_CERT_REVOKED =						-2147409652,
+	CSSMERR_TP_CERT_SUSPENDED =						-2147409651,
+	CSSMERR_TP_INSUFFICIENT_CREDENTIALS =			-2147409650,
+	CSSMERR_TP_INVALID_ACTION =						-2147409649,
+	CSSMERR_TP_INVALID_ACTION_DATA =				-2147409648,
+	CSSMERR_TP_INVALID_ANCHOR_CERT =				-2147409646,
+	CSSMERR_TP_INVALID_AUTHORITY =					-2147409645,
+	CSSMERR_TP_VERIFY_ACTION_FAILED =				-2147409644,
+	CSSMERR_TP_INVALID_CERTIFICATE =				-2147409643,
+	CSSMERR_TP_INVALID_CERT_AUTHORITY =				-2147409642,
+	CSSMERR_TP_INVALID_CRL_AUTHORITY =				-2147409641,
+	CSSMERR_TP_INVALID_CRL_ENCODING =				-2147409640,
+	CSSMERR_TP_INVALID_CRL_TYPE =					-2147409639,
+	CSSMERR_TP_INVALID_CRL =						-2147409638,
+	CSSMERR_TP_INVALID_FORM_TYPE =					-2147409637,
+	CSSMERR_TP_INVALID_ID =							-2147409636,
+	CSSMERR_TP_INVALID_IDENTIFIER =					-2147409635,
+	CSSMERR_TP_INVALID_INDEX =						-2147409634,
+	CSSMERR_TP_INVALID_NAME =						-2147409633,
+	CSSMERR_TP_INVALID_POLICY_IDENTIFIERS =			-2147409632,
+	CSSMERR_TP_INVALID_TIMESTRING =					-2147409631,
+	CSSMERR_TP_INVALID_REASON =						-2147409630,
+	CSSMERR_TP_INVALID_REQUEST_INPUTS =				-2147409629,
+	CSSMERR_TP_INVALID_RESPONSE_VECTOR =			-2147409628,
+	CSSMERR_TP_INVALID_SIGNATURE =					-2147409627,
+	CSSMERR_TP_INVALID_STOP_ON_POLICY =				-2147409626,
+	CSSMERR_TP_INVALID_CALLBACK =					-2147409625,
+	CSSMERR_TP_INVALID_TUPLE =						-2147409624,
+	CSSMERR_TP_NOT_SIGNER =							-2147409623,
+	CSSMERR_TP_NOT_TRUSTED =						-2147409622,
+	CSSMERR_TP_NO_DEFAULT_AUTHORITY =				-2147409621,
+	CSSMERR_TP_REJECTED_FORM =						-2147409620,
+	CSSMERR_TP_REQUEST_LOST =						-2147409619,
+	CSSMERR_TP_REQUEST_REJECTED =					-2147409618,
+	CSSMERR_TP_UNSUPPORTED_ADDR_TYPE =				-2147409617,
+	CSSMERR_TP_UNSUPPORTED_SERVICE =				-2147409616,
+	CSSMERR_TP_INVALID_TUPLEGROUP_POINTER =			-2147409615,
+	CSSMERR_TP_INVALID_TUPLEGROUP =					-2147409614,
 };
 
 /* AC Error Values Derived from Common Error Codes For All Module Types. */
 enum {
-	CSSMERR_AC_INTERNAL_ERROR =
-		CSSM_AC_BASE_ERROR + CSSM_ERRCODE_INTERNAL_ERROR,
-	CSSMERR_AC_MEMORY_ERROR =
-		CSSM_AC_BASE_ERROR + CSSM_ERRCODE_MEMORY_ERROR,
-	CSSMERR_AC_MDS_ERROR =
-		CSSM_AC_BASE_ERROR + CSSM_ERRCODE_MDS_ERROR,
-	CSSMERR_AC_INVALID_POINTER =
-		CSSM_AC_BASE_ERROR + CSSM_ERRCODE_INVALID_POINTER,
-	CSSMERR_AC_INVALID_INPUT_POINTER =
-		CSSM_AC_BASE_ERROR + CSSM_ERRCODE_INVALID_INPUT_POINTER,
-	CSSMERR_AC_INVALID_OUTPUT_POINTER =
-		CSSM_AC_BASE_ERROR + CSSM_ERRCODE_INVALID_OUTPUT_POINTER,
-	CSSMERR_AC_FUNCTION_NOT_IMPLEMENTED =
-		CSSM_AC_BASE_ERROR + CSSM_ERRCODE_FUNCTION_NOT_IMPLEMENTED,
-	CSSMERR_AC_SELF_CHECK_FAILED =
-		CSSM_AC_BASE_ERROR + CSSM_ERRCODE_SELF_CHECK_FAILED,
-	CSSMERR_AC_OS_ACCESS_DENIED =
-		CSSM_AC_BASE_ERROR + CSSM_ERRCODE_OS_ACCESS_DENIED,
-	CSSMERR_AC_FUNCTION_FAILED =
-		CSSM_AC_BASE_ERROR + CSSM_ERRCODE_FUNCTION_FAILED,
-	CSSMERR_AC_INVALID_CONTEXT_HANDLE =
-		CSSM_AC_BASE_ERROR + CSSM_ERRCODE_INVALID_CONTEXT_HANDLE,
-	CSSMERR_AC_INVALID_DATA =
-		CSSM_AC_BASE_ERROR + CSSM_ERRCODE_INVALID_DATA,
-	CSSMERR_AC_INVALID_DB_LIST =
-		CSSM_AC_BASE_ERROR + CSSM_ERRCODE_INVALID_DB_LIST,
-	CSSMERR_AC_INVALID_PASSTHROUGH_ID =
-		CSSM_AC_BASE_ERROR + CSSM_ERRCODE_INVALID_PASSTHROUGH_ID,
-	CSSMERR_AC_INVALID_DL_HANDLE =
-		CSSM_AC_BASE_ERROR + CSSM_ERRCODE_INVALID_DL_HANDLE,
-	CSSMERR_AC_INVALID_CL_HANDLE =
-		CSSM_AC_BASE_ERROR + CSSM_ERRCODE_INVALID_CL_HANDLE,
-	CSSMERR_AC_INVALID_TP_HANDLE =
-		CSSM_AC_BASE_ERROR + CSSM_ERRCODE_INVALID_TP_HANDLE,
-	CSSMERR_AC_INVALID_DB_HANDLE =
-		CSSM_AC_BASE_ERROR + CSSM_ERRCODE_INVALID_DB_HANDLE,
-	CSSMERR_AC_INVALID_DB_LIST_POINTER =
-		CSSM_AC_BASE_ERROR + CSSM_ERRCODE_INVALID_DB_LIST_POINTER
+	CSSMERR_AC_INTERNAL_ERROR =                     -2147405823,
+	CSSMERR_AC_MEMORY_ERROR =                       -2147405822,
+	CSSMERR_AC_MDS_ERROR =                          -2147405821,
+	CSSMERR_AC_INVALID_POINTER =                    -2147405820,
+	CSSMERR_AC_INVALID_INPUT_POINTER =              -2147405819,
+	CSSMERR_AC_INVALID_OUTPUT_POINTER =             -2147405818,
+	CSSMERR_AC_FUNCTION_NOT_IMPLEMENTED =           -2147405817,
+	CSSMERR_AC_SELF_CHECK_FAILED =                  -2147405816,
+	CSSMERR_AC_OS_ACCESS_DENIED =                   -2147405815,
+	CSSMERR_AC_FUNCTION_FAILED =                    -2147405814,
+	CSSMERR_AC_INVALID_CONTEXT_HANDLE =             -2147405760,
+	CSSMERR_AC_INVALID_DATA =                       -2147405754,
+	CSSMERR_AC_INVALID_DB_LIST =                    -2147405748,
+	CSSMERR_AC_INVALID_PASSTHROUGH_ID =             -2147405738,
+	CSSMERR_AC_INVALID_DL_HANDLE =                  -2147405743,
+	CSSMERR_AC_INVALID_CL_HANDLE =                  -2147405742,
+	CSSMERR_AC_INVALID_TP_HANDLE =                  -2147405741,
+	CSSMERR_AC_INVALID_DB_HANDLE =                  -2147405750,
+	CSSMERR_AC_INVALID_DB_LIST_POINTER =            -2147405747,
 };
 
 /* AC Module-Specific Error Values */
 enum {
 	CSSM_AC_BASE_AC_ERROR =
 		CSSM_AC_BASE_ERROR + CSSM_ERRORCODE_COMMON_EXTENT,
-	CSSMERR_AC_INVALID_BASE_ACLS =					CSSM_AC_BASE_AC_ERROR + 1,
-	CSSMERR_AC_INVALID_TUPLE_CREDENTIALS =			CSSM_AC_BASE_AC_ERROR + 2,
-	CSSMERR_AC_INVALID_ENCODING =					CSSM_AC_BASE_AC_ERROR + 3,
-	CSSMERR_AC_INVALID_VALIDITY_PERIOD =			CSSM_AC_BASE_AC_ERROR + 4,
-	CSSMERR_AC_INVALID_REQUESTOR =					CSSM_AC_BASE_AC_ERROR + 5,
-	CSSMERR_AC_INVALID_REQUEST_DESCRIPTOR =			CSSM_AC_BASE_AC_ERROR + 6
+	CSSMERR_AC_INVALID_BASE_ACLS =					-2147405567,
+	CSSMERR_AC_INVALID_TUPLE_CREDENTIALS =			-2147405566,
+	CSSMERR_AC_INVALID_ENCODING =					-2147405565,
+	CSSMERR_AC_INVALID_VALIDITY_PERIOD =			-2147405564,
+	CSSMERR_AC_INVALID_REQUESTOR =					-2147405563,
+	CSSMERR_AC_INVALID_REQUEST_DESCRIPTOR =			-2147405562,
 };
 
 /* CL Error Values Derived from Common Error Codes For All Module Types. */
 enum {
-	CSSMERR_CL_INTERNAL_ERROR =
-		CSSM_CL_BASE_ERROR + CSSM_ERRCODE_INTERNAL_ERROR,
-	CSSMERR_CL_MEMORY_ERROR =
-		CSSM_CL_BASE_ERROR + CSSM_ERRCODE_MEMORY_ERROR,
-	CSSMERR_CL_MDS_ERROR =
-		CSSM_CL_BASE_ERROR + CSSM_ERRCODE_MDS_ERROR,
-	CSSMERR_CL_INVALID_POINTER =
-		CSSM_CL_BASE_ERROR + CSSM_ERRCODE_INVALID_POINTER,
-	CSSMERR_CL_INVALID_INPUT_POINTER =
-		CSSM_CL_BASE_ERROR + CSSM_ERRCODE_INVALID_INPUT_POINTER,
-	CSSMERR_CL_INVALID_OUTPUT_POINTER =
-		CSSM_CL_BASE_ERROR + CSSM_ERRCODE_INVALID_OUTPUT_POINTER,
-	CSSMERR_CL_FUNCTION_NOT_IMPLEMENTED =
-		CSSM_CL_BASE_ERROR + CSSM_ERRCODE_FUNCTION_NOT_IMPLEMENTED,
-	CSSMERR_CL_SELF_CHECK_FAILED =
-		CSSM_CL_BASE_ERROR + CSSM_ERRCODE_SELF_CHECK_FAILED,
-	CSSMERR_CL_OS_ACCESS_DENIED =
-		CSSM_CL_BASE_ERROR + CSSM_ERRCODE_OS_ACCESS_DENIED,
-	CSSMERR_CL_FUNCTION_FAILED =
-		CSSM_CL_BASE_ERROR + CSSM_ERRCODE_FUNCTION_FAILED,
-	CSSMERR_CL_INVALID_CONTEXT_HANDLE =
-		CSSM_CL_BASE_ERROR + CSSM_ERRCODE_INVALID_CONTEXT_HANDLE,
-	CSSMERR_CL_INVALID_CERTGROUP_POINTER =
-		CSSM_CL_BASE_ERROR + CSSM_ERRCODE_INVALID_CERTGROUP_POINTER,
-	CSSMERR_CL_INVALID_CERT_POINTER =
-		CSSM_CL_BASE_ERROR + CSSM_ERRCODE_INVALID_CERT_POINTER,
-	CSSMERR_CL_INVALID_CRL_POINTER =
-		CSSM_CL_BASE_ERROR + CSSM_ERRCODE_INVALID_CRL_POINTER,
-	CSSMERR_CL_INVALID_FIELD_POINTER =
-		CSSM_CL_BASE_ERROR + CSSM_ERRCODE_INVALID_FIELD_POINTER,
-	CSSMERR_CL_INVALID_DATA =
-		CSSM_CL_BASE_ERROR + CSSM_ERRCODE_INVALID_DATA,
-	CSSMERR_CL_CRL_ALREADY_SIGNED =
-		CSSM_CL_BASE_ERROR + CSSM_ERRCODE_CRL_ALREADY_SIGNED,
-	CSSMERR_CL_INVALID_NUMBER_OF_FIELDS =
-		CSSM_CL_BASE_ERROR + CSSM_ERRCODE_INVALID_NUMBER_OF_FIELDS,
-	CSSMERR_CL_VERIFICATION_FAILURE =
-		CSSM_CL_BASE_ERROR + CSSM_ERRCODE_VERIFICATION_FAILURE,
-	CSSMERR_CL_UNKNOWN_FORMAT =
-		CSSM_CL_BASE_ERROR + CSSM_ERRCODE_UNKNOWN_FORMAT,
-	CSSMERR_CL_UNKNOWN_TAG =
-		CSSM_CL_BASE_ERROR + CSSM_ERRCODE_UNKNOWN_TAG,
-	CSSMERR_CL_INVALID_PASSTHROUGH_ID =
-		CSSM_CL_BASE_ERROR + CSSM_ERRCODE_INVALID_PASSTHROUGH_ID
+	CSSMERR_CL_INTERNAL_ERROR =                     -2147411967,
+	CSSMERR_CL_MEMORY_ERROR =                       -2147411966,
+	CSSMERR_CL_MDS_ERROR =                          -2147411965,
+	CSSMERR_CL_INVALID_POINTER =                    -2147411964,
+	CSSMERR_CL_INVALID_INPUT_POINTER =              -2147411963,
+	CSSMERR_CL_INVALID_OUTPUT_POINTER =             -2147411962,
+	CSSMERR_CL_FUNCTION_NOT_IMPLEMENTED =           -2147411961,
+	CSSMERR_CL_SELF_CHECK_FAILED =                  -2147411960,
+	CSSMERR_CL_OS_ACCESS_DENIED =                   -2147411959,
+	CSSMERR_CL_FUNCTION_FAILED =                    -2147411958,
+	CSSMERR_CL_INVALID_CONTEXT_HANDLE =             -2147411904,
+	CSSMERR_CL_INVALID_CERTGROUP_POINTER =          -2147411902,
+	CSSMERR_CL_INVALID_CERT_POINTER =               -2147411901,
+	CSSMERR_CL_INVALID_CRL_POINTER =                -2147411900,
+	CSSMERR_CL_INVALID_FIELD_POINTER =              -2147411899,
+	CSSMERR_CL_INVALID_DATA =                       -2147411898,
+	CSSMERR_CL_CRL_ALREADY_SIGNED =                 -2147411897,
+	CSSMERR_CL_INVALID_NUMBER_OF_FIELDS =           -2147411896,
+	CSSMERR_CL_VERIFICATION_FAILURE =               -2147411895,
+	CSSMERR_CL_UNKNOWN_FORMAT =                     -2147411890,
+	CSSMERR_CL_UNKNOWN_TAG =                        -2147411889,
+	CSSMERR_CL_INVALID_PASSTHROUGH_ID =             -2147411882,
 };
 
 /* CL Module-Specific Error Values */
 enum {
 	CSSM_CL_BASE_CL_ERROR =
 		CSSM_CL_BASE_ERROR + CSSM_ERRORCODE_COMMON_EXTENT,
-	CSSMERR_CL_INVALID_BUNDLE_POINTER =				CSSM_CL_BASE_CL_ERROR + 1,
-	CSSMERR_CL_INVALID_CACHE_HANDLE =				CSSM_CL_BASE_CL_ERROR + 2,
-	CSSMERR_CL_INVALID_RESULTS_HANDLE =				CSSM_CL_BASE_CL_ERROR + 3,
-	CSSMERR_CL_INVALID_BUNDLE_INFO =				CSSM_CL_BASE_CL_ERROR + 4,
-	CSSMERR_CL_INVALID_CRL_INDEX =					CSSM_CL_BASE_CL_ERROR + 5,
-	CSSMERR_CL_INVALID_SCOPE =						CSSM_CL_BASE_CL_ERROR + 6,
-	CSSMERR_CL_NO_FIELD_VALUES =					CSSM_CL_BASE_CL_ERROR + 7,
-	CSSMERR_CL_SCOPE_NOT_SUPPORTED =				CSSM_CL_BASE_CL_ERROR + 8
+	CSSMERR_CL_INVALID_BUNDLE_POINTER =				-2147411711,
+	CSSMERR_CL_INVALID_CACHE_HANDLE =				-2147411710,
+	CSSMERR_CL_INVALID_RESULTS_HANDLE =				-2147411709,
+	CSSMERR_CL_INVALID_BUNDLE_INFO =				-2147411708,
+	CSSMERR_CL_INVALID_CRL_INDEX =					-2147411707,
+	CSSMERR_CL_INVALID_SCOPE =						-2147411706,
+	CSSMERR_CL_NO_FIELD_VALUES =					-2147411705,
+	CSSMERR_CL_SCOPE_NOT_SUPPORTED =				-2147411704,
 };
 
 /* DL Error Values Derived from Common Error Codes For All Module Types. */
 enum {
-	CSSMERR_DL_INTERNAL_ERROR =
-		CSSM_DL_BASE_ERROR + CSSM_ERRCODE_INTERNAL_ERROR,
-	CSSMERR_DL_MEMORY_ERROR =
-		CSSM_DL_BASE_ERROR + CSSM_ERRCODE_MEMORY_ERROR,
-	CSSMERR_DL_MDS_ERROR =
-		CSSM_DL_BASE_ERROR + CSSM_ERRCODE_MDS_ERROR,
-	CSSMERR_DL_INVALID_POINTER =
-		CSSM_DL_BASE_ERROR + CSSM_ERRCODE_INVALID_POINTER,
-	CSSMERR_DL_INVALID_INPUT_POINTER =
-		CSSM_DL_BASE_ERROR + CSSM_ERRCODE_INVALID_INPUT_POINTER,
-	CSSMERR_DL_INVALID_OUTPUT_POINTER =
-		CSSM_DL_BASE_ERROR + CSSM_ERRCODE_INVALID_OUTPUT_POINTER,
-	CSSMERR_DL_FUNCTION_NOT_IMPLEMENTED =
-		CSSM_DL_BASE_ERROR + CSSM_ERRCODE_FUNCTION_NOT_IMPLEMENTED,
-	CSSMERR_DL_SELF_CHECK_FAILED =
-		CSSM_DL_BASE_ERROR + CSSM_ERRCODE_SELF_CHECK_FAILED,
-	CSSMERR_DL_OS_ACCESS_DENIED =
-		CSSM_DL_BASE_ERROR + CSSM_ERRCODE_OS_ACCESS_DENIED,
-	CSSMERR_DL_FUNCTION_FAILED =
-		CSSM_DL_BASE_ERROR + CSSM_ERRCODE_FUNCTION_FAILED,
-	CSSMERR_DL_INVALID_CSP_HANDLE =
-		CSSM_DL_BASE_ERROR + CSSM_ERRCODE_INVALID_CSP_HANDLE,
-	CSSMERR_DL_INVALID_DL_HANDLE =
-		CSSM_DL_BASE_ERROR + CSSM_ERRCODE_INVALID_DL_HANDLE,
-	CSSMERR_DL_INVALID_CL_HANDLE =
-		CSSM_DL_BASE_ERROR + CSSM_ERRCODE_INVALID_CL_HANDLE,
-	CSSMERR_DL_INVALID_DB_LIST_POINTER =
-		CSSM_DL_BASE_ERROR + CSSM_ERRCODE_INVALID_DB_LIST_POINTER
+	CSSMERR_DL_INTERNAL_ERROR =                     -2147414015,
+	CSSMERR_DL_MEMORY_ERROR =                       -2147414014,
+	CSSMERR_DL_MDS_ERROR =                          -2147414013,
+	CSSMERR_DL_INVALID_POINTER =                    -2147414012,
+	CSSMERR_DL_INVALID_INPUT_POINTER =              -2147414011,
+	CSSMERR_DL_INVALID_OUTPUT_POINTER =             -2147414010,
+	CSSMERR_DL_FUNCTION_NOT_IMPLEMENTED =           -2147414009,
+	CSSMERR_DL_SELF_CHECK_FAILED =                  -2147414008,
+	CSSMERR_DL_OS_ACCESS_DENIED =                   -2147414007,
+	CSSMERR_DL_FUNCTION_FAILED =                    -2147414006,
+	CSSMERR_DL_INVALID_CSP_HANDLE =                 -2147413936,
+	CSSMERR_DL_INVALID_DL_HANDLE =                  -2147413935,
+	CSSMERR_DL_INVALID_CL_HANDLE =                  -2147413934,
+	CSSMERR_DL_INVALID_DB_LIST_POINTER =            -2147413939,
 };
 
 /* DL Error Values Derived from ACL-based Error Codes. */
 enum {
-	CSSMERR_DL_OPERATION_AUTH_DENIED =
-		CSSM_DL_BASE_ERROR + CSSM_ERRCODE_OPERATION_AUTH_DENIED,
-	CSSMERR_DL_OBJECT_USE_AUTH_DENIED =
-		CSSM_DL_BASE_ERROR + CSSM_ERRCODE_OBJECT_USE_AUTH_DENIED,
-	CSSMERR_DL_OBJECT_MANIP_AUTH_DENIED =
-		CSSM_DL_BASE_ERROR + CSSM_ERRCODE_OBJECT_MANIP_AUTH_DENIED,
-	CSSMERR_DL_OBJECT_ACL_NOT_SUPPORTED =
-		CSSM_DL_BASE_ERROR + CSSM_ERRCODE_OBJECT_ACL_NOT_SUPPORTED,
-	CSSMERR_DL_OBJECT_ACL_REQUIRED =
-		CSSM_DL_BASE_ERROR + CSSM_ERRCODE_OBJECT_ACL_REQUIRED,
-	CSSMERR_DL_INVALID_ACCESS_CREDENTIALS =
-		CSSM_DL_BASE_ERROR + CSSM_ERRCODE_INVALID_ACCESS_CREDENTIALS,
-	CSSMERR_DL_INVALID_ACL_BASE_CERTS =
-		CSSM_DL_BASE_ERROR + CSSM_ERRCODE_INVALID_ACL_BASE_CERTS,
-	CSSMERR_DL_ACL_BASE_CERTS_NOT_SUPPORTED =
-		CSSM_DL_BASE_ERROR + CSSM_ERRCODE_ACL_BASE_CERTS_NOT_SUPPORTED,
-	CSSMERR_DL_INVALID_SAMPLE_VALUE =
-		CSSM_DL_BASE_ERROR + CSSM_ERRCODE_INVALID_SAMPLE_VALUE,
-	CSSMERR_DL_SAMPLE_VALUE_NOT_SUPPORTED =
-		CSSM_DL_BASE_ERROR + CSSM_ERRCODE_SAMPLE_VALUE_NOT_SUPPORTED,
-	CSSMERR_DL_INVALID_ACL_SUBJECT_VALUE =
-		CSSM_DL_BASE_ERROR + CSSM_ERRCODE_INVALID_ACL_SUBJECT_VALUE,
-	CSSMERR_DL_ACL_SUBJECT_TYPE_NOT_SUPPORTED =
-		CSSM_DL_BASE_ERROR + CSSM_ERRCODE_ACL_SUBJECT_TYPE_NOT_SUPPORTED,
-	CSSMERR_DL_INVALID_ACL_CHALLENGE_CALLBACK =
-		CSSM_DL_BASE_ERROR + CSSM_ERRCODE_INVALID_ACL_CHALLENGE_CALLBACK,
-	CSSMERR_DL_ACL_CHALLENGE_CALLBACK_FAILED =
-		CSSM_DL_BASE_ERROR + CSSM_ERRCODE_ACL_CHALLENGE_CALLBACK_FAILED,
-	CSSMERR_DL_INVALID_ACL_ENTRY_TAG =
-		CSSM_DL_BASE_ERROR + CSSM_ERRCODE_INVALID_ACL_ENTRY_TAG,
-	CSSMERR_DL_ACL_ENTRY_TAG_NOT_FOUND =
-		CSSM_DL_BASE_ERROR + CSSM_ERRCODE_ACL_ENTRY_TAG_NOT_FOUND,
-	CSSMERR_DL_INVALID_ACL_EDIT_MODE =
-		CSSM_DL_BASE_ERROR + CSSM_ERRCODE_INVALID_ACL_EDIT_MODE,
-	CSSMERR_DL_ACL_CHANGE_FAILED =
-		CSSM_DL_BASE_ERROR + CSSM_ERRCODE_ACL_CHANGE_FAILED,
-	CSSMERR_DL_INVALID_NEW_ACL_ENTRY =
-		CSSM_DL_BASE_ERROR + CSSM_ERRCODE_INVALID_NEW_ACL_ENTRY,
-	CSSMERR_DL_INVALID_NEW_ACL_OWNER =
-		CSSM_DL_BASE_ERROR + CSSM_ERRCODE_INVALID_NEW_ACL_OWNER,
-	CSSMERR_DL_ACL_DELETE_FAILED =
-		CSSM_DL_BASE_ERROR + CSSM_ERRCODE_ACL_DELETE_FAILED,
-	CSSMERR_DL_ACL_REPLACE_FAILED =
-		CSSM_DL_BASE_ERROR + CSSM_ERRCODE_ACL_REPLACE_FAILED,
-	CSSMERR_DL_ACL_ADD_FAILED =
-		CSSM_DL_BASE_ERROR + CSSM_ERRCODE_ACL_ADD_FAILED
+	CSSMERR_DL_OPERATION_AUTH_DENIED =              -2147413984,
+	CSSMERR_DL_OBJECT_USE_AUTH_DENIED =             -2147413983,
+	CSSMERR_DL_OBJECT_MANIP_AUTH_DENIED =           -2147413982,
+	CSSMERR_DL_OBJECT_ACL_NOT_SUPPORTED =           -2147413981,
+	CSSMERR_DL_OBJECT_ACL_REQUIRED =                -2147413980,
+	CSSMERR_DL_INVALID_ACCESS_CREDENTIALS =         -2147413979,
+	CSSMERR_DL_INVALID_ACL_BASE_CERTS =             -2147413978,
+	CSSMERR_DL_ACL_BASE_CERTS_NOT_SUPPORTED =       -2147413977,
+	CSSMERR_DL_INVALID_SAMPLE_VALUE =               -2147413976,
+	CSSMERR_DL_SAMPLE_VALUE_NOT_SUPPORTED =         -2147413975,
+	CSSMERR_DL_INVALID_ACL_SUBJECT_VALUE =          -2147413974,
+	CSSMERR_DL_ACL_SUBJECT_TYPE_NOT_SUPPORTED =     -2147413973,
+	CSSMERR_DL_INVALID_ACL_CHALLENGE_CALLBACK =     -2147413972,
+	CSSMERR_DL_ACL_CHALLENGE_CALLBACK_FAILED =      -2147413971,
+	CSSMERR_DL_INVALID_ACL_ENTRY_TAG =              -2147413970,
+	CSSMERR_DL_ACL_ENTRY_TAG_NOT_FOUND =            -2147413969,
+	CSSMERR_DL_INVALID_ACL_EDIT_MODE =              -2147413968,
+	CSSMERR_DL_ACL_CHANGE_FAILED =                  -2147413967,
+	CSSMERR_DL_INVALID_NEW_ACL_ENTRY =              -2147413966,
+	CSSMERR_DL_INVALID_NEW_ACL_OWNER =              -2147413965,
+	CSSMERR_DL_ACL_DELETE_FAILED =                  -2147413964,
+	CSSMERR_DL_ACL_REPLACE_FAILED =                 -2147413963,
+	CSSMERR_DL_ACL_ADD_FAILED =                     -2147413962,
 };
 
 /* DL Error Values for Specific Data Types. */
 enum {
-	CSSMERR_DL_INVALID_DB_HANDLE =
-		CSSM_DL_BASE_ERROR + CSSM_ERRCODE_INVALID_DB_HANDLE,
-	CSSMERR_DL_INVALID_PASSTHROUGH_ID =
-		CSSM_DL_BASE_ERROR + CSSM_ERRCODE_INVALID_PASSTHROUGH_ID,
-	CSSMERR_DL_INVALID_NETWORK_ADDR =
-		CSSM_DL_BASE_ERROR + CSSM_ERRCODE_INVALID_NETWORK_ADDR
+	CSSMERR_DL_INVALID_DB_HANDLE =                  -2147413942,
+	CSSMERR_DL_INVALID_PASSTHROUGH_ID =             -2147413930,
+	CSSMERR_DL_INVALID_NETWORK_ADDR =               -2147413929,
 };
 
 /* DL Module-Specific Error Values */
 enum {
 	CSSM_DL_BASE_DL_ERROR =
 		CSSM_DL_BASE_ERROR + CSSM_ERRORCODE_COMMON_EXTENT,
-	CSSMERR_DL_DATABASE_CORRUPT =					CSSM_DL_BASE_DL_ERROR + 1,
-	CSSMERR_DL_INVALID_RECORD_INDEX =				CSSM_DL_BASE_DL_ERROR + 8,
-	CSSMERR_DL_INVALID_RECORDTYPE =					CSSM_DL_BASE_DL_ERROR + 9,
-	CSSMERR_DL_INVALID_FIELD_NAME =					CSSM_DL_BASE_DL_ERROR + 10,
-	CSSMERR_DL_UNSUPPORTED_FIELD_FORMAT =			CSSM_DL_BASE_DL_ERROR + 11,
-	CSSMERR_DL_UNSUPPORTED_INDEX_INFO =				CSSM_DL_BASE_DL_ERROR + 12,
-	CSSMERR_DL_UNSUPPORTED_LOCALITY =				CSSM_DL_BASE_DL_ERROR + 13,
-	CSSMERR_DL_UNSUPPORTED_NUM_ATTRIBUTES =			CSSM_DL_BASE_DL_ERROR + 14,
-	CSSMERR_DL_UNSUPPORTED_NUM_INDEXES =			CSSM_DL_BASE_DL_ERROR + 15,
-	CSSMERR_DL_UNSUPPORTED_NUM_RECORDTYPES =		CSSM_DL_BASE_DL_ERROR + 16,
-	CSSMERR_DL_UNSUPPORTED_RECORDTYPE =				CSSM_DL_BASE_DL_ERROR + 17,
-	CSSMERR_DL_FIELD_SPECIFIED_MULTIPLE =			CSSM_DL_BASE_DL_ERROR + 18,
-	CSSMERR_DL_INCOMPATIBLE_FIELD_FORMAT =			CSSM_DL_BASE_DL_ERROR + 19,
-	CSSMERR_DL_INVALID_PARSING_MODULE =				CSSM_DL_BASE_DL_ERROR + 20,
-	CSSMERR_DL_INVALID_DB_NAME =					CSSM_DL_BASE_DL_ERROR + 22,
-	CSSMERR_DL_DATASTORE_DOESNOT_EXIST =			CSSM_DL_BASE_DL_ERROR + 23,
-	CSSMERR_DL_DATASTORE_ALREADY_EXISTS =			CSSM_DL_BASE_DL_ERROR + 24,
-	CSSMERR_DL_DB_LOCKED =							CSSM_DL_BASE_DL_ERROR + 25,
-	CSSMERR_DL_DATASTORE_IS_OPEN =					CSSM_DL_BASE_DL_ERROR + 26,
-	CSSMERR_DL_RECORD_NOT_FOUND =					CSSM_DL_BASE_DL_ERROR + 27,
-	CSSMERR_DL_MISSING_VALUE =						CSSM_DL_BASE_DL_ERROR + 28,
-	CSSMERR_DL_UNSUPPORTED_QUERY =					CSSM_DL_BASE_DL_ERROR + 29,
-	CSSMERR_DL_UNSUPPORTED_QUERY_LIMITS =			CSSM_DL_BASE_DL_ERROR + 30,
-	CSSMERR_DL_UNSUPPORTED_NUM_SELECTION_PREDS =	CSSM_DL_BASE_DL_ERROR + 31,
-	CSSMERR_DL_UNSUPPORTED_OPERATOR =				CSSM_DL_BASE_DL_ERROR + 33,
-	CSSMERR_DL_INVALID_RESULTS_HANDLE =				CSSM_DL_BASE_DL_ERROR + 34,
-	CSSMERR_DL_INVALID_DB_LOCATION =				CSSM_DL_BASE_DL_ERROR + 35,
-	CSSMERR_DL_INVALID_ACCESS_REQUEST =				CSSM_DL_BASE_DL_ERROR + 36,
-	CSSMERR_DL_INVALID_INDEX_INFO =					CSSM_DL_BASE_DL_ERROR + 37,
-	CSSMERR_DL_INVALID_SELECTION_TAG =				CSSM_DL_BASE_DL_ERROR + 38,
-	CSSMERR_DL_INVALID_NEW_OWNER =					CSSM_DL_BASE_DL_ERROR + 39,
-	CSSMERR_DL_INVALID_RECORD_UID =					CSSM_DL_BASE_DL_ERROR + 40,
-	CSSMERR_DL_INVALID_UNIQUE_INDEX_DATA =			CSSM_DL_BASE_DL_ERROR + 41,
-	CSSMERR_DL_INVALID_MODIFY_MODE =				CSSM_DL_BASE_DL_ERROR + 42,
-	CSSMERR_DL_INVALID_OPEN_PARAMETERS =			CSSM_DL_BASE_DL_ERROR + 43,
-	CSSMERR_DL_RECORD_MODIFIED =					CSSM_DL_BASE_DL_ERROR + 44,
-	CSSMERR_DL_ENDOFDATA =							CSSM_DL_BASE_DL_ERROR + 45,
-	CSSMERR_DL_INVALID_QUERY =						CSSM_DL_BASE_DL_ERROR + 46,
-	CSSMERR_DL_INVALID_VALUE =						CSSM_DL_BASE_DL_ERROR + 47,
-	CSSMERR_DL_MULTIPLE_VALUES_UNSUPPORTED =		CSSM_DL_BASE_DL_ERROR + 48,
-	CSSMERR_DL_STALE_UNIQUE_RECORD =				CSSM_DL_BASE_DL_ERROR + 49
+	CSSMERR_DL_DATABASE_CORRUPT =					-2147413759,
+	CSSMERR_DL_INVALID_RECORD_INDEX =				-2147413752,
+	CSSMERR_DL_INVALID_RECORDTYPE =					-2147413751,
+	CSSMERR_DL_INVALID_FIELD_NAME =					-2147413750,
+	CSSMERR_DL_UNSUPPORTED_FIELD_FORMAT =			-2147413749,
+	CSSMERR_DL_UNSUPPORTED_INDEX_INFO =				-2147413748,
+	CSSMERR_DL_UNSUPPORTED_LOCALITY =				-2147413747,
+	CSSMERR_DL_UNSUPPORTED_NUM_ATTRIBUTES =			-2147413746,
+	CSSMERR_DL_UNSUPPORTED_NUM_INDEXES =			-2147413745,
+	CSSMERR_DL_UNSUPPORTED_NUM_RECORDTYPES =		-2147413744,
+	CSSMERR_DL_UNSUPPORTED_RECORDTYPE =				-2147413743,
+	CSSMERR_DL_FIELD_SPECIFIED_MULTIPLE =			-2147413742,
+	CSSMERR_DL_INCOMPATIBLE_FIELD_FORMAT =			-2147413741,
+	CSSMERR_DL_INVALID_PARSING_MODULE =				-2147413740,
+	CSSMERR_DL_INVALID_DB_NAME =					-2147413738,
+	CSSMERR_DL_DATASTORE_DOESNOT_EXIST =			-2147413737,
+	CSSMERR_DL_DATASTORE_ALREADY_EXISTS =			-2147413736,
+	CSSMERR_DL_DB_LOCKED =							-2147413735,
+	CSSMERR_DL_DATASTORE_IS_OPEN =					-2147413734,
+	CSSMERR_DL_RECORD_NOT_FOUND =					-2147413733,
+	CSSMERR_DL_MISSING_VALUE =						-2147413732,
+	CSSMERR_DL_UNSUPPORTED_QUERY =					-2147413731,
+	CSSMERR_DL_UNSUPPORTED_QUERY_LIMITS =			-2147413730,
+	CSSMERR_DL_UNSUPPORTED_NUM_SELECTION_PREDS =	-2147413729,
+	CSSMERR_DL_UNSUPPORTED_OPERATOR =				-2147413727,
+	CSSMERR_DL_INVALID_RESULTS_HANDLE =				-2147413726,
+	CSSMERR_DL_INVALID_DB_LOCATION =				-2147413725,
+	CSSMERR_DL_INVALID_ACCESS_REQUEST =				-2147413724,
+	CSSMERR_DL_INVALID_INDEX_INFO =					-2147413723,
+	CSSMERR_DL_INVALID_SELECTION_TAG =				-2147413722,
+	CSSMERR_DL_INVALID_NEW_OWNER =					-2147413721,
+	CSSMERR_DL_INVALID_RECORD_UID =					-2147413720,
+	CSSMERR_DL_INVALID_UNIQUE_INDEX_DATA =			-2147413719,
+	CSSMERR_DL_INVALID_MODIFY_MODE =				-2147413718,
+	CSSMERR_DL_INVALID_OPEN_PARAMETERS =			-2147413717,
+	CSSMERR_DL_RECORD_MODIFIED =					-2147413716,
+	CSSMERR_DL_ENDOFDATA =							-2147413715,
+	CSSMERR_DL_INVALID_QUERY =						-2147413714,
+	CSSMERR_DL_INVALID_VALUE =						-2147413713,
+	CSSMERR_DL_MULTIPLE_VALUES_UNSUPPORTED =		-2147413712,
+	CSSMERR_DL_STALE_UNIQUE_RECORD =				-2147413711,
 };
 
 
diff -ruN /Applications/Xcode92.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Security.framework/Headers/cssmkrapi.h /Applications/Xcode93-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Security.framework/Headers/cssmkrapi.h
--- /Applications/Xcode92.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Security.framework/Headers/cssmkrapi.h	2017-08-15 22:27:45.000000000 -0400
+++ /Applications/Xcode93-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Security.framework/Headers/cssmkrapi.h	2018-01-18 00:52:10.000000000 -0500
@@ -107,138 +107,6 @@
 } CSSM_KR_POLICY_INFO DEPRECATED_IN_MAC_OS_X_VERSION_10_7_AND_LATER, *CSSM_KR_POLICY_INFO_PTR DEPRECATED_IN_MAC_OS_X_VERSION_10_7_AND_LATER;
 
 
-/* Key Recovery Module Mangement Operations */
-
-CSSM_RETURN CSSMAPI
-CSSM_KR_SetEnterpriseRecoveryPolicy (const CSSM_DATA *RecoveryPolicyFileName,
-                                     const CSSM_ACCESS_CREDENTIALS *OldPassPhrase,
-                                     const CSSM_ACCESS_CREDENTIALS *NewPassPhrase)
-		DEPRECATED_IN_MAC_OS_X_VERSION_10_7_AND_LATER;
-
-
-/* Key Recovery Context Operations */
-
-CSSM_RETURN CSSMAPI
-CSSM_KR_CreateRecoveryRegistrationContext (CSSM_KRSP_HANDLE KRSPHandle,
-                                           CSSM_CC_HANDLE *NewContext)
-		DEPRECATED_IN_MAC_OS_X_VERSION_10_7_AND_LATER;
-
-CSSM_RETURN CSSMAPI
-CSSM_KR_CreateRecoveryEnablementContext (CSSM_KRSP_HANDLE KRSPHandle,
-                                         const CSSM_KR_PROFILE *LocalProfile,
-                                         const CSSM_KR_PROFILE *RemoteProfile,
-                                         CSSM_CC_HANDLE *NewContext)
-		DEPRECATED_IN_MAC_OS_X_VERSION_10_7_AND_LATER;
-
-CSSM_RETURN CSSMAPI
-CSSM_KR_CreateRecoveryRequestContext (CSSM_KRSP_HANDLE KRSPHandle,
-                                      const CSSM_KR_PROFILE *LocalProfile,
-                                      CSSM_CC_HANDLE *NewContext)
-		DEPRECATED_IN_MAC_OS_X_VERSION_10_7_AND_LATER;
-
-CSSM_RETURN CSSMAPI
-CSSM_KR_GetPolicyInfo (CSSM_CC_HANDLE CCHandle,
-                       CSSM_KR_POLICY_FLAGS *EncryptionProhibited,
-                       uint32 *WorkFactor)
-		DEPRECATED_IN_MAC_OS_X_VERSION_10_7_AND_LATER;
-
-
-/* Key Recovery Registration Operations */
-
-CSSM_RETURN CSSMAPI
-CSSM_KR_RegistrationRequest (CSSM_CC_HANDLE RecoveryRegistrationContext,
-                             const CSSM_DATA *KRInData,
-                             const CSSM_ACCESS_CREDENTIALS *AccessCredentials,
-                             CSSM_KR_POLICY_FLAGS KRFlags,
-                             sint32 *EstimatedTime,
-                             CSSM_HANDLE_PTR ReferenceHandle)
-		DEPRECATED_IN_MAC_OS_X_VERSION_10_7_AND_LATER;
-
-CSSM_RETURN CSSMAPI
-CSSM_KR_RegistrationRetrieve (CSSM_KRSP_HANDLE KRSPHandle,
-                              CSSM_HANDLE ReferenceHandle,
-                              const CSSM_ACCESS_CREDENTIALS *AccessCredentials,
-                              sint32 *EstimatedTime,
-                              CSSM_KR_PROFILE_PTR KRProfile)
-		DEPRECATED_IN_MAC_OS_X_VERSION_10_7_AND_LATER;
-
-
-/* Key Recovery Enablement Operations */
-
-CSSM_RETURN CSSMAPI
-CSSM_KR_GenerateRecoveryFields (CSSM_CC_HANDLE KeyRecoveryContext,
-                                CSSM_CC_HANDLE CCHandle,
-                                const CSSM_DATA *KRSPOptions,
-                                CSSM_KR_POLICY_FLAGS KRFlags,
-                                CSSM_DATA_PTR KRFields,
-                                CSSM_CC_HANDLE *NewCCHandle)
-		DEPRECATED_IN_MAC_OS_X_VERSION_10_7_AND_LATER;
-
-CSSM_RETURN CSSMAPI
-CSSM_KR_ProcessRecoveryFields (CSSM_CC_HANDLE KeyRecoveryContext,
-                               CSSM_CC_HANDLE CryptoContext,
-                               const CSSM_DATA *KRSPOptions,
-                               CSSM_KR_POLICY_FLAGS KRFlags,
-                               const CSSM_DATA *KRFields,
-                               CSSM_CC_HANDLE *NewCryptoContext)
-		DEPRECATED_IN_MAC_OS_X_VERSION_10_7_AND_LATER;
-
-
-/* Key Recovery Request Operations */
-
-CSSM_RETURN CSSMAPI
-CSSM_KR_RecoveryRequest (CSSM_CC_HANDLE RecoveryRequestContext,
-                         const CSSM_DATA *KRInData,
-                         const CSSM_ACCESS_CREDENTIALS *AccessCredentials,
-                         sint32 *EstimatedTime,
-                         CSSM_HANDLE_PTR ReferenceHandle)
-		DEPRECATED_IN_MAC_OS_X_VERSION_10_7_AND_LATER;
-
-CSSM_RETURN CSSMAPI
-CSSM_KR_RecoveryRetrieve (CSSM_KRSP_HANDLE KRSPHandle,
-                          CSSM_HANDLE ReferenceHandle,
-                          const CSSM_ACCESS_CREDENTIALS *AccessCredentials,
-                          sint32 *EstimatedTime,
-                          CSSM_HANDLE_PTR CacheHandle,
-                          uint32 *NumberOfRecoveredKeys)
-		DEPRECATED_IN_MAC_OS_X_VERSION_10_7_AND_LATER;
-
-CSSM_RETURN CSSMAPI
-CSSM_KR_GetRecoveredObject (CSSM_KRSP_HANDLE KRSPHandle,
-                            CSSM_HANDLE CacheHandle,
-                            uint32 IndexInResults,
-                            CSSM_CSP_HANDLE CSPHandle,
-                            const CSSM_RESOURCE_CONTROL_CONTEXT *CredAndAclEntry,
-                            uint32 Flags,
-                            CSSM_KEY_PTR RecoveredKey,
-                            CSSM_DATA_PTR OtherInfo)
-		DEPRECATED_IN_MAC_OS_X_VERSION_10_7_AND_LATER;
-
-CSSM_RETURN CSSMAPI
-CSSM_KR_RecoveryRequestAbort (CSSM_KRSP_HANDLE KRSPHandle,
-                              CSSM_HANDLE CacheHandle)
-		DEPRECATED_IN_MAC_OS_X_VERSION_10_7_AND_LATER;
-
-CSSM_RETURN CSSMAPI
-CSSM_KR_QueryPolicyInfo (CSSM_KRSP_HANDLE KRSPHandle,
-                         CSSM_ALGORITHMS AlgorithmID,
-                         CSSM_ENCRYPT_MODE Mode,
-                         CSSM_CONTEXT_TYPE Class,
-                         CSSM_KR_POLICY_INFO_PTR *PolicyInfoData)
-		DEPRECATED_IN_MAC_OS_X_VERSION_10_7_AND_LATER;
-
-
-/* Extensibility Functions */
-
-CSSM_RETURN CSSMAPI
-CSSM_KR_PassThrough (CSSM_KRSP_HANDLE KRSPHandle,
-                     CSSM_CC_HANDLE KeyRecoveryContext,
-                     CSSM_CC_HANDLE CryptoContext,
-                     uint32 PassThroughId,
-                     const void *InputParams,
-                     void **OutputParams)
-		DEPRECATED_IN_MAC_OS_X_VERSION_10_7_AND_LATER;
-
 #pragma clang diagnostic pop
 
 #ifdef __cplusplus
diff -ruN /Applications/Xcode92.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Security.framework/Headers/cssmspi.h /Applications/Xcode93-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Security.framework/Headers/cssmspi.h
--- /Applications/Xcode92.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Security.framework/Headers/cssmspi.h	2017-08-15 22:27:45.000000000 -0400
+++ /Applications/Xcode93-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Security.framework/Headers/cssmspi.h	2018-01-18 00:52:10.000000000 -0500
@@ -95,39 +95,6 @@
          uint32 NumFunctions);
 } CSSM_UPCALLS DEPRECATED_IN_MAC_OS_X_VERSION_10_7_AND_LATER, *CSSM_UPCALLS_PTR DEPRECATED_IN_MAC_OS_X_VERSION_10_7_AND_LATER;
 
-CSSM_RETURN CSSMSPI
-CSSM_SPI_ModuleLoad (const CSSM_GUID *CssmGuid,
-                     const CSSM_GUID *ModuleGuid,
-                     CSSM_SPI_ModuleEventHandler CssmNotifyCallback,
-                     void *CssmNotifyCallbackCtx)
-					DEPRECATED_IN_MAC_OS_X_VERSION_10_7_AND_LATER;
-
-CSSM_RETURN CSSMSPI
-CSSM_SPI_ModuleUnload (const CSSM_GUID *CssmGuid,
-                       const CSSM_GUID *ModuleGuid,
-                       CSSM_SPI_ModuleEventHandler CssmNotifyCallback,
-                       void *CssmNotifyCallbackCtx)
-					DEPRECATED_IN_MAC_OS_X_VERSION_10_7_AND_LATER;
-
-CSSM_RETURN CSSMSPI
-CSSM_SPI_ModuleAttach (const CSSM_GUID *ModuleGuid,
-                       const CSSM_VERSION *Version,
-                       uint32 SubserviceID,
-                       CSSM_SERVICE_TYPE SubServiceType,
-                       CSSM_ATTACH_FLAGS AttachFlags,
-                       CSSM_MODULE_HANDLE ModuleHandle,
-                       CSSM_KEY_HIERARCHY KeyHierarchy,
-                       const CSSM_GUID *CssmGuid,
-                       const CSSM_GUID *ModuleManagerGuid,
-                       const CSSM_GUID *CallerGuid,
-                       const CSSM_UPCALLS *Upcalls,
-                       CSSM_MODULE_FUNCS_PTR *FuncTbl)
-					DEPRECATED_IN_MAC_OS_X_VERSION_10_7_AND_LATER;
-
-CSSM_RETURN CSSMSPI
-CSSM_SPI_ModuleDetach (CSSM_MODULE_HANDLE ModuleHandle)
-	DEPRECATED_IN_MAC_OS_X_VERSION_10_7_AND_LATER;
-
 #pragma clang diagnostic pop
 
 #ifdef __cplusplus
diff -ruN /Applications/Xcode92.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Security.framework/Headers/cssmtype.h /Applications/Xcode93-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Security.framework/Headers/cssmtype.h
--- /Applications/Xcode92.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Security.framework/Headers/cssmtype.h	2017-08-15 22:27:45.000000000 -0400
+++ /Applications/Xcode93-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Security.framework/Headers/cssmtype.h	2018-01-18 00:52:10.000000000 -0500
@@ -695,7 +695,7 @@
 #if defined(WIN32)
 typedef FARPROC CSSM_PROC_ADDR;
 #else
-typedef void (CSSMAPI *CSSM_PROC_ADDR) ();
+typedef void (CSSMAPI *CSSM_PROC_ADDR) (void);
 #endif
 typedef CSSM_PROC_ADDR *CSSM_PROC_ADDR_PTR;
 
diff -ruN /Applications/Xcode92.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Security.framework/Headers/eisl.h /Applications/Xcode93-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Security.framework/Headers/eisl.h
--- /Applications/Xcode92.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Security.framework/Headers/eisl.h	2017-08-15 22:27:45.000000000 -0400
+++ /Applications/Xcode93-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Security.framework/Headers/eisl.h	2018-01-18 00:52:10.000000000 -0500
@@ -32,293 +32,6 @@
 extern "C" {
 #endif
 
-/* Data Types for Embedded Integrity Services Library */
-
-typedef const void *ISL_ITERATOR_PTR;
-
-typedef const void *ISL_VERIFIED_SIGNATURE_ROOT_PTR;
-
-typedef const void *ISL_VERIFIED_CERTIFICATE_CHAIN_PTR;
-
-typedef const void *ISL_VERIFIED_CERTIFICATE_PTR;
-
-typedef const void *ISL_MANIFEST_SECTION_PTR;
-
-typedef const void *ISL_VERIFIED_MODULE_PTR;
-
-typedef void (*ISL_FUNCTION_PTR)(void);
-
-typedef struct isl_data {
-    CSSM_SIZE Length; /* in bytes */
-    uint8 *Data;
-} ISL_DATA, *ISL_DATA_PTR;
-
-typedef struct isl_const_data {
-    CSSM_SIZE Length; /* in bytes */
-    const uint8 *Data;
-} ISL_CONST_DATA, *ISL_CONST_DATA_PTR;
-
-typedef enum isl_status {
-	ISL_OK = 0,
-	ISL_FAIL = -1
-} ISL_STATUS;
-
-
-/* Embedded Integrity Services Library Functions */
-
-ISL_VERIFIED_MODULE_PTR
-EISL_SelfCheck ();
-
-ISL_VERIFIED_MODULE_PTR
-EISL_VerifyAndLoadModuleAndCredentialData (const ISL_CONST_DATA CredentialsImage,
-                                           const ISL_CONST_DATA ModuleSearchPath,
-                                           const ISL_CONST_DATA Name,
-                                           const ISL_CONST_DATA Signer,
-                                           const ISL_CONST_DATA PublicKey);
-
-ISL_VERIFIED_MODULE_PTR
-EISL_VerifyAndLoadModuleAndCredentialDataWithCertificate (const ISL_CONST_DATA CredentialsImage,
-                                                          const ISL_CONST_DATA ModuleSearchPath,
-                                                          const ISL_CONST_DATA Name,
-                                                          const ISL_CONST_DATA Signer,
-                                                          const ISL_CONST_DATA Certificate);
-
-ISL_VERIFIED_MODULE_PTR
-EISL_VerifyAndLoadModuleAndCredentials (ISL_CONST_DATA Credentials,
-                                        ISL_CONST_DATA Name,
-                                        ISL_CONST_DATA Signer,
-                                        ISL_CONST_DATA PublicKey);
-
-ISL_VERIFIED_MODULE_PTR
-EISL_VerifyAndLoadModuleAndCredentialsWithCertificate (const ISL_CONST_DATA Credentials,
-                                                       const ISL_CONST_DATA Name,
-                                                       const ISL_CONST_DATA Signer,
-                                                       const ISL_CONST_DATA Certificate);
-
-ISL_VERIFIED_MODULE_PTR
-EISL_VerifyLoadedModuleAndCredentialData (const ISL_CONST_DATA CredentialsImage,
-                                          const ISL_CONST_DATA ModuleSearchPath,
-                                          const ISL_CONST_DATA Name,
-                                          const ISL_CONST_DATA Signer,
-                                          const ISL_CONST_DATA PublicKey);
-
-ISL_VERIFIED_MODULE_PTR
-EISL_VerifyLoadedModuleAndCredentialDataWithCertificate (const ISL_CONST_DATA CredentialsImage,
-                                                         const ISL_CONST_DATA ModuleSearchPath,
-                                                         const ISL_CONST_DATA Name,
-                                                         const ISL_CONST_DATA Signer,
-                                                         const ISL_CONST_DATA Certificate);
-
-ISL_VERIFIED_MODULE_PTR
-EISL_VerifyLoadedModuleAndCredentials (ISL_CONST_DATA Credentials,
-                                       ISL_CONST_DATA Name,
-                                       ISL_CONST_DATA Signer,
-                                       ISL_CONST_DATA PublicKey);
-
-ISL_VERIFIED_MODULE_PTR
-EISL_VerifyLoadedModuleAndCredentialsWithCertificate (const ISL_CONST_DATA Credentials,
-                                                      const ISL_CONST_DATA Name,
-                                                      const ISL_CONST_DATA Signer,
-                                                      const ISL_CONST_DATA Certificate);
-
-ISL_VERIFIED_CERTIFICATE_CHAIN_PTR
-EISL_GetCertificateChain (ISL_VERIFIED_MODULE_PTR Module);
-
-uint32
-EISL_ContinueVerification (ISL_VERIFIED_MODULE_PTR Module,
-                           uint32 WorkFactor);
-
-ISL_VERIFIED_MODULE_PTR
-EISL_DuplicateVerifiedModulePtr (ISL_VERIFIED_MODULE_PTR Module);
-
-ISL_STATUS
-EISL_RecycleVerifiedModuleCredentials (ISL_VERIFIED_MODULE_PTR Verification);
-
-
-/* Signature Root Methods */
-
-ISL_VERIFIED_SIGNATURE_ROOT_PTR
-EISL_CreateVerifiedSignatureRootWithCredentialData (const ISL_CONST_DATA CredentialsImage,
-                                                    const ISL_CONST_DATA ModuleSearchPath,
-                                                    const ISL_CONST_DATA Signer,
-                                                    const ISL_CONST_DATA PublicKey);
-
-ISL_VERIFIED_SIGNATURE_ROOT_PTR
-EISL_CreateVerifiedSignatureRootWithCredentialDataAndCertificate (const ISL_CONST_DATA CredentialsImage,
-                                                                  const ISL_CONST_DATA ModuleSearchPath,
-                                                                  ISL_VERIFIED_CERTIFICATE_PTR Cert);
-
-ISL_VERIFIED_SIGNATURE_ROOT_PTR
-EISL_CreateVerfiedSignatureRoot (ISL_CONST_DATA Credentials,
-                                 ISL_CONST_DATA Signer,
-                                 ISL_CONST_DATA PublicKey);
-
-ISL_VERIFIED_SIGNATURE_ROOT_PTR
-EISL_CreateVerfiedSignatureRootWithCertificate (ISL_CONST_DATA Credentials,
-                                                ISL_VERIFIED_CERTIFICATE_PTR Cert);
-
-ISL_MANIFEST_SECTION_PTR
-EISL_FindManifestSection (ISL_VERIFIED_SIGNATURE_ROOT_PTR Root,
-                          ISL_CONST_DATA Name);
-
-ISL_ITERATOR_PTR
-EISL_CreateManifestSectionEnumerator (ISL_VERIFIED_SIGNATURE_ROOT_PTR Root);
-
-ISL_MANIFEST_SECTION_PTR
-EISL_GetNextManifestSection (ISL_ITERATOR_PTR Iterator);
-
-ISL_STATUS
-EISL_RecycleManifestSectionEnumerator (ISL_ITERATOR_PTR Iterator);
-
-ISL_STATUS
-EISL_FindManifestAttribute (ISL_VERIFIED_SIGNATURE_ROOT_PTR Context,
-                            ISL_CONST_DATA Name,
-                            ISL_CONST_DATA_PTR Value);
-
-ISL_ITERATOR_PTR
-EISL_CreateManifestAttributeEnumerator (ISL_VERIFIED_SIGNATURE_ROOT_PTR Context);
-
-ISL_STATUS
-EISL_FindSignerInfoAttribute (ISL_VERIFIED_SIGNATURE_ROOT_PTR Context,
-                              ISL_CONST_DATA Name,
-                              ISL_CONST_DATA_PTR Value);
-
-ISL_ITERATOR_PTR
-EISL_CreateSignerInfoAttributeEnumerator (ISL_VERIFIED_SIGNATURE_ROOT_PTR Context);
-
-ISL_STATUS
-EISL_GetNextAttribute (ISL_ITERATOR_PTR Iterator,
-                       ISL_CONST_DATA_PTR Name,
-                       ISL_CONST_DATA_PTR Value);
-
-ISL_STATUS
-EISL_RecycleAttributeEnumerator (ISL_ITERATOR_PTR Iterator);
-
-ISL_STATUS
-EISL_FindSignatureAttribute (ISL_VERIFIED_SIGNATURE_ROOT_PTR Root,
-                             ISL_CONST_DATA Name,
-                             ISL_CONST_DATA_PTR Value);
-
-ISL_ITERATOR_PTR
-EISL_CreateSignatureAttributeEnumerator (ISL_VERIFIED_SIGNATURE_ROOT_PTR Root);
-
-ISL_STATUS
-EISL_GetNextSignatureAttribute (ISL_ITERATOR_PTR Iterator,
-                                ISL_CONST_DATA_PTR Name,
-                                ISL_CONST_DATA_PTR Value);
-
-ISL_STATUS
-EISL_RecycleSignatureAttributeEnumerator (ISL_ITERATOR_PTR Iterator);
-
-ISL_STATUS
-EISL_RecycleVerifiedSignatureRoot (ISL_VERIFIED_SIGNATURE_ROOT_PTR Root);
-
-
-/* Certificate Chain Methods */
-
-ISL_VERIFIED_CERTIFICATE_CHAIN_PTR
-EISL_CreateCertificateChainWithCredentialData (const ISL_CONST_DATA RootIssuer,
-                                               const ISL_CONST_DATA PublicKey,
-                                               const ISL_CONST_DATA CredentialsImage,
-                                               const ISL_CONST_DATA ModuleSearchPath);
-
-ISL_VERIFIED_CERTIFICATE_CHAIN_PTR
-EISL_CreateCertificateChainWithCredentialDataAndCertificate (const ISL_CONST_DATA Certificate,
-                                                             const ISL_CONST_DATA CredentialsImage,
-                                                             const ISL_CONST_DATA ModuleSearchPath);
-
-ISL_VERIFIED_CERTIFICATE_CHAIN_PTR
-EISL_CreateCertificateChain (ISL_CONST_DATA RootIssuer,
-                             ISL_CONST_DATA PublicKey,
-                             ISL_CONST_DATA Credential);
-
-ISL_VERIFIED_CERTIFICATE_CHAIN_PTR
-EISL_CreateCertificateChainWithCertificate (const ISL_CONST_DATA Certificate,
-                                            const ISL_CONST_DATA Credential);
-
-uint32
-EISL_CopyCertificateChain (ISL_VERIFIED_CERTIFICATE_CHAIN_PTR Verification,
-                           ISL_VERIFIED_CERTIFICATE_PTR Certs[],
-                           uint32 MaxCertificates);
-
-ISL_STATUS
-EISL_RecycleVerifiedCertificateChain (ISL_VERIFIED_CERTIFICATE_CHAIN_PTR Chain);
-
-
-/* Certificate Attribute Methods */
-
-ISL_STATUS
-EISL_FindCertificateAttribute (ISL_VERIFIED_CERTIFICATE_PTR Cert,
-                               ISL_CONST_DATA Name,
-                               ISL_CONST_DATA_PTR Value);
-
-ISL_ITERATOR_PTR
-EISL_CreateCertificateAttributeEnumerator (ISL_VERIFIED_CERTIFICATE_PTR Cert);
-
-ISL_STATUS
-EISL_GetNextCertificateAttribute (ISL_ITERATOR_PTR CertIterator,
-                                  ISL_CONST_DATA_PTR Name,
-                                  ISL_CONST_DATA_PTR Value);
-
-ISL_STATUS
-EISL_RecycleCertificateAttributeEnumerator (ISL_ITERATOR_PTR CertIterator);
-
-
-/* Manifest Section Object Methods */
-
-ISL_VERIFIED_SIGNATURE_ROOT_PTR
-EISL_GetManifestSignatureRoot (ISL_MANIFEST_SECTION_PTR Section);
-
-ISL_VERIFIED_MODULE_PTR
-EISL_VerifyAndLoadModule (ISL_MANIFEST_SECTION_PTR Section);
-
-ISL_VERIFIED_MODULE_PTR
-EISL_VerifyLoadedModule (ISL_MANIFEST_SECTION_PTR Section);
-
-ISL_STATUS
-EISL_FindManifestSectionAttribute (ISL_MANIFEST_SECTION_PTR Section,
-                                   ISL_CONST_DATA Name,
-                                   ISL_CONST_DATA_PTR Value);
-
-ISL_ITERATOR_PTR
-EISL_CreateManifestSectionAttributeEnumerator (ISL_MANIFEST_SECTION_PTR Section);
-
-ISL_STATUS
-EISL_GetNextManifestSectionAttribute (ISL_ITERATOR_PTR Iterator,
-                                      ISL_CONST_DATA_PTR Name,
-                                      ISL_CONST_DATA_PTR Value);
-
-ISL_STATUS
-EISL_RecycleManifestSectionAttributeEnumerator (ISL_ITERATOR_PTR Iterator);
-
-ISL_MANIFEST_SECTION_PTR
-EISL_GetModuleManifestSection (ISL_VERIFIED_MODULE_PTR Module);
-
-
-/* Secure Linkage Services */
-
-ISL_FUNCTION_PTR
-EISL_LocateProcedureAddress (ISL_VERIFIED_MODULE_PTR Module,
-                             ISL_CONST_DATA Name);
-
-#ifdef MACOSX
-#define EISL_GetReturnAddress(Address) \
-{\
-    /* Platform specific code in here */ \
-}
-#endif
-
-ISL_STATUS
-EISL_CheckAddressWithinModule (ISL_VERIFIED_MODULE_PTR Verification,
-                               ISL_FUNCTION_PTR Address);
-
-ISL_STATUS
-EISL_CheckDataAddressWithinModule (ISL_VERIFIED_MODULE_PTR Verification,
-                                   const void *Address);
-
-void *
-EISL_GetLibHandle (ISL_VERIFIED_MODULE_PTR Verification);
-
 #ifdef __cplusplus
 }
 #endif
diff -ruN /Applications/Xcode92.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Security.framework/Headers/emmspi.h /Applications/Xcode93-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Security.framework/Headers/emmspi.h
--- /Applications/Xcode92.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Security.framework/Headers/emmspi.h	2017-08-15 22:27:45.000000000 -0400
+++ /Applications/Xcode93-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Security.framework/Headers/emmspi.h	2018-01-18 00:52:10.000000000 -0500
@@ -85,13 +85,6 @@
 	CSSM_HINT_ADDRESS_SP =		1 << 1
 };
 
-CSSM_RETURN CSSMAPI
-ModuleManagerAuthenticate (CSSM_KEY_HIERARCHY KeyHierarchy,
-                           const CSSM_GUID *CssmGuid,
-                           const CSSM_GUID *AppGuid,
-                           CSSM_MANAGER_REGISTRATION_INFO_PTR FunctionTable)
-						DEPRECATED_IN_MAC_OS_X_VERSION_10_7_AND_LATER;
-
 #pragma clang diagnostic pop
 
 #ifdef __cplusplus
diff -ruN /Applications/Xcode92.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Security.framework/Headers/oids.h /Applications/Xcode93-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Security.framework/Headers/oids.h
--- /Applications/Xcode92.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Security.framework/Headers/oids.h	2017-08-15 22:27:45.000000000 -0400
+++ /Applications/Xcode93-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Security.framework/Headers/oids.h	2018-01-18 00:52:10.000000000 -0500
@@ -27,14 +27,17 @@
  *
  */
 
-#ifndef	_LIB_DER_OIDS_H_
-#define _LIB_DER_OIDS_H_
+#ifndef	_SECURITY_OIDS_H_
+#define _SECURITY_OIDS_H_
 
 #include <stdint.h>
 #include <string.h>
 
 __BEGIN_DECLS
 
+/* This is a subset of libDER's oids.h. If the types header has
+ * already been included, we should skip these typedef declarations. */
+#ifndef _LIB_DER_H_
 /*
  * Basic data types
  */
@@ -48,6 +51,7 @@
     DERByte		*data;
     DERSize		length;
 } DERItem;
+#endif    /* _LIB_DER_H_ */
 
 /* Algorithm oids. */
 extern const DERItem
@@ -149,4 +153,4 @@
 
 __END_DECLS
 
-#endif	/* _LIB_DER_OIDS_H_ */
+#endif	/* _SECURITY_OIDS_H_ */

```