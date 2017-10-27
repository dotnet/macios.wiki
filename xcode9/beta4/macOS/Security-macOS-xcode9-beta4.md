# Security.framework
## Sebastien

``` diff
diff -ruN /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Security.framework/Headers/AuthorizationPlugin.h /Applications/Xcode9-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Security.framework/Headers/AuthorizationPlugin.h
--- /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Security.framework/Headers/AuthorizationPlugin.h	2017-06-29 23:01:10.000000000 -0400
+++ /Applications/Xcode9-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Security.framework/Headers/AuthorizationPlugin.h	2017-07-18 00:30:04.000000000 -0400
@@ -176,7 +176,7 @@
     interface.
 */
 enum {
-    kAuthorizationCallbacksVersion = 1
+    kAuthorizationCallbacksVersion = 2
 };
 
 
@@ -194,6 +194,8 @@
     @field SetHintValue     Write value to hints.  AuthorizationValue and data are copied.
     @field GetArguments     Read arguments passed.  AuthorizationValueVector does not own data.
     @field GetSessionId     Read SessionId.
+    @field GetLAContext     Returns authenticated LAContext which can be used for operations with Tokens which would normally require PIN. Caller owns returned context and is responsible for release.
+    @field GetTokenIdentities Returns array of identities. Caller owns returned array and is reponsible for release.
 */
 typedef struct AuthorizationCallbacks {
 
@@ -246,6 +248,25 @@
         AuthorizationString inKey,
         const AuthorizationValue * __nullable * __nullable outValue);
 
+    /*
+	 Available only on systems with callback version 2 or higher
+	 Constructs LAContext object based od actual user credentials,
+	 userful for kSecUseAuthenticationContext for SecItem calls.
+     Caller is responsible for outValue release	 */
+    OSStatus (*GetLAContext)(AuthorizationEngineRef inEngine,
+    CFTypeRef __nullable * __nullable outValue) __OSX_AVAILABLE_STARTING(__MAC_10_13, __PHONE_NA);
+
+    /*
+	 Available only on systems with callback version 2 or higher
+	 Returns array of available identities available on tokens. Each array item consists of two
+     elements. The first one is SecIdentityRef and the second one is textual description of that identity
+	 context parameter may contain CFTypeRef returned by GetLAContext. Returned identities
+	 will contain PIN in such case so crypto operations won't display PIN prompt.
+     Caller is responsible for outValue release */
+    OSStatus (*GetTokenIdentities)(AuthorizationEngineRef inEngine,
+        CFTypeRef context,
+        CFArrayRef __nullable * __nullable outValue) __OSX_AVAILABLE_STARTING(__MAC_10_13, __PHONE_NA);
+
 } AuthorizationCallbacks;
 
 
diff -ruN /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Security.framework/Headers/CipherSuite.h /Applications/Xcode9-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Security.framework/Headers/CipherSuite.h
--- /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Security.framework/Headers/CipherSuite.h	2017-06-30 03:12:10.000000000 -0400
+++ /Applications/Xcode9-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Security.framework/Headers/CipherSuite.h	2017-07-18 00:31:02.000000000 -0400
@@ -254,12 +239,16 @@
     TLS_ECDH_RSA_WITH_AES_128_GCM_SHA256      = 0xC031,
     TLS_ECDH_RSA_WITH_AES_256_GCM_SHA384      = 0xC032,
 
+    /* Addenda from rfc 7905  ChaCha20-Poly1305 Cipher Suites for
+     Transport Layer Security (TLS). */
+    TLS_ECDHE_RSA_WITH_CHACHA20_POLY1305_SHA256   = 0xCCA8,
+    TLS_ECDHE_ECDSA_WITH_CHACHA20_POLY1305_SHA256 = 0xCCA9,
+
```