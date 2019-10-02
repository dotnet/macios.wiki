#ImageIO.framework

``` diff
diff -ruN /Applications/Xcode111-GM.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/ImageIO.framework/Headers/ImageIO.h /Applications/Xcode112-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/ImageIO.framework/Headers/ImageIO.h
--- /Applications/Xcode111-GM.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/ImageIO.framework/Headers/ImageIO.h	2019-08-13 03:24:15.000000000 -0400
+++ /Applications/Xcode112-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/ImageIO.framework/Headers/ImageIO.h	2019-09-27 13:36:38.000000000 -0400
@@ -17,4 +17,6 @@
 
 #include <ImageIO/CGImageMetadata.h>
 
+#include <ImageIO/CGImageAnimation.h>
+
 #endif  /* __IMAGEIO__ */

```