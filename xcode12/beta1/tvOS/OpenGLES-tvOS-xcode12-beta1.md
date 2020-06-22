#OpenGLES.framework

``` diff
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/OpenGLES.framework/Headers/EAGL.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/OpenGLES.framework/Headers/EAGL.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/OpenGLES.framework/Headers/EAGL.h	2020-03-06 13:48:39.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/OpenGLES.framework/Headers/EAGL.h	2020-06-18 10:47:29.000000000 -0400
@@ -56,7 +56,7 @@
 	struct _EAGLSharegroupPrivate *_private;
 }
 
-@property (nullable, copy, nonatomic) NSString* debugLabel NS_AVAILABLE_IOS(6_0);
+@property (nullable, copy, nonatomic) NSString* debugLabel API_AVAILABLE(ios(6.0));
 
 @end
 
@@ -82,8 +82,8 @@
 @property (readonly)          EAGLRenderingAPI   API;
 @property (nonnull, readonly) EAGLSharegroup*    sharegroup;
 
-@property (nullable, copy, nonatomic) NSString* debugLabel NS_AVAILABLE_IOS(6_0);
-@property (getter=isMultiThreaded, nonatomic) BOOL multiThreaded NS_AVAILABLE_IOS(7_1);
+@property (nullable, copy, nonatomic) NSString* debugLabel API_AVAILABLE(ios(6.0));
+@property (getter=isMultiThreaded, nonatomic) BOOL multiThreaded API_AVAILABLE(ios(7.1));
 @end
 
 NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/OpenGLES.framework/Headers/EAGLDrawable.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/OpenGLES.framework/Headers/EAGLDrawable.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/OpenGLES.framework/Headers/EAGLDrawable.h	2020-03-06 13:48:39.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/OpenGLES.framework/Headers/EAGLDrawable.h	2020-06-18 10:47:29.000000000 -0400
@@ -34,7 +34,7 @@
 /************************************************************************/
 EAGL_EXTERN NSString * const kEAGLColorFormatRGBA8;
 EAGL_EXTERN NSString * const kEAGLColorFormatRGB565;
-EAGL_EXTERN NSString * const kEAGLColorFormatSRGBA8 NS_AVAILABLE_IOS(7_0);
+EAGL_EXTERN NSString * const kEAGLColorFormatSRGBA8 API_AVAILABLE(ios(7.0));
 
 /************************************************************************/
 /* EAGLDrawable Interface                                               */

```