#Security.framework
https://github.com/dotnet/macios/pull/27400

``` diff
diff -ruN /Applications/Xcode_27.3.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Security.framework/Headers/SecPolicy.h /Applications/Xcode_27.3.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Security.framework/Headers/SecPolicy.h
--- /Applications/Xcode_27.3.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Security.framework/Headers/SecPolicy.h	2026-11-04 03:32:02
+++ /Applications/Xcode_27.3.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Security.framework/Headers/SecPolicy.h	2026-11-23 18:18:28
@@ -106,7 +106,7 @@
 extern const CFStringRef kSecPolicyAppleIPSecClient
     API_AVAILABLE(macos(15.4), ios(18.4), watchos(11.4), tvos(18.4));
 extern const CFStringRef kSecPolicyAppleQWACTLSBinding
-    SPI_AVAILABLE(anyappleos(27.3));
+    API_UNAVAILABLE(anyappleos);
 
 
 /*!
@@ -215,7 +215,7 @@
  */
 __nullable CF_RETURNS_RETAINED
 SecPolicyRef SecPolicyCreateQWACTLSBinding(CFStringRef hostname)
-    SPI_AVAILABLE(anyappleos(27.3));
+    API_UNAVAILABLE(anyappleos);
 
 /*!
      @enum Revocation Policy Constants

```