#QuartzCore.framework

``` diff
diff -ruN /tmp/4000-14591/QuartzCore.framework/Headers/CABase.h /Applications/Xcode11-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/QuartzCore.framework/Headers/CABase.h
--- /tmp/4000-14591/QuartzCore.framework/Headers/CABase.h	2019-09-10 16:31:37.000000000 -0400
+++ /Applications/Xcode11-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/QuartzCore.framework/Headers/CABase.h	2019-08-19 01:46:14.000000000 -0400
@@ -85,16 +85,6 @@
 # endif
 #endif
 
-#ifdef CA_BUILD_TESTABLE
-#  define CA_TEST 1
-#  define CA_TESTABLE CA_EXTERN
-#  define CA_TESTABLE_CLASS __attribute__((visibility("default")))
-#else
-#  define CA_TEST 0
-#  define CA_TESTABLE CA_HIDDEN
-#  define CA_TESTABLE_CLASS CA_HIDDEN
-#endif
-
 #ifndef CA_PURE
 # if CA_GNUC (3, 0)
 #  define CA_PURE __attribute__ ((pure))

```