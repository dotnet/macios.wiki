#CoreGraphics.framework
https://github.com/xamarin/xamarin-macios/pull/4198

``` diff
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/CoreGraphics.framework/Headers/CGAffineTransform.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/CoreGraphics.framework/Headers/CGAffineTransform.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/CoreGraphics.framework/Headers/CGAffineTransform.h	2018-04-25 16:02:39.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/CoreGraphics.framework/Headers/CGAffineTransform.h	2018-05-30 21:10:55.000000000 -0700
@@ -20,85 +20,85 @@
 /* The identity transform: [ 1 0 0 1 0 0 ]. */
 
 CG_EXTERN const CGAffineTransform CGAffineTransformIdentity
-  CG_AVAILABLE_STARTING(__MAC_10_0, __IPHONE_2_0);
+  CG_AVAILABLE_STARTING(10.0, 2.0);
 
 /* Return the transform [ a b c d tx ty ]. */
 
 CG_EXTERN CGAffineTransform CGAffineTransformMake(CGFloat a, CGFloat b,
   CGFloat c, CGFloat d, CGFloat tx, CGFloat ty)
-  CG_AVAILABLE_STARTING(__MAC_10_0, __IPHONE_2_0);
+  CG_AVAILABLE_STARTING(10.0, 2.0);
 
 /* Return a transform which translates by `(tx, ty)':
      t' = [ 1 0 0 1 tx ty ] */
 
 CG_EXTERN CGAffineTransform CGAffineTransformMakeTranslation(CGFloat tx,
-  CGFloat ty) CG_AVAILABLE_STARTING(__MAC_10_0, __IPHONE_2_0);
+  CGFloat ty) CG_AVAILABLE_STARTING(10.0, 2.0);
 
 /* Return a transform which scales by `(sx, sy)':
      t' = [ sx 0 0 sy 0 0 ] */
 
 CG_EXTERN CGAffineTransform CGAffineTransformMakeScale(CGFloat sx, CGFloat sy)
-  CG_AVAILABLE_STARTING(__MAC_10_0, __IPHONE_2_0);
+  CG_AVAILABLE_STARTING(10.0, 2.0);
 
 /* Return a transform which rotates by `angle' radians:
      t' = [ cos(angle) sin(angle) -sin(angle) cos(angle) 0 0 ] */
 
 CG_EXTERN CGAffineTransform CGAffineTransformMakeRotation(CGFloat angle)
-  CG_AVAILABLE_STARTING(__MAC_10_0, __IPHONE_2_0);
+  CG_AVAILABLE_STARTING(10.0, 2.0);
 
 /* Return true if `t' is the identity transform, false otherwise. */
 
 CG_EXTERN bool CGAffineTransformIsIdentity(CGAffineTransform t)
-  CG_AVAILABLE_STARTING(__MAC_10_4, __IPHONE_2_0);
+  CG_AVAILABLE_STARTING(10.4, 2.0);
 
 /* Translate `t' by `(tx, ty)' and return the result:
      t' = [ 1 0 0 1 tx ty ] * t */
 
 CG_EXTERN CGAffineTransform CGAffineTransformTranslate(CGAffineTransform t,
-  CGFloat tx, CGFloat ty) CG_AVAILABLE_STARTING(__MAC_10_0, __IPHONE_2_0);
+  CGFloat tx, CGFloat ty) CG_AVAILABLE_STARTING(10.0, 2.0);
 
 /* Scale `t' by `(sx, sy)' and return the result:
      t' = [ sx 0 0 sy 0 0 ] * t */
 
 CG_EXTERN CGAffineTransform CGAffineTransformScale(CGAffineTransform t,
-  CGFloat sx, CGFloat sy) CG_AVAILABLE_STARTING(__MAC_10_0, __IPHONE_2_0);
+  CGFloat sx, CGFloat sy) CG_AVAILABLE_STARTING(10.0, 2.0);
 
 /* Rotate `t' by `angle' radians and return the result:
      t' =  [ cos(angle) sin(angle) -sin(angle) cos(angle) 0 0 ] * t */
 
 CG_EXTERN CGAffineTransform CGAffineTransformRotate(CGAffineTransform t,
-  CGFloat angle) CG_AVAILABLE_STARTING(__MAC_10_0, __IPHONE_2_0);
+  CGFloat angle) CG_AVAILABLE_STARTING(10.0, 2.0);
 
 /* Invert `t' and return the result. If `t' has zero determinant, then `t'
    is returned unchanged. */
 
 CG_EXTERN CGAffineTransform CGAffineTransformInvert(CGAffineTransform t)
-  CG_AVAILABLE_STARTING(__MAC_10_0, __IPHONE_2_0);
+  CG_AVAILABLE_STARTING(10.0, 2.0);
 
 /* Concatenate `t2' to `t1' and return the result:
      t' = t1 * t2 */
 
 CG_EXTERN CGAffineTransform CGAffineTransformConcat(CGAffineTransform t1,
-  CGAffineTransform t2) CG_AVAILABLE_STARTING(__MAC_10_0, __IPHONE_2_0);
+  CGAffineTransform t2) CG_AVAILABLE_STARTING(10.0, 2.0);
 
 /* Return true if `t1' and `t2' are equal, false otherwise. */
 
 CG_EXTERN bool CGAffineTransformEqualToTransform(CGAffineTransform t1,
-  CGAffineTransform t2) CG_AVAILABLE_STARTING(__MAC_10_4, __IPHONE_2_0);
+  CGAffineTransform t2) CG_AVAILABLE_STARTING(10.4, 2.0);
 
 /* Transform `point' by `t' and return the result:
      p' = p * t
    where p = [ x y 1 ]. */
 
 CG_EXTERN CGPoint CGPointApplyAffineTransform(CGPoint point,
-  CGAffineTransform t) CG_AVAILABLE_STARTING(__MAC_10_0, __IPHONE_2_0);
+  CGAffineTransform t) CG_AVAILABLE_STARTING(10.0, 2.0);
 
 /* Transform `size' by `t' and return the result:
      s' = s * t
    where s = [ width height 0 ]. */
 
 CG_EXTERN CGSize CGSizeApplyAffineTransform(CGSize size, CGAffineTransform t)
-  CG_AVAILABLE_STARTING(__MAC_10_0, __IPHONE_2_0);
+  CG_AVAILABLE_STARTING(10.0, 2.0);
 
 /* Transform `rect' by `t' and return the result. Since affine transforms do
    not preserve rectangles in general, this function returns the smallest
@@ -108,7 +108,7 @@
    transformed corners. */
 
 CG_EXTERN CGRect CGRectApplyAffineTransform(CGRect rect, CGAffineTransform t)
-  CG_AVAILABLE_STARTING(__MAC_10_4, __IPHONE_2_0);
+  CG_AVAILABLE_STARTING(10.4, 2.0);
 
 /*** Definitions of inline functions. ***/
 
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/CoreGraphics.framework/Headers/CGBase.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/CoreGraphics.framework/Headers/CGBase.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/CoreGraphics.framework/Headers/CGBase.h	2018-03-01 01:48:36.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/CoreGraphics.framework/Headers/CGBase.h	2018-05-19 01:44:03.000000000 -0700
@@ -10,7 +10,7 @@
 #include <float.h>
 #include <TargetConditionals.h>
 #include <CoreFoundation/CFBase.h>
-#include <CoreFoundation/CFAvailability.h>
+#include <os/availability.h>
 
 /* Definition of `__CG_HAS_COMPILER_ATTRIBUTE'. */
 
@@ -106,7 +106,7 @@
 #    define CG_SKYLIGHT_EXTERN_64 CG_LOCAL
 #  endif /* !defined(CG_BUILDING_CG) */
 # endif /* defined(__LP64__) */
-#endif /* !defined(CG_EXTERN_64) */
+#endif /* !defined(CG_SKYLIGHT_EXTERN_64) */
 
 /* Definition of `CG_EXTERN_32` */
 
@@ -187,13 +187,40 @@
 
 /* Define `CG_AVAILABLE_STARTING' and `CG_AVAILABLE_BUT_DEPRECATED'. */
 
-#if defined(CG_BUILDING_CG)
-# define CG_AVAILABLE_STARTING(_mac, _iphone)
-# define CG_AVAILABLE_BUT_DEPRECATED(_mac, _macDep, _iphone, _iphoneDep)
-#else
-# include <Availability.h>
-# define CG_AVAILABLE_STARTING __OSX_AVAILABLE_STARTING
-# define CG_AVAILABLE_BUT_DEPRECATED __OSX_AVAILABLE_BUT_DEPRECATED
+#define GET_CG_AVAIL_MACRO(_1,_2,NAME,...) NAME
+#define CG_AVAILABLE_STARTING(...) GET_CG_AVAIL_MACRO(__VA_ARGS__, CG_AVAILABLE_STARTING2, CG_AVAILABLE_STARTING1)(__VA_ARGS__)
+#define CG_AVAILABLE_STARTING_IOS(i) API_AVAILABLE(ios(i))
+#define CG_AVAILABLE_STARTING1(m) API_AVAILABLE(macos(m))
+#define CG_AVAILABLE_STARTING2(m,i) API_AVAILABLE(macos(m), ios(i))
+
+#define GET_CG_AVAIL_BUT_DEPR_MACRO(_1,_2,_3,_4,_5,NAME,...) NAME
+#define CG_AVAILABLE_BUT_DEPRECATED(...) GET_CG_AVAIL_BUT_DEPR_MACRO(__VA_ARGS__, CG_AVAILABLE_BUT_DEPRECATED5, CG_AVAILABLE_BUT_DEPRECATED4, CG_AVAILABLE_BUT_DEPRECATED3, CG_AVAILABLE_BUT_DEPRECATED2, CG_AVAILABLE_BUT_DEPRECATED1)(__VA_ARGS__)
+#define CG_AVAILABLE_BUT_DEPRECATED1(m0)
+#define CG_AVAILABLE_BUT_DEPRECATED2(m0,m1) API_DEPRECATED("No longer supported", macos(m0,m1))
+#define CG_AVAILABLE_BUT_DEPRECATED3(m0,m1,w) API_DEPRECATED(w, macos(m0,m1))
+#define CG_AVAILABLE_BUT_DEPRECATED4(m0,m1,i0,i1) API_DEPRECATED("No longer supported", macos(m0,m1), ios(i0,i1))
+#define CG_AVAILABLE_BUT_DEPRECATED5(m0,m1,i0,i1,w) API_DEPRECATED(w, macos(m0,m1), ios(i0,i1))
+#define CG_UNAVAILABLE_DESKTOP API_UNAVAILABLE(macos)
+#define CG_UNAVAILABLE_EMBEDDED API_UNAVAILABLE(ios, tvos, watchos)
+
+#ifdef CG_BUILDING_CG
+# undef __OSX_AVAILABLE_STARTING
+# undef __OSX_AVAILABLE_BUT_DEPRECATED
+# undef CG_AVAILABLE_STARTING
+# undef CG_AVAILABLE_STARTING_IOS
+# undef CG_AVAILABLE_BUT_DEPRECATED
+# undef CG_UNAVAILABLE_DESKTOP
+# undef CG_UNAVAILABLE_EMBEDDED
+#endif
+
+#ifndef __OSX_AVAILABLE_STARTING
+# define __OSX_AVAILABLE_STARTING(m0,i)
+# define __OSX_AVAILABLE_BUT_DEPRECATED(m0,m1,i0,i1)
+# define CG_AVAILABLE_STARTING(...)
+# define CG_AVAILABLE_STARTING_IOS(...)
+# define CG_AVAILABLE_BUT_DEPRECATED(...)
+# define CG_UNAVAILABLE_DESKTOP
+# define CG_UNAVAILABLE_EMBEDDED
 #endif
 
 /* Definition of `__CG_STATIC_ASSERT'. */
@@ -291,7 +318,7 @@
 # define CG_PRIVATE_EXTERN CG_LOCAL
 #endif
 
-#if !TARGET_IPHONE_SIMULATOR
+#if !TARGET_OS_SIMULATOR
 
 typedef struct  CF_BRIDGED_TYPE(id) __IOSurface *IOSurfaceRef __attribute__((swift_name("IOSurfaceRef")));
 
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/CoreGraphics.framework/Headers/CGBitmapContext.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/CoreGraphics.framework/Headers/CGBitmapContext.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/CoreGraphics.framework/Headers/CGBitmapContext.h	2018-03-13 23:53:07.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/CoreGraphics.framework/Headers/CGBitmapContext.h	2018-05-31 01:40:24.000000000 -0700
@@ -43,7 +43,7 @@
     size_t bytesPerRow, CGColorSpaceRef cg_nullable space, uint32_t bitmapInfo,
     CGBitmapContextReleaseDataCallback __nullable releaseCallback,
     void * __nullable releaseInfo)
-    CG_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_4_0);
+    CG_AVAILABLE_STARTING(10.6, 4.0);
 
 /* Create a bitmap context. The context draws into a bitmap which is `width'
    pixels wide and `height' pixels high. The number of components for each
@@ -63,64 +63,64 @@
 CG_EXTERN CGContextRef __nullable CGBitmapContextCreate(void * __nullable data,
     size_t width, size_t height, size_t bitsPerComponent, size_t bytesPerRow,
     CGColorSpaceRef cg_nullable space, uint32_t bitmapInfo)
-    CG_AVAILABLE_STARTING(__MAC_10_0, __IPHONE_2_0);
+    CG_AVAILABLE_STARTING(10.0, 2.0);
 
 /* Return the data associated with the bitmap context `context', or NULL if
    `context' is not a bitmap context. */
 
 CG_EXTERN void * __nullable CGBitmapContextGetData(CGContextRef cg_nullable context)
-    CG_AVAILABLE_STARTING(__MAC_10_2, __IPHONE_2_0);
+    CG_AVAILABLE_STARTING(10.2, 2.0);
 
 /* Return the width of the bitmap context `context', or 0 if `context' is
    not a bitmap context. */
 
 CG_EXTERN size_t CGBitmapContextGetWidth(CGContextRef cg_nullable context)
-    CG_AVAILABLE_STARTING(__MAC_10_2, __IPHONE_2_0);
+    CG_AVAILABLE_STARTING(10.2, 2.0);
 
 /* Return the height of the bitmap context `context', or 0 if `context' is
    not a bitmap context. */
 
 CG_EXTERN size_t CGBitmapContextGetHeight(CGContextRef cg_nullable context)
-    CG_AVAILABLE_STARTING(__MAC_10_2, __IPHONE_2_0);
+    CG_AVAILABLE_STARTING(10.2, 2.0);
 
 /* Return the bits per component of the bitmap context `context', or 0 if
    `context' is not a bitmap context. */
 
 CG_EXTERN size_t CGBitmapContextGetBitsPerComponent(CGContextRef cg_nullable context)
-    CG_AVAILABLE_STARTING(__MAC_10_2, __IPHONE_2_0);
+    CG_AVAILABLE_STARTING(10.2, 2.0);
 
 /* Return the bits per pixel of the bitmap context `context', or 0 if
    `context' is not a bitmap context. */
 
 CG_EXTERN size_t CGBitmapContextGetBitsPerPixel(CGContextRef cg_nullable context)
-    CG_AVAILABLE_STARTING(__MAC_10_2, __IPHONE_2_0);
+    CG_AVAILABLE_STARTING(10.2, 2.0);
 
 /* Return the bytes per row of the bitmap context `context', or 0 if
    `context' is not a bitmap context. */
 
 CG_EXTERN size_t CGBitmapContextGetBytesPerRow(CGContextRef cg_nullable context)
-    CG_AVAILABLE_STARTING(__MAC_10_2, __IPHONE_2_0);
+    CG_AVAILABLE_STARTING(10.2, 2.0);
 
 /* Return the color space of the bitmap context `context', or NULL if
    `context' is not a bitmap context. */
 
 CG_EXTERN CGColorSpaceRef __nullable CGBitmapContextGetColorSpace(
     CGContextRef cg_nullable context)
-    CG_AVAILABLE_STARTING(__MAC_10_2, __IPHONE_2_0);
+    CG_AVAILABLE_STARTING(10.2, 2.0);
 
 /* Return the alpha info of the bitmap context `context', or
    "kCGImageAlphaNone" if `context' is not a bitmap context. */
 
 CG_EXTERN CGImageAlphaInfo CGBitmapContextGetAlphaInfo(
     CGContextRef cg_nullable context)
-    CG_AVAILABLE_STARTING(__MAC_10_2, __IPHONE_2_0);
+    CG_AVAILABLE_STARTING(10.2, 2.0);
 
 /* Return the bitmap info of the bitmap context `context', or 0 if `context'
    is not a bitmap context. */
 
 CG_EXTERN CGBitmapInfo CGBitmapContextGetBitmapInfo(
     CGContextRef cg_nullable context)
-    CG_AVAILABLE_STARTING(__MAC_10_4, __IPHONE_2_0);
+    CG_AVAILABLE_STARTING(10.4, 2.0);
 
 /* Return an image containing a snapshot of the bitmap context `context'. If
    context is not a bitmap context, or if the image cannot be created for
@@ -137,7 +137,7 @@
 
 CG_EXTERN CGImageRef __nullable CGBitmapContextCreateImage(
     CGContextRef cg_nullable context)
-    CG_AVAILABLE_STARTING(__MAC_10_4, __IPHONE_2_0);
+    CG_AVAILABLE_STARTING(10.4, 2.0);
 
 CF_ASSUME_NONNULL_END
 
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/CoreGraphics.framework/Headers/CGColor.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/CoreGraphics.framework/Headers/CGColor.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/CoreGraphics.framework/Headers/CGColor.h	2018-04-25 16:02:40.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/CoreGraphics.framework/Headers/CGColor.h	2018-05-31 01:40:05.000000000 -0700
@@ -25,23 +25,23 @@
 
 CG_EXTERN CGColorRef __nullable CGColorCreate(CGColorSpaceRef cg_nullable space,
   const CGFloat * cg_nullable components)
-  CG_AVAILABLE_STARTING(__MAC_10_3, __IPHONE_2_0);
+  CG_AVAILABLE_STARTING(10.3, 2.0);
 
 /* Create a color in the "Generic" gray color space. */
 
 CG_EXTERN CGColorRef  CGColorCreateGenericGray(CGFloat gray, CGFloat alpha)
-  CG_AVAILABLE_STARTING(__MAC_10_5, __IPHONE_NA);
+  CG_AVAILABLE_STARTING(10.5) CG_UNAVAILABLE_EMBEDDED;
 
 /* Create a color in the "Generic" RGB color space. */
 
 CG_EXTERN CGColorRef  CGColorCreateGenericRGB(CGFloat red, CGFloat green,
-  CGFloat blue, CGFloat alpha) CG_AVAILABLE_STARTING(__MAC_10_5, __IPHONE_NA);
+  CGFloat blue, CGFloat alpha) CG_AVAILABLE_STARTING(10.5) CG_UNAVAILABLE_EMBEDDED;
 
 /* Create a color in the "Generic" CMYK color space. */
 
 CG_EXTERN CGColorRef  CGColorCreateGenericCMYK(CGFloat cyan, CGFloat magenta,
   CGFloat yellow, CGFloat black, CGFloat alpha)
-  CG_AVAILABLE_STARTING(__MAC_10_5, __IPHONE_NA);
+  CG_AVAILABLE_STARTING(10.5) CG_UNAVAILABLE_EMBEDDED;
 
 /* Return a constant color. As `CGColorGetConstantColor' is not a "Copy" or
    "Create" function, it does not necessarily return a new reference each
@@ -51,92 +51,92 @@
    CF type. */
 
 CG_EXTERN CGColorRef __nullable CGColorGetConstantColor(CFStringRef cg_nullable colorName)
-  CG_AVAILABLE_STARTING(__MAC_10_5, __IPHONE_NA);
+  CG_AVAILABLE_STARTING(10.5) CG_UNAVAILABLE_EMBEDDED;
 
 /* Create a color in color space `space' with pattern `pattern' and
    components `components'. `space' must be a pattern color space. */
 
 CG_EXTERN CGColorRef __nullable CGColorCreateWithPattern(CGColorSpaceRef cg_nullable space,
   CGPatternRef cg_nullable pattern, const CGFloat * cg_nullable components)
-  CG_AVAILABLE_STARTING(__MAC_10_3, __IPHONE_2_0);
+  CG_AVAILABLE_STARTING(10.3, 2.0);
 
 /* Create a copy of `color'. */
 
 CG_EXTERN CGColorRef __nullable CGColorCreateCopy(CGColorRef cg_nullable color)
-  CG_AVAILABLE_STARTING(__MAC_10_3, __IPHONE_2_0);
+  CG_AVAILABLE_STARTING(10.3, 2.0);
 
 /* Create a copy of `color' with alpha set to `alpha'. */
 
 CG_EXTERN CGColorRef __nullable CGColorCreateCopyWithAlpha(CGColorRef cg_nullable color,
-  CGFloat alpha) CG_AVAILABLE_STARTING(__MAC_10_3, __IPHONE_2_0);
+  CGFloat alpha) CG_AVAILABLE_STARTING(10.3, 2.0);
 
 /* Create a copy of `color' by matching existing color to destination color space. */
 
 CG_EXTERN CGColorRef __nullable CGColorCreateCopyByMatchingToColorSpace(cg_nullable CGColorSpaceRef,
   CGColorRenderingIntent intent, CGColorRef cg_nullable color, __nullable CFDictionaryRef options)
-  CG_AVAILABLE_STARTING(__MAC_10_11, __IPHONE_9_0);
+  CG_AVAILABLE_STARTING(10.11, 9.0);
 
 /* Equivalent to `CFRetain(color)', except it doesn't crash (as CFRetain
    does) if `color' is NULL. */
 
 CG_EXTERN CGColorRef cg_nullable CGColorRetain(CGColorRef cg_nullable color)
-  CG_AVAILABLE_STARTING(__MAC_10_3, __IPHONE_2_0);
+  CG_AVAILABLE_STARTING(10.3, 2.0);
 
 /* Equivalent to `CFRelease(color)', except it doesn't crash (as CFRelease
    does) if `color' is NULL. */
 
 CG_EXTERN void CGColorRelease(CGColorRef cg_nullable color)
-  CG_AVAILABLE_STARTING(__MAC_10_3, __IPHONE_2_0);
+  CG_AVAILABLE_STARTING(10.3, 2.0);
 
 /* Return true if `color1' is equal to `color2'; false otherwise. */
 
 CG_EXTERN bool CGColorEqualToColor(CGColorRef cg_nullable color1, CGColorRef cg_nullable color2)
-  CG_AVAILABLE_STARTING(__MAC_10_3, __IPHONE_2_0);
+  CG_AVAILABLE_STARTING(10.3, 2.0);
 
 /* Return the number of color components (including alpha) associated with
    `color'. */
 
 CG_EXTERN size_t CGColorGetNumberOfComponents(CGColorRef cg_nullable color)
-  CG_AVAILABLE_STARTING(__MAC_10_3, __IPHONE_2_0);
+  CG_AVAILABLE_STARTING(10.3, 2.0);
 
 /* Return the color components (including alpha) associated with `color'. */
 
 CG_EXTERN const CGFloat * __nullable CGColorGetComponents(CGColorRef cg_nullable color)
-  CG_AVAILABLE_STARTING(__MAC_10_3, __IPHONE_2_0);
+  CG_AVAILABLE_STARTING(10.3, 2.0);
 
 /* Return the alpha component associated with `color'. */
 
 CG_EXTERN CGFloat CGColorGetAlpha(CGColorRef cg_nullable color)
-  CG_AVAILABLE_STARTING(__MAC_10_3, __IPHONE_2_0);
+  CG_AVAILABLE_STARTING(10.3, 2.0);
 
 /* Return the color space associated with `color'. */
 
 CG_EXTERN CGColorSpaceRef __nullable CGColorGetColorSpace(CGColorRef cg_nullable color)
-  CG_AVAILABLE_STARTING(__MAC_10_3, __IPHONE_2_0);
+  CG_AVAILABLE_STARTING(10.3, 2.0);
 
 /* Return the pattern associated with `color', if it's a color in a pattern
    color space; NULL otherwise. */
 
 CG_EXTERN CGPatternRef __nullable CGColorGetPattern(CGColorRef cg_nullable color)
-  CG_AVAILABLE_STARTING(__MAC_10_3, __IPHONE_2_0);
+  CG_AVAILABLE_STARTING(10.3, 2.0);
 
 /* Return the CFTypeID for CGColors. */
 
 CG_EXTERN CFTypeID CGColorGetTypeID(void)
-  CG_AVAILABLE_STARTING(__MAC_10_3, __IPHONE_2_0);
+  CG_AVAILABLE_STARTING(10.3, 2.0);
 
 /*** Names of colors for use with `CGColorGetConstantColor'. ***/
 
 /* Colors in the "Generic" gray color space. */
 
 CG_EXTERN const CFStringRef  kCGColorWhite
-  CG_AVAILABLE_STARTING(__MAC_10_5, __IPHONE_NA);
+  CG_AVAILABLE_STARTING(10.5) CG_UNAVAILABLE_EMBEDDED;
 
 CG_EXTERN const CFStringRef  kCGColorBlack
-  CG_AVAILABLE_STARTING(__MAC_10_5, __IPHONE_NA);
+  CG_AVAILABLE_STARTING(10.5) CG_UNAVAILABLE_EMBEDDED;
 
 CG_EXTERN const CFStringRef  kCGColorClear
-  CG_AVAILABLE_STARTING(__MAC_10_5, __IPHONE_NA);
+  CG_AVAILABLE_STARTING(10.5) CG_UNAVAILABLE_EMBEDDED;
 
 CF_ASSUME_NONNULL_END
 
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/CoreGraphics.framework/Headers/CGColorConversionInfo.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/CoreGraphics.framework/Headers/CGColorConversionInfo.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/CoreGraphics.framework/Headers/CGColorConversionInfo.h	2018-03-01 01:48:36.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/CoreGraphics.framework/Headers/CGColorConversionInfo.h	2018-05-19 01:44:03.000000000 -0700
@@ -29,7 +29,7 @@
  */
 
 CG_EXTERN CGColorConversionInfoRef __nullable CGColorConversionInfoCreate(cg_nullable CGColorSpaceRef src, cg_nullable CGColorSpaceRef dst)
-    CG_AVAILABLE_STARTING(__MAC_10_12, __IPHONE_10_0);
+    CG_AVAILABLE_STARTING(10.12, 10.0);
 
 /* Create CGColorConversionInfoRef from a list of CG color spaces, transform types and rendering intents.
  * ColorSpaces are iterated from first to last. The list of triples:
@@ -39,16 +39,16 @@
 
 CG_EXTERN CGColorConversionInfoRef __nullable CGColorConversionInfoCreateFromList
   (CFDictionaryRef __nullable options, cg_nullable CGColorSpaceRef, CGColorConversionInfoTransformType, CGColorRenderingIntent, ...)
-  CG_AVAILABLE_STARTING(__MAC_10_12, __IPHONE_10_0);
+  CG_AVAILABLE_STARTING(10.12, 10.0);
 
 CG_EXTERN CGColorConversionInfoRef __nullable CGColorConversionInfoCreateFromListWithArguments
   (CFDictionaryRef __nullable options, cg_nullable CGColorSpaceRef, CGColorConversionInfoTransformType, CGColorRenderingIntent, va_list)
-  CG_AVAILABLE_STARTING(__MAC_10_13, __IPHONE_11_0);
+  CG_AVAILABLE_STARTING(10.13, 11.0);
 
 /* CFBooleanRef which can be used as option to create CGColorConversionInfoRef, when Black Point Compensation is desired */
-CG_EXTERN const CFStringRef kCGColorConversionBlackPointCompensation CG_AVAILABLE_STARTING(__MAC_10_12, __IPHONE_10_0);
+CG_EXTERN const CFStringRef kCGColorConversionBlackPointCompensation CG_AVAILABLE_STARTING(10.12, 10.0);
 
-CG_EXTERN const CFStringRef kCGColorConversionTRCSize CG_AVAILABLE_STARTING(__MAC_10_13, __IPHONE_11_0);
+CG_EXTERN const CFStringRef kCGColorConversionTRCSize CG_AVAILABLE_STARTING(10.13, 11.0);
 
 CF_ASSUME_NONNULL_END
 
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/CoreGraphics.framework/Headers/CGColorSpace.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/CoreGraphics.framework/Headers/CGColorSpace.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/CoreGraphics.framework/Headers/CGColorSpace.h	2018-04-27 18:41:02.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/CoreGraphics.framework/Headers/CGColorSpace.h	2018-05-31 01:40:24.000000000 -0700
@@ -49,7 +49,7 @@
    kCGColorSpaceGenericGray. */
 
 CG_EXTERN const CFStringRef kCGColorSpaceGenericGray
-  CG_AVAILABLE_STARTING(__MAC_10_4, __IPHONE_9_0);
+  CG_AVAILABLE_STARTING(10.4, 9.0);
 
 /* The name of the "Generic" RGB color space. It is a legacy
    color space so use it only if you definitely know that you
@@ -58,28 +58,28 @@
    instead of kCGColorSpaceGenericRGB. */
 
 CG_EXTERN const CFStringRef kCGColorSpaceGenericRGB
-  CG_AVAILABLE_STARTING(__MAC_10_4, __IPHONE_9_0);
+  CG_AVAILABLE_STARTING(10.4, 9.0);
 
 /* The name of the "Generic" CMYK color space. */
 
 CG_EXTERN const CFStringRef kCGColorSpaceGenericCMYK
-  CG_AVAILABLE_STARTING(__MAC_10_4, __IPHONE_9_0);
+  CG_AVAILABLE_STARTING(10.4, 9.0);
   
 CG_EXTERN const CFStringRef kCGColorSpaceDisplayP3
-  CG_AVAILABLE_STARTING(__MAC_10_11_2, __IPHONE_9_3);
+  CG_AVAILABLE_STARTING(10.11.2, 9.3);
 
 /* The name of the "Generic" linear RGB color space. This is the same as
    `kCGColorSpaceGenericRGB' but with a 1.0 gamma. */
 
 CG_EXTERN const CFStringRef kCGColorSpaceGenericRGBLinear
-  CG_AVAILABLE_STARTING(__MAC_10_5, __IPHONE_9_0);
+  CG_AVAILABLE_STARTING(10.5, 9.0);
 
 /* The name of the Adobe RGB (1998) color space. For more information, see
   "Adobe RGB (1998) Color Image Encoding", Version 2005-05, Adobe Systems
   Inc. (http://www.adobe.com). */
 
 CG_EXTERN const CFStringRef kCGColorSpaceAdobeRGB1998
-  CG_AVAILABLE_STARTING(__MAC_10_5, __IPHONE_9_0);
+  CG_AVAILABLE_STARTING(10.5, 9.0);
 
 /* The name of the sRGB color space. The capitalization in the name, while
    strictly inaccurate, avoids interpretational ambiguity. For more
@@ -88,15 +88,15 @@
    management - Default RGB colour space - sRGB". */
 
 CG_EXTERN const CFStringRef kCGColorSpaceSRGB
-  CG_AVAILABLE_STARTING(__MAC_10_5, __IPHONE_9_0);
+  CG_AVAILABLE_STARTING(10.5, 9.0);
 
 /* The "Generic" gray color space with γ = 2.2. */
 
 CG_EXTERN const CFStringRef kCGColorSpaceGenericGrayGamma2_2
-  CG_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_9_0);
+  CG_AVAILABLE_STARTING(10.6, 9.0);
 
 CG_EXTERN const CFStringRef kCGColorSpaceGenericXYZ
-  CG_AVAILABLE_STARTING(__MAC_10_11, __IPHONE_9_0);
+  CG_AVAILABLE_STARTING(10.11, 9.0);
 
 /* The name of the "Generic" L*a*b* color space. This is the same as
  L*a*b* colorspace created by `CGColorSpaceCreateLab' with
@@ -104,22 +104,22 @@
  and range [-128, 127, -128, 127]. */
 
 CG_EXTERN const CFStringRef kCGColorSpaceGenericLab
-CG_AVAILABLE_STARTING(__MAC_10_13, __IPHONE_11_0);
+CG_AVAILABLE_STARTING(10.13, 11.0);
 
 CG_EXTERN const CFStringRef kCGColorSpaceACESCGLinear
-CG_AVAILABLE_STARTING(__MAC_10_11, __IPHONE_9_0);
+CG_AVAILABLE_STARTING(10.11, 9.0);
 
 CG_EXTERN const CFStringRef kCGColorSpaceITUR_709
-CG_AVAILABLE_STARTING(__MAC_10_11, __IPHONE_9_0);
+CG_AVAILABLE_STARTING(10.11, 9.0);
 
 CG_EXTERN const CFStringRef kCGColorSpaceITUR_2020
-CG_AVAILABLE_STARTING(__MAC_10_11, __IPHONE_9_0);
+CG_AVAILABLE_STARTING(10.11, 9.0);
 
 CG_EXTERN const CFStringRef kCGColorSpaceROMMRGB
-CG_AVAILABLE_STARTING(__MAC_10_11, __IPHONE_9_0);
+CG_AVAILABLE_STARTING(10.11, 9.0);
 
 CG_EXTERN const CFStringRef kCGColorSpaceDCIP3
-CG_AVAILABLE_STARTING(__MAC_10_11, __IPHONE_9_0);
+CG_AVAILABLE_STARTING(10.11, 9.0);
 
 /*  The name of the extended sRGB color space.
     The extended sRGB color space allows to specify colors beyond the range of [0.0, 1.0],
@@ -129,49 +129,49 @@
     The capitalization in the name is for avoiding interpretational ambiguity.  */
 
 CG_EXTERN const CFStringRef kCGColorSpaceExtendedSRGB
-CG_AVAILABLE_STARTING(__MAC_10_12, __IPHONE_10_0);
+CG_AVAILABLE_STARTING(10.12, 10.0);
 
 /*  The name of the sRGB color space variant with linear gamma */
 
 CG_EXTERN const CFStringRef kCGColorSpaceLinearSRGB
-CG_AVAILABLE_STARTING(__MAC_10_12, __IPHONE_10_0);
+CG_AVAILABLE_STARTING(10.12, 10.0);
 
 /*  The name of the extended sRGB color space variant with linear gamma */
 
 CG_EXTERN const CFStringRef kCGColorSpaceExtendedLinearSRGB
-CG_AVAILABLE_STARTING(__MAC_10_12, __IPHONE_10_0);
+CG_AVAILABLE_STARTING(10.12, 10.0);
 
 /*  The name of the extended Gray color space. This color space has the same colorimetry as Generic Gray 2.2.
     The negative values will be encoded as the signed reflection of original encoding functions,
     i.e. y(x) = sign(x)*f(abs(x)) where f(x) represents the encoding function. */
 
 CG_EXTERN const CFStringRef kCGColorSpaceExtendedGray
-CG_AVAILABLE_STARTING(__MAC_10_12, __IPHONE_10_0);
+CG_AVAILABLE_STARTING(10.12, 10.0);
 
 /*  The name of the Generic Gray 2.2 color space variant with linear gamma */
 
 CG_EXTERN const CFStringRef kCGColorSpaceLinearGray
-CG_AVAILABLE_STARTING(__MAC_10_12, __IPHONE_10_0);
+CG_AVAILABLE_STARTING(10.12, 10.0);
 
 /*  The name of the extended Generic Gray 2.2 color space variant with linear gamma */
 
 CG_EXTERN const CFStringRef kCGColorSpaceExtendedLinearGray
-CG_AVAILABLE_STARTING(__MAC_10_12, __IPHONE_10_0);
+CG_AVAILABLE_STARTING(10.12, 10.0);
 
 /* Create a DeviceGray color space. */
 
 CG_EXTERN CGColorSpaceRef cg_nullable CGColorSpaceCreateDeviceGray(void)
-  CG_AVAILABLE_STARTING(__MAC_10_0, __IPHONE_2_0);
+  CG_AVAILABLE_STARTING(10.0, 2.0);
 
 /* Create a DeviceRGB color space. */
 
 CG_EXTERN CGColorSpaceRef cg_nullable CGColorSpaceCreateDeviceRGB(void)
-  CG_AVAILABLE_STARTING(__MAC_10_0, __IPHONE_2_0);
+  CG_AVAILABLE_STARTING(10.0, 2.0);
 
 /* Create a DeviceCMYK color space. */
 
 CG_EXTERN CGColorSpaceRef cg_nullable CGColorSpaceCreateDeviceCMYK(void)
-  CG_AVAILABLE_STARTING(__MAC_10_0, __IPHONE_2_0);
+  CG_AVAILABLE_STARTING(10.0, 2.0);
 
 /* Create a calibrated gray color space. `whitePoint' is an array of 3
    numbers specifying the tristimulus value, in the CIE 1931 XYZ-space, of
@@ -183,7 +183,7 @@
 
 CG_EXTERN CGColorSpaceRef __nullable CGColorSpaceCreateCalibratedGray(const CGFloat
   whitePoint[CG_NONNULL_ARRAY 3], const CGFloat blackPoint[__nullable 3], CGFloat gamma)
-  CG_AVAILABLE_STARTING(__MAC_10_0, __IPHONE_2_0);
+  CG_AVAILABLE_STARTING(10.0, 2.0);
 
 /* Create a calibrated RGB color space. `whitePoint' is an array of 3
    numbers specifying the tristimulus value, in the CIE 1931 XYZ-space, of
@@ -200,7 +200,7 @@
 CG_EXTERN CGColorSpaceRef __nullable CGColorSpaceCreateCalibratedRGB(const CGFloat
   whitePoint[CG_NONNULL_ARRAY 3], const CGFloat blackPoint[__nullable 3],
   const CGFloat gamma[__nullable 3], const CGFloat matrix[__nullable 9])
-  CG_AVAILABLE_STARTING(__MAC_10_0, __IPHONE_2_0);
+  CG_AVAILABLE_STARTING(10.0, 2.0);
     
 /* Create an L*a*b* color space. `whitePoint' is an array of 3 numbers
    specifying the tristimulus value, in the CIE 1931 XYZ-space, of the
@@ -213,13 +213,13 @@
 
 CG_EXTERN CGColorSpaceRef __nullable CGColorSpaceCreateLab(const CGFloat whitePoint[CG_NONNULL_ARRAY 3],
   const CGFloat blackPoint[__nullable 3], const CGFloat range[__nullable 4])
-  CG_AVAILABLE_STARTING(__MAC_10_0, __IPHONE_2_0);
+  CG_AVAILABLE_STARTING(10.0, 2.0);
 
 /* Create an ICC-based color space using the ICC profile raw data specified by
    `data' which can be either CFDataRef or CGDataProviderRef */
 
 CG_EXTERN CGColorSpaceRef CGColorSpaceCreateWithICCData(CFTypeRef cg_nullable data)
-  CG_AVAILABLE_STARTING(__MAC_10_12, __IPHONE_10_0);
+  CG_AVAILABLE_STARTING(10.12, 10.0);
 
 /* Create an ICC-based color space. `nComponents' specifies the number of
    color components in the color space defined by the ICC profile data. This
@@ -237,7 +237,7 @@
 CG_EXTERN CGColorSpaceRef __nullable CGColorSpaceCreateICCBased(size_t nComponents,
   const CGFloat * __nullable range, CGDataProviderRef cg_nullable profile,
   CGColorSpaceRef __nullable alternate)
-  CG_AVAILABLE_STARTING(__MAC_10_0, __IPHONE_2_0);
+  CG_AVAILABLE_STARTING(10.0, 2.0);
 
 /* Create an indexed color space. A sample value in an indexed color space
    is treated as an index into the color table of the color space. `base'
@@ -251,7 +251,7 @@
 
 CG_EXTERN CGColorSpaceRef __nullable CGColorSpaceCreateIndexed(CGColorSpaceRef cg_nullable baseSpace,
   size_t lastIndex, const unsigned char * cg_nullable colorTable)
-  CG_AVAILABLE_STARTING(__MAC_10_0, __IPHONE_2_0);
+  CG_AVAILABLE_STARTING(10.0, 2.0);
 
 /* Create a pattern color space. `baseSpace' is the underlying color space
    of the pattern color space. For colored patterns, `baseSpace' should be
@@ -259,32 +259,32 @@
    colors which will be painted through the pattern. */
 
 CG_EXTERN CGColorSpaceRef __nullable CGColorSpaceCreatePattern(CGColorSpaceRef __nullable baseSpace)
-  CG_AVAILABLE_STARTING(__MAC_10_0, __IPHONE_2_0);
+  CG_AVAILABLE_STARTING(10.0, 2.0);
 
 /* Create a color space using `ref', a platform-specific color space
    reference. For MacOS X, `ref' should be a ColorSyncProfileRef. */
 
 CG_EXTERN CGColorSpaceRef __nullable
   CGColorSpaceCreateWithPlatformColorSpace(const void * cg_nullable ref)
-  CG_AVAILABLE_STARTING(__MAC_10_0, __IPHONE_9_0);
+  CG_AVAILABLE_STARTING(10.0, 9.0);
 
 /* Create a color space using `name' as the identifier for the color
    space. */
 
 CG_EXTERN CGColorSpaceRef __nullable CGColorSpaceCreateWithName(CFStringRef cg_nullable name)
-  CG_AVAILABLE_STARTING(__MAC_10_2, __IPHONE_2_0);
+  CG_AVAILABLE_STARTING(10.2, 2.0);
 
 /* Equivalent to `CFRetain(space)', except it doesn't crash (as CFRetain
    does) if `space' is NULL. */
 
 CG_EXTERN CGColorSpaceRef cg_nullable CGColorSpaceRetain(CGColorSpaceRef cg_nullable space)
-  CG_AVAILABLE_STARTING(__MAC_10_0, __IPHONE_2_0);
+  CG_AVAILABLE_STARTING(10.0, 2.0);
 
 /* Equivalent to `CFRelease(space)', except it doesn't crash (as CFRelease
    does) if `space' is NULL. */
 
 CG_EXTERN void CGColorSpaceRelease(CGColorSpaceRef cg_nullable space)
-  CG_AVAILABLE_STARTING(__MAC_10_0, __IPHONE_2_0);
+  CG_AVAILABLE_STARTING(10.0, 2.0);
 
 /* Return the system name of the color space. This applies to all color spaces
    created using `CGColorSpaceCreateWithName' as well as to ICC-based colorspaces
@@ -301,40 +301,40 @@
  */
 
 CG_EXTERN CFStringRef __nullable CGColorSpaceGetName(CGColorSpaceRef cg_nullable space)
-  CG_AVAILABLE_STARTING(__MAC_10_13, __IPHONE_11_0);
+  CG_AVAILABLE_STARTING(10.13, 11.0);
 
 /* Same as `CGColorSpaceGetName' but with ownership released to the caller. */
 CG_EXTERN CFStringRef __nullable CGColorSpaceCopyName(CGColorSpaceRef cg_nullable space)
-  CG_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_10_0);
+  CG_AVAILABLE_STARTING(10.6, 10.0);
 
 /* Return the CFTypeID for CGColorSpaces. */
 
 CG_EXTERN CFTypeID CGColorSpaceGetTypeID(void)
-  CG_AVAILABLE_STARTING(__MAC_10_2, __IPHONE_2_0);
+  CG_AVAILABLE_STARTING(10.2, 2.0);
 
 /* Return the number of color components in the color space `space'. */
 
 CG_EXTERN size_t CGColorSpaceGetNumberOfComponents(CGColorSpaceRef cg_nullable space)
-  CG_AVAILABLE_STARTING(__MAC_10_0, __IPHONE_2_0);
+  CG_AVAILABLE_STARTING(10.0, 2.0);
 
 /* Return the color space model of `space'. */
 
 CG_EXTERN CGColorSpaceModel CGColorSpaceGetModel(CGColorSpaceRef cg_nullable space)
-  CG_AVAILABLE_STARTING(__MAC_10_5, __IPHONE_2_0);
+  CG_AVAILABLE_STARTING(10.5, 2.0);
 
 /* Return the base color space of `space' if `space' is a pattern or indexed
    color space; otherwise, return NULL. To determine whether a color space
    is an indexed or pattern color space, use `CGColorSpaceGetModel'. */
 
 CG_EXTERN CGColorSpaceRef __nullable CGColorSpaceGetBaseColorSpace(CGColorSpaceRef cg_nullable space)
-  CG_AVAILABLE_STARTING(__MAC_10_5, __IPHONE_2_0);
+  CG_AVAILABLE_STARTING(10.5, 2.0);
 
 /* Return the number of entries in the color table of `space' if `space' is
    an indexed color space; otherwise, return 0. To determine whether a color
    space is an indexed color space, use `CGColorSpaceGetModel'. */
 
 CG_EXTERN size_t CGColorSpaceGetColorTableCount(CGColorSpaceRef cg_nullable space)
-  CG_AVAILABLE_STARTING(__MAC_10_5, __IPHONE_2_0);
+  CG_AVAILABLE_STARTING(10.5, 2.0);
 
 /* Copy the entries in the color table of `space' to `table' if `space' is
    an indexed color space; otherwise, do nothing. The array pointed to by
@@ -344,34 +344,43 @@
    indexed color space, use `CGColorSpaceGetModel'. */
 
 CG_EXTERN void CGColorSpaceGetColorTable(CGColorSpaceRef cg_nullable space,
-  uint8_t * cg_nullable table) CG_AVAILABLE_STARTING(__MAC_10_5, __IPHONE_2_0);
+  uint8_t * cg_nullable table) CG_AVAILABLE_STARTING(10.5, 2.0);
 
 /* Return a copy of the ICC profile data of `space', or NULL if the color space
    doesn't have an ICC profile. */
 
 CG_EXTERN CFDataRef __nullable CGColorSpaceCopyICCData(CGColorSpaceRef cg_nullable space)
-CG_AVAILABLE_STARTING(__MAC_10_12, __IPHONE_10_0);
+CG_AVAILABLE_STARTING(10.12, 10.0);
 
 /* Return true if gamut of the RGB color space is greater than 85% of NTSC gamut */
 
 CG_EXTERN bool CGColorSpaceIsWideGamutRGB(CGColorSpaceRef)
-CG_AVAILABLE_STARTING(__MAC_10_12, __IPHONE_10_0);
+CG_AVAILABLE_STARTING(10.12, 10.0);
 
 /* Return true if `space' can be used as a destination color space; false
  otherwise. */
 
 CG_EXTERN bool CGColorSpaceSupportsOutput(CGColorSpaceRef space)
-CG_AVAILABLE_STARTING(__MAC_10_12, __IPHONE_10_0);
+CG_AVAILABLE_STARTING(10.12, 10.0);
+
+CG_EXTERN CFPropertyListRef __nullable
+CGColorSpaceCopyPropertyList(CGColorSpaceRef space)
+CG_AVAILABLE_STARTING(10.12, 10.0);
+
+CG_EXTERN CGColorSpaceRef __nullable
+CGColorSpaceCreateWithPropertyList(CFPropertyListRef plist)
+CG_AVAILABLE_STARTING(10.12, 10.0);
+
 
 /* Deprecated functions */
 
 /* Please use `CGColorSpaceCreateWithICCData' */
 CG_EXTERN CGColorSpaceRef __nullable CGColorSpaceCreateWithICCProfile(CFDataRef cg_nullable data)
-  CG_AVAILABLE_BUT_DEPRECATED(__MAC_10_5, __MAC_10_13, __IPHONE_2_0, __IPHONE_11_0);
+  CG_AVAILABLE_BUT_DEPRECATED(10.5, 10.13, 2.0, 11.0);
 
 /* Please use `CGColorSpaceCopyICCData' */
 CG_EXTERN CFDataRef __nullable CGColorSpaceCopyICCProfile(CGColorSpaceRef cg_nullable space)
-  CG_AVAILABLE_BUT_DEPRECATED(__MAC_10_5, __MAC_10_13, __IPHONE_2_0, __IPHONE_11_0);
+  CG_AVAILABLE_BUT_DEPRECATED(10.5, 10.13, 2.0, 11.0);
 
 
 CF_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/CoreGraphics.framework/Headers/CGContext.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/CoreGraphics.framework/Headers/CGContext.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/CoreGraphics.framework/Headers/CGContext.h	2018-04-25 16:02:40.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/CoreGraphics.framework/Headers/CGContext.h	2018-05-30 21:10:55.000000000 -0700
@@ -55,7 +55,7 @@
 typedef CF_ENUM (int32_t, CGTextEncoding) {
   kCGEncodingFontSpecific,
   kCGEncodingMacRoman
-} CG_AVAILABLE_BUT_DEPRECATED(__MAC_10_0, __MAC_10_9, __IPHONE_2_0, __IPHONE_7_0);
+} CG_AVAILABLE_BUT_DEPRECATED(10.0, 10.9, 2.0, 7.0);
 
 /* Interpolation quality. */
 
@@ -127,7 +127,7 @@
 /* Return the CFTypeID for CGContextRefs. */
 
 CG_EXTERN CFTypeID CGContextGetTypeID(void)
-    CG_AVAILABLE_STARTING(__MAC_10_2, __IPHONE_2_0);
+    CG_AVAILABLE_STARTING(10.2, 2.0);
 
 /** Graphics state functions. **/
 
@@ -136,13 +136,13 @@
    not saved. */
 
 CG_EXTERN void CGContextSaveGState(CGContextRef cg_nullable c)
-    CG_AVAILABLE_STARTING(__MAC_10_0, __IPHONE_2_0);
+    CG_AVAILABLE_STARTING(10.0, 2.0);
 
 /* Restore the current graphics state from the one on the top of the
    graphics state stack, popping the graphics state stack in the process. */
 
 CG_EXTERN void CGContextRestoreGState(CGContextRef cg_nullable c)
-    CG_AVAILABLE_STARTING(__MAC_10_0, __IPHONE_2_0);
+    CG_AVAILABLE_STARTING(10.0, 2.0);
 
 /** Coordinate space transformations. **/
 
@@ -151,77 +151,77 @@
 
 CG_EXTERN void CGContextScaleCTM(CGContextRef cg_nullable c,
     CGFloat sx, CGFloat sy)
-    CG_AVAILABLE_STARTING(__MAC_10_0, __IPHONE_2_0);
+    CG_AVAILABLE_STARTING(10.0, 2.0);
 
 /* Translate the current graphics state's transformation matrix (the CTM) by
    `(tx, ty)'. */
 
 CG_EXTERN void CGContextTranslateCTM(CGContextRef cg_nullable c,
     CGFloat tx, CGFloat ty)
-    CG_AVAILABLE_STARTING(__MAC_10_0, __IPHONE_2_0);
+    CG_AVAILABLE_STARTING(10.0, 2.0);
 
 /* Rotate the current graphics state's transformation matrix (the CTM) by
    `angle' radians. */
 
 CG_EXTERN void CGContextRotateCTM(CGContextRef cg_nullable c, CGFloat angle)
-    CG_AVAILABLE_STARTING(__MAC_10_0, __IPHONE_2_0);
+    CG_AVAILABLE_STARTING(10.0, 2.0);
 
 /* Concatenate the current graphics state's transformation matrix (the CTM)
    with the affine transform `transform'. */
 
 CG_EXTERN void CGContextConcatCTM(CGContextRef cg_nullable c,
     CGAffineTransform transform)
-    CG_AVAILABLE_STARTING(__MAC_10_0, __IPHONE_2_0);
+    CG_AVAILABLE_STARTING(10.0, 2.0);
 
 /* Return the current graphics state's transformation matrix. Returns 
    CGAffineTransformIdentity in case of inavlid context. */
 
 CG_EXTERN CGAffineTransform CGContextGetCTM(CGContextRef cg_nullable c)
-    CG_AVAILABLE_STARTING(__MAC_10_0, __IPHONE_2_0);
+    CG_AVAILABLE_STARTING(10.0, 2.0);
 
 /** Drawing attribute functions. **/
 
 /* Set the line width in the current graphics state to `width'. */
 
 CG_EXTERN void CGContextSetLineWidth(CGContextRef cg_nullable c, CGFloat width)
-    CG_AVAILABLE_STARTING(__MAC_10_0, __IPHONE_2_0);
+    CG_AVAILABLE_STARTING(10.0, 2.0);
 
 /* Set the line cap in the current graphics state to `cap'. */
 
 CG_EXTERN void CGContextSetLineCap(CGContextRef cg_nullable c, CGLineCap cap)
-    CG_AVAILABLE_STARTING(__MAC_10_0, __IPHONE_2_0);
+    CG_AVAILABLE_STARTING(10.0, 2.0);
 
 /* Set the line join in the current graphics state to `join'. */
 
 CG_EXTERN void CGContextSetLineJoin(CGContextRef cg_nullable c, CGLineJoin join)
-    CG_AVAILABLE_STARTING(__MAC_10_0, __IPHONE_2_0);
+    CG_AVAILABLE_STARTING(10.0, 2.0);
 
 /* Set the miter limit in the current graphics state to `limit'. */
 
 CG_EXTERN void CGContextSetMiterLimit(CGContextRef cg_nullable c, CGFloat limit)
-    CG_AVAILABLE_STARTING(__MAC_10_0, __IPHONE_2_0);
+    CG_AVAILABLE_STARTING(10.0, 2.0);
 
 /* Set the line dash patttern in the current graphics state of `c'. */
 
 CG_EXTERN void CGContextSetLineDash(CGContextRef cg_nullable c, CGFloat phase,
     const CGFloat * __nullable lengths, size_t count)
-    CG_AVAILABLE_STARTING(__MAC_10_0, __IPHONE_2_0);
+    CG_AVAILABLE_STARTING(10.0, 2.0);
 
 /* Set the path flatness parameter in the current graphics state of `c' to
    `flatness'. */
 
 CG_EXTERN void CGContextSetFlatness(CGContextRef cg_nullable c, CGFloat flatness)
-    CG_AVAILABLE_STARTING(__MAC_10_0, __IPHONE_2_0);
+    CG_AVAILABLE_STARTING(10.0, 2.0);
 
 /* Set the alpha value in the current graphics state of `c' to `alpha'. */
 
 CG_EXTERN void CGContextSetAlpha(CGContextRef cg_nullable c, CGFloat alpha)
-    CG_AVAILABLE_STARTING(__MAC_10_0, __IPHONE_2_0);
+    CG_AVAILABLE_STARTING(10.0, 2.0);
 
 /* Set the blend mode of `context' to `mode'. */
 
 CG_EXTERN void CGContextSetBlendMode(CGContextRef cg_nullable c, CGBlendMode mode)
-    CG_AVAILABLE_STARTING(__MAC_10_4, __IPHONE_2_0);
+    CG_AVAILABLE_STARTING(10.4, 2.0);
 
 /** Path construction functions. **/
 
@@ -231,64 +231,64 @@
 /* Begin a new path. The old path is discarded. */
 
 CG_EXTERN void CGContextBeginPath(CGContextRef cg_nullable c)
-    CG_AVAILABLE_STARTING(__MAC_10_0, __IPHONE_2_0);
+    CG_AVAILABLE_STARTING(10.0, 2.0);
 
 /* Start a new subpath at point `(x, y)' in the context's path. */
 
 CG_EXTERN void CGContextMoveToPoint(CGContextRef cg_nullable c,
     CGFloat x, CGFloat y)
-    CG_AVAILABLE_STARTING(__MAC_10_0, __IPHONE_2_0);
+    CG_AVAILABLE_STARTING(10.0, 2.0);
 
 /* Append a straight line segment from the current point to `(x, y)'. */
 
 CG_EXTERN void CGContextAddLineToPoint(CGContextRef cg_nullable c,
     CGFloat x, CGFloat y)
-    CG_AVAILABLE_STARTING(__MAC_10_0, __IPHONE_2_0);
+    CG_AVAILABLE_STARTING(10.0, 2.0);
 
 /* Append a cubic Bezier curve from the current point to `(x,y)', with
    control points `(cp1x, cp1y)' and `(cp2x, cp2y)'. */
 
 CG_EXTERN void CGContextAddCurveToPoint(CGContextRef cg_nullable c, CGFloat cp1x,
     CGFloat cp1y, CGFloat cp2x, CGFloat cp2y, CGFloat x, CGFloat y)
-    CG_AVAILABLE_STARTING(__MAC_10_0, __IPHONE_2_0);
+    CG_AVAILABLE_STARTING(10.0, 2.0);
 
 /* Append a quadratic curve from the current point to `(x, y)', with control
    point `(cpx, cpy)'. */
 
 CG_EXTERN void CGContextAddQuadCurveToPoint(CGContextRef cg_nullable c,
     CGFloat cpx, CGFloat cpy, CGFloat x, CGFloat y)
-    CG_AVAILABLE_STARTING(__MAC_10_0, __IPHONE_2_0);
+    CG_AVAILABLE_STARTING(10.0, 2.0);
 
 /* Close the current subpath of the context's path. */
 
 CG_EXTERN void CGContextClosePath(CGContextRef cg_nullable c)
-    CG_AVAILABLE_STARTING(__MAC_10_0, __IPHONE_2_0);
+    CG_AVAILABLE_STARTING(10.0, 2.0);
 
 /** Path construction convenience functions. **/
 
 /* Add a single rect to the context's path. */
 
 CG_EXTERN void CGContextAddRect(CGContextRef cg_nullable c, CGRect rect)
-    CG_AVAILABLE_STARTING(__MAC_10_0, __IPHONE_2_0);
+    CG_AVAILABLE_STARTING(10.0, 2.0);
 
 /* Add a set of rects to the context's path. */
 
 CG_EXTERN void CGContextAddRects(CGContextRef cg_nullable c,
     const CGRect * __nullable rects, size_t count)
-    CG_AVAILABLE_STARTING(__MAC_10_0, __IPHONE_2_0);
+    CG_AVAILABLE_STARTING(10.0, 2.0);
 
 /* Add a set of lines to the context's path. */
 
 CG_EXTERN void CGContextAddLines(CGContextRef cg_nullable c,
     const CGPoint * __nullable points, size_t count)
-    CG_AVAILABLE_STARTING(__MAC_10_0, __IPHONE_2_0);
+    CG_AVAILABLE_STARTING(10.0, 2.0);
 
 /* Add an ellipse inside `rect' to the current path of `context'. See the
    function `CGPathAddEllipseInRect' for more information on how the path
    for the ellipse is constructed. */
 
 CG_EXTERN void CGContextAddEllipseInRect(CGContextRef cg_nullable c, CGRect rect)
-    CG_AVAILABLE_STARTING(__MAC_10_4, __IPHONE_2_0);
+    CG_AVAILABLE_STARTING(10.4, 2.0);
 
 /* Add an arc of a circle to the context's path, possibly preceded by a
    straight line segment. `(x, y)' is the center of the arc; `radius' is its
@@ -299,7 +299,7 @@
 
 CG_EXTERN void CGContextAddArc(CGContextRef cg_nullable c, CGFloat x, CGFloat y,
     CGFloat radius, CGFloat startAngle, CGFloat endAngle, int clockwise)
-    CG_AVAILABLE_STARTING(__MAC_10_0, __IPHONE_2_0);
+    CG_AVAILABLE_STARTING(10.0, 2.0);
 
 /* Add an arc of a circle to the context's path, possibly preceded by a
    straight line segment. `radius' is the radius of the arc. The arc is
@@ -308,14 +308,14 @@
 
 CG_EXTERN void CGContextAddArcToPoint(CGContextRef cg_nullable c,
     CGFloat x1, CGFloat y1, CGFloat x2, CGFloat y2, CGFloat radius)
-    CG_AVAILABLE_STARTING(__MAC_10_0, __IPHONE_2_0);
+    CG_AVAILABLE_STARTING(10.0, 2.0);
 
 /* Add `path' to the path of context. The points in `path' are transformed
    by the CTM of context before they are added. */
 
 CG_EXTERN void CGContextAddPath(CGContextRef cg_nullable c,
     CGPathRef cg_nullable path)
-    CG_AVAILABLE_STARTING(__MAC_10_2, __IPHONE_2_0);
+    CG_AVAILABLE_STARTING(10.2, 2.0);
 
 /** Path stroking. **/
 
@@ -328,7 +328,7 @@
    followed by a call to "CGContextClip". */
 
 CG_EXTERN void CGContextReplacePathWithStrokedPath(CGContextRef cg_nullable c)
-    CG_AVAILABLE_STARTING(__MAC_10_4, __IPHONE_2_0);
+    CG_AVAILABLE_STARTING(10.4, 2.0);
 
 /** Path information functions. **/
 
@@ -336,26 +336,26 @@
    otherwise. */
 
 CG_EXTERN bool CGContextIsPathEmpty(CGContextRef cg_nullable c)
-    CG_AVAILABLE_STARTING(__MAC_10_0, __IPHONE_2_0);
+    CG_AVAILABLE_STARTING(10.0, 2.0);
 
 /* Return the current point of the current subpath of the path of
    `context'. */
 
 CG_EXTERN CGPoint CGContextGetPathCurrentPoint(CGContextRef cg_nullable c)
-    CG_AVAILABLE_STARTING(__MAC_10_0, __IPHONE_2_0);
+    CG_AVAILABLE_STARTING(10.0, 2.0);
 
 /* Return the bounding box of the path of `context'. The bounding box is the
    smallest rectangle completely enclosing all points in the path, including
    control points for Bezier and quadratic curves. */
 
 CG_EXTERN CGRect CGContextGetPathBoundingBox(CGContextRef cg_nullable c)
-    CG_AVAILABLE_STARTING(__MAC_10_0, __IPHONE_2_0);
+    CG_AVAILABLE_STARTING(10.0, 2.0);
 
 /* Return a copy of the path of `context'. The returned path is specified in
    the current user space of `context'. */
 
 CG_EXTERN CGPathRef __nullable CGContextCopyPath(CGContextRef cg_nullable c)
-    CG_AVAILABLE_STARTING(__MAC_10_2, __IPHONE_2_0);
+    CG_AVAILABLE_STARTING(10.2, 2.0);
 
 /* Return true if `point' is contained in the current path of `context'. A
    point is contained within a context's path if it is inside the painted
@@ -364,7 +364,7 @@
 
 CG_EXTERN bool CGContextPathContainsPoint(CGContextRef cg_nullable c,
     CGPoint point, CGPathDrawingMode mode)
-    CG_AVAILABLE_STARTING(__MAC_10_4, __IPHONE_2_0);
+    CG_AVAILABLE_STARTING(10.4, 2.0);
 
 /** Path drawing functions. **/
 
@@ -372,7 +372,7 @@
 
 CG_EXTERN void CGContextDrawPath(CGContextRef cg_nullable c,
     CGPathDrawingMode mode)
-    CG_AVAILABLE_STARTING(__MAC_10_0, __IPHONE_2_0);
+    CG_AVAILABLE_STARTING(10.0, 2.0);
 
 /** Path drawing convenience functions. **/
 
@@ -380,59 +380,59 @@
    subpath of the path is implicitly closed. */
 
 CG_EXTERN void CGContextFillPath(CGContextRef cg_nullable c)
-    CG_AVAILABLE_STARTING(__MAC_10_0, __IPHONE_2_0);
+    CG_AVAILABLE_STARTING(10.0, 2.0);
 
 /* Fill the context's path using the even-odd fill rule. Any open subpath of
    the path is implicitly closed. */
 
 CG_EXTERN void CGContextEOFillPath(CGContextRef cg_nullable c)
-    CG_AVAILABLE_STARTING(__MAC_10_0, __IPHONE_2_0);
+    CG_AVAILABLE_STARTING(10.0, 2.0);
 
 /* Stroke the context's path. */
 
 CG_EXTERN void CGContextStrokePath(CGContextRef cg_nullable c)
-    CG_AVAILABLE_STARTING(__MAC_10_0, __IPHONE_2_0);
+    CG_AVAILABLE_STARTING(10.0, 2.0);
 
 /* Fill `rect' with the current fill color. */
 
 CG_EXTERN void CGContextFillRect(CGContextRef cg_nullable c, CGRect rect)
-    CG_AVAILABLE_STARTING(__MAC_10_0, __IPHONE_2_0);
+    CG_AVAILABLE_STARTING(10.0, 2.0);
 
 /* Fill `rects', an array of `count' CGRects, with the current fill
    color. */
 
 CG_EXTERN void CGContextFillRects(CGContextRef cg_nullable c,
     const CGRect * __nullable rects, size_t count)
-    CG_AVAILABLE_STARTING(__MAC_10_0, __IPHONE_2_0);
+    CG_AVAILABLE_STARTING(10.0, 2.0);
 
 /* Stroke `rect' with the current stroke color and the current linewidth. */
 
 CG_EXTERN void CGContextStrokeRect(CGContextRef cg_nullable c, CGRect rect)
-    CG_AVAILABLE_STARTING(__MAC_10_0, __IPHONE_2_0);
+    CG_AVAILABLE_STARTING(10.0, 2.0);
 
 /* Stroke `rect' with the current stroke color, using `width' as the the
    line width. */
 
 CG_EXTERN void CGContextStrokeRectWithWidth(CGContextRef cg_nullable c,
     CGRect rect, CGFloat width)
-    CG_AVAILABLE_STARTING(__MAC_10_0, __IPHONE_2_0);
+    CG_AVAILABLE_STARTING(10.0, 2.0);
 
 /* Clear `rect' (that is, set the region within the rect to transparent). */
 
 CG_EXTERN void CGContextClearRect(CGContextRef cg_nullable c, CGRect rect)
-    CG_AVAILABLE_STARTING(__MAC_10_0, __IPHONE_2_0);
+    CG_AVAILABLE_STARTING(10.0, 2.0);
 
 /* Fill an ellipse (an oval) inside `rect'. */
 
 CG_EXTERN void CGContextFillEllipseInRect(CGContextRef cg_nullable c,
     CGRect rect)
-    CG_AVAILABLE_STARTING(__MAC_10_4, __IPHONE_2_0);
+    CG_AVAILABLE_STARTING(10.4, 2.0);
 
 /* Stroke an ellipse (an oval) inside `rect'. */
 
 CG_EXTERN void CGContextStrokeEllipseInRect(CGContextRef cg_nullable c,
     CGRect rect)
-    CG_AVAILABLE_STARTING(__MAC_10_4, __IPHONE_2_0);
+    CG_AVAILABLE_STARTING(10.4, 2.0);
 
 /* Stroke a sequence of line segments one after another in `context'. The
    line segments are specified by `points', an array of `count' CGPoints.
@@ -447,7 +447,7 @@
 
 CG_EXTERN void CGContextStrokeLineSegments(CGContextRef cg_nullable c,
     const CGPoint * __nullable points, size_t count)
-    CG_AVAILABLE_STARTING(__MAC_10_4, __IPHONE_2_0);
+    CG_AVAILABLE_STARTING(10.4, 2.0);
 
 /** Clipping functions. **/
 
@@ -456,14 +456,14 @@
    the winding-number fill rule for deciding what's inside the path. */
 
 CG_EXTERN void CGContextClip(CGContextRef cg_nullable c)
-    CG_AVAILABLE_STARTING(__MAC_10_0, __IPHONE_2_0);
+    CG_AVAILABLE_STARTING(10.0, 2.0);
 
 /* Intersect the context's path with the current clip path and use the
    resulting path as the clip path for subsequent rendering operations. Use
    the even-odd fill rule for deciding what's inside the path. */
 
 CG_EXTERN void CGContextEOClip(CGContextRef cg_nullable c)
-    CG_AVAILABLE_STARTING(__MAC_10_0, __IPHONE_2_0);
+    CG_AVAILABLE_STARTING(10.0, 2.0);
 
 /* Reset the current clip of `c' to the default value. */
 
@@ -498,14 +498,14 @@
 
 CG_EXTERN void CGContextClipToMask(CGContextRef cg_nullable c, CGRect rect,
     CGImageRef cg_nullable mask)
-    CG_AVAILABLE_STARTING(__MAC_10_4, __IPHONE_2_0);
+    CG_AVAILABLE_STARTING(10.4, 2.0);
 
 /* Return the bounding box of the clip path of `c' in user space. The
    bounding box is the smallest rectangle completely enclosing all points in
    the clip. */
 
 CG_EXTERN CGRect CGContextGetClipBoundingBox(CGContextRef cg_nullable c)
-    CG_AVAILABLE_STARTING(__MAC_10_3, __IPHONE_2_0);
+    CG_AVAILABLE_STARTING(10.3, 2.0);
 
 /** Clipping convenience functions. **/
 
@@ -513,7 +513,7 @@
    resets the context's path to the empty path. */
 
 CG_EXTERN void CGContextClipToRect(CGContextRef cg_nullable c, CGRect rect)
-    CG_AVAILABLE_STARTING(__MAC_10_0, __IPHONE_2_0);
+    CG_AVAILABLE_STARTING(10.0, 2.0);
 
 /* Intersect the current clipping path with the clipping region formed by
    creating a path consisting of all rects in `rects'. Note that this
@@ -521,7 +521,7 @@
 
 CG_EXTERN void CGContextClipToRects(CGContextRef cg_nullable c,
     const CGRect *  rects, size_t count)
-    CG_AVAILABLE_STARTING(__MAC_10_0, __IPHONE_2_0);
+    CG_AVAILABLE_STARTING(10.0, 2.0);
 
 /** Primitive color functions. **/
 
@@ -529,13 +529,13 @@
 
 CG_EXTERN void CGContextSetFillColorWithColor(CGContextRef cg_nullable c,
     CGColorRef cg_nullable color)
-    CG_AVAILABLE_STARTING(__MAC_10_3, __IPHONE_2_0);
+    CG_AVAILABLE_STARTING(10.3, 2.0);
 
 /* Set the current stroke color in the context `c' to `color'. */
 
 CG_EXTERN void CGContextSetStrokeColorWithColor(CGContextRef cg_nullable c,
     CGColorRef cg_nullable color)
-    CG_AVAILABLE_STARTING(__MAC_10_3, __IPHONE_2_0);
+    CG_AVAILABLE_STARTING(10.3, 2.0);
 
 /** Color space functions. **/
 
@@ -545,7 +545,7 @@
 
 CG_EXTERN void CGContextSetFillColorSpace(CGContextRef cg_nullable c,
     CGColorSpaceRef cg_nullable space)
-    CG_AVAILABLE_STARTING(__MAC_10_0, __IPHONE_2_0);
+    CG_AVAILABLE_STARTING(10.0, 2.0);
 
 /* Set the current stroke color space in `context' to `space'. As a
    side-effect, set the stroke color to a default value appropriate for the
@@ -553,7 +553,7 @@
 
 CG_EXTERN void CGContextSetStrokeColorSpace(CGContextRef cg_nullable c,
     CGColorSpaceRef cg_nullable space)
-    CG_AVAILABLE_STARTING(__MAC_10_0, __IPHONE_2_0);
+    CG_AVAILABLE_STARTING(10.0, 2.0);
 
 /** Color functions. **/
 
@@ -565,7 +565,7 @@
 
 CG_EXTERN void CGContextSetFillColor(CGContextRef cg_nullable c,
     const CGFloat * cg_nullable components)
-    CG_AVAILABLE_STARTING(__MAC_10_0, __IPHONE_2_0);
+    CG_AVAILABLE_STARTING(10.0, 2.0);
 
 /* Set the components of the current stroke color in `context' to the values
    specifed by `components'. The number of elements in `components' must be
@@ -575,7 +575,7 @@
 
 CG_EXTERN void CGContextSetStrokeColor(CGContextRef cg_nullable c,
     const CGFloat * cg_nullable components)
-    CG_AVAILABLE_STARTING(__MAC_10_0, __IPHONE_2_0);
+    CG_AVAILABLE_STARTING(10.0, 2.0);
 
 /** Pattern functions. **/
 
@@ -588,7 +588,7 @@
 
 CG_EXTERN void CGContextSetFillPattern(CGContextRef cg_nullable c,
     CGPatternRef cg_nullable pattern, const CGFloat * cg_nullable components)
-    CG_AVAILABLE_STARTING(__MAC_10_0, __IPHONE_2_0);
+    CG_AVAILABLE_STARTING(10.0, 2.0);
 
 /* Set the components of the current stroke color in `context' to the values
    specifed by `components', and set the current stroke pattern to
@@ -599,13 +599,13 @@
 
 CG_EXTERN void CGContextSetStrokePattern(CGContextRef cg_nullable c,
     CGPatternRef cg_nullable pattern, const CGFloat * cg_nullable components)
-    CG_AVAILABLE_STARTING(__MAC_10_0, __IPHONE_2_0);
+    CG_AVAILABLE_STARTING(10.0, 2.0);
 
 /* Set the pattern phase in the current graphics state of `context' to
    `phase'. */
 
 CG_EXTERN void CGContextSetPatternPhase(CGContextRef cg_nullable c, CGSize phase)
-    CG_AVAILABLE_STARTING(__MAC_10_0, __IPHONE_2_0);
+    CG_AVAILABLE_STARTING(10.0, 2.0);
 
 /** Color convenience functions. **/
 
@@ -614,21 +614,21 @@
 
 CG_EXTERN void CGContextSetGrayFillColor(CGContextRef cg_nullable c,
     CGFloat gray, CGFloat alpha)
-    CG_AVAILABLE_STARTING(__MAC_10_0, __IPHONE_2_0);
+    CG_AVAILABLE_STARTING(10.0, 2.0);
 
 /* Set the current stroke color space in `context' to `DeviceGray' and set
    the components of the current stroke color to `(gray, alpha)'. */
 
 CG_EXTERN void CGContextSetGrayStrokeColor(CGContextRef cg_nullable c,
     CGFloat gray, CGFloat alpha)
-    CG_AVAILABLE_STARTING(__MAC_10_0, __IPHONE_2_0);
+    CG_AVAILABLE_STARTING(10.0, 2.0);
 
 /* Set the current fill color space in `context' to `DeviceRGB' and set the
    components of the current fill color to `(red, green, blue, alpha)'. */
 
 CG_EXTERN void CGContextSetRGBFillColor(CGContextRef cg_nullable c, CGFloat red,
     CGFloat green, CGFloat blue, CGFloat alpha)
-    CG_AVAILABLE_STARTING(__MAC_10_0, __IPHONE_2_0);
+    CG_AVAILABLE_STARTING(10.0, 2.0);
 
 /* Set the current stroke color space in `context' to `DeviceRGB' and set
    the components of the current stroke color to `(red, green, blue,
@@ -636,7 +636,7 @@
 
 CG_EXTERN void CGContextSetRGBStrokeColor(CGContextRef cg_nullable c,
     CGFloat red, CGFloat green, CGFloat blue, CGFloat alpha)
-    CG_AVAILABLE_STARTING(__MAC_10_0, __IPHONE_2_0);
+    CG_AVAILABLE_STARTING(10.0, 2.0);
 
 /* Set the current fill color space in `context' to `DeviceCMYK' and set the
    components of the current fill color to `(cyan, magenta, yellow, black,
@@ -644,7 +644,7 @@
 
 CG_EXTERN void CGContextSetCMYKFillColor(CGContextRef cg_nullable c,
     CGFloat cyan, CGFloat magenta, CGFloat yellow, CGFloat black, CGFloat alpha)
-    CG_AVAILABLE_STARTING(__MAC_10_0, __IPHONE_2_0);
+    CG_AVAILABLE_STARTING(10.0, 2.0);
 
 /* Set the current stroke color space in `context' to `DeviceCMYK' and set
    the components of the current stroke color to `(cyan, magenta, yellow,
@@ -652,7 +652,7 @@
 
 CG_EXTERN void CGContextSetCMYKStrokeColor(CGContextRef cg_nullable c,
     CGFloat cyan, CGFloat magenta, CGFloat yellow, CGFloat black, CGFloat alpha)
-    CG_AVAILABLE_STARTING(__MAC_10_0, __IPHONE_2_0);
+    CG_AVAILABLE_STARTING(10.0, 2.0);
 
 /** Rendering intent. **/
 
@@ -661,7 +661,7 @@
 
 CG_EXTERN void CGContextSetRenderingIntent(CGContextRef cg_nullable c,
     CGColorRenderingIntent intent)
-    CG_AVAILABLE_STARTING(__MAC_10_0, __IPHONE_2_0);
+    CG_AVAILABLE_STARTING(10.0, 2.0);
 
 /** Image functions. **/
 
@@ -670,7 +670,7 @@
 
 CG_EXTERN void CGContextDrawImage(CGContextRef cg_nullable c, CGRect rect,
     CGImageRef cg_nullable image)
-    CG_AVAILABLE_STARTING(__MAC_10_0, __IPHONE_2_0);
+    CG_AVAILABLE_STARTING(10.0, 2.0);
 
 /* Draw `image' tiled in the context `c'. The image is scaled to the size
    specified by `rect' in user space, positioned at the origin of `rect' in
@@ -681,7 +681,7 @@
 
 CG_EXTERN void CGContextDrawTiledImage(CGContextRef cg_nullable c, CGRect rect,
     CGImageRef cg_nullable image)
-    CG_AVAILABLE_STARTING(__MAC_10_5, __IPHONE_2_0);
+    CG_AVAILABLE_STARTING(10.5, 2.0);
 
 /* Return the interpolation quality for image rendering of `context'. The
    interpolation quality is a gstate parameter which controls the level of
@@ -691,13 +691,13 @@
 
 CG_EXTERN CGInterpolationQuality
     CGContextGetInterpolationQuality(CGContextRef cg_nullable c)
-    CG_AVAILABLE_STARTING(__MAC_10_0, __IPHONE_2_0);
+    CG_AVAILABLE_STARTING(10.0, 2.0);
 
 /* Set the interpolation quality of `context' to `quality'. */
 
 CG_EXTERN void CGContextSetInterpolationQuality(CGContextRef cg_nullable c,
     CGInterpolationQuality quality)
-    CG_AVAILABLE_STARTING(__MAC_10_0, __IPHONE_2_0);
+    CG_AVAILABLE_STARTING(10.0, 2.0);
 
 /** Shadow support. **/
 
@@ -712,7 +712,7 @@
 
 CG_EXTERN void CGContextSetShadowWithColor(CGContextRef cg_nullable c,
     CGSize offset, CGFloat blur, CGColorRef __nullable color)
-    CG_AVAILABLE_STARTING(__MAC_10_3, __IPHONE_2_0);
+    CG_AVAILABLE_STARTING(10.3, 2.0);
 
 /* Equivalent to calling
      CGContextSetShadowWithColor(context, offset, blur, color)
@@ -721,7 +721,7 @@
 
 CG_EXTERN void CGContextSetShadow(CGContextRef cg_nullable c, CGSize offset,
     CGFloat blur)
-    CG_AVAILABLE_STARTING(__MAC_10_3, __IPHONE_2_0);
+    CG_AVAILABLE_STARTING(10.3, 2.0);
 
 /** Gradient and shading functions. **/
 
@@ -735,7 +735,7 @@
 CG_EXTERN void CGContextDrawLinearGradient(CGContextRef cg_nullable c,
     CGGradientRef cg_nullable gradient, CGPoint startPoint, CGPoint endPoint,
     CGGradientDrawingOptions options)
-    CG_AVAILABLE_STARTING(__MAC_10_5, __IPHONE_2_0);
+    CG_AVAILABLE_STARTING(10.5, 2.0);
 
 /* Fill the current clipping region of `context' with a radial gradient
    between two circles defined by the center point and radius of each
@@ -749,13 +749,13 @@
 CG_EXTERN void CGContextDrawRadialGradient(CGContextRef cg_nullable c,
     CGGradientRef cg_nullable gradient, CGPoint startCenter, CGFloat startRadius,
     CGPoint endCenter, CGFloat endRadius, CGGradientDrawingOptions options)
-    CG_AVAILABLE_STARTING(__MAC_10_5, __IPHONE_2_0);
+    CG_AVAILABLE_STARTING(10.5, 2.0);
 
 /* Fill the current clipping region of `context' with `shading'. */
 
 CG_EXTERN void CGContextDrawShading(CGContextRef cg_nullable c,
     cg_nullable CGShadingRef shading)
-    CG_AVAILABLE_STARTING(__MAC_10_2, __IPHONE_2_0);
+    CG_AVAILABLE_STARTING(10.2, 2.0);
 
 /** Text functions. **/
 
@@ -765,51 +765,51 @@
 
 CG_EXTERN void CGContextSetCharacterSpacing(CGContextRef cg_nullable c,
     CGFloat spacing)
-    CG_AVAILABLE_STARTING(__MAC_10_0, __IPHONE_2_0);
+    CG_AVAILABLE_STARTING(10.0, 2.0);
 
 /* Set the user-space point at which text will be drawn in the context `c'
    to `(x, y)'. */
 
 CG_EXTERN void CGContextSetTextPosition(CGContextRef cg_nullable c,
     CGFloat x, CGFloat y)
-    CG_AVAILABLE_STARTING(__MAC_10_0, __IPHONE_2_0);
+    CG_AVAILABLE_STARTING(10.0, 2.0);
 
 /* Return the user-space point at which text will be drawn in `context'. */
 
 CG_EXTERN CGPoint CGContextGetTextPosition(CGContextRef cg_nullable c)
-    CG_AVAILABLE_STARTING(__MAC_10_0, __IPHONE_2_0);
+    CG_AVAILABLE_STARTING(10.0, 2.0);
 
 /* Set the text matrix in the context `c' to `t'. */
 
 CG_EXTERN void CGContextSetTextMatrix(CGContextRef cg_nullable c,
     CGAffineTransform t)
-    CG_AVAILABLE_STARTING(__MAC_10_0, __IPHONE_2_0);
+    CG_AVAILABLE_STARTING(10.0, 2.0);
 
 /* Return the text matrix in the context `c'. Returns CGAffineTransformIdentity
    if `c' is not a valid context. */
 
 CG_EXTERN CGAffineTransform CGContextGetTextMatrix(CGContextRef cg_nullable c)
-    CG_AVAILABLE_STARTING(__MAC_10_0, __IPHONE_2_0);
+    CG_AVAILABLE_STARTING(10.0, 2.0);
 
 /* Set the text drawing mode in the current graphics state of the context
    `c' to `mode'. */
 
 CG_EXTERN void CGContextSetTextDrawingMode(CGContextRef cg_nullable c,
     CGTextDrawingMode mode)
-    CG_AVAILABLE_STARTING(__MAC_10_0, __IPHONE_2_0);
+    CG_AVAILABLE_STARTING(10.0, 2.0);
 
 /* Set the font in the current graphics state of the context `c' to
    `font'. */
 
 CG_EXTERN void CGContextSetFont(CGContextRef cg_nullable c,
     CGFontRef cg_nullable font)
-    CG_AVAILABLE_STARTING(__MAC_10_0, __IPHONE_2_0);
+    CG_AVAILABLE_STARTING(10.0, 2.0);
 
 /* Set the font size in the current graphics state of the context `c' to
    `size'. */
 
 CG_EXTERN void CGContextSetFontSize(CGContextRef cg_nullable c, CGFloat size)
-    CG_AVAILABLE_STARTING(__MAC_10_0, __IPHONE_2_0);
+    CG_AVAILABLE_STARTING(10.0, 2.0);
 
 /* Draw `glyphs', an array of `count' CGGlyphs, at the points specified by
    `positions'. Each element of `positions' specifies the position from the
@@ -818,7 +818,7 @@
 CG_EXTERN void CGContextShowGlyphsAtPositions(CGContextRef cg_nullable c,
     const CGGlyph * cg_nullable glyphs, const CGPoint * cg_nullable Lpositions,
     size_t count)
-    CG_AVAILABLE_STARTING(__MAC_10_5, __IPHONE_2_0);
+    CG_AVAILABLE_STARTING(10.5, 2.0);
 
 /** PDF functions. **/
 
@@ -826,7 +826,7 @@
 
 CG_EXTERN void CGContextDrawPDFPage(CGContextRef cg_nullable c,
     CGPDFPageRef cg_nullable page)
-    CG_AVAILABLE_STARTING(__MAC_10_3, __IPHONE_2_0);
+    CG_AVAILABLE_STARTING(10.3, 2.0);
 
 /** Output page functions. **/
 
@@ -834,34 +834,34 @@
 
 CG_EXTERN void CGContextBeginPage(CGContextRef cg_nullable c,
     const CGRect * __nullable mediaBox)
-    CG_AVAILABLE_STARTING(__MAC_10_0, __IPHONE_2_0);
+    CG_AVAILABLE_STARTING(10.0, 2.0);
 
 /* End the current page. */
 
 CG_EXTERN void CGContextEndPage(CGContextRef cg_nullable c)
-    CG_AVAILABLE_STARTING(__MAC_10_0, __IPHONE_2_0);
+    CG_AVAILABLE_STARTING(10.0, 2.0);
 
 /** Context functions. **/
 
 /* Equivalent to `CFRetain(c)'. */
 
 CG_EXTERN CGContextRef cg_nullable CGContextRetain(CGContextRef cg_nullable c)
-    CG_AVAILABLE_STARTING(__MAC_10_0, __IPHONE_2_0);
+    CG_AVAILABLE_STARTING(10.0, 2.0);
 
 /* Equivalent to `CFRelease(c)'. */
 
 CG_EXTERN void CGContextRelease(CGContextRef cg_nullable c)
-    CG_AVAILABLE_STARTING(__MAC_10_0, __IPHONE_2_0);
+    CG_AVAILABLE_STARTING(10.0, 2.0);
 
 /* Flush all drawing to the destination. */
 
 CG_EXTERN void CGContextFlush(CGContextRef cg_nullable c)
-    CG_AVAILABLE_STARTING(__MAC_10_0, __IPHONE_2_0);
+    CG_AVAILABLE_STARTING(10.0, 2.0);
 
 /* Synchronized drawing. */
 
 CG_EXTERN void CGContextSynchronize(CGContextRef cg_nullable c)
-    CG_AVAILABLE_STARTING(__MAC_10_0, __IPHONE_2_0);
+    CG_AVAILABLE_STARTING(10.0, 2.0);
 
 /** Antialiasing functions. **/
 
@@ -870,7 +870,7 @@
 
 CG_EXTERN void CGContextSetShouldAntialias(CGContextRef cg_nullable c,
     bool shouldAntialias)
-    CG_AVAILABLE_STARTING(__MAC_10_0, __IPHONE_2_0);
+    CG_AVAILABLE_STARTING(10.0, 2.0);
 
 /* Allow antialiasing in `context' if `allowsAntialiasing' is true; don't
    allow it otherwise. This parameter is not part of the graphics state. A
@@ -879,7 +879,7 @@
 
 CG_EXTERN void CGContextSetAllowsAntialiasing(CGContextRef cg_nullable c,
     bool allowsAntialiasing)
-    CG_AVAILABLE_STARTING(__MAC_10_4, __IPHONE_2_0);
+    CG_AVAILABLE_STARTING(10.4, 2.0);
 
 /** Font display functions. **/
 
@@ -890,7 +890,7 @@
 
 CG_EXTERN void CGContextSetShouldSmoothFonts(CGContextRef cg_nullable c,
     bool shouldSmoothFonts)
-    CG_AVAILABLE_STARTING(__MAC_10_2, __IPHONE_2_0);
+    CG_AVAILABLE_STARTING(10.2, 2.0);
 
 /* If `allowsFontSmoothing' is true, then allow font smoothing when
    displaying text in `context'; otherwise, don't allow font smoothing. This
@@ -900,7 +900,7 @@
  
 CG_EXTERN void CGContextSetAllowsFontSmoothing(CGContextRef cg_nullable c,
     bool allowsFontSmoothing)
-    CG_AVAILABLE_STARTING(__MAC_10_2, __IPHONE_2_0);
+    CG_AVAILABLE_STARTING(10.2, 2.0);
 
 /* If `shouldSubpixelPositionFonts' is true, then glyphs may be placed at
    subpixel positions (if allowed) when displaying text in `context';
@@ -909,7 +909,7 @@
 
 CG_EXTERN void CGContextSetShouldSubpixelPositionFonts(
     CGContextRef cg_nullable c, bool shouldSubpixelPositionFonts)
-    CG_AVAILABLE_STARTING(__MAC_10_5, __IPHONE_2_0);
+    CG_AVAILABLE_STARTING(10.5, 2.0);
 
 /* If `allowsFontSubpixelPositioning' is true, then allow font subpixel
    positioning when displaying text in `context'; otherwise, don't allow
@@ -920,7 +920,7 @@
 
 CG_EXTERN void CGContextSetAllowsFontSubpixelPositioning(
     CGContextRef cg_nullable c, bool allowsFontSubpixelPositioning)
-    CG_AVAILABLE_STARTING(__MAC_10_5, __IPHONE_2_0);
+    CG_AVAILABLE_STARTING(10.5, 2.0);
 
 /* If `shouldSubpixelQuantizeFonts' is true, then quantize the subpixel
    positions of glyphs when displaying text in `context'; otherwise, don't
@@ -929,7 +929,7 @@
 
 CG_EXTERN void CGContextSetShouldSubpixelQuantizeFonts(
     CGContextRef cg_nullable c, bool shouldSubpixelQuantizeFonts)
-    CG_AVAILABLE_STARTING(__MAC_10_5, __IPHONE_2_0);
+    CG_AVAILABLE_STARTING(10.5, 2.0);
 
 /* If `allowsFontSubpixelQuantization' is true, then allow font subpixel
    quantization when displaying text in `context'; otherwise, don't allow
@@ -940,7 +940,7 @@
 
 CG_EXTERN void CGContextSetAllowsFontSubpixelQuantization(
     CGContextRef cg_nullable c, bool allowsFontSubpixelQuantization)
-    CG_AVAILABLE_STARTING(__MAC_10_5, __IPHONE_2_0);
+    CG_AVAILABLE_STARTING(10.5, 2.0);
 
 /** Transparency layer support. **/
 
@@ -962,7 +962,7 @@
 
 CG_EXTERN void CGContextBeginTransparencyLayer(CGContextRef cg_nullable c,
     CFDictionaryRef __nullable auxiliaryInfo)
-    CG_AVAILABLE_STARTING(__MAC_10_3, __IPHONE_2_0);
+    CG_AVAILABLE_STARTING(10.3, 2.0);
 
 /* Begin a transparency layer in `context'. This function is identical to
   `CGContextBeginTransparencyLayer' except that the content of the
@@ -970,12 +970,12 @@
 
 CG_EXTERN void CGContextBeginTransparencyLayerWithRect(
     CGContextRef cg_nullable c, CGRect rect, CFDictionaryRef __nullable auxInfo)
-    CG_AVAILABLE_STARTING(__MAC_10_5, __IPHONE_2_0);
+    CG_AVAILABLE_STARTING(10.5, 2.0);
 
 /* End a tranparency layer. */
 
 CG_EXTERN void CGContextEndTransparencyLayer(CGContextRef cg_nullable c)
-    CG_AVAILABLE_STARTING(__MAC_10_3, __IPHONE_2_0);
+    CG_AVAILABLE_STARTING(10.3, 2.0);
 
 /** User space to device space tranformations. **/
 
@@ -984,31 +984,31 @@
 
 CG_EXTERN CGAffineTransform
     CGContextGetUserSpaceToDeviceSpaceTransform(CGContextRef cg_nullable c)
-    CG_AVAILABLE_STARTING(__MAC_10_4, __IPHONE_2_0);
+    CG_AVAILABLE_STARTING(10.4, 2.0);
 
 /* Transform `point' from the user space of `context' to device space. */
 
 CG_EXTERN CGPoint CGContextConvertPointToDeviceSpace(CGContextRef cg_nullable c,
     CGPoint point)
-    CG_AVAILABLE_STARTING(__MAC_10_4, __IPHONE_2_0);
+    CG_AVAILABLE_STARTING(10.4, 2.0);
 
 /* Transform `point' from device space to the user space of `context'. */
 
 CG_EXTERN CGPoint CGContextConvertPointToUserSpace(CGContextRef cg_nullable c,
     CGPoint point)
-    CG_AVAILABLE_STARTING(__MAC_10_4, __IPHONE_2_0);
+    CG_AVAILABLE_STARTING(10.4, 2.0);
 
 /* Transform `size' from the user space of `context' to device space. */
 
 CG_EXTERN CGSize CGContextConvertSizeToDeviceSpace(CGContextRef cg_nullable c,
     CGSize size)
-    CG_AVAILABLE_STARTING(__MAC_10_4, __IPHONE_2_0);
+    CG_AVAILABLE_STARTING(10.4, 2.0);
 
 /* Transform `size' from device space to the user space of `context'. */
 
 CG_EXTERN CGSize CGContextConvertSizeToUserSpace(CGContextRef cg_nullable c,
     CGSize size)
-    CG_AVAILABLE_STARTING(__MAC_10_4, __IPHONE_2_0);
+    CG_AVAILABLE_STARTING(10.4, 2.0);
 
 /* Transform `rect' from the user space of `context' to device space. Since
    affine transforms do not preserve rectangles in general, this function
@@ -1017,7 +1017,7 @@
 
 CG_EXTERN CGRect CGContextConvertRectToDeviceSpace(CGContextRef cg_nullable c,
     CGRect rect)
-    CG_AVAILABLE_STARTING(__MAC_10_4, __IPHONE_2_0);
+    CG_AVAILABLE_STARTING(10.4, 2.0);
 
 /* Transform `rect' from device space to the user space of `context'. Since
    affine transforms do not preserve rectangles in general, this function
@@ -1026,7 +1026,7 @@
 
 CG_EXTERN CGRect CGContextConvertRectToUserSpace(CGContextRef cg_nullable c,
     CGRect rect)
-    CG_AVAILABLE_STARTING(__MAC_10_4, __IPHONE_2_0);
+    CG_AVAILABLE_STARTING(10.4, 2.0);
 
 /** Deprecated functions. **/
 
@@ -1034,51 +1034,50 @@
 
 CG_EXTERN void CGContextSelectFont(CGContextRef cg_nullable c,
     const char * cg_nullable name, CGFloat size, CGTextEncoding textEncoding)
-    CG_AVAILABLE_BUT_DEPRECATED(__MAC_10_0, __MAC_10_9,
-                                __IPHONE_2_0, __IPHONE_7_0);
+    CG_AVAILABLE_BUT_DEPRECATED(10.0, 10.9,
+                                2.0, 7.0);
 
 /* DEPRECATED; use the CoreText API instead. */
 
 CG_EXTERN void CGContextShowText(CGContextRef cg_nullable c,
     const char * cg_nullable string, size_t length)
-    CG_AVAILABLE_BUT_DEPRECATED(__MAC_10_0, __MAC_10_9,
-                                __IPHONE_2_0, __IPHONE_7_0);
+    CG_AVAILABLE_BUT_DEPRECATED(10.0, 10.9,
+                                2.0, 7.0);
 
 /* DEPRECATED; use the CoreText API instead. */
 
 CG_EXTERN void CGContextShowTextAtPoint(CGContextRef cg_nullable c,
     CGFloat x, CGFloat y, const char * cg_nullable string, size_t length)
-    CG_AVAILABLE_BUT_DEPRECATED(__MAC_10_0, __MAC_10_9,
-                                __IPHONE_2_0, __IPHONE_7_0);
+    CG_AVAILABLE_BUT_DEPRECATED(10.0, 10.9,
+                                2.0, 7.0);
 
 /* DEPRECATED; use the CoreText API instead. */
 
 CG_EXTERN void CGContextShowGlyphs(CGContextRef cg_nullable c,
     const CGGlyph * __nullable g, size_t count)
-    CG_AVAILABLE_BUT_DEPRECATED(__MAC_10_0, __MAC_10_9,
-                                __IPHONE_2_0, __IPHONE_7_0);
+    CG_AVAILABLE_BUT_DEPRECATED(10.0, 10.9,
+                                2.0, 7.0);
 
 /* DEPRECATED; use the CoreText API instead. */
 
 CG_EXTERN void CGContextShowGlyphsAtPoint(CGContextRef cg_nullable c, CGFloat x,
     CGFloat y, const CGGlyph * __nullable glyphs, size_t count)
-    CG_AVAILABLE_BUT_DEPRECATED(__MAC_10_0, __MAC_10_9,
-                                __IPHONE_2_0, __IPHONE_7_0);
+    CG_AVAILABLE_BUT_DEPRECATED(10.0, 10.9,
+                                2.0, 7.0);
 
 /* DEPRECATED; use the CoreText API instead. */
 
 CG_EXTERN void CGContextShowGlyphsWithAdvances(CGContextRef cg_nullable c,
     const CGGlyph * __nullable glyphs, const CGSize * __nullable advances,
     size_t count)
-    CG_AVAILABLE_BUT_DEPRECATED(__MAC_10_3, __MAC_10_9,
-                                __IPHONE_2_0, __IPHONE_7_0);
+    CG_AVAILABLE_BUT_DEPRECATED(10.3, 10.9,
+                                2.0, 7.0);
 
 /* DEPRECATED; use the CGPDFPage API instead. */
 
 CG_EXTERN void CGContextDrawPDFDocument(CGContextRef cg_nullable c, CGRect rect,
     CGPDFDocumentRef cg_nullable document, int page)
-    CG_AVAILABLE_BUT_DEPRECATED(__MAC_10_0, __MAC_10_5,
-                                __IPHONE_NA, __IPHONE_NA);
+    CG_AVAILABLE_BUT_DEPRECATED(10.0, 10.5) CG_UNAVAILABLE_EMBEDDED;
 
 CF_ASSUME_NONNULL_END
 
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/CoreGraphics.framework/Headers/CGDataConsumer.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/CoreGraphics.framework/Headers/CGDataConsumer.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/CoreGraphics.framework/Headers/CGDataConsumer.h	2018-03-01 01:48:36.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/CoreGraphics.framework/Headers/CGDataConsumer.h	2018-05-19 01:44:03.000000000 -0700
@@ -44,37 +44,37 @@
 /* Return the CFTypeID for CGDataConsumerRefs. */
 
 CG_EXTERN CFTypeID CGDataConsumerGetTypeID(void)
-    CG_AVAILABLE_STARTING(__MAC_10_2, __IPHONE_2_0);
+    CG_AVAILABLE_STARTING(10.2, 2.0);
 
 /* Create a data consumer using `callbacks' to handle the data. `info' is
    passed to each of the callback functions. */
 
 CG_EXTERN CGDataConsumerRef __nullable CGDataConsumerCreate(
     void * __nullable info, const CGDataConsumerCallbacks * cg_nullable cbks)
-    CG_AVAILABLE_STARTING(__MAC_10_0, __IPHONE_2_0);
+    CG_AVAILABLE_STARTING(10.0, 2.0);
 
 /* Create a data consumer which writes data to `url'. */
 
 CG_EXTERN CGDataConsumerRef __nullable CGDataConsumerCreateWithURL(
     CFURLRef cg_nullable url)
-    CG_AVAILABLE_STARTING(__MAC_10_0, __IPHONE_2_0);
+    CG_AVAILABLE_STARTING(10.0, 2.0);
 
 /* Create a data consumer which writes to `data'. */
 
 CG_EXTERN CGDataConsumerRef __nullable CGDataConsumerCreateWithCFData(
     CFMutableDataRef cg_nullable data)
-    CG_AVAILABLE_STARTING(__MAC_10_4, __IPHONE_2_0);
+    CG_AVAILABLE_STARTING(10.4, 2.0);
 
 /* Equivalent to `CFRetain(consumer)'. */
 
 CG_EXTERN CGDataConsumerRef cg_nullable CGDataConsumerRetain(
     CGDataConsumerRef cg_nullable consumer)
-    CG_AVAILABLE_STARTING(__MAC_10_0, __IPHONE_2_0);
+    CG_AVAILABLE_STARTING(10.0, 2.0);
 
 /* Equivalent to `CFRelease(consumer)'. */
 
 CG_EXTERN void CGDataConsumerRelease(cg_nullable CGDataConsumerRef consumer)
-    CG_AVAILABLE_STARTING(__MAC_10_0, __IPHONE_2_0);
+    CG_AVAILABLE_STARTING(10.0, 2.0);
 
 CF_ASSUME_NONNULL_END
 
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/CoreGraphics.framework/Headers/CGDataProvider.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/CoreGraphics.framework/Headers/CGDataProvider.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/CoreGraphics.framework/Headers/CGDataProvider.h	2018-04-27 19:11:46.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/CoreGraphics.framework/Headers/CGDataProvider.h	2018-05-30 21:10:55.000000000 -0700
@@ -115,7 +115,7 @@
 /* Return the CFTypeID for CGDataProviderRefs. */
 
 CG_EXTERN CFTypeID CGDataProviderGetTypeID(void)
-    CG_AVAILABLE_STARTING(__MAC_10_2, __IPHONE_2_0);
+    CG_AVAILABLE_STARTING(10.2, 2.0);
 
 /* Create a sequential-access data provider using `callbacks' to provide the
    data. `info' is passed to each of the callback functions. */
@@ -123,7 +123,7 @@
 CG_EXTERN CGDataProviderRef __nullable CGDataProviderCreateSequential(
     void * __nullable info,
     const CGDataProviderSequentialCallbacks * cg_nullable callbacks)
-    CG_AVAILABLE_STARTING(__MAC_10_5, __IPHONE_2_0);
+    CG_AVAILABLE_STARTING(10.5, 2.0);
 
 /* Create a direct-access data provider using `callbacks' to supply `size'
    bytes of data. `info' is passed to each of the callback functions.
@@ -132,7 +132,7 @@
 CG_EXTERN CGDataProviderRef __nullable CGDataProviderCreateDirect(
     void * __nullable info, off_t size,
     const CGDataProviderDirectCallbacks * cg_nullable callbacks)
-    CG_AVAILABLE_STARTING(__MAC_10_5, __IPHONE_2_0);
+    CG_AVAILABLE_STARTING(10.5, 2.0);
 
 /* The callback used by `CGDataProviderCreateWithData'. */
 
@@ -146,38 +146,38 @@
 CG_EXTERN CGDataProviderRef __nullable CGDataProviderCreateWithData(
     void * __nullable info, const void * cg_nullable data, size_t size,
     CGDataProviderReleaseDataCallback cg_nullable releaseData)
-    CG_AVAILABLE_STARTING(__MAC_10_0, __IPHONE_2_0);
+    CG_AVAILABLE_STARTING(10.0, 2.0);
 
 /* Create a direct-access data provider which reads from `data'. */
 
 CG_EXTERN CGDataProviderRef __nullable CGDataProviderCreateWithCFData(
     CFDataRef cg_nullable data)
-    CG_AVAILABLE_STARTING(__MAC_10_4, __IPHONE_2_0);
+    CG_AVAILABLE_STARTING(10.4, 2.0);
 
 /* Create a data provider reading from `url'. */
 
 CG_EXTERN CGDataProviderRef __nullable CGDataProviderCreateWithURL(
     CFURLRef cg_nullable url)
-    CG_AVAILABLE_STARTING(__MAC_10_0, __IPHONE_2_0);
+    CG_AVAILABLE_STARTING(10.0, 2.0);
 
 /* Create a data provider reading from `filename'. */
 
 CG_EXTERN CGDataProviderRef __nullable CGDataProviderCreateWithFilename(
     const char * cg_nullable filename)
-    CG_AVAILABLE_STARTING(__MAC_10_0, __IPHONE_2_0);
+    CG_AVAILABLE_STARTING(10.0, 2.0);
 
 /* Equivalent to `CFRetain(provider)', but doesn't crash (as CFRetain does)
    if `provider' is NULL. */
 
 CG_EXTERN CGDataProviderRef __nullable CGDataProviderRetain(
     CGDataProviderRef cg_nullable provider)
-    CG_AVAILABLE_STARTING(__MAC_10_0, __IPHONE_2_0);
+    CG_AVAILABLE_STARTING(10.0, 2.0);
 
 /* Equivalent to `CFRelease(provider)', but doesn't crash (as CFRelease
    does) if `provider' is NULL. */
 
 CG_EXTERN void CGDataProviderRelease(CGDataProviderRef cg_nullable provider)
-    CG_AVAILABLE_STARTING(__MAC_10_0, __IPHONE_2_0);
+    CG_AVAILABLE_STARTING(10.0, 2.0);
 
 /* Return a copy of the data specified by provider. Returns NULL if a
    complete copy of the data can't be obtained (for example, if the
@@ -185,10 +185,10 @@
 
 CG_EXTERN CFDataRef __nullable CGDataProviderCopyData(
     CGDataProviderRef cg_nullable provider)
-    CG_AVAILABLE_STARTING(__MAC_10_3, __IPHONE_2_0);
+    CG_AVAILABLE_STARTING(10.3, 2.0);
 
 CG_EXTERN void* __nullable CGDataProviderGetInfo(CGDataProviderRef cg_nullable provider)
-    CG_AVAILABLE_STARTING(__MAC_10_13, __IPHONE_11_0);
+    CG_AVAILABLE_STARTING(10.13, 11.0);
 
 CF_ASSUME_NONNULL_END
 
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/CoreGraphics.framework/Headers/CGDirectDisplay.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/CoreGraphics.framework/Headers/CGDirectDisplay.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/CoreGraphics.framework/Headers/CGDirectDisplay.h	2018-03-01 01:48:36.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/CoreGraphics.framework/Headers/CGDirectDisplay.h	2018-05-19 01:44:03.000000000 -0700
@@ -32,7 +32,7 @@
 /* Return the display ID of the current main display. */
 
 CG_EXTERN CGDirectDisplayID CGMainDisplayID(void)
-    CG_AVAILABLE_STARTING(__MAC_10_2, __IPHONE_NA);
+    CG_AVAILABLE_STARTING(10.2);
 
 /* Mechanisms used to find screen IDs.
 
@@ -48,17 +48,17 @@
 CG_EXTERN CGError CGGetDisplaysWithPoint(CGPoint point, uint32_t maxDisplays,
     CGDirectDisplayID * __nullable displays,
     uint32_t * __nullable matchingDisplayCount)
-    CG_AVAILABLE_STARTING(__MAC_10_0, __IPHONE_NA);
+    CG_AVAILABLE_STARTING(10.0);
 
 CG_EXTERN CGError CGGetDisplaysWithRect(CGRect rect, uint32_t maxDisplays,
     CGDirectDisplayID * __nullable displays,
     uint32_t * __nullable matchingDisplayCount)
-    CG_AVAILABLE_STARTING(__MAC_10_0, __IPHONE_NA);
+    CG_AVAILABLE_STARTING(10.0);
 
 CG_EXTERN CGError CGGetDisplaysWithOpenGLDisplayMask(CGOpenGLDisplayMask mask,
     uint32_t maxDisplays, CGDirectDisplayID * __nullable displays,
     uint32_t * __nullable matchingDisplayCount)
-    CG_AVAILABLE_STARTING(__MAC_10_0, __IPHONE_NA);
+    CG_AVAILABLE_STARTING(10.0);
                             
 /* Return a list of active displays.
 
@@ -75,7 +75,7 @@
 CG_EXTERN CGError CGGetActiveDisplayList(uint32_t maxDisplays,
     CGDirectDisplayID * __nullable activeDisplays,
     uint32_t * __nullable displayCount)
-    CG_AVAILABLE_STARTING(__MAC_10_0, __IPHONE_NA);
+    CG_AVAILABLE_STARTING(10.0);
 
 /* Return a list of online displays.
 
@@ -92,14 +92,14 @@
 CG_EXTERN CGError CGGetOnlineDisplayList(uint32_t maxDisplays,
     CGDirectDisplayID * __nullable onlineDisplays,
     uint32_t * __nullable displayCount)
-    CG_AVAILABLE_STARTING(__MAC_10_2, __IPHONE_NA);
+    CG_AVAILABLE_STARTING(10.2);
 
 /* Return the OpenGL display mask for `display', or 0 if `display' is an
    invalid display. */
 
 CG_EXTERN CGOpenGLDisplayMask CGDisplayIDToOpenGLDisplayMask(
     CGDirectDisplayID display)
-    CG_AVAILABLE_STARTING(__MAC_10_0, __IPHONE_NA);
+    CG_AVAILABLE_STARTING(10.0);
 
 /* Return the display for the OpenGL display mask `mask', or
    `kCGNullDirectDisplay' if the bits set dont't match a display. A mask
@@ -107,23 +107,23 @@
 
 CG_EXTERN CGDirectDisplayID CGOpenGLDisplayMaskToDisplayID(
     CGOpenGLDisplayMask mask)
-    CG_AVAILABLE_STARTING(__MAC_10_2, __IPHONE_NA);
+    CG_AVAILABLE_STARTING(10.2);
 
 /* Return the screen size and screen origin of `display' in global
    coordinates, or `CGRectZero' if `display' is invalid. */
 
 CG_EXTERN CGRect CGDisplayBounds(CGDirectDisplayID display)
-    CG_AVAILABLE_STARTING(__MAC_10_0, __IPHONE_NA);
+    CG_AVAILABLE_STARTING(10.0);
 
 /* Return the width in pixels of `display'. */
 
 CG_EXTERN size_t CGDisplayPixelsWide(CGDirectDisplayID display)
-    CG_AVAILABLE_STARTING(__MAC_10_0, __IPHONE_NA);
+    CG_AVAILABLE_STARTING(10.0);
 
 /* Return the height in pixels of `display'. */
 
 CG_EXTERN size_t CGDisplayPixelsHigh(CGDirectDisplayID display)
-    CG_AVAILABLE_STARTING(__MAC_10_0, __IPHONE_NA);
+    CG_AVAILABLE_STARTING(10.0);
 
 /* Return an array of all modes for the specified display, or NULL if
    `display' is invalid. The "options" field is reserved for future
@@ -131,17 +131,17 @@
   
 CG_EXTERN CFArrayRef __nullable CGDisplayCopyAllDisplayModes(
     CGDirectDisplayID display, CFDictionaryRef __nullable options)
-    CG_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_NA);
+    CG_AVAILABLE_STARTING(10.6);
 
 CG_EXTERN const CFStringRef  kCGDisplayShowDuplicateLowResolutionModes
-    CG_AVAILABLE_STARTING(__MAC_10_8, __IPHONE_NA);
+    CG_AVAILABLE_STARTING(10.8);
 
 /* Return the current mode of the specified display, or NULL if `display'
    is invalid. */
    
 CG_EXTERN CGDisplayModeRef __nullable CGDisplayCopyDisplayMode(
     CGDirectDisplayID display)
-    CG_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_NA);
+    CG_AVAILABLE_STARTING(10.6);
 
 /* Switch the display mode of `display' to `mode'. The "options" field is
    reserved for future expansion; pass NULL for now.
@@ -158,76 +158,75 @@
 
 CG_EXTERN CGError CGDisplaySetDisplayMode(CGDirectDisplayID display,
     CGDisplayModeRef __nullable mode, CFDictionaryRef __nullable options)
-    CG_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_NA);
+    CG_AVAILABLE_STARTING(10.6);
 
 /* Return the width in points of the specified display mode. */
 
 CG_EXTERN size_t CGDisplayModeGetWidth(CGDisplayModeRef __nullable mode)
-    CG_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_NA);
+    CG_AVAILABLE_STARTING(10.6);
 
 /* Return the height in points of the specified display mode. */
 
 CG_EXTERN size_t CGDisplayModeGetHeight(CGDisplayModeRef __nullable mode)
-    CG_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_NA);
+    CG_AVAILABLE_STARTING(10.6);
 
 /* Return a string representing the pixel encoding of the specified display
    mode, expressed as a CFString containing an IOKit graphics mode. */
 
 CG_EXTERN CFStringRef __nullable CGDisplayModeCopyPixelEncoding(
     CGDisplayModeRef __nullable mode)
-    CG_AVAILABLE_BUT_DEPRECATED(__MAC_10_6, __MAC_10_11,
-                                __IPHONE_NA, __IPHONE_NA);
+    CG_AVAILABLE_BUT_DEPRECATED(10.6, 10.11);
 
 /* Return the refresh rate of the specified display mode. */
 
 CG_EXTERN double CGDisplayModeGetRefreshRate(CGDisplayModeRef __nullable mode)
-    CG_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_NA);
+    CG_AVAILABLE_STARTING(10.6);
 
 /* Return the IOKit flags of the specified display mode. */
 
 CG_EXTERN uint32_t CGDisplayModeGetIOFlags(CGDisplayModeRef __nullable mode)
-    CG_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_NA);
+    CG_AVAILABLE_STARTING(10.6);
 
 /* Return the IOKit display mode ID of the specified display mode. */
 
 CG_EXTERN int32_t CGDisplayModeGetIODisplayModeID(
     CGDisplayModeRef __nullable mode)
-    CG_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_NA);
+    CG_AVAILABLE_STARTING(10.6);
 
 /* Return true if the specified mode is usable for displaying the
    desktop GUI; false otherwise. */
 
 CG_EXTERN bool CGDisplayModeIsUsableForDesktopGUI(
     CGDisplayModeRef __nullable mode)
-    CG_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_NA);
+    CG_AVAILABLE_STARTING(10.6);
 
 /* Return the CFTypeID for CGDisplayModeRefs. */
 
 CG_EXTERN CFTypeID CGDisplayModeGetTypeID(void)
-    CG_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_NA);
+    CG_AVAILABLE_STARTING(10.6);
 
 /* Equivalent to `CFRetain(mode)', except it doesn't crash (as CFRetain
    does) if `mode' is NULL. */
 
 CG_EXTERN CGDisplayModeRef __nullable CGDisplayModeRetain(
     CGDisplayModeRef __nullable mode)
-    CG_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_NA);
+    CG_AVAILABLE_STARTING(10.6);
 
 /* Equivalent to `CFRelease(mode)', except it doesn't crash (as CFRelease
    does) if `mode' is NULL. */
 
 CG_EXTERN void CGDisplayModeRelease(CGDisplayModeRef __nullable mode)
-    CG_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_NA);
+    CG_AVAILABLE_STARTING(10.6);
 
 /* Return the width in pixels of the specified display mode. */
 
 CG_EXTERN size_t CGDisplayModeGetPixelWidth(CGDisplayModeRef __nullable mode)
-    CG_AVAILABLE_STARTING(__MAC_10_8, __IPHONE_NA);
+    CG_AVAILABLE_STARTING(10.8);
 
 /* Return the height in pixels of the specified display mode. */
 
 CG_EXTERN size_t CGDisplayModeGetPixelHeight(CGDisplayModeRef __nullable mode)
-    CG_AVAILABLE_STARTING(__MAC_10_8, __IPHONE_NA);
+    CG_AVAILABLE_STARTING(10.8);
 
 /* Set the gamma function for `display' by specifying the coefficients of
    the gamma transfer function.
@@ -249,7 +248,7 @@
     CGGammaValue redMin, CGGammaValue redMax, CGGammaValue redGamma,
     CGGammaValue greenMin, CGGammaValue greenMax, CGGammaValue greenGamma,
     CGGammaValue blueMin, CGGammaValue blueMax, CGGammaValue blueGamma)
-    CG_AVAILABLE_STARTING(__MAC_10_0, __IPHONE_NA);
+    CG_AVAILABLE_STARTING(10.0);
 
 /* Return the coefficients of the gamma transfer function for `display'. */
 
@@ -260,13 +259,13 @@
     CGGammaValue * __nullable greenGamma,
     CGGammaValue * __nullable blueMin, CGGammaValue * __nullable blueMax,
     CGGammaValue * __nullable blueGamma)
-    CG_AVAILABLE_STARTING(__MAC_10_0, __IPHONE_NA);
+    CG_AVAILABLE_STARTING(10.0);
 
 /* Return the capacity, or number of entries, in the gamma table for
    `display', or 0 if 'display' is invalid. */
 
 CG_EXTERN uint32_t CGDisplayGammaTableCapacity(CGDirectDisplayID display)
-    CG_AVAILABLE_STARTING(__MAC_10_3, __IPHONE_NA);
+    CG_AVAILABLE_STARTING(10.3);
 
 /* Set the gamma function for `display' by specifying the values in the RGB
    gamma tables.
@@ -280,7 +279,7 @@
     uint32_t tableSize, const CGGammaValue * __nullable redTable,
     const CGGammaValue * __nullable greenTable,
     const CGGammaValue * __nullable blueTable)
-    CG_AVAILABLE_STARTING(__MAC_10_0, __IPHONE_NA);
+    CG_AVAILABLE_STARTING(10.0);
 
 /* Return the RGB gamma table values for `display'.
 
@@ -292,7 +291,7 @@
     uint32_t capacity, CGGammaValue * __nullable redTable,
     CGGammaValue * __nullable greenTable,
     CGGammaValue * __nullable blueTable, uint32_t * __nullable sampleCount)
-    CG_AVAILABLE_STARTING(__MAC_10_0, __IPHONE_NA);
+    CG_AVAILABLE_STARTING(10.0);
 
 /* Set the gamma function for `display' by specifying the values in the RGB
    gamma tables as bytes.
@@ -306,13 +305,13 @@
 CG_EXTERN CGError CGSetDisplayTransferByByteTable(CGDirectDisplayID display,
     uint32_t tableSize, const uint8_t *  redTable,
     const uint8_t *  greenTable, const uint8_t *  blueTable)
-    CG_AVAILABLE_STARTING(__MAC_10_0, __IPHONE_NA);
+    CG_AVAILABLE_STARTING(10.0);
 
 /* Restore the gamma tables of all system displays to the values in the
    user's ColorSync display profile. */
 
 CG_EXTERN void CGDisplayRestoreColorSyncSettings(void)
-    CG_AVAILABLE_STARTING(__MAC_10_0, __IPHONE_NA);
+    CG_AVAILABLE_STARTING(10.0);
 
 /* Options used with `CGDisplayCaptureWithOptions' and
    `CGCaptureAllDisplaysWithOptions'. */
@@ -325,63 +324,63 @@
 /* Return true if `display' is captured; false otherwise. */
 
 CG_EXTERN boolean_t CGDisplayIsCaptured(CGDirectDisplayID display)
-    CG_AVAILABLE_BUT_DEPRECATED(__MAC_10_0,__MAC_10_9, __IPHONE_NA, __IPHONE_NA);
+    CG_AVAILABLE_BUT_DEPRECATED(10.0,10.9);
 
 /* Capture `display' for exclusive use by an application. */
 
 CG_EXTERN CGError CGDisplayCapture(CGDirectDisplayID display)
-    CG_AVAILABLE_STARTING(__MAC_10_0, __IPHONE_NA);
+    CG_AVAILABLE_STARTING(10.0);
 
 /* Capture `display' for exclusive use by an application, using the options
    specified by `options'. */
 
 CG_EXTERN CGError CGDisplayCaptureWithOptions(CGDirectDisplayID display,
     CGCaptureOptions options)
-    CG_AVAILABLE_STARTING(__MAC_10_3, __IPHONE_NA);
+    CG_AVAILABLE_STARTING(10.3);
 
 /* Release the captured display `display'. */
 
 CG_EXTERN CGError CGDisplayRelease(CGDirectDisplayID display)
-    CG_AVAILABLE_STARTING(__MAC_10_0, __IPHONE_NA);
+    CG_AVAILABLE_STARTING(10.0);
 
 /* Capture all displays. This operation provides an immersive environment
    for an appplication, and prevents other applications from trying to
    adjust to display changes. */
 
 CG_EXTERN CGError CGCaptureAllDisplays(void)
-    CG_AVAILABLE_STARTING(__MAC_10_0, __IPHONE_NA);
+    CG_AVAILABLE_STARTING(10.0);
 
 /* Capture all displays, using the options specified by `options'. This
    operation provides an immersive environment for an appplication, and
    prevents other applications from trying to adjust to display changes. */
 
 CG_EXTERN CGError CGCaptureAllDisplaysWithOptions(CGCaptureOptions options)
-    CG_AVAILABLE_STARTING(__MAC_10_3, __IPHONE_NA);
+    CG_AVAILABLE_STARTING(10.3);
 
 /* Release all captured displays and restore the display modes to the user's
    preferences. May be used in conjunction with `CGDisplayCapture' or
    `CGCaptureAllDisplays'. */
 
 CG_EXTERN CGError CGReleaseAllDisplays(void)
-    CG_AVAILABLE_STARTING(__MAC_10_0, __IPHONE_NA);
+    CG_AVAILABLE_STARTING(10.0);
 
 /* Returns window ID of the shield window for the captured display `display',
    or NULL if the display is not not shielded. */
 
 CG_EXTERN CGWindowID CGShieldingWindowID(CGDirectDisplayID display)
-    CG_AVAILABLE_STARTING(__MAC_10_0, __IPHONE_NA);
+    CG_AVAILABLE_STARTING(10.0);
 
 /* Returns the window level of the shield window for the captured display
    `display'. */
 
 CG_EXTERN CGWindowLevel CGShieldingWindowLevel(void)
-    CG_AVAILABLE_STARTING(__MAC_10_0, __IPHONE_NA);
+    CG_AVAILABLE_STARTING(10.0);
 
 /* Return an image containing the contents of the display identified by
    `displayID'. */
 
 CG_EXTERN CGImageRef __nullable CGDisplayCreateImage(CGDirectDisplayID displayID)
-    CG_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_NA);
+    CG_AVAILABLE_STARTING(10.6);
 
 /* Return an image containing the contents of the rectangle `rect',
    specified in display space, of the display identified by `displayID'. The
@@ -390,19 +389,19 @@
 
 CG_EXTERN CGImageRef __nullable CGDisplayCreateImageForRect(
     CGDirectDisplayID display, CGRect rect)
-    CG_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_NA);
+    CG_AVAILABLE_STARTING(10.6);
 
 /* Hide the mouse cursor and increment the hide cursor count. The `display'
    parameter is ignored. */
 
 CG_EXTERN CGError CGDisplayHideCursor(CGDirectDisplayID display)
-    CG_AVAILABLE_STARTING(__MAC_10_0, __IPHONE_NA);
+    CG_AVAILABLE_STARTING(10.0);
 
 /* Decrement the hide cursor count; show the cursor if the hide cursor count
    is zero. The `display' parameter is ignored. */
 
 CG_EXTERN CGError CGDisplayShowCursor(CGDirectDisplayID display)
-    CG_AVAILABLE_STARTING(__MAC_10_0, __IPHONE_NA);
+    CG_AVAILABLE_STARTING(10.0);
 
 /* Move the mouse cursor to the specified point relative to the origin (the
    upper-left corner) of `display'. No events are generated as a result of
@@ -411,14 +410,14 @@
 
 CG_EXTERN CGError CGDisplayMoveCursorToPoint(CGDirectDisplayID display,
     CGPoint point)
-    CG_AVAILABLE_STARTING(__MAC_10_0, __IPHONE_NA);
+    CG_AVAILABLE_STARTING(10.0);
 
 /* Return the mouse position change since with the last mouse move event
    received by the application. */
 
 CG_EXTERN void CGGetLastMouseDelta(int32_t *__nullable deltaX,
     int32_t * __nullable deltaY)
-    CG_AVAILABLE_STARTING(__MAC_10_0, __IPHONE_NA);
+    CG_AVAILABLE_STARTING(10.0);
 
 /* Return a CGContext suitable for drawing to the captured display
    `display', or NULL if `display' has not been captured. The context is
@@ -433,7 +432,7 @@
 
 CG_EXTERN CGContextRef __nullable CGDisplayGetDrawingContext(
     CGDirectDisplayID display)
-    CG_AVAILABLE_STARTING(__MAC_10_3, __IPHONE_NA);
+    CG_AVAILABLE_STARTING(10.3);
 
 /* These are deprecated; don't use them. */
 
@@ -468,34 +467,29 @@
 
 /* Use the CGDisplayMode APIs instead. */
 CG_EXTERN CFArrayRef __nullable CGDisplayAvailableModes(CGDirectDisplayID dsp)
-    CG_AVAILABLE_BUT_DEPRECATED(__MAC_10_0, __MAC_10_6,
-                                __IPHONE_NA, __IPHONE_NA);
+    CG_AVAILABLE_BUT_DEPRECATED(10.0, 10.6);
 
 /* Use the CGDisplayMode APIs instead. */
 CG_EXTERN CFDictionaryRef __nullable CGDisplayBestModeForParameters(
     CGDirectDisplayID display, size_t bitsPerPixel, size_t width, size_t height,
     boolean_t * __nullable exactMatch)
-    CG_AVAILABLE_BUT_DEPRECATED(__MAC_10_0, __MAC_10_6,
-                                __IPHONE_NA, __IPHONE_NA);
+    CG_AVAILABLE_BUT_DEPRECATED(10.0, 10.6);
 
 /* Use the CGDisplayMode APIs instead. */
 CG_EXTERN CFDictionaryRef __nullable CGDisplayBestModeForParametersAndRefreshRate(
     CGDirectDisplayID display, size_t bitsPerPixel, size_t width, size_t height,
     CGRefreshRate refreshRate, boolean_t * __nullable exactMatch)
-    CG_AVAILABLE_BUT_DEPRECATED(__MAC_10_0, __MAC_10_6,
-                                __IPHONE_NA, __IPHONE_NA);
+    CG_AVAILABLE_BUT_DEPRECATED(10.0, 10.6);
 
 /* Use the CGDisplayMode APIs instead. */
 CG_EXTERN CFDictionaryRef __nullable CGDisplayCurrentMode(
     CGDirectDisplayID display)
-    CG_AVAILABLE_BUT_DEPRECATED(__MAC_10_0, __MAC_10_6,
-                                __IPHONE_NA, __IPHONE_NA);
+    CG_AVAILABLE_BUT_DEPRECATED(10.0, 10.6);
 
 /* Use the CGDisplayMode APIs instead. */
 CG_EXTERN CGError CGDisplaySwitchToMode(CGDirectDisplayID display,
     CFDictionaryRef __nullable mode)
-    CG_AVAILABLE_BUT_DEPRECATED(__MAC_10_0, __MAC_10_6,
-                                __IPHONE_NA, __IPHONE_NA);
+    CG_AVAILABLE_BUT_DEPRECATED(10.0, 10.6);
 
 CF_ASSUME_NONNULL_END
 
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/CoreGraphics.framework/Headers/CGDirectDisplayMetal.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/CoreGraphics.framework/Headers/CGDirectDisplayMetal.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/CoreGraphics.framework/Headers/CGDirectDisplayMetal.h	2018-03-01 01:48:36.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/CoreGraphics.framework/Headers/CGDirectDisplayMetal.h	2018-05-19 01:44:03.000000000 -0700
@@ -15,7 +15,7 @@
 /* Return the Metal device for the GPU currently being used to drive a given display */
 /* Note: On systems with automatic graphics switching enabled, this value can change at
    almost any time. */
-CG_EXTERN id<MTLDevice> __nullable CGDirectDisplayCopyCurrentMetalDevice(CGDirectDisplayID display) CF_RETURNS_RETAINED CG_AVAILABLE_STARTING(__MAC_10_11, __IPHONE_NA);
+CG_EXTERN id<MTLDevice> __nullable CGDirectDisplayCopyCurrentMetalDevice(CGDirectDisplayID display) CF_RETURNS_RETAINED CG_AVAILABLE_STARTING(10.11);
 
 #endif /* __OBJC__ */
 
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/CoreGraphics.framework/Headers/CGDisplayConfiguration.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/CoreGraphics.framework/Headers/CGDisplayConfiguration.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/CoreGraphics.framework/Headers/CGDisplayConfiguration.h	2018-03-01 01:48:36.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/CoreGraphics.framework/Headers/CGDisplayConfiguration.h	2018-05-19 01:44:03.000000000 -0700
@@ -34,7 +34,7 @@
 
 CG_EXTERN CGError CGBeginDisplayConfiguration(
     CGDisplayConfigRef __nullable * __nullable config)
-    CG_AVAILABLE_STARTING(__MAC_10_0, __IPHONE_NA);
+    CG_AVAILABLE_STARTING(10.0);
 
 /* Configure the origin of a display in global display coordinates.
 
@@ -52,7 +52,7 @@
 CG_EXTERN CGError CGConfigureDisplayOrigin(
     CGDisplayConfigRef __nullable config,
     CGDirectDisplayID display, int32_t x, int32_t y)
-    CG_AVAILABLE_STARTING(__MAC_10_0, __IPHONE_NA);
+    CG_AVAILABLE_STARTING(10.0);
 
 /* Configure the display mode of a display. The "options" field is reserved
    for future expansion; pass NULL for now.
@@ -69,7 +69,7 @@
     CGDisplayConfigRef __nullable config,
     CGDirectDisplayID display, CGDisplayModeRef __nullable mode,
     CFDictionaryRef __nullable options)
-    CG_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_NA);
+    CG_AVAILABLE_STARTING(10.6);
 
 /* Enable or disable stereo operation for a display.
 
@@ -97,7 +97,7 @@
 CG_EXTERN CGError CGConfigureDisplayStereoOperation(
     CGDisplayConfigRef __nullable config,
     CGDirectDisplayID display, boolean_t stereo, boolean_t forceBlueLine)
-    CG_AVAILABLE_STARTING(__MAC_10_4, __IPHONE_NA);
+    CG_AVAILABLE_STARTING(10.4);
 
 /* Make a display a mirror of a master display.
 
@@ -138,14 +138,14 @@
 CG_EXTERN CGError CGConfigureDisplayMirrorOfDisplay(
     CGDisplayConfigRef __nullable config,
     CGDirectDisplayID display, CGDirectDisplayID master)
-    CG_AVAILABLE_STARTING(__MAC_10_2, __IPHONE_NA);
+    CG_AVAILABLE_STARTING(10.2);
 
 /* Cancel a set of display configuration changes. On return, the
    configuration is cancelled and is no longer valid. */
 
 CG_EXTERN CGError CGCancelDisplayConfiguration(
     CGDisplayConfigRef __nullable config)
-    CG_AVAILABLE_STARTING(__MAC_10_0, __IPHONE_NA);
+    CG_AVAILABLE_STARTING(10.0);
 
 /* Complete a set of display configuration changes. On return, the
    configuration is no longer valid.
@@ -176,13 +176,13 @@
 CG_EXTERN CGError CGCompleteDisplayConfiguration(
     CGDisplayConfigRef __nullable config,
     CGConfigureOption option)
-    CG_AVAILABLE_STARTING(__MAC_10_0, __IPHONE_NA);
+    CG_AVAILABLE_STARTING(10.0);
 
 /* Restore the permanent display configuration settings for the current
    user. */
 
 CG_EXTERN void CGRestorePermanentDisplayConfiguration(void)
-    CG_AVAILABLE_STARTING(__MAC_10_2, __IPHONE_NA);
+    CG_AVAILABLE_STARTING(10.2);
 
 /* Display changes are reported via a callback mechanism.
 
@@ -235,14 +235,14 @@
 CG_EXTERN CGError CGDisplayRegisterReconfigurationCallback(
   CGDisplayReconfigurationCallBack __nullable callback,
   void * __nullable userInfo)
-  CG_AVAILABLE_STARTING(__MAC_10_3, __IPHONE_NA);
+  CG_AVAILABLE_STARTING(10.3);
 
 /* Remove a display reconfiguration callback procedure. */
 
 CG_EXTERN CGError CGDisplayRemoveReconfigurationCallback(
     CGDisplayReconfigurationCallBack __nullable callback,
     void * __nullable userInfo)
-    CG_AVAILABLE_STARTING(__MAC_10_3, __IPHONE_NA);
+    CG_AVAILABLE_STARTING(10.3);
 
 /* Specialized configuration changes should be done outside of the scope of
    a `CGBeginDisplayConfiguration'/`CGCompleteDisplayConfiguration' pair, as
@@ -274,104 +274,103 @@
 
 CG_EXTERN CGError CGDisplaySetStereoOperation(CGDirectDisplayID display,
     boolean_t stereo, boolean_t forceBlueLine, CGConfigureOption option)
-    CG_AVAILABLE_STARTING(__MAC_10_4, __IPHONE_NA);
+    CG_AVAILABLE_STARTING(10.4);
 
 /* Return true if the display is connected, awake, and available for
    drawing; false otherwise. */
 
 CG_EXTERN boolean_t CGDisplayIsActive(CGDirectDisplayID display)
-    CG_AVAILABLE_STARTING(__MAC_10_2, __IPHONE_NA);
+    CG_AVAILABLE_STARTING(10.2);
 
 /* Return true if the display is asleep (and is therefore not drawable);
    false otherwise. */
 
 CG_EXTERN boolean_t CGDisplayIsAsleep(CGDirectDisplayID display)
-    CG_AVAILABLE_STARTING(__MAC_10_2, __IPHONE_NA);
+    CG_AVAILABLE_STARTING(10.2);
 
 /* Return true if the display is connected or online; false otherwise. */
 
 CG_EXTERN boolean_t CGDisplayIsOnline(CGDirectDisplayID display)
-    CG_AVAILABLE_STARTING(__MAC_10_2, __IPHONE_NA);
+    CG_AVAILABLE_STARTING(10.2);
 
 /* Return true if the display is the current main display; false
    otherwise. */
 
 CG_EXTERN boolean_t CGDisplayIsMain(CGDirectDisplayID display)
-    CG_AVAILABLE_STARTING(__MAC_10_2, __IPHONE_NA);
+    CG_AVAILABLE_STARTING(10.2);
 
 /* Return true if the display is built-in, such as the internal display in
    portable systems; false otherwise. */
 
 CG_EXTERN boolean_t CGDisplayIsBuiltin(CGDirectDisplayID display)
-    CG_AVAILABLE_STARTING(__MAC_10_2, __IPHONE_NA);
+    CG_AVAILABLE_STARTING(10.2);
 
 /* Return true if the display is in a mirroring set; false otherwise. */
 
 CG_EXTERN boolean_t CGDisplayIsInMirrorSet(CGDirectDisplayID display)
-    CG_AVAILABLE_STARTING(__MAC_10_2, __IPHONE_NA);
+    CG_AVAILABLE_STARTING(10.2);
 
 /* Return true if the display is always in a mirroring set and cannot be
    unmirrored; false otherwise. */
 
 CG_EXTERN boolean_t CGDisplayIsAlwaysInMirrorSet(CGDirectDisplayID display)
-    CG_AVAILABLE_STARTING(__MAC_10_2, __IPHONE_NA);
+    CG_AVAILABLE_STARTING(10.2);
 
 /* Return true if the display is in a hardware mirroring set; false
    otherwise. */
 
 CG_EXTERN boolean_t CGDisplayIsInHWMirrorSet(CGDirectDisplayID display)
-    CG_AVAILABLE_STARTING(__MAC_10_2, __IPHONE_NA);
+    CG_AVAILABLE_STARTING(10.2);
 
 /* For a secondary display in a mirror set, return the display being
    mirrored (the primary display), or `kCGNullDirectDisplay' if the display
    is the primary display or if the display is unmirrored. */
 
 CG_EXTERN CGDirectDisplayID CGDisplayMirrorsDisplay(CGDirectDisplayID display)
-    CG_AVAILABLE_STARTING(__MAC_10_2, __IPHONE_NA);
+    CG_AVAILABLE_STARTING(10.2);
 
 /* Return true if the display is using OpenGL acceleration; false
    otherwise. */
 
 CG_EXTERN boolean_t CGDisplayUsesOpenGLAcceleration(CGDirectDisplayID display)
-    CG_AVAILABLE_STARTING(__MAC_10_2, __IPHONE_NA);
+    CG_AVAILABLE_STARTING(10.2);
 
 /* Return true if the display is running in a stereo graphics mode; false
    otherwise. */
 
 CG_EXTERN boolean_t CGDisplayIsStereo(CGDirectDisplayID display)
-    CG_AVAILABLE_STARTING(__MAC_10_4, __IPHONE_NA); /* 10.4.3 and later. */
+    CG_AVAILABLE_STARTING(10.4); /* 10.4.3 and later. */
 
 /* Return the primary display in a hardware mirror set, or `display' if the
    display is not hardware-mirrored. */
 
 CG_EXTERN CGDirectDisplayID CGDisplayPrimaryDisplay(CGDirectDisplayID display)
-    CG_AVAILABLE_STARTING(__MAC_10_2, __IPHONE_NA);
+    CG_AVAILABLE_STARTING(10.2);
 
 /* Return the logical unit number of a display. */
 
 CG_EXTERN uint32_t CGDisplayUnitNumber(CGDirectDisplayID display)
-    CG_AVAILABLE_STARTING(__MAC_10_2, __IPHONE_NA);
+    CG_AVAILABLE_STARTING(10.2);
 
 /* Return the vendor number of a display's monitor. */
 
 CG_EXTERN uint32_t CGDisplayVendorNumber(CGDirectDisplayID display)
-    CG_AVAILABLE_STARTING(__MAC_10_2, __IPHONE_NA);
+    CG_AVAILABLE_STARTING(10.2);
 
 /* Return the model number of a display's monitor. */
 
 CG_EXTERN uint32_t CGDisplayModelNumber(CGDirectDisplayID display)
-    CG_AVAILABLE_STARTING(__MAC_10_2, __IPHONE_NA);
+    CG_AVAILABLE_STARTING(10.2);
 
 /* Return the serial number of a display's monitor. */
 
 CG_EXTERN uint32_t CGDisplaySerialNumber(CGDirectDisplayID display)
-    CG_AVAILABLE_STARTING(__MAC_10_2, __IPHONE_NA);
+    CG_AVAILABLE_STARTING(10.2);
 
 /* Return the IOKit service port of a display. */
 
 CG_EXTERN io_service_t CGDisplayIOServicePort(CGDirectDisplayID display)
-    CG_AVAILABLE_BUT_DEPRECATED(__MAC_10_2, __MAC_10_9,
-                                __IPHONE_NA, __IPHONE_NA);
+    CG_AVAILABLE_BUT_DEPRECATED(10.2, 10.9);
 
 /* Return the width and height of a display in millimeters.
 
@@ -385,7 +384,7 @@
    support. */
 
 CG_EXTERN CGSize CGDisplayScreenSize(CGDirectDisplayID display)
-    CG_AVAILABLE_STARTING(__MAC_10_3, __IPHONE_NA);
+    CG_AVAILABLE_STARTING(10.3);
 
 /* Return the rotation angle of a display in degrees clockwise.
 
@@ -396,20 +395,19 @@
    If `display' is not a valid display ID, the rotation returned is 0. */
 
 CG_EXTERN double CGDisplayRotation(CGDirectDisplayID display)
-    CG_AVAILABLE_STARTING(__MAC_10_5, __IPHONE_NA);
+    CG_AVAILABLE_STARTING(10.5);
 
 /* Return the color space of a display. */
 
 CG_EXTERN CGColorSpaceRef  CGDisplayCopyColorSpace(
   CGDirectDisplayID display)
-  CG_AVAILABLE_STARTING(__MAC_10_5, __IPHONE_NA);
+  CG_AVAILABLE_STARTING(10.5);
 
 /* These functions are deprecated; do not use them. */
 
 CG_EXTERN CGError CGConfigureDisplayMode(CGDisplayConfigRef __nullable config,
     CGDirectDisplayID display, CFDictionaryRef __nullable mode)
-    CG_AVAILABLE_BUT_DEPRECATED(__MAC_10_0, __MAC_10_6,
-                                __IPHONE_NA, __IPHONE_NA);
+    CG_AVAILABLE_BUT_DEPRECATED(10.0, 10.6);
 
 CF_ASSUME_NONNULL_END
 
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/CoreGraphics.framework/Headers/CGDisplayFade.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/CoreGraphics.framework/Headers/CGDisplayFade.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/CoreGraphics.framework/Headers/CGDisplayFade.h	2018-03-01 01:48:36.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/CoreGraphics.framework/Headers/CGDisplayFade.h	2018-05-19 01:44:03.000000000 -0700
@@ -52,7 +52,7 @@
     CGDisplayConfigRef __nullable config,
     CGDisplayFadeInterval fadeOutSeconds, CGDisplayFadeInterval fadeInSeconds,
     float fadeRed, float fadeGreen, float fadeBlue)
-    CG_AVAILABLE_STARTING(__MAC_10_2, __IPHONE_NA);
+    CG_AVAILABLE_STARTING(10.2);
 
 /* It may be desirable to perform fade operations at other times, such as
    when transitioning between game play and cinematic sequences. The
@@ -74,7 +74,7 @@
 
 CG_EXTERN CGError CGAcquireDisplayFadeReservation(CGDisplayReservationInterval
     seconds, CGDisplayFadeReservationToken * __nullable token)
-    CG_AVAILABLE_STARTING(__MAC_10_2, __IPHONE_NA);
+    CG_AVAILABLE_STARTING(10.2);
 
 /* Release a display fade reservation, and unfades the display if needed.
    The reservation token is no longer valid after this operation.
@@ -86,7 +86,7 @@
 
 CG_EXTERN CGError CGReleaseDisplayFadeReservation(
     CGDisplayFadeReservationToken token)
-    CG_AVAILABLE_STARTING(__MAC_10_2, __IPHONE_NA);
+    CG_AVAILABLE_STARTING(10.2);
 
 /* Perform a fade operation. The reservation token `token' must have been
    previously acquired from `CGAcquireDisplayFadeReservation'. The duration
@@ -134,13 +134,13 @@
     CGDisplayFadeInterval duration, CGDisplayBlendFraction startBlend,
     CGDisplayBlendFraction endBlend, float redBlend, float greenBlend,
     float blueBlend, boolean_t synchronous)
-    CG_AVAILABLE_STARTING(__MAC_10_2, __IPHONE_NA);
+    CG_AVAILABLE_STARTING(10.2);
 
 /* Return true if a fade operation is currently in progress, false
    otherwise. */
 
 CG_EXTERN boolean_t CGDisplayFadeOperationInProgress(void)
-    CG_AVAILABLE_BUT_DEPRECATED(__MAC_10_2, __MAC_10_9, __IPHONE_NA, __IPHONE_NA);
+    CG_AVAILABLE_BUT_DEPRECATED(10.2, 10.9);
 
 CF_ASSUME_NONNULL_END
 
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/CoreGraphics.framework/Headers/CGDisplayStream.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/CoreGraphics.framework/Headers/CGDisplayStream.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/CoreGraphics.framework/Headers/CGDisplayStream.h	2018-03-01 01:48:36.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/CoreGraphics.framework/Headers/CGDisplayStream.h	2018-05-19 01:44:03.000000000 -0700
@@ -67,7 +67,7 @@
         kCGDisplayStreamFrameStatusStopped,
 };
 
-/*!
+/*
  @callback CGDisplayStreamFrameAvailableHandler
  @abstract The block prototype used for new frame delivery by CGDisplayStream objects
  @discussion For each frame that is generated by the WindowServer for a particular display, the user provided block is invoked and provides the user with an IOSurfaceRef
@@ -93,19 +93,19 @@
  @result The CFTypeID of the CGDisplayStreamUpdate class.
 */
 CG_EXTERN CFTypeID CGDisplayStreamUpdateGetTypeID(void)
-    CG_AVAILABLE_STARTING(__MAC_10_8,__IPHONE_NA);
+    CG_AVAILABLE_STARTING(10.8);
 
 /*!
  @function CGDisplayStreamUpdateGetRects
  @abstract Returns a pointer to an array of CGRect structs that describe what parts of the frame have changed relative
  to the previously delivered frame.   This rectangle list encapsulates both the update rectangles and movement rectangles.
  @param updateRef The CGDisplayStreamUpdateRef
- @param count A pointer to where the count of the number of rectangles in the array is to be returned. Must not be NULL.
+ @param rectCount A pointer to where the count of the number of rectangles in the array is to be returned. Must not be NULL.
  @result A pointer to the array of CGRectangles.  This array should not be freed by the caller.
 */
 CG_EXTERN const CGRect * __nullable CGDisplayStreamUpdateGetRects(CGDisplayStreamUpdateRef __nullable updateRef, 
     CGDisplayStreamUpdateRectType rectType, size_t *  rectCount)
-    CG_AVAILABLE_STARTING(__MAC_10_8,__IPHONE_NA);
+    CG_AVAILABLE_STARTING(10.8);
 
 /*!
  @function CGDisplayStreamUpdateCreateMerged
@@ -122,7 +122,7 @@
 CG_EXTERN CGDisplayStreamUpdateRef __nullable CGDisplayStreamUpdateCreateMergedUpdate(
     CGDisplayStreamUpdateRef __nullable firstUpdate,
     CGDisplayStreamUpdateRef __nullable secondUpdate)
-    CG_AVAILABLE_STARTING(__MAC_10_8,__IPHONE_NA);
+    CG_AVAILABLE_STARTING(10.8);
 
 /*!
  @function CGDisplayStreamUpdateGetMovedRectsDelta
@@ -134,7 +134,7 @@
 */
 CG_EXTERN void CGDisplayStreamUpdateGetMovedRectsDelta(CGDisplayStreamUpdateRef __nullable updateRef,
     CGFloat *  dx, CGFloat *  dy)
-    CG_AVAILABLE_STARTING(__MAC_10_8,__IPHONE_NA);
+    CG_AVAILABLE_STARTING(10.8);
 
 /*!
  @function CGDisplayStreamGetDropCount
@@ -145,7 +145,7 @@
  all WindowServer updates.
 */
 CG_EXTERN size_t CGDisplayStreamUpdateGetDropCount(CGDisplayStreamUpdateRef __nullable updateRef)
-    CG_AVAILABLE_STARTING(__MAC_10_8,__IPHONE_NA);
+    CG_AVAILABLE_STARTING(10.8);
 
 /* Optional CGDisplayStream Properties */
 
@@ -156,7 +156,7 @@
  source rectangle is specified in display logical coordinates and not in pixels, in order to match the normal convention on
  HiDPI displays.
 */
-CG_EXTERN const CFStringRef  kCGDisplayStreamSourceRect CG_AVAILABLE_STARTING(__MAC_10_8,__IPHONE_NA);  /* Source rectangle to capture - defaults to entire display */
+CG_EXTERN const CFStringRef  kCGDisplayStreamSourceRect CG_AVAILABLE_STARTING(10.8);  /* Source rectangle to capture - defaults to entire display */
 
 /*!
  @const kCGDisplayStreamDestinationRect
@@ -165,7 +165,7 @@
  the destination rectangle is always specified in output pixels to match the fact that the output buffer size is also
  specified in terms of pixels.
  */
-CG_EXTERN const CFStringRef  kCGDisplayStreamDestinationRect CG_AVAILABLE_STARTING(__MAC_10_8,__IPHONE_NA);     /* Destination rectangle - defaults to entire buffer */
+CG_EXTERN const CFStringRef  kCGDisplayStreamDestinationRect CG_AVAILABLE_STARTING(10.8);     /* Destination rectangle - defaults to entire buffer */
 
 /*!
  @const kCGDisplayStreamPreserveAspectRatio
@@ -174,43 +174,43 @@
  the display stream destination rect are not the same, black borders will be inserted at the top/bottom or right/left sides of the destination
  in order to preserve the source aspect ratio.
  */
-CG_EXTERN const CFStringRef  kCGDisplayStreamPreserveAspectRatio CG_AVAILABLE_STARTING(__MAC_10_8,__IPHONE_NA); /* CFBoolean - defaults to true */
+CG_EXTERN const CFStringRef  kCGDisplayStreamPreserveAspectRatio CG_AVAILABLE_STARTING(10.8); /* CFBoolean - defaults to true */
 
 /*!
  @const kCGDisplayStreamColorSpace
  @discussion Set the desired CGColorSpace of the output frames.  By default the color space will be that of the display.
 */
-CG_EXTERN const CFStringRef  kCGDisplayStreamColorSpace CG_AVAILABLE_STARTING(__MAC_10_8,__IPHONE_NA); /* Desired output color space (CGColorSpaceRef) - defaults to display color space */
+CG_EXTERN const CFStringRef  kCGDisplayStreamColorSpace CG_AVAILABLE_STARTING(10.8); /* Desired output color space (CGColorSpaceRef) - defaults to display color space */
 
 /*!
  @const kCGDisplayStreamMinimumFrameTime
  @discussion Request that the delta between frame updates be at least as much specified by this value.
 */
-CG_EXTERN const CFStringRef  kCGDisplayStreamMinimumFrameTime CG_AVAILABLE_STARTING(__MAC_10_8,__IPHONE_NA);    /* CFNumber in seconds, defaults to zero. */
+CG_EXTERN const CFStringRef  kCGDisplayStreamMinimumFrameTime CG_AVAILABLE_STARTING(10.8);    /* CFNumber in seconds, defaults to zero. */
 
 /*!
  @const kCGDisplayStreamShowCursor
  @discussion Controls whether the cursor is embedded within the provided buffers or not.
 */
-CG_EXTERN const CFStringRef  kCGDisplayStreamShowCursor CG_AVAILABLE_STARTING(__MAC_10_8,__IPHONE_NA);  /* CFBoolean - defaults to true */
+CG_EXTERN const CFStringRef  kCGDisplayStreamShowCursor CG_AVAILABLE_STARTING(10.8);  /* CFBoolean - defaults to true */
 
 /*!
  @const kCGDisplayStreamQueueDepth
  @discussion Controls how many frames deep the frame queue will be.  Defaults to N.
  */
-CG_EXTERN const CFStringRef  kCGDisplayStreamQueueDepth CG_AVAILABLE_STARTING(__MAC_10_8,__IPHONE_NA);  /* Queue depth in frames.  Defaults to 3. */
+CG_EXTERN const CFStringRef  kCGDisplayStreamQueueDepth CG_AVAILABLE_STARTING(10.8);  /* Queue depth in frames.  Defaults to 3. */
 
 /*!
  @const kCGDisplayStreamYCbCrMatrix
  @discussion When outputting frames in 420v or 420f format, this key may be used to control which YCbCr matrix is used
  The value should be one of the three kCGDisplayStreamYCbCrMatrix values specified below.
 */
-CG_EXTERN const CFStringRef  kCGDisplayStreamYCbCrMatrix CG_AVAILABLE_STARTING(__MAC_10_8,__IPHONE_NA);
+CG_EXTERN const CFStringRef  kCGDisplayStreamYCbCrMatrix CG_AVAILABLE_STARTING(10.8);
 
 /* Supported YCbCr matrices. Note that these strings have identical values to the equivalent CoreVideo strings. */
-CG_EXTERN const CFStringRef      kCGDisplayStreamYCbCrMatrix_ITU_R_709_2 CG_AVAILABLE_STARTING(__MAC_10_8,__IPHONE_NA);
-CG_EXTERN const CFStringRef      kCGDisplayStreamYCbCrMatrix_ITU_R_601_4 CG_AVAILABLE_STARTING(__MAC_10_8,__IPHONE_NA);
-CG_EXTERN const CFStringRef      kCGDisplayStreamYCbCrMatrix_SMPTE_240M_1995 CG_AVAILABLE_STARTING(__MAC_10_8,__IPHONE_NA);
+CG_EXTERN const CFStringRef      kCGDisplayStreamYCbCrMatrix_ITU_R_709_2 CG_AVAILABLE_STARTING(10.8);
+CG_EXTERN const CFStringRef      kCGDisplayStreamYCbCrMatrix_ITU_R_601_4 CG_AVAILABLE_STARTING(10.8);
+CG_EXTERN const CFStringRef      kCGDisplayStreamYCbCrMatrix_SMPTE_240M_1995 CG_AVAILABLE_STARTING(10.8);
 
 /*!
  @function CGDisplayStreamGetTypeID
@@ -218,7 +218,7 @@
  @result The CFTypeID of the CGDisplayStream class.
 */
 CG_EXTERN CFTypeID CGDisplayStreamGetTypeID(void)
-    CG_AVAILABLE_STARTING(__MAC_10_8,__IPHONE_NA);
+    CG_AVAILABLE_STARTING(10.8);
 
 /*!
  @function CGDisplayStreamCreate
@@ -227,7 +227,7 @@
  from a particular display.
  @param display The CGDirectDisplayID to use as the source for generated frames
  @param outputWidth The output width (in pixels, not points) of the frames to be generated.  Must not be zero.
- @param outputWidth The output height (in pixels, not points) of the frames to be generated.  Must not be zero.
+ @param outputHeight The output height (in pixels, not points) of the frames to be generated.  Must not be zero.
  @param pixelFormat The desired CoreVideo/CoreMedia-style pixel format of the output IOSurfaces.  The currently
  supported values are:
  
@@ -243,7 +243,7 @@
 CG_EXTERN CGDisplayStreamRef __nullable CGDisplayStreamCreate(CGDirectDisplayID display, 
     size_t outputWidth, size_t outputHeight, int32_t pixelFormat, CFDictionaryRef __nullable properties,
     CGDisplayStreamFrameAvailableHandler __nullable handler)
-    CG_AVAILABLE_STARTING(__MAC_10_8,__IPHONE_NA);
+    CG_AVAILABLE_STARTING(10.8);
 
 /*!
  @function CGDisplayStreamCreateWithDispatchQueue
@@ -252,7 +252,7 @@
  from a particular display.
  @param display The CGDirectDisplayID to use as the source for generated frames
  @param outputWidth The output width (in pixels, not points) of the frames to be generated.  Must not be zero.
- @param outputWidth The output height (in pixels, not points) of the frames to be generated.  Must not be zero.
+ @param outputHeight The output height (in pixels, not points) of the frames to be generated.  Must not be zero.
  @param pixelFormat The desired CoreVideo/CoreMedia-style pixel format of the output IOSurfaces
  @param properties Any optional properties of the CGDisplayStream
  @param queue The dispatch_queue_t that will be used to invoke the callback handler.
@@ -262,28 +262,28 @@
 CG_EXTERN CGDisplayStreamRef __nullable CGDisplayStreamCreateWithDispatchQueue(CGDirectDisplayID display, 
     size_t outputWidth, size_t outputHeight, int32_t pixelFormat, CFDictionaryRef __nullable properties,
     dispatch_queue_t  queue, CGDisplayStreamFrameAvailableHandler __nullable handler)
-    CG_AVAILABLE_STARTING(__MAC_10_8,__IPHONE_NA);
+    CG_AVAILABLE_STARTING(10.8);
 
 /*!
  @function CGDisplayStreamStart
  @abstract Begin delivering frame updates to the handler block.
- @param The CGDisplayStream to be started
+ @param displayStream to be started
  @result kCGErrorSuccess If the display stream was started, otherwise an error.
 */
 CG_EXTERN CGError CGDisplayStreamStart(CGDisplayStreamRef cg_nullable displayStream)
-    CG_AVAILABLE_STARTING(__MAC_10_8,__IPHONE_NA);
+    CG_AVAILABLE_STARTING(10.8);
 
 /*!
  @function CGDisplayStreamStop
  @abstract End delivery of frame updates to the handler block.
- @param The CGDisplayStream to be stopped
+ @param displayStream to be stopped
  @result kCGErrorSuccess If the display stream was stopped, otherwise an error.
  @discussion After this call returns, the CGDisplayStream callback function will eventually be called with a
  status of kCGDisplayStreamFrameStatusStopped.  After that point it is safe to release the CGDisplayStream.
  It is safe to call this function from within the handler block, but the previous caveat still applies.
 */
 CG_EXTERN CGError CGDisplayStreamStop(CGDisplayStreamRef cg_nullable displayStream)
-    CG_AVAILABLE_STARTING(__MAC_10_8,__IPHONE_NA);
+    CG_AVAILABLE_STARTING(10.8);
 
 /*!
  @function CGDisplayStreamGetRunLoopSource
@@ -293,7 +293,7 @@
  display stream was created via  CGDisplayStreamCreateWithDispatchQueue().
 */
 CG_EXTERN CFRunLoopSourceRef __nullable CGDisplayStreamGetRunLoopSource(CGDisplayStreamRef cg_nullable displayStream)
-    CG_AVAILABLE_STARTING(__MAC_10_8,__IPHONE_NA);
+    CG_AVAILABLE_STARTING(10.8);
 
 #endif /* __BLOCKS__ */
 
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/CoreGraphics.framework/Headers/CGEvent.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/CoreGraphics.framework/Headers/CGEvent.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/CoreGraphics.framework/Headers/CGEvent.h	2018-03-01 01:48:36.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/CoreGraphics.framework/Headers/CGEvent.h	2018-05-19 01:44:03.000000000 -0700
@@ -18,27 +18,27 @@
 /* Return the type identifier for the opaque type `CGEventRef'. */
 
 CG_EXTERN CFTypeID CGEventGetTypeID(void)
-    CG_AVAILABLE_STARTING(__MAC_10_4, __IPHONE_NA);
+    CG_AVAILABLE_STARTING(10.4);
 
 /* Return a new event using the event source `source'. If `source' is NULL,
    the default source is used. */
 
 CG_EXTERN CGEventRef __nullable CGEventCreate(CGEventSourceRef __nullable source)
-    CG_AVAILABLE_STARTING(__MAC_10_4, __IPHONE_NA);
+    CG_AVAILABLE_STARTING(10.4);
 
 /* Return a "flattened" data representation of an event. */
 
 CG_EXTERN CFDataRef __nullable CGEventCreateData(
     CFAllocatorRef __nullable allocator,
     CGEventRef __nullable event)
-    CG_AVAILABLE_STARTING(__MAC_10_4, __IPHONE_NA);
+    CG_AVAILABLE_STARTING(10.4);
 
 /* Return an event created from a "flattened" data representation of the
    event. */
 
 CG_EXTERN CGEventRef __nullable CGEventCreateFromData(
     CFAllocatorRef __nullable allocator, CFDataRef __nullable data)
-    CG_AVAILABLE_STARTING(__MAC_10_4, __IPHONE_NA);
+    CG_AVAILABLE_STARTING(10.4);
 
 /* Return a new mouse event.
 
@@ -58,7 +58,7 @@
     CGEventSourceRef __nullable source,
     CGEventType mouseType, CGPoint mouseCursorPosition,
     CGMouseButton mouseButton)
-    CG_AVAILABLE_STARTING(__MAC_10_4, __IPHONE_NA);
+    CG_AVAILABLE_STARTING(10.4);
 
 /* Return a new keyboard event.
 
@@ -79,7 +79,7 @@
 CG_EXTERN CGEventRef __nullable CGEventCreateKeyboardEvent(
     CGEventSourceRef __nullable source,
     CGKeyCode virtualKey, bool keyDown)
-    CG_AVAILABLE_STARTING(__MAC_10_4, __IPHONE_NA);
+    CG_AVAILABLE_STARTING(10.4);
                                                  
 /* Return a new scrollwheel event.
 
@@ -100,19 +100,19 @@
 CG_EXTERN CGEventRef __nullable CGEventCreateScrollWheelEvent(
     CGEventSourceRef __nullable source,
     CGScrollEventUnit units, uint32_t wheelCount, int32_t wheel1, ...)
-    CG_AVAILABLE_STARTING(__MAC_10_5, __IPHONE_NA);
+    CG_AVAILABLE_STARTING(10.5);
 
 /* A non-variadic variant version of SLEventCreateScrollWheelEvent. */
 
 CG_EXTERN CGEventRef __nullable CGEventCreateScrollWheelEvent2(
     CGEventSourceRef __nullable source,
     CGScrollEventUnit units, uint32_t wheelCount, int32_t wheel1, int32_t wheel2, int32_t wheel3)
-    CG_AVAILABLE_STARTING(__MAC_10_13, __IPHONE_NA);
+    CG_AVAILABLE_STARTING(10.13);
 
 /* Return a copy of `event'. */
 
 CG_EXTERN CGEventRef __nullable CGEventCreateCopy(CGEventRef __nullable event)
-    CG_AVAILABLE_STARTING(__MAC_10_4, __IPHONE_NA);
+    CG_AVAILABLE_STARTING(10.4);
 
 /* Return an event source created from an existing event.
 
@@ -125,62 +125,62 @@
 
 CG_EXTERN CGEventSourceRef __nullable CGEventCreateSourceFromEvent(
     CGEventRef __nullable event)
-    CG_AVAILABLE_STARTING(__MAC_10_4, __IPHONE_NA);
+    CG_AVAILABLE_STARTING(10.4);
 
 /* Set the event source of an event. */
 
 CG_EXTERN void CGEventSetSource(CGEventRef __nullable event,
     CGEventSourceRef __nullable source)
-    CG_AVAILABLE_STARTING(__MAC_10_4, __IPHONE_NA);
+    CG_AVAILABLE_STARTING(10.4);
 
 /* Return the event type of an event (left mouse down, for example). */
 
 CG_EXTERN CGEventType CGEventGetType(CGEventRef __nullable event)
-    CG_AVAILABLE_STARTING(__MAC_10_4, __IPHONE_NA);
+    CG_AVAILABLE_STARTING(10.4);
 
 /* Set the event type of an event. */
 
 CG_EXTERN void CGEventSetType(CGEventRef __nullable event, CGEventType type)
-    CG_AVAILABLE_STARTING(__MAC_10_4, __IPHONE_NA);
+    CG_AVAILABLE_STARTING(10.4);
 
 /* Return the timestamp of an event. */
 
 CG_EXTERN CGEventTimestamp CGEventGetTimestamp(CGEventRef __nullable event)
-    CG_AVAILABLE_STARTING(__MAC_10_4, __IPHONE_NA);
+    CG_AVAILABLE_STARTING(10.4);
 
 /* Set the timestamp of an event. */
 
 CG_EXTERN void CGEventSetTimestamp(CGEventRef __nullable event,
     CGEventTimestamp timestamp)
-    CG_AVAILABLE_STARTING(__MAC_10_4, __IPHONE_NA);
+    CG_AVAILABLE_STARTING(10.4);
 
 /* Return the location of an event in global display coordinates.
    CGPointZero is returned if event is not a valid CGEventRef. */
 
 CG_EXTERN CGPoint CGEventGetLocation(CGEventRef __nullable event)
-    CG_AVAILABLE_STARTING(__MAC_10_4, __IPHONE_NA);
+    CG_AVAILABLE_STARTING(10.4);
 
 /* Return the location of an event relative to the lower-left corner of the
    main display. CGPointZero is returned if event is not a valid CGEventRef. */
 
 CG_EXTERN CGPoint CGEventGetUnflippedLocation(CGEventRef __nullable event)
-    CG_AVAILABLE_STARTING(__MAC_10_5, __IPHONE_NA);
+    CG_AVAILABLE_STARTING(10.5);
 
 /* Set the location of an event in global display coordinates. */
 
 CG_EXTERN void CGEventSetLocation(CGEventRef __nullable event, CGPoint location)
-    CG_AVAILABLE_STARTING(__MAC_10_4, __IPHONE_NA);
+    CG_AVAILABLE_STARTING(10.4);
 
 /* Return the event flags of an event. (CGEventFlags)0 if event is not a valid 
    CGEventRef. */
 
 CG_EXTERN CGEventFlags CGEventGetFlags(CGEventRef __nullable event)
-    CG_AVAILABLE_STARTING(__MAC_10_4, __IPHONE_NA);
+    CG_AVAILABLE_STARTING(10.4);
 
 /* Set the event flags of an event. */
 
 CG_EXTERN void CGEventSetFlags(CGEventRef __nullable event, CGEventFlags flags)
-    CG_AVAILABLE_STARTING(__MAC_10_4, __IPHONE_NA);
+    CG_AVAILABLE_STARTING(10.4);
 
 /* Return the Unicode string associated with a keyboard event.
 
@@ -191,7 +191,7 @@
 CG_EXTERN void CGEventKeyboardGetUnicodeString(CGEventRef __nullable event,
     UniCharCount maxStringLength, UniCharCount *__nullable actualStringLength,
     UniChar * __nullable unicodeString)
-    CG_AVAILABLE_STARTING(__MAC_10_4, __IPHONE_NA);
+    CG_AVAILABLE_STARTING(10.4);
 
 /* Set the Unicode string associated with a keyboard event.
 
@@ -204,13 +204,13 @@
 
 CG_EXTERN void CGEventKeyboardSetUnicodeString(CGEventRef __nullable event,
     UniCharCount stringLength, const UniChar * __nullable unicodeString)
-    CG_AVAILABLE_STARTING(__MAC_10_4, __IPHONE_NA);
+    CG_AVAILABLE_STARTING(10.4);
 
 /* Return the integer value of a field in an event. */
 
 CG_EXTERN int64_t CGEventGetIntegerValueField(CGEventRef __nullable event,
     CGEventField field)
-    CG_AVAILABLE_STARTING(__MAC_10_4, __IPHONE_NA);
+    CG_AVAILABLE_STARTING(10.4);
 
 /* Set the integer value of a field in an event.
 
@@ -225,7 +225,7 @@
 
 CG_EXTERN void CGEventSetIntegerValueField(CGEventRef __nullable event,
     CGEventField field, int64_t value)
-    CG_AVAILABLE_STARTING(__MAC_10_4, __IPHONE_NA);
+    CG_AVAILABLE_STARTING(10.4);
 
 /* Return the floating-point value of a field in an event.
 
@@ -235,7 +235,7 @@
 
 CG_EXTERN double CGEventGetDoubleValueField(CGEventRef __nullable event,
     CGEventField field)
-    CG_AVAILABLE_STARTING(__MAC_10_4, __IPHONE_NA);
+    CG_AVAILABLE_STARTING(10.4);
 
 /* Set the floating-point value of a field in an event.
 
@@ -249,7 +249,7 @@
 
 CG_EXTERN void CGEventSetDoubleValueField(CGEventRef __nullable event,
     CGEventField field, double value)
-    CG_AVAILABLE_STARTING(__MAC_10_4, __IPHONE_NA);
+    CG_AVAILABLE_STARTING(10.4);
 
 /* Event taps.
 
@@ -297,7 +297,7 @@
     CGEventTapPlacement place, CGEventTapOptions options,
     CGEventMask eventsOfInterest, CGEventTapCallBack callback,
     void * __nullable userInfo)
-    CG_AVAILABLE_STARTING(__MAC_10_4, __IPHONE_NA);
+    CG_AVAILABLE_STARTING(10.4);
 
 /* Create an event tap for a specified process.
 
@@ -310,12 +310,12 @@
     CGEventTapPlacement place, CGEventTapOptions options,
     CGEventMask eventsOfInterest, CGEventTapCallBack callback,
     void *__nullable userInfo)
-    CG_AVAILABLE_STARTING(__MAC_10_4, __IPHONE_NA);
+    CG_AVAILABLE_STARTING(10.4);
 
 CG_EXTERN CFMachPortRef __nullable CGEventTapCreateForPid(pid_t pid,
   CGEventTapPlacement place, CGEventTapOptions options,
   CGEventMask eventsOfInterest, CGEventTapCallBack callback,
-  void * __nullable userInfo) CG_AVAILABLE_STARTING(__MAC_10_11, __IPHONE_NA);
+  void * __nullable userInfo) CG_AVAILABLE_STARTING(10.11);
 
 /* Enable or disable an event tap.
 
@@ -325,12 +325,12 @@
    tap may be re-enabled by calling this function. */
 
 CG_EXTERN void CGEventTapEnable(CFMachPortRef  tap, bool enable)
-    CG_AVAILABLE_STARTING(__MAC_10_4, __IPHONE_NA);
+    CG_AVAILABLE_STARTING(10.4);
 
 /* Return true if `tap' is enabled; false otherwise. */
 
 CG_EXTERN bool CGEventTapIsEnabled(CFMachPortRef  tap)
-    CG_AVAILABLE_STARTING(__MAC_10_4, __IPHONE_NA);
+    CG_AVAILABLE_STARTING(10.4);
 
 /* Post an event from an event tap into the event stream.
 
@@ -342,7 +342,7 @@
 
 CG_EXTERN void CGEventTapPostEvent(CGEventTapProxy __nullable proxy,
     CGEventRef __nullable event)
-    CG_AVAILABLE_STARTING(__MAC_10_4, __IPHONE_NA);
+    CG_AVAILABLE_STARTING(10.4);
 
 /* Post an event into the event stream at a specified location.
 
@@ -351,7 +351,7 @@
    taps. */
 
 CG_EXTERN void CGEventPost(CGEventTapLocation tap, CGEventRef __nullable event)
-    CG_AVAILABLE_STARTING(__MAC_10_4, __IPHONE_NA);
+    CG_AVAILABLE_STARTING(10.4);
 
 /* Post an event into the event stream for a specific application.
 
@@ -367,11 +367,11 @@
 /* DEPRECATED; use CGEventPostToPid instead. */
 CG_EXTERN void CGEventPostToPSN(void * __nullable processSerialNumber,
     CGEventRef __nullable event)
-    CG_AVAILABLE_STARTING(__MAC_10_4, __IPHONE_NA);
+    CG_AVAILABLE_STARTING(10.4);
 
 CG_EXTERN void CGEventPostToPid( pid_t pid,
     CGEventRef __nullable event)
-    CG_AVAILABLE_STARTING(__MAC_10_11, __IPHONE_NA);
+    CG_AVAILABLE_STARTING(10.11);
 
 /* Gets a list of currently installed event taps.
 
@@ -393,7 +393,7 @@
 CG_EXTERN CGError CGGetEventTapList(uint32_t maxNumberOfTaps,
     CGEventTapInformation * __nullable tapList,
     uint32_t * __nullable eventTapCount)
-    CG_AVAILABLE_STARTING(__MAC_10_4, __IPHONE_NA);
+    CG_AVAILABLE_STARTING(10.4);
 
 CF_ASSUME_NONNULL_END
 
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/CoreGraphics.framework/Headers/CGEventSource.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/CoreGraphics.framework/Headers/CGEventSource.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/CoreGraphics.framework/Headers/CGEventSource.h	2018-03-01 01:48:36.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/CoreGraphics.framework/Headers/CGEventSource.h	2018-05-19 01:44:03.000000000 -0700
@@ -50,13 +50,13 @@
 /* Return the CFTypeID for CGEventSourceRefs. */
 
 CG_EXTERN CFTypeID CGEventSourceGetTypeID(void)
-    CG_AVAILABLE_STARTING(__MAC_10_4, __IPHONE_NA);
+    CG_AVAILABLE_STARTING(10.4);
 
 /* Return a Quartz event source created with a specified source state. */
 
 CG_EXTERN CGEventSourceRef __nullable CGEventSourceCreate(
     CGEventSourceStateID stateID)
-    CG_AVAILABLE_STARTING(__MAC_10_4, __IPHONE_NA);
+    CG_AVAILABLE_STARTING(10.4);
 
 /* Return the keyboard type to be used with a Quartz event source.
    Result of CGSDefaultKeyboardID() is returned if source is not a valid
@@ -64,13 +64,13 @@
 
 CG_EXTERN CGEventSourceKeyboardType CGEventSourceGetKeyboardType(
     CGEventSourceRef __nullable source)
-    CG_AVAILABLE_STARTING(__MAC_10_4, __IPHONE_NA);
+    CG_AVAILABLE_STARTING(10.4);
 
 /* Set the keyboard type to be used with a Quartz event source. */
 
 CG_EXTERN void CGEventSourceSetKeyboardType(CGEventSourceRef __nullable source,
     CGEventSourceKeyboardType keyboardType)
-    CG_AVAILABLE_STARTING(__MAC_10_4, __IPHONE_NA);
+    CG_AVAILABLE_STARTING(10.4);
 
 /* Return the scale of pixels per line in a scrolling event source.
 
@@ -83,7 +83,7 @@
 
 CG_EXTERN double CGEventSourceGetPixelsPerLine(
     CGEventSourceRef __nullable source)
-    CG_AVAILABLE_STARTING(__MAC_10_5, __IPHONE_NA);
+    CG_AVAILABLE_STARTING(10.5);
 
 /* Set the scale of pixels per line in a scrolling event source.
 
@@ -96,7 +96,7 @@
 
 CG_EXTERN void CGEventSourceSetPixelsPerLine(CGEventSourceRef __nullable source,
     double pixelsPerLine)
-    CG_AVAILABLE_STARTING(__MAC_10_5, __IPHONE_NA);
+    CG_AVAILABLE_STARTING(10.5);
 
 /* Return the source state associated with a Quartz event source.
 
@@ -111,27 +111,27 @@
 
 CG_EXTERN CGEventSourceStateID CGEventSourceGetSourceStateID(
     CGEventSourceRef __nullable source)
-    CG_AVAILABLE_STARTING(__MAC_10_4, __IPHONE_NA);
+    CG_AVAILABLE_STARTING(10.4);
 
 /* Return a Boolean value indicating the current button state of a Quartz
    event source. If true, the button is down; if false, the button is up. */
 
 CG_EXTERN bool CGEventSourceButtonState(CGEventSourceStateID stateID,
     CGMouseButton button)
-    CG_AVAILABLE_STARTING(__MAC_10_4, __IPHONE_NA);
+    CG_AVAILABLE_STARTING(10.4);
 
 /* Return a Boolean value indicating the current keyboard state of a Quartz
    event source. If true, the key is down; if false, the key is up. */
 
 CG_EXTERN bool CGEventSourceKeyState(CGEventSourceStateID stateID,
     CGKeyCode key)
-    CG_AVAILABLE_STARTING(__MAC_10_4, __IPHONE_NA);
+    CG_AVAILABLE_STARTING(10.4);
 
 /* Return the current flags of a Quartz event source. If true, the key is
    down; if false, the key is up. */
 
 CG_EXTERN CGEventFlags CGEventSourceFlagsState(CGEventSourceStateID stateID)
-    CG_AVAILABLE_STARTING(__MAC_10_4, __IPHONE_NA);
+    CG_AVAILABLE_STARTING(10.4);
 
 /* Return the elapsed time since the last event for a Quartz event source.
 
@@ -140,7 +140,7 @@
 
 CG_EXTERN CFTimeInterval CGEventSourceSecondsSinceLastEventType(
     CGEventSourceStateID stateID, CGEventType eventType)
-    CG_AVAILABLE_STARTING(__MAC_10_4, __IPHONE_NA);
+    CG_AVAILABLE_STARTING(10.4);
 
 /* Return a count of events of a given type seen since the Window Server
    started.
@@ -158,7 +158,7 @@
 
 CG_EXTERN uint32_t CGEventSourceCounterForEventType(CGEventSourceStateID
     stateID, CGEventType eventType)
-    CG_AVAILABLE_STARTING(__MAC_10_4, __IPHONE_NA);
+    CG_AVAILABLE_STARTING(10.4);
 
 /* Set the 64-bit user-specified data for a Quartz event source.
 
@@ -169,7 +169,7 @@
 
 CG_EXTERN void CGEventSourceSetUserData(CGEventSourceRef __nullable source,
     int64_t userData)
-    CG_AVAILABLE_STARTING(__MAC_10_4, __IPHONE_NA);
+    CG_AVAILABLE_STARTING(10.4);
 
 /* Return the 64-bit user-specified data for a Quartz event source.
 
@@ -180,7 +180,7 @@
    source. */
 
 CG_EXTERN int64_t CGEventSourceGetUserData(CGEventSourceRef __nullable source)
-    CG_AVAILABLE_STARTING(__MAC_10_4, __IPHONE_NA);
+    CG_AVAILABLE_STARTING(10.4);
 
 /* Set the mask that indicates which classes of local hardware events are
    enabled during event suppression.
@@ -203,7 +203,7 @@
 CG_EXTERN void CGEventSourceSetLocalEventsFilterDuringSuppressionState(
     CGEventSourceRef __nullable source, CGEventFilterMask filter,
     CGEventSuppressionState state)
-    CG_AVAILABLE_STARTING(__MAC_10_4, __IPHONE_NA);
+    CG_AVAILABLE_STARTING(10.4);
 
 
 /* Return the mask that indicates which classes of local hardware events are
@@ -223,7 +223,7 @@
 CG_EXTERN CGEventFilterMask
     CGEventSourceGetLocalEventsFilterDuringSuppressionState(
     CGEventSourceRef __nullable source, CGEventSuppressionState state)
-    CG_AVAILABLE_STARTING(__MAC_10_4, __IPHONE_NA);
+    CG_AVAILABLE_STARTING(10.4);
 
 /* Set the interval that local hardware events may be suppressed following
    the posting of a Quartz event.
@@ -235,7 +235,7 @@
 
 CG_EXTERN void CGEventSourceSetLocalEventsSuppressionInterval(
     CGEventSourceRef __nullable source, CFTimeInterval seconds)
-    CG_AVAILABLE_STARTING(__MAC_10_4, __IPHONE_NA);
+    CG_AVAILABLE_STARTING(10.4);
 
 /* Return the interval that local hardware events may be suppressed
    following the posting of a Quartz event.
@@ -244,7 +244,7 @@
 
 CG_EXTERN CFTimeInterval CGEventSourceGetLocalEventsSuppressionInterval(
     CGEventSourceRef __nullable source)
-    CG_AVAILABLE_STARTING(__MAC_10_4, __IPHONE_NA);
+    CG_AVAILABLE_STARTING(10.4);
 
 CF_ASSUME_NONNULL_END
 
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/CoreGraphics.framework/Headers/CGFont.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/CoreGraphics.framework/Headers/CGFont.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/CoreGraphics.framework/Headers/CGFont.h	2018-04-27 19:11:46.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/CoreGraphics.framework/Headers/CGFont.h	2018-05-31 01:40:24.000000000 -0700
@@ -55,7 +55,7 @@
 /* Return the CFTypeID for CGFontRefs. */
 
 CG_EXTERN CFTypeID CGFontGetTypeID(void)
-    CG_AVAILABLE_STARTING(__MAC_10_2, __IPHONE_2_0);
+    CG_AVAILABLE_STARTING(10.2, 2.0);
 
 /* Create a CGFontRef using `platformFontReference', a pointer to a
    platform-specific font reference. For MacOS X, `platformFontReference'
@@ -63,15 +63,14 @@
 
 CG_EXTERN CGFontRef __nullable CGFontCreateWithPlatformFont(
     void * cg_nullable platformFontReference)
-    CG_AVAILABLE_BUT_DEPRECATED(__MAC_10_0, __MAC_10_6,
-                                __IPHONE_NA, __IPHONE_NA);
+    CG_AVAILABLE_BUT_DEPRECATED(10.0, 10.6) CG_UNAVAILABLE_EMBEDDED;
 
 /* Return the font defined by the data provided by `provider', or NULL if
    the font can't be created. */
 
 CG_EXTERN CGFontRef cg_nullable CGFontCreateWithDataProvider(
     CGDataProviderRef cg_nullable provider)
-    CG_AVAILABLE_STARTING(__MAC_10_5, __IPHONE_2_0);
+    CG_AVAILABLE_STARTING(10.5, 2.0);
 
 /* Return the font identified by `name', corresponding to the font's
    PostScript name or its full name, or NULL if the font can't be
@@ -79,7 +78,7 @@
 
 CG_EXTERN CGFontRef __nullable CGFontCreateWithFontName(
     CFStringRef cg_nullable name)
-    CG_AVAILABLE_STARTING(__MAC_10_5, __IPHONE_2_0);
+    CG_AVAILABLE_STARTING(10.5, 2.0);
 
 /* Return a font based on `font' with the variation specification dictionary
    `variations' applied to `font'. A variation specification dictionary
@@ -91,93 +90,93 @@
 
 CG_EXTERN CGFontRef __nullable CGFontCreateCopyWithVariations(
     CGFontRef cg_nullable font, CFDictionaryRef __nullable variations)
-    CG_AVAILABLE_STARTING(__MAC_10_4, __IPHONE_2_0);
+    CG_AVAILABLE_STARTING(10.4, 2.0);
 
 /* Equivalent to `CFRetain(font)', except it doesn't crash (as CFRetain
    does) if `font' is NULL. */
 
 CG_EXTERN CGFontRef cg_nullable CGFontRetain(CGFontRef cg_nullable font)
-    CG_AVAILABLE_STARTING(__MAC_10_0, __IPHONE_2_0);
+    CG_AVAILABLE_STARTING(10.0, 2.0);
 
 /* Equivalent to `CFRelease(font)', except it doesn't crash (as CFRelease
    does) if `font' is NULL. */
 
 CG_EXTERN void CGFontRelease(CGFontRef cg_nullable font)
-    CG_AVAILABLE_STARTING(__MAC_10_0, __IPHONE_2_0);
+    CG_AVAILABLE_STARTING(10.0, 2.0);
 
 /* Return the number of glyphs in `font'. */
 
 CG_EXTERN size_t CGFontGetNumberOfGlyphs(CGFontRef cg_nullable font)
-    CG_AVAILABLE_STARTING(__MAC_10_0, __IPHONE_2_0);
+    CG_AVAILABLE_STARTING(10.0, 2.0);
 
 /* Return the glyph space units/em for `font'. */
 
 CG_EXTERN int CGFontGetUnitsPerEm(CGFontRef cg_nullable font)
-    CG_AVAILABLE_STARTING(__MAC_10_0, __IPHONE_2_0);
+    CG_AVAILABLE_STARTING(10.0, 2.0);
 
 /* Return the PostScript name of `font'. */
 
 CG_EXTERN CFStringRef __nullable CGFontCopyPostScriptName(CGFontRef cg_nullable font)
-    CG_AVAILABLE_STARTING(__MAC_10_4, __IPHONE_2_0);
+    CG_AVAILABLE_STARTING(10.4, 2.0);
 
 /* Return the "full name" of `font'. */
 
 CG_EXTERN CFStringRef __nullable CGFontCopyFullName(CGFontRef cg_nullable font)
-    CG_AVAILABLE_STARTING(__MAC_10_5, __IPHONE_2_0);
+    CG_AVAILABLE_STARTING(10.5, 2.0);
 
 /* Return the ascent of `font'. The ascent is the maximum distance above the
    baseline of glyphs in a font. The value is specified in glyph space
    units. */
 
 CG_EXTERN int CGFontGetAscent(CGFontRef cg_nullable font)
-    CG_AVAILABLE_STARTING(__MAC_10_5, __IPHONE_2_0);
+    CG_AVAILABLE_STARTING(10.5, 2.0);
 
 /* Return the descent of `font'. The descent is the maximum distance below
    the baseline of glyphs in a font. The value is specified in glyph space
    units. */
 
 CG_EXTERN int CGFontGetDescent(CGFontRef cg_nullable font)
-    CG_AVAILABLE_STARTING(__MAC_10_5, __IPHONE_2_0);
+    CG_AVAILABLE_STARTING(10.5, 2.0);
 
 /* Return the leading of `font'. The leading is the spacing between
    consecutive lines of text in a font. The value is specified in glyph
    space units. */
 
 CG_EXTERN int CGFontGetLeading(CGFontRef cg_nullable font)
-    CG_AVAILABLE_STARTING(__MAC_10_5, __IPHONE_2_0);
+    CG_AVAILABLE_STARTING(10.5, 2.0);
 
 /* Return the cap height of `font'. The cap height is the distance above the
    baseline of the top of flat capital letters of glyphs in a font. The
    value is specified in glyph space units. */
 
 CG_EXTERN int CGFontGetCapHeight(CGFontRef cg_nullable font)
-    CG_AVAILABLE_STARTING(__MAC_10_5, __IPHONE_2_0);
+    CG_AVAILABLE_STARTING(10.5, 2.0);
 
 /* Return the x-height of `font'. The x-height is the distance above the
    baseline of the top of flat, non-ascending lowercase letters (such as
    "x") of glyphs in a font. The value is specified in glyph space units. */
 
 CG_EXTERN int CGFontGetXHeight(CGFontRef cg_nullable font)
-    CG_AVAILABLE_STARTING(__MAC_10_5, __IPHONE_2_0);
+    CG_AVAILABLE_STARTING(10.5, 2.0);
 
 /* Return the font bounding box of `font'. The font bounding box is the
    union of all of the bounding boxes for all the glyphs in a font. The
    value is specified in glyph space units. */
 
 CG_EXTERN CGRect CGFontGetFontBBox(CGFontRef cg_nullable font)
-    CG_AVAILABLE_STARTING(__MAC_10_5, __IPHONE_2_0);
+    CG_AVAILABLE_STARTING(10.5, 2.0);
 
 /* Return the italic angle of `font', measured in degrees counter-clockwise
    from the vertical. */
 
 CG_EXTERN CGFloat CGFontGetItalicAngle(CGFontRef cg_nullable font)
-    CG_AVAILABLE_STARTING(__MAC_10_5, __IPHONE_2_0);
+    CG_AVAILABLE_STARTING(10.5, 2.0);
 
 /* Return the thickness of the dominant vertical stems of glyphs in `font'.
    The value is specified in glyph space units. */
 
 CG_EXTERN CGFloat CGFontGetStemV(CGFontRef cg_nullable font)
-    CG_AVAILABLE_STARTING(__MAC_10_5, __IPHONE_2_0);
+    CG_AVAILABLE_STARTING(10.5, 2.0);
 
 /* Return an array of the variation axis dictionaries for `font'. Each
    variation axis dictionary contains values for the variation axis keys
@@ -185,7 +184,7 @@
    variations. */
 
 CG_EXTERN CFArrayRef __nullable CGFontCopyVariationAxes(CGFontRef cg_nullable font)
-    CG_AVAILABLE_STARTING(__MAC_10_4, __IPHONE_2_0);
+    CG_AVAILABLE_STARTING(10.4, 2.0);
 
 /* Return the variation specification dictionary from `font'. This
    dictionary contains keys corresponding the variation axis names of the
@@ -195,7 +194,7 @@
    variations. */
 
 CG_EXTERN CFDictionaryRef __nullable CGFontCopyVariations(CGFontRef cg_nullable font)
-    CG_AVAILABLE_STARTING(__MAC_10_4, __IPHONE_2_0);
+    CG_AVAILABLE_STARTING(10.4, 2.0);
 
 /* Get the advance of each glyph in `glyphs', an array of `count' glyphs,
    and return it in the corresponding entry of `advances', an array of
@@ -204,7 +203,7 @@
 
 CG_EXTERN bool CGFontGetGlyphAdvances(CGFontRef cg_nullable font,
     const CGGlyph *  glyphs, size_t count, int *  advances)
-    CG_AVAILABLE_STARTING(__MAC_10_0, __IPHONE_2_0);
+    CG_AVAILABLE_STARTING(10.0, 2.0);
 
 /* Get the bounding box of each glyph in `glyphs', an array of `count'
    glyphs, and return it in the corresponding entry of `bboxes', an array of
@@ -214,28 +213,28 @@
 
 CG_EXTERN bool CGFontGetGlyphBBoxes(CGFontRef cg_nullable font,
     const CGGlyph *  glyphs, size_t count, CGRect *  bboxes)
-    CG_AVAILABLE_STARTING(__MAC_10_5, __IPHONE_2_0);
+    CG_AVAILABLE_STARTING(10.5, 2.0);
 
 /* Return the glyph associated with `name' in `font'. If `name' isn't found
    in the font, return 0. */
 
 CG_EXTERN CGGlyph CGFontGetGlyphWithGlyphName(
     CGFontRef cg_nullable font, CFStringRef cg_nullable name)
-    CG_AVAILABLE_STARTING(__MAC_10_5, __IPHONE_2_0);
+    CG_AVAILABLE_STARTING(10.5, 2.0);
 
 /* Return the glyph name of `glyph' in `font', or NULL if `glyph' does not
    appear in `font'. */
 
 CG_EXTERN CFStringRef __nullable CGFontCopyGlyphNameForGlyph(
     CGFontRef cg_nullable font, CGGlyph glyph)
-    CG_AVAILABLE_STARTING(__MAC_10_5, __IPHONE_2_0);
+    CG_AVAILABLE_STARTING(10.5, 2.0);
 
 /* Return true if a subset in the PostScript format `format' can be created
    for `font'; false otherwise. */
 
 CG_EXTERN bool CGFontCanCreatePostScriptSubset(CGFontRef cg_nullable font,
     CGFontPostScriptFormat format)
-    CG_AVAILABLE_STARTING(__MAC_10_4, __IPHONE_2_0);
+    CG_AVAILABLE_STARTING(10.4, 2.0);
 
 /* Create a subset of `font' named `subsetName' in the PostScript format
    `format'. The subset will contain the glyphs specified by `glyphs', an
@@ -245,29 +244,29 @@
 CG_EXTERN CFDataRef __nullable CGFontCreatePostScriptSubset(
     CGFontRef cg_nullable font, CFStringRef cg_nullable subsetName,
     CGFontPostScriptFormat format, const CGGlyph * __nullable glyphs,
-    size_t count, const CGGlyph encoding[CG_NONNULL_ARRAY 256])
-    CG_AVAILABLE_STARTING(__MAC_10_4, __IPHONE_2_0);
+    size_t count, const CGGlyph encoding[CG_NULLABLE_ARRAY 256])
+    CG_AVAILABLE_STARTING(10.4, 2.0);
 
 /* Return a PostScript encoding of `font' containing glyphs in
    `encoding'. */
 
 CG_EXTERN CFDataRef __nullable CGFontCreatePostScriptEncoding(
-    CGFontRef cg_nullable font, const CGGlyph encoding[CG_NONNULL_ARRAY 256])
-    CG_AVAILABLE_STARTING(__MAC_10_4, __IPHONE_2_0);
+    CGFontRef cg_nullable font, const CGGlyph encoding[CG_NULLABLE_ARRAY 256])
+    CG_AVAILABLE_STARTING(10.4, 2.0);
 
 /* Return an array of font table tags in `font'. Each entry in the array is
    a four-byte value representing a single TrueType or OpenType font table
    tag. */
 
 CG_EXTERN CFArrayRef __nullable CGFontCopyTableTags(CGFontRef cg_nullable font)
-    CG_AVAILABLE_STARTING(__MAC_10_5, __IPHONE_2_0);
+    CG_AVAILABLE_STARTING(10.5, 2.0);
 
 /* Return the table in `font' corresponding to `tag', or NULL if no such
    table exists. */
 
 CG_EXTERN CFDataRef __nullable CGFontCopyTableForTag(
     CGFontRef cg_nullable font, uint32_t tag)
-    CG_AVAILABLE_STARTING(__MAC_10_5, __IPHONE_2_0);
+    CG_AVAILABLE_STARTING(10.5, 2.0);
 
 /*** Keys for the font variation axis dictionary. ***/
 
@@ -276,28 +275,28 @@
    the name of the variation axis. */
 
 CG_EXTERN const CFStringRef  kCGFontVariationAxisName
-    CG_AVAILABLE_STARTING(__MAC_10_4, __IPHONE_2_0);
+    CG_AVAILABLE_STARTING(10.4, 2.0);
 
 /* The key used to obtain the minimum variation axis value from a variation
    axis dictionary. The value obtained with this key is a CFNumberRef
    specifying the minimum value of the variation axis. */
 
 CG_EXTERN const CFStringRef  kCGFontVariationAxisMinValue
-    CG_AVAILABLE_STARTING(__MAC_10_4, __IPHONE_2_0);
+    CG_AVAILABLE_STARTING(10.4, 2.0);
 
 /* The key used to obtain the maximum variation axis value from a variation
    axis dictionary. The value obtained with this key is a CFNumberRef
    specifying the maximum value of the variation axis. */
 
 CG_EXTERN const CFStringRef  kCGFontVariationAxisMaxValue
-    CG_AVAILABLE_STARTING(__MAC_10_4, __IPHONE_2_0);
+    CG_AVAILABLE_STARTING(10.4, 2.0);
 
 /* The key used to obtain the default variation axis value from a variation
    axis dictionary. The value obtained with this key is a CFNumberRef
    specifying the default value of the variation axis. */
 
 CG_EXTERN const CFStringRef  kCGFontVariationAxisDefaultValue
-    CG_AVAILABLE_STARTING(__MAC_10_4, __IPHONE_2_0);
+    CG_AVAILABLE_STARTING(10.4, 2.0);
 
 /* Obsolete; don't use these. */
 
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/CoreGraphics.framework/Headers/CGFunction.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/CoreGraphics.framework/Headers/CGFunction.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/CoreGraphics.framework/Headers/CGFunction.h	2018-04-25 16:02:39.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/CoreGraphics.framework/Headers/CGFunction.h	2018-05-19 01:44:03.000000000 -0700
@@ -52,7 +52,7 @@
 /* Return the CFTypeID for CGFunctionRefs. */
 
 CG_EXTERN CFTypeID CGFunctionGetTypeID(void)
-    CG_AVAILABLE_STARTING(__MAC_10_2, __IPHONE_2_0);
+    CG_AVAILABLE_STARTING(10.2, 2.0);
 
 /* Create a CGFunction using `callbacks' to evaluate the function. `info' is
    passed to each of the callback functions. `domainDimension' is the number
@@ -84,20 +84,20 @@
     size_t domainDimension, const CGFloat *__nullable domain,
     size_t rangeDimension, const CGFloat * __nullable range,
     const CGFunctionCallbacks * cg_nullable callbacks)
-    CG_AVAILABLE_STARTING(__MAC_10_2, __IPHONE_2_0);
+    CG_AVAILABLE_STARTING(10.2, 2.0);
 
 /* Equivalent to `CFRetain(function)', except it doesn't crash (as CFRetain
    does) if `function' is NULL. */
 
 CG_EXTERN CGFunctionRef cg_nullable CGFunctionRetain(
     CGFunctionRef cg_nullable function)
-    CG_AVAILABLE_STARTING(__MAC_10_2, __IPHONE_2_0);
+    CG_AVAILABLE_STARTING(10.2, 2.0);
 
 /* Equivalent to `CFRelease(function)', except it doesn't crash (as
    CFRelease does) if `function' is NULL. */
 
 CG_EXTERN void CGFunctionRelease(CGFunctionRef cg_nullable function)
-    CG_AVAILABLE_STARTING(__MAC_10_2, __IPHONE_2_0);
+    CG_AVAILABLE_STARTING(10.2, 2.0);
 
 CF_ASSUME_NONNULL_END
 
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/CoreGraphics.framework/Headers/CGGeometry.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/CoreGraphics.framework/Headers/CGGeometry.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/CoreGraphics.framework/Headers/CGGeometry.h	2018-03-13 23:53:07.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/CoreGraphics.framework/Headers/CGGeometry.h	2018-05-31 01:39:40.000000000 -0700
@@ -58,29 +58,29 @@
 /* The "zero" point -- equivalent to CGPointMake(0, 0). */ 
 
 CG_EXTERN const CGPoint CGPointZero
-      CG_AVAILABLE_STARTING(__MAC_10_0, __IPHONE_2_0);
+      CG_AVAILABLE_STARTING(10.0, 2.0);
 
 /* The "zero" size -- equivalent to CGSizeMake(0, 0). */ 
 
 CG_EXTERN const CGSize CGSizeZero
-    CG_AVAILABLE_STARTING(__MAC_10_0, __IPHONE_2_0);
+    CG_AVAILABLE_STARTING(10.0, 2.0);
 
 /* The "zero" rectangle -- equivalent to CGRectMake(0, 0, 0, 0). */ 
 
 CG_EXTERN const CGRect CGRectZero
-    CG_AVAILABLE_STARTING(__MAC_10_0, __IPHONE_2_0);
+    CG_AVAILABLE_STARTING(10.0, 2.0);
 
 /* The "empty" rect. This is the rectangle returned when, for example, we
    intersect two disjoint rectangles. Note that the null rect is not the
    same as the zero rect. */
 
 CG_EXTERN const CGRect CGRectNull
-    CG_AVAILABLE_STARTING(__MAC_10_0, __IPHONE_2_0);
+    CG_AVAILABLE_STARTING(10.0, 2.0);
 
 /* The infinite rectangle. */
 
 CG_EXTERN const CGRect CGRectInfinite
-    CG_AVAILABLE_STARTING(__MAC_10_4, __IPHONE_2_0);
+    CG_AVAILABLE_STARTING(10.4, 2.0);
 
 /* Make a point from `(x, y)'. */
 
@@ -102,106 +102,106 @@
 /* Return the leftmost x-value of `rect'. */
 
 CG_EXTERN CGFloat CGRectGetMinX(CGRect rect)
-    CG_AVAILABLE_STARTING(__MAC_10_0, __IPHONE_2_0);
+    CG_AVAILABLE_STARTING(10.0, 2.0);
 
 /* Return the midpoint x-value of `rect'. */
 
 CG_EXTERN CGFloat CGRectGetMidX(CGRect rect)
-    CG_AVAILABLE_STARTING(__MAC_10_0, __IPHONE_2_0);
+    CG_AVAILABLE_STARTING(10.0, 2.0);
 
 /* Return the rightmost x-value of `rect'. */
 
 CG_EXTERN CGFloat CGRectGetMaxX(CGRect rect)
-    CG_AVAILABLE_STARTING(__MAC_10_0, __IPHONE_2_0);
+    CG_AVAILABLE_STARTING(10.0, 2.0);
 
 /* Return the bottommost y-value of `rect'. */
 
 CG_EXTERN CGFloat CGRectGetMinY(CGRect rect)
-    CG_AVAILABLE_STARTING(__MAC_10_0, __IPHONE_2_0);
+    CG_AVAILABLE_STARTING(10.0, 2.0);
 
 /* Return the midpoint y-value of `rect'. */
 
 CG_EXTERN CGFloat CGRectGetMidY(CGRect rect)
-    CG_AVAILABLE_STARTING(__MAC_10_0, __IPHONE_2_0);
+    CG_AVAILABLE_STARTING(10.0, 2.0);
 
 /* Return the topmost y-value of `rect'. */
 
 CG_EXTERN CGFloat CGRectGetMaxY(CGRect rect)
-    CG_AVAILABLE_STARTING(__MAC_10_0, __IPHONE_2_0);
+    CG_AVAILABLE_STARTING(10.0, 2.0);
 
 /* Return the width of `rect'. */
 
 CG_EXTERN CGFloat CGRectGetWidth(CGRect rect)
-    CG_AVAILABLE_STARTING(__MAC_10_0, __IPHONE_2_0);
+    CG_AVAILABLE_STARTING(10.0, 2.0);
 
 /* Return the height of `rect'. */
 
 CG_EXTERN CGFloat CGRectGetHeight(CGRect rect)
-    CG_AVAILABLE_STARTING(__MAC_10_0, __IPHONE_2_0);
+    CG_AVAILABLE_STARTING(10.0, 2.0);
 
 /* Return true if `point1' and `point2' are the same, false otherwise. */
 
 CG_EXTERN bool CGPointEqualToPoint(CGPoint point1, CGPoint point2)
-    CG_AVAILABLE_STARTING(__MAC_10_0, __IPHONE_2_0);
+    CG_AVAILABLE_STARTING(10.0, 2.0);
 
 /* Return true if `size1' and `size2' are the same, false otherwise. */
 
 CG_EXTERN bool CGSizeEqualToSize(CGSize size1, CGSize size2)
-    CG_AVAILABLE_STARTING(__MAC_10_0, __IPHONE_2_0);
+    CG_AVAILABLE_STARTING(10.0, 2.0);
 
 /* Return true if `rect1' and `rect2' are the same, false otherwise. */
 
 CG_EXTERN bool CGRectEqualToRect(CGRect rect1, CGRect rect2)
-    CG_AVAILABLE_STARTING(__MAC_10_0, __IPHONE_2_0);
+    CG_AVAILABLE_STARTING(10.0, 2.0);
 
 /* Standardize `rect' -- i.e., convert it to an equivalent rect which has
    positive width and height. */
 
 CG_EXTERN CGRect CGRectStandardize(CGRect rect)
-    CG_AVAILABLE_STARTING(__MAC_10_0, __IPHONE_2_0);
+    CG_AVAILABLE_STARTING(10.0, 2.0);
 
 /* Return true if `rect' is empty (that is, if it has zero width or height),
    false otherwise. A null rect is defined to be empty. */
 
 CG_EXTERN bool CGRectIsEmpty(CGRect rect)
-    CG_AVAILABLE_STARTING(__MAC_10_0, __IPHONE_2_0);
+    CG_AVAILABLE_STARTING(10.0, 2.0);
 
 /* Return true if `rect' is the null rectangle, false otherwise. */
 
 CG_EXTERN bool CGRectIsNull(CGRect rect)
-    CG_AVAILABLE_STARTING(__MAC_10_0, __IPHONE_2_0);
+    CG_AVAILABLE_STARTING(10.0, 2.0);
 
 /* Return true if `rect' is the infinite rectangle, false otherwise. */
 
 CG_EXTERN bool CGRectIsInfinite(CGRect rect)
-    CG_AVAILABLE_STARTING(__MAC_10_4, __IPHONE_2_0);
+    CG_AVAILABLE_STARTING(10.4, 2.0);
 
 /* Inset `rect' by `(dx, dy)' -- i.e., offset its origin by `(dx, dy)', and
    decrease its size by `(2*dx, 2*dy)'. */
 
 CG_EXTERN CGRect CGRectInset(CGRect rect, CGFloat dx, CGFloat dy)
-    CG_AVAILABLE_STARTING(__MAC_10_0, __IPHONE_2_0);
+    CG_AVAILABLE_STARTING(10.0, 2.0);
 
 /* Expand `rect' to the smallest rect containing it with integral origin and
    size. */
 
 CG_EXTERN CGRect CGRectIntegral(CGRect rect)
-    CG_AVAILABLE_STARTING(__MAC_10_0, __IPHONE_2_0);
+    CG_AVAILABLE_STARTING(10.0, 2.0);
 
 /* Return the union of `r1' and `r2'. */
 
 CG_EXTERN CGRect CGRectUnion(CGRect r1, CGRect r2)
-    CG_AVAILABLE_STARTING(__MAC_10_0, __IPHONE_2_0);
+    CG_AVAILABLE_STARTING(10.0, 2.0);
 
 /* Return the intersection of `r1' and `r2'. This may return a null rect. */
 
 CG_EXTERN CGRect CGRectIntersection(CGRect r1, CGRect r2)
-    CG_AVAILABLE_STARTING(__MAC_10_0, __IPHONE_2_0);
+    CG_AVAILABLE_STARTING(10.0, 2.0);
 
 /* Offset `rect' by `(dx, dy)'. */
 
 CG_EXTERN CGRect CGRectOffset(CGRect rect, CGFloat dx, CGFloat dy)
-    CG_AVAILABLE_STARTING(__MAC_10_0, __IPHONE_2_0);
+    CG_AVAILABLE_STARTING(10.0, 2.0);
 
 /* Make two new rectangles, `slice' and `remainder', by dividing `rect' with
    a line that's parallel to one of its sides, specified by `edge' -- either
@@ -211,26 +211,26 @@
 
 CG_EXTERN void CGRectDivide(CGRect rect, CGRect *  slice,
     CGRect *  remainder, CGFloat amount, CGRectEdge edge)
-    CG_AVAILABLE_STARTING(__MAC_10_0, __IPHONE_2_0);
+    CG_AVAILABLE_STARTING(10.0, 2.0);
 
 /* Return true if `point' is contained in `rect', false otherwise. */
 
 CG_EXTERN bool CGRectContainsPoint(CGRect rect, CGPoint point)
-    CG_AVAILABLE_STARTING(__MAC_10_0, __IPHONE_2_0);
+    CG_AVAILABLE_STARTING(10.0, 2.0);
 
 /* Return true if `rect2' is contained in `rect1', false otherwise. `rect2'
    is contained in `rect1' if the union of `rect1' and `rect2' is equal to
    `rect1'. */
 
 CG_EXTERN bool CGRectContainsRect(CGRect rect1, CGRect rect2)
-    CG_AVAILABLE_STARTING(__MAC_10_0, __IPHONE_2_0);
+    CG_AVAILABLE_STARTING(10.0, 2.0);
 
 /* Return true if `rect1' intersects `rect2', false otherwise. `rect1'
    intersects `rect2' if the intersection of `rect1' and `rect2' is not the
    null rect. */
 
 CG_EXTERN bool CGRectIntersectsRect(CGRect rect1, CGRect rect2)
-    CG_AVAILABLE_STARTING(__MAC_10_0, __IPHONE_2_0);
+    CG_AVAILABLE_STARTING(10.0, 2.0);
 
 /*** Persistent representations. ***/
 
@@ -238,7 +238,7 @@
 
 CG_EXTERN CFDictionaryRef  CGPointCreateDictionaryRepresentation(
     CGPoint point)
-    CG_AVAILABLE_STARTING(__MAC_10_5, __IPHONE_2_0);
+    CG_AVAILABLE_STARTING(10.5, 2.0);
 
 /* Make a CGPoint from the contents of `dict' (presumably returned earlier
    from `CGPointCreateDictionaryRepresentation') and store the value in
@@ -246,12 +246,12 @@
 
 CG_EXTERN bool CGPointMakeWithDictionaryRepresentation(
     CFDictionaryRef cg_nullable dict, CGPoint * cg_nullable point)
-    CG_AVAILABLE_STARTING(__MAC_10_5, __IPHONE_2_0);
+    CG_AVAILABLE_STARTING(10.5, 2.0);
 
 /* Return a dictionary representation of `size'. */
 
 CG_EXTERN CFDictionaryRef  CGSizeCreateDictionaryRepresentation(CGSize size)
-    CG_AVAILABLE_STARTING(__MAC_10_5, __IPHONE_2_0);
+    CG_AVAILABLE_STARTING(10.5, 2.0);
 
 /* Make a CGSize from the contents of `dict' (presumably returned earlier
    from `CGSizeCreateDictionaryRepresentation') and store the value in
@@ -259,12 +259,12 @@
 
 CG_EXTERN bool CGSizeMakeWithDictionaryRepresentation(
     CFDictionaryRef cg_nullable dict, CGSize * cg_nullable size)
-    CG_AVAILABLE_STARTING(__MAC_10_5, __IPHONE_2_0);
+    CG_AVAILABLE_STARTING(10.5, 2.0);
 
 /* Return a dictionary representation of `rect'. */
 
 CG_EXTERN CFDictionaryRef  CGRectCreateDictionaryRepresentation(CGRect)
-    CG_AVAILABLE_STARTING(__MAC_10_5, __IPHONE_2_0);
+    CG_AVAILABLE_STARTING(10.5, 2.0);
 
 /* Make a CGRect from the contents of `dict' (presumably returned earlier
    from `CGRectCreateDictionaryRepresentation') and store the value in
@@ -272,7 +272,7 @@
 
 CG_EXTERN bool CGRectMakeWithDictionaryRepresentation(
     CFDictionaryRef cg_nullable dict, CGRect * cg_nullable rect)
-    CG_AVAILABLE_STARTING(__MAC_10_5, __IPHONE_2_0);
+    CG_AVAILABLE_STARTING(10.5, 2.0);
 
 /*** Definitions of inline functions. ***/
 
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/CoreGraphics.framework/Headers/CGGradient.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/CoreGraphics.framework/Headers/CGGradient.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/CoreGraphics.framework/Headers/CGGradient.h	2018-04-25 16:32:40.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/CoreGraphics.framework/Headers/CGGradient.h	2018-05-30 21:11:22.000000000 -0700
@@ -37,7 +37,7 @@
 /* Return the CFTypeID for CGGradients. */
 
 CG_EXTERN CFTypeID CGGradientGetTypeID(void)
-    CG_AVAILABLE_STARTING(__MAC_10_5, __IPHONE_2_0);
+    CG_AVAILABLE_STARTING(10.5, 2.0);
 
 /* Creates a gradient by pairing the color components provided in
    `components' with locations provided in `locations'. If `locations' is
@@ -55,7 +55,7 @@
 CG_EXTERN CGGradientRef __nullable CGGradientCreateWithColorComponents(
     CGColorSpaceRef cg_nullable space, const CGFloat * cg_nullable components,
     const CGFloat * __nullable locations, size_t count)
-    CG_AVAILABLE_STARTING(__MAC_10_5, __IPHONE_2_0);
+    CG_AVAILABLE_STARTING(10.5, 2.0);
 
 /* Creates a gradient by pairing the colors provided in `colors' with the
    locations provided in `locations'. `colors' should be a non-empty array
@@ -76,20 +76,20 @@
 CG_EXTERN CGGradientRef __nullable CGGradientCreateWithColors(
     CGColorSpaceRef __nullable space, CFArrayRef cg_nullable colors,
     const CGFloat * __nullable locations)
-    CG_AVAILABLE_STARTING(__MAC_10_5, __IPHONE_2_0);
+    CG_AVAILABLE_STARTING(10.5, 2.0);
 
 /* Equivalent to `CFRetain' except that it doesn't crash (as `CFRetain'
    does) if `gradient' is NULL. */
 
 CG_EXTERN CGGradientRef cg_nullable CGGradientRetain(
     CGGradientRef cg_nullable gradient)
-    CG_AVAILABLE_STARTING(__MAC_10_5, __IPHONE_2_0);
+    CG_AVAILABLE_STARTING(10.5, 2.0);
 
 /* Equivalent to `CFRelease' except that it doesn't crash (as `CFRelease'
    does) if `gradient' is NULL. */
 
 CG_EXTERN void CGGradientRelease(CGGradientRef cg_nullable gradient)
-    CG_AVAILABLE_STARTING(__MAC_10_5, __IPHONE_2_0);
+    CG_AVAILABLE_STARTING(10.5, 2.0);
 
 CF_ASSUME_NONNULL_END
 
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/CoreGraphics.framework/Headers/CGImage.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/CoreGraphics.framework/Headers/CGImage.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/CoreGraphics.framework/Headers/CGImage.h	2018-03-13 23:53:06.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/CoreGraphics.framework/Headers/CGImage.h	2018-05-31 01:41:01.000000000 -0700
@@ -37,7 +37,16 @@
     kCGImageByteOrder32Little = (2 << 12),
     kCGImageByteOrder16Big    = (3 << 12),
     kCGImageByteOrder32Big    = (4 << 12)
-} CG_AVAILABLE_STARTING(__MAC_10_0, __IPHONE_2_0);
+} CG_AVAILABLE_STARTING(10.0, 2.0);
+
+typedef CF_ENUM(uint32_t, CGImagePixelFormatInfo) {
+    kCGImagePixelFormatMask      = 0xF0000,
+    kCGImagePixelFormatPacked    = (0 << 16),
+    kCGImagePixelFormatRGB555    = (1 << 16), /* Only for RGB 16 bits per pixel */
+    kCGImagePixelFormatRGB565    = (2 << 16), /* Only for RGB 16 bits per pixel */
+    kCGImagePixelFormatRGB101010 = (3 << 16), /* Only for RGB 32 bits per pixel */
+    kCGImagePixelFormatRGBCIF10  = (4 << 16), /* Only for RGB 32 bits per pixel */
+} CG_AVAILABLE_STARTING(10.14, 12.0);
 
 typedef CF_OPTIONS(uint32_t, CGBitmapInfo) {
     kCGBitmapAlphaInfoMask = 0x1F,
@@ -51,7 +60,7 @@
     kCGBitmapByteOrder32Little = kCGImageByteOrder32Little,
     kCGBitmapByteOrder16Big    = kCGImageByteOrder16Big,
     kCGBitmapByteOrder32Big    = kCGImageByteOrder32Big
-} CG_AVAILABLE_STARTING(__MAC_10_0, __IPHONE_2_0);
+} CG_AVAILABLE_STARTING(10.0, 2.0);
 
 #ifdef __BIG_ENDIAN__
 # define kCGBitmapByteOrder16Host kCGBitmapByteOrder16Big
@@ -64,7 +73,7 @@
 /* Return the CFTypeID for CGImageRefs. */
 
 CG_EXTERN CFTypeID CGImageGetTypeID(void)
-    CG_AVAILABLE_STARTING(__MAC_10_2, __IPHONE_2_0);
+    CG_AVAILABLE_STARTING(10.2, 2.0);
 
 /* Create an image. */
 
@@ -74,7 +83,7 @@
     CGDataProviderRef cg_nullable provider,
     const CGFloat * __nullable decode, bool shouldInterpolate,
     CGColorRenderingIntent intent)
-    CG_AVAILABLE_STARTING(__MAC_10_0, __IPHONE_2_0);
+    CG_AVAILABLE_STARTING(10.0, 2.0);
 
 /* Create an image mask. */
 
@@ -82,13 +91,13 @@
     size_t bitsPerComponent, size_t bitsPerPixel, size_t bytesPerRow,
     CGDataProviderRef cg_nullable provider, const CGFloat * __nullable decode,
     bool shouldInterpolate)
-    CG_AVAILABLE_STARTING(__MAC_10_0, __IPHONE_2_0);
+    CG_AVAILABLE_STARTING(10.0, 2.0);
 
 /* Return a copy of `image'. Only the image structure itself is copied; the
    underlying data is not. */
 
 CG_EXTERN CGImageRef __nullable CGImageCreateCopy(CGImageRef cg_nullable image)
-    CG_AVAILABLE_STARTING(__MAC_10_4, __IPHONE_2_0);
+    CG_AVAILABLE_STARTING(10.4, 2.0);
 
 /* Create an image from `source', a data provider of JPEG-encoded data. */
 
@@ -96,7 +105,7 @@
     CGDataProviderRef cg_nullable source, const CGFloat * __nullable decode,
     bool shouldInterpolate,
     CGColorRenderingIntent intent)
-    CG_AVAILABLE_STARTING(__MAC_10_1, __IPHONE_2_0);
+    CG_AVAILABLE_STARTING(10.1, 2.0);
 
 /* Create an image using `source', a data provider for PNG-encoded data. */
 
@@ -104,7 +113,7 @@
     CGDataProviderRef cg_nullable source, const CGFloat * __nullable decode,
     bool shouldInterpolate,
     CGColorRenderingIntent intent)
-    CG_AVAILABLE_STARTING(__MAC_10_2, __IPHONE_2_0);
+    CG_AVAILABLE_STARTING(10.2, 2.0);
 
 /* Create an image using the data contained within the subrectangle `rect'
    of `image'.
@@ -129,7 +138,7 @@
 
 CG_EXTERN CGImageRef __nullable CGImageCreateWithImageInRect(
     CGImageRef cg_nullable image, CGRect rect)
-    CG_AVAILABLE_STARTING(__MAC_10_4, __IPHONE_2_0);
+    CG_AVAILABLE_STARTING(10.4, 2.0);
 
 /* Create a new image from `image' masked by `mask', which may be an image
    mask or an image.
@@ -159,7 +168,7 @@
 
 CG_EXTERN CGImageRef __nullable CGImageCreateWithMask(
     CGImageRef cg_nullable image, CGImageRef cg_nullable mask)
-    CG_AVAILABLE_STARTING(__MAC_10_4, __IPHONE_2_0);
+    CG_AVAILABLE_STARTING(10.4, 2.0);
 
 /* Create a new image from `image' masked by `components', an array of 2N
    values { min[1], max[1], ... min[N], max[N] } where N is the number of
@@ -179,7 +188,7 @@
 
 CG_EXTERN CGImageRef __nullable CGImageCreateWithMaskingColors(
     CGImageRef cg_nullable image, const CGFloat * cg_nullable components)
-    CG_AVAILABLE_STARTING(__MAC_10_4, __IPHONE_2_0);
+    CG_AVAILABLE_STARTING(10.4, 2.0);
 
 /* Create a copy of `image', replacing the image's color space with `space'.
    Returns NULL if `image' is an image mask, or if the number of components
@@ -188,88 +197,96 @@
 
 CG_EXTERN CGImageRef __nullable CGImageCreateCopyWithColorSpace(
     CGImageRef cg_nullable image, CGColorSpaceRef cg_nullable space)
-    CG_AVAILABLE_STARTING(__MAC_10_3, __IPHONE_2_0);
+    CG_AVAILABLE_STARTING(10.3, 2.0);
 
 /* Equivalent to `CFRetain(image)'. */
 
 CG_EXTERN CGImageRef cg_nullable CGImageRetain(CGImageRef cg_nullable image)
-    CG_AVAILABLE_STARTING(__MAC_10_0, __IPHONE_2_0);
+    CG_AVAILABLE_STARTING(10.0, 2.0);
 
 /* Equivalent to `CFRelease(image)'. */
 
 CG_EXTERN void CGImageRelease(CGImageRef cg_nullable image)
-    CG_AVAILABLE_STARTING(__MAC_10_0, __IPHONE_2_0);
+    CG_AVAILABLE_STARTING(10.0, 2.0);
 
 /* Return true if `image' is an image mask, false otherwise. */
 
 CG_EXTERN bool CGImageIsMask(CGImageRef cg_nullable image)
-    CG_AVAILABLE_STARTING(__MAC_10_0, __IPHONE_2_0);
+    CG_AVAILABLE_STARTING(10.0, 2.0);
 
 /* Return the width of `image'. */
 
 CG_EXTERN size_t CGImageGetWidth(CGImageRef cg_nullable image)
-    CG_AVAILABLE_STARTING(__MAC_10_0, __IPHONE_2_0);
+    CG_AVAILABLE_STARTING(10.0, 2.0);
 
 /* Return the height of `image'. */
 
 CG_EXTERN size_t CGImageGetHeight(CGImageRef cg_nullable image)
-    CG_AVAILABLE_STARTING(__MAC_10_0, __IPHONE_2_0);
+    CG_AVAILABLE_STARTING(10.0, 2.0);
 
 /* Return the number of bits/component of `image'. */
 
 CG_EXTERN size_t CGImageGetBitsPerComponent(CGImageRef cg_nullable image)
-    CG_AVAILABLE_STARTING(__MAC_10_0, __IPHONE_2_0);
+    CG_AVAILABLE_STARTING(10.0, 2.0);
 
 /* Return the number of bits/pixel of `image'. */
 
 CG_EXTERN size_t CGImageGetBitsPerPixel(CGImageRef cg_nullable image)
-    CG_AVAILABLE_STARTING(__MAC_10_0, __IPHONE_2_0);
+    CG_AVAILABLE_STARTING(10.0, 2.0);
 
 /* Return the number of bytes/row of `image'. */
 
 CG_EXTERN size_t CGImageGetBytesPerRow(CGImageRef cg_nullable image)
-    CG_AVAILABLE_STARTING(__MAC_10_0, __IPHONE_2_0);
+    CG_AVAILABLE_STARTING(10.0, 2.0);
 
 /* Return the color space of `image', or NULL if `image' is an image
    mask. */
 
 CG_EXTERN CGColorSpaceRef __nullable CGImageGetColorSpace(CGImageRef cg_nullable image)
-    CG_AVAILABLE_STARTING(__MAC_10_0, __IPHONE_2_0);
+    CG_AVAILABLE_STARTING(10.0, 2.0);
 
 /* Return the alpha info of `image'. */
 
 CG_EXTERN CGImageAlphaInfo CGImageGetAlphaInfo(CGImageRef cg_nullable image)
-    CG_AVAILABLE_STARTING(__MAC_10_0, __IPHONE_2_0);
+    CG_AVAILABLE_STARTING(10.0, 2.0);
 
 /* Return the data provider of `image'. */
 
 CG_EXTERN CGDataProviderRef __nullable CGImageGetDataProvider(CGImageRef cg_nullable image)
-    CG_AVAILABLE_STARTING(__MAC_10_0, __IPHONE_2_0);
+    CG_AVAILABLE_STARTING(10.0, 2.0);
 
 /* Return the decode array of `image'. */
 
 CG_EXTERN const CGFloat * __nullable CGImageGetDecode(CGImageRef cg_nullable image)
-    CG_AVAILABLE_STARTING(__MAC_10_0, __IPHONE_2_0);
+    CG_AVAILABLE_STARTING(10.0, 2.0);
 
 /* Return the interpolation parameter of `image'. */
 
 CG_EXTERN bool CGImageGetShouldInterpolate(CGImageRef cg_nullable image)
-    CG_AVAILABLE_STARTING(__MAC_10_0, __IPHONE_2_0);
+    CG_AVAILABLE_STARTING(10.0, 2.0);
 
 /* Return the rendering intent of `image'. */
 
 CG_EXTERN CGColorRenderingIntent CGImageGetRenderingIntent(cg_nullable CGImageRef image)
-    CG_AVAILABLE_STARTING(__MAC_10_0, __IPHONE_2_0);
+    CG_AVAILABLE_STARTING(10.0, 2.0);
 
 /* Return the bitmap info of `image'. */
 
 CG_EXTERN CGBitmapInfo CGImageGetBitmapInfo(CGImageRef cg_nullable image)
-    CG_AVAILABLE_STARTING(__MAC_10_4, __IPHONE_2_0);
+    CG_AVAILABLE_STARTING(10.4, 2.0);
+
+/* Return the byte order info of `image'. */
+
+CG_EXTERN CGImageByteOrderInfo CGImageGetByteOrderInfo(CGImageRef cg_nullable image) CG_AVAILABLE_STARTING(10.14, 12.0);
+
+/* Return the pixel format of `image'. */
+
+CG_EXTERN CGImagePixelFormatInfo CGImageGetPixelFormatInfo(CGImageRef cg_nullable image) CG_AVAILABLE_STARTING(10.14, 12.0);
 
 /* Return the UTType of `image'. */
 
 CG_EXTERN CFStringRef  __nullable CGImageGetUTType(cg_nullable CGImageRef image)
-    CG_AVAILABLE_STARTING(__MAC_10_11, __IPHONE_9_0);
+    CG_AVAILABLE_STARTING(10.11, 9.0);
 
 CF_ASSUME_NONNULL_END
 
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/CoreGraphics.framework/Headers/CGLayer.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/CoreGraphics.framework/Headers/CGLayer.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/CoreGraphics.framework/Headers/CGLayer.h	2018-03-01 01:48:36.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/CoreGraphics.framework/Headers/CGLayer.h	2018-05-19 01:44:03.000000000 -0700
@@ -26,29 +26,29 @@
 CG_EXTERN CGLayerRef __nullable CGLayerCreateWithContext(
     CGContextRef cg_nullable context,
     CGSize size, CFDictionaryRef __nullable auxiliaryInfo)
-    CG_AVAILABLE_STARTING(__MAC_10_4, __IPHONE_2_0);
+    CG_AVAILABLE_STARTING(10.4, 2.0);
 
 /* Equivalent to `CFRetain(layer)', except it doesn't crash (as CFRetain
    does) if `layer' is NULL. */
 
 CG_EXTERN CGLayerRef cg_nullable CGLayerRetain(CGLayerRef cg_nullable layer)
-    CG_AVAILABLE_STARTING(__MAC_10_4, __IPHONE_2_0);
+    CG_AVAILABLE_STARTING(10.4, 2.0);
 
 /* Equivalent to `CFRelease(layer)', except it doesn't crash (as CFRelease
    does) if `layer' is NULL. */
 
 CG_EXTERN void CGLayerRelease(CGLayerRef cg_nullable layer)
-    CG_AVAILABLE_STARTING(__MAC_10_4, __IPHONE_2_0);
+    CG_AVAILABLE_STARTING(10.4, 2.0);
 
 /* Return the size of the layer `layer'. CGSizeZero if invalid `layer'. */
 
 CG_EXTERN CGSize CGLayerGetSize(CGLayerRef cg_nullable layer)
-    CG_AVAILABLE_STARTING(__MAC_10_4, __IPHONE_2_0);
+    CG_AVAILABLE_STARTING(10.4, 2.0);
 
 /* Return the context of `layer'. */
 
 CG_EXTERN CGContextRef __nullable CGLayerGetContext(CGLayerRef cg_nullable layer)
-    CG_AVAILABLE_STARTING(__MAC_10_4, __IPHONE_2_0);
+    CG_AVAILABLE_STARTING(10.4, 2.0);
 
 /* Draw the contents of `layer' into `rect' of `context'. The contents are
    scaled, if necessary, to fit into `rect'; the rectangle `rect' is in user
@@ -56,7 +56,7 @@
 
 CG_EXTERN void CGContextDrawLayerInRect(CGContextRef cg_nullable context,
     CGRect rect, CGLayerRef cg_nullable layer)
-    CG_AVAILABLE_STARTING(__MAC_10_4, __IPHONE_2_0);
+    CG_AVAILABLE_STARTING(10.4, 2.0);
 
 /* Draw the contents of `layer' at `point' in `context'. This is equivalent
    to calling "CGContextDrawLayerInRect" with a rectangle having origin at
@@ -64,12 +64,12 @@
 
 CG_EXTERN void CGContextDrawLayerAtPoint(CGContextRef cg_nullable context,
     CGPoint point, CGLayerRef cg_nullable layer)
-    CG_AVAILABLE_STARTING(__MAC_10_4, __IPHONE_2_0);
+    CG_AVAILABLE_STARTING(10.4, 2.0);
 
 /* Return the CFTypeID for CGLayerRefs. */
 
 CG_EXTERN CFTypeID CGLayerGetTypeID(void)
-    CG_AVAILABLE_STARTING(__MAC_10_4, __IPHONE_2_0);
+    CG_AVAILABLE_STARTING(10.4, 2.0);
 
 CF_ASSUME_NONNULL_END
 
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/CoreGraphics.framework/Headers/CGPDFArray.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/CoreGraphics.framework/Headers/CGPDFArray.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/CoreGraphics.framework/Headers/CGPDFArray.h	2018-03-01 01:48:36.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/CoreGraphics.framework/Headers/CGPDFArray.h	2018-05-31 01:40:05.000000000 -0700
@@ -23,34 +23,34 @@
 #/* Return the number of items in `array'. */
 
 CG_EXTERN size_t CGPDFArrayGetCount(CGPDFArrayRef cg_nullable array)
-    CG_AVAILABLE_STARTING(__MAC_10_3, __IPHONE_2_0);
+    CG_AVAILABLE_STARTING(10.3, 2.0);
 
 /* Look up the object at `index' in `array' and return the result in
    `value'. Return true on success; false otherwise. */
 
 CG_EXTERN bool CGPDFArrayGetObject(CGPDFArrayRef cg_nullable array, size_t index,
     CGPDFObjectRef __nullable * __nullable value)
-    CG_AVAILABLE_STARTING(__MAC_10_3, __IPHONE_2_0);
+    CG_AVAILABLE_STARTING(10.3, 2.0);
 
 /* Look up the object at `index' in `array' and, if it's a null, return
    true; otherwise, return false. */
 
 CG_EXTERN bool CGPDFArrayGetNull(CGPDFArrayRef cg_nullable array, size_t index)
-    CG_AVAILABLE_STARTING(__MAC_10_3, __IPHONE_2_0);
+    CG_AVAILABLE_STARTING(10.3, 2.0);
 
 /* Look up the object at `index' in `array' and, if it's a boolean, return
    the result in `value'. Return true on success; false otherwise. */
 
 CG_EXTERN bool CGPDFArrayGetBoolean(CGPDFArrayRef cg_nullable array,
     size_t index, CGPDFBoolean * __nullable value)
-    CG_AVAILABLE_STARTING(__MAC_10_3, __IPHONE_2_0);
+    CG_AVAILABLE_STARTING(10.3, 2.0);
 
 /* Look up the object at `index' in `array' and, if it's an integer, return
    the result in `value'. Return true on success; false otherwise. */
 
 CG_EXTERN bool CGPDFArrayGetInteger(CGPDFArrayRef cg_nullable array,
     size_t index, CGPDFInteger * __nullable value)
-    CG_AVAILABLE_STARTING(__MAC_10_3, __IPHONE_2_0);
+    CG_AVAILABLE_STARTING(10.3, 2.0);
 
 /* Look up the object at `index' in `array' and, if it's a number (real or
    integer), return the result in `value'. Return true on success; false
@@ -58,42 +58,60 @@
 
 CG_EXTERN bool CGPDFArrayGetNumber(CGPDFArrayRef cg_nullable array,
     size_t index, CGPDFReal * __nullable value)
-    CG_AVAILABLE_STARTING(__MAC_10_3, __IPHONE_2_0);
+    CG_AVAILABLE_STARTING(10.3, 2.0);
 
 /* Look up the object at `index' in `array' and, if it's a name, return the
    result in `value'. Return true on success; false otherwise. */
 
 CG_EXTERN bool CGPDFArrayGetName(CGPDFArrayRef cg_nullable array,
     size_t index, const char * __nullable *  __nullable value)
-    CG_AVAILABLE_STARTING(__MAC_10_3, __IPHONE_2_0);
+    CG_AVAILABLE_STARTING(10.3, 2.0);
 
 /* Look up the object at `index' in `array' and, if it's a string, return
    the result in `value'. Return true on success; false otherwise. */
 
 CG_EXTERN bool CGPDFArrayGetString(CGPDFArrayRef cg_nullable array,
     size_t index, CGPDFStringRef __nullable * __nullable value)
-    CG_AVAILABLE_STARTING(__MAC_10_3, __IPHONE_2_0);
+    CG_AVAILABLE_STARTING(10.3, 2.0);
 
 /* Look up the object at `index' in `array' and, if it's an array, return it
    in `value'. Return true on success; false otherwise. */
 
 CG_EXTERN bool CGPDFArrayGetArray(CGPDFArrayRef cg_nullable array,
     size_t index, CGPDFArrayRef __nullable * __nullable value)
-    CG_AVAILABLE_STARTING(__MAC_10_3, __IPHONE_2_0);
+    CG_AVAILABLE_STARTING(10.3, 2.0);
 
 /* Look up the object at `index' in `array' and, if it's a dictionary,
    return it in `value'. Return true on success; false otherwise. */
 
 CG_EXTERN bool CGPDFArrayGetDictionary(CGPDFArrayRef cg_nullable array,
     size_t index, CGPDFDictionaryRef __nullable * __nullable value)
-    CG_AVAILABLE_STARTING(__MAC_10_3, __IPHONE_2_0);
+    CG_AVAILABLE_STARTING(10.3, 2.0);
 
 /* Look up the object at `index' in `array' and, if it's a stream, return it
    in `value'. Return true on success; false otherwise. */
 
 CG_EXTERN bool CGPDFArrayGetStream(CGPDFArrayRef cg_nullable array,
     size_t index, CGPDFStreamRef __nullable * __nullable value)
-    CG_AVAILABLE_STARTING(__MAC_10_3, __IPHONE_2_0);
+    CG_AVAILABLE_STARTING(10.3, 2.0);
+
+/* The block function for `CGPDFArrayApplyBlock'. `index' is the current
+   iterator index, `value' is the CGPDFObject at this index. If the block
+   returns true, the iteration of the array will continue, otherwise if
+   the block returns false, the iterator will stop and return early. */
+
+typedef bool (^CGPDFArrayApplierBlock)(size_t index,
+    CGPDFObjectRef value, void * __nullable info);
+
+/* Enumerate all of the objects in `array', calling the block-function `block' once
+   for each value in the array. Passes the current iterator index, the current
+   value, and `info' to `block'. If `block' returns true, iteration will continue
+   over all values. If `block' returns false, iteration will stop and return
+   early. */
+
+CG_EXTERN void CGPDFArrayApplyBlock(CGPDFArrayRef cg_nullable array,
+    CGPDFArrayApplierBlock cg_nullable block, void * __nullable info)
+    CG_AVAILABLE_STARTING(10.14, 12.0);
 
 CF_ASSUME_NONNULL_END
 
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/CoreGraphics.framework/Headers/CGPDFContentStream.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/CoreGraphics.framework/Headers/CGPDFContentStream.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/CoreGraphics.framework/Headers/CGPDFContentStream.h	2018-03-01 01:48:36.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/CoreGraphics.framework/Headers/CGPDFContentStream.h	2018-05-19 01:44:03.000000000 -0700
@@ -16,37 +16,37 @@
 /* Create a content stream from `page'. */
 
 CG_EXTERN CGPDFContentStreamRef CGPDFContentStreamCreateWithPage(
-  CGPDFPageRef page) CG_AVAILABLE_STARTING(__MAC_10_4, __IPHONE_2_0);
+  CGPDFPageRef page) CG_AVAILABLE_STARTING(10.4, 2.0);
 
 /* Create a content stream from `stream'. */
 
 CG_EXTERN CGPDFContentStreamRef CGPDFContentStreamCreateWithStream(
   CGPDFStreamRef stream, CGPDFDictionaryRef streamResources,
   CGPDFContentStreamRef cg_nullable parent)
-  CG_AVAILABLE_STARTING(__MAC_10_4, __IPHONE_2_0);
+  CG_AVAILABLE_STARTING(10.4, 2.0);
 
 /* Increment the retain count of `cs'. */
 
 CG_EXTERN CGPDFContentStreamRef CGPDFContentStreamRetain(
-  CGPDFContentStreamRef cs) CG_AVAILABLE_STARTING(__MAC_10_4, __IPHONE_2_0);
+  CGPDFContentStreamRef cs) CG_AVAILABLE_STARTING(10.4, 2.0);
 
 /* Decrement the retain count of `cs'. */
 
 CG_EXTERN void CGPDFContentStreamRelease(CGPDFContentStreamRef cs)
-  CG_AVAILABLE_STARTING(__MAC_10_4, __IPHONE_2_0);
+  CG_AVAILABLE_STARTING(10.4, 2.0);
 
 /* Return the array of CGPDFStreamRefs comprising the entire content stream
    of `cs'. */
 
 CG_EXTERN CFArrayRef __nullable CGPDFContentStreamGetStreams(CGPDFContentStreamRef cs)
-  CG_AVAILABLE_STARTING(__MAC_10_4, __IPHONE_2_0);
+  CG_AVAILABLE_STARTING(10.4, 2.0);
 
 /* Return the resource named `name' in category `category' of the resource
    dictionaries of `cs'. */
 
 CG_EXTERN CGPDFObjectRef __nullable CGPDFContentStreamGetResource(
   CGPDFContentStreamRef cs, const char *category, const char *name)
-  CG_AVAILABLE_STARTING(__MAC_10_4, __IPHONE_2_0);
+  CG_AVAILABLE_STARTING(10.4, 2.0);
 
 CF_ASSUME_NONNULL_END
 
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/CoreGraphics.framework/Headers/CGPDFContext.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/CoreGraphics.framework/Headers/CGPDFContext.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/CoreGraphics.framework/Headers/CGPDFContext.h	2018-04-25 16:02:40.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/CoreGraphics.framework/Headers/CGPDFContext.h	2018-05-31 01:39:40.000000000 -0700
@@ -29,7 +29,7 @@
 
 CG_EXTERN CGContextRef __nullable CGPDFContextCreate(CGDataConsumerRef cg_nullable consumer,
   const CGRect *__nullable mediaBox, CFDictionaryRef __nullable auxiliaryInfo)
-  CG_AVAILABLE_STARTING(__MAC_10_0, __IPHONE_2_0);
+  CG_AVAILABLE_STARTING(10.0, 2.0);
 
 /* Create a PDF context for writing to `url'. This function behaves in the
    same manner as the above function, except that the output data will be
@@ -37,7 +37,7 @@
 
 CG_EXTERN CGContextRef __nullable CGPDFContextCreateWithURL(CFURLRef cg_nullable url,
   const CGRect * __nullable mediaBox, CFDictionaryRef __nullable auxiliaryInfo)
-  CG_AVAILABLE_STARTING(__MAC_10_0, __IPHONE_2_0);
+  CG_AVAILABLE_STARTING(10.0, 2.0);
 
 /* Close a PDF context. After closing the context, all pending data is
    written to the context's destination, and the PDF file is completed. No
@@ -45,18 +45,18 @@
    closing. */
 
 CG_EXTERN void CGPDFContextClose(CGContextRef cg_nullable context)
-  CG_AVAILABLE_STARTING(__MAC_10_5, __IPHONE_2_0);
+  CG_AVAILABLE_STARTING(10.5, 2.0);
 
 /* Begin a new page in the PDF context `context'. */
 
 CG_EXTERN void CGPDFContextBeginPage(CGContextRef cg_nullable context,
   CFDictionaryRef __nullable pageInfo)
-  CG_AVAILABLE_STARTING(__MAC_10_4, __IPHONE_2_0);
+  CG_AVAILABLE_STARTING(10.4, 2.0);
 
 /* End the current page in the PDF context `context'. */
 
 CG_EXTERN void CGPDFContextEndPage(CGContextRef cg_nullable context)
-  CG_AVAILABLE_STARTING(__MAC_10_4, __IPHONE_2_0);
+  CG_AVAILABLE_STARTING(10.4, 2.0);
 
 /* Add the metadata stream specified by `metadata' to the document catalog
    of `context', as described in Table 3.25, "Entries in the catalog
@@ -66,27 +66,27 @@
    specification. */
 
 CG_EXTERN void CGPDFContextAddDocumentMetadata(CGContextRef cg_nullable context,
-  CFDataRef __nullable metadata) CG_AVAILABLE_STARTING(__MAC_10_7, __IPHONE_4_0);
+  CFDataRef __nullable metadata) CG_AVAILABLE_STARTING(10.7, 4.0);
 
 /* Set the URL associated with `rect' to `url' in the PDF context
    `context'. */
 
 CG_EXTERN void CGPDFContextSetURLForRect(CGContextRef cg_nullable context, CFURLRef  url,
-  CGRect rect) CG_AVAILABLE_STARTING(__MAC_10_4, __IPHONE_2_0);
+  CGRect rect) CG_AVAILABLE_STARTING(10.4, 2.0);
 
 /* Create a PDF destination named `name' at `point' in the current page of
    the PDF context `context'. */
 
 CG_EXTERN void CGPDFContextAddDestinationAtPoint(CGContextRef cg_nullable context,
   CFStringRef  name, CGPoint point)
-  CG_AVAILABLE_STARTING(__MAC_10_4, __IPHONE_2_0);
+  CG_AVAILABLE_STARTING(10.4, 2.0);
 
 /* Specify a destination named `name' to jump to when clicking in `rect' of
    the current page of the PDF context `context'. */
 
 CG_EXTERN void CGPDFContextSetDestinationForRect(CGContextRef cg_nullable context,
   CFStringRef  name, CGRect rect)
-  CG_AVAILABLE_STARTING(__MAC_10_4, __IPHONE_2_0);
+  CG_AVAILABLE_STARTING(10.4, 2.0);
 
 /*** Keys for the auxiliary info dictionary or the page info dictionary. ***/ 
 
@@ -95,35 +95,35 @@
    value, not by reference). */
 
 CG_EXTERN const CFStringRef  kCGPDFContextMediaBox
-  CG_AVAILABLE_STARTING(__MAC_10_4, __IPHONE_2_0);
+  CG_AVAILABLE_STARTING(10.4, 2.0);
 
 /* The crop box for the document or for a given page. Optional; if present,
    the value of this key must be a CFData containing a CGRect (stored by
    value, not by reference). */
 
 CG_EXTERN const CFStringRef  kCGPDFContextCropBox
-  CG_AVAILABLE_STARTING(__MAC_10_4, __IPHONE_2_0);
+  CG_AVAILABLE_STARTING(10.4, 2.0);
 
 /* The bleed box for the document or for a given page. Optional; if present,
    the value of this key must be a CFData containing a CGRect (stored by
    value, not by reference). */
 
 CG_EXTERN const CFStringRef  kCGPDFContextBleedBox
-  CG_AVAILABLE_STARTING(__MAC_10_4, __IPHONE_2_0);
+  CG_AVAILABLE_STARTING(10.4, 2.0);
 
 /* The trim box for the document or for a given page. Optional; if present,
    the value of this key must be a CFData containing a CGRect (stored by
    value, not by reference). */
 
 CG_EXTERN const CFStringRef  kCGPDFContextTrimBox
-  CG_AVAILABLE_STARTING(__MAC_10_4, __IPHONE_2_0);
+  CG_AVAILABLE_STARTING(10.4, 2.0);
 
 /* The art box for the document or for a given page. Optional; if present,
    the value of this key must be a CFData containing a CGRect (stored by
    value, not by reference). */
 
 CG_EXTERN const CFStringRef  kCGPDFContextArtBox
-  CG_AVAILABLE_STARTING(__MAC_10_4, __IPHONE_2_0);
+  CG_AVAILABLE_STARTING(10.4, 2.0);
 
 /*** Keys for auxiliary info dictionary. ***/
 
@@ -131,19 +131,19 @@
    a CFString. */
 
 CG_EXTERN const CFStringRef  kCGPDFContextTitle
-  CG_AVAILABLE_STARTING(__MAC_10_4, __IPHONE_2_0);
+  CG_AVAILABLE_STARTING(10.4, 2.0);
 
 /* The name of the person who created this document. Optional; if present,
    the value of this key must be a CFString. */
 
 CG_EXTERN const CFStringRef  kCGPDFContextAuthor
-  CG_AVAILABLE_STARTING(__MAC_10_4, __IPHONE_2_0);
+  CG_AVAILABLE_STARTING(10.4, 2.0);
 
 /* The subject of a document. Optional; if present, the value of this key
    must be a CFString. */
 
 CG_EXTERN const CFStringRef  kCGPDFContextSubject
-  CG_AVAILABLE_STARTING(__MAC_10_5, __IPHONE_2_0);
+  CG_AVAILABLE_STARTING(10.5, 2.0);
 
 /* The keywords for this document. This key is optional. If the value of
    this key is a CFString, the /Keywords entry will be the specified string.
@@ -156,14 +156,14 @@
    otherwise, this key is ignored. */
 
 CG_EXTERN const CFStringRef  kCGPDFContextKeywords
-  CG_AVAILABLE_STARTING(__MAC_10_5, __IPHONE_2_0);
+  CG_AVAILABLE_STARTING(10.5, 2.0);
 
 /* The name of the application that created the original data used to create
    this document. Optional; if present, the value of this key must be a
    CFString. */
 
 CG_EXTERN const CFStringRef  kCGPDFContextCreator
-  CG_AVAILABLE_STARTING(__MAC_10_4, __IPHONE_2_0);
+  CG_AVAILABLE_STARTING(10.4, 2.0);
 
 /* The "owner password" of the PDF document. If this key is specified, the
    document will be encrypted using the value as the owner password;
@@ -176,7 +176,7 @@
    will not be created and the creation function will return NULL. */
 
 CG_EXTERN const CFStringRef  kCGPDFContextOwnerPassword
-  CG_AVAILABLE_STARTING(__MAC_10_4, __IPHONE_2_0);
+  CG_AVAILABLE_STARTING(10.4, 2.0);
 
 /* The "user password" of the PDF document. If the document is encrypted,
    then the value of this key will be the user password for the document; if
@@ -188,7 +188,7 @@
    will not be created and the creation function will return NULL. */
 
 CG_EXTERN const CFStringRef  kCGPDFContextUserPassword
-  CG_AVAILABLE_STARTING(__MAC_10_4, __IPHONE_2_0);
+  CG_AVAILABLE_STARTING(10.4, 2.0);
 
 /* Specifies the encryption key length in bits; see Table 3.18 "Entries
    common to all encryption dictionaries", PDF Reference: Adobe PDF version
@@ -198,21 +198,21 @@
    length defaults to 40 bits. */
 
 CG_EXTERN const CFStringRef  kCGPDFContextEncryptionKeyLength
-  CG_AVAILABLE_STARTING(__MAC_10_5, __IPHONE_2_0);
+  CG_AVAILABLE_STARTING(10.5, 2.0);
 
 /* Used to specify whether the document allows printing when unlocked with
    the user password. The value of this key must be a CFBooleanRef. The
    default value of this key is "kCFBooleanTrue". */
 
 CG_EXTERN const CFStringRef  kCGPDFContextAllowsPrinting
-  CG_AVAILABLE_STARTING(__MAC_10_4, __IPHONE_2_0);
+  CG_AVAILABLE_STARTING(10.4, 2.0);
 
 /* Used to specify whether the document allows copying when unlocked with
    the user password. The value of this key must be a CFBooleanRef. The
    default value of this key is "kCFBooleanTrue". */
 
 CG_EXTERN const CFStringRef  kCGPDFContextAllowsCopying
-  CG_AVAILABLE_STARTING(__MAC_10_4, __IPHONE_2_0);
+  CG_AVAILABLE_STARTING(10.4, 2.0);
 
 /* The document's PDF/X output intent. Optional; if present, the value of
    this key must be a CFDictionaryRef. The dictionary is added to the
@@ -222,7 +222,7 @@
    by ISO/TC 130, and Adobe Technical Note #5413. */
 
 CG_EXTERN const CFStringRef  kCGPDFContextOutputIntent
-  CG_AVAILABLE_STARTING(__MAC_10_4, __IPHONE_NA);
+  CG_AVAILABLE_STARTING(10.4) CG_UNAVAILABLE_EMBEDDED;
 
 /* The following keys are supported in the output intent dictionary:
 
@@ -231,7 +231,7 @@
    otherwise, the dictionary is ignored. */
 
 CG_EXTERN const CFStringRef  kCGPDFXOutputIntentSubtype
-  CG_AVAILABLE_STARTING(__MAC_10_4, __IPHONE_NA);
+  CG_AVAILABLE_STARTING(10.4) CG_UNAVAILABLE_EMBEDDED;
 
 /* kCGPDFXOutputConditionIdentifier ("OutputConditionIdentifier"): A string
    identifying the intended output device or production condition in a
@@ -240,7 +240,7 @@
    representable losslessly in ASCII encoding. */
 
 CG_EXTERN const CFStringRef  kCGPDFXOutputConditionIdentifier
-  CG_AVAILABLE_STARTING(__MAC_10_4, __IPHONE_NA);
+  CG_AVAILABLE_STARTING(10.4) CG_UNAVAILABLE_EMBEDDED;
 
 /* kCGPDFXOutputCondition ("OutputCondition"): A text string identifying the
    intended output device or production condition in a human-readable form.
@@ -248,7 +248,7 @@
    CFString. */
 
 CG_EXTERN const CFStringRef  kCGPDFXOutputCondition
-  CG_AVAILABLE_STARTING(__MAC_10_4, __IPHONE_NA);
+  CG_AVAILABLE_STARTING(10.4) CG_UNAVAILABLE_EMBEDDED;
 
 /* kCGPDFXRegistryName ("RegistryName"): A string identifying the registry
    in which the condition designated by `kCGPDFXOutputConditionIdentifier'
@@ -257,7 +257,7 @@
    losslessly in ASCII encoding. */
 
 CG_EXTERN const CFStringRef  kCGPDFXRegistryName
-  CG_AVAILABLE_STARTING(__MAC_10_4, __IPHONE_NA);
+  CG_AVAILABLE_STARTING(10.4) CG_UNAVAILABLE_EMBEDDED;
 
 /* kCGPDFXInfo ("Info"): A human-readable text string containing additional
    information about the intended target device or production condition.
@@ -266,7 +266,7 @@
    otherwise. If present, the value of this key must be a CFString. */
 
 CG_EXTERN const CFStringRef  kCGPDFXInfo
-  CG_AVAILABLE_STARTING(__MAC_10_4, __IPHONE_NA);
+  CG_AVAILABLE_STARTING(10.4) CG_UNAVAILABLE_EMBEDDED;
 
 /* kCGPDFXDestinationOutputProfile ("DestOutputProfile"): An ICC profile
    stream defining the transformation from the PDF document's source colors
@@ -276,7 +276,7 @@
    must be a ICC-based CGColorSpaceRef. */
 
 CG_EXTERN const CFStringRef  kCGPDFXDestinationOutputProfile
-  CG_AVAILABLE_STARTING(__MAC_10_4, __IPHONE_NA);
+  CG_AVAILABLE_STARTING(10.4) CG_UNAVAILABLE_EMBEDDED;
 
 /* The document's output intents. Optional; if present, the value must be a
    CFArrayRef containing one or more CFDictionaryRefs. The array is added to
@@ -289,18 +289,18 @@
    ignored. */
 
 CG_EXTERN const CFStringRef  kCGPDFContextOutputIntents
-  CG_AVAILABLE_STARTING(__MAC_10_4, __IPHONE_NA);
+  CG_AVAILABLE_STARTING(10.4) CG_UNAVAILABLE_EMBEDDED;
 
 /* The document's access permissions, expressed as a CFNumber. The number is
    defined by ORing together the desired CGPDFAccessPermissions values. */
 
 CG_EXTERN const CFStringRef  kCGPDFContextAccessPermissions
-  CG_AVAILABLE_STARTING(__MAC_10_13, __IPHONE_11_0);
+  CG_AVAILABLE_STARTING(10.13, 11.0);
 
 /* Set the outline in the PDF created by a CGPDFContext (no effect in other types of CGContexts). */
 
 CG_EXTERN void CGPDFContextSetOutline(CGContextRef context, __nullable CFDictionaryRef outline)
-  CG_AVAILABLE_STARTING(__MAC_10_13, __IPHONE_11_0);
+  CG_AVAILABLE_STARTING(10.13, 11.0);
 
 CF_ASSUME_NONNULL_END
 
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/CoreGraphics.framework/Headers/CGPDFDictionary.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/CoreGraphics.framework/Headers/CGPDFDictionary.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/CoreGraphics.framework/Headers/CGPDFDictionary.h	2018-04-25 16:02:40.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/CoreGraphics.framework/Headers/CGPDFDictionary.h	2018-05-30 21:11:22.000000000 -0700
@@ -23,14 +23,14 @@
 /* Return the number of entries in `dictionary'. */
 
 CG_EXTERN size_t CGPDFDictionaryGetCount(CGPDFDictionaryRef cg_nullable dict)
-    CG_AVAILABLE_STARTING(__MAC_10_3, __IPHONE_2_0);
+    CG_AVAILABLE_STARTING(10.3, 2.0);
 
 /* Look up the object associated with `key' in `dict' and return the result
    in `value'. Return true on success; false otherwise. */
 
 CG_EXTERN bool CGPDFDictionaryGetObject(CGPDFDictionaryRef cg_nullable dict,
     const char *  key, CGPDFObjectRef __nullable * __nullable value)
-    CG_AVAILABLE_STARTING(__MAC_10_3, __IPHONE_2_0);
+    CG_AVAILABLE_STARTING(10.3, 2.0);
 
 /* Look up the object associated with `key' in `dict' and, if it's a
    boolean, return the result in `value'. Return true on success; false
@@ -38,7 +38,7 @@
 
 CG_EXTERN bool CGPDFDictionaryGetBoolean(CGPDFDictionaryRef cg_nullable dict,
     const char *  key, CGPDFBoolean * __nullable value)
-    CG_AVAILABLE_STARTING(__MAC_10_3, __IPHONE_2_0);
+    CG_AVAILABLE_STARTING(10.3, 2.0);
 
 /* Look up the object associated with `key' in `dict' and, if it's an
    integer, return the result in `value'. Return true on success; false
@@ -46,7 +46,7 @@
 
 CG_EXTERN bool CGPDFDictionaryGetInteger(CGPDFDictionaryRef cg_nullable dict,
     const char *  key, CGPDFInteger * __nullable value)
-    CG_AVAILABLE_STARTING(__MAC_10_3, __IPHONE_2_0);
+    CG_AVAILABLE_STARTING(10.3, 2.0);
 
 /* Look up the object associated with `key' in `dict' and, if it's a number
    (real or integer), return the result in `value'. Return true on success;
@@ -54,28 +54,28 @@
 
 CG_EXTERN bool CGPDFDictionaryGetNumber(CGPDFDictionaryRef cg_nullable dict,
     const char *  key, CGPDFReal * __nullable value)
-    CG_AVAILABLE_STARTING(__MAC_10_3, __IPHONE_2_0);
+    CG_AVAILABLE_STARTING(10.3, 2.0);
 
 /* Look up the object associated with `key' in `dict' and, if it's a name,
    return the result in `value'. Return true on success; false otherwise. */
 
 CG_EXTERN bool CGPDFDictionaryGetName(CGPDFDictionaryRef cg_nullable dict,
     const char *  key, const char * __nullable * __nullable value)
-    CG_AVAILABLE_STARTING(__MAC_10_3, __IPHONE_2_0);
+    CG_AVAILABLE_STARTING(10.3, 2.0);
 
 /* Look up the object associated with `key' in `dict' and, if it's a string,
    return the result in `value'. Return true on success; false otherwise. */
 
 CG_EXTERN bool CGPDFDictionaryGetString(CGPDFDictionaryRef cg_nullable dict,
     const char *  key, CGPDFStringRef __nullable * __nullable value)
-    CG_AVAILABLE_STARTING(__MAC_10_3, __IPHONE_2_0);
+    CG_AVAILABLE_STARTING(10.3, 2.0);
 
 /* Look up the object associated with `key' in `dict' and, if it's an array,
    return the result in `value'. Return true on success; false otherwise. */
 
 CG_EXTERN bool CGPDFDictionaryGetArray(CGPDFDictionaryRef cg_nullable dict,
     const char *  key, CGPDFArrayRef __nullable * __nullable value)
-    CG_AVAILABLE_STARTING(__MAC_10_3, __IPHONE_2_0);
+    CG_AVAILABLE_STARTING(10.3, 2.0);
 
 /* Look up the object associated with `key' in `dict' and, if it's a
    dictionary, return the result in `value'. Return true on success; false
@@ -83,14 +83,14 @@
 
 CG_EXTERN bool CGPDFDictionaryGetDictionary(CGPDFDictionaryRef cg_nullable dict,
     const char *  key, CGPDFDictionaryRef __nullable * __nullable value)
-    CG_AVAILABLE_STARTING(__MAC_10_3, __IPHONE_2_0);
+    CG_AVAILABLE_STARTING(10.3, 2.0);
 
 /* Look up the object associated with `key' in `dict' and, if it's a stream,
    return the result in `value'. Return true on success; false otherwise. */
 
 CG_EXTERN bool CGPDFDictionaryGetStream(CGPDFDictionaryRef cg_nullable dict,
     const char *  key, CGPDFStreamRef __nullable * __nullable value)
-    CG_AVAILABLE_STARTING(__MAC_10_3, __IPHONE_2_0);
+    CG_AVAILABLE_STARTING(10.3, 2.0);
 
 /* The callback for `CGPDFDictionaryApplyFunction'. `key' is the current
    key, `value' is the value for `key', and `info' is the parameter passed
@@ -105,7 +105,26 @@
 
 CG_EXTERN void CGPDFDictionaryApplyFunction(CGPDFDictionaryRef cg_nullable dict,
     CGPDFDictionaryApplierFunction cg_nullable function, void * __nullable info)
-    CG_AVAILABLE_STARTING(__MAC_10_3, __IPHONE_2_0);
+    CG_AVAILABLE_STARTING(10.3, 2.0);
+
+/* The block function for `CGPDFDictionaryApplyBlock'. `key' is the current
+   key, `value' is the value for `key', and `info' is the parameter passed
+   to `CGPDFDictionaryApplyBlock'. If the block returns true, the iteration
+   of the dictionary will continue, otherwise if the block returns false,
+   the iterator will stop and return early. */
+
+typedef bool (^CGPDFDictionaryApplierBlock)(const char * key,
+    CGPDFObjectRef value, void * __nullable info);
+
+/* Enumerate all of the keys in `dict', calling the block-function `block' once
+   for each key/value pair. Passes the current key, the associated value, and
+   `info' to `block'. If `block' returns true, iteration will continue over all
+   key/value pairs. If `block' returns false, iteration will stop and return
+   early. */
+
+CG_EXTERN void CGPDFDictionaryApplyBlock(CGPDFDictionaryRef cg_nullable dict,
+    CGPDFDictionaryApplierBlock cg_nullable block, void * __nullable info)
+    CG_AVAILABLE_STARTING(10.14, 12.0);
 
 CF_ASSUME_NONNULL_END
 
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/CoreGraphics.framework/Headers/CGPDFDocument.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/CoreGraphics.framework/Headers/CGPDFDocument.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/CoreGraphics.framework/Headers/CGPDFDocument.h	2018-03-13 23:53:07.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/CoreGraphics.framework/Headers/CGPDFDocument.h	2018-05-19 01:44:03.000000000 -0700
@@ -67,53 +67,53 @@
 /* Key:   kCGPDFOutlineTitle */
 /* Value: CFString */
 CG_EXTERN const CFStringRef kCGPDFOutlineTitle
-    CG_AVAILABLE_STARTING(__MAC_10_13, __IPHONE_11_0);
+    CG_AVAILABLE_STARTING(10.13, 11.0);
 
 /* Key:   kCGPDFOutlineChildren */
 /* Value: CFArray of CFDictionaries */
 CG_EXTERN const CFStringRef kCGPDFOutlineChildren
-    CG_AVAILABLE_STARTING(__MAC_10_13, __IPHONE_11_0);
+    CG_AVAILABLE_STARTING(10.13, 11.0);
 
 /* Key:   kCGPDFOutlineDestination */
 /* Value: CFNumber (for a one-indexed page number) or CFURL */
 CG_EXTERN const CFStringRef kCGPDFOutlineDestination
-    CG_AVAILABLE_STARTING(__MAC_10_13, __IPHONE_11_0);
+    CG_AVAILABLE_STARTING(10.13, 11.0);
 
 /* Key:   kCGPDFOutlineDestinationRect */
 /* Value: CFDictionary from CGRectCreateDictionaryRepresentation. Only valid when the destination is a page number. */
 CG_EXTERN const CFStringRef kCGPDFOutlineDestinationRect
-    CG_AVAILABLE_STARTING(__MAC_10_13, __IPHONE_11_0);
+    CG_AVAILABLE_STARTING(10.13, 11.0);
 
 /* Create a PDF document, using `provider' to obtain the document's data. */
 
 CG_EXTERN CGPDFDocumentRef __nullable CGPDFDocumentCreateWithProvider(
     CGDataProviderRef cg_nullable provider)
-    CG_AVAILABLE_STARTING(__MAC_10_0, __IPHONE_2_0);
+    CG_AVAILABLE_STARTING(10.0, 2.0);
 
 /* Create a PDF document from `url'. */
 
 CG_EXTERN CGPDFDocumentRef __nullable CGPDFDocumentCreateWithURL(
     CFURLRef cg_nullable url)
-    CG_AVAILABLE_STARTING(__MAC_10_0, __IPHONE_2_0);
+    CG_AVAILABLE_STARTING(10.0, 2.0);
 
 /* Equivalent to `CFRetain(document)', except it doesn't crash (as CFRetain
    does) if `document' is NULL. */
 
 CG_EXTERN CGPDFDocumentRef cg_nullable CGPDFDocumentRetain(
     CGPDFDocumentRef cg_nullable document)
-    CG_AVAILABLE_STARTING(__MAC_10_0, __IPHONE_2_0);
+    CG_AVAILABLE_STARTING(10.0, 2.0);
 
 /* Equivalent to `CFRelease(document)', except it doesn't crash (as
    CFRelease does) if `document' is NULL. */
 
 CG_EXTERN void CGPDFDocumentRelease(CGPDFDocumentRef cg_nullable document)
-    CG_AVAILABLE_STARTING(__MAC_10_0, __IPHONE_2_0);
+    CG_AVAILABLE_STARTING(10.0, 2.0);
 
 /* Return the major and minor version numbers of `document'. */
 
 CG_EXTERN void CGPDFDocumentGetVersion(CGPDFDocumentRef cg_nullable document,
   int *  majorVersion, int *  minorVersion)
-    CG_AVAILABLE_STARTING(__MAC_10_3, __IPHONE_2_0);
+    CG_AVAILABLE_STARTING(10.3, 2.0);
 
 /* Return true if the PDF file associated with `document' is encrypted;
    false otherwise. If the PDF file is encrypted, then a password must be
@@ -121,7 +121,7 @@
    enable different operations. */
 
 CG_EXTERN bool CGPDFDocumentIsEncrypted(CGPDFDocumentRef cg_nullable document)
-    CG_AVAILABLE_STARTING(__MAC_10_2, __IPHONE_2_0);
+    CG_AVAILABLE_STARTING(10.2, 2.0);
 
 /* Use `password' to decrypt `document' and grant permission for certain
    operations. Returns true if `password' is a valid password; false
@@ -129,14 +129,14 @@
 
 CG_EXTERN bool CGPDFDocumentUnlockWithPassword(
     CGPDFDocumentRef cg_nullable document, const char *  password)
-    CG_AVAILABLE_STARTING(__MAC_10_2, __IPHONE_2_0);
+    CG_AVAILABLE_STARTING(10.2, 2.0);
 
 /* Return true if `document' is unlocked; false otherwise. A document is
    unlocked if it isn't encrypted, or if it is encrypted and a valid
    password was specified with `CGPDFDocumentUnlockWithPassword'. */
 
 CG_EXTERN bool CGPDFDocumentIsUnlocked(CGPDFDocumentRef cg_nullable document)
-    CG_AVAILABLE_STARTING(__MAC_10_2, __IPHONE_2_0);
+    CG_AVAILABLE_STARTING(10.2, 2.0);
 
 /* Return true if `document' allows printing; false otherwise. Typically,
    this function returns false only if the document is encrypted and the
@@ -144,7 +144,7 @@
    printing. */
 
 CG_EXTERN bool CGPDFDocumentAllowsPrinting(CGPDFDocumentRef cg_nullable document)
-    CG_AVAILABLE_STARTING(__MAC_10_2, __IPHONE_2_0);
+    CG_AVAILABLE_STARTING(10.2, 2.0);
 
 /* Return true if `document' allows copying; false otherwise. Typically,
    this function returns false only if the document is encrypted and the
@@ -152,53 +152,53 @@
    copying. */
 
 CG_EXTERN bool CGPDFDocumentAllowsCopying(CGPDFDocumentRef cg_nullable document)
-    CG_AVAILABLE_STARTING(__MAC_10_2, __IPHONE_2_0);
+    CG_AVAILABLE_STARTING(10.2, 2.0);
 
 /* Return the number of pages in `document'. */
 
 CG_EXTERN size_t CGPDFDocumentGetNumberOfPages(
     CGPDFDocumentRef cg_nullable document)
-    CG_AVAILABLE_STARTING(__MAC_10_0, __IPHONE_2_0);
+    CG_AVAILABLE_STARTING(10.0, 2.0);
 
 /* Return the page corresponding to `pageNumber', or NULL if no such page
    exists in the document. Pages are numbered starting at 1. */
 
 CG_EXTERN CGPDFPageRef __nullable CGPDFDocumentGetPage(
     CGPDFDocumentRef cg_nullable document, size_t pageNumber)
-    CG_AVAILABLE_STARTING(__MAC_10_3, __IPHONE_2_0);
+    CG_AVAILABLE_STARTING(10.3, 2.0);
 
 /* Return the document catalog of `document'. */
 
 CG_EXTERN CGPDFDictionaryRef __nullable CGPDFDocumentGetCatalog(
     CGPDFDocumentRef cg_nullable document)
-    CG_AVAILABLE_STARTING(__MAC_10_3, __IPHONE_2_0);
+    CG_AVAILABLE_STARTING(10.3, 2.0);
 
 /* Return the info dictionary of `document'. */
 
 CG_EXTERN CGPDFDictionaryRef __nullable CGPDFDocumentGetInfo(
     CGPDFDocumentRef cg_nullable document)
-    CG_AVAILABLE_STARTING(__MAC_10_4, __IPHONE_2_0);
+    CG_AVAILABLE_STARTING(10.4, 2.0);
 
 /* Return the "file identifier" array of `document'. */
 
 CG_EXTERN CGPDFArrayRef __nullable CGPDFDocumentGetID(
     CGPDFDocumentRef cg_nullable document)
-    CG_AVAILABLE_STARTING(__MAC_10_4, __IPHONE_2_0);
+    CG_AVAILABLE_STARTING(10.4, 2.0);
 
 /* Return the CFTypeID for CGPDFDocumentRefs. */
 
 CG_EXTERN CFTypeID CGPDFDocumentGetTypeID(void)
-    CG_AVAILABLE_STARTING(__MAC_10_2, __IPHONE_2_0);
+    CG_AVAILABLE_STARTING(10.2, 2.0);
 
 /* Return the document outline in the form of a CFDictionary tree containing the kCGPDFOutline keys. */
 
 CG_EXTERN __nullable CFDictionaryRef CGPDFDocumentGetOutline(CGPDFDocumentRef document)
-    CG_AVAILABLE_STARTING(__MAC_10_13, __IPHONE_11_0);
+    CG_AVAILABLE_STARTING(10.13, 11.0);
 
 /* Return the document access permissions. */
 
 CG_EXTERN CGPDFAccessPermissions CGPDFDocumentGetAccessPermissions(CGPDFDocumentRef document)
-    CG_AVAILABLE_STARTING(__MAC_10_13, __IPHONE_11_0);
+    CG_AVAILABLE_STARTING(10.13, 11.0);
 
 /* The following functions are deprecated in favor of the CGPDFPage API. */
 
@@ -207,8 +207,7 @@
 
 CG_EXTERN CGRect CGPDFDocumentGetMediaBox(CGPDFDocumentRef cg_nullable document,
     int page)
-    CG_AVAILABLE_BUT_DEPRECATED(__MAC_10_0, __MAC_10_5,
-                                __IPHONE_NA, __IPHONE_NA);
+    CG_AVAILABLE_BUT_DEPRECATED(10.0, 10.5) CG_UNAVAILABLE_EMBEDDED;
 
 /* DEPRECATED; return the crop box of page number `page' in `document'.
    CGRectNull is returned if cannot find `page' in `document'. */
@@ -216,40 +215,35 @@
 
 CG_EXTERN CGRect CGPDFDocumentGetCropBox(CGPDFDocumentRef cg_nullable document,
     int page)
-    CG_AVAILABLE_BUT_DEPRECATED(__MAC_10_0, __MAC_10_5,
-                                __IPHONE_NA, __IPHONE_NA);
+    CG_AVAILABLE_BUT_DEPRECATED(10.0, 10.5) CG_UNAVAILABLE_EMBEDDED;
 
 /* DEPRECATED; return the bleed box of page number `page' in `document'.
    CGRectNull is returned if cannot find `page' in `document'. */
 
 CG_EXTERN CGRect CGPDFDocumentGetBleedBox(CGPDFDocumentRef cg_nullable document,
     int page)
-    CG_AVAILABLE_BUT_DEPRECATED(__MAC_10_0, __MAC_10_5,
-                                __IPHONE_NA, __IPHONE_NA);
+    CG_AVAILABLE_BUT_DEPRECATED(10.0, 10.5) CG_UNAVAILABLE_EMBEDDED;
 
 /* DEPRECATED; return the trim box of page number `page' in `document'.
    CGRectNull is returned if cannot find `page' in `document'. */
 
 CG_EXTERN CGRect CGPDFDocumentGetTrimBox(CGPDFDocumentRef cg_nullable document,
     int page)
-    CG_AVAILABLE_BUT_DEPRECATED(__MAC_10_0, __MAC_10_5,
-                                __IPHONE_NA, __IPHONE_NA);
+    CG_AVAILABLE_BUT_DEPRECATED(10.0, 10.5) CG_UNAVAILABLE_EMBEDDED;
 
 /* DEPRECATED; return the art box of page number `page' in `document'.
   CGRectNull is returned if cannot find `page' in `document'. */
 
 CG_EXTERN CGRect CGPDFDocumentGetArtBox(CGPDFDocumentRef cg_nullable document,
     int page)
-    CG_AVAILABLE_BUT_DEPRECATED(__MAC_10_0, __MAC_10_5,
-                                __IPHONE_NA, __IPHONE_NA);
+    CG_AVAILABLE_BUT_DEPRECATED(10.0, 10.5) CG_UNAVAILABLE_EMBEDDED;
 
 /* DEPRECATED; return the rotation angle (in degrees) of page number `page'
    in `document'. 0 if if cannot find `page' in `document'.*/
 
 CG_EXTERN int CGPDFDocumentGetRotationAngle(CGPDFDocumentRef cg_nullable document,
     int page)
-    CG_AVAILABLE_BUT_DEPRECATED(__MAC_10_0, __MAC_10_5,
-                                __IPHONE_NA, __IPHONE_NA);
+    CG_AVAILABLE_BUT_DEPRECATED(10.0, 10.5) CG_UNAVAILABLE_EMBEDDED;
 
 CF_ASSUME_NONNULL_END
 
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/CoreGraphics.framework/Headers/CGPDFObject.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/CoreGraphics.framework/Headers/CGPDFObject.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/CoreGraphics.framework/Headers/CGPDFObject.h	2018-03-01 01:48:36.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/CoreGraphics.framework/Headers/CGPDFObject.h	2018-05-19 01:44:03.000000000 -0700
@@ -47,7 +47,7 @@
 /* Return the type of `object'. */
 
 CG_EXTERN CGPDFObjectType CGPDFObjectGetType(CGPDFObjectRef cg_nullable object)
-    CG_AVAILABLE_STARTING(__MAC_10_3, __IPHONE_2_0);
+    CG_AVAILABLE_STARTING(10.3, 2.0);
 
 /* Get the value of `object'. If the type of `object' is equal to `type',
    then copy the value of `object' to `value' (if it's non-NULL) and return
@@ -58,7 +58,7 @@
 
 CG_EXTERN bool CGPDFObjectGetValue(CGPDFObjectRef cg_nullable object,
     CGPDFObjectType type, void * __nullable value)
-    CG_AVAILABLE_STARTING(__MAC_10_3, __IPHONE_2_0);
+    CG_AVAILABLE_STARTING(10.3, 2.0);
 
 CF_ASSUME_NONNULL_END
 
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/CoreGraphics.framework/Headers/CGPDFOperatorTable.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/CoreGraphics.framework/Headers/CGPDFOperatorTable.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/CoreGraphics.framework/Headers/CGPDFOperatorTable.h	2018-03-01 01:48:36.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/CoreGraphics.framework/Headers/CGPDFOperatorTable.h	2018-05-19 01:44:03.000000000 -0700
@@ -23,26 +23,26 @@
 /* Return an empty operator table. */
 
 CG_EXTERN CGPDFOperatorTableRef __nullable CGPDFOperatorTableCreate(void)
-    CG_AVAILABLE_STARTING(__MAC_10_4, __IPHONE_2_0);
+    CG_AVAILABLE_STARTING(10.4, 2.0);
 
 /* Increment the retain count of `table'. */
 
 CG_EXTERN CGPDFOperatorTableRef cg_nullable CGPDFOperatorTableRetain(
     CGPDFOperatorTableRef cg_nullable table)
-    CG_AVAILABLE_STARTING(__MAC_10_4, __IPHONE_2_0);
+    CG_AVAILABLE_STARTING(10.4, 2.0);
 
 /* Decrement the retain count of `table'. */
 
 CG_EXTERN void CGPDFOperatorTableRelease(
     CGPDFOperatorTableRef cg_nullable table)
-    CG_AVAILABLE_STARTING(__MAC_10_4, __IPHONE_2_0);
+    CG_AVAILABLE_STARTING(10.4, 2.0);
 
 /* Set the callback for the operator named `name' to `callback' */
 
 CG_EXTERN void CGPDFOperatorTableSetCallback(
     CGPDFOperatorTableRef cg_nullable table,
     const char * cg_nullable name, CGPDFOperatorCallback cg_nullable callback)
-    CG_AVAILABLE_STARTING(__MAC_10_4, __IPHONE_2_0);
+    CG_AVAILABLE_STARTING(10.4, 2.0);
 
 CF_ASSUME_NONNULL_END
 
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/CoreGraphics.framework/Headers/CGPDFPage.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/CoreGraphics.framework/Headers/CGPDFPage.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/CoreGraphics.framework/Headers/CGPDFPage.h	2018-03-01 01:48:36.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/CoreGraphics.framework/Headers/CGPDFPage.h	2018-05-19 01:44:03.000000000 -0700
@@ -31,24 +31,24 @@
    does) if `page' is NULL. */
 
 CG_EXTERN CGPDFPageRef __nullable CGPDFPageRetain(CGPDFPageRef cg_nullable page)
-    CG_AVAILABLE_STARTING(__MAC_10_3, __IPHONE_2_0);
+    CG_AVAILABLE_STARTING(10.3, 2.0);
 
 /* Equivalent to `CFRelease(page)', except it doesn't crash (as CFRelease
    does) if `page' is NULL. */
 
 CG_EXTERN void CGPDFPageRelease(CGPDFPageRef cg_nullable page)
-    CG_AVAILABLE_STARTING(__MAC_10_3, __IPHONE_2_0);
+    CG_AVAILABLE_STARTING(10.3, 2.0);
 
 /* Return the document of `page'. */
 
 CG_EXTERN CGPDFDocumentRef __nullable CGPDFPageGetDocument(
     CGPDFPageRef cg_nullable page)
-    CG_AVAILABLE_STARTING(__MAC_10_3, __IPHONE_2_0);
+    CG_AVAILABLE_STARTING(10.3, 2.0);
 
 /* Return the page number of `page'. */
 
 CG_EXTERN size_t CGPDFPageGetPageNumber(CGPDFPageRef cg_nullable page)
-    CG_AVAILABLE_STARTING(__MAC_10_3, __IPHONE_2_0);
+    CG_AVAILABLE_STARTING(10.3, 2.0);
 
 /* Return the rectangle associated with `box' in `page'. This is the value
    of the corresponding entry (such as /MediaBox, /ArtBox, and so on) in the
@@ -56,14 +56,14 @@
    or `box' is not a valid CGPDFBox. */
 
 CG_EXTERN CGRect CGPDFPageGetBoxRect(CGPDFPageRef cg_nullable page, CGPDFBox box)
-    CG_AVAILABLE_STARTING(__MAC_10_3, __IPHONE_2_0);
+    CG_AVAILABLE_STARTING(10.3, 2.0);
 
 /* Return the rotation angle (in degrees) of `page'. This is the value of
    the /Rotate entry in the page's dictionary. Return 0 if `page' is not a valid
    CGPDFPageRef. */
 
 CG_EXTERN int CGPDFPageGetRotationAngle(CGPDFPageRef cg_nullable page)
-    CG_AVAILABLE_STARTING(__MAC_10_3, __IPHONE_2_0);
+    CG_AVAILABLE_STARTING(10.3, 2.0);
 
 /* Return a transform mapping the box specified by `box' to `rect' as
    follows:
@@ -81,18 +81,18 @@
 CG_EXTERN CGAffineTransform CGPDFPageGetDrawingTransform(
     CGPDFPageRef cg_nullable page, CGPDFBox box, CGRect rect, int rotate,
     bool preserveAspectRatio)
-    CG_AVAILABLE_STARTING(__MAC_10_3, __IPHONE_2_0);
+    CG_AVAILABLE_STARTING(10.3, 2.0);
 
 /* Return the dictionary of `page'. */
 
 CG_EXTERN CGPDFDictionaryRef __nullable CGPDFPageGetDictionary(
     CGPDFPageRef cg_nullable page)
-    CG_AVAILABLE_STARTING(__MAC_10_3, __IPHONE_2_0);
+    CG_AVAILABLE_STARTING(10.3, 2.0);
 
 /* Return the CFTypeID for CGPDFPageRefs. */
 
 CG_EXTERN CFTypeID CGPDFPageGetTypeID(void)
-    CG_AVAILABLE_STARTING(__MAC_10_3, __IPHONE_2_0);
+    CG_AVAILABLE_STARTING(10.3, 2.0);
 
 CF_ASSUME_NONNULL_END
 
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/CoreGraphics.framework/Headers/CGPDFScanner.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/CoreGraphics.framework/Headers/CGPDFScanner.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/CoreGraphics.framework/Headers/CGPDFScanner.h	2018-04-25 16:32:40.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/CoreGraphics.framework/Headers/CGPDFScanner.h	2018-05-19 01:44:03.000000000 -0700
@@ -23,79 +23,79 @@
 CG_EXTERN CGPDFScannerRef  CGPDFScannerCreate(
     CGPDFContentStreamRef  cs,
     CGPDFOperatorTableRef __nullable table, void * __nullable info)
-    CG_AVAILABLE_STARTING(__MAC_10_4, __IPHONE_2_0);
+    CG_AVAILABLE_STARTING(10.4, 2.0);
 
 /* Retain `scanner'. */
 
 CG_EXTERN CGPDFScannerRef cg_nullable CGPDFScannerRetain(
     CGPDFScannerRef cg_nullable scanner)
-    CG_AVAILABLE_STARTING(__MAC_10_4, __IPHONE_2_0);
+    CG_AVAILABLE_STARTING(10.4, 2.0);
 
 /* Release `scanner'. */
 
 CG_EXTERN void CGPDFScannerRelease(CGPDFScannerRef cg_nullable scanner)
-    CG_AVAILABLE_STARTING(__MAC_10_4, __IPHONE_2_0);
+    CG_AVAILABLE_STARTING(10.4, 2.0);
 
 /* Scan the content stream of `scanner'. Returns true if the entire stream
    was scanned successfully; false if scanning failed for some reason (for
    example, if the stream's data is corrupted). */
 
 CG_EXTERN bool CGPDFScannerScan(CGPDFScannerRef cg_nullable scanner)
-    CG_AVAILABLE_STARTING(__MAC_10_4, __IPHONE_2_0);
+    CG_AVAILABLE_STARTING(10.4, 2.0);
 
 /* Return the content stream associated with `scanner'. */
 
 CG_EXTERN CGPDFContentStreamRef  CGPDFScannerGetContentStream(
     CGPDFScannerRef  scanner)
-    CG_AVAILABLE_STARTING(__MAC_10_4, __IPHONE_2_0);
+    CG_AVAILABLE_STARTING(10.4, 2.0);
 
 /* Pop an object from the stack of `scanner' and return it in `value'. */
 
 CG_EXTERN bool CGPDFScannerPopObject(CGPDFScannerRef  scanner,
     CGPDFObjectRef __nullable * __nullable value)
-    CG_AVAILABLE_STARTING(__MAC_10_4, __IPHONE_2_0);
+    CG_AVAILABLE_STARTING(10.4, 2.0);
 
 /* Pop an object from the stack of `scanner' and, if it's a boolean, return
    it in `value'. Return false if the top of the stack isn't a boolean. */
 
 CG_EXTERN bool CGPDFScannerPopBoolean(CGPDFScannerRef  scanner,
     CGPDFBoolean * __nullable value)
-    CG_AVAILABLE_STARTING(__MAC_10_4, __IPHONE_2_0);
+    CG_AVAILABLE_STARTING(10.4, 2.0);
 
 /* Pop an object from the stack of `scanner' and, if it's an integer, return
    it in `value'. Return false if the top of the stack isn't an integer. */
 
 CG_EXTERN bool CGPDFScannerPopInteger(CGPDFScannerRef  scanner,
     CGPDFInteger * __nullable value)
-    CG_AVAILABLE_STARTING(__MAC_10_4, __IPHONE_2_0);
+    CG_AVAILABLE_STARTING(10.4, 2.0);
 
 /* Pop an object from the stack of `scanner' and, if it's a number, return
    it in `value'. Return false if the top of the stack isn't a number. */
 
 CG_EXTERN bool CGPDFScannerPopNumber(CGPDFScannerRef  scanner,
     CGPDFReal * __nullable value)
-    CG_AVAILABLE_STARTING(__MAC_10_4, __IPHONE_2_0);
+    CG_AVAILABLE_STARTING(10.4, 2.0);
 
 /* Pop an object from the stack of `scanner' and, if it's a name, return it
    in `value'. Return false if the top of the stack isn't a name. */
 
 CG_EXTERN bool CGPDFScannerPopName(CGPDFScannerRef  scanner,
     const char * __nullable * __nullable value)
-    CG_AVAILABLE_STARTING(__MAC_10_4, __IPHONE_2_0);
+    CG_AVAILABLE_STARTING(10.4, 2.0);
 
 /* Pop an object from the stack of `scanner' and, if it's a string, return
    it in `value'. Return false if the top of the stack isn't a string. */
 
 CG_EXTERN bool CGPDFScannerPopString(CGPDFScannerRef  scanner,
     CGPDFStringRef __nullable * __nullable value)
-    CG_AVAILABLE_STARTING(__MAC_10_4, __IPHONE_2_0);
+    CG_AVAILABLE_STARTING(10.4, 2.0);
 
 /* Pop an object from the stack of `scanner' and, if it's an array, return
    it in `value'. Return false if the top of the stack isn't an array. */
 
 CG_EXTERN bool CGPDFScannerPopArray(CGPDFScannerRef  scanner,
     CGPDFArrayRef __nullable * __nullable value)
-    CG_AVAILABLE_STARTING(__MAC_10_4, __IPHONE_2_0);
+    CG_AVAILABLE_STARTING(10.4, 2.0);
 
 /* Pop an object from the stack of `scanner' and, if it's a dictionary,
    return it in `value'. Return false if the top of the stack isn't a
@@ -103,14 +103,14 @@
 
 CG_EXTERN bool CGPDFScannerPopDictionary(CGPDFScannerRef  scanner,
     CGPDFDictionaryRef __nullable * __nullable value)
-    CG_AVAILABLE_STARTING(__MAC_10_4, __IPHONE_2_0);
+    CG_AVAILABLE_STARTING(10.4, 2.0);
 
 /* Pop an object from the stack of `scanner' and, if it's a stream, return
    it in `value'. Return false if the top of the stack isn't a stream. */
 
 CG_EXTERN bool CGPDFScannerPopStream(CGPDFScannerRef  scanner,
     CGPDFStreamRef __nullable * __nullable value)
-    CG_AVAILABLE_STARTING(__MAC_10_4, __IPHONE_2_0);
+    CG_AVAILABLE_STARTING(10.4, 2.0);
 
 CF_ASSUME_NONNULL_END
 
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/CoreGraphics.framework/Headers/CGPDFStream.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/CoreGraphics.framework/Headers/CGPDFStream.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/CoreGraphics.framework/Headers/CGPDFStream.h	2018-03-01 01:48:36.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/CoreGraphics.framework/Headers/CGPDFStream.h	2018-05-19 01:44:03.000000000 -0700
@@ -28,14 +28,14 @@
 
 CG_EXTERN CGPDFDictionaryRef __nullable CGPDFStreamGetDictionary(
     CGPDFStreamRef cg_nullable stream)
-    CG_AVAILABLE_STARTING(__MAC_10_3, __IPHONE_2_0);
+    CG_AVAILABLE_STARTING(10.3, 2.0);
 
 /* Return the data of `stream'. */
 
 CG_EXTERN CFDataRef __nullable CGPDFStreamCopyData(
     CGPDFStreamRef cg_nullable stream,
     CGPDFDataFormat * cg_nullable format)
-    CG_AVAILABLE_STARTING(__MAC_10_3, __IPHONE_2_0);
+    CG_AVAILABLE_STARTING(10.3, 2.0);
 
 CF_ASSUME_NONNULL_END
 
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/CoreGraphics.framework/Headers/CGPDFString.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/CoreGraphics.framework/Headers/CGPDFString.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/CoreGraphics.framework/Headers/CGPDFString.h	2018-03-01 01:48:36.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/CoreGraphics.framework/Headers/CGPDFString.h	2018-05-19 01:44:03.000000000 -0700
@@ -22,13 +22,13 @@
 /* Return the length of `string'. */
 
 CG_EXTERN size_t CGPDFStringGetLength(CGPDFStringRef cg_nullable string)
-    CG_AVAILABLE_STARTING(__MAC_10_3, __IPHONE_2_0);
+    CG_AVAILABLE_STARTING(10.3, 2.0);
 
 /* Return a pointer to the bytes of `string'. */
 
 CG_EXTERN const unsigned char * __nullable CGPDFStringGetBytePtr(
     CGPDFStringRef cg_nullable string)
-    CG_AVAILABLE_STARTING(__MAC_10_3, __IPHONE_2_0);
+    CG_AVAILABLE_STARTING(10.3, 2.0);
 
 /* Return a CFString representing `string' as a "text string". See Section
    3.8.1 "Text Strings", PDF Reference: Adobe PDF version 1.6 (5th ed.) for
@@ -36,14 +36,14 @@
 
 CG_EXTERN CFStringRef __nullable CGPDFStringCopyTextString(
     CGPDFStringRef cg_nullable string)
-    CG_AVAILABLE_STARTING(__MAC_10_3, __IPHONE_2_0);
+    CG_AVAILABLE_STARTING(10.3, 2.0);
 
 /* Convert `string' to a CFDate. See Section 3.8.3 "Dates", PDF Reference:
    Adobe PDF version 1.6 (5th ed.) for more information. */
 
 CG_EXTERN CFDateRef __nullable CGPDFStringCopyDate(
     CGPDFStringRef cg_nullable string)
-    CG_AVAILABLE_STARTING(__MAC_10_4, __IPHONE_2_0);
+    CG_AVAILABLE_STARTING(10.4, 2.0);
 
 CF_ASSUME_NONNULL_END
 
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/CoreGraphics.framework/Headers/CGPSConverter.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/CoreGraphics.framework/Headers/CGPSConverter.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/CoreGraphics.framework/Headers/CGPSConverter.h	2018-03-01 01:48:36.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/CoreGraphics.framework/Headers/CGPSConverter.h	2018-05-19 01:44:03.000000000 -0700
@@ -86,7 +86,7 @@
 CG_EXTERN CGPSConverterRef __nullable CGPSConverterCreate(void * __nullable info,
     const CGPSConverterCallbacks *  callbacks,
     CFDictionaryRef __nullable options)
-    CG_AVAILABLE_STARTING(__MAC_10_3, __IPHONE_NA);
+    CG_AVAILABLE_STARTING(10.3);
 
 /* Use `converter' to convert PostScript data to PDF data. The PostScript
    data is supplied by `provider'; the resulting PDF is written to
@@ -95,23 +95,23 @@
 CG_EXTERN bool CGPSConverterConvert(CGPSConverterRef  converter,
     CGDataProviderRef  provider, CGDataConsumerRef  consumer,
     CFDictionaryRef __nullable options)
-    CG_AVAILABLE_STARTING(__MAC_10_3, __IPHONE_NA);
+    CG_AVAILABLE_STARTING(10.3);
 
 /* Tell the `converter' to abort conversion at the next possible
    opportunity. */
 
 CG_EXTERN bool CGPSConverterAbort(CGPSConverterRef  converter)
-    CG_AVAILABLE_STARTING(__MAC_10_3, __IPHONE_NA);
+    CG_AVAILABLE_STARTING(10.3);
 
 /* Return true if `converter' is currently converting data. */
 
 CG_EXTERN bool CGPSConverterIsConverting(CGPSConverterRef  converter)
-    CG_AVAILABLE_STARTING(__MAC_10_3, __IPHONE_NA);
+    CG_AVAILABLE_STARTING(10.3);
 
 /* Return the CFTypeID of the CGPSConverter class. */
 
 CG_EXTERN CFTypeID CGPSConverterGetTypeID(void)
-  CG_AVAILABLE_STARTING(__MAC_10_3, __IPHONE_NA);
+  CG_AVAILABLE_STARTING(10.3);
 
 CF_ASSUME_NONNULL_END
 
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/CoreGraphics.framework/Headers/CGPath.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/CoreGraphics.framework/Headers/CGPath.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/CoreGraphics.framework/Headers/CGPath.h	2018-03-01 01:48:36.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/CoreGraphics.framework/Headers/CGPath.h	2018-05-31 01:40:24.000000000 -0700
@@ -39,35 +39,35 @@
 /* Return the CFTypeID for CGPathRefs. */
 
 CG_EXTERN CFTypeID CGPathGetTypeID(void)
-    CG_AVAILABLE_STARTING(__MAC_10_2, __IPHONE_2_0);
+    CG_AVAILABLE_STARTING(10.2, 2.0);
 
 /* Create a mutable path. */
 
 CG_EXTERN CGMutablePathRef  CGPathCreateMutable(void)
-    CG_AVAILABLE_STARTING(__MAC_10_2, __IPHONE_2_0);
+    CG_AVAILABLE_STARTING(10.2, 2.0);
 
 /* Create a copy of `path'. */
 
 CG_EXTERN CGPathRef __nullable CGPathCreateCopy(CGPathRef cg_nullable path)
-    CG_AVAILABLE_STARTING(__MAC_10_2, __IPHONE_2_0);
+    CG_AVAILABLE_STARTING(10.2, 2.0);
 
 /* Create a copy of `path' transformed by `transform'. */
 
 CG_EXTERN CGPathRef __nullable CGPathCreateCopyByTransformingPath(
     CGPathRef cg_nullable path, const CGAffineTransform * __nullable transform)
-    CG_AVAILABLE_STARTING(__MAC_10_7, __IPHONE_5_0);
+    CG_AVAILABLE_STARTING(10.7, 5.0);
 
 /* Create a mutable copy of `path'. */
 
 CG_EXTERN CGMutablePathRef __nullable CGPathCreateMutableCopy(
     CGPathRef cg_nullable path)
-    CG_AVAILABLE_STARTING(__MAC_10_2, __IPHONE_2_0);
+    CG_AVAILABLE_STARTING(10.2, 2.0);
 
 /* Create a mutable copy of `path' transformed by `transform'. */
 
 CG_EXTERN CGMutablePathRef __nullable CGPathCreateMutableCopyByTransformingPath(
     CGPathRef cg_nullable path, const CGAffineTransform * __nullable transform)
-    CG_AVAILABLE_STARTING(__MAC_10_7, __IPHONE_5_0);
+    CG_AVAILABLE_STARTING(10.7, 5.0);
 
 /* Return a path representing a rectangle bounded by `rect'. The rectangle
    forms a complete subpath of the path --- that is, it begins with a "move
@@ -78,7 +78,7 @@
 
 CG_EXTERN CGPathRef  CGPathCreateWithRect(CGRect rect,
     const CGAffineTransform * __nullable transform)
-    CG_AVAILABLE_STARTING(__MAC_10_5, __IPHONE_4_0);
+    CG_AVAILABLE_STARTING(10.5, 4.0);
 
 /* Return a path representing an ellipse bounded by `rect'. The ellipse is
    approximated by a sequence of Bézier curves. The center of the ellipse is
@@ -94,7 +94,7 @@
 
 CG_EXTERN CGPathRef  CGPathCreateWithEllipseInRect(CGRect rect,
     const CGAffineTransform * __nullable transform)
-    CG_AVAILABLE_STARTING(__MAC_10_7, __IPHONE_5_0);
+    CG_AVAILABLE_STARTING(10.7, 5.0);
 
 /* Return a path representing a rounded rectangle. The rounded rectangle
    coincides with the edges of `rect'. Each corner is consists of
@@ -108,7 +108,7 @@
 CG_EXTERN CGPathRef  CGPathCreateWithRoundedRect(CGRect rect,
     CGFloat cornerWidth, CGFloat cornerHeight,
     const CGAffineTransform * __nullable transform)
-    CG_AVAILABLE_STARTING(__MAC_10_9, __IPHONE_7_0);
+    CG_AVAILABLE_STARTING(10.9, 7.0);
 
 /* Add a rounded rectangle to `path'. The rounded rectangle coincides with
    the edges of `rect'. Each corner is consists of one-quarter of an ellipse
@@ -122,7 +122,7 @@
 CG_EXTERN void CGPathAddRoundedRect(CGMutablePathRef cg_nullable path,
     const CGAffineTransform * __nullable transform, CGRect rect,
     CGFloat cornerWidth, CGFloat cornerHeight)
-    CG_AVAILABLE_STARTING(__MAC_10_9, __IPHONE_7_0);
+    CG_AVAILABLE_STARTING(10.9, 7.0);
 
 /* Create a dashed path from `path'. The parameters `phase', `lengths', and
    `count' have the same meaning as the corresponding parameters for
@@ -133,7 +133,7 @@
 CG_EXTERN CGPathRef __nullable CGPathCreateCopyByDashingPath(
     CGPathRef cg_nullable path, const CGAffineTransform * __nullable transform,
     CGFloat phase, const CGFloat * __nullable lengths, size_t count)
-    CG_AVAILABLE_STARTING(__MAC_10_7, __IPHONE_5_0);
+    CG_AVAILABLE_STARTING(10.7, 5.0);
 
 /* Create a stroked path from `path'. The parameters `lineWidth', `lineCap',
    `lineJoin', and `miterLimit' have the same meaning as the corresponding
@@ -145,25 +145,25 @@
     CGPathRef cg_nullable path, const CGAffineTransform * __nullable transform,
     CGFloat lineWidth, CGLineCap lineCap,
     CGLineJoin lineJoin, CGFloat miterLimit)
-    CG_AVAILABLE_STARTING(__MAC_10_7, __IPHONE_5_0);
+    CG_AVAILABLE_STARTING(10.7, 5.0);
 
 /* Equivalent to `CFRetain(path)', except it doesn't crash (as CFRetain
    does) if `path' is NULL. */
 
 CG_EXTERN CGPathRef cg_nullable CGPathRetain(CGPathRef cg_nullable path)
-    CG_AVAILABLE_STARTING(__MAC_10_2, __IPHONE_2_0);
+    CG_AVAILABLE_STARTING(10.2, 2.0);
 
 /* Equivalent to `CFRelease(path)', except it doesn't crash (as CFRelease
    does) if `path' is NULL. */
 
 CG_EXTERN void CGPathRelease(CGPathRef cg_nullable path)
-    CG_AVAILABLE_STARTING(__MAC_10_2, __IPHONE_2_0);
+    CG_AVAILABLE_STARTING(10.2, 2.0);
 
 /* Return true if `path1' is equal to `path2'; false otherwise. */
 
 CG_EXTERN bool CGPathEqualToPath(CGPathRef cg_nullable path1,
     CGPathRef cg_nullable path2)
-    CG_AVAILABLE_STARTING(__MAC_10_2, __IPHONE_2_0);
+    CG_AVAILABLE_STARTING(10.2, 2.0);
 
 /*** Path construction functions. ***/
 
@@ -172,7 +172,7 @@
 
 CG_EXTERN void CGPathMoveToPoint(CGMutablePathRef cg_nullable path,
     const CGAffineTransform * __nullable m, CGFloat x, CGFloat y)
-    CG_AVAILABLE_STARTING(__MAC_10_2, __IPHONE_2_0);
+    CG_AVAILABLE_STARTING(10.2, 2.0);
 
 /* Append a straight line segment from the current point to `(x, y)' in
    `path' and move the current point to `(x, y)'. If `m' is non-NULL, then
@@ -180,7 +180,7 @@
 
 CG_EXTERN void CGPathAddLineToPoint(CGMutablePathRef cg_nullable path,
     const CGAffineTransform * __nullable m, CGFloat x, CGFloat y)
-    CG_AVAILABLE_STARTING(__MAC_10_2, __IPHONE_2_0);
+    CG_AVAILABLE_STARTING(10.2, 2.0);
 
 /* Append a quadratic curve from the current point to `(x, y)' with control
    point `(cpx, cpy)' in `path' and move the current point to `(x, y)'. If
@@ -189,7 +189,7 @@
 CG_EXTERN void CGPathAddQuadCurveToPoint(CGMutablePathRef cg_nullable path,
     const CGAffineTransform *__nullable m, CGFloat cpx, CGFloat cpy,
     CGFloat x, CGFloat y)
-    CG_AVAILABLE_STARTING(__MAC_10_2, __IPHONE_2_0);
+    CG_AVAILABLE_STARTING(10.2, 2.0);
 
 /* Append a cubic Bézier curve from the current point to `(x,y)' with
    control points `(cp1x, cp1y)' and `(cp2x, cp2y)' in `path' and move the
@@ -199,13 +199,13 @@
 CG_EXTERN void CGPathAddCurveToPoint(CGMutablePathRef cg_nullable path,
     const CGAffineTransform * __nullable m, CGFloat cp1x, CGFloat cp1y,
     CGFloat cp2x, CGFloat cp2y, CGFloat x, CGFloat y)
-    CG_AVAILABLE_STARTING(__MAC_10_2, __IPHONE_2_0);
+    CG_AVAILABLE_STARTING(10.2, 2.0);
 
 /* Append a line from the current point to the starting point of the current
    subpath of `path' and end the subpath. */
 
 CG_EXTERN void CGPathCloseSubpath(CGMutablePathRef cg_nullable path)
-    CG_AVAILABLE_STARTING(__MAC_10_2, __IPHONE_2_0);
+    CG_AVAILABLE_STARTING(10.2, 2.0);
 
 /*** Path construction convenience functions. ***/
 
@@ -214,7 +214,7 @@
 
 CG_EXTERN void CGPathAddRect(CGMutablePathRef cg_nullable path,
     const CGAffineTransform * __nullable m, CGRect rect)
-    CG_AVAILABLE_STARTING(__MAC_10_2, __IPHONE_2_0);
+    CG_AVAILABLE_STARTING(10.2, 2.0);
 
 /* Add each rectangle specified by `rects', an array of `count' CGRects, to
    `path'. If `m' is non-NULL, then first transform each rectangle by `m'
@@ -223,7 +223,7 @@
 CG_EXTERN void CGPathAddRects(CGMutablePathRef cg_nullable path,
     const CGAffineTransform * __nullable m, const CGRect * __nullable rects,
     size_t count)
-    CG_AVAILABLE_STARTING(__MAC_10_2, __IPHONE_2_0);
+    CG_AVAILABLE_STARTING(10.2, 2.0);
 
 /* Move to the first element of `points', an array of `count' CGPoints, and
    append a line from each point to the next point in `points'. If `m' is
@@ -232,7 +232,7 @@
 CG_EXTERN void CGPathAddLines(CGMutablePathRef cg_nullable path,
     const CGAffineTransform * __nullable m, const CGPoint * __nullable points,
     size_t count)
-    CG_AVAILABLE_STARTING(__MAC_10_2, __IPHONE_2_0);
+    CG_AVAILABLE_STARTING(10.2, 2.0);
 
 /* Add an ellipse (an oval) inside `rect' to `path'. The ellipse is
    approximated by a sequence of Bézier curves. The center of the ellipse is
@@ -247,7 +247,7 @@
 
 CG_EXTERN void CGPathAddEllipseInRect(CGMutablePathRef cg_nullable path,
     const CGAffineTransform * __nullable m, CGRect rect)
-    CG_AVAILABLE_STARTING(__MAC_10_4, __IPHONE_2_0);
+    CG_AVAILABLE_STARTING(10.4, 2.0);
 
 /* Add an arc of a circle to `path', possibly preceded by a straight line
    segment. The arc is approximated by a sequence of Bézier curves. The
@@ -263,7 +263,7 @@
 CG_EXTERN void CGPathAddRelativeArc(CGMutablePathRef cg_nullable path,
     const CGAffineTransform * __nullable matrix, CGFloat x, CGFloat y,
     CGFloat radius, CGFloat startAngle, CGFloat delta)
-    CG_AVAILABLE_STARTING(__MAC_10_7, __IPHONE_5_0);
+    CG_AVAILABLE_STARTING(10.7, 5.0);
 
 /* Add an arc of a circle to `path', possibly preceded by a straight line
    segment. The arc is approximated by a sequence of Bézier curves. `(x, y)'
@@ -291,7 +291,7 @@
     const CGAffineTransform * __nullable m,
     CGFloat x, CGFloat y, CGFloat radius, CGFloat startAngle, CGFloat endAngle,
     bool clockwise)
-    CG_AVAILABLE_STARTING(__MAC_10_2, __IPHONE_2_0);
+    CG_AVAILABLE_STARTING(10.2, 2.0);
 
 /* Add an arc of a circle to `path', possibly preceded by a straight line
    segment. The arc is approximated by a sequence of Bézier curves. `radius'
@@ -304,32 +304,32 @@
 CG_EXTERN void CGPathAddArcToPoint(CGMutablePathRef cg_nullable path,
     const CGAffineTransform * __nullable m, CGFloat x1, CGFloat y1,
     CGFloat x2, CGFloat y2, CGFloat radius)
-    CG_AVAILABLE_STARTING(__MAC_10_2, __IPHONE_2_0);
+    CG_AVAILABLE_STARTING(10.2, 2.0);
 
 /* Add `path2' to `path1'. If `m' is non-NULL, then the points in `path2'
    will be transformed by `m' before they are added to `path1'. */
 
 CG_EXTERN void CGPathAddPath(CGMutablePathRef cg_nullable path1,
     const CGAffineTransform * __nullable m, CGPathRef cg_nullable path2)
-    CG_AVAILABLE_STARTING(__MAC_10_2, __IPHONE_2_0);
+    CG_AVAILABLE_STARTING(10.2, 2.0);
 
 /*** Path information functions. ***/
 
 /* Return true if `path' contains no elements, false otherwise. */
 
 CG_EXTERN bool CGPathIsEmpty(CGPathRef cg_nullable path)
-    CG_AVAILABLE_STARTING(__MAC_10_2, __IPHONE_2_0);
+    CG_AVAILABLE_STARTING(10.2, 2.0);
 
 /* Return true if `path' represents a rectangle, false otherwise. */
 
 CG_EXTERN bool CGPathIsRect(CGPathRef cg_nullable path, CGRect * __nullable rect)
-    CG_AVAILABLE_STARTING(__MAC_10_2, __IPHONE_2_0);
+    CG_AVAILABLE_STARTING(10.2, 2.0);
 
 /* Return the current point of the current subpath of `path'. If there is no
    current point, then return CGPointZero. */
 
 CG_EXTERN CGPoint CGPathGetCurrentPoint(CGPathRef cg_nullable path)
-    CG_AVAILABLE_STARTING(__MAC_10_2, __IPHONE_2_0);
+    CG_AVAILABLE_STARTING(10.2, 2.0);
 
 /* Return the bounding box of `path'. The bounding box is the smallest
    rectangle completely enclosing all points in the path, including control
@@ -337,7 +337,7 @@
    return `CGRectNull'. */
 
 CG_EXTERN CGRect CGPathGetBoundingBox(CGPathRef cg_nullable path)
-    CG_AVAILABLE_STARTING(__MAC_10_2, __IPHONE_2_0);
+    CG_AVAILABLE_STARTING(10.2, 2.0);
 
 /* Return the path bounding box of `path'. The path bounding box is the
    smallest rectangle completely enclosing all points in the path, *not*
@@ -345,7 +345,7 @@
    path is empty, then return `CGRectNull'. */
 
 CG_EXTERN CGRect CGPathGetPathBoundingBox(CGPathRef cg_nullable path)
-    CG_AVAILABLE_STARTING(__MAC_10_6, __IPHONE_4_0);
+    CG_AVAILABLE_STARTING(10.6, 4.0);
 
 /* Return true if `point' is contained in `path'; false otherwise. A point
    is contained in a path if it is inside the painted region when the path
@@ -356,7 +356,7 @@
 
 CG_EXTERN bool CGPathContainsPoint(CGPathRef cg_nullable path,
     const CGAffineTransform * __nullable m, CGPoint point, bool eoFill)
-    CG_AVAILABLE_STARTING(__MAC_10_4, __IPHONE_2_0);
+    CG_AVAILABLE_STARTING(10.4, 2.0);
 
 /* The types of path elements returned by `CGPathApply'. */
 
@@ -386,12 +386,12 @@
 
 CG_EXTERN void CGPathApply(CGPathRef cg_nullable path, void * __nullable info,
     CGPathApplierFunction cg_nullable function)
-    CG_AVAILABLE_STARTING(__MAC_10_2, __IPHONE_2_0);
+    CG_AVAILABLE_STARTING(10.2, 2.0);
 
 typedef void (^CGPathApplyBlock)(const CGPathElement * element);
 
 CG_EXTERN void CGPathApplyWithBlock(CGPathRef path, CGPathApplyBlock CF_NOESCAPE block)
-    CG_AVAILABLE_STARTING(__MAC_10_13, __IPHONE_11_0);
+    CG_AVAILABLE_STARTING(10.13, 11.0);
 
 CF_ASSUME_NONNULL_END
 
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/CoreGraphics.framework/Headers/CGPattern.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/CoreGraphics.framework/Headers/CGPattern.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/CoreGraphics.framework/Headers/CGPattern.h	2018-03-01 01:48:36.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/CoreGraphics.framework/Headers/CGPattern.h	2018-05-19 01:44:03.000000000 -0700
@@ -60,7 +60,7 @@
 /* Return the CFTypeID for CGPatternRefs. */
 
 CG_EXTERN CFTypeID CGPatternGetTypeID(void)
-    CG_AVAILABLE_STARTING(__MAC_10_2, __IPHONE_2_0);
+    CG_AVAILABLE_STARTING(10.2, 2.0);
 
 /* Create a pattern. */
 
@@ -68,19 +68,19 @@
     CGRect bounds, CGAffineTransform matrix, CGFloat xStep, CGFloat yStep,
     CGPatternTiling tiling, bool isColored,
     const CGPatternCallbacks * cg_nullable callbacks)
-    CG_AVAILABLE_STARTING(__MAC_10_0, __IPHONE_2_0);
+    CG_AVAILABLE_STARTING(10.0, 2.0);
 
 /* Equivalent to `CFRetain(pattern)', except it doesn't crash (as CF does)
    if `pattern' is NULL. */
 
 CG_EXTERN CGPatternRef cg_nullable CGPatternRetain(CGPatternRef cg_nullable pattern)
-    CG_AVAILABLE_STARTING(__MAC_10_0, __IPHONE_2_0);
+    CG_AVAILABLE_STARTING(10.0, 2.0);
 
 /* Equivalent to `CFRelease(pattern)', except it doesn't crash (as CF does)
    if `pattern' is NULL. */
 
 CG_EXTERN void CGPatternRelease(CGPatternRef cg_nullable pattern)
-    CG_AVAILABLE_STARTING(__MAC_10_0, __IPHONE_2_0);
+    CG_AVAILABLE_STARTING(10.0, 2.0);
 
 CF_ASSUME_NONNULL_END
 
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/CoreGraphics.framework/Headers/CGRemoteOperation.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/CoreGraphics.framework/Headers/CGRemoteOperation.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/CoreGraphics.framework/Headers/CGRemoteOperation.h	2018-03-01 01:48:36.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/CoreGraphics.framework/Headers/CGRemoteOperation.h	2018-05-19 01:44:03.000000000 -0700
@@ -74,8 +74,7 @@
 
 CG_EXTERN CGError CGRegisterScreenRefreshCallback(
     CGScreenRefreshCallback  callback, void * __nullable userInfo)
-    CG_AVAILABLE_BUT_DEPRECATED(__MAC_10_0,__MAC_10_8,
-                                __IPHONE_NA, __IPHONE_NA);
+    CG_AVAILABLE_BUT_DEPRECATED(10.0,10.8);
 
 /* Remove a previously registered callback function invoked when local
    displays are refreshed or modified.
@@ -85,8 +84,7 @@
 
 CG_EXTERN void CGUnregisterScreenRefreshCallback(
     CGScreenRefreshCallback  callback, void * __nullable userInfo)
-    CG_AVAILABLE_BUT_DEPRECATED(__MAC_10_0,__MAC_10_8,
-                                __IPHONE_NA, __IPHONE_NA);
+    CG_AVAILABLE_BUT_DEPRECATED(10.0,10.8);
 
 /* Wait for screen refresh operations.
 
@@ -103,7 +101,7 @@
 
 CG_EXTERN CGError CGWaitForScreenRefreshRects(
     CGRect *__nullable * __nullable rects, uint32_t * __nullable count)
-    CG_AVAILABLE_BUT_DEPRECATED(__MAC_10_0, __MAC_10_8, __IPHONE_NA, __IPHONE_NA);
+    CG_AVAILABLE_BUT_DEPRECATED(10.0, 10.8);
 
 /* A type for `CGWaitForScreenUpdateRects' specifying the desired types of
    screen update operations. */
@@ -152,15 +150,13 @@
 
 CG_EXTERN CGError CGScreenRegisterMoveCallback(
     CGScreenUpdateMoveCallback  callback, void * __nullable userInfo)
-    CG_AVAILABLE_BUT_DEPRECATED(__MAC_10_3,__MAC_10_8,
-                                __IPHONE_NA, __IPHONE_NA);
+    CG_AVAILABLE_BUT_DEPRECATED(10.3,10.8);
 
 /* Remove a previously registered screen update callback function. */
 
 CG_EXTERN void CGScreenUnregisterMoveCallback(
     CGScreenUpdateMoveCallback  callback, void * __nullable userInfo)
-    CG_AVAILABLE_BUT_DEPRECATED(__MAC_10_3,__MAC_10_8,
-                                __IPHONE_NA, __IPHONE_NA);
+    CG_AVAILABLE_BUT_DEPRECATED(10.3,10.8);
 
 /* Wait for screen update operations.
 
@@ -194,18 +190,18 @@
     CGScreenUpdateOperation * __nullable currentOperation,
     CGRect * __nullable * __nullable rects, size_t * __nullable rectCount,
     CGScreenUpdateMoveDelta * __nullable delta)
-    CG_AVAILABLE_BUT_DEPRECATED(__MAC_10_3,__MAC_10_8, __IPHONE_NA, __IPHONE_NA);
+    CG_AVAILABLE_BUT_DEPRECATED(10.3,10.8);
 
 /* Deallocate the list of rectangles received from
    `CGWaitForScreenRefreshRects' or `CGWaitForScreenUpdateRects'. */
 
 CG_EXTERN void CGReleaseScreenRefreshRects(CGRect * __nullable rects)
-    CG_AVAILABLE_BUT_DEPRECATED(__MAC_10_0,__MAC_10_8, __IPHONE_NA, __IPHONE_NA);
+    CG_AVAILABLE_BUT_DEPRECATED(10.0,10.8);
 
 /* Return true if the mouse cursor is visible, false otherwise. */
 
 CG_EXTERN boolean_t CGCursorIsVisible(void)
-    CG_AVAILABLE_BUT_DEPRECATED(__MAC_10_3,__MAC_10_9, __IPHONE_NA, __IPHONE_NA);
+    CG_AVAILABLE_BUT_DEPRECATED(10.3,10.9);
 
 /* Return true if the mouse cursor is drawn in frame buffer memory, false
    otherwise. (The cursor could exist in an overlay plane or a similar
@@ -218,13 +214,13 @@
    function returns true. */
 
 CG_EXTERN boolean_t CGCursorIsDrawnInFramebuffer(void)
-    CG_AVAILABLE_BUT_DEPRECATED(__MAC_10_3,__MAC_10_9, __IPHONE_NA, __IPHONE_NA);
+    CG_AVAILABLE_BUT_DEPRECATED(10.3,10.9);
 
 /* Move the mouse cursor to the desired position in global display
    coordinates without generating events. */
 
 CG_EXTERN CGError CGWarpMouseCursorPosition(CGPoint newCursorPosition)
-    CG_AVAILABLE_STARTING(__MAC_10_0, __IPHONE_NA);
+    CG_AVAILABLE_STARTING(10.0);
 
 /* After posting a left mouse down with remote mouse drag suppressing
    hardware mouse move events, after some time with no remote mouse drag
@@ -247,7 +243,7 @@
    or `CGWarpMouseCursorPosition'. */
 
 CG_EXTERN CGError CGAssociateMouseAndMouseCursorPosition(boolean_t connected)
-    CG_AVAILABLE_STARTING(__MAC_10_0, __IPHONE_NA);
+    CG_AVAILABLE_STARTING(10.0);
 
 /* Return a CFMachPort that corresponds to the Mac OS X Window Server's
    server port.
@@ -276,21 +272,19 @@
    `CFMachPortIsValid' to check whether the port is valid. */
 
 CG_EXTERN CFMachPortRef __nullable CGWindowServerCreateServerPort(void)
-   CG_AVAILABLE_STARTING(__MAC_10_8, __IPHONE_NA);
+   CG_AVAILABLE_STARTING(10.8);
 
 /* This function is obsolete. Use Quartz events and Quartz event sources
    instead. */
 
 CG_EXTERN CGError CGEnableEventStateCombining(boolean_t combineState)
-    CG_AVAILABLE_BUT_DEPRECATED(__MAC_10_1, __MAC_10_6,
-                                __IPHONE_NA, __IPHONE_NA);
+    CG_AVAILABLE_BUT_DEPRECATED(10.1, 10.6);
 
 /* This function obsolete. Use
    `CGEventSourceSetLocalEventsFilterDuringSuppressionState' instead. */
 
 CG_EXTERN CGError CGInhibitLocalEvents(boolean_t inhibit)
-    CG_AVAILABLE_BUT_DEPRECATED(__MAC_10_0, __MAC_10_6,
-                                __IPHONE_NA, __IPHONE_NA);
+    CG_AVAILABLE_BUT_DEPRECATED(10.0, 10.6);
 
 /* This function is obsolete. Use `CGEventCreateMouseEvent' instead.
 
@@ -321,8 +315,7 @@
 CG_EXTERN CGError CGPostMouseEvent(CGPoint mouseCursorPosition,
     boolean_t updateMouseCursorPosition, CGButtonCount buttonCount,
     boolean_t mouseButtonDown, ... )
-    CG_AVAILABLE_BUT_DEPRECATED(__MAC_10_0, __MAC_10_6,
-                                __IPHONE_NA, __IPHONE_NA);
+    CG_AVAILABLE_BUT_DEPRECATED(10.0, 10.6);
 
 /* This function is obsolete. Use `CGEventCreateScrollWheelEvent' instead.
 
@@ -342,13 +335,13 @@
 
 CG_EXTERN CGError CGPostScrollWheelEvent(CGWheelCount wheelCount,
     int32_t wheel1, ... )
-    CG_AVAILABLE_BUT_DEPRECATED(__MAC_10_0, __MAC_10_6, __IPHONE_NA, __IPHONE_NA);
+    CG_AVAILABLE_BUT_DEPRECATED(10.0, 10.6);
 
 /* This function is obsolete. Use `CGEventCreateKeyboardEvent' instead. */
 
 CG_EXTERN CGError CGPostKeyboardEvent(CGCharCode keyChar, CGKeyCode virtualKey,
     boolean_t keyDown)
-    CG_AVAILABLE_BUT_DEPRECATED(__MAC_10_0, __MAC_10_6, __IPHONE_NA, __IPHONE_NA);
+    CG_AVAILABLE_BUT_DEPRECATED(10.0, 10.6);
 
 /* A type specifying masks for classes of low-level events that can be
    filtered during event suppression states. */
@@ -378,20 +371,19 @@
 
 CG_EXTERN CGError CGSetLocalEventsFilterDuringSuppressionState(
     CGEventFilterMask filter, CGEventSuppressionState state)
-    CG_AVAILABLE_BUT_DEPRECATED(__MAC_10_1, __MAC_10_6, __IPHONE_NA, __IPHONE_NA);
+    CG_AVAILABLE_BUT_DEPRECATED(10.1, 10.6);
 
 /* This function is obsolete. Use
    `CGEventSourceSetLocalEventsSuppressionInterval' instead. */
 
 CG_EXTERN CGError CGSetLocalEventsSuppressionInterval(CFTimeInterval seconds)
-    CG_AVAILABLE_BUT_DEPRECATED(__MAC_10_0, __MAC_10_6,
-                                __IPHONE_NA, __IPHONE_NA);
+    CG_AVAILABLE_BUT_DEPRECATED(10.0, 10.6);
 
 /* This function is obsolete. Use `CGWindowServerCreateServerPort'
    instead. */
 
 CG_EXTERN CFMachPortRef __nullable CGWindowServerCFMachPort(void) CF_RETURNS_RETAINED
-    CG_AVAILABLE_BUT_DEPRECATED(__MAC_10_1, __MAC_10_8, __IPHONE_NA, __IPHONE_NA);
+    CG_AVAILABLE_BUT_DEPRECATED(10.1, 10.8);
 
 /* Obsolete. Present for backwards compatibility with old header typos. */
 
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/CoreGraphics.framework/Headers/CGSession.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/CoreGraphics.framework/Headers/CGSession.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/CoreGraphics.framework/Headers/CGSession.h	2018-03-01 01:48:36.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/CoreGraphics.framework/Headers/CGSession.h	2018-05-19 01:44:03.000000000 -0700
@@ -21,7 +21,7 @@
    should release the dictionary when you are finished using it. */
 
 CG_EXTERN CFDictionaryRef __nullable CGSessionCopyCurrentDictionary(void)
-  CG_AVAILABLE_STARTING(__MAC_10_3, __IPHONE_NA);
+  CG_AVAILABLE_STARTING(10.3);
 
 /* Keys for window server session dictionaries. */
 
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/CoreGraphics.framework/Headers/CGShading.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/CoreGraphics.framework/Headers/CGShading.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/CoreGraphics.framework/Headers/CGShading.h	2018-03-01 01:48:36.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/CoreGraphics.framework/Headers/CGShading.h	2018-05-19 01:44:03.000000000 -0700
@@ -24,7 +24,7 @@
 /* Return the CFTypeID for CGShadingRefs. */
 
 CG_EXTERN CFTypeID CGShadingGetTypeID(void)
-    CG_AVAILABLE_STARTING(__MAC_10_2, __IPHONE_2_0);
+    CG_AVAILABLE_STARTING(10.2, 2.0);
 
 /* Create a shading defining a color blend which varies along a linear axis
    between two endpoints and extends indefinitely perpendicular to that
@@ -44,7 +44,7 @@
 CG_EXTERN CGShadingRef __nullable CGShadingCreateAxial(
     CGColorSpaceRef cg_nullable space, CGPoint start, CGPoint end,
     CGFunctionRef cg_nullable function, bool extendStart, bool extendEnd)
-    CG_AVAILABLE_STARTING(__MAC_10_2, __IPHONE_2_0);
+    CG_AVAILABLE_STARTING(10.2, 2.0);
 
 /* Create a shading defining a color blend which varies between two circles.
    The shading may optionally extend beyond either circle by continuing the
@@ -65,19 +65,19 @@
     CGColorSpaceRef cg_nullable space,
     CGPoint start, CGFloat startRadius, CGPoint end, CGFloat endRadius,
     CGFunctionRef cg_nullable function, bool extendStart, bool extendEnd)
-    CG_AVAILABLE_STARTING(__MAC_10_2, __IPHONE_2_0);
+    CG_AVAILABLE_STARTING(10.2, 2.0);
 
 /* Equivalent to `CFRetain(shading)', except it doesn't crash (as CFRetain
    does) if `shading' is NULL. */
 
 CG_EXTERN CGShadingRef cg_nullable CGShadingRetain(CGShadingRef cg_nullable shading)
-    CG_AVAILABLE_STARTING(__MAC_10_2, __IPHONE_2_0);
+    CG_AVAILABLE_STARTING(10.2, 2.0);
 
 /* Equivalent to `CFRelease(shading)', except it doesn't crash (as CFRelease
    does) if `shading' is NULL. */
 
 CG_EXTERN void CGShadingRelease(CGShadingRef cg_nullable shading)
-    CG_AVAILABLE_STARTING(__MAC_10_2, __IPHONE_2_0);
+    CG_AVAILABLE_STARTING(10.2, 2.0);
 
 CF_ASSUME_NONNULL_END
 
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/CoreGraphics.framework/Headers/CGWindow.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/CoreGraphics.framework/Headers/CGWindow.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/CoreGraphics.framework/Headers/CGWindow.h	2018-03-01 01:48:36.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/CoreGraphics.framework/Headers/CGWindow.h	2018-05-19 01:44:03.000000000 -0700
@@ -48,20 +48,20 @@
    value. */
 
 CG_EXTERN const CFStringRef  kCGWindowNumber
-    CG_AVAILABLE_STARTING(__MAC_10_5, __IPHONE_NA);
+    CG_AVAILABLE_STARTING(10.5);
 
 /* The backing store type of the window, one of `kCGBackingStoreRetained',
    `kCGBackingStoreNonretained', or `kCGBackingStoreBuffered'. The value of
    this key is a CFNumber 32-bit signed integer value. */
 
 CG_EXTERN const CFStringRef  kCGWindowStoreType
-    CG_AVAILABLE_STARTING(__MAC_10_5, __IPHONE_NA);
+    CG_AVAILABLE_STARTING(10.5);
 
 /* The window layer number of the window. The value of this key is a
    CFNumber 32-bit signed integer value. */
 
 CG_EXTERN const CFStringRef  kCGWindowLayer
-    CG_AVAILABLE_STARTING(__MAC_10_5, __IPHONE_NA);
+    CG_AVAILABLE_STARTING(10.5);
 
 /* The bounds of the window in screen space, with the origin at the
    upper-left corner of the main display. The value of this key is a
@@ -69,34 +69,34 @@
    bounds as a CGRect value. */
 
 CG_EXTERN const CFStringRef  kCGWindowBounds
-    CG_AVAILABLE_STARTING(__MAC_10_5, __IPHONE_NA);
+    CG_AVAILABLE_STARTING(10.5);
 
 /* The sharing state of the window, one of `kCGWindowSharingNone',
    `kCGWindowSharingReadOnly', or `kCGWindowSharingReadWrite'. The value of
    this key is a CFNumber 32-bit signed integer value. */
 
 CG_EXTERN const CFStringRef  kCGWindowSharingState
-    CG_AVAILABLE_STARTING(__MAC_10_5, __IPHONE_NA);
+    CG_AVAILABLE_STARTING(10.5);
 
 /* The alpha fade of the window. The value of this key is a CFNumber
    floating-point value. The value 1.0 is normal (opaque); the value 0.0 is
    fully transparent (invisible). */
 
 CG_EXTERN const CFStringRef  kCGWindowAlpha
-    CG_AVAILABLE_STARTING(__MAC_10_5, __IPHONE_NA);
+    CG_AVAILABLE_STARTING(10.5);
 
 /* The process ID of the process that owns the window. The value of this key
    is a CFNumber 32-bit signed integer value. */
 
 CG_EXTERN const CFStringRef  kCGWindowOwnerPID
-    CG_AVAILABLE_STARTING(__MAC_10_5, __IPHONE_NA);
+    CG_AVAILABLE_STARTING(10.5);
 
 /* An estimate of the memory in bytes currently used by the window and its
    supporting data structures. The value of this key is a CFNumber 64-bit
    signed integer value. */
 
 CG_EXTERN const CFStringRef  kCGWindowMemoryUsage
-    CG_AVAILABLE_STARTING(__MAC_10_5, __IPHONE_NA);
+    CG_AVAILABLE_STARTING(10.5);
 
 /* Optional keys for window dictionaries. */
 
@@ -104,33 +104,33 @@
    The value of this key is a CFNumber 32-bit signed integer value. */
 
 CG_EXTERN const CFStringRef  kCGWindowWorkspace
-  CG_AVAILABLE_BUT_DEPRECATED(__MAC_10_5, __MAC_10_8, __IPHONE_NA, __IPHONE_NA);
+  CG_AVAILABLE_BUT_DEPRECATED(10.5, 10.8);
 
 /* If present, the name of the application process which owns the window.
    The value of this key is a CFString. */
 
 CG_EXTERN const CFStringRef  kCGWindowOwnerName
-    CG_AVAILABLE_STARTING(__MAC_10_5, __IPHONE_NA);
+    CG_AVAILABLE_STARTING(10.5);
 
 /* If present, the name of the window. The value of this key is a
    CFString. */
 
 CG_EXTERN const CFStringRef  kCGWindowName
-    CG_AVAILABLE_STARTING(__MAC_10_5, __IPHONE_NA);
+    CG_AVAILABLE_STARTING(10.5);
 
 /* If present, true if the window is ordered on screen, false otherwise. If
    the key is not present, then the window is not ordered on screen. The
    value of this key is a CFBoolean. */
 
 CG_EXTERN const CFStringRef  kCGWindowIsOnscreen
-    CG_AVAILABLE_STARTING(__MAC_10_5, __IPHONE_NA);
+    CG_AVAILABLE_STARTING(10.5);
 
 /* If present, true if the window backing store is in video memory, false
    otherwise. If the key is not present, then the window backing store is in
    main memory. The value of this key is a CFBoolean. */
 
 CG_EXTERN const CFStringRef  kCGWindowBackingLocationVideoMemory
-    CG_AVAILABLE_STARTING(__MAC_10_5, __IPHONE_NA);
+    CG_AVAILABLE_STARTING(10.5);
 
 /* Flags for CGWindowListOption values.  These may be ORed together. */
 
@@ -169,7 +169,7 @@
 
 CG_EXTERN CFArrayRef __nullable CGWindowListCopyWindowInfo(CGWindowListOption option,
     CGWindowID relativeToWindow)
-    CG_AVAILABLE_STARTING(__MAC_10_5, __IPHONE_NA);
+    CG_AVAILABLE_STARTING(10.5);
 
 /* Return an array of CGWindowID values for windows within the user session.
 
@@ -179,7 +179,7 @@
 
 CG_EXTERN CFArrayRef __nullable CGWindowListCreate(CGWindowListOption option,
     CGWindowID relativeToWindow)
-    CG_AVAILABLE_STARTING(__MAC_10_5, __IPHONE_NA)
+    CG_AVAILABLE_STARTING(10.5)
     CF_SWIFT_UNAVAILABLE("No replacement at present");
 
 /* Return an array of window dictionaries, each corresponding to a window ID
@@ -191,7 +191,7 @@
 
 CG_EXTERN CFArrayRef __nullable CGWindowListCreateDescriptionFromArray(
     CFArrayRef __nullable windowArray)
-    CG_AVAILABLE_STARTING(__MAC_10_5, __IPHONE_NA);
+    CG_AVAILABLE_STARTING(10.5);
 
 /* Flags for CGWindowImageOption values.  These may be ORed together. */
 
@@ -266,7 +266,7 @@
 CG_EXTERN CGImageRef __nullable CGWindowListCreateImage(CGRect screenBounds,
     CGWindowListOption listOption, CGWindowID windowID,
     CGWindowImageOption imageOption)
-    CG_AVAILABLE_STARTING(__MAC_10_5, __IPHONE_NA);
+    CG_AVAILABLE_STARTING(10.5);
 
 /* Create an image containing a composite of the specified set of windows
    contained within a rectangular area à la `CGWindowListCreateImage'. The
@@ -275,7 +275,7 @@
 CG_EXTERN CGImageRef __nullable CGWindowListCreateImageFromArray(
     CGRect screenBounds, CFArrayRef  windowArray,
     CGWindowImageOption imageOption)
-    CG_AVAILABLE_STARTING(__MAC_10_5, __IPHONE_NA);
+    CG_AVAILABLE_STARTING(10.5);
 
 /* A CFNumberRef encoding appropriate for use with a CGWindowID. */
 #define kCGWindowIDCFNumberType kCFNumberSInt32Type
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/CoreGraphics.framework/Headers/CGWindowLevel.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/CoreGraphics.framework/Headers/CGWindowLevel.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/CoreGraphics.framework/Headers/CGWindowLevel.h	2018-03-01 01:48:36.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/CoreGraphics.framework/Headers/CGWindowLevel.h	2018-05-19 01:44:03.000000000 -0700
@@ -50,7 +50,7 @@
    types. */
 
 CG_EXTERN CGWindowLevel CGWindowLevelForKey(CGWindowLevelKey key)
-  CG_AVAILABLE_STARTING(__MAC_10_0, __IPHONE_NA);
+  CG_AVAILABLE_STARTING(10.0);
 
 /* The number of window levels reserved by Apple for internal use. */
 #define kCGNumReservedWindowLevels	(16)

```