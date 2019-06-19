# CoreGraphics.framework
https://github.com/xamarin/xamarin-macios/pull/6337

``` diff
diff -ruN /tmp/67513-15552/CoreGraphics.framework/Headers/CGColorSpace.h /Applications/Xcode11-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreGraphics.framework/Headers/CGColorSpace.h
--- /tmp/67513-15552/CoreGraphics.framework/Headers/CGColorSpace.h	2019-06-17 14:07:52.000000000 -0400
+++ /Applications/Xcode11-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreGraphics.framework/Headers/CGColorSpace.h	2019-06-13 23:50:43.000000000 -0400
@@ -131,6 +131,14 @@
 CG_EXTERN const CFStringRef kCGColorSpaceITUR_2020_PQ_EOTF
 CG_AVAILABLE_STARTING(10.14, 12.0);
 
+CG_EXTERN const CFStringRef kCGColorSpaceDisplayP3_PQ_EOTF
+CG_AVAILABLE_STARTING(10.14.6, 13);
+
+CG_EXTERN const CFStringRef kCGColorSpaceDisplayP3_HLG
+CG_AVAILABLE_STARTING(10.14.6, 13);
+
+CG_EXTERN const CFStringRef kCGColorSpaceITUR_2020_HLG
+CG_AVAILABLE_STARTING(10.14.6, 13);
 
 
 /*  The name of the extended sRGB color space.
@@ -369,6 +377,11 @@
 CG_EXTERN bool CGColorSpaceIsWideGamutRGB(CGColorSpaceRef)
 CG_AVAILABLE_STARTING(10.12, 10.0);
 
+/* Return true if color space is HDR */
+
+CG_EXTERN bool CGColorSpaceIsHDR(CGColorSpaceRef)
+CG_AVAILABLE_STARTING(10.15, 13.0);
+
 
 /* Return true if `space' can be used as a destination color space; false
  otherwise. */

```