#ImageIO.framework

``` diff
diff -ruN /Applications/Xcode93-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/ImageIO.framework/Headers/CGImageDestination.h /Applications/Xcode93-beta4.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/ImageIO.framework/Headers/CGImageDestination.h
--- /Applications/Xcode93-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/ImageIO.framework/Headers/CGImageDestination.h	2018-02-10 21:49:07.000000000 -0500
+++ /Applications/Xcode93-beta4.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/ImageIO.framework/Headers/CGImageDestination.h	2018-02-26 00:33:13.000000000 -0500
@@ -11,7 +11,6 @@
 
 typedef struct IIO_BRIDGED_TYPE(id) CGImageDestination * CGImageDestinationRef;
 
-#include <CoreGraphics/CoreGraphics.h>
 #include <ImageIO/CGImageSource.h>
 #include <ImageIO/CGImageMetadata.h>
 
diff -ruN /Applications/Xcode93-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/ImageIO.framework/Headers/CGImageProperties.h /Applications/Xcode93-beta4.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/ImageIO.framework/Headers/CGImageProperties.h
--- /Applications/Xcode93-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/ImageIO.framework/Headers/CGImageProperties.h	2018-02-09 01:13:04.000000000 -0500
+++ /Applications/Xcode93-beta4.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/ImageIO.framework/Headers/CGImageProperties.h	2018-02-26 00:24:40.000000000 -0500
@@ -7,7 +7,6 @@
 #ifndef __CGIMAGEPROPERTIES__
 #define __CGIMAGEPROPERTIES__
 
-#include <CoreGraphics/CGBase.h>
 #include <ImageIO/ImageIOBase.h>
 
 CF_IMPLICIT_BRIDGING_ENABLED
diff -ruN /Applications/Xcode93-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/ImageIO.framework/Headers/CGImageSource.h /Applications/Xcode93-beta4.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/ImageIO.framework/Headers/CGImageSource.h
--- /Applications/Xcode93-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/ImageIO.framework/Headers/CGImageSource.h	2018-02-09 01:13:04.000000000 -0500
+++ /Applications/Xcode93-beta4.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/ImageIO.framework/Headers/CGImageSource.h	2018-02-26 00:28:46.000000000 -0500
@@ -11,8 +11,7 @@
 
 typedef struct IIO_BRIDGED_TYPE(id) CGImageSource * CGImageSourceRef;
 
-#include <CoreGraphics/CoreGraphics.h>
-#include "CGImageMetadata.h"
+#include <ImageIO/CGImageMetadata.h>
 
 CF_IMPLICIT_BRIDGING_ENABLED
 
diff -ruN /Applications/Xcode93-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/ImageIO.framework/Headers/ImageIOBase.h /Applications/Xcode93-beta4.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/ImageIO.framework/Headers/ImageIOBase.h
--- /Applications/Xcode93-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/ImageIO.framework/Headers/ImageIOBase.h	2018-02-10 21:09:04.000000000 -0500
+++ /Applications/Xcode93-beta4.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/ImageIO.framework/Headers/ImageIOBase.h	2018-02-26 00:24:40.000000000 -0500
@@ -9,6 +9,7 @@
 #define __IMAGEIOBASE__
 
 #include <CoreFoundation/CoreFoundation.h>
+#include <CoreGraphics/CoreGraphics.h>
 
 #if defined(IMAGEIO_BUILDING_IMAGEIO)
 

```