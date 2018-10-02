#MPSNeuralNetwork.framework

``` diff
diff -ruN /Applications/Xcode101-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSCNNMath.h /Applications/Xcode101-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSCNNMath.h
--- /Applications/Xcode101-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSCNNMath.h	2018-09-14 03:49:38.000000000 -0400
+++ /Applications/Xcode101-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSCNNMath.h	2018-09-26 03:37:11.000000000 -0400
@@ -64,6 +64,7 @@
  *              - Subtraction
  *              - Multiplication
  *              - Division
+ *              - Comparison
  *
  *              This filter takes additional parameters: primaryScale, secondaryScale, and bias. The default
  *              value for primaryScale and secondaryScale is 1.0f. The default value for bias is 0.0f. This
@@ -73,6 +74,7 @@
  *              - Subtraction:      result = ((primaryScale * x) - (secondaryScale * y)) + bias
  *              - Multiplicaton:    result = ((primaryScale * x) * (secondaryScale * y)) + bias
  *              - Division:         result = ((primaryScale * x) / (secondaryScale * y)) + bias
+ *              - Comparison:       Unused.
  *
  *              To clamp the result of an arithmetic operation, where
  *              result = clamp(result, minimumValue, maximumValue),
@@ -265,6 +267,56 @@
 
 @end    /* MPSCNNDivide */
 
+#pragma mark -
+#pragma mark MPSNNCompare
+
+/*! @enum       MPSNNComparisonType
+ *  @abstract   The type of comparison an MPSNNCompare kernel should perform.
+ */
+#if defined(DOXYGEN)
+    typedef enum MPSNNComparisonType
+#else
+    typedef NS_OPTIONS(NSUInteger, MPSNNComparisonType)
+#endif
+{
+    MPSNNComparisonTypeEqual       MPS_ENUM_AVAILABLE_STARTING( macos(10.14.1), ios(12.1), tvos(12.1))   MPS_SWIFT_NAME(equal),
+    MPSNNComparisonTypeNotEqual    MPS_ENUM_AVAILABLE_STARTING( macos(10.14.1), ios(12.1), tvos(12.1))   MPS_SWIFT_NAME(notEqual),
+    MPSNNComparisonTypeLess        MPS_ENUM_AVAILABLE_STARTING( macos(10.14.1), ios(12.1), tvos(12.1))   MPS_SWIFT_NAME(less),
+    MPSNNComparisonTypeLessOrEqual MPS_ENUM_AVAILABLE_STARTING( macos(10.14.1), ios(12.1), tvos(12.1))   MPS_SWIFT_NAME(lessOrEqual),
+    MPSNNComparisonTypeGreater     MPS_ENUM_AVAILABLE_STARTING( macos(10.14.1), ios(12.1), tvos(12.1))   MPS_SWIFT_NAME(greater),
+    MPSNNComparisonTypeGreaterOrEqual  MPS_ENUM_AVAILABLE_STARTING( macos(10.14.1), ios(12.1), tvos(12.1))   MPS_SWIFT_NAME(greaterOrEqual)
+};
+    
+/*!
+ *  @class      MPSNNCompare
+ *  @dependency This depends on Metal.framework.
+ *  @discussion Specifies the elementwise comparison operator.
+ *              For each pixel in the primary source image (x) and each pixel in a secondary source image (y),
+ *              it applies the following function: result = (abs(x-y)) <= threshold
+ */
+MPS_CLASS_AVAILABLE_STARTING( macos(10.14.1), ios(12.1), tvos(12.1))
+@interface  MPSNNCompare : MPSCNNArithmetic
+/*! @property   comparisonType
+ *  @abstract   The comparison type to use
+ */
+@property (readwrite, nonatomic) MPSNNComparisonType   comparisonType;
+
+/*! @property   threshold
+ *  @abstract   The threshold to use when comparing for equality.  Two values will
+ *              be considered to be equal if the absolute value of their difference
+ *              is less than, or equal, to the specified threshold:
+ *                  result = |b - a| <= threshold
+ */
+@property (readwrite, nonatomic) float          threshold;
+
+/*!
+ *  @abstract  Initialize the comparison operator
+ *  @param     device           The device the filter will run on.
+ *  @return    A valid MPSNNCompare object or nil, if failure.
+ */
+-(nonnull instancetype) initWithDevice: (nonnull id <MTLDevice>) device NS_DESIGNATED_INITIALIZER;
+
+@end    /* MPSNNCompare */
 
 #pragma mark -
 #pragma mark MPSCNNArithmeticGradient
diff -ruN /Applications/Xcode101-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSNNGraph.h /Applications/Xcode101-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSNNGraph.h
--- /Applications/Xcode101-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSNNGraph.h	2018-09-14 03:49:38.000000000 -0400
+++ /Applications/Xcode101-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSNNGraph.h	2018-09-28 12:06:56.000000000 -0400
@@ -78,6 +78,32 @@
                              resultImage: (MPSNNImageNode * __nonnull) resultImage
                      resultImageIsNeeded: (BOOL) resultIsNeeded;
 
+/*! @abstract   Initialize a MPSNNGraph object on a device starting with resultImage working backward
+ *  @discussion The MPSNNGraph constructor will start with the indicated result images, and look
+ *              to see what MPSNNFilterNode produced them, then look to its dependencies and so
+ *              forth to reveal the subsection of the graph necessary to compute the image. This variant
+ *              is provided to support graphs and subgraphs with multiple image outputs.
+ *  @param      device      The MTLDevice on which to run the graph
+ *  @param      resultImages The MPSNNImageNodes corresponding to the last images in the graph.
+ *                           The first image in the array will be returned from the -encode method
+ *                           LHS. The rest will be included in the list of intermediate images.
+ *  @param      areResultsNeeded  An array of BOOL values with count equal to resultImages.count.
+ *                                If NO is passed for a given image, the image itself is marked unneeded
+ *                                and might be skipped. The graph will prune this branch back to the
+ *                                first requred filter. A filter is required if it generates a needed
+ *                                result image, or is needed to update training parameters.
+ *  @result     A new MPSNNGraph.
+ */
+-(nullable instancetype)  initWithDevice: (nonnull id <MTLDevice>) device
+                            resultImages: (NSArray <MPSNNImageNode *> * __nonnull) resultImages
+                        resultsAreNeeded: (BOOL * __nullable) areResultsNeeded NS_DESIGNATED_INITIALIZER
+MPS_AVAILABLE_STARTING(macos(10.15), ios(13.0), tvos(13.0));
+
++(nullable instancetype)  graphWithDevice: (nonnull id <MTLDevice>) device
+                             resultImages: (NSArray <MPSNNImageNode *> * __nonnull) resultImages
+                         resultsAreNeeded: (BOOL * __nullable) areResultsNeeded
+MPS_AVAILABLE_STARTING(macos(10.15), ios(13.0), tvos(13.0));
+
 
 -(nullable instancetype)  initWithDevice: (nonnull id <MTLDevice>) device
                              resultImage: (MPSNNImageNode * __nonnull) resultImage
@@ -312,6 +338,30 @@
  -(MPSImage * __nonnull) executeAsyncWithSourceImages: (NSArray<MPSImage*> * __nonnull) sourceImages
                                     completionHandler: (MPSNNGraphCompletionHandler __nonnull) handler;
 
+/*! @abstract   Find the number of times a image will be read by the graph *
+ *  @discussion From the set of images (or image batches) passed in to the graph, find
+ *              the number of times the graph will read an image.  This may be needed
+ *              by your application to correctly set the MPSImage.readCount property.
+ *  @param      index   The index of the image. The index of the image matches the index of the image in the array returned
+ *              by the sourceImageHandles property.
+ *  @return     The read count of the image(s) at the index will be reduced by the value returned
+ *              when the graph is finished encoding. The readcount of the image(s) must be at least
+ *              this value when it is passed into the -encode... method. */
+-(NSUInteger) readCountForSourceImageAtIndex: (NSUInteger) index
+    MPS_AVAILABLE_STARTING( macos(10.14.1), ios(12.1), tvos(12.1));
+
+/*! @abstract   Find the number of times a state will be read by the graph *
+ *  @discussion From the set of state (or state batches) passed in to the graph, find
+ *              the number of times the graph will read a state.  This may be needed
+ *              by your application to correctly set the MPSState.readCount property.
+ *  @param      index   The index of the state. The index of the state matches the index of the state in the array returned
+ *              by the sourceStateHandles property.
+ *  @return     The read count of the state(s) at the index will be reduced by the value returned
+ *              when the graph is finished encoding. The read count of the state(s) must be at least
+ *              this value when it is passed into the -encode... method. */
+-(NSUInteger) readCountForSourceStateAtIndex: (NSUInteger) index
+    MPS_AVAILABLE_STARTING( macos(10.14.1), ios(12.1), tvos(12.1));
+
 @end
 
 
diff -ruN /Applications/Xcode101-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSNNGraphNodes.h /Applications/Xcode101-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSNNGraphNodes.h
--- /Applications/Xcode101-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSNNGraphNodes.h	2018-09-13 14:31:38.000000000 -0400
+++ /Applications/Xcode101-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSNNGraphNodes.h	2018-09-15 03:38:50.000000000 -0400
@@ -37,6 +37,7 @@
 #include <MPSCore/MPSState.h>
 #include <MPSNeuralNetwork/MPSNeuralNetworkTypes.h>
 #include <MPSNeuralNetwork/MPSCNNNeuronType.h>
+#include <MPSNeuralNetwork/MPSCNNMath.h>
 
 #pragma mark -
 #pragma mark Base Classes
@@ -1241,6 +1242,97 @@
 
 
 #pragma mark -
+#pragma mark Reduction Nodes
+
+MPS_CLASS_AVAILABLE_STARTING( macos(10.14.1), ios(12.1), tvos(12.1))
+/*! @abstract  A node for a unary MPSNNReduce node.
+ *  @discussion This is an abstract base class that does not correspond with any
+ *              particular MPSCNNKernel. Please make one of the MPSNNReduction
+ *              subclasses instead. */
+@interface MPSNNUnaryReductionNode : MPSNNFilterNode
+
+/*! @abstract   The clip rectangle to apply to the source image.
+ */
+@property (readwrite, nonatomic) MTLRegion clipRectSource;
+
+/*! @abstract   Create an autoreleased node representing an MPS reduction kernel.
+ *  @param      sourceNode              The MPSNNImageNode representing the source MPSImage for the filter
+ *  @return     A new MPSNNFilter node for an MPS reduction kernel.
+ */
++(nonnull instancetype) nodeWithSource: (MPSNNImageNode * __nonnull) sourceNode;
+
+/*! @abstract   Init a node representing an MPS reduction kernel.
+ *  @param      sourceNode              The MPSNNImageNode representing the source MPSImage for the filter
+ *  @return     A new MPSNNFilter node for an MPS reduction kernel.
+ */
+-(nonnull instancetype) initWithSource: (MPSNNImageNode * __nonnull) sourceNode;
+@end    // MPSNNUnaryReductionNode
+
+MPS_CLASS_AVAILABLE_STARTING( macos(10.14.1), ios(12.1), tvos(12.1))
+@interface MPSNNReductionRowMinNode : MPSNNUnaryReductionNode
+@end    // MPSNNReductionRowMinNode
+
+MPS_CLASS_AVAILABLE_STARTING( macos(10.14.1), ios(12.1), tvos(12.1))
+@interface MPSNNReductionColumnMinNode : MPSNNUnaryReductionNode
+@end    // MPSNNReductionColumnMinNode
+
+MPS_CLASS_AVAILABLE_STARTING( macos(10.14.1), ios(12.1), tvos(12.1))
+@interface MPSNNReductionFeatureChannelsMinNode : MPSNNUnaryReductionNode
+@end    // MPSNNReductionFeatureChannelsMinNode
+
+MPS_CLASS_AVAILABLE_STARTING( macos(10.14.1), ios(12.1), tvos(12.1))
+@interface MPSNNReductionFeatureChannelsArgumentMinNode : MPSNNUnaryReductionNode
+@end    // MPSNNReductionFeatureChannelsArgumentMinNode
+
+MPS_CLASS_AVAILABLE_STARTING( macos(10.14.1), ios(12.1), tvos(12.1))
+@interface MPSNNReductionRowMaxNode : MPSNNUnaryReductionNode
+@end    // MPSNNReductionRowMaxNode
+
+MPS_CLASS_AVAILABLE_STARTING( macos(10.14.1), ios(12.1), tvos(12.1))
+@interface MPSNNReductionColumnMaxNode : MPSNNUnaryReductionNode
+@end    // MPSNNReductionColumnMaxNode
+
+MPS_CLASS_AVAILABLE_STARTING( macos(10.14.1), ios(12.1), tvos(12.1))
+@interface MPSNNReductionFeatureChannelsMaxNode : MPSNNUnaryReductionNode
+@end    // MPSNNReductionFeatureChannelsMaxNode
+
+MPS_CLASS_AVAILABLE_STARTING( macos(10.14.1), ios(12.1), tvos(12.1))
+@interface MPSNNReductionFeatureChannelsArgumentMaxNode : MPSNNUnaryReductionNode
+@end    // MPSNNReductionFeatureChannelsArgumentMaxNode
+
+MPS_CLASS_AVAILABLE_STARTING( macos(10.14.1), ios(12.1), tvos(12.1))
+@interface MPSNNReductionRowMeanNode : MPSNNUnaryReductionNode
+@end    // MPSNNReductionRowMeanNode
+
+MPS_CLASS_AVAILABLE_STARTING( macos(10.14.1), ios(12.1), tvos(12.1))
+@interface MPSNNReductionColumnMeanNode : MPSNNUnaryReductionNode
+@end    // MPSNNReductionColumnMeanNode
+
+MPS_CLASS_AVAILABLE_STARTING( macos(10.14.1), ios(12.1), tvos(12.1))
+@interface MPSNNReductionFeatureChannelsMeanNode : MPSNNUnaryReductionNode
+@end    // MPSNNReductionFeatureChannelsMeanNode
+
+MPS_CLASS_AVAILABLE_STARTING( macos(10.14.1), ios(12.1), tvos(12.1))
+@interface MPSNNReductionSpatialMeanNode : MPSNNUnaryReductionNode
+@end    // MPSNNReductionSpatialMeanNode
+
+MPS_CLASS_AVAILABLE_STARTING( macos(10.14.1), ios(12.1), tvos(12.1))
+@interface MPSNNReductionRowSumNode : MPSNNUnaryReductionNode
+@end    // MPSNNReductionRowSumNode
+
+MPS_CLASS_AVAILABLE_STARTING( macos(10.14.1), ios(12.1), tvos(12.1))
+@interface MPSNNReductionColumnSumNode : MPSNNUnaryReductionNode
+@end    // MPSNNReductionColumnSumNode
+
+MPS_CLASS_AVAILABLE_STARTING( macos(10.14.1), ios(12.1), tvos(12.1))
+@interface MPSNNReductionFeatureChannelsSumNode : MPSNNUnaryReductionNode
+
+/*! @abstract   A scale factor to apply to each feature channel sum.
+ */
+@property (readwrite, nonatomic) float weight;
+@end    // MPSNNReductionFeatureChannelsSumNode
+
+#pragma mark -
 #pragma mark Pooling Nodes
 
 MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(11.0), tvos(11.0))
@@ -1942,6 +2034,18 @@
 @interface MPSNNDivisionNode : MPSNNBinaryArithmeticNode
 @end
 
+MPS_CLASS_AVAILABLE_STARTING( macos(10.14.1), ios(12.1), tvos(12.1))
+/*! @abstract returns elementwise comparison of left and right */
+@interface MPSNNComparisonNode : MPSNNBinaryArithmeticNode
+
+/*! @property   comparisonType
+ *  @abstract   The comparison type to set on the underlying kernel.  Defaults
+ *              to MPSNNComparisonTypeEqual.
+ */
+@property (readwrite, nonatomic) MPSNNComparisonType   comparisonType;
+
+@end
+
 #pragma mark -
 #pragma mark Arithmetic Gradient
 
@@ -2262,6 +2366,145 @@
 
 @end
 
+MPS_CLASS_AVAILABLE_STARTING( macos(10.14.1), ios(12.1), tvos(12.1))
+/*! @abstract  A node for a MPSNNReshape kernel */
+@interface MPSNNReshapeNode : MPSNNFilterNode
+
+/*! @abstract   Init a node representing a autoreleased MPSNNReshape kernel
+ *  @param      source                  The MPSNNImageNode representing the source MPSImage for the filter
+ *  @param      resultWidth             The width of the reshaped image.
+ *  @param      resultHeight            The height of the reshaped image.
+ *  @param      resultFeatureChannels   The number of feature channels in the reshaped image.
+ *  @return     A new MPSNNFilter node for a MPSNNReshape kernel.
+ */
++(nonnull instancetype) nodeWithSource: (MPSNNImageNode * __nonnull) source
+                           resultWidth: (NSUInteger) resultWidth
+                          resultHeight: (NSUInteger) resultHeight
+                 resultFeatureChannels: (NSUInteger) resultFeatureChannels;
+
+/*! @abstract   Init a node representing a MPSNNReshape kernel
+ *  @param      source                  The MPSNNImageNode representing the source MPSImage for the filter
+ *  @param      resultWidth             The width of the reshaped image.
+ *  @param      resultHeight            The height of the reshaped image.
+ *  @param      resultFeatureChannels   The number of feature channels in the reshaped image.
+ *  @return     A new MPSNNFilter node for a MPSNNReshape kernel.
+ */
+-(nonnull instancetype) initWithSource: (MPSNNImageNode * __nonnull) source
+                           resultWidth: (NSUInteger) resultWidth
+                          resultHeight: (NSUInteger) resultHeight
+                 resultFeatureChannels: (NSUInteger) resultFeatureChannels;
+@end
+
+MPS_CLASS_AVAILABLE_STARTING(macos(10.14.1), ios(12.1), tvos(12.1))
+@interface MPSNNReshapeGradientNode : MPSNNGradientFilterNode
+/*! @abstract   A node to represent the gradient of a reshape node.
+ *  @param sourceGradient   The input gradient from the 'downstream' gradient filter.
+ *  @param sourceImage      The input image from the forward reshape node.
+ *  @return  A MPSNNReshapeGradientNode    */
++(nonnull instancetype) nodeWithSourceGradient: (MPSNNImageNode*__nonnull) sourceGradient
+                                   sourceImage: (MPSNNImageNode*__nonnull) sourceImage
+                                 gradientState: (MPSNNGradientStateNode*__nonnull) gradientState;
+
+/*! @abstract   A node to represent the gradient of a reshape node.
+ *  @param sourceGradient   The input gradient from the 'downstream' gradient filter.
+ *  @param sourceImage      The input image from the forward reshape node.
+ *  @return  A MPSCNNConvolutionGradientNode    */
+-(nonnull instancetype) initWithSourceGradient: (MPSNNImageNode*__nonnull) sourceGradient
+                                   sourceImage: (MPSNNImageNode*__nonnull) sourceImage
+                                 gradientState: (MPSNNGradientStateNode*__nonnull) gradientState;
+@end
+
+MPS_CLASS_AVAILABLE_STARTING(macos(10.14.1), ios(12.1), tvos(12.1))
+@interface MPSNNReductionSpatialMeanGradientNode : MPSNNGradientFilterNode
+/*! @abstract   A node to represent the gradient of a spatial mean reduction node.
+ *  @param sourceGradient   The input gradient from the 'downstream' gradient filter.
+ *  @param sourceImage      The input image from the forward spatial mean reduction node.
+ *  @return  A MPSNNReductionSpatialMeanGradientNode    */
++(nonnull instancetype) nodeWithSourceGradient: (MPSNNImageNode*__nonnull) sourceGradient
+                                   sourceImage: (MPSNNImageNode*__nonnull) sourceImage
+                                 gradientState: (MPSNNGradientStateNode*__nonnull) gradientState;
+
+/*! @abstract   A node to represent the gradient of a spatial mean reduction node.
+ *  @param sourceGradient   The input gradient from the 'downstream' gradient filter.
+ *  @param sourceImage      The input image from the forward spatial mean reduction node.
+ *  @return  A MPSNNReductionSpatialMeanGradientNode    */
+-(nonnull instancetype) initWithSourceGradient: (MPSNNImageNode*__nonnull) sourceGradient
+                                   sourceImage: (MPSNNImageNode*__nonnull) sourceImage
+                                 gradientState: (MPSNNGradientStateNode*__nonnull) gradientState;
+@end
+
+
+MPS_CLASS_AVAILABLE_STARTING( macos(10.14.1), ios(12.1), tvos(12.1))
+/*!  @class         MPSNNPadNode
+ *   @abstract      A node for a MPSNNPad kernel
+ *   @discussion    You should not use this node to zero pad your data in the XY-plane.
+ *                  This node copies the input image and therefore should only be used in
+ *                  special circumstances where the normal padding operation, defined for most
+ *                  filters and nodes through @ref MPSNNPadding, cannot achieve the necessary padding.
+ *                  Therefore use this node only when you need one of the special edge modes:
+ *                  @ref MPSImageEdgeModeConstant, @ref MPSImageEdgeModeMirror,
+ *                  @ref MPSImageEdgeModeMirrorWithEdge or, if you need padding in the
+ *                  feature-channel dimesion.
+ *                  In other cases use to @ref MPSNNPadding to get best performance.
+ */
+@interface MPSNNPadNode : MPSNNFilterNode
+
+/*! @property   fillValue
+ *  @abstract   Determines the constant value to apply when using @ref MPSImageEdgeModeConstant. Default: 0.0f.
+ */
+@property(readwrite, nonatomic) float               fillValue;
+
+/*! @abstract   Init a node representing a autoreleased MPSNNPad kernel
+ *  @param      source                  The MPSNNImageNode representing the source MPSImage for the filter
+ *  @param      paddingSizeBefore       The amount of padding to apply before the image in each dimension.
+ *  @param      paddingSizeAfter        The amount of padding to apply after the image in each dimension.
+ *  @param      edgeMode                The @ref MPSImageEdgeMode for the padding node - Note that for now
+ *                                      the pad-node and its gradient are the only nodes that support
+ *                                      the extended edge-modes, ie. the ones beyond MPSImageEdgeModeClamp.
+ *  @return     A new MPSNNFilter node for a MPSNNPad kernel.
+ */
++(nonnull instancetype) nodeWithSource: (MPSNNImageNode * __nonnull) source
+                     paddingSizeBefore: (MPSImageCoordinate) paddingSizeBefore
+                      paddingSizeAfter: (MPSImageCoordinate) paddingSizeAfter
+                              edgeMode: (MPSImageEdgeMode) edgeMode;
+
+/*! @abstract   Init a node representing a MPSNNPad kernel
+ *  @param      source                  The MPSNNImageNode representing the source MPSImage for the filter
+ *  @param      paddingSizeBefore       The amount of padding to apply before the image in each dimension.
+ *  @param      paddingSizeAfter        The amount of padding to apply after the image in each dimension.
+ *  @param      edgeMode                The @ref MPSImageEdgeMode for the padding node - Note that for now
+ *                                      the pad-node and its gradient are the only nodes that support
+ *                                      the extended edge-modes, ie. the ones beyond MPSImageEdgeModeClamp.
+ *  @return     A new MPSNNFilter node for a MPSNNPad kernel.
+ */
+-(nonnull instancetype) initWithSource: (MPSNNImageNode * __nonnull) source
+                     paddingSizeBefore: (MPSImageCoordinate) paddingSizeBefore
+                      paddingSizeAfter: (MPSImageCoordinate) paddingSizeAfter
+                              edgeMode: (MPSImageEdgeMode) edgeMode;
+@end
+
+MPS_CLASS_AVAILABLE_STARTING(macos(10.14.1), ios(12.1), tvos(12.1))
+@interface MPSNNPadGradientNode : MPSNNGradientFilterNode
+/*! @abstract   A node to represent the gradient of a padding node.
+ *  @param      sourceGradient   The input gradient from the 'downstream' gradient filter.
+ *  @param      sourceImage      The input image from the forward padding node.
+ *  @return     A MPSNNPadGradientNode    */
++(nonnull instancetype) nodeWithSourceGradient: (MPSNNImageNode * __nonnull) sourceGradient
+                                   sourceImage: (MPSNNImageNode * __nonnull) sourceImage
+                                 gradientState: (MPSNNGradientStateNode * __nonnull) gradientState;
+
+/*! @abstract   A node to represent the gradient of a padding node.
+ *  @param      sourceGradient   The input gradient from the 'downstream' gradient filter.
+ *  @param      sourceImage      The input image from the forward reshape node.
+ *  @return     A MPSNNPadGradientNode    */
+-(nonnull instancetype) initWithSourceGradient: (MPSNNImageNode * __nonnull) sourceGradient
+                                   sourceImage: (MPSNNImageNode * __nonnull) sourceImage
+                                 gradientState: (MPSNNGradientStateNode * __nonnull) gradientState;
+@end
+
+
+
+
 
 MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(11.0), tvos(11.0))
 /*! Node representing a MPSCNNSoftMax kernel */
diff -ruN /Applications/Xcode101-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSNNReshape.h /Applications/Xcode101-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSNNReshape.h
--- /Applications/Xcode101-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSNNReshape.h	2018-09-13 14:31:38.000000000 -0400
+++ /Applications/Xcode101-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSNNReshape.h	2018-09-28 12:06:20.000000000 -0400
@@ -39,10 +39,298 @@
 
 @end  /* MPSNNReshape_h */
 
+/*!
+ *  @class      MPSNNReshapeGradient
+ *  @dependency This depends on Metal.framework
+ *  @discussion The reshape gradient filter reshapes the incoming gradient into the dimensions
+ *              of the forward reshape kernel's source image.
+ *
+ */
+MPS_CLASS_AVAILABLE_STARTING( macos(10.14.1), ios(12.1), tvos(12.1))
+@interface MPSNNReshapeGradient : MPSCNNGradientKernel
+
+/*!
+ *  @abstract   Initializes a MPSNNReshapeGradient function
+ *  @param      device  The MTLDevice on which this filter will be used
+ *
+ *  @return     A valid MPSNNReshapeGradient object or nil, if failure.
+ */
+-(nonnull instancetype) initWithDevice: (nonnull id <MTLDevice>) device NS_DESIGNATED_INITIALIZER;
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
+@end    /* MPSNNReshapeGradient */
+
+
+
+
+
+/*
+ *  @class      MPSNNPad
+ *  @dependency This depends on Metal.framework
+ *  @abstract   Describes a padding operation
+ *  @discussion You should not use this filter to zero pad your data in the XY-plane.
+ *              This filter achieves padding by copying the input image and therefore should only be used in
+ *              special circumstances where the normal padding operation, defined for most filters through
+ *              @ref MPSNNPadding, cannot achieve the necessary padding. Therefore use this filter only when
+ *              you need one of the special edge modes: @ref MPSImageEdgeModeConstant,
+ *              @ref MPSImageEdgeModeMirror, @ref MPSImageEdgeModeMirrorWithEdge or, if you need padding in the
+ *              feature-channel dimesion.  In other cases use to @ref MPSNNPadding for best performance.
+ *              This kernel copies data from source MPSImage into the destination MPSImage allowing special padding
+ *              modes to be applied. It also enables easy to use arbitrary padding area sizes when used in conjuction
+ *              with @ref destinationImageDescriptorForSourceImages:sourceStates: function.
+ *              There are two main ways to control the amount of padding to be added in 'x' and 'y' image dimensions:
+ *                  - The first one involves passing in an existing MPSImage as the destination image
+ *              to the @ref MPSCNNKernel encode call, in which case the padding size in (x,y) plane
+ *              is defined by the user-specified @ref clipRect and @ref offset properties of the kernel.
+ *                  - In the second one the destination image size and @ref clipRect and @ref offset
+ *              properties of the kernel are automatically computed by calling
+ *              @ref destinationImageDescriptorForSourceImages:sourceStates: or the -encode calls that return the
+ *              resulting image from the left hand side of the call. In this case, the properties
+ *              @ref paddingSizeBefore and @ref paddingSizeAfter together with the source image
+ *              dimensions define the size of the destination image and set the correct @ref offset
+ *              and @ref clipRect properties to the filter.
+ *              Padding in the feature channel dimension is handled a bit differently: the amount of
+ *              padding is always determined by @ref paddingSizeBefore.channel and
+ *              @ref paddingSizeAfter.channel for this direction and the amount of feature channels
+ *              filled in the destination is determined by the number of active feature channels
+ *              determined by @ref sourceFeatureChannelOffset and @ref sourceFeatureChannelMaxCount and
+ *              the amount of padding to be added on each side of the source.
+ *
+ *              Example for feature channel indices:
+ *  @code
+ *                  paddingSizeBefore.channel = 2, paddingSizeAfter.channel = 3,
+ *                  sourceFeatureChannelOffset = 1, sourceFeatureChannelMaxCount = 3,
+ *                  destinationFeatureChannelOffset = 4.
+ *                  We get the following padding operation:
+ *
+ *              Source:
+ *                |-----------------------------|
+ *                | x0 | x1 | x2 | x3 | x4 | x5 |
+ *                |-----------------------------|
+ *              Destination:
+ *                |----------------------------------------------------------------|
+ *                | -  | -  | -  | -  | 0  | 0  | x1 | x2 | x3 | 0  | 0  | 0  | -  |
+ *                |----------------------------------------------------------------|
+ *
+ *              And with @ref edgeMode = MPSImageEdgeModeMirrorWithEdge:
+ *
+ *              Source:
+ *                |-----------------------------|
+ *                | x0 | x1 | x2 | x3 | x4 | x5 |
+ *                |-----------------------------|
+ *              Destination:
+ *                |----------------------------------------------------------------|
+ *                | -  | -  | -  | -  | x2 | x1 | x1 | x2 | x3 | x3 | x2 | x1 | -  |
+ *                |----------------------------------------------------------------|
+ *
+ *              Here the symbols '-' denote pixels not written by the kernel.
+ *
+ *              NOTE:   The 'channel' coordinate and size in sourceRegion can be
+ *                      set to other values than those with multiple of four channels,
+ *                      but the @ref destinationFeatureChannelOffset property must be multiple of
+ *                      four, which means that there are some limitations to what can be achieved
+ *                      with this filter alone.
+ *
+ *  @endcode
+ *              @NOTE:  MPSNNPad is currently the only filter that supports
+ *                      @ref MPSImageEdgeModeMirror, @ref MPSImageEdgeModeMirrorWithEdge and
+ *                      @ref MPSImageEdgeModeConstant.
+ *
+ */
+
+MPS_CLASS_AVAILABLE_STARTING(macos(10.14.1), ios(12.1), tvos(12.1))
+@interface MPSNNPad : MPSCNNKernel
+
+/*! @property   paddingSizeBefore
+ *  @abstract   This property is used for automatically sizing the destination image
+ *              for the function @ref destinationImageDescriptorForSourceImages:sourceStates:. Defines
+ *              how much padding to assign on the left, top and smaller feature channel indices
+ *              of the image. NOTE: the x and y coordinates of this property are only
+ *              used through @ref destinationImageDescriptorForSourceImages:sourceStates:, since
+ *              the clipRect and offset together define the padding sizes in those directions, but
+ *              the 'channel' size defines the amount of padding to be applied in the feature
+ *              channel dimension, before the feature channels starting from feature channel
+ *              index @ref sourceFeatureChannelOffset.
+ *              Default: { 0, 0, 0 }
+ */
+@property(readwrite, nonatomic) MPSImageCoordinate  paddingSizeBefore;
+
+/*! @property   paddingSizeAfter
+ *  @abstract   This property is used for automatically sizing the destination image
+ *              for the function @ref destinationImageDescriptorForSourceImages:sourceStates:. Defines
+ *              how much padding to assign on the right, bottom and higher feature channel indices
+ *              of the image. NOTE: the x and y coordinates of this property are only
+ *              used through @ref destinationImageDescriptorForSourceImages:sourceStates:, since
+ *              the clipRect and offset together define the padding sizes in those directions, but
+ *              the 'channel' size defines the amount of padding to be applied in the feature
+ *              channel dimension after source feature channel index determined by the sum of
+ *              @ref sourceFeatureChannelOffset and @ref sourceFeatureChannelMaxCount, naturally
+ *              clipped to fit the feature channels in the provided source image.
+ *              Default: { 0, 0, 0 }
+ */
+@property(readwrite, nonatomic) MPSImageCoordinate  paddingSizeAfter;
+
+
+/*! @property   fillValue
+ *  @abstract   Determines the constant value to apply when using @ref MPSImageEdgeModeConstant. Default: 0.0f.
+ *              NOTE: this value is ignored if the filter is initialized with a per-channel fill value
+ *              using @ref initWithDevice:paddingSizeBefore:paddingSizeAfter:fillValueArray:.
+ */
+@property(readwrite, nonatomic) float               fillValue;
+
+/*!
+ *  @abstract Initialize a MPSNNPad kernel
+ *  @param      device      The device the filter will run on.
+ *  @return     A valid MPSNNPad object or nil, if failure.
+ */
+
+-(nonnull instancetype) initWithDevice: (nonnull id <MTLDevice>) device;
+
+/*!
+ *  @abstract Initialize a MPSNNPad kernel
+ *  @param      device              The device the filter will run on
+ *  @param      paddingSizeBefore   The amount of padding to add before the source image - see details above.
+ *  @param      paddingSizeAfter    The amount of padding to add after the source image - see details above.
+ *  @return     A valid MPSNNPad object or nil, if failure.
+ */
+
+-(nonnull instancetype) initWithDevice: (nonnull id <MTLDevice>) device
+                     paddingSizeBefore: (MPSImageCoordinate) paddingSizeBefore
+                      paddingSizeAfter: (MPSImageCoordinate) paddingSizeAfter;
+/*!
+ *  @abstract Initialize a MPSNNPad kernel
+ *  @param      device              The device the filter will run on
+ *  @param      paddingSizeBefore   The amount of padding to add before the source image - see details above.
+ *  @param      paddingSizeAfter    The amount of padding to add after the source image - see details above.
+ *  @param      fillValueArray      A NSData containing a float array to use with @ref MPSImageEdgeModeConstant.
+ *                                  The first value of the array will correspond to the first feature channel
+ *                                  written out to the destination image and the number of float values in the
+ *                                  data must be at least as large as the number of feature channels written onto
+ *                                  the destination by the filter. Failing to pass a large enough array will
+ *                                  result in undefined behavior. Passing in nil is fine.
+ *  @return     A valid MPSNNPad object or nil, if failure.
+ */
+
+-(nonnull instancetype) initWithDevice: (nonnull id <MTLDevice>) device
+                     paddingSizeBefore: (MPSImageCoordinate) paddingSizeBefore
+                      paddingSizeAfter: (MPSImageCoordinate) paddingSizeAfter
+                        fillValueArray: (NSData* __nullable) fillValueArray
+NS_DESIGNATED_INITIALIZER;
+
+
+/*! @abstract   NSSecureCoding compatability
+ *  @discussion See @ref MPSKernel#initWithCoder.
+ *  @param      aDecoder    The NSCoder subclass with your serialized MPSNNPad
+ *  @param      device      The MTLDevice on which to make the MPSNNPad
+ *  @return     A new MPSNNPad object, or nil if failure.
+ */
+
+-(nullable instancetype) initWithCoder:(NSCoder * __nonnull)aDecoder
+                                device:(__nonnull id<MTLDevice>)device    NS_DESIGNATED_INITIALIZER;
+
+
+@end  /* MPSNNPad */
+
+
+/*!
+ *  @class      MPSNNPadGradient
+ *  @dependency This depends on Metal.framework
+ *  @discussion Computes the gradient for the @ref MPSNNPad layer.
+ *              Since the padding forward operation typically increases the size of the image, the gradient operation
+ *              decreases it. In case of zero or constant padding forward operation the gradient operation slices the
+ *              input gradient and in other edge modes the padded values copied in the forward operation are
+ *              summed together in the gradient operation.
+ *              For Example for the @ref MPSImageEdgeModeClamp the forward operation with offset = -2, destSize = 8
+ *              or @ref paddingSizeBefore = 2, @ref paddingSizeAfter = 3, sourceSize = 3:
+ *  @code
+ *              Source Image:
+ *                |--------------|
+ *                | x0 | x1 | x2 |
+ *                |--------------|
+ *              Destination Image:
+ *                |---------------------------------------|
+ *                | x0 | x0 | x0 | x1 | x2 | x2 | x2 | x2 |
+ *                |---------------------------------------|
+ *  @endcode
+ *              Then the gradient operation becomes:
+ *  @code
+ *              Source Gradient Image:
+ *                |---------------------------------------|
+ *                | d0 | d1 | d2 | d3 | d4 | d5 | d6 | d7 |
+ *                |---------------------------------------|
+ *              Destination Gradient Image:
+ *                |-----------------------------|
+ *                | d0+d1+d2 | d3 | d4+d5+d6+d7 |
+ *                |-----------------------------|
+ *  @endcode
+ *              Another example with @ref MPSImageEdgeModeMirror, the forward operation with offset = -4, destSize = 8
+ *              or @ref paddingSizeBefore = 4, @ref paddingSizeAfter = 1, sourceSize = 3:
+ *  @code
+ *              Source Image:
+ *                |--------------|
+ *                | x0 | x1 | x2 |
+ *                |--------------|
+ *              Destination Image:
+ *                |---------------------------------------|
+ *                | x0 | x1 | x2 | x1 | x0 | x1 | x2 | x1 |
+ *                |---------------------------------------|
+ *  @endcode
+ *              Then the gradient operation becomes:
+ *  @code
+ *              Source Gradient Image:
+ *                |---------------------------------------|
+ *                | d0 | d1 | d2 | d3 | d4 | d5 | d6 | d7 |
+ *                |---------------------------------------|
+ *              Destination Gradient Image:
+ *                |-----------------------------|
+ *                | d0+d4 | d1+d3+d5+d7 | d2+d6 |
+ *                |-----------------------------|
+ *  @endcode
+ *
+ *              NOTE: There are no channel fill-values to use with @ref MPSImageEdgeModeConstant
+ *              since the gradient values are independent of the constant of the forward pass.
+ *              NOTE: In case the forward pass defined a slice operation in feature channels then
+ *              the channels not read in the forward pass will be filled with zeros in the gradient pass.
+ */
+MPS_CLASS_AVAILABLE_STARTING( macos(10.14.1), ios(12.1), tvos(12.1))
+@interface MPSNNPadGradient : MPSCNNGradientKernel
+
+
+/*!
+ *  @abstract   Initializes a MPSNNPadGradient filter
+ *  @param      device  The MTLDevice on which this filter will be used
+ *
+ *  @return     A valid MPSNNPadGradient object or nil, if failure.
+ */
+-(nonnull instancetype) initWithDevice: (nonnull id <MTLDevice>) device NS_DESIGNATED_INITIALIZER;
+
+/*! @abstract   NSSecureCoding compatability
+ *  @discussion See @ref MPSKernel#initWithCoder.
+ *  @param      aDecoder    The NSCoder subclass with your serialized MPSNNPadGradient.
+ *  @param      device      The MTLDevice on which to make the MPSNNPadGradient.
+ *  @return     A new MPSNNPadGradient object, or nil if failure.
+ */
+-(nullable instancetype) initWithCoder:(NSCoder * __nonnull)aDecoder
+                                device:(nonnull id <MTLDevice>) device NS_DESIGNATED_INITIALIZER;
+
+@end    /* MPSNNPadGradient */
+
+
 
 #ifdef __cplusplus
 }
 #endif
 
 #endif /* MPSNNReshape_h */
-

```