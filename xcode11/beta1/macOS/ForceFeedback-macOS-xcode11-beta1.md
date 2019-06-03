#ForceFeedback.framework

``` diff
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/ForceFeedback.framework/Headers/ForceFeedbackConstants.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/ForceFeedback.framework/Headers/ForceFeedbackConstants.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/ForceFeedback.framework/Headers/ForceFeedbackConstants.h	2018-08-17 18:27:18.000000000 -0400
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/ForceFeedback.framework/Headers/ForceFeedbackConstants.h	2019-05-18 20:28:34.000000000 -0400
@@ -8,6 +8,10 @@
 #ifndef _FORCEFEEDBACKCONSTANTS_H_
 #define _FORCEFEEDBACKCONSTANTS_H_
 
+#ifndef __MACTYPES__
+#include <MacTypes.h>
+#endif
+
 #if PRAGMA_ONCE
 #pragma once
 #endif

```