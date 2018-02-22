#MPSImage.framework
https://github.com/xamarin/xamarin-macios/issues/3553

``` diff
diff -ruN /Applications/Xcode92.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSImage.framework/Headers/MPSImage.h /Applications/Xcode93-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSImage.framework/Headers/MPSImage.h
--- /Applications/Xcode92.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSImage.framework/Headers/MPSImage.h	2017-10-26 16:49:56.000000000 -0400
+++ /Applications/Xcode93-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSImage.framework/Headers/MPSImage.h	2018-01-04 19:54:08.000000000 -0500
@@ -19,6 +19,7 @@
 #import <MPSImage/MPSImageMath.h>
 #import <MPSImage/MPSImageMedian.h>
 #import <MPSImage/MPSImageMorphology.h>
+#import <MPSImage/MPSImageReduce.h>
 #import <MPSImage/MPSImageResampling.h>
 #import <MPSImage/MPSImageStatistics.h>
 #import <MPSImage/MPSImageThreshold.h>
diff -ruN /Applications/Xcode92.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSImage.framework/Headers/MPSImageMath.h /Applications/Xcode93-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSImage.framework/Headers/MPSImageMath.h
--- /Applications/Xcode92.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSImage.framework/Headers/MPSImageMath.h	2017-10-27 19:45:35.000000000 -0400
+++ /Applications/Xcode93-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSImage.framework/Headers/MPSImageMath.h	2018-01-04 19:54:08.000000000 -0500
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
+@property (readwrite, nonatomic) float          minimumValue    MPS_AVAILABLE_STARTING( macos(10.13.4));
+
+/*! @property   maximumValue
+ *  @abstract   maximumValue is used to clamp the result of an arithmetic operation:
+ *              result = clamp(result, minimumValue, maximumValue).
+ *              The default value of maximumValue is FLT_MAX.
+ */
+@property (readwrite, nonatomic) float          maximumValue    MPS_AVAILABLE_STARTING( macos(10.13.4));
+
 /*
  * You must use one of the sub-classes of MPSImageArithmetic.
  */
diff -ruN /Applications/Xcode92.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSImage.framework/Headers/MPSImageReduce.h /Applications/Xcode93-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSImage.framework/Headers/MPSImageReduce.h
--- /Applications/Xcode92.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSImage.framework/Headers/MPSImageReduce.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode93-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSImage.framework/Headers/MPSImageReduce.h	2018-01-04 19:54:08.000000000 -0500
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
+MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4))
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
+MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4))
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
+MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4))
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
+MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4))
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
+MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4))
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
+MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4))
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
+MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4))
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
+MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4))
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
+MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4))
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