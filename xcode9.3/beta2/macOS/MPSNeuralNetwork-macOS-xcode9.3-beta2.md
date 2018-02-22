#MPSNeuralNetwork.framework
https://github.com/xamarin/xamarin-macios/issues/3553

``` diff
diff -ruN /Applications/Xcode93-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSCNNBatchNormalization.h /Applications/Xcode93-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSCNNBatchNormalization.h
--- /Applications/Xcode93-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSCNNBatchNormalization.h	2018-01-04 19:55:19.000000000 -0500
+++ /Applications/Xcode93-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSCNNBatchNormalization.h	2018-01-29 05:15:48.000000000 -0500
@@ -16,18 +16,87 @@
 extern "C" {
 #endif // __cplusplus
     
-#pragma mark -
-#pragma mark MPSCNNBatchNormalizationDataSource
-
-    
 @class MPSNNFilterNode;
 @class MPSState;
     
+/*!
+ *  @class      MPSCNNBatchNormalizationState
+ *  @discussion MPSCNNBatchNormalizationState encapsulates the data necessary
+ *              to execute batch normalization.
+ *
+ *              MPSCNNBatchNormalizationState cannot initialize the size of its own
+ *              underlying resources.  Use [MPSCNNBatchNormalizationStatistics resultStateForSourceImages:]
+ *              or [MPSCNNBatchNormalizationStatistics temporaryResultStateForCommandBuffer:sourceImages:].
+ */
+MPS_CLASS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), tvos(11.3))
+@interface MPSCNNBatchNormalizationState : MPSState
+/*!
+ *  Unavailable.  Use MPSCNNBatchNormalizationStatistics methods to initialize the state object.
+ */
+-(nonnull instancetype) initWithResource: (__nullable id<MTLResource>) resource NS_UNAVAILABLE;
+
+/*!
+ *  Unavailable.  Use MPSCNNBatchNormalizationStatistics methods to create the temporary state object.
+ */
++(nonnull instancetype) temporaryStateWithCommandBuffer: (__nonnull id <MTLCommandBuffer>) cmdBuf
+                                             bufferSize: (size_t) bufferSize NS_UNAVAILABLE;
+
+/*
+ *  Unavailable.  Use MPSCNNBatchNormalizationStatistics methods to create the temporary state object.
+ */
++(__nonnull instancetype) temporaryStateWithCommandBuffer: (__nonnull id<MTLCommandBuffer>) cmdBuf
+                                        textureDescriptor: (MTLTextureDescriptor* __nonnull) descriptor NS_UNAVAILABLE;
+
+/*!
+ *  @abstract   Reset any accumulated state data to its initial values.
+ */
+-(void) reset;
+
+/*!
+ *  @abstract   Return an MTLBuffer object with the most recently computed batch mean values.
+ */
+-(nullable id<MTLBuffer>) mean;
+
+/*!
+ *  @abstract   Return an MTLBuffer object with the most recently computed batch variance values.
+ */
+-(nullable id<MTLBuffer>) variance;
+
+/*!
+ *  @abstract   Return an MTLBuffer object with the state's current gamma values.
+ */
+-(nullable id<MTLBuffer>) gamma;
+
+/*!
+ *  @abstract   Return an MTLBuffer object with the state's current beta values.
+ */
+-(nullable id<MTLBuffer>) beta;
+
+/*!
+ *  @abstract   Return an MTLBuffer object containing the values of the gradient of the loss function
+ *              with respect to the scale factors.  If a MPSCNNBatchNormalizationGradient kernel
+ *              has not successfully generated these values nil will be returned.
+ */
+-(nullable id<MTLBuffer>) gradientForGamma;
+
+/*!
+ *  @abstract   Return an MTLBuffer object containing the values of the gradient of the loss function
+ *              with respect to the bias terms.  If a MPSCNNBatchNormalizationGradient kernel
+ *              has not successfully generated these values nil will be returned.
+ */
+-(nullable id<MTLBuffer>) gradientForBeta;
+
+@end    // MPSCNNBatchNormalizationState
+   
+#pragma mark -
+#pragma mark MPSCNNBatchNormalizationDataSource
+    
 /*! @protocol   MPSCNNBatchNormalizationDataSource
  *  @abstract   The MPSCNNBatchNormalizationDataSource protocol declares the methods that an
  *              instance of MPSCNNBatchNormalizationState uses to initialize the
  *              scale factors, bias terms, and batch statistics.
  */
+MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), tvos(11.3))
 @protocol MPSCNNBatchNormalizationDataSource <NSObject>
 
 @required
@@ -39,7 +108,7 @@
     
     /*! @abstract   Returns a pointer to the scale factors for the batch normalization.
      */
-    -(float * __nonnull) gamma;
+    -(float * __nullable) gamma;
  
     /*! @abstract   Returns a pointer to the bias terms for the batch normalization.
      *              If NULL then no bias is to be applied.
@@ -73,82 +142,38 @@
     -(void) purge;
    
 @optional
-    /*! @abstract       Update the running mean and variance using a new mean and variance.
+    /*! @abstract       Compute new gamma and beta values using current values and gradients contained within a
+     *                  MPSCNNBatchNormalizationState.
+     *
+     *  @param          commandBuffer               If non-NULL the command buffer on which to encode the update.  If NULL
+     *                                              the update will be performed on the host.
+     *
+     *  @param          batchNormalizationState     The MPSCNNBatchNormalizationState object containing the current gamma and
+     *                                              beta values and the gradient values.
+     *
+     *  @return         A MPSCNNBatchNormalizationState object containing updated gamma and beta values.
      */
-    -(void) updateRunningStatisticsWithMean: (float const* __nonnull) mean
-                                   variance: (float const* __nonnull) variance;
+    -(MPSCNNBatchNormalizationState * __nonnull) updateGammaAndBetaWithCommandBuffer: (nullable id<MTLCommandBuffer>) commandBuffer
+                                                             batchNormalizationState: (MPSCNNBatchNormalizationState* __nonnull) batchNormalizationState;
     
-    /*! @abstract       Update the scale factors, gamma, and the bias terms, beta, using
-     *                  gradient values for each.
-     */
-    -(void) updateGammaAndBetaWithGammaDelta: (float const* __nonnull) gammaDelta
-                                   betaDelta: (float const* __nonnull) betaDelta;
- 
     /*! @abstract       An optional tiny number to use to maintain numerical stability.
      *  @discussion     output_image = (input_image - mean[c]) * gamma[c] / sqrt(variance[c] + epsilon) + beta[c];
      *                  Defalt value if method unavailable: FLT_MIN   */
     -(float) epsilon;
     
-@end    // MPSCNNBatchNormalizationDataSource
+    /*! @abstract       NSSecureCoding compatibility.
+     */
+    - (void)encodeWithCoder:(NSCoder * __nonnull)aCoder;
     
-/*!
- *  @class      MPSCNNBatchNormalizationState
- *  @discussion MPSCNNBatchNormalizationState encapsulates the data necessary
- *              to execute batch normalization.
- *
- *              MPSCNNBatchNormalizationState cannot initialize the size of its own
- *              underlying resources.  Use [MPSCNNBatchNormalizationStatistics resultStateForSourceImages:]
- *              or [MPSCNNBatchNormalizationStatistics temporaryResultStateForCommandBuffer:sourceImages:].
- */
-MPS_CLASS_AVAILABLE_STARTING( macos(10.13.4))
-@interface MPSCNNBatchNormalizationState : MPSState
-/*!
- *  Unavailable.  Use MPSCNNBatchNormalizationStatistics methods to initialize the state object.
- */
--(nonnull instancetype) initWithResource: (__nullable id<MTLResource>) resource NS_UNAVAILABLE;
-
-/*!
- *  Unavailable.  Use MPSCNNBatchNormalizationStatistics methods to create the temporary state object.
- */
-+(nonnull instancetype) temporaryStateWithCommandBuffer: (__nonnull id <MTLCommandBuffer>) cmdBuf
-                                             bufferSize: (size_t) bufferSize NS_UNAVAILABLE;
-
-/*
- *  Unavailable.  Use MPSCNNBatchNormalizationStatistics methods to create the temporary state object.
- */
-+(__nonnull instancetype) temporaryStateWithCommandBuffer: (__nonnull id<MTLCommandBuffer>) cmdBuf
-                                        textureDescriptor: (MTLTextureDescriptor* __nonnull) descriptor NS_UNAVAILABLE;
-
-/*!
- *  @abstract   Reset any accumulated state data to its initial values.
- */
--(void) reset;
-
-/*!
- *  @abstract   Return an NSData object with the most recently computed batch mean values.
- */
--(nullable NSData*) mean;
-
-/*!
- *  @abstract   Return an NSData object with the most recently computed batch variance values.
- */
--(nullable NSData*) variance;
-
-/*!
- *  @abstract   Return an NSData object containing the values of the gradient of the loss function
- *              with respect to the scale factors.  If a MPSCNNBatchNormalizationGradient kernel
- *              has not successfully generated these values nil will be returned.
- */
--(nullable NSData*) gammaDelta;
-
-/*!
- *  @abstract   Return an NSData object containing the values of the gradient of the loss function
- *              with respect to the bias terms.  If a MPSCNNBatchNormalizationGradient kernel
- *              has not successfully generated these values nil will be returned.
- */
--(nullable NSData*) betaDelta;
-
-@end    // MPSCNNBatchNormalizationState
+    /*! @abstract       NSSecureCoding compatibility.
+     */
+    - (nullable instancetype)initWithCoder:(NSCoder * __nonnull)aDecoder;
+    
+    /*! @abstract       NSSecureCoding compatibility.
+     */
+    @property (class, readonly) BOOL supportsSecureCoding;
+    
+@end    // MPSCNNBatchNormalizationDataSource
     
 /*!
  *  @class      MPSCNNBatchNormalization
@@ -163,7 +188,7 @@
  *                  out(:,:,c,:) = output_image;
  *              }
  */
-MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4))
+MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), tvos(11.3))
 @interface  MPSCNNBatchNormalization : MPSCNNKernel
 
 /*! @property   numberOfFeatureChannels
@@ -215,15 +240,14 @@
  *
  *  @param      commandBuffer               A valid command buffer to receive the kernel.
  *  @param      sourceImage                 The source MPSImage.
- *  @param      batchNormalizationState     If non-null the state containing the results of a MPSCNNBatchNormalizationStatistics
- *                                          operation to use to normalize the source images.  If null the values provided by the
- *                                          data source at initialization time will be used.
+ *  @param      batchNormalizationState     A MPSCNNBatchNormalizationState containing weights and/or
+ *                                          statistics to use for the batch normalization.
  *  @param      destinationImage            An MPSImage to contain the resulting normalized and scaled
  *                                          image.
  */
 -(void) encodeToCommandBuffer: (nonnull id <MTLCommandBuffer>) commandBuffer
                   sourceImage: (MPSImage * __nonnull) sourceImage
-      batchNormalizationState: (MPSCNNBatchNormalizationState* __nullable) batchNormalizationState
+      batchNormalizationState: (MPSCNNBatchNormalizationState* __nonnull) batchNormalizationState
              destinationImage: (MPSImage * __nonnull) destinationImage;
 
 /*!
@@ -232,15 +256,14 @@
  *
  *  @param      commandBuffer               A valid command buffer to receive the kernel.
  *  @param      sourceImages                The batch of source images.
- *  @param      batchNormalizationState     If non-null the state containing the results of a MPSCNNBatchNormalizationStatistics
- *                                          operation to use to normalize the source images.  If null the values provided by the
- *                                          data source at initialization time will be used.
+ *  @param      batchNormalizationState     A MPSCNNBatchNormalizationState containing weights and/or
+ *                                          statistics to use for the batch normalization.
  *  @param      destinationImages           The batch of images to contain the normalized and scaled
  *                                          result images.
  */
 -(void) encodeBatchToCommandBuffer: (nonnull id <MTLCommandBuffer>) commandBuffer
                       sourceImages: (MPSImageBatch * __nonnull) sourceImages
-           batchNormalizationState: (MPSCNNBatchNormalizationState* __nullable) batchNormalizationState
+           batchNormalizationState: (MPSCNNBatchNormalizationState* __nonnull) batchNormalizationState
                  destinationImages: (MPSImageBatch * __nonnull) destinationImages;
 
 /*!
@@ -250,14 +273,13 @@
  *
  *  @param      commandBuffer               A valid command buffer to receive the kernel.
  *  @param      sourceImage                 The source MPSImage.
- *  @param      batchNormalizationState     If non-null the state containing the results of a MPSCNNBatchNormalizationStatistics
- *                                          operation to use to normalize the source images.  If null the values provided by the
- *                                          data source at initialization time will be used.
+ *  @param      batchNormalizationState     A MPSCNNBatchNormalizationState containing weights and/or
+ *                                          statistics to use for the batch normalization.
  *  @result     An MPSImage containing the output of the graph.
  */
 -(MPSImage * __nonnull) encodeToCommandBuffer: (nonnull id <MTLCommandBuffer>) commandBuffer
                                   sourceImage: (MPSImage *  __nonnull) sourceImage
-                      batchNormalizationState: (MPSCNNBatchNormalizationState* __nullable) batchNormalizationState;
+                      batchNormalizationState: (MPSCNNBatchNormalizationState* __nonnull) batchNormalizationState;
 
 /*!
  *  @abstract   Encode this kernel to a command buffer for a batch of images using
@@ -266,38 +288,24 @@
  *
  *  @param      commandBuffer               A valid command buffer to receive the kernel.
  *  @param      sourceImages                The batch of source images.
- *  @param      batchNormalizationState     If non-null the state containing the results of a MPSCNNBatchNormalizationStatistics
- *                                          operation to use to normalize the source images.  If null the values provided by the
- *                                          data source at initialization time will be used.
+ *  @param      batchNormalizationState     A MPSCNNBatchNormalizationState containing weights and/or
+ *                                          statistics to use for the batch normalization.
  *
  *  @result     An MPSImageBatch containing the output of the graph.
  */
 -(MPSImageBatch * __nonnull) encodeBatchToCommandBuffer: (nonnull id <MTLCommandBuffer>) commandBuffer
                                            sourceImages: (MPSImageBatch *  __nonnull) sourceImages
-                                batchNormalizationState: (MPSCNNBatchNormalizationState* __nullable) batchNormalizationState;
+                                batchNormalizationState: (MPSCNNBatchNormalizationState* __nonnull) batchNormalizationState;
 
-/*
- *  Unavailable.  Use encodeToCommandBuffer:sourceImage:destinationImage:batchNormalizationState:
- */
--(void) encodeToCommandBuffer: (nonnull id <MTLCommandBuffer>) commandBuffer
-                  sourceImage: (MPSImage * __nonnull) sourceImage
-             destinationImage: (MPSImage * __nonnull) destinationImage NS_UNAVAILABLE;
-/*
- *  Unavailable.  Use encodeBatchToCommandBuffer:sourceImages:destinationImages:batchNormalizationState:
- */
--(void) encodeBatchToCommandBuffer: (nonnull id <MTLCommandBuffer>) commandBuffer
-                      sourceImages: (MPSImageBatch * __nonnull) sourceImages
-                 destinationImages: (MPSImageBatch * __nonnull) destinationImages NS_UNAVAILABLE;
-/*
- *  Unavailable.  Use -(MPSImage*)encodeToCommandBuffer:sourceImage:batchNormalizationState:
+/*! @abstract       Return an MPSCNNBatchNormalizationState object which may be used with a MPSCNNBatchNormalization filter.
  */
--(MPSImage * __nonnull) encodeToCommandBuffer: (nonnull id <MTLCommandBuffer>) commandBuffer
-                                  sourceImage: (MPSImage *  __nonnull) sourceImage NS_UNAVAILABLE;
-/*
- *  Unavailable.  Use -(MPSImageBatch*)encodeBatchToCommandBuffer:sourceImages:batchNormalizationState:
+-(MPSCNNBatchNormalizationState * __nullable) resultStateForSourceImages: (MPSImageBatch *__nonnull) sourceImages;
+
+/*! @abstract       Return a temporary MPSCNNBatchNormalizationState object which may be used with
+ *                  a MPSCNNBatchNormalization filter.
  */
--(MPSImageBatch * __nonnull) encodeBatchToCommandBuffer: (nonnull id <MTLCommandBuffer>) commandBuffer
-                                           sourceImages: (MPSImageBatch *  __nonnull) sourceImages NS_UNAVAILABLE;
+-(MPSCNNBatchNormalizationState * __nullable) temporaryResultStateForCommandBuffer: (nonnull id <MTLCommandBuffer>) commandBuffer
+                                                                      sourceImages: (MPSImageBatch * __nonnull) sourceImages;
 
 /*!
  *  @abstract   Reinitialize the filter using a data source.
@@ -306,6 +314,21 @@
  *                          image batch statistics with which to normalize.
  */
 -(void) reloadDataSource: (__nonnull id<MPSCNNBatchNormalizationDataSource>) dataSource;
+
+/*! @abstract   Property to control serialization of gamma and beta terms.  If YES
+ *              gamma and beta terms will be serialized upon execution of encodeWithCoder.
+ *              If NO then gamma and beta terms will not be serialized.
+ *              Default value is YES.
+ */
+@property   (readwrite, nonatomic) BOOL serializeGammaAndBeta;
+
+/*! @abstract   Property to control serialization of mean and variance terms.  If YES, and
+ *              if these values have been provided by a data source, they will be serialized
+ *              upon execution of encodeWithCoder.  If NO, or if the values have not been
+ *              provided, they will not be serialized.
+ *              Default value is YES.
+ */
+@property   (readwrite, nonatomic) BOOL serializeStatistics;
 @end    // MPSCNNBatchNormalization
     
 /*!
@@ -317,7 +340,7 @@
  *              multiple images to accumulate all the statistics necessary to perform
  *              a batch normalization as described in  https://arxiv.org/pdf/1502.03167v3.pdf.
  */
-MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4))
+MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), tvos(11.3))
 @interface  MPSCNNBatchNormalizationStatistics : MPSCNNKernel
 
 /*! @property   numberOfFeatureChannels
@@ -418,8 +441,23 @@
  *              terms used to compute the batch normalization.
  *
  */
-MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4))
+MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), tvos(11.3))
 @interface  MPSCNNBatchNormalizationGradient : MPSCNNBinaryKernel
+/*! @abstract       Encode this operation to a command buffer for a single image.
+ *  @param          commandBuffer               The command buffer.
+ *  @param          sourceGradient              An MPSImage containing the gradient of the loss function with
+ *                                              respect to the results of batch normalization on the source image.
+ *  @param          sourceImage                 An MPSImage containing the source image for batch normalization.
+ *  @param          batchNormalizationState     A valid MPSCNNBatchNormalizationState object which
+ *                                              has been previously updated using a MPSCNNBatchNormalizationGradientStatistics
+ *                                              kernel and the source images.
+ *  @param          destinationGradient         An MPSImage which contains the gradient of the loss function with respect to the source image.
+ */
+-(void) encodeToCommandBuffer: (__nonnull id <MTLCommandBuffer>) commandBuffer
+               sourceGradient: (MPSImage * __nonnull ) sourceGradient
+                  sourceImage: (MPSImage * __nonnull ) sourceImage
+      batchNormalizationState: (MPSCNNBatchNormalizationState * __nonnull ) batchNormalizationState
+          destinationGradient: (MPSImage * __nonnull ) destinationGradient;
 
 /*! @abstract       Encode this operation to a command buffer.
  *  @param          commandBuffer               The command buffer.
@@ -440,9 +478,19 @@
            batchNormalizationState: (MPSCNNBatchNormalizationState* __nonnull) batchNormalizationState
               destinationGradients: (MPSImageBatch * __nonnull) destinationGradients;
 
+/*! @abstract       Encode this operation to a command buffer.  Create an MPSImage to contain
+ *                  the result and return it.
+ *                  See encodeToCommandBuffer:sourceImage:sourceGradient:sourceImage:batchNormalizationState:destinationGradient
+ *                  for further details.
+ */
+-(MPSImage*__nonnull) encodeToCommandBuffer: (__nonnull id <MTLCommandBuffer>) commandBuffer
+                             sourceGradient: (MPSImage * __nonnull ) sourceGradient
+                                sourceImage: (MPSImage * __nonnull ) sourceImage
+                    batchNormalizationState: (MPSCNNBatchNormalizationState * __nonnull ) batchNormalizationState;
+
 /*! @abstract       Encode this operation to a command buffer.  Create an MPSImageBatch to contain
  *                  the result and return it.
- *                  See encodeBatchToCommandBuffer:sourceImages:lossGradientForDestination:lossGradientForSource:batchNormalizationState:
+ *                  See encodeBatchToCommandBuffer:sourceGradients:sourceImages:batchNormalizationState:destinationGradients
  *                  for further details.
  */
 -(MPSImageBatch * __nonnull) encodeBatchToCommandBuffer: (nonnull id <MTLCommandBuffer>) commandBuffer
@@ -485,7 +533,7 @@
  *              with the gradient of the loss function with respect to the batch statistics and
  *              batch normalization weights used to perform a batch normalization.
  */
-MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4))
+MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), tvos(11.3))
 @interface  MPSCNNBatchNormalizationGradientStatistics : MPSCNNBinaryKernel
 
 /*! @abstract       Encode this operation to a command buffer.
diff -ruN /Applications/Xcode93-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSCNNConvolution.h /Applications/Xcode93-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSCNNConvolution.h
--- /Applications/Xcode93-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSCNNConvolution.h	2018-01-04 19:55:19.000000000 -0500
+++ /Applications/Xcode93-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSCNNConvolution.h	2018-01-27 02:18:20.000000000 -0500
@@ -215,8 +215,8 @@
  *  @param      beta                        Pointer to an array of floats of beta for each output feature channel
  *  @param      epsilon                     A small float value used to have numerical stability in the code
  */
--(void) setBatchNormalizationParametersForInferenceWithMean: (const float * __nonnull) mean
-                                                   variance: (const float * __nonnull) variance
+-(void) setBatchNormalizationParametersForInferenceWithMean: (const float * __nullable) mean
+                                                   variance: (const float * __nullable) variance
                                                       gamma: (const float * __nullable) gamma
                                                        beta: (const float * __nullable) beta
                                                     epsilon: (const float) epsilon
@@ -400,7 +400,7 @@
  *                        will reload the weights from application's update kernel in dest on GPU without CPU side involvement.
  *
  */
-MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4))
+MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), tvos(11.3))
 @interface MPSCNNConvolutionGradientState : MPSNNGradientState <MPSImageSizeEncodingState>
 
 /*! @property   gradientForWeights
@@ -419,7 +419,8 @@
 
 @end
     
-typedef NSArray<MPSCNNConvolutionGradientState*>  MPSCNNConvolutionGradientStateBatch;
+typedef NSArray<MPSCNNConvolutionGradientState*>  MPSCNNConvolutionGradientStateBatch
+        MPS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), tvos(11.3));
 
     
 /*! @protocol   MPSCNNConvolutionDataSource
@@ -624,7 +625,20 @@
  *  @discussion  See MPSNeuralNetworkTypes.h for discussion. Default is MPSNNConvolutionAccumulatorPrecisionOptionHalf.
  */
 @property   (readwrite, nonatomic) MPSNNConvolutionAccumulatorPrecisionOption accumulatorPrecisionOption
-                                                                      MPS_AVAILABLE_STARTING(macos(10.13), ios(11.0), tvos(11.0));
+                                                                      MPS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), tvos(11.3));
+
+/*! @abstract    Property to control serialization of weights and bias.
+ *  @discussion  During serialization of convolution object in -encodeWithCoder call, weights and biases are saved so that convolution
+ *               object can be properly unserialized/restored in -initWithCoder call. As weights/biases data may be several MB and
+ *               application may already have weights/biases on disk (which are loaded in load method of data source provider), it can
+ *               save disk space by setting this property false so convolution object does not end up storing another copy of weights/biases.
+ *               Default is YES. When application decides to set it to NO, it MUST call
+ *                              -(void) reloadWeightsAndBiasesWithDataSource: (__nonnull id<MPSCNNConvolutionDataSource>) dataSource
+ *               after initWithCoder has initialized convolution object.
+ */
+@property   (readwrite, nonatomic) BOOL serializeWeightsAndBiases
+                MPS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), tvos(11.3));
+
 /*!
  *  @abstract   Initializes a convolution kernel
  *  @param      device                          The MTLDevice on which this MPSCNNConvolution filter will be used
@@ -694,27 +708,27 @@
                                                             sourceStates: (NSArray <MPSState *> *__nullable) sourceStates
                                                         destinationImage: (MPSImage *__nonnull) destinationImage
                                                                                 MPS_SWIFT_NAME( resultState(sourceImage:sourceStates:destinationImage:))
-                                                                                MPS_AVAILABLE_STARTING(macos(10.13.4));
+                                                                                MPS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), tvos(11.3));
 
 /* To be used with batch encode call. Since same state is used across entire batch, it will return copy of same state in returned NSArray*/
 -(MPSCNNConvolutionGradientStateBatch * __nullable) resultStateBatchForSourceImage: (MPSImageBatch * __nonnull) sourceImage
                                                                       sourceStates: (NSArray<MPSStateBatch *> * __nullable) sourceStates
                                                                   destinationImage:(MPSImageBatch * _Nonnull)destinationImage
                                                                     MPS_SWIFT_NAME( resultStateBatch(sourceImage:sourceStates:destinationImage:))
-                                                                    MPS_AVAILABLE_STARTING(macos(10.13.4));
+                                                                    MPS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), tvos(11.3));
 
 -(MPSCNNConvolutionGradientState * __nullable) temporaryResultStateForCommandBuffer: (nonnull id <MTLCommandBuffer>) commandBuffer
                                                                         sourceImage: (MPSImage *__nonnull) sourceImage
                                                                        sourceStates: (NSArray <MPSState *> *__nullable) sourceStates
                                                                    destinationImage: (MPSImage * __nonnull)destinationImage
-                                                                    MPS_AVAILABLE_STARTING( macos(10.13.4))
+                                                                    MPS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), tvos(11.3))
                                                                     MPS_SWIFT_NAME( temporaryResultState(commandBuffer:sourceImage:sourceStates:destinationImage:));
 
 -(MPSCNNConvolutionGradientStateBatch * __nullable) temporaryResultStateBatchForCommandBuffer: (nonnull id <MTLCommandBuffer>) commandBuffer
                                                                                   sourceImage: (MPSImageBatch *__nonnull) sourceImage
                                                                                  sourceStates: (NSArray <MPSStateBatch *> *__nullable) sourceStates
                                                                              destinationImage: (MPSImageBatch *__nonnull) destinationImage
-                                                                    MPS_AVAILABLE_STARTING( macos(10.13.4))
+                                                                    MPS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), tvos(11.3))
                                                                     MPS_SWIFT_NAME( temporaryResultStateBatch(commandBuffer:sourceImage:sourceStates:destinationImage:));
 
 /*! @abstract   CPU side reload. Reload the updated weights and biases from data provider into internal weights and bias buffers. Weights and biases
@@ -724,7 +738,7 @@
  *                                 passed into MPSCNNConvolution and MPSCNNConvolutionGradient encode calls.
  */
 -(void) reloadWeightsAndBiasesWithDataSource: (__nonnull id<MPSCNNConvolutionDataSource>) dataSource
-                                        MPS_AVAILABLE_STARTING(macos(10.13.4));
+                                        MPS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), tvos(11.3));
 
 /*! @abstract   GPU side reload. Reload the updated weights and biases from update buffer produced by application enqueued metal kernel into internal weights
  *              and biases buffer. Weights and biases gradients needed for update are obtained from MPSCNNConvolutionGradientState object's gradientForWeights and gradientForBiases metal buffer.
@@ -738,7 +752,7 @@
 -(void) reloadWeightsAndBiasesWithCommandBuffer: (__nonnull id<MTLCommandBuffer>) commandBuffer
                                         weights: (__nonnull id<MTLBuffer>) weights
                                          biases: (__nullable id<MTLBuffer>) biases
-                                    MPS_AVAILABLE_STARTING(macos(10.13.4));
+                                    MPS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), tvos(11.3));
 
 @end    /* MPSCNNConvolution */
     
@@ -753,13 +767,13 @@
 #endif
 {
     // Only compute gradient with respect to data
-    MPSCNNConvolutionGradientOptionGradientWithData              MPS_ENUM_AVAILABLE_STARTING( macos(10.13), ios(9.0), tvos(9.0)) MPS_SWIFT_NAME(gradientWithData)           = 1U,
+    MPSCNNConvolutionGradientOptionGradientWithData              MPS_ENUM_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), tvos(11.3)) MPS_SWIFT_NAME(gradientWithData)           = 1U,
     
     // Only compute gradient with respect to weights and bias
-    MPSCNNConvolutionGradientOptionGradientWithWeightsAndBias    MPS_ENUM_AVAILABLE_STARTING( macos(10.13), ios(9.0), tvos(9.0)) MPS_SWIFT_NAME(gradientWithWeightsAndBias) = 2U,
+    MPSCNNConvolutionGradientOptionGradientWithWeightsAndBias    MPS_ENUM_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), tvos(11.3)) MPS_SWIFT_NAME(gradientWithWeightsAndBias) = 2U,
     
     // Compute both gradients
-    MPSCNNConvolutionGradientOptionAll                           MPS_ENUM_AVAILABLE_STARTING( macos(10.13), ios(9.0), tvos(9.0)) MPS_SWIFT_NAME(gradientWithWeightsAndBias) =                   MPSCNNConvolutionGradientOptionGradientWithData | MPSCNNConvolutionGradientOptionGradientWithWeightsAndBias
+    MPSCNNConvolutionGradientOptionAll                           MPS_ENUM_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), tvos(11.3)) MPS_SWIFT_NAME(gradientWithWeightsAndBias) =                   MPSCNNConvolutionGradientOptionGradientWithData | MPSCNNConvolutionGradientOptionGradientWithWeightsAndBias
 };
     
 /*!
@@ -838,7 +852,7 @@
  *              Currently back propagation for gradients is only supported for regualar convolution. Back propagation
  *              for depthwise convolution and sub-pixel convolution are not supported. So channelMultiplier and subPixelScaleFactor must be one.
 */
-MPS_CLASS_AVAILABLE_STARTING( macos(10.13.4))
+MPS_CLASS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), tvos(11.3))
 @interface  MPSCNNConvolutionGradient : MPSCNNGradientKernel
 
 /*! @property   sourceGradientFeatureChannels
@@ -865,6 +879,17 @@
  */
 @property(readwrite, nonatomic) MPSCNNConvolutionGradientOption      gradientOption;
 
+/*! @abstract    Property to control serialization of weights and bias.
+ *  @discussion  During serialization of convolution object in -encodeWithCoder call, weights and biases are saved so that convolution
+ *               object can be properly unserialized/restored in -initWithCoder call. As weights/biases data may be several MB and
+ *               application may already have weights/biases on disk (which are loaded in load method of data source provider), it can
+ *               save disk space by setting this property false so convolution object does not end up storing another copy of weights/biases.
+ *               Default is YES. When application decides to set it to NO, it MUST call
+ *                              -(void) reloadWeightsAndBiasesWithDataSource: (__nonnull id<MPSCNNConvolutionDataSource>) dataSource
+ *               after initWithCoder has initialized convolution object.
+ */
+@property   (readwrite, nonatomic) BOOL serializeWeightsAndBiases;
+
 /*!
  *  @abstract   Initializes a convolution gradient (with respect to weights and bias) object.
  *  @param      device                          The MTLDevice on which this MPSCNNConvolutionGradient filter will be used
@@ -900,8 +925,7 @@
  *  @param      dataSource         The data source which has been updated with weights and biases gradeint from MPSCNNConvolutionGradientState object
  *                                 passed into MPSCNNConvolution and MPSCNNConvolutionGradient encode calls.
  */
--(void) reloadWeightsAndBiasesWithDataSource: (__nonnull id<MPSCNNConvolutionDataSource>) dataSource
-                                                    MPS_AVAILABLE_STARTING(macos(10.13.4));
+-(void) reloadWeightsAndBiasesWithDataSource: (__nonnull id<MPSCNNConvolutionDataSource>) dataSource;
 
 /*! @abstract   GPU side reload. Reload the updated weights and biases from update buffer produced by application enqueued metal kernel into internal weights
  *              and biases buffer. Weights and biases gradients needed for update are obtained from MPSCNNConvolutionGradientState object's gradientForWeights and gradientForBiases metal buffer.
@@ -914,8 +938,7 @@
  */
 -(void) reloadWeightsAndBiasesWithCommandBuffer: (__nonnull id<MTLCommandBuffer>) commandBuffer
                                         weights: (__nonnull id<MTLBuffer>) weights
-                                         biases: (__nullable id<MTLBuffer>) biases
-                                        MPS_AVAILABLE_STARTING(macos(10.13.4));
+                                         biases: (__nullable id<MTLBuffer>) biases;
 
 @end    /* MPSCNNConvolutionGradient */
 
@@ -1021,6 +1044,49 @@
 
 @end    /* MPSCNNFullyConnected */
     
+/*!
+ *  @class      MPSCNNFullyConnectedGradient
+ *  @dependency This depends on Metal.framework
+ *  @discussion Compute the gradient for fully connected layer.
+ */
+MPS_CLASS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), tvos(11.3))
+@interface  MPSCNNFullyConnectedGradient : MPSCNNConvolutionGradient
+
+/*!
+ *  @abstract   Initializes a convolution gradient (with respect to weights and bias) object.
+ *  @param      device                          The MTLDevice on which this MPSCNNConvolutionGradient filter will be used
+ *  @param      weights                         A pointer to a object that conforms to the MPSCNNConvolutionDataSource
+ *                                              protocol. Note that same data source as provided to forward convolution should be used.
+ *
+ *  @return     A valid MPSCNNConvolutionGradient object or nil, if failure.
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
+/*
+ *  call base class (MPSCNNConvolutionGradient) reload methods for reloading weights/biases during training
+ */
+
+@end    /* MPSCNNConvolutionGradient */
+    
 #pragma mark -
 #pragma mark MPSCNNConvolutionTranspose
     
@@ -1156,6 +1222,11 @@
  */
 @property(readonly, nonatomic) NSUInteger      groups;
 
+/*! @abstract    Precision of accumulator used in convolution.
+ *  @discussion  See MPSNeuralNetworkTypes.h for discussion. Default is MPSNNConvolutionAccumulatorPrecisionOptionHalf.
+ */
+@property   (readwrite, nonatomic) MPSNNConvolutionAccumulatorPrecisionOption accumulatorPrecisionOption
+                                                    MPS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), tvos(11.3));
 
 /*!
  *  @abstract   Initializes a convolution transpose kernel
@@ -1168,8 +1239,7 @@
  *  @return     A valid MPSCNNConvolutionTranspose object.
  */
 -(nonnull instancetype) initWithDevice: (nonnull id <MTLDevice>) device
-                               weights: (nonnull id <MPSCNNConvolutionDataSource>) weights NS_DESIGNATED_INITIALIZER
-MPS_AVAILABLE_STARTING(macos(10.13), ios(11.0), tvos(11.0));
+                               weights: (nonnull id <MPSCNNConvolutionDataSource>) weights NS_DESIGNATED_INITIALIZER;
 
 /*
  * Use initWithDevice:convolutionDescriptor:kernelWeights:biasTerms instead
@@ -1178,8 +1248,7 @@
 
 /*! @abstract <NSSecureCoding> support */
 -(nullable instancetype) initWithCoder:(NSCoder * __nonnull)aDecoder
-                                device:(nonnull id <MTLDevice>) device NS_DESIGNATED_INITIALIZER
-MPS_AVAILABLE_STARTING(macos(10.13), ios(11.0), tvos(11.0));
+                                device:(nonnull id <MTLDevice>) device NS_DESIGNATED_INITIALIZER;
 
 /*! @abstract       Encode a MPSCNNKernel into a command Buffer. Create a texture to hold the result and return it.
  *  @discussion     In the first iteration on this method, encodeToCommandBuffer:sourceImage:destinationImage:
@@ -1208,27 +1277,27 @@
 -(MPSImage * __nonnull) encodeToCommandBuffer: (nonnull id <MTLCommandBuffer>) commandBuffer
                                   sourceImage: (MPSImage *  __nonnull) sourceImage
                      convolutionGradientState: (MPSCNNConvolutionGradientState * __nullable) convolutionGradientState
-                        MPS_AVAILABLE_STARTING( macos(10.13), ios(11.0), tvos(11.0))
+                        MPS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), tvos(11.3))
                         MPS_SWIFT_NAME( encode(commandBuffer:sourceImage:convolutionGradientState:));
 
 -(MPSImageBatch * __nonnull) encodeBatchToCommandBuffer: (nonnull id <MTLCommandBuffer>) commandBuffer
-                                  sourceImages: (MPSImageBatch *  __nonnull) sourceImage
-                     convolutionGradientStates: (MPSCNNConvolutionGradientStateBatch * __nullable) convolutionGradientState
-                        MPS_AVAILABLE_STARTING( macos(10.13.4))
+                                           sourceImages: (MPSImageBatch *  __nonnull) sourceImage
+                              convolutionGradientStates: (MPSCNNConvolutionGradientStateBatch * __nullable) convolutionGradientState
+                        MPS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), tvos(11.3))
                         MPS_SWIFT_NAME( encodeBatch(commandBuffer:sourceImages:convolutionGradientStates:));
 
 -(void) encodeToCommandBuffer: (nonnull id <MTLCommandBuffer>) commandBuffer
                   sourceImage: (MPSImage *  __nonnull) sourceImage
      convolutionGradientState: (MPSCNNConvolutionGradientState * __nullable) convolutionGradientState
              destinationImage: (MPSImage * __nonnull) destinationImage
-                        MPS_AVAILABLE_STARTING(macos(10.13.4))
+                        MPS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), tvos(11.3))
                         MPS_SWIFT_NAME(encode(commandBuffer:sourceImage:convolutionGradientState:destinationImage:));
 
 -(void) encodeBatchToCommandBuffer: (nonnull id <MTLCommandBuffer>) commandBuffer
                       sourceImages: (MPSImageBatch *  __nonnull) sourceImage
          convolutionGradientStates: (MPSCNNConvolutionGradientStateBatch * __nullable) convolutionGradientState
                  destinationImages: (MPSImageBatch * __nonnull) destinationImage
-                        MPS_AVAILABLE_STARTING(macos(10.13.4))
+                        MPS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), tvos(11.3))
                         MPS_SWIFT_NAME(encodeBatch(commandBuffer:sourceImages:convolutionGradientStates:destinationImages:));
 
 
@@ -1389,8 +1458,7 @@
  *  @return     A new MPSKernel object, or nil if failure.
  */
 -(nullable instancetype) initWithCoder:(NSCoder * __nonnull)aDecoder
-                                device:(nonnull id <MTLDevice>) device NS_DESIGNATED_INITIALIZER
-            MPS_AVAILABLE_STARTING(macos(10.13), ios(11.0), tvos(11.0));
+                                device:(nonnull id <MTLDevice>) device NS_DESIGNATED_INITIALIZER;
 
 
 /*
@@ -1516,8 +1584,7 @@
  *  @return     A new MPSKernel object, or nil if failure.
  */
 -(nullable instancetype) initWithCoder:(NSCoder * __nonnull)aDecoder
-                                device:(nonnull id <MTLDevice>) device NS_DESIGNATED_INITIALIZER
-MPS_AVAILABLE_STARTING(macos(10.13), ios(11.0), tvos(11.0));
+                                device:(nonnull id <MTLDevice>) device NS_DESIGNATED_INITIALIZER;
 
 
 /*
diff -ruN /Applications/Xcode93-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSCNNDropout.h /Applications/Xcode93-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSCNNDropout.h
--- /Applications/Xcode93-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSCNNDropout.h	2018-01-04 19:55:19.000000000 -0500
+++ /Applications/Xcode93-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSCNNDropout.h	2018-01-27 02:21:17.000000000 -0500
@@ -31,7 +31,7 @@
  *              While the mask is stored internally, the mask data is accessible by the
  *              user for debugging purposes via an accessor method.
  */
-MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4))
+MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), tvos(11.3))
 @interface MPSCNNDropoutGradientState : MPSNNGradientState
 
 /*
@@ -57,7 +57,8 @@
 #pragma mark -
 #pragma mark MPSCNNDropoutGradientStateBatch
 
-typedef NSArray<MPSCNNDropoutGradientState*> MPSCNNDropoutGradientStateBatch;
+typedef NSArray<MPSCNNDropoutGradientState*> MPSCNNDropoutGradientStateBatch
+    MPS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), tvos(11.3));
 
 #pragma mark -
 #pragma mark MPSCNNDropout
@@ -71,7 +72,7 @@
  *              outputs 0. Each input element is kept or dropped independently. The scaling
  *              is performed to keep the energy of the output unchanged.
  */
-MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4))
+MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), tvos(11.3))
 @interface MPSCNNDropout : MPSCNNKernel
 
 /*! @property   keepProbability
@@ -130,12 +131,14 @@
 /*!
  *  @class      MPSCNNDropoutGradient
  *  @dependency This depends on Metal.framework
- *  @discussion This filter is the backwards filter for the MPSCNNDropout forward filter.
+ *  @discussion This filter is the backward filter for the MPSCNNDropout forward filter.
  *              It requires the mask data, along with all the associated parameters used
  *              to generate the mask, from the forward pass. The mask is associated with
  *              a MPSCNNDropoutGradientState object.
+ *
+ *              In this kernel, use the secondaryOffset to apply an offset to the mask data.
  */
-MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4))
+MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), tvos(11.3))
 @interface MPSCNNDropoutGradient : MPSCNNGradientKernel
 
 /*! @property   keepProbability
diff -ruN /Applications/Xcode93-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSCNNInstanceNormalization.h /Applications/Xcode93-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSCNNInstanceNormalization.h
--- /Applications/Xcode93-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSCNNInstanceNormalization.h	2018-01-04 19:55:19.000000000 -0500
+++ /Applications/Xcode93-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSCNNInstanceNormalization.h	2018-01-27 02:21:17.000000000 -0500
@@ -18,7 +18,23 @@
  *              ensure that the state captures all information necessary to
  *              execute the corresponding gradient pass.
  */
+MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), tvos(11.3))
 @interface MPSCNNInstanceNormalizationGradientState : MPSNNGradientState
+/*!
+ *  @abstract   Return an MTLBuffer object containing the state's current gamma
+ *              and beta values.
+ */
+-(nullable id<MTLBuffer>) gammaAndBeta;
+
+/*! @property   The offset into gammaAndBeta at which to begin reading values
+ *              for gamma.
+ */
+@property (readonly, nonatomic) NSUInteger gammaOffset;
+
+/*! @property   The offset into gammaAndBeta at which to begin reading values
+ *              for beta.
+ */
+@property (readonly, nonatomic) NSUInteger betaOffset;
 
 /*!
  *  @property   The MTLBuffer containing the gradient values for gamma and beta.
@@ -63,6 +79,7 @@
  *              instance of MPSCNNInstanceNormalization uses to initialize the
  *              scale factors (gamma) and bias terms (beta).
  */
+MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), tvos(11.3))
 @protocol MPSCNNInstanceNormalizationDataSource <NSObject>
 
 @required
@@ -94,16 +111,19 @@
     
 @optional
     
-    /*! @abstract       Update the scale factors, gamma, and the bias terms, beta, using
-     *                  gradient values for each.
-     *  @param          state       The state containing the gradient values for gamma and
-     *                              beta.
-     *  @discussion     When a graph containing a MPSCNNInstanceNormalizationGradient layer
-     *                  completes executing this function will be called with the state
-     *                  containing the computed gradients.  This function should use the state
-     *                  to update the gamma and beta values and, if successful, return true.
+    /*! @abstract       Compute new gamma and beta values using current values and gradients contained within a
+     *                  MPSCNNInstanceNormalizationState.
+     *
+     *  @param          commandBuffer               If non-NULL the command buffer on which to encode the update.  If NULL
+     *                                              the update will be performed on the host.
+     *
+     *  @param          instanceNormalizationState  The MPSCNNInstanceNormalizationGradientState object containing the current gamma and
+     *                                              beta values and the gradient values.
+     *
+     *  @return         A MPSCNNInstanceNormalizationGradientState object containing updated gamma and beta values.
      */
-    -(BOOL) updateGammaAndBetaWithState: (MPSCNNInstanceNormalizationGradientState* __nonnull) state;
+    -(MPSCNNInstanceNormalizationGradientState * __nonnull) updateGammaAndBetaWithCommandBuffer: (nullable id<MTLCommandBuffer>) commandBuffer
+                                                                     instanceNormalizationState: (MPSCNNInstanceNormalizationGradientState* __nonnull) instanceNormalizationState;
     
     /*!
      *  Optional NSSecureCoding compatibility.
@@ -125,13 +145,20 @@
  *                  for each channel:
  *                      y = (x - mean) * gamma / sqrt(variance + epsilon) + beta;
  */
-MPS_CLASS_AVAILABLE_STARTING( macos(10.13.4))
+MPS_CLASS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), tvos(11.3))
 @interface MPSCNNInstanceNormalization : MPSCNNKernel
 /*! @property   epsilon
  *  @abstract   The epsilon value used to bias the variance when normalizing.
  */
 @property(readwrite, nonatomic) float       epsilon;
 
+/*! @abstract   Property to control serialization of gamma and beta terms.  If YES
+ *              gamma and beta terms will be serialized upon execution of encodeWithCoder.
+ *              If NO then gamma and beta terms will not be serialized.
+ *              Default value is YES.
+ */
+@property   (readwrite, nonatomic) BOOL serializeGammaAndBeta;
+
 /*!
  *  @abstract   Initialize a MPSCNNInstanceNormalization kernel on a device.
  *  @param      dataSource  An object conforming to the MPSCNNInstanceNormalizationDataSource
@@ -181,12 +208,13 @@
  *  @discussion This kernel executes a gradient pass corresponding to MPSCNNInstanceNormalization.
  *
  */
-MPS_CLASS_AVAILABLE_STARTING( macos(10.13.4))
+MPS_CLASS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), tvos(11.3))
 @interface MPSCNNInstanceNormalizationGradient : MPSCNNGradientKernel
 
 @end    /* MPSCNNInstanceNormalizationGradient */
     
-typedef NSArray<MPSCNNInstanceNormalizationGradientState*>  MPSCNNInstanceNormalizationGradientStateBatch;
+typedef NSArray<MPSCNNInstanceNormalizationGradientState*>  MPSCNNInstanceNormalizationGradientStateBatch
+    MPS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), tvos(11.3));
 #ifdef __cplusplus
 }
 #endif
diff -ruN /Applications/Xcode93-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSCNNKernel.h /Applications/Xcode93-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSCNNKernel.h
--- /Applications/Xcode93-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSCNNKernel.h	2018-01-04 19:55:19.000000000 -0500
+++ /Applications/Xcode93-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSCNNKernel.h	2018-01-27 02:21:17.000000000 -0500
@@ -133,6 +133,16 @@
  */
 @property (readwrite, nonatomic) NSUInteger              sourceFeatureChannelOffset;
 
+/*! @property   sourceFeatureChannelMaxCount
+ *  @abstract   The maximum number of channels in the source MPSImage to use
+ *  @discussion Most filters can insert a slice operation into the filter for free.
+ *              Use this to limit the size of the feature channel slice taken from
+ *              the input image. If the value is too large, it is truncated to be
+ *              the remaining size in the image after the sourceFeatureChannelOffset
+ *              is taken into account.  Default: ULONG_MAX
+ */
+@property (readwrite, nonatomic) NSUInteger              sourceFeatureChannelMaxCount;
+
 /*! @property   edgeMode
  *  @abstract   The MPSImageEdgeMode to use when texture reads stray off the edge of an image
  *  @discussion Most MPSKernel objects can read off the edge of the source image. This can happen
@@ -218,7 +228,7 @@
 
 /*! @abstract   Returns true if the -encode call modifies the state object it accepts.  */
 @property (readonly, nonatomic) BOOL                    isStateModified
-                    MPS_AVAILABLE_STARTING( macos(10.13.4));
+                    MPS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), tvos(11.3));
 
 /*! @property   padding
  *  @abstract   The padding method used by the filter
@@ -274,7 +284,7 @@
                   sourceImage: (MPSImage * __nonnull) sourceImage
              destinationState: (MPSState * __nonnull) destinationState
              destinationImage: (MPSImage * __nonnull) destinationImage
-    MPS_AVAILABLE_STARTING(macos(10.13.4))
+    MPS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), tvos(11.3))
     MPS_SWIFT_NAME( encode(commandBuffer:sourceImage:destinationState:destinationImage:));
 
 /*! @abstract   Encode a MPSCNNKernel into a command Buffer.  The operation shall proceed out-of-place.
@@ -288,7 +298,7 @@
 -(void) encodeBatchToCommandBuffer: (nonnull id <MTLCommandBuffer>) commandBuffer
                       sourceImages: (MPSImageBatch * __nonnull) sourceImages
                  destinationImages: (MPSImageBatch * __nonnull) destinationImages
-                MPS_AVAILABLE_STARTING( macos(10.13.4))
+                MPS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), tvos(11.3))
                 MPS_SWIFT_NAME( encodeBatch(commandBuffer:sourceImages:destinationImages:));
 
 /*! @abstract   Encode a MPSCNNKernel with a destination state into a command Buffer.
@@ -304,7 +314,7 @@
                       sourceImages: (MPSImageBatch * __nonnull) sourceImages
                  destinationStates: (MPSStateBatch * __nullable) destinationStates
                  destinationImages: (MPSImageBatch * __nonnull) destinationImages
-                MPS_AVAILABLE_STARTING( macos(10.13.4))    // added in .5 support update
+                MPS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), tvos(11.3))    // added in .5 support update
                 MPS_SWIFT_NAME( encodeBatch(commandBuffer:sourceImages:destinationStates:destinationImages:));
 
 
@@ -356,7 +366,7 @@
                                   sourceImage: (MPSImage *  __nonnull) sourceImage
                              destinationState: (__autoreleasing MPSState * __nullable * __nonnull) outState
                   destinationStateIsTemporary: (BOOL) isTemporary
-        MPS_AVAILABLE_STARTING( macos(10.13.4))
+        MPS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), tvos(11.3))
         MPS_SWIFT_NAME( encode(commandBuffer:sourceImage:destinationState:destinationStateIsTemporary:));
 
 
@@ -381,7 +391,7 @@
  */
 -(MPSImageBatch * __nonnull) encodeBatchToCommandBuffer: (nonnull id <MTLCommandBuffer>) commandBuffer
                                            sourceImages: (MPSImageBatch *  __nonnull) sourceImages
-                        MPS_AVAILABLE_STARTING( macos(10.13.4))
+                        MPS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), tvos(11.3))
                         MPS_SWIFT_NAME( encodeBatch(commandBuffer:sourceImages:));
 
 /*! @abstract       Encode a MPSCNNKernel into a command Buffer. Create a MPSImageBatch and MPSStateBatch to hold the results and return them.
@@ -416,7 +426,7 @@
                                            sourceImages: (MPSImageBatch *  __nonnull) sourceImages
                                       destinationStates: (__autoreleasing MPSStateBatch * __nullable * __nonnull) outStates
                             destinationStateIsTemporary: (BOOL) isTemporary
-                MPS_AVAILABLE_STARTING( macos(10.13.4))  // added in .5 support update
+                MPS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), tvos(11.3))  // added in .5 support update
                 MPS_SWIFT_NAME( encodeBatch(commandBuffer:sourceImages:destinationStates:destinationStateIsTemporary:));
 
 /*! @abstract   Allocate a MPSState (subclass) to hold the results from a -encodeBatchToCommandBuffer... operation
@@ -485,12 +495,12 @@
                                       sourceStates: (NSArray <MPSState *> *__nullable) sourceStates
                                   destinationImage: (MPSImage *__nonnull) destinationImage
                         MPS_SWIFT_NAME( resultState(sourceImage:sourceStates:destinationImage:))
-                        MPS_AVAILABLE_STARTING(macos(10.13.4));
+                        MPS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), tvos(11.3));
 -(MPSStateBatch * __nullable) resultStateBatchForSourceImage: (MPSImageBatch * __nonnull) sourceImage
                                                 sourceStates: (NSArray<MPSStateBatch *> * __nullable) sourceStates
                                             destinationImage: (MPSImageBatch *__nonnull) destinationImage
                         MPS_SWIFT_NAME( resultStateBatch(sourceImage:sourceStates:destinationImage:))
-                        MPS_AVAILABLE_STARTING(macos(10.13.4));
+                        MPS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), tvos(11.3));
 
 
 /*! @abstract   Allocate a temporary MPSState (subclass) to hold the results from a -encodeBatchToCommandBuffer... operation
@@ -561,13 +571,13 @@
                                                   sourceImage: (MPSImage *__nonnull) sourceImage
                                                  sourceStates: (NSArray <MPSState *> *__nullable) sourceStates
                                              destinationImage: (MPSImage *__nonnull) destinationImage
-                         MPS_AVAILABLE_STARTING( macos(10.13.4))
+                         MPS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), tvos(11.3))
                          MPS_SWIFT_NAME( temporaryResultState(commandBuffer:sourceImage:sourceStates:destinationImage:));
 -(MPSStateBatch * __nullable) temporaryResultStateBatchForCommandBuffer: (nonnull id <MTLCommandBuffer>) commandBuffer
                                                             sourceImage: (MPSImageBatch *__nonnull) sourceImage
                                                            sourceStates: (NSArray <MPSStateBatch *> *__nullable) sourceStates
                                                        destinationImage: (MPSImageBatch *__nonnull) destinationImage
-                            MPS_AVAILABLE_STARTING( macos(10.13.4))
+                            MPS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), tvos(11.3))
                             MPS_SWIFT_NAME( temporaryResultStateBatch(commandBuffer:sourceImage:sourceStates:destinationImage:));
 
 /*! @abstract   Returns YES if the same state is used for every operation in a batch
@@ -575,7 +585,7 @@
  *              (and different) state to go with it. Set to YES to avoid allocating
  *              redundant state in the case when the same state is used all the time.
  *              Default: NO    */
--(BOOL)     isResultStateReusedAcrossBatch MPS_AVAILABLE_STARTING( macos(10.13.4));
+-(BOOL)     isResultStateReusedAcrossBatch MPS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), tvos(11.3));
 
 /*! @abstract   Returns YES if the filter must be run over the entire batch before its
  *              results may be used
@@ -606,7 +616,7 @@
  *
  *              Default: NO
  */
--(BOOL)     appendBatchBarrier MPS_AVAILABLE_STARTING( macos(10.13.4));
+-(BOOL)     appendBatchBarrier MPS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), tvos(11.3));
 
 /*! @abstract   Get a suggested destination image descriptor for a source image
  *  @discussion Your application is certainly free to pass in any destinationImage
@@ -773,7 +783,7 @@
  *              E.g. if the MPSCNNConvolution inputs 32 channels, and the source has 64 channels, then it is an error to set
  *              primarySourceFeatureChannelOffset > 32.
  */
-@property (readwrite, nonatomic) NSUInteger              primarySourceFeatureChannelOffset;
+@property (readwrite, nonatomic) NSUInteger              primarySourceFeatureChannelOffset MPS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), tvos(11.3));
 
 /*! @property   secondarySourceFeatureChannelOffset
  *  @abstract   The number of channels in the secondary source MPSImage to skip before reading the input.
@@ -790,7 +800,27 @@
  *              E.g. if the MPSCNNConvolution inputs 32 channels, and the source has 64 channels, then it is an error to set
  *              primarySourceFeatureChannelOffset > 32.
  */
-@property (readwrite, nonatomic) NSUInteger              secondarySourceFeatureChannelOffset;
+@property (readwrite, nonatomic) NSUInteger              secondarySourceFeatureChannelOffset MPS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), tvos(11.3));
+
+/*! @property   primarySourceFeatureChannelMaxCount
+ *  @abstract   The maximum number of channels in the primary source MPSImage to use
+ *  @discussion Most filters can insert a slice operation into the filter for free.
+ *              Use this to limit the size of the feature channel slice taken from
+ *              the input image. If the value is too large, it is truncated to be
+ *              the remaining size in the image after the sourceFeatureChannelOffset
+ *              is taken into account.  Default: ULONG_MAX
+ */
+@property (readwrite, nonatomic) NSUInteger              primarySourceFeatureChannelMaxCount;
+
+/*! @property   secondarySourceFeatureChannelMaxCount
+ *  @abstract   The maximum number of channels in the secondary source MPSImage to use
+ *  @discussion Most filters can insert a slice operation into the filter for free.
+ *              Use this to limit the size of the feature channel slice taken from
+ *              the input image. If the value is too large, it is truncated to be
+ *              the remaining size in the image after the sourceFeatureChannelOffset
+ *              is taken into account.  Default: ULONG_MAX
+ */
+@property (readwrite, nonatomic) NSUInteger              secondarySourceFeatureChannelMaxCount;
 
 /*! @property   primaryEdgeMode
  *  @abstract   The MPSImageEdgeMode to use when texture reads stray off the edge of the primary source image
@@ -820,7 +850,7 @@
  *              result pixel. If the MPSCNNKernel does not have a filter window, then
  *              1 will be returned.
  */
-@property (readonly, nonatomic) NSUInteger              primaryKernelWidth;
+@property (readonly, nonatomic) NSUInteger              primaryKernelWidth MPS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), tvos(11.3));
 
 /*! @property   primaryKernelHeight
  *  @abstract   The height of the MPSCNNBinaryKernel filter window
@@ -828,7 +858,7 @@
  *              result pixel. If the MPSCNNKernel does not have a filter window, then
  *              1 will be returned.
  */
-@property (readonly, nonatomic) NSUInteger              primaryKernelHeight;
+@property (readonly, nonatomic) NSUInteger              primaryKernelHeight MPS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), tvos(11.3));
 
 /*! @property   kernelWidth
  *  @abstract   The width of the MPSCNNBinaryKernel filter window for the second image source
@@ -836,7 +866,7 @@
  *              result pixel. If the MPSCNNBinaryKernel does not have a filter window, then
  *              1 will be returned.
  */
-@property (readonly, nonatomic) NSUInteger              secondaryKernelWidth;
+@property (readonly, nonatomic) NSUInteger              secondaryKernelWidth MPS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), tvos(11.3));
 
 /*! @property   kernelHeight
  *  @abstract   The height of the MPSCNNBinaryKernel filter window for the second image source
@@ -844,7 +874,7 @@
  *              result pixel. If the MPSCNNBinaryKernel does not have a filter window, then
  *              1 will be returned.
  */
-@property (readonly, nonatomic) NSUInteger              secondaryKernelHeight;
+@property (readonly, nonatomic) NSUInteger              secondaryKernelHeight MPS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), tvos(11.3));
 
 
 /*! @property   primaryStrideInPixelsX
@@ -852,50 +882,50 @@
  *              for the primary source image
  *  @discussion If the filter does not do up or downsampling, 1 is returned.
  */
-@property(readwrite, nonatomic) NSUInteger              primaryStrideInPixelsX;
+@property(readwrite, nonatomic) NSUInteger              primaryStrideInPixelsX MPS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), tvos(11.3));
 
 /*! @property   primaryStrideInPixelsY
  *  @abstract   The downsampling (or upsampling if a backwards filter) factor in the vertical dimension
  *              for the primary source image
  *  @discussion If the filter does not do up or downsampling, 1 is returned.
  */
-@property(readwrite, nonatomic) NSUInteger              primaryStrideInPixelsY;
+@property(readwrite, nonatomic) NSUInteger              primaryStrideInPixelsY MPS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), tvos(11.3));
 
 /*! @property   secondaryStrideInPixelsX
  *  @abstract   The downsampling (or upsampling if a backwards filter) factor in the horizontal dimension
  *              for the secondary source image
  *  @discussion If the filter does not do up or downsampling, 1 is returned.
  */
-@property(readwrite, nonatomic) NSUInteger              secondaryStrideInPixelsX;
+@property(readwrite, nonatomic) NSUInteger              secondaryStrideInPixelsX MPS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), tvos(11.3));
 
 /*! @property   secondaryStrideInPixelsY
  *  @abstract   The downsampling (or upsampling if a backwards filter) factor in the vertical dimension
  *              for the secondary source image
  *  @discussion If the filter does not do up or downsampling, 1 is returned.
  */
-@property(readwrite, nonatomic) NSUInteger              secondaryStrideInPixelsY;
+@property(readwrite, nonatomic) NSUInteger              secondaryStrideInPixelsY MPS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), tvos(11.3));
 
 /*! @property   dilationRateX
  *  @abstract   Stride in source coordinates from one kernel tap to the next in the X dimension.
  */
-@property(readonly, nonatomic) NSUInteger               primaryDilationRateX;
+@property(readonly, nonatomic) NSUInteger               primaryDilationRateX MPS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), tvos(11.3));
 
 /*! @property   dilationRate
  *  @abstract   Stride in source coordinates from one kernel tap to the next in the Y dimension.
  */
-@property(readonly, nonatomic) NSUInteger               primaryDilationRateY;
+@property(readonly, nonatomic) NSUInteger               primaryDilationRateY MPS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), tvos(11.3));
 
 /*! @property   dilationRateX
  *  @abstract   Stride in source coordinates from one kernel tap to the next in the X dimension.
  *  @discussion As applied to the secondary source image.
  */
-@property(readonly, nonatomic) NSUInteger               secondaryDilationRateX;
+@property(readonly, nonatomic) NSUInteger               secondaryDilationRateX MPS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), tvos(11.3));
 
 /*! @property   dilationRate
  *  @abstract   Stride in source coordinates from one kernel tap to the next in the Y dimension.
  *  @discussion As applied to the secondary source image.
  */
-@property(readonly, nonatomic) NSUInteger               secondaryDilationRateY;
+@property(readonly, nonatomic) NSUInteger               secondaryDilationRateY MPS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), tvos(11.3));
 
 
 /*! @property   isBackwards
@@ -906,7 +936,7 @@
 
 /*! @abstract   Returns true if the -encode call modifies the state object it accepts.  */
 @property (readonly, nonatomic) BOOL                    isStateModified
-        MPS_AVAILABLE_STARTING( macos(10.13.4));
+        MPS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), tvos(11.3));
 
 
 /*! @property   padding
@@ -968,7 +998,7 @@
                      primaryImages: (MPSImageBatch * __nonnull) primaryImages
                    secondaryImages: (MPSImageBatch * __nonnull) secondaryImages
                  destinationImages: (MPSImageBatch * __nonnull) destinationImages
-                MPS_AVAILABLE_STARTING( macos(10.13.4))
+                MPS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), tvos(11.3))
                 MPS_SWIFT_NAME( encodeBatch(commandBuffer:primaryImages:secondaryImages:destinationImages:));
 
 /*! @abstract       Encode a MPSCNNKernel into a command Buffer. Create a texture to hold the result and return it.
@@ -1016,7 +1046,7 @@
 -(MPSImageBatch * __nonnull) encodeBatchToCommandBuffer: (nonnull id <MTLCommandBuffer>) commandBuffer
                                           primaryImages: (MPSImageBatch * __nonnull) primaryImage
                                         secondaryImages: (MPSImageBatch * __nonnull) secondaryImage
-                        MPS_AVAILABLE_STARTING( macos(10.13.4))
+                        MPS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), tvos(11.3))
                         MPS_SWIFT_NAME( encodeBatch(commandBuffer:primaryImages:secondaryImages:));
 
 /*! @abstract       Encode a MPSCNNKernel into a command Buffer. Create a texture and state to hold the results and return them.
@@ -1047,7 +1077,7 @@
                              destinationState: (__autoreleasing MPSState * __nullable * __nonnull) outState
                   destinationStateIsTemporary: (BOOL) isTemporary
                     MPS_SWIFT_NAME( encode(commandBuffer:primaryImage:secondaryImage:destinationState:destinationStateIsTemporary:))
-                    MPS_AVAILABLE_STARTING(macos(10.13.4));
+                    MPS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), tvos(11.3));
 
 /*! @abstract       Encode a MPSCNNKernel into a command Buffer. Create a texture and state to hold the results and return them.
  *  @discussion     In the first iteration on this method, encodeToCommandBuffer:sourceImage:destinationState:destinationImage:
@@ -1077,7 +1107,7 @@
                                       destinationStates: (__autoreleasing MPSStateBatch * __nullable * __nonnull) outState
                             destinationStateIsTemporary: (BOOL) isTemporary
             MPS_SWIFT_NAME( encodeBatch(commandBuffer:primaryImages:secondaryImages:destinationStates:destinationStateIsTemporary:))
-            MPS_AVAILABLE_STARTING(macos(10.13.4));
+            MPS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), tvos(11.3));
 
 
 
@@ -1119,14 +1149,14 @@
                                        sourceStates: (NSArray <MPSState *> *__nullable) sourceStates
                                    destinationImage: (MPSImage * __nonnull) destinationImage
                             MPS_SWIFT_NAME( resultState(primaryImage:secondaryImage:sourceStates:destinationImage:))
-                            MPS_AVAILABLE_STARTING( macos(10.13.4));
+                            MPS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), tvos(11.3));
 
 -(MPSStateBatch * __nullable) resultStateBatchForPrimaryImage: (MPSImageBatch * __nonnull) primaryImage
                                                secondaryImage: (MPSImageBatch * __nonnull) secondaryImage
                                                  sourceStates: (NSArray <MPSStateBatch *> *__nullable) sourceStates
                                              destinationImage: (MPSImageBatch * __nonnull) destinationImage
                             MPS_SWIFT_NAME( resultStateBatch(primaryImage:secondaryImage:sourceStates:destinationImage:))
-                            MPS_AVAILABLE_STARTING( macos(10.13.4));
+                            MPS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), tvos(11.3));
 
 
 /*! @abstract   Allocate a temporary MPSState (subclass) to hold the results from a -encodeBatchToCommandBuffer... operation
@@ -1169,7 +1199,7 @@
                                                secondaryImage: (MPSImage *__nonnull) secondaryImage
                                                  sourceStates: (NSArray <MPSState *> *__nullable) sourceStates
                                              destinationImage: (MPSImage *__nonnull) destinationImage
-                        MPS_AVAILABLE_STARTING( macos(10.13.4))
+                        MPS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), tvos(11.3))
                         MPS_SWIFT_NAME( temporaryResultState(commandBuffer:primaryImage:secondaryImage:sourceStates:destinationImage:));
 
 -(MPSStateBatch * __nullable) temporaryResultStateBatchForCommandBuffer: (nonnull id <MTLCommandBuffer>) commandBuffer
@@ -1177,7 +1207,7 @@
                                                          secondaryImage: (MPSImageBatch *__nonnull) secondaryImage
                                                            sourceStates: (NSArray <MPSStateBatch *> *__nullable) sourceStates
                                                        destinationImage: (MPSImageBatch *__nonnull) destinationImage
-                        MPS_AVAILABLE_STARTING( macos(10.13.4))
+                        MPS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), tvos(11.3))
                         MPS_SWIFT_NAME( temporaryResultStateBatch(commandBuffer:primaryImage:secondaryImage:sourceStates:destinationImage:));
 
 /*! @abstract   Returns YES if the same state is used for every operation in a batch
@@ -1185,7 +1215,7 @@
  *              (and different) state to go with it. Set to YES to avoid allocating
  *              redundant state in the case when the same state is used all the time.
  *              Default: NO    */
--(BOOL)     isResultStateReusedAcrossBatch MPS_AVAILABLE_STARTING( macos(10.13.4));
+-(BOOL)     isResultStateReusedAcrossBatch MPS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), tvos(11.3));
 
 /*! @abstract   Returns YES if the filter must be run over the entire batch before its
  *              results may be considered complete
@@ -1203,7 +1233,7 @@
  *
  *              Default: NO
  */
--(BOOL)     appendBatchBarrier MPS_AVAILABLE_STARTING( macos(10.13.4));
+-(BOOL)     appendBatchBarrier MPS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), tvos(11.3));
 
 /*! @abstract   Get a suggested destination image descriptor for a source image
  *  @discussion Your application is certainly free to pass in any destinationImage
@@ -1304,7 +1334,7 @@
  *                              '------.    MPSNNGradientState                         loss estimation
  *                                      \         |                                           |
  *                                       V        V                                           V
- *              <--- result gradient <- MPSNNGradientKernel <---  input gradient <--<--<--<---'
+ *              <--- result gradient <- MPSCNNGradientKernel <---  input gradient <--<--<--<---'
  *
  *              In general operation, starting with the input image, the sequence of events is:
  *              1a)  Invoke padding policy to find result size for MPSCNNKernel.  This
@@ -1329,11 +1359,11 @@
  *              For purposes of inheritance the gradient image is the MPSCNNBinaryKernel primary image
  *              and the source image is the MPSCNNBinaryKernel secondary image. Various secondary properties
  *              such as kernel size are copies of the forward inference pass parameters of similar name
- *              are set automatically when -[MPSNNGradientKernel destinationImageDescriptorForSourceImages:sourceStates:]
+ *              are set automatically when -[MPSCNNGradientKernel destinationImageDescriptorForSourceImages:sourceStates:]
  *              is called.
  */
 
-MPS_CLASS_AVAILABLE_STARTING( macos(10.13.4))
+MPS_CLASS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), tvos(11.3))
 @interface MPSCNNGradientKernel : MPSCNNBinaryKernel
 
 /*! @abstract   Standard init with default properties per filter type
diff -ruN /Applications/Xcode93-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSCNNLoss.h /Applications/Xcode93-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSCNNLoss.h
--- /Applications/Xcode93-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSCNNLoss.h	2018-01-04 19:55:19.000000000 -0500
+++ /Applications/Xcode93-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSCNNLoss.h	2018-01-27 01:57:05.000000000 -0500
@@ -17,46 +17,132 @@
 extern "C" {
 #endif
 
+#pragma mark -
+#pragma mark MPSCNNLossDataDescriptor
+    
+/*!
+ *  @class      MPSCNNLossDataDescriptor
+ *  @dependency This depends on Metal.framework.
+ *  @discussion The MPSCNNLossDataDescriptor specifies a loss data descriptor.
+ *              The same descriptor can be used to initialize both the
+ *              labels and the optional weights data.
+ */
+MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), tvos(11.3))
+@interface MPSCNNLossDataDescriptor : NSObject <NSCopying>
+
+/*! @property   layout
+ *  @abstract   Data layout of loss data. See MPSImage.h for more information.
+ *  @discussion This parameter specifies the layout of loss data.
+ */
+@property (readonly, nonatomic) MPSDataLayout layout;
+
+/*! @property   size
+ *  @abstract   Size of loss data: (width, height, feature channels}.
+ *  @discussion This parameter specifies the size of loss data.
+ */
+@property (readonly, nonatomic) MTLSize size;
+
+/*! @property   bytesPerRow
+ *  @abstract   Row bytes of loss data.
+ *  @discussion This parameter specifies the row bytes of loss data.
+ */
+@property (readwrite, nonatomic) NSUInteger bytesPerRow;
+
+/*! @property   bytesPerImage
+ *  @abstract   Slice bytes of loss data.
+ *  @discussion This parameter specifies the slice bytes of loss data.
+ */
+@property (readwrite, nonatomic) NSUInteger bytesPerImage;
+
+/*
+ * You must use the cnnLossDataDescriptorWithDataLayout interface instead.
+ */
+-(nonnull instancetype) init NS_UNAVAILABLE;
 
+/*!
+ *  @abstract   Make a descriptor loss data. The bytesPerRow and bytesPerImage
+ *              are automatically calculated assuming a dense array. If it is
+ *              not a dense array, adjust bytesPerRow and bytesPerImage to the
+ *              right value by changing properties.
+ *  @param      data                        The per-element loss data. The data must be in floating point format.
+ *  @param      layout                      The data layout of loss data.
+ *  @param      size                        The size of loss data.
+ *  @return     A valid MPSCNNLossDataDescriptor object or nil, if failure.
+ */
++(nullable MPSCNNLossDataDescriptor*) cnnLossDataDescriptorWithData: (NSData*__nonnull) data
+                                                             layout: (MPSDataLayout) layout
+                                                               size: (MTLSize) size;
+
+@end /* MPSCNNLossDataDescriptor */
+
+    
 #pragma mark -
-#pragma mark MPSCNNLossGradientState
+#pragma mark MPSCNNLossLabels
 
 /*!
- *  @class      MPSCNNLossGradientState
+ *  @class      MPSCNNLossLabels
  *  @dependency This depends on Metal.framework.
- *  @discussion The MPSCNNLossGradientState is used to hold the per-element weights buffer
+ *  @discussion The MPSCNNLossLabels is used to hold the per-element weights buffer
  *              used by both MPSCNNLoss forward filter and MPSCNNLossGradient backward filter.
- *              The MPSCNNLoss forward filter populates the MPSCNNLossGradientState object
+ *              The MPSCNNLoss forward filter populates the MPSCNNLossLabels object
  *              and the MPSCNNLossGradient backward filter consumes the state object.
  */
-MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4))
-@interface MPSCNNLossGradientState : MPSState
+MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), tvos(11.3))
+@interface MPSCNNLossLabels : MPSState
 
 /*!
- *  Use initWithDevice:labels:labelsSize:weights:weightsSize instead.
+ *  Use one of the interfaces below instead.
  */
 -(nonnull instancetype) init NS_UNAVAILABLE;
 
 /*!
- *  @abstract   Set labels (aka targets, ground truth) and weights for the MPSCNNLossGradientState object.
+ *  @abstract   Set labels (aka targets, ground truth) for the MPSCNNLossLabels object. 
+ *  @discussion The labels and weights data are copied into internal storage. The computed loss can either be a
+ *                                      scalar value (in batch mode, a single value per image in a batch) or it
+ *                                      can be one value per feature channel. Thus, the size of the loss image
+ *                                      must either match the size of the input source image or be {1, 1, 1},
+ *                                      which results in a scalar value. In this convinience initializer, the
+ *                                      assumed size of the loss image is {1, 1, 1}.
+ *  @param      device                  Device the state resources will be created on.
+ *  @param      labelsDescriptor        Describes the labels data. This includes:
+ *                                          - The per-element labels data. The data must be in floating point format.
+ *                                          - Data layout of labels data. See MPSImage.h for more information.
+ *                                          - Size of labels data: (width, height, feature channels}.
+ *                                          - Optionally, row bytes of labels data.
+ *                                          - Optionally, slice bytes of labels data.
+ */
+-(nonnull instancetype) initWithDevice: (nonnull id<MTLDevice>)device
+                      labelsDescriptor: (MPSCNNLossDataDescriptor* _Nonnull) labelsDescriptor;
+
+/*!
+ *  @abstract   Set labels (aka targets, ground truth) and weights for the MPSCNNLossLabels object.
  *              Weights are optional.
  *  @discussion The labels and weights data are copied into internal storage.
- *  @param      device                  device the state resources will be created on.
+ *  @param      device                  Device the state resources will be created on.
  *  @param      lossImageSize           The size of the resulting loss image: { width, height, featureChannels }.
- *                                      The default value is { 1, 1, 1 }.
- *  @param      labels                  The per-element labels data. The data must be in floating point format.
- *  @param      weights                 The per-element weights data. The data must be in floating point format.
- *  @param      dataLayout              Data layout of labels and weights data. See MPSImage.h for more information.
- *  @param      dataSize                Size of labels and weights data: (width, height, feature channels}.
- *  @param      dataRowBytes            Row bytes for labels and weights.
+ *                                      The computed loss can either be a scalar value (in batch mode, a single
+ *                                      value per image in a batch) or it can be one value per feature channel.
+ *                                      Thus, the size of the loss image must either match the size of the input
+ *                                      source image or be {1, 1, 1}, which results in a scalar value.
+ *  @param      labelsDescriptor        Describes the labels data. This includes:
+ *                                          - The per-element labels data. The data must be in floating point format.
+ *                                          - Data layout of labels data. See MPSImage.h for more information.
+ *                                          - Size of labels data: (width, height, feature channels}.
+ *                                          - Optionally, row bytes of labels data.
+ *                                          - Optionally, slice bytes of labels data.
+ *  @param      weightsDescriptor       Describes the weights data. This includes:
+ *                                          - The per-element weights data. The data must be in floating point format.
+ *                                          - Data layout of weights data. See MPSImage.h for more information.
+ *                                          - Size of weights data: (width, height, feature channels}.
+ *                                          - Optionally, row bytes of weights data.
+ *                                          - Optionally, slice bytes of weights data.
+ *                                      This parameter is optional. If you are using a single weight, please use the
+ *                                      weight property of the MPSCNNLossDescriptor object.
  */
 -(nonnull instancetype) initWithDevice: (nonnull id<MTLDevice>)device
-                         lossImageSize: (MTLSize* _Nullable) lossImageSize
-                                labels: (NSData* _Nonnull) labels
-                               weights: (NSData* _Nullable) weights
-                            dataLayout: (MPSDataLayout) dataLayout
-                              dataSize: (MTLSize) dataSize
-                          dataRowBytes: (NSUInteger) dataRowBytes NS_DESIGNATED_INITIALIZER;
+                         lossImageSize: (MTLSize) lossImageSize
+                      labelsDescriptor: (MPSCNNLossDataDescriptor* _Nonnull) labelsDescriptor
+                     weightsDescriptor: (MPSCNNLossDataDescriptor* _Nullable) weightsDescriptor NS_DESIGNATED_INITIALIZER;
 
 /*!
  *  @abstract   Loss image accessor method.
@@ -70,10 +156,10 @@
  */
 -(nonnull MPSImage*) lossImage;
 
-@end /* MPSCNNLossState */
+@end /* MPSCNNLossLabels */
     
 
-typedef NSArray <MPSCNNLossGradientState*>  MPSCNNLossGradientStateBatch MPS_AVAILABLE_STARTING(macos(10.13.4));
+typedef NSArray <MPSCNNLossLabels*>  MPSCNNLossLabelsBatch MPS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), tvos(11.3));
 
 #pragma mark -
 #pragma mark MPSCNNLossDescriptor
@@ -85,12 +171,12 @@
  *              The same descriptor can be used to initialize both the
  *              MPSCNNLoss and the MPSCNNLossGradient filters.
  */
-MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4))
+MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), tvos(11.3))
 @interface MPSCNNLossDescriptor : NSObject <NSCopying>
 
 /*! @property   lossType
  *  @abstract   The type of a loss filter.
- *  @discussion This paramter specifies the type of a loss filter.
+ *  @discussion This parameter specifies the type of a loss filter.
  */
 @property (readwrite, nonatomic) MPSCNNLossType lossType;
 
@@ -180,11 +266,24 @@
 /*!
  *  @class      MPSCNNLoss
  *  @dependency This depends on Metal.framework.
- *  @discussion The MPSCNNLoss filter is only used for training. It computes the loss between the input
- *              (predictions) and target data (labels). It also computes the loss gradient.
- *
- *              The filter is created with a MPSCNNLossDescriptor describing the type of a loss filter and the
- *              type of a reduction to use for computing the overall loss.
+ *  @discussion The MPSCNNLoss filter is only used for training. This filter performs both the forward and
+ *              backward pass computations. Specifically, it computes the loss between the input (predictions)
+ *              and target data (labels) and the loss gradient. The loss value can be a 1 x 1 x 1 image containing
+ *              a scalar loss value or an image (of the same size as the input source image) with per feature
+ *              channel losses. The loss value is used to determine whether to continue the training operation or
+ *              to terminate it, once satisfactory results are achieved. The loss gradient is the first gradient
+ *              computed for the backward pass and serves as input to the next gradient filter (in the backward
+ *              direction).
+ *
+ *              The MPSCNNLoss filter is created with a MPSCNNLossDescriptor describing the type of a loss filter
+ *              and the type of a reduction to use for computing the overall loss.
+ *
+ *              The MPSCNNLoss filter takes the output of the inference pass (predictions) as input. It also
+ *              requires the target data (labels) and optionally, weights for the labels. If per-label weights
+ *              are not supplied, there is an option to use a single weight value by setting the 'weight' properly
+ *              on the MPSCNNLossDescriptor object. The labels and optional weights need to be supplied by the user
+ *              using the MPSCNNLossLabels object. The labels and weights are described via the MPSCNNLossDataDescriptor
+ *              objects, which are in turn used to initialize the MPSCNNLossLabels object.
  *
  *              If the specified reduction operation is MPSCNNReductionTypeNone, the destinationImage should be
  *              at least as large as the specified clipRect. The detinationImage will then contain per-element
@@ -193,6 +292,36 @@
  *              on the available reduction types, see MPSCNNTypes.h. Also see MPSCNNLossDescriptor for the
  *              description of optional parameters.
  *
+ *              Here is a code example:
+ *
+ *              // Setup
+ *              MPSCNNLossDataDescriptor* labelsDescriptor =
+ *                  [MPSCNNLossDataDescriptor cnnLossDataDescriptorWithData: labelsData
+ *                                                                   layout: MPSDataLayoutHeightxWidthxFeatureChannels
+ *                                                                     size: labelsDataSize];
+ *              MPSCNNLossLabels* labels = [[MPSCNNLossLabels alloc] initWithDevice: device
+ *                                                                 labelsDescriptor: labelsDescriptor];
+ *              MPSCNNLossDescriptor *lossDescriptor =
+ *                  [MPSCNNLossDescriptor cnnLossDescriptorWithType: (MPSCNNLossType)MPSCNNLossTypeMeanAbsoluteError
+ *                                                    reductionType: (MPSCNNReductionType)MPSCNNReductionTypeSum];
+ *              MPSCNNLoss* lossFilter = [[MPSCNNLoss alloc] initWithDevice: device lossDescriptor: lossDescriptor];
+ *
+ *              // Encode loss filter.
+ *              // The sourceImage is the output of a previous layer, for example, the SoftMax layer. The lossGradientsImage
+ *              // is the sourceGradient input image to the first gradient layer (in the backward direction), for example,
+ *              // the SoftMax gradient filter.
+ *              [lossFilter encodeToCommandBuffer: commandBuffer sourceImage: sourceImage
+ *                                                                    labels: labels
+ *                                                          destinationImage: lossGradientsImage];
+ *
+ *              // In order to gaurantee that the loss image data is correctly synchronized for CPU side access,
+ *              // it is the application's responsibility to call the [labels synchronizeOnCommandBuffer:]
+ *              // method before accessing the loss image data.
+ *              [labels synchronizeOnCommandBuffer:commandBuffer];
+ *              MPSImage* lossImage = [labels lossImage];
+ *
+ *
+ *
  *              For predictions (y) and labels (t), the available loss filter types are the following:
  *
  *              Mean Absolute Error loss filter. This filter measures the absolute error of the element-wise
@@ -209,7 +338,7 @@
  *                  Compute weighted losses: weighted_losses = weight(s) * losses
  *                  Compute overall loss:    loss = reduce(weighted_losses, reductionType)
  * 
- *              Softmax Cross Entropy loss filter. This loss filter is applied element-wise.
+ *              SoftMax Cross Entropy loss filter. This loss filter is applied element-wise.
  *              This loss filter combines the LogSoftMax and Negative Log Likelihood operations in a
  *              single filter. It is useful for training a classification problem with multiple classes.
  *              This loss function is computed according to the following formulas:
@@ -277,7 +406,7 @@
  *                  Compute gradient:          d/dy = 2 * (y - t)
  *                  Compute weighted gradient: weighted_gradient = weight(s) * gradient
  *
- *              Softmax Cross Entropy loss.
+ *              SoftMax Cross Entropy loss.
  *              The loss gradient is computed according to the following formulas:
  *                  First, apply the same label smoothing as in the MPSCNNLoss filter.
  *                  Compute gradient:          d/dy = y - t
@@ -322,7 +451,7 @@
  *              The number of output feature channels remains the same as the number of input feature
  *              channels.
  */
-MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4))
+MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), tvos(11.3))
 @interface MPSCNNLoss : MPSCNNKernel
 
 /*!
@@ -353,23 +482,49 @@
 /*! @abstract <NSSecureCoding> support */
 -(nullable instancetype) initWithCoder:(NSCoder * __nonnull)aDecoder device:(nonnull id <MTLDevice>) device NS_DESIGNATED_INITIALIZER;
 
+/*! @abstract   Encode a MPSCNNLoss filter and return a gradient in the destinationImage.
+ *  @discussion This filter consumes the output of a previous layer, for example, the SoftMax layer containing
+ *              predictions, and the MPSCNNLossLabels object containing the target data (labels) and optionally,
+ *              weights for the labels. The destinationImage contains the computed gradient for the loss layer.
+ *              It serves as a source gradient input image to the first gradient layer (in the backward direction),
+ *              in our example, the SoftMax gradient layer.
+ *
+ *  @param      commandBuffer       The MTLCommandBuffer on which to encode.
+ *  @param      sourceImage         The source image from the previous filter in the graph (in the inference direction).
+ *  @param      labels              The object containing the target data (labels) and optionally, weights for the labels.
+ *  @param      destinationImage    The MPSImage into which to write the gradient result.
+ */
 -(void) encodeToCommandBuffer: (nonnull id <MTLCommandBuffer>) commandBuffer
                   sourceImage: (MPSImage * __nonnull) sourceImage
-                    lossState: (MPSCNNLossGradientState * __nonnull) lossState
-             destinationImage: (MPSImage * __nonnull) destinationImage;
-
+                       labels: (MPSCNNLossLabels * __nonnull) labels
+             destinationImage: (MPSImage * __nonnull) destinationImage
+            MPS_SWIFT_NAME( encode(commandBuffer:sourceImage:labels:destinationImage:));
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
 -(MPSImage*__nonnull) encodeToCommandBuffer: (nonnull id <MTLCommandBuffer>) commandBuffer
                                 sourceImage: (MPSImage * __nonnull) sourceImage
-                                  lossState: (MPSCNNLossGradientState * __nonnull) lossState;
+                                   labels: (MPSCNNLossLabels * __nonnull) labels
+            MPS_SWIFT_NAME( encode(commandBuffer:sourceImage:labels:));
+
 
 -(void) encodeBatchToCommandBuffer: (nonnull id <MTLCommandBuffer>) commandBuffer
                       sourceImages: (MPSImageBatch * __nonnull) sourceImage
-                        lossStates: (MPSCNNLossGradientStateBatch * __nonnull) lossState
-                 destinationImages: (MPSImageBatch * __nonnull) destinationImage;
+                            labels: (MPSCNNLossLabelsBatch * __nonnull) labels
+                 destinationImages: (MPSImageBatch * __nonnull) destinationImage
+            MPS_SWIFT_NAME( encode(commandBuffer:sourceImages:labels:destinationImages:));
 
 -(MPSImageBatch*__nonnull) encodeBatchToCommandBuffer: (nonnull id <MTLCommandBuffer>) commandBuffer
                                          sourceImages: (MPSImageBatch * __nonnull) sourceImage
-                                           lossStates: (MPSCNNLossGradientStateBatch * __nonnull) lossState;
+                                               labels: (MPSCNNLossLabelsBatch * __nonnull) labels
+            MPS_SWIFT_NAME( encode(commandBuffer:sourceImages:labels:));
 
 @end /* MPSCNNLoss */
 
diff -ruN /Applications/Xcode93-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSCNNMath.h /Applications/Xcode93-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSCNNMath.h
--- /Applications/Xcode93-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSCNNMath.h	2018-01-04 19:55:19.000000000 -0500
+++ /Applications/Xcode93-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSCNNMath.h	2018-01-27 01:57:05.000000000 -0500
@@ -48,8 +48,8 @@
  *              is -FLT_MAX. The default value of maximumValue is FLT_MAX.
  *
  *              This filter also takes the following additional parameters:
- *              - primaryStrideInPixels
- *              - secondaryStrideInPixels
+ *              - primaryStrideInPixelsX, primaryStrideInPixelsY, primaryStrideInFeatureChannels
+ *              - secondaryStrideInPixelsX, secondaryStrideInPixelsY, secondaryStrideInFeatureChannels
  *              These parameters can be used to control broadcasting for the data stored in the primary and
  *              secondary source images. For example, setting all strides for the primary source image to 0
  *              will result in the primarySource image being treated as a scalar value. The only supported
@@ -60,7 +60,7 @@
  *
  *              You must use one of the sub-classes of MPSImageArithmetic.
  */
-MPS_CLASS_AVAILABLE_STARTING( macos(10.13.4))
+MPS_CLASS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), tvos(11.3))
 @interface MPSCNNArithmetic : MPSCNNBinaryKernel
 
 @property (readwrite, nonatomic) float primaryScale;
@@ -68,7 +68,7 @@
 @property (readwrite, nonatomic) float bias;
 
 /*! @property   primaryStrideInPixels
- *  @abstract   The secondarySource stride in the feature channel dimension. The only supported values are 0 or 1.
+ *  @abstract   The primarySource stride in the feature channel dimension. The only supported values are 0 or 1.
  *              The default value for each dimension is 1.
  */
 @property(readwrite, nonatomic) NSUInteger         primaryStrideInFeatureChannels;
@@ -111,7 +111,7 @@
  *              For each pixel in the primary source image (x) and each pixel in a secondary source image (y),
  *              it applies the following function: result = ((primaryScale * x) + (secondaryScale * y)) + bias.
  */
-MPS_CLASS_AVAILABLE_STARTING( macos(10.13.4))
+MPS_CLASS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), tvos(11.3))
 @interface  MPSCNNAdd : MPSCNNArithmetic
 
 /*!
@@ -134,7 +134,7 @@
  *              For each pixel in the primary source image (x) and each pixel in a secondary source image (y),
  *              it applies the following function: result = ((primaryScale * x) - (secondaryScale * y)) + bias.
  */
-MPS_CLASS_AVAILABLE_STARTING( macos(10.13.4))
+MPS_CLASS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), tvos(11.3))
 @interface  MPSCNNSubtract : MPSCNNArithmetic
 
 /*!
@@ -157,7 +157,7 @@
  *              For each pixel in the primary source image (x) and each pixel in a secondary source image (y),
  *              it applies the following function: result = ((primaryScale * x) * (secondaryScale * y)) + bias.
  */
-MPS_CLASS_AVAILABLE_STARTING( macos(10.13.4))
+MPS_CLASS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), tvos(11.3))
 @interface  MPSCNNMultiply : MPSCNNArithmetic
 
 /*!
@@ -174,13 +174,13 @@
 #pragma mark MPSCNNDivide
 
 /*!
- *  @class      MPSImageDivide
+ *  @class      MPSCNNDivide
  *  @dependency This depends on Metal.framework.
  *  @discussion Specifies the division operator.
  *              For each pixel in the primary source image (x) and each pixel in a secondary source image (y),
  *              it applies the following function: result = ((primaryScale * x) / (secondaryScale * y)) + bias.
  */
-MPS_CLASS_AVAILABLE_STARTING( macos(10.13.4))
+MPS_CLASS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), tvos(11.3))
 @interface  MPSCNNDivide : MPSCNNArithmetic
 
 /*!
@@ -193,6 +193,263 @@
 @end    /* MPSCNNDivide */
 
 
+#pragma mark -
+#pragma mark MPSCNNArithmeticGradient
+
+/*!
+ *  @class      MPSCNNArithmeticGradient
+ *  @dependency This depends on Metal.framework
+ *  @discussion The MPSCNNArithmeticGradient filter is the backward filter for the MPSCNNArithmetic
+ *              forward filter.
+ *
+ *              The forward filter takes two inputs, primary and secondary source images, and produces
+ *              a single output image. Thus, going backwards requires two separate filters (one for
+ *              the primary source image and one for the secondary source image) that take multiple
+ *              inputs and produce a single output. The secondarySourceFilter property is used to
+ *              indicate whether the filter is operating on the primary or secondary source image from
+ *              the forward pass.
+ *
+ *              All the arithmetic gradient filters require the following inputs: gradient image from
+ *              the previous layer (going backwards) and all the applicable input source images from
+ *              the forward pass.
+ *
+ *              The forward filter takes the following additional parameters:
+ *              - primaryStrideInPixelsX, primaryStrideInPixelsY, primaryStrideInFeatureChannels
+ *              - secondaryStrideInPixelsX, secondaryStrideInPixelsY, secondaryStrideInFeatureChannels
+ *              These parameters can be used in the forward filter to control broadcasting for the data
+ *              stored in the primary and secondary source images. For example, setting all strides for
+ *              the primary source image to 0 will result in the primarySource image being treated as a
+ *              single pixel. The only supported values are 0 or 1. The default value of these parameters
+ *              is 1.
+ *
+ *              The first input to the backward filter is the gradient image from the previous layer
+ *              (going backwards), so there are no broadcasting parameters for this input. For the
+ *              backward filter, the broadcasting parameters for the second input must match the
+ *              broadcasting parameters set for the same image in the forward filter.
+ *
+ *              In the backward pass, broadcasting results in a reduction operation (sum) across all of the
+ *              applicable broadcasting dimensions (rows, columns, feature channels, or any combination
+ *              thereof) to produce the destination image of the size that matches the primary/secondary
+ *              input images used in the forward pass.
+ *
+ *              In the case of no broadcasting, the following arithmetic gradient operations are copy
+ *              operations (that can be optimized away by the graph interface):
+ *              - Add (primarySource, secondarySource)
+ *              - Subtract (primarySource)
+ *
+ *              Similarly to the forward filter, this backward filter takes additional parameters:
+ *              primaryScale, secondaryScale, and bias. The default value for primaryScale and secondaryScale
+ *              is 1.0f. The default value for bias is 0.0f. This filter applies primaryScale to the primary
+ *              source image, applies the secondaryScale to the secondary source image, where appropriate,
+ *              and applies bias to the result, i.e.:
+ *              result = ((primaryScale * x) [insert operation] (secondaryScale * y)) + bias.
+ *
+ *              The subtraction gradient filter for the secondary source image requires that the primaryScale
+ *              property is set to -1.0f (for x - y, d/dy(x - y) = -1).
+ *
+ *              In the forward filter, there is support for clamping the result of the available operations,
+ *              where result = clamp(result, minimumValue, maximumValue). The clamp backward operation is
+ *              not supported in the arithmetic gradient filters. If you require this functionality, it can
+ *              be implemented by performing a clamp backward operation before calling the arithmetic gradient
+ *              filters. You would need to apply the following function on the incomping gradient input image:
+ *              f(x) = ((minimumValue < x) && (x < maximumValue)) ? 1 : 0, where x is the original result
+ *              (before clamping) of the forward arithmetic filter.
+ *
+ *              The number of output feature channels remains the same as the number of input feature
+ *              channels.
+ *
+ *              You must use one of the sub-classes of MPSImageArithmeticGradient.
+ */
+MPS_CLASS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), tvos(11.3))
+@interface MPSCNNArithmeticGradient : MPSCNNGradientKernel
+
+@property (readwrite, nonatomic) float primaryScale;
+@property (readwrite, nonatomic) float secondaryScale;
+@property (readwrite, nonatomic) float bias; /* bias is ignored in the backward pass */
+
+/*! @property   secondaryStrideInPixels
+ *  @abstract   The secondarySource stride in the feature channel dimension. The only supported values are 0 or 1.
+ *              The default value for each dimension is 1.
+ */
+@property(readwrite, nonatomic) NSUInteger      secondaryStrideInFeatureChannels;
+
+/*! @property   minimumValue
+ *  @abstract   minimumValue is to clamp the result of an arithmetic operation:
+ *              result = clamp(result, minimumValue, maximumValue).
+ *              The default value of minimumValue is -FLT_MAX.
+ */
+@property (readwrite, nonatomic) float          minimumValue;
+
+/*! @property   maximumValue
+ *  @abstract   maximumValue is used to clamp the result of an arithmetic operation:
+ *              result = clamp(result, minimumValue, maximumValue).
+ *              The default value of maximumValue is FLT_MAX.
+ */
+@property (readwrite, nonatomic) float          maximumValue;
+
+/*! @property   isSecondarySourceFilter
+ *  @abstract   The isSecondarySourceFilter property is used to indicate whether the arithmetic gradient
+ *              filter is operating on the primary or secondary source image from the forward pass.
+ *              The default value of isSecondarySourceFilter is NO.
+ */
+@property (readwrite, nonatomic) bool           isSecondarySourceFilter;
+
+/*
+ * You must use one of the sub-classes of MPSCNNArithmetic.
+ */
+-(nonnull instancetype) initWithDevice: (nonnull id <MTLDevice>) device NS_UNAVAILABLE;
+
+@end /* MPSCNNArithmetic */
+
+
+#pragma mark -
+#pragma mark MPSCNNAddGradient
+
+/*!
+ *  @class      MPSCNNAddGradient
+ *  @dependency This depends on Metal.framework.
+ *  @discussion Specifies the addition gradient operator.
+ *              This arithmetic gradient filter requires the following inputs: gradient image from
+ *              the previous layer (going backwards) and either the primary or the secondary source
+ *              image from the forward pass. You will need a separate filter for the primary and
+ *              secondary source images.
+ *
+ *              Without broadcasting, the arithmetic add gradient operation is a copy operation on
+ *              the input gradient image. It is the same operation for both the primary and secondary
+ *              source images (for x + y, d/dx(x + y) = 1, d/dy(x + y) = 1). This copy operation can
+ *              be optimized away by the graph interface.
+ *
+ *              Setting the broadcasting parameters results in a reduction operation (sum) across all
+ *              of the applicable broadcasting dimensions (rows, columns, feature channels, or any
+ *              combination thereof) to produce the destination image of the size that matches the
+ *              primary/secondary input images used in the forward pass.
+ */
+MPS_CLASS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), tvos(11.3))
+@interface  MPSCNNAddGradient : MPSCNNArithmeticGradient
+
+/*!
+ *  @abstract  Initialize the addition gradient operator.
+ *  @param     device           The device the filter will run on.
+ *  @return    A valid MPSCNNAddGradient object or nil, if failure.
+ */
+-(nonnull instancetype) initWithDevice: (nonnull id <MTLDevice>) device NS_DESIGNATED_INITIALIZER;
+
+@end    /* MPSCNNAddGradient */
+    
+    
+#pragma mark -
+#pragma mark MPSCNNSubtractGradient
+
+/*!
+ *  @class      MPSCNNSubtractGradient
+ *  @dependency This depends on Metal.framework.
+ *  @discussion Specifies the subtraction gradient operator.
+ *              This arithmetic gradient filter requires the following inputs: gradient image from
+ *              the previous layer (going backwards) and either the primary or the secondary source
+ *              image from the forward pass. You will need a separate filter for the primary and
+ *              secondary source images.
+ *
+ *              Without broadcasting, the arithmetic subtract gradient operation for the primary
+ *              source image is a copy operation on the input gradient image (for x - y, d/dx(x - y) = 1).
+ *              This copy operation can be optimized away by the graph interface.
+ *
+ *              For the secondary source image, the result is a negation of the gradient image from
+ *              the previous layer (for x - y, d/dy(x - y) = -1).
+ *
+ *              Setting the broadcasting parameters results in a reduction operation (sum) across all
+ *              of the applicable broadcasting dimensions (rows, columns, feature channels, or any
+ *              combination thereof) to produce the destination image of the size that matches the
+ *              primary/secondary input images used in the forward pass.
+ */
+MPS_CLASS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), tvos(11.3))
+@interface  MPSCNNSubtractGradient : MPSCNNArithmeticGradient
+
+/*!
+ *  @abstract  Initialize the subtraction gradient operator.
+ *  @param     device           The device the filter will run on.
+ *  @return    A valid MPSCNNSubtractGradient object or nil, if failure.
+ */
+-(nonnull instancetype) initWithDevice: (nonnull id <MTLDevice>) device NS_DESIGNATED_INITIALIZER;
+
+@end    /* MPSCNNSubtractGradient */
+
+
+#pragma mark -
+#pragma mark MPSCNNMultiplyGradient
+
+/*!
+ *  @class      MPSCNNMultiplyGradient
+ *  @dependency This depends on Metal.framework.
+ *  @discussion Specifies the multiplication gradient operator.
+ *              This arithmetic gradient filter requires the following inputs: gradient image from
+ *              the previous layer (going backwards) and either the primary or the secondary source
+ *              image from the forward pass. You will need a separate filter for the primary and
+ *              secondary source images.
+ *
+ *              Without broadcasting, the arithmetic multiply gradient operation is an element-wise
+ *              multiplication operation between the gradient image from the previous layer (going
+ *              backwards) and:
+ *              - The secondary source image from the forward pass for the primary source filter
+ *                (for x * y, d/dx(x * y) = y).
+ *              - The primary source image from the forward pass for the secondary source filter
+ *                (for x * y, d/dy(x * y) = x).
+ *
+ *              Setting the broadcasting parameters results in a reduction operation (sum) across all
+ *              of the applicable broadcasting dimensions (rows, columns, feature channels, or any
+ *              combination thereof) to produce the destination image of the size that matches the
+ *              primary/secondary input images used in the forward pass.
+ */
+MPS_CLASS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), tvos(11.3))
+@interface  MPSCNNMultiplyGradient : MPSCNNArithmeticGradient
+
+/*!
+ *  @abstract  Initialize the multiplication gradient operator.
+ *  @param     device           The device the filter will run on.
+ *  @return    A valid MPSCNNMultiplyGradient object or nil, if failure.
+ */
+-(nonnull instancetype) initWithDevice: (nonnull id <MTLDevice>) device NS_DESIGNATED_INITIALIZER;
+
+@end    /* MPSCNNMultiplyGradient */
+    
+#pragma mark -
+#pragma mark MPSCNNDivideGradient
+    
+/*!
+ *  @class      MPSCNNDivideGradient
+ *  @dependency This depends on Metal.framework.
+ *  @discussion Specifies the division gradient operator.
+ *              This arithmetic gradient filter requires the following inputs: gradient image from
+ *              the previous layer (going backwards) and the applicable primary and secondary source
+ *              images from the forward pass. You will need a separate filter for the primary and
+ *              secondary source images.
+ *
+ *              Without broadcasting, the arithmetic divide gradient operation is:
+ *                  - Primary source filter: an element-wise division operation between the gradient
+ *                    image from the previous layer (going backwards) and the secondary source image
+ *                    from the forward pass (for x / y, d/dx(x / y) = 1/y).
+ *                  - Secondary source filter: negated element-wise multiplication operation between the
+ *                    gradient image from the previous layer (going backwards) and the primary source
+ *                    image, followed by an element-wise division operation by the secondary source image,
+ *                    where each element is raised to the power of 2 (for x / y, d/dy(x / y) = -x/y^2).
+ *
+ *              Setting the broadcasting parameters results in a reduction operation (sum) across all
+ *              of the applicable broadcasting dimensions (rows, columns, feature channels, or any
+ *              combination thereof) to produce the destination image of the size that matches the
+ *              primary/secondary input images used in the forward pass.
+ */
+MPS_CLASS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), tvos(11.3))
+@interface  MPSCNNDivideGradient : MPSCNNArithmeticGradient
+
+/*!
+ *  @abstract  Initialize the division gradient operator.
+ *  @param     device           The device the filter will run on.
+ *  @return    A valid MPSCNNDivideGradient object or nil, if failure.
+ */
+-(nonnull instancetype) initWithDevice: (nonnull id <MTLDevice>) device NS_DESIGNATED_INITIALIZER;
+
+@end    /* MPSCNNDivideGradient */
+
+
 #ifdef __cplusplus
 }
 #endif
diff -ruN /Applications/Xcode93-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSCNNNeuron.h /Applications/Xcode93-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSCNNNeuron.h
--- /Applications/Xcode93-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSCNNNeuron.h	2018-01-04 19:55:19.000000000 -0500
+++ /Applications/Xcode93-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSCNNNeuron.h	2018-01-29 05:15:48.000000000 -0500
@@ -82,7 +82,7 @@
  *              https://www.tensorflow.org/api_docs/cc/class/tensorflow/ops/relu6.
  *              For default behavior, set the value of a to 1.0f and the value of b to 6.0f.
  */
-MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4))
+MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), tvos(11.3))
 @interface MPSNNNeuronDescriptor : NSObject <NSCopying>
 
 @property (readwrite, nonatomic) MPSCNNNeuronType neuronType;
@@ -176,6 +176,9 @@
  *  MPSCNNNeuronTypeELU             ///< f(x) = x >= 0 ? x : a * (exp(x) - 1)
  *  MPSCNNNeuronTypePReLU           ///< Same as ReLU except parameter a is per channel
  *  MPSCNNNeuronTypeReLUN           ///< f(x) = min((x >= 0 ? x : a * x), b)
+ *  MPSCNNNeuronTypePower           ///< f(x) = (a * x + b) ^ c
+ *  MPSCNNNeuronTypeExponential     ///< f(x) = c ^ (a * x + b)
+ *  MPSCNNNeuronTypeLogarithm       ///< f(x) = log_c(a * x + b)
  */
 MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(10.0), tvos(10.0))
 @interface  MPSCNNNeuron : MPSCNNKernel
@@ -203,7 +206,7 @@
  */
 -(nonnull instancetype) initWithDevice: (nonnull id <MTLDevice>) device
                       neuronDescriptor: (MPSNNNeuronDescriptor* _Nonnull) neuronDescriptor NS_DESIGNATED_INITIALIZER
-MPS_AVAILABLE_STARTING(macos(10.13.4));
+MPS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), tvos(11.3));
 
 /*! @abstract NSSecureCoding compatability
  *  @discussion While the standard NSSecureCoding/NSCoding method
@@ -248,11 +251,16 @@
  *  MPSCNNNeuronTypeReLUN           ///< df/dx = [ 1, if x >= 0
  *                                               [ a, if x <  0
  *                                               [ b, if x >= b
+ *  MPSCNNNeuronTypePower           ///< df/dx = a * c * (a * x + b)^(c - 1)
+ *  MPSCNNNeuronTypeExponential     ///< df/dx = [         a * exp(a * x + b), if c == -1
+ *                                               [ a * log(c) * c^(a * x + b), if c != -1
+ *  MPSCNNNeuronTypeLogarithm       ///< df/dx = [            a / (a * in + b), if c == -1
+ *                                               [ a / (log(c) * (a * in + b)), if c != -1
  *
  * The result of the above operation is multiplied with the gradient, computed
  * by the preceeding filter (going backwards).
  */
-MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4))
+MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), tvos(11.3))
 @interface MPSCNNNeuronGradient : MPSCNNGradientKernel
 
 @property (readonly, nonatomic) MPSCNNNeuronType neuronType;
@@ -583,6 +591,104 @@
 @end    /* MPSCNNNeuronReLUN */
 
 
+/*!
+ *  @class MPSCNNNeuronPower
+ *  @dependency This depends on Metal.framework.
+ *  @discussion Specifies the Power neuron filter.
+ *              For each pixel, applies the following function: f(x) = (a * x + b) ^ c.
+ *
+ *              The default value of a is 1.0f, the default value of b is 0.0f, and the
+ *              the default value of c is 1.0f.
+ */
+MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), tvos(11.3))
+@interface  MPSCNNNeuronPower : MPSCNNNeuron
+
+/*!
+ *  @abstract   Initialize a Power neuron filter.
+ *  @param      device          The device the filter will run on.
+ *  @param      a               Filter property "a". See class discussion.
+ *  @param      b               Filter property "b". See class discussion.
+ *  @param      c               Filter property "c". See class discussion.
+ *  @return     A valid MPSCNNNeuronPower object or nil, if failure.
+ */
+-(nonnull instancetype) initWithDevice: (nonnull id <MTLDevice>) device
+                                     a: (float) a
+                                     b: (float) b
+                                     c: (float) c NS_DESIGNATED_INITIALIZER;
+/*
+ * Use initWithDevice:a:b:c instead
+ */
+-(nonnull instancetype) initWithDevice: (nonnull id <MTLDevice>) device NS_UNAVAILABLE;
+
+@end    /* MPSCNNNeuronPower */
+
+
+/*!
+ *  @class MPSCNNNeuronExponential
+ *  @dependency This depends on Metal.framework.
+ *  @discussion Specifies the Exponential neuron filter.
+ *              For each pixel, applies the following function: f(x) = c ^ (a * x + b).
+ *
+ *              The default value of a is 1.0f, the default value of b is 0.0f, and the
+ *              the default value of c is -1.0f. If the value of c is set to the default
+ *              value of -1.0f, the base (c) is set to e.
+ */
+MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), tvos(11.3))
+@interface  MPSCNNNeuronExponential : MPSCNNNeuron
+
+/*!
+ *  @abstract   Initialize a Exponential neuron filter.
+ *  @param      device          The device the filter will run on.
+ *  @param      a               Filter property "a". See class discussion.
+ *  @param      b               Filter property "b". See class discussion.
+ *  @param      c               Filter property "c". See class discussion.
+ *  @return     A valid MPSCNNNeuronExponential object or nil, if failure.
+ */
+-(nonnull instancetype) initWithDevice: (nonnull id <MTLDevice>) device
+                                     a: (float) a
+                                     b: (float) b
+                                     c: (float) c NS_DESIGNATED_INITIALIZER;
+/*
+ * Use initWithDevice:a:b:c instead
+ */
+-(nonnull instancetype) initWithDevice: (nonnull id <MTLDevice>) device NS_UNAVAILABLE;
+
+@end    /* MPSCNNNeuronExponential */
+
+
+/*!
+ *  @class MPSCNNNeuronLogarithm
+ *  @dependency This depends on Metal.framework.
+ *  @discussion Specifies the Logarithm neuron filter.
+ *              For each pixel, applies the following function: f(x) = log_c(a * x + b).
+ *
+ *              The default value of a is 1.0f, the default value of b is 0.0f, and the
+ *              the default value of c is -1.0f. If the value of c is set to the default
+ *              value of -1.0f, the base (c) is set to e.
+ */
+MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), tvos(11.3))
+@interface  MPSCNNNeuronLogarithm : MPSCNNNeuron
+
+/*!
+ *  @abstract   Initialize a Logarithm neuron filter.
+ *  @param      device          The device the filter will run on.
+ *  @param      a               Filter property "a". See class discussion.
+ *  @param      b               Filter property "b". See class discussion.
+ *  @param      c               Filter property "c". See class discussion.
+ *  @return     A valid MPSCNNNeuronLogarithm object or nil, if failure.
+ */
+-(nonnull instancetype) initWithDevice: (nonnull id <MTLDevice>) device
+                                     a: (float) a
+                                     b: (float) b
+                                     c: (float) c NS_DESIGNATED_INITIALIZER;
+/*
+ * Use initWithDevice:a:b:c instead
+ */
+-(nonnull instancetype) initWithDevice: (nonnull id <MTLDevice>) device NS_UNAVAILABLE;
+
+@end    /* MPSCNNNeuronLogarithm */
+
+
 #ifdef __cplusplus
 }
 #endif
diff -ruN /Applications/Xcode93-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSCNNNeuronType.h /Applications/Xcode93-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSCNNNeuronType.h
--- /Applications/Xcode93-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSCNNNeuronType.h	2018-01-04 19:55:19.000000000 -0500
+++ /Applications/Xcode93-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSCNNNeuronType.h	2018-01-29 05:15:48.000000000 -0500
@@ -30,9 +30,9 @@
     MPSCNNNeuronTypeELU             MPS_ENUM_AVAILABLE_STARTING(macos(10.13), ios(11.0), tvos(11.0)), ///< f(x) = x >= 0 ? x : a * (exp(x) - 1)
     MPSCNNNeuronTypePReLU           MPS_ENUM_AVAILABLE_STARTING(macos(10.13), ios(11.0), tvos(11.0)), ///< Same as ReLU except parameter a is per channel
     MPSCNNNeuronTypeReLUN           MPS_ENUM_AVAILABLE_STARTING(macos(10.13), ios(11.0), tvos(11.0)), ///< f(x) = min((x >= 0 ? x : a * x), b)
-    MPSCNNNeuronTypeReserved1       MPS_ENUM_AVAILABLE_STARTING(macos(10.13), ios(11.0), tvos(11.0)), /// Reserved for future use
-    MPSCNNNeuronTypeReserved2       MPS_ENUM_AVAILABLE_STARTING(macos(10.13), ios(11.0), tvos(11.0)), /// Reserved for future use
-    MPSCNNNeuronTypeReserved3       MPS_ENUM_AVAILABLE_STARTING(macos(10.13), ios(11.0), tvos(11.0)), /// Reserved for future use
+    MPSCNNNeuronTypePower           MPS_ENUM_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), tvos(11.3)), ///< f(x) = (a * x + b) ^ c
+    MPSCNNNeuronTypeExponential     MPS_ENUM_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), tvos(11.3)), ///< f(x) = c ^ (a * x + b)
+    MPSCNNNeuronTypeLogarithm       MPS_ENUM_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), tvos(11.3)), ///< f(x) = log_c(a * x + b)
     
     // must be last
     MPSCNNNeuronTypeCount           MPS_ENUM_AVAILABLE_STARTING(macos(10.13), ios(11.0), tvos(11.0)), ///< holds the number of MPSCNNNeuronTypes
diff -ruN /Applications/Xcode93-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSCNNNormalization.h /Applications/Xcode93-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSCNNNormalization.h
--- /Applications/Xcode93-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSCNNNormalization.h	2018-01-04 19:55:19.000000000 -0500
+++ /Applications/Xcode93-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSCNNNormalization.h	2018-01-27 02:21:17.000000000 -0500
@@ -122,7 +122,7 @@
  *              For correct gradient computation all parameters must be the same as the original normalization filter.
  */
 
-MPS_CLASS_AVAILABLE_STARTING( macos(10.13.4))
+MPS_CLASS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), tvos(11.3))
 @interface MPSCNNSpatialNormalizationGradient : MPSCNNGradientKernel
 
 /*! @property   alpha
@@ -329,7 +329,7 @@
  *
  *              For correct gradient computation all parameters must be the same as the original normalization filter.
  */
-MPS_CLASS_AVAILABLE_STARTING( macos(10.13.4))
+MPS_CLASS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), tvos(11.3))
 @interface MPSCNNLocalContrastNormalizationGradient : MPSCNNGradientKernel
 
 /*! @property   alpha
@@ -513,7 +513,7 @@
  *
  *              For correct gradient computation all parameters must be the same as the original normalization filter.
  */
-MPS_CLASS_AVAILABLE_STARTING( macos(10.13.4))
+MPS_CLASS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), tvos(11.3))
 @interface MPSCNNCrossChannelNormalizationGradient : MPSCNNGradientKernel
 
 /*! @property   alpha
diff -ruN /Applications/Xcode93-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSCNNPooling.h /Applications/Xcode93-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSCNNPooling.h
--- /Applications/Xcode93-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSCNNPooling.h	2018-01-04 19:55:19.000000000 -0500
+++ /Applications/Xcode93-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSCNNPooling.h	2018-01-27 02:21:17.000000000 -0500
@@ -445,7 +445,7 @@
  *              The actual value of d out(x) / d in(y) depends on the pooling operation and these are defined in the
  *              subclasses of MPSCNNPoolingGradient.
  */
-MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4))
+MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), tvos(11.3))
 @interface  MPSCNNPoolingGradient : MPSCNNGradientKernel
 
 /*! @property   sourceSize
@@ -542,7 +542,7 @@
  *              recommended to use a temporary image of correct size (see MPSTemporaryImage) for the
  *              secondary source image parameter.
  */
-MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4))
+MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), tvos(11.3))
 @interface  MPSCNNPoolingAverageGradient : MPSCNNPoolingGradient
 
 
@@ -638,7 +638,7 @@
  *              Later we may add encode calls to MPSCNNPoolingMax that produce a state that contains the
  *              coordinates of the maximal values to be consumed by the gradient filters.
  */
-MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4))
+MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), tvos(11.3))
 @interface  MPSCNNPoolingMaxGradient : MPSCNNPoolingGradient
 
 
@@ -694,7 +694,7 @@
  *                                 {  0, otherwise,
  *              and out(x) is the L2-norm pooling value at point 'x' defined above.
  */
-MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4))
+MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), tvos(11.3))
 @interface  MPSCNNPoolingL2NormGradient : MPSCNNPoolingGradient
 
 
@@ -734,7 +734,7 @@
  *  @discussion Specifies the filter for computing the gradient of the dilated max pooling filter.
  *              For details see comments on MPSCNNPoolingMaxGradient.
  */
-MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4))
+MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), tvos(11.3))
 @interface  MPSCNNDilatedPoolingMaxGradient : MPSCNNPoolingGradient
 
 /*!
diff -ruN /Applications/Xcode93-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSCNNSoftMax.h /Applications/Xcode93-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSCNNSoftMax.h
--- /Applications/Xcode93-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSCNNSoftMax.h	2018-01-04 19:55:19.000000000 -0500
+++ /Applications/Xcode93-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSCNNSoftMax.h	2018-01-27 01:57:05.000000000 -0500
@@ -52,7 +52,7 @@
  *              The original output of corresponding softMax is the secondary source.
  *
  */
-MPS_CLASS_AVAILABLE_STARTING( macos(10.13.4))
+MPS_CLASS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), tvos(11.3))
 @interface MPSCNNSoftMaxGradient : MPSCNNGradientKernel
 
 /*!
@@ -114,7 +114,7 @@
  *              The original output of corresponding logSoftMax is the secondary source.
  *
  */
-MPS_CLASS_AVAILABLE_STARTING( macos(10.13.4))
+MPS_CLASS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), tvos(11.3))
 @interface MPSCNNLogSoftMaxGradient : MPSCNNGradientKernel
 
 /*!
diff -ruN /Applications/Xcode93-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSCNNTypes.h /Applications/Xcode93-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSCNNTypes.h
--- /Applications/Xcode93-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSCNNTypes.h	2018-01-04 19:55:19.000000000 -0500
+++ /Applications/Xcode93-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSCNNTypes.h	2018-01-29 05:15:48.000000000 -0500
@@ -23,16 +23,16 @@
 typedef NS_ENUM(uint32_t, MPSCNNLossType)
 #endif
 {
-    MPSCNNLossTypeMeanAbsoluteError             MPS_ENUM_AVAILABLE_STARTING( macos(10.13.4)) = 0,  // Mean Absolute Error
-    MPSCNNLossTypeMeanSquaredError              MPS_ENUM_AVAILABLE_STARTING( macos(10.13.4)),      // Mean Squared Error
-    MPSCNNLossTypeSoftmaxCrossEntropy           MPS_ENUM_AVAILABLE_STARTING( macos(10.13.4)),      // Softmax Cross Entropy
-    MPSCNNLossTypeSigmoidCrossEntropy           MPS_ENUM_AVAILABLE_STARTING( macos(10.13.4)),      // Sigmoid Cross Entropy
-    MPSCNNLossTypeCategoricalCrossEntropy       MPS_ENUM_AVAILABLE_STARTING( macos(10.13.4)),      // Categorical Cross Entropy
-    MPSCNNLossTypeHinge                         MPS_ENUM_AVAILABLE_STARTING( macos(10.13.4)),      // Hinge
-    MPSCNNLossTypeHuber                         MPS_ENUM_AVAILABLE_STARTING( macos(10.13.4)),      // Huber
-    MPSCNNLossTypeCosineDistance                MPS_ENUM_AVAILABLE_STARTING( macos(10.13.4)),      // Cosine Distance
-    MPSCNNLossTypeLog                           MPS_ENUM_AVAILABLE_STARTING( macos(10.13.4)),      // Log
-    MPSCNNLossTypeKullbackLeiblerDivergence     MPS_ENUM_AVAILABLE_STARTING( macos(10.13.4)),      // Kullback-Leibler Divergence
+    MPSCNNLossTypeMeanAbsoluteError             MPS_ENUM_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), tvos(11.3)) = 0,  // Mean Absolute Error
+    MPSCNNLossTypeMeanSquaredError              MPS_ENUM_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), tvos(11.3)),      // Mean Squared Error
+    MPSCNNLossTypeSoftMaxCrossEntropy           MPS_ENUM_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), tvos(11.3)),      // SoftMax Cross Entropy
+    MPSCNNLossTypeSigmoidCrossEntropy           MPS_ENUM_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), tvos(11.3)),      // Sigmoid Cross Entropy
+    MPSCNNLossTypeCategoricalCrossEntropy       MPS_ENUM_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), tvos(11.3)),      // Categorical Cross Entropy
+    MPSCNNLossTypeHinge                         MPS_ENUM_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), tvos(11.3)),      // Hinge
+    MPSCNNLossTypeHuber                         MPS_ENUM_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), tvos(11.3)),      // Huber
+    MPSCNNLossTypeCosineDistance                MPS_ENUM_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), tvos(11.3)),      // Cosine Distance
+    MPSCNNLossTypeLog                           MPS_ENUM_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), tvos(11.3)),      // Log
+    MPSCNNLossTypeKullbackLeiblerDivergence     MPS_ENUM_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), tvos(11.3)),      // Kullback-Leibler Divergence
     
     // Must be last
     MPSCNNLossTypeCount // Holds the number of MPSCNNLossTypes
@@ -54,10 +54,10 @@
 typedef NS_ENUM(int32_t, MPSCNNReductionType)
 #endif
 {
-    MPSCNNReductionTypeNone                     MPS_ENUM_AVAILABLE_STARTING( macos(10.13.4)) = 0,  // No reduction
-    MPSCNNReductionTypeSum                      MPS_ENUM_AVAILABLE_STARTING( macos(10.13.4)),      // Sum
-    MPSCNNReductionTypeMean                     MPS_ENUM_AVAILABLE_STARTING( macos(10.13.4)),      // Mean
-    MPSCNNReductionTypeSumByNonZeroWeights      MPS_ENUM_AVAILABLE_STARTING( macos(10.13.4)),      // Sum divided by the number of non-zero weights
+    MPSCNNReductionTypeNone                     MPS_ENUM_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), tvos(11.3)) = 0,  // No reduction
+    MPSCNNReductionTypeSum                      MPS_ENUM_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), tvos(11.3)),      // Sum
+    MPSCNNReductionTypeMean                     MPS_ENUM_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), tvos(11.3)),      // Mean
+    MPSCNNReductionTypeSumByNonZeroWeights      MPS_ENUM_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), tvos(11.3)),      // Sum divided by the number of non-zero weights
     
     // Must be last
     MPSCNNReductionTypeCount // Holds the number of MPSCNNReductionTypes
diff -ruN /Applications/Xcode93-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSCNNUpsampling.h /Applications/Xcode93-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSCNNUpsampling.h
--- /Applications/Xcode93-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSCNNUpsampling.h	2018-01-04 19:55:19.000000000 -0500
+++ /Applications/Xcode93-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSCNNUpsampling.h	2018-01-27 02:18:20.000000000 -0500
@@ -149,7 +149,7 @@
  *                      w = d1 + d2 + d3 + d4
  *
  */
-MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4))
+MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), tvos(11.3))
 @interface MPSCNNUpsamplingGradient : MPSCNNGradientKernel
 
 /*! @property   scaleFactorX
@@ -180,7 +180,7 @@
  *  @dependency This depends on Metal.framework.
  *  @discussion Specifies the nearest spatial downsampling filter.
  */
-MPS_CLASS_AVAILABLE_STARTING( macos(10.13.4))
+MPS_CLASS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), tvos(11.3))
 @interface MPSCNNUpsamplingNearestGradient : MPSCNNUpsamplingGradient
 
 /*!
@@ -205,7 +205,7 @@
  *  @dependency This depends on Metal.framework.
  *  @discussion Specifies the bilinear spatial downsampling filter.
  */
-MPS_CLASS_AVAILABLE_STARTING( macos(10.13.4))
+MPS_CLASS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), tvos(11.3))
 @interface MPSCNNUpsamplingBilinearGradient : MPSCNNUpsamplingGradient
 
 /*!
diff -ruN /Applications/Xcode93-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSMatrixFullyConnected.h /Applications/Xcode93-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSMatrixFullyConnected.h
--- /Applications/Xcode93-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSMatrixFullyConnected.h	2018-01-04 19:55:19.000000000 -0500
+++ /Applications/Xcode93-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSMatrixFullyConnected.h	2018-01-27 02:18:20.000000000 -0500
@@ -161,10 +161,10 @@
  *                  MIN(sourceOutputFeatureChannels, weightMatrix.columns - secondarySourceMatrixOrigin.y) elements.
  */
 -(void) encodeToCommandBuffer: (nonnull id <MTLCommandBuffer>) commandBuffer
-                  inputMatrix: (MPSMatrix const* __nonnull) inputMatrix
-                 weightMatrix: (MPSMatrix const* __nonnull) weightMatrix
-                   biasVector: (MPSVector const* __nullable) biasVector
-                 resultMatrix: (MPSMatrix* __nonnull) resultMatrix
+                  inputMatrix: (MPSMatrix * __nonnull) inputMatrix
+                 weightMatrix: (MPSMatrix * __nonnull) weightMatrix
+                   biasVector: (MPSVector * __nullable) biasVector
+                 resultMatrix: (MPSMatrix * __nonnull) resultMatrix
 MPS_SWIFT_NAME(encode(commandBuffer:inputMatrix:weightMatrix:biasVector:resultMatrix:));
 
 /*! @abstract NSSecureCoding compatability
@@ -344,9 +344,9 @@
  *                  MIN(inputMatrix.columns - sourceMatrixOrigin.y, sourceInputFeatureChannels) elements.
  */
 -(void) encodeToCommandBuffer: (nonnull id <MTLCommandBuffer>) commandBuffer
-                  inputMatrix: (MPSMatrix const* __nonnull) inputMatrix
-                   biasVector: (MPSVector const* __nullable) biasVector
-                 resultMatrix: (MPSMatrix* __nonnull) resultMatrix
+                  inputMatrix: (MPSMatrix * __nonnull) inputMatrix
+                   biasVector: (MPSVector * __nullable) biasVector
+                 resultMatrix: (MPSMatrix * __nonnull) resultMatrix
 MPS_SWIFT_NAME(encode(commandBuffer:inputMatrix:biasVector:resultMatrix:));
 
 /*! @abstract NSSecureCoding compatability
diff -ruN /Applications/Xcode93-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSMatrixSum.h /Applications/Xcode93-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSMatrixSum.h
--- /Applications/Xcode93-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSMatrixSum.h	2018-01-04 19:55:19.000000000 -0500
+++ /Applications/Xcode93-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSMatrixSum.h	2018-01-27 02:21:17.000000000 -0500
@@ -124,11 +124,11 @@
  *  @param          startIndex          The starting index into the scale and offset vectors.
  */
 -(void) encodeToCommandBuffer: (nonnull id <MTLCommandBuffer>) buffer
-               sourceMatrices: (NSArray<MPSMatrix const*>*__nonnull) sourceMatrices
+               sourceMatrices: (NSArray<MPSMatrix *>*__nonnull) sourceMatrices
                  resultMatrix: (MPSMatrix * __nonnull) resultMatrix
-                  scaleVector: (MPSVector const* __nullable) scaleVector
-                 offsetVector: (MPSVector const* __nullable) offsetVector
-                   biasVector: (MPSVector const* __nullable) biasVector
+                  scaleVector: (MPSVector * __nullable) scaleVector
+                 offsetVector: (MPSVector * __nullable) offsetVector
+                   biasVector: (MPSVector * __nullable) biasVector
                    startIndex: (NSUInteger) startIndex;
 
 /*! @abstract NSSecureCoding compatability
diff -ruN /Applications/Xcode93-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSNNGradientState.h /Applications/Xcode93-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSNNGradientState.h
--- /Applications/Xcode93-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSNNGradientState.h	2018-01-04 19:55:19.000000000 -0500
+++ /Applications/Xcode93-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSNNGradientState.h	2018-01-29 05:15:48.000000000 -0500
@@ -19,11 +19,12 @@
  *          Gradient states must be created with [MPSCNNKernel resultStateForSourceImage:sourceStates:destinationImage:]
  *          or analogous interfaces for binary and other kernel types. 
  */
-MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4))
+MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), tvos(11.3))
 @interface MPSNNGradientState : MPSState
 
 @end
 
-typedef NSArray<MPSNNGradientState *>  MPSNNGradientStateBatch;
+typedef NSArray<MPSNNGradientState *>  MPSNNGradientStateBatch
+    MPS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), tvos(11.3));
 
 #endif /* MPSNNGradientState_h */
diff -ruN /Applications/Xcode93-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSNNGraph.h /Applications/Xcode93-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSNNGraph.h
--- /Applications/Xcode93-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSNNGraph.h	2018-01-04 19:55:19.000000000 -0500
+++ /Applications/Xcode93-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSNNGraph.h	2018-01-27 01:57:05.000000000 -0500
@@ -139,7 +139,8 @@
                                            sourceImages: (NSArray<MPSImageBatch*> * __nonnull) sourceImages
                                            sourceStates: (NSArray<MPSStateBatch*> * __nullable) sourceStates
                                      intermediateImages: (NSMutableArray <MPSImageBatch*> * __nullable) intermediateImages
-                                      destinationStates: (NSMutableArray <MPSStateBatch *> * __nullable) destinationStates;
+                                      destinationStates: (NSMutableArray <MPSStateBatch *> * __nullable) destinationStates
+                                MPS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), tvos(11.3));
 
 /*! @abstract       Encode the graph to a MTLCommandBuffer
  *
diff -ruN /Applications/Xcode93-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSNNGraphNodes.h /Applications/Xcode93-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSNNGraphNodes.h
--- /Applications/Xcode93-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSNNGraphNodes.h	2018-01-04 19:55:19.000000000 -0500
+++ /Applications/Xcode93-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSNNGraphNodes.h	2018-01-27 02:18:20.000000000 -0500
@@ -170,7 +170,7 @@
 
 /*! @abstract   Set to true to cause the resource to be synchronized with the CPU
  *  @discussion Ignored on non-MacOS.   */
-@property (nonatomic, readwrite) BOOL       synchronizeResource;
+@property (nonatomic, readwrite) BOOL       synchronizeResource MPS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), tvos(11.3));
 
 @end
 
@@ -211,7 +211,7 @@
 
 /*! @abstract   Set to true to cause the resource to be synchronized with the CPU
  *  @discussion Ignored on non-MacOS.   */
-@property (nonatomic, readwrite) BOOL       synchronizeResource;
+@property (nonatomic, readwrite) BOOL       synchronizeResource MPS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), tvos(11.3));
 
 @end
 
@@ -227,11 +227,11 @@
  *              the necessary extra information like MPSNNGradientState
  *              nodes and inference filter source image nodes to the object as
  *              needed.*/
-MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4))
+MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), tvos(11.3))
 @interface MPSNNGradientStateNode : MPSNNStateNode
 @end
 
-MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(11.0), tvos(11.0))
+MPS_CLASS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), tvos(11.3))
 @interface MPSCNNConvolutionGradientStateNode : MPSNNGradientStateNode
 @end
 
@@ -284,6 +284,14 @@
  *                        of the target */
 -(MPSNNGradientFilterNode*__nonnull) gradientFilterWithSources: (NSArray<MPSNNImageNode*> * __nonnull) gradientImages;
 
+/*! @abstract Return multiple gradient versions of the filter
+ *  @discussion     MPSNNFilters that consume multiple inputs generally result in
+ *                  multiple conjugate filters for the gradient computation at
+ *                  the end of training. For example, a single concatenation operation
+ *                  that concatenates multple images will result in an array of slice
+ *                  operators that carve out subsections of the input gradient image. */
+-(NSArray <MPSNNGradientFilterNode*> * __nonnull) gradientFiltersWithSources: (NSArray<MPSNNImageNode*> * __nonnull) gradientImages;
+
 @end
 
 /*! @class MPSNNGradientFilterNode
@@ -300,7 +308,7 @@
  *              -[MPSNNFilterNode gradientFilterWithSource:] is a simple way to construct
  *              these.
  */
-MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4))
+MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), tvos(11.3))
 @interface MPSNNGradientFilterNode : MPSNNFilterNode
 
 -(MPSNNGradientFilterNode*__nonnull) gradientFilterWithSources: (MPSNNImageNode*__nonnull) sourceGradient NS_UNAVAILABLE;
@@ -343,7 +351,8 @@
  *               later on in the graph to make sure that the size of the image returned
  *               from the convolution transpose matches the size of the image passed in
  *               to this node. */
-@property (nonatomic, readonly, nullable) MPSCNNConvolutionGradientStateNode * convolutionGradientState;
+@property (nonatomic, readonly, nullable) MPSCNNConvolutionGradientStateNode * convolutionGradientState
+    MPS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), tvos(11.3));
 
 @end
 
@@ -429,7 +438,8 @@
                         inputBiasTerms: (const float * __nullable) inputBiasTerms
                        inputScaleTerms: (const float * __nullable) inputScaleTerms
                                   type: (MPSCNNBinaryConvolutionType) type
-                                 flags: (MPSCNNBinaryConvolutionFlags) flags;
+                                 flags: (MPSCNNBinaryConvolutionFlags) flags
+                MPS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), tvos(11.3));
 
 /*! @abstract   Init a node representing a MPSCNNBinaryConvolution kernel
  *  @param      sourceNode              The MPSNNImageNode representing the source MPSImage for the filter
@@ -455,7 +465,8 @@
                         inputBiasTerms: (const float * __nullable) inputBiasTerms
                        inputScaleTerms: (const float * __nullable) inputScaleTerms
                                   type: (MPSCNNBinaryConvolutionType) type
-                                 flags: (MPSCNNBinaryConvolutionFlags) flags;
+                                 flags: (MPSCNNBinaryConvolutionFlags) flags
+            MPS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), tvos(11.3));
 
 
 /*! @abstract unavailable */
@@ -520,7 +531,8 @@
                         inputBiasTerms: (const float * __nullable) inputBiasTerms
                        inputScaleTerms: (const float * __nullable) inputScaleTerms
                                   type: (MPSCNNBinaryConvolutionType) type
-                                 flags: (MPSCNNBinaryConvolutionFlags) flags;
+                                 flags: (MPSCNNBinaryConvolutionFlags) flags
+            MPS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), tvos(11.3));
 
 /*! @abstract   Init a node representing a MPSCNNBinaryFullyConnected kernel
  *  @param      sourceNode              The MPSNNImageNode representing the source MPSImage for the filter
@@ -546,7 +558,8 @@
                         inputBiasTerms: (const float * __nullable) inputBiasTerms
                        inputScaleTerms: (const float * __nullable) inputScaleTerms
                                   type: (MPSCNNBinaryConvolutionType) type
-                                 flags: (MPSCNNBinaryConvolutionFlags) flags;
+                                 flags: (MPSCNNBinaryConvolutionFlags) flags
+            MPS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), tvos(11.3));
 
 
 
@@ -568,7 +581,8 @@
  *  @return     A new MPSNNFilter node for a MPSCNNConvolutionTransposeNode kernel.  */
 +(nonnull instancetype) nodeWithSource: (MPSNNImageNode * __nonnull) sourceNode
               convolutionGradientState: (MPSCNNConvolutionGradientStateNode * __nullable) convolutionGradientState
-                               weights: (nonnull id <MPSCNNConvolutionDataSource>) weights;
+                               weights: (nonnull id <MPSCNNConvolutionDataSource>) weights
+        MPS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), tvos(11.3));
 
 /*! @abstract   Init a node representing a MPSCNNConvolutionTransposeNode kernel
  *  @param      sourceNode              The MPSNNImageNode representing the source MPSImage for the filter
@@ -584,13 +598,14 @@
  */
 -(nonnull instancetype) initWithSource: (MPSNNImageNode * __nonnull) sourceNode
               convolutionGradientState: (MPSCNNConvolutionGradientStateNode * __nullable) convolutionGradientState
-                               weights: (nonnull id <MPSCNNConvolutionDataSource>) weights;
+                               weights: (nonnull id <MPSCNNConvolutionDataSource>) weights
+        MPS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), tvos(11.3));
 
 /*! @abstract unavailable */
 @property (nonatomic, readonly, nullable) MPSCNNConvolutionGradientStateNode * convolutionGradientState NS_UNAVAILABLE;
 @end
 
-MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4))
+MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), tvos(11.3))
 @interface MPSCNNConvolutionGradientNode : MPSNNGradientFilterNode
 /*! @abstract   A node to represent the gradient calculation for convolution training.
  *  @param sourceGradient   The input gradient from the 'downstream' gradient filter. Often
@@ -930,13 +945,124 @@
 
 @end
 
+MPS_CLASS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), tvos(11.3))
+/*! @abstract   A node representing a MPSCNNNeuronPower kernel
+ *  @discussion For each pixel, applies the following function:
+ *  @code
+ *      f(x) = (a * x + b) ^ c
+ *  @endcode                */
+@interface MPSCNNNeuronPowerNode : MPSCNNNeuronNode
++(nonnull instancetype) nodeWithSource: (MPSNNImageNode * __nonnull) sourceNode
+                                     a: (float) a
+                                     b: (float) b
+                                     c: (float) c;
+
+/*! @abstract   Init a node representing a MPSCNNNeuronPower kernel
+ *  @discussion For each pixel, applies the following function:
+ *  @code
+ *      f(x) = (a * x + b) ^ c
+ *  @endcode
+ *  @param      sourceNode              The MPSNNImageNode representing the source MPSImage for the filter
+ *  @param      a                       See discussion above.
+ *  @param      b                       See discussion above.
+ *  @param      c                       See discussion above.
+ *  @return     A new MPSNNFilter node for a MPSCNNNeuronPower kernel.
+ */
+-(nonnull instancetype) initWithSource: (MPSNNImageNode * __nonnull) sourceNode
+                                     a: (float) a
+                                     b: (float) b
+                                     c: (float) c;
+
+
+/*! @abstract Create an autoreleased node with default values for parameters a, b, and c */
++(nonnull instancetype) nodeWithSource: (MPSNNImageNode * __nonnull) sourceNode;
+
+/*! @abstract Init a node with default values for parameters a, b, and c */
+-(nonnull instancetype) initWithSource: (MPSNNImageNode * __nonnull) sourceNode;
+
+@end
+
+MPS_CLASS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), tvos(11.3))
+/*! @abstract   A node representing a MPSCNNNeuronExponential kernel
+ *  @discussion For each pixel, applies the following function:
+ *  @code
+ *      f(x) = c ^ (a * x + b)
+ *  @endcode                */
+@interface MPSCNNNeuronExponentialNode : MPSCNNNeuronNode
++(nonnull instancetype) nodeWithSource: (MPSNNImageNode * __nonnull) sourceNode
+                                     a: (float) a
+                                     b: (float) b
+                                     c: (float) c;
+
+/*! @abstract   Init a node representing a MPSCNNNeuronExponential kernel
+ *  @discussion For each pixel, applies the following function:
+ *  @code
+ *      f(x) = c ^ (a * x + b)
+ *  @endcode
+ *  @param      sourceNode              The MPSNNImageNode representing the source MPSImage for the filter
+ *  @param      a                       See discussion above.
+ *  @param      b                       See discussion above.
+ *  @param      c                       See discussion above.
+ *  @return     A new MPSNNFilter node for a MPSCNNNeuronExponential kernel.
+ */
+-(nonnull instancetype) initWithSource: (MPSNNImageNode * __nonnull) sourceNode
+                                     a: (float) a
+                                     b: (float) b
+                                     c: (float) c;
+
+
+/*! @abstract Create an autoreleased node with default values for parameters a, b, and c */
++(nonnull instancetype) nodeWithSource: (MPSNNImageNode * __nonnull) sourceNode;
+
+/*! @abstract Init a node with default values for parameters a, b, and c */
+-(nonnull instancetype) initWithSource: (MPSNNImageNode * __nonnull) sourceNode;
+
+@end
+
+MPS_CLASS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), tvos(11.3))
+/*! @abstract   A node representing a MPSCNNNeuronLogarithm kernel
+ *  @discussion For each pixel, applies the following function:
+ *  @code
+ *      f(x) = log_c(a * x + b)
+ *  @endcode                */
+@interface MPSCNNNeuronLogarithmNode : MPSCNNNeuronNode
++(nonnull instancetype) nodeWithSource: (MPSNNImageNode * __nonnull) sourceNode
+                                     a: (float) a
+                                     b: (float) b
+                                     c: (float) c;
+
+/*! @abstract   Init a node representing a MPSCNNNeuronLogarithm kernel
+ *  @discussion For each pixel, applies the following function:
+ *  @code
+ *      f(x) = log_c(a * x + b)
+ *  @endcode
+ *  @param      sourceNode              The MPSNNImageNode representing the source MPSImage for the filter
+ *  @param      a                       See discussion above.
+ *  @param      b                       See discussion above.
+ *  @param      c                       See discussion above.
+ *  @return     A new MPSNNFilter node for a MPSCNNNeuronLogarithm kernel.
+ */
+-(nonnull instancetype) initWithSource: (MPSNNImageNode * __nonnull) sourceNode
+                                     a: (float) a
+                                     b: (float) b
+                                     c: (float) c;
+
+
+/*! @abstract Create an autoreleased node with default values for parameters a, b, and c */
++(nonnull instancetype) nodeWithSource: (MPSNNImageNode * __nonnull) sourceNode;
+
+/*! @abstract Init a node with default values for parameters a, b, and c */
+-(nonnull instancetype) initWithSource: (MPSNNImageNode * __nonnull) sourceNode;
+
+@end
+
 #pragma mark -
 #pragma mark Neuron Gradient Nodes
 
 /*! @abstract A node representing a MPSCNNNeuronGradient
  *  @discussion We use one generic neuron gradient node
  *              instead of having dozens of subclasses. */
-MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4))
+MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), tvos(11.3))
 @interface MPSCNNNeuronGradientNode : MPSNNGradientFilterNode
 
 /*! @abstract create a new neuron gradient node
@@ -1112,7 +1238,7 @@
 
 @end
 
-MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4))
+MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), tvos(11.3))
 @interface MPSCNNPoolingGradientNode : MPSNNGradientFilterNode
 /*! @abstract make a pooling gradient node
  *  @discussion  It would be much easier to use [inferencePoolingNode gradientNodeForSourceGradient:] instead.
@@ -1159,19 +1285,19 @@
 
 @end
 
-MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4))
+MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), tvos(11.3))
 @interface MPSCNNPoolingMaxGradientNode : MPSCNNPoolingGradientNode
 @end
 
-MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4))
+MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), tvos(11.3))
 @interface MPSCNNPoolingAverageGradientNode : MPSCNNPoolingGradientNode
 @end
 
-MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4))
+MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), tvos(11.3))
 @interface MPSCNNPoolingL2NormGradientNode : MPSCNNPoolingGradientNode
 @end
 
-MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4))
+MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), tvos(11.3))
 @interface MPSCNNDilatedPoolingMaxGradientNode : MPSCNNPoolingGradientNode
 /*! @abstract make a pooling gradient node
  *  @discussion  It would be much easier to use [inferencePoolingNode gradientNodeForSourceGradient:] instead.
@@ -1225,9 +1351,20 @@
 /*! @abstract virtual base class for CNN normalization nodes */
 @interface MPSCNNNormalizationNode : MPSNNFilterNode
 
-@property (readwrite, nonatomic) float       alpha;
-@property (readwrite, nonatomic) float       beta;
-@property (readwrite, nonatomic) float       delta;
+/*! @property   alpha
+ *  @abstract   The value of alpha.  Default is 1.0. Must be non-negative.
+ */
+@property (readwrite, nonatomic) float   alpha  MPS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), tvos(11.3));
+
+/*! @property   beta
+ *  @abstract   The value of beta.  Default is 5.0
+ */
+@property (readwrite, nonatomic) float   beta   MPS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), tvos(11.3));
+
+/*! @property   delta
+ *  @abstract   The value of delta.  Default is 1.0
+ */
+@property (readwrite, nonatomic) float   delta  MPS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), tvos(11.3));
 
 +(nonnull instancetype) nodeWithSource: (MPSNNImageNode * __nonnull) sourceNode;
 -(nonnull instancetype) initWithSource: (MPSNNImageNode * __nonnull) sourceNode NS_DESIGNATED_INITIALIZER;
@@ -1261,24 +1398,9 @@
                             kernelSize: (NSUInteger) kernelSize NS_DESIGNATED_INITIALIZER;
 -(nonnull instancetype) initWithSource: (MPSNNImageNode * __nonnull) sourceNode NS_DESIGNATED_INITIALIZER;
 
-/*! @property   alpha
- *  @abstract   The value of alpha.  Default is 1.0. Must be non-negative.
- */
-@property (readwrite, nonatomic) float   alpha  MPS_AVAILABLE_STARTING(macos(10.13.4));
-
-/*! @property   beta
- *  @abstract   The value of beta.  Default is 5.0
- */
-@property (readwrite, nonatomic) float   beta   MPS_AVAILABLE_STARTING(macos(10.13.4));
-
-/*! @property   delta
- *  @abstract   The value of delta.  Default is 1.0
- */
-@property (readwrite, nonatomic) float   delta  MPS_AVAILABLE_STARTING(macos(10.13.4));
-
 @end
 
-MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4))
+MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), tvos(11.3))
 @interface MPSCNNSpatialNormalizationGradientNode : MPSNNGradientFilterNode
 
 @property (readwrite, nonatomic) NSUInteger  kernelWidth;
@@ -1348,7 +1470,7 @@
 
 @end
 
-MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4))
+MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), tvos(11.3))
 @interface MPSCNNLocalContrastNormalizationGradientNode : MPSNNGradientFilterNode
 +(nonnull instancetype) nodeWithSourceGradient: (MPSNNImageNode*__nonnull) sourceGradient
                                    sourceImage: (MPSNNImageNode*__nonnull) sourceImage
@@ -1433,7 +1555,7 @@
 -(nonnull instancetype) initWithSource: (MPSNNImageNode * __nonnull) sourceNode NS_DESIGNATED_INITIALIZER;
 @end
 
-MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4))
+MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), tvos(11.3))
 @interface MPSCNNCrossChannelNormalizationGradientNode : MPSNNGradientFilterNode
 +(nonnull instancetype) nodeWithSourceGradient: (MPSNNImageNode*__nonnull) sourceGradient
                                    sourceImage: (MPSNNImageNode*__nonnull) sourceImage
@@ -1449,9 +1571,33 @@
 
 @end
 
+@protocol MPSCNNInstanceNormalizationDataSource;
+
+MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), tvos(11.3))
+@interface MPSCNNInstanceNormalizationNode : MPSNNFilterNode
+
++(nonnull instancetype) nodeWithSource: (MPSNNImageNode * __nonnull) source
+                            dataSource: (nonnull id <MPSCNNInstanceNormalizationDataSource>) dataSource;
+
+-(nonnull instancetype) initWithSource: (MPSNNImageNode * __nonnull) source
+                            dataSource: (nonnull id <MPSCNNInstanceNormalizationDataSource>) dataSource;
+@end
+
+MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), tvos(11.3))
+@interface MPSCNNInstanceNormalizationGradientNode : MPSNNGradientFilterNode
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
 
-MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4))
+MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), tvos(11.3))
 @interface MPSCNNBatchNormalizationNode : MPSNNFilterNode
 
 +(nonnull instancetype) nodeWithSource: (MPSNNImageNode * __nonnull) source
@@ -1576,7 +1722,7 @@
 #pragma mark -
 #pragma mark Dropout
 
-MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4))
+MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), tvos(11.3))
 @interface MPSCNNDropoutNode : MPSNNFilterNode
 +(nonnull instancetype) nodeWithSource: (MPSNNImageNode * __nonnull) source;
 -(nonnull instancetype) initWithSource: (MPSNNImageNode * __nonnull) source;
@@ -1603,7 +1749,7 @@
 
 @end
 
-MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4))
+MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), tvos(11.3))
 @interface MPSCNNDropoutGradientNode : MPSNNGradientFilterNode
 /*! @abstract create a new dropout gradient node
  *  @discussion See also -[MPSCNNNeuronNode gradientFilterNodeWithSources:]
@@ -1636,19 +1782,19 @@
 
 @class MPSCNNLossDescriptor;
 
-/*! @class MPSNNLossStateNode
+/*! @class MPSNNLabelsNode
  *  @discussion  The labels and weights for each MPSImage are passed in
- *               separately to the graph in a MPSNNLossState object. If
+ *               separately to the graph in a MPSNNLabels object. If
  *               the batch interface is used then there will be a
  *               MPSStateBatch of these of the same size as the MPSImageBatch
- *               that holds the images.  The MPSNNLossStateNode is a place
- *               holder in the graph for these nodes. The MPSNNLossState node
+ *               that holds the images.  The MPSNNLabelsNode is a place
+ *               holder in the graph for these nodes. The MPSNNLabels node
  *               is taken as an input to the Loss node*/
-MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4))
-@interface MPSNNLossStateNode : MPSNNStateNode
+MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), tvos(11.3))
+@interface MPSNNLabelsNode : MPSNNStateNode
 @end
 
-MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4))
+MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), tvos(11.3))
 /*! @class MPSCNNLossNode
  *  @discussion  This node calculates loss information during training
  *               typically immediately after the inference portion
@@ -1656,18 +1802,19 @@
  *               of the loss operations is typically the first gradient
  *               image to be comsumed by the gradient passes that work
  *               their way back up the graph. In addition, the node will
- *               update the loss image in the MPSNNLossState with the
+ *               update the loss image in the MPSNNLabels with the
  *               desired estimate of correctness. */
 @interface MPSCNNLossNode : MPSNNFilterNode
 
 +(nonnull instancetype) nodeWithSource: (MPSNNImageNode * __nonnull) source
-                             lossState: (MPSNNLossStateNode * __nonnull) lossInfo
                         lossDescriptor: (MPSCNNLossDescriptor * __nonnull) descriptor;
 
 -(nonnull instancetype) initWithSource: (MPSNNImageNode * __nonnull) source
-                             lossState: (MPSNNLossStateNode * __nonnull) lossInfo
                         lossDescriptor: (MPSCNNLossDescriptor * __nonnull) descriptor;
 
+/*! @abstract Get the input node for labes and weights, for example to set the handle */
+@property (nonnull, readonly, retain, nonatomic) MPSNNLabelsNode * inputLabels;
+
 /*! @abstract The loss filter is its own gradient filter and doesn't provide a corresponding gradient node.
  *  @discussion The image returned by the loss filter is the gradient image to be consumed by
  *              the gradient filters corresponding to preceeding inference nodes.   */
@@ -1747,6 +1894,36 @@
 
 @end
 
+MPS_CLASS_AVAILABLE_STARTING( macos(10.13.4))
+/*! @class MPSNNConcatenationGradientNode
+ *  @abstract  A MPSNNSlice filter that operates as the conjugate computation for concatentation operators during training
+ *  @discussion As concatenation is formally just a copy and not a computation, there isn't a lot of arithmetic for
+ *              the slice operator to do, but we still need to extract out the relevant portion
+ *              of the gradient of the input signal that went into the corresponding concatenation
+ *              destination image. */
+@interface MPSNNConcatenationGradientNode : MPSNNGradientFilterNode
+
+/*! @abstract       create a MPSNNConcatenationGradientNode
+ *  @discussion     Generally you should use [MPSNNConcatenationNode gradientFiltersWithSources:] instead.
+ *  @param          gradientSourceNode  The gradient image functioning as input for the operator
+ *  @param          sourceImage         The particular input image to the concatentation, if any, that the slice corresponds with
+ *  @param          gradientState       The gradient state produced by the concatenation filter, consumed by this filter */
++(nonnull instancetype) nodeWithSourceGradient: (MPSNNImageNode * __nonnull) gradientSourceNode
+                                   sourceImage: (MPSNNImageNode*__nonnull) sourceImage
+                                 gradientState: (MPSNNGradientStateNode*__nonnull) gradientState;
+
+/*! @abstract       Init a MPSNNConcatenationGradientNode
+ *  @discussion     Generally you should use [MPSNNConcatenationNode gradientFiltersWithSources:] instead.
+ *  @param          gradientSourceNode  The gradient image functioning as input for the operator
+ *  @param          sourceImage         The particular input image to the concatentation, if any, that the slice corresponds with
+ *  @param          gradientState       The gradient state produced by the concatenation filter, consumed by this filter */
+-(nonnull instancetype) initWithSourceGradient: (MPSNNImageNode * __nonnull) gradientSourceNode
+                                   sourceImage: (MPSNNImageNode*__nonnull) sourceImage
+                                 gradientState: (MPSNNGradientStateNode*__nonnull) gradientState;
+
+@end
+
+
 MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(11.0), tvos(11.0))
 /*! Node representing a MPSCNNSoftMax kernel */
 @interface MPSCNNSoftMaxNode : MPSNNFilterNode
@@ -1764,7 +1941,7 @@
 
 @end
 
-MPS_CLASS_AVAILABLE_STARTING( macos(10.13.4))
+MPS_CLASS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), tvos(11.3))
 /*! Node representing a MPSCNNSoftMaxGradient kernel */
 @interface MPSCNNSoftMaxGradientNode : MPSNNGradientFilterNode
 +(nonnull instancetype) nodeWithSourceGradient: (MPSNNImageNode*__nonnull) sourceGradient
@@ -1794,7 +1971,7 @@
 
 @end
 
-MPS_CLASS_AVAILABLE_STARTING( macos(10.13.4))
+MPS_CLASS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), tvos(11.3))
 /*! Node representing a MPSCNNLogSoftMaxGradient kernel */
 @interface MPSCNNLogSoftMaxGradientNode : MPSNNGradientFilterNode
 +(nonnull instancetype) nodeWithSourceGradient: (MPSNNImageNode*__nonnull) sourceGradient
@@ -1863,7 +2040,7 @@
 
 @end
 
-MPS_CLASS_AVAILABLE_STARTING( macos(10.13.4))
+MPS_CLASS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), tvos(11.3))
 /*! Node representing a MPSCNNUpsamplingNearest kernel */
 @interface MPSCNNUpsamplingNearestGradientNode : MPSNNGradientFilterNode
 
@@ -1901,7 +2078,7 @@
 
 @end
 
-MPS_CLASS_AVAILABLE_STARTING( macos(10.13.4))
+MPS_CLASS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), tvos(11.3))
 /*! Node representing a MPSCNNUpsamplingBilinear kernel */
 @interface MPSCNNUpsamplingBilinearGradientNode : MPSNNGradientFilterNode
 
diff -ruN /Applications/Xcode93-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSNNReduce.h /Applications/Xcode93-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSNNReduce.h
--- /Applications/Xcode93-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSNNReduce.h	2018-01-04 19:55:19.000000000 -0500
+++ /Applications/Xcode93-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSNNReduce.h	2018-01-27 02:21:17.000000000 -0500
@@ -33,7 +33,7 @@
  *                   - Reduce column sum
  *                   - Reduce feature channels sum
  */
-MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4))
+MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), tvos(11.3))
 @interface  MPSNNReduceUnary : MPSCNNKernel
 
 /*! @property   clipRectSource
@@ -58,7 +58,7 @@
  *  @class      MPSNNReduceRowMin
  *  @discussion The MPSNNReduceRowMin performs a reduction operation returning the mininmum value for each row of an image
  */
-MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4))
+MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), tvos(11.3))
 @interface  MPSNNReduceRowMin : MPSNNReduceUnary
 
 /*!
@@ -76,7 +76,7 @@
  *  @class      MPSNNReduceColumnMin
  *  @discussion The MPSNNReduceColumnMin performs a reduction operation returning the mininmum value for each column of an image
  */
-MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4))
+MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), tvos(11.3))
 @interface  MPSNNReduceColumnMin : MPSNNReduceUnary
 
 /*!
@@ -93,7 +93,7 @@
  *  @class      MPSNNReduceFeatureChannelsMin
  *  @discussion The MPSNNReduceFeatureChannelsMin performs a reduction operation returning the mininmum value for feature channels of an image
  */
-MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4))
+MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), tvos(11.3))
 @interface  MPSNNReduceFeatureChannelsMin : MPSNNReduceUnary
 
 /*!
@@ -111,7 +111,7 @@
  *  @class      MPSNNReduceRowMax
  *  @discussion The MPSNNReduceRowMax performs a reduction operation returning the maximum value for each row of an image
  */
-MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4))
+MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), tvos(11.3))
 @interface  MPSNNReduceRowMax : MPSNNReduceUnary
 
 /*!
@@ -128,7 +128,7 @@
  *  @class      MPSNNReduceColumnMax
  *  @discussion The MPSNNReduceColumnMax performs a reduction operation returning the maximum value for each column of an image
  */
-MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4))
+MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), tvos(11.3))
 @interface  MPSNNReduceColumnMax : MPSNNReduceUnary
 
 /*!
@@ -145,7 +145,7 @@
  *  @class      MPSNNReduceFeatureChannelsMax
  *  @discussion The MPSNNReduceFeatureChannelsMax performs a reduction operation returning the maxinmum value for feature channels of an image
  */
-MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4))
+MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), tvos(11.3))
 @interface  MPSNNReduceFeatureChannelsMax : MPSNNReduceUnary
 
 /*!
@@ -163,7 +163,7 @@
  *  @class      MPSNNReduceRowMean
  *  @discussion The MPSNNReduceRowMean performs a reduction operation returning the mean value for each row of an image
  */
-MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4))
+MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), tvos(11.3))
 @interface  MPSNNReduceRowMean : MPSNNReduceUnary
 
 /*!
@@ -180,7 +180,7 @@
  *  @class      MPSNNReduceColumnMean
  *  @discussion The MPSNNReduceColumnMean performs a reduction operation returning the mean value for each column of an image
  */
-MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4))
+MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), tvos(11.3))
 @interface  MPSNNReduceColumnMean : MPSNNReduceUnary
 
 /*!
@@ -197,7 +197,7 @@
  *  @class      MPSNNReduceFeatureChannelsMean
  *  @discussion The MPSNNReduceFeatureChannelsMean performs a reduction operation returning the mean value for each column of an image
  */
-MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4))
+MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), tvos(11.3))
 @interface  MPSNNReduceFeatureChannelsMean : MPSNNReduceUnary
 
 /*!
@@ -214,7 +214,7 @@
  *  @class      MPSNNReduceRowSum
  *  @discussion The MPSNNReduceRowSum performs a reduction operation returning the sum for each row of an image
  */
-MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4))
+MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), tvos(11.3))
 @interface  MPSNNReduceRowSum : MPSNNReduceUnary
 
 /*!
@@ -231,7 +231,7 @@
  *  @class      MPSNNReduceColumnSum
  *  @discussion The MPSNNReduceColumnSum performs a reduction operation returning the sum for each column of an image
  */
-MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4))
+MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), tvos(11.3))
 @interface  MPSNNReduceColumnSum : MPSNNReduceUnary
 
 /*!
@@ -249,7 +249,7 @@
  *  @class      MPSNNReduceFeatureChannelsSum
  *  @discussion The MPSNNReduceFeatureChannelsSum performs a reduction operation returning the sum for each column of an image
  */
-MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4))
+MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), tvos(11.3))
 @interface  MPSNNReduceFeatureChannelsSum : MPSNNReduceUnary
 
 /*! @property   weight
@@ -279,7 +279,7 @@
  *              The reduction operations supported are:
  *                   - Reduce feature channels mean
  */
-MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4))
+MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), tvos(11.3))
 @interface  MPSNNReduceBinary : MPSCNNBinaryKernel
 
 /*!
@@ -316,7 +316,7 @@
 @end  /* MPSNNReduceBinary */
 
 
-MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4))
+MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), tvos(11.3))
 @interface  MPSNNReduceFeatureChannelsAndWeightsMean : MPSNNReduceBinary
 
 /*!
@@ -328,7 +328,7 @@
 
 @end  /* MPSNNReduceFeatureChannelsAndWeightsMean */
 
-MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4))
+MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), tvos(11.3))
 @interface  MPSNNReduceFeatureChannelsAndWeightsSum : MPSNNReduceBinary
 
 /*!
diff -ruN /Applications/Xcode93-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSNNReshape.h /Applications/Xcode93-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSNNReshape.h
--- /Applications/Xcode93-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSNNReshape.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode93-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSNNReshape.h	2018-01-29 05:15:48.000000000 -0500
@@ -0,0 +1,48 @@
+//
+//  MPSNNReshape.h
+//  MPSNeuralNetwork
+//
+//  Created by Aaftab Munshi on 12/11/17.
+//  Copyright © 2017 Apple. All rights reserved.
+//
+
+#ifndef MPSNNReshape_h
+#define MPSNNReshape_h
+
+#include <MPSNeuralNetwork/MPSCNNKernel.h>
+
+#ifdef __cplusplus
+extern "C" {
+#endif
+
+/*
+ *  @class      MPSNNReshape
+ *  @dependency This depends on Metal.framework
+ *  @abstract   Describes a reshape operation
+ *  @discussion This functions copies data from source MPSImage intot the new shape in the destination MPSImage
+ *
+ */
+
+MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), tvos(11.3))
+@interface MPSNNReshape : MPSCNNKernel
+
+/*!
+ *  @abstract Initialize a MPSNNReshape kernel
+ *  @param    device    The device the filter will run on
+ *  @return   A valid MPSNNReshape object or nil, if failure.
+ */
+-(nonnull instancetype) initWithDevice: (nonnull id <MTLDevice>) device     NS_DESIGNATED_INITIALIZER;
+
+
+-(nullable instancetype) initWithCoder:(NSCoder * __nonnull)aDecoder
+                                device:(__nonnull id<MTLDevice>)device    NS_DESIGNATED_INITIALIZER;
+
+@end  /* MPSNNReshape_h */
+
+
+#ifdef __cplusplus
+}
+#endif
+
+#endif /* MPSNNReshape_h */
+
diff -ruN /Applications/Xcode93-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSNNSlice.h /Applications/Xcode93-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSNNSlice.h
--- /Applications/Xcode93-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSNNSlice.h	2018-01-04 19:55:19.000000000 -0500
+++ /Applications/Xcode93-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSNNSlice.h	2018-01-29 05:15:48.000000000 -0500
@@ -34,17 +34,9 @@
  *                   https://www.tensorflow.org/api_docs/python/tf/slice
  */
 
-MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4))
+MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), tvos(11.3))
 @interface MPSNNSlice : MPSCNNKernel
 
-/*! @property   featureChannelsInSlice
- *  @abstract   The number of channels in the slice
- *  @discussion The numbers of channels in the slice that are read from source MPSImage and copied to the destination MPSImage
- *              If featureChannelsInSlice is 0, the number of feature channels copied will be the number of feature channels
- *              in the source MPSImage - source feature channel offset.  The default is 0.
- */
-@property (readwrite, nonatomic) NSUInteger     featureChannelsInSlice;
-
 /*!
  *  @abstract Initialize a MPSNNSlice kernel
  *  @param    device            The device the filter will run on
diff -ruN /Applications/Xcode93-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSNeuralNetwork.h /Applications/Xcode93-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSNeuralNetwork.h
--- /Applications/Xcode93-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSNeuralNetwork.h	2018-01-04 19:55:19.000000000 -0500
+++ /Applications/Xcode93-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSNeuralNetwork.h	2018-01-29 05:15:48.000000000 -0500
@@ -20,6 +20,7 @@
 #import <MPSNeuralNetwork/MPSRNNLayer.h>
 #import <MPSNeuralNetwork/MPSMatrixLayer.h>
 #import <MPSNeuralNetwork/MPSNNReduce.h>
+#import <MPSNeuralNetwork/MPSNNReshape.h>
 #import <MPSNeuralNetwork/MPSNNSlice.h>
 
 #import <MPSNeuralNetwork/MPSNNGraph.h>
diff -ruN /Applications/Xcode93-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSNeuralNetworkTypes.h /Applications/Xcode93-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSNeuralNetworkTypes.h
--- /Applications/Xcode93-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSNeuralNetworkTypes.h	2018-01-04 19:55:19.000000000 -0500
+++ /Applications/Xcode93-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSNeuralNetworkTypes.h	2018-01-27 02:21:17.000000000 -0500
@@ -111,10 +111,10 @@
 #endif
 {
     /*! Set accumulator type to half precision float. */
-    MPSNNConvolutionAccumulatorPrecisionOptionHalf        MPS_ENUM_AVAILABLE_STARTING( macos(10.13), ios(10.0), tvos(10.0)) MPS_SWIFT_NAME(none) = 0U,
+    MPSNNConvolutionAccumulatorPrecisionOptionHalf        MPS_ENUM_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), tvos(11.3)) MPS_SWIFT_NAME(none) = 0U,
         
     /*! Set accumulator type to single precision float. */
-    MPSNNConvolutionAccumulatorPrecisionOptionFloat        MPS_ENUM_AVAILABLE_STARTING( macos(10.13), ios(10.0), tvos(10.0))  = 1U << 1,
+    MPSNNConvolutionAccumulatorPrecisionOptionFloat        MPS_ENUM_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), tvos(11.3))  = 1U << 1,
         
 };
 
@@ -374,7 +374,7 @@
                                                             suggestedDescriptor: (MPSImageDescriptor * __nonnull) inDescriptor;
 
     /*! @abstract   Make a "inverted" padding policy suitable for a training gradient pass.  */
-    -(instancetype __nullable) inverse;
+    -(instancetype __nullable) inverse MPS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), tvos(11.3));
 
 @end
 
@@ -421,10 +421,10 @@
  *                       }
  *                  @endcode
  */
-+ (instancetype __nonnull) paddingForTensorflowAveragePooling;  // same size centering mode
++ (instancetype __nonnull) paddingForTensorflowAveragePooling MPS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), tvos(11.3));  // same size centering mode
 
 /*! @abstract Typical pooling padding policy for valid only mode */
-+ (instancetype __nonnull) paddingForTensorflowAveragePoolingValidOnly  MPS_AVAILABLE_STARTING( macos(10.13.4));
++ (instancetype __nonnull) paddingForTensorflowAveragePoolingValidOnly  MPS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), tvos(11.3));
 
 /*! @abstract  Human readable description of what the padding policy does */
 -(NSString * __nonnull) label;

```