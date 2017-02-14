#Security.framework
https://bugzilla.xamarin.com/show_bug.cgi?id=52505

``` diff
diff -ruN /Applications/Xcode82.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/Security.framework/Headers/Authorization.h /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/Security.framework/Headers/Authorization.h
--- /Applications/Xcode82.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/Security.framework/Headers/Authorization.h	2016-10-09 19:29:38.000000000 -0400
+++ /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/Security.framework/Headers/Authorization.h	2017-01-16 20:17:28.000000000 -0500
@@ -54,7 +54,7 @@
 	
 	If any of the operations that the preference panel wishes to perform are currently not allowed the lock icon in the window would show up in the locked state.  Otherwise it would show up unlocked.
 	
-	When the user locks the lock AuthorizationFree() is called with the kAuthorizationFlagDestroyRights to destroy any authorization rights that have been aquired.
+	When the user locks the lock AuthorizationFree() is called with the kAuthorizationFlagDestroyRights to destroy any authorization rights that have been acquired.
 	
 	When the user unlocks the lock AuthorizationCreate() is called with the kAuthorizationFlagInteractionAllowed and kAuthorizationFlagExtendRights flags to obtain all required rights.  The old authorization object can be freed by calling AuthorizationFree() with no flags.
 
@@ -176,7 +176,7 @@
 } AuthorizationItemSet;
 
 
-
+static const size_t kAuthorizationExternalFormLength = 32;
 /*!
 	@struct AuthorizationExternalForm
 	An AuthorizationExternalForm structure can hold the externalized form of
@@ -188,8 +188,6 @@
 	SECURITY NOTE: Applications should take care to not disclose the AuthorizationExternalForm to
 	potential attackers since it would authorize rights to them.
 */
-static const size_t kAuthorizationExternalFormLength = 32;
-
 typedef struct {
 	char bytes[kAuthorizationExternalFormLength];
 } AuthorizationExternalForm;
@@ -232,7 +230,7 @@
     @param rights (input/optional) An AuthorizationItemSet containing rights for which authorization is being requested.  If none are specified the resulting AuthorizationRef will authorize nothing at all.
     @param environment (input/optional) An AuthorizationItemSet containing environment state used when making the autorization decision.  See the AuthorizationEnvironment type for details.
     @param flags (input) options specified by the AuthorizationFlags enum.  set all unused bits to zero to allow for future expansion.
-    @param authorization (output optional) A pointer to an AuthorizationRef to be returned.  When the returned AuthorizationRef is no longer needed AuthorizationFree should be called to prevent anyone from using the aquired rights.  If NULL is specified no new rights are returned, but the system will attempt to authorize all the requested rights and return the appropriate status.
+    @param authorization (output optional) A pointer to an AuthorizationRef to be returned.  When the returned AuthorizationRef is no longer needed AuthorizationFree should be called to prevent anyone from using the acquired rights.  If NULL is specified no new rights are returned, but the system will attempt to authorize all the requested rights and return the appropriate status.
 
     @result errAuthorizationSuccess 0 authorization or all requested rights succeeded.
 
diff -ruN /Applications/Xcode82.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/Security.framework/Headers/AuthorizationTags.h /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/Security.framework/Headers/AuthorizationTags.h
--- /Applications/Xcode82.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/Security.framework/Headers/AuthorizationTags.h	2016-10-09 19:29:38.000000000 -0400
+++ /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/Security.framework/Headers/AuthorizationTags.h	2017-01-16 20:17:28.000000000 -0500
@@ -60,7 +60,7 @@
 	@define kAuthorizationRightExecute
 	The name of the AuthorizationItem that should be passed into the rights when preauthorizing for a call to AuthorizationExecuteWithPrivileges().
 	
-	You need to aquire this right to be able to perform a AuthorizationExecuteWithPrivileges() operation.  In addtion to this right you should obtain whatever rights the tool you are executing with privileges need to perform it's operation on your behalf.  Currently no options are supported but you should pass in the full path of the tool you wish to execute in the value and valueLength fields.  In the future we will limit the right to only execute the requested path, and we will display this information to the user.
+	You need to acquire this right to be able to perform a AuthorizationExecuteWithPrivileges() operation.  In addtion to this right you should obtain whatever rights the tool you are executing with privileges need to perform it's operation on your behalf.  Currently no options are supported but you should pass in the full path of the tool you wish to execute in the value and valueLength fields.  In the future we will limit the right to only execute the requested path, and we will display this information to the user.
 */
 #define kAuthorizationRightExecute "system.privilege.admin"
 
diff -ruN /Applications/Xcode82.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/Security.framework/Headers/CMSEncoder.h /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/Security.framework/Headers/CMSEncoder.h
--- /Applications/Xcode82.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/Security.framework/Headers/CMSEncoder.h	2016-10-09 19:29:38.000000000 -0400
+++ /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/Security.framework/Headers/CMSEncoder.h	2017-01-16 20:17:28.000000000 -0500
@@ -243,7 +243,7 @@
  * Standard signed attributes, optionally specified in 
  * CMSEncoderAddSignedAttributes().
  */
-typedef CF_ENUM(uint32_t, CMSSignedAttributes) {
+typedef CF_OPTIONS(uint32_t, CMSSignedAttributes) {
 	kCMSAttrNone						= 0x0000,
     /* 
      * S/MIME Capabilities - identifies supported signature, encryption, and
diff -ruN /Applications/Xcode82.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/Security.framework/Headers/SecAccessControl.h /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/Security.framework/Headers/SecAccessControl.h
--- /Applications/Xcode82.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/Security.framework/Headers/SecAccessControl.h	2016-10-09 19:29:38.000000000 -0400
+++ /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/Security.framework/Headers/SecAccessControl.h	2017-01-14 00:54:18.000000000 -0500
@@ -48,13 +48,13 @@
 
 typedef CF_OPTIONS(CFOptionFlags, SecAccessControlCreateFlags) {
     kSecAccessControlUserPresence           = 1 << 0,                                 // User presence policy using Touch ID or Passcode. Touch ID does not have to be available or enrolled. Item is still accessible by Touch ID even if fingers are added or removed.
-    kSecAccessControlTouchIDAny             CF_ENUM_AVAILABLE(10_12, 9_0) = 1u << 1,   // Constraint: Touch ID (any finger). Touch ID must be available and at least one finger must be enrolled. Item is still accessible by Touch ID even if fingers are added or removed.
-    kSecAccessControlTouchIDCurrentSet      CF_ENUM_AVAILABLE(10_12, 9_0) = 1u << 3,   // Constraint: Touch ID from the set of currently enrolled fingers. Touch ID must be available and at least one finger must be enrolled. When fingers are added or removed, the item is invalidated.
+    kSecAccessControlTouchIDAny             CF_ENUM_AVAILABLE(10_12_1, 9_0) = 1u << 1,   // Constraint: Touch ID (any finger). Touch ID must be available and at least one finger must be enrolled. Item is still accessible by Touch ID even if fingers are added or removed.
+    kSecAccessControlTouchIDCurrentSet      CF_ENUM_AVAILABLE(10_12_1, 9_0) = 1u << 3,   // Constraint: Touch ID from the set of currently enrolled fingers. Touch ID must be available and at least one finger must be enrolled. When fingers are added or removed, the item is invalidated.
     kSecAccessControlDevicePasscode         CF_ENUM_AVAILABLE(10_11, 9_0) = 1u << 4,   // Constraint: Device passcode
-    kSecAccessControlOr                     CF_ENUM_AVAILABLE(10_12, 9_0) = 1u << 14,  // Constraint logic operation: when using more than one constraint, at least one of them must be satisfied.
-    kSecAccessControlAnd                    CF_ENUM_AVAILABLE(10_12, 9_0) = 1u << 15,  // Constraint logic operation: when using more than one constraint, all must be satisfied.
-    kSecAccessControlPrivateKeyUsage        CF_ENUM_AVAILABLE(10_12, 9_0) = 1u << 30,  // Create access control for private key operations (i.e. sign operation)
-    kSecAccessControlApplicationPassword    CF_ENUM_AVAILABLE(10_12, 9_0) = 1u << 31,  // Security: Application provided password for data encryption key generation. This is not a constraint but additional item encryption mechanism.
+    kSecAccessControlOr                     CF_ENUM_AVAILABLE(10_12_1, 9_0) = 1u << 14,  // Constraint logic operation: when using more than one constraint, at least one of them must be satisfied.
+    kSecAccessControlAnd                    CF_ENUM_AVAILABLE(10_12_1, 9_0) = 1u << 15,  // Constraint logic operation: when using more than one constraint, all must be satisfied.
+    kSecAccessControlPrivateKeyUsage        CF_ENUM_AVAILABLE(10_12_1, 9_0) = 1u << 30,  // Create access control for private key operations (i.e. sign operation)
+    kSecAccessControlApplicationPassword    CF_ENUM_AVAILABLE(10_12_1, 9_0) = 1u << 31,  // Security: Application provided password for data encryption key generation. This is not a constraint but additional item encryption mechanism.
 } __OSX_AVAILABLE_STARTING(__MAC_10_10, __IPHONE_8_0);
 
 /*!
diff -ruN /Applications/Xcode82.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/Security.framework/Headers/SecBase.h /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/Security.framework/Headers/SecBase.h
--- /Applications/Xcode82.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/Security.framework/Headers/SecBase.h	2016-05-03 18:21:23.000000000 -0400
+++ /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/Security.framework/Headers/SecBase.h	2017-01-16 20:17:28.000000000 -0500
@@ -1,15 +1,15 @@
 /*
- * Copyright (c) 2000-2014 Apple Inc. All Rights Reserved.
+ * Copyright (c) 2000-2016 Apple Inc. All Rights Reserved.
  *
  * @APPLE_LICENSE_HEADER_START@
- * 
+ *
  * This file contains Original Code and/or Modifications of Original Code
  * as defined in and that are subject to the Apple Public Source License
  * Version 2.0 (the 'License'). You may not use this file except in
  * compliance with the License. Please obtain a copy of the License at
  * http://www.opensource.apple.com/apsl/ and read it before using this
  * file.
- * 
+ *
  * The Original Code and all software distributed under the License are
  * distributed on an 'AS IS' basis, WITHOUT WARRANTY OF ANY KIND, EITHER
  * EXPRESS OR IMPLIED, AND APPLE HEREBY DISCLAIMS ALL SUCH WARRANTIES,
@@ -17,54 +17,113 @@
  * FITNESS FOR A PARTICULAR PURPOSE, QUIET ENJOYMENT OR NON-INFRINGEMENT.
  * Please see the License for the specific language governing rights and
  * limitations under the License.
- * 
+ *
  * @APPLE_LICENSE_HEADER_END@
  */
 
-/*!
-	@header SecBase
-	SecBase contains common declarations for the Security functions.
-*/
-
 #ifndef _SECURITY_SECBASE_H_
 #define _SECURITY_SECBASE_H_
 
+#include <TargetConditionals.h>
 #include <CoreFoundation/CFBase.h>
 #include <AvailabilityMacros.h>
 
+#if TARGET_OS_OSX
+  #ifdef SEC_IOS_ON_OSX
+    #define SEC_OS_IPHONE 1
+    #define SEC_OS_IPHONE_INCLUDES 0
+
+    #define SEC_OS_OSX 0
+    #define SEC_OS_OSX_INCLUDES 1
+  #endif // SEC_IOS_ON_OSX
+#endif // TARGET_OS_OSX
+
+#ifndef SEC_OS_IPHONE
+    // block above did not fire; set flags to current platform
+    #define SEC_OS_IPHONE TARGET_OS_IPHONE
+    #define SEC_OS_IPHONE_INCLUDES TARGET_OS_IPHONE
+
+    #define SEC_OS_OSX TARGET_OS_OSX
+    #define SEC_OS_OSX_INCLUDES TARGET_OS_OSX
+#endif
+
+#if SEC_OS_IPHONE
+#include <sys/cdefs.h>
+#endif
+
 #if defined(__clang__)
 #define SEC_DEPRECATED_ATTRIBUTE DEPRECATED_ATTRIBUTE
 #else
 #define SEC_DEPRECATED_ATTRIBUTE
 #endif
 
-#if defined(__cplusplus)
-extern "C" {
-#endif
+__BEGIN_DECLS
 
 CF_ASSUME_NONNULL_BEGIN
 CF_IMPLICIT_BRIDGING_ENABLED
 
-#ifndef __SEC_TYPES__
-#define __SEC_TYPES__
+
+#if SEC_OS_IPHONE
+#define SECTYPE(a) __##a
+#elif SEC_OS_OSX
+#define SECTYPE(a) Opaque##a##Ref
+#endif
+
+/*!
+    @typedef SecCertificateRef
+    @abstract CFType representing a X.509 certificate.
+    See SecCertificate.h for details.
+*/
+typedef struct CF_BRIDGED_TYPE(id) SECTYPE(SecCertificate) *SecCertificateRef;
+
+/*!
+    @typedef SecIdentityRef
+    @abstract CFType representing an identity, which contains
+    a SecKeyRef and an associated SecCertificateRef. See
+    SecIdentity.h for details.
+*/
+typedef struct CF_BRIDGED_TYPE(id) SECTYPE(SecIdentity) *SecIdentityRef;
+
+/*!
+    @typedef SecKeyRef
+    @abstract CFType representing a cryptographic key. See
+    SecKey.h for details.
+*/
+typedef struct CF_BRIDGED_TYPE(id) SECTYPE(SecKey) *SecKeyRef;
+
+/*!
+    @typedef SecPolicyRef
+    @abstract CFType representing a X.509 certificate trust policy.
+    See SecPolicy.h for details.
+*/
+typedef struct CF_BRIDGED_TYPE(id) SECTYPE(SecPolicy) *SecPolicyRef;
+
+/*!
+    @typedef SecAccessControl
+    @abstract CFType representing access control for an item.
+    SecAccessControl.h for details.
+*/
+typedef struct CF_BRIDGED_TYPE(id) SECTYPE(SecAccessControl) *SecAccessControlRef;
+
+#if SEC_OS_OSX_INCLUDES
 
 /*!
     @typedef SecKeychainRef
     @abstract Contains information about a keychain.
 */
-typedef struct CF_BRIDGED_TYPE(id) OpaqueSecKeychainRef *SecKeychainRef;
+typedef struct CF_BRIDGED_TYPE(id) SECTYPE(SecKeychain) *SecKeychainRef;
 
 /*!
     @typedef SecKeychainItemRef
     @abstract Contains information about a keychain item.
 */
-typedef struct CF_BRIDGED_TYPE(id) OpaqueSecKeychainItemRef *SecKeychainItemRef;
+typedef struct CF_BRIDGED_TYPE(id) SECTYPE(SecKeychainItem) *SecKeychainItemRef;
 
 /*!
     @typedef SecKeychainSearchRef
     @abstract Contains information about a keychain search.
 */
-typedef struct CF_BRIDGED_TYPE(id) OpaqueSecKeychainSearchRef *SecKeychainSearchRef;
+typedef struct CF_BRIDGED_TYPE(id) SECTYPE(SecKeychainSearch) *SecKeychainSearchRef;
 
 /*!
     @typedef SecKeychainAttrType
@@ -81,7 +140,7 @@
 */
 struct SecKeychainAttribute
 {
-    SecKeychainAttrType	tag;
+    SecKeychainAttrType tag;
     UInt32 length;
     void *data;
 };
@@ -111,61 +170,30 @@
     @abstract Represents the status of a keychain.
 */
 typedef UInt32 SecKeychainStatus;
-#endif
 
 /*!
     @typedef SecTrustedApplicationRef
     @abstract Contains information about a trusted application.
 */
-typedef struct CF_BRIDGED_TYPE(id) OpaqueSecTrustedApplicationRef *SecTrustedApplicationRef;
-
-/*!
-    @typedef SecPolicyRef
-    @abstract Contains information about a policy.
-*/
-typedef struct CF_BRIDGED_TYPE(id) OpaqueSecPolicyRef *SecPolicyRef;
-
-/*!
-    @typedef SecCertificateRef
-    @abstract Contains information about a certificate.
-*/
-typedef struct CF_BRIDGED_TYPE(id) OpaqueSecCertificateRef *SecCertificateRef;
+typedef struct CF_BRIDGED_TYPE(id) SECTYPE(SecTrustedApplication) *SecTrustedApplicationRef;
 
 /*!
     @typedef SecAccessRef
     @abstract Contains information about an access.
 */
-typedef struct CF_BRIDGED_TYPE(id) OpaqueSecAccessRef *SecAccessRef;
-
-/*!
-    @typedef SecIdentityRef
-    @abstract Contains information about an identity.
-*/
-typedef struct CF_BRIDGED_TYPE(id) OpaqueSecIdentityRef *SecIdentityRef;
-
-/*!
-    @typedef SecKeyRef
-    @abstract Contains information about a key.
-*/
-typedef struct CF_BRIDGED_TYPE(id) OpaqueSecKeyRef *SecKeyRef;
+typedef struct CF_BRIDGED_TYPE(id) SECTYPE(SecAccess) *SecAccessRef;
 
 /*!
     @typedef SecACLRef
     @abstract Contains information about an access control list (ACL) entry.
 */
-typedef struct CF_BRIDGED_TYPE(id) OpaqueSecTrustRef *SecACLRef;
-
-/*!
-    @typedef SecAccessControlRef
-    @abstract CFType representing access control for an item.
-*/
-typedef struct CF_BRIDGED_TYPE(id) OpaqueSecAccessControl *SecAccessControlRef;
+typedef struct CF_BRIDGED_TYPE(id) SECTYPE(SecTrust) *SecACLRef;
 
 /*!
     @typedef SecPasswordRef
     @abstract Contains information about a password.
 */
-typedef struct CF_BRIDGED_TYPE(id) OpaqueSecPasswordRef *SecPasswordRef;
+typedef struct CF_BRIDGED_TYPE(id) SECTYPE(SecPassword) *SecPasswordRef;
 
 /*!
     @typedef SecKeychainAttributeInfo
@@ -179,7 +207,7 @@
 {
     UInt32 count;
     UInt32 *tag;
-	UInt32 *format;
+    UInt32 *format;
 };
 typedef struct SecKeychainAttributeInfo  SecKeychainAttributeInfo;
 
@@ -193,6 +221,12 @@
 __nullable
 CFStringRef SecCopyErrorMessageString(OSStatus status, void * __nullable reserved)
     __OSX_AVAILABLE_STARTING(__MAC_10_3, __IPHONE_NA);
+
+#endif // SEC_OS_OSX_INCLUDES
+
+#undef SECTYPE
+
+
 /*!
 @enum Security Error Codes
 @abstract Result codes returned from Security framework functions.
@@ -201,7 +235,7 @@
 @constant errSecDskFull Disk Full error.
 @constant errSecIO I/O error.
 @constant errSecParam One or more parameters passed to a function were not valid.
-@constant errSecWrPerm	Write permissions error.
+@constant errSecWrPerm    Write permissions error.
 @constant errSecAllocate Failed to allocate memory.
 @constant errSecUserCanceled User canceled the operation.
 @constant errSecBadReq Bad parameter or invalid state for operation.
@@ -264,392 +298,391 @@
 
 CF_ENUM(OSStatus)
 {
-    errSecSuccess                = 0,       /* No error. */
-    errSecUnimplemented          = -4,      /* Function or operation not implemented. */
-    errSecDskFull                = -34,
-    errSecIO                     = -36,     /*I/O error (bummers)*/
-
-    errSecParam                  = -50,     /* One or more parameters passed to a function were not valid. */
-    errSecWrPerm                 = -61,     /* write permissions error*/
-    errSecAllocate               = -108,    /* Failed to allocate memory. */
-    errSecUserCanceled           = -128,    /* User canceled the operation. */
-    errSecBadReq                 = -909,    /* Bad parameter or invalid state for operation. */
-
-    errSecInternalComponent      = -2070,
-    errSecCoreFoundationUnknown  = -4960,
-
-    errSecNotAvailable           = -25291,	/* No keychain is available. You may need to restart your computer. */
-    errSecReadOnly               = -25292,	/* This keychain cannot be modified. */
-    errSecAuthFailed             = -25293,	/* The user name or passphrase you entered is not correct. */
-    errSecNoSuchKeychain         = -25294,	/* The specified keychain could not be found. */
-    errSecInvalidKeychain        = -25295,	/* The specified keychain is not a valid keychain file. */
-    errSecDuplicateKeychain      = -25296,	/* A keychain with the same name already exists. */
-    errSecDuplicateCallback      = -25297,	/* The specified callback function is already installed. */
-    errSecInvalidCallback        = -25298,	/* The specified callback function is not valid. */
-    errSecDuplicateItem          = -25299,	/* The specified item already exists in the keychain. */
-    errSecItemNotFound           = -25300,	/* The specified item could not be found in the keychain. */
-    errSecBufferTooSmall         = -25301,	/* There is not enough memory available to use the specified item. */
-    errSecDataTooLarge           = -25302,	/* This item contains information which is too large or in a format that cannot be displayed. */
-    errSecNoSuchAttr             = -25303,	/* The specified attribute does not exist. */
-    errSecInvalidItemRef         = -25304,	/* The specified item is no longer valid. It may have been deleted from the keychain. */
-    errSecInvalidSearchRef       = -25305,	/* Unable to search the current keychain. */
-    errSecNoSuchClass            = -25306,	/* The specified item does not appear to be a valid keychain item. */
-    errSecNoDefaultKeychain      = -25307,	/* A default keychain could not be found. */
-    errSecInteractionNotAllowed  = -25308,	/* User interaction is not allowed. */
-    errSecReadOnlyAttr           = -25309,	/* The specified attribute could not be modified. */
-    errSecWrongSecVersion        = -25310,	/* This keychain was created by a different version of the system software and cannot be opened. */
-    errSecKeySizeNotAllowed      = -25311,	/* This item specifies a key size which is too large. */
-    errSecNoStorageModule        = -25312,	/* A required component (data storage module) could not be loaded. You may need to restart your computer. */
-    errSecNoCertificateModule    = -25313,	/* A required component (certificate module) could not be loaded. You may need to restart your computer. */
-    errSecNoPolicyModule         = -25314,	/* A required component (policy module) could not be loaded. You may need to restart your computer. */
-    errSecInteractionRequired    = -25315,	/* User interaction is required, but is currently not allowed. */
-    errSecDataNotAvailable       = -25316,	/* The contents of this item cannot be retrieved. */
-    errSecDataNotModifiable      = -25317,	/* The contents of this item cannot be modified. */
-    errSecCreateChainFailed      = -25318,	/* One or more certificates required to validate this certificate cannot be found. */
-    errSecInvalidPrefsDomain     = -25319,	/* The specified preferences domain is not valid. */
-    errSecInDarkWake             = -25320,	/* In dark wake, no UI possible */
-
-	errSecACLNotSimple           = -25240,	/* The specified access control list is not in standard (simple) form. */
-	errSecPolicyNotFound         = -25241,	/* The specified policy cannot be found. */
-	errSecInvalidTrustSetting    = -25242,	/* The specified trust setting is invalid. */
-	errSecNoAccessForItem        = -25243,	/* The specified item has no access control. */
-	errSecInvalidOwnerEdit       = -25244,	/* Invalid attempt to change the owner of this item. */
-	errSecTrustNotAvailable      = -25245,	/* No trust results are available. */
-	errSecUnsupportedFormat      = -25256,	/* Import/Export format unsupported. */
-	errSecUnknownFormat          = -25257,	/* Unknown format in import. */
-	errSecKeyIsSensitive         = -25258,	/* Key material must be wrapped for export. */
-	errSecMultiplePrivKeys       = -25259,	/* An attempt was made to import multiple private keys. */
-	errSecPassphraseRequired     = -25260,	/* Passphrase is required for import/export. */
-	errSecInvalidPasswordRef     = -25261,	/* The password reference was invalid. */
-	errSecInvalidTrustSettings   = -25262,	/* The Trust Settings Record was corrupted. */
-	errSecNoTrustSettings        = -25263,	/* No Trust Settings were found. */
-	errSecPkcs12VerifyFailure    = -25264,	/* MAC verification failed during PKCS12 import (wrong password?) */
-	errSecNotSigner              = -26267,	/* A certificate was not signed by its proposed parent. */
-
-	errSecDecode                 = -26275,	/* Unable to decode the provided data. */
-
-	errSecServiceNotAvailable			= -67585,	/* The required service is not available. */
-	errSecInsufficientClientID			= -67586,	/* The client ID is not correct. */
-	errSecDeviceReset						= -67587,	/* A device reset has occurred. */
-	errSecDeviceFailed					= -67588,	/* A device failure has occurred. */
-	errSecAppleAddAppACLSubject			= -67589,	/* Adding an application ACL subject failed. */
-	errSecApplePublicKeyIncomplete		= -67590,	/* The public key is incomplete. */
-	errSecAppleSignatureMismatch		= -67591,	/* A signature mismatch has occurred. */
-	errSecAppleInvalidKeyStartDate		= -67592,	/* The specified key has an invalid start date. */
-	errSecAppleInvalidKeyEndDate		= -67593,	/* The specified key has an invalid end date. */
-	errSecConversionError				= -67594,	/* A conversion error has occurred. */
-	errSecAppleSSLv2Rollback			= -67595,	/* A SSLv2 rollback error has occurred. */
-	errSecDiskFull						= -34,		/* The disk is full. */
-	errSecQuotaExceeded					= -67596,	/* The quota was exceeded. */
-	errSecFileTooBig						= -67597,	/* The file is too big. */
-	errSecInvalidDatabaseBlob			= -67598,	/* The specified database has an invalid blob. */
-	errSecInvalidKeyBlob					= -67599,	/* The specified database has an invalid key blob. */
-	errSecIncompatibleDatabaseBlob		= -67600,	/* The specified database has an incompatible blob. */
-	errSecIncompatibleKeyBlob			= -67601,	/* The specified database has an incompatible key blob. */
-	errSecHostNameMismatch				= -67602,	/* A host name mismatch has occurred. */
-	errSecUnknownCriticalExtensionFlag	= -67603,	/* There is an unknown critical extension flag. */
-	errSecNoBasicConstraints			= -67604,	/* No basic constraints were found. */
-	errSecNoBasicConstraintsCA			= -67605,	/* No basic CA constraints were found. */
-	errSecInvalidAuthorityKeyID			= -67606,	/* The authority key ID is not valid. */
-	errSecInvalidSubjectKeyID			= -67607,	/* The subject key ID is not valid. */
-	errSecInvalidKeyUsageForPolicy		= -67608,	/* The key usage is not valid for the specified policy. */
-	errSecInvalidExtendedKeyUsage		= -67609,	/* The extended key usage is not valid. */
-	errSecInvalidIDLinkage				= -67610,	/* The ID linkage is not valid. */
-	errSecPathLengthConstraintExceeded	= -67611,	/* The path length constraint was exceeded. */
-	errSecInvalidRoot						= -67612,	/* The root or anchor certificate is not valid. */
-	errSecCRLExpired						= -67613,	/* The CRL has expired. */
-	errSecCRLNotValidYet					= -67614,	/* The CRL is not yet valid. */
-	errSecCRLNotFound						= -67615,	/* The CRL was not found. */
-	errSecCRLServerDown					= -67616,	/* The CRL server is down. */
-	errSecCRLBadURI						= -67617,	/* The CRL has a bad Uniform Resource Identifier. */
-	errSecUnknownCertExtension			= -67618,	/* An unknown certificate extension was encountered. */
-	errSecUnknownCRLExtension			= -67619,	/* An unknown CRL extension was encountered. */
-	errSecCRLNotTrusted					= -67620,	/* The CRL is not trusted. */
-	errSecCRLPolicyFailed				= -67621,	/* The CRL policy failed. */
-	errSecIDPFailure						= -67622,	/* The issuing distribution point was not valid. */
-	errSecSMIMEEmailAddressesNotFound	= -67623,	/* An email address mismatch was encountered. */
-	errSecSMIMEBadExtendedKeyUsage		= -67624,	/* The appropriate extended key usage for SMIME was not found. */
-	errSecSMIMEBadKeyUsage				= -67625,	/* The key usage is not compatible with SMIME. */
-	errSecSMIMEKeyUsageNotCritical		= -67626,	/* The key usage extension is not marked as critical. */
-	errSecSMIMENoEmailAddress			= -67627,	/* No email address was found in the certificate. */
-	errSecSMIMESubjAltNameNotCritical	= -67628,	/* The subject alternative name extension is not marked as critical. */
-	errSecSSLBadExtendedKeyUsage		= -67629,	/* The appropriate extended key usage for SSL was not found. */
-	errSecOCSPBadResponse				= -67630,	/* The OCSP response was incorrect or could not be parsed. */
-	errSecOCSPBadRequest					= -67631,	/* The OCSP request was incorrect or could not be parsed. */
-	errSecOCSPUnavailable				= -67632,	/* OCSP service is unavailable. */
-	errSecOCSPStatusUnrecognized		= -67633,	/* The OCSP server did not recognize this certificate. */
-	errSecEndOfData							= -67634,	/* An end-of-data was detected. */
-	errSecIncompleteCertRevocationCheck	= -67635,	/* An incomplete certificate revocation check occurred. */
-	errSecNetworkFailure						= -67636,	/* A network failure occurred. */
-	errSecOCSPNotTrustedToAnchor			= -67637,	/* The OCSP response was not trusted to a root or anchor certificate. */
-	errSecRecordModified						= -67638,	/* The record was modified. */
-	errSecOCSPSignatureError				= -67639,	/* The OCSP response had an invalid signature. */
-	errSecOCSPNoSigner						= -67640,	/* The OCSP response had no signer. */
-	errSecOCSPResponderMalformedReq		= -67641,	/* The OCSP responder was given a malformed request. */
-	errSecOCSPResponderInternalError		= -67642,	/* The OCSP responder encountered an internal error. */
-	errSecOCSPResponderTryLater				= -67643,	/* The OCSP responder is busy, try again later. */
-	errSecOCSPResponderSignatureRequired	= -67644,	/* The OCSP responder requires a signature. */
-	errSecOCSPResponderUnauthorized		= -67645,	/* The OCSP responder rejected this request as unauthorized. */
-	errSecOCSPResponseNonceMismatch		= -67646,	/* The OCSP response nonce did not match the request. */
-	errSecCodeSigningBadCertChainLength	= -67647,	/* Code signing encountered an incorrect certificate chain length. */
-	errSecCodeSigningNoBasicConstraints	= -67648,	/* Code signing found no basic constraints. */
-	errSecCodeSigningBadPathLengthConstraint= -67649,	/* Code signing encountered an incorrect path length constraint. */
-	errSecCodeSigningNoExtendedKeyUsage		= -67650,	/* Code signing found no extended key usage. */
-	errSecCodeSigningDevelopment			= -67651,	/* Code signing indicated use of a development-only certificate. */
-	errSecResourceSignBadCertChainLength	= -67652,	/* Resource signing has encountered an incorrect certificate chain length. */
-	errSecResourceSignBadExtKeyUsage		= -67653,	/* Resource signing has encountered an error in the extended key usage. */
-	errSecTrustSettingDeny					= -67654,	/* The trust setting for this policy was set to Deny. */
-	errSecInvalidSubjectName				= -67655,	/* An invalid certificate subject name was encountered. */
-	errSecUnknownQualifiedCertStatement	= -67656,	/* An unknown qualified certificate statement was encountered. */
-	errSecMobileMeRequestQueued				= -67657,	/* The MobileMe request will be sent during the next connection. */
-	errSecMobileMeRequestRedirected		= -67658,	/* The MobileMe request was redirected. */
-	errSecMobileMeServerError				= -67659,	/* A MobileMe server error occurred. */
-	errSecMobileMeServerNotAvailable		= -67660,	/* The MobileMe server is not available. */
-	errSecMobileMeServerAlreadyExists		= -67661,	/* The MobileMe server reported that the item already exists. */
-	errSecMobileMeServerServiceErr			= -67662,	/* A MobileMe service error has occurred. */
-	errSecMobileMeRequestAlreadyPending	= -67663,	/* A MobileMe request is already pending. */
-	errSecMobileMeNoRequestPending			= -67664,	/* MobileMe has no request pending. */
-	errSecMobileMeCSRVerifyFailure			= -67665,	/* A MobileMe CSR verification failure has occurred. */
-	errSecMobileMeFailedConsistencyCheck	= -67666,	/* MobileMe has found a failed consistency check. */
-	errSecNotInitialized						= -67667,	/* A function was called without initializing CSSM. */
-	errSecInvalidHandleUsage				= -67668,	/* The CSSM handle does not match with the service type. */
-	errSecPVCReferentNotFound				= -67669,	/* A reference to the calling module was not found in the list of authorized callers. */
-	errSecFunctionIntegrityFail				= -67670,	/* A function address was not within the verified module. */
-	errSecInternalError						= -67671,	/* An internal error has occurred. */
-	errSecMemoryError							= -67672,	/* A memory error has occurred. */
-	errSecInvalidData							= -67673,	/* Invalid data was encountered. */
-	errSecMDSError							= -67674,	/* A Module Directory Service error has occurred. */
-	errSecInvalidPointer						= -67675,	/* An invalid pointer was encountered. */
-	errSecSelfCheckFailed					= -67676,	/* Self-check has failed. */
-	errSecFunctionFailed						= -67677,	/* A function has failed. */
-	errSecModuleManifestVerifyFailed		= -67678,	/* A module manifest verification failure has occurred. */
-	errSecInvalidGUID							= -67679,	/* An invalid GUID was encountered. */
-	errSecInvalidHandle						= -67680,	/* An invalid handle was encountered. */
-	errSecInvalidDBList						= -67681,	/* An invalid DB list was encountered. */
-	errSecInvalidPassthroughID				= -67682,	/* An invalid passthrough ID was encountered. */
-	errSecInvalidNetworkAddress				= -67683,	/* An invalid network address was encountered. */
-	errSecCRLAlreadySigned					= -67684,	/* The certificate revocation list is already signed. */
-	errSecInvalidNumberOfFields				= -67685,	/* An invalid number of fields were encountered. */
-	errSecVerificationFailure				= -67686,	/* A verification failure occurred. */
-	errSecUnknownTag							= -67687,	/* An unknown tag was encountered. */
-	errSecInvalidSignature					= -67688,	/* An invalid signature was encountered. */
-	errSecInvalidName							= -67689,	/* An invalid name was encountered. */
-	errSecInvalidCertificateRef				= -67690,	/* An invalid certificate reference was encountered. */
-	errSecInvalidCertificateGroup			= -67691,	/* An invalid certificate group was encountered. */
-	errSecTagNotFound							= -67692,	/* The specified tag was not found. */
-	errSecInvalidQuery						= -67693,	/* The specified query was not valid. */
-	errSecInvalidValue						= -67694,	/* An invalid value was detected. */
-	errSecCallbackFailed						= -67695,	/* A callback has failed. */
-	errSecACLDeleteFailed					= -67696,	/* An ACL delete operation has failed. */
-	errSecACLReplaceFailed					= -67697,	/* An ACL replace operation has failed. */
-	errSecACLAddFailed						= -67698,	/* An ACL add operation has failed. */
-	errSecACLChangeFailed					= -67699,	/* An ACL change operation has failed. */
-	errSecInvalidAccessCredentials			= -67700,	/* Invalid access credentials were encountered. */
-	errSecInvalidRecord						= -67701,	/* An invalid record was encountered. */
-	errSecInvalidACL							= -67702,	/* An invalid ACL was encountered. */
-	errSecInvalidSampleValue				= -67703,	/* An invalid sample value was encountered. */
-	errSecIncompatibleVersion				= -67704,	/* An incompatible version was encountered. */
-	errSecPrivilegeNotGranted				= -67705,	/* The privilege was not granted. */
-	errSecInvalidScope						= -67706,	/* An invalid scope was encountered. */
-	errSecPVCAlreadyConfigured				= -67707,	/* The PVC is already configured. */
-	errSecInvalidPVC							= -67708,	/* An invalid PVC was encountered. */
-	errSecEMMLoadFailed						= -67709,	/* The EMM load has failed. */
-	errSecEMMUnloadFailed					= -67710,	/* The EMM unload has failed. */
-	errSecAddinLoadFailed					= -67711,	/* The add-in load operation has failed. */
-	errSecInvalidKeyRef						= -67712,	/* An invalid key was encountered. */
-	errSecInvalidKeyHierarchy				= -67713,	/* An invalid key hierarchy was encountered. */
-	errSecAddinUnloadFailed					= -67714,	/* The add-in unload operation has failed. */
-	errSecLibraryReferenceNotFound			= -67715,	/* A library reference was not found. */
-	errSecInvalidAddinFunctionTable		= -67716,	/* An invalid add-in function table was encountered. */
-	errSecInvalidServiceMask				= -67717,	/* An invalid service mask was encountered. */
-	errSecModuleNotLoaded					= -67718,	/* A module was not loaded. */
-	errSecInvalidSubServiceID				= -67719,	/* An invalid subservice ID was encountered. */
-	errSecAttributeNotInContext				= -67720,	/* An attribute was not in the context. */
-	errSecModuleManagerInitializeFailed	= -67721,	/* A module failed to initialize. */
-	errSecModuleManagerNotFound				= -67722,	/* A module was not found. */
-	errSecEventNotificationCallbackNotFound	= -67723,	/* An event notification callback was not found. */
-	errSecInputLengthError					= -67724,	/* An input length error was encountered. */
-	errSecOutputLengthError					= -67725,	/* An output length error was encountered. */
-	errSecPrivilegeNotSupported				= -67726,	/* The privilege is not supported. */
-	errSecDeviceError							= -67727,	/* A device error was encountered. */
-	errSecAttachHandleBusy					= -67728,	/* The CSP handle was busy. */
-	errSecNotLoggedIn							= -67729,	/* You are not logged in. */
-	errSecAlgorithmMismatch					= -67730,	/* An algorithm mismatch was encountered. */
-	errSecKeyUsageIncorrect					= -67731,	/* The key usage is incorrect. */
-	errSecKeyBlobTypeIncorrect				= -67732,	/* The key blob type is incorrect. */
-	errSecKeyHeaderInconsistent				= -67733,	/* The key header is inconsistent. */
-	errSecUnsupportedKeyFormat				= -67734,	/* The key header format is not supported. */
-	errSecUnsupportedKeySize				= -67735,	/* The key size is not supported. */
-	errSecInvalidKeyUsageMask				= -67736,	/* The key usage mask is not valid. */
-	errSecUnsupportedKeyUsageMask			= -67737,	/* The key usage mask is not supported. */
-	errSecInvalidKeyAttributeMask			= -67738,	/* The key attribute mask is not valid. */
-	errSecUnsupportedKeyAttributeMask		= -67739,	/* The key attribute mask is not supported. */
-	errSecInvalidKeyLabel					= -67740,	/* The key label is not valid. */
-	errSecUnsupportedKeyLabel				= -67741,	/* The key label is not supported. */
-	errSecInvalidKeyFormat					= -67742,	/* The key format is not valid. */
-	errSecUnsupportedVectorOfBuffers		= -67743,	/* The vector of buffers is not supported. */
-	errSecInvalidInputVector				= -67744,	/* The input vector is not valid. */
-	errSecInvalidOutputVector				= -67745,	/* The output vector is not valid. */
-	errSecInvalidContext						= -67746,	/* An invalid context was encountered. */
-	errSecInvalidAlgorithm					= -67747,	/* An invalid algorithm was encountered. */
-	errSecInvalidAttributeKey				= -67748,	/* A key attribute was not valid. */
-	errSecMissingAttributeKey				= -67749,	/* A key attribute was missing. */
-	errSecInvalidAttributeInitVector		= -67750,	/* An init vector attribute was not valid. */
-	errSecMissingAttributeInitVector		= -67751,	/* An init vector attribute was missing. */
-	errSecInvalidAttributeSalt				= -67752,	/* A salt attribute was not valid. */
-	errSecMissingAttributeSalt				= -67753,	/* A salt attribute was missing. */
-	errSecInvalidAttributePadding			= -67754,	/* A padding attribute was not valid. */
-	errSecMissingAttributePadding			= -67755,	/* A padding attribute was missing. */
-	errSecInvalidAttributeRandom			= -67756,	/* A random number attribute was not valid. */
-	errSecMissingAttributeRandom			= -67757,	/* A random number attribute was missing. */
-	errSecInvalidAttributeSeed				= -67758,	/* A seed attribute was not valid. */
-	errSecMissingAttributeSeed				= -67759,	/* A seed attribute was missing. */
-	errSecInvalidAttributePassphrase		= -67760,	/* A passphrase attribute was not valid. */
-	errSecMissingAttributePassphrase		= -67761,	/* A passphrase attribute was missing. */
-	errSecInvalidAttributeKeyLength		= -67762,	/* A key length attribute was not valid. */
-	errSecMissingAttributeKeyLength		= -67763,	/* A key length attribute was missing. */
-	errSecInvalidAttributeBlockSize		= -67764,	/* A block size attribute was not valid. */
-	errSecMissingAttributeBlockSize		= -67765,	/* A block size attribute was missing. */
-	errSecInvalidAttributeOutputSize		= -67766,	/* An output size attribute was not valid. */
-	errSecMissingAttributeOutputSize		= -67767,	/* An output size attribute was missing. */
-	errSecInvalidAttributeRounds			= -67768,	/* The number of rounds attribute was not valid. */
-	errSecMissingAttributeRounds			= -67769,	/* The number of rounds attribute was missing. */
-	errSecInvalidAlgorithmParms				= -67770,	/* An algorithm parameters attribute was not valid. */
-	errSecMissingAlgorithmParms				= -67771,	/* An algorithm parameters attribute was missing. */
-	errSecInvalidAttributeLabel				= -67772,	/* A label attribute was not valid. */
-	errSecMissingAttributeLabel				= -67773,	/* A label attribute was missing. */
-	errSecInvalidAttributeKeyType			= -67774,	/* A key type attribute was not valid. */
-	errSecMissingAttributeKeyType			= -67775,	/* A key type attribute was missing. */
-	errSecInvalidAttributeMode				= -67776,	/* A mode attribute was not valid. */
-	errSecMissingAttributeMode				= -67777,	/* A mode attribute was missing. */
-	errSecInvalidAttributeEffectiveBits	= -67778,	/* An effective bits attribute was not valid. */
-	errSecMissingAttributeEffectiveBits	= -67779,	/* An effective bits attribute was missing. */
-	errSecInvalidAttributeStartDate		= -67780,	/* A start date attribute was not valid. */
-	errSecMissingAttributeStartDate		= -67781,	/* A start date attribute was missing. */
-	errSecInvalidAttributeEndDate			= -67782,	/* An end date attribute was not valid. */
-	errSecMissingAttributeEndDate			= -67783,	/* An end date attribute was missing. */
-	errSecInvalidAttributeVersion			= -67784,	/* A version attribute was not valid. */
-	errSecMissingAttributeVersion			= -67785,	/* A version attribute was missing. */
-	errSecInvalidAttributePrime				= -67786,	/* A prime attribute was not valid. */
-	errSecMissingAttributePrime				= -67787,	/* A prime attribute was missing. */
-	errSecInvalidAttributeBase				= -67788,	/* A base attribute was not valid. */
-	errSecMissingAttributeBase				= -67789,	/* A base attribute was missing. */
-	errSecInvalidAttributeSubprime			= -67790,	/* A subprime attribute was not valid. */
-	errSecMissingAttributeSubprime			= -67791,	/* A subprime attribute was missing. */
-	errSecInvalidAttributeIterationCount	= -67792,	/* An iteration count attribute was not valid. */
-	errSecMissingAttributeIterationCount	= -67793,	/* An iteration count attribute was missing. */
-	errSecInvalidAttributeDLDBHandle		= -67794,	/* A database handle attribute was not valid. */
-	errSecMissingAttributeDLDBHandle		= -67795,	/* A database handle attribute was missing. */
-	errSecInvalidAttributeAccessCredentials	= -67796,	/* An access credentials attribute was not valid. */
-	errSecMissingAttributeAccessCredentials	= -67797,	/* An access credentials attribute was missing. */
-	errSecInvalidAttributePublicKeyFormat		= -67798,	/* A public key format attribute was not valid. */
-	errSecMissingAttributePublicKeyFormat		= -67799,	/* A public key format attribute was missing. */
-	errSecInvalidAttributePrivateKeyFormat	= -67800,	/* A private key format attribute was not valid. */
-	errSecMissingAttributePrivateKeyFormat	= -67801,	/* A private key format attribute was missing. */
-	errSecInvalidAttributeSymmetricKeyFormat	= -67802,	/* A symmetric key format attribute was not valid. */
-	errSecMissingAttributeSymmetricKeyFormat	= -67803,	/* A symmetric key format attribute was missing. */
-	errSecInvalidAttributeWrappedKeyFormat	= -67804,	/* A wrapped key format attribute was not valid. */
-	errSecMissingAttributeWrappedKeyFormat	= -67805,	/* A wrapped key format attribute was missing. */
-	errSecStagedOperationInProgress			= -67806,	/* A staged operation is in progress. */
-	errSecStagedOperationNotStarted			= -67807,	/* A staged operation was not started. */
-	errSecVerifyFailed							= -67808,	/* A cryptographic verification failure has occurred. */
-	errSecQuerySizeUnknown						= -67809,	/* The query size is unknown. */
-	errSecBlockSizeMismatch						= -67810,	/* A block size mismatch occurred. */
-	errSecPublicKeyInconsistent					= -67811,	/* The public key was inconsistent. */
-	errSecDeviceVerifyFailed					= -67812,	/* A device verification failure has occurred. */
-	errSecInvalidLoginName						= -67813,	/* An invalid login name was detected. */
-	errSecAlreadyLoggedIn						= -67814,	/* The user is already logged in. */
-	errSecInvalidDigestAlgorithm				= -67815,	/* An invalid digest algorithm was detected. */
-	errSecInvalidCRLGroup						= -67816,	/* An invalid CRL group was detected. */
-	errSecCertificateCannotOperate				= -67817,	/* The certificate cannot operate. */
-	errSecCertificateExpired					= -67818,	/* An expired certificate was detected. */
-	errSecCertificateNotValidYet				= -67819,	/* The certificate is not yet valid. */
-	errSecCertificateRevoked					= -67820,	/* The certificate was revoked. */
-	errSecCertificateSuspended					= -67821,	/* The certificate was suspended. */
-	errSecInsufficientCredentials				= -67822,	/* Insufficient credentials were detected. */
-	errSecInvalidAction							= -67823,	/* The action was not valid. */
-	errSecInvalidAuthority						= -67824,	/* The authority was not valid. */
-	errSecVerifyActionFailed					= -67825,	/* A verify action has failed. */
-	errSecInvalidCertAuthority					= -67826,	/* The certificate authority was not valid. */
-	errSecInvaldCRLAuthority					= -67827,	/* The CRL authority was not valid. */
-	errSecInvalidCRLEncoding					= -67828,	/* The CRL encoding was not valid. */
-	errSecInvalidCRLType							= -67829,	/* The CRL type was not valid. */
-	errSecInvalidCRL								= -67830,	/* The CRL was not valid. */
-	errSecInvalidFormType						= -67831,	/* The form type was not valid. */
-	errSecInvalidID								= -67832,	/* The ID was not valid. */
-	errSecInvalidIdentifier						= -67833,	/* The identifier was not valid. */
-	errSecInvalidIndex							= -67834,	/* The index was not valid. */
-	errSecInvalidPolicyIdentifiers				= -67835,	/* The policy identifiers are not valid. */
-	errSecInvalidTimeString						= -67836,	/* The time specified was not valid. */
-	errSecInvalidReason							= -67837,	/* The trust policy reason was not valid. */
-	errSecInvalidRequestInputs					= -67838,	/* The request inputs are not valid. */
-	errSecInvalidResponseVector					= -67839,	/* The response vector was not valid. */
-	errSecInvalidStopOnPolicy					= -67840,	/* The stop-on policy was not valid. */
-	errSecInvalidTuple							= -67841,	/* The tuple was not valid. */
-	errSecMultipleValuesUnsupported			= -67842,	/* Multiple values are not supported. */
-	errSecNotTrusted								= -67843,	/* The trust policy was not trusted. */
-	errSecNoDefaultAuthority					= -67844,	/* No default authority was detected. */
-	errSecRejectedForm							= -67845,	/* The trust policy had a rejected form. */
-	errSecRequestLost								= -67846,	/* The request was lost. */
-	errSecRequestRejected						= -67847,	/* The request was rejected. */
-	errSecUnsupportedAddressType				= -67848,	/* The address type is not supported. */
-	errSecUnsupportedService					= -67849,	/* The service is not supported. */
-	errSecInvalidTupleGroup						= -67850,	/* The tuple group was not valid. */
-	errSecInvalidBaseACLs						= -67851,	/* The base ACLs are not valid. */
-	errSecInvalidTupleCredendtials				= -67852,	/* The tuple credentials are not valid. */
-	errSecInvalidEncoding						= -67853,	/* The encoding was not valid. */
-	errSecInvalidValidityPeriod					= -67854,	/* The validity period was not valid. */
-	errSecInvalidRequestor						= -67855,	/* The requestor was not valid. */
-	errSecRequestDescriptor						= -67856,	/* The request descriptor was not valid. */
-	errSecInvalidBundleInfo						= -67857,	/* The bundle information was not valid. */
-	errSecInvalidCRLIndex						= -67858,	/* The CRL index was not valid. */
-	errSecNoFieldValues							= -67859,	/* No field values were detected. */
-	errSecUnsupportedFieldFormat				= -67860,	/* The field format is not supported. */
-	errSecUnsupportedIndexInfo					= -67861,	/* The index information is not supported. */
-	errSecUnsupportedLocality					= -67862,	/* The locality is not supported. */
-	errSecUnsupportedNumAttributes				= -67863,	/* The number of attributes is not supported. */
-	errSecUnsupportedNumIndexes					= -67864,	/* The number of indexes is not supported. */
-	errSecUnsupportedNumRecordTypes			= -67865,	/* The number of record types is not supported. */
-	errSecFieldSpecifiedMultiple				= -67866,	/* Too many fields were specified. */
-	errSecIncompatibleFieldFormat				= -67867,	/* The field format was incompatible. */
-	errSecInvalidParsingModule					= -67868,	/* The parsing module was not valid. */
-	errSecDatabaseLocked							= -67869,	/* The database is locked. */
-	errSecDatastoreIsOpen						= -67870,	/* The data store is open. */
-	errSecMissingValue							= -67871,	/* A missing value was detected. */
-	errSecUnsupportedQueryLimits				= -67872,	/* The query limits are not supported. */
-	errSecUnsupportedNumSelectionPreds			= -67873,	/* The number of selection predicates is not supported. */
-	errSecUnsupportedOperator					= -67874,	/* The operator is not supported. */
-	errSecInvalidDBLocation						= -67875,	/* The database location is not valid. */
-	errSecInvalidAccessRequest					= -67876,	/* The access request is not valid. */
-	errSecInvalidIndexInfo						= -67877,	/* The index information is not valid. */
-	errSecInvalidNewOwner						= -67878,	/* The new owner is not valid. */
-	errSecInvalidModifyMode						= -67879,	/* The modify mode is not valid. */
-	errSecMissingRequiredExtension					= -67880,	/* A required certificate extension is missing. */
-	errSecExtendedKeyUsageNotCritical				= -67881,	/* The extended key usage extension was not marked critical. */
-	errSecTimestampMissing						= -67882,	/* A timestamp was expected but was not found. */
-	errSecTimestampInvalid						= -67883,	/* The timestamp was not valid. */
-	errSecTimestampNotTrusted					= -67884,	/* The timestamp was not trusted. */
-	errSecTimestampServiceNotAvailable			= -67885,	/* The timestamp service is not available. */
-	errSecTimestampBadAlg						= -67886,	/* An unrecognized or unsupported Algorithm Identifier in timestamp. */
-	errSecTimestampBadRequest					= -67887,	/* The timestamp transaction is not permitted or supported. */
-	errSecTimestampBadDataFormat				= -67888,	/* The timestamp data submitted has the wrong format. */
-	errSecTimestampTimeNotAvailable			= -67889,	/* The time source for the Timestamp Authority is not available. */
-	errSecTimestampUnacceptedPolicy			= -67890,	/* The requested policy is not supported by the Timestamp Authority. */
-	errSecTimestampUnacceptedExtension			= -67891,	/* The requested extension is not supported by the Timestamp Authority. */
-	errSecTimestampAddInfoNotAvailable			= -67892,	/* The additional information requested is not available. */
-	errSecTimestampSystemFailure				= -67893,	/* The timestamp request cannot be handled due to system failure. */
-	errSecSigningTimeMissing					= -67894,	/* A signing time was expected but was not found. */
-	errSecTimestampRejection					= -67895,	/* A timestamp transaction was rejected. */
-	errSecTimestampWaiting                      = -67896,	/* A timestamp transaction is waiting. */
-	errSecTimestampRevocationWarning            = -67897,	/* A timestamp authority revocation warning was issued. */
-	errSecTimestampRevocationNotification       = -67898,	/* A timestamp authority revocation notification was issued. */
+    errSecSuccess                            = 0,       /* No error. */
+    errSecUnimplemented                      = -4,      /* Function or operation not implemented. */
+    errSecDskFull                            = -34,
+    errSecIO                                 = -36,     /*I/O error (bummers)*/
+    errSecOpWr                               = -49,     /*file already open with with write permission*/
+    errSecParam                              = -50,     /* One or more parameters passed to a function were not valid. */
+    errSecWrPerm                             = -61,     /* write permissions error*/
+    errSecAllocate                           = -108,    /* Failed to allocate memory. */
+    errSecUserCanceled                       = -128,    /* User canceled the operation. */
+    errSecBadReq                             = -909,    /* Bad parameter or invalid state for operation. */
+
+    errSecInternalComponent                  = -2070,
+    errSecCoreFoundationUnknown              = -4960,
+
+    errSecNotAvailable                       = -25291,    /* No keychain is available. You may need to restart your computer. */
+    errSecReadOnly                           = -25292,    /* This keychain cannot be modified. */
+    errSecAuthFailed                         = -25293,    /* The user name or passphrase you entered is not correct. */
+    errSecNoSuchKeychain                     = -25294,    /* The specified keychain could not be found. */
+    errSecInvalidKeychain                    = -25295,    /* The specified keychain is not a valid keychain file. */
+    errSecDuplicateKeychain                  = -25296,    /* A keychain with the same name already exists. */
+    errSecDuplicateCallback                  = -25297,    /* The specified callback function is already installed. */
+    errSecInvalidCallback                    = -25298,    /* The specified callback function is not valid. */
+    errSecDuplicateItem                      = -25299,    /* The specified item already exists in the keychain. */
+    errSecItemNotFound                       = -25300,    /* The specified item could not be found in the keychain. */
+    errSecBufferTooSmall                     = -25301,    /* There is not enough memory available to use the specified item. */
+    errSecDataTooLarge                       = -25302,    /* This item contains information which is too large or in a format that cannot be displayed. */
+    errSecNoSuchAttr                         = -25303,    /* The specified attribute does not exist. */
+    errSecInvalidItemRef                     = -25304,    /* The specified item is no longer valid. It may have been deleted from the keychain. */
+    errSecInvalidSearchRef                   = -25305,    /* Unable to search the current keychain. */
+    errSecNoSuchClass                        = -25306,    /* The specified item does not appear to be a valid keychain item. */
+    errSecNoDefaultKeychain                  = -25307,    /* A default keychain could not be found. */
+    errSecInteractionNotAllowed              = -25308,    /* User interaction is not allowed. */
+    errSecReadOnlyAttr                       = -25309,    /* The specified attribute could not be modified. */
+    errSecWrongSecVersion                    = -25310,    /* This keychain was created by a different version of the system software and cannot be opened. */
+    errSecKeySizeNotAllowed                  = -25311,    /* This item specifies a key size which is too large. */
+    errSecNoStorageModule                    = -25312,    /* A required component (data storage module) could not be loaded. You may need to restart your computer. */
+    errSecNoCertificateModule                = -25313,    /* A required component (certificate module) could not be loaded. You may need to restart your computer. */
+    errSecNoPolicyModule                     = -25314,    /* A required component (policy module) could not be loaded. You may need to restart your computer. */
+    errSecInteractionRequired                = -25315,    /* User interaction is required, but is currently not allowed. */
+    errSecDataNotAvailable                   = -25316,    /* The contents of this item cannot be retrieved. */
+    errSecDataNotModifiable                  = -25317,    /* The contents of this item cannot be modified. */
+    errSecCreateChainFailed                  = -25318,    /* One or more certificates required to validate this certificate cannot be found. */
+    errSecInvalidPrefsDomain                 = -25319,    /* The specified preferences domain is not valid. */
+    errSecInDarkWake                         = -25320,    /* In dark wake, no UI possible */
+
+    errSecACLNotSimple                       = -25240,    /* The specified access control list is not in standard (simple) form. */
+    errSecPolicyNotFound                     = -25241,    /* The specified policy cannot be found. */
+    errSecInvalidTrustSetting                = -25242,    /* The specified trust setting is invalid. */
+    errSecNoAccessForItem                    = -25243,    /* The specified item has no access control. */
+    errSecInvalidOwnerEdit                   = -25244,    /* Invalid attempt to change the owner of this item. */
+    errSecTrustNotAvailable                  = -25245,    /* No trust results are available. */
+    errSecUnsupportedFormat                  = -25256,    /* Import/Export format unsupported. */
+    errSecUnknownFormat                      = -25257,    /* Unknown format in import. */
+    errSecKeyIsSensitive                     = -25258,    /* Key material must be wrapped for export. */
+    errSecMultiplePrivKeys                   = -25259,    /* An attempt was made to import multiple private keys. */
+    errSecPassphraseRequired                 = -25260,    /* Passphrase is required for import/export. */
+    errSecInvalidPasswordRef                 = -25261,    /* The password reference was invalid. */
+    errSecInvalidTrustSettings               = -25262,    /* The Trust Settings Record was corrupted. */
+    errSecNoTrustSettings                    = -25263,    /* No Trust Settings were found. */
+    errSecPkcs12VerifyFailure                = -25264,    /* MAC verification failed during PKCS12 import (wrong password?) */
+    errSecNotSigner                          = -26267,    /* A certificate was not signed by its proposed parent. */
+
+    errSecDecode                             = -26275,    /* Unable to decode the provided data. */
+
+    errSecServiceNotAvailable                = -67585,    /* The required service is not available. */
+    errSecInsufficientClientID               = -67586,    /* The client ID is not correct. */
+    errSecDeviceReset                        = -67587,    /* A device reset has occurred. */
+    errSecDeviceFailed                       = -67588,    /* A device failure has occurred. */
+    errSecAppleAddAppACLSubject              = -67589,    /* Adding an application ACL subject failed. */
+    errSecApplePublicKeyIncomplete           = -67590,    /* The public key is incomplete. */
+    errSecAppleSignatureMismatch             = -67591,    /* A signature mismatch has occurred. */
+    errSecAppleInvalidKeyStartDate           = -67592,    /* The specified key has an invalid start date. */
+    errSecAppleInvalidKeyEndDate             = -67593,    /* The specified key has an invalid end date. */
+    errSecConversionError                    = -67594,    /* A conversion error has occurred. */
+    errSecAppleSSLv2Rollback                 = -67595,    /* A SSLv2 rollback error has occurred. */
+    errSecDiskFull                           = -34,        /* The disk is full. */
+    errSecQuotaExceeded                      = -67596,    /* The quota was exceeded. */
+    errSecFileTooBig                         = -67597,    /* The file is too big. */
+    errSecInvalidDatabaseBlob                = -67598,    /* The specified database has an invalid blob. */
+    errSecInvalidKeyBlob                     = -67599,    /* The specified database has an invalid key blob. */
+    errSecIncompatibleDatabaseBlob           = -67600,    /* The specified database has an incompatible blob. */
+    errSecIncompatibleKeyBlob                = -67601,    /* The specified database has an incompatible key blob. */
+    errSecHostNameMismatch                   = -67602,    /* A host name mismatch has occurred. */
+    errSecUnknownCriticalExtensionFlag       = -67603,    /* There is an unknown critical extension flag. */
+    errSecNoBasicConstraints                 = -67604,    /* No basic constraints were found. */
+    errSecNoBasicConstraintsCA               = -67605,    /* No basic CA constraints were found. */
+    errSecInvalidAuthorityKeyID              = -67606,    /* The authority key ID is not valid. */
+    errSecInvalidSubjectKeyID                = -67607,    /* The subject key ID is not valid. */
+    errSecInvalidKeyUsageForPolicy           = -67608,    /* The key usage is not valid for the specified policy. */
+    errSecInvalidExtendedKeyUsage            = -67609,    /* The extended key usage is not valid. */
+    errSecInvalidIDLinkage                   = -67610,    /* The ID linkage is not valid. */
+    errSecPathLengthConstraintExceeded       = -67611,    /* The path length constraint was exceeded. */
+    errSecInvalidRoot                        = -67612,    /* The root or anchor certificate is not valid. */
+    errSecCRLExpired                         = -67613,    /* The CRL has expired. */
+    errSecCRLNotValidYet                     = -67614,    /* The CRL is not yet valid. */
+    errSecCRLNotFound                        = -67615,    /* The CRL was not found. */
+    errSecCRLServerDown                      = -67616,    /* The CRL server is down. */
+    errSecCRLBadURI                          = -67617,    /* The CRL has a bad Uniform Resource Identifier. */
+    errSecUnknownCertExtension               = -67618,    /* An unknown certificate extension was encountered. */
+    errSecUnknownCRLExtension                = -67619,    /* An unknown CRL extension was encountered. */
+    errSecCRLNotTrusted                      = -67620,    /* The CRL is not trusted. */
+    errSecCRLPolicyFailed                    = -67621,    /* The CRL policy failed. */
+    errSecIDPFailure                         = -67622,    /* The issuing distribution point was not valid. */
+    errSecSMIMEEmailAddressesNotFound        = -67623,    /* An email address mismatch was encountered. */
+    errSecSMIMEBadExtendedKeyUsage           = -67624,    /* The appropriate extended key usage for SMIME was not found. */
+    errSecSMIMEBadKeyUsage                   = -67625,    /* The key usage is not compatible with SMIME. */
+    errSecSMIMEKeyUsageNotCritical           = -67626,    /* The key usage extension is not marked as critical. */
+    errSecSMIMENoEmailAddress                = -67627,    /* No email address was found in the certificate. */
+    errSecSMIMESubjAltNameNotCritical        = -67628,    /* The subject alternative name extension is not marked as critical. */
+    errSecSSLBadExtendedKeyUsage             = -67629,    /* The appropriate extended key usage for SSL was not found. */
+    errSecOCSPBadResponse                    = -67630,    /* The OCSP response was incorrect or could not be parsed. */
+    errSecOCSPBadRequest                     = -67631,    /* The OCSP request was incorrect or could not be parsed. */
+    errSecOCSPUnavailable                    = -67632,    /* OCSP service is unavailable. */
+    errSecOCSPStatusUnrecognized             = -67633,    /* The OCSP server did not recognize this certificate. */
+    errSecEndOfData                          = -67634,    /* An end-of-data was detected. */
+    errSecIncompleteCertRevocationCheck      = -67635,    /* An incomplete certificate revocation check occurred. */
+    errSecNetworkFailure                     = -67636,    /* A network failure occurred. */
+    errSecOCSPNotTrustedToAnchor             = -67637,    /* The OCSP response was not trusted to a root or anchor certificate. */
+    errSecRecordModified                     = -67638,    /* The record was modified. */
+    errSecOCSPSignatureError                 = -67639,    /* The OCSP response had an invalid signature. */
+    errSecOCSPNoSigner                       = -67640,    /* The OCSP response had no signer. */
+    errSecOCSPResponderMalformedReq          = -67641,    /* The OCSP responder was given a malformed request. */
+    errSecOCSPResponderInternalError         = -67642,    /* The OCSP responder encountered an internal error. */
+    errSecOCSPResponderTryLater              = -67643,    /* The OCSP responder is busy, try again later. */
+    errSecOCSPResponderSignatureRequired     = -67644,    /* The OCSP responder requires a signature. */
+    errSecOCSPResponderUnauthorized          = -67645,    /* The OCSP responder rejected this request as unauthorized. */
+    errSecOCSPResponseNonceMismatch          = -67646,    /* The OCSP response nonce did not match the request. */
+    errSecCodeSigningBadCertChainLength      = -67647,    /* Code signing encountered an incorrect certificate chain length. */
+    errSecCodeSigningNoBasicConstraints      = -67648,    /* Code signing found no basic constraints. */
+    errSecCodeSigningBadPathLengthConstraint = -67649,    /* Code signing encountered an incorrect path length constraint. */
+    errSecCodeSigningNoExtendedKeyUsage      = -67650,    /* Code signing found no extended key usage. */
+    errSecCodeSigningDevelopment             = -67651,    /* Code signing indicated use of a development-only certificate. */
+    errSecResourceSignBadCertChainLength     = -67652,    /* Resource signing has encountered an incorrect certificate chain length. */
+    errSecResourceSignBadExtKeyUsage         = -67653,    /* Resource signing has encountered an error in the extended key usage. */
+    errSecTrustSettingDeny                   = -67654,    /* The trust setting for this policy was set to Deny. */
+    errSecInvalidSubjectName                 = -67655,    /* An invalid certificate subject name was encountered. */
+    errSecUnknownQualifiedCertStatement      = -67656,    /* An unknown qualified certificate statement was encountered. */
+    errSecMobileMeRequestQueued              = -67657,    /* The MobileMe request will be sent during the next connection. */
+    errSecMobileMeRequestRedirected          = -67658,    /* The MobileMe request was redirected. */
+    errSecMobileMeServerError                = -67659,    /* A MobileMe server error occurred. */
+    errSecMobileMeServerNotAvailable         = -67660,    /* The MobileMe server is not available. */
+    errSecMobileMeServerAlreadyExists        = -67661,    /* The MobileMe server reported that the item already exists. */
+    errSecMobileMeServerServiceErr           = -67662,    /* A MobileMe service error has occurred. */
+    errSecMobileMeRequestAlreadyPending      = -67663,    /* A MobileMe request is already pending. */
+    errSecMobileMeNoRequestPending           = -67664,    /* MobileMe has no request pending. */
+    errSecMobileMeCSRVerifyFailure           = -67665,    /* A MobileMe CSR verification failure has occurred. */
+    errSecMobileMeFailedConsistencyCheck     = -67666,    /* MobileMe has found a failed consistency check. */
+    errSecNotInitialized                     = -67667,    /* A function was called without initializing CSSM. */
+    errSecInvalidHandleUsage                 = -67668,    /* The CSSM handle does not match with the service type. */
+    errSecPVCReferentNotFound                = -67669,    /* A reference to the calling module was not found in the list of authorized callers. */
+    errSecFunctionIntegrityFail              = -67670,    /* A function address was not within the verified module. */
+    errSecInternalError                      = -67671,    /* An internal error has occurred. */
+    errSecMemoryError                        = -67672,    /* A memory error has occurred. */
+    errSecInvalidData                        = -67673,    /* Invalid data was encountered. */
+    errSecMDSError                           = -67674,    /* A Module Directory Service error has occurred. */
+    errSecInvalidPointer                     = -67675,    /* An invalid pointer was encountered. */
+    errSecSelfCheckFailed                    = -67676,    /* Self-check has failed. */
+    errSecFunctionFailed                     = -67677,    /* A function has failed. */
+    errSecModuleManifestVerifyFailed         = -67678,    /* A module manifest verification failure has occurred. */
+    errSecInvalidGUID                        = -67679,    /* An invalid GUID was encountered. */
+    errSecInvalidHandle                      = -67680,    /* An invalid handle was encountered. */
+    errSecInvalidDBList                      = -67681,    /* An invalid DB list was encountered. */
+    errSecInvalidPassthroughID               = -67682,    /* An invalid passthrough ID was encountered. */
+    errSecInvalidNetworkAddress              = -67683,    /* An invalid network address was encountered. */
+    errSecCRLAlreadySigned                   = -67684,    /* The certificate revocation list is already signed. */
+    errSecInvalidNumberOfFields              = -67685,    /* An invalid number of fields were encountered. */
+    errSecVerificationFailure                = -67686,    /* A verification failure occurred. */
+    errSecUnknownTag                         = -67687,    /* An unknown tag was encountered. */
+    errSecInvalidSignature                   = -67688,    /* An invalid signature was encountered. */
+    errSecInvalidName                        = -67689,    /* An invalid name was encountered. */
+    errSecInvalidCertificateRef              = -67690,    /* An invalid certificate reference was encountered. */
+    errSecInvalidCertificateGroup            = -67691,    /* An invalid certificate group was encountered. */
+    errSecTagNotFound                        = -67692,    /* The specified tag was not found. */
+    errSecInvalidQuery                       = -67693,    /* The specified query was not valid. */
+    errSecInvalidValue                       = -67694,    /* An invalid value was detected. */
+    errSecCallbackFailed                     = -67695,    /* A callback has failed. */
+    errSecACLDeleteFailed                    = -67696,    /* An ACL delete operation has failed. */
+    errSecACLReplaceFailed                   = -67697,    /* An ACL replace operation has failed. */
+    errSecACLAddFailed                       = -67698,    /* An ACL add operation has failed. */
+    errSecACLChangeFailed                    = -67699,    /* An ACL change operation has failed. */
+    errSecInvalidAccessCredentials           = -67700,    /* Invalid access credentials were encountered. */
+    errSecInvalidRecord                      = -67701,    /* An invalid record was encountered. */
+    errSecInvalidACL                         = -67702,    /* An invalid ACL was encountered. */
+    errSecInvalidSampleValue                 = -67703,    /* An invalid sample value was encountered. */
+    errSecIncompatibleVersion                = -67704,    /* An incompatible version was encountered. */
+    errSecPrivilegeNotGranted                = -67705,    /* The privilege was not granted. */
+    errSecInvalidScope                       = -67706,    /* An invalid scope was encountered. */
+    errSecPVCAlreadyConfigured               = -67707,    /* The PVC is already configured. */
+    errSecInvalidPVC                         = -67708,    /* An invalid PVC was encountered. */
+    errSecEMMLoadFailed                      = -67709,    /* The EMM load has failed. */
+    errSecEMMUnloadFailed                    = -67710,    /* The EMM unload has failed. */
+    errSecAddinLoadFailed                    = -67711,    /* The add-in load operation has failed. */
+    errSecInvalidKeyRef                      = -67712,    /* An invalid key was encountered. */
+    errSecInvalidKeyHierarchy                = -67713,    /* An invalid key hierarchy was encountered. */
+    errSecAddinUnloadFailed                  = -67714,    /* The add-in unload operation has failed. */
+    errSecLibraryReferenceNotFound           = -67715,    /* A library reference was not found. */
+    errSecInvalidAddinFunctionTable          = -67716,    /* An invalid add-in function table was encountered. */
+    errSecInvalidServiceMask                 = -67717,    /* An invalid service mask was encountered. */
+    errSecModuleNotLoaded                    = -67718,    /* A module was not loaded. */
+    errSecInvalidSubServiceID                = -67719,    /* An invalid subservice ID was encountered. */
+    errSecAttributeNotInContext              = -67720,    /* An attribute was not in the context. */
+    errSecModuleManagerInitializeFailed      = -67721,    /* A module failed to initialize. */
+    errSecModuleManagerNotFound              = -67722,    /* A module was not found. */
+    errSecEventNotificationCallbackNotFound  = -67723,    /* An event notification callback was not found. */
+    errSecInputLengthError                   = -67724,    /* An input length error was encountered. */
+    errSecOutputLengthError                  = -67725,    /* An output length error was encountered. */
+    errSecPrivilegeNotSupported              = -67726,    /* The privilege is not supported. */
+    errSecDeviceError                        = -67727,    /* A device error was encountered. */
+    errSecAttachHandleBusy                   = -67728,    /* The CSP handle was busy. */
+    errSecNotLoggedIn                        = -67729,    /* You are not logged in. */
+    errSecAlgorithmMismatch                  = -67730,    /* An algorithm mismatch was encountered. */
+    errSecKeyUsageIncorrect                  = -67731,    /* The key usage is incorrect. */
+    errSecKeyBlobTypeIncorrect               = -67732,    /* The key blob type is incorrect. */
+    errSecKeyHeaderInconsistent              = -67733,    /* The key header is inconsistent. */
+    errSecUnsupportedKeyFormat               = -67734,    /* The key header format is not supported. */
+    errSecUnsupportedKeySize                 = -67735,    /* The key size is not supported. */
+    errSecInvalidKeyUsageMask                = -67736,    /* The key usage mask is not valid. */
+    errSecUnsupportedKeyUsageMask            = -67737,    /* The key usage mask is not supported. */
+    errSecInvalidKeyAttributeMask            = -67738,    /* The key attribute mask is not valid. */
+    errSecUnsupportedKeyAttributeMask        = -67739,    /* The key attribute mask is not supported. */
+    errSecInvalidKeyLabel                    = -67740,    /* The key label is not valid. */
+    errSecUnsupportedKeyLabel                = -67741,    /* The key label is not supported. */
+    errSecInvalidKeyFormat                   = -67742,    /* The key format is not valid. */
+    errSecUnsupportedVectorOfBuffers         = -67743,    /* The vector of buffers is not supported. */
+    errSecInvalidInputVector                 = -67744,    /* The input vector is not valid. */
+    errSecInvalidOutputVector                = -67745,    /* The output vector is not valid. */
+    errSecInvalidContext                     = -67746,    /* An invalid context was encountered. */
+    errSecInvalidAlgorithm                   = -67747,    /* An invalid algorithm was encountered. */
+    errSecInvalidAttributeKey                = -67748,    /* A key attribute was not valid. */
+    errSecMissingAttributeKey                = -67749,    /* A key attribute was missing. */
+    errSecInvalidAttributeInitVector         = -67750,    /* An init vector attribute was not valid. */
+    errSecMissingAttributeInitVector         = -67751,    /* An init vector attribute was missing. */
+    errSecInvalidAttributeSalt               = -67752,    /* A salt attribute was not valid. */
+    errSecMissingAttributeSalt               = -67753,    /* A salt attribute was missing. */
+    errSecInvalidAttributePadding            = -67754,    /* A padding attribute was not valid. */
+    errSecMissingAttributePadding            = -67755,    /* A padding attribute was missing. */
+    errSecInvalidAttributeRandom             = -67756,    /* A random number attribute was not valid. */
+    errSecMissingAttributeRandom             = -67757,    /* A random number attribute was missing. */
+    errSecInvalidAttributeSeed               = -67758,    /* A seed attribute was not valid. */
+    errSecMissingAttributeSeed               = -67759,    /* A seed attribute was missing. */
+    errSecInvalidAttributePassphrase         = -67760,    /* A passphrase attribute was not valid. */
+    errSecMissingAttributePassphrase         = -67761,    /* A passphrase attribute was missing. */
+    errSecInvalidAttributeKeyLength          = -67762,    /* A key length attribute was not valid. */
+    errSecMissingAttributeKeyLength          = -67763,    /* A key length attribute was missing. */
+    errSecInvalidAttributeBlockSize          = -67764,    /* A block size attribute was not valid. */
+    errSecMissingAttributeBlockSize          = -67765,    /* A block size attribute was missing. */
+    errSecInvalidAttributeOutputSize         = -67766,    /* An output size attribute was not valid. */
+    errSecMissingAttributeOutputSize         = -67767,    /* An output size attribute was missing. */
+    errSecInvalidAttributeRounds             = -67768,    /* The number of rounds attribute was not valid. */
+    errSecMissingAttributeRounds             = -67769,    /* The number of rounds attribute was missing. */
+    errSecInvalidAlgorithmParms              = -67770,    /* An algorithm parameters attribute was not valid. */
+    errSecMissingAlgorithmParms              = -67771,    /* An algorithm parameters attribute was missing. */
+    errSecInvalidAttributeLabel              = -67772,    /* A label attribute was not valid. */
+    errSecMissingAttributeLabel              = -67773,    /* A label attribute was missing. */
+    errSecInvalidAttributeKeyType            = -67774,    /* A key type attribute was not valid. */
+    errSecMissingAttributeKeyType            = -67775,    /* A key type attribute was missing. */
+    errSecInvalidAttributeMode               = -67776,    /* A mode attribute was not valid. */
+    errSecMissingAttributeMode               = -67777,    /* A mode attribute was missing. */
+    errSecInvalidAttributeEffectiveBits      = -67778,    /* An effective bits attribute was not valid. */
+    errSecMissingAttributeEffectiveBits      = -67779,    /* An effective bits attribute was missing. */
+    errSecInvalidAttributeStartDate          = -67780,    /* A start date attribute was not valid. */
+    errSecMissingAttributeStartDate          = -67781,    /* A start date attribute was missing. */
+    errSecInvalidAttributeEndDate            = -67782,    /* An end date attribute was not valid. */
+    errSecMissingAttributeEndDate            = -67783,    /* An end date attribute was missing. */
+    errSecInvalidAttributeVersion            = -67784,    /* A version attribute was not valid. */
+    errSecMissingAttributeVersion            = -67785,    /* A version attribute was missing. */
+    errSecInvalidAttributePrime              = -67786,    /* A prime attribute was not valid. */
+    errSecMissingAttributePrime              = -67787,    /* A prime attribute was missing. */
+    errSecInvalidAttributeBase               = -67788,    /* A base attribute was not valid. */
+    errSecMissingAttributeBase               = -67789,    /* A base attribute was missing. */
+    errSecInvalidAttributeSubprime           = -67790,    /* A subprime attribute was not valid. */
+    errSecMissingAttributeSubprime           = -67791,    /* A subprime attribute was missing. */
+    errSecInvalidAttributeIterationCount     = -67792,    /* An iteration count attribute was not valid. */
+    errSecMissingAttributeIterationCount     = -67793,    /* An iteration count attribute was missing. */
+    errSecInvalidAttributeDLDBHandle         = -67794,    /* A database handle attribute was not valid. */
+    errSecMissingAttributeDLDBHandle         = -67795,    /* A database handle attribute was missing. */
+    errSecInvalidAttributeAccessCredentials  = -67796,    /* An access credentials attribute was not valid. */
+    errSecMissingAttributeAccessCredentials  = -67797,    /* An access credentials attribute was missing. */
+    errSecInvalidAttributePublicKeyFormat    = -67798,    /* A public key format attribute was not valid. */
+    errSecMissingAttributePublicKeyFormat    = -67799,    /* A public key format attribute was missing. */
+    errSecInvalidAttributePrivateKeyFormat   = -67800,    /* A private key format attribute was not valid. */
+    errSecMissingAttributePrivateKeyFormat   = -67801,    /* A private key format attribute was missing. */
+    errSecInvalidAttributeSymmetricKeyFormat = -67802,    /* A symmetric key format attribute was not valid. */
+    errSecMissingAttributeSymmetricKeyFormat = -67803,    /* A symmetric key format attribute was missing. */
+    errSecInvalidAttributeWrappedKeyFormat   = -67804,    /* A wrapped key format attribute was not valid. */
+    errSecMissingAttributeWrappedKeyFormat   = -67805,    /* A wrapped key format attribute was missing. */
+    errSecStagedOperationInProgress          = -67806,    /* A staged operation is in progress. */
+    errSecStagedOperationNotStarted          = -67807,    /* A staged operation was not started. */
+    errSecVerifyFailed                       = -67808,    /* A cryptographic verification failure has occurred. */
+    errSecQuerySizeUnknown                   = -67809,    /* The query size is unknown. */
+    errSecBlockSizeMismatch                  = -67810,    /* A block size mismatch occurred. */
+    errSecPublicKeyInconsistent              = -67811,    /* The public key was inconsistent. */
+    errSecDeviceVerifyFailed                 = -67812,    /* A device verification failure has occurred. */
+    errSecInvalidLoginName                   = -67813,    /* An invalid login name was detected. */
+    errSecAlreadyLoggedIn                    = -67814,    /* The user is already logged in. */
+    errSecInvalidDigestAlgorithm             = -67815,    /* An invalid digest algorithm was detected. */
+    errSecInvalidCRLGroup                    = -67816,    /* An invalid CRL group was detected. */
+    errSecCertificateCannotOperate           = -67817,    /* The certificate cannot operate. */
+    errSecCertificateExpired                 = -67818,    /* An expired certificate was detected. */
+    errSecCertificateNotValidYet             = -67819,    /* The certificate is not yet valid. */
+    errSecCertificateRevoked                 = -67820,    /* The certificate was revoked. */
+    errSecCertificateSuspended               = -67821,    /* The certificate was suspended. */
+    errSecInsufficientCredentials            = -67822,    /* Insufficient credentials were detected. */
+    errSecInvalidAction                      = -67823,    /* The action was not valid. */
+    errSecInvalidAuthority                   = -67824,    /* The authority was not valid. */
+    errSecVerifyActionFailed                 = -67825,    /* A verify action has failed. */
+    errSecInvalidCertAuthority               = -67826,    /* The certificate authority was not valid. */
+    errSecInvaldCRLAuthority                 = -67827,    /* The CRL authority was not valid. */
+    errSecInvalidCRLEncoding                 = -67828,    /* The CRL encoding was not valid. */
+    errSecInvalidCRLType                     = -67829,    /* The CRL type was not valid. */
+    errSecInvalidCRL                         = -67830,    /* The CRL was not valid. */
+    errSecInvalidFormType                    = -67831,    /* The form type was not valid. */
+    errSecInvalidID                          = -67832,    /* The ID was not valid. */
+    errSecInvalidIdentifier                  = -67833,    /* The identifier was not valid. */
+    errSecInvalidIndex                       = -67834,    /* The index was not valid. */
+    errSecInvalidPolicyIdentifiers           = -67835,    /* The policy identifiers are not valid. */
+    errSecInvalidTimeString                  = -67836,    /* The time specified was not valid. */
+    errSecInvalidReason                      = -67837,    /* The trust policy reason was not valid. */
+    errSecInvalidRequestInputs               = -67838,    /* The request inputs are not valid. */
+    errSecInvalidResponseVector              = -67839,    /* The response vector was not valid. */
+    errSecInvalidStopOnPolicy                = -67840,    /* The stop-on policy was not valid. */
+    errSecInvalidTuple                       = -67841,    /* The tuple was not valid. */
+    errSecMultipleValuesUnsupported          = -67842,    /* Multiple values are not supported. */
+    errSecNotTrusted                         = -67843,    /* The trust policy was not trusted. */
+    errSecNoDefaultAuthority                 = -67844,    /* No default authority was detected. */
+    errSecRejectedForm                       = -67845,    /* The trust policy had a rejected form. */
+    errSecRequestLost                        = -67846,    /* The request was lost. */
+    errSecRequestRejected                    = -67847,    /* The request was rejected. */
+    errSecUnsupportedAddressType             = -67848,    /* The address type is not supported. */
+    errSecUnsupportedService                 = -67849,    /* The service is not supported. */
+    errSecInvalidTupleGroup                  = -67850,    /* The tuple group was not valid. */
+    errSecInvalidBaseACLs                    = -67851,    /* The base ACLs are not valid. */
+    errSecInvalidTupleCredendtials           = -67852,    /* The tuple credentials are not valid. */
+    errSecInvalidEncoding                    = -67853,    /* The encoding was not valid. */
+    errSecInvalidValidityPeriod              = -67854,    /* The validity period was not valid. */
+    errSecInvalidRequestor                   = -67855,    /* The requestor was not valid. */
+    errSecRequestDescriptor                  = -67856,    /* The request descriptor was not valid. */
+    errSecInvalidBundleInfo                  = -67857,    /* The bundle information was not valid. */
+    errSecInvalidCRLIndex                    = -67858,    /* The CRL index was not valid. */
+    errSecNoFieldValues                      = -67859,    /* No field values were detected. */
+    errSecUnsupportedFieldFormat             = -67860,    /* The field format is not supported. */
+    errSecUnsupportedIndexInfo               = -67861,    /* The index information is not supported. */
+    errSecUnsupportedLocality                = -67862,    /* The locality is not supported. */
+    errSecUnsupportedNumAttributes           = -67863,    /* The number of attributes is not supported. */
+    errSecUnsupportedNumIndexes              = -67864,    /* The number of indexes is not supported. */
+    errSecUnsupportedNumRecordTypes          = -67865,    /* The number of record types is not supported. */
+    errSecFieldSpecifiedMultiple             = -67866,    /* Too many fields were specified. */
+    errSecIncompatibleFieldFormat            = -67867,    /* The field format was incompatible. */
+    errSecInvalidParsingModule               = -67868,    /* The parsing module was not valid. */
+    errSecDatabaseLocked                     = -67869,    /* The database is locked. */
+    errSecDatastoreIsOpen                    = -67870,    /* The data store is open. */
+    errSecMissingValue                       = -67871,    /* A missing value was detected. */
+    errSecUnsupportedQueryLimits             = -67872,    /* The query limits are not supported. */
+    errSecUnsupportedNumSelectionPreds       = -67873,    /* The number of selection predicates is not supported. */
+    errSecUnsupportedOperator                = -67874,    /* The operator is not supported. */
+    errSecInvalidDBLocation                  = -67875,    /* The database location is not valid. */
+    errSecInvalidAccessRequest               = -67876,    /* The access request is not valid. */
+    errSecInvalidIndexInfo                   = -67877,    /* The index information is not valid. */
+    errSecInvalidNewOwner                    = -67878,    /* The new owner is not valid. */
+    errSecInvalidModifyMode                  = -67879,    /* The modify mode is not valid. */
+    errSecMissingRequiredExtension           = -67880,    /* A required certificate extension is missing. */
+    errSecExtendedKeyUsageNotCritical        = -67881,    /* The extended key usage extension was not marked critical. */
+    errSecTimestampMissing                   = -67882,    /* A timestamp was expected but was not found. */
+    errSecTimestampInvalid                   = -67883,    /* The timestamp was not valid. */
+    errSecTimestampNotTrusted                = -67884,    /* The timestamp was not trusted. */
+    errSecTimestampServiceNotAvailable       = -67885,    /* The timestamp service is not available. */
+    errSecTimestampBadAlg                    = -67886,    /* An unrecognized or unsupported Algorithm Identifier in timestamp. */
+    errSecTimestampBadRequest                = -67887,    /* The timestamp transaction is not permitted or supported. */
+    errSecTimestampBadDataFormat             = -67888,    /* The timestamp data submitted has the wrong format. */
+    errSecTimestampTimeNotAvailable          = -67889,    /* The time source for the Timestamp Authority is not available. */
+    errSecTimestampUnacceptedPolicy          = -67890,    /* The requested policy is not supported by the Timestamp Authority. */
+    errSecTimestampUnacceptedExtension       = -67891,    /* The requested extension is not supported by the Timestamp Authority. */
+    errSecTimestampAddInfoNotAvailable       = -67892,    /* The additional information requested is not available. */
+    errSecTimestampSystemFailure             = -67893,    /* The timestamp request cannot be handled due to system failure. */
+    errSecSigningTimeMissing                 = -67894,    /* A signing time was expected but was not found. */
+    errSecTimestampRejection                 = -67895,    /* A timestamp transaction was rejected. */
+    errSecTimestampWaiting                   = -67896,    /* A timestamp transaction is waiting. */
+    errSecTimestampRevocationWarning         = -67897,    /* A timestamp authority revocation warning was issued. */
+    errSecTimestampRevocationNotification    = -67898,    /* A timestamp authority revocation notification was issued. */
 };
 
+
 CF_IMPLICIT_BRIDGING_DISABLED
 CF_ASSUME_NONNULL_END
 
-#if defined(__cplusplus)
-}
-#endif
+__END_DECLS
 
-#endif /* !_SECURITY_SECBASE_H_ */
+#endif /* _SECURITY_SECBASE_H_ */
diff -ruN /Applications/Xcode82.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/Security.framework/Headers/SecCertificate.h /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/Security.framework/Headers/SecCertificate.h
--- /Applications/Xcode82.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/Security.framework/Headers/SecCertificate.h	2016-10-09 19:29:38.000000000 -0400
+++ /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/Security.framework/Headers/SecCertificate.h	2017-01-16 20:17:28.000000000 -0500
@@ -1,15 +1,15 @@
 /*
- * Copyright (c) 2002-2011,2013 Apple Inc. All Rights Reserved.
- * 
+ * Copyright (c) 2002-2016 Apple Inc. All Rights Reserved.
+ *
  * @APPLE_LICENSE_HEADER_START@
- * 
+ *
  * This file contains Original Code and/or Modifications of Original Code
  * as defined in and that are subject to the Apple Public Source License
  * Version 2.0 (the 'License'). You may not use this file except in
  * compliance with the License. Please obtain a copy of the License at
  * http://www.opensource.apple.com/apsl/ and read it before using this
  * file.
- * 
+ *
  * The Original Code and all software distributed under the License are
  * distributed on an 'AS IS' basis, WITHOUT WARRANTY OF ANY KIND, EITHER
  * EXPRESS OR IMPLIED, AND APPLE HEREBY DISCLAIMS ALL SUCH WARRANTIES,
@@ -17,142 +17,257 @@
  * FITNESS FOR A PARTICULAR PURPOSE, QUIET ENJOYMENT OR NON-INFRINGEMENT.
  * Please see the License for the specific language governing rights and
  * limitations under the License.
- * 
+ *
  * @APPLE_LICENSE_HEADER_END@
  */
 
 /*!
-	@header SecCertificate
-	The functions provided in SecCertificate implement and manage a particular type of keychain item that represents a certificate.  You can store a certificate in a keychain, but a certificate can also be a transient object.
-	
-	You can use a certificate as a keychain item in most functions.
+     @header SecCertificate
+    The functions provided in SecCertificate.h implement and manage a
+    particular type of keychain item that represents a X.509 public key
+    certificate. You can store a certificate in a keychain, but a
+    certificate can also be a transient object.
+
+     You can use a certificate as a keychain item in most functions.
 */
 
 #ifndef _SECURITY_SECCERTIFICATE_H_
 #define _SECURITY_SECCERTIFICATE_H_
 
-#define _SECURITY_VERSION_GREATER_THAN_57610_
-
 #include <CoreFoundation/CFBase.h>
 #include <CoreFoundation/CFArray.h>
 #include <CoreFoundation/CFData.h>
 #include <CoreFoundation/CFDate.h>
 #include <CoreFoundation/CFError.h>
-#include <Security/SecBase.h>
-#include <Security/cssmtype.h>
-#include <Security/x509defs.h>
 #include <Availability.h>
 #include <AvailabilityMacros.h>
-/*
-#include <Security/SecTransform.h>
-#include <Security/SecIdentity.h>
-*/
 
-#if defined(__cplusplus)
-extern "C" {
+#include <Security/SecBase.h>
+
+#if SEC_OS_OSX
+#define _SECURITY_VERSION_GREATER_THAN_57610_
+
+#include <Security/cssmtype.h>
+#include <Security/x509defs.h>
 #endif
 
+__BEGIN_DECLS
+
 CF_ASSUME_NONNULL_BEGIN
 CF_IMPLICIT_BRIDGING_ENABLED
 
 /*!
-	@enum CertificateItemAttributes
-	@abstract Indicates the type of a certificate item attribute.
-	@constant kSecSubjectItemAttr Indicates a DER-encoded subject distinguished name.
-	@constant kSecIssuerItemAttr Indicates a DER-encoded issuer distinguished name.
-	@constant kSecSerialNumberItemAttr Indicates a DER-encoded certificate serial number (without the tag and length).
-	@constant kSecPublicKeyHashItemAttr Indicates a public key hash.
-	@constant kSecSubjectKeyIdentifierItemAttr Indicates a subject key identifier.
-	@constant kSecCertTypeItemAttr Indicates a certificate type.
-	@constant kSecCertEncodingItemAttr Indicates a certificate encoding.
+ @function SecCertificateGetTypeID
+ @abstract Returns the type identifier of SecCertificate instances.
+ @result The CFTypeID of SecCertificate instances.
+ */
+CFTypeID SecCertificateGetTypeID(void)
+    __OSX_AVAILABLE_STARTING(__MAC_10_3, __IPHONE_2_0);
+
+/*!
+ @function SecCertificateCreateWithData
+ @abstract Create a certificate given it's DER representation as a CFData.
+ @param allocator CFAllocator to allocate the certificate with.
+ @param data DER encoded X.509 certificate.
+ @result Return NULL if the passed-in data is not a valid DER-encoded
+ X.509 certificate, return a SecCertificateRef otherwise.
+ */
+__nullable
+SecCertificateRef SecCertificateCreateWithData(CFAllocatorRef __nullable allocator, CFDataRef data)
+    __OSX_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_2_0);
+
+/*!
+ @function SecCertificateCopyData
+ @abstract Return the DER representation of an X.509 certificate.
+ @param certificate SecCertificate object created with
+ SecCertificateCreateWithData().
+ @result DER encoded X.509 certificate.
+ */
+CFDataRef SecCertificateCopyData(SecCertificateRef certificate)
+    __OSX_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_2_0);
+
+/*!
+ @function SecCertificateCopySubjectSummary
+ @abstract Return a simple string which hopefully represents a human
+ understandable summary.
+ @param certificate  A reference to the certificate from which to derive
+ the subject summary string.
+ @discussion All the data in this string comes from the certificate itself
+ and thus it's in whatever language the certificate itself is in.
+ @result A CFStringRef which the caller should CFRelease() once it's no
+ longer needed.
+ */
+__nullable
+CFStringRef SecCertificateCopySubjectSummary(SecCertificateRef certificate)
+    __OSX_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_2_0);
+
+/*!
+ @function SecCertificateCopyCommonName
+ @abstract Retrieves the common name of the subject of a given certificate.
+ @param certificate A reference to the certificate from which to retrieve the common name.
+ @param commonName On return, a reference to the common name. Your code must release this reference by calling the CFRelease function.
+ @result A result code. See "Security Error Codes" (SecBase.h).
+ @discussion All the data in this string comes from the certificate itself, and thus it's in whatever language the certificate itself is in.
+ Note that the certificate's common name field may not be present, or may be inadequate to describe the certificate; for display purposes,
+ you should consider using SecCertificateCopySubjectSummary instead of this function.
+ */
+OSStatus SecCertificateCopyCommonName(SecCertificateRef certificate, CFStringRef * __nonnull CF_RETURNS_RETAINED commonName)
+    __OSX_AVAILABLE_STARTING(__MAC_10_5, __IPHONE_10_3);
+
+/*!
+ @function SecCertificateCopyEmailAddresses
+ @abstract Returns an array of zero or more email addresses for the subject of a given certificate.
+ @param certificate A reference to the certificate from which to retrieve the email addresses.
+ @param emailAddresses On return, an array of zero or more CFStringRef elements corresponding to each email address found.
+ Your code must release this array reference by calling the CFRelease function.
+ @result A result code. See "Security Error Codes" (SecBase.h).
+ */
+OSStatus SecCertificateCopyEmailAddresses(SecCertificateRef certificate, CFArrayRef * __nonnull CF_RETURNS_RETAINED emailAddresses)
+    __OSX_AVAILABLE_STARTING(__MAC_10_5, __IPHONE_10_3);
+
+/*!
+ @function SecCertificateCopyNormalizedIssuerSequence
+ @abstract Return the certificate's normalized issuer
+ @param certificate The certificate from which to get values
+ @discussion The issuer is a sequence in the format used by SecItemCopyMatching.  The content returned is a DER-encoded X.509 distinguished name. For a display version of the issuer, call SecCertificateCopyValues. The caller must CFRelease the value returned.
+ */
+__nullable
+CFDataRef SecCertificateCopyNormalizedIssuerSequence(SecCertificateRef certificate)
+    __OSX_AVAILABLE_STARTING(__MAC_10_12_4, __IPHONE_10_3);
+
+/*!
+ @function SecCertificateCopyNormalizedSubjectSequence
+ @abstract Return the certificate's normalized subject
+ @param certificate The certificate from which to get values
+ @discussion The subject is a sequence in the format used by SecItemCopyMatching. The content returned is a DER-encoded X.509 distinguished name. For a display version of the subject, call SecCertificateCopyValues. The caller must CFRelease the value returned.
+ */
+__nullable
+CFDataRef SecCertificateCopyNormalizedSubjectSequence(SecCertificateRef certificate)
+    __OSX_AVAILABLE_STARTING(__MAC_10_12_4, __IPHONE_10_3);
+
+#if TARGET_OS_IPHONE
+/*!
+ @function SecCertificateCopyPublicKey
+ @abstract Retrieves the public key for a given certificate.
+ @param certificate A reference to the certificate from which to retrieve the public key.
+ @result A reference to the public key for the specified certificate. Your code must release this reference by calling the CFRelease function.
+ */
+__nullable
+SecKeyRef SecCertificateCopyPublicKey(SecCertificateRef certificate)
+    __OSX_AVAILABLE_STARTING(__MAC_NA, __IPHONE_10_3);
+#endif
+
+#if TARGET_OS_OSX
+/*!
+ @function SecCertificateCopyPublicKey
+ @abstract Retrieves the public key for a given certificate.
+ @param certificate A reference to the certificate from which to retrieve the public key.
+ @param key On return, a reference to the public key for the specified certificate. Your code must release this reference by calling the CFRelease function.
+ @result A result code. See "Security Error Codes" (SecBase.h).
+ */
+OSStatus SecCertificateCopyPublicKey(SecCertificateRef certificate, SecKeyRef * __nonnull CF_RETURNS_RETAINED key)
+    __OSX_AVAILABLE_STARTING(__MAC_10_3, __IPHONE_NA);
+#endif
+
+#if TARGET_OS_IPHONE
+/*!
+ @function SecCertificateCopySerialNumber
+ @abstract Return the certificate's serial number.
+ @param certificate The certificate from which to get values
+ @discussion Return the content of a DER-encoded integer (without the tag and length fields) for this certificate's serial number. The caller must CFRelease the value returned.
+ */
+__nullable
+CFDataRef SecCertificateCopySerialNumber(SecCertificateRef certificate)
+    __OSX_AVAILABLE_STARTING(__MAC_NA, __IPHONE_10_3);
+#endif
+
+#if TARGET_OS_OSX
+/*!
+ @function SecCertificateCopySerialNumber
+ @abstract Return the certificate's serial number.
+ @param certificate The certificate from which to get values
+ @param error An optional pointer to a CFErrorRef. This value is set if an error occurred.  If not NULL the caller is responsible for releasing the CFErrorRef.
+ @discussion Return the content of a DER-encoded integer (without the tag and length fields) for this certificate's serial number. The caller must CFRelease the value returned.
+ */
+__nullable
+CFDataRef SecCertificateCopySerialNumber(SecCertificateRef certificate, CFErrorRef *error)
+    __OSX_AVAILABLE_STARTING(__MAC_10_7, __IPHONE_NA);
+#endif
+
+/*
+ * Legacy functions (OS X only)
+ */
+#if SEC_OS_OSX
+/*!
+    @enum CertificateItemAttributes
+    @abstract Indicates the type of a certificate item attribute.
+    @constant kSecSubjectItemAttr Indicates a DER-encoded subject distinguished name.
+    @constant kSecIssuerItemAttr Indicates a DER-encoded issuer distinguished name.
+    @constant kSecSerialNumberItemAttr Indicates a DER-encoded certificate serial number (without the tag and length).
+    @constant kSecPublicKeyHashItemAttr Indicates a public key hash.
+    @constant kSecSubjectKeyIdentifierItemAttr Indicates a subject key identifier.
+    @constant kSecCertTypeItemAttr Indicates a certificate type.
+    @constant kSecCertEncodingItemAttr Indicates a certificate encoding.
 */
 enum
 {
-    kSecSubjectItemAttr 			 = 'subj',
-    kSecIssuerItemAttr 				 = 'issu',
-    kSecSerialNumberItemAttr     	 = 'snbr',
-    kSecPublicKeyHashItemAttr    	 = 'hpky',
+    kSecSubjectItemAttr              = 'subj',
+    kSecIssuerItemAttr               = 'issu',
+    kSecSerialNumberItemAttr         = 'snbr',
+    kSecPublicKeyHashItemAttr        = 'hpky',
     kSecSubjectKeyIdentifierItemAttr = 'skid',
-	kSecCertTypeItemAttr		 	 = 'ctyp',
-	kSecCertEncodingItemAttr	 	 = 'cenc'
+    kSecCertTypeItemAttr             = 'ctyp',
+    kSecCertEncodingItemAttr         = 'cenc'
 } /*DEPRECATED_IN_MAC_OS_X_VERSION_10_7_AND_LATER*/;
 
-/*!
-	@function SecCertificateGetTypeID
-	@abstract Returns the type identifier of SecCertificate instances.
-	@result The CFTypeID of SecCertificate instances.
-*/
-CFTypeID SecCertificateGetTypeID(void)
-	__OSX_AVAILABLE_STARTING(__MAC_10_3, __IPHONE_2_0);
-
 #pragma mark ---- Certificate Operations ----
 
 /*!
-	@function SecCertificateCreateFromData
-	@abstract Creates a certificate based on the input data, type, and encoding. 
+    @function SecCertificateCreateFromData
+    @abstract Creates a certificate based on the input data, type, and encoding.
     @param data A pointer to the certificate data.
     @param type The certificate type as defined in cssmtype.h.
     @param encoding The certificate encoding as defined in cssmtype.h.
-	@param certificate On return, a reference to the newly created certificate.
+    @param certificate On return, a reference to the newly created certificate.
     @result A result code. See "Security Error Codes" (SecBase.h).
-	@discussion This API is deprecated in 10.7  Please use the SecCertificateCreateWithData API instead.
+    @discussion This API is deprecated in 10.7  Please use the SecCertificateCreateWithData API instead.
 */
 OSStatus SecCertificateCreateFromData(const CSSM_DATA *data, CSSM_CERT_TYPE type, CSSM_CERT_ENCODING encoding, SecCertificateRef * __nonnull CF_RETURNS_RETAINED certificate)
-	DEPRECATED_IN_MAC_OS_X_VERSION_10_7_AND_LATER;
-
-/*!
-	@function SecCertificateCreateWithData
-	@abstract Create a certificate reference given its DER representation as a CFData.
-    @param allocator CFAllocator to allocate the certificate data. Pass NULL to use the default allocator.
-    @param data DER encoded X.509 certificate.
-	@result On return, a reference to the certificate. Returns NULL if the passed-in data is not a valid DER-encoded X.509 certificate.
-*/
-__nullable
-SecCertificateRef SecCertificateCreateWithData(CFAllocatorRef __nullable allocator, CFDataRef data)
-	__OSX_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_2_0);
+    DEPRECATED_IN_MAC_OS_X_VERSION_10_7_AND_LATER;
 
 /*!
-	@function SecCertificateAddToKeychain
-	@abstract Adds a certificate to the specified keychain.
+    @function SecCertificateAddToKeychain
+    @abstract Adds a certificate to the specified keychain.
     @param certificate A reference to a certificate.
     @param keychain A reference to the keychain in which to add the certificate. Pass NULL to add the certificate to the default keychain.
     @result A result code. See "Security Error Codes" (SecBase.h).
-	@discussion This function is successful only if the certificate was created using the SecCertificateCreateFromData or
-	SecCertificateCreateWithData functions, and the certificate has not yet been added to the specified keychain.
+    @discussion This function is successful only if the certificate was created using the SecCertificateCreateFromData or
+    SecCertificateCreateWithData functions, and the certificate has not yet been added to the specified keychain.
 */
 OSStatus SecCertificateAddToKeychain(SecCertificateRef certificate, SecKeychainRef __nullable keychain)
-	__OSX_AVAILABLE_STARTING(__MAC_10_3, __IPHONE_NA);
+    __OSX_AVAILABLE_STARTING(__MAC_10_3, __IPHONE_NA);
 
 /*!
-	@function SecCertificateGetData
-	@abstract Retrieves the data for a given certificate.
+    @function SecCertificateGetData
+    @abstract Retrieves the data for a given certificate.
     @param certificate A reference to the certificate from which to retrieve the data.
     @param data On return, the CSSM_DATA structure pointed to by data is filled in. You must allocate the space for a CSSM_DATA structure before calling this function. This data pointer is only guaranteed to remain valid as long as the certificate remains unchanged and valid.
-	@result A result code. See "Security Error Codes" (SecBase.h).
-	@discussion This API is deprecated in 10.7. Please use the SecCertificateCopyData API instead.
+    @result A result code. See "Security Error Codes" (SecBase.h).
+    @discussion This API is deprecated in 10.7. Please use the SecCertificateCopyData API instead.
 */
 OSStatus SecCertificateGetData(SecCertificateRef certificate, CSSM_DATA_PTR data)
-	DEPRECATED_IN_MAC_OS_X_VERSION_10_7_AND_LATER;
+    DEPRECATED_IN_MAC_OS_X_VERSION_10_7_AND_LATER;
 
 /*!
-	@function SecCertificateCopyData
-	@abstract Returns the DER representation of an X.509 certificate.
-    @param certificate A reference to a certificate.
-	@result On return, a data reference containing the DER encoded representation of the X.509 certificate.
- */
-CFDataRef SecCertificateCopyData(SecCertificateRef certificate)
-	__OSX_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_2_0);
-
-/*!
-	@function SecCertificateGetType
-	@abstract Retrieves the type for a given certificate.
+    @function SecCertificateGetType
+    @abstract Retrieves the type for a given certificate.
     @param certificate A reference to the certificate from which to obtain the type.
     @param certificateType On return, the certificate type of the certificate. Certificate types are defined in cssmtype.h.
-	@result A result code. See "Security Error Codes" (SecBase.h).
-	@discussion This API is deprecated in 10.7. Please use the SecCertificateCopyValues API instead. 
+    @result A result code. See "Security Error Codes" (SecBase.h).
+    @discussion This API is deprecated in 10.7. Please use the SecCertificateCopyValues API instead.
 */
 OSStatus SecCertificateGetType(SecCertificateRef certificate, CSSM_CERT_TYPE *certificateType)
-	DEPRECATED_IN_MAC_OS_X_VERSION_10_7_AND_LATER;
+    DEPRECATED_IN_MAC_OS_X_VERSION_10_7_AND_LATER;
 
 /*!
     @function SecCertificateGetSubject
@@ -167,10 +282,10 @@
         if ( (status == errSecSuccess) && (subject != NULL) ) {
             // subject is valid
         }
-	   This API is deprecated in 10.7. Please use the SecCertificateCopyValues API instead. 
+       This API is deprecated in 10.7. Please use the SecCertificateCopyValues API instead.
 */
 OSStatus SecCertificateGetSubject(SecCertificateRef certificate, const CSSM_X509_NAME * __nullable * __nonnull subject)
-	DEPRECATED_IN_MAC_OS_X_VERSION_10_7_AND_LATER;
+    DEPRECATED_IN_MAC_OS_X_VERSION_10_7_AND_LATER;
 
 /*!
     @function SecCertificateGetIssuer
@@ -185,10 +300,10 @@
         if ( (status == errSecSuccess) && (issuer != NULL) ) {
             // issuer is valid
         }
-		This API is deprecated in 10.7. Please use the SecCertificateCopyValues API instead. 
+        This API is deprecated in 10.7. Please use the SecCertificateCopyValues API instead.
 */
 OSStatus SecCertificateGetIssuer(SecCertificateRef certificate, const CSSM_X509_NAME * __nullable * __nonnull issuer)
-	DEPRECATED_IN_MAC_OS_X_VERSION_10_7_AND_LATER;
+    DEPRECATED_IN_MAC_OS_X_VERSION_10_7_AND_LATER;
 
 /*!
     @function SecCertificateGetCLHandle
@@ -196,10 +311,10 @@
     @param certificate A reference to the certificate from which to obtain the certificate library handle.
     @param clHandle On return, the certificate library handle of the given certificate. This handle remains valid at least as long as the certificate does.
     @result A result code. See "Security Error Codes" (SecBase.h).
-	@discussion This API is deprecated in 10.7. Please use the SecCertificateCopyValues API instead.
+    @discussion This API is deprecated in 10.7. Please use the SecCertificateCopyValues API instead.
 */
 OSStatus SecCertificateGetCLHandle(SecCertificateRef certificate, CSSM_CL_HANDLE *clHandle)
-	DEPRECATED_IN_MAC_OS_X_VERSION_10_7_AND_LATER;
+    DEPRECATED_IN_MAC_OS_X_VERSION_10_7_AND_LATER;
 
 /*!
     @function SecCertificateGetAlgorithmID
@@ -207,54 +322,10 @@
     @param certificate A reference to the certificate from which to retrieve the algorithm identifier.
     @param algid On return, a pointer to a CSSM_X509_ALGORITHM_IDENTIFIER struct which identifies the algorithm for this certificate (x509defs.h). This pointer remains valid until the certificate reference is released. The caller should not attempt to free this pointer.
     @result A result code. See "Security Error Codes" (SecBase.h).
-	discussion This API is deprecated in 10.7. Please use the SecCertificateCopyValues API instead.
+    discussion This API is deprecated in 10.7. Please use the SecCertificateCopyValues API instead.
 */
 OSStatus SecCertificateGetAlgorithmID(SecCertificateRef certificate, const CSSM_X509_ALGORITHM_IDENTIFIER * __nullable * __nonnull algid)
-	DEPRECATED_IN_MAC_OS_X_VERSION_10_7_AND_LATER;
-
-/*!
-    @function SecCertificateCopyPublicKey
-    @abstract Retrieves the public key for a given certificate.
-    @param certificate A reference to the certificate from which to retrieve the public key.
-    @param key On return, a reference to the public key for the specified certificate. Your code must release this reference by calling the CFRelease function.
-    @result A result code. See "Security Error Codes" (SecBase.h).
-*/
-OSStatus SecCertificateCopyPublicKey(SecCertificateRef certificate, SecKeyRef * __nonnull CF_RETURNS_RETAINED key)
-	__OSX_AVAILABLE_STARTING(__MAC_10_3, __IPHONE_NA);
-
-/*!
-    @function SecCertificateCopyCommonName
-    @abstract Retrieves the common name of the subject of a given certificate.
-    @param certificate A reference to the certificate from which to retrieve the common name.
-    @param commonName On return, a reference to the common name. Your code must release this reference by calling the CFRelease function.
-    @result A result code. See "Security Error Codes" (SecBase.h).
-    @discussion All the data in this string comes from the certificate itself, and thus it's in whatever language the certificate itself is in.
-	Note that the certificate's common name field may not be present, or may be inadequate to describe the certificate; for display purposes,
-	you should consider using SecCertificateCopySubjectSummary instead of this function.
-*/
-OSStatus SecCertificateCopyCommonName(SecCertificateRef certificate, CFStringRef * __nonnull CF_RETURNS_RETAINED commonName)
-	__OSX_AVAILABLE_STARTING(__MAC_10_5, __IPHONE_NA);
-
-/*!
-	@function SecCertificateCopySubjectSummary
-	@abstract Returns a simple string which hopefully represents a human understandable summary.
-    @param certificate  A reference to the certificate from which to derive the subject summary string.
-	@result On return, a reference to the subject summary string. Your code must release this reference by calling the CFRelease function.
-    @discussion All the data in this string comes from the certificate itself, and thus it's in whatever language the certificate itself is in.
-*/
-CFStringRef SecCertificateCopySubjectSummary(SecCertificateRef certificate)
-	__OSX_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_2_0);
-
-/*!
-    @function SecCertificateCopyEmailAddresses
-    @abstract Returns an array of zero or more email addresses for the subject of a given certificate.
-    @param certificate A reference to the certificate from which to retrieve the email addresses.
-    @param emailAddresses On return, an array of zero or more CFStringRef elements corresponding to each email address found.
-	Your code must release this array reference by calling the CFRelease function.
-    @result A result code. See "Security Error Codes" (SecBase.h).
-*/
-OSStatus SecCertificateCopyEmailAddresses(SecCertificateRef certificate, CFArrayRef * __nonnull CF_RETURNS_RETAINED emailAddresses)
-	__OSX_AVAILABLE_STARTING(__MAC_10_5, __IPHONE_NA);
+    DEPRECATED_IN_MAC_OS_X_VERSION_10_7_AND_LATER;
 
 /*!
     @function SecCertificateCopyPreference
@@ -264,10 +335,10 @@
     @param certificate On return, a reference to the preferred certificate, or NULL if none was found. You are responsible for releasing this reference by calling the CFRelease function.
     @result A result code. See "Security Error Codes" (SecBase.h).
     @discussion This function will typically be used to obtain the preferred encryption certificate for an email recipient.
-	This API is deprecated in 10.7. Please use the SecCertificateCopyPreferred API instead.
+    This API is deprecated in 10.7. Please use the SecCertificateCopyPreferred API instead.
 */
 OSStatus SecCertificateCopyPreference(CFStringRef name, uint32 keyUsage, SecCertificateRef * __nonnull CF_RETURNS_RETAINED certificate)
-	DEPRECATED_IN_MAC_OS_X_VERSION_10_7_AND_LATER;
+    DEPRECATED_IN_MAC_OS_X_VERSION_10_7_AND_LATER;
 
 /*!
     @function SecCertificateCopyPreferred
@@ -276,11 +347,11 @@
     @param keyUsage A CFArrayRef value, containing items defined in SecItem.h  Pass NULL to ignore this parameter. (kSecAttrCanEncrypt, kSecAttrCanDecrypt, kSecAttrCanDerive, kSecAttrCanSign, kSecAttrCanVerify, kSecAttrCanWrap, kSecAttrCanUnwrap)
     @result On return, a reference to the preferred certificate, or NULL if none was found. You are responsible for releasing this reference by calling the CFRelease function.
     @discussion This function will typically be used to obtain the preferred encryption certificate for an email recipient. If a preferred certificate has not been set
-	for the supplied name, the returned reference will be NULL. Your code should then perform a search for possible certificates, using the SecItemCopyMatching API.
+    for the supplied name, the returned reference will be NULL. Your code should then perform a search for possible certificates, using the SecItemCopyMatching API.
  */
 __nullable
 SecCertificateRef SecCertificateCopyPreferred(CFStringRef name, CFArrayRef __nullable keyUsage)
-	__OSX_AVAILABLE_STARTING(__MAC_10_7, __IPHONE_NA);
+    __OSX_AVAILABLE_STARTING(__MAC_10_7, __IPHONE_NA);
 
 /*!
     @function SecCertificateSetPreference
@@ -291,10 +362,10 @@
     @param date (optional) A date reference. If supplied, the preferred certificate will be changed only if this date is later than the currently saved setting. Pass NULL if this preference should not be restricted by date.
     @result A result code. See "Security Error Codes" (SecBase.h).
     @discussion This function will typically be used to set the preferred encryption certificate for an email recipient, either manually (when encrypting email to a recipient) or automatically upon receipt of encrypted email.
-	This API is deprecated in 10.7. Plese use the SecCertificateSetPreferred API instead.
+    This API is deprecated in 10.7. Plese use the SecCertificateSetPreferred API instead.
 */
 OSStatus SecCertificateSetPreference(SecCertificateRef certificate, CFStringRef name, uint32 keyUsage, CFDateRef __nullable date)
-	__OSX_AVAILABLE_STARTING(__MAC_10_5, __IPHONE_NA);
+    DEPRECATED_IN_MAC_OS_X_VERSION_10_7_AND_LATER;
 
 /*!
     @function SecCertificateSetPreferred
@@ -304,10 +375,10 @@
     @param keyUsage A CFArrayRef value, containing items defined in SecItem.h  Pass NULL to ignore this parameter. (kSecAttrCanEncrypt, kSecAttrCanDecrypt, kSecAttrCanDerive, kSecAttrCanSign, kSecAttrCanVerify, kSecAttrCanWrap, kSecAttrCanUnwrap)
     @result A result code. See "Security Error Codes" (SecBase.h).
     @discussion This function will typically be used to set the preferred encryption certificate for an email recipient, either manually (when encrypting email to a recipient)
-	or automatically upon receipt of encrypted email.
+    or automatically upon receipt of encrypted email.
 */
 OSStatus SecCertificateSetPreferred(SecCertificateRef __nullable certificate, CFStringRef name, CFArrayRef __nullable keyUsage)
-	__OSX_AVAILABLE_STARTING(__MAC_10_7, __IPHONE_NA);
+    __OSX_AVAILABLE_STARTING(__MAC_10_7, __IPHONE_NA);
 
 /*!
  @typedef SecKeyUsage
@@ -327,19 +398,19 @@
  @constant kSecKeyUsageAll For masking purposes, all SecKeyUsage values.
  */
 typedef CF_OPTIONS(uint32_t, SecKeyUsage) {
-    kSecKeyUsageUnspecified      = 0,
-    kSecKeyUsageDigitalSignature = 1 << 0,
-    kSecKeyUsageNonRepudiation   = 1 << 1,
-    kSecKeyUsageContentCommitment= 1 << 1,
-    kSecKeyUsageKeyEncipherment  = 1 << 2,
-    kSecKeyUsageDataEncipherment = 1 << 3,
-    kSecKeyUsageKeyAgreement     = 1 << 4,
-    kSecKeyUsageKeyCertSign      = 1 << 5,
-    kSecKeyUsageCRLSign          = 1 << 6,
-    kSecKeyUsageEncipherOnly     = 1 << 7,
-    kSecKeyUsageDecipherOnly     = 1 << 8,
-    kSecKeyUsageCritical         = 1 << 31,
-    kSecKeyUsageAll              = 0x7FFFFFFF
+    kSecKeyUsageUnspecified      = 0u,
+    kSecKeyUsageDigitalSignature = 1u << 0,
+    kSecKeyUsageNonRepudiation   = 1u << 1,
+    kSecKeyUsageContentCommitment= 1u << 1,
+    kSecKeyUsageKeyEncipherment  = 1u << 2,
+    kSecKeyUsageDataEncipherment = 1u << 3,
+    kSecKeyUsageKeyAgreement     = 1u << 4,
+    kSecKeyUsageKeyCertSign      = 1u << 5,
+    kSecKeyUsageCRLSign          = 1u << 6,
+    kSecKeyUsageEncipherOnly     = 1u << 7,
+    kSecKeyUsageDecipherOnly     = 1u << 8,
+    kSecKeyUsageCritical         = 1u << 31,
+    kSecKeyUsageAll              = 0x7FFFFFFFu
 };
 
 /*!
@@ -350,16 +421,16 @@
  @constant kSecPropertyKeyLocalizedLabel The localized label of the entry
  @constant kSecPropertyKeyValue The value of the entry
  */
-	
+
 extern const CFStringRef kSecPropertyKeyType __OSX_AVAILABLE_STARTING(__MAC_10_7, __IPHONE_NA);
 extern const CFStringRef kSecPropertyKeyLabel __OSX_AVAILABLE_STARTING(__MAC_10_7, __IPHONE_NA);
 extern const CFStringRef kSecPropertyKeyLocalizedLabel __OSX_AVAILABLE_STARTING(__MAC_10_7, __IPHONE_NA);
 extern const CFStringRef kSecPropertyKeyValue __OSX_AVAILABLE_STARTING(__MAC_10_7, __IPHONE_NA);
 
 /*!
-	@enum kSecPropertyType
-	@abstract Public Constants for property list values returned by SecCertificateCopyValues
-	@discussion Note that kSecPropertyTypeTitle and kSecPropertyTypeError are defined in SecTrust.h
+    @enum kSecPropertyType
+    @abstract Public Constants for property list values returned by SecCertificateCopyValues
+    @discussion Note that kSecPropertyTypeTitle and kSecPropertyTypeError are defined in SecTrust.h
 */
 extern const CFStringRef kSecPropertyTypeWarning __OSX_AVAILABLE_STARTING(__MAC_10_7, __IPHONE_NA);
 extern const CFStringRef kSecPropertyTypeSuccess __OSX_AVAILABLE_STARTING(__MAC_10_7, __IPHONE_NA);
@@ -371,145 +442,115 @@
 
 /*!
     @function SecCertificateCopyValues
-	@abstract		Creates a dictionary that represents a certificate's contents.
-	@param certificate The certificate from which to get values
-	@param keys		An array of string OID values, or NULL. If present, this is 
-					the subset of values from the certificate to return. If NULL,
-					all values will be returned. Only OIDs that are top level keys
-					in the returned dictionary can be specified. Unknown OIDs are
-					ignored.
-	@param error	An optional pointer to a CFErrorRef. This value is 
-					set if an error occurred.  If not NULL the caller is 
-					responsible for releasing the CFErrorRef.
-	@discussion		The keys array will contain all of the keys used in the
-					returned dictionary. The top level keys in the returned
-					dictionary are OIDs, many of which are found in SecCertificateOIDs.h.
-					Each entry that is returned is itself a dictionary with four
-					entries, whose keys are kSecPropertyKeyType, kSecPropertyKeyLabel, 
-					kSecPropertyKeyLocalizedLabel, kSecPropertyKeyValue. The label
-					entries may contain a descriptive (localized) string, or an
-					OID string. The kSecPropertyKeyType describes the type in the
-					value entry. The value entry may be any CFType, although it 
-					is usually a CFStringRef, CFArrayRef or a CFDictionaryRef. 
+    @abstract        Creates a dictionary that represents a certificate's contents.
+    @param certificate The certificate from which to get values
+    @param keys        An array of string OID values, or NULL. If present, this is
+                    the subset of values from the certificate to return. If NULL,
+                    all values will be returned. Only OIDs that are top level keys
+                    in the returned dictionary can be specified. Unknown OIDs are
+                    ignored.
+    @param error    An optional pointer to a CFErrorRef. This value is
+                    set if an error occurred.  If not NULL the caller is
+                    responsible for releasing the CFErrorRef.
+    @discussion        The keys array will contain all of the keys used in the
+                    returned dictionary. The top level keys in the returned
+                    dictionary are OIDs, many of which are found in SecCertificateOIDs.h.
+                    Each entry that is returned is itself a dictionary with four
+                    entries, whose keys are kSecPropertyKeyType, kSecPropertyKeyLabel,
+                    kSecPropertyKeyLocalizedLabel, kSecPropertyKeyValue. The label
+                    entries may contain a descriptive (localized) string, or an
+                    OID string. The kSecPropertyKeyType describes the type in the
+                    value entry. The value entry may be any CFType, although it
+                    is usually a CFStringRef, CFArrayRef or a CFDictionaryRef.
 */
 __nullable
 CFDictionaryRef SecCertificateCopyValues(SecCertificateRef certificate, CFArrayRef __nullable keys, CFErrorRef *error)
-	__OSX_AVAILABLE_STARTING(__MAC_10_7, __IPHONE_NA);
+    __OSX_AVAILABLE_STARTING(__MAC_10_7, __IPHONE_NA);
 
 /*!
-    @enum Transform  Key Value Constants
-    @discussion 		Predefined values for the kSecTransformAttrCertificateUsage attribute.
-
-
-	kSecCertificateUsageSigning
-	kSecCertificateUsageSigningAndEncrypting
-	kSecCertificateUsageDeriveAndSign
-	
-*/
-
-extern const CFStringRef kSecCertificateUsageSigning __OSX_AVAILABLE_STARTING(__MAC_10_7, __IPHONE_NA);
-extern const CFStringRef kSecCertificateUsageSigningAndEncrypting __OSX_AVAILABLE_STARTING(__MAC_10_7, __IPHONE_NA);
-extern const CFStringRef kSecCertificateUsageDeriveAndSign __OSX_AVAILABLE_STARTING(__MAC_10_7, __IPHONE_NA);
-
-/*!
-    @function 			SecCertificateCopyLongDescription
-	@abstract			Return the long description of a certificate
-	@param alloc 		The CFAllocator which should be used to allocate
-						memory for the dictionary and its storage for values. This
-						parameter may be NULL in which case the current default
-						CFAllocator is used. If this reference is not a valid
-						CFAllocator, the behavior is undefined.
-	@param certificate	The certificate from which to retrieve the long description
-	@param	error		An optional pointer to a CFErrorRef. This value is 
-						set if an error occurred.  If not NULL the caller is 
-						responsible for releasing the CFErrorRef.
-	@result				A CFStringRef of the long description or NULL. If NULL and the error
-						parameter is supplied the error will be returned in the error parameter
-	@discussion			Note that the format of this string may change in the future
+    @function             SecCertificateCopyLongDescription
+    @abstract            Return the long description of a certificate
+    @param alloc         The CFAllocator which should be used to allocate
+                        memory for the dictionary and its storage for values. This
+                        parameter may be NULL in which case the current default
+                        CFAllocator is used. If this reference is not a valid
+                        CFAllocator, the behavior is undefined.
+    @param certificate    The certificate from which to retrieve the long description
+    @param    error        An optional pointer to a CFErrorRef. This value is
+                        set if an error occurred.  If not NULL the caller is
+                        responsible for releasing the CFErrorRef.
+    @result                A CFStringRef of the long description or NULL. If NULL and the error
+                        parameter is supplied the error will be returned in the error parameter
+    @discussion            Note that the format of this string may change in the future
 */
 
 __nullable
 CFStringRef SecCertificateCopyLongDescription(CFAllocatorRef __nullable alloc, SecCertificateRef certificate, CFErrorRef *error)
-					__OSX_AVAILABLE_STARTING(__MAC_10_7, __IPHONE_NA);
+    __OSX_AVAILABLE_STARTING(__MAC_10_7, __IPHONE_NA);
 
 /*!
-    @function 			SecCertificateCopyShortDescription
-	@abstract			Return the short description of a certificate
-	@param alloc 		The CFAllocator which should be used to allocate
-						memory for the dictionary and its storage for values. This
-						parameter may be NULL in which case the current default
-						CFAllocator is used. If this reference is not a valid
-						CFAllocator, the behavior is undefined.
-	@param certificate	The certificate from which to retrieve the short description
-	@param	error		An optional pointer to a CFErrorRef. This value is 
-						set if an error occurred.  If not NULL the caller is 
-						responsible for releasing the CFErrorRef.
-	@result				A CFStringRef of the short description or NULL. If NULL and the error
-						parameter is supplied the error will be returned in the error parameter
- @discussion			Note that the format of this string may change in the future
+    @function             SecCertificateCopyShortDescription
+    @abstract            Return the short description of a certificate
+    @param alloc         The CFAllocator which should be used to allocate
+                        memory for the dictionary and its storage for values. This
+                        parameter may be NULL in which case the current default
+                        CFAllocator is used. If this reference is not a valid
+                        CFAllocator, the behavior is undefined.
+    @param certificate    The certificate from which to retrieve the short description
+    @param    error        An optional pointer to a CFErrorRef. This value is
+                        set if an error occurred.  If not NULL the caller is
+                        responsible for releasing the CFErrorRef.
+    @result                A CFStringRef of the short description or NULL. If NULL and the error
+                        parameter is supplied the error will be returned in the error parameter
+ @discussion            Note that the format of this string may change in the future
 */
 
 __nullable
 CFStringRef SecCertificateCopyShortDescription(CFAllocatorRef __nullable alloc, SecCertificateRef certificate, CFErrorRef *error)
-		__OSX_AVAILABLE_STARTING(__MAC_10_7, __IPHONE_NA);
-
-/*!
-    @function			SecCertificateCopySerialNumber
-	@abstract			Return the certificate's serial number.
-	@param certificate	The certificate from which to get values
-	@param	error		An optional pointer to a CFErrorRef. This value is 
-						set if an error occurred.  If not NULL the caller is 
-						responsible for releasing the CFErrorRef.
-	@discussion			Return the content of a DER-encoded integer (without the
-						tag and length fields) for this certificate's serial 
-						number.   The caller must CFRelease the value returned.
-*/
-
-__nullable
-CFDataRef SecCertificateCopySerialNumber(SecCertificateRef certificate, CFErrorRef *error)
-		__OSX_AVAILABLE_STARTING(__MAC_10_7, __IPHONE_NA);
+        __OSX_AVAILABLE_STARTING(__MAC_10_7, __IPHONE_NA);
 
 /*!
-    @function			SecCertificateCopyNormalizedIssuerContent
-	@abstract			Return the certificate's normalized issuer
-	@param certificate	The certificate from which to get values
-	@param error		An optional pointer to a CFErrorRef. This value is 
-						set if an error occurred.  If not NULL the caller is 
-						responsible for releasing the CFErrorRef.
-	@discussion			The issuer is a sequence in the format used by
-						SecItemCopyMatching.  The content returned is a DER-encoded
-						X.509 distinguished name. For a display version of the issuer,
-						call SecCertificateCopyValues. The caller must CFRelease
-						the value returned.
+    @function            SecCertificateCopyNormalizedIssuerContent
+    @abstract            Return the certificate's normalized issuer
+    @param certificate    The certificate from which to get values
+    @param error        An optional pointer to a CFErrorRef. This value is
+                        set if an error occurred.  If not NULL the caller is
+                        responsible for releasing the CFErrorRef.
+    @discussion            The issuer is a sequence in the format used by
+                        SecItemCopyMatching.  The content returned is a DER-encoded
+                        X.509 distinguished name. For a display version of the issuer,
+                        call SecCertificateCopyValues. The caller must CFRelease
+                        the value returned.
 */
 
 __nullable
 CFDataRef SecCertificateCopyNormalizedIssuerContent(SecCertificateRef certificate, CFErrorRef *error)
-		__OSX_AVAILABLE_STARTING(__MAC_10_7, __IPHONE_NA);
+        __OSX_AVAILABLE_BUT_DEPRECATED_MSG(__MAC_10_7, __MAC_10_12_4, __IPHONE_NA, __IPHONE_NA, "SecCertificateCopyNormalizedIssuerContent is deprecated. Use SecCertificateCopyNormalizedIssuerSequence instead.");
 
 /*!
-    @function			SecCertificateCopyNormalizedSubjectContent
-	@abstract			Return the certificate's normalized subject
-	@param certificate	The certificate from which to get values
-	@param error		An optional pointer to a CFErrorRef. This value is 
-						set if an error occurred.  If not NULL the caller is 
-						responsible for releasing the CFErrorRef.
-	@discussion			The subject is a sequence in the format used by
-						SecItemCopyMatching. The content returned is a DER-encoded
-						X.509 distinguished name. For a display version of the subject,
-						call SecCertificateCopyValues. The caller must CFRelease
-						the value returned.
+    @function           SecCertificateCopyNormalizedSubjectContent
+    @abstract           Return the certificate's normalized subject
+    @param certificate  The certificate from which to get values
+    @param error        An optional pointer to a CFErrorRef. This value is
+                        set if an error occurred.  If not NULL the caller is
+                        responsible for releasing the CFErrorRef.
+    @discussion         The subject is a sequence in the format used by
+                        SecItemCopyMatching. The content returned is a DER-encoded
+                        X.509 distinguished name. For a display version of the subject,
+                        call SecCertificateCopyValues. The caller must CFRelease
+                        the value returned.
 */
 
 __nullable
 CFDataRef SecCertificateCopyNormalizedSubjectContent(SecCertificateRef certificate, CFErrorRef *error)
-		__OSX_AVAILABLE_STARTING(__MAC_10_7, __IPHONE_NA);
+        __OSX_AVAILABLE_BUT_DEPRECATED_MSG(__MAC_10_7, __MAC_10_12_4, __IPHONE_NA, __IPHONE_NA, "SecCertificateCopyNormalizedSubjectContent is deprecated. Use SecCertificateCopyNormalizedSubjectSequence instead.");
+
+
+#endif /* SEC_OS_OSX */
 
 CF_IMPLICIT_BRIDGING_DISABLED
 CF_ASSUME_NONNULL_END
 
-#if defined(__cplusplus)
-}
-#endif
+__END_DECLS
 
 #endif /* !_SECURITY_SECCERTIFICATE_H_ */
diff -ruN /Applications/Xcode82.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/Security.framework/Headers/SecIdentity.h /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/Security.framework/Headers/SecIdentity.h
--- /Applications/Xcode82.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/Security.framework/Headers/SecIdentity.h	2016-10-09 19:29:38.000000000 -0400
+++ /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/Security.framework/Headers/SecIdentity.h	2017-01-13 22:26:50.000000000 -0500
@@ -1,15 +1,15 @@
 /*
- * Copyright (c) 2002-2011 Apple Inc. All Rights Reserved.
- * 
+ * Copyright (c) 2002-2011,2012-2013,2016 Apple Inc. All Rights Reserved.
+ *
  * @APPLE_LICENSE_HEADER_START@
- * 
+ *
  * This file contains Original Code and/or Modifications of Original Code
  * as defined in and that are subject to the Apple Public Source License
  * Version 2.0 (the 'License'). You may not use this file except in
  * compliance with the License. Please obtain a copy of the License at
  * http://www.opensource.apple.com/apsl/ and read it before using this
  * file.
- * 
+ *
  * The Original Code and all software distributed under the License are
  * distributed on an 'AS IS' basis, WITHOUT WARRANTY OF ANY KIND, EITHER
  * EXPRESS OR IMPLIED, AND APPLE HEREBY DISCLAIMS ALL SUCH WARRANTIES,
@@ -17,13 +17,14 @@
  * FITNESS FOR A PARTICULAR PURPOSE, QUIET ENJOYMENT OR NON-INFRINGEMENT.
  * Please see the License for the specific language governing rights and
  * limitations under the License.
- * 
+ *
  * @APPLE_LICENSE_HEADER_END@
  */
 
 /*!
-	@header SecIdentity
-	The functions provided in SecIdentity implement a convenient way to match private keys with certificates.
+     @header SecIdentity
+    The functions provided in SecIdentity.h implement a convenient way to
+    match private keys with certificates.
 */
 
 #ifndef _SECURITY_SECIDENTITY_H_
@@ -31,63 +32,73 @@
 
 #include <CoreFoundation/CFBase.h>
 #include <CoreFoundation/CFArray.h>
+
 #include <Security/SecBase.h>
-#include <Security/cssmtype.h>
 #include <AvailabilityMacros.h>
 
-#if defined(__cplusplus)
-extern "C" {
+#if SEC_OS_OSX
+#include <Security/cssmtype.h>
 #endif
 
+__BEGIN_DECLS
+
 CF_ASSUME_NONNULL_BEGIN
 CF_IMPLICIT_BRIDGING_ENABLED
 
 /*!
-	@function SecIdentityGetTypeID
-	@abstract Returns the type identifier of SecIdentity instances.
-	@result The CFTypeID of SecIdentity instances.
+     @function SecIdentityGetTypeID
+     @abstract Returns the type identifier of SecIdentity instances.
+     @result The CFTypeID of SecIdentity instances.
 */
 CFTypeID SecIdentityGetTypeID(void)
-	__OSX_AVAILABLE_STARTING(__MAC_10_3, __IPHONE_2_0);
+     __OSX_AVAILABLE_STARTING(__MAC_10_3, __IPHONE_2_0);
 
+#if SEC_OS_OSX
 /*!
-	@function SecIdentityCreateWithCertificate
+    @function SecIdentityCreateWithCertificate
     @abstract Creates a new identity reference for the given certificate, assuming the associated private key is in one of the specified keychains.
     @param keychainOrArray A reference to an array of keychains to search, a single keychain, or NULL to search the user's default keychain search list.
-	@param certificateRef A certificate reference.
+    @param certificateRef A certificate reference.
     @param identityRef On return, an identity reference. You are responsible for releasing this reference by calling the CFRelease function.
     @result A result code. See "Security Error Codes" (SecBase.h).
 */
 OSStatus SecIdentityCreateWithCertificate(
-			CFTypeRef __nullable keychainOrArray,
-			SecCertificateRef certificateRef,
+               CFTypeRef __nullable keychainOrArray,
+               SecCertificateRef certificateRef,
             SecIdentityRef * __nonnull CF_RETURNS_RETAINED identityRef)
-	__OSX_AVAILABLE_STARTING(__MAC_10_5, __IPHONE_NA);
+     __OSX_AVAILABLE_STARTING(__MAC_10_5, __IPHONE_NA);
+#endif
 
 /*!
-	@function SecIdentityCopyCertificate
-    @abstract Returns a reference to a certificate for the given identity reference.
+    @function SecIdentityCopyCertificate
+    @abstract Returns a reference to a certificate for the given identity
+    reference.
     @param identityRef An identity reference.
-	@param certificateRef On return, a reference to the found certificate. You are responsible for releasing this reference by calling the CFRelease function.
+    @param certificateRef On return, a pointer to the found certificate
+    reference. You are responsible for releasing this reference by calling
+    the CFRelease function.
     @result A result code. See "Security Error Codes" (SecBase.h).
 */
 OSStatus SecIdentityCopyCertificate(
-            SecIdentityRef identityRef, 
+            SecIdentityRef identityRef,
             SecCertificateRef * __nonnull CF_RETURNS_RETAINED certificateRef)
-	__OSX_AVAILABLE_STARTING(__MAC_10_3, __IPHONE_2_0);
+     __OSX_AVAILABLE_STARTING(__MAC_10_3, __IPHONE_2_0);
 
 /*!
-	@function SecIdentityCopyPrivateKey
+     @function SecIdentityCopyPrivateKey
     @abstract Returns the private key associated with an identity.
     @param identityRef An identity reference.
-	@param privateKeyRef On return, a reference to the private key for the given identity. You are responsible for releasing this reference by calling the CFRelease function.
+    @param privateKeyRef On return, a pointer to the private key for the given
+    identity. On iOS, the private key must be of class type kSecAppleKeyItemClass.
+    You are responsible for releasing this reference by calling the CFRelease function.
     @result A result code. See "Security Error Codes" (SecBase.h).
 */
 OSStatus SecIdentityCopyPrivateKey(
-            SecIdentityRef identityRef, 
+            SecIdentityRef identityRef,
             SecKeyRef * __nonnull CF_RETURNS_RETAINED privateKeyRef)
-	__OSX_AVAILABLE_STARTING(__MAC_10_3, __IPHONE_2_0);
+     __OSX_AVAILABLE_STARTING(__MAC_10_3, __IPHONE_2_0);
 
+#if SEC_OS_OSX
 /*!
     @function SecIdentityCopyPreference
     @abstract Returns the preferred identity for the specified name and key usage, optionally limiting the result to an identity issued by a certificate whose subject is one of the distinguished names in validIssuers. If a preferred identity does not exist, NULL is returned.
@@ -99,7 +110,7 @@
     @discussion This API is deprecated in 10.7. Please use the SecIdentityCopyPreferred API instead.
 */
 OSStatus SecIdentityCopyPreference(CFStringRef name, CSSM_KEYUSE keyUsage, CFArrayRef __nullable validIssuers, SecIdentityRef * __nonnull CF_RETURNS_RETAINED identity)
-	DEPRECATED_IN_MAC_OS_X_VERSION_10_7_AND_LATER;
+     DEPRECATED_IN_MAC_OS_X_VERSION_10_7_AND_LATER;
 
 /*!
     @function SecIdentityCopyPreferred
@@ -112,8 +123,8 @@
 */
 __nullable
 SecIdentityRef SecIdentityCopyPreferred(CFStringRef name, CFArrayRef __nullable keyUsage, CFArrayRef __nullable validIssuers)
-	__OSX_AVAILABLE_STARTING(__MAC_10_7, __IPHONE_NA);
-	
+     __OSX_AVAILABLE_STARTING(__MAC_10_7, __IPHONE_NA);
+
 /*!
     @function SecIdentitySetPreference
     @abstract Sets the preferred identity for the specified name and key usage.
@@ -121,11 +132,11 @@
     @param name A string containing a URI, RFC822 email address, DNS hostname, or other name which uniquely identifies a service requiring this identity.
     @param keyUsage A CSSM_KEYUSE key usage value, as defined in cssmtype.h. Pass 0 to specify any key usage.
     @result A result code. See "Security Error Codes" (SecBase.h).
-	@discussion This API is deprecated in 10.7. Please use the SecIdentitySetPreferred API instead.
+     @discussion This API is deprecated in 10.7. Please use the SecIdentitySetPreferred API instead.
 */
 OSStatus SecIdentitySetPreference(SecIdentityRef identity, CFStringRef name, CSSM_KEYUSE keyUsage)
-	DEPRECATED_IN_MAC_OS_X_VERSION_10_7_AND_LATER;
-		
+     DEPRECATED_IN_MAC_OS_X_VERSION_10_7_AND_LATER;
+
 /*!
     @function SecIdentitySetPreferred
     @abstract Sets the preferred identity for the specified name and key usage.
@@ -133,71 +144,71 @@
     @param name A string containing a URI, RFC822 email address, DNS hostname, or other name which uniquely identifies a service requiring this identity.
     @param keyUsage A CFArrayRef value, containing items defined in SecItem.h  Pass NULL to specify any key usage. (kSecAttrCanEncrypt, kSecAttrCanDecrypt, kSecAttrCanDerive, kSecAttrCanSign, kSecAttrCanVerify, kSecAttrCanWrap, kSecAttrCanUnwrap)
     @result A result code. See "Security Error Codes" (SecBase.h).
-*/	
+*/
 OSStatus SecIdentitySetPreferred(SecIdentityRef __nullable identity, CFStringRef name, CFArrayRef __nullable keyUsage)
-	__OSX_AVAILABLE_STARTING(__MAC_10_7, __IPHONE_NA);
+     __OSX_AVAILABLE_STARTING(__MAC_10_7, __IPHONE_NA);
 
 /*!
-	@function	SecIdentityCopySystemIdentity
-	@abstract	Obtain the system-wide SecIdentityRef associated with 
-				a specified domain.
-	@param		domain  Identifies the SecIdentityRef to be obtained, typically
-						in the form "com.apple.subdomain...". 
-	@param		idRef	On return, the system SecIdentityRef assicated with 
-						the specified domain. Caller must CFRelease this when 
-						finished with it.	
-	@param		actualDomain (optional) The actual domain name of the 
-						the returned identity is returned here. This
-						may be different from the requested domain. 
-    @result		A result code.  See "Security Error Codes" (SecBase.h).
-	@discussion	If no system SecIdentityRef exists for the specified
-				domain, a domain-specific alternate may be returned
-				instead, typically (but not exclusively) the 
-				kSecIdentityDomainDefault SecIdentityRef. 
+     @function     SecIdentityCopySystemIdentity
+     @abstract     Obtain the system-wide SecIdentityRef associated with
+                   a specified domain.
+     @param        domain  Identifies the SecIdentityRef to be obtained, typically
+                           in the form "com.apple.subdomain...".
+     @param        idRef     On return, the system SecIdentityRef assicated with
+                             the specified domain. Caller must CFRelease this when
+                             finished with it.
+     @param        actualDomain (optional) The actual domain name of the
+                                the returned identity is returned here. This
+                                may be different from the requested domain.
+    @result        A result code.  See "Security Error Codes" (SecBase.h).
+     @discussion   If no system SecIdentityRef exists for the specified
+                   domain, a domain-specific alternate may be returned
+                   instead, typically (but not exclusively) the
+                   kSecIdentityDomainDefault SecIdentityRef.
  */
 OSStatus SecIdentityCopySystemIdentity(
-   CFStringRef domain,          
+   CFStringRef domain,
    SecIdentityRef * __nonnull CF_RETURNS_RETAINED idRef,
    CFStringRef * __nullable CF_RETURNS_RETAINED actualDomain) /* optional */
-	__OSX_AVAILABLE_STARTING(__MAC_10_5, __IPHONE_NA);
+     __OSX_AVAILABLE_STARTING(__MAC_10_5, __IPHONE_NA);
 
 /*!
-	@function	SecIdentitySetSystemIdentity
-	@abstract	Assign the supplied SecIdentityRef to the specified
-				domain.
-	@param		domain Identifies the domain to which the specified 
-				SecIdentityRef will be assigned.
-	@param		idRef (optional) The identity to be assigned to the specified 
-				domain. Pass NULL to delete a possible entry for the specified
-				domain; in this case, it is not an error if no identity
-				exists for the specified domain. 
-    @result		A result code.  See "Security Error Codes" (SecBase.h).
-	@discussion	The caller must be running as root.
+     @function     SecIdentitySetSystemIdentity
+     @abstract     Assign the supplied SecIdentityRef to the specified
+                   domain.
+     @param        domain Identifies the domain to which the specified
+                   SecIdentityRef will be assigned.
+     @param        idRef (optional) The identity to be assigned to the specified
+                   domain. Pass NULL to delete a possible entry for the specified
+                   domain; in this case, it is not an error if no identity
+                   exists for the specified domain.
+    @result        A result code.  See "Security Error Codes" (SecBase.h).
+     @discussion   The caller must be running as root.
 */
 OSStatus SecIdentitySetSystemIdentity(
-   CFStringRef domain,     
+   CFStringRef domain,
    SecIdentityRef __nullable idRef)
-	__OSX_AVAILABLE_STARTING(__MAC_10_5, __IPHONE_NA);
+     __OSX_AVAILABLE_STARTING(__MAC_10_5, __IPHONE_NA);
 
 /*
  * Defined system identity domains.
  */
 
 /*!
-	@const kSecIdentityDomainDefault The system-wide default identity.
+     @const kSecIdentityDomainDefault The system-wide default identity.
  */
 extern const CFStringRef kSecIdentityDomainDefault __OSX_AVAILABLE_STARTING(__MAC_10_5, __IPHONE_NA);
 
 /*!
-	@const kSecIdentityDomainKerberosKDC Kerberos KDC identity.
+     @const kSecIdentityDomainKerberosKDC Kerberos KDC identity.
 */
 extern const CFStringRef kSecIdentityDomainKerberosKDC __OSX_AVAILABLE_STARTING(__MAC_10_5, __IPHONE_NA);
 
+#endif // SEC_OS_OSX
+
 CF_IMPLICIT_BRIDGING_DISABLED
 CF_ASSUME_NONNULL_END
 
-#if defined(__cplusplus)
-}
-#endif
+__END_DECLS
 
 #endif /* !_SECURITY_SECIDENTITY_H_ */
diff -ruN /Applications/Xcode82.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/Security.framework/Headers/SecImportExport.h /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/Security.framework/Headers/SecImportExport.h
--- /Applications/Xcode82.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/Security.framework/Headers/SecImportExport.h	2016-05-03 18:21:23.000000000 -0400
+++ /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/Security.framework/Headers/SecImportExport.h	2017-01-14 00:45:10.000000000 -0500
@@ -1,15 +1,15 @@
 /*
- * Copyright (c) 2000-2011,2013-2014 Apple Inc. All Rights Reserved.
+ * Copyright (c) 2000-2011,2012-2014,2016 Apple Inc. All Rights Reserved.
  *
  * @APPLE_LICENSE_HEADER_START@
- * 
+ *
  * This file contains Original Code and/or Modifications of Original Code
  * as defined in and that are subject to the Apple Public Source License
  * Version 2.0 (the 'License'). You may not use this file except in
  * compliance with the License. Please obtain a copy of the License at
  * http://www.opensource.apple.com/apsl/ and read it before using this
  * file.
- * 
+ *
  * The Original Code and all software distributed under the License are
  * distributed on an 'AS IS' basis, WITHOUT WARRANTY OF ANY KIND, EITHER
  * EXPRESS OR IMPLIED, AND APPLE HEREBY DISCLAIMS ALL SUCH WARRANTIES,
@@ -17,84 +17,91 @@
  * FITNESS FOR A PARTICULAR PURPOSE, QUIET ENJOYMENT OR NON-INFRINGEMENT.
  * Please see the License for the specific language governing rights and
  * limitations under the License.
- * 
+ *
  * @APPLE_LICENSE_HEADER_END@
  */
 
 /*!
-	@header SecImportExport
-	contains import/export functionality for keys and certificates.
+     @header SecImportExport
+     contains import/export functionality for keys and certificates.
 */
-#ifndef	_SECURITY_SEC_IMPORT_EXPORT_H_
-#define _SECURITY_SEC_IMPORT_EXPORT_H_
+#ifndef _SECURITY_SECIMPORTEXPORT_H_
+#define _SECURITY_SECIMPORTEXPORT_H_
+
+#include <Security/SecBase.h>
+#include <CoreFoundation/CoreFoundation.h>
+#include <CoreFoundation/CFBase.h>
+#include <CoreFoundation/CFArray.h>
+#include <CoreFoundation/CFData.h>
+#include <CoreFoundation/CFDictionary.h>
 
+#if SEC_OS_OSX
 #include <Security/cssmtype.h>
 #include <Security/SecAccess.h>
 #include <Security/SecKeychain.h>
-#include <CoreFoundation/CoreFoundation.h>
 #include <stdint.h>
+#endif /* SEC_OS_OSX */
 
-#ifdef	__cplusplus
-extern "C" {
-#endif
+__BEGIN_DECLS
 
 CF_ASSUME_NONNULL_BEGIN
 CF_IMPLICIT_BRIDGING_ENABLED
 
+#if SEC_OS_OSX
 /*
  * Supported import/export Formats
  */
 typedef CF_ENUM(uint32_t, SecExternalFormat)
 {
-	/*
-	 * When importing: unknown format
-	 * When exporting: default format for item
-	 */
-	kSecFormatUnknown = 0,
-
-	/*
-	 * Public and Private Key formats.
-	 * Default for export is kSecFormatOpenSSL.
-	 */
-	kSecFormatOpenSSL,				/* a.k.a. X509 for public keys */
-	kSecFormatSSH,					/* OpenSSH v.1 */
-	kSecFormatBSAFE,
-
-	/* Symmetric Key Formats */
-	kSecFormatRawKey,				/* raw unformatted key bits; default */
-
-	/* Formats for wrapped symmetric and private keys */
-	kSecFormatWrappedPKCS8,
-	kSecFormatWrappedOpenSSL,		/* traditional openssl */
-	kSecFormatWrappedSSH,			/* OpenSSH v.1 */
-	kSecFormatWrappedLSH,
-
-	/* Formats for certificates */
-	kSecFormatX509Cert,				/* DER encoded; default */
-
-	/* Aggregate Types */
-	kSecFormatPEMSequence,			/* sequence of certs and/or keys, implies PEM
-									 *    armour. Default format for multiple items */
-	kSecFormatPKCS7,				/* sequence of certs */
-	kSecFormatPKCS12,				/* set of certs and private keys */
-	kSecFormatNetscapeCertSequence,	/* sequence of certs, form netscape-cert-sequence */
-
-	/* Added in Mac OS X 10.5 */
-	kSecFormatSSHv2					/* OpenSSH v.2. Note that OpenSSH v2 private keys
-									 * are in format kSecFormatOpenSSL or
-									 * kSecFormatWrappedOpenSSL. */
+     /*
+      * When importing: unknown format
+      * When exporting: default format for item
+      */
+     kSecFormatUnknown = 0,
+
+     /*
+      * Public and Private Key formats.
+      * Default for export is kSecFormatOpenSSL.
+      */
+     kSecFormatOpenSSL,                 /* a.k.a. X509 for public keys */
+     kSecFormatSSH,                     /* OpenSSH v.1 */
+     kSecFormatBSAFE,
+
+     /* Symmetric Key Formats */
+     kSecFormatRawKey,                  /* raw unformatted key bits; default */
+
+     /* Formats for wrapped symmetric and private keys */
+     kSecFormatWrappedPKCS8,
+     kSecFormatWrappedOpenSSL,          /* traditional openssl */
+     kSecFormatWrappedSSH,              /* OpenSSH v.1 */
+     kSecFormatWrappedLSH,
+
+     /* Formats for certificates */
+     kSecFormatX509Cert,                /* DER encoded; default */
+
+     /* Aggregate Types */
+     kSecFormatPEMSequence,             /* sequence of certs and/or keys, implies PEM
+                                         *    armour. Default format for multiple items */
+     kSecFormatPKCS7,                   /* sequence of certs */
+     kSecFormatPKCS12,                  /* set of certs and private keys */
+     kSecFormatNetscapeCertSequence,    /* sequence of certs, form netscape-cert-sequence */
+
+     /* Added in Mac OS X 10.5 */
+     kSecFormatSSHv2                    /* OpenSSH v.2. Note that OpenSSH v2 private keys
+                                         * are in format kSecFormatOpenSSL or
+                                         * kSecFormatWrappedOpenSSL. */
 };
 
 /*
  * Indication of basic item type when importing.
  */
 typedef CF_ENUM(uint32_t, SecExternalItemType) {
-	kSecItemTypeUnknown,			/* caller doesn't know what this is */
-	kSecItemTypePrivateKey,
-	kSecItemTypePublicKey,
-	kSecItemTypeSessionKey,
-	kSecItemTypeCertificate,
-	kSecItemTypeAggregate			/* PKCS7, PKCS12, kSecFormatPEMSequence, etc. */
+     kSecItemTypeUnknown,               /* caller doesn't know what this is */
+     kSecItemTypePrivateKey,
+     kSecItemTypePublicKey,
+     kSecItemTypeSessionKey,
+     kSecItemTypeCertificate,
+     kSecItemTypeAggregate               /* PKCS7, PKCS12, kSecFormatPEMSequence, etc. */
 };
 
 /*
@@ -102,7 +109,7 @@
  */
 typedef CF_OPTIONS(uint32_t, SecItemImportExportFlags)
 {
-	kSecItemPemArmour			= 0x00000001,   /* exported blob is PEM formatted */
+     kSecItemPemArmour               = 0x00000001,   /* exported blob is PEM formatted */
 };
 
 /*
@@ -110,84 +117,83 @@
  */
 typedef CF_OPTIONS(uint32_t, SecKeyImportExportFlags)
 {
-	/*
-	 * When true, prevents the importing of more than one private key
-	 * in a given SecKeychainItemImport().
-	 */
-	kSecKeyImportOnlyOne		= 0x00000001,
-
-	/*
-	 * When true, passphrase for import/export is obtained by user prompt
-	 * instead of by caller-supplied data (SecKeyImportExportParameters.passphrase).
-	 * This is the preferred method for obtaining a user-supplied passphrase
-	 * as it avoids having the cleartext passphrase appear in the app's
-	 * address space at any time.
-	 */
-	kSecKeySecurePassphrase		= 0x00000002,
-
-	/*
-	 * When true, imported private keys will have no Access Control List
-	 * (ACL) attached to them. In the absence of both this bit and the accessRef
-	 * field in SecKeyImportExportParameters (see below), imported private
-	 * keys are given a default ACL.
-	 */
-	kSecKeyNoAccessControl		= 0x00000004
+     /*
+      * When true, prevents the importing of more than one private key
+      * in a given SecKeychainItemImport().
+      */
+     kSecKeyImportOnlyOne          = 0x00000001,
+
+     /*
+      * When true, passphrase for import/export is obtained by user prompt
+      * instead of by caller-supplied data (SecKeyImportExportParameters.passphrase).
+      * This is the preferred method for obtaining a user-supplied passphrase
+      * as it avoids having the cleartext passphrase appear in the app's
+      * address space at any time.
+      */
+     kSecKeySecurePassphrase          = 0x00000002,
+
+     /*
+      * When true, imported private keys will have no Access Control List
+      * (ACL) attached to them. In the absence of both this bit and the accessRef
+      * field in SecKeyImportExportParameters (see below), imported private
+      * keys are given a default ACL.
+      */
+     kSecKeyNoAccessControl          = 0x00000004
 };
 
 /*
  * Version of a SecKeyImportExportParameters.
  */
-#define SEC_KEY_IMPORT_EXPORT_PARAMS_VERSION		0
+#define SEC_KEY_IMPORT_EXPORT_PARAMS_VERSION          0
 
 /*
  * Parameters specific to SecKeyRefs.
  */
 typedef struct
 {
-	/* for import and export */
-	uint32_t				version;		/* SEC_KEY_IMPORT_EXPORT_PARAMS_VERSION */
-	SecKeyImportExportFlags flags;			/* SecKeyImportExportFlags bits */
-	CFTypeRef				passphrase;		/* kSecFormatPKCS12, kSecFormatWrapped*
-											 *    formats only. Legal types are
-											 *    CFStringRef and CFDataRef. */
-	CFStringRef				alertTitle;		/* title of secure passphrase alert panel */
-	CFStringRef				alertPrompt;	/* prompt in secure passphrase alert panel */
-
-	/* for import only */
-	SecAccessRef __nullable accessRef;		/* specifies the initial ACL of imported
-											 *    key(s) */
-	CSSM_KEYUSE				keyUsage;		/* CSSM_KEYUSE_DECRYPT, CSSM_KEYUSE_SIGN,
-											 *    etc. */
-	CSSM_KEYATTR_FLAGS		keyAttributes;	/* CSSM_KEYATTR_PERMANENT, etc. */
+     /* for import and export */
+     uint32_t                    version;        /* SEC_KEY_IMPORT_EXPORT_PARAMS_VERSION */
+     SecKeyImportExportFlags flags;              /* SecKeyImportExportFlags bits */
+     CFTypeRef                    passphrase;    /* kSecFormatPKCS12, kSecFormatWrapped*
+                                                  *    formats only. Legal types are
+                                                  *    CFStringRef and CFDataRef. */
+     CFStringRef                    alertTitle;  /* title of secure passphrase alert panel */
+     CFStringRef                    alertPrompt; /* prompt in secure passphrase alert panel */
+
+     /* for import only */
+     SecAccessRef __nullable accessRef;          /* specifies the initial ACL of imported
+                                                  *    key(s) */
+     CSSM_KEYUSE                    keyUsage;    /* CSSM_KEYUSE_DECRYPT, CSSM_KEYUSE_SIGN,
+                                                  *    etc. */
+     CSSM_KEYATTR_FLAGS          keyAttributes;  /* CSSM_KEYATTR_PERMANENT, etc. */
 } SecKeyImportExportParameters;
 
 
 typedef struct
 {
-	/* for import and export */
-	uint32_t				version;		/* SEC_KEY_IMPORT_EXPORT_PARAMS_VERSION */
-	SecKeyImportExportFlags flags;			/* SecKeyImportExportFlags bits */
-	CFTypeRef				passphrase;		/* kSecFormatPKCS12, kSecFormatWrapped*
-											 *    formats only. Legal types are
-											 *    CFStringRef and CFDataRef. */
-	CFStringRef				alertTitle;		/* title of secure passphrase alert panel */
-	CFStringRef				alertPrompt;	/* prompt in secure passphrase alert panel */
-
-	/* for import only */
-	SecAccessRef __nullable	accessRef;		/* specifies the initial ACL of imported
-											 *    key(s) */
-	CFArrayRef __nullable   keyUsage;		/* An Array containing usage attributes from SecItem.h, e.g.
-											   kSecAttrCanEncrypt;, kSecAttrCanDecrypt, kSecAttrCanDerive, etc.
-											 */
-
-	CFArrayRef __nullable   keyAttributes;	/* An array containing zero or more key attributes
-											   for an imported key. Possible values (from SecItem.h):
-											   kSecAttrIsPermanent, kSecAttrIsSensitive, kSecAttrIsExtractable
-											   Pass NULL in this field to use default attributes:
-											   - kSecAttrIsPermanent if a keychain is specified
-											   - kSecAttrIsSensitive for private keys
-											   - kSecAttrIsExtractable by default
-											 */
+     /* for import and export */
+     uint32_t                    version;        /* SEC_KEY_IMPORT_EXPORT_PARAMS_VERSION */
+     SecKeyImportExportFlags flags;              /* SecKeyImportExportFlags bits */
+     CFTypeRef                    passphrase;    /* kSecFormatPKCS12, kSecFormatWrapped*
+                                                  *    formats only. Legal types are
+                                                  *    CFStringRef and CFDataRef. */
+     CFStringRef                    alertTitle;  /* title of secure passphrase alert panel */
+     CFStringRef                    alertPrompt; /* prompt in secure passphrase alert panel */
+
+     /* for import only */
+     SecAccessRef __nullable     accessRef;      /* specifies the initial ACL of imported
+                                                  *    key(s) */
+     CFArrayRef __nullable   keyUsage;           /* An Array containing usage attributes from SecItem.h, e.g.
+                                                  *     kSecAttrCanEncrypt;, kSecAttrCanDecrypt, kSecAttrCanDerive, etc.
+                                                  */
+     CFArrayRef __nullable   keyAttributes;      /* An array containing zero or more key attributes
+                                                  *    for an imported key. Possible values (from SecItem.h):
+                                                  *    kSecAttrIsPermanent, kSecAttrIsSensitive, kSecAttrIsExtractable
+                                                  *    Pass NULL in this field to use default attributes:
+                                                  *    - kSecAttrIsPermanent if a keychain is specified
+                                                  *    - kSecAttrIsSensitive for private keys
+                                                  *    - kSecAttrIsExtractable by default
+                                                  */
 } SecItemImportExportKeyParameters;
 
 /*
@@ -243,12 +249,12 @@
  * @discussion This API has been deprecated. Please us the SecItemExport API instead.
  */
 OSStatus SecKeychainItemExport(
-	CFTypeRef							keychainItemOrArray,
-	SecExternalFormat					outputFormat,
-	SecItemImportExportFlags			flags,                  /* kSecItemPemArmor, etc. */
-	const SecKeyImportExportParameters * __nullable keyParams,	/* optional */
-	CFDataRef * __nonnull CF_RETURNS_RETAINED exportedData)		/* external representation returned here */
-		DEPRECATED_IN_MAC_OS_X_VERSION_10_7_AND_LATER;
+     CFTypeRef                              keychainItemOrArray,
+     SecExternalFormat                      outputFormat,
+     SecItemImportExportFlags               flags,                  /* kSecItemPemArmor, etc. */
+     const SecKeyImportExportParameters * __nullable keyParams,     /* optional */
+     CFDataRef * __nonnull CF_RETURNS_RETAINED exportedData)        /* external representation returned here */
+          DEPRECATED_IN_MAC_OS_X_VERSION_10_7_AND_LATER;
 
 /*
  * SecItemExport()
@@ -303,12 +309,12 @@
  *
  */
 OSStatus SecItemExport(
-	CFTypeRef							secItemOrArray,
-	SecExternalFormat					outputFormat,
-	SecItemImportExportFlags			flags,                      /* kSecItemPemArmor, etc. */
-	const SecItemImportExportKeyParameters * __nullable keyParams,	/* optional */
-	CFDataRef * __nonnull CF_RETURNS_RETAINED exportedData)         /* external representation returned here */
-		__OSX_AVAILABLE_STARTING(__MAC_10_7, __IPHONE_NA);
+     CFTypeRef                              secItemOrArray,
+     SecExternalFormat                      outputFormat,
+     SecItemImportExportFlags               flags,                   /* kSecItemPemArmor, etc. */
+     const SecItemImportExportKeyParameters * __nullable keyParams,  /* optional */
+     CFDataRef * __nonnull CF_RETURNS_RETAINED exportedData)         /* external representation returned here */
+          __OSX_AVAILABLE_STARTING(__MAC_10_7, __IPHONE_NA);
 /*
  * SecKeychainItemImport()
  *
@@ -458,15 +464,15 @@
  * @discussion  This API has been deprecated.  Please use the SecItemImport API instead.
  */
 OSStatus SecKeychainItemImport(
-	CFDataRef							importedData,
-	CFStringRef	__nullable				fileNameOrExtension,	/* optional */
-	SecExternalFormat * __nullable      inputFormat,			/* optional, IN/OUT */
-	SecExternalItemType	* __nullable    itemType,				/* optional, IN/OUT */
-	SecItemImportExportFlags			flags,
-	const SecKeyImportExportParameters * __nullable keyParams,	/* optional */
-	SecKeychainRef __nullable			importKeychain,			/* optional */
-	CFArrayRef * __nullable CF_RETURNS_RETAINED outItems)       /* optional */
-		DEPRECATED_IN_MAC_OS_X_VERSION_10_7_AND_LATER;
+     CFDataRef                                   importedData,
+     CFStringRef     __nullable                    fileNameOrExtension, /* optional */
+     SecExternalFormat * __nullable      inputFormat,                   /* optional, IN/OUT */
+     SecExternalItemType     * __nullable    itemType,                  /* optional, IN/OUT */
+     SecItemImportExportFlags               flags,
+     const SecKeyImportExportParameters * __nullable keyParams,         /* optional */
+     SecKeychainRef __nullable               importKeychain,            /* optional */
+     CFArrayRef * __nullable CF_RETURNS_RETAINED outItems)              /* optional */
+          DEPRECATED_IN_MAC_OS_X_VERSION_10_7_AND_LATER;
 
 /*
  * SecItemImport()
@@ -625,59 +631,81 @@
  * The SecItemImportExportFlags argument is currently unused; caller should pass
  * in 0.
  */
-
 OSStatus SecItemImport(
-	CFDataRef							importedData,
-	CFStringRef __nullable				fileNameOrExtension,	/* optional */
-	SecExternalFormat * __nullable      inputFormat,			/* optional, IN/OUT */
-	SecExternalItemType	* __nullable    itemType,				/* optional, IN/OUT */
-	SecItemImportExportFlags			flags,
-	const SecItemImportExportKeyParameters * __nullable keyParams,	/* optional */
-	SecKeychainRef __nullable			importKeychain,			/* optional */
-	CFArrayRef * __nullable CF_RETURNS_RETAINED outItems)		/* optional */
-		__OSX_AVAILABLE_STARTING(__MAC_10_7, __IPHONE_NA);
+     CFDataRef                                   importedData,
+     CFStringRef __nullable                    fileNameOrExtension, /* optional */
+     SecExternalFormat * __nullable      inputFormat,               /* optional, IN/OUT */
+     SecExternalItemType     * __nullable    itemType,              /* optional, IN/OUT */
+     SecItemImportExportFlags               flags,
+     const SecItemImportExportKeyParameters * __nullable keyParams, /* optional */
+     SecKeychainRef __nullable               importKeychain,        /* optional */
+     CFArrayRef * __nullable CF_RETURNS_RETAINED outItems)          /* optional */
+          __OSX_AVAILABLE_STARTING(__MAC_10_7, __IPHONE_NA);
+#endif /* SEC_OS_OSX */
+
 /*!
     @enum Import/Export options
     @discussion Predefined key constants used when passing dictionary-based arguments to import/export functions.
     @constant kSecImportExportPassphrase Specifies a passphrase represented by a CFStringRef to be used when exporting to (or importing from) PKCS#12 format.
-	@constant kSecImportExportKeychain Specifies a keychain represented by a SecKeychainRef to be used as the target when importing from PKCS#12 format.
-	@constant kSecImportExportAccess Specifies an access represented by a SecAccessRef for the initial access (ACL) of a key imported from PKCS#12 format.
+     @constant kSecImportExportKeychain On OSX, specifies a keychain represented by a SecKeychainRef to be used as the target when importing from PKCS#12 format.
+     @constant kSecImportExportAccess On OSX, specifies an access represented by a SecAccessRef for the initial access (ACL) of a key imported from PKCS#12 format.
 */
-extern const CFStringRef kSecImportExportPassphrase;
-extern const CFStringRef kSecImportExportKeychain;
-extern const CFStringRef kSecImportExportAccess;
+extern const CFStringRef kSecImportExportPassphrase
+    __OSX_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_2_0);
+extern const CFStringRef kSecImportExportKeychain
+    __OSX_AVAILABLE_STARTING(__MAC_10_7, __IPHONE_NA);
+extern const CFStringRef kSecImportExportAccess
+    __OSX_AVAILABLE_STARTING(__MAC_10_7, __IPHONE_NA);
 
 /*!
     @enum Import/Export item description
-    @discussion Predefined key constants used by functions which return a CFArray with a CFDictionary per item.
-    @constant kSecImportItemLabel A CFStringRef representing the item label. This implementation specific identifier cannot be expected to have any format.
-    @constant kSecImportItemKeyID A CFDataRef representing the key id. Typically this is the SHA-1 digest of the public key.
-    @constant kSecImportItemIdentity A SecIdentityRef representing the identity.
-    @constant kSecImportItemTrust A SecTrustRef set up with all relevant certificates. Not guaranteed to succesfully evaluate.
-    @constant kSecImportItemCertChain A CFArrayRef holding all relevant certificates for this item's identity.
+    @discussion Predefined key constants used to pass back a CFArray with a
+        CFDictionary per item.
+
+    @constant kSecImportItemLabel a CFStringRef representing the item label.
+        This implementation specific identifier cannot be expected to have
+        any format.
+    @constant kSecImportItemKeyID a CFDataRef representing the key id.  Often
+        the SHA-1 digest of the public key.
+    @constant kSecImportItemIdentity a SecIdentityRef representing the identity.
+    @constant kSecImportItemTrust a SecTrustRef set up with all relevant
+        certificates.  Not guaranteed to succesfully evaluate.
+    @constant kSecImportItemCertChain a CFArrayRef holding all relevant
+        certificates for this item's identity
 */
-extern const CFStringRef kSecImportItemLabel;
-extern const CFStringRef kSecImportItemKeyID;
-extern const CFStringRef kSecImportItemTrust;
-extern const CFStringRef kSecImportItemCertChain;
-extern const CFStringRef kSecImportItemIdentity;
+extern const CFStringRef kSecImportItemLabel
+    __OSX_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_2_0);
+extern const CFStringRef kSecImportItemKeyID
+    __OSX_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_2_0);
+extern const CFStringRef kSecImportItemTrust
+    __OSX_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_2_0);
+extern const CFStringRef kSecImportItemCertChain
+    __OSX_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_2_0);
+extern const CFStringRef kSecImportItemIdentity
+    __OSX_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_2_0);
 
 /*!
-	@function SecPKCS12Import
-	@abstract Imports the contents of a PKCS12 formatted blob.
-    @param pkcs12_data The PKCS12 data to be imported.
-    @param options A dictionary containing import options. A kSecImportExportPassphrase entry is required at minimum. Only password-based PKCS12 blobs are currently supported.
-    @param items On return, an array containing a dictionary for every item extracted. Use kSecImportItem constants to access specific elements of these dictionaries. Your code must CFRelease the array when it is no longer needed.
-	@result errSecSuccess in case of success. errSecDecode means either the blob can't be read or it is malformed.
-		errSecAuthFailed means an incorrect password was supplied, or data in the container is damaged.
+     @function SecPKCS12Import
+     @abstract Imports the contents of a PKCS12 formatted blob.
+     @param pkcs12_data The PKCS#12 formatted data to be imported.
+     @param options A dictionary containing import options. A
+       kSecImportExportPassphrase entry is required at minimum. Only password-based
+       PKCS12 blobs are currently supported.
+     @param items On return, an array containing a dictionary for every item
+       extracted. Use kSecImportItem constants to access specific elements of
+       these dictionaries. Your code must CFRelease the array when it is no longer
+       needed.
+     @result errSecSuccess in case of success. errSecDecode means either the
+       blob can't be read or it is malformed. errSecAuthFailed means an
+       incorrect password was supplied, or data in the container is damaged.
 */
-OSStatus SecPKCS12Import(CFDataRef pkcs12_data, CFDictionaryRef options, CFArrayRef * __nonnull CF_RETURNS_RETAINED items);
+OSStatus SecPKCS12Import(CFDataRef pkcs12_data, CFDictionaryRef options, CFArrayRef * __nonnull CF_RETURNS_RETAINED items)
+     __OSX_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_2_0);
+
 
 CF_IMPLICIT_BRIDGING_DISABLED
 CF_ASSUME_NONNULL_END
 
-#ifdef	__cplusplus
-}
-#endif
+__END_DECLS
 
-#endif	/* _SECURITY_SEC_IMPORT_EXPORT_H_ */
+#endif /* !_SECURITY_SECIMPORTEXPORT_H_ */
diff -ruN /Applications/Xcode82.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/Security.framework/Headers/SecItem.h /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/Security.framework/Headers/SecItem.h
--- /Applications/Xcode82.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/Security.framework/Headers/SecItem.h	2016-10-09 19:29:38.000000000 -0400
+++ /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/Security.framework/Headers/SecItem.h	2017-01-14 00:45:15.000000000 -0500
@@ -2,14 +2,14 @@
  * Copyright (c) 2006-2014 Apple Inc. All Rights Reserved.
  *
  * @APPLE_LICENSE_HEADER_START@
- * 
+ *
  * This file contains Original Code and/or Modifications of Original Code
  * as defined in and that are subject to the Apple Public Source License
  * Version 2.0 (the 'License'). You may not use this file except in
  * compliance with the License. Please obtain a copy of the License at
  * http://www.opensource.apple.com/apsl/ and read it before using this
  * file.
- * 
+ *
  * The Original Code and all software distributed under the License are
  * distributed on an 'AS IS' basis, WITHOUT WARRANTY OF ANY KIND, EITHER
  * EXPRESS OR IMPLIED, AND APPLE HEREBY DISCLAIMS ALL SUCH WARRANTIES,
@@ -17,156 +17,164 @@
  * FITNESS FOR A PARTICULAR PURPOSE, QUIET ENJOYMENT OR NON-INFRINGEMENT.
  * Please see the License for the specific language governing rights and
  * limitations under the License.
- * 
+ *
  * @APPLE_LICENSE_HEADER_END@
  */
 
 /*!
- @header SecItem
- SecItem defines CoreFoundation-based constants and functions for
- access to Security items (certificates, keys, identities, and
- passwords.)
+    @header SecItem
+    SecItem defines CoreFoundation-based constants and functions for
+    access to Security items (certificates, keys, identities, and
+    passwords.)
 */
 
 #ifndef _SECURITY_SECITEM_H_
 #define _SECURITY_SECITEM_H_
 
+#include <Security/SecBase.h>
 #include <CoreFoundation/CFNumber.h>
 #include <CoreFoundation/CFArray.h>
 #include <CoreFoundation/CFDictionary.h>
 
-#if defined(__cplusplus)
-extern "C" {
-#endif
+__BEGIN_DECLS
 
 CF_ASSUME_NONNULL_BEGIN
 CF_IMPLICIT_BRIDGING_ENABLED
 
 /*!
-	 @enum Class Key Constant
-	 @discussion Predefined key constant used to get or set item class values in
-	 a dictionary. Its value is one of the constants defined in the Value
-	 Constants for kSecClass.
-	 @constant kSecClass Specifies a dictionary key whose value is the item's
-	 class code.  You use this key to get or set a value of type CFTypeRef
-	 that contains the item class code.
+    @enum Class Key Constant
+    @discussion Predefined key constant used to get or set item class values in
+        a dictionary. Its value is one of the constants defined in the Value
+        Constants for kSecClass.
+    @constant kSecClass Specifies a dictionary key whose value is the item's
+        class code.  You use this key to get or set a value of type CFTypeRef
+        that contains the item class code.
 */
 extern const CFStringRef kSecClass
-	__OSX_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_2_0);
+    __OSX_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_2_0);
 
 /*!
-	 @enum Class Value Constants
-	 @discussion Predefined item class constants used to get or set values in
-	 a dictionary. The kSecClass constant is the key and its value is one
-	 of the constants defined here. Note: on Mac OS X 10.6, only items
-	 of class kSecClassInternetPassword are supported.
-	 @constant kSecClassInternetPassword Specifies Internet password items.
-	 @constant kSecClassGenericPassword Specifies generic password items.
-	 @constant kSecClassCertificate Specifies certificate items.
-	 @constant kSecClassKey Specifies key items.
-	 @constant kSecClassIdentity Specifies identity items.
+    @enum Class Value Constants
+    @discussion Predefined item class constants used to get or set values in
+        a dictionary. The kSecClass constant is the key and its value is one
+        of the constants defined here. Note: on Mac OS X 10.6, only items
+        of class kSecClassInternetPassword are supported.
+    @constant kSecClassInternetPassword Specifies Internet password items.
+    @constant kSecClassGenericPassword Specifies generic password items.
+    @constant kSecClassCertificate Specifies certificate items.
+    @constant kSecClassKey Specifies key items.
+    @constant kSecClassIdentity Specifies identity items.
 */
 extern const CFStringRef kSecClassInternetPassword
-	__OSX_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_2_0);
+    __OSX_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_2_0);
 extern const CFStringRef kSecClassGenericPassword
-	__OSX_AVAILABLE_STARTING(__MAC_10_7, __IPHONE_2_0);
+    __OSX_AVAILABLE_STARTING(__MAC_10_7, __IPHONE_2_0);
 extern const CFStringRef kSecClassCertificate
-	__OSX_AVAILABLE_STARTING(__MAC_10_7, __IPHONE_2_0);
+    __OSX_AVAILABLE_STARTING(__MAC_10_7, __IPHONE_2_0);
 extern const CFStringRef kSecClassKey
-	__OSX_AVAILABLE_STARTING(__MAC_10_7, __IPHONE_2_0);
+    __OSX_AVAILABLE_STARTING(__MAC_10_7, __IPHONE_2_0);
 extern const CFStringRef kSecClassIdentity
-	__OSX_AVAILABLE_STARTING(__MAC_10_7, __IPHONE_2_0);
+    __OSX_AVAILABLE_STARTING(__MAC_10_7, __IPHONE_2_0);
 
 /*!
-	 @enum Attribute Key Constants
-	 @discussion Predefined item attribute keys used to get or set values in a
-	 dictionary. Not all attributes apply to each item class. The table
-	 below lists the currently defined attributes for each item class:
-
-	 kSecClassGenericPassword item attributes:
-	 kSecAttrAccess (OS X only)
-	 kSecAttrAccessControl
-	 kSecAttrAccessGroup (iOS; also OS X if kSecAttrSynchronizable specified)
-	 kSecAttrAccessible (iOS; also OS X if kSecAttrSynchronizable specified)
-	 kSecAttrCreationDate
-	 kSecAttrModificationDate
-	 kSecAttrDescription
-	 kSecAttrComment
-	 kSecAttrCreator
-	 kSecAttrType
-	 kSecAttrLabel
-	 kSecAttrIsInvisible
-	 kSecAttrIsNegative
-	 kSecAttrAccount
-	 kSecAttrService
-	 kSecAttrGeneric
-
-	 kSecClassInternetPassword item attributes:
-	 kSecAttrAccess (OS X only)
-	 kSecAttrAccessGroup (iOS; also OS X if kSecAttrSynchronizable specified)
-	 kSecAttrAccessible (iOS; also OS X if kSecAttrSynchronizable specified)
-	 kSecAttrCreationDate
-	 kSecAttrModificationDate
-	 kSecAttrDescription
-	 kSecAttrComment
-	 kSecAttrCreator
-	 kSecAttrType
-	 kSecAttrLabel
-	 kSecAttrIsInvisible
-	 kSecAttrIsNegative
-	 kSecAttrAccount
-	 kSecAttrSecurityDomain
-	 kSecAttrServer
-	 kSecAttrProtocol
-	 kSecAttrAuthenticationType
-	 kSecAttrPort
-	 kSecAttrPath
-
-	 kSecClassCertificate item attributes:
-	 kSecAttrCertificateType
-	 kSecAttrCertificateEncoding
-	 kSecAttrLabel
-	 kSecAttrSubject
-	 kSecAttrIssuer
-	 kSecAttrSerialNumber
-	 kSecAttrSubjectKeyID
-	 kSecAttrPublicKeyHash
-
-	 kSecClassKey item attributes:
-	 kSecAttrAccess (OS X only)
-	 kSecAttrAccessGroup (iOS only)
-	 kSecAttrAccessible (iOS only)
-	 kSecAttrKeyClass
-	 kSecAttrLabel
-	 kSecAttrApplicationLabel
-	 kSecAttrIsPermanent
-	 kSecAttrApplicationTag
-	 kSecAttrKeyType
-	 kSecAttrPRF
-	 kSecAttrSalt
-	 kSecAttrRounds
-	 kSecAttrKeySizeInBits
-	 kSecAttrEffectiveKeySize
-	 kSecAttrCanEncrypt
-	 kSecAttrCanDecrypt
-	 kSecAttrCanDerive
-	 kSecAttrCanSign
-	 kSecAttrCanVerify
-	 kSecAttrCanWrap
-	 kSecAttrCanUnwrap
-
-	 Note that the attributes kSecAttrCan* describe attributes of the
-	 key itself at relatively high level. Some of these attributes are
-	 mathematical -- for example, a DSA key cannot encrypt. Others are
-	 key-level policy issues -- for example, it is good cryptographic
-	 hygiene to use an RSA key either for encryption or signing but not
-	 both. Compare these to the certificate-level policy values in
-	 SecPolicy.h.
-
-	 kSecClassIdentity item attributes:
-	 Since an identity is the combination of a private key and a
-	 certificate, this class shares attributes of both kSecClassKey and
-	 kSecClassCertificate.
+    @enum Attribute Key Constants
+    @discussion Predefined item attribute keys used to get or set values in a
+        dictionary. Not all attributes apply to each item class. The table
+        below lists the currently defined attributes for each item class:
+
+    kSecClassGenericPassword item attributes:
+        kSecAttrAccess (OS X only)
+        kSecAttrAccessControl
+        kSecAttrAccessGroup (iOS; also OS X if kSecAttrSynchronizable specified)
+        kSecAttrAccessible (iOS; also OS X if kSecAttrSynchronizable specified)
+        kSecAttrCreationDate
+        kSecAttrModificationDate
+        kSecAttrDescription
+        kSecAttrComment
+        kSecAttrCreator
+        kSecAttrType
+        kSecAttrLabel
+        kSecAttrIsInvisible
+        kSecAttrIsNegative
+        kSecAttrAccount
+        kSecAttrService
+        kSecAttrGeneric
+        kSecAttrSynchronizable
+
+    kSecClassInternetPassword item attributes:
+        kSecAttrAccess (OS X only)
+        kSecAttrAccessControl
+        kSecAttrAccessGroup (iOS; also OS X if kSecAttrSynchronizable specified)
+        kSecAttrAccessible (iOS; also OS X if kSecAttrSynchronizable specified)
+        kSecAttrCreationDate
+        kSecAttrModificationDate
+        kSecAttrDescription
+        kSecAttrComment
+        kSecAttrCreator
+        kSecAttrType
+        kSecAttrLabel
+        kSecAttrIsInvisible
+        kSecAttrIsNegative
+        kSecAttrAccount
+        kSecAttrSecurityDomain
+        kSecAttrServer
+        kSecAttrProtocol
+        kSecAttrAuthenticationType
+        kSecAttrPort
+        kSecAttrPath
+        kSecAttrSynchronizable
+
+    kSecClassCertificate item attributes:
+        kSecAttrAccessible    (iOS only)
+        kSecAttrAccessControl (iOS only)
+        kSecAttrAccessGroup   (iOS only)
+        kSecAttrCertificateType
+        kSecAttrCertificateEncoding
+        kSecAttrLabel
+        kSecAttrSubject
+        kSecAttrIssuer
+        kSecAttrSerialNumber
+        kSecAttrSubjectKeyID
+        kSecAttrPublicKeyHash
+        kSecAttrSynchronizable
+
+    kSecClassKey item attributes:
+        kSecAttrAccess (OS X only)
+        kSecAttrAccessControl
+        kSecAttrAccessGroup (iOS; also OS X if kSecAttrSynchronizable specified)
+        kSecAttrAccessible (iOS; also OS X if kSecAttrSynchronizable specified)
+        kSecAttrKeyClass
+        kSecAttrLabel
+        kSecAttrApplicationLabel
+        kSecAttrIsPermanent
+        kSecAttrApplicationTag
+        kSecAttrKeyType
+        kSecAttrPRF    (iOS only)
+        kSecAttrSalt   (iOS only)
+        kSecAttrRounds (iOS only)
+        kSecAttrKeySizeInBits
+        kSecAttrEffectiveKeySize
+        kSecAttrCanEncrypt
+        kSecAttrCanDecrypt
+        kSecAttrCanDerive
+        kSecAttrCanSign
+        kSecAttrCanVerify
+        kSecAttrCanWrap
+        kSecAttrCanUnwrap
+        kSecAttrSynchronizable
+
+     Note that the attributes kSecAttrCan* describe attributes of the
+     key itself at relatively high level. Some of these attributes are
+     mathematical -- for example, a DSA key cannot encrypt. Others are
+     key-level policy issues -- for example, it is good cryptographic
+     hygiene to use an RSA key either for encryption or signing but not
+     both. Compare these to the certificate-level policy values in
+     SecPolicy.h.
+
+    kSecClassIdentity item attributes:
+        Since an identity is the combination of a private key and a
+        certificate, this class shares attributes of both kSecClassKey and
+        kSecClassCertificate.
 
      @constant kSecAttrAccessible Specifies a dictionary key whose value
      indicates when your application needs access to an item's data.  You
@@ -247,276 +255,299 @@
            The only search constant which may be used is kSecMatchLimit; other
            constants using the kSecMatch prefix are not supported at this time.
 
-     @constant kSecAttrSynchronizableAny Specifies that both synchronizable and
-     non-synchronizable results should be returned from this query. This may be
-     used as a value for the kSecAttrSynchronizable dictionary key in a call to
-     SecItemCopyMatching, SecItemUpdate, or SecItemDelete.
-
-	 @constant kSecAttrCreationDate (read-only) Specifies a dictionary key whose
-	 value is the item's creation date. You use this key to get a value
-	 of type CFDateRef that represents the date the item was created.
-	 @constant kSecAttrModificationDate (read-only) Specifies a dictionary key
-	 whose value is the item's modification date. You use this key to get
-	 a value of type CFDateRef that represents the last time the item was
-	 updated.
-	 @constant kSecAttrDescription Specifies a dictionary key whose value is
-	 the item's description attribute. You use this key to set or get a
-	 value of type CFStringRef that represents a user-visible string
-	 describing this particular kind of item (e.g., "disk image password").
-	 @constant kSecAttrComment Specifies a dictionary key whose value is the
-	 item's comment attribute. You use this key to set or get a value of
-	 type CFStringRef containing the user-editable comment for this item.
-	 @constant kSecAttrCreator Specifies a dictionary key whose value is the
-	 item's creator attribute. You use this key to set or get a value of
-	 type CFNumberRef that represents the item's creator. This number is
-	 the unsigned integer representation of a four-character code (e.g.,
-	 'aCrt').
-	 @constant kSecAttrType Specifies a dictionary key whose value is the item's
-	 type attribute. You use this key to set or get a value of type
-	 CFNumberRef that represents the item's type. This number is the
-	 unsigned integer representation of a four-character code (e.g.,
-	 'aTyp').
-	 @constant kSecAttrLabel Specifies a dictionary key whose value is the
-	 item's label attribute. You use this key to set or get a value of
-	 type CFStringRef containing the user-visible label for this item.
-	 @constant kSecAttrIsInvisible Specifies a dictionary key whose value is the
-	 item's invisible attribute. You use this key to set or get a value
-	 of type CFBooleanRef that indicates whether the item is invisible
-	 (i.e., should not be displayed.)
-	 @constant kSecAttrIsNegative Specifies a dictionary key whose value is the
-	 item's negative attribute. You use this key to set or get a value of
-	 type CFBooleanRef that indicates whether there is a valid password
-	 associated with this keychain item. This is useful if your application
-	 doesn't want a password for some particular service to be stored in
-	 the keychain, but prefers that it always be entered by the user.
-	 @constant kSecAttrAccount Specifies a dictionary key whose value is the
-	 item's account attribute. You use this key to set or get a CFStringRef
-	 that contains an account name. (Items of class
-	 kSecClassGenericPassword, kSecClassInternetPassword have this
-	 attribute.)
-	 @constant kSecAttrService Specifies a dictionary key whose value is the
-	 item's service attribute. You use this key to set or get a CFStringRef
-	 that represents the service associated with this item. (Items of class
-	 kSecClassGenericPassword have this attribute.)
-	 @constant kSecAttrGeneric Specifies a dictionary key whose value is the
-	 item's generic attribute. You use this key to set or get a value of
-	 CFDataRef that contains a user-defined attribute. (Items of class
-	 kSecClassGenericPassword have this attribute.)
-	 @constant kSecAttrSecurityDomain Specifies a dictionary key whose value
-	 is the item's security domain attribute. You use this key to set or
-	 get a CFStringRef value that represents the Internet security domain.
-	 (Items of class kSecClassInternetPassword have this attribute.)
-	 @constant kSecAttrServer Specifies a dictionary key whose value is the
-	 item's server attribute. You use this key to set or get a value of
-	 type CFStringRef that contains the server's domain name or IP address.
-	 (Items of class kSecClassInternetPassword have this attribute.)
-	 @constant kSecAttrProtocol Specifies a dictionary key whose value is the
-	 item's protocol attribute. You use this key to set or get a value of
-	 type CFNumberRef that denotes the protocol for this item (see the
-	 SecProtocolType enum in SecKeychainItem.h). (Items of class
-	 kSecClassInternetPassword have this attribute.)
-	 @constant kSecAttrAuthenticationType Specifies a dictionary key whose value
-	 is the item's authentication type attribute. You use this key to set
-	 or get a value of type CFNumberRef that denotes the authentication
-	 scheme for this item (see the kSecAttrAuthenticationType value
-	 constants below).
-	 @constant kSecAttrPort Specifies a dictionary key whose value is the item's
-	 port attribute. You use this key to set or get a CFNumberRef value
-	 that represents an Internet port number. (Items of class
-	 kSecClassInternetPassword have this attribute.)
-	 @constant kSecAttrPath Specifies a dictionary key whose value is the item's
-	 path attribute, typically this is the path component of the URL.  You use
-	 this key to set or get a CFStringRef value that represents a path. (Items
-	 of class kSecClassInternetPassword have this attribute.)
-	 @constant kSecAttrSubject (read-only) Specifies a dictionary key whose
-	 value is the item's subject. You use this key to get a value of type
-	 CFDataRef that contains the X.500 subject name of a certificate.
-	 (Items of class kSecClassCertificate have this attribute.)
-	 @constant kSecAttrIssuer (read-only) Specifies a dictionary key whose value
-	 is the item's issuer. You use this key to get a value of type
-	 CFDataRef that contains the X.500 issuer name of a certificate. (Items
-	 of class kSecClassCertificate have this attribute.)
-	 @constant kSecAttrSerialNumber (read-only) Specifies a dictionary key whose
-	 value is the item's serial number.  You use this key to get a value
-	 of type CFDataRef that contains the serial number data of a
-	 certificate. (Items of class kSecClassCertificate have this
-	 attribute.)
-	 @constant kSecAttrSubjectKeyID (read-only) Specifies a dictionary key whose
-	 value is the item's subject key ID. You use this key to get a value
-	 of type CFDataRef that contains the subject key ID of a certificate.
-	 (Items of class kSecClassCertificate have this attribute.)
-	 @constant kSecAttrPublicKeyHash (read-only) Specifies a dictionary key
-	 whose value is the item's public key hash. You use this key to get a
-	 value of type CFDataRef that contains the hash of a certificate's
-	 public key. (Items of class kSecClassCertificate have this attribute.)
-	 @constant kSecAttrCertificateType (read-only) Specifies a dictionary key
-	 whose value is the item's certificate type. You use this key to get
-	 a value of type CFNumberRef that denotes the certificate type (see the
-	 CSSM_CERT_TYPE enum in cssmtype.h). (Items of class
-	 kSecClassCertificate have this attribute.)
-	 @constant kSecAttrCertificateEncoding (read-only) Specifies a dictionary
-	 key whose value is the item's certificate encoding. You use this key
-	 to get a value of type CFNumberRef that denotes the certificate
-	 encoding (see the CSSM_CERT_ENCODING enum in cssmtype.h). (Items of
-	 class kSecClassCertificate have this attribute.)
-	 @constant kSecAttrKeyClass (read only) Specifies a dictionary key whose
-	 value is one of kSecAttrKeyClassPublic, kSecAttrKeyClassPrivate or
-	 kSecAttrKeyClassSymmetric.
-	 @constant kSecAttrApplicationLabel Specifies a dictionary key whose value
-	 is the key's application label attribute. This is different from the
-	 kSecAttrLabel (which is intended to be human-readable). This attribute
-	 is used to look up a key programmatically; in particular, for keys of
-	 class kSecAttrKeyClassPublic and kSecAttrKeyClassPrivate, the value of
-	 this attribute is the hash of the public key. This item is a type of CFDataRef.
-	 Legacy keys may contain a UUID in this field as a CFStringRef.
-	 @constant kSecAttrIsPermanent Specifies a dictionary key whose value is a
-	 CFBooleanRef indicating whether the key in question will be stored
-	 permanently.
-	 @constant kSecAttrIsSensitive Specifies a dictionary key whose value is a
-	 CFBooleanRef indicating that the key in question can only be exported
-	 in a wrapped (encrypted) format.
-	 @constant kSecAttrIsExtractable Specifies a dictionary key whose value is a
-	 CFBooleanRef indicating whether the key in question can be exported from
-	 its keychain container.
-	 @constant kSecAttrApplicationTag Specifies a dictionary key whose value is a
-	 CFDataRef containing private tag data.
-	 @constant kSecAttrKeyType Specifies a dictionary key whose value is a
-	 CFNumberRef indicating the algorithm associated with this key (see the
-	 CSSM_ALGORITHMS enum in cssmtype.h).
-	 @constant kSecAttrPRF Specifies a dictionary key whose value is the PRF
-	 (pseudo-random function) for this key (see "kSecAttrPRF Value Constants".)
-	 @constant kSecAttrSalt Specifies a dictionary key whose value is a
-	 CFData containing the salt to use for this key.
-	 @constant kSecAttrRounds Specifies a dictionary key whose value is the
-	 number of rounds for the pseudo-random function specified by kSecAttrPRF.
-	 @constant kSecAttrKeySizeInBits Specifies a dictionary key whose value
-	 is a CFNumberRef indicating the number of bits in this key.
-	 @constant kSecAttrEffectiveKeySize Specifies a dictionary key whose value
-	 is a CFNumberRef indicating the effective number of bits in this key.
-	 For example, a DES key has a kSecAttrKeySizeInBits of 64, but a
-	 kSecAttrEffectiveKeySize of 56 bits.
-	 @constant kSecAttrCanEncrypt Specifies a dictionary key whole value is a
-	 CFBooleanRef indicating whether the key in question can be used to
-	 encrypt data.
-	 @constant kSecAttrCanDecrypt Specifies a dictionary key whole value is a
-	 CFBooleanRef indicating whether the key in question can be used to
-	 decrypt data.
-	 @constant kSecAttrCanDerive Specifies a dictionary key whole value is a
-	 CFBooleanRef indicating whether the key in question can be used to
-	 derive another key.
-	 @constant kSecAttrCanSign Specifies a dictionary key whole value is a
-	 CFBooleanRef indicating whether the key in question can be used to
-	 create a digital signature.
-	 @constant kSecAttrCanVerify Specifies a dictionary key whole value is a
-	 CFBooleanRef indicating whether the key in question can be used to
-	 verify a digital signature.
-	 @constant kSecAttrCanWrap Specifies a dictionary key whole value is a
-	 CFBooleanRef indicating whether the key in question can be used to
-	 wrap another key.
-	 @constant kSecAttrCanUnwrap Specifies a dictionary key whole value is a
-	 CFBooleanRef indicating whether the key in question can be used to
-	 unwrap another key.
-*/
+    @constant kSecAttrSynchronizableAny Specifies that both synchronizable and
+        non-synchronizable results should be returned from this query. This may be
+        used as a value for the kSecAttrSynchronizable dictionary key in a call to
+        SecItemCopyMatching, SecItemUpdate, or SecItemDelete.
+
+    @constant kSecAttrCreationDate (read-only) Specifies a dictionary key whose
+        value is the item's creation date. You use this key to get a value
+        of type CFDateRef that represents the date the item was created.
+    @constant kSecAttrModificationDate (read-only) Specifies a dictionary key
+        whose value is the item's modification date. You use this key to get
+        a value of type CFDateRef that represents the last time the item was
+        updated.
+    @constant kSecAttrDescription Specifies a dictionary key whose value is
+        the item's description attribute. You use this key to set or get a
+        value of type CFStringRef that represents a user-visible string
+        describing this particular kind of item (e.g., "disk image password").
+    @constant kSecAttrComment Specifies a dictionary key whose value is the
+        item's comment attribute. You use this key to set or get a value of
+        type CFStringRef containing the user-editable comment for this item.
+    @constant kSecAttrCreator Specifies a dictionary key whose value is the
+        item's creator attribute. You use this key to set or get a value of
+        type CFNumberRef that represents the item's creator. This number is
+        the unsigned integer representation of a four-character code (e.g.,
+        'aCrt').
+    @constant kSecAttrType Specifies a dictionary key whose value is the item's
+        type attribute. You use this key to set or get a value of type
+        CFNumberRef that represents the item's type. This number is the
+        unsigned integer representation of a four-character code (e.g.,
+        'aTyp').
+    @constant kSecAttrLabel Specifies a dictionary key whose value is the
+        item's label attribute. You use this key to set or get a value of
+        type CFStringRef containing the user-visible label for this item.
+    @constant kSecAttrIsInvisible Specifies a dictionary key whose value is the
+        item's invisible attribute. You use this key to set or get a value
+        of type CFBooleanRef that indicates whether the item is invisible
+        (i.e., should not be displayed.)
+    @constant kSecAttrIsNegative Specifies a dictionary key whose value is the
+        item's negative attribute. You use this key to set or get a value of
+        type CFBooleanRef that indicates whether there is a valid password
+        associated with this keychain item. This is useful if your application
+        doesn't want a password for some particular service to be stored in
+        the keychain, but prefers that it always be entered by the user.
+    @constant kSecAttrAccount Specifies a dictionary key whose value is the
+        item's account attribute. You use this key to set or get a CFStringRef
+        that contains an account name. (Items of class
+        kSecClassGenericPassword, kSecClassInternetPassword have this
+        attribute.)
+    @constant kSecAttrService Specifies a dictionary key whose value is the
+        item's service attribute. You use this key to set or get a CFStringRef
+        that represents the service associated with this item. (Items of class
+        kSecClassGenericPassword have this attribute.)
+    @constant kSecAttrGeneric Specifies a dictionary key whose value is the
+        item's generic attribute. You use this key to set or get a value of
+        CFDataRef that contains a user-defined attribute. (Items of class
+        kSecClassGenericPassword have this attribute.)
+    @constant kSecAttrSecurityDomain Specifies a dictionary key whose value
+        is the item's security domain attribute. You use this key to set or
+        get a CFStringRef value that represents the Internet security domain.
+        (Items of class kSecClassInternetPassword have this attribute.)
+    @constant kSecAttrServer Specifies a dictionary key whose value is the
+        item's server attribute. You use this key to set or get a value of
+        type CFStringRef that contains the server's domain name or IP address.
+        (Items of class kSecClassInternetPassword have this attribute.)
+    @constant kSecAttrProtocol Specifies a dictionary key whose value is the
+        item's protocol attribute. You use this key to set or get a value of
+        type CFNumberRef that denotes the protocol for this item (see the
+        SecProtocolType enum in SecKeychainItem.h). (Items of class
+        kSecClassInternetPassword have this attribute.)
+    @constant kSecAttrAuthenticationType Specifies a dictionary key whose value
+        is the item's authentication type attribute. You use this key to set
+        or get a value of type CFNumberRef that denotes the authentication
+        scheme for this item (see the kSecAttrAuthenticationType value
+        constants below).
+    @constant kSecAttrPort Specifies a dictionary key whose value is the item's
+        port attribute. You use this key to set or get a CFNumberRef value
+        that represents an Internet port number. (Items of class
+        kSecClassInternetPassword have this attribute.)
+    @constant kSecAttrPath Specifies a dictionary key whose value is the item's
+        path attribute, typically this is the path component of the URL.  You use
+        this key to set or get a CFStringRef value that represents a path. (Items
+        of class kSecClassInternetPassword have this attribute.)
+    @constant kSecAttrSubject (read-only) Specifies a dictionary key whose
+        value is the item's subject. You use this key to get a value of type
+        CFDataRef that contains the X.500 subject name of a certificate.
+        (Items of class kSecClassCertificate have this attribute.)
+    @constant kSecAttrIssuer (read-only) Specifies a dictionary key whose value
+        is the item's issuer. You use this key to get a value of type
+        CFDataRef that contains the X.500 issuer name of a certificate. (Items
+        of class kSecClassCertificate have this attribute.)
+    @constant kSecAttrSerialNumber (read-only) Specifies a dictionary key whose
+        value is the item's serial number.  You use this key to get a value
+        of type CFDataRef that contains the serial number data of a
+        certificate. (Items of class kSecClassCertificate have this
+        attribute.)
+    @constant kSecAttrSubjectKeyID (read-only) Specifies a dictionary key whose
+        value is the item's subject key ID. You use this key to get a value
+        of type CFDataRef that contains the subject key ID of a certificate.
+        (Items of class kSecClassCertificate have this attribute.)
+    @constant kSecAttrPublicKeyHash (read-only) Specifies a dictionary key
+        whose value is the item's public key hash. You use this key to get a
+        value of type CFDataRef that contains the hash of a certificate's
+        public key. (Items of class kSecClassCertificate have this attribute.)
+    @constant kSecAttrCertificateType (read-only) Specifies a dictionary key
+        whose value is the item's certificate type. You use this key to get
+        a value of type CFNumberRef that denotes the certificate type
+        (On iOS, currently the value of this attribute must be equal to the
+        version of the X509 certificate.  So, 1 for v1, 2 for v2, and 3 for v3
+        certificates). (On OSX, see the CSSM_CERT_TYPE enum in cssmtype.h).
+        Only items of class kSecClassCertificate have this attribute.
+    @constant kSecAttrCertificateEncoding (read-only) Specifies a dictionary
+        key whose value is the item's certificate encoding. You use this key
+        to get a value of type CFNumberRef that denotes the certificate
+        encoding (On iOS, currently only the value 3 meaning
+        kSecAttrCertificateEncodingDER is supported). On OSX, see the
+        CSSM_CERT_ENCODING enum in cssmtype.h. Only items of class
+        kSecClassCertificate have this attribute.
+    @constant kSecAttrKeyClass (read only) Specifies a dictionary key whose
+        value is one of kSecAttrKeyClassPublic, kSecAttrKeyClassPrivate or
+        kSecAttrKeyClassSymmetric.
+    @constant kSecAttrApplicationLabel Specifies a dictionary key whose value
+        is the key's application label attribute. This is different from the
+        kSecAttrLabel (which is intended to be human-readable). This attribute
+        is used to look up a key programmatically; in particular, for keys of
+        class kSecAttrKeyClassPublic and kSecAttrKeyClassPrivate, the value of
+        this attribute is the hash of the public key. This item is a type of CFDataRef.
+        Legacy keys may contain a UUID in this field as a CFStringRef.
+    @constant kSecAttrIsPermanent Specifies a dictionary key whose value is a
+        CFBooleanRef indicating whether the key in question will be stored
+        permanently.
+     @constant kSecAttrIsSensitive Specifies a dictionary key whose value is a
+        CFBooleanRef indicating that the key in question can only be exported
+        in a wrapped (encrypted) format. OS X only.
+     @constant kSecAttrIsExtractable Specifies a dictionary key whose value is a
+        CFBooleanRef indicating whether the key in question can be exported from
+        its keychain container. OS X only.
+    @constant kSecAttrApplicationTag Specifies a dictionary key whose value is a
+        CFDataRef containing private tag data.
+    @constant kSecAttrKeyType Specifies a dictionary key whose value is a
+        CFNumberRef indicating the algorithm associated with this key
+        (On iOS, currently only the value 42 is supported, alternatively you can use
+        kSecAttrKeyTypeRSA). (On OSX, see the CSSM_ALGORITHMS enum in cssmtype.h).
+
+    @constant kSecAttrPRF Specifies a dictionary key whose value is the PRF
+        (pseudo-random function) for this key (see "kSecAttrPRF Value Constants".)
+        iOS only.
+    @constant kSecAttrSalt Specifies a dictionary key whose value is a
+        CFData containing the salt to use for this key. iOS only.
+    @constant kSecAttrRounds Specifies a dictionary key whose value is the
+        number of rounds for the pseudo-random function specified by kSecAttrPRF.
+        iOS only.
+    @constant kSecAttrKeySizeInBits Specifies a dictionary key whose value
+        is a CFNumberRef indicating the number of bits in this key.
+    @constant kSecAttrEffectiveKeySize Specifies a dictionary key whose value
+        is a CFNumberRef indicating the effective number of bits in this key.
+        For example, a DES key has a kSecAttrKeySizeInBits of 64, but a
+        kSecAttrEffectiveKeySize of 56 bits.
+    @constant kSecAttrCanEncrypt Specifies a dictionary key whole value is a
+        CFBooleanRef indicating whether the key in question can be used to
+        encrypt data.
+    @constant kSecAttrCanDecrypt Specifies a dictionary key whose value is a
+        CFBooleanRef indicating whether the key in question can be used to
+        decrypt data.
+    @constant kSecAttrCanDerive Specifies a dictionary key whole value is a
+        CFBooleanRef indicating whether the key in question can be used to
+        derive another key.
+    @constant kSecAttrCanSign Specifies a dictionary key whole value is a
+        CFBooleanRef indicating whether the key in question can be used to
+        create a digital signature.
+    @constant kSecAttrCanVerify Specifies a dictionary key whole value is a
+        CFBooleanRef indicating whether the key in question can be used to
+        verify a digital signature.
+    @constant kSecAttrCanWrap Specifies a dictionary key whole value is a
+        CFBooleanRef indicating whether the key in question can be used to
+        wrap another key.
+    @constant kSecAttrCanUnwrap Specifies a dictionary key whole value is a
+        CFBooleanRef indicating whether the key in question can be used to
+        unwrap another key.
+    @constant kSecAttrSyncViewHint Specifies a dictionary key whose value is
+        a CFStringRef. This value is part of the primary key of each item, and
+        can be used to help distiguish Sync Views when defining their
+        queries. iOS and sychronizable items only.
+    @constant kSecAttrTokenID Specifies a dictionary key whose presence
+        indicates that item is backed by external token. Value of this attribute
+        is CFStringRef uniquely identifying containing token. When this attribute
+        is not present, item is stored in internal keychain database.
+        Note that once item is created, this attribute cannot be changed - in other
+        words it is not possible to migrate existing items to, from or between tokens.
+        Currently the only available value for this attribute is
+        kSecAttrTokenIDSecureEnclave, which indicates that item (private key) is
+        backed by device's Secure Enclave. iOS only.
+ */
 extern const CFStringRef kSecAttrAccessible
     __OSX_AVAILABLE_STARTING(__MAC_10_9, __IPHONE_4_0);
 extern const CFStringRef kSecAttrAccess
-	__OSX_AVAILABLE_STARTING(__MAC_10_7, __IPHONE_NA);
+    __OSX_AVAILABLE_STARTING(__MAC_10_7, __IPHONE_NA);
 extern const CFStringRef kSecAttrAccessControl
     __OSX_AVAILABLE_STARTING(__MAC_10_10, __IPHONE_8_0);
 extern const CFStringRef kSecAttrAccessGroup
-	__OSX_AVAILABLE_STARTING(__MAC_10_9, __IPHONE_3_0);
+    __OSX_AVAILABLE_STARTING(__MAC_10_9, __IPHONE_3_0);
 extern const CFStringRef kSecAttrSynchronizable
-	__OSX_AVAILABLE_STARTING(__MAC_10_9, __IPHONE_7_0);
+    __OSX_AVAILABLE_STARTING(__MAC_10_9, __IPHONE_7_0);
 extern const CFStringRef kSecAttrSynchronizableAny
-	__OSX_AVAILABLE_STARTING(__MAC_10_9, __IPHONE_7_0);
+    __OSX_AVAILABLE_STARTING(__MAC_10_9, __IPHONE_7_0);
 extern const CFStringRef kSecAttrCreationDate
-	__OSX_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_2_0);
+    __OSX_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_2_0);
 extern const CFStringRef kSecAttrModificationDate
-	__OSX_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_2_0);
+    __OSX_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_2_0);
 extern const CFStringRef kSecAttrDescription
-	__OSX_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_2_0);
+    __OSX_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_2_0);
 extern const CFStringRef kSecAttrComment
-	__OSX_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_2_0);
+    __OSX_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_2_0);
 extern const CFStringRef kSecAttrCreator
-	__OSX_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_2_0);
+    __OSX_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_2_0);
 extern const CFStringRef kSecAttrType
-	__OSX_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_2_0);
+    __OSX_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_2_0);
 extern const CFStringRef kSecAttrLabel
-	__OSX_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_2_0);
+    __OSX_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_2_0);
 extern const CFStringRef kSecAttrIsInvisible
-	__OSX_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_2_0);
+    __OSX_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_2_0);
 extern const CFStringRef kSecAttrIsNegative
-	__OSX_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_2_0);
+    __OSX_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_2_0);
 extern const CFStringRef kSecAttrAccount
-	__OSX_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_2_0);
+    __OSX_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_2_0);
 extern const CFStringRef kSecAttrService
-	__OSX_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_2_0);
+    __OSX_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_2_0);
 extern const CFStringRef kSecAttrGeneric
-	__OSX_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_2_0);
+    __OSX_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_2_0);
 extern const CFStringRef kSecAttrSecurityDomain
-	__OSX_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_2_0);
+    __OSX_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_2_0);
 extern const CFStringRef kSecAttrServer
-	__OSX_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_2_0);
+    __OSX_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_2_0);
 extern const CFStringRef kSecAttrProtocol
-	__OSX_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_2_0);
+    __OSX_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_2_0);
 extern const CFStringRef kSecAttrAuthenticationType
-	__OSX_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_2_0);
+    __OSX_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_2_0);
 extern const CFStringRef kSecAttrPort
-	__OSX_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_2_0);
+    __OSX_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_2_0);
 extern const CFStringRef kSecAttrPath
-	__OSX_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_2_0);
+    __OSX_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_2_0);
 extern const CFStringRef kSecAttrSubject
-	__OSX_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_2_0);
+    __OSX_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_2_0);
 extern const CFStringRef kSecAttrIssuer
-	__OSX_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_2_0);
+    __OSX_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_2_0);
 extern const CFStringRef kSecAttrSerialNumber
-	__OSX_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_2_0);
+    __OSX_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_2_0);
 extern const CFStringRef kSecAttrSubjectKeyID
-	__OSX_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_2_0);
+    __OSX_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_2_0);
 extern const CFStringRef kSecAttrPublicKeyHash
-	__OSX_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_2_0);
+    __OSX_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_2_0);
 extern const CFStringRef kSecAttrCertificateType
-	__OSX_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_2_0);
+    __OSX_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_2_0);
 extern const CFStringRef kSecAttrCertificateEncoding
-	__OSX_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_2_0);
+    __OSX_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_2_0);
 extern const CFStringRef kSecAttrKeyClass
-	__OSX_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_2_0);
+    __OSX_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_2_0);
 extern const CFStringRef kSecAttrApplicationLabel
-	__OSX_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_2_0);
+    __OSX_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_2_0);
 extern const CFStringRef kSecAttrIsPermanent
-	__OSX_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_2_0);
+    __OSX_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_2_0);
 extern const CFStringRef kSecAttrIsSensitive
-	__OSX_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_2_0);
+    __OSX_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_2_0);
 extern const CFStringRef kSecAttrIsExtractable
-	__OSX_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_2_0);
+    __OSX_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_2_0);
 extern const CFStringRef kSecAttrApplicationTag
-	__OSX_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_2_0);
+    __OSX_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_2_0);
 extern const CFStringRef kSecAttrKeyType
-	__OSX_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_2_0);
+    __OSX_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_2_0);
 extern const CFStringRef kSecAttrPRF
-	__OSX_AVAILABLE_STARTING(__MAC_10_7, __IPHONE_NA);
+    __OSX_AVAILABLE_STARTING(__MAC_10_7, __IPHONE_NA);
 extern const CFStringRef kSecAttrSalt
-	__OSX_AVAILABLE_STARTING(__MAC_10_7, __IPHONE_NA);
+    __OSX_AVAILABLE_STARTING(__MAC_10_7, __IPHONE_NA);
 extern const CFStringRef kSecAttrRounds
-	__OSX_AVAILABLE_STARTING(__MAC_10_7, __IPHONE_NA);
+    __OSX_AVAILABLE_STARTING(__MAC_10_7, __IPHONE_NA);
 extern const CFStringRef kSecAttrKeySizeInBits
-	__OSX_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_2_0);
+    __OSX_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_2_0);
 extern const CFStringRef kSecAttrEffectiveKeySize
-	__OSX_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_2_0);
+    __OSX_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_2_0);
 extern const CFStringRef kSecAttrCanEncrypt
-	__OSX_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_2_0);
+    __OSX_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_2_0);
 extern const CFStringRef kSecAttrCanDecrypt
-	__OSX_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_2_0);
+    __OSX_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_2_0);
 extern const CFStringRef kSecAttrCanDerive
-	__OSX_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_2_0);
+    __OSX_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_2_0);
 extern const CFStringRef kSecAttrCanSign
-	__OSX_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_2_0);
+    __OSX_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_2_0);
 extern const CFStringRef kSecAttrCanVerify
-	__OSX_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_2_0);
+    __OSX_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_2_0);
 extern const CFStringRef kSecAttrCanWrap
-	__OSX_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_2_0);
+    __OSX_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_2_0);
 extern const CFStringRef kSecAttrCanUnwrap
-	__OSX_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_2_0);
+    __OSX_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_2_0);
+extern const CFStringRef kSecAttrSyncViewHint
+    __OSX_AVAILABLE_STARTING(__MAC_10_11, __IPHONE_9_0);
 extern const CFStringRef kSecAttrTokenID
     __OSX_AVAILABLE_STARTING(__MAC_10_12, __IPHONE_9_0);
 
@@ -542,7 +573,7 @@
         regardless of the lock state of the device.  This is not recommended
         for anything except system use. Items with this attribute will migrate
         to a new device when using encrypted backups.
- @constant kSecAttrAccessibleWhenPasscodeSetThisDeviceOnly Item data can
+    @constant kSecAttrAccessibleWhenPasscodeSetThisDeviceOnly Item data can
         only be accessed while the device is unlocked. This is recommended for
         items that only need to be accessible while the application is in the
         foreground and requires a passcode to be set on the device. Items with
@@ -584,413 +615,419 @@
     __OSX_AVAILABLE_STARTING(__MAC_10_9, __IPHONE_4_0);
 
 /*!
-	 @enum kSecAttrProtocol Value Constants
-	 @discussion Predefined item attribute constants used to get or set values
-	 in a dictionary. The kSecAttrProtocol constant is the key and its
-	 value is one of the constants defined here.
-	 @constant kSecAttrProtocolFTP
-	 @constant kSecAttrProtocolFTPAccount
-	 @constant kSecAttrProtocolHTTP
-	 @constant kSecAttrProtocolIRC
-	 @constant kSecAttrProtocolNNTP
-	 @constant kSecAttrProtocolPOP3
-	 @constant kSecAttrProtocolSMTP
-	 @constant kSecAttrProtocolSOCKS
-	 @constant kSecAttrProtocolIMAP
-	 @constant kSecAttrProtocolLDAP
-	 @constant kSecAttrProtocolAppleTalk
-	 @constant kSecAttrProtocolAFP
-	 @constant kSecAttrProtocolTelnet
-	 @constant kSecAttrProtocolSSH
-	 @constant kSecAttrProtocolFTPS
-	 @constant kSecAttrProtocolHTTPS
-	 @constant kSecAttrProtocolHTTPProxy
-	 @constant kSecAttrProtocolHTTPSProxy
-	 @constant kSecAttrProtocolFTPProxy
-	 @constant kSecAttrProtocolSMB
-	 @constant kSecAttrProtocolRTSP
-	 @constant kSecAttrProtocolRTSPProxy
-	 @constant kSecAttrProtocolDAAP
-	 @constant kSecAttrProtocolEPPC
-	 @constant kSecAttrProtocolIPP
-	 @constant kSecAttrProtocolNNTPS
-	 @constant kSecAttrProtocolLDAPS
-	 @constant kSecAttrProtocolTelnetS
-	 @constant kSecAttrProtocolIMAPS
-	 @constant kSecAttrProtocolIRCS
-	 @constant kSecAttrProtocolPOP3S
+    @enum kSecAttrProtocol Value Constants
+    @discussion Predefined item attribute constants used to get or set values
+        in a dictionary. The kSecAttrProtocol constant is the key and its
+        value is one of the constants defined here.
+    @constant kSecAttrProtocolFTP.
+    @constant kSecAttrProtocolFTPAccount.
+    @constant kSecAttrProtocolHTTP.
+    @constant kSecAttrProtocolIRC.
+    @constant kSecAttrProtocolNNTP.
+    @constant kSecAttrProtocolPOP3.
+    @constant kSecAttrProtocolSMTP.
+    @constant kSecAttrProtocolSOCKS.
+    @constant kSecAttrProtocolIMAP.
+    @constant kSecAttrProtocolLDAP.
+    @constant kSecAttrProtocolAppleTalk.
+    @constant kSecAttrProtocolAFP.
+    @constant kSecAttrProtocolTelnet.
+    @constant kSecAttrProtocolSSH.
+    @constant kSecAttrProtocolFTPS.
+    @constant kSecAttrProtocolHTTPS.
+    @constant kSecAttrProtocolHTTPProxy.
+    @constant kSecAttrProtocolHTTPSProxy.
+    @constant kSecAttrProtocolFTPProxy.
+    @constant kSecAttrProtocolSMB.
+    @constant kSecAttrProtocolRTSP.
+    @constant kSecAttrProtocolRTSPProxy.
+    @constant kSecAttrProtocolDAAP.
+    @constant kSecAttrProtocolEPPC.
+    @constant kSecAttrProtocolIPP.
+    @constant kSecAttrProtocolNNTPS.
+    @constant kSecAttrProtocolLDAPS.
+    @constant kSecAttrProtocolTelnetS.
+    @constant kSecAttrProtocolIMAPS.
+    @constant kSecAttrProtocolIRCS.
+    @constant kSecAttrProtocolPOP3S.
 */
 extern const CFStringRef kSecAttrProtocolFTP
-	__OSX_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_2_0);
+    __OSX_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_2_0);
 extern const CFStringRef kSecAttrProtocolFTPAccount
-	__OSX_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_2_0);
+    __OSX_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_2_0);
 extern const CFStringRef kSecAttrProtocolHTTP
-	__OSX_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_2_0);
+    __OSX_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_2_0);
 extern const CFStringRef kSecAttrProtocolIRC
-	__OSX_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_2_0);
+    __OSX_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_2_0);
 extern const CFStringRef kSecAttrProtocolNNTP
-	__OSX_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_2_0);
+    __OSX_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_2_0);
 extern const CFStringRef kSecAttrProtocolPOP3
-	__OSX_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_2_0);
+    __OSX_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_2_0);
 extern const CFStringRef kSecAttrProtocolSMTP
-	__OSX_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_2_0);
+    __OSX_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_2_0);
 extern const CFStringRef kSecAttrProtocolSOCKS
-	__OSX_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_2_0);
+    __OSX_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_2_0);
 extern const CFStringRef kSecAttrProtocolIMAP
-	__OSX_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_2_0);
+    __OSX_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_2_0);
 extern const CFStringRef kSecAttrProtocolLDAP
-	__OSX_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_2_0);
+    __OSX_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_2_0);
 extern const CFStringRef kSecAttrProtocolAppleTalk
-	__OSX_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_2_0);
+    __OSX_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_2_0);
 extern const CFStringRef kSecAttrProtocolAFP
-	__OSX_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_2_0);
+    __OSX_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_2_0);
 extern const CFStringRef kSecAttrProtocolTelnet
-	__OSX_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_2_0);
+    __OSX_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_2_0);
 extern const CFStringRef kSecAttrProtocolSSH
-	__OSX_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_2_0);
+    __OSX_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_2_0);
 extern const CFStringRef kSecAttrProtocolFTPS
-	__OSX_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_2_0);
+    __OSX_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_2_0);
 extern const CFStringRef kSecAttrProtocolHTTPS
-	__OSX_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_2_0);
+    __OSX_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_2_0);
 extern const CFStringRef kSecAttrProtocolHTTPProxy
-	__OSX_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_2_0);
+    __OSX_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_2_0);
 extern const CFStringRef kSecAttrProtocolHTTPSProxy
-	__OSX_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_2_0);
+    __OSX_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_2_0);
 extern const CFStringRef kSecAttrProtocolFTPProxy
-	__OSX_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_2_0);
+    __OSX_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_2_0);
 extern const CFStringRef kSecAttrProtocolSMB
-	__OSX_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_2_0);
+    __OSX_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_2_0);
 extern const CFStringRef kSecAttrProtocolRTSP
-	__OSX_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_2_0);
+    __OSX_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_2_0);
 extern const CFStringRef kSecAttrProtocolRTSPProxy
-	__OSX_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_2_0);
+    __OSX_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_2_0);
 extern const CFStringRef kSecAttrProtocolDAAP
-	__OSX_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_2_0);
+    __OSX_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_2_0);
 extern const CFStringRef kSecAttrProtocolEPPC
-	__OSX_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_2_0);
+    __OSX_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_2_0);
 extern const CFStringRef kSecAttrProtocolIPP
-	__OSX_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_2_0);
+    __OSX_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_2_0);
 extern const CFStringRef kSecAttrProtocolNNTPS
-	__OSX_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_2_0);
+    __OSX_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_2_0);
 extern const CFStringRef kSecAttrProtocolLDAPS
-	__OSX_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_2_0);
+    __OSX_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_2_0);
 extern const CFStringRef kSecAttrProtocolTelnetS
-	__OSX_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_2_0);
+    __OSX_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_2_0);
 extern const CFStringRef kSecAttrProtocolIMAPS
-	__OSX_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_2_0);
+    __OSX_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_2_0);
 extern const CFStringRef kSecAttrProtocolIRCS
-	__OSX_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_2_0);
+    __OSX_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_2_0);
 extern const CFStringRef kSecAttrProtocolPOP3S
-	__OSX_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_2_0);
+    __OSX_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_2_0);
 
 /*!
-	 @enum kSecAttrAuthenticationType Value Constants
-	 @discussion Predefined item attribute constants used to get or set values
-	 in a dictionary. The kSecAttrAuthenticationType constant is the key
-	 and its value is one of the constants defined here.
-	 @constant kSecAttrAuthenticationTypeNTLM
-	 @constant kSecAttrAuthenticationTypeMSN
-	 @constant kSecAttrAuthenticationTypeDPA
-	 @constant kSecAttrAuthenticationTypeRPA
-	 @constant kSecAttrAuthenticationTypeHTTPBasic
-	 @constant kSecAttrAuthenticationTypeHTTPDigest
-	 @constant kSecAttrAuthenticationTypeHTMLForm
-	 @constant kSecAttrAuthenticationTypeDefault
+    @enum kSecAttrAuthenticationType Value Constants
+    @discussion Predefined item attribute constants used to get or set values
+         in a dictionary. The kSecAttrAuthenticationType constant is the key
+         and its value is one of the constants defined here.
+    @constant kSecAttrAuthenticationTypeNTLM.
+    @constant kSecAttrAuthenticationTypeMSN.
+    @constant kSecAttrAuthenticationTypeDPA.
+    @constant kSecAttrAuthenticationTypeRPA.
+    @constant kSecAttrAuthenticationTypeHTTPBasic.
+    @constant kSecAttrAuthenticationTypeHTTPDigest.
+    @constant kSecAttrAuthenticationTypeHTMLForm.
+    @constant kSecAttrAuthenticationTypeDefault.
 */
 extern const CFStringRef kSecAttrAuthenticationTypeNTLM
-	__OSX_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_2_0);
+    __OSX_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_2_0);
 extern const CFStringRef kSecAttrAuthenticationTypeMSN
-	__OSX_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_2_0);
+    __OSX_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_2_0);
 extern const CFStringRef kSecAttrAuthenticationTypeDPA
-	__OSX_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_2_0);
+    __OSX_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_2_0);
 extern const CFStringRef kSecAttrAuthenticationTypeRPA
-	__OSX_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_2_0);
+    __OSX_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_2_0);
 extern const CFStringRef kSecAttrAuthenticationTypeHTTPBasic
-	__OSX_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_2_0);
+    __OSX_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_2_0);
 extern const CFStringRef kSecAttrAuthenticationTypeHTTPDigest
-	__OSX_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_2_0);
+    __OSX_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_2_0);
 extern const CFStringRef kSecAttrAuthenticationTypeHTMLForm
-	__OSX_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_2_0);
+    __OSX_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_2_0);
 extern const CFStringRef kSecAttrAuthenticationTypeDefault
-	__OSX_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_2_0);
+    __OSX_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_2_0);
 
 /*!
-	 @enum kSecAttrKeyClass Value Constants
-	 @discussion Predefined item attribute constants used to get or set values
-	 in a dictionary. The kSecAttrKeyClass constant is the key
-	 and its value is one of the constants defined here.
-	 @constant kSecAttrKeyClassPublic
-	 @constant kSecAttrKeyClassPrivate
-	 @constant kSecAttrKeyClassSymmetric
+    @enum kSecAttrKeyClass Value Constants
+    @discussion Predefined item attribute constants used to get or set values
+        in a dictionary. The kSecAttrKeyClass constant is the key
+        and its value is one of the constants defined here.
+    @constant kSecAttrKeyClassPublic.
+    @constant kSecAttrKeyClassPrivate.
+    @constant kSecAttrKeyClassSymmetric.
 */
 extern const CFStringRef kSecAttrKeyClassPublic
-	__OSX_AVAILABLE_STARTING(__MAC_10_7, __IPHONE_2_0);
+    __OSX_AVAILABLE_STARTING(__MAC_10_7, __IPHONE_2_0);
 extern const CFStringRef kSecAttrKeyClassPrivate
-	__OSX_AVAILABLE_STARTING(__MAC_10_7, __IPHONE_2_0);
+    __OSX_AVAILABLE_STARTING(__MAC_10_7, __IPHONE_2_0);
 extern const CFStringRef kSecAttrKeyClassSymmetric
-	__OSX_AVAILABLE_STARTING(__MAC_10_7, __IPHONE_2_0);
+    __OSX_AVAILABLE_STARTING(__MAC_10_7, __IPHONE_2_0);
 
 /*!
-	 @enum kSecAttrKeyType Value Constants
-	 @discussion Predefined item attribute constants used to get or set values
-	 in a dictionary. The kSecAttrKeyType constant is the key
-	 and its value is one of the constants defined here.
-	 @constant kSecAttrKeyTypeRSA
-	 @constant kSecAttrKeyTypeDSA
-	 @constant kSecAttrKeyTypeAES
-	 @constant kSecAttrKeyType3DES
-	 @constant kSecAttrKeyTypeRC4
-	 @constant kSecAttrKeyTypeRC2
-	 @constant kSecAttrKeyTypeCAST
-     @constant kSecAttrKeyTypeECDSA (deprecated; use kSecAttrKeyTypeEC instead.)
-     @constant kSecAttrKeyTypeEC
-     @constant kSecAttrKeyTypeECSECPrimeRandom
+    @enum kSecAttrKeyType Value Constants
+    @discussion Predefined item attribute constants used to get or set values
+        in a dictionary. The kSecAttrKeyType constant is the key
+        and its value is one of the constants defined here.
+    @constant kSecAttrKeyTypeECSECPrimeRandom.
+    @constant kSecAttrKeyTypeEC This is the legacy name for kSecAttrKeyTypeECSECPrimeRandom, new applications should not use it.
+    @constant kSecAttrKeyTypeDSA (OSX only)
+    @constant kSecAttrKeyTypeAES (OSX only)
+    @constant kSecAttrKeyType3DES (OSX only)
+    @constant kSecAttrKeyTypeRC4 (OSX only)
+    @constant kSecAttrKeyTypeRC2 (OSX only)
+    @constant kSecAttrKeyTypeCAST (OSX only)
+    @constant kSecAttrKeyTypeECDSA (deprecated; use kSecAttrKeyTypeEC instead.) (OSX only)
 */
 extern const CFStringRef kSecAttrKeyTypeRSA
-	__OSX_AVAILABLE_STARTING(__MAC_10_7, __IPHONE_2_0);
+    __OSX_AVAILABLE_STARTING(__MAC_10_7, __IPHONE_2_0);
 extern const CFStringRef kSecAttrKeyTypeDSA
-	__OSX_AVAILABLE_STARTING(__MAC_10_7, __IPHONE_NA);
+    __OSX_AVAILABLE_STARTING(__MAC_10_7, __IPHONE_NA);
 extern const CFStringRef kSecAttrKeyTypeAES
-	__OSX_AVAILABLE_STARTING(__MAC_10_7, __IPHONE_NA);
+    __OSX_AVAILABLE_STARTING(__MAC_10_7, __IPHONE_NA);
 extern const CFStringRef kSecAttrKeyTypeDES
-	__OSX_AVAILABLE_STARTING(__MAC_10_7, __IPHONE_NA);
+    __OSX_AVAILABLE_STARTING(__MAC_10_7, __IPHONE_NA);
 extern const CFStringRef kSecAttrKeyType3DES
-	__OSX_AVAILABLE_STARTING(__MAC_10_7, __IPHONE_NA);
+    __OSX_AVAILABLE_STARTING(__MAC_10_7, __IPHONE_NA);
 extern const CFStringRef kSecAttrKeyTypeRC4
-	__OSX_AVAILABLE_STARTING(__MAC_10_7, __IPHONE_NA);
+    __OSX_AVAILABLE_STARTING(__MAC_10_7, __IPHONE_NA);
 extern const CFStringRef kSecAttrKeyTypeRC2
-	__OSX_AVAILABLE_STARTING(__MAC_10_7, __IPHONE_NA);
+    __OSX_AVAILABLE_STARTING(__MAC_10_7, __IPHONE_NA);
 extern const CFStringRef kSecAttrKeyTypeCAST
-	__OSX_AVAILABLE_STARTING(__MAC_10_7, __IPHONE_NA);
+    __OSX_AVAILABLE_STARTING(__MAC_10_7, __IPHONE_NA);
 extern const CFStringRef kSecAttrKeyTypeECDSA
-	__OSX_AVAILABLE_STARTING(__MAC_10_7, __IPHONE_NA);
+    __OSX_AVAILABLE_STARTING(__MAC_10_7, __IPHONE_NA);
 extern const CFStringRef kSecAttrKeyTypeEC
-	__OSX_AVAILABLE_STARTING(__MAC_10_9, __IPHONE_4_0);
-extern const CFStringRef kSecAttrKeyTypeECSECPrimeRandom
     __OSX_AVAILABLE_STARTING(__MAC_10_9, __IPHONE_4_0);
+extern const CFStringRef kSecAttrKeyTypeECSECPrimeRandom
+    __OSX_AVAILABLE_STARTING(__MAC_10_12, __IPHONE_10_0);
 
-/*!
-	 @enum kSecAttrPRF Value Constants
-	 @discussion Predefined item attribute constants used to specify the PRF
-     to use with SecKeyDeriveFromPassword.
-	 @constant kSecAttrPRFHmacAlgSHA1
+/*
+     @enum kSecAttrPRF Value Constants
+     @discussion Predefined item attribute constants used to specify the PRF
+     to use with SecKeyDeriveFromPassword. OS X only.
+     @constant kSecAttrPRFHmacAlgSHA1
      @constant kSecAttrPRFHmacAlgSHA224
      @constant kSecAttrPRFHmacAlgSHA256
      @constant kSecAttrPRFHmacAlgSHA384
      @constant kSecAttrPRFHmacAlgSHA512
 */
 extern const CFStringRef kSecAttrPRFHmacAlgSHA1
-	__OSX_AVAILABLE_STARTING(__MAC_10_7, __IPHONE_NA);
+    __OSX_AVAILABLE_STARTING(__MAC_10_7, __IPHONE_NA);
 extern const CFStringRef kSecAttrPRFHmacAlgSHA224
-	__OSX_AVAILABLE_STARTING(__MAC_10_7, __IPHONE_NA);
+    __OSX_AVAILABLE_STARTING(__MAC_10_7, __IPHONE_NA);
 extern const CFStringRef kSecAttrPRFHmacAlgSHA256
-	__OSX_AVAILABLE_STARTING(__MAC_10_7, __IPHONE_NA);
+    __OSX_AVAILABLE_STARTING(__MAC_10_7, __IPHONE_NA);
 extern const CFStringRef kSecAttrPRFHmacAlgSHA384
-	__OSX_AVAILABLE_STARTING(__MAC_10_7, __IPHONE_NA);
+    __OSX_AVAILABLE_STARTING(__MAC_10_7, __IPHONE_NA);
 extern const CFStringRef kSecAttrPRFHmacAlgSHA512
-  	__OSX_AVAILABLE_STARTING(__MAC_10_7, __IPHONE_NA);
+      __OSX_AVAILABLE_STARTING(__MAC_10_7, __IPHONE_NA);
+
 
 /*!
-	 @enum Search Constants
-	 @discussion Predefined search constants used to set values in a query
-	 dictionary. You can specify a combination of search attributes and
-	 item attributes when looking for matching items with the
-	 SecItemCopyMatching function.
-	 @constant kSecMatchPolicy Specifies a dictionary key whose value is a
-	 SecPolicyRef. If provided, returned certificates or identities must
-	 verify with this policy.
-	 @constant kSecMatchItemList Specifies a dictionary key whose value is a
-	 CFArray of SecKeychainItemRef items. If provided, returned items will be
-	 limited to the subset which are contained in this list.
-	 @constant kSecMatchSearchList Specifies a dictionary key whose value is a
-	 CFArray of SecKeychainRef items. If provided, the search will be limited
-	 to the keychains contained in this list.
-	 @constant kSecMatchIssuers Specifies a dictionary key whose value is a
-	 CFArray of X.500 names (of type CFDataRef). If provided, returned
-	 certificates or identities will be limited to those whose
-	 certificate chain contains one of the issuers provided in this list.
-	 @constant kSecMatchEmailAddressIfPresent Specifies a dictionary key whose
-	 value is a CFStringRef containing an RFC822 email address. If
-	 provided, returned certificates or identities will be limited to those
-	 that contain the address, or do not contain any email address.
-	 @constant kSecMatchSubjectContains Specifies a dictionary key whose value
-	 is a CFStringRef. If provided, returned certificates or identities
-	 will be limited to those containing this string in the subject.
-	 @constant kSecMatchSubjectStartsWith Specifies a dictionary key whose value
-	 is a CFStringRef. If provided, returned certificates or identities
-	 will be limited to those with subject names that start with this string.
-	 @constant kSecMatchSubjectEndsWith Specifies a dictionary key whose value
-	 is a CFStringRef. If provided, returned certificates or identities
-	 will be limited to those with subject names that end with this string.
-	 @constant kSecMatchSubjectWholeString Specifies a dictionary key whose
-	 value is a CFStringRef. If provided, returned certificates or identities
-	 will be limited to those matching this string exactly in the subject.
-	 @constant kSecMatchCaseInsensitive Specifies a dictionary key whose value
-	 is a CFBooleanRef. If this value is kCFBooleanFalse, or is not
-	 provided, then case-sensitive string matching is performed.
-	 @constant kSecMatchDiacriticInsensitive Specifies a dictionary key whose
-	 value is a CFBooleanRef. If this value is kCFBooleanFalse, or is not
-	 provided, then diacritic-sensitive string matching is performed.
-	 @constant kSecMatchWidthInsensitive Specifies a dictionary key whose
-	 value is a CFBooleanRef. If this value is kCFBooleanFalse, or is not
-	 provided, then string matching is width-sensitive (e.g. 'a' != 0xFF41).
-	 @constant kSecMatchTrustedOnly Specifies a dictionary key whose value is
-	 a CFBooleanRef. If provided with a value of kCFBooleanTrue, only
-	 certificates which can be verified back to a trusted anchor will be
-	 returned. If this value is kCFBooleanFalse, or is not provided, then
-	 both trusted and untrusted certificates may be returned.
-	 @constant kSecMatchValidOnDate Specifies a dictionary key whose value is
-	 of type CFDateRef. If provided, returned keys, certificates or
-	 identities will be limited to those which are valid for the given date.
-	 Pass a value of kCFNull to indicate the current date.
-	 @constant kSecMatchLimit Specifies a dictionary key whose value is a
-	 CFNumberRef. If provided, this value specifies the maximum number of
-	 results to return. If not provided, results are limited to the first
-	 item found. Predefined values are provided for a single item
-	 (kSecMatchLimitOne) and all matching items (kSecMatchLimitAll).
-	 @constant kSecMatchLimitOne Specifies that results are limited to the first
-	 item found; used as a value for the kSecMatchLimit dictionary key.
-	 @constant kSecMatchLimitAll Specifies that an unlimited number of results
-	 may be returned; used as a value for the kSecMatchLimit dictionary
-	 key.
+    @enum Search Constants
+    @discussion Predefined search constants used to set values in a query
+        dictionary. You can specify a combination of search attributes and
+        item attributes when looking for matching items with the
+        SecItemCopyMatching function.
+    @constant kSecMatchPolicy Specifies a dictionary key whose value is a
+        SecPolicyRef. If provided, returned certificates or identities must
+        verify with this policy.
+    @constant kSecMatchItemList OS X only. Specifies a dictionary key whose value is a
+         CFArray of SecKeychainItemRef items. If provided, returned items will be
+         limited to the subset which are contained in this list.
+         @constant kSecMatchSearchList Specifies a dictionary key whose value is a
+         CFArray of SecKeychainRef items. If provided, the search will be limited
+         to the keychains contained in this list.
+    @constant kSecMatchIssuers Specifies a dictionary key whose value is a
+        CFArray of X.500 names (of type CFDataRef). If provided, returned
+        certificates or identities will be limited to those whose
+        certificate chain contains one of the issuers provided in this list.
+    @constant kSecMatchEmailAddressIfPresent Specifies a dictionary key whose
+        value is a CFStringRef containing an RFC822 email address. If
+        provided, returned certificates or identities will be limited to those
+        that contain the address, or do not contain any email address.
+    @constant kSecMatchSubjectContains Specifies a dictionary key whose value
+        is a CFStringRef. If provided, returned certificates or identities
+        will be limited to those containing this string in the subject.
+    @constant kSecMatchSubjectStartsWith OS X only. Specifies a dictionary key whose value
+        is a CFStringRef. If provided, returned certificates or identities
+        will be limited to those with subject names that start with this string.
+    @constant kSecMatchSubjectEndsWith OS X only. Specifies a dictionary key whose value
+         is a CFStringRef. If provided, returned certificates or identities
+         will be limited to those with subject names that end with this string.
+    @constant kSecMatchSubjectWholeString OS X only. Specifies a dictionary key whose
+         value is a CFStringRef. If provided, returned certificates or identities
+         will be limited to those matching this string exactly in the subject.
+    @constant kSecMatchCaseInsensitive Specifies a dictionary key whose value
+        is a CFBooleanRef. If this value is kCFBooleanFalse, or is not
+        provided, then case-sensitive string matching is performed.
+    @constant kSecMatchDiacriticInsensitive OS X only. Specifies a dictionary key whose
+        value is a CFBooleanRef. If this value is kCFBooleanFalse, or is not
+        provided, then diacritic-sensitive string matching is performed.
+    @constant kSecMatchWidthInsensitive OS X only. Specifies a dictionary key whose
+        value is a CFBooleanRef. If this value is kCFBooleanFalse, or is not
+        provided, then string matching is width-sensitive (e.g. 'a' != 0xFF41).
+    @constant kSecMatchTrustedOnly Specifies a dictionary key whose value is
+        a CFBooleanRef. If provided with a value of kCFBooleanTrue, only
+        certificates which can be verified back to a trusted anchor will be
+        returned. If this value is kCFBooleanFalse, or is not provided, then
+        both trusted and untrusted certificates may be returned.
+    @constant kSecMatchValidOnDate Specifies a dictionary key whose value is
+        of type CFDateRef. If provided, returned keys, certificates or
+        identities will be limited to those which are valid for the given date.
+        Pass a value of kCFNull to indicate the current date.
+    @constant kSecMatchLimit Specifies a dictionary key whose value is a
+        CFNumberRef. If provided, this value specifies the maximum number of
+        results to return. If not provided, results are limited to the first
+        item found. Predefined values are provided for a single item
+        (kSecMatchLimitOne) and all matching items (kSecMatchLimitAll).
+    @constant kSecMatchLimitOne Specifies that results are limited to the first
+        item found; used as a value for the kSecMatchLimit dictionary key.
+    @constant kSecMatchLimitAll Specifies that an unlimited number of results
+        may be returned; used as a value for the kSecMatchLimit dictionary
+        key.
 */
 extern const CFStringRef kSecMatchPolicy
-	__OSX_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_2_0);
+    __OSX_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_2_0);
 extern const CFStringRef kSecMatchItemList
-	__OSX_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_2_0);
+    __OSX_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_2_0);
 extern const CFStringRef kSecMatchSearchList
-	__OSX_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_2_0);
+    __OSX_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_2_0);
 extern const CFStringRef kSecMatchIssuers
-	__OSX_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_2_0);
+    __OSX_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_2_0);
 extern const CFStringRef kSecMatchEmailAddressIfPresent
-	__OSX_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_2_0);
+    __OSX_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_2_0);
 extern const CFStringRef kSecMatchSubjectContains
-	__OSX_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_2_0);
+    __OSX_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_2_0);
 extern const CFStringRef kSecMatchSubjectStartsWith
-	__OSX_AVAILABLE_STARTING(__MAC_10_7, __IPHONE_NA);
+    __OSX_AVAILABLE_STARTING(__MAC_10_7, __IPHONE_NA);
 extern const CFStringRef kSecMatchSubjectEndsWith
-	__OSX_AVAILABLE_STARTING(__MAC_10_7, __IPHONE_NA);
+    __OSX_AVAILABLE_STARTING(__MAC_10_7, __IPHONE_NA);
 extern const CFStringRef kSecMatchSubjectWholeString
-	__OSX_AVAILABLE_STARTING(__MAC_10_7, __IPHONE_NA);
+    __OSX_AVAILABLE_STARTING(__MAC_10_7, __IPHONE_NA);
 extern const CFStringRef kSecMatchCaseInsensitive
-	__OSX_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_2_0);
+    __OSX_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_2_0);
 extern const CFStringRef kSecMatchDiacriticInsensitive
-	__OSX_AVAILABLE_STARTING(__MAC_10_7, __IPHONE_NA);
+    __OSX_AVAILABLE_STARTING(__MAC_10_7, __IPHONE_NA);
 extern const CFStringRef kSecMatchWidthInsensitive
-	__OSX_AVAILABLE_STARTING(__MAC_10_7, __IPHONE_NA);
+    __OSX_AVAILABLE_STARTING(__MAC_10_7, __IPHONE_NA);
 extern const CFStringRef kSecMatchTrustedOnly
-	__OSX_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_2_0);
+    __OSX_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_2_0);
 extern const CFStringRef kSecMatchValidOnDate
-	__OSX_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_2_0);
+    __OSX_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_2_0);
 extern const CFStringRef kSecMatchLimit
-	__OSX_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_2_0);
+    __OSX_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_2_0);
 extern const CFStringRef kSecMatchLimitOne
-	__OSX_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_2_0);
+    __OSX_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_2_0);
 extern const CFStringRef kSecMatchLimitAll
-	__OSX_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_2_0);
+    __OSX_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_2_0);
 
 
 /*!
-	 @enum Return Type Key Constants
-	 @discussion Predefined return type keys used to set values in a dictionary.
-	 You use these keys to specify the type of results which should be
-	 returned by the SecItemCopyMatching or SecItemAdd function. You can
-	 specify zero or more of these return types. If more than one of these
-	 result types is specified, the result is returned as a CFDictionaryRef
-	 whose keys are the result types and values are the requested data.
-	 @constant kSecReturnData Specifies a dictionary key whose value is of type
-	 CFBooleanRef. A value of kCFBooleanTrue indicates that the data of
-	 an item (CFDataRef) should be returned. For keys and password
-	 items, data is secret (encrypted) and may require the user to enter
-	 a password for access.
-	 @constant kSecReturnAttributes Specifies a dictionary key whose value is
-	 of type CFBooleanRef. A value of kCFBooleanTrue indicates that the
-	 (non-encrypted) attributes of an item (in a CFDictionaryRef) should be
-	 returned.
-	 @constant kSecReturnRef Specifies a dictionary key whose value is a
-	 CFBooleanRef. A value of kCFBooleanTrue indicates that a reference
-	 should be returned. Depending on the item class requested, the
-	 returned reference(s) may be of type SecKeychainItemRef, SecKeyRef,
-	 SecCertificateRef, or SecIdentityRef.
-	 @constant kSecReturnPersistentRef Specifies a dictionary key whose value
-	 is of type CFBooleanRef. A value of kCFBooleanTrue indicates that a
-	 persistent reference to an item (CFDataRef) should be returned.
+    @enum Return Type Key Constants
+    @discussion Predefined return type keys used to set values in a dictionary.
+        You use these keys to specify the type of results which should be
+        returned by the SecItemCopyMatching or SecItemAdd function. You can
+        specify zero or more of these return types. If more than one of these
+        result types is specified, the result is returned as a CFDictionaryRef
+        whose keys are the result types and values are the requested data.
+    @constant kSecReturnData Specifies a dictionary key whose value is of type
+        CFBooleanRef. A value of kCFBooleanTrue indicates that the data of
+        an item (CFDataRef) should be returned. For keys and password
+        items, data is secret (encrypted) and may require the user to enter
+        a password for access.
+    @constant kSecReturnAttributes Specifies a dictionary key whose value is
+        of type CFBooleanRef. A value of kCFBooleanTrue indicates that the
+        (non-encrypted) attributes of an item (CFDictionaryRef) should be
+        returned.
+    @constant kSecReturnRef Specifies a dictionary key whose value is a
+        CFBooleanRef. A value of kCFBooleanTrue indicates that a reference
+        should be returned. Depending on the item class requested, the
+        returned reference(s) may be of type SecKeychainItemRef, SecKeyRef,
+        SecCertificateRef, or SecIdentityRef.
+    @constant kSecReturnPersistentRef Specifies a dictionary key whose value
+        is of type CFBooleanRef. A value of kCFBooleanTrue indicates that a
+        persistent reference to an item (CFDataRef) should be returned.
 */
 extern const CFStringRef kSecReturnData
-	__OSX_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_2_0);
+    __OSX_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_2_0);
 extern const CFStringRef kSecReturnAttributes
-	__OSX_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_2_0);
+    __OSX_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_2_0);
 extern const CFStringRef kSecReturnRef
-	__OSX_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_2_0);
+    __OSX_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_2_0);
 extern const CFStringRef kSecReturnPersistentRef
-	__OSX_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_2_0);
+    __OSX_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_2_0);
 
 
 /*!
-	 @enum Value Type Key Constants
-	 @discussion Predefined value type keys used to pass values in a dictionary.
-	 You can specify zero or more of these types depending on the function
-	 you are calling.  For SecItemCopyMatching or SecItemAdd these are
-	 used as keys in the results dictionary.
-	 @constant kSecValueData Specifies a dictionary key whose value is of type
-	 CFDataRef.  For keys and password items, data is secret (encrypted)
-	 and may require the user to enter a password for access.
-	 @constant kSecValueRef Specifies a dictionary key whose value, depending
-	 on the item class requested, is of type SecKeychainItemRef, SecKeyRef,
-	 SecCertificateRef, or SecIdentityRef.
-	 @constant kSecValuePersistentRef Specifies a dictionary key whose value
-	 is of type CFDataRef.  The bytes in this CFDataRef can be stored by
-	 the caller and used on a subsequent invocation of the application (or
-	 even a different application) to retrieve the item referenced by it.
+    @enum Value Type Key Constants
+    @discussion Predefined value type keys used to pass values in a dictionary.
+        You can specify zero or more of these types depending on the function
+        you are calling.  For SecItemCopyMatching or SecItemAdd these are
+        used as keys in the results dictionary.
+    @constant kSecValueData Specifies a dictionary key whose value is of type
+        CFDataRef.  For keys and password items, data is secret (encrypted)
+        and may require the user to enter a password for access.
+    @constant kSecValueRef Specifies a dictionary key whose value, depending
+        on the item class requested, is of type SecKeychainItemRef, SecKeyRef,
+        SecCertificateRef, or SecIdentityRef.
+    @constant kSecValuePersistentRef Specifies a dictionary key whose value
+        is of type CFDataRef.  The bytes in this CFDataRef can be stored by
+        the caller and used on a subsequent invocation of the application (or
+        even a different application) to retrieve the item referenced by it.
 */
 extern const CFStringRef kSecValueData
-	__OSX_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_2_0);
+    __OSX_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_2_0);
 extern const CFStringRef kSecValueRef
-	__OSX_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_2_0);
+    __OSX_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_2_0);
 extern const CFStringRef kSecValuePersistentRef
-	__OSX_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_2_0);
+    __OSX_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_2_0);
 
 
 /*!
-	 @enum Other Constants
-	 @discussion Predefined constants used to set values in a dictionary.
-	 @constant kSecUseItemList Specifies a dictionary key whose value is a
-	 CFArray of items. If provided, this array is treated as the set of
-	 all possible items to search, or add if the API being called is
-	 SecItemAdd. The items in this array may be of type SecKeyRef,
-	 SecCertificateRef, SecIdentityRef, or CFDataRef (for a persistent
-	 item reference.) The items in the array must all be of the same
-	 type. When this attribute is provided, no keychains are searched.
-	 @constant kSecUseKeychain Specifies a dictionary key whose value is a
-	 keychain reference. You use this key to specify a value of type
-	 SecKeychainRef to which SecItemAdd will add the provided item(s).
-	 @constant kSecUseOperationPrompt Specifies a dictionary key whose value
-	 is a CFStringRef that represents a user-visible string describing
-	 the operation for which the application is attempting to authenticate.
-	 The application is responsible for the text localization.
-	 @constant kSecUseAuthenticationUI Specifies a dictionary key whose value
-	 is one of kSecUseAuthenticationUIAllow, kSecUseAuthenticationUIFail, kSecUseAuthenticationUISkip.
-	 @constant kSecUseAuthenticationContext Specifies a dictionary key whose value
-	 is LAContext to be used for keychain item authentication.
-	  * If the item requires authentication and this key is omitted, a new context
-	    will be created just for the purpose of the single call.
-	  * If the specified context has been previously authenticated, the operation
-	    will succeed without asking user for authentication.
-	  * If the specified context has not been previously authenticated, the new
-	    authentication will be started on this context, allowing caller to
-	    eventually reuse the sucessfully authenticated context in subsequent
-	    keychain operations.
+    @enum Other Constants
+    @discussion Predefined constants used to set values in a dictionary.
+    @constant kSecUseItemList Specifies a dictionary key whose value is a
+        CFArray of items. If provided, this array is treated as the set of
+        all possible items to search, or add if the API being called is
+        SecItemAdd. The items in this array may be of type SecKeyRef,
+        SecCertificateRef, SecIdentityRef, or CFDataRef (for a persistent
+        item reference.) The items in the array must all be of the same
+        type. When this attribute is provided, no keychains are searched.
+    @constant kSecUseKeychain OS X only. Specifies a dictionary key whose value is a
+        keychain reference. You use this key to specify a value of type
+        SecKeychainRef to which SecItemAdd will add the provided item(s).
+    @constant kSecUseOperationPrompt Specifies a dictionary key whose value
+        is a CFStringRef that represents a user-visible string describing
+        the operation for which the application is attempting to authenticate.
+        The application is responsible for the text localization.
+    @constant kSecUseNoAuthenticationUI OS X only. Specifies a dictionary key whose value
+        is a CFBooleanRef. If provided with a value of kCFBooleanTrue, the error
+        errSecInteractionNotAllowed will be returned if the item is attempting
+        to authenticate with UI.
+    @constant kSecUseAuthenticationUI Specifies a dictionary key whose value
+        is one of kSecUseAuthenticationUIAllow, kSecUseAuthenticationUIFail, kSecUseAuthenticationUISkip.
+    @constant kSecUseAuthenticationContext Specifies a dictionary key whose value
+        is LAContext to be used for keychain item authentication.
+        * If the item requires authentication and this key is omitted, a new context
+          will be created just for the purpose of the single call.
+        * If the specified context has been previously authenticated, the operation
+          will succeed without asking user for authentication.
+        * If the specified context has not been previously authenticated, the new
+          authentication will be started on this context, allowing caller to
+          eventually reuse the sucessfully authenticated context in subsequent
+          keychain operations.
 */
 extern const CFStringRef kSecUseItemList
-	__OSX_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_2_0);
+    __OSX_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_2_0);
 extern const CFStringRef kSecUseKeychain
-	__OSX_AVAILABLE_STARTING(__MAC_10_7, __IPHONE_NA);
+    __OSX_AVAILABLE_STARTING(__MAC_10_7, __IPHONE_NA);
 extern const CFStringRef kSecUseOperationPrompt
-	__OSX_AVAILABLE_STARTING(__MAC_10_10, __IPHONE_8_0);
+    __OSX_AVAILABLE_STARTING(__MAC_10_10, __IPHONE_8_0);
+extern const CFStringRef kSecUseNoAuthenticationUI
+    __OSX_AVAILABLE_BUT_DEPRECATED_MSG(__MAC_10_10, __MAC_10_11, __IPHONE_8_0, __IPHONE_9_0, "Use a kSecUseAuthenticationUI instead.");
 extern const CFStringRef kSecUseAuthenticationUI
-	__OSX_AVAILABLE_STARTING(__MAC_10_11, __IPHONE_9_0);
+    __OSX_AVAILABLE_STARTING(__MAC_10_11, __IPHONE_9_0);
 extern const CFStringRef kSecUseAuthenticationContext
-	__OSX_AVAILABLE_STARTING(__MAC_10_11, __IPHONE_9_0);
+    __OSX_AVAILABLE_STARTING(__MAC_10_11, __IPHONE_9_0);
 
 /*!
     @enum kSecUseAuthenticationUI Value Constants
@@ -1008,11 +1045,11 @@
         only with SecItemCopyMatching.
 */
 extern const CFStringRef kSecUseAuthenticationUIAllow
-	__OSX_AVAILABLE_STARTING(__MAC_10_11, __IPHONE_9_0);
+    __OSX_AVAILABLE_STARTING(__MAC_10_11, __IPHONE_9_0);
 extern const CFStringRef kSecUseAuthenticationUIFail
-	__OSX_AVAILABLE_STARTING(__MAC_10_11, __IPHONE_9_0);
+    __OSX_AVAILABLE_STARTING(__MAC_10_11, __IPHONE_9_0);
 extern const CFStringRef kSecUseAuthenticationUISkip
-	__OSX_AVAILABLE_STARTING(__MAC_10_11, __IPHONE_9_0);
+    __OSX_AVAILABLE_STARTING(__MAC_10_11, __IPHONE_9_0);
 
 /*!
      @enum kSecAttrTokenID Value Constants
@@ -1044,154 +1081,164 @@
     __OSX_AVAILABLE_STARTING(__MAC_10_12, __IPHONE_10_0);
 
 /*!
-	 @function SecItemCopyMatching
-	 @abstract Returns one or more items which match a search query.
-	 @param query A dictionary containing an item class specification and
-	 optional attributes for controlling the search. See the "Keychain
-	 Search Attributes" section for a description of currently defined
-	 search attributes.
-	 @param result On return, a CFTypeRef reference to the found item(s). The
-	 exact type of the result is based on the search attributes supplied
-	 in the query, as discussed below.
-	 @result A result code. See "Security Error Codes" (SecBase.h).
-	 @discussion Attributes defining a search are specified by adding key/value
-	 pairs to the query dictionary.
-
-	 A typical query consists of:
-
-	 * a kSecClass key, whose value is a constant from the Class
-	 Constants section that specifies the class of item(s) to be searched
-	 * one or more keys from the "Attribute Key Constants" section, whose value
-	 is the attribute data to be matched
-	 * one or more keys from the "Search Constants" section, whose value is
-	 used to further refine the search
-	 * a key from the "Return Type Key Constants" section, specifying the type of
-	 results desired
-
-	 Result types are specified as follows:
-
-	 * To obtain the data of a matching item (CFDataRef), specify
-	 kSecReturnData with a value of kCFBooleanTrue.
-	 * To obtain the attributes of a matching item (CFDictionaryRef), specify
-	 kSecReturnAttributes with a value of kCFBooleanTrue.
-	 * To obtain a reference to a matching item (SecKeychainItemRef,
-	 SecKeyRef, SecCertificateRef, or SecIdentityRef), specify kSecReturnRef
-	 with a value of kCFBooleanTrue.
-	 * To obtain a persistent reference to a matching item (CFDataRef),
-	 specify kSecReturnPersistentRef with a value of kCFBooleanTrue. Note
-	 that unlike normal references, a persistent reference may be stored
-	 on disk or passed between processes.
-	 * If more than one of these result types is specified, the result is
-	 returned as a CFDictionaryRef containing all the requested data.
-
-	 By default, this function returns only the first match found. To obtain
-	 more than one matching item at a time, specify kSecMatchLimit with a value
-	 greater than 1. The result will be a CFArrayRef containing up to that
-	 number of matching items; the items' types are described above.
-
-	 To filter a provided list of items down to those matching the query,
-	 specify a kSecMatchItemList whose value is a CFArray of SecKeychainItemRef,
-	 SecKeyRef, SecCertificateRef, or SecIdentityRef items. The objects in the
-	 provided array must be of the same type.
-
-	 To convert from persistent item references to normal item references,
-	 specify a kSecMatchItemList whose value is a CFArray containing one or
-	 more CFDataRef elements (the persistent reference), and a kSecReturnRef
-	 whose value is kCFBooleanTrue. The objects in the provided array must be
-	 of the same type.
+    @function SecItemCopyMatching
+    @abstract Returns one or more items which match a search query.
+    @param query A dictionary containing an item class specification and
+        optional attributes for controlling the search. See the "Keychain
+        Search Attributes" section for a description of currently defined
+        search attributes.
+    @param result On return, a CFTypeRef reference to the found item(s). The
+        exact type of the result is based on the search attributes supplied
+        in the query, as discussed below.
+    @result A result code. See "Security Error Codes" (SecBase.h).
+    @discussion Attributes defining a search are specified by adding key/value
+        pairs to the query dictionary.
+
+    A typical query consists of:
+
+      * a kSecClass key, whose value is a constant from the Class
+        Constants section that specifies the class of item(s) to be searched
+      * one or more keys from the "Attribute Key Constants" section, whose value
+        is the attribute data to be matched
+      * one or more keys from the "Search Constants" section, whose value is
+        used to further refine the search
+      * a key from the "Return Type Key Constants" section, specifying the type of
+        results desired
+
+   Result types are specified as follows:
+
+      * To obtain the data of a matching item (CFDataRef), specify
+        kSecReturnData with a value of kCFBooleanTrue.
+      * To obtain the attributes of a matching item (CFDictionaryRef), specify
+        kSecReturnAttributes with a value of kCFBooleanTrue.
+      * To obtain a reference to a matching item (SecKeychainItemRef,
+        SecKeyRef, SecCertificateRef, or SecIdentityRef), specify kSecReturnRef
+        with a value of kCFBooleanTrue.
+      * To obtain a persistent reference to a matching item (CFDataRef),
+        specify kSecReturnPersistentRef with a value of kCFBooleanTrue. Note
+        that unlike normal references, a persistent reference may be stored
+        on disk or passed between processes.
+      * If more than one of these result types is specified, the result is
+        returned as a CFDictionaryRef containing all the requested data.
+      * If a result type is not specified, no results are returned.
+
+    By default, this function returns only the first match found. To obtain
+    more than one matching item at a time, specify kSecMatchLimit with a value
+    greater than 1. The result will be a CFArrayRef containing up to that
+    number of matching items; the items' types are described above.
+
+    To filter a provided list of items down to those matching the query,
+    specify a kSecMatchItemList whose value is a CFArray of SecKeychainItemRef,
+    SecKeyRef, SecCertificateRef, or SecIdentityRef items. The objects in the
+    provided array must be of the same type.
+
+    On iOS, to convert from a persistent item reference to a normal item reference,
+    specify a kSecValuePersistentRef whose value a CFDataRef (the persistent
+    reference), and a kSecReturnRef whose value is kCFBooleanTrue.
+
+    On OSX, to convert from persistent item references to normal item references,
+    specify a kSecMatchItemList whose value is a CFArray containing one or
+    more CFDataRef elements (the persistent reference), and a kSecReturnRef
+    whose value is kCFBooleanTrue. The objects in the provided array must be
+    of the same type.
 */
 OSStatus SecItemCopyMatching(CFDictionaryRef query, CFTypeRef * __nullable CF_RETURNS_RETAINED result)
-	__OSX_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_2_0);
+    __OSX_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_2_0);
 
 /*!
-	 @function SecItemAdd
-	 @abstract Add one or more items to a keychain.
-	 @param attributes A dictionary containing an item class specification and
-	 optional entries specifying the item's attribute values. See the
-	 "Attribute Key Constants" section for a description of currently defined
-	 attributes.
-	 @param result On return, a CFTypeRef reference to the newly added item(s).
-	 The exact type of the result is based on the values supplied
-	 in attributes, as discussed below. Pass NULL if this result is not
-	 required.
-	 @result A result code. See "Security Error Codes" (SecBase.h).
-	 @discussion Attributes defining an item are specified by adding key/value
-	 pairs to the attributes dictionary.  To add multiple items to a keychain
-	 at once use the kSecUseItemList key with an array of items as its value.
-	 This is currently only supported for non password items.  To add an item
-	 to a particular keychain, supply kSecUseKeychain with a SecKeychainRef as
-	 its value.
-
-	 Result types are specified as follows:
-
-	 * To obtain the data of the added item (CFDataRef), specify
-	 kSecReturnData with a value of kCFBooleanTrue.
-	 * To obtain all the attributes of the added item (CFDictionaryRef),
-	 specify kSecReturnAttributes with a value of kCFBooleanTrue.
-	 * To obtain a reference to the added item (SecKeychainItemRef, SecKeyRef,
-	 SecCertificateRef, or SecIdentityRef), specify kSecReturnRef with a
-	 value of kCFBooleanTrue. This is the default behavior if a result
-	 type is not explicitly specified.
-	 * To obtain a persistent reference to the added item (CFDataRef), specify
-	 kSecReturnPersistentRef with a value of kCFBooleanTrue. Note that
-	 unlike normal references, a persistent reference may be stored on disk
-	 or passed between processes.
-	 * If more than one of these result types is specified, the result is
-	 returned as a CFDictionaryRef containing all the requested data.
+    @function SecItemAdd
+    @abstract Add one or more items to a keychain.
+    @param attributes A dictionary containing an item class specification and
+        optional entries specifying the item's attribute values. See the
+        "Attribute Key Constants" section for a description of currently defined
+        attributes.
+    @param result On return, a CFTypeRef reference to the newly added item(s).
+        The exact type of the result is based on the values supplied
+        in attributes, as discussed below. Pass NULL if this result is not
+        required.
+    @result A result code. See "Security Error Codes" (SecBase.h).
+    @discussion Attributes defining an item are specified by adding key/value
+        pairs to the attributes dictionary.  To add multiple items to a keychain
+        at once use the kSecUseItemList key with an array of items as its value.
+        This is currently only supported for non password items.
+
+        On OSX, To add an item to a particular keychain, supply kSecUseKeychain
+        with a SecKeychainRef as its value.
+
+    Result types are specified as follows:
+
+      * To obtain the data of the added item (CFDataRef), specify
+        kSecReturnData with a value of kCFBooleanTrue.
+      * To obtain all the attributes of the added item (CFDictionaryRef),
+        specify kSecReturnAttributes with a value of kCFBooleanTrue.
+      * To obtain a reference to the added item (SecKeychainItemRef, SecKeyRef,
+        SecCertiicateRef, or SecIdentityRef), specify kSecReturnRef with a
+        value of kCFBooleanTrue.
+      * To obtain a persistent reference to the added item (CFDataRef), specify
+        kSecReturnPersistentRef with a value of kCFBooleanTrue. Note that
+        unlike normal references, a persistent reference may be stored on disk
+        or passed between processes.
+      * If more than one of these result types is specified, the result is
+        returned as a CFDictionaryRef containing all the requested data.
+      * On iOS, if a result type is not specified, no results are returned.
+        On OSX, the added item is returned.
 */
 OSStatus SecItemAdd(CFDictionaryRef attributes, CFTypeRef * __nullable CF_RETURNS_RETAINED result)
-	__OSX_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_2_0);
+    __OSX_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_2_0);
 
 /*!
-	 @function SecItemUpdate
-	 @abstract Modify zero or more items which match a search query.
-	 @param query A dictionary containing an item class specification and
-	 optional attributes for controlling the search. See the "Attribute
-	 Constants" and "Search Constants" sections for a description of
-	 currently defined search attributes.
-	 @param attributesToUpdate A dictionary containing one or more attributes
-	 whose values should be set to the ones specified. Only real keychain
-	 attributes are permitted in this dictionary (no "meta" attributes are
-	 allowed.) See the "Attribute Key Constants" section for a description of
-	 currently defined value attributes.
-	 @result A result code. See "Security Error Codes" (SecBase.h).
-	 @discussion Attributes defining a search are specified by adding key/value
-	 pairs to the query dictionary.
+    @function SecItemUpdate
+    @abstract Modify zero or more items which match a search query.
+    @param query A dictionary containing an item class specification and
+        optional attributes for controlling the search. See the "Attribute
+        Constants" and "Search Constants" sections for a description of
+        currently defined search attributes.
+    @param attributesToUpdate A dictionary containing one or more attributes
+        whose values should be set to the ones specified. Only real keychain
+        attributes are permitted in this dictionary (no "meta" attributes are
+        allowed.) See the "Attribute Key Constants" section for a description of
+        currently defined value attributes.
+    @result A result code. See "Security Error Codes" (SecBase.h).
+    @discussion Attributes defining a search are specified by adding key/value
+        pairs to the query dictionary.
 */
 OSStatus SecItemUpdate(CFDictionaryRef query, CFDictionaryRef attributesToUpdate)
-	__OSX_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_2_0);
+    __OSX_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_2_0);
 
 /*!
-	 @function SecItemDelete
-	 @abstract Delete zero or more items which match a search query.
-	 @param query A dictionary containing an item class specification and
-	 optional attributes for controlling the search. See the "Attribute
-	 Constants" and "Search Constants" sections for a description of
-	 currently defined search attributes.
-	 @result A result code.  See "Security Error Codes" (SecBase.h).
-	 @discussion Attributes defining a search are specified by adding key/value
-	 pairs to the query dictionary.
-
-	 By default, this function deletes all items matching the specified query.
-	 You can change this behavior by specifying one of the follow keys:
-
-	 * To delete an item identified by a transient reference, specify
-	 kSecMatchItemList with a reference returned by using the kSecReturnRef
-	 key in a previous call to SecItemCopyMatching or SecItemAdd.
-	 * To delete an item identified by a persistent reference, specify
-	 kSecMatchItemList with a persistent reference returned by using the
-	 kSecReturnPersistentRef key to SecItemCopyMatching or SecItemAdd.
-	 * If more than one of these result keys is specified, the behavior is
-	 undefined.
+    @function SecItemDelete
+    @abstract Delete zero or more items which match a search query.
+    @param query A dictionary containing an item class specification and
+        optional attributes for controlling the search. See the "Attribute
+        Constants" and "Search Constants" sections for a description of
+        currently defined search attributes.
+    @result A result code.  See "Security Error Codes" (SecBase.h).
+    @discussion Attributes defining a search are specified by adding key/value
+        pairs to the query dictionary.
+
+    By default, this function deletes all items matching the specified query.
+    You can change this behavior by specifying one of the follow keys:
+
+      * To delete an item identified by a transient reference, on iOS, specify
+        kSecValueRef with a item reference. On OS X, give a kSecMatchItemList
+        containing an item reference.
+      * To delete an item identified by a persistent reference, on iOS, specify
+        kSecValuePersistentRef with a persistent reference returned by
+        using the kSecReturnPersistentRef key to SecItemCopyMatching or
+        SecItemAdd. on OSX, use kSecMatchItemList with a persistent reference
+        returned by using the kSecReturnPersistentRef key with
+        SecItemCopyMatching or SecItemAdd.
+      * To delete multiple items specify kSecMatchItemList with an array
+        of references.
+      * If more than one of these result keys is specified, the behavior is
+        undefined.
 */
 OSStatus SecItemDelete(CFDictionaryRef query)
-	__OSX_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_2_0);
+    __OSX_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_2_0);
 
 CF_IMPLICIT_BRIDGING_DISABLED
 CF_ASSUME_NONNULL_END
 
-#if defined(__cplusplus)
-}
-#endif
+__END_DECLS
 
 #endif /* !_SECURITY_SECITEM_H_ */
diff -ruN /Applications/Xcode82.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/Security.framework/Headers/SecKey.h /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/Security.framework/Headers/SecKey.h
--- /Applications/Xcode82.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/Security.framework/Headers/SecKey.h	2016-10-09 19:29:38.000000000 -0400
+++ /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/Security.framework/Headers/SecKey.h	2017-01-13 22:20:27.000000000 -0500
@@ -1,5 +1,5 @@
 /*
- * Copyright (c) 2002-2014 Apple Inc. All Rights Reserved.
+ * Copyright (c) 2006-2014,2016 Apple Inc. All Rights Reserved.
  *
  * @APPLE_LICENSE_HEADER_START@
  * 
@@ -27,28 +27,29 @@
     type of keychain item that represents a key.  A key can be stored in a
     keychain, but a key can also be a transient object.
 
-	You can use a key as a keychain item in most functions.
+	On OSX, you can use a SecKey as a SecKeychainItem in most functions.
 */
 
 #ifndef _SECURITY_SECKEY_H_
 #define _SECURITY_SECKEY_H_
 
-#include <dispatch/dispatch.h>
+#include <Availability.h>
 #include <Security/SecBase.h>
+#include <CoreFoundation/CoreFoundation.h>
+#include <dispatch/dispatch.h>
+#include <sys/types.h>
+
+#if SEC_OS_OSX
 #include <Security/SecAccess.h>
 #include <Security/cssmtype.h>
-#include <CoreFoundation/CFBase.h>
-#include <CoreFoundation/CFDictionary.h>
-#include <CoreFoundation/CFSet.h>
-#include <sys/types.h>
+#endif /* SEC_OS_OSX */
 
-#if defined(__cplusplus)
-extern "C" {
-#endif
+__BEGIN_DECLS
 
 CF_ASSUME_NONNULL_BEGIN
 CF_IMPLICIT_BRIDGING_ENABLED
 
+#if SEC_OS_OSX
 /*!
 	@enum KeyItemAttributeConstants
 	@abstract Specifies keychain item attributes for keys.
@@ -164,15 +165,17 @@
 	kSecCredentialTypeWithUI,
 	kSecCredentialTypeNoUI
 };
+#endif /* SEC_OS_OSX */
 
 /*!
     @typedef SecPadding
     @abstract Supported padding types.
 */
-typedef CF_ENUM(uint32_t, SecPadding)
+typedef CF_OPTIONS(uint32_t, SecPadding)
 {
     kSecPaddingNone      = 0,
     kSecPaddingPKCS1     = 1,
+    kSecPaddingOAEP      = 2, // __OSX_UNAVAILABLE __IOS_AVAILABLE(2.0) __TVOS_AVAILABLE(10.0) __WATCHOS_AVAILABLE(3.0),
 
     /* For SecKeyRawSign/SecKeyRawVerify only,
      ECDSA signature is raw byte format {r,s}, big endian.
@@ -182,19 +185,40 @@
     /* For SecKeyRawSign/SecKeyRawVerify only, data to be signed is an MD2
        hash; standard ASN.1 padding will be done, as well as PKCS1 padding
        of the underlying RSA operation. */
-    kSecPaddingPKCS1MD2  = 0x8000,
+    kSecPaddingPKCS1MD2  = 0x8000, // __OSX_DEPRECATED(10.0, 10.12, "MD2 is deprecated") __IOS_DEPRECATED(2.0, 5.0, "MD2 is deprecated") __TVOS_UNAVAILABLE __WATCHOS_UNAVAILABLE,
 
     /* For SecKeyRawSign/SecKeyRawVerify only, data to be signed is an MD5
        hash; standard ASN.1 padding will be done, as well as PKCS1 padding
        of the underlying RSA operation. */
-    kSecPaddingPKCS1MD5  = 0x8001,
+    kSecPaddingPKCS1MD5  = 0x8001, // __OSX_DEPRECATED(10.0, 10.12, "MD5 is deprecated") __IOS_DEPRECATED(2.0, 5.0, "MD5 is deprecated") __TVOS_UNAVAILABLE __WATCHOS_UNAVAILABLE,
 
     /* For SecKeyRawSign/SecKeyRawVerify only, data to be signed is a SHA1
        hash; standard ASN.1 padding will be done, as well as PKCS1 padding
        of the underlying RSA operation. */
     kSecPaddingPKCS1SHA1 = 0x8002,
+    
+    /* For SecKeyRawSign/SecKeyRawVerify only, data to be signed is a SHA224
+     hash; standard ASN.1 padding will be done, as well as PKCS1 padding
+     of the underlying RSA operation. */
+    kSecPaddingPKCS1SHA224 = 0x8003, // __OSX_UNAVAILABLE __IOS_AVAILABLE(2.0),
+
+    /* For SecKeyRawSign/SecKeyRawVerify only, data to be signed is a SHA256
+     hash; standard ASN.1 padding will be done, as well as PKCS1 padding
+     of the underlying RSA operation. */
+    kSecPaddingPKCS1SHA256 = 0x8004, // __OSX_UNAVAILABLE __IOS_AVAILABLE(2.0),
+
+    /* For SecKeyRawSign/SecKeyRawVerify only, data to be signed is a SHA384
+     hash; standard ASN.1 padding will be done, as well as PKCS1 padding
+     of the underlying RSA operation. */
+    kSecPaddingPKCS1SHA384 = 0x8005, // __OSX_UNAVAILABLE __IOS_AVAILABLE(2.0),
+
+    /* For SecKeyRawSign/SecKeyRawVerify only, data to be signed is a SHA512
+     hash; standard ASN.1 padding will be done, as well as PKCS1 padding
+     of the underlying RSA operation. */
+    kSecPaddingPKCS1SHA512 = 0x8006, // __OSX_UNAVAILABLE __IOS_AVAILABLE(2.0),
 };
 
+#if SEC_OS_OSX
 /*!
     @typedef SecKeySizes
     @abstract Supported key lengths.
@@ -221,6 +245,7 @@
     kSecRSAMin          = 1024,
     kSecRSAMax          = 4096
 };
+#endif /* SEC_OS_OSX */
 
 /*!
 	@enum Key Parameter Constants
@@ -238,7 +263,6 @@
 extern const CFStringRef kSecPublicKeyAttrs
     __OSX_AVAILABLE_STARTING(__MAC_10_8, __IPHONE_2_0);
 
-
 /*!
 	@function SecKeyGetTypeID
 	@abstract Returns the type identifier of SecKey instances.
@@ -247,6 +271,8 @@
 CFTypeID SecKeyGetTypeID(void)
 	__OSX_AVAILABLE_STARTING(__MAC_10_3, __IPHONE_2_0);
 
+
+#if SEC_OS_OSX
 /*!
 	@function SecKeyCreatePair
 	@abstract Creates an asymmetric key pair and stores it in a specified keychain.
@@ -342,17 +368,6 @@
 		DEPRECATED_IN_MAC_OS_X_VERSION_10_7_AND_LATER;
 
 /*!
-    @function SecKeyGetBlockSize
-    @abstract Decrypt a block of ciphertext.
-    @param key The key for which the block length is requested.
-    @result The block length of the key in bytes.
-    @discussion If for example key is an RSA key the value returned by
-    this function is the size of the modulus.
- */
-size_t SecKeyGetBlockSize(SecKeyRef key)
-	__OSX_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_2_0);
-
-/*!
  @function	SecKeyGenerateSymmetric
  @abstract	Generates a random symmetric key with the specified length
  and algorithm type.
@@ -394,11 +409,10 @@
  * kSecAttrCanUnwrap (defaults to true if not explicitly specified)
 
 */
-_Nullable
+_Nullable CF_RETURNS_RETAINED
 SecKeyRef SecKeyGenerateSymmetric(CFDictionaryRef parameters, CFErrorRef *error)
 	__OSX_AVAILABLE_STARTING(__MAC_10_7, __IPHONE_NA);
 
-
 /*!
  @function SecKeyCreateFromData
  @abstract Creates a symmetric key with the given data and sets the
@@ -429,48 +443,7 @@
 	__OSX_AVAILABLE_STARTING(__MAC_10_7, __IPHONE_NA);
 
 
-/*!
- @function SecKeyGeneratePair
- @abstract Generate a private/public keypair.
- @param parameters A dictionary containing one or more key-value pairs.
- @result A result code. See "Security Error Codes" (SecBase.h). On success,
- the result code will be errSecSuccess, and the output parameters will
- contain the public SecKeyRef and private SecKeyRef. It is the caller's
- responsibility to CFRelease these key references when finished with them.
-
- @discussion In order to generate a keypair the parameters dictionary must
- at least contain the following keys:
-
- * kSecAttrKeyType with a value of kSecAttrKeyTypeRSA or any other
- kSecAttrKeyType defined in SecItem.h
- * kSecAttrKeySizeInBits with a value being a CFNumberRef containing
- the requested key size in bits.  Example sizes for RSA keys are:
- 512, 768, 1024, 2048.
-
- The values below may be set either in the top-level dictionary or in a
- dictionary that is the value of the kSecPrivateKeyAttrs or
- kSecPublicKeyAttrs key in the top-level dictionary.  Setting these
- attributes explicitly will override the defaults below.  See SecItem.h
- for detailed information on these attributes including the types of
- the values.
-
- * kSecAttrLabel default NULL
- * kSecUseKeychain default NULL, which specifies the default keychain
- * kSecAttrApplicationTag default NULL
- * kSecAttrEffectiveKeySize default NULL same as kSecAttrKeySizeInBits
- * kSecAttrCanEncrypt default false for private keys, true for public keys
- * kSecAttrCanDecrypt default true for private keys, false for public keys
- * kSecAttrCanDerive default true
- * kSecAttrCanSign default true for private keys, false for public keys
- * kSecAttrCanVerify default false for private keys, true for public keys
- * kSecAttrCanWrap default false for private keys, true for public keys
- * kSecAttrCanUnwrap default true for private keys, false for public keys
-
-*/
-OSStatus SecKeyGeneratePair(CFDictionaryRef parameters,
-	SecKeyRef * _Nullable CF_RETURNS_RETAINED publicKey, SecKeyRef * _Nullable CF_RETURNS_RETAINED privateKey)
-	__OSX_AVAILABLE_STARTING(__MAC_10_7, __IPHONE_2_0);
-
+#ifdef __BLOCKS__
 /*!
  @typedef SecKeyGeneratePairBlock
  @abstract Delivers the result from an asynchronous key pair generation.
@@ -479,10 +452,8 @@
  @param error - Any errors returned.   You must retain error if you wish to use it after your block returns.
  */
 
-#ifdef __BLOCKS__
 typedef void (^SecKeyGeneratePairBlock)(SecKeyRef publicKey, SecKeyRef privateKey,  CFErrorRef error);
 
-
 /*!
  @function SecKeyGeneratePairAsync
  @abstract Generate a private/public keypair returning the values in a callback.
@@ -519,8 +490,8 @@
 
 */
 void SecKeyGeneratePairAsync(CFDictionaryRef parameters,
-	dispatch_queue_t deliveryQueue, SecKeyGeneratePairBlock result)
-	__OSX_AVAILABLE_STARTING(__MAC_10_7, __IPHONE_NA);
+    dispatch_queue_t deliveryQueue, SecKeyGeneratePairBlock result)
+    __OSX_AVAILABLE_STARTING(__MAC_10_7, __IPHONE_NA);
 
 #endif /* __BLOCKS__ */
 
@@ -535,7 +506,7 @@
  @param error If the call fails this will contain the error code.
 
  @discussion In order to derive a key the parameters dictionary must contain at least contain the following keys:
- * kSecAttrSalt	- a CFData for the salt value for mixing in the pseudo-random rounds.
+ * kSecAttrSalt - a CFData for the salt value for mixing in the pseudo-random rounds.
  * kSecAttrPRF - the algorithm to use for the pseudo-random-function.
    If 0, this defaults to kSecAttrPRFHmacAlgSHA1. Possible values are:
 
@@ -557,8 +528,8 @@
 */
 _Nullable CF_RETURNS_RETAINED
 SecKeyRef SecKeyDeriveFromPassword(CFStringRef password,
-	CFDictionaryRef parameters, CFErrorRef *error)
-	__OSX_AVAILABLE_STARTING(__MAC_10_7, __IPHONE_NA);
+    CFDictionaryRef parameters, CFErrorRef *error)
+    __OSX_AVAILABLE_STARTING(__MAC_10_7, __IPHONE_NA);
 
 /*!
  @function SecKeyWrapSymmetric
@@ -573,13 +544,13 @@
  error parameter contains the reason.
 
  @discussion In order to wrap a key the parameters dictionary may contain the following key:
- * kSecSalt	- a CFData for the salt value for the encrypt.
+ * kSecSalt - a CFData for the salt value for the encrypt.
 
 */
 _Nullable
 CFDataRef SecKeyWrapSymmetric(SecKeyRef keyToWrap,
-	SecKeyRef wrappingKey, CFDictionaryRef parameters, CFErrorRef *error)
-	__OSX_AVAILABLE_STARTING(__MAC_10_7, __IPHONE_NA);
+    SecKeyRef wrappingKey, CFDictionaryRef parameters, CFErrorRef *error)
+    __OSX_AVAILABLE_STARTING(__MAC_10_7, __IPHONE_NA);
 
 /*!
  @function SecKeyUnwrapSymmetric
@@ -594,24 +565,211 @@
  error parameter contains the reason.
 
  @discussion In order to unwrap a key the parameters dictionary may contain the following key:
- * kSecSalt	- a CFData for the salt value for the decrypt.
+ * kSecSalt - a CFData for the salt value for the decrypt.
 
 */
 _Nullable
 SecKeyRef SecKeyUnwrapSymmetric(CFDataRef _Nullable * __nonnull keyToUnwrap,
-	SecKeyRef unwrappingKey, CFDictionaryRef parameters, CFErrorRef *error)
-	__OSX_AVAILABLE_STARTING(__MAC_10_7, __IPHONE_NA);
+    SecKeyRef unwrappingKey, CFDictionaryRef parameters, CFErrorRef *error)
+    __OSX_AVAILABLE_STARTING(__MAC_10_7, __IPHONE_NA);
+
+#endif /* SEC_OS_OSX */
+
+/*!
+    @function SecKeyGeneratePair
+    @abstract Generate a private/public keypair.
+    @param parameters A dictionary containing one or more key-value pairs.
+    See the discussion sections below for a complete overview of options.
+    @param publicKey On return, a SecKeyRef reference to the public key.
+    @param privateKey On return, a SecKeyRef reference to the private key.
+    @result A result code. See "Security Error Codes" (SecBase.h).
+
+    @discussion In order to generate a keypair the parameters dictionary must
+                at least contain the following keys:
+
+    * kSecAttrKeyType with a value of kSecAttrKeyTypeRSA or any other
+        kSecAttrKeyType defined in SecItem.h
+    * kSecAttrKeySizeInBits with a value being a CFNumberRef containing
+        the requested key size in bits.  Example sizes for RSA keys are:
+        512, 768, 1024, 2048.
+
+    The values below may be set either in the top-level dictionary or in a
+    dictionary that is the value of the kSecPrivateKeyAttrs or
+    kSecPublicKeyAttrs key in the top-level dictionary.  Setting these
+    attributes explicitly will override the defaults below.  See SecItem.h
+    for detailed information on these attributes including the types of
+    the values.
+
+    * kSecAttrLabel default NULL
+    * kSecUseKeychain default NULL, which specifies the default keychain
+    * kSecAttrIsPermanent default false
+        if this key is present and has a Boolean value of true, the key or 
+        key pair will be added to the keychain.
+    * kSecAttrTokenID default NULL
+        The CFStringRef ID of the token to generate the key or keypair on. This
+        attribute can contain CFStringRef and can be present only in the top-level
+        parameters dictionary.
+    * kSecAttrApplicationTag default NULL
+    * kSecAttrEffectiveKeySize default NULL same as kSecAttrKeySizeInBits
+    * kSecAttrCanEncrypt default false for private keys, true for public keys
+    * kSecAttrCanDecrypt default true for private keys, false for public keys
+    * kSecAttrCanDerive default true
+    * kSecAttrCanSign default true for private keys, false for public keys
+    * kSecAttrCanVerify default false for private keys, true for public keys
+    * kSecAttrCanWrap default false for private keys, true for public keys
+    * kSecAttrCanUnwrap default true for private keys, false for public keys
+
+*/
+OSStatus SecKeyGeneratePair(CFDictionaryRef parameters,
+    SecKeyRef * _Nullable CF_RETURNS_RETAINED publicKey, SecKeyRef * _Nullable CF_RETURNS_RETAINED privateKey)
+    __OSX_AVAILABLE_STARTING(__MAC_10_7, __IPHONE_2_0);
+
+
+#if SEC_OS_IPHONE
+/*!
+ @function SecKeyRawSign
+ @abstract Given a private key and data to sign, generate a digital
+ signature.
+ @param key Private key with which to sign.
+ @param padding See Padding Types above, typically kSecPaddingPKCS1SHA1.
+ @param dataToSign The data to be signed, typically the digest of the
+ actual data.
+ @param dataToSignLen Length of dataToSign in bytes.
+ @param sig Pointer to buffer in which the signature will be returned.
+ @param sigLen IN/OUT maximum length of sig buffer on input, actualy
+ length of sig on output.
+ @result A result code. See "Security Error Codes" (SecBase.h).
+ @discussion If the padding argument is kSecPaddingPKCS1, PKCS1 padding
+ will be performed prior to signing. If this argument is kSecPaddingNone,
+ the incoming data will be signed "as is".
+
+ When PKCS1 padding is performed, the maximum length of data that can
+ be signed is the value returned by SecKeyGetBlockSize() - 11.
+
+ NOTE: The behavior this function with kSecPaddingNone is undefined if the
+ first byte of dataToSign is zero; there is no way to verify leading zeroes
+ as they are discarded during the calculation.
+
+ If you want to generate a proper PKCS1 style signature with DER encoding
+ of the digest type - and the dataToSign is a SHA1 digest - use
+ kSecPaddingPKCS1SHA1.
+ */
+OSStatus SecKeyRawSign(
+                       SecKeyRef           key,
+                       SecPadding          padding,
+                       const uint8_t       *dataToSign,
+                       size_t              dataToSignLen,
+                       uint8_t             *sig,
+                       size_t              *sigLen)
+__OSX_AVAILABLE_STARTING(__MAC_10_7, __IPHONE_2_0);
+
+
+/*!
+ @function SecKeyRawVerify
+ @abstract Given a public key, data which has been signed, and a signature,
+ verify the signature.
+ @param key Public key with which to verify the signature.
+ @param padding See Padding Types above, typically kSecPaddingPKCS1SHA1.
+ @param signedData The data over which sig is being verified, typically
+ the digest of the actual data.
+ @param signedDataLen Length of signedData in bytes.
+ @param sig Pointer to the signature to verify.
+ @param sigLen Length of sig in  bytes.
+ @result A result code. See "Security Error Codes" (SecBase.h).
+ @discussion If the padding argument is kSecPaddingPKCS1, PKCS1 padding
+ will be checked during verification. If this argument is kSecPaddingNone,
+ the incoming data will be compared directly to sig.
+
+ If you are verifying a proper PKCS1-style signature, with DER encoding
+ of the digest type - and the signedData is a SHA1 digest - use
+ kSecPaddingPKCS1SHA1.
+ */
+OSStatus SecKeyRawVerify(
+                         SecKeyRef           key,
+                         SecPadding          padding,
+                         const uint8_t       *signedData,
+                         size_t              signedDataLen,
+                         const uint8_t       *sig,
+                         size_t              sigLen)
+__OSX_AVAILABLE_STARTING(__MAC_10_7, __IPHONE_2_0);
+
+
+/*!
+ @function SecKeyEncrypt
+ @abstract Encrypt a block of plaintext.
+ @param key Public key with which to encrypt the data.
+ @param padding See Padding Types above, typically kSecPaddingPKCS1.
+ @param plainText The data to encrypt.
+ @param plainTextLen Length of plainText in bytes, this must be less
+ or equal to the value returned by SecKeyGetBlockSize().
+ @param cipherText Pointer to the output buffer.
+ @param cipherTextLen On input, specifies how much space is available at
+ cipherText; on return, it is the actual number of cipherText bytes written.
+ @result A result code. See "Security Error Codes" (SecBase.h).
+ @discussion If the padding argument is kSecPaddingPKCS1 or kSecPaddingOAEP,
+ PKCS1 (respectively kSecPaddingOAEP) padding will be performed prior to encryption.
+ If this argument is kSecPaddingNone, the incoming data will be encrypted "as is".
+ kSecPaddingOAEP is the recommended value. Other value are not recommended
+ for security reason (Padding attack or malleability).
+
+ When PKCS1 padding is performed, the maximum length of data that can
+ be encrypted is the value returned by SecKeyGetBlockSize() - 11.
+
+ When memory usage is a critical issue, note that the input buffer
+ (plainText) can be the same as the output buffer (cipherText).
+ */
+OSStatus SecKeyEncrypt(
+                       SecKeyRef           key,
+                       SecPadding          padding,
+                       const uint8_t		*plainText,
+                       size_t              plainTextLen,
+                       uint8_t             *cipherText,
+                       size_t              *cipherTextLen)
+__OSX_AVAILABLE_STARTING(__MAC_10_7, __IPHONE_2_0);
+
+
+/*!
+ @function SecKeyDecrypt
+ @abstract Decrypt a block of ciphertext.
+ @param key Private key with which to decrypt the data.
+ @param padding See Padding Types above, typically kSecPaddingPKCS1.
+ @param cipherText The data to decrypt.
+ @param cipherTextLen Length of cipherText in bytes, this must be less
+ or equal to the value returned by SecKeyGetBlockSize().
+ @param plainText Pointer to the output buffer.
+ @param plainTextLen On input, specifies how much space is available at
+ plainText; on return, it is the actual number of plainText bytes written.
+ @result A result code. See "Security Error Codes" (SecBase.h).
+ @discussion If the padding argument is kSecPaddingPKCS1 or kSecPaddingOAEP,
+ the corresponding padding will be removed after decryption.
+ If this argument is kSecPaddingNone, the decrypted data will be returned "as is".
+
+ When memory usage is a critical issue, note that the input buffer
+ (plainText) can be the same as the output buffer (cipherText).
+ */
+OSStatus SecKeyDecrypt(
+                       SecKeyRef           key,                /* Private key */
+                       SecPadding          padding,			/* kSecPaddingNone,
+                                                             kSecPaddingPKCS1,
+                                                             kSecPaddingOAEP */
+                       const uint8_t       *cipherText,
+                       size_t              cipherTextLen,		/* length of cipherText */
+                       uint8_t             *plainText,	
+                       size_t              *plainTextLen)		/* IN/OUT */
+__OSX_AVAILABLE_STARTING(__MAC_10_7, __IPHONE_2_0);
+
+#endif // SEC_OS_IPHONE
 
 /*!
  @function SecKeyCreateRandomKey
  @abstract Generates a new public/private key pair.
  @param parameters A dictionary containing one or more key-value pairs.
-	See the discussion sections below for a complete overview of options.
+    See the discussion sections below for a complete overview of options.
  @param error On error, will be populated with an error object describing the failure.
  See "Security Error Codes" (SecBase.h).
  @return Newly generated private key.  To get associated public key, use SecKeyCopyPublicKey().
  @discussion In order to generate a keypair the parameters dictionary must
-	at least contain the following keys:
+    at least contain the following keys:
 
  * kSecAttrKeyType with a value being kSecAttrKeyTypeRSA or any other
  kSecAttrKeyType defined in SecItem.h
@@ -646,347 +804,357 @@
 __OSX_AVAILABLE(10.12) __IOS_AVAILABLE(10.0) __TVOS_AVAILABLE(10.0) __WATCHOS_AVAILABLE(3.0);
 
 /*!
-	@function SecKeyCreateWithData
-	@abstract Create a SecKey from a well-defined external representation.
-	@param keyData CFData representing the key. The format of the data depends on the type of key being created.
-	@param attributes Dictionary containing attributes describing the key to be imported. The keys in this dictionary
- 	are kSecAttr* constants from SecItem.h.  Mandatory attributes are:
-	 * kSecAttrKeyType
-	 * kSecAttrKeyClass
-	 * kSecAttrKeySizeInBits
-	@param error On error, will be populated with an error object describing the failure.
- 	See "Security Error Codes" (SecBase.h).
-	@result A SecKey object representing the key, or NULL on failure.
-	@discussion This function does not add keys to any keychain, but the SecKey object it returns can be added
- 	to keychain using the SecItemAdd function.
-	The requested data format depend on the type of key (kSecAttrKeyType) being created:
-	 * kSecAttrKeyTypeRSA               PKCS#1 format
-	 * kSecAttrKeyTypeECSECPrimeRandom  SEC1 format (www.secg.org)
+    @function SecKeyCreateWithData
+    @abstract Create a SecKey from a well-defined external representation.
+    @param keyData CFData representing the key. The format of the data depends on the type of key being created.
+    @param attributes Dictionary containing attributes describing the key to be imported. The keys in this dictionary
+    are kSecAttr* constants from SecItem.h.  Mandatory attributes are:
+     * kSecAttrKeyType
+     * kSecAttrKeyClass
+    @param error On error, will be populated with an error object describing the failure.
+    See "Security Error Codes" (SecBase.h).
+    @result A SecKey object representing the key, or NULL on failure.
+    @discussion This function does not add keys to any keychain, but the SecKey object it returns can be added
+    to keychain using the SecItemAdd function.
+    The requested data format depend on the type of key (kSecAttrKeyType) being created:
+     * kSecAttrKeyTypeRSA               PKCS#1 format, public key can be also in x509 public key format
+     * kSecAttrKeyTypeECSECPrimeRandom  ANSI X9.63 format (04 || X || Y [ || K])
  */
 SecKeyRef _Nullable SecKeyCreateWithData(CFDataRef keyData, CFDictionaryRef attributes, CFErrorRef *error)
 __OSX_AVAILABLE(10.12) __IOS_AVAILABLE(10.0) __TVOS_AVAILABLE(10.0) __WATCHOS_AVAILABLE(3.0);
 
 /*!
-	@function SecKeyCopyExternalRepresentation
-	@abstract Create an external representation for the given key suitable for the key's type.
-	@param key The key to be exported.
-	@param error On error, will be populated with an error object describing the failure.
- 	See "Security Error Codes" (SecBase.h).
-	@result A CFData representing the key in a format suitable for that key type.
-	@discussion This function may fail if the key is not exportable (e.g., bound to a smart card or Secure Enclave).
-	The format in which the key will be exported depends on the type of key:
-	* kSecAttrKeyTypeRSA                 PKCS#1 format
-	* kSecAttrKeyTypeECSECPrimeRandom    SEC1 format (www.secg.org)
+    @function SecKeyGetBlockSize
+    @abstract Decrypt a block of ciphertext.
+    @param key The key for which the block length is requested.
+    @result The block length of the key in bytes.
+    @discussion If for example key is an RSA key the value returned by
+    this function is the size of the modulus.
+ */
+size_t SecKeyGetBlockSize(SecKeyRef key)
+    __OSX_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_2_0);
+
+/*!
+    @function SecKeyCopyExternalRepresentation
+    @abstract Create an external representation for the given key suitable for the key's type.
+    @param key The key to be exported.
+    @param error On error, will be populated with an error object describing the failure.
+    See "Security Error Codes" (SecBase.h).
+    @result A CFData representing the key in a format suitable for that key type.
+    @discussion This function may fail if the key is not exportable (e.g., bound to a smart card or Secure Enclave).
+    The format in which the key will be exported depends on the type of key:
+     * kSecAttrKeyTypeRSA               PKCS#1 format
+     * kSecAttrKeyTypeECSECPrimeRandom  ANSI X9.63 format (04 || X || Y [ || K])
  */
 CFDataRef _Nullable SecKeyCopyExternalRepresentation(SecKeyRef key, CFErrorRef *error)
 __OSX_AVAILABLE(10.12) __IOS_AVAILABLE(10.0) __TVOS_AVAILABLE(10.0) __WATCHOS_AVAILABLE(3.0);
 
 /*!
-	@function SecKeyCopyAttributes
-	@abstract Retrieve keychain attributes of a key.
-	@param key The key whose attributes are to be retrieved.
-	@result Dictionary containing attributes of the key. The keys that populate this dictionary are defined
- 	and discussed in SecItem.h.
-	@discussion The attributes provided by this function are:
-	* kSecAttrCanEncrypt
-	* kSecAttrCanDecrypt
-	* kSecAttrCanDerive
-	* kSecAttrCanSign
-	* kSecAttrCanVerify
-	* kSecAttrKeyClass
-	* kSecAttrKeyType
-	* kSecAttrKeySizeInBits
-	* kSecAttrTokenID
-	* kSecAttrApplicationLabel
-	Other values returned in that dictionary are RFU.
+    @function SecKeyCopyAttributes
+    @abstract Retrieve keychain attributes of a key.
+    @param key The key whose attributes are to be retrieved.
+    @result Dictionary containing attributes of the key. The keys that populate this dictionary are defined
+    and discussed in SecItem.h.
+    @discussion The attributes provided by this function are:
+    * kSecAttrCanEncrypt
+    * kSecAttrCanDecrypt
+    * kSecAttrCanDerive
+    * kSecAttrCanSign
+    * kSecAttrCanVerify
+    * kSecAttrKeyClass
+    * kSecAttrKeyType
+    * kSecAttrKeySizeInBits
+    * kSecAttrTokenID
+    * kSecAttrApplicationLabel
+    Other values returned in that dictionary are RFU.
  */
 CFDictionaryRef _Nullable SecKeyCopyAttributes(SecKeyRef key)
 __OSX_AVAILABLE(10.12) __IOS_AVAILABLE(10.0) __TVOS_AVAILABLE(10.0) __WATCHOS_AVAILABLE(3.0);
 
 /*!
-	@function SecKeyCopyPublicKey
-	@abstract Retrieve the public key from a key pair or private key.
-	@param key The key from which to retrieve a public key.
-	@result The public key or NULL if public key is not available for specified key.
-	@discussion Fails if key does not contain a public key or no public key can be computed from it.
+    @function SecKeyCopyPublicKey
+    @abstract Retrieve the public key from a key pair or private key.
+    @param key The key from which to retrieve a public key.
+    @result The public key or NULL if public key is not available for specified key.
+    @discussion Fails if key does not contain a public key or no public key can be computed from it.
  */
 SecKeyRef _Nullable SecKeyCopyPublicKey(SecKeyRef key)
 __OSX_AVAILABLE(10.12) __IOS_AVAILABLE(10.0) __TVOS_AVAILABLE(10.0) __WATCHOS_AVAILABLE(3.0);
 
 /*!
-	@enum SecKeyAlgorithm
-	@abstract Available algorithms for performing cryptographic operations with SecKey object.  String representation
-	of constant can be used for logging or debugging purposes, because they contain human readable names of the algorithm.
-
-	@constant kSecKeyAlgorithmRSASignatureRaw
-	Raw RSA sign/verify operation, size of input data must be the same as value returned by SecKeyGetBlockSize().
-
- 	@constant kSecKeyAlgorithmRSASignatureDigestPKCS1v15Raw
- 	RSA sign/verify operation, assumes that input data is digest and OID and digest algorithm as specified in PKCS# v1.5.
-	This algorithm is typically not used directly, instead use algorithm with specified digest, like
- 	kSecKeyAlgorithmRSASignatureDigestPKCS1v15SHA256.
-
-	@constant kSecKeyAlgorithmRSASignatureDigestPKCS1v15SHA1
-	RSA signature with PKCS#1 padding, input data must be SHA-1 generated digest.
-
-	@constant kSecKeyAlgorithmRSASignatureDigestPKCS1v15SHA224
-	RSA signature with PKCS#1 padding, input data must be SHA-224 generated digest.
-
-	@constant kSecKeyAlgorithmRSASignatureDigestPKCS1v15SHA256
-	RSA signature with PKCS#1 padding, input data must be SHA-256 generated digest.
-
-	@constant kSecKeyAlgorithmRSASignatureDigestPKCS1v15SHA384
-	RSA signature with PKCS#1 padding, input data must be SHA-384 generated digest.
-
-	@constant kSecKeyAlgorithmRSASignatureDigestPKCS1v15SHA512
-	RSA signature with PKCS#1 padding, input data must be SHA-512 generated digest.
-
-	@constant kSecKeyAlgorithmRSASignatureMessagePKCS1v15SHA1
-	RSA signature with PKCS#1 padding, SHA-1 digest is generated from input data of any size.
-
-	@constant kSecKeyAlgorithmRSASignatureMessagePKCS1v15SHA224
-	RSA signature with PKCS#1 padding, SHA-224 digest is generated from input data of any size.
-
-	@constant kSecKeyAlgorithmRSASignatureMessagePKCS1v15SHA256
-	RSA signature with PKCS#1 padding, SHA-256 digest is generated from input data of any size.
-
-	@constant kSecKeyAlgorithmRSASignatureMessagePKCS1v15SHA384
-	RSA signature with PKCS#1 padding, SHA-384 digest is generated from input data of any size.
-
-	@constant kSecKeyAlgorithmRSASignatureMessagePKCS1v15SHA512
-	RSA signature with PKCS#1 padding, SHA-512 digest is generated from input data of any size.
-
-	@constant kSecKeyAlgorithmECDSASignatureRFC4754
-	ECDSA algorithm, signature is concatenated r and s, big endian, data is message digest.
-
-	@constant kSecKeyAlgorithmECDSASignatureDigestX962
-	ECDSA algorithm, signature is in DER x9.62 encoding, input data is message digest.
-
-	@constant kSecKeyAlgorithmECDSASignatureDigestX962SHA1
-	ECDSA algorithm, signature is in DER x9.62 encoding, input data is message digest created by SHA1 algorithm.
-
-	@constant kSecKeyAlgorithmECDSASignatureDigestX962SHA1
-	ECDSA algorithm, signature is in DER x9.62 encoding, input data is message digest created by SHA224 algorithm.
-
-	@constant kSecKeyAlgorithmECDSASignatureDigestX962SHA1
-	ECDSA algorithm, signature is in DER x9.62 encoding, input data is message digest created by SHA256 algorithm.
-
-	@constant kSecKeyAlgorithmECDSASignatureDigestX962SHA1
-	ECDSA algorithm, signature is in DER x9.62 encoding, input data is message digest created by SHA384 algorithm.
-
-	@constant kSecKeyAlgorithmECDSASignatureDigestX962SHA1
-	ECDSA algorithm, signature is in DER x9.62 encoding, input data is message digest created by SHA512 algorithm.
-
-	@constant kSecKeyAlgorithmECDSASignatureMessageX962SHA1
-	ECDSA algorithm, signature is in DER x9.62 encoding, SHA-1 digest is generated from input data of any size.
-
-	@constant kSecKeyAlgorithmECDSASignatureMessageX962SHA224
-	ECDSA algorithm, signature is in DER x9.62 encoding, SHA-224 digest is generated from input data of any size.
-
-	@constant kSecKeyAlgorithmECDSASignatureMessageX962SHA256
-	ECDSA algorithm, signature is in DER x9.62 encoding, SHA-256 digest is generated from input data of any size.
-
-	@constant kSecKeyAlgorithmECDSASignatureMessageX962SHA384
-	ECDSA algorithm, signature is in DER x9.62 encoding, SHA-384 digest is generated from input data of any size.
-
-	@constant kSecKeyAlgorithmECDSASignatureMessageX962SHA512
-	ECDSA algorithm, signature is in DER x9.62 encoding, SHA-512 digest is generated from input data of any size.
-
-	@constant kSecKeyAlgorithmRSAEncryptionRaw
-	Raw RSA encryption or decryption, size of data must match RSA key modulus size.  Note that direct
-	use of this algorithm without padding is cryptographically very weak, it is important to always introduce
-	some kind of padding.  Input data size must be less or equal to the key block size and returned block has always
-	the same size as block size, as returned by SecKeyGetBlockSize().
-
-	@constant kSecKeyAlgorithmRSAEncryptionPKCS1
-	RSA encryption or decryption, data is padded using PKCS#1 padding scheme.  This algorithm should be used only for
-	backward compatibility with existing protocols and data. New implementations should choose cryptographically
-	stronger algorithm instead (see kSecKeyAlgorithmRSAEncryptionOAEP).  Input data must be at most
- 	"key block size - 11" bytes long and returned block has always the same size as block size, as returned
-	by SecKeyGetBlockSize().
-
-	@constant kSecKeyAlgorithmRSAEncryptionOAEPSHA1
-	RSA encryption or decryption, data is padded using OAEP padding scheme internally using SHA1. Input data must be at most
-	"key block size - 42" bytes long and returned block has always the same size as block size, as returned
-	by SecKeyGetBlockSize().  Use kSecKeyAlgorithmRSAEncryptionOAEPSHA1AESGCM to be able to encrypt and decrypt arbitrary long data.
-
-	@constant kSecKeyAlgorithmRSAEncryptionOAEPSHA224
-	RSA encryption or decryption, data is padded using OAEP padding scheme internally using SHA224. Input data must be at most
-	"key block size - 58" bytes long and returned block has always the same size as block size, as returned
-	by SecKeyGetBlockSize().  Use kSecKeyAlgorithmRSAEncryptionOAEPSHA224AESGCM to be able to encrypt and decrypt arbitrary long data.
-
-	@constant kSecKeyAlgorithmRSAEncryptionOAEPSHA256
-	RSA encryption or decryption, data is padded using OAEP padding scheme internally using SHA256. Input data must be at most
-	"key block size - 66" bytes long and returned block has always the same size as block size, as returned
-	by SecKeyGetBlockSize().  Use kSecKeyAlgorithmRSAEncryptionOAEPSHA256AESGCM to be able to encrypt and decrypt arbitrary long data.
-
-	@constant kSecKeyAlgorithmRSAEncryptionOAEPSHA384
-	RSA encryption or decryption, data is padded using OAEP padding scheme internally using SHA384. Input data must be at most
-	"key block size - 98" bytes long and returned block has always the same size as block size, as returned
-	by SecKeyGetBlockSize().  Use kSecKeyAlgorithmRSAEncryptionOAEPSHA384AESGCM to be able to encrypt and decrypt arbitrary long data.
-
-	@constant kSecKeyAlgorithmRSAEncryptionOAEPSHA512
-	RSA encryption or decryption, data is padded using OAEP padding scheme internally using SHA512. Input data must be at most
-	"key block size - 130" bytes long and returned block has always the same size as block size, as returned
-	by SecKeyGetBlockSize().  Use kSecKeyAlgorithmRSAEncryptionOAEPSHA512AESGCM to be able to encrypt and decrypt arbitrary long data.
-
-	@constant kSecKeyAlgorithmRSAEncryptionOAEPSHA1AESGCM
- 	Randomly generated AES session key is encrypted by RSA with OAEP padding.  User data are encrypted using session key in GCM
- 	mode with all-zero 16 bytes long IV (initialization vector).  Finally 16 byte AES-GCM tag is appended to ciphertext.
-	256bit AES key is used if RSA key is 4096bit or bigger, otherwise 128bit AES key is used.  Raw public key data is used
- 	as authentication data for AES-GCM encryption.
-
-	@constant kSecKeyAlgorithmRSAEncryptionOAEPSHA224AESGCM
- 	Randomly generated AES session key is encrypted by RSA with OAEP padding.  User data are encrypted using session key in GCM
- 	mode with all-zero 16 bytes long IV (initialization vector).  Finally 16 byte AES-GCM tag is appended to ciphertext.
-	256bit AES key is used if RSA key is 4096bit or bigger, otherwise 128bit AES key is used.  Raw public key data is used
- 	as authentication data for AES-GCM encryption.
-
-	@constant kSecKeyAlgorithmRSAEncryptionOAEPSHA256AESGCM
- 	Randomly generated AES session key is encrypted by RSA with OAEP padding.  User data are encrypted using session key in GCM
- 	mode with all-zero 16 bytes long IV (initialization vector).  Finally 16 byte AES-GCM tag is appended to ciphertext.
-	256bit AES key is used if RSA key is 4096bit or bigger, otherwise 128bit AES key is used.  Raw public key data is used
- 	as authentication data for AES-GCM encryption.
-
-	@constant kSecKeyAlgorithmRSAEncryptionOAEPSHA384AESGCM
- 	Randomly generated AES session key is encrypted by RSA with OAEP padding.  User data are encrypted using session key in GCM
- 	mode with all-zero 16 bytes long IV (initialization vector).  Finally 16 byte AES-GCM tag is appended to ciphertext.
-	256bit AES key is used if RSA key is 4096bit or bigger, otherwise 128bit AES key is used.  Raw public key data is used
- 	as authentication data for AES-GCM encryption.
-
-	@constant kSecKeyAlgorithmRSAEncryptionOAEPSHA512AESGCM
- 	Randomly generated AES session key is encrypted by RSA with OAEP padding.  User data are encrypted using session key in GCM
- 	mode with all-zero 16 bytes long IV (initialization vector).  Finally 16 byte AES-GCM tag is appended to ciphertext.
-	256bit AES key is used if RSA key is 4096bit or bigger, otherwise 128bit AES key is used.  Raw public key data is used
- 	as authentication data for AES-GCM encryption.
-
- 	@constant kSecKeyAlgorithmECIESEncryptionStandardX963SHA1AESGCM
-	ECIES encryption or decryption.  This algorithm does not limit the size of the message to be encrypted or decrypted.
-	Encryption is done using AES-GCM with key negotiated by kSecKeyAlgorithmECDHKeyExchangeStandardX963SHA1.  AES Key size
-	is 128bit for EC keys <=256bit and 256bit for bigger EC keys.  Ephemeral public key data is used as sharedInfo for KDF,
-	and static public key data is used as authenticationData for AES-GCM processing.  AES-GCM uses 16 bytes long TAG and
- 	all-zero 16 byte long IV (initialization vector).
-
- 	@constant kSecKeyAlgorithmECIESEncryptionStandardX963SHA224AESGCM
-	ECIES encryption or decryption.  This algorithm does not limit the size of the message to be encrypted or decrypted.
-	Encryption is done using AES-GCM with key negotiated by kSecKeyAlgorithmECDHKeyExchangeStandardX963SHA1.  AES Key size
-	is 128bit for EC keys <=256bit and 256bit for bigger EC keys.  Ephemeral public key data is used as sharedInfo for KDF,
-	and static public key data is used as authenticationData for AES-GCM processing.  AES-GCM uses 16 bytes long TAG and
- 	all-zero 16 byte long IV (initialization vector).
-
- 	@constant kSecKeyAlgorithmECIESEncryptionStandardX963SHA256AESGCM
-	ECIES encryption or decryption.  This algorithm does not limit the size of the message to be encrypted or decrypted.
-	Encryption is done using AES-GCM with key negotiated by kSecKeyAlgorithmECDHKeyExchangeStandardX963SHA1.  AES Key size
-	is 128bit for EC keys <=256bit and 256bit for bigger EC keys.  Ephemeral public key data is used as sharedInfo for KDF,
-	and static public key data is used as authenticationData for AES-GCM processing.  AES-GCM uses 16 bytes long TAG and
- 	all-zero 16 byte long IV (initialization vector).
-
- 	@constant kSecKeyAlgorithmECIESEncryptionStandardX963SHA384AESGCM
-	ECIES encryption or decryption.  This algorithm does not limit the size of the message to be encrypted or decrypted.
-	Encryption is done using AES-GCM with key negotiated by kSecKeyAlgorithmECDHKeyExchangeStandardX963SHA1.  AES Key size
-	is 128bit for EC keys <=256bit and 256bit for bigger EC keys.  Ephemeral public key data is used as sharedInfo for KDF,
-	and static public key data is used as authenticationData for AES-GCM processing.  AES-GCM uses 16 bytes long TAG and
- 	all-zero 16 byte long IV (initialization vector).
-
- 	@constant kSecKeyAlgorithmECIESEncryptionStandardX963SHA512AESGCM
-	ECIES encryption or decryption.  This algorithm does not limit the size of the message to be encrypted or decrypted.
-	Encryption is done using AES-GCM with key negotiated by kSecKeyAlgorithmECDHKeyExchangeStandardX963SHA1.  AES Key size
-	is 128bit for EC keys <=256bit and 256bit for bigger EC keys.  Ephemeral public key data is used as sharedInfo for KDF,
-	and static public key data is used as authenticationData for AES-GCM processing.  AES-GCM uses 16 bytes long TAG and
- 	all-zero 16 byte long IV (initialization vector).
-
- 	@constant kSecKeyAlgorithmECIESEncryptionCofactorX963SHA1AESGCM
-	ECIES encryption or decryption.  This algorithm does not limit the size of the message to be encrypted or decrypted.
-	Encryption is done using AES-GCM with key negotiated by kSecKeyAlgorithmECDHKeyExchangeCofactorX963SHA1.  AES Key size
-	is 128bit for EC keys <=256bit and 256bit for bigger EC keys.  Ephemeral public key data is used as sharedInfo for KDF,
-	and static public key data is used as authenticationData for AES-GCM processing.  AES-GCM uses 16 bytes long TAG and
- 	all-zero 16 byte long IV (initialization vector).
-
- 	@constant kSecKeyAlgorithmECIESEncryptionCofactorX963SHA224AESGCM
-	ECIES encryption or decryption.  This algorithm does not limit the size of the message to be encrypted or decrypted.
-	Encryption is done using AES-GCM with key negotiated by kSecKeyAlgorithmECDHKeyExchangeCofactorX963SHA1.  AES Key size
-	is 128bit for EC keys <=256bit and 256bit for bigger EC keys.  Ephemeral public key data is used as sharedInfo for KDF,
-	and static public key data is used as authenticationData for AES-GCM processing.  AES-GCM uses 16 bytes long TAG and
- 	all-zero 16 byte long IV (initialization vector).
-
- 	@constant kSecKeyAlgorithmECIESEncryptionCofactorX963SHA256AESGCM
-	ECIES encryption or decryption.  This algorithm does not limit the size of the message to be encrypted or decrypted.
-	Encryption is done using AES-GCM with key negotiated by kSecKeyAlgorithmECDHKeyExchangeCofactorX963SHA1.  AES Key size
-	is 128bit for EC keys <=256bit and 256bit for bigger EC keys.  Ephemeral public key data is used as sharedInfo for KDF,
-	and static public key data is used as authenticationData for AES-GCM processing.  AES-GCM uses 16 bytes long TAG and
- 	all-zero 16 byte long IV (initialization vector).
-
- 	@constant kSecKeyAlgorithmECIESEncryptionCofactorX963SHA384AESGCM
-	ECIES encryption or decryption.  This algorithm does not limit the size of the message to be encrypted or decrypted.
-	Encryption is done using AES-GCM with key negotiated by kSecKeyAlgorithmECDHKeyExchangeCofactorX963SHA1.  AES Key size
-	is 128bit for EC keys <=256bit and 256bit for bigger EC keys.  Ephemeral public key data is used as sharedInfo for KDF,
-	and static public key data is used as authenticationData for AES-GCM processing.  AES-GCM uses 16 bytes long TAG and
- 	all-zero 16 byte long IV (initialization vector).
-
- 	@constant kSecKeyAlgorithmECIESEncryptionCofactorX963SHA512AESGCM
-	ECIES encryption or decryption.  This algorithm does not limit the size of the message to be encrypted or decrypted.
-	Encryption is done using AES-GCM with key negotiated by kSecKeyAlgorithmECDHKeyExchangeCofactorX963SHA1.  AES Key size
-	is 128bit for EC keys <=256bit and 256bit for bigger EC keys.  Ephemeral public key data is used as sharedInfo for KDF,
-	and static public key data is used as authenticationData for AES-GCM processing.  AES-GCM uses 16 bytes long TAG and
- 	all-zero 16 byte long IV (initialization vector).
-
-	@constant kSecKeyAlgorithmECDHKeyExchangeCofactor
-	Compute shared secret using ECDH cofactor algorithm, suitable only for kSecAttrKeyTypeECSECPrimeRandom keys.
-	This algorithm does not accept any parameters, length of output raw shared secret is given by the length of the key.
-
-	@constant kSecKeyAlgorithmECDHKeyExchangeCofactorX963SHA1
-	Compute shared secret using ECDH cofactor algorithm, suitable only for kSecAttrKeyTypeECSECPrimeRandom keys
-	and apply ANSI X9.63 KDF with SHA1 as hashing function.  Requires kSecKeyKeyExchangeParameterRequestedSize and allows
-	kSecKeyKeyExchangeParameterSharedInfo parameters to be used.
-
-	@constant kSecKeyAlgorithmECDHKeyExchangeCofactorX963SHA224
-	Compute shared secret using ECDH cofactor algorithm, suitable only for kSecAttrKeyTypeECSECPrimeRandom keys
-	and apply ANSI X9.63 KDF with SHA224 as hashing function.  Requires kSecKeyKeyExchangeParameterRequestedSize and allows
-	kSecKeyKeyExchangeParameterSharedInfo parameters to be used.
-
-	@constant kSecKeyAlgorithmECDHKeyExchangeCofactorX963SHA256
-	Compute shared secret using ECDH cofactor algorithm, suitable only for kSecAttrKeyTypeECSECPrimeRandom keys
-	and apply ANSI X9.63 KDF with SHA256 as hashing function.  Requires kSecKeyKeyExchangeParameterRequestedSize and allows
-	kSecKeyKeyExchangeParameterSharedInfo parameters to be used.
-
-	@constant kSecKeyAlgorithmECDHKeyExchangeCofactorX963SHA384
-	Compute shared secret using ECDH cofactor algorithm, suitable only for kSecAttrKeyTypeECSECPrimeRandom keys
-	and apply ANSI X9.63 KDF with SHA384 as hashing function.  Requires kSecKeyKeyExchangeParameterRequestedSize and allows
-	kSecKeyKeyExchangeParameterSharedInfo parameters to be used.
-
-	@constant kSecKeyAlgorithmECDHKeyExchangeCofactorX963SHA512
-	Compute shared secret using ECDH cofactor algorithm, suitable only for kSecAttrKeyTypeECSECPrimeRandom keys
-	and apply ANSI X9.63 KDF with SHA512 as hashing function.  Requires kSecKeyKeyExchangeParameterRequestedSize and allows
-	kSecKeyKeyExchangeParameterSharedInfo parameters to be used.
-
-	@constant kSecKeyAlgorithmECDHKeyExchangeStandard
-	Compute shared secret using ECDH algorithm without cofactor, suitable only for kSecAttrKeyTypeECSECPrimeRandom keys.
-	This algorithm does not accept any parameters, length of output raw shared secret is given by the length of the key.
-
-	@constant kSecKeyAlgorithmECDHKeyExchangeStandardX963SHA1
-	Compute shared secret using ECDH algorithm without cofactor, suitable only for kSecAttrKeyTypeECSECPrimeRandom keys
-	and apply ANSI X9.63 KDF with SHA1 as hashing function.  Requires kSecKeyKeyExchangeParameterRequestedSize and allows
-	kSecKeyKeyExchangeParameterSharedInfo parameters to be used.
-
-	@constant kSecKeyAlgorithmECDHKeyExchangeStandardX963SHA224
-	Compute shared secret using ECDH algorithm without cofactor, suitable only for kSecAttrKeyTypeECSECPrimeRandom keys
-	and apply ANSI X9.63 KDF with SHA224 as hashing function.  Requires kSecKeyKeyExchangeParameterRequestedSize and allows
-	kSecKeyKeyExchangeParameterSharedInfo parameters to be used.
-
-	@constant kSecKeyAlgorithmECDHKeyExchangeStandardX963SHA256
-	Compute shared secret using ECDH algorithm without cofactor, suitable only for kSecAttrKeyTypeECSECPrimeRandom keys
-	and apply ANSI X9.63 KDF with SHA256 as hashing function.  Requires kSecKeyKeyExchangeParameterRequestedSize and allows
-	kSecKeyKeyExchangeParameterSharedInfo parameters to be used.
-
-	@constant kSecKeyAlgorithmECDHKeyExchangeStandardX963SHA384
-	Compute shared secret using ECDH algorithm without cofactor, suitable only for kSecAttrKeyTypeECSECPrimeRandom keys
-	and apply ANSI X9.63 KDF with SHA384 as hashing function.  Requires kSecKeyKeyExchangeParameterRequestedSize and allows
-	kSecKeyKeyExchangeParameterSharedInfo parameters to be used.
-
-	@constant kSecKeyAlgorithmECDHKeyExchangeStandardX963SHA512
-	Compute shared secret using ECDH algorithm without cofactor, suitable only for kSecAttrKeyTypeECSECPrimeRandom keys
-	and apply ANSI X9.63 KDF with SHA512 as hashing function.  Requires kSecKeyKeyExchangeParameterRequestedSize and allows
-	kSecKeyKeyExchangeParameterSharedInfo parameters to be used.
+    @enum SecKeyAlgorithm
+    @abstract Available algorithms for performing cryptographic operations with SecKey object.  String representation
+    of constant can be used for logging or debugging purposes, because they contain human readable names of the algorithm.
+
+    @constant kSecKeyAlgorithmRSASignatureRaw
+    Raw RSA sign/verify operation, size of input data must be the same as value returned by SecKeyGetBlockSize().
+
+    @constant kSecKeyAlgorithmRSASignatureDigestPKCS1v15Raw
+    RSA sign/verify operation, assumes that input data is digest and OID and digest algorithm as specified in PKCS# v1.5.
+    This algorithm is typically not used directly, instead use algorithm with specified digest, like
+    kSecKeyAlgorithmRSASignatureDigestPKCS1v15SHA256.
+
+    @constant kSecKeyAlgorithmRSASignatureDigestPKCS1v15SHA1
+    RSA signature with PKCS#1 padding, input data must be SHA-1 generated digest.
+
+    @constant kSecKeyAlgorithmRSASignatureDigestPKCS1v15SHA224
+    RSA signature with PKCS#1 padding, input data must be SHA-224 generated digest.
+
+    @constant kSecKeyAlgorithmRSASignatureDigestPKCS1v15SHA256
+    RSA signature with PKCS#1 padding, input data must be SHA-256 generated digest.
+
+    @constant kSecKeyAlgorithmRSASignatureDigestPKCS1v15SHA384
+    RSA signature with PKCS#1 padding, input data must be SHA-384 generated digest.
+
+    @constant kSecKeyAlgorithmRSASignatureDigestPKCS1v15SHA512
+    RSA signature with PKCS#1 padding, input data must be SHA-512 generated digest.
+
+    @constant kSecKeyAlgorithmRSASignatureMessagePKCS1v15SHA1
+    RSA signature with PKCS#1 padding, SHA-1 digest is generated from input data of any size.
+
+    @constant kSecKeyAlgorithmRSASignatureMessagePKCS1v15SHA224
+    RSA signature with PKCS#1 padding, SHA-224 digest is generated from input data of any size.
+
+    @constant kSecKeyAlgorithmRSASignatureMessagePKCS1v15SHA256
+    RSA signature with PKCS#1 padding, SHA-256 digest is generated from input data of any size.
+
+    @constant kSecKeyAlgorithmRSASignatureMessagePKCS1v15SHA384
+    RSA signature with PKCS#1 padding, SHA-384 digest is generated from input data of any size.
+
+    @constant kSecKeyAlgorithmRSASignatureMessagePKCS1v15SHA512
+    RSA signature with PKCS#1 padding, SHA-512 digest is generated from input data of any size.
+
+    @constant kSecKeyAlgorithmECDSASignatureRFC4754
+    ECDSA algorithm, signature is concatenated r and s, big endian, data is message digest.
+
+    @constant kSecKeyAlgorithmECDSASignatureDigestX962
+    ECDSA algorithm, signature is in DER x9.62 encoding, input data is message digest.
+
+    @constant kSecKeyAlgorithmECDSASignatureDigestX962SHA1
+    ECDSA algorithm, signature is in DER x9.62 encoding, input data is message digest created by SHA1 algorithm.
+
+    @constant kSecKeyAlgorithmECDSASignatureDigestX962SHA1
+    ECDSA algorithm, signature is in DER x9.62 encoding, input data is message digest created by SHA224 algorithm.
+
+    @constant kSecKeyAlgorithmECDSASignatureDigestX962SHA1
+    ECDSA algorithm, signature is in DER x9.62 encoding, input data is message digest created by SHA256 algorithm.
+
+    @constant kSecKeyAlgorithmECDSASignatureDigestX962SHA1
+    ECDSA algorithm, signature is in DER x9.62 encoding, input data is message digest created by SHA384 algorithm.
+
+    @constant kSecKeyAlgorithmECDSASignatureDigestX962SHA1
+    ECDSA algorithm, signature is in DER x9.62 encoding, input data is message digest created by SHA512 algorithm.
+
+    @constant kSecKeyAlgorithmECDSASignatureMessageX962SHA1
+    ECDSA algorithm, signature is in DER x9.62 encoding, SHA-1 digest is generated from input data of any size.
+
+    @constant kSecKeyAlgorithmECDSASignatureMessageX962SHA224
+    ECDSA algorithm, signature is in DER x9.62 encoding, SHA-224 digest is generated from input data of any size.
+
+    @constant kSecKeyAlgorithmECDSASignatureMessageX962SHA256
+    ECDSA algorithm, signature is in DER x9.62 encoding, SHA-256 digest is generated from input data of any size.
+
+    @constant kSecKeyAlgorithmECDSASignatureMessageX962SHA384
+    ECDSA algorithm, signature is in DER x9.62 encoding, SHA-384 digest is generated from input data of any size.
+
+    @constant kSecKeyAlgorithmECDSASignatureMessageX962SHA512
+    ECDSA algorithm, signature is in DER x9.62 encoding, SHA-512 digest is generated from input data of any size.
+
+    @constant kSecKeyAlgorithmRSAEncryptionRaw
+    Raw RSA encryption or decryption, size of data must match RSA key modulus size.  Note that direct
+    use of this algorithm without padding is cryptographically very weak, it is important to always introduce
+    some kind of padding.  Input data size must be less or equal to the key block size and returned block has always
+    the same size as block size, as returned by SecKeyGetBlockSize().
+
+    @constant kSecKeyAlgorithmRSAEncryptionPKCS1
+    RSA encryption or decryption, data is padded using PKCS#1 padding scheme.  This algorithm should be used only for
+    backward compatibility with existing protocols and data. New implementations should choose cryptographically
+    stronger algorithm instead (see kSecKeyAlgorithmRSAEncryptionOAEP).  Input data must be at most
+    "key block size - 11" bytes long and returned block has always the same size as block size, as returned
+    by SecKeyGetBlockSize().
+
+    @constant kSecKeyAlgorithmRSAEncryptionOAEPSHA1
+    RSA encryption or decryption, data is padded using OAEP padding scheme internally using SHA1. Input data must be at most
+    "key block size - 42" bytes long and returned block has always the same size as block size, as returned
+    by SecKeyGetBlockSize().  Use kSecKeyAlgorithmRSAEncryptionOAEPSHA1AESGCM to be able to encrypt and decrypt arbitrary long data.
+
+    @constant kSecKeyAlgorithmRSAEncryptionOAEPSHA224
+    RSA encryption or decryption, data is padded using OAEP padding scheme internally using SHA224. Input data must be at most
+    "key block size - 58" bytes long and returned block has always the same size as block size, as returned
+    by SecKeyGetBlockSize().  Use kSecKeyAlgorithmRSAEncryptionOAEPSHA224AESGCM to be able to encrypt and decrypt arbitrary long data.
+
+    @constant kSecKeyAlgorithmRSAEncryptionOAEPSHA256
+    RSA encryption or decryption, data is padded using OAEP padding scheme internally using SHA256. Input data must be at most
+    "key block size - 66" bytes long and returned block has always the same size as block size, as returned
+    by SecKeyGetBlockSize().  Use kSecKeyAlgorithmRSAEncryptionOAEPSHA256AESGCM to be able to encrypt and decrypt arbitrary long data.
+
+    @constant kSecKeyAlgorithmRSAEncryptionOAEPSHA384
+    RSA encryption or decryption, data is padded using OAEP padding scheme internally using SHA384. Input data must be at most
+    "key block size - 98" bytes long and returned block has always the same size as block size, as returned
+    by SecKeyGetBlockSize().  Use kSecKeyAlgorithmRSAEncryptionOAEPSHA384AESGCM to be able to encrypt and decrypt arbitrary long data.
+
+    @constant kSecKeyAlgorithmRSAEncryptionOAEPSHA512
+    RSA encryption or decryption, data is padded using OAEP padding scheme internally using SHA512. Input data must be at most
+    "key block size - 130" bytes long and returned block has always the same size as block size, as returned
+    by SecKeyGetBlockSize().  Use kSecKeyAlgorithmRSAEncryptionOAEPSHA512AESGCM to be able to encrypt and decrypt arbitrary long data.
+
+    @constant kSecKeyAlgorithmRSAEncryptionOAEPSHA1AESGCM
+    Randomly generated AES session key is encrypted by RSA with OAEP padding.  User data are encrypted using session key in GCM
+    mode with all-zero 16 bytes long IV (initialization vector).  Finally 16 byte AES-GCM tag is appended to ciphertext.
+    256bit AES key is used if RSA key is 4096bit or bigger, otherwise 128bit AES key is used.  Raw public key data is used
+    as authentication data for AES-GCM encryption.
+
+    @constant kSecKeyAlgorithmRSAEncryptionOAEPSHA224AESGCM
+    Randomly generated AES session key is encrypted by RSA with OAEP padding.  User data are encrypted using session key in GCM
+    mode with all-zero 16 bytes long IV (initialization vector).  Finally 16 byte AES-GCM tag is appended to ciphertext.
+    256bit AES key is used if RSA key is 4096bit or bigger, otherwise 128bit AES key is used.  Raw public key data is used
+    as authentication data for AES-GCM encryption.
+
+    @constant kSecKeyAlgorithmRSAEncryptionOAEPSHA256AESGCM
+    Randomly generated AES session key is encrypted by RSA with OAEP padding.  User data are encrypted using session key in GCM
+    mode with all-zero 16 bytes long IV (initialization vector).  Finally 16 byte AES-GCM tag is appended to ciphertext.
+    256bit AES key is used if RSA key is 4096bit or bigger, otherwise 128bit AES key is used.  Raw public key data is used
+    as authentication data for AES-GCM encryption.
+
+    @constant kSecKeyAlgorithmRSAEncryptionOAEPSHA384AESGCM
+    Randomly generated AES session key is encrypted by RSA with OAEP padding.  User data are encrypted using session key in GCM
+    mode with all-zero 16 bytes long IV (initialization vector).  Finally 16 byte AES-GCM tag is appended to ciphertext.
+    256bit AES key is used if RSA key is 4096bit or bigger, otherwise 128bit AES key is used.  Raw public key data is used
+    as authentication data for AES-GCM encryption.
+
+    @constant kSecKeyAlgorithmRSAEncryptionOAEPSHA512AESGCM
+    Randomly generated AES session key is encrypted by RSA with OAEP padding.  User data are encrypted using session key in GCM
+    mode with all-zero 16 bytes long IV (initialization vector).  Finally 16 byte AES-GCM tag is appended to ciphertext.
+    256bit AES key is used if RSA key is 4096bit or bigger, otherwise 128bit AES key is used.  Raw public key data is used
+    as authentication data for AES-GCM encryption.
+
+    @constant kSecKeyAlgorithmECIESEncryptionStandardX963SHA1AESGCM
+    ECIES encryption or decryption.  This algorithm does not limit the size of the message to be encrypted or decrypted.
+    Encryption is done using AES-GCM with key negotiated by kSecKeyAlgorithmECDHKeyExchangeStandardX963SHA1.  AES Key size
+    is 128bit for EC keys <=256bit and 256bit for bigger EC keys.  Ephemeral public key data is used as sharedInfo for KDF,
+    and static public key data is used as authenticationData for AES-GCM processing.  AES-GCM uses 16 bytes long TAG and
+    all-zero 16 byte long IV (initialization vector).
+
+    @constant kSecKeyAlgorithmECIESEncryptionStandardX963SHA224AESGCM
+    ECIES encryption or decryption.  This algorithm does not limit the size of the message to be encrypted or decrypted.
+    Encryption is done using AES-GCM with key negotiated by kSecKeyAlgorithmECDHKeyExchangeStandardX963SHA1.  AES Key size
+    is 128bit for EC keys <=256bit and 256bit for bigger EC keys.  Ephemeral public key data is used as sharedInfo for KDF,
+    and static public key data is used as authenticationData for AES-GCM processing.  AES-GCM uses 16 bytes long TAG and
+    all-zero 16 byte long IV (initialization vector).
+
+    @constant kSecKeyAlgorithmECIESEncryptionStandardX963SHA256AESGCM
+    ECIES encryption or decryption.  This algorithm does not limit the size of the message to be encrypted or decrypted.
+    Encryption is done using AES-GCM with key negotiated by kSecKeyAlgorithmECDHKeyExchangeStandardX963SHA1.  AES Key size
+    is 128bit for EC keys <=256bit and 256bit for bigger EC keys.  Ephemeral public key data is used as sharedInfo for KDF,
+    and static public key data is used as authenticationData for AES-GCM processing.  AES-GCM uses 16 bytes long TAG and
+    all-zero 16 byte long IV (initialization vector).
+
+    @constant kSecKeyAlgorithmECIESEncryptionStandardX963SHA384AESGCM
+    ECIES encryption or decryption.  This algorithm does not limit the size of the message to be encrypted or decrypted.
+    Encryption is done using AES-GCM with key negotiated by kSecKeyAlgorithmECDHKeyExchangeStandardX963SHA1.  AES Key size
+    is 128bit for EC keys <=256bit and 256bit for bigger EC keys.  Ephemeral public key data is used as sharedInfo for KDF,
+    and static public key data is used as authenticationData for AES-GCM processing.  AES-GCM uses 16 bytes long TAG and
+    all-zero 16 byte long IV (initialization vector).
+
+    @constant kSecKeyAlgorithmECIESEncryptionStandardX963SHA512AESGCM
+    ECIES encryption or decryption.  This algorithm does not limit the size of the message to be encrypted or decrypted.
+    Encryption is done using AES-GCM with key negotiated by kSecKeyAlgorithmECDHKeyExchangeStandardX963SHA1.  AES Key size
+    is 128bit for EC keys <=256bit and 256bit for bigger EC keys.  Ephemeral public key data is used as sharedInfo for KDF,
+    and static public key data is used as authenticationData for AES-GCM processing.  AES-GCM uses 16 bytes long TAG and
+    all-zero 16 byte long IV (initialization vector).
+
+    @constant kSecKeyAlgorithmECIESEncryptionCofactorX963SHA1AESGCM
+    ECIES encryption or decryption.  This algorithm does not limit the size of the message to be encrypted or decrypted.
+    Encryption is done using AES-GCM with key negotiated by kSecKeyAlgorithmECDHKeyExchangeCofactorX963SHA1.  AES Key size
+    is 128bit for EC keys <=256bit and 256bit for bigger EC keys.  Ephemeral public key data is used as sharedInfo for KDF,
+    and static public key data is used as authenticationData for AES-GCM processing.  AES-GCM uses 16 bytes long TAG and
+    all-zero 16 byte long IV (initialization vector).
+
+    @constant kSecKeyAlgorithmECIESEncryptionCofactorX963SHA224AESGCM
+    ECIES encryption or decryption.  This algorithm does not limit the size of the message to be encrypted or decrypted.
+    Encryption is done using AES-GCM with key negotiated by kSecKeyAlgorithmECDHKeyExchangeCofactorX963SHA1.  AES Key size
+    is 128bit for EC keys <=256bit and 256bit for bigger EC keys.  Ephemeral public key data is used as sharedInfo for KDF,
+    and static public key data is used as authenticationData for AES-GCM processing.  AES-GCM uses 16 bytes long TAG and
+    all-zero 16 byte long IV (initialization vector).
+
+    @constant kSecKeyAlgorithmECIESEncryptionCofactorX963SHA256AESGCM
+    ECIES encryption or decryption.  This algorithm does not limit the size of the message to be encrypted or decrypted.
+    Encryption is done using AES-GCM with key negotiated by kSecKeyAlgorithmECDHKeyExchangeCofactorX963SHA1.  AES Key size
+    is 128bit for EC keys <=256bit and 256bit for bigger EC keys.  Ephemeral public key data is used as sharedInfo for KDF,
+    and static public key data is used as authenticationData for AES-GCM processing.  AES-GCM uses 16 bytes long TAG and
+    all-zero 16 byte long IV (initialization vector).
+
+    @constant kSecKeyAlgorithmECIESEncryptionCofactorX963SHA384AESGCM
+    ECIES encryption or decryption.  This algorithm does not limit the size of the message to be encrypted or decrypted.
+    Encryption is done using AES-GCM with key negotiated by kSecKeyAlgorithmECDHKeyExchangeCofactorX963SHA1.  AES Key size
+    is 128bit for EC keys <=256bit and 256bit for bigger EC keys.  Ephemeral public key data is used as sharedInfo for KDF,
+    and static public key data is used as authenticationData for AES-GCM processing.  AES-GCM uses 16 bytes long TAG and
+    all-zero 16 byte long IV (initialization vector).
+
+    @constant kSecKeyAlgorithmECIESEncryptionCofactorX963SHA512AESGCM
+    ECIES encryption or decryption.  This algorithm does not limit the size of the message to be encrypted or decrypted.
+    Encryption is done using AES-GCM with key negotiated by kSecKeyAlgorithmECDHKeyExchangeCofactorX963SHA1.  AES Key size
+    is 128bit for EC keys <=256bit and 256bit for bigger EC keys.  Ephemeral public key data is used as sharedInfo for KDF,
+    and static public key data is used as authenticationData for AES-GCM processing.  AES-GCM uses 16 bytes long TAG and
+    all-zero 16 byte long IV (initialization vector).
+
+    @constant kSecKeyAlgorithmECDHKeyExchangeCofactor
+    Compute shared secret using ECDH cofactor algorithm, suitable only for kSecAttrKeyTypeECSECPrimeRandom keys.
+    This algorithm does not accept any parameters, length of output raw shared secret is given by the length of the key.
+
+    @constant kSecKeyAlgorithmECDHKeyExchangeCofactorX963SHA1
+    Compute shared secret using ECDH cofactor algorithm, suitable only for kSecAttrKeyTypeECSECPrimeRandom keys
+    and apply ANSI X9.63 KDF with SHA1 as hashing function.  Requires kSecKeyKeyExchangeParameterRequestedSize and allows
+    kSecKeyKeyExchangeParameterSharedInfo parameters to be used.
+
+    @constant kSecKeyAlgorithmECDHKeyExchangeCofactorX963SHA224
+    Compute shared secret using ECDH cofactor algorithm, suitable only for kSecAttrKeyTypeECSECPrimeRandom keys
+    and apply ANSI X9.63 KDF with SHA224 as hashing function.  Requires kSecKeyKeyExchangeParameterRequestedSize and allows
+    kSecKeyKeyExchangeParameterSharedInfo parameters to be used.
+
+    @constant kSecKeyAlgorithmECDHKeyExchangeCofactorX963SHA256
+    Compute shared secret using ECDH cofactor algorithm, suitable only for kSecAttrKeyTypeECSECPrimeRandom keys
+    and apply ANSI X9.63 KDF with SHA256 as hashing function.  Requires kSecKeyKeyExchangeParameterRequestedSize and allows
+    kSecKeyKeyExchangeParameterSharedInfo parameters to be used.
+
+    @constant kSecKeyAlgorithmECDHKeyExchangeCofactorX963SHA384
+    Compute shared secret using ECDH cofactor algorithm, suitable only for kSecAttrKeyTypeECSECPrimeRandom keys
+    and apply ANSI X9.63 KDF with SHA384 as hashing function.  Requires kSecKeyKeyExchangeParameterRequestedSize and allows
+    kSecKeyKeyExchangeParameterSharedInfo parameters to be used.
+
+    @constant kSecKeyAlgorithmECDHKeyExchangeCofactorX963SHA512
+    Compute shared secret using ECDH cofactor algorithm, suitable only for kSecAttrKeyTypeECSECPrimeRandom keys
+    and apply ANSI X9.63 KDF with SHA512 as hashing function.  Requires kSecKeyKeyExchangeParameterRequestedSize and allows
+    kSecKeyKeyExchangeParameterSharedInfo parameters to be used.
+
+    @constant kSecKeyAlgorithmECDHKeyExchangeStandard
+    Compute shared secret using ECDH algorithm without cofactor, suitable only for kSecAttrKeyTypeECSECPrimeRandom keys.
+    This algorithm does not accept any parameters, length of output raw shared secret is given by the length of the key.
+
+    @constant kSecKeyAlgorithmECDHKeyExchangeStandardX963SHA1
+    Compute shared secret using ECDH algorithm without cofactor, suitable only for kSecAttrKeyTypeECSECPrimeRandom keys
+    and apply ANSI X9.63 KDF with SHA1 as hashing function.  Requires kSecKeyKeyExchangeParameterRequestedSize and allows
+    kSecKeyKeyExchangeParameterSharedInfo parameters to be used.
+
+    @constant kSecKeyAlgorithmECDHKeyExchangeStandardX963SHA224
+    Compute shared secret using ECDH algorithm without cofactor, suitable only for kSecAttrKeyTypeECSECPrimeRandom keys
+    and apply ANSI X9.63 KDF with SHA224 as hashing function.  Requires kSecKeyKeyExchangeParameterRequestedSize and allows
+    kSecKeyKeyExchangeParameterSharedInfo parameters to be used.
+
+    @constant kSecKeyAlgorithmECDHKeyExchangeStandardX963SHA256
+    Compute shared secret using ECDH algorithm without cofactor, suitable only for kSecAttrKeyTypeECSECPrimeRandom keys
+    and apply ANSI X9.63 KDF with SHA256 as hashing function.  Requires kSecKeyKeyExchangeParameterRequestedSize and allows
+    kSecKeyKeyExchangeParameterSharedInfo parameters to be used.
+
+    @constant kSecKeyAlgorithmECDHKeyExchangeStandardX963SHA384
+    Compute shared secret using ECDH algorithm without cofactor, suitable only for kSecAttrKeyTypeECSECPrimeRandom keys
+    and apply ANSI X9.63 KDF with SHA384 as hashing function.  Requires kSecKeyKeyExchangeParameterRequestedSize and allows
+    kSecKeyKeyExchangeParameterSharedInfo parameters to be used.
+
+    @constant kSecKeyAlgorithmECDHKeyExchangeStandardX963SHA512
+    Compute shared secret using ECDH algorithm without cofactor, suitable only for kSecAttrKeyTypeECSECPrimeRandom keys
+    and apply ANSI X9.63 KDF with SHA512 as hashing function.  Requires kSecKeyKeyExchangeParameterRequestedSize and allows
+    kSecKeyKeyExchangeParameterSharedInfo parameters to be used.
   */
 
 typedef CFStringRef SecKeyAlgorithm CF_STRING_ENUM
@@ -1122,75 +1290,75 @@
 __OSX_AVAILABLE(10.12) __IOS_AVAILABLE(10.0) __TVOS_AVAILABLE(10.0) __WATCHOS_AVAILABLE(3.0);
 
 /*!
-	@function SecKeyCreateSignature
-	@abstract Given a private key and data to sign, generate a digital signature.
-	@param key Private key with which to sign.
-	@param algorithm One of SecKeyAlgorithm constants suitable to generate signature with this key.
-	@param dataToSign The data to be signed, typically the digest of the actual data.
-	@param error On error, will be populated with an error object describing the failure.
- 	See "Security Error Codes" (SecBase.h).
-	@result The signature over dataToSign represented as a CFData, or NULL on failure.
-	@discussion Computes digital signature using specified key over input data.  The operation algorithm
-	further defines the exact format of input data, operation to be performed and output signature.
+    @function SecKeyCreateSignature
+    @abstract Given a private key and data to sign, generate a digital signature.
+    @param key Private key with which to sign.
+    @param algorithm One of SecKeyAlgorithm constants suitable to generate signature with this key.
+    @param dataToSign The data to be signed, typically the digest of the actual data.
+    @param error On error, will be populated with an error object describing the failure.
+    See "Security Error Codes" (SecBase.h).
+    @result The signature over dataToSign represented as a CFData, or NULL on failure.
+    @discussion Computes digital signature using specified key over input data.  The operation algorithm
+    further defines the exact format of input data, operation to be performed and output signature.
  */
 CFDataRef _Nullable SecKeyCreateSignature(SecKeyRef key, SecKeyAlgorithm algorithm, CFDataRef dataToSign, CFErrorRef *error)
 __OSX_AVAILABLE(10.12) __IOS_AVAILABLE(10.0) __TVOS_AVAILABLE(10.0) __WATCHOS_AVAILABLE(3.0);
 
 /*!
-	@function SecKeyVerifySignature
-	@abstract Given a public key, data which has been signed, and a signature, verify the signature.
-	@param key Public key with which to verify the signature.
-	@param algorithm One of SecKeyAlgorithm constants suitable to verify signature with this key.
-	@param signedData The data over which sig is being verified, typically the digest of the actual data.
-	@param signature The signature to verify.
-	@param error On error, will be populated with an error object describing the failure.
- 	See "Security Error Codes" (SecBase.h).
-	@result True if the signature was valid, False otherwise.
-	@discussion Verifies digital signature operation using specified key and signed data.  The operation algorithm
-	further defines the exact format of input data, signature and operation to be performed.
+    @function SecKeyVerifySignature
+    @abstract Given a public key, data which has been signed, and a signature, verify the signature.
+    @param key Public key with which to verify the signature.
+    @param algorithm One of SecKeyAlgorithm constants suitable to verify signature with this key.
+    @param signedData The data over which sig is being verified, typically the digest of the actual data.
+    @param signature The signature to verify.
+    @param error On error, will be populated with an error object describing the failure.
+    See "Security Error Codes" (SecBase.h).
+    @result True if the signature was valid, False otherwise.
+    @discussion Verifies digital signature operation using specified key and signed data.  The operation algorithm
+    further defines the exact format of input data, signature and operation to be performed.
  */
 Boolean SecKeyVerifySignature(SecKeyRef key, SecKeyAlgorithm algorithm, CFDataRef signedData, CFDataRef signature, CFErrorRef *error)
 __OSX_AVAILABLE(10.12) __IOS_AVAILABLE(10.0) __TVOS_AVAILABLE(10.0) __WATCHOS_AVAILABLE(3.0);
 
 /*!
-	@function SecKeyCreateEncryptedData
-	@abstract Encrypt a block of plaintext.
-	@param key Public key with which to encrypt the data.
-	@param algorithm One of SecKeyAlgorithm constants suitable to perform encryption with this key.
-	@param plaintext The data to encrypt. The length and format of the data must conform to chosen algorithm,
-	typically be less or equal to the value returned by SecKeyGetBlockSize().
-	@param error On error, will be populated with an error object describing the failure.
- 	See "Security Error Codes" (SecBase.h).
-	@result The ciphertext represented as a CFData, or NULL on failure.
-	@discussion Encrypts plaintext data using specified key.  The exact type of the operation including the format
-	of input and output data is specified by encryption algorithm.
+    @function SecKeyCreateEncryptedData
+    @abstract Encrypt a block of plaintext.
+    @param key Public key with which to encrypt the data.
+    @param algorithm One of SecKeyAlgorithm constants suitable to perform encryption with this key.
+    @param plaintext The data to encrypt. The length and format of the data must conform to chosen algorithm,
+    typically be less or equal to the value returned by SecKeyGetBlockSize().
+    @param error On error, will be populated with an error object describing the failure.
+    See "Security Error Codes" (SecBase.h).
+    @result The ciphertext represented as a CFData, or NULL on failure.
+    @discussion Encrypts plaintext data using specified key.  The exact type of the operation including the format
+    of input and output data is specified by encryption algorithm.
  */
 CFDataRef _Nullable SecKeyCreateEncryptedData(SecKeyRef key, SecKeyAlgorithm algorithm, CFDataRef plaintext,
                                                CFErrorRef *error)
 __OSX_AVAILABLE(10.12) __IOS_AVAILABLE(10.0) __TVOS_AVAILABLE(10.0) __WATCHOS_AVAILABLE(3.0);
 
 /*!
-	@function SecKeyCreateDecryptedData
-	@abstract Decrypt a block of ciphertext.
-	@param key Private key with which to decrypt the data.
-	@param algorithm One of SecKeyAlgorithm constants suitable to perform decryption with this key.
-	@param ciphertext The data to decrypt. The length and format of the data must conform to chosen algorithm,
-	typically be less or equal to the value returned by SecKeyGetBlockSize().
-	@param error On error, will be populated with an error object describing the failure.
- 	See "Security Error Codes" (SecBase.h).
-	@result The plaintext represented as a CFData, or NULL on failure.
-	@discussion Decrypts ciphertext data using specified key.  The exact type of the operation including the format
-	of input and output data is specified by decryption algorithm.
+    @function SecKeyCreateDecryptedData
+    @abstract Decrypt a block of ciphertext.
+    @param key Private key with which to decrypt the data.
+    @param algorithm One of SecKeyAlgorithm constants suitable to perform decryption with this key.
+    @param ciphertext The data to decrypt. The length and format of the data must conform to chosen algorithm,
+    typically be less or equal to the value returned by SecKeyGetBlockSize().
+    @param error On error, will be populated with an error object describing the failure.
+    See "Security Error Codes" (SecBase.h).
+    @result The plaintext represented as a CFData, or NULL on failure.
+    @discussion Decrypts ciphertext data using specified key.  The exact type of the operation including the format
+    of input and output data is specified by decryption algorithm.
  */
 CFDataRef _Nullable SecKeyCreateDecryptedData(SecKeyRef key, SecKeyAlgorithm algorithm, CFDataRef ciphertext,
                                                CFErrorRef *error)
 __OSX_AVAILABLE(10.12) __IOS_AVAILABLE(10.0) __TVOS_AVAILABLE(10.0) __WATCHOS_AVAILABLE(3.0);
 
 /*!
-	@enum SecKeyKeyExchangeParameter SecKey Key Exchange parameters
-	@constant kSecKeyKeyExchangeParameterRequestedSize Contains CFNumberRef with requested result size in bytes.
-	@constant kSecKeyKeyExchangeParameterSharedInfo Contains CFDataRef with additional shared info
-	for KDF (key derivation function).
+    @enum SecKeyKeyExchangeParameter SecKey Key Exchange parameters
+    @constant kSecKeyKeyExchangeParameterRequestedSize Contains CFNumberRef with requested result size in bytes.
+    @constant kSecKeyKeyExchangeParameterSharedInfo Contains CFDataRef with additional shared info
+    for KDF (key derivation function).
  */
 typedef CFStringRef SecKeyKeyExchangeParameter CF_STRING_ENUM
 __OSX_AVAILABLE(10.12) __IOS_AVAILABLE(10.0) __TVOS_AVAILABLE(10.0) __WATCHOS_AVAILABLE(3.0);
@@ -1200,37 +1368,37 @@
 __OSX_AVAILABLE(10.12) __IOS_AVAILABLE(10.0) __TVOS_AVAILABLE(10.0) __WATCHOS_AVAILABLE(3.0);
 
 /*!
-	@function SecKeyCopyKeyExchangeResult
-	@abstract Perform Diffie-Hellman style of key exchange operation, optionally with additional key-derivation steps.
-	@param algorithm One of SecKeyAlgorithm constants suitable to perform this operation.
-	@param publicKey Remote party's public key.
-	@param parameters Dictionary with parameters, see SecKeyKeyExchangeParameter constants.  Used algorithm
-	determines the set of required and optional parameters to be used.
-	@param error Pointer to an error object on failure.
-	See "Security Error Codes" (SecBase.h).
-	@result Result of key exchange operation as a CFDataRef, or NULL on failure.
+    @function SecKeyCopyKeyExchangeResult
+    @abstract Perform Diffie-Hellman style of key exchange operation, optionally with additional key-derivation steps.
+    @param algorithm One of SecKeyAlgorithm constants suitable to perform this operation.
+    @param publicKey Remote party's public key.
+    @param parameters Dictionary with parameters, see SecKeyKeyExchangeParameter constants.  Used algorithm
+    determines the set of required and optional parameters to be used.
+    @param error Pointer to an error object on failure.
+    See "Security Error Codes" (SecBase.h).
+    @result Result of key exchange operation as a CFDataRef, or NULL on failure.
  */
 CFDataRef _Nullable SecKeyCopyKeyExchangeResult(SecKeyRef privateKey, SecKeyAlgorithm algorithm, SecKeyRef publicKey, CFDictionaryRef parameters, CFErrorRef *error)
 __OSX_AVAILABLE(10.12) __IOS_AVAILABLE(10.0) __TVOS_AVAILABLE(10.0) __WATCHOS_AVAILABLE(3.0);
 
 /*!
-	@enum SecKeyOperationType
- 	@abstract Defines types of cryptographic operations available with SecKey instance.
+    @enum SecKeyOperationType
+    @abstract Defines types of cryptographic operations available with SecKey instance.
 
-	@constant kSecKeyOperationTypeSign
-	Represents SecKeyCreateSignature()
+    @constant kSecKeyOperationTypeSign
+    Represents SecKeyCreateSignature()
 
-	@constant kSecKeyOperationTypeVerify
-	Represents SecKeyVerifySignature()
+    @constant kSecKeyOperationTypeVerify
+    Represents SecKeyVerifySignature()
 
-	@constant kSecKeyOperationTypeEncrypt
-	Represents SecKeyCreateEncryptedData()
+    @constant kSecKeyOperationTypeEncrypt
+    Represents SecKeyCreateEncryptedData()
 
-	@constant kSecKeyOperationTypeDecrypt
-	Represents SecKeyCreateDecryptedData()
+    @constant kSecKeyOperationTypeDecrypt
+    Represents SecKeyCreateDecryptedData()
 
-	@constant kSecKeyOperationTypeKeyExchange
-	Represents SecKeyCopyKeyExchangeResult()
+    @constant kSecKeyOperationTypeKeyExchange
+    Represents SecKeyCopyKeyExchangeResult()
  */
 typedef CF_ENUM(CFIndex, SecKeyOperationType) {
     kSecKeyOperationTypeSign        = 0,
@@ -1241,12 +1409,12 @@
 } __OSX_AVAILABLE(10.12) __IOS_AVAILABLE(10.0) __TVOS_AVAILABLE(10.0) __WATCHOS_AVAILABLE(3.0);
 
 /*!
-	@function SecKeyIsAlgorithmSupported
-	@abstract Checks whether key supports specified algorithm for specified operation.
-	@param key Key to query
-	@param operation Operation type for which the key is queried
-	@param algorithm Algorithm which is queried
-	@return True if key supports specified algorithm for specified operation, False otherwise.
+    @function SecKeyIsAlgorithmSupported
+    @abstract Checks whether key supports specified algorithm for specified operation.
+    @param key Key to query
+    @param operation Operation type for which the key is queried
+    @param algorithm Algorithm which is queried
+    @return True if key supports specified algorithm for specified operation, False otherwise.
  */
 Boolean SecKeyIsAlgorithmSupported(SecKeyRef key, SecKeyOperationType operation, SecKeyAlgorithm algorithm)
 __OSX_AVAILABLE(10.12) __IOS_AVAILABLE(10.0) __TVOS_AVAILABLE(10.0) __WATCHOS_AVAILABLE(3.0);
@@ -1254,8 +1422,6 @@
 CF_IMPLICIT_BRIDGING_DISABLED
 CF_ASSUME_NONNULL_END
 
-#if defined(__cplusplus)
-}
-#endif
+__END_DECLS
 
 #endif /* !_SECURITY_SECKEY_H_ */
diff -ruN /Applications/Xcode82.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/Security.framework/Headers/SecPolicy.h /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/Security.framework/Headers/SecPolicy.h
--- /Applications/Xcode82.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/Security.framework/Headers/SecPolicy.h	2016-10-09 19:29:38.000000000 -0400
+++ /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/Security.framework/Headers/SecPolicy.h	2017-01-16 20:17:28.000000000 -0500
@@ -22,9 +22,9 @@
  */
 
 /*!
-	@header SecPolicy
-	The functions provided in SecPolicy.h provide an interface to various
-	X.509 certificate trust policies.
+     @header SecPolicy
+     The functions provided in SecPolicy.h provide an interface to various
+     X.509 certificate trust policies.
  */
 
 #ifndef _SECURITY_SECPOLICY_H_
@@ -40,23 +40,23 @@
 CF_IMPLICIT_BRIDGING_ENABLED
 
 /*!
-	@enum Policy Constants
-	@discussion Predefined constants used to specify a policy.
-	@constant kSecPolicyAppleX509Basic
-	@constant kSecPolicyAppleSSL
-	@constant kSecPolicyAppleSMIME
-	@constant kSecPolicyAppleEAP
-	@constant kSecPolicyAppleiChat
-	@constant kSecPolicyAppleIPsec
-	@constant kSecPolicyApplePKINITClient
-	@constant kSecPolicyApplePKINITServer
-	@constant kSecPolicyAppleCodeSigning
-	@constant kSecPolicyMacAppStoreReceipt
-	@constant kSecPolicyAppleIDValidation
-	@constant kSecPolicyAppleTimeStamping
-	@constant kSecPolicyAppleRevocation
-	@constant kSecPolicyApplePassbookSigning
-	@constant kSecPolicyApplePayIssuerEncryption
+     @enum Policy Constants
+     @discussion Predefined constants used to specify a policy.
+     @constant kSecPolicyAppleX509Basic
+     @constant kSecPolicyAppleSSL
+     @constant kSecPolicyAppleSMIME
+     @constant kSecPolicyAppleEAP
+     @constant kSecPolicyAppleiChat
+     @constant kSecPolicyAppleIPsec
+     @constant kSecPolicyApplePKINITClient
+     @constant kSecPolicyApplePKINITServer
+     @constant kSecPolicyAppleCodeSigning
+     @constant kSecPolicyMacAppStoreReceipt
+     @constant kSecPolicyAppleIDValidation
+     @constant kSecPolicyAppleTimeStamping
+     @constant kSecPolicyAppleRevocation
+     @constant kSecPolicyApplePassbookSigning
+     @constant kSecPolicyApplePayIssuerEncryption
  */
 extern const CFStringRef kSecPolicyAppleX509Basic
     __OSX_AVAILABLE_STARTING(__MAC_10_7, __IPHONE_7_0);
@@ -102,7 +102,6 @@
         Additional policy values which your code can optionally set:
             kSecPolicyName      (name which must be matched)
             kSecPolicyClient    (evaluate for client, rather than server)
-            kSecPolicyRevocationFlags (only valid for a revocation policy)
             kSecPolicyRevocationFlags   (only valid for a revocation policy)
             kSecPolicyTeamIdentifier    (only valid for a Passbook signing policy)
 
@@ -182,25 +181,25 @@
     __OSX_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_2_0);
 
 /*!
-	@enum Revocation Policy Constants
-	@abstract Predefined constants which allow you to specify how revocation
-	checking will be performed for a trust evaluation.
-	@constant kSecRevocationOCSPMethod If this flag is set, perform revocation
-	checking using OCSP (Online Certificate Status Protocol).
-	@constant kSecRevocationCRLMethod If this flag is set, perform revocation
-	checking using the CRL (Certificate Revocation List) method.
-	@constant kSecRevocationPreferCRL If this flag is set, then CRL revocation
-	checking will be preferred over OCSP (by default, OCSP is preferred.)
-	Note that this flag only matters if both revocation methods are specified.
-	@constant kSecRevocationRequirePositiveResponse If this flag is set, then
-	the policy will fail unless a verified positive response is obtained. If
-	the flag is not set, revocation checking is done on a "best attempt" basis,
-	where failure to reach the server is not considered fatal.
-	@constant kSecRevocationNetworkAccessDisabled If this flag is set, then
-	no network access is performed; only locally cached replies are consulted.
-	@constant kSecRevocationUseAnyAvailableMethod Specifies that either
-	OCSP or CRL may be used, depending on the method(s) specified in the
-	certificate and the value of kSecRevocationPreferCRL.
+     @enum Revocation Policy Constants
+     @abstract Predefined constants which allow you to specify how revocation
+     checking will be performed for a trust evaluation.
+     @constant kSecRevocationOCSPMethod If this flag is set, perform revocation
+     checking using OCSP (Online Certificate Status Protocol).
+     @constant kSecRevocationCRLMethod If this flag is set, perform revocation
+     checking using the CRL (Certificate Revocation List) method.
+     @constant kSecRevocationPreferCRL If this flag is set, then CRL revocation
+     checking will be preferred over OCSP (by default, OCSP is preferred.)
+     Note that this flag only matters if both revocation methods are specified.
+     @constant kSecRevocationRequirePositiveResponse If this flag is set, then
+     the policy will fail unless a verified positive response is obtained. If
+     the flag is not set, revocation checking is done on a "best attempt" basis,
+     where failure to reach the server is not considered fatal.
+     @constant kSecRevocationNetworkAccessDisabled If this flag is set, then
+     no network access is performed; only locally cached replies are consulted.
+     @constant kSecRevocationUseAnyAvailableMethod Specifies that either
+     OCSP or CRL may be used, depending on the method(s) specified in the
+     certificate and the value of kSecRevocationPreferCRL.
  */
 CF_ENUM(CFOptionFlags) {
     kSecRevocationOCSPMethod = (1 << 0),
@@ -213,32 +212,32 @@
 };
 
 /*!
-	@function SecPolicyCreateRevocation
-	@abstract Returns a policy object for checking revocation of certificates.
-	@result A policy object. The caller is responsible for calling CFRelease
-	on this when it is no longer needed.
-	@param revocationFlags Flags to specify revocation checking options.
-	@discussion Use this function to create a revocation policy with behavior
-	specified by revocationFlags. See the "Revocation Policy Constants" section
-	for a description of these flags. Note: it is usually not necessary to
-	create a revocation policy yourself unless you wish to override default
-	system behavior (e.g. to force a particular method, or to disable
-	revocation checking entirely.)
+     @function SecPolicyCreateRevocation
+     @abstract Returns a policy object for checking revocation of certificates.
+     @result A policy object. The caller is responsible for calling CFRelease
+     on this when it is no longer needed.
+     @param revocationFlags Flags to specify revocation checking options.
+     @discussion Use this function to create a revocation policy with behavior
+     specified by revocationFlags. See the "Revocation Policy Constants" section
+     for a description of these flags. Note: it is usually not necessary to
+     create a revocation policy yourself unless you wish to override default
+     system behavior (e.g. to force a particular method, or to disable
+     revocation checking entirely.)
  */
 __nullable
 SecPolicyRef SecPolicyCreateRevocation(CFOptionFlags revocationFlags)
     __OSX_AVAILABLE_STARTING(__MAC_10_9, __IPHONE_7_0);
 
 /*!
-	@function SecPolicyCreateWithProperties
-	@abstract Returns a policy object based on an object identifier for the
-	policy type. See the "Policy Constants" section for a list of defined
-	policy object identifiers.
-	@param policyIdentifier The identifier for the desired policy type.
-	@param properties (Optional) A properties dictionary. See "Policy Value
-	Constants" for a list of currently defined property keys.
-	@result The returned policy reference, or NULL if the policy could not be
-	created.
+     @function SecPolicyCreateWithProperties
+     @abstract Returns a policy object based on an object identifier for the
+     policy type. See the "Policy Constants" section for a list of defined
+     policy object identifiers.
+     @param policyIdentifier The identifier for the desired policy type.
+     @param properties (Optional) A properties dictionary. See "Policy Value
+     Constants" for a list of currently defined property keys.
+     @result The returned policy reference, or NULL if the policy could not be
+     created.
  */
 __nullable
 SecPolicyRef SecPolicyCreateWithProperties(CFTypeRef policyIdentifier,
@@ -332,85 +331,85 @@
     __OSX_AVAILABLE_STARTING(__MAC_10_7, __IPHONE_NA);
 
 /*!
-	@function SecPolicyCreateWithOID
-	@abstract Returns a policy object based on an object identifier for the
-	policy type. See the "Policy Constants" section for a list of defined
-	policy object identifiers.
-	@param policyOID The OID of the desired policy.
-	@result The returned policy reference, or NULL if the policy could not be
-	created.
-	@discussion This function is deprecated in Mac OS X 10.9 and later;
-	use SecPolicyCreateWithProperties (or a more specific policy creation
-	function) instead.
+     @function SecPolicyCreateWithOID
+     @abstract Returns a policy object based on an object identifier for the
+     policy type. See the "Policy Constants" section for a list of defined
+     policy object identifiers.
+     @param policyOID The OID of the desired policy.
+     @result The returned policy reference, or NULL if the policy could not be
+     created.
+     @discussion This function is deprecated in Mac OS X 10.9 and later;
+     use SecPolicyCreateWithProperties (or a more specific policy creation
+     function) instead.
  */
 __nullable
 SecPolicyRef SecPolicyCreateWithOID(CFTypeRef policyOID)
     __OSX_AVAILABLE_BUT_DEPRECATED(__MAC_10_7, __MAC_10_9, __IPHONE_NA, __IPHONE_NA);
 
 /*!
-	@function SecPolicyGetOID
-	@abstract Returns a policy's object identifier.
-	@param policyRef A policy reference.
-	@param oid On return, a pointer to the policy's object identifier.
-	@result A result code. See "Security Error Codes" (SecBase.h).
-	@discussion This function is deprecated in Mac OS X 10.7 and later;
-	use SecPolicyCopyProperties instead.
+     @function SecPolicyGetOID
+     @abstract Returns a policy's object identifier.
+     @param policyRef A policy reference.
+     @param oid On return, a pointer to the policy's object identifier.
+     @result A result code. See "Security Error Codes" (SecBase.h).
+     @discussion This function is deprecated in Mac OS X 10.7 and later;
+     use SecPolicyCopyProperties instead.
  */
 OSStatus SecPolicyGetOID(SecPolicyRef policyRef, CSSM_OID *oid)
     __OSX_AVAILABLE_BUT_DEPRECATED(__MAC_10_2, __MAC_10_7, __IPHONE_NA, __IPHONE_NA);
 
 /*!
-	@function SecPolicyGetValue
-	@abstract Returns a policy's value.
-	@param policyRef A policy reference.
-	@param value On return, a pointer to the policy's value.
-	@result A result code. See "Security Error Codes" (SecBase.h).
-	@discussion This function is deprecated in Mac OS X 10.7 and later;
-	use SecPolicyCopyProperties instead.
+     @function SecPolicyGetValue
+     @abstract Returns a policy's value.
+     @param policyRef A policy reference.
+     @param value On return, a pointer to the policy's value.
+     @result A result code. See "Security Error Codes" (SecBase.h).
+     @discussion This function is deprecated in Mac OS X 10.7 and later;
+     use SecPolicyCopyProperties instead.
  */
 OSStatus SecPolicyGetValue(SecPolicyRef policyRef, CSSM_DATA *value)
     __OSX_AVAILABLE_BUT_DEPRECATED(__MAC_10_2, __MAC_10_7, __IPHONE_NA, __IPHONE_NA);
 
 /*!
-	@function SecPolicySetValue
-	@abstract Sets a policy's value.
-	@param policyRef A policy reference.
-	@param value The value to be set into the policy object, replacing any
-	previous value.
-	@result A result code. See "Security Error Codes" (SecBase.h).
-	@discussion This function is deprecated in Mac OS X 10.7 and later. Policy
-	instances should be considered read-only; in cases where your code would
-	consider changing properties of a policy, it should instead create a new
-	policy instance with the desired properties.
+     @function SecPolicySetValue
+     @abstract Sets a policy's value.
+     @param policyRef A policy reference.
+     @param value The value to be set into the policy object, replacing any
+     previous value.
+     @result A result code. See "Security Error Codes" (SecBase.h).
+     @discussion This function is deprecated in Mac OS X 10.7 and later. Policy
+     instances should be considered read-only; in cases where your code would
+     consider changing properties of a policy, it should instead create a new
+     policy instance with the desired properties.
  */
 OSStatus SecPolicySetValue(SecPolicyRef policyRef, const CSSM_DATA *value)
     __OSX_AVAILABLE_BUT_DEPRECATED(__MAC_10_2, __MAC_10_7, __IPHONE_NA, __IPHONE_NA);
 
 /*!
-	@function SecPolicySetProperties
-	@abstract Sets a policy's properties.
-	@param policyRef A policy reference.
-	@param properties A properties dictionary. See "Policy Value Constants"
-	for a list of currently defined property keys. This dictionary replaces the
-	policy's existing properties, if any. Note that the policy OID (specified
-	by kSecPolicyOid) is a read-only property of the policy and cannot be set.
-	@result A result code. See "Security Error Codes" (SecBase.h).
-	@discussion This function is deprecated in Mac OS X 10.9 and later. Policy
-	instances should be considered read-only; in cases where your code would
-	consider changing properties of a policy, it should instead create a new
-	policy instance with the desired properties.
+     @function SecPolicySetProperties
+     @abstract Sets a policy's properties.
+     @param policyRef A policy reference.
+     @param properties A properties dictionary. See "Policy Value Constants"
+     for a list of currently defined property keys. This dictionary replaces the
+     policy's existing properties, if any. Note that the policy OID (specified
+     by kSecPolicyOid) is a read-only property of the policy and cannot be set.
+     @result A result code. See "Security Error Codes" (SecBase.h).
+     @discussion This function is deprecated in Mac OS X 10.9 and later. Policy
+     instances should be considered read-only; in cases where your code would
+     consider changing properties of a policy, it should instead create a new
+     policy instance with the desired properties.
  */
 OSStatus SecPolicySetProperties(SecPolicyRef policyRef,
                                 CFDictionaryRef properties)
     __OSX_AVAILABLE_BUT_DEPRECATED(__MAC_10_7, __MAC_10_9, __IPHONE_NA, __IPHONE_NA);
 
 /*!
-	@function SecPolicyGetTPHandle
-	@abstract Returns the CSSM trust policy handle for the given policy.
-	@param policyRef A policy reference.
-	@param tpHandle On return, a pointer to a value of type CSSM_TP_HANDLE.
-	@result A result code. See "Security Error Codes" (SecBase.h).
-	@discussion This function is deprecated in Mac OS X 10.7 and later.
+     @function SecPolicyGetTPHandle
+     @abstract Returns the CSSM trust policy handle for the given policy.
+     @param policyRef A policy reference.
+     @param tpHandle On return, a pointer to a value of type CSSM_TP_HANDLE.
+     @result A result code. See "Security Error Codes" (SecBase.h).
+     @discussion This function is deprecated in Mac OS X 10.7 and later.
  */
 OSStatus SecPolicyGetTPHandle(SecPolicyRef policyRef, CSSM_TP_HANDLE *tpHandle)
     __OSX_AVAILABLE_BUT_DEPRECATED(__MAC_10_2, __MAC_10_7, __IPHONE_NA, __IPHONE_NA);
diff -ruN /Applications/Xcode82.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/Security.framework/Headers/SecRandom.h /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/Security.framework/Headers/SecRandom.h
--- /Applications/Xcode82.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/Security.framework/Headers/SecRandom.h	2016-10-09 19:29:38.000000000 -0400
+++ /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/Security.framework/Headers/SecRandom.h	2017-01-16 20:17:28.000000000 -0500
@@ -1,15 +1,15 @@
 /*
- * Copyright (c) 2007-2009,2011 Apple Inc. All Rights Reserved.
- * 
+ * Copyright (c) 2007-2009,2011-2013,2016 Apple Inc. All Rights Reserved.
+ *
  * @APPLE_LICENSE_HEADER_START@
- * 
+ *
  * This file contains Original Code and/or Modifications of Original Code
  * as defined in and that are subject to the Apple Public Source License
  * Version 2.0 (the 'License'). You may not use this file except in
  * compliance with the License. Please obtain a copy of the License at
  * http://www.opensource.apple.com/apsl/ and read it before using this
  * file.
- * 
+ *
  * The Original Code and all software distributed under the License are
  * distributed on an 'AS IS' basis, WITHOUT WARRANTY OF ANY KIND, EITHER
  * EXPRESS OR IMPLIED, AND APPLE HEREBY DISCLAIMS ALL SUCH WARRANTIES,
@@ -17,14 +17,14 @@
  * FITNESS FOR A PARTICULAR PURPOSE, QUIET ENJOYMENT OR NON-INFRINGEMENT.
  * Please see the License for the specific language governing rights and
  * limitations under the License.
- * 
+ *
  * @APPLE_LICENSE_HEADER_END@
  */
 
 /*!
-	@header SecRandom
-	The functions provided in SecRandom.h implement high-level accessors
-    to cryptographically secure random numbers.
+     @header SecRandom
+     The functions provided in SecRandom.h implement high-level accessors
+     to cryptographically secure random numbers.
 */
 
 #ifndef _SECURITY_SECRANDOM_H_
@@ -34,9 +34,7 @@
 #include <stdint.h>
 #include <sys/types.h>
 
-#if defined(__cplusplus)
-extern "C" {
-#endif
+__BEGIN_DECLS
 
 CF_ASSUME_NONNULL_BEGIN
 CF_IMPLICIT_BRIDGING_ENABLED
@@ -53,11 +51,11 @@
     __OSX_AVAILABLE_STARTING(__MAC_10_7, __IPHONE_2_0);
 
 /*!
-	@function SecRandomCopyBytes
-	@abstract Return count random bytes in *bytes, allocated by the caller.
+     @function SecRandomCopyBytes
+     @abstract Return count random bytes in *bytes, allocated by the caller.
         It is critical to check the return value for error
-	@result Return 0 on success or -1 if something went wrong, check errno
-    to find out the real error.
+     @result Return 0 on success or -1 if something went wrong, check errno
+     to find out the real error.
 */
 int SecRandomCopyBytes(SecRandomRef __nullable rnd, size_t count, uint8_t *bytes)
     __attribute__ ((warn_unused_result))
@@ -65,9 +63,7 @@
 
 CF_IMPLICIT_BRIDGING_DISABLED
 CF_ASSUME_NONNULL_END
-	
-#if defined(__cplusplus)
-}
-#endif
+
+__END_DECLS
 
 #endif /* !_SECURITY_SECRANDOM_H_ */
diff -ruN /Applications/Xcode82.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/Security.framework/Headers/SecTask.h /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/Security.framework/Headers/SecTask.h
--- /Applications/Xcode82.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/Security.framework/Headers/SecTask.h	2016-10-09 19:29:38.000000000 -0400
+++ /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/Security.framework/Headers/SecTask.h	2017-01-16 20:17:28.000000000 -0500
@@ -1,5 +1,5 @@
 /*
- * Copyright (c) 2008-2009,2011 Apple Inc. All Rights Reserved.
+ * Copyright (c) 2008,2012-2016 Apple Inc. All Rights Reserved.
  * 
  * @APPLE_LICENSE_HEADER_START@
  * 
@@ -24,14 +24,21 @@
 #ifndef _SECURITY_SECTASK_H_
 #define _SECURITY_SECTASK_H_
 
+#include <Security/SecBase.h>
+
 #include <CoreFoundation/CoreFoundation.h>
 #include <mach/message.h>
-#include <Security/SecCode.h>
 
-#if defined(__cplusplus)
-extern "C" {
+#if SEC_OS_IPHONE_INCLUDES
+#include <sys/cdefs.h>
 #endif
 
+#if SEC_OS_OSX
+#include <Security/SecCode.h>
+#endif /* SEC_OS_OSX */
+
+__BEGIN_DECLS
+
 CF_ASSUME_NONNULL_BEGIN
 CF_IMPLICIT_BRIDGING_ENABLED
 
@@ -64,6 +71,7 @@
     @abstract Create a SecTask object for the current task.
     @result The newly created SecTask object or NULL on error.  The caller must
     CFRelease the returned object.
+#ifndef LEFT
 */
 __nullable
 SecTaskRef SecTaskCreateFromSelf(CFAllocatorRef __nullable allocator);
@@ -103,26 +111,31 @@
 __nullable
 CFDictionaryRef SecTaskCopyValuesForEntitlements(SecTaskRef task, CFArrayRef entitlements, CFErrorRef *error);
 
-
-   
 /*!
     @function SecTaskCopySigningIdentifier
     @abstract Return the value of the codesigning identifier.
     @param task A previously created SecTask object
     @param error On a NULL return, this will contain a CFError describing
     the problem.  This argument may be NULL if the caller is not interested in
-    detailed errors. The caller must CFRelease the returned value.
- */
-
+    detailed errors. The caller must CFRelease the returned value
+*/
 __nullable
-CFStringRef
-SecTaskCopySigningIdentifier(SecTaskRef task, CFErrorRef *error);
+CFStringRef SecTaskCopySigningIdentifier(SecTaskRef task, CFErrorRef *error);
+
+#if SEC_OS_IPHONE
+/*!
+    @function SecTaskGetCodeSignStatus
+    @abstract Return the code sign status flags
+    @param task A previously created SecTask object
+*/
+
+uint32_t SecTaskGetCodeSignStatus(SecTaskRef task);
+#endif /* SEC_OS_IPHONE */
+
 
 CF_IMPLICIT_BRIDGING_DISABLED
 CF_ASSUME_NONNULL_END
 
-#if defined(__cplusplus)
-}
-#endif
+__END_DECLS
 
 #endif /* !_SECURITY_SECTASK_H_ */
diff -ruN /Applications/Xcode82.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/Security.framework/Headers/SecTrust.h /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/Security.framework/Headers/SecTrust.h
--- /Applications/Xcode82.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/Security.framework/Headers/SecTrust.h	2016-10-09 19:29:38.000000000 -0400
+++ /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/Security.framework/Headers/SecTrust.h	2017-01-13 20:14:31.000000000 -0500
@@ -387,9 +387,9 @@
     been evaluated.
     @param trust A reference to the trust object which has been evaluated.
     @result The certificate's public key, or NULL if it the public key could
-    not be extracted (this can happen with DSA certificate chains if the
-    parameters in the chain cannot be found).  The caller is responsible
-    for calling CFRelease on the returned key when it is no longer needed.
+    not be extracted (this can happen if the public key algorithm is not
+    supported).  The caller is responsible for calling CFRelease on the
+    returned key when it is no longer needed.
  */
 __nullable
 SecKeyRef SecTrustCopyPublicKey(SecTrustRef trust)
@@ -555,8 +555,7 @@
     @constant kSecTrustOptionImplicitAnchors Properly self-signed certs are
     treated as anchors implicitly.
  */
-typedef CF_OPTIONS(uint32_t, SecTrustOptionFlags)
-{
+typedef CF_OPTIONS(uint32_t, SecTrustOptionFlags) {
     kSecTrustOptionAllowExpired       = 0x00000001,
     kSecTrustOptionLeafIsCA           = 0x00000002,
     kSecTrustOptionFetchIssuerFromNet = 0x00000004,
diff -ruN /Applications/Xcode82.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/Security.framework/Headers/SecTrustSettings.h /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/Security.framework/Headers/SecTrustSettings.h
--- /Applications/Xcode82.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/Security.framework/Headers/SecTrustSettings.h	2016-10-09 19:29:38.000000000 -0400
+++ /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/Security.framework/Headers/SecTrustSettings.h	2017-01-16 20:17:28.000000000 -0500
@@ -1,15 +1,15 @@
 /*
- * Copyright (c) 2006,2011,2014-2015 Apple Inc. All Rights Reserved.
- * 
+ * Copyright (c) 2006,2007,2011,2012,2014-2016 Apple Inc. All Rights Reserved.
+ *
  * @APPLE_LICENSE_HEADER_START@
- * 
+ *
  * This file contains Original Code and/or Modifications of Original Code
  * as defined in and that are subject to the Apple Public Source License
  * Version 2.0 (the 'License'). You may not use this file except in
  * compliance with the License. Please obtain a copy of the License at
  * http://www.opensource.apple.com/apsl/ and read it before using this
  * file.
- * 
+ *
  * The Original Code and all software distributed under the License are
  * distributed on an 'AS IS' basis, WITHOUT WARRANTY OF ANY KIND, EITHER
  * EXPRESS OR IMPLIED, AND APPLE HEREBY DISCLAIMS ALL SUCH WARRANTIES,
@@ -17,41 +17,47 @@
  * FITNESS FOR A PARTICULAR PURPOSE, QUIET ENJOYMENT OR NON-INFRINGEMENT.
  * Please see the License for the specific language governing rights and
  * limitations under the License.
- * 
+ *
  * @APPLE_LICENSE_HEADER_END@
  */
 
-/*
- * SecTrustSettings.h - Public interface for manipulation of certificate 
- *						Trust Settings. 
- */
- 
-#ifndef	_SECURITY_SEC_TRUST_SETTINGS_H_
-#define _SECURITY_SEC_TRUST_SETTINGS_H_
+/*!
+    @header SecTrustSettings
+    The functions and data types in SecTrustSettings implement a way to
+    set and retrive trustability of certificates.
+*/
+
+#ifndef _SECURITY_SECTRUSTSETTINGS_H_
+#define _SECURITY_SECTRUSTSETTINGS_H_
 
 #include <CoreFoundation/CoreFoundation.h>
-#include <Security/cssmtype.h>
+#include <CoreFoundation/CFArray.h>
+#include <Security/SecBase.h>
+#include <Security/SecCertificate.h>
+
+#if SEC_OS_OSX
 #include <Security/SecKeychain.h>
 #include <Security/SecPolicy.h>
-#include <Security/SecCertificate.h>
+#include <Security/cssmtype.h>
+#endif /* SEC_OS_OSX */
 
-#ifdef __cplusplus
-extern "C" {
-#endif
+__BEGIN_DECLS
 
+#if SEC_OS_OSX_INCLUDES
 CF_ASSUME_NONNULL_BEGIN
+#endif
 
 /*
- * Any certificate (cert) which resides in a keychain can have associated with 
- * it a set of Trust Settings. Trust Settings specify conditions in which a 
+ * Any certificate (cert) which resides in a keychain can have associated with
+ * it a set of Trust Settings. Trust Settings specify conditions in which a
  * given cert can be trusted or explicitly distrusted. A "trusted" cert is
  * either a root (self-signed) cert that, when a cert chain verifies back to that
- * root, the entire cert chain is trusted; or a non-root cert that does not need 
- * to verify to a trusted root cert (which is normally the case when verifying a 
- * cert chain). An "explicitly distrusted" cert is one which will, when encountered 
- * during the evaluation of a cert chain, cause immediate and unconditional failure 
- * of the verify operation. 
- * 
+ * root, the entire cert chain is trusted; or a non-root cert that does not need
+ * to verify to a trusted root cert (which is normally the case when verifying a
+ * cert chain). An "explicitly distrusted" cert is one which will, when encountered
+ * during the evaluation of a cert chain, cause immediate and unconditional failure
+ * of the verify operation.
+ *
  * Trust Settings are configurable by the user; they can apply on three levels
  * (called domains):
  *
@@ -59,33 +65,35 @@
  * -- Locally administered, system-wide. Administrator privileges are required
  *    to make changes to this domain.
  * -- System. These Trust Settings are immutable and comprise the set of trusted
- *    root certificates supplied in Mac OS X. 
+ *    root certificates supplied in Mac OS X.
  *
- * Per-user Trust Settings override locally administered Trust Settings, which 
- * in turn override the System Trust Settings. 
+ * Per-user Trust Settings override locally administered Trust Settings, which
+ * in turn override the System Trust Settings.
  *
- * Each cert's Trust Settings are expressed as a CFArray which includes any 
+ * Each cert's Trust Settings are expressed as a CFArray which includes any
  * number (including zero) of CFDictionaries, each of which comprises one set of
- * Usage Constraints. Each Usage Constraints dictionary contains zero or one of 
+ * Usage Constraints. Each Usage Constraints dictionary contains zero or one of
  * each the following components:
  *
- * key = kSecTrustSettingsPolicy		value = SecPolicyRef
- * key = kSecTrustSettingsApplication	value = SecTrustedApplicationRef
- * key = kSecTrustSettingsPolicyString	value = CFString, policy-specific
- * key = kSecTrustSettingsKeyUsage		value = CFNumber, an SInt32 key usage
- * 
- * A given Usage Constraints dictionary applies to a given cert if *all* of the 
- * usage constraint components specified in the dictionary match the usage of 
- * the cert being evaluated; when this occurs, the value of the 
+ * key = kSecTrustSettingsPolicy        On OSX, value = SecPolicyRef
+                                        On iOS, value = policy OID as CFString
+ *
+ * key = kSecTrustSettingsApplication           value = SecTrustedApplicationRef
+ * key = kSecTrustSettingsPolicyString          value = CFString, policy-specific
+ * key = kSecTrustSettingsKeyUsage              value = CFNumber, an SInt32 key usage
+ *
+ * A given Usage Constraints dictionary applies to a given cert if *all* of the
+ * usage constraint components specified in the dictionary match the usage of
+ * the cert being evaluated; when this occurs, the value of the
  * kSecTrustSettingsResult entry in the dictionary, shown below, is the effective
- * trust setting for the cert. 
+ * trust setting for the cert.
  *
- * key = kSecTrustSettingsResult		value = CFNumber, an SInt32 SecTrustSettingsResult
+ * key = kSecTrustSettingsResult          value = CFNumber, an SInt32 SecTrustSettingsResult
  *
- * The overall Trust Settings of a given cert are the sum of all such Usage 
- * Constraints CFDictionaries: Trust Settings for a given usage apply if *any* 
+ * The overall Trust Settings of a given cert are the sum of all such Usage
+ * Constraints CFDictionaries: Trust Settings for a given usage apply if *any*
  * of the CFDictionaries in the cert's Trust Settings array satisfies
- * the specified usage. Thus, when a cert has multiple Usage Constraints 
+ * the specified usage. Thus, when a cert has multiple Usage Constraints
  * dictionaries in its Trust Settings array, the overall Trust Settings
  * for the cert are
  *
@@ -97,28 +105,28 @@
  *
  * Notes on the various Usage Constraints components:
  *
- * kSecTrustSettingsPolicy			Specifies a cert verification policy, e.g., SSL, 
- *									SMIME, etc.
- * kSecTrustSettingsApplication 	Specifies the application performing the cert 
- *									verification.
- * kSecTrustSettingsPolicyString 	Policy-specific. For the SMIME policy, this is 
- *									an email address. 
- *									For the SSL policy, this is a host name.
- * kSecTrustSettingsKeyUsage		A bitfield indicating key operations (sign, 
- *									encrypt, etc.) for which this Usage Constraint 
- *									apply. Values are defined below as the 
- *									SecTrustSettingsKeyUsage enum. 
- * kSecTrustSettingsResult			The resulting trust value. If not present this has a
- *									default of kSecTrustSettingsResultTrustRoot, meaning 
- *								 	"trust this root cert". Other legal values are:
- *									kSecTrustSettingsResultTrustAsRoot : trust non-root
- *										cert as if it were a trusted root. 
- *									kSecTrustSettingsResultDeny : explicitly distrust this
- *										cert. 
- *									kSecTrustSettingsResultUnspecified : neither trust nor
- *										distrust; can be used to specify an "Allowed error" 
- *										(see below) without assigning trust to a specific 
- *										cert. 
+ * kSecTrustSettingsPolicy          Specifies a cert verification policy, e.g., SSL,
+ *                                  SMIME, etc, using Policy Constants
+ * kSecTrustSettingsApplication     Specifies the application performing the cert
+ *                                  verification.
+ * kSecTrustSettingsPolicyString    Policy-specific. For the SMIME policy, this is
+ *                                  an email address.
+ *                                  For the SSL policy, this is a host name.
+ * kSecTrustSettingsKeyUsage        A bitfield indicating key operations (sign,
+ *                                  encrypt, etc.) for which this Usage Constraint
+ *                                  apply. Values are defined below as the
+ *                                  SecTrustSettingsKeyUsage enum.
+ * kSecTrustSettingsResult          The resulting trust value. If not present this has a
+ *                                  default of kSecTrustSettingsResultTrustRoot, meaning
+ *                                  "trust this root cert". Other legal values are:
+ *                                  kSecTrustSettingsResultTrustAsRoot : trust non-root
+ *                                      cert as if it were a trusted root.
+ *                                  kSecTrustSettingsResultDeny : explicitly distrust this
+ *                                      cert.
+ *                                  kSecTrustSettingsResultUnspecified : neither trust nor
+ *                                      distrust; can be used to specify an "Allowed error"
+ *                                      (see below) without assigning trust to a specific
+ *                                      cert.
  *
  * Another optional component in a Usage Constraints dictionary is a CSSM_RETURN
  * which, if encountered during certificate verification, is ignored for that
@@ -127,196 +135,184 @@
  * an Allowed Error value causes that error to always be allowed when the cert
  * is being evaluated.
  *
- * The "allowed error" entry in a Usage Constraints dictionary is formatted 
+ * The "allowed error" entry in a Usage Constraints dictionary is formatted
  * as follows:
- * 
- * key = kSecTrustSettingsAllowedError	value = CFNumber, an SInt32 CSSM_RETURN 
+ *
+ * key = kSecTrustSettingsAllowedError     value = CFNumber, an SInt32 CSSM_RETURN
  *
  * Note that if kSecTrustSettingsResult value of kSecTrustSettingsResultUnspecified
- * is *not* present for a Usage Constraints dictionary with no Usage 
- * Constraints, the default of kSecTrustSettingsResultTrustRoot is assumed. To 
- * specify a kSecTrustSettingsAllowedError without explicitly trusting (or 
- * distrusting) the associated cert, specify kSecTrustSettingsResultUnspecified 
- * for the kSecTrustSettingsResult component. 
- *
- * Note that an empty Trust Settings array means "always trust this cert, 
- * with a resulting kSecTrustSettingsResult of kSecTrustSettingsResultTrustRoot". 
- * An empty Trust Settings array is definitely not the same as *no* Trust 
- * Settings, which means "this cert must be verified to a known trusted cert". 
+ * is *not* present for a Usage Constraints dictionary with no Usage
+ * Constraints, the default of kSecTrustSettingsResultTrustRoot is assumed. To
+ * specify a kSecTrustSettingsAllowedError without explicitly trusting (or
+ * distrusting) the associated cert, specify kSecTrustSettingsResultUnspecified
+ * for the kSecTrustSettingsResult component.
+ *
+ * Note that an empty Trust Settings array means "always trust this cert,
+ * with a resulting kSecTrustSettingsResult of kSecTrustSettingsResultTrustRoot".
+ * An empty Trust Settings array is definitely not the same as *no* Trust
+ * Settings, which means "this cert must be verified to a known trusted cert".
  *
  * Note the distinction between kSecTrustSettingsResultTrustRoot and
- * kSecTrustSettingsResultTrustAsRoot; the former can only be applied to 
- * root (self-signed) certs; the latter can only be applied to non-root 
+ * kSecTrustSettingsResultTrustAsRoot; the former can only be applied to
+ * root (self-signed) certs; the latter can only be applied to non-root
  * certs. This also means that an empty TrustSettings array for a non-root
  * cert is invalid, since the default value for kSecTrustSettingsResult is
- * kSecTrustSettingsResultTrustRoot, which is invalid for a non-root cert. 
+ * kSecTrustSettingsResultTrustRoot, which is invalid for a non-root cert.
  *
  * Authentication
  * --------------
- * 
- * When making changes to the per-user Trust Settings, the user will be 
- * prompted with an alert panel asking for authentication via user name a 
- * password (or other credentials normally used for login). This means 
- * that it is not possible to modify per-user Trust Settings when not 
- * running in a GUI environment (i.e. the user is not logged in via 
- * Loginwindow). 
- * 
- * When making changes to the system-wide Trust Settings, the user will be 
- * prompted with an alert panel asking for an administrator's name and 
+ *
+ * When making changes to the per-user Trust Settings, the user will be
+ * prompted with an alert panel asking for authentication via user name a
+ * password (or other credentials normally used for login). This means
+ * that it is not possible to modify per-user Trust Settings when not
+ * running in a GUI environment (i.e. the user is not logged in via
+ * Loginwindow).
+ *
+ * When making changes to the system-wide Trust Settings, the user will be
+ * prompted with an alert panel asking for an administrator's name and
  * password, unless the calling process is running as root in which case
  * no futher authentication is needed.
  */
- 
+
 /*
  * The keys in one Usage Constraints dictionary.
  */
-#define kSecTrustSettingsPolicy			CFSTR("kSecTrustSettingsPolicy")
-#define kSecTrustSettingsApplication	CFSTR("kSecTrustSettingsApplication")
-#define kSecTrustSettingsPolicyString	CFSTR("kSecTrustSettingsPolicyString")
-#define kSecTrustSettingsKeyUsage		CFSTR("kSecTrustSettingsKeyUsage")
-#define kSecTrustSettingsAllowedError	CFSTR("kSecTrustSettingsAllowedError")
-#define kSecTrustSettingsResult			CFSTR("kSecTrustSettingsResult")
+#define kSecTrustSettingsPolicy         CFSTR("kSecTrustSettingsPolicy")
+#define kSecTrustSettingsApplication    CFSTR("kSecTrustSettingsApplication")
+#define kSecTrustSettingsPolicyString   CFSTR("kSecTrustSettingsPolicyString")
+#define kSecTrustSettingsKeyUsage       CFSTR("kSecTrustSettingsKeyUsage")
+#define kSecTrustSettingsAllowedError   CFSTR("kSecTrustSettingsAllowedError")
+#define kSecTrustSettingsResult         CFSTR("kSecTrustSettingsResult")
 
-/* 
+/*
  * Key usage bits, the value for Usage Constraints key kSecTrustSettingsKeyUsage.
  */
-typedef CF_OPTIONS(uint32, SecTrustSettingsKeyUsage) {
-	/* sign/verify data */
-	kSecTrustSettingsKeyUseSignature		= 0x00000001,	
-	/* bulk encryption */
-	kSecTrustSettingsKeyUseEnDecryptData	= 0x00000002,	
-	/* key wrap/unwrap */
-	kSecTrustSettingsKeyUseEnDecryptKey		= 0x00000004,	
-	/* sign/verify cert */
-	kSecTrustSettingsKeyUseSignCert			= 0x00000008,	
-	/* sign/verify CRL and OCSP */
-	kSecTrustSettingsKeyUseSignRevocation	= 0x00000010,	
-	/* key exchange, e.g., Diffie-Hellman */
-	kSecTrustSettingsKeyUseKeyExchange		= 0x00000020,	
-	/* any usage (the default if this value is not specified) */
-	kSecTrustSettingsKeyUseAny				= 0xffffffff	
+typedef CF_OPTIONS(uint32_t, SecTrustSettingsKeyUsage) {
+     /* sign/verify data */
+     kSecTrustSettingsKeyUseSignature       = 0x00000001,
+     /* bulk encryption */
+     kSecTrustSettingsKeyUseEnDecryptData   = 0x00000002,
+     /* key wrap/unwrap */
+     kSecTrustSettingsKeyUseEnDecryptKey    = 0x00000004,
+     /* sign/verify cert */
+     kSecTrustSettingsKeyUseSignCert        = 0x00000008,
+     /* sign/verify CRL and OCSP */
+     kSecTrustSettingsKeyUseSignRevocation  = 0x00000010,
+     /* key exchange, e.g., Diffie-Hellman */
+     kSecTrustSettingsKeyUseKeyExchange     = 0x00000020,
+     /* any usage (the default if this value is not specified) */
+     kSecTrustSettingsKeyUseAny             = 0xffffffff
 };
 
-/*
- * The effective Trust Setting result.
- */
-typedef CF_ENUM(uint32, SecTrustSettingsResult) {
-	kSecTrustSettingsResultInvalid = 0,		/* Never valid in a Trust Settings array or 
-											 * in an API call. */
-	kSecTrustSettingsResultTrustRoot,		/* Root cert is explicitly trusted */
-	kSecTrustSettingsResultTrustAsRoot,		/* Non-root cert is explicitly trusted */
-	kSecTrustSettingsResultDeny,			/* Cert is explicitly distrusted */
-	kSecTrustSettingsResultUnspecified		/* Neither trusted nor distrusted; evaluation
-											 * proceeds as usual */
+/*!
+    @enum SecTrustSettingsResult
+    @abstract Result of a trust settings evaluation.
+*/
+typedef CF_ENUM(uint32_t, SecTrustSettingsResult) {
+     kSecTrustSettingsResultInvalid = 0,   /* Never valid in a Trust Settings array or
+                                            * in an API call. */
+     kSecTrustSettingsResultTrustRoot,     /* Root cert is explicitly trusted */
+     kSecTrustSettingsResultTrustAsRoot,   /* Non-root cert is explicitly trusted */
+     kSecTrustSettingsResultDeny,          /* Cert is explicitly distrusted */
+     kSecTrustSettingsResultUnspecified    /* Neither trusted nor distrusted; evaluation
+                                            * proceeds as usual */
 };
 
-/* 
- * Specify user, local administrator, or system domain Trust Settings. 
+/*
+ * Specify user, local administrator, or system domain Trust Settings.
  * Note that kSecTrustSettingsDomainSystem settings are read-only, even by
- * root.  
+ * root.
  */
-typedef CF_ENUM(uint32, SecTrustSettingsDomain) {
-	kSecTrustSettingsDomainUser = 0,
-	kSecTrustSettingsDomainAdmin,
-	kSecTrustSettingsDomainSystem
+typedef CF_ENUM(uint32_t, SecTrustSettingsDomain) {
+     kSecTrustSettingsDomainUser = 0,
+     kSecTrustSettingsDomainAdmin,
+     kSecTrustSettingsDomainSystem
 };
 
 /*
- * SecCertificateRef value indicating the default Root Certificate Trust Settings 
- * for a given domain. When evaluating Trust Settings for a root cert in 
- * a given domain, *and* no matching explicit Trust Settings exists for the 
- * root cert in questions, *and* default Root Cert Trust Settings exist
- * in that domain which matches the evaluation condition, then the 
- * SecTrustSettingsResult for that default Trust Setting (if not 
- * kSecTrustSettingsResultUnspecified) will apply. 
- *
- * This can be used e.g. by a system administrator to explicitly distrust all
- * of the root certs in the (immutable) system domain for a specific policy. 
- *
- * This const is passed as the 'SecCertificateRef certRef' argument to 
- * SecTrustSettingsCopyTrustSettings(), SecTrustSettingsSetTrustSettings(),
- * and SecTrustSettingsRemoveTrustSettings(), and 
- * SecTrustSettingsCopyModificationDate(). 
+ * This constant is deprecated and ineffective as of macOS 10.12.
+ * Please discontinue use.
  */
-#define kSecTrustSettingsDefaultRootCertSetting		((SecCertificateRef)-1)
+#define kSecTrustSettingsDefaultRootCertSetting          ((SecCertificateRef)-1)
 
-/* 
+#if SEC_OS_OSX_INCLUDES
+/*
  * Obtain Trust Settings for specified cert.
- * Caller must CFRelease() the returned CFArray. 
+ * Caller must CFRelease() the returned CFArray.
  * Returns errSecItemNotFound if no Trust settings exist for the cert.
  */
 OSStatus SecTrustSettingsCopyTrustSettings(
-	SecCertificateRef		certRef, 
-	SecTrustSettingsDomain	domain,	
-	CFArrayRef * __nonnull CF_RETURNS_RETAINED trustSettings);	/* RETURNED */
+     SecCertificateRef          certRef,
+     SecTrustSettingsDomain     domain,
+     CFArrayRef * __nonnull CF_RETURNS_RETAINED trustSettings);     /* RETURNED */
 
-/* 
+/*
  * Specify Trust Settings for specified cert. If specified cert
- * already has Trust Settings in the specified domain, they will 
+ * already has Trust Settings in the specified domain, they will
  * be replaced.
  * The trustSettingsDictOrArray parameter is either a CFDictionary,
- * a CFArray of them, or NULL. NULL indicates "always trust this 
- * root cert regardless of usage". 
+ * a CFArray of them, or NULL. NULL indicates "always trust this
+ * root cert regardless of usage".
  */
 OSStatus SecTrustSettingsSetTrustSettings(
-	SecCertificateRef		certRef, 
-	SecTrustSettingsDomain	domain,	
-	CFTypeRef __nullable	trustSettingsDictOrArray);
+     SecCertificateRef          certRef,
+     SecTrustSettingsDomain     domain,
+     CFTypeRef __nullable     trustSettingsDictOrArray);
 
 /*
- * Delete Trust Settings for specified cert. 
+ * Delete Trust Settings for specified cert.
  * Returns errSecItemNotFound if no Trust settings exist for the cert.
  */
 OSStatus SecTrustSettingsRemoveTrustSettings(
-	SecCertificateRef		certRef, 
-	SecTrustSettingsDomain	domain);	
+     SecCertificateRef          certRef,
+     SecTrustSettingsDomain     domain);
 
-/* 
- * Obtain an array of all certs which have Trust Settings in the 
+/*
+ * Obtain an array of all certs which have Trust Settings in the
  * specified domain. Elements in the returned certArray are
- * SecCertificateRefs. 
+ * SecCertificateRefs.
  * Caller must CFRelease() the returned array.
  * Returns errSecNoTrustSettings if no trust settings exist
- * for the specified domain. 
+ * for the specified domain.
  */
 OSStatus SecTrustSettingsCopyCertificates(
-	SecTrustSettingsDomain	domain,		
-	CFArrayRef * __nullable CF_RETURNS_RETAINED certArray);
+     SecTrustSettingsDomain     domain,
+     CFArrayRef * __nullable CF_RETURNS_RETAINED certArray);
 
-/* 
+/*
  * Obtain the time at which a specified cert's Trust Settings
- * were last modified. Caller must CFRelease the result. 
- * Returns errSecItemNotFound if no Trust Settings exist for specified 
- * cert and domain. 
+ * were last modified. Caller must CFRelease the result.
+ * Returns errSecItemNotFound if no Trust Settings exist for specified
+ * cert and domain.
  */
 OSStatus SecTrustSettingsCopyModificationDate(
-	SecCertificateRef		certRef, 
-	SecTrustSettingsDomain	domain,
-	CFDateRef * __nonnull CF_RETURNS_RETAINED modificationDate);	/* RETURNED */
+     SecCertificateRef          certRef,
+     SecTrustSettingsDomain     domain,
+     CFDateRef * __nonnull CF_RETURNS_RETAINED modificationDate);     /* RETURNED */
 
 /*
- * Obtain an external, portable representation of the specified 
- * domain's TrustSettings. Caller must CFRelease the returned data. 
+ * Obtain an external, portable representation of the specified
+ * domain's TrustSettings. Caller must CFRelease the returned data.
  * Returns errSecNoTrustSettings if no trust settings exist
- * for the specified domain. 
+ * for the specified domain.
  */
 OSStatus SecTrustSettingsCreateExternalRepresentation(
-	SecTrustSettingsDomain	domain,
-	CFDataRef * __nonnull CF_RETURNS_RETAINED trustSettings);
+     SecTrustSettingsDomain     domain,
+     CFDataRef * __nonnull CF_RETURNS_RETAINED trustSettings);
 
 /*
  * Import trust settings, obtained via SecTrustSettingsCreateExternalRepresentation,
- * into the specified domain. 
+ * into the specified domain.
  */
 OSStatus SecTrustSettingsImportExternalRepresentation(
-	SecTrustSettingsDomain	domain,
-	CFDataRef				trustSettings);
+     SecTrustSettingsDomain     domain,
+     CFDataRef                    trustSettings);
 
 CF_ASSUME_NONNULL_END
 
-#ifdef __cplusplus
-}
-#endif
+#endif /* SEC_OS_OSX_INCLUDES */
 
-#endif	/* _SECURITY_SEC_TRUST_SETTINGS_H_ */
+__END_DECLS
 
+#endif /* _SECURITY_SECTRUSTSETTINGS_H_ */
diff -ruN /Applications/Xcode82.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/Security.framework/Headers/SecureDownload.h /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/Security.framework/Headers/SecureDownload.h
--- /Applications/Xcode82.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/Security.framework/Headers/SecureDownload.h	2016-05-03 18:21:23.000000000 -0400
+++ /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/Security.framework/Headers/SecureDownload.h	2017-01-16 20:17:28.000000000 -0500
@@ -111,11 +111,11 @@
 	@function SecureDownloadCreateWithTicket
 	@abstract Create a SecureDownloadRef for use during the Secure Download process.
 	@param ticket The download ticket.
-	@param setupCallback Called before trust is verified for each signer of the ticket.
+	@param setup Called before trust is verified for each signer of the ticket.
 						 This allows the user to modify the SecTrustRef if needed
 						 (see the SecTrust documentation).  Returns a SecureDownloadTrustCallbackResult (see).
 	@param setupContext User defined.  Passed as a parameter to the setupCallback.
-	@param evaluateCallback Called after SecTrustEvaluate has been called for a
+	@param evaluate Called after SecTrustEvaluate has been called for a
 							signer if the result was not trusted. This allows
 							the developer to query the user as to whether or not
 							to trust the signer.  Returns a SecTrustResultType
@@ -160,7 +160,6 @@
 	@function SecureDownloadCopyCreationDate
 	@abstract Return the date the downlooad ticket was created.
 	@param downloadRef A SecureDownloadRef instance.
-	@param name On output, the creation date.
 	@result A result code.
 */
 
@@ -170,7 +169,7 @@
 	@function SecureDownloadGetDownloadSize
 	@abstract Return the size of the expected download.
 	@param downloadRef A SecureDownloadRef instance.
-	@param size On output, the size of the download.
+	@param downloadSize On output, the size of the download.
 	@result A result code.  See "Security Error Codes" (SecBase.h).
 */
 
diff -ruN /Applications/Xcode82.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/Security.framework/Headers/Security.h /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/Security.framework/Headers/Security.h
--- /Applications/Xcode82.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/Security.framework/Headers/Security.h	2016-10-09 19:29:38.000000000 -0400
+++ /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/Security.framework/Headers/Security.h	2017-01-16 20:17:28.000000000 -0500
@@ -1,15 +1,15 @@
 /*
- * Copyright (c) 2000-2011,2013-2014 Apple Inc. All Rights Reserved.
- * 
+ * Copyright (c) 2000-2011,2012,2013-2014,2016 Apple Inc. All Rights Reserved.
+ *
  * @APPLE_LICENSE_HEADER_START@
- * 
+ *
  * This file contains Original Code and/or Modifications of Original Code
  * as defined in and that are subject to the Apple Public Source License
  * Version 2.0 (the 'License'). You may not use this file except in
  * compliance with the License. Please obtain a copy of the License at
  * http://www.opensource.apple.com/apsl/ and read it before using this
  * file.
- * 
+ *
  * The Original Code and all software distributed under the License are
  * distributed on an 'AS IS' basis, WITHOUT WARRANTY OF ANY KIND, EITHER
  * EXPRESS OR IMPLIED, AND APPLE HEREBY DISCLAIMS ALL SUCH WARRANTIES,
@@ -17,10 +17,33 @@
  * FITNESS FOR A PARTICULAR PURPOSE, QUIET ENJOYMENT OR NON-INFRINGEMENT.
  * Please see the License for the specific language governing rights and
  * limitations under the License.
- * 
+ *
  * @APPLE_LICENSE_HEADER_END@
  */
 
+#ifndef _SECURITY_H_
+#define _SECURITY_H_
+
+#include <Security/SecBase.h>
+#include <Security/SecCertificate.h>
+#include <Security/SecIdentity.h>
+#include <Security/SecAccessControl.h>
+#include <Security/SecItem.h>
+#include <Security/SecKey.h>
+#include <Security/SecPolicy.h>
+#include <Security/SecRandom.h>
+#include <Security/SecImportExport.h>
+#include <Security/SecTrust.h>
+
+#if SEC_OS_IPHONE
+#include <Security/SecSharedCredential.h>
+#endif
+
+#if SEC_OS_OSX_INCLUDES
+#include <Security/AuthSession.h>
+#endif
+
+#if SEC_OS_OSX
 /* CDSA */
 #include <Security/cssmconfig.h>
 #include <Security/cssmapple.h>
@@ -49,26 +72,16 @@
 #include <Security/x509defs.h>
 
 /* Security */
-#include <Security/SecBase.h>
 #include <Security/SecAccess.h>
-#include <Security/SecAccessControl.h>
 #include <Security/SecACL.h>
-#include <Security/SecCertificate.h>
 #include <Security/SecCertificateOIDs.h>
-#include <Security/SecIdentity.h>
 #include <Security/SecIdentitySearch.h>
-#include <Security/SecItem.h>
-#include <Security/SecKey.h>
 #include <Security/SecKeychain.h>
 #include <Security/SecKeychainItem.h>
 #include <Security/SecKeychainSearch.h>
-#include <Security/SecPolicy.h>
 #include <Security/SecPolicySearch.h>
-#include <Security/SecTrust.h>
 #include <Security/SecTrustedApplication.h>
 #include <Security/SecTrustSettings.h>
-#include <Security/SecImportExport.h>
-#include <Security/SecRandom.h>
 
 /* Code Signing */
 #include <Security/SecStaticCode.h>
@@ -104,3 +117,6 @@
 /* DER */
 #include <Security/oids.h>
 
+#endif // SEC_OS_OSX
+
+#endif // _SECURITY_H_
diff -ruN /Applications/Xcode82.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/Security.framework/Headers/SecurityFeatures.h /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/Security.framework/Headers/SecurityFeatures.h
--- /Applications/Xcode82.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/Security.framework/Headers/SecurityFeatures.h	2016-10-09 19:32:17.000000000 -0400
+++ /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/Security.framework/Headers/SecurityFeatures.h	1969-12-31 19:00:00.000000000 -0500
@@ -1,35 +0,0 @@
-/*
- * Copyright (c) 2015 Apple Inc. All Rights Reserved.
- *
- * @APPLE_LICENSE_HEADER_START@
- *
- * This file contains Original Code and/or Modifications of Original Code
- * as defined in and that are subject to the Apple Public Source License
- * Version 2.0 (the 'License'). You may not use this file except in
- * compliance with the License. Please obtain a copy of the License at
- * http://www.opensource.apple.com/apsl/ and read it before using this
- * file.
- *
- * The Original Code and all software distributed under the License are
- * distributed on an 'AS IS' basis, WITHOUT WARRANTY OF ANY KIND, EITHER
- * EXPRESS OR IMPLIED, AND APPLE HEREBY DISCLAIMS ALL SUCH WARRANTIES,
- * INCLUDING WITHOUT LIMITATION, ANY WARRANTIES OF MERCHANTABILITY,
- * FITNESS FOR A PARTICULAR PURPOSE, QUIET ENJOYMENT OR NON-INFRINGEMENT.
- * Please see the License for the specific language governing rights and
- * limitations under the License.
- *
- * @APPLE_LICENSE_HEADER_END@
- */
-
-/*
- * What features are enabled for this platform, used so that
- * header files can be shared between the the different platforms
- */
-
-#ifndef SECURITY_SECURITY_FEATURES_H
-#define SECURITY_SECURITY_FEATURES_H 1
-
-#define SECURITY_LEGACY_CSSM 1
-#define SECURITY_LEGACY_SECURE_TRANSPORT 1
-
-#endif /* SECURITY_SECURITY_FEATURES_H */
diff -ruN /Applications/Xcode82.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/Security.framework/Headers/certextensions.h /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/Security.framework/Headers/certextensions.h
--- /Applications/Xcode82.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/Security.framework/Headers/certextensions.h	2016-10-09 19:29:38.000000000 -0400
+++ /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/Security.framework/Headers/certextensions.h	2017-01-16 20:17:28.000000000 -0500
@@ -1,15 +1,15 @@
 /*
- * Copyright (c) 2000-2004,2011,2014 Apple Inc. All Rights Reserved.
- * 
+ * Copyright (c) 2000-2009,2011,2012,2014,2016 Apple Inc. All Rights Reserved.
+ *
  * @APPLE_LICENSE_HEADER_START@
- * 
+ *
  * This file contains Original Code and/or Modifications of Original Code
  * as defined in and that are subject to the Apple Public Source License
  * Version 2.0 (the 'License'). You may not use this file except in
  * compliance with the License. Please obtain a copy of the License at
  * http://www.opensource.apple.com/apsl/ and read it before using this
  * file.
- * 
+ *
  * The Original Code and all software distributed under the License are
  * distributed on an 'AS IS' basis, WITHOUT WARRANTY OF ANY KIND, EITHER
  * EXPRESS OR IMPLIED, AND APPLE HEREBY DISCLAIMS ALL SUCH WARRANTIES,
@@ -17,7 +17,7 @@
  * FITNESS FOR A PARTICULAR PURPOSE, QUIET ENJOYMENT OR NON-INFRINGEMENT.
  * Please see the License for the specific language governing rights and
  * limitations under the License.
- * 
+ *
  * @APPLE_LICENSE_HEADER_END@
  *
  * CertExtensions.h -- X.509 Cert Extensions as C structs
@@ -26,38 +26,48 @@
 #ifndef	_CERT_EXTENSIONS_H_
 #define _CERT_EXTENSIONS_H_
 
-#include <Security/cssmtype.h>
+#include <Security/SecBase.h>
 
+#if SEC_OS_OSX
+
+#include <Security/cssmtype.h>
 #pragma clang diagnostic push
 #pragma clang diagnostic ignored "-Wdeprecated-declarations"
 
+#else /* SEC_OS_IPHONE */
+
+#include <stdbool.h>
+#include <libDER/libDER.h>
+
+#endif /* SEC_OS_IPHONE */
+
 /***
- *** Structs for declaring extension-specific data. 
+ *** Structs for declaring extension-specific data.
  ***/
 
 /*
- * GeneralName, used in AuthorityKeyID, SubjectAltName, and 
- * IssuerAltName. 
+ * GeneralName, used in AuthorityKeyID, SubjectAltName, and
+ * IssuerAltName.
  *
  * For now, we just provide explicit support for the types which are
  * represented as IA5Strings, OIDs, and octet strings. Constructed types
  * such as EDIPartyName and x400Address are not explicitly handled
  * right now and must be encoded and decoded by the caller. (See exception
- * for Name and OtherName, below). In those cases the CE_GeneralName.name.Data field 
- * represents the BER contents octets; CE_GeneralName.name.Length is the 
- * length of the contents; the tag of the field is not needed - the BER 
- * encoding uses context-specific implicit tagging. The berEncoded field 
- * is set to CSSM_TRUE in these case. Simple types have berEncoded = CSSM_FALSE. 
+ * for Name and OtherName, below). In those cases the SecECGeneralName.name.Data / CE_GeneralName.name.Data field
+ * represents the BER contents octets; SecCEGeneralName.name.Length / CE_GeneralName.name.Length is the
+ * length of the contents; the tag of the field is not needed - the BER
+ * encoding uses context-specific implicit tagging. The berEncoded field
+ * is set to true / CSSM_TRUE in these case. Simple types have berEncoded = false / CSSM_FALSE.
  *
  * In the case of a GeneralName in the form of a Name, we parse the Name
  * into a CSSM_X509_NAME and place a pointer to the CSSM_X509_NAME in the
- * CE_GeneralName.name.Data field. CE_GeneralName.name.Length is set to 
- * sizeof(CSSM_X509_NAME). In this case berEncoded is false. 
+ * CE_GeneralName.name.Data field. SecCEGeneralName.name.Length / CE_GeneralName.name.Length is set to
+ * sizeof(CSSM_X509_NAME). In this case berEncoded is false.
  *
  * In the case of a GeneralName in the form of a OtherName, we parse the fields
- * into a CE_OtherName and place a pointer to the CE_OtherName in the
- * CE_GeneralName.name.Data field. CE_GeneralName.name.Length is set to 
- * sizeof(CE_OtherName). In this case berEncoded is false. 
+ * into a CE_OtherName and place a pointer to the SecCEOtherName / CE_OtherName in the
+ * SecCEGeneralName.name.Data / CE_GeneralName.name.Data field. SecCEGeneralName.name.Length / CE_GeneralName.name.Length is set to
+ * sizeof(SecCEOtherName) / sizeof(CE_OtherName). In this case berEncoded is false.
  *
  *      GeneralNames ::= SEQUENCE SIZE (1..MAX) OF GeneralName
  *
@@ -80,6 +90,7 @@
  *           nameAssigner            [0]     DirectoryString OPTIONAL,
  *           partyName               [1]     DirectoryString }
  */
+#if SEC_OS_OSX
 typedef enum __CE_GeneralNameType {
 	GNT_OtherName = 0,
 	GNT_RFC822Name,
@@ -92,6 +103,24 @@
 	GNT_RegisteredID
 } CE_GeneralNameType;
 
+#elif SEC_OS_IPHONE
+
+typedef enum {
+	GNT_OtherName = 0,
+	GNT_RFC822Name,
+	GNT_DNSName,
+	GNT_X400Address,
+	GNT_DirectoryName,
+	GNT_EdiPartyName,
+	GNT_URI,
+	GNT_IPAddress,
+	GNT_RegisteredID
+} SecCEGeneralNameType;
+
+#endif /* SEC_OS_IPHONE */
+
+#if SEC_OS_OSX
+
 typedef struct __CE_OtherName {
 	CSSM_OID				typeId;
 	CSSM_DATA				value;		// unparsed, BER-encoded
@@ -100,13 +129,33 @@
 typedef struct __CE_GeneralName {
 	CE_GeneralNameType		nameType;	// GNT_RFC822Name, etc.
 	CSSM_BOOL				berEncoded;
-	CSSM_DATA				name; 
+	CSSM_DATA				name;
 } CE_GeneralName DEPRECATED_IN_MAC_OS_X_VERSION_10_7_AND_LATER;
 
 typedef struct __CE_GeneralNames {
 	uint32					numNames;
-	CE_GeneralName			*generalName;		
-} CE_GeneralNames DEPRECATED_IN_MAC_OS_X_VERSION_10_7_AND_LATER;	
+	CE_GeneralName			*generalName;
+} CE_GeneralNames DEPRECATED_IN_MAC_OS_X_VERSION_10_7_AND_LATER;
+
+#elif SEC_OS_IPHONE
+
+typedef struct {
+	DERItem                 typeId;
+	DERItem                 value;		// unparsed, BER-encoded
+} SecCEOtherName;
+
+typedef struct {
+	SecCEGeneralNameType		nameType;	// GNT_RFC822Name, etc.
+	bool                    berEncoded;
+	DERItem                 name;
+} SecCEGeneralName;
+
+typedef struct {
+	uint32_t					numNames;
+	SecCEGeneralName			*generalName;
+} SecCEGeneralNames;
+
+#endif /* SEC_OS_IPHONE */
 
 /*
  * id-ce-authorityKeyIdentifier OBJECT IDENTIFIER ::=  { id-ce 35 }
@@ -120,6 +169,7 @@
  *
  * CSSM OID = CSSMOID_AuthorityKeyIdentifier
  */
+#if SEC_OS_OSX
 typedef struct __CE_AuthorityKeyID {
 	CSSM_BOOL			keyIdentifierPresent;
 	CSSM_DATA			keyIdentifier;
@@ -128,6 +178,16 @@
 	CSSM_BOOL			serialNumberPresent;
 	CSSM_DATA			serialNumber;
 } CE_AuthorityKeyID DEPRECATED_IN_MAC_OS_X_VERSION_10_7_AND_LATER;
+#elif SEC_OS_IPHONE
+typedef struct {
+	bool                keyIdentifierPresent;
+	DERItem             keyIdentifier;
+	bool                generalNamesPresent;
+	SecCEGeneralNames		*generalNames;
+	bool                serialNumberPresent;
+	DERItem             serialNumber;
+} SecCEAuthorityKeyID;
+#endif /* SEC_OS_IPHONE */
 
 /*
  * id-ce-subjectKeyIdentifier OBJECT IDENTIFIER ::=  { id-ce 14 }
@@ -135,7 +195,11 @@
  *
  * CSSM OID = CSSMOID_SubjectKeyIdentifier
  */
+#if SEC_OS_OSX
 typedef CSSM_DATA CE_SubjectKeyID DEPRECATED_IN_MAC_OS_X_VERSION_10_7_AND_LATER;
+#elif SEC_OS_IPHONE
+typedef DERItem SecCESubjectKeyID;
+#endif /* SEC_OS_IPHONE */
 
 /*
  * id-ce-keyUsage OBJECT IDENTIFIER ::=  { id-ce 15 }
@@ -154,17 +218,33 @@
  * CSSM OID = CSSMOID_KeyUsage
  *
  */
+#if SEC_OS_OSX
 typedef uint16 CE_KeyUsage DEPRECATED_IN_MAC_OS_X_VERSION_10_7_AND_LATER;
+#elif SEC_OS_IPHONE
+typedef uint16_t SecCEKeyUsage;
+#endif /* SEC_OS_IPHONE */
 
+#if SEC_OS_OSX
 #define CE_KU_DigitalSignature	0x8000
 #define CE_KU_NonRepudiation	0x4000
 #define CE_KU_KeyEncipherment	0x2000
 #define CE_KU_DataEncipherment	0x1000
 #define CE_KU_KeyAgreement		0x0800
-#define CE_KU_KeyCertSign	 	0x0400
+#define CE_KU_KeyCertSign		0x0400
 #define CE_KU_CRLSign			0x0200
-#define CE_KU_EncipherOnly	 	0x0100
-#define CE_KU_DecipherOnly	 	0x0080
+#define CE_KU_EncipherOnly		0x0100
+#define CE_KU_DecipherOnly		0x0080
+#else /* SEC_OS_IPHONE */
+#define SecCEKU_DigitalSignature	0x8000
+#define SecCEKU_NonRepudiation	0x4000
+#define SecCEKU_KeyEncipherment	0x2000
+#define SecCEKU_DataEncipherment	0x1000
+#define SecCEKU_KeyAgreement		0x0800
+#define SecCEKU_KeyCertSign		0x0400
+#define SecCEKU_CRLSign			0x0200
+#define SecCEKU_EncipherOnly		0x0100
+#define SecCEKU_DecipherOnly	 0x0080
+#endif /* SEC_OS_IPHONE */
 
 /*
  *  id-ce-cRLReason OBJECT IDENTIFIER ::= { id-ce 21 }
@@ -184,8 +264,13 @@
  * CSSM OID = CSSMOID_CrlReason
  *
  */
+#if SEC_OS_OSX
 typedef uint32 CE_CrlReason DEPRECATED_IN_MAC_OS_X_VERSION_10_7_AND_LATER;
+#elif SEC_OS_IPHONE
+typedef uint32_t SecCECrlReason;
+#endif /* SEC_OS_IPHONE */
 
+#if SEC_OS_OSX
 #define CE_CR_Unspecified			0
 #define CE_CR_KeyCompromise			1
 #define CE_CR_CACompromise			2
@@ -193,7 +278,17 @@
 #define CE_CR_Superseded			4
 #define CE_CR_CessationOfOperation	5
 #define CE_CR_CertificateHold		6
-#define CE_CR_RemoveFromCRL	 		8
+#define CE_CR_RemoveFromCRL			8
+#elif SEC_OS_IPHONE
+#define SecCECR_Unspecified			0
+#define SecCECR_KeyCompromise			1
+#define SecCECR_CACompromise			2
+#define SecCECR_AffiliationChanged	3
+#define SecCECR_Superseded			4
+#define SecCECR_CessationOfOperation	5
+#define SecCECR_CertificateHold		6
+#define SecCECR_RemoveFromCRL			8
+#endif /* SEC_OS_IPHONE */
 
 /*
  * id-ce-subjectAltName OBJECT IDENTIFIER ::=  { id-ce 17 }
@@ -214,11 +309,20 @@
  *
  * CSSM OID = CSSMOID_ExtendedKeyUsage
  */
+#if SEC_OS_OSX
 typedef struct __CE_ExtendedKeyUsage {
 	uint32			numPurposes;
 	CSSM_OID_PTR	purposes;		// in Intel pre-encoded format
 } CE_ExtendedKeyUsage;
 
+#elif SEC_OS_IPHONE
+
+typedef struct {
+	uint32_t		numPurposes;
+	DERItem         *purposes;		// in Intel pre-encoded format
+} SecCEExtendedKeyUsage;
+#endif /* SEC_OS_IPHONE */
+
 /*
  * id-ce-basicConstraints OBJECT IDENTIFIER ::=  { id-ce 19 }
  *
@@ -228,11 +332,32 @@
  *
  * CSSM OID = CSSMOID_BasicConstraints
  */
+#if SEC_OS_OSX
 typedef struct __CE_BasicConstraints {
 	CSSM_BOOL			cA;
 	CSSM_BOOL			pathLenConstraintPresent;
 	uint32				pathLenConstraint;
-} CE_BasicConstraints DEPRECATED_IN_MAC_OS_X_VERSION_10_7_AND_LATER;	
+} CE_BasicConstraints DEPRECATED_IN_MAC_OS_X_VERSION_10_7_AND_LATER;
+
+#elif SEC_OS_IPHONE
+
+typedef struct {
+	bool                present;
+	bool                critical;
+	bool                isCA;
+	bool                pathLenConstraintPresent;
+	uint32_t			pathLenConstraint;
+} SecCEBasicConstraints;
+
+typedef struct {
+	bool                present;
+	bool                critical;
+	bool                requireExplicitPolicyPresent;
+	uint32_t			requireExplicitPolicy;
+	bool                inhibitPolicyMappingPresent;
+	uint32_t			inhibitPolicyMapping;
+} SecCEPolicyConstraints;
+#endif /* SEC_OS_IPHONE */
 
 /*
  * id-ce-certificatePolicies OBJECT IDENTIFIER ::=  { id-ce 32 }
@@ -248,7 +373,7 @@
  *
  *   PolicyQualifierInfo ::= SEQUENCE {
  *        policyQualifierId  PolicyQualifierId,
- *        qualifier          ANY DEFINED BY policyQualifierId } 
+ *        qualifier          ANY DEFINED BY policyQualifierId }
  *
  *   -- policyQualifierIds for Internet policy qualifiers
  *
@@ -282,13 +407,63 @@
  *
  * We only support down to the level of Qualifier, and then only the CPSuri
  * choice. UserNotice is transmitted to and from this library as a raw
- * CSSM_DATA containing the BER-encoded UserNotice sequence. 
+ * CSSM_DATA containing the BER-encoded UserNotice sequence.
  */
+#if SEC_OS_OSX
 
 typedef struct __CE_PolicyQualifierInfo {
 	CSSM_OID	policyQualifierId;			// CSSMOID_QT_CPS, CSSMOID_QT_UNOTICE
 	CSSM_DATA	qualifier;					// CSSMOID_QT_CPS: IA5String contents
+
+#elif SEC_OS_IPHONE
+#if 0
+typedef struct {
+	DERItem     policyQualifierId;			// CSSMOID_QT_CPS, CSSMOID_QT_UNOTICE
+	DERItem     qualifier;					// CSSMOID_QT_CPS: IA5String contents
+} SecCEPolicyQualifierInfo;
+#endif
+
+typedef struct {
+    DERItem policyIdentifier;
+    DERItem policyQualifiers;
+} SecCEPolicyInformation;
+
+typedef struct {
+	bool                    present;
+	bool                    critical;
+	size_t                  numPolicies;			// size of *policies;
+	SecCEPolicyInformation  *policies;
+} SecCECertificatePolicies;
+
+typedef struct {
+    DERItem issuerDomainPolicy;
+    DERItem subjectDomainPolicy;
+} SecCEPolicyMapping;
+
+/*
+   PolicyMappings ::= SEQUENCE SIZE (1..MAX) OF SEQUENCE {
+        issuerDomainPolicy      CertPolicyId,
+        subjectDomainPolicy     CertPolicyId }
+*/
+typedef struct {
+	bool                present;
+	bool                critical;
+	size_t            numMappings;			// size of *mappings;
+	SecCEPolicyMapping  *mappings;
+} SecCEPolicyMappings;
+
+/*
+     InhibitAnyPolicy ::= SkipCerts
+     SkipCerts ::= INTEGER (0..MAX)
+*/
+typedef struct {
+    bool             present;
+    bool             critical;
+    uint32_t         skipCerts;
+} SecCEInhibitAnyPolicy;
+#endif /* SEC_OS_IPHONE */
 											// CSSMOID_QT_UNOTICE : Sequence contents
+#if SEC_OS_OSX
 } CE_PolicyQualifierInfo DEPRECATED_IN_MAC_OS_X_VERSION_10_7_AND_LATER;
 
 typedef struct __CE_PolicyInformation {
@@ -346,7 +521,7 @@
  *
  * CSSM OID = CSSMOID_CrlDistributionPoints
  */
- 
+
 /*
  * Note that this looks similar to CE_CrlReason, but that's an enum and this
  * is an OR-able bit string.
@@ -376,7 +551,7 @@
 
 /*
  * The top-level CRLDistributionPoint.
- * All fields are optional; NULL pointers indicate absence. 
+ * All fields are optional; NULL pointers indicate absence.
  */
 typedef struct __CE_CRLDistributionPoint {
 	CE_DistributionPointName			*distPointName;
@@ -390,7 +565,7 @@
 	CE_CRLDistributionPoint				*distPoints;
 } CE_CRLDistPointsSyntax DEPRECATED_IN_MAC_OS_X_VERSION_10_7_AND_LATER;
 
-/* 
+/*
  * Authority Information Access and Subject Information Access.
  *
  * CSSM OID = CSSMOID_AuthorityInfoAccess
@@ -398,7 +573,7 @@
  *
  * SubjAuthInfoAccessSyntax  ::=
  *		SEQUENCE SIZE (1..MAX) OF AccessDescription
- * 
+ *
  * AccessDescription  ::=  SEQUENCE {
  *		accessMethod          OBJECT IDENTIFIER,
  *		accessLocation        GeneralName  }
@@ -417,29 +592,29 @@
  * Qualified Certificate Statement support, per RFC 3739.
  *
  * First, NameRegistrationAuthorities, a component of
- * SemanticsInformation; it's the same as a GeneralNames - 
- * a sequence of GeneralName. 
+ * SemanticsInformation; it's the same as a GeneralNames -
+ * a sequence of GeneralName.
  */
 typedef CE_GeneralNames CE_NameRegistrationAuthorities DEPRECATED_IN_MAC_OS_X_VERSION_10_7_AND_LATER;
 
 /*
  * SemanticsInformation, identified as the qcType field
  * of a CE_QC_Statement for statementId value id-qcs-pkixQCSyntax-v2.
- * Both fields optional; at least one must be present. 
+ * Both fields optional; at least one must be present.
  */
 typedef struct __CE_SemanticsInformation {
-	CSSM_OID							*semanticsIdentifier;	
+	CSSM_OID							*semanticsIdentifier;
 	CE_NameRegistrationAuthorities		*nameRegistrationAuthorities;
 } CE_SemanticsInformation DEPRECATED_IN_MAC_OS_X_VERSION_10_7_AND_LATER;
 
-/* 
- * One Qualified Certificate Statement. 
- * The statementId OID is required; zero or one of {semanticsInfo, 
- * otherInfo} can be valid, depending on the value of statementId. 
- * For statementId id-qcs-pkixQCSyntax-v2 (CSSMOID_OID_QCS_SYNTAX_V2), 
+/*
+ * One Qualified Certificate Statement.
+ * The statementId OID is required; zero or one of {semanticsInfo,
+ * otherInfo} can be valid, depending on the value of statementId.
+ * For statementId id-qcs-pkixQCSyntax-v2 (CSSMOID_OID_QCS_SYNTAX_V2),
  * the semanticsInfo field may be present; otherwise, DER-encoded
  * information may be present in otherInfo. Both semanticsInfo and
- * otherInfo are optional. 
+ * otherInfo are optional.
  */
 typedef struct __CE_QC_Statement {
 	CSSM_OID							statementId;
@@ -495,7 +670,7 @@
 	CE_CrlDistReasonFlags		onlySomeReasons;
 	CSSM_BOOL					indirectCrlPresent;
 	CSSM_BOOL					indirectCrl;
-} CE_IssuingDistributionPoint DEPRECATED_IN_MAC_OS_X_VERSION_10_7_AND_LATER; 
+} CE_IssuingDistributionPoint DEPRECATED_IN_MAC_OS_X_VERSION_10_7_AND_LATER;
 
 /*
  * NameConstraints
@@ -640,6 +815,10 @@
 	CSSM_BOOL				critical;
 } CE_DataAndType DEPRECATED_IN_MAC_OS_X_VERSION_10_7_AND_LATER;
 
+#endif /* SEC_OS_OSX */
+
+#if SEC_OS_OSX
 #pragma clang diagnostic pop
+#endif
 
 #endif	/* _CERT_EXTENSIONS_H_ */
diff -ruN /Applications/Xcode82.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/Security.framework/Headers/cssmapi.h /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/Security.framework/Headers/cssmapi.h
--- /Applications/Xcode82.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/Security.framework/Headers/cssmapi.h	2016-05-03 18:21:23.000000000 -0400
+++ /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/Security.framework/Headers/cssmapi.h	2017-01-16 20:17:28.000000000 -0500
@@ -431,7 +431,7 @@
 /* --------------------------------------------------------------------------
 	CSSM_GetKeyAcl has been deprecated in 10.7 and later.  
 	If the key in question is in a keychain then the ACL for the key can be 
-	aquired by using the SecItemCopyMatching API specifically 
+	acquired by using the SecItemCopyMatching API specifically
 	kSecReturnAttributes with a value of kCFBooleanTrue.  In the attributes
 	dictionary is kSecAttrAccess key with a value of a SecAccessRef. With
 	a SecAccessRef the ACL for the key can be gotten using either the
@@ -460,7 +460,7 @@
 /* --------------------------------------------------------------------------
 	CSSM_GetKeyOwner has been deprecated in 10.7 and later.  
 	If the key in question is in a keychain then the ACL for the key can be 
-	aquired by using the SecItemCopyMatching API specifically 
+	acquired by using the SecItemCopyMatching API specifically
 	kSecReturnAttributes with a value of kCFBooleanTrue.  In the attributes
 	dictionary is kSecAttrAccess key with a value of a SecAccessRef. With
 	a SecAccessRef the ACL for the key can be gotten using either the
diff -ruN /Applications/Xcode82.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/Security.framework/Headers/cssmapple.h /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/Security.framework/Headers/cssmapple.h
--- /Applications/Xcode82.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/Security.framework/Headers/cssmapple.h	2016-10-09 19:29:38.000000000 -0400
+++ /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/Security.framework/Headers/cssmapple.h	2017-01-16 20:17:28.000000000 -0500
@@ -1,5 +1,5 @@
 /*
- * Copyright (c) 2000-2015 Apple Inc. All Rights Reserved.
+ * Copyright (c) 2000-2016 Apple Inc. All Rights Reserved.
  *
  * @APPLE_LICENSE_HEADER_START@
  *
@@ -26,12 +26,16 @@
 #ifndef _CSSMAPPLE_H_
 #define _CSSMAPPLE_H_  1
 
+#include <Security/SecBase.h>
+
+#if SEC_OS_OSX_INCLUDES
 #include <Security/cssmerr.h>
 #include <Security/cssmtype.h>
 #include <Security/x509defs.h>			/* for CSSM_APPLE_TP_CERT_REQUEST fields */
 #include <Security/certextensions.h>	/* ditto */
 #include <sys/types.h>					/* for the BSD *_t types */
 #include <stdbool.h>
+#endif /* SEC_OS_OSX */
 
 #ifdef __cplusplus
 extern "C" {
@@ -40,6 +44,7 @@
 #pragma clang diagnostic push
 #pragma clang diagnostic ignored "-Wdeprecated-declarations"
 
+#if SEC_OS_OSX
 /* Guids for standard Apple addin modules. */
 
 /* CSSM itself: {87191ca0-0fc9-11d4-849a-000502b52122} */
@@ -1041,6 +1046,8 @@
  * Same number of these as in the cert group in Evidence[1].
  */
 
+#endif /* SEC_OS_OSX */
+
 /* First, an array of bits indicating various status of the cert. */
 typedef uint32 CSSM_TP_APPLE_CERT_STATUS;
 enum
@@ -1077,8 +1084,14 @@
 	CSSM_DL_DB_HANDLE			DlDbHandle;
 	CSSM_DB_UNIQUE_RECORD_PTR	UniqueRecord;
 
+#if SEC_OS_IPHONE
+    /* CRLReason code if cert is revoked */
+    sint32                      CrlReason;
+#endif /* SEC_OS_IPHONE */
 } CSSM_TP_APPLE_EVIDENCE_INFO;
 
+#if SEC_OS_OSX
+
 /*
  * CSSM_TP_VERIFY_CONTEXT_RESULT.Evidence[0], basically defines which version/flavor
  * of remaining evidence is.
@@ -1168,7 +1181,6 @@
 #define kSystemKeychainName		"System.keychain"
 #define kSystemKeychainDir		"/Library/Keychains/"
 #define kSystemUnlockFile		"/var/db/SystemKey"
-	
 
 /*
  * CSSM ACL tags used to store partition/integrity data in ACLs
@@ -1191,6 +1203,8 @@
 #define errSecErrnoBase			100000
 #define errSecErrnoLimit		100255
 
+#endif /* SEC_OS_OSX */
+
 #pragma clang diagnostic pop
 
 #ifdef	__cplusplus
diff -ruN /Applications/Xcode82.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/Security.framework/Headers/oidsbase.h /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/Security.framework/Headers/oidsbase.h
--- /Applications/Xcode82.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/Security.framework/Headers/oidsbase.h	2016-10-09 19:29:38.000000000 -0400
+++ /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/Security.framework/Headers/oidsbase.h	2017-01-16 20:17:28.000000000 -0500
@@ -30,6 +30,10 @@
 extern "C" {
 #endif
 
+#define SECASN1OID_DEF(NAME, VALUE, ARGS...) \
+static const uint8_t _##NAME[] = { VALUE, ## ARGS }; \
+const SecAsn1Oid NAME = { sizeof(_##NAME), (uint8_t *)_##NAME }
+
 /* Intel CSSM */
 
 #define INTEL 96, 134, 72, 1, 134, 248, 77
@@ -496,6 +500,12 @@
 #define NETSCAPE_CERT_POLICY		NETSCAPE_BASE_OID, 0x04
 #define NETSCAPE_CERT_POLICY_LENGTH	NETSCAPE_BASE_OID_LEN + 1
 
+/* Google OIDs: 1.3.6.1.4.1.11129.  */
+#define GOOGLE_BASE_OID             OID_DOD, 0x01, 0x04, 0x01, 0xD6, 0x79
+#define GOOGLE_BASE_OID_LEN         OID_DOD_LEN + 5
+#define GOOGLE_EMBEDDED_SCT_OID     GOOGLE_BASE_OID, 0x02, 0x04, 0x02
+#define GOOGLE_OCSP_SCT_OID         GOOGLE_BASE_OID, 0x02, 0x04, 0x05
+
 /*
  * Domain Component OID
  */

```