# Security.framework
https://github.com/xamarin/xamarin-macios/pull/6867

``` diff
diff -ruN /tmp/16603-10181/Security.framework/Headers/CMSDecoder.h /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Security.framework/Headers/CMSDecoder.h
--- /tmp/16603-10181/Security.framework/Headers/CMSDecoder.h	2019-07-29 14:46:56.000000000 -0400
+++ /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Security.framework/Headers/CMSDecoder.h	2019-07-25 17:55:33.000000000 -0400
@@ -68,7 +68,7 @@
  * Create a CMSDecoder. Result must eventually be freed via CFRelease().
  */
 OSStatus CMSDecoderCreate(CMSDecoderRef * __nonnull CF_RETURNS_RETAINED cmsDecoderOut)	/* RETURNED */
-    __API_AVAILABLE(macos(10.5)) API_UNAVAILABLE(ios, tvos, watchos, uikitformac);
+    __API_AVAILABLE(macos(10.5)) API_UNAVAILABLE(ios, tvos, watchos, macCatalyst);
 
 /*
  * Feed raw bytes of the message to be decoded into the decoder. Can be called
@@ -80,7 +80,7 @@
     CMSDecoderRef		cmsDecoder,
     const void			*msgBytes,
     size_t				msgBytesLen)
-    __API_AVAILABLE(macos(10.5)) API_UNAVAILABLE(ios, tvos, watchos, uikitformac);
+    __API_AVAILABLE(macos(10.5)) API_UNAVAILABLE(ios, tvos, watchos, macCatalyst);
 
 /*
  * Indicate that no more CMSDecoderUpdateMessage() calls are forthcoming;
@@ -89,7 +89,7 @@
  * message.
  */
 OSStatus CMSDecoderFinalizeMessage(CMSDecoderRef cmsDecoder)
-    __API_AVAILABLE(macos(10.5)) API_UNAVAILABLE(ios, tvos, watchos, uikitformac);
+    __API_AVAILABLE(macos(10.5)) API_UNAVAILABLE(ios, tvos, watchos, macCatalyst);
 
 /*
  * A signed CMS message optionally includes the data which was signed. If the
@@ -105,7 +105,7 @@
 OSStatus CMSDecoderSetDetachedContent(
     CMSDecoderRef		cmsDecoder,
     CFDataRef			detachedContent)
-    __API_AVAILABLE(macos(10.5)) API_UNAVAILABLE(ios, tvos, watchos, uikitformac);
+    __API_AVAILABLE(macos(10.5)) API_UNAVAILABLE(ios, tvos, watchos, macCatalyst);
 
 /*
  * Obtain the detached content specified in CMSDecoderSetDetachedContent().
@@ -115,7 +115,7 @@
 OSStatus CMSDecoderCopyDetachedContent(
     CMSDecoderRef		cmsDecoder,
     CFDataRef * __nonnull CF_RETURNS_RETAINED detachedContentOut)	/* RETURNED */
-    __API_AVAILABLE(macos(10.5)) API_UNAVAILABLE(ios, tvos, watchos, uikitformac);
+    __API_AVAILABLE(macos(10.5)) API_UNAVAILABLE(ios, tvos, watchos, macCatalyst);
 
 #if SEC_OS_OSX
 /*
@@ -125,7 +125,7 @@
 OSStatus CMSDecoderSetSearchKeychain(
     CMSDecoderRef        cmsDecoder,
     CFTypeRef            keychainOrArray)
-    API_DEPRECATED_WITH_REPLACEMENT("SecKeychainSetSearchList",macos(10.5, 10.13)) API_UNAVAILABLE(ios, watchos, tvos, uikitformac);
+    API_DEPRECATED_WITH_REPLACEMENT("SecKeychainSetSearchList",macos(10.5, 10.13)) API_UNAVAILABLE(ios, watchos, tvos, macCatalyst);
 #endif // SEC_OS_OSX
 
 /*
@@ -136,7 +136,7 @@
 OSStatus CMSDecoderGetNumSigners(
     CMSDecoderRef		cmsDecoder,
     size_t				*numSignersOut)	/* RETURNED */
-    __API_AVAILABLE(macos(10.5)) API_UNAVAILABLE(ios, tvos, watchos, uikitformac);
+    __API_AVAILABLE(macos(10.5)) API_UNAVAILABLE(ios, tvos, watchos, macCatalyst);
 
 /*
  * Obtain the status of a CMS message's signature. A CMS message can
@@ -220,7 +220,7 @@
     CMSSignerStatus * __nullable signerStatusOut,               /* optional; RETURNED */
     SecTrustRef * __nullable CF_RETURNS_RETAINED secTrustOut,   /* optional; RETURNED */
     OSStatus * __nullable certVerifyResultCodeOut)              /* optional; RETURNED */
-    __API_AVAILABLE(macos(10.5)) API_UNAVAILABLE(ios, tvos, watchos, uikitformac);
+    __API_AVAILABLE(macos(10.5)) API_UNAVAILABLE(ios, tvos, watchos, macCatalyst);
 
 /*
  * Obtain the email address of signer 'signerIndex' of a CMS message, if
@@ -235,7 +235,7 @@
     CMSDecoderRef		cmsDecoder,
     size_t				signerIndex,
     CFStringRef	* __nonnull CF_RETURNS_RETAINED signerEmailAddressOut)	/* RETURNED */
-    __API_AVAILABLE(macos(10.5)) API_UNAVAILABLE(ios, tvos, watchos, uikitformac);
+    __API_AVAILABLE(macos(10.5)) API_UNAVAILABLE(ios, tvos, watchos, macCatalyst);
 
 /*
  * Obtain the certificate of signer 'signerIndex' of a CMS message, if
@@ -250,7 +250,7 @@
     CMSDecoderRef		cmsDecoder,
     size_t				signerIndex,
     SecCertificateRef * __nonnull CF_RETURNS_RETAINED signerCertOut)    /* RETURNED */
-    __API_AVAILABLE(macos(10.5)) API_UNAVAILABLE(ios, tvos, watchos, uikitformac);
+    __API_AVAILABLE(macos(10.5)) API_UNAVAILABLE(ios, tvos, watchos, macCatalyst);
 
 /*
  * Determine whether a CMS message was encrypted. Returns TRUE if so, FALSE if not.
@@ -262,7 +262,7 @@
 OSStatus CMSDecoderIsContentEncrypted(
     CMSDecoderRef		cmsDecoder,
     Boolean				*isEncryptedOut)
-    __API_AVAILABLE(macos(10.5)) API_UNAVAILABLE(ios, tvos, watchos, uikitformac);
+    __API_AVAILABLE(macos(10.5)) API_UNAVAILABLE(ios, tvos, watchos, macCatalyst);
 
 /*
  * Obtain the eContentType OID for a SignedData's EncapsulatedContentType, if
@@ -274,7 +274,7 @@
 OSStatus CMSDecoderCopyEncapsulatedContentType(
    CMSDecoderRef		cmsDecoder,
    CFDataRef * __nonnull CF_RETURNS_RETAINED eContentTypeOut)  /* RETURNED */
-    __API_AVAILABLE(macos(10.5)) API_UNAVAILABLE(ios, tvos, watchos, uikitformac);
+    __API_AVAILABLE(macos(10.5)) API_UNAVAILABLE(ios, tvos, watchos, macCatalyst);
 
 /*
  * Obtain an array of all of the certificates in a message. Elements of the
@@ -287,7 +287,7 @@
 OSStatus CMSDecoderCopyAllCerts(
     CMSDecoderRef		cmsDecoder,
     CFArrayRef * __nonnull CF_RETURNS_RETAINED certsOut)    /* RETURNED */
-    __API_AVAILABLE(macos(10.5)) API_UNAVAILABLE(ios, tvos, watchos, uikitformac);
+    __API_AVAILABLE(macos(10.5)) API_UNAVAILABLE(ios, tvos, watchos, macCatalyst);
 
 /*
  * Obtain the actual message content (payload), if any. If the message was
@@ -298,7 +298,7 @@
 OSStatus CMSDecoderCopyContent(
     CMSDecoderRef		cmsDecoder,
     CFDataRef * __nonnull CF_RETURNS_RETAINED contentOut)	/* RETURNED */
-    __API_AVAILABLE(macos(10.5)) API_UNAVAILABLE(ios, tvos, watchos, uikitformac);
+    __API_AVAILABLE(macos(10.5)) API_UNAVAILABLE(ios, tvos, watchos, macCatalyst);
 
 /*
  * Obtain the signing time of signer 'signerIndex' of a CMS message, if
@@ -314,7 +314,7 @@
     CMSDecoderRef		cmsDecoder,
     size_t				signerIndex,
     CFAbsoluteTime      *signingTime)			/* RETURNED */
-    __API_AVAILABLE(macos(10.8)) API_UNAVAILABLE(ios, tvos, watchos, uikitformac);
+    __API_AVAILABLE(macos(10.8)) API_UNAVAILABLE(ios, tvos, watchos, macCatalyst);
 
 /*
  * Obtain the timestamp of signer 'signerIndex' of a CMS message, if
@@ -330,7 +330,7 @@
     CMSDecoderRef		cmsDecoder,
     size_t				signerIndex,
     CFAbsoluteTime      *timestamp)			/* RETURNED */
-    API_AVAILABLE(macos(10.8)) API_UNAVAILABLE(ios, watchos, tvos, uikitformac);
+    API_AVAILABLE(macos(10.8)) API_UNAVAILABLE(ios, watchos, tvos, macCatalyst);
 
 /*
  * Obtain the timestamp of signer 'signerIndex' of a CMS message, if
@@ -347,7 +347,7 @@
     CFTypeRef __nullable timeStampPolicy,
     size_t				signerIndex,        /* usually 0 */
     CFAbsoluteTime      *timestamp)			/* RETURNED */
-    API_AVAILABLE(macos(10.10)) API_UNAVAILABLE(ios, watchos, tvos, uikitformac);
+    API_AVAILABLE(macos(10.10)) API_UNAVAILABLE(ios, watchos, tvos, macCatalyst);
 
 /*
  * Obtain an array of the certificates in a timestamp response. Elements of the
@@ -365,7 +365,7 @@
     CMSDecoderRef		cmsDecoder,
     size_t				signerIndex,                            /* usually 0 */
     CFArrayRef * __nonnull CF_RETURNS_RETAINED certificateRefs) /* RETURNED */
-    API_AVAILABLE(macos(10.8)) API_UNAVAILABLE(ios, watchos, tvos, uikitformac);
+    API_AVAILABLE(macos(10.8)) API_UNAVAILABLE(ios, watchos, tvos, macCatalyst);
 
 CF_ASSUME_NONNULL_END
 
diff -ruN /tmp/16603-10181/Security.framework/Headers/CMSEncoder.h /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Security.framework/Headers/CMSEncoder.h
--- /tmp/16603-10181/Security.framework/Headers/CMSEncoder.h	2019-07-29 14:46:56.000000000 -0400
+++ /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Security.framework/Headers/CMSEncoder.h	2019-07-25 17:55:34.000000000 -0400
@@ -62,13 +62,13 @@
 typedef struct CF_BRIDGED_TYPE(id) _CMSEncoder *CMSEncoderRef;
 
 CFTypeID CMSEncoderGetTypeID(void)
-    __API_AVAILABLE(macos(10.5)) API_UNAVAILABLE(ios, tvos, watchos, uikitformac);
+    __API_AVAILABLE(macos(10.5)) API_UNAVAILABLE(ios, tvos, watchos, macCatalyst);
 
 /*
  * Create a CMSEncoder. Result must eventually be freed via CFRelease().
  */
 OSStatus CMSEncoderCreate(CMSEncoderRef * __nonnull CF_RETURNS_RETAINED cmsEncoderOut)	/* RETURNED */
-    __API_AVAILABLE(macos(10.5)) API_UNAVAILABLE(ios, tvos, watchos, uikitformac);
+    __API_AVAILABLE(macos(10.5)) API_UNAVAILABLE(ios, tvos, watchos, macCatalyst);
 
 extern const CFStringRef kCMSEncoderDigestAlgorithmSHA1;
 extern const CFStringRef kCMSEncoderDigestAlgorithmSHA256;
@@ -76,7 +76,7 @@
 OSStatus CMSEncoderSetSignerAlgorithm(
     CMSEncoderRef		cmsEncoder,
     CFStringRef		digestAlgorithm)
-    __API_AVAILABLE(macos(10.11)) API_UNAVAILABLE(ios, tvos, watchos, uikitformac);
+    __API_AVAILABLE(macos(10.11)) API_UNAVAILABLE(ios, tvos, watchos, macCatalyst);
 
 /*
  * Specify signers of the CMS message; implies that the message will be signed.
@@ -91,7 +91,7 @@
 OSStatus CMSEncoderAddSigners(
     CMSEncoderRef		cmsEncoder,
     CFTypeRef			signerOrArray)
-    __API_AVAILABLE(macos(10.5)) API_UNAVAILABLE(ios, tvos, watchos, uikitformac);
+    __API_AVAILABLE(macos(10.5)) API_UNAVAILABLE(ios, tvos, watchos, macCatalyst);
 
 /*
  * Obtain an array of signers as specified in CMSEncoderSetSigners().
@@ -101,7 +101,7 @@
 OSStatus CMSEncoderCopySigners(
     CMSEncoderRef		cmsEncoder,
     CFArrayRef * __nonnull CF_RETURNS_RETAINED signersOut)		/* RETURNED */
-    __API_AVAILABLE(macos(10.5)) API_UNAVAILABLE(ios, tvos, watchos, uikitformac);
+    __API_AVAILABLE(macos(10.5)) API_UNAVAILABLE(ios, tvos, watchos, macCatalyst);
 
 /*
  * Specify recipients of the message. Implies that the message will
@@ -117,7 +117,7 @@
 OSStatus CMSEncoderAddRecipients(
     CMSEncoderRef		cmsEncoder,
     CFTypeRef			recipientOrArray)
-    __API_AVAILABLE(macos(10.5)) API_UNAVAILABLE(ios, tvos, watchos, uikitformac);
+    __API_AVAILABLE(macos(10.5)) API_UNAVAILABLE(ios, tvos, watchos, macCatalyst);
 
 /*
  * Obtain an array of recipients as specified in CMSEncoderSetRecipients().
@@ -128,7 +128,7 @@
 OSStatus CMSEncoderCopyRecipients(
     CMSEncoderRef		cmsEncoder,
     CFArrayRef * __nonnull CF_RETURNS_RETAINED recipientsOut)	/* RETURNED */
-    __API_AVAILABLE(macos(10.5)) API_UNAVAILABLE(ios, tvos, watchos, uikitformac);
+    __API_AVAILABLE(macos(10.5)) API_UNAVAILABLE(ios, tvos, watchos, macCatalyst);
 
 /*
  * A signed message optionally includes the data to be signed. If the message
@@ -144,7 +144,7 @@
 OSStatus CMSEncoderSetHasDetachedContent(
     CMSEncoderRef		cmsEncoder,
     Boolean			detachedContent)
-    __API_AVAILABLE(macos(10.5)) API_UNAVAILABLE(ios, tvos, watchos, uikitformac);
+    __API_AVAILABLE(macos(10.5)) API_UNAVAILABLE(ios, tvos, watchos, macCatalyst);
 
 /*
  * Obtain a Boolean indicating whether the current message will have detached
@@ -155,7 +155,7 @@
 OSStatus CMSEncoderGetHasDetachedContent(
     CMSEncoderRef		cmsEncoder,
     Boolean			*detachedContentOut)	/* RETURNED */
-    __API_AVAILABLE(macos(10.5)) API_UNAVAILABLE(ios, tvos, watchos, uikitformac);
+    __API_AVAILABLE(macos(10.5)) API_UNAVAILABLE(ios, tvos, watchos, macCatalyst);
 
 #if SEC_OS_OSX
 /*
@@ -173,7 +173,7 @@
 OSStatus CMSEncoderSetEncapsulatedContentType(
     CMSEncoderRef        cmsEncoder,
     const CSSM_OID    *eContentType)
-    API_DEPRECATED_WITH_REPLACEMENT("CMSEncoderSetEncapsulatedContentTypeOID", macos(10.5, 10.7)) API_UNAVAILABLE(ios, watchos, tvos, uikitformac);
+    API_DEPRECATED_WITH_REPLACEMENT("CMSEncoderSetEncapsulatedContentTypeOID", macos(10.5, 10.7)) API_UNAVAILABLE(ios, watchos, tvos, macCatalyst);
 #endif // SEC_OS_OSX
 
 /*
@@ -191,7 +191,7 @@
 OSStatus CMSEncoderSetEncapsulatedContentTypeOID(
     CMSEncoderRef		cmsEncoder,
     CFTypeRef			eContentTypeOID)
-    __API_AVAILABLE(macos(10.7)) API_UNAVAILABLE(ios, tvos, watchos, uikitformac);
+    __API_AVAILABLE(macos(10.7)) API_UNAVAILABLE(ios, tvos, watchos, macCatalyst);
 
 /*
  * Obtain the eContentType OID specified in CMSEncoderSetEncapsulatedContentType().
@@ -204,7 +204,7 @@
 OSStatus CMSEncoderCopyEncapsulatedContentType(
     CMSEncoderRef		cmsEncoder,
     CFDataRef * __nonnull CF_RETURNS_RETAINED eContentTypeOut)		/* RETURNED */
-    __API_AVAILABLE(macos(10.5)) API_UNAVAILABLE(ios, tvos, watchos, uikitformac);
+    __API_AVAILABLE(macos(10.5)) API_UNAVAILABLE(ios, tvos, watchos, macCatalyst);
 
 /*
  * Signed CMS messages can contain arbitrary sets of certificates beyond those
@@ -229,7 +229,7 @@
 OSStatus CMSEncoderAddSupportingCerts(
     CMSEncoderRef		cmsEncoder,
     CFTypeRef			certOrArray)
-    __API_AVAILABLE(macos(10.5)) API_UNAVAILABLE(ios, tvos, watchos, uikitformac);
+    __API_AVAILABLE(macos(10.5)) API_UNAVAILABLE(ios, tvos, watchos, macCatalyst);
 
 /*
  * Obtain the SecCertificates provided in CMSEncoderAddSupportingCerts().
@@ -240,7 +240,7 @@
 OSStatus CMSEncoderCopySupportingCerts(
     CMSEncoderRef		cmsEncoder,
     CFArrayRef * __nonnull CF_RETURNS_RETAINED certsOut)			/* RETURNED */
-    __API_AVAILABLE(macos(10.5)) API_UNAVAILABLE(ios, tvos, watchos, uikitformac);
+    __API_AVAILABLE(macos(10.5)) API_UNAVAILABLE(ios, tvos, watchos, macCatalyst);
 
 /*
  * Standard signed attributes, optionally specified in
@@ -285,7 +285,7 @@
 OSStatus CMSEncoderAddSignedAttributes(
     CMSEncoderRef		cmsEncoder,
     CMSSignedAttributes	signedAttributes)
-    __API_AVAILABLE(macos(10.5)) API_UNAVAILABLE(ios, tvos, watchos, uikitformac);
+    __API_AVAILABLE(macos(10.5)) API_UNAVAILABLE(ios, tvos, watchos, macCatalyst);
 
 /*
  * Specification of what certificates to include in a signed message.
@@ -310,7 +310,7 @@
 OSStatus CMSEncoderSetCertificateChainMode(
     CMSEncoderRef			cmsEncoder,
     CMSCertificateChainMode	chainMode)
-    __API_AVAILABLE(macos(10.5)) API_UNAVAILABLE(ios, tvos, watchos, uikitformac);
+    __API_AVAILABLE(macos(10.5)) API_UNAVAILABLE(ios, tvos, watchos, macCatalyst);
 
 /*
  * Obtain indication of which signer certs are to be included
@@ -319,7 +319,7 @@
 OSStatus CMSEncoderGetCertificateChainMode(
     CMSEncoderRef			cmsEncoder,
     CMSCertificateChainMode	*chainModeOut)
-    __API_AVAILABLE(macos(10.5)) API_UNAVAILABLE(ios, tvos, watchos, uikitformac);
+    __API_AVAILABLE(macos(10.5)) API_UNAVAILABLE(ios, tvos, watchos, macCatalyst);
 
 /*
  * Feed content bytes into the encoder.
@@ -330,7 +330,7 @@
     CMSEncoderRef		cmsEncoder,
     const void			*content,
     size_t				contentLen)
-    __API_AVAILABLE(macos(10.5)) API_UNAVAILABLE(ios, tvos, watchos, uikitformac);
+    __API_AVAILABLE(macos(10.5)) API_UNAVAILABLE(ios, tvos, watchos, macCatalyst);
 
 /*
  * Finish encoding the message and obtain the encoded result.
@@ -339,7 +339,7 @@
 OSStatus CMSEncoderCopyEncodedContent(
     CMSEncoderRef		cmsEncoder,
     CFDataRef * __nonnull CF_RETURNS_RETAINED encodedContentOut)	/* RETURNED */
-    __API_AVAILABLE(macos(10.5)) API_UNAVAILABLE(ios, tvos, watchos, uikitformac);
+    __API_AVAILABLE(macos(10.5)) API_UNAVAILABLE(ios, tvos, watchos, macCatalyst);
 
 #if TARGET_OS_OSX
 /*
@@ -374,7 +374,7 @@
     const void *                content,
     size_t                      contentLen,
     CFDataRef * __nonnull CF_RETURNS_RETAINED encodedContentOut)    /* RETURNED */
-    API_DEPRECATED_WITH_REPLACEMENT("CMSEncodeContent", macos(10.5, 10.7)) API_UNAVAILABLE(ios, watchos, tvos, uikitformac);
+    API_DEPRECATED_WITH_REPLACEMENT("CMSEncodeContent", macos(10.5, 10.7)) API_UNAVAILABLE(ios, watchos, tvos, macCatalyst);
 #endif // TARGET_OS_OSX
 
 /*
@@ -407,20 +407,20 @@
     const void              *content,
     size_t                  contentLen,
     CFDataRef * __nullable CF_RETURNS_RETAINED encodedContentOut)	/* RETURNED */
-    __API_AVAILABLE(macos(10.7)) API_UNAVAILABLE(ios, tvos, watchos, uikitformac);
+    __API_AVAILABLE(macos(10.7)) API_UNAVAILABLE(ios, tvos, watchos, macCatalyst);
 
 OSStatus CMSEncoderCopySignerTimestamp(
     CMSEncoderRef		cmsEncoder,
     size_t				signerIndex,        /* usually 0 */
     CFAbsoluteTime      *timestamp)			/* RETURNED */
-    API_AVAILABLE(macos(10.8)) API_UNAVAILABLE(ios, watchos, tvos, uikitformac);
+    API_AVAILABLE(macos(10.8)) API_UNAVAILABLE(ios, watchos, tvos, macCatalyst);
 
 OSStatus CMSEncoderCopySignerTimestampWithPolicy(
     CMSEncoderRef           cmsEncoder,
     CFTypeRef __nullable    timeStampPolicy,
     size_t                  signerIndex,        /* usually 0 */
     CFAbsoluteTime          *timestamp)			/* RETURNED */
-    API_AVAILABLE(macos(10.10)) API_UNAVAILABLE(ios, watchos, tvos, uikitformac);
+    API_AVAILABLE(macos(10.10)) API_UNAVAILABLE(ios, watchos, tvos, macCatalyst);
 
 CF_ASSUME_NONNULL_END
 
diff -ruN /tmp/16603-10181/Security.framework/Headers/CipherSuite.h /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Security.framework/Headers/CipherSuite.h
--- /tmp/16603-10181/Security.framework/Headers/CipherSuite.h	2019-07-29 14:46:56.000000000 -0400
+++ /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Security.framework/Headers/CipherSuite.h	2019-07-25 17:56:58.000000000 -0400
@@ -36,7 +36,7 @@
  * Defined as enum for debugging, but in the protocol
  * it is actually exactly two bytes
  */
-#if TARGET_OS_IPHONE && !TARGET_OS_UIKITFORMAC
+#if TARGET_OS_IPHONE && !TARGET_OS_MACCATALYST
 /* 16-bit value on iOS */
 typedef uint16_t SSLCipherSuite;
 #else
diff -ruN /tmp/16603-10181/Security.framework/Headers/SecAccess.h /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Security.framework/Headers/SecAccess.h
--- /tmp/16603-10181/Security.framework/Headers/SecAccess.h	2019-07-29 14:46:56.000000000 -0400
+++ /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Security.framework/Headers/SecAccess.h	2019-07-25 17:55:33.000000000 -0400
@@ -127,7 +127,7 @@
 	@param accessRef On return, a pointer to the new access reference.
 	@result A result code.  See "Security Error Codes" (SecBase.h).
 */
-OSStatus SecAccessCreate(CFStringRef descriptor, CFArrayRef __nullable trustedlist, SecAccessRef * __nonnull CF_RETURNS_RETAINED accessRef) API_UNAVAILABLE(ios, watchos, tvos, uikitformac);
+OSStatus SecAccessCreate(CFStringRef descriptor, CFArrayRef __nullable trustedlist, SecAccessRef * __nonnull CF_RETURNS_RETAINED accessRef) API_UNAVAILABLE(ios, watchos, tvos, macCatalyst);
 
 /*!
 	@function SecAccessCreateFromOwnerAndACL
@@ -189,7 +189,7 @@
 	@param aclList On return, a pointer to a new created CFArray of SecACL instances.  The caller is responsible for calling CFRelease on this array.
 	@result A result code.  See "Security Error Codes" (SecBase.h).
 */
-OSStatus SecAccessCopyACLList(SecAccessRef accessRef, CFArrayRef * __nonnull CF_RETURNS_RETAINED aclList) API_UNAVAILABLE(ios, watchos, tvos, uikitformac);
+OSStatus SecAccessCopyACLList(SecAccessRef accessRef, CFArrayRef * __nonnull CF_RETURNS_RETAINED aclList) API_UNAVAILABLE(ios, watchos, tvos, macCatalyst);
 
 /*!
 	@function SecAccessCopySelectedACLList
diff -ruN /tmp/16603-10181/Security.framework/Headers/SecAccessControl.h /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Security.framework/Headers/SecAccessControl.h
--- /tmp/16603-10181/Security.framework/Headers/SecAccessControl.h	2019-07-29 14:46:56.000000000 -0400
+++ /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Security.framework/Headers/SecAccessControl.h	2019-07-25 17:55:33.000000000 -0400
@@ -94,7 +94,7 @@
     kSecAccessControlBiometryCurrentSet     API_AVAILABLE(macos(10.13.4), ios(11.3)) = 1u << 3,
     kSecAccessControlTouchIDCurrentSet      API_DEPRECATED_WITH_REPLACEMENT("kSecAccessControlBiometryCurrentSet", macos(10.12.1, 10.13.4), ios(9.0, 11.3)) = 1u << 3,
     kSecAccessControlDevicePasscode         API_AVAILABLE(macos(10.11), ios(9.0)) = 1u << 4,
-    kSecAccessControlWatch                  API_AVAILABLE(macos(10.15), ios(NA), uikitformac(13.0)) = 1u << 5,
+    kSecAccessControlWatch                  API_AVAILABLE(macos(10.15), ios(NA), macCatalyst(13.0)) = 1u << 5,
     kSecAccessControlOr                     API_AVAILABLE(macos(10.12.1), ios(9.0)) = 1u << 14,
     kSecAccessControlAnd                    API_AVAILABLE(macos(10.12.1), ios(9.0)) = 1u << 15,
     kSecAccessControlPrivateKeyUsage        API_AVAILABLE(macos(10.12.1), ios(9.0)) = 1u << 30,
diff -ruN /tmp/16603-10181/Security.framework/Headers/SecBase.h /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Security.framework/Headers/SecBase.h
--- /tmp/16603-10181/Security.framework/Headers/SecBase.h	2019-07-29 14:46:56.000000000 -0400
+++ /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Security.framework/Headers/SecBase.h	2019-07-25 17:40:17.000000000 -0400
@@ -30,7 +30,7 @@
 
 // Truth table for following declarations:
 //
-//                          TARGET_OS_OSX   TARGET_OS_OSX   TARGET_OS_IPHONE    TARGET_OS_IPHONE    TARGET_OS_UIKITFORMAC
+//                          TARGET_OS_OSX   TARGET_OS_OSX   TARGET_OS_IPHONE    TARGET_OS_IPHONE    TARGET_OS_MACCATALYST
 //                                          SEC_IOS_ON_OSX                      SEC_IOS_ON_OSX
 // =================================================================================================================
 // SEC_OS_IPHONE            0               1               1                   1                   1
@@ -46,12 +46,12 @@
   #endif // SEC_IOS_ON_OSX
 #endif // TARGET_OS_OSX
 
-#if TARGET_OS_UIKITFORMAC
+#if TARGET_OS_MACCATALYST
   #define SEC_OS_IPHONE 1
 
   #define SEC_OS_OSX 0
   #define SEC_OS_OSX_INCLUDES 0
-#endif // TARGET_OS_UIKITFORMAC
+#endif // TARGET_OS_MACCATALYST
 
 #ifndef SEC_OS_IPHONE
     // block above did not fire; set flags to current platform
@@ -71,7 +71,7 @@
 #define SEC_DEPRECATED_ATTRIBUTE
 #endif
 
-#define CSSM_DEPRECATED API_DEPRECATED("CSSM is not supported", macos(10.0, 10.7)) API_UNAVAILABLE(ios, watchos, tvos, uikitformac)
+#define CSSM_DEPRECATED API_DEPRECATED("CSSM is not supported", macos(10.0, 10.7)) API_UNAVAILABLE(ios, watchos, tvos, macCatalyst)
 
 __BEGIN_DECLS
 
@@ -139,19 +139,19 @@
     @typedef SecKeychainItemRef
     @abstract Contains information about a keychain item.
 */
-typedef struct CF_BRIDGED_TYPE(id) __SecKeychainItem *SecKeychainItemRef API_UNAVAILABLE(ios, watchos, tvos, uikitformac);
+typedef struct CF_BRIDGED_TYPE(id) __SecKeychainItem *SecKeychainItemRef API_UNAVAILABLE(ios, watchos, tvos, macCatalyst);
 
 /*!
     @typedef SecKeychainSearchRef
     @abstract Contains information about a keychain search.
 */
-typedef struct CF_BRIDGED_TYPE(id) __SecKeychainSearch *SecKeychainSearchRef API_UNAVAILABLE(ios, watchos, tvos, uikitformac);
+typedef struct CF_BRIDGED_TYPE(id) __SecKeychainSearch *SecKeychainSearchRef API_UNAVAILABLE(ios, watchos, tvos, macCatalyst);
 
 /*!
     @typedef SecKeychainAttrType
     @abstract Represents a keychain attribute type.
 */
-typedef OSType SecKeychainAttrType API_UNAVAILABLE(ios, watchos, tvos, uikitformac);
+typedef OSType SecKeychainAttrType API_UNAVAILABLE(ios, watchos, tvos, macCatalyst);
 
 /*!
     @struct SecKeychainAttribute
@@ -160,19 +160,19 @@
     @field length The length of the buffer pointed to by data.
     @field data A pointer to the attribute data.
 */
-struct API_UNAVAILABLE(ios, watchos, tvos, uikitformac) SecKeychainAttribute
+struct API_UNAVAILABLE(ios, watchos, tvos, macCatalyst) SecKeychainAttribute
 {
     SecKeychainAttrType tag;
     UInt32 length;
     void * __nullable data;
 };
-typedef struct SecKeychainAttribute SecKeychainAttribute API_UNAVAILABLE(ios, watchos, tvos, uikitformac);
+typedef struct SecKeychainAttribute SecKeychainAttribute API_UNAVAILABLE(ios, watchos, tvos, macCatalyst);
 
 /*!
     @typedef SecKeychainAttributePtr
     @abstract Represents a pointer to a keychain attribute structure.
 */
-typedef SecKeychainAttribute *SecKeychainAttributePtr API_UNAVAILABLE(ios, watchos, tvos, uikitformac);
+typedef SecKeychainAttribute *SecKeychainAttributePtr API_UNAVAILABLE(ios, watchos, tvos, macCatalyst);
 
 /*!
     @typedef SecKeychainAttributeList
@@ -180,30 +180,30 @@
     @field count An unsigned 32-bit integer that represents the number of keychain attributes in the array.
     @field attr A pointer to the first keychain attribute in the array.
 */
-struct API_UNAVAILABLE(ios, watchos, tvos, uikitformac) SecKeychainAttributeList
+struct API_UNAVAILABLE(ios, watchos, tvos, macCatalyst) SecKeychainAttributeList
 {
     UInt32 count;
     SecKeychainAttribute * __nullable attr;
 };
-typedef struct SecKeychainAttributeList SecKeychainAttributeList API_UNAVAILABLE(ios, watchos, tvos, uikitformac);
+typedef struct SecKeychainAttributeList SecKeychainAttributeList API_UNAVAILABLE(ios, watchos, tvos, macCatalyst);
 
 /*!
     @typedef SecKeychainStatus
     @abstract Represents the status of a keychain.
 */
-typedef UInt32 SecKeychainStatus API_UNAVAILABLE(ios, watchos, tvos, uikitformac);
+typedef UInt32 SecKeychainStatus API_UNAVAILABLE(ios, watchos, tvos, macCatalyst);
 
 /*!
     @typedef SecTrustedApplicationRef
     @abstract Contains information about a trusted application.
 */
-typedef struct CF_BRIDGED_TYPE(id) __SecTrustedApplication *SecTrustedApplicationRef API_UNAVAILABLE(ios, watchos, tvos, uikitformac);
+typedef struct CF_BRIDGED_TYPE(id) __SecTrustedApplication *SecTrustedApplicationRef API_UNAVAILABLE(ios, watchos, tvos, macCatalyst);
 
 /*!
     @typedef SecAccessRef
     @abstract Contains information about an access.
 */
-typedef struct CF_BRIDGED_TYPE(id) __SecAccess *SecAccessRef API_UNAVAILABLE(ios, watchos, tvos, uikitformac);
+typedef struct CF_BRIDGED_TYPE(id) __SecAccess *SecAccessRef API_UNAVAILABLE(ios, watchos, tvos, macCatalyst);
 
 #if TARGET_OS_OSX
 typedef struct __SecAccess OpaqueSecAccessRef;
@@ -213,13 +213,13 @@
     @typedef SecACLRef
     @abstract Contains information about an access control list (ACL) entry.
 */
-typedef struct CF_BRIDGED_TYPE(id) __SecACL *SecACLRef API_UNAVAILABLE(ios, watchos, tvos, uikitformac);
+typedef struct CF_BRIDGED_TYPE(id) __SecACL *SecACLRef API_UNAVAILABLE(ios, watchos, tvos, macCatalyst);
 
 /*!
     @typedef SecPasswordRef
     @abstract Contains information about a password.
 */
-typedef struct CF_BRIDGED_TYPE(id) __SecPassword *SecPasswordRef API_UNAVAILABLE(ios, watchos, tvos, uikitformac);
+typedef struct CF_BRIDGED_TYPE(id) __SecPassword *SecPasswordRef API_UNAVAILABLE(ios, watchos, tvos, macCatalyst);
 
 /*!
     @typedef SecKeychainAttributeInfo
@@ -229,13 +229,13 @@
     @field format A pointer to the first CSSM_DB_ATTRIBUTE_FORMAT in the array.
     @discussion Each tag and format item form a pair.
 */
-struct API_UNAVAILABLE(ios, watchos, tvos, uikitformac) SecKeychainAttributeInfo
+struct API_UNAVAILABLE(ios, watchos, tvos, macCatalyst) SecKeychainAttributeInfo
 {
     UInt32 count;
     UInt32 *tag;
     UInt32 * __nullable format;
 };
-typedef struct SecKeychainAttributeInfo SecKeychainAttributeInfo API_UNAVAILABLE(ios, watchos, tvos, uikitformac);
+typedef struct SecKeychainAttributeInfo SecKeychainAttributeInfo API_UNAVAILABLE(ios, watchos, tvos, macCatalyst);
 
 /*!
     @function SecCopyErrorMessageString
diff -ruN /tmp/16603-10181/Security.framework/Headers/SecCertificate.h /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Security.framework/Headers/SecCertificate.h
--- /tmp/16603-10181/Security.framework/Headers/SecCertificate.h	2019-07-29 14:46:56.000000000 -0400
+++ /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Security.framework/Headers/SecCertificate.h	2019-07-25 17:47:31.000000000 -0400
@@ -166,7 +166,7 @@
  */
 __nullable
 SecKeyRef SecCertificateCopyPublicKey(SecCertificateRef certificate)
-    API_DEPRECATED_WITH_REPLACEMENT("SecCertificateCopyKey", ios(10.3, 12.0)) API_UNAVAILABLE(macos, uikitformac);
+    API_DEPRECATED_WITH_REPLACEMENT("SecCertificateCopyKey", ios(10.3, 12.0)) API_UNAVAILABLE(macos, macCatalyst);
 #endif
 
 #if TARGET_OS_OSX
@@ -179,7 +179,7 @@
  @discussion NOTE: Deprecated in macOS 10.14; use SecCertificateCopyKey instead for cross-platform availability.
  */
 OSStatus SecCertificateCopyPublicKey(SecCertificateRef certificate, SecKeyRef * __nonnull CF_RETURNS_RETAINED key)
-    API_DEPRECATED_WITH_REPLACEMENT("SecCertificateCopyKey", macos(10.3, 10.14)) API_UNAVAILABLE(ios, tvos, watchos, uikitformac);
+    API_DEPRECATED_WITH_REPLACEMENT("SecCertificateCopyKey", macos(10.3, 10.14)) API_UNAVAILABLE(ios, tvos, watchos, macCatalyst);
 #endif
 
 /*!
@@ -202,7 +202,7 @@
  */
 __nullable
 CFDataRef SecCertificateCopySerialNumber(SecCertificateRef certificate)
-    API_DEPRECATED_WITH_REPLACEMENT("SecCertificateCopySerialNumberData", ios(10.3, 11.0)) API_UNAVAILABLE(macos, uikitformac);
+    API_DEPRECATED_WITH_REPLACEMENT("SecCertificateCopySerialNumberData", ios(10.3, 11.0)) API_UNAVAILABLE(macos, macCatalyst);
 #endif
 
 #if TARGET_OS_OSX
@@ -215,7 +215,7 @@
  */
 __nullable
 CFDataRef SecCertificateCopySerialNumber(SecCertificateRef certificate, CFErrorRef *error)
-    API_DEPRECATED_WITH_REPLACEMENT("SecCertificateCopySerialNumberData", macos(10.7, 10.13)) API_UNAVAILABLE(ios, tvos, watchos, uikitformac);
+    API_DEPRECATED_WITH_REPLACEMENT("SecCertificateCopySerialNumberData", macos(10.7, 10.13)) API_UNAVAILABLE(ios, tvos, watchos, macCatalyst);
 #endif
 
 /*
@@ -463,8 +463,8 @@
 extern const CFStringRef kSecPropertyTypeString __OSX_AVAILABLE_STARTING(__MAC_10_7, __IPHONE_NA);
 extern const CFStringRef kSecPropertyTypeURL __OSX_AVAILABLE_STARTING(__MAC_10_7, __IPHONE_NA);
 extern const CFStringRef kSecPropertyTypeDate __OSX_AVAILABLE_STARTING(__MAC_10_7, __IPHONE_NA);
-extern const CFStringRef kSecPropertyTypeArray API_AVAILABLE(macos(10.15)) API_UNAVAILABLE(ios, watchos, tvos, uikitformac);
-extern const CFStringRef kSecPropertyTypeNumber API_AVAILABLE(macos(10.15)) API_UNAVAILABLE(ios, watchos, tvos, uikitformac);
+extern const CFStringRef kSecPropertyTypeArray API_AVAILABLE(macos(10.15)) API_UNAVAILABLE(ios, watchos, tvos, macCatalyst);
+extern const CFStringRef kSecPropertyTypeNumber API_AVAILABLE(macos(10.15)) API_UNAVAILABLE(ios, watchos, tvos, macCatalyst);
 
 /*!
     @function SecCertificateCopyValues
diff -ruN /tmp/16603-10181/Security.framework/Headers/SecImportExport.h /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Security.framework/Headers/SecImportExport.h
--- /tmp/16603-10181/Security.framework/Headers/SecImportExport.h	2019-07-29 14:46:56.000000000 -0400
+++ /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Security.framework/Headers/SecImportExport.h	2019-07-25 17:56:58.000000000 -0400
@@ -149,7 +149,7 @@
 /*
  * Parameters specific to SecKeyRefs.
  */
-typedef struct API_UNAVAILABLE(ios, watchos, tvos, uikitformac)
+typedef struct API_UNAVAILABLE(ios, watchos, tvos, macCatalyst)
 {
      /* for import and export */
      uint32_t                    version;        /* SEC_KEY_IMPORT_EXPORT_PARAMS_VERSION */
@@ -166,10 +166,10 @@
      CSSM_KEYUSE                    keyUsage;    /* CSSM_KEYUSE_DECRYPT, CSSM_KEYUSE_SIGN,
                                                   *    etc. */
      CSSM_KEYATTR_FLAGS          keyAttributes;  /* CSSM_KEYATTR_PERMANENT, etc. */
-} SecKeyImportExportParameters API_UNAVAILABLE(ios, watchos, tvos, uikitformac);
+} SecKeyImportExportParameters API_UNAVAILABLE(ios, watchos, tvos, macCatalyst);
 
 
-typedef struct API_UNAVAILABLE(ios, watchos, tvos, uikitformac)
+typedef struct API_UNAVAILABLE(ios, watchos, tvos, macCatalyst)
 {
      /* for import and export */
      uint32_t                    version;        /* SEC_KEY_IMPORT_EXPORT_PARAMS_VERSION */
@@ -194,7 +194,7 @@
                                                   *    - kSecAttrIsSensitive for private keys
                                                   *    - kSecAttrIsExtractable by default
                                                   */
-} SecItemImportExportKeyParameters API_UNAVAILABLE(ios, watchos, tvos, uikitformac);
+} SecItemImportExportKeyParameters API_UNAVAILABLE(ios, watchos, tvos, macCatalyst);
 
 /*
  * SecKeychainItemExport()
@@ -254,7 +254,7 @@
      SecItemImportExportFlags               flags,                  /* kSecItemPemArmour, etc. */
      const SecKeyImportExportParameters * __nullable keyParams,     /* optional */
      CFDataRef * __nonnull CF_RETURNS_RETAINED exportedData)        /* external representation returned here */
-          API_DEPRECATED_WITH_REPLACEMENT("SecItemExport", macos(10.0, 10.7)) API_UNAVAILABLE(ios, watchos, tvos, uikitformac);
+          API_DEPRECATED_WITH_REPLACEMENT("SecItemExport", macos(10.0, 10.7)) API_UNAVAILABLE(ios, watchos, tvos, macCatalyst);
 
 /*
  * SecItemExport()
@@ -472,7 +472,7 @@
      const SecKeyImportExportParameters * __nullable keyParams,         /* optional */
      SecKeychainRef __nullable               importKeychain,            /* optional */
      CFArrayRef * __nullable CF_RETURNS_RETAINED outItems)              /* optional */
-          API_DEPRECATED_WITH_REPLACEMENT("SecItemImport", macos(10.0, 10.7)) API_UNAVAILABLE(ios, watchos, tvos, uikitformac);
+          API_DEPRECATED_WITH_REPLACEMENT("SecItemImport", macos(10.0, 10.7)) API_UNAVAILABLE(ios, watchos, tvos, macCatalyst);
 
 /*
  * SecItemImport()
diff -ruN /tmp/16603-10181/Security.framework/Headers/SecItem.h /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Security.framework/Headers/SecItem.h
--- /tmp/16603-10181/Security.framework/Headers/SecItem.h	2019-07-29 14:46:56.000000000 -0400
+++ /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Security.framework/Headers/SecItem.h	2019-07-25 17:47:31.000000000 -0400
@@ -1026,7 +1026,7 @@
 extern const CFStringRef kSecUseItemList
     API_AVAILABLE(macos(10.6))
     API_DEPRECATED("Not implemented on this platform", ios(2.0, 12.0), tvos(9.0, 12.0), watchos(1.0, 5.0))
-    API_UNAVAILABLE( uikitformac);
+    API_UNAVAILABLE( macCatalyst);
 extern const CFStringRef kSecUseKeychain
     API_AVAILABLE(macos(10.7), ios(NA));
 extern const CFStringRef kSecUseOperationPrompt
diff -ruN /tmp/16603-10181/Security.framework/Headers/SecKeychain.h /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Security.framework/Headers/SecKeychain.h
--- /tmp/16603-10181/Security.framework/Headers/SecKeychain.h	2019-07-29 14:46:56.000000000 -0400
+++ /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Security.framework/Headers/SecKeychain.h	2019-07-25 17:55:34.000000000 -0400
@@ -250,14 +250,14 @@
 	@field pid The id of the process that generated this event.
 	@discussion The SecKeychainCallbackInfo type represents a structure that contains information about the keychain event for which your application is being notified. For information on how to write a keychain event callback function, see SecKeychainCallback.
 */
-struct API_UNAVAILABLE(ios, watchos, tvos, uikitformac) SecKeychainCallbackInfo
+struct API_UNAVAILABLE(ios, watchos, tvos, macCatalyst) SecKeychainCallbackInfo
 {
     UInt32                          version;
     SecKeychainItemRef __nonnull	item;
     SecKeychainRef __nonnull		keychain;
 	pid_t                           pid;
 };
-typedef struct SecKeychainCallbackInfo SecKeychainCallbackInfo API_UNAVAILABLE(ios, watchos, tvos, uikitformac);
+typedef struct SecKeychainCallbackInfo SecKeychainCallbackInfo API_UNAVAILABLE(ios, watchos, tvos, macCatalyst);
 
 /*!
 	@function SecKeychainGetTypeID
@@ -297,7 +297,7 @@
     @param keychain On return, a pointer to a keychain reference. The memory that keychain occupies must be released by calling CFRelease when finished with it.
 	@result A result code.  See "Security Error Codes" (SecBase.h). In addition, errSecParam (-50) may be returned if the keychain parameter is invalid (NULL).
 */
-OSStatus SecKeychainCreate(const char *pathName, UInt32 passwordLength, const void * __nullable password, Boolean promptUser, SecAccessRef __nullable initialAccess, SecKeychainRef * __nonnull CF_RETURNS_RETAINED keychain) API_UNAVAILABLE(ios, watchos, tvos, uikitformac);
+OSStatus SecKeychainCreate(const char *pathName, UInt32 passwordLength, const void * __nullable password, Boolean promptUser, SecAccessRef __nullable initialAccess, SecKeychainRef * __nonnull CF_RETURNS_RETAINED keychain) API_UNAVAILABLE(ios, watchos, tvos, macCatalyst);
 
 /*!
 	@function SecKeychainDelete
@@ -305,7 +305,7 @@
     @param keychainOrArray A single keychain reference or a reference to an array of keychains to delete. IMPORTANT: SecKeychainDelete does not dispose the memory occupied by keychain references; use the CFRelease function when you are completely finished with a keychain.
 	@result A result code.  See "Security Error Codes" (SecBase.h). In addition, errSecInvalidKeychain (-25295) may be returned if the keychain parameter is invalid (NULL).
 */
-OSStatus SecKeychainDelete(SecKeychainRef __nullable keychainOrArray) API_UNAVAILABLE(ios, watchos, tvos, uikitformac);
+OSStatus SecKeychainDelete(SecKeychainRef __nullable keychainOrArray) API_UNAVAILABLE(ios, watchos, tvos, macCatalyst);
 
 /*!
 	@function SecKeychainSetSettings
@@ -314,7 +314,7 @@
  	@param newSettings A pointer to the new keychain settings.
 	@result A result code.  See "Security Error Codes" (SecBase.h).
 */
-OSStatus SecKeychainSetSettings(SecKeychainRef __nullable keychain, const SecKeychainSettings *newSettings) API_UNAVAILABLE(ios, watchos, tvos, uikitformac);
+OSStatus SecKeychainSetSettings(SecKeychainRef __nullable keychain, const SecKeychainSettings *newSettings) API_UNAVAILABLE(ios, watchos, tvos, macCatalyst);
 
 /*!
 	@function SecKeychainCopySettings
@@ -323,7 +323,7 @@
     @param outSettings  A pointer to a keychain settings structure. Since this structure is versioned, you must preallocate it and fill in the version of the structure.
  @result A result code.  See "Security Error Codes" (SecBase.h).
 */
-OSStatus SecKeychainCopySettings(SecKeychainRef __nullable keychain, SecKeychainSettings *outSettings) API_UNAVAILABLE(ios, watchos, tvos, uikitformac);
+OSStatus SecKeychainCopySettings(SecKeychainRef __nullable keychain, SecKeychainSettings *outSettings) API_UNAVAILABLE(ios, watchos, tvos, macCatalyst);
 
 /*!
 	@function SecKeychainUnlock
@@ -335,7 +335,7 @@
 	@result A result code.  See "Security Error Codes" (SecBase.h).
 	@discussion In most cases, your application does not need to call the SecKeychainUnlock function directly, since most Keychain Manager functions that require an unlocked keychain call SecKeychainUnlock automatically. If your application needs to verify that a keychain is unlocked, call the function SecKeychainGetStatus.
 */
-OSStatus SecKeychainUnlock(SecKeychainRef __nullable keychain, UInt32 passwordLength, const void * __nullable password, Boolean usePassword) API_UNAVAILABLE(ios, watchos, tvos, uikitformac);
+OSStatus SecKeychainUnlock(SecKeychainRef __nullable keychain, UInt32 passwordLength, const void * __nullable password, Boolean usePassword) API_UNAVAILABLE(ios, watchos, tvos, macCatalyst);
 
 /*!
 	@function SecKeychainLock
@@ -343,14 +343,14 @@
     @param keychain A reference to the keychain to lock.
 	@result A result code.  See "Security Error Codes" (SecBase.h).
 */
-OSStatus SecKeychainLock(SecKeychainRef	__nullable keychain) API_UNAVAILABLE(ios, watchos, tvos, uikitformac);
+OSStatus SecKeychainLock(SecKeychainRef	__nullable keychain) API_UNAVAILABLE(ios, watchos, tvos, macCatalyst);
 
 /*!
 	@function SecKeychainLockAll
 	@abstract Locks all keychains belonging to the current user.
 	@result A result code.  See "Security Error Codes" (SecBase.h).
 */
-OSStatus SecKeychainLockAll(void) API_UNAVAILABLE(ios, watchos, tvos, uikitformac);
+OSStatus SecKeychainLockAll(void) API_UNAVAILABLE(ios, watchos, tvos, macCatalyst);
 
 /*!
 	@function SecKeychainCopyDefault
@@ -358,7 +358,7 @@
 	@param keychain On return, a pointer to the default keychain reference.
 	@result A result code.  See "Security Error Codes" (SecBase.h).
 */
-OSStatus SecKeychainCopyDefault(SecKeychainRef * __nonnull CF_RETURNS_RETAINED keychain) API_UNAVAILABLE(ios, watchos, tvos, uikitformac);
+OSStatus SecKeychainCopyDefault(SecKeychainRef * __nonnull CF_RETURNS_RETAINED keychain) API_UNAVAILABLE(ios, watchos, tvos, macCatalyst);
 
 /*!
 	@function SecKeychainSetDefault
@@ -366,7 +366,7 @@
 	@param keychain A reference to the keychain to set as default.
 	@result A result code.  See "Security Error Codes" (SecBase.h). In addition, errSecParam (-50) may be returned if the keychain parameter is invalid (NULL).
 */
-OSStatus SecKeychainSetDefault(SecKeychainRef __nullable keychain) API_UNAVAILABLE(ios, watchos, tvos, uikitformac);
+OSStatus SecKeychainSetDefault(SecKeychainRef __nullable keychain) API_UNAVAILABLE(ios, watchos, tvos, macCatalyst);
 
 /*!
 	@function SecKeychainCopySearchList
@@ -374,7 +374,7 @@
 	@param searchList The returned list of keychains to search. When finished with the array, you must call CFRelease() to release the memory.
 	@result A result code.  See "Security Error Codes" (SecBase.h). In addition, errSecParam (-50) may be returned if the keychain list is not specified (NULL).
 */
-OSStatus SecKeychainCopySearchList(CFArrayRef * __nonnull CF_RETURNS_RETAINED searchList) API_UNAVAILABLE(ios, watchos, tvos, uikitformac);
+OSStatus SecKeychainCopySearchList(CFArrayRef * __nonnull CF_RETURNS_RETAINED searchList) API_UNAVAILABLE(ios, watchos, tvos, macCatalyst);
 
 /*!
 	@function SecKeychainSetSearchList
@@ -382,7 +382,7 @@
 	@param searchList The list of keychains to use in a search list when the SecKeychainCopySearchList function is called. An empty array clears the search list.
 	@result A result code.  See "Security Error Codes" (SecBase.h). In addition, errSecParam (-50) may be returned if the keychain list is not specified (NULL).
 */
-OSStatus SecKeychainSetSearchList(CFArrayRef searchList) API_UNAVAILABLE(ios, watchos, tvos, uikitformac);
+OSStatus SecKeychainSetSearchList(CFArrayRef searchList) API_UNAVAILABLE(ios, watchos, tvos, macCatalyst);
 
 
 /*
@@ -411,7 +411,7 @@
 	@param keychainStatus On return, a pointer to the status of the specified keychain.  See KeychainStatus for valid status constants.
     @result A result code.  See "Security Error Codes" (SecBase.h).
 */
-OSStatus SecKeychainGetStatus(SecKeychainRef __nullable keychain, SecKeychainStatus *keychainStatus) API_UNAVAILABLE(ios, watchos, tvos, uikitformac);
+OSStatus SecKeychainGetStatus(SecKeychainRef __nullable keychain, SecKeychainStatus *keychainStatus) API_UNAVAILABLE(ios, watchos, tvos, macCatalyst);
 
 /*!
 	@function SecKeychainGetPath
@@ -421,7 +421,7 @@
 	@param pathName On return, the POSIX path to the keychain.
     @result A result code.  See "Security Error Codes" (SecBase.h).
 */
-OSStatus SecKeychainGetPath(SecKeychainRef __nullable keychain, UInt32 *ioPathLength, char *pathName) API_UNAVAILABLE(ios, watchos, tvos, uikitformac);
+OSStatus SecKeychainGetPath(SecKeychainRef __nullable keychain, UInt32 *ioPathLength, char *pathName) API_UNAVAILABLE(ios, watchos, tvos, macCatalyst);
 
 #pragma mark ---- Keychain Item Attribute Information ----
 /*!
@@ -433,7 +433,7 @@
     @result A result code.  See "Security Error Codes" (SecBase.h). In addition, errSecParam (-50) may be returned if not enough valid parameters were supplied (NULL).
 	@discussion Warning, this call returns more attributes than are support by the old style Keychain API and passing them into older calls will yield an invalid attribute error. The recommended call to retrieve the attribute values is the SecKeychainItemCopyAttributesAndData function.
 */
-OSStatus SecKeychainAttributeInfoForItemID(SecKeychainRef __nullable keychain,  UInt32 itemID, SecKeychainAttributeInfo * __nullable * __nonnull info) API_UNAVAILABLE(ios, watchos, tvos, uikitformac);
+OSStatus SecKeychainAttributeInfoForItemID(SecKeychainRef __nullable keychain,  UInt32 itemID, SecKeychainAttributeInfo * __nullable * __nonnull info) API_UNAVAILABLE(ios, watchos, tvos, macCatalyst);
 
 /*!
 	@function SecKeychainFreeAttributeInfo
@@ -441,7 +441,7 @@
 	@param info A pointer to the keychain attribute information to release.
     @result A result code.  See "Security Error Codes" (SecBase.h). In addition, errSecParam (-50) may be returned if not enough valid parameters were supplied (NULL).
 */
-OSStatus SecKeychainFreeAttributeInfo(SecKeychainAttributeInfo *info) API_UNAVAILABLE(ios, watchos, tvos, uikitformac);
+OSStatus SecKeychainFreeAttributeInfo(SecKeychainAttributeInfo *info) API_UNAVAILABLE(ios, watchos, tvos, macCatalyst);
 
 #pragma mark ---- Keychain Manager Callbacks ----
 
@@ -460,7 +460,7 @@
 
 	To add your callback function, use the SecKeychainAddCallback function.  To remove your callback function, use the SecKeychainRemoveCallback function.
 */
-typedef OSStatus (*SecKeychainCallback)(SecKeychainEvent keychainEvent, SecKeychainCallbackInfo *info, void * __nullable context) API_UNAVAILABLE(ios, watchos, tvos, uikitformac);
+typedef OSStatus (*SecKeychainCallback)(SecKeychainEvent keychainEvent, SecKeychainCallbackInfo *info, void * __nullable context) API_UNAVAILABLE(ios, watchos, tvos, macCatalyst);
 
 /*!
 	@function SecKeychainAddCallback
@@ -470,7 +470,7 @@
 	@param userContext A pointer to application-defined storage that will be passed to your callback function. Your application can use this to associate any particular call of SecKeychainAddCallback with any particular call of your keychain event callback function.
     @result A result code.  See "Security Error Codes" (SecBase.h).
 */
-OSStatus SecKeychainAddCallback(SecKeychainCallback callbackFunction, SecKeychainEventMask eventMask, void * __nullable userContext) API_UNAVAILABLE(ios, watchos, tvos, uikitformac);
+OSStatus SecKeychainAddCallback(SecKeychainCallback callbackFunction, SecKeychainEventMask eventMask, void * __nullable userContext) API_UNAVAILABLE(ios, watchos, tvos, macCatalyst);
 
 /*!
 	@function SecKeychainRemoveCallback
@@ -478,7 +478,7 @@
 	@param callbackFunction The callback function pointer to remove
 	@result A result code.  See "Security Error Codes" (SecBase.h).
 */
-OSStatus SecKeychainRemoveCallback(SecKeychainCallback callbackFunction) API_UNAVAILABLE(ios, watchos, tvos, uikitformac);
+OSStatus SecKeychainRemoveCallback(SecKeychainCallback callbackFunction) API_UNAVAILABLE(ios, watchos, tvos, macCatalyst);
 
 #pragma mark ---- High Level Keychain Manager Calls ----
 /*!
@@ -502,7 +502,7 @@
 	@result A result code.  See "Security Error Codes" (SecBase.h).
 	@discussion The SecKeychainAddInternetPassword function adds a new Internet server password to the specified keychain. Required parameters to identify the password are serverName and accountName (you cannot pass NULL for both parameters). In addition, some protocols may require an optional securityDomain when authentication is requested. SecKeychainAddInternetPassword optionally returns a reference to the newly added item.
 */
-OSStatus SecKeychainAddInternetPassword(SecKeychainRef __nullable keychain, UInt32 serverNameLength, const char * __nullable serverName, UInt32 securityDomainLength, const char * __nullable securityDomain, UInt32 accountNameLength, const char * __nullable accountName, UInt32 pathLength, const char * __nullable path, UInt16 port, SecProtocolType protocol, SecAuthenticationType authenticationType, UInt32 passwordLength, const void *passwordData, SecKeychainItemRef * __nullable CF_RETURNS_RETAINED itemRef) API_UNAVAILABLE(ios, watchos, tvos, uikitformac);
+OSStatus SecKeychainAddInternetPassword(SecKeychainRef __nullable keychain, UInt32 serverNameLength, const char * __nullable serverName, UInt32 securityDomainLength, const char * __nullable securityDomain, UInt32 accountNameLength, const char * __nullable accountName, UInt32 pathLength, const char * __nullable path, UInt16 port, SecProtocolType protocol, SecAuthenticationType authenticationType, UInt32 passwordLength, const void *passwordData, SecKeychainItemRef * __nullable CF_RETURNS_RETAINED itemRef) API_UNAVAILABLE(ios, watchos, tvos, macCatalyst);
 
 /*!
 	@function SecKeychainFindInternetPassword
@@ -525,7 +525,7 @@
 	@result A result code.  See "Security Error Codes" (SecBase.h).
 	@discussion The SecKeychainFindInternetPassword function finds the first Internet password item which matches the attributes you provide. Most attributes are optional; you should pass only as many as you need to narrow the search sufficiently for your application's intended use. SecKeychainFindInternetPassword optionally returns a reference to the found item.
 */
-OSStatus SecKeychainFindInternetPassword(CFTypeRef __nullable keychainOrArray, UInt32 serverNameLength, const char * __nullable serverName, UInt32 securityDomainLength, const char * __nullable securityDomain, UInt32 accountNameLength, const char * __nullable accountName, UInt32 pathLength, const char * __nullable path, UInt16 port, SecProtocolType protocol, SecAuthenticationType authenticationType, UInt32 * __nullable passwordLength, void * __nullable * __nullable passwordData, SecKeychainItemRef * __nullable CF_RETURNS_RETAINED itemRef) API_UNAVAILABLE(ios, watchos, tvos, uikitformac);
+OSStatus SecKeychainFindInternetPassword(CFTypeRef __nullable keychainOrArray, UInt32 serverNameLength, const char * __nullable serverName, UInt32 securityDomainLength, const char * __nullable securityDomain, UInt32 accountNameLength, const char * __nullable accountName, UInt32 pathLength, const char * __nullable path, UInt16 port, SecProtocolType protocol, SecAuthenticationType authenticationType, UInt32 * __nullable passwordLength, void * __nullable * __nullable passwordData, SecKeychainItemRef * __nullable CF_RETURNS_RETAINED itemRef) API_UNAVAILABLE(ios, watchos, tvos, macCatalyst);
 
 /*!
 	@function SecKeychainAddGenericPassword
@@ -541,7 +541,7 @@
 	@result A result code. See "Security Error Codes" (SecBase.h).
 	@discussion The SecKeychainAddGenericPassword function adds a new generic password to the default keychain. Required parameters to identify the password are serviceName and accountName, which are application-defined strings. SecKeychainAddGenericPassword optionally returns a reference to the newly added item.
 */
-OSStatus SecKeychainAddGenericPassword(SecKeychainRef __nullable keychain, UInt32 serviceNameLength, const char * __nullable serviceName, UInt32 accountNameLength, const char * __nullable accountName, UInt32 passwordLength, const void *passwordData, SecKeychainItemRef * __nullable CF_RETURNS_RETAINED itemRef) API_UNAVAILABLE(ios, watchos, tvos, uikitformac);
+OSStatus SecKeychainAddGenericPassword(SecKeychainRef __nullable keychain, UInt32 serviceNameLength, const char * __nullable serviceName, UInt32 accountNameLength, const char * __nullable accountName, UInt32 passwordLength, const void *passwordData, SecKeychainItemRef * __nullable CF_RETURNS_RETAINED itemRef) API_UNAVAILABLE(ios, watchos, tvos, macCatalyst);
 
 /*!
 	@function SecKeychainFindGenericPassword
@@ -557,7 +557,7 @@
 	@result A result code.  See "Security Error Codes" (SecBase.h).
 	@discussion The SecKeychainFindGenericPassword function finds the first generic password item which matches the attributes you provide. Most attributes are optional; you should pass only as many as you need to narrow the search sufficiently for your application's intended use. SecKeychainFindGenericPassword optionally returns a reference to the found item.
 */
-OSStatus SecKeychainFindGenericPassword(CFTypeRef __nullable keychainOrArray,  UInt32 serviceNameLength, const char * __nullable serviceName, UInt32 accountNameLength, const char * __nullable accountName, UInt32 * __nullable passwordLength, void * __nullable * __nullable passwordData, SecKeychainItemRef * __nullable CF_RETURNS_RETAINED itemRef) API_UNAVAILABLE(ios, watchos, tvos, uikitformac);
+OSStatus SecKeychainFindGenericPassword(CFTypeRef __nullable keychainOrArray,  UInt32 serviceNameLength, const char * __nullable serviceName, UInt32 accountNameLength, const char * __nullable accountName, UInt32 * __nullable passwordLength, void * __nullable * __nullable passwordData, SecKeychainItemRef * __nullable CF_RETURNS_RETAINED itemRef) API_UNAVAILABLE(ios, watchos, tvos, macCatalyst);
 
 #pragma mark ---- Managing User Interaction ----
 /*!
@@ -566,7 +566,7 @@
 	@param state A boolean representing the state of user interaction.  You should pass TRUE to allow user interaction, and FALSE to disallow user interaction
 	@result A result code.  See "Security Error Codes" (SecBase.h).
 */
-OSStatus SecKeychainSetUserInteractionAllowed(Boolean state) API_UNAVAILABLE(ios, watchos, tvos, uikitformac);
+OSStatus SecKeychainSetUserInteractionAllowed(Boolean state) API_UNAVAILABLE(ios, watchos, tvos, macCatalyst);
 
 /*!
 	@function SecKeychainGetUserInteractionAllowed
@@ -574,7 +574,7 @@
 	@param state On return, a pointer to the current state of user interaction.  If this is TRUE then user interaction is allowed, if it is FALSE, then user interaction is not allowed.
 	@result A result code.  See "Security Error Codes" (SecBase.h).
 */
-OSStatus SecKeychainGetUserInteractionAllowed(Boolean *state) API_UNAVAILABLE(ios, watchos, tvos, uikitformac);
+OSStatus SecKeychainGetUserInteractionAllowed(Boolean *state) API_UNAVAILABLE(ios, watchos, tvos, macCatalyst);
 
 #pragma mark ---- CSSM Bridge Functions ----
 /*!
diff -ruN /tmp/16603-10181/Security.framework/Headers/SecKeychainItem.h /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Security.framework/Headers/SecKeychainItem.h
--- /tmp/16603-10181/Security.framework/Headers/SecKeychainItem.h	2019-07-29 14:46:56.000000000 -0400
+++ /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Security.framework/Headers/SecKeychainItem.h	2019-07-25 17:55:33.000000000 -0400
@@ -160,7 +160,7 @@
     @result A result code. See "Security Error Codes" (SecBase.h).
 	@discussion The keychain item is written to the keychain's permanent data store. If the keychain item has not previously been added to a keychain, a call to the SecKeychainItemModifyContent function does nothing and returns errSecSuccess.
 */
-OSStatus SecKeychainItemModifyAttributesAndData(SecKeychainItemRef itemRef, const SecKeychainAttributeList * __nullable attrList, UInt32 length, const void * __nullable data) API_UNAVAILABLE(ios, watchos, tvos, uikitformac);
+OSStatus SecKeychainItemModifyAttributesAndData(SecKeychainItemRef itemRef, const SecKeychainAttributeList * __nullable attrList, UInt32 length, const void * __nullable data) API_UNAVAILABLE(ios, watchos, tvos, macCatalyst);
 
 /*!
 	@function SecKeychainItemCreateFromContent
@@ -176,7 +176,7 @@
 */
 OSStatus SecKeychainItemCreateFromContent(SecItemClass itemClass, SecKeychainAttributeList *attrList,
 		UInt32 length, const void * __nullable data, SecKeychainRef __nullable keychainRef,
-		SecAccessRef __nullable initialAccess, SecKeychainItemRef * __nullable CF_RETURNS_RETAINED itemRef) API_UNAVAILABLE(ios, watchos, tvos, uikitformac);
+		SecAccessRef __nullable initialAccess, SecKeychainItemRef * __nullable CF_RETURNS_RETAINED itemRef) API_UNAVAILABLE(ios, watchos, tvos, macCatalyst);
 
 /*!
 	@function SecKeychainItemModifyContent
@@ -187,7 +187,7 @@
 	@param data A pointer to a buffer containing the data to store. Pass NULL if you don't need to modify the data.
     @result A result code.  See "Security Error Codes" (SecBase.h).
 */
-OSStatus SecKeychainItemModifyContent(SecKeychainItemRef itemRef, const SecKeychainAttributeList * __nullable attrList, UInt32 length, const void * __nullable data) API_UNAVAILABLE(ios, watchos, tvos, uikitformac);
+OSStatus SecKeychainItemModifyContent(SecKeychainItemRef itemRef, const SecKeychainAttributeList * __nullable attrList, UInt32 length, const void * __nullable data) API_UNAVAILABLE(ios, watchos, tvos, macCatalyst);
 
 /*!
 	@function SecKeychainItemCopyContent
@@ -199,7 +199,7 @@
 	@param outData On return, a pointer to a buffer containing the data in this item. Pass NULL if you don't need to retrieve the data. You must call SecKeychainItemFreeContent when you no longer need the data.
     @result A result code. See "Security Error Codes" (SecBase.h). In addition, errSecParam (-50) may be returned if not enough valid parameters are supplied.
 */
-OSStatus SecKeychainItemCopyContent(SecKeychainItemRef itemRef, SecItemClass * __nullable itemClass, SecKeychainAttributeList * __nullable attrList, UInt32 * __nullable length, void * __nullable * __nullable outData) API_UNAVAILABLE(ios, watchos, tvos, uikitformac);
+OSStatus SecKeychainItemCopyContent(SecKeychainItemRef itemRef, SecItemClass * __nullable itemClass, SecKeychainAttributeList * __nullable attrList, UInt32 * __nullable length, void * __nullable * __nullable outData) API_UNAVAILABLE(ios, watchos, tvos, macCatalyst);
 
 /*!
 	@function SecKeychainItemFreeContent
@@ -207,7 +207,7 @@
 	@param attrList A pointer to the attribute list to release. Pass NULL to ignore this parameter.
     @param data A pointer to the data buffer to release. Pass NULL to ignore this parameter.
 */
-OSStatus SecKeychainItemFreeContent(SecKeychainAttributeList * __nullable attrList, void * __nullable data) API_UNAVAILABLE(ios, watchos, tvos, uikitformac);
+OSStatus SecKeychainItemFreeContent(SecKeychainAttributeList * __nullable attrList, void * __nullable data) API_UNAVAILABLE(ios, watchos, tvos, macCatalyst);
 
 /*!
 	@function SecKeychainItemCopyAttributesAndData
@@ -220,7 +220,7 @@
 	@param outData On return, a pointer to a buffer containing the data in this item. Pass NULL if you don't need to retrieve the data. You must call SecKeychainItemFreeAttributesAndData when you no longer need the data.
     @result A result code. See "Security Error Codes" (SecBase.h). In addition, errSecParam (-50) may be returned if not enough valid parameters are supplied.
 */
-OSStatus SecKeychainItemCopyAttributesAndData(SecKeychainItemRef itemRef, SecKeychainAttributeInfo * __nullable info, SecItemClass * __nullable itemClass, SecKeychainAttributeList * __nullable * __nullable attrList, UInt32 * __nullable length, void * __nullable * __nullable outData) API_UNAVAILABLE(ios, watchos, tvos, uikitformac);
+OSStatus SecKeychainItemCopyAttributesAndData(SecKeychainItemRef itemRef, SecKeychainAttributeInfo * __nullable info, SecItemClass * __nullable itemClass, SecKeychainAttributeList * __nullable * __nullable attrList, UInt32 * __nullable length, void * __nullable * __nullable outData) API_UNAVAILABLE(ios, watchos, tvos, macCatalyst);
 
 /*!
 	@function SecKeychainItemFreeAttributesAndData
@@ -229,7 +229,7 @@
     @param data A pointer to the data buffer to release. Pass NULL to ignore this parameter.
     @result A result code. See "Security Error Codes" (SecBase.h).
 */
-OSStatus SecKeychainItemFreeAttributesAndData(SecKeychainAttributeList * __nullable attrList, void * __nullable data) API_UNAVAILABLE(ios, watchos, tvos, uikitformac);
+OSStatus SecKeychainItemFreeAttributesAndData(SecKeychainAttributeList * __nullable attrList, void * __nullable data) API_UNAVAILABLE(ios, watchos, tvos, macCatalyst);
 
 /*!
 	@function SecKeychainItemDelete
@@ -238,7 +238,7 @@
     @result A result code. See "Security Error Codes" (SecBase.h).
 	@discussion If itemRef has not previously been added to the keychain, SecKeychainItemDelete does nothing and returns errSecSuccess. IMPORTANT: SecKeychainItemDelete does not dispose the memory occupied by the item reference itself; use the CFRelease function when you are completely finished with an item.
 */
-OSStatus SecKeychainItemDelete(SecKeychainItemRef itemRef) API_UNAVAILABLE(ios, watchos, tvos, uikitformac);
+OSStatus SecKeychainItemDelete(SecKeychainItemRef itemRef) API_UNAVAILABLE(ios, watchos, tvos, macCatalyst);
 
 /*!
 	@function SecKeychainItemCopyKeychain
@@ -247,7 +247,7 @@
 	@param keychainRef On return, the keychain reference for the specified item. Release this reference by calling the CFRelease function.
     @result A result code. See "Security Error Codes" (SecBase.h).
 */
-OSStatus SecKeychainItemCopyKeychain(SecKeychainItemRef itemRef, SecKeychainRef * __nonnull CF_RETURNS_RETAINED keychainRef) API_UNAVAILABLE(ios, watchos, tvos, uikitformac);
+OSStatus SecKeychainItemCopyKeychain(SecKeychainItemRef itemRef, SecKeychainRef * __nonnull CF_RETURNS_RETAINED keychainRef) API_UNAVAILABLE(ios, watchos, tvos, macCatalyst);
 
 /*!
 	@function SecKeychainItemCreateCopy
@@ -259,7 +259,7 @@
     @result A result code. See "Security Error Codes" (SecBase.h).
 */
 OSStatus SecKeychainItemCreateCopy(SecKeychainItemRef itemRef, SecKeychainRef __nullable destKeychainRef,
-	SecAccessRef __nullable initialAccess, SecKeychainItemRef * __nonnull CF_RETURNS_RETAINED itemCopy) API_UNAVAILABLE(ios, watchos, tvos, uikitformac);
+	SecAccessRef __nullable initialAccess, SecKeychainItemRef * __nonnull CF_RETURNS_RETAINED itemCopy) API_UNAVAILABLE(ios, watchos, tvos, macCatalyst);
 
 /*!
     @function SecKeychainItemCreatePersistentReference
@@ -268,7 +268,7 @@
     @param persistentItemRef On return, a CFDataRef containing a persistent reference. You must release this data reference by calling the CFRelease function.
     @result A result code. See "Security Error Codes" (SecBase.h).
 */
-OSStatus SecKeychainItemCreatePersistentReference(SecKeychainItemRef itemRef, CFDataRef * __nonnull CF_RETURNS_RETAINED persistentItemRef) API_UNAVAILABLE(ios, watchos, tvos, uikitformac);
+OSStatus SecKeychainItemCreatePersistentReference(SecKeychainItemRef itemRef, CFDataRef * __nonnull CF_RETURNS_RETAINED persistentItemRef) API_UNAVAILABLE(ios, watchos, tvos, macCatalyst);
 
 
 /*!
@@ -278,7 +278,7 @@
     @param itemRef On return, a SecKeychainItemRef for the keychain item described by the persistent reference. You must release this item reference by calling the CFRelease function.
     @result A result code. See "Security Error Codes" (SecBase.h).
 */
-OSStatus SecKeychainItemCopyFromPersistentReference(CFDataRef persistentItemRef, SecKeychainItemRef * __nonnull CF_RETURNS_RETAINED itemRef) API_UNAVAILABLE(ios, watchos, tvos, uikitformac);
+OSStatus SecKeychainItemCopyFromPersistentReference(CFDataRef persistentItemRef, SecKeychainItemRef * __nonnull CF_RETURNS_RETAINED itemRef) API_UNAVAILABLE(ios, watchos, tvos, macCatalyst);
 
 
 #pragma mark ---- CSSM Bridge Functions ----
@@ -312,7 +312,7 @@
     @param access On return, a reference to the keychain item's access.
     @result A result code. See "Security Error Codes" (SecBase.h).
 */
-OSStatus SecKeychainItemCopyAccess(SecKeychainItemRef itemRef, SecAccessRef * __nonnull CF_RETURNS_RETAINED access) API_UNAVAILABLE(ios, watchos, tvos, uikitformac);
+OSStatus SecKeychainItemCopyAccess(SecKeychainItemRef itemRef, SecAccessRef * __nonnull CF_RETURNS_RETAINED access) API_UNAVAILABLE(ios, watchos, tvos, macCatalyst);
 
 /*!
 	@function SecKeychainItemSetAccess
@@ -321,7 +321,7 @@
     @param access A reference to an access to replace the keychain item's current access.
     @result A result code. See "Security Error Codes" (SecBase.h).
 */
-OSStatus SecKeychainItemSetAccess(SecKeychainItemRef itemRef, SecAccessRef access) API_UNAVAILABLE(ios, watchos, tvos, uikitformac);
+OSStatus SecKeychainItemSetAccess(SecKeychainItemRef itemRef, SecAccessRef access) API_UNAVAILABLE(ios, watchos, tvos, macCatalyst);
 
 CF_ASSUME_NONNULL_END
 
diff -ruN /tmp/16603-10181/Security.framework/Headers/SecKeychainSearch.h /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Security.framework/Headers/SecKeychainSearch.h
--- /tmp/16603-10181/Security.framework/Headers/SecKeychainSearch.h	2019-07-29 14:46:56.000000000 -0400
+++ /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Security.framework/Headers/SecKeychainSearch.h	2019-07-25 17:55:33.000000000 -0400
@@ -45,7 +45,7 @@
 	@discussion This API is deprecated in 10.7. The SecKeychainSearchRef type is no longer used.
 */
 CFTypeID SecKeychainSearchGetTypeID(void)
-		API_DEPRECATED("SecKeychainSearch is not supported", macos(10.0, 10.7)) API_UNAVAILABLE(ios, watchos, tvos, uikitformac);
+		API_DEPRECATED("SecKeychainSearch is not supported", macos(10.0, 10.7)) API_UNAVAILABLE(ios, watchos, tvos, macCatalyst);
 
 /*!
 	@function SecKeychainSearchCreateFromAttributes
@@ -58,7 +58,7 @@
 	@discussion This function is deprecated in Mac OS X 10.7 and later; to find keychain items which match specified attributes, please use the SecItemCopyMatching API (see SecItem.h).
 */
 OSStatus SecKeychainSearchCreateFromAttributes(CFTypeRef __nullable keychainOrArray, SecItemClass itemClass, const SecKeychainAttributeList * __nullable attrList, SecKeychainSearchRef * __nonnull CF_RETURNS_RETAINED searchRef)
-		API_DEPRECATED("SecKeychainSearch is not supported", macos(10.0, 10.7)) API_UNAVAILABLE(ios, watchos, tvos, uikitformac);
+		API_DEPRECATED("SecKeychainSearch is not supported", macos(10.0, 10.7)) API_UNAVAILABLE(ios, watchos, tvos, macCatalyst);
 
 /*!
 	@function SecKeychainSearchCopyNext
@@ -69,7 +69,7 @@
 	@discussion This function is deprecated in Mac OS X 10.7 and later; to find keychain items which match specified attributes, please use the SecItemCopyMatching API (see SecItem.h).
 */
 OSStatus SecKeychainSearchCopyNext(SecKeychainSearchRef searchRef, SecKeychainItemRef * __nonnull CF_RETURNS_RETAINED itemRef)
-		API_DEPRECATED("SecKeychainSearch is not supported", macos(10.0, 10.7)) API_UNAVAILABLE(ios, watchos, tvos, uikitformac);
+		API_DEPRECATED("SecKeychainSearch is not supported", macos(10.0, 10.7)) API_UNAVAILABLE(ios, watchos, tvos, macCatalyst);
 
 CF_ASSUME_NONNULL_END
 
diff -ruN /tmp/16603-10181/Security.framework/Headers/SecPolicy.h /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Security.framework/Headers/SecPolicy.h
--- /tmp/16603-10181/Security.framework/Headers/SecPolicy.h	2019-07-29 14:46:56.000000000 -0400
+++ /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Security.framework/Headers/SecPolicy.h	2019-07-25 17:55:34.000000000 -0400
@@ -73,9 +73,9 @@
     __OSX_AVAILABLE_BUT_DEPRECATED(__MAC_10_7, __MAC_10_9, __IPHONE_NA, __IPHONE_NA);
 #endif
 extern const CFStringRef kSecPolicyApplePKINITClient
-    API_AVAILABLE(macos(10.7)) API_UNAVAILABLE(ios, watchos, tvos, uikitformac);
+    API_AVAILABLE(macos(10.7)) API_UNAVAILABLE(ios, watchos, tvos, macCatalyst);
 extern const CFStringRef kSecPolicyApplePKINITServer
-    API_AVAILABLE(macos(10.7)) API_UNAVAILABLE(ios, watchos, tvos, uikitformac);
+    API_AVAILABLE(macos(10.7)) API_UNAVAILABLE(ios, watchos, tvos, macCatalyst);
 extern const CFStringRef kSecPolicyAppleCodeSigning
     __OSX_AVAILABLE_STARTING(__MAC_10_7, __IPHONE_7_0);
 extern const CFStringRef kSecPolicyMacAppStoreReceipt
diff -ruN /tmp/16603-10181/Security.framework/Headers/SecProtocolMetadata.h /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Security.framework/Headers/SecProtocolMetadata.h
--- /tmp/16603-10181/Security.framework/Headers/SecProtocolMetadata.h	2019-07-29 14:46:56.000000000 -0400
+++ /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Security.framework/Headers/SecProtocolMetadata.h	2019-07-25 17:55:34.000000000 -0400
@@ -152,7 +152,7 @@
  */
 API_DEPRECATED_WITH_REPLACEMENT("sec_protocol_metadata_get_negotiated_tls_ciphersuite",
                                 macos(10.14, 10.15), ios(12.0, 13.0), watchos(5.0, 6.0), tvos(12.0, 13.0))
-API_UNAVAILABLE(uikitformac)
+API_UNAVAILABLE(macCatalyst)
 SSLCipherSuite
 sec_protocol_metadata_get_negotiated_ciphersuite(sec_protocol_metadata_t metadata);
 
@@ -248,6 +248,25 @@
 bool
 sec_protocol_metadata_access_distinguished_names(sec_protocol_metadata_t metadata,
                                                  void (^handler)(dispatch_data_t distinguished_name));
+
+/*!
+ * @function sec_protocol_metadata_access_pre_shared_keys
+ *
+ * @abstract
+ *      Get the PSKs supported by the local instance.
+ *
+ * @param metadata
+ *      A `sec_protocol_metadata_t` instance.
+ *
+ * @param handler
+ *      A block to invoke one or more times with tuples of dispatch_data_t objects carrying PSKs and their corresponding identities.
+ *
+ * @return Returns true if the PSKs were accessible, false otherwise.
+ */
+API_AVAILABLE(macos(10.15), ios(13.0), watchos(6.0), tvos(13.0))
+bool
+sec_protocol_metadata_access_pre_shared_keys(sec_protocol_metadata_t metadata, void (^handler)(dispatch_data_t psk, dispatch_data_t psk_identity));
+
 #endif // __BLOCKS__
 
 /*!
diff -ruN /tmp/16603-10181/Security.framework/Headers/SecProtocolOptions.h /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Security.framework/Headers/SecProtocolOptions.h
--- /tmp/16603-10181/Security.framework/Headers/SecProtocolOptions.h	2019-07-29 14:46:56.000000000 -0400
+++ /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Security.framework/Headers/SecProtocolOptions.h	2019-07-25 17:40:17.000000000 -0400
@@ -130,7 +130,7 @@
  *      A SSLCipherSuite value.
  */
 API_DEPRECATED("Use sec_protocol_options_append_tls_ciphersuite", macos(10.14, 10.15), ios(12.0, 13.0), watchos(5.0, 6.0), tvos(12.0, 13.0))
-API_UNAVAILABLE(uikitformac)
+API_UNAVAILABLE(macCatalyst)
 void
 sec_protocol_options_add_tls_ciphersuite(sec_protocol_options_t options, SSLCipherSuite ciphersuite);
 
@@ -163,7 +163,7 @@
  *      A SSLCipherSuiteGroup value.
  */
 API_DEPRECATED("Use sec_protocol_options_append_tls_ciphersuite_group", macos(10.14, 10.15), ios(12.0, 13.0), watchos(5.0, 6.0), tvos(12.0, 13.0))
-API_UNAVAILABLE(uikitformac)
+API_UNAVAILABLE(macCatalyst)
 void
 sec_protocol_options_add_tls_ciphersuite_group(sec_protocol_options_t options, SSLCiphersuiteGroup group);
 
@@ -181,7 +181,7 @@
  */
 API_DEPRECATED_WITH_REPLACEMENT("sec_protocol_options_set_min_tls_protocol_version",
                                 macos(10.14, 10.15), ios(12.0, 13.0), watchos(5.0, 6.0), tvos(12.0, 13.0))
-API_UNAVAILABLE(uikitformac)
+API_UNAVAILABLE(macCatalyst)
 void
 sec_protocol_options_set_tls_min_version(sec_protocol_options_t options, SSLProtocol version);
 
@@ -239,7 +239,7 @@
  */
 API_DEPRECATED_WITH_REPLACEMENT("sec_protocol_options_set_max_tls_protocol_version",
                                 macos(10.14, 10.15), ios(12.0, 13.0), watchos(5.0, 6.0), tvos(12.0, 13.0))
-API_UNAVAILABLE(uikitformac)
+API_UNAVAILABLE(macCatalyst)
 void
 sec_protocol_options_set_tls_max_version(sec_protocol_options_t options, SSLProtocol version);
 
@@ -352,6 +352,74 @@
 sec_protocol_options_add_pre_shared_key(sec_protocol_options_t options, dispatch_data_t psk, dispatch_data_t psk_identity);
 
 /*!
+ * @function sec_protocol_options_set_tls_pre_shared_key_identity_hint
+ *
+ * @abstract
+ *      Set the PSK identity hint to use by servers when negotiating a PSK ciphersuite.
+ *      See https://tools.ietf.org/html/rfc4279 for more details.
+ *
+ * @param options
+ *      A `sec_protocol_options_t` instance.
+ *
+ * @param psk_identity_hint
+ *      A dispatch_data_t containing a PSK identity hint.
+ */
+API_AVAILABLE(macos(10.15), ios(13.0), watchos(6.0), tvos(13.0))
+void
+sec_protocol_options_set_tls_pre_shared_key_identity_hint(sec_protocol_options_t options, dispatch_data_t psk_identity_hint);
+
+#ifdef __BLOCKS__
+
+/*!
+ * @block sec_protocol_pre_shared_key_selection_complete_t
+ *
+ * @abstract
+ *      Block to be invoked when a PSK selection event is complete and a PSK identity is chosen.
+ *
+ * @param psk_identity
+ *      A `dispatch_data_t` instance carrying the chosen PSK identity, or nil if one does not match.
+ */
+typedef void (^sec_protocol_pre_shared_key_selection_complete_t)(dispatch_data_t _Nullable psk_identity);
+
+/*!
+ * @block sec_protocol_pre_shared_key_selection_t
+ *
+ * @abstract
+ *      Block to be invoked when the client must choose a PSK identity given a hint from its peer.
+ *
+ * @param metadata
+ *      A `sec_protocol_metadata_t` instance.
+ *
+ * @param psk_identity_hint
+ *      A `dispatch_data_t` object carrying the peer's (optional) PSK identity hint.
+ *
+ * @param complete
+ *      A `sec_protocol_pre_shared_key_selection_complete_t` block to be invoked when PSK selection is complete.
+ */
+typedef void (^sec_protocol_pre_shared_key_selection_t)(sec_protocol_metadata_t metadata, dispatch_data_t _Nullable psk_identity_hint, sec_protocol_pre_shared_key_selection_complete_t complete);
+
+/*!
+ * @function sec_protocol_options_set_pre_shared_key_selection_block
+ *
+ * @abstract
+ *      Set the PSK selection block.
+ *
+ * @param options
+ *      A `sec_protocol_options_t` instance.
+ *
+ * @param psk_selection_block
+ *      A `sec_protocol_pre_shared_key_selection_t` block.
+ *
+ * @params psk_selection_queue
+ *      A `dispatch_queue_t` on which the PSK selection block should be called.
+ */
+API_AVAILABLE(macos(10.15), ios(13.0), watchos(6.0), tvos(13.0))
+void
+sec_protocol_options_set_pre_shared_key_selection_block(sec_protocol_options_t options, sec_protocol_pre_shared_key_selection_t psk_selection_block, dispatch_queue_t psk_selection_queue);
+
+#endif // __BLOCKS__
+
+/*!
  * @function sec_protocol_options_set_tls_tickets_enabled
  *
  * @abstract
diff -ruN /tmp/16603-10181/Security.framework/Headers/SecSharedCredential.h /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Security.framework/Headers/SecSharedCredential.h
--- /tmp/16603-10181/Security.framework/Headers/SecSharedCredential.h	2019-07-29 14:46:56.000000000 -0400
+++ /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Security.framework/Headers/SecSharedCredential.h	2019-07-25 17:56:58.000000000 -0400
@@ -52,7 +52,7 @@
         shared password. You use this key to get a value of type CFStringRef
         that contains a password.
 */
-extern const CFStringRef kSecSharedPassword API_AVAILABLE(ios(8.0)) API_UNAVAILABLE(macos, uikitformac, tvos, watchos);
+extern const CFStringRef kSecSharedPassword API_AVAILABLE(ios(8.0)) API_UNAVAILABLE(macos, macCatalyst, tvos, watchos);
 
 /*!
  @function SecAddSharedWebCredential
@@ -66,7 +66,7 @@
  Note: since a request involving shared web credentials may potentially require user interaction or other verification to be approved, this function is dispatched asynchronously; your code provides a completion handler that will be called once the results (if any) are available.
  */
 void SecAddSharedWebCredential(CFStringRef fqdn, CFStringRef account, CFStringRef __nullable password,
-    void (^completionHandler)(CFErrorRef __nullable error)) API_AVAILABLE(ios(8.0)) API_UNAVAILABLE(macos, uikitformac, tvos, watchos);
+    void (^completionHandler)(CFErrorRef __nullable error)) API_AVAILABLE(ios(8.0)) API_UNAVAILABLE(macos, macCatalyst, tvos, watchos);
 
 /*!
  @function SecRequestSharedWebCredential
@@ -87,7 +87,7 @@
  Note: since a request involving shared web credentials may potentially require user interaction or other verification to be approved, this function is dispatched asynchronously; your code provides a completion handler that will be called once the results (if any) are available.
  */
 void SecRequestSharedWebCredential(CFStringRef __nullable fqdn, CFStringRef __nullable account,
-    void (^completionHandler)(CFArrayRef __nullable credentials, CFErrorRef __nullable error)) API_AVAILABLE(ios(8.0)) API_UNAVAILABLE(macos, uikitformac, tvos, watchos);
+    void (^completionHandler)(CFArrayRef __nullable credentials, CFErrorRef __nullable error)) API_AVAILABLE(ios(8.0)) API_UNAVAILABLE(macos, macCatalyst, tvos, watchos);
 
 /*!
  @function SecCreateSharedWebCredentialPassword
@@ -95,7 +95,7 @@
  @return CFStringRef password in the form xxx-xxx-xxx-xxx where x is taken from the sets "abcdefghkmnopqrstuvwxy", "ABCDEFGHJKLMNPQRSTUVWXYZ", "3456789" with at least one character from each set being present.
 */
 __nullable
-CFStringRef SecCreateSharedWebCredentialPassword(void) API_AVAILABLE(ios(8.0)) API_UNAVAILABLE(macos, uikitformac, tvos, watchos);
+CFStringRef SecCreateSharedWebCredentialPassword(void) API_AVAILABLE(ios(8.0)) API_UNAVAILABLE(macos, macCatalyst, tvos, watchos);
 
 
 #endif /* __BLOCKS__ */
diff -ruN /tmp/16603-10181/Security.framework/Headers/SecTask.h /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Security.framework/Headers/SecTask.h
--- /tmp/16603-10181/Security.framework/Headers/SecTask.h	2019-07-29 14:46:56.000000000 -0400
+++ /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Security.framework/Headers/SecTask.h	2019-07-25 17:55:33.000000000 -0400
@@ -127,7 +127,7 @@
 */
 
 uint32_t SecTaskGetCodeSignStatus(SecTaskRef task)
-    API_AVAILABLE(ios(10.0), watchos(3.0), tvos(10.0), uikitformac(11.0)) API_UNAVAILABLE(macos);
+    API_AVAILABLE(ios(10.0), watchos(3.0), tvos(10.0), macCatalyst(11.0)) API_UNAVAILABLE(macos);
 
 
 CF_IMPLICIT_BRIDGING_DISABLED
diff -ruN /tmp/16603-10181/Security.framework/Headers/SecTrustedApplication.h /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Security.framework/Headers/SecTrustedApplication.h
--- /tmp/16603-10181/Security.framework/Headers/SecTrustedApplication.h	2019-07-29 14:46:56.000000000 -0400
+++ /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Security.framework/Headers/SecTrustedApplication.h	2019-07-25 17:55:33.000000000 -0400
@@ -57,8 +57,8 @@
     @result A result code.  See "Security Error Codes" (SecBase.h).
 */
 OSStatus SecTrustedApplicationCreateFromPath(const char * __nullable path, SecTrustedApplicationRef * __nonnull CF_RETURNS_RETAINED app)
-    API_UNAVAILABLE(macos)
-    API_UNAVAILABLE(ios, watchos, tvos, uikitformac);
+    API_DEPRECATED("No longer supported", macos(10.0, 10.15))
+    API_UNAVAILABLE(ios, watchos, tvos, macCatalyst);
 
 /*!
 	@function SecTrustedApplicationCopyData
@@ -68,8 +68,8 @@
 	@result A result code.  See "Security Error Codes" (SecBase.h).
 */
 OSStatus SecTrustedApplicationCopyData(SecTrustedApplicationRef appRef, CFDataRef * __nonnull CF_RETURNS_RETAINED data)
-    API_UNAVAILABLE(macos)
-    API_UNAVAILABLE(ios, watchos, tvos, uikitformac);
+    API_DEPRECATED("No longer supported", macos(10.0, 10.15))
+    API_UNAVAILABLE(ios, watchos, tvos, macCatalyst);
 
 /*!
 	@function SecTrustedApplicationSetData
@@ -79,8 +79,8 @@
 	@result A result code.  See "Security Error Codes" (SecBase.h).
 */
 OSStatus SecTrustedApplicationSetData(SecTrustedApplicationRef appRef, CFDataRef data)
-    API_UNAVAILABLE(macos)
-    API_UNAVAILABLE(ios, watchos, tvos, uikitformac);
+    API_DEPRECATED("No longer supported", macos(10.0, 10.15))
+    API_UNAVAILABLE(ios, watchos, tvos, macCatalyst);
 
 CF_ASSUME_NONNULL_END
 

```