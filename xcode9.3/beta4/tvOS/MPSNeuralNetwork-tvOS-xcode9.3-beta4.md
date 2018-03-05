#MPSNeuralNetwork.framework
https://github.com/xamarin/xamarin-macios/issues/3553

``` diff
diff -ruN /Applications/Xcode93-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSCNNBatchNormalization.h /Applications/Xcode93-beta4.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSCNNBatchNormalization.h
--- /Applications/Xcode93-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSCNNBatchNormalization.h	2018-02-10 21:49:20.000000000 -0500
+++ /Applications/Xcode93-beta4.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSCNNBatchNormalization.h	2018-02-24 23:28:12.000000000 -0500
@@ -31,17 +31,11 @@
  *              or [MPSCNNBatchNormalizationStatistics temporaryResultStateForCommandBuffer:sourceImages:].
  */
 MPS_CLASS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), tvos(11.3))
-@interface MPSCNNBatchNormalizationState : MPSState
+@interface MPSCNNBatchNormalizationState : MPSNNGradientState
 
 @property (readonly, nonnull, retain, nonatomic) MPSCNNBatchNormalization * batchNormalization;
 
 /*!
- *  @property   The state object containing the weights used to compute the forward filter
- *              results.
- */
-@property (readonly, nonatomic, nullable, retain) MPSCNNNormalizationGammaAndBetaState* gammaAndBetaState;
-
-/*!
  *  Unavailable.  Use MPSCNNBatchNormalizationStatistics methods to initialize the state object.
  */
 -(nonnull instancetype) initWithResource: (__nullable id<MTLResource>) resource NS_UNAVAILABLE;
@@ -64,6 +58,16 @@
 -(void) reset;
 
 /*!
+ *  @abstract   Return an MTLBuffer object with the state's current gamma values.
+ */
+-(nullable id<MTLBuffer>) gamma;
+
+/*!
+ *  @abstract   Return an MTLBuffer object with the state's current beta values..
+ */
+-(nullable id<MTLBuffer>) beta;
+
+/*!
  *  @abstract   Return an MTLBuffer object with the most recently computed batch mean values.
  */
 -(nullable id<MTLBuffer>) mean;
@@ -285,47 +289,35 @@
            batchNormalizationState: (MPSCNNBatchNormalizationState* __nonnull) batchNormalizationState
                  destinationImages: (MPSImageBatch * __nonnull) destinationImages;
 
-/*!
- *  @abstract   Encode this kernel to a command buffer for a single image using
- *              a batch normalization state.  Create a MPSImage to hold the result and
- *              return it.
- *
- *  @param      commandBuffer               A valid command buffer to receive the kernel.
- *  @param      sourceImage                 The source MPSImage.
- *  @param      batchNormalizationState     A MPSCNNBatchNormalizationState containing weights and/or
- *                                          statistics to use for the batch normalization.
- *  @result     An MPSImage containing the output of the graph.
+/*
+ *  Unavailable.  Destination states not supported at encode time.
  */
 -(MPSImage * __nonnull) encodeToCommandBuffer: (nonnull id <MTLCommandBuffer>) commandBuffer
                                   sourceImage: (MPSImage *  __nonnull) sourceImage
-                      batchNormalizationState: (MPSCNNBatchNormalizationState* __nonnull) batchNormalizationState;
+                             destinationState: (__autoreleasing MPSState * __nullable * __nonnull) outState
+                  destinationStateIsTemporary: (BOOL) isTemporary NS_UNAVAILABLE;
 
-/*!
- *  @abstract   Encode this kernel to a command buffer for a batch of images using
- *              a batch normalization state.  Create a batch of MPSImages to hold the result
- *              and return it.
- *
- *  @param      commandBuffer               A valid command buffer to receive the kernel.
- *  @param      sourceImages                The batch of source images.
- *  @param      batchNormalizationState     A MPSCNNBatchNormalizationState containing weights and/or
- *                                          statistics to use for the batch normalization.
- *
- *  @result     An MPSImageBatch containing the output of the graph.
+/*
+ *  Unavailable.  Destination states not supported at encode time.
  */
 -(MPSImageBatch * __nonnull) encodeBatchToCommandBuffer: (nonnull id <MTLCommandBuffer>) commandBuffer
                                            sourceImages: (MPSImageBatch *  __nonnull) sourceImages
-                                batchNormalizationState: (MPSCNNBatchNormalizationState* __nonnull) batchNormalizationState;
+                                      destinationStates: (__autoreleasing MPSStateBatch * __nullable * __nonnull) outStates
+                            destinationStateIsTemporary: (BOOL) isTemporary NS_UNAVAILABLE;
 
 /*! @abstract       Return an MPSCNNBatchNormalizationState object which may be used with a MPSCNNBatchNormalization filter.
  */
--(MPSCNNBatchNormalizationState * __nullable) resultStateForSourceImages: (MPSImageBatch *__nonnull) sourceImages;
+-(MPSCNNBatchNormalizationState * __nullable) resultStateForSourceImage: (MPSImage *__nonnull) sourceImage
+                                                           sourceStates: (NSArray <MPSState *> *__nullable) sourceStates
+                                                       destinationImage: (MPSImage *__nonnull) destinationImage;
 
 /*! @abstract       Return a temporary MPSCNNBatchNormalizationState object which may be used with
  *                  a MPSCNNBatchNormalization filter.
  */
 -(MPSCNNBatchNormalizationState * __nullable) temporaryResultStateForCommandBuffer: (nonnull id <MTLCommandBuffer>) commandBuffer
-                                                                      sourceImages: (MPSImageBatch * __nonnull) sourceImages;
-
+                                                                       sourceImage: (MPSImage *__nonnull) sourceImage
+                                                                      sourceStates: (NSArray <MPSState *> *__nullable) sourceStates
+                                                                  destinationImage: (MPSImage *__nonnull) destinationImage;
 /*!
  *  @abstract   Reinitialize the filter using a data source.
  *
diff -ruN /Applications/Xcode93-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSCNNInstanceNormalization.h /Applications/Xcode93-beta4.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSCNNInstanceNormalization.h
--- /Applications/Xcode93-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSCNNInstanceNormalization.h	2018-02-10 21:09:31.000000000 -0500
+++ /Applications/Xcode93-beta4.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSCNNInstanceNormalization.h	2018-02-24 23:54:14.000000000 -0500
@@ -26,10 +26,14 @@
 @property (readonly, nonatomic, nonnull, retain) MPSCNNInstanceNormalization * instanceNormalization;
 
 /*!
- *  @property   The state object containing the weights used to compute the forward filter
- *              results.  If NULL no bias or scale was applied.
+ *  @abstract   Return an MTLBuffer object with the state's current gamma values.
  */
-@property (readonly, nonatomic, nullable, retain) MPSCNNNormalizationGammaAndBetaState* gammaAndBetaState;
+@property (readonly, nonatomic) __nullable id<MTLBuffer> gamma;
+
+/*!
+ *  @abstract   Return an MTLBuffer object with the state's current beta values..
+ */
+@property (readonly, nonatomic) __nullable id<MTLBuffer> beta;
 
 /*!
  *  @property   The MTLBuffer containing the gradient values for gamma.
@@ -221,6 +225,14 @@
 -(MPSCNNInstanceNormalizationGradientState * __nullable) resultStateForSourceImage: (MPSImage *__nonnull) sourceImage
                                                                       sourceStates: (NSArray <MPSState *> *__nullable) sourceStates
                                                                   destinationImage: (MPSImage * __nonnull) destinationImage;
+
+/*! @abstract       Return a temporary MPSCNNInstanceNormalizationGradientState object which may be used with
+ *                  a MPSCNNInstanceNormalization filter.
+ */
+-(MPSCNNInstanceNormalizationGradientState * __nullable) temporaryResultStateForCommandBuffer: (nonnull id <MTLCommandBuffer>) commandBuffer
+                                                                                  sourceImage: (MPSImage *__nonnull) sourceImage
+                                                                                 sourceStates: (NSArray <MPSState *> *__nullable) sourceStates
+                                                                             destinationImage: (MPSImage *__nonnull) destinationImage;
 @end    /* MPSCNNInstanceNormalization */
 
 /*!
diff -ruN /Applications/Xcode93-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSCNNLoss.h /Applications/Xcode93-beta4.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSCNNLoss.h
--- /Applications/Xcode93-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSCNNLoss.h	2018-02-08 20:23:23.000000000 -0500
+++ /Applications/Xcode93-beta4.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSCNNLoss.h	2018-02-26 00:00:10.000000000 -0500
@@ -345,6 +345,9 @@
  *                  Compute losses:          losses = -t * LogSoftMax(y)
  *                  Compute weighted losses: weighted_losses = weight(s) * losses
  *                  Compute overall loss:    loss = reduce(weighted_losses, reductionType)
+ *                                           If reductionType is MPSCNNReductionTypeMean, the accumulated
+ *                                           loss value is divided by width * height instead of
+ *                                           width * height * featureChannels.
  *
  *              Sigmoid Cross Entropy loss filter. This loss filter is applied element-wise.
  *              This loss function is computed according to the following formulas:
diff -ruN /Applications/Xcode93-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSCNNMath.h /Applications/Xcode93-beta4.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSCNNMath.h
--- /Applications/Xcode93-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSCNNMath.h	2018-02-10 21:49:20.000000000 -0500
+++ /Applications/Xcode93-beta4.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSCNNMath.h	2018-02-26 00:00:10.000000000 -0500
@@ -103,13 +103,13 @@
  *  @abstract   The primarySource stride in the feature channel dimension. The only supported values are 0 or 1.
  *              The default value for each dimension is 1.
  */
-@property(readwrite, nonatomic) NSUInteger         primaryStrideInFeatureChannels;
+@property(readwrite, nonatomic) NSUInteger      primaryStrideInFeatureChannels;
 
 /*! @property   secondaryStrideInPixels
  *  @abstract   The secondarySource stride in the feature channel dimension. The only supported values are 0 or 1.
  *              The default value for each dimension is 1.
  */
-@property(readwrite, nonatomic) NSUInteger         secondaryStrideInFeatureChannels;
+@property(readwrite, nonatomic) NSUInteger      secondaryStrideInFeatureChannels;
 
 /*! @property   minimumValue
  *  @abstract   minimumValue is to clamp the result of an arithmetic operation:
@@ -130,6 +130,47 @@
  */
 -(nonnull instancetype) initWithDevice: (nonnull id <MTLDevice>) device NS_UNAVAILABLE;
 
+
+/*! @abstract       Encode call that operates on a state for later consumption by a gradient kernel in training
+ *  @discussion     This is the older style of encode which reads the offset, doesn't change it,
+ *                  and ignores the padding method.
+ *  @param          commandBuffer       The command buffer
+ *  @param          primaryImage        A MPSImage to use as the source images for the filter.
+ *  @param          secondaryImage      A MPSImage to use as the source images for the filter.
+ *  @param          destinationState    MPSCNNArithmeticGradientState to be consumed by the gradient layer
+ *  @param          destinationImage    A valid MPSImage to be overwritten by result image. destinationImage
+ *                                      may not alias primarySourceImage or secondarySourceImage.
+ */
+-(void) encodeToCommandBuffer: (__nonnull id <MTLCommandBuffer>) commandBuffer
+                 primaryImage: (MPSImage * __nonnull) primaryImage
+               secondaryImage: (MPSImage * __nonnull) secondaryImage
+             destinationState: (MPSCNNArithmeticGradientState * __nonnull) destinationState
+             destinationImage: (MPSImage * __nonnull) destinationImage
+MPS_SWIFT_NAME( encode(commandBuffer:primaryImage:secondaryImage:destinationState:destinationImage:));
+
+
+/*!
+ *  @abstract   Encode call that operates on a state for later consumption by a gradient kernel in training
+ *  @discussion This is the older style of encode which reads the offset, doesn't change it,
+ *              and ignores the padding method. Multiple images are processed concurrently.
+ *              All images must have MPSImage.numberOfImages = 1.
+ *  @param      commandBuffer         A valid MTLCommandBuffer to receive the encoded filter
+ *  @param      primaryImages         An array of MPSImage objects containing the primary source images.
+ *  @param      secondaryImages       An array MPSImage objects containing the secondary source images.
+ *  @param      destinationStates     An array of MPSCNNArithmeticGradientStateBatch to be consumed by the gradient layer
+ *  @param      destinationImages     An array of MPSImage objects to contain the result images.
+ *                                    destinationImages may not alias primarySourceImages or secondarySourceImages
+ *                                    in any manner.
+ */
+-(void) encodeBatchToCommandBuffer: (__nonnull id <MTLCommandBuffer>) commandBuffer
+                     primaryImages: (MPSImageBatch * __nonnull) primaryImages
+                   secondaryImages: (MPSImageBatch * __nonnull) secondaryImages
+                 destinationStates: (MPSCNNArithmeticGradientStateBatch * __nonnull) destinationStates
+                 destinationImages: (MPSImageBatch * __nonnull) destinationImages
+MPS_SWIFT_NAME( encodeBatch(commandBuffer:primaryImages:secondaryImages:destinationStates:destinationImages:));
+
+
+
 @end /* MPSCNNArithmetic */
 
 
@@ -322,15 +363,20 @@
 /*! @property   isSecondarySourceFilter
  *  @abstract   The isSecondarySourceFilter property is used to indicate whether the arithmetic gradient
  *              filter is operating on the primary or secondary source image from the forward pass.
- *              The default value of isSecondarySourceFilter is NO.
  */
-@property (readwrite, nonatomic) bool           isSecondarySourceFilter;
+@property (readonly, nonatomic) BOOL            isSecondarySourceFilter;
 
 /*
  * You must use one of the sub-classes of MPSCNNArithmetic.
  */
 -(nonnull instancetype) initWithDevice: (nonnull id <MTLDevice>) device NS_UNAVAILABLE;
 
+/*
+ * You must use one of the sub-classes of MPSCNNArithmetic.
+ */
+-(nonnull instancetype) initWithDevice: (nonnull id <MTLDevice>) device
+               isSecondarySourceFilter: (BOOL) isSecondarySourceFilter NS_UNAVAILABLE;
+
 @end /* MPSCNNArithmetic */
 
 
@@ -361,10 +407,13 @@
 
 /*!
  *  @abstract  Initialize the addition gradient operator.
- *  @param     device           The device the filter will run on.
+ *  @param     device                   The device the filter will run on.
+ *  @param     isSecondarySourceFilter  A boolean indicating whether the arithmetic gradient
+ *             filter is operating on the primary or secondary source image from the forward pass.
  *  @return    A valid MPSCNNAddGradient object or nil, if failure.
  */
--(nonnull instancetype) initWithDevice: (nonnull id <MTLDevice>) device NS_DESIGNATED_INITIALIZER;
+-(nonnull instancetype) initWithDevice: (nonnull id <MTLDevice>) device
+               isSecondarySourceFilter: (BOOL) isSecondarySourceFilter NS_DESIGNATED_INITIALIZER;
 
 @end    /* MPSCNNAddGradient */
     
@@ -398,10 +447,13 @@
 
 /*!
  *  @abstract  Initialize the subtraction gradient operator.
- *  @param     device           The device the filter will run on.
+ *  @param     device                   The device the filter will run on.
+ *  @param     isSecondarySourceFilter  A boolean indicating whether the arithmetic gradient
+ *             filter is operating on the primary or secondary source image from the forward pass.
  *  @return    A valid MPSCNNSubtractGradient object or nil, if failure.
  */
--(nonnull instancetype) initWithDevice: (nonnull id <MTLDevice>) device NS_DESIGNATED_INITIALIZER;
+-(nonnull instancetype) initWithDevice: (nonnull id <MTLDevice>) device
+               isSecondarySourceFilter: (BOOL) isSecondarySourceFilter NS_DESIGNATED_INITIALIZER;
 
 @end    /* MPSCNNSubtractGradient */
 
@@ -436,10 +488,13 @@
 
 /*!
  *  @abstract  Initialize the multiplication gradient operator.
- *  @param     device           The device the filter will run on.
+ *  @param     device                   The device the filter will run on.
+ *  @param     isSecondarySourceFilter  A boolean indicating whether the arithmetic gradient
+ *             filter is operating on the primary or secondary source image from the forward pass.
  *  @return    A valid MPSCNNMultiplyGradient object or nil, if failure.
  */
--(nonnull instancetype) initWithDevice: (nonnull id <MTLDevice>) device NS_DESIGNATED_INITIALIZER;
+-(nonnull instancetype) initWithDevice: (nonnull id <MTLDevice>) device
+               isSecondarySourceFilter: (BOOL) isSecondarySourceFilter NS_DESIGNATED_INITIALIZER;
 
 @end    /* MPSCNNMultiplyGradient */
 
diff -ruN /Applications/Xcode93-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSNNGraphNodes.h /Applications/Xcode93-beta4.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSNNGraphNodes.h
--- /Applications/Xcode93-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSNNGraphNodes.h	2018-02-10 21:09:31.000000000 -0500
+++ /Applications/Xcode93-beta4.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSNNGraphNodes.h	2018-02-24 23:54:14.000000000 -0500
@@ -1840,7 +1840,8 @@
  */
 +(nonnull instancetype) nodeWithSourceGradient: (MPSNNImageNode*__nonnull) sourceGradient
                                    sourceImage: (MPSNNImageNode*__nonnull) sourceImage
-                                 gradientState: (MPSNNBinaryGradientStateNode*__nonnull) gradientState;
+                                 gradientState: (MPSNNBinaryGradientStateNode*__nonnull) gradientState
+                       isSecondarySourceFilter: (BOOL) isSecondarySourceFilter;
 
 /*! @abstract create a new arithmetic gradient node
  *  @discussion See also -[MPSCNNNeuronNode gradientFilterNodesWithSources:]
@@ -1851,7 +1852,8 @@
  */
 -(nonnull instancetype) initWithSourceGradient: (MPSNNImageNode*__nonnull) sourceGradient
                                    sourceImage: (MPSNNImageNode*__nonnull) sourceImage
-                                 gradientState: (MPSNNBinaryGradientStateNode*__nonnull) gradientState;
+                                 gradientState: (MPSNNBinaryGradientStateNode*__nonnull) gradientState
+                       isSecondarySourceFilter: (BOOL) isSecondarySourceFilter;
 
 /*! @abstract create a new arithmetic gradient node
  *  @discussion See also -[MPSCNNNeuronNode gradientFilterNodesWithSources:]
@@ -1865,7 +1867,7 @@
  */
 -(nonnull instancetype) initWithGradientImages: (NSArray<MPSNNImageNode *> *__nonnull)gradientImages
                                  forwardFilter: (MPSNNFilterNode *__nonnull)filter
-                       isSecondarySourceFilter: (bool) isSecondarySourceFilter;
+                       isSecondarySourceFilter: (BOOL) isSecondarySourceFilter;
 
 @property (readwrite, nonatomic) float primaryScale;
 @property (readwrite, nonatomic) float secondaryScale;
@@ -1875,7 +1877,7 @@
 @property (readwrite, nonatomic) NSUInteger secondaryStrideInFeatureChannels;
 @property (readwrite, nonatomic) float minimumValue;
 @property (readwrite, nonatomic) float maximumValue;
-@property (readwrite, nonatomic) bool isSecondarySourceFilter;
+@property (readonly, nonatomic) BOOL isSecondarySourceFilter;
 
 @end
 

```