#MetalPerformanceShadersGraph.framework

``` diff
diff -ruN /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShadersGraph.framework/Headers/MPSGraphDepthwiseConvolutionOps.h /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShadersGraph.framework/Headers/MPSGraphDepthwiseConvolutionOps.h
--- /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShadersGraph.framework/Headers/MPSGraphDepthwiseConvolutionOps.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShadersGraph.framework/Headers/MPSGraphDepthwiseConvolutionOps.h	2020-07-30 18:50:56.000000000 -0400
@@ -0,0 +1,84 @@
+//
+//  MPSGraphDepthwiseConvolutionOps.h
+//  MPSGraph
+//
+//  Copyright © 2020 Apple Inc. All rights reserved.
+//
+
+#ifndef MPSGraphDepthwiseConvolutionOps_h
+#define MPSGraphDepthwiseConvolutionOps_h
+
+#import <MetalPerformanceShadersGraph/MPSGraph.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+@interface MPSGraphDepthwiseConvolution2DOpDescriptor : NSObject<NSCopying>
+
+@property (readwrite, nonatomic) NSUInteger strideInX;          //!< Default = 1
+@property (readwrite, nonatomic) NSUInteger strideInY;          //!< Default = 1
+@property (readwrite, nonatomic) NSUInteger dilationRateInX;    //!< Default = 1
+@property (readwrite, nonatomic) NSUInteger dilationRateInY;    //!< Default = 1
+
+@property (readwrite, nonatomic) NSUInteger paddingLeft;        //!< Default = 0 - ignored if paddingStyle != explicit
+@property (readwrite, nonatomic) NSUInteger paddingRight;       //!< Default = 0 - ignored if paddingStyle != explicit
+@property (readwrite, nonatomic) NSUInteger paddingTop;         //!< Default = 0 - ignored if paddingStyle != explicit
+@property (readwrite, nonatomic) NSUInteger paddingBottom;      //!< Default = 0 - ignored if paddingStyle != explicit
+
+@property (readwrite, nonatomic) MPSGraphPaddingStyle paddingStyle; //!< Default = MPSGraphPaddingStyleExplicit
+@property (readwrite, nonatomic) MPSGraphTensorNamedDataLayout dataLayout;
+@property (readwrite, nonatomic) MPSGraphTensorNamedDataLayout weightsLayout; //!< NOTE: 'O' index is channel multiplier index
+
+
++(nullable instancetype) descriptorWithStrideInX:(NSUInteger) strideInX
+                                       strideInY:(NSUInteger) strideInY
+                                 dilationRateInX:(NSUInteger) dilationRateInX
+                                 dilationRateInY:(NSUInteger) dilationRateInY
+                                     paddingLeft:(NSUInteger) paddingLeft
+                                    paddingRight:(NSUInteger) paddingRight
+                                      paddingTop:(NSUInteger) paddingTop
+                                   paddingBottom:(NSUInteger) paddingBottom
+                                    paddingStyle:(MPSGraphPaddingStyle) paddingStyle
+                                      dataLayout:(MPSGraphTensorNamedDataLayout) dataLayout
+                                   weightsLayout:(MPSGraphTensorNamedDataLayout) weightsLayout;
+
++(nullable instancetype) descriptorWithDataLayout:(MPSGraphTensorNamedDataLayout) dataLayout
+                                    weightsLayout:(MPSGraphTensorNamedDataLayout) weightsLayout;
+
+
+-(void) setExplicitPaddingWithPaddingLeft:(NSUInteger) paddingLeft
+                             paddingRight:(NSUInteger) paddingRight
+                               paddingTop:(NSUInteger) paddingTop
+                            paddingBottom:(NSUInteger) paddingBottom;
+
+
+@end
+
+@interface MPSGraph(MPSGraphDepthwiseConvolutionOps)
+
+
+-(MPSGraphTensor *) depthwiseConvolution2DWithSourceTensor:(MPSGraphTensor *) source
+                                             weightsTensor:(MPSGraphTensor *) weights
+                                                descriptor:(MPSGraphDepthwiseConvolution2DOpDescriptor *) descriptor
+                                                      name:(NSString * _Nullable) name
+MPS_SWIFT_NAME( depthwiseConvolution2D(_:weights:descriptor:name:) );
+
+-(MPSGraphTensor *) depthwiseConvolution2DDataGradientWithIncomingGradientTensor:(MPSGraphTensor *) incomingGradient
+                                                                   weightsTensor:(MPSGraphTensor *) weights
+                                                                     outputShape:(MPSShape *) outputShape
+                                                                      descriptor:(MPSGraphDepthwiseConvolution2DOpDescriptor *) descriptor
+                                                                            name:(NSString * _Nullable) name
+MPS_SWIFT_NAME( depthwiseConvolution2DDataGradient(_:weights:outputShape:descriptor:name:) );
+
+-(MPSGraphTensor *) depthwiseConvolution2DWeightsGradientWithIncomingGradientTensor:(MPSGraphTensor *) incomingGradient
+                                                                       sourceTensor:(MPSGraphTensor *) source
+                                                                        outputShape:(MPSShape *) outputShape
+                                                                         descriptor:(MPSGraphDepthwiseConvolution2DOpDescriptor *) descriptor
+                                                                               name:(NSString * _Nullable) name
+MPS_SWIFT_NAME( depthwiseConvolution2DWeightsGradient(_:source:outputShape:descriptor:name:) );
+
+@end
+
+NS_ASSUME_NONNULL_END
+
+
+#endif /* MPSGraphDepthwiseConvolutionOps_h */
diff -ruN /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShadersGraph.framework/Headers/MPSGraphResizeOps.h /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShadersGraph.framework/Headers/MPSGraphResizeOps.h
--- /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShadersGraph.framework/Headers/MPSGraphResizeOps.h	2020-07-16 19:34:29.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShadersGraph.framework/Headers/MPSGraphResizeOps.h	2020-07-31 13:10:35.000000000 -0400
@@ -13,7 +13,7 @@
 
 typedef NS_ENUM(NSUInteger, MPSGraphResizeMode)
 {
-    MPSGraphResizeNearest        MPS_ENUM_AVAILABLE_STARTING(macos(11.0), ios(14.0), tvos(14.0)) MPS_SWIFT_NAME(explicit)  =  0L,
+    MPSGraphResizeNearest        MPS_ENUM_AVAILABLE_STARTING(macos(11.0), ios(14.0), tvos(14.0)) MPS_SWIFT_NAME(nearest)   =  0L,
     MPSGraphResizeBilinear       MPS_ENUM_AVAILABLE_STARTING(macos(11.0), ios(14.0), tvos(14.0))                           =  1L,
 };
 
@@ -63,6 +63,31 @@
                           layout:(MPSGraphTensorNamedDataLayout) layout
                             name:(NSString * _Nullable) name;
 
+
+/*!
+ *  @abstract   Create Resize gradient op and return the result tensor
+ *  @discussion Computes the gradient for the forward pass Resize op with identical parameters.
+ *              See discussion of resizeTensor for more in depth description of resize paramters.
+ *
+ *  @param      gradient             Incoming gradient tensor
+ *  @param      input                    Forward pass input tensor
+ *  @param      mode                      The resampling mode to use.
+ *  @param      centerResult    Controls if the result image is centered on the input image. When NO, the result will have the top left corner aligned
+ *  @param      alignCorners    When YES, the result image will have the same value as the input image in the corners
+ *  @param      layout                  Specifies what layout the provided tensor is in. The returned tensor will follow the same layout.
+ *                            Valid layouts are NHWC, NCHW, HWC, CHW, and HW.
+ *  @param      name                      The name for the operation
+ *
+ *  @return     A valid MPSGraphTensor object
+ */
+-(MPSGraphTensor *) resizeWithGradientTensor:(MPSGraphTensor *) gradient
+                                       input:(MPSGraphTensor *) input
+                                        mode:(MPSGraphResizeMode) mode
+                                centerResult:(BOOL) centerResult
+                                alignCorners:(BOOL) alignCorners
+                                      layout:(MPSGraphTensorNamedDataLayout) layout
+                                        name:(NSString * _Nullable) name;
+
 @end
 
 NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShadersGraph.framework/Headers/MPSGraphTensorData.h /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShadersGraph.framework/Headers/MPSGraphTensorData.h
--- /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShadersGraph.framework/Headers/MPSGraphTensorData.h	2020-07-17 21:40:20.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShadersGraph.framework/Headers/MPSGraphTensorData.h	2020-07-31 13:12:33.000000000 -0400
@@ -62,22 +62,49 @@
                          dataType:(MPSDataType) dataType
 MPS_SWIFT_NAME( init(_:shape:dataType:) );
 
-/*! @abstract   Initialize an MPSGraphTensorData with an MPSMatriix
+/*! @abstract   Initialize an MPSGraphTensorData with an MPSMatrix
  *              The device of the MPSMatrix will be used to get the MPSDevice for this MPSGraphTensorData.
  *  @param      matrix  MPSMatrix to be used within the MPSGraphTensorData
  *  @return     A valid MPSGraphTensorData, or nil if allocation failure.
+ *  @note       If matrix.matrices == 1, then a rank 2 tensor is returned, otherwise rank 3.
  */
 -(instancetype) initWithMPSMatrix:(MPSMatrix *) matrix
 MPS_SWIFT_NAME( init(_:) );
 
+/*! @abstract   Initialize an MPSGraphTensorData with an MPSMatrix enforcing rank of the result.
+ *              The device of the MPSMatrix will be used to get the MPSDevice for this MPSGraphTensorData.
+ *  @param      matrix  MPSMatrix to be used within the MPSGraphTensorData
+ *  @param      rank  The rank of the resulting TensorData tensor. NOTE: must be within { 1, ... ,16 }.
+ *  @return     A valid MPSGraphTensorData of given rank, or nil if allocation failure.
+ */
+-(instancetype) initWithMPSMatrix:(MPSMatrix *) matrix
+                             rank:(NSUInteger) rank
+MPS_SWIFT_NAME( init(_:rank:) );
+
+
+
 /*! @abstract   Initialize an MPSGraphTensorData with an MPSVector
  *              The device of the MPSVector will be used to get the MPSDevice for this MPSGraphTensorData.
  *  @param      vector  MPSVector to be used within the MPSGraphTensorData
  *  @return     A valid MPSGraphTensorData, or nil if allocation failure.
+ *  @note       If vector.vectors == 1, then a rank 1 tensor is returned, otherwise rank 2.
  */
 -(instancetype) initWithMPSVector:(MPSVector *) vector
 MPS_SWIFT_NAME( init(_:) );
 
+/*! @abstract   Initialize an MPSGraphTensorData with an MPSVector  enforcing rank of the result.
+ *              The device of the MPSVector will be used to get the MPSDevice for this MPSGraphTensorData.
+ *  @param      vector  MPSVector to be used within the MPSGraphTensorData
+ *  @param      rank  The rank of the resulting TensorData tensor. NOTE: must be within { 1, ... ,16 }.
+ *  @return     A valid MPSGraphTensorData, or nil if allocation failure.
+ *  @note       If vector.vectors == 1, then a rank 1 tensor is returned, otherwise rank 2.
+ */
+-(instancetype) initWithMPSVector:(MPSVector *) vector
+                             rank:(NSUInteger) rank
+MPS_SWIFT_NAME( init(_:rank:) );
+
+
+
 /*! @abstract   Initialize an MPSGraphTensorData with an MPSNDArray
  *              The device of the MPSNDArray will be used to get the MPSDevice for this MPSGraphTensorData.
  *  @param      ndarray  MPSNDArray to be used within the MPSGraphTensorData
diff -ruN /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShadersGraph.framework/Headers/MetalPerformanceShadersGraph.h /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShadersGraph.framework/Headers/MetalPerformanceShadersGraph.h
--- /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShadersGraph.framework/Headers/MetalPerformanceShadersGraph.h	2020-07-16 19:31:38.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShadersGraph.framework/Headers/MetalPerformanceShadersGraph.h	2020-07-30 18:50:56.000000000 -0400
@@ -13,6 +13,7 @@
 #import <MetalPerformanceShadersGraph/MPSGraphArithmeticOps.h>
 #import <MetalPerformanceShadersGraph/MPSGraphConvolutionOps.h>
 #import <MetalPerformanceShadersGraph/MPSGraphConvolutionTransposeOps.h>
+#import <MetalPerformanceShadersGraph/MPSGraphDepthwiseConvolutionOps.h>
 #import <MetalPerformanceShadersGraph/MPSGraphGatherNDOps.h>
 #import <MetalPerformanceShadersGraph/MPSGraphGatherOps.h>
 #import <MetalPerformanceShadersGraph/MPSGraphLossOps.h>

```