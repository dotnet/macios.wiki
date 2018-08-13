#CoreGraphics.framework

``` diff
diff -ruN /Applications/Xcode10-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreGraphics.framework/Headers/CGContext.h /Applications/Xcode10-beta6.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreGraphics.framework/Headers/CGContext.h
--- /Applications/Xcode10-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreGraphics.framework/Headers/CGContext.h	2018-07-27 12:35:11.000000000 -0400
+++ /Applications/Xcode10-beta6.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/CoreGraphics.framework/Headers/CGContext.h	2018-08-10 17:39:46.000000000 -0400
@@ -492,8 +492,8 @@
    the point in the clipping area becomes clear, while if S is 1, the point
    in the clipping area is unchanged.
 
-   If `mask' is an image, then it must be in the DeviceGray color space, may
-   not have alpha, and may not be masked by an image mask or masking
+   If `mask' is an image, then its color space must be of kCGColorSpaceModelMonochrome
+   model, may not have alpha, and may not be masked by an image mask or masking
    color. */
 
 CG_EXTERN void CGContextClipToMask(CGContextRef cg_nullable c, CGRect rect,

```