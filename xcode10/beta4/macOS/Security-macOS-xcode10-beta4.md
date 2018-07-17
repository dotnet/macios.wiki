#Security.framework

``` diff
diff -ruN /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Security.framework/Headers/CSCommon.h /Applications/Xcode10-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Security.framework/Headers/CSCommon.h
--- /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Security.framework/Headers/CSCommon.h	2018-06-25 20:40:14.000000000 +0200
+++ /Applications/Xcode10-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Security.framework/Headers/CSCommon.h	2018-07-08 22:49:11.000000000 +0200
@@ -119,12 +119,13 @@
 	errSecCSBadDiskImageFormat =		-67001,	/* disk image format unrecognized, invalid, or unsuitable */
 	errSecCSUnsupportedDigestAlgorithm = -67000, /* a requested signature digest algorithm is not supported */
 	errSecCSInvalidAssociatedFileData =	-66999,	/* resource fork, Finder information, or similar detritus not allowed */
-    errSecCSInvalidTeamIdentifier =     -66998, /* a Team Identifier string is invalid */
-    errSecCSBadTeamIdentifier =         -66997, /* a Team Identifier is wrong or inappropriate */
-    errSecCSSignatureUntrusted =        -66996, /* signature is valid but signer is not trusted */
+	errSecCSInvalidTeamIdentifier =		-66998, /* a Team Identifier string is invalid */
+	errSecCSBadTeamIdentifier = 		-66997, /* a Team Identifier is wrong or inappropriate */
+	errSecCSSignatureUntrusted =		-66996, /* signature is valid but signer is not trusted */
 	errSecMultipleExecSegments =		-66995, /* the image contains multiple executable segments */
 	errSecCSInvalidEntitlements =		-66994, /* invalid entitlement plist */
-	errSecCSInvalidRuntimeVersion =     -66993, /* an invalid runtime version was explicitly set */
+	errSecCSInvalidRuntimeVersion =		-66993, /* an invalid runtime version was explicitly set */
+	errSecCSRevokedNotarization =		-66992, /* notarization indicates this code has been revoked */
 };
 
 /*
diff -ruN /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Security.framework/Headers/SecBase.h /Applications/Xcode10-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Security.framework/Headers/SecBase.h
--- /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Security.framework/Headers/SecBase.h	2018-06-29 16:30:54.000000000 +0200
+++ /Applications/Xcode10-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Security.framework/Headers/SecBase.h	2018-07-12 06:46:49.000000000 +0200
@@ -118,7 +118,8 @@
     @typedef SecKeychainRef
     @abstract Contains information about a keychain.
 */
-typedef struct CF_BRIDGED_TYPE(id) SECTYPE(SecKeychain) *SecKeychainRef API_PROHIBITED(ios);
+typedef struct CF_BRIDGED_TYPE(id) SECTYPE(SecKeychain) *SecKeychainRef
+    API_AVAILABLE(macos(10.0)) API_UNAVAILABLE(ios, tvos, watchos);
 
 /*!
     @typedef SecKeychainItemRef

```