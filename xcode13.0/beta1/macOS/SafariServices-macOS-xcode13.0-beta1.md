#SafariServices.framework
https://github.com/xamarin/xamarin-macios/pull/12102

``` diff
diff -ruN /Applications/Xcode_12.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/SafariServices.framework/Headers/SFFoundation.h /Applications/Xcode_13.0.0-beta.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/SafariServices.framework/Headers/SFFoundation.h
--- /Applications/Xcode_12.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/SafariServices.framework/Headers/SFFoundation.h	2021-03-16 09:55:36.000000000 -0400
+++ /Applications/Xcode_13.0.0-beta.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/SafariServices.framework/Headers/SFFoundation.h	2021-06-02 11:08:10.000000000 -0400
@@ -58,44 +58,19 @@
 #define SF_ENUM_AVAILABLE_MAC_SAFARI_12_0
 #endif
 
-#if __MAC_OS_X_VERSION_MIN_REQUIRED >= 101304
 #define SF_AVAILABLE_MAC_SAFARI_11_1 NS_AVAILABLE_MAC(10_13_4)
 #define SF_CLASS_AVAILABLE_MAC_SAFARI_11_1 NS_CLASS_AVAILABLE_MAC(10_13_4)
 #define SF_ENUM_AVAILABLE_MAC_SAFARI_11_1 NS_ENUM_AVAILABLE_MAC(10_13_4)
-#else
-#define SF_AVAILABLE_MAC_SAFARI_11_1 __attribute__((weak_import))
-#define SF_CLASS_AVAILABLE_MAC_SAFARI_11_1 __attribute__((visibility("default"))) __attribute__((weak_import))
-#define SF_ENUM_AVAILABLE_MAC_SAFARI_11_1
-#endif
 
-#if __MAC_OS_X_VERSION_MIN_REQUIRED >= 101300
 #define SF_DEPRECATED_MAC_SAFARI_10_0_11_0(_message) NS_DEPRECATED_MAC(10_12, 10_13, _message)
 #define SF_AVAILABLE_MAC_SAFARI_11_0 NS_AVAILABLE_MAC(10_13)
 #define SF_CLASS_AVAILABLE_MAC_SAFARI_11_0 NS_CLASS_AVAILABLE_MAC(10_13)
 #define SF_ENUM_AVAILABLE_MAC_SAFARI_11_0 NS_ENUM_AVAILABLE_MAC(10_13)
-#else
-#define SF_DEPRECATED_MAC_SAFARI_10_0_11_0(_message)
-#define SF_AVAILABLE_MAC_SAFARI_11_0 __attribute__((weak_import))
-#define SF_CLASS_AVAILABLE_MAC_SAFARI_11_0 __attribute__((visibility("default"))) __attribute__((weak_import))
-#define SF_ENUM_AVAILABLE_MAC_SAFARI_11_0
-#endif
 
-#if __MAC_OS_X_VERSION_MIN_REQUIRED >= 101204
 #define SF_AVAILABLE_MAC_SAFARI_10_1 NS_AVAILABLE_MAC(10_12_4)
 #define SF_CLASS_AVAILABLE_MAC_SAFARI_10_1 NS_CLASS_AVAILABLE_MAC(10_12_4)
 #define SF_ENUM_AVAILABLE_MAC_SAFARI_10_1 NS_ENUM_AVAILABLE_MAC(10_12_4)
-#else
-#define SF_AVAILABLE_MAC_SAFARI_10_1 __attribute__((weak_import))
-#define SF_CLASS_AVAILABLE_MAC_SAFARI_10_1 __attribute__((visibility("default"))) __attribute__((weak_import))
-#define SF_ENUM_AVAILABLE_MAC_SAFARI_10_1
-#endif
 
-#if __MAC_OS_X_VERSION_MIN_REQUIRED >= 101200
 #define SF_AVAILABLE_MAC_SAFARI_10_0 NS_AVAILABLE_MAC(10_12)
 #define SF_CLASS_AVAILABLE_MAC_SAFARI_10_0 NS_CLASS_AVAILABLE_MAC(10_12)
 #define SF_ENUM_AVAILABLE_MAC_SAFARI_10_0 NS_ENUM_AVAILABLE_MAC(10_12)
-#else
-#define SF_AVAILABLE_MAC_SAFARI_10_0 __attribute__((weak_import))
-#define SF_CLASS_AVAILABLE_MAC_SAFARI_10_0 __attribute__((visibility("default"))) __attribute__((weak_import))
-#define SF_ENUM_AVAILABLE_MAC_SAFARI_10_0
-#endif

```