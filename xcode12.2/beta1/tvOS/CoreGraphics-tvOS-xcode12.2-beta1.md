#CoreGraphics.framework
https://github.com/xamarin/xamarin-macios/pull/9828

``` diff
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreGraphics.framework/Headers/CGColorSpace.h /Applications/Xcode_12.2.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreGraphics.framework/Headers/CGColorSpace.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreGraphics.framework/Headers/CGColorSpace.h	2020-08-13 13:17:15.000000000 -0400
+++ /Applications/Xcode_12.2.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreGraphics.framework/Headers/CGColorSpace.h	2020-09-13 18:17:21.000000000 -0400
@@ -124,9 +124,15 @@
 CG_EXTERN const CFStringRef kCGColorSpaceDCIP3
 CG_AVAILABLE_STARTING(10.11, 9.0);
 
+CG_EXTERN const CFStringRef kCGColorSpaceExtendedITUR_2020
+CG_AVAILABLE_STARTING(11.0, 14.0);
+
 CG_EXTERN const CFStringRef kCGColorSpaceExtendedLinearITUR_2020
 CG_AVAILABLE_STARTING(10.14.3, 12.3);
 
+CG_EXTERN const CFStringRef kCGColorSpaceExtendedDisplayP3
+CG_AVAILABLE_STARTING(11.0, 14.0);
+
 CG_EXTERN const CFStringRef kCGColorSpaceExtendedLinearDisplayP3
 CG_AVAILABLE_STARTING(10.14.3, 12.3);
 
@@ -390,11 +396,17 @@
 CG_EXTERN bool CGColorSpaceIsWideGamutRGB(CGColorSpaceRef)
 CG_AVAILABLE_STARTING(10.12, 10.0);
 
-/* Return true if color space uses transfer functions defined in ITU Rec.2100 */
+/* Return true if color space uses transfer functions defined in ITU Rec.2100
+   Please use CGColorSpaceUsesITUR_2100TF instead */
 
 CG_EXTERN bool CGColorSpaceIsHDR(CGColorSpaceRef)
 CG_AVAILABLE_BUT_DEPRECATED(10.15, 10.15.4, 13.0, 13.4);
 
+/* Return true if color space uses transfer functions defined in ITU Rec.2100 */
+
+CG_EXTERN bool CGColorSpaceUsesITUR_2100TF(CGColorSpaceRef)
+CG_AVAILABLE_STARTING(11.0, 14.0);
+
 /* Return true if `space' can be used as a destination color space; false
  otherwise. */
 
@@ -415,6 +427,21 @@
 CG_EXTERN bool CGColorSpaceUsesExtendedRange(CGColorSpaceRef space)
 CG_AVAILABLE_STARTING(10.12, 10.0);
 
+/* Create a linearized copy of the color space if the color space is matrix based.
+   Return NULL if otherwise */
+CG_EXTERN CGColorSpaceRef  __nullable CGColorSpaceCreateLinearized(CGColorSpaceRef space)
+CG_AVAILABLE_STARTING(11.0, 14.0);
+
+/* Create a copy of the color space which uses extended range [-Inf, +Inf] if the color space is
+   matrix based. Return NULL if otherwise */
+CG_EXTERN CGColorSpaceRef  __nullable CGColorSpaceCreateExtended(CGColorSpaceRef space)
+CG_AVAILABLE_STARTING(11.0, 14.0);
+
+/* Create a linearized copy of the color space which uses extended range [-Inf, +Inf]
+   if the color space is matrix based. Return NULL if otherwise */
+CG_EXTERN CGColorSpaceRef  __nullable CGColorSpaceCreateExtendedLinearized(CGColorSpaceRef space)
+CG_AVAILABLE_STARTING(11.0, 14.0);
+
 
 /* Deprecated functions */
 
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreGraphics.framework/Headers/CoreGraphics.apinotes /Applications/Xcode_12.2.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreGraphics.framework/Headers/CoreGraphics.apinotes
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreGraphics.framework/Headers/CoreGraphics.apinotes	2020-08-21 04:04:19.000000000 -0400
+++ /Applications/Xcode_12.2.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreGraphics.framework/Headers/CoreGraphics.apinotes	2020-09-12 22:36:03.000000000 -0400
@@ -1230,8 +1230,12 @@
   SwiftName: CGColorSpace.rommrgb
 - Name: kCGColorSpaceDCIP3
   SwiftName: CGColorSpace.dcip3
+- Name: kCGColorSpaceExtendedITUR_2020
+  SwiftName: CGColorSpace.extendedITUR_2020
 - Name: kCGColorSpaceExtendedLinearITUR_2020
   SwiftName: CGColorSpace.extendedLinearITUR_2020
+- Name: kCGColorSpaceExtendedDisplayP3
+  SwiftName: CGColorSpace.extendedDisplayP3
 - Name: kCGColorSpaceExtendedLinearDisplayP3
   SwiftName: CGColorSpace.extendedLinearDisplayP3
 - Name: kCGColorSpaceITUR_2020_PQ_EOTF

```