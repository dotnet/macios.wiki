# MLCompute.framework
https://github.com/xamarin/xamarin-macios/pull/9208

``` diff
diff -ruN /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCBatchNormalizationLayer.h /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCBatchNormalizationLayer.h
--- /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCBatchNormalizationLayer.h	2020-06-18 10:47:02.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCBatchNormalizationLayer.h	2020-07-01 15:08:37.000000000 -0400
@@ -71,11 +71,12 @@
 @property (readonly, nonatomic) float momentum;
 
 /*! @abstract   Create a batch normalization layer
-    @param      mean                              The mean tensor
-    @param      variance                     The variance tensor
-    @param      beta                              The beta tensor
-    @param      gamma                            The gamma tensor
-    @param      varianceEpsilon    The  epslion value
+    @param featureChannelCount The number of feature channels
+    @param mean The mean tensor
+    @param variance The variance tensor
+    @param beta The beta tensor
+    @param gamma The gamma tensor
+    @param varianceEpsilon The  epslion value
     @return     A new batch normalization layer.
  */
 + (instancetype _Nullable)layerWithFeatureChannelCount:(NSUInteger)featureChannelCount
@@ -86,13 +87,14 @@
                                        varianceEpsilon:(float)varianceEpsilon;
 
 /*! @abstract   Create a batch normalization layer
-    @param      mean                              The mean tensor
-    @param      variance                     The variance tensor
-    @param      beta                              The beta tensor
-    @param      gamma                            The gamma tensor
-    @param      varianceEpsilon    The  epslion value
-    @param      momentum                     The  momentum value for the running mean and variance computation
-    @return     A new batch normalization layer.
+    @param featureChannelCount The number of feature channels
+    @param mean The mean tensor
+    @param variance The variance tensor
+    @param beta The beta tensor
+    @param gamma The gamma tensor
+    @param varianceEpsilon The  epslion value
+    @param momentum The  momentum value for the running mean and variance computation
+    @return A new batch normalization layer.
  */
 + (instancetype _Nullable)layerWithFeatureChannelCount:(NSUInteger)featureChannelCount
                                                   mean:(MLCTensor *)mean
diff -ruN /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCEmbeddingDescriptor.h /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCEmbeddingDescriptor.h
--- /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCEmbeddingDescriptor.h	2020-06-18 10:47:02.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCEmbeddingDescriptor.h	2020-07-01 15:08:37.000000000 -0400
@@ -13,7 +13,7 @@
 NS_ASSUME_NONNULL_BEGIN
 
 /*! @class      MLCEmbeddingDescriptor
- @discussion The MLCEmbeddingDescriptor specifies an embedding layer descriptor
+    @discussion The MLCEmbeddingDescriptor specifies an embedding layer descriptor
  */
 MLCOMPUTE_CLASS_AVAILABLE_STARTING(macos(10.16), ios(14.0), tvos(14.0))
 @interface MLCEmbeddingDescriptor : NSObject <NSCopying>
@@ -27,12 +27,12 @@
 @property (readonly, nonatomic) NSNumber *embeddingCount NS_REFINED_FOR_SWIFT;
 
 /*! @property   embeddingDimension
- *  @abstract   An unsigned int, the dimension of embedding vectors
+ *  @abstract   The dimension of embedding vectors
  */
 @property (readonly, nonatomic) NSNumber *embeddingDimension NS_REFINED_FOR_SWIFT;
 
 /*! @property   paddingIndex
- *  @abstract   An unsigned int, if set, initializes the embedding vector at paddingIndex to zero, which will not be updated in gradient pass either, Default=nil
+ *  @abstract   If set, the embedding vector at paddingIndex is initialized with zero and will not be updated in gradient pass, Default=nil
  */
 @property (readonly, nonatomic) NSNumber * _Nullable paddingIndex NS_REFINED_FOR_SWIFT;
 
diff -ruN /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCEmbeddingLayer.h /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCEmbeddingLayer.h
--- /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCEmbeddingLayer.h	2020-06-18 10:47:02.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCEmbeddingLayer.h	2020-07-01 15:08:37.000000000 -0400
@@ -9,11 +9,16 @@
 #import <MLCompute/MLCLayer.h>
 
 @class MLCEmbeddingDescriptor;
+@class MLCTensorParameter;
 
 NS_ASSUME_NONNULL_BEGIN
 
 /*! @class      MLCEmbeddingLayer
  *  @abstract   An embedding layer which stores the words embedding
+ *  @discussion For details refer to: https://pytorch.org/docs/stable/nn.html#embedding
+ *              Only supported on CPU and can only be used as the first layer in a graph. If needs to be used with another graph compiled for a GPU device,
+ *              a second graph containing the embedding layer can be created first. The result of this layer can then be fed as an input to the second graph
+ *              and respectively the gradient result of the first layer of the second graph can be passed to this graph for weight update.
  */
 MLCOMPUTE_CLASS_AVAILABLE_STARTING(macos(10.16), ios(14.0), tvos(14.0))
 @interface MLCEmbeddingLayer : MLCLayer
@@ -25,6 +30,10 @@
  */
 @property (readonly, nonatomic, retain) MLCTensor *weights;
 
+/*! @property   weightsParameter
+    @abstract   The weights tensor parameter used for optimizer update
+ */
+@property (readonly, nonatomic, retain) MLCTensorParameter *weightsParameter;
 
 + (instancetype)layerWithDescriptor:(MLCEmbeddingDescriptor *)descriptor
                             weights:(MLCTensor *)weights;
diff -ruN /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCFullyConnectedLayer.h /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCFullyConnectedLayer.h
--- /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCFullyConnectedLayer.h	2020-06-18 10:47:03.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCFullyConnectedLayer.h	2020-07-01 15:08:37.000000000 -0400
@@ -20,6 +20,8 @@
 
 /*! @class      MLCFullyConnectedLayer
     @abstract   A fully connected layer a.k.a a dense layer
+    @discussion For C:input feature channel, C':output feature channel, the layer maps (*,C) --> (*,C') where * can be 1, 2 or 3 dimesnion.
+                There is an exception for the case of (N,C,1,1) which gets mapped to (N,C',1,1).
  */
 MLCOMPUTE_CLASS_AVAILABLE_STARTING(macos(10.16), ios(14.0), tvos(14.0))
 @interface MLCFullyConnectedLayer : MLCLayer
diff -ruN /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCGraph.h /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCGraph.h
--- /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCGraph.h	2020-06-18 10:47:03.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCGraph.h	2020-07-01 15:13:52.000000000 -0400
@@ -148,6 +148,18 @@
                batchSize:(NSUInteger)batchSize
              synchronous:(BOOL)synchronous;
 
+/*! @abstract   Get the source tensors for a layer in the training graph
+    @param      layer   A layer in the training graph
+    @return     A list of tensors
+ */
+- (NSArray<MLCTensor *> *)sourceTensorsForLayer:(MLCLayer *)layer;
+
+/*! @abstract   Get the result tensors for a layer in the training graph
+    @param      layer   A layer in the training graph
+    @return     A list of tensors
+ */
+- (NSArray<MLCTensor *> *)resultTensorsForLayer:(MLCLayer *)layer;
+
 @end
 
 NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCInferenceGraph.h /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCInferenceGraph.h
--- /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCInferenceGraph.h	2020-06-18 10:47:03.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCInferenceGraph.h	2020-07-01 15:08:37.000000000 -0400
@@ -83,18 +83,6 @@
 - (BOOL)linkWithGraphs:(NSArray<MLCInferenceGraph *> * _Nullable)graphs
     NS_SWIFT_NAME(link(with:));
 
-/*! @abstract   Get the source tensors for a layer in the inference graph
-    @param      layer   A layer in the inference graph
-    @return     A list of tensors
- */
-- (NSArray<MLCTensor *> *)sourceTensorsForLayer:(MLCLayer *)layer;
-
-/*! @abstract   Get the result tensors for a layer in the inference graph
-    @param      layer   A layer in the inference graph
-    @return     A list of tensors
-*/
-- (NSArray<MLCTensor *> *)resultTensorsForLayer:(MLCLayer *)layer;
-
 /*! @abstract   Execute the inference graph with given input data
     @discussion Execute the inference graph given input data.
                 For variable length sequences for LSTMs/RNNs use the key "sortedSequenceLengths" and pass in MLCTensorData of the
@@ -103,7 +91,7 @@
                 If MLCExecutionOptionsSynchronous is specified in 'options', this method returns after the graph has been executed.
                 Otherwise, this method returns after the graph has been queued for execution.  The completion handler  is called after the graph has finished execution.
     @param      inputsData                       The data objects to use for inputs
-    @param      batchSize                         The batch size to use
+    @param      batchSize                         The batch size to use.  For a graph where batch size changes between layers this value must be 0.
     @param      options                             The execution options
     @param      completionHandler       The completion handler
     @return     A boolean indicating success or failure
@@ -123,9 +111,9 @@
                 Otherwise, this method returns after the graph has been queued for execution.  The completion handler  is called after the graph has finished execution.
     @param      inputsData                       The data objects to use for inputs
     @param      outputsData                     The data objects to use for outputs
-    @param      batchSize                         The batch size to use
+    @param      batchSize                         The batch size to use.  For a graph where batch size changes between layers this value must be 0.
     @param      options                             The execution options
-    @param      completionHandler       The completeion handler
+    @param      completionHandler       The completion handler
     @return     A boolean indicating success or failure
 */
 - (BOOL)executeWithInputsData:(NSDictionary<NSString *, MLCTensorData *> *)inputsData
@@ -146,9 +134,9 @@
     @param      inputsData                       The data objects to use for inputs
     @param      lossLabelsData              The data objects to use for loss labels
     @param      lossLabelWeightsData The data objects to use for loss label weights
-    @param      batchSize                         The batch size to use
+    @param      batchSize                         The batch size to use.  For a graph where batch size changes between layers this value must be 0.
     @param      options                             The execution options
-    @param      completionHandler       The completeion handler
+    @param      completionHandler       The completion handler
     @return     A boolean indicating success or failure
 */
 - (BOOL)executeWithInputsData:(NSDictionary<NSString *, MLCTensorData *> *)inputsData
@@ -171,9 +159,9 @@
     @param      lossLabelsData              The data objects to use for loss labels
     @param      lossLabelWeightsData The data objects to use for loss label weights
     @param      outputsData                     The data objects to use for outputs
-    @param      batchSize                         The batch size to use
+    @param      batchSize                         The batch size to use.  For a graph where batch size changes between layers this value must be 0.
     @param      options                             The execution options
-    @param      completionHandler       The completeion handler
+    @param      completionHandler       The completion handler
     @return     A boolean indicating success or failure
 */
 - (BOOL)executeWithInputsData:(NSDictionary<NSString *, MLCTensorData *> *)inputsData
diff -ruN /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCInstanceNormalizationLayer.h /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCInstanceNormalizationLayer.h
--- /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCInstanceNormalizationLayer.h	2020-06-18 10:47:03.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCInstanceNormalizationLayer.h	2020-07-01 15:08:37.000000000 -0400
@@ -61,10 +61,11 @@
 @property (readonly, nonatomic) float momentum;
 
 /*! @abstract   Create an instance normalization layer
-    @param      beta                              The beta tensor
-    @param      gamma                            The gamma tensor
-    @param      varianceEpsilon    The  epslion value
-    @return     A new instance normalization layer.
+    @param featureChannelCount The number of feature channels
+    @param beta The beta tensor
+    @param gamma The gamma tensor
+    @param varianceEpsilon The  epslion value
+    @return A new instance normalization layer.
  */
 + (instancetype _Nullable)layerWithFeatureChannelCount:(NSUInteger)featureChannelCount
                                                   beta:(MLCTensor * _Nullable)beta
@@ -72,11 +73,12 @@
                                        varianceEpsilon:(float)varianceEpsilon;
 
 /*! @abstract   Create an instance normalization layer
-    @param      beta                              The beta tensor
-    @param      gamma                            The gamma tensor
-    @param      varianceEpsilon    The  epslion value
-    @param      momentum                     The  momentum value for the running mean and variance computation
-    @return     A new instance normalization layer.
+    @param featureChannelCount The number of feature channels
+    @param beta The beta tensor
+    @param gamma The gamma tensor
+    @param varianceEpsilon The  epslion value
+    @param momentum The  momentum value for the running mean and variance computation
+    @return A new instance normalization layer.
  */
 + (instancetype _Nullable)layerWithFeatureChannelCount:(NSUInteger)featureChannelCount
                                                   beta:(MLCTensor * _Nullable)beta
diff -ruN /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCLSTMDescriptor.h /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCLSTMDescriptor.h
--- /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCLSTMDescriptor.h	2020-06-18 10:47:03.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCLSTMDescriptor.h	2020-07-01 15:08:37.000000000 -0400
@@ -63,6 +63,14 @@
  */
 @property (readonly, nonatomic) float dropout;
 
+/*! @property   resultMode
+    @abstract   MLCLSTMResultModeOutput returns output data. MLCLSTMResultModeOutputAndStates returns
+                output data, last hidden state h_n, and last cell state c_n. Default MLCLSTMResultModeOutput.
+ */
+@property (readonly, nonatomic) MLCLSTMResultMode resultMode;
+
+
+
 /*! @abstract   Creates a LSTM descriptor with batchFirst = YES
     @param      inputSize The number of expected features in the input
     @param      hiddenSize The number of features in the hidden state
@@ -98,6 +106,15 @@
                         isBidirectional:(BOOL)isBidirectional
                                 dropout:(float)dropout;
 
++ (instancetype)descriptorWithInputSize:(NSUInteger)inputSize
+                             hiddenSize:(NSUInteger)hiddenSize
+                             layerCount:(NSUInteger)layerCount
+                             usesBiases:(BOOL)usesBiases
+                             batchFirst:(BOOL)batchFirst
+                        isBidirectional:(BOOL)isBidirectional
+                       returnsSequences:(BOOL)returnsSequences
+                                dropout:(float)dropout;
+
 /*! @abstract   Creates a LSTM descriptor.
  @param      inputSize The number of expected features in the input
  @param      hiddenSize The number of features in the hidden state
@@ -109,6 +126,8 @@
  @param      returnsSequences if YES return output for all sequences else return output only for the last sequences. Default: YES
  @param      dropout  If non-zero, introduces a dropout layer on the outputs of each LSTM layer except the last layer
  with dropout probability equal to dropout.
+ @param      resultMode expected result tensors. MLCLSTMResultModeOutput returns output data. MLCLSTMResultModeOutputAndStates returns
+             output data, last hidden state h_n, and last cell state c_n. Default: MLCLSTMResultModeOutput.
  @return     A valid MLCLSTMDescriptor object or nil, if failure.
  */
 + (instancetype)descriptorWithInputSize:(NSUInteger)inputSize
@@ -118,7 +137,8 @@
                              batchFirst:(BOOL)batchFirst
                         isBidirectional:(BOOL)isBidirectional
                        returnsSequences:(BOOL)returnsSequences
-                                dropout:(float)dropout;
+                                dropout:(float)dropout
+                             resultMode:(MLCLSTMResultMode)resultMode;
 
 @end
 
diff -ruN /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCMatMulDescriptor.h /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCMatMulDescriptor.h
--- /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCMatMulDescriptor.h	2020-06-18 10:47:03.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCMatMulDescriptor.h	2020-07-01 15:08:38.000000000 -0400
@@ -20,7 +20,7 @@
 + (instancetype)new NS_UNAVAILABLE;
 - (instancetype)init NS_UNAVAILABLE;
 
-/*! @brief a scalar to scale the result in C=alpha x A x B. Default = 1.0 */
+/*! @brief a scalar to scale the result in C=alpha x X x Y. Default = 1.0 */
 @property (readonly, nonatomic) float alpha;
 
 /*! @brief if true, transposes the last two dimensions of X. Default = False */
@@ -31,7 +31,7 @@
 
 
 /*! @abstract   A matrix multiplication layer descriptor
- *  @param      alpha  a scalar to scale the left hand side, C = alpha x A x B
+ *  @param      alpha  a scalar to scale the left hand side, C = alpha x X x Y
  *  @param      transposesX  if true, transposes the last two dimensions of X
  *  @param      transposesY  if true, transposes the last two dimensions of Y
  *  @return     A new matrix multiplication layer descriptor
diff -ruN /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCOptimizer.h /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCOptimizer.h
--- /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCOptimizer.h	2020-06-18 10:47:03.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCOptimizer.h	2020-07-01 15:08:37.000000000 -0400
@@ -38,12 +38,12 @@
 @property (readwrite, nonatomic) BOOL appliesGradientClipping;
 
 /*! @property   gradientClipMax
-    @abstract   The maximum graident value if gradient clipping is enabled before gradient is rescaled.
+    @abstract   The maximum gradient value if gradient clipping is enabled before gradient is rescaled.
  */
 @property (readonly, nonatomic) float gradientClipMax;
 
 /*! @property   gradientClipMin
-    @abstract   The minimum graident value if gradient clipping is enabled before gradient is rescaled.
+    @abstract   The minimum gradient value if gradient clipping is enabled before gradient is rescaled.
  */
 @property (readonly, nonatomic) float gradientClipMin;
 
@@ -60,12 +60,6 @@
 + (instancetype)new NS_UNAVAILABLE;
 - (instancetype)init NS_UNAVAILABLE;
 
-/*! @abstract   Initialization for the MLCOptimizerDescriptor object
-    @param      optimizerDescriptor        The optimizer descriptor
-    @return     A valid MLCOptimizerDescriptor object.
- */
-- (instancetype)initWithDescriptor:(MLCOptimizerDescriptor *)optimizerDescriptor;
-
 @end
 
 NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCOptimizerDescriptor.h /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCOptimizerDescriptor.h
--- /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCOptimizerDescriptor.h	2020-06-18 10:47:03.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCOptimizerDescriptor.h	2020-07-01 15:08:37.000000000 -0400
@@ -35,12 +35,12 @@
 @property (readonly, nonatomic) BOOL appliesGradientClipping;
 
 /*! @property   gradientClipMax
-    @abstract   The maximum graident value if gradient clipping is enabled before gradient is rescaled.
+    @abstract   The maximum gradient value if gradient clipping is enabled before gradient is rescaled.
  */
 @property (readonly, nonatomic) float gradientClipMax;
 
 /*! @property   gradientClipMin
-    @abstract   The minimum graident value if gradient clipping is enabled before gradient is rescaled.
+    @abstract   The minimum gradient value if gradient clipping is enabled before gradient is rescaled.
  */
 @property (readonly, nonatomic) float gradientClipMin;
 
@@ -70,8 +70,8 @@
     @param      learningRate                      The learning rate
     @param      gradientRescale                The gradient rescale value
     @param      appliesGradientClipping   Whether to apply gradient clipping
-    @param      gradientClipMax                The gradient rescale value
-    @param      gradientClipMin                The gradient rescale value
+    @param      gradientClipMax                The maximum gradient value to be used with gradient clipping
+    @param      gradientClipMin                The minimum gradient value to be used with gradient clipping
     @param      regularizationType          The regularization type
     @param      regularizationScale        The regularization scale
     @return     A new MLCOptimizerDescriptor object.
diff -ruN /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCPoolingDescriptor.h /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCPoolingDescriptor.h
--- /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCPoolingDescriptor.h	2020-06-18 10:47:03.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCPoolingDescriptor.h	2020-07-01 15:13:52.000000000 -0400
@@ -59,12 +59,12 @@
 @property (readonly, nonatomic) MLCPaddingPolicy paddingPolicy NS_REFINED_FOR_SWIFT;
 
 /*! @property   paddingSizeInX
-    @abstract   The pooling size in x (left and right) to use if paddingPolicy is MLCPaddingPolicyUsePaddingSize
+    @abstract   The padding size in x (left and right) to use if paddingPolicy is MLCPaddingPolicyUsePaddingSize
  */
 @property (readonly, nonatomic) NSUInteger paddingSizeInX NS_REFINED_FOR_SWIFT;
 
 /*! @property   paddingSizeInY
-    @abstract   The pooling size in y (top and bottom) to use if paddingPolicy is MLCPaddingPolicyUsePaddingSize
+    @abstract   The padding size in y (top and bottom) to use if paddingPolicy is MLCPaddingPolicyUsePaddingSize
  */
 @property (readonly, nonatomic) NSUInteger paddingSizeInY NS_REFINED_FOR_SWIFT;
 
diff -ruN /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCSGDOptimizer.h /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCSGDOptimizer.h
--- /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCSGDOptimizer.h	2020-06-18 10:47:02.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCSGDOptimizer.h	2020-07-01 15:08:37.000000000 -0400
@@ -28,15 +28,21 @@
     @abstract   A boolean that specifies whether to apply nesterov momentum or not.
     @discussion The default is false.
  */
-@property (readonly, nonatomic) BOOL usesNestrovMomentum;
+@property (readonly, nonatomic) BOOL usesNestrovMomentum
+    API_DEPRECATED("Please use -usesNesterovMomentum instead", macos(10.16, 10.16), ios(14.0, 14.0), tvos(14.0, 14.0));
 
-/*! @abstract   Create a MLCSGDOptimizer object with defaults
+/*! @property   usesNesterovMomentum
+    @abstract   A boolean that specifies whether to apply nesterov momentum or not.
+    @discussion The default is false.
+ */
+@property (readonly, nonatomic) BOOL usesNesterovMomentum;
+
+/*! @abstract   Create an MLCSGDOptimizer object with defaults
     @return     A new MLCSGDOptimizer object.
  */
-+ (instancetype)optimizerWithDescriptor:(MLCOptimizerDescriptor *)optimizerDescriptor
-  NS_SWIFT_NAME(init(descriptor:));
++ (instancetype)optimizerWithDescriptor:(MLCOptimizerDescriptor *)optimizerDescriptor;
 
-/*! @abstract   Create a MLCSGDOptimizer object
+/*! @abstract   Create an MLCSGDOptimizer object
     @param      optimizerDescriptor    The optimizer descriptor object
     @param      momentumScale                 The momentum scale
     @param      usesNestrovMomentum      A boolean to enable / disable nesterov momentum
@@ -44,7 +50,19 @@
  */
 + (instancetype)optimizerWithDescriptor:(MLCOptimizerDescriptor *)optimizerDescriptor
                           momentumScale:(float)momentumScale
-                    usesNestrovMomentum:(BOOL)usesNestrovMomentum;
+                    usesNestrovMomentum:(BOOL)usesNestrovMomentum
+    API_DEPRECATED("Please use +optimizerWithDescriptor:momentumScale:usesNesterovMomentum: instead",
+                   macos(10.16, 10.16), ios(14.0, 14.0), tvos(14.0, 14.0));
+
+/*! @abstract   Create an MLCSGDOptimizer object
+    @param      optimizerDescriptor    The optimizer descriptor object
+    @param      momentumScale                 The momentum scale
+    @param      usesNesterovMomentum      A boolean to enable / disable nesterov momentum
+    @return     A new MLCSGDOptimizer object.
+ */
++ (instancetype)optimizerWithDescriptor:(MLCOptimizerDescriptor *)optimizerDescriptor
+                          momentumScale:(float)momentumScale
+                    usesNesterovMomentum:(BOOL)usesNesterovMomentum;
 
 @end
 
diff -ruN /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCSliceLayer.h /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCSliceLayer.h
--- /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCSliceLayer.h	2020-06-18 10:47:02.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCSliceLayer.h	2020-07-01 15:08:37.000000000 -0400
@@ -13,13 +13,25 @@
 
 /*! @abstract   Slice layer is used to slice a given source.
  *  @discussion Slicing should not decrease the tensor dimension.
- *  The start, end and stride vectors must be of the same size equal to the source tensor dimension. Only positive stride is supported.
+ *              The start, end and stride vectors must have the same number of dimension as the source tensor.
+ *              Only positive stride is supported. Slice on batch dimension is not supported.
  */
 MLCOMPUTE_CLASS_AVAILABLE_STARTING(macos(10.16), ios(14.0), tvos(14.0))
 @interface MLCSliceLayer : MLCLayer
 
+/*! @property   start
+    @abstract   A vector of length equal to that of source. The element at index i specifies the beginning of slice in dimension i.
+ */
 @property (readonly, nonatomic, copy) NSArray<NSNumber *> *start NS_REFINED_FOR_SWIFT;
+
+/*! @property   end
+    @abstract   A vector of length equal to that of source. The element at index i specifies the end of slice in dimension i.
+ */
 @property (readonly, nonatomic, copy) NSArray<NSNumber *> *end NS_REFINED_FOR_SWIFT;
+
+/*! @property   stride
+    @abstract   A vector of length equal to that of source. The element at index i specifies the stride of slice in dimension i.
+ */
 @property (readonly, nonatomic, copy, nullable) NSArray<NSNumber *> *stride NS_REFINED_FOR_SWIFT;
 
 /*!
diff -ruN /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCTensor.h /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCTensor.h
--- /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCTensor.h	2020-06-18 10:47:02.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCTensor.h	2020-07-01 15:13:51.000000000 -0400
@@ -50,8 +50,10 @@
 
 /*! @property   optimizer buffers to use if tensor is used as a parameter
     @abstract   These are the host side optimizer (momentum and velocity) buffers which developers can query and initialize
+    @discussion When customizing optimizer data, this property must be set before executing a graph or executing optimizer
+                update for a graph.
  */
-@property (readonly, nonatomic, retain) NSArray<MLCTensorData *> *optimizerData;
+@property (readwrite, nonatomic, copy) NSArray<MLCTensorData *> *optimizerData;
 
 
 + (instancetype)new NS_UNAVAILABLE;
@@ -287,13 +289,11 @@
                                                data:(MLCTensorData * _Nullable)data
     NS_REFINED_FOR_SWIFT;
 
-
-/*! @abstract   Check a tensor for NaN or INF values
-    @return     Returns YES if a NaN or INF is found; otherwise returns NO
+/*! @abstract   Returns a Boolean value indicating whether the underlying data has valid floating-point numerics, i.e. it
+                does not contain NaN or INF floating-point values.
  */
 @property (readonly, nonatomic) BOOL hasValidNumerics;
 
-
 /*! @abstract   Specify the host side optimizer buffers to use
     @discussion These spcify the momentum, velocity vectors that will be used by the optimizer
                 The developer can specify these buffers.  If not, MLCompute will allocate them
@@ -301,8 +301,8 @@
     @param optimizerData    The user specified buffers
     @return     Returns YES if success, NO if there is a failure.
  */
-- (BOOL)optimizerData:(NSArray<MLCTensorData *> *)optimizerData;
-
+- (BOOL)optimizerData:(NSArray<MLCTensorData *> *)optimizerData
+    API_DEPRECATED("Please use -setOptimizerData: instead", macos(10.16, 10.16), ios(14.0, 14.0), tvos(14.0, 14.0));
 
 /*! @abstract   Synchronize the data in host memory.
     @discussion Synchronize the data in host memory i.e. tensor.data with latest contents in device memory
@@ -334,7 +334,10 @@
 /*! @abstract   Associates the given data to the tensor. If the device is GPU, also copies the data to the device memory.
                 Returns true if the data is successfully associated with the tensor and copied to the device.
     @discussion The caller must guarantee the lifetime of the underlying memory of \p data for the entirety of the tensor's
-                lifetime.
+                lifetime.  For input tensors, we recommend that the bindAndwriteData method provided by MLCTrainingGraph
+                and MLCInferenceGraph be used.  This method should only be used to allocate and copy data to device memory
+                for tensors that are typically layer parameters such as weights, bias for convolution layers, beta, gamma for
+                normalization layers.
     @param      data             The data to associated with the tensor
     @param      device           The compute device
     @return     A Boolean value indicating whether the data is successfully associated with the tensor and copied to the device.
diff -ruN /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCTrainingGraph.h /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCTrainingGraph.h
--- /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCTrainingGraph.h	2020-06-18 10:47:03.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCTrainingGraph.h	2020-07-01 15:13:52.000000000 -0400
@@ -48,7 +48,20 @@
  */
 + (instancetype)trainingGraphWithGraphObjects:(NSArray<MLCGraph *> *)graphObjects
                                     lossLayer:(MLCLayer * _Nullable)lossLayer
-                                    optimizer:(MLCOptimizer * _Nullable)optimizer;
+                                    optimizer:(MLCOptimizer * _Nullable)optimizer
+    API_DEPRECATED("Please use +graphWithGraphObjects:lossLayer:optimizer: instead",
+                   macos(10.16, 10.16), ios(14.0, 14.0), tvos(14.0, 14.0));
+
+/*! @abstract   Create a training graph
+    @param      graphObjects    The layers from these graph objects will be added to the training graph
+    @param      lossLayer           The loss layer to use.  The loss layer can also be added to the training graph
+                              using nodeWithLayer:sources:lossLabels
+    @param      optimizer           The optimizer to use
+    @return     A new training graph object
+ */
++ (instancetype)graphWithGraphObjects:(NSArray<MLCGraph *> *)graphObjects
+                            lossLayer:(MLCLayer * _Nullable)lossLayer
+                            optimizer:(MLCOptimizer * _Nullable)optimizer;
 
 /*! @abstract   Add the list of inputs to the training graph
     @param      inputs           The inputs
@@ -94,7 +107,7 @@
 
 /*! @abstract   Compile the optimizer to be used with a training graph.
     @discussion Typically the optimizer to be used with a training graph is specifed when the training graph is created using
-                trainingGraphWithGraphObjects:lossLayer:optimizer.  The optimizer will be compiled in when compileWithOptions:device
+                graphWithGraphObjects:lossLayer:optimizer.  The optimizer will be compiled in when compileWithOptions:device
                 is called if an optimizer is specified with the training graph.  In the case where the optimizer to be used is not known
                 when the graph is created or compiled, this method can be used to associate and compile a training graph with an optimizer.
     @param      optimizer       The MLCOptimizer object
@@ -111,18 +124,6 @@
 - (BOOL)linkWithGraphs:(NSArray<MLCTrainingGraph *> * _Nullable)graphs;
 
 
-/*! @abstract   Get the source tensors for a layer in the training graph
-    @param      layer   A layer in the training graph
-    @return     A list of tensors
- */
-- (NSArray<MLCTensor *> *)sourceTensorsForLayer:(MLCLayer *)layer;
-
-/*! @abstract   Get the result tensors for a layer in the training graph
-    @param      layer   A layer in the training graph
-    @return     A list of tensors
- */
-- (NSArray<MLCTensor *> *)resultTensorsForLayer:(MLCLayer *)layer;
-
 /*! @abstract   Get the source gradient tensors for a layer in the training graph
     @param      layer   A layer in the training graph
     @return     A list of tensors
@@ -172,9 +173,9 @@
     @param      inputsData                               The data objects to use for inputs
     @param      lossLabelsData                      The data objects to use for loss labels
     @param      lossLabelWeightsData         The data objects to use for loss label weights
-    @param      batchSize                                 The batch size to use
+    @param      batchSize                                 The batch size to use.  For a graph where batch size changes between layers this value must be 0.
     @param      options                                      The execution options
-    @param      completionHandler                The completeion handler
+    @param      completionHandler                The completion handler
     @return     A boolean indicating success or failure
 */
 - (BOOL)executeWithInputsData:(NSDictionary<NSString *, MLCTensorData *> *)inputsData
@@ -191,9 +192,9 @@
     @param      lossLabelsData                      The data objects to use for loss labels
     @param      lossLabelWeightsData         The data objects to use for loss label weights
     @param      outputsData                             The data objects to use for outputs
-    @param      batchSize                                 The batch size to use
+    @param      batchSize                                 The batch size to use.  For a graph where batch size changes between layers this value must be 0.
     @param      options                                     The execution options
-    @param      completionHandler               The completeion handler
+    @param      completionHandler               The completion handler
     @return     A boolean indicating success or failure
 */
 - (BOOL)executeWithInputsData:(NSDictionary<NSString *, MLCTensorData *> *)inputsData
@@ -206,9 +207,9 @@
     NS_SWIFT_NAME(execute(inputsData:lossLabelsData:lossLabelWeightsData:outputsData:batchSize:options:completionHandler:));
 
 /*! @abstract   Execute the forward pass of the training graph
-    @param      batchSize                         The batch size to use
+    @param      batchSize                         The batch size to use.  For a graph where batch size changes between layers this value must be 0.
     @param      options                             The execution options
-    @param      completionHandler       The completeion handler
+    @param      completionHandler       The completion handler
     @return     A boolean indicating success or failure
  */
 - (BOOL)executeForwardWithBatchSize:(NSUInteger)batchSize
@@ -217,10 +218,10 @@
     NS_SWIFT_NAME(executeForward(batchSize:options:completionHandler:));
 
 /*! @abstract   Execute the forward pass for the training graph
-    @param      batchSize                         The batch size to use
+    @param      batchSize                         The batch size to use.  For a graph where batch size changes between layers this value must be 0.
     @param      options                             The execution options
     @param      outputsData                     The data objects to use for outputs
-    @param      completionHandler       The completeion handler
+    @param      completionHandler       The completion handler
     @return     A boolean indicating success or failure
  */
 - (BOOL)executeForwardWithBatchSize:(NSUInteger)batchSize
@@ -230,9 +231,9 @@
     NS_SWIFT_NAME(executeForward(batchSize:options:outputsData:completionHandler:));
 
 /*! @abstract   Execute the gradient pass of the training graph
-    @param      batchSize                         The batch size to use
+    @param      batchSize                         The batch size to use.  For a graph where batch size changes between layers this value must be 0.
     @param      options                             The execution options
-    @param      completionHandler       The completeion handler
+    @param      completionHandler       The completion handler
     @return     A boolean indicating success or failure
  */
 - (BOOL)executeGradientWithBatchSize:(NSUInteger)batchSize
@@ -241,10 +242,10 @@
     NS_SWIFT_NAME(executeGradient(batchSize:options:completionHandler:));
 
 /*! @abstract   Execute the gradient pass of the training graph
-    @param      batchSize                         The batch size to use
+    @param      batchSize                         The batch size to use.  For a graph where batch size changes between layers this value must be 0.
     @param      options                             The execution options
     @param      outputsData                     The data objects to use for outputs
-    @param      completionHandler       The completeion handler
+    @param      completionHandler       The completion handler
     @return     A boolean indicating success or failure
  */
 - (BOOL)executeGradientWithBatchSize:(NSUInteger)batchSize
@@ -255,7 +256,7 @@
 
 /*! @abstract   Execute the optimizer update pass of the training graph
     @param      options                             The execution options
-    @param      completionHandler       The completeion handler
+    @param      completionHandler       The completion handler
     @return     A boolean indicating success or failure
  */
 - (BOOL)executeOptimizerUpdateWithOptions:(MLCExecutionOptions)options
diff -ruN /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCTypes.h /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCTypes.h
--- /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCTypes.h	2020-06-09 03:09:57.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCTypes.h	2020-07-01 15:13:52.000000000 -0400
@@ -333,6 +333,18 @@
     MLCSoftmaxOperationLogSoftmax = 1,
 };
 
+/*!
+ @enum       MLCLSTMResultMode
+ @abstract   The result mode specified with MLCLSTMLayer
+ @discussion MLCLSTMResultModeOutput returns output data.
+ MLCLSTMResultModeOutputAndStates returns output data, last hidden state h_n, and last cell state c_n.
+ */
+MLCOMPUTE_ENUM_AVAILABLE_STARTING(macos(10.16), ios(14.0), tvos(14.0))
+typedef NS_ENUM(uint64_t, MLCLSTMResultMode) {
+    MLCLSTMResultModeOutput = 0x00,
+    MLCLSTMResultModeOutputAndStates = 0x01,
+};
+
 NS_ASSUME_NONNULL_BEGIN
 NSString *MLCActivationTypeDebugDescription(MLCActivationType activationType) NS_SWIFT_NAME(getter:MLCActivationType.debugDescription(self:));
 NSString *MLCArithmeticOperationDebugDescription(MLCArithmeticOperation operation) NS_SWIFT_NAME(getter:MLCArithmeticOperation.debugDescription(self:));
@@ -344,6 +356,8 @@
 NSString *MLCPoolingTypeDebugDescription(MLCPoolingType poolingType) NS_REFINED_FOR_SWIFT;
 NSString *MLCSoftmaxOperationDebugDescription(MLCSoftmaxOperation operation) NS_SWIFT_NAME(getter:MLCSoftmaxOperation.debugDescription(self:));
 NSString *MLCSampleModeDebugDescription(MLCSampleMode mode) NS_SWIFT_NAME(getter:MLCSampleMode.debugDescription(self:));
+NSString *MLCLSTMResultModeDebugDescription(MLCLSTMResultMode mode)
+    NS_SWIFT_NAME(getter:MLCLSTMResultMode.debugDescription(self:));
 NS_ASSUME_NONNULL_END
 
 #ifdef __cplusplus

```