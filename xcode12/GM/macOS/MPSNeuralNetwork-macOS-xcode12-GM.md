#MPSNeuralNetwork.framework

``` diff
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSCNNBatchNormalization.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSCNNBatchNormalization.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSCNNBatchNormalization.h	2020-08-21 13:06:10.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSCNNBatchNormalization.h	2020-08-10 13:39:59.000000000 -0400
@@ -2,7 +2,7 @@
 //  MPSCNNBatchNormalization.h
 //  MPS
 //
-//  Created on 10/23/17.
+//  Created by Justin Voo on 10/23/17.
 //  Copyright © 2017 Apple. All rights reserved.
 //
 
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSCNNConvolution.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSCNNConvolution.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSCNNConvolution.h	2020-08-21 13:03:56.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSCNNConvolution.h	2020-08-10 13:39:59.000000000 -0400
@@ -2,7 +2,7 @@
 //  MPSCNNConvolution.h
 //  MPS
 //
-//  Created on 8/21/16.
+//  Created by Ian Ollmann on 8/21/16.
 //  Copyright © 2016 Apple. All rights reserved.
 //
 
@@ -832,21 +832,6 @@
     -(MPSCNNConvolutionWeightsLayout) weightsLayout
                                   MPS_AVAILABLE_STARTING(macos(10.15), ios(13.0), macCatalyst(13.0), tvos(13.0));
 
-    /*! @abstract   Alerts MPS what weight precision to use in the CNNConvolution kernel
-     *  @discussion If precision of weights returned by dataType does not match precision returned by
-     *              kernelWeightsDataType, weights are converted to precision specified by kernelWeightsDataType
-     *              before being passed to kernel.
-     *              For MPSCNNConvolution, dataType precisions of MPSDataTypeUInt8 or MPSDataTypeFloat16
-     *              must return a kernelWeightsDataType of MPSDataTypeFloat16. dataType precisions of
-     *              MPSDataTypeFloat32 may return kernelWeightsDataType of MPSDataTypeFloat16 or
-     *              MPSDataTypeFloat32. When kernelWeightsDataType returns MPSDataTypeFloat32 the
-     *              accumulatorPrecisionOption on the CNNConvolution object must be set to
-     *              MPSNNConvolutionAccumulatorPrecisionOptionFloat.
-     *              When kernelWeightsDataType is unimplemented the kernel will use float16 precision.
-     *              MPSCNNBinaryConvolution assumes weights to be of type MPSDataTypeUInt32 always,
-     *              and the kernelWeightsDataType is unused.
-     */
-    -(MPSDataType)  kernelWeightsDataType MPS_AVAILABLE_STARTING(macos(11.0), ios(14.0), macCatalyst(14.0), tvos(14.0));
 @end
     
 #pragma mark -
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSCNNDropout.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSCNNDropout.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSCNNDropout.h	2020-08-21 13:06:09.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSCNNDropout.h	2020-08-10 13:39:58.000000000 -0400
@@ -2,7 +2,7 @@
 //  MPSCNNDropout.h
 //  MPS
 //
-//  Created on 9/7/17.
+//  Created by Anna Tikhonova on 9/7/17.
 //  Copyright © 2017 Apple. All rights reserved.
 //
 
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSCNNKernel.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSCNNKernel.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSCNNKernel.h	2020-08-21 13:03:55.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSCNNKernel.h	2020-08-10 13:39:59.000000000 -0400
@@ -2,7 +2,7 @@
 //  MPSCNNKernel.h
 //  MPS
 //
-//  Created on 8/21/16.
+//  Created by Ian Ollmann on 8/21/16.
 //  Copyright © 2016 Apple. All rights reserved.
 //
 
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSCNNLoss.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSCNNLoss.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSCNNLoss.h	2020-08-21 12:56:30.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSCNNLoss.h	2020-08-10 13:39:59.000000000 -0400
@@ -2,7 +2,7 @@
 //  MPSCNNLoss.h
 //  MPS
 //
-//  Created on 10/6/17.
+//  Created by Anna Tikhonova on 10/6/17.
 //  Copyright © 2017 Apple. All rights reserved.
 //
 
@@ -233,22 +233,6 @@
  */
 @property (readwrite, nonatomic) MPSCNNReductionType reductionType;
 
-/*! @property   reduceAcrossBatch
- *  @abstract   If set to YES then the reduction operation is applied also across the batch-index dimension,
- *              ie. the loss value is summed over images in the batch and the result of the reduction is written
- *              on the first loss image in the batch while the other loss images will be set to zero.
- *              If set to NO, then no reductions are performed across the batch dimension and each image in the batch
- *              will contain the loss value associated with that one particular image.
- *              NOTE: If reductionType == MPSCNNReductionTypeNone, then this flag has no effect on results,
- *              that is no reductions are done in this case.
- *              NOTE: If reduceAcrossBatch is set to YES and reductionType == MPSCNNReductionTypeMean then
- *              the final forward loss value is computed by first summing over the components and then by
- *              dividing the result with: number of feature channels * width * height * number of images in the batch.
- *              The default value is NO.
- */
-@property (readwrite, nonatomic) BOOL reduceAcrossBatch MPS_AVAILABLE_STARTING(macos(11.0), ios(14.0), macCatalyst(14.0), tvos(14.0));
-
-
 /*! @property   weight
  *  @abstract   The scale factor to apply to each element of a result.
  *  @discussion Each element of a result is multiplied by the weight value.
@@ -529,7 +513,6 @@
 @property (readonly, nonatomic) NSUInteger numberOfClasses;
 @property (readonly, nonatomic) float epsilon;
 @property (readonly, nonatomic) float delta;
-@property (readonly, nonatomic) BOOL reduceAcrossBatch MPS_AVAILABLE_STARTING(macos(11.0), ios(14.0), macCatalyst(14.0), tvos(14.0));
 
 /*
  * You must use initWithDevice:lossDescriptor instead.
@@ -667,22 +650,6 @@
  */
 @property (readwrite, nonatomic) MPSCNNReductionType reductionType;
 
-/*! @property   reduceAcrossBatch
- *  @abstract   If set to YES then the reduction operation is applied also across the batch-index dimension,
- *              ie. the loss value is summed over images in the batch and the result of the reduction is written
- *              on the first loss image in the batch while the other loss images will be set to zero.
- *              If set to NO, then no reductions are performed across the batch dimension and each image in the batch
- *              will contain the loss value associated with that one particular image.
- *              NOTE: If reductionType == MPSCNNReductionTypeNone, then this flag has no effect on results,
- *              that is no reductions are done in this case.
- *              NOTE: If reduceAcrossBatch is set to YES and reductionType == MPSCNNReductionTypeMean then
- *              the final forward loss value is computed by first summing over the components and then by
- *              dividing the result with: number of feature channels * width * height * number of images in the batch.
- *              The default value is NO.
- */
-@property (readwrite, nonatomic) BOOL reduceAcrossBatch MPS_AVAILABLE_STARTING(macos(11.0), ios(14.0), macCatalyst(14.0), tvos(14.0));
-
-
 /*! @property   rescore
  *  @abstract   Rescore pertains to multiplying the confidence groundTruth with IOU (intersection over union)
  *              of predicted bounding box and the groundTruth boundingBox. Default is YES
@@ -815,8 +782,6 @@
 @property (readonly, nonatomic) MPSCNNReductionType reductionType;
 @property (readonly, nonatomic) NSUInteger numberOfAnchorBoxes;
 @property (readonly, nonatomic, nonnull, retain) NSData *anchorBoxes;
-@property (readonly, nonatomic) BOOL reduceAcrossBatch MPS_AVAILABLE_STARTING(macos(11.0), ios(14.0), macCatalyst(14.0), tvos(14.0));
-
 
 /*
  * You must use initWithDevice:lossDescriptor instead.
@@ -904,8 +869,6 @@
  */
 @property (readonly, nonatomic) MPSCNNLossType lossType;
 @property (readonly, nonatomic) MPSCNNReductionType reductionType;
-@property (readonly, nonatomic) BOOL reduceAcrossBatch MPS_AVAILABLE_STARTING(macos(11.0), ios(14.0), macCatalyst(14.0), tvos(14.0));
-
 @property (readonly, nonatomic) NSUInteger numberOfClasses;
 
 // Dynamically adjustable parameters
@@ -995,7 +958,6 @@
  */
 @property (readonly, nonatomic) MPSCNNLossType lossType;
 @property (readonly, nonatomic) MPSCNNReductionType reductionType;
-@property (readonly, nonatomic) BOOL reduceAcrossBatch MPS_AVAILABLE_STARTING(macos(11.0), ios(14.0), macCatalyst(14.0), tvos(14.0));
 @property (readonly, nonatomic) NSUInteger numberOfClasses;
 
 @property (readwrite, nonatomic) float weight;
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSCNNMath.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSCNNMath.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSCNNMath.h	2020-08-21 13:06:10.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSCNNMath.h	2020-08-10 13:39:59.000000000 -0400
@@ -2,7 +2,7 @@
 //  MPSCNNMath.h
 //  MPS
 //
-//  Created on 11/17/17.
+//  Created by Anna Tikhonova on 11/17/17.
 //  Copyright © 2017 Apple. All rights reserved.
 //
 
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSCNNNeuron.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSCNNNeuron.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSCNNNeuron.h	2020-08-21 12:56:30.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSCNNNeuron.h	2020-08-10 13:39:59.000000000 -0400
@@ -2,7 +2,7 @@
 //  MPSCNNNeuron.h
 //  MPS
 //
-//  Created on 10/27/17.
+//  Created by Anna Tikhonova on 10/27/17.
 //  Copyright © 2017 Apple. All rights reserved.
 //
 
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSCNNNeuronType.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSCNNNeuronType.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSCNNNeuronType.h	2020-08-13 13:17:04.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSCNNNeuronType.h	2020-08-10 13:39:59.000000000 -0400
@@ -2,7 +2,7 @@
 //  MPSCNNNeuronType.h
 //  MPS
 //
-//  Created on 12/1/16.
+//  Created by iano on 12/1/16.
 //  Copyright © 2016 Apple. All rights reserved.
 //
 
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSCNNNormalization.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSCNNNormalization.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSCNNNormalization.h	2020-08-21 12:56:29.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSCNNNormalization.h	2020-08-10 13:39:58.000000000 -0400
@@ -2,7 +2,7 @@
 //  MPSCNNNormalization.h
 //  MPS
 //
-//  Created on 8/21/16.
+//  Created by Ian Ollmann on 8/21/16.
 //  Copyright © 2016 Apple. All rights reserved.
 //
 
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSCNNNormalizationWeights.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSCNNNormalizationWeights.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSCNNNormalizationWeights.h	2020-08-13 13:17:04.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSCNNNormalizationWeights.h	2020-08-10 13:39:58.000000000 -0400
@@ -2,7 +2,7 @@
 //  MPSCNNNormalizationWeights.h
 //  MPSNeuralNetwork
 //
-//  Created on 2/4/18.
+//  Created by Justin Voo on 2/4/18.
 //  Copyright © 2018 Apple. All rights reserved.
 //
 
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSCNNPooling.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSCNNPooling.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSCNNPooling.h	2020-08-21 13:03:55.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSCNNPooling.h	2020-08-10 13:39:58.000000000 -0400
@@ -2,7 +2,7 @@
 //  MPSCNNPooling.h
 //  MPS
 //
-//  Created on 8/21/16.
+//  Created by Ian Ollmann on 8/21/16.
 //  Copyright © 2016 Apple. All rights reserved.
 //
 
@@ -236,7 +236,7 @@
  *  @discussion Specifies the average pooling filter.  For each pixel, returns the mean value of pixels
  *              in the kernelWidth x kernelHeight filter region.
  *              When @ref edgeMode is @ref MPSImageEdgeModeClamp the filtering window is shrunk to remain
- *              within the source image borders. What this means is that close to image borders the filtering window
+ #              within the source image borders. What this means is that close to image borders the filtering window
  *              will be smaller in order to fit inside the source image and less values will be used to compute the
  *              average. In case the filtering window is entirely outside the source image border the
  *              outputted value will be zero.
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSCNNSoftMax.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSCNNSoftMax.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSCNNSoftMax.h	2020-08-21 13:03:56.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSCNNSoftMax.h	2020-08-10 13:39:59.000000000 -0400
@@ -2,7 +2,7 @@
 //  MPSCNNSoftMax.h
 //  MPS
 //
-//  Created on 8/21/16.
+//  Created by Ian Ollmann on 8/21/16.
 //  Copyright © 2016 Apple. All rights reserved.
 //
 
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSCNNTypes.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSCNNTypes.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSCNNTypes.h	2020-08-13 13:17:04.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSCNNTypes.h	2020-08-10 13:39:58.000000000 -0400
@@ -2,7 +2,7 @@
 //  MPSCNNTypes.h
 //  MPS
 //
-//  Created on 10/20/17.
+//  Created by Anna Tikhonova on 10/20/17.
 //  Copyright © 2017 Apple. All rights reserved.
 //
 
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSCNNUpsampling.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSCNNUpsampling.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSCNNUpsampling.h	2020-08-13 13:17:04.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSCNNUpsampling.h	2020-08-10 13:39:59.000000000 -0400
@@ -2,7 +2,7 @@
 //  MPSCNNUpsampling.h
 //  MPS
 //
-//  Created on 9/1/16.
+//  Created by Anna Tikhonova on 9/1/16.
 //  Copyright © 2016 Apple. All rights reserved.
 //
 
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSMatrixFullyConnected.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSMatrixFullyConnected.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSMatrixFullyConnected.h	2020-08-21 13:06:09.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSMatrixFullyConnected.h	2020-08-10 13:39:58.000000000 -0400
@@ -2,7 +2,7 @@
 //  MPSMatrixFullyConnected.h
 //  MPS
 //
-//  Created on 8/30/17.
+//  Created by Justin Voo on 8/30/17.
 //  Copyright © 2017 Apple. All rights reserved.
 //
 
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSNNGradientState.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSNNGradientState.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSNNGradientState.h	2020-08-13 13:17:04.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSNNGradientState.h	2020-08-10 13:39:58.000000000 -0400
@@ -2,7 +2,7 @@
 //  MPSNNGradientState.h
 //  MPSNeuralNetwork
 //
-//  Created on 11/9/17.
+//  Created by Ian Ollmann on 11/9/17.
 //  Copyright © 2017 Apple. All rights reserved.
 //
 
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSNNGraph.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSNNGraph.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSNNGraph.h	2020-08-21 12:59:42.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSNNGraph.h	2020-08-10 13:39:59.000000000 -0400
@@ -2,7 +2,7 @@
 //  MPSNNGraph.h
 //  MPS
 //
-//  Created on 10/17/16.
+//  Created by Ian Ollmann on 10/17/16.
 //  Copyright © 2016 Apple. All rights reserved.
 //
 
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSNNGraphNodes.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSNNGraphNodes.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSNNGraphNodes.h	2020-08-21 13:06:10.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSNNGraphNodes.h	2020-08-10 13:39:59.000000000 -0400
@@ -2,7 +2,7 @@
  *  @header MPSNNGraphNodes.h
  *  @framework MetalPerformanceShaders
  *
- *  Created on 10/19/16.
+ *  Created by Ian Ollmann on 10/19/16.
  *  @copyright Copyright © 2016 Apple. All rights reserved.
  *
  *  @discussion This header describes building blocks to prepare a graph
@@ -3016,7 +3016,6 @@
 @property (readonly, nonatomic) MPSCNNLossType lossType;
 @property (readonly, nonatomic) MPSCNNReductionType reductionType;
 @property (readonly, nonatomic) NSUInteger numberOfClasses;
-@property (readonly, nonatomic) BOOL reduceAcrossBatch MPS_AVAILABLE_STARTING(macos(11.0), ios(14.0), macCatalyst(14.0), tvos(14.0));
 
 @property (readonly, nonatomic) float weight;
 @property (readonly, nonatomic) float labelSmoothing;
@@ -3082,7 +3081,6 @@
 @property (readonly, nonatomic) MPSCNNLossType lossType;
 @property (readonly, nonatomic) MPSCNNReductionType reductionType;
 @property (readonly, nonatomic) NSUInteger numberOfClasses;
-@property (readonly, nonatomic) BOOL reduceAcrossBatch MPS_AVAILABLE_STARTING(macos(11.0), ios(14.0), macCatalyst(14.0), tvos(14.0));
 
 @property (readonly, nonatomic) float weight;
 @property (readonly, nonatomic) float labelSmoothing;
@@ -3187,4 +3185,7 @@
 
 @end
 
+
+
+
 #endif /* MPSNNGraphNodes_h */
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSNNGridSample.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSNNGridSample.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSNNGridSample.h	2020-08-13 13:17:04.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSNNGridSample.h	2020-08-10 13:39:58.000000000 -0400
@@ -2,7 +2,7 @@
 //  MPSNNGridSample.h
 //  MPSNeuralNetwork
 //
-//  Created on 12/03/18.
+//  Created by Aaftab Munshi on 12/03/18.
 //  Copyright © 2018 Apple. All rights reserved.
 //
 
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSNNOptimizers.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSNNOptimizers.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSNNOptimizers.h	2020-08-21 13:03:55.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSNNOptimizers.h	2020-08-10 13:39:58.000000000 -0400
@@ -2,7 +2,7 @@
 //  MPSNNOptimizers.h
 //  MPSNeuralNetwork
 //
-//  Created on 2/15/18.
+//  Created by Dhruv Saksena on 2/15/18.
 //  Copyright © 2018 Apple. All rights reserved.
 //
 
@@ -264,11 +264,11 @@
  *  @discussion The MPSNNOptimizerStochasticGradientDescent performs a gradient descent with an optional momentum Update
  *              RMSProp is also known as root mean square propagation.
  *
- *              useNesterov == NO:
+ *              useNestrov == NO:
  *                  m[t]     = momentumScale * m[t-1] + learningRate * g
  *                  variable = variable - m[t]
  *
- *              useNesterov == YES:
+ *              useNestrov == YES:
  *                  m[t]     = momentumScale * m[t-1] + g
  *                  variable = variable - (learningRate * (g + m[t] * momentumScale))
  *
@@ -289,13 +289,11 @@
  */
 @property (readonly, nonatomic) float momentumScale;
 
-/*! @property   useNesterovMomentum
- *  @abstract   Nesterov momentum is considered an improvement on the usual momentum update
+/*! @property   useNestrovMomentum
+ *  @abstract   Nestrov momentum is considered an improvement on the usual momentum update
  *  @discussion Default value is NO
- *  @note       Maps to old useNestrovMomentum property
  *
  */
-@property (readonly, nonatomic) BOOL useNesterovMomentum MPS_AVAILABLE_STARTING(macos(11.0), ios(14.0), macCatalyst(14.0), tvos(14.0));
 @property (readonly, nonatomic) BOOL useNestrovMomentum;
 
 /*
@@ -320,7 +318,7 @@
  *
  *  @param      device                     The device on which the kernel will execute.
  *  @param      momentumScale              The momentumScale to update momentum for values array
- *  @param      useNesterovMomentum         Use the Nesterov style momentum update
+ *  @param      useNestrovMomentum         Use the Nestrov style momentum update
  *  @param      optimizerDescriptor        The optimizerDescriptor which will have a bunch of properties to be applied
  *
  *
@@ -328,12 +326,6 @@
  */
 -(nonnull instancetype) initWithDevice: (nonnull id <MTLDevice>) device
                          momentumScale: (float) momentumScale
-                    useNesterovMomentum: (BOOL) useNesterovMomentum
-                   optimizerDescriptor: (nonnull MPSNNOptimizerDescriptor *) optimizerDescriptor
-MPS_AVAILABLE_STARTING(macos(11.0), ios(14.0), macCatalyst(14.0), tvos(14.0));
-
--(nonnull instancetype) initWithDevice: (nonnull id <MTLDevice>) device
-                         momentumScale: (float) momentumScale
                     useNestrovMomentum: (BOOL) useNestrovMomentum
                    optimizerDescriptor: (nonnull MPSNNOptimizerDescriptor *) optimizerDescriptor;
 
@@ -352,11 +344,11 @@
  *  @discussion The following operations would be applied
  *
  *
- *              useNesterov == NO:
+ *              useNestrov == NO:
  *                  m[t]     = momentumScale * m[t-1] + learningRate * g
  *                  variable = variable - m[t]
  *
- *              useNesterov == YES:
+ *              useNestrov == YES:
  *                  m[t]     = momentumScale * m[t-1] + g
  *                  variable = variable - (learningRate * (g + m[t] * momentumScale))
  *
@@ -401,11 +393,11 @@
  *  @discussion The following operations would be applied
  *
  *
- *              useNesterov == NO:
+ *              useNestrov == NO:
  *                  m[t]     = momentumScale * m[t-1] + learningRate * g
  *                  variable = variable - m[t]
  *
- *              useNesterov == YES:
+ *              useNestrov == YES:
  *                  m[t]     = momentumScale * m[t-1] + g
  *                  variable = variable - (learningRate * (g + m[t] * momentumScale))
  *
@@ -440,11 +432,11 @@
  *  @discussion The following operations would be applied
  *
  *
- *              useNesterov == NO:
+ *              useNestrov == NO:
  *                  m[t]     = momentumScale * m[t-1] + learningRate * g
  *                  variable = variable - m[t]
  *
- *              useNesterov == YES:
+ *              useNestrov == YES:
  *                  m[t]     = momentumScale * m[t-1] + g
  *                  variable = variable - (learningRate * (g + m[t] * momentumScale))
  *
@@ -479,11 +471,11 @@
  *  @discussion The following operations would be applied
  *
  *
- *              useNesterov == NO:
+ *              useNestrov == NO:
  *                  m[t]     = momentumScale * m[t-1] + learningRate * g
  *                  variable = variable - m[t]
  *
- *              useNesterov == YES:
+ *              useNestrov == YES:
  *                  m[t]     = momentumScale * m[t-1] + g
  *                  variable = variable - (learningRate * (g + m[t] * momentumScale))
  *
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSNNReduce.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSNNReduce.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSNNReduce.h	2020-08-13 13:17:04.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSNNReduce.h	2020-08-10 13:39:59.000000000 -0400
@@ -2,7 +2,7 @@
 //  MPSNNReduce.h
 //  MPSNeuralNetwork
 //
-//  Created on 10/31/17.
+//  Created by Dhruv Saksena on 10/31/17.
 //  Copyright © 2017 Apple. All rights reserved.
 //
 
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSNNReshape.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSNNReshape.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSNNReshape.h	2020-08-21 13:06:10.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSNNReshape.h	2020-08-10 13:39:59.000000000 -0400
@@ -2,7 +2,7 @@
 //  MPSNNReshape.h
 //  MPSNeuralNetwork
 //
-//  Created on 12/11/17.
+//  Created by Aaftab Munshi on 12/11/17.
 //  Copyright © 2017 Apple. All rights reserved.
 //
 
@@ -37,79 +37,6 @@
 -(nullable instancetype) initWithCoder:(NSCoder * __nonnull)aDecoder
                                 device:(__nonnull id<MTLDevice>)device    NS_DESIGNATED_INITIALIZER;
 
-/*!
- *  @abstract   Encode a reshape to a command buffer for a given shape.
- *  @param  commandBuffer                       The command buffer on which to encode the reshape operation.
- *  @param  sourceImage                             The input image to be reshaped.
- *  @param  reshapedWidth                           The width of the resulting reshaped image.
- *  @param  reshapedHeight                          The height of the resulting reshaped image.
- *  @param  reshapedFeatureChannels     The number of feature channels in the resulting reshaped image.
- */
--(MPSImage * __nonnull) encodeToCommandBuffer: (nonnull id <MTLCommandBuffer>) commandBuffer
-                                  sourceImage: (MPSImage *  __nonnull) sourceImage
-                                reshapedWidth: (NSUInteger) reshapedWidth
-                               reshapedHeight: (NSUInteger) reshapedHeight
-                      reshapedFeatureChannels: (NSUInteger) reshapedFeatureChannels
-                                MPS_AVAILABLE_STARTING( macos(11.0), ios(14.0), macCatalyst(14.0), tvos(14.0))
-                                MPS_SWIFT_NAME( encode(commandBuffer:sourceImage:reshapedWidth:reshapedHeight:reshapedFeatureChannels:));
-
-/*!
- *  @abstract   Encode a reshape to a command buffer for a given shape.
- *  @param  commandBuffer                       The command buffer on which to encode the reshape operation.
- *  @param  outState                                A state to be created and autoreleased which will hold information about this execution
- *                                  to be provided to a subsequent gradient pass.
- *  @param  isTemporary                      YES if the state is to be created as a temporary state, NO otherwise.
- *  @param  sourceImage                             The input image to be reshaped.
- *  @param  reshapedWidth                           The width of the resulting reshaped image.
- *  @param  reshapedHeight                          The height of the resulting reshaped image.
- *  @param  reshapedFeatureChannels     The number of feature channels in the resulting reshaped image.
- */
--(MPSImage * __nonnull) encodeToCommandBuffer: (nonnull id <MTLCommandBuffer>) commandBuffer
-                                  sourceImage: (MPSImage *  __nonnull) sourceImage
-                             destinationState: (__autoreleasing MPSState * __nullable * __nonnull) outState
-                  destinationStateIsTemporary: (BOOL) isTemporary
-                                reshapedWidth: (NSUInteger) reshapedWidth
-                               reshapedHeight: (NSUInteger) reshapedHeight
-                      reshapedFeatureChannels: (NSUInteger) reshapedFeatureChannels
-                  MPS_AVAILABLE_STARTING( macos(11.0), ios(14.0), macCatalyst(14.0), tvos(14.0))
-                  MPS_SWIFT_NAME( encode(commandBuffer:sourceImage:destinationState:destinationStateIsTemporary:reshapedWidth:reshapedHeight:reshapedFeatureChannels:));
-
-/*!
- *  @abstract   Encode a reshape to a command buffer for a given shape.
- *  @param  commandBuffer                       The command buffer on which to encode the reshape operation.
- *  @param  sourceImages                             The image batch containing images to be reshaped.
- *  @param  reshapedWidth                           The width of the resulting reshaped images.
- *  @param  reshapedHeight                          The height of the resulting reshaped images.
- *  @param  reshapedFeatureChannels     The number of feature channels in each of the resulting reshaped images.
- */
--(MPSImageBatch * __nonnull) encodeBatchToCommandBuffer: (nonnull id <MTLCommandBuffer>) commandBuffer
-                                           sourceImages: (MPSImageBatch *  __nonnull) sourceImages
-                                          reshapedWidth: (NSUInteger) reshapedWidth
-                                         reshapedHeight: (NSUInteger) reshapedHeight
-                                reshapedFeatureChannels: (NSUInteger) reshapedFeatureChannels
-                                           MPS_AVAILABLE_STARTING( macos(11.0), ios(14.0), macCatalyst(14.0), tvos(14.0))
-                                           MPS_SWIFT_NAME( encodeBatch(commandBuffer:sourceImages:reshapedWidth:reshapedHeight:reshapedFeatureChannels:));
-/*!
- *  @abstract   Encode a reshape to a command buffer for a given shape.
- *  @param  commandBuffer                       The command buffer on which to encode the reshape operation.
- *  @param  outStates                               A batch of states to be created and autoreleased which will hold information about this execution
- *                                  to be provided to a subsequent gradient pass.
- *  @param  isTemporary                      YES if the states are to be created as temporary states, NO otherwise.
- *  @param  sourceImages                             The batch of input images to be reshaped.
- *  @param  reshapedWidth                           The width of the resulting reshaped images.
- *  @param  reshapedHeight                          The height of the resulting reshaped images.
- *  @param  reshapedFeatureChannels     The number of feature channels in each of the resulting reshaped images.
- */
--(MPSImageBatch * __nonnull) encodeBatchToCommandBuffer: (nonnull id <MTLCommandBuffer>) commandBuffer
-                                           sourceImages: (MPSImageBatch *  __nonnull) sourceImages
-                                      destinationStates: (__autoreleasing MPSStateBatch * __nullable * __nonnull) outStates
-                            destinationStateIsTemporary: (BOOL) isTemporary
-                                          reshapedWidth: (NSUInteger) reshapedWidth
-                                         reshapedHeight: (NSUInteger) reshapedHeight
-                                reshapedFeatureChannels: (NSUInteger) reshapedFeatureChannels
-                            MPS_AVAILABLE_STARTING( macos(11.0), ios(14.0), macCatalyst(14.0), tvos(14.0))
-                            MPS_SWIFT_NAME( encodeBatch(commandBuffer:sourceImages:destinationStates:destinationStateIsTemporary:reshapedWidth:reshapedHeight:reshapedFeatureChannels:));
-
 @end  /* MPSNNReshape_h */
 
 /*!
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSNNSlice.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSNNSlice.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSNNSlice.h	2020-08-13 13:17:04.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSNNSlice.h	2020-08-10 13:39:59.000000000 -0400
@@ -2,7 +2,7 @@
 //  MPSNNSlice.h
 //  MPSNeuralNetwork
 //
-//  Created on 11/27/17.
+//  Created by Aaftab Munshi on 11/27/17.
 //  Copyright © 2017 Apple. All rights reserved.
 //
 
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSNeuralNetworkTypes.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSNeuralNetworkTypes.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSNeuralNetworkTypes.h	2020-08-21 13:03:56.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSNeuralNetworkTypes.h	2020-08-10 13:39:59.000000000 -0400
@@ -2,7 +2,7 @@
 //  MPSNeuralNetworkTypes.h
 //  MPS
 //
-//  Created on 8/20/16.
+//  Created by Ian Ollmann on 8/20/16.
 //  Copyright © 2016 Apple. All rights reserved.
 //
 
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSRNNLayer.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSRNNLayer.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSRNNLayer.h	2020-08-13 13:17:04.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSRNNLayer.h	2020-08-10 13:39:59.000000000 -0400
@@ -2,7 +2,7 @@
 //  MPSRNNLayer.h
 //  MPS
 //
-//  Created on 12/13/16.
+//  Created by Teemu Rantalaiho on 12/13/16.
 //  Copyright © 2016 Apple. All rights reserved.
 //
 
@@ -976,6 +976,7 @@
 MPS_SWIFT_NAME( encodeSequence(commandBuffer:sourceMatrices:sourceOffsets:destinationMatrices:destinationOffsets:recurrentInputState:recurrentOutputStates:))
 MPS_AVAILABLE_STARTING(macos(10.14), ios(12.0), macCatalyst(13.0), tvos(12.0));
 
+
 -( void )  encodeSequenceToCommandBuffer:(nonnull id<MTLCommandBuffer>)commandBuffer
                           sourceMatrices:(NSArray<MPSMatrix*> * __nonnull)sourceMatrices
                      destinationMatrices:(NSArray<MPSMatrix*> * __nonnull)destinationMatrices

```