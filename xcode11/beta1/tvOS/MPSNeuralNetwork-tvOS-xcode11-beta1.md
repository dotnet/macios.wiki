#MPSNeuralNetwork.framework

``` diff
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSCNNBatchNormalization.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSCNNBatchNormalization.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSCNNBatchNormalization.h	2018-09-15 03:38:49.000000000 -0400
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSCNNBatchNormalization.h	2019-06-01 16:49:33.000000000 -0400
@@ -31,7 +31,7 @@
  *              underlying resources.  Use [MPSCNNBatchNormalizationStatistics resultStateForSourceImages:]
  *              or [MPSCNNBatchNormalizationStatistics temporaryResultStateForCommandBuffer:sourceImages:].
  */
-MPS_CLASS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), tvos(11.3))
+MPS_CLASS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3))
 @interface MPSCNNBatchNormalizationState : MPSNNGradientState
 
 @property (readonly, nonnull, retain, nonatomic) MPSCNNBatchNormalization * batchNormalization;
@@ -99,7 +99,7 @@
  *  @description A state which contains mean and variance terms used to apply a
  *               normalization in a MPSCNNBatchNormalization operation.
  */
-MPS_CLASS_AVAILABLE_STARTING(macos(10.14), ios(12.0), tvos(12.0))
+MPS_CLASS_AVAILABLE_STARTING(macos(10.14), ios(12.0), uikitformac(13.0), tvos(12.0))
 @interface MPSCNNNormalizationMeanAndVarianceState : MPSState
 
 /*! @property   mean
@@ -147,7 +147,7 @@
  *              instance of MPSCNNBatchNormalizationState uses to initialize the
  *              scale factors, bias terms, and batch statistics.
  */
-MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), tvos(11.3))
+MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3))
 @protocol MPSCNNBatchNormalizationDataSource <NSObject, NSCopying>
 
 @required
@@ -226,7 +226,7 @@
      */
     -(MPSCNNNormalizationMeanAndVarianceState * __nullable) updateMeanAndVarianceWithCommandBuffer: (nonnull id<MTLCommandBuffer>) commandBuffer
                                                                             batchNormalizationState: (MPSCNNBatchNormalizationState* __nonnull) batchNormalizationState
-    MPS_AVAILABLE_STARTING(macos(10.14), ios(12.0), tvos(12.0));
+    MPS_AVAILABLE_STARTING(macos(10.14), ios(12.0), uikitformac(13.0), tvos(12.0));
     
     /*! @abstract       Compute new gamma and beta values using current values and gradients contained within a
      *                  MPSCNNBatchNormalizationState.  Perform the update using the CPU.
@@ -246,7 +246,7 @@
      *  @return         A boolean value indicating if the update was performed.
      */
     -(BOOL) updateMeanAndVarianceWithBatchNormalizationState: (MPSCNNBatchNormalizationState* __nonnull) batchNormalizationState
-    MPS_AVAILABLE_STARTING(macos(10.14), ios(12.0), tvos(12.0));
+    MPS_AVAILABLE_STARTING(macos(10.14), ios(12.0), uikitformac(13.0), tvos(12.0));
     
     /*! @abstract       An optional tiny number to use to maintain numerical stability.
      *  @discussion     output_image = (input_image - mean[c]) * gamma[c] / sqrt(variance[c] + epsilon) + beta[c];
@@ -274,7 +274,7 @@
      *  @result     A pointer to a copy of this data source.
      */
     - (nonnull instancetype) copyWithZone:(nullable NSZone *)zone
-                                   device:(nullable id <MTLDevice>) device MPS_AVAILABLE_STARTING(macos(10.14), ios(12.0), tvos(12.0));
+                                   device:(nullable id <MTLDevice>) device MPS_AVAILABLE_STARTING(macos(10.14), ios(12.0), uikitformac(13.0), tvos(12.0));
     
 @end    // MPSCNNBatchNormalizationDataSource
     
@@ -291,7 +291,7 @@
  *                  out(:,:,c,:) = output_image;
  *              }
  */
-MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), tvos(11.3))
+MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3))
 @interface  MPSCNNBatchNormalization : MPSCNNKernel
 
 /*! @property   numberOfFeatureChannels
@@ -334,7 +334,7 @@
 -(nonnull instancetype) initWithDevice: (nonnull id <MTLDevice>) device
                             dataSource: (nonnull id <MPSCNNBatchNormalizationDataSource>) dataSource
                  fusedNeuronDescriptor: (MPSNNNeuronDescriptor* __nullable) fusedNeuronDescriptor NS_DESIGNATED_INITIALIZER
-MPS_AVAILABLE_STARTING(macos(10.14), ios(12.0), tvos(12.0));
+MPS_AVAILABLE_STARTING(macos(10.14), ios(12.0), uikitformac(13.0), tvos(12.0));
 
 /*!
  * Use initWithDevice:dataSource instead
@@ -443,17 +443,17 @@
  */
 -(void) reloadDataSource: (__nonnull id<MPSCNNBatchNormalizationDataSource>) dataSource
 MPS_AVAILABLE_STARTING_BUT_DEPRECATED( "Please use -reloadGammaAndBetaFromDataSource and/or -relaodMeanAndVarianceFromDataSource instead.",
-                                      macos(10.13.4, 10.14), ios(11.3,12.0), tvos(11.3, 12.0));
+                                      macos(10.13.4, 10.14), ios(11.3,12.0), tvos(11.3, 12.0))  MPS_UNAVAILABLE(uikitformac);
 
 /*!
  *  @abstract   Reinitialize the filter's gamma and beta values using the data source provided at kernel initialization.
  */
--(void) reloadGammaAndBetaFromDataSource MPS_AVAILABLE_STARTING(macos(10.14), ios(12.0), tvos(12.0));
+-(void) reloadGammaAndBetaFromDataSource MPS_AVAILABLE_STARTING(macos(10.14), ios(12.0), uikitformac(13.0), tvos(12.0));
 
 /*!
  *  @abstract   Reinitialize the filter's mean and variance values using the data source provided at kernel initialization.
  */
--(void) reloadMeanAndVarianceFromDataSource MPS_AVAILABLE_STARTING(macos(10.14), ios(12.0), tvos(12.0));
+-(void) reloadMeanAndVarianceFromDataSource MPS_AVAILABLE_STARTING(macos(10.14), ios(12.0), uikitformac(13.0), tvos(12.0));
 
 /*!
  *  @abstract   Reload data using new gamma and beta terms contained within an
@@ -478,7 +478,7 @@
  */
 -(void) reloadMeanAndVarianceWithCommandBuffer: (__nonnull id<MTLCommandBuffer>) commandBuffer
                           meanAndVarianceState: (MPSCNNNormalizationMeanAndVarianceState* __nonnull) meanAndVarianceState
- MPS_AVAILABLE_STARTING(macos(10.14), ios(12.0), tvos(12.0));
+ MPS_AVAILABLE_STARTING(macos(10.14), ios(12.0), uikitformac(13.0), tvos(12.0));
 @end    // MPSCNNBatchNormalization
     
 /*!
@@ -490,7 +490,7 @@
  *              multiple images to accumulate all the statistics necessary to perform
  *              a batch normalization as described in  https://arxiv.org/pdf/1502.03167v3.pdf.
  */
-MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), tvos(11.3))
+MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3))
 @interface  MPSCNNBatchNormalizationStatistics : MPSCNNKernel
 
 /*!
@@ -566,7 +566,7 @@
  *              terms used to compute the batch normalization.
  *
  */
-MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), tvos(11.3))
+MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3))
 @interface  MPSCNNBatchNormalizationGradient : MPSCNNGradientKernel
 /*!
  *  @abstract   Initializes a batch normalization gradient kernel using a device and neuron descriptor.
@@ -581,7 +581,7 @@
  */
 -(nonnull instancetype) initWithDevice: (nonnull id <MTLDevice>) device
                  fusedNeuronDescriptor: (MPSNNNeuronDescriptor* __nullable) fusedNeuronDescriptor NS_DESIGNATED_INITIALIZER
-MPS_AVAILABLE_STARTING(macos(10.14), ios(12.0), tvos(12.0));
+MPS_AVAILABLE_STARTING(macos(10.14), ios(12.0), uikitformac(13.0), tvos(12.0));
 
 /*! @abstract NSSecureCoding compatability
  *  @discussion While the standard NSSecureCoding/NSCoding method
@@ -688,7 +688,7 @@
  *              with the gradient of the loss function with respect to the batch statistics and
  *              batch normalization weights used to perform a batch normalization.
  */
-MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), tvos(11.3))
+MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3))
 @interface  MPSCNNBatchNormalizationStatisticsGradient : MPSCNNGradientKernel
 /*!
  *  @abstract   Initializes a batch normalization statistics gradient kernel using a device and neuron descriptor.
@@ -702,7 +702,7 @@
  */
 -(nonnull instancetype) initWithDevice: (nonnull id <MTLDevice>) device
                  fusedNeuronDescriptor: (MPSNNNeuronDescriptor* __nullable) fusedNeuronDescriptor NS_DESIGNATED_INITIALIZER
-MPS_AVAILABLE_STARTING(macos(10.14), ios(12.0), tvos(12.0));
+MPS_AVAILABLE_STARTING(macos(10.14), ios(12.0), uikitformac(13.0), tvos(12.0));
 
 /*! @abstract NSSecureCoding compatability
  *  @discussion While the standard NSSecureCoding/NSCoding method
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSCNNConvolution.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSCNNConvolution.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSCNNConvolution.h	2018-10-16 01:39:15.000000000 -0400
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSCNNConvolution.h	2019-06-02 01:41:24.000000000 -0400
@@ -32,7 +32,7 @@
  *  @dependency This depends on Metal.framework
  *  @discussion The MPSCNNConvolutionDescriptor specifies a convolution descriptor
  */
-MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(10.0), tvos(10.0))
+MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(10.0), uikitformac(13.0), tvos(10.0))
 @interface MPSCNNConvolutionDescriptor : NSObject <NSSecureCoding, NSCopying>
 
 /*! @property   kernelWidth
@@ -124,7 +124,7 @@
  *              MPSCNNConvolution. If the neuron type changes after either is made, behavior is undefined.
  */
 @property(readwrite, nonatomic, retain) MPSNNNeuronDescriptor* __nonnull fusedNeuronDescriptor
-                                        MPS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), tvos(11.3));
+                                        MPS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3));
 
 /*! @property   neuron
  *  @abstract   MPSCNNNeuron filter to be applied as part of convolution. This is applied after BatchNormalization in the end.
@@ -136,17 +136,17 @@
         MPS_AVAILABLE_STARTING_BUT_DEPRECATED(  "A MPSCNNNeuron:MPSKernel is much too heavy an object to\n"
                                                 "represent what is a type code and two floats. It is deprecated.\n"
                                                 "Please set fusedNeuronDescriptor property instead.",
-                                                ios(10.0, 11.0), tvos(10.0, 11.0));
+                                                ios(10.0, 11.0), tvos(10.0, 11.0))  MPS_UNAVAILABLE(uikitformac);
 
 /*! @abstract <NSSecureCoding> support */
 @property (class, readonly) BOOL supportsSecureCoding
-            MPS_AVAILABLE_STARTING(macos(10.13), ios(11.0), tvos(11.0));
+            MPS_AVAILABLE_STARTING(macos(10.13), ios(11.0), uikitformac(13.0), tvos(11.0));
 /*! @abstract <NSSecureCoding> support */
 - (void)encodeWithCoder:(NSCoder *__nonnull)aCoder
-            MPS_AVAILABLE_STARTING(macos(10.13), ios(11.0), tvos(11.0));
+            MPS_AVAILABLE_STARTING(macos(10.13), ios(11.0), uikitformac(13.0), tvos(11.0));
 /*! @abstract <NSSecureCoding> support */
 - (nullable instancetype)initWithCoder:(NSCoder *__nonnull)aDecoder
-            MPS_AVAILABLE_STARTING(macos(10.13), ios(11.0), tvos(11.0)) NS_DESIGNATED_INITIALIZER;
+            MPS_AVAILABLE_STARTING(macos(10.13), ios(11.0), uikitformac(13.0), tvos(11.0)) NS_DESIGNATED_INITIALIZER;
 
 /*!
  *  @abstract   This method is deprecated. Please use neuronType, neuronParameterA and neuronParameterB properites to fuse
@@ -164,7 +164,7 @@
                                           outputFeatureChannels: (NSUInteger) outputFeatureChannels
                                                    neuronFilter: (const MPSCNNNeuron * __nullable) neuronFilter
     MPS_AVAILABLE_STARTING_BUT_DEPRECATED( "Please use neuronType, neuronParameterA and neuronParameterB properties instead.",
-                                            ios(10.0, 11.0), tvos(10.0, 11.0));
+                                            ios(10.0, 11.0), tvos(10.0, 11.0))  MPS_UNAVAILABLE(uikitformac);
 
 /*!
  *  @abstract   Creates a convolution descriptor.
@@ -178,7 +178,7 @@
                                                    kernelHeight: (NSUInteger) kernelHeight
                                            inputFeatureChannels: (NSUInteger) inputFeatureChannels
                                           outputFeatureChannels: (NSUInteger) outputFeatureChannels
-    MPS_AVAILABLE_STARTING(macos(10.13), ios(11.0), tvos(11.0) );
+    MPS_AVAILABLE_STARTING(macos(10.13), ios(11.0), uikitformac(13.0), tvos(11.0) );
 
 
 
@@ -241,7 +241,7 @@
                                                       gamma: (const float * __nullable) gamma
                                                        beta: (const float * __nullable) beta
                                                     epsilon: (const float) epsilon
-                                                                MPS_AVAILABLE_STARTING(macos(10.13), ios(11.0), tvos(11.0));
+                                                                MPS_AVAILABLE_STARTING(macos(10.13), ios(11.0), uikitformac(13.0), tvos(11.0));
 
 /*!
  *  @abstract   Adds a neuron activation function to convolution descriptor.
@@ -267,28 +267,28 @@
            parameterA: (float) parameterA
            parameterB: (float) parameterB
                                         MPS_AVAILABLE_STARTING_BUT_DEPRECATED( "set fusedNeuronDescriptor property instead",
-                                              macos(10.13, 10.13.4), ios(11.0, 11.3), tvos(11.0, 11.3) );
+                                              macos(10.13, 10.13.4), ios(11.0, 11.3), tvos(11.0, 11.3) )  MPS_UNAVAILABLE(uikitformac);
 
 /*!
  *  @abstract   Getter funtion for neuronType set using setNeuronType:parameterA:parameterB method
  */
 -(MPSCNNNeuronType) neuronType
                     MPS_AVAILABLE_STARTING_BUT_DEPRECATED( "use fusedNeuronDescriptor property instead",
-                                      macos(10.13, 10.13.4), ios(11.0, 11.3), tvos(11.0, 11.3) );
+                                      macos(10.13, 10.13.4), ios(11.0, 11.3), tvos(11.0, 11.3) )  MPS_UNAVAILABLE(uikitformac);
 
 /*!
  *  @abstract   Getter funtion for neuronType set using setNeuronType:parameterA:parameterB method
  */
 -(float) neuronParameterA
                     MPS_AVAILABLE_STARTING_BUT_DEPRECATED( "use fusedNeuronDescriptor property instead",
-                                      macos(10.13, 10.13.4), ios(11.0, 11.3), tvos(11.0, 11.3) );
+                                      macos(10.13, 10.13.4), ios(11.0, 11.3), tvos(11.0, 11.3) )  MPS_UNAVAILABLE(uikitformac);
 
 /*!
  *  @abstract   Getter funtion for neuronType set using setNeuronType:parameterA:parameterB method
  */
 -(float) neuronParameterB
                     MPS_AVAILABLE_STARTING_BUT_DEPRECATED( "use fusedNeuronDescriptor property instead",
-                                      macos(10.13, 10.13.4), ios(11.0, 11.3), tvos(11.0, 11.3) );
+                                      macos(10.13, 10.13.4), ios(11.0, 11.3), tvos(11.0, 11.3) )  MPS_UNAVAILABLE(uikitformac);
 
 /*!
  *  @abstract   Add per-channel neuron parameters A for PReLu neuron activation functions.
@@ -319,7 +319,7 @@
  */
 -(void) setNeuronToPReLUWithParametersA: (NSData* __nonnull) A
                             MPS_AVAILABLE_STARTING_BUT_DEPRECATED( "use fusedNeuronDescriptor property instead",
-                                      macos(10.13, 10.13.4), ios(11.0, 11.3), tvos(11.0, 11.3) );
+                                      macos(10.13, 10.13.4), ios(11.0, 11.3), tvos(11.0, 11.3))  MPS_UNAVAILABLE(uikitformac);
 
 @end    /* MPSCNNConvolutionDescriptor */
 
@@ -348,7 +348,7 @@
  *                   2) The destination MPSImage to encode call must have at least N/r^2 + destinationFeatureChannelOffset channels.
  *                   3) Number of feature channels in reshaped output image (N/r^2) can be any value when groups = 1 but must be multiple of 4 when groups > 1.
 */
-MPS_CLASS_AVAILABLE_STARTING(macos(10.13), ios(11.0), tvos(11.0))
+MPS_CLASS_AVAILABLE_STARTING(macos(10.13), ios(11.0), uikitformac(13.0), tvos(11.0))
 @interface MPSCNNSubPixelConvolutionDescriptor : MPSCNNConvolutionDescriptor
 
 /*! @property      subPixelScaleFactor
@@ -376,7 +376,7 @@
  *
  *                    Currently only channel multipler of 1 is supported i.e. inputFeatureChannels == outputFeatureChannels
  */
-MPS_CLASS_AVAILABLE_STARTING(macos(10.13), ios(11.0), tvos(11.0))
+MPS_CLASS_AVAILABLE_STARTING(macos(10.13), ios(11.0), uikitformac(13.0), tvos(11.0))
 @interface MPSCNNDepthWiseConvolutionDescriptor : MPSCNNConvolutionDescriptor
 
 /*! @property      channelMultiplier
@@ -402,9 +402,9 @@
     typedef NS_ENUM(uint32_t, MPSCNNWeightsQuantizationType)
 #endif
     {
-        MPSCNNWeightsQuantizationTypeNone           MPS_ENUM_AVAILABLE_STARTING( macos(10.14), ios(11.0), tvos(11.0)) MPS_SWIFT_NAME(none) = 0,
-        MPSCNNWeightsQuantizationTypeLinear         MPS_ENUM_AVAILABLE_STARTING( macos(10.14), ios(11.0), tvos(11.0)) MPS_SWIFT_NAME(none) = 1,
-        MPSCNNWeightsQuantizationTypeLookupTable    MPS_ENUM_AVAILABLE_STARTING( macos(10.14), ios(11.0), tvos(11.0)) MPS_SWIFT_NAME(none) = 2,
+        MPSCNNWeightsQuantizationTypeNone           MPS_ENUM_AVAILABLE_STARTING( macos(10.14), ios(11.0), uikitformac(13.0), tvos(11.0)) MPS_SWIFT_NAME(none) = 0,
+        MPSCNNWeightsQuantizationTypeLinear         MPS_ENUM_AVAILABLE_STARTING( macos(10.14), ios(11.0), uikitformac(13.0), tvos(11.0)) MPS_SWIFT_NAME(none) = 1,
+        MPSCNNWeightsQuantizationTypeLookupTable    MPS_ENUM_AVAILABLE_STARTING( macos(10.14), ios(11.0), uikitformac(13.0), tvos(11.0)) MPS_SWIFT_NAME(none) = 2,
     }
 #if defined(DOXYGEN)
     MPSCNNWeightsQuantizationType
@@ -418,7 +418,7 @@
  *  @class      MPSCNNConvolutionGradientState
  *  @discussion The MPSCNNConvolutionGradientState is returned by resultStateForSourceImage:sourceStates method on MPSCNNConvolution object.
  *              Note that resultStateForSourceImage:sourceStates:destinationImage creates the object on autoreleasepool.
- *              It will be consumed by MPSCNNConvolutionGradient. This used by MPSCNNConvolutionTranspose encode call
+ *              It will be consumed by MPSCNNConvolutionGradient. This is also used by MPSCNNConvolutionTranspose encode call
  *              that returns MPSImage on left hand side to correctly size the destination.
  *              Note that state objects are not usable across batches i.e. when batch is done you should nuke the state object and create
  *              new one for next batch.
@@ -461,7 +461,7 @@
  *                        will reload the weights from application's update kernel in dest on GPU without CPU side involvement.
  *
  */
-MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), tvos(11.3))
+MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3))
 @interface MPSCNNConvolutionGradientState : MPSNNGradientState <MPSImageSizeEncodingState>
 
 /*! @property   gradientForWeights
@@ -470,6 +470,8 @@
  *              the weights layout provided by data source i.e. it can be interpreted as 4D array
  *
  *                   gradientForWeights[outputFeatureChannels][kernelHeight][kernelWidth][inputFeatureChannels/groups]
+ *              For depthwise convolution it will be (since we only support channel multiplier of 1 currently)
+ *                   gradientForWeights[outputFeatureChannels][kernelHeight][kernelWidth]
  */
 @property (readonly, nonatomic) __nonnull id<MTLBuffer> gradientForWeights;
 
@@ -479,14 +481,50 @@
 @property (readonly, nonatomic) __nonnull id<MTLBuffer> gradientForBiases;
 
 /*! @property   convolution
- *  @abstract   The convolution filter that produced the state. */
-@property (readonly, nonatomic, retain, nonnull) MPSCNNConvolution * convolution;
+ *  @abstract   The convolution filter that produced the state.
+ *              For child MPSCNNConvolutionTrasposeGradientState object, convolution
+ *              below refers to MPSCNNConvolution object that produced MPSCNNConvolutionGradientState object
+ *              which was used to create MPSCNNConvolutionTransposeGradientState object. See resultStateForSourceImage:sourceStates
+ *              method of MPSCNNConvolutionTranspose below. It will be nil
+ *              if no MPSCNNConvolutionGradientState object was used to create MPSCNNConvolutionTransposeGradientObject.
+ */
+@property (readonly, nonatomic, retain, nullable) MPSCNNConvolution * convolution;
 
 @end
     
 typedef NSArray<MPSCNNConvolutionGradientState*>  MPSCNNConvolutionGradientStateBatch
-        MPS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), tvos(11.3));
+        MPS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3));
+
+@class MPSCNNConvolutionTranspose;
+/*!
+ *  @class      MPSCNNConvolutionTransposeGradientState
+ *  @discussion The MPSCNNConvolutionTransposeGradientState is returned by resultStateForSourceImage:sourceStates method on MPSCNNConvolutionTranspose object.
+ *              Note that resultStateForSourceImage:sourceStates:destinationImage creates the object on autoreleasepool.
+ *              It will be consumed by MPSCNNConvolutionTransposeGradient. It contains reference to MPSCNNConvolutionGradientState object that connects
+ *              MPSCNNConvolution and its corresponding MPSCNNConvolutionTranspose in forward pass of autoencoder. In an autoencoder forward pass, MPSCNNConvolutionGradientState is produced
+ *              by MPSCNNConvolution object and is used by corresponding MPSCNNConvolutionTraspose of forward pass that "undo" the corresponding MPSCNNConvolution. It is used to correctly size
+ *              destination image that is returned on left hand side by encode call MPSCNNConvolutionTranspose as well as automatically set kernelOffsetX/Y on MPSCNNConvolutionTranspose using
+ *              the offset and other properties of corresponding MPSCNNConvolution object. During training, same MPSCNNConvolutionGradientState object will be consumed by MPSCNNConvolutionGradient
+ *              object and the MPSCNNConvolutionTransposeGradientState produced by MPSCNNConvolutionTranspose's resultStateForSourceImage:sourceStates:destinationImage will be consumed by
+ *              MPSCNNConvolutionTransposeGradient object
+ *
+ *              Note that state objects are not usable across batches i.e. when batch is done you should nuke the state object and create
+ *              new one for next batch.
+ *              Weights update process for MPSCNNConvolutionTranspose is same as explained above for MPSCNNConvolution. See comments for MPSCNNConvolutionGradientState.
+ *
+ */
+MPS_CLASS_AVAILABLE_STARTING(macos(10.15.0), ios(13.0), uikitformac(13.0), tvos(13.0))
+@interface MPSCNNConvolutionTransposeGradientState : MPSCNNConvolutionGradientState
 
+/*! @property   convolutionTranspose
+ *  @abstract   The convolutionTranspose filter that produced the state. */
+@property (readonly, nonatomic, retain, nonnull) MPSCNNConvolutionTranspose * convolutionTranspose;
+
+@end
+    
+typedef NSArray<MPSCNNConvolutionTransposeGradientState*>  MPSCNNConvolutionTransposeGradientStateBatch
+                                MPS_AVAILABLE_STARTING(macos(10.15.0), ios(13.0), uikitformac(13.0), tvos(13.0));
+    
 /*!
  *  @class      MPSCNNConvolutionWeightsAndBiasesState
  *  @discussion The MPSCNNConvolutionWeightsAndBiasesState is returned by exportWeightsAndBiasesWithCommandBuffer: method on MPSCNNConvolution object.
@@ -496,7 +534,7 @@
  *              MTLBuffer. If application does not want to keep a copy of weights/biases, it can call [MPSCNNConvolution exportWeightsAndBiasesWithCommandBuffer:] to get
  *              the current weights from convolution itself, do the updated and call reloadWithCommandBuffer.
  */
-MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), tvos(11.3))
+MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3))
 @interface MPSCNNConvolutionWeightsAndBiasesState : MPSState
 
 /*! @property   weights
@@ -505,6 +543,8 @@
  *              the weights layout provided by data source i.e. it can be interpreted as 4D array
  *
  *                   weights[outputFeatureChannels][kernelHeight][kernelWidth][inputFeatureChannels/groups]
+ *              for regular convolution. For depthwise convolution
+ *                   weights[outputFeatureChannels][kernelHeight][kernelWidth] as we currently only support channel multiplier of 1.
  */
 @property (readonly, nonatomic) __nonnull id<MTLBuffer> weights;
 
@@ -524,7 +564,6 @@
 
 @end
     
-    
 /*! @protocol   MPSCNNConvolutionDataSource
  *  @abstract   Provides convolution filter weights and bias terms
  *  @discussion The MPSCNNConvolutionDataSource protocol declares the methods that an
@@ -683,7 +722,7 @@
     -(MPSCNNConvolutionWeightsAndBiasesState* __nullable) updateWithCommandBuffer: (__nonnull id<MTLCommandBuffer>) commandBuffer
                                                                     gradientState: (MPSCNNConvolutionGradientState* __nonnull) gradientState
                                                                       sourceState: (MPSCNNConvolutionWeightsAndBiasesState* __nonnull) sourceState
-                                                                                        MPS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), tvos(11.3));
+                                                                                        MPS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3));
     
     /*! @abstract   Callback for the MPSNNGraph to update the convolution weights on CPU.
      *                               MPSCNNConvolutionGradientNode.MPSNNTrainingStyle controls where you want your update
@@ -700,8 +739,8 @@
      */
     - (BOOL) updateWithGradientState: (MPSCNNConvolutionGradientState* __nonnull) gradientState
                          sourceState: (MPSCNNConvolutionWeightsAndBiasesState* __nonnull) sourceState
-                                         MPS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), tvos(11.3));
-
+                                         MPS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3));
+    
     /*! @abstract  When copyWithZone:device on convolution is called, data source copyWithZone:device
      *             will be called if data source object responds to this selector. If not, copyWithZone:
      *             will be called if data source responds to it. Otherwise, it is simply retained.
@@ -712,7 +751,7 @@
      */
 
     -(nonnull instancetype) copyWithZone: (nullable NSZone*) zone
-                                  device: (nullable id <MTLDevice>) device MPS_AVAILABLE_STARTING(macos(10.14), ios(12.0), tvos(12.0));
+                                  device: (nullable id <MTLDevice>) device MPS_AVAILABLE_STARTING(macos(10.14), ios(12.0), uikitformac(13.0), tvos(12.0));
 
 
 @end
@@ -726,7 +765,7 @@
  *  @discussion The MPSCNNConvolution specifies a convolution.
  *              The MPSCNNConvolution convolves the input image with a set of filters, each producing one feature map in the output image.
  */
-MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(10.0), tvos(10.0))
+MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(10.0), uikitformac(13.0), tvos(10.0))
 @interface  MPSCNNConvolution : MPSCNNKernel
 
 /*! @property   inputFeatureChannels
@@ -760,36 +799,36 @@
  */
 @property(readonly, nonatomic) const MPSCNNNeuron * __nullable  neuron
     MPS_AVAILABLE_STARTING_BUT_DEPRECATED( "A MPSCNNNeuron is much too heavy for this purpose. Please set fusedNeuronDescriptor property of convolution descriptor instead.",
-                                            ios(10.0, 11.0), tvos(10.0, 11.0) );
+                                            ios(10.0, 11.0), tvos(10.0, 11.0) )  MPS_UNAVAILABLE(uikitformac);
 
 /*! @abstract   The type of neuron to append to the convolution
  *  @discussion Please see class description for a full list. Default is MPSCNNNeuronTypeNone. */
 @property   (readonly, nonatomic) MPSCNNNeuronType     neuronType
     MPS_AVAILABLE_STARTING_BUT_DEPRECATED( "Use fusedNeuronDesciptor instead.",
-                                        macos(10.13, 10.14), ios(10.0, 12.0), tvos(10.0, 12.0) );
+                                        macos(10.13, 10.14), ios(10.0, 12.0), tvos(10.0, 12.0))  MPS_UNAVAILABLE(uikitformac);
 
 /*! @abstract   Parameter "a" for the neuron.  Default: 1.0f
  *  @discussion Please see class description for interpretation of a. */
 @property   (readonly, nonatomic) float                neuronParameterA
     MPS_AVAILABLE_STARTING_BUT_DEPRECATED( "Use fusedNeuronDesciptor instead.",
-                                        macos(10.13, 10.14), ios(10.0, 12.0), tvos(10.0, 12.0) );
+                                        macos(10.13, 10.14), ios(10.0, 12.0), tvos(10.0, 12.0) )  MPS_UNAVAILABLE(uikitformac);
 
 /*! @abstract   Parameter "b" for the neuron.  Default: 1.0f
  *  @discussion Please see class description for interpretation of b. */
 @property   (readonly, nonatomic) float                neuronParameterB
     MPS_AVAILABLE_STARTING_BUT_DEPRECATED( "Use fusedNeuronDesciptor instead.",
-                                        macos(10.13, 10.14), ios(10.0, 12.0), tvos(10.0, 12.0) );
+                                        macos(10.13, 10.14), ios(10.0, 12.0), tvos(10.0, 12.0) )  MPS_UNAVAILABLE(uikitformac);
 
 /*! @abstract   Parameter "c" for the neuron.  Default: 1.0f
  *  @discussion Please see class description for interpretation of c. */
 @property   (readonly, nonatomic) float                neuronParameterC
     MPS_AVAILABLE_STARTING_BUT_DEPRECATED( "Use fusedNeuronDesciptor instead.",
-                                        macos(10.13, 10.14), ios(10.0, 12.0), tvos(10.0, 12.0) );
+                                        macos(10.13, 10.14), ios(10.0, 12.0), tvos(10.0, 12.0) )  MPS_UNAVAILABLE(uikitformac);
 
 /*! @abstract   Fused neuron descritor passed in convolution descriptor for fusion with convolution.
  *  @discussion Please see class description for interpretation of c. */
 @property (readonly, nonatomic) MPSNNNeuronDescriptor* __nullable fusedNeuronDescriptor
-                                MPS_CLASS_AVAILABLE_STARTING( macos(10.14), ios(12.0), tvos(12.0));
+                                MPS_CLASS_AVAILABLE_STARTING( macos(10.14), ios(12.0), uikitformac(13.0), tvos(12.0));
 
 /*! @abstract   Channel multiplier.
  *  @discussion For convolution created with MPSCNNDepthWiseConvolutionDescriptor, it is the number of
@@ -802,7 +841,7 @@
  *  @discussion  See MPSNeuralNetworkTypes.h for discussion. Default is MPSNNConvolutionAccumulatorPrecisionOptionFloat.
  */
 @property   (readwrite, nonatomic) MPSNNConvolutionAccumulatorPrecisionOption accumulatorPrecisionOption
-                                                                      MPS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), tvos(11.3));
+                                                                      MPS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3));
 
 /*!
  *  @abstract   Initializes a convolution kernel
@@ -816,7 +855,7 @@
  */
 -(nonnull instancetype) initWithDevice: (nonnull id <MTLDevice>) device
                                weights: (nonnull id <MPSCNNConvolutionDataSource>) weights NS_DESIGNATED_INITIALIZER
-                                        MPS_AVAILABLE_STARTING(macos(10.13), ios(11.0), tvos(11.0));
+                                        MPS_AVAILABLE_STARTING(macos(10.13), ios(11.0), uikitformac(13.0), tvos(11.0));
 
 /*!
  *  @abstract   Initializes a convolution kernel
@@ -842,7 +881,7 @@
                              biasTerms: (const float * __nullable) biasTerms
                                  flags: (MPSCNNConvolutionFlags) flags  NS_DESIGNATED_INITIALIZER
         MPS_AVAILABLE_STARTING_BUT_DEPRECATED( "Please use  -initWithDevice:convolutionDescriptor:weights: instead.",
-                                                ios(10.0, 11.0), tvos(10.0, 11.0) );
+                                                ios(10.0, 11.0), tvos(10.0, 11.0) )  MPS_UNAVAILABLE(uikitformac);
 
 /*! @abstract NSSecureCoding compatability
  *  @discussion While the standard NSSecureCoding/NSCoding method
@@ -856,7 +895,7 @@
  */
 -(nullable instancetype) initWithCoder:(NSCoder * __nonnull)aDecoder
                                 device:(nonnull id <MTLDevice>) device NS_DESIGNATED_INITIALIZER
-                                        MPS_AVAILABLE_STARTING(macos(10.13), ios(11.0), tvos(11.0));
+                                        MPS_AVAILABLE_STARTING(macos(10.13), ios(11.0), uikitformac(13.0), tvos(11.0));
 
 /*
  * Use initWithDevice:weights instead
@@ -876,38 +915,38 @@
                                                             sourceStates: (NSArray <MPSState *> *__nullable) sourceStates
                                                         destinationImage: (MPSImage *__nonnull) destinationImage
                                                                                 MPS_SWIFT_NAME( resultState(sourceImage:sourceStates:destinationImage:))
-                                                                                MPS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), tvos(11.3));
+                                                                                MPS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3));
 
 /* To be used with batch encode call. Since same state is used across entire batch, it will return copy of same state in returned NSArray*/
 -(MPSCNNConvolutionGradientStateBatch * __nullable) resultStateBatchForSourceImage: (MPSImageBatch * __nonnull) sourceImage
                                                                       sourceStates: (NSArray<MPSStateBatch *> * __nullable) sourceStates
                                                                   destinationImage:(MPSImageBatch * _Nonnull)destinationImage
                                                                     MPS_SWIFT_NAME( resultStateBatch(sourceImage:sourceStates:destinationImage:))
-                                                                    MPS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), tvos(11.3));
+                                                                    MPS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3));
 
 -(MPSCNNConvolutionGradientState * __nullable) temporaryResultStateForCommandBuffer: (nonnull id <MTLCommandBuffer>) commandBuffer
                                                                         sourceImage: (MPSImage *__nonnull) sourceImage
                                                                        sourceStates: (NSArray <MPSState *> *__nullable) sourceStates
                                                                    destinationImage: (MPSImage * __nonnull)destinationImage
-                                                                    MPS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), tvos(11.3))
+                                                                    MPS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3))
                                                                     MPS_SWIFT_NAME( temporaryResultState(commandBuffer:sourceImage:sourceStates:destinationImage:));
 
 -(MPSCNNConvolutionGradientStateBatch * __nullable) temporaryResultStateBatchForCommandBuffer: (nonnull id <MTLCommandBuffer>) commandBuffer
                                                                                   sourceImage: (MPSImageBatch *__nonnull) sourceImage
                                                                                  sourceStates: (NSArray <MPSStateBatch *> *__nullable) sourceStates
                                                                              destinationImage: (MPSImageBatch *__nonnull) destinationImage
-                                                                    MPS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), tvos(11.3))
+                                                                    MPS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3))
                                                                     MPS_SWIFT_NAME( temporaryResultStateBatch(commandBuffer:sourceImage:sourceStates:destinationImage:));
 
 /*! @abstract   CPU side reload. Reload the updated weights and biases from data provider into internal weights and bias buffers. Weights and biases
  *              gradients needed for update are obtained from MPSCNNConvolutionGradientState object. Data provider passed in init call is used for this purpose.
  */
 -(void) reloadWeightsAndBiasesFromDataSource
-            MPS_AVAILABLE_STARTING(macos(10.14), ios(12.0), tvos(12.0));
+            MPS_AVAILABLE_STARTING(macos(10.14), ios(12.0), uikitformac(13.0), tvos(12.0));
 
 /*! Deprecated. dataSource will be ignored. */
 -(void) reloadWeightsAndBiasesWithDataSource: (__nonnull id<MPSCNNConvolutionDataSource>) dataSource
-            MPS_AVAILABLE_STARTING_BUT_DEPRECATED("Please use -reloadWeightsAndBiasesFromDataSource instead. ", macos(10.13.4, 10.14), ios(11.3, 12.0), tvos(11.3, 12.0));
+            MPS_AVAILABLE_STARTING_BUT_DEPRECATED("Please use -reloadWeightsAndBiasesFromDataSource instead. ", macos(10.13.4, 10.14), ios(11.3, 12.0), tvos(11.3, 12.0))  MPS_UNAVAILABLE(uikitformac);
 
 
 /*! @abstract   GPU side reload. Reload the updated weights and biases from update buffer produced by application enqueued metal kernel into internal weights
@@ -921,7 +960,7 @@
  */
 -(void) reloadWeightsAndBiasesWithCommandBuffer: (__nonnull id<MTLCommandBuffer>) commandBuffer
                                           state: (MPSCNNConvolutionWeightsAndBiasesState* __nonnull) state
-                                    MPS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), tvos(11.3));
+                                    MPS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3));
 
 /*! @abstract   GPU side export. Enqueue a kernel to export current weights and biases stored in MPSCNNConvoltion's internal buffers into weights and biases MTLBuffer
  *              returned in MPSCNNConvolutionWeightsAndBiasesState.
@@ -933,7 +972,7 @@
  */
 - (MPSCNNConvolutionWeightsAndBiasesState* __nonnull) exportWeightsAndBiasesWithCommandBuffer: (__nonnull id<MTLCommandBuffer>) commandBuffer
                                                                     resultStateCanBeTemporary: (BOOL) resultStateCanBeTemporary
-                                                                     MPS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), tvos(11.3));
+                                                                     MPS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3));
 
 @end    /* MPSCNNConvolution */
     
@@ -948,13 +987,13 @@
 #endif
 {
     // Only compute gradient with respect to data
-    MPSCNNConvolutionGradientOptionGradientWithData              MPS_ENUM_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), tvos(11.3)) MPS_SWIFT_NAME(gradientWithData)           = 1U,
+    MPSCNNConvolutionGradientOptionGradientWithData              MPS_ENUM_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3)) MPS_SWIFT_NAME(gradientWithData)           = 1U,
     
     // Only compute gradient with respect to weights and bias
-    MPSCNNConvolutionGradientOptionGradientWithWeightsAndBias    MPS_ENUM_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), tvos(11.3)) MPS_SWIFT_NAME(gradientWithWeightsAndBias) = 2U,
+    MPSCNNConvolutionGradientOptionGradientWithWeightsAndBias    MPS_ENUM_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3)) MPS_SWIFT_NAME(gradientWithWeightsAndBias) = 2U,
     
     // Compute both gradients
-    MPSCNNConvolutionGradientOptionAll                           MPS_ENUM_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), tvos(11.3)) MPS_SWIFT_NAME(gradientWithWeightsAndBias) = MPSCNNConvolutionGradientOptionGradientWithData | MPSCNNConvolutionGradientOptionGradientWithWeightsAndBias
+    MPSCNNConvolutionGradientOptionAll                           MPS_ENUM_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3)) MPS_SWIFT_NAME(gradientWithWeightsAndBias) = MPSCNNConvolutionGradientOptionGradientWithData | MPSCNNConvolutionGradientOptionGradientWithWeightsAndBias
 };
     
 /*!
@@ -993,8 +1032,8 @@
  *              If I denotes the input image to corresponding MPSCNNConvolution in forward pass and E denoates the loss gradient from previous layer
  *              (normally neuron backward layer) in backward pass, gradient of E with respect to weights is
  *
- *              delta_E/delta_Wkpqc = sum_i sum_j [ E(i - primaryOffset.x,j - primaryOffset.y, k) * I( secondaryStrideInPixelX*i + secondaryOffset.x - secondaryDilationRateX*secondaryKernelWidth/2 + secondaryDilationRateX*p,
- *                                                                                                     secondaryStrideinPixelY*i + secondaryOffset.y - secondaryDilationRateY*secondaryKernelHeight/2 + secondaryDilationRateY*q, c) ]
+ *              delta_E/delta_Wkpqc = sum_i sum_j [ E(i, j, k) * I( secondaryStrideInPixelX*i + secondaryOffset.x + secondaryDilationRateX*p,
+ *                                                                  secondaryStrideinPixelY*i + secondaryOffset.y + secondaryDilationRateY*q, c) ]
  *
  *              where i goes over 0..W-1 and j goes over 0..H-1, (W,H) being width and height of E.
  *              p in [0, secondaryKernelWidth-1]
@@ -1004,7 +1043,7 @@
  *
  *              and gradient with respect to bias
  *
- *              delta_E/delta_bk = sum_i sum_j [ E(i - primaryOffset.x,j - primaryOffset.y, k) ]
+ *              delta_E/delta_bk = sum_i sum_j [ E(i, j, k) ]
  *
  *              These gradients with respect to weights and bias are returned as buffers in MPSCNNConvolutionGradientState object passed in the encode call.
  *              These are consumed by MPSCNNConvolution object's -updateWeightsAndBias:MPSCNNConvolutionGradientState* method for CPU side update and
@@ -1032,8 +1071,45 @@
  *
  *              Currently back propagation for gradients is only supported for regualar convolution and depthwise convolution. Back propagation
  *              sub-pixel convolution are not supported. So channelMultiplier and subPixelScaleFactor must be one.
+ *
+ *  Note on setting correct offsets
+ *  ===============================
+ *              If the forward convolution is called with
+ *                              offset = _offset; kernelWidth = kW; kernelHeight = kH; strideInPixelsX = sX; strideInPixelsY = sY;
+ *                              dilationRateX = dX; dilationRateY = dY;
+ *              thus dilated filter parameters are
+ *                              kW_Dilated = (kW - 1)*dX + 1; kH_Dilated = (kH - 1)*dY + 1;
+ *              Then the correct offset can be computed as follows.
+ *              Convoluton Gradient with Data
+ *              =============================
+ *                Convolution gradient with data of forward convolution with stride > 1 is essentially normal convoution with unit stride,
+ *                on an image that is formed by inserting strideInPixelsX-1 zeros in between each column and strideInPixelsY-1 zeros in between each
+ *                row of input gradient (output gradient of last layer) with kernel weights that are rotated by 180 degrees in spatial dimension (MPSCNNConvolutionGradient
+ *                does this rotation internally). primaryOffset property defines offset in original input gradient coordinate system. In order to
+ *                translate it in zero filled intermediate image coordinate system, kernelOffsetX and kernelOffsetY properties can be used as follows
+ *                       offsetInZeroFilledImageX = primaryOffset.x * primaryStrideInPixelsX + kernelOffsetX;
+ *                       offsetInZeroFilledImageY = primaryOffset.y * primaryStrideInPixelsY + kernelOffsetY;
+ *                This is what internally MPSCNNConvolutionGradient do. In order to correctly match forward convolution offset setting (so that padding policy is
+ *                consistent), application should set
+ *                       primaryOffset.x = 0; primaryOffset.y = 0;
+ *                       kernelOffset.x = -_offset.x + (~(NSInteger) kW_Dilated & 1L);
+ *                       kernelOffset.y = -_offset.y + (~(NSInteger) kH_Dilated & 1L);
+ *                Convolution gradient with data does not use secondaryOffset.
+ *
+ *                Convolution Gradient with Weights and Biases
+ *                ============================================
+ *                 For consistent padding policy with respect to forward convolution,
+ *                       secondaryOffset.x = _offset.x - kW_Dilated/2
+ *                       secondaryOffset.y = _offset.y - kH_Dilated/2
+ *                 Convolution gradient with weights and biases does not use primaryOffset (or it is assumed to be zero) as summation is over entire
+ *                 gradient image and only gradient image without any padding is currently accepted. If previous layer produces gradient image with
+ *                 padding, slice operation should be used to extract out the gradient which will be input to MPSCNNConvolutionGradient.
+ *
+ *             Note that if application uses encode method that return destination gradient on left hand side and consumes MPSCNNConvolutionGradientState
+ *             object produced by forward MPSCNNConvolution, all these parameters are set automatically for the application i.e. applicaiton does not
+ *             need to worry about setting these.
 */
-MPS_CLASS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), tvos(11.3))
+MPS_CLASS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3))
 @interface  MPSCNNConvolutionGradient : MPSCNNGradientKernel
 
 /*! @property   sourceGradientFeatureChannels
@@ -1086,7 +1162,7 @@
  */
 @property   (readwrite, nonatomic) BOOL serializeWeightsAndBiases
                             MPS_AVAILABLE_STARTING_BUT_DEPRECATED( "This is deprecated and doesn't do anything. It is here for backward compatibility. MPSCNNConvolutionGradient doesn't serialize weights. It gets weight from state.convolution.dataSource on first use i.e. first encodeToCommandBuffer call",
-                                      macos(10.13.4, 10.14), ios(11.3, 12.0), tvos(11.3, 12.0) );
+                                      macos(10.13.4, 10.14), ios(11.3, 12.0), tvos(11.3, 12.0))  MPS_UNAVAILABLE(uikitformac);
 
 /*!
  *  @abstract   Initializes a convolution gradient (with respect to weights and bias) object.
@@ -1132,7 +1208,7 @@
  */
 -(void) reloadWeightsAndBiasesWithCommandBuffer: (__nonnull id<MTLCommandBuffer>) commandBuffer
                                           state: (MPSCNNConvolutionWeightsAndBiasesState* __nonnull) state
-                                                MPS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), tvos(11.3));
+                                                MPS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3));
 
 @end    /* MPSCNNConvolutionGradient */
 
@@ -1170,7 +1246,7 @@
  *              performant method which may not be possible when using a general convolution. For example,
  *              we may internally use matrix multiplication or special reduction kernels for a specific platform.
  */
-MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(10.0), tvos(10.0))
+MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(10.0), uikitformac(13.0), tvos(10.0))
 @interface  MPSCNNFullyConnected : MPSCNNConvolution
 
 /*!
@@ -1185,7 +1261,7 @@
  */
 -(nonnull instancetype) initWithDevice: (nonnull id <MTLDevice>) device
                                weights: (nonnull id <MPSCNNConvolutionDataSource>) weights NS_DESIGNATED_INITIALIZER
-                                                MPS_AVAILABLE_STARTING(macos(10.13), ios(11.0), tvos(11.0));
+                                                MPS_AVAILABLE_STARTING(macos(10.13), ios(11.0), uikitformac(13.0), tvos(11.0));
 
 /*!
  *  @abstract   Initializes a convolution kernel
@@ -1211,7 +1287,7 @@
                              biasTerms: (const float * __nullable) biasTerms
                                  flags: (MPSCNNConvolutionFlags) flags  NS_DESIGNATED_INITIALIZER
                 MPS_AVAILABLE_STARTING_BUT_DEPRECATED( "Please use  -initWithDevice:convolutionDescriptor:weights: instead.",
-                                                            ios(10.0, 11.0), tvos(10.0, 11.0) );
+                                                            ios(10.0, 11.0), tvos(10.0, 11.0))  MPS_UNAVAILABLE(macos, uikitformac);
 
 /*! @abstract NSSecureCoding compatability
  *  @discussion While the standard NSSecureCoding/NSCoding method
@@ -1225,7 +1301,7 @@
  */
 -(nullable instancetype) initWithCoder:(NSCoder * __nonnull)aDecoder
                                 device:(nonnull id <MTLDevice>) device NS_DESIGNATED_INITIALIZER
-                                                MPS_AVAILABLE_STARTING(macos(10.13), ios(11.0), tvos(11.0));
+                                                MPS_AVAILABLE_STARTING(macos(10.13), ios(11.0), uikitformac(13.0), tvos(11.0));
 
 /*
  * Use initWithDevice:weights instead
@@ -1244,7 +1320,7 @@
  *  @dependency This depends on Metal.framework
  *  @discussion Compute the gradient for fully connected layer.
  */
-MPS_CLASS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), tvos(11.3))
+MPS_CLASS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3))
 @interface  MPSCNNFullyConnectedGradient : MPSCNNConvolutionGradient
 
 /*!
@@ -1386,10 +1462,13 @@
  *
  * @endcode
  *
+ *      Note that if your application is not using MPSCNNConvolutionGradientState to configure the convolution transpose with respect to convolution,
+ *      your application may do this using padding policy. In such case if convolution uses valid padding policy, than convolution transpose should use
+ *      full padding policy and vice vera. Full padding remains full. 
  */
 
 
-MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(11.0), tvos(11.0))
+MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(11.0), uikitformac(13.0), tvos(11.0))
 @interface  MPSCNNConvolutionTranspose : MPSCNNKernel
 
 /*! @property   inputFeatureChannels
@@ -1421,7 +1500,13 @@
  *  @discussion  See MPSNeuralNetworkTypes.h for discussion. Default is MPSNNConvolutionAccumulatorPrecisionOptionFloat.
  */
 @property   (readwrite, nonatomic) MPSNNConvolutionAccumulatorPrecisionOption accumulatorPrecisionOption
-                                                    MPS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), tvos(11.3));
+                                                    MPS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3));
+
+/*! @property   dataSource
+ *  @abstract   dataSource with which convolution transpose object was created
+ */
+@property(readonly, nonatomic, retain, nonnull) id<MPSCNNConvolutionDataSource>      dataSource
+                                MPS_AVAILABLE_STARTING(macos(10.15.0), ios(13.0), uikitformac(13.0), tvos(13.0));
 
 /*!
  *  @abstract   Initializes a convolution transpose kernel
@@ -1458,6 +1543,10 @@
  *
  *                  Note: the regular encodeToCommandBuffer:sourceImage: method may be used when no state is needed,
  *                  such as when the convolution transpose operation is not balanced by a matching convolution object upstream.
+ *                  These encode methods are for auto encoders where each convolution in inference pass is coupled with convolution
+ *                  transpose. In order for convolution transpose to correctly undo the convolution downsampling, MPSCNNConvolutionGradientState
+ *                  produced by convolution is needed by convolution transpose to correctly size destination image.
+ *                  These methods are only useful for inference only network. For training, use encode methods that take MPSCNNConvolutionTransposeGradientState below.
  *
  *  @param          commandBuffer       The command buffer
  *  @param          sourceImage         A MPSImage to use as the source images for the filter.
@@ -1472,32 +1561,225 @@
 -(MPSImage * __nonnull) encodeToCommandBuffer: (nonnull id <MTLCommandBuffer>) commandBuffer
                                   sourceImage: (MPSImage *  __nonnull) sourceImage
                      convolutionGradientState: (MPSCNNConvolutionGradientState * __nullable) convolutionGradientState
-                        MPS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), tvos(11.3))
+                        MPS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3))
                         MPS_SWIFT_NAME( encode(commandBuffer:sourceImage:convolutionGradientState:));
 
 -(MPSImageBatch * __nonnull) encodeBatchToCommandBuffer: (nonnull id <MTLCommandBuffer>) commandBuffer
                                            sourceImages: (MPSImageBatch *  __nonnull) sourceImage
                               convolutionGradientStates: (MPSCNNConvolutionGradientStateBatch * __nullable) convolutionGradientState
-                        MPS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), tvos(11.3))
+                        MPS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3))
                         MPS_SWIFT_NAME( encodeBatch(commandBuffer:sourceImages:convolutionGradientStates:));
 
 -(void) encodeToCommandBuffer: (nonnull id <MTLCommandBuffer>) commandBuffer
                   sourceImage: (MPSImage *  __nonnull) sourceImage
      convolutionGradientState: (MPSCNNConvolutionGradientState * __nullable) convolutionGradientState
              destinationImage: (MPSImage * __nonnull) destinationImage
-                        MPS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), tvos(11.3))
+                        MPS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3))
                         MPS_SWIFT_NAME(encode(commandBuffer:sourceImage:convolutionGradientState:destinationImage:));
 
 -(void) encodeBatchToCommandBuffer: (nonnull id <MTLCommandBuffer>) commandBuffer
                       sourceImages: (MPSImageBatch *  __nonnull) sourceImage
          convolutionGradientStates: (MPSCNNConvolutionGradientStateBatch * __nullable) convolutionGradientState
                  destinationImages: (MPSImageBatch * __nonnull) destinationImage
-                        MPS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), tvos(11.3))
+                        MPS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3))
                         MPS_SWIFT_NAME(encodeBatch(commandBuffer:sourceImages:convolutionGradientStates:destinationImages:));
 
+/*! @abstract   Allocate a MPCNNConvolutionTransposeGradientState to hold the results from a -encodeBatchToCommandBuffer... operation
+ *
+ *  @param      sourceImage         The MPSImage consumed by the associated -encode call.
+ *  @param      sourceStates        The list of MPSCNNConvolutionGradientState consumed by the associated -encode call,
+ *                                  for a batch size of 1. In auto encoders, this state is produced by corresponding MPSCNNConvolution.
+ *
+ *  @return     The list of states produced by the -encode call for batch size of 1.
+ *              -isResultStateReusedAcrossBatch returns YES for MPSCNNConvolutionTranspose so same
+ *              state is used across entire batch. State object is not reusasable across batches.
+ */
+-(MPSCNNConvolutionTransposeGradientState * __nullable) resultStateForSourceImage: (MPSImage *__nonnull) sourceImage
+                                                                     sourceStates: (NSArray <MPSCNNConvolutionGradientState *> *__nullable) sourceStates
+                                                                 destinationImage: (MPSImage *__nonnull) destinationImage
+                                MPS_SWIFT_NAME( resultState(sourceImage:sourceStates:destinationImage:))
+                                    MPS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3));
+
+/* To be used with batch encode call. Since same state is used across entire batch, it will return copy of same state in returned NSArray*/
+-(MPSCNNConvolutionTransposeGradientStateBatch * __nullable) resultStateBatchForSourceImage: (MPSImageBatch * __nonnull) sourceImage
+                                                                               sourceStates: (NSArray<MPSCNNConvolutionGradientStateBatch *> * __nullable) sourceStates
+                                                                           destinationImage:(MPSImageBatch * _Nonnull)destinationImage
+                                    MPS_SWIFT_NAME( resultStateBatch(sourceImage:sourceStates:destinationImage:))
+                                    MPS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3));
+
+-(MPSCNNConvolutionTransposeGradientState * __nullable) temporaryResultStateForCommandBuffer: (nonnull id <MTLCommandBuffer>) commandBuffer
+                                                                                 sourceImage: (MPSImage *__nonnull) sourceImage
+                                                                                sourceStates: (NSArray <MPSCNNConvolutionGradientState *> *__nullable) sourceStates
+                                                                            destinationImage: (MPSImage * __nonnull)destinationImage
+                                                                MPS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3))
+                                                        MPS_SWIFT_NAME( temporaryResultState(commandBuffer:sourceImage:sourceStates:destinationImage:));
+
+-(MPSCNNConvolutionTransposeGradientStateBatch * __nullable) temporaryResultStateBatchForCommandBuffer: (nonnull id <MTLCommandBuffer>) commandBuffer
+                                                                                           sourceImage: (MPSImageBatch *__nonnull) sourceImage
+                                                                                          sourceStates: (NSArray <MPSCNNConvolutionGradientStateBatch *> *__nullable) sourceStates
+                                                                                      destinationImage: (MPSImageBatch *__nonnull) destinationImage
+                                                                MPS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3))
+                                                                    MPS_SWIFT_NAME( temporaryResultStateBatch(commandBuffer:sourceImage:sourceStates:destinationImage:));
+
+/*! @abstract   CPU side reload. Reload the updated weights and biases from data provider into internal weights and bias buffers. Weights and biases
+ *              gradients needed for update are obtained from MPSCNNConvolutionTransposeGradientState object. Data provider passed in init call is used for this purpose.
+ */
+-(void) reloadWeightsAndBiasesFromDataSource
+            MPS_AVAILABLE_STARTING(macos(10.15.0), ios(13.0), uikitformac(13.0), tvos(13.0));
+
+
+/*! @abstract   GPU side reload. Reload the updated weights and biases from update buffer produced by application enqueued metal kernel into internal weights
+ *              and biases buffer. Weights and biases gradients needed for update are obtained from MPSCNNConvolutionTransposeGradientState object's gradientForWeights and gradientForBiases metal buffer.
+ *
+ *  @param      commandBuffer      Metal command buffer on which application update kernel was enqueued consuming MPSCNNConvolutionGradientState's gradientForWeights and gradientForBiases buffers
+ *                                 and producing updateBuffer metal buffer.
+ *  @param      state              MPSCNNConvolutionWeightsAndBiasesState containing weights and biases buffers which have updated weights produced by application's update kernel.
+ *                                 The state readcount will be decremented.
+ *
+ */
+-(void) reloadWeightsAndBiasesWithCommandBuffer: (__nonnull id<MTLCommandBuffer>) commandBuffer
+                                          state: (MPSCNNConvolutionWeightsAndBiasesState* __nonnull) state
+                            MPS_AVAILABLE_STARTING(macos(10.15.0), ios(13.0), uikitformac(13.0), tvos(13.0));
+
+/*! @abstract   GPU side export. Enqueue a kernel to export current weights and biases stored in MPSCNNConvoltionTranspose's internal buffers into weights and biases MTLBuffer
+ *              returned in MPSCNNConvolutionWeightsAndBiasesState.
+ *
+ *  @param      commandBuffer              Metal command buffer on which export kernel is enqueued.
+ *  @param      resultStateCanBeTemporary  If FALSE, state returned will be non-temporary. If TRUE, returned state may or may not be temporary.
+ *  @return     MPSCNNConvolutionWeightsAndBiasesState containing weights and biases buffer to which weights got exported. This state and be
+ temporary or non-temporary depending on the flag resultStateCanBeTemporary
+ */
+- (MPSCNNConvolutionWeightsAndBiasesState* __nonnull) exportWeightsAndBiasesWithCommandBuffer: (__nonnull id<MTLCommandBuffer>) commandBuffer
+                                                                    resultStateCanBeTemporary: (BOOL) resultStateCanBeTemporary
+                                                    MPS_AVAILABLE_STARTING(macos(10.15.0), ios(13.0), uikitformac(13.0), tvos(13.0));
+
+/*! @abstract        These low level encode functions should be used during training. The first two encode functions, which return
+ *                   destination image on left hand side, takes in MPSCNNConvolutionGradientState that was produced by corresponding
+ *                   MPSCNNConvolution when there is one e.g. auto encoders. This state is used to correctly size destination being returned.
+ *                   These encode methods return MPSCNNConvoltionTransposeGradientState object on auto release pool to be consumed by MPSCNNConvolutionTransposeGradient.
+ */
+-(MPSImage * __nonnull) encodeToCommandBuffer: (nonnull id <MTLCommandBuffer>) commandBuffer
+                                  sourceImage: (MPSImage *  __nonnull) sourceImage
+                     convolutionGradientState: (MPSCNNConvolutionGradientState * __nullable) convolutionGradientState
+                             destinationState: (__autoreleasing MPSCNNConvolutionTransposeGradientState * __nullable * __nonnull) outState
+                  destinationStateIsTemporary: (BOOL) isTemporary
+                    MPS_AVAILABLE_STARTING(macos(10.15.0), ios(13.0), uikitformac(13.0), tvos(13.0))
+                    MPS_SWIFT_NAME( encode(commandBuffer:sourceImage:convolutionGradientState:destinationState:destinationStateIsTemporary:));
+
+-(MPSImageBatch * __nonnull) encodeBatchToCommandBuffer: (nonnull id <MTLCommandBuffer>) commandBuffer
+                                           sourceImages: (MPSImageBatch *  __nonnull) sourceImages
+                              convolutionGradientStates: (MPSCNNConvolutionGradientStateBatch * __nullable) convolutionGradientStates
+                                      destinationStates: (__autoreleasing MPSCNNConvolutionTransposeGradientStateBatch * __nullable * __nonnull) outStates
+                            destinationStateIsTemporary: (BOOL) isTemporary
+                                MPS_AVAILABLE_STARTING(macos(10.15.0), ios(13.0), uikitformac(13.0), tvos(13.0))
+                                MPS_SWIFT_NAME( encodeBatch(commandBuffer:sourceImages:convolutionGradientStates:destinationStates:destinationStateIsTemporary:));
+
+/*! @abstract        These low level encode functions can be called directly from MPSCNNKernel base class.
+ *                   If the destinationState is of type MPSCNNConvolutionTransposeGradient and contains MPSCNNConvolutionGradient* that is temporary, its readCount is decremented.
+ *                   If destinationState is of type MPSCNNConvolutionGradient* and is temporary, its readCount is decremented.
+ *                   These encode methods can be used with MPSCNNConvolutionTransposeGradientState that is created using resultStateForSourceImage:sourceStates:destinationImage:.
+ *                   If there is MPSCNNConvolutionGradientState coupling MPSCNNConvolution and this MPSCNNConvolutionTranspose e.g. in auto encoder, it should be passed as sourceStates
+ *                   to resultStateForSourceImage:sourceStates:destinationImage: method when creating MPSCNNConvolutionTransposeGradientState.
+ 
+-(void) encodeToCommandBuffer: (nonnull id <MTLCommandBuffer>) commandBuffer
+                  sourceImage: (MPSImage * __nonnull) sourceImage
+             destinationState: (MPSState * __nullable) destinationState
+             destinationImage: (MPSImage * __nonnull) destinationImage;
+
+-(void) encodeBatchToCommandBuffer: (nonnull id <MTLCommandBuffer>) commandBuffer
+                      sourceImages: (MPSImageBatch * __nonnull) sourceImages
+                 destinationStates: (MPSStateBatch * __nullable) destinationStates
+                 destinationImages: (MPSImageBatch * __nonnull) destinationImages
+ */
 
 @end    /* MPSCNNConvolutionTranspose */
     
+    
+/*!
+ *  @class      MPSCNNConvolutionTransposeGradient
+ *  @dependency This depends on Metal.framework
+ *  @discussion The MPSCNNConvolutionTransposeGradient implementents backward propagation of gradient for MPSCNNConvolutionTranspose forward filter
+ */
+MPS_CLASS_AVAILABLE_STARTING( macos(10.15), ios(13.0), uikitformac(13.0), tvos(13.0))
+@interface  MPSCNNConvolutionTransposeGradient : MPSCNNGradientKernel
+
+/*! @property   sourceGradientFeatureChannels
+ *  @abstract   The number of feature channels per pixel in the gradient image (primarySource) of encode call. This is same is outputFeatureChannels
+ *              or the feature channels of destination image in forward convolution i.e. dataSource.descriptor.outputFeatureChannels
+ */
+@property(readonly, nonatomic) NSUInteger       sourceGradientFeatureChannels;
+
+/*! @property   sourceImageFeatureChannels
+ *  @abstract   The number of feature channels per pixel in the input image to forward convolution which is used here as secondarySource.
+ *              This is same as dataSource.descriptor.inputFeatureChannels. This is also the number of feature channels in destinatin image
+ *              here i.e. gradient with respect to data.
+ */
+@property(readonly, nonatomic) NSUInteger       sourceImageFeatureChannels;
+
+/*! @property   groups
+ *  @abstract   Number of groups input and output channels are divided into.
+ */
+@property(readonly, nonatomic) NSUInteger      groups;
+
+/*! @property   dataSource
+ *  @abstract   dataSource with which gradient object was created
+ */
+@property(readonly, nonatomic, retain, nonnull) id<MPSCNNConvolutionDataSource>      dataSource;
+
+
+/*! @property   gradientOption
+ *  @abstract   Option to control which gradient to compute. Default is MPSCNNConvolutionGradientOptionAll
+ *              which means both gradient with respect to data and gradient with respect to weight and bias are computed.
+ */
+@property(readwrite, nonatomic) MPSCNNConvolutionGradientOption      gradientOption;
+
+/*!
+ *  @abstract   Initializes a convolution transpose gradient (with respect to weights and bias) object.
+ *  @param      device                          The MTLDevice on which this MPSCNNConvolutionGradient filter will be used
+ *  @param      weights                         A pointer to a object that conforms to the MPSCNNConvolutionDataSource
+ *                                              protocol. Note that same data source as provided to forward convolution should be used.
+ *
+ *  @return     A valid MPSCNNConvolutionTransposeGradient object or nil, if failure.
+ */
+-(nonnull instancetype) initWithDevice: (nonnull id <MTLDevice>) device
+                               weights: (nonnull id <MPSCNNConvolutionDataSource>) weights NS_DESIGNATED_INITIALIZER;
+
+/*! @abstract NSSecureCoding compatability
+ *  @discussion While the standard NSSecureCoding/NSCoding method
+ *              -initWithCoder: should work, since the file can't
+ *              know which device your data is allocated on, we
+ *              have to guess and may guess incorrectly.  To avoid
+ *              that problem, use initWithCoder:device instead.
+ *  @param      aDecoder    The NSCoder subclass with your serialized MPSKernel
+ *  @param      device      The MTLDevice on which to make the MPSKernel
+ *  @return     A new MPSKernel object, or nil if failure.
+ */
+-(nullable instancetype) initWithCoder:(NSCoder * __nonnull)aDecoder
+                                device:(nonnull id <MTLDevice>) device NS_DESIGNATED_INITIALIZER;
+
+/*
+ * Use initWithDevice:weights instead
+ */
+-(nonnull instancetype) initWithDevice: (nonnull id <MTLDevice>) device NS_UNAVAILABLE;
+
+/*! @abstract   CPU side reload. Reload the updated weights and biases from data provider into internal weights and bias buffers. Weights and biases
+ *              gradients needed for update are obtained from MPSCNNConvolutionGradientState object. Data provider passed in init call is used for this purpose.
+ */
+-(void) reloadWeightsAndBiasesFromDataSource;
+
+/*! @abstract   GPU side reload. Reload the updated weights and biases from update buffer produced by application enqueued metal kernel into internal weights
+ *              and biases buffer. Weights and biases gradients needed for update are obtained from MPSCNNConvolutionGradientState object's gradientForWeights and gradientForBiases metal buffer.
+ *
+ *  @param      commandBuffer      Metal command buffer on which application update kernel was enqueued consuming MPSCNNConvolutionGradientState's gradientForWeights and gradientForBiases buffer
+ *                                 and producing updateBuffer metal buffer.
+ *  @param      state              MPSCNNConvolutionWeightsAndBiasesState containing weights and biases buffers which have updated weights produced by application's update kernel.
+ *
+ */
+-(void) reloadWeightsAndBiasesWithCommandBuffer: (__nonnull id<MTLCommandBuffer>) commandBuffer
+                                          state: (MPSCNNConvolutionWeightsAndBiasesState* __nonnull) state;
+
+@end    /* MPSCNNConvolutionTransposeGradient */
+
 
 
 #pragma mark -
@@ -1556,7 +1838,7 @@
  *              NOTE: MPSCNNBinaryConvolution does not currently support groups > 1.
  *
  */
-MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(11.0), tvos(11.0))
+MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(11.0), uikitformac(13.0), tvos(11.0))
 @interface  MPSCNNBinaryConvolution : MPSCNNKernel
 
 @property(readonly, nonatomic) NSUInteger       inputFeatureChannels;
@@ -1685,7 +1967,7 @@
  *              filters. It uses MPSNNPaddingMethodSizeValidOnly instead of MPSNNPaddingMethodSizeSame.
  */
 
-MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(11.0), tvos(11.0))
+MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(11.0), uikitformac(13.0), tvos(11.0))
 @interface  MPSCNNBinaryFullyConnected : MPSCNNBinaryConvolution
 
 
@@ -1795,6 +2077,137 @@
 
 
 
+#pragma mark -
+#pragma mark MPSNNGramMatrixCalculation
+
+/*!
+ *  @class      MPSNNGramMatrixCalculation
+ *  @dependency This depends on Metal.framework
+ *  @discussion The MPSNNGramMatrixCalculation filter specifies a layer which computes the uncentered cross-correlation
+ *              values between the image planes of each feature channel of an image. If the input image batch is
+ *              x = x[b, y, x, c], where 'b' is batch index, 'y' and 'x' are the image coordinate and
+ *              'c' is the feature channel index then this filter computes the values:
+ *
+ *              y = y[b, 1, f, c] = alpha * sum_{x,y} x[b,y,x,f] * x[b,y,x,c], where
+ *
+ *              'alpha' is a scaling factor. This operation can be interpreted to be computing all combinations
+ *              of fully connected layers between the different image planes of the input image. The results
+ *              are stored in the feature channel and 'x'-coordinate indices of the output batch.
+ *              The operation is performed independently on different images in the batch.
+ *
+ *              NOTE: Due to the nature of the operation this filter specifies a special padding policy
+ *              and hence does not support non-default offset or cliprect properties.
+ */
+
+MPS_CLASS_AVAILABLE_STARTING( macos(10.15), ios(13.0), uikitformac(13.0), tvos(13.0))
+@interface  MPSNNGramMatrixCalculation : MPSCNNKernel
+
+
+/*! @property   alpha
+ *  @abstract   Scaling factor for the output. Default: 1.0f.
+ */
+@property(readwrite, nonatomic) float       alpha;
+
+
+/*! @abstract NSSecureCoding compatability
+ *  @discussion While the standard NSSecureCoding/NSCoding method
+ *              -initWithCoder: should work, since the file can't
+ *              know which device your data is allocated on, we
+ *              have to guess and may guess incorrectly.  To avoid
+ *              that problem, use initWithCoder:device instead.
+ *  @param      aDecoder    The NSCoder subclass with your serialized MPSKernel
+ *  @param      device      The MTLDevice on which to make the MPSKernel
+ *  @return     A new MPSKernel object, or nil if failure.
+ */
+-(nullable instancetype) initWithCoder:(NSCoder * __nonnull)aDecoder
+                                device:(nonnull id <MTLDevice>) device NS_DESIGNATED_INITIALIZER;
+
+
+/*!
+ *  @abstract   Initializes a MPSNNGramMatrixCalculation kernel.
+ *
+ *  @param      device      The MTLDevice on which this MPSNNGramMatrixCalculation filter will be used.
+ *  @param      alpha       Scaling factor for the output.
+ *  @return     A valid MPSNNGramMatrixCalculation object or nil, if failure.
+ */
+-(nonnull instancetype) initWithDevice: (nonnull id <MTLDevice>) device
+                                 alpha: (float) alpha
+NS_DESIGNATED_INITIALIZER;
+
+/*!
+ *  @abstract   Initializes a MPSNNGramMatrixCalculation kernel with scaling factor alpha = 1.0f.
+ *
+ *  @param      device      The MTLDevice on which this MPSNNGramMatrixCalculation filter will be used.
+ *  @return     A valid MPSNNGramMatrixCalculation object or nil, if failure.
+ */
+-(nonnull instancetype) initWithDevice: (nonnull id <MTLDevice>) device;
+
+/*!
+ * NOTE:    The encodeToCommandBuffer API in MPSCNNKernel can be used to encode this kernel to a MTLCommandBuffer.
+ */
+
+@end    /* MPSNNGramMatrixCalculation */
+
+
+#pragma mark -
+#pragma mark MPSNNGramMatrixCalculationGradient
+
+    /*!
+     *  @class      MPSNNGramMatrixCalculationGradient
+     *  @dependency This depends on Metal.framework
+     *  @discussion The MPSNNGramMatrixCalculationGradient defines the gradient filter for MPSNNGramMatrixCalculation.
+     */
+
+MPS_CLASS_AVAILABLE_STARTING( macos(10.15), ios(13.0), uikitformac(13.0), tvos(13.0))
+@interface  MPSNNGramMatrixCalculationGradient : MPSCNNGradientKernel
+
+
+/*! @property   alpha
+ *  @abstract   Scaling factor for the output. Default: 1.0f. NOTE: the value for alpha is automatically adjusted by
+ *              the @ref MPSNNGradientState when it is provided in the encode call.
+ */
+@property(readwrite, nonatomic) float       alpha;
+
+
+/*! @abstract NSSecureCoding compatability
+ *  @discussion While the standard NSSecureCoding/NSCoding method
+ *              -initWithCoder: should work, since the file can't
+ *              know which device your data is allocated on, we
+ *              have to guess and may guess incorrectly.  To avoid
+ *              that problem, use initWithCoder:device instead.
+ *  @param      aDecoder    The NSCoder subclass with your serialized MPSKernel
+ *  @param      device      The MTLDevice on which to make the MPSKernel
+ *  @return     A new MPSKernel object, or nil if failure.
+ */
+-(nullable instancetype) initWithCoder:(NSCoder * __nonnull)aDecoder
+                                device:(nonnull id <MTLDevice>) device NS_DESIGNATED_INITIALIZER;
+
+
+/*!
+ *  @abstract   Initializes a MPSNNGramMatrixCalculationGradient kernel.
+ *
+ *  @param      device      The MTLDevice on which this MPSNNGramMatrixCalculationGradient filter will be used.
+ *  @param      alpha       Scaling factor for the output. NOTE: the value for alpha is automatically adjusted by
+ *                          the @ref MPSNNGradientState when it is provided in the encode call.
+ *  @return     A valid MPSNNGramMatrixCalculationGradient object or nil, if failure.
+ */
+-(nonnull instancetype) initWithDevice: (nonnull id <MTLDevice>) device
+                                 alpha: (float) alpha
+NS_DESIGNATED_INITIALIZER;
+
+/*!
+ *  @abstract   Initializes a MPSNNGramMatrixCalculationGradient kernel with scaling factor alpha = 1.0f.
+ *
+ *  @param      device      The MTLDevice on which this MPSNNGramMatrixCalculationGradient filter will be used.
+ *  @return     A valid MPSNNGramMatrixCalculationGradient object or nil, if failure.
+ */
+-(nonnull instancetype) initWithDevice: (nonnull id <MTLDevice>) device;
+
+/*!
+ * NOTE:    The encodeToCommandBuffer API in MPSCNNKernel can be used to encode this kernel to a MTLCommandBuffer.
+ */
+
+@end    /* MPSNNGramMatrixCalculationGradient */
 
 
 
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSCNNDropout.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSCNNDropout.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSCNNDropout.h	2018-10-19 17:06:40.000000000 -0400
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSCNNDropout.h	2019-06-01 16:44:17.000000000 -0400
@@ -31,7 +31,7 @@
  *              While the mask is stored internally, the mask data is accessible by the
  *              user for debugging purposes via an accessor method.
  */
-MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), tvos(11.3))
+MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3))
 @interface MPSCNNDropoutGradientState : MPSNNGradientState
 
 /*
@@ -58,7 +58,7 @@
 #pragma mark MPSCNNDropoutGradientStateBatch
 
 typedef NSArray<MPSCNNDropoutGradientState*> MPSCNNDropoutGradientStateBatch
-    MPS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), tvos(11.3));
+    MPS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3));
 
 #pragma mark -
 #pragma mark MPSCNNDropout
@@ -72,7 +72,7 @@
  *              outputs 0. Each input element is kept or dropped independently. The scaling
  *              is performed to keep the energy of the output unchanged.
  */
-MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), tvos(11.3))
+MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3))
 @interface MPSCNNDropout : MPSCNNKernel
 
 /*! @property   keepProbability
@@ -121,12 +121,28 @@
                                   seed: (NSUInteger) seed
                     maskStrideInPixels: (MTLSize) maskStrideInPixels NS_DESIGNATED_INITIALIZER;
 
+-(MPSCNNDropoutGradientState * __nullable) resultStateForSourceImage: (MPSImage *__nonnull) sourceImage
+                                                        sourceStates: (NSArray <MPSState *> *__nullable) sourceStates
+                                                    destinationImage: (MPSImage *__nonnull) destinationImage
+                                                        MPS_SWIFT_NAME( resultState(sourceImage:sourceStates:destinationImage:));
+
+/* To be used with batch encode call. Since same state is used across entire batch, it will return copy of same state in returned NSArray*/
+-(MPSCNNDropoutGradientState * __nullable) resultStateBatchForSourceImage: (MPSImageBatch * __nonnull) sourceImage
+                                                             sourceStates: (NSArray<MPSStateBatch *> * __nullable) sourceStates
+                                                         destinationImage:(MPSImageBatch * _Nonnull)destinationImage
+                                                        MPS_SWIFT_NAME( resultStateBatch(sourceImage:sourceStates:destinationImage:));
+
 -(MPSCNNDropoutGradientState * __nullable) temporaryResultStateForCommandBuffer: (__nonnull id <MTLCommandBuffer>) commandBuffer
                                                                     sourceImage: (MPSImage *__nonnull) sourceImage
                                                                    sourceStates: (NSArray <MPSState *> *__nullable) sourceStates
-                                                               destinationImage: (MPSImage * __nonnull) dest NS_UNAVAILABLE;
+                                                               destinationImage: (MPSImage * __nonnull) destinationImage
+                                                        MPS_SWIFT_NAME( temporaryResultState(commandBuffer:sourceImage:sourceStates:destinationImage:));
 
--(MPSCNNDropoutGradientStateBatch * __nullable) temporaryResultStateBatchForCommandBuffer: (__nonnull id <MTLCommandBuffer>) commandBuffer NS_UNAVAILABLE;
+-(MPSCNNDropoutGradientStateBatch * __nullable) temporaryResultStateBatchForCommandBuffer: (nonnull id <MTLCommandBuffer>) commandBuffer
+                                                                              sourceImage: (MPSImageBatch *__nonnull) sourceImage
+                                                                             sourceStates: (NSArray <MPSStateBatch *> *__nullable) sourceStates
+                                                                         destinationImage: (MPSImageBatch *__nonnull) destinationImage
+                                                        MPS_SWIFT_NAME( temporaryResultStateBatch(commandBuffer:sourceImage:sourceStates:destinationImage:));
 
 @end /* MPSCNNDroput */
 
@@ -144,7 +160,7 @@
  *
  *              In this kernel, use the secondaryOffset to apply an offset to the mask data.
  */
-MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), tvos(11.3))
+MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3))
 @interface MPSCNNDropoutGradient : MPSCNNGradientKernel
 
 /*! @property   keepProbability
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSCNNGroupNormalization.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSCNNGroupNormalization.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSCNNGroupNormalization.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSCNNGroupNormalization.h	2019-06-01 16:44:13.000000000 -0400
@@ -0,0 +1,282 @@
+/*!
+ *  @header MPSCNNGroupNormalization.h
+ *  @framework MetalPerformanceShaders.framework
+ *
+ *  @copyright Copyright (c) 2018 Apple Inc. All rights reserved.
+ *  @abstract MPSKernels to do group normalization and training
+ */
+
+#ifndef MPSCNNGroupNormalization_h
+#define MPSCNNGroupNormalization_h
+
+#include <MPSNeuralNetwork/MPSCNNKernel.h>
+#include <MPSNeuralNetwork/MPSCNNNormalizationWeights.h>
+
+#ifdef __cplusplus
+extern "C" {
+#endif
+    
+@class MPSCNNGroupNormalization;
+
+/*!
+ *  @class      MPSCNNGroupNormalizationGradientState
+ *  @dependency This depends on Metal.framework
+ *  @discussion A state to hold information necessary to execute a gradient
+ *              pass for MPSCNNGroupNormalization.  Gradient states should
+ *              be created by using the forward kernel's methods.  This will
+ *              ensure that the state captures all information necessary to
+ *              execute the corresponding gradient pass.
+ */
+MPS_CLASS_AVAILABLE_STARTING( macos(10.15), ios(13.0), uikitformac(13.0), tvos(13.0))
+@interface MPSCNNGroupNormalizationGradientState : MPSNNGradientState
+
+/*! @abstract The MPSCNNGroupNormalization object that created this state object. */
+@property (readonly, nonatomic, nonnull, retain) MPSCNNGroupNormalization * groupNormalization;
+
+/*!
+ *  @abstract   Return an MTLBuffer object with the state's current gamma values.
+ */
+@property (readonly, nonatomic) __nullable id<MTLBuffer> gamma;
+
+/*!
+ *  @abstract   Return an MTLBuffer object with the state's current beta values..
+ */
+@property (readonly, nonatomic) __nullable id<MTLBuffer> beta;
+
+/*!
+ *  @property   The MTLBuffer containing the gradient values for gamma.
+ */
+@property (readonly, nonatomic) __nonnull id<MTLBuffer> gradientForGamma;
+
+/*!
+ *  @property   The MTLBuffer containing the gradient values for beta.
+ */
+@property (readonly, nonatomic) __nonnull id<MTLBuffer> gradientForBeta;
+
+/*!
+ *  Unavailable.  Use MPSCNNGroupNormalization state creation methods.
+ */
++(nonnull instancetype) temporaryStateWithCommandBuffer: (__nonnull id <MTLCommandBuffer>) cmdBuf
+                                      textureDescriptor: (MTLTextureDescriptor * __nonnull) descriptor NS_UNAVAILABLE;
+
++(nonnull instancetype) temporaryStateWithCommandBuffer:(__nonnull id<MTLCommandBuffer>)cmdBuf NS_UNAVAILABLE;
++(nonnull instancetype) temporaryStateWithCommandBuffer: (__nonnull id <MTLCommandBuffer>) cmdBuf
+                                             bufferSize: (size_t) bufferSize NS_UNAVAILABLE;
+
+/*!
+ *  Unavailable.  Use MPSCNNGroupNormalization state creation methods.
+ */
+-(nonnull instancetype) initWithDevice: (__nonnull id <MTLDevice>) device
+                     textureDescriptor: (MTLTextureDescriptor * __nonnull) descriptor NS_UNAVAILABLE;
+
+/*!
+ *  Unavailable.  Use MPSCNNGroupNormalization state creation methods.
+ */
+-(nonnull instancetype) initWithResource: (__nullable id <MTLResource>) resource NS_UNAVAILABLE;
+
+-(nonnull instancetype) initWithDevice: (__nonnull id <MTLDevice>) device
+                            bufferSize: (size_t) bufferSize NS_UNAVAILABLE;
+
+@end    /* MPSCNNGroupNormalizationGradientState */
+
+typedef NSArray<MPSCNNGroupNormalizationGradientState*>  MPSCNNGroupNormalizationGradientStateBatch
+MPS_AVAILABLE_STARTING(macos(10.15), ios(13.0), uikitformac(13.0), tvos(13.0));
+
+/*! @protocol   MPSCNNGroupNormalizationDataSource
+ *  @abstract   The MPSCNNGroupNormalizationDataSource protocol declares the methods that an
+ *              group of MPSCNNGroupNormalization uses to initialize the
+ *              scale factors (gamma) and bias terms (beta).
+ */
+MPS_CLASS_AVAILABLE_STARTING( macos(10.15), ios(13.0), uikitformac(13.0), tvos(13.0))
+@protocol MPSCNNGroupNormalizationDataSource <NSObject, NSCopying>
+
+@required
+/*!
+ *  @abstract   Return a pointer to an array containing the gamma terms.
+ *  @discussion Must have numberOfFeatureChannels values since scaling is done per feature channel.
+ */
+-(float* __nullable) gamma;
+
+/*!
+ *  @abstract   Return a pointer to an array containing the beta terms.
+ *  @discussion Must have numberOfFeatureChannels values since scaling is done per feature channel.
+ */
+-(float* __nullable) beta;
+
+/*!
+ *  @property   The number of feature channels that are normalized.
+ */
+@property (readonly, nonatomic) NSUInteger numberOfFeatureChannels;
+    
+/*! @property   The number of groups used.
+ *  @discussion numberOfFeatureChannels/numberOfGroups channels are normalized together.
+ */
+@property (readwrite, nonatomic) NSUInteger numberOfGroups;
+
+/*! @abstract   A label that is transferred to the group normalization filter at init time
+ *  @discussion Overridden by a MPSCNNGroupNormalizationNode.label if it is non-nil.
+ */
+-(NSString* __nullable) label;
+
+@optional
+
+/*! @abstract       Compute new gamma and beta values using current values and gradients contained within a
+ *                  MPSCNNGroupNormalizationStateBatch.
+ *  @discussion     This is for use in the context of training a network within a MPSNNGraph. If you are
+ *                  writing your own graph using the low level interface or aren't training group normalization
+ *                  it isn't needed.
+ *
+ *                  In this mathod, you should perform the update on a GPU, because at the time it is called
+ *                  the data isn't in the state objects yet and the CPU can't do the work. You should not attempt
+ *                  to update the MPSCNNGroupNormalization kernel directly with the results. The state object
+ *                  returned from the function will be used for that.  A batch of states will be passed in.
+ *                  You should accumulate the gradients and then update the weights.
+ *
+ *                  This operation is expected to also decrement the read count of groupNormalizationStateBatch by 1,
+ *                  if the states are temporary.
+ *
+ *  @param          commandBuffer                   The command buffer on which to encode the update.
+ *
+ *  @param          groupNormalizationStateBatch A batch of MPSCNNGroupNormalizationGradientState objects containing
+ *                                                  current weights and gradients.
+ *
+ *  @return         A MPSCNNNormalizationGammaAndBetaState object containing updated gamma and beta values.  If NULL no
+ *                  update was performed.
+ */
+-(MPSCNNNormalizationGammaAndBetaState * __nullable)
+    updateGammaAndBetaWithCommandBuffer: (nonnull id<MTLCommandBuffer>) commandBuffer
+           groupNormalizationStateBatch: (MPSCNNGroupNormalizationGradientStateBatch* __nonnull) groupNormalizationStateBatch;
+/*! @abstract       Compute new gamma and beta values using current values and gradients contained within a
+ *                  batch MPSCNNGroupNormalizationState objects.  Perform the update on the CPU.
+ *
+ *  @param          groupNormalizationStateBatch A batch of MPSCNNGroupNormalizationGradientState objects containing
+ *                                                  current gamma and beta values and gradients.
+ *
+ *  @return         A boolean value indicating if the update was performed.
+ */
+-(BOOL) updateGammaAndBetaWithGroupNormalizationStateBatch: (MPSCNNGroupNormalizationGradientStateBatch* __nonnull) groupNormalizationStateBatch;
+
+/*! @abstract       An optional tiny number to use to maintain numerical stability.
+ *  @discussion     output_image = (input_image - mean[c]) * gamma[c] / sqrt(variance[c] + epsilon) + beta[c];
+ *                  Defalt value if method unavailable: FLT_MIN   */
+-(float) epsilon;
+
+/*!
+ *  Optional NSSecureCoding compatibility.
+ */
+- (void)encodeWithCoder:(NSCoder * __nonnull)aCoder;
+
+- (nullable instancetype)initWithCoder:(NSCoder * __nonnull)aDecoder; // NS_DESIGNATED_INITIALIZER
+
+@property (class, readonly) BOOL supportsSecureCoding;
+
+/*!
+ *  @abstract   Optional copy method to create a copy of the data source for use with a new device.
+ *
+ *  @param      zone    The NSZone on which to allocate.
+ *  @param      device  The device where the kernel which uses this data source will be used.
+ *
+ *  @result     A pointer to a copy of this data source.
+ */
+- (nonnull instancetype) copyWithZone:(nullable NSZone *)zone
+device:(nullable id <MTLDevice>) device;
+@end    // MPSCNNGroupNormalizationDataSource
+
+/*!
+ *  @class      MPSCNNGroupNormalization
+ *  @dependency This depends on Metal.framework
+ *  @discussion This kernel normalizes each image, on a per-group basis, to
+ *              have zero mean and unit variance:
+ *
+ *              for each image:
+ *                  for each channel:
+ *                      y = (x - mean) * gamma / sqrt(variance + epsilon) + beta;
+ *
+ *              The mean and variance are computed per group of channels, as given by the dataSource.
+ */
+MPS_CLASS_AVAILABLE_STARTING( macos(10.15), ios(13.0), uikitformac(13.0), tvos(13.0))
+@interface MPSCNNGroupNormalization : MPSCNNKernel
+/*! @property  epsilon
+*  @abstract   The epsilon value used to bias the variance when normalizing.
+*/
+@property(readwrite, nonatomic) float       epsilon;
+
+/*! @abstract   The data source that the object was initialized with */
+@property (readonly, nonatomic, nonnull, retain) id <MPSCNNGroupNormalizationDataSource> dataSource;
+
+/*!
+*  @abstract   Initialize a MPSCNNGroupNormalization kernel on a device.
+*  @param      dataSource  An object conforming to the MPSCNNGroupNormalizationDataSource
+*                          protocol which
+*/
+-(nonnull instancetype) initWithDevice: (nonnull id <MTLDevice>) device
+                        dataSource: (nonnull id<MPSCNNGroupNormalizationDataSource>) dataSource NS_DESIGNATED_INITIALIZER;
+
+/*!
+* Use initWithDevice:dataSource instead
+*/
+-(nonnull instancetype) initWithDevice: (nonnull id <MTLDevice>) device NS_UNAVAILABLE;
+
+/*! @abstract NSSecureCoding compatability
+*  @discussion While the standard NSSecureCoding/NSCoding method
+*              -initWithCoder: should work, since the file can't
+*              know which device your data is allocated on, we
+*              have to guess and may guess incorrectly.  To avoid
+*              that problem, use initWithCoder:device instead.
+*  @param      aDecoder    The NSCoder subclass with your serialized MPSKernel
+*  @param      device      The MTLDevice on which to make the MPSKernel
+*  @return     A new MPSCNNGroupNormalization object, or nil if failure.
+*/
+-(nullable instancetype) initWithCoder:(NSCoder * __nonnull)aDecoder
+                            device:(nonnull id <MTLDevice>) device NS_DESIGNATED_INITIALIZER;
+
+/*!
+*  @abstract   Reinitialize the filter using the data source provided at kernel initialization.
+*/
+-(void) reloadGammaAndBetaFromDataSource;
+
+/*!
+*  @abstract   Reload data using new gamma and beta terms contained within an
+*              MPSCNNGroupNormalizationGradientState object.
+*
+*  @param      commandBuffer               The command buffer on which to encode the reload.
+*
+*  @param      gammaAndBetaState           The state containing the updated weights which are to
+*                                          be reloaded.
+*/
+-(void) reloadGammaAndBetaWithCommandBuffer: (__nonnull id<MTLCommandBuffer>) commandBuffer
+                      gammaAndBetaState: (MPSCNNNormalizationGammaAndBetaState* __nonnull) gammaAndBetaState;
+
+/*!
+*  @abstract   Return a MPSCNNGroupNormalizationGradientState object for the provided
+*              source image, source states, and destination image.
+*/
+-(MPSCNNGroupNormalizationGradientState * __nullable) resultStateForSourceImage: (MPSImage *__nonnull) sourceImage
+                                                                  sourceStates: (NSArray <MPSState *> *__nullable) sourceStates
+                                                              destinationImage: (MPSImage * __nonnull) destinationImage;
+
+/*! @abstract       Return a temporary MPSCNNGroupNormalizationGradientState object which may be used with
+*                  a MPSCNNGroupNormalization filter.
+*/
+-(MPSCNNGroupNormalizationGradientState * __nullable) temporaryResultStateForCommandBuffer: (nonnull id <MTLCommandBuffer>) commandBuffer
+                                                                              sourceImage: (MPSImage *__nonnull) sourceImage
+                                                                             sourceStates: (NSArray <MPSState *> *__nullable) sourceStates
+                                                                         destinationImage: (MPSImage *__nonnull) destinationImage;
+@end    /* MPSCNNGroupNormalization */
+
+/*!
+ *  @class      MPSCNNGroupNormalizationGradient
+ *  @dependency This depends on Metal.framework
+ *  @discussion This kernel executes a gradient pass corresponding to MPSCNNGroupNormalization.
+ *
+ */
+MPS_CLASS_AVAILABLE_STARTING( macos(10.15), ios(13.0), uikitformac(13.0), tvos(13.0))
+@interface MPSCNNGroupNormalizationGradient : MPSCNNGradientKernel
+
+@end    /* MPSCNNGroupNormalizationGradient */
+#ifdef __cplusplus
+}
+#endif
+
+
+#endif /* MPSCNNGroupNormalization_h */
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSCNNInstanceNormalization.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSCNNInstanceNormalization.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSCNNInstanceNormalization.h	2018-10-19 17:06:40.000000000 -0400
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSCNNInstanceNormalization.h	2019-06-02 01:41:23.000000000 -0400
@@ -28,7 +28,7 @@
  *              ensure that the state captures all information necessary to
  *              execute the corresponding gradient pass.
  */
-MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), tvos(11.3))
+MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3))
 @interface MPSCNNInstanceNormalizationGradientState : MPSNNGradientState
 
 /*! @abstract The MPSCNNInstanceNormalization object that created this state object. */
@@ -81,14 +81,14 @@
 @end    /* MPSCNNInstanceNormalizationGradientState */
     
 typedef NSArray<MPSCNNInstanceNormalizationGradientState*>  MPSCNNInstanceNormalizationGradientStateBatch
-    MPS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), tvos(11.3));
+    MPS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3));
     
 /*! @protocol   MPSCNNInstanceNormalizationDataSource
  *  @abstract   The MPSCNNInstanceNormalizationDataSource protocol declares the methods that an
  *              instance of MPSCNNInstanceNormalization uses to initialize the
  *              scale factors (gamma) and bias terms (beta).
  */
-MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), tvos(11.3))
+MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3))
 @protocol MPSCNNInstanceNormalizationDataSource <NSObject, NSCopying>
 
 @required
@@ -172,7 +172,17 @@
      *  @result     A pointer to a copy of this data source.
      */
     - (nonnull instancetype) copyWithZone:(nullable NSZone *)zone
-                                   device:(nullable id <MTLDevice>) device MPS_AVAILABLE_STARTING(macos(10.14), ios(12.0), tvos(12.0));
+                                   device:(nullable id <MTLDevice>) device MPS_AVAILABLE_STARTING(macos(10.14), ios(12.0), uikitformac(13.0), tvos(12.0));
+    
+    /*! @abstract   Alerts the data source that the data will be needed soon
+     *  @return     Returns YES on success.  If NO is returned, expect MPS
+     *              object construction to fail.
+     */
+    -(BOOL) load MPS_AVAILABLE_STARTING(macos(10.15), ios(13), uikitformac(13), tvos(13));
+    
+    /*! @abstract   Alerts the data source that the data is no longer needed
+     */
+    -(void) purge MPS_AVAILABLE_STARTING(macos(10.15), ios(13), uikitformac(13), tvos(13));
 @end    // MPSCNNInstanceNormalizationDataSource
     
 /*!
@@ -185,7 +195,7 @@
  *                  for each channel:
  *                      y = (x - mean) * gamma / sqrt(variance + epsilon) + beta;
  */
-MPS_CLASS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), tvos(11.3))
+MPS_CLASS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3))
 @interface MPSCNNInstanceNormalization : MPSCNNKernel
 /*! @property   epsilon
  *  @abstract   The epsilon value used to bias the variance when normalizing.
@@ -229,12 +239,12 @@
  */
 -(void) reloadDataSource: (__nonnull id<MPSCNNInstanceNormalizationDataSource>) dataSource
 MPS_AVAILABLE_STARTING_BUT_DEPRECATED( "Please use -reloadGammaAndBetaFromDataSource instead.",
-                                      macos(10.13.4, 10.14), ios(11.3,12.0), tvos(11.3, 12.0));
+                                      macos(10.13.4, 10.14), ios(11.3,12.0), tvos(11.3, 12.0))  MPS_UNAVAILABLE(uikitformac);
 
 /*!
  *  @abstract   Reinitialize the filter using the data source provided at kernel initialization.
  */
--(void) reloadGammaAndBetaFromDataSource MPS_AVAILABLE_STARTING(macos(10.14), ios(12.0), tvos(12.0));
+-(void) reloadGammaAndBetaFromDataSource MPS_AVAILABLE_STARTING(macos(10.14), ios(12.0), uikitformac(13.0), tvos(12.0));
 
 /*!
  *  @abstract   Reload data using new gamma and beta terms contained within an
@@ -271,7 +281,7 @@
  *  @discussion This kernel executes a gradient pass corresponding to MPSCNNInstanceNormalization.
  *
  */
-MPS_CLASS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), tvos(11.3))
+MPS_CLASS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3))
 @interface MPSCNNInstanceNormalizationGradient : MPSCNNGradientKernel
 
 @end    /* MPSCNNInstanceNormalizationGradient */
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSCNNKernel.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSCNNKernel.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSCNNKernel.h	2018-10-16 01:39:15.000000000 -0400
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSCNNKernel.h	2019-06-01 16:44:13.000000000 -0400
@@ -63,7 +63,7 @@
  *              the <MPSDeviceProvider> protocol.  To accomplish this you will likely need to subclass your
  *              unarchiver to add this method.
  */
-MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(10.0), tvos(10.0))
+MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(10.0), uikitformac(13.0), tvos(10.0))
 @interface MPSCNNKernel : MPSKernel
 
 /*! @abstract   Standard init with default properties per filter type
@@ -224,11 +224,11 @@
  *              rather than the source coordinate frame.
  */
 @property(readonly, nonatomic) BOOL                     isBackwards
-                    MPS_AVAILABLE_STARTING( macos(10.13), ios(11.0), tvos(11.0));
+                    MPS_AVAILABLE_STARTING( macos(10.13), ios(11.0), uikitformac(13.0), tvos(11.0));
 
 /*! @abstract   Returns true if the -encode call modifies the state object it accepts.  */
 @property (readonly, nonatomic) BOOL                    isStateModified
-                    MPS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), tvos(11.3));
+                    MPS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3));
 
 /*! @property   padding
  *  @abstract   The padding method used by the filter
@@ -237,13 +237,13 @@
  *              -encode methods that return a MPSImage from the left hand side.
  */
 @property (readwrite, nonatomic, nonnull, retain) id <MPSNNPadding>    padding
-                    MPS_AVAILABLE_STARTING( macos(10.13), ios(11.0), tvos(11.0));
+                    MPS_AVAILABLE_STARTING( macos(10.13), ios(11.0), uikitformac(13.0), tvos(11.0));
 
 /*! @abstract   Method to allocate the result image for -encodeToCommandBuffer:sourceImage:
  *  @discussion Default: MPSTemporaryImage.defaultAllocator
  */
 @property (readwrite, nonatomic, retain, nonnull) id <MPSImageAllocator> destinationImageAllocator
-                    MPS_AVAILABLE_STARTING( macos(10.13), ios(11.0), tvos(11.0));
+                    MPS_AVAILABLE_STARTING( macos(10.13), ios(11.0), uikitformac(13.0), tvos(11.0));
 
 
 
@@ -258,7 +258,7 @@
  *  @return     A new MPSKernel object, or nil if failure. */
 -(nullable instancetype) initWithCoder:(NSCoder * __nonnull)aDecoder
                                 device:(nonnull id <MTLDevice>) device NS_DESIGNATED_INITIALIZER
-                            MPS_AVAILABLE_STARTING(macos(10.13), ios(11.0), tvos(11.0));
+                            MPS_AVAILABLE_STARTING(macos(10.13), ios(11.0), uikitformac(13.0), tvos(11.0));
 
 
 /*! @abstract   Encode a MPSCNNKernel into a command Buffer.  The operation shall proceed out-of-place.
@@ -284,7 +284,7 @@
                   sourceImage: (MPSImage * __nonnull) sourceImage
              destinationState: (MPSState * __nonnull) destinationState
              destinationImage: (MPSImage * __nonnull) destinationImage
-    MPS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), tvos(11.3))
+    MPS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3))
     MPS_SWIFT_NAME( encode(commandBuffer:sourceImage:destinationState:destinationImage:));
 
 /*! @abstract   Encode a MPSCNNKernel into a command Buffer.  The operation shall proceed out-of-place.
@@ -298,7 +298,7 @@
 -(void) encodeBatchToCommandBuffer: (nonnull id <MTLCommandBuffer>) commandBuffer
                       sourceImages: (MPSImageBatch * __nonnull) sourceImages
                  destinationImages: (MPSImageBatch * __nonnull) destinationImages
-                MPS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), tvos(11.3))
+                MPS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3))
                 MPS_SWIFT_NAME( encodeBatch(commandBuffer:sourceImages:destinationImages:));
 
 /*! @abstract   Encode a MPSCNNKernel with a destination state into a command Buffer.
@@ -314,7 +314,7 @@
                       sourceImages: (MPSImageBatch * __nonnull) sourceImages
                  destinationStates: (MPSStateBatch * __nullable) destinationStates
                  destinationImages: (MPSImageBatch * __nonnull) destinationImages
-                MPS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), tvos(11.3))    // added in .5 support update
+                MPS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3))    // added in .5 support update
                 MPS_SWIFT_NAME( encodeBatch(commandBuffer:sourceImages:destinationStates:destinationImages:));
 
 
@@ -339,7 +339,7 @@
  */
 -(MPSImage * __nonnull) encodeToCommandBuffer: (nonnull id <MTLCommandBuffer>) commandBuffer
                                   sourceImage: (MPSImage *  __nonnull) sourceImage
-                    MPS_AVAILABLE_STARTING( macos(10.13), ios(11.0), tvos(11.0))
+                    MPS_AVAILABLE_STARTING( macos(10.13), ios(11.0), uikitformac(13.0), tvos(11.0))
                     MPS_SWIFT_NAME( encode(commandBuffer:sourceImage:));
 
 /*! @abstract       Encode a MPSCNNKernel into a command Buffer. Create a texture and state to hold the results and return them.
@@ -366,7 +366,7 @@
                                   sourceImage: (MPSImage *  __nonnull) sourceImage
                              destinationState: (__autoreleasing MPSState * __nullable * __nonnull) outState
                   destinationStateIsTemporary: (BOOL) isTemporary
-        MPS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), tvos(11.3))
+        MPS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3))
         MPS_SWIFT_NAME( encode(commandBuffer:sourceImage:destinationState:destinationStateIsTemporary:));
 
 
@@ -391,7 +391,7 @@
  */
 -(MPSImageBatch * __nonnull) encodeBatchToCommandBuffer: (nonnull id <MTLCommandBuffer>) commandBuffer
                                            sourceImages: (MPSImageBatch *  __nonnull) sourceImages
-                        MPS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), tvos(11.3))
+                        MPS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3))
                         MPS_SWIFT_NAME( encodeBatch(commandBuffer:sourceImages:));
 
 /*! @abstract       Encode a MPSCNNKernel into a command Buffer. Create a MPSImageBatch and MPSStateBatch to hold the results and return them.
@@ -426,7 +426,7 @@
                                            sourceImages: (MPSImageBatch *  __nonnull) sourceImages
                                       destinationStates: (__autoreleasing MPSStateBatch * __nullable * __nonnull) outStates
                             destinationStateIsTemporary: (BOOL) isTemporary
-                MPS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), tvos(11.3))  // added in .5 support update
+                MPS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3))  // added in .5 support update
                 MPS_SWIFT_NAME( encodeBatch(commandBuffer:sourceImages:destinationStates:destinationStateIsTemporary:));
 
 /*! @abstract   Allocate a MPSState (subclass) to hold the results from a -encodeBatchToCommandBuffer... operation
@@ -495,12 +495,12 @@
                                       sourceStates: (NSArray <MPSState *> *__nullable) sourceStates
                                   destinationImage: (MPSImage *__nonnull) destinationImage
                         MPS_SWIFT_NAME( resultState(sourceImage:sourceStates:destinationImage:))
-                        MPS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), tvos(11.3));
+                        MPS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3));
 -(MPSStateBatch * __nullable) resultStateBatchForSourceImage: (MPSImageBatch * __nonnull) sourceImage
                                                 sourceStates: (NSArray<MPSStateBatch *> * __nullable) sourceStates
                                             destinationImage: (MPSImageBatch *__nonnull) destinationImage
                         MPS_SWIFT_NAME( resultStateBatch(sourceImage:sourceStates:destinationImage:))
-                        MPS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), tvos(11.3));
+                        MPS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3));
 
 
 /*! @abstract   Allocate a temporary MPSState (subclass) to hold the results from a -encodeBatchToCommandBuffer... operation
@@ -571,13 +571,13 @@
                                                   sourceImage: (MPSImage *__nonnull) sourceImage
                                                  sourceStates: (NSArray <MPSState *> *__nullable) sourceStates
                                              destinationImage: (MPSImage *__nonnull) destinationImage
-                         MPS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), tvos(11.3))
+                         MPS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3))
                          MPS_SWIFT_NAME( temporaryResultState(commandBuffer:sourceImage:sourceStates:destinationImage:));
 -(MPSStateBatch * __nullable) temporaryResultStateBatchForCommandBuffer: (nonnull id <MTLCommandBuffer>) commandBuffer
                                                             sourceImage: (MPSImageBatch *__nonnull) sourceImage
                                                            sourceStates: (NSArray <MPSStateBatch *> *__nullable) sourceStates
                                                        destinationImage: (MPSImageBatch *__nonnull) destinationImage
-                            MPS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), tvos(11.3))
+                            MPS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3))
                             MPS_SWIFT_NAME( temporaryResultStateBatch(commandBuffer:sourceImage:sourceStates:destinationImage:));
 
 /*! @abstract   Returns YES if the same state is used for every operation in a batch
@@ -585,7 +585,7 @@
  *              (and different) state to go with it. Set to YES to avoid allocating
  *              redundant state in the case when the same state is used all the time.
  *              Default: NO    */
--(BOOL)     isResultStateReusedAcrossBatch MPS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), tvos(11.3));
+-(BOOL)     isResultStateReusedAcrossBatch MPS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3));
 
 /*! @abstract   Returns YES if the filter must be run over the entire batch before its
  *              results may be used
@@ -616,7 +616,7 @@
  *
  *              Default: NO
  */
--(BOOL)     appendBatchBarrier MPS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), tvos(11.3));
+-(BOOL)     appendBatchBarrier MPS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3));
 
 /*! @abstract   Get a suggested destination image descriptor for a source image
  *  @discussion Your application is certainly free to pass in any destinationImage
@@ -695,9 +695,33 @@
  */
 -(MPSImageDescriptor*__nonnull) destinationImageDescriptorForSourceImages: (NSArray<MPSImage *> * __nonnull) sourceImages
                                                              sourceStates: (NSArray<MPSState *> * __nullable) sourceStates
-                                MPS_AVAILABLE_STARTING( macos(10.13), ios(11.0), tvos(11.0))
+                                MPS_AVAILABLE_STARTING( macos(10.13), ios(11.0), uikitformac(13.0), tvos(11.0))
                                 MPS_SWIFT_NAME( destinationImageDescriptor(sourceImages:sourceStates:));
 
+
+/*! @abstract   The size of extra MPS heap storage allocated while the kernel is encoding
+ *  @discussion This is best effort and just describes things that are likely to end up on the MPS heap. It does not
+ *              describe all allocation done by the -encode call.  It is intended for use with high water calculations
+ *              for MTLHeap sizing. Allocations are typically for temporary storage needed for multipass algorithms.
+ *              This interface should not be used to detect multipass algorithms. */
+-(NSUInteger) encodingStorageSizeForSourceImage: (MPSImage *__nonnull) sourceImage
+                                   sourceStates: (NSArray <MPSState *> *__nullable) sourceStates
+                               destinationImage: (MPSImage *__nullable) destinationImage
+            MPS_AVAILABLE_STARTING( macos(10.15), ios(13.0), uikitformac(13.0), tvos(13.0))
+            MPS_SWIFT_NAME( encodingStorageSize(sourceImage:sourceStates:destinationImage:));
+
+/*! @abstract   The size of extra MPS heap storage allocated while the kernel is encoding a batch
+ *  @discussion This is best effort and just describes things that are likely to end up on the MPS heap. It does not
+ *              describe all allocation done by the -encode call.  It is intended for use with high water calculations
+ *              for MTLHeap sizing. Allocations are typically for temporary storage needed for multipass algorithms.
+ *              This interface should not be used to detect multipass algorithms.  */
+-(NSUInteger) batchEncodingStorageSizeForSourceImage: (MPSImageBatch * __nonnull) sourceImage
+                                        sourceStates: (NSArray<MPSStateBatch *> * __nullable) sourceStates
+                                    destinationImage: (MPSImageBatch *__nullable) destinationImage
+            MPS_AVAILABLE_STARTING( macos(10.15), ios(13.0), uikitformac(13.0), tvos(13.0))
+            MPS_SWIFT_NAME( batchEncodingStorageSize(sourceImage:sourceStates:destinationImage:));
+
+
 @end
 
 
@@ -707,7 +731,7 @@
  *  @abstract   Describes a convolution neural network kernel.
  *  @discussion A MPSCNNKernel consumes two MPSImages, primary and secondary, and produces one MPSImage.
  */
-MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(11.0), tvos(11.0))
+MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(11.0), uikitformac(13.0), tvos(11.0))
 @interface MPSCNNBinaryKernel : MPSKernel
 
 /*! @abstract   Standard init with default properties per filter type
@@ -783,7 +807,7 @@
  *              E.g. if the MPSCNNConvolution inputs 32 channels, and the source has 64 channels, then it is an error to set
  *              primarySourceFeatureChannelOffset > 32.
  */
-@property (readwrite, nonatomic) NSUInteger              primarySourceFeatureChannelOffset MPS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), tvos(11.3));
+@property (readwrite, nonatomic) NSUInteger              primarySourceFeatureChannelOffset MPS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3));
 
 /*! @property   secondarySourceFeatureChannelOffset
  *  @abstract   The number of channels in the secondary source MPSImage to skip before reading the input.
@@ -800,7 +824,7 @@
  *              E.g. if the MPSCNNConvolution inputs 32 channels, and the source has 64 channels, then it is an error to set
  *              primarySourceFeatureChannelOffset > 32.
  */
-@property (readwrite, nonatomic) NSUInteger              secondarySourceFeatureChannelOffset MPS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), tvos(11.3));
+@property (readwrite, nonatomic) NSUInteger              secondarySourceFeatureChannelOffset MPS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3));
 
 /*! @property   primarySourceFeatureChannelMaxCount
  *  @abstract   The maximum number of channels in the primary source MPSImage to use
@@ -850,7 +874,7 @@
  *              result pixel. If the MPSCNNKernel does not have a filter window, then
  *              1 will be returned.
  */
-@property (readonly, nonatomic) NSUInteger              primaryKernelWidth MPS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), tvos(11.3));
+@property (readonly, nonatomic) NSUInteger              primaryKernelWidth MPS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3));
 
 /*! @property   primaryKernelHeight
  *  @abstract   The height of the MPSCNNBinaryKernel filter window
@@ -858,7 +882,7 @@
  *              result pixel. If the MPSCNNKernel does not have a filter window, then
  *              1 will be returned.
  */
-@property (readonly, nonatomic) NSUInteger              primaryKernelHeight MPS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), tvos(11.3));
+@property (readonly, nonatomic) NSUInteger              primaryKernelHeight MPS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3));
 
 /*! @property   kernelWidth
  *  @abstract   The width of the MPSCNNBinaryKernel filter window for the second image source
@@ -866,7 +890,7 @@
  *              result pixel. If the MPSCNNBinaryKernel does not have a filter window, then
  *              1 will be returned.
  */
-@property (readonly, nonatomic) NSUInteger              secondaryKernelWidth MPS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), tvos(11.3));
+@property (readonly, nonatomic) NSUInteger              secondaryKernelWidth MPS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3));
 
 /*! @property   kernelHeight
  *  @abstract   The height of the MPSCNNBinaryKernel filter window for the second image source
@@ -874,7 +898,7 @@
  *              result pixel. If the MPSCNNBinaryKernel does not have a filter window, then
  *              1 will be returned.
  */
-@property (readonly, nonatomic) NSUInteger              secondaryKernelHeight MPS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), tvos(11.3));
+@property (readonly, nonatomic) NSUInteger              secondaryKernelHeight MPS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3));
 
 
 /*! @property   primaryStrideInPixelsX
@@ -882,50 +906,50 @@
  *              for the primary source image
  *  @discussion If the filter does not do up or downsampling, 1 is returned.
  */
-@property(readwrite, nonatomic) NSUInteger              primaryStrideInPixelsX MPS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), tvos(11.3));
+@property(readwrite, nonatomic) NSUInteger              primaryStrideInPixelsX MPS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3));
 
 /*! @property   primaryStrideInPixelsY
  *  @abstract   The downsampling (or upsampling if a backwards filter) factor in the vertical dimension
  *              for the primary source image
  *  @discussion If the filter does not do up or downsampling, 1 is returned.
  */
-@property(readwrite, nonatomic) NSUInteger              primaryStrideInPixelsY MPS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), tvos(11.3));
+@property(readwrite, nonatomic) NSUInteger              primaryStrideInPixelsY MPS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3));
 
 /*! @property   secondaryStrideInPixelsX
  *  @abstract   The downsampling (or upsampling if a backwards filter) factor in the horizontal dimension
  *              for the secondary source image
  *  @discussion If the filter does not do up or downsampling, 1 is returned.
  */
-@property(readwrite, nonatomic) NSUInteger              secondaryStrideInPixelsX MPS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), tvos(11.3));
+@property(readwrite, nonatomic) NSUInteger              secondaryStrideInPixelsX MPS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3));
 
 /*! @property   secondaryStrideInPixelsY
  *  @abstract   The downsampling (or upsampling if a backwards filter) factor in the vertical dimension
  *              for the secondary source image
  *  @discussion If the filter does not do up or downsampling, 1 is returned.
  */
-@property(readwrite, nonatomic) NSUInteger              secondaryStrideInPixelsY MPS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), tvos(11.3));
+@property(readwrite, nonatomic) NSUInteger              secondaryStrideInPixelsY MPS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3));
 
 /*! @property   dilationRateX
  *  @abstract   Stride in source coordinates from one kernel tap to the next in the X dimension.
  */
-@property(readonly, nonatomic) NSUInteger               primaryDilationRateX MPS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), tvos(11.3));
+@property(readonly, nonatomic) NSUInteger               primaryDilationRateX MPS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3));
 
 /*! @property   dilationRate
  *  @abstract   Stride in source coordinates from one kernel tap to the next in the Y dimension.
  */
-@property(readonly, nonatomic) NSUInteger               primaryDilationRateY MPS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), tvos(11.3));
+@property(readonly, nonatomic) NSUInteger               primaryDilationRateY MPS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3));
 
 /*! @property   dilationRateX
  *  @abstract   Stride in source coordinates from one kernel tap to the next in the X dimension.
  *  @discussion As applied to the secondary source image.
  */
-@property(readonly, nonatomic) NSUInteger               secondaryDilationRateX MPS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), tvos(11.3));
+@property(readonly, nonatomic) NSUInteger               secondaryDilationRateX MPS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3));
 
 /*! @property   dilationRate
  *  @abstract   Stride in source coordinates from one kernel tap to the next in the Y dimension.
  *  @discussion As applied to the secondary source image.
  */
-@property(readonly, nonatomic) NSUInteger               secondaryDilationRateY MPS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), tvos(11.3));
+@property(readonly, nonatomic) NSUInteger               secondaryDilationRateY MPS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3));
 
 
 /*! @property   isBackwards
@@ -936,7 +960,7 @@
 
 /*! @abstract   Returns true if the -encode call modifies the state object it accepts.  */
 @property (readonly, nonatomic) BOOL                    isStateModified
-        MPS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), tvos(11.3));
+        MPS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3));
 
 
 /*! @property   padding
@@ -998,7 +1022,7 @@
                      primaryImages: (MPSImageBatch * __nonnull) primaryImages
                    secondaryImages: (MPSImageBatch * __nonnull) secondaryImages
                  destinationImages: (MPSImageBatch * __nonnull) destinationImages
-                MPS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), tvos(11.3))
+                MPS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3))
                 MPS_SWIFT_NAME( encodeBatch(commandBuffer:primaryImages:secondaryImages:destinationImages:));
 
 /*! @abstract       Encode a MPSCNNKernel into a command Buffer. Create a texture to hold the result and return it.
@@ -1046,7 +1070,7 @@
 -(MPSImageBatch * __nonnull) encodeBatchToCommandBuffer: (nonnull id <MTLCommandBuffer>) commandBuffer
                                           primaryImages: (MPSImageBatch * __nonnull) primaryImage
                                         secondaryImages: (MPSImageBatch * __nonnull) secondaryImage
-                        MPS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), tvos(11.3))
+                        MPS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3))
                         MPS_SWIFT_NAME( encodeBatch(commandBuffer:primaryImages:secondaryImages:));
 
 /*! @abstract       Encode a MPSCNNKernel into a command Buffer. Create a texture and state to hold the results and return them.
@@ -1077,7 +1101,7 @@
                              destinationState: (__autoreleasing MPSState * __nullable * __nonnull) outState
                   destinationStateIsTemporary: (BOOL) isTemporary
                     MPS_SWIFT_NAME( encode(commandBuffer:primaryImage:secondaryImage:destinationState:destinationStateIsTemporary:))
-                    MPS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), tvos(11.3));
+                    MPS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3));
 
 /*! @abstract       Encode a MPSCNNKernel into a command Buffer. Create a texture and state to hold the results and return them.
  *  @discussion     In the first iteration on this method, encodeToCommandBuffer:sourceImage:destinationState:destinationImage:
@@ -1107,7 +1131,7 @@
                                       destinationStates: (__autoreleasing MPSStateBatch * __nullable * __nonnull) outState
                             destinationStateIsTemporary: (BOOL) isTemporary
             MPS_SWIFT_NAME( encodeBatch(commandBuffer:primaryImages:secondaryImages:destinationStates:destinationStateIsTemporary:))
-            MPS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), tvos(11.3));
+            MPS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3));
 
 
 
@@ -1149,14 +1173,14 @@
                                        sourceStates: (NSArray <MPSState *> *__nullable) sourceStates
                                    destinationImage: (MPSImage * __nonnull) destinationImage
                             MPS_SWIFT_NAME( resultState(primaryImage:secondaryImage:sourceStates:destinationImage:))
-                            MPS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), tvos(11.3));
+                            MPS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3));
 
 -(MPSStateBatch * __nullable) resultStateBatchForPrimaryImage: (MPSImageBatch * __nonnull) primaryImage
                                                secondaryImage: (MPSImageBatch * __nonnull) secondaryImage
                                                  sourceStates: (NSArray <MPSStateBatch *> *__nullable) sourceStates
                                              destinationImage: (MPSImageBatch * __nonnull) destinationImage
                             MPS_SWIFT_NAME( resultStateBatch(primaryImage:secondaryImage:sourceStates:destinationImage:))
-                            MPS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), tvos(11.3));
+                            MPS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3));
 
 
 /*! @abstract   Allocate a temporary MPSState (subclass) to hold the results from a -encodeBatchToCommandBuffer... operation
@@ -1199,7 +1223,7 @@
                                                secondaryImage: (MPSImage *__nonnull) secondaryImage
                                                  sourceStates: (NSArray <MPSState *> *__nullable) sourceStates
                                              destinationImage: (MPSImage *__nonnull) destinationImage
-                        MPS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), tvos(11.3))
+                        MPS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3))
                         MPS_SWIFT_NAME( temporaryResultState(commandBuffer:primaryImage:secondaryImage:sourceStates:destinationImage:));
 
 -(MPSStateBatch * __nullable) temporaryResultStateBatchForCommandBuffer: (nonnull id <MTLCommandBuffer>) commandBuffer
@@ -1207,7 +1231,7 @@
                                                          secondaryImage: (MPSImageBatch *__nonnull) secondaryImage
                                                            sourceStates: (NSArray <MPSStateBatch *> *__nullable) sourceStates
                                                        destinationImage: (MPSImageBatch *__nonnull) destinationImage
-                        MPS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), tvos(11.3))
+                        MPS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3))
                         MPS_SWIFT_NAME( temporaryResultStateBatch(commandBuffer:primaryImage:secondaryImage:sourceStates:destinationImage:));
 
 /*! @abstract   Returns YES if the same state is used for every operation in a batch
@@ -1215,7 +1239,7 @@
  *              (and different) state to go with it. Set to YES to avoid allocating
  *              redundant state in the case when the same state is used all the time.
  *              Default: NO    */
--(BOOL)     isResultStateReusedAcrossBatch MPS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), tvos(11.3));
+-(BOOL)     isResultStateReusedAcrossBatch MPS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3));
 
 /*! @abstract   Returns YES if the filter must be run over the entire batch before its
  *              results may be considered complete
@@ -1233,7 +1257,7 @@
  *
  *              Default: NO
  */
--(BOOL)     appendBatchBarrier MPS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), tvos(11.3));
+-(BOOL)     appendBatchBarrier MPS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3));
 
 /*! @abstract   Get a suggested destination image descriptor for a source image
  *  @discussion Your application is certainly free to pass in any destinationImage
@@ -1313,6 +1337,30 @@
 -(MPSImageDescriptor*__nonnull) destinationImageDescriptorForSourceImages: (NSArray<MPSImage *> * __nonnull) sourceImages
                                                              sourceStates: (NSArray<MPSState *> * __nullable) sourceStates;
 
+/*! @abstract   The size of extra MPS heap storage allocated while the kernel is encoding
+ *  @discussion This is best effort and just describes things that are likely to end up on the MPS heap. It does not
+ *              describe all allocation done by the -encode call.  It is intended for use with high water calculations
+ *              for MTLHeap sizing. Allocations are typically for temporary storage needed for multipass algorithms.
+ *              This interface should not be used to detect multipass algorithms.  */
+-(NSUInteger) encodingStorageSizeForPrimaryImage: (MPSImage *__nonnull) primaryImage
+                                  secondaryImage: (MPSImage *__nonnull) secondaryImage
+                                    sourceStates: (NSArray <MPSState *> *__nullable) sourceStates
+                                destinationImage: (MPSImage *__nullable) destinationImage
+    MPS_AVAILABLE_STARTING( macos(10.15), ios(13.0), uikitformac(13.0), tvos(13.0))
+    MPS_SWIFT_NAME( encodingStorageSize(primaryImage:secondaryImage:sourceStates:destinationImage:));
+
+/*! @abstract   The size of extra MPS heap storage allocated while the kernel is encoding a batch
+ *  @discussion This is best effort and just describes things that are likely to end up on the MPS heap. It does not
+ *              describe all allocation done by the -encode call.  It is intended for use with high water calculations
+ *              for MTLHeap sizing. Allocations are typically for temporary storage needed for multipass algorithms.
+ *              This interface should not be used to detect multipass algorithms.  */
+-(NSUInteger) batchEncodingStorageSizeForPrimaryImage: (MPSImageBatch * __nonnull) primaryImage
+                                       secondaryImage: (MPSImageBatch * __nonnull) secondaryImage
+                                         sourceStates: (NSArray<MPSStateBatch *> * __nullable) sourceStates
+                                     destinationImage: (MPSImageBatch *__nullable) destinationImage
+    MPS_AVAILABLE_STARTING( macos(10.15), ios(13.0), uikitformac(13.0), tvos(13.0))
+    MPS_SWIFT_NAME( batchEncodingStorageSize(primaryImage:secondaryImage:sourceStates:destinationImage:));
+
 @end
 
 
@@ -1363,7 +1411,7 @@
  *              is called.
  */
 
-MPS_CLASS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), tvos(11.3))
+MPS_CLASS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3))
 @interface MPSCNNGradientKernel : MPSCNNBinaryKernel
 
 /*! @abstract   Standard init with default properties per filter type
@@ -1530,5 +1578,669 @@
 
 #pragma mark -
 
+/*!
+ *  @class      MPSCNNMultiaryKernel
+ *  @dependency This depends on Metal.framework
+ *  @abstract   Describes a  neural network kernel with multiple image sources.
+ *  @discussion A MPSCNNKernel consumes multiple MPSImages, possibly a MPSState, and produces one MPSImage.
+ */
+MPS_CLASS_AVAILABLE_STARTING( macos(10.15), ios(13.0), uikitformac(13.0), tvos(13.0))
+@interface MPSCNNMultiaryKernel : MPSKernel
+
+/*! @abstract   Standard init with default properties per filter type
+ *  @param      device      The device that the filter will be used on. May not be NULL.
+ *  @param      sourceCount The number of source images or MPSImageBatches
+ *  @result     A pointer to the newly initialized object. This will fail, returning
+ *              nil if the device is not supported. Devices must be
+ *              MTLFeatureSet_iOS_GPUFamily2_v1 or later.
+ */
+-(nonnull instancetype) initWithDevice: (nonnull id <MTLDevice>) device
+                           sourceCount: (NSUInteger) sourceCount NS_DESIGNATED_INITIALIZER;
+
+-(nonnull instancetype) initWithDevice: (nonnull id <MTLDevice>) device NS_UNAVAILABLE;
+
+/*! @abstract   The number of source images accepted by the kernel */
+@property (readonly, nonatomic) NSUInteger  sourceCount;
+
+/*! @property   clipRect
+ *  @abstract   An optional clip rectangle to use when writing data. Only the pixels in the rectangle will be overwritten.
+ *  @discussion A MTLRegion that indicates which part of the destination to overwrite. If the clipRect does not lie
+ *              completely within the destination image, the intersection between clip rectangle and destination bounds is
+ *              used.   Default: MPSRectNoClip (MPSKernel::MPSRectNoClip) indicating the entire image.
+ *              clipRect.origin.z is the index of starting destination image in batch processing mode. clipRect.size.depth
+ *              is the number of images to process in batch processing mode.
+ *
+ *              See Also: @ref subsubsection_clipRect
+ */
+@property (readwrite, nonatomic) MTLRegion               clipRect;
+
+/*! @property   destinationFeatureChannelOffset
+ *  @abstract   The number of channels in the destination MPSImage to skip before writing output.
+ *  @discussion This is the starting offset into the destination image in the feature channel dimension
+ *              at which destination data is written.
+ *              This allows an application to pass a subset of all the channels in MPSImage as output of MPSKernel.
+ *              E.g. Suppose MPSImage has 24 channels and a MPSKernel outputs 8 channels. If
+ *              we want channels 8 to 15 of this MPSImage to be used as output, we can set destinationFeatureChannelOffset = 8.
+ *              Note that this offset applies independently to each image when the MPSImage
+ *              is a container for multiple images and the MPSCNNKernel is processing multiple images (clipRect.size.depth > 1).
+ *              The default value is 0 and any value specifed shall be a multiple of 4. If MPSKernel outputs N channels,
+ *              destination image MUST have at least destinationFeatureChannelOffset + N channels. Using a destination
+ *              image with insufficient number of feature channels result in an error.
+ *              E.g. if the MPSCNNConvolution outputs 32 channels, and destination has 64 channels, then it is an error to set
+ *              destinationFeatureChannelOffset > 32.
+ */
+@property (readwrite, nonatomic) NSUInteger              destinationFeatureChannelOffset;
+
+/*! @property   isBackwards
+ *  @abstract   YES if the filter operates backwards.
+ *  @discussion This influences how strideInPixelsX/Y should be interpreted.
+ */
+@property(readonly, nonatomic) BOOL                     isBackwards;
+
+/*! @abstract   Returns true if the -encode call modifies the state object it accepts.  */
+@property (readonly, nonatomic) BOOL                    isStateModified;
+
+/*! @property   padding
+ *  @abstract   The padding method used by the filter
+ *  @discussion This influences how strideInPixelsX/Y should be interpreted.
+ *              Default:  MPSNNPaddingMethodAlignCentered | MPSNNPaddingMethodAddRemainderToTopLeft | MPSNNPaddingMethodSizeSame
+ *              Some object types (e.g. MPSCNNFullyConnected) may override this default with something appropriate to its operation.
+ */
+@property (readwrite, nonatomic, nonnull, retain) id <MPSNNPadding>    padding;
+
+/*! @abstract   Method to allocate the result image for -encodeToCommandBuffer:sourceImage:
+ *  @discussion Default: MPSTemporaryImage.defaultAllocator
+ */
+@property (readwrite, nonatomic, retain, nonnull) id <MPSImageAllocator>  destinationImageAllocator;
+
+
+/*! @abstract   The positon of the destination clip rectangle origin relative to each source buffer
+ *  @discussion The offset is defined to be the position of clipRect.origin in source coordinates.
+ *              Default: {0,0,0}, indicating that the top left corners of the clipRect and source image align.
+ *              offset.z is the index of starting source image in batch processing mode.
+ *  @param      index   The index of the source image described by the offset
+ *  @return     A MPSOffset for that image */
+-(MPSOffset)  offsetAtIndex: (NSUInteger) index;
+
+/*! @abstract   Set the positon of the destination clip rectangle origin relative to each source buffer
+ *  @discussion The offset is defined to be the position of clipRect.origin in source coordinates.
+ *              Default: {0,0,0}, indicating that the top left corners of the clipRect and source image align.
+ *              offset.z is the index of starting source image in batch processing mode.
+ *  @param      offset  The new offset
+ *  @param      index   The index of the source image described by the offset */
+-(void)  setOffset: (MPSOffset) offset
+           atIndex: (NSUInteger) index;
+
+/*! @abstract   The number of channels in the source MPSImage to skip before reading the input.
+ *  @discussion This is the starting offset into the  source image in the feature channel dimension
+ *              at which source data is read. Unit: feature channels
+ *              This allows an application to read a subset of all the channels in MPSImage as input of MPSKernel.
+ *              E.g. Suppose MPSImage has 24 channels and a MPSKernel needs to read 8 channels. If
+ *              we want channels 8 to 15 of this MPSImage to be used as input, we can set sourceFeatureChannelOffset[0] = 8.
+ *              Note that this offset applies independently to each image when the MPSImage
+ *              is a container for multiple images and the MPSCNNKernel is processing multiple images (clipRect.size.depth > 1).
+ *              The default value is 0 and any value specifed shall be a multiple of 4. If MPSKernel inputs N channels,
+ *              the source image MUST have at least primarySourceFeatureChannelOffset + N channels. Using a source
+ *              image with insufficient number of feature channels will result in an error.
+ *              E.g. if the MPSCNNConvolution inputs 32 channels, and the source has 64 channels, then it is an error to set
+ *              primarySourceFeatureChannelOffset > 32.
+ *  @param      index   The index of the source image that the feature channel offset describes
+ *  @return     The source feature channel offset */
+-(NSUInteger) sourceFeatureChannelOffsetAtIndex: (NSUInteger) index;
+
+/*! @abstract   Set the number of channels in the source MPSImage to skip before reading the input.
+ *  @discussion This is the starting offset into the  source image in the feature channel dimension
+ *              at which source data is read. Unit: feature channels
+ *              This allows an application to read a subset of all the channels in MPSImage as input of MPSKernel.
+ *              E.g. Suppose MPSImage has 24 channels and a MPSKernel needs to read 8 channels. If
+ *              we want channels 8 to 15 of this MPSImage to be used as input, we can set sourceFeatureChannelOffset[0] = 8.
+ *              Note that this offset applies independently to each image when the MPSImage
+ *              is a container for multiple images and the MPSCNNKernel is processing multiple images (clipRect.size.depth > 1).
+ *              The default value is 0 and any value specifed shall be a multiple of 4. If MPSKernel inputs N channels,
+ *              the source image MUST have at least primarySourceFeatureChannelOffset + N channels. Using a source
+ *              image with insufficient number of feature channels will result in an error.
+ *              E.g. if the MPSCNNConvolution inputs 32 channels, and the source has 64 channels, then it is an error to set
+ *              primarySourceFeatureChannelOffset > 32.
+ *  @param      index   The index of the source image that the feature channel offset describes
+ *  @param      offset The source feature channel offset */
+-(void) setSourceFeatureChannelOffset: (NSUInteger) offset
+                              atIndex: (NSUInteger) index;
+
+/*! @abstract   The maximum number of channels in the source MPSImage to use
+ *  @discussion Most filters can insert a slice operation into the filter for free.
+ *              Use this to limit the size of the feature channel slice taken from
+ *              the input image. If the value is too large, it is truncated to be
+ *              the remaining size in the image after the sourceFeatureChannelOffset
+ *              is taken into account.  Default: ULONG_MAX
+ *  @param      index The index of the source image to which the max count refers
+ *  @return     The source feature channel max count */
+-(NSUInteger) sourceFeatureChannelMaxCountAtIndex: (NSUInteger) index;
+
+/*! @abstract   Set the maximum number of channels in the source MPSImage to use
+ *  @discussion Most filters can insert a slice operation into the filter for free.
+ *              Use this to limit the size of the feature channel slice taken from
+ *              the input image. If the value is too large, it is truncated to be
+ *              the remaining size in the image after the sourceFeatureChannelOffset
+ *              is taken into account.  Default: ULONG_MAX
+ *  @param      count The new source feature channel max count
+ *  @param      index The index of the source image to which the max count refers */
+-(void) setSourceFeatureChannelMaxCount: (NSUInteger) count
+                                atIndex: (NSUInteger) index;
+
+/*! @abstract   The MPSImageEdgeMode to use when texture reads stray off the edge of the primary source image
+ *  @discussion Most MPSKernel objects can read off the edge of the source image. This can happen
+ *              because of a negative offset property, because the offset + clipRect.size is larger
+ *              than the source image or because the filter looks at neighboring pixels, such as a
+ *              Convolution filter.   Default:  MPSImageEdgeModeZero.
+ *
+ *              See Also: @ref subsubsection_edgemode
+ *  @param      index   The index of the source image to which the edge mode refers
+ *  @return     The edge mode for that source image */
+-(MPSImageEdgeMode) edgeModeAtIndex: (NSUInteger) index;
+
+/*! @abstract   Set the MPSImageEdgeMode to use when texture reads stray off the edge of the primary source image
+ *  @discussion Most MPSKernel objects can read off the edge of the source image. This can happen
+ *              because of a negative offset property, because the offset + clipRect.size is larger
+ *              than the source image or because the filter looks at neighboring pixels, such as a
+ *              Convolution filter.   Default:  MPSImageEdgeModeZero.
+ *
+ *              See Also: @ref subsubsection_edgemode
+ *  @param      edgeMode    The new edge mode to use
+ *  @param      index       The index of the source image to which the edge mode refers */
+-(void) setEdgeMode: (MPSImageEdgeMode) edgeMode
+            atIndex: (NSUInteger) index;
+
+/*! @abstract   The width of the kernel filter window
+ *  @discussion This is the horizontal diameter of the region read by the filter for each
+ *              result pixel. If the MPSCNNKernel does not have a filter window, then
+ *              1 will be returned.
+ *  @param      index   The index of the source image to which the kernel width refers */
+-(NSUInteger) kernelWidthAtIndex: (NSUInteger) index;
+
+/*! @abstract   Set the width of the kernel filter window
+ *  @discussion This is the horizontal diameter of the region read by the filter for each
+ *              result pixel. If the MPSCNNKernel does not have a filter window, then
+ *              1 will be returned.
+ *  @param      width   The new width
+ *  @param      index   The index of the source image to which the kernel width refers */
+-(void) setKernelWidth: (NSUInteger) width
+               atIndex: (NSUInteger) index;
+
+/*! @abstract   The height of the kernel filter window
+ *  @discussion This is the horizontal diameter of the region read by the filter for each
+ *              result pixel. If the MPSCNNKernel does not have a filter window, then
+ *              1 will be returned.
+ *  @param      index   The index of the source image to which the kernel width refers */
+-(NSUInteger) kernelHeightAtIndex: (NSUInteger) index;
+
+/*! @abstract   Set the height of the kernel filter window
+ *  @discussion This is the horizontal diameter of the region read by the filter for each
+ *              result pixel. If the MPSCNNKernel does not have a filter window, then
+ *              1 will be returned.
+ *  @param      height   The new width
+ *  @param      index   The index of the source image to which the kernel width refers */
+-(void) setKernelHeight: (NSUInteger) height
+               atIndex: (NSUInteger) index;
+
+/*! @abstract   The downsampling factor in the horizontal dimension for the source image
+ *  @param      index   The index of the source Image
+ *  @discussion If the filter does not do up or downsampling, 1 is returned.
+ *  @return     The stride */
+-(NSUInteger) strideInPixelsXatIndex: (NSUInteger) index;
+
+/*! @abstract   The downsampling factor in the horizontal dimension for the source image
+ *  @discussion If the filter does not do up or downsampling, 1 is returned.  Default: 1
+ *  @param      index   The index of the source Image
+ *  @param      stride The stride for the source image */
+-(void) setStrideInPixelsX: (NSUInteger) stride
+                   atIndex: (NSUInteger) index;
+
+/*! @abstract   The downsampling factor in the vertical dimension for the source image
+ *  @param      index   The index of the source Image
+ *  @discussion If the filter does not do up or downsampling, 1 is returned.
+ *  @return     The stride */
+-(NSUInteger) strideInPixelsYatIndex: (NSUInteger) index;
+
+/*! @abstract   The downsampling factor in the vertical dimension for the source image
+ *  @discussion If the filter does not do up or downsampling, 1 is returned.  Default: 1
+ *  @param      index   The index of the source Image
+ *  @param      stride The stride for the source image */
+-(void) setStrideInPixelsY: (NSUInteger) stride
+                   atIndex: (NSUInteger) index;
+
+
+/*! @abstract   Stride in source coordinates from one kernel tap to the next in the X dimension.
+ *  @param      index   The index of the source image to which the dilation rate applies
+ *  @return     The dilation rate   */
+-(NSUInteger) dilationRateXatIndex: (NSUInteger) index;
+
+/*! @abstract   Set the stride in source coordinates from one kernel tap to the next in the X dimension.
+ *  @param      index   The index of the source image to which the dilation rate applies
+ *  @param      dilationRate The dilation rate   */
+-(void) setDilationRateX: (NSUInteger) dilationRate
+                 atIndex: (NSUInteger) index;
+
+/*! @abstract   Stride in source coordinates from one kernel tap to the next in the Y dimension.
+ *  @param      index   The index of the source image to which the dilation rate applies
+ *  @return     The dilation rate   */
+-(NSUInteger) dilationRateYatIndex: (NSUInteger) index;
+
+/*! @abstract   Set the stride in source coordinates from one kernel tap to the next in the Y dimension.
+ *  @param      index   The index of the source image to which the dilation rate applies
+ *  @param      dilationRate The dilation rate   */
+-(void) setDilationRateY: (NSUInteger) dilationRate
+                 atIndex: (NSUInteger) index;
+
+
+
+/*! @abstract NSSecureCoding compatability
+ *  @discussion While the standard NSSecureCoding/NSCoding method
+ *              -initWithCoder: should work, since the file can't
+ *              know which device your data is allocated on, we
+ *              have to guess and may guess incorrectly.  To avoid
+ *              that problem, use initWithCoder:device instead.
+ *  @param      aDecoder    The NSCoder subclass with your serialized MPSKernel
+ *  @param      device      The MTLDevice on which to make the MPSKernel
+ *  @return     A new MPSKernel object, or nil if failure.
+ */
+-(nullable instancetype) initWithCoder:(NSCoder * __nonnull)aDecoder
+                                device:(nonnull id <MTLDevice>) device NS_DESIGNATED_INITIALIZER;
+
+/*!
+ *  @abstract   Encode a MPSCNNKernel into a command Buffer.  The operation shall proceed out-of-place.
+ *  @discussion This is the older style of encode which reads the offset, doesn't change it,
+ *              and ignores the padding method.
+ *  @param      commandBuffer        A valid MTLCommandBuffer to receive the encoded filter
+ *  @param      sourceImages         An array containing the source images
+ *  @param      destinationImage     A valid MPSImage to be overwritten by result image. destinationImage may not alias primarySourceImage or secondarySourceImage.
+ */
+-(void) encodeToCommandBuffer: (nonnull id <MTLCommandBuffer>) commandBuffer
+                 sourceImages: (NSArray<MPSImage *> * __nonnull) sourceImages
+             destinationImage: (MPSImage * __nonnull) destinationImage
+    MPS_SWIFT_NAME( encode(commandBuffer:sourceImages:destinationImage:));
+
+/*!
+ *  @abstract   Encode a MPSCNNKernel into a command Buffer.  The operation shall proceed out-of-place.
+ *  @discussion This is the older style of encode which reads the offset, doesn't change it,
+ *              and ignores the padding method. Multiple images are processed concurrently.
+ *              All images must have MPSImage.numberOfImages = 1.
+ *  @param      commandBuffer         A valid MTLCommandBuffer to receive the encoded filter
+ *  @param      sourceImages          An array of image batches containing the source images.
+ *  @param      destinationImages     An array of MPSImage objects to contain the result images.
+ *                                    destinationImages may not alias primarySourceImages or secondarySourceImages
+ *                                    in any manner.
+ */
+-(void) encodeBatchToCommandBuffer: (nonnull id <MTLCommandBuffer>) commandBuffer
+                      sourceImages: (NSArray<MPSImageBatch *> * __nonnull) sourceImages
+                 destinationImages: (MPSImageBatch * __nonnull) destinationImages
+    MPS_SWIFT_NAME( encodeBatch(commandBuffer:sourceImages:destinationImages:));
+
+/*! @abstract       Encode a MPSCNNKernel into a command Buffer. Create a texture to hold the result and return it.
+ *  @discussion     In the first iteration on this method, encodeToCommandBuffer:sourceImage:destinationImage:
+ *                  some work was left for the developer to do in the form of correctly setting the offset property
+ *                  and sizing the result buffer. With the introduction of the padding policy (see padding property)
+ *                  the filter can do this work itself. If you would like to have some input into what sort of MPSImage
+ *                  (e.g. temporary vs. regular) or what size it is or where it is allocated, you may set the
+ *                  destinationImageAllocator to allocate the image yourself.
+ *
+ *                  This method uses the MPSNNPadding padding property to figure out how to size
+ *                  the result image and to set the offset property.  See discussion in MPSNeuralNetworkTypes.h.
+ *
+ *  @param          commandBuffer       The command buffer
+ *  @param          sourceImages        An array of MPSImages to use as the source images for the filter.
+ *  @result         A MPSImage or MPSTemporaryImage allocated per the destinationImageAllocator containing the output of the graph.
+ *                  The returned image will be automatically released when the command buffer completes. If you want to
+ *                  keep it around for longer, retain the image. (ARC will do this for you if you use it later.)
+ */
+-(MPSImage * __nonnull) encodeToCommandBuffer: (nonnull id <MTLCommandBuffer>) commandBuffer
+                                 sourceImages: (NSArray<MPSImage *>* __nonnull) sourceImages
+        MPS_SWIFT_NAME( encode(commandBuffer:sourceImages:));
+
+/*! @abstract       Encode a MPSCNNKernel into a command Buffer. Create textures to hold the results and return them.
+ *  @discussion     In the first iteration on this method, encodeBatchToCommandBuffer:sourceImage:destinationImage:
+ *                  some work was left for the developer to do in the form of correctly setting the offset property
+ *                  and sizing the result buffer. With the introduction of the padding policy (see padding property)
+ *                  the filter can do this work itself. If you would like to have some input into what sort of MPSImage
+ *                  (e.g. temporary vs. regular) or what size it is or where it is allocated, you may set the
+ *                  destinationImageAllocator to allocate the image yourself.
+ *
+ *                  This method uses the MPSNNPadding padding property to figure out how to size
+ *                  the result image and to set the offset property.  See discussion in MPSNeuralNetworkTypes.h.
+ *                  All images in a batch must have MPSImage.numberOfImages = 1.
+ *
+ *  @param          commandBuffer       The command buffer
+ *  @param          sourceImageBatches  An array of image batches to use as the source images for the filter.
+ *  @result         A MPSImage or MPSTemporaryImage allocated per the destinationImageAllocator containing the output of the graph.
+ *                  The returned image will be automatically released when the command buffer completes. If you want to
+ *                  keep it around for longer, retain the image. (ARC will do this for you if you use it later.)
+ */
+-(MPSImageBatch * __nonnull) encodeBatchToCommandBuffer: (nonnull id <MTLCommandBuffer>) commandBuffer
+                                           sourceImages: (NSArray<MPSImageBatch *> * __nonnull) sourceImageBatches
+        MPS_SWIFT_NAME( encodeBatch(commandBuffer:sourceImages:));
+
+/*! @abstract       Encode a MPSCNNKernel into a command Buffer. Create a texture and state to hold the results and return them.
+ *  @discussion     In the first iteration on this method, encodeToCommandBuffer:sourceImage:destinationState:destinationImage:
+ *                  some work was left for the developer to do in the form of correctly setting the offset property
+ *                  and sizing the result buffer. With the introduction of the padding policy (see padding property)
+ *                  the filter can do this work itself. If you would like to have some input into what sort of MPSImage
+ *                  (e.g. temporary vs. regular) or what size it is or where it is allocated, you may set the
+ *                  destinationImageAllocator to allocate the image yourself.
+ *
+ *                  This method uses the MPSNNPadding padding property to figure out how to size
+ *                  the result image and to set the offset property. See discussion in MPSNeuralNetworkTypes.h.
+ *                  All images in a batch must have MPSImage.numberOfImages = 1.
+ *
+ *  @param          commandBuffer       The command buffer
+ *  @param          sourceImages        An array of MPSImages to use as the source images for the filter.
+ *  @param          outState            The address of location to write the pointer to the result state of the operation
+ *  @param          isTemporary         YES if the outState should be a temporary object
+ *  @result         A MPSImage or MPSTemporaryImage allocated per the destinationImageAllocator containing the output of the graph.
+ *                  The offset property will be adjusted to reflect the offset used during the encode.
+ *                  The returned image will be automatically released when the command buffer completes. If you want to
+ *                  keep it around for longer, retain the image. (ARC will do this for you if you use it later.)
+ */
+-(MPSImage * __nonnull) encodeToCommandBuffer: (nonnull id <MTLCommandBuffer>) commandBuffer
+                                 sourceImages: (NSArray<MPSImage *> *  __nonnull) sourceImages
+                             destinationState: (__autoreleasing MPSState * __nullable * __nonnull) outState
+                  destinationStateIsTemporary: (BOOL) isTemporary
+    MPS_SWIFT_NAME( encode(commandBuffer:sourceImages:destinationState:destinationStateIsTemporary:));
+
+/*! @abstract       Encode a MPSCNNKernel into a command Buffer. Create a texture and state to hold the results and return them.
+ *  @discussion     In the first iteration on this method, encodeToCommandBuffer:sourceImage:destinationState:destinationImage:
+ *                  some work was left for the developer to do in the form of correctly setting the offset property
+ *                  and sizing the result buffer. With the introduction of the padding policy (see padding property)
+ *                  the filter can do this work itself. If you would like to have some input into what sort of MPSImage
+ *                  (e.g. temporary vs. regular) or what size it is or where it is allocated, you may set the
+ *                  destinationImageAllocator to allocate the image yourself.
+ *
+ *                  This method uses the MPSNNPadding padding property to figure out how to size
+ *                  the result image and to set the offset property. See discussion in MPSNeuralNetworkTypes.h.
+ *                  All images in a batch must have MPSImage.numberOfImages = 1.
+ *
+ *  @param          commandBuffer       The command buffer
+ *  @param          sourceImageBatches  An array of batches to use as the source images for the filter.
+ *  @param          outState            A new state object is returned here.
+ *  @param          isTemporary         YES if the outState should be a temporary object
+ *  @result         A MPSImage or MPSTemporaryImage allocated per the destinationImageAllocator containing the output of the graph.
+ *                  The offset property will be adjusted to reflect the offset used during the encode.
+ *                  The returned image will be automatically released when the command buffer completes. If you want to
+ *                  keep it around for longer, retain the image. (ARC will do this for you if you use it later.)
+ */
+-(MPSImageBatch * __nonnull) encodeBatchToCommandBuffer: (nonnull id <MTLCommandBuffer>) commandBuffer
+                                           sourceImages: (NSArray<MPSImageBatch *> * __nonnull) sourceImageBatches
+                                      destinationStates: (__autoreleasing MPSStateBatch * __nullable * __nonnull) outState
+                            destinationStateIsTemporary: (BOOL) isTemporary
+    MPS_SWIFT_NAME( encodeBatch(commandBuffer:sourceImages:destinationStates:destinationStateIsTemporary:));
+
+
+
+/*! @abstract   Returns YES if the same state is used for every operation in a batch
+ *  @discussion If NO, then each image in a MPSImageBatch will need a corresponding
+ *              (and different) state to go with it. Set to YES to avoid allocating
+ *              redundant state in the case when the same state is used all the time.
+ *              Default: NO    */
+-(BOOL)     isResultStateReusedAcrossBatch;
+
+/*! @abstract   Returns YES if the filter must be run over the entire batch before its
+ *              results may be used
+ *  @discussion Nearly all filters do not need to see the entire batch all at once and can
+ *              operate correctly with partial batches. This allows the graph to
+ *              strip-mine the problem, processing the graph top to bottom on a subset
+ *              of the batch at a time, dramatically reducing memory usage. As the full
+ *              nominal working set for a graph is often so large that it may not fit
+ *              in memory, sub-batching may be required forward progress.
+ *
+ *              Batch normalization statistics on the other hand must complete the batch
+ *              before the statistics may be used to normalize the images in the batch
+ *              in the ensuing normalization filter. Consequently, batch normalization statistics
+ *              requests the graph insert a batch barrier following it by returning
+ *              YES from -appendBatchBarrier. This tells the graph to complete the batch
+ *              before any dependent filters can start. Note that the filter itself may
+ *              still be subject to sub-batching in its operation. All filters must be able to
+ *              function without seeing the entire batch in a single -encode call. Carry
+ *              over state that is accumulated across sub-batches is commonly carried in
+ *              a shared MPSState containing a MTLBuffer. See -isResultStateReusedAcrossBatch.
+ *
+ *              Caution: on most supported devices, the working set may be so large
+ *              that the graph may be forced to throw away and recalculate most
+ *              intermediate images in cases where strip-mining can not occur because
+ *              -appendBatchBarrier returns YES. A single batch barrier can commonly
+ *              cause a memory size increase and/or performance reduction by many fold
+ *              over the entire graph.  Filters of this variety should be avoided.
+ *
+ *              Default: NO
+ */
+-(BOOL)     appendBatchBarrier;
+
+/*! @abstract   Allocate a MPSState (subclass) to hold the results from a -encodeBatchToCommandBuffer... operation
+ *  @discussion A graph may need to allocate storage up front before executing.  This may be
+ *              necessary to avoid using too much memory and to manage large batches.  The function
+ *              should allocate any MPSState objects that will be produced by an -encode call
+ *              with the indicated sourceImages and sourceStates inputs. Though the states
+ *              can be further adjusted in the ensuing -encode call, the states should
+ *              be initialized with all important data and all MTLResource storage allocated.
+ *              The data stored in the MTLResource need not be initialized, unless the ensuing
+ *              -encode call expects it to be.
+ *
+ *              The MTLDevice used by the result is derived from the source image.
+ *              The padding policy will be applied to the filter before this is called
+ *              to give it the chance to configure any properties like MPSCNNKernel.offset.
+ *
+ *              CAUTION:
+ *              The kernel must have all properties set to values that will ultimately be
+ *              passed to the -encode call that writes to the state, before
+ *              -resultStateForSourceImages:sourceStates:destinationImage: is called or behavior is undefined.
+ *              Please note that -destinationImageDescriptorForSourceImages:sourceStates:
+ *              will alter some of these properties automatically based on the padding policy.
+ *              If you intend to call that to make the destination image, then you should
+ *              call that before -resultStateForSourceImages:sourceStates:destinationImage:. This will ensure the
+ *              properties used in the encode call and in the destination image creation
+ *              match those used to configure the state.
+ *
+ *              The following order is recommended:
+ *
+ *                  // Configure MPSCNNKernel properties first
+ *                  kernel.edgeMode = MPSImageEdgeModeZero;
+ *                  kernel.destinationFeatureChannelOffset = 128; // concatenation without the copy
+ *                  ...
+ *
+ *                  // ALERT: will change MPSCNNKernel properties
+ *                  MPSImageDescriptor * d = [kernel destinationImageDescriptorForSourceImage: source
+ *                                                                               sourceStates: states];
+ *                  MPSTemporaryImage * dest = [MPSTemporaryImage temporaryImageWithCommandBuffer: cmdBuf
+ *                                                                                imageDescriptor: d];
+ *
+ *                  // Now that all properties are configured properly, we can make the result state
+ *                  // and call encode.
+ *                  MPSState * __nullable destState = [kernel resultStateForSourceImage: source
+ *                                                                         sourceStates: states
+ *                                                                     destinationImage: dest];
+ *
+ *                  // This form of -encode will be declared by the MPSCNNKernel subclass
+ *                  [kernel encodeToCommandBuffer: cmdBuf
+ *                                    sourceImage: source
+ *                               destinationState: destState
+ *                               destinationImage: dest ];
+ *
+ *              Default: returns nil
+ *
+ *  @param      sourceImages        The MPSImage consumed by the associated -encode call.
+ *  @param      sourceStates        The list of MPSStates consumed by the associated -encode call,
+ *                                  for a batch size of 1.
+ *  @param      destinationImage    The destination image for the encode call
+ *  @return     The list of states produced by the -encode call for batch size of 1.
+ *              When the batch size is not 1, this function will be called repeatedly unless
+ *              -isResultStateReusedAcrossBatch returns YES. If  -isResultStateReusedAcrossBatch
+ *              returns YES, then it will be called once per batch and the MPSStateBatch array will
+ *              contain MPSStateBatch.length references to the same object.
+ */
+-(MPSState * __nullable) resultStateForSourceImages: (NSArray<MPSImage *> *__nonnull) sourceImages
+                                       sourceStates: (NSArray <MPSState *> *__nullable) sourceStates
+                                   destinationImage: (MPSImage *__nonnull) destinationImage
+        MPS_SWIFT_NAME( resultState(sourceImages:sourceStates:destinationImage:));
+-(MPSStateBatch * __nullable) resultStateBatchForSourceImages: (NSArray<MPSImageBatch *> * __nonnull) sourceImages
+                                                 sourceStates: (NSArray<MPSStateBatch *> * __nullable) sourceStates
+                                             destinationImage: (MPSImageBatch *__nonnull) destinationImage
+        MPS_SWIFT_NAME( resultStateBatch(sourceImages:sourceStates:destinationImage:));
+
+
+/*! @abstract   Allocate a temporary MPSState (subclass) to hold the results from a -encodeBatchToCommandBuffer... operation
+ *  @discussion A graph may need to allocate storage up front before executing.  This may be
+ *              necessary to avoid using too much memory and to manage large batches.  The function
+ *              should allocate any MPSState objects that will be produced by an -encode call
+ *              with the indicated sourceImages and sourceStates inputs. Though the states
+ *              can be further adjusted in the ensuing -encode call, the states should
+ *              be initialized with all important data and all MTLResource storage allocated.
+ *              The data stored in the MTLResource need not be initialized, unless the ensuing
+ *              -encode call expects it to be.
+ *
+ *              The MTLDevice used by the result is derived from the command buffer.
+ *              The padding policy will be applied to the filter before this is called
+ *              to give it the chance to configure any properties like MPSCNNKernel.offset.
+ *
+ *              CAUTION:
+ *              The kernel must have all properties set to values that will ultimately be
+ *              passed to the -encode call that writes to the state, before
+ *              -resultStateForSourceImages:sourceStates:destinationImage: is called or behavior is undefined.
+ *              Please note that -destinationImageDescriptorForSourceImages:sourceStates:destinationImage:
+ *              will alter some of these properties automatically based on the padding policy.
+ *              If you intend to call that to make the destination image, then you should
+ *              call that before -resultStateForSourceImages:sourceStates:destinationImage:.  This will ensure the
+ *              properties used in the encode call and in the destination image creation
+ *              match those used to configure the state.
+ *
+ *              The following order is recommended:
+ *
+ *                  // Configure MPSCNNKernel properties first
+ *                  kernel.edgeMode = MPSImageEdgeModeZero;
+ *                  kernel.destinationFeatureChannelOffset = 128; // concatenation without the copy
+ *                  ...
+ *
+ *                  // ALERT: will change MPSCNNKernel properties
+ *                  MPSImageDescriptor * d = [kernel destinationImageDescriptorForSourceImage: source
+ *                                                                               sourceStates: states];
+ *                  MPSTemporaryImage * dest = [MPSTemporaryImage temporaryImageWithCommandBuffer: cmdBuf
+ *                                                                                imageDescriptor: d];
+ *
+ *                  // Now that all properties are configured properly, we can make the result state
+ *                  // and call encode.
+ *                  MPSState * __nullable destState = [kernel temporaryResultStateForCommandBuffer: cmdBuf
+ *                                                                                     sourceImage: source
+ *                                                                                    sourceStates: states];
+ *
+ *                  // This form of -encode will be declared by the MPSCNNKernel subclass
+ *                  [kernel encodeToCommandBuffer: cmdBuf
+ *                                    sourceImage: source
+ *                               destinationState: destState
+ *                               destinationImage: dest ];
+ *
+ *              Default: returns nil
+ *
+ *  @param      commandBuffer       The command buffer to allocate the temporary storage against
+ *                                  The state will only be valid on this command buffer.
+ *  @param      sourceImage         The MPSImage consumed by the associated -encode call.
+ *  @param      sourceStates        The list of MPSStates consumed by the associated -encode call,
+ *                                  for a batch size of 1.
+ *  @param      destinationImage    The destination image for the encode call
+ *  @return     The list of states produced by the -encode call for batch size of 1.
+ *              When the batch size is not 1, this function will be called repeatedly unless
+ *              -isResultStateReusedAcrossBatch returns YES. If  -isResultStateReusedAcrossBatch
+ *              returns YES, then it will be called once per batch and the MPSStateBatch array will
+ *              contain MPSStateBatch.length references to the same object.
+ */
+-(MPSState * __nullable) temporaryResultStateForCommandBuffer: (nonnull id <MTLCommandBuffer>) commandBuffer
+                                                 sourceImages: (NSArray <MPSImage *> *__nonnull) sourceImage
+                                                 sourceStates: (NSArray <MPSState *> *__nullable) sourceStates
+                                             destinationImage: (MPSImage *__nonnull) destinationImage
+    MPS_SWIFT_NAME( temporaryResultState(commandBuffer:sourceImages:sourceStates:destinationImage:));
+-(MPSStateBatch * __nullable) temporaryResultStateBatchForCommandBuffer: (nonnull id <MTLCommandBuffer>) commandBuffer
+                                                           sourceImages: (NSArray <MPSImageBatch *> *__nonnull) sourceImage
+                                                           sourceStates: (NSArray <MPSStateBatch *> *__nullable) sourceStates
+                                                       destinationImage: (MPSImageBatch *__nonnull) destinationImage
+    MPS_SWIFT_NAME( temporaryResultStateBatch(commandBuffer:sourceImages:sourceStates:destinationImage:));
+
+
+/*! @abstract   Get a suggested destination image descriptor for a source image
+ *  @discussion Your application is certainly free to pass in any destinationImage
+ *              it likes to encodeToCommandBuffer:sourceImage:destinationImage,
+ *              within reason. This is the basic design for iOS 10. This method
+ *              is therefore not required.
+ *
+ *              However, calculating the MPSImage size and MPSCNNKernel properties
+ *              for each filter can be tedious and complicated work, so this method
+ *              is made available to automate the process. The application may
+ *              modify the properties of the descriptor before a MPSImage is made from
+ *              it, so long as the choice is sensible for the kernel in question.
+ *              Please see individual kernel descriptions for restrictions.
+ *
+ *              The expected timeline for use is as follows:
+ *
+ *                1) This method is called:
+ *                  a) The default MPS padding calculation is applied. It
+ *                     uses the MPSNNPaddingMethod of the .padding property to
+ *                     provide a consistent addressing scheme over the graph.
+ *                     It creates the MPSImageDescriptor and adjusts the .offset
+ *                     property of the MPSNNKernel. When using a MPSNNGraph, the
+ *                     padding is set using the MPSNNFilterNode as a proxy.
+ *
+ *                  b) This method may be overridden by MPSCNNKernel subclass
+ *                     to achieve any customization appropriate to the object type.
+ *
+ *                  c) Source states are then applied in order. These may modify the
+ *                     descriptor and may update other object properties. See:
+ *                      -destinationImageDescriptorForSourceImages:sourceStates:
+ *                       forKernel:suggestedDescriptor:  This is the typical way
+ *                      in which MPS may attempt to influence the operation of
+ *                      its kernels.
+ *
+ *                  d) If the .padding property has a custom padding policy method
+ *                      of the same name, it is called. Similarly, it may also adjust
+ *                      the descriptor and any MPSCNNKernel properties. This is the
+ *                      typical way in which your application may attempt to influence
+ *                      the operation of the MPS kernels.
+ *
+ *                2) A result is returned from this method and the caller
+ *                     may further adjust the descriptor and kernel properties
+ *                     directly.
+ *
+ *                3) The caller uses the descriptor to make a new MPSImage to
+ *                   use as the destination image for the -encode call in step 5.
+ *
+ *                4) The caller calls -resultStateForSourceImage:sourceStates:destinationImage:
+ *                    to make any result states needed for the kernel. If there isn't
+ *                    one, it will return nil. A variant is available to return a
+ *                    temporary state instead.
+ *
+ *                5) a -encode method is called to encode the kernel.
+ *
+ *              The entire process 1-5 is more simply achieved by just calling an -encode...
+ *              method that returns a MPSImage out the left hand sid of the method. Simpler
+ *              still, use the MPSNNGraph to coordinate the entire process from end to end.
+ *              Opportunities to influence the process are of course reduced, as (2) is no longer
+ *              possible with either method. Your application may opt to use the five step method
+ *              if it requires greater customization as described, or if it would like to estimate
+ *              storage in advance based on the sum of MPSImageDescriptors before processing
+ *              a graph. Storage estimation is done by using the MPSImageDescriptor to create
+ *              a MPSImage (without passing it a texture), and then call -resourceSize. As long
+ *              as the MPSImage is not used in an encode call and the .texture property is not
+ *              invoked, the underlying MTLTexture is not created.
+ *
+ *              No destination state or destination image is provided as an argument to this
+ *              function because it is expected they will be made / configured after this
+ *              is called. This method is expected to auto-configure important object properties
+ *              that may be needed in the ensuing destination image and state creation steps.
+ *
+ *  @param      sourceImages    A array of source images that will be passed into the -encode call
+ *                              Since MPSCNNKernel is a unary kernel, it is an array of length 1.
+ *  @param      sourceStates    An optional array of source states that will be passed into the -encode call
+ *  @return     an image descriptor allocated on the autorelease pool
+ */
+-(MPSImageDescriptor*__nonnull) destinationImageDescriptorForSourceImages: (NSArray<MPSImage *> * __nonnull) sourceImages
+                                                             sourceStates: (NSArray<MPSState *> * __nullable) sourceStates
+                MPS_SWIFT_NAME( destinationImageDescriptor(sourceImages:sourceStates:));
+
+@end
+
+
 #endif /* MPSCNNKernel_h */
 
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSCNNLoss.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSCNNLoss.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSCNNLoss.h	2019-03-14 11:40:23.000000000 -0400
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSCNNLoss.h	2019-06-02 01:41:24.000000000 -0400
@@ -27,7 +27,7 @@
  *              The same descriptor can be used to initialize both the
  *              labels and the optional weights data.
  */
-MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), tvos(11.3))
+MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3))
 @interface MPSCNNLossDataDescriptor : NSObject <NSCopying>
 
 /*! @property   layout
@@ -83,11 +83,11 @@
  *  @class      MPSCNNLossLabels
  *  @dependency This depends on Metal.framework.
  *  @discussion The MPSCNNLossLabels is used to hold the per-element weights buffer
- *              used by both MPSCNNLoss forward filter and MPSCNNLossGradient backward filter.
+ *              used by both MPSCNNLoss forward filter and MPSNNLossGradient backward filter.
  *              The MPSCNNLoss forward filter populates the MPSCNNLossLabels object
- *              and the MPSCNNLossGradient backward filter consumes the state object.
+ *              and the MPSNNLossGradient backward filter consumes the state object.
  */
-MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), tvos(11.3))
+MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3))
 @interface MPSCNNLossLabels : MPSState
 
 /*!
@@ -144,6 +144,30 @@
                       labelsDescriptor: (MPSCNNLossDataDescriptor* _Nonnull) labelsDescriptor
                      weightsDescriptor: (MPSCNNLossDataDescriptor* _Nullable) weightsDescriptor NS_DESIGNATED_INITIALIZER;
 
+
+/*!
+ *  @abstract   Set labels (aka targets, ground truth) and weights for the MPSCNNLossLabels object.
+ *              Weights are optional.
+ *  @discussion The labels and weights images are retained - it is the users responsibility to make sure that they contain
+ *              the right data when the loss filter is run on the device.
+ *  @param      device                  Device the state resources will be created on.
+ *  @param      lossImageSize           The size of the resulting loss image: { width, height, featureChannels }.
+ *                                      The computed loss can either be a scalar value (in batch mode, a single
+ *                                      value per image in a batch) or it can be one value per feature channel.
+ *                                      Thus, the size of the loss image must either match the size of the input
+ *                                      source image or be {1, 1, 1}, which results in a scalar value.
+ *  @param      labelsImage             Describes the labels data.
+ *  @param      weightsImage            Describes the weights data.
+ *                                      This parameter is optional. If you are using a single weight, please use the
+ *                                      weight property of the MPSCNNLossDescriptor object.
+ */
+-(nonnull instancetype) initWithDevice: (nonnull id<MTLDevice>)device
+                         lossImageSize: (MTLSize) lossImageSize
+                           labelsImage: (MPSImage* _Nonnull) labelsImage
+                          weightsImage: (MPSImage* _Nullable) weightsImage
+MPS_AVAILABLE_STARTING(macos(10.15.0), ios(13.0), uikitformac(13.0), tvos(13.0))
+NS_DESIGNATED_INITIALIZER;
+
 /*!
  *  @abstract   Loss image accessor method.
  *  @return     An autoreleased MPSImage object, containing the loss data.
@@ -181,7 +205,7 @@
 @end /* MPSCNNLossLabels */
     
 
-typedef NSArray <MPSCNNLossLabels*>  MPSCNNLossLabelsBatch MPS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), tvos(11.3));
+typedef NSArray <MPSCNNLossLabels*>  MPSCNNLossLabelsBatch MPS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3));
 
 #pragma mark -
 #pragma mark MPSCNNLossDescriptor
@@ -191,9 +215,9 @@
  *  @dependency This depends on Metal.framework.
  *  @discussion The MPSCNNLossDescriptor specifies a loss filter descriptor.
  *              The same descriptor can be used to initialize both the
- *              MPSCNNLoss and the MPSCNNLossGradient filters.
+ *              MPSCNNLoss and the MPSNNLossGradient filters.
  */
-MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), tvos(11.3))
+MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3))
 @interface MPSCNNLossDescriptor : NSObject <NSCopying>
 
 /*! @property   lossType
@@ -270,10 +294,10 @@
 -(nonnull instancetype) init NS_UNAVAILABLE;
 
 /*!
- *  @abstract   Make a descriptor for a MPSCNNLoss or MPSCNNLossGradient object.
+ *  @abstract   Make a descriptor for a MPSCNNLoss or MPSNNLossGradient object.
  *  @param      lossType                    The type of a loss filter.
  *  @param      reductionType               The type of a reduction operation to apply.
- *                                          This argument is ignored in the MPSCNNLossGradient filter.
+ *                                          This argument is ignored in the MPSNNLossGradient filter.
  *  @return     A valid MPSCNNLossDescriptor object or nil, if failure.
  */
 +(nonnull MPSCNNLossDescriptor*) cnnLossDescriptorWithType:(MPSCNNLossType) lossType
@@ -476,7 +500,7 @@
  *              The number of output feature channels remains the same as the number of input feature
  *              channels.
  */
-MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), tvos(11.3))
+MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3))
 @interface MPSCNNLoss : MPSCNNKernel
 
 /*!
@@ -594,7 +618,7 @@
  *
  *              For details on how to set up the label values and anchorboxes see https://arxiv.org/abs/1612.08242
  */
-MPS_CLASS_AVAILABLE_STARTING(macos(10.14), ios(12), tvos(12))
+MPS_CLASS_AVAILABLE_STARTING(macos(10.14), ios(12), uikitformac(13.0), tvos(12))
 @interface MPSCNNYOLOLossDescriptor : NSObject <NSCopying>
 
 /*! @property   XYLossDescriptor
@@ -722,7 +746,7 @@
 @end /* MPSCNNYOLOLossDescriptor */
 
 
-MPS_CLASS_AVAILABLE_STARTING(macos(10.14), ios(12.0), tvos(12.0))
+MPS_CLASS_AVAILABLE_STARTING(macos(10.14), ios(12.0), uikitformac(13.0), tvos(12.0))
 @interface MPSCNNYOLOLoss : MPSCNNKernel
 
 /*! @property   lossXY
@@ -823,6 +847,249 @@
 @end /* MPSCNNYOLOLoss */
 
 
+
+#pragma mark -
+#pragma mark MPSNNForwardLoss
+
+/*!
+ *  @class      MPSNNForwardLoss
+ *  @dependency This depends on Metal.framework.
+ *  @discussion The MPSNNForwardLoss filter specifies a version of the loss filter which separates the forward
+ *              computation from the gradient computation. In order to compute gradients for the loss filter
+ *              use @ref MPSNNLossGradient filter and in order to start the gradient computation of an arbitrary
+ *              image use the @ref MPSNNInitialGradient filter.
+ *              NOTE: This filter does not support non-default offset or cliprects and setting them to other
+ *              than default values will result in undefined results.
+ */
+MPS_CLASS_AVAILABLE_STARTING(macos(10.15.0), ios(13.0), uikitformac(13.0), tvos(13.0))
+@interface MPSNNForwardLoss : MPSCNNKernel
+
+/*!
+ * See MPSCNNLossDescriptor for information about the following properties.
+ */
+@property (readonly, nonatomic) MPSCNNLossType lossType;
+@property (readonly, nonatomic) MPSCNNReductionType reductionType;
+@property (readonly, nonatomic) NSUInteger numberOfClasses;
+
+// Dynamically adjustable parameters
+@property (readwrite, nonatomic) float weight;
+@property (readwrite, nonatomic) float labelSmoothing;
+@property (readwrite, nonatomic) float epsilon;
+@property (readwrite, nonatomic) float delta;
+
+/*
+ * You must use initWithDevice:lossDescriptor instead.
+ */
+-(nonnull instancetype) initWithDevice: (nonnull id <MTLDevice>) device NS_UNAVAILABLE;
+
+/*!
+ *  @abstract   Initialize the loss forward pass filter with a loss descriptor.
+ *  @param      device                   The device the filter will run on.
+ *  @param      lossDescriptor           The loss descriptor.
+ *  @return     A valid MPSNNForwardLoss object or nil, if failure.
+ */
+-(nonnull instancetype) initWithDevice: (nonnull id <MTLDevice>) device
+                        lossDescriptor: (MPSCNNLossDescriptor*_Nonnull) lossDescriptor NS_DESIGNATED_INITIALIZER;
+
+/*! @abstract <NSSecureCoding> support */
+-(nullable instancetype) initWithCoder:(NSCoder * __nonnull)aDecoder device:(nonnull id <MTLDevice>) device NS_DESIGNATED_INITIALIZER;
+
+
+
+/*! @abstract   Encode a MPSNNForwardLoss filter and return the result in the destinationImage.
+ *
+ *  @param      commandBuffer       The MTLCommandBuffer on which to encode.
+ *  @param      sourceImages        The source images that contains the network prediction (logits).
+ *  @param      labels              The source images that contains the labels (targets).
+ *  @param      weights             The object containing weights for the labels. Optional.
+ *  @param      destinationStates   Optional gradient state - carries dynamical property values to the gradient pass
+ *                                  (weight, labelSmoothing, epsilon, delta). Create state using resultStateBatchForSourceImage: or
+ *                                  temporaryResultStateBatchForCommandBuffer:.
+ *  @param      destinationImages   The MPSImages into which to write the loss results.
+ */
+
+-(void) encodeBatchToCommandBuffer: (nonnull id <MTLCommandBuffer>) commandBuffer
+                      sourceImages: (MPSImageBatch * __nonnull) sourceImages
+                            labels: (MPSImageBatch * __nonnull) labels
+                           weights: (MPSImageBatch * __nullable) weights
+                 destinationStates: (MPSStateBatch * __nullable) destinationStates
+                 destinationImages: (MPSImageBatch * __nonnull) destinationImages
+MPS_SWIFT_NAME( encodeBatch(commandBuffer:sourceImages:labels:weights:destinationStates:destinationImages:));
+
+
+/*! @abstract   Encode a MPSNNForwardLoss filter and return the loss result image(s).
+ *  @discussion This -encode call is similar to the encodeBatchToCommandBuffer:sourceImages:labels:destinationImages: above,
+ *              except that it creates and returns the MPSImages with the loss result.
+ *
+ *  @param      commandBuffer       The MTLCommandBuffer on which to encode.
+ *  @param      sourceImages        The source images that contains the network prediction (logits).
+ *  @param      labels              The source images that contains the labels (targets).
+ *  @param      weights             The object containing weights for the labels. Optional.
+ *  @param      outStates           Optional gradient state - carries dynamical property values to the gradient pass
+ *                                  (weight, labelSmoothing, epsilon, delta).
+ *  @param      isTemporary         Whether the returned state (if any) should be temporary or not.
+ *  @return     The MPSImages containing the loss computation results.
+ */
+
+-(MPSImageBatch * __nonnull) encodeBatchToCommandBuffer: (nonnull id <MTLCommandBuffer>) commandBuffer
+                                           sourceImages: (MPSImageBatch * __nonnull) sourceImages
+                                                 labels: (MPSImageBatch * __nonnull) labels
+                                                weights: (MPSImageBatch * __nullable) weights
+                                      destinationStates: (__autoreleasing MPSStateBatch * __nullable * __nullable) outStates
+                            destinationStateIsTemporary: (BOOL) isTemporary
+MPS_SWIFT_NAME( encodeBatch(commandBuffer:sourceImages:labels:weights:outStates:isTemporary:));
+
+@end /* MPSNNForwardLoss */
+
+
+#pragma mark -
+#pragma mark MPSNNLossGradient
+
+/*!
+ *  @class      MPSNNLossGradient
+ *  @dependency This depends on Metal.framework.
+ *  @discussion The MPSNNLossGradient filter specifies the gradient filter for @ref MPSNNForwardLoss.
+ */
+MPS_CLASS_AVAILABLE_STARTING(macos(10.15.0), ios(13.0), uikitformac(13.0), tvos(13.0))
+@interface MPSNNLossGradient : MPSCNNBinaryKernel
+
+/*!
+ * See MPSCNNLossDescriptor for information about the following properties.
+ */
+@property (readonly, nonatomic) MPSCNNLossType lossType;
+@property (readonly, nonatomic) MPSCNNReductionType reductionType;
+@property (readonly, nonatomic) NSUInteger numberOfClasses;
+
+@property (readwrite, nonatomic) float weight;
+@property (readwrite, nonatomic) float labelSmoothing;
+@property (readwrite, nonatomic) float epsilon;
+@property (readwrite, nonatomic) float delta;
+
+/*! @property   computeLabelGradients
+ *  @abstract   The computeLabelGradients property is used to control whether the loss gradient
+ *              filter computes gradients for the primary (predictions) or secondary (labels) source image from the forward pass.
+ *              Default: NO.
+ */
+@property (readwrite, nonatomic) BOOL            computeLabelGradients;
+
+
+
+/*
+ * You must use initWithDevice:lossDescriptor instead.
+ */
+-(nonnull instancetype) initWithDevice: (nonnull id <MTLDevice>) device NS_UNAVAILABLE;
+
+/*!
+ *  @abstract   Initialize the loss gradient filter with a loss descriptor.
+ *  @param      device                   The device the filter will run on.
+ *  @param      lossDescriptor           The loss descriptor.
+ *  @return     A valid MPSNNLossGradient object or nil, if failure.
+ */
+-(nonnull instancetype) initWithDevice: (nonnull id <MTLDevice>) device
+                        lossDescriptor: (MPSCNNLossDescriptor*_Nonnull) lossDescriptor NS_DESIGNATED_INITIALIZER;
+
+/*! @abstract <NSSecureCoding> support */
+-(nullable instancetype) initWithCoder:(NSCoder * __nonnull)aDecoder device:(nonnull id <MTLDevice>) device NS_DESIGNATED_INITIALIZER;
+
+
+
+/*! @abstract   Encode the loss gradient filter and return a gradient
+ *  @param      commandBuffer    The MTLCommandBuffer on which to encode
+ *  @param      sourceGradients  The gradient images from the "next" filter in the graph
+ *  @param      sourceImages     The images used as source image from the forward pass
+ *  @param      labels           The source images that contains the labels (targets).
+ *  @param      weights          The object containing weights for the labels. Optional.
+ *  @param      sourceStates     Optional gradient state - carries dynamical property values from the forward pass
+ *                                  (weight, labelSmoothing, epsilon, delta).
+ */
+-(MPSImageBatch*__nonnull) encodeBatchToCommandBuffer: (__nonnull id <MTLCommandBuffer>) commandBuffer
+                                      sourceGradients: (MPSImageBatch * __nonnull ) sourceGradients        // a.k.a. primaryImage
+                                         sourceImages: (MPSImageBatch * __nonnull ) sourceImages           // prediction source images from forward pass
+                                               labels: (MPSImageBatch * __nonnull ) labels                 // label images from forward pass
+                                              weights: (MPSImageBatch * __nullable) weights
+                                         sourceStates: (MPSStateBatch * __nullable) sourceStates
+MPS_SWIFT_NAME( encodeBatch(commandBuffer:sourceGradients:sourceImages:labels:weights:sourceStates:));
+
+/*! @abstract   Encode the loss gradient filter and return a gradient
+ *  @param      commandBuffer    The MTLCommandBuffer on which to encode
+ *  @param      sourceGradients  The gradient images from the "next" filter in the graph
+ *  @param      sourceImages     The image used as source images from the forward pass
+ *  @param      labels           The source images that contains the labels (targets).
+ *  @param      weights          The object containing weights for the labels. Optional.
+ *  @param      sourceStates     Optional gradient state - carries dynamical property values from the forward pass
+ *                                  (weight, labelSmoothing, epsilon, delta).
+ *  @param      destinationGradients  The MPSImages into which to write the filter result */
+-(void) encodeBatchToCommandBuffer: (__nonnull id <MTLCommandBuffer>) commandBuffer
+                   sourceGradients: (MPSImageBatch * __nonnull ) sourceGradients        // a.k.a. primaryImage
+                      sourceImages: (MPSImageBatch * __nonnull ) sourceImages           // source Image from forward pass, a.k.a. secondaryImage
+                            labels: (MPSImageBatch * __nonnull ) labels                 // label images from forward pass
+                           weights: (MPSImageBatch * __nullable) weights
+                      sourceStates: (MPSStateBatch * __nullable) sourceStates
+              destinationGradients: (MPSImageBatch * __nonnull ) destinationGradients
+MPS_SWIFT_NAME( encodeBatch(commandBuffer:sourceGradients:sourceImages:labels:weights:sourceStates:destinationGradients:));
+
+@end /* MPSNNLossGradient */
+
+
+#pragma mark -
+#pragma mark MPSNNInitialGradient
+
+/*!
+ *  @class      MPSNNInitialGradient
+ *  @dependency This depends on Metal.framework
+ *  @discussion The MPSCNNInitialGradient filter specifies a layer which computes the initial gradient for
+ *              an aribitrary input image. The operation itself is extremely simple: it computes the gradient of the input image
+ *              with itself, resulting in an output image which is filled with '1's for all the inputs that were used.
+ *              This serves as the starting point for the computation of gradients between arbitrary images in a network.
+ *              Example:
+ *                  Suppose that we want to compute gradients for a function that multiplies together two losses:
+ *                      f = f(L1, L2) = L1 * L2
+ *                  The losses themselves are computed from some inputs x1,x2:
+ *                      L1 = L1(x1),
+ *                      L2 = L2(x2)
+ *                  The filters to compute f, L1, L2 are:
+ *                      f = MPSCNNMultiply(L1, L2), where
+ *                      L1 = MPSNNForwardLoss1(x1) and
+ *                      L2 = MPSNNForwardLoss1(x2)
+ *
+ *                  To compute df/dx1 we apply the chain rule:
+ *
+ *                      df/dx1 = d(L1 * L2)/dx1 = d(L1 * L2)/dL1 * dL1/dx1 + d(L1 * L2)/dL2 * dL2/dx1
+ *                             = d(L1 * L2)/dL1 * dL1/dx1 = L2 * dL1/dx1
+ *
+ *                  The MPSCNNMultiplyGradient filter computes for f = L1 * L2 forward op:
+ *                      dL/dL1 = dL/df * df/dL1 = dL/df * L2 and
+ *                      dL/dL2 = dL/df * df/dL2 = dL/df * L1 where
+ *                  dL/df is the input gradient of the chain rule / backpropagation algorithm.
+ *                  But in our case we want MPSCNNMultiplyGradient to compute the gradient:
+ *                      df/dL1 = d(L1 * L2)/dL1 = L2,
+ *                  which shows that
+ *                      L = f, which means that dL/dL1 = df/df * df/dL1 = 1 * L2, which
+ *                  shows that we get the correct gradient by providing unit input as input gradient to
+ *                  the MPSCNNMultiplyGradient.
+ */
+
+MPS_CLASS_AVAILABLE_STARTING( macos(10.15), ios(13.0), uikitformac(13.0), tvos(13.0))
+@interface  MPSNNInitialGradient : MPSCNNKernel
+
+
+/*!
+ *  @abstract   Initializes a MPSNNInitialGradient kernel.
+ *
+ *  @param      device      The MTLDevice on which this MPSNNInitialGradient filter will be used.
+ *  @return     A valid MPSNNInitialGradient object or nil, if failure.
+ */
+-(nonnull instancetype) initWithDevice: (nonnull id <MTLDevice>) device;
+
+/*!
+ * NOTE:    The encodeToCommandBuffer API in MPSCNNKernel can be used to encode this kernel to a MTLCommandBuffer.
+ */
+
+@end    /* MPSNNInitialGradient */
+
+
+
+
 #ifdef __cplusplus
 }
 #endif
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSCNNMath.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSCNNMath.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSCNNMath.h	2018-10-16 01:39:16.000000000 -0400
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSCNNMath.h	2019-06-01 16:44:17.000000000 -0400
@@ -30,7 +30,7 @@
  *
  *              The clamp mask is stored internally and is not accessible by the user.
  */
-MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), tvos(11.3))
+MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3))
 @interface MPSCNNArithmeticGradientState : MPSNNBinaryGradientState
 
 /*
@@ -45,7 +45,7 @@
 #pragma mark MPSCNNArithmeticGradientStateBatch
 
 typedef NSArray<MPSCNNArithmeticGradientState*> MPSCNNArithmeticGradientStateBatch
-MPS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), tvos(11.3));
+MPS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3));
 
 
 #pragma mark -
@@ -94,7 +94,7 @@
  *
  *              You must use one of the sub-classes of MPSImageArithmetic.
  */
-MPS_CLASS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), tvos(11.3))
+MPS_CLASS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3))
 @interface MPSCNNArithmetic : MPSCNNBinaryKernel
 
 @property (readwrite, nonatomic) float primaryScale;
@@ -186,7 +186,7 @@
  *              For each pixel in the primary source image (x) and each pixel in a secondary source image (y),
  *              it applies the following function: result = ((primaryScale * x) + (secondaryScale * y)) + bias.
  */
-MPS_CLASS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), tvos(11.3))
+MPS_CLASS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3))
 @interface  MPSCNNAdd : MPSCNNArithmetic
 
 /*!
@@ -209,7 +209,7 @@
  *              For each pixel in the primary source image (x) and each pixel in a secondary source image (y),
  *              it applies the following function: result = ((primaryScale * x) - (secondaryScale * y)) + bias.
  */
-MPS_CLASS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), tvos(11.3))
+MPS_CLASS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3))
 @interface  MPSCNNSubtract : MPSCNNArithmetic
 
 /*!
@@ -232,7 +232,7 @@
  *              For each pixel in the primary source image (x) and each pixel in a secondary source image (y),
  *              it applies the following function: result = ((primaryScale * x) * (secondaryScale * y)) + bias.
  */
-MPS_CLASS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), tvos(11.3))
+MPS_CLASS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3))
 @interface  MPSCNNMultiply : MPSCNNArithmetic
 
 /*!
@@ -255,7 +255,7 @@
  *              For each pixel in the primary source image (x) and each pixel in a secondary source image (y),
  *              it applies the following function: result = ((primaryScale * x) / (secondaryScale * y)) + bias.
  */
-MPS_CLASS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), tvos(11.3))
+MPS_CLASS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3))
 @interface  MPSCNNDivide : MPSCNNArithmetic
 
 /*!
@@ -279,12 +279,12 @@
     typedef NS_OPTIONS(NSUInteger, MPSNNComparisonType)
 #endif
 {
-    MPSNNComparisonTypeEqual       MPS_ENUM_AVAILABLE_STARTING( macos(10.14.1), ios(12.1), tvos(12.1))   MPS_SWIFT_NAME(equal),
-    MPSNNComparisonTypeNotEqual    MPS_ENUM_AVAILABLE_STARTING( macos(10.14.1), ios(12.1), tvos(12.1))   MPS_SWIFT_NAME(notEqual),
-    MPSNNComparisonTypeLess        MPS_ENUM_AVAILABLE_STARTING( macos(10.14.1), ios(12.1), tvos(12.1))   MPS_SWIFT_NAME(less),
-    MPSNNComparisonTypeLessOrEqual MPS_ENUM_AVAILABLE_STARTING( macos(10.14.1), ios(12.1), tvos(12.1))   MPS_SWIFT_NAME(lessOrEqual),
-    MPSNNComparisonTypeGreater     MPS_ENUM_AVAILABLE_STARTING( macos(10.14.1), ios(12.1), tvos(12.1))   MPS_SWIFT_NAME(greater),
-    MPSNNComparisonTypeGreaterOrEqual  MPS_ENUM_AVAILABLE_STARTING( macos(10.14.1), ios(12.1), tvos(12.1))   MPS_SWIFT_NAME(greaterOrEqual)
+    MPSNNComparisonTypeEqual       MPS_ENUM_AVAILABLE_STARTING( macos(10.14.1), ios(12.1), uikitformac(13.0), tvos(12.1))   MPS_SWIFT_NAME(equal),
+    MPSNNComparisonTypeNotEqual    MPS_ENUM_AVAILABLE_STARTING( macos(10.14.1), ios(12.1), uikitformac(13.0), tvos(12.1))   MPS_SWIFT_NAME(notEqual),
+    MPSNNComparisonTypeLess        MPS_ENUM_AVAILABLE_STARTING( macos(10.14.1), ios(12.1), uikitformac(13.0), tvos(12.1))   MPS_SWIFT_NAME(less),
+    MPSNNComparisonTypeLessOrEqual MPS_ENUM_AVAILABLE_STARTING( macos(10.14.1), ios(12.1), uikitformac(13.0), tvos(12.1))   MPS_SWIFT_NAME(lessOrEqual),
+    MPSNNComparisonTypeGreater     MPS_ENUM_AVAILABLE_STARTING( macos(10.14.1), ios(12.1), uikitformac(13.0), tvos(12.1))   MPS_SWIFT_NAME(greater),
+    MPSNNComparisonTypeGreaterOrEqual  MPS_ENUM_AVAILABLE_STARTING( macos(10.14.1), ios(12.1), uikitformac(13.0), tvos(12.1))   MPS_SWIFT_NAME(greaterOrEqual)
 };
     
 /*!
@@ -294,7 +294,7 @@
  *              For each pixel in the primary source image (x) and each pixel in a secondary source image (y),
  *              it applies the following function: result = (abs(x-y)) <= threshold
  */
-MPS_CLASS_AVAILABLE_STARTING( macos(10.14.1), ios(12.1), tvos(12.1))
+MPS_CLASS_AVAILABLE_STARTING( macos(10.14.1), ios(12.1), uikitformac(13.0), tvos(12.1))
 @interface  MPSNNCompare : MPSCNNArithmetic
 /*! @property   comparisonType
  *  @abstract   The comparison type to use
@@ -385,7 +385,7 @@
  *
  *              You must use one of the sub-classes of MPSImageArithmeticGradient.
  */
-MPS_CLASS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), tvos(11.3))
+MPS_CLASS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3))
 @interface MPSCNNArithmeticGradient : MPSCNNGradientKernel
 
 @property (readwrite, nonatomic) float primaryScale;
@@ -454,7 +454,7 @@
  *              combination thereof) to produce the destination image of the size that matches the
  *              primary/secondary input images used in the forward pass.
  */
-MPS_CLASS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), tvos(11.3))
+MPS_CLASS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3))
 @interface  MPSCNNAddGradient : MPSCNNArithmeticGradient
 
 /*!
@@ -494,7 +494,7 @@
  *              combination thereof) to produce the destination image of the size that matches the
  *              primary/secondary input images used in the forward pass.
  */
-MPS_CLASS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), tvos(11.3))
+MPS_CLASS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3))
 @interface  MPSCNNSubtractGradient : MPSCNNArithmeticGradient
 
 /*!
@@ -535,7 +535,7 @@
  *              combination thereof) to produce the destination image of the size that matches the
  *              primary/secondary input images used in the forward pass.
  */
-MPS_CLASS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), tvos(11.3))
+MPS_CLASS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3))
 @interface  MPSCNNMultiplyGradient : MPSCNNArithmeticGradient
 
 /*!
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSCNNNeuron.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSCNNNeuron.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSCNNNeuron.h	2018-10-19 17:06:03.000000000 -0400
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSCNNNeuron.h	2019-06-01 16:44:17.000000000 -0400
@@ -82,8 +82,8 @@
  *              https://www.tensorflow.org/api_docs/cc/class/tensorflow/ops/relu6.
  *              For default behavior, set the value of a to 1.0f and the value of b to 6.0f.
  */
-MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), tvos(11.3))
-@interface MPSNNNeuronDescriptor : NSObject <NSCopying>
+MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3))
+@interface MPSNNNeuronDescriptor : NSObject <NSCopying, NSSecureCoding>
 
 @property (readwrite, nonatomic) MPSCNNNeuronType neuronType;
 @property (readwrite, nonatomic) float a;
@@ -179,15 +179,16 @@
  *  MPSCNNNeuronTypePower           ///< f(x) = (a * x + b) ^ c
  *  MPSCNNNeuronTypeExponential     ///< f(x) = c ^ (a * x + b)
  *  MPSCNNNeuronTypeLogarithm       ///< f(x) = log_c(a * x + b)
+ *  MPSCNNNeuronTypeGeLU            ///< f(x) = (1.0 + erf(x * sqrt(0.5))) * 0.5 * x
  */
-MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(10.0), tvos(10.0))
+MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(10.0), uikitformac(13.0), tvos(10.0))
 @interface  MPSCNNNeuron : MPSCNNKernel
 
-@property (readonly, nonatomic) MPSCNNNeuronType neuronType MPS_AVAILABLE_STARTING(macos(10.13), ios(11.0), tvos(11.0));
+@property (readonly, nonatomic) MPSCNNNeuronType neuronType MPS_AVAILABLE_STARTING(macos(10.13), ios(11.0), uikitformac(13.0), tvos(11.0));
 @property (readonly, nonatomic) float a;
 @property (readonly, nonatomic) float b;
 @property (readonly, nonatomic) float c;
-@property (readonly, nonatomic, retain, nullable) NSData* data MPS_AVAILABLE_STARTING(macos(10.13), ios(11.0), tvos(11.0));
+@property (readonly, nonatomic, retain, nullable) NSData* data MPS_AVAILABLE_STARTING(macos(10.13), ios(11.0), uikitformac(13.0), tvos(11.0));
 
 /*
  * You must use initWithDevice:neuronDescriptor or use one of the sub-classes of MPSCNNNeuron instead.
@@ -206,7 +207,7 @@
  */
 -(nonnull instancetype) initWithDevice: (nonnull id <MTLDevice>) device
                       neuronDescriptor: (MPSNNNeuronDescriptor* _Nonnull) neuronDescriptor NS_DESIGNATED_INITIALIZER
-MPS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), tvos(11.3));
+MPS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3));
 
 /*! @abstract NSSecureCoding compatability
  *  @discussion While the standard NSSecureCoding/NSCoding method
@@ -256,11 +257,12 @@
  *                                               [ a * log(c) * c^(a * x + b), if c != -1
  *  MPSCNNNeuronTypeLogarithm       ///< df/dx = [            a / (a * in + b), if c == -1
  *                                               [ a / (log(c) * (a * in + b)), if c != -1
+ *  MPSCNNNeuronTypeGeLU            ///< df/dx = 0.5 * (1.0 + erf(x * sqrt(0.5))) + (sqrt(0.5) * M_2_SQRTPI * exp(-x*x * 0.5) * x) )
  *
  * The result of the above operation is multiplied with the gradient, computed
  * by the preceeding filter (going backwards).
  */
-MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), tvos(11.3))
+MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3))
 @interface MPSCNNNeuronGradient : MPSCNNGradientKernel
 
 @property (readonly, nonatomic) MPSCNNNeuronType neuronType;
@@ -286,7 +288,7 @@
  */
 -(nonnull instancetype) initWithDevice: (nonnull id <MTLDevice>) device
                       neuronDescriptor: (MPSNNNeuronDescriptor* _Nonnull) neuronDescriptor NS_DESIGNATED_INITIALIZER
-MPS_AVAILABLE_STARTING(macos(10.13), ios(11.0), tvos(11.0));
+MPS_AVAILABLE_STARTING(macos(10.13), ios(11.0), uikitformac(13.0), tvos(11.0));
 
 /*! @abstract NSSecureCoding compatability
  *  @discussion While the standard NSSecureCoding/NSCoding method
@@ -312,7 +314,7 @@
  *  @dependency This depends on Metal.framework
  *  @discussion Specifies the linear neuron filter. For each pixel, applies the following function: f(x) = a * x + b
  */
-MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(10.0), tvos(10.0))
+MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(10.0), uikitformac(13.0), tvos(10.0))
 @interface  MPSCNNNeuronLinear : MPSCNNNeuron
 
 /*!
@@ -326,7 +328,7 @@
                                      a: (float) a
                                      b: (float) b NS_DESIGNATED_INITIALIZER
                 MPS_AVAILABLE_STARTING_BUT_DEPRECATED(  "Please use MPSCNNNeuron initWithDevice:neuronDescriptor.",
-                                                      macos(10.13, 10.14), ios(10.0, 12.0), tvos(10.0, 12.0));
+                                                      macos(10.13, 10.14), ios(10.0, 12.0), tvos(10.0, 12.0))  MPS_UNAVAILABLE(uikitformac);
 
 /*
  * You must use initWithDevice:a:b instead
@@ -345,7 +347,7 @@
  *              This is called Leaky ReLU in literature. Some literature defines
  *              classical ReLU as max(0, x). If you want this behavior, simply pass a = 0
  */
-MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(10.0), tvos(10.0))
+MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(10.0), uikitformac(13.0), tvos(10.0))
 @interface  MPSCNNNeuronReLU : MPSCNNNeuron
 
 /*!
@@ -357,7 +359,7 @@
 -(nonnull instancetype) initWithDevice: (nonnull id <MTLDevice>) device
                                      a: (float) a NS_DESIGNATED_INITIALIZER
     MPS_AVAILABLE_STARTING_BUT_DEPRECATED(  "Please use MPSCNNNeuron initWithDevice:neuronDescriptor.",
-                                      macos(10.13, 10.14), ios(10.0, 12.0), tvos(10.0, 12.0));
+                                      macos(10.13, 10.14), ios(10.0, 12.0), tvos(10.0, 12.0))  MPS_UNAVAILABLE(uikitformac);
 
 
 /*
@@ -378,7 +380,7 @@
  *              this to ReLu where parameter a is shared across all channels.
  *              See https://arxiv.org/pdf/1502.01852.pdf for details.
  */
-MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(11.0), tvos(11.0))
+MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(11.0), uikitformac(13.0), tvos(11.0))
 @interface  MPSCNNNeuronPReLU : MPSCNNNeuron
 
 /*!
@@ -393,7 +395,7 @@
                                      a: (const float* _Nonnull) a
                                  count: (NSUInteger) count NS_DESIGNATED_INITIALIZER
             MPS_AVAILABLE_STARTING_BUT_DEPRECATED(  "Please use MPSCNNNeuron initWithDevice:neuronDescriptor.",
-                                      macos(10.13, 10.14), ios(10.0, 12.0), tvos(10.0, 12.0));
+                                      macos(10.13, 10.14), ios(10.0, 12.0), tvos(10.0, 12.0))  MPS_UNAVAILABLE(uikitformac);
 
 
 /*
@@ -409,7 +411,7 @@
  *  @dependency This depends on Metal.framework
  *  @discussion Specifies the sigmoid neuron filter.  For each pixel, applies the following function: f(x) = 1 / (1 + e^-x)
  */
-MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(10.0), tvos(10.0))
+MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(10.0), uikitformac(13.0), tvos(10.0))
 @interface  MPSCNNNeuronSigmoid : MPSCNNNeuron
 
 /*!
@@ -419,7 +421,7 @@
  */
 -(nonnull instancetype) initWithDevice: (nonnull id <MTLDevice>) device NS_DESIGNATED_INITIALIZER
                 MPS_AVAILABLE_STARTING_BUT_DEPRECATED(  "Please use MPSCNNNeuron initWithDevice:neuronDescriptor.",
-                                      macos(10.13, 10.14), ios(10.0, 12.0), tvos(10.0, 12.0));
+                                      macos(10.13, 10.14), ios(10.0, 12.0), tvos(10.0, 12.0))  MPS_UNAVAILABLE(uikitformac);
 
 
 @end    /* MPSCNNNeuronSigmoid */
@@ -430,7 +432,7 @@
  *  @dependency This depends on Metal.framework
  *  @discussion Specifies the hard sigmoid neuron filter.  For each pixel, applies the following function: f(x) = clamp((a * x) + b, 0, 1)
  */
-MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(11.0), tvos(11.0))
+MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(11.0), uikitformac(13.0), tvos(11.0))
 @interface  MPSCNNNeuronHardSigmoid : MPSCNNNeuron
 
 /*!
@@ -444,7 +446,7 @@
                                      a: (float) a
                                      b: (float) b NS_DESIGNATED_INITIALIZER
                 MPS_AVAILABLE_STARTING_BUT_DEPRECATED(  "Please use MPSCNNNeuron initWithDevice:neuronDescriptor.",
-                                      macos(10.13, 10.14), ios(10.0, 12.0), tvos(10.0, 12.0));
+                                      macos(10.13, 10.14), ios(10.0, 12.0), tvos(10.0, 12.0))  MPS_UNAVAILABLE(uikitformac);
 
 /*
  * Use initWithDevice:a:b: instead
@@ -460,7 +462,7 @@
  *  @discussion Specifies the hyperbolic tangent neuron filter.
  *              For each pixel, applies the following function: f(x) = a * tanh(b * x)
  */
-MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(10.0), tvos(10.0))
+MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(10.0), uikitformac(13.0), tvos(10.0))
 @interface  MPSCNNNeuronTanH : MPSCNNNeuron
 
 /*!
@@ -474,7 +476,7 @@
                                      a: (float) a
                                      b: (float) b NS_DESIGNATED_INITIALIZER
             MPS_AVAILABLE_STARTING_BUT_DEPRECATED(  "Please use MPSCNNNeuron initWithDevice:neuronDescriptor.",
-                                      macos(10.13, 10.14), ios(10.0, 12.0), tvos(10.0, 12.0));
+                                      macos(10.13, 10.14), ios(10.0, 12.0), tvos(10.0, 12.0))  MPS_UNAVAILABLE(uikitformac);
 
 /*
  * Use initWithDevice:a:b: instead
@@ -489,7 +491,7 @@
  *  @dependency This depends on Metal.framework
  *  @discussion Specifies the absolute neuron filter.  For each pixel, applies the following function: f(x) = | x |
  */
-MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(10.0), tvos(10.0))
+MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(10.0), uikitformac(13.0), tvos(10.0))
 @interface  MPSCNNNeuronAbsolute : MPSCNNNeuron
 
 /*!
@@ -499,7 +501,7 @@
  */
 -(nonnull instancetype) initWithDevice: (nonnull id <MTLDevice>) device NS_DESIGNATED_INITIALIZER
             MPS_AVAILABLE_STARTING_BUT_DEPRECATED(  "Please use MPSCNNNeuron initWithDevice:neuronDescriptor.",
-                                      macos(10.13, 10.14), ios(10.0, 12.0), tvos(10.0, 12.0));
+                                      macos(10.13, 10.14), ios(10.0, 12.0), tvos(10.0, 12.0))  MPS_UNAVAILABLE(uikitformac);
 
 
 @end    /* MPSCNNNeuronAbsolute */
@@ -511,7 +513,7 @@
  *  @discussion Specifies the parametric softplus neuron filter.
  *              For each pixel, applies the following function: f(x) = a * log(1 + e^(b * x))
  */
-MPS_CLASS_AVAILABLE_STARTING(macos(10.13), ios(11.0), tvos(11.0))
+MPS_CLASS_AVAILABLE_STARTING(macos(10.13), ios(11.0), uikitformac(13.0), tvos(11.0))
 @interface  MPSCNNNeuronSoftPlus : MPSCNNNeuron
 
 /*!
@@ -525,7 +527,7 @@
                                      a: (float) a
                                      b: (float) b NS_DESIGNATED_INITIALIZER
         MPS_AVAILABLE_STARTING_BUT_DEPRECATED(  "Please use MPSCNNNeuron initWithDevice:neuronDescriptor.",
-                                      macos(10.13, 10.14), ios(10.0, 12.0), tvos(10.0, 12.0));
+                                      macos(10.13, 10.14), ios(10.0, 12.0), tvos(10.0, 12.0))  MPS_UNAVAILABLE(uikitformac);
 
 /*
  * Use initWithDevice:a:b: instead
@@ -541,7 +543,7 @@
  *  @discussion Specifies the softsign neuron filter.
  *              For each pixel, applies the following function: f(x) = x / (1 + abs(x))
  */
-MPS_CLASS_AVAILABLE_STARTING(macos(10.13), ios(11.0), tvos(11.0))
+MPS_CLASS_AVAILABLE_STARTING(macos(10.13), ios(11.0), uikitformac(13.0), tvos(11.0))
 @interface  MPSCNNNeuronSoftSign : MPSCNNNeuron
 
 /*!
@@ -551,7 +553,7 @@
  */
 -(nonnull instancetype) initWithDevice: (nonnull id <MTLDevice>) device NS_DESIGNATED_INITIALIZER
         MPS_AVAILABLE_STARTING_BUT_DEPRECATED(  "Please use MPSCNNNeuron initWithDevice:neuronDescriptor.",
-                                      macos(10.13, 10.14), ios(10.0, 12.0), tvos(10.0, 12.0));
+                                      macos(10.13, 10.14), ios(10.0, 12.0), tvos(10.0, 12.0))  MPS_UNAVAILABLE(uikitformac);
 
 
 @end    /* MPSCNNNeuronSoftSign */
@@ -564,7 +566,7 @@
  *              For each pixel, applies the following function: f(x) = [ a * (exp(x) - 1), x <  0
  *                                                                     [ x               , x >= 0
  */
-MPS_CLASS_AVAILABLE_STARTING(macos(10.13), ios(11.0), tvos(11.0))
+MPS_CLASS_AVAILABLE_STARTING(macos(10.13), ios(11.0), uikitformac(13.0), tvos(11.0))
 @interface  MPSCNNNeuronELU : MPSCNNNeuron
 
 /*!
@@ -576,7 +578,7 @@
 -(nonnull instancetype) initWithDevice: (nonnull id <MTLDevice>) device
                                      a: (float) a NS_DESIGNATED_INITIALIZER
     MPS_AVAILABLE_STARTING_BUT_DEPRECATED(  "Please use MPSCNNNeuron initWithDevice:neuronDescriptor.",
-                                      macos(10.13, 10.14), ios(10.0, 12.0), tvos(10.0, 12.0));
+                                      macos(10.13, 10.14), ios(10.0, 12.0), tvos(10.0, 12.0))  MPS_UNAVAILABLE(uikitformac);
 
 /*
  * Use initWithDevice:a: instead
@@ -598,7 +600,7 @@
  *              https://www.tensorflow.org/api_docs/cc/class/tensorflow/ops/relu6.
  *
  */
-MPS_CLASS_AVAILABLE_STARTING(macos(10.13), ios(11.0), tvos(11.0))
+MPS_CLASS_AVAILABLE_STARTING(macos(10.13), ios(11.0), uikitformac(13.0), tvos(11.0))
 @interface  MPSCNNNeuronReLUN : MPSCNNNeuron
 
 /*!
@@ -612,7 +614,7 @@
                                      a: (float) a
                                      b: (float) b NS_DESIGNATED_INITIALIZER
         MPS_AVAILABLE_STARTING_BUT_DEPRECATED(  "Please use MPSCNNNeuron initWithDevice:neuronDescriptor.",
-                                      macos(10.13, 10.14), ios(10.0, 12.0), tvos(10.0, 12.0));
+                                      macos(10.13, 10.14), ios(10.0, 12.0), tvos(10.0, 12.0))  MPS_UNAVAILABLE(uikitformac);
 
 /*
  * Use initWithDevice:a: instead
@@ -629,7 +631,7 @@
  *              For each pixel, applies the following function: f(x) = (a * x + b) ^ c.
  *
  */
-MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), tvos(11.3))
+MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3))
 @interface  MPSCNNNeuronPower : MPSCNNNeuron
 
 /*!
@@ -645,7 +647,7 @@
                                      b: (float) b
                                      c: (float) c NS_DESIGNATED_INITIALIZER
     MPS_AVAILABLE_STARTING_BUT_DEPRECATED(  "Please use MPSCNNNeuron initWithDevice:neuronDescriptor.",
-                                      macos(10.13, 10.14), ios(10.0, 12.0), tvos(10.0, 12.0));
+                                      macos(10.13, 10.14), ios(10.0, 12.0), tvos(10.0, 12.0))  MPS_UNAVAILABLE(uikitformac);
 
 /*
  * Use initWithDevice:a:b:c instead
@@ -663,7 +665,7 @@
  *
  *              If the value of c is -1.0f, the base (c) is set to e.
  */
-MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), tvos(11.3))
+MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3))
 @interface  MPSCNNNeuronExponential : MPSCNNNeuron
 
 /*!
@@ -679,7 +681,7 @@
                                      b: (float) b
                                      c: (float) c NS_DESIGNATED_INITIALIZER
     MPS_AVAILABLE_STARTING_BUT_DEPRECATED(  "Please use MPSCNNNeuron initWithDevice:neuronDescriptor.",
-                                      macos(10.13, 10.14), ios(10.0, 12.0), tvos(10.0, 12.0));
+                                      macos(10.13, 10.14), ios(10.0, 12.0), tvos(10.0, 12.0))  MPS_UNAVAILABLE(uikitformac);
 
 /*
  * Use initWithDevice:a:b:c instead
@@ -697,7 +699,7 @@
  *
  *              If the value of c is -1.0f, the base (c) is set to e.
  */
-MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), tvos(11.3))
+MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3))
 @interface  MPSCNNNeuronLogarithm : MPSCNNNeuron
 
 /*!
@@ -713,7 +715,7 @@
                                      b: (float) b
                                      c: (float) c NS_DESIGNATED_INITIALIZER
     MPS_AVAILABLE_STARTING_BUT_DEPRECATED(  "Please use MPSCNNNeuron initWithDevice:neuronDescriptor.",
-                                      macos(10.13, 10.14), ios(10.0, 12.0), tvos(10.0, 12.0));
+                                      macos(10.13, 10.14), ios(10.0, 12.0), tvos(10.0, 12.0))  MPS_UNAVAILABLE(uikitformac);
 
 /*
  * Use initWithDevice:a:b:c instead
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSCNNNeuronType.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSCNNNeuronType.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSCNNNeuronType.h	2018-10-16 01:39:16.000000000 -0400
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSCNNNeuronType.h	2019-06-02 01:41:23.000000000 -0400
@@ -18,24 +18,25 @@
 typedef NS_ENUM(int32_t, MPSCNNNeuronType)
 #endif
 {
-    MPSCNNNeuronTypeNone            MPS_ENUM_AVAILABLE_STARTING(macos(10.13), ios(11.0), tvos(11.0)) MPS_SWIFT_NAME(none) = 0, ///< f(x) = x
-    MPSCNNNeuronTypeReLU            MPS_ENUM_AVAILABLE_STARTING(macos(10.13), ios(11.0), tvos(11.0)), ///< f(x) = x >= 0 ? x : a * x;  rectified linear unit
-    MPSCNNNeuronTypeLinear          MPS_ENUM_AVAILABLE_STARTING(macos(10.13), ios(11.0), tvos(11.0)), ///< f(x) = a * x + b
-    MPSCNNNeuronTypeSigmoid         MPS_ENUM_AVAILABLE_STARTING(macos(10.13), ios(11.0), tvos(11.0)), ///< f(x) = 1 / (1 + e^-x)
-    MPSCNNNeuronTypeHardSigmoid     MPS_ENUM_AVAILABLE_STARTING(macos(10.13), ios(11.0), tvos(11.0)), ///< f(x) = clamp((x * a) + b, 0, 1)
-    MPSCNNNeuronTypeTanH            MPS_ENUM_AVAILABLE_STARTING(macos(10.13), ios(11.0), tvos(11.0)), ///< f(x) = a * tanh(b * x)
-    MPSCNNNeuronTypeAbsolute        MPS_ENUM_AVAILABLE_STARTING(macos(10.13), ios(11.0), tvos(11.0)), ///< f(x) = fabs(x)
-    MPSCNNNeuronTypeSoftPlus        MPS_ENUM_AVAILABLE_STARTING(macos(10.13), ios(11.0), tvos(11.0)), ///< f(x) = a * log(1 + e^(b * x))
-    MPSCNNNeuronTypeSoftSign        MPS_ENUM_AVAILABLE_STARTING(macos(10.13), ios(11.0), tvos(11.0)), ///< f(x) = x / (1 + abs(x))
-    MPSCNNNeuronTypeELU             MPS_ENUM_AVAILABLE_STARTING(macos(10.13), ios(11.0), tvos(11.0)), ///< f(x) = x >= 0 ? x : a * (exp(x) - 1); exponential linear unit
-    MPSCNNNeuronTypePReLU           MPS_ENUM_AVAILABLE_STARTING(macos(10.13), ios(11.0), tvos(11.0)), ///< Same as ReLU except parameter a is per channel; parameterized rectified linear unit
-    MPSCNNNeuronTypeReLUN           MPS_ENUM_AVAILABLE_STARTING(macos(10.13), ios(11.0), tvos(11.0)), ///< f(x) = min((x >= 0 ? x : a * x), b); clamped rectified liniear unit
-    MPSCNNNeuronTypePower           MPS_ENUM_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), tvos(11.3)), ///< f(x) = (a * x + b) ^ c
-    MPSCNNNeuronTypeExponential     MPS_ENUM_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), tvos(11.3)), ///< f(x) = c ^ (a * x + b)
-    MPSCNNNeuronTypeLogarithm       MPS_ENUM_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), tvos(11.3)), ///< f(x) = log_c(a * x + b)
-    
+    MPSCNNNeuronTypeNone            MPS_ENUM_AVAILABLE_STARTING(macos(10.13), ios(11.0), uikitformac(13.0), tvos(11.0)) MPS_SWIFT_NAME(none) = 0, ///< f(x) = x
+    MPSCNNNeuronTypeReLU            MPS_ENUM_AVAILABLE_STARTING(macos(10.13), ios(11.0), uikitformac(13.0), tvos(11.0)), ///< f(x) = x >= 0 ? x : a * x;  rectified linear unit
+    MPSCNNNeuronTypeLinear          MPS_ENUM_AVAILABLE_STARTING(macos(10.13), ios(11.0), uikitformac(13.0), tvos(11.0)), ///< f(x) = a * x + b
+    MPSCNNNeuronTypeSigmoid         MPS_ENUM_AVAILABLE_STARTING(macos(10.13), ios(11.0), uikitformac(13.0), tvos(11.0)), ///< f(x) = 1 / (1 + e^-x)
+    MPSCNNNeuronTypeHardSigmoid     MPS_ENUM_AVAILABLE_STARTING(macos(10.13), ios(11.0), uikitformac(13.0), tvos(11.0)), ///< f(x) = clamp((x * a) + b, 0, 1)
+    MPSCNNNeuronTypeTanH            MPS_ENUM_AVAILABLE_STARTING(macos(10.13), ios(11.0), uikitformac(13.0), tvos(11.0)), ///< f(x) = a * tanh(b * x)
+    MPSCNNNeuronTypeAbsolute        MPS_ENUM_AVAILABLE_STARTING(macos(10.13), ios(11.0), uikitformac(13.0), tvos(11.0)), ///< f(x) = fabs(x)
+    MPSCNNNeuronTypeSoftPlus        MPS_ENUM_AVAILABLE_STARTING(macos(10.13), ios(11.0), uikitformac(13.0), tvos(11.0)), ///< f(x) = a * log(1 + e^(b * x))
+    MPSCNNNeuronTypeSoftSign        MPS_ENUM_AVAILABLE_STARTING(macos(10.13), ios(11.0), uikitformac(13.0), tvos(11.0)), ///< f(x) = x / (1 + abs(x))
+    MPSCNNNeuronTypeELU             MPS_ENUM_AVAILABLE_STARTING(macos(10.13), ios(11.0), uikitformac(13.0), tvos(11.0)), ///< f(x) = x >= 0 ? x : a * (exp(x) - 1); exponential linear unit
+    MPSCNNNeuronTypePReLU           MPS_ENUM_AVAILABLE_STARTING(macos(10.13), ios(11.0), uikitformac(13.0), tvos(11.0)), ///< Same as ReLU except parameter a is per channel; parameterized rectified linear unit
+    MPSCNNNeuronTypeReLUN           MPS_ENUM_AVAILABLE_STARTING(macos(10.13), ios(11.0), uikitformac(13.0), tvos(11.0)), ///< f(x) = min((x >= 0 ? x : a * x), b); clamped rectified liniear unit
+    MPSCNNNeuronTypePower           MPS_ENUM_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3)), ///< f(x) = (a * x + b) ^ c
+    MPSCNNNeuronTypeExponential     MPS_ENUM_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3)), ///< f(x) = c ^ (a * x + b)
+    MPSCNNNeuronTypeLogarithm       MPS_ENUM_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3)), ///< f(x) = log_c(a * x + b)
+    MPSCNNNeuronTypeGeLU            MPS_ENUM_AVAILABLE_STARTING(macos(10.15), ios(13.0), uikitformac(13.0), tvos(13.0)), ///< f(x) = (1.0 + erf(x * sqrt(0.5))) * 0.5 * x
+
     // must be last
-    MPSCNNNeuronTypeCount           MPS_ENUM_AVAILABLE_STARTING(macos(10.13), ios(11.0), tvos(11.0)), ///< holds the number of MPSCNNNeuronTypes
+    MPSCNNNeuronTypeCount           MPS_ENUM_AVAILABLE_STARTING(macos(10.13), ios(11.0), uikitformac(13.0), tvos(11.0)), ///< holds the number of MPSCNNNeuronTypes
 }
 #if defined(DOXYGEN) || defined(__METAL_VERSION__)
     MPSCNNNeuronType
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSCNNNormalization.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSCNNNormalization.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSCNNNormalization.h	2018-09-15 03:38:49.000000000 -0400
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSCNNNormalization.h	2019-06-01 16:44:17.000000000 -0400
@@ -32,7 +32,7 @@
  *              parameters delta and alpha does not result in a situation where the denominator
  *              becomes zero - in such situations the resulting pixel-value is undefined.
  */
-MPS_CLASS_AVAILABLE_STARTING( macos(10.12), ios(10.0), tvos(10.0))
+MPS_CLASS_AVAILABLE_STARTING( macos(10.12), ios(10.0), uikitformac(13.0), tvos(10.0))
 @interface MPSCNNSpatialNormalization : MPSCNNKernel
 
 /*! @property   alpha
@@ -75,7 +75,7 @@
  */
 -(nullable instancetype) initWithCoder:(NSCoder * __nonnull)aDecoder
                                 device:(nonnull id <MTLDevice>) device NS_DESIGNATED_INITIALIZER
-                    MPS_AVAILABLE_STARTING(macos(10.13), ios(11.0), tvos(11.0));
+                    MPS_AVAILABLE_STARTING(macos(10.13), ios(11.0), uikitformac(13.0), tvos(11.0));
 
 /*
  * Use initWithDevice:kernelWidth:kernelHeight instead
@@ -112,7 +112,7 @@
  *              For correct gradient computation all parameters must be the same as the original normalization filter.
  */
 
-MPS_CLASS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), tvos(11.3))
+MPS_CLASS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3))
 @interface MPSCNNSpatialNormalizationGradient : MPSCNNGradientKernel
 
 /*! @property   alpha
@@ -188,7 +188,7 @@
  *              against tiny variances is to regulate the expression with a small value for delta, for example
  *              delta = 1/1024 = 0.0009765625.
  */
-MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(10.0), tvos(10.0))
+MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(10.0), uikitformac(13.0), tvos(10.0))
 @interface MPSCNNLocalContrastNormalization : MPSCNNKernel
 
 /*! @property   alpha
@@ -252,7 +252,7 @@
  */
 -(nullable instancetype) initWithCoder:(NSCoder * __nonnull)aDecoder
                                 device:(nonnull id <MTLDevice>) device NS_DESIGNATED_INITIALIZER
-                    MPS_AVAILABLE_STARTING(macos(10.13), ios(11.0), tvos(11.0));
+                    MPS_AVAILABLE_STARTING(macos(10.13), ios(11.0), uikitformac(13.0), tvos(11.0));
 
 /*
  * Use initWithDevice:kernelWidth:kernelHeight instead
@@ -299,7 +299,7 @@
  *
  *              For correct gradient computation all parameters must be the same as the original normalization filter.
  */
-MPS_CLASS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), tvos(11.3))
+MPS_CLASS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3))
 @interface MPSCNNLocalContrastNormalizationGradient : MPSCNNGradientKernel
 
 /*! @property   alpha
@@ -389,7 +389,7 @@
  *              parameters delta and alpha does not result in a situation where the denominator
  *              becomes zero - in such situations the resulting pixel-value is undefined.
  */
-MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(10.0), tvos(10.0))
+MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(10.0), uikitformac(13.0), tvos(10.0))
 @interface MPSCNNCrossChannelNormalization : MPSCNNKernel
 
 /*! @property   alpha
@@ -435,7 +435,7 @@
  */
 -(nullable instancetype) initWithCoder:(NSCoder * __nonnull)aDecoder
                                 device:(nonnull id <MTLDevice>) device NS_DESIGNATED_INITIALIZER
-                    MPS_AVAILABLE_STARTING(macos(10.13), ios(11.0), tvos(11.0));
+                    MPS_AVAILABLE_STARTING(macos(10.13), ios(11.0), uikitformac(13.0), tvos(11.0));
 
 
 /*
@@ -473,7 +473,7 @@
  *
  *              For correct gradient computation all parameters must be the same as the original normalization filter.
  */
-MPS_CLASS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), tvos(11.3))
+MPS_CLASS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3))
 @interface MPSCNNCrossChannelNormalizationGradient : MPSCNNGradientKernel
 
 /*! @property   alpha
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSCNNNormalizationWeights.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSCNNNormalizationWeights.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSCNNNormalizationWeights.h	2018-10-16 01:39:16.000000000 -0400
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSCNNNormalizationWeights.h	2019-06-02 01:41:23.000000000 -0400
@@ -21,7 +21,7 @@
  *               and bias in either an MPSCNNInstanceNormalization or MPSCNNBatchNormalization
  *               operation.
  */
-MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), tvos(11.3))
+MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3))
 @interface MPSCNNNormalizationGammaAndBetaState : MPSState
 
 /*! @property   gamma
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSCNNPooling.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSCNNPooling.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSCNNPooling.h	2018-10-19 17:06:03.000000000 -0400
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSCNNPooling.h	2019-06-01 16:49:33.000000000 -0400
@@ -24,7 +24,7 @@
  *              rectangles (overlapping or non-overlapping) and, for each such sub-region, outputs a value.
  *              The pooling operation is used in computer vision to reduce the dimensionality of intermediate representations.
  */
-MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(10.0), tvos(10.0))
+MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(10.0), uikitformac(13.0), tvos(10.0))
 @interface  MPSCNNPooling : MPSCNNKernel
 
 
@@ -64,7 +64,7 @@
  */
 -(nullable instancetype) initWithCoder:(NSCoder * __nonnull)aDecoder
                                 device:(nonnull id <MTLDevice>) device NS_DESIGNATED_INITIALIZER
-MPS_AVAILABLE_STARTING(macos(10.13), ios(11.0), tvos(11.0));
+MPS_AVAILABLE_STARTING(macos(10.13), ios(11.0), uikitformac(13.0), tvos(11.0));
 
 
 
@@ -198,7 +198,7 @@
  *  @discussion Specifies the max pooling filter.  For each pixel, returns the maximum value of pixels
  *              in the kernelWidth x kernelHeight filter region.
  */
-MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(10.0), tvos(10.0))
+MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(10.0), uikitformac(13.0), tvos(10.0))
 @interface  MPSCNNPoolingMax : MPSCNNPooling
 
 /*!
@@ -225,7 +225,7 @@
  */
 -(nullable instancetype) initWithCoder:(NSCoder * __nonnull)aDecoder
                                 device:(nonnull id <MTLDevice>) device NS_DESIGNATED_INITIALIZER
-MPS_AVAILABLE_STARTING(macos(10.13), ios(11.0), tvos(11.0));
+MPS_AVAILABLE_STARTING(macos(10.13), ios(11.0), uikitformac(13.0), tvos(11.0));
 
 @end    /* MPSCNNPoolingMax */
 
@@ -241,7 +241,7 @@
  *              average. In case the filtering window is entirely outside the source image border the
  *              outputted value will be zero.
  */
-MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(10.0), tvos(10.0))
+MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(10.0), uikitformac(13.0), tvos(10.0))
 @interface  MPSCNNPoolingAverage : MPSCNNPooling
 
 
@@ -291,7 +291,7 @@
  */
 -(nullable instancetype) initWithCoder:(NSCoder * __nonnull)aDecoder
                                 device:(nonnull id <MTLDevice>) device NS_DESIGNATED_INITIALIZER
-MPS_AVAILABLE_STARTING(macos(10.13), ios(11.0), tvos(11.0));
+MPS_AVAILABLE_STARTING(macos(10.13), ios(11.0), uikitformac(13.0), tvos(11.0));
 
 @end    /* MPSCNNPoolingAverage */
 
@@ -303,7 +303,7 @@
  *              in the kernelWidth x kernelHeight filter region.
  *                  out[c,x,y] = sqrt ( sum_{dx,dy} in[c,x+dx,y+dy] * in[c,x+dx,y+dy] ).
  */
-MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(11.0), tvos(11.0))
+MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(11.0), uikitformac(13.0), tvos(11.0))
 @interface  MPSCNNPoolingL2Norm : MPSCNNPooling
 
 /*!
@@ -339,7 +339,7 @@
  *  @discussion Specifies the dilated max pooling filter.  For each pixel, returns the maximum value of pixels
  *              in the kernelWidth x kernelHeight filter region by step size dilationRateX x dilationRateY.
  */
-MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(11.0), tvos(11.0) )
+MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(11.0), uikitformac(13.0), tvos(11.0) )
 @interface  MPSCNNDilatedPoolingMax : MPSCNNPooling
 
 /*! @property   dilationRateX
@@ -445,7 +445,7 @@
  *              The actual value of d out(x) / d in(y) depends on the pooling operation and these are defined in the
  *              subclasses of MPSCNNPoolingGradient.
  */
-MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), tvos(11.3))
+MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3))
 @interface  MPSCNNPoolingGradient : MPSCNNGradientKernel
 
 /*! @property   sourceSize
@@ -542,7 +542,7 @@
  *              recommended to use a temporary image of correct size (see MPSTemporaryImage) for the
  *              secondary source image parameter.
  */
-MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), tvos(11.3))
+MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3))
 @interface  MPSCNNPoolingAverageGradient : MPSCNNPoolingGradient
 
 
@@ -638,7 +638,7 @@
  *              Later we may add encode calls to MPSCNNPoolingMax that produce a state that contains the
  *              coordinates of the maximal values to be consumed by the gradient filters.
  */
-MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), tvos(11.3))
+MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3))
 @interface  MPSCNNPoolingMaxGradient : MPSCNNPoolingGradient
 
 
@@ -694,7 +694,7 @@
  *                                 {  0, otherwise,
  *              and out(x) is the L2-norm pooling value at point 'x' defined above.
  */
-MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), tvos(11.3))
+MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3))
 @interface  MPSCNNPoolingL2NormGradient : MPSCNNPoolingGradient
 
 
@@ -734,7 +734,7 @@
  *  @discussion Specifies the filter for computing the gradient of the dilated max pooling filter.
  *              For details see comments on MPSCNNPoolingMaxGradient.
  */
-MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), tvos(11.3))
+MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3))
 @interface  MPSCNNDilatedPoolingMaxGradient : MPSCNNPoolingGradient
 
 /*!
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSCNNSoftMax.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSCNNSoftMax.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSCNNSoftMax.h	2018-10-19 17:06:03.000000000 -0400
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSCNNSoftMax.h	2019-06-02 01:41:24.000000000 -0400
@@ -30,7 +30,7 @@
  *                      where N is the number of feature channels
  *
  */
-MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(10.0), tvos(10.0))
+MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(10.0), uikitformac(13.0), tvos(10.0))
 @interface MPSCNNSoftMax : MPSCNNKernel
 
 @end    /* MPSCNNSoftMax */
@@ -52,7 +52,7 @@
  *              The original output of corresponding softMax is the secondary source.
  *
  */
-MPS_CLASS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), tvos(11.3))
+MPS_CLASS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3))
 @interface MPSCNNSoftMaxGradient : MPSCNNGradientKernel
 
 /*!
@@ -92,7 +92,7 @@
  *                      where N is the number of feature channels and y = ln{x} satisfies e^y = x.
  *
  */
-MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(10.0), tvos(10.0))
+MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(10.0), uikitformac(13.0), tvos(10.0))
 @interface MPSCNNLogSoftMax : MPSCNNKernel
 
 @end    /* MPSCNNLogSoftMax */
@@ -114,7 +114,7 @@
  *              The original output of corresponding logSoftMax is the secondary source.
  *
  */
-MPS_CLASS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), tvos(11.3))
+MPS_CLASS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3))
 @interface MPSCNNLogSoftMaxGradient : MPSCNNGradientKernel
 
 /*!
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSCNNTypes.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSCNNTypes.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSCNNTypes.h	2018-10-16 01:39:16.000000000 -0400
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSCNNTypes.h	2019-06-02 01:41:23.000000000 -0400
@@ -23,17 +23,17 @@
 typedef NS_ENUM(uint32_t, MPSCNNLossType)
 #endif
 {
-    MPSCNNLossTypeMeanAbsoluteError             MPS_ENUM_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), tvos(11.3))
+    MPSCNNLossTypeMeanAbsoluteError             MPS_ENUM_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3))
                                                                                   MPS_SWIFT_NAME(meanAbsoluteError) = 0,  // Mean Absolute Error
-    MPSCNNLossTypeMeanSquaredError              MPS_ENUM_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), tvos(11.3)),      // Mean Squared Error
-    MPSCNNLossTypeSoftMaxCrossEntropy           MPS_ENUM_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), tvos(11.3)),      // SoftMax Cross Entropy
-    MPSCNNLossTypeSigmoidCrossEntropy           MPS_ENUM_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), tvos(11.3)),      // Sigmoid Cross Entropy
-    MPSCNNLossTypeCategoricalCrossEntropy       MPS_ENUM_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), tvos(11.3)),      // Categorical Cross Entropy
-    MPSCNNLossTypeHinge                         MPS_ENUM_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), tvos(11.3)),      // Hinge
-    MPSCNNLossTypeHuber                         MPS_ENUM_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), tvos(11.3)),      // Huber
-    MPSCNNLossTypeCosineDistance                MPS_ENUM_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), tvos(11.3)),      // Cosine Distance
-    MPSCNNLossTypeLog                           MPS_ENUM_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), tvos(11.3)),      // Log
-    MPSCNNLossTypeKullbackLeiblerDivergence     MPS_ENUM_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), tvos(11.3)),      // Kullback-Leibler Divergence
+    MPSCNNLossTypeMeanSquaredError              MPS_ENUM_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3)),      // Mean Squared Error
+    MPSCNNLossTypeSoftMaxCrossEntropy           MPS_ENUM_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3)),      // SoftMax Cross Entropy
+    MPSCNNLossTypeSigmoidCrossEntropy           MPS_ENUM_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3)),      // Sigmoid Cross Entropy
+    MPSCNNLossTypeCategoricalCrossEntropy       MPS_ENUM_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3)),      // Categorical Cross Entropy
+    MPSCNNLossTypeHinge                         MPS_ENUM_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3)),      // Hinge
+    MPSCNNLossTypeHuber                         MPS_ENUM_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3)),      // Huber
+    MPSCNNLossTypeCosineDistance                MPS_ENUM_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3)),      // Cosine Distance
+    MPSCNNLossTypeLog                           MPS_ENUM_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3)),      // Log
+    MPSCNNLossTypeKullbackLeiblerDivergence     MPS_ENUM_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3)),      // Kullback-Leibler Divergence
     
     // Must be last
     MPSCNNLossTypeCount // Holds the number of MPSCNNLossTypes
@@ -55,11 +55,11 @@
 typedef NS_ENUM(int32_t, MPSCNNReductionType)
 #endif
 {
-    MPSCNNReductionTypeNone                     MPS_ENUM_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), tvos(11.3))
+    MPSCNNReductionTypeNone                     MPS_ENUM_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3))
                                                                                                MPS_SWIFT_NAME(none) = 0,  // No reduction
-    MPSCNNReductionTypeSum                      MPS_ENUM_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), tvos(11.3)),      // Sum
-    MPSCNNReductionTypeMean                     MPS_ENUM_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), tvos(11.3)),      // Mean
-    MPSCNNReductionTypeSumByNonZeroWeights      MPS_ENUM_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), tvos(11.3)),      // Sum divided by the number of non-zero weights
+    MPSCNNReductionTypeSum                      MPS_ENUM_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3)),      // Sum
+    MPSCNNReductionTypeMean                     MPS_ENUM_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3)),      // Mean
+    MPSCNNReductionTypeSumByNonZeroWeights      MPS_ENUM_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3)),      // Sum divided by the number of non-zero weights
     
     // Must be last
     MPSCNNReductionTypeCount // Holds the number of MPSCNNReductionTypes
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSCNNUpsampling.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSCNNUpsampling.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSCNNUpsampling.h	2018-09-15 03:38:50.000000000 -0400
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSCNNUpsampling.h	2019-06-01 16:49:33.000000000 -0400
@@ -33,7 +33,7 @@
  *              
  *              Nearest and bilinear variants are supported.
  */
-MPS_CLASS_AVAILABLE_STARTING(macos(10.13), ios(11.0), tvos(11.0))
+MPS_CLASS_AVAILABLE_STARTING(macos(10.13), ios(11.0), uikitformac(13.0), tvos(11.0))
 @interface MPSCNNUpsampling : MPSCNNKernel
 
 /*! @property   scaleFactorX
@@ -70,7 +70,7 @@
  *  @dependency This depends on Metal.framework.
  *  @discussion Specifies the nearest spatial upsampling filter.
  */
-MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(11.0), tvos(11.0))
+MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(11.0), uikitformac(13.0), tvos(11.0))
 @interface MPSCNNUpsamplingNearest : MPSCNNUpsampling
 
 /*!
@@ -95,7 +95,7 @@
  *  @dependency This depends on Metal.framework.
  *  @discussion Specifies the bilinear spatial upsampling filter.
  */
-MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(11.0), tvos(11.0))
+MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(11.0), uikitformac(13.0), tvos(11.0))
 @interface MPSCNNUpsamplingBilinear : MPSCNNUpsampling
 
 /*!
@@ -170,7 +170,7 @@
  *                      w = d1 + d2 + d3 + d4
  *
  */
-MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), tvos(11.3))
+MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3))
 @interface MPSCNNUpsamplingGradient : MPSCNNGradientKernel
 
 /*! @property   scaleFactorX
@@ -201,7 +201,7 @@
  *  @dependency This depends on Metal.framework.
  *  @discussion Specifies the nearest spatial downsampling filter.
  */
-MPS_CLASS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), tvos(11.3))
+MPS_CLASS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3))
 @interface MPSCNNUpsamplingNearestGradient : MPSCNNUpsamplingGradient
 
 /*!
@@ -226,7 +226,7 @@
  *  @dependency This depends on Metal.framework.
  *  @discussion Specifies the bilinear spatial downsampling filter.
  */
-MPS_CLASS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), tvos(11.3))
+MPS_CLASS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3))
 @interface MPSCNNUpsamplingBilinearGradient : MPSCNNUpsamplingGradient
 
 /*!
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSMatrixBatchNormalization.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSMatrixBatchNormalization.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSMatrixBatchNormalization.h	2018-10-16 01:39:16.000000000 -0400
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSMatrixBatchNormalization.h	2019-06-01 16:49:33.000000000 -0400
@@ -38,7 +38,7 @@
  *              Optionally a neuron activation function may be applied to the result.
  *
  */
-MPS_CLASS_AVAILABLE_STARTING( macos(10.14), ios(12.0), tvos(12.0))
+MPS_CLASS_AVAILABLE_STARTING( macos(10.14), ios(12.0), uikitformac(13.0), tvos(12.0))
 @interface MPSMatrixBatchNormalization : MPSMatrixUnaryKernel
 
 /*! @property   sourceNumberOfFeatureVectors
@@ -211,7 +211,7 @@
  *
  *
  */
-MPS_CLASS_AVAILABLE_STARTING( macos(10.14), ios(12.0), tvos(12.0))
+MPS_CLASS_AVAILABLE_STARTING( macos(10.14), ios(12.0), uikitformac(13.0), tvos(12.0))
 @interface MPSMatrixBatchNormalizationGradient : MPSMatrixBinaryKernel
 
 /*! @property   sourceNumberOfFeatureVectors
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSMatrixFullyConnected.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSMatrixFullyConnected.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSMatrixFullyConnected.h	2018-10-19 17:06:40.000000000 -0400
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSMatrixFullyConnected.h	2019-06-02 01:41:23.000000000 -0400
@@ -37,7 +37,7 @@
  *              neuron() is a pointwise function applied to the intermediate result.
  *
  */
-MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(11.0), tvos(11.0))
+MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(11.0), uikitformac(13.0), tvos(11.0))
 @interface MPSMatrixFullyConnected : MPSMatrixBinaryKernel
 /*! @property   sourceNumberOfFeatureVectors
  *
@@ -208,7 +208,7 @@
  *              and MPSMatrixNeuron if a gradient is to be computed.
  *
  */
-MPS_CLASS_AVAILABLE_STARTING( macos(10.14), ios(12.0), tvos(12.0))
+MPS_CLASS_AVAILABLE_STARTING( macos(10.14), ios(12.0), uikitformac(13.0), tvos(12.0))
 @interface MPSMatrixFullyConnectedGradient : MPSMatrixBinaryKernel
 /*! @property   sourceNumberOfFeatureVectors
  *
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSMatrixNeuron.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSMatrixNeuron.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSMatrixNeuron.h	2018-09-15 03:38:50.000000000 -0400
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSMatrixNeuron.h	2019-06-01 16:44:14.000000000 -0400
@@ -39,7 +39,7 @@
  *                      unit weight matrix.
  *
  */
-MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(11.0), tvos(11.0))
+MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(11.0), uikitformac(13.0), tvos(11.0))
 @interface MPSMatrixNeuron : MPSMatrixUnaryKernel
 
 /*! @property   sourceNumberOfFeatureVectors
@@ -213,7 +213,7 @@
  *
  *
  */
-MPS_CLASS_AVAILABLE_STARTING( macos(10.14), ios(12.0), tvos(12.0))
+MPS_CLASS_AVAILABLE_STARTING( macos(10.14), ios(12.0), uikitformac(13.0), tvos(12.0))
 @interface MPSMatrixNeuronGradient : MPSMatrixBinaryKernel
 
 /*! @property   sourceNumberOfFeatureVectors
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSMatrixSum.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSMatrixSum.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSMatrixSum.h	2018-10-19 17:06:03.000000000 -0400
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSMatrixSum.h	2019-06-01 16:44:14.000000000 -0400
@@ -36,7 +36,7 @@
  *
  *              Each matrix in the array may have an independent origin.
  */
-MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(11.0), tvos(11.0))
+MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(11.0), uikitformac(13.0), tvos(11.0))
 @interface MPSMatrixSum : MPSKernel
 /*
  * Use initWithDevice:count:rows:columns:transpose instead.
@@ -70,6 +70,15 @@
 /*! @abstract   The transposition used to initialize the kernel. */
 @property (nonatomic, readonly) BOOL transpose;
 
+/*! @property   resultMatrixOrigin
+ *
+ *  @discussion The origin, relative to [0, 0] in the result matrix, at which to
+ *              start writing results.  This property is modifiable and defaults
+ *              to [0, 0] at initialization time.  If a different origin is desired
+ *              then this should be modified prior to encoding the kernel.
+ */
+@property (readwrite, nonatomic) MTLOrigin resultMatrixOrigin;
+
 /*!
  *  @abstract   Specifies a neuron activation function to be used.
  *
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSNNGradientState.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSNNGradientState.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSNNGradientState.h	2018-10-16 01:39:16.000000000 -0400
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSNNGradientState.h	2019-06-02 01:41:23.000000000 -0400
@@ -20,13 +20,13 @@
  *          Gradient states must be created with [MPSCNNKernel resultStateForSourceImage:sourceStates:destinationImage:]
  *          or analogous interfaces.
  */
-MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), tvos(11.3))
+MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3))
 @interface MPSNNGradientState : MPSState
 
 @end
 
 typedef NSArray<MPSNNGradientState *>  MPSNNGradientStateBatch
-    MPS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), tvos(11.3));
+    MPS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3));
 
 /*! @class  A state created to record MPSCNNBinaryKernel properties
  *          at the time an -encode call was made. The contents are opaque.
@@ -34,12 +34,20 @@
  *          Gradient states must be created with [MPSCNNBinaryKernel resultStateForPrimaryImage:secondaryImage:sourceStates:destinationImage:]
  *          or analogous interfaces.
  */
-MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), tvos(11.3))
+MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3))
 @interface MPSNNBinaryGradientState : MPSState
 
 @end
 
 typedef NSArray<MPSNNBinaryGradientState *>  MPSNNBinaryGradientStateBatch
-    MPS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), tvos(11.3));
+    MPS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3));
+
+MPS_CLASS_AVAILABLE_STARTING(macos(10.15.0), ios(13.0), uikitformac(13.0), tvos(13.0))
+@interface MPSNNMultiaryGradientState : MPSState
+
+@end
+
+typedef NSArray<MPSNNMultiaryGradientState *>  MPSNNMultiaryGradientStateBatch
+MPS_AVAILABLE_STARTING(macos(10.15.0), ios(13.0), uikitformac(13.0), tvos(13.0));
 
 #endif /* MPSNNGradientState_h */
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSNNGraph.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSNNGraph.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSNNGraph.h	2018-10-16 01:39:16.000000000 -0400
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSNNGraph.h	2019-06-01 16:44:17.000000000 -0400
@@ -49,7 +49,7 @@
  *              graph, including some information on why certain optimizations were not
  *              made.
  */
-MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(11.0), tvos(11.0))
+MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(11.0), uikitformac(13.0), tvos(11.0))
 @interface MPSNNGraph : MPSKernel <NSCopying, NSSecureCoding>
 
 /*! @abstract   Initialize a MPSNNGraph object on a device starting with resultImage working backward
@@ -97,23 +97,23 @@
 -(nullable instancetype)  initWithDevice: (nonnull id <MTLDevice>) device
                             resultImages: (NSArray <MPSNNImageNode *> * __nonnull) resultImages
                         resultsAreNeeded: (BOOL * __nullable) areResultsNeeded NS_DESIGNATED_INITIALIZER
-MPS_AVAILABLE_STARTING(macos(10.15), ios(13.0), tvos(13.0));
+MPS_AVAILABLE_STARTING(macos(10.15), ios(13.0), uikitformac(13.0), tvos(13.0));
 
 +(nullable instancetype)  graphWithDevice: (nonnull id <MTLDevice>) device
                              resultImages: (NSArray <MPSNNImageNode *> * __nonnull) resultImages
                          resultsAreNeeded: (BOOL * __nullable) areResultsNeeded
-MPS_AVAILABLE_STARTING(macos(10.15), ios(13.0), tvos(13.0));
+MPS_AVAILABLE_STARTING(macos(10.15), ios(13.0), uikitformac(13.0), tvos(13.0));
 
 
 -(nullable instancetype)  initWithDevice: (nonnull id <MTLDevice>) device
                              resultImage: (MPSNNImageNode * __nonnull) resultImage
 MPS_AVAILABLE_STARTING_BUT_DEPRECATED( "Please use -initWithDevice:resultImage:resultIsNeeded: instead. Without this information, too much or too little work may occur. Results may be undefined.",
-                                      macos(10.13, 10.13.4), ios(11.0, 11.3), tvos(11.0,11.3));
+                                      macos(10.13, 10.13.4), ios(11.0, 11.3), tvos(11.0,11.3))  MPS_UNAVAILABLE(uikitformac);
 
 +(nullable instancetype) graphWithDevice: (nonnull id <MTLDevice>) device
                              resultImage: (MPSNNImageNode * __nonnull) resultImage
 MPS_AVAILABLE_STARTING_BUT_DEPRECATED( "Please use +graphWithDevice:resultImage:resultIsNeeded: instead. Without this information, too much or too little work may occur. Results may be undefined.",
-                                      macos(10.13, 10.13.4), ios(11.0, 11.3), tvos(11.0,11.3));
+                                      macos(10.13, 10.13.4), ios(11.0, 11.3), tvos(11.0,11.3))  MPS_UNAVAILABLE(uikitformac);
 
 /*! @abstract NSSecureCoding compatability
  *  @discussion While the standard NSSecureCoding/NSCoding method
@@ -197,7 +197,9 @@
 -(void) reloadFromDataSources;
 
 /*! @abstract       Encode the graph to a MTLCommandBuffer
- *  @param          commandBuffer       The command buffer
+ *  @param          commandBuffer       The command buffer. If the command buffer is a MPSCommandBuffer,
+ *                                      the work will be committed to Metal in small pieces so that
+ *                                      the CPU-side latency is much reduced.
  *  @param          sourceImages        A list of MPSImages to use as the source images for the graph.
  *                                      These should be in the same order as the list returned from MPSNNGraph.sourceImageHandles.
  *                                      The images may be image arrays. Typically, this is only one or two images
@@ -213,7 +215,10 @@
  *                                      These are only the images that were tagged with MPSNNImageNode.exportFromGraph = YES. The 
  *                                      identity of the states is given by -resultStateHandles.  If temporary, each intermediateImage 
  *                                      will have a readCount of 1.  If the result was tagged exportFromGraph = YES, it will be here
- *                                      too, with a readCount of 2.
+ *                                      too, with a readCount of 2. To be able to access the images from outside the graph on the CPU,
+ *                                      your application must also set MPSNNImageNode.synchronizeResource = YES,
+ *                                      and MPSNNImageNode.imageAllocator = [MPSImage defaultAllocator]; The defaultAllocator creates
+ *                                      a permanent image that can be read with readBytes.
  *  @param      destinationStates       An optional NSMutableArray to receive any MPSState objects created as part of its operation.
  *                                      The identity of the states is given by -resultStateHandles.
  *  @result     A MPSImage or MPSTemporaryImage allocated per the destinationImageAllocator containing the output of the graph.
@@ -228,7 +233,9 @@
 /*! @abstract       Encode the graph to a MTLCommandBuffer
  *  @discussion     This interface is like the other except that it operates on a batch of images all
  *                  at once.  In addition, you may specify whether the result is needed.
- *  @param          commandBuffer       The command buffer
+ *  @param          commandBuffer       The command buffer. If the command buffer is a MPSCommandBuffer,
+ *                                      the work will be committed to Metal in small pieces so that
+ *                                      the CPU-side latency is much reduced.
  *  @param          sourceImages        A list of MPSImages to use as the source images for the graph.
  *                                      These should be in the same order as the list returned from MPSNNGraph.sourceImageHandles.
  *                                      The images may be image arrays. Typically, this is only one or two images
@@ -244,7 +251,10 @@
  *                                      These are only the images that were tagged with MPSNNImageNode.exportFromGraph = YES. The
  *                                      identity of the states is given by -resultStateHandles.  If temporary, each intermediateImage
  *                                      will have a readCount of 1.  If the result was tagged exportFromGraph = YES, it will be here
- *                                      too, with a readCount of 2.
+ *                                      too, with a readCount of 2. To be able to access the images from outside the graph on the CPU,
+ *                                      your application must also set MPSNNImageNode.synchronizeResource = YES,
+ *                                      and MPSNNImageNode.imageAllocator = [MPSImage defaultAllocator]; The defaultAllocator creates
+ *                                      a permanent image that can be read with readBytes.
  *  @param      destinationStates       An optional NSMutableArray to receive any MPSState objects created as part of its operation.
  *                                      The identity of the states is given by -resultStateHandles.
  *  @result     A MPSImageBatch or MPSTemporaryImageBatch allocated per the destinationImageAllocator containing the output of the graph.
@@ -256,7 +266,7 @@
                                             sourceStates: (NSArray<MPSStateBatch*> * __nullable) sourceStates
                                       intermediateImages: (NSMutableArray <MPSImageBatch*> * __nullable) intermediateImages
                                        destinationStates: (NSMutableArray <MPSStateBatch *> * __nullable) destinationStates
-                                MPS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), tvos(11.3));
+                                MPS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3));
 
 /*! @abstract       Encode the graph to a MTLCommandBuffer
  *
@@ -274,7 +284,9 @@
  *                  to schedule CPU and GPU work concurrently. Regrattably, it is probable that every performance
  *                  benchmark you see on the net will be based on [MTLCommandBuffer waitUntilCompleted].
  *
- *  @param          commandBuffer       The command buffer
+ *  @param          commandBuffer       The command buffer. If the command buffer is a MPSCommandBuffer,
+ *                                      the work will be committed to Metal in small pieces so that
+ *                                      the CPU-side latency is much reduced.
  *  @param          sourceImages        A list of MPSImages to use as the source images for the graph.
  *                                      These should be in the same order as the list returned from MPSNNGraph.sourceImageHandles.
  *  @result     A MPSImage or MPSTemporaryImage allocated per the destinationImageAllocator containing the output of the graph.
@@ -324,8 +336,9 @@
  *                          input images are required to generate a single graph result.
  *                          That is, the graph itself has multiple inputs.  If you need to
  *                          execute the graph multiple times, then call this API multiple
- *                          times, or better yet use [encodeToCommandBuffer:sourceImages:]
- *                          multiple times. (See discussion)
+ *                          times, or (faster) make use of MPSImageBatches using
+ *                          -executeBatchToCommandBuffer:sourceImages:sourceStates:...
+ *                          (See discussion)
  *
  *  @param  handler         A block to receive any errors generated. This block may run
  *                          on any thread and may be called before this method returns.
@@ -348,7 +361,7 @@
  *              when the graph is finished encoding. The readcount of the image(s) must be at least
  *              this value when it is passed into the -encode... method. */
 -(NSUInteger) readCountForSourceImageAtIndex: (NSUInteger) index
-    MPS_AVAILABLE_STARTING( macos(10.14.1), ios(12.1), tvos(12.1));
+    MPS_AVAILABLE_STARTING( macos(10.14.1), ios(12.1), uikitformac(13.0), tvos(12.1));
 
 /*! @abstract   Find the number of times a state will be read by the graph *
  *  @discussion From the set of state (or state batches) passed in to the graph, find
@@ -360,7 +373,7 @@
  *              when the graph is finished encoding. The read count of the state(s) must be at least
  *              this value when it is passed into the -encode... method. */
 -(NSUInteger) readCountForSourceStateAtIndex: (NSUInteger) index
-    MPS_AVAILABLE_STARTING( macos(10.14.1), ios(12.1), tvos(12.1));
+    MPS_AVAILABLE_STARTING( macos(10.14.1), ios(12.1), uikitformac(13.0), tvos(12.1));
 
 @end
 
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSNNGraphNodes.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSNNGraphNodes.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSNNGraphNodes.h	2018-09-15 03:38:50.000000000 -0400
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSNNGraphNodes.h	2019-06-02 01:41:24.000000000 -0400
@@ -38,6 +38,7 @@
 #include <MPSNeuralNetwork/MPSNeuralNetworkTypes.h>
 #include <MPSNeuralNetwork/MPSCNNNeuronType.h>
 #include <MPSNeuralNetwork/MPSCNNMath.h>
+#include <MPSNeuralNetwork/MPSCNNTypes.h>
 
 #pragma mark -
 #pragma mark Base Classes
@@ -95,6 +96,30 @@
  *                  }
  *              }
  *              @endcode
+ *
+ *              But what is a handle?  Here MPS is giving you enough rope with which to hang
+ *              yourself. Don't panic! As long as your response is not to start tying nooses,
+ *              you should be fine. It is just rope. More precisely, it is just a pointer to a
+ *              NSObject. MPS doesn't know or care what it is or does, so long as it conforms
+ *              to the MPSHandle protocol. What it does is entirely up to you. We imagine it
+ *              will be an object that describes the data that you intend to pass later to the graph.
+ *              It could be a file reference, or an input to your own software component that wraps
+ *              the graph or even the MPSImage / MPSState that you plan to use.
+ *
+ *                  Do take note of the NSSecureCoding requirement in the MPSHandle protocol, however.
+ *                  This is needed if you attempt to use NSSecureCoding to serialize the MPSNNGraph.
+ *                  Normal MPSImages and MPSStates don't do that part.
+ *
+ *              Your application should be able to use the handle to locate / create the correct
+ *              image / state or batch thereof to pass as input to the graph.  Handles are also
+ *              used to disambiguate graph intermediate images and state outputs. They aren't used
+ *              to disambiguate image results (see -[MPSNNGraph initWithDevice:resultImages:resultsAreNeeded:]
+ *              as you should already know the ordering of outputs there. It is the same as what
+ *              you asked for.
+ *
+ *              Do take note of the NSSecureCoding requirement in the MPSHandle protocol, however.
+ *              This is needed if you attempt to use NSSecureCoding to serialize the MPSNNGraph.
+ *              Normal MPSImages and MPSStates don't do that part.
  */
 @protocol MPSHandle <NSSecureCoding, NSObject>
 
@@ -127,7 +152,7 @@
  *              MPSNNFilterNode.resultImage. Image nodes that are not created by MPS
  *              (i.e. "the graph inputs") must be created by you.
  */
-MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(11.0), tvos(11.0))
+MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(11.0), uikitformac(13.0), tvos(11.0))
 @interface MPSNNImageNode : NSObject
 
 -(nonnull instancetype) initWithHandle: (NSObject <MPSHandle> * __nullable) handle NS_DESIGNATED_INITIALIZER;
@@ -180,7 +205,7 @@
 
 /*! @abstract   Set to true to cause the resource to be synchronized with the CPU
  *  @discussion It is not needed on iOS/tvOS devices, where it does nothing.  */
-@property (nonatomic, readwrite) BOOL       synchronizeResource MPS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), tvos(11.3));
+@property (nonatomic, readwrite) BOOL       synchronizeResource MPS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3));
 
 /*! @abstract   Stop training graph automatic creation at this node.
  *  @discussion An inference graph of MPSNNFilterNodes, MPSNNStateNodes and MPSNNImageNodes can be automatically
@@ -190,7 +215,7 @@
  *              nodes from being included in the training graph, set <undesired node>.resultImage.stopGradient = YES.
  *              This will prevent gradient propagation beyond this MPSNNImageNode.
  *              Default: NO */
-@property (nonatomic, readwrite) BOOL       stopGradient     MPS_AVAILABLE_STARTING( macos(10.14), ios(12.0), tvos(112.0));
+@property (nonatomic, readwrite) BOOL       stopGradient     MPS_AVAILABLE_STARTING( macos(10.14), ios(12.0), uikitformac(13.0), tvos(12.0));
 
 @end
 
@@ -202,7 +227,7 @@
  *              state may be moved into a MPSState object in order to keep the filter itself immutable.
  *              The MPSState object typically encapsulates one or more MTLResource objects.
  */
-MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(11.0), tvos(11.0))
+MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(11.0), uikitformac(13.0), tvos(11.0))
 @interface MPSNNStateNode : NSObject
 -(nonnull instancetype) init NS_UNAVAILABLE;    // These are typically obtained using  MPSNNFilterNode.resultState
                                                 // If you do need a state node, make a MPSNNStateNode subclass, instead.
@@ -231,7 +256,7 @@
 
 /*! @abstract   Set to true to cause the resource to be synchronized with the CPU
  *  @discussion Ignored on non-MacOS.   */
-@property (nonatomic, readwrite) BOOL       synchronizeResource MPS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), tvos(11.3));
+@property (nonatomic, readwrite) BOOL       synchronizeResource MPS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3));
 
 @end
 
@@ -247,21 +272,29 @@
  *              the necessary extra information like MPSNNGradientState
  *              nodes and inference filter source image nodes to the object as
  *              needed.*/
-MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), tvos(11.3))
+MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3))
 @interface MPSNNGradientStateNode : MPSNNStateNode
 @end
 
-MPS_CLASS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), tvos(11.3))
+MPS_CLASS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3))
 @interface MPSCNNConvolutionGradientStateNode : MPSNNGradientStateNode
 @end
 
+MPS_CLASS_AVAILABLE_STARTING( macos(10.15), ios(13.0), uikitformac(13.0), tvos(13.0))
+@interface MPSCNNConvolutionTransposeGradientStateNode : MPSCNNConvolutionGradientStateNode
+@end
+
 /*! @class MPSNNBinaryGradientStateNode
  */
-MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), tvos(11.3))
+MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3))
 @interface MPSNNBinaryGradientStateNode : MPSNNStateNode
 @end
 
-MPS_CLASS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), tvos(11.3))
+MPS_CLASS_AVAILABLE_STARTING(macos(10.15), ios(13.0), uikitformac(13.0), tvos(13.0))
+@interface MPSNNMultiaryGradientStateNode : MPSNNStateNode
+@end
+
+MPS_CLASS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3))
 @interface MPSNNArithmeticGradientStateNode : MPSNNBinaryGradientStateNode
 @end
 
@@ -301,7 +334,7 @@
  *              MPS neural network filter objects. Make one of those. 
  *              This class defines an polymorphic interface for them.
  */
-MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(11.0), tvos(11.0))
+MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(11.0), uikitformac(13.0), tvos(11.0))
 @interface MPSNNFilterNode : NSObject
 
 /* This is a virtual base class. Make MPSNNFilterNode subclass objects instead. */
@@ -396,12 +429,18 @@
 
 
 /*! @abstract       Build training graph from inference graph
- *  @discussion     This method will iteratively build the training potion of a graph based
+ *  @discussion     This method will iteratively build the training portion of a graph based
  *                  on an inference graph. Self should be the last node in the
  *                  inference graph. It is typically a loss layer, but can be anything.
  *                  Typically, the "inference graph" used here is the desired inference
  *                  graph with a dropout node and a loss layer node appended.
  *
+ *                  The nodes that are created will have default properties. In certain cases,
+ *                  these may not be appropriate (e.g. if you want to do CPU based updates
+ *                  of convolution weights instead of default GPU updates.) In such cases, your
+ *                  application should use the nodeHandler to configure the new nodes as they are
+ *                  created.
+ *
  *                  BUG: This method can not follow links to regions of the graph that are
  *                  connected to the rest of the graph solely via MPSNNStateNodes. A gradient
  *                  image input is required to construct a MPSNNGradientFilterNode from a
@@ -426,7 +465,7 @@
  */
 -(NSArray <MPSNNFilterNode*> * __nullable) trainingGraphWithSourceGradient: (MPSNNImageNode* __nullable ) gradientImage
                                                                nodeHandler: (__nullable MPSGradientNodeBlock) nodeHandler
-        MPS_AVAILABLE_STARTING( macos(10.14), ios(12.0), tvos(12.0));
+        MPS_AVAILABLE_STARTING( macos(10.14), ios(12.0), uikitformac(13.0), tvos(12.0));
 
 @end
 
@@ -444,7 +483,7 @@
  *              -[MPSNNFilterNode gradientFilterWithSource:] is a simple way to construct
  *              these.
  */
-MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), tvos(11.3))
+MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3))
 @interface MPSNNGradientFilterNode : MPSNNFilterNode
 
 -(MPSNNGradientFilterNode*__nonnull) gradientFilterWithSources: (NSArray<MPSNNImageNode*> * __nonnull) sourceGradient NS_UNAVAILABLE;
@@ -462,13 +501,17 @@
 @protocol MPSCNNConvolutionDataSource;
 
 /*! @abstract   A MPSNNFilterNode representing a MPSCNNConvolution kernel   */
-MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(11.0), tvos(11.0))
-@interface MPSCNNConvolutionNode : MPSNNFilterNode
+MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(11.0), uikitformac(13.0), tvos(11.0))
+@interface MPSCNNConvolutionNode : MPSNNFilterNode <MPSNNTrainableNode>
+
+/*! @abstract   The training style of the forward node will be propagated to gradient nodes made from it */
+@property (readwrite, nonatomic)    MPSNNTrainingStyle trainingStyle
+    MPS_AVAILABLE_STARTING( macos(10.15), ios(13.0), uikitformac(13.0), tvos(13.0));
 
 /*! @abstract   Set the floating-point precision used by the convolution accumulator
  *  @discussion Default:  MPSNNConvolutionAccumulatorPrecisionOptionFloat */
 @property (readwrite, nonatomic) MPSNNConvolutionAccumulatorPrecisionOption accumulatorPrecision
-    MPS_AVAILABLE_STARTING( macos(10.14), ios(12.0), tvos(12.0));
+    MPS_AVAILABLE_STARTING( macos(10.14), ios(12.0), uikitformac(13.0), tvos(12.0));
 
 /*! @abstract   Init an autoreleased not representing a MPSCNNConvolution kernel
  *  @param      sourceNode              The MPSNNImageNode representing the source MPSImage for the filter
@@ -497,11 +540,11 @@
  *               from the convolution transpose matches the size of the image passed in
  *               to this node. */
 @property (nonatomic, readonly, nullable) MPSCNNConvolutionGradientStateNode * convolutionGradientState
-    MPS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), tvos(11.3));
+    MPS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3));
 
 @end
 
-MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(11.0), tvos(11.0))
+MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(11.0), uikitformac(13.0), tvos(11.0))
 /*! @abstract   A MPSNNFilterNode representing a MPSCNNFullyConnected kernel   */
 @interface MPSCNNFullyConnectedNode : MPSCNNConvolutionNode
 /*! @abstract   Init an autoreleased not representing a MPSCNNFullyConnected kernel
@@ -525,7 +568,7 @@
 
 @end
 
-MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(11.0), tvos(11.0))
+MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(11.0), uikitformac(13.0), tvos(11.0))
 /*! @abstract   A MPSNNFilterNode representing a MPSCNNBinaryConvolution kernel   */
 @interface MPSCNNBinaryConvolutionNode : MPSCNNConvolutionNode
 /*! @abstract   Init an autoreleased node representing a MPSCNNBinaryConvolution kernel
@@ -584,7 +627,7 @@
                        inputScaleTerms: (const float * __nullable) inputScaleTerms
                                   type: (MPSCNNBinaryConvolutionType) type
                                  flags: (MPSCNNBinaryConvolutionFlags) flags
-                MPS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), tvos(11.3));
+                MPS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3));
 
 /*! @abstract   Init a node representing a MPSCNNBinaryConvolution kernel
  *  @param      sourceNode              The MPSNNImageNode representing the source MPSImage for the filter
@@ -611,7 +654,7 @@
                        inputScaleTerms: (const float * __nullable) inputScaleTerms
                                   type: (MPSCNNBinaryConvolutionType) type
                                  flags: (MPSCNNBinaryConvolutionFlags) flags
-            MPS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), tvos(11.3));
+            MPS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3));
 
 
 /*! @abstract unavailable */
@@ -619,7 +662,7 @@
 
 @end
 
-MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(11.0), tvos(11.0))
+MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(11.0), uikitformac(13.0), tvos(11.0))
 /*! @abstract   A MPSNNFilterNode representing a MPSCNNBinaryFullyConnected kernel   */
 @interface MPSCNNBinaryFullyConnectedNode : MPSCNNBinaryConvolutionNode
 /*! @abstract   Init an autoreleased node representing a MPSCNNBinaryFullyConnected kernel
@@ -677,7 +720,7 @@
                        inputScaleTerms: (const float * __nullable) inputScaleTerms
                                   type: (MPSCNNBinaryConvolutionType) type
                                  flags: (MPSCNNBinaryConvolutionFlags) flags
-            MPS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), tvos(11.3));
+            MPS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3));
 
 /*! @abstract   Init a node representing a MPSCNNBinaryFullyConnected kernel
  *  @param      sourceNode              The MPSNNImageNode representing the source MPSImage for the filter
@@ -704,13 +747,13 @@
                        inputScaleTerms: (const float * __nullable) inputScaleTerms
                                   type: (MPSCNNBinaryConvolutionType) type
                                  flags: (MPSCNNBinaryConvolutionFlags) flags
-            MPS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), tvos(11.3));
+            MPS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3));
 
 
 
 @end
 
-MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(11.0), tvos(11.0))
+MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(11.0), uikitformac(13.0), tvos(11.0))
 /*! @abstract   A MPSNNFilterNode representing a MPSCNNConvolutionTranspose kernel   */
 @interface MPSCNNConvolutionTransposeNode : MPSCNNConvolutionNode
 /*! @abstract   Init an autoreleased not representing a MPSCNNConvolutionTransposeNode kernel
@@ -727,7 +770,7 @@
 +(nonnull instancetype) nodeWithSource: (MPSNNImageNode * __nonnull) sourceNode
               convolutionGradientState: (MPSCNNConvolutionGradientStateNode * __nullable) convolutionGradientState
                                weights: (nonnull id <MPSCNNConvolutionDataSource>) weights
-        MPS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), tvos(11.3));
+        MPS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3));
 
 /*! @abstract   Init a node representing a MPSCNNConvolutionTransposeNode kernel
  *  @param      sourceNode              The MPSNNImageNode representing the source MPSImage for the filter
@@ -744,13 +787,13 @@
 -(nonnull instancetype) initWithSource: (MPSNNImageNode * __nonnull) sourceNode
               convolutionGradientState: (MPSCNNConvolutionGradientStateNode * __nullable) convolutionGradientState
                                weights: (nonnull id <MPSCNNConvolutionDataSource>) weights
-        MPS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), tvos(11.3));
+        MPS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3));
 
 /*! @abstract unavailable */
 @property (nonatomic, readonly, nullable) MPSCNNConvolutionGradientStateNode * convolutionGradientState NS_UNAVAILABLE;
 @end
 
-MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), tvos(11.3))
+MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3))
 @interface MPSCNNConvolutionGradientNode : MPSNNGradientFilterNode <MPSNNTrainableNode>
 /*! @abstract   A node to represent the gradient calculation for convolution training.
  *  @param sourceGradient   The input gradient from the 'downstream' gradient filter. Often
@@ -783,6 +826,73 @@
                                        weights: (nullable id <MPSCNNConvolutionDataSource>) weights;
 @end
 
+MPS_CLASS_AVAILABLE_STARTING(macos(10.15), ios(13.0), uikitformac(13.0), tvos(13.0))
+@interface MPSCNNFullyConnectedGradientNode : MPSCNNConvolutionGradientNode
+/*! @abstract   A node to represent the gradient calculation for fully connected training.
+ *  @param sourceGradient   The input gradient from the 'downstream' gradient filter. Often
+ *                          that is a neuron gradient filter node.
+ *  @param sourceImage      The input image from the forward fully connected node
+ *  @param gradientState    The gradient state from the forward fully connected
+ *  @param weights          The data source from the forward fully connected. It may not contain
+ *                          an integrated neuron. Similary, any normalization should be
+ *                          broken out into a separate node. Pass nil to use the weights
+ *                          from the forward fully connected pass.
+ *  @return  A MPSCNNFullyConnectedGradientNode    */
++(nonnull instancetype) nodeWithSourceGradient: (MPSNNImageNode*__nonnull) sourceGradient
+                                   sourceImage: (MPSNNImageNode*__nonnull) sourceImage
+                      convolutionGradientState: (MPSCNNConvolutionGradientStateNode*__nonnull) gradientState
+                                       weights: (nullable id <MPSCNNConvolutionDataSource>) weights;
+
+/*! @abstract   A node to represent the gradient calculation for fully connectd training.
+ *  @param sourceGradient   The input gradient from the 'downstream' gradient filter. Often
+ *                          that is a neuron gradient filter node.
+ *  @param sourceImage      The input image from the forward fully connected node
+ *  @param gradientState    The gradient state from the forward fully connected
+ *  @param weights          The data source from the forward fully connected. It may not contain
+ *                          an integrated neuron. Similary, any normalization should be
+ *                          broken out into a separate node. Pass nil to use the weights
+ *                          from the forward convolution pass.
+ *  @return  A MPSCNNFullyConnectedGradientNode    */
+-(nonnull instancetype) initWithSourceGradient: (MPSNNImageNode*__nonnull) sourceGradient
+                                   sourceImage: (MPSNNImageNode*__nonnull) sourceImage
+                      convolutionGradientState: (MPSCNNConvolutionGradientStateNode*__nonnull) gradientState
+                                       weights: (nullable id <MPSCNNConvolutionDataSource>) weights;
+@end
+
+MPS_CLASS_AVAILABLE_STARTING( macos(10.15), ios(13.0), uikitformac(13.0), tvos(13.0))
+@interface MPSCNNConvolutionTransposeGradientNode : MPSCNNConvolutionGradientNode
+/*! @abstract   A node to represent the gradient calculation for convolution transpose training.
+ *  @param sourceGradient   The input gradient from the 'downstream' gradient filter. Often
+ *                          that is a neuron gradient filter node.
+ *  @param sourceImage      The input image from the forward convolution transpose node
+ *  @param gradientState    The gradient state from the forward convolution transpose
+ *  @param weights          The data source from the forward convolution transpose. It may not contain
+ *                          an integrated neuron. Similary, any normalization should be
+ *                          broken out into a separate node. Pass nil to use the weights
+ *                          from the forward convolution transpose pass.
+ *  @return  A MPSCNNConvolutionTransposeGradientNode    */
++(nonnull instancetype) nodeWithSourceGradient: (MPSNNImageNode*__nonnull) sourceGradient
+                                   sourceImage: (MPSNNImageNode*__nonnull) sourceImage
+             convolutionTransposeGradientState: (MPSCNNConvolutionTransposeGradientStateNode*__nonnull) gradientState
+                                       weights: (nullable id <MPSCNNConvolutionDataSource>) weights;
+
+/*! @abstract   A node to represent the gradient calculation for convolution transpose training.
+ *  @param sourceGradient   The input gradient from the 'downstream' gradient filter. Often
+ *                          that is a neuron gradient filter node.
+ *  @param sourceImage      The input image from the forward convolution transpose node
+ *  @param gradientState    The gradient state from the forward convolution transpose
+ *  @param weights          The data source from the forward convolution transpose. It may not contain
+ *                          an integrated neuron. Similary, any normalization should be
+ *                          broken out into a separate node. Pass nil to use the weights
+ *                          from the forward convolution transpose pass.
+ *  @return  A MPSCNNConvolutionTransposeGradientNode    */
+-(nonnull instancetype) initWithSourceGradient: (MPSNNImageNode*__nonnull) sourceGradient
+                                   sourceImage: (MPSNNImageNode*__nonnull) sourceImage
+             convolutionTransposeGradientState: (MPSCNNConvolutionTransposeGradientStateNode*__nonnull) gradientState
+                                       weights: (nullable id <MPSCNNConvolutionDataSource>) weights;
+@end
+
+
 #pragma mark -
 #pragma mark Neuron Nodes
 
@@ -804,13 +914,13 @@
  *              node reads from the convolution result. The graph -debugDescription
  *              should reveal what happened.
  */
-MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(11.0), tvos(11.0))
+MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(11.0), uikitformac(13.0), tvos(11.0))
 @interface MPSCNNNeuronNode : MPSNNFilterNode
 
 /*! @abstract Create a neuron node of the appropriate type with a MPSNNNeuronDescriptor */
 +(nonnull instancetype) nodeWithSource: (MPSNNImageNode* __nonnull) sourceNode
                             descriptor: (MPSNNNeuronDescriptor * __nonnull) descriptor
-    MPS_AVAILABLE_STARTING(macos(10.14), ios(12.0), tvos(12.0));
+    MPS_AVAILABLE_STARTING(macos(10.14), ios(12.0), uikitformac(13.0), tvos(12.0));
 
 /*! @abstract filter parameter a */
 @property (nonatomic, readonly)  float a;
@@ -826,7 +936,7 @@
 @end
 
 
-MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(11.0), tvos(11.0))
+MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(11.0), uikitformac(13.0), tvos(11.0))
 /*! @abstract   A node representing a MPSCNNNeuronAbsolute kernel
  *  @discussion For each pixel, applies the following function:
  *  @code
@@ -840,7 +950,7 @@
 -(nonnull instancetype) initWithSource: (MPSNNImageNode * __nonnull) sourceNode;
 @end
 
-MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(11.0), tvos(11.0))
+MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(11.0), uikitformac(13.0), tvos(11.0))
 /*! @abstract   A node representing a MPSCNNNeuronELU kernel
  *  @discussion For each pixel, applies the following function:
  *  @code
@@ -862,7 +972,7 @@
 
 @end
 
-MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(11.0), tvos(11.0))
+MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(11.0), uikitformac(13.0), tvos(11.0))
 /*! @abstract   A node representing a MPSCNNNeuronReLUN kernel
  *  @discussion For each pixel, applies the following function:
  *  @code
@@ -886,7 +996,7 @@
 @end
 
 
-MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(11.0), tvos(11.0))
+MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(11.0), uikitformac(13.0), tvos(11.0))
 /*! @abstract   A node representing a MPSCNNNeuronLinear kernel
  *  @discussion For each pixel, applies the following function:
  *  @code
@@ -917,7 +1027,7 @@
 
 @end
 
-MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(11.0), tvos(11.0))
+MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(11.0), uikitformac(13.0), tvos(11.0))
 /*! @abstract   A node representing a MPSCNNNeuronReLU kernel
  *  @discussion For each pixel, applies the following function:
  *  @code
@@ -940,7 +1050,7 @@
 
 @end
 
-MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(11.0), tvos(11.0))
+MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(11.0), uikitformac(13.0), tvos(11.0))
 /*! @abstract   A node representing a MPSCNNNeuronSigmoid kernel
  *  @discussion For each pixel, applies the following function:
  *  @code
@@ -954,7 +1064,7 @@
 -(nonnull instancetype) initWithSource: (MPSNNImageNode * __nonnull) sourceNode;
 @end
 
-MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(11.0), tvos(11.0))
+MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(11.0), uikitformac(13.0), tvos(11.0))
 /*! @abstract   A node representing a MPSCNNNeuronHardSigmoid kernel
  *  @discussion For each pixel, applies the following function:
  *  @code
@@ -984,7 +1094,7 @@
 
 @end
 
-MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(11.0), tvos(11.0))
+MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(11.0), uikitformac(13.0), tvos(11.0))
 /*! @abstract   A node representing a MPSCNNNeuronSoftPlus kernel
  *  @discussion For each pixel, applies the following function:
  *  @code
@@ -1014,7 +1124,7 @@
 
 @end
 
-MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(11.0), tvos(11.0))
+MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(11.0), uikitformac(13.0), tvos(11.0))
 /*! @abstract   A node representing a MPSCNNNeuronSoftSign kernel
  *  @discussion For each pixel, applies the following function:
  *  @code
@@ -1031,7 +1141,7 @@
 
 
 
-MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(11.0), tvos(11.0))
+MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(11.0), uikitformac(13.0), tvos(11.0))
 /*! @abstract   A node representing a MPSCNNNeuronTanH kernel
  *  @discussion For each pixel, applies the following function:
  *  @code
@@ -1065,7 +1175,7 @@
 
 @end
 
-MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(11.0), tvos(11.0))
+MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(11.0), uikitformac(13.0), tvos(11.0))
 /*! @abstract   A ReLU node with parameter a provided independently for each feature channel
  *  @discussion For each pixel, applies the following function:
  *  @code
@@ -1097,7 +1207,7 @@
 
 @end
 
-MPS_CLASS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), tvos(11.3))
+MPS_CLASS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3))
 /*! @abstract   A node representing a MPSCNNNeuronPower kernel
  *  @discussion For each pixel, applies the following function:
  *  @code
@@ -1134,7 +1244,7 @@
 
 @end
 
-MPS_CLASS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), tvos(11.3))
+MPS_CLASS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3))
 /*! @abstract   A node representing a MPSCNNNeuronExponential kernel
  *  @discussion For each pixel, applies the following function:
  *  @code
@@ -1171,7 +1281,7 @@
 
 @end
 
-MPS_CLASS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), tvos(11.3))
+MPS_CLASS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3))
 /*! @abstract   A node representing a MPSCNNNeuronLogarithm kernel
  *  @discussion For each pixel, applies the following function:
  *  @code
@@ -1208,13 +1318,32 @@
 
 @end
 
+MPS_CLASS_AVAILABLE_STARTING( macos(10.15), ios(13.0), uikitformac(13.0), tvos(13.0))
+/*! @abstract   A node representing a MPSCNNNeuronGeLU kernel
+ *  @discussion For each pixel, applies the following function:
+ */
+@interface MPSCNNNeuronGeLUNode : MPSCNNNeuronNode
+
+/*! @abstract   Init a node representing a MPSCNNNeuronGeLU kernel
+ *  @discussion For each pixel, applies the following function:
+ *  @param      sourceNode              The MPSNNImageNode representing the source MPSImage for the filter
+ *  @return     A new MPSNNFilter node for a MPSCNNNeuronLogarithm kernel.
+ */
+-(nonnull instancetype) initWithSource: (MPSNNImageNode * __nonnull) sourceNode;
+
+
+/*! @abstract Create an autoreleased node */
++(nonnull instancetype) nodeWithSource: (MPSNNImageNode * __nonnull) sourceNode;
+
+@end
+
 #pragma mark -
 #pragma mark Neuron Gradient Nodes
 
 /*! @abstract A node representing a MPSCNNNeuronGradient
  *  @discussion We use one generic neuron gradient node
  *              instead of having dozens of subclasses. */
-MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), tvos(11.3))
+MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3))
 @interface MPSCNNNeuronGradientNode : MPSNNGradientFilterNode
 
 /*! @abstract create a new neuron gradient node
@@ -1244,7 +1373,7 @@
 #pragma mark -
 #pragma mark Reduction Nodes
 
-MPS_CLASS_AVAILABLE_STARTING( macos(10.14.1), ios(12.1), tvos(12.1))
+MPS_CLASS_AVAILABLE_STARTING( macos(10.14.1), ios(12.1), uikitformac(13.0), tvos(12.1))
 /*! @abstract  A node for a unary MPSNNReduce node.
  *  @discussion This is an abstract base class that does not correspond with any
  *              particular MPSCNNKernel. Please make one of the MPSNNReduction
@@ -1268,63 +1397,63 @@
 -(nonnull instancetype) initWithSource: (MPSNNImageNode * __nonnull) sourceNode;
 @end    // MPSNNUnaryReductionNode
 
-MPS_CLASS_AVAILABLE_STARTING( macos(10.14.1), ios(12.1), tvos(12.1))
+MPS_CLASS_AVAILABLE_STARTING( macos(10.14.1), ios(12.1), uikitformac(13.0), tvos(12.1))
 @interface MPSNNReductionRowMinNode : MPSNNUnaryReductionNode
 @end    // MPSNNReductionRowMinNode
 
-MPS_CLASS_AVAILABLE_STARTING( macos(10.14.1), ios(12.1), tvos(12.1))
+MPS_CLASS_AVAILABLE_STARTING( macos(10.14.1), ios(12.1), uikitformac(13.0), tvos(12.1))
 @interface MPSNNReductionColumnMinNode : MPSNNUnaryReductionNode
 @end    // MPSNNReductionColumnMinNode
 
-MPS_CLASS_AVAILABLE_STARTING( macos(10.14.1), ios(12.1), tvos(12.1))
+MPS_CLASS_AVAILABLE_STARTING( macos(10.14.1), ios(12.1), uikitformac(13.0), tvos(12.1))
 @interface MPSNNReductionFeatureChannelsMinNode : MPSNNUnaryReductionNode
 @end    // MPSNNReductionFeatureChannelsMinNode
 
-MPS_CLASS_AVAILABLE_STARTING( macos(10.14.1), ios(12.1), tvos(12.1))
+MPS_CLASS_AVAILABLE_STARTING( macos(10.14.1), ios(12.1), uikitformac(13.0), tvos(12.1))
 @interface MPSNNReductionFeatureChannelsArgumentMinNode : MPSNNUnaryReductionNode
 @end    // MPSNNReductionFeatureChannelsArgumentMinNode
 
-MPS_CLASS_AVAILABLE_STARTING( macos(10.14.1), ios(12.1), tvos(12.1))
+MPS_CLASS_AVAILABLE_STARTING( macos(10.14.1), ios(12.1), uikitformac(13.0), tvos(12.1))
 @interface MPSNNReductionRowMaxNode : MPSNNUnaryReductionNode
 @end    // MPSNNReductionRowMaxNode
 
-MPS_CLASS_AVAILABLE_STARTING( macos(10.14.1), ios(12.1), tvos(12.1))
+MPS_CLASS_AVAILABLE_STARTING( macos(10.14.1), ios(12.1), uikitformac(13.0), tvos(12.1))
 @interface MPSNNReductionColumnMaxNode : MPSNNUnaryReductionNode
 @end    // MPSNNReductionColumnMaxNode
 
-MPS_CLASS_AVAILABLE_STARTING( macos(10.14.1), ios(12.1), tvos(12.1))
+MPS_CLASS_AVAILABLE_STARTING( macos(10.14.1), ios(12.1), uikitformac(13.0), tvos(12.1))
 @interface MPSNNReductionFeatureChannelsMaxNode : MPSNNUnaryReductionNode
 @end    // MPSNNReductionFeatureChannelsMaxNode
 
-MPS_CLASS_AVAILABLE_STARTING( macos(10.14.1), ios(12.1), tvos(12.1))
+MPS_CLASS_AVAILABLE_STARTING( macos(10.14.1), ios(12.1), uikitformac(13.0), tvos(12.1))
 @interface MPSNNReductionFeatureChannelsArgumentMaxNode : MPSNNUnaryReductionNode
 @end    // MPSNNReductionFeatureChannelsArgumentMaxNode
 
-MPS_CLASS_AVAILABLE_STARTING( macos(10.14.1), ios(12.1), tvos(12.1))
+MPS_CLASS_AVAILABLE_STARTING( macos(10.14.1), ios(12.1), uikitformac(13.0), tvos(12.1))
 @interface MPSNNReductionRowMeanNode : MPSNNUnaryReductionNode
 @end    // MPSNNReductionRowMeanNode
 
-MPS_CLASS_AVAILABLE_STARTING( macos(10.14.1), ios(12.1), tvos(12.1))
+MPS_CLASS_AVAILABLE_STARTING( macos(10.14.1), ios(12.1), uikitformac(13.0), tvos(12.1))
 @interface MPSNNReductionColumnMeanNode : MPSNNUnaryReductionNode
 @end    // MPSNNReductionColumnMeanNode
 
-MPS_CLASS_AVAILABLE_STARTING( macos(10.14.1), ios(12.1), tvos(12.1))
+MPS_CLASS_AVAILABLE_STARTING( macos(10.14.1), ios(12.1), uikitformac(13.0), tvos(12.1))
 @interface MPSNNReductionFeatureChannelsMeanNode : MPSNNUnaryReductionNode
 @end    // MPSNNReductionFeatureChannelsMeanNode
 
-MPS_CLASS_AVAILABLE_STARTING( macos(10.14.1), ios(12.1), tvos(12.1))
+MPS_CLASS_AVAILABLE_STARTING( macos(10.14.1), ios(12.1), uikitformac(13.0), tvos(12.1))
 @interface MPSNNReductionSpatialMeanNode : MPSNNUnaryReductionNode
 @end    // MPSNNReductionSpatialMeanNode
 
-MPS_CLASS_AVAILABLE_STARTING( macos(10.14.1), ios(12.1), tvos(12.1))
+MPS_CLASS_AVAILABLE_STARTING( macos(10.14.1), ios(12.1), uikitformac(13.0), tvos(12.1))
 @interface MPSNNReductionRowSumNode : MPSNNUnaryReductionNode
 @end    // MPSNNReductionRowSumNode
 
-MPS_CLASS_AVAILABLE_STARTING( macos(10.14.1), ios(12.1), tvos(12.1))
+MPS_CLASS_AVAILABLE_STARTING( macos(10.14.1), ios(12.1), uikitformac(13.0), tvos(12.1))
 @interface MPSNNReductionColumnSumNode : MPSNNUnaryReductionNode
 @end    // MPSNNReductionColumnSumNode
 
-MPS_CLASS_AVAILABLE_STARTING( macos(10.14.1), ios(12.1), tvos(12.1))
+MPS_CLASS_AVAILABLE_STARTING( macos(10.14.1), ios(12.1), uikitformac(13.0), tvos(12.1))
 @interface MPSNNReductionFeatureChannelsSumNode : MPSNNUnaryReductionNode
 
 /*! @abstract   A scale factor to apply to each feature channel sum.
@@ -1335,16 +1464,16 @@
 #pragma mark -
 #pragma mark Pooling Nodes
 
-MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(11.0), tvos(11.0))
+MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(11.0), uikitformac(13.0), tvos(11.0))
 /*! @abstract  A node for a MPSCNNPooling kernel
  *  @discussion This is an abstract base class that does not correspond with any
  *              particular MPSCNNKernel. Please make one of the MPSCNNPooling
  *              subclasses instead. */
 @interface MPSCNNPoolingNode : MPSNNFilterNode
-@property (readonly, nonatomic)  NSUInteger kernelWidth      MPS_AVAILABLE_STARTING( macos(10.14), ios(12.0), tvos(12.0));
-@property (readonly, nonatomic)  NSUInteger kernelHeight     MPS_AVAILABLE_STARTING( macos(10.14), ios(12.0), tvos(12.0));
-@property (readonly, nonatomic)  NSUInteger strideInPixelsX  MPS_AVAILABLE_STARTING( macos(10.14), ios(12.0), tvos(12.0));
-@property (readonly, nonatomic)  NSUInteger strideInPixelsY  MPS_AVAILABLE_STARTING( macos(10.14), ios(12.0), tvos(12.0));
+@property (readonly, nonatomic)  NSUInteger kernelWidth      MPS_AVAILABLE_STARTING( macos(10.14), ios(12.0), uikitformac(13.0), tvos(12.0));
+@property (readonly, nonatomic)  NSUInteger kernelHeight     MPS_AVAILABLE_STARTING( macos(10.14), ios(12.0), uikitformac(13.0), tvos(12.0));
+@property (readonly, nonatomic)  NSUInteger strideInPixelsX  MPS_AVAILABLE_STARTING( macos(10.14), ios(12.0), uikitformac(13.0), tvos(12.0));
+@property (readonly, nonatomic)  NSUInteger strideInPixelsY  MPS_AVAILABLE_STARTING( macos(10.14), ios(12.0), uikitformac(13.0), tvos(12.0));
 
 /*! @abstract Convenience initializer for MPSCNNPooling nodes with square non-overlapping kernels
  *  @param      sourceNode      The MPSNNImageNode representing the source MPSImage for the filter
@@ -1399,25 +1528,25 @@
 
 @end
 
-MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(11.0), tvos(11.0))
+MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(11.0), uikitformac(13.0), tvos(11.0))
 /*! @abstract  A node representing a MPSCNNPoolingAverage kernel
  *  @discussion The default edge mode is MPSImageEdgeModeClamp  */
 @interface MPSCNNPoolingAverageNode : MPSCNNPoolingNode
 @end
 
-MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(11.0), tvos(11.0))
+MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(11.0), uikitformac(13.0), tvos(11.0))
 /*! @abstract  A node representing a MPSCNNPoolingL2Norm kernel
  *  @discussion The default edge mode is MPSImageEdgeModeClamp  */
 @interface MPSCNNPoolingL2NormNode : MPSCNNPoolingNode
 @end
 
-MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(11.0), tvos(11.0))
+MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(11.0), uikitformac(13.0), tvos(11.0))
 /*! @abstract  A node representing a MPSCNNPoolingMax kernel
  *  @discussion The default edge mode is MPSImageEdgeModeClamp  */
 @interface MPSCNNPoolingMaxNode : MPSCNNPoolingNode
 @end
 
-MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(11.0), tvos(11.0))
+MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(11.0), uikitformac(13.0), tvos(11.0))
 /*! @abstract  A node for a MPSCNNDilatedPooling kernel
  *  @discussion This class corresponds to the MPSCNNDilatedPooling class. */
 @interface MPSCNNDilatedPoolingMaxNode : MPSNNFilterNode
@@ -1486,7 +1615,7 @@
 
 @end
 
-MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), tvos(11.3))
+MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3))
 @interface MPSCNNPoolingGradientNode : MPSNNGradientFilterNode
 /*! @abstract make a pooling gradient node
  *  @discussion  It would be much easier to use [inferencePoolingNode gradientNodeForSourceGradient:] instead.
@@ -1533,19 +1662,19 @@
 
 @end
 
-MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), tvos(11.3))
+MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3))
 @interface MPSCNNPoolingMaxGradientNode : MPSCNNPoolingGradientNode
 @end
 
-MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), tvos(11.3))
+MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3))
 @interface MPSCNNPoolingAverageGradientNode : MPSCNNPoolingGradientNode
 @end
 
-MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), tvos(11.3))
+MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3))
 @interface MPSCNNPoolingL2NormGradientNode : MPSCNNPoolingGradientNode
 @end
 
-MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), tvos(11.3))
+MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3))
 @interface MPSCNNDilatedPoolingMaxGradientNode : MPSCNNPoolingGradientNode
 /*! @abstract make a pooling gradient node
  *  @discussion  It would be much easier to use [inferencePoolingNode gradientNodeForSourceGradient:] instead.
@@ -1595,7 +1724,7 @@
 #pragma mark - 
 #pragma mark Normalization Nodes
 
-MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(11.0), tvos(11.0))
+MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(11.0), uikitformac(13.0), tvos(11.0))
 /*! @abstract virtual base class for CNN normalization nodes */
 @interface MPSCNNNormalizationNode : MPSNNFilterNode
 
@@ -1633,7 +1762,7 @@
  *             kernelHeight = kernelWidth = kernelSize
  *      @endcode
  */
-MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(11.0), tvos(11.0))
+MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(11.0), uikitformac(13.0), tvos(11.0))
 @interface MPSCNNSpatialNormalizationNode : MPSCNNNormalizationNode
 
 @property (readwrite, nonatomic) NSUInteger  kernelWidth;
@@ -1648,7 +1777,7 @@
 
 @end
 
-MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), tvos(11.3))
+MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3))
 @interface MPSCNNSpatialNormalizationGradientNode : MPSNNGradientFilterNode
 
 @property (readwrite, nonatomic) NSUInteger  kernelWidth;
@@ -1700,7 +1829,7 @@
  *             kernelHeight = kernelWidth = kernelSize
  *      @endcode
  */
-MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(11.0), tvos(11.0))
+MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(11.0), uikitformac(13.0), tvos(11.0))
 @interface MPSCNNLocalContrastNormalizationNode : MPSCNNNormalizationNode
 
 @property (readwrite, nonatomic) float       pm;
@@ -1718,7 +1847,7 @@
 
 @end
 
-MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), tvos(11.3))
+MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3))
 @interface MPSCNNLocalContrastNormalizationGradientNode : MPSNNGradientFilterNode
 +(nonnull instancetype) nodeWithSourceGradient: (MPSNNImageNode*__nonnull) sourceGradient
                                    sourceImage: (MPSNNImageNode*__nonnull) sourceImage
@@ -1790,7 +1919,7 @@
  *             kernelHeight = kernelWidth = kernelSize
  *      @endcode
  */
-MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(11.0), tvos(11.0))
+MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(11.0), uikitformac(13.0), tvos(11.0))
 @interface MPSCNNCrossChannelNormalizationNode : MPSCNNNormalizationNode
 
 @property (readwrite, nonatomic) NSUInteger  kernelSizeInFeatureChannels;
@@ -1803,7 +1932,7 @@
 -(nonnull instancetype) initWithSource: (MPSNNImageNode * __nonnull) sourceNode NS_DESIGNATED_INITIALIZER;
 @end
 
-MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), tvos(11.3))
+MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3))
 @interface MPSCNNCrossChannelNormalizationGradientNode : MPSNNGradientFilterNode
 +(nonnull instancetype) nodeWithSourceGradient: (MPSNNImageNode*__nonnull) sourceGradient
                                    sourceImage: (MPSNNImageNode*__nonnull) sourceImage
@@ -1821,8 +1950,12 @@
 
 @protocol MPSCNNInstanceNormalizationDataSource;
 
-MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), tvos(11.3))
-@interface MPSCNNInstanceNormalizationNode : MPSNNFilterNode
+MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3))
+@interface MPSCNNInstanceNormalizationNode : MPSNNFilterNode  <MPSNNTrainableNode>
+
+/*! @abstract   The training style of the forward node will be propagated to gradient nodes made from it */
+@property (readwrite, nonatomic)    MPSNNTrainingStyle trainingStyle
+            MPS_AVAILABLE_STARTING( macos(10.15), ios(13.0), uikitformac(13.0), tvos(13.0));
 
 +(nonnull instancetype) nodeWithSource: (MPSNNImageNode * __nonnull) source
                             dataSource: (nonnull id <MPSCNNInstanceNormalizationDataSource>) dataSource;
@@ -1831,7 +1964,7 @@
                             dataSource: (nonnull id <MPSCNNInstanceNormalizationDataSource>) dataSource;
 @end
 
-MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), tvos(11.3))
+MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3))
 @interface MPSCNNInstanceNormalizationGradientNode : MPSNNGradientFilterNode <MPSNNTrainableNode>
 
 +(nonnull instancetype) nodeWithSourceGradient: (MPSNNImageNode*__nonnull) sourceGradient
@@ -1843,6 +1976,34 @@
                                  gradientState: (MPSNNGradientStateNode*__nonnull) gradientState;
 @end
 
+@protocol MPSCNNGroupNormalizationDataSource;
+
+MPS_CLASS_AVAILABLE_STARTING(macos(10.15.0), ios(13.0), uikitformac(13.0), tvos(13.0))
+@interface MPSCNNGroupNormalizationNode : MPSNNFilterNode  <MPSNNTrainableNode>
+
+/*! @abstract   The training style of the forward node will be propagated to gradient nodes made from it */
+@property (readwrite, nonatomic)    MPSNNTrainingStyle trainingStyle
+        MPS_AVAILABLE_STARTING( macos(10.15), ios(13.0), uikitformac(13.0), tvos(13.0));
+
++(nonnull instancetype) nodeWithSource: (MPSNNImageNode * __nonnull) source
+                            dataSource: (nonnull id <MPSCNNGroupNormalizationDataSource>) dataSource;
+
+-(nonnull instancetype) initWithSource: (MPSNNImageNode * __nonnull) source
+                            dataSource: (nonnull id <MPSCNNGroupNormalizationDataSource>) dataSource;
+@end
+
+MPS_CLASS_AVAILABLE_STARTING(macos(10.15.0), ios(13.0), uikitformac(13.0), tvos(13.0))
+@interface MPSCNNGroupNormalizationGradientNode : MPSNNGradientFilterNode <MPSNNTrainableNode>
+
++(nonnull instancetype) nodeWithSourceGradient: (MPSNNImageNode*__nonnull) sourceGradient
+                                   sourceImage: (MPSNNImageNode*__nonnull) sourceImage
+                                 gradientState: (MPSNNGradientStateNode*__nonnull) gradientState;
+
+-(nonnull instancetype) initWithSourceGradient: (MPSNNImageNode*__nonnull) sourceGradient
+                                   sourceImage: (MPSNNImageNode*__nonnull) sourceImage
+                                 gradientState: (MPSNNGradientStateNode*__nonnull) gradientState;
+@end
+
 @protocol MPSCNNBatchNormalizationDataSource;
 
 /*! @class MPSCNNBatchNormalizationNode
@@ -1868,13 +2029,17 @@
  *              allow you to construct an identical sequence of nodes for inference
  *              and training and expect the right thing to happen.
  */
-MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), tvos(11.3))
-@interface MPSCNNBatchNormalizationNode : MPSNNFilterNode
+MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3))
+@interface MPSCNNBatchNormalizationNode : MPSNNFilterNode  <MPSNNTrainableNode>
 
 /*! @abstract Options controlling how batch normalization is calculated
  *  @discussion     Default: MPSCNNBatchNormalizationFlagsDefault */
 @property (readwrite, nonatomic)  MPSCNNBatchNormalizationFlags   flags;
 
+/*! @abstract   The training style of the forward node will be propagated to gradient nodes made from it */
+@property (readwrite, nonatomic)    MPSNNTrainingStyle trainingStyle
+        MPS_AVAILABLE_STARTING( macos(10.15), ios(13.0), uikitformac(13.0), tvos(13.0));
+
 +(nonnull instancetype) nodeWithSource: (MPSNNImageNode * __nonnull) source
                             dataSource: (nonnull id <MPSCNNBatchNormalizationDataSource>) dataSource;
 
@@ -1890,7 +2055,7 @@
  *              node. They will be called in sequence: statistics gradient until the
  *              batch is complete, then batch normalization gradient on the result.
  */
-MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), tvos(11.3))
+MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3))
 @interface MPSCNNBatchNormalizationGradientNode : MPSNNGradientFilterNode <MPSNNTrainableNode>
 +(nonnull instancetype) nodeWithSourceGradient: (MPSNNImageNode*__nonnull) sourceGradient
                                    sourceImage: (MPSNNImageNode*__nonnull) sourceImage
@@ -1911,7 +2076,7 @@
 /*! @abstract Abstract Node representing a image resampling operation
  *  @discussion  Please make a MPSNNBilinearScale or MPSNNLanczosScale object instead
  */
- MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(11.0), tvos(11.0))
+ MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(11.0), uikitformac(13.0), tvos(11.0))
 @interface MPSNNScaleNode : MPSNNFilterNode
 /*! @abstract create an autoreleased node to convert a MPSImage to the desired size
  *  @param  sourceNode    A valid MPSNNImageNode
@@ -1948,7 +2113,7 @@
  *                    two in any dimension causes loss of information if a
  *                    low pass filter is not run over the image first. Details
  *                    may be omitted.    */
-MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(11.0), tvos(11.0))
+MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(11.0), uikitformac(13.0), tvos(11.0))
 @interface MPSNNBilinearScaleNode : MPSNNScaleNode
 @end
 
@@ -1958,7 +2123,7 @@
  *                    could prove distracting to a neural network unused to seeing it.
  *                    You should use the resampling method that was used to train the
  *                    network. */
-MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(11.0), tvos(11.0))
+MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(11.0), uikitformac(13.0), tvos(11.0))
 @interface MPSNNLanczosScaleNode : MPSNNScaleNode
 @end
 
@@ -1966,7 +2131,7 @@
 #pragma mark -
 #pragma mark Arithmetic
 
-MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(11.0), tvos(11.0))
+MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(11.0), uikitformac(13.0), tvos(11.0))
 /*! @abstract virtual base class for basic arithmetic nodes */
 @interface MPSNNBinaryArithmeticNode : MPSNNFilterNode
 
@@ -1998,7 +2163,7 @@
  *  @discussion Create two new arithmetic gradient nodes - one that computes the gradient for the primary
  *  source image and one that computes the gradient for the secondary sourcefrom the inference pass.
  */
--(NSArray <MPSNNGradientFilterNode*> * __nonnull) gradientFiltersWithSources: (NSArray<MPSNNImageNode*> * __nonnull) gradientImages MPS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), tvos(11.3));
+-(NSArray <MPSNNGradientFilterNode*> * __nonnull) gradientFiltersWithSources: (NSArray<MPSNNImageNode*> * __nonnull) gradientImages MPS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3));
 
 @property (readwrite, nonatomic) float primaryScale;
 @property (readwrite, nonatomic) float secondaryScale;
@@ -2014,27 +2179,27 @@
 
 @end
 
-MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(11.0), tvos(11.0))
+MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(11.0), uikitformac(13.0), tvos(11.0))
 /*! @abstract returns elementwise sum of left + right */
 @interface MPSNNAdditionNode : MPSNNBinaryArithmeticNode
 @end
 
-MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(11.0), tvos(11.0))
+MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(11.0), uikitformac(13.0), tvos(11.0))
 /*! @abstract returns elementwise difference of left - right */
 @interface MPSNNSubtractionNode : MPSNNBinaryArithmeticNode
 @end
 
-MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(11.0), tvos(11.0))
+MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(11.0), uikitformac(13.0), tvos(11.0))
 /*! @abstract returns elementwise product of left * right */
 @interface MPSNNMultiplicationNode : MPSNNBinaryArithmeticNode
 @end
 
-MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(11.0), tvos(11.0))
+MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(11.0), uikitformac(13.0), tvos(11.0))
 /*! @abstract returns elementwise quotient of left / right */
 @interface MPSNNDivisionNode : MPSNNBinaryArithmeticNode
 @end
 
-MPS_CLASS_AVAILABLE_STARTING( macos(10.14.1), ios(12.1), tvos(12.1))
+MPS_CLASS_AVAILABLE_STARTING( macos(10.14.1), ios(12.1), uikitformac(13.0), tvos(12.1))
 /*! @abstract returns elementwise comparison of left and right */
 @interface MPSNNComparisonNode : MPSNNBinaryArithmeticNode
 
@@ -2049,7 +2214,7 @@
 #pragma mark -
 #pragma mark Arithmetic Gradient
 
-MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), tvos(11.3))
+MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3))
 @interface MPSNNArithmeticGradientNode : MPSNNGradientFilterNode
 /*! @abstract create a new arithmetic gradient node
  *  @discussion See also -[MPSCNNNeuronNode gradientFilterNodesWithSources:]
@@ -2101,7 +2266,7 @@
 
 @end
 
-MPS_CLASS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), tvos(11.3))
+MPS_CLASS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3))
 /*! @abstract returns gradient for either primary or secondary source image from the inference pass.
  *  Use the isSecondarySourceFilter property to indicate whether this filter is computing the gradient
  *  for the primary or secondary source image from the inference pass.
@@ -2109,7 +2274,7 @@
 @interface MPSNNAdditionGradientNode : MPSNNArithmeticGradientNode
 @end
 
-MPS_CLASS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), tvos(11.3))
+MPS_CLASS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3))
 /*! @abstract returns gradient for either primary or secondary source image from the inference pass.
  *  Use the isSecondarySourceFilter property to indicate whether this filter is computing the gradient
  *  for the primary or secondary source image from the inference pass.
@@ -2117,7 +2282,7 @@
 @interface MPSNNSubtractionGradientNode : MPSNNArithmeticGradientNode
 @end
 
-MPS_CLASS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), tvos(11.3))
+MPS_CLASS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3))
 /*! @abstract returns gradient for either primary or secondary source image from the inference pass.
  *  Use the isSecondarySourceFilter property to indicate whether this filter is computing the gradient
  *  for the primary or secondary source image from the inference pass.
@@ -2128,7 +2293,7 @@
 #pragma mark -
 #pragma mark Dropout
 
-MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), tvos(11.3))
+MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3))
 @interface MPSCNNDropoutNode : MPSNNFilterNode
 +(nonnull instancetype) nodeWithSource: (MPSNNImageNode * __nonnull) source;
 -(nonnull instancetype) initWithSource: (MPSNNImageNode * __nonnull) source;
@@ -2155,7 +2320,7 @@
 
 @end
 
-MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), tvos(11.3))
+MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3))
 @interface MPSCNNDropoutGradientNode : MPSNNGradientFilterNode
 /*! @abstract create a new dropout gradient node
  *  @discussion See also -[MPSCNNNeuronNode gradientFilterNodeWithSources:]
@@ -2196,11 +2361,11 @@
  *               that holds the images.  The MPSNNLabelsNode is a place
  *               holder in the graph for these nodes. The MPSNNLabels node
  *               is taken as an input to the Loss node*/
-MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), tvos(11.3))
+MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3))
 @interface MPSNNLabelsNode : MPSNNStateNode
 @end
 
-MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), tvos(11.3))
+MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3))
 /*! @class MPSCNNLossNode
  *  @discussion  This node calculates loss information during training
  *               typically immediately after the inference portion
@@ -2234,7 +2399,7 @@
 
 @class MPSCNNYOLOLossDescriptor;
 
-MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), tvos(11.3))
+MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3))
 /*! @class MPSCNNYOLOLossNode
  *  @discussion  This node calculates loss information during training
  *               typically immediately after the inference portion
@@ -2266,7 +2431,7 @@
 #pragma mark -
 #pragma mark Other Nodes
 
-MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(11.0), tvos(11.0))
+MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(11.0), uikitformac(13.0), tvos(11.0))
 /*! Node representing a the concatenation (in the feature channel dimension) of the results from one or more kernels */
 @interface MPSNNConcatenationNode : MPSNNFilterNode
 /*! @abstract   Init a autoreleased node that concatenates feature channels from multiple images
@@ -2337,7 +2502,7 @@
 
 @end
 
-MPS_CLASS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), tvos(11.3))
+MPS_CLASS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3))
 /*! @class MPSNNConcatenationGradientNode
  *  @abstract  A MPSNNSlice filter that operates as the conjugate computation for concatentation operators during training
  *  @discussion As concatenation is formally just a copy and not a computation, there isn't a lot of arithmetic for
@@ -2366,7 +2531,7 @@
 
 @end
 
-MPS_CLASS_AVAILABLE_STARTING( macos(10.14.1), ios(12.1), tvos(12.1))
+MPS_CLASS_AVAILABLE_STARTING( macos(10.14.1), ios(12.1), uikitformac(13.0), tvos(12.1))
 /*! @abstract  A node for a MPSNNReshape kernel */
 @interface MPSNNReshapeNode : MPSNNFilterNode
 
@@ -2395,7 +2560,7 @@
                  resultFeatureChannels: (NSUInteger) resultFeatureChannels;
 @end
 
-MPS_CLASS_AVAILABLE_STARTING(macos(10.14.1), ios(12.1), tvos(12.1))
+MPS_CLASS_AVAILABLE_STARTING(macos(10.14.1), ios(12.1), uikitformac(13.0), tvos(12.1))
 @interface MPSNNReshapeGradientNode : MPSNNGradientFilterNode
 /*! @abstract   A node to represent the gradient of a reshape node.
  *  @param sourceGradient   The input gradient from the 'downstream' gradient filter.
@@ -2414,7 +2579,7 @@
                                  gradientState: (MPSNNGradientStateNode*__nonnull) gradientState;
 @end
 
-MPS_CLASS_AVAILABLE_STARTING(macos(10.14.1), ios(12.1), tvos(12.1))
+MPS_CLASS_AVAILABLE_STARTING(macos(10.14.1), ios(12.1), uikitformac(13.0), tvos(12.1))
 @interface MPSNNReductionSpatialMeanGradientNode : MPSNNGradientFilterNode
 /*! @abstract   A node to represent the gradient of a spatial mean reduction node.
  *  @param sourceGradient   The input gradient from the 'downstream' gradient filter.
@@ -2434,7 +2599,7 @@
 @end
 
 
-MPS_CLASS_AVAILABLE_STARTING( macos(10.14.1), ios(12.1), tvos(12.1))
+MPS_CLASS_AVAILABLE_STARTING( macos(10.14.1), ios(12.1), uikitformac(13.0), tvos(12.1))
 /*!  @class         MPSNNPadNode
  *   @abstract      A node for a MPSNNPad kernel
  *   @discussion    You should not use this node to zero pad your data in the XY-plane.
@@ -2483,7 +2648,7 @@
                               edgeMode: (MPSImageEdgeMode) edgeMode;
 @end
 
-MPS_CLASS_AVAILABLE_STARTING(macos(10.14.1), ios(12.1), tvos(12.1))
+MPS_CLASS_AVAILABLE_STARTING(macos(10.14.1), ios(12.1), uikitformac(13.0), tvos(12.1))
 @interface MPSNNPadGradientNode : MPSNNGradientFilterNode
 /*! @abstract   A node to represent the gradient of a padding node.
  *  @param      sourceGradient   The input gradient from the 'downstream' gradient filter.
@@ -2506,7 +2671,7 @@
 
 
 
-MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(11.0), tvos(11.0))
+MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(11.0), uikitformac(13.0), tvos(11.0))
 /*! Node representing a MPSCNNSoftMax kernel */
 @interface MPSCNNSoftMaxNode : MPSNNFilterNode
 /*! @abstract   Init a node representing a autoreleased MPSCNNSoftMax kernel
@@ -2523,7 +2688,7 @@
 
 @end
 
-MPS_CLASS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), tvos(11.3))
+MPS_CLASS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3))
 /*! Node representing a MPSCNNSoftMaxGradient kernel */
 @interface MPSCNNSoftMaxGradientNode : MPSNNGradientFilterNode
 +(nonnull instancetype) nodeWithSourceGradient: (MPSNNImageNode*__nonnull) sourceGradient
@@ -2536,7 +2701,7 @@
 
 @end
 
-MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(11.0), tvos(11.0))
+MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(11.0), uikitformac(13.0), tvos(11.0))
 /*! Node representing a MPSCNNLogSoftMax kernel */
 @interface MPSCNNLogSoftMaxNode : MPSNNFilterNode
 /*! @abstract   Init a node representing a autoreleased MPSCNNLogSoftMax kernel
@@ -2553,7 +2718,7 @@
 
 @end
 
-MPS_CLASS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), tvos(11.3))
+MPS_CLASS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3))
 /*! Node representing a MPSCNNLogSoftMaxGradient kernel */
 @interface MPSCNNLogSoftMaxGradientNode : MPSNNGradientFilterNode
 +(nonnull instancetype) nodeWithSourceGradient: (MPSNNImageNode*__nonnull) sourceGradient
@@ -2566,7 +2731,7 @@
 @end
 
 
-MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(11.0), tvos(11.0))
+MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(11.0), uikitformac(13.0), tvos(11.0))
 /*! Node representing a MPSCNNUpsamplingNearest kernel */
 @interface MPSCNNUpsamplingNearestNode : MPSNNFilterNode
 /*! @abstract Convenience initializer for an autoreleased MPSCNNUpsamplingNearest nodes
@@ -2594,7 +2759,7 @@
 
 @end
 
-MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(11.0), tvos(11.0))
+MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(11.0), uikitformac(13.0), tvos(11.0))
 /*! Node representing a MPSCNNUpsamplingBilinear kernel */
 @interface MPSCNNUpsamplingBilinearNode : MPSNNFilterNode
 /*! @abstract   Init a autoreleased node representing a MPSCNNUpsamplingBilinear kernel
@@ -2648,7 +2813,7 @@
 
 @end
 
-MPS_CLASS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), tvos(11.3))
+MPS_CLASS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3))
 /*! Node representing a MPSCNNUpsamplingNearest kernel */
 @interface MPSCNNUpsamplingNearestGradientNode : MPSNNGradientFilterNode
 
@@ -2686,7 +2851,7 @@
 
 @end
 
-MPS_CLASS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), tvos(11.3))
+MPS_CLASS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3))
 /*! Node representing a MPSCNNUpsamplingBilinear kernel */
 @interface MPSCNNUpsamplingBilinearGradientNode : MPSNNGradientFilterNode
 
@@ -2724,5 +2889,303 @@
 
 @end
 
+/*! @protocol   MPSNNGramMatrixCallback
+ *  @abstract   MPSNNGramMatrixCallback Defines a callback protocol for @ref MPSNNGramMatrixCalculationNode to set the 'alpha'
+ *              scaling value dynamically just before encoding the underlying MPSNNGramMatrixCalculation kernel.
+ *
+ */
+@protocol MPSNNGramMatrixCallback <NSObject, NSSecureCoding, NSCopying>
+
+@required
+/*! @abstract   Returns the desired alpha scaling value.
+ *  @param      sourceImage             One of the source images in the batch given as a reference for the alpha computation.
+ *  @param      destinationImage        One of the destination images in the batch given as a reference for the alpha computation.
+ *  @return     The desired alpha value.
+ */
+-(float) alphaForSourceImage: (MPSImage * __nonnull) sourceImage
+            destinationImage: (MPSImage * __nonnull) destinationImage;
+@end // MPSNNGramMatrixCallback
+
+
+
+MPS_CLASS_AVAILABLE_STARTING( macos(10.15), ios(13.0), uikitformac(13.0), tvos(13.0))
+/*! Node representing a @ref MPSNNGramMatrixCalculation kernel */
+@interface MPSNNGramMatrixCalculationNode : MPSNNFilterNode
+
+/*! @property   alpha
+ *  @abstract   Scaling factor for the output. Default: 1.0f.
+ */
+@property(readonly, nonatomic) float               alpha;
+
+/*! @property   propertyCallBack
+ *  @abstract   Optional callback option - setting this allows the alpha value to be changed dynamically at encode time.
+ *              Default value: nil.
+ */
+@property (nonatomic, nullable, readwrite, retain) id <MPSNNGramMatrixCallback>   propertyCallBack;
+
+
+/*! @abstract   Init a node representing a autoreleased MPSNNGramMatrixCalculationNode kernel.
+ *  @param      sourceNode              The MPSNNImageNode representing the source MPSImage for the filter.
+ *  @return     A new MPSNNFilter node for a MPSNNGramMatrixCalculationNode kernel.
+ */
++(nonnull instancetype) nodeWithSource: (MPSNNImageNode * __nonnull) sourceNode;
+
+/*! @abstract   Init a node representing a MPSNNGramMatrixCalculationNode kernel.
+ *  @param      sourceNode              The MPSNNImageNode representing the source MPSImage for the filter.
+ *  @return     A new MPSNNFilter node for a MPSNNGramMatrixCalculationNode kernel.
+ */
+-(nonnull instancetype) initWithSource: (MPSNNImageNode * __nonnull) sourceNode;
+
+
+/*! @abstract   Init a node representing a autoreleased MPSNNGramMatrixCalculationNode kernel.
+ *  @param      sourceNode              The MPSNNImageNode representing the source MPSImage for the filter.
+ *  @param      alpha                   Scaling factor for the output.
+ *  @return     A new MPSNNFilter node for a MPSNNGramMatrixCalculationNode kernel.
+ */
++(nonnull instancetype) nodeWithSource: (MPSNNImageNode * __nonnull) sourceNode
+                                 alpha: (float) alpha;
+
+/*! @abstract   Init a node representing a MPSNNGramMatrixCalculationNode kernel.
+ *  @param      sourceNode              The MPSNNImageNode representing the source MPSImage for the filter.
+ *  @param      alpha                   Scaling factor for the output.
+ *  @return     A new MPSNNFilter node for a MPSNNGramMatrixCalculationNode kernel.
+ */
+-(nonnull instancetype) initWithSource: (MPSNNImageNode * __nonnull) sourceNode
+                                 alpha: (float) alpha;
+
+@end
+
+MPS_CLASS_AVAILABLE_STARTING( macos(10.15.0), ios(13.0), uikitformac(13.0), tvos(13.0))
+/*! Node representing a @ref MPSNNGramMatrixCalculationGradient kernel */
+@interface MPSNNGramMatrixCalculationGradientNode : MPSNNGradientFilterNode
+
+/*! @property   alpha
+ *  @abstract   Scaling factor for the output. Default: 1.0f.
+ */
+@property(readonly, nonatomic) float               alpha;
+
++(nonnull instancetype) nodeWithSourceGradient: (MPSNNImageNode*__nonnull) sourceGradient
+                                   sourceImage: (MPSNNImageNode*__nonnull) sourceImage
+                                 gradientState: (MPSNNGradientStateNode*__nonnull) gradientState;
+
+-(nonnull instancetype) initWithSourceGradient: (MPSNNImageNode*__nonnull) sourceGradient
+                                   sourceImage: (MPSNNImageNode*__nonnull) sourceImage
+                                 gradientState: (MPSNNGradientStateNode*__nonnull) gradientState;
+
++(nonnull instancetype) nodeWithSourceGradient: (MPSNNImageNode*__nonnull) sourceGradient
+                                   sourceImage: (MPSNNImageNode*__nonnull) sourceImage
+                                 gradientState: (MPSNNGradientStateNode*__nonnull) gradientState
+                                         alpha: (float)alpha;
+
+-(nonnull instancetype) initWithSourceGradient: (MPSNNImageNode*__nonnull) sourceGradient
+                                   sourceImage: (MPSNNImageNode*__nonnull) sourceImage
+                                 gradientState: (MPSNNGradientStateNode*__nonnull) gradientState
+                                         alpha: (float)alpha;
+
+@end
+
+
+#pragma mark -
+#pragma mark Loss nodes with separate forward and gradient passes
+
+/*! @protocol   MPSNNLossCallback
+ *  @abstract   MPSNNLossCallback Defines a callback protocol for @ref MPSNNForwardLossNode and @ref MPSNNLossGradientNode
+ *              to set the scalar weight value just before encoding the underlying kernels.
+ */
+@protocol MPSNNLossCallback <NSObject, NSSecureCoding, NSCopying>
+
+@required
+/*! @abstract   Returns the desired loss scaling weight value.
+ *  @param      sourceImage             One of the source images in the batch given as a reference.
+ *  @param      destinationImage        One of the destination images in the batch given as a reference.
+ *  @return     The desired scalar weight value.
+ */
+-(float) scalarWeightForSourceImage: (MPSImage * __nonnull) sourceImage
+                   destinationImage: (MPSImage * __nonnull) destinationImage;
+
+@end // MPSNNLossCallback
+
+
+
+@class MPSNNLossGradientNode;
+
+MPS_CLASS_AVAILABLE_STARTING( macos(10.15), ios(13.0), uikitformac(13.0), tvos(13.0))
+/*! Node representing a @ref MPSNNForwardLoss kernel */
+@interface MPSNNForwardLossNode : MPSNNFilterNode
+
+@property (readonly, nonatomic) MPSCNNLossType lossType;
+@property (readonly, nonatomic) MPSCNNReductionType reductionType;
+@property (readonly, nonatomic) NSUInteger numberOfClasses;
+
+@property (readonly, nonatomic) float weight;
+@property (readonly, nonatomic) float labelSmoothing;
+@property (readonly, nonatomic) float epsilon;
+@property (readonly, nonatomic) float delta;
+
+/*! @property   propertyCallBack
+ *  @abstract   Optional callback option - setting this allows the scalar weight value to be changed dynamically at encode time.
+ *              Default value: nil.
+ */
+@property (nonatomic, nullable, readwrite, retain) id <MPSNNLossCallback>   propertyCallBack;
+
++(nonnull instancetype) nodeWithSource: (MPSNNImageNode * __nonnull) source
+                                labels: (MPSNNImageNode * __nonnull) labels
+                               weights: (MPSNNImageNode * __nonnull) weights
+                        lossDescriptor: (MPSCNNLossDescriptor * __nonnull) descriptor;
+
++(nonnull instancetype) nodeWithSource: (MPSNNImageNode * __nonnull) source
+                                labels: (MPSNNImageNode * __nonnull) labels
+                        lossDescriptor: (MPSCNNLossDescriptor * __nonnull) descriptor;
+
+/*! @abstract   Init a forward loss node from multiple images
+ *  @param      sourceNodes             The MPSNNImageNode representing the source MPSImages for the filter
+ *                                      Node0: logits, Node1: labels, Node2: weights
+ *  @return     A new MPSNNFilter node.
+ */
++(nonnull instancetype) nodeWithSources: (NSArray <MPSNNImageNode *> * __nonnull) sourceNodes
+                         lossDescriptor: (MPSCNNLossDescriptor * __nonnull) descriptor;
+
+-(nonnull instancetype) initWithSource: (MPSNNImageNode * __nonnull) source
+                                labels: (MPSNNImageNode * __nonnull) labels
+                               weights: (MPSNNImageNode * __nullable) weights
+                        lossDescriptor: (MPSCNNLossDescriptor * __nonnull) descriptor;
+
+-(nonnull instancetype) initWithSource: (MPSNNImageNode * __nonnull) source
+                                labels: (MPSNNImageNode * __nonnull) labels
+                        lossDescriptor: (MPSCNNLossDescriptor * __nonnull) descriptor;
+
+/*! @abstract   Init a forward loss node from multiple images
+ *  @param      sourceNodes             The MPSNNImageNode representing the source MPSImages for the filter
+ *                                      Node0: logits, Node1: labels, Node2: weights
+ *  @return     A new MPSNNFilter node.
+ */
+
+-(nonnull instancetype) initWithSources: (NSArray <MPSNNImageNode *> * __nonnull) sourceNodes
+                         lossDescriptor: (MPSCNNLossDescriptor * __nonnull) descriptor;
+
+
+//! @abstract Returns the gradient filter for predictions, if you want also gradients for labels then use -gradientFiltersWithSource(s):
+-(MPSNNLossGradientNode*__nonnull) gradientFilterWithSources: (NSArray<MPSNNImageNode*> * __nonnull) sourceGradient;
+-(NSArray <MPSNNLossGradientNode*> * __nonnull) gradientFiltersWithSources: (NSArray<MPSNNImageNode*> * __nonnull) sourceGradient;
+
+-(MPSNNLossGradientNode*__nonnull) gradientFilterWithSource: (MPSNNImageNode*__nonnull) sourceGradient;
+-(NSArray <MPSNNLossGradientNode*> * __nonnull) gradientFiltersWithSource: (MPSNNImageNode*__nonnull) sourceGradient;
+
+
+@end
+
+MPS_CLASS_AVAILABLE_STARTING( macos(10.15.0), ios(13.0), uikitformac(13.0), tvos(13.0))
+/*! Node representing a @ref MPSNNLossGradient kernel */
+@interface MPSNNLossGradientNode : MPSNNGradientFilterNode
+
+@property (readonly, nonatomic) MPSCNNLossType lossType;
+@property (readonly, nonatomic) MPSCNNReductionType reductionType;
+@property (readonly, nonatomic) NSUInteger numberOfClasses;
+
+@property (readonly, nonatomic) float weight;
+@property (readonly, nonatomic) float labelSmoothing;
+@property (readonly, nonatomic) float epsilon;
+@property (readonly, nonatomic) float delta;
+
+@property (readonly, nonatomic) BOOL isLabelsGradientFilter;
+
+/*! @property   propertyCallBack
+ *  @abstract   Optional callback option - setting this allows the scalar weight value to be changed dynamically at encode time.
+ *              Default value: nil.
+ */
+@property (nonatomic, nullable, readwrite, retain) id <MPSNNLossCallback>   propertyCallBack;
+
+
++(nonnull instancetype) nodeWithSourceGradient: (MPSNNImageNode * __nonnull) sourceGradient
+                                   sourceImage: (MPSNNImageNode * __nonnull) sourceImage
+                                        labels: (MPSNNImageNode * __nonnull) labels
+                                       weights: (MPSNNImageNode * __nonnull) weights
+                                 gradientState: (MPSNNGradientStateNode* __nullable) gradientState
+                                lossDescriptor: (MPSCNNLossDescriptor * __nonnull) descriptor
+                        isLabelsGradientFilter: (BOOL) isLabelsGradientFilter;
+
++(nonnull instancetype) nodeWithSourceGradient: (MPSNNImageNode * __nonnull) sourceGradient
+                                   sourceImage: (MPSNNImageNode * __nonnull) sourceImage
+                                        labels: (MPSNNImageNode * __nonnull) labels
+                                 gradientState: (MPSNNGradientStateNode* __nullable) gradientState
+                                lossDescriptor: (MPSCNNLossDescriptor * __nonnull) descriptor
+                        isLabelsGradientFilter: (BOOL) isLabelsGradientFilter;
+
+/*! @abstract   Init a gradient loss node from multiple images
+ *  @param      sourceNodes             The MPSNNImageNode representing the source MPSImages for the filter
+ *                                      Node0: logits, Node1: labels, Node2: weights
+ *  @return     A new MPSNNFilter node.
+ */
++(nonnull instancetype) nodeWithSources: (NSArray <MPSNNImageNode *> * __nonnull) sourceNodes
+                          gradientState: (MPSNNGradientStateNode* __nullable) gradientState
+                         lossDescriptor: (MPSCNNLossDescriptor * __nonnull) descriptor
+                 isLabelsGradientFilter: (BOOL) isLabelsGradientFilter;
+
+
+-(nonnull instancetype) initWithSourceGradient: (MPSNNImageNode * __nonnull) sourceGradient
+                                   sourceImage: (MPSNNImageNode * __nonnull) sourceImage
+                                        labels: (MPSNNImageNode * __nonnull) labels
+                                       weights: (MPSNNImageNode * __nullable) weights
+                                 gradientState: (MPSNNGradientStateNode* __nullable) gradientState
+                                lossDescriptor: (MPSCNNLossDescriptor * __nonnull) descriptor
+                        isLabelsGradientFilter: (BOOL) isLabelsGradientFilter;
+
+
+-(nonnull instancetype) initWithSourceGradient: (MPSNNImageNode * __nonnull) sourceGradient
+                                   sourceImage: (MPSNNImageNode * __nonnull) sourceImage
+                                        labels: (MPSNNImageNode * __nonnull) labels
+                                 gradientState: (MPSNNGradientStateNode* __nullable) gradientState
+                                lossDescriptor: (MPSCNNLossDescriptor * __nonnull) descriptor
+                        isLabelsGradientFilter: (BOOL) isLabelsGradientFilter;
+
+
+/*! @abstract   Init a gradient loss node from multiple images
+ *  @param      sourceNodes             The MPSNNImageNode representing the source MPSImages for the filter
+ *                                      Node0: input gradients, Node1: logits, Node2: labels, Node3: weights
+ *  @return     A new MPSNNFilter node.
+ */
+
+-(nonnull instancetype) initWithSources: (NSArray <MPSNNImageNode *> * __nonnull) sourceNodes
+                          gradientState: (MPSNNGradientStateNode* __nullable) gradientState
+                         lossDescriptor: (MPSCNNLossDescriptor * __nonnull) descriptor
+                 isLabelsGradientFilter: (BOOL) isLabelsGradientFilter;
+
+
+/*! @abstract This is a gradient filter - there is no support gradients of gradients currently. */
+-(MPSNNGradientFilterNode*__nonnull) gradientFilterWithSources: (NSArray<MPSNNImageNode*> * __nonnull) gradientImages NS_UNAVAILABLE;
+
+
+@end
+
+MPS_CLASS_AVAILABLE_STARTING( macos(10.15.0), ios(13.0), uikitformac(13.0), tvos(13.0))
+/*!  @class         MPSNNInitialGradientNode
+ *   @abstract      A node for a MPSNNInitialGradient kernel
+ *   @discussion    This node can be used to generate a starting point for an arbitrary gradient computation.
+ *                  Simply add this node after the node for which you want to compute gradients and then
+ *                  call the function @ref trainingGraphWithSourceGradient: of this node to automatically
+ *                  generate the nodes needed for gradient computations or add the desired nodes manually.
+ *                  This is generally used with MPSNNLossGradientNode and MPSNNForwardLossNode
+ */
+@interface MPSNNInitialGradientNode : MPSNNFilterNode
+
+/*! @abstract   Init a node representing a MPSNNInitialGradient MPSNNPad kernel
+ *  @param      source                  The MPSNNImageNode representing the source MPSImage for the filter
+ *  @return     A new MPSNNFilter node for a MPSNNInitialGradient kernel.
+ */
++(nonnull instancetype) nodeWithSource: (MPSNNImageNode * __nonnull) source;
+
+/*! @abstract   Init a node representing a MPSNNInitialGradient MPSNNPad kernel
+ *  @param      source                  The MPSNNImageNode representing the source MPSImage for the filter
+ *  @return     A new MPSNNFilter node for a MPSNNInitialGradient kernel.
+ */
+-(nonnull instancetype) initWithSource: (MPSNNImageNode * __nonnull) source;
+
+/*! @abstract The initial gradient filter is a gradient filter and we don't provide support for gradients of gradients currently. */
+-(MPSNNGradientFilterNode*__nonnull) gradientFilterWithSources: (NSArray<MPSNNImageNode*> * __nonnull) gradientImages NS_UNAVAILABLE;
+
+@end
+
+
+
 
 #endif /* MPSNNGraphNodes_h */
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSNNGridSample.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSNNGridSample.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSNNGridSample.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSNNGridSample.h	2019-06-02 01:41:23.000000000 -0400
@@ -0,0 +1,64 @@
+//
+//  MPSNNGridSample.h
+//  MPSNeuralNetwork
+//
+//  Created by Aaftab Munshi on 12/03/18.
+//  Copyright © 2018 Apple. All rights reserved.
+//
+
+#ifndef MPSNNGridSamplePrivate_h
+#define MPSNNGridSamplePrivate_h
+
+#include <MPSNeuralNetwork/MPSCNNKernel.h>
+
+#ifdef __cplusplus
+extern "C" {
+#endif
+
+/*
+ *  @class      MPSNNGridSample
+ *  @dependency This depends on Metal.framework
+ *  @abstract   Given an input and a flow-field grid, computes the output using input values and pixel locations from the grid.
+ *  @discussion More details at https://pytorch.org/docs/stable/nn.html#grid-sample.
+ *
+ */
+
+MPS_CLASS_AVAILABLE_STARTING( macos(10.15), ios(13.0), uikitformac(13.0), tvos(13.0))
+@interface MPSNNGridSample : MPSCNNBinaryKernel
+
+
+/*! @property   useGridValueAsInputCoordinate
+ *  @abstract   This determines whether the pixel locations from the grid are used as the input coordinate (if set to YES) or
+ *              is added to the input coordinate (if set to NO).
+ *              The default value is YES.
+ */
+@property(readwrite, nonatomic) BOOL    useGridValueAsInputCoordinate;
+
+/*!
+ *  @abstract Create a grid sample kernel.
+ *  @param    device            The device the filter will run on
+ *  @return     A valid MPSNNGridSample object or nil, if failure.
+ */
+-(nonnull instancetype) initWithDevice: (nonnull id <MTLDevice>) device NS_DESIGNATED_INITIALIZER;
+
+/*! @abstract NSSecureCoding compatability
+ *  @discussion While the standard NSSecureCoding/NSCoding method
+ *              -initWithCoder: should work, since the file can't
+ *              know which device your data is allocated on, we
+ *              have to guess and may guess incorrectly.  To avoid
+ *              that problem, use initWithCoder:device instead.
+ *  @param      aDecoder    The NSCoder subclass with your serialized MPSKernel
+ *  @param      device      The MTLDevice on which to make the MPSKernel
+ *  @return     A new MPSKernel object, or nil if failure.
+ */
+-(nullable instancetype) initWithCoder:(NSCoder * __nonnull)aDecoder
+                                device:(nonnull id <MTLDevice>) device NS_DESIGNATED_INITIALIZER;
+
+@end  /* MPSNNGridSample */
+
+#ifdef __cplusplus
+}
+#endif
+
+#endif /* MPSNNGridSample_h */
+
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSNNOptimizers.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSNNOptimizers.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSNNOptimizers.h	2018-10-19 17:06:40.000000000 -0400
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSNNOptimizers.h	2019-06-02 01:41:23.000000000 -0400
@@ -37,19 +37,19 @@
     typedef NS_ENUM(NSUInteger, MPSNNRegularizationType)
 #endif
     {
-        MPSNNRegularizationTypeNone MPS_ENUM_AVAILABLE_STARTING( macos(10.14), ios(12.0), tvos(12.0)) MPS_SWIFT_NAME(None) = 0,
+        MPSNNRegularizationTypeNone MPS_ENUM_AVAILABLE_STARTING( macos(10.14), ios(12.0), uikitformac(13.0), tvos(12.0)) MPS_SWIFT_NAME(None) = 0,
         /*!
          *  Apply L1 regularization. L1 norm of weights, will be considered to be added to the loss to be minimized.
          *  the gradient of the regularization loss turns to be 1 scaled with regularizationScale,
          *  so we add that to the incoming gradient of value.
          */
-        MPSNNRegularizationTypeL1 MPS_ENUM_AVAILABLE_STARTING( macos(10.14), ios(12.0), tvos(12.0)) = 1,
+        MPSNNRegularizationTypeL1 MPS_ENUM_AVAILABLE_STARTING( macos(10.14), ios(12.0), uikitformac(13.0), tvos(12.0)) = 1,
         /*!
          *  Apply L2 regularization. L2 norm of weights, will be considered to be added to the loss to be minimized.
          *  the gradient of the regularization loss turns to be the original value scaled with regularizationScale,
          *  so we add that to the incoming gradient of value.
          */
-        MPSNNRegularizationTypeL2 MPS_ENUM_AVAILABLE_STARTING( macos(10.14), ios(12.0), tvos(12.0)) = 2,
+        MPSNNRegularizationTypeL2 MPS_ENUM_AVAILABLE_STARTING( macos(10.14), ios(12.0), uikitformac(13.0), tvos(12.0)) = 2,
     } NS_ENUM_AVAILABLE(10_14, 12_0)
 #if defined(DOXYGEN)
     MPSNNRegularizationType
@@ -66,7 +66,7 @@
  *              If regularization is chosen the appropriate regularization loss gradient is added to the value gradient.
  *
  */
-MPS_CLASS_AVAILABLE_STARTING(macos(10.14), ios(12.0), tvos(12.0))
+MPS_CLASS_AVAILABLE_STARTING(macos(10.14), ios(12.0), uikitformac(13.0), tvos(12.0))
 @interface  MPSNNOptimizerDescriptor : NSObject
 
 /*! @property   learningRate
@@ -199,7 +199,7 @@
  *
  *
  */
-MPS_CLASS_AVAILABLE_STARTING(macos(10.14), ios(12.0), tvos(12.0))
+MPS_CLASS_AVAILABLE_STARTING(macos(10.14), ios(12.0), uikitformac(13.0), tvos(12.0))
 @interface  MPSNNOptimizer : MPSKernel
 
 /*! @property   learningRate
@@ -278,7 +278,7 @@
  *                m[t] is momentum of gradients it is a state we keep updating every update iteration
  *
  */
-MPS_CLASS_AVAILABLE_STARTING(macos(10.14), ios(12.0), tvos(12.0))
+MPS_CLASS_AVAILABLE_STARTING(macos(10.14), ios(12.0), uikitformac(13.0), tvos(12.0))
 @interface  MPSNNOptimizerStochasticGradientDescent : MPSNNOptimizer
 
 
@@ -368,6 +368,15 @@
            resultValuesVector: (nonnull MPSVector *) resultValuesVector
 MPS_SWIFT_NAME(encode(commandBuffer:inputGradientVector:inputValuesVector:inputMomentumVector:resultValuesVector:));
 
+-(void) encodeToCommandBuffer: (nonnull id <MTLCommandBuffer>)  commandBuffer
+          inputGradientMatrix: (nonnull MPSMatrix *) inputGradientMatrix
+            inputValuesMatrix: (nonnull MPSMatrix *) inputValuesMatrix
+          inputMomentumMatrix: (nullable MPSMatrix *) inputMomentumMatrix
+           resultValuesMatrix: (nonnull MPSMatrix *) resultValuesMatrix
+MPS_AVAILABLE_STARTING(macos(10.15), ios(13.0), uikitformac(13.0), tvos(13.0))
+MPS_SWIFT_NAME(encode(commandBuffer:inputGradientMatrix:inputValuesMatrix:inputMomentumMatrix:resultValuesMatrix:));
+
+
 /*!
  *  @abstract   Encode an MPSNNOptimizerStochasticGradientDescent object to a command buffer to perform out of place update
  *
@@ -512,7 +521,7 @@
  *                s[t] is weighted sum of squares of gradients
  *
  */
-MPS_CLASS_AVAILABLE_STARTING(macos(10.14), ios(12.0), tvos(12.0))
+MPS_CLASS_AVAILABLE_STARTING(macos(10.14), ios(12.0), uikitformac(13.0), tvos(12.0))
 @interface  MPSNNOptimizerRMSProp : MPSNNOptimizer
 
 
@@ -594,6 +603,15 @@
            resultValuesVector: (nonnull MPSVector *) resultValuesVector
 MPS_SWIFT_NAME(encode(commandBuffer:inputGradientVector:inputValuesVector:inputSumOfSquaresVector:resultValuesVector:));
 
+-(void) encodeToCommandBuffer: (nonnull id <MTLCommandBuffer>)  commandBuffer
+          inputGradientMatrix: (nonnull MPSMatrix *) inputGradientMatrix
+            inputValuesMatrix: (nonnull MPSMatrix *) inputValuesMatrix
+      inputSumOfSquaresMatrix: (nonnull MPSMatrix *) inputSumOfSquaresMatrix
+           resultValuesMatrix: (nonnull MPSMatrix *) resultValuesMatrix
+MPS_AVAILABLE_STARTING(macos(10.15), ios(13.0), uikitformac(13.0), tvos(13.0))
+MPS_SWIFT_NAME(encode(commandBuffer:inputGradientMatrix:inputValuesMatrix:inputSumOfSquaresMatrix:resultValuesMatrix:));
+
+
 
 /*!
  *  @abstract   Encode an MPSNNOptimizerRMSProp object to a command buffer to perform out of place update
@@ -623,7 +641,7 @@
 -(void) encodeToCommandBuffer: (__nonnull id<MTLCommandBuffer>) commandBuffer
      convolutionGradientState: (MPSCNNConvolutionGradientState* __nonnull) convolutionGradientState
        convolutionSourceState: (MPSCNNConvolutionWeightsAndBiasesState* __nonnull) convolutionSourceState
-     inputSumOfSquaresVectors: (nullable NSArray<MPSVector *>*) inputSumOfSquaresVectors
+     inputSumOfSquaresVectors: (nonnull NSArray<MPSVector *>*) inputSumOfSquaresVectors
                   resultState: (nonnull MPSCNNConvolutionWeightsAndBiasesState *) resultState
 MPS_SWIFT_NAME(encode(commandBuffer:convolutionGradientState:convolutionSourceState:inputSumOfSquaresVectors:resultState:));
 
@@ -653,7 +671,7 @@
  */
 -(void) encodeToCommandBuffer: (__nonnull id<MTLCommandBuffer>) commandBuffer
       batchNormalizationState: (MPSCNNBatchNormalizationState* __nonnull) batchNormalizationState
-     inputSumOfSquaresVectors: (nullable NSArray<MPSVector *>*) inputSumOfSquaresVectors
+     inputSumOfSquaresVectors: (nonnull NSArray<MPSVector *>*) inputSumOfSquaresVectors
                   resultState: (nonnull MPSCNNNormalizationGammaAndBetaState *) resultState
 MPS_SWIFT_NAME(encode(commandBuffer:batchNormalizationState:inputSumOfSquaresVectors:resultState:));
 
@@ -685,7 +703,7 @@
 -(void)            encodeToCommandBuffer: (__nonnull id<MTLCommandBuffer>) commandBuffer
          batchNormalizationGradientState: (MPSCNNBatchNormalizationState* __nonnull) batchNormalizationGradientState
            batchNormalizationSourceState: (MPSCNNBatchNormalizationState* __nonnull) batchNormalizationSourceState
-                inputSumOfSquaresVectors: (nullable NSArray<MPSVector *>*) inputSumOfSquaresVectors
+                inputSumOfSquaresVectors: (nonnull NSArray<MPSVector *>*) inputSumOfSquaresVectors
                              resultState: (nonnull MPSCNNNormalizationGammaAndBetaState *) resultState
 MPS_SWIFT_NAME(encode(commandBuffer:batchNormalizationGradientState:batchNormalizationSourceState:inputSumOfSquaresVectors:resultState:));
 
@@ -724,7 +742,7 @@
  *                m[t] is momentum
  *
  */
-MPS_CLASS_AVAILABLE_STARTING(macos(10.14), ios(12.0), tvos(12.0))
+MPS_CLASS_AVAILABLE_STARTING(macos(10.14), ios(12.0), uikitformac(13.0), tvos(12.0))
 @interface  MPSNNOptimizerAdam : MPSNNOptimizer
 
 /*! @property   beta1
@@ -824,6 +842,62 @@
            resultValuesVector: (nonnull MPSVector *) resultValuesVector
 MPS_SWIFT_NAME(encode(commandBuffer:inputGradientVector:inputValuesVector:inputMomentumVector:inputVelocityVector:resultValuesVector:));
 
+-(void) encodeToCommandBuffer: (nonnull id <MTLCommandBuffer>)  commandBuffer
+          inputGradientMatrix: (nonnull MPSMatrix *) inputGradientMatrix
+            inputValuesMatrix: (nonnull MPSMatrix *) inputValuesMatrix
+          inputMomentumMatrix: (nonnull MPSMatrix *) inputMomentumMatrix
+          inputVelocityMatrix: (nonnull MPSMatrix *) inputVelocityMatrix
+           resultValuesMatrix: (nonnull MPSMatrix *) resultValuesMatrix
+MPS_AVAILABLE_STARTING(macos(10.15), ios(13.0), uikitformac(13.0), tvos(13.0))
+MPS_SWIFT_NAME(encode(commandBuffer:inputGradientMatrix:inputValuesMatrix:inputMomentumMatrix:inputVelocityMatrix:resultValuesMatrix:));
+
+
+/*!
+ *  @abstract   Encode an AMSGrad variant of MPSNNOptimizerAdam object to a command buffer to perform out of place update
+ *  @param      commandBuffer          A valid MTLCommandBuffer to receive the encoded kernel.
+ *  @param      inputGradientVector    A valid MPSVector object which specifies the input vector of gradients for this update.
+ *  @param      inputValuesVector      A valid MPSVector object which specifies the input vector of values to be updated.
+ *  @param      inputMomentumVector    A valid MPSVector object which specifies the gradient momentum vector which will
+ *                                     be updated and overwritten.
+ *  @param      inputVelocityVector    A valid MPSVector object which specifies the gradient velocity vector which will
+ *                                     be updated and overwritten.
+ *  @param      maximumVelocityVector  A valid MPSVector object which specifies the maximum velocity vector which will
+ *                                     be updated and overwritten. May be nil, if nil then normal Adam optimizer behaviour is followed.
+ *  @param      resultValuesVector     A valid MPSCNNConvolutionWeightsAndBiasesState object which specifies the resultValues state which will
+ *                                     be updated and overwritten.
+ *
+ *  @discussion The following operations would be applied
+ *              At update time:
+ *              t = t + 1
+ *              lr[t] = learningRate * sqrt(1 - beta2^t) / (1 - beta1^t)
+ *
+ *              m[t]     = beta1 * m[t-1] + (1 - beta1) * g
+ *              v[t]     = beta2 * v[t-1] + (1 - beta2) * (g ^ 2)
+ *              maxVel[t] = max(maxVel[t-1],v[t])
+ *              variable = variable - lr[t] * m[t] / (sqrt(maxVel[t]) + epsilon)
+ *
+ */
+-(void) encodeToCommandBuffer: (nonnull id <MTLCommandBuffer>)  commandBuffer
+          inputGradientVector: (nonnull MPSVector *) inputGradientVector
+            inputValuesVector: (nonnull MPSVector *) inputValuesVector
+          inputMomentumVector: (nonnull MPSVector *) inputMomentumVector
+          inputVelocityVector: (nonnull MPSVector *) inputVelocityVector
+        maximumVelocityVector: (nullable MPSVector *) maximumVelocityVector
+           resultValuesVector: (nonnull MPSVector *) resultValuesVector
+MPS_AVAILABLE_STARTING(macos(10.15), ios(13.0), uikitformac(13.0), tvos(13.0))
+MPS_SWIFT_NAME(encode(commandBuffer:inputGradientVector:inputValuesVector:inputMomentumVector:inputVelocityVector:maximumVelocityVector:resultValuesVector:));
+
+-(void) encodeToCommandBuffer: (nonnull id <MTLCommandBuffer>)  commandBuffer
+          inputGradientMatrix: (nonnull MPSMatrix *) inputGradientMatrix
+            inputValuesMatrix: (nonnull MPSMatrix *) inputValuesMatrix
+          inputMomentumMatrix: (nonnull MPSMatrix *) inputMomentumMatrix
+          inputVelocityMatrix: (nonnull MPSMatrix *) inputVelocityMatrix
+        maximumVelocityMatrix: (nullable MPSMatrix *) maximumVelocityMatrix
+           resultValuesMatrix: (nonnull MPSMatrix *) resultValuesMatrix
+MPS_AVAILABLE_STARTING(macos(10.15), ios(13.0), uikitformac(13.0), tvos(13.0))
+MPS_SWIFT_NAME(encode(commandBuffer:inputGradientMatrix:inputValuesMatrix:inputMomentumMatrix:inputVelocityMatrix:maximumVelocityMatrix:resultValuesMatrix:));
+
+
 /*!
  *  @abstract   Encode an MPSNNOptimizerAdam object to a command buffer to perform out of place update
  *
@@ -854,12 +928,53 @@
 -(void) encodeToCommandBuffer: (__nonnull id<MTLCommandBuffer>) commandBuffer
      convolutionGradientState: (MPSCNNConvolutionGradientState* __nonnull) convolutionGradientState
        convolutionSourceState: (MPSCNNConvolutionWeightsAndBiasesState* __nonnull) convolutionSourceState
-         inputMomentumVectors: (nullable NSArray<MPSVector *>*) inputMomentumVectors
-         inputVelocityVectors: (nullable NSArray<MPSVector *>*) inputVelocityVectors
+         inputMomentumVectors: (nonnull NSArray<MPSVector *>*) inputMomentumVectors
+         inputVelocityVectors: (nonnull NSArray<MPSVector *>*) inputVelocityVectors
                   resultState: (nonnull MPSCNNConvolutionWeightsAndBiasesState *) resultState
 MPS_SWIFT_NAME(encode(commandBuffer:convolutionGradientState:convolutionSourceState:inputMomentumVectors:inputVelocityVectors:resultState:));
 
 /*!
+ *  @abstract   Encode an AMSGrad variant of MPSNNOptimizerAdam object to a command buffer to perform out of place update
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
+ *  @param      maximumVelocityVectors     An array MPSVector object which specifies the maximum velocity vectors which will
+ *                                         be updated and overwritten. The index 0 corresponds to weights, index 1 corresponds to biases, array can be of
+ *                                         size 1 in which case biases won't be updated. May be nil, if nil then normal Adam optimizer behaviour is followed.
+ *  @param      resultState                A valid MPSCNNConvolutionWeightsAndBiasesState object which specifies the resultValues state which will
+ *                                         be updated and overwritten.
+ *
+ *  @discussion The following operations would be applied
+ *              At update time:
+ *              t = t + 1
+ *              lr[t] = learningRate * sqrt(1 - beta2^t) / (1 - beta1^t)
+ *
+ *              m[t]     = beta1 * m[t-1] + (1 - beta1) * g
+ *              v[t]     = beta2 * v[t-1] + (1 - beta2) * (g ^ 2)
+ *              maxVel[t] = max(maxVel[t-1],v[t])
+ *              variable = variable - lr[t] * m[t] / (sqrt(maxVel[t]) + epsilon)
+ *
+ */
+
+-(void) encodeToCommandBuffer: (__nonnull id<MTLCommandBuffer>) commandBuffer
+     convolutionGradientState: (MPSCNNConvolutionGradientState* __nonnull) convolutionGradientState
+       convolutionSourceState: (MPSCNNConvolutionWeightsAndBiasesState* __nonnull) convolutionSourceState
+         inputMomentumVectors: (nonnull NSArray<MPSVector *>*) inputMomentumVectors
+         inputVelocityVectors: (nonnull NSArray<MPSVector *>*) inputVelocityVectors
+       maximumVelocityVectors: (nullable NSArray<MPSVector *>*) maximumVelocityVectors
+                  resultState: (nonnull MPSCNNConvolutionWeightsAndBiasesState *) resultState
+MPS_AVAILABLE_STARTING(macos(10.15), ios(13.0), uikitformac(13.0), tvos(13.0))
+MPS_SWIFT_NAME(encode(commandBuffer:convolutionGradientState:convolutionSourceState:inputMomentumVectors:inputVelocityVectors:maximumVelocityVectors:resultState:));
+
+
+/*!
  *  @abstract   Encode an MPSNNOptimizerAdam object to a command buffer to perform out of place update
  *
  *  @param      commandBuffer                              A valid MTLCommandBuffer to receive the encoded kernel.
@@ -887,12 +1002,50 @@
  */
 -(void) encodeToCommandBuffer: (__nonnull id<MTLCommandBuffer>) commandBuffer
       batchNormalizationState: (MPSCNNBatchNormalizationState* __nonnull) batchNormalizationState
-         inputMomentumVectors: (nullable NSArray<MPSVector *>*) inputMomentumVectors
-         inputVelocityVectors: (nullable NSArray<MPSVector *>*) inputVelocityVectors
+         inputMomentumVectors: (nonnull NSArray<MPSVector *>*) inputMomentumVectors
+         inputVelocityVectors: (nonnull NSArray<MPSVector *>*) inputVelocityVectors
                   resultState: (nonnull MPSCNNNormalizationGammaAndBetaState *) resultState
 MPS_SWIFT_NAME(encode(commandBuffer:batchNormalizationState:inputMomentumVectors:inputVelocityVectors:resultState:));
 
 /*!
+ *  @abstract   Encode an AMSGrad variant of  MPSNNOptimizerAdam object to a command buffer to perform out of place update
+ *
+ *  @param      commandBuffer                              A valid MTLCommandBuffer to receive the encoded kernel.
+ *  @param      batchNormalizationState                    A valid MPSCNNBatchNormalizationState object which specifies the input state with gradients and original gamma/beta for this update.
+ *  @param      inputMomentumVectors                       An array MPSVector object which specifies the gradient momentum vectors which will
+ *                                                         be updated and overwritten. The index 0 corresponds to gamma, index 1 corresponds to beta, array can be of
+ *                                                         size 1 in which case beta won't be updated
+ *  @param      inputVelocityVectors                       An array MPSVector object which specifies the gradient velocity vectors which will
+ *                                                         be updated and overwritten. The index 0 corresponds to gamma, index 1 corresponds to beta, array can be of
+ *                                                         size 1 in which case beta won't be updated
+ *  @param      maximumVelocityVectors                     An array MPSVector object which specifies the maximum velocity vectors which will
+ *                                                         be updated and overwritten. The index 0 corresponds to weights, index 1 corresponds to biases, array can be of
+ *                                                         size 1 in which case biases won't be updated. May be nil, if nil then normal Adam optimizer behaviour is followed.
+ *  @param      resultState                                A valid MPSCNNNormalizationGammaAndBetaState object which specifies the resultValues state which will
+ *                                                         be updated and overwritten.
+ *
+ *
+ *  @discussion The following operations would be applied
+ *              At update time:
+ *              t = t + 1
+ *              lr[t] = learningRate * sqrt(1 - beta2^t) / (1 - beta1^t)
+ *
+ *              m[t]     = beta1 * m[t-1] + (1 - beta1) * g
+ *              v[t]     = beta2 * v[t-1] + (1 - beta2) * (g ^ 2)
+ *              maxVel[t] = max(maxVel[t-1],v[t])
+ *              variable = variable - lr[t] * m[t] / (sqrt(maxVel[t]) + epsilon)
+ */
+
+-(void) encodeToCommandBuffer: (__nonnull id<MTLCommandBuffer>) commandBuffer
+      batchNormalizationState: (MPSCNNBatchNormalizationState* __nonnull) batchNormalizationState
+         inputMomentumVectors: (nonnull NSArray<MPSVector *>*) inputMomentumVectors
+         inputVelocityVectors: (nonnull NSArray<MPSVector *>*) inputVelocityVectors
+       maximumVelocityVectors: (nullable NSArray<MPSVector *>*) maximumVelocityVectors
+                  resultState: (nonnull MPSCNNNormalizationGammaAndBetaState *) resultState
+MPS_AVAILABLE_STARTING(macos(10.15), ios(13.0), uikitformac(13.0), tvos(13.0))
+MPS_SWIFT_NAME(encode(commandBuffer:batchNormalizationState:inputMomentumVectors:inputVelocityVectors:maximumVelocityVectors:resultState:));
+
+/*!
  *  @abstract   Encode an MPSNNOptimizerAdam object to a command buffer to perform out of place update
  *
  *  @param      commandBuffer                              A valid MTLCommandBuffer to receive the encoded kernel.
@@ -922,11 +1075,53 @@
 -(void)             encodeToCommandBuffer: (__nonnull id<MTLCommandBuffer>) commandBuffer
           batchNormalizationGradientState: (MPSCNNBatchNormalizationState* __nonnull) batchNormalizationGradientState
             batchNormalizationSourceState: (MPSCNNBatchNormalizationState* __nonnull) batchNormalizationSourceState
-                     inputMomentumVectors: (nullable NSArray<MPSVector *>*) inputMomentumVectors
-                     inputVelocityVectors: (nullable NSArray<MPSVector *>*) inputVelocityVectors
+                     inputMomentumVectors: (nonnull NSArray<MPSVector *>*) inputMomentumVectors
+                     inputVelocityVectors: (nonnull NSArray<MPSVector *>*) inputVelocityVectors
                               resultState: (nonnull MPSCNNNormalizationGammaAndBetaState *) resultState
 MPS_SWIFT_NAME(encode(commandBuffer:batchNormalizationGradientState:batchNormalizationSourceState:inputMomentumVectors:inputVelocityVectors:resultState:));
 
+/*!
+ *  @abstract   Encode an AMSGrad variant of MPSNNOptimizerAdam object to a command buffer to perform out of place update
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
+ *  @param      maximumVelocityVectors                     An array MPSVector object which specifies the maximum velocity vectors which will
+ *                                                         be updated and overwritten. The index 0 corresponds to weights, index 1 corresponds to biases, array can be of
+ *                                                         size 1 in which case biases won't be updated. May be nil, if nil then normal Adam optimizer behaviour is followed.
+ *  @param      resultState                                A valid MPSCNNNormalizationGammaAndBetaState object which specifies the resultValues state which will
+ *                                                         be updated and overwritten.
+ *
+ *
+ *  @discussion The following operations would be applied
+ *              At update time:
+ *              t = t + 1
+ *              lr[t] = learningRate * sqrt(1 - beta2^t) / (1 - beta1^t)
+ *
+ *              m[t]     = beta1 * m[t-1] + (1 - beta1) * g
+ *              v[t]     = beta2 * v[t-1] + (1 - beta2) * (g ^ 2)
+ *              maxVel[t] = max(maxVel[t-1],v[t])
+ *              variable = variable - lr[t] * m[t] / (sqrt(maxVel[t]) + epsilon)
+ *
+ */
+
+-(void)             encodeToCommandBuffer: (__nonnull id<MTLCommandBuffer>) commandBuffer
+          batchNormalizationGradientState: (MPSCNNBatchNormalizationState* __nonnull) batchNormalizationGradientState
+            batchNormalizationSourceState: (MPSCNNBatchNormalizationState* __nonnull) batchNormalizationSourceState
+                     inputMomentumVectors: (nonnull NSArray<MPSVector *>*) inputMomentumVectors
+                     inputVelocityVectors: (nonnull NSArray<MPSVector *>*) inputVelocityVectors
+                   maximumVelocityVectors: (nullable NSArray<MPSVector *>*) maximumVelocityVectors
+                              resultState: (nonnull MPSCNNNormalizationGammaAndBetaState *) resultState
+MPS_AVAILABLE_STARTING(macos(10.15), ios(13.0), uikitformac(13.0), tvos(13.0))
+MPS_SWIFT_NAME(encode(commandBuffer:batchNormalizationGradientState:batchNormalizationSourceState:inputMomentumVectors:inputVelocityVectors:maximumVelocityVectors:resultState:));
+
+
 @end  /* MPSNNOptimizerAdam */
 
 
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSNNReduce.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSNNReduce.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSNNReduce.h	2018-09-15 03:38:50.000000000 -0400
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSNNReduce.h	2019-06-02 01:41:24.000000000 -0400
@@ -33,7 +33,7 @@
  *                   - Reduce column sum
  *                   - Reduce feature channels sum
  */
-MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), tvos(11.3))
+MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3))
 @interface  MPSNNReduceUnary : MPSCNNKernel
 
 /*! @property   clipRectSource
@@ -58,7 +58,7 @@
  *  @class      MPSNNReduceRowMin
  *  @discussion The MPSNNReduceRowMin performs a reduction operation returning the mininmum value for each row of an image
  */
-MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), tvos(11.3))
+MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3))
 @interface  MPSNNReduceRowMin : MPSNNReduceUnary
 
 /*!
@@ -69,6 +69,15 @@
 
 -(nonnull instancetype) initWithDevice: (nonnull id <MTLDevice>) device     NS_DESIGNATED_INITIALIZER;
 
+/*! @abstract NSSecureCoding compatability
+ *  @discussion See @ref MPSKernel#initWithCoder.
+ *  @param      aDecoder    The NSCoder subclass with your serialized MPSCNNPooling
+ *  @param      device      The MTLDevice on which to make the MPSCNNPooling
+ *  @return     A new MPSNNReduceRowMin object, or nil if failure.
+ */
+-(nullable instancetype) initWithCoder: (NSCoder * __nonnull)aDecoder
+                                device: (nonnull id <MTLDevice>) device NS_DESIGNATED_INITIALIZER;
+
 @end  /* MPSNNReduceRowMin */
 
 
@@ -76,7 +85,7 @@
  *  @class      MPSNNReduceColumnMin
  *  @discussion The MPSNNReduceColumnMin performs a reduction operation returning the mininmum value for each column of an image
  */
-MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), tvos(11.3))
+MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3))
 @interface  MPSNNReduceColumnMin : MPSNNReduceUnary
 
 /*!
@@ -87,13 +96,22 @@
 
 -(nonnull instancetype) initWithDevice: (nonnull id <MTLDevice>) device     NS_DESIGNATED_INITIALIZER;
 
+/*! @abstract NSSecureCoding compatability
+ *  @discussion See @ref MPSKernel#initWithCoder.
+ *  @param      aDecoder    The NSCoder subclass with your serialized MPSCNNPooling
+ *  @param      device      The MTLDevice on which to make the MPSCNNPooling
+ *  @return     A new MPSNNReduceColumnMin object, or nil if failure.
+ */
+-(nullable instancetype) initWithCoder: (NSCoder * __nonnull)aDecoder
+                                device: (nonnull id <MTLDevice>) device NS_DESIGNATED_INITIALIZER;
+
 @end  /* MPSNNReduceColumnMin */
 
 /*!
  *  @class      MPSNNReduceFeatureChannelsMin
  *  @discussion The MPSNNReduceFeatureChannelsMin performs a reduction operation returning the mininmum value for feature channels of an image
  */
-MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), tvos(11.3))
+MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3))
 @interface  MPSNNReduceFeatureChannelsMin : MPSNNReduceUnary
 
 /*!
@@ -104,6 +122,15 @@
 
 -(nonnull instancetype) initWithDevice: (nonnull id <MTLDevice>) device     NS_DESIGNATED_INITIALIZER;
 
+/*! @abstract NSSecureCoding compatability
+ *  @discussion See @ref MPSKernel#initWithCoder.
+ *  @param      aDecoder    The NSCoder subclass with your serialized MPSCNNPooling
+ *  @param      device      The MTLDevice on which to make the MPSCNNPooling
+ *  @return     A new MPSNNReduceFeatureChannelsMin object, or nil if failure.
+ */
+-(nullable instancetype) initWithCoder: (NSCoder * __nonnull)aDecoder
+                                device: (nonnull id <MTLDevice>) device NS_DESIGNATED_INITIALIZER;
+
 @end  /* MPSNNReduceFeatureChannelsMin */
 
 /*!
@@ -111,7 +138,7 @@
  *  @discussion The MPSNNReduceFeatureChannelsArgumentMin returns the argument index that is the
  *              location of the minimum value for feature channels of an image
  */
-MPS_CLASS_AVAILABLE_STARTING(macos(10.14), ios(12.0), tvos(12.0))
+MPS_CLASS_AVAILABLE_STARTING(macos(10.14), ios(12.0), uikitformac(13.0), tvos(12.0))
 @interface  MPSNNReduceFeatureChannelsArgumentMin : MPSNNReduceUnary
 
 /*!
@@ -122,6 +149,15 @@
 
 -(nonnull instancetype) initWithDevice: (nonnull id <MTLDevice>) device     NS_DESIGNATED_INITIALIZER;
 
+/*! @abstract NSSecureCoding compatability
+ *  @discussion See @ref MPSKernel#initWithCoder.
+ *  @param      aDecoder    The NSCoder subclass with your serialized MPSCNNPooling
+ *  @param      device      The MTLDevice on which to make the MPSCNNPooling
+ *  @return     A new MPSNNReduceFeatureChannelsArgumentMin object, or nil if failure.
+ */
+-(nullable instancetype) initWithCoder: (NSCoder * __nonnull)aDecoder
+                                device: (nonnull id <MTLDevice>) device NS_DESIGNATED_INITIALIZER;
+
 @end  /* MPSNNReduceFeatureChannelsArgumentMin */
 
 
@@ -129,7 +165,7 @@
  *  @class      MPSNNReduceRowMax
  *  @discussion The MPSNNReduceRowMax performs a reduction operation returning the maximum value for each row of an image
  */
-MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), tvos(11.3))
+MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3))
 @interface  MPSNNReduceRowMax : MPSNNReduceUnary
 
 /*!
@@ -140,13 +176,22 @@
 
 -(nonnull instancetype) initWithDevice: (nonnull id <MTLDevice>) device     NS_DESIGNATED_INITIALIZER;
 
+/*! @abstract NSSecureCoding compatability
+ *  @discussion See @ref MPSKernel#initWithCoder.
+ *  @param      aDecoder    The NSCoder subclass with your serialized MPSCNNPooling
+ *  @param      device      The MTLDevice on which to make the MPSCNNPooling
+ *  @return     A new MPSNNReduceRowMax object, or nil if failure.
+ */
+-(nullable instancetype) initWithCoder: (NSCoder * __nonnull)aDecoder
+                                device: (nonnull id <MTLDevice>) device NS_DESIGNATED_INITIALIZER;
+
 @end  /* MPSNNReducenRowMax */
 
 /*!
  *  @class      MPSNNReduceColumnMax
  *  @discussion The MPSNNReduceColumnMax performs a reduction operation returning the maximum value for each column of an image
  */
-MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), tvos(11.3))
+MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3))
 @interface  MPSNNReduceColumnMax : MPSNNReduceUnary
 
 /*!
@@ -157,13 +202,22 @@
 
 -(nonnull instancetype) initWithDevice: (nonnull id <MTLDevice>) device     NS_DESIGNATED_INITIALIZER;
 
+/*! @abstract NSSecureCoding compatability
+ *  @discussion See @ref MPSKernel#initWithCoder.
+ *  @param      aDecoder    The NSCoder subclass with your serialized MPSCNNPooling
+ *  @param      device      The MTLDevice on which to make the MPSCNNPooling
+ *  @return     A new MPSNNReduceColumnMax object, or nil if failure.
+ */
+-(nullable instancetype) initWithCoder: (NSCoder * __nonnull)aDecoder
+                                device: (nonnull id <MTLDevice>) device NS_DESIGNATED_INITIALIZER;
+
 @end  /* MPSNNReduceColumnMax */
 
 /*!
  *  @class      MPSNNReduceFeatureChannelsMax
  *  @discussion The MPSNNReduceFeatureChannelsMax performs a reduction operation returning the maximum value for feature channels of an image
  */
-MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), tvos(11.3))
+MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3))
 @interface  MPSNNReduceFeatureChannelsMax : MPSNNReduceUnary
 
 /*!
@@ -174,6 +228,15 @@
 
 -(nonnull instancetype) initWithDevice: (nonnull id <MTLDevice>) device     NS_DESIGNATED_INITIALIZER;
 
+/*! @abstract NSSecureCoding compatability
+ *  @discussion See @ref MPSKernel#initWithCoder.
+ *  @param      aDecoder    The NSCoder subclass with your serialized MPSCNNPooling
+ *  @param      device      The MTLDevice on which to make the MPSCNNPooling
+ *  @return     A new MPSNNReduceFeatureChannelsMax object, or nil if failure.
+ */
+-(nullable instancetype) initWithCoder: (NSCoder * __nonnull)aDecoder
+                                device: (nonnull id <MTLDevice>) device NS_DESIGNATED_INITIALIZER;
+
 @end  /* MPSNNReduceFeatureChannelsMax */
 
 /*!
@@ -181,7 +244,7 @@
  *  @discussion The MPSNNReduceFeatureChannelsArgumentMax performs returns the argument index that is the
  *              location of the maximum value for feature channels of an image
  */
-MPS_CLASS_AVAILABLE_STARTING(macos(10.14), ios(12.0), tvos(12.0))
+MPS_CLASS_AVAILABLE_STARTING(macos(10.14), ios(12.0), uikitformac(13.0), tvos(12.0))
 @interface  MPSNNReduceFeatureChannelsArgumentMax : MPSNNReduceUnary
 
 /*!
@@ -192,6 +255,15 @@
 
 -(nonnull instancetype) initWithDevice: (nonnull id <MTLDevice>) device     NS_DESIGNATED_INITIALIZER;
 
+/*! @abstract NSSecureCoding compatability
+ *  @discussion See @ref MPSKernel#initWithCoder.
+ *  @param      aDecoder    The NSCoder subclass with your serialized MPSCNNPooling
+ *  @param      device      The MTLDevice on which to make the MPSCNNPooling
+ *  @return     A new MPSNNReduceFeatureChannelsArgumentMax object, or nil if failure.
+ */
+-(nullable instancetype) initWithCoder: (NSCoder * __nonnull)aDecoder
+                                device: (nonnull id <MTLDevice>) device NS_DESIGNATED_INITIALIZER;
+
 @end  /* MPSNNReduceFeatureChannelsArgumentMax */
     
 
@@ -199,7 +271,7 @@
  *  @class      MPSNNReduceRowMean
  *  @discussion The MPSNNReduceRowMean performs a reduction operation returning the mean value for each row of an image
  */
-MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), tvos(11.3))
+MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3))
 @interface  MPSNNReduceRowMean : MPSNNReduceUnary
 
 /*!
@@ -210,13 +282,22 @@
 
 -(nonnull instancetype) initWithDevice: (nonnull id <MTLDevice>) device     NS_DESIGNATED_INITIALIZER;
 
+/*! @abstract NSSecureCoding compatability
+ *  @discussion See @ref MPSKernel#initWithCoder.
+ *  @param      aDecoder    The NSCoder subclass with your serialized MPSCNNPooling
+ *  @param      device      The MTLDevice on which to make the MPSCNNPooling
+ *  @return     A new MPSNNReduceRowMean object, or nil if failure.
+ */
+-(nullable instancetype) initWithCoder: (NSCoder * __nonnull)aDecoder
+                                device: (nonnull id <MTLDevice>) device NS_DESIGNATED_INITIALIZER;
+
 @end  /* MPSNNReduceRowMean */
 
 /*!
  *  @class      MPSNNReduceColumnMean
  *  @discussion The MPSNNReduceColumnMean performs a reduction operation returning the mean value for each column of an image
  */
-MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), tvos(11.3))
+MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3))
 @interface  MPSNNReduceColumnMean : MPSNNReduceUnary
 
 /*!
@@ -227,13 +308,22 @@
 
 -(nonnull instancetype) initWithDevice: (nonnull id <MTLDevice>) device     NS_DESIGNATED_INITIALIZER;
 
+/*! @abstract NSSecureCoding compatability
+ *  @discussion See @ref MPSKernel#initWithCoder.
+ *  @param      aDecoder    The NSCoder subclass with your serialized MPSCNNPooling
+ *  @param      device      The MTLDevice on which to make the MPSCNNPooling
+ *  @return     A new MPSNNReduceColumnMean object, or nil if failure.
+ */
+-(nullable instancetype) initWithCoder: (NSCoder * __nonnull)aDecoder
+                                device: (nonnull id <MTLDevice>) device NS_DESIGNATED_INITIALIZER;
+
 @end  /* MPSNNReduceColumnMean */
 
 /*!
  *  @class      MPSNNReduceFeatureChannelsMean
  *  @discussion The MPSNNReduceFeatureChannelsMean performs a reduction operation returning the mean value for each column of an image
  */
-MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), tvos(11.3))
+MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3))
 @interface  MPSNNReduceFeatureChannelsMean : MPSNNReduceUnary
 
 /*!
@@ -244,13 +334,22 @@
 
 -(nonnull instancetype) initWithDevice: (nonnull id <MTLDevice>) device     NS_DESIGNATED_INITIALIZER;
 
+/*! @abstract NSSecureCoding compatability
+ *  @discussion See @ref MPSKernel#initWithCoder.
+ *  @param      aDecoder    The NSCoder subclass with your serialized MPSCNNPooling
+ *  @param      device      The MTLDevice on which to make the MPSCNNPooling
+ *  @return     A new MPSNNReduceFeatureChannelsMean object, or nil if failure.
+ */
+-(nullable instancetype) initWithCoder: (NSCoder * __nonnull)aDecoder
+                                device: (nonnull id <MTLDevice>) device NS_DESIGNATED_INITIALIZER;
+
 @end  /* MPSNNReduceFeatureChannelsMean */
 
 /*!
  *  @class      MPSNNReduceRowSum
  *  @discussion The MPSNNReduceRowSum performs a reduction operation returning the sum for each row of an image
  */
-MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), tvos(11.3))
+MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3))
 @interface  MPSNNReduceRowSum : MPSNNReduceUnary
 
 /*!
@@ -261,13 +360,22 @@
 
 -(nonnull instancetype) initWithDevice: (nonnull id <MTLDevice>) device     NS_DESIGNATED_INITIALIZER;
 
+/*! @abstract NSSecureCoding compatability
+ *  @discussion See @ref MPSKernel#initWithCoder.
+ *  @param      aDecoder    The NSCoder subclass with your serialized MPSCNNPooling
+ *  @param      device      The MTLDevice on which to make the MPSCNNPooling
+ *  @return     A new MPSNNReduceRowSum object, or nil if failure.
+ */
+-(nullable instancetype) initWithCoder: (NSCoder * __nonnull)aDecoder
+                                device: (nonnull id <MTLDevice>) device NS_DESIGNATED_INITIALIZER;
+
 @end  /* MPSNNReduceRowSum */
 
 /*!
  *  @class      MPSNNReduceColumnSum
  *  @discussion The MPSNNReduceColumnSum performs a reduction operation returning the sum for each column of an image
  */
-MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), tvos(11.3))
+MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3))
 @interface  MPSNNReduceColumnSum : MPSNNReduceUnary
 
 /*!
@@ -278,6 +386,15 @@
 
 -(nonnull instancetype) initWithDevice: (nonnull id <MTLDevice>) device     NS_DESIGNATED_INITIALIZER;
 
+/*! @abstract NSSecureCoding compatability
+ *  @discussion See @ref MPSKernel#initWithCoder.
+ *  @param      aDecoder    The NSCoder subclass with your serialized MPSCNNPooling
+ *  @param      device      The MTLDevice on which to make the MPSCNNPooling
+ *  @return     A new MPSNNReduceColumnSum object, or nil if failure.
+ */
+-(nullable instancetype) initWithCoder: (NSCoder * __nonnull)aDecoder
+                                device: (nonnull id <MTLDevice>) device NS_DESIGNATED_INITIALIZER;
+
 @end  /* MPSNNReduceColumnSum */
 
 
@@ -285,7 +402,7 @@
  *  @class      MPSNNReduceFeatureChannelsSum
  *  @discussion The MPSNNReduceFeatureChannelsSum performs a reduction operation returning the sum for each column of an image
  */
-MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), tvos(11.3))
+MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3))
 @interface  MPSNNReduceFeatureChannelsSum : MPSNNReduceUnary
 
 /*! @property   weight
@@ -303,6 +420,15 @@
 
 -(nonnull instancetype) initWithDevice: (nonnull id <MTLDevice>) device     NS_DESIGNATED_INITIALIZER;
 
+/*! @abstract NSSecureCoding compatability
+ *  @discussion See @ref MPSKernel#initWithCoder.
+ *  @param      aDecoder    The NSCoder subclass with your serialized MPSCNNPooling
+ *  @param      device      The MTLDevice on which to make the MPSCNNPooling
+ *  @return     A new MPSNNReduceFeatureChannelsSum object, or nil if failure.
+ */
+-(nullable instancetype) initWithCoder: (NSCoder * __nonnull)aDecoder
+                                device: (nonnull id <MTLDevice>) device NS_DESIGNATED_INITIALIZER;
+
 @end  /* MPSNNReduceFeatureChannelsSum */
 
 
@@ -315,7 +441,7 @@
  *              The reduction operations supported are:
  *                   - Reduce feature channels mean
  */
-MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), tvos(11.3))
+MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3))
 @interface  MPSNNReduceBinary : MPSCNNBinaryKernel
 
 /*!
@@ -352,7 +478,7 @@
 @end  /* MPSNNReduceBinary */
 
 
-MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), tvos(11.3))
+MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3))
 @interface  MPSNNReduceFeatureChannelsAndWeightsMean : MPSNNReduceBinary
 
 /*!
@@ -362,9 +488,18 @@
  */
 -(nonnull instancetype) initWithDevice: (nonnull id <MTLDevice>) device     NS_DESIGNATED_INITIALIZER;
 
+/*! @abstract NSSecureCoding compatability
+ *  @discussion See @ref MPSKernel#initWithCoder.
+ *  @param      aDecoder    The NSCoder subclass with your serialized MPSCNNPooling
+ *  @param      device      The MTLDevice on which to make the MPSCNNPooling
+ *  @return     A new MPSCNNPooling object, or nil if failure.
+ */
+-(nullable instancetype) initWithCoder: (NSCoder * __nonnull)aDecoder
+                                device: (nonnull id <MTLDevice>) device NS_DESIGNATED_INITIALIZER;
+
 @end  /* MPSNNReduceFeatureChannelsAndWeightsMean */
 
-MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), tvos(11.3))
+MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3))
 @interface  MPSNNReduceFeatureChannelsAndWeightsSum : MPSNNReduceBinary
 
 /*!
@@ -391,7 +526,94 @@
 -(nonnull instancetype) initWithDevice: (nonnull id <MTLDevice>) device
                   doWeightedSumByNonZeroWeights: (bool)doWeightedSumByNonZeroWeights NS_DESIGNATED_INITIALIZER;
 
+/*! @abstract NSSecureCoding compatability
+ *  @discussion See @ref MPSKernel#initWithCoder.
+ *  @param      aDecoder    The NSCoder subclass with your serialized MPSCNNPooling
+ *  @param      device      The MTLDevice on which to make the MPSCNNPooling
+ *  @return     A new MPSCNNPooling object, or nil if failure.
+ */
+-(nullable instancetype) initWithCoder: (NSCoder * __nonnull)aDecoder
+                                device: (nonnull id <MTLDevice>) device NS_DESIGNATED_INITIALIZER;
+
 @end  /* MPSNNReduceFeatureChannelsAndWeightsSum */
+    
+/*!
+ *  @class      MPSNNLocalCorrelation
+ *  @discussion The MPSNNLocalCorrelation filter computes the correlation between two images locally with a
+ *              varying offset on x-y plane between the two source images (controlled by the window and
+ *              stride properties) and the end result is summed over the feature channels. The results are
+ *              stored in the different feature channels of the destination image, ordered such that the offset
+ *              in the x direction is the faster running index.
+ *
+ *              Given two images A and B, the output image has (2*windowInX + 1)*(2*windowInY + 1)
+ *              feature channels, with each feature channel computed as:
+ *                                  O(x, y, f(m, n)) = sum_z{A(x, y, z) * B(x + M[m], y + N[n], z)}
+ *              where m runs from {0, 1, ... , (2*windowInX)}, n runs from {0, 1, ... , (2*windowInY)},
+ *              f(m, n) = n * (2*windowInY + 1) + m,
+ *              M = {-windowInX*strideInX, (-windowInX + 1)*strideInX,  ... 0 ... , (windowInX - 1)*strideInX, windowInX*strideInX},
+ *              N = {-windowInY*strideInY, (-windowInY + 1)*strideInY,  ... 0 ... , (windowInY - 1)*strideInY, windowInX*strideInY}
+ */
+MPS_CLASS_AVAILABLE_STARTING(macos(10.15.0), ios(13.0), uikitformac(13.0), tvos(13.0))
+@interface MPSNNLocalCorrelation : MPSNNReduceBinary
+
+/*!
+ *  @abstract   Specifies a symmetric window around 0 for offsetting the secondary source in the x dimension.
+ *  @discussion The default value for windowInX is 0.
+ */
+@property (readwrite, nonatomic) NSUInteger windowInX;
+
+/*!
+ *  @abstract   Specifies a symmetric window around 0 for offsetting the secondary source in the y dimension.
+ *  @discussion The default value for windowInY is 0.
+ */
+@property (readwrite, nonatomic) NSUInteger windowInY;
+
+/*!
+ *  @abstract   Specifies the stride for the offset in the x dimension.
+ *  @discussion strideInX must be > 0. The default value for strideInX is 1.
+ */
+@property (readwrite, nonatomic) NSUInteger strideInX;
+
+/*!
+ *  @abstract   Specifies the stride for the offset in the y dimension.
+ *  @discussion strideInY must be > 0. The default value for strideInY is 1.
+ */
+@property (readwrite, nonatomic) NSUInteger strideInY;
+
+/*!
+ *  @abstract  Initialize the MPSNNLocalCorrelation filter with default property values.
+ *  @param     device            The device the filter will run on
+ *  @return    A valid MPSNNReduceLocalCorrelation object or nil, if failure.
+ */
+-(nonnull instancetype) initWithDevice: (nonnull id <MTLDevice>) device;
+
+/*!
+ *  @abstract Specifies information to apply the local correlation operation on an image.
+ *  @param    device                The device the filter will run on
+ *  @param    windowInX             Specifies a symmetric window around 0 for offsetting
+ *                                  the secondary source in the x dimension.
+ *  @param    windowInY             Specifies a symmetric window around 0 for offsetting
+ *                                  the secondary source in the y dimension.
+ *  @param    strideInX             Specifies the stride for the offset in the x dimension.
+ *  @param    strideInY             Specifies the stride for the offset in the y dimension.
+ *  @return   A valid MPSNNReduceLocalCorrelation object or nil, if failure.
+ */
+-(nonnull instancetype) initWithDevice: (nonnull id <MTLDevice>) device
+                             windowInX: (NSUInteger) windowInX
+                             windowInY: (NSUInteger) windowInY
+                             strideInX: (NSUInteger) strideInX
+                             strideInY: (NSUInteger) strideInY NS_DESIGNATED_INITIALIZER;
+
+/*! @abstract NSSecureCoding compatability
+ *  @discussion See @ref MPSKernel#initWithCoder.
+ *  @param      aDecoder    The NSCoder subclass with your serialized MPSCNNPooling
+ *  @param      device      The MTLDevice on which to make the MPSCNNPooling
+ *  @return     A new MPSCNNPooling object, or nil if failure.
+ */
+-(nullable instancetype) initWithCoder: (NSCoder * __nonnull)aDecoder
+                                device: (nonnull id <MTLDevice>) device NS_DESIGNATED_INITIALIZER;
+
+@end  /* MPSNNLocalCorrelation */
 
 #ifdef __cplusplus
 }
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSNNReshape.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSNNReshape.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSNNReshape.h	2018-09-15 03:38:50.000000000 -0400
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSNNReshape.h	2019-06-01 16:44:17.000000000 -0400
@@ -23,7 +23,7 @@
  *
  */
 
-MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), tvos(11.3))
+MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3))
 @interface MPSNNReshape : MPSCNNKernel
 
 /*!
@@ -150,7 +150,7 @@
  *
  */
 
-MPS_CLASS_AVAILABLE_STARTING(macos(10.14.1), ios(12.1), tvos(12.1))
+MPS_CLASS_AVAILABLE_STARTING(macos(10.14.1), ios(12.1), uikitformac(13.0), tvos(12.1))
 @interface MPSNNPad : MPSCNNKernel
 
 /*! @property   paddingSizeBefore
@@ -304,7 +304,7 @@
  *              NOTE: In case the forward pass defined a slice operation in feature channels then
  *              the channels not read in the forward pass will be filled with zeros in the gradient pass.
  */
-MPS_CLASS_AVAILABLE_STARTING( macos(10.14.1), ios(12.1), tvos(12.1))
+MPS_CLASS_AVAILABLE_STARTING( macos(10.14.1), ios(12.1), uikitformac(13.0), tvos(12.1))
 @interface MPSNNPadGradient : MPSCNNGradientKernel
 
 
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSNNResize.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSNNResize.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSNNResize.h	2018-10-16 01:39:16.000000000 -0400
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSNNResize.h	2019-06-02 01:41:24.000000000 -0400
@@ -26,7 +26,7 @@
  *              The number of output feature channels remains the same as the number of input feature
  *              channels.
  */
-MPS_CLASS_AVAILABLE_STARTING(macos(10.14), ios(12.0), tvos(12.0))
+MPS_CLASS_AVAILABLE_STARTING(macos(10.14), ios(12.0), uikitformac(13.0), tvos(12.0))
 @interface MPSNNResizeBilinear : MPSCNNKernel
 
 /*! @property   resizeWidth
@@ -89,7 +89,7 @@
  *              The number of output feature channels remains the same as the number of input feature
  *              channels.
  */
-MPS_CLASS_AVAILABLE_STARTING(macos(10.14), ios(12.0), tvos(12.0))
+MPS_CLASS_AVAILABLE_STARTING(macos(10.14), ios(12.0), uikitformac(13.0), tvos(12.0))
 @interface MPSNNCropAndResizeBilinear : MPSCNNKernel
 
 /*! @property   resizeWidth
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSNNSlice.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSNNSlice.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSNNSlice.h	2018-10-16 01:39:16.000000000 -0400
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSNNSlice.h	2019-06-02 01:41:23.000000000 -0400
@@ -34,7 +34,7 @@
  *                   https://www.tensorflow.org/api_docs/python/tf/slice
  */
 
-MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), tvos(11.3))
+MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3))
 @interface MPSNNSlice : MPSCNNKernel
 
 /*!
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSNeuralNetwork.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSNeuralNetwork.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSNeuralNetwork.h	2018-10-16 01:39:16.000000000 -0400
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSNeuralNetwork.h	2019-06-02 01:37:57.000000000 -0400
@@ -16,9 +16,11 @@
 #import <MPSNeuralNetwork/MPSCNNUpsampling.h>
 #import <MPSNeuralNetwork/MPSCNNBatchNormalization.h>
 #import <MPSNeuralNetwork/MPSCNNInstanceNormalization.h>
+#import <MPSNeuralNetwork/MPSCNNGroupNormalization.h>
 #import <MPSNeuralNetwork/MPSCNNDropout.h>
 #import <MPSNeuralNetwork/MPSRNNLayer.h>
 #import <MPSNeuralNetwork/MPSMatrixLayer.h>
+#import <MPSNeuralNetwork/MPSNNGridSample.h>
 #import <MPSNeuralNetwork/MPSNNOptimizers.h>
 #import <MPSNeuralNetwork/MPSNNReduce.h>
 #import <MPSNeuralNetwork/MPSNNReshape.h>
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSNeuralNetworkTypes.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSNeuralNetworkTypes.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSNeuralNetworkTypes.h	2018-09-15 03:38:50.000000000 -0400
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSNeuralNetworkTypes.h	2019-06-01 16:49:33.000000000 -0400
@@ -33,7 +33,7 @@
 #endif
 {
     /*! Use default options */
-    MPSCNNConvolutionFlagsNone      MPS_ENUM_AVAILABLE_STARTING_BUT_DEPRECATED( "Use the Convolution -init method with a MPSCNNConvolutionDataSource instead.", ios(10.0, 11.0), tvos(10.0, 11.0)) MPS_SWIFT_NAME(none)  = 0,
+    MPSCNNConvolutionFlagsNone      MPS_ENUM_AVAILABLE_STARTING_BUT_DEPRECATED( "Use the Convolution -init method with a MPSCNNConvolutionDataSource instead.", ios(10.0, 11.0), tvos(10.0, 11.0))  MPS_UNAVAILABLE(uikitformac) MPS_SWIFT_NAME(none)  = 0,
 }
 #if defined(DOXYGEN)
     MPSCNNConvolutionFlags
@@ -53,9 +53,9 @@
 #endif
 {
     /*! Use default in binary convolution options */
-    MPSCNNBinaryConvolutionFlagsNone            MPS_ENUM_AVAILABLE_STARTING( macos(10.13), ios(11.0), tvos(11.0))  MPS_SWIFT_NAME(none)  = 0,
+    MPSCNNBinaryConvolutionFlagsNone            MPS_ENUM_AVAILABLE_STARTING( macos(10.13), ios(11.0), uikitformac(13.0), tvos(11.0))  MPS_SWIFT_NAME(none)  = 0,
     /*! Scale the binary convolution operation using the beta-image option as detailed in MPSCNNBinaryConvolution */
-    MPSCNNBinaryConvolutionFlagsUseBetaScaling  MPS_ENUM_AVAILABLE_STARTING( macos(10.13), ios(11.0), tvos(11.0))   = 1 << 0,
+    MPSCNNBinaryConvolutionFlagsUseBetaScaling  MPS_ENUM_AVAILABLE_STARTING( macos(10.13), ios(11.0), uikitformac(13.0), tvos(11.0))   = 1 << 0,
 }
 #if defined(DOXYGEN)
     MPSCNNBinaryConvolutionFlags
@@ -73,11 +73,11 @@
 #endif
 {
     /*! Otherwise a normal convolution operation, except that the weights are binary values */
-    MPSCNNBinaryConvolutionTypeBinaryWeights    MPS_ENUM_AVAILABLE_STARTING( macos(10.13), ios(11.0), tvos(11.0))  MPS_SWIFT_NAME(binaryWeights)  = 0,
+    MPSCNNBinaryConvolutionTypeBinaryWeights    MPS_ENUM_AVAILABLE_STARTING( macos(10.13), ios(11.0), uikitformac(13.0), tvos(11.0))  MPS_SWIFT_NAME(binaryWeights)  = 0,
     /*! Use input image binarization and the XNOR-operation to perform the actual convolution - See MPSCNNBinaryConvolution for details  */
-    MPSCNNBinaryConvolutionTypeXNOR  MPS_ENUM_AVAILABLE_STARTING( macos(10.13), ios(11.0), tvos(11.0)),
+    MPSCNNBinaryConvolutionTypeXNOR  MPS_ENUM_AVAILABLE_STARTING( macos(10.13), ios(11.0), uikitformac(13.0), tvos(11.0)),
     /*! Use input image binarization and the AND-operation to perform the actual convolution - See MPSCNNBinaryConvolution for details */
-    MPSCNNBinaryConvolutionTypeAND  MPS_ENUM_AVAILABLE_STARTING( macos(10.13), ios(11.0), tvos(11.0)),
+    MPSCNNBinaryConvolutionTypeAND  MPS_ENUM_AVAILABLE_STARTING( macos(10.13), ios(11.0), uikitformac(13.0), tvos(11.0)),
 }
 #if defined(DOXYGEN)
     MPSCNNBinaryConvolutionType
@@ -111,10 +111,10 @@
 #endif
 {
     /*! Set accumulator type to half precision float. */
-    MPSNNConvolutionAccumulatorPrecisionOptionHalf        MPS_ENUM_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), tvos(11.3)) MPS_SWIFT_NAME(half) = 0U,
+    MPSNNConvolutionAccumulatorPrecisionOptionHalf        MPS_ENUM_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3)) MPS_SWIFT_NAME(half) = 0U,
         
     /*! Set accumulator type to single precision float. */
-    MPSNNConvolutionAccumulatorPrecisionOptionFloat        MPS_ENUM_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), tvos(11.3)) MPS_SWIFT_NAME(float)  = 1U << 0,
+    MPSNNConvolutionAccumulatorPrecisionOptionFloat        MPS_ENUM_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3)) MPS_SWIFT_NAME(float)  = 1U << 0,
         
 };
 
@@ -131,13 +131,13 @@
 #endif
 {
     /*! Do not train this node, for example in transfer learning */
-    MPSNNTrainingStyleUpdateDeviceNone  MPS_ENUM_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), tvos(11.3))  MPS_SWIFT_NAME(UpdateDeviceNone) = 0,
+    MPSNNTrainingStyleUpdateDeviceNone  MPS_ENUM_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3))  MPS_SWIFT_NAME(UpdateDeviceNone) = 0,
 
     /*! The weight update pass will be called in a command buffer completion callback, with a nil command buffer */
-    MPSNNTrainingStyleUpdateDeviceCPU   MPS_ENUM_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), tvos(11.3)) = 1,
+    MPSNNTrainingStyleUpdateDeviceCPU   MPS_ENUM_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3)) = 1,
 
     /*! The weight update pass will be called immediately after the gradient pass is encoded, with a nonnull command buffer */
-    MPSNNTrainingStyleUpdateDeviceGPU   MPS_ENUM_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), tvos(11.3)) = 2,
+    MPSNNTrainingStyleUpdateDeviceGPU   MPS_ENUM_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3)) = 2,
 }
 #if defined(DOXYGEN)
 MPSNNTrainingStyle
@@ -151,19 +151,19 @@
 #endif
     {
         /*! Default Settings */
-        MPSCNNBatchNormalizationFlagsDefault  MPS_ENUM_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), tvos(11.3))  MPS_SWIFT_NAME(Default) = 0,
+        MPSCNNBatchNormalizationFlagsDefault  MPS_ENUM_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3))  MPS_SWIFT_NAME(Default) = 0,
         
         /*! Statistics are calculated if another node consumes the gradient node (training). The data source is used otherwise. */
-        MPSCNNBatchNormalizationFlagsCalculateStatisticsAutomatic   MPS_ENUM_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), tvos(11.3)) MPS_SWIFT_NAME(CalculateStatisticsAutomatic) = MPSCNNBatchNormalizationFlagsDefault,
+        MPSCNNBatchNormalizationFlagsCalculateStatisticsAutomatic   MPS_ENUM_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3)) MPS_SWIFT_NAME(CalculateStatisticsAutomatic) = MPSCNNBatchNormalizationFlagsDefault,
 
         /*! Statistics are calculated always */
-        MPSCNNBatchNormalizationFlagsCalculateStatisticsAlways      MPS_ENUM_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), tvos(11.3)) = 1,
+        MPSCNNBatchNormalizationFlagsCalculateStatisticsAlways      MPS_ENUM_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3)) = 1,
 
         /*! Statistics are never calculated. Predefined values from the data source are used instead */
-        MPSCNNBatchNormalizationFlagsCalculateStatisticsNever       MPS_ENUM_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), tvos(11.3)) = 2,
+        MPSCNNBatchNormalizationFlagsCalculateStatisticsNever       MPS_ENUM_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3)) = 2,
 
         /*! Bits used for  MPSCNNBatchNormalizationFlagsCalculateStatistics*/
-        MPSCNNBatchNormalizationFlagsCalculateStatisticsMask        MPS_ENUM_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), tvos(11.3)) = 3,
+        MPSCNNBatchNormalizationFlagsCalculateStatisticsMask        MPS_ENUM_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3)) = 3,
     }
 #if defined(DOXYGEN)
     MPSCNNBatchNormalizationFlags
@@ -320,34 +320,34 @@
 #endif
     {
         // The first two bits describe how to position the region read within the source image
-        MPSNNPaddingMethodAlignCentered                  MPS_ENUM_AVAILABLE_STARTING( macos(10.13), ios(11.0), tvos(11.0)) MPS_SWIFT_NAME(centered)  = 0,    ///< Extra padding pixels are distributed as evenly as possible to all sides
-        MPSNNPaddingMethodAlignTopLeft                   MPS_ENUM_AVAILABLE_STARTING( macos(10.13), ios(11.0), tvos(11.0))  = 1,    ///< Extra padding pixels appear on top and left sides
-        MPSNNPaddingMethodAlignBottomRight               MPS_ENUM_AVAILABLE_STARTING( macos(10.13), ios(11.0), tvos(11.0))  = 2,    ///< Extra padding pixels appear on the bottom and right sides
-        MPSNNPaddingMethodAlign_reserved                 MPS_ENUM_AVAILABLE_STARTING( macos(10.13), ios(11.0), tvos(11.0))  = 3,    ///< Extra padding pixels are not defined.
+        MPSNNPaddingMethodAlignCentered                  MPS_ENUM_AVAILABLE_STARTING( macos(10.13), ios(11.0), uikitformac(13.0), tvos(11.0)) MPS_SWIFT_NAME(centered)  = 0,    ///< Extra padding pixels are distributed as evenly as possible to all sides
+        MPSNNPaddingMethodAlignTopLeft                   MPS_ENUM_AVAILABLE_STARTING( macos(10.13), ios(11.0), uikitformac(13.0), tvos(11.0))  = 1,    ///< Extra padding pixels appear on top and left sides
+        MPSNNPaddingMethodAlignBottomRight               MPS_ENUM_AVAILABLE_STARTING( macos(10.13), ios(11.0), uikitformac(13.0), tvos(11.0))  = 2,    ///< Extra padding pixels appear on the bottom and right sides
+        MPSNNPaddingMethodAlign_reserved                 MPS_ENUM_AVAILABLE_STARTING( macos(10.13), ios(11.0), uikitformac(13.0), tvos(11.0))  = 3,    ///< Extra padding pixels are not defined.
         MPSNNPaddingMethodAlignMask = MPSNNPaddingMethodAlign_reserved,
 
         
         // The next two bits describe which sides the extra padding goes in the case where the total amount of padding
         // in a dimension is not an even number and the alignment is centered. This typically happens when the filter window size is even.
-        MPSNNPaddingMethodAddRemainderToTopLeft          MPS_ENUM_AVAILABLE_STARTING( macos(10.13), ios(11.0), tvos(11.0)) MPS_SWIFT_NAME(topLeft) = 0UL << 2,     ///< Extra padding pixels are accumulated to top and left sides
-        MPSNNPaddingMethodAddRemainderToTopRight         MPS_ENUM_AVAILABLE_STARTING( macos(10.13), ios(11.0), tvos(11.0))  = 1UL << 2,
-        MPSNNPaddingMethodAddRemainderToBottomLeft       MPS_ENUM_AVAILABLE_STARTING( macos(10.13), ios(11.0), tvos(11.0))  = 2UL << 2,
-        MPSNNPaddingMethodAddRemainderToBottomRight      MPS_ENUM_AVAILABLE_STARTING( macos(10.13), ios(11.0), tvos(11.0))  = 3UL << 2,     ///< Extra padding pixels are accumulated to bottom and right sides
+        MPSNNPaddingMethodAddRemainderToTopLeft          MPS_ENUM_AVAILABLE_STARTING( macos(10.13), ios(11.0), uikitformac(13.0), tvos(11.0)) MPS_SWIFT_NAME(topLeft) = 0UL << 2,     ///< Extra padding pixels are accumulated to top and left sides
+        MPSNNPaddingMethodAddRemainderToTopRight         MPS_ENUM_AVAILABLE_STARTING( macos(10.13), ios(11.0), uikitformac(13.0), tvos(11.0))  = 1UL << 2,
+        MPSNNPaddingMethodAddRemainderToBottomLeft       MPS_ENUM_AVAILABLE_STARTING( macos(10.13), ios(11.0), uikitformac(13.0), tvos(11.0))  = 2UL << 2,
+        MPSNNPaddingMethodAddRemainderToBottomRight      MPS_ENUM_AVAILABLE_STARTING( macos(10.13), ios(11.0), uikitformac(13.0), tvos(11.0))  = 3UL << 2,     ///< Extra padding pixels are accumulated to bottom and right sides
         MPSNNPaddingMethodAddRemainderToMask = MPSNNPaddingMethodAddRemainderToBottomRight,
         
         // The next thirteen bits describe the size of the padding area
-        MPSNNPaddingMethodSizeValidOnly                 MPS_ENUM_AVAILABLE_STARTING( macos(10.13), ios(11.0), tvos(11.0)) MPS_SWIFT_NAME(validOnly) = 0,               ///< The result is the largest image for which *all* source pixels are valid for result pixels
-        MPSNNPaddingMethodSizeSame                      MPS_ENUM_AVAILABLE_STARTING( macos(10.13), ios(11.0), tvos(11.0))  = 1UL << 4,        ///< The result is the same size as the input image (before strides)
-        MPSNNPaddingMethodSizeFull                      MPS_ENUM_AVAILABLE_STARTING( macos(10.13), ios(11.0), tvos(11.0))  = 2UL << 4,        ///< The result is the largest image for which *any* source pixel is valid for result pixels
-        MPSNNPaddingMethodSize_reserved                 MPS_ENUM_AVAILABLE_STARTING( macos(10.13), ios(11.0), tvos(11.0))  = 3UL << 4,
-        MPSNNPaddingMethodCustomWhitelistForNodeFusion  MPS_ENUM_AVAILABLE_STARTING( macos(10.14), ios(12.0), tvos(12.0))  = (1UL << 13),   ///< By itself, MPSNNPaddingMethodCustom will inhibit automatic fusion between nodes producing and consuming the image described by the padding policy. MPSNNPaddingMethodCustomWhitelistForNodeFusion signals that the custom method is benign and fusion may go ahead.
-        MPSNNPaddingMethodCustom                        MPS_ENUM_AVAILABLE_STARTING( macos(10.13), ios(11.0), tvos(11.0))  = (1UL << 14),   ///< Use destinationImageDescriptorForSourceImages:sourceStates:forKernel:suggestedDescriptor: to calculate padding and offset.
-        MPSNNPaddingMethodSizeMask                      MPS_ENUM_AVAILABLE_STARTING( macos(10.13), ios(11.0), tvos(11.0))  = 0x7f0,
+        MPSNNPaddingMethodSizeValidOnly                 MPS_ENUM_AVAILABLE_STARTING( macos(10.13), ios(11.0), uikitformac(13.0), tvos(11.0)) MPS_SWIFT_NAME(validOnly) = 0,               ///< The result is the largest image for which *all* source pixels are valid for result pixels
+        MPSNNPaddingMethodSizeSame                      MPS_ENUM_AVAILABLE_STARTING( macos(10.13), ios(11.0), uikitformac(13.0), tvos(11.0))  = 1UL << 4,        ///< The result is the same size as the input image (before strides)
+        MPSNNPaddingMethodSizeFull                      MPS_ENUM_AVAILABLE_STARTING( macos(10.13), ios(11.0), uikitformac(13.0), tvos(11.0))  = 2UL << 4,        ///< The result is the largest image for which *any* source pixel is valid for result pixels
+        MPSNNPaddingMethodSize_reserved                 MPS_ENUM_AVAILABLE_STARTING( macos(10.13), ios(11.0), uikitformac(13.0), tvos(11.0))  = 3UL << 4,
+        MPSNNPaddingMethodCustomWhitelistForNodeFusion  MPS_ENUM_AVAILABLE_STARTING( macos(10.14), ios(12.0), uikitformac(13.0), tvos(12.0))  = (1UL << 13),   ///< By itself, MPSNNPaddingMethodCustom will inhibit automatic fusion between nodes producing and consuming the image described by the padding policy. MPSNNPaddingMethodCustomWhitelistForNodeFusion signals that the custom method is benign and fusion may go ahead.
+        MPSNNPaddingMethodCustom                        MPS_ENUM_AVAILABLE_STARTING( macos(10.13), ios(11.0), uikitformac(13.0), tvos(11.0))  = (1UL << 14),   ///< Use destinationImageDescriptorForSourceImages:sourceStates:forKernel:suggestedDescriptor: to calculate padding and offset.
+        MPSNNPaddingMethodSizeMask                      MPS_ENUM_AVAILABLE_STARTING( macos(10.13), ios(11.0), uikitformac(13.0), tvos(11.0))  = 0x7f0,
 
         /*! The caffe framework constrains the average pooling area to the limits of the padding area in cases
          * where a pixel would read beyond the padding area. Set this bit for Caffe emulation with average pooling.
          */
-        MPSNNPaddingMethodExcludeEdges     MPS_ENUM_AVAILABLE_STARTING( macos(10.13), ios(11.0), tvos(11.0))  = (1UL << 15),
+        MPSNNPaddingMethodExcludeEdges     MPS_ENUM_AVAILABLE_STARTING( macos(10.13), ios(11.0), uikitformac(13.0), tvos(11.0))  = (1UL << 15),
     }
 #if defined(DOXYGEN)
     MPSNNPaddingMethod
@@ -449,7 +449,7 @@
                                                             suggestedDescriptor: (MPSImageDescriptor * __nonnull) inDescriptor;
 
     /*! @abstract   Make a "inverted" padding policy suitable for a training gradient pass.  */
-    -(instancetype __nullable) inverse MPS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), tvos(11.3));
+    -(instancetype __nullable) inverse MPS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3));
 
 @end
 
@@ -457,7 +457,7 @@
  *  @discussion You are, of course, welcome to write your own class that conforms to
  *              The MPSNNPadding protocol and use that instead.
  */
-MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(11.0), tvos(11.0))
+MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(11.0), uikitformac(13.0), tvos(11.0))
 @interface MPSNNDefaultPadding : NSObject <MPSNNPadding>
 
 /*! @abstract   Fetch a well known object that implements a non-custom padding method
@@ -496,10 +496,10 @@
  *                       }
  *                  @endcode
  */
-+ (instancetype __nonnull) paddingForTensorflowAveragePooling MPS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), tvos(11.3));  // same size centering mode
++ (instancetype __nonnull) paddingForTensorflowAveragePooling MPS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3));  // same size centering mode
 
 /*! @abstract Typical pooling padding policy for valid only mode */
-+ (instancetype __nonnull) paddingForTensorflowAveragePoolingValidOnly  MPS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), tvos(11.3));
++ (instancetype __nonnull) paddingForTensorflowAveragePoolingValidOnly  MPS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3));
 
 /*! @abstract  Human readable description of what the padding policy does */
 -(NSString * __nonnull) label;
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSRNNLayer.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSRNNLayer.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSRNNLayer.h	2018-10-19 17:06:04.000000000 -0400
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSRNNLayer.h	2019-06-01 16:44:17.000000000 -0400
@@ -29,9 +29,9 @@
 #endif
 {
     /*! The input sequence is processed from index zero to array length minus one */
-    MPSRNNSequenceDirectionForward    MPS_ENUM_AVAILABLE_STARTING( macos(10.13), ios(11.0), tvos(11.0)) MPS_SWIFT_NAME(forward)  = 0,
+    MPSRNNSequenceDirectionForward    MPS_ENUM_AVAILABLE_STARTING( macos(10.13), ios(11.0), uikitformac(13.0), tvos(11.0)) MPS_SWIFT_NAME(forward)  = 0,
     /*! The input sequence is processed from index array length minus one to zero */
-    MPSRNNSequenceDirectionBackward  MPS_ENUM_AVAILABLE_STARTING( macos(10.13), ios(11.0), tvos(11.0)),
+    MPSRNNSequenceDirectionBackward  MPS_ENUM_AVAILABLE_STARTING( macos(10.13), ios(11.0), uikitformac(13.0), tvos(11.0)),
 }
 #if defined(DOXYGEN)
 MPSRNNSequenceDirection
@@ -49,11 +49,11 @@
 #endif
 {
     /*! The two sequences are kept separate */
-    MPSRNNBidirectionalCombineModeNone    MPS_ENUM_AVAILABLE_STARTING( macos(10.13), ios(11.0), tvos(11.0)) MPS_SWIFT_NAME(none)  = 0,
+    MPSRNNBidirectionalCombineModeNone    MPS_ENUM_AVAILABLE_STARTING( macos(10.13), ios(11.0), uikitformac(13.0), tvos(11.0)) MPS_SWIFT_NAME(none)  = 0,
     /*! The two sequences are summed together to form a single output */
-    MPSRNNBidirectionalCombineModeAdd  MPS_ENUM_AVAILABLE_STARTING( macos(10.13), ios(11.0), tvos(11.0)),
+    MPSRNNBidirectionalCombineModeAdd  MPS_ENUM_AVAILABLE_STARTING( macos(10.13), ios(11.0), uikitformac(13.0), tvos(11.0)),
     /*! The two sequences are concatenated together along the feature channels to form a single output */
-    MPSRNNBidirectionalCombineModeConcatenate  MPS_ENUM_AVAILABLE_STARTING( macos(10.13), ios(11.0), tvos(11.0)),
+    MPSRNNBidirectionalCombineModeConcatenate  MPS_ENUM_AVAILABLE_STARTING( macos(10.13), ios(11.0), uikitformac(13.0), tvos(11.0)),
 }
 #if defined(DOXYGEN)
 MPSRNNBidirectionalCombineMode
@@ -72,7 +72,7 @@
  *  @discussion The MPSRNNDescriptor specifies a Recursive neural network block/layer descriptor.
  *
  */
-MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(11.0), tvos(11.0))
+MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(11.0), uikitformac(13.0), tvos(11.0))
 @interface MPSRNNDescriptor : NSObject
 
 
@@ -157,7 +157,7 @@
  *
  *
  */
-MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(11.0), tvos(11.0))
+MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(11.0), uikitformac(13.0), tvos(11.0))
 @interface MPSRNNSingleGateDescriptor : MPSRNNDescriptor
 
 
@@ -182,7 +182,7 @@
  */
 +(nonnull instancetype) createRNNSingleGateDescriptorWithInputFeatureChannels: (NSUInteger) inputFeatureChannels
                                                         outputFeatureChannels: (NSUInteger) outputFeatureChannels
-MPS_AVAILABLE_STARTING(macos(10.13), ios(11.0), tvos(11.0) );
+MPS_AVAILABLE_STARTING(macos(10.13), ios(11.0), uikitformac(13.0), tvos(11.0) );
 
 @end    /* MPSRNNSingleGateDescriptor */
 
@@ -242,7 +242,7 @@
  *
  *
  */
-MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(11.0), tvos(11.0))
+MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(11.0), uikitformac(13.0), tvos(11.0))
 @interface MPSGRUDescriptor : MPSRNNDescriptor
 
 
@@ -317,7 +317,7 @@
  */
 +(nonnull instancetype) createGRUDescriptorWithInputFeatureChannels: (NSUInteger) inputFeatureChannels
                                               outputFeatureChannels: (NSUInteger) outputFeatureChannels
-MPS_AVAILABLE_STARTING(macos(10.13), ios(11.0), tvos(11.0) );
+MPS_AVAILABLE_STARTING(macos(10.13), ios(11.0), uikitformac(13.0), tvos(11.0) );
 
 @end    /* MPSGRUDescriptor */
 
@@ -382,7 +382,7 @@
  *
  *
  */
-MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(11.0), tvos(11.0))
+MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(11.0), uikitformac(13.0), tvos(11.0))
 @interface MPSLSTMDescriptor : MPSRNNDescriptor
 
 
@@ -517,7 +517,7 @@
  */
 +(nonnull instancetype) createLSTMDescriptorWithInputFeatureChannels: (NSUInteger) inputFeatureChannels
                                                outputFeatureChannels: (NSUInteger) outputFeatureChannels
-MPS_AVAILABLE_STARTING(macos(10.13), ios(11.0), tvos(11.0) );
+MPS_AVAILABLE_STARTING(macos(10.13), ios(11.0), uikitformac(13.0), tvos(11.0) );
 
 @end    /* MPSNNLSTMDescriptor */
 
@@ -531,7 +531,7 @@
  *  @discussion This class holds all the data that is passed from one sequence iteration of the image-based RNN layer (stack) to the next.
  */
 
-MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(11.0), tvos(11.0))
+MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(11.0), uikitformac(13.0), tvos(11.0))
 @interface  MPSRNNRecurrentImageState : MPSState
 
 /*!
@@ -575,7 +575,7 @@
  *              and ultimately combining the two result sequences as desired with auxiliary functions.
  *
  */
-MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(11.0), tvos(11.0))
+MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(11.0), uikitformac(13.0), tvos(11.0))
 @interface  MPSRNNImageInferenceLayer : MPSCNNKernel
 
 
@@ -631,7 +631,7 @@
 -(nonnull instancetype) initWithDevice: (nonnull id <MTLDevice>) device
                          rnnDescriptor: (nonnull const MPSRNNDescriptor*) rnnDescriptor
 NS_DESIGNATED_INITIALIZER
-MPS_AVAILABLE_STARTING(macos(10.13), ios(11.0), tvos(11.0));
+MPS_AVAILABLE_STARTING(macos(10.13), ios(11.0), uikitformac(13.0), tvos(11.0));
 
 /*!
  *  @abstract   Initializes a kernel that implements a stack of convolutional RNN layers
@@ -644,7 +644,7 @@
 -(nonnull instancetype) initWithDevice: (nonnull id <MTLDevice>) device
                         rnnDescriptors: (NSArray<const MPSRNNDescriptor*>  * __nonnull) rnnDescriptors
 NS_DESIGNATED_INITIALIZER
-MPS_AVAILABLE_STARTING(macos(10.13), ios(11.0), tvos(11.0));
+MPS_AVAILABLE_STARTING(macos(10.13), ios(11.0), uikitformac(13.0), tvos(11.0));
 
 
 /*
@@ -747,7 +747,7 @@
  */
 -(nullable instancetype) initWithCoder:(NSCoder * __nonnull)aDecoder
                                 device:(nonnull id <MTLDevice>) device NS_DESIGNATED_INITIALIZER
-MPS_AVAILABLE_STARTING(macos(10.13), ios(11.0), tvos(11.0));
+MPS_AVAILABLE_STARTING(macos(10.13), ios(11.0), uikitformac(13.0), tvos(11.0));
 
 
 /*!
@@ -775,7 +775,7 @@
  *  @dependency This depends on Metal.framework
  *  @discussion This class holds all the data that is passed from one sequence iteration of the matrix-based RNN layer to the next.
  */
-MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(11.0), tvos(11.0))
+MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(11.0), uikitformac(13.0), tvos(11.0))
 @interface  MPSRNNRecurrentMatrixState : MPSState
 /*!
  *  @abstract   Access the stored recurrent matrix data.
@@ -839,7 +839,7 @@
  *              the input vectors as rows, y is the matrix containing the output vectors as rows and W is the weight matrix.
  *
  */
-MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(11.0), tvos(11.0))
+MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(11.0), uikitformac(13.0), tvos(11.0))
 @interface  MPSRNNMatrixInferenceLayer : MPSKernel
 
 
@@ -893,7 +893,7 @@
 -(nonnull instancetype) initWithDevice: (nonnull id <MTLDevice>) device
                          rnnDescriptor: (nonnull const MPSRNNDescriptor*) rnnDescriptor
 NS_DESIGNATED_INITIALIZER
-MPS_AVAILABLE_STARTING(macos(10.13), ios(11.0), tvos(11.0));
+MPS_AVAILABLE_STARTING(macos(10.13), ios(11.0), uikitformac(13.0), tvos(11.0));
 
 /*!
  *  @abstract   Initializes a kernel that implements a stack of linear (fully connected) RNN layers
@@ -906,7 +906,7 @@
 -(nonnull instancetype) initWithDevice: (nonnull id <MTLDevice>) device
                         rnnDescriptors: (NSArray<const MPSRNNDescriptor*>  * __nonnull) rnnDescriptors
 NS_DESIGNATED_INITIALIZER
-MPS_AVAILABLE_STARTING(macos(10.13), ios(11.0), tvos(11.0));
+MPS_AVAILABLE_STARTING(macos(10.13), ios(11.0), uikitformac(13.0), tvos(11.0));
 
 
 /*
@@ -974,7 +974,7 @@
                      recurrentInputState:(MPSRNNRecurrentMatrixState * __nullable)recurrentInputState
                    recurrentOutputStates:(NSMutableArray<MPSRNNRecurrentMatrixState*>  * __nullable)recurrentOutputStates
 MPS_SWIFT_NAME( encodeSequence(commandBuffer:sourceMatrices:sourceOffsets:destinationMatrices:destinationOffsets:recurrentInputState:recurrentOutputStates:))
-MPS_AVAILABLE_STARTING(macos(10.14), ios(12.0), tvos(12.0));
+MPS_AVAILABLE_STARTING(macos(10.14), ios(12.0), uikitformac(13.0), tvos(12.0));
 
 
 -( void )  encodeSequenceToCommandBuffer:(nonnull id<MTLCommandBuffer>)commandBuffer
@@ -1026,7 +1026,7 @@
  */
 -(nullable instancetype) initWithCoder:(NSCoder * __nonnull)aDecoder
                                 device:(nonnull id <MTLDevice>) device NS_DESIGNATED_INITIALIZER
-MPS_AVAILABLE_STARTING(macos(10.13), ios(11.0), tvos(11.0));
+MPS_AVAILABLE_STARTING(macos(10.13), ios(11.0), uikitformac(13.0), tvos(11.0));
 
 
 /*!
@@ -1053,7 +1053,7 @@
  *  @discussion This class holds the data that is passed from the forward pass needed in the backward pass.
  *
  */
-MPS_CLASS_AVAILABLE_STARTING( macos(10.14), ios(12.0), tvos(12.0))
+MPS_CLASS_AVAILABLE_STARTING( macos(10.14), ios(12.0), uikitformac(13.0), tvos(12.0))
 @interface  MPSRNNMatrixTrainingState : MPSState
 @end
 
@@ -1071,44 +1071,44 @@
 typedef NS_ENUM(NSUInteger, MPSRNNMatrixId)
 #endif
 {
-    MPSRNNMatrixIdSingleGateInputWeights            MPS_ENUM_AVAILABLE_STARTING( macos(10.14), ios(12.0), tvos(12.0)) MPS_SWIFT_NAME(SingleGateInputWeights)  = 0,
-    MPSRNNMatrixIdSingleGateRecurrentWeights        MPS_ENUM_AVAILABLE_STARTING( macos(10.14), ios(12.0), tvos(12.0)),
-    MPSRNNMatrixIdSingleGateBiasTerms               MPS_ENUM_AVAILABLE_STARTING( macos(10.14), ios(12.0), tvos(12.0)),
-
-
-    MPSRNNMatrixIdLSTMInputGateInputWeights         MPS_ENUM_AVAILABLE_STARTING( macos(10.14), ios(12.0), tvos(12.0)),
-    MPSRNNMatrixIdLSTMInputGateRecurrentWeights     MPS_ENUM_AVAILABLE_STARTING( macos(10.14), ios(12.0), tvos(12.0)),
-    MPSRNNMatrixIdLSTMInputGateMemoryWeights        MPS_ENUM_AVAILABLE_STARTING( macos(10.14), ios(12.0), tvos(12.0)),
-    MPSRNNMatrixIdLSTMInputGateBiasTerms            MPS_ENUM_AVAILABLE_STARTING( macos(10.14), ios(12.0), tvos(12.0)),
-
-    MPSRNNMatrixIdLSTMForgetGateInputWeights         MPS_ENUM_AVAILABLE_STARTING( macos(10.14), ios(12.0), tvos(12.0)),
-    MPSRNNMatrixIdLSTMForgetGateRecurrentWeights     MPS_ENUM_AVAILABLE_STARTING( macos(10.14), ios(12.0), tvos(12.0)),
-    MPSRNNMatrixIdLSTMForgetGateMemoryWeights        MPS_ENUM_AVAILABLE_STARTING( macos(10.14), ios(12.0), tvos(12.0)),
-    MPSRNNMatrixIdLSTMForgetGateBiasTerms            MPS_ENUM_AVAILABLE_STARTING( macos(10.14), ios(12.0), tvos(12.0)),
-
-    MPSRNNMatrixIdLSTMMemoryGateInputWeights         MPS_ENUM_AVAILABLE_STARTING( macos(10.14), ios(12.0), tvos(12.0)),
-    MPSRNNMatrixIdLSTMMemoryGateRecurrentWeights     MPS_ENUM_AVAILABLE_STARTING( macos(10.14), ios(12.0), tvos(12.0)),
-    MPSRNNMatrixIdLSTMMemoryGateMemoryWeights        MPS_ENUM_AVAILABLE_STARTING( macos(10.14), ios(12.0), tvos(12.0)),
-    MPSRNNMatrixIdLSTMMemoryGateBiasTerms            MPS_ENUM_AVAILABLE_STARTING( macos(10.14), ios(12.0), tvos(12.0)),
-
-    MPSRNNMatrixIdLSTMOutputGateInputWeights         MPS_ENUM_AVAILABLE_STARTING( macos(10.14), ios(12.0), tvos(12.0)),
-    MPSRNNMatrixIdLSTMOutputGateRecurrentWeights     MPS_ENUM_AVAILABLE_STARTING( macos(10.14), ios(12.0), tvos(12.0)),
-    MPSRNNMatrixIdLSTMOutputGateMemoryWeights        MPS_ENUM_AVAILABLE_STARTING( macos(10.14), ios(12.0), tvos(12.0)),
-    MPSRNNMatrixIdLSTMOutputGateBiasTerms            MPS_ENUM_AVAILABLE_STARTING( macos(10.14), ios(12.0), tvos(12.0)),
-
-
-    MPSRNNMatrixIdGRUInputGateInputWeights            MPS_ENUM_AVAILABLE_STARTING( macos(10.14), ios(12.0), tvos(12.0)),
-    MPSRNNMatrixIdGRUInputGateRecurrentWeights        MPS_ENUM_AVAILABLE_STARTING( macos(10.14), ios(12.0), tvos(12.0)),
-    MPSRNNMatrixIdGRUInputGateBiasTerms               MPS_ENUM_AVAILABLE_STARTING( macos(10.14), ios(12.0), tvos(12.0)),
-
-    MPSRNNMatrixIdGRURecurrentGateInputWeights        MPS_ENUM_AVAILABLE_STARTING( macos(10.14), ios(12.0), tvos(12.0)),
-    MPSRNNMatrixIdGRURecurrentGateRecurrentWeights    MPS_ENUM_AVAILABLE_STARTING( macos(10.14), ios(12.0), tvos(12.0)),
-    MPSRNNMatrixIdGRURecurrentGateBiasTerms           MPS_ENUM_AVAILABLE_STARTING( macos(10.14), ios(12.0), tvos(12.0)),
-
-    MPSRNNMatrixIdGRUOutputGateInputWeights            MPS_ENUM_AVAILABLE_STARTING( macos(10.14), ios(12.0), tvos(12.0)),
-    MPSRNNMatrixIdGRUOutputGateRecurrentWeights        MPS_ENUM_AVAILABLE_STARTING( macos(10.14), ios(12.0), tvos(12.0)),
-    MPSRNNMatrixIdGRUOutputGateInputGateWeights        MPS_ENUM_AVAILABLE_STARTING( macos(10.14), ios(12.0), tvos(12.0)),
-    MPSRNNMatrixIdGRUOutputGateBiasTerms               MPS_ENUM_AVAILABLE_STARTING( macos(10.14), ios(12.0), tvos(12.0)),
+    MPSRNNMatrixIdSingleGateInputWeights            MPS_ENUM_AVAILABLE_STARTING( macos(10.14), ios(12.0), uikitformac(13.0), tvos(12.0)) MPS_SWIFT_NAME(SingleGateInputWeights)  = 0,
+    MPSRNNMatrixIdSingleGateRecurrentWeights        MPS_ENUM_AVAILABLE_STARTING( macos(10.14), ios(12.0), uikitformac(13.0), tvos(12.0)),
+    MPSRNNMatrixIdSingleGateBiasTerms               MPS_ENUM_AVAILABLE_STARTING( macos(10.14), ios(12.0), uikitformac(13.0), tvos(12.0)),
+
+
+    MPSRNNMatrixIdLSTMInputGateInputWeights         MPS_ENUM_AVAILABLE_STARTING( macos(10.14), ios(12.0), uikitformac(13.0), tvos(12.0)),
+    MPSRNNMatrixIdLSTMInputGateRecurrentWeights     MPS_ENUM_AVAILABLE_STARTING( macos(10.14), ios(12.0), uikitformac(13.0), tvos(12.0)),
+    MPSRNNMatrixIdLSTMInputGateMemoryWeights        MPS_ENUM_AVAILABLE_STARTING( macos(10.14), ios(12.0), uikitformac(13.0), tvos(12.0)),
+    MPSRNNMatrixIdLSTMInputGateBiasTerms            MPS_ENUM_AVAILABLE_STARTING( macos(10.14), ios(12.0), uikitformac(13.0), tvos(12.0)),
+
+    MPSRNNMatrixIdLSTMForgetGateInputWeights         MPS_ENUM_AVAILABLE_STARTING( macos(10.14), ios(12.0), uikitformac(13.0), tvos(12.0)),
+    MPSRNNMatrixIdLSTMForgetGateRecurrentWeights     MPS_ENUM_AVAILABLE_STARTING( macos(10.14), ios(12.0), uikitformac(13.0), tvos(12.0)),
+    MPSRNNMatrixIdLSTMForgetGateMemoryWeights        MPS_ENUM_AVAILABLE_STARTING( macos(10.14), ios(12.0), uikitformac(13.0), tvos(12.0)),
+    MPSRNNMatrixIdLSTMForgetGateBiasTerms            MPS_ENUM_AVAILABLE_STARTING( macos(10.14), ios(12.0), uikitformac(13.0), tvos(12.0)),
+
+    MPSRNNMatrixIdLSTMMemoryGateInputWeights         MPS_ENUM_AVAILABLE_STARTING( macos(10.14), ios(12.0), uikitformac(13.0), tvos(12.0)),
+    MPSRNNMatrixIdLSTMMemoryGateRecurrentWeights     MPS_ENUM_AVAILABLE_STARTING( macos(10.14), ios(12.0), uikitformac(13.0), tvos(12.0)),
+    MPSRNNMatrixIdLSTMMemoryGateMemoryWeights        MPS_ENUM_AVAILABLE_STARTING( macos(10.14), ios(12.0), uikitformac(13.0), tvos(12.0)),
+    MPSRNNMatrixIdLSTMMemoryGateBiasTerms            MPS_ENUM_AVAILABLE_STARTING( macos(10.14), ios(12.0), uikitformac(13.0), tvos(12.0)),
+
+    MPSRNNMatrixIdLSTMOutputGateInputWeights         MPS_ENUM_AVAILABLE_STARTING( macos(10.14), ios(12.0), uikitformac(13.0), tvos(12.0)),
+    MPSRNNMatrixIdLSTMOutputGateRecurrentWeights     MPS_ENUM_AVAILABLE_STARTING( macos(10.14), ios(12.0), uikitformac(13.0), tvos(12.0)),
+    MPSRNNMatrixIdLSTMOutputGateMemoryWeights        MPS_ENUM_AVAILABLE_STARTING( macos(10.14), ios(12.0), uikitformac(13.0), tvos(12.0)),
+    MPSRNNMatrixIdLSTMOutputGateBiasTerms            MPS_ENUM_AVAILABLE_STARTING( macos(10.14), ios(12.0), uikitformac(13.0), tvos(12.0)),
+
+
+    MPSRNNMatrixIdGRUInputGateInputWeights            MPS_ENUM_AVAILABLE_STARTING( macos(10.14), ios(12.0), uikitformac(13.0), tvos(12.0)),
+    MPSRNNMatrixIdGRUInputGateRecurrentWeights        MPS_ENUM_AVAILABLE_STARTING( macos(10.14), ios(12.0), uikitformac(13.0), tvos(12.0)),
+    MPSRNNMatrixIdGRUInputGateBiasTerms               MPS_ENUM_AVAILABLE_STARTING( macos(10.14), ios(12.0), uikitformac(13.0), tvos(12.0)),
+
+    MPSRNNMatrixIdGRURecurrentGateInputWeights        MPS_ENUM_AVAILABLE_STARTING( macos(10.14), ios(12.0), uikitformac(13.0), tvos(12.0)),
+    MPSRNNMatrixIdGRURecurrentGateRecurrentWeights    MPS_ENUM_AVAILABLE_STARTING( macos(10.14), ios(12.0), uikitformac(13.0), tvos(12.0)),
+    MPSRNNMatrixIdGRURecurrentGateBiasTerms           MPS_ENUM_AVAILABLE_STARTING( macos(10.14), ios(12.0), uikitformac(13.0), tvos(12.0)),
+
+    MPSRNNMatrixIdGRUOutputGateInputWeights            MPS_ENUM_AVAILABLE_STARTING( macos(10.14), ios(12.0), uikitformac(13.0), tvos(12.0)),
+    MPSRNNMatrixIdGRUOutputGateRecurrentWeights        MPS_ENUM_AVAILABLE_STARTING( macos(10.14), ios(12.0), uikitformac(13.0), tvos(12.0)),
+    MPSRNNMatrixIdGRUOutputGateInputGateWeights        MPS_ENUM_AVAILABLE_STARTING( macos(10.14), ios(12.0), uikitformac(13.0), tvos(12.0)),
+    MPSRNNMatrixIdGRUOutputGateBiasTerms               MPS_ENUM_AVAILABLE_STARTING( macos(10.14), ios(12.0), uikitformac(13.0), tvos(12.0)),
 
     MPSRNNMatrixId_count // Do not use - auxiliary enum value that gives number of ids.
 
@@ -1155,7 +1155,7 @@
  *              the input vectors as rows, y is the matrix containing the output vectors as rows and W is the weight matrix.
  *
  */
-MPS_CLASS_AVAILABLE_STARTING( macos(10.14), ios(12.0), tvos(12.0))
+MPS_CLASS_AVAILABLE_STARTING( macos(10.14), ios(12.0), uikitformac(13.0), tvos(12.0))
 @interface  MPSRNNMatrixTrainingLayer : MPSKernel
 
 
@@ -1219,7 +1219,7 @@
                          rnnDescriptor: (nonnull const MPSRNNDescriptor*) rnnDescriptor
                       trainableWeights: (NSMutableArray<MPSMatrix*>  * __nonnull)trainableWeights
 NS_DESIGNATED_INITIALIZER
-MPS_AVAILABLE_STARTING(macos(10.14), ios(12.0), tvos(12.0));
+MPS_AVAILABLE_STARTING(macos(10.14), ios(12.0), uikitformac(13.0), tvos(12.0));
 
 
 /*!
@@ -1233,7 +1233,7 @@
  */
 -(void) createWeightGradientMatrices: (NSMutableArray<MPSMatrix*>  * __nonnull) matricesOut
                             dataType: (MPSDataType) dataType
-MPS_AVAILABLE_STARTING(macos(10.14), ios(12.0), tvos(12.0));
+MPS_AVAILABLE_STARTING(macos(10.14), ios(12.0), uikitformac(13.0), tvos(12.0));
 
 /*!
  *  @abstract   As @ref createWeightGradientMatrices, but the matrices will be temporary with readCount = 1, which means that they
@@ -1246,7 +1246,7 @@
 -(void) createTemporaryWeightGradientMatrices: (NSMutableArray<MPSMatrix*>  * __nonnull) matricesOut
                                      dataType: (MPSDataType) dataType
                                 commandBuffer: (nonnull id<MTLCommandBuffer>) commandBuffer
-MPS_AVAILABLE_STARTING(macos(10.14), ios(12.0), tvos(12.0));
+MPS_AVAILABLE_STARTING(macos(10.14), ios(12.0), uikitformac(13.0), tvos(12.0));
 
 
 /*!
@@ -1256,7 +1256,7 @@
  *  @param      matricesOut                 An array where the newly created matrices will be stored, will be initialized to zero.
  */
 -(void) createWeightMatrices: (NSMutableArray<MPSMatrix*>  * __nonnull) matricesOut
-MPS_AVAILABLE_STARTING(macos(10.14), ios(12.0), tvos(12.0));
+MPS_AVAILABLE_STARTING(macos(10.14), ios(12.0), uikitformac(13.0), tvos(12.0));
 
 
 /*
@@ -1435,7 +1435,7 @@
  */
 -(nullable instancetype) initWithCoder:(NSCoder * __nonnull)aDecoder
                                 device:(nonnull id <MTLDevice>) device NS_DESIGNATED_INITIALIZER
-MPS_AVAILABLE_STARTING(macos(10.13), ios(11.0), tvos(11.0));
+MPS_AVAILABLE_STARTING(macos(10.13), ios(11.0), uikitformac(13.0), tvos(11.0));
 
 
 /*!

```