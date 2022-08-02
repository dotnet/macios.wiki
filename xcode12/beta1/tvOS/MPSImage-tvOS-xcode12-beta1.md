#MPSImage.framework

``` diff
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSImage.framework/Headers/MPSImage.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSImage.framework/Headers/MPSImage.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSImage.framework/Headers/MPSImage.h	2020-03-06 13:47:51.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSImage.framework/Headers/MPSImage.h	2020-06-18 10:46:54.000000000 -0400
@@ -14,6 +14,7 @@
 #import <MPSImage/MPSImageConvolution.h>
 #import <MPSImage/MPSImageCopy.h>
 #import <MPSImage/MPSImageDistanceTransform.h>
+#import <MPSImage/MPSImageEDLines.h>
 #import <MPSImage/MPSImageGuidedFilter.h>
 #import <MPSImage/MPSImageKeypoint.h>
 #import <MPSImage/MPSImageHistogram.h>
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSImage.framework/Headers/MPSImageConvolution.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSImage.framework/Headers/MPSImageConvolution.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSImage.framework/Headers/MPSImageConvolution.h	2020-03-07 11:19:26.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSImage.framework/Headers/MPSImageConvolution.h	2020-06-18 10:49:56.000000000 -0400
@@ -336,6 +336,133 @@
 
 @end  /* MPSImageSobel */
 
+/*!
+ *  @class      MPSImageCanny
+ *  @discussion The MPSImageCanny implements the Canny edge detection algorithm.
+ *              When the color model of the source and destination textures match, the
+ *              filter is applied to each channel seperately. If the destination is monochrome
+ *              but source multichannel, the source will be converted to grayscale using the
+ *              linear gray color transform vector (v).
+ *                Luminance = v[0] * pixel.x + v[1] * pixel.y + v[2] * pixel.z;
+ *
+ *              The canny edge detection algorithm consists of 5 steps:
+ *              1. Blur the source image using a Gaussian blur with a sigma parameter
+ *              2. Use horizontal and vertical Sobel filters to find a gradient magnitude and
+ *                direction.
+ *                  G = sqrt(Sx^2 + Sy^2)
+ *                  G_ang = arctan(Sy / Sx)
+ *              3. Perform non-maximum suppression to thin edges to single pixel widths.
+ *                A pixel is considered to be a maxium along the edge if it has the largest
+ *                gradient magnitude along the positive and negatve gradient direction. That
+ *                is, if the gradient direction is 90°, if the gradient magnitude of a pixel is
+ *                greater than its neighbors at -90° and 90° it is the maximum. Any pixel
+ *                which is not a maximum will have its value suppressed, by setting it's
+ *                magnitude to 0.
+ *              4. Double thresholding is preformed with two values ht and lt with ht > lt
+ *                to classify a pixel as part of a weak or strong edge. A pixel with gradient
+ *                value G is classified as:
+ *                  Strong edge: G > ht
+ *                  Weak edge: ht >= G > lt
+ *                  Not an edge: lt >= G
+ *              5. Edge tracking is performed along all weak edges to determine if they
+ *                are part of a strong edge. Any weak edges which are connected to a
+ *                strong edge are labelled true edges, along with strong edges themselves.
+ *                A pixel can be connected through any of its 8 neighbors. Any pixel marked
+ *                as a true edge is output with a high value, and all others are considered
+ *                background and output with a low value.
+ */
+MPS_CLASS_AVAILABLE_STARTING( macos(10.16), ios(14.0), macCatalyst(14.0), tvos(14.0))
+@interface  MPSImageCanny : MPSUnaryImageKernel
+
+/*! @abstract   Initialize a Canny filter on a given device using the default color
+ *              transform and default sigma value for Gaussian blur.
+ *              Default transform: BT.601/JPEG {0.299f, 0.587f, 0.114f}
+ *              Default sigma: sqrt(2)
+ *
+ *              For non-default parameters, use
+ *              -initWithDevice:linearGrayColorTransform:sigma:
+ *
+ *  @param      device  The device the filter will run on
+ *  @return     A valid object or nil, if failure.
+ */
+-(nonnull instancetype) initWithDevice: (nonnull id <MTLDevice>) device;
+
+/*! @abstract   Initialize a Canny filter on a given device with a non-default color transform and
+ *              non-default sigma.
+ *  @param      device             The device the filter will run on
+ *  @param      transform       Array of three floats describing the rgb to gray scale color transform.
+ *                @code
+ *                          Luminance = transform[0] * pixel.x +
+ *                                      transform[1] * pixel.y +
+ *                                      transform[2] * pixel.z;
+ *                @endcode
+ *  @param      sigma               The standard deviation of gaussian blur filter.
+ *                          Gaussian weight, centered at 0, at integer grid n is given as
+ *                @code
+ *                          w(i) = 1/sqrt(2*pi*sigma) * exp(-n^2/2*sigma^2)
+ *                @endcode
+ *                          If we take cut off at 1% of w(0) (max weight) beyond which weights
+ *                          are considered 0, we have
+ *                @code
+ *                          ceil (sqrt(-log(0.01)*2)*sigma) ~ ceil(3.7*sigma)
+ *                @endcode
+ *                          as rough estimate of filter width
+ *  @return     A valid object or nil, if failure.
+ */
+-(nonnull instancetype) initWithDevice: (nonnull id <MTLDevice>) device
+            linearToGrayScaleTransform: (const float * __nonnull) transform
+                                 sigma: (const float) sigma     NS_DESIGNATED_INITIALIZER;
+
+
+/*! @abstract NSSecureCoding compatability
+ *  @discussion While the standard NSSecureCoding/NSCoding method
+ *              -initWithCoder: should work, since the file can't
+ *              know which device your data is allocated on, we
+ *              have to guess and may guess incorrectly.  To avoid
+ *              that problem, use initWithCoder:device instead.
+ *  @param      aDecoder    The NSCoder subclass with your serialized MPSKernel
+ *  @param      device      The MTLDevice on which to make the MPSKernel
+ *  @return     A new MPSKernel object, or nil if failure.
+ */
+-(nullable instancetype) initWithCoder:(NSCoder * __nonnull)aDecoder
+                                device:(nonnull id <MTLDevice>) device NS_DESIGNATED_INITIALIZER;
+
+
+/*! @property    colorTransform
+ *  @discussion  Returns a pointer to the array of three floats used to convert RGBA, RGB or RG images
+ *               to the destination format when the destination is monochrome.
+ *               Value is readonly and user should not modify or free.
+ */
+@property (readonly, nonatomic, nonnull) const float* colorTransform;
+
+/*! @property sigma
+ *  @abstract Read-only sigma value used in performing Gaussian blur of the image
+ */
+@property (readonly, nonatomic) float sigma;
+
+/*! @property highThreshold
+ *  @abstract Read-write value used to set the high threshold for double thresholding, value is normalized.
+ *            Default is 0.4
+ */
+@property (readwrite, nonatomic) float highThreshold;
+
+/*! @property lowThreshold
+ *  @abstract Read-write value used to set the low threshold for double thresholding, value is normalized.
+ *            Default is 0.2
+ */
+@property (readwrite, nonatomic) float lowThreshold;
+
+/*! @property useFastMode
+ *  @abstract Read-write value used to change algorithm to an approximation of the true Canny Edge detection Algorithm.
+ *            When true, a limit is placed on how far a single strong edge can extend. The result will be similar to a true output
+ *            but some edges may terminate early, resulting in minor differences for cases with long, weak edges. The performance
+ *            for the approximate canny implementation is improved and should provide similar enough results for most cases.
+ *            Extra tuning of the high and low thresholds as well as sigma may help achieve a more similar output in this mode.
+ *            Default is YES
+*/
+@property (readwrite, nonatomic) BOOL useFastMode;
+
+@end  /* MPSImageCanny */
 
 
 /*!
@@ -363,6 +490,32 @@
  *              where w_0, h_0 are the zeroth level width and height. ie the image dimensions themselves.
  */
 
+/*!
+ *  @class      MPSImagePyramid
+ *  @discussion The MPSImagePyramid is a base class for creating different kinds of pyramid images
+ *
+ *              Currently supported pyramid-types are:
+ *              @ref MPSImageGaussianPyramid
+ *
+ *              The Gaussian image pyramid kernel is enqueued as a in-place operation using
+ *              @ref MPSUnaryImageKernel::encodeToCommandBuffer:inPlaceTexture:fallbackCopyAllocator:
+ *              and all mipmap levels after level=1, present in the provided image are filled using
+ *              the provided filtering kernel. The fallbackCopyAllocator parameter is not used.
+ *
+ *              The Gaussian image pyramid filter ignores @ref clipRect and @ref offset and fills
+ *              the entire mipmap levels.
+ *
+ *  @note       Make sure your texture type is compatible with mipmapping and supports texture views
+ *                  (see @ref MTLTextureUsagePixelFormatView).
+ *  @note       Recall the size of the nth mipmap level:
+ *              @code
+ *                  w_n = max(1, floor(w_0 / 2^n))
+ *                  h_n = max(1, floor(h_0 / 2^n)),
+ *              @endcode
+ *              where w_0, h_0 are the zeroth level width and height. ie the image dimensions themselves.
+ */
+
+
 MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(10.0), macCatalyst(13.0), tvos(10.0))
 @interface  MPSImagePyramid : MPSUnaryImageKernel
 
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSImage.framework/Headers/MPSImageDistanceTransform.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSImage.framework/Headers/MPSImageDistanceTransform.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSImage.framework/Headers/MPSImageDistanceTransform.h	2020-03-06 13:50:45.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSImage.framework/Headers/MPSImageDistanceTransform.h	2020-06-18 10:49:56.000000000 -0400
@@ -19,6 +19,20 @@
 MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), macCatalyst(13.0), tvos(11.3))
 @interface  MPSImageEuclideanDistanceTransform : MPSUnaryImageKernel
 
+/*! @property   searchLimitRadius
+ *  @abstract   Defines a search scope size around output pixel to limit closest non-zero pixel search. Optional variable.
+ *  @discussion When the non-zeroes in the input image are on average very far away from each other (ie. the distances are large),
+ *              the distance calculation algorithm has to work harder to find the closest pixel. If you don't care about getting exact
+ *              results beyond a certain distance you can use this property to limit the search space and speed up the kernels.
+ *              In case there are no non-zero pixels within this search scope around the output pixel, then the output value will
+ *              be some number that is larger than this search limit. Normally you should be fine with the default value of FLT_MAX,
+ *              which results in the exact EDT, so use this only if you need additional performance.
+ *              Typical good values are: 32, 64, 96, 128.
+ *              Default: FLT_MAX
+ */
+@property (readwrite, nonatomic) float searchLimitRadius MPS_AVAILABLE_STARTING(macos(10.16), ios(14.0), macCatalyst(14.0), tvos(14.0));
+
+
 /*!
  *  @abstract Specifies information to apply the statistics min-max operation on an image.
  *  @param    device            The device the filter will run on
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSImage.framework/Headers/MPSImageEDLines.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSImage.framework/Headers/MPSImageEDLines.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSImage.framework/Headers/MPSImageEDLines.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSImage.framework/Headers/MPSImageEDLines.h	2020-06-18 10:50:04.000000000 -0400
@@ -0,0 +1,167 @@
+//
+//  MPSImageEDLinesPrivate.h
+//  MPSImage
+//
+//  Created by Christopher Bayley on 11/22/19.
+//  Copyright © 2019 Apple. All rights reserved.
+//
+
+#ifndef MPSImageEDLinesPrivate_h
+#define MPSImageEDLinesPrivate_h
+
+/*!
+ *  @class      MPSImageEDLines
+ *  @discussion The MPSImageEDLInes class implements the EDLines line segmenting algorithm using edge-drawing (ED)
+ *              described here
+ *              https://ieeexplore.ieee.org/document/6116138
+ *
+ *              The EDLInes algorithm consists of 5 steps, the first 4 of which describe the ED algorithm:
+ *              1. Blur the source image using a Gaussian blur with a sigma parameter
+ *              2. Use horizontal and vertical Sobel filters to find a gradient magnitude and
+ *                direction.
+ *                  G = sqrt(Sx^2 + Sy^2)
+ *                  G_ang = arctan(Sy / Sx)
+ *              3. Compute anchor points, points with a high probability of being edge pixels.
+ *                Anchor points are local maxima, in the gradient image that lie on row and column
+ *                multiples of the detailRatio. This parameter effectively downsamples the gradient
+ *                image, and directly influences the density of anchor points. A larger detailRatio results
+ *                in fewer fine grained details, leaving long, main lines.
+ *              4. Anchor points are traced in a forward and backward direction along the gradient direction, until
+ *                the gradient falls below some gradientThreshold parameter or the edge of the image is reached.
+ *                The paths traced become an edge map of the image.
+ *              5. Points in the edges are fit to a line), and extended along the edge until the line error crosses a
+ *                lineErrorThreshold. Lines which are beyond a minimum length are labelled line segments and
+ *                will be outputs of the algorithm.
+ */
+
+MPS_CLASS_AVAILABLE_STARTING( macos(10.15.4), ios(13.4), macCatalyst(13.4), tvos(13.4))
+@interface  MPSImageEDLines : MPSKernel
+
+/*! @abstract   Initialize an EDLines kernel on a given device with specified parameters.
+ *  @param      device             The device the filter will run on
+ *  @param      gaussianSigma     The standard deviation of gaussian blur filter.
+ *                          Gaussian weight, centered at 0, at integer grid i is given as
+ *                @code
+ *                          w(i) = 1/sqrt(2*pi*sigma) * exp(-i^2/2*sigma^2)
+ *                @endcode
+ *                          If we take cut off at 1% of w(0) (max weight) beyond which weights
+ *                          are considered 0, we have
+ *                @code
+ *                          ceil (sqrt(-log(0.01)*2)*sigma) ~ ceil(3.7*sigma)
+ *                @endcode
+ *                          as rough estimate of filter width
+ *  @param      minLineLength           The minimum length of output line segments.
+ *  @param      maxLines                      The maximum amount of lines for the EDLines algorithm to output. The size of the
+ *                                endpointBuffer supplied at encode must be >= maxLines * 4 * sizeof(unsigned short) + sizeof(uint32_t).
+ *  @param      detailRatio                The detailRatio to use in the EDLines algorithm, which
+ *                                inversely effects the number of anchor points
+ *  @param      gradientThreshold   Any pixel with a gradient below the gradientThreshold will
+ *                                not be considerd an edge
+ *  @param      lineErrorThreshold  The limit of how much error a line segment can have relative
+ *                                to the edge it represents
+ *  @param      mergeLocalityThreshold  Determines how many pixels apart two lines can deviate spatially and still be merged.
+ *                                     This value is normalized to the diagonal length of the image.
+ *  @return     A valid object or nil, if failure.
+ */
+-(nonnull instancetype) initWithDevice: (nonnull id <MTLDevice>) device
+                         gaussianSigma: (const float) gaussianSigma
+                         minLineLength: (const unsigned short) minLineLength
+                              maxLines: (const NSUInteger) maxLines
+                           detailRatio: (const unsigned short) detailRatio
+                     gradientThreshold: (const float) gradientThreshold
+                    lineErrorThreshold: (const float) lineErrorThreshold
+                mergeLocalityThreshold: (const float) mergeLocalityThreshold NS_DESIGNATED_INITIALIZER;
+
+
+/*! @abstract NSSecureCoding compatability
+ *  @discussion While the standard NSSecureCoding/NSCoding method
+ *              -initWithCoder: should work, since the file can't
+ *              know which device your data is allocated on, we
+ *              have to guess and may guess incorrectly.  To avoid
+ *              that problem, use initWithCoder:device instead.
+ *  @param      aDecoder    The NSCoder subclass with your serialized MPSKernel
+ *  @param      device      The MTLDevice on which to make the MPSKernel
+ *  @return     A new MPSKernel object, or nil if failure.
+ */
+-(nullable instancetype) initWithCoder:(NSCoder * __nonnull)aDecoder
+                                device:(nonnull id <MTLDevice>) device NS_DESIGNATED_INITIALIZER;
+
+
+/*!
+ * @abstract Encode the filter to a command buffer using a MTLComputeCommandEncoder.
+ * @discussion The filter will not begin to execute until after the command
+ *    buffer has been enqueued and committed.
+ *
+ * @param  commandBuffer           A valid MTLCommandBuffer.
+ * @param  source                  A valid MTLTexture containing the source image for the filter
+ * @param  dest              A valid MTLTexture containing the destination image for the filter. If not nil, the output will be the edges
+ *                   found through the Edge Drawing algorithm.
+ * @param  endpointBuffer         A valid MTLBuffer to receive the line segment count and endpoint results.
+ * @param  endpointOffset         Byte offset into endpoint buffer at which to write the  line segment endpoint results. Must be a multiple of 32 bytes.
+ *                                The total line segment count and the line segment endpoints are written to the endpoint buffer. The count
+ *                                is written as a uint32_t at the start of the buffer. The line segments are written to the endpoint buffer as
+ *                                start and end pixel coordinates of the segment. Coordinates are stored as unsigned short pairs, and a
+ *                                single line segment will consist of two pairs, or four total unsigned shorts. The endpoint buffer size must
+ *                                be >= 4 * maxLines * sizeof(unsigned short) + sizeof(uint32_t).
+*/
+-(void) encodeToCommandBuffer: (nonnull id <MTLCommandBuffer>) commandBuffer
+                sourceTexture: (nonnull id <MTLTexture>) source
+           destinationTexture: (nullable id <MTLTexture>) dest
+               endpointBuffer: (nonnull id <MTLBuffer>) endpointBuffer
+               endpointOffset: (NSUInteger) endpointOffset;
+
+/*! @property   clipRectSource
+ *  @abstract   The source rectangle to use when reading data.
+ *  @discussion A MTLRegion that indicates which part of the source to read. If the clipRectSource does not lie
+ *              completely within the source image, the intersection of the image bounds and clipRectSource will
+ *              be used. The clipRectSource replaces the MPSUnaryImageKernel offset parameter for this filter.
+ *              The latter is ignored.   Default: MPSRectNoClip, use the entire source texture.
+ */
+@property (readwrite, nonatomic) MTLRegion clipRectSource;
+
+/*! @property sigma
+ *  @abstract Read-only sigma value used in performing Gaussian blur of the image.
+ *            Default is 2.0
+ */
+@property (readonly, nonatomic) float gaussianSigma;
+
+/*! @property minLineLength
+ *  @abstract Read-write value used to set the minimum length of a line segment.
+ *            Default is 32
+ */
+@property (readwrite, nonatomic) unsigned short minLineLength;
+
+/*! @property maxLines
+ *  @abstract Read-write value used to set the max number of line segments to be written out.
+ *            The endpointBuffer at encode must be >= maxLines * 4 * sizeof(unsigned short) + sizeof(uint32_t).
+ *            Default is 256
+ */
+@property (readwrite, nonatomic) NSUInteger maxLines;
+
+/*! @property detailRatio
+ *  @abstract Read-write value used to set the detailRatio to use in the EDLines algorithm
+ *            Default is 32
+ */
+@property (readwrite, nonatomic) unsigned short detailRatio;
+
+/*! @property gradientThreshold
+ *  @abstract Read-write value used to set the threshold for a pixel to be considered an edge
+ *            Default is 0.2
+ */
+@property (readwrite, nonatomic) float gradientThreshold;
+
+/*! @property lineErrorThreshold
+ *  @abstract Read-write value used to set the limit on error for a line segment relative to the edge it fits
+ *            Default is 0.05
+ */
+@property (readwrite, nonatomic) float lineErrorThreshold;
+
+/*! @property mergeLocalityThreshold
+ *  @abstract Read-write value used to set how many pixels apart two lines can deviate spatially and still be merged.
+ *            Default is 0.0025
+ */
+@property (readwrite, nonatomic) float mergeLocalityThreshold;
+
+@end  /* MPSImageEDLines */
+
+#endif /* MPSImageEDLinesPrivate_h */
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSImage.framework/Headers/MPSImageTypes.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSImage.framework/Headers/MPSImageTypes.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSImage.framework/Headers/MPSImageTypes.h	2020-03-06 13:50:45.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSImage.framework/Headers/MPSImageTypes.h	2020-06-18 10:49:56.000000000 -0400
@@ -2,7 +2,7 @@
 //  MPSImageTypes.h
 //  MPS
 //
-//  Created by Ian Ollmann on 8/20/16.
+//  Created on 8/20/16.
 //  Copyright © 2016 Apple. All rights reserved.
 //
 

```