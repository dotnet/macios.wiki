#Security.framework

``` diff
diff -ruN /Applications/Xcode_14.2.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Security.framework/Headers/CSCommon.h /Applications/Xcode_14.3.0-beta.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Security.framework/Headers/CSCommon.h
--- /Applications/Xcode_14.2.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Security.framework/Headers/CSCommon.h	2022-11-12 15:59:27
+++ /Applications/Xcode_14.3.0-beta.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Security.framework/Headers/CSCommon.h	2023-02-11 16:43:48
@@ -144,6 +144,8 @@
 	errSecCSInvalidEntitlements =		-66994, /* invalid entitlement plist */
 	errSecCSInvalidRuntimeVersion =		-66993, /* an invalid runtime version was explicitly set */
 	errSecCSRevokedNotarization =		-66992, /* notarization indicates this code has been revoked */
+	errSecCSCMSConstructionFailed =		-66991, /* CMS construction failed, see logs for deeper error */
+	errSecCSRemoteSignerFailed =		-66990, /* remote signing block did not return a signature */
 };
 
 /*
diff -ruN /Applications/Xcode_14.2.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Security.framework/Headers/SecCode.h /Applications/Xcode_14.3.0-beta.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Security.framework/Headers/SecCode.h
--- /Applications/Xcode_14.2.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Security.framework/Headers/SecCode.h	2022-11-11 11:10:39
+++ /Applications/Xcode_14.3.0-beta.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Security.framework/Headers/SecCode.h	2023-02-11 16:43:48
@@ -192,7 +192,7 @@
 /*!
 	@function SecCodeCreateWithXPCMessage
 	Creates a SecCode reference to the process that sent the provided XPC message, using the
-    associated audit token.
+	associated audit token.
 
 	@param message The xpc_object_t of a message recieved via xpc to look up the audit token
 	of the process that sent the message.
@@ -202,10 +202,10 @@
 	changed if the call fails (does not return errSecSuccess).
 	@result Upon success, errSecSuccess. Upon error, an OSStatus value documented in
 	CSCommon.h or certain other Security framework headers. In particular:
-    @error errSecCSInvalidObjectRef The xpc_object_t was not of type XPC_TYPE_DICTIONARY.
+	@error errSecCSInvalidObjectRef The xpc_object_t was not of type XPC_TYPE_DICTIONARY.
 	@error errSecCSInvalidObjectRef The xpc_object_t was not an xpc message with an associated
 	connection.
-    For a complete list of errors, please see {@link SecCodeCopyGuestWithAttributes}.
+	For a complete list of errors, please see {@link SecCodeCopyGuestWithAttributes}.
 */
 OSStatus SecCodeCreateWithXPCMessage(xpc_object_t message, SecCSFlags flags,
 	SecCodeRef * __nonnull CF_RETURNS_RETAINED target);
@@ -265,7 +265,26 @@
 OSStatus SecCodeCheckValidityWithErrors(SecCodeRef code, SecCSFlags flags,
 	SecRequirementRef __nullable requirement, CFErrorRef *errors);
 
+/*!
+	@function SecCodeValidateFileResource
+	For a SecStaticCodeRef, check that a given CFData object faithfully represents
+	a plain-file resource in its resource seal.
+	This call will fail if the file is missing in the bundle, even if it is optional.
 
+	@param code A code or StaticCode object.
+	@param relativePath A CFStringRef containing the relative path to a sealed resource
+	file. This path is relative to the resource base, which is either Contents or
+	the bundle root, depending on bundle format.
+	@param fileData A CFDataRef containing the exact contents of that resource file.
+	@param flags Pass kSecCSDefaultFlags.
+	@result noErr if fileData is the exact content of the file at relativePath at the
+	time it was signed. Various error codes if it is different, there was no such file,
+	it was not a plain file, or anything is irregular.
+*/
+OSStatus SecCodeValidateFileResource(SecStaticCodeRef code, CFStringRef relativePath,
+	CFDataRef fileData, SecCSFlags flags)
+	__API_AVAILABLE(macos(10.13)) __API_UNAVAILABLE(ios, tvos, watchos, macCatalyst);
+
 /*!
 	@function SecCodeCopyPath
 	For a given Code or StaticCode object, returns a URL to a location on disk where the
@@ -387,11 +406,11 @@
 		the code. Suitable for display to a (knowledeable) user.
 	@constant kSecCodeInfoDigestAlgorithm A CFNumber indicating the kind of cryptographic
 		hash function chosen to establish integrity of the signature on this system, which
-        is the best supported algorithm from kSecCodeInfoDigestAlgorithms.
+		is the best supported algorithm from kSecCodeInfoDigestAlgorithms.
 	@constant kSecCodeInfoDigestAlgorithms A CFArray of CFNumbers indicating the kinds of
  		cryptographic hash functions available within the signature. The ordering of those items
  		has no significance in terms of priority, but determines the order in which
-        the hashes appear in kSecCodeInfoCdHashes.
+		the hashes appear in kSecCodeInfoCdHashes.
  	@constant kSecCodeInfoPlatformIdentifier If this code was signed as part of an operating
  		system release, this value identifies that release.
 	@constant kSecCodeInfoIdentifier A CFString with the actual signing identifier
@@ -440,10 +459,10 @@
 		The algorithm used may change from time to time. However, for any existing signature,
  		the value is stable.
 	@constant kSecCodeInfoCdHashes An array containing the values of the kSecCodeInfoUnique
-        binary identifier for every digest algorithm supported in the signature, in the same
-        order as in the kSecCodeInfoDigestAlgorithms array. The kSecCodeInfoUnique value
-        will be contained in this array, and be the one corresponding to the
-        kSecCodeInfoDigestAlgorithm value.
+		binary identifier for every digest algorithm supported in the signature, in the same
+		order as in the kSecCodeInfoDigestAlgorithms array. The kSecCodeInfoUnique value
+		will be contained in this array, and be the one corresponding to the
+		kSecCodeInfoDigestAlgorithm value.
  */
 CF_ENUM(uint32_t) {
 	kSecCSInternalInformation = 1 << 0,
diff -ruN /Applications/Xcode_14.2.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Security.framework/Headers/SecItem.h /Applications/Xcode_14.3.0-beta.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Security.framework/Headers/SecItem.h
--- /Applications/Xcode_14.2.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Security.framework/Headers/SecItem.h	2022-10-06 13:22:45
+++ /Applications/Xcode_14.3.0-beta.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Security.framework/Headers/SecItem.h	2023-02-12 00:14:19
@@ -848,7 +848,7 @@
     @constant kSecMatchEmailAddressIfPresent Specifies a dictionary key whose
         value is a CFStringRef containing an RFC822 email address. If
         provided, returned certificates or identities will be limited to those
-        that contain the address, or do not contain any email address.
+        that contain the address in their subject or subject alternative name.
     @constant kSecMatchSubjectContains Specifies a dictionary key whose value
         is a CFStringRef. If provided, returned certificates or identities
         will be limited to those containing this string in the subject.

```