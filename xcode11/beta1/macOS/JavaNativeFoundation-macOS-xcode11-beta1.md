#JavaNativeFoundation.framework

``` diff
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/JavaVM.framework/Frameworks/JavaNativeFoundation.framework/Headers/JNFAssert.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/JavaVM.framework/Frameworks/JavaNativeFoundation.framework/Headers/JNFAssert.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/JavaVM.framework/Frameworks/JavaNativeFoundation.framework/Headers/JNFAssert.h	2018-08-17 20:07:02.000000000 -0400
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/JavaVM.framework/Frameworks/JavaNativeFoundation.framework/Headers/JNFAssert.h	2019-05-18 22:05:12.000000000 -0400
@@ -26,10 +26,10 @@
 
 JNF_EXPORT void JNFDebugWarning(const char *fmt, ...);
 
-#ifdef JAVA_ASSERTIONS_ON
-
 JNF_EXPORT void JNFAssertionFailure(const char *file, int line, const char *condition, const char *msg);
 
+#ifdef JAVA_ASSERTIONS_ON
+
 #define JNF_ASSERT_FAILURE(condition, msg)					\
 	JNFAssertionFailure(__FILE__, __LINE__, condition, msg)	\
 
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/JavaVM.framework/Frameworks/JavaNativeFoundation.framework/Headers/JNFAutoreleasePool.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/JavaVM.framework/Frameworks/JavaNativeFoundation.framework/Headers/JNFAutoreleasePool.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/JavaVM.framework/Frameworks/JavaNativeFoundation.framework/Headers/JNFAutoreleasePool.h	2018-08-17 20:07:02.000000000 -0400
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/JavaVM.framework/Frameworks/JavaNativeFoundation.framework/Headers/JNFAutoreleasePool.h	2019-05-18 22:05:13.000000000 -0400
@@ -17,7 +17,7 @@
 
 // JNFNativeMethodEnter - called on entry to each native method by the
 // JNF_COCOA_ENTER(env) macro in JNFJNI.h
-JNF_EXPORT JNFAutoreleasePoolToken *JNFNativeMethodEnter();
+JNF_EXPORT JNFAutoreleasePoolToken *JNFNativeMethodEnter(void);
 
 // JNFNativeMethodExit - called on exit from each native method by the
 // JNF_COCOA_EXIT(env) macro in JNFJNI.h
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/JavaVM.framework/Frameworks/JavaNativeFoundation.framework/Headers/JNFRunLoop.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/JavaVM.framework/Frameworks/JavaNativeFoundation.framework/Headers/JNFRunLoop.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/JavaVM.framework/Frameworks/JavaNativeFoundation.framework/Headers/JNFRunLoop.h	2018-08-17 20:07:03.000000000 -0400
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/JavaVM.framework/Frameworks/JavaNativeFoundation.framework/Headers/JNFRunLoop.h	2019-05-18 22:05:13.000000000 -0400
@@ -18,7 +18,7 @@
 + (NSString *)javaRunLoopMode;
 + (void)performOnMainThread:(SEL)aSelector on:(id)target withObject:(id)arg waitUntilDone:(BOOL)wait;
 #if __BLOCKS__
-+ (void)performOnMainThreadWaiting:(BOOL)waitUntilDone withBlock:(void (^)())block;
++ (void)performOnMainThreadWaiting:(BOOL)waitUntilDone withBlock:(void (^)(void))block;
 #endif
 
 @end
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/JavaVM.framework/Frameworks/JavaNativeFoundation.framework/Headers/JNFRunnable.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/JavaVM.framework/Frameworks/JavaNativeFoundation.framework/Headers/JNFRunnable.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/JavaVM.framework/Frameworks/JavaNativeFoundation.framework/Headers/JNFRunnable.h	2018-08-17 20:07:03.000000000 -0400
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/JavaVM.framework/Frameworks/JavaNativeFoundation.framework/Headers/JNFRunnable.h	2019-05-18 22:05:13.000000000 -0400
@@ -14,6 +14,6 @@
 @interface JNFRunnable : NSObject { }
 + (NSInvocation *) invocationWithRunnable:(jobject)runnable withEnv:(JNIEnv *)env;
 #if __BLOCKS__
-+ (void(^)()) blockWithRunnable:(jobject)runnable withEnv:(JNIEnv *)env;
++ (void(^)(void)) blockWithRunnable:(jobject)runnable withEnv:(JNIEnv *)env;
 #endif
 @end

```