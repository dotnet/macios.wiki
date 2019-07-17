#QuartzCore.framework

``` diff
diff -ruN /tmp/25765-3964/QuartzCore.framework/Headers/CAEDRMetadata.h /Applications/Xcode11-beta4.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/QuartzCore.framework/Headers/CAEDRMetadata.h
--- /tmp/25765-3964/QuartzCore.framework/Headers/CAEDRMetadata.h	2019-07-17 15:22:34.000000000 -0400
+++ /Applications/Xcode11-beta4.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/QuartzCore.framework/Headers/CAEDRMetadata.h	1969-12-31 19:00:00.000000000 -0500
@@ -1,10 +0,0 @@
-/* CoreAnimation - CAEDRMetadata.h
-
- Copyright (c) 2018, Apple Inc.
- All rights reserved. */
-
-#ifndef CAEDRMetadata_h
-#define CAEDRMetadata_h
-
-
-#endif /* CAEDRMetadata_h */
diff -ruN /tmp/25765-3964/QuartzCore.framework/Headers/CAMetalLayer.h /Applications/Xcode11-beta4.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/QuartzCore.framework/Headers/CAMetalLayer.h
--- /tmp/25765-3964/QuartzCore.framework/Headers/CAMetalLayer.h	2019-07-17 15:22:34.000000000 -0400
+++ /Applications/Xcode11-beta4.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/QuartzCore.framework/Headers/CAMetalLayer.h	2019-07-11 10:32:21.000000000 -0400
@@ -4,7 +4,6 @@
    All rights reserved. */
 
 #import <QuartzCore/CALayer.h>
-#import <QuartzCore/CAEDRMetadata.h>
 #import <Metal/MTLPixelFormat.h>
 #import <Metal/MTLDrawable.h>
 
diff -ruN /tmp/25765-3964/QuartzCore.framework/Headers/CoreAnimation.h /Applications/Xcode11-beta4.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/QuartzCore.framework/Headers/CoreAnimation.h
--- /tmp/25765-3964/QuartzCore.framework/Headers/CoreAnimation.h	2019-07-17 15:22:34.000000000 -0400
+++ /Applications/Xcode11-beta4.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/QuartzCore.framework/Headers/CoreAnimation.h	2019-07-11 10:31:08.000000000 -0400
@@ -30,7 +30,6 @@
 #import <QuartzCore/CATransform3D.h>
 #import <QuartzCore/CATransformLayer.h>
 #import <QuartzCore/CAValueFunction.h>
-#import <QuartzCore/CAEDRMetadata.h>
 #endif
 
 #endif /* COREANIMATION_H */

```