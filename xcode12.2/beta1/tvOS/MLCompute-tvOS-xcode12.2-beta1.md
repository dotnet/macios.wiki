# MLCompute.framework
https://github.com/xamarin/xamarin-macios/pull/9806

``` diff
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCAdamOptimizer.h /Applications/Xcode_12.2.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCAdamOptimizer.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCAdamOptimizer.h	2020-08-21 13:04:08.000000000 -0400
+++ /Applications/Xcode_12.2.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCAdamOptimizer.h	2020-09-13 14:47:44.000000000 -0400
@@ -15,7 +15,7 @@
 /*! @class      MLCAdamOptimizer
     @discussion The MLCAdamOptimizer specifies the Adam optimizer.
  */
-MLCOMPUTE_CLASS_AVAILABLE_STARTING(macos(10.15), ios(14.0), tvos(14.0))
+MLCOMPUTE_CLASS_AVAILABLE_STARTING(macos(11.0), ios(14.0), tvos(14.0))
 @interface  MLCAdamOptimizer : MLCOptimizer<NSCopying>
 
 /*! @property   beta1
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCGraph.h /Applications/Xcode_12.2.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCGraph.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCGraph.h	2020-08-21 13:04:10.000000000 -0400
+++ /Applications/Xcode_12.2.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCGraph.h	2020-09-13 14:53:10.000000000 -0400
@@ -52,6 +52,7 @@
 /*! @abstract   Add a layer to the graph
     @param      layer        The layer
     @param      sources    A list of source tensors
+    @discussion For variable length sequences of LSTMs/RNNs layers, create an MLCTensor of sortedSequenceLengths and pass it as the last index (i.e. index 2 or 4) of sources. This tensor must of be type MLCDataTypeInt32.
     @return     A result tensor
  */
 - (MLCTensor * _Nullable)nodeWithLayer:(MLCLayer *)layer
@@ -61,6 +62,7 @@
     @param      layer                       The layer
     @param      sources                   A list of source tensors
     @param      disableUpdate     A flag to indicate if optimizer update should be disabled for this layer
+    @discussion For variable length sequences of LSTMs/RNNs layers, create an MLCTensor of sortedSequenceLengths and pass it as the last index (i.e. index 2 or 4) of sources. This tensor must of be type MLCDataTypeInt32.
     @return     A result tensor
  */
 - (MLCTensor * _Nullable)nodeWithLayer:(MLCLayer *)layer
@@ -70,6 +72,7 @@
 /*! @abstract   Add a loss layer to the graph
     @param      layer                      The loss layer
     @param      lossLabels           The loss labels tensor
+    @discussion For variable length sequences of LSTMs/RNNs layers, create an MLCTensor of sortedSequenceLengths and pass it as the last index (i.e. index 2 or 4) of sources. This tensor must of be type MLCDataTypeInt32.
     @return     A result tensor
  */
 - (MLCTensor * _Nullable)nodeWithLayer:(MLCLayer *)layer
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCInferenceGraph.h /Applications/Xcode_12.2.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCInferenceGraph.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCInferenceGraph.h	2020-08-13 13:17:24.000000000 -0400
+++ /Applications/Xcode_12.2.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCInferenceGraph.h	2020-09-14 12:39:35.000000000 -0400
@@ -85,9 +85,6 @@
 
 /*! @abstract   Execute the inference graph with given input data
     @discussion Execute the inference graph given input data.
-                For variable length sequences for LSTMs/RNNs use the key "sortedSequenceLengths" and pass in MLCTensorData of the
-                sortedSequenceLengths to be used for input tensor. (See tensorWithSequenceLengths:sortedSequences:featureChannelCount:batchSize:randomInitializerType
-                for discussion onsortedSequenceLengths). [MLCStrings sortedSequenceLengths] can be used for the key.
                 If MLCExecutionOptionsSynchronous is specified in 'options', this method returns after the graph has been executed.
                 Otherwise, this method returns after the graph has been queued for execution.  The completion handler  is called after the graph has finished execution.
     @param      inputsData                       The data objects to use for inputs
@@ -104,9 +101,6 @@
 
 /*! @abstract   Execute the inference graph with given input data
     @discussion Execute the inference graph given input data.
-                For variable length sequences for LSTMs/RNNs use the key "sortedSequenceLengths" and pass in MLCTensorData of the
-                sortedSequenceLengths to be used for input tensor. (See tensorWithSequenceLengths:sortedSequences:featureChannelCount:batchSize:randomInitializerType
-                for discussion onsortedSequenceLengths). [MLCStrings sortedSequenceLengths] can be used for the key.
                 If MLCExecutionOptionsSynchronous is specified in 'options', this method returns after the graph has been executed.
                 Otherwise, this method returns after the graph has been queued for execution.  The completion handler  is called after the graph has finished execution.
     @param      inputsData                       The data objects to use for inputs
@@ -126,9 +120,6 @@
 
 /*! @abstract   Execute the inference graph with given input data
     @discussion Execute the inference graph given input data.
-                For variable length sequences for LSTMs/RNNs use the key "sortedSequenceLengths" and pass in MLCTensorData of the
-                sortedSequenceLengths to be used for input tensor. (See tensorWithSequenceLengths:sortedSequences:featureChannelCount:batchSize:randomInitializerType
-                for discussion onsortedSequenceLengths). [MLCStrings sortedSequenceLengths] can be used for the key.
                 If MLCExecutionOptionsSynchronous is specified in 'options', this method returns after the graph has been executed.
                 Otherwise, this method returns after the graph has been queued for execution.  The completion handler  is called after the graph has finished execution.
     @param      inputsData                       The data objects to use for inputs
@@ -150,9 +141,6 @@
 
 /*! @abstract   Execute the inference graph with given input data
     @discussion Execute the inference graph given input data.
-                For variable length sequences for LSTMs/RNNs use the key "sortedSequenceLengths" and pass in MLCTensorData of the
-                sortedSequenceLengths to be used for input tensor. (See tensorWithSequenceLengths:sortedSequences:featureChannelCount:batchSize:randomInitializerType
-                for discussion onsortedSequenceLengths). [MLCStrings sortedSequenceLengths] can be used for the key.
                 If MLCExecutionOptionsSynchronous is specified in 'options', this method returns after the graph has been executed.
                 Otherwise, this method returns after the graph has been queued for execution.  The completion handler  is called after the graph has finished execution.
     @param      inputsData                       The data objects to use for inputs
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCOptimizer.h /Applications/Xcode_12.2.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCOptimizer.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCOptimizer.h	2020-08-21 13:04:09.000000000 -0400
+++ /Applications/Xcode_12.2.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCOptimizer.h	2020-09-13 14:47:45.000000000 -0400
@@ -19,7 +19,7 @@
 /*! @class      MLCOptimizer
     @discussion The MLCOptimizer specifies a base optimizer.
  */
-MLCOMPUTE_CLASS_AVAILABLE_STARTING(macos(10.15), ios(14.0), tvos(14.0))
+MLCOMPUTE_CLASS_AVAILABLE_STARTING(macos(11.0), ios(14.0), tvos(14.0))
 @interface  MLCOptimizer : NSObject<NSCopying>
 
 /*! @property   learningRate
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCReshapeLayer.h /Applications/Xcode_12.2.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCReshapeLayer.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCReshapeLayer.h	2020-08-21 13:04:10.000000000 -0400
+++ /Applications/Xcode_12.2.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCReshapeLayer.h	2020-09-13 14:47:46.000000000 -0400
@@ -19,7 +19,7 @@
 /*! @class      MLCReshapeLayer
     @abstract   A reshape layer
  */
-MLCOMPUTE_CLASS_AVAILABLE_STARTING(macos(10.15), ios(14.0), tvos(14.0))
+MLCOMPUTE_CLASS_AVAILABLE_STARTING(macos(11.0), ios(14.0), tvos(14.0))
 @interface MLCReshapeLayer : MLCLayer
 
 /*! @abstract   Create a reshape layer
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCSGDOptimizer.h /Applications/Xcode_12.2.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCSGDOptimizer.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCSGDOptimizer.h	2020-08-21 13:04:09.000000000 -0400
+++ /Applications/Xcode_12.2.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCSGDOptimizer.h	2020-09-13 14:47:45.000000000 -0400
@@ -15,7 +15,7 @@
 /*! @class      MLCSGDOptimizer
     @discussion The MLCSGDOptimizer specifies a stochastic gradient descent optimizer.
  */
-MLCOMPUTE_CLASS_AVAILABLE_STARTING(macos(10.15), ios(14.0), tvos(14.0))
+MLCOMPUTE_CLASS_AVAILABLE_STARTING(macos(11.0), ios(14.0), tvos(14.0))
 @interface  MLCSGDOptimizer : MLCOptimizer<NSCopying>
 
 /*! @property   momentumScale
@@ -38,18 +38,6 @@
 /*! @abstract   Create an MLCSGDOptimizer object
     @param      optimizerDescriptor    The optimizer descriptor object
     @param      momentumScale                 The momentum scale
-    @param      usesNestrovMomentum      A boolean to enable / disable nesterov momentum
-    @return     A new MLCSGDOptimizer object.
- */
-+ (instancetype)optimizerWithDescriptor:(MLCOptimizerDescriptor *)optimizerDescriptor
-                          momentumScale:(float)momentumScale
-                    usesNestrovMomentum:(BOOL)usesNestrovMomentum
-    API_DEPRECATED("Please use +optimizerWithDescriptor:momentumScale:usesNesterovMomentum: instead",
-                   macos(10.16, 11.0), ios(14.0, 14.0), tvos(14.0, 14.0));
-
-/*! @abstract   Create an MLCSGDOptimizer object
-    @param      optimizerDescriptor    The optimizer descriptor object
-    @param      momentumScale                 The momentum scale
     @param      usesNesterovMomentum      A boolean to enable / disable nesterov momentum
     @return     A new MLCSGDOptimizer object.
  */
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCSliceLayer.h /Applications/Xcode_12.2.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCSliceLayer.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCSliceLayer.h	2020-08-21 13:04:09.000000000 -0400
+++ /Applications/Xcode_12.2.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCSliceLayer.h	2020-09-13 14:47:44.000000000 -0400
@@ -14,7 +14,7 @@
 /*! @abstract   Slice layer is used to slice a given source.
  *  @discussion Slicing should not decrease the tensor dimension.
  *              The start, end and stride vectors must have the same number of dimension as the source tensor.
- *              Only positive stride is supported. Slice on batch dimension is not supported.
+ *              Only positive stride is supported. 
  */
 MLCOMPUTE_CLASS_AVAILABLE_STARTING(macos(11.0), ios(14.0), tvos(14.0))
 @interface MLCSliceLayer : MLCLayer
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCTensor.h /Applications/Xcode_12.2.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCTensor.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCTensor.h	2020-08-13 13:17:23.000000000 -0400
+++ /Applications/Xcode_12.2.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCTensor.h	2020-09-13 14:53:10.000000000 -0400
@@ -322,16 +322,6 @@
  */
 @property (readonly, nonatomic) BOOL hasValidNumerics;
 
-/*! @abstract   Specify the host side optimizer buffers to use
-    @discussion These spcify the momentum, velocity vectors that will be used by the optimizer
-                The developer can specify these buffers.  If not, MLCompute will allocate them
-                This need to saved/restored by the developer in order to continue training from a checkpoint
-    @param optimizerData    The user specified buffers
-    @return     Returns YES if success, NO if there is a failure.
- */
-- (BOOL)optimizerData:(NSArray<MLCTensorData *> *)optimizerData
-    API_DEPRECATED("Please use -bindOptimizerData:deviceData: instead", macos(10.16, 11.0), ios(14.0, 14.0), tvos(14.0, 14.0));
-
 /*! @abstract   Synchronize the data in host memory.
     @discussion Synchronize the data in host memory i.e. tensor.data with latest contents in device memory
                 This should only be called once the graph that this tensor is used with has finished execution;
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCTrainingGraph.h /Applications/Xcode_12.2.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCTrainingGraph.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCTrainingGraph.h	2020-08-21 13:04:10.000000000 -0400
+++ /Applications/Xcode_12.2.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCTrainingGraph.h	2020-09-13 14:53:10.000000000 -0400
@@ -142,6 +142,8 @@
                       - MLCInstanceNormalizationLayer
                       - MLCGroupNormalizationLayer
                       - MLCLayerNormalizationLayer
+                      - MLCEmbeddingLayer
+                      - MLCMultiheadAttentionLayer
     @return     The gradient data.  Will return nil if the layer is marked as not trainable or if
                 training graph is not executed with separate calls to forward and gradient passes.
 */
@@ -158,10 +160,6 @@
 
 /*! @abstract   Execute the training graph (forward, gradient and optimizer update) with given source and label data
     @discussion Execute the training graph with given source and label data.  If an optimizer is specified, the optimizer update is applied.
-                For variable length sequences for LSTMs/RNNs use the key "sortedSequenceLengths" and pass in MLCTensorData of the
-                sortedSequenceLengths to be used for input tensor ( [MLCStrings sortedSequenceLengths] can be used for the key).
-                (See tensorWithSequenceLengths:sortedSequences:featureChannelCount:batchSize:randomInitializerType
-                for discussion onsortedSequenceLengths)
                 If MLCExecutionOptionsSynchronous is specified in 'options', this method returns after the graph has been executed.
                 Otherwise, this method returns after the graph has been queued for execution. The completion handler is called after the graph
                 has finished execution.
@@ -274,6 +272,22 @@
 - (BOOL)setTrainingTensorParameters:(NSArray<MLCTensorParameter *> *)parameters
     NS_SWIFT_NAME(setTrainingTensorParameters(_:));
 
+/*! @abstract   Associates the given optimizer data and device data buffers with the tensor.
+                Returns true if the data is successfully associated with the tensor and copied to the device.
+    @discussion The caller must guarantee the lifetime of the underlying memory of \p data for the entirety of the tensor's
+                lifetime.  The \p deviceData buffers are allocated by MLCompute.  This method must be called
+                before executeOptimizerUpdateWithOptions or executeWithInputsData is called for the training graph.
+                We recommend using this method instead of using [MLCTensor bindOptimizerData] especially if the
+                optimizer update is being called multiple times for each batch.
+    @param      data                The optimizer data to be associated with the tensor
+    @param      deviceData  The optimizer device data to be associated with the tensor
+    @param      tensor           The tensor
+    @return     A Boolean value indicating whether the data is successfully associated with the tensor .
+*/
+- (BOOL)bindOptimizerData:(NSArray<MLCTensorData *> *)data
+               deviceData:(NSArray<MLCTensorOptimizerDeviceData *> * _Nullable)deviceData
+               withTensor:(MLCTensor *)tensor;
+
 @end
 
 NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCTypes.h /Applications/Xcode_12.2.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCTypes.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCTypes.h	2020-08-21 13:00:23.000000000 -0400
+++ /Applications/Xcode_12.2.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCTypes.h	2020-09-13 14:53:11.000000000 -0400
@@ -41,6 +41,9 @@
     /*! The 64-bit integer data type.
      */
     MLCDataTypeInt64   = 5,
+    /*! The 32-bit integer data type.
+     */
+    MLCDataTypeInt32   = 7,
 
     // Must be last
     MLCDataTypeCount   NS_SWIFT_UNAVAILABLE(""), // holds the number of MLCDataTypes

```