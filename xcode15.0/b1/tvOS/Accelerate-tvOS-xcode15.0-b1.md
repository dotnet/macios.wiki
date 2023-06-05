#Accelerate.framework

``` diff
diff -ruN /Applications/Xcode_14.3.1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Accelerate.framework/Headers/Accelerate.h /Applications/Xcode_15.0.0-beta.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Accelerate.framework/Headers/Accelerate.h
--- /Applications/Xcode_14.3.1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Accelerate.framework/Headers/Accelerate.h	2023-03-06 23:30:58
+++ /Applications/Xcode_15.0.0-beta.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Accelerate.framework/Headers/Accelerate.h	2023-05-23 02:32:16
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