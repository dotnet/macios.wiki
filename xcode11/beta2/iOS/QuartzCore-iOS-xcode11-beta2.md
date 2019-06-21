# QuartzCore.framework
https://github.com/xamarin/xamarin-macios/pull/6397

``` diff
diff -ruN /tmp/59035-583/QuartzCore.framework/Headers/CAMetalLayer.h /Applications/Xcode11-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/QuartzCore.framework/Headers/CAMetalLayer.h
--- /tmp/59035-583/QuartzCore.framework/Headers/CAMetalLayer.h	2019-06-17 14:06:47.000000000 -0400
+++ /Applications/Xcode11-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/QuartzCore.framework/Headers/CAMetalLayer.h	2019-06-14 04:56:50.000000000 -0400
@@ -4,6 +4,7 @@
    All rights reserved. */
 
 #import <QuartzCore/CALayer.h>
+#import <QuartzCore/CAEDRMetadata.h>
 #import <Metal/MTLPixelFormat.h>
 #import <Metal/MTLDrawable.h>
 
diff -ruN /tmp/59035-583/QuartzCore.framework/Headers/CoreAnimation.h /Applications/Xcode11-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/QuartzCore.framework/Headers/CoreAnimation.h
--- /tmp/59035-583/QuartzCore.framework/Headers/CoreAnimation.h	2019-06-17 14:06:47.000000000 -0400
+++ /Applications/Xcode11-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/QuartzCore.framework/Headers/CoreAnimation.h	2019-06-14 04:56:50.000000000 -0400
@@ -30,6 +30,7 @@
 #import <QuartzCore/CATransform3D.h>
 #import <QuartzCore/CATransformLayer.h>
 #import <QuartzCore/CAValueFunction.h>
+#import <QuartzCore/CAEDRMetadata.h>
 #endif
 
 #endif /* COREANIMATION_H */

```