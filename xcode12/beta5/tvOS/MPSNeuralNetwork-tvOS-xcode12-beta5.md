#MPSNeuralNetwork.framework

``` diff
diff -ruN /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSNNOptimizers.h /Applications/Xcode_12.0.0-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSNNOptimizers.h
--- /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSNNOptimizers.h	2020-07-30 18:53:38.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSNNOptimizers.h	2020-08-13 13:17:04.000000000 -0400
@@ -264,11 +264,11 @@
  *  @discussion The MPSNNOptimizerStochasticGradientDescent performs a gradient descent with an optional momentum Update
  *              RMSProp is also known as root mean square propagation.
  *
- *              useNestrov == NO:
+ *              useNesterov == NO:
  *                  m[t]     = momentumScale * m[t-1] + learningRate * g
  *                  variable = variable - m[t]
  *
- *              useNestrov == YES:
+ *              useNesterov == YES:
  *                  m[t]     = momentumScale * m[t-1] + g
  *                  variable = variable - (learningRate * (g + m[t] * momentumScale))
  *
@@ -289,11 +289,13 @@
  */
 @property (readonly, nonatomic) float momentumScale;
 
-/*! @property   useNestrovMomentum
- *  @abstract   Nestrov momentum is considered an improvement on the usual momentum update
+/*! @property   useNesterovMomentum
+ *  @abstract   Nesterov momentum is considered an improvement on the usual momentum update
  *  @discussion Default value is NO
+ *  @note       Maps to old useNestrovMomentum property
  *
  */
+@property (readonly, nonatomic) BOOL useNesterovMomentum MPS_AVAILABLE_STARTING(macos(11.0), ios(14.0), macCatalyst(14.0), tvos(14.0));
 @property (readonly, nonatomic) BOOL useNestrovMomentum;
 
 /*
@@ -318,7 +320,7 @@
  *
  *  @param      device                     The device on which the kernel will execute.
  *  @param      momentumScale              The momentumScale to update momentum for values array
- *  @param      useNestrovMomentum         Use the Nestrov style momentum update
+ *  @param      useNesterovMomentum         Use the Nesterov style momentum update
  *  @param      optimizerDescriptor        The optimizerDescriptor which will have a bunch of properties to be applied
  *
  *
@@ -326,6 +328,12 @@
  */
 -(nonnull instancetype) initWithDevice: (nonnull id <MTLDevice>) device
                          momentumScale: (float) momentumScale
+                    useNesterovMomentum: (BOOL) useNesterovMomentum
+                   optimizerDescriptor: (nonnull MPSNNOptimizerDescriptor *) optimizerDescriptor
+MPS_AVAILABLE_STARTING(macos(11.0), ios(14.0), macCatalyst(14.0), tvos(14.0));
+
+-(nonnull instancetype) initWithDevice: (nonnull id <MTLDevice>) device
+                         momentumScale: (float) momentumScale
                     useNestrovMomentum: (BOOL) useNestrovMomentum
                    optimizerDescriptor: (nonnull MPSNNOptimizerDescriptor *) optimizerDescriptor;
 
@@ -344,11 +352,11 @@
  *  @discussion The following operations would be applied
  *
  *
- *              useNestrov == NO:
+ *              useNesterov == NO:
  *                  m[t]     = momentumScale * m[t-1] + learningRate * g
  *                  variable = variable - m[t]
  *
- *              useNestrov == YES:
+ *              useNesterov == YES:
  *                  m[t]     = momentumScale * m[t-1] + g
  *                  variable = variable - (learningRate * (g + m[t] * momentumScale))
  *
@@ -393,11 +401,11 @@
  *  @discussion The following operations would be applied
  *
  *
- *              useNestrov == NO:
+ *              useNesterov == NO:
  *                  m[t]     = momentumScale * m[t-1] + learningRate * g
  *                  variable = variable - m[t]
  *
- *              useNestrov == YES:
+ *              useNesterov == YES:
  *                  m[t]     = momentumScale * m[t-1] + g
  *                  variable = variable - (learningRate * (g + m[t] * momentumScale))
  *
@@ -432,11 +440,11 @@
  *  @discussion The following operations would be applied
  *
  *
- *              useNestrov == NO:
+ *              useNesterov == NO:
  *                  m[t]     = momentumScale * m[t-1] + learningRate * g
  *                  variable = variable - m[t]
  *
- *              useNestrov == YES:
+ *              useNesterov == YES:
  *                  m[t]     = momentumScale * m[t-1] + g
  *                  variable = variable - (learningRate * (g + m[t] * momentumScale))
  *
@@ -471,11 +479,11 @@
  *  @discussion The following operations would be applied
  *
  *
- *              useNestrov == NO:
+ *              useNesterov == NO:
  *                  m[t]     = momentumScale * m[t-1] + learningRate * g
  *                  variable = variable - m[t]
  *
- *              useNestrov == YES:
+ *              useNesterov == YES:
  *                  m[t]     = momentumScale * m[t-1] + g
  *                  variable = variable - (learningRate * (g + m[t] * momentumScale))
  *

```