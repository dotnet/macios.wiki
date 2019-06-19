# QuartzCore.framework
## Sebastien

``` diff
diff -ruN /tmp/67513-15552/QuartzCore.framework/Headers/CAEDRMetadata.h /Applications/Xcode11-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/QuartzCore.framework/Headers/CAEDRMetadata.h
--- /tmp/67513-15552/QuartzCore.framework/Headers/CAEDRMetadata.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode11-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/QuartzCore.framework/Headers/CAEDRMetadata.h	2019-06-13 23:50:39.000000000 -0400
@@ -0,0 +1,10 @@
+/* CoreAnimation - CAEDRMetadata.h
+
+ Copyright (c) 2018, Apple Inc.
+ All rights reserved. */
+
+#ifndef CAEDRMetadata_h
+#define CAEDRMetadata_h
+
+
+#endif /* CAEDRMetadata_h */
diff -ruN /tmp/67513-15552/QuartzCore.framework/Headers/CAMetalLayer.h /Applications/Xcode11-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/QuartzCore.framework/Headers/CAMetalLayer.h
--- /tmp/67513-15552/QuartzCore.framework/Headers/CAMetalLayer.h	2019-06-17 14:07:52.000000000 -0400
+++ /Applications/Xcode11-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/QuartzCore.framework/Headers/CAMetalLayer.h	2019-06-14 04:56:50.000000000 -0400
@@ -4,6 +4,7 @@
    All rights reserved. */
 
 #import <QuartzCore/CALayer.h>
+#import <QuartzCore/CAEDRMetadata.h>
 #import <Metal/MTLPixelFormat.h>
 #import <Metal/MTLDrawable.h>
 
diff -ruN /tmp/67513-15552/QuartzCore.framework/Headers/CoreAnimation.h /Applications/Xcode11-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/QuartzCore.framework/Headers/CoreAnimation.h
--- /tmp/67513-15552/QuartzCore.framework/Headers/CoreAnimation.h	2019-06-17 14:07:52.000000000 -0400
+++ /Applications/Xcode11-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/QuartzCore.framework/Headers/CoreAnimation.h	2019-06-13 23:50:39.000000000 -0400
@@ -30,6 +30,7 @@
 #import <QuartzCore/CATransform3D.h>
 #import <QuartzCore/CATransformLayer.h>
 #import <QuartzCore/CAValueFunction.h>
+#import <QuartzCore/CAEDRMetadata.h>
 #endif
 
 #endif /* COREANIMATION_H */

```