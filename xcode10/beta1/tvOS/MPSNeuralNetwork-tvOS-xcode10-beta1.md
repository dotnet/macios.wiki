#MPSNeuralNetwork.framework

``` diff
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSCNNBatchNormalization.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSCNNBatchNormalization.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSCNNBatchNormalization.h	2018-04-27 18:53:07.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSCNNBatchNormalization.h	2018-05-18 23:31:19.000000000 -0700
@@ -11,6 +11,7 @@
 
 #include <MPSNeuralNetwork/MPSCNNKernel.h>
 #include <MPSNeuralNetwork/MPSCNNNormalizationWeights.h>
+#include <MPSNeuralNetwork/MPSCNNNeuron.h>
 #include <MPSCore/MPSState.h>
 
 #ifdef __cplusplus
@@ -92,6 +93,51 @@
 -(nullable id<MTLBuffer>) gradientForBeta;
 
 @end    // MPSCNNBatchNormalizationState
+    
+/*!
+ *  @class  MPSCNNNormalizationMeanAndVarianceState
+ *  @description A state which contains mean and variance terms used to apply a
+ *               normalization in a MPSCNNBatchNormalization operation.
+ */
+MPS_CLASS_AVAILABLE_STARTING(macos(10.14), ios(12.0), tvos(12.0))
+@interface MPSCNNNormalizationMeanAndVarianceState : MPSState
+
+/*! @property   mean
+ *  @abstract   A MTLBuffer containing the mean terms.
+ */
+@property (readonly, nonatomic) __nonnull id<MTLBuffer> mean;
+
+/*! @property   variance
+ *  @abstract   A MTLBuffer containing the variance terms.
+ */
+@property (readonly, nonatomic) __nonnull id<MTLBuffer> variance;
+
+/*!
+ *  @abstract   Initialize a MPSCNNNormalizationMeanAndVarianceState object using values
+ *              contained in MTLBuffers.
+ *
+ *  @param      mean        The MTLBuffer containing mean terms.
+ *
+ *  @param      variance    The MTLBuffer containing variance terms.
+ */
+- (nonnull instancetype) initWithMean: (__nonnull id<MTLBuffer>) mean
+                             variance: (__nonnull id<MTLBuffer>) variance;
+
+/*!
+ *  @abstract   Create a temporary MPSCNNNormalizationMeanAndVarianceState suitable
+ *              for a normalization operation on images containing no more than
+ *              the specified number of feature channels.
+ *
+ *  @param      commandBuffer           The command buffer on which the temporary state will
+ *                                      be used.
+ *
+ *  @param      numberOfFeatureChannels The number of feature channels used to size the
+ *                                      state.
+ */
++ (nonnull instancetype) temporaryStateWithCommandBuffer: (__nonnull id<MTLCommandBuffer>) commandBuffer
+                                 numberOfFeatureChannels: (NSUInteger) numberOfFeatureChannels;
+
+@end    // MPSCNNNormalizationMeanAndVarianceState
    
 #pragma mark -
 #pragma mark MPSCNNBatchNormalizationDataSource
@@ -166,6 +212,20 @@
     -(MPSCNNNormalizationGammaAndBetaState * __nullable) updateGammaAndBetaWithCommandBuffer: (nonnull id<MTLCommandBuffer>) commandBuffer
                                                               batchNormalizationState: (MPSCNNBatchNormalizationState* __nonnull) batchNormalizationState;
     
+    /*! @abstract       Compute new mean and variance values using current batch statistics contained within a
+     *                  MPSCNNBatchNormalizationState.  Perform the update using a GPU.
+     *
+     *  @param          commandBuffer               The command buffer on which to encode the update.
+     *
+     *  @param          batchNormalizationState     The MPSCNNBatchNormalizationState object containing the current batch statistics.
+     *
+     *  @return         A MPSCNNNormalizationMeanAndVarianceState object containing updated mean and variance values.  If NULL no
+     *                  update was performed.
+     */
+    -(MPSCNNNormalizationMeanAndVarianceState * __nullable) updateMeanAndVarianceWithCommandBuffer: (nonnull id<MTLCommandBuffer>) commandBuffer
+                                                                            batchNormalizationState: (MPSCNNBatchNormalizationState* __nonnull) batchNormalizationState
+    MPS_AVAILABLE_STARTING(macos(10.14), ios(12.0), tvos(12.0));
+    
     /*! @abstract       Compute new gamma and beta values using current values and gradients contained within a
      *                  MPSCNNBatchNormalizationState.  Perform the update using the CPU.
      *
@@ -176,11 +236,27 @@
      */
     -(BOOL) updateGammaAndBetaWithBatchNormalizationState: (MPSCNNBatchNormalizationState* __nonnull) batchNormalizationState;
     
+    /*! @abstract       Compute new mean and variance values using current batch statistics contained within a
+     *                  MPSCNNBatchNormalizationState.  Perform the update using the CPU.
+     *
+     *  @param          batchNormalizationState     The MPSCNNBatchNormalizationState object containing the current batch statistics.
+     *
+     *  @return         A boolean value indicating if the update was performed.
+     */
+    -(BOOL) updateMeanAndVarianceWithBatchNormalizationState: (MPSCNNBatchNormalizationState* __nonnull) batchNormalizationState
+    MPS_AVAILABLE_STARTING(macos(10.14), ios(12.0), tvos(12.0));
+    
     /*! @abstract       An optional tiny number to use to maintain numerical stability.
      *  @discussion     output_image = (input_image - mean[c]) * gamma[c] / sqrt(variance[c] + epsilon) + beta[c];
      *                  Defalt value if method unavailable: FLT_MIN   */
     -(float) epsilon;
     
+    /*! @abstract   A descriptor describing the neuron activation to be set on the kernel.  If nil
+     *              or with type MPSCNNNeuronTypeNone no neuron function will be applied.
+     */
+    -(MPSNNNeuronDescriptor* __nonnull) fusedNeuronDescriptor
+    MPS_AVAILABLE_STARTING(macos(10.14), ios(12.0), tvos(12.0));
+    
     /*! @abstract       NSSecureCoding compatibility.
      */
     - (void)encodeWithCoder:(NSCoder * __nonnull)aCoder;
@@ -324,11 +400,23 @@
  *  @param      dataSource  The data source which will provide the weights and, optionally, the
  *                          image batch statistics with which to normalize.
  */
--(void) reloadDataSource: (__nonnull id<MPSCNNBatchNormalizationDataSource>) dataSource;
+-(void) reloadDataSource: (__nonnull id<MPSCNNBatchNormalizationDataSource>) dataSource
+MPS_AVAILABLE_STARTING_BUT_DEPRECATED( "Please use -reloadGammaAndBetaFromDataSource and/or -relaodMeanAndVarianceFromDataSource instead.",
+                                      macos(10.13.4, 10.14), ios(11.3,12.0), tvos(11.3, 12.0));
+
+/*!
+ *  @abstract   Reinitialize the filter's gamma and beta values using the data source provided at kernel initialization.
+ */
+-(void) reloadGammaAndBetaFromDataSource MPS_AVAILABLE_STARTING(macos(10.14), ios(12.0), tvos(12.0));
+
+/*!
+ *  @abstract   Reinitialize the filter's mean and variance values using the data source provided at kernel initialization.
+ */
+-(void) reloadMeanAndVarianceFromDataSource MPS_AVAILABLE_STARTING(macos(10.14), ios(12.0), tvos(12.0));
 
 /*!
  *  @abstract   Reload data using new gamma and beta terms contained within an
- *              MPSCNNInstanceNormalizationGradientState object.
+ *              MPSCNNNormalizationGammaAndBetaState object.
  *
  *  @param      commandBuffer               The command buffer on which to encode the reload.
  *
@@ -337,6 +425,19 @@
  */
 -(void) reloadGammaAndBetaWithCommandBuffer: (__nonnull id<MTLCommandBuffer>) commandBuffer
                           gammaAndBetaState: (MPSCNNNormalizationGammaAndBetaState* __nonnull) gammaAndBetaState;
+
+/*!
+ *  @abstract   Reload data using new mean and variance terms contained within an
+ *              MPSCNNNormalizationMeanAndVarianceState object.
+ *
+ *  @param      commandBuffer               The command buffer on which to encode the reload.
+ *
+ *  @param      meanAndVarianceState        The state containing the updated statistics which are to
+ *                                          be reloaded.
+ */
+-(void) reloadMeanAndVarianceWithCommandBuffer: (__nonnull id<MTLCommandBuffer>) commandBuffer
+                          meanAndVarianceState: (MPSCNNNormalizationMeanAndVarianceState* __nonnull) meanAndVarianceState
+ MPS_AVAILABLE_STARTING(macos(10.14), ios(12.0), tvos(12.0));
 @end    // MPSCNNBatchNormalization
     
 /*!
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSCNNConvolution.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSCNNConvolution.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSCNNConvolution.h	2018-04-25 16:14:04.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSCNNConvolution.h	2018-05-31 01:41:13.000000000 -0700
@@ -359,7 +359,9 @@
  *                    where * here denotes convolution.
  *                    group must be 1.
  *                    Weights array returned by MPSCNNConvolutionDataProvier is interpreted as
- *                              Weights [inputFeatureChannels] [channelMultiplier] [kW] [kH]
+ *                              Weights [inputFeatureChannels] [channelMultiplier] [kH] [kW]
+ *                            = Weights [ inputFeatureChannels * channelMultiplier ] [kH] [kW]
+ *                            = Weights [ outputFeatureChannels ] [kH] [kW]
  *
  *                    Currently only channel multipler of 1 is supported i.e. inputFeatureChannels == outputFeatureChannels
  */
@@ -374,6 +376,31 @@
 
 @end
     
+/*! @enum        MPSCNNWeightsQuantizationType
+ *  @discussion A value to specify a type of quantization used to generate quantized UInt weights.
+ *              Same scheme will be used to dequantize weights to fp16 for CNN convolution.
+ *
+ *  @constant   MPSCNNWeightsQuantizationTypeNone       No quantization. Weights are fp16 or fp32
+ *  @constant   MPSCNNWeightsQuantizationTypeLinear     Linear quantization of range in which weights lie in 2^b bins where b
+                                                        is bit depth of quantized coefficients.
+ *  @constant   MPSCNNWeightsQuantizationTypeLookupTable A lookup table of 2^b entries is used to map b-bit quantized weight to floating point value.
+ */
+#if defined(DOXYGEN)
+    typedef enum MPSCNNWeightsQuantizationType
+#else
+    typedef NS_ENUM(uint32_t, MPSCNNWeightsQuantizationType)
+#endif
+    {
+        MPSCNNWeightsQuantizationTypeNone           MPS_ENUM_AVAILABLE_STARTING( macos(10.14), ios(11.0), tvos(11.0)) MPS_SWIFT_NAME(none) = 0,
+        MPSCNNWeightsQuantizationTypeLinear         MPS_ENUM_AVAILABLE_STARTING( macos(10.14), ios(11.0), tvos(11.0)) MPS_SWIFT_NAME(none) = 1,
+        MPSCNNWeightsQuantizationTypeLookupTable    MPS_ENUM_AVAILABLE_STARTING( macos(10.14), ios(11.0), tvos(11.0)) MPS_SWIFT_NAME(none) = 2,
+    }
+#if defined(DOXYGEN)
+    MPSCNNWeightsQuantizationType
+#endif
+    ;
+
+    
 @class MPSCNNConvolution;
 @protocol MPSCNNConvolutionDataSource;
 /*!
@@ -410,7 +437,7 @@
  *
  *              2) For a CPU side update, once the weights and biases in the data source provider are updated as above, the original MPSCNNConvolution and
  *                 MPSCNNConvolutionGradient objects need to be updated with the new weigths and biases by calling the
- *                       -(void) reloadWeightsAndBiasesWithDataSource:(id<MPSDataSourceProvider>)
+ *                       -(void) reloadWeightsAndBiasesFromDataSource
  *                 method. Again application needs to call [gradientState synchronizeOnCommandBuffer:] before touching data on CPU side.
  *
  *              3) The above CPU side update requires command buffer to be done. If the application doesn't want to update its data source provider object and would prefer to directly
@@ -598,7 +625,10 @@
      */
     -(NSString*__nullable) label;
    
-    /* MPSDataTypeUInt8 weight containers must implement one and only one of the following optional methods: */
+    /* MPSDataTypeUInt8 weight containers must implement one of the following optional methods.
+       If quantizationMode method returns linear, rangesForUInt8Kernel must be implemented.
+       If quantizationMode method returns lookupTable, lookupTableForUInt8Kernel should be returned.
+     */
 @optional
     /*! @abstract       A list of per-output channel limits that describe the 8-bit range
      *  @discussion     This returns a pointer to an array of vector_float2[outputChannelCount] 
@@ -620,6 +650,12 @@
      */
     -(float * __nonnull) lookupTableForUInt8Kernel;
     
+    /*! @abstract       Quantizaiton type of weights. If it returns MPSCNNWeightsQuantizationTypeLookupTable,
+     *                  lookupTableForUInt8Kernel method must be implmented. if it returns MPSCNNWeightsQuantizationTypeLookupLinear,
+     *                  rangesForUInt8Kernel method must be implemented.
+     */
+    -(MPSCNNWeightsQuantizationType) weightsQuantizationType;
+    
     /*! @abstract   Callback for the MPSNNGraph to update the convolution weights on GPU.
      *  @param      commandBuffer   The command buffer on which to do the update.
      *                              MPSCNNConvolutionGradientNode.MPSNNTrainingStyle controls where you want your update
@@ -631,8 +667,8 @@
      *              weights in the MPSNNGraph  */
     -(MPSCNNConvolutionWeightsAndBiasesState* __nullable) updateWithCommandBuffer: (__nonnull id<MTLCommandBuffer>) commandBuffer
                                                                     gradientState: (MPSCNNConvolutionGradientState* __nonnull) gradientState
-                                                                      sourceState: (MPSCNNConvolutionWeightsAndBiasesState* __nonnull) sourceState;
-                                                                                        //MPS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), tvos(11.3));
+                                                                      sourceState: (MPSCNNConvolutionWeightsAndBiasesState* __nonnull) sourceState
+                                                                                        MPS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), tvos(11.3));
     
     /*! @abstract   Callback for the MPSNNGraph to update the convolution weights on CPU.
      *                               MPSCNNConvolutionGradientNode.MPSNNTrainingStyle controls where you want your update
@@ -648,8 +684,8 @@
      * @return                      TRUE if success/no error, FALSE in case of failure.
      */
     - (BOOL) updateWithGradientState: (MPSCNNConvolutionGradientState* __nonnull) gradientState
-                         sourceState: (MPSCNNConvolutionWeightsAndBiasesState* __nonnull) sourceState;
-                                     //MPS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), tvos(11.3));
+                         sourceState: (MPSCNNConvolutionWeightsAndBiasesState* __nonnull) sourceState
+                                         MPS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), tvos(11.3));
 
 @end
     
@@ -722,7 +758,7 @@
 @property   (readonly, nonatomic) NSUInteger           channelMultiplier;
 
 /*! @abstract    Precision of accumulator used in convolution.
- *  @discussion  See MPSNeuralNetworkTypes.h for discussion. Default is MPSNNConvolutionAccumulatorPrecisionOptionHalf.
+ *  @discussion  See MPSNeuralNetworkTypes.h for discussion. Default is MPSNNConvolutionAccumulatorPrecisionOptionFloat.
  */
 @property   (readwrite, nonatomic) MPSNNConvolutionAccumulatorPrecisionOption accumulatorPrecisionOption
                                                                       MPS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), tvos(11.3));
@@ -741,6 +777,32 @@
                                weights: (nonnull id <MPSCNNConvolutionDataSource>) weights NS_DESIGNATED_INITIALIZER
                                         MPS_AVAILABLE_STARTING(macos(10.13), ios(11.0), tvos(11.0));
 
+/*!
+ *  @abstract   Initializes a convolution kernel
+ *              WARNING:                        This API is depreated and will be removed in the future. It cannot be used
+ *                                              when training. Also serialization/unserialization wont work for MPSCNNConvolution
+ *                                              objects created with this init. Please move onto using initWithDevice:weights:.
+ *  @param      device                          The MTLDevice on which this MPSCNNConvolution filter will be used
+ *  @param      convolutionDescriptor           A pointer to a MPSCNNConvolutionDescriptor.
+ *  @param      kernelWeights                   A pointer to a weights array.  Each entry is a float value. The number of entries is =
+ *                                              inputFeatureChannels * outputFeatureChannels * kernelHeight * kernelWidth
+ *                                              The layout of filter weight is so that it can be reinterpreted as 4D tensor (array)
+ *                                              weight[ outputChannels ][ kernelHeight ][ kernelWidth ][ inputChannels / groups ]
+ *                                              Weights are converted to half float (fp16) internally for best performance.
+ *  @param      biasTerms                       A pointer to bias terms to be applied to the convolution output.  Each entry is a float value.
+ *                                              The number of entries is = numberOfOutputFeatureMaps
+ *  @param      flags                           Currently unused. Pass MPSCNNConvolutionFlagsNone
+ *
+ *  @return     A valid MPSCNNConvolution object or nil, if failure.
+ */
+-(nonnull instancetype) initWithDevice: (nonnull id <MTLDevice>) device
+                 convolutionDescriptor: (const MPSCNNConvolutionDescriptor * __nonnull) convolutionDescriptor
+                         kernelWeights: (const float * __nonnull) kernelWeights
+                             biasTerms: (const float * __nullable) biasTerms
+                                 flags: (MPSCNNConvolutionFlags) flags  NS_DESIGNATED_INITIALIZER
+        MPS_AVAILABLE_STARTING_BUT_DEPRECATED( "Please use  -initWithDevice:convolutionDescriptor:weights: instead.",
+                                                ios(10.0, 11.0), tvos(10.0, 11.0) );
+
 /*! @abstract NSSecureCoding compatability
  *  @discussion While the standard NSSecureCoding/NSCoding method
  *              -initWithCoder: should work, since the file can't
@@ -797,13 +859,15 @@
                                                                     MPS_SWIFT_NAME( temporaryResultStateBatch(commandBuffer:sourceImage:sourceStates:destinationImage:));
 
 /*! @abstract   CPU side reload. Reload the updated weights and biases from data provider into internal weights and bias buffers. Weights and biases
- *              gradients needed for update are obtained from MPSCNNConvolutionGradientState object.
- *
- *  @param      dataSource         The data source which has been updated with weights and biases gradeint from MPSCNNConvolutionGradientState object
- *                                 passed into MPSCNNConvolution and MPSCNNConvolutionGradient encode calls.
+ *              gradients needed for update are obtained from MPSCNNConvolutionGradientState object. Data provider passed in init call is used for this purpose.
  */
+-(void) reloadWeightsAndBiasesFromDataSource
+            MPS_AVAILABLE_STARTING(macos(10.14), ios(12.0), tvos(12.0));
+
+/*! Deprecated. dataSource will be ignored. */
 -(void) reloadWeightsAndBiasesWithDataSource: (__nonnull id<MPSCNNConvolutionDataSource>) dataSource
-                                        MPS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), tvos(11.3));
+            MPS_AVAILABLE_STARTING_BUT_DEPRECATED("Please use -reloadWeightsAndBiasesFromDataSource instead. ", macos(10.13.4, 10.14), ios(11.3, 12.0), tvos(11.3, 12.0));
+
 
 /*! @abstract   GPU side reload. Reload the updated weights and biases from update buffer produced by application enqueued metal kernel into internal weights
  *              and biases buffer. Weights and biases gradients needed for update are obtained from MPSCNNConvolutionGradientState object's gradientForWeights and gradientForBiases metal buffer.
@@ -925,8 +989,8 @@
  *                   ii) set primatryOffset to offset in E at which valid data starts and make sure data outside is zeroed.
  *              2) secondaryOffset should be set to what offset property of MPSCNNConvolution was set to in forward pass.
  *
- *              Currently back propagation for gradients is only supported for regualar convolution. Back propagation
- *              for depthwise convolution and sub-pixel convolution are not supported. So channelMultiplier and subPixelScaleFactor must be one.
+ *              Currently back propagation for gradients is only supported for regualar convolution and depthwise convolution. Back propagation
+ *              sub-pixel convolution are not supported. So channelMultiplier and subPixelScaleFactor must be one.
 */
 MPS_CLASS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), tvos(11.3))
 @interface  MPSCNNConvolutionGradient : MPSCNNGradientKernel
@@ -949,6 +1013,13 @@
  */
 @property(readonly, nonatomic) NSUInteger      groups;
 
+/*! @abstract   Channel multiplier.
+ *  @discussion For convolution created with MPSCNNDepthWiseConvolutionDescriptor, it is the number of
+ *              output feature channels for each input channel. See MPSCNNDepthWiseConvolutionDescriptor for more details.
+ *              Default is 0 which means regular CNN convolution. Currently only channelMultiplier of 1 is supported i.e. inputChannels == outputChannels
+ */
+@property   (readonly, nonatomic) NSUInteger           channelMultiplier;
+
 /*! @property   dataSource
  *  @abstract   dataSource with which gradient object was created
  */
@@ -969,10 +1040,12 @@
  *               application may already have weights/biases on disk through convolution, it can
  *               save disk space by setting this property false so convolution gradient object does not end up storing another copy of weights/biases.
  *               Default is NO. When application decides to set it to NO, it MUST call
- *                              -(void) reloadWeightsAndBiasesWithDataSource: (__nonnull id<MPSCNNConvolutionDataSource>) dataSource
+ *                              -(void) reloadWeightsAndBiasesFromDataSource
  *               after initWithCoder has initialized convolution object.
  */
-@property   (readwrite, nonatomic) BOOL serializeWeightsAndBiases;
+@property   (readwrite, nonatomic) BOOL serializeWeightsAndBiases
+                            MPS_AVAILABLE_STARTING_BUT_DEPRECATED( "This is deprecated and doesn't do anything. It is here for backward compatibility. MPSCNNConvolutionGradient doesn't serialize weights. It gets weight from state.convolution.dataSource on first use i.e. first encodeToCommandBuffer call",
+                                      macos(10.13.4, 10.14), ios(11.3, 12.0), tvos(11.3, 12.0) );
 
 /*!
  *  @abstract   Initializes a convolution gradient (with respect to weights and bias) object.
@@ -1004,12 +1077,9 @@
 -(nonnull instancetype) initWithDevice: (nonnull id <MTLDevice>) device NS_UNAVAILABLE;
 
 /*! @abstract   CPU side reload. Reload the updated weights and biases from data provider into internal weights and bias buffers. Weights and biases
- *              gradients needed for update are obtained from MPSCNNConvolutionGradientState object.
- *
- *  @param      dataSource         The data source which has been updated with weights and biases gradeint from MPSCNNConvolutionGradientState object
- *                                 passed into MPSCNNConvolution and MPSCNNConvolutionGradient encode calls.
+ *              gradients needed for update are obtained from MPSCNNConvolutionGradientState object. Data provider passed in init call is used for this purpose.
  */
--(void) reloadWeightsAndBiasesWithDataSource: (__nonnull id<MPSCNNConvolutionDataSource>) dataSource;
+-(void) reloadWeightsAndBiasesFromDataSource;
 
 /*! @abstract   GPU side reload. Reload the updated weights and biases from update buffer produced by application enqueued metal kernel into internal weights
  *              and biases buffer. Weights and biases gradients needed for update are obtained from MPSCNNConvolutionGradientState object's gradientForWeights and gradientForBiases metal buffer.
@@ -1063,11 +1133,26 @@
 @interface  MPSCNNFullyConnected : MPSCNNConvolution
 
 /*!
- *  @abstract   Initializes a fully connected kernel.
- *
+ *  @abstract   Initializes a fully connected kernel
  *  @param      device                          The MTLDevice on which this MPSCNNFullyConnected filter will be used
- *  @param      fullyConnectedDescriptor        A pointer to a MPSCNNConvolutionDescriptor. strideInPixelsX, strideInPixelsY and group
- *                                              properties of fullyConnectedDescriptor must be set to 1 (default).
+ *  @param      weights                         A pointer to a object that conforms to the MPSCNNConvolutionDataSource
+ *                                              protocol. The MPSCNNConvolutionDataSource protocol declares the methods that an
+ *                                              instance of MPSCNNFullyConnected uses to obtain the weights and bias terms
+ *                                              for the CNN fully connected filter.
+ *
+ *  @return     A valid MPSCNNFullyConnected object or nil, if failure.
+ */
+-(nonnull instancetype) initWithDevice: (nonnull id <MTLDevice>) device
+                               weights: (nonnull id <MPSCNNConvolutionDataSource>) weights NS_DESIGNATED_INITIALIZER
+                                                MPS_AVAILABLE_STARTING(macos(10.13), ios(11.0), tvos(11.0));
+
+/*!
+ *  @abstract   Initializes a convolution kernel
+ *              WARNING:                        This API is depreated and will be removed in the future. It cannot be used
+ *                                              when training. Also serialization/unserialization wont work for MPSCNNConvolution
+ *                                              objects created with this init. Please move onto using initWithDevice:weights:.
+ *  @param      device                          The MTLDevice on which this MPSCNNConvolution filter will be used
+ *  @param      convolutionDescriptor           A pointer to a MPSCNNConvolutionDescriptor.
  *  @param      kernelWeights                   A pointer to a weights array.  Each entry is a float value. The number of entries is =
  *                                              inputFeatureChannels * outputFeatureChannels * kernelHeight * kernelWidth
  *                                              The layout of filter weight is so that it can be reinterpreted as 4D tensor (array)
@@ -1080,26 +1165,12 @@
  *  @return     A valid MPSCNNConvolution object or nil, if failure.
  */
 -(nonnull instancetype) initWithDevice: (nonnull id <MTLDevice>) device
-                 convolutionDescriptor: (const MPSCNNConvolutionDescriptor * __nonnull) fullyConnectedDescriptor
+                 convolutionDescriptor: (const MPSCNNConvolutionDescriptor * __nonnull) convolutionDescriptor
                          kernelWeights: (const float * __nonnull) kernelWeights
                              biasTerms: (const float * __nullable) biasTerms
                                  flags: (MPSCNNConvolutionFlags) flags  NS_DESIGNATED_INITIALIZER
-        MPS_AVAILABLE_STARTING_BUT_DEPRECATED( "Please use  -initWithDevice:convolutionDescriptor:weights: instead.",
-                                               ios(10.0, 11.0), tvos(10.0, 11.0) );
-
-/*!
- *  @abstract   Initializes a fully connected kernel
- *  @param      device                          The MTLDevice on which this MPSCNNFullyConnected filter will be used
- *  @param      weights                         A pointer to a object that conforms to the MPSCNNConvolutionDataSource
- *                                              protocol. The MPSCNNConvolutionDataSource protocol declares the methods that an
- *                                              instance of MPSCNNFullyConnected uses to obtain the weights and bias terms
- *                                              for the CNN fully connected filter.
- *
- *  @return     A valid MPSCNNFullyConnected object or nil, if failure.
- */
--(nonnull instancetype) initWithDevice: (nonnull id <MTLDevice>) device
-                               weights: (nonnull id <MPSCNNConvolutionDataSource>) weights NS_DESIGNATED_INITIALIZER
-                                                MPS_AVAILABLE_STARTING(macos(10.13), ios(11.0), tvos(11.0));
+                MPS_AVAILABLE_STARTING_BUT_DEPRECATED( "Please use  -initWithDevice:convolutionDescriptor:weights: instead.",
+                                                            ios(10.0, 11.0), tvos(10.0, 11.0) );
 
 /*! @abstract NSSecureCoding compatability
  *  @discussion While the standard NSSecureCoding/NSCoding method
@@ -1306,7 +1377,7 @@
 @property(readonly, nonatomic) NSUInteger      groups;
 
 /*! @abstract    Precision of accumulator used in convolution.
- *  @discussion  See MPSNeuralNetworkTypes.h for discussion. Default is MPSNNConvolutionAccumulatorPrecisionOptionHalf.
+ *  @discussion  See MPSNeuralNetworkTypes.h for discussion. Default is MPSNNConvolutionAccumulatorPrecisionOptionFloat.
  */
 @property   (readwrite, nonatomic) MPSNNConvolutionAccumulatorPrecisionOption accumulatorPrecisionOption
                                                     MPS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), tvos(11.3));
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSCNNInstanceNormalization.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSCNNInstanceNormalization.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSCNNInstanceNormalization.h	2018-04-27 18:53:07.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSCNNInstanceNormalization.h	2018-05-31 01:40:37.000000000 -0700
@@ -1,3 +1,12 @@
+
+/*!
+ *  @header MPSCNNInstanceNormalization.h
+ *  @framework MetalPerformanceShaders.framework
+ *
+ *  @copyright Copyright (c) 2018 Apple Inc. All rights reserved.
+ *  @abstract MPSKernels to do instance normalization and training
+ */
+
 #ifndef MPSCNNInstanceNormalization_h
 #define MPSCNNInstanceNormalization_h
 
@@ -204,7 +213,14 @@
  *  @param      dataSource  The data source which will provide the gamma and beta terms
  *                          to scale and bias the normalized result respectively.
  */
--(void) reloadDataSource: (__nonnull id<MPSCNNInstanceNormalizationDataSource>) dataSource;
+-(void) reloadDataSource: (__nonnull id<MPSCNNInstanceNormalizationDataSource>) dataSource
+MPS_AVAILABLE_STARTING_BUT_DEPRECATED( "Please use -reloadGammaAndBetaFromDataSource instead.",
+                                      macos(10.13.4, 10.14), ios(11.3,12.0), tvos(11.3, 12.0));
+
+/*!
+ *  @abstract   Reinitialize the filter using the data source provided at kernel initialization.
+ */
+-(void) reloadGammaAndBetaFromDataSource MPS_AVAILABLE_STARTING(macos(10.14), ios(12.0), tvos(12.0));
 
 /*!
  *  @abstract   Reload data using new gamma and beta terms contained within an
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSCNNLoss.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSCNNLoss.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSCNNLoss.h	2018-04-27 18:53:07.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSCNNLoss.h	2018-05-31 01:41:13.000000000 -0700
@@ -156,6 +156,28 @@
  */
 -(nonnull MPSImage*) lossImage;
 
+/*!
+ *  @abstract   Labels image accessor method.
+ *  @return     An autoreleased MPSImage object, containing the labels data.
+ *              The labels data is populated in the -initWithDevice call.
+ *
+ *              In order to gaurantee that the image is correctly synchronized for CPU side access,
+ *              it is the application's responsibility to call the [gradientState synchronizeOnCommandBuffer:]
+ *              method before accessing the data in the image.
+ */
+-(nonnull MPSImage*) labelsImage;
+
+/*!
+ *  @abstract   Weights image accessor method.
+ *  @return     An autoreleased MPSImage object, containing the weights data.
+ *              The weights data is populated in the -initWithDevice call.
+ *
+ *              In order to gaurantee that the image is correctly synchronized for CPU side access,
+ *              it is the application's responsibility to call the [gradientState synchronizeOnCommandBuffer:]
+ *              method before accessing the data in the image.
+ */
+-(nonnull MPSImage*) weightsImage;
+
 @end /* MPSCNNLossLabels */
     
 
@@ -532,6 +554,257 @@
 @end /* MPSCNNLoss */
 
 
+
+
+#pragma mark -
+#pragma mark MPSCNNYOLOLossDescriptor
+
+/*!
+ *  @class      MPSCNNYOLOLossDescriptor
+ *  @dependency This depends on Metal.framework.
+ *  @discussion The MPSCNNYOLOLossDescriptor specifies a loss filter descriptor
+ *              that is used to create a MPSCNNLoss filter. The MPSCNNYOLOLoss is a filter that
+ *              has been specialized for object detection tasks and follows a specific layout
+ *              for the feature-channels of the input, output, weight and label data.
+ *
+ *              The layout of the data within the feature-channels is as follows:
+ *
+ *                  Each anchorbox uses ( 2+2+1 + numberOfClasses = 5 + numberOfClasses ) feature channels.
+ *
+ *              Therefore the total number of feature channels used is: (5 + numberOfClasses) * numberOfAnchorBoxes.
+ *              The first feature channel for anchorbox index 'anchorIdx' is at fcIndex = (5 + numberOfClasses) * anchorIdx,
+ *              and the feature channels within each anchorbox are stored in the layout: 'XYWHCFFFFFF...', where (XY) are
+ *              the so-called raw x and y coordinates of the bounding box within each gridcell and (WH) are the corresponding
+ *              width and height. 'C' signifies a confidence for having an object in the cell and FFFFF... are the feature channel
+ *              values for each class of object to be classified in the object detector.
+ *
+ *              The YOLO-loss filter works by operating mostly independently on each anchorbox:
+ *                  *   The XY-channels of the inputs are first transformed to relative XY-values by applying the sigmoid-neuron on them,
+ *                      after which they are passed through the loss function defined by @ref XYLossDescriptor, which is typically chosen
+ *                      to be the @ref MPSCNNLossTypeMeanSquaredError type loss function.
+ *                  *   The WH-channels contain the raw width and height of the bounding box and they are operated with the
+ *                      loss function defined by @ref WHLossDescriptor, which is typically of type @ref MPSCNNLossTypeHuber.
+ *                  *   The C-channel contains the confidence value of having an object in the bounding box and it is operated
+ *                      by the loss function defined by @ref confidenceLossDescriptor, which is typically chosen to be
+ *                      @ref MPSCNNLossTypeSigmoidCrossEntropy.
+ *                  *   The FFFFF... (number of channels is number of classes) channels contains the raw feature channels for
+ *                      object classes, used to identify which objects are the most probable ones in the bounding box and
+ *                      these channels are passed through the loss function defined by @ref classesLossDescriptor, which in
+ *                      typical cases is of the type @ref MPSCNNLossTypeSoftMaxCrossEntropy.
+ *
+ *              For details on how to set up the label values and anchorboxes see https://arxiv.org/abs/1612.08242
+ */
+MPS_CLASS_AVAILABLE_STARTING(macos(10.14), ios(12), tvos(12))
+@interface MPSCNNYOLOLossDescriptor : NSObject <NSCopying>
+
+/*! @property   XYLossDescriptor
+ *  @abstract   The type of a loss filter.
+ *  @discussion This parameter specifies the type of a loss filter.
+ */
+@property (readwrite, nonatomic, nonnull, retain) MPSCNNLossDescriptor *XYLossDescriptor;
+
+/*! @property   WHLossDescriptor
+ *  @abstract   The type of a loss filter.
+ *  @discussion This parameter specifies the type of a loss filter.
+ */
+@property (readwrite, nonatomic, nonnull, retain) MPSCNNLossDescriptor *WHLossDescriptor;
+
+/*! @property   confidenceLossDescriptor
+ *  @abstract   The type of a loss filter.
+ *  @discussion This parameter specifies the type of a loss filter.
+ */
+@property (readwrite, nonatomic, nonnull, retain) MPSCNNLossDescriptor *confidenceLossDescriptor;
+
+/*! @property   classesLossDescriptor
+ *  @abstract   The type of a loss filter.
+ *  @discussion This parameter specifies the type of a loss filter.
+ */
+@property (readwrite, nonatomic, nonnull, retain) MPSCNNLossDescriptor *classesLossDescriptor;
+
+/*! @property   reductionType
+ *  @abstract   ReductionType shared accross all losses (so they may generate same sized output)
+ */
+@property (readwrite, nonatomic) MPSCNNReductionType reductionType;
+
+/*! @property   rescore
+ *  @abstract   Rescore pertains to multiplying the confidence groundTruth with IOU (intersection over union)
+ *              of predicted bounding box and the groundTruth boundingBox. Default is YES
+ */
+@property (readwrite, nonatomic) BOOL rescore;
+
+/*! @property   scaleXY
+ *  @abstract   scale factor for XY loss and loss gradient default is 10.0
+ */
+@property (readwrite, nonatomic) float scaleXY;
+
+/*! @property   scaleWH
+ *  @abstract   scale factor for WH loss and loss gradient default is 10.0
+ */
+@property (readwrite, nonatomic) float scaleWH;
+
+/*! @property   scaleNoObject
+ *  @abstract   scale factor for no object confidence loss and loss gradient default is 5.0
+ */
+@property (readwrite, nonatomic) float scaleNoObject;
+
+/*! @property   scaleObject
+ *  @abstract   scale factor for no object confidence loss and loss gradient default is 100.0
+ */
+@property (readwrite, nonatomic) float scaleObject;
+
+/*! @property   scaleClass
+ *  @abstract   scale factor for no object classes loss and loss gradient default is 2.0
+ */
+@property (readwrite, nonatomic) float scaleClass;
+
+/*! @property   pos_iou
+ *  @abstract   If the prediction IOU with groundTruth is higher than this
+ *              value we consider it a confident object presence, default is 0.7
+ */
+@property (readwrite, nonatomic) float minIOUForObjectPresence;
+
+/*! @property   neg_iou
+ *  @abstract   If the prediction IOU with groundTruth is lower than this
+ *              value we consider it a confident object absence, default is 0.3
+ */
+@property (readwrite, nonatomic) float maxIOUForObjectAbsence;
+
+/*! @property   numberOfAnchorBoxes
+ *  @abstract   number of anchor boxes used to detect object per grid cell
+ */
+@property (readwrite, nonatomic) NSUInteger numberOfAnchorBoxes;
+
+/*! @property   anchorBoxes
+ *  @abstract   NSData containing the width and height for numberOfAnchorBoxes anchor boxes
+ */
+@property (readwrite, nonatomic, nonnull, retain) NSData *anchorBoxes;
+
+/*
+ * You must use one of the interfaces below instead.
+ */
+-(nonnull instancetype) init NS_UNAVAILABLE;
+
+/*!
+ *  @abstract   Make a descriptor for a MPSCNNYOLOLoss object.
+ *  @param      XYLossType                  The type of spatial position loss filter.
+ *  @param      WHLossType                  The type of spatial size loss filter.
+ *  @param      confidenceLossType          The type of confidence filter.
+ *  @param      classesLossType             The type of classes filter.
+ *  @param      reductionType               The type of a reduction operation to apply.
+ *  @return     A valid MPSCNNYOLOLossDescriptor object or nil, if failure.
+ */
++(nullable MPSCNNYOLOLossDescriptor*) cnnLossDescriptorWithXYLossType:(MPSCNNLossType) XYLossType
+                                                           WHLossType:(MPSCNNLossType) WHLossType
+                                                   confidenceLossType:(MPSCNNLossType) confidenceLossType
+                                                      classesLossType:(MPSCNNLossType) classesLossType
+                                                        reductionType:(MPSCNNReductionType) reductionType
+                                                          anchorBoxes:(NSData*__nonnull) anchorBoxes
+                                                  numberOfAnchorBoxes:(NSUInteger) numberOfAnchorBoxes;
+
+@end /* MPSCNNYOLOLossDescriptor */
+
+
+MPS_CLASS_AVAILABLE_STARTING(macos(10.14), ios(12.0), tvos(12.0))
+@interface MPSCNNYOLOLoss : MPSCNNKernel
+
+/*! @property   lossXY
+ *  @abstract   loss filter for prediction of bounding box position
+ */
+@property (readonly, nonatomic, retain, nonnull) MPSCNNLoss *lossXY;
+
+/*! @property   lossWH
+ *  @abstract   loss filter for prediction of bounding box size
+ */
+@property (readonly, nonatomic, retain, nonnull) MPSCNNLoss *lossWH;
+
+/*! @property   lossConfidence
+ *  @abstract   loss filter for prediction of bounding box probability of presence of object
+ */
+@property (readonly, nonatomic, retain, nonnull) MPSCNNLoss *lossConfidence;
+
+/*! @property   lossClasses
+ *  @abstract   loss filter for prediction of bounding box predicted class of the detected object
+ */
+@property (readonly, nonatomic, retain, nonnull) MPSCNNLoss *lossClasses;
+
+/*!
+ * See MPSCNNYOLOLossDescriptor for information about the following properties.
+ */
+@property (readonly, nonatomic) float scaleXY;
+@property (readonly, nonatomic) float scaleWH;
+@property (readonly, nonatomic) float scaleNoObject;
+@property (readonly, nonatomic) float scaleObject;
+@property (readonly, nonatomic) float scaleClass;
+@property (readonly, nonatomic) float minIOUForObjectPresence;
+@property (readonly, nonatomic) float maxIOUForObjectAbsence;
+@property (readonly, nonatomic) MPSCNNReductionType reductionType;
+@property (readonly, nonatomic) NSUInteger numberOfAnchorBoxes;
+@property (readonly, nonatomic, nonnull, retain) NSData *anchorBoxes;
+
+/*
+ * You must use initWithDevice:lossDescriptor instead.
+ */
+-(nonnull instancetype) initWithDevice: (nonnull id <MTLDevice>) device NS_UNAVAILABLE;
+
+/*!
+ *  @abstract   Initialize the loss filter with a loss descriptor.
+ *  @param      device                   The device the filter will run on.
+ *  @param      lossDescriptor           The loss descriptor.
+ *  @return     A valid MPSCNNLoss object or nil, if failure.
+ */
+-(nonnull instancetype) initWithDevice: (nonnull id <MTLDevice>) device
+                        lossDescriptor: (MPSCNNYOLOLossDescriptor*_Nonnull) lossDescriptor NS_DESIGNATED_INITIALIZER;
+
+/*! @abstract <NSSecureCoding> support */
+-(nullable instancetype) initWithCoder:(NSCoder * __nonnull)aDecoder device:(nonnull id <MTLDevice>) device NS_DESIGNATED_INITIALIZER;
+
+/*! @abstract   Encode a MPSCNNYOLOLoss filter and return a gradient in the destinationImage.
+ *  @discussion This filter consumes the output of a previous layer and the MPSCNNLossLabels object containing
+ *              the target data (labels) and optionally, weights for the labels.
+ *              The destinationImage contains the computed gradient for the loss layer.
+ *              It serves as a source gradient input image to the first gradient layer (in the backward direction).
+ *              For information on the data-layout see @ref MPSCNNYOLOLossDescriptor.
+ *
+ *  @param      commandBuffer       The MTLCommandBuffer on which to encode.
+ *  @param      sourceImage         The source image from the previous filter in the graph (in the inference direction).
+ *  @param      labels              The object containing the target data (labels) and optionally, weights for the labels.
+ *  @param      destinationImage    The MPSImage into which to write the gradient result.
+ */
+-(void) encodeToCommandBuffer: (nonnull id <MTLCommandBuffer>) commandBuffer
+                  sourceImage: (MPSImage * __nonnull) sourceImage
+                       labels: (MPSCNNLossLabels * __nonnull) labels
+             destinationImage: (MPSImage * __nonnull) destinationImage
+MPS_SWIFT_NAME( encode(commandBuffer:sourceImage:labels:destinationImage:));
+
+/*! @abstract   Encode a MPSCNNLoss filter and return a gradient.
+ *  @discussion This -encode call is similar to the encodeToCommandBuffer:sourceImage:labels:destinationImage: above,
+ *              except that it creates and returns the MPSImage with the loss gradient result.
+ *
+ *  @param      commandBuffer       The MTLCommandBuffer on which to encode.
+ *  @param      sourceImage         The source image from the previous filter in the graph (in the inference direction).
+ *  @param      labels              The object containing the target data (labels) and optionally, weights for the labels.
+ *  @return     The MPSImage containing the gradient result.
+ */
+-(MPSImage*__nonnull) encodeToCommandBuffer: (nonnull id <MTLCommandBuffer>) commandBuffer
+                                sourceImage: (MPSImage * __nonnull) sourceImage
+                                     labels: (MPSCNNLossLabels * __nonnull) labels
+MPS_SWIFT_NAME( encode(commandBuffer:sourceImage:labels:));
+
+
+-(void) encodeBatchToCommandBuffer: (nonnull id <MTLCommandBuffer>) commandBuffer
+                      sourceImages: (MPSImageBatch * __nonnull) sourceImage
+                            labels: (MPSCNNLossLabelsBatch * __nonnull) labels
+                 destinationImages: (MPSImageBatch * __nonnull) destinationImage
+MPS_SWIFT_NAME( encode(commandBuffer:sourceImages:labels:destinationImages:));
+
+-(MPSImageBatch*__nonnull) encodeBatchToCommandBuffer: (nonnull id <MTLCommandBuffer>) commandBuffer
+                                         sourceImages: (MPSImageBatch * __nonnull) sourceImage
+                                               labels: (MPSCNNLossLabelsBatch * __nonnull) labels
+MPS_SWIFT_NAME( encode(commandBuffer:sourceImages:labels:));
+
+@end /* MPSCNNYOLOLoss */
+
+
 #ifdef __cplusplus
 }
 #endif
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSCNNNeuron.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSCNNNeuron.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSCNNNeuron.h	2018-04-27 19:13:29.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSCNNNeuron.h	2018-05-31 01:40:37.000000000 -0700
@@ -568,7 +568,6 @@
  *              by setting the parameter b to 6.0f:
  *              https://www.tensorflow.org/api_docs/cc/class/tensorflow/ops/relu6.
  *
- *              The default value of a is 1.0f and the default value of b is 6.0f.
  */
 MPS_CLASS_AVAILABLE_STARTING(macos(10.13), ios(11.0), tvos(11.0))
 @interface  MPSCNNNeuronReLUN : MPSCNNNeuron
@@ -597,8 +596,6 @@
  *  @discussion Specifies the Power neuron filter.
  *              For each pixel, applies the following function: f(x) = (a * x + b) ^ c.
  *
- *              The default value of a is 1.0f, the default value of b is 0.0f, and the
- *              the default value of c is 1.0f.
  */
 MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), tvos(11.3))
 @interface  MPSCNNNeuronPower : MPSCNNNeuron
@@ -629,9 +626,7 @@
  *  @discussion Specifies the Exponential neuron filter.
  *              For each pixel, applies the following function: f(x) = c ^ (a * x + b).
  *
- *              The default value of a is 1.0f, the default value of b is 0.0f, and the
- *              the default value of c is -1.0f. If the value of c is set to the default
- *              value of -1.0f, the base (c) is set to e.
+ *              If the value of c is -1.0f, the base (c) is set to e.
  */
 MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), tvos(11.3))
 @interface  MPSCNNNeuronExponential : MPSCNNNeuron
@@ -662,9 +657,7 @@
  *  @discussion Specifies the Logarithm neuron filter.
  *              For each pixel, applies the following function: f(x) = log_c(a * x + b).
  *
- *              The default value of a is 1.0f, the default value of b is 0.0f, and the
- *              the default value of c is -1.0f. If the value of c is set to the default
- *              value of -1.0f, the base (c) is set to e.
+ *              If the value of c is -1.0f, the base (c) is set to e.
  */
 MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), tvos(11.3))
 @interface  MPSCNNNeuronLogarithm : MPSCNNNeuron
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSCNNNormalization.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSCNNNormalization.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSCNNNormalization.h	2018-04-27 18:53:07.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSCNNNormalization.h	2018-05-18 23:31:19.000000000 -0700
@@ -50,16 +50,6 @@
  */
 @property (readwrite, nonatomic) float   delta;
 
-/*! @property   kernelWidth
- *  @abstract   The width of the filter window
- */
-@property(readonly, nonatomic) NSUInteger       kernelWidth;
-
-/*! @property   kernelHeight
- *  @abstract   The height of the filter window
- */
-@property(readonly, nonatomic) NSUInteger       kernelHeight;
-
 /*!
  *  @abstract  Initialize a spatial normalization filter
  *  @param      device              The device the filter will run on
@@ -140,16 +130,6 @@
  */
 @property (readwrite, nonatomic) float   delta;
 
-/*! @property   kernelWidth
- *  @abstract   The width of the filter window
- */
-@property(readonly, nonatomic) NSUInteger       kernelWidth;
-
-/*! @property   kernelHeight
- *  @abstract   The height of the filter window
- */
-@property(readonly, nonatomic) NSUInteger       kernelHeight;
-
 /*!
  *  @abstract  Initialize a spatial normalization filter
  *  @param      device              The device the filter will run on
@@ -247,16 +227,6 @@
 @property (readwrite, nonatomic) float   ps;
 
 
-/*! @property   kernelWidth
- *  @abstract   The width of the filter window
- */
-@property(readonly, nonatomic) NSUInteger       kernelWidth;
-
-/*! @property   kernelHeight
- *  @abstract   The height of the filter window
- */
-@property(readonly, nonatomic) NSUInteger       kernelHeight;
-
 /*!
  *  @abstract  Initialize a local contrast normalization filter
  *  @param      device              The device the filter will run on
@@ -367,16 +337,6 @@
  */
 @property (readwrite, nonatomic) float   ps;
 
-/*! @property   kernelWidth
- *  @abstract   The width of the filter window
- */
-@property(readonly, nonatomic) NSUInteger       kernelWidth;
-
-/*! @property   kernelHeight
- *  @abstract   The height of the filter window
- */
-@property(readonly, nonatomic) NSUInteger       kernelHeight;
-
 /*!
  *  @abstract  Initialize a local contrast normalization filter
  *  @param      device              The device the filter will run on
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSCNNTypes.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSCNNTypes.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSCNNTypes.h	2018-04-25 16:14:04.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSCNNTypes.h	2018-05-30 21:11:03.000000000 -0700
@@ -23,7 +23,8 @@
 typedef NS_ENUM(uint32_t, MPSCNNLossType)
 #endif
 {
-    MPSCNNLossTypeMeanAbsoluteError             MPS_ENUM_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), tvos(11.3)) = 0,  // Mean Absolute Error
+    MPSCNNLossTypeMeanAbsoluteError             MPS_ENUM_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), tvos(11.3))
+                                                                                  MPS_SWIFT_NAME(meanAbsoluteError) = 0,  // Mean Absolute Error
     MPSCNNLossTypeMeanSquaredError              MPS_ENUM_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), tvos(11.3)),      // Mean Squared Error
     MPSCNNLossTypeSoftMaxCrossEntropy           MPS_ENUM_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), tvos(11.3)),      // SoftMax Cross Entropy
     MPSCNNLossTypeSigmoidCrossEntropy           MPS_ENUM_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), tvos(11.3)),      // Sigmoid Cross Entropy
@@ -54,7 +55,8 @@
 typedef NS_ENUM(int32_t, MPSCNNReductionType)
 #endif
 {
-    MPSCNNReductionTypeNone                     MPS_ENUM_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), tvos(11.3)) = 0,  // No reduction
+    MPSCNNReductionTypeNone                     MPS_ENUM_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), tvos(11.3))
+                                                                                               MPS_SWIFT_NAME(none) = 0,  // No reduction
     MPSCNNReductionTypeSum                      MPS_ENUM_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), tvos(11.3)),      // Sum
     MPSCNNReductionTypeMean                     MPS_ENUM_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), tvos(11.3)),      // Mean
     MPSCNNReductionTypeSumByNonZeroWeights      MPS_ENUM_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), tvos(11.3)),      // Sum divided by the number of non-zero weights
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSCNNUpsampling.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSCNNUpsampling.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSCNNUpsampling.h	2018-02-24 16:34:37.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSCNNUpsampling.h	2018-05-18 23:31:19.000000000 -0700
@@ -46,6 +46,13 @@
  */
 @property(readonly, nonatomic) double      scaleFactorY;
 
+/*! @property   alignCorners
+ *  @abstract   If YES, the centers of the 4 corner pixels of the input and output regions are aligned,
+ *              preserving the values at the corner pixels.
+ *              The default is NO.
+ */
+@property(readonly, nonatomic) BOOL      alignCorners;
+
 /*
  * You must use initWithDevice:scaleFactorX:scaleFactorY instead.
  * You must use one of the sub-classes of MPSCNNUpsampling.
@@ -100,7 +107,21 @@
  */
 -(nonnull instancetype) initWithDevice: (nonnull id <MTLDevice>) device
                    integerScaleFactorX: (NSUInteger) integerScaleFactorX
-                   integerScaleFactorY: (NSUInteger) integerScaleFactorY NS_DESIGNATED_INITIALIZER;
+                   integerScaleFactorY: (NSUInteger) integerScaleFactorY;
+
+/*!
+ *  @abstract  Initialize the bilinear spatial upsampling filter.
+ *  @param     device                   The device the filter will run on.
+ *  @param     integerScaleFactorX      The upsampling factor for the x dimension.
+ *  @param     integerScaleFactorY      The upsampling factor for the y dimension.
+ *  @param     alignCorners             Specifier whether the centers of the 4 corner pixels of the input and output regions are aligned,
+ *                                      preserving the values at the corner pixels.
+ *  @return    A valid MPSCNNUpsamplingBilinear object or nil, if failure.
+ */
+-(nonnull instancetype) initWithDevice: (nonnull id <MTLDevice>) device
+                   integerScaleFactorX: (NSUInteger) integerScaleFactorX
+                   integerScaleFactorY: (NSUInteger) integerScaleFactorY
+                          alignCorners: (BOOL) alignCorners NS_DESIGNATED_INITIALIZER;
 
 @end    /* MPSCNNUpsamplingBilinear */
 
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSMatrixBatchNormalization.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSMatrixBatchNormalization.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSMatrixBatchNormalization.h	1969-12-31 16:00:00.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSMatrixBatchNormalization.h	2018-05-30 21:11:03.000000000 -0700
@@ -0,0 +1,353 @@
+/*!
+ *  @header MPSMatrixBatchNormalization.h
+ *  @framework MetalPerformanceShaders.framework
+ *
+ *  @copyright Copyright (c) 2018 Apple Inc. All rights reserved.
+ *  @abstract Batch normalization of arrays stored as MPSMatrix objects.
+ */
+
+
+#ifndef MPSMatrixBatchNormalization_h
+#define MPSMatrixBatchNormalization_h
+
+#include <MPSNeuralNetwork/MPSCNNNeuronType.h>
+#include <MPSMatrix/MPSMatrix.h>
+
+#ifdef __cplusplus
+extern "C" {
+#endif
+
+/*!
+ *  @class      MPSMatrixBatchNormalization
+ *
+ *  @dependency This depends on Metal.framework.
+ *
+ *  @abstract   Applies a batch normalization to a matrix.
+ *
+ *  @discussion A MPSMatrixBatchNormalization object computes the batch normalization
+ *              of a collection of feature vectors stored in an MPSMatrix.
+ *
+ *              Feature vectors are stored in a row of the supplied input matrix and the
+ *              normalization is performed along columns:
+ *
+ *                  y[i,j] = gamma[j] * (x[i,j] - mean(x[:,j])) / (variance(x[:,j]) + epsilon) + beta[j]
+ *
+ *              where gamma and beta are supplied weight and bias factors and epsilon is a small value added
+ *              to the variance.
+ *
+ *              Optionally a neuron activation function may be applied to the result.
+ *
+ */
+MPS_CLASS_AVAILABLE_STARTING( macos(10.14), ios(12.0), tvos(12.0))
+@interface MPSMatrixBatchNormalization : MPSMatrixUnaryKernel
+
+/*! @property   sourceNumberOfFeatureVectors
+ *
+ *  @discussion The number of input vectors which make up the input array.  This
+ *              is equivalent to the number of rows to consider from the primary
+ *              source matrix.
+ *              This property is modifiable and defaults to NSUIntegerMax.  At encode
+ *              time the larger of this property or the available number of inputs is
+ *              used.  The value of NSUIntegerMax thus indicates that all available input
+ *              rows (beginning at sourceMatrixOrigin.x) should be considered.
+ */
+@property (readwrite, nonatomic) NSUInteger sourceNumberOfFeatureVectors;
+
+/*! @property   sourceInputFeatureChannels
+ *
+ *  @discussion The input size to to use in the operation.  This is equivalent to the
+ *              number of columns in the primary (input array) source matrix to consider
+ *              and the number of channels to produce for the output matrix.
+ *              This property is modifiable and defaults to NSUIntegerMax.  At encode
+ *              time the larger of this property or the available input size is used.
+ *              The value of NSUIntegerMax thus indicates that all available columns in
+ *              the input array (beginning at sourceMatrixOrigin.y) should be considered.
+ *              Defines also the number of output feature channels.
+ *              Note: The value used in the operation will be
+ *              MIN(inputMatrix.columns - sourceMatrixOrigin.y, sourceInputFeatureChannels)
+ */
+@property (readwrite, nonatomic) NSUInteger sourceInputFeatureChannels;
+
+
+/*! @property   epsilon
+ *
+ *  @discussion A small value to add to the variance when normalizing the inputs.  Defaults
+ *              to FLT_MIN upon initialization.
+ */
+@property (readwrite, nonatomic) float epsilon;
+
+/*! @property   computeStatistics
+ *
+ *  @discussion If YES the batch statistics will be computed prior to performing the normalization.
+ *              Otherwise the provided statistics will be used.  Defaults to NO at initialization
+ *              time.
+ */
+@property (readwrite, nonatomic) BOOL computeStatistics;
+
+/*!
+ *  @abstract   Specifies a neuron activation function to be used.
+ *
+ *  @discussion This method can be used to add a neuron activation funtion of given type with
+ *              associated scalar parameters A, B, and C that are shared across all output values.
+ *              Note that this method can only be used to specify neurons which are specified by three (or fewer)
+ *              parameters shared across all output values (or channels, in CNN nomenclature). It is an error to call
+ *              this method for neuron activation functions like MPSCNNNeuronTypePReLU,
+ *              which require per-channel parameter values.  An MPSMatrixNeuron kernel is initialized
+ *              with a default neuron function of MPSCNNNeuronTypeNone.
+ *
+ *  @param      neuronType      Type of neuron activation function. For full list see MPSCNNNeuronType.h
+ *  @param      parameterA      parameterA of neuron activation that is shared across all output values.
+ *  @param      parameterB      parameterB of neuron activation that is shared across all output values.
+ *  @param      parameterC      parameterC of neuron activation that is shared across all output values.
+ */
+-(void) setNeuronType: (MPSCNNNeuronType) neuronType
+           parameterA: (float) parameterA
+           parameterB: (float) parameterB
+           parameterC: (float) parameterC;
+
+/*!
+ *  @abstract   Getter funtion for neuronType set using setNeuronType:parameterA:parameterB:parameterC method
+ */
+-(MPSCNNNeuronType) neuronType;
+
+/*!
+ *  @abstract   Getter funtion for neuronType set using setNeuronType:parameterA:parameterB:parameterC method
+ */
+-(float) neuronParameterA;
+
+/*!
+ *  @abstract   Getter funtion for neuronType set using setNeuronType:parameterA:parameterB:parameterC method
+ */
+-(float) neuronParameterB;
+
+/*!
+ *  @abstract   Getter funtion for neuronType set using setNeuronType:parameterA:parameterB:parameterC method
+ */
+-(float) neuronParameterC;
+
+-(nonnull instancetype) initWithDevice: (nonnull id <MTLDevice>) device
+NS_DESIGNATED_INITIALIZER;
+
+/*!
+ *  @abstract   Encode a MPSMatrixBatchNormalization object to a command buffer.
+ *
+ *  @param      commandBuffer       A valid MTLCommandBuffer to receive the encoded kernel.
+ *
+ *  @param      inputMatrix         A valid MPSMatrix object which specifies the input array.
+ *
+ *  @param      meanVector          A valid MPSVector object containing batch mean values to be used
+ *                                  to normalize the inputs if computeStatistics is NO.  If
+ *                                  computeStatistics is YES the resulting batch mean values
+ *                                  will be returned in this array.
+ *
+ *  @param      varianceVector      A valid MPSVector object containing batch variance values to be used
+ *                                  to normalize the inputs if computeStatistics is NO.  If
+ *                                  computeStatistics is YES the resulting batch variance values
+ *                                  will be returned in this array.
+ *
+ *  @param      gammaVector         A valid MPSVector object which specifies the gamma terms, or
+ *                                  a null object to indicate that no scaling is to be applied.
+ *
+ *  @param      betaVector          A valid MPSVector object which specifies the beta terms, or
+ *                                  a null object to indicate that no values are to be added.
+ *
+ *  @param      resultMatrix        A valid MPSMatrix object which specifies the output array.
+ *
+ *  @discussion Encodes the operation to the specified command buffer.  resultMatrix
+ *              must be large enough to hold a
+ *                  MIN(sourceNumberOfFeatureVectors, inputMatrix.rows - sourceMatrixOrigin.x)
+ *                  x
+ *                  MIN(inputMatrix.columns - sourceMatrixOrigin.y, sourceInputFeatureChannels) array.
+ *
+ *              Let numChannels = MIN(inputMatrix.columns - sourceMatrixOrigin.y, sourceInputFeatureChannels)
+ *
+ *              The gamma, beta, mean, and variance vectors must contain at least numChannels elements.
+ */
+-(void) encodeToCommandBuffer: (nonnull id <MTLCommandBuffer>) commandBuffer
+                  inputMatrix: (MPSMatrix * __nonnull) inputMatrix
+                   meanVector: (MPSVector * __nonnull) meanVector
+               varianceVector: (MPSVector * __nonnull) varianceVector
+                  gammaVector: (MPSVector * __nullable) gammaVector
+                   betaVector: (MPSVector * __nullable) betaVector
+                 resultMatrix: (MPSMatrix * __nonnull) resultMatrix
+MPS_SWIFT_NAME(encode(commandBuffer:inputMatrix:meanVector:varianceVector:gammaVector:betaVector:resultMatrix:));
+
+/*! @abstract NSSecureCoding compatability
+ *  @discussion See @ref MPSKernel#initWithCoder.
+ *  @param      aDecoder    The NSCoder subclass with your serialized MPSMatrixBatchNormalization object.
+ *  @param      device      The MTLDevice on which to make the MPSMatrixBatchNormalization object.
+ *  @return     A new MPSMatrixBatchNormalization object, or nil if failure.
+ */
+-(nullable instancetype) initWithCoder:(NSCoder * __nonnull)aDecoder
+                                device:(nonnull id <MTLDevice>) device NS_DESIGNATED_INITIALIZER;
+
+/*!
+ *  @abstract   Make a copy of this kernel for a new device - @see MPSKernel
+ *  @param      zone        The NSZone in which to allocate the object
+ *  @param      device      The device for the new MPSKernel. If nil, then use
+ *                          self.device.
+ *  @result     A pointer to a copy of this MPSKernel. This will fail, returning
+ *              nil if the device is not supported. Devices must be
+ *              MTLFeatureSet_iOS_GPUFamily2_v1 or later.
+ */
+- (nonnull instancetype) copyWithZone:(nullable NSZone *)zone
+                               device:(nullable id <MTLDevice>) device;
+
+@end // MPSMatrixBatchNormalization
+    
+
+/*!
+ *  @class      MPSMatrixBatchNormalizationGradient
+ *
+ *  @dependency This depends on Metal.framework.
+ *
+ *  @abstract   A kernel to compute the gradient of the batch normalization operation.
+ *
+ *  @discussion A MPSMatrixBatchNormalizationGradient object computes the results of backpropagating
+ *              the gradients of a loss function with respect to the outputs of an
+ *              MPSMatrixBatchNormalization object.  The corresponding properties and data used by
+ *              the MPSMatrixBatchNormalizationGradient object should correspond to those used by
+ *              the forward MPSMatrixBatchNormalization object for which the gradient is being computed.
+ *
+ *
+ */
+MPS_CLASS_AVAILABLE_STARTING( macos(10.14), ios(12.0), tvos(12.0))
+@interface MPSMatrixBatchNormalizationGradient : MPSMatrixBinaryKernel
+
+/*! @property   sourceNumberOfFeatureVectors
+ *
+ *  @discussion The number of input vectors which make up the input array.
+ */
+@property (readwrite, nonatomic) NSUInteger sourceNumberOfFeatureVectors;
+
+/*! @property   sourceInputFeatureChannels
+ *
+ *  @discussion The number of feature channels in the input vectors.
+ */
+@property (readwrite, nonatomic) NSUInteger sourceInputFeatureChannels;
+
+/*! @property   epsilon
+ *
+ *  @discussion A small term added to the variance when normalizing the input.
+ */
+@property (readwrite, nonatomic) float epsilon;
+
+/*!
+ *  @abstract   Specifies a neuron activation function to be used.
+ *
+ *  @discussion This method can be used to add a neuron activation funtion of given type with
+ *              associated scalar parameters A, B, and C that are shared across all output values.
+ *              Note that this method can only be used to specify neurons which are specified by three (or fewer)
+ *              parameters shared across all output values (or channels, in CNN nomenclature). It is an error to call
+ *              this method for neuron activation functions like MPSCNNNeuronTypePReLU,
+ *              which require per-channel parameter values. An MPSMatrixBatchNormalizationGradient kernel is initialized
+ *              with a default neuron function of MPSCNNNeuronTypeNone.
+ *
+ *  @param      neuronType      Type of neuron activation function. For full list see MPSCNNNeuronType.h
+ *  @param      parameterA      parameterA of neuron activation that is shared across all output values.
+ *  @param      parameterB      parameterB of neuron activation that is shared across all output values.
+ *  @param      parameterC      parameterC of neuron activation that is shared across all output values.
+ */
+-(void) setNeuronType: (MPSCNNNeuronType) neuronType
+           parameterA: (float) parameterA
+           parameterB: (float) parameterB
+           parameterC: (float) parameterC;
+
+/*!
+ *  @abstract   Getter funtion for neuronType set using setNeuronType:parameterA:parameterB:parameterC method
+ */
+-(MPSCNNNeuronType) neuronType;
+
+/*!
+ *  @abstract   Getter funtion for neuronType set using setNeuronType:parameterA:parameterB:parameterC method
+ */
+-(float) neuronParameterA;
+
+/*!
+ *  @abstract   Getter funtion for neuronType set using setNeuronType:parameterA:parameterB:parameterC method
+ */
+-(float) neuronParameterB;
+
+/*!
+ *  @abstract   Getter funtion for neuronType set using setNeuronType:parameterA:parameterB:parameterC method
+ */
+-(float) neuronParameterC;
+
+-(nonnull instancetype) initWithDevice: (nonnull id <MTLDevice>) device
+NS_DESIGNATED_INITIALIZER;
+
+/*!
+ *  @abstract   Encode a MPSMatrixBatchNormalizationGradient object to a command buffer and compute
+ *              its gradient with respect to its input data.
+ *
+ *  @param      commandBuffer                   The commandBuffer on which to encode the operation.
+ *
+ *  @param      gradientMatrix                  A matrix whose values represent the gradient of a
+ *                                              loss function with respect to the results of a forward
+ *                                              MPSMatrixBatchNormalization operation.
+ *
+ *  @param      inputMatrix                     A matrix containing the inputs to a forward MPSMatrixBatchNormalization
+ *                                              operation for which the gradient values are to be computed.
+ *
+ *  @param      meanVector                      A vector containing the batch mean values.  Should contain either the specified
+ *                                              values used to compute the forward result, or the computed values resulting from
+ *                                              the forward kernel execution.
+ *
+ *  @param      varianceVector                  A vector containing the batch variance values.  Should contain either the specified
+ *                                              values used to compute the forward result, or the computed values resulting from
+ *                                              the forward kernel execution.
+ *
+ *  @param      gammaVector                     A vector containing the gamma terms.  Should be the same values as used
+ *                                              when computing the forward result.
+ *
+ *  @param      betaVector                      A vector containing the beta terms.  Should be the same values as used when
+ *                                              computing the forward result.
+ *
+ *  @param      resultGradientForDataMatrix     The matrix containing the resulting gradient values.
+ *
+ *  @param      resultGradientForGammaVector    If non-NULL the vector containing gradients for the gamma
+ *                                              terms.
+ *
+ *  @param      resultGradientForBetaVector     If non-NULL the vector containing gradients for the beta
+ *                                              terms.
+ */
+-(void) encodeToCommandBuffer: (nonnull id <MTLCommandBuffer>) commandBuffer
+               gradientMatrix: (MPSMatrix * __nonnull) gradientMatrix
+                  inputMatrix: (MPSMatrix * __nonnull) inputMatrix
+                   meanVector: (MPSVector * __nonnull) meanVector
+               varianceVector: (MPSVector * __nonnull) varianceVector
+                  gammaVector: (MPSVector * __nullable) gammaVector
+                   betaVector: (MPSVector * __nullable) betaVector
+  resultGradientForDataMatrix: (MPSMatrix * __nonnull) resultGradientForDataMatrix
+ resultGradientForGammaVector: (MPSVector * __nullable) resultGradientForGammaVector
+  resultGradientForBetaVector: (MPSVector * __nullable) resultGradientForBetaVector;
+
+/*! @abstract NSSecureCoding compatability
+ *  @discussion See @ref MPSKernel#initWithCoder.
+ *  @param      aDecoder    The NSCoder subclass with your serialized MPSMatrixBatchNormalizationGradient
+ *  @param      device      The MTLDevice on which to make the MPSMatrixBatchNormalizationGradient object.
+ *  @return     A new MPSMatrixBatchNormalizationGradient object, or nil if failure.
+ */
+-(nullable instancetype) initWithCoder:(NSCoder * __nonnull)aDecoder
+                                device:(nonnull id <MTLDevice>) device NS_DESIGNATED_INITIALIZER;
+
+/*!
+ *  @abstract   Make a copy of this kernel for a new device - @see MPSKernel
+ *  @param      zone        The NSZone in which to allocate the object
+ *  @param      device      The device for the new MPSKernel. If nil, then use
+ *                          self.device.
+ *  @result     A pointer to a copy of this MPSKernel. This will fail, returning
+ *              nil if the device is not supported. Devices must be
+ *              MTLFeatureSet_iOS_GPUFamily2_v1 or later.
+ */
+- (nonnull instancetype) copyWithZone:(nullable NSZone *)zone
+                               device:(nullable id <MTLDevice>) device;
+
+@end // MPSMatrixBatchNormalizationGradient
+
+    
+#ifdef __cplusplus
+}
+#endif
+#endif /* MPSMatrixBatchNormalization_h */
+
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSMatrixFullyConnected.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSMatrixFullyConnected.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSMatrixFullyConnected.h	2018-02-24 16:34:37.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSMatrixFullyConnected.h	2018-05-18 23:31:19.000000000 -0700
@@ -190,170 +190,124 @@
 
 @end // MPSMatrixFullyConnected
 
-
-
-
 /*!
- *  @class      MPSMatrixNeuron
+ *  @class      MPSMatrixFullyConnectedGradient
  *
  *  @dependency This depends on Metal.framework.
  *
- *  @abstract   A neuron activation kernel that operates on matrices.
- *
- *  @discussion A MPSMatrixNeuron object computes:
- *
- *                  y = neuron(alpha * x + bias)
+ *  @abstract   Computes the gradient of the fully connected layer with respect
+ *              to either the weights and bias terms or the input feature vectors.
  *
- *              y is the output matrix, x is the input matrix corresponding
- *              to a collection of input vectors and bias is a vector which is broadcast
- *              and accumulated to each row of the intermediate result.
- *              alpha is a scale factor applied to the input.
+ *  @discussion An MPSMatrixFullyConnectedGradient kernel may be used to compute
+ *              the gradients corresponding to a MPSMatrixFullyConnected kernel.
+ *              The properties, input, and weight data must match those values
+ *              used in the forward computation.
+ *              This kernel does not compute the gradient of any non-identity
+ *              activation function which may have been applied in the forward
+ *              kernel.  Such a kernel must be expressed using both MPSMatrixFullyConnected
+ *              and MPSMatrixNeuron if a gradient is to be computed.
  *
- *              neuron() defines the pointwise function that is applied to the intermediate result.
+ */
+MPS_CLASS_AVAILABLE_STARTING( macos(10.14), ios(12.0), tvos(12.0))
+@interface MPSMatrixFullyConnectedGradient : MPSMatrixBinaryKernel
+/*! @property   sourceNumberOfFeatureVectors
  *
- *              Note: This function computes the same result as MPSMatrixFullyConnected that has
- *                      unit weight matrix.
+ *  @discussion The number of input vectors which make up the input array.
+ *              This is equivalent to the number of rows in both the input
+ *              matrix and the source gradient matrix.
  *
+ *              This value should be equal to the corresponding value in the
+ *              forward fully connected kernel.
  */
-MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(11.0), tvos(11.0))
-@interface MPSMatrixNeuron : MPSMatrixUnaryKernel
+@property (readwrite, nonatomic) NSUInteger sourceNumberOfFeatureVectors;
 
-/*! @property   sourceNumberOfFeatureVectors
+/*! @property   sourceOutputFeatureChannels
+ *
+ *  @discussion The number of feature channels in the output of the forward
+ *              fully connected layer.
+ *              This is equivalent to the number of columns in both the weight
+ *              matrix and the source gradient matrix.
  *
- *  @discussion The number of input vectors which make up the input array.  This
- *              is equivalent to the number of rows to consider from the primary
- *              source matrix.
- *              This property is modifiable and defaults to NSUIntegerMax.  At encode
- *              time the larger of this property or the available number of inputs is
- *              used.  The value of NSUIntegerMax thus indicates that all available input
- *              rows (beginning at sourceMatrixOrigin.x) should be considered.
+ *              This value should be equal to the corresponding value in the
+ *              forward fully connected kernel.
  */
-@property (readwrite, nonatomic) NSUInteger sourceNumberOfFeatureVectors;
+@property (readwrite, nonatomic) NSUInteger sourceOutputFeatureChannels;
 
 /*! @property   sourceInputFeatureChannels
  *
- *  @discussion The input size to to use in the operation.  This is equivalent to the
- *              number of columns in the primary (input array) source matrix to consider
- *              and the number of channels to produce for the output matrix.
- *              This property is modifiable and defaults to NSUIntegerMax.  At encode
- *              time the larger of this property or the available input size is used.
- *              The value of NSUIntegerMax thus indicates that all available columns in
- *              the input array (beginning at sourceMatrixOrigin.y) should be considered.
- *              Defines also the number of output feature channels.
- *              Note: The value used in the operation will be
- *              MIN(inputMatrix.columns - sourceMatrixOrigin.y, sourceInputFeatureChannels)
+ *  @discussion The number of feature channels in the input to the forward
+ *              fully connected layer.
+ *              This is equivalent to the number of columns in the input matrix.
+ *
+ *              This value should be equal to the corresponding value in the
+ *              forward fully connected kernel.
  */
 @property (readwrite, nonatomic) NSUInteger sourceInputFeatureChannels;
 
-
 /*! @property   alpha
  *
- *  @discussion The scale factor to apply to the input.  Specified in double
- *              precision.  Will be converted to the appropriate precision in the
- *              implementation subject to rounding and/or clamping as necessary.
- *              Defaults to 1.0 at initialization time.
+ *  @discussion Scale factor to apply to the product.  This value should be equal
+ *              to the corresponding value in the forward fully connected kernel.
  */
 @property (readwrite, nonatomic) double alpha;
 
-/*!
- *  @abstract   Specifies a neuron activation function to be used.
- *
- *  @discussion This method can be used to add a neuron activation funtion of given type with
- *              associated scalar parameters A, B, and C that are shared across all output values.
- *              Note that this method can only be used to specify neurons which are specified by three (or fewer)
- *              parameters shared across all output values (or channels, in CNN nomenclature). It is an error to call
- *              this method for neuron activation functions like MPSCNNNeuronTypePReLU,
- *              which require per-channel parameter values. For those kind of neuron activation functions,
- *              use appropriate setter functions.  An MPSMatrixNeuron kernel is initialized
- *              with a default neuron function of MPSCNNNeuronTypeNone.
- *
- *  @param      neuronType      Type of neuron activation function. For full list see MPSCNNNeuronType.h
- *  @param      parameterA      parameterA of neuron activation that is shared across all output values.
- *  @param      parameterB      parameterB of neuron activation that is shared across all output values.
- *  @param      parameterC      parameterC of neuron activation that is shared across all output values.
- */
--(void) setNeuronType: (MPSCNNNeuronType) neuronType
-           parameterA: (float) parameterA
-           parameterB: (float) parameterB
-           parameterC: (float) parameterC;
-
-/*!
- *  @abstract   Getter funtion for neuronType set using setNeuronType:parameterA:parameterB:parameterC method
- */
--(MPSCNNNeuronType) neuronType;
-
-/*!
- *  @abstract   Getter funtion for neuronType set using setNeuronType:parameterA:parameterB:parameterC method
- */
--(float) neuronParameterA;
-
-/*!
- *  @abstract   Getter funtion for neuronType set using setNeuronType:parameterA:parameterB:parameterC method
- */
--(float) neuronParameterB;
-
-/*!
- *  @abstract   Getter funtion for neuronType set using setNeuronType:parameterA:parameterB:parameterC method
- */
--(float) neuronParameterC;
+-(nonnull instancetype) initWithDevice: (nonnull id <MTLDevice>) device
+NS_DESIGNATED_INITIALIZER;
 
 /*!
- *  @abstract   Add per output value neuron parameters A for PReLu neuron activation functions.
- *
- *  @discussion This method sets the neuron to PReLU, zeros parameters A and B and sets the per output value
- *              neuron parameters A to an array containing a unique value of A for each output value.
+ *  @abstract   Encode a MPSMatrixFullyConnectedGradient object to a command buffer and
+ *              produce the gradient of the loss function with respect to the input data.
  *
- *              If the neuron function is f(v,a,b), it will apply
+ *  @param      commandBuffer               A valid MTLCommandBuffer to receive the encoded kernel.
  *
- *                     resultMatrix(i, j) = f( input(i, j), A[j], B[j] )
- *                  where j in [0, sourceInputFeatureChannels]
+ *  @param      gradientMatrix              A valid MPSMatrix object which specifies the input gradient.
  *
- *              See https://arxiv.org/pdf/1502.01852.pdf for details.
+ *  @param      weightMatrix                A valid MPSMatrix object which specifies the weight array.
  *
- *              All other neuron types, where parameter A
- *              and parameter B are shared across output values must be set using
- *              -setNeuronType:parameterA:parameterB:
+ *  @param      resultGradientForDataMatrix A valid MPSMatrix object which specifies the result gradient.
  *
- *  @param      A       An array containing float values for neuron parameter A.
- *                      Number of entries must be equal to MIN(inputMatrix.columns - sourceMatrixOrigin.y, sourceInputFeatureChannels)
+ *  @discussion This operation computes the resulting gradient of the loss function with respect
+ *              to the forward kernel's input data.  weightMatrix should contain the same values
+ *              used to compute the result of the forward kernel.
  */
--(void) setNeuronToPReLUWithParametersA: (NSData* __nonnull) A;
-
--(nonnull instancetype) initWithDevice: (nonnull id <MTLDevice>) device
-NS_DESIGNATED_INITIALIZER;
+-(void) encodeGradientForDataToCommandBuffer: (nonnull id <MTLCommandBuffer>) commandBuffer
+                              gradientMatrix: (MPSMatrix const* __nonnull) gradientMatrix
+                                weightMatrix: (MPSMatrix const* __nonnull) weightMatrix
+                 resultGradientForDataMatrix: (MPSMatrix* __nonnull) resultGradientForDataMatrix;
 
 /*!
- *  @abstract   Encode a MPSMatrixNeuron object to a command buffer.
+ *  @abstract   Encode a MPSMatrixFullyConnectedGradient object to a command buffer and
+ *              produce the gradient of the loss function with respect to the weight matrix
+ *              and bias vector.
  *
- *  @param      commandBuffer   A valid MTLCommandBuffer to receive the encoded kernel.
+ *  @param      commandBuffer                   A valid MTLCommandBuffer to receive the encoded kernel.
  *
- *  @param      inputMatrix     A valid MPSMatrix object which specifies the input array.
+ *  @param      gradientMatrix                  A valid MPSMatrix object which specifies the input gradient.
  *
- *  @param      biasVector      A valid MPSVector object which specifies the bias values, or
- *                              a null object to indicate that no bias is to be applied.
+ *  @param      inputMatrix                     A valid MPSMatrix object which specifies the input array.
  *
- *  @param      resultMatrix    A valid MPSMatrix object which specifies the output array.
+ *  @param      resultGradientForWeightMatrix   A valid MPSMatrix object which specifies the resulting gradients
+ *                                              with respect to the weights.
  *
- *  @discussion Encodes the operation to the specified command buffer.  resultMatrix
- *              must be large enough to hold a
- *                  MIN(sourceNumberOfFeatureVectors, inputMatrix.rows - sourceMatrixOrigin.x)
- *                  x
- *                  MIN(inputMatrix.columns - sourceMatrixOrigin.y, sourceInputFeatureChannels) array.
+ *  @param      resultGradientForBiasVector     A valid MPSVector object which specifies the resulting gradients
+ *                                              with respect to the bias terms.  If NULL these values will not be
+ *                                              returned.
  *
- *              The bias vector must contain at least
- *                  MIN(inputMatrix.columns - sourceMatrixOrigin.y, sourceInputFeatureChannels) elements.
+ *  @discussion This operation computes the resulting gradient of the loss function with respect
+ *              to the forward kernel's weight data.  inputMatrix should contain the same values
+ *              used to compute the result of the forward kernel.
  */
--(void) encodeToCommandBuffer: (nonnull id <MTLCommandBuffer>) commandBuffer
-                  inputMatrix: (MPSMatrix * __nonnull) inputMatrix
-                   biasVector: (MPSVector * __nullable) biasVector
-                 resultMatrix: (MPSMatrix * __nonnull) resultMatrix
-MPS_SWIFT_NAME(encode(commandBuffer:inputMatrix:biasVector:resultMatrix:));
+-(void) encodeGradientForWeightsAndBiasToCommandBuffer: (nonnull id <MTLCommandBuffer>) commandBuffer
+                                        gradientMatrix: (MPSMatrix const* __nonnull) gradientMatrix
+                                           inputMatrix: (MPSMatrix const* __nonnull) inputMatrix
+                         resultGradientForWeightMatrix: (MPSMatrix* __nonnull) resultGradientForWeightMatrix
+                           resultGradientForBiasVector: (MPSVector* __nullable) resultGradientForBiasVector;
 
 /*! @abstract NSSecureCoding compatability
  *  @discussion See @ref MPSKernel#initWithCoder.
- *  @param      aDecoder    The NSCoder subclass with your serialized MPSMatrixNeuron
- *  @param      device      The MTLDevice on which to make the MPSMatrixNeuron object.
- *  @return     A new MPSMatrixNeuron object, or nil if failure.
+ *  @param      aDecoder    The NSCoder subclass with your serialized MPSMatrixFullyConnectedGradient
+ *  @param      device      The MTLDevice on which to make the MPSMatrixFullyConnectedGradient object.
+ *  @return     A new MPSMatrixFullyConnected object, or nil if failure.
  */
 -(nullable instancetype) initWithCoder:(NSCoder * __nonnull)aDecoder
                                 device:(nonnull id <MTLDevice>) device NS_DESIGNATED_INITIALIZER;
@@ -370,11 +324,7 @@
 - (nonnull instancetype) copyWithZone:(nullable NSZone *)zone
                                device:(nullable id <MTLDevice>) device;
 
-
-@end // MPSMatrixNeuron
-
-
-
+@end    // MPSMatrixFullyConnectedGradient
 
 #ifdef __cplusplus
 }
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSMatrixLayer.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSMatrixLayer.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSMatrixLayer.h	2018-04-25 16:14:04.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSMatrixLayer.h	2018-05-30 21:11:03.000000000 -0700
@@ -8,7 +8,9 @@
 #ifndef MPSMatrixLayer_h
 #define MPSMatrixLayer_h
 
+#import <MPSNeuralNetwork/MPSMatrixNeuron.h>
 #import <MPSNeuralNetwork/MPSMatrixFullyConnected.h>
 #import <MPSNeuralNetwork/MPSMatrixSum.h>
+#import <MPSNeuralNetwork/MPSMatrixBatchNormalization.h>
 
 #endif /* MPSMatrixLayer_h */
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSMatrixNeuron.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSMatrixNeuron.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSMatrixNeuron.h	1969-12-31 16:00:00.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSMatrixNeuron.h	2018-05-18 23:31:19.000000000 -0700
@@ -0,0 +1,358 @@
+/*!
+ *  @header MPSMatrixNeuron.h
+ *  @framework MetalPerformanceShaders.framework
+ *
+ *  @copyright Copyright (c) 2018 Apple Inc. All rights reserved.
+ *  @abstract MPSMatrices fused with neurons
+ */
+
+
+#ifndef MPSMatrixNeuron_h
+#define MPSMatrixNeuron_h
+
+#include <MPSNeuralNetwork/MPSCNNNeuronType.h>
+#include <MPSMatrix/MPSMatrix.h>
+
+#ifdef __cplusplus
+extern "C" {
+#endif
+
+/*!
+ *  @class      MPSMatrixNeuron
+ *
+ *  @dependency This depends on Metal.framework.
+ *
+ *  @abstract   A neuron activation kernel that operates on matrices.
+ *
+ *  @discussion A MPSMatrixNeuron object computes:
+ *
+ *                  y = neuron(alpha * x + bias)
+ *
+ *              y is the output matrix, x is the input matrix corresponding
+ *              to a collection of input vectors and bias is a vector which is broadcast
+ *              and accumulated to each row of the intermediate result.
+ *              alpha is a scale factor applied to the input.
+ *
+ *              neuron() defines the pointwise function that is applied to the intermediate result.
+ *
+ *              Note: This function computes the same result as MPSMatrixFullyConnected that has
+ *                      unit weight matrix.
+ *
+ */
+MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(11.0), tvos(11.0))
+@interface MPSMatrixNeuron : MPSMatrixUnaryKernel
+
+/*! @property   sourceNumberOfFeatureVectors
+ *
+ *  @discussion The number of input vectors which make up the input array.  This
+ *              is equivalent to the number of rows to consider from the primary
+ *              source matrix.
+ *              This property is modifiable and defaults to NSUIntegerMax.  At encode
+ *              time the larger of this property or the available number of inputs is
+ *              used.  The value of NSUIntegerMax thus indicates that all available input
+ *              rows (beginning at sourceMatrixOrigin.x) should be considered.
+ */
+@property (readwrite, nonatomic) NSUInteger sourceNumberOfFeatureVectors;
+
+/*! @property   sourceInputFeatureChannels
+ *
+ *  @discussion The input size to to use in the operation.  This is equivalent to the
+ *              number of columns in the primary (input array) source matrix to consider
+ *              and the number of channels to produce for the output matrix.
+ *              This property is modifiable and defaults to NSUIntegerMax.  At encode
+ *              time the larger of this property or the available input size is used.
+ *              The value of NSUIntegerMax thus indicates that all available columns in
+ *              the input array (beginning at sourceMatrixOrigin.y) should be considered.
+ *              Defines also the number of output feature channels.
+ *              Note: The value used in the operation will be
+ *              MIN(inputMatrix.columns - sourceMatrixOrigin.y, sourceInputFeatureChannels)
+ */
+@property (readwrite, nonatomic) NSUInteger sourceInputFeatureChannels;
+
+
+/*! @property   alpha
+ *
+ *  @discussion The scale factor to apply to the input.  Specified in double
+ *              precision.  Will be converted to the appropriate precision in the
+ *              implementation subject to rounding and/or clamping as necessary.
+ *              Defaults to 1.0 at initialization time.
+ */
+@property (readwrite, nonatomic) double alpha;
+
+/*!
+ *  @abstract   Specifies a neuron activation function to be used.
+ *
+ *  @discussion This method can be used to add a neuron activation funtion of given type with
+ *              associated scalar parameters A, B, and C that are shared across all output values.
+ *              Note that this method can only be used to specify neurons which are specified by three (or fewer)
+ *              parameters shared across all output values (or channels, in CNN nomenclature). It is an error to call
+ *              this method for neuron activation functions like MPSCNNNeuronTypePReLU,
+ *              which require per-channel parameter values. For those kind of neuron activation functions,
+ *              use appropriate setter functions.  An MPSMatrixNeuron kernel is initialized
+ *              with a default neuron function of MPSCNNNeuronTypeNone.
+ *
+ *  @param      neuronType      Type of neuron activation function. For full list see MPSCNNNeuronType.h
+ *  @param      parameterA      parameterA of neuron activation that is shared across all output values.
+ *  @param      parameterB      parameterB of neuron activation that is shared across all output values.
+ *  @param      parameterC      parameterC of neuron activation that is shared across all output values.
+ */
+-(void) setNeuronType: (MPSCNNNeuronType) neuronType
+           parameterA: (float) parameterA
+           parameterB: (float) parameterB
+           parameterC: (float) parameterC;
+
+/*!
+ *  @abstract   Getter funtion for neuronType set using setNeuronType:parameterA:parameterB:parameterC method
+ */
+-(MPSCNNNeuronType) neuronType;
+
+/*!
+ *  @abstract   Getter funtion for neuronType set using setNeuronType:parameterA:parameterB:parameterC method
+ */
+-(float) neuronParameterA;
+
+/*!
+ *  @abstract   Getter funtion for neuronType set using setNeuronType:parameterA:parameterB:parameterC method
+ */
+-(float) neuronParameterB;
+
+/*!
+ *  @abstract   Getter funtion for neuronType set using setNeuronType:parameterA:parameterB:parameterC method
+ */
+-(float) neuronParameterC;
+
+/*!
+ *  @abstract   Add per output value neuron parameters A for PReLu neuron activation functions.
+ *
+ *  @discussion This method sets the neuron to PReLU, zeros parameters A and B and sets the per output value
+ *              neuron parameters A to an array containing a unique value of A for each output value.
+ *
+ *              If the neuron function is f(v,a,b), it will apply
+ *
+ *                     resultMatrix(i, j) = f( input(i, j), A[j], B[j] )
+ *                  where j in [0, sourceInputFeatureChannels]
+ *
+ *              See https://arxiv.org/pdf/1502.01852.pdf for details.
+ *
+ *              All other neuron types, where parameter A
+ *              and parameter B are shared across output values must be set using
+ *              -setNeuronType:parameterA:parameterB:
+ *
+ *  @param      A       An array containing float values for neuron parameter A.
+ *                      Number of entries must be equal to MIN(inputMatrix.columns - sourceMatrixOrigin.y, sourceInputFeatureChannels)
+ */
+-(void) setNeuronToPReLUWithParametersA: (NSData* __nonnull) A;
+
+-(nonnull instancetype) initWithDevice: (nonnull id <MTLDevice>) device
+NS_DESIGNATED_INITIALIZER;
+
+/*!
+ *  @abstract   Encode a MPSMatrixNeuron object to a command buffer.
+ *
+ *  @param      commandBuffer   A valid MTLCommandBuffer to receive the encoded kernel.
+ *
+ *  @param      inputMatrix     A valid MPSMatrix object which specifies the input array.
+ *
+ *  @param      biasVector      A valid MPSVector object which specifies the bias values, or
+ *                              a null object to indicate that no bias is to be applied.
+ *
+ *  @param      resultMatrix    A valid MPSMatrix object which specifies the output array.
+ *
+ *  @discussion Encodes the operation to the specified command buffer.  resultMatrix
+ *              must be large enough to hold a
+ *                  MIN(sourceNumberOfFeatureVectors, inputMatrix.rows - sourceMatrixOrigin.x)
+ *                  x
+ *                  MIN(inputMatrix.columns - sourceMatrixOrigin.y, sourceInputFeatureChannels) array.
+ *
+ *              The bias vector must contain at least
+ *                  MIN(inputMatrix.columns - sourceMatrixOrigin.y, sourceInputFeatureChannels) elements.
+ */
+-(void) encodeToCommandBuffer: (nonnull id <MTLCommandBuffer>) commandBuffer
+                  inputMatrix: (MPSMatrix * __nonnull) inputMatrix
+                   biasVector: (MPSVector * __nullable) biasVector
+                 resultMatrix: (MPSMatrix * __nonnull) resultMatrix
+MPS_SWIFT_NAME(encode(commandBuffer:inputMatrix:biasVector:resultMatrix:));
+
+/*! @abstract NSSecureCoding compatability
+ *  @discussion See @ref MPSKernel#initWithCoder.
+ *  @param      aDecoder    The NSCoder subclass with your serialized MPSMatrixNeuron
+ *  @param      device      The MTLDevice on which to make the MPSMatrixNeuron object.
+ *  @return     A new MPSMatrixNeuron object, or nil if failure.
+ */
+-(nullable instancetype) initWithCoder:(NSCoder * __nonnull)aDecoder
+                                device:(nonnull id <MTLDevice>) device NS_DESIGNATED_INITIALIZER;
+
+/*!
+ *  @abstract   Make a copy of this kernel for a new device - @see MPSKernel
+ *  @param      zone        The NSZone in which to allocate the object
+ *  @param      device      The device for the new MPSKernel. If nil, then use
+ *                          self.device.
+ *  @result     A pointer to a copy of this MPSKernel. This will fail, returning
+ *              nil if the device is not supported. Devices must be
+ *              MTLFeatureSet_iOS_GPUFamily2_v1 or later.
+ */
+- (nonnull instancetype) copyWithZone:(nullable NSZone *)zone
+                               device:(nullable id <MTLDevice>) device;
+
+
+@end // MPSMatrixNeuron
+    
+
+/*!
+ *  @class      MPSMatrixNeuronGradient
+ *
+ *  @dependency This depends on Metal.framework.
+ *
+ *  @abstract   A neuron gradient activation kernel that operates on matrices.
+ *
+ *  @discussion A MPSMatrixNeuronGradient object computes the results of backpropagating
+ *              the gradients of a loss function with respect to the outputs of an
+ *              MPSMatrixNeuron object.  The corresponding properties and data used by
+ *              the MPSMatrixNeuronGradient object should correspond to those used by
+ *              the forward MPSMatrixNeuron object for which the gradient is being computed.
+ *
+ *
+ */
+MPS_CLASS_AVAILABLE_STARTING( macos(10.14), ios(12.0), tvos(12.0))
+@interface MPSMatrixNeuronGradient : MPSMatrixBinaryKernel
+
+/*! @property   sourceNumberOfFeatureVectors
+ *
+ *  @discussion The number of input vectors which make up the input array.
+ */
+@property (readwrite, nonatomic) NSUInteger sourceNumberOfFeatureVectors;
+
+/*! @property   sourceInputFeatureChannels
+ *
+ *  @discussion The number of feature channels in the input vectors.
+ */
+@property (readwrite, nonatomic) NSUInteger sourceInputFeatureChannels;
+
+/*! @property   alpha
+ *
+ *  @discussion The scale factor to apply to the input.
+ */
+@property (readwrite, nonatomic) double alpha;
+
+/*!
+ *  @abstract   Specifies a neuron activation function to be used.
+ *
+ *  @discussion This method can be used to add a neuron activation funtion of given type with
+ *              associated scalar parameters A, B, and C that are shared across all output values.
+ *              Note that this method can only be used to specify neurons which are specified by three (or fewer)
+ *              parameters shared across all output values (or channels, in CNN nomenclature). It is an error to call
+ *              this method for neuron activation functions like MPSCNNNeuronTypePReLU,
+ *              which require per-channel parameter values. For those kind of neuron activation functions,
+ *              use appropriate setter functions.  An MPSMatrixNeuron kernel is initialized
+ *              with a default neuron function of MPSCNNNeuronTypeNone.
+ *
+ *  @param      neuronType      Type of neuron activation function. For full list see MPSCNNNeuronType.h
+ *  @param      parameterA      parameterA of neuron activation that is shared across all output values.
+ *  @param      parameterB      parameterB of neuron activation that is shared across all output values.
+ *  @param      parameterC      parameterC of neuron activation that is shared across all output values.
+ */
+-(void) setNeuronType: (MPSCNNNeuronType) neuronType
+           parameterA: (float) parameterA
+           parameterB: (float) parameterB
+           parameterC: (float) parameterC;
+
+/*!
+ *  @abstract   Getter funtion for neuronType set using setNeuronType:parameterA:parameterB:parameterC method
+ */
+-(MPSCNNNeuronType) neuronType;
+
+/*!
+ *  @abstract   Getter funtion for neuronType set using setNeuronType:parameterA:parameterB:parameterC method
+ */
+-(float) neuronParameterA;
+
+/*!
+ *  @abstract   Getter funtion for neuronType set using setNeuronType:parameterA:parameterB:parameterC method
+ */
+-(float) neuronParameterB;
+
+/*!
+ *  @abstract   Getter funtion for neuronType set using setNeuronType:parameterA:parameterB:parameterC method
+ */
+-(float) neuronParameterC;
+
+/*!
+ *  @abstract   Add per output value neuron parameters A for PReLu neuron activation functions.
+ *
+ *  @discussion This method sets the neuron to PReLU, zeros parameters A and B and sets the per output value
+ *              neuron parameters A to an array containing a unique value of A for each output value.
+ *
+ *              If the neuron function is f(v,a,b), it will apply
+ *
+ *                     resultMatrix(i, j) = f( input(i, j), A[j], B[j] )
+ *                  where j in [0, sourceInputFeatureChannels]
+ *
+ *              See https://arxiv.org/pdf/1502.01852.pdf for details.
+ *
+ *              All other neuron types, where parameter A
+ *              and parameter B are shared across output values must be set using
+ *              -setNeuronType:parameterA:parameterB:
+ *
+ *  @param      A       An array containing float values for neuron parameter A.
+ *                      Number of entries must be equal to MIN(inputMatrix.columns - sourceMatrixOrigin.y, sourceInputFeatureChannels)
+ */
+-(void) setNeuronToPReLUWithParametersA: (NSData* __nonnull) A;
+
+-(nonnull instancetype) initWithDevice: (nonnull id <MTLDevice>) device
+NS_DESIGNATED_INITIALIZER;
+
+/*!
+ *  @abstract   Encode a MPSMatrixNeuronGradient object to a command buffer and compute
+ *              its gradient with respect to its input data.
+ *
+ *  @param      commandBuffer               The commandBuffer on which to encode the operation.
+ *
+ *  @param      gradientMatrix              A matrix whose values represent the gradient of a
+ *                                          loss function with respect to the results of a forward
+ *                                          MPSMatrixNeuron operation.
+ *
+ *  @param      inputMatrix                 A matrix containing the inputs to a forward MPSMatrixNeuron
+ *                                          operation for which the gradient values are to be computed.
+ *
+ *  @param      biasVector                  A vector containing the bias terms.
+ *
+ *  @param      resultGradientForDataMatrix The matrix containing the resulting gradient values.
+ *
+ *  @param      resultGradientForBiasVector If non-NULL the vector containing gradients for the bias
+ *                                          terms.
+ */
+-(void) encodeToCommandBuffer: (nonnull id <MTLCommandBuffer>) commandBuffer
+               gradientMatrix: (MPSMatrix * __nonnull) gradientMatrix
+                  inputMatrix: (MPSMatrix * __nonnull) inputMatrix
+                   biasVector: (MPSVector * __nullable) biasVector
+  resultGradientForDataMatrix: (MPSMatrix * __nonnull) resultGradientForDataMatrix
+  resultGradientForBiasVector: (MPSVector * __nullable) resultGradientForBiasVector;
+
+/*! @abstract NSSecureCoding compatability
+ *  @discussion See @ref MPSKernel#initWithCoder.
+ *  @param      aDecoder    The NSCoder subclass with your serialized MPSMatrixNeuronGradient
+ *  @param      device      The MTLDevice on which to make the MPSMatrixNeuronGradient object.
+ *  @return     A new MPSMatrixNeuronGradient object, or nil if failure.
+ */
+-(nullable instancetype) initWithCoder:(NSCoder * __nonnull)aDecoder
+                                device:(nonnull id <MTLDevice>) device NS_DESIGNATED_INITIALIZER;
+
+/*!
+ *  @abstract   Make a copy of this kernel for a new device - @see MPSKernel
+ *  @param      zone        The NSZone in which to allocate the object
+ *  @param      device      The device for the new MPSKernel. If nil, then use
+ *                          self.device.
+ *  @result     A pointer to a copy of this MPSKernel. This will fail, returning
+ *              nil if the device is not supported. Devices must be
+ *              MTLFeatureSet_iOS_GPUFamily2_v1 or later.
+ */
+- (nonnull instancetype) copyWithZone:(nullable NSZone *)zone
+                               device:(nullable id <MTLDevice>) device;
+
+@end // MPSMatrixNeuronGradient
+
+    
+#ifdef __cplusplus
+}
+#endif
+#endif /* MPSMatrixNeuron_h */
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSNNGraph.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSNNGraph.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSNNGraph.h	2018-04-25 16:14:04.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSNNGraph.h	2018-05-31 01:41:13.000000000 -0700
@@ -74,6 +74,7 @@
                              resultImage: (MPSNNImageNode * __nonnull) resultImage
                      resultImageIsNeeded: (BOOL) resultIsNeeded;
 
+
 -(nullable instancetype)  initWithDevice: (nonnull id <MTLDevice>) device
                              resultImage: (MPSNNImageNode * __nonnull) resultImage
 MPS_AVAILABLE_STARTING_BUT_DEPRECATED( "Please use -initWithDevice:resultImage:resultIsNeeded: instead. Without this information, too much or too little work may occur. Results may be undefined.",
@@ -141,6 +142,30 @@
  *              may be omitted. */
 @property (readonly, nonatomic) BOOL resultImageIsNeeded;
 
+/*! @abstract   Reinitialize all graph nodes from data sources
+ *  @discussion A number of the nodes that make up a graph have a data source
+ *              associated with them, for example a MPSCNNConvolutionDataSource
+ *              or a MPSCNNBatchNormalizationDataSource. Generally, the data
+ *              is read from these once at graph initialization time and then
+ *              not looked at again, except during the weight / parameter update
+ *              phase of the corresponding gradient nodes and then only if CPU
+ *              updates are requested.  Otherwise, update occurs on the GPU,
+ *              and the data in the data source is thereafter ignored.
+ *
+ *              It can happen, though, that your application has determined the
+ *              graph should load a new set of weights from the data source.
+ *              When this method is called, the graph will find all nodes that
+ *              support reloading and direct them to reinitialize themselves
+ *              based on their data source.
+ *
+ *              This process occurs immediately. Your application will
+ *              need to make sure any GPU work being done by the graph is complete
+ *              to ensure data coherency. Most nodes do not have a data source
+ *              and will not be modified. Nodes that are not used by the graph
+ *              will not be updated.
+ */
+-(void) reloadFromDataSources;
+
 /*! @abstract       Encode the graph to a MTLCommandBuffer
  *  @param          commandBuffer       The command buffer
  *  @param          sourceImages        A list of MPSImages to use as the source images for the graph.
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSNNGraphNodes.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSNNGraphNodes.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSNNGraphNodes.h	2018-04-27 19:13:29.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSNNGraphNodes.h	2018-05-30 21:11:03.000000000 -0700
@@ -285,7 +285,35 @@
 @property (nonatomic, readonly, nullable) NSArray<MPSNNStateNode*> * resultStates;
 
 /*! @abstract   The padding method used for the filter node
- *  @discussion The default value varies per filter.
+ *  @discussion The padding policy configures how the filter centers
+ *              the region of interest in the source image. It principally
+ *              is responsible for setting the MPSCNNKernel.offset and
+ *              the size of the image produced, and sometimes will also
+ *              configure .sourceFeatureChannelOffset, .sourceFeatureChannelMaxCount,
+ *              and .edgeMode.  It is permitted to set any other filter properties
+ *              as needed using a custom padding policy. The default padding
+ *              policy varies per filter to conform to consensus expectation for
+ *              the behavior of that filter.  In some cases, pre-made padding
+ *              policies are provided to match the behavior of common neural
+ *              networking frameworks with particularly complex or unexpected
+ *              behavior for specific nodes. See MPSNNDefaultPadding class methods
+ *              in MPSNeuralNetworkTypes.h for more.
+ *
+ *              BUG: MPS doesn't provide a good way to reset the MPSKernel properties
+ *              in the context of a MPSNNGraph after the kernel is finished encoding.
+ *              These values carry on to the next time the graph is used. Consequently,
+ *              if your custom padding policy modifies the property as a function of the
+ *              previous value, e.g.:
+ *
+ *                  kernel.someProperty += 2;
+ *
+ *              then the second time the graph runs, the property may have an inconsistent
+ *              value, leading to unexpected behavior. The default padding computation
+ *              runs before the custom padding method to provide it with a sense of
+ *              what is expected for the default configuration and will reinitialize the value
+ *              in the case of the .offset. However, that computation usually doesn't reset
+ *              other properties. In such cases, the custom padding policy may need to keep
+ *              a record of the original value to enable consistent behavior.
  */
 @property (nonatomic, readwrite, retain, nonnull) id <MPSNNPadding> paddingPolicy;
 
@@ -363,6 +391,12 @@
 /*! @abstract   A MPSNNFilterNode representing a MPSCNNConvolution kernel   */
 MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(11.0), tvos(11.0))
 @interface MPSCNNConvolutionNode : MPSNNFilterNode
+
+/*! @abstract   Set the floating-point precision used by the convolution accumulator
+ *  @discussion Default:  MPSNNConvolutionAccumulatorPrecisionOptionFloat */
+@property (readwrite, nonatomic) MPSNNConvolutionAccumulatorPrecisionOption accumulatorPrecision
+    MPS_AVAILABLE_STARTING( macos(10.14), ios(12.0), tvos(12.0));
+
 /*! @abstract   Init an autoreleased not representing a MPSCNNConvolution kernel
  *  @param      sourceNode              The MPSNNImageNode representing the source MPSImage for the filter
  *  @param      weights                 A pointer to a valid object conforming to the MPSCNNConvolutionDataSource
@@ -1138,6 +1172,11 @@
  *              particular MPSCNNKernel. Please make one of the MPSCNNPooling
  *              subclasses instead. */
 @interface MPSCNNPoolingNode : MPSNNFilterNode
+@property (readonly, nonatomic)  NSUInteger kernelWidth      MPS_AVAILABLE_STARTING( macos(10.14), ios(12.0), tvos(12.0));
+@property (readonly, nonatomic)  NSUInteger kernelHeight     MPS_AVAILABLE_STARTING( macos(10.14), ios(12.0), tvos(12.0));
+@property (readonly, nonatomic)  NSUInteger strideInPixelsX  MPS_AVAILABLE_STARTING( macos(10.14), ios(12.0), tvos(12.0));
+@property (readonly, nonatomic)  NSUInteger strideInPixelsY  MPS_AVAILABLE_STARTING( macos(10.14), ios(12.0), tvos(12.0));
+
 /*! @abstract Convenience initializer for MPSCNNPooling nodes with square non-overlapping kernels
  *  @param      sourceNode      The MPSNNImageNode representing the source MPSImage for the filter
  *  @param      size            kernelWidth = kernelHeight = strideInPixelsX = strideInPixelsY = size
@@ -1394,17 +1433,17 @@
 /*! @property   alpha
  *  @abstract   The value of alpha.  Default is 1.0. Must be non-negative.
  */
-@property (readwrite, nonatomic) float   alpha  MPS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), tvos(11.3));
+@property (readwrite, nonatomic) float   alpha;
 
 /*! @property   beta
  *  @abstract   The value of beta.  Default is 5.0
  */
-@property (readwrite, nonatomic) float   beta   MPS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), tvos(11.3));
+@property (readwrite, nonatomic) float   beta;
 
 /*! @property   delta
  *  @abstract   The value of delta.  Default is 1.0
  */
-@property (readwrite, nonatomic) float   delta  MPS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), tvos(11.3));
+@property (readwrite, nonatomic) float   delta;
 
 +(nonnull instancetype) nodeWithSource: (MPSNNImageNode * __nonnull) sourceNode;
 -(nonnull instancetype) initWithSource: (MPSNNImageNode * __nonnull) sourceNode NS_DESIGNATED_INITIALIZER;
@@ -1658,7 +1697,7 @@
  *              and passed along to the MPSCNNBatchNormalizationGradient and
  *              MPSCNNBatchNormalizationStatisticsGradient as necessary. This should
  *              allow you to construct an identical sequence of nodes for inference
- *              and training and expect the to right thing happen.
+ *              and training and expect the right thing to happen.
  */
 MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), tvos(11.3))
 @interface MPSCNNBatchNormalizationNode : MPSNNFilterNode
@@ -2009,6 +2048,39 @@
 @end
 
 
+#pragma mark -
+#pragma mark YOLOLoss
+
+@class MPSCNNYOLOLossDescriptor;
+
+MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), tvos(11.3))
+/*! @class MPSCNNYOLOLossNode
+ *  @discussion  This node calculates loss information during training
+ *               typically immediately after the inference portion
+ *               of network evaluation is performed. The result image
+ *               of the loss operations is typically the first gradient
+ *               image to be comsumed by the gradient passes that work
+ *               their way back up the graph. In addition, the node will
+ *               update the loss image in the MPSNNLabels with the
+ *               desired estimate of correctness. */
+@interface MPSCNNYOLOLossNode : MPSNNFilterNode
+
++(nonnull instancetype) nodeWithSource: (MPSNNImageNode * __nonnull) source
+                        lossDescriptor: (MPSCNNYOLOLossDescriptor * __nonnull) descriptor;
+
+-(nonnull instancetype) initWithSource: (MPSNNImageNode * __nonnull) source
+                        lossDescriptor: (MPSCNNYOLOLossDescriptor * __nonnull) descriptor;
+
+/*! @abstract Get the input node for labes and weights, for example to set the handle */
+@property (nonnull, readonly, retain, nonatomic) MPSNNLabelsNode * inputLabels;
+
+/*! @abstract The loss filter is its own gradient filter and doesn't provide a corresponding gradient node.
+ *  @discussion The image returned by the loss filter is the gradient image to be consumed by
+ *              the gradient filters corresponding to preceeding inference nodes.   */
+-(MPSNNGradientFilterNode*__nonnull) gradientFilterWithSources: (NSArray<MPSNNImageNode*> * __nonnull) gradientImages NS_UNAVAILABLE;
+
+@end
+
 
 #pragma mark -
 #pragma mark Other Nodes
@@ -2215,6 +2287,18 @@
                    integerScaleFactorX: (NSUInteger) integerScaleFactorX
                    integerScaleFactorY: (NSUInteger) integerScaleFactorY;
 
+/*! @abstract   Init a autoreleased node representing a MPSCNNUpsamplingBilinear kernel
+ *  @param      sourceNode              The MPSNNImageNode representing the source MPSImage for the filter
+ *  @param      integerScaleFactorX     The upsampling factor for the x dimension.
+ *  @param      integerScaleFactorY     The upsampling factor for the y dimension.
+ *  @param      alignCorners            Specifier whether the centers of the 4 corner pixels of the input and output regions are aligned,
+ *  @return     A new MPSNNFilter node for a MPSCNNUpsamplingBilinear kernel.
+ */
++(nonnull instancetype) nodeWithSource: (MPSNNImageNode * __nonnull) sourceNode
+                   integerScaleFactorX: (NSUInteger) integerScaleFactorX
+                   integerScaleFactorY: (NSUInteger) integerScaleFactorY
+                          alignCorners: (BOOL) alignCorners;
+
 /*! @abstract   Init a node representing a MPSCNNUpsamplingBilinear kernel
  *  @param      sourceNode              The MPSNNImageNode representing the source MPSImage for the filter
  *  @param      integerScaleFactorX     The upsampling factor for the x dimension.
@@ -2225,8 +2309,22 @@
                    integerScaleFactorX: (NSUInteger) integerScaleFactorX
                    integerScaleFactorY: (NSUInteger) integerScaleFactorY;
 
+
+/*! @abstract   Init a node representing a MPSCNNUpsamplingBilinear kernel
+ *  @param      sourceNode              The MPSNNImageNode representing the source MPSImage for the filter
+ *  @param      integerScaleFactorX     The upsampling factor for the x dimension.
+ *  @param      integerScaleFactorY     The upsampling factor for the y dimension.
+ *  @param      alignCorners            Specifier whether the centers of the 4 corner pixels of the input and output regions are aligned,
+ *  @return     A new MPSNNFilter node for a MPSCNNUpsamplingBilinear kernel.
+ */
+-(nonnull instancetype) initWithSource: (MPSNNImageNode * __nonnull) sourceNode
+                   integerScaleFactorX: (NSUInteger) integerScaleFactorX
+                   integerScaleFactorY: (NSUInteger) integerScaleFactorY
+                          alignCorners: (BOOL) alignCorners;
+
 @property (nonatomic, readonly)    double  scaleFactorX;
 @property (nonatomic, readonly)    double  scaleFactorY;
+@property (nonatomic, readonly)    BOOL    alignCorners;
 
 @end
 
@@ -2303,6 +2401,7 @@
 @property (nonatomic, readonly)    double  scaleFactorX;
 @property (nonatomic, readonly)    double  scaleFactorY;
 
+
 @end
 
 
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSNNOptimizers.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSNNOptimizers.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSNNOptimizers.h	1969-12-31 16:00:00.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSNNOptimizers.h	2018-05-30 21:11:03.000000000 -0700
@@ -0,0 +1,619 @@
+//
+//  MPSNNOptimizers.h
+//  MPSNeuralNetwork
+//
+//  Created by Dhruv Saksena on 2/15/18.
+//  Copyright © 2018 Apple. All rights reserved.
+//
+
+
+#ifndef MPSNNOptimizers_h
+#define MPSNNOptimizers_h
+
+#import <MPSCore/MPSKernel.h>
+#import <MPSMatrix/MPSMatrixTypes.h>
+
+#ifdef __cplusplus
+extern "C" {
+#endif
+
+/*!
+ *  Regularization is a technique usually used to avoid overfitting to avoid updating the weights once they become to big.
+ *  To achieve this the user adds the regularization function R(weight) to the loss of the training forward pass, and since the objective is to
+ *  minimize this loss we effectively keep the weight from getting too big.
+ *
+ *  It can be applied to all network parameters like bias, weights, gamma and beta.
+ *
+ *  Link to more info on regularization:
+ *  https://en.wikipedia.org/wiki/Regularization_(mathematics)
+ *
+ */
+#if defined(DOXYGEN)
+    typedef enum MPSNNRegularizationType
+#else
+    typedef NS_ENUM(NSUInteger, MPSNNRegularizationType)
+#endif
+    {
+        MPSNNRegularizationTypeNone MPS_ENUM_AVAILABLE_STARTING( macos(10.14), ios(12.0), tvos(12.0)) MPS_SWIFT_NAME(None) = 0,
+        /*!
+         *  Apply L1 regularization. L1 norm of weights, will be considered to be added to the loss to be minimized.
+         *  the gradient of the regularization loss turns to be 1 scaled with regularizationScale,
+         *  so we add that to the incoming gradient of value.
+         */
+        MPSNNRegularizationTypeL1 MPS_ENUM_AVAILABLE_STARTING( macos(10.14), ios(12.0), tvos(12.0)) = 1,
+        /*!
+         *  Apply L2 regularization. L2 norm of weights, will be considered to be added to the loss to be minimized.
+         *  the gradient of the regularization loss turns to be the original value scaled with regularizationScale,
+         *  so we add that to the incoming gradient of value.
+         */
+        MPSNNRegularizationTypeL2 MPS_ENUM_AVAILABLE_STARTING( macos(10.14), ios(12.0), tvos(12.0)) = 2,
+    } NS_ENUM_AVAILABLE(10_14, 12_0)
+#if defined(DOXYGEN)
+    MPSNNRegularizationType
+#endif
+    ;
+
+
+/*!
+ *  @class      MPSNNOptimizerDescriptor
+ *  @discussion The MPSNNOptimizerDescriptor base class. Optimizers are generally used to update trainable neural network parameters.
+ *              Users are usually expected to call these MPSKernels from the update methods on their Convolution or BatchNormalization data sources.
+ *
+ *              Before the gradient is used to update the original value, some preprocessing occurs on each gradient where it is scaled or clipped
+ *              If regularization is chosen the appropriate regularization loss gradient is added to the value gradient.
+ *
+ */
+MPS_CLASS_AVAILABLE_STARTING(macos(10.14), ios(12.0), tvos(12.0))
+@interface  MPSNNOptimizerDescriptor : NSObject
+
+/*! @property   learningRate
+ *  @abstract   The learningRate at which we update values
+ *  @discussion The default value is 0.001f
+ */
+@property (readwrite, nonatomic) float learningRate;
+
+/*! @property   gradientRescale
+ *  @abstract   The gradientRescale at which we apply to incoming gradient values
+ *  @discussion The default value is 1.0
+ */
+@property (readwrite, nonatomic) float gradientRescale;
+
+/*! @property   applyGradientClipping
+ *  @abstract   A bool which decides if gradient will be clipped
+ *  @discussion The default value is NO
+ */
+@property (readwrite, nonatomic) BOOL applyGradientClipping;
+
+/*! @property   gradientClipMax
+ *  @abstract   The maximum value at which incoming gradient will be clipped before rescaling, applyGradientClipping must be true
+ */
+@property (readwrite, nonatomic) float gradientClipMax;
+
+/*! @property   gradientClipMin
+ *  @abstract   The minimum value at which incoming gradient will be clipped before rescaling, applyGradientClipping must be true
+ */
+@property (readwrite, nonatomic) float gradientClipMin;
+
+/*! @property   regularizationScale
+ *  @abstract   The regularizationScale at which we apply L1 or L2 regularization, it gets ignored if regularization is None
+ *  @discussion The default value is 0.0
+ */
+@property (readwrite, nonatomic) float regularizationScale;
+
+/*! @property   regularizationType
+ *  @abstract   The regularizationType which we apply.
+ *  @discussion The default value is MPSRegularizationTypeNone
+ */
+@property (readwrite, nonatomic) MPSNNRegularizationType regularizationType;
+
+/*
+ *  @abstract   Initialization for the MPSNNOptimizerDescriptor object, no gradient clipping would be applied
+ *
+ *  @param      learningRate               The learningRate which will be applied
+ *  @param      gradientRescale            The gradientRescale which will be applied
+ *  @param      regularizationType         The regularizationType which will be applied
+ *  @param      regularizationScale        The regularizationScale which will be applied
+ *
+ *  @return     A valid MPSNNOptimizerDescriptor object or nil, if failure.
+ */
+-(nonnull instancetype) initWithLearningRate: (float) learningRate
+                             gradientRescale: (float) gradientRescale
+                          regularizationType: (MPSNNRegularizationType) regularizationType
+                         regularizationScale: (float) regularizationScale;
+
+
+/*
+ *  @abstract   Initialization for the MPSNNOptimizerDescriptor object
+ *
+ *  @param      learningRate               The learningRate which will be applied
+ *  @param      gradientRescale            The gradientRescale which will be applied
+ *  @param      applyGradientClipping      The BOOL which sets if gradientClipping would be applied to the gradient
+ *  @param      gradientClipMax            The gradientClipMax which will be applied
+ *  @param      gradientClipMin            The gradientClipMin which will be applied
+ *  @param      regularizationType         The regularizationType which will be applied
+ *  @param      regularizationScale        The regularizationScale which will be applied
+ *
+ *  @return     A valid MPSNNOptimizerDescriptor object or nil, if failure.
+ */
+-(nonnull instancetype) initWithLearningRate: (float) learningRate
+                             gradientRescale: (float) gradientRescale
+                       applyGradientClipping: (BOOL) applyGradientClipping
+                             gradientClipMax: (float) gradientClipMax
+                             gradientClipMin: (float) gradientClipMin
+                          regularizationType: (MPSNNRegularizationType) regularizationType
+                         regularizationScale: (float) regularizationScale;
+
+
+/*
+ *  @abstract   Creates a descriptor on autoreleaspool for the MPSNNOptimizerDescriptor object, no gradient clipping would be applied
+ *
+ *  @param      learningRate               The learningRate which will be applied
+ *  @param      gradientRescale            The gradientRescale which will be applied
+ *  @param      regularizationType         The regularizationType which will be applied
+ *  @param      regularizationScale        The regularizationScale which will be applied
+ *
+ *  @return     A valid MPSNNOptimizerDescriptor object or nil, if failure.
+ */
++(nonnull instancetype) optimizerDescriptorWithLearningRate: (float) learningRate
+                                            gradientRescale: (float) gradientRescale
+                                         regularizationType: (MPSNNRegularizationType) regularizationType
+                                        regularizationScale: (float) regularizationScale;
+
+/*
+ *  @abstract   Creates a descriptor on autoreleaspool for the MPSNNOptimizerDescriptor object
+ *
+ *  @param      learningRate               The learningRate which will be applied
+ *  @param      gradientRescale            The gradientRescale which will be applied
+ *  @param      applyGradientClipping      The BOOL which sets if gradientClipping would be applied to the gradient
+ *  @param      gradientClipMax            The gradientClipMax which will be applied
+ *  @param      gradientClipMin            The gradientClipMin which will be applied
+ *  @param      regularizationType         The regularizationType which will be applied
+ *  @param      regularizationScale        The regularizationScale which will be applied
+ *
+ *  @return     A valid MPSNNOptimizerDescriptor object or nil, if failure.
+ */
++(nonnull instancetype) optimizerDescriptorWithLearningRate: (float) learningRate
+                                            gradientRescale: (float) gradientRescale
+                                      applyGradientClipping: (BOOL) applyGradientClipping
+                                            gradientClipMax: (float) gradientClipMax
+                                            gradientClipMin: (float) gradientClipMin
+                                         regularizationType: (MPSNNRegularizationType) regularizationType
+                                        regularizationScale: (float) regularizationScale;
+
+@end  /* MPSNNOptimizerDescriptor */
+
+
+
+
+
+/*!
+ *  @class      MPSNNOptimizer
+ *  @discussion The MPSNNOptimizer base class, use one of the child classes, not to be directly used. Optimizers are generally used to update trainable neural network parameters.
+ *              Users are usually expected to call these MPSKernels from the update methods on their Convolution or BatchNormalization data sources.
+ *
+ *              Before the gradient is used to update the original value, some preprocessing occurs on each gradient where it is scaled or clipped
+ *              If regularization is chosen the appropriate regularization loss gradient is added to the value gradient.
+ *
+ *
+ */
+MPS_CLASS_AVAILABLE_STARTING(macos(10.14), ios(12.0), tvos(12.0))
+@interface  MPSNNOptimizer : MPSKernel
+
+/*! @property   learningRate
+ *  @abstract   The learningRate at which we update values
+ *  @discussion The default value is 1e-3
+ */
+@property (readonly, nonatomic) float learningRate;
+
+/*! @property   gradientRescale
+ *  @abstract   The gradientRescale at which we apply to incoming gradient values
+ *  @discussion The default value is 1.0
+ */
+@property (readonly, nonatomic) float gradientRescale;
+
+/*! @property   applyGradientClipping
+ *  @abstract   A bool which decides if gradient will be clipped
+ *  @discussion The default value is NO
+ */
+@property (readwrite, nonatomic) BOOL applyGradientClipping;
+
+/*! @property   gradientClipMax
+ *  @abstract   The maximum value at which incoming gradient will be clipped before rescaling, applyGradientClipping must be true
+ */
+@property (readonly, nonatomic) float gradientClipMax;
+
+/*! @property   gradientClipMin
+ *  @abstract   The minimum value at which incoming gradient will be clipped before rescaling, applyGradientClipping must be true
+ */
+@property (readonly, nonatomic) float gradientClipMin;
+
+/*! @property   regularizationScale
+ *  @abstract   The regularizationScale at which we apply L1 or L2 regularization, it gets ignored if regularization is None
+ *  @discussion The default value is 0.0
+ */
+@property (readonly, nonatomic) float regularizationScale;
+
+/*! @property   regularizationType
+ *  @abstract   The regularizationType which we apply.
+ *  @discussion The default value is MPSRegularizationTypeNone
+ */
+@property (readonly, nonatomic) MPSNNRegularizationType regularizationType;
+
+
+/*
+ * You must use one of the sub-classes of MPSNNOptimizer.
+ */
+-(nonnull instancetype) initWithDevice: (nonnull id <MTLDevice>) device     NS_UNAVAILABLE;
+
+-(void) setLearningRate: (float) newLearningRate;
+
+@end  /* MPSNNOptimizer */
+
+
+
+
+
+
+
+
+/*!
+ *  @class      MPSNNOptimizerStochasticGradientDescent
+ *  @discussion The MPSNNOptimizerStochasticGradientDescent performs a gradient descent with an optional momentum Update
+ *              RMSProp is also known as root mean square propagation.
+ *
+ *              useNestrov == NO:
+ *                  m[t]     = momentumScale * m[t-1] + learningRate * g
+ *                  variable = variable - m[t]
+ *
+ *              useNestrov == YES:
+ *                  m[t]     = momentumScale * m[t-1] + g
+ *                  variable = variable - (learningRate * (g + m[t] * momentumScale))
+ *
+ *
+ *              where,
+ *                g    is gradient of error wrt variable
+ *                m[t] is momentum of gradients it is a state we keep updating every update iteration
+ *
+ */
+MPS_CLASS_AVAILABLE_STARTING(macos(10.14), ios(12.0), tvos(12.0))
+@interface  MPSNNOptimizerStochasticGradientDescent : MPSNNOptimizer
+
+
+/*! @property   momentumScale
+ *  @abstract   The momentumScale at which we update momentum for values array
+ *  @discussion Default value is 0.0
+ *
+ */
+@property (readonly, nonatomic) float momentumScale;
+
+/*! @property   useNestrovMomentum
+ *  @abstract   Nestrov momentum is considered an improvement on the usual momentum update
+ *  @discussion Default value is NO
+ *
+ */
+@property (readonly, nonatomic) BOOL useNestrovMomentum;
+
+/*
+ * Use one of the other init methods.
+ */
+-(nonnull instancetype) initWithDevice: (nonnull id <MTLDevice>) device     NS_UNAVAILABLE;
+
+
+/*!
+ *  @abstract   Convenience initialization for the momentum update
+ *
+ *  @param      device                     The device on which the kernel will execute.
+ *  @param      learningRate               The learningRate which will be applied
+ *
+ *  @return     A valid MPSNNOptimizerStochasticGradientDescent object or nil, if failure.
+ */
+-(nonnull instancetype) initWithDevice: (nonnull id <MTLDevice>) device
+                          learningRate: (float) learningRate;
+
+/*!
+ *  @abstract   Full initialization for the momentum update
+ *
+ *  @param      device                     The device on which the kernel will execute.
+ *  @param      momentumScale              The momentumScale to update momentum for values array
+ *  @param      useNestrovMomentum         Use the Nestrov style momentum update
+ *  @param      optimizerDescriptor        The optimizerDescriptor which will have a bunch of properties to be applied
+ *
+ *
+ *  @return     A valid MPSNNOptimizerMomentum object or nil, if failure.
+ */
+-(nonnull instancetype) initWithDevice: (nonnull id <MTLDevice>) device
+                         momentumScale: (float) momentumScale
+                    useNestrovMomentum: (BOOL) useNestrovMomentum
+                   optimizerDescriptor: (nonnull MPSNNOptimizerDescriptor *) optimizerDescriptor;
+
+/*!
+ *  @abstract   Encode an MPSNNOptimizerMomentum object to a command buffer to perform out of place update
+ *
+ *  @param      commandBuffer              A valid MTLCommandBuffer to receive the encoded kernel.
+ *  @param      inputGradientVector        A valid MPSVector object which specifies the input vector of gradients for this update.
+ *  @param      inputValuesVector          A valid MPSVector object which specifies the input vector of values to be updated.
+ *  @param      inputMomentumVector        A valid MPSVector object which specifies the gradient momentum vector which will
+ *                                         be updated and overwritten.
+ *  @param      resultValuesVector         A valid MPSVector object which specifies the resultValues vector which will
+ *                                         be updated and overwritten.
+ *
+ *
+ *  @discussion The following operations would be applied
+ *
+ *
+ *              useNestrov == NO:
+ *                  m[t]     = momentumScale * m[t-1] + learningRate * g
+ *                  variable = variable - m[t]
+ *
+ *              useNestrov == YES:
+ *                  m[t]     = momentumScale * m[t-1] + g
+ *                  variable = variable - (learningRate * (g + m[t] * momentumScale))
+ *
+ *              inputMomentumVector == nil
+ *                  variable = variable - (learningRate * g)
+ *
+ *              where,
+ *                g    is gradient of error wrt variable
+ *                m[t] is momentum of gradients it is a state we keep updating every update iteration
+ *
+ *
+ */
+-(void) encodeToCommandBuffer: (nonnull id <MTLCommandBuffer>)  commandBuffer
+          inputGradientVector: (nonnull MPSVector *) inputGradientVector
+            inputValuesVector: (nonnull MPSVector *) inputValuesVector
+          inputMomentumVector: (nullable MPSVector *) inputMomentumVector
+           resultValuesVector: (nonnull MPSVector *) resultValuesVector
+MPS_SWIFT_NAME(encode(commandBuffer:inputGradientVector:inputValuesVector:inputSumOfSquaresVector:resultValuesVector:));
+
+@end  /* MPSNNOptimizerStochasticGradientDescent */
+
+
+
+
+
+
+
+
+
+/*!
+ *  @class      MPSNNOptimizerRMSProp
+ *  @discussion The MPSNNOptimizerRMSProp performs an RMSProp Update
+ *              RMSProp is also known as root mean square propagation.
+ *
+ *              s[t]     = decay * s[t-1] + (1 - decay) * (g ^ 2)
+ *              variable = variable - learningRate * g / (sqrt(s[t]) + epsilon)
+ *
+ *              where,
+ *                g    is gradient of error wrt variable
+ *                s[t] is weighted sum of squares of gradients
+ *
+ */
+MPS_CLASS_AVAILABLE_STARTING(macos(10.14), ios(12.0), tvos(12.0))
+@interface  MPSNNOptimizerRMSProp : MPSNNOptimizer
+
+
+/*! @property   decay
+ *  @abstract   The decay at which we update sumOfSquares
+ *  @discussion Default value is 0.9
+ *
+ */
+@property (readonly, nonatomic) double decay;
+
+/*! @property   epsilon
+ *  @abstract   The epsilon at which we update values
+ *  @discussion This value is usually used to ensure to avoid divide by 0, default value is 1e-8
+ *
+ */
+@property (readonly, nonatomic) float epsilon;
+
+/*
+ * Use one of the other init methods.
+ */
+-(nonnull instancetype) initWithDevice: (nonnull id <MTLDevice>) device     NS_UNAVAILABLE;
+
+
+/*!
+ *  @abstract   Convenience initialization for the RMSProp update
+ *
+ *  @param      device                     The device on which the kernel will execute.
+ *  @param      learningRate               The learningRate which will be applied
+ *
+ *  @return     A valid MPSNNOptimizerRMSProp object or nil, if failure.
+ */
+-(nonnull instancetype) initWithDevice: (nonnull id <MTLDevice>) device
+                          learningRate: (float) learningRate;
+
+/*!
+ *  @abstract   Full initialization for the rmsProp update
+ *
+ *  @param      device                     The device on which the kernel will execute.
+ *  @param      decay                      The decay to update sumOfSquares
+ *  @param      epsilon                    The epsilon which will be applied
+ *  @param      optimizerDescriptor        The optimizerDescriptor which will have a bunch of properties to be applied
+ *
+ *
+ *  @return     A valid MPSNNOptimizerRMSProp object or nil, if failure.
+ */
+-(nonnull instancetype) initWithDevice: (nonnull id <MTLDevice>) device
+                                 decay: (double) decay
+                               epsilon: (float) epsilon
+                   optimizerDescriptor: (nonnull MPSNNOptimizerDescriptor *) optimizerDescriptor;
+
+/*!
+ *  @abstract   Encode an MPSNNOptimizerRMSProp object to a command buffer to perform out of place update
+ *
+ *  @param      commandBuffer              A valid MTLCommandBuffer to receive the encoded kernel.
+ *  @param      inputGradientVector        A valid MPSVector object which specifies the input vector of gradients for this update.
+ *  @param      inputValuesVector          A valid MPSVector object which specifies the input vector of values to be updated.
+ *  @param      inputSumOfSquaresVector    A valid MPSVector object which specifies the gradient velocity vector which will
+ *                                         be updated and overwritten.
+ *  @param      resultValuesVector         A valid MPSVector object which specifies the resultValues vector which will
+ *                                         be updated and overwritten.
+ *
+ *
+ *  @discussion The following operations would be applied
+ *
+ *
+ *              s[t]     = decay * s[t-1] + (1 - decay) * (g ^ 2)
+ *              variable = variable - learningRate * g / (sqrt(s[t]) + epsilon)
+ *
+ *              where,
+ *                g    is gradient of error wrt variable
+ *                s[t] is weighted sum of squares of gradients
+ *
+ *
+ */
+-(void) encodeToCommandBuffer: (nonnull id <MTLCommandBuffer>)  commandBuffer
+          inputGradientVector: (nonnull MPSVector *) inputGradientVector
+            inputValuesVector: (nonnull MPSVector *) inputValuesVector
+      inputSumOfSquaresVector: (nonnull MPSVector *) inputSumOfSquaresVector
+           resultValuesVector: (nonnull MPSVector *) resultValuesVector
+MPS_SWIFT_NAME(encode(commandBuffer:inputGradientVector:inputValuesVector:inputSumOfSquaresVector:resultValuesVector:));
+
+@end  /* MPSNNOptimizerRMSProp */
+
+
+
+
+
+
+
+
+
+/*!
+ *  @class      MPSNNOptimizerAdam
+ *  @discussion The MPSNNOptimizerAdam performs an Adam Update
+ *
+ *              Initialization time
+ *              m[0] = 0 (Initialize initial 1st moment vector aka momentum, user is responsible for this)
+ *              v[0] = 0 (Initialize initial 2nd moment vector aka velocity, user is responsible for this)
+ *              t    = 0 (Initialize timestep)
+ *
+ *              https://arxiv.org/abs/1412.6980
+ *
+ *              At update time:
+ *              t = t + 1
+ *              lr[t] = learningRate * sqrt(1 - beta2^t) / (1 - beta1^t)
+ *
+ *              m[t]     = beta1 * m[t-1] + (1 - beta1) * g
+ *              v[t]     = beta2 * v[t-1] + (1 - beta2) * (g ^ 2)
+ *              variable = variable - lr[t] * m[t] / (sqrt(v[t]) + epsilon)
+ *
+ *              where,
+ *                g    is gradient of error wrt variable
+ *                v[t] is velocity
+ *                m[t] is momentum
+ *
+ */
+MPS_CLASS_AVAILABLE_STARTING(macos(10.14), ios(12.0), tvos(12.0))
+@interface  MPSNNOptimizerAdam : MPSNNOptimizer
+
+/*! @property   beta1
+ *  @abstract   The beta1 at which we update values
+ *  @discussion Default value is 0.9
+ *
+ */
+@property (readonly, nonatomic) double beta1;
+
+/*! @property   beta2
+ *  @abstract   The beta2 at which we update values
+ *  @discussion Default value is 0.999
+ *
+ */
+@property (readonly, nonatomic) double beta2;
+
+/*! @property   epsilon
+ *  @abstract   The epsilon at which we update values
+ *  @discussion This value is usually used to ensure to avoid divide by 0, default value is 1e-8
+ *
+ */
+@property (readonly, nonatomic) float epsilon;
+
+/*! @property   timeStep
+ *  @abstract   Current timeStep for the update, number of times update has occurred
+ *
+ */
+@property (readonly, nonatomic) NSUInteger timeStep;
+
+/*
+ * Use one of the other init methods.
+ */
+-(nonnull instancetype) initWithDevice: (nonnull id <MTLDevice>) device     NS_UNAVAILABLE;
+
+
+/*!
+ *  @abstract   Convenience initialization for the adam update
+ *
+ *  @param      device                     The device on which the kernel will execute.
+ *  @param      learningRate               The learningRate at which we will update values
+ *
+ *  @return     A valid MPSNNOptimizerAdam object or nil, if failure.
+ */
+-(nonnull instancetype) initWithDevice: (nonnull id <MTLDevice>) device
+                          learningRate: (float) learningRate;
+
+/*!
+ *  @abstract   Full initialization for the adam update
+ *
+ *  @param      device                     The device on which the kernel will execute.
+ *  @param      beta1                      The beta1 to update values
+ *  @param      beta2                      The beta2 to update values
+ *  @param      epsilon                    The epsilon at which we update values
+ *  @param      timeStep                   The timeStep at which values will start updating
+ *  @param      optimizerDescriptor        The optimizerDescriptor which will have a bunch of properties to be applied
+ *
+ *
+ *  @return     A valid MPSNNOptimizerAdam object or nil, if failure.
+ */
+-(nonnull instancetype) initWithDevice: (nonnull id <MTLDevice>) device
+                                 beta1: (double) beta1
+                                 beta2: (double) beta2
+                               epsilon: (float) epsilon
+                              timeStep: (NSUInteger) timeStep
+                   optimizerDescriptor: (nonnull MPSNNOptimizerDescriptor *) optimizerDescriptor;
+
+
+/*!
+ *  @abstract   Encode an MPSNNOptimizerAdam object to a command buffer to perform out of place update
+ *
+ *  @param      commandBuffer          A valid MTLCommandBuffer to receive the encoded kernel.
+ *  @param      inputGradientVector    A valid MPSVector object which specifies the input vector of gradients for this update.
+ *  @param      inputValuesVector      A valid MPSVector object which specifies the input vector of values to be updated.
+ *  @param      inputMomentumVector    A valid MPSVector object which specifies the gradient momentum vector which will
+ *                                     be updated and overwritten.
+ *  @param      inputVelocityVector    A valid MPSVector object which specifies the gradient velocity vector which will
+ *                                     be updated and overwritten.
+ *  @param      resultValuesVector     A valid MPSVector object which specifies the resultValues vector which will
+ *                                     be updated and overwritten.
+ *
+ *  @discussion The following operations would be applied
+ *
+ *              t = t + 1
+ *              lr[t] = learningRate * sqrt(1 - beta2^t) / (1 - beta1^t)
+ *
+ *              m[t]     = beta1 * m[t-1] + (1 - beta1) * g
+ *              v[t]     = beta2 * v[t-1] + (1 - beta2) * (g ^ 2)
+ *              variable = variable - lr[t] * m[t] / (sqrt(v[t]) + epsilon)
+ *
+ *
+ */
+-(void) encodeToCommandBuffer: (nonnull id <MTLCommandBuffer>)  commandBuffer
+          inputGradientVector: (nonnull MPSVector *) inputGradientVector
+            inputValuesVector: (nonnull MPSVector *) inputValuesVector
+          inputMomentumVector: (nonnull MPSVector *) inputMomentumVector
+          inputVelocityVector: (nonnull MPSVector *) inputVelocityVector
+           resultValuesVector: (nonnull MPSVector *) resultValuesVector
+MPS_SWIFT_NAME(encode(commandBuffer:inputGradientVector:inputValuesVector:inputMomentumVector:inputVelocityVector:resultValuesVector:));
+
+
+@end  /* MPSNNOptimizerAdam */
+
+
+
+
+
+#ifdef __cplusplus
+}
+#endif
+
+#endif /* MPSNNOptimizers_h */
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSNNReduce.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSNNReduce.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSNNReduce.h	2018-04-27 19:13:29.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSNNReduce.h	2018-05-31 01:41:13.000000000 -0700
@@ -106,6 +106,24 @@
 
 @end  /* MPSNNReduceFeatureChannelsMin */
 
+/*!
+ *  @class      MPSNNReduceFeatureChannelsArgumentMin
+ *  @discussion The MPSNNReduceFeatureChannelsArgumentMin returns the argument index that is the
+ *              location of the minimum value for feature channels of an image
+ */
+MPS_CLASS_AVAILABLE_STARTING(macos(10.14), ios(12.0), tvos(12.0))
+@interface  MPSNNReduceFeatureChannelsArgumentMin : MPSNNReduceUnary
+
+/*!
+*  @abstract Specifies information to apply the reduction operation on an image.
+*  @param    device            The device the filter will run on
+*  @return     A valid MPSNNReduceFeatureChannelsArgumentMin object or nil, if failure.
+*/
+
+-(nonnull instancetype) initWithDevice: (nonnull id <MTLDevice>) device     NS_DESIGNATED_INITIALIZER;
+
+@end  /* MPSNNReduceFeatureChannelsArgumentMin */
+
 
 /*!
  *  @class      MPSNNReduceRowMax
@@ -143,7 +161,7 @@
 
 /*!
  *  @class      MPSNNReduceFeatureChannelsMax
- *  @discussion The MPSNNReduceFeatureChannelsMax performs a reduction operation returning the maxinmum value for feature channels of an image
+ *  @discussion The MPSNNReduceFeatureChannelsMax performs a reduction operation returning the maximum value for feature channels of an image
  */
 MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), tvos(11.3))
 @interface  MPSNNReduceFeatureChannelsMax : MPSNNReduceUnary
@@ -158,6 +176,24 @@
 
 @end  /* MPSNNReduceFeatureChannelsMax */
 
+/*!
+ *  @class      MPSNNReduceFeatureChannelsArgumentMax
+ *  @discussion The MPSNNReduceFeatureChannelsArgumentMax performs returns the argument index that is the
+ *              location of the maximum value for feature channels of an image
+ */
+MPS_CLASS_AVAILABLE_STARTING(macos(10.14), ios(12.0), tvos(12.0))
+@interface  MPSNNReduceFeatureChannelsArgumentMax : MPSNNReduceUnary
+
+/*!
+*  @abstract Specifies information to apply the reduction operation on an image.
+*  @param    device            The device the filter will run on
+*  @return     A valid MPSNNReduceFeatureChannelsArgumentMax object or nil, if failure.
+*/
+
+-(nonnull instancetype) initWithDevice: (nonnull id <MTLDevice>) device     NS_DESIGNATED_INITIALIZER;
+
+@end  /* MPSNNReduceFeatureChannelsArgumentMax */
+    
 
 /*!
  *  @class      MPSNNReduceRowMean
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSNeuralNetwork.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSNeuralNetwork.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSNeuralNetwork.h	2018-04-25 16:14:04.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSNeuralNetwork.h	2018-05-30 21:11:03.000000000 -0700
@@ -19,6 +19,7 @@
 #import <MPSNeuralNetwork/MPSCNNDropout.h>
 #import <MPSNeuralNetwork/MPSRNNLayer.h>
 #import <MPSNeuralNetwork/MPSMatrixLayer.h>
+#import <MPSNeuralNetwork/MPSNNOptimizers.h>
 #import <MPSNeuralNetwork/MPSNNReduce.h>
 #import <MPSNeuralNetwork/MPSNNReshape.h>
 #import <MPSNeuralNetwork/MPSNNSlice.h>
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSNeuralNetworkTypes.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSNeuralNetworkTypes.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSNeuralNetworkTypes.h	2018-04-27 19:13:29.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSNeuralNetworkTypes.h	2018-05-30 21:11:03.000000000 -0700
@@ -94,13 +94,13 @@
  *               MPS allows either half float or full float accumulator type using appropriate flags.
  *               The choice of accmulator precision should be based on how much precision loss application can sustain
  *               without significanly affecting accuracy of network.
- *               Default accumulator precision is half (MPSNNConvolutionAccumulatorPrecisionOptionHalf).
+ *               The default accumulator precision is half (MPSNNConvolutionAccumulatorPrecisionOptionFloat).
  *               If accumulation of computational rounding error in the result is excessive,
  *               user can specify MPSNNConvolutionAccumulatorPrecisionOptionFloat for full float accumulator.
- *               Note that on some devices, which doesnt provide IEEE compliant half arithmetic (A10 and older), half precision
+ *               Note that on some devices, which do not provide IEEE compliant half arithmetic (A10 and older), half precision
  *               accumulator can cause excessive loss of precision causing severe loss in accuracy. MPS automatically
- *               ignores this option on those hardware and uses full float accumulator. On hardware that do support IEEE
- *               compliant half arithmetic and half accumulator do meet applications accuracy requirements, it can provide
+ *               ignores this option on those hardware and uses full float accumulator. On hardware that does support IEEE
+ *               compliant half arithmetic and half accumulator does meet applications accuracy requirements, it can provide
  *               significant performance benefits.
  */
     
@@ -114,7 +114,7 @@
     MPSNNConvolutionAccumulatorPrecisionOptionHalf        MPS_ENUM_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), tvos(11.3)) MPS_SWIFT_NAME(none) = 0U,
         
     /*! Set accumulator type to single precision float. */
-    MPSNNConvolutionAccumulatorPrecisionOptionFloat        MPS_ENUM_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), tvos(11.3))  = 1U << 1,
+    MPSNNConvolutionAccumulatorPrecisionOptionFloat        MPS_ENUM_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), tvos(11.3))  = 1U << 0,
         
 };
 
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSRNNLayer.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSRNNLayer.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSRNNLayer.h	2018-02-24 16:34:37.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSRNNLayer.h	2018-05-31 01:40:37.000000000 -0700
@@ -228,7 +228,7 @@
  *                      c_i =      Uh_ij * (r_j h0_j)  +  Vh_ij * (z_j h0_j)
  *                      h_i = gh(  Wh_ij * x_j  + c_i + bh_i  )
  *
- *                  h1_i = ( 1 - z_i ^ p)^(1/p) h0_i + z_i h_i
+ *                  h1_i = ( 1 - z_i ^ p)^(1/p) h_i + z_i h0_i
  *
  *
  *              The '*' stands for convolution (see @ref MPSRNNImageInferenceLayer) or matrix-vector/matrix multiplication
@@ -304,7 +304,7 @@
 
 /*! @property   flipOutputGates
  *  @abstract   If YES then the GRU-block output formula is changed to:
- *                  h1_i = ( 1 - z_i ^ p)^(1/p) h_i + z_i h0_i.
+ *                  h1_i = ( 1 - z_i ^ p)^(1/p) h0_i + z_i h_i.
  *              Defaults to NO.
  */
 @property(readwrite, nonatomic) BOOL        flipOutputGates;
@@ -793,6 +793,8 @@
 
 @end
 
+
+
 #pragma mark -
 #pragma mark MPSRNNMatrixInferenceLayer
 
@@ -812,10 +814,29 @@
  *              from a previous set of recurrent states, but this can be achieved quite easily by defining two separate
  *              unidirectional stacks of layers, and running the same input sequence on them separately (one forwards and one backwards)
  *              and ultimately combining the two result sequences as desired with auxiliary functions.
- *              The input and output vectors in encode calls are stored as rows of the input and output matrices and currently
- *              MPSRNNMatrixInferenceLayer supports only matrices with number of rows equal to one. The mathematical operation then is
- *              strictly speaking y^T = W x^T  <=> y = x W^T in the linear transformations of @ref MPSRNNSingleGateDescriptor,
- *              @ref MPSLSTMDescriptor and @ref MPSGRUDescriptor.
+ *              The input and output vectors in encode calls are stored as rows of the input and output matrices and
+ *              MPSRNNMatrixInferenceLayer supports matrices with decreasing number of rows: The row-indices identify the different
+ *              sequences that may be of different lengths - for example if we have three sequences:
+ *                  ( x1, x2, x3 ), ( y1, y2, y3, y4 ) and ( z1, z2 )
+ *              of vectors xi, yi and zi, then these can be inserted together as a batch to the sequence encoding kernel by
+ *              using the matrices:
+ *                  @code
+ *                           ( y1 )        ( y2 )        ( y3 )        ( y4 )
+ *                      m1 = ( x1 ),  m2 = ( x2 ),  m3 = ( x3 ),  m4 =
+ *                           ( z1 )        ( z2 )
+ *                  @endcode
+ *              If a recurrent output state is requested then it will contain the state corresponding to last inputs to each
+ *              sequence and if all the intermediate states are requested (see storeAllIntermediateStates),
+ *              then the shorter sequences will be propagated by copying the state of the previous output if the
+ *              input vector is not present in the sequence - in the example above the output states would be:
+ *                  @code
+ *                           ( s_y1 )        ( s_y2 )        ( s_y3 )        ( s_y4 )
+ *                      s1 = ( s_x1 ),  s2 = ( s_x2 ),  s3 = ( s_x3 ),  s4 = ( s_x3 )
+ *                           ( s_z1 )        ( s_z2 )        ( s_z2 )        ( s_z2 )
+ *                  @endcode
+ *              The mathematical operation described in the linear transformations of @ref MPSRNNSingleGateDescriptor
+ *              @ref MPSLSTMDescriptor and @ref MPSGRUDescriptor are y^T = W x^T  <=> y = x W^T, where x is the matrix containing
+ *              the input vectors as rows, y is the matrix containing the output vectors as rows and W is the weight matrix.
  *
  */
 MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(11.0), tvos(11.0))
@@ -901,8 +922,12 @@
  *                  results at the end using utility functions.
  *  @param      commandBuffer                   A valid MTLCommandBuffer to receive the encoded filter
  *  @param      sourceMatrices                  An array of valid MPSMatrix objects containing the sequence of source matrices.
+ *  @param      sourceOffsets                   An array of byte-offsets into the sourceMatrices, if nil zeros are assumed and
+ *                                                  if not nil must contain offset for every matrix in sourceMatrices.
  *  @param      destinationMatrices             An array valid MPSMatrices to be overwritten by result matrix sequence.
  *                                                  destinationMatrices may not alias sourceMatrices.
+ *  @param      destinationOffsets              An array of byte-offsets into the destinationMatrices, if nil zeros are assumed and
+ *                                                  if not nil must contain offset for every matrix in destinationMatrices.
  *  @param      recurrentInputState             An optional state containing the output matrices and memory cells (for LSTMs)
  *                                                  of the layer obtained from the previous input matrices in a sequence of inputs.
  *                                                  Has to be the output of a previous call to this function or nil (assumed zero).
@@ -943,6 +968,17 @@
 
 -( void )  encodeSequenceToCommandBuffer:(nonnull id<MTLCommandBuffer>)commandBuffer
                           sourceMatrices:(NSArray<MPSMatrix*> * __nonnull)sourceMatrices
+                           sourceOffsets:(NSUInteger * __nullable) sourceOffsets
+                     destinationMatrices:(NSArray<MPSMatrix*> * __nonnull)destinationMatrices
+                      destinationOffsets:(NSUInteger * __nullable) destinationOffsets
+                     recurrentInputState:(MPSRNNRecurrentMatrixState * __nullable)recurrentInputState
+                   recurrentOutputStates:(NSMutableArray<MPSRNNRecurrentMatrixState*>  * __nullable)recurrentOutputStates
+MPS_SWIFT_NAME( encodeSequence(commandBuffer:sourceMatrices:sourceOffsets:destinationMatrices:destinationOffsets:recurrentInputState:recurrentOutputStates:))
+MPS_AVAILABLE_STARTING(macos(10.14), ios(12.0), tvos(12.0));
+
+
+-( void )  encodeSequenceToCommandBuffer:(nonnull id<MTLCommandBuffer>)commandBuffer
+                          sourceMatrices:(NSArray<MPSMatrix*> * __nonnull)sourceMatrices
                      destinationMatrices:(NSArray<MPSMatrix*> * __nonnull)destinationMatrices
                      recurrentInputState:(MPSRNNRecurrentMatrixState * __nullable)recurrentInputState
                    recurrentOutputStates:(NSMutableArray<MPSRNNRecurrentMatrixState*>  * __nullable)recurrentOutputStates
@@ -1008,6 +1044,417 @@
 
 @end    /* MPSRNNMatrixInferenceLayer */
 
+
+
+
+/*!
+ *  @class      MPSRNNMatrixTrainingState
+ *  @dependency This depends on Metal.framework
+ *  @discussion This class holds the data that is passed from the forward pass needed in the backward pass.
+ *
+ */
+MPS_CLASS_AVAILABLE_STARTING( macos(10.14), ios(12.0), tvos(12.0))
+@interface  MPSRNNMatrixTrainingState : MPSState
+@end
+
+/*! @enum       MPSRNNMatrixId
+ *  @abstract   Defines which matrix is to be copied in or out of the trainable RNN layer -
+ *              @see MPSRNNMatrixTrainingLayer:encodeCopyWeightsToCommandBuffer. That is, this identifies a
+ *              matrix within the set of trainable weight parameters in @ref initWithDevice, @ref createWeightGradientMatrices
+ *              @ref encodeForwardSequenceToCommandBuffer, @ref encodeGradientSequenceToCommandBuffer etc.
+ */
+#if defined(DOXYGEN)
+#    define MPS_SWIFT_NAME(_a)
+#    define MPS_ENUM_AVAILABLE_STARTING(...)
+typedef enum MPSRNNMatrixId
+#else
+typedef NS_ENUM(NSUInteger, MPSRNNMatrixId)
+#endif
+{
+    MPSRNNMatrixIdSingleGateInputWeights            MPS_ENUM_AVAILABLE_STARTING( macos(10.14), ios(12.0), tvos(12.0)) MPS_SWIFT_NAME(SingleGateInputWeights)  = 0,
+    MPSRNNMatrixIdSingleGateRecurrentWeights        MPS_ENUM_AVAILABLE_STARTING( macos(10.14), ios(12.0), tvos(12.0)),
+    MPSRNNMatrixIdSingleGateBiasTerms               MPS_ENUM_AVAILABLE_STARTING( macos(10.14), ios(12.0), tvos(12.0)),
+
+
+    MPSRNNMatrixIdLSTMInputGateInputWeights         MPS_ENUM_AVAILABLE_STARTING( macos(10.14), ios(12.0), tvos(12.0)),
+    MPSRNNMatrixIdLSTMInputGateRecurrentWeights     MPS_ENUM_AVAILABLE_STARTING( macos(10.14), ios(12.0), tvos(12.0)),
+    MPSRNNMatrixIdLSTMInputGateMemoryWeights        MPS_ENUM_AVAILABLE_STARTING( macos(10.14), ios(12.0), tvos(12.0)),
+    MPSRNNMatrixIdLSTMInputGateBiasTerms            MPS_ENUM_AVAILABLE_STARTING( macos(10.14), ios(12.0), tvos(12.0)),
+
+    MPSRNNMatrixIdLSTMForgetGateInputWeights         MPS_ENUM_AVAILABLE_STARTING( macos(10.14), ios(12.0), tvos(12.0)),
+    MPSRNNMatrixIdLSTMForgetGateRecurrentWeights     MPS_ENUM_AVAILABLE_STARTING( macos(10.14), ios(12.0), tvos(12.0)),
+    MPSRNNMatrixIdLSTMForgetGateMemoryWeights        MPS_ENUM_AVAILABLE_STARTING( macos(10.14), ios(12.0), tvos(12.0)),
+    MPSRNNMatrixIdLSTMForgetGateBiasTerms            MPS_ENUM_AVAILABLE_STARTING( macos(10.14), ios(12.0), tvos(12.0)),
+
+    MPSRNNMatrixIdLSTMMemoryGateInputWeights         MPS_ENUM_AVAILABLE_STARTING( macos(10.14), ios(12.0), tvos(12.0)),
+    MPSRNNMatrixIdLSTMMemoryGateRecurrentWeights     MPS_ENUM_AVAILABLE_STARTING( macos(10.14), ios(12.0), tvos(12.0)),
+    MPSRNNMatrixIdLSTMMemoryGateMemoryWeights        MPS_ENUM_AVAILABLE_STARTING( macos(10.14), ios(12.0), tvos(12.0)),
+    MPSRNNMatrixIdLSTMMemoryGateBiasTerms            MPS_ENUM_AVAILABLE_STARTING( macos(10.14), ios(12.0), tvos(12.0)),
+
+    MPSRNNMatrixIdLSTMOutputGateInputWeights         MPS_ENUM_AVAILABLE_STARTING( macos(10.14), ios(12.0), tvos(12.0)),
+    MPSRNNMatrixIdLSTMOutputGateRecurrentWeights     MPS_ENUM_AVAILABLE_STARTING( macos(10.14), ios(12.0), tvos(12.0)),
+    MPSRNNMatrixIdLSTMOutputGateMemoryWeights        MPS_ENUM_AVAILABLE_STARTING( macos(10.14), ios(12.0), tvos(12.0)),
+    MPSRNNMatrixIdLSTMOutputGateBiasTerms            MPS_ENUM_AVAILABLE_STARTING( macos(10.14), ios(12.0), tvos(12.0)),
+
+
+    MPSRNNMatrixIdGRUInputGateInputWeights            MPS_ENUM_AVAILABLE_STARTING( macos(10.14), ios(12.0), tvos(12.0)),
+    MPSRNNMatrixIdGRUInputGateRecurrentWeights        MPS_ENUM_AVAILABLE_STARTING( macos(10.14), ios(12.0), tvos(12.0)),
+    MPSRNNMatrixIdGRUInputGateBiasTerms               MPS_ENUM_AVAILABLE_STARTING( macos(10.14), ios(12.0), tvos(12.0)),
+
+    MPSRNNMatrixIdGRURecurrentGateInputWeights        MPS_ENUM_AVAILABLE_STARTING( macos(10.14), ios(12.0), tvos(12.0)),
+    MPSRNNMatrixIdGRURecurrentGateRecurrentWeights    MPS_ENUM_AVAILABLE_STARTING( macos(10.14), ios(12.0), tvos(12.0)),
+    MPSRNNMatrixIdGRURecurrentGateBiasTerms           MPS_ENUM_AVAILABLE_STARTING( macos(10.14), ios(12.0), tvos(12.0)),
+
+    MPSRNNMatrixIdGRUOutputGateInputWeights            MPS_ENUM_AVAILABLE_STARTING( macos(10.14), ios(12.0), tvos(12.0)),
+    MPSRNNMatrixIdGRUOutputGateRecurrentWeights        MPS_ENUM_AVAILABLE_STARTING( macos(10.14), ios(12.0), tvos(12.0)),
+    MPSRNNMatrixIdGRUOutputGateInputGateWeights        MPS_ENUM_AVAILABLE_STARTING( macos(10.14), ios(12.0), tvos(12.0)),
+    MPSRNNMatrixIdGRUOutputGateBiasTerms               MPS_ENUM_AVAILABLE_STARTING( macos(10.14), ios(12.0), tvos(12.0)),
+
+    MPSRNNMatrixId_count // Do not use - auxiliary enum value that gives number of ids.
+
+}
+#if defined(DOXYGEN)
+MPSRNNMatrixId
+#endif
+;
+
+
+
+
+#pragma mark -
+#pragma mark MPSRNNMatrixTrainingLayer
+
+/*!
+ *  @class      MPSRNNMatrixTrainingLayer
+ *  @dependency This depends on Metal.framework
+ *  @discussion The MPSRNNMatrixTrainingLayer specifies a recurrent neural network layer for training on MPSMatrices.
+ *
+ *              A MPSRNNMatrixTrainingLayer is initialized using a @ref MPSRNNLayerDescriptor, which further specifies the
+ *              recurrent network layer.
+ *              The input and output vectors in encode calls are stored as rows of the input and output matrices and
+ *              MPSRNNMatrixTrainingLayer supports matrices with decreasing number of rows: The row-indices identify the different
+ *              sequences that may be of different lengths - for example if we have three sequences:
+ *                  ( x1, x2, x3 ), ( y1, y2, y3, y4 ) and ( z1, z2 )
+ *              of vectors xi, yi and zi, then these can be inserted together as a batch to the sequence encoding kernel by
+ *              using the matrices:
+ *                  @code
+ *                           ( y1 )        ( y2 )        ( y3 )        ( y4 )
+ *                      m1 = ( x1 ),  m2 = ( x2 ),  m3 = ( x3 ),  m4 =
+ *                           ( z1 )        ( z2 )
+ *                  @endcode
+ *              The gradient computation pass is then achieved by passing the corresponding gradient sequence from the
+ *              previous layer ( dx1, dx2, dx3 ), ( dy1, dy2, dy3, dy4 ) and ( dz1, dz2 ) as matrices
+ *                  @code
+ *                            ( dy1 )         ( dy2 )         ( dy3 )         ( dy4 )
+ *                      dm1 = ( dx1 ),  dm2 = ( dx2 ),  dm3 = ( dx3 ),  dm4 =
+ *                            ( dz1 )         ( dz2 )
+ *                  @endcode
+ *
+ *              The mathematical operation described in the linear transformations of @ref MPSRNNSingleGateDescriptor
+ *              @ref MPSLSTMDescriptor and @ref MPSGRUDescriptor are y^T = W x^T  <=> y = x W^T, where x is the matrix containing
+ *              the input vectors as rows, y is the matrix containing the output vectors as rows and W is the weight matrix.
+ *
+ */
+MPS_CLASS_AVAILABLE_STARTING( macos(10.14), ios(12.0), tvos(12.0))
+@interface  MPSRNNMatrixTrainingLayer : MPSKernel
+
+
+/*! @property   inputFeatureChannels
+ *  @abstract   The number of feature channels input vector/matrix.
+ */
+@property(readonly, nonatomic) NSUInteger       inputFeatureChannels;
+
+/*! @property   outputFeatureChannels
+ *  @abstract   The number of feature channels in the output vector/matrix.
+ */
+@property(readonly, nonatomic) NSUInteger       outputFeatureChannels;
+
+/*! @property   storeAllIntermediateStates
+ *  @abstract   If YES then calls to functions @ref encodeForwardSequenceToCommandBuffer and
+ *              @ref encodeGradientSequenceToCommandBuffer return every recurrent state
+ *              in the array: recurrentOutputStates.
+ *              Defaults to NO.
+ */
+@property(readwrite, nonatomic) BOOL            storeAllIntermediateStates;
+
+
+/*! @property   recurrentOutputIsTemporary
+ *  @abstract   How recurrent output states from @ref encodeForwardSequenceToCommandBuffer
+ *              and encodeGradientSequenceToCommandBuffer are constructed.
+ *              Defaults to NO. For reference @see MPSState.
+ */
+@property(readwrite, nonatomic) BOOL            recurrentOutputIsTemporary;
+
+
+/*! @property   trainingStateIsTemporary
+ *  @abstract   How training output states from @ref encodeForwardSequenceToCommandBuffer are constructed.
+ *              Defaults to NO. For reference @see MPSState.
+ */
+@property(readwrite, nonatomic) BOOL            trainingStateIsTemporary;
+
+/*! @property   accumulateWeightGradients
+ *  @abstract   If yes then the computed weight gradients are accumulated on top of existing values in
+ *              calls to the gradient computation functions: encodeGradientSequenceToCommandBuffer.
+ *              Defaults to NO.
+ */
+@property(readwrite, nonatomic) BOOL            accumulateWeightGradients;
+
+
+/*!
+ *  @abstract   Initializes a linear (fully connected) RNN kernel for training
+ *  @param      device                      The MTLDevice on which this MPSRNNMatrixLayer filter will be used
+ *  @param      rnnDescriptor               The descriptor that defines the RNN layer
+ *  @param      trainableWeights            An array where to store the weights of the layer as MPSMatrices.
+ *                                          NOTE: The exact layout and number of matrices may vary between
+ *                                          platforms and therefore you should not save out these weights directly,
+ *                                          but instead use the function encodeCopyWeightsToCommandBuffer to identify
+ *                                          the weights and biases for serialization.
+ *                                          Typically you should pass here an initialized but empty NSMutableArray and
+ *                                          when this function returns the array will have been populated with the
+ *                                          weight matrices needed in the encode-calls, by using initial values from
+ *                                          the datasources in rnnDescriptor.
+ *  @return     A valid MPSRNNMatrixTrainingLayer object or nil, if failure.
+ */
+-(nonnull instancetype) initWithDevice: (nonnull id <MTLDevice>) device
+                         rnnDescriptor: (nonnull const MPSRNNDescriptor*) rnnDescriptor
+                      trainableWeights: (NSMutableArray<MPSMatrix*>  * __nonnull)trainableWeights
+NS_DESIGNATED_INITIALIZER
+MPS_AVAILABLE_STARTING(macos(10.14), ios(12.0), tvos(12.0));
+
+
+/*!
+ *  @abstract   Initializes a set of matrices that can be used in training for weight and bias gradient outputs in
+ *              @see encodeBackwardSequenceToCommandBuffer. Can be also used to easily create auxiliary matrices for example
+ *              for ADAM and other advanced optimization schemes. The layout and number of matrices is the same as for the outputs of
+ *              @see initWithDevice, but the data type may differ. NOTE: These matrices cannot be used as weight matrices in the
+ *              forward and backward encode calls, but matrices from initWithDevice() or createWeightMatrices() should be used instead.
+ *  @param      matricesOut                 An array where the newly created matrices will be stored, will be initialized to zero.
+ *  @param      dataType                    Datatype for the entries - currently MPSDataTypeFloat32 and MPSDataTypeFloat16 are supported.
+ */
+-(void) createWeightGradientMatrices: (NSMutableArray<MPSMatrix*>  * __nonnull) matricesOut
+                            dataType: (MPSDataType) dataType
+MPS_AVAILABLE_STARTING(macos(10.14), ios(12.0), tvos(12.0));
+
+/*!
+ *  @abstract   As @ref createWeightGradientMatrices, but the matrices will be temporary with readCount = 1, which means that they
+ *              become invalid after the first encode call that reads them. Note also that as the matrices are temporary, their
+ *              storage mode will be private which means that you can only access the data using a kernel on the GPU.
+ *  @param      matricesOut                 An array where the newly created matrices will be stored, will be initialized to zero.
+ *  @param      dataType                    Datatype for the entries - currently MPSDataTypeFloat32 and MPSDataTypeFloat16 are supported.
+ *  @param      commandBuffer               The command buffer that the temporary matrices will live on.
+ */
+-(void) createTemporaryWeightGradientMatrices: (NSMutableArray<MPSMatrix*>  * __nonnull) matricesOut
+                                     dataType: (MPSDataType) dataType
+                                commandBuffer: (nonnull id<MTLCommandBuffer>) commandBuffer
+MPS_AVAILABLE_STARTING(macos(10.14), ios(12.0), tvos(12.0));
+
+
+/*!
+ *  @abstract   Initializes a set of matrices that can be used in training for weight and bias matrices in
+ *              the forward and backward passes. The layout, datatype and number of matrices is the same as for the outputs of
+ *              @see initWithDevice.
+ *  @param      matricesOut                 An array where the newly created matrices will be stored, will be initialized to zero.
+ */
+-(void) createWeightMatrices: (NSMutableArray<MPSMatrix*>  * __nonnull) matricesOut
+MPS_AVAILABLE_STARTING(macos(10.14), ios(12.0), tvos(12.0));
+
+
+/*
+ * Use initWithDevice:rnnDescriptor instead
+ */
+-(nonnull instancetype) initWithDevice: (nonnull id <MTLDevice>) device NS_UNAVAILABLE;
+
+
+/*!
+ *  @abstract   Encode a copy kernel that copies one matrix from the trainable weight set to a matrix with standard layout,
+ *              where the column index is the input feature channel index (in forward direction) and row index is the output
+ *              feature channel index.
+ *  @param      commandBuffer                   A valid MTLCommandBuffer to receive the encoded filter
+ *  @param      weights                         An array weights from @see initWithDevice or @see createWeightMatrices.
+ *  @param      matrixId                        Which matrix to copy - has to be a valid Id based on inputs defined in
+ *                                              the rnnDescriptor of @see initWithDevice.
+ *  @param      matrix                          The destination or source matrix that is used in the copy.
+ *  @param      copyFromWeightsToMatrix         If YES then the copy direction is from the set of trainable 'weights' to 'matrix',
+ *                                              otherwise the copy is done from 'matrix' to 'weights'.
+ *  @param      matrixOffset                    A (valid) offset into matrix to be applied to the copy operation.
+ */
+
+-( void )  encodeCopyWeightsToCommandBuffer: (nonnull id<MTLCommandBuffer>)commandBuffer
+                                    weights: (NSArray<MPSMatrix*>  * __nonnull)weights
+                                   matrixId: (MPSRNNMatrixId) matrixId
+                                     matrix: (MPSMatrix * __nonnull) matrix
+                    copyFromWeightsToMatrix: (BOOL) copyFromWeightsToMatrix
+                               matrixOffset: (MTLOrigin) matrixOffset
+
+MPS_SWIFT_NAME( encodeCopyWeights(commandBuffer:weights:matrixId:matrix:copyFromWeightsToMatrix:matrixOffset:));
+
+
+/*!
+ *  @abstract   Encode an MPSRNNMatrixTrainingLayer forward pass kernel for a sequence of inputs into a command buffer.
+ *  @param      commandBuffer                   A valid MTLCommandBuffer to receive the encoded filter
+ *  @param      sourceMatrices                  An array of valid MPSMatrix objects containing the sequence of source matrices.
+ *  @param      sourceOffsets                   An array of byte-offsets into the sourceMatrices, if nil zeros are assumed and
+ *                                                  if not nil must contain offset for every matrix in sourceMatrices.
+ *  @param      destinationMatrices             An array valid MPSMatrices to be overwritten by result matrix sequence.
+ *                                                  destinationMatrices may not alias sourceMatrices.
+ *  @param      destinationOffsets              An array of byte-offsets into the destinationMatrices, if nil zeros are assumed and
+ *                                                  if not nil must contain offset for every matrix in destinationMatrices.
+ *  @param      trainingStates                   An array containing the training states to be passed to the gradient computation
+ *                                                  encode function.
+ *  @param      recurrentInputState             An optional state containing the output matrices and memory cells (for LSTMs)
+ *                                                  of the layer obtained from the previous input matrices in a sequence of inputs.
+ *                                                  Has to be the output of a previous call to this function or nil (assumed zero).
+ *  @param      recurrentOutputStates           An array that will be appended with the recurrent output states. May not be nil.
+ *                                                  If recurrentOutputIsTemporary is YES and then all returned recurrent states
+ *                                                  will be temporary. @see MPSState:isTemporary.
+ *  @param      weights                         An array of valid MPSMatrix objects containing the weights, should be the array
+ *                                                  that was produced either by @see initWithDevice or @see createWeightMatrices.
+ */
+
+-( void )  encodeForwardSequenceToCommandBuffer:(nonnull id<MTLCommandBuffer>)commandBuffer
+                                 sourceMatrices:(NSArray<MPSMatrix*> * __nonnull)sourceMatrices
+                                  sourceOffsets:(NSUInteger * __nullable)sourceOffsets
+                            destinationMatrices:(NSArray<MPSMatrix*> * __nonnull)destinationMatrices
+                             destinationOffsets:(NSUInteger * __nullable)destinationOffsets
+                                 trainingStates:(NSMutableArray<MPSRNNMatrixTrainingState*> * __nonnull) trainingStates
+                            recurrentInputState:(MPSRNNRecurrentMatrixState * __nullable)recurrentInputState
+                          recurrentOutputStates:(NSMutableArray<MPSRNNRecurrentMatrixState*>  * __nullable)recurrentOutputStates
+                                        weights:(NSArray<MPSMatrix*>  * __nonnull)weights
+
+MPS_SWIFT_NAME( encodeForwardSequence(commandBuffer:sourceMatrices:sourceOffsets:destinationMatrices:destinationOffsets:trainingStates:recurrentInputState:recurrentOutputStates:weights:));
+
+/*!
+ *  @abstract   Encode an MPSRNNMatrixTrainingLayer forward pass kernel for a sequence of inputs into a command buffer.
+ *  @param      commandBuffer                   A valid MTLCommandBuffer to receive the encoded filter
+ *  @param      sourceMatrices                  An array of valid MPSMatrix objects containing the sequence of source matrices.
+ *  @param      destinationMatrices             An array valid MPSMatrices to be overwritten by result matrix sequence.
+ *                                                  destinationMatrices may not alias sourceMatrices.
+ *  @param      trainingStates                   An array containing the training states to be passed to the gradient computation
+ *                                                  encode function.
+ *  @param      weights                         An array of valid MPSMatrix objects containing the weights, should be the array
+ *                                                  that was produced either by @see initWithDevice or @see createWeightMatrices.
+ */
+
+-( void )  encodeForwardSequenceToCommandBuffer:(nonnull id<MTLCommandBuffer>)commandBuffer
+                                 sourceMatrices:(NSArray<MPSMatrix*> * __nonnull)sourceMatrices
+                            destinationMatrices:(NSArray<MPSMatrix*> * __nonnull)destinationMatrices
+                                 trainingStates:(NSMutableArray<MPSRNNMatrixTrainingState*> * __nonnull) trainingStates
+                                        weights:(NSArray<MPSMatrix*>  * __nonnull)weights
+
+MPS_SWIFT_NAME( encodeForwardSequence(commandBuffer:sourceMatrices:destinationMatrices:trainingStates:weights:));
+
+
+
+/*!
+ *  @abstract   Encode an MPSRNNMatrixTrainingLayer gradient pass kernel for a sequence of input gradients into a command buffer.
+ *              NOTE: The time sequence indexing follows the array indexing in the inputs: sourceGradients[0] has to contain the
+ *              gradients corresponding to the first matrix in the forward pass corresponding to the current subsequence, which is
+ *              typically sourceMatrices[0].
+ *  @param      commandBuffer                   A valid MTLCommandBuffer to receive the encoded filter
+ *  @param      forwardSources                  An array of MPSMatrix objects containing the sequence of source matrices of the forward pass.
+ *  @param      forwardSourceOffsets            An array of byte-offsets into the forwardSources, if nil zeros are assumed and
+ *                                                  if not nil must contain offset for every matrix in forwardSources.
+ *  @param      sourceGradients                 An array of valid MPSMatrix objects containing the sequence of source gradient matrices.
+ *  @param      sourceGradientOffsets           An array of byte-offsets into the sourceGradients, if nil zeros are assumed and
+ *                                                  if not nil must contain offset for every matrix in sourceGradients.
+ *  @param      destinationGradients            An array valid MPSMatrix objects that will receive the backpropagated gradients, may be
+ *                                                  nil if not needed (for example first layer in graph).
+ *  @param      destinationOffsets              An array of byte-offsets into the destinationGradients, if nil zeros are assumed and
+ *                                                  if not nil must contain offset for every matrix in destinationGradients.
+ *  @param      weightGradients                 An array of valid MPSMatrix objects that will receive the gradient wrt. weights and
+ *                                                  biases of the layer - should be the array that was produced either
+ *                                                  by @see initWithDevice or @see createWeightMatrices. May be nil in which case
+ *                                                  the gradients for the weights are not computed.
+ *  @param      trainingStates                  An array containing the training states from the forward pass - the array must contain
+ *                                                  the states corresponding to the input gradients is sourceGradients.
+ *  @param      recurrentInputState             An optional state containing the output matrices and memory cells (for LSTMs)
+ *                                                  of the layer obtained from the previous input gradients in a sequence of inputs.
+ *                                                  Has to be the output of a previous call to this function or nil (assumed zero).
+ *  @param      recurrentOutputStates           An array that will be appended with the recurrent output states. Can be nil.
+ *                                                  If recurrentOutputIsTemporary is YES and then all returned recurrent states
+ *                                                  will be temporary. @see MPSState:isTemporary.
+ *  @param      weights                         An array of valid MPSMatrix objects containing the weights, should be the array
+ *                                                  that was produced either by @see initWithDevice or @see createWeightMatrices.
+ */
+
+-( void )  encodeGradientSequenceToCommandBuffer:(nonnull id<MTLCommandBuffer>) commandBuffer
+                                  forwardSources:(NSArray<MPSMatrix*> * __nonnull) forwardSources
+                            forwardSourceOffsets:(NSUInteger * __nullable)forwardSourceOffsets
+                                 sourceGradients:(NSArray<MPSMatrix*> * __nonnull) sourceGradients
+                           sourceGradientOffsets:(NSUInteger * __nullable)sourceGradientOffsets
+                            destinationGradients:(NSArray<MPSMatrix*> * __nullable) destinationGradients
+                              destinationOffsets:(NSUInteger * __nullable)destinationOffsets
+                                 weightGradients:(NSArray<MPSMatrix*> * __nullable) weightGradients
+                                  trainingStates:(NSArray<MPSRNNMatrixTrainingState*> * __nonnull) trainingStates
+                             recurrentInputState:(MPSRNNRecurrentMatrixState * __nullable) recurrentInputState
+                           recurrentOutputStates:(NSMutableArray<MPSRNNRecurrentMatrixState*>  * __nullable) recurrentOutputStates
+                                         weights:(NSArray<MPSMatrix*>  * __nonnull)weights
+
+MPS_SWIFT_NAME( encodeGradientSequence(commandBuffer:forwardSources:forwardSourceOffsets:sourceGradients:sourceOffsets:destinationGradients:destinationOffsets:weightGradients:trainingStates:recurrentInputState:recurrentOutputStates:weights:));
+
+
+/*!
+ *  @abstract   Encode an MPSRNNMatrixTrainingLayer gradient pass kernel for a sequence of input gradients into a command buffer.
+ *              NOTE: The time sequence indexing follows the array indexing in the inputs: sourceGradients[0] has to contain the
+ *              gradients corresponding to the first matrix in the forward pass corresponding to the current subsequence, which is
+ *              typically sourceMatrices[0].
+ *  @param      commandBuffer                   A valid MTLCommandBuffer to receive the encoded filter
+ *  @param      forwardSources                  An array of MPSMatrix objects containing the sequence of source matrices of the forward pass.
+ *  @param      sourceGradients                 An array of MPSMatrix objects containing the sequence of source gradient matrices.
+ *  @param      destinationGradients            An array valid MPSMatrix objects that will receive the backpropagated gradients, may be
+ *                                                  nil if not needed (for example first layer in graph).
+ *  @param      weightGradients                 An array valid MPSMatrix objects that will receive the gradient wrt. weights and
+ *                                                  biases of the layer - should be the array that was produced either
+ *                                                  by @see initWithDevice or @see createWeightMatrices. May be nil in which case
+ *                                                  the gradients for the weights are not computed.
+ *                                                  NOTE: The weight gradients are accumulated on top of existing values so
+ *
+ *  @param      trainingStates                  An array containing the training states from the forward pass - the array must contain
+ *                                                  the states corresponding to the input gradients is sourceGradients.
+ *  @param      weights                         An array of valid MPSMatrix objects containing the weights, should be the array
+ *                                                  that was produced either by @see initWithDevice or @see createWeightMatrices.
+ */
+
+-( void )  encodeGradientSequenceToCommandBuffer:(nonnull id<MTLCommandBuffer>) commandBuffer
+                                  forwardSources:(NSArray<MPSMatrix*> * __nonnull) forwardSources
+                                 sourceGradients:(NSArray<MPSMatrix*> * __nonnull) sourceGradients
+                            destinationGradients:(NSArray<MPSMatrix*> * __nullable) destinationGradients
+                                 weightGradients:(NSArray<MPSMatrix*> * __nullable) weightGradients
+                                  trainingStates:(NSArray<MPSRNNMatrixTrainingState*> * __nonnull) trainingStates
+                                         weights:(NSArray<MPSMatrix*>  * __nonnull)weights
+
+MPS_SWIFT_NAME( encodeGradientSequence(commandBuffer:forwardSources:sourceGradients:destinationGradients:weightGradients:trainingStates:weights:));
+
+
+
+/*! @abstract NSSecureCoding compatability
+ *  @discussion See @ref MPSKernel#initWithCoder.
+ *  @param      aDecoder    The NSCoder subclass with your serialized MPSRNNMatrixTrainingLayer
+ *  @param      device      The MTLDevice on which to make the MPSRNNMatrixTrainingLayer
+ *  @return     A new MPSRNNMatrixTrainingLayer object, or nil if failure.
+ */
+-(nullable instancetype) initWithCoder:(NSCoder * __nonnull)aDecoder
+                                device:(nonnull id <MTLDevice>) device NS_DESIGNATED_INITIALIZER
+MPS_AVAILABLE_STARTING(macos(10.13), ios(11.0), tvos(11.0));
+
+
+/*!
+ *  @abstract   Make a copy of this kernel for a new device - @see MPSKernel
+ *  @param      zone        The NSZone in which to allocate the object
+ *  @param      device      The device for the new MPSKernel. If nil, then use
+ *                          self.device.
+ *  @result     a pointer to a copy of this MPSKernel. This will fail, returning
+ *              nil if the device is not supported. Devices must be
+ *              MTLFeatureSet_iOS_GPUFamily2_v1 or later.
+ */
+
+- (nonnull instancetype) copyWithZone:(nullable NSZone *)zone
+                               device:(nullable id <MTLDevice>) device;
+
+@end    /* MPSRNNMatrixTrainingLayer */
+
+
+
 #ifdef __cplusplus
 }
 #endif

```