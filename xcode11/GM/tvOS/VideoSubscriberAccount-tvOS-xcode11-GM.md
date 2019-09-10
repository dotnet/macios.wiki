#VideoSubscriberAccount.framework

``` diff
diff -ruN /tmp/9692-22193/VideoSubscriberAccount.framework/Headers/VideoSubscriberAccountDefines.h /Applications/Xcode11-GM.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/VideoSubscriberAccount.framework/Headers/VideoSubscriberAccountDefines.h
--- /tmp/9692-22193/VideoSubscriberAccount.framework/Headers/VideoSubscriberAccountDefines.h	2019-09-10 16:33:56.000000000 -0400
+++ /Applications/Xcode11-GM.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/VideoSubscriberAccount.framework/Headers/VideoSubscriberAccountDefines.h	2019-08-13 03:24:39.000000000 -0400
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