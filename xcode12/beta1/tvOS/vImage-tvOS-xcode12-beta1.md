#vImage.framework
https://github.com/xamarin/xamarin-macios/pull/9500

``` diff
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Accelerate.framework/Frameworks/vImage.framework/Headers/Conversion.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Accelerate.framework/Frameworks/vImage.framework/Headers/Conversion.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Accelerate.framework/Frameworks/vImage.framework/Headers/Conversion.h	2020-02-29 02:01:11.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Accelerate.framework/Frameworks/vImage.framework/Headers/Conversion.h	2020-06-18 10:55:52.000000000 -0400
@@ -478,6 +478,11 @@
  */
 VIMAGE_PF vImage_Error vImageConvert_PlanarFtoARGBFFFF(const vImage_Buffer *srcA, const vImage_Buffer *srcR, const vImage_Buffer *srcG, const vImage_Buffer *srcB, const vImage_Buffer *dest, vImage_Flags flags) VIMAGE_NON_NULL(1,2,3,4,5)    API_AVAILABLE(macos(10.3), ios(5.0), watchos(1.0), tvos(5.0));
 
+#define vImageConvert_PlanarFtoRGBAFFFF(_red, _green, _blue, _alpha, _dest, _flags) \
+vImageConvert_PlanarFtoARGBFFFF((_red), (_green), (_blue), (_alpha), (_dest), (_flags))
+#define vImageConvert_PlanarFtoBGRAFFFF(_blue, _green, _red, _alpha, _dest, _flags) \
+vImageConvert_PlanarFtoARGBFFFF((_blue), (_green), (_red), (_alpha), (_dest), (_flags))
+
 /*!
  @function vImageConvert_ARGB8888toPlanar8
  
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Accelerate.framework/Frameworks/vImage.framework/Headers/Convolution.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Accelerate.framework/Frameworks/vImage.framework/Headers/Convolution.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Accelerate.framework/Frameworks/vImage.framework/Headers/Convolution.h	2020-02-29 02:01:11.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Accelerate.framework/Frameworks/vImage.framework/Headers/Convolution.h	2020-06-18 10:43:32.000000000 -0400
@@ -4,7 +4,7 @@
 *
 *  See vImage/vImage.h for more on how to view the headerdoc documentation for functions declared herein.
 *
-*  @copyright Copyright (c) 2002-2016 by Apple Inc. All rights reserved.
+*  @copyright Copyright (c) 2002-2020 by Apple Inc. All rights reserved.
 *
 *  @discussion Convolution is a weighted average between a pixel and its neighboring pixels. By smoothing
 *              out high frequency signal, convolution can be used to blur an image. By subtracting out the
@@ -26,7 +26,7 @@
 *      <pre>@textblock
 *              kvImageCopyInPlace          If any pixels covered by the kernel do no not exist, simply
 *                                          copy the corresponding source pixel to the destination. This
-*                                          will result in a ring on unconvolved content at the edges
+*                                          will result in a ring off unconvolved content at the edges
 *                                          and convolved content in the middle.
 *
 *              kvImageBackgroundColorFill  Substitute in the provided background color for missing pixels.
@@ -187,7 +187,7 @@
  *      <pre>@textblock
  *              kvImageCopyInPlace          If any pixels covered by the kernel do no not exist, simply
  *                                          copy the corresponding source pixel to the destination. This
- *                                          will result in a ring on unconvolved content at the edges
+ *                                          will result in a ring off unconvolved content at the edges
  *                                          and convolved content in the middle.
  *
  *              kvImageBackgroundColorFill  Substitute in the provided background color for missing pixels.
@@ -321,7 +321,7 @@
  *      <pre>@textblock
  *              kvImageCopyInPlace          If any pixels covered by the kernel do no not exist, simply
  *                                          copy the corresponding source pixel to the destination. This
- *                                          will result in a ring on unconvolved content at the edges
+ *                                          will result in a ring off unconvolved content at the edges
  *                                          and convolved content in the middle.
  *
  *              kvImageBackgroundColorFill  Substitute in the provided background color for missing pixels.
@@ -483,7 +483,7 @@
  *      <pre>@textblock
  *              kvImageCopyInPlace          If any pixels covered by the kernel do no not exist, simply
  *                                          copy the corresponding source pixel to the destination. This
- *                                          will result in a ring on unconvolved content at the edges
+ *                                          will result in a ring off unconvolved content at the edges
  *                                          and convolved content in the middle.
  *
  *              kvImageBackgroundColorFill  Substitute in the provided background color for missing pixels.
@@ -629,7 +629,7 @@
  *      <pre>@textblock
  *              kvImageCopyInPlace          If any pixels covered by the kernel do no not exist, simply
  *                                          copy the corresponding source pixel to the destination. This
- *                                          will result in a ring on unconvolved content at the edges
+ *                                          will result in a ring off unconvolved content at the edges
  *                                          and convolved content in the middle.
  *
  *              kvImageBackgroundColorFill  Substitute in the provided background color for missing pixels.
@@ -780,7 +780,7 @@
  *      <pre>@textblock
  *              kvImageCopyInPlace          If any pixels covered by the kernel do no not exist, simply
  *                                          copy the corresponding source pixel to the destination. This
- *                                          will result in a ring on unconvolved content at the edges
+ *                                          will result in a ring off unconvolved content at the edges
  *                                          and convolved content in the middle.
  *
  *              kvImageBackgroundColorFill  Substitute in the provided background color for missing pixels.
@@ -916,7 +916,7 @@
  *      <pre>@textblock
  *              kvImageCopyInPlace          If any pixels covered by the kernel do no not exist, simply
  *                                          copy the corresponding source pixel to the destination. This
- *                                          will result in a ring on unconvolved content at the edges
+ *                                          will result in a ring off unconvolved content at the edges
  *                                          and convolved content in the middle.
  *
  *              kvImageBackgroundColorFill  Substitute in the provided background color for missing pixels.
@@ -1083,7 +1083,7 @@
  *      <pre>@textblock
  *              kvImageCopyInPlace          If any pixels covered by the kernel do no not exist, simply
  *                                          copy the corresponding source pixel to the destination. This
- *                                          will result in a ring on unconvolved content at the edges
+ *                                          will result in a ring off unconvolved content at the edges
  *                                          and convolved content in the middle.
  *
  *              kvImageBackgroundColorFill  Substitute in the provided background color for missing pixels.
@@ -1231,7 +1231,7 @@
  *      <pre>@textblock
  *              kvImageCopyInPlace          If any pixels covered by the kernel do no not exist, simply
  *                                          copy the corresponding source pixel to the destination. This
- *                                          will result in a ring on unconvolved content at the edges
+ *                                          will result in a ring off unconvolved content at the edges
  *                                          and convolved content in the middle.
  *
  *              kvImageBackgroundColorFill  Substitute in the provided background color for missing pixels.
@@ -1395,7 +1395,7 @@
  *      <pre>@textblock
  *              kvImageCopyInPlace          If any pixels covered by the kernel do no not exist, simply
  *                                          copy the corresponding source pixel to the destination. This
- *                                          will result in a ring on unconvolved content at the edges
+ *                                          will result in a ring off unconvolved content at the edges
  *                                          and convolved content in the middle.
  *
  *              kvImageBackgroundColorFill  Substitute in the provided background color for missing pixels.
@@ -1559,7 +1559,7 @@
  *      <pre>@textblock
  *              kvImageCopyInPlace          If any pixels covered by the kernel do no not exist, simply
  *                                          copy the corresponding source pixel to the destination. This
- *                                          will result in a ring on unconvolved content at the edges
+ *                                          will result in a ring off unconvolved content at the edges
  *                                          and convolved content in the middle.
  *
  *              kvImageBackgroundColorFill  Substitute in the provided background color for missing pixels.
@@ -1749,7 +1749,7 @@
  *      <pre>@textblock
  *              kvImageCopyInPlace          If any pixels covered by the kernel do no not exist, simply
  *                                          copy the corresponding source pixel to the destination. This
- *                                          will result in a ring on unconvolved content at the edges
+ *                                          will result in a ring off unconvolved content at the edges
  *                                          and convolved content in the middle.
  *
  *              kvImageBackgroundColorFill  Substitute in the provided background color for missing pixels.
@@ -1887,7 +1887,7 @@
  *      <pre>@textblock
  *              kvImageCopyInPlace          If any pixels covered by the kernel do no not exist, simply
  *                                          copy the corresponding source pixel to the destination. This
- *                                          will result in a ring on unconvolved content at the edges
+ *                                          will result in a ring off unconvolved content at the edges
  *                                          and convolved content in the middle.
  *
  *              kvImageBackgroundColorFill  Substitute in the provided background color for missing pixels.
@@ -2037,7 +2037,7 @@
  *      <pre>@textblock
  *              kvImageCopyInPlace          If any pixels covered by the kernel do no not exist, simply
  *                                          copy the corresponding source pixel to the destination. This
- *                                          will result in a ring on unconvolved content at the edges
+ *                                          will result in a ring off unconvolved content at the edges
  *                                          and convolved content in the middle.
  *
  *              kvImageBackgroundColorFill  Substitute in the provided background color for missing pixels.
@@ -2181,7 +2181,7 @@
  *      <pre>@textblock
  *              kvImageCopyInPlace          If any pixels covered by the kernel do no not exist, simply
  *                                          copy the corresponding source pixel to the destination. This
- *                                          will result in a ring on unconvolved content at the edges
+ *                                          will result in a ring off unconvolved content at the edges
  *                                          and convolved content in the middle.
  *
  *              kvImageBackgroundColorFill  Substitute in the provided background color for missing pixels.
@@ -2344,7 +2344,7 @@
  *      <pre>@textblock
  *              kvImageCopyInPlace          If any pixels covered by the kernel do no not exist, simply
  *                                          copy the corresponding source pixel to the destination. This
- *                                          will result in a ring on unconvolved content at the edges
+ *                                          will result in a ring off unconvolved content at the edges
  *                                          and convolved content in the middle.
  *
  *              kvImageBackgroundColorFill  Substitute in the provided background color for missing pixels.
@@ -2487,7 +2487,7 @@
  *      <pre>@textblock
  *              kvImageCopyInPlace          If any pixels covered by the kernel do no not exist, simply
  *                                          copy the corresponding source pixel to the destination. This
- *                                          will result in a ring on unconvolved content at the edges
+ *                                          will result in a ring off unconvolved content at the edges
  *                                          and convolved content in the middle.
  *
  *              kvImageBackgroundColorFill  Substitute in the provided background color for missing pixels.
@@ -2646,7 +2646,7 @@
  *      <pre>@textblock
  *              kvImageCopyInPlace          If any pixels covered by the kernel do no not exist, simply
  *                                          copy the corresponding source pixel to the destination. This
- *                                          will result in a ring on unconvolved content at the edges
+ *                                          will result in a ring off unconvolved content at the edges
  *                                          and convolved content in the middle.
  *
  *              kvImageBackgroundColorFill  Substitute in the provided background color for missing pixels.
@@ -2795,7 +2795,7 @@
  *      <pre>@textblock
  *              kvImageCopyInPlace          If any pixels covered by the kernel do no not exist, simply
  *                                          copy the corresponding source pixel to the destination. This
- *                                          will result in a ring on unconvolved content at the edges
+ *                                          will result in a ring off unconvolved content at the edges
  *                                          and convolved content in the middle.
  *
  *              kvImageBackgroundColorFill  Substitute in the provided background color for missing pixels.
@@ -2859,6 +2859,617 @@
  */
 VIMAGE_PF vImage_Error vImageTentConvolve_ARGB8888( const vImage_Buffer *src, const vImage_Buffer *dest, void *tempBuffer, vImagePixelCount srcOffsetToROI_X, vImagePixelCount srcOffsetToROI_Y, uint32_t kernel_height, uint32_t kernel_width, const Pixel_8888 backgroundColor, vImage_Flags flags ) VIMAGE_NON_NULL(1,2) API_AVAILABLE(macos(10.4), ios(5.0), watchos(1.0), tvos(5.0));
 
+/*!
+ *  @functiongroup Separable Convolution
+ *
+ *  @discussion A separable convolution applies two separate 1D filters along the rows and columns
+ *              of an image in succession. This allows for a faster implementation compared to
+ *              applying the corresponding 2D convolution filter, which is the outer product of the
+ *              two 1D filters. An example is the Sobel filter for approximating the image gradient.
+ *              The Sobel filter is composed of the averaging filter {1,2,1} and the differentiation
+ *              filter {-1,0,1}. For the image x-derivative, this results in the general 2D filter:
+ *               <pre> @textblock
+ *               |1|                { {-1,0,1},
+ *               |2| * {-1,0,1} =     {-2,0,2},
+ *               |1|                  {-1,0,1}   }
+ *               @/textblock </pre>
+ *               The specialized tent convolve filter vImageTentConvolve_Planar8() is a particular
+ *               example of a separable filter.
+ *
+ *               There are functions for separable convolution of Planar8 (8-bit integer) and
+ *               PlanarF (float) images, just as for the general 2D convolutions functions above.
+ *               In addition, there are functions for separable convolution of Planar16U (16-bit
+ *               integer) images and Planar8 to Planar16U images. These 16-bit versions can be used
+ *               to, for example, implement scale-space filtering where several layers of Gaussian
+ *               smoothed images, with increasing sigma, are generated. The initial image is often
+ *               8-bit and the Gaussian smoothed images are represented with 16 bits of precision.
+ *
+ *               A difference in the API of these separable convolution functions, compared to the
+ *               general 2D functions above, is that all planar integer versions uses floating point
+ *               kernels, just as the PlanarF version. This allows for increased precision while
+ *               still being fast on modern processors. The general convolution function
+ *               vImageConvolve_Planar8() is using 16-bit kernels with a 32-bit integer accumulator
+ *               becasue at the time it was first implemented this allowed for faster execution.
+ *
+ *               All separable convolution functions also support a bias which is added to the
+ *               weighted sum of the pixels. This can be used to control the range of planar integer
+ *               images and effectively treating the 8-bit and 16-bit versions as signed ranges.
+ *               Since all separable functions support a bias as input parameter the WithBias string
+ *               has not been added to the functions names.
+ *
+ */
+
+/*!
+ *  @function vImageSepConvolve_Planar8
+ *  @abstract Separable convolution on a Planar8 image.
+ *  @discussion This filter applies two separate 1D filters along the rows and columns of
+ *              a Planar8 image.
+ *
+ *              For each pixel:
+ *      <pre>@textblock
+ *          for each pixel[y][x] in image {
+ *              float sum = bias;
+ *
+ *              // Calculate weighted average over kernel area
+ *              for each kernelY_element[i] in kernelY {
+ *                  for each kernelX_element[j] in kernelX {
+ *                  sum += kernelY_element[i] * kernelX_element[j] *
+ *                          pixel[y+i+srcOffsetToROI_Y-kernel_height/2]
+ *                               [x+j+srcOffsetToROI_X- kernel_width/2];
+ *                  }
+ *              }
+ *              // Add 0.5 to round to nearest int when converting float to uint8_t
+ *              sum = sum + 0.5f;
+ *
+ *              // write out result
+ *              result[y][x] = (uint8_t)CLAMP(sum, 0, 255);
+ *          }
+ *      @/textblock </pre>
+ *
+ *              This filter does not work in place.
+ *
+ *  @param src              The input image
+ *
+ *  @param dest             A pointer to a preallocated vImage_Buffer to receive the result image.
+ *                          This may not alias the src image.
+ *
+ *  @param tempBuffer       An optional pointer to a region of memory to use as a working area during
+ *                          computation.  The size of the tempBuffer is given by calling the function
+ *                          with the same parameters and the kvImageGetTempBufferSize flag, in which case
+ *                          the size is returned instead of an error code from the left hand side.
+ *                          You may pass NULL here, in which case a region of memory of similar size
+ *                          will be allocated by the function and freed before it returns.  Temp Buffers
+ *                          are a way of avoiding lost time due to VM faults to initialize newly allocated
+ *                          buffers. If you will be calling this function repeatedly with similar parameters
+ *                          you should use a temp buffer. If the function is called from different threads
+ *                          concurrently, a different temp buffer should be used for each.
+ *
+ *  @param srcOffsetToROI_X An offset used in tiling to shift the position of the destination image
+ *                          relative to the src image. Typically this is 0. Non-Zero values are needed
+ *                          when the destination tile is not aligned with the left edge of the image.
+ *
+ *  @param srcOffsetToROI_Y An offset used in tiling to shift the position of the destination image
+ *                          relative to the src image. Typically this is 0. Non-Zero values are needed
+ *                          when the destination tile is not aligned with the top edge of the image.
+ *
+ *  @param kernelX          A pointer to a 1D array of weights of dimension kernelX_width.
+ *                          For example, for a simple 3x3 Sobel x-derivative filter it's {-1.0, 0.0, 1.0}.
+ *
+ *  @param kernelX_width    The width of the 1D array of weights passed in as kernelX. It must be an odd number.
+ *
+ *  @param kernelY          A pointer to a 1D array of weights of dimension kernelY_width.
+ *                          For example, for a simple 3x3 Sobel x-derivative filter it's {1.0, 2.0, 1.0}.
+ *
+ *  @param kernelY_width    The width of the 1D array of weights passed in as kernelY. It must be an odd number.
+ *
+ *  @param bias             This value is added to the sum of weighted pixels.
+ *                          You might provide a bias of 128 to move the encoding for 0 to 128 so that
+ *                          negative numbers are representable, such as Sobel derivative filters.
+ *
+ *  @param backgroundColor  When the kvImageBackgroundColorFill edging mode is active, the backgroundColor
+ *                          parameter provides the background color to be used for missing pixels when the
+ *                          kernel extends off the edge of the image.
+ *
+ *  @param flags            The following flags are allowed:
+ *      <pre>@textblock
+ *              kvImageCopyInPlace          If any pixels covered by the kernel do no not exist, simply
+ *                                          copy the corresponding source pixel to the destination. This
+ *                                          will result in a ring off unconvolved content at the edges
+ *                                          and convolved content in the middle.
+ *
+ *              kvImageBackgroundColorFill  Substitute in the provided background color for missing pixels.
+ *                                          For a blur filter this will look like the edges of the image
+ *                                          have been blurred into a particular color. This is usually
+ *                                          appropriate when the color of the surface onto which the image
+ *                                          will be drawn is known.  You can also use {Alpha = 0, color = 0}
+ *                                          as a background color, and let the downstream image compositor
+ *                                          blend in the background color. In this case, the result image
+ *                                          should be treated as a premultiplied image.
+ *
+ *              kvImageEdgeExtend           Substitute in the nearest defined pixel for missing pixels.
+ *                                          This is better when the image is drawn into a frame or other
+ *                                          context where the background is not expected to contribute to
+ *                                          the final content.
+ *
+ *              kvImageTruncateKernel       This is similar to kvImageEdgeExtend, except that edge pixels are
+ *                                          simply ignored, and the bias and divisor are adjusted accordingly.
+ *                                          Because of the complication at the edges, this edging mode can
+ *                                          be significantly slower than the others. It can be numerically
+ *                                          unstable if the sum over any rectangular subsection of the kernel
+ *                                          is zero, which can result in division by zero during the computation.
+ *                                          The results for this edging mode are usually quite visually similar
+ *                                          to kvImageEdgeExtend.
+ *
+ *              kvImageGetTempBufferSize    Instead of calculating the convolution of the image, return the
+ *                                          size of the temp buffer needed for this set of parameters. Does
+ *                                          not touch the src or dest image.
+ *
+ *              kvImageDoNotTile            Disable internal multithreading.
+ *
+ *      @/textblock </pre>
+ *                          The first four flags listed are edging modes. One and only one edging mode must be
+ *                          provided. If no edging mode is provided (e.g. kvImageNoFlags), then an error will
+ *                          be returned.
+ *
+ *  @return One of the following error codes may be returned:
+ *      <pre>@textblock
+ *          kvImageNoError              Success.
+ *              >= 0                    If kvImageGetTempBufferSize is passed, this is the size of
+ *                                      the temp buffer to use with this function and this set of
+ *                                      parameters.
+ *
+ *          kvImageInvalidEdgeStyle     One and only one of the following flags must be provided:
+ *                                         { kvImageCopyInPlace, kvImageBackgroundColorFill,
+ *                                           kvImageEdgeExtend,  kvImageTruncateKernel }
+ *
+ *          kvImageRoiLargerThanInputBuffer The dest->width and height must be less than or equal
+ *                                          to corresponding dimensions of the source buffer.
+ *
+ *          kvImageInvalidOffset_X      The destination width + srcOffsetToROI_X > src->width
+ *
+ *          kvImageInvalidOffset_Y      The destination height + srcOffsetToROI_Y > src->height
+ *
+ *          kvImageNullPointerArgument  kernel may not be NULL
+ *
+ *          kvImageMemoryAllocationError Could not allocate memory to serve as a temp buffer.
+ *
+ *          kvImageInvalidKernelSize    The kernel sizes must be odd numbers.
+ *      @/textblock </pre>
+ */
+VIMAGE_PF vImage_Error
+vImageSepConvolve_Planar8(const vImage_Buffer *src, const vImage_Buffer *dest, void *tempBuffer,
+                          vImagePixelCount srcOffsetToROI_X, vImagePixelCount srcOffsetToROI_Y,
+                          const float *kernelX, uint32_t kernelX_width, const float *kernelY, uint32_t kernelY_width,
+                          float bias, Pixel_16U backgroundColor, vImage_Flags flags)
+    VIMAGE_NON_NULL(1,2) API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0));
+
+/*!
+*  @function vImageSepConvolve_PlanarF
+*  @abstract Separable convolution on a PlanarF image.
+*  @discussion This filter applies two separate 1D filters along the rows and columns of
+*              a PlanarF image.
+*
+*              For each pixel:
+*      <pre>@textblock
+*          for each pixel[y][x] in image {
+*              float sum = bias;
+*
+*              // Calculate weighted average over kernel area
+*              for each kernelY_element[i] in kernelY {
+*                  for each kernelX_element[j] in kernelX {
+*                  sum += kernelY_element[i] * kernelX_element[j] *
+*                          pixel[y+i+srcOffsetToROI_Y-kernel_height/2]
+*                               [x+j+srcOffsetToROI_X- kernel_width/2];
+*                  }
+*              }
+*
+*              // write out result
+*              result[y][x] = sum;
+*          }
+*      @/textblock </pre>
+*
+*              This filter does not work in place.
+*
+*  @param src              The input image
+*
+*  @param dest             A pointer to a preallocated vImage_Buffer to receive the result image.
+*                          This may not alias the src image.
+*
+*  @param tempBuffer       An optional pointer to a region of memory to use as a working area during
+*                          computation.  The size of the tempBuffer is given by calling the function
+*                          with the same parameters and the kvImageGetTempBufferSize flag, in which case
+*                          the size is returned instead of an error code from the left hand side.
+*                          You may pass NULL here, in which case a region of memory of similar size
+*                          will be allocated by the function and freed before it returns.  Temp Buffers
+*                          are a way of avoiding lost time due to VM faults to initialize newly allocated
+*                          buffers. If you will be calling this function repeatedly with similar parameters
+*                          you should use a temp buffer. If the function is called from different threads
+*                          concurrently, a different temp buffer should be used for each.
+*
+*  @param srcOffsetToROI_X An offset used in tiling to shift the position of the destination image
+*                          relative to the src image. Typically this is 0. Non-Zero values are needed
+*                          when the destination tile is not aligned with the left edge of the image.
+*
+*  @param srcOffsetToROI_Y An offset used in tiling to shift the position of the destination image
+*                          relative to the src image. Typically this is 0. Non-Zero values are needed
+*                          when the destination tile is not aligned with the top edge of the image.
+*
+*  @param kernelX          A pointer to a 1D array of weights of dimension kernelX_width.
+*
+*  @param kernelX_width    The width of the 1D array of weights passed in as kernelX. It must be an odd number.
+*
+*  @param kernelY          A pointer to a 1D array of weights of dimension kernelY_width.
+*
+*  @param kernelY_width    The width of the 1D array of weights passed in as kernelY. It must be an odd number.
+*
+*  @param bias             This value is added to the sum of weighted pixels.
+*
+*  @param backgroundColor  When the kvImageBackgroundColorFill edging mode is active, the backgroundColor
+*                          parameter provides the background color to be used for missing pixels when the
+*                          kernel extends off the edge of the image.
+*
+*  @param flags            The following flags are allowed:
+*      <pre>@textblock
+*              kvImageCopyInPlace          If any pixels covered by the kernel do no not exist, simply
+*                                          copy the corresponding source pixel to the destination. This
+*                                          will result in a ring off unconvolved content at the edges
+*                                          and convolved content in the middle.
+*
+*              kvImageBackgroundColorFill  Substitute in the provided background color for missing pixels.
+*                                          For a blur filter this will look like the edges of the image
+*                                          have been blurred into a particular color. This is usually
+*                                          appropriate when the color of the surface onto which the image
+*                                          will be drawn is known.  You can also use {Alpha = 0, color = 0}
+*                                          as a background color, and let the downstream image compositor
+*                                          blend in the background color. In this case, the result image
+*                                          should be treated as a premultiplied image.
+*
+*              kvImageEdgeExtend           Substitute in the nearest defined pixel for missing pixels.
+*                                          This is better when the image is drawn into a frame or other
+*                                          context where the background is not expected to contribute to
+*                                          the final content.
+*
+*              kvImageTruncateKernel       This is similar to kvImageEdgeExtend, except that edge pixels are
+*                                          simply ignored, and the bias and divisor are adjusted accordingly.
+*                                          Because of the complication at the edges, this edging mode can
+*                                          be significantly slower than the others. It can be numerically
+*                                          unstable if the sum over any rectangular subsection of the kernel
+*                                          is zero, which can result in division by zero during the computation.
+*                                          The results for this edging mode are usually quite visually similar
+*                                          to kvImageEdgeExtend.
+*
+*              kvImageGetTempBufferSize    Instead of calculating the convolution of the image, return the
+*                                          size of the temp buffer needed for this set of parameters. Does
+*                                          not touch the src or dest image.
+*
+*              kvImageDoNotTile            Disable internal multithreading.
+*
+*      @/textblock </pre>
+*                          The first four flags listed are edging modes. One and only one edging mode must be
+*                          provided. If no edging mode is provided (e.g. kvImageNoFlags), then an error will
+*                          be returned.
+*
+*  @return One of the following error codes may be returned:
+*      <pre>@textblock
+*          kvImageNoError              Success.
+*              >= 0                    If kvImageGetTempBufferSize is passed, this is the size of
+*                                      the temp buffer to use with this function and this set of
+*                                      parameters.
+*
+*          kvImageInvalidEdgeStyle     One and only one of the following flags must be provided:
+*                                         { kvImageCopyInPlace, kvImageBackgroundColorFill,
+*                                           kvImageEdgeExtend,  kvImageTruncateKernel }
+*
+*          kvImageRoiLargerThanInputBuffer The dest->width and height must be less than or equal
+*                                          to corresponding dimensions of the source buffer.
+*
+*          kvImageInvalidOffset_X      The destination width + srcOffsetToROI_X > src->width
+*
+*          kvImageInvalidOffset_Y      The destination height + srcOffsetToROI_Y > src->height
+*
+*          kvImageNullPointerArgument  kernel may not be NULL
+*
+*          kvImageMemoryAllocationError Could not allocate memory to serve as a temp buffer.
+*
+*          kvImageInvalidKernelSize    The kernel sizes must be odd numbers.
+*      @/textblock </pre>
+*/
+VIMAGE_PF vImage_Error
+vImageSepConvolve_PlanarF(const vImage_Buffer *src, const vImage_Buffer *dest, void *tempBuffer,
+                          vImagePixelCount srcOffsetToROI_X, vImagePixelCount srcOffsetToROI_Y,
+                          const float *kernelX, uint32_t kernelX_width, const float *kernelY, uint32_t kernelY_width,
+                          float bias, Pixel_F backgroundColor, vImage_Flags flags)
+    VIMAGE_NON_NULL(1,2) API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0));
+
+
+/*!
+*  @function vImageSepConvolve_Planar16U
+*  @abstract Separable convolution on a Planar16U image.
+*  @discussion This filter applies two separate 1D filters along the rows and columns of
+*              a Planar16U image.
+*
+*              For each pixel:
+*      <pre>@textblock
+*          for each pixel[y][x] in image {
+*              float sum = bias;
+*
+*              // Calculate weighted average over kernel area
+*              for each kernelY_element[i] in kernelY {
+*                  for each kernelX_element[j] in kernelX {
+*                  sum += kernelY_element[i] * kernelX_element[j] *
+*                          pixel[y+i+srcOffsetToROI_Y-kernel_height/2]
+*                               [x+j+srcOffsetToROI_X- kernel_width/2];
+*                  }
+*              }
+*              // Add 0.5 to round to nearest int when converting float to uint16_t
+*              sum = sum + 0.5f;
+*
+*              // write out result
+*              result[y][x] = (uint16_t)CLAMP(sum, 0, 65535);
+*          }
+*      @/textblock </pre>
+*
+*              This filter does not work in place.
+*
+*  @param src              The input image
+*
+*  @param dest             A pointer to a preallocated vImage_Buffer to receive the result image.
+*                          This may not alias the src image.
+*
+*  @param tempBuffer       An optional pointer to a region of memory to use as a working area during
+*                          computation.  The size of the tempBuffer is given by calling the function
+*                          with the same parameters and the kvImageGetTempBufferSize flag, in which case
+*                          the size is returned instead of an error code from the left hand side.
+*                          You may pass NULL here, in which case a region of memory of similar size
+*                          will be allocated by the function and freed before it returns.  Temp Buffers
+*                          are a way of avoiding lost time due to VM faults to initialize newly allocated
+*                          buffers. If you will be calling this function repeatedly with similar parameters
+*                          you should use a temp buffer. If the function is called from different threads
+*                          concurrently, a different temp buffer should be used for each.
+*
+*  @param srcOffsetToROI_X An offset used in tiling to shift the position of the destination image
+*                          relative to the src image. Typically this is 0. Non-Zero values are needed
+*                          when the destination tile is not aligned with the left edge of the image.
+*
+*  @param srcOffsetToROI_Y An offset used in tiling to shift the position of the destination image
+*                          relative to the src image. Typically this is 0. Non-Zero values are needed
+*                          when the destination tile is not aligned with the top edge of the image.
+*
+*  @param kernelX          A pointer to a 1D array of weights of dimension kernelX_width.
+*
+*  @param kernelX_width    The width of the 1D array of weights passed in as kernelX. It must be an odd number.
+*
+*  @param kernelY          A pointer to a 1D array of weights of dimension kernelY_width.
+*
+*  @param kernelY_width    The width of the 1D array of weights passed in as kernelY. It must be an odd number.
+*
+*  @param bias             This value is added to the sum of weighted pixels.
+*                          You might provide a bias of 2 ** 15 = 32768 to move the encoding so that
+*                          negative numbers are representable.
+*
+*  @param backgroundColor  When the kvImageBackgroundColorFill edging mode is active, the backgroundColor
+*                          parameter provides the background color to be used for missing pixels when the
+*                          kernel extends off the edge of the image.
+*
+*  @param flags            The following flags are allowed:
+*      <pre>@textblock
+*              kvImageCopyInPlace          If any pixels covered by the kernel do no not exist, simply
+*                                          copy the corresponding source pixel to the destination. This
+*                                          will result in a ring off unconvolved content at the edges
+*                                          and convolved content in the middle.
+*
+*              kvImageBackgroundColorFill  Substitute in the provided background color for missing pixels.
+*                                          For a blur filter this will look like the edges of the image
+*                                          have been blurred into a particular color. This is usually
+*                                          appropriate when the color of the surface onto which the image
+*                                          will be drawn is known.  You can also use {Alpha = 0, color = 0}
+*                                          as a background color, and let the downstream image compositor
+*                                          blend in the background color. In this case, the result image
+*                                          should be treated as a premultiplied image.
+*
+*              kvImageEdgeExtend           Substitute in the nearest defined pixel for missing pixels.
+*                                          This is better when the image is drawn into a frame or other
+*                                          context where the background is not expected to contribute to
+*                                          the final content.
+*
+*              kvImageTruncateKernel       This is similar to kvImageEdgeExtend, except that edge pixels are
+*                                          simply ignored, and the bias and divisor are adjusted accordingly.
+*                                          Because of the complication at the edges, this edging mode can
+*                                          be significantly slower than the others. It can be numerically
+*                                          unstable if the sum over any rectangular subsection of the kernel
+*                                          is zero, which can result in division by zero during the computation.
+*                                          The results for this edging mode are usually quite visually similar
+*                                          to kvImageEdgeExtend.
+*
+*              kvImageGetTempBufferSize    Instead of calculating the convolution of the image, return the
+*                                          size of the temp buffer needed for this set of parameters. Does
+*                                          not touch the src or dest image.
+*
+*              kvImageDoNotTile            Disable internal multithreading.
+*
+*      @/textblock </pre>
+*                          The first four flags listed are edging modes. One and only one edging mode must be
+*                          provided. If no edging mode is provided (e.g. kvImageNoFlags), then an error will
+*                          be returned.
+*
+*  @return One of the following error codes may be returned:
+*      <pre>@textblock
+*          kvImageNoError              Success.
+*              >= 0                    If kvImageGetTempBufferSize is passed, this is the size of
+*                                      the temp buffer to use with this function and this set of
+*                                      parameters.
+*
+*          kvImageInvalidEdgeStyle     One and only one of the following flags must be provided:
+*                                         { kvImageCopyInPlace, kvImageBackgroundColorFill,
+*                                           kvImageEdgeExtend,  kvImageTruncateKernel }
+*
+*          kvImageRoiLargerThanInputBuffer The dest->width and height must be less than or equal
+*                                          to corresponding dimensions of the source buffer.
+*
+*          kvImageInvalidOffset_X      The destination width + srcOffsetToROI_X > src->width
+*
+*          kvImageInvalidOffset_Y      The destination height + srcOffsetToROI_Y > src->height
+*
+*          kvImageNullPointerArgument  kernel may not be NULL
+*
+*          kvImageMemoryAllocationError Could not allocate memory to serve as a temp buffer.
+*
+*          kvImageInvalidKernelSize    The kernel sizes must be odd numbers.
+*      @/textblock </pre>
+*/
+VIMAGE_PF vImage_Error
+vImageSepConvolve_Planar16U(const vImage_Buffer *src, const vImage_Buffer *dest, void *tempBuffer,
+                            vImagePixelCount srcOffsetToROI_X, vImagePixelCount srcOffsetToROI_Y,
+                            const float *kernelX, uint32_t kernelX_width, const float *kernelY, uint32_t kernelY_width,
+                            float bias, Pixel_16U backgroundColor, vImage_Flags flags)
+    VIMAGE_NON_NULL(1,2) API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0));
+
+/*!
+*  @function vImageSepConvolve_Planar8to16U
+*  @abstract Separable convolution on a Planar8 image.
+*  @discussion This filter applies two separate 1D filters along the rows and columns of
+*              a Planar8 source image and writing the result to a Planar16U destination image.
+*              Both a bias and scale factor can be specified to control the range of the result.
+*
+*              For each pixel:
+*      <pre>@textblock
+*          for each pixel[y][x] in image {
+*              float sum = 0.0f;
+*
+*              // Calculate weighted average over kernel area
+*              for each kernelY_element[i] in kernelY {
+*                  for each kernelX_element[j] in kernelX {
+*                  sum += kernelY_element[i] * kernelX_element[j] *
+*                          pixel[y+i+srcOffsetToROI_Y-kernel_height/2]
+*                               [x+j+srcOffsetToROI_X- kernel_width/2];
+*                  }
+*              }
+*              // Scale sum and add bias and 0.5 to round float to uint16_t
+*              sum = scale * sum + bias + 0.5f;
+*
+*              // write out result
+*              result[y][x] = (uint16_t)CLAMP(sum, 0, 65535);
+*          }
+*      @/textblock </pre>
+*
+*              This filter does not work in place.
+*
+*  @param src              The input image
+*
+*  @param dest             A pointer to a preallocated vImage_Buffer to receive the result image.
+*                          This may not alias the src image.
+*
+*  @param tempBuffer       An optional pointer to a region of memory to use as a working area during
+*                          computation.  The size of the tempBuffer is given by calling the function
+*                          with the same parameters and the kvImageGetTempBufferSize flag, in which case
+*                          the size is returned instead of an error code from the left hand side.
+*                          You may pass NULL here, in which case a region of memory of similar size
+*                          will be allocated by the function and freed before it returns.  Temp Buffers
+*                          are a way of avoiding lost time due to VM faults to initialize newly allocated
+*                          buffers. If you will be calling this function repeatedly with similar parameters
+*                          you should use a temp buffer. If the function is called from different threads
+*                          concurrently, a different temp buffer should be used for each.
+*
+*  @param srcOffsetToROI_X An offset used in tiling to shift the position of the destination image
+*                          relative to the src image. Typically this is 0. Non-Zero values are needed
+*                          when the destination tile is not aligned with the left edge of the image.
+*
+*  @param srcOffsetToROI_Y An offset used in tiling to shift the position of the destination image
+*                          relative to the src image. Typically this is 0. Non-Zero values are needed
+*                          when the destination tile is not aligned with the top edge of the image.
+*
+*  @param kernelX          A pointer to a 1D array of weights of dimension kernelX_width.
+*
+*  @param kernelX_width    The width of the 1D array of weights passed in as kernelX. It must be an odd number.
+*
+*  @param kernelY          A pointer to a 1D array of weights of dimension kernelY_width.
+*
+*  @param kernelY_width    The width of the 1D array of weights passed in as kernelY. It must be an odd number.
+*
+*  @param scale            This value is multiplied with the sum of weighted pixels, before the bias
+*                          is applied. For example, for normalized kernels, where the weights add to 1.0,
+*                          specifying a scale of 257 ( = 65535 / 255 ) would expand the 8-bit input
+*                          range to a full 16-bit outut range.
+*
+*  @param bias             This value is added to the sum of weighted pixels.
+*
+*  @param backgroundColor  When the kvImageBackgroundColorFill edging mode is active, the backgroundColor
+*                          parameter provides the background color to be used for missing pixels when the
+*                          kernel extends off the edge of the image.
+*
+*  @param flags            The following flags are allowed:
+*      <pre>@textblock
+*              kvImageCopyInPlace          If any pixels covered by the kernel do no not exist, simply
+*                                          copy the corresponding source pixel to the destination. This
+*                                          will result in a ring off unconvolved content at the edges
+*                                          and convolved content in the middle.
+*
+*              kvImageBackgroundColorFill  Substitute in the provided background color for missing pixels.
+*                                          For a blur filter this will look like the edges of the image
+*                                          have been blurred into a particular color. This is usually
+*                                          appropriate when the color of the surface onto which the image
+*                                          will be drawn is known.  You can also use {Alpha = 0, color = 0}
+*                                          as a background color, and let the downstream image compositor
+*                                          blend in the background color. In this case, the result image
+*                                          should be treated as a premultiplied image.
+*
+*              kvImageEdgeExtend           Substitute in the nearest defined pixel for missing pixels.
+*                                          This is better when the image is drawn into a frame or other
+*                                          context where the background is not expected to contribute to
+*                                          the final content.
+*
+*              kvImageTruncateKernel       This is similar to kvImageEdgeExtend, except that edge pixels are
+*                                          simply ignored, and the bias and divisor are adjusted accordingly.
+*                                          Because of the complication at the edges, this edging mode can
+*                                          be significantly slower than the others. It can be numerically
+*                                          unstable if the sum over any rectangular subsection of the kernel
+*                                          is zero, which can result in division by zero during the computation.
+*                                          The results for this edging mode are usually quite visually similar
+*                                          to kvImageEdgeExtend.
+*
+*              kvImageGetTempBufferSize    Instead of calculating the convolution of the image, return the
+*                                          size of the temp buffer needed for this set of parameters. Does
+*                                          not touch the src or dest image.
+*
+*              kvImageDoNotTile            Disable internal multithreading.
+*
+*      @/textblock </pre>
+*                          The first four flags listed are edging modes. One and only one edging mode must be
+*                          provided. If no edging mode is provided (e.g. kvImageNoFlags), then an error will
+*                          be returned.
+*
+*  @return One of the following error codes may be returned:
+*      <pre>@textblock
+*          kvImageNoError              Success.
+*              >= 0                    If kvImageGetTempBufferSize is passed, this is the size of
+*                                      the temp buffer to use with this function and this set of
+*                                      parameters.
+*
+*          kvImageInvalidEdgeStyle     One and only one of the following flags must be provided:
+*                                         { kvImageCopyInPlace, kvImageBackgroundColorFill,
+*                                           kvImageEdgeExtend,  kvImageTruncateKernel }
+*
+*          kvImageRoiLargerThanInputBuffer The dest->width and height must be less than or equal
+*                                          to corresponding dimensions of the source buffer.
+*
+*          kvImageInvalidOffset_X      The destination width + srcOffsetToROI_X > src->width
+*
+*          kvImageInvalidOffset_Y      The destination height + srcOffsetToROI_Y > src->height
+*
+*          kvImageNullPointerArgument  kernel may not be NULL
+*
+*          kvImageMemoryAllocationError Could not allocate memory to serve as a temp buffer.
+*
+*          kvImageInvalidKernelSize    The kernel sizes must be odd numbers.
+*      @/textblock </pre>
+*/
+VIMAGE_PF vImage_Error
+vImageSepConvolve_Planar8to16U(const vImage_Buffer *src, const vImage_Buffer *dest, void *tempBuffer,
+                               vImagePixelCount srcOffsetToROI_X, vImagePixelCount srcOffsetToROI_Y,
+                               const float *kernelX, uint32_t kernelX_width, const float *kernelY, uint32_t kernelY_width,
+                               float scale, float bias, Pixel_8 backgroundColor, vImage_Flags flags)
+    VIMAGE_NON_NULL(1,2) API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0));
+
 
 #ifdef __cplusplus
 }
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Accelerate.framework/Frameworks/vImage.framework/Headers/Geometry.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Accelerate.framework/Frameworks/vImage.framework/Headers/Geometry.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Accelerate.framework/Frameworks/vImage.framework/Headers/Geometry.h	2020-03-06 13:48:33.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Accelerate.framework/Frameworks/vImage.framework/Headers/Geometry.h	2020-06-18 10:42:18.000000000 -0400
@@ -565,7 +565,7 @@
  *            //Calculate kernel values
  *            for( i = 0; i < count; i++ )
  *            {
- *                float unscaledResult = 1.0f - fabs( xArray[i] );    //LERP
+ *                float unscaledResult = max(xArray) - fabs( xArray[i] );    //LERP
  *                yArray[i] = unscaledResult;
  *                sum += unscaledResult;
  *            }
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Accelerate.framework/Frameworks/vImage.framework/Headers/Transform.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Accelerate.framework/Frameworks/vImage.framework/Headers/Transform.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Accelerate.framework/Frameworks/vImage.framework/Headers/Transform.h	2020-03-09 19:11:22.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Accelerate.framework/Frameworks/vImage.framework/Headers/Transform.h	2020-06-09 02:53:05.000000000 -0400
@@ -1411,7 +1411,7 @@
  *      kvImageBufferSizeMismatch       Sizes of the src and dest images do not match
  *      kvImageNullPointerArgument      src, dest or table pointer is NULL.
  *
- *  This routine will not work in place.
+ *  This routine will work in place.
  *
  */
 
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Accelerate.framework/Frameworks/vImage.framework/Headers/vImage_Utilities.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Accelerate.framework/Frameworks/vImage.framework/Headers/vImage_Utilities.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Accelerate.framework/Frameworks/vImage.framework/Headers/vImage_Utilities.h	2020-03-09 19:13:01.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Accelerate.framework/Frameworks/vImage.framework/Headers/vImage_Utilities.h	2020-06-18 10:55:53.000000000 -0400
@@ -406,7 +406,7 @@
  *          kvImageUnknownFlagsBit              flags must be kvImageNoFlags or kvImageNoAllocate
  *          kvImageMemoryAllocationError        Not enough memory to allocate buf->data
  *          kvImageInvalidParameter             format->bitmapInfo has unknown bits set
- *          kvImageInvalidParameter             format->version is not 0
+ *          kvImageInvalidParameter             format->version is not 0 or 1
  *          kvImageInvalidParameter             format->decode is not NULL
  *          kvImageInvalidParameter             format->bitsPerComponent is not in {0,1,2,4,5,8,16,32}
  *          kvImageInvalidImageFormat           format->renderingIntent is not a known value
@@ -827,6 +827,105 @@
 
 
 /*!
+* @function vImageConverter_CreateWithCGColorConversionInfo
+* @abstract Create a vImageConverterRef substituting in CGColorConversionInfo for the one vImage usually generates for the color conversion steps.
+* @discussion vImageConverter_CreateWithCGColorConversionInfo is like vImageConverter_CreateWithCGImageFormat, except that
+*  instead of creating its own colorspace transform for any colorspace conversions, it uses the one you pass in through CGColorConversionInfo.
+*  This gives you greater control over the fine details of colorspace conversion, for exacting color fidelity.
+*  The colorspaces for source and destination images must refer to colorspaces that have the same number of channels
+*  as the codeFragment is designed to accept / produce.
+*
+*  See Apple Sample Code "Converting an Image with Black Point Compensation" https://developer.apple.com/library/mac/samplecode/convertImage/Introduction/Intro.html
+*  for an example of usage.
+*
+*  @param colorConversionInfoRef    CGColorConversionInfo described in CGColorConversionInfo.h
+*
+*  @param srcFormat    A pointer to a populated vImage_CGImageFormat struct describing the image format
+*                      of the source image. CGColorSpaceRef will be ignored since vImage will get color space conversion
+*                      information through CGColorConversionInfo.
+*
+*  @param destFormat   A pointer to a populated vImage_CGImageFormat struct describing the image format
+*                      of the destination image. CGColorSpaceRef will be ignored since vImage will get color space conversion
+*                      information through CGColorConversionInfo.
+*
+*  @param  backgroundColor Points to an array of floats to be used as a background color if one is needed. The
+*                      backgroundColor range is assumed to be [0,1]. The channel ordering and number of color
+*                      channels must match the natural order of the destination colorSpace (e.g. RGB or CMYK).
+*                      The backgroundColor may be NULL if no background color is needed.
+*
+*                      A background color is used when the image is converted from an alpha-containing format
+*                      to an alpha-none format, in which case the alpha is removed by compositing against the
+*                      opaque background color pointed to by this parameter. If the image is instead converted
+*                      from one alpha containing format to another, then the image will be premultiplied or
+*                      unpremultiplied as necessary and no background color is necessary. (For unpremultiplication,
+*                      the result color value for pixels with alpha 0 is 0.)  Likewise, when converting between
+*                      alpha-none formats, a background color is not use. In the case of kCGImageAlphaNone ->
+*                      kCGImageAlphaNoneSkipFirst/Last, the vacant alpha channel is filled in with 1.0. If NULL
+*                      is passed here, then 0 will be used for the color channels.
+*
+*                      The vImageConverter will contain a copy of the data passed in this field.
+*
+*  @param flags        Any of the following flags are allowed:
+*
+*  <pre>@textblock
+*           kvImagePrintDiagnosticsToConsole    In the event of a problem, print out some helpful debug
+*                                               messages.
+*
+*           kvImageDoNotTile                    A converter created with this flag will operate as if
+*                                               kvImageDoNotTile was passed to vImageConvert_AnyToAny
+*                                               whether it was or not.
+*  @/textblock </pre>
+*
+*  @param error        May be NULL.  If not NULL, then a vImage_Error is returned at the address pointed to by error.
+*                      The vImage_Error will be less than 0 if an error condition occurred. Checking the vImageConverter
+*                      returned to make sure it is non-NULL is sufficient to verify success or failure of the function.
+*
+*                      Some possible error values that can occur are :
+*  <pre>@textblock
+*      kvImageNoError                      Success.
+*
+*      kvImageNullPointerArgument          srcFormat and/or destFormat is NULL.
+*
+*      kvImageUnknownFlagsBit              Currently only kvImagePrintDiagnosticsToConsole and kvImageDoNotTile are
+*                                                              allowed. All other bits in the flags field must be 0.
+*
+*      kvImageInvalidParameter             backgroundColor is NULL and the conversion needed a backgroundColor
+*
+*      kvImageInvalidImageFormat           The base colorspace must be grayscale for destination images using indexed color.
+*      kvImageInvalidImageFormat           The colorspace may be indexed color for images only if it is {1,2,4,8} bitsPerComponent
+*                                          and kCGImageAlphaNone.
+*      kvImageInvalidImageFormat           vImage_CGImageFormat.bitmapInfo & kCGBitmapAlphaInfoMask  does not encode a valid alpha
+*      kvImageInvalidImageFormat           floating point formats must be 16 or 32 bits per component. 16-bit floats are
+*                                          IEEE-754-2008 binary16 interchange format  (a.k.a. OpenEXR half float). 32-bit floats
+*                                          are the standard IEEE-754-2008 binary32 interchange format. (a.k.a float in C/C++/ObjC)
+*      kvImageInvalidImageFormat           format->renderingIntent is not a known value
+*      kvImageInvalidImageFormat           The conversion called for conversion to an input-only colorspace. Some color profiles
+*                                          (e.g. those arising from a scanner) are described as input only, because the device can
+*                                          not produce image output.
+*
+*      kvImageInvalidImageFormat           CGColorConversionInfo was found to be otherwise invalid / unusable
+*
+*      kvImageInternalError                The converter was unable to find a path from the source format to the destination format.
+*                                          This should not happen and indicates incorrect operation of the function. Please file a bug.
+*                                          The kvImagePrintDiagnosticsToConsole flag will provide additional diagnostic info.
+*  @/textblock </pre>
+*
+*          In cases where the error code is not sufficient to quickly determine the problem, the kvImagePrintDiagnosticsToConsole flag
+*          should provide additional diagnostic info.
+*
+*  @return  A vImageConverter object with reference count of 1 is created. If the call fails due to an error, then NULL
+*  will be returned. Use vImageConverter_Release to release your reference to it and allow the resources used
+*  by the converter to be returned to the system.
+*
+*  If error is not NULL, an error code will be written to that address on return.
+*
+*/
+
+VIMAGE_PF vImageConverterRef vImageConverter_CreateWithCGColorConversionInfo(CGColorConversionInfoRef colorConversionInfoRef, const vImage_CGImageFormat *sFormat, const vImage_CGImageFormat *dFormat, const CGFloat *bg, vImage_Flags flags, vImage_Error *error)
+VIMAGE_NON_NULL(1,2,3)
+API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0));
+
+/*!
  * @function  vImageConverter_MustOperateOutOfPlace
  * @abstract  Determine whether a converter is capable of operating in place.
  * @discussion  Some conversions will work if the src and destination image buffer

```