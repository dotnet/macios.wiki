#MPSNeuralNetwork.framework

``` diff
diff -ruN /tmp/67513-15552/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSCNNConvolution.h /Applications/Xcode11-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSCNNConvolution.h
--- /tmp/67513-15552/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSCNNConvolution.h	2019-06-17 14:07:53.000000000 -0400
+++ /Applications/Xcode11-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSCNNConvolution.h	2019-06-14 04:58:14.000000000 -0400
@@ -387,6 +387,25 @@
 
 @end
     
+/*! @enum        MPSCNNConvolutionWeightsLayout
+ *  @discussion  A value to specify layout of weights returned by MPSCNNConvolutionDataSource
+ *               Currently only OHWI layout is supported.
+ *
+ *  @constant   MPSCNNConvolutionWeightsLayoutOHWI  // weights[ outputFeatureChannels ][ kernelHeight ][ kernelWidth ][ inputFeatureChannels/groups ]
+ */
+#if defined(DOXYGEN)
+    typedef enum MPSCNNConvolutionWeightsLayout
+#else
+    typedef NS_ENUM(uint32_t, MPSCNNConvolutionWeightsLayout)
+#endif
+    {
+        MPSCNNConvolutionWeightsLayoutOHWI           MPS_ENUM_AVAILABLE_STARTING( macos(10.15), ios(13.0), uikitformac(13.0), tvos(13.0)) MPS_SWIFT_NAME(OHWI) = 0,
+    }
+#if defined(DOXYGEN)
+    MPSCNNConvolutionWeightsLayout
+#endif
+    ;
+    
 /*! @enum        MPSCNNWeightsQuantizationType
  *  @discussion A value to specify a type of quantization used to generate quantized UInt weights.
  *              Same scheme will be used to dequantize weights to fp16 for CNN convolution.
@@ -485,11 +504,16 @@
  *              For child MPSCNNConvolutionTrasposeGradientState object, convolution
  *              below refers to MPSCNNConvolution object that produced MPSCNNConvolutionGradientState object
  *              which was used to create MPSCNNConvolutionTransposeGradientState object. See resultStateForSourceImage:sourceStates
- *              method of MPSCNNConvolutionTranspose below. It will be nil
- *              if no MPSCNNConvolutionGradientState object was used to create MPSCNNConvolutionTransposeGradientObject.
+ *              method of MPSCNNConvolutionTranspose below.
  */
-@property (readonly, nonatomic, retain, nullable) MPSCNNConvolution * convolution;
+@property (readonly, nonatomic, retain, nonnull) MPSCNNConvolution * convolution;
 
+/*! @property   gradientForWeightsLayout
+ *  @abstract   Layout of gradient with respect to weights in gradientForWeights buffer.
+ *              Currently only MPSCNNConvolutionWeightsLayoutOHWI is supported.
+ */
+@property (readonly, nonatomic) MPSCNNConvolutionWeightsLayout gradientForWeightsLayout
+               MPS_AVAILABLE_STARTING(macos(10.15), ios(13.0), uikitformac(13.0), tvos(13.0));
 @end
     
 typedef NSArray<MPSCNNConvolutionGradientState*>  MPSCNNConvolutionGradientStateBatch
@@ -553,15 +577,63 @@
  */
 @property (readonly, nonatomic) __nullable id<MTLBuffer> biases;
 
+/*! @property   weightsOffset
+ *  @discussion Offset at which weights start in weights buffer
+ *              Default value is 0.
+ */
+@property (readonly, nonatomic) NSUInteger weightsOffset;
+
+/*! @property   biasesOffset
+ *  @discussion Offset at which weights start in biases buffer
+ *              Default value is 0.
+ */
+@property (readonly, nonatomic) NSUInteger biasesOffset;
+
+/*!@abstract    Create and initialize MPSCNNConvolutionWeightsAndBiasesState with application
+ *              provided weights and biases buffers.
+ * @discussion  This is the convinience API when buffers of exact size i.e.
+ *                 [weights length] =  inputFeatureChannels*kernelWidth*kernelHeight*channelMultiplier*sizeof(float)                   // for depthwise convolution
+ *                               outputFeatureChannels*kernelWidth*kernelHeight*(inputChannels/groups)*sizeof(float)      // for regular otherwise
+ *              and [biases length]  =  outputFeatureChannels*sizeof(float)
+ */
 - (nonnull instancetype) initWithWeights: (__nonnull id<MTLBuffer>) weights
                                   biases: (__nullable id<MTLBuffer>) biases;
 
+/*!@abstract    Create and initialize MPSCNNConvolutionWeightsAndBiasesState with application provided convolution descriptor
+ * @discussion  Create weights and biases buffers of appropriate size
+ */
 - (nonnull instancetype) initWithDevice: (__nonnull id<MTLDevice>) device
                cnnConvolutionDescriptor: (MPSCNNConvolutionDescriptor* __nonnull) descriptor;
 
+/*!@abstract    Create and initialize temporary MPSCNNConvolutionWeightsAndBiasesState with application provided convolution descriptor
+ * @discussion  Create weights and biases buffers of appropriate size from command buffer cache.
+ */
+
 + (nonnull instancetype) temporaryCNNConvolutionWeightsAndBiasesStateWithCommandBuffer: (__nonnull id<MTLCommandBuffer>) commandBuffer
                                                               cnnConvolutionDescriptor: (MPSCNNConvolutionDescriptor* __nonnull) descriptor;
 
+/*!@abstract    Create and initialize MPSCNNConvolutionWeightsAndBiasesState with application
+ *              provided weights and biases buffers.
+ * @discussion  It gives finer allocation control to application e.g. application can pass same buffer for weights and biases with
+ *              appropriate offsets. Or offset into some larger buffer from application managed heap etc. Number of weights
+ *              and biases or the length of weights and biases buffer this object owns (will read or write to), starting at offset is
+ *              determined by MPSCNNConvolutionDescriptor passed in.
+ *              weightsLength =  inputFeatureChannels*kernelWidth*kernelHeight*channelMultiplier*sizeof(float)                   // for depthwise convolution
+ *                           outputFeatureChannels*kernelWidth*kernelHeight*(inputChannels/groups)*sizeof(float)      // for regular otherwise
+ *              biasesLength  =  outputFeatureChannels*sizeof(float)
+ *              Thus filters operating on this object will read or write to NSRange(weightsOffset, weightsLength) of weights buffer
+ *              and NSRange(biasesOffset, biasesLength) of biases buffer. Thus sizes of buffers provided must be such that
+ *                              weightsOffset + weightsLength <= [weights length]
+ *                         and     biasesOffset + biasesLength <= [biases length]
+ *              Offsets must of sizeof(float) aligned i.e. multiple of 4.
+ */
+- (nonnull instancetype) initWithWeights: (__nonnull id<MTLBuffer>) weights
+                           weightsOffset: (NSUInteger) weightsOffset
+                                  biases: (__nullable id<MTLBuffer>) biases
+                            biasesOffset: (NSUInteger) biasesOffset
+                cnnConvolutionDescriptor: (MPSCNNConvolutionDescriptor* __nonnull) descriptor
+                                              MPS_AVAILABLE_STARTING(macos(10.15.0), ios(13.0), uikitformac(13.0), tvos(13.0));
+
 @end
     
 /*! @protocol   MPSCNNConvolutionDataSource
@@ -753,6 +825,12 @@
     -(nonnull instancetype) copyWithZone: (nullable NSZone*) zone
                                   device: (nullable id <MTLDevice>) device MPS_AVAILABLE_STARTING(macos(10.14), ios(12.0), uikitformac(13.0), tvos(12.0));
 
+    /*! @abstract Layout of weights returned by data source. Currently only OHWI layout is supported which is default.
+                  See MPSCNNConvolutionWeightsLayout above.
+     */
+    
+    -(MPSCNNConvolutionWeightsLayout) weightsLayout
+                                  MPS_AVAILABLE_STARTING(macos(10.15), ios(13.0), uikitformac(13.0), tvos(13.0));
 
 @end
     
diff -ruN /tmp/67513-15552/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSNNOptimizers.h /Applications/Xcode11-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSNNOptimizers.h
--- /tmp/67513-15552/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSNNOptimizers.h	2019-06-17 14:07:53.000000000 -0400
+++ /Applications/Xcode11-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSNNOptimizers.h	2019-06-13 05:46:56.000000000 -0400
@@ -50,7 +50,7 @@
          *  so we add that to the incoming gradient of value.
          */
         MPSNNRegularizationTypeL2 MPS_ENUM_AVAILABLE_STARTING( macos(10.14), ios(12.0), uikitformac(13.0), tvos(12.0)) = 2,
-    } API_AVAILABLE(macos(10.14), ios(12.0))
+    } NS_ENUM_AVAILABLE(10_14, 12_0)
 #if defined(DOXYGEN)
     MPSNNRegularizationType
 #endif
@@ -641,7 +641,7 @@
 -(void) encodeToCommandBuffer: (__nonnull id<MTLCommandBuffer>) commandBuffer
      convolutionGradientState: (MPSCNNConvolutionGradientState* __nonnull) convolutionGradientState
        convolutionSourceState: (MPSCNNConvolutionWeightsAndBiasesState* __nonnull) convolutionSourceState
-     inputSumOfSquaresVectors: (nonnull NSArray<MPSVector *>*) inputSumOfSquaresVectors
+     inputSumOfSquaresVectors: (nullable NSArray<MPSVector *>*) inputSumOfSquaresVectors
                   resultState: (nonnull MPSCNNConvolutionWeightsAndBiasesState *) resultState
 MPS_SWIFT_NAME(encode(commandBuffer:convolutionGradientState:convolutionSourceState:inputSumOfSquaresVectors:resultState:));
 
@@ -671,7 +671,7 @@
  */
 -(void) encodeToCommandBuffer: (__nonnull id<MTLCommandBuffer>) commandBuffer
       batchNormalizationState: (MPSCNNBatchNormalizationState* __nonnull) batchNormalizationState
-     inputSumOfSquaresVectors: (nonnull NSArray<MPSVector *>*) inputSumOfSquaresVectors
+     inputSumOfSquaresVectors: (nullable NSArray<MPSVector *>*) inputSumOfSquaresVectors
                   resultState: (nonnull MPSCNNNormalizationGammaAndBetaState *) resultState
 MPS_SWIFT_NAME(encode(commandBuffer:batchNormalizationState:inputSumOfSquaresVectors:resultState:));
 
@@ -703,7 +703,7 @@
 -(void)            encodeToCommandBuffer: (__nonnull id<MTLCommandBuffer>) commandBuffer
          batchNormalizationGradientState: (MPSCNNBatchNormalizationState* __nonnull) batchNormalizationGradientState
            batchNormalizationSourceState: (MPSCNNBatchNormalizationState* __nonnull) batchNormalizationSourceState
-                inputSumOfSquaresVectors: (nonnull NSArray<MPSVector *>*) inputSumOfSquaresVectors
+                inputSumOfSquaresVectors: (nullable NSArray<MPSVector *>*) inputSumOfSquaresVectors
                              resultState: (nonnull MPSCNNNormalizationGammaAndBetaState *) resultState
 MPS_SWIFT_NAME(encode(commandBuffer:batchNormalizationGradientState:batchNormalizationSourceState:inputSumOfSquaresVectors:resultState:));
 
@@ -928,8 +928,8 @@
 -(void) encodeToCommandBuffer: (__nonnull id<MTLCommandBuffer>) commandBuffer
      convolutionGradientState: (MPSCNNConvolutionGradientState* __nonnull) convolutionGradientState
        convolutionSourceState: (MPSCNNConvolutionWeightsAndBiasesState* __nonnull) convolutionSourceState
-         inputMomentumVectors: (nonnull NSArray<MPSVector *>*) inputMomentumVectors
-         inputVelocityVectors: (nonnull NSArray<MPSVector *>*) inputVelocityVectors
+         inputMomentumVectors: (nullable NSArray<MPSVector *>*) inputMomentumVectors
+         inputVelocityVectors: (nullable NSArray<MPSVector *>*) inputVelocityVectors
                   resultState: (nonnull MPSCNNConvolutionWeightsAndBiasesState *) resultState
 MPS_SWIFT_NAME(encode(commandBuffer:convolutionGradientState:convolutionSourceState:inputMomentumVectors:inputVelocityVectors:resultState:));
 
@@ -1002,8 +1002,8 @@
  */
 -(void) encodeToCommandBuffer: (__nonnull id<MTLCommandBuffer>) commandBuffer
       batchNormalizationState: (MPSCNNBatchNormalizationState* __nonnull) batchNormalizationState
-         inputMomentumVectors: (nonnull NSArray<MPSVector *>*) inputMomentumVectors
-         inputVelocityVectors: (nonnull NSArray<MPSVector *>*) inputVelocityVectors
+         inputMomentumVectors: (nullable NSArray<MPSVector *>*) inputMomentumVectors
+         inputVelocityVectors: (nullable NSArray<MPSVector *>*) inputVelocityVectors
                   resultState: (nonnull MPSCNNNormalizationGammaAndBetaState *) resultState
 MPS_SWIFT_NAME(encode(commandBuffer:batchNormalizationState:inputMomentumVectors:inputVelocityVectors:resultState:));
 
@@ -1075,8 +1075,8 @@
 -(void)             encodeToCommandBuffer: (__nonnull id<MTLCommandBuffer>) commandBuffer
           batchNormalizationGradientState: (MPSCNNBatchNormalizationState* __nonnull) batchNormalizationGradientState
             batchNormalizationSourceState: (MPSCNNBatchNormalizationState* __nonnull) batchNormalizationSourceState
-                     inputMomentumVectors: (nonnull NSArray<MPSVector *>*) inputMomentumVectors
-                     inputVelocityVectors: (nonnull NSArray<MPSVector *>*) inputVelocityVectors
+                     inputMomentumVectors: (nullable NSArray<MPSVector *>*) inputMomentumVectors
+                     inputVelocityVectors: (nullable NSArray<MPSVector *>*) inputVelocityVectors
                               resultState: (nonnull MPSCNNNormalizationGammaAndBetaState *) resultState
 MPS_SWIFT_NAME(encode(commandBuffer:batchNormalizationGradientState:batchNormalizationSourceState:inputMomentumVectors:inputVelocityVectors:resultState:));
 
diff -ruN /tmp/67513-15552/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSNNReshape.h /Applications/Xcode11-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSNNReshape.h
--- /tmp/67513-15552/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSNNReshape.h	2019-06-17 14:07:53.000000000 -0400
+++ /Applications/Xcode11-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSNNReshape.h	2019-06-13 23:53:35.000000000 -0400
@@ -46,7 +46,7 @@
  *              of the forward reshape kernel's source image.
  *
  */
-MPS_CLASS_AVAILABLE_STARTING( macos(10.14.1), ios(12.1), tvos(12.1))
+MPS_CLASS_AVAILABLE_STARTING( macos(10.14.1), ios(12.1), uikitformac(13.0), tvos(12.1))
 @interface MPSNNReshapeGradient : MPSCNNGradientKernel
 
 /*!

```