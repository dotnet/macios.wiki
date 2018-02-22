#MPSNeuralNetwork.framework
https://github.com/xamarin/xamarin-macios/issues/3553

``` diff
diff -ruN /Applications/Xcode93-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSCNNBatchNormalization.h /Applications/Xcode93-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSCNNBatchNormalization.h
--- /Applications/Xcode93-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSCNNBatchNormalization.h	2018-01-29 05:15:48.000000000 -0500
+++ /Applications/Xcode93-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSCNNBatchNormalization.h	2018-02-10 21:49:20.000000000 -0500
@@ -10,6 +10,7 @@
 #define MPSCNNBatchNormalization_h
 
 #include <MPSNeuralNetwork/MPSCNNKernel.h>
+#include <MPSNeuralNetwork/MPSCNNNormalizationWeights.h>
 #include <MPSCore/MPSState.h>
 
 #ifdef __cplusplus
@@ -18,6 +19,7 @@
     
 @class MPSNNFilterNode;
 @class MPSState;
+@class MPSCNNBatchNormalization;
     
 /*!
  *  @class      MPSCNNBatchNormalizationState
@@ -30,6 +32,15 @@
  */
 MPS_CLASS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), tvos(11.3))
 @interface MPSCNNBatchNormalizationState : MPSState
+
+@property (readonly, nonnull, retain, nonatomic) MPSCNNBatchNormalization * batchNormalization;
+
+/*!
+ *  @property   The state object containing the weights used to compute the forward filter
+ *              results.
+ */
+@property (readonly, nonatomic, nullable, retain) MPSCNNNormalizationGammaAndBetaState* gammaAndBetaState;
+
 /*!
  *  Unavailable.  Use MPSCNNBatchNormalizationStatistics methods to initialize the state object.
  */
@@ -63,16 +74,6 @@
 -(nullable id<MTLBuffer>) variance;
 
 /*!
- *  @abstract   Return an MTLBuffer object with the state's current gamma values.
- */
--(nullable id<MTLBuffer>) gamma;
-
-/*!
- *  @abstract   Return an MTLBuffer object with the state's current beta values.
- */
--(nullable id<MTLBuffer>) beta;
-
-/*!
  *  @abstract   Return an MTLBuffer object containing the values of the gradient of the loss function
  *              with respect to the scale factors.  If a MPSCNNBatchNormalizationGradient kernel
  *              has not successfully generated these values nil will be returned.
@@ -140,21 +141,36 @@
      *              no longer needs the data from this object.
      */
     -(void) purge;
+    
+    /*! @abstract   A label that is transferred to the batch normalization filter at init time
+     *  @discussion Overridden by a MPSCNNBatchNormalizationNode.label if it is non-nil.
+     */
+    -(NSString* __nullable) label;
    
 @optional
     /*! @abstract       Compute new gamma and beta values using current values and gradients contained within a
-     *                  MPSCNNBatchNormalizationState.
+     *                  MPSCNNBatchNormalizationState.  Perform the update using a GPU.
+     *
+     *  @param          commandBuffer               The command buffer on which to encode the update.
+     *
+     *  @param          batchNormalizationState     The MPSCNNBatchNormalizationState object containing the current gamma and
+     *                                              beta values and the gradient values.
      *
-     *  @param          commandBuffer               If non-NULL the command buffer on which to encode the update.  If NULL
-     *                                              the update will be performed on the host.
+     *  @return         A MPSCNNNormalizationGammaAndBetaState object containing updated gamma and beta values.  If NULL no
+     *                  update was performed.
+     */
+    -(MPSCNNNormalizationGammaAndBetaState * __nullable) updateGammaAndBetaWithCommandBuffer: (nonnull id<MTLCommandBuffer>) commandBuffer
+                                                              batchNormalizationState: (MPSCNNBatchNormalizationState* __nonnull) batchNormalizationState;
+    
+    /*! @abstract       Compute new gamma and beta values using current values and gradients contained within a
+     *                  MPSCNNBatchNormalizationState.  Perform the update using the CPU.
      *
      *  @param          batchNormalizationState     The MPSCNNBatchNormalizationState object containing the current gamma and
      *                                              beta values and the gradient values.
      *
-     *  @return         A MPSCNNBatchNormalizationState object containing updated gamma and beta values.
+     *  @return         A boolean value indicating if the update was performed.
      */
-    -(MPSCNNBatchNormalizationState * __nonnull) updateGammaAndBetaWithCommandBuffer: (nullable id<MTLCommandBuffer>) commandBuffer
-                                                             batchNormalizationState: (MPSCNNBatchNormalizationState* __nonnull) batchNormalizationState;
+    -(BOOL) updateGammaAndBetaWithBatchNormalizationState: (MPSCNNBatchNormalizationState* __nonnull) batchNormalizationState;
     
     /*! @abstract       An optional tiny number to use to maintain numerical stability.
      *  @discussion     output_image = (input_image - mean[c]) * gamma[c] / sqrt(variance[c] + epsilon) + beta[c];
@@ -202,6 +218,9 @@
  */
 @property(readwrite, nonatomic) float       epsilon;
 
+/*! @abstract   The data source the batch normalization was initialized with */
+@property (readonly, nonatomic, retain, nonnull) id <MPSCNNBatchNormalizationDataSource> dataSource;
+
 /*!
  *  @abstract   Initializes a batch normalization kernel using a data source.
  *  @param      device                          The MTLDevice on which this filter will be used
@@ -315,20 +334,17 @@
  */
 -(void) reloadDataSource: (__nonnull id<MPSCNNBatchNormalizationDataSource>) dataSource;
 
-/*! @abstract   Property to control serialization of gamma and beta terms.  If YES
- *              gamma and beta terms will be serialized upon execution of encodeWithCoder.
- *              If NO then gamma and beta terms will not be serialized.
- *              Default value is YES.
- */
-@property   (readwrite, nonatomic) BOOL serializeGammaAndBeta;
-
-/*! @abstract   Property to control serialization of mean and variance terms.  If YES, and
- *              if these values have been provided by a data source, they will be serialized
- *              upon execution of encodeWithCoder.  If NO, or if the values have not been
- *              provided, they will not be serialized.
- *              Default value is YES.
+/*!
+ *  @abstract   Reload data using new gamma and beta terms contained within an
+ *              MPSCNNInstanceNormalizationGradientState object.
+ *
+ *  @param      commandBuffer               The command buffer on which to encode the reload.
+ *
+ *  @param      gammaAndBetaState           The state containing the updated weights which are to
+ *                                          be reloaded.
  */
-@property   (readwrite, nonatomic) BOOL serializeStatistics;
+-(void) reloadGammaAndBetaWithCommandBuffer: (__nonnull id<MTLCommandBuffer>) commandBuffer
+                          gammaAndBetaState: (MPSCNNNormalizationGammaAndBetaState* __nonnull) gammaAndBetaState;
 @end    // MPSCNNBatchNormalization
     
 /*!
@@ -343,24 +359,12 @@
 MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), tvos(11.3))
 @interface  MPSCNNBatchNormalizationStatistics : MPSCNNKernel
 
-/*! @property   numberOfFeatureChannels
- *  @abstract   The number of feature channels.
- */
-@property(readonly, nonatomic) NSUInteger       numberOfFeatureChannels;
-
 /*!
- *  @abstract   Initialize this filter on a device for a given number of feature channels.
+ * @abstract    Initialize this kernel on a device.
  *
- *  @param      numberOfFeatureChannels The number of feature channels within an image over
- *                                      which to compute normalization statistics.
- */
--(nonnull instancetype) initWithDevice: (nonnull id <MTLDevice>) device
-               numberOfFeatureChannels: (NSUInteger) numberOfFeatureChannels NS_DESIGNATED_INITIALIZER;
-
-/*!
- * Use initWithDevice:numberOfFeatureChannels instead
+ *  @param      device      The MTLDevice on which to initialize the kernel.
  */
--(nonnull instancetype) initWithDevice: (nonnull id <MTLDevice>) device NS_UNAVAILABLE;
+-(nonnull instancetype) initWithDevice: (nonnull id <MTLDevice>) device NS_DESIGNATED_INITIALIZER;
 
 /*! @abstract NSSecureCoding compatability
  *  @discussion While the standard NSSecureCoding/NSCoding method
@@ -412,19 +416,6 @@
 -(MPSImageBatch * __nonnull) encodeBatchToCommandBuffer: (nonnull id<MTLCommandBuffer>) commandBuffer
                                            sourceImages: (MPSImageBatch*  __nonnull) sourceImages NS_UNAVAILABLE;
 
-/*!
- *  @abstract   Create a MPSCNNBatchNormalizationState object to hold the results of this operation.
- *  @param      sourceImages    The source images which will be normalized.
- */
--(MPSCNNBatchNormalizationState * __nullable) resultStateForSourceImages: (MPSImageBatch *__nonnull) sourceImages;
-
-/*!
- *  @abstract   Create a temporary MPSCNNBatchNormalizationState object to hold the results of this operation.
- *  @param      sourceImages    The source images which will be normalized.
- */
--(MPSCNNBatchNormalizationState * __nullable) temporaryResultStateForCommandBuffer: (nonnull id <MTLCommandBuffer>) commandBuffer
-                                                                      sourceImages: (MPSImageBatch * __nonnull) sourceImages;
-
 @end    // MPSCNNBatchNormalizationStatistics
 
 /*!
@@ -442,14 +433,14 @@
  *
  */
 MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), tvos(11.3))
-@interface  MPSCNNBatchNormalizationGradient : MPSCNNBinaryKernel
+@interface  MPSCNNBatchNormalizationGradient : MPSCNNGradientKernel
 /*! @abstract       Encode this operation to a command buffer for a single image.
  *  @param          commandBuffer               The command buffer.
  *  @param          sourceGradient              An MPSImage containing the gradient of the loss function with
  *                                              respect to the results of batch normalization on the source image.
  *  @param          sourceImage                 An MPSImage containing the source image for batch normalization.
  *  @param          batchNormalizationState     A valid MPSCNNBatchNormalizationState object which
- *                                              has been previously updated using a MPSCNNBatchNormalizationGradientStatistics
+ *                                              has been previously updated using a MPSCNNBatchNormalizationStatisticsGradient
  *                                              kernel and the source images.
  *  @param          destinationGradient         An MPSImage which contains the gradient of the loss function with respect to the source image.
  */
@@ -467,7 +458,7 @@
  *  @param          sourceImages                An MPSImageBatch containing the source images for
  *                                              batch normalization.
  *  @param          batchNormalizationState     A valid MPSCNNBatchNormalizationState object which
- *                                              has been previously updated using a MPSCNNBatchNormalizationGradientStatistics
+ *                                              has been previously updated using a MPSCNNBatchNormalizationStatisticsGradient
  *                                              kernel and the source images.
  *  @param          destinationGradients        An MPSImageBatch whose images will contain the gradient
  *                                              of the loss function with respect to the source images.
@@ -527,14 +518,14 @@
     
     
 /*!
- *  @class      MPSCNNBatchNormalizationGradientStatistics
+ *  @class      MPSCNNBatchNormalizationStatisticsGradient
  *  @dependency This depends on Metal.framework
- *  @discussion MPSCNNBatchNormalizationGradientStatistics updates a MPSCNNBatchNormalizationState
+ *  @discussion MPSCNNBatchNormalizationStatisticsGradient updates a MPSCNNBatchNormalizationState
  *              with the gradient of the loss function with respect to the batch statistics and
  *              batch normalization weights used to perform a batch normalization.
  */
 MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), tvos(11.3))
-@interface  MPSCNNBatchNormalizationGradientStatistics : MPSCNNBinaryKernel
+@interface  MPSCNNBatchNormalizationStatisticsGradient : MPSCNNGradientKernel
 
 /*! @abstract       Encode this operation to a command buffer.
  *  @param          commandBuffer               The command buffer.
@@ -556,34 +547,33 @@
                    sourceGradients: (MPSImageBatch * __nonnull) sourceGradients
                       sourceImages: (MPSImageBatch * __nonnull) sourceImages
            batchNormalizationState: (MPSCNNBatchNormalizationState* __nonnull) batchNormalizationState;
+
 /*
- * Unavailable.  Use encodeBatchToCommandBuffer:sourceImages:lossGradientForDestination:batchNormalizationState:
- */
--(void) encodeToCommandBuffer: (nonnull id <MTLCommandBuffer>) commandBuffer
-                 primaryImage: (MPSImage * __nonnull) primaryImage
-               secondaryImage: (MPSImage * __nonnull) secondaryImage
-             destinationImage: (MPSImage * __nonnull) destinationImage NS_UNAVAILABLE;
-/*
- * Unavailable.  Use encodeBatchToCommandBuffer:sourceImages:lossGradientForDestination:batchNormalizationState:
+ *  Unavailable. Use encodeBatchToCommandBuffer:sourceImages:lossGradientForDestination:batchNormalizationState:
  */
--(void) encodeBatchToCommandBuffer: (nonnull id <MTLCommandBuffer>) commandBuffer
-                     primaryImages: (MPSImageBatch * __nonnull) primaryImages
-                   secondaryImages: (MPSImageBatch * __nonnull) secondaryImages
-                 destinationImages: (MPSImageBatch * __nonnull) destinationImages NS_UNAVAILABLE;
+-(MPSImage*__nonnull) encodeToCommandBuffer: (__nonnull id <MTLCommandBuffer>) commandBuffer
+                             sourceGradient: (MPSImage * __nonnull ) sourceGradient
+                                sourceImage: (MPSImage * __nonnull ) sourceImage
+                              gradientState: (MPSState * __nonnull ) gradientState NS_UNAVAILABLE;
+
 /*
- * Unavailable.  Use encodeBatchToCommandBuffer:sourceImages:lossGradientForDestination:batchNormalizationState:
+ *  Unavailable.  Use encodeBatchToCommandBuffer:sourceImages:lossGradientForDestination:batchNormalizationState:
  */
--(MPSImage * __nonnull) encodeToCommandBuffer: (nonnull id <MTLCommandBuffer>) commandBuffer
-                                 primaryImage: (MPSImage * __nonnull) primaryImage
-                               secondaryImage: (MPSImage * __nonnull) secondaryImage NS_UNAVAILABLE;
+-(void) encodeToCommandBuffer: (__nonnull id <MTLCommandBuffer>) commandBuffer
+               sourceGradient: (MPSImage * __nonnull ) sourceGradient
+                  sourceImage: (MPSImage * __nonnull ) sourceImage
+                gradientState: (MPSState * __nonnull ) gradientState
+          destinationGradient: (MPSImage * __nonnull ) destinationGradient NS_UNAVAILABLE;
+
 /*
- * Unavailable.  Use encodeBatchToCommandBuffer:sourceImages:lossGradientForDestination:batchNormalizationState:
+ *  Unavailable.  Use encodeBatchToCommandBuffer:sourceImages:lossGradientForDestination:batchNormalizationState:
  */
--(MPSImageBatch * __nonnull) encodeBatchToCommandBuffer: (nonnull id <MTLCommandBuffer>) commandBuffer
-                                          primaryImages: (MPSImageBatch * __nonnull) primaryImage
-                                        secondaryImages: (MPSImageBatch * __nonnull) secondaryImage NS_UNAVAILABLE;
+-(MPSImageBatch*__nonnull) encodeBatchToCommandBuffer: (__nonnull id <MTLCommandBuffer>) commandBuffer
+                                      sourceGradients: (MPSImageBatch * __nonnull ) sourceGradients
+                                         sourceImages: (MPSImageBatch * __nonnull ) sourceImages
+                                       gradientStates: (MPSStateBatch * __nonnull ) gradientStates NS_UNAVAILABLE;
 
-@end    // MPSCNNBatchNormalizationGradientStatistics
+@end    // MPSCNNBatchNormalizationStatisticsGradient
 #ifdef __cplusplus
 }
 #endif // __cplusplus
diff -ruN /Applications/Xcode93-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSCNNConvolution.h /Applications/Xcode93-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSCNNConvolution.h
--- /Applications/Xcode93-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSCNNConvolution.h	2018-01-27 02:18:20.000000000 -0500
+++ /Applications/Xcode93-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSCNNConvolution.h	2018-02-08 20:23:23.000000000 -0500
@@ -108,6 +108,22 @@
  */
 @property(readwrite, nonatomic) NSUInteger      dilationRateY;
 
+/*!
+ *  @property   fusedNeuronDescriptor
+ *  @discussion This mathod can be used to add a neuron activation funtion of given type with
+ *              associated scalar parameters A and B that are shared across all output channels.
+ *              Neuron activation fucntion is applied to output of convolution. This is a per-pixel
+ *              operation that is fused with convolution kernel itself for best performance.
+ *              Note that this method can only be used to fuse neuron of kind for which parameters
+ *              A and B are shared across all channels of convoution output. It is an error to call
+ *              this method for neuron activation functions like MPSCNNNeuronTypePReLU,
+ *              which require per-channel parameter values. For those kind of neuron activation functions,
+ *              use appropriate setter functions. Default is descriptor with neuronType MPSCNNNeuronTypeNone.
+ *
+ */
+@property(readwrite, nonatomic, retain) MPSNNNeuronDescriptor* __nonnull fusedNeuronDescriptor
+                                        MPS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), tvos(11.3));
+
 /*! @property   neuron
  *  @abstract   MPSCNNNeuron filter to be applied as part of convolution. This is applied after BatchNormalization in the end.
  *              Default is nil.
@@ -117,7 +133,7 @@
 @property(readwrite, nonatomic, retain) const MPSCNNNeuron * __nullable  neuron
         MPS_AVAILABLE_STARTING_BUT_DEPRECATED(  "A MPSCNNNeuron:MPSKernel is much too heavy an object to\n"
                                                 "represent what is a type code and two floats. It is deprecated.\n"
-                                                "Please use the MPSCNNConvolutionNeuronFusedDescriptor  instead.",
+                                                "Please set fusedNeuronDescriptor property instead.",
                                                 ios(10.0, 11.0), tvos(10.0, 11.0));
 
 /*! @abstract <NSSecureCoding> support */
@@ -242,25 +258,29 @@
 -(void) setNeuronType: (MPSCNNNeuronType) neuronType
            parameterA: (float) parameterA
            parameterB: (float) parameterB
-                    MPS_AVAILABLE_STARTING(macos(10.13), ios(11.0), tvos(11.0));
+                                        MPS_AVAILABLE_STARTING_BUT_DEPRECATED( "set fusedNeuronDescriptor property instead",
+                                              macos(10.13, 10.13.4), ios(11.0, 11.3), tvos(11.0, 11.3) );
 
 /*!
  *  @abstract   Getter funtion for neuronType set using setNeuronType:parameterA:parameterB method
  */
 -(MPSCNNNeuronType) neuronType
-                   MPS_AVAILABLE_STARTING(macos(10.13), ios(11.0), tvos(11.0));
+                    MPS_AVAILABLE_STARTING_BUT_DEPRECATED( "use fusedNeuronDescriptor property instead",
+                                      macos(10.13, 10.13.4), ios(11.0, 11.3), tvos(11.0, 11.3) );
 
 /*!
  *  @abstract   Getter funtion for neuronType set using setNeuronType:parameterA:parameterB method
  */
 -(float) neuronParameterA
-                   MPS_AVAILABLE_STARTING(macos(10.13), ios(11.0), tvos(11.0));
+                    MPS_AVAILABLE_STARTING_BUT_DEPRECATED( "use fusedNeuronDescriptor property instead",
+                                      macos(10.13, 10.13.4), ios(11.0, 11.3), tvos(11.0, 11.3) );
 
 /*!
  *  @abstract   Getter funtion for neuronType set using setNeuronType:parameterA:parameterB method
  */
 -(float) neuronParameterB
-                  MPS_AVAILABLE_STARTING(macos(10.13), ios(11.0), tvos(11.0));
+                    MPS_AVAILABLE_STARTING_BUT_DEPRECATED( "use fusedNeuronDescriptor property instead",
+                                      macos(10.13, 10.13.4), ios(11.0, 11.3), tvos(11.0, 11.3) );
 
 /*!
  *  @abstract   Add per-channel neuron parameters A for PReLu neuron activation functions.
@@ -287,7 +307,8 @@
  *                      Number of entries must be equal to outputFeatureChannels.
  */
 -(void) setNeuronToPReLUWithParametersA: (NSData* __nonnull) A
-                                    MPS_AVAILABLE_STARTING(macos(10.13), ios(11.0), tvos(11.0));
+                            MPS_AVAILABLE_STARTING_BUT_DEPRECATED( "use fusedNeuronDescriptor property instead",
+                                      macos(10.13, 10.13.4), ios(11.0, 11.3), tvos(11.0, 11.3) );
 
 @end    /* MPSCNNConvolutionDescriptor */
 
@@ -353,6 +374,8 @@
 
 @end
     
+@class MPSCNNConvolution;
+@protocol MPSCNNConvolutionDataSource;
 /*!
  *  @class      MPSCNNConvolutionGradientState
  *  @discussion The MPSCNNConvolutionGradientState is returned by resultStateForSourceImage:sourceStates method on MPSCNNConvolution object.
@@ -417,11 +440,52 @@
  */
 @property (readonly, nonatomic) __nonnull id<MTLBuffer> gradientForBiases;
 
+/*! @property   convolution
+ *  @abstract   The convolution filter that produced the state. */
+@property (readonly, nonatomic, retain, nonnull) MPSCNNConvolution * convolution;
+
 @end
     
 typedef NSArray<MPSCNNConvolutionGradientState*>  MPSCNNConvolutionGradientStateBatch
         MPS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), tvos(11.3));
 
+/*!
+ *  @class      MPSCNNConvolutionWeightsAndBiasesState
+ *  @discussion The MPSCNNConvolutionWeightsAndBiasesState is returned by exportWeightsAndBiasesWithCommandBuffer: method on MPSCNNConvolution object.
+ *              This is mainly used for GPU side weights/biases update process.
+ *              During training, application can keep a copy of weights, velocity, momentum MTLBuffers in its data source, update the weights (in-place or out of place)
+ *              with gradients obtained from MPSCNNConvolutionGradientState and call [MPSCNNConvolution reloadWeightsAndBiasesWithCommandBuffer] with resulting updated
+ *              MTLBuffer. If application does not want to keep a copy of weights/biases, it can call [MPSCNNConvolution exportWeightsAndBiasesWithCommandBuffer:] to get
+ *              the current weights from convolution itself, do the updated and call reloadWithCommandBuffer.
+ */
+MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), tvos(11.3))
+@interface MPSCNNConvolutionWeightsAndBiasesState : MPSState
+
+/*! @property   weights
+ *  @abstract   A buffer that contains the weights.
+ *              Each value in the buffer is a float. The layout of the weights with respect to the weights is the same as
+ *              the weights layout provided by data source i.e. it can be interpreted as 4D array
+ *
+ *                   weights[outputFeatureChannels][kernelHeight][kernelWidth][inputFeatureChannels/groups]
+ */
+@property (readonly, nonatomic) __nonnull id<MTLBuffer> weights;
+
+/*! @property   biases
+ *  @abstract   A buffer that contains the biases. Each value is float and there are ouputFeatureChannels values.
+ */
+@property (readonly, nonatomic) __nullable id<MTLBuffer> biases;
+
+- (nonnull instancetype) initWithWeights: (__nonnull id<MTLBuffer>) weights
+                                  biases: (__nullable id<MTLBuffer>) biases;
+
+- (nonnull instancetype) initWithDevice: (__nonnull id<MTLDevice>) device
+               cnnConvolutionDescriptor: (MPSCNNConvolutionDescriptor* __nonnull) descriptor;
+
++ (nonnull instancetype) temporaryCNNConvolutionWeightsAndBiasesStateWithCommandBuffer: (__nonnull id<MTLCommandBuffer>) commandBuffer
+                                                              cnnConvolutionDescriptor: (MPSCNNConvolutionDescriptor* __nonnull) descriptor;
+
+@end
+    
     
 /*! @protocol   MPSCNNConvolutionDataSource
  *  @abstract   Provides convolution filter weights and bias terms
@@ -556,6 +620,37 @@
      */
     -(float * __nonnull) lookupTableForUInt8Kernel;
     
+    /*! @abstract   Callback for the MPSNNGraph to update the convolution weights on GPU.
+     *  @param      commandBuffer   The command buffer on which to do the update.
+     *                              MPSCNNConvolutionGradientNode.MPSNNTrainingStyle controls where you want your update
+     *                              to happen. Provide implementation of this function for GPU side update.
+     *  @param      gradientState   A state object produced by the MPSCNNConvolution and updated by MPSCNNConvolutionGradient
+     *                              containing weight gradients.
+     *  @param      sourceState     A state object containing the convolution weights
+     *  @return     If NULL, no update occurs. If nonnull, the result will be used to update the
+     *              weights in the MPSNNGraph  */
+    -(MPSCNNConvolutionWeightsAndBiasesState* __nullable) updateWithCommandBuffer: (__nonnull id<MTLCommandBuffer>) commandBuffer
+                                                                    gradientState: (MPSCNNConvolutionGradientState* __nonnull) gradientState
+                                                                      sourceState: (MPSCNNConvolutionWeightsAndBiasesState* __nonnull) sourceState;
+                                                                                        //MPS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), tvos(11.3));
+    
+    /*! @abstract   Callback for the MPSNNGraph to update the convolution weights on CPU.
+     *                               MPSCNNConvolutionGradientNode.MPSNNTrainingStyle controls where you want your update
+     *                              to happen. Provide implementation of this function for CPU side update.
+     *  @param      gradientState   A state object produced by the MPSCNNConvolution and updated by MPSCNNConvolutionGradient
+     *                              containing weight gradients. MPSNNGraph is responsible for calling [gradientState synchronizeOnCommandBuffer:]
+     *                              so that application get correct gradients for CPU side update.
+     *  @param      sourceState     A state object containing the convolution weights used. MPSCNNConvolution and MPSCNNConvolutionGradient reloadWeightsWithDataSource
+     *                              will be called right after this method is called. Note that the weights returned here may not match the weights
+     *                              in your data source due to conversion loss. These are the weights actually used, and should
+     *                              be what you use to calculate the new weights. Your copy may be incorrect. Write the new weights
+     *                              to your copy and return them out the left hand side.
+     * @return                      TRUE if success/no error, FALSE in case of failure.
+     */
+    - (BOOL) updateWithGradientState: (MPSCNNConvolutionGradientState* __nonnull) gradientState
+                         sourceState: (MPSCNNConvolutionWeightsAndBiasesState* __nonnull) sourceState;
+                                     //MPS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), tvos(11.3));
+
 @end
     
 #pragma mark -
@@ -585,6 +680,11 @@
  */
 @property(readonly, nonatomic) NSUInteger      groups;
 
+/*! @property   dataSource
+ *  @abstract   dataSource with which convolution object was created
+ */
+@property(readonly, nonatomic, retain, nonnull) id<MPSCNNConvolutionDataSource>      dataSource;
+
 /*! @property   subPixelScaleFactor
  *  @abstract   Sub pixel scale factor which was passed in as part of MPSCNNConvolutionDescriptor when creating this MPSCNNConvolution object.
  */
@@ -595,7 +695,7 @@
  *              Can be nil in wich case no neuron activation fuction is applied.
  */
 @property(readonly, nonatomic) const MPSCNNNeuron * __nullable  neuron
-    MPS_AVAILABLE_STARTING_BUT_DEPRECATED( "A MPSCNNNeuron is much too heavy for this purpose. Please use MPSCNNConvolutionNeuronFusedDescriptor instead.",
+    MPS_AVAILABLE_STARTING_BUT_DEPRECATED( "A MPSCNNNeuron is much too heavy for this purpose. Please set fusedNeuronDescriptor property of convolution descriptor instead.",
                                             ios(10.0, 11.0), tvos(10.0, 11.0) );
 
 /*! @abstract   The type of neuron to append to the convolution
@@ -627,41 +727,6 @@
 @property   (readwrite, nonatomic) MPSNNConvolutionAccumulatorPrecisionOption accumulatorPrecisionOption
                                                                       MPS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), tvos(11.3));
 
-/*! @abstract    Property to control serialization of weights and bias.
- *  @discussion  During serialization of convolution object in -encodeWithCoder call, weights and biases are saved so that convolution
- *               object can be properly unserialized/restored in -initWithCoder call. As weights/biases data may be several MB and
- *               application may already have weights/biases on disk (which are loaded in load method of data source provider), it can
- *               save disk space by setting this property false so convolution object does not end up storing another copy of weights/biases.
- *               Default is YES. When application decides to set it to NO, it MUST call
- *                              -(void) reloadWeightsAndBiasesWithDataSource: (__nonnull id<MPSCNNConvolutionDataSource>) dataSource
- *               after initWithCoder has initialized convolution object.
- */
-@property   (readwrite, nonatomic) BOOL serializeWeightsAndBiases
-                MPS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), tvos(11.3));
-
-/*!
- *  @abstract   Initializes a convolution kernel
- *  @param      device                          The MTLDevice on which this MPSCNNConvolution filter will be used
- *  @param      convolutionDescriptor           A pointer to a MPSCNNConvolutionDescriptor.
- *  @param      kernelWeights                   A pointer to a weights array.  Each entry is a float value. The number of entries is =
- *                                              inputFeatureChannels * outputFeatureChannels * kernelHeight * kernelWidth
- *                                              The layout of filter weight is so that it can be reinterpreted as 4D tensor (array)
- *                                              weight[ outputChannels ][ kernelHeight ][ kernelWidth ][ inputChannels / groups ]
- *                                              Weights are converted to half float (fp16) internally for best performance.
- *  @param      biasTerms                       A pointer to bias terms to be applied to the convolution output.  Each entry is a float value.
- *                                              The number of entries is = numberOfOutputFeatureMaps
- *  @param      flags                           Currently unused. Pass MPSCNNConvolutionFlagsNone
- *
- *  @return     A valid MPSCNNConvolution object or nil, if failure.
- */
--(nonnull instancetype) initWithDevice: (nonnull id <MTLDevice>) device
-                 convolutionDescriptor: (const MPSCNNConvolutionDescriptor * __nonnull) convolutionDescriptor
-                         kernelWeights: (const float * __nonnull) kernelWeights
-                             biasTerms: (const float * __nullable) biasTerms
-                                 flags: (MPSCNNConvolutionFlags) flags  NS_DESIGNATED_INITIALIZER
-        MPS_AVAILABLE_STARTING_BUT_DEPRECATED( "Please use  -initWithDevice:convolutionDescriptor:weights: instead.",
-                                               ios(10.0, 11.0), tvos(10.0, 11.0) );
-
 /*!
  *  @abstract   Initializes a convolution kernel
  *  @param      device                          The MTLDevice on which this MPSCNNConvolution filter will be used
@@ -745,15 +810,26 @@
  *
  *  @param      commandBuffer      Metal command buffer on which application update kernel was enqueued consuming MPSCNNConvolutionGradientState's gradientForWeights and gradientForBiases buffers
  *                                 and producing updateBuffer metal buffer.
- *  @param      weights       Buffer containing updated weights produced by application's update kernel.
- *  @param      biases        Buffer containing updated biases produced by application's update kernel.
+ *  @param      state              MPSCNNConvolutionWeightsAndBiasesState containing weights and biases buffers which have updated weights produced by application's update kernel.
+ *                                 The state readcount will be decremented.
  *
  */
 -(void) reloadWeightsAndBiasesWithCommandBuffer: (__nonnull id<MTLCommandBuffer>) commandBuffer
-                                        weights: (__nonnull id<MTLBuffer>) weights
-                                         biases: (__nullable id<MTLBuffer>) biases
+                                          state: (MPSCNNConvolutionWeightsAndBiasesState* __nonnull) state
                                     MPS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), tvos(11.3));
 
+/*! @abstract   GPU side export. Enqueue a kernel to export current weights and biases stored in MPSCNNConvoltion's internal buffers into weights and biases MTLBuffer
+ *              returned in MPSCNNConvolutionWeightsAndBiasesState.
+ *
+ *  @param      commandBuffer              Metal command buffer on which export kernel is enqueued.
+ *  @param      resultStateCanBeTemporary  If FALSE, state returned will be non-temporary. If TRUE, returned state may or may not be temporary.
+ *  @return     MPSCNNConvolutionWeightsAndBiasesState containing weights and biases buffer to which weights got exported. This state and be
+                temporary or non-temporary depending on the flag resultStateCanBeTemporary
+ */
+- (MPSCNNConvolutionWeightsAndBiasesState* __nonnull) exportWeightsAndBiasesWithCommandBuffer: (__nonnull id<MTLCommandBuffer>) commandBuffer
+                                                                    resultStateCanBeTemporary: (BOOL) resultStateCanBeTemporary
+                                                                     MPS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), tvos(11.3));
+
 @end    /* MPSCNNConvolution */
     
 /*! @enum       MPSCNNConvolutionGradientOption
@@ -773,7 +849,7 @@
     MPSCNNConvolutionGradientOptionGradientWithWeightsAndBias    MPS_ENUM_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), tvos(11.3)) MPS_SWIFT_NAME(gradientWithWeightsAndBias) = 2U,
     
     // Compute both gradients
-    MPSCNNConvolutionGradientOptionAll                           MPS_ENUM_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), tvos(11.3)) MPS_SWIFT_NAME(gradientWithWeightsAndBias) =                   MPSCNNConvolutionGradientOptionGradientWithData | MPSCNNConvolutionGradientOptionGradientWithWeightsAndBias
+    MPSCNNConvolutionGradientOptionAll                           MPS_ENUM_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), tvos(11.3)) MPS_SWIFT_NAME(gradientWithWeightsAndBias) = MPSCNNConvolutionGradientOptionGradientWithData | MPSCNNConvolutionGradientOptionGradientWithWeightsAndBias
 };
     
 /*!
@@ -873,6 +949,12 @@
  */
 @property(readonly, nonatomic) NSUInteger      groups;
 
+/*! @property   dataSource
+ *  @abstract   dataSource with which gradient object was created
+ */
+@property(readonly, nonatomic, retain, nonnull) id<MPSCNNConvolutionDataSource>      dataSource;
+
+
 /*! @property   gradientOption
  *  @abstract   Option to control which gradient to compute. Default is MPSCNNConvolutionGradientOptionAll
  *              which means both gradient with respect to data and gradient with respect to weight and bias are computed.
@@ -881,10 +963,12 @@
 
 /*! @abstract    Property to control serialization of weights and bias.
  *  @discussion  During serialization of convolution object in -encodeWithCoder call, weights and biases are saved so that convolution
- *               object can be properly unserialized/restored in -initWithCoder call. As weights/biases data may be several MB and
- *               application may already have weights/biases on disk (which are loaded in load method of data source provider), it can
- *               save disk space by setting this property false so convolution object does not end up storing another copy of weights/biases.
- *               Default is YES. When application decides to set it to NO, it MUST call
+ *               object can be properly unserialized/restored in -initWithCoder call. If data source provied is NSSecureCoding compliant,
+ *               data source is serialized else weights and biases are serialized.
+ *               As weights/biases data may be several MB and these are same for both gradient and forward convolution object,
+ *               application may already have weights/biases on disk through convolution, it can
+ *               save disk space by setting this property false so convolution gradient object does not end up storing another copy of weights/biases.
+ *               Default is NO. When application decides to set it to NO, it MUST call
  *                              -(void) reloadWeightsAndBiasesWithDataSource: (__nonnull id<MPSCNNConvolutionDataSource>) dataSource
  *               after initWithCoder has initialized convolution object.
  */
@@ -932,13 +1016,12 @@
  *
  *  @param      commandBuffer      Metal command buffer on which application update kernel was enqueued consuming MPSCNNConvolutionGradientState's gradientForWeights and gradientForBiases buffer
  *                                 and producing updateBuffer metal buffer.
- *  @param      weights       Buffer containing updated weights produced by application's update kernel.
- *  @param      biases        Buffer containing updated biases produced by application's update kernel.
+ *  @param      state              MPSCNNConvolutionWeightsAndBiasesState containing weights and biases buffers which have updated weights produced by application's update kernel.
  *
  */
 -(void) reloadWeightsAndBiasesWithCommandBuffer: (__nonnull id<MTLCommandBuffer>) commandBuffer
-                                        weights: (__nonnull id<MTLBuffer>) weights
-                                         biases: (__nullable id<MTLBuffer>) biases;
+                                          state: (MPSCNNConvolutionWeightsAndBiasesState* __nonnull) state
+                                                MPS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), tvos(11.3));
 
 @end    /* MPSCNNConvolutionGradient */
 
diff -ruN /Applications/Xcode93-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSCNNDropout.h /Applications/Xcode93-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSCNNDropout.h
--- /Applications/Xcode93-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSCNNDropout.h	2018-01-27 02:21:17.000000000 -0500
+++ /Applications/Xcode93-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSCNNDropout.h	2018-02-10 21:21:54.000000000 -0500
@@ -121,6 +121,12 @@
                                   seed: (NSUInteger) seed
                     maskStrideInPixels: (MTLSize) maskStrideInPixels NS_DESIGNATED_INITIALIZER;
 
+-(MPSCNNDropoutGradientState * __nullable) temporaryResultStateForCommandBuffer: (__nonnull id <MTLCommandBuffer>) commandBuffer
+                                                                    sourceImage: (MPSImage *__nonnull) sourceImage
+                                                                   sourceStates: (NSArray <MPSState *> *__nullable) sourceStates
+                                                               destinationImage: (MPSImage * __nonnull) dest NS_UNAVAILABLE;
+
+-(MPSCNNDropoutGradientStateBatch * __nullable) temporaryResultStateBatchForCommandBuffer: (__nonnull id <MTLCommandBuffer>) commandBuffer NS_UNAVAILABLE;
 
 @end /* MPSCNNDroput */
 
diff -ruN /Applications/Xcode93-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSCNNInstanceNormalization.h /Applications/Xcode93-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSCNNInstanceNormalization.h
--- /Applications/Xcode93-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSCNNInstanceNormalization.h	2018-01-27 02:21:17.000000000 -0500
+++ /Applications/Xcode93-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSCNNInstanceNormalization.h	2018-02-10 21:09:31.000000000 -0500
@@ -2,12 +2,13 @@
 #define MPSCNNInstanceNormalization_h
 
 #include <MPSNeuralNetwork/MPSCNNKernel.h>
+#include <MPSNeuralNetwork/MPSCNNNormalizationWeights.h>
 
 #ifdef __cplusplus
 extern "C" {
 #endif
    
-
+@class MPSCNNInstanceNormalization;
 
 /*!
  *  @class      MPSCNNInstanceNormalizationGradientState
@@ -20,40 +21,25 @@
  */
 MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), tvos(11.3))
 @interface MPSCNNInstanceNormalizationGradientState : MPSNNGradientState
-/*!
- *  @abstract   Return an MTLBuffer object containing the state's current gamma
- *              and beta values.
- */
--(nullable id<MTLBuffer>) gammaAndBeta;
 
-/*! @property   The offset into gammaAndBeta at which to begin reading values
- *              for gamma.
- */
-@property (readonly, nonatomic) NSUInteger gammaOffset;
-
-/*! @property   The offset into gammaAndBeta at which to begin reading values
- *              for beta.
- */
-@property (readonly, nonatomic) NSUInteger betaOffset;
+/*! @abstract The MPSCNNInstanceNormalization object that created this state object. */
+@property (readonly, nonatomic, nonnull, retain) MPSCNNInstanceNormalization * instanceNormalization;
 
 /*!
- *  @property   The MTLBuffer containing the gradient values for gamma and beta.
- *              The gradient values for gamma and beta are located at offsets
- *              from [gradientForGammaAndBeta contents] given by gradientForGammaOffset
- *              and gradientForBiasOffset.  These offsets are in elements of 32-bit
- *              floating point numbers.
+ *  @property   The state object containing the weights used to compute the forward filter
+ *              results.  If NULL no bias or scale was applied.
  */
-@property (readonly, nonatomic) __nonnull id<MTLBuffer> gradientForGammaAndBeta;
+@property (readonly, nonatomic, nullable, retain) MPSCNNNormalizationGammaAndBetaState* gammaAndBetaState;
 
-/*! @property   The offset into gradientForGammaAndBeta at which to begin reading
- *              gradient values for gamma.
+/*!
+ *  @property   The MTLBuffer containing the gradient values for gamma.
  */
-@property (readonly, nonatomic) NSUInteger gradientForGammaOffset;
+@property (readonly, nonatomic) __nonnull id<MTLBuffer> gradientForGamma;
 
-/*! @property   The offset into gradientForGammaAndBeta at which to begin reading
- *              gradient values for beta.
+/*!
+ *  @property   The MTLBuffer containing the gradient values for beta.
  */
-@property (readonly, nonatomic) NSUInteger gradientForBetaOffset;
+@property (readonly, nonatomic) __nonnull id<MTLBuffer> gradientForBeta;
 
 /*!
  *  Unavailable.  Use MPSCNNInstanceNormalization state creation methods.
@@ -61,6 +47,10 @@
 +(nonnull instancetype) temporaryStateWithCommandBuffer: (__nonnull id <MTLCommandBuffer>) cmdBuf
                                       textureDescriptor: (MTLTextureDescriptor * __nonnull) descriptor NS_UNAVAILABLE;
 
++(nonnull instancetype) temporaryStateWithCommandBuffer:(__nonnull id<MTLCommandBuffer>)cmdBuf NS_UNAVAILABLE;
++(nonnull instancetype) temporaryStateWithCommandBuffer: (__nonnull id <MTLCommandBuffer>) cmdBuf
+                                             bufferSize: (size_t) bufferSize NS_UNAVAILABLE;
+
 /*!
  *  Unavailable.  Use MPSCNNInstanceNormalization state creation methods.
  */
@@ -72,8 +62,14 @@
  */
 -(nonnull instancetype) initWithResource: (__nullable id <MTLResource>) resource NS_UNAVAILABLE;
 
+-(nonnull instancetype) initWithDevice: (__nonnull id <MTLDevice>) device
+                            bufferSize: (size_t) bufferSize NS_UNAVAILABLE;
+
 @end    /* MPSCNNInstanceNormalizationGradientState */
     
+typedef NSArray<MPSCNNInstanceNormalizationGradientState*>  MPSCNNInstanceNormalizationGradientStateBatch
+    MPS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), tvos(11.3));
+    
 /*! @protocol   MPSCNNInstanceNormalizationDataSource
  *  @abstract   The MPSCNNInstanceNormalizationDataSource protocol declares the methods that an
  *              instance of MPSCNNInstanceNormalization uses to initialize the
@@ -84,46 +80,63 @@
 
 @required
     /*!
-     *  @abstract   Return an NSData object containing the scale factors and bias terms to apply
-     *              to the normalized result.  If NULL is returned no scaling will
-     *              be applied.
-     *  @discussion The underlying data pointer, if non-NULL, must be page aligned.  No copy will
-     *              be performed.
-     */
-    -(nullable NSData*) gammaAndBeta;
-    
-    /*!
-     *  @property   The offset into the 'gammaAndBeta' buffer at which to begin reading
-     *              values for the scale factors, gamma.
+     *  @abstract   Return a pointer to an array containing the gamma terms.
      */
-    @property (readonly, nonatomic) NSUInteger gammaOffset;
+    -(float* __nullable) gamma;
     
     /*!
-     *  @property   The offset into the 'gammaAndBeta' buffer at which to begin reading
-     *              values for the bias terms, beta.
+     *  @abstract   Return a pointer to an array containing the beta terms.
      */
-    @property (readonly, nonatomic) NSUInteger betaOffset;
+    -(float* __nullable) beta;
     
     /*!
      *  @property   The number of feature channels over which to normalize.
      */
     @property (readonly, nonatomic) NSUInteger numberOfFeatureChannels;
     
+    /*! @abstract   A label that is transferred to the instance normalization filter at init time
+     *  @discussion Overridden by a MPSCNNInstanceNormalizationNode.label if it is non-nil.
+     */
+    -(NSString* __nullable) label;
+    
 @optional
     
     /*! @abstract       Compute new gamma and beta values using current values and gradients contained within a
-     *                  MPSCNNInstanceNormalizationState.
+     *                  MPSCNNInstanceNormalizationStateBatch.
+     *  @discussion     This is for use in the context of training a network within a MPSNNGraph. If you are
+     *                  writing your own graph using the low level interface or aren't training instance normalization
+     *                  it isn't needed.
+     *
+     *                  In this mathod, you should perform the update on a GPU, because at the time it is called
+     *                  the data isn't in the state objects yet and the CPU can't do the work. You should not attempt
+     *                  to update the MPSCNNInstanceNormalization kernel directly with the results. The state object
+     *                  returned from the function will be used for that.  A batch of states will be passed in.
+     *                  You should accumulate the gradients and then update the weights.
      *
-     *  @param          commandBuffer               If non-NULL the command buffer on which to encode the update.  If NULL
-     *                                              the update will be performed on the host.
+     *  @param          commandBuffer                   The command buffer on which to encode the update.
      *
-     *  @param          instanceNormalizationState  The MPSCNNInstanceNormalizationGradientState object containing the current gamma and
-     *                                              beta values and the gradient values.
+     *  @param          instanceNormalizationStateBatch A batch of MPSCNNInstanceNormalizationGradientState objects containing
+     *                                                  current weights and gradients.
      *
-     *  @return         A MPSCNNInstanceNormalizationGradientState object containing updated gamma and beta values.
+     *  @return         A MPSCNNNormalizationGammaAndBetaState object containing updated gamma and beta values.  If NULL no
+     *                  update was performed.
      */
-    -(MPSCNNInstanceNormalizationGradientState * __nonnull) updateGammaAndBetaWithCommandBuffer: (nullable id<MTLCommandBuffer>) commandBuffer
-                                                                     instanceNormalizationState: (MPSCNNInstanceNormalizationGradientState* __nonnull) instanceNormalizationState;
+    -(MPSCNNNormalizationGammaAndBetaState * __nullable) updateGammaAndBetaWithCommandBuffer: (nonnull id<MTLCommandBuffer>) commandBuffer
+                                                             instanceNormalizationStateBatch: (MPSCNNInstanceNormalizationGradientStateBatch* __nonnull) instanceNormalizationStateBatch;
+    /*! @abstract       Compute new gamma and beta values using current values and gradients contained within a
+     *                  batch MPSCNNInstanceNormalizationState objects.  Perform the update on the CPU.
+     *
+     *  @param          instanceNormalizationStateBatch A batch of MPSCNNInstanceNormalizationGradientState objects containing
+     *                                                  current gamma and beta values and gradients.
+     *
+     *  @return         A boolean value indicating if the update was performed.
+     */
+    -(BOOL) updateGammaAndBetaWithInstanceNormalizationStateBatch: (MPSCNNInstanceNormalizationGradientStateBatch* __nonnull) instanceNormalizationStateBatch;
+    
+    /*! @abstract       An optional tiny number to use to maintain numerical stability.
+     *  @discussion     output_image = (input_image - mean[c]) * gamma[c] / sqrt(variance[c] + epsilon) + beta[c];
+     *                  Defalt value if method unavailable: FLT_MIN   */
+    -(float) epsilon;
     
     /*!
      *  Optional NSSecureCoding compatibility.
@@ -152,12 +165,8 @@
  */
 @property(readwrite, nonatomic) float       epsilon;
 
-/*! @abstract   Property to control serialization of gamma and beta terms.  If YES
- *              gamma and beta terms will be serialized upon execution of encodeWithCoder.
- *              If NO then gamma and beta terms will not be serialized.
- *              Default value is YES.
- */
-@property   (readwrite, nonatomic) BOOL serializeGammaAndBeta;
+/*! @abstract   The data source that the object was initialized with */
+@property (readonly, nonatomic, nonnull, retain) id <MPSCNNInstanceNormalizationDataSource> dataSource;
 
 /*!
  *  @abstract   Initialize a MPSCNNInstanceNormalization kernel on a device.
@@ -194,6 +203,18 @@
 -(void) reloadDataSource: (__nonnull id<MPSCNNInstanceNormalizationDataSource>) dataSource;
 
 /*!
+ *  @abstract   Reload data using new gamma and beta terms contained within an
+ *              MPSCNNInstanceNormalizationGradientState object.
+ *
+ *  @param      commandBuffer               The command buffer on which to encode the reload.
+ *
+ *  @param      gammaAndBetaState           The state containing the updated weights which are to
+ *                                          be reloaded.
+ */
+-(void) reloadGammaAndBetaWithCommandBuffer: (__nonnull id<MTLCommandBuffer>) commandBuffer
+                          gammaAndBetaState: (MPSCNNNormalizationGammaAndBetaState* __nonnull) gammaAndBetaState;
+
+/*!
  *  @abstract   Return a MPSCNNInstanceNormalizationGradientState object for the provided
  *              source image, source states, and destination image.
  */
@@ -212,9 +233,6 @@
 @interface MPSCNNInstanceNormalizationGradient : MPSCNNGradientKernel
 
 @end    /* MPSCNNInstanceNormalizationGradient */
-    
-typedef NSArray<MPSCNNInstanceNormalizationGradientState*>  MPSCNNInstanceNormalizationGradientStateBatch
-    MPS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), tvos(11.3));
 #ifdef __cplusplus
 }
 #endif
diff -ruN /Applications/Xcode93-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSCNNKernel.h /Applications/Xcode93-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSCNNKernel.h
--- /Applications/Xcode93-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSCNNKernel.h	2018-01-27 02:21:17.000000000 -0500
+++ /Applications/Xcode93-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSCNNKernel.h	2018-02-10 21:21:54.000000000 -0500
@@ -1430,12 +1430,13 @@
  *  @param      commandBuffer   The MTLCommandBuffer on which to encode
  *  @param      sourceGradient  The gradient image from the "next" filter in the graph (in the inference direction)
  *  @param      sourceImage     The image used as source image by the forward inference pass
- *  @param      gradientState   The MPSNNGradientState subclass produced by the forward inference pass
+ *  @param      gradientState   The MPSNNGradientState or MPSNNBinaryGradientState subclass produced by the forward
+ *                              inference pass
  *  @result   The result gradient from the gradient filter */
 -(MPSImage*__nonnull) encodeToCommandBuffer: (__nonnull id <MTLCommandBuffer>) commandBuffer
                              sourceGradient: (MPSImage * __nonnull ) sourceGradient        // a.k.a. primaryImage
                                 sourceImage: (MPSImage * __nonnull ) sourceImage           // source Image from forward pass, a.k.a. secondaryImage
-                              gradientState: (MPSNNGradientState * __nonnull ) gradientState         // MPSCNNConvolutionGradientState from forward pass;
+                              gradientState: (MPSState * __nonnull ) gradientState         // MPSNNGradientState/MPSNNBinaryGradientState from forward pass;
             MPS_SWIFT_NAME( encode(commandBuffer:sourceGradient:sourceImage:gradientState:));
 
 /*! @abstract   Encode a gradient filter and return a gradient
@@ -1459,12 +1460,13 @@
  *  @param      commandBuffer   The MTLCommandBuffer on which to encode
  *  @param      sourceGradient  The gradient image from the "next" filter in the graph
  *  @param      sourceImage     The image used as source image from the forward pass
- *  @param      gradientState   The MPSNNGradientState subclass produced by the forward pass
+ *  @param      gradientState   The MPSNNGradientState and MPSNNBinaryGradientState subclass produced by the
+ *                              forward pass
  *  @param      destinationGradient  The MPSImage into which to write the filter result*/
 -(void) encodeToCommandBuffer: (__nonnull id <MTLCommandBuffer>) commandBuffer
                sourceGradient: (MPSImage * __nonnull ) sourceGradient        // a.k.a. primaryImage
                   sourceImage: (MPSImage * __nonnull ) sourceImage           // source Image from forward pass, a.k.a. secondaryImage
-                gradientState: (MPSNNGradientState * __nonnull ) gradientState         // MPSCNNConvolutionGradientState from forward pass;
+                gradientState: (MPSState * __nonnull ) gradientState         // MPSNNGradientState/MPSNNBinaryGradientState from forward pass;
           destinationGradient: (MPSImage * __nonnull ) destinationGradient
     MPS_SWIFT_NAME( encode(commandBuffer:sourceGradient:sourceImage:gradientState:destinationGradient:));
 
@@ -1485,11 +1487,13 @@
  *  @param      commandBuffer    The MTLCommandBuffer on which to encode
  *  @param      sourceGradients  The gradient images from the "next" filter in the graph
  *  @param      sourceImages     The images used as source image from the forward pass
- *  @param      gradientStates   The MPSNNGradientState subclass produced by the forward pass */
+ *  @param      gradientStates   The MPSNNGradientState or MPSNNBinaryGradientState subclass produced by the
+ *                               forward pass
+ */
 -(MPSImageBatch*__nonnull) encodeBatchToCommandBuffer: (__nonnull id <MTLCommandBuffer>) commandBuffer
                                       sourceGradients: (MPSImageBatch * __nonnull ) sourceGradients        // a.k.a. primaryImage
                                          sourceImages: (MPSImageBatch * __nonnull ) sourceImages           // source Image from forward pass, a.k.a. secondaryImage
-                                       gradientStates: (MPSNNGradientStateBatch * __nonnull ) gradientStates
+                                       gradientStates: (MPSStateBatch * __nonnull ) gradientStates
         MPS_SWIFT_NAME( encodeBatch(commandBuffer:sourceGradients:sourceImages:gradientStates:));
 
 /*! @abstract   Encode a gradient filter and return a gradient
@@ -1512,12 +1516,13 @@
  *  @param      commandBuffer    The MTLCommandBuffer on which to encode
  *  @param      sourceGradients  The gradient images from the "next" filter in the graph
  *  @param      sourceImages     The image used as source images from the forward pass
- *  @param      gradientStates   An array of the MPSNNGradientState subclass produced by the forward pass
+ *  @param      gradientStates   An array of the MPSNNGradientState or MPSNNBinaryGradientState subclass
+ *                               produced by the forward pass
  *  @param      destinationGradients  The MPSImages into which to write the filter result */
 -(void) encodeBatchToCommandBuffer: (__nonnull id <MTLCommandBuffer>) commandBuffer
                    sourceGradients: (MPSImageBatch * __nonnull ) sourceGradients        // a.k.a. primaryImage
                       sourceImages: (MPSImageBatch * __nonnull ) sourceImages           // source Image from forward pass, a.k.a. secondaryImage
-                    gradientStates: (MPSNNGradientStateBatch * __nonnull ) gradientStates
+                    gradientStates: (MPSStateBatch * __nonnull ) gradientStates
               destinationGradients: (MPSImageBatch * __nonnull ) destinationGradients
         MPS_SWIFT_NAME( encodeBatch(commandBuffer:sourceGradients:sourceImages:gradientStates:destinationGradients:));
 
diff -ruN /Applications/Xcode93-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSCNNLoss.h /Applications/Xcode93-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSCNNLoss.h
--- /Applications/Xcode93-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSCNNLoss.h	2018-01-27 01:57:05.000000000 -0500
+++ /Applications/Xcode93-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSCNNLoss.h	2018-02-08 20:23:23.000000000 -0500
@@ -342,7 +342,7 @@
  *              This loss filter combines the LogSoftMax and Negative Log Likelihood operations in a
  *              single filter. It is useful for training a classification problem with multiple classes.
  *              This loss function is computed according to the following formulas:
- *                  Compute losses:          losses = t * (log(sum(exp(y) - t)
+ *                  Compute losses:          losses = -t * LogSoftMax(y)
  *                  Compute weighted losses: weighted_losses = weight(s) * losses
  *                  Compute overall loss:    loss = reduce(weighted_losses, reductionType)
  *
@@ -511,7 +511,7 @@
  */
 -(MPSImage*__nonnull) encodeToCommandBuffer: (nonnull id <MTLCommandBuffer>) commandBuffer
                                 sourceImage: (MPSImage * __nonnull) sourceImage
-                                   labels: (MPSCNNLossLabels * __nonnull) labels
+                                     labels: (MPSCNNLossLabels * __nonnull) labels
             MPS_SWIFT_NAME( encode(commandBuffer:sourceImage:labels:));
 
 
diff -ruN /Applications/Xcode93-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSCNNMath.h /Applications/Xcode93-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSCNNMath.h
--- /Applications/Xcode93-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSCNNMath.h	2018-01-27 01:57:05.000000000 -0500
+++ /Applications/Xcode93-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSCNNMath.h	2018-02-10 21:49:20.000000000 -0500
@@ -15,6 +15,38 @@
 extern "C" {
 #endif
 
+    
+#pragma mark -
+#pragma mark MPSCNNArithmeticGradientState
+
+/*!
+ *  @class      MPSCNNArithmeticGradientState
+ *  @dependency This depends on Metal.framework.
+ *  @discussion The MPSCNNArithmeticGradientState is used to hold the clamp mask used by both
+ *              MPSCNNArithmetic forward filter and MPSCNNArithmeticGradient backward filter.
+ *              The MPSCNNArithmetic forward filter populates the MPSCNNArithmeticGradientState
+ *              object and the MPSCNNArithmeticGradient backward filter consumes the state
+ *              object.
+ *
+ *              The clamp mask is stored internally and is not accessible by the user.
+ */
+MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), tvos(11.3))
+@interface MPSCNNArithmeticGradientState : MPSNNBinaryGradientState
+
+/*
+ * Use [MPSCNNDropout resultStateForSourceImage:...] or other variants instead
+ */
+-(nonnull instancetype) init NS_UNAVAILABLE;
+
+@end
+
+
+#pragma mark -
+#pragma mark MPSCNNArithmeticGradientStateBatch
+
+typedef NSArray<MPSCNNArithmeticGradientState*> MPSCNNArithmeticGradientStateBatch
+MPS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), tvos(11.3));
+
 
 #pragma mark -
 #pragma mark MPSCNNArithmetic
@@ -410,44 +442,6 @@
 -(nonnull instancetype) initWithDevice: (nonnull id <MTLDevice>) device NS_DESIGNATED_INITIALIZER;
 
 @end    /* MPSCNNMultiplyGradient */
-    
-#pragma mark -
-#pragma mark MPSCNNDivideGradient
-    
-/*!
- *  @class      MPSCNNDivideGradient
- *  @dependency This depends on Metal.framework.
- *  @discussion Specifies the division gradient operator.
- *              This arithmetic gradient filter requires the following inputs: gradient image from
- *              the previous layer (going backwards) and the applicable primary and secondary source
- *              images from the forward pass. You will need a separate filter for the primary and
- *              secondary source images.
- *
- *              Without broadcasting, the arithmetic divide gradient operation is:
- *                  - Primary source filter: an element-wise division operation between the gradient
- *                    image from the previous layer (going backwards) and the secondary source image
- *                    from the forward pass (for x / y, d/dx(x / y) = 1/y).
- *                  - Secondary source filter: negated element-wise multiplication operation between the
- *                    gradient image from the previous layer (going backwards) and the primary source
- *                    image, followed by an element-wise division operation by the secondary source image,
- *                    where each element is raised to the power of 2 (for x / y, d/dy(x / y) = -x/y^2).
- *
- *              Setting the broadcasting parameters results in a reduction operation (sum) across all
- *              of the applicable broadcasting dimensions (rows, columns, feature channels, or any
- *              combination thereof) to produce the destination image of the size that matches the
- *              primary/secondary input images used in the forward pass.
- */
-MPS_CLASS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), tvos(11.3))
-@interface  MPSCNNDivideGradient : MPSCNNArithmeticGradient
-
-/*!
- *  @abstract  Initialize the division gradient operator.
- *  @param     device           The device the filter will run on.
- *  @return    A valid MPSCNNDivideGradient object or nil, if failure.
- */
--(nonnull instancetype) initWithDevice: (nonnull id <MTLDevice>) device NS_DESIGNATED_INITIALIZER;
-
-@end    /* MPSCNNDivideGradient */
 
 
 #ifdef __cplusplus
diff -ruN /Applications/Xcode93-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSCNNNormalizationWeights.h /Applications/Xcode93-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSCNNNormalizationWeights.h
--- /Applications/Xcode93-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSCNNNormalizationWeights.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode93-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSCNNNormalizationWeights.h	2018-02-10 21:09:31.000000000 -0500
@@ -0,0 +1,67 @@
+//
+//  MPSCNNNormalizationWeights.h
+//  MPSNeuralNetwork
+//
+//  Created by Justin Voo on 2/4/18.
+//  Copyright © 2018 Apple. All rights reserved.
+//
+
+#ifndef MPSCNNNormalizationWeights_h
+#define MPSCNNNormalizationWeights_h
+
+#include <MPSNeuralNetwork/MPSCNNKernel.h>
+
+#ifdef __cplusplus
+extern "C" {
+#endif
+    
+/*!
+ *  @class  MPSCNNNormalizationGammaAndBetaState
+ *  @description A state which contains gamma and beta terms used to apply a scale
+ *               and bias in either an MPSCNNInstanceNormalization or MPSCNNBatchNormalization
+ *               operation.
+ */
+MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), tvos(11.3))
+@interface MPSCNNNormalizationGammaAndBetaState : MPSState
+
+/*! @property   gamma
+ *  @abstract   A MTLBuffer containing the gamma terms.
+ */
+@property (readonly, nonatomic) __nonnull id<MTLBuffer> gamma;
+
+/*! @property   beta
+ *  @abstract   A MTLBuffer containing the beta terms.
+ */
+@property (readonly, nonatomic) __nonnull id<MTLBuffer> beta;
+
+/*!
+ *  @abstract   Initialize a MPSCNNNormalizationGammaAndBetaState object using values
+ *              contained in MTLBuffers.
+ *
+ *  @param      gamma       The MTLBuffer containing gamma terms.
+ *
+ *  @param      beta        The MTLBuffer containing beta terms.
+ */
+- (nonnull instancetype) initWithGamma: (__nonnull id<MTLBuffer>) gamma
+                                  beta: (__nonnull id<MTLBuffer>) beta;
+
+/*!
+ *  @abstract   Create a temporary MPSCNNNormalizationGammaAndBetaState suitable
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
+@end    // MPSCNNNormalizationGammaAndBetaState
+    
+#ifdef __cplusplus
+}
+#endif
+#endif /* MPSCNNNormalizationWeights_h */
diff -ruN /Applications/Xcode93-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSNNGradientState.h /Applications/Xcode93-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSNNGradientState.h
--- /Applications/Xcode93-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSNNGradientState.h	2018-01-27 01:57:05.000000000 -0500
+++ /Applications/Xcode93-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSNNGradientState.h	2018-02-10 21:09:31.000000000 -0500
@@ -12,12 +12,13 @@
 #include <MPSCore/MPSState.h>
 
 @class MPSCNNKernel;
+@class MPSCNNBinaryKernel;
 
-/*! @class  A state created to record a MPSCNNKernel or MPSCNNBinaryKernel properties
+/*! @class  A state created to record a MPSCNNKernel properties
  *          at the time an -encode call was made. The contents are opaque.
  *
  *          Gradient states must be created with [MPSCNNKernel resultStateForSourceImage:sourceStates:destinationImage:]
- *          or analogous interfaces for binary and other kernel types. 
+ *          or analogous interfaces.
  */
 MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), tvos(11.3))
 @interface MPSNNGradientState : MPSState
@@ -27,4 +28,18 @@
 typedef NSArray<MPSNNGradientState *>  MPSNNGradientStateBatch
     MPS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), tvos(11.3));
 
+/*! @class  A state created to record MPSCNNBinaryKernel properties
+ *          at the time an -encode call was made. The contents are opaque.
+ *
+ *          Gradient states must be created with [MPSCNNBinaryKernel resultStateForPrimaryImage:secondaryImage:sourceStates:destinationImage:]
+ *          or analogous interfaces.
+ */
+MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), tvos(11.3))
+@interface MPSNNBinaryGradientState : MPSState
+
+@end
+
+typedef NSArray<MPSNNBinaryGradientState *>  MPSNNBinaryGradientStateBatch
+    MPS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), tvos(11.3));
+
 #endif /* MPSNNGradientState_h */
diff -ruN /Applications/Xcode93-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSNNGraph.h /Applications/Xcode93-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSNNGraph.h
--- /Applications/Xcode93-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSNNGraph.h	2018-01-27 01:57:05.000000000 -0500
+++ /Applications/Xcode93-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSNNGraph.h	2018-02-10 21:21:54.000000000 -0500
@@ -57,10 +57,32 @@
  *                          This is the image that will be returned.  Note: the imageAllocator
  *                          for this node is ignored and the MPSNNGraph.destinationImageAllocator
  *                          is used for this node instead.
+ *  @param      resultIsNeeded Commonly, when training a graph, the last MPSImage out of the
+ *                             graph is not used. The final gradient filter is run solely to update
+ *                             some weights. If resultIsNeeded is set to NO, nil will
+ *                             be returned from the left hand side of the -encode call instead,
+ *                             and computation to produce the last image may be pruned away.
  *  @result     A new MPSNNGraph.
  */
+
 -(nullable instancetype)  initWithDevice: (nonnull id <MTLDevice>) device
-                             resultImage: (MPSNNImageNode * __nonnull) resultImage NS_DESIGNATED_INITIALIZER;
+                             resultImage: (MPSNNImageNode * __nonnull) resultImage
+                     resultImageIsNeeded: (BOOL) resultIsNeeded NS_DESIGNATED_INITIALIZER;
+
+
++(nullable instancetype) graphWithDevice: (nonnull id <MTLDevice>) device
+                             resultImage: (MPSNNImageNode * __nonnull) resultImage
+                     resultImageIsNeeded: (BOOL) resultIsNeeded;
+
+-(nullable instancetype)  initWithDevice: (nonnull id <MTLDevice>) device
+                             resultImage: (MPSNNImageNode * __nonnull) resultImage
+MPS_AVAILABLE_STARTING_BUT_DEPRECATED( "Please use -initWithDevice:resultImage:resultIsNeeded: instead. Without this information, too much or too little work may occur. Results may be undefined.",
+                                      macos(10.13, 10.13.4), ios(11.0, 11.3), tvos(11.0,11.3));
+
++(nullable instancetype) graphWithDevice: (nonnull id <MTLDevice>) device
+                             resultImage: (MPSNNImageNode * __nonnull) resultImage
+MPS_AVAILABLE_STARTING_BUT_DEPRECATED( "Please use +graphWithDevice:resultImage:resultIsNeeded: instead. Without this information, too much or too little work may occur. Results may be undefined.",
+                                      macos(10.13, 10.13.4), ios(11.0, 11.3), tvos(11.0,11.3));
 
 /*! @abstract NSSecureCoding compatability
  *  @discussion While the standard NSSecureCoding/NSCoding method
@@ -96,7 +118,7 @@
 @property (readonly, nullable, nonatomic) id <MPSHandle> resultHandle;
 
 /*! @abstract   Should MPSState objects produced by -encodeToCommandBuffer... be temporary objects.
- *  @discussion See MPSState description. Default: YES
+ *  @discussion See MPSState description. Default: NO
  */
 @property (readwrite, nonatomic) BOOL  outputStateIsTemporary;
 
@@ -106,6 +128,19 @@
  */
 @property (readwrite, nonatomic, retain, nonnull) id <MPSImageAllocator> destinationImageAllocator;
 
+
+/*! @abstract   The default storage format used for graph intermediate images
+ *  @discussion This doesn't affect how data is stored in buffers in states.
+ *              Nor does it affect the storage format for weights
+ *              such as convolution weights stored by individual filters.
+ *              Default: MPSImageFeatureChannelFormatFloat16 */
+@property (readwrite, nonatomic) MPSImageFeatureChannelFormat   format;
+
+/*! @abstract   Set at -init time.
+ *  @discussion If NO, nil will be returned from -encode calls and some computation
+ *              may be omitted. */
+@property (readonly, nonatomic) BOOL resultImageIsNeeded;
+
 /*! @abstract       Encode the graph to a MTLCommandBuffer
  *  @param          commandBuffer       The command buffer
  *  @param          sourceImages        A list of MPSImages to use as the source images for the graph.
@@ -129,17 +164,43 @@
  *  @result     A MPSImage or MPSTemporaryImage allocated per the destinationImageAllocator containing the output of the graph.
  *              It will be automatically released when commandBuffer completes.
  */
--(MPSImage * __nonnull)  encodeToCommandBuffer: (nonnull id <MTLCommandBuffer>) commandBuffer
-                                  sourceImages: (NSArray<MPSImage*> * __nonnull) sourceImages
-                                  sourceStates: (NSArray<MPSState*> * __nullable) sourceStates
-                            intermediateImages: (NSMutableArray<MPSImage*> * __nullable) intermediateImages
-                             destinationStates: (NSMutableArray<MPSState*> * __nullable) destinationStates;
-
--(MPSImageBatch * __nonnull) encodeBatchToCommandBuffer: (__nonnull id <MTLCommandBuffer>) commandBuffer
-                                           sourceImages: (NSArray<MPSImageBatch*> * __nonnull) sourceImages
-                                           sourceStates: (NSArray<MPSStateBatch*> * __nullable) sourceStates
-                                     intermediateImages: (NSMutableArray <MPSImageBatch*> * __nullable) intermediateImages
-                                      destinationStates: (NSMutableArray <MPSStateBatch *> * __nullable) destinationStates
+-(MPSImage * __nullable)  encodeToCommandBuffer: (nonnull id <MTLCommandBuffer>) commandBuffer
+                                   sourceImages: (NSArray<MPSImage*> * __nonnull) sourceImages
+                                   sourceStates: (NSArray<MPSState*> * __nullable) sourceStates
+                             intermediateImages: (NSMutableArray<MPSImage*> * __nullable) intermediateImages
+                              destinationStates: (NSMutableArray<MPSState*> * __nullable) destinationStates;
+
+/*! @abstract       Encode the graph to a MTLCommandBuffer
+ *  @discussion     This interface is like the other except that it operates on a batch of images all
+ *                  at once.  In addition, you may specify whether the result is needed.
+ *  @param          commandBuffer       The command buffer
+ *  @param          sourceImages        A list of MPSImages to use as the source images for the graph.
+ *                                      These should be in the same order as the list returned from MPSNNGraph.sourceImageHandles.
+ *                                      The images may be image arrays. Typically, this is only one or two images
+ *                                      such as a .JPG decoded into a MPSImage*.  If the sourceImages are MPSTemporaryImages,
+ *                                      the graph will decrement the readCount by 1, even if the graph actually
+ *                                      reads an image multiple times.
+ *  @param          sourceStates        A list of MPSState objects to use as state for a graph.
+ *                                      These should be in the same order as the list returned from MPSNNGraph.sourceStateHandles.
+ *                                      May be nil, if there is no source state. If the sourceStates are temporary,
+ *                                      the graph will decrement the readCount by 1, even if the graph actually
+ *                                      reads the state multiple times.
+ *  @param      intermediateImages      An optional NSMutableArray to receive any MPSImage objects exported as part of its operation.
+ *                                      These are only the images that were tagged with MPSNNImageNode.exportFromGraph = YES. The
+ *                                      identity of the states is given by -resultStateHandles.  If temporary, each intermediateImage
+ *                                      will have a readCount of 1.  If the result was tagged exportFromGraph = YES, it will be here
+ *                                      too, with a readCount of 2.
+ *  @param      destinationStates       An optional NSMutableArray to receive any MPSState objects created as part of its operation.
+ *                                      The identity of the states is given by -resultStateHandles.
+ *  @result     A MPSImageBatch or MPSTemporaryImageBatch allocated per the destinationImageAllocator containing the output of the graph.
+ *              It will be automatically released when commandBuffer completes. If resultIsNeeded == NO, then this
+ *              will return nil.
+ */
+-(MPSImageBatch * __nullable) encodeBatchToCommandBuffer: (__nonnull id <MTLCommandBuffer>) commandBuffer
+                                            sourceImages: (NSArray<MPSImageBatch*> * __nonnull) sourceImages
+                                            sourceStates: (NSArray<MPSStateBatch*> * __nullable) sourceStates
+                                      intermediateImages: (NSMutableArray <MPSImageBatch*> * __nullable) intermediateImages
+                                       destinationStates: (NSMutableArray <MPSStateBatch *> * __nullable) destinationStates
                                 MPS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), tvos(11.3));
 
 /*! @abstract       Encode the graph to a MTLCommandBuffer
@@ -162,11 +223,16 @@
  *  @param          sourceImages        A list of MPSImages to use as the source images for the graph.
  *                                      These should be in the same order as the list returned from MPSNNGraph.sourceImageHandles.
  *  @result     A MPSImage or MPSTemporaryImage allocated per the destinationImageAllocator containing the output of the graph.
- *              It will be automatically released when commandBuffer completes.
+ *              It will be automatically released when commandBuffer completes.  It can be nil if resultImageIsNeeded == NO
  */
--(MPSImage * __nonnull) encodeToCommandBuffer: (nonnull id <MTLCommandBuffer>) commandBuffer
+-(MPSImage * __nullable) encodeToCommandBuffer: (nonnull id <MTLCommandBuffer>) commandBuffer
                                  sourceImages: (NSArray<MPSImage*> * __nonnull) sourceImages;
 
+/*! @abstract Convenience method to encode a batch of images*/
+-(MPSImageBatch * __nullable) encodeBatchToCommandBuffer: (nonnull id <MTLCommandBuffer>) commandBuffer
+                                            sourceImages: (NSArray<MPSImageBatch*> * __nonnull) sourceImages
+                                            sourceStates: (NSArray<MPSStateBatch*> * __nullable) sourceStates;
+
 
 /*! @abstract Convenience method to execute a graph without having to manage many Metal details
  *  @discussion   This function will synchronously encode the graph on a private command buffer,
diff -ruN /Applications/Xcode93-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSNNGraphNodes.h /Applications/Xcode93-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSNNGraphNodes.h
--- /Applications/Xcode93-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSNNGraphNodes.h	2018-01-27 02:18:20.000000000 -0500
+++ /Applications/Xcode93-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSNNGraphNodes.h	2018-02-10 21:09:31.000000000 -0500
@@ -107,6 +107,15 @@
  *       serialized along with the MPSNNGraph when it is serialized. */
 @end
 
+@protocol MPSNNTrainableNode <NSObject>
+@required
+
+/*! @abstract   Configure whether and when neural network training parameters are updated
+ *  @discussion Default: MPSNNTrainingStyleUpdateDeviceGPU      */
+@property (readwrite, nonatomic)    MPSNNTrainingStyle trainingStyle;
+
+@end
+
 /*! @class      MPSNNImageNode
  *  @abstract   A placeholder node denoting the position of a MPSImage in a graph
  *  @discussion MPS neural network graphs are made up of filter nodes connected by
@@ -235,6 +244,16 @@
 @interface MPSCNNConvolutionGradientStateNode : MPSNNGradientStateNode
 @end
 
+/*! @class MPSNNBinaryGradientStateNode
+ */
+MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), tvos(11.3))
+@interface MPSNNBinaryGradientStateNode : MPSNNStateNode
+@end
+
+MPS_CLASS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), tvos(11.3))
+@interface MPSNNArithmeticGradientStateNode : MPSNNBinaryGradientStateNode
+@end
+
 @class MPSNNGradientFilterNode;
 
 /*! @class      MPSNNFilterNode
@@ -280,6 +299,14 @@
  *  @discussion The backwards training version of the filter will be returned.
  *              The non-gradient image and state arguments for the filter are automatically
  *              obtained from the target.
+ *  @param  gradientImage The gradient images corresponding with the resultImage
+ *                        of the target */
+-(MPSNNGradientFilterNode*__nonnull) gradientFilterWithSource: (MPSNNImageNode* __nonnull) gradientImage;
+
+/*! @abstract Return the gradient (backwards) version of this filter.
+ *  @discussion The backwards training version of the filter will be returned.
+ *              The non-gradient image and state arguments for the filter are automatically
+ *              obtained from the target.
  *  @param  gradientImages The gradient images corresponding with the resultImage
  *                        of the target */
 -(MPSNNGradientFilterNode*__nonnull) gradientFilterWithSources: (NSArray<MPSNNImageNode*> * __nonnull) gradientImages;
@@ -292,6 +319,14 @@
  *                  operators that carve out subsections of the input gradient image. */
 -(NSArray <MPSNNGradientFilterNode*> * __nonnull) gradientFiltersWithSources: (NSArray<MPSNNImageNode*> * __nonnull) gradientImages;
 
+/*! @abstract Return multiple gradient versions of the filter
+ *  @discussion     MPSNNFilters that consume multiple inputs generally result in
+ *                  multiple conjugate filters for the gradient computation at
+ *                  the end of training. For example, a single concatenation operation
+ *                  that concatenates multple images will result in an array of slice
+ *                  operators that carve out subsections of the input gradient image. */
+-(NSArray <MPSNNGradientFilterNode*> * __nonnull) gradientFiltersWithSource: (MPSNNImageNode* __nonnull) gradientImage;
+
 @end
 
 /*! @class MPSNNGradientFilterNode
@@ -311,7 +346,10 @@
 MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), tvos(11.3))
 @interface MPSNNGradientFilterNode : MPSNNFilterNode
 
--(MPSNNGradientFilterNode*__nonnull) gradientFilterWithSources: (MPSNNImageNode*__nonnull) sourceGradient NS_UNAVAILABLE;
+-(MPSNNGradientFilterNode*__nonnull) gradientFilterWithSources: (NSArray<MPSNNImageNode*> * __nonnull) sourceGradient NS_UNAVAILABLE;
+-(NSArray <MPSNNGradientFilterNode*> * __nonnull) gradientFiltersWithSources: (NSArray<MPSNNImageNode*> * __nonnull) sourceGradient NS_UNAVAILABLE;
+-(MPSNNGradientFilterNode*__nonnull) gradientFilterWithSource: (MPSNNImageNode*__nonnull) sourceGradient NS_UNAVAILABLE;
+-(NSArray <MPSNNGradientFilterNode*> * __nonnull) gradientFiltersWithSource: (MPSNNImageNode*__nonnull) sourceGradient NS_UNAVAILABLE;
 
 @end
 
@@ -606,7 +644,7 @@
 @end
 
 MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), tvos(11.3))
-@interface MPSCNNConvolutionGradientNode : MPSNNGradientFilterNode
+@interface MPSCNNConvolutionGradientNode : MPSNNGradientFilterNode <MPSNNTrainableNode>
 /*! @abstract   A node to represent the gradient calculation for convolution training.
  *  @param sourceGradient   The input gradient from the 'downstream' gradient filter. Often
  *                          that is a neuron gradient filter node.
@@ -614,12 +652,13 @@
  *  @param gradientState    The gradient state from the forward convolution
  *  @param weights          The data source from the forward convolution. It may not contain
  *                          an integrated neuron. Similary, any normalization should be
- *                          broken out into a separate node.
+ *                          broken out into a separate node. Pass nil to use the weights
+ *                          from the forward convolution pass.
  *  @return  A MPSCNNConvolutionGradientNode    */
 +(nonnull instancetype) nodeWithSourceGradient: (MPSNNImageNode*__nonnull) sourceGradient
                                    sourceImage: (MPSNNImageNode*__nonnull) sourceImage
                       convolutionGradientState: (MPSCNNConvolutionGradientStateNode*__nonnull) gradientState
-                                       weights: (nonnull id <MPSCNNConvolutionDataSource>) weights;
+                                       weights: (nullable id <MPSCNNConvolutionDataSource>) weights;
 
 /*! @abstract   A node to represent the gradient calculation for convolution training.
  *  @param sourceGradient   The input gradient from the 'downstream' gradient filter. Often
@@ -628,12 +667,13 @@
  *  @param gradientState    The gradient state from the forward convolution
  *  @param weights          The data source from the forward convolution. It may not contain
  *                          an integrated neuron. Similary, any normalization should be
- *                          broken out into a separate node.
+ *                          broken out into a separate node. Pass nil to use the weights
+ *                          from the forward convolution pass.
  *  @return  A MPSCNNConvolutionGradientNode    */
 -(nonnull instancetype) initWithSourceGradient: (MPSNNImageNode*__nonnull) sourceGradient
                                    sourceImage: (MPSNNImageNode*__nonnull) sourceImage
                       convolutionGradientState: (MPSCNNConvolutionGradientStateNode*__nonnull) gradientState
-                                       weights: (nonnull id <MPSCNNConvolutionDataSource>) weights;
+                                       weights: (nullable id <MPSCNNConvolutionDataSource>) weights;
 @end
 
 #pragma mark -
@@ -1584,7 +1624,7 @@
 @end
 
 MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), tvos(11.3))
-@interface MPSCNNInstanceNormalizationGradientNode : MPSNNGradientFilterNode
+@interface MPSCNNInstanceNormalizationGradientNode : MPSNNGradientFilterNode <MPSNNTrainableNode>
 
 +(nonnull instancetype) nodeWithSourceGradient: (MPSNNImageNode*__nonnull) sourceGradient
                                    sourceImage: (MPSNNImageNode*__nonnull) sourceImage
@@ -1597,9 +1637,36 @@
 
 @protocol MPSCNNBatchNormalizationDataSource;
 
+/*! @class MPSCNNBatchNormalizationNode
+ *  @abstract   A node representing batch normalization for inference or training
+ *  @discussion Batch normalization operates differently for inference and training.
+ *              For inference, the normalization is done according to a static statistical
+ *              representation of data saved during training. For training, this representation
+ *              is ever evolving.  In the low level MPS batch normalization interface,
+ *              during training, the batch normalization is broken up into two steps:
+ *              calculation of the statistical representation of input data, followed
+ *              by normalization once the statistics are known for the entire batch.
+ *              These are MPSCNNBatchNormalizationStatistics and MPSCNNBatchNormalization,
+ *              respectively.
+ *
+ *              When this node appears in a graph and is not required to produce a
+ *              MPSCNNBatchNormalizationState -- that is, MPSCNNBatchNormalizationNode.resultState
+ *              is not used within the graph -- then it operates in inference mode
+ *              and new batch-only statistics are not calculated. When this state node
+ *              is consumed, then the node is assumed to be in training mode and
+ *              new statistics will be calculated and written to the MPSCNNBatchNormalizationState
+ *              and passed along to the MPSCNNBatchNormalizationGradient and
+ *              MPSCNNBatchNormalizationStatisticsGradient as necessary. This should
+ *              allow you to construct an identical sequence of nodes for inference
+ *              and training and expect the to right thing happen.
+ */
 MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), tvos(11.3))
 @interface MPSCNNBatchNormalizationNode : MPSNNFilterNode
 
+/*! @abstract Options controlling how batch normalization is calculated
+ *  @discussion     Default: MPSCNNBatchNormalizationFlagsDefault */
+@property (readwrite, nonatomic)  MPSCNNBatchNormalizationFlags   flags;
+
 +(nonnull instancetype) nodeWithSource: (MPSNNImageNode * __nonnull) source
                             dataSource: (nonnull id <MPSCNNBatchNormalizationDataSource>) dataSource;
 
@@ -1608,6 +1675,24 @@
 
 @end
 
+/*! @class MPSCNNBatchNormalizationGradientNode
+ *  @abstract   A node representing batch normalization gradient for training
+ *  @discussion This filter encapsulates the MPSCNNBatchNormalizationStatisticsGradient
+ *              and MPSCNNBatchNormalizationGradient low level filters as a single
+ *              node. They will be called in sequence: statistics gradient until the
+ *              batch is complete, then batch normalization gradient on the result.
+ */
+MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), tvos(11.3))
+@interface MPSCNNBatchNormalizationGradientNode : MPSNNGradientFilterNode <MPSNNTrainableNode>
++(nonnull instancetype) nodeWithSourceGradient: (MPSNNImageNode*__nonnull) sourceGradient
+                                   sourceImage: (MPSNNImageNode*__nonnull) sourceImage
+                                 gradientState: (MPSNNGradientStateNode*__nonnull) gradientState;
+
+-(nonnull instancetype) initWithSourceGradient: (MPSNNImageNode*__nonnull) sourceGradient
+                                   sourceImage: (MPSNNImageNode*__nonnull) sourceImage
+                                 gradientState: (MPSNNGradientStateNode*__nonnull) gradientState;
+@end
+
 #pragma mark -
 #pragma mark Image resizing
 @protocol MPSImageTransformProvider  <NSSecureCoding, NSObject>
@@ -1671,7 +1756,7 @@
 
 
 #pragma mark -
-#pragma mark Basic Arithmetic
+#pragma mark Arithmetic
 
 MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(11.0), tvos(11.0))
 /*! @abstract virtual base class for basic arithmetic nodes */
@@ -1697,6 +1782,28 @@
 -(nonnull instancetype) initWithLeftSource: (MPSNNImageNode * __nonnull) left
                                rightSource: (MPSNNImageNode * __nonnull) right;
 
+-(nonnull Class) gradientClass;
+
+-(MPSNNGradientFilterNode*__nonnull) gradientFilterWithSources:(NSArray<MPSNNImageNode *> * __nonnull) gradientImages NS_UNAVAILABLE;
+
+/*! @abstract create new arithmetic gradient nodes
+ *  @discussion Create two new arithmetic gradient nodes - one that computes the gradient for the primary
+ *  source image and one that computes the gradient for the secondary sourcefrom the inference pass.
+ */
+-(NSArray <MPSNNGradientFilterNode*> * __nonnull) gradientFiltersWithSources: (NSArray<MPSNNImageNode*> * __nonnull) gradientImages MPS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), tvos(11.3));
+
+@property (readwrite, nonatomic) float primaryScale;
+@property (readwrite, nonatomic) float secondaryScale;
+@property (readwrite, nonatomic) float bias;
+@property (readwrite, nonatomic) NSUInteger primaryStrideInPixelsX;
+@property (readwrite, nonatomic) NSUInteger primaryStrideInPixelsY;
+@property (readwrite, nonatomic) NSUInteger primaryStrideInFeatureChannels;
+@property (readwrite, nonatomic) NSUInteger secondaryStrideInPixelsX;
+@property (readwrite, nonatomic) NSUInteger secondaryStrideInPixelsY;
+@property (readwrite, nonatomic) NSUInteger secondaryStrideInFeatureChannels;
+@property (readwrite, nonatomic) float minimumValue;
+@property (readwrite, nonatomic) float maximumValue;
+
 @end
 
 MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(11.0), tvos(11.0))
@@ -1720,6 +1827,83 @@
 @end
 
 #pragma mark -
+#pragma mark Arithmetic Gradient
+
+MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), tvos(11.3))
+@interface MPSNNArithmeticGradientNode : MPSNNGradientFilterNode
+/*! @abstract create a new arithmetic gradient node
+ *  @discussion See also -[MPSCNNNeuronNode gradientFilterNodesWithSources:]
+ *              for an easier way to do this.
+ *  @param      sourceGradient          The input gradient from the 'downstream' gradient filter.
+ *  @param      sourceImage             The source input image from the forward pass (primary or secondary).
+ *  @param      gradientState           The gradient state produced by the concatenation filter, consumed by this filter.
+ */
++(nonnull instancetype) nodeWithSourceGradient: (MPSNNImageNode*__nonnull) sourceGradient
+                                   sourceImage: (MPSNNImageNode*__nonnull) sourceImage
+                                 gradientState: (MPSNNBinaryGradientStateNode*__nonnull) gradientState;
+
+/*! @abstract create a new arithmetic gradient node
+ *  @discussion See also -[MPSCNNNeuronNode gradientFilterNodesWithSources:]
+ *              for an easier way to do this.
+ *  @param      sourceGradient          The input gradient from the 'downstream' gradient filter.
+ *  @param      sourceImage             The source input image from the forward pass (primary or secondary).
+ *  @param      gradientState           The gradient state produced by the concatenation filter, consumed by this filter.
+ */
+-(nonnull instancetype) initWithSourceGradient: (MPSNNImageNode*__nonnull) sourceGradient
+                                   sourceImage: (MPSNNImageNode*__nonnull) sourceImage
+                                 gradientState: (MPSNNBinaryGradientStateNode*__nonnull) gradientState;
+
+/*! @abstract create a new arithmetic gradient node
+ *  @discussion See also -[MPSCNNNeuronNode gradientFilterNodesWithSources:]
+ *              for an easier way to do this.
+ *  @param      gradientImages          The input gradient from the 'downstream' gradient filter and the source input image
+ *                                      from the forward pass (primary or secondary).
+ *  @param      filter                  The matching filter node from the forward pass.
+ *  @param      isSecondarySourceFilter The isSecondarySourceFilter property is used to indicate whether the arithmetic
+ *                                      gradient filter is operating on the primary or secondary source image from the
+ *                                      forward pass.
+ */
+-(nonnull instancetype) initWithGradientImages: (NSArray<MPSNNImageNode *> *__nonnull)gradientImages
+                                 forwardFilter: (MPSNNFilterNode *__nonnull)filter
+                       isSecondarySourceFilter: (bool) isSecondarySourceFilter;
+
+@property (readwrite, nonatomic) float primaryScale;
+@property (readwrite, nonatomic) float secondaryScale;
+@property (readwrite, nonatomic) float bias;
+@property (readwrite, nonatomic) NSUInteger secondaryStrideInPixelsX;
+@property (readwrite, nonatomic) NSUInteger secondaryStrideInPixelsY;
+@property (readwrite, nonatomic) NSUInteger secondaryStrideInFeatureChannels;
+@property (readwrite, nonatomic) float minimumValue;
+@property (readwrite, nonatomic) float maximumValue;
+@property (readwrite, nonatomic) bool isSecondarySourceFilter;
+
+@end
+
+MPS_CLASS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), tvos(11.3))
+/*! @abstract returns gradient for either primary or secondary source image from the inference pass.
+ *  Use the isSecondarySourceFilter property to indicate whether this filter is computing the gradient
+ *  for the primary or secondary source image from the inference pass.
+ */
+@interface MPSNNAdditionGradientNode : MPSNNArithmeticGradientNode
+@end
+
+MPS_CLASS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), tvos(11.3))
+/*! @abstract returns gradient for either primary or secondary source image from the inference pass.
+ *  Use the isSecondarySourceFilter property to indicate whether this filter is computing the gradient
+ *  for the primary or secondary source image from the inference pass.
+ */
+@interface MPSNNSubtractionGradientNode : MPSNNArithmeticGradientNode
+@end
+
+MPS_CLASS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), tvos(11.3))
+/*! @abstract returns gradient for either primary or secondary source image from the inference pass.
+ *  Use the isSecondarySourceFilter property to indicate whether this filter is computing the gradient
+ *  for the primary or secondary source image from the inference pass.
+ */
+@interface MPSNNMultiplicationGradientNode : MPSNNArithmeticGradientNode
+@end
+
+#pragma mark -
 #pragma mark Dropout
 
 MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), tvos(11.3))
@@ -1892,9 +2076,13 @@
  */
 -(nonnull instancetype) initWithSources: (NSArray <MPSNNImageNode *> * __nonnull) sourceNodes;
 
+
+/*! @abstract Concatenation returns multiple gradient filters. Use -gradientFiltersWithSources: instead. */
+-(MPSNNGradientFilterNode*__nonnull) gradientFilterWithSources: (NSArray<MPSNNImageNode*> * __nonnull) gradientImages NS_UNAVAILABLE;
+
 @end
 
-MPS_CLASS_AVAILABLE_STARTING( macos(10.13.4))
+MPS_CLASS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), tvos(11.3))
 /*! @class MPSNNConcatenationGradientNode
  *  @abstract  A MPSNNSlice filter that operates as the conjugate computation for concatentation operators during training
  *  @discussion As concatenation is formally just a copy and not a computation, there isn't a lot of arithmetic for
diff -ruN /Applications/Xcode93-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSNeuralNetworkTypes.h /Applications/Xcode93-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSNeuralNetworkTypes.h
--- /Applications/Xcode93-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSNeuralNetworkTypes.h	2018-01-27 02:21:17.000000000 -0500
+++ /Applications/Xcode93-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSNeuralNetworkTypes.h	2018-02-08 20:23:23.000000000 -0500
@@ -118,6 +118,58 @@
         
 };
 
+/*! @enum       MPSNNTrainingStyle
+ *  @abstract   Options that control how the MPSNNGraph nodes are trained
+ *  @discussion Nodes tha are trainable conform to the MPSNNTrainableNode protocol.
+ *              This adds a MPSNNTrainingStyle property to the node that may be used
+ *              to influence when and where the neural network training paramers such as
+ *              convolution weights are updated. */
+#if defined(DOXYGEN)
+typedef enum MPSNNTrainingStyle
+#else
+typedef NS_OPTIONS(NSUInteger, MPSNNTrainingStyle)
+#endif
+{
+    /*! Do not train this node, for example in transfer learning */
+    MPSNNTrainingStyleUpdateDeviceNone  MPS_ENUM_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), tvos(11.3))  MPS_SWIFT_NAME(UpdateDeviceNone) = 0,
+
+    /*! The weight update pass will be called in a command buffer completion callback, with a nil command buffer */
+    MPSNNTrainingStyleUpdateDeviceCPU   MPS_ENUM_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), tvos(11.3)) = 1,
+
+    /*! The weight update pass will be called immediately after the gradient pass is encoded, with a nonnull command buffer */
+    MPSNNTrainingStyleUpdateDeviceGPU   MPS_ENUM_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), tvos(11.3)) = 2,
+}
+#if defined(DOXYGEN)
+MPSNNTrainingStyle
+#endif
+;
+
+#if defined(DOXYGEN)
+    typedef enum MPSCNNBatchNormalizationFlags
+#else
+    typedef NS_OPTIONS(NSUInteger, MPSCNNBatchNormalizationFlags)
+#endif
+    {
+        /*! Default Settings */
+        MPSCNNBatchNormalizationFlagsDefault  MPS_ENUM_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), tvos(11.3))  MPS_SWIFT_NAME(Default) = 0,
+        
+        /*! Statistics are calculated if another node consumes the gradient node (training). The data source is used otherwise. */
+        MPSCNNBatchNormalizationFlagsCalculateStatisticsAutomatic   MPS_ENUM_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), tvos(11.3)) MPS_SWIFT_NAME(CalculateStatisticsAutomatic) = MPSCNNBatchNormalizationFlagsDefault,
+
+        /*! Statistics are calculated always */
+        MPSCNNBatchNormalizationFlagsCalculateStatisticsAlways      MPS_ENUM_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), tvos(11.3)) = 1,
+
+        /*! Statistics are never calculated. Predefined values from the data source are used instead */
+        MPSCNNBatchNormalizationFlagsCalculateStatisticsNever       MPS_ENUM_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), tvos(11.3)) = 2,
+
+        /*! Bits used for  MPSCNNBatchNormalizationFlagsCalculateStatistics*/
+        MPSCNNBatchNormalizationFlagsCalculateStatisticsMask        MPS_ENUM_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), tvos(11.3)) = 3,
+    }
+#if defined(DOXYGEN)
+    MPSCNNBatchNormalizationFlags
+#endif
+    ;
+
     
 /*! @enum       MPSNNPaddingMethod
  *  @abstract   How to pad MPSNNGraph image nodes

```