#CoreVideo.framework

``` diff
diff -ruN /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreVideo.framework/Headers/CVPixelBufferIOSurface.h /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreVideo.framework/Headers/CVPixelBufferIOSurface.h
--- /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreVideo.framework/Headers/CVPixelBufferIOSurface.h	2017-06-09 18:46:44.000000000 -0400
+++ /Applications/Xcode9-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreVideo.framework/Headers/CVPixelBufferIOSurface.h	2017-06-30 00:12:14.000000000 -0400
@@ -17,6 +17,8 @@
 #define __COREVIDEO_CVPIXELBUFFERIOSURFACE_H__ 1
 
 #include <TargetConditionals.h>
+#include <CoreVideo/CVBase.h>
+#include <CoreVideo/CVPixelBuffer.h>
 
 #if COREVIDEO_SUPPORTS_IOSURFACE
 #if COREVIDEO_USE_IOSURFACEREF

```