#CoreGraphics.framework

``` diff
diff -ruN /Applications/Xcode_14.0.0-beta6.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreGraphics.framework/Headers/CGGeometry.h /Applications/Xcode_14.1.0-beta.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreGraphics.framework/Headers/CGGeometry.h
--- /Applications/Xcode_14.0.0-beta6.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreGraphics.framework/Headers/CGGeometry.h	2022-08-05 13:47:12.000000000 -0400
+++ /Applications/Xcode_14.1.0-beta.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreGraphics.framework/Headers/CGGeometry.h	2022-09-09 11:37:00.000000000 -0400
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

```