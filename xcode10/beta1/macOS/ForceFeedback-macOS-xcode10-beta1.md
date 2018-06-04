#ForceFeedback.framework

``` diff
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/ForceFeedback.framework/Headers/ForceFeedbackConstants.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/ForceFeedback.framework/Headers/ForceFeedbackConstants.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/ForceFeedback.framework/Headers/ForceFeedbackConstants.h	2017-10-06 19:19:36.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/ForceFeedback.framework/Headers/ForceFeedbackConstants.h	2018-05-15 11:42:36.000000000 -0700
@@ -12,6 +12,8 @@
 #pragma once
 #endif
 
+#include <MacTypes.h> // UInt32
+
 #ifdef __cplusplus
 extern "C" {
 #endif

```