#Security.framework
## Alex PR3344

``` diff
diff -ruN /Applications/Xcode92.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Security.framework/Headers/SecAccessControl.h /Applications/Xcode93-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Security.framework/Headers/SecAccessControl.h
--- /Applications/Xcode92.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Security.framework/Headers/SecAccessControl.h	2017-11-04 01:19:22.000000000 -0400
+++ /Applications/Xcode93-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Security.framework/Headers/SecAccessControl.h	2018-01-18 00:46:31.000000000 -0500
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
diff -ruN /Applications/Xcode92.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Security.framework/Headers/SecBase.h /Applications/Xcode93-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Security.framework/Headers/SecBase.h
--- /Applications/Xcode92.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Security.framework/Headers/SecBase.h	2017-08-10 01:55:52.000000000 -0400
+++ /Applications/Xcode93-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Security.framework/Headers/SecBase.h	2018-01-13 02:38:06.000000000 -0500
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
diff -ruN /Applications/Xcode92.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Security.framework/Headers/SecImportExport.h /Applications/Xcode93-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Security.framework/Headers/SecImportExport.h
--- /Applications/Xcode92.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Security.framework/Headers/SecImportExport.h	2017-08-12 00:38:41.000000000 -0400
+++ /Applications/Xcode93-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Security.framework/Headers/SecImportExport.h	2018-01-13 01:31:49.000000000 -0500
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
diff -ruN /Applications/Xcode92.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Security.framework/Headers/SecItem.h /Applications/Xcode93-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Security.framework/Headers/SecItem.h
--- /Applications/Xcode92.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Security.framework/Headers/SecItem.h	2017-08-10 01:55:55.000000000 -0400
+++ /Applications/Xcode93-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Security.framework/Headers/SecItem.h	2018-01-18 00:52:10.000000000 -0500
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
diff -ruN /Applications/Xcode92.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Security.framework/Headers/SecPolicy.h /Applications/Xcode93-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Security.framework/Headers/SecPolicy.h
--- /Applications/Xcode92.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Security.framework/Headers/SecPolicy.h	2017-08-10 01:12:06.000000000 -0400
+++ /Applications/Xcode93-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Security.framework/Headers/SecPolicy.h	2018-01-13 02:44:51.000000000 -0500
@@ -68,7 +68,7 @@
     __OSX_AVAILABLE_STARTING(__MAC_10_7, __IPHONE_7_0);
 extern const CFStringRef kSecPolicyAppleIPsec
     __OSX_AVAILABLE_STARTING(__MAC_10_7, __IPHONE_7_0);
-#if TARGET_OS_MAC && !TARGET_OS_IPHONE
+#if TARGET_OS_OSX
 extern const CFStringRef kSecPolicyAppleiChat
     __OSX_AVAILABLE_BUT_DEPRECATED(__MAC_10_7, __MAC_10_9, __IPHONE_NA, __IPHONE_NA);
 #endif
diff -ruN /Applications/Xcode92.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Security.framework/Headers/SecureTransport.h /Applications/Xcode93-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Security.framework/Headers/SecureTransport.h
--- /Applications/Xcode92.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Security.framework/Headers/SecureTransport.h	2017-08-10 01:46:25.000000000 -0400
+++ /Applications/Xcode93-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Security.framework/Headers/SecureTransport.h	2018-01-18 00:52:10.000000000 -0500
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

```