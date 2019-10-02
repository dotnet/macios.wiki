#QuartzCore.framework

``` diff
diff -ruN /Applications/Xcode111-GM.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/QuartzCore.framework/Headers/CABase.h /Applications/Xcode112-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/QuartzCore.framework/Headers/CABase.h
--- /Applications/Xcode111-GM.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/QuartzCore.framework/Headers/CABase.h	2019-08-13 03:23:49.000000000 -0400
+++ /Applications/Xcode112-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/QuartzCore.framework/Headers/CABase.h	2019-09-27 13:36:08.000000000 -0400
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