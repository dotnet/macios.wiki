# MLCompute.framework
https://github.com/xamarin/xamarin-macios/pull/9208

``` diff
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCActivationDescriptor.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCActivationDescriptor.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCActivationDescriptor.h	2020-07-01 15:08:37.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCActivationDescriptor.h	2020-07-16 19:34:22.000000000 -0400
@@ -88,7 +88,7 @@
              GELU neuron filter: f(x) = x * CDF(x)
              Parameters: none
  */
-MLCOMPUTE_CLASS_AVAILABLE_STARTING(macos(10.16), ios(14.0), tvos(14.0))
+MLCOMPUTE_CLASS_AVAILABLE_STARTING(macos(11.0), ios(14.0), tvos(14.0))
 @interface MLCActivationDescriptor : NSObject <NSCopying>
 
 /*! @property   activationType
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCActivationLayer.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCActivationLayer.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCActivationLayer.h	2020-07-01 15:08:37.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCActivationLayer.h	2020-07-16 19:34:23.000000000 -0400
@@ -17,7 +17,7 @@
 
 NS_ASSUME_NONNULL_BEGIN
 
-MLCOMPUTE_CLASS_AVAILABLE_STARTING( macos(10.16), ios(14.0), tvos(14.0))
+MLCOMPUTE_CLASS_AVAILABLE_STARTING( macos(11.0), ios(14.0), tvos(14.0))
 @interface MLCActivationLayer : MLCLayer
 
 /*! @property   descriptor
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCArithmeticLayer.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCArithmeticLayer.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCArithmeticLayer.h	2020-07-01 15:08:37.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCArithmeticLayer.h	2020-07-16 19:34:24.000000000 -0400
@@ -19,7 +19,7 @@
 /*! @class      MLCArithmeticLayer
     @abstract   An arithmetic layer
  */
-MLCOMPUTE_CLASS_AVAILABLE_STARTING(macos(10.16), ios(14.0), tvos(14.0))
+MLCOMPUTE_CLASS_AVAILABLE_STARTING(macos(11.0), ios(14.0), tvos(14.0))
 @interface MLCArithmeticLayer : MLCLayer
 
 /*! @property   operation
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCBatchNormalizationLayer.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCBatchNormalizationLayer.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCBatchNormalizationLayer.h	2020-07-01 15:08:37.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCBatchNormalizationLayer.h	2020-07-16 19:34:23.000000000 -0400
@@ -21,7 +21,7 @@
 /*! @class      MLCBatchNormalizationLayer
     @abstract   A batch normalizaion layer
  */
-MLCOMPUTE_CLASS_AVAILABLE_STARTING(macos(10.16), ios(14.0), tvos(14.0))
+MLCOMPUTE_CLASS_AVAILABLE_STARTING(macos(11.0), ios(14.0), tvos(14.0))
 @interface MLCBatchNormalizationLayer : MLCLayer
 
 /*! @property   featureChannelCount
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCConcatenationLayer.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCConcatenationLayer.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCConcatenationLayer.h	2020-07-01 15:08:37.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCConcatenationLayer.h	2020-07-16 19:34:23.000000000 -0400
@@ -20,7 +20,7 @@
 /*! @class      MLCConcatenationLayer
     @abstract   A concatenation layer
  */
-MLCOMPUTE_CLASS_AVAILABLE_STARTING(macos(10.16), ios(14.0), tvos(14.0))
+MLCOMPUTE_CLASS_AVAILABLE_STARTING(macos(11.0), ios(14.0), tvos(14.0))
 @interface MLCConcatenationLayer : MLCLayer
 
 /*! @property   dimension
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCConvolutionDescriptor.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCConvolutionDescriptor.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCConvolutionDescriptor.h	2020-06-09 03:09:52.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCConvolutionDescriptor.h	2020-07-17 06:23:31.000000000 -0400
@@ -15,7 +15,7 @@
 /*! @class      MLCConvolutionDescriptor
     @discussion The MLCConvolutionDescriptor specifies a convolution descriptor
  */
-MLCOMPUTE_CLASS_AVAILABLE_STARTING(macos(10.16), ios(14.0), tvos(14.0))
+MLCOMPUTE_CLASS_AVAILABLE_STARTING(macos(11.0), ios(14.0), tvos(14.0))
 @interface MLCConvolutionDescriptor : NSObject <NSCopying>
 
 /*! @property   convolutionType
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCConvolutionLayer.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCConvolutionLayer.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCConvolutionLayer.h	2020-07-01 15:08:37.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCConvolutionLayer.h	2020-07-16 19:34:24.000000000 -0400
@@ -21,7 +21,7 @@
 /*! @class      MLCConvolutionLayer
     @abstract   A convolution layer
  */
-MLCOMPUTE_CLASS_AVAILABLE_STARTING(macos(10.16), ios(14.0), tvos(14.0))
+MLCOMPUTE_CLASS_AVAILABLE_STARTING(macos(11.0), ios(14.0), tvos(14.0))
 @interface MLCConvolutionLayer : MLCLayer
 
 /*! @property   descriptor
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCDevice.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCDevice.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCDevice.h	2020-07-01 15:08:38.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCDevice.h	2020-07-16 19:34:24.000000000 -0400
@@ -15,7 +15,7 @@
 /*! @class      MLCDevice
     @discussion A device that will be used to execute a neural network
  */
-MLCOMPUTE_CLASS_AVAILABLE_STARTING(macos(10.16), ios(14.0), tvos(14.0))
+MLCOMPUTE_CLASS_AVAILABLE_STARTING(macos(11.0), ios(14.0), tvos(14.0))
 @interface MLCDevice : NSObject<NSCopying>
 
 /*! @property   type
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCDropoutLayer.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCDropoutLayer.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCDropoutLayer.h	2020-07-01 15:08:37.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCDropoutLayer.h	2020-07-16 19:34:23.000000000 -0400
@@ -19,7 +19,7 @@
 /*! @class      MLCDropoutLayer
     @abstract   A dropout layer
  */
-MLCOMPUTE_CLASS_AVAILABLE_STARTING(macos(10.16), ios(14.0), tvos(14.0))
+MLCOMPUTE_CLASS_AVAILABLE_STARTING(macos(11.0), ios(14.0), tvos(14.0))
 @interface MLCDropoutLayer : MLCLayer
 
 /*! @property   rate
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCEmbeddingDescriptor.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCEmbeddingDescriptor.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCEmbeddingDescriptor.h	2020-07-01 15:08:37.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCEmbeddingDescriptor.h	2020-07-16 19:34:23.000000000 -0400
@@ -15,7 +15,7 @@
 /*! @class      MLCEmbeddingDescriptor
     @discussion The MLCEmbeddingDescriptor specifies an embedding layer descriptor
  */
-MLCOMPUTE_CLASS_AVAILABLE_STARTING(macos(10.16), ios(14.0), tvos(14.0))
+MLCOMPUTE_CLASS_AVAILABLE_STARTING(macos(11.0), ios(14.0), tvos(14.0))
 @interface MLCEmbeddingDescriptor : NSObject <NSCopying>
 
 + (instancetype)new NS_UNAVAILABLE;
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCEmbeddingLayer.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCEmbeddingLayer.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCEmbeddingLayer.h	2020-07-01 15:08:37.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCEmbeddingLayer.h	2020-07-16 19:34:22.000000000 -0400
@@ -20,7 +20,7 @@
  *              a second graph containing the embedding layer can be created first. The result of this layer can then be fed as an input to the second graph
  *              and respectively the gradient result of the first layer of the second graph can be passed to this graph for weight update.
  */
-MLCOMPUTE_CLASS_AVAILABLE_STARTING(macos(10.16), ios(14.0), tvos(14.0))
+MLCOMPUTE_CLASS_AVAILABLE_STARTING(macos(11.0), ios(14.0), tvos(14.0))
 @interface MLCEmbeddingLayer : MLCLayer
 
 @property (readonly, nonatomic, copy) MLCEmbeddingDescriptor *descriptor;
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCFullyConnectedLayer.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCFullyConnectedLayer.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCFullyConnectedLayer.h	2020-07-01 15:08:37.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCFullyConnectedLayer.h	2020-07-16 19:34:23.000000000 -0400
@@ -23,7 +23,7 @@
     @discussion For C:input feature channel, C':output feature channel, the layer maps (*,C) --> (*,C') where * can be 1, 2 or 3 dimesnion.
                 There is an exception for the case of (N,C,1,1) which gets mapped to (N,C',1,1).
  */
-MLCOMPUTE_CLASS_AVAILABLE_STARTING(macos(10.16), ios(14.0), tvos(14.0))
+MLCOMPUTE_CLASS_AVAILABLE_STARTING(macos(11.0), ios(14.0), tvos(14.0))
 @interface MLCFullyConnectedLayer : MLCLayer
 
 /*! @property   descriptor
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCGramMatrixLayer.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCGramMatrixLayer.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCGramMatrixLayer.h	2020-07-01 15:08:37.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCGramMatrixLayer.h	2020-07-16 19:34:22.000000000 -0400
@@ -32,7 +32,7 @@
 
                  The operation is performed independently for each tensor in a batch.
  */
-MLCOMPUTE_CLASS_AVAILABLE_STARTING(macos(10.16), ios(14.0), tvos(14.0))
+MLCOMPUTE_CLASS_AVAILABLE_STARTING(macos(11.0), ios(14.0), tvos(14.0))
 @interface MLCGramMatrixLayer : MLCLayer
 
 /*! @property   scale
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCGraph.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCGraph.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCGraph.h	2020-07-01 15:13:52.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCGraph.h	2020-07-16 19:34:23.000000000 -0400
@@ -17,9 +17,9 @@
 NS_ASSUME_NONNULL_BEGIN
 
 /*! @class      MLCGraph
- @discussion A graph of layers that can be used to build a training or inference graph
+    @discussion A graph of layers that can be used to build a training or inference graph
  */
-MLCOMPUTE_CLASS_AVAILABLE_STARTING(macos(10.16), ios(14.0), tvos(14.0))
+MLCOMPUTE_CLASS_AVAILABLE_STARTING(macos(11.0), ios(14.0), tvos(14.0))
 @interface MLCGraph : NSObject
 
 /*! @abstract   The device to be used when compiling and executing a graph
@@ -36,51 +36,51 @@
 + (instancetype)graph;
 
 /*! @abstract A DOT representation of the graph.
- @discussion For more info on the DOT language, refer to https://en.wikipedia.org/wiki/DOT_(graph_description_language).
- Edges that have a dashed lines are those that have stop gradients, while those with solid lines don't.
+    @discussion For more info on the DOT language, refer to https://en.wikipedia.org/wiki/DOT_(graph_description_language).
+                Edges that have a dashed lines are those that have stop gradients, while those with solid lines don't.
 */
 @property (readonly, nonatomic) NSString *summarizedDOTDescription;
 
 /*! @abstract   Add a layer to the graph
- @param      layer        The layer
- @param      source      The source tensor
- @return     A result tensor
+    @param      layer        The layer
+    @param      source      The source tensor
+    @return     A result tensor
  */
 - (MLCTensor * _Nullable)nodeWithLayer:(MLCLayer *)layer
                                 source:(MLCTensor *)source;
 
 /*! @abstract   Add a layer to the graph
- @param      layer        The layer
- @param      sources    A list of source tensors
- @return     A result tensor
+    @param      layer        The layer
+    @param      sources    A list of source tensors
+    @return     A result tensor
  */
 - (MLCTensor * _Nullable)nodeWithLayer:(MLCLayer *)layer
                                sources:(NSArray<MLCTensor *> *)sources;
 
 /*! @abstract   Add a layer to the graph
- @param      layer                       The layer
- @param      sources                   A list of source tensors
- @param      disableUpdate     A flag to indicate if optimizer update should be disabled for this layer
- @return     A result tensor
+    @param      layer                       The layer
+    @param      sources                   A list of source tensors
+    @param      disableUpdate     A flag to indicate if optimizer update should be disabled for this layer
+    @return     A result tensor
  */
 - (MLCTensor * _Nullable)nodeWithLayer:(MLCLayer *)layer
                                sources:(NSArray<MLCTensor *> *)sources
                          disableUpdate:(BOOL)disableUpdate;
 
 /*! @abstract   Add a loss layer to the graph
- @param      layer                      The loss layer
- @param      lossLabels                 The loss labels tensor
- @return     A result tensor
+    @param      layer                      The loss layer
+    @param      lossLabels           The loss labels tensor
+    @return     A result tensor
  */
 - (MLCTensor * _Nullable)nodeWithLayer:(MLCLayer *)layer
                                sources:(NSArray<MLCTensor *> *)sources
                             lossLabels:(NSArray<MLCTensor *> *)lossLabels;
 
 /*! @abstract   Add a split layer to the graph
- @param      source                     The source tensor
- @param      splitCount                 The number of splits
- @param      dimension                  The dimension to split the source tensor
- @return     A result tensor
+    @param      source                         The source tensor
+    @param      splitCount                The number of splits
+    @param      dimension                  The dimension to split the source tensor
+    @return     A result tensor
  */
 - (NSArray<MLCTensor *> * _Nullable)splitWithSource:(MLCTensor *)source
                                          splitCount:(NSUInteger)splitCount
@@ -88,10 +88,10 @@
 NS_SWIFT_NAME(split(source:splitCount:dimension:));
 
 /*! @abstract   Add a split layer to the graph
- @param      source                     The source tensor
- @param      splitSectionLengths        The lengths of each split section
- @param      dimension                  The dimension to split the source tensor
- @return     A result tensor
+    @param      source                                     The source tensor
+    @param      splitSectionLengths        The lengths of each split section
+    @param      dimension                              The dimension to split the source tensor
+    @return     A result tensor
  */
 - (NSArray<MLCTensor *> * _Nullable)splitWithSource:(MLCTensor *)source
                                 splitSectionLengths:(NSArray<NSNumber *> *)splitSectionLengths
@@ -99,29 +99,29 @@
 NS_REFINED_FOR_SWIFT;
 
 /*! @abstract   Add a concat layer to the graph
- @param      sources                   The source tensors to concatenate
- @param      dimension                 The concatenation dimension
- @return     A result tensor
+    @param      sources      The source tensors to concatenate
+    @param      dimension  The concatenation dimension
+    @return     A result tensor
  */
 - (MLCTensor * _Nullable)concatenateWithSources:(NSArray<MLCTensor *> *)sources
                                       dimension:(NSUInteger)dimension
 NS_SWIFT_NAME(concatenate(sources:dimension:));
 
 /*! @abstract   Add a reshape layer to the graph
- @param      shape                     An array representing the shape of result tensor
- @param      source                    The source tensor
- @return     A result tensor
+    @param      shape                     An array representing the shape of result tensor
+    @param      source                   The source tensor
+    @return     A result tensor
  */
 - (MLCTensor * _Nullable)reshapeWithShape:(NSArray<NSNumber *> *)shape
                                    source:(MLCTensor *)source
 NS_REFINED_FOR_SWIFT;
 
 /*! @abstract   Add a transpose layer to the graph
- @param      dimensions NSArray<NSNumber *> representing the desired ordering of dimensions
- The dimensions array specifies the input axis source for each output axis, such that the
- K'th element in the dimensions array specifies the input axis source for the K'th axis in the
- output.  The batch dimension which is typically axis 0 cannot be transposed.
- @return     A result tensor
+    @param      dimensions NSArray<NSNumber *> representing the desired ordering of dimensions
+                The dimensions array specifies the input axis source for each output axis, such that the
+                K'th element in the dimensions array specifies the input axis source for the K'th axis in the
+                output.  The batch dimension which is typically axis 0 cannot be transposed.
+    @return     A result tensor
  */
 - (MLCTensor * _Nullable)transposeWithDimensions:(NSArray<NSNumber *> *)dimensions
                                           source:(MLCTensor *)source
@@ -132,14 +132,16 @@
     @discussion This function should be used if you execute the forward, gradient and optimizer updates independently.
                 Before the forward pass is executed, the inputs should be written to device memory.  Similarly, before the
                 gradient pass is executed, the inputs (typically the initial gradient tensor) should be written to device
-                memory.  The caller must guarantee the lifetime of the underlying memory of each value of \p inputData for
-                the entirety of each corresponding input tensor's lifetime.
-    @param      inputsData      The input data to use to write to device memory
+                memory.  The caller must guarantee the lifetime of the underlying memory of each value of \p inputsData
+                for the entirety of each corresponding input tensor's lifetime.
+    @param      inputsData        The input data to use to write to device memory
     @param      inputTensors    The list of tensors to perform writes on
-    @param      device          The device
-    @param      batchSize       The batch size
+    @param      device                 The device
+    @param      batchSize          The batch size.  This should be set to the actual batch size that may be used when we execute
+                              the graph and can be a value less than or equal to the batch size specified in the tensor.
+                              If set to 0, we use batch size specified in the tensor.
     @param      synchronous     Whether to execute the copy to the device synchronously.  For performance, asynchronous
-                                execution is recommended.
+                             execution is recommended.
     @return     A Boolean value indicating whether the data is successfully associated with the tensor.
  */
 - (BOOL)bindAndWriteData:(NSDictionary<NSString *, MLCTensorData *> *)inputsData
@@ -148,6 +150,25 @@
                batchSize:(NSUInteger)batchSize
              synchronous:(BOOL)synchronous;
 
+/*! @abstract   Associates data with input tensors. If the device is GPU, also copies the data to the device memory.
+                Returns true if the data is successfully associated with input tensors.
+    @discussion This function should be used if you execute the forward, gradient and optimizer updates independently.
+                Before the forward pass is executed, the inputs should be written to device memory.  Similarly, before the
+                gradient pass is executed, the inputs (typically the initial gradient tensor) should be written to device
+                memory.  The caller must guarantee the lifetime of the underlying memory of each value of \p inputsData
+                for the entirety of each corresponding input tensor's lifetime.
+    @param      inputsData        The input data to use to write to device memory
+    @param      inputTensors    The list of tensors to perform writes on
+    @param      device                 The device
+    @param      synchronous     Whether to execute the copy to the device synchronously.  For performance, asynchronous
+                             execution is recommended.
+    @return     A Boolean value indicating whether the data is successfully associated with the tensor.
+ */
+- (BOOL)bindAndWriteData:(NSDictionary<NSString *, MLCTensorData *> *)inputsData
+               forInputs:(NSDictionary<NSString *, MLCTensor *> *)inputTensors
+                toDevice:(MLCDevice *)device
+             synchronous:(BOOL)synchronous;
+
 /*! @abstract   Get the source tensors for a layer in the training graph
     @param      layer   A layer in the training graph
     @return     A list of tensors
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCGroupNormalizationLayer.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCGroupNormalizationLayer.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCGroupNormalizationLayer.h	2020-07-01 15:08:37.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCGroupNormalizationLayer.h	2020-07-16 19:34:23.000000000 -0400
@@ -20,7 +20,7 @@
 /*! @class      MLCGroupNormalizationLayer
     @abstract   A group normalizaion layer.  For more information, refer to https://pytorch.org/docs/stable/nn.html#groupnorm
  */
-MLCOMPUTE_CLASS_AVAILABLE_STARTING(macos(10.16), ios(14.0), tvos(14.0))
+MLCOMPUTE_CLASS_AVAILABLE_STARTING(macos(11.0), ios(14.0), tvos(14.0))
 @interface MLCGroupNormalizationLayer : MLCLayer
 
 /*! @property   featureChannelCount
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCInferenceGraph.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCInferenceGraph.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCInferenceGraph.h	2020-07-01 15:08:37.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCInferenceGraph.h	2020-07-17 06:23:31.000000000 -0400
@@ -21,7 +21,7 @@
     @discussion An inference graph created from one or more MLCGraph objects
                 plus additional layers added directly to the inference graph.
  */
-MLCOMPUTE_CLASS_AVAILABLE_STARTING(macos(10.16), ios(14.0), tvos(14.0))
+MLCOMPUTE_CLASS_AVAILABLE_STARTING(macos(11.0), ios(14.0), tvos(14.0))
 @interface MLCInferenceGraph : MLCGraph
 
 /*! @property   The device memory size used by the inference graph
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCInstanceNormalizationLayer.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCInstanceNormalizationLayer.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCInstanceNormalizationLayer.h	2020-07-01 15:08:37.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCInstanceNormalizationLayer.h	2020-07-16 19:34:23.000000000 -0400
@@ -21,7 +21,7 @@
 /*! @class      MLCInstanceNormalizationLayer
     @abstract   An instance normalization layer.  For more information refer to https://pytorch.org/docs/stable/nn.html#instancenorm2d
  */
-MLCOMPUTE_CLASS_AVAILABLE_STARTING(macos(10.16), ios(14.0), tvos(14.0))
+MLCOMPUTE_CLASS_AVAILABLE_STARTING(macos(11.0), ios(14.0), tvos(14.0))
 @interface MLCInstanceNormalizationLayer : MLCLayer
 
 /*! @property   featureChannelCount
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCLSTMDescriptor.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCLSTMDescriptor.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCLSTMDescriptor.h	2020-07-01 15:08:37.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCLSTMDescriptor.h	2020-07-17 21:42:12.000000000 -0400
@@ -15,7 +15,7 @@
 /*! @class      MLCLSTMDescriptor
     @discussion The MLCLSTMDescriptor specifies a LSTM descriptor
  */
-MLCOMPUTE_CLASS_AVAILABLE_STARTING(macos(10.16), ios(14.0), tvos(14.0))
+MLCOMPUTE_CLASS_AVAILABLE_STARTING(macos(11.0), ios(14.0), tvos(14.0))
 @interface MLCLSTMDescriptor : NSObject <NSCopying>
 
 + (instancetype)new NS_UNAVAILABLE;
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCLSTMLayer.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCLSTMLayer.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCLSTMLayer.h	2020-07-01 15:13:52.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCLSTMLayer.h	2020-07-17 21:42:11.000000000 -0400
@@ -22,7 +22,7 @@
 /*! @class      MLCLSTMLayer
     @discussion A LSTM layer
  */
-MLCOMPUTE_CLASS_AVAILABLE_STARTING(macos(10.16), ios(14.0), tvos(14.0))
+MLCOMPUTE_CLASS_AVAILABLE_STARTING(macos(11.0), ios(14.0), tvos(14.0))
 @interface MLCLSTMLayer : MLCLayer
 
 /*! @property   descriptor
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCLayer.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCLayer.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCLayer.h	2020-07-01 15:08:37.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCLayer.h	2020-07-16 19:34:24.000000000 -0400
@@ -19,7 +19,7 @@
     @discussion There are as many MLCLayer subclasses as there are MLCompute neural network layer objects. Make one of those.
                 This class defines an polymorphic interface for them.
  */
-MLCOMPUTE_CLASS_AVAILABLE_STARTING(macos(10.16), ios(14.0), tvos(14.0))
+MLCOMPUTE_CLASS_AVAILABLE_STARTING(macos(11.0), ios(14.0), tvos(14.0))
 @interface MLCLayer : NSObject
 
 /*! @property   layerID
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCLayerNormalizationLayer.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCLayerNormalizationLayer.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCLayerNormalizationLayer.h	2020-07-01 15:08:37.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCLayerNormalizationLayer.h	2020-07-16 19:34:23.000000000 -0400
@@ -20,7 +20,7 @@
 /*! @class      MLCLayerNormalizationLayer
     @abstract   The layer normalizaion layer.  For more information, refer to https://pytorch.org/docs/stable/nn.html#layernorm.
  */
-MLCOMPUTE_CLASS_AVAILABLE_STARTING(macos(10.16), ios(14.0), tvos(14.0))
+MLCOMPUTE_CLASS_AVAILABLE_STARTING(macos(11.0), ios(14.0), tvos(14.0))
 @interface MLCLayerNormalizationLayer : MLCLayer
 
 /*! @property   normalizedShape
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCLossDescriptor.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCLossDescriptor.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCLossDescriptor.h	2020-07-01 15:13:52.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCLossDescriptor.h	2020-07-17 06:23:32.000000000 -0400
@@ -15,7 +15,7 @@
 /*! @class      MLCLossDescriptor
     @discussion The MLCLossDescriptor specifies a loss filter descriptor.
  */
-MLCOMPUTE_CLASS_AVAILABLE_STARTING(macos(10.16), ios(14.0), tvos(14.0))
+MLCOMPUTE_CLASS_AVAILABLE_STARTING(macos(11.0), ios(14.0), tvos(14.0))
 @interface MLCLossDescriptor : NSObject <NSCopying>
 
 /*! @property   lossType
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCLossLayer.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCLossLayer.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCLossLayer.h	2020-06-09 03:09:57.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCLossLayer.h	2020-07-17 21:42:12.000000000 -0400
@@ -21,7 +21,7 @@
 /*! @class      MLCLossLayer
     @abstract   A loss layer
  */
-MLCOMPUTE_CLASS_AVAILABLE_STARTING(macos(10.16), ios(14.0), tvos(14.0))
+MLCOMPUTE_CLASS_AVAILABLE_STARTING(macos(11.0), ios(14.0), tvos(14.0))
 @interface MLCLossLayer : MLCLayer
 
 /*! @property   descriptor
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCMatMulDescriptor.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCMatMulDescriptor.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCMatMulDescriptor.h	2020-07-01 15:08:38.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCMatMulDescriptor.h	2020-07-16 19:34:24.000000000 -0400
@@ -14,7 +14,7 @@
 /*! @class      MLCMatMulDescriptor
     @discussion The MLCMatMulDescriptor specifies a batched matrix multiplication descriptor
  */
-MLCOMPUTE_CLASS_AVAILABLE_STARTING(macos(10.16), ios(14.0), tvos(14.0))
+MLCOMPUTE_CLASS_AVAILABLE_STARTING(macos(11.0), ios(14.0), tvos(14.0))
 @interface MLCMatMulDescriptor : NSObject <NSCopying>
 
 + (instancetype)new NS_UNAVAILABLE;
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCMatMulLayer.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCMatMulLayer.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCMatMulLayer.h	2020-07-01 15:08:37.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCMatMulLayer.h	2020-07-16 19:34:22.000000000 -0400
@@ -14,7 +14,7 @@
 /*! @class      MLCMatMulLayer
     @abstract   A batched matrix multiplication layer
  */
-MLCOMPUTE_CLASS_AVAILABLE_STARTING(macos(10.16), ios(14.0), tvos(14.0))
+MLCOMPUTE_CLASS_AVAILABLE_STARTING(macos(11.0), ios(14.0), tvos(14.0))
 @interface MLCMatMulLayer : MLCLayer
 
 /*! @property   descriptor
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCMultiheadAttentionDescriptor.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCMultiheadAttentionDescriptor.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCMultiheadAttentionDescriptor.h	2020-07-01 15:08:37.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCMultiheadAttentionDescriptor.h	2020-07-16 19:34:23.000000000 -0400
@@ -15,7 +15,7 @@
 /*! @class      MLCMultiheadAttentionDescriptor
     @discussion The MLCMultiheadAttentionDescriptor specifies a Multi-Head Attention descriptor
  */
-MLCOMPUTE_CLASS_AVAILABLE_STARTING(macos(10.16), ios(14.0), tvos(14.0))
+MLCOMPUTE_CLASS_AVAILABLE_STARTING(macos(11.0), ios(14.0), tvos(14.0))
 @interface MLCMultiheadAttentionDescriptor : NSObject <NSCopying>
 
 + (instancetype)new NS_UNAVAILABLE;
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCMultiheadAttentionLayer.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCMultiheadAttentionLayer.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCMultiheadAttentionLayer.h	2020-07-01 15:08:37.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCMultiheadAttentionLayer.h	2020-07-16 19:34:24.000000000 -0400
@@ -28,7 +28,7 @@
                 Output is of shape:(N,L,E). Only the case of modelDim = keyDim = valueDim is currently supported,
                 For details refer to: https://pytorch.org/docs/stable/nn.html#multiheadattention
  */
-MLCOMPUTE_CLASS_AVAILABLE_STARTING(macos(10.16), ios(14.0), tvos(14.0))
+MLCOMPUTE_CLASS_AVAILABLE_STARTING(macos(11.0), ios(14.0), tvos(14.0))
 @interface MLCMultiheadAttentionLayer : MLCLayer
 
 /*! @property   descriptor
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCOptimizerDescriptor.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCOptimizerDescriptor.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCOptimizerDescriptor.h	2020-07-01 15:08:37.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCOptimizerDescriptor.h	2020-07-16 19:34:23.000000000 -0400
@@ -15,7 +15,7 @@
 /*! @class      MLCOptimizerDescriptor
     @discussion The MLCOptimizerDescriptor specifies an optimizer descriptor.
  */
-MLCOMPUTE_CLASS_AVAILABLE_STARTING(macos(10.16), ios(14.0), tvos(14.0))
+MLCOMPUTE_CLASS_AVAILABLE_STARTING(macos(11.0), ios(14.0), tvos(14.0))
 @interface  MLCOptimizerDescriptor : NSObject <NSCopying>
 
 /*! @property   learningRate
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCPaddingLayer.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCPaddingLayer.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCPaddingLayer.h	2020-07-01 15:08:37.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCPaddingLayer.h	2020-07-16 19:34:24.000000000 -0400
@@ -16,7 +16,7 @@
 /*! @class      MLCPaddingLayer
     @abstract   A padding layer
  */
-MLCOMPUTE_CLASS_AVAILABLE_STARTING(macos(10.16), ios(14.0), tvos(14.0))
+MLCOMPUTE_CLASS_AVAILABLE_STARTING(macos(11.0), ios(14.0), tvos(14.0))
 @interface MLCPaddingLayer : MLCLayer<NSCopying>
 
 /*! @property   paddingType
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCPoolingDescriptor.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCPoolingDescriptor.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCPoolingDescriptor.h	2020-07-01 15:13:52.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCPoolingDescriptor.h	2020-07-16 19:34:23.000000000 -0400
@@ -15,7 +15,7 @@
 /*! @class      MLCPoolingDescriptor
     @discussion The MLCPoolingDescriptor specifies a pooling descriptor.
  */
-MLCOMPUTE_CLASS_AVAILABLE_STARTING(macos(10.16), ios(14.0), tvos(14.0))
+MLCOMPUTE_CLASS_AVAILABLE_STARTING(macos(11.0), ios(14.0), tvos(14.0))
 @interface MLCPoolingDescriptor : NSObject <NSCopying>
 
 /*! @property   poolingType
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCPoolingLayer.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCPoolingLayer.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCPoolingLayer.h	2020-07-01 15:08:37.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCPoolingLayer.h	2020-07-16 19:34:23.000000000 -0400
@@ -20,7 +20,7 @@
 /*! @class      MLCPoolingLayer
     @abstract   A pooling layer
  */
-MLCOMPUTE_CLASS_AVAILABLE_STARTING(macos(10.16), ios(14.0), tvos(14.0))
+MLCOMPUTE_CLASS_AVAILABLE_STARTING(macos(11.0), ios(14.0), tvos(14.0))
 @interface MLCPoolingLayer : MLCLayer
 
 /*! @property   descriptor
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCRMSPropOptimizer.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCRMSPropOptimizer.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCRMSPropOptimizer.h	2020-07-01 15:08:38.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCRMSPropOptimizer.h	2020-07-16 19:34:24.000000000 -0400
@@ -15,7 +15,7 @@
 /*! @class      MLCRMSPropOptimizer
     @discussion The MLCRMSPropOptimizer specifies the RMSProp optimizer.
  */
-MLCOMPUTE_CLASS_AVAILABLE_STARTING(macos(10.16))
+MLCOMPUTE_CLASS_AVAILABLE_STARTING(macos(11.0))
 @interface  MLCRMSPropOptimizer : MLCOptimizer<NSCopying>
 
 /*! @property   momentumScale
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCReductionLayer.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCReductionLayer.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCReductionLayer.h	2020-07-01 15:08:37.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCReductionLayer.h	2020-07-16 19:34:23.000000000 -0400
@@ -19,7 +19,7 @@
                 Result of this layer is a tensor of the same shape as source tensor,
                 except for the given dimension which is set to 1.
  */
-MLCOMPUTE_CLASS_AVAILABLE_STARTING(macos(10.16), ios(14.0), tvos(14.0))
+MLCOMPUTE_CLASS_AVAILABLE_STARTING(macos(11.0), ios(14.0), tvos(14.0))
 @interface MLCReductionLayer : MLCLayer
 
 /*! @property   reductionType
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCSGDOptimizer.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCSGDOptimizer.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCSGDOptimizer.h	2020-07-01 15:08:37.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCSGDOptimizer.h	2020-07-16 19:34:22.000000000 -0400
@@ -29,7 +29,7 @@
     @discussion The default is false.
  */
 @property (readonly, nonatomic) BOOL usesNestrovMomentum
-    API_DEPRECATED("Please use -usesNesterovMomentum instead", macos(10.16, 10.16), ios(14.0, 14.0), tvos(14.0, 14.0));
+    API_DEPRECATED("Please use -usesNesterovMomentum instead", macos(10.16, 11.0), ios(14.0, 14.0), tvos(14.0, 14.0));
 
 /*! @property   usesNesterovMomentum
     @abstract   A boolean that specifies whether to apply nesterov momentum or not.
@@ -52,7 +52,7 @@
                           momentumScale:(float)momentumScale
                     usesNestrovMomentum:(BOOL)usesNestrovMomentum
     API_DEPRECATED("Please use +optimizerWithDescriptor:momentumScale:usesNesterovMomentum: instead",
-                   macos(10.16, 10.16), ios(14.0, 14.0), tvos(14.0, 14.0));
+                   macos(10.16, 11.0), ios(14.0, 14.0), tvos(14.0, 14.0));
 
 /*! @abstract   Create an MLCSGDOptimizer object
     @param      optimizerDescriptor    The optimizer descriptor object
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCSliceLayer.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCSliceLayer.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCSliceLayer.h	2020-07-01 15:08:37.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCSliceLayer.h	2020-07-16 19:34:22.000000000 -0400
@@ -16,7 +16,7 @@
  *              The start, end and stride vectors must have the same number of dimension as the source tensor.
  *              Only positive stride is supported. Slice on batch dimension is not supported.
  */
-MLCOMPUTE_CLASS_AVAILABLE_STARTING(macos(10.16), ios(14.0), tvos(14.0))
+MLCOMPUTE_CLASS_AVAILABLE_STARTING(macos(11.0), ios(14.0), tvos(14.0))
 @interface MLCSliceLayer : MLCLayer
 
 /*! @property   start
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCSoftmaxLayer.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCSoftmaxLayer.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCSoftmaxLayer.h	2020-07-01 15:08:37.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCSoftmaxLayer.h	2020-07-16 19:34:23.000000000 -0400
@@ -19,7 +19,7 @@
 /*! @class      MLCSoftmaxLayer
     @abstract   A softmax layer
  */
-MLCOMPUTE_CLASS_AVAILABLE_STARTING(macos(10.16), ios(14.0), tvos(14.0))
+MLCOMPUTE_CLASS_AVAILABLE_STARTING(macos(11.0), ios(14.0), tvos(14.0))
 @interface MLCSoftmaxLayer : MLCLayer
 
 /*! @property   operation
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCSplitLayer.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCSplitLayer.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCSplitLayer.h	2020-07-01 15:08:37.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCSplitLayer.h	2020-07-16 19:34:24.000000000 -0400
@@ -19,7 +19,7 @@
 /*! @class      MLCSplitLayer
     @abstract   A split layer
  */
-MLCOMPUTE_CLASS_AVAILABLE_STARTING(macos(10.16), ios(14.0), tvos(14.0))
+MLCOMPUTE_CLASS_AVAILABLE_STARTING(macos(11.0), ios(14.0), tvos(14.0))
 @interface MLCSplitLayer : MLCLayer
 
 /*! @property   dimension
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCTensor.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCTensor.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCTensor.h	2020-07-01 15:13:51.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCTensor.h	2020-07-16 19:34:23.000000000 -0400
@@ -13,13 +13,14 @@
 @class MLCDevice;
 @class MLCTensorDescriptor;
 @class MLCTensorData;
+@class MLCTensorOptimizerDeviceData;
 
 NS_ASSUME_NONNULL_BEGIN
 
 /*! @class      MLCTensor
     @discussion A tensor object
  */
-MLCOMPUTE_CLASS_AVAILABLE_STARTING(macos(10.16), ios(14.0), tvos(14.0))
+MLCOMPUTE_CLASS_AVAILABLE_STARTING(macos(11.0), ios(14.0), tvos(14.0))
 @interface MLCTensor : NSObject<NSCopying>
 
 /*! @property   tensorID
@@ -50,11 +51,15 @@
 
 /*! @property   optimizer buffers to use if tensor is used as a parameter
     @abstract   These are the host side optimizer (momentum and velocity) buffers which developers can query and initialize
-    @discussion When customizing optimizer data, this property must be set before executing a graph or executing optimizer
+    @discussion When customizing optimizer data, the contents of these buffers must be initialized before executing optimizer
                 update for a graph.
  */
-@property (readwrite, nonatomic, copy) NSArray<MLCTensorData *> *optimizerData;
+@property (readonly, nonatomic, copy) NSArray<MLCTensorData *> *optimizerData;
 
+/*! @property   optimizer device buffers to use if tensor is used as a parameter
+    @abstract   These are the device side optimizer (momentum and velocity) buffers which developers can query
+ */
+@property (readonly, nonatomic, copy) NSArray<MLCTensorOptimizerDeviceData *> *optimizerDeviceData;
 
 + (instancetype)new NS_UNAVAILABLE;
 - (instancetype)init NS_UNAVAILABLE;
@@ -289,6 +294,9 @@
                                                data:(MLCTensorData * _Nullable)data
     NS_REFINED_FOR_SWIFT;
 
+
+#pragma mark - Methods that operate on data or optimizer data associated with a tensor
+
 /*! @abstract   Returns a Boolean value indicating whether the underlying data has valid floating-point numerics, i.e. it
                 does not contain NaN or INF floating-point values.
  */
@@ -302,7 +310,7 @@
     @return     Returns YES if success, NO if there is a failure.
  */
 - (BOOL)optimizerData:(NSArray<MLCTensorData *> *)optimizerData
-    API_DEPRECATED("Please use -setOptimizerData: instead", macos(10.16, 10.16), ios(14.0, 14.0), tvos(14.0, 14.0));
+    API_DEPRECATED("Please use -setOptimizerData: instead", macos(10.16, 11.0), ios(14.0, 14.0), tvos(14.0, 14.0));
 
 /*! @abstract   Synchronize the data in host memory.
     @discussion Synchronize the data in host memory i.e. tensor.data with latest contents in device memory
@@ -313,6 +321,14 @@
  */
 - (BOOL)synchronizeData;
 
+/*! @abstract   Synchronize the optimizer data in host memory.
+    @discussion Synchronize the optimizer data in host memory with latest contents in device memory
+                This should only be called once the graph that this tensor is used with has finished execution;
+                Otherwise the results in device memory may not be up to date.
+                NOTE:  This method should not be called from a completion callback when device is the GPU.
+    @return     Returns YES if success, NO if there is a failure to synchronize
+*/
+- (BOOL)synchronizeOptimizerData;
 
 /*! @abstract   Copy tensor data from device memory to user specified memory
     @discussion Before copying tensor data from device memory, one may need to synchronize the device memory for example
@@ -345,6 +361,18 @@
 - (BOOL)bindAndWriteData:(MLCTensorData *)data
                 toDevice:(MLCDevice *)device;
 
+/*! @abstract   Associates the given optimizer data and device data buffers to the tensor.
+                Returns true if the data is successfully associated with the tensor and copied to the device.
+    @discussion The caller must guarantee the lifetime of the underlying memory of \p data for the entirety of the tensor's
+                lifetime.  The \p deviceData buffers are allocated by MLCompute.  This method must be called
+                before executeOptimizerUpdateWithOptions or executeWithInputsData is called for the training graph.
+    @param      data                The optimizer data to be associated with the tensor
+    @param      deviceData  The optimizer device data to be associated with the tensor
+    @return     A Boolean value indicating whether the data is successfully associated with the tensor .
+*/
+- (BOOL)bindOptimizerData:(NSArray<MLCTensorData *> *)data
+               deviceData:(NSArray<MLCTensorOptimizerDeviceData *> * _Nullable)deviceData;
+
 @end
 
 NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCTensorData.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCTensorData.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCTensorData.h	2020-07-01 15:08:37.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCTensorData.h	2020-07-16 19:34:23.000000000 -0400
@@ -13,7 +13,7 @@
 /*! @class      MLCTensorData
     @discussion An object to encapsulate memory to be used as tensor data
  */
-MLCOMPUTE_CLASS_AVAILABLE_STARTING(macos(10.16), ios(14.0), tvos(14.0))
+MLCOMPUTE_CLASS_AVAILABLE_STARTING(macos(11.0), ios(14.0), tvos(14.0))
 @interface MLCTensorData : NSObject
 
 /*! @property   bytes
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCTensorDescriptor.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCTensorDescriptor.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCTensorDescriptor.h	2020-07-01 15:08:37.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCTensorDescriptor.h	2020-07-17 06:23:31.000000000 -0400
@@ -15,7 +15,7 @@
 /*! @class      MLCTensorDescriptor
     @discussion The MLCTensorDescriptor specifies a tensor descriptor.
  */
-MLCOMPUTE_CLASS_AVAILABLE_STARTING(macos(10.16), ios(14.0), tvos(14.0))
+MLCOMPUTE_CLASS_AVAILABLE_STARTING(macos(11.0), ios(14.0), tvos(14.0))
 @interface MLCTensorDescriptor : NSObject <NSCopying>
 
 /*! @property   dataType
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCTensorOptimizerDeviceData.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCTensorOptimizerDeviceData.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCTensorOptimizerDeviceData.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCTensorOptimizerDeviceData.h	2020-07-16 19:31:35.000000000 -0400
@@ -0,0 +1,21 @@
+//
+//  MLCTensorOptimizerDeviceData.h
+//  MLCompute
+//
+//  Copyright © 2019 Apple. All rights reserved.
+//
+
+#import <Foundation/Foundation.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+@interface MLCTensorOptimizerDeviceData : NSObject<NSCopying>
+
++ (instancetype)new NS_UNAVAILABLE;
+- (instancetype)init;
+
+@end
+
+
+NS_ASSUME_NONNULL_END
+
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCTensorParameter.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCTensorParameter.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCTensorParameter.h	2020-07-01 15:08:37.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCTensorParameter.h	2020-07-16 19:34:22.000000000 -0400
@@ -17,7 +17,7 @@
 /*! @class      MLCTensorParameter
     @discussion A tensor parameter object.  This is used to describe input tensors that are updated by the optimizer during training.
  */
-MLCOMPUTE_CLASS_AVAILABLE_STARTING(macos(10.16), ios(14.0), tvos(14.0))
+MLCOMPUTE_CLASS_AVAILABLE_STARTING(macos(11.0), ios(14.0), tvos(14.0))
 @interface MLCTensorParameter : NSObject
 
 /*! @property   tensor
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCTrainingGraph.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCTrainingGraph.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCTrainingGraph.h	2020-07-01 15:13:52.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCTrainingGraph.h	2020-07-16 19:34:23.000000000 -0400
@@ -24,7 +24,7 @@
     @discussion A training graph created from one or more MLCGraph objects
                 plus additional layers added directly to the training graph.
  */
-MLCOMPUTE_CLASS_AVAILABLE_STARTING(macos(10.16), ios(14.0), tvos(14.0))
+MLCOMPUTE_CLASS_AVAILABLE_STARTING(macos(11.0), ios(14.0), tvos(14.0))
 @interface MLCTrainingGraph : MLCGraph
 
 /*! @property   optimizer
@@ -50,7 +50,8 @@
                                     lossLayer:(MLCLayer * _Nullable)lossLayer
                                     optimizer:(MLCOptimizer * _Nullable)optimizer
     API_DEPRECATED("Please use +graphWithGraphObjects:lossLayer:optimizer: instead",
-                   macos(10.16, 10.16), ios(14.0, 14.0), tvos(14.0, 14.0));
+                   macos(10.16, 11.0), ios(14.0, 14.0), tvos(14.0, 14.0))
+    NS_REFINED_FOR_SWIFT;
 
 /*! @abstract   Create a training graph
     @param      graphObjects    The layers from these graph objects will be added to the training graph
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCTransposeLayer.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCTransposeLayer.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCTransposeLayer.h	2020-07-01 15:08:37.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCTransposeLayer.h	2020-07-16 19:34:23.000000000 -0400
@@ -19,7 +19,7 @@
 /*! @class      MLCTransposeLayer
     @abstract   A transpose layer
  */
-MLCOMPUTE_CLASS_AVAILABLE_STARTING(macos(10.16), ios(14.0), tvos(14.0))
+MLCOMPUTE_CLASS_AVAILABLE_STARTING(macos(11.0), ios(14.0), tvos(14.0))
 @interface MLCTransposeLayer : MLCLayer
 
 /*! @property   dimensions
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCTypes.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCTypes.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCTypes.h	2020-07-01 15:13:52.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCTypes.h	2020-07-17 06:23:32.000000000 -0400
@@ -29,7 +29,7 @@
  @enum      MLCDataType
  @abstract  The tensor data type
  */
-MLCOMPUTE_ENUM_AVAILABLE_STARTING(macos(10.16), ios(14.0), tvos(14.0))
+MLCOMPUTE_ENUM_AVAILABLE_STARTING(macos(11.0), ios(14.0), tvos(14.0))
 typedef NS_ENUM(int32_t, MLCDataType) {
     MLCDataTypeInvalid NS_SWIFT_UNAVAILABLE("") = 0,
     MLCDataTypeFloat32 = 1,
@@ -44,7 +44,7 @@
 @enum      MLCRandomInitializerType
 @abstract  The random initializer type to use for initializaing tensor data when a tensor is created
 */
-MLCOMPUTE_ENUM_AVAILABLE_STARTING(macos(10.16), ios(14.0), tvos(14.0))
+MLCOMPUTE_ENUM_AVAILABLE_STARTING(macos(11.0), ios(14.0), tvos(14.0))
 typedef NS_ENUM(int32_t, MLCRandomInitializerType) {
     MLCRandomInitializerTypeInvalid       NS_SWIFT_UNAVAILABLE("") = 0,
     MLCRandomInitializerTypeUniform       = 1,
@@ -63,7 +63,7 @@
             for the training graph and execute the graph on the CPU or GPU.  On configurations where multiple GPUs are available such as on the MacPro,
             MLCompute will also transparently schedule the execution across multiple GPUs.
 */
-MLCOMPUTE_ENUM_AVAILABLE_STARTING(macos(10.16), ios(14.0), tvos(14.0))
+MLCOMPUTE_ENUM_AVAILABLE_STARTING(macos(11.0), ios(14.0), tvos(14.0))
 typedef NS_ENUM(int32_t, MLCDeviceType) {
     MLCDeviceTypeCPU NS_SWIFT_NAME(cpu) = 0,
     MLCDeviceTypeGPU NS_SWIFT_NAME(gpu) = 1,
@@ -78,7 +78,7 @@
 @abstract   Options passed when compiling a graph.  This is a bitmask.
 @discussion This is passed as an argument to the compileWithOptions method avalable on MLCTrainingGraph and MLCInferenceGraph                             
 */
-MLCOMPUTE_ENUM_AVAILABLE_STARTING(macos(10.16), ios(14.0), tvos(14.0))
+MLCOMPUTE_ENUM_AVAILABLE_STARTING(macos(11.0), ios(14.0), tvos(14.0))
 typedef NS_OPTIONS(uint64_t, MLCGraphCompilationOptions) {
     MLCGraphCompilationOptionsNone                 = 0x00,
     MLCGraphCompilationOptionsDebugLayers          = 0x01,
@@ -91,17 +91,19 @@
 @enum       MLCExecutionOptions
 @abstract   Options passed when executing a graph.  This is a bitmask.
 */
-MLCOMPUTE_ENUM_AVAILABLE_STARTING(macos(10.16), ios(14.0), tvos(14.0))
+MLCOMPUTE_ENUM_AVAILABLE_STARTING(macos(11.0), ios(14.0), tvos(14.0))
 typedef NS_OPTIONS(uint64_t, MLCExecutionOptions) {
     MLCExecutionOptionsNone = 0x00,
     /*!  When specified in options argument to executeWithInputs method of a MLCTrainingGraph or MLCInferenceGraph,
-         the input tensors are not written to device memory associated with these tensors where the graph will be executed.
+         the input tensors are not written to device memory associated with these tensors when the graph is executed using
+         the executeWithInputsData method.
      */
     MLCExecutionOptionsSkipWritingInputDataToDevice = 0x01,
 
     /*!  Wait until execution of graph on specified device is completed before returning from the execute method called.
      */
     MLCExecutionOptionsSynchronous = 0x02,
+
     /*!  Return profliling information in the callback specified as an argument to the graph execute method.
          MLCompute will report device execution time in the callback
      */
@@ -110,7 +112,7 @@
     /*!  When set in options argument specified with executeForwardWithBatchSize, we will execute the forward pass of training graph for inference only
          When set in options argument specified with executeWithInputsData, only the forward pass of training graph will be executed for inference only.
      */
-    MLCExecutionOptionsForwardOnlyForInference = 0x08
+    MLCExecutionOptionsForwardForInference = 0x08
 };
 
 #pragma mark - Layers
@@ -119,7 +121,7 @@
 @enum       MLCArithmeticOperation
 @abstract   The list of supported arithmetic operations.
 */
-MLCOMPUTE_ENUM_AVAILABLE_STARTING(macos(10.16), ios(14.0), tvos(14.0))
+MLCOMPUTE_ENUM_AVAILABLE_STARTING(macos(11.0), ios(14.0), tvos(14.0))
 typedef NS_ENUM(int32_t, MLCArithmeticOperation) {
     MLCArithmeticOperationAdd      = 0,
     MLCArithmeticOperationSubtract = 1,
@@ -156,7 +158,7 @@
 @enum       MLCLossType
 @abstract   The list of supported loss functions.
 */
-MLCOMPUTE_ENUM_AVAILABLE_STARTING(macos(10.16), ios(14.0), tvos(14.0))
+MLCOMPUTE_ENUM_AVAILABLE_STARTING(macos(11.0), ios(14.0), tvos(14.0))
 typedef NS_ENUM(int32_t, MLCLossType) {
     MLCLossTypeMeanAbsoluteError       = 0,
     MLCLossTypeMeanSquaredError        = 1,
@@ -176,7 +178,7 @@
 @enum       MLCActivationType
 @abstract   The neuron aka activation type
 */
-MLCOMPUTE_ENUM_AVAILABLE_STARTING(macos(10.16), ios(14.0), tvos(14.0))
+MLCOMPUTE_ENUM_AVAILABLE_STARTING(macos(11.0), ios(14.0), tvos(14.0))
 typedef NS_ENUM(int32_t, MLCActivationType) {
     MLCActivationTypeNone                                               = 0,
     /*! Rectified Linear Unit: f(x) = x >= 0 ? x : a * x
@@ -242,7 +244,7 @@
 @enum       MLCConvolutionType
 @abstract   The convolution type specified with a convolution layer
 */
-MLCOMPUTE_ENUM_AVAILABLE_STARTING(macos(10.16), ios(14.0), tvos(14.0))
+MLCOMPUTE_ENUM_AVAILABLE_STARTING(macos(11.0), ios(14.0), tvos(14.0))
 typedef NS_ENUM(int32_t, MLCConvolutionType) {
     MLCConvolutionTypeStandard   = 0,
     MLCConvolutionTypeTransposed = 1,
@@ -253,7 +255,7 @@
 @enum       MLCPaddingPolicy
 @abstract   The padding policy specified with a convolution or pooling layer
 */
-MLCOMPUTE_ENUM_AVAILABLE_STARTING(macos(10.16), ios(14.0), tvos(14.0))
+MLCOMPUTE_ENUM_AVAILABLE_STARTING(macos(11.0), ios(14.0), tvos(14.0))
 typedef NS_ENUM(int32_t, MLCPaddingPolicy) {
     MLCPaddingPolicySame           = 0,
     MLCPaddingPolicyValid          = 1,
@@ -264,7 +266,7 @@
 @enum       MLCPaddingType
 @abstract   The padding type specified with a MLCPaddingLayer
 */
-MLCOMPUTE_ENUM_AVAILABLE_STARTING(macos(10.16), ios(14.0), tvos(14.0))
+MLCOMPUTE_ENUM_AVAILABLE_STARTING(macos(11.0), ios(14.0), tvos(14.0))
 typedef NS_ENUM(int32_t, MLCPaddingType) {
     MLCPaddingTypeZero      = 0,
     MLCPaddingTypeReflect   = 1,
@@ -276,7 +278,7 @@
 @enum       MLCPoolingType
 @abstract   The list of supported pooling functions.
 */
-MLCOMPUTE_ENUM_AVAILABLE_STARTING(macos(10.16), ios(14.0), tvos(14.0))
+MLCOMPUTE_ENUM_AVAILABLE_STARTING(macos(11.0), ios(14.0), tvos(14.0))
 typedef NS_ENUM(int32_t, MLCPoolingType) {
     MLCPoolingTypeMax     = 1,
     MLCPoolingTypeAverage = 2,
@@ -290,7 +292,7 @@
 @enum       MLCReductionType
 @abstract   The list of supported reductions functions that can be used with a MLCReductionLayer or a MLCLossLayer
 */
-MLCOMPUTE_ENUM_AVAILABLE_STARTING(macos(10.16), ios(14.0), tvos(14.0))
+MLCOMPUTE_ENUM_AVAILABLE_STARTING(macos(11.0), ios(14.0), tvos(14.0))
 typedef NS_ENUM(int32_t, MLCReductionType) {
     MLCReductionTypeNone                 = 0,
     MLCReductionTypeSum                  = 1,
@@ -306,7 +308,7 @@
 @enum       MLCRegularizationType
 @abstract   The regularization functions that can be used with an optimizer.
 */
-MLCOMPUTE_ENUM_AVAILABLE_STARTING(macos(10.16), ios(14.0), tvos(14.0))
+MLCOMPUTE_ENUM_AVAILABLE_STARTING(macos(11.0), ios(14.0), tvos(14.0))
 typedef NS_ENUM(int32_t, MLCRegularizationType) {
     MLCRegularizationTypeNone = 0,
     MLCRegularizationTypeL1   = 1,
@@ -317,7 +319,7 @@
 @enum       MLCSampleMode
 @abstract   The sampling mode specfiied with MLCUpsampleLayer
 */
-MLCOMPUTE_ENUM_AVAILABLE_STARTING(macos(10.16), ios(14.0), tvos(14.0))
+MLCOMPUTE_ENUM_AVAILABLE_STARTING(macos(11.0), ios(14.0), tvos(14.0))
 typedef NS_ENUM(int32_t, MLCSampleMode) {
     MLCSampleModeNearest = 0,
     MLCSampleModeLinear  = 1,
@@ -327,7 +329,7 @@
 @enum       MLCSoftmaxOperation
 @abstract   The list of supported softmax operations.
 */
-MLCOMPUTE_ENUM_AVAILABLE_STARTING(macos(10.16), ios(14.0), tvos(14.0))
+MLCOMPUTE_ENUM_AVAILABLE_STARTING(macos(11.0), ios(14.0), tvos(14.0))
 typedef NS_ENUM(int32_t, MLCSoftmaxOperation) {
     MLCSoftmaxOperationSoftmax    = 0,
     MLCSoftmaxOperationLogSoftmax = 1,
@@ -339,7 +341,7 @@
  @discussion MLCLSTMResultModeOutput returns output data.
  MLCLSTMResultModeOutputAndStates returns output data, last hidden state h_n, and last cell state c_n.
  */
-MLCOMPUTE_ENUM_AVAILABLE_STARTING(macos(10.16), ios(14.0), tvos(14.0))
+MLCOMPUTE_ENUM_AVAILABLE_STARTING(macos(11.0), ios(14.0), tvos(14.0))
 typedef NS_ENUM(uint64_t, MLCLSTMResultMode) {
     MLCLSTMResultModeOutput = 0x00,
     MLCLSTMResultModeOutputAndStates = 0x01,
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCUpsampleLayer.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCUpsampleLayer.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCUpsampleLayer.h	2020-07-01 15:08:37.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCUpsampleLayer.h	2020-07-16 19:34:24.000000000 -0400
@@ -19,7 +19,7 @@
 /*! @class      MLCUpsampleLayer
     @abstract   An upsample layer
  */
-MLCOMPUTE_CLASS_AVAILABLE_STARTING(macos(10.16), ios(14.0), tvos(14.0))
+MLCOMPUTE_CLASS_AVAILABLE_STARTING(macos(11.0), ios(14.0), tvos(14.0))
 @interface MLCUpsampleLayer : MLCLayer
 
 /*! @property   shape
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCYOLOLossDescriptor.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCYOLOLossDescriptor.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCYOLOLossDescriptor.h	2020-07-01 15:08:38.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCYOLOLossDescriptor.h	2020-07-16 19:34:24.000000000 -0400
@@ -17,7 +17,7 @@
 /*! @class      MLCYOLOLossDescriptor
     @discussion The MLCYOLOLossDescriptor specifies a YOLO loss filter descriptor.
  */
-MLCOMPUTE_CLASS_AVAILABLE_STARTING(macos(10.16), ios(14.0), tvos(14.0))
+MLCOMPUTE_CLASS_AVAILABLE_STARTING(macos(11.0), ios(14.0), tvos(14.0))
 @interface MLCYOLOLossDescriptor : NSObject <NSCopying>
 
 /*! @property   anchorBoxCount
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCYOLOLossLayer.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCYOLOLossLayer.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCYOLOLossLayer.h	2020-07-01 15:08:37.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCYOLOLossLayer.h	2020-07-16 19:34:22.000000000 -0400
@@ -21,7 +21,7 @@
 /*! @class      MLCYOLOLossLayer
     @abstract   A YOLO loss layer
  */
-MLCOMPUTE_CLASS_AVAILABLE_STARTING(macos(10.16), ios(14.0), tvos(14.0))
+MLCOMPUTE_CLASS_AVAILABLE_STARTING(macos(11.0), ios(14.0), tvos(14.0))
 @interface MLCYOLOLossLayer : MLCLossLayer
 
 /*! @property   yoloLossDescriptor

```