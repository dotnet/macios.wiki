#MPSNeuralNetwork.framework

``` diff
diff -ruN /tmp/22092-5719/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSCNNBatchNormalization.h /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSCNNBatchNormalization.h
--- /tmp/22092-5719/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSCNNBatchNormalization.h	2019-07-29 14:47:38.000000000 -0400
+++ /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSCNNBatchNormalization.h	2019-07-25 17:47:36.000000000 -0400
@@ -31,7 +31,7 @@
  *              underlying resources.  Use [MPSCNNBatchNormalizationStatistics resultStateForSourceImages:]
  *              or [MPSCNNBatchNormalizationStatistics temporaryResultStateForCommandBuffer:sourceImages:].
  */
-MPS_CLASS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3))
+MPS_CLASS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), macCatalyst(13.0), tvos(11.3))
 @interface MPSCNNBatchNormalizationState : MPSNNGradientState
 
 @property (readonly, nonnull, retain, nonatomic) MPSCNNBatchNormalization * batchNormalization;
@@ -99,7 +99,7 @@
  *  @description A state which contains mean and variance terms used to apply a
  *               normalization in a MPSCNNBatchNormalization operation.
  */
-MPS_CLASS_AVAILABLE_STARTING(macos(10.14), ios(12.0), uikitformac(13.0), tvos(12.0))
+MPS_CLASS_AVAILABLE_STARTING(macos(10.14), ios(12.0), macCatalyst(13.0), tvos(12.0))
 @interface MPSCNNNormalizationMeanAndVarianceState : MPSState
 
 /*! @property   mean
@@ -147,7 +147,7 @@
  *              instance of MPSCNNBatchNormalizationState uses to initialize the
  *              scale factors, bias terms, and batch statistics.
  */
-MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3))
+MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), macCatalyst(13.0), tvos(11.3))
 @protocol MPSCNNBatchNormalizationDataSource <NSObject, NSCopying>
 
 @required
@@ -226,7 +226,7 @@
      */
     -(MPSCNNNormalizationMeanAndVarianceState * __nullable) updateMeanAndVarianceWithCommandBuffer: (nonnull id<MTLCommandBuffer>) commandBuffer
                                                                             batchNormalizationState: (MPSCNNBatchNormalizationState* __nonnull) batchNormalizationState
-    MPS_AVAILABLE_STARTING(macos(10.14), ios(12.0), uikitformac(13.0), tvos(12.0));
+    MPS_AVAILABLE_STARTING(macos(10.14), ios(12.0), macCatalyst(13.0), tvos(12.0));
     
     /*! @abstract       Compute new gamma and beta values using current values and gradients contained within a
      *                  MPSCNNBatchNormalizationState.  Perform the update using the CPU.
@@ -246,7 +246,7 @@
      *  @return         A boolean value indicating if the update was performed.
      */
     -(BOOL) updateMeanAndVarianceWithBatchNormalizationState: (MPSCNNBatchNormalizationState* __nonnull) batchNormalizationState
-    MPS_AVAILABLE_STARTING(macos(10.14), ios(12.0), uikitformac(13.0), tvos(12.0));
+    MPS_AVAILABLE_STARTING(macos(10.14), ios(12.0), macCatalyst(13.0), tvos(12.0));
     
     /*! @abstract       An optional tiny number to use to maintain numerical stability.
      *  @discussion     output_image = (input_image - mean[c]) * gamma[c] / sqrt(variance[c] + epsilon) + beta[c];
@@ -274,7 +274,7 @@
      *  @result     A pointer to a copy of this data source.
      */
     - (nonnull instancetype) copyWithZone:(nullable NSZone *)zone
-                                   device:(nullable id <MTLDevice>) device MPS_AVAILABLE_STARTING(macos(10.14), ios(12.0), uikitformac(13.0), tvos(12.0));
+                                   device:(nullable id <MTLDevice>) device MPS_AVAILABLE_STARTING(macos(10.14), ios(12.0), macCatalyst(13.0), tvos(12.0));
     
 @end    // MPSCNNBatchNormalizationDataSource
     
@@ -291,7 +291,7 @@
  *                  out(:,:,c,:) = output_image;
  *              }
  */
-MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3))
+MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), macCatalyst(13.0), tvos(11.3))
 @interface  MPSCNNBatchNormalization : MPSCNNKernel
 
 /*! @property   numberOfFeatureChannels
@@ -334,7 +334,7 @@
 -(nonnull instancetype) initWithDevice: (nonnull id <MTLDevice>) device
                             dataSource: (nonnull id <MPSCNNBatchNormalizationDataSource>) dataSource
                  fusedNeuronDescriptor: (MPSNNNeuronDescriptor* __nullable) fusedNeuronDescriptor NS_DESIGNATED_INITIALIZER
-MPS_AVAILABLE_STARTING(macos(10.14), ios(12.0), uikitformac(13.0), tvos(12.0));
+MPS_AVAILABLE_STARTING(macos(10.14), ios(12.0), macCatalyst(13.0), tvos(12.0));
 
 /*!
  * Use initWithDevice:dataSource instead
@@ -443,17 +443,17 @@
  */
 -(void) reloadDataSource: (__nonnull id<MPSCNNBatchNormalizationDataSource>) dataSource
 MPS_AVAILABLE_STARTING_BUT_DEPRECATED( "Please use -reloadGammaAndBetaFromDataSource and/or -relaodMeanAndVarianceFromDataSource instead.",
-                                      macos(10.13.4, 10.14), ios(11.3,12.0), tvos(11.3, 12.0))  MPS_UNAVAILABLE(uikitformac);
+                                      macos(10.13.4, 10.14), ios(11.3,12.0), tvos(11.3, 12.0))  MPS_UNAVAILABLE(macCatalyst);
 
 /*!
  *  @abstract   Reinitialize the filter's gamma and beta values using the data source provided at kernel initialization.
  */
--(void) reloadGammaAndBetaFromDataSource MPS_AVAILABLE_STARTING(macos(10.14), ios(12.0), uikitformac(13.0), tvos(12.0));
+-(void) reloadGammaAndBetaFromDataSource MPS_AVAILABLE_STARTING(macos(10.14), ios(12.0), macCatalyst(13.0), tvos(12.0));
 
 /*!
  *  @abstract   Reinitialize the filter's mean and variance values using the data source provided at kernel initialization.
  */
--(void) reloadMeanAndVarianceFromDataSource MPS_AVAILABLE_STARTING(macos(10.14), ios(12.0), uikitformac(13.0), tvos(12.0));
+-(void) reloadMeanAndVarianceFromDataSource MPS_AVAILABLE_STARTING(macos(10.14), ios(12.0), macCatalyst(13.0), tvos(12.0));
 
 /*!
  *  @abstract   Reload data using new gamma and beta terms contained within an
@@ -478,7 +478,7 @@
  */
 -(void) reloadMeanAndVarianceWithCommandBuffer: (__nonnull id<MTLCommandBuffer>) commandBuffer
                           meanAndVarianceState: (MPSCNNNormalizationMeanAndVarianceState* __nonnull) meanAndVarianceState
- MPS_AVAILABLE_STARTING(macos(10.14), ios(12.0), uikitformac(13.0), tvos(12.0));
+ MPS_AVAILABLE_STARTING(macos(10.14), ios(12.0), macCatalyst(13.0), tvos(12.0));
 @end    // MPSCNNBatchNormalization
     
 /*!
@@ -490,7 +490,7 @@
  *              multiple images to accumulate all the statistics necessary to perform
  *              a batch normalization as described in  https://arxiv.org/pdf/1502.03167v3.pdf.
  */
-MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3))
+MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), macCatalyst(13.0), tvos(11.3))
 @interface  MPSCNNBatchNormalizationStatistics : MPSCNNKernel
 
 /*!
@@ -566,7 +566,7 @@
  *              terms used to compute the batch normalization.
  *
  */
-MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3))
+MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), macCatalyst(13.0), tvos(11.3))
 @interface  MPSCNNBatchNormalizationGradient : MPSCNNGradientKernel
 /*!
  *  @abstract   Initializes a batch normalization gradient kernel using a device and neuron descriptor.
@@ -581,7 +581,7 @@
  */
 -(nonnull instancetype) initWithDevice: (nonnull id <MTLDevice>) device
                  fusedNeuronDescriptor: (MPSNNNeuronDescriptor* __nullable) fusedNeuronDescriptor NS_DESIGNATED_INITIALIZER
-MPS_AVAILABLE_STARTING(macos(10.14), ios(12.0), uikitformac(13.0), tvos(12.0));
+MPS_AVAILABLE_STARTING(macos(10.14), ios(12.0), macCatalyst(13.0), tvos(12.0));
 
 /*! @abstract NSSecureCoding compatability
  *  @discussion While the standard NSSecureCoding/NSCoding method
@@ -688,7 +688,7 @@
  *              with the gradient of the loss function with respect to the batch statistics and
  *              batch normalization weights used to perform a batch normalization.
  */
-MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3))
+MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), macCatalyst(13.0), tvos(11.3))
 @interface  MPSCNNBatchNormalizationStatisticsGradient : MPSCNNGradientKernel
 /*!
  *  @abstract   Initializes a batch normalization statistics gradient kernel using a device and neuron descriptor.
@@ -702,7 +702,7 @@
  */
 -(nonnull instancetype) initWithDevice: (nonnull id <MTLDevice>) device
                  fusedNeuronDescriptor: (MPSNNNeuronDescriptor* __nullable) fusedNeuronDescriptor NS_DESIGNATED_INITIALIZER
-MPS_AVAILABLE_STARTING(macos(10.14), ios(12.0), uikitformac(13.0), tvos(12.0));
+MPS_AVAILABLE_STARTING(macos(10.14), ios(12.0), macCatalyst(13.0), tvos(12.0));
 
 /*! @abstract NSSecureCoding compatability
  *  @discussion While the standard NSSecureCoding/NSCoding method
diff -ruN /tmp/22092-5719/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSCNNConvolution.h /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSCNNConvolution.h
--- /tmp/22092-5719/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSCNNConvolution.h	2019-07-29 14:47:38.000000000 -0400
+++ /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSCNNConvolution.h	2019-07-25 17:47:29.000000000 -0400
@@ -32,7 +32,7 @@
  *  @dependency This depends on Metal.framework
  *  @discussion The MPSCNNConvolutionDescriptor specifies a convolution descriptor
  */
-MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(10.0), uikitformac(13.0), tvos(10.0))
+MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(10.0), macCatalyst(13.0), tvos(10.0))
 @interface MPSCNNConvolutionDescriptor : NSObject <NSSecureCoding, NSCopying>
 
 /*! @property   kernelWidth
@@ -124,7 +124,7 @@
  *              MPSCNNConvolution. If the neuron type changes after either is made, behavior is undefined.
  */
 @property(readwrite, nonatomic, retain) MPSNNNeuronDescriptor* __nonnull fusedNeuronDescriptor
-                                        MPS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3));
+                                        MPS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), macCatalyst(13.0), tvos(11.3));
 
 /*! @property   neuron
  *  @abstract   MPSCNNNeuron filter to be applied as part of convolution. This is applied after BatchNormalization in the end.
@@ -136,17 +136,17 @@
         MPS_AVAILABLE_STARTING_BUT_DEPRECATED(  "A MPSCNNNeuron:MPSKernel is much too heavy an object to\n"
                                                 "represent what is a type code and two floats. It is deprecated.\n"
                                                 "Please set fusedNeuronDescriptor property instead.",
-                                                ios(10.0, 11.0), tvos(10.0, 11.0))  MPS_UNAVAILABLE(uikitformac);
+                                                ios(10.0, 11.0), tvos(10.0, 11.0))  MPS_UNAVAILABLE(macCatalyst);
 
 /*! @abstract <NSSecureCoding> support */
 @property (class, readonly) BOOL supportsSecureCoding
-            MPS_AVAILABLE_STARTING(macos(10.13), ios(11.0), uikitformac(13.0), tvos(11.0));
+            MPS_AVAILABLE_STARTING(macos(10.13), ios(11.0), macCatalyst(13.0), tvos(11.0));
 /*! @abstract <NSSecureCoding> support */
 - (void)encodeWithCoder:(NSCoder *__nonnull)aCoder
-            MPS_AVAILABLE_STARTING(macos(10.13), ios(11.0), uikitformac(13.0), tvos(11.0));
+            MPS_AVAILABLE_STARTING(macos(10.13), ios(11.0), macCatalyst(13.0), tvos(11.0));
 /*! @abstract <NSSecureCoding> support */
 - (nullable instancetype)initWithCoder:(NSCoder *__nonnull)aDecoder
-            MPS_AVAILABLE_STARTING(macos(10.13), ios(11.0), uikitformac(13.0), tvos(11.0)) NS_DESIGNATED_INITIALIZER;
+            MPS_AVAILABLE_STARTING(macos(10.13), ios(11.0), macCatalyst(13.0), tvos(11.0)) NS_DESIGNATED_INITIALIZER;
 
 /*!
  *  @abstract   This method is deprecated. Please use neuronType, neuronParameterA and neuronParameterB properites to fuse
@@ -164,7 +164,7 @@
                                           outputFeatureChannels: (NSUInteger) outputFeatureChannels
                                                    neuronFilter: (const MPSCNNNeuron * __nullable) neuronFilter
     MPS_AVAILABLE_STARTING_BUT_DEPRECATED( "Please use neuronType, neuronParameterA and neuronParameterB properties instead.",
-                                            ios(10.0, 11.0), tvos(10.0, 11.0))  MPS_UNAVAILABLE(uikitformac);
+                                            ios(10.0, 11.0), tvos(10.0, 11.0))  MPS_UNAVAILABLE(macCatalyst);
 
 /*!
  *  @abstract   Creates a convolution descriptor.
@@ -178,7 +178,7 @@
                                                    kernelHeight: (NSUInteger) kernelHeight
                                            inputFeatureChannels: (NSUInteger) inputFeatureChannels
                                           outputFeatureChannels: (NSUInteger) outputFeatureChannels
-    MPS_AVAILABLE_STARTING(macos(10.13), ios(11.0), uikitformac(13.0), tvos(11.0) );
+    MPS_AVAILABLE_STARTING(macos(10.13), ios(11.0), macCatalyst(13.0), tvos(11.0) );
 
 
 
@@ -241,7 +241,7 @@
                                                       gamma: (const float * __nullable) gamma
                                                        beta: (const float * __nullable) beta
                                                     epsilon: (const float) epsilon
-                                                                MPS_AVAILABLE_STARTING(macos(10.13), ios(11.0), uikitformac(13.0), tvos(11.0));
+                                                                MPS_AVAILABLE_STARTING(macos(10.13), ios(11.0), macCatalyst(13.0), tvos(11.0));
 
 /*!
  *  @abstract   Adds a neuron activation function to convolution descriptor.
@@ -267,28 +267,28 @@
            parameterA: (float) parameterA
            parameterB: (float) parameterB
                                         MPS_AVAILABLE_STARTING_BUT_DEPRECATED( "set fusedNeuronDescriptor property instead",
-                                              macos(10.13, 10.13.4), ios(11.0, 11.3), tvos(11.0, 11.3) )  MPS_UNAVAILABLE(uikitformac);
+                                              macos(10.13, 10.13.4), ios(11.0, 11.3), tvos(11.0, 11.3) )  MPS_UNAVAILABLE(macCatalyst);
 
 /*!
  *  @abstract   Getter funtion for neuronType set using setNeuronType:parameterA:parameterB method
  */
 -(MPSCNNNeuronType) neuronType
                     MPS_AVAILABLE_STARTING_BUT_DEPRECATED( "use fusedNeuronDescriptor property instead",
-                                      macos(10.13, 10.13.4), ios(11.0, 11.3), tvos(11.0, 11.3) )  MPS_UNAVAILABLE(uikitformac);
+                                      macos(10.13, 10.13.4), ios(11.0, 11.3), tvos(11.0, 11.3) )  MPS_UNAVAILABLE(macCatalyst);
 
 /*!
  *  @abstract   Getter funtion for neuronType set using setNeuronType:parameterA:parameterB method
  */
 -(float) neuronParameterA
                     MPS_AVAILABLE_STARTING_BUT_DEPRECATED( "use fusedNeuronDescriptor property instead",
-                                      macos(10.13, 10.13.4), ios(11.0, 11.3), tvos(11.0, 11.3) )  MPS_UNAVAILABLE(uikitformac);
+                                      macos(10.13, 10.13.4), ios(11.0, 11.3), tvos(11.0, 11.3) )  MPS_UNAVAILABLE(macCatalyst);
 
 /*!
  *  @abstract   Getter funtion for neuronType set using setNeuronType:parameterA:parameterB method
  */
 -(float) neuronParameterB
                     MPS_AVAILABLE_STARTING_BUT_DEPRECATED( "use fusedNeuronDescriptor property instead",
-                                      macos(10.13, 10.13.4), ios(11.0, 11.3), tvos(11.0, 11.3) )  MPS_UNAVAILABLE(uikitformac);
+                                      macos(10.13, 10.13.4), ios(11.0, 11.3), tvos(11.0, 11.3) )  MPS_UNAVAILABLE(macCatalyst);
 
 /*!
  *  @abstract   Add per-channel neuron parameters A for PReLu neuron activation functions.
@@ -319,7 +319,7 @@
  */
 -(void) setNeuronToPReLUWithParametersA: (NSData* __nonnull) A
                             MPS_AVAILABLE_STARTING_BUT_DEPRECATED( "use fusedNeuronDescriptor property instead",
-                                      macos(10.13, 10.13.4), ios(11.0, 11.3), tvos(11.0, 11.3))  MPS_UNAVAILABLE(uikitformac);
+                                      macos(10.13, 10.13.4), ios(11.0, 11.3), tvos(11.0, 11.3))  MPS_UNAVAILABLE(macCatalyst);
 
 @end    /* MPSCNNConvolutionDescriptor */
 
@@ -348,7 +348,7 @@
  *                   2) The destination MPSImage to encode call must have at least N/r^2 + destinationFeatureChannelOffset channels.
  *                   3) Number of feature channels in reshaped output image (N/r^2) can be any value when groups = 1 but must be multiple of 4 when groups > 1.
 */
-MPS_CLASS_AVAILABLE_STARTING(macos(10.13), ios(11.0), uikitformac(13.0), tvos(11.0))
+MPS_CLASS_AVAILABLE_STARTING(macos(10.13), ios(11.0), macCatalyst(13.0), tvos(11.0))
 @interface MPSCNNSubPixelConvolutionDescriptor : MPSCNNConvolutionDescriptor
 
 /*! @property      subPixelScaleFactor
@@ -376,7 +376,7 @@
  *
  *                    Currently only channel multipler of 1 is supported i.e. inputFeatureChannels == outputFeatureChannels
  */
-MPS_CLASS_AVAILABLE_STARTING(macos(10.13), ios(11.0), uikitformac(13.0), tvos(11.0))
+MPS_CLASS_AVAILABLE_STARTING(macos(10.13), ios(11.0), macCatalyst(13.0), tvos(11.0))
 @interface MPSCNNDepthWiseConvolutionDescriptor : MPSCNNConvolutionDescriptor
 
 /*! @property      channelMultiplier
@@ -399,7 +399,7 @@
     typedef NS_ENUM(uint32_t, MPSCNNConvolutionWeightsLayout)
 #endif
     {
-        MPSCNNConvolutionWeightsLayoutOHWI           MPS_ENUM_AVAILABLE_STARTING( macos(10.15), ios(13.0), uikitformac(13.0), tvos(13.0)) MPS_SWIFT_NAME(OHWI) = 0,
+        MPSCNNConvolutionWeightsLayoutOHWI           MPS_ENUM_AVAILABLE_STARTING( macos(10.15), ios(13.0), macCatalyst(13.0), tvos(13.0)) MPS_SWIFT_NAME(OHWI) = 0,
     }
 #if defined(DOXYGEN)
     MPSCNNConvolutionWeightsLayout
@@ -421,9 +421,9 @@
     typedef NS_ENUM(uint32_t, MPSCNNWeightsQuantizationType)
 #endif
     {
-        MPSCNNWeightsQuantizationTypeNone           MPS_ENUM_AVAILABLE_STARTING( macos(10.14), ios(11.0), uikitformac(13.0), tvos(11.0)) MPS_SWIFT_NAME(none) = 0,
-        MPSCNNWeightsQuantizationTypeLinear         MPS_ENUM_AVAILABLE_STARTING( macos(10.14), ios(11.0), uikitformac(13.0), tvos(11.0)) MPS_SWIFT_NAME(none) = 1,
-        MPSCNNWeightsQuantizationTypeLookupTable    MPS_ENUM_AVAILABLE_STARTING( macos(10.14), ios(11.0), uikitformac(13.0), tvos(11.0)) MPS_SWIFT_NAME(none) = 2,
+        MPSCNNWeightsQuantizationTypeNone           MPS_ENUM_AVAILABLE_STARTING( macos(10.14), ios(11.0), macCatalyst(13.0), tvos(11.0)) MPS_SWIFT_NAME(none) = 0,
+        MPSCNNWeightsQuantizationTypeLinear         MPS_ENUM_AVAILABLE_STARTING( macos(10.14), ios(11.0), macCatalyst(13.0), tvos(11.0)) MPS_SWIFT_NAME(none) = 1,
+        MPSCNNWeightsQuantizationTypeLookupTable    MPS_ENUM_AVAILABLE_STARTING( macos(10.14), ios(11.0), macCatalyst(13.0), tvos(11.0)) MPS_SWIFT_NAME(none) = 2,
     }
 #if defined(DOXYGEN)
     MPSCNNWeightsQuantizationType
@@ -480,7 +480,7 @@
  *                        will reload the weights from application's update kernel in dest on GPU without CPU side involvement.
  *
  */
-MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3))
+MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), macCatalyst(13.0), tvos(11.3))
 @interface MPSCNNConvolutionGradientState : MPSNNGradientState <MPSImageSizeEncodingState>
 
 /*! @property   gradientForWeights
@@ -513,11 +513,11 @@
  *              Currently only MPSCNNConvolutionWeightsLayoutOHWI is supported.
  */
 @property (readonly, nonatomic) MPSCNNConvolutionWeightsLayout gradientForWeightsLayout
-               MPS_AVAILABLE_STARTING(macos(10.15), ios(13.0), uikitformac(13.0), tvos(13.0));
+               MPS_AVAILABLE_STARTING(macos(10.15), ios(13.0), macCatalyst(13.0), tvos(13.0));
 @end
     
 typedef NSArray<MPSCNNConvolutionGradientState*>  MPSCNNConvolutionGradientStateBatch
-        MPS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3));
+        MPS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), macCatalyst(13.0), tvos(11.3));
 
 @class MPSCNNConvolutionTranspose;
 /*!
@@ -537,7 +537,7 @@
  *              Weights update process for MPSCNNConvolutionTranspose is same as explained above for MPSCNNConvolution. See comments for MPSCNNConvolutionGradientState.
  *
  */
-MPS_CLASS_AVAILABLE_STARTING(macos(10.15.0), ios(13.0), uikitformac(13.0), tvos(13.0))
+MPS_CLASS_AVAILABLE_STARTING(macos(10.15.0), ios(13.0), macCatalyst(13.0), tvos(13.0))
 @interface MPSCNNConvolutionTransposeGradientState : MPSCNNConvolutionGradientState
 
 /*! @property   convolutionTranspose
@@ -547,7 +547,7 @@
 @end
     
 typedef NSArray<MPSCNNConvolutionTransposeGradientState*>  MPSCNNConvolutionTransposeGradientStateBatch
-                                MPS_AVAILABLE_STARTING(macos(10.15.0), ios(13.0), uikitformac(13.0), tvos(13.0));
+                                MPS_AVAILABLE_STARTING(macos(10.15.0), ios(13.0), macCatalyst(13.0), tvos(13.0));
     
 /*!
  *  @class      MPSCNNConvolutionWeightsAndBiasesState
@@ -558,7 +558,7 @@
  *              MTLBuffer. If application does not want to keep a copy of weights/biases, it can call [MPSCNNConvolution exportWeightsAndBiasesWithCommandBuffer:] to get
  *              the current weights from convolution itself, do the updated and call reloadWithCommandBuffer.
  */
-MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3))
+MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), macCatalyst(13.0), tvos(11.3))
 @interface MPSCNNConvolutionWeightsAndBiasesState : MPSState
 
 /*! @property   weights
@@ -632,7 +632,7 @@
                                   biases: (__nullable id<MTLBuffer>) biases
                             biasesOffset: (NSUInteger) biasesOffset
                 cnnConvolutionDescriptor: (MPSCNNConvolutionDescriptor* __nonnull) descriptor
-                                              MPS_AVAILABLE_STARTING(macos(10.15.0), ios(13.0), uikitformac(13.0), tvos(13.0));
+                                              MPS_AVAILABLE_STARTING(macos(10.15.0), ios(13.0), macCatalyst(13.0), tvos(13.0));
 
 @end
     
@@ -794,7 +794,7 @@
     -(MPSCNNConvolutionWeightsAndBiasesState* __nullable) updateWithCommandBuffer: (__nonnull id<MTLCommandBuffer>) commandBuffer
                                                                     gradientState: (MPSCNNConvolutionGradientState* __nonnull) gradientState
                                                                       sourceState: (MPSCNNConvolutionWeightsAndBiasesState* __nonnull) sourceState
-                                                                                        MPS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3));
+                                                                                        MPS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), macCatalyst(13.0), tvos(11.3));
     
     /*! @abstract   Callback for the MPSNNGraph to update the convolution weights on CPU.
      *                               MPSCNNConvolutionGradientNode.MPSNNTrainingStyle controls where you want your update
@@ -811,7 +811,7 @@
      */
     - (BOOL) updateWithGradientState: (MPSCNNConvolutionGradientState* __nonnull) gradientState
                          sourceState: (MPSCNNConvolutionWeightsAndBiasesState* __nonnull) sourceState
-                                         MPS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3));
+                                         MPS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), macCatalyst(13.0), tvos(11.3));
     
     /*! @abstract  When copyWithZone:device on convolution is called, data source copyWithZone:device
      *             will be called if data source object responds to this selector. If not, copyWithZone:
@@ -823,14 +823,14 @@
      */
 
     -(nonnull instancetype) copyWithZone: (nullable NSZone*) zone
-                                  device: (nullable id <MTLDevice>) device MPS_AVAILABLE_STARTING(macos(10.14), ios(12.0), uikitformac(13.0), tvos(12.0));
+                                  device: (nullable id <MTLDevice>) device MPS_AVAILABLE_STARTING(macos(10.14), ios(12.0), macCatalyst(13.0), tvos(12.0));
 
     /*! @abstract Layout of weights returned by data source. Currently only OHWI layout is supported which is default.
                   See MPSCNNConvolutionWeightsLayout above.
      */
     
     -(MPSCNNConvolutionWeightsLayout) weightsLayout
-                                  MPS_AVAILABLE_STARTING(macos(10.15), ios(13.0), uikitformac(13.0), tvos(13.0));
+                                  MPS_AVAILABLE_STARTING(macos(10.15), ios(13.0), macCatalyst(13.0), tvos(13.0));
 
 @end
     
@@ -843,7 +843,7 @@
  *  @discussion The MPSCNNConvolution specifies a convolution.
  *              The MPSCNNConvolution convolves the input image with a set of filters, each producing one feature map in the output image.
  */
-MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(10.0), uikitformac(13.0), tvos(10.0))
+MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(10.0), macCatalyst(13.0), tvos(10.0))
 @interface  MPSCNNConvolution : MPSCNNKernel
 
 /*! @property   inputFeatureChannels
@@ -877,36 +877,36 @@
  */
 @property(readonly, nonatomic) const MPSCNNNeuron * __nullable  neuron
     MPS_AVAILABLE_STARTING_BUT_DEPRECATED( "A MPSCNNNeuron is much too heavy for this purpose. Please set fusedNeuronDescriptor property of convolution descriptor instead.",
-                                            ios(10.0, 11.0), tvos(10.0, 11.0) )  MPS_UNAVAILABLE(uikitformac);
+                                            ios(10.0, 11.0), tvos(10.0, 11.0) )  MPS_UNAVAILABLE(macCatalyst);
 
 /*! @abstract   The type of neuron to append to the convolution
  *  @discussion Please see class description for a full list. Default is MPSCNNNeuronTypeNone. */
 @property   (readonly, nonatomic) MPSCNNNeuronType     neuronType
     MPS_AVAILABLE_STARTING_BUT_DEPRECATED( "Use fusedNeuronDesciptor instead.",
-                                        macos(10.13, 10.14), ios(10.0, 12.0), tvos(10.0, 12.0))  MPS_UNAVAILABLE(uikitformac);
+                                        macos(10.13, 10.14), ios(10.0, 12.0), tvos(10.0, 12.0))  MPS_UNAVAILABLE(macCatalyst);
 
 /*! @abstract   Parameter "a" for the neuron.  Default: 1.0f
  *  @discussion Please see class description for interpretation of a. */
 @property   (readonly, nonatomic) float                neuronParameterA
     MPS_AVAILABLE_STARTING_BUT_DEPRECATED( "Use fusedNeuronDesciptor instead.",
-                                        macos(10.13, 10.14), ios(10.0, 12.0), tvos(10.0, 12.0) )  MPS_UNAVAILABLE(uikitformac);
+                                        macos(10.13, 10.14), ios(10.0, 12.0), tvos(10.0, 12.0) )  MPS_UNAVAILABLE(macCatalyst);
 
 /*! @abstract   Parameter "b" for the neuron.  Default: 1.0f
  *  @discussion Please see class description for interpretation of b. */
 @property   (readonly, nonatomic) float                neuronParameterB
     MPS_AVAILABLE_STARTING_BUT_DEPRECATED( "Use fusedNeuronDesciptor instead.",
-                                        macos(10.13, 10.14), ios(10.0, 12.0), tvos(10.0, 12.0) )  MPS_UNAVAILABLE(uikitformac);
+                                        macos(10.13, 10.14), ios(10.0, 12.0), tvos(10.0, 12.0) )  MPS_UNAVAILABLE(macCatalyst);
 
 /*! @abstract   Parameter "c" for the neuron.  Default: 1.0f
  *  @discussion Please see class description for interpretation of c. */
 @property   (readonly, nonatomic) float                neuronParameterC
     MPS_AVAILABLE_STARTING_BUT_DEPRECATED( "Use fusedNeuronDesciptor instead.",
-                                        macos(10.13, 10.14), ios(10.0, 12.0), tvos(10.0, 12.0) )  MPS_UNAVAILABLE(uikitformac);
+                                        macos(10.13, 10.14), ios(10.0, 12.0), tvos(10.0, 12.0) )  MPS_UNAVAILABLE(macCatalyst);
 
 /*! @abstract   Fused neuron descritor passed in convolution descriptor for fusion with convolution.
  *  @discussion Please see class description for interpretation of c. */
 @property (readonly, nonatomic) MPSNNNeuronDescriptor* __nullable fusedNeuronDescriptor
-                                MPS_CLASS_AVAILABLE_STARTING( macos(10.14), ios(12.0), uikitformac(13.0), tvos(12.0));
+                                MPS_CLASS_AVAILABLE_STARTING( macos(10.14), ios(12.0), macCatalyst(13.0), tvos(12.0));
 
 /*! @abstract   Channel multiplier.
  *  @discussion For convolution created with MPSCNNDepthWiseConvolutionDescriptor, it is the number of
@@ -919,7 +919,7 @@
  *  @discussion  See MPSNeuralNetworkTypes.h for discussion. Default is MPSNNConvolutionAccumulatorPrecisionOptionFloat.
  */
 @property   (readwrite, nonatomic) MPSNNConvolutionAccumulatorPrecisionOption accumulatorPrecisionOption
-                                                                      MPS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3));
+                                                                      MPS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), macCatalyst(13.0), tvos(11.3));
 
 /*!
  *  @abstract   Initializes a convolution kernel
@@ -933,7 +933,7 @@
  */
 -(nonnull instancetype) initWithDevice: (nonnull id <MTLDevice>) device
                                weights: (nonnull id <MPSCNNConvolutionDataSource>) weights NS_DESIGNATED_INITIALIZER
-                                        MPS_AVAILABLE_STARTING(macos(10.13), ios(11.0), uikitformac(13.0), tvos(11.0));
+                                        MPS_AVAILABLE_STARTING(macos(10.13), ios(11.0), macCatalyst(13.0), tvos(11.0));
 
 /*!
  *  @abstract   Initializes a convolution kernel
@@ -959,7 +959,7 @@
                              biasTerms: (const float * __nullable) biasTerms
                                  flags: (MPSCNNConvolutionFlags) flags  NS_DESIGNATED_INITIALIZER
         MPS_AVAILABLE_STARTING_BUT_DEPRECATED( "Please use  -initWithDevice:convolutionDescriptor:weights: instead.",
-                                                ios(10.0, 11.0), tvos(10.0, 11.0) )  MPS_UNAVAILABLE(uikitformac);
+                                                ios(10.0, 11.0), tvos(10.0, 11.0) )  MPS_UNAVAILABLE(macCatalyst);
 
 /*! @abstract NSSecureCoding compatability
  *  @discussion While the standard NSSecureCoding/NSCoding method
@@ -973,7 +973,7 @@
  */
 -(nullable instancetype) initWithCoder:(NSCoder * __nonnull)aDecoder
                                 device:(nonnull id <MTLDevice>) device NS_DESIGNATED_INITIALIZER
-                                        MPS_AVAILABLE_STARTING(macos(10.13), ios(11.0), uikitformac(13.0), tvos(11.0));
+                                        MPS_AVAILABLE_STARTING(macos(10.13), ios(11.0), macCatalyst(13.0), tvos(11.0));
 
 /*
  * Use initWithDevice:weights instead
@@ -993,38 +993,38 @@
                                                             sourceStates: (NSArray <MPSState *> *__nullable) sourceStates
                                                         destinationImage: (MPSImage *__nonnull) destinationImage
                                                                                 MPS_SWIFT_NAME( resultState(sourceImage:sourceStates:destinationImage:))
-                                                                                MPS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3));
+                                                                                MPS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), macCatalyst(13.0), tvos(11.3));
 
 /* To be used with batch encode call. Since same state is used across entire batch, it will return copy of same state in returned NSArray*/
 -(MPSCNNConvolutionGradientStateBatch * __nullable) resultStateBatchForSourceImage: (MPSImageBatch * __nonnull) sourceImage
                                                                       sourceStates: (NSArray<MPSStateBatch *> * __nullable) sourceStates
                                                                   destinationImage:(MPSImageBatch * _Nonnull)destinationImage
                                                                     MPS_SWIFT_NAME( resultStateBatch(sourceImage:sourceStates:destinationImage:))
-                                                                    MPS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3));
+                                                                    MPS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), macCatalyst(13.0), tvos(11.3));
 
 -(MPSCNNConvolutionGradientState * __nullable) temporaryResultStateForCommandBuffer: (nonnull id <MTLCommandBuffer>) commandBuffer
                                                                         sourceImage: (MPSImage *__nonnull) sourceImage
                                                                        sourceStates: (NSArray <MPSState *> *__nullable) sourceStates
                                                                    destinationImage: (MPSImage * __nonnull)destinationImage
-                                                                    MPS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3))
+                                                                    MPS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), macCatalyst(13.0), tvos(11.3))
                                                                     MPS_SWIFT_NAME( temporaryResultState(commandBuffer:sourceImage:sourceStates:destinationImage:));
 
 -(MPSCNNConvolutionGradientStateBatch * __nullable) temporaryResultStateBatchForCommandBuffer: (nonnull id <MTLCommandBuffer>) commandBuffer
                                                                                   sourceImage: (MPSImageBatch *__nonnull) sourceImage
                                                                                  sourceStates: (NSArray <MPSStateBatch *> *__nullable) sourceStates
                                                                              destinationImage: (MPSImageBatch *__nonnull) destinationImage
-                                                                    MPS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3))
+                                                                    MPS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), macCatalyst(13.0), tvos(11.3))
                                                                     MPS_SWIFT_NAME( temporaryResultStateBatch(commandBuffer:sourceImage:sourceStates:destinationImage:));
 
 /*! @abstract   CPU side reload. Reload the updated weights and biases from data provider into internal weights and bias buffers. Weights and biases
  *              gradients needed for update are obtained from MPSCNNConvolutionGradientState object. Data provider passed in init call is used for this purpose.
  */
 -(void) reloadWeightsAndBiasesFromDataSource
-            MPS_AVAILABLE_STARTING(macos(10.14), ios(12.0), uikitformac(13.0), tvos(12.0));
+            MPS_AVAILABLE_STARTING(macos(10.14), ios(12.0), macCatalyst(13.0), tvos(12.0));
 
 /*! Deprecated. dataSource will be ignored. */
 -(void) reloadWeightsAndBiasesWithDataSource: (__nonnull id<MPSCNNConvolutionDataSource>) dataSource
-            MPS_AVAILABLE_STARTING_BUT_DEPRECATED("Please use -reloadWeightsAndBiasesFromDataSource instead. ", macos(10.13.4, 10.14), ios(11.3, 12.0), tvos(11.3, 12.0))  MPS_UNAVAILABLE(uikitformac);
+            MPS_AVAILABLE_STARTING_BUT_DEPRECATED("Please use -reloadWeightsAndBiasesFromDataSource instead. ", macos(10.13.4, 10.14), ios(11.3, 12.0), tvos(11.3, 12.0))  MPS_UNAVAILABLE(macCatalyst);
 
 
 /*! @abstract   GPU side reload. Reload the updated weights and biases from update buffer produced by application enqueued metal kernel into internal weights
@@ -1038,7 +1038,7 @@
  */
 -(void) reloadWeightsAndBiasesWithCommandBuffer: (__nonnull id<MTLCommandBuffer>) commandBuffer
                                           state: (MPSCNNConvolutionWeightsAndBiasesState* __nonnull) state
-                                    MPS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3));
+                                    MPS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), macCatalyst(13.0), tvos(11.3));
 
 /*! @abstract   GPU side export. Enqueue a kernel to export current weights and biases stored in MPSCNNConvoltion's internal buffers into weights and biases MTLBuffer
  *              returned in MPSCNNConvolutionWeightsAndBiasesState.
@@ -1050,7 +1050,7 @@
  */
 - (MPSCNNConvolutionWeightsAndBiasesState* __nonnull) exportWeightsAndBiasesWithCommandBuffer: (__nonnull id<MTLCommandBuffer>) commandBuffer
                                                                     resultStateCanBeTemporary: (BOOL) resultStateCanBeTemporary
-                                                                     MPS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3));
+                                                                     MPS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), macCatalyst(13.0), tvos(11.3));
 
 @end    /* MPSCNNConvolution */
     
@@ -1065,13 +1065,13 @@
 #endif
 {
     // Only compute gradient with respect to data
-    MPSCNNConvolutionGradientOptionGradientWithData              MPS_ENUM_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3)) MPS_SWIFT_NAME(gradientWithData)           = 1U,
+    MPSCNNConvolutionGradientOptionGradientWithData              MPS_ENUM_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), macCatalyst(13.0), tvos(11.3)) MPS_SWIFT_NAME(gradientWithData)           = 1U,
     
     // Only compute gradient with respect to weights and bias
-    MPSCNNConvolutionGradientOptionGradientWithWeightsAndBias    MPS_ENUM_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3)) MPS_SWIFT_NAME(gradientWithWeightsAndBias) = 2U,
+    MPSCNNConvolutionGradientOptionGradientWithWeightsAndBias    MPS_ENUM_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), macCatalyst(13.0), tvos(11.3)) MPS_SWIFT_NAME(gradientWithWeightsAndBias) = 2U,
     
     // Compute both gradients
-    MPSCNNConvolutionGradientOptionAll                           MPS_ENUM_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3)) MPS_SWIFT_NAME(gradientWithWeightsAndBias) = MPSCNNConvolutionGradientOptionGradientWithData | MPSCNNConvolutionGradientOptionGradientWithWeightsAndBias
+    MPSCNNConvolutionGradientOptionAll                           MPS_ENUM_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), macCatalyst(13.0), tvos(11.3)) MPS_SWIFT_NAME(gradientWithWeightsAndBias) = MPSCNNConvolutionGradientOptionGradientWithData | MPSCNNConvolutionGradientOptionGradientWithWeightsAndBias
 };
     
 /*!
@@ -1187,7 +1187,7 @@
  *             object produced by forward MPSCNNConvolution, all these parameters are set automatically for the application i.e. applicaiton does not
  *             need to worry about setting these.
 */
-MPS_CLASS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3))
+MPS_CLASS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), macCatalyst(13.0), tvos(11.3))
 @interface  MPSCNNConvolutionGradient : MPSCNNGradientKernel
 
 /*! @property   sourceGradientFeatureChannels
@@ -1240,7 +1240,7 @@
  */
 @property   (readwrite, nonatomic) BOOL serializeWeightsAndBiases
                             MPS_AVAILABLE_STARTING_BUT_DEPRECATED( "This is deprecated and doesn't do anything. It is here for backward compatibility. MPSCNNConvolutionGradient doesn't serialize weights. It gets weight from state.convolution.dataSource on first use i.e. first encodeToCommandBuffer call",
-                                      macos(10.13.4, 10.14), ios(11.3, 12.0), tvos(11.3, 12.0))  MPS_UNAVAILABLE(uikitformac);
+                                      macos(10.13.4, 10.14), ios(11.3, 12.0), tvos(11.3, 12.0))  MPS_UNAVAILABLE(macCatalyst);
 
 /*!
  *  @abstract   Initializes a convolution gradient (with respect to weights and bias) object.
@@ -1286,7 +1286,7 @@
  */
 -(void) reloadWeightsAndBiasesWithCommandBuffer: (__nonnull id<MTLCommandBuffer>) commandBuffer
                                           state: (MPSCNNConvolutionWeightsAndBiasesState* __nonnull) state
-                                                MPS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3));
+                                                MPS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), macCatalyst(13.0), tvos(11.3));
 
 @end    /* MPSCNNConvolutionGradient */
 
@@ -1324,7 +1324,7 @@
  *              performant method which may not be possible when using a general convolution. For example,
  *              we may internally use matrix multiplication or special reduction kernels for a specific platform.
  */
-MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(10.0), uikitformac(13.0), tvos(10.0))
+MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(10.0), macCatalyst(13.0), tvos(10.0))
 @interface  MPSCNNFullyConnected : MPSCNNConvolution
 
 /*!
@@ -1339,7 +1339,7 @@
  */
 -(nonnull instancetype) initWithDevice: (nonnull id <MTLDevice>) device
                                weights: (nonnull id <MPSCNNConvolutionDataSource>) weights NS_DESIGNATED_INITIALIZER
-                                                MPS_AVAILABLE_STARTING(macos(10.13), ios(11.0), uikitformac(13.0), tvos(11.0));
+                                                MPS_AVAILABLE_STARTING(macos(10.13), ios(11.0), macCatalyst(13.0), tvos(11.0));
 
 /*!
  *  @abstract   Initializes a convolution kernel
@@ -1365,7 +1365,7 @@
                              biasTerms: (const float * __nullable) biasTerms
                                  flags: (MPSCNNConvolutionFlags) flags  NS_DESIGNATED_INITIALIZER
                 MPS_AVAILABLE_STARTING_BUT_DEPRECATED( "Please use  -initWithDevice:convolutionDescriptor:weights: instead.",
-                                                            ios(10.0, 11.0), tvos(10.0, 11.0))  MPS_UNAVAILABLE(macos, uikitformac);
+                                                            ios(10.0, 11.0), tvos(10.0, 11.0))  MPS_UNAVAILABLE(macos, macCatalyst);
 
 /*! @abstract NSSecureCoding compatability
  *  @discussion While the standard NSSecureCoding/NSCoding method
@@ -1379,7 +1379,7 @@
  */
 -(nullable instancetype) initWithCoder:(NSCoder * __nonnull)aDecoder
                                 device:(nonnull id <MTLDevice>) device NS_DESIGNATED_INITIALIZER
-                                                MPS_AVAILABLE_STARTING(macos(10.13), ios(11.0), uikitformac(13.0), tvos(11.0));
+                                                MPS_AVAILABLE_STARTING(macos(10.13), ios(11.0), macCatalyst(13.0), tvos(11.0));
 
 /*
  * Use initWithDevice:weights instead
@@ -1398,7 +1398,7 @@
  *  @dependency This depends on Metal.framework
  *  @discussion Compute the gradient for fully connected layer.
  */
-MPS_CLASS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3))
+MPS_CLASS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), macCatalyst(13.0), tvos(11.3))
 @interface  MPSCNNFullyConnectedGradient : MPSCNNConvolutionGradient
 
 /*!
@@ -1546,7 +1546,7 @@
  */
 
 
-MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(11.0), uikitformac(13.0), tvos(11.0))
+MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(11.0), macCatalyst(13.0), tvos(11.0))
 @interface  MPSCNNConvolutionTranspose : MPSCNNKernel
 
 /*! @property   inputFeatureChannels
@@ -1578,13 +1578,13 @@
  *  @discussion  See MPSNeuralNetworkTypes.h for discussion. Default is MPSNNConvolutionAccumulatorPrecisionOptionFloat.
  */
 @property   (readwrite, nonatomic) MPSNNConvolutionAccumulatorPrecisionOption accumulatorPrecisionOption
-                                                    MPS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3));
+                                                    MPS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), macCatalyst(13.0), tvos(11.3));
 
 /*! @property   dataSource
  *  @abstract   dataSource with which convolution transpose object was created
  */
 @property(readonly, nonatomic, retain, nonnull) id<MPSCNNConvolutionDataSource>      dataSource
-                                MPS_AVAILABLE_STARTING(macos(10.15.0), ios(13.0), uikitformac(13.0), tvos(13.0));
+                                MPS_AVAILABLE_STARTING(macos(10.15.0), ios(13.0), macCatalyst(13.0), tvos(13.0));
 
 /*!
  *  @abstract   Initializes a convolution transpose kernel
@@ -1639,27 +1639,27 @@
 -(MPSImage * __nonnull) encodeToCommandBuffer: (nonnull id <MTLCommandBuffer>) commandBuffer
                                   sourceImage: (MPSImage *  __nonnull) sourceImage
                      convolutionGradientState: (MPSCNNConvolutionGradientState * __nullable) convolutionGradientState
-                        MPS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3))
+                        MPS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), macCatalyst(13.0), tvos(11.3))
                         MPS_SWIFT_NAME( encode(commandBuffer:sourceImage:convolutionGradientState:));
 
 -(MPSImageBatch * __nonnull) encodeBatchToCommandBuffer: (nonnull id <MTLCommandBuffer>) commandBuffer
                                            sourceImages: (MPSImageBatch *  __nonnull) sourceImage
                               convolutionGradientStates: (MPSCNNConvolutionGradientStateBatch * __nullable) convolutionGradientState
-                        MPS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3))
+                        MPS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), macCatalyst(13.0), tvos(11.3))
                         MPS_SWIFT_NAME( encodeBatch(commandBuffer:sourceImages:convolutionGradientStates:));
 
 -(void) encodeToCommandBuffer: (nonnull id <MTLCommandBuffer>) commandBuffer
                   sourceImage: (MPSImage *  __nonnull) sourceImage
      convolutionGradientState: (MPSCNNConvolutionGradientState * __nullable) convolutionGradientState
              destinationImage: (MPSImage * __nonnull) destinationImage
-                        MPS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3))
+                        MPS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), macCatalyst(13.0), tvos(11.3))
                         MPS_SWIFT_NAME(encode(commandBuffer:sourceImage:convolutionGradientState:destinationImage:));
 
 -(void) encodeBatchToCommandBuffer: (nonnull id <MTLCommandBuffer>) commandBuffer
                       sourceImages: (MPSImageBatch *  __nonnull) sourceImage
          convolutionGradientStates: (MPSCNNConvolutionGradientStateBatch * __nullable) convolutionGradientState
                  destinationImages: (MPSImageBatch * __nonnull) destinationImage
-                        MPS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3))
+                        MPS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), macCatalyst(13.0), tvos(11.3))
                         MPS_SWIFT_NAME(encodeBatch(commandBuffer:sourceImages:convolutionGradientStates:destinationImages:));
 
 /*! @abstract   Allocate a MPCNNConvolutionTransposeGradientState to hold the results from a -encodeBatchToCommandBuffer... operation
@@ -1676,34 +1676,34 @@
                                                                      sourceStates: (NSArray <MPSCNNConvolutionGradientState *> *__nullable) sourceStates
                                                                  destinationImage: (MPSImage *__nonnull) destinationImage
                                 MPS_SWIFT_NAME( resultState(sourceImage:sourceStates:destinationImage:))
-                                    MPS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3));
+                                    MPS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), macCatalyst(13.0), tvos(11.3));
 
 /* To be used with batch encode call. Since same state is used across entire batch, it will return copy of same state in returned NSArray*/
 -(MPSCNNConvolutionTransposeGradientStateBatch * __nullable) resultStateBatchForSourceImage: (MPSImageBatch * __nonnull) sourceImage
                                                                                sourceStates: (NSArray<MPSCNNConvolutionGradientStateBatch *> * __nullable) sourceStates
                                                                            destinationImage:(MPSImageBatch * _Nonnull)destinationImage
                                     MPS_SWIFT_NAME( resultStateBatch(sourceImage:sourceStates:destinationImage:))
-                                    MPS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3));
+                                    MPS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), macCatalyst(13.0), tvos(11.3));
 
 -(MPSCNNConvolutionTransposeGradientState * __nullable) temporaryResultStateForCommandBuffer: (nonnull id <MTLCommandBuffer>) commandBuffer
                                                                                  sourceImage: (MPSImage *__nonnull) sourceImage
                                                                                 sourceStates: (NSArray <MPSCNNConvolutionGradientState *> *__nullable) sourceStates
                                                                             destinationImage: (MPSImage * __nonnull)destinationImage
-                                                                MPS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3))
+                                                                MPS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), macCatalyst(13.0), tvos(11.3))
                                                         MPS_SWIFT_NAME( temporaryResultState(commandBuffer:sourceImage:sourceStates:destinationImage:));
 
 -(MPSCNNConvolutionTransposeGradientStateBatch * __nullable) temporaryResultStateBatchForCommandBuffer: (nonnull id <MTLCommandBuffer>) commandBuffer
                                                                                            sourceImage: (MPSImageBatch *__nonnull) sourceImage
                                                                                           sourceStates: (NSArray <MPSCNNConvolutionGradientStateBatch *> *__nullable) sourceStates
                                                                                       destinationImage: (MPSImageBatch *__nonnull) destinationImage
-                                                                MPS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3))
+                                                                MPS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), macCatalyst(13.0), tvos(11.3))
                                                                     MPS_SWIFT_NAME( temporaryResultStateBatch(commandBuffer:sourceImage:sourceStates:destinationImage:));
 
 /*! @abstract   CPU side reload. Reload the updated weights and biases from data provider into internal weights and bias buffers. Weights and biases
  *              gradients needed for update are obtained from MPSCNNConvolutionTransposeGradientState object. Data provider passed in init call is used for this purpose.
  */
 -(void) reloadWeightsAndBiasesFromDataSource
-            MPS_AVAILABLE_STARTING(macos(10.15.0), ios(13.0), uikitformac(13.0), tvos(13.0));
+            MPS_AVAILABLE_STARTING(macos(10.15.0), ios(13.0), macCatalyst(13.0), tvos(13.0));
 
 
 /*! @abstract   GPU side reload. Reload the updated weights and biases from update buffer produced by application enqueued metal kernel into internal weights
@@ -1717,7 +1717,7 @@
  */
 -(void) reloadWeightsAndBiasesWithCommandBuffer: (__nonnull id<MTLCommandBuffer>) commandBuffer
                                           state: (MPSCNNConvolutionWeightsAndBiasesState* __nonnull) state
-                            MPS_AVAILABLE_STARTING(macos(10.15.0), ios(13.0), uikitformac(13.0), tvos(13.0));
+                            MPS_AVAILABLE_STARTING(macos(10.15.0), ios(13.0), macCatalyst(13.0), tvos(13.0));
 
 /*! @abstract   GPU side export. Enqueue a kernel to export current weights and biases stored in MPSCNNConvoltionTranspose's internal buffers into weights and biases MTLBuffer
  *              returned in MPSCNNConvolutionWeightsAndBiasesState.
@@ -1729,7 +1729,7 @@
  */
 - (MPSCNNConvolutionWeightsAndBiasesState* __nonnull) exportWeightsAndBiasesWithCommandBuffer: (__nonnull id<MTLCommandBuffer>) commandBuffer
                                                                     resultStateCanBeTemporary: (BOOL) resultStateCanBeTemporary
-                                                    MPS_AVAILABLE_STARTING(macos(10.15.0), ios(13.0), uikitformac(13.0), tvos(13.0));
+                                                    MPS_AVAILABLE_STARTING(macos(10.15.0), ios(13.0), macCatalyst(13.0), tvos(13.0));
 
 /*! @abstract        These low level encode functions should be used during training. The first two encode functions, which return
  *                   destination image on left hand side, takes in MPSCNNConvolutionGradientState that was produced by corresponding
@@ -1741,7 +1741,7 @@
                      convolutionGradientState: (MPSCNNConvolutionGradientState * __nullable) convolutionGradientState
                              destinationState: (__autoreleasing MPSCNNConvolutionTransposeGradientState * __nullable * __nonnull) outState
                   destinationStateIsTemporary: (BOOL) isTemporary
-                    MPS_AVAILABLE_STARTING(macos(10.15.0), ios(13.0), uikitformac(13.0), tvos(13.0))
+                    MPS_AVAILABLE_STARTING(macos(10.15.0), ios(13.0), macCatalyst(13.0), tvos(13.0))
                     MPS_SWIFT_NAME( encode(commandBuffer:sourceImage:convolutionGradientState:destinationState:destinationStateIsTemporary:));
 
 -(MPSImageBatch * __nonnull) encodeBatchToCommandBuffer: (nonnull id <MTLCommandBuffer>) commandBuffer
@@ -1749,7 +1749,7 @@
                               convolutionGradientStates: (MPSCNNConvolutionGradientStateBatch * __nullable) convolutionGradientStates
                                       destinationStates: (__autoreleasing MPSCNNConvolutionTransposeGradientStateBatch * __nullable * __nonnull) outStates
                             destinationStateIsTemporary: (BOOL) isTemporary
-                                MPS_AVAILABLE_STARTING(macos(10.15.0), ios(13.0), uikitformac(13.0), tvos(13.0))
+                                MPS_AVAILABLE_STARTING(macos(10.15.0), ios(13.0), macCatalyst(13.0), tvos(13.0))
                                 MPS_SWIFT_NAME( encodeBatch(commandBuffer:sourceImages:convolutionGradientStates:destinationStates:destinationStateIsTemporary:));
 
 /*! @abstract        These low level encode functions can be called directly from MPSCNNKernel base class.
@@ -1778,7 +1778,7 @@
  *  @dependency This depends on Metal.framework
  *  @discussion The MPSCNNConvolutionTransposeGradient implementents backward propagation of gradient for MPSCNNConvolutionTranspose forward filter
  */
-MPS_CLASS_AVAILABLE_STARTING( macos(10.15), ios(13.0), uikitformac(13.0), tvos(13.0))
+MPS_CLASS_AVAILABLE_STARTING( macos(10.15), ios(13.0), macCatalyst(13.0), tvos(13.0))
 @interface  MPSCNNConvolutionTransposeGradient : MPSCNNGradientKernel
 
 /*! @property   sourceGradientFeatureChannels
@@ -1916,7 +1916,7 @@
  *              NOTE: MPSCNNBinaryConvolution does not currently support groups > 1.
  *
  */
-MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(11.0), uikitformac(13.0), tvos(11.0))
+MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(11.0), macCatalyst(13.0), tvos(11.0))
 @interface  MPSCNNBinaryConvolution : MPSCNNKernel
 
 @property(readonly, nonatomic) NSUInteger       inputFeatureChannels;
@@ -2045,7 +2045,7 @@
  *              filters. It uses MPSNNPaddingMethodSizeValidOnly instead of MPSNNPaddingMethodSizeSame.
  */
 
-MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(11.0), uikitformac(13.0), tvos(11.0))
+MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(11.0), macCatalyst(13.0), tvos(11.0))
 @interface  MPSCNNBinaryFullyConnected : MPSCNNBinaryConvolution
 
 
@@ -2177,7 +2177,7 @@
  *              and hence does not support non-default offset or cliprect properties.
  */
 
-MPS_CLASS_AVAILABLE_STARTING( macos(10.15), ios(13.0), uikitformac(13.0), tvos(13.0))
+MPS_CLASS_AVAILABLE_STARTING( macos(10.15), ios(13.0), macCatalyst(13.0), tvos(13.0))
 @interface  MPSNNGramMatrixCalculation : MPSCNNKernel
 
 
@@ -2236,7 +2236,7 @@
      *  @discussion The MPSNNGramMatrixCalculationGradient defines the gradient filter for MPSNNGramMatrixCalculation.
      */
 
-MPS_CLASS_AVAILABLE_STARTING( macos(10.15), ios(13.0), uikitformac(13.0), tvos(13.0))
+MPS_CLASS_AVAILABLE_STARTING( macos(10.15), ios(13.0), macCatalyst(13.0), tvos(13.0))
 @interface  MPSNNGramMatrixCalculationGradient : MPSCNNGradientKernel
 
 
diff -ruN /tmp/22092-5719/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSCNNDropout.h /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSCNNDropout.h
--- /tmp/22092-5719/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSCNNDropout.h	2019-07-29 14:47:39.000000000 -0400
+++ /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSCNNDropout.h	2019-07-25 17:47:28.000000000 -0400
@@ -31,7 +31,7 @@
  *              While the mask is stored internally, the mask data is accessible by the
  *              user for debugging purposes via an accessor method.
  */
-MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3))
+MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), macCatalyst(13.0), tvos(11.3))
 @interface MPSCNNDropoutGradientState : MPSNNGradientState
 
 /*
@@ -58,7 +58,7 @@
 #pragma mark MPSCNNDropoutGradientStateBatch
 
 typedef NSArray<MPSCNNDropoutGradientState*> MPSCNNDropoutGradientStateBatch
-    MPS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3));
+    MPS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), macCatalyst(13.0), tvos(11.3));
 
 #pragma mark -
 #pragma mark MPSCNNDropout
@@ -72,7 +72,7 @@
  *              outputs 0. Each input element is kept or dropped independently. The scaling
  *              is performed to keep the energy of the output unchanged.
  */
-MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3))
+MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), macCatalyst(13.0), tvos(11.3))
 @interface MPSCNNDropout : MPSCNNKernel
 
 /*! @property   keepProbability
@@ -160,7 +160,7 @@
  *
  *              In this kernel, use the secondaryOffset to apply an offset to the mask data.
  */
-MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3))
+MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), macCatalyst(13.0), tvos(11.3))
 @interface MPSCNNDropoutGradient : MPSCNNGradientKernel
 
 /*! @property   keepProbability
diff -ruN /tmp/22092-5719/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSCNNGroupNormalization.h /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSCNNGroupNormalization.h
--- /tmp/22092-5719/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSCNNGroupNormalization.h	2019-07-29 14:47:39.000000000 -0400
+++ /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSCNNGroupNormalization.h	2019-07-25 17:55:29.000000000 -0400
@@ -27,7 +27,7 @@
  *              ensure that the state captures all information necessary to
  *              execute the corresponding gradient pass.
  */
-MPS_CLASS_AVAILABLE_STARTING( macos(10.15), ios(13.0), uikitformac(13.0), tvos(13.0))
+MPS_CLASS_AVAILABLE_STARTING( macos(10.15), ios(13.0), macCatalyst(13.0), tvos(13.0))
 @interface MPSCNNGroupNormalizationGradientState : MPSNNGradientState
 
 /*! @abstract The MPSCNNGroupNormalization object that created this state object. */
@@ -80,14 +80,14 @@
 @end    /* MPSCNNGroupNormalizationGradientState */
 
 typedef NSArray<MPSCNNGroupNormalizationGradientState*>  MPSCNNGroupNormalizationGradientStateBatch
-MPS_AVAILABLE_STARTING(macos(10.15), ios(13.0), uikitformac(13.0), tvos(13.0));
+MPS_AVAILABLE_STARTING(macos(10.15), ios(13.0), macCatalyst(13.0), tvos(13.0));
 
 /*! @protocol   MPSCNNGroupNormalizationDataSource
  *  @abstract   The MPSCNNGroupNormalizationDataSource protocol declares the methods that an
  *              group of MPSCNNGroupNormalization uses to initialize the
  *              scale factors (gamma) and bias terms (beta).
  */
-MPS_CLASS_AVAILABLE_STARTING( macos(10.15), ios(13.0), uikitformac(13.0), tvos(13.0))
+MPS_CLASS_AVAILABLE_STARTING( macos(10.15), ios(13.0), macCatalyst(13.0), tvos(13.0))
 @protocol MPSCNNGroupNormalizationDataSource <NSObject, NSCopying>
 
 @required
@@ -194,7 +194,7 @@
  *
  *              The mean and variance are computed per group of channels, as given by the dataSource.
  */
-MPS_CLASS_AVAILABLE_STARTING( macos(10.15), ios(13.0), uikitformac(13.0), tvos(13.0))
+MPS_CLASS_AVAILABLE_STARTING( macos(10.15), ios(13.0), macCatalyst(13.0), tvos(13.0))
 @interface MPSCNNGroupNormalization : MPSCNNKernel
 /*! @property  epsilon
 *  @abstract   The epsilon value used to bias the variance when normalizing.
@@ -270,7 +270,7 @@
  *  @discussion This kernel executes a gradient pass corresponding to MPSCNNGroupNormalization.
  *
  */
-MPS_CLASS_AVAILABLE_STARTING( macos(10.15), ios(13.0), uikitformac(13.0), tvos(13.0))
+MPS_CLASS_AVAILABLE_STARTING( macos(10.15), ios(13.0), macCatalyst(13.0), tvos(13.0))
 @interface MPSCNNGroupNormalizationGradient : MPSCNNGradientKernel
 
 @end    /* MPSCNNGroupNormalizationGradient */
diff -ruN /tmp/22092-5719/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSCNNInstanceNormalization.h /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSCNNInstanceNormalization.h
--- /tmp/22092-5719/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSCNNInstanceNormalization.h	2019-07-29 14:47:38.000000000 -0400
+++ /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSCNNInstanceNormalization.h	2019-07-25 17:55:29.000000000 -0400
@@ -28,7 +28,7 @@
  *              ensure that the state captures all information necessary to
  *              execute the corresponding gradient pass.
  */
-MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3))
+MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), macCatalyst(13.0), tvos(11.3))
 @interface MPSCNNInstanceNormalizationGradientState : MPSNNGradientState
 
 /*! @abstract The MPSCNNInstanceNormalization object that created this state object. */
@@ -81,14 +81,14 @@
 @end    /* MPSCNNInstanceNormalizationGradientState */
     
 typedef NSArray<MPSCNNInstanceNormalizationGradientState*>  MPSCNNInstanceNormalizationGradientStateBatch
-    MPS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3));
+    MPS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), macCatalyst(13.0), tvos(11.3));
     
 /*! @protocol   MPSCNNInstanceNormalizationDataSource
  *  @abstract   The MPSCNNInstanceNormalizationDataSource protocol declares the methods that an
  *              instance of MPSCNNInstanceNormalization uses to initialize the
  *              scale factors (gamma) and bias terms (beta).
  */
-MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3))
+MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), macCatalyst(13.0), tvos(11.3))
 @protocol MPSCNNInstanceNormalizationDataSource <NSObject, NSCopying>
 
 @required
@@ -172,17 +172,17 @@
      *  @result     A pointer to a copy of this data source.
      */
     - (nonnull instancetype) copyWithZone:(nullable NSZone *)zone
-                                   device:(nullable id <MTLDevice>) device MPS_AVAILABLE_STARTING(macos(10.14), ios(12.0), uikitformac(13.0), tvos(12.0));
+                                   device:(nullable id <MTLDevice>) device MPS_AVAILABLE_STARTING(macos(10.14), ios(12.0), macCatalyst(13.0), tvos(12.0));
     
     /*! @abstract   Alerts the data source that the data will be needed soon
      *  @return     Returns YES on success.  If NO is returned, expect MPS
      *              object construction to fail.
      */
-    -(BOOL) load MPS_AVAILABLE_STARTING(macos(10.15), ios(13), uikitformac(13), tvos(13));
+    -(BOOL) load MPS_AVAILABLE_STARTING(macos(10.15), ios(13), macCatalyst(13), tvos(13));
     
     /*! @abstract   Alerts the data source that the data is no longer needed
      */
-    -(void) purge MPS_AVAILABLE_STARTING(macos(10.15), ios(13), uikitformac(13), tvos(13));
+    -(void) purge MPS_AVAILABLE_STARTING(macos(10.15), ios(13), macCatalyst(13), tvos(13));
 @end    // MPSCNNInstanceNormalizationDataSource
     
 /*!
@@ -195,7 +195,7 @@
  *                  for each channel:
  *                      y = (x - mean) * gamma / sqrt(variance + epsilon) + beta;
  */
-MPS_CLASS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3))
+MPS_CLASS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), macCatalyst(13.0), tvos(11.3))
 @interface MPSCNNInstanceNormalization : MPSCNNKernel
 /*! @property   epsilon
  *  @abstract   The epsilon value used to bias the variance when normalizing.
@@ -239,12 +239,12 @@
  */
 -(void) reloadDataSource: (__nonnull id<MPSCNNInstanceNormalizationDataSource>) dataSource
 MPS_AVAILABLE_STARTING_BUT_DEPRECATED( "Please use -reloadGammaAndBetaFromDataSource instead.",
-                                      macos(10.13.4, 10.14), ios(11.3,12.0), tvos(11.3, 12.0))  MPS_UNAVAILABLE(uikitformac);
+                                      macos(10.13.4, 10.14), ios(11.3,12.0), tvos(11.3, 12.0))  MPS_UNAVAILABLE(macCatalyst);
 
 /*!
  *  @abstract   Reinitialize the filter using the data source provided at kernel initialization.
  */
--(void) reloadGammaAndBetaFromDataSource MPS_AVAILABLE_STARTING(macos(10.14), ios(12.0), uikitformac(13.0), tvos(12.0));
+-(void) reloadGammaAndBetaFromDataSource MPS_AVAILABLE_STARTING(macos(10.14), ios(12.0), macCatalyst(13.0), tvos(12.0));
 
 /*!
  *  @abstract   Reload data using new gamma and beta terms contained within an
@@ -281,7 +281,7 @@
  *  @discussion This kernel executes a gradient pass corresponding to MPSCNNInstanceNormalization.
  *
  */
-MPS_CLASS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3))
+MPS_CLASS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), macCatalyst(13.0), tvos(11.3))
 @interface MPSCNNInstanceNormalizationGradient : MPSCNNGradientKernel
 
 @end    /* MPSCNNInstanceNormalizationGradient */
diff -ruN /tmp/22092-5719/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSCNNKernel.h /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSCNNKernel.h
--- /tmp/22092-5719/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSCNNKernel.h	2019-07-29 14:47:38.000000000 -0400
+++ /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSCNNKernel.h	2019-07-25 17:47:29.000000000 -0400
@@ -63,7 +63,7 @@
  *              the <MPSDeviceProvider> protocol.  To accomplish this you will likely need to subclass your
  *              unarchiver to add this method.
  */
-MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(10.0), uikitformac(13.0), tvos(10.0))
+MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(10.0), macCatalyst(13.0), tvos(10.0))
 @interface MPSCNNKernel : MPSKernel
 
 /*! @abstract   Standard init with default properties per filter type
@@ -224,11 +224,11 @@
  *              rather than the source coordinate frame.
  */
 @property(readonly, nonatomic) BOOL                     isBackwards
-                    MPS_AVAILABLE_STARTING( macos(10.13), ios(11.0), uikitformac(13.0), tvos(11.0));
+                    MPS_AVAILABLE_STARTING( macos(10.13), ios(11.0), macCatalyst(13.0), tvos(11.0));
 
 /*! @abstract   Returns true if the -encode call modifies the state object it accepts.  */
 @property (readonly, nonatomic) BOOL                    isStateModified
-                    MPS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3));
+                    MPS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), macCatalyst(13.0), tvos(11.3));
 
 /*! @property   padding
  *  @abstract   The padding method used by the filter
@@ -237,13 +237,13 @@
  *              -encode methods that return a MPSImage from the left hand side.
  */
 @property (readwrite, nonatomic, nonnull, retain) id <MPSNNPadding>    padding
-                    MPS_AVAILABLE_STARTING( macos(10.13), ios(11.0), uikitformac(13.0), tvos(11.0));
+                    MPS_AVAILABLE_STARTING( macos(10.13), ios(11.0), macCatalyst(13.0), tvos(11.0));
 
 /*! @abstract   Method to allocate the result image for -encodeToCommandBuffer:sourceImage:
  *  @discussion Default: MPSTemporaryImage.defaultAllocator
  */
 @property (readwrite, nonatomic, retain, nonnull) id <MPSImageAllocator> destinationImageAllocator
-                    MPS_AVAILABLE_STARTING( macos(10.13), ios(11.0), uikitformac(13.0), tvos(11.0));
+                    MPS_AVAILABLE_STARTING( macos(10.13), ios(11.0), macCatalyst(13.0), tvos(11.0));
 
 
 
@@ -258,7 +258,7 @@
  *  @return     A new MPSKernel object, or nil if failure. */
 -(nullable instancetype) initWithCoder:(NSCoder * __nonnull)aDecoder
                                 device:(nonnull id <MTLDevice>) device NS_DESIGNATED_INITIALIZER
-                            MPS_AVAILABLE_STARTING(macos(10.13), ios(11.0), uikitformac(13.0), tvos(11.0));
+                            MPS_AVAILABLE_STARTING(macos(10.13), ios(11.0), macCatalyst(13.0), tvos(11.0));
 
 
 /*! @abstract   Encode a MPSCNNKernel into a command Buffer.  The operation shall proceed out-of-place.
@@ -284,7 +284,7 @@
                   sourceImage: (MPSImage * __nonnull) sourceImage
              destinationState: (MPSState * __nonnull) destinationState
              destinationImage: (MPSImage * __nonnull) destinationImage
-    MPS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3))
+    MPS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), macCatalyst(13.0), tvos(11.3))
     MPS_SWIFT_NAME( encode(commandBuffer:sourceImage:destinationState:destinationImage:));
 
 /*! @abstract   Encode a MPSCNNKernel into a command Buffer.  The operation shall proceed out-of-place.
@@ -298,7 +298,7 @@
 -(void) encodeBatchToCommandBuffer: (nonnull id <MTLCommandBuffer>) commandBuffer
                       sourceImages: (MPSImageBatch * __nonnull) sourceImages
                  destinationImages: (MPSImageBatch * __nonnull) destinationImages
-                MPS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3))
+                MPS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), macCatalyst(13.0), tvos(11.3))
                 MPS_SWIFT_NAME( encodeBatch(commandBuffer:sourceImages:destinationImages:));
 
 /*! @abstract   Encode a MPSCNNKernel with a destination state into a command Buffer.
@@ -314,7 +314,7 @@
                       sourceImages: (MPSImageBatch * __nonnull) sourceImages
                  destinationStates: (MPSStateBatch * __nullable) destinationStates
                  destinationImages: (MPSImageBatch * __nonnull) destinationImages
-                MPS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3))    // added in .5 support update
+                MPS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), macCatalyst(13.0), tvos(11.3))    // added in .5 support update
                 MPS_SWIFT_NAME( encodeBatch(commandBuffer:sourceImages:destinationStates:destinationImages:));
 
 
@@ -339,7 +339,7 @@
  */
 -(MPSImage * __nonnull) encodeToCommandBuffer: (nonnull id <MTLCommandBuffer>) commandBuffer
                                   sourceImage: (MPSImage *  __nonnull) sourceImage
-                    MPS_AVAILABLE_STARTING( macos(10.13), ios(11.0), uikitformac(13.0), tvos(11.0))
+                    MPS_AVAILABLE_STARTING( macos(10.13), ios(11.0), macCatalyst(13.0), tvos(11.0))
                     MPS_SWIFT_NAME( encode(commandBuffer:sourceImage:));
 
 /*! @abstract       Encode a MPSCNNKernel into a command Buffer. Create a texture and state to hold the results and return them.
@@ -366,7 +366,7 @@
                                   sourceImage: (MPSImage *  __nonnull) sourceImage
                              destinationState: (__autoreleasing MPSState * __nullable * __nonnull) outState
                   destinationStateIsTemporary: (BOOL) isTemporary
-        MPS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3))
+        MPS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), macCatalyst(13.0), tvos(11.3))
         MPS_SWIFT_NAME( encode(commandBuffer:sourceImage:destinationState:destinationStateIsTemporary:));
 
 
@@ -391,7 +391,7 @@
  */
 -(MPSImageBatch * __nonnull) encodeBatchToCommandBuffer: (nonnull id <MTLCommandBuffer>) commandBuffer
                                            sourceImages: (MPSImageBatch *  __nonnull) sourceImages
-                        MPS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3))
+                        MPS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), macCatalyst(13.0), tvos(11.3))
                         MPS_SWIFT_NAME( encodeBatch(commandBuffer:sourceImages:));
 
 /*! @abstract       Encode a MPSCNNKernel into a command Buffer. Create a MPSImageBatch and MPSStateBatch to hold the results and return them.
@@ -426,7 +426,7 @@
                                            sourceImages: (MPSImageBatch *  __nonnull) sourceImages
                                       destinationStates: (__autoreleasing MPSStateBatch * __nullable * __nonnull) outStates
                             destinationStateIsTemporary: (BOOL) isTemporary
-                MPS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3))  // added in .5 support update
+                MPS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), macCatalyst(13.0), tvos(11.3))  // added in .5 support update
                 MPS_SWIFT_NAME( encodeBatch(commandBuffer:sourceImages:destinationStates:destinationStateIsTemporary:));
 
 /*! @abstract   Allocate a MPSState (subclass) to hold the results from a -encodeBatchToCommandBuffer... operation
@@ -495,12 +495,12 @@
                                       sourceStates: (NSArray <MPSState *> *__nullable) sourceStates
                                   destinationImage: (MPSImage *__nonnull) destinationImage
                         MPS_SWIFT_NAME( resultState(sourceImage:sourceStates:destinationImage:))
-                        MPS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3));
+                        MPS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), macCatalyst(13.0), tvos(11.3));
 -(MPSStateBatch * __nullable) resultStateBatchForSourceImage: (MPSImageBatch * __nonnull) sourceImage
                                                 sourceStates: (NSArray<MPSStateBatch *> * __nullable) sourceStates
                                             destinationImage: (MPSImageBatch *__nonnull) destinationImage
                         MPS_SWIFT_NAME( resultStateBatch(sourceImage:sourceStates:destinationImage:))
-                        MPS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3));
+                        MPS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), macCatalyst(13.0), tvos(11.3));
 
 
 /*! @abstract   Allocate a temporary MPSState (subclass) to hold the results from a -encodeBatchToCommandBuffer... operation
@@ -571,13 +571,13 @@
                                                   sourceImage: (MPSImage *__nonnull) sourceImage
                                                  sourceStates: (NSArray <MPSState *> *__nullable) sourceStates
                                              destinationImage: (MPSImage *__nonnull) destinationImage
-                         MPS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3))
+                         MPS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), macCatalyst(13.0), tvos(11.3))
                          MPS_SWIFT_NAME( temporaryResultState(commandBuffer:sourceImage:sourceStates:destinationImage:));
 -(MPSStateBatch * __nullable) temporaryResultStateBatchForCommandBuffer: (nonnull id <MTLCommandBuffer>) commandBuffer
                                                             sourceImage: (MPSImageBatch *__nonnull) sourceImage
                                                            sourceStates: (NSArray <MPSStateBatch *> *__nullable) sourceStates
                                                        destinationImage: (MPSImageBatch *__nonnull) destinationImage
-                            MPS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3))
+                            MPS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), macCatalyst(13.0), tvos(11.3))
                             MPS_SWIFT_NAME( temporaryResultStateBatch(commandBuffer:sourceImage:sourceStates:destinationImage:));
 
 /*! @abstract   Returns YES if the same state is used for every operation in a batch
@@ -585,7 +585,7 @@
  *              (and different) state to go with it. Set to YES to avoid allocating
  *              redundant state in the case when the same state is used all the time.
  *              Default: NO    */
--(BOOL)     isResultStateReusedAcrossBatch MPS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3));
+-(BOOL)     isResultStateReusedAcrossBatch MPS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), macCatalyst(13.0), tvos(11.3));
 
 /*! @abstract   Returns YES if the filter must be run over the entire batch before its
  *              results may be used
@@ -616,7 +616,7 @@
  *
  *              Default: NO
  */
--(BOOL)     appendBatchBarrier MPS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3));
+-(BOOL)     appendBatchBarrier MPS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), macCatalyst(13.0), tvos(11.3));
 
 /*! @abstract   Get a suggested destination image descriptor for a source image
  *  @discussion Your application is certainly free to pass in any destinationImage
@@ -695,7 +695,7 @@
  */
 -(MPSImageDescriptor*__nonnull) destinationImageDescriptorForSourceImages: (NSArray<MPSImage *> * __nonnull) sourceImages
                                                              sourceStates: (NSArray<MPSState *> * __nullable) sourceStates
-                                MPS_AVAILABLE_STARTING( macos(10.13), ios(11.0), uikitformac(13.0), tvos(11.0))
+                                MPS_AVAILABLE_STARTING( macos(10.13), ios(11.0), macCatalyst(13.0), tvos(11.0))
                                 MPS_SWIFT_NAME( destinationImageDescriptor(sourceImages:sourceStates:));
 
 
@@ -707,7 +707,7 @@
 -(NSUInteger) encodingStorageSizeForSourceImage: (MPSImage *__nonnull) sourceImage
                                    sourceStates: (NSArray <MPSState *> *__nullable) sourceStates
                                destinationImage: (MPSImage *__nullable) destinationImage
-            MPS_AVAILABLE_STARTING( macos(10.15), ios(13.0), uikitformac(13.0), tvos(13.0))
+            MPS_AVAILABLE_STARTING( macos(10.15), ios(13.0), macCatalyst(13.0), tvos(13.0))
             MPS_SWIFT_NAME( encodingStorageSize(sourceImage:sourceStates:destinationImage:));
 
 /*! @abstract   The size of extra MPS heap storage allocated while the kernel is encoding a batch
@@ -718,7 +718,7 @@
 -(NSUInteger) batchEncodingStorageSizeForSourceImage: (MPSImageBatch * __nonnull) sourceImage
                                         sourceStates: (NSArray<MPSStateBatch *> * __nullable) sourceStates
                                     destinationImage: (MPSImageBatch *__nullable) destinationImage
-            MPS_AVAILABLE_STARTING( macos(10.15), ios(13.0), uikitformac(13.0), tvos(13.0))
+            MPS_AVAILABLE_STARTING( macos(10.15), ios(13.0), macCatalyst(13.0), tvos(13.0))
             MPS_SWIFT_NAME( batchEncodingStorageSize(sourceImage:sourceStates:destinationImage:));
 
 
@@ -731,7 +731,7 @@
  *  @abstract   Describes a convolution neural network kernel.
  *  @discussion A MPSCNNKernel consumes two MPSImages, primary and secondary, and produces one MPSImage.
  */
-MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(11.0), uikitformac(13.0), tvos(11.0))
+MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(11.0), macCatalyst(13.0), tvos(11.0))
 @interface MPSCNNBinaryKernel : MPSKernel
 
 /*! @abstract   Standard init with default properties per filter type
@@ -807,7 +807,7 @@
  *              E.g. if the MPSCNNConvolution inputs 32 channels, and the source has 64 channels, then it is an error to set
  *              primarySourceFeatureChannelOffset > 32.
  */
-@property (readwrite, nonatomic) NSUInteger              primarySourceFeatureChannelOffset MPS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3));
+@property (readwrite, nonatomic) NSUInteger              primarySourceFeatureChannelOffset MPS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), macCatalyst(13.0), tvos(11.3));
 
 /*! @property   secondarySourceFeatureChannelOffset
  *  @abstract   The number of channels in the secondary source MPSImage to skip before reading the input.
@@ -824,7 +824,7 @@
  *              E.g. if the MPSCNNConvolution inputs 32 channels, and the source has 64 channels, then it is an error to set
  *              primarySourceFeatureChannelOffset > 32.
  */
-@property (readwrite, nonatomic) NSUInteger              secondarySourceFeatureChannelOffset MPS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3));
+@property (readwrite, nonatomic) NSUInteger              secondarySourceFeatureChannelOffset MPS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), macCatalyst(13.0), tvos(11.3));
 
 /*! @property   primarySourceFeatureChannelMaxCount
  *  @abstract   The maximum number of channels in the primary source MPSImage to use
@@ -874,7 +874,7 @@
  *              result pixel. If the MPSCNNKernel does not have a filter window, then
  *              1 will be returned.
  */
-@property (readonly, nonatomic) NSUInteger              primaryKernelWidth MPS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3));
+@property (readonly, nonatomic) NSUInteger              primaryKernelWidth MPS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), macCatalyst(13.0), tvos(11.3));
 
 /*! @property   primaryKernelHeight
  *  @abstract   The height of the MPSCNNBinaryKernel filter window
@@ -882,7 +882,7 @@
  *              result pixel. If the MPSCNNKernel does not have a filter window, then
  *              1 will be returned.
  */
-@property (readonly, nonatomic) NSUInteger              primaryKernelHeight MPS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3));
+@property (readonly, nonatomic) NSUInteger              primaryKernelHeight MPS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), macCatalyst(13.0), tvos(11.3));
 
 /*! @property   kernelWidth
  *  @abstract   The width of the MPSCNNBinaryKernel filter window for the second image source
@@ -890,7 +890,7 @@
  *              result pixel. If the MPSCNNBinaryKernel does not have a filter window, then
  *              1 will be returned.
  */
-@property (readonly, nonatomic) NSUInteger              secondaryKernelWidth MPS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3));
+@property (readonly, nonatomic) NSUInteger              secondaryKernelWidth MPS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), macCatalyst(13.0), tvos(11.3));
 
 /*! @property   kernelHeight
  *  @abstract   The height of the MPSCNNBinaryKernel filter window for the second image source
@@ -898,7 +898,7 @@
  *              result pixel. If the MPSCNNBinaryKernel does not have a filter window, then
  *              1 will be returned.
  */
-@property (readonly, nonatomic) NSUInteger              secondaryKernelHeight MPS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3));
+@property (readonly, nonatomic) NSUInteger              secondaryKernelHeight MPS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), macCatalyst(13.0), tvos(11.3));
 
 
 /*! @property   primaryStrideInPixelsX
@@ -906,50 +906,50 @@
  *              for the primary source image
  *  @discussion If the filter does not do up or downsampling, 1 is returned.
  */
-@property(readwrite, nonatomic) NSUInteger              primaryStrideInPixelsX MPS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3));
+@property(readwrite, nonatomic) NSUInteger              primaryStrideInPixelsX MPS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), macCatalyst(13.0), tvos(11.3));
 
 /*! @property   primaryStrideInPixelsY
  *  @abstract   The downsampling (or upsampling if a backwards filter) factor in the vertical dimension
  *              for the primary source image
  *  @discussion If the filter does not do up or downsampling, 1 is returned.
  */
-@property(readwrite, nonatomic) NSUInteger              primaryStrideInPixelsY MPS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3));
+@property(readwrite, nonatomic) NSUInteger              primaryStrideInPixelsY MPS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), macCatalyst(13.0), tvos(11.3));
 
 /*! @property   secondaryStrideInPixelsX
  *  @abstract   The downsampling (or upsampling if a backwards filter) factor in the horizontal dimension
  *              for the secondary source image
  *  @discussion If the filter does not do up or downsampling, 1 is returned.
  */
-@property(readwrite, nonatomic) NSUInteger              secondaryStrideInPixelsX MPS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3));
+@property(readwrite, nonatomic) NSUInteger              secondaryStrideInPixelsX MPS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), macCatalyst(13.0), tvos(11.3));
 
 /*! @property   secondaryStrideInPixelsY
  *  @abstract   The downsampling (or upsampling if a backwards filter) factor in the vertical dimension
  *              for the secondary source image
  *  @discussion If the filter does not do up or downsampling, 1 is returned.
  */
-@property(readwrite, nonatomic) NSUInteger              secondaryStrideInPixelsY MPS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3));
+@property(readwrite, nonatomic) NSUInteger              secondaryStrideInPixelsY MPS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), macCatalyst(13.0), tvos(11.3));
 
 /*! @property   dilationRateX
  *  @abstract   Stride in source coordinates from one kernel tap to the next in the X dimension.
  */
-@property(readonly, nonatomic) NSUInteger               primaryDilationRateX MPS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3));
+@property(readonly, nonatomic) NSUInteger               primaryDilationRateX MPS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), macCatalyst(13.0), tvos(11.3));
 
 /*! @property   dilationRate
  *  @abstract   Stride in source coordinates from one kernel tap to the next in the Y dimension.
  */
-@property(readonly, nonatomic) NSUInteger               primaryDilationRateY MPS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3));
+@property(readonly, nonatomic) NSUInteger               primaryDilationRateY MPS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), macCatalyst(13.0), tvos(11.3));
 
 /*! @property   dilationRateX
  *  @abstract   Stride in source coordinates from one kernel tap to the next in the X dimension.
  *  @discussion As applied to the secondary source image.
  */
-@property(readonly, nonatomic) NSUInteger               secondaryDilationRateX MPS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3));
+@property(readonly, nonatomic) NSUInteger               secondaryDilationRateX MPS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), macCatalyst(13.0), tvos(11.3));
 
 /*! @property   dilationRate
  *  @abstract   Stride in source coordinates from one kernel tap to the next in the Y dimension.
  *  @discussion As applied to the secondary source image.
  */
-@property(readonly, nonatomic) NSUInteger               secondaryDilationRateY MPS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3));
+@property(readonly, nonatomic) NSUInteger               secondaryDilationRateY MPS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), macCatalyst(13.0), tvos(11.3));
 
 
 /*! @property   isBackwards
@@ -960,7 +960,7 @@
 
 /*! @abstract   Returns true if the -encode call modifies the state object it accepts.  */
 @property (readonly, nonatomic) BOOL                    isStateModified
-        MPS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3));
+        MPS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), macCatalyst(13.0), tvos(11.3));
 
 
 /*! @property   padding
@@ -1022,7 +1022,7 @@
                      primaryImages: (MPSImageBatch * __nonnull) primaryImages
                    secondaryImages: (MPSImageBatch * __nonnull) secondaryImages
                  destinationImages: (MPSImageBatch * __nonnull) destinationImages
-                MPS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3))
+                MPS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), macCatalyst(13.0), tvos(11.3))
                 MPS_SWIFT_NAME( encodeBatch(commandBuffer:primaryImages:secondaryImages:destinationImages:));
 
 /*! @abstract       Encode a MPSCNNKernel into a command Buffer. Create a texture to hold the result and return it.
@@ -1070,7 +1070,7 @@
 -(MPSImageBatch * __nonnull) encodeBatchToCommandBuffer: (nonnull id <MTLCommandBuffer>) commandBuffer
                                           primaryImages: (MPSImageBatch * __nonnull) primaryImage
                                         secondaryImages: (MPSImageBatch * __nonnull) secondaryImage
-                        MPS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3))
+                        MPS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), macCatalyst(13.0), tvos(11.3))
                         MPS_SWIFT_NAME( encodeBatch(commandBuffer:primaryImages:secondaryImages:));
 
 /*! @abstract       Encode a MPSCNNKernel into a command Buffer. Create a texture and state to hold the results and return them.
@@ -1101,7 +1101,7 @@
                              destinationState: (__autoreleasing MPSState * __nullable * __nonnull) outState
                   destinationStateIsTemporary: (BOOL) isTemporary
                     MPS_SWIFT_NAME( encode(commandBuffer:primaryImage:secondaryImage:destinationState:destinationStateIsTemporary:))
-                    MPS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3));
+                    MPS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), macCatalyst(13.0), tvos(11.3));
 
 /*! @abstract       Encode a MPSCNNKernel into a command Buffer. Create a texture and state to hold the results and return them.
  *  @discussion     In the first iteration on this method, encodeToCommandBuffer:sourceImage:destinationState:destinationImage:
@@ -1131,7 +1131,7 @@
                                       destinationStates: (__autoreleasing MPSStateBatch * __nullable * __nonnull) outState
                             destinationStateIsTemporary: (BOOL) isTemporary
             MPS_SWIFT_NAME( encodeBatch(commandBuffer:primaryImages:secondaryImages:destinationStates:destinationStateIsTemporary:))
-            MPS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3));
+            MPS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), macCatalyst(13.0), tvos(11.3));
 
 
 
@@ -1173,14 +1173,14 @@
                                        sourceStates: (NSArray <MPSState *> *__nullable) sourceStates
                                    destinationImage: (MPSImage * __nonnull) destinationImage
                             MPS_SWIFT_NAME( resultState(primaryImage:secondaryImage:sourceStates:destinationImage:))
-                            MPS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3));
+                            MPS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), macCatalyst(13.0), tvos(11.3));
 
 -(MPSStateBatch * __nullable) resultStateBatchForPrimaryImage: (MPSImageBatch * __nonnull) primaryImage
                                                secondaryImage: (MPSImageBatch * __nonnull) secondaryImage
                                                  sourceStates: (NSArray <MPSStateBatch *> *__nullable) sourceStates
                                              destinationImage: (MPSImageBatch * __nonnull) destinationImage
                             MPS_SWIFT_NAME( resultStateBatch(primaryImage:secondaryImage:sourceStates:destinationImage:))
-                            MPS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3));
+                            MPS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), macCatalyst(13.0), tvos(11.3));
 
 
 /*! @abstract   Allocate a temporary MPSState (subclass) to hold the results from a -encodeBatchToCommandBuffer... operation
@@ -1223,7 +1223,7 @@
                                                secondaryImage: (MPSImage *__nonnull) secondaryImage
                                                  sourceStates: (NSArray <MPSState *> *__nullable) sourceStates
                                              destinationImage: (MPSImage *__nonnull) destinationImage
-                        MPS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3))
+                        MPS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), macCatalyst(13.0), tvos(11.3))
                         MPS_SWIFT_NAME( temporaryResultState(commandBuffer:primaryImage:secondaryImage:sourceStates:destinationImage:));
 
 -(MPSStateBatch * __nullable) temporaryResultStateBatchForCommandBuffer: (nonnull id <MTLCommandBuffer>) commandBuffer
@@ -1231,7 +1231,7 @@
                                                          secondaryImage: (MPSImageBatch *__nonnull) secondaryImage
                                                            sourceStates: (NSArray <MPSStateBatch *> *__nullable) sourceStates
                                                        destinationImage: (MPSImageBatch *__nonnull) destinationImage
-                        MPS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3))
+                        MPS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), macCatalyst(13.0), tvos(11.3))
                         MPS_SWIFT_NAME( temporaryResultStateBatch(commandBuffer:primaryImage:secondaryImage:sourceStates:destinationImage:));
 
 /*! @abstract   Returns YES if the same state is used for every operation in a batch
@@ -1239,7 +1239,7 @@
  *              (and different) state to go with it. Set to YES to avoid allocating
  *              redundant state in the case when the same state is used all the time.
  *              Default: NO    */
--(BOOL)     isResultStateReusedAcrossBatch MPS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3));
+-(BOOL)     isResultStateReusedAcrossBatch MPS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), macCatalyst(13.0), tvos(11.3));
 
 /*! @abstract   Returns YES if the filter must be run over the entire batch before its
  *              results may be considered complete
@@ -1257,7 +1257,7 @@
  *
  *              Default: NO
  */
--(BOOL)     appendBatchBarrier MPS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3));
+-(BOOL)     appendBatchBarrier MPS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), macCatalyst(13.0), tvos(11.3));
 
 /*! @abstract   Get a suggested destination image descriptor for a source image
  *  @discussion Your application is certainly free to pass in any destinationImage
@@ -1346,7 +1346,7 @@
                                   secondaryImage: (MPSImage *__nonnull) secondaryImage
                                     sourceStates: (NSArray <MPSState *> *__nullable) sourceStates
                                 destinationImage: (MPSImage *__nullable) destinationImage
-    MPS_AVAILABLE_STARTING( macos(10.15), ios(13.0), uikitformac(13.0), tvos(13.0))
+    MPS_AVAILABLE_STARTING( macos(10.15), ios(13.0), macCatalyst(13.0), tvos(13.0))
     MPS_SWIFT_NAME( encodingStorageSize(primaryImage:secondaryImage:sourceStates:destinationImage:));
 
 /*! @abstract   The size of extra MPS heap storage allocated while the kernel is encoding a batch
@@ -1358,7 +1358,7 @@
                                        secondaryImage: (MPSImageBatch * __nonnull) secondaryImage
                                          sourceStates: (NSArray<MPSStateBatch *> * __nullable) sourceStates
                                      destinationImage: (MPSImageBatch *__nullable) destinationImage
-    MPS_AVAILABLE_STARTING( macos(10.15), ios(13.0), uikitformac(13.0), tvos(13.0))
+    MPS_AVAILABLE_STARTING( macos(10.15), ios(13.0), macCatalyst(13.0), tvos(13.0))
     MPS_SWIFT_NAME( batchEncodingStorageSize(primaryImage:secondaryImage:sourceStates:destinationImage:));
 
 @end
@@ -1411,7 +1411,7 @@
  *              is called.
  */
 
-MPS_CLASS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3))
+MPS_CLASS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), macCatalyst(13.0), tvos(11.3))
 @interface MPSCNNGradientKernel : MPSCNNBinaryKernel
 
 /*! @abstract   Standard init with default properties per filter type
@@ -1584,7 +1584,7 @@
  *  @abstract   Describes a  neural network kernel with multiple image sources.
  *  @discussion A MPSCNNKernel consumes multiple MPSImages, possibly a MPSState, and produces one MPSImage.
  */
-MPS_CLASS_AVAILABLE_STARTING( macos(10.15), ios(13.0), uikitformac(13.0), tvos(13.0))
+MPS_CLASS_AVAILABLE_STARTING( macos(10.15), ios(13.0), macCatalyst(13.0), tvos(13.0))
 @interface MPSCNNMultiaryKernel : MPSKernel
 
 /*! @abstract   Standard init with default properties per filter type
diff -ruN /tmp/22092-5719/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSCNNLoss.h /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSCNNLoss.h
--- /tmp/22092-5719/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSCNNLoss.h	2019-07-29 14:47:38.000000000 -0400
+++ /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSCNNLoss.h	2019-07-25 17:56:56.000000000 -0400
@@ -27,7 +27,7 @@
  *              The same descriptor can be used to initialize both the
  *              labels and the optional weights data.
  */
-MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3))
+MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), macCatalyst(13.0), tvos(11.3))
 @interface MPSCNNLossDataDescriptor : NSObject <NSCopying>
 
 /*! @property   layout
@@ -87,7 +87,7 @@
  *              The MPSCNNLoss forward filter populates the MPSCNNLossLabels object
  *              and the MPSNNLossGradient backward filter consumes the state object.
  */
-MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3))
+MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), macCatalyst(13.0), tvos(11.3))
 @interface MPSCNNLossLabels : MPSState
 
 /*!
@@ -165,7 +165,7 @@
                          lossImageSize: (MTLSize) lossImageSize
                            labelsImage: (MPSImage* _Nonnull) labelsImage
                           weightsImage: (MPSImage* _Nullable) weightsImage
-MPS_AVAILABLE_STARTING(macos(10.15.0), ios(13.0), uikitformac(13.0), tvos(13.0))
+MPS_AVAILABLE_STARTING(macos(10.15.0), ios(13.0), macCatalyst(13.0), tvos(13.0))
 NS_DESIGNATED_INITIALIZER;
 
 /*!
@@ -205,7 +205,7 @@
 @end /* MPSCNNLossLabels */
     
 
-typedef NSArray <MPSCNNLossLabels*>  MPSCNNLossLabelsBatch MPS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3));
+typedef NSArray <MPSCNNLossLabels*>  MPSCNNLossLabelsBatch MPS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), macCatalyst(13.0), tvos(11.3));
 
 #pragma mark -
 #pragma mark MPSCNNLossDescriptor
@@ -217,7 +217,7 @@
  *              The same descriptor can be used to initialize both the
  *              MPSCNNLoss and the MPSNNLossGradient filters.
  */
-MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3))
+MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), macCatalyst(13.0), tvos(11.3))
 @interface MPSCNNLossDescriptor : NSObject <NSCopying>
 
 /*! @property   lossType
@@ -500,7 +500,7 @@
  *              The number of output feature channels remains the same as the number of input feature
  *              channels.
  */
-MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3))
+MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), macCatalyst(13.0), tvos(11.3))
 @interface MPSCNNLoss : MPSCNNKernel
 
 /*!
@@ -618,7 +618,7 @@
  *
  *              For details on how to set up the label values and anchorboxes see https://arxiv.org/abs/1612.08242
  */
-MPS_CLASS_AVAILABLE_STARTING(macos(10.14), ios(12), uikitformac(13.0), tvos(12))
+MPS_CLASS_AVAILABLE_STARTING(macos(10.14), ios(12), macCatalyst(13.0), tvos(12))
 @interface MPSCNNYOLOLossDescriptor : NSObject <NSCopying>
 
 /*! @property   XYLossDescriptor
@@ -746,7 +746,7 @@
 @end /* MPSCNNYOLOLossDescriptor */
 
 
-MPS_CLASS_AVAILABLE_STARTING(macos(10.14), ios(12.0), uikitformac(13.0), tvos(12.0))
+MPS_CLASS_AVAILABLE_STARTING(macos(10.14), ios(12.0), macCatalyst(13.0), tvos(12.0))
 @interface MPSCNNYOLOLoss : MPSCNNKernel
 
 /*! @property   lossXY
@@ -861,7 +861,7 @@
  *              NOTE: This filter does not support non-default offset or cliprects and setting them to other
  *              than default values will result in undefined results.
  */
-MPS_CLASS_AVAILABLE_STARTING(macos(10.15.0), ios(13.0), uikitformac(13.0), tvos(13.0))
+MPS_CLASS_AVAILABLE_STARTING(macos(10.15.0), ios(13.0), macCatalyst(13.0), tvos(13.0))
 @interface MPSNNForwardLoss : MPSCNNKernel
 
 /*!
@@ -950,7 +950,7 @@
  *  @dependency This depends on Metal.framework.
  *  @discussion The MPSNNLossGradient filter specifies the gradient filter for @ref MPSNNForwardLoss.
  */
-MPS_CLASS_AVAILABLE_STARTING(macos(10.15.0), ios(13.0), uikitformac(13.0), tvos(13.0))
+MPS_CLASS_AVAILABLE_STARTING(macos(10.15.0), ios(13.0), macCatalyst(13.0), tvos(13.0))
 @interface MPSNNLossGradient : MPSCNNBinaryKernel
 
 /*!
@@ -1069,7 +1069,7 @@
  *                  the MPSCNNMultiplyGradient.
  */
 
-MPS_CLASS_AVAILABLE_STARTING( macos(10.15), ios(13.0), uikitformac(13.0), tvos(13.0))
+MPS_CLASS_AVAILABLE_STARTING( macos(10.15), ios(13.0), macCatalyst(13.0), tvos(13.0))
 @interface  MPSNNInitialGradient : MPSCNNKernel
 
 
diff -ruN /tmp/22092-5719/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSCNNMath.h /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSCNNMath.h
--- /tmp/22092-5719/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSCNNMath.h	2019-07-29 14:47:38.000000000 -0400
+++ /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSCNNMath.h	2019-07-25 17:56:56.000000000 -0400
@@ -30,7 +30,7 @@
  *
  *              The clamp mask is stored internally and is not accessible by the user.
  */
-MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3))
+MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), macCatalyst(13.0), tvos(11.3))
 @interface MPSCNNArithmeticGradientState : MPSNNBinaryGradientState
 
 /*
@@ -45,7 +45,7 @@
 #pragma mark MPSCNNArithmeticGradientStateBatch
 
 typedef NSArray<MPSCNNArithmeticGradientState*> MPSCNNArithmeticGradientStateBatch
-MPS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3));
+MPS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), macCatalyst(13.0), tvos(11.3));
 
 
 #pragma mark -
@@ -94,7 +94,7 @@
  *
  *              You must use one of the sub-classes of MPSImageArithmetic.
  */
-MPS_CLASS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3))
+MPS_CLASS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), macCatalyst(13.0), tvos(11.3))
 @interface MPSCNNArithmetic : MPSCNNBinaryKernel
 
 @property (readwrite, nonatomic) float primaryScale;
@@ -186,7 +186,7 @@
  *              For each pixel in the primary source image (x) and each pixel in a secondary source image (y),
  *              it applies the following function: result = ((primaryScale * x) + (secondaryScale * y)) + bias.
  */
-MPS_CLASS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3))
+MPS_CLASS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), macCatalyst(13.0), tvos(11.3))
 @interface  MPSCNNAdd : MPSCNNArithmetic
 
 /*!
@@ -209,7 +209,7 @@
  *              For each pixel in the primary source image (x) and each pixel in a secondary source image (y),
  *              it applies the following function: result = ((primaryScale * x) - (secondaryScale * y)) + bias.
  */
-MPS_CLASS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3))
+MPS_CLASS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), macCatalyst(13.0), tvos(11.3))
 @interface  MPSCNNSubtract : MPSCNNArithmetic
 
 /*!
@@ -232,7 +232,7 @@
  *              For each pixel in the primary source image (x) and each pixel in a secondary source image (y),
  *              it applies the following function: result = ((primaryScale * x) * (secondaryScale * y)) + bias.
  */
-MPS_CLASS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3))
+MPS_CLASS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), macCatalyst(13.0), tvos(11.3))
 @interface  MPSCNNMultiply : MPSCNNArithmetic
 
 /*!
@@ -255,7 +255,7 @@
  *              For each pixel in the primary source image (x) and each pixel in a secondary source image (y),
  *              it applies the following function: result = ((primaryScale * x) / (secondaryScale * y)) + bias.
  */
-MPS_CLASS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3))
+MPS_CLASS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), macCatalyst(13.0), tvos(11.3))
 @interface  MPSCNNDivide : MPSCNNArithmetic
 
 /*!
@@ -279,12 +279,12 @@
     typedef NS_OPTIONS(NSUInteger, MPSNNComparisonType)
 #endif
 {
-    MPSNNComparisonTypeEqual       MPS_ENUM_AVAILABLE_STARTING( macos(10.14.1), ios(12.1), uikitformac(13.0), tvos(12.1))   MPS_SWIFT_NAME(equal),
-    MPSNNComparisonTypeNotEqual    MPS_ENUM_AVAILABLE_STARTING( macos(10.14.1), ios(12.1), uikitformac(13.0), tvos(12.1))   MPS_SWIFT_NAME(notEqual),
-    MPSNNComparisonTypeLess        MPS_ENUM_AVAILABLE_STARTING( macos(10.14.1), ios(12.1), uikitformac(13.0), tvos(12.1))   MPS_SWIFT_NAME(less),
-    MPSNNComparisonTypeLessOrEqual MPS_ENUM_AVAILABLE_STARTING( macos(10.14.1), ios(12.1), uikitformac(13.0), tvos(12.1))   MPS_SWIFT_NAME(lessOrEqual),
-    MPSNNComparisonTypeGreater     MPS_ENUM_AVAILABLE_STARTING( macos(10.14.1), ios(12.1), uikitformac(13.0), tvos(12.1))   MPS_SWIFT_NAME(greater),
-    MPSNNComparisonTypeGreaterOrEqual  MPS_ENUM_AVAILABLE_STARTING( macos(10.14.1), ios(12.1), uikitformac(13.0), tvos(12.1))   MPS_SWIFT_NAME(greaterOrEqual)
+    MPSNNComparisonTypeEqual       MPS_ENUM_AVAILABLE_STARTING( macos(10.14.1), ios(12.1), macCatalyst(13.0), tvos(12.1))   MPS_SWIFT_NAME(equal),
+    MPSNNComparisonTypeNotEqual    MPS_ENUM_AVAILABLE_STARTING( macos(10.14.1), ios(12.1), macCatalyst(13.0), tvos(12.1))   MPS_SWIFT_NAME(notEqual),
+    MPSNNComparisonTypeLess        MPS_ENUM_AVAILABLE_STARTING( macos(10.14.1), ios(12.1), macCatalyst(13.0), tvos(12.1))   MPS_SWIFT_NAME(less),
+    MPSNNComparisonTypeLessOrEqual MPS_ENUM_AVAILABLE_STARTING( macos(10.14.1), ios(12.1), macCatalyst(13.0), tvos(12.1))   MPS_SWIFT_NAME(lessOrEqual),
+    MPSNNComparisonTypeGreater     MPS_ENUM_AVAILABLE_STARTING( macos(10.14.1), ios(12.1), macCatalyst(13.0), tvos(12.1))   MPS_SWIFT_NAME(greater),
+    MPSNNComparisonTypeGreaterOrEqual  MPS_ENUM_AVAILABLE_STARTING( macos(10.14.1), ios(12.1), macCatalyst(13.0), tvos(12.1))   MPS_SWIFT_NAME(greaterOrEqual)
 };
     
 /*!
@@ -294,7 +294,7 @@
  *              For each pixel in the primary source image (x) and each pixel in a secondary source image (y),
  *              it applies the following function: result = (abs(x-y)) <= threshold
  */
-MPS_CLASS_AVAILABLE_STARTING( macos(10.14.1), ios(12.1), uikitformac(13.0), tvos(12.1))
+MPS_CLASS_AVAILABLE_STARTING( macos(10.14.1), ios(12.1), macCatalyst(13.0), tvos(12.1))
 @interface  MPSNNCompare : MPSCNNArithmetic
 /*! @property   comparisonType
  *  @abstract   The comparison type to use
@@ -385,7 +385,7 @@
  *
  *              You must use one of the sub-classes of MPSImageArithmeticGradient.
  */
-MPS_CLASS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3))
+MPS_CLASS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), macCatalyst(13.0), tvos(11.3))
 @interface MPSCNNArithmeticGradient : MPSCNNGradientKernel
 
 @property (readwrite, nonatomic) float primaryScale;
@@ -454,7 +454,7 @@
  *              combination thereof) to produce the destination image of the size that matches the
  *              primary/secondary input images used in the forward pass.
  */
-MPS_CLASS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3))
+MPS_CLASS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), macCatalyst(13.0), tvos(11.3))
 @interface  MPSCNNAddGradient : MPSCNNArithmeticGradient
 
 /*!
@@ -494,7 +494,7 @@
  *              combination thereof) to produce the destination image of the size that matches the
  *              primary/secondary input images used in the forward pass.
  */
-MPS_CLASS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3))
+MPS_CLASS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), macCatalyst(13.0), tvos(11.3))
 @interface  MPSCNNSubtractGradient : MPSCNNArithmeticGradient
 
 /*!
@@ -535,7 +535,7 @@
  *              combination thereof) to produce the destination image of the size that matches the
  *              primary/secondary input images used in the forward pass.
  */
-MPS_CLASS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3))
+MPS_CLASS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), macCatalyst(13.0), tvos(11.3))
 @interface  MPSCNNMultiplyGradient : MPSCNNArithmeticGradient
 
 /*!
diff -ruN /tmp/22092-5719/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSCNNNeuron.h /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSCNNNeuron.h
--- /tmp/22092-5719/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSCNNNeuron.h	2019-07-29 14:47:38.000000000 -0400
+++ /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSCNNNeuron.h	2019-07-25 17:56:56.000000000 -0400
@@ -82,7 +82,7 @@
  *              https://www.tensorflow.org/api_docs/cc/class/tensorflow/ops/relu6.
  *              For default behavior, set the value of a to 1.0f and the value of b to 6.0f.
  */
-MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3))
+MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), macCatalyst(13.0), tvos(11.3))
 @interface MPSNNNeuronDescriptor : NSObject <NSCopying, NSSecureCoding>
 
 @property (readwrite, nonatomic) MPSCNNNeuronType neuronType;
@@ -181,14 +181,14 @@
  *  MPSCNNNeuronTypeLogarithm       ///< f(x) = log_c(a * x + b)
  *  MPSCNNNeuronTypeGeLU            ///< f(x) = (1.0 + erf(x * sqrt(0.5))) * 0.5 * x
  */
-MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(10.0), uikitformac(13.0), tvos(10.0))
+MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(10.0), macCatalyst(13.0), tvos(10.0))
 @interface  MPSCNNNeuron : MPSCNNKernel
 
-@property (readonly, nonatomic) MPSCNNNeuronType neuronType MPS_AVAILABLE_STARTING(macos(10.13), ios(11.0), uikitformac(13.0), tvos(11.0));
+@property (readonly, nonatomic) MPSCNNNeuronType neuronType MPS_AVAILABLE_STARTING(macos(10.13), ios(11.0), macCatalyst(13.0), tvos(11.0));
 @property (readonly, nonatomic) float a;
 @property (readonly, nonatomic) float b;
 @property (readonly, nonatomic) float c;
-@property (readonly, nonatomic, retain, nullable) NSData* data MPS_AVAILABLE_STARTING(macos(10.13), ios(11.0), uikitformac(13.0), tvos(11.0));
+@property (readonly, nonatomic, retain, nullable) NSData* data MPS_AVAILABLE_STARTING(macos(10.13), ios(11.0), macCatalyst(13.0), tvos(11.0));
 
 /*
  * You must use initWithDevice:neuronDescriptor or use one of the sub-classes of MPSCNNNeuron instead.
@@ -207,7 +207,7 @@
  */
 -(nonnull instancetype) initWithDevice: (nonnull id <MTLDevice>) device
                       neuronDescriptor: (MPSNNNeuronDescriptor* _Nonnull) neuronDescriptor NS_DESIGNATED_INITIALIZER
-MPS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3));
+MPS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), macCatalyst(13.0), tvos(11.3));
 
 /*! @abstract NSSecureCoding compatability
  *  @discussion While the standard NSSecureCoding/NSCoding method
@@ -262,7 +262,7 @@
  * The result of the above operation is multiplied with the gradient, computed
  * by the preceeding filter (going backwards).
  */
-MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3))
+MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), macCatalyst(13.0), tvos(11.3))
 @interface MPSCNNNeuronGradient : MPSCNNGradientKernel
 
 @property (readonly, nonatomic) MPSCNNNeuronType neuronType;
@@ -288,7 +288,7 @@
  */
 -(nonnull instancetype) initWithDevice: (nonnull id <MTLDevice>) device
                       neuronDescriptor: (MPSNNNeuronDescriptor* _Nonnull) neuronDescriptor NS_DESIGNATED_INITIALIZER
-MPS_AVAILABLE_STARTING(macos(10.13), ios(11.0), uikitformac(13.0), tvos(11.0));
+MPS_AVAILABLE_STARTING(macos(10.13), ios(11.0), macCatalyst(13.0), tvos(11.0));
 
 /*! @abstract NSSecureCoding compatability
  *  @discussion While the standard NSSecureCoding/NSCoding method
@@ -314,7 +314,7 @@
  *  @dependency This depends on Metal.framework
  *  @discussion Specifies the linear neuron filter. For each pixel, applies the following function: f(x) = a * x + b
  */
-MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(10.0), uikitformac(13.0), tvos(10.0))
+MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(10.0), macCatalyst(13.0), tvos(10.0))
 @interface  MPSCNNNeuronLinear : MPSCNNNeuron
 
 /*!
@@ -328,7 +328,7 @@
                                      a: (float) a
                                      b: (float) b NS_DESIGNATED_INITIALIZER
                 MPS_AVAILABLE_STARTING_BUT_DEPRECATED(  "Please use MPSCNNNeuron initWithDevice:neuronDescriptor.",
-                                                      macos(10.13, 10.14), ios(10.0, 12.0), tvos(10.0, 12.0))  MPS_UNAVAILABLE(uikitformac);
+                                                      macos(10.13, 10.14), ios(10.0, 12.0), tvos(10.0, 12.0))  MPS_UNAVAILABLE(macCatalyst);
 
 /*
  * You must use initWithDevice:a:b instead
@@ -347,7 +347,7 @@
  *              This is called Leaky ReLU in literature. Some literature defines
  *              classical ReLU as max(0, x). If you want this behavior, simply pass a = 0
  */
-MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(10.0), uikitformac(13.0), tvos(10.0))
+MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(10.0), macCatalyst(13.0), tvos(10.0))
 @interface  MPSCNNNeuronReLU : MPSCNNNeuron
 
 /*!
@@ -359,7 +359,7 @@
 -(nonnull instancetype) initWithDevice: (nonnull id <MTLDevice>) device
                                      a: (float) a NS_DESIGNATED_INITIALIZER
     MPS_AVAILABLE_STARTING_BUT_DEPRECATED(  "Please use MPSCNNNeuron initWithDevice:neuronDescriptor.",
-                                      macos(10.13, 10.14), ios(10.0, 12.0), tvos(10.0, 12.0))  MPS_UNAVAILABLE(uikitformac);
+                                      macos(10.13, 10.14), ios(10.0, 12.0), tvos(10.0, 12.0))  MPS_UNAVAILABLE(macCatalyst);
 
 
 /*
@@ -380,7 +380,7 @@
  *              this to ReLu where parameter a is shared across all channels.
  *              See https://arxiv.org/pdf/1502.01852.pdf for details.
  */
-MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(11.0), uikitformac(13.0), tvos(11.0))
+MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(11.0), macCatalyst(13.0), tvos(11.0))
 @interface  MPSCNNNeuronPReLU : MPSCNNNeuron
 
 /*!
@@ -395,7 +395,7 @@
                                      a: (const float* _Nonnull) a
                                  count: (NSUInteger) count NS_DESIGNATED_INITIALIZER
             MPS_AVAILABLE_STARTING_BUT_DEPRECATED(  "Please use MPSCNNNeuron initWithDevice:neuronDescriptor.",
-                                      macos(10.13, 10.14), ios(10.0, 12.0), tvos(10.0, 12.0))  MPS_UNAVAILABLE(uikitformac);
+                                      macos(10.13, 10.14), ios(10.0, 12.0), tvos(10.0, 12.0))  MPS_UNAVAILABLE(macCatalyst);
 
 
 /*
@@ -411,7 +411,7 @@
  *  @dependency This depends on Metal.framework
  *  @discussion Specifies the sigmoid neuron filter.  For each pixel, applies the following function: f(x) = 1 / (1 + e^-x)
  */
-MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(10.0), uikitformac(13.0), tvos(10.0))
+MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(10.0), macCatalyst(13.0), tvos(10.0))
 @interface  MPSCNNNeuronSigmoid : MPSCNNNeuron
 
 /*!
@@ -421,7 +421,7 @@
  */
 -(nonnull instancetype) initWithDevice: (nonnull id <MTLDevice>) device NS_DESIGNATED_INITIALIZER
                 MPS_AVAILABLE_STARTING_BUT_DEPRECATED(  "Please use MPSCNNNeuron initWithDevice:neuronDescriptor.",
-                                      macos(10.13, 10.14), ios(10.0, 12.0), tvos(10.0, 12.0))  MPS_UNAVAILABLE(uikitformac);
+                                      macos(10.13, 10.14), ios(10.0, 12.0), tvos(10.0, 12.0))  MPS_UNAVAILABLE(macCatalyst);
 
 
 @end    /* MPSCNNNeuronSigmoid */
@@ -432,7 +432,7 @@
  *  @dependency This depends on Metal.framework
  *  @discussion Specifies the hard sigmoid neuron filter.  For each pixel, applies the following function: f(x) = clamp((a * x) + b, 0, 1)
  */
-MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(11.0), uikitformac(13.0), tvos(11.0))
+MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(11.0), macCatalyst(13.0), tvos(11.0))
 @interface  MPSCNNNeuronHardSigmoid : MPSCNNNeuron
 
 /*!
@@ -446,7 +446,7 @@
                                      a: (float) a
                                      b: (float) b NS_DESIGNATED_INITIALIZER
                 MPS_AVAILABLE_STARTING_BUT_DEPRECATED(  "Please use MPSCNNNeuron initWithDevice:neuronDescriptor.",
-                                      macos(10.13, 10.14), ios(10.0, 12.0), tvos(10.0, 12.0))  MPS_UNAVAILABLE(uikitformac);
+                                      macos(10.13, 10.14), ios(10.0, 12.0), tvos(10.0, 12.0))  MPS_UNAVAILABLE(macCatalyst);
 
 /*
  * Use initWithDevice:a:b: instead
@@ -462,7 +462,7 @@
  *  @discussion Specifies the hyperbolic tangent neuron filter.
  *              For each pixel, applies the following function: f(x) = a * tanh(b * x)
  */
-MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(10.0), uikitformac(13.0), tvos(10.0))
+MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(10.0), macCatalyst(13.0), tvos(10.0))
 @interface  MPSCNNNeuronTanH : MPSCNNNeuron
 
 /*!
@@ -476,7 +476,7 @@
                                      a: (float) a
                                      b: (float) b NS_DESIGNATED_INITIALIZER
             MPS_AVAILABLE_STARTING_BUT_DEPRECATED(  "Please use MPSCNNNeuron initWithDevice:neuronDescriptor.",
-                                      macos(10.13, 10.14), ios(10.0, 12.0), tvos(10.0, 12.0))  MPS_UNAVAILABLE(uikitformac);
+                                      macos(10.13, 10.14), ios(10.0, 12.0), tvos(10.0, 12.0))  MPS_UNAVAILABLE(macCatalyst);
 
 /*
  * Use initWithDevice:a:b: instead
@@ -491,7 +491,7 @@
  *  @dependency This depends on Metal.framework
  *  @discussion Specifies the absolute neuron filter.  For each pixel, applies the following function: f(x) = | x |
  */
-MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(10.0), uikitformac(13.0), tvos(10.0))
+MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(10.0), macCatalyst(13.0), tvos(10.0))
 @interface  MPSCNNNeuronAbsolute : MPSCNNNeuron
 
 /*!
@@ -501,7 +501,7 @@
  */
 -(nonnull instancetype) initWithDevice: (nonnull id <MTLDevice>) device NS_DESIGNATED_INITIALIZER
             MPS_AVAILABLE_STARTING_BUT_DEPRECATED(  "Please use MPSCNNNeuron initWithDevice:neuronDescriptor.",
-                                      macos(10.13, 10.14), ios(10.0, 12.0), tvos(10.0, 12.0))  MPS_UNAVAILABLE(uikitformac);
+                                      macos(10.13, 10.14), ios(10.0, 12.0), tvos(10.0, 12.0))  MPS_UNAVAILABLE(macCatalyst);
 
 
 @end    /* MPSCNNNeuronAbsolute */
@@ -513,7 +513,7 @@
  *  @discussion Specifies the parametric softplus neuron filter.
  *              For each pixel, applies the following function: f(x) = a * log(1 + e^(b * x))
  */
-MPS_CLASS_AVAILABLE_STARTING(macos(10.13), ios(11.0), uikitformac(13.0), tvos(11.0))
+MPS_CLASS_AVAILABLE_STARTING(macos(10.13), ios(11.0), macCatalyst(13.0), tvos(11.0))
 @interface  MPSCNNNeuronSoftPlus : MPSCNNNeuron
 
 /*!
@@ -527,7 +527,7 @@
                                      a: (float) a
                                      b: (float) b NS_DESIGNATED_INITIALIZER
         MPS_AVAILABLE_STARTING_BUT_DEPRECATED(  "Please use MPSCNNNeuron initWithDevice:neuronDescriptor.",
-                                      macos(10.13, 10.14), ios(10.0, 12.0), tvos(10.0, 12.0))  MPS_UNAVAILABLE(uikitformac);
+                                      macos(10.13, 10.14), ios(10.0, 12.0), tvos(10.0, 12.0))  MPS_UNAVAILABLE(macCatalyst);
 
 /*
  * Use initWithDevice:a:b: instead
@@ -543,7 +543,7 @@
  *  @discussion Specifies the softsign neuron filter.
  *              For each pixel, applies the following function: f(x) = x / (1 + abs(x))
  */
-MPS_CLASS_AVAILABLE_STARTING(macos(10.13), ios(11.0), uikitformac(13.0), tvos(11.0))
+MPS_CLASS_AVAILABLE_STARTING(macos(10.13), ios(11.0), macCatalyst(13.0), tvos(11.0))
 @interface  MPSCNNNeuronSoftSign : MPSCNNNeuron
 
 /*!
@@ -553,7 +553,7 @@
  */
 -(nonnull instancetype) initWithDevice: (nonnull id <MTLDevice>) device NS_DESIGNATED_INITIALIZER
         MPS_AVAILABLE_STARTING_BUT_DEPRECATED(  "Please use MPSCNNNeuron initWithDevice:neuronDescriptor.",
-                                      macos(10.13, 10.14), ios(10.0, 12.0), tvos(10.0, 12.0))  MPS_UNAVAILABLE(uikitformac);
+                                      macos(10.13, 10.14), ios(10.0, 12.0), tvos(10.0, 12.0))  MPS_UNAVAILABLE(macCatalyst);
 
 
 @end    /* MPSCNNNeuronSoftSign */
@@ -566,7 +566,7 @@
  *              For each pixel, applies the following function: f(x) = [ a * (exp(x) - 1), x <  0
  *                                                                     [ x               , x >= 0
  */
-MPS_CLASS_AVAILABLE_STARTING(macos(10.13), ios(11.0), uikitformac(13.0), tvos(11.0))
+MPS_CLASS_AVAILABLE_STARTING(macos(10.13), ios(11.0), macCatalyst(13.0), tvos(11.0))
 @interface  MPSCNNNeuronELU : MPSCNNNeuron
 
 /*!
@@ -578,7 +578,7 @@
 -(nonnull instancetype) initWithDevice: (nonnull id <MTLDevice>) device
                                      a: (float) a NS_DESIGNATED_INITIALIZER
     MPS_AVAILABLE_STARTING_BUT_DEPRECATED(  "Please use MPSCNNNeuron initWithDevice:neuronDescriptor.",
-                                      macos(10.13, 10.14), ios(10.0, 12.0), tvos(10.0, 12.0))  MPS_UNAVAILABLE(uikitformac);
+                                      macos(10.13, 10.14), ios(10.0, 12.0), tvos(10.0, 12.0))  MPS_UNAVAILABLE(macCatalyst);
 
 /*
  * Use initWithDevice:a: instead
@@ -600,7 +600,7 @@
  *              https://www.tensorflow.org/api_docs/cc/class/tensorflow/ops/relu6.
  *
  */
-MPS_CLASS_AVAILABLE_STARTING(macos(10.13), ios(11.0), uikitformac(13.0), tvos(11.0))
+MPS_CLASS_AVAILABLE_STARTING(macos(10.13), ios(11.0), macCatalyst(13.0), tvos(11.0))
 @interface  MPSCNNNeuronReLUN : MPSCNNNeuron
 
 /*!
@@ -614,7 +614,7 @@
                                      a: (float) a
                                      b: (float) b NS_DESIGNATED_INITIALIZER
         MPS_AVAILABLE_STARTING_BUT_DEPRECATED(  "Please use MPSCNNNeuron initWithDevice:neuronDescriptor.",
-                                      macos(10.13, 10.14), ios(10.0, 12.0), tvos(10.0, 12.0))  MPS_UNAVAILABLE(uikitformac);
+                                      macos(10.13, 10.14), ios(10.0, 12.0), tvos(10.0, 12.0))  MPS_UNAVAILABLE(macCatalyst);
 
 /*
  * Use initWithDevice:a: instead
@@ -631,7 +631,7 @@
  *              For each pixel, applies the following function: f(x) = (a * x + b) ^ c.
  *
  */
-MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3))
+MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), macCatalyst(13.0), tvos(11.3))
 @interface  MPSCNNNeuronPower : MPSCNNNeuron
 
 /*!
@@ -647,7 +647,7 @@
                                      b: (float) b
                                      c: (float) c NS_DESIGNATED_INITIALIZER
     MPS_AVAILABLE_STARTING_BUT_DEPRECATED(  "Please use MPSCNNNeuron initWithDevice:neuronDescriptor.",
-                                      macos(10.13, 10.14), ios(10.0, 12.0), tvos(10.0, 12.0))  MPS_UNAVAILABLE(uikitformac);
+                                      macos(10.13, 10.14), ios(10.0, 12.0), tvos(10.0, 12.0))  MPS_UNAVAILABLE(macCatalyst);
 
 /*
  * Use initWithDevice:a:b:c instead
@@ -665,7 +665,7 @@
  *
  *              If the value of c is -1.0f, the base (c) is set to e.
  */
-MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3))
+MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), macCatalyst(13.0), tvos(11.3))
 @interface  MPSCNNNeuronExponential : MPSCNNNeuron
 
 /*!
@@ -681,7 +681,7 @@
                                      b: (float) b
                                      c: (float) c NS_DESIGNATED_INITIALIZER
     MPS_AVAILABLE_STARTING_BUT_DEPRECATED(  "Please use MPSCNNNeuron initWithDevice:neuronDescriptor.",
-                                      macos(10.13, 10.14), ios(10.0, 12.0), tvos(10.0, 12.0))  MPS_UNAVAILABLE(uikitformac);
+                                      macos(10.13, 10.14), ios(10.0, 12.0), tvos(10.0, 12.0))  MPS_UNAVAILABLE(macCatalyst);
 
 /*
  * Use initWithDevice:a:b:c instead
@@ -699,7 +699,7 @@
  *
  *              If the value of c is -1.0f, the base (c) is set to e.
  */
-MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3))
+MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), macCatalyst(13.0), tvos(11.3))
 @interface  MPSCNNNeuronLogarithm : MPSCNNNeuron
 
 /*!
@@ -715,7 +715,7 @@
                                      b: (float) b
                                      c: (float) c NS_DESIGNATED_INITIALIZER
     MPS_AVAILABLE_STARTING_BUT_DEPRECATED(  "Please use MPSCNNNeuron initWithDevice:neuronDescriptor.",
-                                      macos(10.13, 10.14), ios(10.0, 12.0), tvos(10.0, 12.0))  MPS_UNAVAILABLE(uikitformac);
+                                      macos(10.13, 10.14), ios(10.0, 12.0), tvos(10.0, 12.0))  MPS_UNAVAILABLE(macCatalyst);
 
 /*
  * Use initWithDevice:a:b:c instead
diff -ruN /tmp/22092-5719/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSCNNNeuronType.h /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSCNNNeuronType.h
--- /tmp/22092-5719/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSCNNNeuronType.h	2019-07-29 14:47:38.000000000 -0400
+++ /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSCNNNeuronType.h	2019-07-25 17:56:56.000000000 -0400
@@ -18,25 +18,25 @@
 typedef NS_ENUM(int32_t, MPSCNNNeuronType)
 #endif
 {
-    MPSCNNNeuronTypeNone            MPS_ENUM_AVAILABLE_STARTING(macos(10.13), ios(11.0), uikitformac(13.0), tvos(11.0)) MPS_SWIFT_NAME(none) = 0, ///< f(x) = x
-    MPSCNNNeuronTypeReLU            MPS_ENUM_AVAILABLE_STARTING(macos(10.13), ios(11.0), uikitformac(13.0), tvos(11.0)), ///< f(x) = x >= 0 ? x : a * x;  rectified linear unit
-    MPSCNNNeuronTypeLinear          MPS_ENUM_AVAILABLE_STARTING(macos(10.13), ios(11.0), uikitformac(13.0), tvos(11.0)), ///< f(x) = a * x + b
-    MPSCNNNeuronTypeSigmoid         MPS_ENUM_AVAILABLE_STARTING(macos(10.13), ios(11.0), uikitformac(13.0), tvos(11.0)), ///< f(x) = 1 / (1 + e^-x)
-    MPSCNNNeuronTypeHardSigmoid     MPS_ENUM_AVAILABLE_STARTING(macos(10.13), ios(11.0), uikitformac(13.0), tvos(11.0)), ///< f(x) = clamp((x * a) + b, 0, 1)
-    MPSCNNNeuronTypeTanH            MPS_ENUM_AVAILABLE_STARTING(macos(10.13), ios(11.0), uikitformac(13.0), tvos(11.0)), ///< f(x) = a * tanh(b * x)
-    MPSCNNNeuronTypeAbsolute        MPS_ENUM_AVAILABLE_STARTING(macos(10.13), ios(11.0), uikitformac(13.0), tvos(11.0)), ///< f(x) = fabs(x)
-    MPSCNNNeuronTypeSoftPlus        MPS_ENUM_AVAILABLE_STARTING(macos(10.13), ios(11.0), uikitformac(13.0), tvos(11.0)), ///< f(x) = a * log(1 + e^(b * x))
-    MPSCNNNeuronTypeSoftSign        MPS_ENUM_AVAILABLE_STARTING(macos(10.13), ios(11.0), uikitformac(13.0), tvos(11.0)), ///< f(x) = x / (1 + abs(x))
-    MPSCNNNeuronTypeELU             MPS_ENUM_AVAILABLE_STARTING(macos(10.13), ios(11.0), uikitformac(13.0), tvos(11.0)), ///< f(x) = x >= 0 ? x : a * (exp(x) - 1); exponential linear unit
-    MPSCNNNeuronTypePReLU           MPS_ENUM_AVAILABLE_STARTING(macos(10.13), ios(11.0), uikitformac(13.0), tvos(11.0)), ///< Same as ReLU except parameter a is per channel; parameterized rectified linear unit
-    MPSCNNNeuronTypeReLUN           MPS_ENUM_AVAILABLE_STARTING(macos(10.13), ios(11.0), uikitformac(13.0), tvos(11.0)), ///< f(x) = min((x >= 0 ? x : a * x), b); clamped rectified liniear unit
-    MPSCNNNeuronTypePower           MPS_ENUM_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3)), ///< f(x) = (a * x + b) ^ c
-    MPSCNNNeuronTypeExponential     MPS_ENUM_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3)), ///< f(x) = c ^ (a * x + b)
-    MPSCNNNeuronTypeLogarithm       MPS_ENUM_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3)), ///< f(x) = log_c(a * x + b)
-    MPSCNNNeuronTypeGeLU            MPS_ENUM_AVAILABLE_STARTING(macos(10.15), ios(13.0), uikitformac(13.0), tvos(13.0)), ///< f(x) = (1.0 + erf(x * sqrt(0.5))) * 0.5 * x
+    MPSCNNNeuronTypeNone            MPS_ENUM_AVAILABLE_STARTING(macos(10.13), ios(11.0), macCatalyst(13.0), tvos(11.0)) MPS_SWIFT_NAME(none) = 0, ///< f(x) = x
+    MPSCNNNeuronTypeReLU            MPS_ENUM_AVAILABLE_STARTING(macos(10.13), ios(11.0), macCatalyst(13.0), tvos(11.0)), ///< f(x) = x >= 0 ? x : a * x;  rectified linear unit
+    MPSCNNNeuronTypeLinear          MPS_ENUM_AVAILABLE_STARTING(macos(10.13), ios(11.0), macCatalyst(13.0), tvos(11.0)), ///< f(x) = a * x + b
+    MPSCNNNeuronTypeSigmoid         MPS_ENUM_AVAILABLE_STARTING(macos(10.13), ios(11.0), macCatalyst(13.0), tvos(11.0)), ///< f(x) = 1 / (1 + e^-x)
+    MPSCNNNeuronTypeHardSigmoid     MPS_ENUM_AVAILABLE_STARTING(macos(10.13), ios(11.0), macCatalyst(13.0), tvos(11.0)), ///< f(x) = clamp((x * a) + b, 0, 1)
+    MPSCNNNeuronTypeTanH            MPS_ENUM_AVAILABLE_STARTING(macos(10.13), ios(11.0), macCatalyst(13.0), tvos(11.0)), ///< f(x) = a * tanh(b * x)
+    MPSCNNNeuronTypeAbsolute        MPS_ENUM_AVAILABLE_STARTING(macos(10.13), ios(11.0), macCatalyst(13.0), tvos(11.0)), ///< f(x) = fabs(x)
+    MPSCNNNeuronTypeSoftPlus        MPS_ENUM_AVAILABLE_STARTING(macos(10.13), ios(11.0), macCatalyst(13.0), tvos(11.0)), ///< f(x) = a * log(1 + e^(b * x))
+    MPSCNNNeuronTypeSoftSign        MPS_ENUM_AVAILABLE_STARTING(macos(10.13), ios(11.0), macCatalyst(13.0), tvos(11.0)), ///< f(x) = x / (1 + abs(x))
+    MPSCNNNeuronTypeELU             MPS_ENUM_AVAILABLE_STARTING(macos(10.13), ios(11.0), macCatalyst(13.0), tvos(11.0)), ///< f(x) = x >= 0 ? x : a * (exp(x) - 1); exponential linear unit
+    MPSCNNNeuronTypePReLU           MPS_ENUM_AVAILABLE_STARTING(macos(10.13), ios(11.0), macCatalyst(13.0), tvos(11.0)), ///< Same as ReLU except parameter a is per channel; parameterized rectified linear unit
+    MPSCNNNeuronTypeReLUN           MPS_ENUM_AVAILABLE_STARTING(macos(10.13), ios(11.0), macCatalyst(13.0), tvos(11.0)), ///< f(x) = min((x >= 0 ? x : a * x), b); clamped rectified liniear unit
+    MPSCNNNeuronTypePower           MPS_ENUM_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), macCatalyst(13.0), tvos(11.3)), ///< f(x) = (a * x + b) ^ c
+    MPSCNNNeuronTypeExponential     MPS_ENUM_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), macCatalyst(13.0), tvos(11.3)), ///< f(x) = c ^ (a * x + b)
+    MPSCNNNeuronTypeLogarithm       MPS_ENUM_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), macCatalyst(13.0), tvos(11.3)), ///< f(x) = log_c(a * x + b)
+    MPSCNNNeuronTypeGeLU            MPS_ENUM_AVAILABLE_STARTING(macos(10.15), ios(13.0), macCatalyst(13.0), tvos(13.0)), ///< f(x) = (1.0 + erf(x * sqrt(0.5))) * 0.5 * x
 
     // must be last
-    MPSCNNNeuronTypeCount           MPS_ENUM_AVAILABLE_STARTING(macos(10.13), ios(11.0), uikitformac(13.0), tvos(11.0)), ///< holds the number of MPSCNNNeuronTypes
+    MPSCNNNeuronTypeCount           MPS_ENUM_AVAILABLE_STARTING(macos(10.13), ios(11.0), macCatalyst(13.0), tvos(11.0)), ///< holds the number of MPSCNNNeuronTypes
 }
 #if defined(DOXYGEN) || defined(__METAL_VERSION__)
     MPSCNNNeuronType
diff -ruN /tmp/22092-5719/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSCNNNormalization.h /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSCNNNormalization.h
--- /tmp/22092-5719/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSCNNNormalization.h	2019-07-29 14:47:38.000000000 -0400
+++ /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSCNNNormalization.h	2019-07-25 17:55:29.000000000 -0400
@@ -32,7 +32,7 @@
  *              parameters delta and alpha does not result in a situation where the denominator
  *              becomes zero - in such situations the resulting pixel-value is undefined.
  */
-MPS_CLASS_AVAILABLE_STARTING( macos(10.12), ios(10.0), uikitformac(13.0), tvos(10.0))
+MPS_CLASS_AVAILABLE_STARTING( macos(10.12), ios(10.0), macCatalyst(13.0), tvos(10.0))
 @interface MPSCNNSpatialNormalization : MPSCNNKernel
 
 /*! @property   alpha
@@ -75,7 +75,7 @@
  */
 -(nullable instancetype) initWithCoder:(NSCoder * __nonnull)aDecoder
                                 device:(nonnull id <MTLDevice>) device NS_DESIGNATED_INITIALIZER
-                    MPS_AVAILABLE_STARTING(macos(10.13), ios(11.0), uikitformac(13.0), tvos(11.0));
+                    MPS_AVAILABLE_STARTING(macos(10.13), ios(11.0), macCatalyst(13.0), tvos(11.0));
 
 /*
  * Use initWithDevice:kernelWidth:kernelHeight instead
@@ -112,7 +112,7 @@
  *              For correct gradient computation all parameters must be the same as the original normalization filter.
  */
 
-MPS_CLASS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3))
+MPS_CLASS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), macCatalyst(13.0), tvos(11.3))
 @interface MPSCNNSpatialNormalizationGradient : MPSCNNGradientKernel
 
 /*! @property   alpha
@@ -188,7 +188,7 @@
  *              against tiny variances is to regulate the expression with a small value for delta, for example
  *              delta = 1/1024 = 0.0009765625.
  */
-MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(10.0), uikitformac(13.0), tvos(10.0))
+MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(10.0), macCatalyst(13.0), tvos(10.0))
 @interface MPSCNNLocalContrastNormalization : MPSCNNKernel
 
 /*! @property   alpha
@@ -252,7 +252,7 @@
  */
 -(nullable instancetype) initWithCoder:(NSCoder * __nonnull)aDecoder
                                 device:(nonnull id <MTLDevice>) device NS_DESIGNATED_INITIALIZER
-                    MPS_AVAILABLE_STARTING(macos(10.13), ios(11.0), uikitformac(13.0), tvos(11.0));
+                    MPS_AVAILABLE_STARTING(macos(10.13), ios(11.0), macCatalyst(13.0), tvos(11.0));
 
 /*
  * Use initWithDevice:kernelWidth:kernelHeight instead
@@ -299,7 +299,7 @@
  *
  *              For correct gradient computation all parameters must be the same as the original normalization filter.
  */
-MPS_CLASS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3))
+MPS_CLASS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), macCatalyst(13.0), tvos(11.3))
 @interface MPSCNNLocalContrastNormalizationGradient : MPSCNNGradientKernel
 
 /*! @property   alpha
@@ -389,7 +389,7 @@
  *              parameters delta and alpha does not result in a situation where the denominator
  *              becomes zero - in such situations the resulting pixel-value is undefined.
  */
-MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(10.0), uikitformac(13.0), tvos(10.0))
+MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(10.0), macCatalyst(13.0), tvos(10.0))
 @interface MPSCNNCrossChannelNormalization : MPSCNNKernel
 
 /*! @property   alpha
@@ -435,7 +435,7 @@
  */
 -(nullable instancetype) initWithCoder:(NSCoder * __nonnull)aDecoder
                                 device:(nonnull id <MTLDevice>) device NS_DESIGNATED_INITIALIZER
-                    MPS_AVAILABLE_STARTING(macos(10.13), ios(11.0), uikitformac(13.0), tvos(11.0));
+                    MPS_AVAILABLE_STARTING(macos(10.13), ios(11.0), macCatalyst(13.0), tvos(11.0));
 
 
 /*
@@ -473,7 +473,7 @@
  *
  *              For correct gradient computation all parameters must be the same as the original normalization filter.
  */
-MPS_CLASS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3))
+MPS_CLASS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), macCatalyst(13.0), tvos(11.3))
 @interface MPSCNNCrossChannelNormalizationGradient : MPSCNNGradientKernel
 
 /*! @property   alpha
diff -ruN /tmp/22092-5719/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSCNNNormalizationWeights.h /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSCNNNormalizationWeights.h
--- /tmp/22092-5719/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSCNNNormalizationWeights.h	2019-07-29 14:47:38.000000000 -0400
+++ /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSCNNNormalizationWeights.h	2019-07-25 17:56:55.000000000 -0400
@@ -21,7 +21,7 @@
  *               and bias in either an MPSCNNInstanceNormalization or MPSCNNBatchNormalization
  *               operation.
  */
-MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3))
+MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), macCatalyst(13.0), tvos(11.3))
 @interface MPSCNNNormalizationGammaAndBetaState : MPSState
 
 /*! @property   gamma
diff -ruN /tmp/22092-5719/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSCNNPooling.h /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSCNNPooling.h
--- /tmp/22092-5719/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSCNNPooling.h	2019-07-29 14:47:38.000000000 -0400
+++ /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSCNNPooling.h	2019-07-25 17:47:35.000000000 -0400
@@ -24,7 +24,7 @@
  *              rectangles (overlapping or non-overlapping) and, for each such sub-region, outputs a value.
  *              The pooling operation is used in computer vision to reduce the dimensionality of intermediate representations.
  */
-MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(10.0), uikitformac(13.0), tvos(10.0))
+MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(10.0), macCatalyst(13.0), tvos(10.0))
 @interface  MPSCNNPooling : MPSCNNKernel
 
 
@@ -64,7 +64,7 @@
  */
 -(nullable instancetype) initWithCoder:(NSCoder * __nonnull)aDecoder
                                 device:(nonnull id <MTLDevice>) device NS_DESIGNATED_INITIALIZER
-MPS_AVAILABLE_STARTING(macos(10.13), ios(11.0), uikitformac(13.0), tvos(11.0));
+MPS_AVAILABLE_STARTING(macos(10.13), ios(11.0), macCatalyst(13.0), tvos(11.0));
 
 
 
@@ -198,7 +198,7 @@
  *  @discussion Specifies the max pooling filter.  For each pixel, returns the maximum value of pixels
  *              in the kernelWidth x kernelHeight filter region.
  */
-MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(10.0), uikitformac(13.0), tvos(10.0))
+MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(10.0), macCatalyst(13.0), tvos(10.0))
 @interface  MPSCNNPoolingMax : MPSCNNPooling
 
 /*!
@@ -225,7 +225,7 @@
  */
 -(nullable instancetype) initWithCoder:(NSCoder * __nonnull)aDecoder
                                 device:(nonnull id <MTLDevice>) device NS_DESIGNATED_INITIALIZER
-MPS_AVAILABLE_STARTING(macos(10.13), ios(11.0), uikitformac(13.0), tvos(11.0));
+MPS_AVAILABLE_STARTING(macos(10.13), ios(11.0), macCatalyst(13.0), tvos(11.0));
 
 @end    /* MPSCNNPoolingMax */
 
@@ -241,7 +241,7 @@
  *              average. In case the filtering window is entirely outside the source image border the
  *              outputted value will be zero.
  */
-MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(10.0), uikitformac(13.0), tvos(10.0))
+MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(10.0), macCatalyst(13.0), tvos(10.0))
 @interface  MPSCNNPoolingAverage : MPSCNNPooling
 
 
@@ -291,7 +291,7 @@
  */
 -(nullable instancetype) initWithCoder:(NSCoder * __nonnull)aDecoder
                                 device:(nonnull id <MTLDevice>) device NS_DESIGNATED_INITIALIZER
-MPS_AVAILABLE_STARTING(macos(10.13), ios(11.0), uikitformac(13.0), tvos(11.0));
+MPS_AVAILABLE_STARTING(macos(10.13), ios(11.0), macCatalyst(13.0), tvos(11.0));
 
 @end    /* MPSCNNPoolingAverage */
 
@@ -303,7 +303,7 @@
  *              in the kernelWidth x kernelHeight filter region.
  *                  out[c,x,y] = sqrt ( sum_{dx,dy} in[c,x+dx,y+dy] * in[c,x+dx,y+dy] ).
  */
-MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(11.0), uikitformac(13.0), tvos(11.0))
+MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(11.0), macCatalyst(13.0), tvos(11.0))
 @interface  MPSCNNPoolingL2Norm : MPSCNNPooling
 
 /*!
@@ -339,7 +339,7 @@
  *  @discussion Specifies the dilated max pooling filter.  For each pixel, returns the maximum value of pixels
  *              in the kernelWidth x kernelHeight filter region by step size dilationRateX x dilationRateY.
  */
-MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(11.0), uikitformac(13.0), tvos(11.0) )
+MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(11.0), macCatalyst(13.0), tvos(11.0) )
 @interface  MPSCNNDilatedPoolingMax : MPSCNNPooling
 
 /*! @property   dilationRateX
@@ -445,7 +445,7 @@
  *              The actual value of d out(x) / d in(y) depends on the pooling operation and these are defined in the
  *              subclasses of MPSCNNPoolingGradient.
  */
-MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3))
+MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), macCatalyst(13.0), tvos(11.3))
 @interface  MPSCNNPoolingGradient : MPSCNNGradientKernel
 
 /*! @property   sourceSize
@@ -542,7 +542,7 @@
  *              recommended to use a temporary image of correct size (see MPSTemporaryImage) for the
  *              secondary source image parameter.
  */
-MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3))
+MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), macCatalyst(13.0), tvos(11.3))
 @interface  MPSCNNPoolingAverageGradient : MPSCNNPoolingGradient
 
 
@@ -638,7 +638,7 @@
  *              Later we may add encode calls to MPSCNNPoolingMax that produce a state that contains the
  *              coordinates of the maximal values to be consumed by the gradient filters.
  */
-MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3))
+MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), macCatalyst(13.0), tvos(11.3))
 @interface  MPSCNNPoolingMaxGradient : MPSCNNPoolingGradient
 
 
@@ -694,7 +694,7 @@
  *                                 {  0, otherwise,
  *              and out(x) is the L2-norm pooling value at point 'x' defined above.
  */
-MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3))
+MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), macCatalyst(13.0), tvos(11.3))
 @interface  MPSCNNPoolingL2NormGradient : MPSCNNPoolingGradient
 
 
@@ -734,7 +734,7 @@
  *  @discussion Specifies the filter for computing the gradient of the dilated max pooling filter.
  *              For details see comments on MPSCNNPoolingMaxGradient.
  */
-MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3))
+MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), macCatalyst(13.0), tvos(11.3))
 @interface  MPSCNNDilatedPoolingMaxGradient : MPSCNNPoolingGradient
 
 /*!
diff -ruN /tmp/22092-5719/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSCNNSoftMax.h /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSCNNSoftMax.h
--- /tmp/22092-5719/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSCNNSoftMax.h	2019-07-29 14:47:38.000000000 -0400
+++ /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSCNNSoftMax.h	2019-07-25 17:55:29.000000000 -0400
@@ -30,7 +30,7 @@
  *                      where N is the number of feature channels
  *
  */
-MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(10.0), uikitformac(13.0), tvos(10.0))
+MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(10.0), macCatalyst(13.0), tvos(10.0))
 @interface MPSCNNSoftMax : MPSCNNKernel
 
 @end    /* MPSCNNSoftMax */
@@ -52,7 +52,7 @@
  *              The original output of corresponding softMax is the secondary source.
  *
  */
-MPS_CLASS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3))
+MPS_CLASS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), macCatalyst(13.0), tvos(11.3))
 @interface MPSCNNSoftMaxGradient : MPSCNNGradientKernel
 
 /*!
@@ -92,7 +92,7 @@
  *                      where N is the number of feature channels and y = ln{x} satisfies e^y = x.
  *
  */
-MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(10.0), uikitformac(13.0), tvos(10.0))
+MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(10.0), macCatalyst(13.0), tvos(10.0))
 @interface MPSCNNLogSoftMax : MPSCNNKernel
 
 @end    /* MPSCNNLogSoftMax */
@@ -114,7 +114,7 @@
  *              The original output of corresponding logSoftMax is the secondary source.
  *
  */
-MPS_CLASS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3))
+MPS_CLASS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), macCatalyst(13.0), tvos(11.3))
 @interface MPSCNNLogSoftMaxGradient : MPSCNNGradientKernel
 
 /*!
diff -ruN /tmp/22092-5719/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSCNNTypes.h /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSCNNTypes.h
--- /tmp/22092-5719/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSCNNTypes.h	2019-07-29 14:47:39.000000000 -0400
+++ /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSCNNTypes.h	2019-07-25 17:56:55.000000000 -0400
@@ -23,17 +23,17 @@
 typedef NS_ENUM(uint32_t, MPSCNNLossType)
 #endif
 {
-    MPSCNNLossTypeMeanAbsoluteError             MPS_ENUM_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3))
+    MPSCNNLossTypeMeanAbsoluteError             MPS_ENUM_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), macCatalyst(13.0), tvos(11.3))
                                                                                   MPS_SWIFT_NAME(meanAbsoluteError) = 0,  // Mean Absolute Error
-    MPSCNNLossTypeMeanSquaredError              MPS_ENUM_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3)),      // Mean Squared Error
-    MPSCNNLossTypeSoftMaxCrossEntropy           MPS_ENUM_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3)),      // SoftMax Cross Entropy
-    MPSCNNLossTypeSigmoidCrossEntropy           MPS_ENUM_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3)),      // Sigmoid Cross Entropy
-    MPSCNNLossTypeCategoricalCrossEntropy       MPS_ENUM_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3)),      // Categorical Cross Entropy
-    MPSCNNLossTypeHinge                         MPS_ENUM_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3)),      // Hinge
-    MPSCNNLossTypeHuber                         MPS_ENUM_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3)),      // Huber
-    MPSCNNLossTypeCosineDistance                MPS_ENUM_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3)),      // Cosine Distance
-    MPSCNNLossTypeLog                           MPS_ENUM_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3)),      // Log
-    MPSCNNLossTypeKullbackLeiblerDivergence     MPS_ENUM_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3)),      // Kullback-Leibler Divergence
+    MPSCNNLossTypeMeanSquaredError              MPS_ENUM_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), macCatalyst(13.0), tvos(11.3)),      // Mean Squared Error
+    MPSCNNLossTypeSoftMaxCrossEntropy           MPS_ENUM_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), macCatalyst(13.0), tvos(11.3)),      // SoftMax Cross Entropy
+    MPSCNNLossTypeSigmoidCrossEntropy           MPS_ENUM_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), macCatalyst(13.0), tvos(11.3)),      // Sigmoid Cross Entropy
+    MPSCNNLossTypeCategoricalCrossEntropy       MPS_ENUM_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), macCatalyst(13.0), tvos(11.3)),      // Categorical Cross Entropy
+    MPSCNNLossTypeHinge                         MPS_ENUM_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), macCatalyst(13.0), tvos(11.3)),      // Hinge
+    MPSCNNLossTypeHuber                         MPS_ENUM_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), macCatalyst(13.0), tvos(11.3)),      // Huber
+    MPSCNNLossTypeCosineDistance                MPS_ENUM_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), macCatalyst(13.0), tvos(11.3)),      // Cosine Distance
+    MPSCNNLossTypeLog                           MPS_ENUM_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), macCatalyst(13.0), tvos(11.3)),      // Log
+    MPSCNNLossTypeKullbackLeiblerDivergence     MPS_ENUM_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), macCatalyst(13.0), tvos(11.3)),      // Kullback-Leibler Divergence
     
     // Must be last
     MPSCNNLossTypeCount // Holds the number of MPSCNNLossTypes
@@ -55,11 +55,11 @@
 typedef NS_ENUM(int32_t, MPSCNNReductionType)
 #endif
 {
-    MPSCNNReductionTypeNone                     MPS_ENUM_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3))
+    MPSCNNReductionTypeNone                     MPS_ENUM_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), macCatalyst(13.0), tvos(11.3))
                                                                                                MPS_SWIFT_NAME(none) = 0,  // No reduction
-    MPSCNNReductionTypeSum                      MPS_ENUM_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3)),      // Sum
-    MPSCNNReductionTypeMean                     MPS_ENUM_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3)),      // Mean
-    MPSCNNReductionTypeSumByNonZeroWeights      MPS_ENUM_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3)),      // Sum divided by the number of non-zero weights
+    MPSCNNReductionTypeSum                      MPS_ENUM_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), macCatalyst(13.0), tvos(11.3)),      // Sum
+    MPSCNNReductionTypeMean                     MPS_ENUM_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), macCatalyst(13.0), tvos(11.3)),      // Mean
+    MPSCNNReductionTypeSumByNonZeroWeights      MPS_ENUM_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), macCatalyst(13.0), tvos(11.3)),      // Sum divided by the number of non-zero weights
     
     // Must be last
     MPSCNNReductionTypeCount // Holds the number of MPSCNNReductionTypes
diff -ruN /tmp/22092-5719/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSCNNUpsampling.h /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSCNNUpsampling.h
--- /tmp/22092-5719/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSCNNUpsampling.h	2019-07-29 14:47:38.000000000 -0400
+++ /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSCNNUpsampling.h	2019-07-25 17:56:56.000000000 -0400
@@ -33,7 +33,7 @@
  *              
  *              Nearest and bilinear variants are supported.
  */
-MPS_CLASS_AVAILABLE_STARTING(macos(10.13), ios(11.0), uikitformac(13.0), tvos(11.0))
+MPS_CLASS_AVAILABLE_STARTING(macos(10.13), ios(11.0), macCatalyst(13.0), tvos(11.0))
 @interface MPSCNNUpsampling : MPSCNNKernel
 
 /*! @property   scaleFactorX
@@ -70,7 +70,7 @@
  *  @dependency This depends on Metal.framework.
  *  @discussion Specifies the nearest spatial upsampling filter.
  */
-MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(11.0), uikitformac(13.0), tvos(11.0))
+MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(11.0), macCatalyst(13.0), tvos(11.0))
 @interface MPSCNNUpsamplingNearest : MPSCNNUpsampling
 
 /*!
@@ -95,7 +95,7 @@
  *  @dependency This depends on Metal.framework.
  *  @discussion Specifies the bilinear spatial upsampling filter.
  */
-MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(11.0), uikitformac(13.0), tvos(11.0))
+MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(11.0), macCatalyst(13.0), tvos(11.0))
 @interface MPSCNNUpsamplingBilinear : MPSCNNUpsampling
 
 /*!
@@ -170,7 +170,7 @@
  *                      w = d1 + d2 + d3 + d4
  *
  */
-MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3))
+MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), macCatalyst(13.0), tvos(11.3))
 @interface MPSCNNUpsamplingGradient : MPSCNNGradientKernel
 
 /*! @property   scaleFactorX
@@ -201,7 +201,7 @@
  *  @dependency This depends on Metal.framework.
  *  @discussion Specifies the nearest spatial downsampling filter.
  */
-MPS_CLASS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3))
+MPS_CLASS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), macCatalyst(13.0), tvos(11.3))
 @interface MPSCNNUpsamplingNearestGradient : MPSCNNUpsamplingGradient
 
 /*!
@@ -226,7 +226,7 @@
  *  @dependency This depends on Metal.framework.
  *  @discussion Specifies the bilinear spatial downsampling filter.
  */
-MPS_CLASS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3))
+MPS_CLASS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), macCatalyst(13.0), tvos(11.3))
 @interface MPSCNNUpsamplingBilinearGradient : MPSCNNUpsamplingGradient
 
 /*!
diff -ruN /tmp/22092-5719/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSMatrixBatchNormalization.h /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSMatrixBatchNormalization.h
--- /tmp/22092-5719/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSMatrixBatchNormalization.h	2019-07-29 14:47:39.000000000 -0400
+++ /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSMatrixBatchNormalization.h	2019-07-25 17:47:28.000000000 -0400
@@ -38,7 +38,7 @@
  *              Optionally a neuron activation function may be applied to the result.
  *
  */
-MPS_CLASS_AVAILABLE_STARTING( macos(10.14), ios(12.0), uikitformac(13.0), tvos(12.0))
+MPS_CLASS_AVAILABLE_STARTING( macos(10.14), ios(12.0), macCatalyst(13.0), tvos(12.0))
 @interface MPSMatrixBatchNormalization : MPSMatrixUnaryKernel
 
 /*! @property   sourceNumberOfFeatureVectors
@@ -211,7 +211,7 @@
  *
  *
  */
-MPS_CLASS_AVAILABLE_STARTING( macos(10.14), ios(12.0), uikitformac(13.0), tvos(12.0))
+MPS_CLASS_AVAILABLE_STARTING( macos(10.14), ios(12.0), macCatalyst(13.0), tvos(12.0))
 @interface MPSMatrixBatchNormalizationGradient : MPSMatrixBinaryKernel
 
 /*! @property   sourceNumberOfFeatureVectors
diff -ruN /tmp/22092-5719/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSMatrixFullyConnected.h /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSMatrixFullyConnected.h
--- /tmp/22092-5719/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSMatrixFullyConnected.h	2019-07-29 14:47:38.000000000 -0400
+++ /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSMatrixFullyConnected.h	2019-07-25 17:55:29.000000000 -0400
@@ -37,7 +37,7 @@
  *              neuron() is a pointwise function applied to the intermediate result.
  *
  */
-MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(11.0), uikitformac(13.0), tvos(11.0))
+MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(11.0), macCatalyst(13.0), tvos(11.0))
 @interface MPSMatrixFullyConnected : MPSMatrixBinaryKernel
 /*! @property   sourceNumberOfFeatureVectors
  *
@@ -208,7 +208,7 @@
  *              and MPSMatrixNeuron if a gradient is to be computed.
  *
  */
-MPS_CLASS_AVAILABLE_STARTING( macos(10.14), ios(12.0), uikitformac(13.0), tvos(12.0))
+MPS_CLASS_AVAILABLE_STARTING( macos(10.14), ios(12.0), macCatalyst(13.0), tvos(12.0))
 @interface MPSMatrixFullyConnectedGradient : MPSMatrixBinaryKernel
 /*! @property   sourceNumberOfFeatureVectors
  *
diff -ruN /tmp/22092-5719/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSMatrixNeuron.h /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSMatrixNeuron.h
--- /tmp/22092-5719/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSMatrixNeuron.h	2019-07-29 14:47:38.000000000 -0400
+++ /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSMatrixNeuron.h	2019-07-25 17:47:29.000000000 -0400
@@ -39,7 +39,7 @@
  *                      unit weight matrix.
  *
  */
-MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(11.0), uikitformac(13.0), tvos(11.0))
+MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(11.0), macCatalyst(13.0), tvos(11.0))
 @interface MPSMatrixNeuron : MPSMatrixUnaryKernel
 
 /*! @property   sourceNumberOfFeatureVectors
@@ -213,7 +213,7 @@
  *
  *
  */
-MPS_CLASS_AVAILABLE_STARTING( macos(10.14), ios(12.0), uikitformac(13.0), tvos(12.0))
+MPS_CLASS_AVAILABLE_STARTING( macos(10.14), ios(12.0), macCatalyst(13.0), tvos(12.0))
 @interface MPSMatrixNeuronGradient : MPSMatrixBinaryKernel
 
 /*! @property   sourceNumberOfFeatureVectors
diff -ruN /tmp/22092-5719/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSMatrixSum.h /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSMatrixSum.h
--- /tmp/22092-5719/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSMatrixSum.h	2019-07-29 14:47:38.000000000 -0400
+++ /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSMatrixSum.h	2019-07-25 17:55:30.000000000 -0400
@@ -36,7 +36,7 @@
  *
  *              Each matrix in the array may have an independent origin.
  */
-MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(11.0), uikitformac(13.0), tvos(11.0))
+MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(11.0), macCatalyst(13.0), tvos(11.0))
 @interface MPSMatrixSum : MPSKernel
 /*
  * Use initWithDevice:count:rows:columns:transpose instead.
diff -ruN /tmp/22092-5719/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSNNGradientState.h /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSNNGradientState.h
--- /tmp/22092-5719/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSNNGradientState.h	2019-07-29 14:47:38.000000000 -0400
+++ /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSNNGradientState.h	2019-07-25 17:56:55.000000000 -0400
@@ -20,13 +20,13 @@
  *          Gradient states must be created with [MPSCNNKernel resultStateForSourceImage:sourceStates:destinationImage:]
  *          or analogous interfaces.
  */
-MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3))
+MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), macCatalyst(13.0), tvos(11.3))
 @interface MPSNNGradientState : MPSState
 
 @end
 
 typedef NSArray<MPSNNGradientState *>  MPSNNGradientStateBatch
-    MPS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3));
+    MPS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), macCatalyst(13.0), tvos(11.3));
 
 /*! @class  A state created to record MPSCNNBinaryKernel properties
  *          at the time an -encode call was made. The contents are opaque.
@@ -34,20 +34,20 @@
  *          Gradient states must be created with [MPSCNNBinaryKernel resultStateForPrimaryImage:secondaryImage:sourceStates:destinationImage:]
  *          or analogous interfaces.
  */
-MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3))
+MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), macCatalyst(13.0), tvos(11.3))
 @interface MPSNNBinaryGradientState : MPSState
 
 @end
 
 typedef NSArray<MPSNNBinaryGradientState *>  MPSNNBinaryGradientStateBatch
-    MPS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3));
+    MPS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), macCatalyst(13.0), tvos(11.3));
 
-MPS_CLASS_AVAILABLE_STARTING(macos(10.15.0), ios(13.0), uikitformac(13.0), tvos(13.0))
+MPS_CLASS_AVAILABLE_STARTING(macos(10.15.0), ios(13.0), macCatalyst(13.0), tvos(13.0))
 @interface MPSNNMultiaryGradientState : MPSState
 
 @end
 
 typedef NSArray<MPSNNMultiaryGradientState *>  MPSNNMultiaryGradientStateBatch
-MPS_AVAILABLE_STARTING(macos(10.15.0), ios(13.0), uikitformac(13.0), tvos(13.0));
+MPS_AVAILABLE_STARTING(macos(10.15.0), ios(13.0), macCatalyst(13.0), tvos(13.0));
 
 #endif /* MPSNNGradientState_h */
diff -ruN /tmp/22092-5719/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSNNGraph.h /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSNNGraph.h
--- /tmp/22092-5719/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSNNGraph.h	2019-07-29 14:47:38.000000000 -0400
+++ /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSNNGraph.h	2019-07-25 17:47:36.000000000 -0400
@@ -49,7 +49,7 @@
  *              graph, including some information on why certain optimizations were not
  *              made.
  */
-MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(11.0), uikitformac(13.0), tvos(11.0))
+MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(11.0), macCatalyst(13.0), tvos(11.0))
 @interface MPSNNGraph : MPSKernel <NSCopying, NSSecureCoding>
 
 /*! @abstract   Initialize a MPSNNGraph object on a device starting with resultImage working backward
@@ -97,23 +97,23 @@
 -(nullable instancetype)  initWithDevice: (nonnull id <MTLDevice>) device
                             resultImages: (NSArray <MPSNNImageNode *> * __nonnull) resultImages
                         resultsAreNeeded: (BOOL * __nullable) areResultsNeeded NS_DESIGNATED_INITIALIZER
-MPS_AVAILABLE_STARTING(macos(10.15), ios(13.0), uikitformac(13.0), tvos(13.0));
+MPS_AVAILABLE_STARTING(macos(10.15), ios(13.0), macCatalyst(13.0), tvos(13.0));
 
 +(nullable instancetype)  graphWithDevice: (nonnull id <MTLDevice>) device
                              resultImages: (NSArray <MPSNNImageNode *> * __nonnull) resultImages
                          resultsAreNeeded: (BOOL * __nullable) areResultsNeeded
-MPS_AVAILABLE_STARTING(macos(10.15), ios(13.0), uikitformac(13.0), tvos(13.0));
+MPS_AVAILABLE_STARTING(macos(10.15), ios(13.0), macCatalyst(13.0), tvos(13.0));
 
 
 -(nullable instancetype)  initWithDevice: (nonnull id <MTLDevice>) device
                              resultImage: (MPSNNImageNode * __nonnull) resultImage
 MPS_AVAILABLE_STARTING_BUT_DEPRECATED( "Please use -initWithDevice:resultImage:resultIsNeeded: instead. Without this information, too much or too little work may occur. Results may be undefined.",
-                                      macos(10.13, 10.13.4), ios(11.0, 11.3), tvos(11.0,11.3))  MPS_UNAVAILABLE(uikitformac);
+                                      macos(10.13, 10.13.4), ios(11.0, 11.3), tvos(11.0,11.3))  MPS_UNAVAILABLE(macCatalyst);
 
 +(nullable instancetype) graphWithDevice: (nonnull id <MTLDevice>) device
                              resultImage: (MPSNNImageNode * __nonnull) resultImage
 MPS_AVAILABLE_STARTING_BUT_DEPRECATED( "Please use +graphWithDevice:resultImage:resultIsNeeded: instead. Without this information, too much or too little work may occur. Results may be undefined.",
-                                      macos(10.13, 10.13.4), ios(11.0, 11.3), tvos(11.0,11.3))  MPS_UNAVAILABLE(uikitformac);
+                                      macos(10.13, 10.13.4), ios(11.0, 11.3), tvos(11.0,11.3))  MPS_UNAVAILABLE(macCatalyst);
 
 /*! @abstract NSSecureCoding compatability
  *  @discussion While the standard NSSecureCoding/NSCoding method
@@ -266,7 +266,7 @@
                                             sourceStates: (NSArray<MPSStateBatch*> * __nullable) sourceStates
                                       intermediateImages: (NSMutableArray <MPSImageBatch*> * __nullable) intermediateImages
                                        destinationStates: (NSMutableArray <MPSStateBatch *> * __nullable) destinationStates
-                                MPS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3));
+                                MPS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), macCatalyst(13.0), tvos(11.3));
 
 /*! @abstract       Encode the graph to a MTLCommandBuffer
  *
@@ -361,7 +361,7 @@
  *              when the graph is finished encoding. The readcount of the image(s) must be at least
  *              this value when it is passed into the -encode... method. */
 -(NSUInteger) readCountForSourceImageAtIndex: (NSUInteger) index
-    MPS_AVAILABLE_STARTING( macos(10.14.1), ios(12.1), uikitformac(13.0), tvos(12.1));
+    MPS_AVAILABLE_STARTING( macos(10.14.1), ios(12.1), macCatalyst(13.0), tvos(12.1));
 
 /*! @abstract   Find the number of times a state will be read by the graph *
  *  @discussion From the set of state (or state batches) passed in to the graph, find
@@ -373,7 +373,7 @@
  *              when the graph is finished encoding. The read count of the state(s) must be at least
  *              this value when it is passed into the -encode... method. */
 -(NSUInteger) readCountForSourceStateAtIndex: (NSUInteger) index
-    MPS_AVAILABLE_STARTING( macos(10.14.1), ios(12.1), uikitformac(13.0), tvos(12.1));
+    MPS_AVAILABLE_STARTING( macos(10.14.1), ios(12.1), macCatalyst(13.0), tvos(12.1));
 
 @end
 
diff -ruN /tmp/22092-5719/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSNNGraphNodes.h /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSNNGraphNodes.h
--- /tmp/22092-5719/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSNNGraphNodes.h	2019-07-29 14:47:38.000000000 -0400
+++ /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSNNGraphNodes.h	2019-07-25 17:47:36.000000000 -0400
@@ -152,7 +152,7 @@
  *              MPSNNFilterNode.resultImage. Image nodes that are not created by MPS
  *              (i.e. "the graph inputs") must be created by you.
  */
-MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(11.0), uikitformac(13.0), tvos(11.0))
+MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(11.0), macCatalyst(13.0), tvos(11.0))
 @interface MPSNNImageNode : NSObject
 
 -(nonnull instancetype) initWithHandle: (NSObject <MPSHandle> * __nullable) handle NS_DESIGNATED_INITIALIZER;
@@ -205,7 +205,7 @@
 
 /*! @abstract   Set to true to cause the resource to be synchronized with the CPU
  *  @discussion It is not needed on iOS/tvOS devices, where it does nothing.  */
-@property (nonatomic, readwrite) BOOL       synchronizeResource MPS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3));
+@property (nonatomic, readwrite) BOOL       synchronizeResource MPS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), macCatalyst(13.0), tvos(11.3));
 
 /*! @abstract   Stop training graph automatic creation at this node.
  *  @discussion An inference graph of MPSNNFilterNodes, MPSNNStateNodes and MPSNNImageNodes can be automatically
@@ -215,7 +215,7 @@
  *              nodes from being included in the training graph, set <undesired node>.resultImage.stopGradient = YES.
  *              This will prevent gradient propagation beyond this MPSNNImageNode.
  *              Default: NO */
-@property (nonatomic, readwrite) BOOL       stopGradient     MPS_AVAILABLE_STARTING( macos(10.14), ios(12.0), uikitformac(13.0), tvos(12.0));
+@property (nonatomic, readwrite) BOOL       stopGradient     MPS_AVAILABLE_STARTING( macos(10.14), ios(12.0), macCatalyst(13.0), tvos(12.0));
 
 @end
 
@@ -227,7 +227,7 @@
  *              state may be moved into a MPSState object in order to keep the filter itself immutable.
  *              The MPSState object typically encapsulates one or more MTLResource objects.
  */
-MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(11.0), uikitformac(13.0), tvos(11.0))
+MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(11.0), macCatalyst(13.0), tvos(11.0))
 @interface MPSNNStateNode : NSObject
 -(nonnull instancetype) init NS_UNAVAILABLE;    // These are typically obtained using  MPSNNFilterNode.resultState
                                                 // If you do need a state node, make a MPSNNStateNode subclass, instead.
@@ -256,7 +256,7 @@
 
 /*! @abstract   Set to true to cause the resource to be synchronized with the CPU
  *  @discussion Ignored on non-MacOS.   */
-@property (nonatomic, readwrite) BOOL       synchronizeResource MPS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3));
+@property (nonatomic, readwrite) BOOL       synchronizeResource MPS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), macCatalyst(13.0), tvos(11.3));
 
 @end
 
@@ -272,29 +272,29 @@
  *              the necessary extra information like MPSNNGradientState
  *              nodes and inference filter source image nodes to the object as
  *              needed.*/
-MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3))
+MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), macCatalyst(13.0), tvos(11.3))
 @interface MPSNNGradientStateNode : MPSNNStateNode
 @end
 
-MPS_CLASS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3))
+MPS_CLASS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), macCatalyst(13.0), tvos(11.3))
 @interface MPSCNNConvolutionGradientStateNode : MPSNNGradientStateNode
 @end
 
-MPS_CLASS_AVAILABLE_STARTING( macos(10.15), ios(13.0), uikitformac(13.0), tvos(13.0))
+MPS_CLASS_AVAILABLE_STARTING( macos(10.15), ios(13.0), macCatalyst(13.0), tvos(13.0))
 @interface MPSCNNConvolutionTransposeGradientStateNode : MPSCNNConvolutionGradientStateNode
 @end
 
 /*! @class MPSNNBinaryGradientStateNode
  */
-MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3))
+MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), macCatalyst(13.0), tvos(11.3))
 @interface MPSNNBinaryGradientStateNode : MPSNNStateNode
 @end
 
-MPS_CLASS_AVAILABLE_STARTING(macos(10.15), ios(13.0), uikitformac(13.0), tvos(13.0))
+MPS_CLASS_AVAILABLE_STARTING(macos(10.15), ios(13.0), macCatalyst(13.0), tvos(13.0))
 @interface MPSNNMultiaryGradientStateNode : MPSNNStateNode
 @end
 
-MPS_CLASS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3))
+MPS_CLASS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), macCatalyst(13.0), tvos(11.3))
 @interface MPSNNArithmeticGradientStateNode : MPSNNBinaryGradientStateNode
 @end
 
@@ -334,7 +334,7 @@
  *              MPS neural network filter objects. Make one of those. 
  *              This class defines an polymorphic interface for them.
  */
-MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(11.0), uikitformac(13.0), tvos(11.0))
+MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(11.0), macCatalyst(13.0), tvos(11.0))
 @interface MPSNNFilterNode : NSObject
 
 /* This is a virtual base class. Make MPSNNFilterNode subclass objects instead. */
@@ -465,7 +465,7 @@
  */
 -(NSArray <MPSNNFilterNode*> * __nullable) trainingGraphWithSourceGradient: (MPSNNImageNode* __nullable ) gradientImage
                                                                nodeHandler: (__nullable MPSGradientNodeBlock) nodeHandler
-        MPS_AVAILABLE_STARTING( macos(10.14), ios(12.0), uikitformac(13.0), tvos(12.0));
+        MPS_AVAILABLE_STARTING( macos(10.14), ios(12.0), macCatalyst(13.0), tvos(12.0));
 
 @end
 
@@ -483,7 +483,7 @@
  *              -[MPSNNFilterNode gradientFilterWithSource:] is a simple way to construct
  *              these.
  */
-MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3))
+MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), macCatalyst(13.0), tvos(11.3))
 @interface MPSNNGradientFilterNode : MPSNNFilterNode
 
 -(MPSNNGradientFilterNode*__nonnull) gradientFilterWithSources: (NSArray<MPSNNImageNode*> * __nonnull) sourceGradient NS_UNAVAILABLE;
@@ -501,17 +501,17 @@
 @protocol MPSCNNConvolutionDataSource;
 
 /*! @abstract   A MPSNNFilterNode representing a MPSCNNConvolution kernel   */
-MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(11.0), uikitformac(13.0), tvos(11.0))
+MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(11.0), macCatalyst(13.0), tvos(11.0))
 @interface MPSCNNConvolutionNode : MPSNNFilterNode <MPSNNTrainableNode>
 
 /*! @abstract   The training style of the forward node will be propagated to gradient nodes made from it */
 @property (readwrite, nonatomic)    MPSNNTrainingStyle trainingStyle
-    MPS_AVAILABLE_STARTING( macos(10.15), ios(13.0), uikitformac(13.0), tvos(13.0));
+    MPS_AVAILABLE_STARTING( macos(10.15), ios(13.0), macCatalyst(13.0), tvos(13.0));
 
 /*! @abstract   Set the floating-point precision used by the convolution accumulator
  *  @discussion Default:  MPSNNConvolutionAccumulatorPrecisionOptionFloat */
 @property (readwrite, nonatomic) MPSNNConvolutionAccumulatorPrecisionOption accumulatorPrecision
-    MPS_AVAILABLE_STARTING( macos(10.14), ios(12.0), uikitformac(13.0), tvos(12.0));
+    MPS_AVAILABLE_STARTING( macos(10.14), ios(12.0), macCatalyst(13.0), tvos(12.0));
 
 /*! @abstract   Init an autoreleased not representing a MPSCNNConvolution kernel
  *  @param      sourceNode              The MPSNNImageNode representing the source MPSImage for the filter
@@ -540,11 +540,11 @@
  *               from the convolution transpose matches the size of the image passed in
  *               to this node. */
 @property (nonatomic, readonly, nullable) MPSCNNConvolutionGradientStateNode * convolutionGradientState
-    MPS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3));
+    MPS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), macCatalyst(13.0), tvos(11.3));
 
 @end
 
-MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(11.0), uikitformac(13.0), tvos(11.0))
+MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(11.0), macCatalyst(13.0), tvos(11.0))
 /*! @abstract   A MPSNNFilterNode representing a MPSCNNFullyConnected kernel   */
 @interface MPSCNNFullyConnectedNode : MPSCNNConvolutionNode
 /*! @abstract   Init an autoreleased not representing a MPSCNNFullyConnected kernel
@@ -568,7 +568,7 @@
 
 @end
 
-MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(11.0), uikitformac(13.0), tvos(11.0))
+MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(11.0), macCatalyst(13.0), tvos(11.0))
 /*! @abstract   A MPSNNFilterNode representing a MPSCNNBinaryConvolution kernel   */
 @interface MPSCNNBinaryConvolutionNode : MPSCNNConvolutionNode
 /*! @abstract   Init an autoreleased node representing a MPSCNNBinaryConvolution kernel
@@ -627,7 +627,7 @@
                        inputScaleTerms: (const float * __nullable) inputScaleTerms
                                   type: (MPSCNNBinaryConvolutionType) type
                                  flags: (MPSCNNBinaryConvolutionFlags) flags
-                MPS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3));
+                MPS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), macCatalyst(13.0), tvos(11.3));
 
 /*! @abstract   Init a node representing a MPSCNNBinaryConvolution kernel
  *  @param      sourceNode              The MPSNNImageNode representing the source MPSImage for the filter
@@ -654,7 +654,7 @@
                        inputScaleTerms: (const float * __nullable) inputScaleTerms
                                   type: (MPSCNNBinaryConvolutionType) type
                                  flags: (MPSCNNBinaryConvolutionFlags) flags
-            MPS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3));
+            MPS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), macCatalyst(13.0), tvos(11.3));
 
 
 /*! @abstract unavailable */
@@ -662,7 +662,7 @@
 
 @end
 
-MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(11.0), uikitformac(13.0), tvos(11.0))
+MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(11.0), macCatalyst(13.0), tvos(11.0))
 /*! @abstract   A MPSNNFilterNode representing a MPSCNNBinaryFullyConnected kernel   */
 @interface MPSCNNBinaryFullyConnectedNode : MPSCNNBinaryConvolutionNode
 /*! @abstract   Init an autoreleased node representing a MPSCNNBinaryFullyConnected kernel
@@ -720,7 +720,7 @@
                        inputScaleTerms: (const float * __nullable) inputScaleTerms
                                   type: (MPSCNNBinaryConvolutionType) type
                                  flags: (MPSCNNBinaryConvolutionFlags) flags
-            MPS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3));
+            MPS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), macCatalyst(13.0), tvos(11.3));
 
 /*! @abstract   Init a node representing a MPSCNNBinaryFullyConnected kernel
  *  @param      sourceNode              The MPSNNImageNode representing the source MPSImage for the filter
@@ -747,13 +747,13 @@
                        inputScaleTerms: (const float * __nullable) inputScaleTerms
                                   type: (MPSCNNBinaryConvolutionType) type
                                  flags: (MPSCNNBinaryConvolutionFlags) flags
-            MPS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3));
+            MPS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), macCatalyst(13.0), tvos(11.3));
 
 
 
 @end
 
-MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(11.0), uikitformac(13.0), tvos(11.0))
+MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(11.0), macCatalyst(13.0), tvos(11.0))
 /*! @abstract   A MPSNNFilterNode representing a MPSCNNConvolutionTranspose kernel   */
 @interface MPSCNNConvolutionTransposeNode : MPSCNNConvolutionNode
 /*! @abstract   Init an autoreleased not representing a MPSCNNConvolutionTransposeNode kernel
@@ -770,7 +770,7 @@
 +(nonnull instancetype) nodeWithSource: (MPSNNImageNode * __nonnull) sourceNode
               convolutionGradientState: (MPSCNNConvolutionGradientStateNode * __nullable) convolutionGradientState
                                weights: (nonnull id <MPSCNNConvolutionDataSource>) weights
-        MPS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3));
+        MPS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), macCatalyst(13.0), tvos(11.3));
 
 /*! @abstract   Init a node representing a MPSCNNConvolutionTransposeNode kernel
  *  @param      sourceNode              The MPSNNImageNode representing the source MPSImage for the filter
@@ -787,13 +787,13 @@
 -(nonnull instancetype) initWithSource: (MPSNNImageNode * __nonnull) sourceNode
               convolutionGradientState: (MPSCNNConvolutionGradientStateNode * __nullable) convolutionGradientState
                                weights: (nonnull id <MPSCNNConvolutionDataSource>) weights
-        MPS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3));
+        MPS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), macCatalyst(13.0), tvos(11.3));
 
 /*! @abstract unavailable */
 @property (nonatomic, readonly, nullable) MPSCNNConvolutionGradientStateNode * convolutionGradientState NS_UNAVAILABLE;
 @end
 
-MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3))
+MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), macCatalyst(13.0), tvos(11.3))
 @interface MPSCNNConvolutionGradientNode : MPSNNGradientFilterNode <MPSNNTrainableNode>
 /*! @abstract   A node to represent the gradient calculation for convolution training.
  *  @param sourceGradient   The input gradient from the 'downstream' gradient filter. Often
@@ -826,7 +826,7 @@
                                        weights: (nullable id <MPSCNNConvolutionDataSource>) weights;
 @end
 
-MPS_CLASS_AVAILABLE_STARTING(macos(10.15), ios(13.0), uikitformac(13.0), tvos(13.0))
+MPS_CLASS_AVAILABLE_STARTING(macos(10.15), ios(13.0), macCatalyst(13.0), tvos(13.0))
 @interface MPSCNNFullyConnectedGradientNode : MPSCNNConvolutionGradientNode
 /*! @abstract   A node to represent the gradient calculation for fully connected training.
  *  @param sourceGradient   The input gradient from the 'downstream' gradient filter. Often
@@ -859,7 +859,7 @@
                                        weights: (nullable id <MPSCNNConvolutionDataSource>) weights;
 @end
 
-MPS_CLASS_AVAILABLE_STARTING( macos(10.15), ios(13.0), uikitformac(13.0), tvos(13.0))
+MPS_CLASS_AVAILABLE_STARTING( macos(10.15), ios(13.0), macCatalyst(13.0), tvos(13.0))
 @interface MPSCNNConvolutionTransposeGradientNode : MPSCNNConvolutionGradientNode
 /*! @abstract   A node to represent the gradient calculation for convolution transpose training.
  *  @param sourceGradient   The input gradient from the 'downstream' gradient filter. Often
@@ -914,13 +914,13 @@
  *              node reads from the convolution result. The graph -debugDescription
  *              should reveal what happened.
  */
-MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(11.0), uikitformac(13.0), tvos(11.0))
+MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(11.0), macCatalyst(13.0), tvos(11.0))
 @interface MPSCNNNeuronNode : MPSNNFilterNode
 
 /*! @abstract Create a neuron node of the appropriate type with a MPSNNNeuronDescriptor */
 +(nonnull instancetype) nodeWithSource: (MPSNNImageNode* __nonnull) sourceNode
                             descriptor: (MPSNNNeuronDescriptor * __nonnull) descriptor
-    MPS_AVAILABLE_STARTING(macos(10.14), ios(12.0), uikitformac(13.0), tvos(12.0));
+    MPS_AVAILABLE_STARTING(macos(10.14), ios(12.0), macCatalyst(13.0), tvos(12.0));
 
 /*! @abstract filter parameter a */
 @property (nonatomic, readonly)  float a;
@@ -936,7 +936,7 @@
 @end
 
 
-MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(11.0), uikitformac(13.0), tvos(11.0))
+MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(11.0), macCatalyst(13.0), tvos(11.0))
 /*! @abstract   A node representing a MPSCNNNeuronAbsolute kernel
  *  @discussion For each pixel, applies the following function:
  *  @code
@@ -950,7 +950,7 @@
 -(nonnull instancetype) initWithSource: (MPSNNImageNode * __nonnull) sourceNode;
 @end
 
-MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(11.0), uikitformac(13.0), tvos(11.0))
+MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(11.0), macCatalyst(13.0), tvos(11.0))
 /*! @abstract   A node representing a MPSCNNNeuronELU kernel
  *  @discussion For each pixel, applies the following function:
  *  @code
@@ -972,7 +972,7 @@
 
 @end
 
-MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(11.0), uikitformac(13.0), tvos(11.0))
+MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(11.0), macCatalyst(13.0), tvos(11.0))
 /*! @abstract   A node representing a MPSCNNNeuronReLUN kernel
  *  @discussion For each pixel, applies the following function:
  *  @code
@@ -996,7 +996,7 @@
 @end
 
 
-MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(11.0), uikitformac(13.0), tvos(11.0))
+MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(11.0), macCatalyst(13.0), tvos(11.0))
 /*! @abstract   A node representing a MPSCNNNeuronLinear kernel
  *  @discussion For each pixel, applies the following function:
  *  @code
@@ -1027,7 +1027,7 @@
 
 @end
 
-MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(11.0), uikitformac(13.0), tvos(11.0))
+MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(11.0), macCatalyst(13.0), tvos(11.0))
 /*! @abstract   A node representing a MPSCNNNeuronReLU kernel
  *  @discussion For each pixel, applies the following function:
  *  @code
@@ -1050,7 +1050,7 @@
 
 @end
 
-MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(11.0), uikitformac(13.0), tvos(11.0))
+MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(11.0), macCatalyst(13.0), tvos(11.0))
 /*! @abstract   A node representing a MPSCNNNeuronSigmoid kernel
  *  @discussion For each pixel, applies the following function:
  *  @code
@@ -1064,7 +1064,7 @@
 -(nonnull instancetype) initWithSource: (MPSNNImageNode * __nonnull) sourceNode;
 @end
 
-MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(11.0), uikitformac(13.0), tvos(11.0))
+MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(11.0), macCatalyst(13.0), tvos(11.0))
 /*! @abstract   A node representing a MPSCNNNeuronHardSigmoid kernel
  *  @discussion For each pixel, applies the following function:
  *  @code
@@ -1094,7 +1094,7 @@
 
 @end
 
-MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(11.0), uikitformac(13.0), tvos(11.0))
+MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(11.0), macCatalyst(13.0), tvos(11.0))
 /*! @abstract   A node representing a MPSCNNNeuronSoftPlus kernel
  *  @discussion For each pixel, applies the following function:
  *  @code
@@ -1124,7 +1124,7 @@
 
 @end
 
-MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(11.0), uikitformac(13.0), tvos(11.0))
+MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(11.0), macCatalyst(13.0), tvos(11.0))
 /*! @abstract   A node representing a MPSCNNNeuronSoftSign kernel
  *  @discussion For each pixel, applies the following function:
  *  @code
@@ -1141,7 +1141,7 @@
 
 
 
-MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(11.0), uikitformac(13.0), tvos(11.0))
+MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(11.0), macCatalyst(13.0), tvos(11.0))
 /*! @abstract   A node representing a MPSCNNNeuronTanH kernel
  *  @discussion For each pixel, applies the following function:
  *  @code
@@ -1175,7 +1175,7 @@
 
 @end
 
-MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(11.0), uikitformac(13.0), tvos(11.0))
+MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(11.0), macCatalyst(13.0), tvos(11.0))
 /*! @abstract   A ReLU node with parameter a provided independently for each feature channel
  *  @discussion For each pixel, applies the following function:
  *  @code
@@ -1207,7 +1207,7 @@
 
 @end
 
-MPS_CLASS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3))
+MPS_CLASS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), macCatalyst(13.0), tvos(11.3))
 /*! @abstract   A node representing a MPSCNNNeuronPower kernel
  *  @discussion For each pixel, applies the following function:
  *  @code
@@ -1244,7 +1244,7 @@
 
 @end
 
-MPS_CLASS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3))
+MPS_CLASS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), macCatalyst(13.0), tvos(11.3))
 /*! @abstract   A node representing a MPSCNNNeuronExponential kernel
  *  @discussion For each pixel, applies the following function:
  *  @code
@@ -1281,7 +1281,7 @@
 
 @end
 
-MPS_CLASS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3))
+MPS_CLASS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), macCatalyst(13.0), tvos(11.3))
 /*! @abstract   A node representing a MPSCNNNeuronLogarithm kernel
  *  @discussion For each pixel, applies the following function:
  *  @code
@@ -1318,7 +1318,7 @@
 
 @end
 
-MPS_CLASS_AVAILABLE_STARTING( macos(10.15), ios(13.0), uikitformac(13.0), tvos(13.0))
+MPS_CLASS_AVAILABLE_STARTING( macos(10.15), ios(13.0), macCatalyst(13.0), tvos(13.0))
 /*! @abstract   A node representing a MPSCNNNeuronGeLU kernel
  *  @discussion For each pixel, applies the following function:
  */
@@ -1343,7 +1343,7 @@
 /*! @abstract A node representing a MPSCNNNeuronGradient
  *  @discussion We use one generic neuron gradient node
  *              instead of having dozens of subclasses. */
-MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3))
+MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), macCatalyst(13.0), tvos(11.3))
 @interface MPSCNNNeuronGradientNode : MPSNNGradientFilterNode
 
 /*! @abstract create a new neuron gradient node
@@ -1373,7 +1373,7 @@
 #pragma mark -
 #pragma mark Reduction Nodes
 
-MPS_CLASS_AVAILABLE_STARTING( macos(10.14.1), ios(12.1), uikitformac(13.0), tvos(12.1))
+MPS_CLASS_AVAILABLE_STARTING( macos(10.14.1), ios(12.1), macCatalyst(13.0), tvos(12.1))
 /*! @abstract  A node for a unary MPSNNReduce node.
  *  @discussion This is an abstract base class that does not correspond with any
  *              particular MPSCNNKernel. Please make one of the MPSNNReduction
@@ -1397,63 +1397,63 @@
 -(nonnull instancetype) initWithSource: (MPSNNImageNode * __nonnull) sourceNode;
 @end    // MPSNNUnaryReductionNode
 
-MPS_CLASS_AVAILABLE_STARTING( macos(10.14.1), ios(12.1), uikitformac(13.0), tvos(12.1))
+MPS_CLASS_AVAILABLE_STARTING( macos(10.14.1), ios(12.1), macCatalyst(13.0), tvos(12.1))
 @interface MPSNNReductionRowMinNode : MPSNNUnaryReductionNode
 @end    // MPSNNReductionRowMinNode
 
-MPS_CLASS_AVAILABLE_STARTING( macos(10.14.1), ios(12.1), uikitformac(13.0), tvos(12.1))
+MPS_CLASS_AVAILABLE_STARTING( macos(10.14.1), ios(12.1), macCatalyst(13.0), tvos(12.1))
 @interface MPSNNReductionColumnMinNode : MPSNNUnaryReductionNode
 @end    // MPSNNReductionColumnMinNode
 
-MPS_CLASS_AVAILABLE_STARTING( macos(10.14.1), ios(12.1), uikitformac(13.0), tvos(12.1))
+MPS_CLASS_AVAILABLE_STARTING( macos(10.14.1), ios(12.1), macCatalyst(13.0), tvos(12.1))
 @interface MPSNNReductionFeatureChannelsMinNode : MPSNNUnaryReductionNode
 @end    // MPSNNReductionFeatureChannelsMinNode
 
-MPS_CLASS_AVAILABLE_STARTING( macos(10.14.1), ios(12.1), uikitformac(13.0), tvos(12.1))
+MPS_CLASS_AVAILABLE_STARTING( macos(10.14.1), ios(12.1), macCatalyst(13.0), tvos(12.1))
 @interface MPSNNReductionFeatureChannelsArgumentMinNode : MPSNNUnaryReductionNode
 @end    // MPSNNReductionFeatureChannelsArgumentMinNode
 
-MPS_CLASS_AVAILABLE_STARTING( macos(10.14.1), ios(12.1), uikitformac(13.0), tvos(12.1))
+MPS_CLASS_AVAILABLE_STARTING( macos(10.14.1), ios(12.1), macCatalyst(13.0), tvos(12.1))
 @interface MPSNNReductionRowMaxNode : MPSNNUnaryReductionNode
 @end    // MPSNNReductionRowMaxNode
 
-MPS_CLASS_AVAILABLE_STARTING( macos(10.14.1), ios(12.1), uikitformac(13.0), tvos(12.1))
+MPS_CLASS_AVAILABLE_STARTING( macos(10.14.1), ios(12.1), macCatalyst(13.0), tvos(12.1))
 @interface MPSNNReductionColumnMaxNode : MPSNNUnaryReductionNode
 @end    // MPSNNReductionColumnMaxNode
 
-MPS_CLASS_AVAILABLE_STARTING( macos(10.14.1), ios(12.1), uikitformac(13.0), tvos(12.1))
+MPS_CLASS_AVAILABLE_STARTING( macos(10.14.1), ios(12.1), macCatalyst(13.0), tvos(12.1))
 @interface MPSNNReductionFeatureChannelsMaxNode : MPSNNUnaryReductionNode
 @end    // MPSNNReductionFeatureChannelsMaxNode
 
-MPS_CLASS_AVAILABLE_STARTING( macos(10.14.1), ios(12.1), uikitformac(13.0), tvos(12.1))
+MPS_CLASS_AVAILABLE_STARTING( macos(10.14.1), ios(12.1), macCatalyst(13.0), tvos(12.1))
 @interface MPSNNReductionFeatureChannelsArgumentMaxNode : MPSNNUnaryReductionNode
 @end    // MPSNNReductionFeatureChannelsArgumentMaxNode
 
-MPS_CLASS_AVAILABLE_STARTING( macos(10.14.1), ios(12.1), uikitformac(13.0), tvos(12.1))
+MPS_CLASS_AVAILABLE_STARTING( macos(10.14.1), ios(12.1), macCatalyst(13.0), tvos(12.1))
 @interface MPSNNReductionRowMeanNode : MPSNNUnaryReductionNode
 @end    // MPSNNReductionRowMeanNode
 
-MPS_CLASS_AVAILABLE_STARTING( macos(10.14.1), ios(12.1), uikitformac(13.0), tvos(12.1))
+MPS_CLASS_AVAILABLE_STARTING( macos(10.14.1), ios(12.1), macCatalyst(13.0), tvos(12.1))
 @interface MPSNNReductionColumnMeanNode : MPSNNUnaryReductionNode
 @end    // MPSNNReductionColumnMeanNode
 
-MPS_CLASS_AVAILABLE_STARTING( macos(10.14.1), ios(12.1), uikitformac(13.0), tvos(12.1))
+MPS_CLASS_AVAILABLE_STARTING( macos(10.14.1), ios(12.1), macCatalyst(13.0), tvos(12.1))
 @interface MPSNNReductionFeatureChannelsMeanNode : MPSNNUnaryReductionNode
 @end    // MPSNNReductionFeatureChannelsMeanNode
 
-MPS_CLASS_AVAILABLE_STARTING( macos(10.14.1), ios(12.1), uikitformac(13.0), tvos(12.1))
+MPS_CLASS_AVAILABLE_STARTING( macos(10.14.1), ios(12.1), macCatalyst(13.0), tvos(12.1))
 @interface MPSNNReductionSpatialMeanNode : MPSNNUnaryReductionNode
 @end    // MPSNNReductionSpatialMeanNode
 
-MPS_CLASS_AVAILABLE_STARTING( macos(10.14.1), ios(12.1), uikitformac(13.0), tvos(12.1))
+MPS_CLASS_AVAILABLE_STARTING( macos(10.14.1), ios(12.1), macCatalyst(13.0), tvos(12.1))
 @interface MPSNNReductionRowSumNode : MPSNNUnaryReductionNode
 @end    // MPSNNReductionRowSumNode
 
-MPS_CLASS_AVAILABLE_STARTING( macos(10.14.1), ios(12.1), uikitformac(13.0), tvos(12.1))
+MPS_CLASS_AVAILABLE_STARTING( macos(10.14.1), ios(12.1), macCatalyst(13.0), tvos(12.1))
 @interface MPSNNReductionColumnSumNode : MPSNNUnaryReductionNode
 @end    // MPSNNReductionColumnSumNode
 
-MPS_CLASS_AVAILABLE_STARTING( macos(10.14.1), ios(12.1), uikitformac(13.0), tvos(12.1))
+MPS_CLASS_AVAILABLE_STARTING( macos(10.14.1), ios(12.1), macCatalyst(13.0), tvos(12.1))
 @interface MPSNNReductionFeatureChannelsSumNode : MPSNNUnaryReductionNode
 
 /*! @abstract   A scale factor to apply to each feature channel sum.
@@ -1464,16 +1464,16 @@
 #pragma mark -
 #pragma mark Pooling Nodes
 
-MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(11.0), uikitformac(13.0), tvos(11.0))
+MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(11.0), macCatalyst(13.0), tvos(11.0))
 /*! @abstract  A node for a MPSCNNPooling kernel
  *  @discussion This is an abstract base class that does not correspond with any
  *              particular MPSCNNKernel. Please make one of the MPSCNNPooling
  *              subclasses instead. */
 @interface MPSCNNPoolingNode : MPSNNFilterNode
-@property (readonly, nonatomic)  NSUInteger kernelWidth      MPS_AVAILABLE_STARTING( macos(10.14), ios(12.0), uikitformac(13.0), tvos(12.0));
-@property (readonly, nonatomic)  NSUInteger kernelHeight     MPS_AVAILABLE_STARTING( macos(10.14), ios(12.0), uikitformac(13.0), tvos(12.0));
-@property (readonly, nonatomic)  NSUInteger strideInPixelsX  MPS_AVAILABLE_STARTING( macos(10.14), ios(12.0), uikitformac(13.0), tvos(12.0));
-@property (readonly, nonatomic)  NSUInteger strideInPixelsY  MPS_AVAILABLE_STARTING( macos(10.14), ios(12.0), uikitformac(13.0), tvos(12.0));
+@property (readonly, nonatomic)  NSUInteger kernelWidth      MPS_AVAILABLE_STARTING( macos(10.14), ios(12.0), macCatalyst(13.0), tvos(12.0));
+@property (readonly, nonatomic)  NSUInteger kernelHeight     MPS_AVAILABLE_STARTING( macos(10.14), ios(12.0), macCatalyst(13.0), tvos(12.0));
+@property (readonly, nonatomic)  NSUInteger strideInPixelsX  MPS_AVAILABLE_STARTING( macos(10.14), ios(12.0), macCatalyst(13.0), tvos(12.0));
+@property (readonly, nonatomic)  NSUInteger strideInPixelsY  MPS_AVAILABLE_STARTING( macos(10.14), ios(12.0), macCatalyst(13.0), tvos(12.0));
 
 /*! @abstract Convenience initializer for MPSCNNPooling nodes with square non-overlapping kernels
  *  @param      sourceNode      The MPSNNImageNode representing the source MPSImage for the filter
@@ -1528,25 +1528,25 @@
 
 @end
 
-MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(11.0), uikitformac(13.0), tvos(11.0))
+MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(11.0), macCatalyst(13.0), tvos(11.0))
 /*! @abstract  A node representing a MPSCNNPoolingAverage kernel
  *  @discussion The default edge mode is MPSImageEdgeModeClamp  */
 @interface MPSCNNPoolingAverageNode : MPSCNNPoolingNode
 @end
 
-MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(11.0), uikitformac(13.0), tvos(11.0))
+MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(11.0), macCatalyst(13.0), tvos(11.0))
 /*! @abstract  A node representing a MPSCNNPoolingL2Norm kernel
  *  @discussion The default edge mode is MPSImageEdgeModeClamp  */
 @interface MPSCNNPoolingL2NormNode : MPSCNNPoolingNode
 @end
 
-MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(11.0), uikitformac(13.0), tvos(11.0))
+MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(11.0), macCatalyst(13.0), tvos(11.0))
 /*! @abstract  A node representing a MPSCNNPoolingMax kernel
  *  @discussion The default edge mode is MPSImageEdgeModeClamp  */
 @interface MPSCNNPoolingMaxNode : MPSCNNPoolingNode
 @end
 
-MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(11.0), uikitformac(13.0), tvos(11.0))
+MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(11.0), macCatalyst(13.0), tvos(11.0))
 /*! @abstract  A node for a MPSCNNDilatedPooling kernel
  *  @discussion This class corresponds to the MPSCNNDilatedPooling class. */
 @interface MPSCNNDilatedPoolingMaxNode : MPSNNFilterNode
@@ -1615,7 +1615,7 @@
 
 @end
 
-MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3))
+MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), macCatalyst(13.0), tvos(11.3))
 @interface MPSCNNPoolingGradientNode : MPSNNGradientFilterNode
 /*! @abstract make a pooling gradient node
  *  @discussion  It would be much easier to use [inferencePoolingNode gradientNodeForSourceGradient:] instead.
@@ -1662,19 +1662,19 @@
 
 @end
 
-MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3))
+MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), macCatalyst(13.0), tvos(11.3))
 @interface MPSCNNPoolingMaxGradientNode : MPSCNNPoolingGradientNode
 @end
 
-MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3))
+MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), macCatalyst(13.0), tvos(11.3))
 @interface MPSCNNPoolingAverageGradientNode : MPSCNNPoolingGradientNode
 @end
 
-MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3))
+MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), macCatalyst(13.0), tvos(11.3))
 @interface MPSCNNPoolingL2NormGradientNode : MPSCNNPoolingGradientNode
 @end
 
-MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3))
+MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), macCatalyst(13.0), tvos(11.3))
 @interface MPSCNNDilatedPoolingMaxGradientNode : MPSCNNPoolingGradientNode
 /*! @abstract make a pooling gradient node
  *  @discussion  It would be much easier to use [inferencePoolingNode gradientNodeForSourceGradient:] instead.
@@ -1724,7 +1724,7 @@
 #pragma mark - 
 #pragma mark Normalization Nodes
 
-MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(11.0), uikitformac(13.0), tvos(11.0))
+MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(11.0), macCatalyst(13.0), tvos(11.0))
 /*! @abstract virtual base class for CNN normalization nodes */
 @interface MPSCNNNormalizationNode : MPSNNFilterNode
 
@@ -1762,7 +1762,7 @@
  *             kernelHeight = kernelWidth = kernelSize
  *      @endcode
  */
-MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(11.0), uikitformac(13.0), tvos(11.0))
+MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(11.0), macCatalyst(13.0), tvos(11.0))
 @interface MPSCNNSpatialNormalizationNode : MPSCNNNormalizationNode
 
 @property (readwrite, nonatomic) NSUInteger  kernelWidth;
@@ -1777,7 +1777,7 @@
 
 @end
 
-MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3))
+MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), macCatalyst(13.0), tvos(11.3))
 @interface MPSCNNSpatialNormalizationGradientNode : MPSNNGradientFilterNode
 
 @property (readwrite, nonatomic) NSUInteger  kernelWidth;
@@ -1829,7 +1829,7 @@
  *             kernelHeight = kernelWidth = kernelSize
  *      @endcode
  */
-MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(11.0), uikitformac(13.0), tvos(11.0))
+MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(11.0), macCatalyst(13.0), tvos(11.0))
 @interface MPSCNNLocalContrastNormalizationNode : MPSCNNNormalizationNode
 
 @property (readwrite, nonatomic) float       pm;
@@ -1847,7 +1847,7 @@
 
 @end
 
-MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3))
+MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), macCatalyst(13.0), tvos(11.3))
 @interface MPSCNNLocalContrastNormalizationGradientNode : MPSNNGradientFilterNode
 +(nonnull instancetype) nodeWithSourceGradient: (MPSNNImageNode*__nonnull) sourceGradient
                                    sourceImage: (MPSNNImageNode*__nonnull) sourceImage
@@ -1919,7 +1919,7 @@
  *             kernelHeight = kernelWidth = kernelSize
  *      @endcode
  */
-MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(11.0), uikitformac(13.0), tvos(11.0))
+MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(11.0), macCatalyst(13.0), tvos(11.0))
 @interface MPSCNNCrossChannelNormalizationNode : MPSCNNNormalizationNode
 
 @property (readwrite, nonatomic) NSUInteger  kernelSizeInFeatureChannels;
@@ -1932,7 +1932,7 @@
 -(nonnull instancetype) initWithSource: (MPSNNImageNode * __nonnull) sourceNode NS_DESIGNATED_INITIALIZER;
 @end
 
-MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3))
+MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), macCatalyst(13.0), tvos(11.3))
 @interface MPSCNNCrossChannelNormalizationGradientNode : MPSNNGradientFilterNode
 +(nonnull instancetype) nodeWithSourceGradient: (MPSNNImageNode*__nonnull) sourceGradient
                                    sourceImage: (MPSNNImageNode*__nonnull) sourceImage
@@ -1950,12 +1950,12 @@
 
 @protocol MPSCNNInstanceNormalizationDataSource;
 
-MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3))
+MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), macCatalyst(13.0), tvos(11.3))
 @interface MPSCNNInstanceNormalizationNode : MPSNNFilterNode  <MPSNNTrainableNode>
 
 /*! @abstract   The training style of the forward node will be propagated to gradient nodes made from it */
 @property (readwrite, nonatomic)    MPSNNTrainingStyle trainingStyle
-            MPS_AVAILABLE_STARTING( macos(10.15), ios(13.0), uikitformac(13.0), tvos(13.0));
+            MPS_AVAILABLE_STARTING( macos(10.15), ios(13.0), macCatalyst(13.0), tvos(13.0));
 
 +(nonnull instancetype) nodeWithSource: (MPSNNImageNode * __nonnull) source
                             dataSource: (nonnull id <MPSCNNInstanceNormalizationDataSource>) dataSource;
@@ -1964,7 +1964,7 @@
                             dataSource: (nonnull id <MPSCNNInstanceNormalizationDataSource>) dataSource;
 @end
 
-MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3))
+MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), macCatalyst(13.0), tvos(11.3))
 @interface MPSCNNInstanceNormalizationGradientNode : MPSNNGradientFilterNode <MPSNNTrainableNode>
 
 +(nonnull instancetype) nodeWithSourceGradient: (MPSNNImageNode*__nonnull) sourceGradient
@@ -1978,12 +1978,12 @@
 
 @protocol MPSCNNGroupNormalizationDataSource;
 
-MPS_CLASS_AVAILABLE_STARTING(macos(10.15.0), ios(13.0), uikitformac(13.0), tvos(13.0))
+MPS_CLASS_AVAILABLE_STARTING(macos(10.15.0), ios(13.0), macCatalyst(13.0), tvos(13.0))
 @interface MPSCNNGroupNormalizationNode : MPSNNFilterNode  <MPSNNTrainableNode>
 
 /*! @abstract   The training style of the forward node will be propagated to gradient nodes made from it */
 @property (readwrite, nonatomic)    MPSNNTrainingStyle trainingStyle
-        MPS_AVAILABLE_STARTING( macos(10.15), ios(13.0), uikitformac(13.0), tvos(13.0));
+        MPS_AVAILABLE_STARTING( macos(10.15), ios(13.0), macCatalyst(13.0), tvos(13.0));
 
 +(nonnull instancetype) nodeWithSource: (MPSNNImageNode * __nonnull) source
                             dataSource: (nonnull id <MPSCNNGroupNormalizationDataSource>) dataSource;
@@ -1992,7 +1992,7 @@
                             dataSource: (nonnull id <MPSCNNGroupNormalizationDataSource>) dataSource;
 @end
 
-MPS_CLASS_AVAILABLE_STARTING(macos(10.15.0), ios(13.0), uikitformac(13.0), tvos(13.0))
+MPS_CLASS_AVAILABLE_STARTING(macos(10.15.0), ios(13.0), macCatalyst(13.0), tvos(13.0))
 @interface MPSCNNGroupNormalizationGradientNode : MPSNNGradientFilterNode <MPSNNTrainableNode>
 
 +(nonnull instancetype) nodeWithSourceGradient: (MPSNNImageNode*__nonnull) sourceGradient
@@ -2029,7 +2029,7 @@
  *              allow you to construct an identical sequence of nodes for inference
  *              and training and expect the right thing to happen.
  */
-MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3))
+MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), macCatalyst(13.0), tvos(11.3))
 @interface MPSCNNBatchNormalizationNode : MPSNNFilterNode  <MPSNNTrainableNode>
 
 /*! @abstract Options controlling how batch normalization is calculated
@@ -2038,7 +2038,7 @@
 
 /*! @abstract   The training style of the forward node will be propagated to gradient nodes made from it */
 @property (readwrite, nonatomic)    MPSNNTrainingStyle trainingStyle
-        MPS_AVAILABLE_STARTING( macos(10.15), ios(13.0), uikitformac(13.0), tvos(13.0));
+        MPS_AVAILABLE_STARTING( macos(10.15), ios(13.0), macCatalyst(13.0), tvos(13.0));
 
 +(nonnull instancetype) nodeWithSource: (MPSNNImageNode * __nonnull) source
                             dataSource: (nonnull id <MPSCNNBatchNormalizationDataSource>) dataSource;
@@ -2055,7 +2055,7 @@
  *              node. They will be called in sequence: statistics gradient until the
  *              batch is complete, then batch normalization gradient on the result.
  */
-MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3))
+MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), macCatalyst(13.0), tvos(11.3))
 @interface MPSCNNBatchNormalizationGradientNode : MPSNNGradientFilterNode <MPSNNTrainableNode>
 +(nonnull instancetype) nodeWithSourceGradient: (MPSNNImageNode*__nonnull) sourceGradient
                                    sourceImage: (MPSNNImageNode*__nonnull) sourceImage
@@ -2076,7 +2076,7 @@
 /*! @abstract Abstract Node representing a image resampling operation
  *  @discussion  Please make a MPSNNBilinearScale or MPSNNLanczosScale object instead
  */
- MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(11.0), uikitformac(13.0), tvos(11.0))
+ MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(11.0), macCatalyst(13.0), tvos(11.0))
 @interface MPSNNScaleNode : MPSNNFilterNode
 /*! @abstract create an autoreleased node to convert a MPSImage to the desired size
  *  @param  sourceNode    A valid MPSNNImageNode
@@ -2113,7 +2113,7 @@
  *                    two in any dimension causes loss of information if a
  *                    low pass filter is not run over the image first. Details
  *                    may be omitted.    */
-MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(11.0), uikitformac(13.0), tvos(11.0))
+MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(11.0), macCatalyst(13.0), tvos(11.0))
 @interface MPSNNBilinearScaleNode : MPSNNScaleNode
 @end
 
@@ -2123,7 +2123,7 @@
  *                    could prove distracting to a neural network unused to seeing it.
  *                    You should use the resampling method that was used to train the
  *                    network. */
-MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(11.0), uikitformac(13.0), tvos(11.0))
+MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(11.0), macCatalyst(13.0), tvos(11.0))
 @interface MPSNNLanczosScaleNode : MPSNNScaleNode
 @end
 
@@ -2131,7 +2131,7 @@
 #pragma mark -
 #pragma mark Arithmetic
 
-MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(11.0), uikitformac(13.0), tvos(11.0))
+MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(11.0), macCatalyst(13.0), tvos(11.0))
 /*! @abstract virtual base class for basic arithmetic nodes */
 @interface MPSNNBinaryArithmeticNode : MPSNNFilterNode
 
@@ -2163,7 +2163,7 @@
  *  @discussion Create two new arithmetic gradient nodes - one that computes the gradient for the primary
  *  source image and one that computes the gradient for the secondary sourcefrom the inference pass.
  */
--(NSArray <MPSNNGradientFilterNode*> * __nonnull) gradientFiltersWithSources: (NSArray<MPSNNImageNode*> * __nonnull) gradientImages MPS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3));
+-(NSArray <MPSNNGradientFilterNode*> * __nonnull) gradientFiltersWithSources: (NSArray<MPSNNImageNode*> * __nonnull) gradientImages MPS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), macCatalyst(13.0), tvos(11.3));
 
 @property (readwrite, nonatomic) float primaryScale;
 @property (readwrite, nonatomic) float secondaryScale;
@@ -2179,27 +2179,27 @@
 
 @end
 
-MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(11.0), uikitformac(13.0), tvos(11.0))
+MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(11.0), macCatalyst(13.0), tvos(11.0))
 /*! @abstract returns elementwise sum of left + right */
 @interface MPSNNAdditionNode : MPSNNBinaryArithmeticNode
 @end
 
-MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(11.0), uikitformac(13.0), tvos(11.0))
+MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(11.0), macCatalyst(13.0), tvos(11.0))
 /*! @abstract returns elementwise difference of left - right */
 @interface MPSNNSubtractionNode : MPSNNBinaryArithmeticNode
 @end
 
-MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(11.0), uikitformac(13.0), tvos(11.0))
+MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(11.0), macCatalyst(13.0), tvos(11.0))
 /*! @abstract returns elementwise product of left * right */
 @interface MPSNNMultiplicationNode : MPSNNBinaryArithmeticNode
 @end
 
-MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(11.0), uikitformac(13.0), tvos(11.0))
+MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(11.0), macCatalyst(13.0), tvos(11.0))
 /*! @abstract returns elementwise quotient of left / right */
 @interface MPSNNDivisionNode : MPSNNBinaryArithmeticNode
 @end
 
-MPS_CLASS_AVAILABLE_STARTING( macos(10.14.1), ios(12.1), uikitformac(13.0), tvos(12.1))
+MPS_CLASS_AVAILABLE_STARTING( macos(10.14.1), ios(12.1), macCatalyst(13.0), tvos(12.1))
 /*! @abstract returns elementwise comparison of left and right */
 @interface MPSNNComparisonNode : MPSNNBinaryArithmeticNode
 
@@ -2214,7 +2214,7 @@
 #pragma mark -
 #pragma mark Arithmetic Gradient
 
-MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3))
+MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), macCatalyst(13.0), tvos(11.3))
 @interface MPSNNArithmeticGradientNode : MPSNNGradientFilterNode
 /*! @abstract create a new arithmetic gradient node
  *  @discussion See also -[MPSCNNNeuronNode gradientFilterNodesWithSources:]
@@ -2266,7 +2266,7 @@
 
 @end
 
-MPS_CLASS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3))
+MPS_CLASS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), macCatalyst(13.0), tvos(11.3))
 /*! @abstract returns gradient for either primary or secondary source image from the inference pass.
  *  Use the isSecondarySourceFilter property to indicate whether this filter is computing the gradient
  *  for the primary or secondary source image from the inference pass.
@@ -2274,7 +2274,7 @@
 @interface MPSNNAdditionGradientNode : MPSNNArithmeticGradientNode
 @end
 
-MPS_CLASS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3))
+MPS_CLASS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), macCatalyst(13.0), tvos(11.3))
 /*! @abstract returns gradient for either primary or secondary source image from the inference pass.
  *  Use the isSecondarySourceFilter property to indicate whether this filter is computing the gradient
  *  for the primary or secondary source image from the inference pass.
@@ -2282,7 +2282,7 @@
 @interface MPSNNSubtractionGradientNode : MPSNNArithmeticGradientNode
 @end
 
-MPS_CLASS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3))
+MPS_CLASS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), macCatalyst(13.0), tvos(11.3))
 /*! @abstract returns gradient for either primary or secondary source image from the inference pass.
  *  Use the isSecondarySourceFilter property to indicate whether this filter is computing the gradient
  *  for the primary or secondary source image from the inference pass.
@@ -2293,7 +2293,7 @@
 #pragma mark -
 #pragma mark Dropout
 
-MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3))
+MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), macCatalyst(13.0), tvos(11.3))
 @interface MPSCNNDropoutNode : MPSNNFilterNode
 +(nonnull instancetype) nodeWithSource: (MPSNNImageNode * __nonnull) source;
 -(nonnull instancetype) initWithSource: (MPSNNImageNode * __nonnull) source;
@@ -2320,7 +2320,7 @@
 
 @end
 
-MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3))
+MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), macCatalyst(13.0), tvos(11.3))
 @interface MPSCNNDropoutGradientNode : MPSNNGradientFilterNode
 /*! @abstract create a new dropout gradient node
  *  @discussion See also -[MPSCNNNeuronNode gradientFilterNodeWithSources:]
@@ -2361,11 +2361,11 @@
  *               that holds the images.  The MPSNNLabelsNode is a place
  *               holder in the graph for these nodes. The MPSNNLabels node
  *               is taken as an input to the Loss node*/
-MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3))
+MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), macCatalyst(13.0), tvos(11.3))
 @interface MPSNNLabelsNode : MPSNNStateNode
 @end
 
-MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3))
+MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), macCatalyst(13.0), tvos(11.3))
 /*! @class MPSCNNLossNode
  *  @discussion  This node calculates loss information during training
  *               typically immediately after the inference portion
@@ -2399,7 +2399,7 @@
 
 @class MPSCNNYOLOLossDescriptor;
 
-MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3))
+MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), macCatalyst(13.0), tvos(11.3))
 /*! @class MPSCNNYOLOLossNode
  *  @discussion  This node calculates loss information during training
  *               typically immediately after the inference portion
@@ -2431,7 +2431,7 @@
 #pragma mark -
 #pragma mark Other Nodes
 
-MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(11.0), uikitformac(13.0), tvos(11.0))
+MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(11.0), macCatalyst(13.0), tvos(11.0))
 /*! Node representing a the concatenation (in the feature channel dimension) of the results from one or more kernels */
 @interface MPSNNConcatenationNode : MPSNNFilterNode
 /*! @abstract   Init a autoreleased node that concatenates feature channels from multiple images
@@ -2502,7 +2502,7 @@
 
 @end
 
-MPS_CLASS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3))
+MPS_CLASS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), macCatalyst(13.0), tvos(11.3))
 /*! @class MPSNNConcatenationGradientNode
  *  @abstract  A MPSNNSlice filter that operates as the conjugate computation for concatentation operators during training
  *  @discussion As concatenation is formally just a copy and not a computation, there isn't a lot of arithmetic for
@@ -2531,7 +2531,7 @@
 
 @end
 
-MPS_CLASS_AVAILABLE_STARTING( macos(10.14.1), ios(12.1), uikitformac(13.0), tvos(12.1))
+MPS_CLASS_AVAILABLE_STARTING( macos(10.14.1), ios(12.1), macCatalyst(13.0), tvos(12.1))
 /*! @abstract  A node for a MPSNNReshape kernel */
 @interface MPSNNReshapeNode : MPSNNFilterNode
 
@@ -2560,7 +2560,7 @@
                  resultFeatureChannels: (NSUInteger) resultFeatureChannels;
 @end
 
-MPS_CLASS_AVAILABLE_STARTING(macos(10.14.1), ios(12.1), uikitformac(13.0), tvos(12.1))
+MPS_CLASS_AVAILABLE_STARTING(macos(10.14.1), ios(12.1), macCatalyst(13.0), tvos(12.1))
 @interface MPSNNReshapeGradientNode : MPSNNGradientFilterNode
 /*! @abstract   A node to represent the gradient of a reshape node.
  *  @param sourceGradient   The input gradient from the 'downstream' gradient filter.
@@ -2579,7 +2579,7 @@
                                  gradientState: (MPSNNGradientStateNode*__nonnull) gradientState;
 @end
 
-MPS_CLASS_AVAILABLE_STARTING(macos(10.14.1), ios(12.1), uikitformac(13.0), tvos(12.1))
+MPS_CLASS_AVAILABLE_STARTING(macos(10.14.1), ios(12.1), macCatalyst(13.0), tvos(12.1))
 @interface MPSNNReductionSpatialMeanGradientNode : MPSNNGradientFilterNode
 /*! @abstract   A node to represent the gradient of a spatial mean reduction node.
  *  @param sourceGradient   The input gradient from the 'downstream' gradient filter.
@@ -2599,7 +2599,7 @@
 @end
 
 
-MPS_CLASS_AVAILABLE_STARTING( macos(10.14.1), ios(12.1), uikitformac(13.0), tvos(12.1))
+MPS_CLASS_AVAILABLE_STARTING( macos(10.14.1), ios(12.1), macCatalyst(13.0), tvos(12.1))
 /*!  @class         MPSNNPadNode
  *   @abstract      A node for a MPSNNPad kernel
  *   @discussion    You should not use this node to zero pad your data in the XY-plane.
@@ -2648,7 +2648,7 @@
                               edgeMode: (MPSImageEdgeMode) edgeMode;
 @end
 
-MPS_CLASS_AVAILABLE_STARTING(macos(10.14.1), ios(12.1), uikitformac(13.0), tvos(12.1))
+MPS_CLASS_AVAILABLE_STARTING(macos(10.14.1), ios(12.1), macCatalyst(13.0), tvos(12.1))
 @interface MPSNNPadGradientNode : MPSNNGradientFilterNode
 /*! @abstract   A node to represent the gradient of a padding node.
  *  @param      sourceGradient   The input gradient from the 'downstream' gradient filter.
@@ -2671,7 +2671,7 @@
 
 
 
-MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(11.0), uikitformac(13.0), tvos(11.0))
+MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(11.0), macCatalyst(13.0), tvos(11.0))
 /*! Node representing a MPSCNNSoftMax kernel */
 @interface MPSCNNSoftMaxNode : MPSNNFilterNode
 /*! @abstract   Init a node representing a autoreleased MPSCNNSoftMax kernel
@@ -2688,7 +2688,7 @@
 
 @end
 
-MPS_CLASS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3))
+MPS_CLASS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), macCatalyst(13.0), tvos(11.3))
 /*! Node representing a MPSCNNSoftMaxGradient kernel */
 @interface MPSCNNSoftMaxGradientNode : MPSNNGradientFilterNode
 +(nonnull instancetype) nodeWithSourceGradient: (MPSNNImageNode*__nonnull) sourceGradient
@@ -2701,7 +2701,7 @@
 
 @end
 
-MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(11.0), uikitformac(13.0), tvos(11.0))
+MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(11.0), macCatalyst(13.0), tvos(11.0))
 /*! Node representing a MPSCNNLogSoftMax kernel */
 @interface MPSCNNLogSoftMaxNode : MPSNNFilterNode
 /*! @abstract   Init a node representing a autoreleased MPSCNNLogSoftMax kernel
@@ -2718,7 +2718,7 @@
 
 @end
 
-MPS_CLASS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3))
+MPS_CLASS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), macCatalyst(13.0), tvos(11.3))
 /*! Node representing a MPSCNNLogSoftMaxGradient kernel */
 @interface MPSCNNLogSoftMaxGradientNode : MPSNNGradientFilterNode
 +(nonnull instancetype) nodeWithSourceGradient: (MPSNNImageNode*__nonnull) sourceGradient
@@ -2731,7 +2731,7 @@
 @end
 
 
-MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(11.0), uikitformac(13.0), tvos(11.0))
+MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(11.0), macCatalyst(13.0), tvos(11.0))
 /*! Node representing a MPSCNNUpsamplingNearest kernel */
 @interface MPSCNNUpsamplingNearestNode : MPSNNFilterNode
 /*! @abstract Convenience initializer for an autoreleased MPSCNNUpsamplingNearest nodes
@@ -2759,7 +2759,7 @@
 
 @end
 
-MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(11.0), uikitformac(13.0), tvos(11.0))
+MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(11.0), macCatalyst(13.0), tvos(11.0))
 /*! Node representing a MPSCNNUpsamplingBilinear kernel */
 @interface MPSCNNUpsamplingBilinearNode : MPSNNFilterNode
 /*! @abstract   Init a autoreleased node representing a MPSCNNUpsamplingBilinear kernel
@@ -2813,7 +2813,7 @@
 
 @end
 
-MPS_CLASS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3))
+MPS_CLASS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), macCatalyst(13.0), tvos(11.3))
 /*! Node representing a MPSCNNUpsamplingNearest kernel */
 @interface MPSCNNUpsamplingNearestGradientNode : MPSNNGradientFilterNode
 
@@ -2851,7 +2851,7 @@
 
 @end
 
-MPS_CLASS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3))
+MPS_CLASS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), macCatalyst(13.0), tvos(11.3))
 /*! Node representing a MPSCNNUpsamplingBilinear kernel */
 @interface MPSCNNUpsamplingBilinearGradientNode : MPSNNGradientFilterNode
 
@@ -2908,7 +2908,7 @@
 
 
 
-MPS_CLASS_AVAILABLE_STARTING( macos(10.15), ios(13.0), uikitformac(13.0), tvos(13.0))
+MPS_CLASS_AVAILABLE_STARTING( macos(10.15), ios(13.0), macCatalyst(13.0), tvos(13.0))
 /*! Node representing a @ref MPSNNGramMatrixCalculation kernel */
 @interface MPSNNGramMatrixCalculationNode : MPSNNFilterNode
 
@@ -2955,7 +2955,7 @@
 
 @end
 
-MPS_CLASS_AVAILABLE_STARTING( macos(10.15.0), ios(13.0), uikitformac(13.0), tvos(13.0))
+MPS_CLASS_AVAILABLE_STARTING( macos(10.15.0), ios(13.0), macCatalyst(13.0), tvos(13.0))
 /*! Node representing a @ref MPSNNGramMatrixCalculationGradient kernel */
 @interface MPSNNGramMatrixCalculationGradientNode : MPSNNGradientFilterNode
 
@@ -3009,7 +3009,7 @@
 
 @class MPSNNLossGradientNode;
 
-MPS_CLASS_AVAILABLE_STARTING( macos(10.15), ios(13.0), uikitformac(13.0), tvos(13.0))
+MPS_CLASS_AVAILABLE_STARTING( macos(10.15), ios(13.0), macCatalyst(13.0), tvos(13.0))
 /*! Node representing a @ref MPSNNForwardLoss kernel */
 @interface MPSNNForwardLossNode : MPSNNFilterNode
 
@@ -3074,7 +3074,7 @@
 
 @end
 
-MPS_CLASS_AVAILABLE_STARTING( macos(10.15.0), ios(13.0), uikitformac(13.0), tvos(13.0))
+MPS_CLASS_AVAILABLE_STARTING( macos(10.15.0), ios(13.0), macCatalyst(13.0), tvos(13.0))
 /*! Node representing a @ref MPSNNLossGradient kernel */
 @interface MPSNNLossGradientNode : MPSNNGradientFilterNode
 
@@ -3157,7 +3157,7 @@
 
 @end
 
-MPS_CLASS_AVAILABLE_STARTING( macos(10.15.0), ios(13.0), uikitformac(13.0), tvos(13.0))
+MPS_CLASS_AVAILABLE_STARTING( macos(10.15.0), ios(13.0), macCatalyst(13.0), tvos(13.0))
 /*!  @class         MPSNNInitialGradientNode
  *   @abstract      A node for a MPSNNInitialGradient kernel
  *   @discussion    This node can be used to generate a starting point for an arbitrary gradient computation.
diff -ruN /tmp/22092-5719/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSNNGridSample.h /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSNNGridSample.h
--- /tmp/22092-5719/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSNNGridSample.h	2019-07-29 14:47:38.000000000 -0400
+++ /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSNNGridSample.h	2019-07-25 17:56:55.000000000 -0400
@@ -23,7 +23,7 @@
  *
  */
 
-MPS_CLASS_AVAILABLE_STARTING( macos(10.15), ios(13.0), uikitformac(13.0), tvos(13.0))
+MPS_CLASS_AVAILABLE_STARTING( macos(10.15), ios(13.0), macCatalyst(13.0), tvos(13.0))
 @interface MPSNNGridSample : MPSCNNBinaryKernel
 
 
diff -ruN /tmp/22092-5719/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSNNOptimizers.h /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSNNOptimizers.h
--- /tmp/22092-5719/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSNNOptimizers.h	2019-07-29 14:47:38.000000000 -0400
+++ /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSNNOptimizers.h	2019-07-25 17:55:29.000000000 -0400
@@ -37,20 +37,20 @@
     typedef NS_ENUM(NSUInteger, MPSNNRegularizationType)
 #endif
     {
-        MPSNNRegularizationTypeNone MPS_ENUM_AVAILABLE_STARTING( macos(10.14), ios(12.0), uikitformac(13.0), tvos(12.0)) MPS_SWIFT_NAME(None) = 0,
+        MPSNNRegularizationTypeNone MPS_ENUM_AVAILABLE_STARTING( macos(10.14), ios(12.0), macCatalyst(13.0), tvos(12.0)) MPS_SWIFT_NAME(None) = 0,
         /*!
          *  Apply L1 regularization. L1 norm of weights, will be considered to be added to the loss to be minimized.
          *  the gradient of the regularization loss turns to be 1 scaled with regularizationScale,
          *  so we add that to the incoming gradient of value.
          */
-        MPSNNRegularizationTypeL1 MPS_ENUM_AVAILABLE_STARTING( macos(10.14), ios(12.0), uikitformac(13.0), tvos(12.0)) = 1,
+        MPSNNRegularizationTypeL1 MPS_ENUM_AVAILABLE_STARTING( macos(10.14), ios(12.0), macCatalyst(13.0), tvos(12.0)) = 1,
         /*!
          *  Apply L2 regularization. L2 norm of weights, will be considered to be added to the loss to be minimized.
          *  the gradient of the regularization loss turns to be the original value scaled with regularizationScale,
          *  so we add that to the incoming gradient of value.
          */
-        MPSNNRegularizationTypeL2 MPS_ENUM_AVAILABLE_STARTING( macos(10.14), ios(12.0), uikitformac(13.0), tvos(12.0)) = 2,
-    } API_AVAILABLE(macos(10.14), ios(12.0))
+        MPSNNRegularizationTypeL2 MPS_ENUM_AVAILABLE_STARTING( macos(10.14), ios(12.0), macCatalyst(13.0), tvos(12.0)) = 2,
+    } NS_ENUM_AVAILABLE(10_14, 12_0)
 #if defined(DOXYGEN)
     MPSNNRegularizationType
 #endif
@@ -66,7 +66,7 @@
  *              If regularization is chosen the appropriate regularization loss gradient is added to the value gradient.
  *
  */
-MPS_CLASS_AVAILABLE_STARTING(macos(10.14), ios(12.0), uikitformac(13.0), tvos(12.0))
+MPS_CLASS_AVAILABLE_STARTING(macos(10.14), ios(12.0), macCatalyst(13.0), tvos(12.0))
 @interface  MPSNNOptimizerDescriptor : NSObject
 
 /*! @property   learningRate
@@ -199,7 +199,7 @@
  *
  *
  */
-MPS_CLASS_AVAILABLE_STARTING(macos(10.14), ios(12.0), uikitformac(13.0), tvos(12.0))
+MPS_CLASS_AVAILABLE_STARTING(macos(10.14), ios(12.0), macCatalyst(13.0), tvos(12.0))
 @interface  MPSNNOptimizer : MPSKernel
 
 /*! @property   learningRate
@@ -278,7 +278,7 @@
  *                m[t] is momentum of gradients it is a state we keep updating every update iteration
  *
  */
-MPS_CLASS_AVAILABLE_STARTING(macos(10.14), ios(12.0), uikitformac(13.0), tvos(12.0))
+MPS_CLASS_AVAILABLE_STARTING(macos(10.14), ios(12.0), macCatalyst(13.0), tvos(12.0))
 @interface  MPSNNOptimizerStochasticGradientDescent : MPSNNOptimizer
 
 
@@ -373,7 +373,7 @@
             inputValuesMatrix: (nonnull MPSMatrix *) inputValuesMatrix
           inputMomentumMatrix: (nullable MPSMatrix *) inputMomentumMatrix
            resultValuesMatrix: (nonnull MPSMatrix *) resultValuesMatrix
-MPS_AVAILABLE_STARTING(macos(10.15), ios(13.0), uikitformac(13.0), tvos(13.0))
+MPS_AVAILABLE_STARTING(macos(10.15), ios(13.0), macCatalyst(13.0), tvos(13.0))
 MPS_SWIFT_NAME(encode(commandBuffer:inputGradientMatrix:inputValuesMatrix:inputMomentumMatrix:resultValuesMatrix:));
 
 
@@ -521,7 +521,7 @@
  *                s[t] is weighted sum of squares of gradients
  *
  */
-MPS_CLASS_AVAILABLE_STARTING(macos(10.14), ios(12.0), uikitformac(13.0), tvos(12.0))
+MPS_CLASS_AVAILABLE_STARTING(macos(10.14), ios(12.0), macCatalyst(13.0), tvos(12.0))
 @interface  MPSNNOptimizerRMSProp : MPSNNOptimizer
 
 
@@ -608,7 +608,7 @@
             inputValuesMatrix: (nonnull MPSMatrix *) inputValuesMatrix
       inputSumOfSquaresMatrix: (nonnull MPSMatrix *) inputSumOfSquaresMatrix
            resultValuesMatrix: (nonnull MPSMatrix *) resultValuesMatrix
-MPS_AVAILABLE_STARTING(macos(10.15), ios(13.0), uikitformac(13.0), tvos(13.0))
+MPS_AVAILABLE_STARTING(macos(10.15), ios(13.0), macCatalyst(13.0), tvos(13.0))
 MPS_SWIFT_NAME(encode(commandBuffer:inputGradientMatrix:inputValuesMatrix:inputSumOfSquaresMatrix:resultValuesMatrix:));
 
 
@@ -742,7 +742,7 @@
  *                m[t] is momentum
  *
  */
-MPS_CLASS_AVAILABLE_STARTING(macos(10.14), ios(12.0), uikitformac(13.0), tvos(12.0))
+MPS_CLASS_AVAILABLE_STARTING(macos(10.14), ios(12.0), macCatalyst(13.0), tvos(12.0))
 @interface  MPSNNOptimizerAdam : MPSNNOptimizer
 
 /*! @property   beta1
@@ -848,7 +848,7 @@
           inputMomentumMatrix: (nonnull MPSMatrix *) inputMomentumMatrix
           inputVelocityMatrix: (nonnull MPSMatrix *) inputVelocityMatrix
            resultValuesMatrix: (nonnull MPSMatrix *) resultValuesMatrix
-MPS_AVAILABLE_STARTING(macos(10.15), ios(13.0), uikitformac(13.0), tvos(13.0))
+MPS_AVAILABLE_STARTING(macos(10.15), ios(13.0), macCatalyst(13.0), tvos(13.0))
 MPS_SWIFT_NAME(encode(commandBuffer:inputGradientMatrix:inputValuesMatrix:inputMomentumMatrix:inputVelocityMatrix:resultValuesMatrix:));
 
 
@@ -884,7 +884,7 @@
           inputVelocityVector: (nonnull MPSVector *) inputVelocityVector
         maximumVelocityVector: (nullable MPSVector *) maximumVelocityVector
            resultValuesVector: (nonnull MPSVector *) resultValuesVector
-MPS_AVAILABLE_STARTING(macos(10.15), ios(13.0), uikitformac(13.0), tvos(13.0))
+MPS_AVAILABLE_STARTING(macos(10.15), ios(13.0), macCatalyst(13.0), tvos(13.0))
 MPS_SWIFT_NAME(encode(commandBuffer:inputGradientVector:inputValuesVector:inputMomentumVector:inputVelocityVector:maximumVelocityVector:resultValuesVector:));
 
 -(void) encodeToCommandBuffer: (nonnull id <MTLCommandBuffer>)  commandBuffer
@@ -894,7 +894,7 @@
           inputVelocityMatrix: (nonnull MPSMatrix *) inputVelocityMatrix
         maximumVelocityMatrix: (nullable MPSMatrix *) maximumVelocityMatrix
            resultValuesMatrix: (nonnull MPSMatrix *) resultValuesMatrix
-MPS_AVAILABLE_STARTING(macos(10.15), ios(13.0), uikitformac(13.0), tvos(13.0))
+MPS_AVAILABLE_STARTING(macos(10.15), ios(13.0), macCatalyst(13.0), tvos(13.0))
 MPS_SWIFT_NAME(encode(commandBuffer:inputGradientMatrix:inputValuesMatrix:inputMomentumMatrix:inputVelocityMatrix:maximumVelocityMatrix:resultValuesMatrix:));
 
 
@@ -970,7 +970,7 @@
          inputVelocityVectors: (nonnull NSArray<MPSVector *>*) inputVelocityVectors
        maximumVelocityVectors: (nullable NSArray<MPSVector *>*) maximumVelocityVectors
                   resultState: (nonnull MPSCNNConvolutionWeightsAndBiasesState *) resultState
-MPS_AVAILABLE_STARTING(macos(10.15), ios(13.0), uikitformac(13.0), tvos(13.0))
+MPS_AVAILABLE_STARTING(macos(10.15), ios(13.0), macCatalyst(13.0), tvos(13.0))
 MPS_SWIFT_NAME(encode(commandBuffer:convolutionGradientState:convolutionSourceState:inputMomentumVectors:inputVelocityVectors:maximumVelocityVectors:resultState:));
 
 
@@ -1042,7 +1042,7 @@
          inputVelocityVectors: (nonnull NSArray<MPSVector *>*) inputVelocityVectors
        maximumVelocityVectors: (nullable NSArray<MPSVector *>*) maximumVelocityVectors
                   resultState: (nonnull MPSCNNNormalizationGammaAndBetaState *) resultState
-MPS_AVAILABLE_STARTING(macos(10.15), ios(13.0), uikitformac(13.0), tvos(13.0))
+MPS_AVAILABLE_STARTING(macos(10.15), ios(13.0), macCatalyst(13.0), tvos(13.0))
 MPS_SWIFT_NAME(encode(commandBuffer:batchNormalizationState:inputMomentumVectors:inputVelocityVectors:maximumVelocityVectors:resultState:));
 
 /*!
@@ -1118,7 +1118,7 @@
                      inputVelocityVectors: (nonnull NSArray<MPSVector *>*) inputVelocityVectors
                    maximumVelocityVectors: (nullable NSArray<MPSVector *>*) maximumVelocityVectors
                               resultState: (nonnull MPSCNNNormalizationGammaAndBetaState *) resultState
-MPS_AVAILABLE_STARTING(macos(10.15), ios(13.0), uikitformac(13.0), tvos(13.0))
+MPS_AVAILABLE_STARTING(macos(10.15), ios(13.0), macCatalyst(13.0), tvos(13.0))
 MPS_SWIFT_NAME(encode(commandBuffer:batchNormalizationGradientState:batchNormalizationSourceState:inputMomentumVectors:inputVelocityVectors:maximumVelocityVectors:resultState:));
 
 
diff -ruN /tmp/22092-5719/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSNNReduce.h /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSNNReduce.h
--- /tmp/22092-5719/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSNNReduce.h	2019-07-29 14:47:38.000000000 -0400
+++ /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSNNReduce.h	2019-07-25 17:56:56.000000000 -0400
@@ -33,7 +33,7 @@
  *                   - Reduce column sum
  *                   - Reduce feature channels sum
  */
-MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3))
+MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), macCatalyst(13.0), tvos(11.3))
 @interface  MPSNNReduceUnary : MPSCNNKernel
 
 /*! @property   clipRectSource
@@ -58,7 +58,7 @@
  *  @class      MPSNNReduceRowMin
  *  @discussion The MPSNNReduceRowMin performs a reduction operation returning the mininmum value for each row of an image
  */
-MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3))
+MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), macCatalyst(13.0), tvos(11.3))
 @interface  MPSNNReduceRowMin : MPSNNReduceUnary
 
 /*!
@@ -85,7 +85,7 @@
  *  @class      MPSNNReduceColumnMin
  *  @discussion The MPSNNReduceColumnMin performs a reduction operation returning the mininmum value for each column of an image
  */
-MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3))
+MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), macCatalyst(13.0), tvos(11.3))
 @interface  MPSNNReduceColumnMin : MPSNNReduceUnary
 
 /*!
@@ -111,7 +111,7 @@
  *  @class      MPSNNReduceFeatureChannelsMin
  *  @discussion The MPSNNReduceFeatureChannelsMin performs a reduction operation returning the mininmum value for feature channels of an image
  */
-MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3))
+MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), macCatalyst(13.0), tvos(11.3))
 @interface  MPSNNReduceFeatureChannelsMin : MPSNNReduceUnary
 
 /*!
@@ -138,7 +138,7 @@
  *  @discussion The MPSNNReduceFeatureChannelsArgumentMin returns the argument index that is the
  *              location of the minimum value for feature channels of an image
  */
-MPS_CLASS_AVAILABLE_STARTING(macos(10.14), ios(12.0), uikitformac(13.0), tvos(12.0))
+MPS_CLASS_AVAILABLE_STARTING(macos(10.14), ios(12.0), macCatalyst(13.0), tvos(12.0))
 @interface  MPSNNReduceFeatureChannelsArgumentMin : MPSNNReduceUnary
 
 /*!
@@ -165,7 +165,7 @@
  *  @class      MPSNNReduceRowMax
  *  @discussion The MPSNNReduceRowMax performs a reduction operation returning the maximum value for each row of an image
  */
-MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3))
+MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), macCatalyst(13.0), tvos(11.3))
 @interface  MPSNNReduceRowMax : MPSNNReduceUnary
 
 /*!
@@ -191,7 +191,7 @@
  *  @class      MPSNNReduceColumnMax
  *  @discussion The MPSNNReduceColumnMax performs a reduction operation returning the maximum value for each column of an image
  */
-MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3))
+MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), macCatalyst(13.0), tvos(11.3))
 @interface  MPSNNReduceColumnMax : MPSNNReduceUnary
 
 /*!
@@ -217,7 +217,7 @@
  *  @class      MPSNNReduceFeatureChannelsMax
  *  @discussion The MPSNNReduceFeatureChannelsMax performs a reduction operation returning the maximum value for feature channels of an image
  */
-MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3))
+MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), macCatalyst(13.0), tvos(11.3))
 @interface  MPSNNReduceFeatureChannelsMax : MPSNNReduceUnary
 
 /*!
@@ -244,7 +244,7 @@
  *  @discussion The MPSNNReduceFeatureChannelsArgumentMax performs returns the argument index that is the
  *              location of the maximum value for feature channels of an image
  */
-MPS_CLASS_AVAILABLE_STARTING(macos(10.14), ios(12.0), uikitformac(13.0), tvos(12.0))
+MPS_CLASS_AVAILABLE_STARTING(macos(10.14), ios(12.0), macCatalyst(13.0), tvos(12.0))
 @interface  MPSNNReduceFeatureChannelsArgumentMax : MPSNNReduceUnary
 
 /*!
@@ -271,7 +271,7 @@
  *  @class      MPSNNReduceRowMean
  *  @discussion The MPSNNReduceRowMean performs a reduction operation returning the mean value for each row of an image
  */
-MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3))
+MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), macCatalyst(13.0), tvos(11.3))
 @interface  MPSNNReduceRowMean : MPSNNReduceUnary
 
 /*!
@@ -297,7 +297,7 @@
  *  @class      MPSNNReduceColumnMean
  *  @discussion The MPSNNReduceColumnMean performs a reduction operation returning the mean value for each column of an image
  */
-MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3))
+MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), macCatalyst(13.0), tvos(11.3))
 @interface  MPSNNReduceColumnMean : MPSNNReduceUnary
 
 /*!
@@ -323,7 +323,7 @@
  *  @class      MPSNNReduceFeatureChannelsMean
  *  @discussion The MPSNNReduceFeatureChannelsMean performs a reduction operation returning the mean value for each column of an image
  */
-MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3))
+MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), macCatalyst(13.0), tvos(11.3))
 @interface  MPSNNReduceFeatureChannelsMean : MPSNNReduceUnary
 
 /*!
@@ -349,7 +349,7 @@
  *  @class      MPSNNReduceRowSum
  *  @discussion The MPSNNReduceRowSum performs a reduction operation returning the sum for each row of an image
  */
-MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3))
+MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), macCatalyst(13.0), tvos(11.3))
 @interface  MPSNNReduceRowSum : MPSNNReduceUnary
 
 /*!
@@ -375,7 +375,7 @@
  *  @class      MPSNNReduceColumnSum
  *  @discussion The MPSNNReduceColumnSum performs a reduction operation returning the sum for each column of an image
  */
-MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3))
+MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), macCatalyst(13.0), tvos(11.3))
 @interface  MPSNNReduceColumnSum : MPSNNReduceUnary
 
 /*!
@@ -402,7 +402,7 @@
  *  @class      MPSNNReduceFeatureChannelsSum
  *  @discussion The MPSNNReduceFeatureChannelsSum performs a reduction operation returning the sum for each column of an image
  */
-MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3))
+MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), macCatalyst(13.0), tvos(11.3))
 @interface  MPSNNReduceFeatureChannelsSum : MPSNNReduceUnary
 
 /*! @property   weight
@@ -441,7 +441,7 @@
  *              The reduction operations supported are:
  *                   - Reduce feature channels mean
  */
-MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3))
+MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), macCatalyst(13.0), tvos(11.3))
 @interface  MPSNNReduceBinary : MPSCNNBinaryKernel
 
 /*!
@@ -478,7 +478,7 @@
 @end  /* MPSNNReduceBinary */
 
 
-MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3))
+MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), macCatalyst(13.0), tvos(11.3))
 @interface  MPSNNReduceFeatureChannelsAndWeightsMean : MPSNNReduceBinary
 
 /*!
@@ -499,7 +499,7 @@
 
 @end  /* MPSNNReduceFeatureChannelsAndWeightsMean */
 
-MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3))
+MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), macCatalyst(13.0), tvos(11.3))
 @interface  MPSNNReduceFeatureChannelsAndWeightsSum : MPSNNReduceBinary
 
 /*!
@@ -553,7 +553,7 @@
  *              M = {-windowInX*strideInX, (-windowInX + 1)*strideInX,  ... 0 ... , (windowInX - 1)*strideInX, windowInX*strideInX},
  *              N = {-windowInY*strideInY, (-windowInY + 1)*strideInY,  ... 0 ... , (windowInY - 1)*strideInY, windowInX*strideInY}
  */
-MPS_CLASS_AVAILABLE_STARTING(macos(10.15.0), ios(13.0), uikitformac(13.0), tvos(13.0))
+MPS_CLASS_AVAILABLE_STARTING(macos(10.15.0), ios(13.0), macCatalyst(13.0), tvos(13.0))
 @interface MPSNNLocalCorrelation : MPSNNReduceBinary
 
 /*!
diff -ruN /tmp/22092-5719/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSNNReshape.h /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSNNReshape.h
--- /tmp/22092-5719/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSNNReshape.h	2019-07-29 14:47:38.000000000 -0400
+++ /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSNNReshape.h	2019-07-25 17:47:29.000000000 -0400
@@ -23,7 +23,7 @@
  *
  */
 
-MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3))
+MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), macCatalyst(13.0), tvos(11.3))
 @interface MPSNNReshape : MPSCNNKernel
 
 /*!
@@ -46,7 +46,7 @@
  *              of the forward reshape kernel's source image.
  *
  */
-MPS_CLASS_AVAILABLE_STARTING( macos(10.14.1), ios(12.1), uikitformac(13.0), tvos(12.1))
+MPS_CLASS_AVAILABLE_STARTING( macos(10.14.1), ios(12.1), macCatalyst(13.0), tvos(12.1))
 @interface MPSNNReshapeGradient : MPSCNNGradientKernel
 
 /*!
@@ -150,7 +150,7 @@
  *
  */
 
-MPS_CLASS_AVAILABLE_STARTING(macos(10.14.1), ios(12.1), uikitformac(13.0), tvos(12.1))
+MPS_CLASS_AVAILABLE_STARTING(macos(10.14.1), ios(12.1), macCatalyst(13.0), tvos(12.1))
 @interface MPSNNPad : MPSCNNKernel
 
 /*! @property   paddingSizeBefore
@@ -304,7 +304,7 @@
  *              NOTE: In case the forward pass defined a slice operation in feature channels then
  *              the channels not read in the forward pass will be filled with zeros in the gradient pass.
  */
-MPS_CLASS_AVAILABLE_STARTING( macos(10.14.1), ios(12.1), uikitformac(13.0), tvos(12.1))
+MPS_CLASS_AVAILABLE_STARTING( macos(10.14.1), ios(12.1), macCatalyst(13.0), tvos(12.1))
 @interface MPSNNPadGradient : MPSCNNGradientKernel
 
 
diff -ruN /tmp/22092-5719/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSNNResize.h /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSNNResize.h
--- /tmp/22092-5719/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSNNResize.h	2019-07-29 14:47:38.000000000 -0400
+++ /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSNNResize.h	2019-07-25 17:47:36.000000000 -0400
@@ -26,7 +26,7 @@
  *              The number of output feature channels remains the same as the number of input feature
  *              channels.
  */
-MPS_CLASS_AVAILABLE_STARTING(macos(10.14), ios(12.0), uikitformac(13.0), tvos(12.0))
+MPS_CLASS_AVAILABLE_STARTING(macos(10.14), ios(12.0), macCatalyst(13.0), tvos(12.0))
 @interface MPSNNResizeBilinear : MPSCNNKernel
 
 /*! @property   resizeWidth
@@ -89,7 +89,7 @@
  *              The number of output feature channels remains the same as the number of input feature
  *              channels.
  */
-MPS_CLASS_AVAILABLE_STARTING(macos(10.14), ios(12.0), uikitformac(13.0), tvos(12.0))
+MPS_CLASS_AVAILABLE_STARTING(macos(10.14), ios(12.0), macCatalyst(13.0), tvos(12.0))
 @interface MPSNNCropAndResizeBilinear : MPSCNNKernel
 
 /*! @property   resizeWidth
diff -ruN /tmp/22092-5719/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSNNSlice.h /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSNNSlice.h
--- /tmp/22092-5719/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSNNSlice.h	2019-07-29 14:47:38.000000000 -0400
+++ /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSNNSlice.h	2019-07-25 17:56:56.000000000 -0400
@@ -34,7 +34,7 @@
  *                   https://www.tensorflow.org/api_docs/python/tf/slice
  */
 
-MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3))
+MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), macCatalyst(13.0), tvos(11.3))
 @interface MPSNNSlice : MPSCNNKernel
 
 /*!
diff -ruN /tmp/22092-5719/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSNeuralNetworkTypes.h /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSNeuralNetworkTypes.h
--- /tmp/22092-5719/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSNeuralNetworkTypes.h	2019-07-29 14:47:38.000000000 -0400
+++ /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSNeuralNetworkTypes.h	2019-07-25 17:56:56.000000000 -0400
@@ -33,7 +33,7 @@
 #endif
 {
     /*! Use default options */
-    MPSCNNConvolutionFlagsNone      MPS_ENUM_AVAILABLE_STARTING_BUT_DEPRECATED( "Use the Convolution -init method with a MPSCNNConvolutionDataSource instead.", ios(10.0, 11.0), tvos(10.0, 11.0))  MPS_UNAVAILABLE(uikitformac) MPS_SWIFT_NAME(none)  = 0,
+    MPSCNNConvolutionFlagsNone      MPS_ENUM_AVAILABLE_STARTING_BUT_DEPRECATED( "Use the Convolution -init method with a MPSCNNConvolutionDataSource instead.", ios(10.0, 11.0), tvos(10.0, 11.0))  MPS_UNAVAILABLE(macCatalyst) MPS_SWIFT_NAME(none)  = 0,
 }
 #if defined(DOXYGEN)
     MPSCNNConvolutionFlags
@@ -53,9 +53,9 @@
 #endif
 {
     /*! Use default in binary convolution options */
-    MPSCNNBinaryConvolutionFlagsNone            MPS_ENUM_AVAILABLE_STARTING( macos(10.13), ios(11.0), uikitformac(13.0), tvos(11.0))  MPS_SWIFT_NAME(none)  = 0,
+    MPSCNNBinaryConvolutionFlagsNone            MPS_ENUM_AVAILABLE_STARTING( macos(10.13), ios(11.0), macCatalyst(13.0), tvos(11.0))  MPS_SWIFT_NAME(none)  = 0,
     /*! Scale the binary convolution operation using the beta-image option as detailed in MPSCNNBinaryConvolution */
-    MPSCNNBinaryConvolutionFlagsUseBetaScaling  MPS_ENUM_AVAILABLE_STARTING( macos(10.13), ios(11.0), uikitformac(13.0), tvos(11.0))   = 1 << 0,
+    MPSCNNBinaryConvolutionFlagsUseBetaScaling  MPS_ENUM_AVAILABLE_STARTING( macos(10.13), ios(11.0), macCatalyst(13.0), tvos(11.0))   = 1 << 0,
 }
 #if defined(DOXYGEN)
     MPSCNNBinaryConvolutionFlags
@@ -73,11 +73,11 @@
 #endif
 {
     /*! Otherwise a normal convolution operation, except that the weights are binary values */
-    MPSCNNBinaryConvolutionTypeBinaryWeights    MPS_ENUM_AVAILABLE_STARTING( macos(10.13), ios(11.0), uikitformac(13.0), tvos(11.0))  MPS_SWIFT_NAME(binaryWeights)  = 0,
+    MPSCNNBinaryConvolutionTypeBinaryWeights    MPS_ENUM_AVAILABLE_STARTING( macos(10.13), ios(11.0), macCatalyst(13.0), tvos(11.0))  MPS_SWIFT_NAME(binaryWeights)  = 0,
     /*! Use input image binarization and the XNOR-operation to perform the actual convolution - See MPSCNNBinaryConvolution for details  */
-    MPSCNNBinaryConvolutionTypeXNOR  MPS_ENUM_AVAILABLE_STARTING( macos(10.13), ios(11.0), uikitformac(13.0), tvos(11.0)),
+    MPSCNNBinaryConvolutionTypeXNOR  MPS_ENUM_AVAILABLE_STARTING( macos(10.13), ios(11.0), macCatalyst(13.0), tvos(11.0)),
     /*! Use input image binarization and the AND-operation to perform the actual convolution - See MPSCNNBinaryConvolution for details */
-    MPSCNNBinaryConvolutionTypeAND  MPS_ENUM_AVAILABLE_STARTING( macos(10.13), ios(11.0), uikitformac(13.0), tvos(11.0)),
+    MPSCNNBinaryConvolutionTypeAND  MPS_ENUM_AVAILABLE_STARTING( macos(10.13), ios(11.0), macCatalyst(13.0), tvos(11.0)),
 }
 #if defined(DOXYGEN)
     MPSCNNBinaryConvolutionType
@@ -111,10 +111,10 @@
 #endif
 {
     /*! Set accumulator type to half precision float. */
-    MPSNNConvolutionAccumulatorPrecisionOptionHalf        MPS_ENUM_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3)) MPS_SWIFT_NAME(half) = 0U,
+    MPSNNConvolutionAccumulatorPrecisionOptionHalf        MPS_ENUM_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), macCatalyst(13.0), tvos(11.3)) MPS_SWIFT_NAME(half) = 0U,
         
     /*! Set accumulator type to single precision float. */
-    MPSNNConvolutionAccumulatorPrecisionOptionFloat        MPS_ENUM_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3)) MPS_SWIFT_NAME(float)  = 1U << 0,
+    MPSNNConvolutionAccumulatorPrecisionOptionFloat        MPS_ENUM_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), macCatalyst(13.0), tvos(11.3)) MPS_SWIFT_NAME(float)  = 1U << 0,
         
 };
 
@@ -131,13 +131,13 @@
 #endif
 {
     /*! Do not train this node, for example in transfer learning */
-    MPSNNTrainingStyleUpdateDeviceNone  MPS_ENUM_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3))  MPS_SWIFT_NAME(UpdateDeviceNone) = 0,
+    MPSNNTrainingStyleUpdateDeviceNone  MPS_ENUM_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), macCatalyst(13.0), tvos(11.3))  MPS_SWIFT_NAME(UpdateDeviceNone) = 0,
 
     /*! The weight update pass will be called in a command buffer completion callback, with a nil command buffer */
-    MPSNNTrainingStyleUpdateDeviceCPU   MPS_ENUM_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3)) = 1,
+    MPSNNTrainingStyleUpdateDeviceCPU   MPS_ENUM_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), macCatalyst(13.0), tvos(11.3)) = 1,
 
     /*! The weight update pass will be called immediately after the gradient pass is encoded, with a nonnull command buffer */
-    MPSNNTrainingStyleUpdateDeviceGPU   MPS_ENUM_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3)) = 2,
+    MPSNNTrainingStyleUpdateDeviceGPU   MPS_ENUM_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), macCatalyst(13.0), tvos(11.3)) = 2,
 }
 #if defined(DOXYGEN)
 MPSNNTrainingStyle
@@ -151,19 +151,19 @@
 #endif
     {
         /*! Default Settings */
-        MPSCNNBatchNormalizationFlagsDefault  MPS_ENUM_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3))  MPS_SWIFT_NAME(Default) = 0,
+        MPSCNNBatchNormalizationFlagsDefault  MPS_ENUM_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), macCatalyst(13.0), tvos(11.3))  MPS_SWIFT_NAME(Default) = 0,
         
         /*! Statistics are calculated if another node consumes the gradient node (training). The data source is used otherwise. */
-        MPSCNNBatchNormalizationFlagsCalculateStatisticsAutomatic   MPS_ENUM_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3)) MPS_SWIFT_NAME(CalculateStatisticsAutomatic) = MPSCNNBatchNormalizationFlagsDefault,
+        MPSCNNBatchNormalizationFlagsCalculateStatisticsAutomatic   MPS_ENUM_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), macCatalyst(13.0), tvos(11.3)) MPS_SWIFT_NAME(CalculateStatisticsAutomatic) = MPSCNNBatchNormalizationFlagsDefault,
 
         /*! Statistics are calculated always */
-        MPSCNNBatchNormalizationFlagsCalculateStatisticsAlways      MPS_ENUM_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3)) = 1,
+        MPSCNNBatchNormalizationFlagsCalculateStatisticsAlways      MPS_ENUM_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), macCatalyst(13.0), tvos(11.3)) = 1,
 
         /*! Statistics are never calculated. Predefined values from the data source are used instead */
-        MPSCNNBatchNormalizationFlagsCalculateStatisticsNever       MPS_ENUM_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3)) = 2,
+        MPSCNNBatchNormalizationFlagsCalculateStatisticsNever       MPS_ENUM_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), macCatalyst(13.0), tvos(11.3)) = 2,
 
         /*! Bits used for  MPSCNNBatchNormalizationFlagsCalculateStatistics*/
-        MPSCNNBatchNormalizationFlagsCalculateStatisticsMask        MPS_ENUM_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3)) = 3,
+        MPSCNNBatchNormalizationFlagsCalculateStatisticsMask        MPS_ENUM_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), macCatalyst(13.0), tvos(11.3)) = 3,
     }
 #if defined(DOXYGEN)
     MPSCNNBatchNormalizationFlags
@@ -320,34 +320,34 @@
 #endif
     {
         // The first two bits describe how to position the region read within the source image
-        MPSNNPaddingMethodAlignCentered                  MPS_ENUM_AVAILABLE_STARTING( macos(10.13), ios(11.0), uikitformac(13.0), tvos(11.0)) MPS_SWIFT_NAME(centered)  = 0,    ///< Extra padding pixels are distributed as evenly as possible to all sides
-        MPSNNPaddingMethodAlignTopLeft                   MPS_ENUM_AVAILABLE_STARTING( macos(10.13), ios(11.0), uikitformac(13.0), tvos(11.0))  = 1,    ///< Extra padding pixels appear on top and left sides
-        MPSNNPaddingMethodAlignBottomRight               MPS_ENUM_AVAILABLE_STARTING( macos(10.13), ios(11.0), uikitformac(13.0), tvos(11.0))  = 2,    ///< Extra padding pixels appear on the bottom and right sides
-        MPSNNPaddingMethodAlign_reserved                 MPS_ENUM_AVAILABLE_STARTING( macos(10.13), ios(11.0), uikitformac(13.0), tvos(11.0))  = 3,    ///< Extra padding pixels are not defined.
+        MPSNNPaddingMethodAlignCentered                  MPS_ENUM_AVAILABLE_STARTING( macos(10.13), ios(11.0), macCatalyst(13.0), tvos(11.0)) MPS_SWIFT_NAME(centered)  = 0,    ///< Extra padding pixels are distributed as evenly as possible to all sides
+        MPSNNPaddingMethodAlignTopLeft                   MPS_ENUM_AVAILABLE_STARTING( macos(10.13), ios(11.0), macCatalyst(13.0), tvos(11.0))  = 1,    ///< Extra padding pixels appear on top and left sides
+        MPSNNPaddingMethodAlignBottomRight               MPS_ENUM_AVAILABLE_STARTING( macos(10.13), ios(11.0), macCatalyst(13.0), tvos(11.0))  = 2,    ///< Extra padding pixels appear on the bottom and right sides
+        MPSNNPaddingMethodAlign_reserved                 MPS_ENUM_AVAILABLE_STARTING( macos(10.13), ios(11.0), macCatalyst(13.0), tvos(11.0))  = 3,    ///< Extra padding pixels are not defined.
         MPSNNPaddingMethodAlignMask = MPSNNPaddingMethodAlign_reserved,
 
         
         // The next two bits describe which sides the extra padding goes in the case where the total amount of padding
         // in a dimension is not an even number and the alignment is centered. This typically happens when the filter window size is even.
-        MPSNNPaddingMethodAddRemainderToTopLeft          MPS_ENUM_AVAILABLE_STARTING( macos(10.13), ios(11.0), uikitformac(13.0), tvos(11.0)) MPS_SWIFT_NAME(topLeft) = 0UL << 2,     ///< Extra padding pixels are accumulated to top and left sides
-        MPSNNPaddingMethodAddRemainderToTopRight         MPS_ENUM_AVAILABLE_STARTING( macos(10.13), ios(11.0), uikitformac(13.0), tvos(11.0))  = 1UL << 2,
-        MPSNNPaddingMethodAddRemainderToBottomLeft       MPS_ENUM_AVAILABLE_STARTING( macos(10.13), ios(11.0), uikitformac(13.0), tvos(11.0))  = 2UL << 2,
-        MPSNNPaddingMethodAddRemainderToBottomRight      MPS_ENUM_AVAILABLE_STARTING( macos(10.13), ios(11.0), uikitformac(13.0), tvos(11.0))  = 3UL << 2,     ///< Extra padding pixels are accumulated to bottom and right sides
+        MPSNNPaddingMethodAddRemainderToTopLeft          MPS_ENUM_AVAILABLE_STARTING( macos(10.13), ios(11.0), macCatalyst(13.0), tvos(11.0)) MPS_SWIFT_NAME(topLeft) = 0UL << 2,     ///< Extra padding pixels are accumulated to top and left sides
+        MPSNNPaddingMethodAddRemainderToTopRight         MPS_ENUM_AVAILABLE_STARTING( macos(10.13), ios(11.0), macCatalyst(13.0), tvos(11.0))  = 1UL << 2,
+        MPSNNPaddingMethodAddRemainderToBottomLeft       MPS_ENUM_AVAILABLE_STARTING( macos(10.13), ios(11.0), macCatalyst(13.0), tvos(11.0))  = 2UL << 2,
+        MPSNNPaddingMethodAddRemainderToBottomRight      MPS_ENUM_AVAILABLE_STARTING( macos(10.13), ios(11.0), macCatalyst(13.0), tvos(11.0))  = 3UL << 2,     ///< Extra padding pixels are accumulated to bottom and right sides
         MPSNNPaddingMethodAddRemainderToMask = MPSNNPaddingMethodAddRemainderToBottomRight,
         
         // The next thirteen bits describe the size of the padding area
-        MPSNNPaddingMethodSizeValidOnly                 MPS_ENUM_AVAILABLE_STARTING( macos(10.13), ios(11.0), uikitformac(13.0), tvos(11.0)) MPS_SWIFT_NAME(validOnly) = 0,               ///< The result is the largest image for which *all* source pixels are valid for result pixels
-        MPSNNPaddingMethodSizeSame                      MPS_ENUM_AVAILABLE_STARTING( macos(10.13), ios(11.0), uikitformac(13.0), tvos(11.0))  = 1UL << 4,        ///< The result is the same size as the input image (before strides)
-        MPSNNPaddingMethodSizeFull                      MPS_ENUM_AVAILABLE_STARTING( macos(10.13), ios(11.0), uikitformac(13.0), tvos(11.0))  = 2UL << 4,        ///< The result is the largest image for which *any* source pixel is valid for result pixels
-        MPSNNPaddingMethodSize_reserved                 MPS_ENUM_AVAILABLE_STARTING( macos(10.13), ios(11.0), uikitformac(13.0), tvos(11.0))  = 3UL << 4,
-        MPSNNPaddingMethodCustomWhitelistForNodeFusion  MPS_ENUM_AVAILABLE_STARTING( macos(10.14), ios(12.0), uikitformac(13.0), tvos(12.0))  = (1UL << 13),   ///< By itself, MPSNNPaddingMethodCustom will inhibit automatic fusion between nodes producing and consuming the image described by the padding policy. MPSNNPaddingMethodCustomWhitelistForNodeFusion signals that the custom method is benign and fusion may go ahead.
-        MPSNNPaddingMethodCustom                        MPS_ENUM_AVAILABLE_STARTING( macos(10.13), ios(11.0), uikitformac(13.0), tvos(11.0))  = (1UL << 14),   ///< Use destinationImageDescriptorForSourceImages:sourceStates:forKernel:suggestedDescriptor: to calculate padding and offset.
-        MPSNNPaddingMethodSizeMask                      MPS_ENUM_AVAILABLE_STARTING( macos(10.13), ios(11.0), uikitformac(13.0), tvos(11.0))  = 0x7f0,
+        MPSNNPaddingMethodSizeValidOnly                 MPS_ENUM_AVAILABLE_STARTING( macos(10.13), ios(11.0), macCatalyst(13.0), tvos(11.0)) MPS_SWIFT_NAME(validOnly) = 0,               ///< The result is the largest image for which *all* source pixels are valid for result pixels
+        MPSNNPaddingMethodSizeSame                      MPS_ENUM_AVAILABLE_STARTING( macos(10.13), ios(11.0), macCatalyst(13.0), tvos(11.0))  = 1UL << 4,        ///< The result is the same size as the input image (before strides)
+        MPSNNPaddingMethodSizeFull                      MPS_ENUM_AVAILABLE_STARTING( macos(10.13), ios(11.0), macCatalyst(13.0), tvos(11.0))  = 2UL << 4,        ///< The result is the largest image for which *any* source pixel is valid for result pixels
+        MPSNNPaddingMethodSize_reserved                 MPS_ENUM_AVAILABLE_STARTING( macos(10.13), ios(11.0), macCatalyst(13.0), tvos(11.0))  = 3UL << 4,
+        MPSNNPaddingMethodCustomWhitelistForNodeFusion  MPS_ENUM_AVAILABLE_STARTING( macos(10.14), ios(12.0), macCatalyst(13.0), tvos(12.0))  = (1UL << 13),   ///< By itself, MPSNNPaddingMethodCustom will inhibit automatic fusion between nodes producing and consuming the image described by the padding policy. MPSNNPaddingMethodCustomWhitelistForNodeFusion signals that the custom method is benign and fusion may go ahead.
+        MPSNNPaddingMethodCustom                        MPS_ENUM_AVAILABLE_STARTING( macos(10.13), ios(11.0), macCatalyst(13.0), tvos(11.0))  = (1UL << 14),   ///< Use destinationImageDescriptorForSourceImages:sourceStates:forKernel:suggestedDescriptor: to calculate padding and offset.
+        MPSNNPaddingMethodSizeMask                      MPS_ENUM_AVAILABLE_STARTING( macos(10.13), ios(11.0), macCatalyst(13.0), tvos(11.0))  = 0x7f0,
 
         /*! The caffe framework constrains the average pooling area to the limits of the padding area in cases
          * where a pixel would read beyond the padding area. Set this bit for Caffe emulation with average pooling.
          */
-        MPSNNPaddingMethodExcludeEdges     MPS_ENUM_AVAILABLE_STARTING( macos(10.13), ios(11.0), uikitformac(13.0), tvos(11.0))  = (1UL << 15),
+        MPSNNPaddingMethodExcludeEdges     MPS_ENUM_AVAILABLE_STARTING( macos(10.13), ios(11.0), macCatalyst(13.0), tvos(11.0))  = (1UL << 15),
     }
 #if defined(DOXYGEN)
     MPSNNPaddingMethod
@@ -449,7 +449,7 @@
                                                             suggestedDescriptor: (MPSImageDescriptor * __nonnull) inDescriptor;
 
     /*! @abstract   Make a "inverted" padding policy suitable for a training gradient pass.  */
-    -(instancetype __nullable) inverse MPS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3));
+    -(instancetype __nullable) inverse MPS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), macCatalyst(13.0), tvos(11.3));
 
 @end
 
@@ -457,7 +457,7 @@
  *  @discussion You are, of course, welcome to write your own class that conforms to
  *              The MPSNNPadding protocol and use that instead.
  */
-MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(11.0), uikitformac(13.0), tvos(11.0))
+MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(11.0), macCatalyst(13.0), tvos(11.0))
 @interface MPSNNDefaultPadding : NSObject <MPSNNPadding>
 
 /*! @abstract   Fetch a well known object that implements a non-custom padding method
@@ -496,10 +496,10 @@
  *                       }
  *                  @endcode
  */
-+ (instancetype __nonnull) paddingForTensorflowAveragePooling MPS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3));  // same size centering mode
++ (instancetype __nonnull) paddingForTensorflowAveragePooling MPS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), macCatalyst(13.0), tvos(11.3));  // same size centering mode
 
 /*! @abstract Typical pooling padding policy for valid only mode */
-+ (instancetype __nonnull) paddingForTensorflowAveragePoolingValidOnly  MPS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), uikitformac(13.0), tvos(11.3));
++ (instancetype __nonnull) paddingForTensorflowAveragePoolingValidOnly  MPS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), macCatalyst(13.0), tvos(11.3));
 
 /*! @abstract  Human readable description of what the padding policy does */
 -(NSString * __nonnull) label;
diff -ruN /tmp/22092-5719/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSRNNLayer.h /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSRNNLayer.h
--- /tmp/22092-5719/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSRNNLayer.h	2019-07-29 14:47:38.000000000 -0400
+++ /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSRNNLayer.h	2019-07-25 17:47:36.000000000 -0400
@@ -29,9 +29,9 @@
 #endif
 {
     /*! The input sequence is processed from index zero to array length minus one */
-    MPSRNNSequenceDirectionForward    MPS_ENUM_AVAILABLE_STARTING( macos(10.13), ios(11.0), uikitformac(13.0), tvos(11.0)) MPS_SWIFT_NAME(forward)  = 0,
+    MPSRNNSequenceDirectionForward    MPS_ENUM_AVAILABLE_STARTING( macos(10.13), ios(11.0), macCatalyst(13.0), tvos(11.0)) MPS_SWIFT_NAME(forward)  = 0,
     /*! The input sequence is processed from index array length minus one to zero */
-    MPSRNNSequenceDirectionBackward  MPS_ENUM_AVAILABLE_STARTING( macos(10.13), ios(11.0), uikitformac(13.0), tvos(11.0)),
+    MPSRNNSequenceDirectionBackward  MPS_ENUM_AVAILABLE_STARTING( macos(10.13), ios(11.0), macCatalyst(13.0), tvos(11.0)),
 }
 #if defined(DOXYGEN)
 MPSRNNSequenceDirection
@@ -49,11 +49,11 @@
 #endif
 {
     /*! The two sequences are kept separate */
-    MPSRNNBidirectionalCombineModeNone    MPS_ENUM_AVAILABLE_STARTING( macos(10.13), ios(11.0), uikitformac(13.0), tvos(11.0)) MPS_SWIFT_NAME(none)  = 0,
+    MPSRNNBidirectionalCombineModeNone    MPS_ENUM_AVAILABLE_STARTING( macos(10.13), ios(11.0), macCatalyst(13.0), tvos(11.0)) MPS_SWIFT_NAME(none)  = 0,
     /*! The two sequences are summed together to form a single output */
-    MPSRNNBidirectionalCombineModeAdd  MPS_ENUM_AVAILABLE_STARTING( macos(10.13), ios(11.0), uikitformac(13.0), tvos(11.0)),
+    MPSRNNBidirectionalCombineModeAdd  MPS_ENUM_AVAILABLE_STARTING( macos(10.13), ios(11.0), macCatalyst(13.0), tvos(11.0)),
     /*! The two sequences are concatenated together along the feature channels to form a single output */
-    MPSRNNBidirectionalCombineModeConcatenate  MPS_ENUM_AVAILABLE_STARTING( macos(10.13), ios(11.0), uikitformac(13.0), tvos(11.0)),
+    MPSRNNBidirectionalCombineModeConcatenate  MPS_ENUM_AVAILABLE_STARTING( macos(10.13), ios(11.0), macCatalyst(13.0), tvos(11.0)),
 }
 #if defined(DOXYGEN)
 MPSRNNBidirectionalCombineMode
@@ -72,7 +72,7 @@
  *  @discussion The MPSRNNDescriptor specifies a Recursive neural network block/layer descriptor.
  *
  */
-MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(11.0), uikitformac(13.0), tvos(11.0))
+MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(11.0), macCatalyst(13.0), tvos(11.0))
 @interface MPSRNNDescriptor : NSObject
 
 
@@ -157,7 +157,7 @@
  *
  *
  */
-MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(11.0), uikitformac(13.0), tvos(11.0))
+MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(11.0), macCatalyst(13.0), tvos(11.0))
 @interface MPSRNNSingleGateDescriptor : MPSRNNDescriptor
 
 
@@ -182,7 +182,7 @@
  */
 +(nonnull instancetype) createRNNSingleGateDescriptorWithInputFeatureChannels: (NSUInteger) inputFeatureChannels
                                                         outputFeatureChannels: (NSUInteger) outputFeatureChannels
-MPS_AVAILABLE_STARTING(macos(10.13), ios(11.0), uikitformac(13.0), tvos(11.0) );
+MPS_AVAILABLE_STARTING(macos(10.13), ios(11.0), macCatalyst(13.0), tvos(11.0) );
 
 @end    /* MPSRNNSingleGateDescriptor */
 
@@ -242,7 +242,7 @@
  *
  *
  */
-MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(11.0), uikitformac(13.0), tvos(11.0))
+MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(11.0), macCatalyst(13.0), tvos(11.0))
 @interface MPSGRUDescriptor : MPSRNNDescriptor
 
 
@@ -317,7 +317,7 @@
  */
 +(nonnull instancetype) createGRUDescriptorWithInputFeatureChannels: (NSUInteger) inputFeatureChannels
                                               outputFeatureChannels: (NSUInteger) outputFeatureChannels
-MPS_AVAILABLE_STARTING(macos(10.13), ios(11.0), uikitformac(13.0), tvos(11.0) );
+MPS_AVAILABLE_STARTING(macos(10.13), ios(11.0), macCatalyst(13.0), tvos(11.0) );
 
 @end    /* MPSGRUDescriptor */
 
@@ -382,7 +382,7 @@
  *
  *
  */
-MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(11.0), uikitformac(13.0), tvos(11.0))
+MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(11.0), macCatalyst(13.0), tvos(11.0))
 @interface MPSLSTMDescriptor : MPSRNNDescriptor
 
 
@@ -517,7 +517,7 @@
  */
 +(nonnull instancetype) createLSTMDescriptorWithInputFeatureChannels: (NSUInteger) inputFeatureChannels
                                                outputFeatureChannels: (NSUInteger) outputFeatureChannels
-MPS_AVAILABLE_STARTING(macos(10.13), ios(11.0), uikitformac(13.0), tvos(11.0) );
+MPS_AVAILABLE_STARTING(macos(10.13), ios(11.0), macCatalyst(13.0), tvos(11.0) );
 
 @end    /* MPSNNLSTMDescriptor */
 
@@ -531,7 +531,7 @@
  *  @discussion This class holds all the data that is passed from one sequence iteration of the image-based RNN layer (stack) to the next.
  */
 
-MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(11.0), uikitformac(13.0), tvos(11.0))
+MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(11.0), macCatalyst(13.0), tvos(11.0))
 @interface  MPSRNNRecurrentImageState : MPSState
 
 /*!
@@ -575,7 +575,7 @@
  *              and ultimately combining the two result sequences as desired with auxiliary functions.
  *
  */
-MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(11.0), uikitformac(13.0), tvos(11.0))
+MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(11.0), macCatalyst(13.0), tvos(11.0))
 @interface  MPSRNNImageInferenceLayer : MPSCNNKernel
 
 
@@ -631,7 +631,7 @@
 -(nonnull instancetype) initWithDevice: (nonnull id <MTLDevice>) device
                          rnnDescriptor: (nonnull const MPSRNNDescriptor*) rnnDescriptor
 NS_DESIGNATED_INITIALIZER
-MPS_AVAILABLE_STARTING(macos(10.13), ios(11.0), uikitformac(13.0), tvos(11.0));
+MPS_AVAILABLE_STARTING(macos(10.13), ios(11.0), macCatalyst(13.0), tvos(11.0));
 
 /*!
  *  @abstract   Initializes a kernel that implements a stack of convolutional RNN layers
@@ -644,7 +644,7 @@
 -(nonnull instancetype) initWithDevice: (nonnull id <MTLDevice>) device
                         rnnDescriptors: (NSArray<const MPSRNNDescriptor*>  * __nonnull) rnnDescriptors
 NS_DESIGNATED_INITIALIZER
-MPS_AVAILABLE_STARTING(macos(10.13), ios(11.0), uikitformac(13.0), tvos(11.0));
+MPS_AVAILABLE_STARTING(macos(10.13), ios(11.0), macCatalyst(13.0), tvos(11.0));
 
 
 /*
@@ -747,7 +747,7 @@
  */
 -(nullable instancetype) initWithCoder:(NSCoder * __nonnull)aDecoder
                                 device:(nonnull id <MTLDevice>) device NS_DESIGNATED_INITIALIZER
-MPS_AVAILABLE_STARTING(macos(10.13), ios(11.0), uikitformac(13.0), tvos(11.0));
+MPS_AVAILABLE_STARTING(macos(10.13), ios(11.0), macCatalyst(13.0), tvos(11.0));
 
 
 /*!
@@ -775,7 +775,7 @@
  *  @dependency This depends on Metal.framework
  *  @discussion This class holds all the data that is passed from one sequence iteration of the matrix-based RNN layer to the next.
  */
-MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(11.0), uikitformac(13.0), tvos(11.0))
+MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(11.0), macCatalyst(13.0), tvos(11.0))
 @interface  MPSRNNRecurrentMatrixState : MPSState
 /*!
  *  @abstract   Access the stored recurrent matrix data.
@@ -839,7 +839,7 @@
  *              the input vectors as rows, y is the matrix containing the output vectors as rows and W is the weight matrix.
  *
  */
-MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(11.0), uikitformac(13.0), tvos(11.0))
+MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(11.0), macCatalyst(13.0), tvos(11.0))
 @interface  MPSRNNMatrixInferenceLayer : MPSKernel
 
 
@@ -893,7 +893,7 @@
 -(nonnull instancetype) initWithDevice: (nonnull id <MTLDevice>) device
                          rnnDescriptor: (nonnull const MPSRNNDescriptor*) rnnDescriptor
 NS_DESIGNATED_INITIALIZER
-MPS_AVAILABLE_STARTING(macos(10.13), ios(11.0), uikitformac(13.0), tvos(11.0));
+MPS_AVAILABLE_STARTING(macos(10.13), ios(11.0), macCatalyst(13.0), tvos(11.0));
 
 /*!
  *  @abstract   Initializes a kernel that implements a stack of linear (fully connected) RNN layers
@@ -906,7 +906,7 @@
 -(nonnull instancetype) initWithDevice: (nonnull id <MTLDevice>) device
                         rnnDescriptors: (NSArray<const MPSRNNDescriptor*>  * __nonnull) rnnDescriptors
 NS_DESIGNATED_INITIALIZER
-MPS_AVAILABLE_STARTING(macos(10.13), ios(11.0), uikitformac(13.0), tvos(11.0));
+MPS_AVAILABLE_STARTING(macos(10.13), ios(11.0), macCatalyst(13.0), tvos(11.0));
 
 
 /*
@@ -974,7 +974,7 @@
                      recurrentInputState:(MPSRNNRecurrentMatrixState * __nullable)recurrentInputState
                    recurrentOutputStates:(NSMutableArray<MPSRNNRecurrentMatrixState*>  * __nullable)recurrentOutputStates
 MPS_SWIFT_NAME( encodeSequence(commandBuffer:sourceMatrices:sourceOffsets:destinationMatrices:destinationOffsets:recurrentInputState:recurrentOutputStates:))
-MPS_AVAILABLE_STARTING(macos(10.14), ios(12.0), uikitformac(13.0), tvos(12.0));
+MPS_AVAILABLE_STARTING(macos(10.14), ios(12.0), macCatalyst(13.0), tvos(12.0));
 
 
 -( void )  encodeSequenceToCommandBuffer:(nonnull id<MTLCommandBuffer>)commandBuffer
@@ -1026,7 +1026,7 @@
  */
 -(nullable instancetype) initWithCoder:(NSCoder * __nonnull)aDecoder
                                 device:(nonnull id <MTLDevice>) device NS_DESIGNATED_INITIALIZER
-MPS_AVAILABLE_STARTING(macos(10.13), ios(11.0), uikitformac(13.0), tvos(11.0));
+MPS_AVAILABLE_STARTING(macos(10.13), ios(11.0), macCatalyst(13.0), tvos(11.0));
 
 
 /*!
@@ -1053,7 +1053,7 @@
  *  @discussion This class holds the data that is passed from the forward pass needed in the backward pass.
  *
  */
-MPS_CLASS_AVAILABLE_STARTING( macos(10.14), ios(12.0), uikitformac(13.0), tvos(12.0))
+MPS_CLASS_AVAILABLE_STARTING( macos(10.14), ios(12.0), macCatalyst(13.0), tvos(12.0))
 @interface  MPSRNNMatrixTrainingState : MPSState
 @end
 
@@ -1071,44 +1071,44 @@
 typedef NS_ENUM(NSUInteger, MPSRNNMatrixId)
 #endif
 {
-    MPSRNNMatrixIdSingleGateInputWeights            MPS_ENUM_AVAILABLE_STARTING( macos(10.14), ios(12.0), uikitformac(13.0), tvos(12.0)) MPS_SWIFT_NAME(SingleGateInputWeights)  = 0,
-    MPSRNNMatrixIdSingleGateRecurrentWeights        MPS_ENUM_AVAILABLE_STARTING( macos(10.14), ios(12.0), uikitformac(13.0), tvos(12.0)),
-    MPSRNNMatrixIdSingleGateBiasTerms               MPS_ENUM_AVAILABLE_STARTING( macos(10.14), ios(12.0), uikitformac(13.0), tvos(12.0)),
-
-
-    MPSRNNMatrixIdLSTMInputGateInputWeights         MPS_ENUM_AVAILABLE_STARTING( macos(10.14), ios(12.0), uikitformac(13.0), tvos(12.0)),
-    MPSRNNMatrixIdLSTMInputGateRecurrentWeights     MPS_ENUM_AVAILABLE_STARTING( macos(10.14), ios(12.0), uikitformac(13.0), tvos(12.0)),
-    MPSRNNMatrixIdLSTMInputGateMemoryWeights        MPS_ENUM_AVAILABLE_STARTING( macos(10.14), ios(12.0), uikitformac(13.0), tvos(12.0)),
-    MPSRNNMatrixIdLSTMInputGateBiasTerms            MPS_ENUM_AVAILABLE_STARTING( macos(10.14), ios(12.0), uikitformac(13.0), tvos(12.0)),
-
-    MPSRNNMatrixIdLSTMForgetGateInputWeights         MPS_ENUM_AVAILABLE_STARTING( macos(10.14), ios(12.0), uikitformac(13.0), tvos(12.0)),
-    MPSRNNMatrixIdLSTMForgetGateRecurrentWeights     MPS_ENUM_AVAILABLE_STARTING( macos(10.14), ios(12.0), uikitformac(13.0), tvos(12.0)),
-    MPSRNNMatrixIdLSTMForgetGateMemoryWeights        MPS_ENUM_AVAILABLE_STARTING( macos(10.14), ios(12.0), uikitformac(13.0), tvos(12.0)),
-    MPSRNNMatrixIdLSTMForgetGateBiasTerms            MPS_ENUM_AVAILABLE_STARTING( macos(10.14), ios(12.0), uikitformac(13.0), tvos(12.0)),
-
-    MPSRNNMatrixIdLSTMMemoryGateInputWeights         MPS_ENUM_AVAILABLE_STARTING( macos(10.14), ios(12.0), uikitformac(13.0), tvos(12.0)),
-    MPSRNNMatrixIdLSTMMemoryGateRecurrentWeights     MPS_ENUM_AVAILABLE_STARTING( macos(10.14), ios(12.0), uikitformac(13.0), tvos(12.0)),
-    MPSRNNMatrixIdLSTMMemoryGateMemoryWeights        MPS_ENUM_AVAILABLE_STARTING( macos(10.14), ios(12.0), uikitformac(13.0), tvos(12.0)),
-    MPSRNNMatrixIdLSTMMemoryGateBiasTerms            MPS_ENUM_AVAILABLE_STARTING( macos(10.14), ios(12.0), uikitformac(13.0), tvos(12.0)),
-
-    MPSRNNMatrixIdLSTMOutputGateInputWeights         MPS_ENUM_AVAILABLE_STARTING( macos(10.14), ios(12.0), uikitformac(13.0), tvos(12.0)),
-    MPSRNNMatrixIdLSTMOutputGateRecurrentWeights     MPS_ENUM_AVAILABLE_STARTING( macos(10.14), ios(12.0), uikitformac(13.0), tvos(12.0)),
-    MPSRNNMatrixIdLSTMOutputGateMemoryWeights        MPS_ENUM_AVAILABLE_STARTING( macos(10.14), ios(12.0), uikitformac(13.0), tvos(12.0)),
-    MPSRNNMatrixIdLSTMOutputGateBiasTerms            MPS_ENUM_AVAILABLE_STARTING( macos(10.14), ios(12.0), uikitformac(13.0), tvos(12.0)),
-
-
-    MPSRNNMatrixIdGRUInputGateInputWeights            MPS_ENUM_AVAILABLE_STARTING( macos(10.14), ios(12.0), uikitformac(13.0), tvos(12.0)),
-    MPSRNNMatrixIdGRUInputGateRecurrentWeights        MPS_ENUM_AVAILABLE_STARTING( macos(10.14), ios(12.0), uikitformac(13.0), tvos(12.0)),
-    MPSRNNMatrixIdGRUInputGateBiasTerms               MPS_ENUM_AVAILABLE_STARTING( macos(10.14), ios(12.0), uikitformac(13.0), tvos(12.0)),
-
-    MPSRNNMatrixIdGRURecurrentGateInputWeights        MPS_ENUM_AVAILABLE_STARTING( macos(10.14), ios(12.0), uikitformac(13.0), tvos(12.0)),
-    MPSRNNMatrixIdGRURecurrentGateRecurrentWeights    MPS_ENUM_AVAILABLE_STARTING( macos(10.14), ios(12.0), uikitformac(13.0), tvos(12.0)),
-    MPSRNNMatrixIdGRURecurrentGateBiasTerms           MPS_ENUM_AVAILABLE_STARTING( macos(10.14), ios(12.0), uikitformac(13.0), tvos(12.0)),
-
-    MPSRNNMatrixIdGRUOutputGateInputWeights            MPS_ENUM_AVAILABLE_STARTING( macos(10.14), ios(12.0), uikitformac(13.0), tvos(12.0)),
-    MPSRNNMatrixIdGRUOutputGateRecurrentWeights        MPS_ENUM_AVAILABLE_STARTING( macos(10.14), ios(12.0), uikitformac(13.0), tvos(12.0)),
-    MPSRNNMatrixIdGRUOutputGateInputGateWeights        MPS_ENUM_AVAILABLE_STARTING( macos(10.14), ios(12.0), uikitformac(13.0), tvos(12.0)),
-    MPSRNNMatrixIdGRUOutputGateBiasTerms               MPS_ENUM_AVAILABLE_STARTING( macos(10.14), ios(12.0), uikitformac(13.0), tvos(12.0)),
+    MPSRNNMatrixIdSingleGateInputWeights            MPS_ENUM_AVAILABLE_STARTING( macos(10.14), ios(12.0), macCatalyst(13.0), tvos(12.0)) MPS_SWIFT_NAME(SingleGateInputWeights)  = 0,
+    MPSRNNMatrixIdSingleGateRecurrentWeights        MPS_ENUM_AVAILABLE_STARTING( macos(10.14), ios(12.0), macCatalyst(13.0), tvos(12.0)),
+    MPSRNNMatrixIdSingleGateBiasTerms               MPS_ENUM_AVAILABLE_STARTING( macos(10.14), ios(12.0), macCatalyst(13.0), tvos(12.0)),
+
+
+    MPSRNNMatrixIdLSTMInputGateInputWeights         MPS_ENUM_AVAILABLE_STARTING( macos(10.14), ios(12.0), macCatalyst(13.0), tvos(12.0)),
+    MPSRNNMatrixIdLSTMInputGateRecurrentWeights     MPS_ENUM_AVAILABLE_STARTING( macos(10.14), ios(12.0), macCatalyst(13.0), tvos(12.0)),
+    MPSRNNMatrixIdLSTMInputGateMemoryWeights        MPS_ENUM_AVAILABLE_STARTING( macos(10.14), ios(12.0), macCatalyst(13.0), tvos(12.0)),
+    MPSRNNMatrixIdLSTMInputGateBiasTerms            MPS_ENUM_AVAILABLE_STARTING( macos(10.14), ios(12.0), macCatalyst(13.0), tvos(12.0)),
+
+    MPSRNNMatrixIdLSTMForgetGateInputWeights         MPS_ENUM_AVAILABLE_STARTING( macos(10.14), ios(12.0), macCatalyst(13.0), tvos(12.0)),
+    MPSRNNMatrixIdLSTMForgetGateRecurrentWeights     MPS_ENUM_AVAILABLE_STARTING( macos(10.14), ios(12.0), macCatalyst(13.0), tvos(12.0)),
+    MPSRNNMatrixIdLSTMForgetGateMemoryWeights        MPS_ENUM_AVAILABLE_STARTING( macos(10.14), ios(12.0), macCatalyst(13.0), tvos(12.0)),
+    MPSRNNMatrixIdLSTMForgetGateBiasTerms            MPS_ENUM_AVAILABLE_STARTING( macos(10.14), ios(12.0), macCatalyst(13.0), tvos(12.0)),
+
+    MPSRNNMatrixIdLSTMMemoryGateInputWeights         MPS_ENUM_AVAILABLE_STARTING( macos(10.14), ios(12.0), macCatalyst(13.0), tvos(12.0)),
+    MPSRNNMatrixIdLSTMMemoryGateRecurrentWeights     MPS_ENUM_AVAILABLE_STARTING( macos(10.14), ios(12.0), macCatalyst(13.0), tvos(12.0)),
+    MPSRNNMatrixIdLSTMMemoryGateMemoryWeights        MPS_ENUM_AVAILABLE_STARTING( macos(10.14), ios(12.0), macCatalyst(13.0), tvos(12.0)),
+    MPSRNNMatrixIdLSTMMemoryGateBiasTerms            MPS_ENUM_AVAILABLE_STARTING( macos(10.14), ios(12.0), macCatalyst(13.0), tvos(12.0)),
+
+    MPSRNNMatrixIdLSTMOutputGateInputWeights         MPS_ENUM_AVAILABLE_STARTING( macos(10.14), ios(12.0), macCatalyst(13.0), tvos(12.0)),
+    MPSRNNMatrixIdLSTMOutputGateRecurrentWeights     MPS_ENUM_AVAILABLE_STARTING( macos(10.14), ios(12.0), macCatalyst(13.0), tvos(12.0)),
+    MPSRNNMatrixIdLSTMOutputGateMemoryWeights        MPS_ENUM_AVAILABLE_STARTING( macos(10.14), ios(12.0), macCatalyst(13.0), tvos(12.0)),
+    MPSRNNMatrixIdLSTMOutputGateBiasTerms            MPS_ENUM_AVAILABLE_STARTING( macos(10.14), ios(12.0), macCatalyst(13.0), tvos(12.0)),
+
+
+    MPSRNNMatrixIdGRUInputGateInputWeights            MPS_ENUM_AVAILABLE_STARTING( macos(10.14), ios(12.0), macCatalyst(13.0), tvos(12.0)),
+    MPSRNNMatrixIdGRUInputGateRecurrentWeights        MPS_ENUM_AVAILABLE_STARTING( macos(10.14), ios(12.0), macCatalyst(13.0), tvos(12.0)),
+    MPSRNNMatrixIdGRUInputGateBiasTerms               MPS_ENUM_AVAILABLE_STARTING( macos(10.14), ios(12.0), macCatalyst(13.0), tvos(12.0)),
+
+    MPSRNNMatrixIdGRURecurrentGateInputWeights        MPS_ENUM_AVAILABLE_STARTING( macos(10.14), ios(12.0), macCatalyst(13.0), tvos(12.0)),
+    MPSRNNMatrixIdGRURecurrentGateRecurrentWeights    MPS_ENUM_AVAILABLE_STARTING( macos(10.14), ios(12.0), macCatalyst(13.0), tvos(12.0)),
+    MPSRNNMatrixIdGRURecurrentGateBiasTerms           MPS_ENUM_AVAILABLE_STARTING( macos(10.14), ios(12.0), macCatalyst(13.0), tvos(12.0)),
+
+    MPSRNNMatrixIdGRUOutputGateInputWeights            MPS_ENUM_AVAILABLE_STARTING( macos(10.14), ios(12.0), macCatalyst(13.0), tvos(12.0)),
+    MPSRNNMatrixIdGRUOutputGateRecurrentWeights        MPS_ENUM_AVAILABLE_STARTING( macos(10.14), ios(12.0), macCatalyst(13.0), tvos(12.0)),
+    MPSRNNMatrixIdGRUOutputGateInputGateWeights        MPS_ENUM_AVAILABLE_STARTING( macos(10.14), ios(12.0), macCatalyst(13.0), tvos(12.0)),
+    MPSRNNMatrixIdGRUOutputGateBiasTerms               MPS_ENUM_AVAILABLE_STARTING( macos(10.14), ios(12.0), macCatalyst(13.0), tvos(12.0)),
 
     MPSRNNMatrixId_count // Do not use - auxiliary enum value that gives number of ids.
 
@@ -1155,7 +1155,7 @@
  *              the input vectors as rows, y is the matrix containing the output vectors as rows and W is the weight matrix.
  *
  */
-MPS_CLASS_AVAILABLE_STARTING( macos(10.14), ios(12.0), uikitformac(13.0), tvos(12.0))
+MPS_CLASS_AVAILABLE_STARTING( macos(10.14), ios(12.0), macCatalyst(13.0), tvos(12.0))
 @interface  MPSRNNMatrixTrainingLayer : MPSKernel
 
 
@@ -1219,7 +1219,7 @@
                          rnnDescriptor: (nonnull const MPSRNNDescriptor*) rnnDescriptor
                       trainableWeights: (NSMutableArray<MPSMatrix*>  * __nonnull)trainableWeights
 NS_DESIGNATED_INITIALIZER
-MPS_AVAILABLE_STARTING(macos(10.14), ios(12.0), uikitformac(13.0), tvos(12.0));
+MPS_AVAILABLE_STARTING(macos(10.14), ios(12.0), macCatalyst(13.0), tvos(12.0));
 
 
 /*!
@@ -1233,7 +1233,7 @@
  */
 -(void) createWeightGradientMatrices: (NSMutableArray<MPSMatrix*>  * __nonnull) matricesOut
                             dataType: (MPSDataType) dataType
-MPS_AVAILABLE_STARTING(macos(10.14), ios(12.0), uikitformac(13.0), tvos(12.0));
+MPS_AVAILABLE_STARTING(macos(10.14), ios(12.0), macCatalyst(13.0), tvos(12.0));
 
 /*!
  *  @abstract   As @ref createWeightGradientMatrices, but the matrices will be temporary with readCount = 1, which means that they
@@ -1246,7 +1246,7 @@
 -(void) createTemporaryWeightGradientMatrices: (NSMutableArray<MPSMatrix*>  * __nonnull) matricesOut
                                      dataType: (MPSDataType) dataType
                                 commandBuffer: (nonnull id<MTLCommandBuffer>) commandBuffer
-MPS_AVAILABLE_STARTING(macos(10.14), ios(12.0), uikitformac(13.0), tvos(12.0));
+MPS_AVAILABLE_STARTING(macos(10.14), ios(12.0), macCatalyst(13.0), tvos(12.0));
 
 
 /*!
@@ -1256,7 +1256,7 @@
  *  @param      matricesOut                 An array where the newly created matrices will be stored, will be initialized to zero.
  */
 -(void) createWeightMatrices: (NSMutableArray<MPSMatrix*>  * __nonnull) matricesOut
-MPS_AVAILABLE_STARTING(macos(10.14), ios(12.0), uikitformac(13.0), tvos(12.0));
+MPS_AVAILABLE_STARTING(macos(10.14), ios(12.0), macCatalyst(13.0), tvos(12.0));
 
 
 /*
@@ -1435,7 +1435,7 @@
  */
 -(nullable instancetype) initWithCoder:(NSCoder * __nonnull)aDecoder
                                 device:(nonnull id <MTLDevice>) device NS_DESIGNATED_INITIALIZER
-MPS_AVAILABLE_STARTING(macos(10.13), ios(11.0), uikitformac(13.0), tvos(11.0));
+MPS_AVAILABLE_STARTING(macos(10.13), ios(11.0), macCatalyst(13.0), tvos(11.0));
 
 
 /*!

```