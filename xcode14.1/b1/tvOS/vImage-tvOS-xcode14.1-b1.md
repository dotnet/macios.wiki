#vImage.framework

``` diff
diff -ruN /Applications/Xcode_14.0.0-beta6.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Accelerate.framework/Frameworks/vImage.framework/Headers/Geometry.h /Applications/Xcode_14.1.0-beta.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Accelerate.framework/Frameworks/vImage.framework/Headers/Geometry.h
--- /Applications/Xcode_14.0.0-beta6.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Accelerate.framework/Frameworks/vImage.framework/Headers/Geometry.h	2022-08-05 13:47:43.000000000 -0400
+++ /Applications/Xcode_14.1.0-beta.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Accelerate.framework/Frameworks/vImage.framework/Headers/Geometry.h	2022-09-09 11:38:22.000000000 -0400
@@ -2,7 +2,7 @@
 *  Geometry.h
 *  vImage_Framework
 *
-*  Copyright (c) 2002-2016 by Apple Inc. All rights reserved.
+*  Copyright (c) 2002-2022 by Apple Inc. All rights reserved.
 *
 */
 
@@ -62,8 +62,9 @@
  *    Rotate -- rotate the input image around a center point by any amount and write to a destination buffer.
  *    Scale  -- resize the input image to the size of the destination buffer
  *    Affine Transform -- Apply an affine transform to an image
+ *    Perspective Transform -- Apply a perspective (projective) transform to an image
  *
- * When calling the Rotate and Affine Transform functions, it is possible that some part of the output
+ * When calling the Rotate, Affine, and Perspective Transform functions, it is possible that some part of the output
  * image may come from regions of the input image that are outside the original input image. In these cases,
  * the "revealed" pixels will be of the color provided in the backgroundColor parameter passed to the function,
  * unless kvImageEdgeExtend is passed, in which case it will be taken from the nearest edge pixel.
@@ -256,6 +257,15 @@
  * For the Affine Transform function, the coordinate space places the origin at the bottom left corner of the image. Positive movement in the X and Y direction moves you
  * right and up. Both source and destination images are assumed to place their bottom left hand corner at the origin.
  *
+ * The elements in the vImage_AffineTransform struct specifies the source to destination coordinate mapping:
+ *
+ *                      |  a   b  |
+ *    (x', y') = (x, y) |         | + (tx, ty)
+ *                      |  c   d  |
+ *
+ * where (x, y) are the source and (x', y') the destination pixel coordinates, respectively.
+ * The left multiplication of the vector (x, y) with the 2x2 matrix is consistent with CoreGraphics.
+ *
  * vImageAffineWarp_<fmt>() does not work in place
  * The ARGB8888, ARGB16U, ARGB16S and ARGBFFFF functions work equally well on other channel orderings of 4-channel images, such as RGBA or BGRA.
  *
@@ -299,6 +309,53 @@
 VIMAGE_PF vImage_Error    vImageAffineWarpCG_ARGBFFFF( const vImage_Buffer *src, const vImage_Buffer *dest, void *tempBuffer, const vImage_CGAffineTransform *transform, const Pixel_FFFF backColor, vImage_Flags flags ) VIMAGE_NON_NULL(1,2,4) API_AVAILABLE(macos(10.8), ios(6.0), watchos(1.0), tvos(6.0));
 #endif
 
+/*
+ * vImagePerspectiveWarp_<fmt>
+ * ===========================
+ * vImagePerspectiveWarp_<fmt> is a convenience function to provide perpsective (projective) transformation of images.
+ * The perspective warp cannot be decomposed int lower-level shear functions as for the affine warp.
+ *
+ * For the Perspective Transform function, the coordinate space places the origin at the bottom left corner of the image.
+ * Positive movement in the X and Y direction moves you right and up. Both source and destination images are assumed to
+ * place their bottom left hand corner at the origin.
+ *
+ * The elements in the vImage_PerspectiveTransform struct specify the source to destination coordinate mapping:
+ *
+ *                             |  a   b   vx |
+ *    (x', y', w') = (x, y, w) |  c   d   vy |
+ *                             |  tx  ty  v  |
+ *
+ * where (x, y, w) are the source and (x', y', w') the destination pixel homogeneous coordinates, respectively.
+ * The Affine Transform is a special case of the Perspective Transform and can also be expressed in homogeneous coordinates
+ * where vx = vy = 0 and v = w = w' = 1.
+ *
+ * Note: in computer vision the normal (planar projective) homogeneous 3x3 matrix is often defined as the transpose of
+ * the 3x3 matrix above and the homogeneous coordinate vector is right multiplied with it:
+ *
+ *    | x' |   |  a    c   tx |   | x |
+ *    | y' | = |  b    d   ty | * | y |
+ *    | w' |   |  vx   vy  v  |   | w |
+ *
+ * The utility function vImageGetPerspectiveWarp is used to compute the elements of vImage_PerpsectiveTransform given
+ * a correspondance map of 4 pairs of source and destination points defining how a source quadrilateral is mapped to a
+ * destination quadrilateral.
+ *
+ * vImagePerspectiveWarp_<fmt>() does not work in place
+ * The ARGB8888, ARGB16U, and ARGB16F functions work equally well on other channel orderings of 4-channel images, such as RGBA or BGRA.
+ *
+ * Acceptable flags are kvImageBackgroundColorFill, kvImageEdgeExtend, kvImageDoNotTile, kvImageNoFlags.
+ * One and only one of the edging modes kvImageBackgroundColorFill or kvImageEdgeExtend must be passed where
+ * kvImageBackgroundColorFill is most commonly used.
+ *
+ */
+VIMAGE_PF vImage_Error    vImageGetPerspectiveWarp( const float srcPoints[4][2], const float destPoints[4][2], vImage_PerpsectiveTransform *transform, vImage_Flags flags ) VIMAGE_NON_NULL(1,2,3) API_AVAILABLE(macos(13.0), ios(16.0), watchos(9.0), tvos(16.0));
+VIMAGE_PF vImage_Error    vImagePerspectiveWarp_Planar8( const vImage_Buffer *src, const vImage_Buffer *dest, void *tempBuffer, const vImage_PerpsectiveTransform *transform, vImage_WarpInterpolation interpolation, Pixel_8 backColor, vImage_Flags flags ) VIMAGE_NON_NULL(1,2,4) API_AVAILABLE(macos(13.0), ios(16.0), watchos(9.0), tvos(16.0));
+VIMAGE_PF vImage_Error    vImagePerspectiveWarp_ARGB8888( const vImage_Buffer *src, const vImage_Buffer *dest, void *tempBuffer, const vImage_PerpsectiveTransform *transform, vImage_WarpInterpolation interpolation, Pixel_8888 backColor, vImage_Flags flags ) VIMAGE_NON_NULL(1,2,4) API_AVAILABLE(macos(13.0), ios(16.0), watchos(9.0), tvos(16.0));
+VIMAGE_PF vImage_Error    vImagePerspectiveWarp_Planar16U( const vImage_Buffer *src, const vImage_Buffer *dest, void *tempBuffer, const vImage_PerpsectiveTransform *transform, vImage_WarpInterpolation interpolation, Pixel_16U backColor, vImage_Flags flags ) VIMAGE_NON_NULL(1,2,4) API_AVAILABLE(macos(13.0), ios(16.0), watchos(9.0), tvos(16.0));
+VIMAGE_PF vImage_Error    vImagePerspectiveWarp_ARGB16U( const vImage_Buffer *src, const vImage_Buffer *dest, void *tempBuffer, const vImage_PerpsectiveTransform *transform, vImage_WarpInterpolation interpolation, Pixel_ARGB_16U backColor, vImage_Flags flags ) VIMAGE_NON_NULL(1,2,4) API_AVAILABLE(macos(13.0), ios(16.0), watchos(9.0), tvos(16.0));
+VIMAGE_PF vImage_Error    vImagePerspectiveWarp_Planar16F( const vImage_Buffer *src, const vImage_Buffer *dest, void *tempBuffer, const vImage_PerpsectiveTransform *transform, vImage_WarpInterpolation interpolation, Pixel_16F backColor, vImage_Flags flags ) VIMAGE_NON_NULL(1,2,4) API_AVAILABLE(macos(13.0), ios(16.0), watchos(9.0), tvos(16.0));
+VIMAGE_PF vImage_Error    vImagePerspectiveWarp_ARGB16F( const vImage_Buffer *src, const vImage_Buffer *dest, void *tempBuffer, const vImage_PerpsectiveTransform *transform, vImage_WarpInterpolation interpolation, Pixel_ARGB_16F backColor, vImage_Flags flags ) VIMAGE_NON_NULL(1,2,4) API_AVAILABLE(macos(13.0), ios(16.0), watchos(9.0), tvos(16.0));
+
 
 
 /*
diff -ruN /Applications/Xcode_14.0.0-beta6.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Accelerate.framework/Frameworks/vImage.framework/Headers/Transform.h /Applications/Xcode_14.1.0-beta.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Accelerate.framework/Frameworks/vImage.framework/Headers/Transform.h
--- /Applications/Xcode_14.0.0-beta6.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Accelerate.framework/Frameworks/vImage.framework/Headers/Transform.h	2022-08-06 03:27:30.000000000 -0400
+++ /Applications/Xcode_14.1.0-beta.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Accelerate.framework/Frameworks/vImage.framework/Headers/Transform.h	2022-09-09 11:37:14.000000000 -0400
@@ -4,7 +4,7 @@
 *
 *  See vImage/vImage.h for more on how to better view the headerdoc documentation for functions declared herein.
 *
-*  @copyright Copyright (c) 2003-2016 by Apple Inc. All rights reserved.
+*  @copyright Copyright (c) 2003-2022 by Apple Inc. All rights reserved.
 *
 *  @discussion   Transform.h defines a number of interfaces that do linear and nonlinear operations
 *                to images.  Matrix multiply operations treat each pixel as a short vector and
@@ -14,8 +14,9 @@
 *                are not NaN (unlike pow(-x, y)), but instead -pow(|x|, y) for negative x).
 *                In addition a series of polynomial and rational evaluators are available. Many complex
 *                functions can be approximated as a polynomial or rational and evaluated more
-*                cheaply that way. Finally there are single and multi-dimensional interpolated lookup
+*                cheaply that way. Also, there are single and multi-dimensional interpolated lookup
 *                tables, also commonly used in colorspace conversion.
+*                Finally, there are flood, or seed, fill functions for filling a connect component of an image.
 *
 *  @ignorefuncmacro VIMAGE_NON_NULL
 */
@@ -1664,7 +1665,73 @@
 VIMAGE_NON_NULL(1,2,4)
 API_AVAILABLE(macos(10.9), ios(7.0), watchos(1.0), tvos(7.0));
 
+/*
+ *  vImageFloodFill_Planar8, vImageFloodFill_ARGB8888,
+ *  vImageFloodFill_Planar16U, vImageFloodFill_ARGB16U
+ *
+ *  These functions fill a connect component of an image with a new pixel value.
+ *  Flood, or seed, fill means that all pixels that are neighboring and identical to the seed pixel are
+ *  set to (painted) with a new value. The filling proceeds until the image boundary is reached or all
+ *  pixels within the connected component are set.
+ *
+ *  Note that the 16U versions work also for image buffers with 16S and 16F pixels given that the 16-bit
+ *  storage format of the newValue pixel value parameter is interpreted as a 16S/16F value.
+ *
+ *  Parameters:
+ *  ----------
+ *      srcDest       A pointer to a vImage_Buffer that references the image to be filled.
+ *                    This is an input/output image.
+ *
+ *      tempBuffer    Currently unsupported and must therefore be NULL.
+ *
+ *      seedX         The x-coordinate defining the position of the seed pixel inside the connected component.
+ *      seedY         The y-coordinate defining the position of the seed pixel inside the connected component.
+ *
+ *      newValue      The new pixel value that overwrites the pixels in the connected component.
+ *
+ *      connectivity  Must be 4 or 8 and defines which pixels are neighboring, that is, are connected to each other.
+ *                    The 4-connected neighborhood of a pixel are the pixels to the left/right and those above/below.
+ *                    The 8-connected neighborhood also includes the pixels on the 4 diagonals.
+ *
+ *      flags         The following flags are allowed:
+ *
+ *          kvImageDoNotTile    Turns off internal multithreading. Multithreading of flood fill is actually not
+ *                              supported so setting this flag has not effect.
+ *
+ *  Return Value:
+ *  -------------
+ *      kvImageNoError                  Success!
+ *      kvImageNullPointerArgument      srcDest or newValue (for ARGB formats) are NULL.
+ *      kvImageInvalidParameter         connectivity is not equal to 4 or 8.
+ *      kvImageUnknownFlagsBit          Unsupported flag bits set.
+ *
+ *  This routine always work in place.
+ *
+ */
 
+VIMAGE_PF vImage_Error vImageFloodFill_Planar8(const vImage_Buffer *srcDest, void *tempBuffer,
+                                               vImagePixelCount seedX, vImagePixelCount seedY, Pixel_8 newValue, int connectivity,
+                                               vImage_Flags flags)
+VIMAGE_NON_NULL(1)
+API_AVAILABLE(macos(13.0), ios(16.0), watchos(9.0), tvos(16.0));
+
+VIMAGE_PF vImage_Error vImageFloodFill_Planar16U(const vImage_Buffer *srcDest, void *tempBuffer,
+                                                 vImagePixelCount seedX, vImagePixelCount seedY, Pixel_16U newValue, int connectivity,
+                                                 vImage_Flags flags)
+VIMAGE_NON_NULL(1)
+API_AVAILABLE(macos(13.0), ios(16.0), watchos(9.0), tvos(16.0));
+
+VIMAGE_PF vImage_Error vImageFloodFill_ARGB8888(const vImage_Buffer *srcDest, void *tempBuffer,
+                                               vImagePixelCount seedX, vImagePixelCount seedY, Pixel_8888 newValue, int connectivity,
+                                               vImage_Flags flags)
+VIMAGE_NON_NULL(1)
+API_AVAILABLE(macos(13.0), ios(16.0), watchos(9.0), tvos(16.0));
+
+VIMAGE_PF vImage_Error vImageFloodFill_ARGB16U(const vImage_Buffer *srcDest, void *tempBuffer,
+                                               vImagePixelCount seedX, vImagePixelCount seedY, Pixel_ARGB_16U newValue, int connectivity,
+                                               vImage_Flags flags)
+VIMAGE_NON_NULL(1)
+API_AVAILABLE(macos(13.0), ios(16.0), watchos(9.0), tvos(16.0));
 
 
 #ifdef __cplusplus
diff -ruN /Applications/Xcode_14.0.0-beta6.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Accelerate.framework/Frameworks/vImage.framework/Headers/vImage_Types.h /Applications/Xcode_14.1.0-beta.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Accelerate.framework/Frameworks/vImage.framework/Headers/vImage_Types.h
--- /Applications/Xcode_14.0.0-beta6.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Accelerate.framework/Frameworks/vImage.framework/Headers/vImage_Types.h	2022-08-05 16:54:09.000000000 -0400
+++ /Applications/Xcode_14.1.0-beta.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Accelerate.framework/Frameworks/vImage.framework/Headers/vImage_Types.h	2022-09-09 11:37:13.000000000 -0400
@@ -213,6 +213,40 @@
 #endif
 
 /*!
+ @typedef  vImage_PerpsectiveTransform
+ @abstract Coefficients defining the 3x3 perspective (projective) transform matrix
+ @field  a        top left cell in 3x3 transform matrix
+ @field  b        top middle cell in 3x3 transform matrix
+ @field  c        middle left cell in 3x3 transform matrix
+ @field  d        middle right cell in 3x3 transform matrix
+ @field  tx       The x-coordinate translation
+ @field  ty       The y-coordinate translation
+ @field  vx      The x-component of the projective vector
+ @field  vy      The y-component of the projective vector
+ @field  v        The homogeneous scale factor
+ */
+typedef struct vImage_PerpsectiveTransform
+{
+    float         a, b, c, d;
+    float         tx, ty;
+    float         vx, vy, v;
+} vImage_PerpsectiveTransform;
+
+/*!
+ @enum       vImage_WarpInterpolation
+ @abstract   Constants for selecting the interpolation mode
+ @discussion These constants selects the interpolation mode for certain geometry functions like perspective warp
+ @constant   kvImageInterpolationNearest      Nearest neigborhood
+ @constant   kvImageInterpolationLinear         Linear interpoation
+ */
+typedef VIMAGE_CHOICE_ENUM(vImage_WarpInterpolation, int32_t)
+{
+    kvImageInterpolationNearest      __API_AVAILABLE(macos(13.0), ios(16.0), watchos(9.0), tvos(16.0))  =    0,
+    kvImageInterpolationLinear       __API_AVAILABLE(macos(13.0), ios(16.0), watchos(9.0), tvos(16.0))  =    1,
+};
+
+
+/*!
  @typedef   Pixel_8
  @abstract   An 8-bit per component unsigned planar pixel value.
 */
@@ -624,7 +658,7 @@
     
     /* Use a lower precision, faster floating-point arithmetic for all internal computations when available.
        This applies to all functions operating on 16-bit half-precision floating-point pixels, Pixel_16F. */
-    kvImageUseFP16Accumulator     /*VIMAGE_ENUM_AVAILABLE_STARTING( __MAC_13_0, __IPHONE_16_0 )*/   =  4096,
+    kvImageUseFP16Accumulator     __API_AVAILABLE(macos(13.0), ios(16.0), watchos(9.0), tvos(16.0))   =  4096,
 };
 
 

```