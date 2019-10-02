#CoreLocation.framework

``` diff
diff -ruN /Applications/Xcode111-GM.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/CoreLocation.framework/Headers/CLAvailability.h /Applications/Xcode112-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/CoreLocation.framework/Headers/CLAvailability.h
--- /Applications/Xcode111-GM.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/CoreLocation.framework/Headers/CLAvailability.h	2019-09-11 21:46:22.000000000 -0400
+++ /Applications/Xcode112-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/CoreLocation.framework/Headers/CLAvailability.h	2019-09-26 05:50:43.000000000 -0400
@@ -15,6 +15,14 @@
 #import <Availability.h>
 #import <os/availability.h>
 
+#if defined(__has_include)
+#if __has_include(<AppleFeatures/AppleFeatures.h>)
+#include <AppleFeatures/AppleFeatures.h>
+#endif // AppleFeatures
+#else // !defined(__has_include)
+#error "__has_include not defined."
+#endif // __has_include
+
 #ifdef __cplusplus
 #define CL_EXTERN extern "C" __attribute__((visibility ("default")))
 #else

```