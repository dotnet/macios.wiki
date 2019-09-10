#VideoSubscriberAccount.framework

``` diff
diff -ruN /tmp/4000-14591/VideoSubscriberAccount.framework/Headers/VideoSubscriberAccountDefines.h /Applications/Xcode11-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/VideoSubscriberAccount.framework/Headers/VideoSubscriberAccountDefines.h
--- /tmp/4000-14591/VideoSubscriberAccount.framework/Headers/VideoSubscriberAccountDefines.h	2019-09-10 16:32:12.000000000 -0400
+++ /Applications/Xcode11-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/VideoSubscriberAccount.framework/Headers/VideoSubscriberAccountDefines.h	2019-08-18 20:57:23.000000000 -0400
@@ -9,9 +9,12 @@
 #import <Foundation/NSObjCRuntime.h>
 
 #define VS_EXPORT __attribute__((visibility ("default")))
+#define VS_INTERNAL_EXPORT __attribute__((visibility("internal")))
 
 #ifdef __cplusplus
 #define VS_EXTERN extern "C" VS_EXPORT
+#define VS_INTERNAL_EXTERN extern "C" VS_INTERNAL_EXPORT
 #else
 #define VS_EXTERN extern VS_EXPORT
+#define VS_INTERNAL_EXTERN extern VS_INTERNAL_EXPORT
 #endif

```