#CoreLocation.framework

``` diff
diff -ruN /Applications/Xcode10-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreLocation.framework/Headers/CLAvailability.h /Applications/Xcode10-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreLocation.framework/Headers/CLAvailability.h
--- /Applications/Xcode10-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreLocation.framework/Headers/CLAvailability.h	2018-07-23 05:58:05.000000000 -0400
+++ /Applications/Xcode10-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreLocation.framework/Headers/CLAvailability.h	2018-08-08 00:11:56.000000000 -0400
@@ -13,18 +13,7 @@
 */
 
 #import <Availability.h>
-
-#ifndef __TVOS_PROHIBITED
-#define __TVOS_PROHIBITED
-#endif
-
-#ifndef __WATCHOS_PROHIBITED
-#define __WATCHOS_PROHIBITED
-#endif
-
-#ifndef SPI_AVAILABLE
-#define SPI_AVAILABLE(...)
-#endif
+#import <os/availability.h>
 
 #ifdef __cplusplus
 #define CL_EXTERN extern "C" __attribute__((visibility ("default")))

```