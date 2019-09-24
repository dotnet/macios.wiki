#LinkPresentation.framework

``` diff
diff -ruN /Applications/Xcode11.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/LinkPresentation.framework/Headers/LPFoundation.h /Applications/Xcode11.1-GM.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/LinkPresentation.framework/Headers/LPFoundation.h
--- /Applications/Xcode11.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/LinkPresentation.framework/Headers/LPFoundation.h	2019-09-03 21:28:46.000000000 -0400
+++ /Applications/Xcode11.1-GM.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/LinkPresentation.framework/Headers/LPFoundation.h	2019-09-19 11:07:29.000000000 -0400
@@ -10,7 +10,11 @@
 #ifdef __cplusplus
 #define LP_EXTERN extern "C" __attribute__((visibility ("default")))
 #define LP_EXTERN_C extern "C"
+#define LP_EXTERN_C_BEGIN extern "C" {
+#define LP_EXTERN_C_END }
 #else
 #define LP_EXTERN extern __attribute__((visibility ("default")))
 #define LP_EXTERN_C extern
+#define LP_EXTERN_C_BEGIN
+#define LP_EXTERN_C_END
 #endif

```