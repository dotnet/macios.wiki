#OpenGLES.framework

``` diff
diff -ruN /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/OpenGLES.framework/Headers/EAGL.h /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/OpenGLES.framework/Headers/EAGL.h
--- /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/OpenGLES.framework/Headers/EAGL.h	2017-06-09 18:43:51.000000000 -0400
+++ /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/OpenGLES.framework/Headers/EAGL.h	2017-06-29 00:57:53.000000000 -0400
@@ -75,8 +75,8 @@
 + (BOOL)                     setCurrentContext:(nullable EAGLContext*) context;
 + (nullable EAGLContext*)    currentContext;
 
-@property (readonly)           EAGLRenderingAPI   API;
-@property (nullable, readonly) EAGLSharegroup*    sharegroup;
+@property (readonly)          EAGLRenderingAPI   API;
+@property (nonnull, readonly) EAGLSharegroup*    sharegroup;
 
 @property (nullable, copy, nonatomic) NSString* debugLabel NS_AVAILABLE_IOS(6_0);
 @property (getter=isMultiThreaded, nonatomic) BOOL multiThreaded NS_AVAILABLE_IOS(7_1);

```