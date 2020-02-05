#MPSNeuralNetwork.framework

``` diff
diff -ruN /Applications/Xcode1131.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSCNNNeuron.h /Applications/Xcode114-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSCNNNeuron.h
--- /Applications/Xcode1131.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSCNNNeuron.h	2019-11-04 22:27:38.000000000 -0500
+++ /Applications/Xcode114-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSCNNNeuron.h	2020-02-03 03:28:42.000000000 -0500
@@ -239,7 +239,7 @@
  *  MPSCNNNeuronTypeReLU            ///< df/dx = [ 1, if x >= 0
  *                                               [ a, if x <  0
  *  MPSCNNNeuronTypeSigmoid         ///< df/dx = e^x / (e^x + 1)^2
- *  MPSCNNNeuronTypeHardSigmoid     ///< df/dx = [ a, if (x >= 0) and (x <= 1)
+ *  MPSCNNNeuronTypeHardSigmoid     ///< df/dx = [ a, if ((x * a) + b >= 0) and ((x * a) + b <= 1)
  *                                               [ 0, otherwise
  *  MPSCNNNeuronTypeTanH            ///< df/dx = a * b * (1 - tanh^2(b * x))
  *  MPSCNNNeuronTypeAbsolute        ///< df/dx = sign(x)
diff -ruN /Applications/Xcode1131.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSNeuralNetworkTypes.h /Applications/Xcode114-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSNeuralNetworkTypes.h
--- /Applications/Xcode1131.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSNeuralNetworkTypes.h	2019-11-04 22:27:30.000000000 -0500
+++ /Applications/Xcode114-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSNeuralNetworkTypes.h	2020-02-03 05:20:27.000000000 -0500
@@ -501,6 +501,7 @@
 /*! @abstract Typical pooling padding policy for valid only mode */
 + (instancetype __nonnull) paddingForTensorflowAveragePoolingValidOnly  MPS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), macCatalyst(13.0), tvos(11.3));
 
+
 /*! @abstract  Human readable description of what the padding policy does */
 -(NSString * __nonnull) label;
 

```