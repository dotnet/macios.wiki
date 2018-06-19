#CoreMotion.framework

``` diff
diff -ruN /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/CoreMotion.framework/Headers/CMAvailability.h /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/CoreMotion.framework/Headers/CMAvailability.h
--- /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/CoreMotion.framework/Headers/CMAvailability.h	2018-05-31 04:39:42.000000000 -0400
+++ /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/CoreMotion.framework/Headers/CMAvailability.h	2018-06-14 04:59:56.000000000 -0400
@@ -13,3 +13,5 @@
 #else
 #define CM_EXTERN extern __attribute__((visibility ("default")))
 #endif
+
+#define COREMOTION_EXPORT __attribute__((visibility ("default")))

```