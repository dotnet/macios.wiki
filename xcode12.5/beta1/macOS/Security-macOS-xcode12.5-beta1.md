# Security.framework
## Sebastien

``` diff
diff -ruN /Applications/Xcode_12.4.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Security.framework/Headers/SecIdentity.h /Applications/Xcode_12.5.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Security.framework/Headers/SecIdentity.h
--- /Applications/Xcode_12.4.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Security.framework/Headers/SecIdentity.h	2020-11-30 07:07:09.000000000 -0500
+++ /Applications/Xcode_12.5.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Security.framework/Headers/SecIdentity.h	2021-01-28 15:25:05.000000000 -0500
@@ -1,5 +1,5 @@
 /*
- * Copyright (c) 2002-2011,2012-2013,2016 Apple Inc. All Rights Reserved.
+ * Copyright (c) 2002-2011,2012-2013,2016-2021 Apple Inc. All Rights Reserved.
  *
  * @APPLE_LICENSE_HEADER_START@
  *
@@ -119,7 +119,7 @@
     @param keyUsage A CFArrayRef value, containing items defined in SecItem.h  Pass NULL to ignore this parameter. (kSecAttrCanEncrypt, kSecAttrCanDecrypt, kSecAttrCanDerive, kSecAttrCanSign, kSecAttrCanVerify, kSecAttrCanWrap, kSecAttrCanUnwrap)
     @param validIssuers (optional) An array of CFDataRef instances whose contents are the subject names of allowable issuers, as returned by a call to SSLCopyDistinguishedNames (SecureTransport.h). Pass NULL if any issuer is allowed.
     @result An identity or NULL, if the preferred identity has not been set. Your code should then typically perform a search for possible identities using the SecItem APIs.
-    @discussion If a preferred identity has not been set for the supplied name, the returned identity reference will be NULL. Your code should then perform a search for possible identities, using the SecItemCopyMatching API.
+    @discussion If a preferred identity has not been set for the supplied name, the returned identity reference will be NULL. Your code should then perform a search for possible identities, using the SecItemCopyMatching API. Note: in versions of macOS prior to 11.3, identity preferences are shared between processes running as the same user. Starting in 11.3, URI names are considered per-application preferences. An identity preference for a URI name may not be found if the calling application is different from the one which set the preference with SecIdentitySetPreferred.
 */
 __nullable
 SecIdentityRef SecIdentityCopyPreferred(CFStringRef name, CFArrayRef __nullable keyUsage, CFArrayRef __nullable validIssuers)
@@ -144,6 +144,7 @@
     @param name A string containing a URI, RFC822 email address, DNS hostname, or other name which uniquely identifies a service requiring this identity.
     @param keyUsage A CFArrayRef value, containing items defined in SecItem.h  Pass NULL to specify any key usage. (kSecAttrCanEncrypt, kSecAttrCanDecrypt, kSecAttrCanDerive, kSecAttrCanSign, kSecAttrCanVerify, kSecAttrCanWrap, kSecAttrCanUnwrap)
     @result A result code. See "Security Error Codes" (SecBase.h).
+    @discussion Note: in versions of macOS prior to 11.3, identity preferences are shared between processes running as the same user. Starting in 11.3, URI names are considered per-application preferences. An identity preference for a URI name will be scoped to the application which created it, such that a subsequent call to SecIdentityCopyPreferred will only return it for that same application.
 */
 OSStatus SecIdentitySetPreferred(SecIdentityRef __nullable identity, CFStringRef name, CFArrayRef __nullable keyUsage)
      __OSX_AVAILABLE_STARTING(__MAC_10_7, __IPHONE_NA);
diff -ruN /Applications/Xcode_12.4.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Security.framework/Headers/SecProtocolOptions.h /Applications/Xcode_12.5.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Security.framework/Headers/SecProtocolOptions.h
--- /Applications/Xcode_12.4.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Security.framework/Headers/SecProtocolOptions.h	2020-11-30 01:05:15.000000000 -0500
+++ /Applications/Xcode_12.5.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Security.framework/Headers/SecProtocolOptions.h	2021-01-28 15:34:04.000000000 -0500
@@ -280,6 +280,18 @@
 sec_protocol_options_get_default_max_dtls_protocol_version(void);
 
 /*!
+ * @function sec_protocol_options_get_enable_encrypted_client_hello
+ *
+ * @abstract
+ *      For experimental use only. Find out whether Encrypted Client Hello has been enabled.
+ *
+ * @return A boolean that indicates whether or not Encrypted Client Hello has been enabled.
+ */
+API_UNAVAILABLE(macos, ios, watchos, tvos)
+bool
+sec_protocol_options_get_enable_encrypted_client_hello(sec_protocol_options_t options);
+
+/*!
  * @function sec_protocol_options_add_tls_application_protocol
  *
  * @abstract
@@ -554,8 +566,8 @@
  *
  * @abstract
  *      When this is enabled, the endpoint requests the peer certificate, but if none is provided, the
- *      endpoint still proceeds with the connection. Default false for servers; always false for clients (this
- *      function is a no-op for clients). If peer_authentication_required is set to true via
+ *      endpoint still proceeds with the connection. Default false for servers; always false for clients (clients ignore
+ *      this option). If peer_authentication_required is set to true via
  *      sec_protocol_options_set_peer_authentication_required(), peer_authentication_optional will be disregarded
  *      and the peer certificate will be required.
  *
@@ -569,6 +581,24 @@
 void
 sec_protocol_options_set_peer_authentication_optional(sec_protocol_options_t options, bool peer_authentication_optional);
 
+/*!
+ * @function sec_protocol_options_set_enable_encrypted_client_hello
+ *
+ * @abstract
+ *      For experimental use only. When this is enabled, the Encrypted Client Hello extension will be sent on the Client
+ *      Hello if TLS 1.3 is among the supported TLS versions. Default false for clients; always false for servers (servers
+ *      ignore this option).
+ *
+ * @param options
+ *      A `sec_protocol_options_t` instance.
+ *
+ * @param peer_authentication_optional
+ *      Flag to enable or disable Encrypted Client Hello.
+ */
+API_UNAVAILABLE(macos, ios, watchos, tvos)
+void
+sec_protocol_options_set_enable_encrypted_client_hello(sec_protocol_options_t options, bool enable_encrypted_client_hello);
+
 #ifdef __BLOCKS__
 
 /*!
diff -ruN /Applications/Xcode_12.4.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Security.framework/Headers/SecStaticCode.h /Applications/Xcode_12.5.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Security.framework/Headers/SecStaticCode.h
--- /Applications/Xcode_12.4.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Security.framework/Headers/SecStaticCode.h	2020-11-30 03:56:33.000000000 -0500
+++ /Applications/Xcode_12.5.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Security.framework/Headers/SecStaticCode.h	2021-01-29 12:53:27.000000000 -0500
@@ -155,7 +155,13 @@
 	For code in bundle form, perform additional checks to verify that the bundle
 	is not structured in a way that would allow tampering, and reject any resource
 	envelope that introduces weaknesses into the signature.
-	
+	@constant kSecCSSingleThreaded
+	Perform all resource validation serially on a single thread instead of dispatching
+	work in parallel.
+	@constant kSecCSAllowNetworkAccess
+	Enables network access for certificate trust evaluation performed while validating the
+	bundle or its contents.
+
 	@param requirement On optional code requirement specifying additional conditions
 	the staticCode object must satisfy to be considered valid. If NULL, no additional
 	requirements are imposed.
@@ -182,6 +188,7 @@
 	kSecCSValidatePEH = 1 << 11,
 	kSecCSSingleThreaded = 1 << 12,
 	// NOTE: These values have gaps for internal usage.
+	kSecCSAllowNetworkAccess CF_ENUM_AVAILABLE(11_3, 14_5) = 1 << 16,
 };
 
 OSStatus SecStaticCodeCheckValidity(SecStaticCodeRef staticCode, SecCSFlags flags,
diff -ruN /Applications/Xcode_12.4.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Security.framework/Headers/cssmconfig.h /Applications/Xcode_12.5.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Security.framework/Headers/cssmconfig.h
--- /Applications/Xcode_12.4.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Security.framework/Headers/cssmconfig.h	2020-11-30 03:56:33.000000000 -0500
+++ /Applications/Xcode_12.5.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Security.framework/Headers/cssmconfig.h	2021-01-29 03:09:13.000000000 -0500
@@ -32,7 +32,7 @@
 
 
 /* #if defined(TARGET_API_MAC_OS8) || defined(TARGET_API_MAC_CARBON) || defined(TARGET_API_MAC_OSX) */
-#if defined(TARGET_OS_MAC)
+#if TARGET_OS_MAC
 #include <sys/types.h>
 #include <stdint.h>
 #else

```