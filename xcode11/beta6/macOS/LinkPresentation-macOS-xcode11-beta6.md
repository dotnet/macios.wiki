#LinkPresentation.framework

``` diff
diff -ruN /tmp/94691-22895/LinkPresentation.framework/Headers/LPFoundation.h /Applications/Xcode11-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/LinkPresentation.framework/Headers/LPFoundation.h
--- /tmp/94691-22895/LinkPresentation.framework/Headers/LPFoundation.h	2019-08-19 19:26:14.000000000 -0400
+++ /Applications/Xcode11-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/LinkPresentation.framework/Headers/LPFoundation.h	2019-08-05 05:08:39.000000000 -0400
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