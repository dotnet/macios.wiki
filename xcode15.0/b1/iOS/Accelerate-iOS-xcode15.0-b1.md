#Accelerate.framework

``` diff
diff -ruN /Applications/Xcode_14.3.1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Accelerate.framework/Headers/Accelerate.h /Applications/Xcode_15.0.0-beta.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Accelerate.framework/Headers/Accelerate.h
--- /Applications/Xcode_14.3.1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Accelerate.framework/Headers/Accelerate.h	2023-03-06 23:48:20
+++ /Applications/Xcode_15.0.0-beta.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/Accelerate.framework/Headers/Accelerate.h	2023-05-23 03:27:53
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