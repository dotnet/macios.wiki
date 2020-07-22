#JavaNativeFoundation.framework

``` diff
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/JavaNativeFoundation.framework/Headers/JNFThread.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/JavaNativeFoundation.framework/Headers/JNFThread.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/JavaNativeFoundation.framework/Headers/JNFThread.h	2020-06-06 08:29:44.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/JavaNativeFoundation.framework/Headers/JNFThread.h	2020-07-17 06:24:34.000000000 -0400
@@ -32,13 +32,13 @@
  *
  * Provide a pointer to a JNFThreadContext to pass to JNFReleaseEnv().
  */
-JNF_EXPORT extern JNIEnv *JNFObtainEnv(JNFThreadContext *context) API_DEPRECATED("This functionality is no longer supported and may stop working in a future version of macOS.", macos(10.10, 10.16));
+JNF_EXPORT extern JNIEnv *JNFObtainEnv(JNFThreadContext *context) API_DEPRECATED("This functionality is no longer supported and may stop working in a future version of macOS.", macos(10.10, 11.0));
 
 /*
  * Release the JNIEnv for this thread, and detaches the current thread from the VM if
  * it was not already attached.
  */
-JNF_EXPORT extern void JNFReleaseEnv(JNIEnv *env, JNFThreadContext *context) API_DEPRECATED("This functionality is no longer supported and may stop working in a future version of macOS.", macos(10.10, 10.16));
+JNF_EXPORT extern void JNFReleaseEnv(JNIEnv *env, JNFThreadContext *context) API_DEPRECATED("This functionality is no longer supported and may stop working in a future version of macOS.", macos(10.10, 11.0));
 
 
 #if __BLOCKS__
@@ -48,7 +48,7 @@
  * block that accepts the obtained JNIEnv.
  */
 typedef void (^JNIEnvBlock)(JNIEnv *);
-JNF_EXPORT extern void JNFPerformEnvBlock(JNFThreadContext context, JNIEnvBlock block) API_DEPRECATED("This functionality is no longer supported and may stop working in a future version of macOS.", macos(10.10, 10.16));
+JNF_EXPORT extern void JNFPerformEnvBlock(JNFThreadContext context, JNIEnvBlock block) API_DEPRECATED("This functionality is no longer supported and may stop working in a future version of macOS.", macos(10.10, 11.0));
 
 #endif
 

```