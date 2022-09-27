#CoreGraphics.framework

``` diff
diff -ruN /Applications/Xcode_14.1.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreGraphics.framework/Headers/CGGeometry.h /Applications/Xcode_14.1.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreGraphics.framework/Headers/CGGeometry.h
--- /Applications/Xcode_14.1.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreGraphics.framework/Headers/CGGeometry.h	2022-09-07 13:39:16.000000000 -0500
+++ /Applications/Xcode_14.1.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreGraphics.framework/Headers/CGGeometry.h	2022-09-22 08:11:20.000000000 -0500
@@ -117,7 +117,7 @@
 CG_EXTERN CGFloat CGRectGetMaxX(CGRect rect)
     CG_AVAILABLE_STARTING(10.0, 2.0);
 
-/* Return the bottommost y-value of `rect'. */
+/* Return the smallest y-value of `rect'. */
 
 CG_EXTERN CGFloat CGRectGetMinY(CGRect rect)
     CG_AVAILABLE_STARTING(10.0, 2.0);
@@ -127,7 +127,7 @@
 CG_EXTERN CGFloat CGRectGetMidY(CGRect rect)
     CG_AVAILABLE_STARTING(10.0, 2.0);
 
-/* Return the topmost y-value of `rect'. */
+/* Return the largest y-value of `rect'. */
 
 CG_EXTERN CGFloat CGRectGetMaxY(CGRect rect)
     CG_AVAILABLE_STARTING(10.0, 2.0);
diff -ruN /Applications/Xcode_14.1.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreGraphics.framework/Headers/CGImage.h /Applications/Xcode_14.1.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreGraphics.framework/Headers/CGImage.h
--- /Applications/Xcode_14.1.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreGraphics.framework/Headers/CGImage.h	2022-09-09 01:07:37.000000000 -0500
+++ /Applications/Xcode_14.1.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreGraphics.framework/Headers/CGImage.h	2022-09-22 09:18:06.000000000 -0500
@@ -25,7 +25,7 @@
     kCGImageAlphaPremultipliedFirst, /* For example, premultiplied ARGB */
     kCGImageAlphaLast,               /* For example, non-premultiplied RGBA */
     kCGImageAlphaFirst,              /* For example, non-premultiplied ARGB */
-    kCGImageAlphaNoneSkipLast,       /* For example, RBGX. */
+    kCGImageAlphaNoneSkipLast,       /* For example, RGBX. */
     kCGImageAlphaNoneSkipFirst,      /* For example, XRGB. */
     kCGImageAlphaOnly                /* No color data, alpha data only */
 };

```