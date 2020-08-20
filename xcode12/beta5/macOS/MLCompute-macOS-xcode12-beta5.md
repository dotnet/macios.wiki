# MLCompute.framework
https://github.com/xamarin/xamarin-macios/pull/9406

``` diff
diff -ruN /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCActivationLayer.h /Applications/Xcode_12.0.0-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCActivationLayer.h
--- /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCActivationLayer.h	2020-07-30 08:14:51.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCActivationLayer.h	2020-08-13 07:35:19.000000000 -0400
@@ -106,21 +106,20 @@
 @property (nonatomic, class, readonly) MLCActivationLayer *eluLayer;
 
 /*! @abstract   Create an ELU activation layer
-    @param      alpha   The alpha value for the ELU formation
+    @param      a   The \p a value for the ELU formation
     @return     A new activation layer
  */
-+ (instancetype)eluLayerWithAlpha:(float)alpha
-    NS_SWIFT_NAME(elu(alpha:));
++ (instancetype)eluLayerWithA:(float)a
+    NS_SWIFT_NAME(elu(a:));
 
 /*! @abstract   Create a ReLUN activation layer
     @discussion This can be used to implement layers such as ReLU6 for example.
-    @param      alpha   The alpha value
-    @param      beta     The beta value
+    @param      a   The \p a value
+    @param      b   The \p b value
     @return     A new activation layer
  */
-+ (instancetype)relunLayerWithAlpha:(float)alpha
-                               beta:(float)beta
-    NS_SWIFT_NAME(relun(alpha:beta:));
++ (instancetype)relunLayerWithA:(float)a b:(float)b
+    NS_SWIFT_NAME(relun(a:b:));
 
 /*! @abstract   Create a log sigmoid activation layer
     @return     A new activation layer
@@ -138,11 +137,11 @@
 @property (nonatomic, class, readonly) MLCActivationLayer *celuLayer;
 
 /*! @abstract   Create a CELU activation layer
-    @param      alpha   The alpha value for the CELU formation
+    @param      a   The \p a value for the CELU formation
     @return     A new activation layer
  */
-+ (instancetype)celuLayerWithAlpha:(float)alpha
-    NS_SWIFT_NAME(celu(alpha:));
++ (instancetype)celuLayerWithA:(float)a
+    NS_SWIFT_NAME(celu(a:));
 
 /*! @abstract   Create a hard shrink activation layer
     @return     A new activation layer
@@ -150,11 +149,11 @@
 @property (nonatomic, class, readonly) MLCActivationLayer *hardShrinkLayer;
 
 /*! @abstract   Create a hard shrink activation layer
-    @param      lambda   The lambda value for the hard shrink formation
+    @param      a   The \p a value for the hard shrink formation
     @return     A new activation layer
  */
-+ (instancetype)hardShrinkLayerWithLambda:(float)lambda
-   NS_SWIFT_NAME(hardShrink(lambda:));
++ (instancetype)hardShrinkLayerWithA:(float)a
+   NS_SWIFT_NAME(hardShrink(a:));
 
 /*! @abstract   Create a soft shrink activation layer
     @return     A new activation layer
@@ -162,11 +161,11 @@
 @property (nonatomic, class, readonly) MLCActivationLayer *softShrinkLayer;
 
 /*! @abstract   Create a soft shrink activation layer
-    @param      lambda   The lambda value for the soft shrink formation
+    @param      a   The \p a value for the soft shrink formation
     @return     A new activation layer
  */
-+ (instancetype)softShrinkLayerWithLambda:(float)lambda
-    NS_SWIFT_NAME(softShrink(lambda:));
++ (instancetype)softShrinkLayerWithA:(float)a
+    NS_SWIFT_NAME(softShrink(a:));
 
 /*! @abstract   Create a TanhShrink activation layer
     @return     A new activation layer
diff -ruN /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCLayer.h /Applications/Xcode_12.0.0-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCLayer.h
--- /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCLayer.h	2020-07-30 08:14:52.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCLayer.h	2020-08-13 13:17:24.000000000 -0400
@@ -41,6 +41,13 @@
  */
 @property (readwrite, nonatomic) BOOL isDebuggingEnabled;
 
+/*! @abstract   Determine whether instances of this layer accept source tensors of the given data type on the given device.
+    @param      dataType   A data type of a possible input tensor to the layer
+    @param      device     A device
+    @return     A boolean indicating whether the data type is supported
+ */
++ (BOOL)supportsDataType:(MLCDataType)dataType onDevice:(MLCDevice *)device;
+
 /* This is a virtual base class. Make MLCLayer subclass objects instead. */
 + (instancetype)new NS_UNAVAILABLE;
 - (instancetype)init NS_UNAVAILABLE;
diff -ruN /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCLossLayer.h /Applications/Xcode_12.0.0-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCLossLayer.h
--- /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCLossLayer.h	2020-07-31 13:12:25.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCLossLayer.h	2020-08-13 13:11:27.000000000 -0400
@@ -14,7 +14,6 @@
 
 @class MLCDevice;
 @class MLCTensor;
-@protocol MLCCustomLossFunction;
 
 NS_ASSUME_NONNULL_BEGIN
 
diff -ruN /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCSGDOptimizer.h /Applications/Xcode_12.0.0-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCSGDOptimizer.h
--- /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCSGDOptimizer.h	2020-07-30 08:14:51.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCSGDOptimizer.h	2020-08-13 13:17:23.000000000 -0400
@@ -24,13 +24,6 @@
  */
 @property (readonly, nonatomic) float momentumScale;
 
-/*! @property   usesNestrovMomentum
-    @abstract   A boolean that specifies whether to apply nesterov momentum or not.
-    @discussion The default is false.
- */
-@property (readonly, nonatomic) BOOL usesNestrovMomentum
-    API_DEPRECATED("Please use -usesNesterovMomentum instead", macos(10.16, 11.0), ios(14.0, 14.0), tvos(14.0, 14.0));
-
 /*! @property   usesNesterovMomentum
     @abstract   A boolean that specifies whether to apply nesterov momentum or not.
     @discussion The default is false.
diff -ruN /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCTensor.h /Applications/Xcode_12.0.0-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCTensor.h
--- /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCTensor.h	2020-07-30 08:14:51.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCTensor.h	2020-08-13 13:11:26.000000000 -0400
@@ -72,7 +72,7 @@
 
 /*! @abstract   Create a MLCTensor object
     @discussion Create a tensor object without any data
-    @return     A new MLCTensorData object
+    @return     A new MLCTensor object
  */
 + (instancetype)tensorWithDescriptor:(MLCTensorDescriptor *)tensorDescriptor;
 
@@ -80,17 +80,25 @@
     @discussion Create a tensor object initialized with a random initializer such as Glorot Uniform.
     @param      tensorDescriptor              The tensor descriptor
     @param      randomInitializerType   The random initializer type
-    @return     A new MLCTensorData object
+    @return     A new MLCTensor object
  */
 + (instancetype)tensorWithDescriptor:(MLCTensorDescriptor *)tensorDescriptor
                randomInitializerType:(MLCRandomInitializerType)randomInitializerType;
 
+/*! @abstract   Create a MLCTensor object
+    @discussion Create a tensor object with a MLCTensorData object that specifies the tensor data buffer
+    @param      tensorDescriptor              The tensor descriptor
+    @param      fillData                      The scalar data to fill to tensor with
+    @return     A new MLCTensor object
+ */
++ (instancetype)tensorWithDescriptor:(MLCTensorDescriptor *)tensorDescriptor
+                        fillWithData:(NSNumber *)fillData;
 
 /*! @abstract   Create a MLCTensor object
     @discussion Create a tensor object with a MLCTensorData object that specifies the tensor data buffer
     @param      tensorDescriptor              The tensor descriptor
     @param      data                                         The random initializer type
-    @return     A new MLCTensorData object
+    @return     A new MLCTensor object
  */
 + (instancetype)tensorWithDescriptor:(MLCTensorDescriptor *)tensorDescriptor
                                 data:(MLCTensorData *)data;
@@ -100,7 +108,7 @@
 /*! @abstract   Create a MLCTensor object
     @discussion Create a tensor object without any data.  The tensor data type is MLCDataTypeFloat32.
     @param      shape                           The tensor shape
-    @return     A new MLCTensorData object
+    @return     A new MLCTensor object
  */
 + (instancetype)tensorWithShape:(NSArray<NSNumber *> *)shape
     NS_REFINED_FOR_SWIFT;
@@ -110,7 +118,7 @@
                 The tensor data type is MLCDataTypeFloat32
     @param      shape                                       The tensor shape
     @param      randomInitializerType   The random initializer type
-    @return     A new MLCTensorData object
+    @return     A new MLCTensor object
  */
 + (instancetype)tensorWithShape:(NSArray<NSNumber *> *)shape
           randomInitializerType:(MLCRandomInitializerType)randomInitializerType
@@ -120,7 +128,7 @@
     @discussion Create a tensor object without any data
     @param      shape                           The tensor shape
     @param      dataType                    The tensor data type
-    @return     A new MLCTensorData object
+    @return     A new MLCTensor object
  */
 + (instancetype)tensorWithShape:(NSArray<NSNumber *> *)shape
                        dataType:(MLCDataType)dataType
@@ -131,20 +139,32 @@
     @param      shape                           The tensor shape
     @param      data                             The tensor data
     @param      dataType                    The tensor data type
-    @return     A new MLCTensorData object
+    @return     A new MLCTensor object
  */
 + (instancetype)tensorWithShape:(NSArray<NSNumber *> *)shape
                            data:(MLCTensorData *)data
                        dataType:(MLCDataType)dataType
     NS_REFINED_FOR_SWIFT;
 
+/*! @abstract   Create a MLCTensor object
+    @discussion Create a tensor object with data
+    @param      shape                  The tensor shape
+    @param      fillData               The scalar value to initialize the tensor data with
+    @param      dataType               The tensor data type
+    @return     A new MLCTensor object
+ */
++ (instancetype)tensorWithShape:(NSArray<NSNumber *> *)shape
+                   fillWithData:(NSNumber *)fillData
+                       dataType:(MLCDataType)dataType
+    NS_REFINED_FOR_SWIFT;
+
 /*! @abstract   Create a MLCTensor  object
     @discussion Create a NCHW tensor object with tensor data type = MLCDataTypeFloat32
     @param      width                           The tensor width
     @param      height                         The tensor height
     @param      featureChannelCount     Number of feature channels
     @param      batchSize                  The tensor batch size
-    @return     A new MLCTensorData object
+    @return     A new MLCTensor object
  */
 + (instancetype)tensorWithWidth:(NSUInteger)width
                          height:(NSUInteger)height
@@ -157,7 +177,7 @@
     @param      height                         The tensor height
     @param      featureChannelCount     Number of feature channels
     @param      batchSize                  The tensor batch size
-    @param      fillWithData           The scalar value to initialize the tensor data with
+    @param      fillData           The scalar value to initialize the tensor data with
     @param      dataType                    The tensor data type
     @return     A new MLCTensorData object
  */
@@ -165,7 +185,7 @@
                          height:(NSUInteger)height
             featureChannelCount:(NSUInteger)featureChannelCount
                       batchSize:(NSUInteger)batchSize
-                   fillWithData:(float)fillWithData
+                   fillWithData:(float)fillData
                        dataType:(MLCDataType)dataType;
 
 /*! @abstract   Create a MLCTensor  object
@@ -176,7 +196,7 @@
     @param      featureChannelCount                Number of feature channels
     @param      batchSize                              The tensor batch size
     @param      randomInitializerType   The random initializer type
-    @return     A new MLCTensorData object
+    @return     A new MLCTensor object
  */
 + (instancetype)tensorWithWidth:(NSUInteger)width
                          height:(NSUInteger)height
@@ -192,7 +212,7 @@
     @param      featureChannelCount     Number of feature channels
     @param      batchSize                  The tensor batch size
     @param      data                             The tensor data
-    @return     A new MLCTensorData object
+    @return     A new MLCTensor object
  */
 + (instancetype)tensorWithWidth:(NSUInteger)width
                          height:(NSUInteger)height
@@ -209,7 +229,7 @@
     @param      batchSize                  The tensor batch size
     @param      data                             The tensor data
     @param      dataType                    The tensor data type
-    @return     A new MLCTensorData object
+    @return     A new MLCTensor object
  */
 + (instancetype)tensorWithWidth:(NSUInteger)width
                          height:(NSUInteger)height
@@ -224,7 +244,7 @@
     @param      sequenceLength       The length of sequences stored in the tensor
     @param      featureChannelCount     Number of feature channels
     @param      batchSize                  The tensor batch size
-    @return     A new MLCTensorData object
+    @return     A new MLCTensor object
  */
 + (instancetype)tensorWithSequenceLength:(NSUInteger)sequenceLength
                      featureChannelCount:(NSUInteger)featureChannelCount
@@ -238,7 +258,7 @@
     @param      featureChannelCount                 Number of feature channels
     @param      batchSize                              The tensor batch size
     @param      randomInitializerType   The random initializer type
-    @return     A new MLCTensorData object
+    @return     A new MLCTensor object
  */
 + (instancetype)tensorWithSequenceLength:(NSUInteger)sequenceLength
                      featureChannelCount:(NSUInteger)featureChannelCount
@@ -252,7 +272,7 @@
     @param      featureChannelCount     Number of feature channels
     @param      batchSize                  The tensor batch size
     @param      data                             The tensor data
-    @return     A new MLCTensorData object
+    @return     A new MLCTensor object
  */
 + (instancetype)tensorWithSequenceLength:(NSUInteger)sequenceLength
                      featureChannelCount:(NSUInteger)featureChannelCount
@@ -268,7 +288,7 @@
     @param      featureChannelCount                 Number of feature channels
     @param      batchSize                              The tensor batch size
     @param      randomInitializerType   The random initializer type
-    @return     A new MLCTensorData object
+    @return     A new MLCTensor object
  */
 + (instancetype _Nullable)tensorWithSequenceLengths:(NSArray<NSNumber *> *)sequenceLengths
                                     sortedSequences:(BOOL)sortedSequences
@@ -285,7 +305,7 @@
     @param      featureChannelCount     Number of feature channels
     @param      batchSize                  The tensor batch size
     @param      data                             The tensor data
-    @return     A new MLCTensorData object
+    @return     A new MLCTensor object
  */
 + (instancetype _Nullable)tensorWithSequenceLengths:(NSArray<NSNumber *> *)sequenceLengths
                                     sortedSequences:(BOOL)sortedSequences
@@ -310,7 +330,7 @@
     @return     Returns YES if success, NO if there is a failure.
  */
 - (BOOL)optimizerData:(NSArray<MLCTensorData *> *)optimizerData
-    API_DEPRECATED("Please use -setOptimizerData: instead", macos(10.16, 11.0), ios(14.0, 14.0), tvos(14.0, 14.0));
+    API_DEPRECATED("Please use -bindOptimizerData:deviceData: instead", macos(10.16, 11.0), ios(14.0, 14.0), tvos(14.0, 14.0));
 
 /*! @abstract   Synchronize the data in host memory.
     @discussion Synchronize the data in host memory i.e. tensor.data with latest contents in device memory
diff -ruN /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCTrainingGraph.h /Applications/Xcode_12.0.0-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCTrainingGraph.h
--- /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCTrainingGraph.h	2020-07-30 08:14:52.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCTrainingGraph.h	2020-08-13 07:35:19.000000000 -0400
@@ -35,6 +35,9 @@
 /*! @property   The device memory size used by the training graph
     @abstract   Returns the total size in bytes of device memory used for all intermediate tensors
                 for forward, gradient passes and optimizer update for all layers in the training graph.
+                We recommend executing an iteration before checking the device memory size as
+                the buffers needed get allocated when the corresponding pass such as gradient,
+                optimizer update is executed.
     @return     A NSUInteger value
  */
 @property (readonly, nonatomic) NSUInteger   deviceMemorySize;
@@ -46,20 +49,6 @@
     @param      optimizer           The optimizer to use
     @return     A new training graph object
  */
-+ (instancetype)trainingGraphWithGraphObjects:(NSArray<MLCGraph *> *)graphObjects
-                                    lossLayer:(MLCLayer * _Nullable)lossLayer
-                                    optimizer:(MLCOptimizer * _Nullable)optimizer
-    API_DEPRECATED("Please use +graphWithGraphObjects:lossLayer:optimizer: instead",
-                   macos(10.16, 11.0), ios(14.0, 14.0), tvos(14.0, 14.0))
-    NS_REFINED_FOR_SWIFT;
-
-/*! @abstract   Create a training graph
-    @param      graphObjects    The layers from these graph objects will be added to the training graph
-    @param      lossLayer           The loss layer to use.  The loss layer can also be added to the training graph
-                              using nodeWithLayer:sources:lossLabels
-    @param      optimizer           The optimizer to use
-    @return     A new training graph object
- */
 + (instancetype)graphWithGraphObjects:(NSArray<MLCGraph *> *)graphObjects
                             lossLayer:(MLCLayer * _Nullable)lossLayer
                             optimizer:(MLCOptimizer * _Nullable)optimizer;
@@ -124,6 +113,11 @@
  */
 - (BOOL)linkWithGraphs:(NSArray<MLCTrainingGraph *> * _Nullable)graphs;
 
+/*! @abstract   Get the gradient tensor for an input tensor
+    @param      input   The input tensor
+    @return     The gradient tensor
+ */
+- (MLCTensor * _Nullable)gradientTensorForInput:(MLCTensor *)input;
 
 /*! @abstract   Get the source gradient tensors for a layer in the training graph
     @param      layer   A layer in the training graph
diff -ruN /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCTypes.h /Applications/Xcode_12.0.0-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCTypes.h
--- /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCTypes.h	2020-07-30 08:14:52.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCTypes.h	2020-08-13 13:17:25.000000000 -0400
@@ -17,8 +17,8 @@
 
 @class MLCTensor;
 
-// A notification when executeWithInputs:batchSize:options:completionHandler: has finished
-// error   If an error occurs, more information might be found here.
+/*! @abstract A callback completion handler you execute when a graph finishes execution.
+ */
 typedef void (^MLCGraphCompletionHandler)(MLCTensor __autoreleasing * _Nullable resultTensor,
                                           NSError * _Nullable error,
                                           NSTimeInterval executionTime);
@@ -26,14 +26,20 @@
 #pragma mark - General Types
 
 /*!
- @enum      MLCDataType
- @abstract  The tensor data type
+ *  @enum      MLCDataType
+ *  @abstract  A tensor data type.
  */
 MLCOMPUTE_ENUM_AVAILABLE_STARTING(macos(11.0), ios(14.0), tvos(14.0))
 typedef NS_ENUM(int32_t, MLCDataType) {
     MLCDataTypeInvalid NS_SWIFT_UNAVAILABLE("") = 0,
+    /*! The 32-bit floating-point data type.
+     */
     MLCDataTypeFloat32 = 1,
+    /*! The Boolean data type.
+     */
     MLCDataTypeBoolean = 4,
+    /*! The 64-bit integer data type.
+     */
     MLCDataTypeInt64   = 5,
 
     // Must be last
@@ -41,14 +47,20 @@
 };
 
 /*!
-@enum      MLCRandomInitializerType
-@abstract  The random initializer type to use for initializaing tensor data when a tensor is created
-*/
+ *  @enum      MLCRandomInitializerType
+ *  @abstract  An initializer type you use to create a tensor with random data.
+ */
 MLCOMPUTE_ENUM_AVAILABLE_STARTING(macos(11.0), ios(14.0), tvos(14.0))
 typedef NS_ENUM(int32_t, MLCRandomInitializerType) {
     MLCRandomInitializerTypeInvalid       NS_SWIFT_UNAVAILABLE("") = 0,
+    /*! The uniform random initializer type.
+     */
     MLCRandomInitializerTypeUniform       = 1,
+    /*! The glorot uniform random initializer type.
+     */
     MLCRandomInitializerTypeGlorotUniform = 2,
+    /*! The Xavier random initializer type.
+     */
     MLCRandomInitializerTypeXavier        = 3,
 
     // Must be last
@@ -56,17 +68,23 @@
 };
 
 /*!
-@enum       MLCDeviceType
-@abstract   The device type to use to execute the training or prediction graph
-@discussion Developers can select a specific device type such as CPU or GPU where the training or prediction graph will be executed.
-            If MLCDeviceTypeAny is selected, MLCompute will select the appropriate device type based on appropriate heuristics computed
-            for the training graph and execute the graph on the CPU or GPU.  On configurations where multiple GPUs are available such as on the MacPro,
-            MLCompute will also transparently schedule the execution across multiple GPUs.
-*/
+ *  @enum       MLCDeviceType
+ *  @abstract   A device type for execution of a neural network.
+ */
 MLCOMPUTE_ENUM_AVAILABLE_STARTING(macos(11.0), ios(14.0), tvos(14.0))
 typedef NS_ENUM(int32_t, MLCDeviceType) {
+    /*! The CPU device type.
+     */
     MLCDeviceTypeCPU NS_SWIFT_NAME(cpu) = 0,
+    /*! The GPU device type.  When selected, the framework will use a GPU.
+     */
     MLCDeviceTypeGPU NS_SWIFT_NAME(gpu) = 1,
+    /*! The any device type.  When selected, the framework will automatically use the appropriate devices to achieve the best
+     *  performance.
+     *
+     *  @discussion On configurations where multiple GPUs are available such as on the Mac Pro, the framework will also transparently
+     *      schedule the execution across multiple GPUs.
+     */
     MLCDeviceTypeAny = 2,
 
     // Must be last
@@ -74,43 +92,81 @@
 };
 
 /*!
-@enum       MLCGraphCompilationOptions
-@abstract   Options passed when compiling a graph.  This is a bitmask.
-@discussion This is passed as an argument to the compileWithOptions method avalable on MLCTrainingGraph and MLCInferenceGraph                             
-*/
+ *  @enum       MLCGraphCompilationOptions
+ *  @abstract   A bitmask that specifies the options you use when compiling a graph.
+ *  @discussion This is passed as an argument to the compileWithOptions method avalable on MLCTrainingGraph and MLCInferenceGraph
+ */
 MLCOMPUTE_ENUM_AVAILABLE_STARTING(macos(11.0), ios(14.0), tvos(14.0))
 typedef NS_OPTIONS(uint64_t, MLCGraphCompilationOptions) {
+    /*! No graph compilation options.
+     */
     MLCGraphCompilationOptionsNone                 = 0x00,
+    /*! The option to debug layers during graph compilation.
+     *
+     *  @discussion Include this option to disable various optimizations such as layer fusion, and ensure the framework synchronizes
+     *      the resulting forward and gradients tensors host memory with device memory, for layers marked as debuggable.
+     */
     MLCGraphCompilationOptionsDebugLayers          = 0x01,
+    /*! The option to disable layer fusion during graph compilation.
+     *
+     *  @discussion Include this option to disable fusion of layers, which is an important optimization that helps performance and
+     *      memory footprint.
+     *  */
     MLCGraphCompilationOptionsDisableLayerFusion   = 0x02,
+    /*! The option to link graphs during graph compilation.
+     *
+     *  @discussion Include this option when you link together one or more sub-graphs when executing the forward, gradient, and
+     *      optimizer update. For example, if the full computation graph includes a layer that the framework doesn’t support, you’ll
+     *      need to create multiple sub-graphs and link them together using \p MLCGraphCompilationOptionsLinkGraphs. When doing so,
+     *      include this option when you call \p -compileWithOptions: for graphs you want to link together.
+     */
     MLCGraphCompilationOptionsLinkGraphs           = 0x04,
+    /*! The option to compute all gradients during graph compilation.
+     *
+     *  @discussion Include this option to compute gradients for layers with or without parameters that only take input tensors.
+     *      For example, if the first layer of a graph is a convolution layer, the framework only computes the gradients for weights
+     *      and biases associated with the convolution layer, but not the gradients for the input. Include this option if you want to
+     *      compute all gradients for the input.
+     */
     MLCGraphCompilationOptionsComputeAllGradients  = 0x08,
 };
 
 /*!
-@enum       MLCExecutionOptions
-@abstract   Options passed when executing a graph.  This is a bitmask.
-*/
+ *  @enum       MLCExecutionOptions
+ *  @abstract   A bitmask that specifies the options you’ll use when executing a graph.
+ */
 MLCOMPUTE_ENUM_AVAILABLE_STARTING(macos(11.0), ios(14.0), tvos(14.0))
 typedef NS_OPTIONS(uint64_t, MLCExecutionOptions) {
     MLCExecutionOptionsNone = 0x00,
-    /*!  When specified in options argument to executeWithInputs method of a MLCTrainingGraph or MLCInferenceGraph,
-         the input tensors are not written to device memory associated with these tensors when the graph is executed using
-         the executeWithInputsData method.
+    /*! The option to skip writing input data to device memory.
+     *
+     *  @discussion this option to prevent writing the input tensors to device memory associated with these tensors when the framework
+     *      executes the graph.
      */
     MLCExecutionOptionsSkipWritingInputDataToDevice = 0x01,
 
-    /*!  Wait until execution of graph on specified device is completed before returning from the execute method called.
+    /*! The option to execute the graph synchronously.
+     *
+     *  @discussion Include this option to wait until execution of the graph on specified device finishes before returning from the
+     *      \p execute method.
      */
     MLCExecutionOptionsSynchronous = 0x02,
 
-    /*!  Return profliling information in the callback specified as an argument to the graph execute method.
-         MLCompute will report device execution time in the callback
+    /*! The option to return profiling information in the callback before returning from execution.
+     *
+     *  @discussion Inlcude this option to return profliling information in the graph execute completion handler callback, including
+     *      device execution time.
      */
     MLCExecutionOptionsProfiling = 0x04,
 
-    /*!  When set in options argument specified with executeForwardWithBatchSize, we will execute the forward pass of training graph for inference only
-         When set in options argument specified with executeWithInputsData, only the forward pass of training graph will be executed for inference only.
+    /*! The option to execute the forward pass for inference only.
+     *
+     *  @discussion If you include this option and execute a training graph using one of the \p execute methods, such as
+     *  \p -executeWithInputsData:lossLabelsData:lossLabelWeightsData:batchSize:options:completionHandler: , the framework only
+     *      executes the forward pass of the training graph, and it executes that forward pass for inference only.
+     *
+     *      If you include this option and execute a training graph using one of the executeForward methods, such as
+     *      \p -executeForwardWithBatchSize:options:completionHandler:), the framework executes the forward pass for inference only.
      */
     MLCExecutionOptionsForwardForInference = 0x08
 };
@@ -118,36 +174,88 @@
 #pragma mark - Layers
 
 /*!
-@enum       MLCArithmeticOperation
-@abstract   The list of supported arithmetic operations.
-*/
+ *  @enum       MLCArithmeticOperation
+ *  @abstract   The list of supported arithmetic operations.
+ */
 MLCOMPUTE_ENUM_AVAILABLE_STARTING(macos(11.0), ios(14.0), tvos(14.0))
 typedef NS_ENUM(int32_t, MLCArithmeticOperation) {
+    /*! An operation that calculates the elementwise sum of its two inputs.
+     */
     MLCArithmeticOperationAdd      = 0,
+    /*! An operation that calculates the elementwise difference of its two inputs.
+     */
     MLCArithmeticOperationSubtract = 1,
+    /*! An operation that calculates the elementwise product of its two inputs.
+     */
     MLCArithmeticOperationMultiply = 2,
+    /*! An operation that calculates the elementwise division of its two inputs.
+     */
     MLCArithmeticOperationDivide   = 3,
+    /*! An operation that calculates the elementwise floor of its two inputs.
+     */
     MLCArithmeticOperationFloor    = 4,
+    /*! An operation that calculates the elementwise round of its inputs.
+     */
     MLCArithmeticOperationRound    = 5,
+    /*! An operation that calculates the elementwise ceiling of its inputs.
+     */
     MLCArithmeticOperationCeil     = 6,
+    /*! An operation that calculates the elementwise square root of its inputs.
+     */
     MLCArithmeticOperationSqrt     = 7,
+    /*! An operation that calculates the elementwise reciprocal of the square root of its inputs.
+     */
     MLCArithmeticOperationRsqrt    = 8,
+    /*! An operation that calculates the elementwise sine of its inputs.
+     */
     MLCArithmeticOperationSin      = 9,
+    /*! An operation that calculates the elementwise cosine of its inputs.
+     */
     MLCArithmeticOperationCos      = 10,
+    /*! An operation that calculates the elementwise tangent of its inputs.
+     */
     MLCArithmeticOperationTan      = 11,
+    /*! An operation that calculates the elementwise inverse sine of its inputs.
+     */
     MLCArithmeticOperationAsin     = 12,
+    /*! An operation that calculates the elementwise inverse cosine of its inputs.
+     */
     MLCArithmeticOperationAcos     = 13,
+    /*! An operation that calculates the elementwise inverse tangent of its inputs.
+     */
     MLCArithmeticOperationAtan     = 14,
+    /*! An operation that calculates the elementwise hyperbolic sine of its inputs.
+     */
     MLCArithmeticOperationSinh     = 15,
+    /*! An operation that calculates the elementwise hyperbolic cosine of its inputs.
+     */
     MLCArithmeticOperationCosh     = 16,
+    /*! An operation that calculates the elementwise hyperbolic tangent of its inputs.
+     */
     MLCArithmeticOperationTanh     = 17,
+    /*! An operation that calculates the elementwise inverse hyperbolic sine of its inputs.
+     */
     MLCArithmeticOperationAsinh    = 18,
+    /*! An operation that calculates the elementwise inverse hyperbolic cosine of its inputs.
+     */
     MLCArithmeticOperationAcosh    = 19,
+    /*! An operation that calculates the elementwise inverse hyperbolic tangent of its inputs.
+     */
     MLCArithmeticOperationAtanh    = 20,
+    /*! An operation that calculates the elementwise first input raised to the power of its second input.
+     */
     MLCArithmeticOperationPow      = 21,
+    /*! An operation that calculates the elementwise result of e raised to the power of its input.
+     */
     MLCArithmeticOperationExp      = 22,
+    /*! An operation that calculates the elementwise result of 2 raised to the power of its input.
+     */
     MLCArithmeticOperationExp2     = 23,
+    /*! An operation that calculates the elementwise natural logarithm of its input.
+     */
     MLCArithmeticOperationLog      = 24,
+    /*! An operation that calculates the elementwise base 2 logarithm of its input.
+     */
     MLCArithmeticOperationLog2     = 25,
 
     // Must be last
@@ -155,19 +263,37 @@
 };
 
 /*!
-@enum       MLCLossType
-@abstract   The list of supported loss functions.
-*/
+ *  @enum       MLCLossType
+ *  @abstract   A loss function.
+ */
 MLCOMPUTE_ENUM_AVAILABLE_STARTING(macos(11.0), ios(14.0), tvos(14.0))
 typedef NS_ENUM(int32_t, MLCLossType) {
+    /*! The mean absolute error loss.
+     */
     MLCLossTypeMeanAbsoluteError       = 0,
+    /*! The mean squared error loss.
+     */
     MLCLossTypeMeanSquaredError        = 1,
+    /*! The softmax cross entropy loss.
+     */
     MLCLossTypeSoftmaxCrossEntropy     = 2,
+    /*! The sigmoid cross entropy loss.
+     */
     MLCLossTypeSigmoidCrossEntropy     = 3,
+    /*! The categorical cross entropy loss.
+     */
     MLCLossTypeCategoricalCrossEntropy = 4,
+    /*! The hinge loss.
+     */
     MLCLossTypeHinge                   = 5,
+    /*! The Huber loss.
+     */
     MLCLossTypeHuber                   = 6,
+    /*! The cosine distance loss.
+     */
     MLCLossTypeCosineDistance          = 7,
+    /*! The log loss.
+     */
     MLCLossTypeLog                     = 8,
 
     // Must be last
@@ -175,113 +301,218 @@
 };
 
 /*!
-@enum       MLCActivationType
-@abstract   The neuron aka activation type
-*/
+ * @enum       MLCActivationType
+ * @abstract   An activation type that you specify for an activation descriptor.
+ */
 MLCOMPUTE_ENUM_AVAILABLE_STARTING(macos(11.0), ios(14.0), tvos(14.0))
 typedef NS_ENUM(int32_t, MLCActivationType) {
-    MLCActivationTypeNone                                               = 0,
-    /*! Rectified Linear Unit: f(x) = x >= 0 ? x : a * x
+    /*! The identity activation type.
      */
-    MLCActivationTypeReLU          NS_SWIFT_NAME(relu)           = 1,
-    /*! f(x) = a * x + b
+    MLCActivationTypeNone                                               = 0,
+    /*! The ReLU activation type.
+     *  @discussion This activation type implements the following function:
+     *  \code
+     *  f(x) = x >= 0 ? x : a * x
+     *  \endcode
+     */
+    MLCActivationTypeReLU                 NS_SWIFT_NAME(relu)           = 1,
+    /*! The linear activation type.
+     *  @discussion This activation type implements the following function:
+     *  \code
+     *  f(x) = a * x + b
+     *  \endcode
      */
     MLCActivationTypeLinear                                             = 2,
-    /*! f(x) = 1 / (1 + e^-x)
+    /*! The sigmoid activation type.
+     *  @discussion This activation type implements the following function:
+     *  \code
+     *  f(x) = 1 / (1 + e⁻ˣ)
+     *  \endcode
      */
     MLCActivationTypeSigmoid                                            = 3,
-    /*! f(x) = clamp((x * a) + b, 0, 1)
+    /*! The hard sigmoid activation type.
+     *  @discussion This activation type implements the following function:
+     *  \code
+     *  f(x) = clamp((x * a) + b, 0, 1)
+     *  \endcode
      */
     MLCActivationTypeHardSigmoid                                        = 4,
-    /*! f(x) = a * tanh(b * x)
+    /*! The hyperbolic tangent (TanH) activation type.
+     *  @discussion This activation type implements the following function:
+     *  \code
+     *  f(x) = a * tanh(b * x)
+     *  \endcode
      */
     MLCActivationTypeTanh                                               = 5,
-    /*! f(x) = fabs(x)
+    /*! The absolute activation type.
+     *  @discussion This activation type implements the following function:
+     *  \code
+     *  f(x) = fabs(x)
+     *  \endcode
      */
     MLCActivationTypeAbsolute                                           = 6,
-    /*! f(x) = a * log(1 + e^(b * x))
+    /*! The parametric soft plus activation type.
+     *  @discussion This activation type implements the following function:
+     *  \code
+     *  f(x) = a * log(1 + e^(b * x))
+     *  \endcode
      */
     MLCActivationTypeSoftPlus                                           = 7,
-    /*! f(x) = x / (1 + abs(x))
+    /*! The parametric soft sign activation type.
+     *  @discussion This activation type implements the following function:
+     *  \code
+     *  f(x) = x / (1 + abs(x))
+     *  \endcod
      */
     MLCActivationTypeSoftSign                                           = 8,
-    /*! Exponential Linear Unit: f(x) = x >= 0 ? x : a * (exp(x) - 1)
-     */
-    MLCActivationTypeELU           NS_SWIFT_NAME(elu)            = 9,
-    /*! Clamped Rectified Linear Unit: f(x) = min((x >= 0 ? x : a * x), b)
-     */
-    MLCActivationTypeReLUN         NS_SWIFT_NAME(relun)          = 10,
-    /*! f(x) = log(1 / (1 + exp(-x)))
+    /*! The parametric ELU activation type.
+     *  @discussion This activation type implements the following function:
+     *  \code
+     *  f(x) = x >= 0 ? x : a * (exp(x) - 1)
+     *  \endcode
+     */
+    MLCActivationTypeELU                  NS_SWIFT_NAME(elu)            = 9,
+    /*! The ReLUN activation type.
+     *  @discussion This activation type implements the following function:
+     *  \code
+     *  f(x) = min((x >= 0 ? x : a * x), b)
+     *  \endcode
+     */
+    MLCActivationTypeReLUN                NS_SWIFT_NAME(relun)          = 10,
+    /*! The log sigmoid activation type.
+     *  @discussion This activation type implements the following function:
+     *  \code
+     *  f(x) = log(1 / (1 + exp(-x)))
+     *  \endcode
      */
     MLCActivationTypeLogSigmoid                                         = 11,
-    /*! f(x) = scale * (max(0,x) + min(0, α * (exp(x)−1)))
-     */
-    MLCActivationTypeSELU          NS_SWIFT_NAME(selu)           = 12,
-    /*! Scaled Exponential Linear Unit: f(x) = max(0,x)+min(0, α * (exp(x/α)−1))
-     */
-    MLCActivationTypeCELU          NS_SWIFT_NAME(celu)           = 13,
-    /*! Continuously Differentiable Exponential Linear Unit: f(x) = x, if x > λ, x if x < -λ and 0 otherwise
+    /*! The SELU activation type.
+     *  @discussion This activation type implements the following function:
+     *  \code
+     *  f(x) = scale * (max(0, x) + min(0, α * (exp(x) − 1)))
+     *  \endcode
+     *  where:
+     *  \code
+     *  α = 1.6732632423543772848170429916717
+     *  scale = 1.0507009873554804934193349852946
+     *  \endcode
+     */
+    MLCActivationTypeSELU                 NS_SWIFT_NAME(selu)           = 12,
+    /*! The CELU activation type.
+     *  @discussion This activation type implements the following function:
+     *  \code
+     *  f(x) = max(0, x) + min(0, a * (exp(x / a) − 1))
+     *  \endcode
+     */
+    MLCActivationTypeCELU                 NS_SWIFT_NAME(celu)           = 13,
+    /*! The hard shrink activation type.
+     *  @discussion This activation type implements the following function:
+     *  \code
+     *  f(x) = x, if x > a or x < −a, else 0
+     *  \endcode
      */
     MLCActivationTypeHardShrink                                         = 14,
-    /*! f(x) = x - λ, if x > λ, x + λ if x < -λ and 0 otherwise
+    /*! The soft shrink activation type.
+     *  @discussion This activation type implements the following function:
+     *  \code
+     *  f(x) = x - a, if x > a, x + a, if x < −a, else 0
+     *  \endcode
      */
     MLCActivationTypeSoftShrink                                         = 15,
-    /*! f(x) = x - Tanh(x)
+    /*! The hyperbolic tangent (TanH) shrink activation type.
+     *  @discussion This activation type implements the following function:
+     *  \code
+     *  f(x) = x - tanh(x)
+     *  \endcode
      */
     MLCActivationTypeTanhShrink                                         = 16,
-    /*! f(x) = x, if x > threshold, value otherwise
+    /*! The threshold activation type.
+     *  @discussion This activation type implements the following function:
+     *  \code
+     *  f(x) = x, if x > a, else b
+     *  \endcode
      */
     MLCActivationTypeThreshold                                          = 17,
-    /*! Gaussian Error Linear Unit: f(x) = x * CDF(x)
+    /*! The GELU activation type.
+     *  @discussion This activation type implements the following function:
+     *  \code
+     *  f(x) = x * CDF(x)
+     *  \endcode
      */
-    MLCActivationTypeGELU          NS_SWIFT_NAME(gelu)        = 18,
+    MLCActivationTypeGELU                 NS_SWIFT_NAME(gelu)           = 18,
 
     // Must be last
-    MLCActivationTypeCount         NS_SWIFT_UNAVAILABLE(""),
+    MLCActivationTypeCount                NS_SWIFT_UNAVAILABLE(""),
 };
 
 /*!
-@enum       MLCConvolutionType
-@abstract   The convolution type specified with a convolution layer
-*/
+ * @enum       MLCConvolutionType
+ * @abstract   A convolution type that you specify for a convolution descriptor.
+ */
 MLCOMPUTE_ENUM_AVAILABLE_STARTING(macos(11.0), ios(14.0), tvos(14.0))
 typedef NS_ENUM(int32_t, MLCConvolutionType) {
+    /*! The standard convolution type.
+     */
     MLCConvolutionTypeStandard   = 0,
+    /*! The transposed convolution type.
+     */
     MLCConvolutionTypeTransposed = 1,
+    /*! The depthwise convolution type.
+     */
     MLCConvolutionTypeDepthwise  = 2,
 };
 
 /*!
-@enum       MLCPaddingPolicy
-@abstract   The padding policy specified with a convolution or pooling layer
-*/
+ * @enum       MLCPaddingPolicy
+ * @abstract   A padding policy that you specify for a convolution or pooling layer.
+ */
 MLCOMPUTE_ENUM_AVAILABLE_STARTING(macos(11.0), ios(14.0), tvos(14.0))
 typedef NS_ENUM(int32_t, MLCPaddingPolicy) {
+    /*! The "same" padding policy.
+     */
     MLCPaddingPolicySame           = 0,
+    /*! The "valid" padding policy.
+     */
     MLCPaddingPolicyValid          = 1,
+    /*! The choice to use explicitly specified padding sizes.
+     */
     MLCPaddingPolicyUsePaddingSize = 2,
 } NS_REFINED_FOR_SWIFT;
 
 /*!
-@enum       MLCPaddingType
-@abstract   The padding type specified with a MLCPaddingLayer
-*/
+ *  @enum       MLCPaddingType
+ *  @abstract   A padding type that you specify for a padding layer.
+ */
 MLCOMPUTE_ENUM_AVAILABLE_STARTING(macos(11.0), ios(14.0), tvos(14.0))
 typedef NS_ENUM(int32_t, MLCPaddingType) {
+    /*! The zero padding type.
+     */
     MLCPaddingTypeZero      = 0,
+    /*! The reflect padding type.
+     */
     MLCPaddingTypeReflect   = 1,
+    /*! The symmetric padding type.
+     */
     MLCPaddingTypeSymmetric = 2,
+    /*! The constant padding type.
+     */
     MLCPaddingTypeConstant  = 3,
 };
 
 /*!
-@enum       MLCPoolingType
-@abstract   The list of supported pooling functions.
-*/
+ *  @enum       MLCPoolingType
+ *  @abstract   A pooling function type for a pooling layer.
+ */
 MLCOMPUTE_ENUM_AVAILABLE_STARTING(macos(11.0), ios(14.0), tvos(14.0))
 typedef NS_ENUM(int32_t, MLCPoolingType) {
+    /*! The max pooling type.
+     */
     MLCPoolingTypeMax     = 1,
+    /*! The average pooling type.
+     */
     MLCPoolingTypeAverage = 2,
+    /*! The L2-norm pooling type.
+     */
     MLCPoolingTypeL2Norm  = 3,
 
     // Must be last
@@ -289,75 +520,128 @@
 } NS_REFINED_FOR_SWIFT;
 
 /*!
-@enum       MLCReductionType
-@abstract   The list of supported reductions functions that can be used with a MLCReductionLayer or a MLCLossLayer
-*/
+ *  @enum       MLCReductionType
+ *  @abstract   A reduction operation type.
+ */
 MLCOMPUTE_ENUM_AVAILABLE_STARTING(macos(11.0), ios(14.0), tvos(14.0))
 typedef NS_ENUM(int32_t, MLCReductionType) {
+    /*! No reduction.
+     */
     MLCReductionTypeNone                 = 0,
+    /*! The sum reduction.
+     */
     MLCReductionTypeSum                  = 1,
+    /*! The mean reduction.
+     */
     MLCReductionTypeMean                 = 2,
+    /*! The max reduction.
+     */
     MLCReductionTypeMax                  = 3,
+    /*! The min reduction.
+     */
     MLCReductionTypeMin                  = 4,
+    /*! The argmax reduction.
+     */
     MLCReductionTypeArgMax               = 5,
+    /*! The argmin reduction.
+     */
     MLCReductionTypeArgMin               = 6,
     MLCReductionTypeCount                NS_SWIFT_UNAVAILABLE(""),
 };
 
 /*!
-@enum       MLCRegularizationType
-@abstract   The regularization functions that can be used with an optimizer.
-*/
+ *  @enum       MLCRegularizationType
+ *  @abstract
+ */
 MLCOMPUTE_ENUM_AVAILABLE_STARTING(macos(11.0), ios(14.0), tvos(14.0))
 typedef NS_ENUM(int32_t, MLCRegularizationType) {
-    MLCRegularizationTypeNone = 0,
-    MLCRegularizationTypeL1   = 1,
-    MLCRegularizationTypeL2   = 2,
+    /*! No regularization.
+     */
+    MLCRegularizationTypeNone                   = 0,
+    /*! The L1 regularization.
+     */
+    MLCRegularizationTypeL1   NS_SWIFT_NAME(l1) = 1,
+    /*! The L2 regularization.
+     */
+    MLCRegularizationTypeL2   NS_SWIFT_NAME(l2) = 2,
 };
 
 /*!
-@enum       MLCSampleMode
-@abstract   The sampling mode specfiied with MLCUpsampleLayer
-*/
+ *  @enum       MLCSampleMode
+ *  @abstract   A sampling mode for an upsample layer.
+ */
 MLCOMPUTE_ENUM_AVAILABLE_STARTING(macos(11.0), ios(14.0), tvos(14.0))
 typedef NS_ENUM(int32_t, MLCSampleMode) {
+    /*! The nearest sample mode.
+     */
     MLCSampleModeNearest = 0,
+    /*! The linear sample mode.
+     */
     MLCSampleModeLinear  = 1,
 };
 
 /*!
-@enum       MLCSoftmaxOperation
-@abstract   The list of supported softmax operations.
-*/
+ *  @enum       MLCSoftmaxOperation
+ *  @abstract   A softmax operation.
+ */
 MLCOMPUTE_ENUM_AVAILABLE_STARTING(macos(11.0), ios(14.0), tvos(14.0))
 typedef NS_ENUM(int32_t, MLCSoftmaxOperation) {
+    /*! The standard softmax operation.
+     */
     MLCSoftmaxOperationSoftmax    = 0,
+    /*! The log softmax operation.
+     */
     MLCSoftmaxOperationLogSoftmax = 1,
 };
 
 /*!
- @enum       MLCLSTMResultMode
- @abstract   The result mode specified with MLCLSTMLayer
- @discussion MLCLSTMResultModeOutput returns output data.
- MLCLSTMResultModeOutputAndStates returns output data, last hidden state h_n, and last cell state c_n.
+ * @enum       MLCLSTMResultMode
+ * @abstract   A result mode for an LSTM layer.
  */
 MLCOMPUTE_ENUM_AVAILABLE_STARTING(macos(11.0), ios(14.0), tvos(14.0))
 typedef NS_ENUM(uint64_t, MLCLSTMResultMode) {
-    MLCLSTMResultModeOutput = 0x00,
-    MLCLSTMResultModeOutputAndStates = 0x01,
+    /*! The output result mode. When selected for an LSTM layer, the layer will produce a single result tensor representing the final output of the LSTM.
+     */
+    MLCLSTMResultModeOutput = 0,
+    /*! The output and states result mode. When selected for an LSTM layer, the layer will produce three result tensors representing the final output of
+     *  the LSTM, the last hidden state, and the cell state, respectively.
+     */
+    MLCLSTMResultModeOutputAndStates = 1,
 };
 
 NS_ASSUME_NONNULL_BEGIN
+/*! @abstract Returns a textual description of the activation type, suitable for debugging.
+ */
 NSString *MLCActivationTypeDebugDescription(MLCActivationType activationType) NS_SWIFT_NAME(getter:MLCActivationType.debugDescription(self:));
+/*! @abstract Returns a textual description of the arithmetic operation, suitable for debugging.
+ */
 NSString *MLCArithmeticOperationDebugDescription(MLCArithmeticOperation operation) NS_SWIFT_NAME(getter:MLCArithmeticOperation.debugDescription(self:));
+/*! @abstract Returns a textual description of the padding policy, suitable for debugging.
+ */
 NSString *MLCPaddingPolicyDebugDescription(MLCPaddingPolicy paddingPolicy) NS_REFINED_FOR_SWIFT;
+/*! @abstract Returns a textual description of the loss type, suitable for debugging.
+ */
 NSString *MLCLossTypeDebugDescription(MLCLossType lossType) NS_SWIFT_NAME(getter:MLCLossType.debugDescription(self:));
+/*! @abstract Returns a textual description of the reduction type, suitable for debugging.
+ */
 NSString *MLCReductionTypeDebugDescription(MLCReductionType reductionType) NS_SWIFT_NAME(getter:MLCReductionType.debugDescription(self:));
+/*! @abstract Returns a textual description of the padding type, suitable for debugging.
+ */
 NSString *MLCPaddingTypeDebugDescription(MLCPaddingType paddingType) NS_SWIFT_NAME(getter:MLCPaddingType.debugDescription(self:));
+/*! @abstract Returns a textual description of the convolution type, suitable for debugging.
+ */
 NSString *MLCConvolutionTypeDebugDescription(MLCConvolutionType convolutionType) NS_SWIFT_NAME(getter:MLCConvolutionType.debugDescription(self:));
+/*! @abstract Returns a textual description of the pooling type, suitable for debugging.
+ */
 NSString *MLCPoolingTypeDebugDescription(MLCPoolingType poolingType) NS_REFINED_FOR_SWIFT;
+/*! @abstract Returns a textual description of the softmax operation, suitable for debugging.
+ */
 NSString *MLCSoftmaxOperationDebugDescription(MLCSoftmaxOperation operation) NS_SWIFT_NAME(getter:MLCSoftmaxOperation.debugDescription(self:));
+/*! @abstract Returns a textual description of the sample mode, suitable for debugging.
+ */
 NSString *MLCSampleModeDebugDescription(MLCSampleMode mode) NS_SWIFT_NAME(getter:MLCSampleMode.debugDescription(self:));
+/*! @abstract Returns a textual description of the LSTM result mode, suitable for debugging.
+ */
 NSString *MLCLSTMResultModeDebugDescription(MLCLSTMResultMode mode)
     NS_SWIFT_NAME(getter:MLCLSTMResultMode.debugDescription(self:));
 NS_ASSUME_NONNULL_END

```