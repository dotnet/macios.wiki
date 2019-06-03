#MPSImage.framework

``` diff
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSImage.framework/Headers/MPSImageConversion.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSImage.framework/Headers/MPSImageConversion.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSImage.framework/Headers/MPSImageConversion.h	2018-10-16 01:39:15.000000000 -0400
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSImage.framework/Headers/MPSImageConversion.h	2019-06-02 01:41:24.000000000 -0400
@@ -19,7 +19,7 @@
  *  @discussion The MPSImageConversion filter performs a conversion from source to destination
  *
  */
-MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(10.0), tvos(10.0))
+MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(10.0), uikitformac(13.0), tvos(10.0))
 @interface  MPSImageConversion : MPSUnaryImageKernel
 
 /*! @property   sourceAlpha
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSImage.framework/Headers/MPSImageConvolution.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSImage.framework/Headers/MPSImageConvolution.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSImage.framework/Headers/MPSImageConvolution.h	2018-10-16 01:39:15.000000000 -0400
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSImage.framework/Headers/MPSImageConvolution.h	2019-06-01 16:49:33.000000000 -0400
@@ -45,7 +45,7 @@
  *
  */
 
-MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(9.0), tvos(9.0))
+MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(9.0), uikitformac(13.0), tvos(9.0))
 @interface  MPSImageConvolution : MPSUnaryImageKernel
 
 /*! @property kernelHeight
@@ -99,7 +99,7 @@
  */
 -(nullable instancetype) initWithCoder:(NSCoder * __nonnull)aDecoder
                                 device:(nonnull id <MTLDevice>) device NS_DESIGNATED_INITIALIZER
-                MPS_AVAILABLE_STARTING(macos(10.13), ios(11.0), tvos(11.0));
+                MPS_AVAILABLE_STARTING(macos(10.13), ios(11.0), uikitformac(13.0), tvos(11.0));
 
 @end
 
@@ -115,7 +115,7 @@
  *              The optimized convolution filter used by MPSImageLaplacian can also be used by creating a MPSImageConvolution
  *              object with kernelWidth = 3, kernelHeight = 3 and weights as specified above.
  */
-MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(10.0), tvos(10.0))
+MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(10.0), uikitformac(13.0), tvos(10.0))
 @interface  MPSImageLaplacian : MPSUnaryImageKernel
 
 /*! @property    bias
@@ -142,7 +142,7 @@
  *              is aware of this and will act accordingly to give best performance for multi-dimensional blurs.
  */
 
-MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(9.0), tvos(9.0))
+MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(9.0), uikitformac(13.0), tvos(9.0))
 @interface  MPSImageBox : MPSUnaryImageKernel
 
 
@@ -179,7 +179,7 @@
  */
 -(nullable instancetype) initWithCoder:(NSCoder * __nonnull)aDecoder
                                 device:(nonnull id <MTLDevice>) device NS_DESIGNATED_INITIALIZER
-                MPS_AVAILABLE_STARTING(macos(10.13), ios(11.0), tvos(11.0));
+                MPS_AVAILABLE_STARTING(macos(10.13), ios(11.0), uikitformac(13.0), tvos(11.0));
 
 /* You must use initWithDevice:kernelWidth:kernelHeight: instead. */
 -(nonnull instancetype) initWithDevice:(nonnull id<MTLDevice>)device    NS_UNAVAILABLE;
@@ -215,7 +215,7 @@
  *              The tent blur is a separable filter. The implementation is aware of this and will act accordingly
  *              to give best performance for multi-dimensional blurs.
  */
-MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(9.0), tvos(9.0))
+MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(9.0), uikitformac(13.0), tvos(9.0))
 @interface MPSImageTent : MPSImageBox
 
 @end
@@ -233,7 +233,7 @@
  *                  to be suitable for all common image processing needs demanding ~10 bits of precision or
  *                  less.
  */
-MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(9.0), tvos(9.0))
+MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(9.0), uikitformac(13.0), tvos(9.0))
 @interface  MPSImageGaussianBlur : MPSUnaryImageKernel
 
 /*! @abstract   Initialize a gaussian blur filter for a particular sigma and device
@@ -263,7 +263,7 @@
  */
 -(nullable instancetype) initWithCoder:(NSCoder * __nonnull)aDecoder
                                 device:(nonnull id <MTLDevice>) device NS_DESIGNATED_INITIALIZER
-                                MPS_AVAILABLE_STARTING(macos(10.13), ios(11.0), tvos(11.0));
+                                MPS_AVAILABLE_STARTING(macos(10.13), ios(11.0), uikitformac(13.0), tvos(11.0));
 
 
 /* You must use initWithDevice:sigma: instead. */
@@ -287,7 +287,7 @@
  *
  *                  Luminance = v[0] * pixel.x + v[1] * pixel.y + v[2] * pixel.z;
  */
-MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(9.0), tvos(9.0))
+MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(9.0), uikitformac(13.0), tvos(9.0))
 @interface  MPSImageSobel : MPSUnaryImageKernel
 
 /*! @abstract   Initialize a Sobel filter on a given device using the default color 
@@ -325,7 +325,7 @@
  */
 -(nullable instancetype) initWithCoder:(NSCoder * __nonnull)aDecoder
                                 device:(nonnull id <MTLDevice>) device NS_DESIGNATED_INITIALIZER
-                MPS_AVAILABLE_STARTING(macos(10.13), ios(11.0), tvos(11.0));
+                MPS_AVAILABLE_STARTING(macos(10.13), ios(11.0), uikitformac(13.0), tvos(11.0));
 
 
 /*! @property    colorTransform
@@ -363,7 +363,7 @@
  *              where w_0, h_0 are the zeroth level width and height. ie the image dimensions themselves.
  */
 
-MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(10.0), tvos(10.0))
+MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(10.0), uikitformac(13.0), tvos(10.0))
 @interface  MPSImagePyramid : MPSUnaryImageKernel
 
 /*! @abstract   Initialize a downwards 5-tap image pyramid with the default filter kernel and device
@@ -424,16 +424,21 @@
  */
 -(nullable instancetype) initWithCoder:(NSCoder * __nonnull)aDecoder
                                 device:(nonnull id <MTLDevice>) device NS_DESIGNATED_INITIALIZER
-                        MPS_AVAILABLE_STARTING(macos(10.13), ios(11.0), tvos(11.0));
+                        MPS_AVAILABLE_STARTING(macos(10.13), ios(11.0), uikitformac(13.0), tvos(11.0));
 
 @end
 
 /*!
  *  @class      MPSImageGaussianPyramid
- *  @discussion The Gaussian image pyramid is constructed as follows:
- *              First the zeroth level mipmap of the input image is filtered with the specified
- *              convolution kernel.
- *              The default the convolution filter kernel is
+ *  @discussion A Gaussian image pyramid is constructed as follows:
+ *              The mipmap level zero is the source of the operation and is left untouched and
+ *              the subsequent mipmap levels are constructed from it recursively:
+ *              @code
+ *                  mip[ level = n + 1 ] = Downsample( filter( mip[ level = n ] ) ), where
+ *              @endcode
+ *              "filter()" applies a filter with the specified convolution kernel and
+ *              "Downsample()" removes odd rows and columns from the input image.
+ *              The default convolution filter kernel for this operation is
  *              @code
  *                  k = w w^T, where w = [ 1/16,  1/4,  3/8,  1/4,  1/16 ]^T,
  *              @endcode
@@ -441,8 +446,8 @@
  *              @code
  *                  k = w w^T, where w = [ (1/4 - a/2),  1/4,  a,  1/4,  (1/4 - a/2) ]^T
  *              @endcode
- *              or the user can provide a completely custom kernel. After this the image is downsampled by
- *              removing all odd rows and columns, which defines the next level in the Gaussian image pyramid.
+ *              or the user can provide a completely custom kernel.
+ *
  *              This procedure is continued until every mipmap level present in the image texture are
  *              filled with the pyramid levels.
  *
@@ -451,7 +456,7 @@
  *              where the fallback allocator is ignored.
  */
 
-MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(10.0), tvos(10.0))
+MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(10.0), uikitformac(13.0), tvos(10.0))
 @interface  MPSImageGaussianPyramid : MPSImagePyramid
 @end
 
@@ -502,7 +507,7 @@
  *                    (from which they are inherited), corresponding to no offset applied to the source and unbounded region of interest
  *                    in every destination mip-level; all updates to these properties are ignored.
  */
-MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(10.0), tvos(10.0))
+MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(10.0), uikitformac(13.0), tvos(10.0))
 @interface  MPSImageLaplacianPyramid : MPSImagePyramid
     @property(readwrite, assign, nonatomic, setter = setLaplacianBias:,  getter = getLaplacianBias  ) float laplacianBias;
     @property(readwrite, assign, nonatomic, setter = setLaplacianScale:, getter = getLaplacianScale ) float laplacianScale;
@@ -522,7 +527,7 @@
  *              for reconstruction of the original Gaussian pyramid data, and it is user's responsibility 
  *              to propagate it around, i.e. via the use of MTLBlitCommandEncoder.
  */
-MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(10.0), tvos(10.0))
+MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(10.0), uikitformac(13.0), tvos(10.0))
 @interface  MPSImageLaplacianPyramidSubtract : MPSImageLaplacianPyramid
 @end
 
@@ -545,7 +550,7 @@
  *             discussed for MPSImageLaplacianPyramidSubtract. Just like for MPSImageLaplacianPyramidSubtract, if the destination texture needs 
  *             to contain all mip-level of the Gaussian pyramid including the top level, it can be just from the source texture.
  */
-MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(10.0), tvos(10.0))
+MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(10.0), uikitformac(13.0), tvos(10.0))
 @interface  MPSImageLaplacianPyramidAdd : MPSImageLaplacianPyramid
 @end
 
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSImage.framework/Headers/MPSImageCopy.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSImage.framework/Headers/MPSImageCopy.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSImage.framework/Headers/MPSImageCopy.h	2018-10-19 17:06:40.000000000 -0400
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSImage.framework/Headers/MPSImageCopy.h	2019-06-01 16:44:14.000000000 -0400
@@ -26,7 +26,7 @@
  *              image height * number of featureChannels in the image.
  *
  */
-MPS_CLASS_AVAILABLE_STARTING(macos(10.13), ios(11.0), tvos(11.0))
+MPS_CLASS_AVAILABLE_STARTING(macos(10.13), ios(11.0), uikitformac(13.0), tvos(11.0))
 @interface  MPSImageCopyToMatrix : MPSKernel
 
 /*! @property   destinationMatrixOrigin
@@ -118,7 +118,7 @@
                       sourceImages: (nonnull MPSImageBatch *) sourceImages
                  destinationMatrix: (nonnull MPSMatrix *) destinationMatrix
     MPS_SWIFT_NAME(encodeBatch(commandBuffer:sourceImages:destinationMatrix:))
-    MPS_AVAILABLE_STARTING(macos(10.14), ios(12.0), tvos(12.0));
+    MPS_AVAILABLE_STARTING(macos(10.14), ios(12.0), uikitformac(13.0), tvos(12.0));
 
 
 
@@ -131,7 +131,7 @@
  *              The operation is the reverse of MPSImageCopyToMatrix.
  *
  */
-MPS_CLASS_AVAILABLE_STARTING(macos(10.14), ios(12.0), tvos(12.0))
+MPS_CLASS_AVAILABLE_STARTING(macos(10.14), ios(12.0), uikitformac(13.0), tvos(12.0))
 @interface  MPSMatrixCopyToImage : MPSKernel
 
 /*! @property   sourceMatrixOrigin
@@ -224,7 +224,7 @@
                       sourceMatrix: (nonnull MPSMatrix *) sourceMatrix
                  destinationImages: (nonnull MPSImageBatch *) destinationImages
 MPS_SWIFT_NAME(encodeBatch(commandBuffer:sourceMatrix:destinationImages:))
-MPS_AVAILABLE_STARTING(macos(10.14), ios(12.0), tvos(12.0));
+MPS_AVAILABLE_STARTING(macos(10.14), ios(12.0), uikitformac(13.0), tvos(12.0));
 
 
 
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSImage.framework/Headers/MPSImageDistanceTransform.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSImage.framework/Headers/MPSImageDistanceTransform.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSImage.framework/Headers/MPSImageDistanceTransform.h	2018-10-16 01:39:15.000000000 -0400
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSImage.framework/Headers/MPSImageDistanceTransform.h	2019-06-02 01:41:24.000000000 -0400
@@ -16,7 +16,7 @@
  *  @class      MPSImageEuclideanDistanceTransform
  *  @discussion Perform a Euclidean Distance Transform
  */
-MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), tvos(11.3))
+MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3))
 @interface  MPSImageEuclideanDistanceTransform : MPSUnaryImageKernel
 
 /*!
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSImage.framework/Headers/MPSImageGuidedFilter.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSImage.framework/Headers/MPSImageGuidedFilter.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSImage.framework/Headers/MPSImageGuidedFilter.h	2018-10-16 01:39:15.000000000 -0400
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSImage.framework/Headers/MPSImageGuidedFilter.h	2019-06-01 16:49:33.000000000 -0400
@@ -33,7 +33,7 @@
  *              Guided Filter is described at https://arxiv.org/pdf/1505.00996.pdf.
  *
  */
-MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), tvos(11.3))
+MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3))
 @interface  MPSImageGuidedFilter : MPSKernel
 
 /*! @property   kernelDiameter
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSImage.framework/Headers/MPSImageHistogram.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSImage.framework/Headers/MPSImageHistogram.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSImage.framework/Headers/MPSImageHistogram.h	2018-10-19 17:06:40.000000000 -0400
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSImage.framework/Headers/MPSImageHistogram.h	2019-06-01 16:49:33.000000000 -0400
@@ -29,7 +29,7 @@
  *  @discussion The MPSImageHistogram computes the histogram of an image.
  *              
  */
-MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(9.0), tvos(9.0))
+MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(9.0), uikitformac(13.0), tvos(9.0))
 @interface  MPSImageHistogram : MPSKernel
 
 /*! @property   clipRectSource
@@ -88,7 +88,7 @@
  */
 -(nullable instancetype) initWithCoder:(NSCoder * __nonnull)aDecoder
                                 device:(nonnull id <MTLDevice>) device NS_DESIGNATED_INITIALIZER
-                        MPS_AVAILABLE_STARTING(macos(10.13), ios(11.0), tvos(11.0));
+                        MPS_AVAILABLE_STARTING(macos(10.13), ios(11.0), uikitformac(13.0), tvos(11.0));
 
 /*!
  *  @abstract Encode the filter to a command buffer using a MTLComputeCommandEncoder.
@@ -141,7 +141,7 @@
  *              min(computed maximum pixel value, MPSImageHistogramInfo.maxPixelValue) are used to
  *              compute the normalized histogram.
  */
-MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(9.0), tvos(9.0))
+MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(9.0), uikitformac(13.0), tvos(9.0))
 @interface  MPSImageNormalizedHistogram : MPSKernel
 
 /*! @property   clipRectSource
@@ -190,7 +190,7 @@
  */
 -(nullable instancetype) initWithCoder:(NSCoder * __nonnull)aDecoder
                                 device:(nonnull id <MTLDevice>) device NS_DESIGNATED_INITIALIZER
-MPS_AVAILABLE_STARTING(macos(10.13), ios(11.0), tvos(11.0));
+MPS_AVAILABLE_STARTING(macos(10.13), ios(11.0), uikitformac(13.0), tvos(11.0));
 
 /*!
  *  @abstract Encode the filter to a command buffer using a MTLComputeCommandEncoder.
@@ -264,7 +264,7 @@
  *              they will probably not be equalized by it.) This filter usually will not be able 
  *              to work in place.
  */
-MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(9.0), tvos(9.0))
+MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(9.0), uikitformac(13.0), tvos(9.0))
 @interface  MPSImageHistogramEqualization : MPSUnaryImageKernel
 
 /*! @property   histogramInfo
@@ -296,7 +296,7 @@
  */
 -(nullable instancetype) initWithCoder:(NSCoder * __nonnull)aDecoder
                                 device:(nonnull id <MTLDevice>) device NS_DESIGNATED_INITIALIZER
-                            MPS_AVAILABLE_STARTING(macos(10.13), ios(11.0), tvos(11.0));
+                            MPS_AVAILABLE_STARTING(macos(10.13), ios(11.0), uikitformac(13.0), tvos(11.0));
 
 /*!
  *  @abstract Encode the transform function to a command buffer using a MTLComputeCommandEncoder.
@@ -336,7 +336,7 @@
  *              converts the image so that its histogram matches the desired histogram.
  *
  */
-MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(9.0), tvos(9.0))
+MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(9.0), uikitformac(13.0), tvos(9.0))
 @interface  MPSImageHistogramSpecification : MPSUnaryImageKernel
 
 /*! @property   histogramInfo
@@ -393,7 +393,7 @@
  */
 -(nullable instancetype) initWithCoder:(NSCoder * __nonnull)aDecoder
                                 device:(nonnull id <MTLDevice>) device NS_DESIGNATED_INITIALIZER
-                            MPS_AVAILABLE_STARTING(macos(10.13), ios(11.0), tvos(11.0));
+                            MPS_AVAILABLE_STARTING(macos(10.13), ios(11.0), uikitformac(13.0), tvos(11.0));
 
 /*!
  *  @abstract Encode the transform function to a command buffer using a MTLComputeCommandEncoder.
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSImage.framework/Headers/MPSImageIntegral.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSImage.framework/Headers/MPSImageIntegral.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSImage.framework/Headers/MPSImageIntegral.h	2018-10-16 01:39:15.000000000 -0400
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSImage.framework/Headers/MPSImageIntegral.h	2019-06-02 01:41:24.000000000 -0400
@@ -26,7 +26,7 @@
  *
  *              This kernel accepts uint and int textures in addition to unorm and floating-point textures.
  */
-MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(9.0), tvos(9.0))
+MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(9.0), uikitformac(13.0), tvos(9.0))
 @interface  MPSImageIntegral : MPSUnaryImageKernel
 
 @end    /* MPSImageIntegral */
@@ -47,7 +47,7 @@
  *
  *              This kernel accepts uint and int textures in addition to unorm and floating-point textures.
  */
-MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(9.0), tvos(9.0))
+MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(9.0), uikitformac(13.0), tvos(9.0))
 @interface  MPSImageIntegralOfSquares : MPSUnaryImageKernel
 
 @end    /* MPSImageIntegralOfSquares */
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSImage.framework/Headers/MPSImageKernel.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSImage.framework/Headers/MPSImageKernel.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSImage.framework/Headers/MPSImageKernel.h	2018-10-16 01:39:15.000000000 -0400
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSImage.framework/Headers/MPSImageKernel.h	2019-06-01 16:44:17.000000000 -0400
@@ -124,7 +124,7 @@
  *  @dependency This depends on Metal.framework
  *  @discussion A MPSUnaryImageKernel consumes one MTLTexture and produces one MTLTexture.
  */
-MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(9.0), tvos(9.0))
+MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(9.0), uikitformac(13.0), tvos(9.0))
 @interface MPSUnaryImageKernel : MPSKernel
 
 
@@ -182,7 +182,7 @@
  */
 -(nullable instancetype) initWithCoder:(NSCoder * __nonnull)aDecoder
                                 device:(nonnull id <MTLDevice>) device NS_DESIGNATED_INITIALIZER
-                            MPS_AVAILABLE_STARTING(macos(10.13), ios(11.0), tvos(11.0));
+                            MPS_AVAILABLE_STARTING(macos(10.13), ios(11.0), uikitformac(13.0), tvos(11.0));
 
 /*!
  *  This method attempts to apply the MPSKernel in place on a texture.
@@ -219,14 +219,14 @@
  *  Sample usage with a copy allocator:
  *  @code
  *  id <MTLTexture> inPlaceTex = ...;
- *  MPSImageSobel *sobelFiler = [[MPSImageSobel alloc] initWithDevice: my_device];
+ *  MPSImageSobel *sobelFiler = [[MPSImageSobel alloc] initWithDevice: myDevice];
  *
  *  // With a fallback MPSCopyAllocator, failure should only occur in exceptional
  *  // conditions such as MTLTexture allocation failure or programmer error.
  *  // That is, the operation is roughly as robust as the MPSCopyAllocator.
  *  // Depending on the quality of that, we might decide we are justified here
  *  // in not checking the return value.
- *  [sobelFilter encodeToCommandBuffer: my_command_buffer
+ *  [sobelFilter encodeToCommandBuffer: myCommandBuffer
  *                      inPlaceTexture: &inPlaceTex  // may be replaced!
  *               fallbackCopyAllocator: myAllocator];
  *
@@ -341,7 +341,7 @@
  *  @dependency This depends on Metal.framework
  *  @discussion A MPSBinaryImageKernel consumes two MTLTextures and produces one MTLTexture.
  */
-MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(9.0), tvos(9.0))
+MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(9.0), uikitformac(13.0), tvos(9.0))
 @interface MPSBinaryImageKernel : MPSKernel
 
 /*! @property   primaryOffset
@@ -421,7 +421,7 @@
  */
 -(nullable instancetype) initWithCoder:(NSCoder * __nonnull)aDecoder
                                 device:(nonnull id <MTLDevice>) device NS_DESIGNATED_INITIALIZER
-                MPS_AVAILABLE_STARTING(macos(10.13), ios(11.0), tvos(11.0));
+                MPS_AVAILABLE_STARTING(macos(10.13), ios(11.0), uikitformac(13.0), tvos(11.0));
 
 
 /*!
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSImage.framework/Headers/MPSImageKeypoint.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSImage.framework/Headers/MPSImageKeypoint.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSImage.framework/Headers/MPSImageKeypoint.h	2018-10-19 17:06:40.000000000 -0400
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSImage.framework/Headers/MPSImageKeypoint.h	2019-06-01 16:44:14.000000000 -0400
@@ -38,7 +38,7 @@
  *              The pixel format of the source image must be MTLPixelFormatR8Unorm.
  *
  */
-MPS_CLASS_AVAILABLE_STARTING(macos(10.13), ios(11.0), tvos(11.0))
+MPS_CLASS_AVAILABLE_STARTING(macos(10.13), ios(11.0), uikitformac(13.0), tvos(11.0))
 @interface  MPSImageFindKeypoints : MPSKernel
 
 /*! @property   keypointRangeInfo
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSImage.framework/Headers/MPSImageMath.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSImage.framework/Headers/MPSImageMath.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSImage.framework/Headers/MPSImageMath.h	2018-10-16 01:39:15.000000000 -0400
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSImage.framework/Headers/MPSImageMath.h	2019-06-02 01:41:24.000000000 -0400
@@ -53,7 +53,7 @@
  *              
  *              You must use one of the sub-classes of MPSImageArithmetic.
  */
-MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(11.0), tvos(11.0))
+MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(11.0), uikitformac(13.0), tvos(11.0))
 @interface  MPSImageArithmetic : MPSBinaryImageKernel
 
 @property (readwrite, nonatomic) float primaryScale;
@@ -77,14 +77,14 @@
  *              result = clamp(result, minimumValue, maximumValue).
  *              The default value of minimumValue is -FLT_MAX.
  */
-@property (readwrite, nonatomic) float          minimumValue    MPS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), tvos(11.3));
+@property (readwrite, nonatomic) float          minimumValue    MPS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3));
 
 /*! @property   maximumValue
  *  @abstract   maximumValue is used to clamp the result of an arithmetic operation:
  *              result = clamp(result, minimumValue, maximumValue).
  *              The default value of maximumValue is FLT_MAX.
  */
-@property (readwrite, nonatomic) float          maximumValue    MPS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), tvos(11.3));
+@property (readwrite, nonatomic) float          maximumValue    MPS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3));
 
 /*
  * You must use one of the sub-classes of MPSImageArithmetic.
@@ -101,7 +101,7 @@
  *              For each pixel in the primary source image (x) and each pixel in a secondary source image (y),
  *              it applies the following function: result = ((primaryScale * x) + (secondaryScale * y)) + bias.
  */
-MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(11.0), tvos(11.0))
+MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(11.0), uikitformac(13.0), tvos(11.0))
 @interface  MPSImageAdd : MPSImageArithmetic
 
 /*!
@@ -121,7 +121,7 @@
  *              For each pixel in the primary source image (x) and each pixel in a secondary source image (y),
  *              it applies the following function: result = ((primaryScale * x) - (secondaryScale * y)) + bias.
  */
-MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(11.0), tvos(11.0))
+MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(11.0), uikitformac(13.0), tvos(11.0))
 @interface  MPSImageSubtract : MPSImageArithmetic
 
 /*!
@@ -141,7 +141,7 @@
  *              For each pixel in the primary source image (x) and each pixel in a secondary source image (y),
  *              it applies the following function: result = ((primaryScale * x) * (secondaryScale * y)) + bias.
  */
-MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(11.0), tvos(11.0))
+MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(11.0), uikitformac(13.0), tvos(11.0))
 @interface  MPSImageMultiply : MPSImageArithmetic
 
 /*!
@@ -161,7 +161,7 @@
  *              For each pixel in the primary source image (x) and each pixel in a secondary source image (y),
  *              it applies the following function: result = ((primaryScale * x) / (secondaryScale * y)) + bias.
  */
-MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(11.0), tvos(11.0))
+MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(11.0), uikitformac(13.0), tvos(11.0))
 @interface  MPSImageDivide : MPSImageArithmetic
 
 /*!
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSImage.framework/Headers/MPSImageMedian.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSImage.framework/Headers/MPSImageMedian.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSImage.framework/Headers/MPSImageMedian.h	2018-10-16 01:39:15.000000000 -0400
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSImage.framework/Headers/MPSImageMedian.h	2019-06-02 01:41:24.000000000 -0400
@@ -22,7 +22,7 @@
  *              NOTE: The MPSImageMedian filter currently only supports images with <= 8 bits/channel.
  *
  */
-MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(9.0), tvos(9.0))
+MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(9.0), uikitformac(13.0), tvos(9.0))
 @interface  MPSImageMedian : MPSUnaryImageKernel
 
 /*! @property   kernelDiameter
@@ -55,7 +55,7 @@
  */
 -(nullable instancetype) initWithCoder:(NSCoder * __nonnull)aDecoder
                                 device:(nonnull id <MTLDevice>) device NS_DESIGNATED_INITIALIZER
-                        MPS_AVAILABLE_STARTING(macos(10.13), ios(11.0), tvos(11.0));
+                        MPS_AVAILABLE_STARTING(macos(10.13), ios(11.0), uikitformac(13.0), tvos(11.0));
 
 
 /* You must use initWithDevice:kernelDiameter: instead. */
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSImage.framework/Headers/MPSImageMorphology.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSImage.framework/Headers/MPSImageMorphology.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSImage.framework/Headers/MPSImageMorphology.h	2018-10-19 17:06:03.000000000 -0400
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSImage.framework/Headers/MPSImageMorphology.h	2019-06-01 16:44:14.000000000 -0400
@@ -18,7 +18,7 @@
  *              in the source image. If there are multiple channels in the source image, each channel is processed independently.
  *              The edgeMode property is assumed to always be MPSImageEdgeModeClamp for this filter.
  */
-MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(9.0), tvos(9.0))
+MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(9.0), uikitformac(13.0), tvos(9.0))
 @interface  MPSImageAreaMax : MPSUnaryImageKernel
 
 /*! @property kernelHeight
@@ -54,7 +54,7 @@
  */
 -(nullable instancetype) initWithCoder:(NSCoder * __nonnull)aDecoder
                                 device:(nonnull id <MTLDevice>) device NS_DESIGNATED_INITIALIZER
-                    MPS_AVAILABLE_STARTING(macos(10.13), ios(11.0), tvos(11.0));
+                    MPS_AVAILABLE_STARTING(macos(10.13), ios(11.0), uikitformac(13.0), tvos(11.0));
 
 /* You must use initWithDevice:kernelWidth:kernelHeight: instead. */
 -(nonnull instancetype) initWithDevice:(nonnull id<MTLDevice>)device        NS_UNAVAILABLE;
@@ -68,7 +68,7 @@
  *               It has the same methods as MPSImageAreaMax
  *               The edgeMode property is assumed to always be MPSImageEdgeModeClamp for this filter.
  */
-MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(9.0), tvos(9.0))
+MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(9.0), uikitformac(13.0), tvos(9.0))
 @interface  MPSImageAreaMin : MPSImageAreaMax
 
 @end  /* MPSImageAreaMin */
@@ -92,7 +92,7 @@
  *
  *              The edgeMode property is assumed to always be MPSImageEdgeModeClamp for this filter.
  */
-MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(9.0), tvos(9.0))
+MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(9.0), uikitformac(13.0), tvos(9.0))
 @interface  MPSImageDilate : MPSUnaryImageKernel
 /*! @property kernelHeight
  *  @abstract  The height of the filter window. Must be an odd number.
@@ -143,7 +143,7 @@
  */
 -(nullable instancetype) initWithCoder:(NSCoder * __nonnull)aDecoder
                                 device:(nonnull id <MTLDevice>) device NS_DESIGNATED_INITIALIZER
-                        MPS_AVAILABLE_STARTING(macos(10.13), ios(11.0), tvos(11.0));
+                        MPS_AVAILABLE_STARTING(macos(10.13), ios(11.0), uikitformac(13.0), tvos(11.0));
 
 
 @end  /* MPSImageDilate */
@@ -170,7 +170,7 @@
  *              This allows MPSImageDilate and MPSImageErode to use the same filter, making open and close operators easier to write.
  *              The edgeMode property is assumed to always be MPSImageEdgeModeClamp for this filter.
  */
-MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(9.0), tvos(9.0))
+MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(9.0), uikitformac(13.0), tvos(9.0))
 @interface  MPSImageErode : MPSImageDilate
 @end
 
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSImage.framework/Headers/MPSImageReduce.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSImage.framework/Headers/MPSImageReduce.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSImage.framework/Headers/MPSImageReduce.h	2018-09-15 03:38:49.000000000 -0400
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSImage.framework/Headers/MPSImageReduce.h	2019-06-01 16:44:14.000000000 -0400
@@ -25,7 +25,7 @@
  *                   - Reduce row sum
  *                   - Reduce column sum
  */
-MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), tvos(11.3))
+MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3))
 @interface  MPSImageReduceUnary : MPSUnaryImageKernel
 
 /*! @property   clipRectSource
@@ -52,7 +52,7 @@
  *  @class      MPSImageReduceRowMin
  *  @discussion The MPSImageReduceRowMin performs a reduction operation returning the mininmum value for each row of an image
  */
-MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), tvos(11.3))
+MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3))
 @interface  MPSImageReduceRowMin : MPSImageReduceUnary
 
 /*!
@@ -70,7 +70,7 @@
  *  @class      MPSImageReduceColumnMin
  *  @discussion The MPSImageReduceColumnMin performs a reduction operation returning the mininmum value for each column of an image
  */
-MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), tvos(11.3))
+MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3))
 @interface  MPSImageReduceColumnMin : MPSImageReduceUnary
 
 /*!
@@ -87,7 +87,7 @@
  *  @class      MPSImageReduceRowMax
  *  @discussion The MPSImageReduceRowMax performs a reduction operation returning the maximum value for each row of an image
  */
-MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), tvos(11.3))
+MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3))
 @interface  MPSImageReduceRowMax : MPSImageReduceUnary
 
 /*!
@@ -104,7 +104,7 @@
  *  @class      MPSImageReduceColumnMax
  *  @discussion The MPSImageReduceColumnMax performs a reduction operation returning the maximum value for each column of an image
  */
-MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), tvos(11.3))
+MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3))
 @interface  MPSImageReduceColumnMax : MPSImageReduceUnary
 
 /*!
@@ -121,7 +121,7 @@
  *  @class      MPSImageReduceRowMean
  *  @discussion The MPSImageReduceRowMean performs a reduction operation returning the mean value for each row of an image
  */
-MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), tvos(11.3))
+MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3))
 @interface  MPSImageReduceRowMean : MPSImageReduceUnary
 
 /*!
@@ -138,7 +138,7 @@
  *  @class      MPSImageReduceColumnMean
  *  @discussion The MPSImageReduceColumnMean performs a reduction operation returning the mean value for each column of an image
  */
-MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), tvos(11.3))
+MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3))
 @interface  MPSImageReduceColumnMean : MPSImageReduceUnary
 
 /*!
@@ -155,7 +155,7 @@
  *  @class      MPSImageReduceRowSum
  *  @discussion The MPSImageReduceRowSum performs a reduction operation returning the sum for each row of an image
  */
-MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), tvos(11.3))
+MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3))
 @interface  MPSImageReduceRowSum : MPSImageReduceUnary
 
 /*!
@@ -172,7 +172,7 @@
  *  @class      MPSImageReduceColumnSum
  *  @discussion The MPSImageReduceColumnSum performs a reduction operation returning the sum for each column of an image
  */
-MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), tvos(11.3))
+MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3))
 @interface  MPSImageReduceColumnSum : MPSImageReduceUnary
 
 /*!
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSImage.framework/Headers/MPSImageResampling.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSImage.framework/Headers/MPSImageResampling.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSImage.framework/Headers/MPSImageResampling.h	2018-10-16 01:39:15.000000000 -0400
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSImage.framework/Headers/MPSImageResampling.h	2019-06-01 16:49:33.000000000 -0400
@@ -26,7 +26,7 @@
  *                    Lanczos
  *
  */
-MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(11.0), tvos(11.0))
+MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(11.0), uikitformac(13.0), tvos(11.0))
 @interface  MPSImageScale : MPSUnaryImageKernel
 
 /*
@@ -36,8 +36,8 @@
 
 /*! @property   scaleTransform
  *  @abstract   An optional transform that describes how to scale and translate the source image
- *  @discussion If the scaleTransform is NULL, then the MPSImageLanczosScale filter will
- *              rescale the image so that the source image fits exactly into the destination
+ *  @discussion If the scaleTransform is NULL, then any image scaling factor such as MPSImageLanczosScale
+ *              will rescale the image so that the source image fits exactly into the destination
  *              texture.  If the transform is not NULL, then the transform is used for determining
  *              how to map the source image to the destination. Default: NULL
  *
@@ -80,7 +80,7 @@
  *              One would typically use non-zero translations to do tiling, or provide a resized
  *              view into a internal segment of an image.
  *
- *              Changing the Lanczos scale factor may trigger recalculation of signficant state internal
+ *              NOTE:  Changing the Lanczos scale factor may trigger recalculation of signficant state internal
  *              to the object when the filter is encoded to the command buffer. The scale factor is
  *              scaleTransform->scaleX,Y, or the ratio of source and destination image sizes if
  *              scaleTransform is NULL. Reuse a MPSImageLanczosScale object for frequently used scalings
@@ -101,7 +101,7 @@
  */
 -(nullable instancetype) initWithCoder:(NSCoder * __nonnull)aDecoder
                                 device:(nonnull id <MTLDevice>) device NS_DESIGNATED_INITIALIZER
-MPS_AVAILABLE_STARTING(macos(10.13), ios(11.0), tvos(11.0));
+MPS_AVAILABLE_STARTING(macos(10.13), ios(11.0), uikitformac(13.0), tvos(11.0));
 
 @end
 
@@ -119,7 +119,7 @@
  *              Because the resampling function has negative lobes, Lanczos can result 
  *              in ringing near sharp edges, making it less suitable for vector art.
  */
-MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(9.0), tvos(9.0))
+MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(9.0), uikitformac(13.0), tvos(9.0))
 @interface  MPSImageLanczosScale : MPSImageScale
 
 -(nonnull instancetype) initWithDevice: (nonnull id<MTLDevice>)device NS_DESIGNATED_INITIALIZER;
@@ -136,7 +136,7 @@
  */
 -(nullable instancetype) initWithCoder:(NSCoder * __nonnull)aDecoder
                                 device:(nonnull id <MTLDevice>) device NS_DESIGNATED_INITIALIZER
-                    MPS_AVAILABLE_STARTING(macos(10.13), ios(11.0), tvos(11.0));
+                    MPS_AVAILABLE_STARTING(macos(10.13), ios(11.0), uikitformac(13.0), tvos(11.0));
 
 @end
 
@@ -147,7 +147,7 @@
  *  @discussion The MPSImageBilinearScale filter can be used to resample an existing image
  *              using a bilinear filter. This is typically used to reduce the size of an image.
  */
-MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(11.0), tvos(11.0))
+MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(11.0), uikitformac(13.0), tvos(11.0))
 @interface  MPSImageBilinearScale : MPSImageScale
 
 -(nonnull instancetype) initWithDevice: (nonnull id<MTLDevice>)device NS_DESIGNATED_INITIALIZER;
@@ -164,7 +164,7 @@
  */
 -(nullable instancetype) initWithCoder:(NSCoder * __nonnull)aDecoder
                                 device:(nonnull id <MTLDevice>) device NS_DESIGNATED_INITIALIZER
-MPS_AVAILABLE_STARTING(macos(10.13), ios(11.0), tvos(11.0));
+MPS_AVAILABLE_STARTING(macos(10.13), ios(11.0), uikitformac(13.0), tvos(11.0));
 
 @end
 
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSImage.framework/Headers/MPSImageStatistics.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSImage.framework/Headers/MPSImageStatistics.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSImage.framework/Headers/MPSImageStatistics.h	2018-09-15 03:38:49.000000000 -0400
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSImage.framework/Headers/MPSImageStatistics.h	2019-06-01 16:44:14.000000000 -0400
@@ -21,7 +21,7 @@
  *                  - max value is written at pixel location (1, 0)
  *              
  */
-MPS_CLASS_AVAILABLE_STARTING(macos(10.13), ios(11.0), tvos(11.0))
+MPS_CLASS_AVAILABLE_STARTING(macos(10.13), ios(11.0), uikitformac(13.0), tvos(11.0))
 @interface  MPSImageStatisticsMinAndMax : MPSUnaryImageKernel
 
 /*! @property   clipRectSource
@@ -69,7 +69,7 @@
  *                  - variance value is written at pixel location (1, 0)
  *
  */
-MPS_CLASS_AVAILABLE_STARTING(macos(10.13), ios(11.0), tvos(11.0))
+MPS_CLASS_AVAILABLE_STARTING(macos(10.13), ios(11.0), uikitformac(13.0), tvos(11.0))
 @interface  MPSImageStatisticsMeanAndVariance : MPSUnaryImageKernel
 
 /*! @property   clipRectSource
@@ -114,7 +114,7 @@
  *  @discussion The MPSImageStatisticsMean computes the mean for a given region of an image.
  *
  */
-MPS_CLASS_AVAILABLE_STARTING(macos(10.13), ios(11.0), tvos(11.0))
+MPS_CLASS_AVAILABLE_STARTING(macos(10.13), ios(11.0), uikitformac(13.0), tvos(11.0))
 @interface  MPSImageStatisticsMean : MPSUnaryImageKernel
 
 /*! @property   clipRectSource
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSImage.framework/Headers/MPSImageThreshold.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSImage.framework/Headers/MPSImageThreshold.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSImage.framework/Headers/MPSImageThreshold.h	2018-10-16 01:39:15.000000000 -0400
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSImage.framework/Headers/MPSImageThreshold.h	2019-06-01 16:44:14.000000000 -0400
@@ -20,7 +20,7 @@
  *              The ThresholdBinary function is:
  *                  destinationPixelValue = sourcePixelValue > thresholdValue ? maximumValue : 0
  */
-MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(9.0), tvos(9.0))
+MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(9.0), uikitformac(13.0), tvos(9.0))
 @interface  MPSImageThresholdBinary : MPSUnaryImageKernel
 
 /*!
@@ -48,7 +48,7 @@
  */
 -(nullable instancetype) initWithCoder:(NSCoder * __nonnull)aDecoder
                                 device:(nonnull id <MTLDevice>) device NS_DESIGNATED_INITIALIZER
-                    MPS_AVAILABLE_STARTING(macos(10.13), ios(11.0), tvos(11.0));
+                    MPS_AVAILABLE_STARTING(macos(10.13), ios(11.0), uikitformac(13.0), tvos(11.0));
 
 /* You must use initWithDevice:thresholdValue:maximumValue:linearGrayColorTransform: instead */
 -(nonnull instancetype) initWithDevice:(nonnull id<MTLDevice>)device            NS_UNAVAILABLE;
@@ -80,7 +80,7 @@
  *              The ThresholdBinaryInverse function is:
  *                  destinationPixelValue = sourcePixelValue > thresholdValue ? 0 : maximumValue
  */
-MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(9.0), tvos(9.0))
+MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(9.0), uikitformac(13.0), tvos(9.0))
 @interface  MPSImageThresholdBinaryInverse : MPSUnaryImageKernel
 
 /*!
@@ -109,7 +109,7 @@
  */
 -(nullable instancetype) initWithCoder:(NSCoder * __nonnull)aDecoder
                                 device:(nonnull id <MTLDevice>) device NS_DESIGNATED_INITIALIZER
-                    MPS_AVAILABLE_STARTING(macos(10.13), ios(11.0), tvos(11.0));
+                    MPS_AVAILABLE_STARTING(macos(10.13), ios(11.0), uikitformac(13.0), tvos(11.0));
 
 /* You must use initWithDevice:thresholdValue:maximumValue:linearGrayColorTransform: instead */
 -(nonnull instancetype) initWithDevice:(nonnull id<MTLDevice>)device            NS_UNAVAILABLE;
@@ -140,7 +140,7 @@
  *              The ThresholdTruncate function is:
  *                  destinationPixelValue = sourcePixelValue > thresholdValue ? thresholdValue : sourcePixelValue
  */
-MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(9.0), tvos(9.0))
+MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(9.0), uikitformac(13.0), tvos(9.0))
 @interface  MPSImageThresholdTruncate : MPSUnaryImageKernel
 
 /*! 
@@ -166,7 +166,7 @@
  */
 -(nullable instancetype) initWithCoder:(NSCoder * __nonnull)aDecoder
                                 device:(nonnull id <MTLDevice>) device NS_DESIGNATED_INITIALIZER
-                    MPS_AVAILABLE_STARTING(macos(10.13), ios(11.0), tvos(11.0));
+                    MPS_AVAILABLE_STARTING(macos(10.13), ios(11.0), uikitformac(13.0), tvos(11.0));
 
 /* You must use initWithDevice:thresholdValue:linearGrayColorTransform: instead */
 -(nonnull instancetype) initWithDevice:(nonnull id<MTLDevice>)device            NS_UNAVAILABLE;
@@ -193,7 +193,7 @@
  *              The ThresholdToZero function is:
  *                  destinationPixelValue = sourcePixelValue > thresholdValue ? sourcePixelValue : 0
  */
-MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(9.0), tvos(9.0))
+MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(9.0), uikitformac(13.0), tvos(9.0))
 @interface  MPSImageThresholdToZero : MPSUnaryImageKernel
 
 /*!
@@ -222,7 +222,7 @@
  */
 -(nullable instancetype) initWithCoder:(NSCoder * __nonnull)aDecoder
                                 device:(nonnull id <MTLDevice>) device NS_DESIGNATED_INITIALIZER
-                        MPS_AVAILABLE_STARTING(macos(10.13), ios(11.0), tvos(11.0));
+                        MPS_AVAILABLE_STARTING(macos(10.13), ios(11.0), uikitformac(13.0), tvos(11.0));
 
 /*! @property thresholdValue
  *  @discussion The threshold value used to init the threshold filter
@@ -245,7 +245,7 @@
  *              The ThresholdToZeroINverse function is:
  *                  destinationPixelValue = sourcePixelValue > thresholdValue ? 0 : sourcePixelValue
  */
-MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(9.0), tvos(9.0))
+MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(9.0), uikitformac(13.0), tvos(9.0))
 @interface  MPSImageThresholdToZeroInverse : MPSUnaryImageKernel
 
 /*!
@@ -271,7 +271,7 @@
  */
 -(nullable instancetype) initWithCoder:(NSCoder * __nonnull)aDecoder
                                 device:(nonnull id <MTLDevice>) device NS_DESIGNATED_INITIALIZER
-                    MPS_AVAILABLE_STARTING(macos(10.13), ios(11.0), tvos(11.0));
+                    MPS_AVAILABLE_STARTING(macos(10.13), ios(11.0), uikitformac(13.0), tvos(11.0));
 
 /* You must use initWithDevice:thresholdValue:linearGrayColorTransform: instead */
 -(nonnull instancetype) initWithDevice:(nonnull id<MTLDevice>)device            NS_UNAVAILABLE;
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSImage.framework/Headers/MPSImageTranspose.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSImage.framework/Headers/MPSImageTranspose.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSImage.framework/Headers/MPSImageTranspose.h	2018-10-16 01:39:15.000000000 -0400
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSImage.framework/Headers/MPSImageTranspose.h	2019-06-02 01:41:24.000000000 -0400
@@ -17,7 +17,7 @@
  *
  *              This kernel accepts uint and int textures in addition to unorm and floating-point textures.
  */
-MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(9.0), tvos(9.0))
+MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(9.0), uikitformac(13.0), tvos(9.0))
 @interface  MPSImageTranspose : MPSUnaryImageKernel
 
 @end    /* MPSImageTranspose */
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSImage.framework/Headers/MPSImageTypes.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSImage.framework/Headers/MPSImageTypes.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSImage.framework/Headers/MPSImageTypes.h	2018-10-16 01:39:15.000000000 -0400
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSImage.framework/Headers/MPSImageTypes.h	2019-06-02 01:41:24.000000000 -0400
@@ -57,9 +57,9 @@
 typedef NS_ENUM( NSUInteger, MPSAlphaType )
 #endif
 {
-    MPSAlphaTypeNonPremultiplied   MPS_ENUM_AVAILABLE_STARTING(macos(10.13), ios(10.0), tvos(10.0)) MPS_SWIFT_NAME(nonPremultiplied)  = 0,
-    MPSAlphaTypeAlphaIsOne         MPS_ENUM_AVAILABLE_STARTING(macos(10.13), ios(10.0), tvos(10.0))  = 1,
-    MPSAlphaTypePremultiplied      MPS_ENUM_AVAILABLE_STARTING(macos(10.13), ios(10.0), tvos(10.0))  = 2
+    MPSAlphaTypeNonPremultiplied   MPS_ENUM_AVAILABLE_STARTING(macos(10.13), ios(10.0), uikitformac(13.0), tvos(10.0)) MPS_SWIFT_NAME(nonPremultiplied)  = 0,
+    MPSAlphaTypeAlphaIsOne         MPS_ENUM_AVAILABLE_STARTING(macos(10.13), ios(10.0), uikitformac(13.0), tvos(10.0))  = 1,
+    MPSAlphaTypePremultiplied      MPS_ENUM_AVAILABLE_STARTING(macos(10.13), ios(10.0), uikitformac(13.0), tvos(10.0))  = 2
 }
 #if defined(DOXYGEN)
     MPSAlphaType

```