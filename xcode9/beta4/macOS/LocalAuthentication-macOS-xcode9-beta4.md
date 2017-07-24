#LocalAuthentication.framework
## Sebastien

``` diff
diff -ruN /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/LocalAuthentication.framework/Headers/LAPublicDefines.h /Applications/Xcode9-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/LocalAuthentication.framework/Headers/LAPublicDefines.h
--- /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/LocalAuthentication.framework/Headers/LAPublicDefines.h	2017-06-30 01:07:13.000000000 -0400
+++ /Applications/Xcode9-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/LocalAuthentication.framework/Headers/LAPublicDefines.h	2017-07-14 00:17:26.000000000 -0400
@@ -17,7 +17,7 @@
 #define kLAOptionAuthenticationReason                       2
 
 // Credential types
-#define kLACredentialTypeApplicationPassword                1
+#define kLACredentialTypeApplicationPassword                0
 
 // Error codes
 #define kLAErrorAuthenticationFailed                       -1

```