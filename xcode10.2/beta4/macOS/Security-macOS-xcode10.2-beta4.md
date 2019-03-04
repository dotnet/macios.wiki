#Security.framework

``` diff
diff -ruN /Applications/Xcode102-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Security.framework/Headers/cssmapple.h /Applications/Xcode102-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Security.framework/Headers/cssmapple.h
--- /Applications/Xcode102-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Security.framework/Headers/cssmapple.h	2019-02-08 23:56:04.000000000 -0500
+++ /Applications/Xcode102-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Security.framework/Headers/cssmapple.h	2019-02-27 02:34:12.000000000 -0500
@@ -1190,6 +1190,8 @@
 #define kSystemKeychainDir		"/Library/Keychains/"
 #define kSystemUnlockFile		"/var/db/SystemKey"
 
+#define kSystemKeychainPath    kSystemKeychainDir kSystemKeychainName
+
 /*
  * CSSM ACL tags used to store partition/integrity data in ACLs
  */

```