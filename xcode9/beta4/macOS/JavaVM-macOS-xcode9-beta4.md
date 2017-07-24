#JavaVM.framework

``` diff
diff -ruN /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/JavaVM.framework/Headers/JDWP.h /Applications/Xcode9-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/JavaVM.framework/Headers/JDWP.h
--- /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/JavaVM.framework/Headers/JDWP.h	2017-06-23 23:30:19.000000000 -0400
+++ /Applications/Xcode9-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/JavaVM.framework/Headers/JDWP.h	2017-07-07 17:34:11.000000000 -0400
@@ -9,6 +9,7 @@
 #define JDWP_JDWP_H
 
 #include "JDWPCommands.h"
+#include "jni_md.h"
 
 /*                         
  * JDWPCommands.h is the javah'ed version of all the constants defined

```