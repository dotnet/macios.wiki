#MPSNeuralNetwork.framework

``` diff
diff -ruN /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSCNNBatchNormalization.h /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSCNNBatchNormalization.h
--- /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSCNNBatchNormalization.h	2018-05-19 02:31:19.000000000 -0400
+++ /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSCNNBatchNormalization.h	2018-06-14 08:49:38.000000000 -0400
@@ -251,12 +251,6 @@
      *                  Defalt value if method unavailable: FLT_MIN   */
     -(float) epsilon;
     
-    /*! @abstract   A descriptor describing the neuron activation to be set on the kernel.  If nil
-     *              or with type MPSCNNNeuronTypeNone no neuron function will be applied.
-     */
-    -(MPSNNNeuronDescriptor* __nonnull) fusedNeuronDescriptor
-    MPS_AVAILABLE_STARTING(macos(10.14), ios(12.0), tvos(12.0));
-    
     /*! @abstract       NSSecureCoding compatibility.
      */
     - (void)encodeWithCoder:(NSCoder * __nonnull)aCoder;
@@ -269,6 +263,24 @@
      */
     @property (class, readonly) BOOL supportsSecureCoding;
     
+    /*!
+     *  @abstract   Optional copy method to create a copy of the data source.
+     *
+     *  @param      zone    The NSZone on which to allocate.
+     */
+    - (nonnull instancetype) copyWithZone: (nullable NSZone*) zone MPS_AVAILABLE_STARTING(macos(10.14), ios(12.0), tvos(12.0));
+    
+    /*!
+     *  @abstract   Optional copy method to create a copy of the data source for use with a new device.
+     *
+     *  @param      zone    The NSZone on which to allocate.
+     *  @param      device  The device where the kernel which uses this data source will be used.
+     *
+     *  @result     A pointer to a copy of this data source.
+     */
+    - (nonnull instancetype) copyWithZone:(nullable NSZone *)zone
+                                   device:(nullable id <MTLDevice>) device MPS_AVAILABLE_STARTING(macos(10.14), ios(12.0), tvos(12.0));
+    
 @end    // MPSCNNBatchNormalizationDataSource
     
 /*!
@@ -311,7 +323,23 @@
  *  @return     A valid MPSCNNBatchNormalization object or nil, if failure.
  */
 -(nonnull instancetype) initWithDevice: (nonnull id <MTLDevice>) device
-                            dataSource: (nonnull id <MPSCNNBatchNormalizationDataSource>) dataSource NS_DESIGNATED_INITIALIZER;
+                            dataSource: (nonnull id <MPSCNNBatchNormalizationDataSource>) dataSource;
+
+/*!
+ *  @abstract   Initializes a batch normalization kernel using a data source and a neuron descriptor.
+ *  @param      device                          The MTLDevice on which this filter will be used
+ *  @param      dataSource                      A pointer to a object that conforms to the MPSCNNBatchNormalizationDataSource
+ *                                              protocol.  The data source provides filter weights and bias terms and, optionally,
+ *                                              image statistics which may be used to perform the normalization.
+ *  @param      fusedNeuronDescriptor           A MPSNNNeuronDescriptor object which specifies a neuron activation function to
+ *                                              be applied to the result of the batch normalization.
+ *
+ *  @return     A valid MPSCNNBatchNormalization object or nil, if failure.
+ */
+-(nonnull instancetype) initWithDevice: (nonnull id <MTLDevice>) device
+                            dataSource: (nonnull id <MPSCNNBatchNormalizationDataSource>) dataSource
+                 fusedNeuronDescriptor: (MPSNNNeuronDescriptor* __nullable) fusedNeuronDescriptor NS_DESIGNATED_INITIALIZER
+MPS_AVAILABLE_STARTING(macos(10.14), ios(12.0), tvos(12.0));
 
 /*!
  * Use initWithDevice:dataSource instead
@@ -368,12 +396,28 @@
 /*
  *  Unavailable.  Destination states not supported at encode time.
  */
+-(void) encodeToCommandBuffer: (nonnull id <MTLCommandBuffer>) commandBuffer
+                  sourceImage: (MPSImage * __nonnull) sourceImage
+             destinationState: (MPSState * __nonnull) destinationState
+             destinationImage: (MPSImage * __nonnull) destinationImage NS_UNAVAILABLE;
+
+/*
+ *  Unavailable.  Destination states not supported at encode time.
+ */
 -(MPSImage * __nonnull) encodeToCommandBuffer: (nonnull id <MTLCommandBuffer>) commandBuffer
                                   sourceImage: (MPSImage *  __nonnull) sourceImage
                              destinationState: (__autoreleasing MPSState * __nullable * __nonnull) outState
                   destinationStateIsTemporary: (BOOL) isTemporary NS_UNAVAILABLE;
 
 /*
+ *  Unavailable.  DestinationStates not supported at encode time.
+ */
+-(void) encodeBatchToCommandBuffer: (nonnull id <MTLCommandBuffer>) commandBuffer
+                      sourceImages: (MPSImageBatch * __nonnull) sourceImages
+                 destinationStates: (MPSStateBatch * __nullable) destinationStates
+                 destinationImages: (MPSImageBatch * __nonnull) destinationImages NS_UNAVAILABLE;
+
+/*
  *  Unavailable.  Destination states not supported at encode time.
  */
 -(MPSImageBatch * __nonnull) encodeBatchToCommandBuffer: (nonnull id <MTLCommandBuffer>) commandBuffer
@@ -619,6 +663,34 @@
  */
 MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), tvos(11.3))
 @interface  MPSCNNBatchNormalizationStatisticsGradient : MPSCNNGradientKernel
+/*!
+ *  @abstract   Initializes a batch normalization statistics gradient kernel using a device and neuron descriptor.
+ *  @param      device                          The MTLDevice on which this filter will be used
+ *  @param      fusedNeuronDescriptor           A MPSNNNeuronDescriptor object which specifies a neuron activation function whose
+ *                                              gradient should be applied prior to computing the statistics of the input gradient.
+ *                                              This neuron descriptor should match that used in the corresponding forward batch
+ *                                              normalization kernel.
+ *
+ *  @return     A valid MPSCNNBatchNormalizationStatisticsGradient object or nil, if failure.
+ */
+-(nonnull instancetype) initWithDevice: (nonnull id <MTLDevice>) device
+                 fusedNeuronDescriptor: (MPSNNNeuronDescriptor* __nullable) fusedNeuronDescriptor NS_DESIGNATED_INITIALIZER
+MPS_AVAILABLE_STARTING(macos(10.14), ios(12.0), tvos(12.0));
+
+/*! @abstract NSSecureCoding compatability
+ *  @discussion While the standard NSSecureCoding/NSCoding method
+ *              -initWithCoder: should work, since the file can't
+ *              know which device your data is allocated on, we
+ *              have to guess and may guess incorrectly.  To avoid
+ *              that problem, use a subclass of NSCoder that
+ *              implements the <MPSDeviceProvider> protocol  to
+ *              tell MPS the MTLDevice to use.
+ *  @param      aDecoder    The NSCoder subclass with your serialized MPSKernel
+ *  @param      device      The MTLDevice on which to make the MPSKernel
+ *  @return     A new MPSCNNBatchNormalizationStatisticsGradient object, or nil if failure.
+ */
+-(nullable instancetype) initWithCoder:(NSCoder * __nonnull)aDecoder
+                                device:(nonnull id <MTLDevice>) device NS_DESIGNATED_INITIALIZER;
 
 /*! @abstract       Encode this operation to a command buffer.
  *  @param          commandBuffer               The command buffer.
@@ -642,7 +714,7 @@
            batchNormalizationState: (MPSCNNBatchNormalizationState* __nonnull) batchNormalizationState;
 
 /*
- *  Unavailable. Use encodeBatchToCommandBuffer:sourceImages:lossGradientForDestination:batchNormalizationState:
+ *  Unavailable. Use encodeBatchToCommandBuffer:sourceGradients:sourceImages:batchNormalizationState:
  */
 -(MPSImage*__nonnull) encodeToCommandBuffer: (__nonnull id <MTLCommandBuffer>) commandBuffer
                              sourceGradient: (MPSImage * __nonnull ) sourceGradient
@@ -650,7 +722,7 @@
                               gradientState: (MPSState * __nonnull ) gradientState NS_UNAVAILABLE;
 
 /*
- *  Unavailable.  Use encodeBatchToCommandBuffer:sourceImages:lossGradientForDestination:batchNormalizationState:
+ *  Unavailable.  Use encodeBatchToCommandBuffer:sourceGradients:sourceImages:batchNormalizationState:
  */
 -(void) encodeToCommandBuffer: (__nonnull id <MTLCommandBuffer>) commandBuffer
                sourceGradient: (MPSImage * __nonnull ) sourceGradient
@@ -659,12 +731,20 @@
           destinationGradient: (MPSImage * __nonnull ) destinationGradient NS_UNAVAILABLE;
 
 /*
- *  Unavailable.  Use encodeBatchToCommandBuffer:sourceImages:lossGradientForDestination:batchNormalizationState:
+ *  Unavailable.  Use encodeBatchToCommandBuffer:sourceGradients:sourceImages:batchNormalizationState:
  */
 -(MPSImageBatch*__nonnull) encodeBatchToCommandBuffer: (__nonnull id <MTLCommandBuffer>) commandBuffer
                                       sourceGradients: (MPSImageBatch * __nonnull ) sourceGradients
                                          sourceImages: (MPSImageBatch * __nonnull ) sourceImages
                                        gradientStates: (MPSStateBatch * __nonnull ) gradientStates NS_UNAVAILABLE;
+/*
+ *  Unavailable.  Use encodeBatchToCommandBuffer:sourceGradients:sourceImages:batchNormalizationState:
+ */
+-(void) encodeBatchToCommandBuffer: (__nonnull id <MTLCommandBuffer>) commandBuffer
+                   sourceGradients: (MPSImageBatch * __nonnull ) sourceGradients
+                      sourceImages: (MPSImageBatch * __nonnull ) sourceImages
+                    gradientStates: (MPSStateBatch * __nonnull ) gradientStates
+              destinationGradients: (MPSImageBatch * __nonnull ) destinationGradients NS_UNAVAILABLE;
 
 @end    // MPSCNNBatchNormalizationStatisticsGradient
 #ifdef __cplusplus
diff -ruN /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSCNNConvolution.h /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSCNNConvolution.h
--- /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSCNNConvolution.h	2018-05-31 04:41:13.000000000 -0400
+++ /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSCNNConvolution.h	2018-06-14 08:50:14.000000000 -0400
@@ -624,7 +624,7 @@
      *  @discussion Overridden by a MPSCNNConvolutionNode.label if it is non-nil.
      */
     -(NSString*__nullable) label;
-   
+    
     /* MPSDataTypeUInt8 weight containers must implement one of the following optional methods.
        If quantizationMode method returns linear, rangesForUInt8Kernel must be implemented.
        If quantizationMode method returns lookupTable, lookupTableForUInt8Kernel should be returned.
@@ -687,6 +687,21 @@
                          sourceState: (MPSCNNConvolutionWeightsAndBiasesState* __nonnull) sourceState
                                          MPS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), tvos(11.3));
 
+    /*! @abstract  When copyWithZone:device on convolution is called, data source copyWithZone:device
+     *             will be called if data source object responds to this selector. If not, copyWithZone:
+     *             will be called if data source responds to it. Otherwise, it is simply retained.
+     *             This is to allow application to make a separate copy of data source in convolution
+     *             when convolution itself is coplied, for example when copying training graph for running
+     *             on second GPU so that weights update on two different GPUs dont end up stomping same
+     *             data source.
+     */
+    -(nonnull instancetype) copyWithZone: (nullable NSZone*) zone
+                            MPS_AVAILABLE_STARTING(macos(10.14), ios(12.0), tvos(12.0));
+
+    -(nonnull instancetype) copyWithZone: (nullable NSZone*) zone
+                                  device: (nullable id <MTLDevice>) device MPS_AVAILABLE_STARTING(macos(10.14), ios(12.0), tvos(12.0));
+
+
 @end
     
 #pragma mark -
@@ -736,19 +751,32 @@
 
 /*! @abstract   The type of neuron to append to the convolution
  *  @discussion Please see class description for a full list. Default is MPSCNNNeuronTypeNone. */
-@property   (readonly, nonatomic) MPSCNNNeuronType     neuronType;
+@property   (readonly, nonatomic) MPSCNNNeuronType     neuronType
+    MPS_AVAILABLE_STARTING_BUT_DEPRECATED( "Use fusedNeuronDesciptor instead.",
+                                        macos(10.13, 10.14), ios(10.0, 12.0), tvos(10.0, 12.0) );
 
 /*! @abstract   Parameter "a" for the neuron.  Default: 1.0f
  *  @discussion Please see class description for interpretation of a. */
-@property   (readonly, nonatomic) float                neuronParameterA;
+@property   (readonly, nonatomic) float                neuronParameterA
+    MPS_AVAILABLE_STARTING_BUT_DEPRECATED( "Use fusedNeuronDesciptor instead.",
+                                        macos(10.13, 10.14), ios(10.0, 12.0), tvos(10.0, 12.0) );
 
 /*! @abstract   Parameter "b" for the neuron.  Default: 1.0f
  *  @discussion Please see class description for interpretation of b. */
-@property   (readonly, nonatomic) float                neuronParameterB;
+@property   (readonly, nonatomic) float                neuronParameterB
+    MPS_AVAILABLE_STARTING_BUT_DEPRECATED( "Use fusedNeuronDesciptor instead.",
+                                        macos(10.13, 10.14), ios(10.0, 12.0), tvos(10.0, 12.0) );
 
 /*! @abstract   Parameter "c" for the neuron.  Default: 1.0f
  *  @discussion Please see class description for interpretation of c. */
-@property   (readonly, nonatomic) float                neuronParameterC;
+@property   (readonly, nonatomic) float                neuronParameterC
+    MPS_AVAILABLE_STARTING_BUT_DEPRECATED( "Use fusedNeuronDesciptor instead.",
+                                        macos(10.13, 10.14), ios(10.0, 12.0), tvos(10.0, 12.0) );
+
+/*! @abstract   Fused neuron descritor passed in convolution descriptor for fusion with convolution.
+ *  @discussion Please see class description for interpretation of c. */
+@property (readonly, nonatomic) MPSNNNeuronDescriptor* __nullable fusedNeuronDescriptor
+                                MPS_CLASS_AVAILABLE_STARTING( macos(10.14), ios(12.0), tvos(12.0));
 
 /*! @abstract   Channel multiplier.
  *  @discussion For convolution created with MPSCNNDepthWiseConvolutionDescriptor, it is the number of
diff -ruN /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSCNNInstanceNormalization.h /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSCNNInstanceNormalization.h
--- /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSCNNInstanceNormalization.h	2018-05-31 04:40:37.000000000 -0400
+++ /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSCNNInstanceNormalization.h	2018-06-14 08:50:14.000000000 -0400
@@ -159,6 +159,24 @@
     - (nullable instancetype)initWithCoder:(NSCoder * __nonnull)aDecoder; // NS_DESIGNATED_INITIALIZER
     
     @property (class, readonly) BOOL supportsSecureCoding;
+    
+    /*!
+     *  @abstract   Optional copy method to create a copy of the data source.
+     *
+     *  @param      zone    The NSZone on which to allocate.
+     */
+    - (nonnull instancetype) copyWithZone: (nullable NSZone*) zone MPS_AVAILABLE_STARTING(macos(10.14), ios(12.0), tvos(12.0));
+    
+    /*!
+     *  @abstract   Optional copy method to create a copy of the data source for use with a new device.
+     *
+     *  @param      zone    The NSZone on which to allocate.
+     *  @param      device  The device where the kernel which uses this data source will be used.
+     *
+     *  @result     A pointer to a copy of this data source.
+     */
+    - (nonnull instancetype) copyWithZone:(nullable NSZone *)zone
+                                   device:(nullable id <MTLDevice>) device MPS_AVAILABLE_STARTING(macos(10.14), ios(12.0), tvos(12.0));
 @end    // MPSCNNInstanceNormalizationDataSource
     
 /*!
diff -ruN /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSNNOptimizers.h /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSNNOptimizers.h
--- /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSNNOptimizers.h	2018-05-31 00:11:03.000000000 -0400
+++ /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSNNOptimizers.h	2018-06-10 22:22:54.000000000 -0400
@@ -12,6 +12,9 @@
 
 #import <MPSCore/MPSKernel.h>
 #import <MPSMatrix/MPSMatrixTypes.h>
+#import <MPSNeuralNetwork/MPSCNNConvolution.h>
+#import <MPSNeuralNetwork/MPSCNNBatchNormalization.h>
+#import <MPSNeuralNetwork/MPSCNNInstanceNormalization.h>
 
 #ifdef __cplusplus
 extern "C" {
@@ -327,7 +330,7 @@
                    optimizerDescriptor: (nonnull MPSNNOptimizerDescriptor *) optimizerDescriptor;
 
 /*!
- *  @abstract   Encode an MPSNNOptimizerMomentum object to a command buffer to perform out of place update
+ *  @abstract   Encode an MPSNNOptimizerStochasticGradientDescent object to a command buffer to perform out of place update
  *
  *  @param      commandBuffer              A valid MTLCommandBuffer to receive the encoded kernel.
  *  @param      inputGradientVector        A valid MPSVector object which specifies the input vector of gradients for this update.
@@ -363,7 +366,90 @@
             inputValuesVector: (nonnull MPSVector *) inputValuesVector
           inputMomentumVector: (nullable MPSVector *) inputMomentumVector
            resultValuesVector: (nonnull MPSVector *) resultValuesVector
-MPS_SWIFT_NAME(encode(commandBuffer:inputGradientVector:inputValuesVector:inputSumOfSquaresVector:resultValuesVector:));
+MPS_SWIFT_NAME(encode(commandBuffer:inputGradientVector:inputValuesVector:inputMomentumVector:resultValuesVector:));
+
+/*!
+ *  @abstract   Encode an MPSNNOptimizerStochasticGradientDescent object to a command buffer to perform out of place update
+ *
+ *  @param      commandBuffer              A valid MTLCommandBuffer to receive the encoded kernel.
+ *  @param      convolutionGradientState   A valid MPSCNNConvolutionGradientState object which specifies the input state with gradients for this update.
+ *  @param      convolutionSourceState     A valid MPSCNNConvolutionWeightsAndBiasesState object which specifies the input state with values to be updated.
+ *  @param      inputMomentumVectors       An array MPSVector object which specifies the gradient momentum vectors which will
+ *                                         be updated and overwritten. The index 0 corresponds to weights, index 1 corresponds to biases, array can be of
+ *                                         size 1 in which case biases won't be updated
+ *  @param      resultState                A valid MPSCNNConvolutionWeightsAndBiasesState object which specifies the resultValues state which will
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
+-(void) encodeToCommandBuffer: (__nonnull id<MTLCommandBuffer>) commandBuffer
+     convolutionGradientState: (MPSCNNConvolutionGradientState* __nonnull) convolutionGradientState
+       convolutionSourceState: (MPSCNNConvolutionWeightsAndBiasesState* __nonnull) convolutionSourceState
+         inputMomentumVectors: (nullable NSArray<MPSVector *>*) inputMomentumVectors
+                  resultState: (nonnull MPSCNNConvolutionWeightsAndBiasesState *) resultState
+MPS_SWIFT_NAME(encode(commandBuffer:convolutionGradientState:convolutionSourceState:inputMomentumVectors:resultState:));
+
+/*!
+ *  @abstract   Encode an MPSNNOptimizerStochasticGradientDescent object to a command buffer to perform out of place update
+ *
+ *  @param      commandBuffer                              A valid MTLCommandBuffer to receive the encoded kernel.
+ *  @param      batchNormalizationGradientState            A valid MPSCNNBatchNormalizationState object which specifies the input state with gradients for this update.
+ *  @param      batchNormalizationSourceState              A valid MPSCNNBatchNormalizationState object which specifies the input state with original gamma/beta for this update.
+ *  @param      inputMomentumVectors                       An array MPSVector object which specifies the gradient momentum vectors which will
+ *                                                         be updated and overwritten. The index 0 corresponds to gamma, index 1 corresponds to beta, array can be of
+ *                                                         size 1 in which case beta won't be updated
+ *  @param      resultState                                A valid MPSCNNNormalizationGammaAndBetaState object which specifies the resultValues state which will
+ *                                                         be updated and overwritten.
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
+-(void)            encodeToCommandBuffer: (__nonnull id<MTLCommandBuffer>) commandBuffer
+         batchNormalizationGradientState: (MPSCNNBatchNormalizationState* __nonnull) batchNormalizationGradientState
+           batchNormalizationSourceState: (MPSCNNBatchNormalizationState* __nonnull) batchNormalizationSourceState
+                    inputMomentumVectors: (nullable NSArray<MPSVector *>*) inputMomentumVectors
+                             resultState: (nonnull MPSCNNNormalizationGammaAndBetaState *) resultState
+MPS_SWIFT_NAME(encode(commandBuffer:batchNormalizationGradientState:batchNormalizationSourceState:inputMomentumVectors:resultState:));
+
+
+
 
 @end  /* MPSNNOptimizerStochasticGradientDescent */
 
@@ -470,6 +556,71 @@
            resultValuesVector: (nonnull MPSVector *) resultValuesVector
 MPS_SWIFT_NAME(encode(commandBuffer:inputGradientVector:inputValuesVector:inputSumOfSquaresVector:resultValuesVector:));
 
+
+/*!
+ *  @abstract   Encode an MPSNNOptimizerRMSProp object to a command buffer to perform out of place update
+ *
+ *  @param      commandBuffer              A valid MTLCommandBuffer to receive the encoded kernel.
+ *  @param      convolutionGradientState   A valid MPSCNNConvolutionGradientState object which specifies the input state with gradients for this update.
+ *  @param      convolutionSourceState     A valid MPSCNNConvolutionWeightsAndBiasesState object which specifies the input state with values to be updated.
+ *  @param      inputSumOfSquaresVectors   An array MPSVector object which specifies the gradient sumOfSquares vectors which will
+ *                                         be updated and overwritten. The index 0 corresponds to weights, index 1 corresponds to biases, array can be of
+ *                                         size 1 in which case biases won't be updated
+ *  @param      resultState                A valid MPSCNNConvolutionWeightsAndBiasesState object which specifies the resultValues state which will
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
+-(void) encodeToCommandBuffer: (__nonnull id<MTLCommandBuffer>) commandBuffer
+     convolutionGradientState: (MPSCNNConvolutionGradientState* __nonnull) convolutionGradientState
+       convolutionSourceState: (MPSCNNConvolutionWeightsAndBiasesState* __nonnull) convolutionSourceState
+     inputSumOfSquaresVectors: (nullable NSArray<MPSVector *>*) inputSumOfSquaresVectors
+                  resultState: (nonnull MPSCNNConvolutionWeightsAndBiasesState *) resultState
+MPS_SWIFT_NAME(encode(commandBuffer:convolutionGradientState:convolutionSourceState:inputSumOfSquaresVectors:resultState:));
+
+/*!
+ *  @abstract   Encode an MPSNNOptimizerRMSProp object to a command buffer to perform out of place update
+ *
+ *  @param      commandBuffer                              A valid MTLCommandBuffer to receive the encoded kernel.
+ *  @param      batchNormalizationGradientState            A valid MPSCNNBatchNormalizationState object which specifies the input state with gradients for this update.
+ *  @param      batchNormalizationSourceState              A valid MPSCNNBatchNormalizationState object which specifies the input state with original gamma/beta for this update.
+ *  @param      inputSumOfSquaresVectors                   An array MPSVector object which specifies the gradient sumOfSquares vectors which will
+ *                                                         be updated and overwritten. The index 0 corresponds to gamma, index 1 corresponds to beta, array can be of
+ *                                                         size 1 in which case beta won't be updated
+ *  @param      resultState                                A valid MPSCNNNormalizationGammaAndBetaState object which specifies the resultValues state which will
+ *                                                         be updated and overwritten.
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
+-(void)            encodeToCommandBuffer: (__nonnull id<MTLCommandBuffer>) commandBuffer
+         batchNormalizationGradientState: (MPSCNNBatchNormalizationState* __nonnull) batchNormalizationGradientState
+           batchNormalizationSourceState: (MPSCNNBatchNormalizationState* __nonnull) batchNormalizationSourceState
+                inputSumOfSquaresVectors: (nullable NSArray<MPSVector *>*) inputSumOfSquaresVectors
+                             resultState: (nonnull MPSCNNNormalizationGammaAndBetaState *) resultState
+MPS_SWIFT_NAME(encode(commandBuffer:batchNormalizationGradientState:batchNormalizationSourceState:inputSumOfSquaresVectors:resultState:));
+
 @end  /* MPSNNOptimizerRMSProp */
 
 
@@ -533,7 +684,7 @@
  *  @abstract   Current timeStep for the update, number of times update has occurred
  *
  */
-@property (readonly, nonatomic) NSUInteger timeStep;
+@property (readwrite, nonatomic) NSUInteger timeStep;
 
 /*
  * Use one of the other init methods.
@@ -605,6 +756,78 @@
            resultValuesVector: (nonnull MPSVector *) resultValuesVector
 MPS_SWIFT_NAME(encode(commandBuffer:inputGradientVector:inputValuesVector:inputMomentumVector:inputVelocityVector:resultValuesVector:));
 
+/*!
+ *  @abstract   Encode an MPSNNOptimizerAdam object to a command buffer to perform out of place update
+ *
+ *  @param      commandBuffer              A valid MTLCommandBuffer to receive the encoded kernel.
+ *  @param      convolutionGradientState   A valid MPSCNNConvolutionGradientState object which specifies the input state with gradients for this update.
+ *  @param      convolutionSourceState     A valid MPSCNNConvolutionWeightsAndBiasesState object which specifies the input state with values to be updated.
+ *  @param      inputMomentumVectors       An array MPSVector object which specifies the gradient momentum vectors which will
+ *                                         be updated and overwritten. The index 0 corresponds to weights, index 1 corresponds to biases, array can be of
+ *                                         size 1 in which case biases won't be updated
+ *  @param      inputVelocityVectors       An array MPSVector object which specifies the gradient velocity vectors which will
+ *                                         be updated and overwritten. The index 0 corresponds to weights, index 1 corresponds to biases, array can be of
+ *                                         size 1 in which case biases won't be updated
+ *  @param      resultState                A valid MPSCNNConvolutionWeightsAndBiasesState object which specifies the resultValues state which will
+ *                                         be updated and overwritten.
+ *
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
+-(void) encodeToCommandBuffer: (__nonnull id<MTLCommandBuffer>) commandBuffer
+     convolutionGradientState: (MPSCNNConvolutionGradientState* __nonnull) convolutionGradientState
+       convolutionSourceState: (MPSCNNConvolutionWeightsAndBiasesState* __nonnull) convolutionSourceState
+         inputMomentumVectors: (nullable NSArray<MPSVector *>*) inputMomentumVectors
+         inputVelocityVectors: (nullable NSArray<MPSVector *>*) inputVelocityVectors
+                  resultState: (nonnull MPSCNNConvolutionWeightsAndBiasesState *) resultState
+MPS_SWIFT_NAME(encode(commandBuffer:convolutionGradientState:convolutionSourceState:inputMomentumVectors:inputVelocityVectors:resultState:));
+
+
+
+
+/*!
+ *  @abstract   Encode an MPSNNOptimizerAdam object to a command buffer to perform out of place update
+ *
+ *  @param      commandBuffer                              A valid MTLCommandBuffer to receive the encoded kernel.
+ *  @param      batchNormalizationGradientState            A valid MPSCNNBatchNormalizationState object which specifies the input state with gradients for this update.
+ *  @param      batchNormalizationSourceState              A valid MPSCNNBatchNormalizationState object which specifies the input state with original gamma/beta for this update.
+ *  @param      inputMomentumVectors                       An array MPSVector object which specifies the gradient momentum vectors which will
+ *                                                         be updated and overwritten. The index 0 corresponds to gamma, index 1 corresponds to beta, array can be of
+ *                                                         size 1 in which case beta won't be updated
+ *  @param      inputVelocityVectors                       An array MPSVector object which specifies the gradient velocity vectors which will
+ *                                                         be updated and overwritten. The index 0 corresponds to gamma, index 1 corresponds to beta, array can be of
+ *                                                         size 1 in which case beta won't be updated
+ *  @param      resultState                                A valid MPSCNNNormalizationGammaAndBetaState object which specifies the resultValues state which will
+ *                                                         be updated and overwritten.
+ *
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
+-(void)             encodeToCommandBuffer: (__nonnull id<MTLCommandBuffer>) commandBuffer
+          batchNormalizationGradientState: (MPSCNNBatchNormalizationState* __nonnull) batchNormalizationGradientState
+            batchNormalizationSourceState: (MPSCNNBatchNormalizationState* __nonnull) batchNormalizationSourceState
+                     inputMomentumVectors: (nullable NSArray<MPSVector *>*) inputMomentumVectors
+                     inputVelocityVectors: (nullable NSArray<MPSVector *>*) inputVelocityVectors
+                              resultState: (nonnull MPSCNNNormalizationGammaAndBetaState *) resultState
+MPS_SWIFT_NAME(encode(commandBuffer:batchNormalizationGradientState:batchNormalizationSourceState:inputMomentumVectors:inputVelocityVectors:resultState:));
 
 @end  /* MPSNNOptimizerAdam */
 
diff -ruN /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSNNResize.h /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSNNResize.h
--- /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSNNResize.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSNNResize.h	2018-06-10 22:22:54.000000000 -0400
@@ -0,0 +1,158 @@
+//
+//  MPSResize.h
+//  MPS
+//
+//  Copyright © 2018 Apple. All rights reserved.
+//
+
+#ifndef MPSNNResize_h
+#define MPSNNResize_h
+
+#import <MPSNeuralNetwork/MPSCNNKernel.h>
+
+#ifdef __cplusplus
+extern "C" {
+#endif
+    
+#pragma mark -
+#pragma mark MPSNNResizeBilinear
+
+/*!
+ *  @class      MPSNNResizeBilinear
+ *  @dependency This depends on Metal.framework
+ *  @discussion The MPSNNResizeBilinear filter resizes the source image  using bilinear interpolation to
+ *              a destination whose dimensions are given by resizeWidth and resizeHeight
+ *
+ *              The number of output feature channels remains the same as the number of input feature
+ *              channels.
+ */
+MPS_CLASS_AVAILABLE_STARTING(macos(10.14), ios(12.0), tvos(12.0))
+@interface MPSNNResizeBilinear : MPSCNNKernel
+
+/*! @property   resizeWidth
+ *  @abstract   The resize width.
+ */
+@property(readonly, nonatomic) NSUInteger   resizeWidth;
+
+/*! @property   resizeHeight
+ *  @abstract   The resize height.
+ */
+@property(readonly, nonatomic) NSUInteger   resizeHeight;
+
+/*! @property   alignCorners
+ *  @abstract   If YES, the centers of the 4 corner pixels of the input and output regions are aligned,
+ *              preserving the values at the corner pixels.
+ *              The default is NO.
+ */
+@property(readonly, nonatomic) BOOL      alignCorners;
+
+/*
+ * You must use initWithDevice:resizeWidth:resizeHeight instead.
+ * You must use one of the sub-classes of MPSCNNUpsampling.
+ */
+-(nonnull instancetype) initWithDevice: (nonnull id <MTLDevice>) device NS_UNAVAILABLE;
+
+/*!
+ *  @abstract  Initialize the resize bilinear filter.
+ *  @param     device                   The device the filter will run on.
+ *  @param     resizeWidth              The destination resize width in pixels
+ *  @param     resizeHeight             The destination resize height in pixels
+ *  @param     alignCorners             Specifier whether the centers of the 4 corner pixels of the input and output regions are aligned,
+ *                                      preserving the values at the corner pixels.
+ *  @return    A valid MPSNNResizeBilinear object or nil, if failure.
+ */
+
+-(nonnull instancetype) initWithDevice: (nonnull id <MTLDevice>) device
+                           resizeWidth: (NSUInteger) resizeWidth
+                          resizeHeight: (NSUInteger) resizeHeight
+                          alignCorners: (BOOL) alignCorners NS_DESIGNATED_INITIALIZER;
+
+/*! @abstract NSSecureCoding compatability
+ *  @discussion See @ref MPSKernel#initWithCoder.
+ *  @param      aDecoder    The NSCoder subclass with your serialized MPSNNResizeBilinear
+ *  @param      device      The MTLDevice on which to make the MPSNNResizeBilinear
+ *  @return     A new MPSNNResizeBilinear object, or nil if failure.
+ */
+-(nullable instancetype) initWithCoder:(NSCoder * __nonnull)aDecoder
+                                device:(nonnull id <MTLDevice>) device NS_DESIGNATED_INITIALIZER;
+
+
+@end /* MPSNNResizeBilinear */
+    
+
+/*!
+ *  @class      MPSNNCropAndResizeBilinear
+ *  @dependency This depends on Metal.framework
+ *  @discussion The MPSNNCropAndResizeBilinear filter resizes the source image  using bilinear interpolation to
+ *              a destination whose dimensions are given by resizeWidth and resizeHeight
+ *
+ *              The number of output feature channels remains the same as the number of input feature
+ *              channels.
+ */
+MPS_CLASS_AVAILABLE_STARTING(macos(10.14), ios(12.0), tvos(12.0))
+@interface MPSNNCropAndResizeBilinear : MPSCNNKernel
+
+/*! @property   resizeWidth
+ *  @abstract   The resize width.
+ */
+@property(readonly, nonatomic) NSUInteger   resizeWidth;
+
+/*! @property   resizeHeight
+ *  @abstract   The resize height.
+ */
+@property(readonly, nonatomic) NSUInteger   resizeHeight;
+
+/*! @property   numberOfRegions
+ *  @abstract   the number of bounding box i.e. regions to resize.
+ */
+@property(readonly, nonatomic) NSUInteger   numberOfRegions;
+
+/*! @property   regions
+ *  @abstract   This is a pointer to "numberOfRegions" boxes which specify the locations in the
+ *              source image to use for each box/region to perform the resize operation.
+ *              The coordinates specified are normalized values.  A normalized region outside the
+ *              [0, 1] range is allowed, in which case we use extrapolation_value to extrapolate
+ *              the input image values.
+ */
+@property (readonly, nonatomic, nonnull) const MPSRegion *regions;
+
+/*
+ * You must use initWithDevice:resizeWidth:resizeHeight instead.
+ * You must use one of the sub-classes of MPSCNNUpsampling.
+ */
+-(nonnull instancetype) initWithDevice: (nonnull id <MTLDevice>) device NS_UNAVAILABLE;
+
+/*!
+ *  @abstract  Initialize the crop and resize bilinear filter.
+ *  @param     device                   The device the filter will run on.
+ *  @param     resizeWidth              The destination resize width in pixels
+ *  @param     resizeHeight             The destination resize height in pixels
+ *  @param     numberOfRegions          Specifies the number of bounding box i.e. regions to resize
+ *  @param     regions                  This is a pointer to "numberOfRegions" boxes which specify the locations in the
+ *                                      source image to use for each box/region to perform the resize operation.
+ *  @return    A valid MPSNNCropAndResizeBilinear object or nil, if failure.
+ */
+-(nonnull instancetype) initWithDevice: (nonnull id <MTLDevice>) device
+                           resizeWidth: (NSUInteger) resizeWidth
+                          resizeHeight: (NSUInteger) resizeHeight
+                       numberOfRegions: (NSUInteger) numberOfRegions
+                               regions: (const MPSRegion * __nonnull) regions NS_DESIGNATED_INITIALIZER;
+
+/*! @abstract NSSecureCoding compatability
+ *  @discussion See @ref MPSKernel#initWithCoder.
+ *  @param      aDecoder    The NSCoder subclass with your serialized MPSNNCropAndResizeBilinear
+ *  @param      device      The MTLDevice on which to make the MPSNNCropAndResizeBilinear
+ *  @return     A new MPSNNResizeBilinear object, or nil if failure.
+ */
+-(nullable instancetype) initWithCoder:(NSCoder * __nonnull)aDecoder
+                                device:(nonnull id <MTLDevice>) device NS_DESIGNATED_INITIALIZER;
+
+
+@end /* MPSNNCropAndResizeBilinear */
+
+#ifdef __cplusplus
+}
+#endif
+
+#endif /* MPSNNResize_h */
+
diff -ruN /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSNeuralNetwork.h /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSNeuralNetwork.h
--- /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSNeuralNetwork.h	2018-05-31 00:11:03.000000000 -0400
+++ /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSNeuralNetwork.h	2018-06-14 00:57:17.000000000 -0400
@@ -22,6 +22,7 @@
 #import <MPSNeuralNetwork/MPSNNOptimizers.h>
 #import <MPSNeuralNetwork/MPSNNReduce.h>
 #import <MPSNeuralNetwork/MPSNNReshape.h>
+#import <MPSNeuralNetwork/MPSNNResize.h>
 #import <MPSNeuralNetwork/MPSNNSlice.h>
 
 #import <MPSNeuralNetwork/MPSNNGraph.h>
diff -ruN /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSNeuralNetworkTypes.h /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSNeuralNetworkTypes.h
--- /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSNeuralNetworkTypes.h	2018-05-31 00:11:03.000000000 -0400
+++ /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSNeuralNetworkTypes.h	2018-06-14 00:57:17.000000000 -0400
@@ -111,10 +111,10 @@
 #endif
 {
     /*! Set accumulator type to half precision float. */
-    MPSNNConvolutionAccumulatorPrecisionOptionHalf        MPS_ENUM_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), tvos(11.3)) MPS_SWIFT_NAME(none) = 0U,
+    MPSNNConvolutionAccumulatorPrecisionOptionHalf        MPS_ENUM_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), tvos(11.3)) MPS_SWIFT_NAME(half) = 0U,
         
     /*! Set accumulator type to single precision float. */
-    MPSNNConvolutionAccumulatorPrecisionOptionFloat        MPS_ENUM_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), tvos(11.3))  = 1U << 0,
+    MPSNNConvolutionAccumulatorPrecisionOptionFloat        MPS_ENUM_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), tvos(11.3)) MPS_SWIFT_NAME(float)  = 1U << 0,
         
 };
 

```