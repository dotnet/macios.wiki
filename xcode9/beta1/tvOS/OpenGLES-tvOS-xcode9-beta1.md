# OpenGLES.framework
## Sebastien

``` diff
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
```