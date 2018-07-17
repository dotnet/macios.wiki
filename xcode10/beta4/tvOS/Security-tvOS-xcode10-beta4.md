#Security.framework

``` diff
diff -ruN /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Security.framework/Headers/SecBase.h /Applications/Xcode10-beta4.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Security.framework/Headers/SecBase.h
--- /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Security.framework/Headers/SecBase.h	2018-06-29 16:30:54.000000000 +0200
+++ /Applications/Xcode10-beta4.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Security.framework/Headers/SecBase.h	2018-07-12 06:46:49.000000000 +0200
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