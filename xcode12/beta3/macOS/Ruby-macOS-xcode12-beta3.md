#Ruby.framework

``` diff
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Ruby.framework/Headers/ruby/config.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Ruby.framework/Headers/ruby/config.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Ruby.framework/Headers/ruby/config.h	2020-06-06 06:26:25.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Ruby.framework/Headers/ruby/config.h	2020-07-17 06:24:20.000000000 -0400
@@ -228,7 +228,6 @@
 #define HAVE_DUP2 1
 #define HAVE_ERF 1
 #define HAVE_FFS 1
-#define HAVE_FINITE 1
 #define HAVE_FLOCK 1
 #define HAVE_HYPOT 1
 #define HAVE_ISINF 1
@@ -406,10 +405,13 @@
 #define RUBY_JMP_BUF sigjmp_buf
 #define USE_MJIT 1
 #define HAVE_PTHREAD_H 1
+#if defined __arm64e__ &&! defined RUBY_PLATFORM_CPU
+#define RUBY_PLATFORM_CPU "arm64e"
+#endif /* defined __arm64e__ &&! defined RUBY_PLATFORM_CPU */
 #if defined __x86_64__ &&! defined RUBY_PLATFORM_CPU
 #define RUBY_PLATFORM_CPU "x86_64"
 #endif /* defined __x86_64__ &&! defined RUBY_PLATFORM_CPU */
-#define RUBY_PLATFORM_OS "darwin19"
+#define RUBY_PLATFORM_OS "darwin20"
 #define RUBY_ARCH "universal-"RUBY_PLATFORM_OS
 #define RUBY_PLATFORM "universal."RUBY_PLATFORM_CPU"-"RUBY_PLATFORM_OS
 #endif /* INCLUDE_RUBY_CONFIG_H */
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Ruby.framework/Headers/ruby/rb_mjit_min_header-2.6.3-arm64e.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Ruby.framework/Headers/ruby/rb_mjit_min_header-2.6.3-arm64e.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Ruby.framework/Headers/ruby/rb_mjit_min_header-2.6.3-arm64e.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Ruby.framework/Headers/ruby/rb_mjit_min_header-2.6.3-arm64e.h	2020-07-17 02:24:45.000000000 -0400
@@ -0,0 +1 @@
+#error MJIT does not support '/Applications/Xcode.app/Contents/Developer/Toolchains/OSX11.0.xctoolchain/usr/bin/clang -arch arm64e' yet
\ No newline at end of file
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Ruby.framework/Headers/ruby/rb_mjit_min_header-2.6.3-x86_64.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Ruby.framework/Headers/ruby/rb_mjit_min_header-2.6.3-x86_64.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Ruby.framework/Headers/ruby/rb_mjit_min_header-2.6.3-x86_64.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Ruby.framework/Headers/ruby/rb_mjit_min_header-2.6.3-x86_64.h	2020-07-17 02:24:45.000000000 -0400
@@ -0,0 +1 @@
+#error MJIT does not support '/Applications/Xcode.app/Contents/Developer/Toolchains/OSX11.0.xctoolchain/usr/bin/clang -arch x86_64' yet
\ No newline at end of file
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Ruby.framework/Headers/ruby/rb_mjit_min_header-2.6.3.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Ruby.framework/Headers/ruby/rb_mjit_min_header-2.6.3.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Ruby.framework/Headers/ruby/rb_mjit_min_header-2.6.3.h	2020-06-06 06:26:25.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/Ruby.framework/Headers/ruby/rb_mjit_min_header-2.6.3.h	2020-07-17 02:24:45.000000000 -0400
@@ -1 +1,8 @@
-#error MJIT does not support '/Applications/Xcode.app/Contents/Developer/Toolchains/OSX10.16.xctoolchain/usr/bin/clang -arch x86_64' yet
\ No newline at end of file
+#if 0
+#elif defined __arm64e__
+# include "rb_mjit_min_header-2.6.3-arm64e.h"
+#elif defined __x86_64__
+# include "rb_mjit_min_header-2.6.3-x86_64.h"
+#else
+# error unsupported platform
+#endif

```