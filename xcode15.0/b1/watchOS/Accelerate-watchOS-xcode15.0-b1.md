#Accelerate.framework

``` diff
diff -ruN /Applications/Xcode_14.3.1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Accelerate.framework/Headers/Accelerate.h /Applications/Xcode_15.0.0-beta.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Accelerate.framework/Headers/Accelerate.h
--- /Applications/Xcode_14.3.1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Accelerate.framework/Headers/Accelerate.h	2023-03-07 00:44:14
+++ /Applications/Xcode_15.0.0-beta.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Accelerate.framework/Headers/Accelerate.h	2023-05-23 02:03:07
@@ -20,6 +20,9 @@
 #include "../Frameworks/vecLib.framework/Headers/vecLib.h"
 #endif
 
+#include <TargetConditionals.h>
+
+
 #ifndef VIMAGE_H
 #include <vImage/vImage.h>
 #endif

```