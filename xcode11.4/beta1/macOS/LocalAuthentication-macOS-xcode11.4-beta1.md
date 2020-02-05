#LocalAuthentication.framework

``` diff
diff -ruN /Applications/Xcode1131.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/LocalAuthentication.framework/Headers/LAContext.h /Applications/Xcode114-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/LocalAuthentication.framework/Headers/LAContext.h
--- /Applications/Xcode1131.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/LocalAuthentication.framework/Headers/LAContext.h	2019-11-07 12:17:23.000000000 -0500
+++ /Applications/Xcode114-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/LocalAuthentication.framework/Headers/LAContext.h	2020-02-03 03:28:45.000000000 -0500
@@ -168,6 +168,15 @@
     ///             When entered from the LocalAuthentication user interface, the password is stored as
     ///             UTF-8 encoded string.
     LACredentialTypeApplicationPassword = kLACredentialTypeApplicationPassword,
+    
+    /// Smart card PIN provided by application
+    ///
+    /// @discussion If not set, LocalAuthentication will ask users for the smart card PIN when necessary.
+    ///             Applications can provide the PIN using setCredential method. In such case,
+    ///             LocalAuthentication will not show the smart card PIN user interface.
+    ///             When entered from the LocalAuthentication user interface, the PIN is stored as
+    ///             UTF-8 encoded string.
+    LACredentialTypeSmartCardPIN API_AVAILABLE(macos(10.15.4), ios(13.4), watchos(6.2), tvos(13.4)) = kLACredentialSmartCardPIN,
 } API_AVAILABLE(macos(10.11), ios(9.0), watchos(3.0), tvos(10.0));
 
 /// Sets a credential to this context.
diff -ruN /Applications/Xcode1131.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/LocalAuthentication.framework/Headers/LAPublicDefines.h /Applications/Xcode114-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/LocalAuthentication.framework/Headers/LAPublicDefines.h
--- /Applications/Xcode1131.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/LocalAuthentication.framework/Headers/LAPublicDefines.h	2019-09-30 20:46:25.000000000 -0400
+++ /Applications/Xcode114-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/LocalAuthentication.framework/Headers/LAPublicDefines.h	2020-01-26 00:54:48.000000000 -0500
@@ -16,6 +16,7 @@
 
 // Credential types
 #define kLACredentialTypeApplicationPassword                0
+#define kLACredentialSmartCardPIN                          -3
 
 // Error codes
 #define kLAErrorAuthenticationFailed                       -1

```