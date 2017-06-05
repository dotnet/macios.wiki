#Accelerate.framework

``` diff
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Accelerate.framework/Headers/Accelerate.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Accelerate.framework/Headers/Accelerate.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Accelerate.framework/Headers/Accelerate.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/Accelerate.framework/Headers/Accelerate.h	2017-05-25 03:37:34.000000000 -0400
@@ -0,0 +1,27 @@
+/*
+     File:       Accelerate/Accelerate.h
+
+     Contains:   Master include for all of Accelerate
+
+     Version:    Accelerate-1
+
+     Copyright:  Copyright (c) 2000-2017 by Apple Inc. All rights reserved.
+
+     Bugs:       For bug reports, consult the following page on
+                 the World Wide Web:
+
+                     http://developer.apple.com/bugreporter/
+
+*/
+#ifndef __ACCELERATE__
+#define __ACCELERATE__
+
+#ifndef __VECLIB__
+#include "../Frameworks/vecLib.framework/Headers/vecLib.h"
+#endif
+
+#ifndef VIMAGE_H
+#include <vImage/vImage.h>
+#endif
+
+#endif /* __ACCELERATE__ */

```