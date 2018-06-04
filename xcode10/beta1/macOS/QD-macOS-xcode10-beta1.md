#QD.framework

``` diff
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/ApplicationServices.framework/Frameworks/QD.framework/Headers/QDAvailability.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/ApplicationServices.framework/Frameworks/QD.framework/Headers/QDAvailability.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/ApplicationServices.framework/Frameworks/QD.framework/Headers/QDAvailability.h	1969-12-31 16:00:00.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/ApplicationServices.framework/Frameworks/QD.framework/Headers/QDAvailability.h	2018-05-15 12:38:09.000000000 -0700
@@ -0,0 +1,33 @@
+//
+//  QDAvailability.h
+//  Quickdraw
+//
+//  Copyright © 2018 Apple Inc. All rights reserved.
+//
+
+#ifndef __QD_AVAILIBILITY__
+#define __QD_AVAILIBILITY__
+
+#ifndef __OS_AVAILABILITY__
+#include <os/availibility.h>
+#endif
+
+// The "_R" variation of the macros is for "retroactive"
+// Functions declared with it were not deprecated until macOSLiberty, though they should have been by 10.4
+
+#undef QD_AVAILABLE_BUT_DEPRECATED2
+
+#if QD_BUILDING_QD
+
+#define QD_AVAILABLE_BUT_DEPRECATED(m0,m1)
+#define QD_AVAILABLE_BUT_DEPRECATED_R(m0,m1)
+
+#else
+
+#define QD_AVAILABLE_BUT_DEPRECATED(m0,m1) API_DEPRECATED("No longer supported", macos(m0,m1))
+#define QD_AVAILABLE_BUT_DEPRECATED_R(m0,m1) API_DEPRECATED("No longer supported", macos(m0,m1))
+
+#endif
+
+
+#endif /* __QD_AVAILIBILITY__ */

```