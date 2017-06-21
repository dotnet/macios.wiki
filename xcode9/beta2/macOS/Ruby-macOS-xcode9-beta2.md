#Ruby.framework

``` diff
diff -ruN /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Ruby.framework/Headers/ruby/config.h /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Ruby.framework/Headers/ruby/config.h
--- /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Ruby.framework/Headers/ruby/config.h	2017-05-07 02:24:51.000000000 -0400
+++ /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/Ruby.framework/Headers/ruby/config.h	2017-06-10 18:57:44.000000000 -0400
@@ -358,12 +358,12 @@
 #define RUBY_LONGJMP(env,val) __builtin_longjmp((void **)(env),val)
 #define RUBY_JMP_BUF jmp_buf
 #define HAVE_PTHREAD_H 1
-#if defined __i386__
-#define RUBY_PLATFORM_CPU "i386"
-#endif /* defined __i386__ */
 #if defined __x86_64__
 #define RUBY_PLATFORM_CPU "x86_64"
 #endif /* defined __x86_64__ */
+#if defined __i386__
+#define RUBY_PLATFORM_CPU "i386"
+#endif /* defined __i386__ */
 #define RUBY_PLATFORM_OS "darwin17"
 #define RUBY_ARCH "universal-"RUBY_PLATFORM_OS
 #define RUBY_PLATFORM "universal."RUBY_PLATFORM_CPU"-"RUBY_PLATFORM_OS

```