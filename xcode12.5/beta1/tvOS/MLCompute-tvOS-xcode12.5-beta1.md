# MLCompute.framework
https://github.com/xamarin/xamarin-macios/pull/10905

``` diff
diff -ruN /Applications/Xcode_12.4.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCActivationDescriptor.h /Applications/Xcode_12.5.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCActivationDescriptor.h
--- /Applications/Xcode_12.4.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCActivationDescriptor.h	2020-11-30 01:04:55.000000000 -0500
+++ /Applications/Xcode_12.5.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCActivationDescriptor.h	2021-01-28 15:31:11.000000000 -0500
@@ -15,78 +15,6 @@
 /*!
  @class      MLCActivationDescriptor
  @discussion The MLCActivationDescriptor specifies a neuron descriptor.
-             Supported neuron types:
-
-             Neuron type "none": f(x) = x
-             Parameters: none
-
-             ReLU neuron filter: f(x) = x >= 0 ? x : a * x
-             This is called Leaky ReLU in literature. Some literature defines
-             classical ReLU as max(0, x). If you want this behavior, simply pass a = 0.
-             Parameters: a
-             For default behavior, set the value of a to 0.0f.
-
-             Linear neuron filter: f(x) = a * x + b
-             Parameters: a, b
-             For default behavior, set the value of a to 1.0f and the value of b to 0.0f.
-
-             Sigmoid neuron filter: f(x) = 1 / (1 + e^-x)
-             Parameters: none
-
-             Hard Sigmoid filter: f(x) = clamp((x * a) + b, 0, 1)
-             Parameters: a, b
-             For default behavior, set the value of a to 0.2f and the value of b to 0.5f.
-
-             Hyperbolic tangent (TanH) neuron filter: f(x) = a * tanh(b * x)
-             Parameters: a, b
-             For default behavior, set the value of a to 1.0f and the value of b to 1.0f.
-
-             Absolute neuron filter: f(x) = fabs(x)
-             Parameters: none
-
-             Parametric Soft Plus neuron filter: f(x) = a * log(1 + e^(b * x))
-             Parameters: a, b
-             For default behavior, set the value of a to 1.0f and the value of b to 1.0f.
-
-             Parametric Soft Sign neuron filter: f(x) = x / (1 + abs(x))
-             Parameters: none
-
-             Parametric ELU neuron filter: f(x) = x >= 0 ? x : a * (exp(x) - 1)
-             Parameters: a
-             For default behavior, set the value of a to 1.0f.
-
-             ReLUN neuron filter: f(x) = min((x >= 0 ? x : a * x), b)
-             Parameters: a, b
-             As an example, the TensorFlow Relu6 activation layer can be implemented
-             by setting the parameter b to 6.0f:
-
-             LogSigmoid neuron filter: f(x) =  log(1 / (1 + exp(-x)))
-             Parameters: none
-
-             SELU neuron filter: f(x) =  scale∗(max(0,x)+min(0,α∗(exp(x)−1))), with
-                α = 1.6732632423543772848170429916717 and scale = 1.0507009873554804934193349852946
-             Parameters: none
-
-             CELU neuron filter: f(x) =  max(0,x)+min(0,a∗(exp(x/a)−1))
-             Parameters: a
-             For default behavior, set the value of a to 1.0f.
-
-             HardShrink neuron filter: f(x) = x, if x > λ or x < −λ, 0 otherwise
-             Parameters: lambda
-             For default behavior, set the value of a to 0.5f
-
-             SoftShtrink neuron filter: f(x) = x - λ, if x > λ, x + λ, if x < −λ, 0 otherwise
-             Parameters: lambda (specified as parameter "a")
-             For default behavior, set the value of a to 0.5f
-
-             TanhShrink neuron filter: f(x) = x - Tanh(x)
-             Parameters: none
-
-             Threshold neuron filter: f(x) = x, if x > threshold, value otherwise
-             Parameters: threshold (specified as parameter "a"), value (specified as parameter "b")
-
-             GELU neuron filter: f(x) = x * CDF(x)
-             Parameters: none
  */
 MLCOMPUTE_CLASS_AVAILABLE_STARTING(macos(11.0), ios(14.0), tvos(14.0))
 @interface MLCActivationDescriptor : NSObject <NSCopying>
diff -ruN /Applications/Xcode_12.4.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCActivationLayer.h /Applications/Xcode_12.5.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCActivationLayer.h
--- /Applications/Xcode_12.4.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCActivationLayer.h	2020-11-30 01:04:56.000000000 -0500
+++ /Applications/Xcode_12.5.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCActivationLayer.h	2021-01-28 15:13:05.000000000 -0500
@@ -185,6 +185,19 @@
     @return     A new activation layer
  */
 @property (nonatomic, class, readonly) MLCActivationLayer *geluLayer;
+/*! @abstract   Create a hardswish activation layer
+    @return     A new activation layer
+ */
+@property (nonatomic, class, readonly) MLCActivationLayer *hardSwishLayer;
+
+/*! @abstract   Create a clamp activation layer
+    @param      minValue    The minimum range used by clamp
+    @param      maxValue    The maximum range used by clamp
+    @return     A new activation layer
+ */
++ (instancetype)clampLayerWithMinValue:(float)minValue
+                              maxValue:(float)maxValue
+    NS_SWIFT_NAME(clamp(min:max:));
 
 
 @end
diff -ruN /Applications/Xcode_12.4.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCComparisonLayer.h /Applications/Xcode_12.5.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCComparisonLayer.h
--- /Applications/Xcode_12.4.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCComparisonLayer.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_12.5.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCComparisonLayer.h	2021-01-28 15:31:13.000000000 -0500
@@ -0,0 +1,38 @@
+//
+//  MLCComparisonLayer.m
+//  MLCompute
+//
+//  Copyright © 2019 Apple. All rights reserved.
+//
+
+#import <Foundation/Foundation.h>
+
+#import <MLCompute/MLCDefines.h>
+#import <MLCompute/MLCTypes.h>
+#import <MLCompute/MLCLayer.h>
+
+@class MLCDevice;
+@class MLCTensor;
+
+NS_ASSUME_NONNULL_BEGIN
+
+/*! @abstract   Compare layer.
+ *  @discussion The layer is used to perform element-wise comparison of two tensor. Returns a
+ *              tensor with the shape equal to the largest shape of operands and filled
+ *              with Boolean values result[i] = op1[i] ? op2[i], where ? corresponds to the
+ *              given \p MLCComparisonOperation.
+ */
+MLCOMPUTE_CLASS_AVAILABLE_STARTING(macos(11.3), ios(14.5), tvos(14.5))
+@interface MLCComparisonLayer : MLCLayer
+
+@property (readonly, nonatomic) MLCComparisonOperation operation;
+
+/*!
+ @abstract Create a comparison layer.
+ @return   A new compare layer.
+ */
++ (instancetype)layerWithOperation:(MLCComparisonOperation)operation;
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_12.4.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCDevice.h /Applications/Xcode_12.5.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCDevice.h
--- /Applications/Xcode_12.4.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCDevice.h	2020-11-30 01:04:57.000000000 -0500
+++ /Applications/Xcode_12.5.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCDevice.h	2021-01-28 15:31:13.000000000 -0500
@@ -57,7 +57,8 @@
     @return     A new device object
  */
 + (instancetype _Nullable)deviceWithType:(MLCDeviceType)type
-           selectsMultipleComputeDevices:(BOOL)selectsMultipleComputeDevices;
+           selectsMultipleComputeDevices:(BOOL)selectsMultipleComputeDevices
+    MLCOMPUTE_AVAILABLE_STARTING(macos(11.3), ios(14.5), tvos(14.5));
 
 /*! @abstract   Create a MLCDevice object
     @discussion This method can be used by developers to select specific GPUs
diff -ruN /Applications/Xcode_12.4.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCGatherLayer.h /Applications/Xcode_12.5.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCGatherLayer.h
--- /Applications/Xcode_12.4.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCGatherLayer.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_12.5.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCGatherLayer.h	2021-01-28 15:31:12.000000000 -0500
@@ -0,0 +1,40 @@
+//
+//  MLCGatherLayer.h
+//  MLCompute
+//
+//  Copyright © 2020 Apple. All rights reserved.
+//
+
+#import <Foundation/Foundation.h>
+
+#import <MLCompute/MLCDefines.h>
+#import <MLCompute/MLCTypes.h>
+#import <MLCompute/MLCLayer.h>
+
+@class MLCTensor;
+
+NS_ASSUME_NONNULL_BEGIN
+
+/*! @class      MLCGatherLayer
+    @abstract   A gather layer
+ */
+MLCOMPUTE_CLASS_AVAILABLE_STARTING(macos(11.3), ios(14.5), tvos(14.5))
+@interface MLCGatherLayer : MLCLayer
+
+/*! @property   dimension
+    @abstract   The dimension along which to index
+ */
+@property (readonly, nonatomic) NSUInteger dimension;
+
+/*! @abstract   Create a gather layer
+    @param      dimension  The dimension along which to index
+    @return     A new gather layer
+ */
++ (instancetype)layerWithDimension:(NSUInteger)dimension;
+
+@end
+
+NS_ASSUME_NONNULL_END
+
+
+
diff -ruN /Applications/Xcode_12.4.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCGraph.h /Applications/Xcode_12.5.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCGraph.h
--- /Applications/Xcode_12.4.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCGraph.h	2020-11-30 01:04:56.000000000 -0500
+++ /Applications/Xcode_12.5.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCGraph.h	2021-01-28 15:31:12.000000000 -0500
@@ -130,6 +130,45 @@
                                           source:(MLCTensor *)source
 NS_REFINED_FOR_SWIFT;
 
+
+/*! @abstract   Add a select layer to the graph
+    @param      sources            The source tensors
+    @param      condition        The condition mask
+    @return     A result tensor
+ */
+- (MLCTensor * _Nullable)selectWithSources:(NSArray<MLCTensor *> *)sources
+                                 condition:(MLCTensor *)condition
+MLCOMPUTE_AVAILABLE_STARTING(macos(11.3), ios(14.5), tvos(14.5))
+NS_REFINED_FOR_SWIFT;
+
+/*! @abstract   Add a scatter layer to the graph
+    @param      dimension       The dimension along which to index
+    @param      source              The updates to use with scattering with index positions specified in indices to result tensor
+    @param      indices            The index of elements to scatter
+    @param      copyFrom          The source tensor whose data is  to be first copied to the result tensor
+    @param      reduceType     The reduction type applied for all values in source tensor that are scattered to a specific location in the result tensor.
+                            Must be: MLCReductionTypeNone or MLCReductionTypeSum.
+    @return     A result tensor
+ */
+- (MLCTensor * _Nullable)scatterWithDimension:(NSUInteger)dimension
+                                       source:(MLCTensor *)source
+                                      indices:(MLCTensor *)indices
+                                     copyFrom:(MLCTensor *)copyFrom
+                                   reduceType:(MLCReductionType)reduceType
+MLCOMPUTE_AVAILABLE_STARTING(macos(11.3), ios(14.5), tvos(14.5));
+
+/*! @abstract   Add a gather layer to the graph
+    @param      dimension       The dimension along which to index
+    @param      source              The source tensor
+    @param      indices            The index of elements to gather
+    @return     A result tensor
+ */
+- (MLCTensor * _Nullable)gatherWithDimension:(NSUInteger)dimension
+                                      source:(MLCTensor *)source
+                                     indices:(MLCTensor *)indices
+MLCOMPUTE_AVAILABLE_STARTING(macos(11.3), ios(14.5), tvos(14.5));
+
+
 /*! @abstract   Associates data with input tensors. If the device is GPU, also copies the data to the device memory.
                 Returns true if the data is successfully associated with input tensors.
     @discussion This function should be used if you execute the forward, gradient and optimizer updates independently.
diff -ruN /Applications/Xcode_12.4.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCInferenceGraph.h /Applications/Xcode_12.5.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCInferenceGraph.h
--- /Applications/Xcode_12.4.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCInferenceGraph.h	2021-01-08 12:24:45.000000000 -0500
+++ /Applications/Xcode_12.5.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCInferenceGraph.h	2021-01-29 12:52:44.000000000 -0500
@@ -74,6 +74,20 @@
 - (BOOL)compileWithOptions:(MLCGraphCompilationOptions)options
                     device:(MLCDevice *)device;
 
+/*! @abstract   Compile the inference graph for a device.
+    @discussion Specifying the list of constant tensors when we compile the graph allows MLCompute to perform additional optimizations at compile time.
+    @param      options                      The compiler options to use when compiling the inference graph
+    @param      device                        The MLCDevice object
+    @param      inputTensors           The list of input tensors that are constants
+    @param      inputTensorsData  The tensor data to be used with these constant input tensors
+    @return     A boolean indicating success or failure
+ */
+- (BOOL)compileWithOptions:(MLCGraphCompilationOptions)options
+                    device:(MLCDevice *)device
+      inputTensors:(NSDictionary<NSString *, MLCTensor *> * _Nullable)inputTensors
+  inputTensorsData:(NSDictionary<NSString *, MLCTensorData *> * _Nullable)inputTensorsData
+    MLCOMPUTE_AVAILABLE_STARTING(macos(11.3), ios(14.5), tvos(14.5));
+
 /*! @abstract   Link mutiple inference graphs
     @discussion This is used to link subsequent inference graphs with first inference sub-graph.
                 This method should be used when we have tensors shared by one or more layers in multiple sub-graphs
diff -ruN /Applications/Xcode_12.4.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCInstanceNormalizationLayer.h /Applications/Xcode_12.5.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCInstanceNormalizationLayer.h
--- /Applications/Xcode_12.4.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCInstanceNormalizationLayer.h	2020-11-30 01:04:56.000000000 -0500
+++ /Applications/Xcode_12.5.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCInstanceNormalizationLayer.h	2021-01-28 15:31:12.000000000 -0500
@@ -29,6 +29,18 @@
  */
 @property (readonly, nonatomic) NSUInteger featureChannelCount;
 
+/*! @property   mean
+    @abstract   The running mean tensor
+ */
+@property (readonly, nonatomic, nullable, retain) MLCTensor *mean
+    MLCOMPUTE_AVAILABLE_STARTING(macos(11.3), ios(14.5), tvos(14.5));
+
+/*! @property   variance
+    @abstract   The running variance tensor
+ */
+@property (readonly, nonatomic, nullable, retain) MLCTensor *variance
+    MLCOMPUTE_AVAILABLE_STARTING(macos(11.3), ios(14.5), tvos(14.5));
+
 /*! @property   beta
     @abstract   The beta tensor
  */
@@ -86,6 +98,25 @@
                                        varianceEpsilon:(float)varianceEpsilon
                                               momentum:(float)momentum;
 
+/*! @abstract   Create an instance normalization layer
+    @param featureChannelCount The number of feature channels
+    @param mean The running mean tensor
+    @param variance The running variance tensor
+    @param beta The beta tensor
+    @param gamma The gamma tensor
+    @param varianceEpsilon The  epslion value
+    @param momentum The  momentum value for the running mean and variance computation
+    @return A new instance normalization layer.
+ */
++ (instancetype _Nullable)layerWithFeatureChannelCount:(NSUInteger)featureChannelCount
+                                                  mean:(MLCTensor *)mean
+                                              variance:(MLCTensor *)variance
+                                                  beta:(MLCTensor * _Nullable)beta
+                                                 gamma:(MLCTensor * _Nullable)gamma
+                                       varianceEpsilon:(float)varianceEpsilon
+                                              momentum:(float)momentum
+    MLCOMPUTE_AVAILABLE_STARTING(macos(11.3), ios(14.5), tvos(14.5));
+
 @end
 
 NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_12.4.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCLSTMLayer.h /Applications/Xcode_12.5.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCLSTMLayer.h
--- /Applications/Xcode_12.4.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCLSTMLayer.h	2020-11-30 07:31:30.000000000 -0500
+++ /Applications/Xcode_12.5.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCLSTMLayer.h	2021-01-29 12:52:44.000000000 -0500
@@ -20,7 +20,8 @@
 NS_ASSUME_NONNULL_BEGIN
 
 /*! @class      MLCLSTMLayer
-    @discussion A LSTM layer
+    @abstract   A LSTM layer
+    @discussion The hidden and cell state for inputs and outputs have a layout of [numberOfLayers, numberOfDirections, batchSize, hiddenSize].
  */
 MLCOMPUTE_CLASS_AVAILABLE_STARTING(macos(11.0), ios(14.0), tvos(14.0))
 @interface MLCLSTMLayer : MLCLayer
diff -ruN /Applications/Xcode_12.4.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCReductionLayer.h /Applications/Xcode_12.5.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCReductionLayer.h
--- /Applications/Xcode_12.4.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCReductionLayer.h	2020-11-30 01:04:56.000000000 -0500
+++ /Applications/Xcode_12.5.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCReductionLayer.h	2021-01-28 15:31:11.000000000 -0500
@@ -32,7 +32,14 @@
  */
 @property (readonly, nonatomic) NSUInteger dimension;
 
-/*! @abstract Create a reduction layer .
+/*! @property   dimensions
+    @abstract   The dimensions over which to perform the reduction operation
+ */
+@property (readonly, nonatomic) NSArray<NSNumber *> *dimensions
+    MLCOMPUTE_AVAILABLE_STARTING(macos(11.3), ios(14.5), tvos(14.5))
+    NS_REFINED_FOR_SWIFT;
+
+/*! @abstract Create a reduction layer.
     @param    reductionType        The reduction type.
     @param    dimension          The reduction dimension.
     @return   A new reduction layer.
@@ -40,6 +47,16 @@
 + (instancetype _Nullable)layerWithReductionType:(MLCReductionType)reductionType
                                        dimension:(NSUInteger)dimension;
 
+/*! @abstract Create a reduction layer.
+    @param    reductionType        The reduction type.
+    @param    dimensions               The list of dimensions to reduce over
+    @return   A new reduction layer.
+ */
++ (instancetype _Nullable)layerWithReductionType:(MLCReductionType)reductionType
+                                      dimensions:(NSArray<NSNumber *> *)dimensions
+    MLCOMPUTE_AVAILABLE_STARTING(macos(11.3), ios(14.5), tvos(14.5))
+    NS_REFINED_FOR_SWIFT;
+
 @end
 
 NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_12.4.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCReshapeLayer.h /Applications/Xcode_12.5.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCReshapeLayer.h
--- /Applications/Xcode_12.4.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCReshapeLayer.h	2020-11-30 01:04:57.000000000 -0500
+++ /Applications/Xcode_12.5.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCReshapeLayer.h	2021-01-28 15:31:13.000000000 -0500
@@ -17,13 +17,20 @@
 NS_ASSUME_NONNULL_BEGIN
 
 /*! @class      MLCReshapeLayer
-    @abstract   A reshape layer
+    @abstract   A reshape layer.
  */
 MLCOMPUTE_CLASS_AVAILABLE_STARTING(macos(11.0), ios(14.0), tvos(14.0))
 @interface MLCReshapeLayer : MLCLayer
 
-/*! @abstract   Create a reshape layer
- *  @param      shape NSArray<NSNumber *> representing the shape of result tensor 
+/*! @property   shape
+    @abstract   The target shape.
+ */
+@property (readonly, nonatomic, copy) NSArray<NSNumber *> *shape
+    MLCOMPUTE_AVAILABLE_STARTING(macos(11.3), ios(14.5), tvos(14.5))
+    NS_REFINED_FOR_SWIFT;
+
+/*! @abstract   Creates a reshape layer with the shape you specify.
+ *  @param      shape An array that contains the sizes of each dimension.
  *  @return     A new reshape layer.
  */
 + (instancetype _Nullable)layerWithShape:(NSArray<NSNumber *> *)shape NS_REFINED_FOR_SWIFT;
diff -ruN /Applications/Xcode_12.4.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCScatterLayer.h /Applications/Xcode_12.5.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCScatterLayer.h
--- /Applications/Xcode_12.4.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCScatterLayer.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_12.5.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCScatterLayer.h	2021-01-28 15:31:11.000000000 -0500
@@ -0,0 +1,49 @@
+//
+//  MLCScatterLayer.h
+//  MLCompute
+//
+//  Copyright © 2020 Apple. All rights reserved.
+//
+
+#import <Foundation/Foundation.h>
+
+#import <MLCompute/MLCDefines.h>
+#import <MLCompute/MLCTypes.h>
+#import <MLCompute/MLCLayer.h>
+
+@class MLCTensor;
+
+NS_ASSUME_NONNULL_BEGIN
+
+/*! @class      MLCScatterLayer
+    @abstract   A scatter layer
+ */
+MLCOMPUTE_CLASS_AVAILABLE_STARTING(macos(11.3), ios(14.5), tvos(14.5))
+@interface MLCScatterLayer : MLCLayer
+
+/*! @property   dimension
+    @abstract   The dimension along which to index
+ */
+@property (readonly, nonatomic) NSUInteger dimension;
+
+/*! @property   reduceType
+    @abstract   The reduction type applied for all values in source tensor that are scattered to a specific location in the result tensor.
+                Must be: MLCReductionTypeNone or MLCReductionTypeSum. 
+ */
+@property (readonly, nonatomic) MLCReductionType reduceType;
+
+/*! @abstract   Create a scatter layer
+    @param      dimension  The dimension along which to index
+    @param      reduceType  The reduction type to use
+    @return     A new scatter layer
+ */
++ (instancetype _Nullable)layerWithDimension:(NSUInteger)dimension
+                                  reduceType:(MLCReductionType)reduceType;
+
+@end
+
+NS_ASSUME_NONNULL_END
+
+
+
+
diff -ruN /Applications/Xcode_12.4.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCSelectionLayer.h /Applications/Xcode_12.5.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCSelectionLayer.h
--- /Applications/Xcode_12.4.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCSelectionLayer.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_12.5.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCSelectionLayer.h	2021-01-28 15:31:13.000000000 -0500
@@ -0,0 +1,30 @@
+//
+//  MLCSelectionLayer.h
+//  MLCompute
+//
+//  Copyright © 2019 Apple. All rights reserved.
+//
+
+#import <Foundation/Foundation.h>
+#import <MLCompute/MLCLayer.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+/*! @abstract   Selection layer is used to select elements from two tensors
+ *  @discussion The selection layer takes a condition tensor which acts as a mask that chooses whether the corresponding element / row
+ *              in the output should be taken from tensor x (if the element in condition is true) or tensor y (if it is false).
+ */
+MLCOMPUTE_CLASS_AVAILABLE_STARTING(macos(11.3), ios(14.5), tvos(14.5))
+@interface MLCSelectionLayer : MLCLayer
+
+/*!
+ @abstract Create a select layer
+ @return   A new layer for selecting elements between two tensors.
+ */
++ (instancetype)layer NS_SWIFT_NAME(init());
+
+
+@end
+
+NS_ASSUME_NONNULL_END
+
diff -ruN /Applications/Xcode_12.4.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCTensorData.h /Applications/Xcode_12.5.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCTensorData.h
--- /Applications/Xcode_12.4.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCTensorData.h	2020-11-30 01:04:56.000000000 -0500
+++ /Applications/Xcode_12.5.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCTensorData.h	2021-01-28 15:31:12.000000000 -0500
@@ -47,6 +47,17 @@
 + (instancetype)dataWithImmutableBytesNoCopy:(const void *)bytes
                                       length:(NSUInteger)length;
 
+/*! @absract          Creates a data object that holds a given number of bytes from a given buffer. with a custom deallocator block.
+    @param     bytes   A buffer containing data for the new object.
+    @param     length  The number of bytes to hold from \p bytes. This value must not exceed the length of \p bytes.
+    @param     deallocator A block to invoke when the resulting object is deallocated.
+    @return    A new  \p MLCTensorData object.
+ */
++ (instancetype)dataWithBytesNoCopy:(void *)bytes
+                             length:(NSUInteger)length
+                        deallocator:(void (^)(void *bytes, NSUInteger length))deallocator
+    MLCOMPUTE_CLASS_AVAILABLE_STARTING(macos(11.3), ios(14.5), tvos(14.5));
+
 @end
 
 NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_12.4.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCTrainingGraph.h /Applications/Xcode_12.5.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCTrainingGraph.h
--- /Applications/Xcode_12.4.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCTrainingGraph.h	2020-11-30 01:04:56.000000000 -0500
+++ /Applications/Xcode_12.5.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCTrainingGraph.h	2021-01-28 15:31:12.000000000 -0500
@@ -95,6 +95,20 @@
 - (BOOL)compileWithOptions:(MLCGraphCompilationOptions)options
                     device:(MLCDevice *)device;
 
+/*! @abstract   Compile the training graph for a device.
+    @discussion Specifying the list of constant tensors when we compile the graph allows MLCompute to perform additional optimizations at compile time.
+    @param      options                      The compiler options to use when compiling the training graph
+    @param      device                        The MLCDevice object
+    @param      inputTensors           The list of input tensors that are constants
+    @param      inputTensorsData  The tensor data to be used with these constant input tensors
+    @return     A boolean indicating success or failure
+ */
+- (BOOL)compileWithOptions:(MLCGraphCompilationOptions)options
+                    device:(MLCDevice *)device
+      inputTensors:(NSDictionary<NSString *, MLCTensor *> * _Nullable)inputTensors
+  inputTensorsData:(NSDictionary<NSString *, MLCTensorData *> * _Nullable)inputTensorsData
+    MLCOMPUTE_AVAILABLE_STARTING(macos(11.3), ios(14.5), tvos(14.5));
+
 /*! @abstract   Compile the optimizer to be used with a training graph.
     @discussion Typically the optimizer to be used with a training graph is specifed when the training graph is created using
                 graphWithGraphObjects:lossLayer:optimizer.  The optimizer will be compiled in when compileWithOptions:device
diff -ruN /Applications/Xcode_12.4.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCTypes.h /Applications/Xcode_12.5.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCTypes.h
--- /Applications/Xcode_12.4.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCTypes.h	2020-11-30 01:04:57.000000000 -0500
+++ /Applications/Xcode_12.5.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCTypes.h	2021-01-28 15:13:06.000000000 -0500
@@ -257,6 +257,18 @@
     /*! An operation that calculates the elementwise base 2 logarithm of its input.
      */
     MLCArithmeticOperationLog2     = 25,
+    /*! An operation that calculates the elementwise product of its two inputs.  Returns 0 if y in x * y is zero, even if x is NaN or INF
+     */
+    MLCArithmeticOperationMultiplyNoNaN     MLCOMPUTE_ENUM_AVAILABLE_STARTING(macos(11.3), ios(14.5), tvos(14.5)) = 26,
+    /*! An operations that calculates the elementwise division of its two inputs.  Returns 0 if the denominator is 0.
+     */
+    MLCArithmeticOperationDivideNoNaN       MLCOMPUTE_ENUM_AVAILABLE_STARTING(macos(11.3), ios(14.5), tvos(14.5)) = 27,
+    /*! An operation that calculates the elementwise min of two inputs.
+     */
+    MLCArithmeticOperationMin               MLCOMPUTE_ENUM_AVAILABLE_STARTING(macos(11.3), ios(14.5), tvos(14.5)) = 28,
+    /*! An operations that calculates the elementwise max of two inputs.
+     */
+    MLCArithmeticOperationMax               MLCOMPUTE_ENUM_AVAILABLE_STARTING(macos(11.3), ios(14.5), tvos(14.5)) = 29,
 
     // Must be last
     MLCArithmeticOperationCount    NS_SWIFT_UNAVAILABLE(""),
@@ -440,6 +452,22 @@
      *  \endcode
      */
     MLCActivationTypeGELU                 NS_SWIFT_NAME(gelu)           = 18,
+    /*! The hardswish activation type.
+     *  @discussion This activation type implements the following function:
+     *  \code
+     *  f(x) = 0, if x <= -3
+     *  f(x) = x, if x >= +3
+     *  f(x) = x * (x + 3)/6, otherwise
+     *  \endcode
+     */
+    MLCActivationTypeHardSwish            NS_SWIFT_NAME(hardSwish) MLCOMPUTE_ENUM_AVAILABLE_STARTING(macos(11.3), ios(14.5), tvos(14.5))     = 19,
+    /*! The clamp activation type.
+     *  @discussion This activation type implements the following function:
+     *  \code
+     *  f(x) = min(max(x, a), b)
+     *  \endcode
+     */
+    MLCActivationTypeClamp                MLCOMPUTE_ENUM_AVAILABLE_STARTING(macos(11.3), ios(14.5), tvos(14.5))     = 20,
 
     // Must be last
     MLCActivationTypeCount                NS_SWIFT_UNAVAILABLE(""),
@@ -546,6 +574,16 @@
     /*! The argmin reduction.
      */
     MLCReductionTypeArgMin               = 6,
+    /*! The L1norm reduction.
+     */
+    MLCReductionTypeL1Norm    MLCOMPUTE_ENUM_AVAILABLE_STARTING(macos(11.3), ios(14.5), tvos(14.5)) = 7,
+    /*! Any(X) = X_0 || X_1 || ... X_n
+     */
+    MLCReductionTypeAny       MLCOMPUTE_ENUM_AVAILABLE_STARTING(macos(11.3), ios(14.5), tvos(14.5)) = 8,
+    /*! Alf(X) = X_0 && X_1 && ... X_n
+     */
+    MLCReductionTypeAll       MLCOMPUTE_ENUM_AVAILABLE_STARTING(macos(11.3), ios(14.5), tvos(14.5)) = 9,
+    
     MLCReductionTypeCount                NS_SWIFT_UNAVAILABLE(""),
 };
 
@@ -609,6 +647,30 @@
     MLCLSTMResultModeOutputAndStates = 1,
 };
 
+/*!
+ *  @enum       MLCComparisonOperation
+ *  @abstract   A comparison operation.
+ */
+MLCOMPUTE_ENUM_AVAILABLE_STARTING(macos(11.3), ios(14.5), tvos(14.5))
+typedef NS_ENUM(int32_t, MLCComparisonOperation) {
+    MLCComparisonOperationEqual          = 0,
+    MLCComparisonOperationNotEqual       = 1,
+    MLCComparisonOperationLess           = 2,
+    MLCComparisonOperationGreater        = 3,
+    MLCComparisonOperationLessOrEqual    = 4,
+    MLCComparisonOperationGreaterOrEqual = 5,
+    MLCComparisonOperationLogicalAND     = 6,
+    MLCComparisonOperationLogicalOR      = 7,
+    MLCComparisonOperationLogicalNOT     = 8,
+    MLCComparisonOperationLogicalNAND    = 9,
+    MLCComparisonOperationLogicalNOR     = 10,
+    MLCComparisonOperationLogicalXOR     = 11,
+
+    // Must be last
+    MLCComparisonOperationCount          NS_SWIFT_UNAVAILABLE(""),
+};
+
+
 NS_ASSUME_NONNULL_BEGIN
 /*! @abstract Returns a textual description of the activation type, suitable for debugging.
  */
@@ -644,6 +706,11 @@
  */
 NSString *MLCLSTMResultModeDebugDescription(MLCLSTMResultMode mode)
     NS_SWIFT_NAME(getter:MLCLSTMResultMode.debugDescription(self:));
+/*! @abstract Returns a textual description of the compare operation, suitable for debugging.
+ */
+NSString *MLCComparisonOperationDebugDescription(MLCComparisonOperation operation)
+    NS_SWIFT_NAME(getter:MLCComparisonOperation.debugDescription(self:)) MLCOMPUTE_AVAILABLE_STARTING(macos(11.3), ios(14.5), tvos(14.5));
+
 NS_ASSUME_NONNULL_END
 
 #ifdef __cplusplus
diff -ruN /Applications/Xcode_12.4.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCompute.h /Applications/Xcode_12.5.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCompute.h
--- /Applications/Xcode_12.4.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCompute.h	2020-11-30 01:02:01.000000000 -0500
+++ /Applications/Xcode_12.5.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCompute.h	2021-01-28 15:26:47.000000000 -0500
@@ -14,6 +14,7 @@
 #import <MLCompute/MLCTensor.h>
 #import <MLCompute/MLCTensorData.h>
 #import <MLCompute/MLCTensorParameter.h>
+#import <MLCompute/MLCTensorOptimizerDeviceData.h>
 #import <MLCompute/MLCGraph.h>
 #import <MLCompute/MLCTrainingGraph.h>
 #import <MLCompute/MLCInferenceGraph.h>
@@ -34,6 +35,7 @@
 // Layers
 #import <MLCompute/MLCLayer.h>
 #import <MLCompute/MLCArithmeticLayer.h>
+#import <MLCompute/MLCComparisonLayer.h>
 #import <MLCompute/MLCConvolutionLayer.h>
 #import <MLCompute/MLCFullyConnectedLayer.h>
 #import <MLCompute/MLCDropoutLayer.h>
@@ -59,6 +61,9 @@
 #import <MLCompute/MLCMatMulLayer.h>
 #import <MLCompute/MLCSliceLayer.h>
 #import <MLCompute/MLCEmbeddingLayer.h>
+#import <MLCompute/MLCSelectionLayer.h>
+#import <MLCompute/MLCGatherLayer.h>
+#import <MLCompute/MLCScatterLayer.h>
 
 // Optimizers
 #import <MLCompute/MLCOptimizer.h>

```