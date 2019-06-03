#Tk.framework

``` diff
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Tk.framework/Headers/tk-private/tkIntPlatDecls.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Tk.framework/Headers/tk-private/tkIntPlatDecls.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Tk.framework/Headers/tk-private/tkIntPlatDecls.h	2018-08-17 20:34:13.000000000 -0400
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Tk.framework/Headers/tk-private/tkIntPlatDecls.h	2019-05-18 22:49:57.000000000 -0400
@@ -15,6 +15,14 @@
 #ifndef _TKINTPLATDECLS
 #define _TKINTPLATDECLS
 
+#include <os/availability.h>
+
+/*
+ * The system version of Tk is deprecated.
+ * Please include your own version of the library in your project.
+ */
+API_DEPRECATED_BEGIN("Tk API deprecated.", macos(10.0, 10.15))
+
 #ifdef BUILD_tk
 #undef TCL_STORAGE_CLASS
 #define TCL_STORAGE_CLASS DLLEXPORT
@@ -1092,4 +1100,6 @@
 #undef TCL_STORAGE_CLASS
 #define TCL_STORAGE_CLASS DLLIMPORT
 
+API_DEPRECATED_END
+
 #endif /* _TKINTPLATDECLS */
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Tk.framework/Headers/tk.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Tk.framework/Headers/tk.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Tk.framework/Headers/tk.h	2018-08-17 20:34:13.000000000 -0400
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Tk.framework/Headers/tk.h	2019-05-18 22:49:57.000000000 -0400
@@ -18,6 +18,14 @@
 #ifndef _TK
 #define _TK
 
+#include <os/availability.h>
+
+/*
+ * The system version of Tk is deprecated.
+ * Please include your own version of the library in your project.
+ */
+API_DEPRECATED_BEGIN("Tk API deprecated.", macos(10.0, 10.15))
+
 #include <tcl.h>
 #if (TCL_MAJOR_VERSION != 8) || (TCL_MINOR_VERSION != 5)
 #	error Tk 8.5 must be compiled with tcl.h from Tcl 8.5
@@ -1594,6 +1602,8 @@
 }
 #endif
 
+API_DEPRECATED_END
+
 #endif /* _TK */
 
 /*
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Tk.framework/Headers/tkDecls.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Tk.framework/Headers/tkDecls.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Tk.framework/Headers/tkDecls.h	2018-08-17 20:34:13.000000000 -0400
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Tk.framework/Headers/tkDecls.h	2019-05-18 22:49:57.000000000 -0400
@@ -14,6 +14,14 @@
 #ifndef _TKDECLS
 #define _TKDECLS
 
+#include <os/availability.h>
+
+/*
+ * The system version of Tk is deprecated.
+ * Please include your own version of the library in your project.
+ */
+API_DEPRECATED_BEGIN("Tk API deprecated.", macos(10.0, 10.15))
+
 #ifdef BUILD_tk
 #undef TCL_STORAGE_CLASS
 #define TCL_STORAGE_CLASS DLLEXPORT
@@ -3076,5 +3084,7 @@
 #undef TCL_STORAGE_CLASS
 #define TCL_STORAGE_CLASS DLLIMPORT
 
+API_DEPRECATED_END
+
 #endif /* _TKDECLS */
 
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Tk.framework/Headers/tkPlatDecls.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Tk.framework/Headers/tkPlatDecls.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Tk.framework/Headers/tkPlatDecls.h	2018-08-17 20:34:13.000000000 -0400
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Tk.framework/Headers/tkPlatDecls.h	2019-05-18 22:49:57.000000000 -0400
@@ -14,6 +14,14 @@
 #ifndef _TKPLATDECLS
 #define _TKPLATDECLS
 
+#include <os/availability.h>
+
+/*
+ * The system version of Tk is deprecated.
+ * Please include your own version of the library in your project.
+ */
+API_DEPRECATED_BEGIN("Tk API deprecated.", macos(10.0, 10.15))
+
 #ifdef BUILD_tk
 #undef TCL_STORAGE_CLASS
 #define TCL_STORAGE_CLASS DLLEXPORT
@@ -250,4 +258,6 @@
 #undef TCL_STORAGE_CLASS
 #define TCL_STORAGE_CLASS DLLIMPORT
 
+API_DEPRECATED_END
+
 #endif /* _TKPLATDECLS */

```