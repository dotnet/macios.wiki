#CoreGraphics.framework
https://github.com/xamarin/xamarin-macios/pull/6851

``` diff
diff -ruN /tmp/33810-18733/CoreGraphics.framework/Headers/CGColorConversionInfo.h /Applications/Xcode103.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreGraphics.framework/Headers/CGColorConversionInfo.h
--- /tmp/33810-18733/CoreGraphics.framework/Headers/CGColorConversionInfo.h	2019-07-22 14:17:10.000000000 -0500
+++ /Applications/Xcode103.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreGraphics.framework/Headers/CGColorConversionInfo.h	2019-07-08 19:11:30.000000000 -0500
@@ -31,6 +31,9 @@
 CG_EXTERN CGColorConversionInfoRef __nullable CGColorConversionInfoCreate(cg_nullable CGColorSpaceRef src, cg_nullable CGColorSpaceRef dst)
     CG_AVAILABLE_STARTING(10.12, 10.0);
 
+CG_EXTERN CGColorConversionInfoRef __nullable CGColorConversionInfoCreateWithOptions(__nonnull CGColorSpaceRef src, __nonnull CGColorSpaceRef dst, CFDictionaryRef __nullable options)
+CG_AVAILABLE_STARTING(10.14.6, 13);
+
 /* Create CGColorConversionInfoRef from a list of CG color spaces, transform types and rendering intents.
  * ColorSpaces are iterated from first to last. The list of triples:
  * {CGColorSpaceRef, CGColorConversionInfoTransformType, CGColorRenderingIntent} must be terminated with NULL
diff -ruN /tmp/33810-18733/CoreGraphics.framework/Headers/CGColorSpace.h /Applications/Xcode103.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreGraphics.framework/Headers/CGColorSpace.h
--- /tmp/33810-18733/CoreGraphics.framework/Headers/CGColorSpace.h	2019-07-22 14:17:10.000000000 -0500
+++ /Applications/Xcode103.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreGraphics.framework/Headers/CGColorSpace.h	2019-07-08 19:11:30.000000000 -0500
@@ -122,6 +122,17 @@
 CG_EXTERN const CFStringRef kCGColorSpaceDCIP3
 CG_AVAILABLE_STARTING(10.11, 9.0);
 
+CG_EXTERN const CFStringRef kCGColorSpaceExtendedLinearITUR_2020
+CG_AVAILABLE_STARTING(10.14.3, 12.3);
+
+CG_EXTERN const CFStringRef kCGColorSpaceExtendedLinearDisplayP3
+CG_AVAILABLE_STARTING(10.14.3, 12.3);
+
+CG_EXTERN const CFStringRef kCGColorSpaceITUR_2020_PQ_EOTF
+CG_AVAILABLE_STARTING(10.14, 12.0);
+
+
+
 /*  The name of the extended sRGB color space.
     The extended sRGB color space allows to specify colors beyond the range of [0.0, 1.0],
     while still preserving the colorimetry and encoding of sRGB (see above for more details).

```