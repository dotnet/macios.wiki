#CoreMotion.framework

``` diff
diff -ruN /Applications/Xcode10-beta5.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreMotion.framework/Headers/CMAvailability.h /Applications/Xcode10-beta6.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreMotion.framework/Headers/CMAvailability.h
--- /Applications/Xcode10-beta5.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreMotion.framework/Headers/CMAvailability.h	2018-07-28 01:15:39.000000000 -0400
+++ /Applications/Xcode10-beta6.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreMotion.framework/Headers/CMAvailability.h	2018-08-10 15:06:37.000000000 -0400
@@ -7,10 +7,7 @@
  */
 
 #import <Availability.h>
-
-#ifndef SPI_AVAILABLE
-#define SPI_AVAILABLE(...)
-#endif
+#import <os/availability.h>
 
 #ifdef __cplusplus
 #define CM_EXTERN extern "C" __attribute__((visibility ("default")))

```