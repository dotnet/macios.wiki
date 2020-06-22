#PCSC.framework

``` diff
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PCSC.framework/Headers/mscdefines.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PCSC.framework/Headers/mscdefines.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PCSC.framework/Headers/mscdefines.h	2020-02-29 01:49:22.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/PCSC.framework/Headers/mscdefines.h	2020-06-06 05:33:12.000000000 -0400
@@ -48,7 +48,7 @@
 #ifdef WIN32
 #include "../win32/win32_pcsclite.h"
 #else
-#include "pcsclite.h"
+#include <PCSC/pcsclite.h>
 #endif
 
 #ifndef __APPLE__

```