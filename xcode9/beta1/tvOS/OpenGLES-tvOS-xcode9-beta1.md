# OpenGLES.framework
## Sebastien

``` diff
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/OpenGLES.framework/Headers/EAGL.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/OpenGLES.framework/Headers/EAGL.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/OpenGLES.framework/Headers/EAGL.h	2016-07-27 14:42:18.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/OpenGLES.framework/Headers/EAGL.h	2017-05-18 21:08:36.000000000 -0400
@@ -34,6 +34,7 @@
 	kEAGLRenderingAPIOpenGLES3 = 3,
 };
 
+NS_ASSUME_NONNULL_BEGIN
 
 /************************************************************************/
 /* EAGL Functions                                                       */
@@ -52,7 +53,7 @@
 	struct _EAGLSharegroupPrivate *_private;
 }
 
-@property (copy, nonatomic) NSString* debugLabel NS_AVAILABLE_IOS(6_0);
+@property (nullable, copy, nonatomic) NSString* debugLabel NS_AVAILABLE_IOS(6_0);
 
 @end
 
@@ -67,20 +68,21 @@
 	struct _EAGLContextPrivate *_private;
 }
 
-- (instancetype) init NS_UNAVAILABLE;
-- (instancetype) initWithAPI:(EAGLRenderingAPI) api;
-- (instancetype) initWithAPI:(EAGLRenderingAPI) api sharegroup:(EAGLSharegroup*) sharegroup NS_DESIGNATED_INITIALIZER;
+- (nullable instancetype) init NS_UNAVAILABLE;
+- (nullable instancetype) initWithAPI:(EAGLRenderingAPI) api;
+- (nullable instancetype) initWithAPI:(EAGLRenderingAPI) api sharegroup:(EAGLSharegroup*) sharegroup NS_DESIGNATED_INITIALIZER;
 
-+ (BOOL)            setCurrentContext:(EAGLContext*) context;
-+ (EAGLContext*)    currentContext;
++ (BOOL)                     setCurrentContext:(nullable EAGLContext*) context;
++ (nullable EAGLContext*)    currentContext;
 
-@property (readonly) EAGLRenderingAPI   API;
-@property (readonly) EAGLSharegroup*    sharegroup;
+@property (readonly)           EAGLRenderingAPI   API;
+@property (nullable, readonly) EAGLSharegroup*    sharegroup;
 
-@property (copy, nonatomic) NSString* debugLabel NS_AVAILABLE_IOS(6_0);
+@property (nullable, copy, nonatomic) NSString* debugLabel NS_AVAILABLE_IOS(6_0);
 @property (getter=isMultiThreaded, nonatomic) BOOL multiThreaded NS_AVAILABLE_IOS(7_1);
 @end
 
+NS_ASSUME_NONNULL_END
 
 #endif /* _EAGL_H_ */
 
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/OpenGLES.framework/Headers/EAGLDrawable.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/OpenGLES.framework/Headers/EAGLDrawable.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/OpenGLES.framework/Headers/EAGLDrawable.h	2017-02-16 21:35:11.000000000 -0500
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/OpenGLES.framework/Headers/EAGLDrawable.h	2017-05-18 21:08:37.000000000 -0400
@@ -7,6 +7,7 @@
 
 #include <OpenGLES/EAGL.h>
 
+NS_ASSUME_NONNULL_BEGIN
 
 /************************************************************************/
 /* Keys for EAGLDrawable drawableProperties dictionary                  */
@@ -40,7 +41,7 @@
 @protocol EAGLDrawable
 
 /* Contains keys from kEAGLDrawableProperty* above */
-@property(copy) NSDictionary* drawableProperties;
+@property(nullable, copy) NSDictionary<NSString*, id>* drawableProperties;
 
 @end
 
@@ -48,7 +49,7 @@
 @interface EAGLContext (EAGLContextDrawableAdditions)
 
 /* Attaches an EAGLDrawable as storage for the OpenGL ES renderbuffer object bound to <target> */
-- (BOOL)renderbufferStorage:(NSUInteger)target fromDrawable:(id<EAGLDrawable>)drawable;
+- (BOOL)renderbufferStorage:(NSUInteger)target fromDrawable:(nullable id<EAGLDrawable>)drawable;
 
 /* Request the native window system display the OpenGL ES renderbuffer bound to <target> */
 - (BOOL)presentRenderbuffer:(NSUInteger)target;
@@ -61,6 +62,7 @@
 
 @end /* EAGLDrawable protocol */
 
+NS_ASSUME_NONNULL_END
 
 #endif /* _EAGL_DRAWABLE_H_ */
 
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/OpenGLES.framework/Headers/EAGLIOSurface.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/OpenGLES.framework/Headers/EAGLIOSurface.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/OpenGLES.framework/Headers/EAGLIOSurface.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/OpenGLES.framework/Headers/EAGLIOSurface.h	2017-05-18 21:08:36.000000000 -0400
@@ -0,0 +1,27 @@
+/*
+    Copyright:  (c) 2017 Apple Inc. All rights reserved.
+*/
+
+#ifndef _EAGL_IOSURFACE_H_
+#define _EAGL_IOSURFACE_H_
+
+#include <OpenGLES/EAGL.h>
+
+
+#if defined(__IPHONE_11_0)
+
+#include <IOSurface/IOSurfaceRef.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+@interface EAGLContext(IOSurface)
+- (BOOL)texImageIOSurface:(IOSurfaceRef)ioSurface target:(NSUInteger)target internalFormat:(NSUInteger)internalFormat width:(uint32_t)width height:(uint32_t)height format:(NSUInteger)format type:(NSUInteger)type plane:(uint32_t)plane NS_AVAILABLE_IOS(11_0);
+@end
+
+NS_ASSUME_NONNULL_END
+
+#endif
+
+
+#endif /* _EAGL_IOSURFACE_H_ */
+
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/OpenGLES.framework/Headers/OpenGLES.apinotes /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/OpenGLES.framework/Headers/OpenGLES.apinotes
--- /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/OpenGLES.framework/Headers/OpenGLES.apinotes	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/OpenGLES.framework/Headers/OpenGLES.apinotes	2017-05-18 21:08:36.000000000 -0400
@@ -0,0 +1,52 @@
+---
+Name: OpenGLES
+
+SwiftVersions:
+- Version: 3
+  Functions:
+  - Name: EAGLGetVersion
+    Parameters:
+    - Position: 0
+      Nullability: U
+    - Position: 1
+      Nullability: U
+  Classes:
+  - Name: EAGLContext
+    Properties:
+    - Name: debugLabel
+      PropertyKind: Instance
+      Nullability: U
+    - Name: sharegroup
+      PropertyKind: Instance
+      Nullability: U
+    Methods:
+    - Selector: "initWithAPI:"
+      MethodKind: Instance
+      NullabilityOfRet: U
+    - Selector: "initWithAPI:sharegroup:"
+      MethodKind: Instance
+      NullabilityOfRet: U
+    - Selector: "currentContext"
+      MethodKind: Class
+      NullabilityOfRet: U
+    - Selector: "setCurrentContext:"
+      MethodKind: Class
+      Parameters:
+      - Position: 0
+        Nullability: U
+    - Selector: "renderbufferStorage:fromDrawable:"
+      MethodKind: Instance
+      Parameters:
+      - Position: 1
+        Nullability: U
+  - Name: EAGLSharegroup
+    Properties:
+    - Name: debugLabel
+      PropertyKind: Instance
+      Nullability: U
+  Protocols:
+  - Name: EAGLDrawable
+    Properties:
+    - Name: drawableProperties
+      PropertyKind: Instance
+      Type: "NSDictionary*"

```