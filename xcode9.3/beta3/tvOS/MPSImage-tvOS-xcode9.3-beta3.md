#MPSImage.framework
https://github.com/xamarin/xamarin-macios/issues/3553

``` diff
diff -ruN /Applications/Xcode93-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSImage.framework/Headers/MPSImage.h /Applications/Xcode93-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSImage.framework/Headers/MPSImage.h
--- /Applications/Xcode93-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSImage.framework/Headers/MPSImage.h	2018-01-27 01:56:23.000000000 -0500
+++ /Applications/Xcode93-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSImage.framework/Headers/MPSImage.h	2018-02-10 21:09:08.000000000 -0500
@@ -13,6 +13,7 @@
 #import <MPSImage/MPSImageConversion.h>
 #import <MPSImage/MPSImageConvolution.h>
 #import <MPSImage/MPSImageCopy.h>
+#import <MPSImage/MPSImageDistanceTransform.h>
 #import <MPSImage/MPSImageGuidedFilter.h>
 #import <MPSImage/MPSImageKeypoint.h>
 #import <MPSImage/MPSImageHistogram.h>
diff -ruN /Applications/Xcode93-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSImage.framework/Headers/MPSImageDistanceTransform.h /Applications/Xcode93-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSImage.framework/Headers/MPSImageDistanceTransform.h
--- /Applications/Xcode93-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSImage.framework/Headers/MPSImageDistanceTransform.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode93-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSImage.framework/Headers/MPSImageDistanceTransform.h	2018-02-10 21:09:08.000000000 -0500
@@ -0,0 +1,45 @@
+/*!
+ *  @header MPSImageDistanceTransform.h
+ *  @framework MetalPerformanceShaders
+ *
+ *  @copyright Copyright (c) 2018 Apple Inc. All rights reserved.
+ *  @abstract MetalPerformanceShaders distance transform filters
+ */
+
+#ifndef MPS_MPSImageDistanceTransform_h
+#define MPS_MPSImageDistanceTransform_h
+
+#include <MPSImage/MPSImageKernel.h>
+#include <simd/simd.h>
+
+/*!
+ *  @class      MPSImageEuclideanDistanceTransform
+ *  @discussion Perform a Euclidean Distance Transform
+ */
+MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), tvos(11.3))
+@interface  MPSImageEuclideanDistanceTransform : MPSUnaryImageKernel
+
+/*!
+ *  @abstract Specifies information to apply the statistics min-max operation on an image.
+ *  @param    device            The device the filter will run on
+ *  @return     A valid MPSImageEuclideanDistanceTransform object or nil, if failure.
+ */
+
+-(nonnull instancetype) initWithDevice: (nonnull id <MTLDevice>) device     NS_DESIGNATED_INITIALIZER;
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
+@end  /* MPSImageEuclideanDistanceTransform */
+
+#endif  /* MPS_MPSImageDistanceTransform_h */
diff -ruN /Applications/Xcode93-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSImage.framework/Headers/MPSImageGuidedFilter.h /Applications/Xcode93-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSImage.framework/Headers/MPSImageGuidedFilter.h
--- /Applications/Xcode93-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSImage.framework/Headers/MPSImageGuidedFilter.h	2018-01-29 05:15:20.000000000 -0500
+++ /Applications/Xcode93-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSImage.framework/Headers/MPSImageGuidedFilter.h	2018-02-08 20:23:02.000000000 -0500
@@ -30,7 +30,7 @@
  *
  *              There is also support for an optional weight texture that can be used to discard values in the source data.
  *
- *              Guided Filter is described at http://kaiminghe.com/publications/eccv10guidedfilter.pdf.
+ *              Guided Filter is described at https://arxiv.org/pdf/1505.00996.pdf.
  *
  */
 MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), tvos(11.3))
@@ -48,6 +48,20 @@
  */
 @property (readwrite, nonatomic) float epsilon;
 
+/*! @property   reconstructScale
+ *  @abstract   The scale parameter
+ *  @discussion The parameter used to scale the result of the reconstruction operation.
+ *              The default value is 1.0f.
+ */
+@property (readwrite, nonatomic) float reconstructScale;
+
+/*! @property   reconstructOffset
+ *  @abstract   The offset parameter
+ *  @discussion The offset parameter added to the result of the scaled reconstructed value.
+ *              The default value is 0.0f.
+ */
+@property (readwrite, nonatomic) float reconstructOffset;
+
 /*!
  *  @abstract Specifies information to apply the guided filter regression.
  *  @param    device            The device the filter will run on
@@ -105,6 +119,8 @@
  * Note: The coefficients are upsampled at the reconstruction of the filtered data.
  *       Reconstruct(guidance RGB) = a.r * R + a.g * G + a.b * B + b, where a and b
  *       are the coefficients learnt using encodeRegressionToCommandBuffer.
+ *
+ *       Final reconstructed value = value * reconstructScale + reconstructOffset
  */
 - (void)encodeReconstructionToCommandBuffer: (nonnull id <MTLCommandBuffer>)commandBuffer
                             guidanceTexture: (nonnull id <MTLTexture>)guidanceTexture

```