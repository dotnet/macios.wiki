# MLCompute.framework
https://github.com/xamarin/xamarin-macios/pull/9208

``` diff
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCActivationDescriptor.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCActivationDescriptor.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCActivationDescriptor.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCActivationDescriptor.h	2020-06-18 10:47:02.000000000 -0400
@@ -0,0 +1,156 @@
+//
+//  MLCActivationDescriptor.h
+//  MLCompute
+//
+//  Copyright © 2019 Apple. All rights reserved.
+//
+
+#import <Foundation/Foundation.h>
+
+#import <MLCompute/MLCDefines.h>
+#import <MLCompute/MLCTypes.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+/*!
+ @class      MLCActivationDescriptor
+ @discussion The MLCActivationDescriptor specifies a neuron descriptor.
+             Supported neuron types:
+
+             Neuron type "none": f(x) = x
+             Parameters: none
+
+             ReLU neuron filter: f(x) = x >= 0 ? x : a * x
+             This is called Leaky ReLU in literature. Some literature defines
+             classical ReLU as max(0, x). If you want this behavior, simply pass a = 0.
+             Parameters: a
+             For default behavior, set the value of a to 0.0f.
+
+             Linear neuron filter: f(x) = a * x + b
+             Parameters: a, b
+             For default behavior, set the value of a to 1.0f and the value of b to 0.0f.
+
+             Sigmoid neuron filter: f(x) = 1 / (1 + e^-x)
+             Parameters: none
+
+             Hard Sigmoid filter: f(x) = clamp((x * a) + b, 0, 1)
+             Parameters: a, b
+             For default behavior, set the value of a to 0.2f and the value of b to 0.5f.
+
+             Hyperbolic tangent (TanH) neuron filter: f(x) = a * tanh(b * x)
+             Parameters: a, b
+             For default behavior, set the value of a to 1.0f and the value of b to 1.0f.
+
+             Absolute neuron filter: f(x) = fabs(x)
+             Parameters: none
+
+             Parametric Soft Plus neuron filter: f(x) = a * log(1 + e^(b * x))
+             Parameters: a, b
+             For default behavior, set the value of a to 1.0f and the value of b to 1.0f.
+
+             Parametric Soft Sign neuron filter: f(x) = x / (1 + abs(x))
+             Parameters: none
+
+             Parametric ELU neuron filter: f(x) = x >= 0 ? x : a * (exp(x) - 1)
+             Parameters: a
+             For default behavior, set the value of a to 1.0f.
+
+             ReLUN neuron filter: f(x) = min((x >= 0 ? x : a * x), b)
+             Parameters: a, b
+             As an example, the TensorFlow Relu6 activation layer can be implemented
+             by setting the parameter b to 6.0f:
+
+             LogSigmoid neuron filter: f(x) =  log(1 / (1 + exp(-x)))
+             Parameters: none
+
+             SELU neuron filter: f(x) =  scale∗(max(0,x)+min(0,α∗(exp(x)−1))), with
+                α = 1.6732632423543772848170429916717 and scale = 1.0507009873554804934193349852946
+             Parameters: none
+
+             CELU neuron filter: f(x) =  max(0,x)+min(0,a∗(exp(x/a)−1))
+             Parameters: a
+             For default behavior, set the value of a to 1.0f.
+
+             HardShrink neuron filter: f(x) = x, if x > λ or x < −λ, 0 otherwise
+             Parameters: lambda
+             For default behavior, set the value of a to 0.5f
+
+             SoftShtrink neuron filter: f(x) = x - λ, if x > λ, x + λ, if x < −λ, 0 otherwise
+             Parameters: lambda (specified as parameter "a")
+             For default behavior, set the value of a to 0.5f
+
+             TanhShrink neuron filter: f(x) = x - Tanh(x)
+             Parameters: none
+
+             Threshold neuron filter: f(x) = x, if x > threshold, value otherwise
+             Parameters: threshold (specified as parameter "a"), value (specified as parameter "b")
+
+             GELU neuron filter: f(x) = x * CDF(x)
+             Parameters: none
+ */
+MLCOMPUTE_CLASS_AVAILABLE_STARTING(macos(10.16), ios(14.0), tvos(14.0))
+@interface MLCActivationDescriptor : NSObject <NSCopying>
+
+/*! @property   activationType
+    @abstract   The type of activation function
+ */
+@property (readonly, nonatomic) MLCActivationType activationType;
+
+/*! @property   a
+    @abstract   Parameter to the activation function
+ */
+@property (readonly, nonatomic) float a;
+
+/*! @property   b
+    @abstract   Parameter to the activation function
+ */
+@property (readonly, nonatomic) float b;
+
+/*! @property   c
+    @abstract   Parameter to the activation function
+ */
+@property (readonly, nonatomic) float c;
+
++ (instancetype)new NS_UNAVAILABLE;
+- (instancetype)init NS_UNAVAILABLE;
+
+/*! @abstract  Create a MLCActivationDescriptor object
+    @param     activationType  A type of activation function.
+    @return    A new neuron descriptor or nil if failure
+ */
++ (instancetype _Nullable)descriptorWithType:(MLCActivationType)activationType;
+
+/*! @abstract  Create a MLCActivationDescriptor object
+    @param     activationType  A type of activation function.
+    @param     a                      Parameter "a".
+    @return    A new neuron descriptor or nil if failure
+ */
++ (instancetype _Nullable)descriptorWithType:(MLCActivationType)activationType
+                                           a:(float)a;
+
+/*! @abstract  Create a MLCActivationDescriptor object
+    @param     activationType  A type of activation function.
+    @param     a                      Parameter "a".
+    @param     b                      Parameter "b".
+    @return    A new neuron descriptor or nil if failure
+ */
++ (instancetype _Nullable)descriptorWithType:(MLCActivationType)activationType
+                                           a:(float)a
+                                           b:(float)b;
+
+
+/*! @abstract  Create a MLCActivationDescriptor object
+    @param     activationType  A type of activation function.
+    @param     a                      Parameter "a".
+    @param     b                      Parameter "b".
+    @param     c                      Parameter "c".
+    @return    A new neuron descriptor or nil if failure
+ */
++ (instancetype _Nullable)descriptorWithType:(MLCActivationType)activationType
+                                           a:(float)a
+                                           b:(float)b
+                                           c:(float)c;
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCActivationLayer.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCActivationLayer.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCActivationLayer.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCActivationLayer.h	2020-06-09 03:09:54.000000000 -0400
@@ -0,0 +1,193 @@
+//
+//  MLCActivationLayer.h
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
+@class MLCActivationDescriptor;
+
+NS_ASSUME_NONNULL_BEGIN
+
+MLCOMPUTE_CLASS_AVAILABLE_STARTING( macos(10.16), ios(14.0), tvos(14.0))
+@interface MLCActivationLayer : MLCLayer
+
+/*! @property   descriptor
+    @abstract   The activation descriptor
+ */
+@property (readonly, nonatomic, copy) MLCActivationDescriptor *descriptor;
+
+
+/*! @abstract   Create an activation layer
+    @param      descriptor     The activation descriptor
+    @return     A new activation layer
+ */
++ (instancetype)layerWithDescriptor:(MLCActivationDescriptor *)descriptor;
+
+/*! @abstract   Create a ReLU activation layer
+    @return     A new activation layer
+ */
+@property (nonatomic, class, readonly) MLCActivationLayer *reluLayer;
+
+/*! @abstract   Create a ReLU6 activation layer
+    @return     A new activation layer
+ */
+@property (nonatomic, class, readonly) MLCActivationLayer *relu6Layer;
+
+/*! @abstract   Create a leaky ReLU activation layer
+    @return     A new activation layer
+ */
+@property (nonatomic, class, readonly) MLCActivationLayer *leakyReLULayer;
+
+/*! @abstract   Create a leaky ReLU activation layer
+    @param      negativeSlope     Controls the angle of the negative slope
+    @return     A new activation layer
+ */
++ (instancetype)leakyReLULayerWithNegativeSlope:(float)negativeSlope
+    NS_SWIFT_NAME(leakyReLU(negativeSlope:));
+
+/*! @abstract   Create a linear activation layer
+    @param      scale   The scale factor
+    @param      bias     The bias value
+    @return     A new activation layer
+ */
++ (instancetype)linearLayerWithScale:(float)scale
+                                bias:(float)bias
+    NS_SWIFT_NAME(linear(scale:bias:));
+
+/*! @abstract   Create a sigmoid activation layer
+    @return     A new activation layer
+ */
+@property (nonatomic, class, readonly) MLCActivationLayer *sigmoidLayer;
+
+/*! @abstract   Create a hard sigmoid activation layer
+    @return     A new activation layer
+ */
+@property (nonatomic, class, readonly) MLCActivationLayer *hardSigmoidLayer;
+
+/*! @abstract   Create a tanh activation layer
+    @return     A new activation layer
+ */
+@property (nonatomic, class, readonly) MLCActivationLayer *tanhLayer;
+
+/*! @abstract   Create an absolute activation layer
+    @return     A new activation layer
+ */
+@property (nonatomic, class, readonly) MLCActivationLayer *absoluteLayer;
+
+/*! @abstract   Create a soft plus activation layer
+    @return     A new activation layer
+ */
+@property (nonatomic, class, readonly) MLCActivationLayer *softPlusLayer;
+
+/*! @abstract   Create a soft plus activation layer
+    @param      beta    The beta value for the softplus formation
+    @return     A new activation layer
+ */
++ (instancetype)softPlusLayerWithBeta:(float)beta
+    NS_SWIFT_NAME(softPlus(beta:));
+
+/*! @abstract   Create a soft sign activation layer
+    @return     A new activation layer
+ */
+@property (nonatomic, class, readonly) MLCActivationLayer *softSignLayer;
+
+/*! @abstract   Create an ELU activation layer
+    @return     A new activation layer
+ */
+@property (nonatomic, class, readonly) MLCActivationLayer *eluLayer;
+
+/*! @abstract   Create an ELU activation layer
+    @param      alpha   The alpha value for the ELU formation
+    @return     A new activation layer
+ */
++ (instancetype)eluLayerWithAlpha:(float)alpha
+    NS_SWIFT_NAME(elu(alpha:));
+
+/*! @abstract   Create a ReLUN activation layer
+    @discussion This can be used to implement layers such as ReLU6 for example.
+    @param      alpha   The alpha value
+    @param      beta     The beta value
+    @return     A new activation layer
+ */
++ (instancetype)relunLayerWithAlpha:(float)alpha
+                               beta:(float)beta
+    NS_SWIFT_NAME(relun(alpha:beta:));
+
+/*! @abstract   Create a log sigmoid activation layer
+    @return     A new activation layer
+ */
+@property (nonatomic, class, readonly) MLCActivationLayer *logSigmoidLayer;
+
+/*! @abstract   Create a SELU activation layer
+    @return     A new activation layer
+ */
+@property (nonatomic, class, readonly) MLCActivationLayer *seluLayer;
+
+/*! @abstract   Create a CELU activation layer
+    @return     A new activation layer
+ */
+@property (nonatomic, class, readonly) MLCActivationLayer *celuLayer;
+
+/*! @abstract   Create a CELU activation layer
+    @param      alpha   The alpha value for the CELU formation
+    @return     A new activation layer
+ */
++ (instancetype)celuLayerWithAlpha:(float)alpha
+    NS_SWIFT_NAME(celu(alpha:));
+
+/*! @abstract   Create a hard shrink activation layer
+    @return     A new activation layer
+ */
+@property (nonatomic, class, readonly) MLCActivationLayer *hardShrinkLayer;
+
+/*! @abstract   Create a hard shrink activation layer
+    @param      lambda   The lambda value for the hard shrink formation
+    @return     A new activation layer
+ */
++ (instancetype)hardShrinkLayerWithLambda:(float)lambda
+   NS_SWIFT_NAME(hardShrink(lambda:));
+
+/*! @abstract   Create a soft shrink activation layer
+    @return     A new activation layer
+ */
+@property (nonatomic, class, readonly) MLCActivationLayer *softShrinkLayer;
+
+/*! @abstract   Create a soft shrink activation layer
+    @param      lambda   The lambda value for the soft shrink formation
+    @return     A new activation layer
+ */
++ (instancetype)softShrinkLayerWithLambda:(float)lambda
+    NS_SWIFT_NAME(softShrink(lambda:));
+
+/*! @abstract   Create a TanhShrink activation layer
+    @return     A new activation layer
+ */
+@property (nonatomic, class, readonly) MLCActivationLayer *tanhShrinkLayer;
+
+/*! @abstract   Create a threshold activation layer
+    @param      threshold    The value to threshold at
+    @param      replacement  The value to replace with
+    @return     A new activation layer
+ */
++ (instancetype)thresholdLayerWithThreshold:(float)threshold
+                                replacement:(float)replacement
+    NS_SWIFT_NAME(threshold(_:replacement:));
+
+/*! @abstract   Create a GELU activation layer
+    @return     A new activation layer
+ */
+@property (nonatomic, class, readonly) MLCActivationLayer *geluLayer;
+
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCAdamOptimizer.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCAdamOptimizer.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCAdamOptimizer.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCAdamOptimizer.h	2020-06-18 10:47:02.000000000 -0400
@@ -0,0 +1,67 @@
+//
+//  MLCAdamOptimizer.h
+//  MLCompute
+//
+//  Copyright © 2019 Apple. All rights reserved.
+//
+
+#import <MLCompute/MLCompute.h>
+
+@class MLCDevice;
+@class MLCOptimizerDescriptor;
+
+NS_ASSUME_NONNULL_BEGIN
+
+/*! @class      MLCAdamOptimizer
+    @discussion The MLCAdamOptimizer specifies the Adam optimizer.
+ */
+MLCOMPUTE_CLASS_AVAILABLE_STARTING(macos(10.15), ios(14.0), tvos(14.0))
+@interface  MLCAdamOptimizer : MLCOptimizer<NSCopying>
+
+/*! @property   beta1
+    @abstract   Coefficent used for computing running averages of gradient.
+    @discussion The default is 0.9.
+ */
+@property (readonly, nonatomic) float beta1;
+
+/*! @property   beta2
+    @abstract   Coefficent used for computing running averages of square of gradient.
+    @discussion The default is 0.999.
+ */
+@property (readonly, nonatomic) float beta2;
+
+/*! @property   epsilon
+    @abstract   A term added to improve numerical stability.
+    @discussion The default is 1e-8.
+ */
+@property (readonly, nonatomic) float epsilon;
+
+/*! @property   timeStep
+    @abstract   The current timestep used for the update.  
+    @discussion The default is 1.
+ */
+@property (readonly, nonatomic) NSUInteger timeStep;
+
+
+/*! @abstract   Create a MLCAdamOptimizer object with defaults
+    @return     A new MLCAdamOptimizer object.
+ */
++ (instancetype)optimizerWithDescriptor:(MLCOptimizerDescriptor *)optimizerDescriptor;
+
+/*! @abstract   Create a MLCAdamOptimizer object
+    @param      optimizerDescriptor    The optimizer descriptor object
+    @param      beta1                                   The beta1 value
+    @param      beta2                                   The beta2 value
+    @param      epsilon                              The epsilon value to use to improve numerical stability
+    @param      timeStep                            The initial timestep to use for the update
+    @return     A new MLCAdamOptimizer object.
+ */
++ (instancetype)optimizerWithDescriptor:(MLCOptimizerDescriptor *)optimizerDescriptor
+                                  beta1:(float)beta1
+                                  beta2:(float)beta2
+                                epsilon:(float)epsilon
+                               timeStep:(NSUInteger)timeStep;
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCArithmeticLayer.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCArithmeticLayer.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCArithmeticLayer.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCArithmeticLayer.h	2020-06-18 10:47:03.000000000 -0400
@@ -0,0 +1,39 @@
+//
+//  MLCArithmeticLayer.h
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
+/*! @class      MLCArithmeticLayer
+    @abstract   An arithmetic layer
+ */
+MLCOMPUTE_CLASS_AVAILABLE_STARTING(macos(10.16), ios(14.0), tvos(14.0))
+@interface MLCArithmeticLayer : MLCLayer
+
+/*! @property   operation
+    @abstract   The arithmetic operation.
+ */
+@property (readonly, nonatomic) MLCArithmeticOperation operation;
+
+/*! @abstract   Create an arithmetic layer
+    @param      operation    The arithmetic operation
+    @return     A new arithmetic layer
+ */
++ (instancetype)layerWithOperation:(MLCArithmeticOperation)operation;
+
+@end
+
+NS_ASSUME_NONNULL_END
+
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCBatchNormalizationLayer.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCBatchNormalizationLayer.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCBatchNormalizationLayer.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCBatchNormalizationLayer.h	2020-06-18 10:47:02.000000000 -0400
@@ -0,0 +1,107 @@
+//
+//  MLCBatchNormalizationLayer.h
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
+@class MLCTensorParameter;
+@class MLCActivationLayer;
+
+NS_ASSUME_NONNULL_BEGIN
+
+/*! @class      MLCBatchNormalizationLayer
+    @abstract   A batch normalizaion layer
+ */
+MLCOMPUTE_CLASS_AVAILABLE_STARTING(macos(10.16), ios(14.0), tvos(14.0))
+@interface MLCBatchNormalizationLayer : MLCLayer
+
+/*! @property   featureChannelCount
+    @abstract   The number of feature channels
+ */
+@property (readonly, nonatomic) NSUInteger featureChannelCount;
+
+/*! @property   mean
+    @abstract   The mean tensor
+ */
+@property (readonly, nonatomic, retain) MLCTensor *mean;
+
+/*! @property   variance
+    @abstract   The variance tensor
+ */
+@property (readonly, nonatomic, retain) MLCTensor *variance;
+
+/*! @property   beta
+    @abstract   The beta tensor
+ */
+@property (readonly, nonatomic, nullable, retain) MLCTensor *beta;
+
+/*! @property   gamma
+    @abstract   The gamma tensor
+ */
+@property (readonly, nonatomic, nullable, retain) MLCTensor *gamma;
+
+/*! @property   betaParameter
+    @abstract   The beta tensor parameter used for optimizer update
+ */
+@property (readonly, nonatomic, nullable, retain) MLCTensorParameter *betaParameter;
+
+/*! @property   gammaParameter
+    @abstract   The gamma tensor parameter used for optimizer update
+ */
+@property (readonly, nonatomic, nullable, retain) MLCTensorParameter *gammaParameter;
+
+/*! @property   varianceEpsilon
+    @abstract   A value used for numerical stability
+ */
+@property (readonly, nonatomic) float varianceEpsilon;
+
+/*! @property   momentum
+    @abstract   The value used for the running mean and variance computation
+    @discussion The default is 0.99f.
+ */
+@property (readonly, nonatomic) float momentum;
+
+/*! @abstract   Create a batch normalization layer
+    @param      mean                              The mean tensor
+    @param      variance                     The variance tensor
+    @param      beta                              The beta tensor
+    @param      gamma                            The gamma tensor
+    @param      varianceEpsilon    The  epslion value
+    @return     A new batch normalization layer.
+ */
++ (instancetype _Nullable)layerWithFeatureChannelCount:(NSUInteger)featureChannelCount
+                                                  mean:(MLCTensor *)mean
+                                              variance:(MLCTensor *)variance
+                                                  beta:(MLCTensor * _Nullable)beta
+                                                 gamma:(MLCTensor * _Nullable)gamma
+                                       varianceEpsilon:(float)varianceEpsilon;
+
+/*! @abstract   Create a batch normalization layer
+    @param      mean                              The mean tensor
+    @param      variance                     The variance tensor
+    @param      beta                              The beta tensor
+    @param      gamma                            The gamma tensor
+    @param      varianceEpsilon    The  epslion value
+    @param      momentum                     The  momentum value for the running mean and variance computation
+    @return     A new batch normalization layer.
+ */
++ (instancetype _Nullable)layerWithFeatureChannelCount:(NSUInteger)featureChannelCount
+                                                  mean:(MLCTensor *)mean
+                                              variance:(MLCTensor *)variance
+                                                  beta:(MLCTensor * _Nullable)beta
+                                                 gamma:(MLCTensor * _Nullable)gamma
+                                       varianceEpsilon:(float)varianceEpsilon
+                                              momentum:(float)momentum;
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCConcatenationLayer.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCConcatenationLayer.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCConcatenationLayer.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCConcatenationLayer.h	2020-06-18 10:47:03.000000000 -0400
@@ -0,0 +1,46 @@
+//
+//  MLCConcatenationLayer.h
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
+
+/*! @class      MLCConcatenationLayer
+    @abstract   A concatenation layer
+ */
+MLCOMPUTE_CLASS_AVAILABLE_STARTING(macos(10.16), ios(14.0), tvos(14.0))
+@interface MLCConcatenationLayer : MLCLayer
+
+/*! @property   dimension
+    @abstract   The dimension (or axis) along which to concatenate tensors
+    @discussion The default value is 1 (which typically represents features channels)
+ */
+@property (readonly, nonatomic) NSUInteger dimension;
+
+/*! @abstract   Create a concatenation layer
+    @return     A new concatenation layer
+ */
++ (instancetype)layer
+    NS_SWIFT_NAME(init());
+
+/*! @abstract   Create a concatenation layer
+    @param      dimension  The concatenation dimension
+    @return     A new concatenation layer
+ */
++ (instancetype)layerWithDimension:(NSUInteger)dimension;
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCConvolutionDescriptor.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCConvolutionDescriptor.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCConvolutionDescriptor.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCConvolutionDescriptor.h	2020-06-18 10:47:02.000000000 -0400
@@ -0,0 +1,277 @@
+//
+//  MLCConvolutionDescriptor.h
+//  MLCompute
+//
+//  Copyright © 2019 Apple. All rights reserved.
+//
+
+#import <Foundation/Foundation.h>
+
+#import <MLCompute/MLCDefines.h>
+#import <MLCompute/MLCTypes.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+/*! @class      MLCConvolutionDescriptor
+    @discussion The MLCConvolutionDescriptor specifies a convolution descriptor
+ */
+MLCOMPUTE_CLASS_AVAILABLE_STARTING(macos(10.16), ios(14.0), tvos(14.0))
+@interface MLCConvolutionDescriptor : NSObject <NSCopying>
+
+/*! @property   convolutionType
+    @abstract   The type of convolution.
+ */
+@property (readonly, nonatomic) MLCConvolutionType convolutionType;
+
+/*! @property   kernelWidth
+    @abstract   The convolution kernel size in x.
+ */
+@property (readonly, nonatomic) NSUInteger kernelWidth NS_REFINED_FOR_SWIFT;
+
+/*! @property   kernelHeight
+    @abstract   The convolution kernel size in y.
+ */
+@property (readonly, nonatomic) NSUInteger kernelHeight NS_REFINED_FOR_SWIFT;
+
+/*! @property   inputFeatureChannelCount
+    @abstract   Number of channels in the input tensor
+ */
+@property (readonly, nonatomic) NSUInteger inputFeatureChannelCount;
+
+/*! @property   outputFeatureChannelCount
+    @abstract   Number of channels in the output tensor
+ */
+@property (readonly, nonatomic) NSUInteger outputFeatureChannelCount;
+
+/*! @property   strideInX
+    @abstract   The stride of the kernel in x.
+ */
+@property (readonly, nonatomic) NSUInteger strideInX NS_REFINED_FOR_SWIFT;
+
+/*! @property   strideInY
+    @abstract   The stride of the kernel in y.
+ */
+@property (readonly, nonatomic) NSUInteger strideInY NS_REFINED_FOR_SWIFT;
+
+/*! @property   dilationRateInX
+    @abstract   The dilation rate i.e. stride of elements in the kernel in x.
+ */
+@property (readonly, nonatomic) NSUInteger dilationRateInX NS_REFINED_FOR_SWIFT;
+
+/*! @property   dilationRateInY
+    @abstract   The dilation rate i.e. stride of elements in the kernel in y.
+ */
+@property (readonly, nonatomic) NSUInteger dilationRateInY NS_REFINED_FOR_SWIFT;
+
+/*! @property   groupCount
+    @abstract   Number of blocked connections from input channels to output channels
+ */
+@property (readonly, nonatomic) NSUInteger groupCount;
+
+/*! @property   paddingPolicy
+    @abstract   The padding policy to use.
+ */
+@property (readonly, nonatomic) MLCPaddingPolicy paddingPolicy NS_REFINED_FOR_SWIFT;
+
+/*! @property   paddingSizeInX
+    @abstract   The pooling size in x (left and right) to use if paddingPolicy is MLCPaddingPolicyUsePaddingSize
+ */
+@property (readonly, nonatomic) NSUInteger paddingSizeInX NS_REFINED_FOR_SWIFT;
+
+/*! @property   paddingSizeInY
+    @abstract   The pooling size in y (top and bottom) to use if paddingPolicy is MLCPaddingPolicyUsePaddingSize
+ */
+@property (readonly, nonatomic) NSUInteger paddingSizeInY NS_REFINED_FOR_SWIFT;
+
+/*! @property   isConvolutionTranspose
+    @abstract   A flag to indicate if this is a convolution transpose
+ */
+@property (readonly, nonatomic) BOOL isConvolutionTranspose;
+
+/*! @property   usesDepthwiseConvolution
+    @abstract   A flag to indicate depthwise convolution
+ */
+@property (readonly, nonatomic) BOOL usesDepthwiseConvolution;
+
+/*! @abstract   Creates a convolution descriptor with the specified convolution type.
+    @param      convolutionType              The type of convolution.
+    @param      kernelSizes                  The kernel sizes in x and y.
+    @param      inputFeatureChannelCount     The number of feature channels in the input tensor.
+    @param      outputFeatureChannelCount    The number of feature channels in the output tensor. When the convolution type is \p MLCConvolutionTypeDepthwise , this value must be a multiple of \p inputFeatureChannelCount .
+    @param      groupCount                   The number of groups.
+    @param      strides                      The kernel strides in x and y.
+    @param      dilationRates                The dilation rates in x and y.
+    @param      paddingPolicy                The padding policy.
+    @param      paddingSizes                 The padding sizes in x and y if padding policy is \p MLCPaddingPolicyUsePaddingSize .
+    @return     A new convolution descriptor.
+ */
++ (instancetype)descriptorWithType:(MLCConvolutionType)convolutionType
+                       kernelSizes:(NSArray<NSNumber *> *)kernelSizes
+          inputFeatureChannelCount:(NSUInteger)inputFeatureChannelCount
+         outputFeatureChannelCount:(NSUInteger)outputFeatureChannelCount
+                        groupCount:(NSUInteger)groupCount
+                           strides:(NSArray<NSNumber *> *)strides
+                     dilationRates:(NSArray<NSNumber *> *)dilationRates
+                     paddingPolicy:(MLCPaddingPolicy)paddingPolicy
+                      paddingSizes:(NSArray<NSNumber *> * _Nullable)paddingSizes
+    NS_REFINED_FOR_SWIFT;
+
+/*! @abstract   Create a MLCConvolutionDescriptor object
+    @param      kernelWidth                         The kernel size in x
+    @param      kernelHeight                       The kernel size in x
+    @param      inputFeatureChannelCount     The number of feature channels in the input tensor
+    @param      outputFeatureChannelCount   The number of feature channels in the output tensor
+    @return     A new MLCConvolutionDescriptor object.
+ */
++ (instancetype)descriptorWithKernelWidth:(NSUInteger)kernelWidth
+                             kernelHeight:(NSUInteger)kernelHeight
+                 inputFeatureChannelCount:(NSUInteger)inputFeatureChannelCount
+                outputFeatureChannelCount:(NSUInteger)outputFeatureChannelCount
+    NS_REFINED_FOR_SWIFT;
+
+/*! @abstract   Create a MLCConvolutionDescriptor object
+    @param      kernelSizes                         The kernel sizes in x and y
+    @param      inputFeatureChannelCount     The number of feature channels in the input tensor
+    @param      outputFeatureChannelCount   The number of feature channels in the output tensor
+    @param      strides                                  The kernel strides in x and y
+    @param      paddingPolicy                    The padding policy
+    @param      paddingSizes                      The padding sizes in x and y if padding policy is MLCPaddingPolicyUsePaddingSIze
+    @return     A new MLCConvolutionDescriptor object.
+ */
++ (instancetype)descriptorWithKernelSizes:(NSArray<NSNumber *> *)kernelSizes
+                 inputFeatureChannelCount:(NSUInteger)inputFeatureChannelCount
+                outputFeatureChannelCount:(NSUInteger)outputFeatureChannelCount
+                                  strides:(NSArray<NSNumber *> *)strides
+                            paddingPolicy:(MLCPaddingPolicy)paddingPolicy
+                             paddingSizes:(NSArray<NSNumber *> * _Nullable)paddingSizes
+    NS_REFINED_FOR_SWIFT;
+
+/*! @abstract   Create a MLCConvolutionDescriptor object
+    @param      kernelSizes                         The kernel sizes in x and y
+    @param      inputFeatureChannelCount     The number of feature channels in the input tensor
+    @param      outputFeatureChannelCount   The number of feature channels in the output tensor
+    @param      groupCount                           Number of groups
+    @param      strides                                  The kernel strides in x and y
+    @param      dilationRates                    The dilation rates in x and y
+    @param      paddingPolicy                    The padding policy
+    @param      paddingSizes                      The padding sizes in x and y if padding policy is MLCPaddingPolicyUsePaddingSIze
+    @return     A new MLCConvolutionDescriptor object.
+ */
++ (instancetype)descriptorWithKernelSizes:(NSArray<NSNumber *> *)kernelSizes
+                 inputFeatureChannelCount:(NSUInteger)inputFeatureChannelCount
+                outputFeatureChannelCount:(NSUInteger)outputFeatureChannelCount
+                               groupCount:(NSUInteger)groupCount
+                                  strides:(NSArray<NSNumber *> *)strides
+                            dilationRates:(NSArray<NSNumber *> *)dilationRates
+                            paddingPolicy:(MLCPaddingPolicy)paddingPolicy
+                             paddingSizes:(NSArray<NSNumber *> * _Nullable)paddingSizes
+    NS_REFINED_FOR_SWIFT;
+
+/*! @abstract   Create a MLCConvolutionDescriptor object for convolution transpose
+    @param      kernelWidth                         The kernel size in x
+    @param      kernelHeight                       The kernel size in x
+    @param      inputFeatureChannelCount     The number of feature channels in the input tensor
+    @param      outputFeatureChannelCount   The number of feature channels in the output tensor
+    @return     A new MLCConvolutionDescriptor object.
+ */
++ (instancetype)convolutionTransposeDescriptorWithKernelWidth:(NSUInteger)kernelWidth
+                                                 kernelHeight:(NSUInteger)kernelHeight
+                                     inputFeatureChannelCount:(NSUInteger)inputFeatureChannelCount
+                                    outputFeatureChannelCount:(NSUInteger)outputFeatureChannelCount
+    NS_SWIFT_NAME(init(transposeWithKernelWidth:kernelHeight:inputFeatureChannelCount:outputFeatureChannelCount:));
+
+/*! @abstract   Create a MLCConvolutionDescriptor object for convolution transpose
+    @param      kernelSizes                         The kernel sizes in x and y
+    @param      inputFeatureChannelCount     The number of feature channels in the input tensor
+    @param      outputFeatureChannelCount   The number of feature channels in the output tensor
+    @param      strides                                  The kernel strides in x and y
+    @param      paddingPolicy                    The padding policy
+    @param      paddingSizes                      The padding sizes in x and y if padding policy is MLCPaddingPolicyUsePaddingSIze
+    @return     A new MLCConvolutionDescriptor object.
+ */
++ (instancetype)convolutionTransposeDescriptorWithKernelSizes:(NSArray<NSNumber *> *)kernelSizes
+                                     inputFeatureChannelCount:(NSUInteger)inputFeatureChannelCount
+                                    outputFeatureChannelCount:(NSUInteger)outputFeatureChannelCount
+                                                      strides:(NSArray<NSNumber *> *)strides
+                                                paddingPolicy:(MLCPaddingPolicy)paddingPolicy
+                                                 paddingSizes:(NSArray<NSNumber *> * _Nullable)paddingSizes
+    NS_REFINED_FOR_SWIFT
+    NS_SWIFT_NAME(init(__transposeWithKernelSizes:inputFeatureChannelCount:outputFeatureChannelCount:strides:paddingPolicy:paddingSizes:));
+
+/*! @abstract   Create a MLCConvolutionDescriptor object for convolution transpose
+    @param      kernelSizes                         The kernel sizes in x and y
+    @param      inputFeatureChannelCount     The number of feature channels in the input tensor
+    @param      outputFeatureChannelCount   The number of feature channels in the output tensor
+    @param      groupCount                           Number of groups
+    @param      strides                                  The kernel strides in x and y
+    @param      dilationRates                    The dilation rates in x and y
+    @param      paddingPolicy                    The padding policy
+    @param      paddingSizes                      The padding sizes in x and y if padding policy is MLCPaddingPolicyUsePaddingSIze
+    @return     A new MLCConvolutionDescriptor object.
+ */
++ (instancetype)convolutionTransposeDescriptorWithKernelSizes:(NSArray<NSNumber *> *)kernelSizes
+                                     inputFeatureChannelCount:(NSUInteger)inputFeatureChannelCount
+                                    outputFeatureChannelCount:(NSUInteger)outputFeatureChannelCount
+                                                   groupCount:(NSUInteger)groupCount
+                                                      strides:(NSArray<NSNumber *> *)strides
+                                                dilationRates:(NSArray<NSNumber *> *)dilationRates
+                                                paddingPolicy:(MLCPaddingPolicy)paddingPolicy
+                                                 paddingSizes:(NSArray<NSNumber *> * _Nullable)paddingSizes
+    NS_REFINED_FOR_SWIFT
+    NS_SWIFT_NAME(init(__transposeWithKernelSizes:inputFeatureChannelCount:outputFeatureChannelCount:groupCount:strides:dilationRates:paddingPolicy:paddingSizes:));
+
+
+/*! @abstract   Create a MLCConvolutionDescriptor object for depthwise convolution
+    @param      kernelWidth                         The kernel size in x
+    @param      kernelHeight                       The kernel size in x
+    @param      inputFeatureChannelCount     The number of feature channels in the input tensor
+    @param      channelMultiplier            The channel multiplier
+    @return     A new MLCConvolutionDescriptor object.
+ */
++ (instancetype)depthwiseConvolutionDescriptorWithKernelWidth:(NSUInteger)kernelWidth
+                                                 kernelHeight:(NSUInteger)kernelHeight
+                                     inputFeatureChannelCount:(NSUInteger)inputFeatureChannelCount
+                                            channelMultiplier:(NSUInteger)channelMultiplier
+    NS_SWIFT_NAME(init(depthwiseWithKernelWidth:kernelHeight:inputFeatureChannelCount:channelMultiplier:));
+
+/*! @abstract   Create a MLCConvolutionDescriptor object for depthwise convolution
+    @param      kernelSizes                         The kernel sizes in x and y
+    @param      inputFeatureChannelCount     The number of feature channels in the input tensor
+    @param      channelMultiplier            The channel multiplier
+    @param      strides                                  The kernel strides in x and y
+    @param      paddingPolicy                    The padding policy
+    @param      paddingSizes                      The padding sizes in x and y if padding policy is MLCPaddingPolicyUsePaddingSIze
+    @return     A new MLCConvolutionDescriptor object.
+ */
++ (instancetype)depthwiseConvolutionDescriptorWithKernelSizes:(NSArray<NSNumber *> *)kernelSizes
+                                     inputFeatureChannelCount:(NSUInteger)inputFeatureChannelCount
+                                            channelMultiplier:(NSUInteger)channelMultiplier
+                                                      strides:(NSArray<NSNumber *> *)strides
+                                                paddingPolicy:(MLCPaddingPolicy)paddingPolicy
+                                                 paddingSizes:(NSArray<NSNumber *> * _Nullable)paddingSizes
+    NS_REFINED_FOR_SWIFT
+    NS_SWIFT_NAME(init(__depthwiseWithKernelSizes:inputFeatureChannelCount:channelMultiplier:strides:paddingPolicy:paddingSizes:));
+
+/*! @abstract   Create a MLCConvolutionDescriptor object for depthwise convolution
+    @param      kernelSizes                         The kernel sizes in x and y
+    @param      inputFeatureChannelCount     The number of feature channels in the input tensor
+    @param      channelMultiplier            The channel multiplier
+    @param      strides                                  The kernel strides in x and y
+    @param      dilationRates                    The dilation rates in x and y
+    @param      paddingPolicy                    The padding policy
+    @param      paddingSizes                      The padding sizes in x and y if padding policy is MLCPaddingPolicyUsePaddingSIze
+    @return     A new MLCConvolutionDescriptor object.
+ */
++ (instancetype)depthwiseConvolutionDescriptorWithKernelSizes:(NSArray<NSNumber *> *)kernelSizes
+                                     inputFeatureChannelCount:(NSUInteger)inputFeatureChannelCount
+                                            channelMultiplier:(NSUInteger)channelMultiplier
+                                                      strides:(NSArray<NSNumber *> *)strides
+                                                dilationRates:(NSArray<NSNumber *> *)dilationRates
+                                                paddingPolicy:(MLCPaddingPolicy)paddingPolicy
+                                                 paddingSizes:(NSArray<NSNumber *> * _Nullable)paddingSizes
+    NS_REFINED_FOR_SWIFT
+    NS_SWIFT_NAME(init(__depthwiseWithKernelSizes:inputFeatureChannelCount:channelMultiplier:strides:dilationRates:paddingPolicy:paddingSizes:));
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCConvolutionLayer.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCConvolutionLayer.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCConvolutionLayer.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCConvolutionLayer.h	2020-06-18 10:47:03.000000000 -0400
@@ -0,0 +1,65 @@
+//
+//  MLCConvolutionLayer.h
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
+@class MLCConvolutionDescriptor;
+@class MLCTensor;
+@class MLCTensorParameter;
+
+NS_ASSUME_NONNULL_BEGIN
+
+/*! @class      MLCConvolutionLayer
+    @abstract   A convolution layer
+ */
+MLCOMPUTE_CLASS_AVAILABLE_STARTING(macos(10.16), ios(14.0), tvos(14.0))
+@interface MLCConvolutionLayer : MLCLayer
+
+/*! @property   descriptor
+    @abstract   The convolution descriptor
+ */
+@property (readonly, nonatomic, copy) MLCConvolutionDescriptor *descriptor;
+
+/*! @property   weights
+    @abstract   The weights tensor used by the convolution layer
+ */
+@property (readonly, nonatomic, retain) MLCTensor *weights;
+
+/*! @property   biases
+    @abstract   The bias tensor used by the convolution layer
+ */
+@property (readonly, nonatomic, nullable, retain) MLCTensor *biases;
+
+/*! @property   weightsParameter
+    @abstract   The weights tensor parameter used for optimizer update
+ */
+@property (readonly, nonatomic, retain) MLCTensorParameter *weightsParameter;
+
+/*! @property   biasesParameter
+    @abstract   The bias tensor parameter used for optimizer update
+ */
+@property (readonly, nonatomic, nullable, retain) MLCTensorParameter *biasesParameter;
+
+
+/*! @abstract   Create a convolution layer
+    @param      weights        The weights tensor
+    @param      biases         The bias tensor
+    @param      descriptor     The convolution descriptor
+    @return     A new convolution layer.
+ */
++ (instancetype _Nullable)layerWithWeights:(MLCTensor *)weights
+                                    biases:(MLCTensor * _Nullable)biases
+                                descriptor:(MLCConvolutionDescriptor *)descriptor;
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCDefines.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCDefines.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCDefines.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCDefines.h	2020-06-18 10:47:02.000000000 -0400
@@ -0,0 +1,48 @@
+//
+//  MLCDefines.h
+//  MLCompute
+//
+//  Copyright © 2019 Apple. All rights reserved.
+//
+
+#ifndef MLComputeDefines_h
+#define MLComputeDefines_h
+
+/*
+ *  Identify compiler capabilities
+ *  clang will define these. Other compilers maybe not.
+ */
+
+#ifndef __has_attribute
+#    define __has_attribute(a)   0
+#endif
+#ifndef __has_feature
+#    define __has_feature(f)     0
+#endif
+#ifndef __has_extension
+#    define __has_extension(e)   0
+#endif
+
+/*
+ *  Macros to describe MLCompute functionality availability by operating system revision.
+ */
+
+#ifdef MLCOMPUTE_HIDE_AVAILABILITY
+#    define MLCOMPUTE_ENUM_AVAILABLE_STARTING(...)
+#    define MLCOMPUTE_ENUM_AVAILABLE_STARTING_BUT_DEPRECATED(...)
+#    define MLCOMPUTE_CLASS_AVAILABLE_STARTING(...)
+#    define MLCOMPUTE_PROTOCOL_AVAILABLE_STARTING(...)
+#    define MLCOMPUTE_AVAILABLE_STARTING(...)
+#    define MLCOMPUTE_AVAILABLE_STARTING_BUT_DEPRECATED(...)
+#    define MLCOMPUTE_UNAVAILABLE(...)
+#else
+#    define MLCOMPUTE_ENUM_AVAILABLE_STARTING(...)                    __API_AVAILABLE(__VA_ARGS__)
+#    define MLCOMPUTE_ENUM_AVAILABLE_STARTING_BUT_DEPRECATED(...)     __API_DEPRECATED_WITH_REPLACEMENT(__VA_ARGS__)
+#    define MLCOMPUTE_CLASS_AVAILABLE_STARTING(...)                   __API_AVAILABLE(__VA_ARGS__)
+#    define MLCOMPUTE_PROTOCOL_AVAILABLE_STARTING(...)                __API_AVAILABLE(__VA_ARGS__)
+#    define MLCOMPUTE_AVAILABLE_STARTING(...)                         __API_AVAILABLE(__VA_ARGS__)
+#    define MLCOMPUTE_AVAILABLE_STARTING_BUT_DEPRECATED(...)          __API_DEPRECATED_WITH_REPLACEMENT(__VA_ARGS__)
+#    define MLCOMPUTE_UNAVAILABLE(...)                                __API_UNAVAILABLE(__VA_ARGS__)
+#endif
+
+#endif /* MLComputeDefines_h */
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCDevice.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCDevice.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCDevice.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCDevice.h	2020-06-18 10:47:03.000000000 -0400
@@ -0,0 +1,57 @@
+//
+//  MLCDevice.h
+//  MLCompute
+//
+//  Copyright © 2019 Apple. All rights reserved.
+//
+
+#import <Foundation/Foundation.h>
+#import <Metal/Metal.h>
+#import <MLCompute/MLCDefines.h>
+#import <MLCompute/MLCTypes.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+/*! @class      MLCDevice
+    @discussion A device that will be used to execute a neural network
+ */
+MLCOMPUTE_CLASS_AVAILABLE_STARTING(macos(10.16), ios(14.0), tvos(14.0))
+@interface MLCDevice : NSObject<NSCopying>
+
+/*! @property   type
+    @abstract   The device type.
+    @discussion Recommend that developers use MLCDeviceTypeAny as the device type.
+                This will ensure that MLCompute will select the best device to execute the neural network.
+                If developers want to be able to control device selection, they can select CPU or GPU and
+                for the GPU, they can also select a specific Metal device.
+ */
+@property (readonly, nonatomic) MLCDeviceType type;
+
+@property (readonly, nonatomic) NSArray<id<MTLDevice>> *gpuDevices;
+
+/*! @abstract   Creates a device which uses the CPU.
+ *  @return     A new device.
+ */
++ (instancetype)cpuDevice;
+
+/*! @abstract   Creates a device which uses a GPU, if any.
+    @return     A new device, or `nil` if no GPU exists.
+ */
++ (instancetype _Nullable)gpuDevice;
+
+/*! @abstract   Create a MLCDevice object
+    @param      type    A device type
+    @return     A new device object
+ */
++ (instancetype _Nullable)deviceWithType:(MLCDeviceType)type;
+
+/*! @abstract   Create a MLCDevice object
+    @discussion This method can be used by developers to select specific GPUs
+    @param      gpus    List of Metal devices
+    @return     A new device object
+ */
++ (instancetype _Nullable)deviceWithGPUDevices:(NSArray<id<MTLDevice>> *)gpus;
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCDropoutLayer.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCDropoutLayer.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCDropoutLayer.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCDropoutLayer.h	2020-06-18 10:47:03.000000000 -0400
@@ -0,0 +1,47 @@
+//
+//  MLCDropoutLayer.h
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
+/*! @class      MLCDropoutLayer
+    @abstract   A dropout layer
+ */
+MLCOMPUTE_CLASS_AVAILABLE_STARTING(macos(10.16), ios(14.0), tvos(14.0))
+@interface MLCDropoutLayer : MLCLayer
+
+/*! @property   rate
+    @abstract   The probability that each element is dropped
+ */
+@property (readonly, nonatomic) float rate;
+
+/*! @property   seed
+    @abstract   The initial seed used to generate random numbers
+ */
+@property (readonly, nonatomic) NSUInteger seed;
+
+/*! @abstract   Create a dropout layer
+    @param      rate  A scalar float value. The probability that each element is dropped.
+    @param      seed  The seed used to generate random numbers.
+    @return     A new dropout layer
+ */
++ (instancetype)layerWithRate:(float)rate
+                         seed:(NSUInteger)seed;
+
+@end
+
+NS_ASSUME_NONNULL_END
+
+
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCEmbeddingDescriptor.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCEmbeddingDescriptor.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCEmbeddingDescriptor.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCEmbeddingDescriptor.h	2020-06-18 10:47:02.000000000 -0400
@@ -0,0 +1,69 @@
+//
+//  MLCEmbeddingDescriptor.h
+//  MLCompute
+//
+//  Copyright © 2020 Apple. All rights reserved.
+//
+
+#import <Foundation/Foundation.h>
+
+#import <MLCompute/MLCDefines.h>
+#import <MLCompute/MLCTypes.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+/*! @class      MLCEmbeddingDescriptor
+ @discussion The MLCEmbeddingDescriptor specifies an embedding layer descriptor
+ */
+MLCOMPUTE_CLASS_AVAILABLE_STARTING(macos(10.16), ios(14.0), tvos(14.0))
+@interface MLCEmbeddingDescriptor : NSObject <NSCopying>
+
++ (instancetype)new NS_UNAVAILABLE;
+- (instancetype)init NS_UNAVAILABLE;
+
+/*! @property   embeddingCount
+ *  @abstract   The size of the dictionary
+ */
+@property (readonly, nonatomic) NSNumber *embeddingCount NS_REFINED_FOR_SWIFT;
+
+/*! @property   embeddingDimension
+ *  @abstract   An unsigned int, the dimension of embedding vectors
+ */
+@property (readonly, nonatomic) NSNumber *embeddingDimension NS_REFINED_FOR_SWIFT;
+
+/*! @property   paddingIndex
+ *  @abstract   An unsigned int, if set, initializes the embedding vector at paddingIndex to zero, which will not be updated in gradient pass either, Default=nil
+ */
+@property (readonly, nonatomic) NSNumber * _Nullable paddingIndex NS_REFINED_FOR_SWIFT;
+
+/*! @property   maximumNorm
+ *  @abstract   A float, if set, in the forward pass only, the selected embedding vectors will be re-normalized to have an Lp norm of less than maximumNorm in the dictionary, Default=nil
+ */
+@property (readonly, nonatomic) NSNumber * _Nullable maximumNorm NS_REFINED_FOR_SWIFT;
+
+/*! @property   pNorm
+ *  @abstract   A float, the p of the Lp norm, can be set to infinity norm by [NSNumber numberWithFloat:INFINITY]. Default=2.0
+ */
+@property (readonly, nonatomic) NSNumber * _Nullable pNorm NS_REFINED_FOR_SWIFT;
+
+/*! @property   scalesGradientByFrequency
+ *  @abstract   If set, the gradients are scaled by the inverse of the frequency of the words in batch before the weight update. Default=NO
+ */
+@property (readonly, nonatomic) BOOL scalesGradientByFrequency;
+
++ (instancetype _Nullable)descriptorWithEmbeddingCount:(NSNumber *)embeddingCount
+                                    embeddingDimension:(NSNumber *)embeddingDimension
+    NS_REFINED_FOR_SWIFT;
+
++ (instancetype _Nullable)descriptorWithEmbeddingCount:(NSNumber *)embeddingCount
+                                    embeddingDimension:(NSNumber *)embeddingDimension
+                                          paddingIndex:(NSNumber * _Nullable)paddingIndex
+                                           maximumNorm:(NSNumber * _Nullable)maximumNorm
+                                                 pNorm:(NSNumber * _Nullable)pNorm
+                             scalesGradientByFrequency:(BOOL)scalesGradientByFrequency
+    NS_REFINED_FOR_SWIFT;
+
+@end
+
+NS_ASSUME_NONNULL_END
+
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCEmbeddingLayer.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCEmbeddingLayer.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCEmbeddingLayer.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCEmbeddingLayer.h	2020-06-18 10:47:02.000000000 -0400
@@ -0,0 +1,35 @@
+//
+//  MLCEmbeddingLayer.h
+//  MLCompute
+//
+//  Copyright © 2020 Apple. All rights reserved.
+//
+
+#import <Foundation/Foundation.h>
+#import <MLCompute/MLCLayer.h>
+
+@class MLCEmbeddingDescriptor;
+
+NS_ASSUME_NONNULL_BEGIN
+
+/*! @class      MLCEmbeddingLayer
+ *  @abstract   An embedding layer which stores the words embedding
+ */
+MLCOMPUTE_CLASS_AVAILABLE_STARTING(macos(10.16), ios(14.0), tvos(14.0))
+@interface MLCEmbeddingLayer : MLCLayer
+
+@property (readonly, nonatomic, copy) MLCEmbeddingDescriptor *descriptor;
+
+/*! @property   weights
+ *  @abstract   The array of word embeddings
+ */
+@property (readonly, nonatomic, retain) MLCTensor *weights;
+
+
++ (instancetype)layerWithDescriptor:(MLCEmbeddingDescriptor *)descriptor
+                            weights:(MLCTensor *)weights;
+
+@end
+
+NS_ASSUME_NONNULL_END
+
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCFullyConnectedLayer.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCFullyConnectedLayer.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCFullyConnectedLayer.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCFullyConnectedLayer.h	2020-06-18 10:47:03.000000000 -0400
@@ -0,0 +1,65 @@
+//
+//  MLCFullyConnectedLayer.h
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
+@class MLCConvolutionDescriptor;
+@class MLCTensor;
+@class MLCTensorParameter;
+
+NS_ASSUME_NONNULL_BEGIN
+
+/*! @class      MLCFullyConnectedLayer
+    @abstract   A fully connected layer a.k.a a dense layer
+ */
+MLCOMPUTE_CLASS_AVAILABLE_STARTING(macos(10.16), ios(14.0), tvos(14.0))
+@interface MLCFullyConnectedLayer : MLCLayer
+
+/*! @property   descriptor
+    @abstract   The convolution descriptor
+ */
+@property (readonly, nonatomic, copy) MLCConvolutionDescriptor *descriptor;
+
+/*! @property   weights
+    @abstract   The weights tensor used by the convolution layer
+ */
+@property (readonly, nonatomic, retain) MLCTensor *weights;
+
+/*! @property   biases
+    @abstract   The bias tensor used by the convolution layer
+ */
+@property (readonly, nonatomic, retain, nullable) MLCTensor *biases;
+
+/*! @property   weightsParameter
+    @abstract   The weights tensor parameter used for optimizer update
+ */
+@property (readonly, nonatomic, retain) MLCTensorParameter *weightsParameter;
+
+/*! @property   biasesParameter
+    @abstract   The bias tensor parameter used for optimizer update
+ */
+@property (readonly, nonatomic, nullable, retain) MLCTensorParameter *biasesParameter;
+
+
+/*! @abstract   Create a fully connected layer
+    @param      weights        The weights tensor
+    @param      biases         The bias tensor
+    @param      descriptor     The convolution descriptor
+    @return     A new fully connected layer
+ */
++ (instancetype _Nullable)layerWithWeights:(MLCTensor *)weights
+                                    biases:(MLCTensor * _Nullable)biases
+                                descriptor:(MLCConvolutionDescriptor *)descriptor;
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCGramMatrixLayer.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCGramMatrixLayer.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCGramMatrixLayer.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCGramMatrixLayer.h	2020-06-18 10:47:02.000000000 -0400
@@ -0,0 +1,53 @@
+//
+//  MLCGramMatrixLayer.h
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
+
+/*! @class       MLCGramMatrixLayer
+    @abstract    A gram matrix layer
+    @discussion  The MLComputeGramMatrix  specifies a layer which computes the uncentered cross-correlation
+                 values between the spatial planes of each feature channel of a tensor. If the input tensor batch is
+                 x = x[b, y, x, c], where 'b' is batch index, 'y' and 'x' are the spatial coordinates and 'c' is the feature channel
+                 index then this layer computes the values:
+
+                       y = y[b, 1, f, c] = alpha * sum_{x,y} x[b,y,x,f] * x[b,y,x,c], where 'alpha' is a scaling factor.
+
+                 This operation can be interpreted to be computing all combinations of fully connected layers
+                 between the different spatial planes of the input tensor. The results are stored in the feature channel and
+                 'x'-coordinate indices of the output batch.
+
+                 The operation is performed independently for each tensor in a batch.
+ */
+MLCOMPUTE_CLASS_AVAILABLE_STARTING(macos(10.16), ios(14.0), tvos(14.0))
+@interface MLCGramMatrixLayer : MLCLayer
+
+/*! @property   scale
+    @abstract   The scale factor
+ */
+@property (readonly, nonatomic) float scale;
+
+/*! @abstract   Create a GramMatrix layer
+    @param      scale  The scaling factor for the output.
+    @return     A new GramMatrix layer
+ */
++ (instancetype)layerWithScale:(float)scale;
+
+@end
+
+NS_ASSUME_NONNULL_END
+
+
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCGraph.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCGraph.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCGraph.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCGraph.h	2020-06-18 10:47:03.000000000 -0400
@@ -0,0 +1,153 @@
+//
+//  MLCGraph.h
+//  MLCompute
+//
+//  Copyright © 2019 Apple. All rights reserved.
+//
+
+#import <Foundation/Foundation.h>
+
+#import <MLCompute/MLCDefines.h>
+#import <MLCompute/MLCTypes.h>
+
+@class MLCTensor;
+@class MLCLayer;
+@class MLCTensorData;
+
+NS_ASSUME_NONNULL_BEGIN
+
+/*! @class      MLCGraph
+ @discussion A graph of layers that can be used to build a training or inference graph
+ */
+MLCOMPUTE_CLASS_AVAILABLE_STARTING(macos(10.16), ios(14.0), tvos(14.0))
+@interface MLCGraph : NSObject
+
+/*! @abstract   The device to be used when compiling and executing a graph
+ */
+@property (readonly, nonatomic, nullable, retain) MLCDevice *device;
+
+/*! @abstract   Layers in the graph
+ */
+@property (readonly, nonatomic) NSArray<MLCLayer *> *layers;
+
+/*! @abstract   Creates a new graph.
+    @return     A new graph.
+ */
++ (instancetype)graph;
+
+/*! @abstract A DOT representation of the graph.
+ @discussion For more info on the DOT language, refer to https://en.wikipedia.org/wiki/DOT_(graph_description_language).
+ Edges that have a dashed lines are those that have stop gradients, while those with solid lines don't.
+*/
+@property (readonly, nonatomic) NSString *summarizedDOTDescription;
+
+/*! @abstract   Add a layer to the graph
+ @param      layer        The layer
+ @param      source      The source tensor
+ @return     A result tensor
+ */
+- (MLCTensor * _Nullable)nodeWithLayer:(MLCLayer *)layer
+                                source:(MLCTensor *)source;
+
+/*! @abstract   Add a layer to the graph
+ @param      layer        The layer
+ @param      sources    A list of source tensors
+ @return     A result tensor
+ */
+- (MLCTensor * _Nullable)nodeWithLayer:(MLCLayer *)layer
+                               sources:(NSArray<MLCTensor *> *)sources;
+
+/*! @abstract   Add a layer to the graph
+ @param      layer                       The layer
+ @param      sources                   A list of source tensors
+ @param      disableUpdate     A flag to indicate if optimizer update should be disabled for this layer
+ @return     A result tensor
+ */
+- (MLCTensor * _Nullable)nodeWithLayer:(MLCLayer *)layer
+                               sources:(NSArray<MLCTensor *> *)sources
+                         disableUpdate:(BOOL)disableUpdate;
+
+/*! @abstract   Add a loss layer to the graph
+ @param      layer                      The loss layer
+ @param      lossLabels                 The loss labels tensor
+ @return     A result tensor
+ */
+- (MLCTensor * _Nullable)nodeWithLayer:(MLCLayer *)layer
+                               sources:(NSArray<MLCTensor *> *)sources
+                            lossLabels:(NSArray<MLCTensor *> *)lossLabels;
+
+/*! @abstract   Add a split layer to the graph
+ @param      source                     The source tensor
+ @param      splitCount                 The number of splits
+ @param      dimension                  The dimension to split the source tensor
+ @return     A result tensor
+ */
+- (NSArray<MLCTensor *> * _Nullable)splitWithSource:(MLCTensor *)source
+                                         splitCount:(NSUInteger)splitCount
+                                          dimension:(NSUInteger)dimension
+NS_SWIFT_NAME(split(source:splitCount:dimension:));
+
+/*! @abstract   Add a split layer to the graph
+ @param      source                     The source tensor
+ @param      splitSectionLengths        The lengths of each split section
+ @param      dimension                  The dimension to split the source tensor
+ @return     A result tensor
+ */
+- (NSArray<MLCTensor *> * _Nullable)splitWithSource:(MLCTensor *)source
+                                splitSectionLengths:(NSArray<NSNumber *> *)splitSectionLengths
+                                          dimension:(NSUInteger)dimension
+NS_REFINED_FOR_SWIFT;
+
+/*! @abstract   Add a concat layer to the graph
+ @param      sources                   The source tensors to concatenate
+ @param      dimension                 The concatenation dimension
+ @return     A result tensor
+ */
+- (MLCTensor * _Nullable)concatenateWithSources:(NSArray<MLCTensor *> *)sources
+                                      dimension:(NSUInteger)dimension
+NS_SWIFT_NAME(concatenate(sources:dimension:));
+
+/*! @abstract   Add a reshape layer to the graph
+ @param      shape                     An array representing the shape of result tensor
+ @param      source                    The source tensor
+ @return     A result tensor
+ */
+- (MLCTensor * _Nullable)reshapeWithShape:(NSArray<NSNumber *> *)shape
+                                   source:(MLCTensor *)source
+NS_REFINED_FOR_SWIFT;
+
+/*! @abstract   Add a transpose layer to the graph
+ @param      dimensions NSArray<NSNumber *> representing the desired ordering of dimensions
+ The dimensions array specifies the input axis source for each output axis, such that the
+ K'th element in the dimensions array specifies the input axis source for the K'th axis in the
+ output.  The batch dimension which is typically axis 0 cannot be transposed.
+ @return     A result tensor
+ */
+- (MLCTensor * _Nullable)transposeWithDimensions:(NSArray<NSNumber *> *)dimensions
+                                          source:(MLCTensor *)source
+NS_REFINED_FOR_SWIFT;
+
+/*! @abstract   Associates data with input tensors. If the device is GPU, also copies the data to the device memory.
+                Returns true if the data is successfully associated with input tensors.
+    @discussion This function should be used if you execute the forward, gradient and optimizer updates independently.
+                Before the forward pass is executed, the inputs should be written to device memory.  Similarly, before the
+                gradient pass is executed, the inputs (typically the initial gradient tensor) should be written to device
+                memory.  The caller must guarantee the lifetime of the underlying memory of each value of \p inputData for
+                the entirety of each corresponding input tensor's lifetime.
+    @param      inputsData      The input data to use to write to device memory
+    @param      inputTensors    The list of tensors to perform writes on
+    @param      device          The device
+    @param      batchSize       The batch size
+    @param      synchronous     Whether to execute the copy to the device synchronously.  For performance, asynchronous
+                                execution is recommended.
+    @return     A Boolean value indicating whether the data is successfully associated with the tensor.
+ */
+- (BOOL)bindAndWriteData:(NSDictionary<NSString *, MLCTensorData *> *)inputsData
+               forInputs:(NSDictionary<NSString *, MLCTensor *> *)inputTensors
+                toDevice:(MLCDevice *)device
+               batchSize:(NSUInteger)batchSize
+             synchronous:(BOOL)synchronous;
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCGroupNormalizationLayer.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCGroupNormalizationLayer.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCGroupNormalizationLayer.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCGroupNormalizationLayer.h	2020-06-18 10:47:03.000000000 -0400
@@ -0,0 +1,77 @@
+//
+//  MLCGroupNormalizationLayer.h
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
+@class MLCTensorParameter;
+
+NS_ASSUME_NONNULL_BEGIN
+
+/*! @class      MLCGroupNormalizationLayer
+    @abstract   A group normalizaion layer.  For more information, refer to https://pytorch.org/docs/stable/nn.html#groupnorm
+ */
+MLCOMPUTE_CLASS_AVAILABLE_STARTING(macos(10.16), ios(14.0), tvos(14.0))
+@interface MLCGroupNormalizationLayer : MLCLayer
+
+/*! @property   featureChannelCount
+    @abstract   The number of feature channels
+ */
+@property (readonly, nonatomic) NSUInteger featureChannelCount;
+
+/*! @property   groupCount
+    @abstract   The number of groups to separate the channels into
+ */
+@property (readonly, nonatomic) NSUInteger groupCount;
+
+/*! @property   beta
+    @abstract   The beta tensor
+ */
+@property (readonly, nonatomic, nullable, retain) MLCTensor *beta;
+
+/*! @property   gamma
+    @abstract   The gamma tensor
+ */
+@property (readonly, nonatomic, nullable, retain) MLCTensor *gamma;
+
+/*! @property   betaParameter
+    @abstract   The beta tensor parameter used for optimizer update
+ */
+@property (readonly, nonatomic, nullable, retain) MLCTensorParameter *betaParameter;
+
+/*! @property   gammaParameter
+    @abstract   The gamma tensor parameter used for optimizer update
+ */
+@property (readonly, nonatomic, nullable, retain) MLCTensorParameter *gammaParameter;
+
+/*! @property   varianceEpsilon
+    @abstract   A value used for numerical stability
+ */
+@property (readonly, nonatomic) float varianceEpsilon;
+
+/*! @abstract Create a group normalization layer
+    @param featureChannelCount  The number of feature channels
+    @param beta  Training parameter
+    @param gamma  Training parameter
+    @param groupCount  The number of groups to divide the feature channels into
+    @param varianceEpsilon  A small numerical value added to variance for stability
+    @return A new group normalization layer.
+ */
++ (instancetype _Nullable)layerWithFeatureChannelCount:(NSUInteger)featureChannelCount
+                                            groupCount:(NSUInteger)groupCount
+                                                  beta:(MLCTensor * _Nullable)beta
+                                                 gamma:(MLCTensor * _Nullable)gamma
+                                       varianceEpsilon:(float)varianceEpsilon;
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCInferenceGraph.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCInferenceGraph.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCInferenceGraph.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCInferenceGraph.h	2020-06-18 10:47:03.000000000 -0400
@@ -0,0 +1,190 @@
+//
+//  MLCInferenceGraph.h
+//  MLCompute
+//
+//  Copyright © 2019 Apple. All rights reserved.
+//
+
+#import <Foundation/Foundation.h>
+
+#import <MLCompute/MLCDefines.h>
+#import <MLCompute/MLCTypes.h>
+
+@class MLCTensor;
+@class MLCLayer;
+@class MLCDevice;
+@class MLCTensorData;
+
+NS_ASSUME_NONNULL_BEGIN
+
+/*! @class      MLCInferenceGraph
+    @discussion An inference graph created from one or more MLCGraph objects
+                plus additional layers added directly to the inference graph.
+ */
+MLCOMPUTE_CLASS_AVAILABLE_STARTING(macos(10.16), ios(14.0), tvos(14.0))
+@interface MLCInferenceGraph : MLCGraph
+
+/*! @property   The device memory size used by the inference graph
+    @abstract   Returns the total size in bytes of device memory used by all intermediate tensors in the inference graph
+    @return     A NSUInteger value
+ */
+@property (readonly, nonatomic) NSUInteger   deviceMemorySize;
+
+
++ (instancetype)new NS_UNAVAILABLE;
+- (instancetype)init NS_UNAVAILABLE;
+
+/*! @abstract   Create an inference graph
+    @param      graphObjects    The layers from these graph objects will be added to the training graph
+    @return     A new inference graph object
+ */
++ (instancetype)graphWithGraphObjects:(NSArray<MLCGraph *> *)graphObjects;
+
+/*! @abstract   Add the list of inputs to the inference graph
+    @param      inputs           The inputs
+    @return     A boolean indicating success or failure
+ */
+- (BOOL)addInputs:(NSDictionary<NSString *, MLCTensor *> *)inputs;
+
+/*! @abstract   Add the list of inputs to the inference graph
+    @discussion Each input, loss label or label weights tensor is identified by a NSString.
+                When the inference graph is executed, this NSString is used to identify which data object
+                should be as input data for each tensor whose device memory needs to be updated
+                before the graph is executed.
+    @param      inputs                        The inputs
+    @param      lossLabels               The loss label inputs
+    @param      lossLabelWeights  The loss label weights
+    @return     A boolean indicating success or failure
+ */
+- (BOOL)addInputs:(NSDictionary<NSString *, MLCTensor *> *)inputs
+       lossLabels:(NSDictionary<NSString *, MLCTensor *> * _Nullable)lossLabels
+ lossLabelWeights:(NSDictionary<NSString *, MLCTensor *> * _Nullable)lossLabelWeights;
+
+/*! @abstract   Add the list of outputs to the inference graph
+    @param      outputs           The outputs
+    @return     A boolean indicating success or failure
+ */
+- (BOOL)addOutputs:(NSDictionary<NSString *, MLCTensor *> *)outputs;
+
+/*! @abstract   Compile the training graph for a device.
+    @param      options     The compiler options to use when compiling the training graph
+    @param      device       The MLCDevice object
+    @return     A boolean indicating success or failure
+ */
+- (BOOL)compileWithOptions:(MLCGraphCompilationOptions)options
+                    device:(MLCDevice *)device;
+
+/*! @abstract   Link mutiple inference graphs
+    @discussion This is used to link subsequent inference graphs with first inference sub-graph.
+                This method should be used when we have tensors shared by one or more layers in multiple sub-graphs
+    @param      graphs     The list of inference graphs to link
+    @return     A boolean indicating success or failure
+ */
+- (BOOL)linkWithGraphs:(NSArray<MLCInferenceGraph *> * _Nullable)graphs
+    NS_SWIFT_NAME(link(with:));
+
+/*! @abstract   Get the source tensors for a layer in the inference graph
+    @param      layer   A layer in the inference graph
+    @return     A list of tensors
+ */
+- (NSArray<MLCTensor *> *)sourceTensorsForLayer:(MLCLayer *)layer;
+
+/*! @abstract   Get the result tensors for a layer in the inference graph
+    @param      layer   A layer in the inference graph
+    @return     A list of tensors
+*/
+- (NSArray<MLCTensor *> *)resultTensorsForLayer:(MLCLayer *)layer;
+
+/*! @abstract   Execute the inference graph with given input data
+    @discussion Execute the inference graph given input data.
+                For variable length sequences for LSTMs/RNNs use the key "sortedSequenceLengths" and pass in MLCTensorData of the
+                sortedSequenceLengths to be used for input tensor. (See tensorWithSequenceLengths:sortedSequences:featureChannelCount:batchSize:randomInitializerType
+                for discussion onsortedSequenceLengths). [MLCStrings sortedSequenceLengths] can be used for the key.
+                If MLCExecutionOptionsSynchronous is specified in 'options', this method returns after the graph has been executed.
+                Otherwise, this method returns after the graph has been queued for execution.  The completion handler  is called after the graph has finished execution.
+    @param      inputsData                       The data objects to use for inputs
+    @param      batchSize                         The batch size to use
+    @param      options                             The execution options
+    @param      completionHandler       The completion handler
+    @return     A boolean indicating success or failure
+*/
+- (BOOL)executeWithInputsData:(NSDictionary<NSString *, MLCTensorData *> *)inputsData
+                    batchSize:(NSUInteger)batchSize
+                      options:(MLCExecutionOptions)options
+            completionHandler:(MLCGraphCompletionHandler _Nullable)completionHandler
+    NS_SWIFT_NAME(execute(inputsData:batchSize:options:completionHandler:));
+
+/*! @abstract   Execute the inference graph with given input data
+    @discussion Execute the inference graph given input data.
+                For variable length sequences for LSTMs/RNNs use the key "sortedSequenceLengths" and pass in MLCTensorData of the
+                sortedSequenceLengths to be used for input tensor. (See tensorWithSequenceLengths:sortedSequences:featureChannelCount:batchSize:randomInitializerType
+                for discussion onsortedSequenceLengths). [MLCStrings sortedSequenceLengths] can be used for the key.
+                If MLCExecutionOptionsSynchronous is specified in 'options', this method returns after the graph has been executed.
+                Otherwise, this method returns after the graph has been queued for execution.  The completion handler  is called after the graph has finished execution.
+    @param      inputsData                       The data objects to use for inputs
+    @param      outputsData                     The data objects to use for outputs
+    @param      batchSize                         The batch size to use
+    @param      options                             The execution options
+    @param      completionHandler       The completeion handler
+    @return     A boolean indicating success or failure
+*/
+- (BOOL)executeWithInputsData:(NSDictionary<NSString *, MLCTensorData *> *)inputsData
+                  outputsData:(NSDictionary<NSString *, MLCTensorData *> * _Nullable)outputsData
+                    batchSize:(NSUInteger)batchSize
+                      options:(MLCExecutionOptions)options
+            completionHandler:(MLCGraphCompletionHandler _Nullable)completionHandler
+    NS_SWIFT_NAME(execute(inputsData:outputsData:batchSize:options:completionHandler:));
+
+
+/*! @abstract   Execute the inference graph with given input data
+    @discussion Execute the inference graph given input data.
+                For variable length sequences for LSTMs/RNNs use the key "sortedSequenceLengths" and pass in MLCTensorData of the
+                sortedSequenceLengths to be used for input tensor. (See tensorWithSequenceLengths:sortedSequences:featureChannelCount:batchSize:randomInitializerType
+                for discussion onsortedSequenceLengths). [MLCStrings sortedSequenceLengths] can be used for the key.
+                If MLCExecutionOptionsSynchronous is specified in 'options', this method returns after the graph has been executed.
+                Otherwise, this method returns after the graph has been queued for execution.  The completion handler  is called after the graph has finished execution.
+    @param      inputsData                       The data objects to use for inputs
+    @param      lossLabelsData              The data objects to use for loss labels
+    @param      lossLabelWeightsData The data objects to use for loss label weights
+    @param      batchSize                         The batch size to use
+    @param      options                             The execution options
+    @param      completionHandler       The completeion handler
+    @return     A boolean indicating success or failure
+*/
+- (BOOL)executeWithInputsData:(NSDictionary<NSString *, MLCTensorData *> *)inputsData
+               lossLabelsData:(NSDictionary<NSString *, MLCTensorData *> * _Nullable)lossLabelsData
+         lossLabelWeightsData:(NSDictionary<NSString *, MLCTensorData *> * _Nullable)lossLabelWeightsData
+                    batchSize:(NSUInteger)batchSize
+                      options:(MLCExecutionOptions)options
+            completionHandler:(MLCGraphCompletionHandler _Nullable)completionHandler
+    NS_SWIFT_NAME(execute(inputsData:lossLabelsData:lossLabelWeightsData:batchSize:options:completionHandler:));
+
+
+/*! @abstract   Execute the inference graph with given input data
+    @discussion Execute the inference graph given input data.
+                For variable length sequences for LSTMs/RNNs use the key "sortedSequenceLengths" and pass in MLCTensorData of the
+                sortedSequenceLengths to be used for input tensor. (See tensorWithSequenceLengths:sortedSequences:featureChannelCount:batchSize:randomInitializerType
+                for discussion onsortedSequenceLengths). [MLCStrings sortedSequenceLengths] can be used for the key.
+                If MLCExecutionOptionsSynchronous is specified in 'options', this method returns after the graph has been executed.
+                Otherwise, this method returns after the graph has been queued for execution.  The completion handler  is called after the graph has finished execution.
+    @param      inputsData                       The data objects to use for inputs
+    @param      lossLabelsData              The data objects to use for loss labels
+    @param      lossLabelWeightsData The data objects to use for loss label weights
+    @param      outputsData                     The data objects to use for outputs
+    @param      batchSize                         The batch size to use
+    @param      options                             The execution options
+    @param      completionHandler       The completeion handler
+    @return     A boolean indicating success or failure
+*/
+- (BOOL)executeWithInputsData:(NSDictionary<NSString *, MLCTensorData *> *)inputsData
+               lossLabelsData:(NSDictionary<NSString *, MLCTensorData *> * _Nullable)lossLabelsData
+         lossLabelWeightsData:(NSDictionary<NSString *, MLCTensorData *> * _Nullable)lossLabelWeightsData
+                  outputsData:(NSDictionary<NSString *, MLCTensorData *> * _Nullable)outputsData
+                    batchSize:(NSUInteger)batchSize
+                      options:(MLCExecutionOptions)options
+            completionHandler:(MLCGraphCompletionHandler _Nullable)completionHandler
+    NS_SWIFT_NAME(execute(inputsData:lossLabelsData:lossLabelWeightsData:outputsData:batchSize:options:completionHandler:));
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCInstanceNormalizationLayer.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCInstanceNormalizationLayer.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCInstanceNormalizationLayer.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCInstanceNormalizationLayer.h	2020-06-18 10:47:03.000000000 -0400
@@ -0,0 +1,89 @@
+//
+//  MLCInstanceNormalizationLayer.h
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
+@class MLCTensorParameter;
+@class MLCActivationLayer;
+
+NS_ASSUME_NONNULL_BEGIN
+
+/*! @class      MLCInstanceNormalizationLayer
+    @abstract   An instance normalization layer.  For more information refer to https://pytorch.org/docs/stable/nn.html#instancenorm2d
+ */
+MLCOMPUTE_CLASS_AVAILABLE_STARTING(macos(10.16), ios(14.0), tvos(14.0))
+@interface MLCInstanceNormalizationLayer : MLCLayer
+
+/*! @property   featureChannelCount
+    @abstract   The number of feature channels
+ */
+@property (readonly, nonatomic) NSUInteger featureChannelCount;
+
+/*! @property   beta
+    @abstract   The beta tensor
+ */
+@property (readonly, nonatomic, nullable, retain) MLCTensor *beta;
+
+/*! @property   gamma
+    @abstract   The gamma tensor
+ */
+@property (readonly, nonatomic, nullable, retain) MLCTensor *gamma;
+
+/*! @property   betaParameter
+    @abstract   The beta tensor parameter used for optimizer update
+ */
+@property (readonly, nonatomic, nullable, retain) MLCTensorParameter *betaParameter;
+
+/*! @property   gammaParameter
+    @abstract   The gamma tensor parameter used for optimizer update
+ */
+@property (readonly, nonatomic, nullable, retain) MLCTensorParameter *gammaParameter;
+
+/*! @property   varianceEpsilon
+    @abstract   A value used for numerical stability
+ */
+@property (readonly, nonatomic) float varianceEpsilon;
+
+/*! @property   momentum
+    @abstract   The value used for the running mean and variance computation
+    @discussion The default is 0.99f.
+ */
+@property (readonly, nonatomic) float momentum;
+
+/*! @abstract   Create an instance normalization layer
+    @param      beta                              The beta tensor
+    @param      gamma                            The gamma tensor
+    @param      varianceEpsilon    The  epslion value
+    @return     A new instance normalization layer.
+ */
++ (instancetype _Nullable)layerWithFeatureChannelCount:(NSUInteger)featureChannelCount
+                                                  beta:(MLCTensor * _Nullable)beta
+                                                 gamma:(MLCTensor * _Nullable)gamma
+                                       varianceEpsilon:(float)varianceEpsilon;
+
+/*! @abstract   Create an instance normalization layer
+    @param      beta                              The beta tensor
+    @param      gamma                            The gamma tensor
+    @param      varianceEpsilon    The  epslion value
+    @param      momentum                     The  momentum value for the running mean and variance computation
+    @return     A new instance normalization layer.
+ */
++ (instancetype _Nullable)layerWithFeatureChannelCount:(NSUInteger)featureChannelCount
+                                                  beta:(MLCTensor * _Nullable)beta
+                                                 gamma:(MLCTensor * _Nullable)gamma
+                                       varianceEpsilon:(float)varianceEpsilon
+                                              momentum:(float)momentum;
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCLSTMDescriptor.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCLSTMDescriptor.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCLSTMDescriptor.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCLSTMDescriptor.h	2020-06-18 10:47:03.000000000 -0400
@@ -0,0 +1,125 @@
+//
+//  MLCLSTMDescriptor.h
+//  MLCompute
+//
+//  Copyright © 2019 Apple. All rights reserved.
+//
+
+#import <Foundation/Foundation.h>
+
+#import <MLCompute/MLCDefines.h>
+#import <MLCompute/MLCTypes.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+/*! @class      MLCLSTMDescriptor
+    @discussion The MLCLSTMDescriptor specifies a LSTM descriptor
+ */
+MLCOMPUTE_CLASS_AVAILABLE_STARTING(macos(10.16), ios(14.0), tvos(14.0))
+@interface MLCLSTMDescriptor : NSObject <NSCopying>
+
++ (instancetype)new NS_UNAVAILABLE;
+- (instancetype)init NS_UNAVAILABLE;
+
+/*! @property   inputSize
+    @abstract   The number of expected feature channels in the input
+ */
+@property (readonly, nonatomic) NSUInteger inputSize;
+
+/*! @property   hiddenSize
+    @abstract   The number of feature channels in the hidden state
+ */
+@property (readonly, nonatomic) NSUInteger hiddenSize;
+
+/*! @property   layerCount
+    @abstract   The number of recurrent layers.  Default is 1.
+ */
+@property (readonly, nonatomic) NSUInteger layerCount;
+
+/*! @property   usesBiases
+    @abstract   If NO, the layer does not use bias terms.  Default is YES.
+ */
+@property (readonly, nonatomic) BOOL usesBiases;
+
+/*! @property   batchFirst
+    @abstract   if YES, the input and output will be in shape [batch, feature, 1, time steps], else it will be in shape [time steps, batch, feature].
+                Note that [time steps, batch, feature] will be the more efficient implementation. Default is YES.
+ */
+@property (readonly, nonatomic) BOOL batchFirst;
+
+/*! @property   isBidirectional
+    @abstract   If YES, becomes a bidirectional LSTM.  Default is NO.
+ */
+@property (readonly, nonatomic) BOOL isBidirectional;
+
+/*! @property   returnsSequences
+    @abstract   if YES return output for all sequences else return output only for the last sequences. Default: YES
+ */
+@property (readonly, nonatomic) BOOL returnsSequences;
+
+/*! @property   dropout
+    @abstract   If non-zero, intrdouces a dropout layer on the outputs of each LSTM layer
+                except the last layer, with dropout probablity equal to dropout.  Default is 0.0.
+ */
+@property (readonly, nonatomic) float dropout;
+
+/*! @abstract   Creates a LSTM descriptor with batchFirst = YES
+    @param      inputSize The number of expected features in the input
+    @param      hiddenSize The number of features in the hidden state
+    @param      layerCount Number of recurrent layers
+    @return     A valid MLCLSTMDescriptor object or nil, if failure.
+ */
++ (instancetype)descriptorWithInputSize:(NSUInteger)inputSize
+                             hiddenSize:(NSUInteger)hiddenSize
+                             layerCount:(NSUInteger)layerCount;
+
+/*! @abstract   Creates a LSTM descriptor descriptor with batchFirst = YES
+ @param      inputSize The number of expected features in the input
+ @param      hiddenSize The number of features in the hidden state
+ @param      layerCount Number of recurrent layers
+ @param      usesBiases  If NO, the layer does not use bias weights.  Default: YES
+ @param      isBidirectional  If YES, becomes a bi-directional LSTM.  Default: NO
+ @param      dropout  If non-zero, introduces a dropout layer on the outputs of each LSTM layer except the last layer
+ with dropout probability equal to dropout.
+ @return     A valid MLCLSTMDescriptor object or nil, if failure.
+ */
++ (instancetype)descriptorWithInputSize:(NSUInteger)inputSize
+                             hiddenSize:(NSUInteger)hiddenSize
+                             layerCount:(NSUInteger)layerCount
+                             usesBiases:(BOOL)usesBiases
+                        isBidirectional:(BOOL)isBidirectional
+                                dropout:(float)dropout;
+
++ (instancetype)descriptorWithInputSize:(NSUInteger)inputSize
+                             hiddenSize:(NSUInteger)hiddenSize
+                             layerCount:(NSUInteger)layerCount
+                             usesBiases:(BOOL)usesBiases
+                             batchFirst:(BOOL)batchFirst
+                        isBidirectional:(BOOL)isBidirectional
+                                dropout:(float)dropout;
+
+/*! @abstract   Creates a LSTM descriptor.
+ @param      inputSize The number of expected features in the input
+ @param      hiddenSize The number of features in the hidden state
+ @param      layerCount Number of recurrent layers
+ @param      usesBiases  If NO, the layer does not use bias weights.  Default: YES
+ @param      batchFirst if YES, the input and output will be in shape [batch, feature, 1, time steps], else it will be in shape [time steps, batch, feature].
+ Note that [time steps, batch, feature] will be the more efficient implementation. Default is YES.
+ @param      isBidirectional  If YES, becomes a bi-directional LSTM.  Default: NO
+ @param      returnsSequences if YES return output for all sequences else return output only for the last sequences. Default: YES
+ @param      dropout  If non-zero, introduces a dropout layer on the outputs of each LSTM layer except the last layer
+ with dropout probability equal to dropout.
+ @return     A valid MLCLSTMDescriptor object or nil, if failure.
+ */
++ (instancetype)descriptorWithInputSize:(NSUInteger)inputSize
+                             hiddenSize:(NSUInteger)hiddenSize
+                             layerCount:(NSUInteger)layerCount
+                             usesBiases:(BOOL)usesBiases
+                             batchFirst:(BOOL)batchFirst
+                        isBidirectional:(BOOL)isBidirectional
+                       returnsSequences:(BOOL)returnsSequences
+                                dropout:(float)dropout;
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCLSTMLayer.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCLSTMLayer.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCLSTMLayer.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCLSTMLayer.h	2020-06-09 03:09:53.000000000 -0400
@@ -0,0 +1,141 @@
+//
+//  MLCLSTMLayer.h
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
+#import <MLCompute/MLCActivationDescriptor.h>
+#import <MLCompute/MLCLSTMDescriptor.h>
+
+@class MLCDevice;
+@class MLCTensor;
+@class MLCTensorParameter;
+
+NS_ASSUME_NONNULL_BEGIN
+
+/*! @class      MLCLSTMLayer
+    @discussion A LSTM layer
+ */
+MLCOMPUTE_CLASS_AVAILABLE_STARTING(macos(10.16), ios(14.0), tvos(14.0))
+@interface MLCLSTMLayer : MLCLayer
+
+/*! @property   descriptor
+    @abstract   The LSTM descriptor
+ */
+@property (readonly, nonatomic, copy) MLCLSTMDescriptor *descriptor;
+
+/*! @property   gateActivations
+    @abstract   The array of gate activations for input, hidden, cell and output gates
+    @discussion The default gate activations are: sigmoid, sigmoid, tanh, sigmoid
+ */
+@property (readonly, nonatomic, copy) NSArray<MLCActivationDescriptor *> *gateActivations;
+
+/*! @property   outputResultActivation
+    @abstract   The output activation descriptor
+ */
+@property (readonly, nonatomic, copy) MLCActivationDescriptor *outputResultActivation;
+
+/*! @property   inputWeights
+    @abstract   The array of tensors describing the input weights for the input, hidden, cell and output gates
+ */
+@property (readonly, nonatomic, retain) NSArray<MLCTensor *> *inputWeights;
+
+/*! @property   hiddenWeights
+    @abstract   The array of tensors describing the hidden weights for the input, hidden, cell and output gates
+ */
+@property (readonly, nonatomic, retain) NSArray<MLCTensor *> *hiddenWeights;
+
+/*! @property   peepholeWeights
+    @abstract   The array of tensors describing the peephole weights for the input, hidden, cell and output gates
+ */
+@property (readonly, nonatomic, nullable, retain) NSArray<MLCTensor *> *peepholeWeights;
+
+/*! @property   biases
+    @abstract   The array of tensors describing the bias terms for the input, hidden, cell and output gates
+ */
+@property (readonly, nonatomic, nullable, retain) NSArray<MLCTensor *> *biases;
+
+/*! @property   inputWeightsParameters
+    @abstract   The input weights tensor parameters used for optimizer update
+ */
+@property (readonly, nonatomic, retain) NSArray<MLCTensorParameter *> *inputWeightsParameters;
+
+/*! @property   hiddenWeightsParameters
+    @abstract   The hidden weights tensor parameters used for optimizer update
+ */
+@property (readonly, nonatomic, retain) NSArray<MLCTensorParameter *> *hiddenWeightsParameters;
+
+/*! @property   peepholeWeightsParameters
+    @abstract   The peephole weights tensor parameters used for optimizer update
+ */
+@property (readonly, nonatomic, nullable, retain) NSArray<MLCTensorParameter *> *peepholeWeightsParameters;
+
+/*! @property   biasesParameters
+    @abstract   The bias tensor parameter used for optimizer update
+ */
+@property (readonly, nonatomic, nullable, retain) NSArray<MLCTensorParameter *> *biasesParameters;
+
+
+/*! @abstract   Create a LSTM layer
+    @param      descriptor               The LSTM descriptor
+    @param      inputWeights           An array of (layerCount * 4) tensors describing the input weights for the
+                                 input, hidden, cell and output gates for layer0, layer1.. layer(n-1) for layerCount=n.
+    @param      hiddenWeights         An array of (layerCount * 4) tensors describing the hidden weights for the
+                                 input, hidden, cell and output gates for layer0, layer1.. layer(n-1) for layerCount=n.
+    @return     A new LSTM layer.
+ */
++ (instancetype _Nullable)layerWithDescriptor:(MLCLSTMDescriptor *)descriptor
+                                 inputWeights:(NSArray<MLCTensor *> *)inputWeights
+                                hiddenWeights:(NSArray<MLCTensor *> *)hiddenWeights
+                                       biases:(NSArray<MLCTensor *> * _Nullable)biases;
+
+/*! @abstract   Create a LSTM layer
+    @param      descriptor               The LSTM descriptor
+    @param      inputWeights           An array of (layerCount * 4) tensors describing the input weights for the
+                                 input, hidden, cell and output gates for layer0, layer1.. layer(n-1) for layerCount=n.
+    @param      hiddenWeights         An array of (layerCount * 4) tensors describing the hidden weights for the
+                                 input, hidden, cell and output gates for layer0, layer1.. layer(n-1) for layerCount=n.
+    @param      peepholeWeights     An array of (layerCount * 4) tensors describing the peephole weights for the
+                                 input, hidden, cell and output gates for layer0, layer1.. layer(n-1) for layerCount=n.
+    @return     A new LSTM layer.
+ */
++ (instancetype _Nullable)layerWithDescriptor:(MLCLSTMDescriptor *)descriptor
+                                 inputWeights:(NSArray<MLCTensor *> *)inputWeights
+                                hiddenWeights:(NSArray<MLCTensor *> *)hiddenWeights
+                              peepholeWeights:(NSArray<MLCTensor *> * _Nullable)peepholeWeights
+                                       biases:(NSArray<MLCTensor *> * _Nullable)biases;
+
+/*! @abstract   Create a LSTM layer
+    @param      descriptor                            The LSTM descriptor
+    @param      inputWeights                        An array of (layerCount * 4) tensors describing the input weights for the
+                                       input, hidden, cell and output gates for layer0, layer1.. layer(n-1) for layerCount=n.
+                                       For bidirectional LSTM, the forward time weights for all stacked layers will come first followed by backward time weights
+    @param      hiddenWeights                      An array of (layerCount * 4) tensors describing the hidden weights for the
+                                       input, hidden, cell and output gates for layer0, layer1.. layer(n-1) for layerCount=n.
+                                       For bidirectional LSTM, the forward time weights for all stacked layers will come first followed by backward time weights
+    @param      peepholeWeights                 An array of (layerCount * 4) tensors describing the peephole weights for the
+                                       input, hidden, cell and output gates for layer0, layer1.. layer(n-1) for layerCount=n.
+    @param      biases                               An array of (layerCount * 4) tensors describing the input weights for the
+                                       input, hidden, cell and output gates for layer0, layer1.. layer(n-1) for layerCount=n.
+                                       For bidirectional LSTM, the forward time bias terms for all stacked layers will come first followed by backward time bias terms
+    @param      gateActivations                  An array of 4 neuron descriptors for the input, hidden, cell and output gate activations.
+    @param      outputResultActivation  The neuron descriptor used for the activation function applied to output result.  Default is tanh.
+    @return     A new  LSTM layer.
+ */
++ (instancetype _Nullable)layerWithDescriptor:(MLCLSTMDescriptor *)descriptor
+                                 inputWeights:(NSArray<MLCTensor *> *)inputWeights
+                                hiddenWeights:(NSArray<MLCTensor *> *)hiddenWeights
+                              peepholeWeights:(NSArray<MLCTensor *> * _Nullable)peepholeWeights
+                                       biases:(NSArray<MLCTensor *> * _Nullable)biases
+                              gateActivations:(NSArray<MLCActivationDescriptor *> *)gateActivations
+                       outputResultActivation:(MLCActivationDescriptor *)outputResultActivation;
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCLayer.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCLayer.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCLayer.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCLayer.h	2020-06-18 10:47:03.000000000 -0400
@@ -0,0 +1,52 @@
+//
+//  MLCLayer.h
+//  MLCompute
+//
+//  Copyright © 2019 Apple. All rights reserved.
+//
+
+#import <Foundation/Foundation.h>
+#import <MLCompute/MLCDefines.h>
+#import <MLCompute/MLCTypes.h>
+
+@class MLCDevice;
+@class MLCTensor;
+
+NS_ASSUME_NONNULL_BEGIN
+
+/*! @class      MLCLayer
+    @abstract   The base class for all MLCompute layers
+    @discussion There are as many MLCLayer subclasses as there are MLCompute neural network layer objects. Make one of those.
+                This class defines an polymorphic interface for them.
+ */
+MLCOMPUTE_CLASS_AVAILABLE_STARTING(macos(10.16), ios(14.0), tvos(14.0))
+@interface MLCLayer : NSObject
+
+/*! @property   layerID
+    @abstract   The layer ID
+    @discussion A unique number to identify each layer.  Assigned when the layer is created.
+ */
+@property (readonly, nonatomic) NSUInteger layerID;
+
+/*! @property   label
+    @abstract   A string to help identify this object.
+ */
+@property (readwrite, nonatomic, copy) NSString *label;
+
+/*! @property   isDebuggingEnabled
+    @abstract   A flag to identify if we want to debug this layer when executing a graph that includes this layer
+    @discussion If this is set, we will make sure that the result tensor and gradient tensors are available for reading on CPU
+                The default is NO.  If isDebuggingEnabled is set to YES,  make sure to set options to enable debugging when
+                compiling the graph.  Otherwise this property may be ignored.
+ */
+@property (readwrite, nonatomic) BOOL isDebuggingEnabled;
+
+/* This is a virtual base class. Make MLCLayer subclass objects instead. */
++ (instancetype)new NS_UNAVAILABLE;
+- (instancetype)init NS_UNAVAILABLE;
+
+@end
+
+NS_ASSUME_NONNULL_END
+
+
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCLayerNormalizationLayer.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCLayerNormalizationLayer.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCLayerNormalizationLayer.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCLayerNormalizationLayer.h	2020-06-18 10:47:03.000000000 -0400
@@ -0,0 +1,71 @@
+//
+//  MLCLayerNormalizationLayer.h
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
+@class MLCTensorParameter;
+
+NS_ASSUME_NONNULL_BEGIN
+
+/*! @class      MLCLayerNormalizationLayer
+    @abstract   The layer normalizaion layer.  For more information, refer to https://pytorch.org/docs/stable/nn.html#layernorm.
+ */
+MLCOMPUTE_CLASS_AVAILABLE_STARTING(macos(10.16), ios(14.0), tvos(14.0))
+@interface MLCLayerNormalizationLayer : MLCLayer
+
+/*! @property   normalizedShape
+    @abstract   The shape of the axes over which normalization occurs, (W), (H,W) or (C,H,W) 
+ */
+@property (readonly, nonatomic, copy) NSArray<NSNumber *> *normalizedShape NS_REFINED_FOR_SWIFT;
+
+/*! @property   beta
+    @abstract   The beta tensor
+ */
+@property (readonly, nonatomic, nullable, retain) MLCTensor *beta;
+
+/*! @property   gamma
+    @abstract   The gamma tensor
+ */
+@property (readonly, nonatomic, nullable, retain) MLCTensor *gamma;
+
+/*! @property   betaParameter
+    @abstract   The beta tensor parameter used for optimizer update
+ */
+@property (readonly, nonatomic, nullable, retain) MLCTensorParameter *betaParameter;
+
+/*! @property   gammaParameter
+    @abstract   The gamma tensor parameter used for optimizer update
+ */
+@property (readonly, nonatomic, nullable, retain) MLCTensorParameter *gammaParameter;
+
+/*! @property   varianceEpsilon
+    @abstract   A value used for numerical stability
+ */
+@property (readonly, nonatomic) float varianceEpsilon;
+
+/*! @abstract Create a layer normalization layer
+    @param normalizedShape The shape of the axes over which normalization occurs, currently (C,H,W) only
+    @param beta Training parameter
+    @param gamma Training parameter
+    @param varianceEpsilon  A small numerical value added to variance for stability
+    @return A new layer normalization layer.
+ */
++ (instancetype _Nullable)layerWithNormalizedShape:(NSArray<NSNumber *> *)normalizedShape
+                                              beta:(MLCTensor * _Nullable)beta
+                                             gamma:(MLCTensor * _Nullable)gamma
+                                   varianceEpsilon:(float)varianceEpsilon
+    NS_REFINED_FOR_SWIFT;
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCLossDescriptor.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCLossDescriptor.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCLossDescriptor.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCLossDescriptor.h	2020-06-09 03:09:57.000000000 -0400
@@ -0,0 +1,116 @@
+//
+//  MLCLossDescriptor.h
+//  MLCompute
+//
+//  Copyright © 2019 Apple. All rights reserved.
+//
+
+#import <Foundation/Foundation.h>
+
+#import <MLCompute/MLCDefines.h>
+#import <MLCompute/MLCTypes.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+/*! @class      MLCLossDescriptor
+    @discussion The MLCLossDescriptor specifies a loss filter descriptor.
+ */
+MLCOMPUTE_CLASS_AVAILABLE_STARTING(macos(10.16), ios(14.0), tvos(14.0))
+@interface MLCLossDescriptor : NSObject <NSCopying>
+
+/*! @property   lossType
+    @abstract   Specifies the loss function.
+ */
+@property (readonly, nonatomic) MLCLossType lossType;
+
+/*! @property   reductionType
+    @abstract   The reduction operation performed by the loss function.
+ */
+@property (readonly, nonatomic) MLCReductionType reductionType;
+
+/*! @property   weight
+    @abstract   The scale factor to apply to each element of a result.  The default value is 1.0.
+ */
+@property (readonly, nonatomic) float weight;
+
+/*! @property    labelSmoothing
+    @abstract    The label smoothing parameter. The default value is 0.0.
+    @discussion  This parameter is valid only for the loss functions of the following type(s):
+                     MLCLossTypeSoftmaxCrossEntropy and MLCLossTypeSigmoidCrossEntropy.
+ */
+@property (readonly, nonatomic) float labelSmoothing;
+
+/*! @property    numberOfClasses
+    @abstract    The number of classes parameter. The default value is 1.
+    @discussion  This parameter is valid only for the loss function MLCLossTypeSoftmaxCrossEntropy.
+ */
+@property (readonly, nonatomic) NSUInteger classCount;
+
+/*! @property    epsilon
+    @abstract    The epsilon parameter. The default value is 1e-7.
+    @discussion  This parameter is valid only for the loss function MLCLossTypeLog.
+ */
+@property (readonly, nonatomic) float epsilon;
+
+/*! @property    delta
+    @abstract    The delta parameter. The default value is 1.0f.
+    @discussion  This parameter is valid only for the loss function MLCLossTypeHuber.
+ */
+@property (readonly, nonatomic) float delta;
+
++ (instancetype)new NS_UNAVAILABLE;
+- (instancetype)init NS_UNAVAILABLE;
+
+/*! @abstract   Create a loss descriptor object
+    @param      lossType        The loss function.
+    @param      reductionType   The reduction operation
+    @return     A new MLCLossDescriptor object
+ */
++ (instancetype)descriptorWithType:(MLCLossType)lossType
+                     reductionType:(MLCReductionType)reductionType;
+
+/*! @abstract   Create a loss descriptor object
+    @param      lossType        The loss function.
+    @param      reductionType   The reduction operation
+    @param      weight          The scale factor to apply to each element of a result.
+    @return     A new MLCLossDescriptor object
+ */
++ (instancetype)descriptorWithType:(MLCLossType)lossType
+                     reductionType:(MLCReductionType)reductionType
+                            weight:(float)weight;
+
+/*! @abstract   Create a loss descriptor object
+    @param      lossType           The loss function.
+    @param      reductionType         The reduction operation
+    @param      weight             The scale factor to apply to each element of a result.
+    @param      labelSmoothing     The label smoothing parameter.
+    @param      classCount         The number of classes parameter.
+    @return     A new MLCLossDescriptor object
+ */
++ (instancetype)descriptorWithType:(MLCLossType)lossType
+                     reductionType:(MLCReductionType)reductionType
+                            weight:(float)weight
+                    labelSmoothing:(float)labelSmoothing
+                        classCount:(NSUInteger)classCount;
+
+/*! @abstract   Create a loss descriptor object
+ @param      lossType            The loss function.
+ @param      reductionType          The reduction operation
+ @param      weight              The scale factor to apply to each element of a result.
+ @param      labelSmoothing      The label smoothing parameter.
+ @param      classCount          The number of classes parameter.
+ @param      epsilon             The epsilon used by LogLoss
+ @param      delta               The delta parameter used by Huber loss
+ @return     A new MLCLossDescriptor object
+ */
++ (instancetype)descriptorWithType:(MLCLossType)lossType
+                     reductionType:(MLCReductionType)reductionType
+                            weight:(float)weight
+                    labelSmoothing:(float)labelSmoothing
+                        classCount:(NSUInteger)classCount
+                           epsilon:(float)epsilon
+                             delta:(float)delta;
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCLossLayer.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCLossLayer.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCLossLayer.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCLossLayer.h	2020-06-18 10:47:03.000000000 -0400
@@ -0,0 +1,252 @@
+//
+//  MLCLossLayer.h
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
+#import <MLCompute/MLCLossDescriptor.h>
+
+@class MLCDevice;
+@class MLCTensor;
+@protocol MLCCustomLossFunction;
+
+NS_ASSUME_NONNULL_BEGIN
+
+/*! @class      MLCLossLayer
+    @abstract   A loss layer
+ */
+MLCOMPUTE_CLASS_AVAILABLE_STARTING(macos(10.16), ios(14.0), tvos(14.0))
+@interface MLCLossLayer : MLCLayer
+
+/*! @property   descriptor
+    @abstract   The loss descriptor
+ */
+@property (readonly, nonatomic, copy) MLCLossDescriptor *descriptor;
+
+/*! @property   weights
+    @abstract   The loss label weights tensor
+ */
+@property (readonly, nonatomic, nullable, retain) MLCTensor *weights;
+
+/*! @abstract   Create a loss layer
+    @param      lossDescriptor          The loss descriptor
+    @return     A new loss layer.
+ */
++ (instancetype)layerWithDescriptor:(MLCLossDescriptor *)lossDescriptor;
+
+/*! @abstract   Create a MLComputeLoss layer
+    @param      lossDescriptor          The loss descriptor
+    @param      weights                          The loss label weights tensor
+    @return     A new loss layer.
+ */
++ (instancetype)layerWithDescriptor:(MLCLossDescriptor *)lossDescriptor
+                            weights:(MLCTensor *)weights;
+
+#pragma mark - Convenience Methods
+
+/*! @abstract   Create a loss layer
+    @param      reductionType      The reduction type to use
+    @param      labelSmoothing     Label smoothing value
+    @param      classCount             Number of classes
+    @param      weight                      A scalar floating point value
+    @return     A new softmax cross entropy loss layer.
+ */
++ (instancetype)softmaxCrossEntropyLossWithReductionType:(MLCReductionType)reductionType
+                                          labelSmoothing:(float)labelSmoothing
+                                              classCount:(NSUInteger)classCount
+                                                  weight:(float)weight
+    NS_SWIFT_NAME(softmaxCrossEntropy(reductionType:labelSmoothing:classCount:weight:));
+
+
+/*! @abstract   Create a loss layer
+    @param      reductionType         The reduction type to use
+    @param      labelSmoothing        Label smoothing value
+    @param      classCount                 Number of classes
+    @param      weights                        The loss label weights tensor
+    @return     A new softmax cross entropy loss layer.
+ */
++ (instancetype)softmaxCrossEntropyLossWithReductionType:(MLCReductionType)reductionType
+                                          labelSmoothing:(float)labelSmoothing
+                                              classCount:(NSUInteger)classCount
+                                                 weights:(MLCTensor * _Nullable)weights
+    NS_SWIFT_NAME(softmaxCrossEntropy(reductionType:labelSmoothing:classCount:weights:));
+
+/*! @abstract   Create a loss layer
+    @param      reductionType      The reduction type to use
+    @param      labelSmoothing     Label smoothing value
+    @param      classCount              Number of classes
+    @param      weight                       A scalar floating point value
+    @return     A new categorical cross entropy loss layer.
+ */
++ (instancetype)categoricalCrossEntropyLossWithReductionType:(MLCReductionType)reductionType
+                                              labelSmoothing:(float)labelSmoothing
+                                                  classCount:(NSUInteger)classCount
+                                                      weight:(float)weight
+    NS_SWIFT_NAME(categoricalCrossEntropy(reductionType:labelSmoothing:classCount:weight:));
+
+
+/*! @abstract   Create a loss layer
+    @param      reductionType         The reduction type to use
+    @param      labelSmoothing        Label smoothing value
+    @param      classCount                 Number of classes
+    @param      weights                        The loss label weights tensor
+    @return     A new categorical cross entropy loss layer.
+ */
++ (instancetype)categoricalCrossEntropyLossWithReductionType:(MLCReductionType)reductionType
+                                              labelSmoothing:(float)labelSmoothing
+                                                  classCount:(NSUInteger)classCount
+                                                     weights:(MLCTensor * _Nullable)weights
+    NS_SWIFT_NAME(categoricalCrossEntropy(reductionType:labelSmoothing:classCount:weights:));
+
+
+/*! @abstract   Create a loss layer
+    @param      reductionType         The reduction type to use
+    @param      labelSmoothing       Label smoothing value
+    @param      weight                         A scalar floating-point value
+    @return     A new sigmoid cross entropy loss layer.
+ */
++ (instancetype)sigmoidCrossEntropyLossWithReductionType:(MLCReductionType)reductionType
+                                          labelSmoothing:(float)labelSmoothing
+                                                  weight:(float)weight
+    NS_SWIFT_NAME(sigmoidCrossEntropy(reductionType:labelSmoothing:weight:));
+
+/*! @abstract   Create a loss layer
+    @param      reductionType         The reduction type to use
+    @param      labelSmoothing       Label smoothing value
+    @param      weights                       The loss label weights tensor
+    @return     A new sigmoid cross entropy loss layer.
+ */
++ (instancetype)sigmoidCrossEntropyLossWithReductionType:(MLCReductionType)reductionType
+                                          labelSmoothing:(float)labelSmoothing
+                                                 weights:(MLCTensor * _Nullable)weights
+    NS_SWIFT_NAME(sigmoidCrossEntropy(reductionType:labelSmoothing:weights:));
+
+
+/*! @abstract   Create a loss layer
+    @param      reductionType         The reduction type to use
+    @param      epsilon                       The epsilon parameter
+    @param      weight                         A scalar floating-point value
+    @return     A new log loss layer.
+ */
++ (instancetype)logLossWithReductionType:(MLCReductionType)reductionType
+                                 epsilon:(float)epsilon
+                                  weight:(float)weight
+    // NOTE: `NS_SWIFT_NAME` cannot be used here since `log` would be macro-expanded.
+    __attribute__((swift_name("log(reductionType:epsilon:weight:)")));
+
+/*! @abstract   Create a loss layer
+    @param      reductionType          The reduction type to use
+    @param      epsilon                       The epsilon parameter
+    @param      weights                       The loss label weights tensor
+    @return     A new log loss layer.
+ */
++ (instancetype)logLossWithReductionType:(MLCReductionType)reductionType
+                                 epsilon:(float)epsilon
+                                 weights:(MLCTensor * _Nullable)weights
+    // NOTE: `NS_SWIFT_NAME` cannot be used here since `log` would be macro-expanded.
+    __attribute__((swift_name("log(reductionType:epsilon:weights:)")));
+
+/*! @abstract   Create a loss layer
+    @param      reductionType         The reduction type to use
+    @param      delta                           The delta parameter
+    @param      weight                         A scalar floating-point value
+    @return     A new huber loss layer.
+ */
++ (instancetype)huberLossWithReductionType:(MLCReductionType)reductionType
+                                     delta:(float)delta
+                                    weight:(float)weight
+    NS_SWIFT_NAME(huberLoss(reductionType:delta:weight:));
+
+/*! @abstract   Create a loss layer
+    @param      reductionType          The reduction type to use
+    @param      delta                            The delta parameter
+    @param      weights                        The loss label weights tensor
+    @return     A new huber loss layer.
+ */
++ (instancetype)huberLossWithReductionType:(MLCReductionType)reductionType
+                                     delta:(float)delta
+                                   weights:(MLCTensor * _Nullable)weights
+    NS_SWIFT_NAME(huberLoss(reductionType:delta:weights:));
+
+/*! @abstract   Create a loss layer
+    @param      reductionType         The reduction type to use
+    @param      weight                         A scalar floating-point value
+    @return     A new L1 i.e. mean absolute error loss layer.
+ */
++ (instancetype)meanAbsoluteErrorLossWithReductionType:(MLCReductionType)reductionType
+                                                weight:(float)weight
+    NS_SWIFT_NAME(meanAbsoluteError(reductionType:weight:));
+
+/*! @abstract   Create a loss layer
+    @param      reductionType          The reduction type to use
+    @param      weights                       The loss label weights tensor
+    @return     A new L1 i.e. mean absolute error loss layer.
+ */
++ (instancetype)meanAbsoluteErrorLossWithReductionType:(MLCReductionType)reductionType
+                                               weights:(MLCTensor * _Nullable)weights
+    NS_SWIFT_NAME(meanAbsoluteError(reductionType:weights:));
+
+
+/*! @abstract   Create a loss layer
+    @param      reductionType          The reduction type to use
+    @param      weight                         A scalar floating-point value
+    @return     A new L2 i.e. mean squared error loss layer.
+ */
++ (instancetype)meanSquaredErrorLossWithReductionType:(MLCReductionType)reductionType
+                                               weight:(float)weight
+    NS_SWIFT_NAME(meanSquaredError(reductionType:weight:));
+
+/*! @abstract   Create a loss layer
+    @param      reductionType          The reduction type to use
+    @param      weights                       The loss label weights tensor
+    @return     A new L2 i.e. mean squared error loss layer.
+ */
++ (instancetype)meanSquaredErrorLossWithReductionType:(MLCReductionType)reductionType
+                                              weights:(MLCTensor * _Nullable)weights
+    NS_SWIFT_NAME(meanSquaredError(reductionType:weights:));
+
+/*! @abstract   Create a loss layer
+    @param      reductionType         The reduction type to use
+    @param      weight                         A scalar floating-point value
+    @return     A new hinge loss layer.
+ */
++ (instancetype)hingeLossWithReductionType:(MLCReductionType)reductionType
+                                    weight:(float)weight
+    NS_SWIFT_NAME(hingeLoss(reductionType:weight:));
+
+/*! @abstract   Create a loss layer
+    @param      reductionType          The reduction type to use
+    @param      weights                       The loss label weights tensor
+    @return     A new hinge loss layer.
+ */
++ (instancetype)hingeLossWithReductionType:(MLCReductionType)reductionType
+                                   weights:(MLCTensor * _Nullable)weights
+    NS_SWIFT_NAME(hingeLoss(reductionType:weights:));
+
+/*! @abstract   Create a loss layer
+    @param      reductionType          The reduction type to use
+    @param      weight                         A scalar floating-point value
+    @return     A new cosine distance loss layer.
+ */
++ (instancetype)cosineDistanceLossWithReductionType:(MLCReductionType)reductionType
+                                          weight:(float)weight
+    NS_SWIFT_NAME(cosineDistance(reductionType:weight:));
+
+/*! @abstract   Create a loss layer
+    @param      reductionType          The reduction type to use
+    @param      weights                       The loss label weights tensor
+    @return     A new cosine distance loss layer.
+ */
++ (instancetype)cosineDistanceLossWithReductionType:(MLCReductionType)reductionType
+                                         weights:(MLCTensor * _Nullable)weights
+    NS_SWIFT_NAME(cosineDistance(reductionType:weights:));
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCMatMulDescriptor.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCMatMulDescriptor.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCMatMulDescriptor.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCMatMulDescriptor.h	2020-06-18 10:47:03.000000000 -0400
@@ -0,0 +1,51 @@
+//
+//  MLCMatMulDescriptor.h
+//  MLCompute
+//
+//  Copyright © 2020 Apple. All rights reserved.
+//
+
+#import <Foundation/Foundation.h>
+
+#import <MLCompute/MLCTypes.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+/*! @class      MLCMatMulDescriptor
+    @discussion The MLCMatMulDescriptor specifies a batched matrix multiplication descriptor
+ */
+MLCOMPUTE_CLASS_AVAILABLE_STARTING(macos(10.16), ios(14.0), tvos(14.0))
+@interface MLCMatMulDescriptor : NSObject <NSCopying>
+
++ (instancetype)new NS_UNAVAILABLE;
+- (instancetype)init NS_UNAVAILABLE;
+
+/*! @brief a scalar to scale the result in C=alpha x A x B. Default = 1.0 */
+@property (readonly, nonatomic) float alpha;
+
+/*! @brief if true, transposes the last two dimensions of X. Default = False */
+@property (readonly, nonatomic) BOOL transposesX;
+
+/*! @brief if true, transposes the last two dimensions of Y. Default = False */
+@property (readonly, nonatomic) BOOL transposesY;
+
+
+/*! @abstract   A matrix multiplication layer descriptor
+ *  @param      alpha  a scalar to scale the left hand side, C = alpha x A x B
+ *  @param      transposesX  if true, transposes the last two dimensions of X
+ *  @param      transposesY  if true, transposes the last two dimensions of Y
+ *  @return     A new matrix multiplication layer descriptor
+ */
++ (instancetype _Nullable)descriptorWithAlpha:(float)alpha
+                                  transposesX:(BOOL)transposesX
+                                  transposesY:(BOOL)transposesY;
+
+/*! @property   descriptor
+ *  @abstract   A matrix multiplication layer descriptor
+ */
++ (instancetype)descriptor
+    NS_SWIFT_NAME(init());
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCMatMulLayer.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCMatMulLayer.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCMatMulLayer.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCMatMulLayer.h	2020-06-18 10:47:02.000000000 -0400
@@ -0,0 +1,34 @@
+//
+//  MLCMatMulLayer.h
+//  MLCompute
+//
+//  Copyright © 2020 Apple. All rights reserved.
+//
+
+#import <Foundation/Foundation.h>
+#import <MLCompute/MLCLayer.h>
+#import <MLCompute/MLCMatMulDescriptor.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+/*! @class      MLCMatMulLayer
+    @abstract   A batched matrix multiplication layer
+ */
+MLCOMPUTE_CLASS_AVAILABLE_STARTING(macos(10.16), ios(14.0), tvos(14.0))
+@interface MLCMatMulLayer : MLCLayer
+
+/*! @property   descriptor
+    @abstract   The matrix multiplication descriptor
+ */
+@property (readonly, nonatomic, copy) MLCMatMulDescriptor *descriptor;
+
+/*! @abstract Create a matrix multiply layer
+    @param    descriptor A matrix multiply descriptor
+    @return   A new layer for matrix multiplication.
+ */
++ (instancetype _Nullable)layerWithDescriptor:(MLCMatMulDescriptor *)descriptor;
+
+@end
+
+NS_ASSUME_NONNULL_END
+
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCMultiheadAttentionDescriptor.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCMultiheadAttentionDescriptor.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCMultiheadAttentionDescriptor.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCMultiheadAttentionDescriptor.h	2020-06-18 10:47:03.000000000 -0400
@@ -0,0 +1,78 @@
+//
+//  MLCMultiheadAttentionDescriptor.h
+//  MLCompute
+//
+//  Copyright © 2019 Apple. All rights reserved.
+//
+
+#import <Foundation/Foundation.h>
+
+#import <MLCompute/MLCDefines.h>
+#import <MLCompute/MLCTypes.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+/*! @class      MLCMultiheadAttentionDescriptor
+    @discussion The MLCMultiheadAttentionDescriptor specifies a Multi-Head Attention descriptor
+ */
+MLCOMPUTE_CLASS_AVAILABLE_STARTING(macos(10.16), ios(14.0), tvos(14.0))
+@interface MLCMultiheadAttentionDescriptor : NSObject <NSCopying>
+
++ (instancetype)new NS_UNAVAILABLE;
+- (instancetype)init NS_UNAVAILABLE;
+
+/*! @brief model or embedding dimension */
+@property (readonly, nonatomic) NSUInteger modelDimension;
+
+/*! @brief total dimension of key space, must be divisible by number of heads. Default = modelDimension */
+@property (readonly, nonatomic) NSUInteger keyDimension;
+
+/*! @brief total dimension of value space, must be divisible by number of heads. Default = modelDimension */
+@property (readonly, nonatomic) NSUInteger valueDimension;
+
+/*! @brief number of parallel attention heads */
+@property (readonly, nonatomic) NSUInteger headCount;
+
+/*! @brief a droupout layer applied to the output projection weights. Default = 0.0 */
+@property (readonly, nonatomic) float dropout;
+
+/*! @brief if true, bias is used for query/key/value/output projections. Default = true */
+@property (readonly, nonatomic) BOOL hasBiases;
+
+/*! @brief if true, an array of biases is added to key and value respectively. Default = false */
+@property (readonly, nonatomic) BOOL hasAttentionBiases;
+
+/*! @brief if true, a row of zeroes is added to projected key and value. Default = false */
+@property (readonly, nonatomic) BOOL addsZeroAttention;
+
+/*! @abstract   A multi-head attention layer descriptor
+    @param      modelDimension  total dimension of model space
+    @param      keyDimension  total dimension of key space. Default = modelDimension
+    @param      valueDimension  total dimension of value space. Default = modelDimension
+    @param      headCount  number of parallel attention heads
+    @param      dropout optional, a dropout layer applied to the output projection weights. Default = 0.0f
+    @param      hasBiases  if true, bias will be added to query/key/value/output projections. Default = YES
+    @param      hasAttentionBiases  if true, an array of biases is added to key and value respectively. Default = NO
+    @param      addsZeroAttention  if true, a row of zeroes is added to projected key and value. Default = NO
+    @return     A new MultiheadAttention layer descriptor
+ */
++ (instancetype _Nullable)descriptorWithModelDimension:(NSUInteger)modelDimension
+                                          keyDimension:(NSUInteger)keyDimension
+                                        valueDimension:(NSUInteger)valueDimension
+                                             headCount:(NSUInteger)headCount
+                                               dropout:(float)dropout
+                                             hasBiases:(BOOL)hasBiases
+                                    hasAttentionBiases:(BOOL)hasAttentionBiases
+                                     addsZeroAttention:(BOOL)addsZeroAttention;
+
+/*! @abstract   A multi-head attention layer descriptor
+    @param      modelDimension  total dimension of model space
+    @param      headCount  number of parallel attention heads
+    @return     A valid MultiheadAttention layer descriptor
+*/
++ (instancetype)descriptorWithModelDimension:(NSUInteger)modelDimension
+                                   headCount:(NSUInteger)headCount;
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCMultiheadAttentionLayer.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCMultiheadAttentionLayer.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCMultiheadAttentionLayer.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCMultiheadAttentionLayer.h	2020-06-18 10:47:03.000000000 -0400
@@ -0,0 +1,78 @@
+//
+//  MLCMultiheadAttentionLayer.h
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
+#import <MLCompute/MLCMultiheadAttentionDescriptor.h>
+
+@class MLCDevice;
+@class MLCTensor;
+@class MLCTensorData;
+@class MLCTensorParameter;
+
+NS_ASSUME_NONNULL_BEGIN
+
+/*! @class      MLCMultiheadAttentionLayer
+    @abstract   A multi-head attention layer
+    @discussion A multi-head "Scaled Dot-Product Attention" layer which attends to one or more entries in the input key-value pairs
+                N=Batch, S=source length, L=target length, E = model(embedding) dimension
+                The sources to this layer are of shapes: Query:(N,L,E), Key:(N,S,E), Value:(N,S,E), KeyMask:(N,S), AttentionMask(1,L,S)
+                where KeyMask and AttentionMask are optional and none, either or both of them can be passed.
+                Output is of shape:(N,L,E). Only the case of modelDim = keyDim = valueDim is currently supported,
+                For details refer to: https://pytorch.org/docs/stable/nn.html#multiheadattention
+ */
+MLCOMPUTE_CLASS_AVAILABLE_STARTING(macos(10.16), ios(14.0), tvos(14.0))
+@interface MLCMultiheadAttentionLayer : MLCLayer
+
+/*! @property   descriptor
+    @abstract   The multi-head attention descriptor
+ */
+@property (readonly, nonatomic, copy) MLCMultiheadAttentionDescriptor *descriptor;
+
+/*! @property   weights
+    @abstract   The weights of query, key, value and output projections
+ */
+@property (readonly, nonatomic, retain) NSArray<MLCTensor *> *weights;
+
+/*! @property   biases
+    @abstract   The biases of query, key, value and output projections
+ */
+@property (readonly, nonatomic, retain, nullable) NSArray<MLCTensor *> *biases;
+
+/*! @property   attentionBiases
+    @abstract   The biases added to key and value
+ */
+@property (readonly, nonatomic, retain, nullable) NSArray<MLCTensor *> *attentionBiases;
+
+/*! @property   weightsParameters
+    @abstract   The weights tensor parameters used for optimizer update
+ */
+@property (readonly, nonatomic, retain) NSArray<MLCTensorParameter *> *weightsParameters;
+
+/*! @property   biasesParameters
+    @abstract   The biases tensor parameters used for optimizer update
+ */
+@property (readonly, nonatomic, nullable, retain) NSArray<MLCTensorParameter *> *biasesParameters;
+
+/*! @abstract   Create a multi-head attention layer
+    @param      weights  weights corresponding to query, key, value and output projections for all heads
+    @param      biases  Optional, biases corresponding to query, key, value and output projections for all heads
+    @param      attentionBiases  Optional, An array of biases added to the key and value respectively
+    @return     A new MultiheadAttention layer
+ */
++ (instancetype _Nullable)layerWithDescriptor:(MLCMultiheadAttentionDescriptor *)descriptor
+                                      weights:(NSArray<MLCTensor *> *)weights
+                                       biases:(NSArray<MLCTensor *> * _Nullable)biases
+                              attentionBiases:(NSArray<MLCTensor *> * _Nullable)attentionBiases;
+
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCOptimizer.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCOptimizer.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCOptimizer.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCOptimizer.h	2020-06-18 10:47:03.000000000 -0400
@@ -0,0 +1,71 @@
+//
+//  MLCOptimizer.h
+//  MLCompute
+//
+//  Copyright © 2019 Apple. All rights reserved.
+//
+
+#import <Foundation/Foundation.h>
+
+#import <MLCompute/MLCDefines.h>
+#import <MLCompute/MLCTypes.h>
+
+@class MLCDevice;
+@class MLCDeviceOptimizer;
+@class MLCOptimizerDescriptor;
+
+NS_ASSUME_NONNULL_BEGIN
+
+/*! @class      MLCOptimizer
+    @discussion The MLCOptimizer specifies a base optimizer.
+ */
+MLCOMPUTE_CLASS_AVAILABLE_STARTING(macos(10.15), ios(14.0), tvos(14.0))
+@interface  MLCOptimizer : NSObject<NSCopying>
+
+/*! @property   learningRate
+    @abstract   The learning rate.  This property is 'readwrite' so that callers can implement a 'decay' during training
+ */
+@property (readwrite, nonatomic) float learningRate;
+
+/*! @property   gradientRescale
+    @abstract   The rescale value applied to gradients during optimizer update
+ */
+@property (readonly, nonatomic) float gradientRescale;
+
+/*! @property   appliesGradientClipping
+    @abstract   Whether gradient clipping should be applied or not.
+ */
+@property (readwrite, nonatomic) BOOL appliesGradientClipping;
+
+/*! @property   gradientClipMax
+    @abstract   The maximum graident value if gradient clipping is enabled before gradient is rescaled.
+ */
+@property (readonly, nonatomic) float gradientClipMax;
+
+/*! @property   gradientClipMin
+    @abstract   The minimum graident value if gradient clipping is enabled before gradient is rescaled.
+ */
+@property (readonly, nonatomic) float gradientClipMin;
+
+/*! @property   regularizationScale
+    @abstract   The regularization scale.
+ */
+@property (readonly, nonatomic) float regularizationScale;
+
+/*! @property   regularizationType
+    @abstract   The regularization type.
+ */
+@property (readonly, nonatomic) MLCRegularizationType regularizationType;
+
++ (instancetype)new NS_UNAVAILABLE;
+- (instancetype)init NS_UNAVAILABLE;
+
+/*! @abstract   Initialization for the MLCOptimizerDescriptor object
+    @param      optimizerDescriptor        The optimizer descriptor
+    @return     A valid MLCOptimizerDescriptor object.
+ */
+- (instancetype)initWithDescriptor:(MLCOptimizerDescriptor *)optimizerDescriptor;
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCOptimizerDescriptor.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCOptimizerDescriptor.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCOptimizerDescriptor.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCOptimizerDescriptor.h	2020-06-18 10:47:03.000000000 -0400
@@ -0,0 +1,91 @@
+//
+//  MLCOptimizerDescriptor.h
+//  MLCompute
+//
+//  Copyright © 2019 Apple. All rights reserved.
+//
+
+#import <Foundation/Foundation.h>
+
+#import <MLCompute/MLCDefines.h>
+#import <MLCompute/MLCTypes.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+/*! @class      MLCOptimizerDescriptor
+    @discussion The MLCOptimizerDescriptor specifies an optimizer descriptor.
+ */
+MLCOMPUTE_CLASS_AVAILABLE_STARTING(macos(10.16), ios(14.0), tvos(14.0))
+@interface  MLCOptimizerDescriptor : NSObject <NSCopying>
+
+/*! @property   learningRate
+    @abstract   The learning rate.  This property is 'readwrite' so that callers can implement a 'decay' during training
+ */
+@property (readonly, nonatomic) float learningRate;
+
+/*! @property   gradientRescale
+    @abstract   The rescale value applied to gradients during optimizer update
+ */
+@property (readonly, nonatomic) float gradientRescale;
+
+/*! @property   appliesGradientClipping
+    @abstract   Whether gradient clipping should be applied or not.
+    @discussion The default is false
+ */
+@property (readonly, nonatomic) BOOL appliesGradientClipping;
+
+/*! @property   gradientClipMax
+    @abstract   The maximum graident value if gradient clipping is enabled before gradient is rescaled.
+ */
+@property (readonly, nonatomic) float gradientClipMax;
+
+/*! @property   gradientClipMin
+    @abstract   The minimum graident value if gradient clipping is enabled before gradient is rescaled.
+ */
+@property (readonly, nonatomic) float gradientClipMin;
+
+/*! @property   regularizationScale
+    @abstract   The regularization scale.
+ */
+@property (readonly, nonatomic) float regularizationScale;
+
+/*! @property   regularizationType
+    @abstract   The regularization type.
+ */
+@property (readonly, nonatomic) MLCRegularizationType regularizationType;
+
+/*! @abstract   Create a MLCOptimizerDescriptor object
+    @param      learningRate                    The learning rate
+    @param      gradientRescale              The gradient rescale value
+    @param      regularizationType       The regularization type
+    @param      regularizationScale     The regularization scale
+    @return     A new MLCOptimizerDescriptor object.
+ */
++ (instancetype)descriptorWithLearningRate:(float)learningRate
+                           gradientRescale:(float)gradientRescale
+                        regularizationType:(MLCRegularizationType)regularizationType
+                       regularizationScale:(float)regularizationScale;
+
+/*! @abstract   Create a MLCOptimizerDescriptor object
+    @param      learningRate                      The learning rate
+    @param      gradientRescale                The gradient rescale value
+    @param      appliesGradientClipping   Whether to apply gradient clipping
+    @param      gradientClipMax                The gradient rescale value
+    @param      gradientClipMin                The gradient rescale value
+    @param      regularizationType          The regularization type
+    @param      regularizationScale        The regularization scale
+    @return     A new MLCOptimizerDescriptor object.
+ */
++ (instancetype)descriptorWithLearningRate:(float)learningRate
+                           gradientRescale:(float)gradientRescale
+                   appliesGradientClipping:(BOOL)appliesGradientClipping
+                           gradientClipMax:(float)gradientClipMax
+                           gradientClipMin:(float)gradientClipMin
+                        regularizationType:(MLCRegularizationType)regularizationType
+                       regularizationScale:(float)regularizationScale;
+
+@end
+
+
+NS_ASSUME_NONNULL_END
+
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCPaddingLayer.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCPaddingLayer.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCPaddingLayer.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCPaddingLayer.h	2020-06-18 10:47:03.000000000 -0400
@@ -0,0 +1,84 @@
+//
+//  MLCPaddingLayer.h
+//  MLCompute
+//
+// Copyright © 2019 Apple. All rights reserved.
+//
+
+#import <Foundation/Foundation.h>
+#import <MLCompute/MLCTypes.h>
+#import <MLCompute/MLCLayer.h>
+
+@class MLCDevice;
+
+NS_ASSUME_NONNULL_BEGIN
+
+/*! @class      MLCPaddingLayer
+    @abstract   A padding layer
+ */
+MLCOMPUTE_CLASS_AVAILABLE_STARTING(macos(10.16), ios(14.0), tvos(14.0))
+@interface MLCPaddingLayer : MLCLayer<NSCopying>
+
+/*! @property   paddingType
+    @abstract   The padding type i.e. constant, zero, reflect or symmetric
+ */
+@property(readonly, nonatomic) MLCPaddingType paddingType;
+
+/*! @property   paddingLeft
+    @abstract   The left padding size
+ */
+@property(readonly, nonatomic) NSUInteger paddingLeft;
+
+/*! @property   paddingRight
+    @abstract   The right padding size
+ */
+@property(readonly, nonatomic) NSUInteger paddingRight;
+
+/*! @property   paddingTop
+    @abstract   The top padding size
+ */
+@property(readonly, nonatomic) NSUInteger paddingTop;
+
+/*! @property   paddingBottom
+    @abstract   The bottom padding size
+ */
+@property(readonly, nonatomic) NSUInteger paddingBottom;
+
+/*! @property   constantValue
+    @abstract   The constant value to use if padding type is constant.
+ */
+@property(readonly, nonatomic) float constantValue;
+
+/*! @abstract   Create a padding layer with reflection padding
+    @param      padding  The padding sizes.
+    @return     A new padding layer
+ */
++ (instancetype)layerWithReflectionPadding:(NSArray<NSNumber *> *)padding
+   NS_REFINED_FOR_SWIFT;
+
+/*! @abstract   Create a padding layer with symmetric padding
+    @param      padding  The padding sizes.
+    @return     A new padding layer
+ */
++ (instancetype)layerWithSymmetricPadding:(NSArray<NSNumber *> *)padding
+    NS_REFINED_FOR_SWIFT;
+
+/*! @abstract   Create a padding layer with zero padding
+    @param      padding  The padding sizes.
+    @return     A new padding layer
+ */
++ (instancetype)layerWithZeroPadding:(NSArray<NSNumber *> *)padding
+    NS_REFINED_FOR_SWIFT;
+
+/*! @abstract   Create a padding layer with constant padding
+    @param      padding                 The padding sizes.
+    @param      constantValue   The constant value to pad the source tensor.
+    @return     A new padding layer
+ */
++ (instancetype)layerWithConstantPadding:(NSArray<NSNumber *> *)padding
+                           constantValue:(float)constantValue
+    NS_REFINED_FOR_SWIFT;
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCPoolingDescriptor.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCPoolingDescriptor.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCPoolingDescriptor.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCPoolingDescriptor.h	2020-06-18 10:47:03.000000000 -0400
@@ -0,0 +1,187 @@
+//
+//  MLCPoolingDescriptor.h
+//  MLCompute
+//
+//  Copyright © 2019 Apple. All rights reserved.
+//
+
+#import <Foundation/Foundation.h>
+
+#import <MLCompute/MLCDefines.h>
+#import <MLCompute/MLCTypes.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+/*! @class      MLCPoolingDescriptor
+    @discussion The MLCPoolingDescriptor specifies a pooling descriptor.
+ */
+MLCOMPUTE_CLASS_AVAILABLE_STARTING(macos(10.16), ios(14.0), tvos(14.0))
+@interface MLCPoolingDescriptor : NSObject <NSCopying>
+
+/*! @property   poolingType
+    @abstract   The pooling operation
+ */
+@property (readonly, nonatomic) MLCPoolingType poolingType NS_REFINED_FOR_SWIFT;
+
+/*! @property   kernelWidth
+    @abstract   The pooling kernel size in x.
+ */
+@property (readonly, nonatomic) NSUInteger kernelWidth NS_REFINED_FOR_SWIFT;
+
+/*! @property   kernelHeight
+    @abstract   The pooling kernel size in y.
+ */
+@property (readonly, nonatomic) NSUInteger kernelHeight NS_REFINED_FOR_SWIFT;
+
+/*! @property   strideInX
+    @abstract   The stride of the kernel in x.
+ */
+@property (readonly, nonatomic) NSUInteger strideInX NS_REFINED_FOR_SWIFT;
+
+/*! @property   strideInY
+    @abstract   The stride of the kernel in y.
+ */
+@property (readonly, nonatomic) NSUInteger strideInY NS_REFINED_FOR_SWIFT;
+
+/*! @property   dilationRateInX
+    @abstract   The dilation rate i.e. stride of elements in the kernel in x.
+ */
+@property (readonly, nonatomic) NSUInteger dilationRateInX NS_REFINED_FOR_SWIFT;
+
+/*! @property   dilationRateInY
+    @abstract   The dilation rate i.e. stride of elements in the kernel in y.
+ */
+@property (readonly, nonatomic) NSUInteger dilationRateInY NS_REFINED_FOR_SWIFT;
+
+/*! @property   paddingPolicy
+    @abstract   The padding policy to use.
+ */
+@property (readonly, nonatomic) MLCPaddingPolicy paddingPolicy NS_REFINED_FOR_SWIFT;
+
+/*! @property   paddingSizeInX
+    @abstract   The pooling size in x (left and right) to use if paddingPolicy is MLCPaddingPolicyUsePaddingSize
+ */
+@property (readonly, nonatomic) NSUInteger paddingSizeInX NS_REFINED_FOR_SWIFT;
+
+/*! @property   paddingSizeInY
+    @abstract   The pooling size in y (top and bottom) to use if paddingPolicy is MLCPaddingPolicyUsePaddingSize
+ */
+@property (readonly, nonatomic) NSUInteger paddingSizeInY NS_REFINED_FOR_SWIFT;
+
+/*! @property   countIncludesPadding
+    @abstract   Include the zero-padding in the averaging calculation if true.  Used only with average pooling.
+ */
+@property (readonly, nonatomic) BOOL countIncludesPadding NS_REFINED_FOR_SWIFT;
+
++ (instancetype)new NS_UNAVAILABLE;
+- (instancetype)init NS_UNAVAILABLE;
+
+
+/*! @abstract   Create a MLCPoolingDescriptor object
+    @param      poolingType    The pooling function
+    @param      kernelSize      The kernel sizes in x and y
+    @param      stride               The kernel strides in x and y
+    @return     A new MLCPoolingDescriptor object.
+ */
++ (instancetype)poolingDescriptorWithType:(MLCPoolingType)poolingType
+                               kernelSize:(NSUInteger)kernelSize
+                                   stride:(NSUInteger)stride
+    NS_REFINED_FOR_SWIFT;
+
+/*! @abstract   Create a MLCPoolingDescriptor object for a max pooling function
+    @param      kernelSizes        The kernel sizes in x and y
+    @param      strides                 The kernel strides in x and y
+    @param      paddingPolicy    The padding policy
+    @param      paddingSizes      The padding sizes in x and y if padding policy is MLCPaddingPolicyUsePaddingSIze
+    @return     A new MLCPoolingDescriptor object.
+ */
++ (instancetype)maxPoolingDescriptorWithKernelSizes:(NSArray<NSNumber *> *)kernelSizes
+                                            strides:(NSArray<NSNumber *> *)strides
+                                      paddingPolicy:(MLCPaddingPolicy)paddingPolicy
+                                       paddingSizes:(NSArray<NSNumber *> * _Nullable)paddingSizes
+    NS_REFINED_FOR_SWIFT
+    NS_SWIFT_NAME(init(__maxPoolingWithKernelSizes:strides:paddingPolicy:paddingSizes:));
+
+/*! @abstract   Create a MLCPoolingDescriptor object for a max pooling function
+    @param      kernelSizes        The kernel sizes in x and y
+    @param      strides                 The kernel strides in x and y
+    @param      dilationRates    The kernel dilation rates in x and y
+    @param      paddingPolicy    The padding policy
+    @param      paddingSizes      The padding sizes in x and y if padding policy is MLCPaddingPolicyUsePaddingSIze
+    @return     A new MLCPoolingDescriptor object.
+ */
++ (instancetype)maxPoolingDescriptorWithKernelSizes:(NSArray<NSNumber *> *)kernelSizes
+                                            strides:(NSArray<NSNumber *> *)strides
+                                      dilationRates:(NSArray<NSNumber *> *)dilationRates
+                                      paddingPolicy:(MLCPaddingPolicy)paddingPolicy
+                                       paddingSizes:(NSArray<NSNumber *> * _Nullable)paddingSizes
+    NS_REFINED_FOR_SWIFT
+    NS_SWIFT_NAME(init(__maxPoolingWithKernelSizes:strides:dilationRates:paddingPolicy:paddingSizes:));
+
+/*! @abstract   Create a MLCPoolingDescriptor object for an average pooling function
+    @param      kernelSizes                      The kernel sizes in x and y
+    @param      strides                               The kernel strides in x and y
+    @param      paddingPolicy                  The padding policy
+    @param      paddingSizes                    The padding sizes in x and y if padding policy is MLCPaddingPolicyUsePaddingSIze
+    @param      countIncludesPadding   Whether to include zero padding in the averaging calculation
+    @return     A new MLCPoolingDescriptor object.
+ */
++ (instancetype)averagePoolingDescriptorWithKernelSizes:(NSArray<NSNumber *> *)kernelSizes
+                                                strides:(NSArray<NSNumber *> *)strides
+                                          paddingPolicy:(MLCPaddingPolicy)paddingPolicy
+                                           paddingSizes:(NSArray<NSNumber *> * _Nullable)paddingSizes
+                                   countIncludesPadding:(BOOL)countIncludesPadding
+    NS_REFINED_FOR_SWIFT
+    NS_SWIFT_NAME(init(__averagePoolingWithKernelSizes:strides:paddingPolicy:paddingSizes:countIncludesPadding:));
+
+/*! @abstract   Create a MLCPoolingDescriptor object for an average pooling function
+    @param      kernelSizes                      The kernel sizes in x and y
+    @param      strides                               The kernel strides in x and y
+    @param      dilationRates                  The kernel dilation rates in x and y
+    @param      paddingPolicy                  The padding policy
+    @param      paddingSizes                    The padding sizes in x and y if padding policy is MLCPaddingPolicyUsePaddingSIze
+    @param      countIncludesPadding   Whether to include zero padding in the averaging calculation
+    @return     A new MLCPoolingDescriptor object.
+ */
++ (instancetype)averagePoolingDescriptorWithKernelSizes:(NSArray<NSNumber *> *)kernelSizes
+                                                strides:(NSArray<NSNumber *> *)strides
+                                          dilationRates:(NSArray<NSNumber *> *)dilationRates
+                                          paddingPolicy:(MLCPaddingPolicy)paddingPolicy
+                                           paddingSizes:(NSArray<NSNumber *> * _Nullable)paddingSizes
+                                   countIncludesPadding:(BOOL)countIncludesPadding
+    NS_REFINED_FOR_SWIFT
+    NS_SWIFT_NAME(init(__averagePoolingWithKernelSizes:strides:dilationRates:paddingPolicy:paddingSizes:countIncludesPadding:));
+
+/*! @abstract   Create a MLCPoolingDescriptor object for a L2 norm pooling function
+    @param      kernelSizes        The kernel sizes in x and y
+    @param      strides                 The kernel strides in x and y
+    @param      paddingPolicy    The padding policy
+    @param      paddingSizes      The padding sizes in x and y if padding policy is MLCPaddingPolicyUsePaddingSIze
+    @return     A new MLCPoolingDescriptor object.
+ */
++ (instancetype)l2NormPoolingDescriptorWithKernelSizes:(NSArray<NSNumber *> *)kernelSizes
+                                               strides:(NSArray<NSNumber *> *)strides
+                                         paddingPolicy:(MLCPaddingPolicy)paddingPolicy
+                                          paddingSizes:(NSArray<NSNumber *> * _Nullable)paddingSizes
+    NS_REFINED_FOR_SWIFT
+    NS_SWIFT_NAME(init(__l2NormPoolingWithKernelSizes:strides:paddingPolicy:paddingSizes:));
+
+/*! @abstract   Create a MLCPoolingDescriptor object for a L2 norm pooling function
+    @param      kernelSizes        The kernel sizes in x and y
+    @param      strides                 The kernel strides in x and y
+    @param      dilationRates    The kernel dilation rates in x and y
+    @param      paddingPolicy    The padding policy
+    @param      paddingSizes      The padding sizes in x and y if padding policy is MLCPaddingPolicyUsePaddingSIze
+    @return     A new MLCPoolingDescriptor object.
+ */
++ (instancetype)l2NormPoolingDescriptorWithKernelSizes:(NSArray<NSNumber *> *)kernelSizes
+                                               strides:(NSArray<NSNumber *> *)strides
+                                         dilationRates:(NSArray<NSNumber *> *)dilationRates
+                                         paddingPolicy:(MLCPaddingPolicy)paddingPolicy
+                                          paddingSizes:(NSArray<NSNumber *> * _Nullable)paddingSizes
+    NS_REFINED_FOR_SWIFT
+    NS_SWIFT_NAME(init(__l2NormPoolingWithKernelSizes:strides:dilationRates:paddingPolicy:paddingSizes:));
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCPoolingLayer.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCPoolingLayer.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCPoolingLayer.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCPoolingLayer.h	2020-06-18 10:47:03.000000000 -0400
@@ -0,0 +1,41 @@
+//
+//  MLCPoolingLayer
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
+@class MLCPoolingDescriptor;
+@class MLCTensor;
+
+NS_ASSUME_NONNULL_BEGIN
+
+/*! @class      MLCPoolingLayer
+    @abstract   A pooling layer
+ */
+MLCOMPUTE_CLASS_AVAILABLE_STARTING(macos(10.16), ios(14.0), tvos(14.0))
+@interface MLCPoolingLayer : MLCLayer
+
+/*! @property   descriptor
+    @abstract   The pooling descriptor
+ */
+@property (readonly, nonatomic, copy) MLCPoolingDescriptor *descriptor;
+
+/*! @abstract   Create a pooling layer
+    @param      descriptor  The pooling descriptor
+    @return     A new pooling layer
+ */
++ (instancetype)layerWithDescriptor:(MLCPoolingDescriptor *)descriptor;
+
+@end
+
+
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCRMSPropOptimizer.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCRMSPropOptimizer.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCRMSPropOptimizer.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCRMSPropOptimizer.h	2020-06-18 10:47:03.000000000 -0400
@@ -0,0 +1,66 @@
+//
+//  MLCRMSPropOptimizer.h
+//  MLCompute
+//
+//  Copyright © 2019 Apple. All rights reserved.
+//
+
+#import <MLCompute/MLCompute.h>
+
+@class MLCDevice;
+@class MLCOptimizerDescriptor;
+
+NS_ASSUME_NONNULL_BEGIN
+
+/*! @class      MLCRMSPropOptimizer
+    @discussion The MLCRMSPropOptimizer specifies the RMSProp optimizer.
+ */
+MLCOMPUTE_CLASS_AVAILABLE_STARTING(macos(10.16))
+@interface  MLCRMSPropOptimizer : MLCOptimizer<NSCopying>
+
+/*! @property   momentumScale
+    @abstract   The momentum factor.  A hyper-parameter.
+    @discussion The default is 0.0.
+ */
+@property (readonly, nonatomic) float momentumScale;
+
+/*! @property   alpha
+    @abstract   The smoothing constant.
+    @discussion The default is 0.99.
+ */
+@property (readonly, nonatomic) float alpha;
+
+/*! @property   epsilon
+    @abstract   A term added to improve numerical stability.
+    @discussion The default is 1e-8.
+ */
+@property (readonly, nonatomic) float epsilon;
+
+/*! @property   isCentered
+    @abstract   If True, compute the centered RMSProp, the gradient is normalized by an estimation of its variance.  
+    @discussion The default is false.
+ */
+@property (readonly, nonatomic) BOOL isCentered;
+
+/*! @abstract   Create a MLCRMSPropOptimizer object with defaults
+    @return     A new MLCRMSPropOptimizer object.
+ */
++ (instancetype)optimizerWithDescriptor:(MLCOptimizerDescriptor *)optimizerDescriptor;
+
+/*! @abstract   Create a MLCRMSPropOptimizer object
+    @param      optimizerDescriptor    The optimizer descriptor object
+    @param      momentumScale                 The momentum scale
+    @param      alpha                                   The smoothing constant value
+    @param      epsilon                              The epsilon value to use to improve numerical stability
+    @param      isCentered                            A boolean to specify whether to compute the centered RMSProp or not
+    @return     A new MLCRMSPropOptimizer object.
+*/
++ (instancetype)optimizerWithDescriptor:(MLCOptimizerDescriptor *)optimizerDescriptor
+                          momentumScale:(float)momentumScale
+                                  alpha:(float)alpha
+                                epsilon:(float)epsilon
+                             isCentered:(BOOL)isCentered;
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCReductionLayer.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCReductionLayer.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCReductionLayer.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCReductionLayer.h	2020-06-18 10:47:02.000000000 -0400
@@ -0,0 +1,45 @@
+//
+//  MLCReductionLayer.m
+//  MLCompute
+//
+//  Copyright © 2019 Apple. All rights reserved.
+//
+
+#import <MLCompute/MLCTypes.h>
+#import <MLCompute/MLCLayer.h>
+
+@class MLCDevice;
+@class MLCTensor;
+
+NS_ASSUME_NONNULL_BEGIN
+
+/*! @class      MLCReductionLayer
+    @abstract   Reduce tensor values across a given dimension to a scalar value.
+    @discussion The layer is used to perform reductionType operation on a given dimension.
+                Result of this layer is a tensor of the same shape as source tensor,
+                except for the given dimension which is set to 1.
+ */
+MLCOMPUTE_CLASS_AVAILABLE_STARTING(macos(10.16), ios(14.0), tvos(14.0))
+@interface MLCReductionLayer : MLCLayer
+
+/*! @property   reductionType
+    @abstract   The reduction type
+ */
+@property (readonly, nonatomic) MLCReductionType reductionType;
+
+/*! @property   dimension
+    @abstract   The dimension over which to perform the reduction operation
+ */
+@property (readonly, nonatomic) NSUInteger dimension;
+
+/*! @abstract Create a reduction layer .
+    @param    reductionType        The reduction type.
+    @param    dimension          The reduction dimension.
+    @return   A new reduction layer.
+ */
++ (instancetype _Nullable)layerWithReductionType:(MLCReductionType)reductionType
+                                       dimension:(NSUInteger)dimension;
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCReshapeLayer.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCReshapeLayer.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCReshapeLayer.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCReshapeLayer.h	2020-06-18 10:47:03.000000000 -0400
@@ -0,0 +1,33 @@
+//
+//  MLCReshapeLayer.h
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
+/*! @class      MLCReshapeLayer
+    @abstract   A reshape layer
+ */
+MLCOMPUTE_CLASS_AVAILABLE_STARTING(macos(10.15), ios(14.0), tvos(14.0))
+@interface MLCReshapeLayer : MLCLayer
+
+/*! @abstract   Create a reshape layer
+ *  @param      shape NSArray<NSNumber *> representing the shape of result tensor 
+ *  @return     A new reshape layer.
+ */
++ (instancetype _Nullable)layerWithShape:(NSArray<NSNumber *> *)shape NS_REFINED_FOR_SWIFT;
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCSGDOptimizer.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCSGDOptimizer.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCSGDOptimizer.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCSGDOptimizer.h	2020-06-18 10:47:02.000000000 -0400
@@ -0,0 +1,51 @@
+//
+//  MLCSGDOptimizer.h
+//  MLCompute
+//
+//  Copyright © 2019 Apple. All rights reserved.
+//
+
+#import <MLCompute/MLCompute.h>
+
+@class MLCDevice;
+@class MLCOptimizerDescriptor;
+
+NS_ASSUME_NONNULL_BEGIN
+
+/*! @class      MLCSGDOptimizer
+    @discussion The MLCSGDOptimizer specifies a stochastic gradient descent optimizer.
+ */
+MLCOMPUTE_CLASS_AVAILABLE_STARTING(macos(10.15), ios(14.0), tvos(14.0))
+@interface  MLCSGDOptimizer : MLCOptimizer<NSCopying>
+
+/*! @property   momentumScale
+    @abstract   The momentum factor.  A hyper-parameter.
+    @discussion The default is 0.0.
+ */
+@property (readonly, nonatomic) float momentumScale;
+
+/*! @property   usesNestrovMomentum
+    @abstract   A boolean that specifies whether to apply nesterov momentum or not.
+    @discussion The default is false.
+ */
+@property (readonly, nonatomic) BOOL usesNestrovMomentum;
+
+/*! @abstract   Create a MLCSGDOptimizer object with defaults
+    @return     A new MLCSGDOptimizer object.
+ */
++ (instancetype)optimizerWithDescriptor:(MLCOptimizerDescriptor *)optimizerDescriptor
+  NS_SWIFT_NAME(init(descriptor:));
+
+/*! @abstract   Create a MLCSGDOptimizer object
+    @param      optimizerDescriptor    The optimizer descriptor object
+    @param      momentumScale                 The momentum scale
+    @param      usesNestrovMomentum      A boolean to enable / disable nesterov momentum
+    @return     A new MLCSGDOptimizer object.
+ */
++ (instancetype)optimizerWithDescriptor:(MLCOptimizerDescriptor *)optimizerDescriptor
+                          momentumScale:(float)momentumScale
+                    usesNestrovMomentum:(BOOL)usesNestrovMomentum;
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCSliceLayer.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCSliceLayer.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCSliceLayer.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCSliceLayer.h	2020-06-18 10:47:02.000000000 -0400
@@ -0,0 +1,37 @@
+//
+//  MLCSliceLayer.h
+//  MLCompute
+//
+//  Copyright © 2019 Apple. All rights reserved.
+//
+
+#import <Foundation/Foundation.h>
+#import <MLCompute/MLCLayer.h>
+#import <MLCompute/MLCMatMulDescriptor.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+/*! @abstract   Slice layer is used to slice a given source.
+ *  @discussion Slicing should not decrease the tensor dimension.
+ *  The start, end and stride vectors must be of the same size equal to the source tensor dimension. Only positive stride is supported.
+ */
+MLCOMPUTE_CLASS_AVAILABLE_STARTING(macos(10.16), ios(14.0), tvos(14.0))
+@interface MLCSliceLayer : MLCLayer
+
+@property (readonly, nonatomic, copy) NSArray<NSNumber *> *start NS_REFINED_FOR_SWIFT;
+@property (readonly, nonatomic, copy) NSArray<NSNumber *> *end NS_REFINED_FOR_SWIFT;
+@property (readonly, nonatomic, copy, nullable) NSArray<NSNumber *> *stride NS_REFINED_FOR_SWIFT;
+
+/*!
+ @abstract Create a slice layer
+ @param    stride If set to nil, it will be set to 1.
+ @return   A new layer for slicing tensors.
+ */
++ (instancetype _Nullable)sliceLayerWithStart:(NSArray<NSNumber *> *)start
+                                          end:(NSArray<NSNumber *> *)end
+                                       stride:(NSArray<NSNumber *> * _Nullable)stride
+   NS_REFINED_FOR_SWIFT;
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCSoftmaxLayer.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCSoftmaxLayer.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCSoftmaxLayer.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCSoftmaxLayer.h	2020-06-18 10:47:03.000000000 -0400
@@ -0,0 +1,51 @@
+//
+//  MLCSoftmaxLayer.h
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
+/*! @class      MLCSoftmaxLayer
+    @abstract   A softmax layer
+ */
+MLCOMPUTE_CLASS_AVAILABLE_STARTING(macos(10.16), ios(14.0), tvos(14.0))
+@interface MLCSoftmaxLayer : MLCLayer
+
+/*! @property   operation
+    @abstract   The softmax operation.  Supported values are softmax and log softmax.
+ */
+@property (readonly, nonatomic) MLCSoftmaxOperation operation;
+
+/*! @property   dimension
+    @abstract   The  dimension over which softmax operation should be performed
+ */
+@property (readonly, nonatomic) NSUInteger dimension;
+
+/*! @abstract   Create a softmax layer
+    @param      operation  The softmax operation
+    @return     A new softmax layer
+ */
++ (instancetype)layerWithOperation:(MLCSoftmaxOperation)operation;
+
+/*! @abstract   Create a softmax layer
+    @param      operation  The softmax operation
+    @param      dimension  The  dimension over which softmax operation should be performed
+    @return     A new softmax layer
+ */
++ (instancetype)layerWithOperation:(MLCSoftmaxOperation)operation
+                         dimension:(NSUInteger)dimension;
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCSplitLayer.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCSplitLayer.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCSplitLayer.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCSplitLayer.h	2020-06-18 10:47:03.000000000 -0400
@@ -0,0 +1,61 @@
+//
+//  MLCSplitLayer.h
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
+/*! @class      MLCSplitLayer
+    @abstract   A split layer
+ */
+MLCOMPUTE_CLASS_AVAILABLE_STARTING(macos(10.16), ios(14.0), tvos(14.0))
+@interface MLCSplitLayer : MLCLayer
+
+/*! @property   dimension
+    @abstract   The dimension (or axis) along which to split tensor
+ */
+@property(readonly, nonatomic) NSUInteger dimension;
+
+/*! @property   splitCount
+    @abstract   The number of splits.
+    @discussion The tensor will be split into equally sized chunks.  The last chunk may be smaller in size.
+ */
+@property(readonly, nonatomic) NSUInteger splitCount;
+
+/*! @property   splitSectionLengths
+    @abstract   Lengths of each split section.
+    @discussion The tensor will be split into chunks along dimensions with sizes given in \p splitSectionLengths .
+ */
+@property(readonly, nonatomic, nullable, copy) NSArray<NSNumber *> *splitSectionLengths NS_REFINED_FOR_SWIFT;
+
+/*! @abstract   Create a split layer
+    @param      splitCount  The number of splits.
+    @param      dimension   The dimension along which the tensor should be split.
+    @return     A new split layer
+*/
++ (instancetype)layerWithSplitCount:(NSUInteger)splitCount
+                          dimension:(NSUInteger)dimension;
+
+/*! @abstract   Create a split layer
+    @param      splitSectionLengths   Lengths of each split section.
+    @param      dimension             The dimension along which the tensor should be split.
+    @return     A new split layer
+*/
++ (instancetype)layerWithSplitSectionLengths:(NSArray<NSNumber *> *)splitSectionLengths
+                                   dimension:(NSUInteger)dimension
+    NS_REFINED_FOR_SWIFT;
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCTensor.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCTensor.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCTensor.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCTensor.h	2020-06-18 10:47:02.000000000 -0400
@@ -0,0 +1,347 @@
+//
+//  MLCTensor.h
+//  MLCompute
+//
+//  Copyright © 2019 Apple. All rights reserved.
+//
+
+#import <Foundation/Foundation.h>
+
+#import <MLCompute/MLCDefines.h>
+#import <MLCompute/MLCTypes.h>
+
+@class MLCDevice;
+@class MLCTensorDescriptor;
+@class MLCTensorData;
+
+NS_ASSUME_NONNULL_BEGIN
+
+/*! @class      MLCTensor
+    @discussion A tensor object
+ */
+MLCOMPUTE_CLASS_AVAILABLE_STARTING(macos(10.16), ios(14.0), tvos(14.0))
+@interface MLCTensor : NSObject<NSCopying>
+
+/*! @property   tensorID
+    @abstract   The tensor ID
+    @discussion A unique number to identify each tensor.  Assigned when the tensor is created.
+ */
+@property (readonly, nonatomic) NSUInteger tensorID;
+
+/*! @property   descriptor
+    @abstract   The tensor descriptor
+ */
+@property (readonly, nonatomic, copy) MLCTensorDescriptor *descriptor;
+
+/*! @property   data
+    @abstract   The tensor data
+*/
+@property (readonly, nonatomic, nullable, retain) NSData *data;
+
+/*! @property   label
+    @abstract   A string to help identify this object.
+ */
+@property (readwrite, nonatomic, copy) NSString *label;
+
+/*! @property   device
+    @abstract   The device associated with this tensor.
+ */
+@property (readonly, nonatomic, nullable, retain) MLCDevice *device;
+
+/*! @property   optimizer buffers to use if tensor is used as a parameter
+    @abstract   These are the host side optimizer (momentum and velocity) buffers which developers can query and initialize
+ */
+@property (readonly, nonatomic, retain) NSArray<MLCTensorData *> *optimizerData;
+
+
++ (instancetype)new NS_UNAVAILABLE;
+- (instancetype)init NS_UNAVAILABLE;
+
+/*
+ * create a tensor with or without data.
+ * for example, for weights used by convolution or mean, variance, beta, and gamma parameters
+ * with batch normalization will create a tensor with data.
+ */
+
+/*! @abstract   Create a MLCTensor object
+    @discussion Create a tensor object without any data
+    @return     A new MLCTensorData object
+ */
++ (instancetype)tensorWithDescriptor:(MLCTensorDescriptor *)tensorDescriptor;
+
+/*! @abstract   Create a MLCTensor object
+    @discussion Create a tensor object initialized with a random initializer such as Glorot Uniform.
+    @param      tensorDescriptor              The tensor descriptor
+    @param      randomInitializerType   The random initializer type
+    @return     A new MLCTensorData object
+ */
++ (instancetype)tensorWithDescriptor:(MLCTensorDescriptor *)tensorDescriptor
+               randomInitializerType:(MLCRandomInitializerType)randomInitializerType;
+
+
+/*! @abstract   Create a MLCTensor object
+    @discussion Create a tensor object with a MLCTensorData object that specifies the tensor data buffer
+    @param      tensorDescriptor              The tensor descriptor
+    @param      data                                         The random initializer type
+    @return     A new MLCTensorData object
+ */
++ (instancetype)tensorWithDescriptor:(MLCTensorDescriptor *)tensorDescriptor
+                                data:(MLCTensorData *)data;
+
+#pragma mark - Convenience Methods
+
+/*! @abstract   Create a MLCTensor object
+    @discussion Create a tensor object without any data.  The tensor data type is MLCDataTypeFloat32.
+    @param      shape                           The tensor shape
+    @return     A new MLCTensorData object
+ */
++ (instancetype)tensorWithShape:(NSArray<NSNumber *> *)shape
+    NS_REFINED_FOR_SWIFT;
+
+/*! @abstract   Create a MLCTensor object
+    @discussion Create a tensor object initialized with a random initializer such as Glorot Uniform.
+                The tensor data type is MLCDataTypeFloat32
+    @param      shape                                       The tensor shape
+    @param      randomInitializerType   The random initializer type
+    @return     A new MLCTensorData object
+ */
++ (instancetype)tensorWithShape:(NSArray<NSNumber *> *)shape
+          randomInitializerType:(MLCRandomInitializerType)randomInitializerType
+    NS_REFINED_FOR_SWIFT;
+
+/*! @abstract   Create a MLCTensor object
+    @discussion Create a tensor object without any data
+    @param      shape                           The tensor shape
+    @param      dataType                    The tensor data type
+    @return     A new MLCTensorData object
+ */
++ (instancetype)tensorWithShape:(NSArray<NSNumber *> *)shape
+                       dataType:(MLCDataType)dataType
+    NS_REFINED_FOR_SWIFT;
+
+/*! @abstract   Create a MLCTensor object
+    @discussion Create a tensor object with data
+    @param      shape                           The tensor shape
+    @param      data                             The tensor data
+    @param      dataType                    The tensor data type
+    @return     A new MLCTensorData object
+ */
++ (instancetype)tensorWithShape:(NSArray<NSNumber *> *)shape
+                           data:(MLCTensorData *)data
+                       dataType:(MLCDataType)dataType
+    NS_REFINED_FOR_SWIFT;
+
+/*! @abstract   Create a MLCTensor  object
+    @discussion Create a NCHW tensor object with tensor data type = MLCDataTypeFloat32
+    @param      width                           The tensor width
+    @param      height                         The tensor height
+    @param      featureChannelCount     Number of feature channels
+    @param      batchSize                  The tensor batch size
+    @return     A new MLCTensorData object
+ */
++ (instancetype)tensorWithWidth:(NSUInteger)width
+                         height:(NSUInteger)height
+            featureChannelCount:(NSUInteger)featureChannelCount
+                      batchSize:(NSUInteger)batchSize;
+
+/*! @abstract   Create a MLCTensor  object
+    @discussion Create a NCHW tensor object initialized with a scalar value
+    @param      width                           The tensor width
+    @param      height                         The tensor height
+    @param      featureChannelCount     Number of feature channels
+    @param      batchSize                  The tensor batch size
+    @param      fillWithData           The scalar value to initialize the tensor data with
+    @param      dataType                    The tensor data type
+    @return     A new MLCTensorData object
+ */
++ (instancetype)tensorWithWidth:(NSUInteger)width
+                         height:(NSUInteger)height
+            featureChannelCount:(NSUInteger)featureChannelCount
+                      batchSize:(NSUInteger)batchSize
+                   fillWithData:(float)fillWithData
+                       dataType:(MLCDataType)dataType;
+
+/*! @abstract   Create a MLCTensor  object
+    @discussion Create a NCHW tensor object initialized with a random initializer type.
+                The tensor data type is MLCDataTypeFloat32
+    @param      width                                      The tensor width
+    @param      height                                    The tensor height
+    @param      featureChannelCount                Number of feature channels
+    @param      batchSize                              The tensor batch size
+    @param      randomInitializerType   The random initializer type
+    @return     A new MLCTensorData object
+ */
++ (instancetype)tensorWithWidth:(NSUInteger)width
+                         height:(NSUInteger)height
+            featureChannelCount:(NSUInteger)featureChannelCount
+                      batchSize:(NSUInteger)batchSize
+          randomInitializerType:(MLCRandomInitializerType)randomInitializerType;
+
+/*! @abstract   Create a MLCTensor  object
+    @discussion Create a NCHW tensor object with a tensor data object
+                The tensor data type is MLCDataTypeFloat32.
+    @param      width                           The tensor width
+    @param      height                         The tensor height
+    @param      featureChannelCount     Number of feature channels
+    @param      batchSize                  The tensor batch size
+    @param      data                             The tensor data
+    @return     A new MLCTensorData object
+ */
++ (instancetype)tensorWithWidth:(NSUInteger)width
+                         height:(NSUInteger)height
+            featureChannelCount:(NSUInteger)featureChannelCount
+                      batchSize:(NSUInteger)batchSize
+                           data:(MLCTensorData *)data;
+
+/*! @abstract   Create a MLCTensor  object
+    @discussion Create a NCHW tensor object with a tensor data object
+                The tensor data type is MLCDataTypeFloat32.
+    @param      width                           The tensor width
+    @param      height                         The tensor height
+    @param      featureChannelCount     Number of feature channels
+    @param      batchSize                  The tensor batch size
+    @param      data                             The tensor data
+    @param      dataType                    The tensor data type
+    @return     A new MLCTensorData object
+ */
++ (instancetype)tensorWithWidth:(NSUInteger)width
+                         height:(NSUInteger)height
+            featureChannelCount:(NSUInteger)featureChannelCount
+                      batchSize:(NSUInteger)batchSize
+                           data:(MLCTensorData *)data
+                       dataType:(MLCDataType)dataType;
+
+/*! @abstract   Create a MLCTensor  object
+    @discussion Create a tensor typically used by a recurrent layer
+                The tensor data type is MLCDataTypeFloat32.
+    @param      sequenceLength       The length of sequences stored in the tensor
+    @param      featureChannelCount     Number of feature channels
+    @param      batchSize                  The tensor batch size
+    @return     A new MLCTensorData object
+ */
++ (instancetype)tensorWithSequenceLength:(NSUInteger)sequenceLength
+                     featureChannelCount:(NSUInteger)featureChannelCount
+                               batchSize:(NSUInteger)batchSize;
+
+
+/*! @abstract   Create a MLCTensor  object
+    @discussion Create a tensor typically used by a recurrent layer
+                The tensor data type is MLCDataTypeFloat32.
+    @param      sequenceLength                   The length of sequences stored in the tensor
+    @param      featureChannelCount                 Number of feature channels
+    @param      batchSize                              The tensor batch size
+    @param      randomInitializerType   The random initializer type
+    @return     A new MLCTensorData object
+ */
++ (instancetype)tensorWithSequenceLength:(NSUInteger)sequenceLength
+                     featureChannelCount:(NSUInteger)featureChannelCount
+                               batchSize:(NSUInteger)batchSize
+                   randomInitializerType:(MLCRandomInitializerType)randomInitializerType;
+
+/*! @abstract   Create a MLCTensor  object
+    @discussion Create a tensor typically used by a recurrent layer
+                The tensor data type is MLCDataTypeFloat32.
+    @param      sequenceLength       The length of sequences stored in the tensor
+    @param      featureChannelCount     Number of feature channels
+    @param      batchSize                  The tensor batch size
+    @param      data                             The tensor data
+    @return     A new MLCTensorData object
+ */
++ (instancetype)tensorWithSequenceLength:(NSUInteger)sequenceLength
+                     featureChannelCount:(NSUInteger)featureChannelCount
+                               batchSize:(NSUInteger)batchSize
+                                    data:(MLCTensorData * _Nullable)data;
+
+
+/*! @abstract   Create a MLCTensor  object
+    @discussion Create a tensor of variable length sequences typically used by a recurrent layer
+                The tensor data type is MLCDataTypeFloat32.
+    @param      sequenceLengths                 An array of sequence lengths
+    @param      sortedSequences                 A flag to indicate if the sequence lengths are sorted.  If yes, they must be sorted in descending order
+    @param      featureChannelCount                 Number of feature channels
+    @param      batchSize                              The tensor batch size
+    @param      randomInitializerType   The random initializer type
+    @return     A new MLCTensorData object
+ */
++ (instancetype _Nullable)tensorWithSequenceLengths:(NSArray<NSNumber *> *)sequenceLengths
+                                    sortedSequences:(BOOL)sortedSequences
+                                featureChannelCount:(NSUInteger)featureChannelCount
+                                          batchSize:(NSUInteger)batchSize
+                              randomInitializerType:(MLCRandomInitializerType)randomInitializerType
+    NS_REFINED_FOR_SWIFT;
+
+/*! @abstract   Create a MLCTensor  object
+    @discussion Create a tensor of variable length sequences typically used by a recurrent layer
+                The tensor data type is MLCDataTypeFloat32.
+    @param      sequenceLengths     An array of sequence lengths
+    @param      sortedSequences     A flag to indicate if the sequence lengths are sorted.  If yes, they must be sorted in descending order
+    @param      featureChannelCount     Number of feature channels
+    @param      batchSize                  The tensor batch size
+    @param      data                             The tensor data
+    @return     A new MLCTensorData object
+ */
++ (instancetype _Nullable)tensorWithSequenceLengths:(NSArray<NSNumber *> *)sequenceLengths
+                                    sortedSequences:(BOOL)sortedSequences
+                                featureChannelCount:(NSUInteger)featureChannelCount
+                                          batchSize:(NSUInteger)batchSize
+                                               data:(MLCTensorData * _Nullable)data
+    NS_REFINED_FOR_SWIFT;
+
+
+/*! @abstract   Check a tensor for NaN or INF values
+    @return     Returns YES if a NaN or INF is found; otherwise returns NO
+ */
+@property (readonly, nonatomic) BOOL hasValidNumerics;
+
+
+/*! @abstract   Specify the host side optimizer buffers to use
+    @discussion These spcify the momentum, velocity vectors that will be used by the optimizer
+                The developer can specify these buffers.  If not, MLCompute will allocate them
+                This need to saved/restored by the developer in order to continue training from a checkpoint
+    @param optimizerData    The user specified buffers
+    @return     Returns YES if success, NO if there is a failure.
+ */
+- (BOOL)optimizerData:(NSArray<MLCTensorData *> *)optimizerData;
+
+
+/*! @abstract   Synchronize the data in host memory.
+    @discussion Synchronize the data in host memory i.e. tensor.data with latest contents in device memory
+                This should only be called once the graph that this tensor is used with has finished execution;
+                Otherwise the results in device memory may not be up to date.
+                NOTE:  This method should not be called from a completion callback when device is the GPU.
+    @return     Returns YES if success, NO if there is a failure to synchronize
+ */
+- (BOOL)synchronizeData;
+
+
+/*! @abstract   Copy tensor data from device memory to user specified memory
+    @discussion Before copying tensor data from device memory, one may need to synchronize the device memory for example
+                when device is the GPU.  The synchronizeWithDevice argumet can be set appropraitely to indicate this.
+                For CPU this is ignored.  If the tensor has been specified in outputs of a graph using addOutputs,
+                synchronizeWithDevice should be set to NO.
+                NOTE:  This method should only be called once the graph that this tensor is used with has finished execution;
+                Otherwise the results in device memory may not be up to date.  synchronizeWithDevice must be set to NO
+                when this method is called from a completion callback for GPU.
+    @param bytes                                     The user specified data in which to copy
+    @param length                                   The size in bytes to copy
+    @param synchronizeWithDevice  Whether to synchronize device memory if device is GPU
+    @return     Returns YES if success, NO if there is a failure to synchronize
+ */
+- (BOOL)copyDataFromDeviceMemoryToBytes:(void *)bytes
+                                 length:(NSUInteger)length
+                  synchronizeWithDevice:(BOOL)synchronizeWithDevice;
+
+/*! @abstract   Associates the given data to the tensor. If the device is GPU, also copies the data to the device memory.
+                Returns true if the data is successfully associated with the tensor and copied to the device.
+    @discussion The caller must guarantee the lifetime of the underlying memory of \p data for the entirety of the tensor's
+                lifetime.
+    @param      data             The data to associated with the tensor
+    @param      device           The compute device
+    @return     A Boolean value indicating whether the data is successfully associated with the tensor and copied to the device.
+*/
+- (BOOL)bindAndWriteData:(MLCTensorData *)data
+                toDevice:(MLCDevice *)device;
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCTensorData.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCTensorData.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCTensorData.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCTensorData.h	2020-06-18 10:47:03.000000000 -0400
@@ -0,0 +1,52 @@
+//
+//  MLCTensorData.h
+//  MLCompute
+//
+//  Copyright © 2020 Apple. All rights reserved.
+//
+
+#import <Foundation/Foundation.h>
+#import <MLCompute/MLCDefines.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+/*! @class      MLCTensorData
+    @discussion An object to encapsulate memory to be used as tensor data
+ */
+MLCOMPUTE_CLASS_AVAILABLE_STARTING(macos(10.16), ios(14.0), tvos(14.0))
+@interface MLCTensorData : NSObject
+
+/*! @property   bytes
+    @abstract   Pointer to memory that contains or will be used for tensor data
+ */
+@property (readonly, nonatomic) void *bytes;
+
+/*! @property   length
+    @abstract   The size in bytes of the tensor data
+ */
+@property (readonly, nonatomic) NSUInteger length;
+
++ (instancetype)new NS_UNAVAILABLE;
+- (instancetype)init NS_UNAVAILABLE;
+
+/*! @abstract   Creates a data object that holds a given number of bytes from a given buffer.
+    @note       The returned object will not take ownership of the \p bytes pointer and thus will not free it on deallocation.
+    @param      bytes   A buffer containing data for the new object.
+    @param      length  The number of bytes to hold from \p bytes. This value must not exceed the length of \p bytes.
+    @return     A new \p MLCTensorData object.
+ */
++ (instancetype)dataWithBytesNoCopy:(void *)bytes
+                             length:(NSUInteger)length;
+
+/*! @abstract   Creates a data object that holds a given number of bytes from a given buffer.
+    @note       The returned object will not take ownership of the \p bytes pointer and thus will not free it on deallocation. The underlying bytes in the return object should not be mutated.
+    @param      bytes   A buffer containing data for the new object.
+    @param      length  The number of bytes to hold from \p bytes. This value must not exceed the length of \p bytes.
+    @return     A new \p MLCTensorData object.
+ */
++ (instancetype)dataWithImmutableBytesNoCopy:(const void *)bytes
+                                      length:(NSUInteger)length;
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCTensorDescriptor.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCTensorDescriptor.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCTensorDescriptor.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCTensorDescriptor.h	2020-06-18 10:43:06.000000000 -0400
@@ -0,0 +1,162 @@
+//
+//  MLCTensorDescriptor.h
+//  MLCompute
+//
+//  Copyright © 2019 Apple. All rights reserved.
+//
+
+#import <Foundation/Foundation.h>
+
+#import <MLCompute/MLCDefines.h>
+#import <MLCompute/MLCTypes.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+/*! @class      MLCTensorDescriptor
+    @discussion The MLCTensorDescriptor specifies a tensor descriptor.
+ */
+MLCOMPUTE_CLASS_AVAILABLE_STARTING(macos(10.16), ios(14.0), tvos(14.0))
+@interface MLCTensorDescriptor : NSObject <NSCopying>
+
+/*! @property   dataType
+    @abstract   The tensor data type.  The default is MLCDataTypeFloat32.
+ */
+@property (readonly, nonatomic) MLCDataType dataType;
+
+/*! @property   dimensionCount
+    @abstract   The number of dimensions in the tensor
+ */
+@property (readonly, nonatomic) NSUInteger dimensionCount;
+
+/*! @property   shape
+    @abstract   The size in each dimension
+ */
+@property (readonly, nonatomic, copy) NSArray<NSNumber *> *shape NS_REFINED_FOR_SWIFT;
+
+/*! @property   stride
+    @abstract   The stride in bytes in each dimension
+ */
+@property (readonly, nonatomic, copy) NSArray<NSNumber *> *stride NS_REFINED_FOR_SWIFT;
+
+/*! @property   tensorAllocationSizeInBytes
+    @abstract   The allocation size in bytes for a tensor.
+ */
+@property (readonly, nonatomic) NSUInteger tensorAllocationSizeInBytes;
+
+/*! @property   sequenceLengths
+    @abstract   TODO
+ */
+@property (readonly, nonatomic, nullable, copy) NSArray<NSNumber *> *sequenceLengths NS_REFINED_FOR_SWIFT;
+
+/*! @property   sortedSequences
+    @abstract   Specifies whether the sequences are sorted or not.
+ */
+@property (readonly, nonatomic) BOOL sortedSequences;
+
+/*! @property   batchSizePerSequenceStep
+    @abstract   The batch size for each sequence
+    @discussion We populate this only when sequenceLengths is valid. The length of this array should be
+                the maximum sequence length in sequenceLengths (i.e sequenceLengths[0]).
+ */
+@property (readonly, nonatomic, nullable, copy) NSArray<NSNumber *> *batchSizePerSequenceStep NS_REFINED_FOR_SWIFT;
+
++ (instancetype)new NS_UNAVAILABLE;
+- (instancetype)init NS_UNAVAILABLE;
+
+/*! @property   maxTensorDimensions
+    @abstract   The maximum number of tensor dimensions supported
+ */
+@property (class, nonatomic, readonly) NSUInteger maxTensorDimensions;
+
+/*! @abstract   Create a MLCTensorDescriptor object
+    @param      shape       The tensor shape
+    @param      dataType    The tensor data type
+    @return     A new MLCTensorDescriptor object or nil if failure.
+ */
++ (instancetype _Nullable)descriptorWithShape:(NSArray<NSNumber *> *)shape
+                                     dataType:(MLCDataType)dataType
+    NS_REFINED_FOR_SWIFT;
+
+/*! @abstract   Create a MLCTensorDescriptor object
+    @param      shape              The tensor shape
+    @param      sequenceLengths    The sequence lengths in tensor
+    @param      sortedSequences    A boolean to indicate whether sequences are sorted
+    @param      dataType           The tensor data type
+    @return     A new MLCTensorDescriptor object or nil if failure.
+    @discussion This method is provided as an easy to use API to create sequence tensors used by recurrent layers.
+ */
++ (instancetype _Nullable)descriptorWithShape:(NSArray<NSNumber *> *)shape
+                              sequenceLengths:(NSArray<NSNumber *> *)sequenceLengths
+                              sortedSequences:(BOOL)sortedSequences
+                                     dataType:(MLCDataType)dataType
+    NS_REFINED_FOR_SWIFT;
+
+/*! @abstract   Create a MLCTensorDescriptor object
+    @param      width              The tensor width
+    @param      height             The tensor height
+    @param      featureChannels    The number of feature channels
+    @param      batchSize          The batch size
+    @return     A new MLCTensorDescriptor object or nil if failure.
+    @discussion This method is provided as an easy to use API to create [NCHW] tensors used by convolutional layers.
+*/
++ (instancetype _Nullable)descriptorWithWidth:(NSUInteger)width
+                                       height:(NSUInteger)height
+                          featureChannelCount:(NSUInteger)featureChannels
+                                    batchSize:(NSUInteger)batchSize;
+
+/*! @abstract   Create a MLCTensorDescriptor object
+    @param      width              The tensor width
+    @param      height             The tensor height
+    @param      featureChannelCount    The number of feature channels
+    @param      batchSize          The batch size
+    @param      dataType           The tensor data type
+    @return     A new MLCTensorDescriptor object or nil if failure.
+    @discussion This method is provided as an easy to use API to create [NCHW] tensors used by convolutional layers.
+ */
++ (instancetype _Nullable)descriptorWithWidth:(NSUInteger)width
+                                       height:(NSUInteger)height
+                          featureChannelCount:(NSUInteger)featureChannelCount
+                                    batchSize:(NSUInteger)batchSize
+                                     dataType:(MLCDataType)dataType;
+
+/*! @abstract   Create a MLCTensorDescriptor object
+    @param      width                                      The tensor width
+    @param      height                                    The tensor height
+    @param      inputFeatureChannelCount     The number of input feature channels
+    @param      outputFeatureChannelCount   The number of output feature channels
+    @param      dataType                                The tensor data type
+    @return     A new MLCTensorDescriptor object or nil if failure.
+    @discussion This method is provided as an easy to use API to create a weight tensor.
+ */
++ (instancetype _Nullable)convolutionWeightsDescriptorWithWidth:(NSUInteger)width
+                                                         height:(NSUInteger)height
+                                       inputFeatureChannelCount:(NSUInteger)inputFeatureChannelCount
+                                      outputFeatureChannelCount:(NSUInteger)outputFeatureChannelCount
+                                                       dataType:(MLCDataType)dataType
+    NS_SWIFT_NAME(init(convolutionWeightsWithWidth:height:inputFeatureChannelCount:outputFeatureChannelCount:dataType:));
+
+/*! @abstract   Create a MLCTensorDescriptor object
+    @param      inputFeatureChannelCount     The number of input feature channels
+    @param      outputFeatureChannelCount   The number of output feature channels
+    @param      dataType                                The tensor data type
+    @return     A new MLCTensorDescriptor object or nil if failure.
+    @discussion This method is provided as an easy to use API to create a weight tensor for a kernel of size 1.
+ */
++ (instancetype _Nullable)convolutionWeightsDescriptorWithInputFeatureChannelCount:(NSUInteger)inputFeatureChannelCount
+                                                         outputFeatureChannelCount:(NSUInteger)outputFeatureChannelCount
+                                                                          dataType:(MLCDataType)dataType
+    NS_SWIFT_NAME(init(convolutionWeightsWithInputFeatureChannelCount:outputFeatureChannelCount:dataType:));
+
+/*! @abstract   Create a MLCTensorDescriptor object
+    @param      featureChannelCount     The number of input feature channels
+    @param      dataType                     The tensor data type
+    @return     A new MLCTensorDescriptor object or nil if failure.
+    @discussion This method is provided as an easy to use API to create a bias tensor.
+ */
++ (instancetype _Nullable)convolutionBiasesDescriptorWithFeatureChannelCount:(NSUInteger)featureChannelCount
+                                                                    dataType:(MLCDataType)dataType
+    NS_SWIFT_NAME(init(convolutionBiasesWithFeatureChannelCount:dataType:));
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCTensorParameter.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCTensorParameter.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCTensorParameter.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCTensorParameter.h	2020-06-18 10:47:02.000000000 -0400
@@ -0,0 +1,53 @@
+//
+//  MLCTensorParameter.h
+//  MLCompute
+//
+//  Copyright © 2019 Apple. All rights reserved.
+//
+
+#import <Foundation/Foundation.h>
+
+#import <MLCompute/MLCDefines.h>
+#import <MLCompute/MLCTypes.h>
+
+@class MLCTensor;
+
+NS_ASSUME_NONNULL_BEGIN
+
+/*! @class      MLCTensorParameter
+    @discussion A tensor parameter object.  This is used to describe input tensors that are updated by the optimizer during training.
+ */
+MLCOMPUTE_CLASS_AVAILABLE_STARTING(macos(10.16), ios(14.0), tvos(14.0))
+@interface MLCTensorParameter : NSObject
+
+/*! @property   tensor
+    @abstract   The underlying tensor
+ */
+@property (readonly, nonatomic, retain) MLCTensor *tensor;
+
+/*! @property   isUpdatable
+    @abstract   Specifies whether this tensor parameter is updatable
+ */
+@property (readwrite, nonatomic) BOOL isUpdatable;
+
++ (instancetype)new NS_UNAVAILABLE;
+- (instancetype)init NS_UNAVAILABLE;
+
+/*! @abstract   Create a tensor parameter
+    @param      tensor            The unedrlying tensor
+    @return     A new tensor parameter object
+ */
++ (instancetype)parameterWithTensor:(MLCTensor *)tensor;
+
+/*! @abstract   Create a tensor parameter
+    @param      tensor            The unedrlying tensor
+    @param      optimizerData   The optimizer data needed for this input tensor
+    @return     A new tensor parameter object
+ */
++ (instancetype)parameterWithTensor:(MLCTensor *)tensor
+                      optimizerData:(NSArray<MLCTensorData *> * _Nullable)optimizerData;
+@end
+
+NS_ASSUME_NONNULL_END
+
+
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCTrainingGraph.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCTrainingGraph.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCTrainingGraph.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCTrainingGraph.h	2020-06-18 10:47:03.000000000 -0400
@@ -0,0 +1,283 @@
+//
+//  MLCTrainingGraph.h
+//  MLCompute
+//
+//  Copyright © 2019 Apple. All rights reserved.
+//
+
+#import <Foundation/Foundation.h>
+
+#import <MLCompute/MLCDefines.h>
+#import <MLCompute/MLCTypes.h>
+
+@class MLCTensor;
+@class MLCTensorParameter;
+@class MLCLayer;
+@class MLCDevice;
+@class MLCOptimizer;
+@class MLCGraph;
+@class MLCTensorData;
+
+NS_ASSUME_NONNULL_BEGIN
+
+/*! @class      MLCTrainingGraph
+    @discussion A training graph created from one or more MLCGraph objects
+                plus additional layers added directly to the training graph.
+ */
+MLCOMPUTE_CLASS_AVAILABLE_STARTING(macos(10.16), ios(14.0), tvos(14.0))
+@interface MLCTrainingGraph : MLCGraph
+
+/*! @property   optimizer
+    @abstract   The optimizer to be used with the training graph
+ */
+@property (readonly, nonatomic, nullable, retain) MLCOptimizer *optimizer;
+
+/*! @property   The device memory size used by the training graph
+    @abstract   Returns the total size in bytes of device memory used for all intermediate tensors
+                for forward, gradient passes and optimizer update for all layers in the training graph.
+    @return     A NSUInteger value
+ */
+@property (readonly, nonatomic) NSUInteger   deviceMemorySize;
+
+/*! @abstract   Create a training graph
+    @param      graphObjects    The layers from these graph objects will be added to the training graph
+    @param      lossLayer           The loss layer to use.  The loss layer can also be added to the training graph
+                              using nodeWithLayer:sources:lossLabels
+    @param      optimizer           The optimizer to use
+    @return     A new training graph object
+ */
++ (instancetype)trainingGraphWithGraphObjects:(NSArray<MLCGraph *> *)graphObjects
+                                    lossLayer:(MLCLayer * _Nullable)lossLayer
+                                    optimizer:(MLCOptimizer * _Nullable)optimizer;
+
+/*! @abstract   Add the list of inputs to the training graph
+    @param      inputs           The inputs
+    @param      lossLabels  The loss label inputs
+    @return     A boolean indicating success or failure
+ */
+- (BOOL)addInputs:(NSDictionary<NSString *, MLCTensor *> *)inputs
+       lossLabels:(NSDictionary<NSString *, MLCTensor *> * _Nullable)lossLabels;
+
+/*! @abstract   Add the list of inputs to the training graph
+    @discussion Each input, loss label or label weights tensor is identified by a NSString.
+                When the training graph is executed, this NSString is used to identify which data object
+                should be as input data for each tensor whose device memory needs to be updated
+                before the graph is executed.
+    @param      inputs                        The inputs
+    @param      lossLabels               The loss label inputs
+    @param      lossLabelWeights  The loss label weights
+    @return     A boolean indicating success or failure
+ */
+- (BOOL)addInputs:(NSDictionary<NSString *, MLCTensor *> *)inputs
+       lossLabels:(NSDictionary<NSString *, MLCTensor *> * _Nullable)lossLabels
+ lossLabelWeights:(NSDictionary<NSString *, MLCTensor *> * _Nullable)lossLabelWeights;
+
+/*! @abstract   Add the list of outputs to the training graph
+    @param      outputs           The outputs
+    @return     A boolean indicating success or failure
+ */
+- (BOOL)addOutputs:(NSDictionary<NSString *, MLCTensor *> *)outputs;
+
+/*! @abstract   Add the list of tensors whose contributions are not to be taken when computing gradients during gradient pass
+    @param      tensors           The list of tensors
+    @return     A boolean indicating success or failure
+ */
+- (BOOL)stopGradientForTensors:(NSArray<MLCTensor *> *)tensors;
+
+/*! @abstract   Compile the training graph for a device.
+    @param      options     The compiler options to use when compiling the training graph
+    @param      device       The MLCDevice object
+    @return     A boolean indicating success or failure
+ */
+- (BOOL)compileWithOptions:(MLCGraphCompilationOptions)options
+                    device:(MLCDevice *)device;
+
+/*! @abstract   Compile the optimizer to be used with a training graph.
+    @discussion Typically the optimizer to be used with a training graph is specifed when the training graph is created using
+                trainingGraphWithGraphObjects:lossLayer:optimizer.  The optimizer will be compiled in when compileWithOptions:device
+                is called if an optimizer is specified with the training graph.  In the case where the optimizer to be used is not known
+                when the graph is created or compiled, this method can be used to associate and compile a training graph with an optimizer.
+    @param      optimizer       The MLCOptimizer object
+    @return     A boolean indicating success or failure
+ */
+- (BOOL)compileOptimizer:(MLCOptimizer *)optimizer;
+
+/*! @abstract   Link mutiple training graphs
+    @discussion This is used to link subsequent training graphs with first training sub-graph.
+                This method should be used when we have tensors shared by one or more layers in multiple sub-graphs
+    @param      graphs       The list of training graphs to link
+    @return     A boolean indicating success or failure
+ */
+- (BOOL)linkWithGraphs:(NSArray<MLCTrainingGraph *> * _Nullable)graphs;
+
+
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
+/*! @abstract   Get the source gradient tensors for a layer in the training graph
+    @param      layer   A layer in the training graph
+    @return     A list of tensors
+ */
+- (NSArray<MLCTensor *> *)sourceGradientTensorsForLayer:(MLCLayer *)layer;
+
+/*! @abstract   Get the result gradient tensors for a layer in the training graph
+    @param      layer   A layer in the training graph
+    @return     A list of tensors
+ */
+- (NSArray<MLCTensor *> *)resultGradientTensorsForLayer:(MLCLayer *)layer;
+
+/*! @abstract   Get the gradient data for a trainable parameter associated with a layer
+    @discussion This can be used to get the gradient data for weights or biases parameters associated with a convolution,
+                fully connected or convolution transpose layer
+    @param      parameter   The updatable parameter associated with the layer
+    @param      layer   A layer in the training graph.  Must be one of the following:
+                      - MLCConvolutionLayer
+                      - MLCFullyConnectedLayer
+                      - MLCBatchNormalizationLayer
+                      - MLCInstanceNormalizationLayer
+                      - MLCGroupNormalizationLayer
+                      - MLCLayerNormalizationLayer
+    @return     The gradient data.  Will return nil if the layer is marked as not trainable or if
+                training graph is not executed with separate calls to forward and gradient passes.
+*/
+- (NSData * _Nullable)gradientDataForParameter:(MLCTensor *)parameter
+                                         layer:(MLCLayer *)layer;
+
+/*! @abstract   Allocate an entry for a user specified gradient for a tensor
+    @param      tensor   A result tensor produced by a layer in the training graph
+                       that is input to some user specified code and will need to
+                       provide a user gradient during the gradient pass.
+    @return     A gradient tensor
+ */
+- (MLCTensor * _Nullable)allocateUserGradientForTensor:(MLCTensor *)tensor;
+
+/*! @abstract   Execute the training graph (forward, gradient and optimizer update) with given source and label data
+    @discussion Execute the training graph with given source and label data.  If an optimizer is specified, the optimizer update is applied.
+                For variable length sequences for LSTMs/RNNs use the key "sortedSequenceLengths" and pass in MLCTensorData of the
+                sortedSequenceLengths to be used for input tensor ( [MLCStrings sortedSequenceLengths] can be used for the key).
+                (See tensorWithSequenceLengths:sortedSequences:featureChannelCount:batchSize:randomInitializerType
+                for discussion onsortedSequenceLengths)
+                If MLCExecutionOptionsSynchronous is specified in 'options', this method returns after the graph has been executed.
+                Otherwise, this method returns after the graph has been queued for execution. The completion handler is called after the graph
+                has finished execution.
+    @param      inputsData                               The data objects to use for inputs
+    @param      lossLabelsData                      The data objects to use for loss labels
+    @param      lossLabelWeightsData         The data objects to use for loss label weights
+    @param      batchSize                                 The batch size to use
+    @param      options                                      The execution options
+    @param      completionHandler                The completeion handler
+    @return     A boolean indicating success or failure
+*/
+- (BOOL)executeWithInputsData:(NSDictionary<NSString *, MLCTensorData *> *)inputsData
+               lossLabelsData:(NSDictionary<NSString *, MLCTensorData *> * _Nullable)lossLabelsData
+         lossLabelWeightsData:(NSDictionary<NSString *, MLCTensorData *> * _Nullable)lossLabelWeightsData
+                    batchSize:(NSUInteger)batchSize
+                      options:(MLCExecutionOptions)options
+            completionHandler:(MLCGraphCompletionHandler _Nullable)completionHandler
+    NS_SWIFT_NAME(execute(inputsData:lossLabelsData:lossLabelWeightsData:batchSize:options:completionHandler:));
+
+
+/*! @abstract   Execute the training graph (forward, gradient and optimizer update) with given source and label data
+    @param      inputsData                               The data objects to use for inputs
+    @param      lossLabelsData                      The data objects to use for loss labels
+    @param      lossLabelWeightsData         The data objects to use for loss label weights
+    @param      outputsData                             The data objects to use for outputs
+    @param      batchSize                                 The batch size to use
+    @param      options                                     The execution options
+    @param      completionHandler               The completeion handler
+    @return     A boolean indicating success or failure
+*/
+- (BOOL)executeWithInputsData:(NSDictionary<NSString *, MLCTensorData *> *)inputsData
+               lossLabelsData:(NSDictionary<NSString *, MLCTensorData *> * _Nullable)lossLabelsData
+         lossLabelWeightsData:(NSDictionary<NSString *, MLCTensorData *> * _Nullable)lossLabelWeightsData
+                  outputsData:(NSDictionary<NSString *, MLCTensorData *> * _Nullable)outputsData
+                    batchSize:(NSUInteger)batchSize
+                      options:(MLCExecutionOptions)options
+            completionHandler:(MLCGraphCompletionHandler _Nullable)completionHandler
+    NS_SWIFT_NAME(execute(inputsData:lossLabelsData:lossLabelWeightsData:outputsData:batchSize:options:completionHandler:));
+
+/*! @abstract   Execute the forward pass of the training graph
+    @param      batchSize                         The batch size to use
+    @param      options                             The execution options
+    @param      completionHandler       The completeion handler
+    @return     A boolean indicating success or failure
+ */
+- (BOOL)executeForwardWithBatchSize:(NSUInteger)batchSize
+                            options:(MLCExecutionOptions)options
+                  completionHandler:(MLCGraphCompletionHandler _Nullable)completionHandler
+    NS_SWIFT_NAME(executeForward(batchSize:options:completionHandler:));
+
+/*! @abstract   Execute the forward pass for the training graph
+    @param      batchSize                         The batch size to use
+    @param      options                             The execution options
+    @param      outputsData                     The data objects to use for outputs
+    @param      completionHandler       The completeion handler
+    @return     A boolean indicating success or failure
+ */
+- (BOOL)executeForwardWithBatchSize:(NSUInteger)batchSize
+                            options:(MLCExecutionOptions)options
+                        outputsData:(NSDictionary<NSString *, MLCTensorData *> * _Nullable)outputsData
+                  completionHandler:(MLCGraphCompletionHandler _Nullable)completionHandler
+    NS_SWIFT_NAME(executeForward(batchSize:options:outputsData:completionHandler:));
+
+/*! @abstract   Execute the gradient pass of the training graph
+    @param      batchSize                         The batch size to use
+    @param      options                             The execution options
+    @param      completionHandler       The completeion handler
+    @return     A boolean indicating success or failure
+ */
+- (BOOL)executeGradientWithBatchSize:(NSUInteger)batchSize
+                             options:(MLCExecutionOptions)options
+                   completionHandler:(MLCGraphCompletionHandler _Nullable)completionHandler
+    NS_SWIFT_NAME(executeGradient(batchSize:options:completionHandler:));
+
+/*! @abstract   Execute the gradient pass of the training graph
+    @param      batchSize                         The batch size to use
+    @param      options                             The execution options
+    @param      outputsData                     The data objects to use for outputs
+    @param      completionHandler       The completeion handler
+    @return     A boolean indicating success or failure
+ */
+- (BOOL)executeGradientWithBatchSize:(NSUInteger)batchSize
+                             options:(MLCExecutionOptions)options
+                         outputsData:(NSDictionary<NSString *, MLCTensorData *> * _Nullable)outputsData
+                   completionHandler:(MLCGraphCompletionHandler _Nullable)completionHandler
+    NS_SWIFT_NAME(executeGradient(batchSize:options:outputsData:completionHandler:));
+
+/*! @abstract   Execute the optimizer update pass of the training graph
+    @param      options                             The execution options
+    @param      completionHandler       The completeion handler
+    @return     A boolean indicating success or failure
+ */
+- (BOOL)executeOptimizerUpdateWithOptions:(MLCExecutionOptions)options
+                        completionHandler:(MLCGraphCompletionHandler _Nullable)completionHandler
+    NS_SWIFT_NAME(executeOptimizerUpdate(options:completionHandler:));
+
+
+/*! @abstract   Synchronize updates (weights/biases from convolution, fully connected and LSTM layers, tensor parameters)
+                from device memory to host memory.
+ */
+- (void)synchronizeUpdates;
+
+/*! @abstract   Set the input tensor parameters that also will be updated by the optimizer
+    @discussion These represent the list of input tensors to be updated when we execute the optimizer update
+                Weights, bias or beta, gamma tensors are not included in this list.  MLCompute automatically
+                adds them to the parameter list based on whether the layer is marked as updatable or not.
+    @param      parameters   The list of input tensors to be updated by the optimizer
+    @return     A boolean indicating success or failure
+ */
+- (BOOL)setTrainingTensorParameters:(NSArray<MLCTensorParameter *> *)parameters
+    NS_SWIFT_NAME(setTrainingTensorParameters(_:));
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCTransposeLayer.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCTransposeLayer.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCTransposeLayer.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCTransposeLayer.h	2020-06-18 10:47:03.000000000 -0400
@@ -0,0 +1,42 @@
+//
+//  MLCTransposeLayer.h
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
+/*! @class      MLCTransposeLayer
+    @abstract   A transpose layer
+ */
+MLCOMPUTE_CLASS_AVAILABLE_STARTING(macos(10.16), ios(14.0), tvos(14.0))
+@interface MLCTransposeLayer : MLCLayer
+
+/*! @property   dimensions
+    @abstract   Permutes the dimensions according to 'dimensions'.
+    @discussion The returned tensor's dimension i will correspond to dimensions[i].
+ */
+@property (readonly, nonatomic, copy) NSArray<NSNumber *> *dimensions NS_REFINED_FOR_SWIFT;
+
+/*! @abstract   Create a transpose layer
+    @param      dimensions NSArray<NSNumber *> representing the desired ordering of dimensions
+                The dimensions array specifies the input axis source for each output axis, such that the
+                K'th element in the dimensions array specifies the input axis source for the K'th axis in the
+                output.  The batch dimension which is typically axis 0 cannot be transposed.
+    @return     A new transpose layer.
+ */
++ (instancetype _Nullable)layerWithDimensions:(NSArray<NSNumber *> *)dimensions NS_REFINED_FOR_SWIFT;
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCTypes.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCTypes.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCTypes.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCTypes.h	2020-06-09 03:09:57.000000000 -0400
@@ -0,0 +1,353 @@
+//
+//  MLCTypes.h
+//  MLCompute
+//
+//  Copyright © 2019 Apple. All rights reserved.
+//
+
+#import <Foundation/Foundation.h>
+#import <MLCompute/MLCDefines.h>
+
+#ifndef MLComputeTypes_h
+#define MLComputeTypes_h
+
+#ifdef __cplusplus
+extern "C" {
+#endif
+
+@class MLCTensor;
+
+// A notification when executeWithInputs:batchSize:options:completionHandler: has finished
+// error   If an error occurs, more information might be found here.
+typedef void (^MLCGraphCompletionHandler)(MLCTensor __autoreleasing * _Nullable resultTensor,
+                                          NSError * _Nullable error,
+                                          NSTimeInterval executionTime);
+
+#pragma mark - General Types
+
+/*!
+ @enum      MLCDataType
+ @abstract  The tensor data type
+ */
+MLCOMPUTE_ENUM_AVAILABLE_STARTING(macos(10.16), ios(14.0), tvos(14.0))
+typedef NS_ENUM(int32_t, MLCDataType) {
+    MLCDataTypeInvalid NS_SWIFT_UNAVAILABLE("") = 0,
+    MLCDataTypeFloat32 = 1,
+    MLCDataTypeBoolean = 4,
+    MLCDataTypeInt64   = 5,
+
+    // Must be last
+    MLCDataTypeCount   NS_SWIFT_UNAVAILABLE(""), // holds the number of MLCDataTypes
+};
+
+/*!
+@enum      MLCRandomInitializerType
+@abstract  The random initializer type to use for initializaing tensor data when a tensor is created
+*/
+MLCOMPUTE_ENUM_AVAILABLE_STARTING(macos(10.16), ios(14.0), tvos(14.0))
+typedef NS_ENUM(int32_t, MLCRandomInitializerType) {
+    MLCRandomInitializerTypeInvalid       NS_SWIFT_UNAVAILABLE("") = 0,
+    MLCRandomInitializerTypeUniform       = 1,
+    MLCRandomInitializerTypeGlorotUniform = 2,
+    MLCRandomInitializerTypeXavier        = 3,
+
+    // Must be last
+    MLCRandomInitializerTypeCount         NS_SWIFT_UNAVAILABLE(""), // holds the number of MLCRandomInitializerType
+};
+
+/*!
+@enum       MLCDeviceType
+@abstract   The device type to use to execute the training or prediction graph
+@discussion Developers can select a specific device type such as CPU or GPU where the training or prediction graph will be executed.
+            If MLCDeviceTypeAny is selected, MLCompute will select the appropriate device type based on appropriate heuristics computed
+            for the training graph and execute the graph on the CPU or GPU.  On configurations where multiple GPUs are available such as on the MacPro,
+            MLCompute will also transparently schedule the execution across multiple GPUs.
+*/
+MLCOMPUTE_ENUM_AVAILABLE_STARTING(macos(10.16), ios(14.0), tvos(14.0))
+typedef NS_ENUM(int32_t, MLCDeviceType) {
+    MLCDeviceTypeCPU NS_SWIFT_NAME(cpu) = 0,
+    MLCDeviceTypeGPU NS_SWIFT_NAME(gpu) = 1,
+    MLCDeviceTypeAny = 2,
+
+    // Must be last
+    MLCDeviceTypeCount  NS_SWIFT_UNAVAILABLE(""), // holds the number of MLCDeviceType
+};
+
+/*!
+@enum       MLCGraphCompilationOptions
+@abstract   Options passed when compiling a graph.  This is a bitmask.
+@discussion This is passed as an argument to the compileWithOptions method avalable on MLCTrainingGraph and MLCInferenceGraph                             
+*/
+MLCOMPUTE_ENUM_AVAILABLE_STARTING(macos(10.16), ios(14.0), tvos(14.0))
+typedef NS_OPTIONS(uint64_t, MLCGraphCompilationOptions) {
+    MLCGraphCompilationOptionsNone                 = 0x00,
+    MLCGraphCompilationOptionsDebugLayers          = 0x01,
+    MLCGraphCompilationOptionsDisableLayerFusion   = 0x02,
+    MLCGraphCompilationOptionsLinkGraphs           = 0x04,
+    MLCGraphCompilationOptionsComputeAllGradients  = 0x08,
+};
+
+/*!
+@enum       MLCExecutionOptions
+@abstract   Options passed when executing a graph.  This is a bitmask.
+*/
+MLCOMPUTE_ENUM_AVAILABLE_STARTING(macos(10.16), ios(14.0), tvos(14.0))
+typedef NS_OPTIONS(uint64_t, MLCExecutionOptions) {
+    MLCExecutionOptionsNone = 0x00,
+    /*!  When specified in options argument to executeWithInputs method of a MLCTrainingGraph or MLCInferenceGraph,
+         the input tensors are not written to device memory associated with these tensors where the graph will be executed.
+     */
+    MLCExecutionOptionsSkipWritingInputDataToDevice = 0x01,
+
+    /*!  Wait until execution of graph on specified device is completed before returning from the execute method called.
+     */
+    MLCExecutionOptionsSynchronous = 0x02,
+    /*!  Return profliling information in the callback specified as an argument to the graph execute method.
+         MLCompute will report device execution time in the callback
+     */
+    MLCExecutionOptionsProfiling = 0x04,
+
+    /*!  When set in options argument specified with executeForwardWithBatchSize, we will execute the forward pass of training graph for inference only
+         When set in options argument specified with executeWithInputsData, only the forward pass of training graph will be executed for inference only.
+     */
+    MLCExecutionOptionsForwardOnlyForInference = 0x08
+};
+
+#pragma mark - Layers
+
+/*!
+@enum       MLCArithmeticOperation
+@abstract   The list of supported arithmetic operations.
+*/
+MLCOMPUTE_ENUM_AVAILABLE_STARTING(macos(10.16), ios(14.0), tvos(14.0))
+typedef NS_ENUM(int32_t, MLCArithmeticOperation) {
+    MLCArithmeticOperationAdd      = 0,
+    MLCArithmeticOperationSubtract = 1,
+    MLCArithmeticOperationMultiply = 2,
+    MLCArithmeticOperationDivide   = 3,
+    MLCArithmeticOperationFloor    = 4,
+    MLCArithmeticOperationRound    = 5,
+    MLCArithmeticOperationCeil     = 6,
+    MLCArithmeticOperationSqrt     = 7,
+    MLCArithmeticOperationRsqrt    = 8,
+    MLCArithmeticOperationSin      = 9,
+    MLCArithmeticOperationCos      = 10,
+    MLCArithmeticOperationTan      = 11,
+    MLCArithmeticOperationAsin     = 12,
+    MLCArithmeticOperationAcos     = 13,
+    MLCArithmeticOperationAtan     = 14,
+    MLCArithmeticOperationSinh     = 15,
+    MLCArithmeticOperationCosh     = 16,
+    MLCArithmeticOperationTanh     = 17,
+    MLCArithmeticOperationAsinh    = 18,
+    MLCArithmeticOperationAcosh    = 19,
+    MLCArithmeticOperationAtanh    = 20,
+    MLCArithmeticOperationPow      = 21,
+    MLCArithmeticOperationExp      = 22,
+    MLCArithmeticOperationExp2     = 23,
+    MLCArithmeticOperationLog      = 24,
+    MLCArithmeticOperationLog2     = 25,
+
+    // Must be last
+    MLCArithmeticOperationCount    NS_SWIFT_UNAVAILABLE(""),
+};
+
+/*!
+@enum       MLCLossType
+@abstract   The list of supported loss functions.
+*/
+MLCOMPUTE_ENUM_AVAILABLE_STARTING(macos(10.16), ios(14.0), tvos(14.0))
+typedef NS_ENUM(int32_t, MLCLossType) {
+    MLCLossTypeMeanAbsoluteError       = 0,
+    MLCLossTypeMeanSquaredError        = 1,
+    MLCLossTypeSoftmaxCrossEntropy     = 2,
+    MLCLossTypeSigmoidCrossEntropy     = 3,
+    MLCLossTypeCategoricalCrossEntropy = 4,
+    MLCLossTypeHinge                   = 5,
+    MLCLossTypeHuber                   = 6,
+    MLCLossTypeCosineDistance          = 7,
+    MLCLossTypeLog                     = 8,
+
+    // Must be last
+    MLCLossTypeCount                   NS_SWIFT_UNAVAILABLE("")   // Holds the number of MLCLossTypes
+};
+
+/*!
+@enum       MLCActivationType
+@abstract   The neuron aka activation type
+*/
+MLCOMPUTE_ENUM_AVAILABLE_STARTING(macos(10.16), ios(14.0), tvos(14.0))
+typedef NS_ENUM(int32_t, MLCActivationType) {
+    MLCActivationTypeNone                                               = 0,
+    /*! Rectified Linear Unit: f(x) = x >= 0 ? x : a * x
+     */
+    MLCActivationTypeReLU          NS_SWIFT_NAME(relu)           = 1,
+    /*! f(x) = a * x + b
+     */
+    MLCActivationTypeLinear                                             = 2,
+    /*! f(x) = 1 / (1 + e^-x)
+     */
+    MLCActivationTypeSigmoid                                            = 3,
+    /*! f(x) = clamp((x * a) + b, 0, 1)
+     */
+    MLCActivationTypeHardSigmoid                                        = 4,
+    /*! f(x) = a * tanh(b * x)
+     */
+    MLCActivationTypeTanh                                               = 5,
+    /*! f(x) = fabs(x)
+     */
+    MLCActivationTypeAbsolute                                           = 6,
+    /*! f(x) = a * log(1 + e^(b * x))
+     */
+    MLCActivationTypeSoftPlus                                           = 7,
+    /*! f(x) = x / (1 + abs(x))
+     */
+    MLCActivationTypeSoftSign                                           = 8,
+    /*! Exponential Linear Unit: f(x) = x >= 0 ? x : a * (exp(x) - 1)
+     */
+    MLCActivationTypeELU           NS_SWIFT_NAME(elu)            = 9,
+    /*! Clamped Rectified Linear Unit: f(x) = min((x >= 0 ? x : a * x), b)
+     */
+    MLCActivationTypeReLUN         NS_SWIFT_NAME(relun)          = 10,
+    /*! f(x) = log(1 / (1 + exp(-x)))
+     */
+    MLCActivationTypeLogSigmoid                                         = 11,
+    /*! f(x) = scale * (max(0,x) + min(0, α * (exp(x)−1)))
+     */
+    MLCActivationTypeSELU          NS_SWIFT_NAME(selu)           = 12,
+    /*! Scaled Exponential Linear Unit: f(x) = max(0,x)+min(0, α * (exp(x/α)−1))
+     */
+    MLCActivationTypeCELU          NS_SWIFT_NAME(celu)           = 13,
+    /*! Continuously Differentiable Exponential Linear Unit: f(x) = x, if x > λ, x if x < -λ and 0 otherwise
+     */
+    MLCActivationTypeHardShrink                                         = 14,
+    /*! f(x) = x - λ, if x > λ, x + λ if x < -λ and 0 otherwise
+     */
+    MLCActivationTypeSoftShrink                                         = 15,
+    /*! f(x) = x - Tanh(x)
+     */
+    MLCActivationTypeTanhShrink                                         = 16,
+    /*! f(x) = x, if x > threshold, value otherwise
+     */
+    MLCActivationTypeThreshold                                          = 17,
+    /*! Gaussian Error Linear Unit: f(x) = x * CDF(x)
+     */
+    MLCActivationTypeGELU          NS_SWIFT_NAME(gelu)        = 18,
+
+    // Must be last
+    MLCActivationTypeCount         NS_SWIFT_UNAVAILABLE(""),
+};
+
+/*!
+@enum       MLCConvolutionType
+@abstract   The convolution type specified with a convolution layer
+*/
+MLCOMPUTE_ENUM_AVAILABLE_STARTING(macos(10.16), ios(14.0), tvos(14.0))
+typedef NS_ENUM(int32_t, MLCConvolutionType) {
+    MLCConvolutionTypeStandard   = 0,
+    MLCConvolutionTypeTransposed = 1,
+    MLCConvolutionTypeDepthwise  = 2,
+};
+
+/*!
+@enum       MLCPaddingPolicy
+@abstract   The padding policy specified with a convolution or pooling layer
+*/
+MLCOMPUTE_ENUM_AVAILABLE_STARTING(macos(10.16), ios(14.0), tvos(14.0))
+typedef NS_ENUM(int32_t, MLCPaddingPolicy) {
+    MLCPaddingPolicySame           = 0,
+    MLCPaddingPolicyValid          = 1,
+    MLCPaddingPolicyUsePaddingSize = 2,
+} NS_REFINED_FOR_SWIFT;
+
+/*!
+@enum       MLCPaddingType
+@abstract   The padding type specified with a MLCPaddingLayer
+*/
+MLCOMPUTE_ENUM_AVAILABLE_STARTING(macos(10.16), ios(14.0), tvos(14.0))
+typedef NS_ENUM(int32_t, MLCPaddingType) {
+    MLCPaddingTypeZero      = 0,
+    MLCPaddingTypeReflect   = 1,
+    MLCPaddingTypeSymmetric = 2,
+    MLCPaddingTypeConstant  = 3,
+};
+
+/*!
+@enum       MLCPoolingType
+@abstract   The list of supported pooling functions.
+*/
+MLCOMPUTE_ENUM_AVAILABLE_STARTING(macos(10.16), ios(14.0), tvos(14.0))
+typedef NS_ENUM(int32_t, MLCPoolingType) {
+    MLCPoolingTypeMax     = 1,
+    MLCPoolingTypeAverage = 2,
+    MLCPoolingTypeL2Norm  = 3,
+
+    // Must be last
+    MLCPoolingTypeCount   NS_SWIFT_UNAVAILABLE(""),
+} NS_REFINED_FOR_SWIFT;
+
+/*!
+@enum       MLCReductionType
+@abstract   The list of supported reductions functions that can be used with a MLCReductionLayer or a MLCLossLayer
+*/
+MLCOMPUTE_ENUM_AVAILABLE_STARTING(macos(10.16), ios(14.0), tvos(14.0))
+typedef NS_ENUM(int32_t, MLCReductionType) {
+    MLCReductionTypeNone                 = 0,
+    MLCReductionTypeSum                  = 1,
+    MLCReductionTypeMean                 = 2,
+    MLCReductionTypeMax                  = 3,
+    MLCReductionTypeMin                  = 4,
+    MLCReductionTypeArgMax               = 5,
+    MLCReductionTypeArgMin               = 6,
+    MLCReductionTypeCount                NS_SWIFT_UNAVAILABLE(""),
+};
+
+/*!
+@enum       MLCRegularizationType
+@abstract   The regularization functions that can be used with an optimizer.
+*/
+MLCOMPUTE_ENUM_AVAILABLE_STARTING(macos(10.16), ios(14.0), tvos(14.0))
+typedef NS_ENUM(int32_t, MLCRegularizationType) {
+    MLCRegularizationTypeNone = 0,
+    MLCRegularizationTypeL1   = 1,
+    MLCRegularizationTypeL2   = 2,
+};
+
+/*!
+@enum       MLCSampleMode
+@abstract   The sampling mode specfiied with MLCUpsampleLayer
+*/
+MLCOMPUTE_ENUM_AVAILABLE_STARTING(macos(10.16), ios(14.0), tvos(14.0))
+typedef NS_ENUM(int32_t, MLCSampleMode) {
+    MLCSampleModeNearest = 0,
+    MLCSampleModeLinear  = 1,
+};
+
+/*!
+@enum       MLCSoftmaxOperation
+@abstract   The list of supported softmax operations.
+*/
+MLCOMPUTE_ENUM_AVAILABLE_STARTING(macos(10.16), ios(14.0), tvos(14.0))
+typedef NS_ENUM(int32_t, MLCSoftmaxOperation) {
+    MLCSoftmaxOperationSoftmax    = 0,
+    MLCSoftmaxOperationLogSoftmax = 1,
+};
+
+NS_ASSUME_NONNULL_BEGIN
+NSString *MLCActivationTypeDebugDescription(MLCActivationType activationType) NS_SWIFT_NAME(getter:MLCActivationType.debugDescription(self:));
+NSString *MLCArithmeticOperationDebugDescription(MLCArithmeticOperation operation) NS_SWIFT_NAME(getter:MLCArithmeticOperation.debugDescription(self:));
+NSString *MLCPaddingPolicyDebugDescription(MLCPaddingPolicy paddingPolicy) NS_REFINED_FOR_SWIFT;
+NSString *MLCLossTypeDebugDescription(MLCLossType lossType) NS_SWIFT_NAME(getter:MLCLossType.debugDescription(self:));
+NSString *MLCReductionTypeDebugDescription(MLCReductionType reductionType) NS_SWIFT_NAME(getter:MLCReductionType.debugDescription(self:));
+NSString *MLCPaddingTypeDebugDescription(MLCPaddingType paddingType) NS_SWIFT_NAME(getter:MLCPaddingType.debugDescription(self:));
+NSString *MLCConvolutionTypeDebugDescription(MLCConvolutionType convolutionType) NS_SWIFT_NAME(getter:MLCConvolutionType.debugDescription(self:));
+NSString *MLCPoolingTypeDebugDescription(MLCPoolingType poolingType) NS_REFINED_FOR_SWIFT;
+NSString *MLCSoftmaxOperationDebugDescription(MLCSoftmaxOperation operation) NS_SWIFT_NAME(getter:MLCSoftmaxOperation.debugDescription(self:));
+NSString *MLCSampleModeDebugDescription(MLCSampleMode mode) NS_SWIFT_NAME(getter:MLCSampleMode.debugDescription(self:));
+NS_ASSUME_NONNULL_END
+
+#ifdef __cplusplus
+}
+#endif
+
+#endif /* MLComputeTypes_h */
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCUpsampleLayer.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCUpsampleLayer.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCUpsampleLayer.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCUpsampleLayer.h	2020-06-18 10:47:03.000000000 -0400
@@ -0,0 +1,63 @@
+//
+//  MLCUpsampleLayer.h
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
+/*! @class      MLCUpsampleLayer
+    @abstract   An upsample layer
+ */
+MLCOMPUTE_CLASS_AVAILABLE_STARTING(macos(10.16), ios(14.0), tvos(14.0))
+@interface MLCUpsampleLayer : MLCLayer
+
+/*! @property   shape
+    @abstract   A NSArray<NSNumber *> representing just the width if number of entries in shape array is 1 or
+                the height followed by width of result tensor if the number of entries in shape array is 2.
+ */
+@property (readonly, nonatomic, copy) NSArray<NSNumber *> *shape NS_REFINED_FOR_SWIFT;
+
+/*! @property   sampleMode
+    @abstract   The sampling mode to use when performing the upsample.
+ */
+@property (readonly, nonatomic) MLCSampleMode sampleMode;
+
+/*! @property   alignsCorners
+    @abstract   A boolean that specifies whether the corner pixels of the source and result tensors are aligned.
+    @discussion If True, the corner pixels of the source and result tensors are aligned, and thus preserving the values at those pixels.
+                This only has effect when mode is 'bilinear'. Default is NO.
+ */
+@property (readonly, nonatomic) BOOL alignsCorners;
+
+/*! @abstract   Create an upsample layer
+    @param      shape                   A NSArray<NSNumber *> representing the dimensions of the result tensor
+    @return     A new upsample layer.
+*/
++ (instancetype _Nullable)layerWithShape:(NSArray<NSNumber *> *)shape
+    NS_REFINED_FOR_SWIFT;
+
+/*! @abstract   Create an upsample layer
+ *  @param      shape                   A NSArray<NSNumber *> representing the dimensions of the result tensor
+ *  @param      sampleMode        The upsampling algorithm to use.  Default is nearest.
+ *  @param      alignsCorners    Whether the corner pixels of the input and output tensors are aligned or not.
+ *  @return     A new upsample layer.
+ */
++ (instancetype _Nullable)layerWithShape:(NSArray<NSNumber *> *)shape
+                              sampleMode:(MLCSampleMode)sampleMode
+                           alignsCorners:(BOOL)alignsCorners
+    NS_REFINED_FOR_SWIFT;
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCYOLOLossDescriptor.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCYOLOLossDescriptor.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCYOLOLossDescriptor.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCYOLOLossDescriptor.h	2020-06-18 10:47:03.000000000 -0400
@@ -0,0 +1,92 @@
+//
+//  MLCYOLOLossDescriptor.h
+//  MLCompute
+//
+//  Copyright © 2019 Apple. All rights reserved.
+//
+
+#import <Foundation/Foundation.h>
+
+#import <MLCompute/MLCDefines.h>
+#import <MLCompute/MLCTypes.h>
+
+@class MLCLossDescriptor;
+
+NS_ASSUME_NONNULL_BEGIN
+
+/*! @class      MLCYOLOLossDescriptor
+    @discussion The MLCYOLOLossDescriptor specifies a YOLO loss filter descriptor.
+ */
+MLCOMPUTE_CLASS_AVAILABLE_STARTING(macos(10.16), ios(14.0), tvos(14.0))
+@interface MLCYOLOLossDescriptor : NSObject <NSCopying>
+
+/*! @property   anchorBoxCount
+ *  @abstract   number of anchor boxes used to detect object per grid cell
+ */
+@property (readonly, nonatomic) NSUInteger anchorBoxCount;
+
+/*! @property   anchorBoxes
+ *  @abstract   \p NSData containing the width and height for \p anchorBoxCount anchor boxes
+ *              This \p NSData should have 2 floating-point values per anchor box which represent the width
+ *              and height of the anchor box.
+ */
+@property (readonly, nonatomic, nonnull, copy) NSData *anchorBoxes;
+
+/*! @property   shouldRescore
+ *  @abstract   Rescore pertains to multiplying the confidence groundTruth with IOU (intersection over union)
+ *              of predicted bounding box and the groundTruth boundingBox.  The default is YES
+ */
+@property (readwrite, nonatomic) BOOL shouldRescore;
+
+/*! @property   scaleSpatialPositionLoss
+ *  @abstract   The scale factor for spatial position loss and loss gradient.  The default is 10.0
+ */
+@property (readwrite, nonatomic) float scaleSpatialPositionLoss;
+
+/*! @property   scaleSpatialSizeLoss
+ *  @abstract   The scale factor for spatial size loss and loss gradient.  The default is 10.0
+ */
+@property (readwrite, nonatomic) float scaleSpatialSizeLoss;
+
+/*! @property   scaleNoObject
+ *  @abstract   The scale factor for no object confidence loss and loss gradient.  The default is 5.0
+ */
+@property (readwrite, nonatomic) float scaleNoObjectConfidenceLoss;
+
+/*! @property   scaleObject
+ *  @abstract   The scale factor for object confidence loss and loss gradient.  The default is 100.0
+ */
+@property (readwrite, nonatomic) float scaleObjectConfidenceLoss;
+
+/*! @property   scaleClass
+ *  @abstract   The scale factor for no object classes loss and loss gradient.  The default is 2.0
+ */
+@property (readwrite, nonatomic) float scaleClassLoss;
+
+/*! @property   positive IOU
+ *  @abstract   If the prediction IOU with groundTruth is higher than this
+ *              value we consider it a confident object presence, The default is 0.7
+ */
+@property (readwrite, nonatomic) float minimumIOUForObjectPresence;
+
+/*! @property   negative IOU
+ *  @abstract   If the prediction IOU with groundTruth is lower than this
+ *              value we consider it a confident object absence.  The default is 0.3
+ */
+@property (readwrite, nonatomic) float maximumIOUForObjectAbsence;
+
+
++ (instancetype)new NS_UNAVAILABLE;
+- (instancetype)init NS_UNAVAILABLE;
+
+/*! @abstract  Create a YOLO loss descriptor object
+    @param     anchorBoxes       The anchor box data
+    @param     anchorBoxCount    The number of anchor boxes
+    @return    A new MLCYOLOLossDescriptor object.
+ */
++ (instancetype)descriptorWithAnchorBoxes:(NSData *)anchorBoxes
+                           anchorBoxCount:(NSUInteger)anchorBoxCount;
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCYOLOLossLayer.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCYOLOLossLayer.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCYOLOLossLayer.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCYOLOLossLayer.h	2020-06-18 10:47:02.000000000 -0400
@@ -0,0 +1,40 @@
+//
+//  MLCYOLOLossLayer.h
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
+#import <MLCompute/MLCLossLayer.h>
+#import <MLCompute/MLCYOLOLossDescriptor.h>
+
+@class MLCDevice;
+@class MLCTensor;
+
+NS_ASSUME_NONNULL_BEGIN
+
+/*! @class      MLCYOLOLossLayer
+    @abstract   A YOLO loss layer
+ */
+MLCOMPUTE_CLASS_AVAILABLE_STARTING(macos(10.16), ios(14.0), tvos(14.0))
+@interface MLCYOLOLossLayer : MLCLossLayer
+
+/*! @property   yoloLossDescriptor
+    @abstract   The YOLO loss descriptor
+ */
+@property (readonly, nonatomic, copy) MLCYOLOLossDescriptor *yoloLossDescriptor;
+
+/*! @abstract   Create a YOLO loss layer
+ *  @param      lossDescriptor          The loss descriptor
+ *  @return     A new YOLO loss layer.
+ */
++ (instancetype)layerWithDescriptor:(MLCYOLOLossDescriptor *)lossDescriptor;
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCompute.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCompute.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCompute.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCompute.h	2020-06-18 10:47:03.000000000 -0400
@@ -0,0 +1,67 @@
+//
+//  MLCompute.h
+//  MLCompute
+//
+//  Copyright © 2019 Apple. All rights reserved.
+//
+
+#import <Foundation/Foundation.h>
+
+#import <MLCompute/MLCDefines.h>
+#import <MLCompute/MLCTypes.h>
+
+#import <MLCompute/MLCDevice.h>
+#import <MLCompute/MLCTensor.h>
+#import <MLCompute/MLCTensorData.h>
+#import <MLCompute/MLCTensorParameter.h>
+#import <MLCompute/MLCGraph.h>
+#import <MLCompute/MLCTrainingGraph.h>
+#import <MLCompute/MLCInferenceGraph.h>
+
+// Descriptors
+#import <MLCompute/MLCActivationDescriptor.h>
+#import <MLCompute/MLCPoolingDescriptor.h>
+#import <MLCompute/MLCConvolutionDescriptor.h>
+#import <MLCompute/MLCLossDescriptor.h>
+#import <MLCompute/MLCYOLOLossDescriptor.h>
+#import <MLCompute/MLCLSTMDescriptor.h>
+#import <MLCompute/MLCTensorDescriptor.h>
+#import <MLCompute/MLCOptimizerDescriptor.h>
+#import <MLCompute/MLCMatMulDescriptor.h>
+#import <MLCompute/MLCMultiheadAttentionDescriptor.h>
+#import <MLCompute/MLCEmbeddingDescriptor.h>
+
+// Layers
+#import <MLCompute/MLCLayer.h>
+#import <MLCompute/MLCArithmeticLayer.h>
+#import <MLCompute/MLCConvolutionLayer.h>
+#import <MLCompute/MLCFullyConnectedLayer.h>
+#import <MLCompute/MLCDropoutLayer.h>
+#import <MLCompute/MLCGramMatrixLayer.h>
+#import <MLCompute/MLCActivationLayer.h>
+#import <MLCompute/MLCPoolingLayer.h>
+#import <MLCompute/MLCBatchNormalizationLayer.h>
+#import <MLCompute/MLCInstanceNormalizationLayer.h>
+#import <MLCompute/MLCConcatenationLayer.h>
+#import <MLCompute/MLCLayerNormalizationLayer.h>
+#import <MLCompute/MLCGroupNormalizationLayer.h>
+#import <MLCompute/MLCReshapeLayer.h>
+#import <MLCompute/MLCSoftmaxLayer.h>
+#import <MLCompute/MLCLossLayer.h>
+#import <MLCompute/MLCYOLOLossLayer.h>
+#import <MLCompute/MLCLSTMLayer.h>
+#import <MLCompute/MLCUpsampleLayer.h>
+#import <MLCompute/MLCPaddingLayer.h>
+#import <MLCompute/MLCTransposeLayer.h>
+#import <MLCompute/MLCReductionLayer.h>
+#import <MLCompute/MLCMultiheadAttentionLayer.h>
+#import <MLCompute/MLCSplitLayer.h>
+#import <MLCompute/MLCMatMulLayer.h>
+#import <MLCompute/MLCSliceLayer.h>
+#import <MLCompute/MLCEmbeddingLayer.h>
+
+// Optimizers
+#import <MLCompute/MLCOptimizer.h>
+#import <MLCompute/MLCSGDOptimizer.h>
+#import <MLCompute/MLCAdamOptimizer.h>
+#import <MLCompute/MLCRMSPropOptimizer.h>

```