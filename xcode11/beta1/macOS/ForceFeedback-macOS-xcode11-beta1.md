#ForceFeedback.framework

``` diff
diff -ruN /tmp/59329-18111/ForceFeedback.framework/Headers/ForceFeedbackConstants.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/ForceFeedback.framework/Headers/ForceFeedbackConstants.h
--- /tmp/59329-18111/ForceFeedback.framework/Headers/ForceFeedbackConstants.h	2019-06-05 16:02:03.000000000 -0700
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/ForceFeedback.framework/Headers/ForceFeedbackConstants.h	2019-05-18 17:28:34.000000000 -0700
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