#SafariServices.framework

``` diff
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/SafariServices.framework/Headers/SFFoundation.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/SafariServices.framework/Headers/SFFoundation.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/SafariServices.framework/Headers/SFFoundation.h	2020-06-11 23:56:13.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/SafariServices.framework/Headers/SFFoundation.h	2020-07-17 06:24:41.000000000 -0400
@@ -19,9 +19,9 @@
 #define SF_DEPRECATED_MAC_SAFARI(_safariIntroduced, _safariDeprecated, ...) SF_DEPRECATED_MAC_SAFARI_##_safariIntroduced##_##_safariDeprecated(__VA_ARGS__)
 
 #if __MAC_OS_X_VERSION_MIN_REQUIRED >= 101600
-#define SF_AVAILABLE_MAC_SAFARI_14_0 NS_AVAILABLE_MAC(10_16)
-#define SF_CLASS_AVAILABLE_MAC_SAFARI_14_0 NS_CLASS_AVAILABLE_MAC(10_16)
-#define SF_ENUM_AVAILABLE_MAC_SAFARI_14_0 NS_ENUM_AVAILABLE_MAC(10_16)
+#define SF_AVAILABLE_MAC_SAFARI_14_0 NS_AVAILABLE_MAC(11_0)
+#define SF_CLASS_AVAILABLE_MAC_SAFARI_14_0 NS_CLASS_AVAILABLE_MAC(11_0)
+#define SF_ENUM_AVAILABLE_MAC_SAFARI_14_0 NS_ENUM_AVAILABLE_MAC(11_0)
 #else
 #define SF_AVAILABLE_MAC_SAFARI_14_0 __attribute__((weak_import))
 #define SF_CLASS_AVAILABLE_MAC_SAFARI_14_0 __attribute__((visibility("default"))) __attribute__((weak_import))

```