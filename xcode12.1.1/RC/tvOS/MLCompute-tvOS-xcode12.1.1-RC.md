#MLCompute.framework

``` diff
diff -ruN /Applications/Xcode_12.1.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCAdamOptimizer.h /Applications/Xcode_12.1.1-RC.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCAdamOptimizer.h
--- /Applications/Xcode_12.1.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCAdamOptimizer.h	2020-09-29 16:17:46.000000000 -0400
+++ /Applications/Xcode_12.1.1-RC.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCAdamOptimizer.h	2020-10-13 05:29:28.000000000 -0400
@@ -15,7 +15,7 @@
 /*! @class      MLCAdamOptimizer
     @discussion The MLCAdamOptimizer specifies the Adam optimizer.
  */
-MLCOMPUTE_CLASS_AVAILABLE_STARTING(macos(10.15), ios(14.0), tvos(14.0))
+MLCOMPUTE_CLASS_AVAILABLE_STARTING(macos(11.0), ios(14.0), tvos(14.0))
 @interface  MLCAdamOptimizer : MLCOptimizer<NSCopying>
 
 /*! @property   beta1
diff -ruN /Applications/Xcode_12.1.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCDevice.h /Applications/Xcode_12.1.1-RC.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCDevice.h
--- /Applications/Xcode_12.1.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCDevice.h	2020-09-29 16:17:48.000000000 -0400
+++ /Applications/Xcode_12.1.1-RC.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCDevice.h	2020-10-13 05:29:30.000000000 -0400
@@ -13,7 +13,13 @@
 NS_ASSUME_NONNULL_BEGIN
 
 /*! @class      MLCDevice
-    @discussion A device that will be used to execute a neural network
+    @discussion A device that will be used to execute a neural network.
+                If a MLCdevice is created with multiple devices using the [devicesWithType:selectMultipleDvices], on configurations
+                where multiple GPUs are available such as on the Mac Pro, the framework may transparently schedule the execution
+                across multiple GPUs.  There are some requirements for a MLCDevice with multiple devices such as there can only be
+                one training and/or inference graph associated with this device.  If multiple graphs are used, they must be compiled using
+                MLCGraphCompilationOptionsLinkGraphs specified in compileOptions and the multiple graphs should be linked together
+                with linkWithGraphs.
  */
 MLCOMPUTE_CLASS_AVAILABLE_STARTING(macos(11.0), ios(14.0), tvos(14.0))
 @interface MLCDevice : NSObject<NSCopying>
@@ -45,6 +51,14 @@
  */
 + (instancetype _Nullable)deviceWithType:(MLCDeviceType)type;
 
+/*! @abstract   Create a MLCDevice object that uses multiple devices if available
+    @param      type    A device type
+    @param      selectsMultipleComputeDevices    A boolean to indicate whether to select multiple compute devices
+    @return     A new device object
+ */
++ (instancetype _Nullable)deviceWithType:(MLCDeviceType)type
+           selectsMultipleComputeDevices:(BOOL)selectsMultipleComputeDevices;
+
 /*! @abstract   Create a MLCDevice object
     @discussion This method can be used by developers to select specific GPUs
     @param      gpus    List of Metal devices
diff -ruN /Applications/Xcode_12.1.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCGraph.h /Applications/Xcode_12.1.1-RC.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCGraph.h
--- /Applications/Xcode_12.1.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCGraph.h	2020-09-30 21:19:18.000000000 -0400
+++ /Applications/Xcode_12.1.1-RC.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCGraph.h	2020-10-13 08:44:34.000000000 -0400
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
diff -ruN /Applications/Xcode_12.1.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCInferenceGraph.h /Applications/Xcode_12.1.1-RC.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCInferenceGraph.h
--- /Applications/Xcode_12.1.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCInferenceGraph.h	2020-09-29 16:17:47.000000000 -0400
+++ /Applications/Xcode_12.1.1-RC.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCInferenceGraph.h	2020-10-13 05:29:29.000000000 -0400
@@ -80,14 +80,11 @@
     @param      graphs     The list of inference graphs to link
     @return     A boolean indicating success or failure
  */
-- (BOOL)linkWithGraphs:(NSArray<MLCInferenceGraph *> * _Nullable)graphs
+- (BOOL)linkWithGraphs:(NSArray<MLCInferenceGraph *> *)graphs
     NS_SWIFT_NAME(link(with:));
 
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
diff -ruN /Applications/Xcode_12.1.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCOptimizer.h /Applications/Xcode_12.1.1-RC.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCOptimizer.h
--- /Applications/Xcode_12.1.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCOptimizer.h	2020-09-29 16:17:47.000000000 -0400
+++ /Applications/Xcode_12.1.1-RC.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCOptimizer.h	2020-10-13 05:29:29.000000000 -0400
@@ -19,7 +19,7 @@
 /*! @class      MLCOptimizer
     @discussion The MLCOptimizer specifies a base optimizer.
  */
-MLCOMPUTE_CLASS_AVAILABLE_STARTING(macos(10.15), ios(14.0), tvos(14.0))
+MLCOMPUTE_CLASS_AVAILABLE_STARTING(macos(11.0), ios(14.0), tvos(14.0))
 @interface  MLCOptimizer : NSObject<NSCopying>
 
 /*! @property   learningRate
diff -ruN /Applications/Xcode_12.1.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCReshapeLayer.h /Applications/Xcode_12.1.1-RC.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCReshapeLayer.h
--- /Applications/Xcode_12.1.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCReshapeLayer.h	2020-09-29 16:17:48.000000000 -0400
+++ /Applications/Xcode_12.1.1-RC.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCReshapeLayer.h	2020-10-13 05:29:30.000000000 -0400
@@ -19,7 +19,7 @@
 /*! @class      MLCReshapeLayer
     @abstract   A reshape layer
  */
-MLCOMPUTE_CLASS_AVAILABLE_STARTING(macos(10.15), ios(14.0), tvos(14.0))
+MLCOMPUTE_CLASS_AVAILABLE_STARTING(macos(11.0), ios(14.0), tvos(14.0))
 @interface MLCReshapeLayer : MLCLayer
 
 /*! @abstract   Create a reshape layer
diff -ruN /Applications/Xcode_12.1.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCSGDOptimizer.h /Applications/Xcode_12.1.1-RC.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCSGDOptimizer.h
--- /Applications/Xcode_12.1.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCSGDOptimizer.h	2020-09-29 16:17:47.000000000 -0400
+++ /Applications/Xcode_12.1.1-RC.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCSGDOptimizer.h	2020-10-13 05:29:28.000000000 -0400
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
diff -ruN /Applications/Xcode_12.1.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCSliceLayer.h /Applications/Xcode_12.1.1-RC.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCSliceLayer.h
--- /Applications/Xcode_12.1.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCSliceLayer.h	2020-09-29 16:17:46.000000000 -0400
+++ /Applications/Xcode_12.1.1-RC.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCSliceLayer.h	2020-10-13 05:29:28.000000000 -0400
@@ -14,7 +14,7 @@
 /*! @abstract   Slice layer is used to slice a given source.
  *  @discussion Slicing should not decrease the tensor dimension.
  *              The start, end and stride vectors must have the same number of dimension as the source tensor.
- *              Only positive stride is supported. Slice on batch dimension is not supported.
+ *              Only positive stride is supported. 
  */
 MLCOMPUTE_CLASS_AVAILABLE_STARTING(macos(11.0), ios(14.0), tvos(14.0))
 @interface MLCSliceLayer : MLCLayer
diff -ruN /Applications/Xcode_12.1.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCTensor.h /Applications/Xcode_12.1.1-RC.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCTensor.h
--- /Applications/Xcode_12.1.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCTensor.h	2020-09-29 16:17:47.000000000 -0400
+++ /Applications/Xcode_12.1.1-RC.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCTensor.h	2020-10-13 08:44:33.000000000 -0400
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
diff -ruN /Applications/Xcode_12.1.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCTensorOptimizerDeviceData.h /Applications/Xcode_12.1.1-RC.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCTensorOptimizerDeviceData.h
--- /Applications/Xcode_12.1.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCTensorOptimizerDeviceData.h	2020-09-29 16:14:50.000000000 -0400
+++ /Applications/Xcode_12.1.1-RC.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCTensorOptimizerDeviceData.h	2020-10-13 05:26:27.000000000 -0400
@@ -12,7 +12,6 @@
 @interface MLCTensorOptimizerDeviceData : NSObject<NSCopying>
 
 + (instancetype)new NS_UNAVAILABLE;
-- (instancetype)init;
 
 @end
 
diff -ruN /Applications/Xcode_12.1.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCTrainingGraph.h /Applications/Xcode_12.1.1-RC.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCTrainingGraph.h
--- /Applications/Xcode_12.1.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCTrainingGraph.h	2020-09-30 21:19:18.000000000 -0400
+++ /Applications/Xcode_12.1.1-RC.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCTrainingGraph.h	2020-10-13 08:44:34.000000000 -0400
@@ -111,7 +111,7 @@
     @param      graphs       The list of training graphs to link
     @return     A boolean indicating success or failure
  */
-- (BOOL)linkWithGraphs:(NSArray<MLCTrainingGraph *> * _Nullable)graphs;
+- (BOOL)linkWithGraphs:(NSArray<MLCTrainingGraph *> *)graphs;
 
 /*! @abstract   Get the gradient tensor for an input tensor
     @param      input   The input tensor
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
diff -ruN /Applications/Xcode_12.1.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCTypes.h /Applications/Xcode_12.1.1-RC.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCTypes.h
--- /Applications/Xcode_12.1.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCTypes.h	2020-09-30 21:19:19.000000000 -0400
+++ /Applications/Xcode_12.1.1-RC.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCTypes.h	2020-10-13 08:44:35.000000000 -0400
@@ -41,6 +41,9 @@
     /*! The 64-bit integer data type.
      */
     MLCDataTypeInt64   = 5,
+    /*! The 32-bit integer data type.
+     */
+    MLCDataTypeInt32   = 7,
 
     // Must be last
     MLCDataTypeCount   NS_SWIFT_UNAVAILABLE(""), // holds the number of MLCDataTypes
@@ -81,9 +84,6 @@
     MLCDeviceTypeGPU NS_SWIFT_NAME(gpu) = 1,
     /*! The any device type.  When selected, the framework will automatically use the appropriate devices to achieve the best
      *  performance.
-     *
-     *  @discussion On configurations where multiple GPUs are available such as on the Mac Pro, the framework will also transparently
-     *      schedule the execution across multiple GPUs.
      */
     MLCDeviceTypeAny = 2,
 

```