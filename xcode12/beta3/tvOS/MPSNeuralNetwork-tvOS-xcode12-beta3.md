#MPSNeuralNetwork.framework

``` diff
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSCNNConvolution.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSCNNConvolution.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSCNNConvolution.h	2020-07-01 15:11:23.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSCNNConvolution.h	2020-07-17 21:41:56.000000000 -0400
@@ -846,7 +846,7 @@
      *              MPSCNNBinaryConvolution assumes weights to be of type MPSDataTypeUInt32 always,
      *              and the kernelWeightsDataType is unused.
      */
-    -(MPSDataType)  kernelWeightsDataType MPS_AVAILABLE_STARTING(macos(10.16), ios(14.0), macCatalyst(14.0), tvos(14.0));
+    -(MPSDataType)  kernelWeightsDataType MPS_AVAILABLE_STARTING(macos(11.0), ios(14.0), macCatalyst(14.0), tvos(14.0));
 @end
     
 #pragma mark -
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSCNNLoss.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSCNNLoss.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSCNNLoss.h	2020-07-01 15:11:23.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSCNNLoss.h	2020-07-16 19:34:11.000000000 -0400
@@ -246,7 +246,7 @@
  *              dividing the result with: number of feature channels * width * height * number of images in the batch.
  *              The default value is NO.
  */
-@property (readwrite, nonatomic) BOOL reduceAcrossBatch MPS_AVAILABLE_STARTING(macos(10.16), ios(14.0), macCatalyst(14.0), tvos(14.0));
+@property (readwrite, nonatomic) BOOL reduceAcrossBatch MPS_AVAILABLE_STARTING(macos(11.0), ios(14.0), macCatalyst(14.0), tvos(14.0));
 
 
 /*! @property   weight
@@ -529,7 +529,7 @@
 @property (readonly, nonatomic) NSUInteger numberOfClasses;
 @property (readonly, nonatomic) float epsilon;
 @property (readonly, nonatomic) float delta;
-@property (readonly, nonatomic) BOOL reduceAcrossBatch MPS_AVAILABLE_STARTING(macos(10.16), ios(14.0), macCatalyst(14.0), tvos(14.0));
+@property (readonly, nonatomic) BOOL reduceAcrossBatch MPS_AVAILABLE_STARTING(macos(11.0), ios(14.0), macCatalyst(14.0), tvos(14.0));
 
 /*
  * You must use initWithDevice:lossDescriptor instead.
@@ -680,7 +680,7 @@
  *              dividing the result with: number of feature channels * width * height * number of images in the batch.
  *              The default value is NO.
  */
-@property (readwrite, nonatomic) BOOL reduceAcrossBatch MPS_AVAILABLE_STARTING(macos(10.16), ios(14.0), macCatalyst(14.0), tvos(14.0));
+@property (readwrite, nonatomic) BOOL reduceAcrossBatch MPS_AVAILABLE_STARTING(macos(11.0), ios(14.0), macCatalyst(14.0), tvos(14.0));
 
 
 /*! @property   rescore
@@ -815,7 +815,7 @@
 @property (readonly, nonatomic) MPSCNNReductionType reductionType;
 @property (readonly, nonatomic) NSUInteger numberOfAnchorBoxes;
 @property (readonly, nonatomic, nonnull, retain) NSData *anchorBoxes;
-@property (readonly, nonatomic) BOOL reduceAcrossBatch MPS_AVAILABLE_STARTING(macos(10.16), ios(14.0), macCatalyst(14.0), tvos(14.0));
+@property (readonly, nonatomic) BOOL reduceAcrossBatch MPS_AVAILABLE_STARTING(macos(11.0), ios(14.0), macCatalyst(14.0), tvos(14.0));
 
 
 /*
@@ -904,7 +904,7 @@
  */
 @property (readonly, nonatomic) MPSCNNLossType lossType;
 @property (readonly, nonatomic) MPSCNNReductionType reductionType;
-@property (readonly, nonatomic) BOOL reduceAcrossBatch MPS_AVAILABLE_STARTING(macos(10.16), ios(14.0), macCatalyst(14.0), tvos(14.0));
+@property (readonly, nonatomic) BOOL reduceAcrossBatch MPS_AVAILABLE_STARTING(macos(11.0), ios(14.0), macCatalyst(14.0), tvos(14.0));
 
 @property (readonly, nonatomic) NSUInteger numberOfClasses;
 
@@ -995,7 +995,7 @@
  */
 @property (readonly, nonatomic) MPSCNNLossType lossType;
 @property (readonly, nonatomic) MPSCNNReductionType reductionType;
-@property (readonly, nonatomic) BOOL reduceAcrossBatch MPS_AVAILABLE_STARTING(macos(10.16), ios(14.0), macCatalyst(14.0), tvos(14.0));
+@property (readonly, nonatomic) BOOL reduceAcrossBatch MPS_AVAILABLE_STARTING(macos(11.0), ios(14.0), macCatalyst(14.0), tvos(14.0));
 @property (readonly, nonatomic) NSUInteger numberOfClasses;
 
 @property (readwrite, nonatomic) float weight;
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSNNGraphNodes.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSNNGraphNodes.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSNNGraphNodes.h	2020-07-01 15:15:55.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSNNGraphNodes.h	2020-07-17 06:23:12.000000000 -0400
@@ -3016,7 +3016,7 @@
 @property (readonly, nonatomic) MPSCNNLossType lossType;
 @property (readonly, nonatomic) MPSCNNReductionType reductionType;
 @property (readonly, nonatomic) NSUInteger numberOfClasses;
-@property (readonly, nonatomic) BOOL reduceAcrossBatch MPS_AVAILABLE_STARTING(macos(10.16), ios(14.0), macCatalyst(14.0), tvos(14.0));
+@property (readonly, nonatomic) BOOL reduceAcrossBatch MPS_AVAILABLE_STARTING(macos(11.0), ios(14.0), macCatalyst(14.0), tvos(14.0));
 
 @property (readonly, nonatomic) float weight;
 @property (readonly, nonatomic) float labelSmoothing;
@@ -3082,7 +3082,7 @@
 @property (readonly, nonatomic) MPSCNNLossType lossType;
 @property (readonly, nonatomic) MPSCNNReductionType reductionType;
 @property (readonly, nonatomic) NSUInteger numberOfClasses;
-@property (readonly, nonatomic) BOOL reduceAcrossBatch MPS_AVAILABLE_STARTING(macos(10.16), ios(14.0), macCatalyst(14.0), tvos(14.0));
+@property (readonly, nonatomic) BOOL reduceAcrossBatch MPS_AVAILABLE_STARTING(macos(11.0), ios(14.0), macCatalyst(14.0), tvos(14.0));
 
 @property (readonly, nonatomic) float weight;
 @property (readonly, nonatomic) float labelSmoothing;
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSNNReshape.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSNNReshape.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSNNReshape.h	2020-07-01 15:11:18.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSNNReshape.h	2020-07-17 06:23:11.000000000 -0400
@@ -50,7 +50,7 @@
                                 reshapedWidth: (NSUInteger) reshapedWidth
                                reshapedHeight: (NSUInteger) reshapedHeight
                       reshapedFeatureChannels: (NSUInteger) reshapedFeatureChannels
-                                MPS_AVAILABLE_STARTING( macos(10.16), ios(14.0), macCatalyst(14.0), tvos(14.0))
+                                MPS_AVAILABLE_STARTING( macos(11.0), ios(14.0), macCatalyst(14.0), tvos(14.0))
                                 MPS_SWIFT_NAME( encode(commandBuffer:sourceImage:reshapedWidth:reshapedHeight:reshapedFeatureChannels:));
 
 /*!
@@ -71,7 +71,7 @@
                                 reshapedWidth: (NSUInteger) reshapedWidth
                                reshapedHeight: (NSUInteger) reshapedHeight
                       reshapedFeatureChannels: (NSUInteger) reshapedFeatureChannels
-                  MPS_AVAILABLE_STARTING( macos(10.16), ios(14.0), macCatalyst(14.0), tvos(14.0))
+                  MPS_AVAILABLE_STARTING( macos(11.0), ios(14.0), macCatalyst(14.0), tvos(14.0))
                   MPS_SWIFT_NAME( encode(commandBuffer:sourceImage:destinationState:destinationStateIsTemporary:reshapedWidth:reshapedHeight:reshapedFeatureChannels:));
 
 /*!
@@ -87,7 +87,7 @@
                                           reshapedWidth: (NSUInteger) reshapedWidth
                                          reshapedHeight: (NSUInteger) reshapedHeight
                                 reshapedFeatureChannels: (NSUInteger) reshapedFeatureChannels
-                                           MPS_AVAILABLE_STARTING( macos(10.16), ios(14.0), macCatalyst(14.0), tvos(14.0))
+                                           MPS_AVAILABLE_STARTING( macos(11.0), ios(14.0), macCatalyst(14.0), tvos(14.0))
                                            MPS_SWIFT_NAME( encodeBatch(commandBuffer:sourceImages:reshapedWidth:reshapedHeight:reshapedFeatureChannels:));
 /*!
  *  @abstract   Encode a reshape to a command buffer for a given shape.
@@ -107,7 +107,7 @@
                                           reshapedWidth: (NSUInteger) reshapedWidth
                                          reshapedHeight: (NSUInteger) reshapedHeight
                                 reshapedFeatureChannels: (NSUInteger) reshapedFeatureChannels
-                            MPS_AVAILABLE_STARTING( macos(10.16), ios(14.0), macCatalyst(14.0), tvos(14.0))
+                            MPS_AVAILABLE_STARTING( macos(11.0), ios(14.0), macCatalyst(14.0), tvos(14.0))
                             MPS_SWIFT_NAME( encodeBatch(commandBuffer:sourceImages:destinationStates:destinationStateIsTemporary:reshapedWidth:reshapedHeight:reshapedFeatureChannels:));
 
 @end  /* MPSNNReshape_h */

```