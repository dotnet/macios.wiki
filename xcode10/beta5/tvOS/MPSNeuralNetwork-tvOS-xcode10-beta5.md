#MPSNeuralNetwork.framework

``` diff
diff -ruN /Applications/Xcode10-beta4.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSCNNBatchNormalization.h /Applications/Xcode10-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSCNNBatchNormalization.h
--- /Applications/Xcode10-beta4.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSCNNBatchNormalization.h	2018-07-12 00:46:47.000000000 -0400
+++ /Applications/Xcode10-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSCNNBatchNormalization.h	2018-07-28 01:16:26.000000000 -0400
@@ -207,8 +207,8 @@
      *  @param          batchNormalizationState     The MPSCNNBatchNormalizationState object containing the current gamma and
      *                                              beta values and the gradient values.
      *
-     *  @return         A MPSCNNNormalizationGammaAndBetaState object containing updated gamma and beta values.  If NULL no
-     *                  update was performed.
+     *  @return         A MPSCNNNormalizationMeanAndVarianceState object containing updated mean and variance values.  If NULL, the MPSNNGraph
+     *                  batch normalization filter gamma and beta values will remain unmodified.
      */
     -(MPSCNNNormalizationGammaAndBetaState * __nullable) updateGammaAndBetaWithCommandBuffer: (nonnull id<MTLCommandBuffer>) commandBuffer
                                                               batchNormalizationState: (MPSCNNBatchNormalizationState* __nonnull) batchNormalizationState;
@@ -221,8 +221,8 @@
      *
      *  @param          batchNormalizationState     The MPSCNNBatchNormalizationState object containing the current batch statistics.
      *
-     *  @return         A MPSCNNNormalizationMeanAndVarianceState object containing updated mean and variance values.  If NULL no
-     *                  update was performed.
+     *  @return         A MPSCNNNormalizationMeanAndVarianceState object containing updated mean and variance values.  If NULL, the MPSNNGraph
+     *                  batch normalization filter mean and variance values will remain unmodified.
      */
     -(MPSCNNNormalizationMeanAndVarianceState * __nullable) updateMeanAndVarianceWithCommandBuffer: (nonnull id<MTLCommandBuffer>) commandBuffer
                                                                             batchNormalizationState: (MPSCNNBatchNormalizationState* __nonnull) batchNormalizationState
diff -ruN /Applications/Xcode10-beta4.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSCNNConvolution.h /Applications/Xcode10-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSCNNConvolution.h
--- /Applications/Xcode10-beta4.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSCNNConvolution.h	2018-07-12 00:46:47.000000000 -0400
+++ /Applications/Xcode10-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSCNNConvolution.h	2018-07-27 10:06:47.000000000 -0400
@@ -710,6 +710,7 @@
      *             on second GPU so that weights update on two different GPUs dont end up stomping same
      *             data source.
      */
+
     -(nonnull instancetype) copyWithZone: (nullable NSZone*) zone
                                   device: (nullable id <MTLDevice>) device MPS_AVAILABLE_STARTING(macos(10.14), ios(12.0), tvos(12.0));
 
diff -ruN /Applications/Xcode10-beta4.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSCNNLoss.h /Applications/Xcode10-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSCNNLoss.h
--- /Applications/Xcode10-beta4.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSCNNLoss.h	2018-07-12 00:46:47.000000000 -0400
+++ /Applications/Xcode10-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSCNNLoss.h	2018-07-27 10:06:47.000000000 -0400
@@ -276,8 +276,8 @@
  *                                          This argument is ignored in the MPSCNNLossGradient filter.
  *  @return     A valid MPSCNNLossDescriptor object or nil, if failure.
  */
-+(nullable MPSCNNLossDescriptor*) cnnLossDescriptorWithType:(MPSCNNLossType) lossType
-                                              reductionType:(MPSCNNReductionType) reductionType;
++(nonnull MPSCNNLossDescriptor*) cnnLossDescriptorWithType:(MPSCNNLossType) lossType
+                                             reductionType:(MPSCNNReductionType) reductionType;
 
 @end /* MPSCNNLossDescriptor */
 
@@ -676,6 +676,23 @@
 
 /*! @property   anchorBoxes
  *  @abstract   NSData containing the width and height for numberOfAnchorBoxes anchor boxes
+ *              This NSData should have 2 float values per anchor box which represent the width
+ *              and height of the anchor box.
+ *  @code
+ *              typedef struct anchorBox{
+ *                  float width;
+ *                  float height;
+ *              }anchorBox;
+ *
+ *
+ *              anchorBox_t gAnchorBoxes[MAX_NUM_ANCHOR_BOXES] = {
+ *                  {.width = 1.f, .height = 2.f},
+ *                  {.width = 1.f, .height = 1.f},
+ *                  {.width = 2.f, .height = 1.f},
+ *              };
+ *              NSData* labelsInputData = [NSData dataWithBytes: gAnchorBoxes length: MAX_NUM_ANCHOR_BOXES * sizeof(anchorBox)];
+ *  @endcode
+ *
  */
 @property (readwrite, nonatomic, nonnull, retain) NSData *anchorBoxes;
 
@@ -691,15 +708,16 @@
  *  @param      confidenceLossType          The type of confidence filter.
  *  @param      classesLossType             The type of classes filter.
  *  @param      reductionType               The type of a reduction operation to apply.
+ *  @param      anchorBoxes                 This is an NSData which has an array of anchorBoxes defined as a struct{ float width; float height; };
  *  @return     A valid MPSCNNYOLOLossDescriptor object or nil, if failure.
  */
-+(nullable MPSCNNYOLOLossDescriptor*) cnnLossDescriptorWithXYLossType:(MPSCNNLossType) XYLossType
-                                                           WHLossType:(MPSCNNLossType) WHLossType
-                                                   confidenceLossType:(MPSCNNLossType) confidenceLossType
-                                                      classesLossType:(MPSCNNLossType) classesLossType
-                                                        reductionType:(MPSCNNReductionType) reductionType
-                                                          anchorBoxes:(NSData*__nonnull) anchorBoxes
-                                                  numberOfAnchorBoxes:(NSUInteger) numberOfAnchorBoxes;
++(nonnull MPSCNNYOLOLossDescriptor*) cnnLossDescriptorWithXYLossType:(MPSCNNLossType) XYLossType
+                                                          WHLossType:(MPSCNNLossType) WHLossType
+                                                  confidenceLossType:(MPSCNNLossType) confidenceLossType
+                                                     classesLossType:(MPSCNNLossType) classesLossType
+                                                       reductionType:(MPSCNNReductionType) reductionType
+                                                         anchorBoxes:(NSData*__nonnull) anchorBoxes
+                                                 numberOfAnchorBoxes:(NSUInteger) numberOfAnchorBoxes;
 
 @end /* MPSCNNYOLOLossDescriptor */
 
diff -ruN /Applications/Xcode10-beta4.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSNNGraphNodes.h /Applications/Xcode10-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSNNGraphNodes.h
--- /Applications/Xcode10-beta4.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSNNGraphNodes.h	2018-07-12 00:46:47.000000000 -0400
+++ /Applications/Xcode10-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSNNGraphNodes.h	2018-07-27 10:06:47.000000000 -0400
@@ -178,9 +178,19 @@
 
 
 /*! @abstract   Set to true to cause the resource to be synchronized with the CPU
- *  @discussion Ignored on non-MacOS.   */
+ *  @discussion It is not needed on iOS/tvOS devices, where it does nothing.  */
 @property (nonatomic, readwrite) BOOL       synchronizeResource MPS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), tvos(11.3));
 
+/*! @abstract   Stop training graph automatic creation at this node.
+ *  @discussion An inference graph of MPSNNFilterNodes, MPSNNStateNodes and MPSNNImageNodes can be automatically
+ *              converted to a training graph using -[MPSNNFilterNode trainingGraphWithSourceGradient:nodeHandler:].
+ *              Sometimes, an inference graph may contain extra nodes at start to do operations like resampling or range
+ *              adjustment that should not be part of the training graph. To prevent gradient operations for these extra
+ *              nodes from being included in the training graph, set <undesired node>.resultImage.stopGradient = YES.
+ *              This will prevent gradient propagation beyond this MPSNNImageNode.
+ *              Default: NO */
+@property (nonatomic, readwrite) BOOL       stopGradient     MPS_AVAILABLE_STARTING( macos(10.14), ios(12.0), tvos(112.0));
+
 @end
 
 /*! @class      MPSNNStateNode
@@ -254,8 +264,36 @@
 @interface MPSNNArithmeticGradientStateNode : MPSNNBinaryGradientStateNode
 @end
 
+@class MPSNNFilterNode;
 @class MPSNNGradientFilterNode;
 
+/*! @abstract   Block callback for customizing gradient nodes as they are constructed
+ *  @discussion Example code for copying handles from inference image nodes to corresponding gradient nodes:
+ *          @code
+ *              MPSNodeCustomizationBlock myCopyHandleBlock = ^( MPSNNFilterNode * __nonnull gradientNode,
+ *                                                               MPSNNFilterNode * __nonnull inferenceNode,
+ *                                                               MPSNNImageNode * __nonnull inferenceSource )
+ *              {
+ *                  gradientNode.resultImage.handle = inferenceSource.handle;
+ *              }
+ *          @endcode
+ *
+ *  @param      gradientNode    The new gradient node created to mirror inferenceNode
+ *  @param      inferenceNode   The preexisting inference node mirrored by gradient node.
+ *                              If nil, an extra node was automatically inserted into the graph.
+ *                              An MPSNNAdditionNode may be inserted at junctions
+ *                              where multiple inference MPSNNFilterNodes read from the
+ *                              same MPSNNImageNode.
+ *  @param      inferenceSource The  source image argument to the inference node to which the gradient result corresponds
+ *  @param      gradientSource  The source gradient argument to the new gradient node. 
+ */
+typedef void (^MPSGradientNodeBlock)( MPSNNFilterNode * __nonnull gradientNode,
+                                      MPSNNFilterNode * __nonnull inferenceNode,
+                                      MPSNNImageNode * __nonnull inferenceSource,
+                                      MPSNNImageNode * __nonnull gradientSource );
+
+
+
 /*! @class      MPSNNFilterNode
  *  @abstract   A placeholder node denoting a neural network filter stage
  *  @discussion There are as many MPSNNFilterNode subclasses as there are
@@ -355,6 +393,40 @@
  *                  operators that carve out subsections of the input gradient image. */
 -(NSArray <MPSNNGradientFilterNode*> * __nonnull) gradientFiltersWithSource: (MPSNNImageNode* __nonnull) gradientImage;
 
+
+/*! @abstract       Build training graph from inference graph
+ *  @discussion     This method will iteratively build the training potion of a graph based
+ *                  on an inference graph. Self should be the last node in the
+ *                  inference graph. It is typically a loss layer, but can be anything.
+ *                  Typically, the "inference graph" used here is the desired inference
+ *                  graph with a dropout node and a loss layer node appended.
+ *
+ *                  BUG: This method can not follow links to regions of the graph that are
+ *                  connected to the rest of the graph solely via MPSNNStateNodes. A gradient
+ *                  image input is required to construct a MPSNNGradientFilterNode from a
+ *                  inference filter node.
+ *
+ *  @param          gradientImage   The input gradient image for the first gradient
+ *                                  node in the training section of the graph. If nil,
+ *                                  self.resultImage is used. This results in a standard monolithic
+ *                                  training graph. If the graph is instead divided into multiple
+ *                                  subgraphs (potentially to allow for your custom code to appear
+ *                                  inbetween MPSNNGraph segments) a new MPSImageNode*
+ *                                  may be substituted.
+ *  @param          nodeHandler     An optional block to allow for customization of gradient
+ *                                  nodes and intermediate images as the graph is constructed.
+ *                                  It may also be used to prune braches of the developing
+ *                                  training graph. If nil, the default handler is used. It builds
+ *                                  the full graph, and assigns any inferenceNodeSources[i].handle
+ *                                  to their gradient counterparts.
+ *  @return         The list of new MPSNNFilterNode training graph termini. These MPSNNFilterNodes
+ *                  are not necessarily all MPSNNGradientFilterNodes. To build a full list of nodes
+ *                  created, use a custom nodeHandler. If no nodes are created nil is returned.
+ */
+-(NSArray <MPSNNFilterNode*> * __nullable) trainingGraphWithSourceGradient: (MPSNNImageNode* __nullable ) gradientImage
+                                                               nodeHandler: (__nullable MPSGradientNodeBlock) nodeHandler
+        MPS_AVAILABLE_STARTING( macos(10.14), ios(12.0), tvos(12.0));
+
 @end
 
 /*! @class MPSNNGradientFilterNode
diff -ruN /Applications/Xcode10-beta4.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSNeuralNetworkTypes.h /Applications/Xcode10-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSNeuralNetworkTypes.h
--- /Applications/Xcode10-beta4.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSNeuralNetworkTypes.h	2018-07-12 00:46:47.000000000 -0400
+++ /Applications/Xcode10-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSNeuralNetworkTypes.h	2018-07-21 18:45:50.000000000 -0400
@@ -287,10 +287,32 @@
  *              to your advantage to subclass MPSNNFilterNodes or MPSCNNKernels to adjust the default padding policy and
  *              allocator at initialization time.
  *
- *
  *              tensorFlowSame = MPSNNPaddingMethodAddRemainderToBottomRight | MPSNNPaddingMethodAlignCentered | MPSNNPaddingMethodSizeSame
+ *
+ *              In some cases, a custom padding policy may be preferable to a custom MPSImageAllocator for adjusting MPSImage
+ *              characteristics. The MPS provided MPSImageAllocators are more efficient at allocating image batches than
+ *              naive code, and should be used when possible. However, custom padding policies may prevent the MPSNNGraph
+ *              from fusing away nodes involving images created by the padding policy because it doesn't know what the
+ *              custom padding policy does. If the changes made by the padding policy modify to the MPSImageDescriptor
+ *              alone (and not, critically, the MPSKernel properties or image dimensions) then it may be acceptable to pass
+ *              MPSNNPaddingMethodCustomWhitelistForNodeFusion, which allows the fusion to proceed even with a custom
+ *              padding policy. In usage of MPSNNPaddingMethodCustomWhitelistForNodeFusion, you are guaranteeing to MPS
+ *              that it can fuse the node with an adjacent filter node if it can. It makes no further checks.   You can
+ *              get a detailed printout of graph optimizations including reasons why they didn't happen by setting the
+ *              MPS_LOG_INFO environment variable.
+ *
+ *              What happens when my node is fused?
+ *                  In this case, the image described by the padding policy is never made, the custom padding policy method
+ *              -destinationImageDescriptorForSourceImages:sourceStates:forKernel:suggestedDescriptor: is never called
+ *              and data is passed directy from one MPSKernel to another without precision loss. This generally only happens
+ *              for MPSKernels that do not change the size of the image, for example batch normalization, neuron filters,
+ *              and gradients of the same.  For such filters, all padding method size, remainder and alignment options
+ *              produce identical results and so can be ignored. Only the custom padding method has the capability of changing
+ *              the results, for example by changing the destination size or MPSCNNKernel.offset, which is why it must be
+ *              explicitly whitelisted away if fusion is to occur.
  */
     
+    
 #if defined(DOXYGEN)
     typedef enum MPSNNPaddingMethod
 #else
@@ -318,7 +340,8 @@
         MPSNNPaddingMethodSizeSame                      MPS_ENUM_AVAILABLE_STARTING( macos(10.13), ios(11.0), tvos(11.0))  = 1UL << 4,        ///< The result is the same size as the input image (before strides)
         MPSNNPaddingMethodSizeFull                      MPS_ENUM_AVAILABLE_STARTING( macos(10.13), ios(11.0), tvos(11.0))  = 2UL << 4,        ///< The result is the largest image for which *any* source pixel is valid for result pixels
         MPSNNPaddingMethodSize_reserved                 MPS_ENUM_AVAILABLE_STARTING( macos(10.13), ios(11.0), tvos(11.0))  = 3UL << 4,
-        MPSNNPaddingMethodCustom                        MPS_ENUM_AVAILABLE_STARTING( macos(10.13), ios(11.0), tvos(11.0))  = (1UL << 14), ///< Use destinationImageDescriptorForSourceImages:sourceStates:forKernel:suggestedDescriptor: to calculate padding and offset.
+        MPSNNPaddingMethodCustomWhitelistForNodeFusion  MPS_ENUM_AVAILABLE_STARTING( macos(10.14), ios(12.0), tvos(12.0))  = (1UL << 13),   ///< By itself, MPSNNPaddingMethodCustom will inhibit automatic fusion between nodes producing and consuming the image described by the padding policy. MPSNNPaddingMethodCustomWhitelistForNodeFusion signals that the custom method is benign and fusion may go ahead.
+        MPSNNPaddingMethodCustom                        MPS_ENUM_AVAILABLE_STARTING( macos(10.13), ios(11.0), tvos(11.0))  = (1UL << 14),   ///< Use destinationImageDescriptorForSourceImages:sourceStates:forKernel:suggestedDescriptor: to calculate padding and offset.
         MPSNNPaddingMethodSizeMask                      MPS_ENUM_AVAILABLE_STARTING( macos(10.13), ios(11.0), tvos(11.0))  = 0x7f0,
 
         /*! The caffe framework constrains the average pooling area to the limits of the padding area in cases

```