#Security.framework

``` diff
diff -ruN /tmp/1499-6498/Security.framework/Headers/SecAccessControl.h /Applications/Xcode11-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Security.framework/Headers/SecAccessControl.h
--- /tmp/1499-6498/Security.framework/Headers/SecAccessControl.h	2019-07-02 15:23:55.000000000 -0400
+++ /Applications/Xcode11-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Security.framework/Headers/SecAccessControl.h	2019-06-28 06:35:20.000000000 -0400
@@ -94,7 +94,7 @@
     kSecAccessControlBiometryCurrentSet     API_AVAILABLE(macos(10.13.4), ios(11.3)) = 1u << 3,
     kSecAccessControlTouchIDCurrentSet      API_DEPRECATED_WITH_REPLACEMENT("kSecAccessControlBiometryCurrentSet", macos(10.12.1, 10.13.4), ios(9.0, 11.3)) = 1u << 3,
     kSecAccessControlDevicePasscode         API_AVAILABLE(macos(10.11), ios(9.0)) = 1u << 4,
-    kSecAccessControlWatch                  API_AVAILABLE(macos(10.15), ios(NA)) = 1u << 5,
+    kSecAccessControlWatch                  API_AVAILABLE(macos(10.15), ios(NA), uikitformac(13.0)) = 1u << 5,
     kSecAccessControlOr                     API_AVAILABLE(macos(10.12.1), ios(9.0)) = 1u << 14,
     kSecAccessControlAnd                    API_AVAILABLE(macos(10.12.1), ios(9.0)) = 1u << 15,
     kSecAccessControlPrivateKeyUsage        API_AVAILABLE(macos(10.12.1), ios(9.0)) = 1u << 30,
diff -ruN /tmp/1499-6498/Security.framework/Headers/SecItem.h /Applications/Xcode11-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Security.framework/Headers/SecItem.h
--- /tmp/1499-6498/Security.framework/Headers/SecItem.h	2019-07-02 15:23:54.000000000 -0400
+++ /Applications/Xcode11-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Security.framework/Headers/SecItem.h	2019-06-28 09:42:30.000000000 -0400
@@ -444,7 +444,7 @@
         words it is not possible to migrate existing items to, from or between tokens.
         Currently the only available value for this attribute is
         kSecAttrTokenIDSecureEnclave, which indicates that item (private key) is
-        backed by device's Secure Enclave. iOS only.
+        backed by device's Secure Enclave.
  */
 extern const CFStringRef kSecAttrAccessible
     API_AVAILABLE(macos(10.9), ios(4.0));

```