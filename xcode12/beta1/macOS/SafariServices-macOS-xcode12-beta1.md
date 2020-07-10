# SafariServices.framework
https://github.com/xamarin/xamarin-macios/pull/9053

``` diff
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/SafariServices.framework/Headers/SFFoundation.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/SafariServices.framework/Headers/SFFoundation.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/SafariServices.framework/Headers/SFFoundation.h	2020-03-03 00:02:12.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/SafariServices.framework/Headers/SFFoundation.h	2020-06-11 23:56:13.000000000 -0400
@@ -18,6 +18,16 @@
 #define SF_ENUM_AVAILABLE_MAC_SAFARI(_safari) SF_ENUM_AVAILABLE_MAC_SAFARI_##_safari
 #define SF_DEPRECATED_MAC_SAFARI(_safariIntroduced, _safariDeprecated, ...) SF_DEPRECATED_MAC_SAFARI_##_safariIntroduced##_##_safariDeprecated(__VA_ARGS__)
 
+#if __MAC_OS_X_VERSION_MIN_REQUIRED >= 101600
+#define SF_AVAILABLE_MAC_SAFARI_14_0 NS_AVAILABLE_MAC(10_16)
+#define SF_CLASS_AVAILABLE_MAC_SAFARI_14_0 NS_CLASS_AVAILABLE_MAC(10_16)
+#define SF_ENUM_AVAILABLE_MAC_SAFARI_14_0 NS_ENUM_AVAILABLE_MAC(10_16)
+#else
+#define SF_AVAILABLE_MAC_SAFARI_14_0 __attribute__((weak_import))
+#define SF_CLASS_AVAILABLE_MAC_SAFARI_14_0 __attribute__((visibility("default"))) __attribute__((weak_import))
+#define SF_ENUM_AVAILABLE_MAC_SAFARI_14_0
+#endif
+
 #if __MAC_OS_X_VERSION_MIN_REQUIRED >= 101500
 #define SF_AVAILABLE_MAC_SAFARI_13_0 NS_AVAILABLE_MAC(10_15)
 #define SF_CLASS_AVAILABLE_MAC_SAFARI_13_0 NS_CLASS_AVAILABLE_MAC(10_15)
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/SafariServices.framework/Headers/SFSafariApplication.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/SafariServices.framework/Headers/SFSafariApplication.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/SafariServices.framework/Headers/SFSafariApplication.h	2020-03-03 00:02:12.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/SafariServices.framework/Headers/SFSafariApplication.h	2020-06-11 23:56:13.000000000 -0400
@@ -13,6 +13,8 @@
 
 NS_ASSUME_NONNULL_BEGIN
 
+SF_EXTERN NSString * const SFExtensionMessageKey SF_AVAILABLE_MAC_SAFARI(14_0);
+
 @class NSRunningApplication;
 @class SFSafariWindow;
 

```