#CoreGraphics.framework
##Alex [D]

To be commited:
https://github.com/dalexsoto/xamarin-macios/commit/07dcab5e00bb014b812602a377060b0c36d1e777

``` diff
diff -ruN /Applications/Xcode1131.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreGraphics.framework/Headers/CGColorSpace.h /Applications/Xcode114-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreGraphics.framework/Headers/CGColorSpace.h
--- /Applications/Xcode1131.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreGraphics.framework/Headers/CGColorSpace.h	2019-11-04 22:51:32.000000000 -0500
+++ /Applications/Xcode114-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreGraphics.framework/Headers/CGColorSpace.h	2020-02-03 05:18:18.000000000 -0500
@@ -129,10 +129,16 @@
 CG_AVAILABLE_STARTING(10.14.3, 12.3);
 
 CG_EXTERN const CFStringRef kCGColorSpaceITUR_2020_PQ_EOTF
-CG_AVAILABLE_STARTING(10.14, 12.0);
+CG_AVAILABLE_BUT_DEPRECATED(10.14.6, 10.16, 13.0, 14.0);
+
+CG_EXTERN const CFStringRef kCGColorSpaceITUR_2020_PQ
+CG_AVAILABLE_STARTING(10.16, 14.0);
 
 CG_EXTERN const CFStringRef kCGColorSpaceDisplayP3_PQ_EOTF
-CG_AVAILABLE_STARTING(10.14.6, 13);
+CG_AVAILABLE_BUT_DEPRECATED(10.14.6, 10.16, 13.0, 14.0);
+
+CG_EXTERN const CFStringRef kCGColorSpaceDisplayP3_PQ
+CG_AVAILABLE_STARTING(10.16, 14);
 
 CG_EXTERN const CFStringRef kCGColorSpaceDisplayP3_HLG
 CG_AVAILABLE_STARTING(10.14.6, 13);
@@ -140,7 +146,6 @@
 CG_EXTERN const CFStringRef kCGColorSpaceITUR_2020_HLG
 CG_AVAILABLE_STARTING(10.14.6, 13);
 
-
 /*  The name of the extended sRGB color space.
     The extended sRGB color space allows to specify colors beyond the range of [0.0, 1.0],
     while still preserving the colorimetry and encoding of sRGB (see above for more details).
@@ -377,11 +382,10 @@
 CG_EXTERN bool CGColorSpaceIsWideGamutRGB(CGColorSpaceRef)
 CG_AVAILABLE_STARTING(10.12, 10.0);
 
-/* Return true if color space is HDR */
+/* Return true if color space uses transfer functions defined in ITU Rec.2100 */
 
 CG_EXTERN bool CGColorSpaceIsHDR(CGColorSpaceRef)
-CG_AVAILABLE_STARTING(10.15, 13.0);
-
+CG_AVAILABLE_BUT_DEPRECATED(10.15, 10.15.4, 13.0, 13.4);
 
 /* Return true if `space' can be used as a destination color space; false
  otherwise. */

```