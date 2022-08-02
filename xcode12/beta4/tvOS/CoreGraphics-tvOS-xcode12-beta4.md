#CoreGraphics.framework
https://github.com/xamarin/xamarin-macios/pull/9299

``` diff
diff -ruN /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreGraphics.framework/Headers/CGBase.h /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreGraphics.framework/Headers/CGBase.h
--- /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreGraphics.framework/Headers/CGBase.h	2020-07-17 15:48:03.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreGraphics.framework/Headers/CGBase.h	2020-07-30 18:55:19.000000000 -0400
@@ -185,6 +185,23 @@
 #define CG_UNAVAILABLE_DESKTOP API_UNAVAILABLE(macos)
 #define CG_UNAVAILABLE_EMBEDDED API_UNAVAILABLE(ios, tvos, watchos)
 
+#if defined(CG_LINUX) || defined(TARGET_OS_LINUX)  
+# undef __OSX_AVAILABLE_STARTING
+# undef __OSX_AVAILABLE_BUT_DEPRECATED
+# undef CG_AVAILABLE_STARTING
+# undef CG_AVAILABLE_STARTING_IOS
+# undef CG_AVAILABLE_BUT_DEPRECATED
+# undef CG_UNAVAILABLE_DESKTOP
+# undef CG_UNAVAILABLE_EMBEDDED
+
+# if defined(__x86_64__)
+    typedef unsigned int    boolean_t;
+# else
+    typedef int        boolean_t;
+# endif
+
+# define CG_OS_VERSION_2020 1
+#else
 # if TARGET_OS_OSX
 #  define CG_OSX_VERSION(v) ((v) > 0 && __MAC_OS_X_VERSION_MAX_ALLOWED >= (v))
 # else
@@ -218,6 +235,7 @@
                              CG_TV_VERSION(__TVOS_14_0)      || \
                              CG_WATCH_VERSION(__WATCHOS_7_0) || \
                              CG_BRIDGE_VERSION(50000))
+#endif
 
 #ifndef __OSX_AVAILABLE_STARTING
 # define __OSX_AVAILABLE_STARTING(m0,i)

```