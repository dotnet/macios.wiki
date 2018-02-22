#MPSImage.framework
https://github.com/xamarin/xamarin-macios/issues/3553

``` diff
diff -ruN /Applications/Xcode93-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSImage.framework/Headers/MPSImage.h /Applications/Xcode93-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSImage.framework/Headers/MPSImage.h
--- /Applications/Xcode93-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSImage.framework/Headers/MPSImage.h	2018-01-10 22:27:40.000000000 -0500
+++ /Applications/Xcode93-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSImage.framework/Headers/MPSImage.h	2018-01-27 01:56:23.000000000 -0500
@@ -13,12 +13,14 @@
 #import <MPSImage/MPSImageConversion.h>
 #import <MPSImage/MPSImageConvolution.h>
 #import <MPSImage/MPSImageCopy.h>
+#import <MPSImage/MPSImageGuidedFilter.h>
 #import <MPSImage/MPSImageKeypoint.h>
 #import <MPSImage/MPSImageHistogram.h>
 #import <MPSImage/MPSImageIntegral.h>
 #import <MPSImage/MPSImageMath.h>
 #import <MPSImage/MPSImageMedian.h>
 #import <MPSImage/MPSImageMorphology.h>
+#import <MPSImage/MPSImageReduce.h>
 #import <MPSImage/MPSImageResampling.h>
 #import <MPSImage/MPSImageStatistics.h>
 #import <MPSImage/MPSImageThreshold.h>
diff -ruN /Applications/Xcode93-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSImage.framework/Headers/MPSImageGuidedFilter.h /Applications/Xcode93-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSImage.framework/Headers/MPSImageGuidedFilter.h
--- /Applications/Xcode93-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSImage.framework/Headers/MPSImageGuidedFilter.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode93-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSImage.framework/Headers/MPSImageGuidedFilter.h	2018-01-29 05:15:20.000000000 -0500
@@ -0,0 +1,117 @@
+/*!
+ *  @header MPSImageGuidedFilter.h
+ *  @framework MetalPerformanceShaders
+ *
+ *  @copyright Copyright (c) 2018 Apple Inc. All rights reserved.
+ *  @abstract MetalPerformanceShaders guided filter
+ */
+
+#ifndef MPS_MPSImageGuidedFilter_h
+#define MPS_MPSImageGuidedFilter_h
+
+#include <MPSImage/MPSImageKernel.h>
+#include <simd/simd.h>
+
+
+/*!
+ *  @class      MPSImageGuidedFilter
+ *  @discussion Perform Guided Filter to produce a coefficients image
+ *              The filter is broken into two stages:
+ *                  - Regression
+ *                  - Reconstruction
+ *
+ *              The regression stage learns a 4-channel "coefficient" texture (typically at a very low resolution),
+ *              and represents the per-pixel linear regression of the source texture to the guidance texture.
+ *
+ *              The reconstruction stage upsamples the coefficeints to the same size as the final output and
+ *              then at each pixel computes the inner product to produce the output.
+ *
+ *              The filter is broken into two stages to allow coefficients to be filtered (such as for example - temporally filtering for video to prevent flicker).
+ *
+ *              There is also support for an optional weight texture that can be used to discard values in the source data.
+ *
+ *              Guided Filter is described at http://kaiminghe.com/publications/eccv10guidedfilter.pdf.
+ *
+ */
+MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), tvos(11.3))
+@interface  MPSImageGuidedFilter : MPSKernel
+
+/*! @property   kernelDiameter
+ *  @abstract   The local window size
+ *  @discussion The local window size.
+ */
+@property (readonly, nonatomic) NSUInteger kernelDiameter;
+
+/*! @property   epsilon
+ *  @abstract   The regularization parameter
+ *  @discussion The parameter used when computing the linear coefficients a and b.
+ */
+@property (readwrite, nonatomic) float epsilon;
+
+/*!
+ *  @abstract Specifies information to apply the guided filter regression.
+ *  @param    device            The device the filter will run on
+ *  @param    kernelDiameter    The local window size
+ *  @return     A valid MPSImageGuidedFilterRegression object or nil, if failure.
+ */
+-(nonnull instancetype) initWithDevice: (nonnull id <MTLDevice>) device
+                        kernelDiameter: (NSUInteger) kernelDiameter NS_DESIGNATED_INITIALIZER;
+
+-(nonnull instancetype) initWithDevice: (nonnull id <MTLDevice>) device NS_UNAVAILABLE;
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
+-(nullable instancetype) initWithCoder: (NSCoder * __nonnull)aDecoder
+                                device: (nonnull id <MTLDevice>) device NS_DESIGNATED_INITIALIZER;
+
+/*!
+ * @abstract Perform Guided Filter Regression (correlation) to produce a coefficients texture
+ * @discussion The filter will not begin to execute until after the command buffer has been enqueued and committed.
+ *
+ * @param  commandBuffer           A valid MTLCommandBuffer.
+ * @param  sourceTexture           Input source texture to be filtered (typically a mask).  This should be a single channel image.
+ * @param  guidanceTexture         Input guidance texture.  This should be a color (RGB) image.
+ * @param  weightsTexture          Optional input confidence texture.  This should also a single channel image.
+ * @param  destinationCoefficientsTexture  Output texture with four coefficients that minimize the mean squared error between
+ *                                         the source and an affine function of guidance R, G, B.
+ * Note: The destinationCoefficientsTexture computes the linear cofficients "a" and "b".  The "a" coefficient is
+ *       stored in the RGB channels of destinationCoefficientsTexture and the "b" coefficient in the alpha chnanel.
+ *
+ *       Set the MPSKernelOptionsAllowReducedPrecision in the "options" property for this kernel to peform the
+ *       computations using half-precision arithmetic.  This can potentially improve performance and/or power usage.
+ */
+- (void)encodeRegressionToCommandBuffer: (nonnull id <MTLCommandBuffer>)commandBuffer
+                          sourceTexture: (nonnull id <MTLTexture>)sourceTexture
+                        guidanceTexture: (nonnull id <MTLTexture>)guidanceTexture
+                         weightsTexture: (nullable id <MTLTexture>)weightsTexture
+         destinationCoefficientsTexture: (nonnull id <MTLTexture>)destinationCoefficientsTexture;
+
+/*!
+ * @abstract Perform Guided Filter Reconstruction (inference) to produce the filtered output
+ * @discussion The filter will not begin to execute until after the command buffer has been enqueued and committed.
+ *
+ * @pparam sourceGuidanceTexture Input guidance pixel buffer.  This should be a color (RGB) image.
+ * @pparam coefficientsTexture   Input coefficients texture generated generated by a previous encodeRegressionToCommandBuffer
+ * @param destinationTexture     Output texture
+ *
+ * Note: The coefficients are upsampled at the reconstruction of the filtered data.
+ *       Reconstruct(guidance RGB) = a.r * R + a.g * G + a.b * B + b, where a and b
+ *       are the coefficients learnt using encodeRegressionToCommandBuffer.
+ */
+- (void)encodeReconstructionToCommandBuffer: (nonnull id <MTLCommandBuffer>)commandBuffer
+                            guidanceTexture: (nonnull id <MTLTexture>)guidanceTexture
+                        coefficientsTexture: (nonnull id <MTLTexture>)coefficientsTexture
+                         destinationTexture: (nonnull id <MTLTexture>)destinationTexture;
+
+@end  /* MPSImageGuidedFilter */
+
+#endif  /* MPS_MPSImageGuidedFilter_h */
+
diff -ruN /Applications/Xcode93-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSImage.framework/Headers/MPSImageHistogram.h /Applications/Xcode93-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSImage.framework/Headers/MPSImageHistogram.h
--- /Applications/Xcode93-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSImage.framework/Headers/MPSImageHistogram.h	2018-01-10 23:23:33.000000000 -0500
+++ /Applications/Xcode93-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSImage.framework/Headers/MPSImageHistogram.h	2018-01-29 05:15:20.000000000 -0500
@@ -20,7 +20,7 @@
     NSUInteger      numberOfHistogramEntries;   /**<  Specifies the number of histogram entries, or "bins" for each channel.  For example, if you want 256 histogram bins then numberOfHistogramEntries must be set to 256.  The value stored in each histogram bin is a 32-bit unsigned integer.  The size of the histogram buffer in which these bins will be stored should be >= numberOfHistogramEntries * sizeof(uint32_t) * number of channels in the image. numberOfHistogramEntries must be a power of 2 and is a minimum of 256 bins.   */
     BOOL            histogramForAlpha;          /**<  Specifies whether the histogram for the alpha channel should be computed or not. */
     vector_float4   minPixelValue;              /**<  Specifies the minimum pixel value.  Any pixel value less than this will be clipped to this value (for the purposes of histogram calculation), and assigned to the first histogram entry. This minimum value is applied to each of the four channels separately. */
-    vector_float4   maxPixelValue;              /**<  Specifies the maximum pixel value.  Any pixel value greater than this will be clipped to this value (for the purposes of histogram calculation), and assigned to the first histogram entry. This maximum value is applied to each of the four channels separately. */
+    vector_float4   maxPixelValue;              /**<  Specifies the maximum pixel value.  Any pixel value greater than this will be clipped to this value (for the purposes of histogram calculation), and assigned to the last histogram entry. This maximum value is applied to each of the four channels separately. */
 } MPSImageHistogramInfo;
 
 
diff -ruN /Applications/Xcode93-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSImage.framework/Headers/MPSImageMath.h /Applications/Xcode93-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSImage.framework/Headers/MPSImageMath.h
--- /Applications/Xcode93-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSImage.framework/Headers/MPSImageMath.h	2018-01-10 22:27:40.000000000 -0500
+++ /Applications/Xcode93-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSImage.framework/Headers/MPSImageMath.h	2018-01-29 05:15:20.000000000 -0500
@@ -36,13 +36,18 @@
  *              - Multiplicaton:    result = ((primaryScale * x) * (secondaryScale * y)) + bias
  *              - Division:         result = ((primaryScale * x) / (secondaryScale * y)) + bias
  *
+ *              To clamp the result of an arithmetic operation, where
+ *              result = clamp(result, minimumValue, maximumValue),
+ *              set the minimumValue and maximumValue appropriately. The default value of minimumValue
+ *              is -FLT_MAX. The default value of maximumValue is FLT_MAX.
+ *
  *              This filter also takes the following additional parameters:
  *              - primaryStrideInPixels
  *              - secondaryStrideInPixels
  *              These parameters can be used to control broadcasting for the data stored in the primary and
  *              secondary source images. For example, setting all strides for the primary source image to 0
- *              will result in the primarySource image being treated as a scalar value. The default value of
- *              these parameters is 1.
+ *              will result in the primarySource image being treated as a scalar value. The only supported
+ *              values are 0 or 1. The default value of these parameters is 1.
  *
  *              This filter accepts uint and int data in addition to unorm and floating-point data.
  *              
@@ -55,17 +60,32 @@
 @property (readwrite, nonatomic) float secondaryScale;
 @property (readwrite, nonatomic) float bias;
 
-
 /*! @property   primaryStrideInPixels
- *  @abstract   The secondarySource stride in the x, y, and z dimensions. The default value for each dimension is 1.
+ *  @abstract   The secondarySource stride in the x, y, and z dimensions. The only supported values are 0 or 1.
+ *              The default value for each dimension is 1.
  */
 @property(readwrite, nonatomic) MTLSize         primaryStrideInPixels;
 
 /*! @property   secondaryStrideInPixels
- *  @abstract   The secondarySource stride in the x, y, and z dimensions. The default value for each dimension is 1.
+ *  @abstract   The secondarySource stride in the x, y, and z dimensions. The only supported values are 0 or 1.
+ *              The default value for each dimension is 1.
  */
 @property(readwrite, nonatomic) MTLSize         secondaryStrideInPixels;
 
+/*! @property   minimumValue
+ *  @abstract   minimumValue is to clamp the result of an arithmetic operation:
+ *              result = clamp(result, minimumValue, maximumValue).
+ *              The default value of minimumValue is -FLT_MAX.
+ */
+@property (readwrite, nonatomic) float          minimumValue    MPS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), tvos(11.3));
+
+/*! @property   maximumValue
+ *  @abstract   maximumValue is used to clamp the result of an arithmetic operation:
+ *              result = clamp(result, minimumValue, maximumValue).
+ *              The default value of maximumValue is FLT_MAX.
+ */
+@property (readwrite, nonatomic) float          maximumValue    MPS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), tvos(11.3));
+
 /*
  * You must use one of the sub-classes of MPSImageArithmetic.
  */
diff -ruN /Applications/Xcode93-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSImage.framework/Headers/MPSImageReduce.h /Applications/Xcode93-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSImage.framework/Headers/MPSImageReduce.h
--- /Applications/Xcode93-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSImage.framework/Headers/MPSImageReduce.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode93-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSImage.framework/Headers/MPSImageReduce.h	2018-01-27 02:18:05.000000000 -0500
@@ -0,0 +1,189 @@
+/*!
+ *  @header MPSImageReduce.h
+ *  @framework MetalPerformanceShaders
+ *
+ *  @copyright Copyright (c) 2017 Apple Inc. All rights reserved.
+ *  @abstract  Reduction filters for MetalPerformanceShaders
+ */
+
+#ifndef MPS_MPSImageReduce_h
+#define MPS_MPSImageReduce_h
+
+#include <MPSImage/MPSImageKernel.h>
+
+
+/*!
+ *  @class      MPSImageReduceUnary
+ *  @discussion The MPSImageReduce performs a reduction operation
+ *              The reduction operations supported are:
+ *                   - Reduce row min
+ *                   - Reduce column min
+ *                   - Reduce row max
+ *                   - Reduce column max
+ *                   - Reduce row mean
+ *                   - Reduce column mean
+ *                   - Reduce row sum
+ *                   - Reduce column sum
+ */
+MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), tvos(11.3))
+@interface  MPSImageReduceUnary : MPSUnaryImageKernel
+
+/*! @property   clipRectSource
+ *  @abstract   The source rectangle to use when reading data.
+ *  @discussion A MTLRegion that indicates which part of the source to read. If the clipRectSource does not lie
+ *              completely within the source image, the intersection of the image bounds and clipRectSource will
+ *              be used. The clipRectSource replaces the MPSUnaryImageKernel offset parameter for this filter.
+ *              The latter is ignored.   Default: MPSRectNoClip, use the entire source texture.
+ *
+ *              The clipRect specified in MPSUnaryImageKernel is used to control the origin in the destination texture
+ *              where the min, max values are written.  The clipRect.width must be >=2.  The clipRect.height must be >= 1.
+ *
+ */
+@property (readwrite, nonatomic) MTLRegion clipRectSource;
+
+/*
+ * You must use one of the sub-classes of MPSImageReduceUnary.
+ */
+-(nonnull instancetype) initWithDevice: (nonnull id <MTLDevice>) device     NS_UNAVAILABLE;
+
+@end  /* MPSImageReduceUnary */
+
+/*!
+ *  @class      MPSImageReduceRowMin
+ *  @discussion The MPSImageReduceRowMin performs a reduction operation returning the mininmum value for each row of an image
+ */
+MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), tvos(11.3))
+@interface  MPSImageReduceRowMin : MPSImageReduceUnary
+
+/*!
+ *  @abstract Specifies information to apply the reduction operation on an image.
+ *  @param    device            The device the filter will run on
+ *  @return     A valid MPSImageReduce object or nil, if failure.
+ */
+
+-(nonnull instancetype) initWithDevice: (nonnull id <MTLDevice>) device     NS_DESIGNATED_INITIALIZER;
+
+@end  /* MPSImageReduceRowMin */
+
+
+/*!
+ *  @class      MPSImageReduceColumnMin
+ *  @discussion The MPSImageReduceColumnMin performs a reduction operation returning the mininmum value for each column of an image
+ */
+MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), tvos(11.3))
+@interface  MPSImageReduceColumnMin : MPSImageReduceUnary
+
+/*!
+ *  @abstract Specifies information to apply the reduction operation on an image.
+ *  @param    device            The device the filter will run on
+ *  @return     A valid MPSImageReduce object or nil, if failure.
+ */
+
+-(nonnull instancetype) initWithDevice: (nonnull id <MTLDevice>) device     NS_DESIGNATED_INITIALIZER;
+
+@end  /* MPSImageReduceColumnMin */
+
+/*!
+ *  @class      MPSImageReduceRowMax
+ *  @discussion The MPSImageReduceRowMax performs a reduction operation returning the maximum value for each row of an image
+ */
+MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), tvos(11.3))
+@interface  MPSImageReduceRowMax : MPSImageReduceUnary
+
+/*!
+ *  @abstract Specifies information to apply the reduction operation on an image.
+ *  @param    device            The device the filter will run on
+ *  @return     A valid MPSImageReduce object or nil, if failure.
+ */
+
+-(nonnull instancetype) initWithDevice: (nonnull id <MTLDevice>) device     NS_DESIGNATED_INITIALIZER;
+
+@end  /* MPSImageReducenRowMax */
+
+/*!
+ *  @class      MPSImageReduceColumnMax
+ *  @discussion The MPSImageReduceColumnMax performs a reduction operation returning the maximum value for each column of an image
+ */
+MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), tvos(11.3))
+@interface  MPSImageReduceColumnMax : MPSImageReduceUnary
+
+/*!
+ *  @abstract Specifies information to apply the reduction operation on an image.
+ *  @param    device            The device the filter will run on
+ *  @return     A valid MPSImageReduce object or nil, if failure.
+ */
+
+-(nonnull instancetype) initWithDevice: (nonnull id <MTLDevice>) device     NS_DESIGNATED_INITIALIZER;
+
+@end  /* MPSImageReduceColumnMax */
+
+/*!
+ *  @class      MPSImageReduceRowMean
+ *  @discussion The MPSImageReduceRowMean performs a reduction operation returning the mean value for each row of an image
+ */
+MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), tvos(11.3))
+@interface  MPSImageReduceRowMean : MPSImageReduceUnary
+
+/*!
+ *  @abstract Specifies information to apply the reduction operation on an image.
+ *  @param    device            The device the filter will run on
+ *  @return     A valid MPSImageReduce object or nil, if failure.
+ */
+
+-(nonnull instancetype) initWithDevice: (nonnull id <MTLDevice>) device     NS_DESIGNATED_INITIALIZER;
+
+@end  /* MPSImageReduceRowMean */
+
+/*!
+ *  @class      MPSImageReduceColumnMean
+ *  @discussion The MPSImageReduceColumnMean performs a reduction operation returning the mean value for each column of an image
+ */
+MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), tvos(11.3))
+@interface  MPSImageReduceColumnMean : MPSImageReduceUnary
+
+/*!
+ *  @abstract Specifies information to apply the reduction operation on an image.
+ *  @param    device            The device the filter will run on
+ *  @return     A valid MPSImageReduce object or nil, if failure.
+ */
+
+-(nonnull instancetype) initWithDevice: (nonnull id <MTLDevice>) device     NS_DESIGNATED_INITIALIZER;
+
+@end  /* MPSImageReduceColumnMean */
+
+/*!
+ *  @class      MPSImageReduceRowSum
+ *  @discussion The MPSImageReduceRowSum performs a reduction operation returning the sum for each row of an image
+ */
+MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), tvos(11.3))
+@interface  MPSImageReduceRowSum : MPSImageReduceUnary
+
+/*!
+ *  @abstract Specifies information to apply the reduction operation on an image.
+ *  @param    device            The device the filter will run on
+ *  @return     A valid MPSImageReduce object or nil, if failure.
+ */
+
+-(nonnull instancetype) initWithDevice: (nonnull id <MTLDevice>) device     NS_DESIGNATED_INITIALIZER;
+
+@end  /* MPSImageReduceRowSum */
+
+/*!
+ *  @class      MPSImageReduceColumnSum
+ *  @discussion The MPSImageReduceColumnSum performs a reduction operation returning the sum for each column of an image
+ */
+MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), tvos(11.3))
+@interface  MPSImageReduceColumnSum : MPSImageReduceUnary
+
+/*!
+ *  @abstract Specifies information to apply the reduction operation on an image.
+ *  @param    device            The device the filter will run on
+ *  @return     A valid MPSImageReduce object or nil, if failure.
+ */
+
+-(nonnull instancetype) initWithDevice: (nonnull id <MTLDevice>) device     NS_DESIGNATED_INITIALIZER;
+
+@end  /* MPSImageReduceColumnSum */
+
+#endif  /* MPS_MSImageReduce_h */
+

```