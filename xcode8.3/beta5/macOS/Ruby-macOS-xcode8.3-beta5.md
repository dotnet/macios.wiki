#Ruby.framework

``` diff
diff -ruN /Applications/Xcode83-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/Ruby.framework/Headers/ruby/config.h /Applications/Xcode83-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/Ruby.framework/Headers/ruby/config.h
--- /Applications/Xcode83-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/Ruby.framework/Headers/ruby/config.h	2017-02-08 18:25:39.000000000 -0600
+++ /Applications/Xcode83-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/Ruby.framework/Headers/ruby/config.h	2017-02-07 00:05:40.000000000 -0600
@@ -280,10 +280,10 @@
 #define LIBDIR_BASENAME "lib"
 #define HAVE_PTHREAD_H 1
 #define RUBY_EXEC_PREFIX "/System/Library/Frameworks/Ruby.framework/Versions/2.0/usr"
-#if defined __x86_64__
-#define RUBY_PLATFORM_CPU "x86_64"
-#endif /* defined __x86_64__ */
 #if defined __i386__
 #define RUBY_PLATFORM_CPU "i386"
 #endif /* defined __i386__ */
+#if defined __x86_64__
+#define RUBY_PLATFORM_CPU "x86_64"
+#endif /* defined __x86_64__ */
 #endif /* INCLUDE_RUBY_CONFIG_H */

```