#MPSNeuralNetwork.framework
https://github.com/xamarin/xamarin-macios/issues/3553

``` diff
diff -ruN /Applications/Xcode93-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSCNNBatchNormalization.h /Applications/Xcode93-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSCNNBatchNormalization.h
--- /Applications/Xcode93-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSCNNBatchNormalization.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode93-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSCNNBatchNormalization.h	2018-01-29 05:15:48.000000000 -0500
@@ -0,0 +1,591 @@
+//
+//  MPSCNNBatchNormalization.h
+//  MPS
+//
+//  Created by Justin Voo on 10/23/17.
+//  Copyright © 2017 Apple. All rights reserved.
+//
+
+#ifndef MPSCNNBatchNormalization_h
+#define MPSCNNBatchNormalization_h
+
+#include <MPSNeuralNetwork/MPSCNNKernel.h>
+#include <MPSCore/MPSState.h>
+
+#ifdef __cplusplus
+extern "C" {
+#endif // __cplusplus
+    
+@class MPSNNFilterNode;
+@class MPSState;
+    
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
+/*! @protocol   MPSCNNBatchNormalizationDataSource
+ *  @abstract   The MPSCNNBatchNormalizationDataSource protocol declares the methods that an
+ *              instance of MPSCNNBatchNormalizationState uses to initialize the
+ *              scale factors, bias terms, and batch statistics.
+ */
+MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), tvos(11.3))
+@protocol MPSCNNBatchNormalizationDataSource <NSObject>
+
+@required
+    
+    /*! @abstract   Returns the number of feature channels within images to be normalized
+     *              using the supplied parameters.
+     */
+    -(NSUInteger) numberOfFeatureChannels;
+    
+    /*! @abstract   Returns a pointer to the scale factors for the batch normalization.
+     */
+    -(float * __nullable) gamma;
+ 
+    /*! @abstract   Returns a pointer to the bias terms for the batch normalization.
+     *              If NULL then no bias is to be applied.
+     */
+    -(float * __nullable) beta;
+
+    /*! @abstract   Returns a pointer to batch mean values with which to initialize
+     *              the state for a subsequent batch normalization.
+     */
+    -(float * __nullable) mean;
+    
+    /*! @abstract   Returns a pointer to batch variance values with which to initialize
+     *              the state for a subsequent batch normalization.
+     */
+    -(float * __nullable) variance;
+
+    /*! @abstract   Alerts the data source that the data will be needed soon
+     *  @discussion Each load alert will be balanced by a purge later, when MPS
+     *              no longer needs the data from this object.
+     *              Load will always be called atleast once after initial construction
+     *              or each purge of the object before anything else is called.
+     *  @return     Returns YES on success.  If NO is returned, expect MPS
+     *              object construction to fail.
+     */
+    -(BOOL) load;
+    
+    /*! @abstract   Alerts the data source that the data is no longer needed
+     *  @discussion Each load alert will be balanced by a purge later, when MPS
+     *              no longer needs the data from this object.
+     */
+    -(void) purge;
+   
+@optional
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
+     */
+    -(MPSCNNBatchNormalizationState * __nonnull) updateGammaAndBetaWithCommandBuffer: (nullable id<MTLCommandBuffer>) commandBuffer
+                                                             batchNormalizationState: (MPSCNNBatchNormalizationState* __nonnull) batchNormalizationState;
+    
+    /*! @abstract       An optional tiny number to use to maintain numerical stability.
+     *  @discussion     output_image = (input_image - mean[c]) * gamma[c] / sqrt(variance[c] + epsilon) + beta[c];
+     *                  Defalt value if method unavailable: FLT_MIN   */
+    -(float) epsilon;
+    
+    /*! @abstract       NSSecureCoding compatibility.
+     */
+    - (void)encodeWithCoder:(NSCoder * __nonnull)aCoder;
+    
+    /*! @abstract       NSSecureCoding compatibility.
+     */
+    - (nullable instancetype)initWithCoder:(NSCoder * __nonnull)aDecoder;
+    
+    /*! @abstract       NSSecureCoding compatibility.
+     */
+    @property (class, readonly) BOOL supportsSecureCoding;
+    
+@end    // MPSCNNBatchNormalizationDataSource
+    
+/*!
+ *  @class      MPSCNNBatchNormalization
+ *  @dependency This depends on Metal.framework
+ *  @discussion MPSCNNBatchNormalization normalizes input images using per-channel
+ *              means and variances.
+ *
+ *              for (c = 0; c < numberOfFeatureChannels; ++c)
+ *              {
+ *                  input_image = in(:,:,c,:);
+ *                  output_image = (input_image - mean[c]) * gamma[c] / sqrt(variance[c] + epsilon) + beta[c];
+ *                  out(:,:,c,:) = output_image;
+ *              }
+ */
+MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), tvos(11.3))
+@interface  MPSCNNBatchNormalization : MPSCNNKernel
+
+/*! @property   numberOfFeatureChannels
+ *  @abstract   The number of feature channels in an image to be normalized.
+ */
+@property(readonly, nonatomic) NSUInteger       numberOfFeatureChannels;
+
+/*! @property   epsilon
+ *  @abstract   The epsilon value used in the batch normalization formula to
+ *              bias the variance when normalizing.
+ */
+@property(readwrite, nonatomic) float       epsilon;
+
+/*!
+ *  @abstract   Initializes a batch normalization kernel using a data source.
+ *  @param      device                          The MTLDevice on which this filter will be used
+ *  @param      dataSource                      A pointer to a object that conforms to the MPSCNNBatchNormalizationDataSource
+ *                                              protocol.  The data source provides filter weights and bias terms and, optionally,
+ *                                              image statistics which may be used to perform the normalization.
+ *
+ *  @return     A valid MPSCNNBatchNormalization object or nil, if failure.
+ */
+-(nonnull instancetype) initWithDevice: (nonnull id <MTLDevice>) device
+                            dataSource: (nonnull id <MPSCNNBatchNormalizationDataSource>) dataSource NS_DESIGNATED_INITIALIZER;
+
+/*!
+ * Use initWithDevice:dataSource instead
+ */
+-(nonnull instancetype) initWithDevice: (nonnull id <MTLDevice>) device NS_UNAVAILABLE;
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
+ *  @return     A new MPSCNNBatchNormalization object, or nil if failure.
+ */
+-(nullable instancetype) initWithCoder:(NSCoder * __nonnull)aDecoder
+                                device:(nonnull id <MTLDevice>) device NS_DESIGNATED_INITIALIZER;
+
+/*!
+ *  @abstract   Encode this kernel to a command buffer for a single image using
+ *              a batch normalization state.
+ *
+ *  @param      commandBuffer               A valid command buffer to receive the kernel.
+ *  @param      sourceImage                 The source MPSImage.
+ *  @param      batchNormalizationState     A MPSCNNBatchNormalizationState containing weights and/or
+ *                                          statistics to use for the batch normalization.
+ *  @param      destinationImage            An MPSImage to contain the resulting normalized and scaled
+ *                                          image.
+ */
+-(void) encodeToCommandBuffer: (nonnull id <MTLCommandBuffer>) commandBuffer
+                  sourceImage: (MPSImage * __nonnull) sourceImage
+      batchNormalizationState: (MPSCNNBatchNormalizationState* __nonnull) batchNormalizationState
+             destinationImage: (MPSImage * __nonnull) destinationImage;
+
+/*!
+ *  @abstract   Encode this kernel to a command buffer for a batch of images using
+ *              a batch normalization state.
+ *
+ *  @param      commandBuffer               A valid command buffer to receive the kernel.
+ *  @param      sourceImages                The batch of source images.
+ *  @param      batchNormalizationState     A MPSCNNBatchNormalizationState containing weights and/or
+ *                                          statistics to use for the batch normalization.
+ *  @param      destinationImages           The batch of images to contain the normalized and scaled
+ *                                          result images.
+ */
+-(void) encodeBatchToCommandBuffer: (nonnull id <MTLCommandBuffer>) commandBuffer
+                      sourceImages: (MPSImageBatch * __nonnull) sourceImages
+           batchNormalizationState: (MPSCNNBatchNormalizationState* __nonnull) batchNormalizationState
+                 destinationImages: (MPSImageBatch * __nonnull) destinationImages;
+
+/*!
+ *  @abstract   Encode this kernel to a command buffer for a single image using
+ *              a batch normalization state.  Create a MPSImage to hold the result and
+ *              return it.
+ *
+ *  @param      commandBuffer               A valid command buffer to receive the kernel.
+ *  @param      sourceImage                 The source MPSImage.
+ *  @param      batchNormalizationState     A MPSCNNBatchNormalizationState containing weights and/or
+ *                                          statistics to use for the batch normalization.
+ *  @result     An MPSImage containing the output of the graph.
+ */
+-(MPSImage * __nonnull) encodeToCommandBuffer: (nonnull id <MTLCommandBuffer>) commandBuffer
+                                  sourceImage: (MPSImage *  __nonnull) sourceImage
+                      batchNormalizationState: (MPSCNNBatchNormalizationState* __nonnull) batchNormalizationState;
+
+/*!
+ *  @abstract   Encode this kernel to a command buffer for a batch of images using
+ *              a batch normalization state.  Create a batch of MPSImages to hold the result
+ *              and return it.
+ *
+ *  @param      commandBuffer               A valid command buffer to receive the kernel.
+ *  @param      sourceImages                The batch of source images.
+ *  @param      batchNormalizationState     A MPSCNNBatchNormalizationState containing weights and/or
+ *                                          statistics to use for the batch normalization.
+ *
+ *  @result     An MPSImageBatch containing the output of the graph.
+ */
+-(MPSImageBatch * __nonnull) encodeBatchToCommandBuffer: (nonnull id <MTLCommandBuffer>) commandBuffer
+                                           sourceImages: (MPSImageBatch *  __nonnull) sourceImages
+                                batchNormalizationState: (MPSCNNBatchNormalizationState* __nonnull) batchNormalizationState;
+
+/*! @abstract       Return an MPSCNNBatchNormalizationState object which may be used with a MPSCNNBatchNormalization filter.
+ */
+-(MPSCNNBatchNormalizationState * __nullable) resultStateForSourceImages: (MPSImageBatch *__nonnull) sourceImages;
+
+/*! @abstract       Return a temporary MPSCNNBatchNormalizationState object which may be used with
+ *                  a MPSCNNBatchNormalization filter.
+ */
+-(MPSCNNBatchNormalizationState * __nullable) temporaryResultStateForCommandBuffer: (nonnull id <MTLCommandBuffer>) commandBuffer
+                                                                      sourceImages: (MPSImageBatch * __nonnull) sourceImages;
+
+/*!
+ *  @abstract   Reinitialize the filter using a data source.
+ *
+ *  @param      dataSource  The data source which will provide the weights and, optionally, the
+ *                          image batch statistics with which to normalize.
+ */
+-(void) reloadDataSource: (__nonnull id<MPSCNNBatchNormalizationDataSource>) dataSource;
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
+@end    // MPSCNNBatchNormalization
+    
+/*!
+ *  @class      MPSCNNBatchNormalizationStatistics
+ *  @dependency This depends on Metal.framework
+ *  @discussion MPSCNNBatchNormalizationStatistics updates a MPSCNNBatchNormalizationState
+ *              with the batch statistics necessary to perform a batch normalization.
+ *              MPSCNNBatchNormalizationStatistics may be executed multiple times with
+ *              multiple images to accumulate all the statistics necessary to perform
+ *              a batch normalization as described in  https://arxiv.org/pdf/1502.03167v3.pdf.
+ */
+MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), tvos(11.3))
+@interface  MPSCNNBatchNormalizationStatistics : MPSCNNKernel
+
+/*! @property   numberOfFeatureChannels
+ *  @abstract   The number of feature channels.
+ */
+@property(readonly, nonatomic) NSUInteger       numberOfFeatureChannels;
+
+/*!
+ *  @abstract   Initialize this filter on a device for a given number of feature channels.
+ *
+ *  @param      numberOfFeatureChannels The number of feature channels within an image over
+ *                                      which to compute normalization statistics.
+ */
+-(nonnull instancetype) initWithDevice: (nonnull id <MTLDevice>) device
+               numberOfFeatureChannels: (NSUInteger) numberOfFeatureChannels NS_DESIGNATED_INITIALIZER;
+
+/*!
+ * Use initWithDevice:numberOfFeatureChannels instead
+ */
+-(nonnull instancetype) initWithDevice: (nonnull id <MTLDevice>) device NS_UNAVAILABLE;
+
+/*! @abstract NSSecureCoding compatability
+ *  @discussion While the standard NSSecureCoding/NSCoding method
+ *              -initWithCoder: should work, since the file can't
+ *              know which device your data is allocated on, we
+ *              have to guess and may guess incorrectly.  To avoid
+ *              that problem, use initWithCoder:device instead.
+ *  @param      aDecoder    The NSCoder subclass with your serialized MPSKernel
+ *  @param      device      The MTLDevice on which to make the MPSKernel
+ *  @return     A new MPSCNNBatchNormalizationStatistics object, or nil if failure.
+ */
+-(nullable instancetype) initWithCoder:(NSCoder * __nonnull)aDecoder
+                                device:(nonnull id <MTLDevice>) device NS_DESIGNATED_INITIALIZER;
+
+/*! @abstract       Encode this operation to a command buffer.
+ *  @param          commandBuffer           The command buffer.
+ *  @param          sourceImages            An MPSImageBatch containing the source images.
+ *  @param          batchNormalizationState A valid MPSCNNBatchNormalizationState object which
+ *                                          will be updated with the image batch statistics.
+ */
+-(void) encodeBatchToCommandBuffer: (__nonnull id<MTLCommandBuffer>) commandBuffer
+                      sourceImages: (MPSImageBatch* __nonnull) sourceImages
+           batchNormalizationState: (MPSCNNBatchNormalizationState* __nonnull) batchNormalizationState;
+
+/*
+ * encodeBatchToCommandBuffer:sourceImages:destinationImages: is unavailable.
+ * Use encodeToCommandBuffer:sourceImages:state
+ */
+-(void) encodeBatchToCommandBuffer: (__nonnull id<MTLCommandBuffer>) commandBuffer
+                      sourceImages: (MPSImageBatch* __nonnull) sourceImages
+                 destinationImages: (MPSImageBatch* __nonnull) destinationImages NS_UNAVAILABLE;
+/*
+ * encodeToCommandBuffer:sourceImage:destinationImage: is unavailable.
+ * Use encodeToCommandBuffer:sourceImages:state
+ */
+-(void) encodeToCommandBuffer: (__nonnull id<MTLCommandBuffer>) commandBuffer
+                  sourceImage: (MPSImage* __nonnull) sourceImage
+             destinationImage: (MPSImage* __nonnull) destinationImage NS_UNAVAILABLE;
+/*
+ * encodeToCommandBuffer:sourceImage: is unavailable.
+ * Use encodeToCommandBuffer:sourceImages:state
+ */
+-(MPSImage * __nonnull) encodeToCommandBuffer: (__nonnull id<MTLCommandBuffer>) commandBuffer
+                                  sourceImage: (MPSImage*  __nonnull) sourceImage NS_UNAVAILABLE;
+/*
+ * encodeBatchToCommandBuffer:sourceImages: is unavailable.
+ * Use encodeToCommandBuffer:sourceImages:state
+ */
+-(MPSImageBatch * __nonnull) encodeBatchToCommandBuffer: (nonnull id<MTLCommandBuffer>) commandBuffer
+                                           sourceImages: (MPSImageBatch*  __nonnull) sourceImages NS_UNAVAILABLE;
+
+/*!
+ *  @abstract   Create a MPSCNNBatchNormalizationState object to hold the results of this operation.
+ *  @param      sourceImages    The source images which will be normalized.
+ */
+-(MPSCNNBatchNormalizationState * __nullable) resultStateForSourceImages: (MPSImageBatch *__nonnull) sourceImages;
+
+/*!
+ *  @abstract   Create a temporary MPSCNNBatchNormalizationState object to hold the results of this operation.
+ *  @param      sourceImages    The source images which will be normalized.
+ */
+-(MPSCNNBatchNormalizationState * __nullable) temporaryResultStateForCommandBuffer: (nonnull id <MTLCommandBuffer>) commandBuffer
+                                                                      sourceImages: (MPSImageBatch * __nonnull) sourceImages;
+
+@end    // MPSCNNBatchNormalizationStatistics
+
+/*!
+ *  @class      MPSCNNBatchNormalizationGradient
+ *  @dependency This depends on Metal.framework
+ *
+ *  @discussion MPSCNNBatchNormalizationGradient computes the gradients of a
+ *              loss function resulting from a network containing a corresponding
+ *              MPSCNNBatchNormalization kernel.
+ *
+ *              Two sets of values are computed: the gradient of the loss function
+ *              with respect to the batch normalization source images, and the
+ *              gradient of the loss function with respect to the scale and bias
+ *              terms used to compute the batch normalization.
+ *
+ */
+MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), tvos(11.3))
+@interface  MPSCNNBatchNormalizationGradient : MPSCNNBinaryKernel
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
+
+/*! @abstract       Encode this operation to a command buffer.
+ *  @param          commandBuffer               The command buffer.
+ *  @param          sourceGradients             An MPSImageBatch containing the gradient of the
+ *                                              loss function with respect to the results of batch normalization
+ *                                              on the source images.
+ *  @param          sourceImages                An MPSImageBatch containing the source images for
+ *                                              batch normalization.
+ *  @param          batchNormalizationState     A valid MPSCNNBatchNormalizationState object which
+ *                                              has been previously updated using a MPSCNNBatchNormalizationGradientStatistics
+ *                                              kernel and the source images.
+ *  @param          destinationGradients        An MPSImageBatch whose images will contain the gradient
+ *                                              of the loss function with respect to the source images.
+ */
+-(void) encodeBatchToCommandBuffer: (nonnull id <MTLCommandBuffer>) commandBuffer
+                   sourceGradients: (MPSImageBatch * __nonnull) sourceGradients
+                      sourceImages: (MPSImageBatch * __nonnull) sourceImages
+           batchNormalizationState: (MPSCNNBatchNormalizationState* __nonnull) batchNormalizationState
+              destinationGradients: (MPSImageBatch * __nonnull) destinationGradients;
+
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
+/*! @abstract       Encode this operation to a command buffer.  Create an MPSImageBatch to contain
+ *                  the result and return it.
+ *                  See encodeBatchToCommandBuffer:sourceGradients:sourceImages:batchNormalizationState:destinationGradients
+ *                  for further details.
+ */
+-(MPSImageBatch * __nonnull) encodeBatchToCommandBuffer: (nonnull id <MTLCommandBuffer>) commandBuffer
+                                        sourceGradients: (MPSImageBatch * __nonnull) sourceGradients
+                                           sourceImages: (MPSImageBatch *  __nonnull) sourceImages
+                                batchNormalizationState: (MPSCNNBatchNormalizationState* __nonnull) batchNormalizationState;
+/*
+ * Unavailable.  Use encodeBatchToCommandBuffer:sourceImages:lossGradientForDestination:lossGradientForSource:batchNormalizationState:
+ */
+-(void) encodeToCommandBuffer: (nonnull id <MTLCommandBuffer>) commandBuffer
+                 primaryImage: (MPSImage * __nonnull) primaryImage
+               secondaryImage: (MPSImage * __nonnull) secondaryImage
+             destinationImage: (MPSImage * __nonnull) destinationImage NS_UNAVAILABLE;
+/*
+ * Unavailable.  Use encodeBatchToCommandBuffer:sourceImages:lossGradientForDestination:lossGradientForSource:batchNormalizationState:
+ */
+-(void) encodeBatchToCommandBuffer: (nonnull id <MTLCommandBuffer>) commandBuffer
+                     primaryImages: (MPSImageBatch * __nonnull) primaryImages
+                   secondaryImages: (MPSImageBatch * __nonnull) secondaryImages
+                 destinationImages: (MPSImageBatch * __nonnull) destinationImages NS_UNAVAILABLE;
+/*
+ * Unavailable.  Use -(MPSImageBatch*)encodeBatchToCommandBuffer:sourceImages:lossGradientForDestination:batchNormalizationState:
+ */
+-(MPSImage * __nonnull) encodeToCommandBuffer: (nonnull id <MTLCommandBuffer>) commandBuffer
+                                 primaryImage: (MPSImage * __nonnull) primaryImage
+                               secondaryImage: (MPSImage * __nonnull) secondaryImage NS_UNAVAILABLE;
+/*
+ * Unavailable.  Use -(MPSImageBatch*)encodeBatchToCommandBuffer:sourceImages:lossGradientForDestination:batchNormalizationState:
+ */
+-(MPSImageBatch * __nonnull) encodeBatchToCommandBuffer: (nonnull id <MTLCommandBuffer>) commandBuffer
+                                          primaryImages: (MPSImageBatch * __nonnull) primaryImage
+                                        secondaryImages: (MPSImageBatch * __nonnull) secondaryImage NS_UNAVAILABLE;
+@end    // MPSCNNBatchNormalizationGradient
+    
+    
+/*!
+ *  @class      MPSCNNBatchNormalizationGradientStatistics
+ *  @dependency This depends on Metal.framework
+ *  @discussion MPSCNNBatchNormalizationGradientStatistics updates a MPSCNNBatchNormalizationState
+ *              with the gradient of the loss function with respect to the batch statistics and
+ *              batch normalization weights used to perform a batch normalization.
+ */
+MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), tvos(11.3))
+@interface  MPSCNNBatchNormalizationGradientStatistics : MPSCNNBinaryKernel
+
+/*! @abstract       Encode this operation to a command buffer.
+ *  @param          commandBuffer               The command buffer.
+ *  @param          sourceGradients             An MPSImageBatch containing the gradient of the
+ *                                              loss function with respect to the results of batch normalization
+ *                                              on the source images.
+ *  @param          sourceImages                An MPSImageBatch containing the source images for
+ *                                              batch normalization.
+ *  @param          batchNormalizationState     A valid MPSCNNBatchNormalizationState object which
+ *                                              has been previously updated using a MPSCNNBatchNormalizationStatistics
+ *                                              kernel and the source images.  Upon completion of the
+ *                                              command buffer, will contain the (possibly partially updated)
+ *                                              gradients for the loss function with respect to the scale and
+ *                                              bias parameters used to compute the batch normalization.  The
+ *                                              state will be considered to be completely updated when all
+ *                                              MPSImages in the training batch have been processed.
+ */
+-(void) encodeBatchToCommandBuffer: (nonnull id <MTLCommandBuffer>) commandBuffer
+                   sourceGradients: (MPSImageBatch * __nonnull) sourceGradients
+                      sourceImages: (MPSImageBatch * __nonnull) sourceImages
+           batchNormalizationState: (MPSCNNBatchNormalizationState* __nonnull) batchNormalizationState;
+/*
+ * Unavailable.  Use encodeBatchToCommandBuffer:sourceImages:lossGradientForDestination:batchNormalizationState:
+ */
+-(void) encodeToCommandBuffer: (nonnull id <MTLCommandBuffer>) commandBuffer
+                 primaryImage: (MPSImage * __nonnull) primaryImage
+               secondaryImage: (MPSImage * __nonnull) secondaryImage
+             destinationImage: (MPSImage * __nonnull) destinationImage NS_UNAVAILABLE;
+/*
+ * Unavailable.  Use encodeBatchToCommandBuffer:sourceImages:lossGradientForDestination:batchNormalizationState:
+ */
+-(void) encodeBatchToCommandBuffer: (nonnull id <MTLCommandBuffer>) commandBuffer
+                     primaryImages: (MPSImageBatch * __nonnull) primaryImages
+                   secondaryImages: (MPSImageBatch * __nonnull) secondaryImages
+                 destinationImages: (MPSImageBatch * __nonnull) destinationImages NS_UNAVAILABLE;
+/*
+ * Unavailable.  Use encodeBatchToCommandBuffer:sourceImages:lossGradientForDestination:batchNormalizationState:
+ */
+-(MPSImage * __nonnull) encodeToCommandBuffer: (nonnull id <MTLCommandBuffer>) commandBuffer
+                                 primaryImage: (MPSImage * __nonnull) primaryImage
+                               secondaryImage: (MPSImage * __nonnull) secondaryImage NS_UNAVAILABLE;
+/*
+ * Unavailable.  Use encodeBatchToCommandBuffer:sourceImages:lossGradientForDestination:batchNormalizationState:
+ */
+-(MPSImageBatch * __nonnull) encodeBatchToCommandBuffer: (nonnull id <MTLCommandBuffer>) commandBuffer
+                                          primaryImages: (MPSImageBatch * __nonnull) primaryImage
+                                        secondaryImages: (MPSImageBatch * __nonnull) secondaryImage NS_UNAVAILABLE;
+
+@end    // MPSCNNBatchNormalizationGradientStatistics
+#ifdef __cplusplus
+}
+#endif // __cplusplus
+
+#endif /* MPSCNNBatchNormalization_h */
diff -ruN /Applications/Xcode93-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSCNNConvolution.h /Applications/Xcode93-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSCNNConvolution.h
--- /Applications/Xcode93-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSCNNConvolution.h	2018-01-10 23:09:23.000000000 -0500
+++ /Applications/Xcode93-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSCNNConvolution.h	2018-01-27 02:18:20.000000000 -0500
@@ -12,7 +12,9 @@
 #include <MPSNeuralNetwork/MPSCNNKernel.h>
 #include <MPSNeuralNetwork/MPSCNNNormalization.h>
 #include <MPSNeuralNetwork/MPSCNNNeuronType.h>
+#include <MPSNeuralNetwork/MPSCNNNeuron.h>
 #include <MPSCore/MPSState.h>
+#include <MPSNeuralNetwork/MPSNNGradientState.h>
 #include <simd/simd.h>
 
 #ifdef __cplusplus
@@ -21,340 +23,8 @@
 
 
 #pragma mark -
-#pragma mark MPSCNNNeuron functions
-
-
-/*!
- *  @class      MPSCNNNeuron
- *  @dependency This depends on Metal.framework
- *  @discussion This filter applies a neuron activation function.
- *              You must use one of the sub-classes of MPSCNNNeuron
- */
-MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(10.0), tvos(10.0))
-@interface  MPSCNNNeuron : MPSCNNKernel
-
-/*! @abstract NSSecureCoding compatability
- *  @discussion While the standard NSSecureCoding/NSCoding method
- *              -initWithCoder: should work, since the file can't
- *              know which device your data is allocated on, we
- *              have to guess and may guess incorrectly.  To avoid
- *              that problem, use initWithCoder:device instead.
- *  @param      aDecoder    The NSCoder subclass with your serialized MPSKernel
- *  @param      device      The MTLDevice on which to make the MPSKernel
- *  @return     A new MPSKernel object, or nil if failure.
- */
--(nullable instancetype) initWithCoder:(NSCoder * __nonnull)aDecoder
-                                device:(nonnull id <MTLDevice>) device;
-
-@end    /* MPSCNNNeuron */
-
-
-/*!
- *  @class      MPSCNNNeuronLinear
- *  @dependency This depends on Metal.framework
- *  @discussion Specifies the linear neuron filter. For each pixel, applies the following function: f(x) = a * x + b
- */
-MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(10.0), tvos(10.0))
-@interface  MPSCNNNeuronLinear : MPSCNNNeuron
-
-@property (readonly, nonatomic) float a;
-@property (readonly, nonatomic) float b;
-
-/*!
- *  @abstract  Initialize the linear neuron filter
- *  @param     device   The device the filter will run on
- *  @param     a        Filter property "a". See class discussion.
- *  @param     b        Filter property "b". See class discussion.
- *  @return    A valid MPSCNNNeuronLinear object or nil, if failure.
- */
--(nonnull instancetype) initWithDevice: (nonnull id <MTLDevice>) device
-                                     a: (float) a
-                                     b: (float) b NS_DESIGNATED_INITIALIZER;
-
-/*
- * You must use initWithDevice:a:b instead
- */
--(nonnull instancetype) initWithDevice: (nonnull id <MTLDevice>) device NS_UNAVAILABLE;
-
-@end    /* MPSCNNNeuronLinear */
-
-
-/*!
- *  @class MPSCNNNeuronReLU
- *  @dependency This depends on Metal.framework
- *  @discussion Specifies the ReLU neuron filter.
- *              For each pixel, applies the following function: f(x) = x, if x >= 0
- *                                                                   = a * x if x < 0
- *              This is called Leaky ReLU in literature. Some literature defines
- *              classical ReLU as max(0, x). If you want this behavior, simply pass a = 0
- */
-MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(10.0), tvos(10.0))
-@interface  MPSCNNNeuronReLU : MPSCNNNeuron
-
-@property (readonly, nonatomic) float a;
-
-/*!
- *  @abstract  Initialize the ReLU neuron filter
- *  @param     device           The device the filter will run on
- *  @param     a                Filter property "a". See class discussion.
- *  @return    A valid MPSCNNNeuronReLU object or nil, if failure.
- */
--(nonnull instancetype) initWithDevice: (nonnull id <MTLDevice>) device
-                                     a: (float) a NS_DESIGNATED_INITIALIZER;
-
-/*
- * Use initWithDevice:a: instead
- */
--(nonnull instancetype) initWithDevice: (nonnull id <MTLDevice>) device NS_UNAVAILABLE;
-
-@end    /* MPSCNNNeuronReLU */
-
-/*!
- *  @class MPSCNNNeuronPReLU
- *  @dependency This depends on Metal.framework
- *  @discussion Specifies the parametric ReLU neuron filter.
- *              For each pixel, applies the following function: f(x_i) = x_i, if x_i >= 0
- *                                                                     = a_i * x_i if x_i < 0
- *              i in [0...channels-1]
- *              i.e. parameters a_i are learned and applied to each channel separately. Compare
- *              this to ReLu where parameter a is shared acorss all channels.
- *              See https://arxiv.org/pdf/1502.01852.pdf for details.
-*/
-MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(11.0), tvos(11.0))
-@interface  MPSCNNNeuronPReLU : MPSCNNNeuron
-
-/*!
- *  @abstract  Initialize the PReLU neuron filter
- *  @param     device           The device the filter will run on
- *  @param     a                Array of floats containing per channel value of PReLu parameter
- *  @param     count            Number of flaot values in array a.
- *                              This usually corresponds to number of output channels in convolution layer
- *  @return    A valid MPSCNNNeuronPReLU object or nil, if failure.
- */
--(nonnull instancetype) initWithDevice: (nonnull id <MTLDevice>) device
-                                     a: (const float* _Nonnull) a
-                                 count: (NSUInteger) count NS_DESIGNATED_INITIALIZER;
-
-/*
- * Use initWithDevice:a: instead
- */
--(nonnull instancetype) initWithDevice: (nonnull id <MTLDevice>) device NS_UNAVAILABLE;
-
-@end    /* MPSCNNNeuronPReLU */
-    
-    
-/*!
- *  @class MPSCNNNeuronSigmoid
- *  @dependency This depends on Metal.framework
- *  @discussion Specifies the sigmoid neuron filter.  For each pixel, applies the following function: f(x) = 1 / (1 + e^-x)
- */
-MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(10.0), tvos(10.0))
-@interface  MPSCNNNeuronSigmoid : MPSCNNNeuron
-
-/*!
- *  @abstract  Initialize a neuron filter
- *  @param      device          The device the filter will run on
- *  @return     A valid MPSCNNNeuronSigmoid object or nil, if failure.
- */
--(nonnull instancetype) initWithDevice: (nonnull id <MTLDevice>) device NS_DESIGNATED_INITIALIZER;
-
-@end    /* MPSCNNNeuronSigmoid */
-    
-    
-/*!
- *  @class MPSCNNNeuronHardSigmoid
- *  @dependency This depends on Metal.framework
- *  @discussion Specifies the hard sigmoid neuron filter.  For each pixel, applies the following function: f(x) = clamp((a * x) + b, 0, 1)
- */
-MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(11.0), tvos(11.0))
-@interface  MPSCNNNeuronHardSigmoid : MPSCNNNeuron
-
-@property (readonly, nonatomic) float a;
-@property (readonly, nonatomic) float b;
-
-/*!
- *  @abstract  Initialize a neuron filter
- *  @param     device           The device the filter will run on
- *  @param     a                Filter property "a". See class discussion.
- *  @param     b                Filter property "b". See class discussion.
- *  @return    A valid MPSCNNNeuronHardSigmoid object or nil, if failure.
- */
--(nonnull instancetype) initWithDevice: (nonnull id <MTLDevice>) device
-                                     a: (float) a
-                                     b: (float) b NS_DESIGNATED_INITIALIZER;
-/*
- * Use initWithDevice:a:b: instead
- */
--(nonnull instancetype) initWithDevice: (nonnull id <MTLDevice>) device NS_UNAVAILABLE;
-
-@end    /* MPSCNNNeuronHardSigmoid */
-
-
-/*!
- *  @class MPSCNNNeuronTanH
- *  @dependency This depends on Metal.framework
- *  @discussion Specifies the hyperbolic tangent neuron filter.
- *              For each pixel, applies the following function: f(x) = a * tanh(b * x)
- */
-MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(10.0), tvos(10.0))
-@interface  MPSCNNNeuronTanH : MPSCNNNeuron
-
-@property (readonly, nonatomic) float a;
-@property (readonly, nonatomic) float b;
-
-/*!
- *  @abstract  Initialize the hyperbolic tangent neuron filter
- *  @param     device           The device the filter will run on
- *  @param     a                Filter property "a". See class discussion.
- *  @param     b                Filter property "b". See class discussion.
- *  @return    A valid MPSCNNNeuronTanH object or nil, if failure.
- */
--(nonnull instancetype) initWithDevice: (nonnull id <MTLDevice>) device
-                                     a: (float) a
-                                     b: (float) b NS_DESIGNATED_INITIALIZER;
-/*
- * Use initWithDevice:a:b: instead
- */
--(nonnull instancetype) initWithDevice: (nonnull id <MTLDevice>) device NS_UNAVAILABLE;
-
-@end    /* MPSCNNNeuronTanH */
-
-/*!
- *  @class MPSCNNNeuronAbsolute
- *  @dependency This depends on Metal.framework
- *  @discussion Specifies the absolute neuron filter.  For each pixel, applies the following function: f(x) = | x |
- */
-MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(10.0), tvos(10.0))
-@interface  MPSCNNNeuronAbsolute : MPSCNNNeuron
-
-/*!
- *  @abstract  Initialize a neuron filter
- *  @param      device          The device the filter will run on
- *  @return     A valid MPSCNNNeuronAbsolute object or nil, if failure.
- */
--(nonnull instancetype) initWithDevice: (nonnull id <MTLDevice>) device NS_DESIGNATED_INITIALIZER;
-
-@end    /* MPSCNNNeuronAbsolute */
-
-
-/*!
-*  @class MPSCNNNeuronSoftPlus
-*  @dependency This depends on Metal.framework
-*  @discussion Specifies the parametric softplus neuron filter.
-*              For each pixel, applies the following function: f(x) = a * log(1 + e^(b * x))
-*/
-MPS_CLASS_AVAILABLE_STARTING(macos(10.13), ios(11.0), tvos(11.0))
-@interface  MPSCNNNeuronSoftPlus : MPSCNNNeuron
-
-@property (readonly, nonatomic) float a;
-@property (readonly, nonatomic) float b;
-
-/*!
- *  @abstract   Initialize a parametric softplus neuron filter
- *  @param      device          The device the filter will run on
- *  @param      a               Filter property "a". See class discussion.
- *  @param      b               Filter property "b". See class discussion.
- *  @return     A valid MPSCNNNeuronSoftPlus object or nil, if failure.
- */
--(nonnull instancetype) initWithDevice: (nonnull id <MTLDevice>) device
-                                     a: (float) a
-                                     b: (float) b NS_DESIGNATED_INITIALIZER;
-/*
- * Use initWithDevice:a:b: instead
- */
--(nonnull instancetype) initWithDevice: (nonnull id <MTLDevice>) device NS_UNAVAILABLE;
-
-@end    /* MPSCNNNeuronSoftPlus */
-
-
-/*!
-*  @class MPSCNNNeuronSoftSign
-*  @dependency This depends on Metal.framework
-*  @discussion Specifies the softsign neuron filter.
-*              For each pixel, applies the following function: f(x) = x / (1 + abs(x))
-*/
-MPS_CLASS_AVAILABLE_STARTING(macos(10.13), ios(11.0), tvos(11.0))
-@interface  MPSCNNNeuronSoftSign : MPSCNNNeuron
-
-/*!
- *  @abstract   Initialize a softsign neuron filter
- *  @param      device          The device the filter will run on
- *  @return     A valid MPSCNNNeuronSoftSign object or nil, if failure.
- */
--(nonnull instancetype) initWithDevice: (nonnull id <MTLDevice>) device NS_DESIGNATED_INITIALIZER;
-
-@end    /* MPSCNNNeuronSoftSign */
-
-
-/*!
-*  @class MPSCNNNeuronELU
-*  @dependency This depends on Metal.framework
-*  @discussion Specifies the parametric ELU neuron filter.
-*              For each pixel, applies the following function: f(x) = [ a * (exp(x) - 1), x <  0
-*                                                                     [ x               , x >= 0
-*/
-MPS_CLASS_AVAILABLE_STARTING(macos(10.13), ios(11.0), tvos(11.0))
-@interface  MPSCNNNeuronELU : MPSCNNNeuron
-
-@property (readonly, nonatomic) float a;
-
-/*!
- *  @abstract   Initialize a parametric ELU neuron filter
- *  @param      device          The device the filter will run on
- *  @param      a               Filter property "a". See class discussion.
- *  @return     A valid MPSCNNNeuronELU object or nil, if failure.
- */
--(nonnull instancetype) initWithDevice: (nonnull id <MTLDevice>) device
-                             a: (float) a NS_DESIGNATED_INITIALIZER;
-/*
- * Use initWithDevice:a: instead
- */
--(nonnull instancetype) initWithDevice: (nonnull id <MTLDevice>) device NS_UNAVAILABLE;
-
-@end    /* MPSCNNNeuronELU */
-  
-  
-/*!
- *  @class MPSCNNNeuronReLUN
- *  @dependency This depends on Metal.framework
- *  @discussion Specifies the ReLUN neuron filter.
- *              For each pixel, applies the following function: f(x) = [ x    , x >= 0
- *                                                                     [ a * x, x <  0
- *                                                                     [ b    , x >= b
- *              As an example, the TensorFlow Relu6 activation layer can be implemented
- *              by setting the parameter b to 6.0f:
- *              https://www.tensorflow.org/api_docs/cc/class/tensorflow/ops/relu6.
- *
- *              The default value of a is 1.0f and the default value of b is 6.0f.
- */
-MPS_CLASS_AVAILABLE_STARTING(macos(10.13), ios(11.0), tvos(11.0))
-@interface  MPSCNNNeuronReLUN : MPSCNNNeuron
-
-@property (readonly, nonatomic) float a;
-@property (readonly, nonatomic) float b;
-
-/*!
- *  @abstract   Initialize a ReLUN neuron filter
- *  @param      device          The device the filter will run on
- *  @param      a               Filter property "a". See class discussion.
- *  @param      b               Filter property "b". See class discussion.
- *  @return     A valid MPSCNNNeuronReLUN object or nil, if failure.
- */
--(nonnull instancetype) initWithDevice: (nonnull id <MTLDevice>) device
-                                     a: (float) a
-                                     b: (float) b NS_DESIGNATED_INITIALIZER;
-/*
- * Use initWithDevice:a: instead
- */
--(nonnull instancetype) initWithDevice: (nonnull id <MTLDevice>) device NS_UNAVAILABLE;
-
-@end    /* MPSCNNNeuronReLUN */
-  
-  
-#pragma mark -
 #pragma mark MPSCNNConvolutionDescriptor
 
-    
 @class MPSNNFilterNode;
 
 /*!
@@ -545,8 +215,8 @@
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
@@ -683,6 +353,76 @@
 
 @end
     
+/*!
+ *  @class      MPSCNNConvolutionGradientState
+ *  @discussion The MPSCNNConvolutionGradientState is returned by resultStateForSourceImage:sourceStates method on MPSCNNConvolution object.
+ *              Note that resultStateForSourceImage:sourceStates:destinationImage creates the object on autoreleasepool.
+ *              It will be consumed by MPSCNNConvolutionGradient. This used by MPSCNNConvolutionTranspose encode call
+ *              that returns MPSImage on left hand side to correctly size the destination.
+ *              Note that state objects are not usable across batches i.e. when batch is done you should nuke the state object and create
+ *              new one for next batch.
+ *
+ *              This state exposes the gradient with respect to weights and biases, as computed by the MPSCNNConvolutionGradient kernel, as a metal buffer to be used
+ *              during weights and biases update. The standard weights and biases update formula is:
+ *
+ *                        weights(t+1) = f(weights(t), gradientForWeights(t)) and
+ *                        biases(t+1) = f(biases(t), gradientForBiases(t)),
+ *
+ *              where the weights(t)/biases(t) are the wegihts and the biases at step t that are provided by data source provider used to create MPSCNNConvolution and
+ *              MPSCNNConvoltuionGradient objects. There are multiple ways user can update weights and biases as described below:
+ *
+ *              1) For check pointing, i.e. updating weights/biases and storing:
+ *                   once the command buffer on which MPSCNNConvolutionGradient is enqueued is done (e.g. in command
+ *                 buffer completion callback), the application can simply use
+ *                                    float* delta_w = (float*)((char*)[gradientForWeights contents]);
+ *                                    float* delta_b = (float*)((char*)[gradientForBiases contents]);
+ *                  to update the weights and biases in the data provider directly.
+ *                  The application can instead provide a metal kernel that reads from gradientForWeights and gradientForBiases buffer and the buffer created using data provided by the data source
+ *                  to do any kind of update it will like to do, then read back the updated weights/biases and store to the data source. Note that lifetime of the
+ *                  gradientForWeights and gradientForBiases buffer is the same as the MPSCNNConvolutionGradientState. So it's the applications's responsibility to make sure the buffer is alive
+ *                  (retained) when the update kernel is running if the command buffer doesn't retain the buffer. Also, in order to gaurantee that the buffer is correctly
+ *                  synchronized for CPU side access, it is the application's responsibility to call
+ *                                     [gradientState synchronizeOnCommandBuffer:]
+ *                  before accessing data from the buffer.
+ *
+ *              2) For a CPU side update, once the weights and biases in the data source provider are updated as above, the original MPSCNNConvolution and
+ *                 MPSCNNConvolutionGradient objects need to be updated with the new weigths and biases by calling the
+ *                       -(void) reloadWeightsAndBiasesWithDataSource:(id<MPSDataSourceProvider>)
+ *                 method. Again application needs to call [gradientState synchronizeOnCommandBuffer:] before touching data on CPU side.
+ *
+ *              3) The above CPU side update requires command buffer to be done. If the application doesn't want to update its data source provider object and would prefer to directly
+ *                 enqueue an update of the internal MPSCNNConvolution and MPSCNNConvolutionGradient weights/biases buffers on the GPU without CPU side involvement, it needs to do
+ *                 following:
+ *                     i) get gradientForWeights and gradientForBiases buffers from this gradient state object and set it as source of update kernel
+ *                    ii) create a temporary buffer, dest, of same size and set it as destination of update kernel
+ *                   iii) enqueue update kernel on command buffer
+ *                    iv) call reloadWeightsAndBiasesWithCommandBuffer:dest:weightsOffset:biasesOffset on MPSCNNConvolution and MPSCNNConvolutionGradient objects. This
+ *                        will reload the weights from application's update kernel in dest on GPU without CPU side involvement.
+ *
+ */
+MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), tvos(11.3))
+@interface MPSCNNConvolutionGradientState : MPSNNGradientState <MPSImageSizeEncodingState>
+
+/*! @property   gradientForWeights
+ *  @abstract   A buffer that contains the loss function gradients with respect to weights.
+ *              Each value in the buffer is a float. The layout of the gradients with respect to the weights is the same as
+ *              the weights layout provided by data source i.e. it can be interpreted as 4D array
+ *
+ *                   gradientForWeights[outputFeatureChannels][kernelHeight][kernelWidth][inputFeatureChannels/groups]
+ */
+@property (readonly, nonatomic) __nonnull id<MTLBuffer> gradientForWeights;
+
+/*! @property   gradientForBiases
+ *  @abstract   A buffer that contains the loss function gradients with respect to biases.
+ */
+@property (readonly, nonatomic) __nonnull id<MTLBuffer> gradientForBiases;
+
+@end
+    
+typedef NSArray<MPSCNNConvolutionGradientState*>  MPSCNNConvolutionGradientStateBatch
+        MPS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), tvos(11.3));
+
+    
 /*! @protocol   MPSCNNConvolutionDataSource
  *  @abstract   Provides convolution filter weights and bias terms
  *  @discussion The MPSCNNConvolutionDataSource protocol declares the methods that an
@@ -771,6 +511,12 @@
      *              no longer needs the data from this object.
      *              Load will always be called atleast once after initial construction
      *              or each purge of the object before anything else is called.
+     *              Note: load may be called to merely inspect the descriptor.
+     *              In some circumstances, it may be worthwhile to postpone
+     *              weight and bias construction until they are actually needed
+     *              to save touching memory and keep the working set small.
+     *              The load function is intended to be an opportunity to open
+     *              files or mark memory no longer purgeable. 
      *  @return     Returns YES on success.  If NO is returned, expect MPS
      *              object construction to fail.
      */
@@ -812,36 +558,10 @@
     
 @end
     
-    
 #pragma mark -
 #pragma mark MPSCNNConvolution
 
 /*!
- *  @class      MPSCNNConvolutionState
- *  @discussion The MPSCNNConvolutionState is returned by encode call of MPSCNNConvolution.
- *              It will be consumed by MPSCNNConvolutionTranspose which needs size of source used by corresponding
- *              MPSCNNConvolution in forward pass to correctly size its destination. User is responsible for 
- *              releasing it after it is consumed.
- */
-MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(11.0), tvos(11.0))
-@interface MPSCNNConvolutionState : MPSState <MPSImageSizeEncodingState>
-
-/*! @property   kernelWidth
- *  @abstract   The width of the kernel MPSCNNConvolution*/
-@property(readonly, nonatomic) NSUInteger       kernelWidth;
-
-/*! @property   kernelHeight
- *  @abstract   The height of the kernel MPSCNNConvolution */
-@property(readonly, nonatomic) NSUInteger       kernelHeight;
-
-/*! @property   sourceOffset
- *  @abstract   The offset to the source image set on MPSCNNConvolution during the encode call.
- *              This may have been set by the padding policy provided by the user. */
-@property(readonly, nonatomic) MPSOffset        sourceOffset;
-
-@end
-
-/*!
  *  @class      MPSCNNConvolution
  *  @dependency This depends on Metal.framework
  *  @discussion The MPSCNNConvolution specifies a convolution.
@@ -870,16 +590,6 @@
  */
 @property(readonly, nonatomic) NSUInteger      subPixelScaleFactor;
 
-/*! @property   dilationRateX
- *  @abstract   Dilation rate which was passed in as part of MPSCNNConvolutionDescriptor when creating this MPSCNNConvolution object.
- */
-@property(readonly, nonatomic) NSUInteger      dilationRateX;
-
-/*! @property   dilationRate
- *  @abstract   Dilation rate which was passed in as part of MPSCNNConvolutionDescriptor when creating this MPSCNNConvolution object.
- */
-@property(readonly, nonatomic) NSUInteger      dilationRateY;
-
 /*! @property   neuron
  *  @abstract   MPSCNNNeuron filter to be applied as part of convolution.
  *              Can be nil in wich case no neuron activation fuction is applied.
@@ -911,6 +621,24 @@
  */
 @property   (readonly, nonatomic) NSUInteger           channelMultiplier;
 
+/*! @abstract    Precision of accumulator used in convolution.
+ *  @discussion  See MPSNeuralNetworkTypes.h for discussion. Default is MPSNNConvolutionAccumulatorPrecisionOptionHalf.
+ */
+@property   (readwrite, nonatomic) MPSNNConvolutionAccumulatorPrecisionOption accumulatorPrecisionOption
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
@@ -967,22 +695,252 @@
  */
 -(nonnull instancetype) initWithDevice: (nonnull id <MTLDevice>) device NS_UNAVAILABLE;
 
+/*! @abstract   Allocate a MPCNNConvolutionGradientSState to hold the results from a -encodeBatchToCommandBuffer... operation
+ *
+ *  @param      sourceImage         The MPSImage consumed by the associated -encode call.
+ *  @param      sourceStates        The list of MPSStates consumed by the associated -encode call,
+ *                                  for a batch size of 1.
+ *  @return     The list of states produced by the -encode call for batch size of 1.
+ *              -isResultStateReusedAcrossBatch returns YES for MPSCNNConvolution so same
+ *              state is used across entire batch. State object is not reusasable across batches.
+ */
+-(MPSCNNConvolutionGradientState * __nullable) resultStateForSourceImage: (MPSImage *__nonnull) sourceImage
+                                                            sourceStates: (NSArray <MPSState *> *__nullable) sourceStates
+                                                        destinationImage: (MPSImage *__nonnull) destinationImage
+                                                                                MPS_SWIFT_NAME( resultState(sourceImage:sourceStates:destinationImage:))
+                                                                                MPS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), tvos(11.3));
+
+/* To be used with batch encode call. Since same state is used across entire batch, it will return copy of same state in returned NSArray*/
+-(MPSCNNConvolutionGradientStateBatch * __nullable) resultStateBatchForSourceImage: (MPSImageBatch * __nonnull) sourceImage
+                                                                      sourceStates: (NSArray<MPSStateBatch *> * __nullable) sourceStates
+                                                                  destinationImage:(MPSImageBatch * _Nonnull)destinationImage
+                                                                    MPS_SWIFT_NAME( resultStateBatch(sourceImage:sourceStates:destinationImage:))
+                                                                    MPS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), tvos(11.3));
+
+-(MPSCNNConvolutionGradientState * __nullable) temporaryResultStateForCommandBuffer: (nonnull id <MTLCommandBuffer>) commandBuffer
+                                                                        sourceImage: (MPSImage *__nonnull) sourceImage
+                                                                       sourceStates: (NSArray <MPSState *> *__nullable) sourceStates
+                                                                   destinationImage: (MPSImage * __nonnull)destinationImage
+                                                                    MPS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), tvos(11.3))
+                                                                    MPS_SWIFT_NAME( temporaryResultState(commandBuffer:sourceImage:sourceStates:destinationImage:));
+
+-(MPSCNNConvolutionGradientStateBatch * __nullable) temporaryResultStateBatchForCommandBuffer: (nonnull id <MTLCommandBuffer>) commandBuffer
+                                                                                  sourceImage: (MPSImageBatch *__nonnull) sourceImage
+                                                                                 sourceStates: (NSArray <MPSStateBatch *> *__nullable) sourceStates
+                                                                             destinationImage: (MPSImageBatch *__nonnull) destinationImage
+                                                                    MPS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), tvos(11.3))
+                                                                    MPS_SWIFT_NAME( temporaryResultStateBatch(commandBuffer:sourceImage:sourceStates:destinationImage:));
+
+/*! @abstract   CPU side reload. Reload the updated weights and biases from data provider into internal weights and bias buffers. Weights and biases
+ *              gradients needed for update are obtained from MPSCNNConvolutionGradientState object.
+ *
+ *  @param      dataSource         The data source which has been updated with weights and biases gradeint from MPSCNNConvolutionGradientState object
+ *                                 passed into MPSCNNConvolution and MPSCNNConvolutionGradient encode calls.
+ */
+-(void) reloadWeightsAndBiasesWithDataSource: (__nonnull id<MPSCNNConvolutionDataSource>) dataSource
+                                        MPS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), tvos(11.3));
+
+/*! @abstract   GPU side reload. Reload the updated weights and biases from update buffer produced by application enqueued metal kernel into internal weights
+ *              and biases buffer. Weights and biases gradients needed for update are obtained from MPSCNNConvolutionGradientState object's gradientForWeights and gradientForBiases metal buffer.
+ *
+ *  @param      commandBuffer      Metal command buffer on which application update kernel was enqueued consuming MPSCNNConvolutionGradientState's gradientForWeights and gradientForBiases buffers
+ *                                 and producing updateBuffer metal buffer.
+ *  @param      weights       Buffer containing updated weights produced by application's update kernel.
+ *  @param      biases        Buffer containing updated biases produced by application's update kernel.
+ *
+ */
+-(void) reloadWeightsAndBiasesWithCommandBuffer: (__nonnull id<MTLCommandBuffer>) commandBuffer
+                                        weights: (__nonnull id<MTLBuffer>) weights
+                                         biases: (__nullable id<MTLBuffer>) biases
+                                    MPS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), tvos(11.3));
+
+@end    /* MPSCNNConvolution */
+    
+/*! @enum       MPSCNNConvolutionGradientOption
+ *  @memberof   MPSCNNConvolutionGradient
+ *  @abstract   Options used to control which gradient to compute
+ */
+#if defined(DOXYGEN)
+    typedef enum MPSCNNConvolutionGradientOption
+#else
+    typedef NS_OPTIONS(NSUInteger, MPSCNNConvolutionGradientOption)
+#endif
+{
+    // Only compute gradient with respect to data
+    MPSCNNConvolutionGradientOptionGradientWithData              MPS_ENUM_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), tvos(11.3)) MPS_SWIFT_NAME(gradientWithData)           = 1U,
+    
+    // Only compute gradient with respect to weights and bias
+    MPSCNNConvolutionGradientOptionGradientWithWeightsAndBias    MPS_ENUM_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), tvos(11.3)) MPS_SWIFT_NAME(gradientWithWeightsAndBias) = 2U,
+    
+    // Compute both gradients
+    MPSCNNConvolutionGradientOptionAll                           MPS_ENUM_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), tvos(11.3)) MPS_SWIFT_NAME(gradientWithWeightsAndBias) =                   MPSCNNConvolutionGradientOptionGradientWithData | MPSCNNConvolutionGradientOptionGradientWithWeightsAndBias
+};
+    
 /*!
- *  @abstract   Encode a MPSCNNKernel into a command Buffer.  The operation shall proceed out-of-place.
- *  @param      commandBuffer       A valid MTLCommandBuffer to receive the encoded filter
- *  @param      sourceImage         A valid MPSImage object containing the source image.
- *  @param      destinationImage    A valid MPSImage to be overwritten by result image. destinationImage may not alias sourceImage.
- *  @param      outState            A pointer to recieve a state that is consumed by MPSCNNConvolutionTranspose.
+ *  @class      MPSCNNConvolutionGradient
+ *  @dependency This depends on Metal.framework
+ *  @discussion The MPSCNNConvolutionGradient implementents backward propagation of gradient i.e. it computes the gradient of loss function
+ *              with respect input data of corresonding forward convolution and gradient of loss function with respect to weights and bias
+ *              of corresponding convolution in forward pass.
+ *
+ *              Gradient with respect to data
+ *              ==============================
+ *              Gradient with respect to input data of corresponding forward convolution will be written in destination image passed to
+ *              encode call of MPSCNNConvolutionGradient.
+ *              This step is similar to convolution transpose in that the strided convolution in forward pass become zero filled convolution in
+ *              backward propagation of gradients. The difference between MPSCNNConvolutionTranspose and gradient wrt data is how the
+ *              weights, that are provided by data source, are interpreted. MPSCNNConvolution and MPSCNNConvolutionTranspose interpret weights
+ *              provided by data source as
+ *                                          weights[outputFeatureChannels][kernelWidth][kernelHeight][inputFeatureChannels]
+ *              whereas convoution gradient with respect to data interpret the weights as
+ *                                          weights[inputFeatureChannels][kernelWidth][kernelHeight][outputFeatureChannels]
+ *              i.e. weights are transposed in inputFeatureChannels/outputFeatureChannels dimension and also rotated 180 degress in spatial dimension
+ *
+ *              User should use the same data source provider to initialize MPSCNNConvolutionGradient as is used to initialize corresponding
+ *              forward MPSCNNConvolution. Implementation will do the transposition/shuffling needed.
+ *              Thus, while the forward MPSCNNConvolution takes sourceImage of inputFeatureChannels and convolves it with
+ *              Wt[outputFeatureChannels][kernelHeight][kernelWidth][inputFeatureChannels] to produce destinationImage of outputFeatureChannels,
+ *              MPSConvolutionGradient takes sourceGradient of outputFeatureChannels which is out of previous layer (nomally neuron backward layer),
+ *              convolves it with transposed and rotated weights and produces destinationGradient of inputFeatureChannels.
+ *              If the user decide to double buffer data source provider i.e. different data source providers are passed to forward MPSCNNConvolution object and
+ *              corresponding MPSCNNConvolutionGradient object, it is user responsibility to make sure both data source providers provide same weights/bias data
+ *              and have same properties in convolution descriptor else behavior is undefined.
+ *
+ *              Gradient with respect to weights and bias
+ *              =========================================
+ *              Gradient with respect to weights and bias are returned in MPSCNNConvolutionGradientState object to be used in weights update functions.
+ *              If I denotes the input image to corresponding MPSCNNConvolution in forward pass and E denoates the loss gradient from previous layer
+ *              (normally neuron backward layer) in backward pass, gradient of E with respect to weights is
+ *
+ *              delta_E/delta_Wkpqc = sum_i sum_j [ E(i - primaryOffset.x,j - primaryOffset.y, k) * I( secondaryStrideInPixelX*i + secondaryOffset.x - secondaryDilationRateX*secondaryKernelWidth/2 + secondaryDilationRateX*p,
+ *                                                                                                     secondaryStrideinPixelY*i + secondaryOffset.y - secondaryDilationRateY*secondaryKernelHeight/2 + secondaryDilationRateY*q, c) ]
+ *
+ *              where i goes over 0..W-1 and j goes over 0..H-1, (W,H) being width and height of E.
+ *              p in [0, secondaryKernelWidth-1]
+ *              q in [0, secondaryKernelHeight-1]
+ *              c in [0, inputeFeatureChannels/groups - 1]
+ *              k in [0, outputFeatureChannels]
+ *
+ *              and gradient with respect to bias
+ *
+ *              delta_E/delta_bk = sum_i sum_j [ E(i - primaryOffset.x,j - primaryOffset.y, k) ]
+ *
+ *              These gradients with respect to weights and bias are returned as buffers in MPSCNNConvolutionGradientState object passed in the encode call.
+ *              These are consumed by MPSCNNConvolution object's -updateWeightsAndBias:MPSCNNConvolutionGradientState* method for CPU side update and
+ *              encodeWeightsAndBiasUpdate:commandBuffer:MPSCNNConvolutionGradientState* method of MPSCNNConvolution object for GPU side update.
+ *              UPdated weights and biases are computed as
+ *
+ *                         Wkpqc_new = Wkpqc_old + delta_E/delta_Wkpqc
+ *                         bk_new = bk_old + delta_E/delta_bk
+ *
+ *              Note that MPSCNNConvolutionGradientState objects's buffers that contain gradients, for CPU side update, will only contain
+ *              valid data after command buffer is complete so
+ *              its only makes sense to call -updateWeightsAndBias method on MPSCNNConvolution objects after command bufer is
+ *              complete. One can achieve this by enqueueing a command buffer completion handler block that make this call.
+ *              Since MPSCNNConvolutionGradientState is used across command buffers i.e. its created in forward pass, consumed by  MPSCNNConvolutionGradient in backward pass in same command buffer and passed onto MPSCNNConvolution updateWeightsAndBias method
+ *              after completion of command buffer, it cannot be a temporary state.
+ *
+ *              In order to gaurantee consistency between forward pass (MPSCNNConvolution) and weights gradient computation in this filter, certain requirements
+ *              must be met.
+ *              1) Dimensions of loss gradient E from previous layer in backward pass must be equal to clipRect.size of corresponding MPSCNNConvolution in forward pass.
+ *                 This is to gaurantee that only those pixels for which weights/bias contributed in destination of forward pass end up contributing to weights/bias gradient update.
+ *                 If the dimension of loss gradient E from previous layer is not equal to clipRect.size of corresponding forward MPSCNNConvolution,
+ *                    i) one can insert a slice operation to extract out the region of size clipRect.size from appropriate offset in E and set primaryOffset = 0 Or
+ *                   ii) set primatryOffset to offset in E at which valid data starts and make sure data outside is zeroed.
+ *              2) secondaryOffset should be set to what offset property of MPSCNNConvolution was set to in forward pass.
+ *
+ *              Currently back propagation for gradients is only supported for regualar convolution. Back propagation
+ *              for depthwise convolution and sub-pixel convolution are not supported. So channelMultiplier and subPixelScaleFactor must be one.
+*/
+MPS_CLASS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), tvos(11.3))
+@interface  MPSCNNConvolutionGradient : MPSCNNGradientKernel
+
+/*! @property   sourceGradientFeatureChannels
+ *  @abstract   The number of feature channels per pixel in the gradient image (primarySource) of encode call. This is same is outputFeatureChannels
+ *              or the feature channels of destination image in forward convolution i.e. dataSource.descriptor.outputFeatureChannels
  */
--(void) encodeToCommandBuffer: (nonnull id <MTLCommandBuffer>) commandBuffer
-                  sourceImage: (MPSImage * __nonnull) sourceImage
-             destinationImage: (MPSImage * __nonnull) destinationImage
-                        state: (__autoreleasing MPSCNNConvolutionState * __nonnull * __nonnull) outState
-            MPS_SWIFT_NAME( encode(commandBuffer:sourceImage:destinationImage:MPSCNNConvolutionState:))
-            MPS_AVAILABLE_STARTING(macos(10.13), ios(11.0), tvos(11.0));
+@property(readonly, nonatomic) NSUInteger       sourceGradientFeatureChannels;
 
+/*! @property   sourceImageFeatureChannels
+ *  @abstract   The number of feature channels per pixel in the input image to forward convolution which is used here as secondarySource.
+ *              This is same as dataSource.descriptor.inputFeatureChannels. This is also the number of feature channels in destinatin image
+ *              here i.e. gradient with respect to data.
+ */
+@property(readonly, nonatomic) NSUInteger       sourceImageFeatureChannels;
 
-@end    /* MPSCNNConvolution */
+/*! @property   groups
+ *  @abstract   Number of groups input and output channels are divided into.
+ */
+@property(readonly, nonatomic) NSUInteger      groups;
+
+/*! @property   gradientOption
+ *  @abstract   Option to control which gradient to compute. Default is MPSCNNConvolutionGradientOptionAll
+ *              which means both gradient with respect to data and gradient with respect to weight and bias are computed.
+ */
+@property(readwrite, nonatomic) MPSCNNConvolutionGradientOption      gradientOption;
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
+@property   (readwrite, nonatomic) BOOL serializeWeightsAndBiases;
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
+/*! @abstract   CPU side reload. Reload the updated weights and biases from data provider into internal weights and bias buffers. Weights and biases
+ *              gradients needed for update are obtained from MPSCNNConvolutionGradientState object.
+ *
+ *  @param      dataSource         The data source which has been updated with weights and biases gradeint from MPSCNNConvolutionGradientState object
+ *                                 passed into MPSCNNConvolution and MPSCNNConvolutionGradient encode calls.
+ */
+-(void) reloadWeightsAndBiasesWithDataSource: (__nonnull id<MPSCNNConvolutionDataSource>) dataSource;
+
+/*! @abstract   GPU side reload. Reload the updated weights and biases from update buffer produced by application enqueued metal kernel into internal weights
+ *              and biases buffer. Weights and biases gradients needed for update are obtained from MPSCNNConvolutionGradientState object's gradientForWeights and gradientForBiases metal buffer.
+ *
+ *  @param      commandBuffer      Metal command buffer on which application update kernel was enqueued consuming MPSCNNConvolutionGradientState's gradientForWeights and gradientForBiases buffer
+ *                                 and producing updateBuffer metal buffer.
+ *  @param      weights       Buffer containing updated weights produced by application's update kernel.
+ *  @param      biases        Buffer containing updated biases produced by application's update kernel.
+ *
+ */
+-(void) reloadWeightsAndBiasesWithCommandBuffer: (__nonnull id<MTLCommandBuffer>) commandBuffer
+                                        weights: (__nonnull id<MTLBuffer>) weights
+                                         biases: (__nullable id<MTLBuffer>) biases;
+
+@end    /* MPSCNNConvolutionGradient */
 
 #pragma mark -
 #pragma mark MPSCNNFullyConnected layer
@@ -1086,6 +1044,49 @@
 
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
     
@@ -1221,6 +1222,11 @@
  */
 @property(readonly, nonatomic) NSUInteger      groups;
 
+/*! @abstract    Precision of accumulator used in convolution.
+ *  @discussion  See MPSNeuralNetworkTypes.h for discussion. Default is MPSNNConvolutionAccumulatorPrecisionOptionHalf.
+ */
+@property   (readwrite, nonatomic) MPSNNConvolutionAccumulatorPrecisionOption accumulatorPrecisionOption
+                                                    MPS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), tvos(11.3));
 
 /*!
  *  @abstract   Initializes a convolution transpose kernel
@@ -1233,8 +1239,7 @@
  *  @return     A valid MPSCNNConvolutionTranspose object.
  */
 -(nonnull instancetype) initWithDevice: (nonnull id <MTLDevice>) device
-                               weights: (nonnull id <MPSCNNConvolutionDataSource>) weights NS_DESIGNATED_INITIALIZER
-MPS_AVAILABLE_STARTING(macos(10.13), ios(11.0), tvos(11.0));
+                               weights: (nonnull id <MPSCNNConvolutionDataSource>) weights NS_DESIGNATED_INITIALIZER;
 
 /*
  * Use initWithDevice:convolutionDescriptor:kernelWeights:biasTerms instead
@@ -1243,8 +1248,7 @@
 
 /*! @abstract <NSSecureCoding> support */
 -(nullable instancetype) initWithCoder:(NSCoder * __nonnull)aDecoder
-                                device:(nonnull id <MTLDevice>) device NS_DESIGNATED_INITIALIZER
-MPS_AVAILABLE_STARTING(macos(10.13), ios(11.0), tvos(11.0));
+                                device:(nonnull id <MTLDevice>) device NS_DESIGNATED_INITIALIZER;
 
 /*! @abstract       Encode a MPSCNNKernel into a command Buffer. Create a texture to hold the result and return it.
  *  @discussion     In the first iteration on this method, encodeToCommandBuffer:sourceImage:destinationImage:
@@ -1262,7 +1266,7 @@
  *
  *  @param          commandBuffer       The command buffer
  *  @param          sourceImage         A MPSImage to use as the source images for the filter.
- *  @param          convolutionState    A valid MPSCNNConvolutionState from the MPSCNNConvoluton counterpart to this MPSCNNConvolutionTranspose.
+ *  @param          convolutionGradientState    A valid MPSCNNConvolutionGradientState from the MPSCNNConvoluton counterpart to this MPSCNNConvolutionTranspose.
  *                                      If there is no forward convolution counterpart, pass NULL here. This state affects the sizing
  *                                      the result.
  *  @result         A MPSImage or MPSTemporaryImage allocated per the destinationImageAllocator containing the output of the graph.
@@ -1272,9 +1276,29 @@
  */
 -(MPSImage * __nonnull) encodeToCommandBuffer: (nonnull id <MTLCommandBuffer>) commandBuffer
                                   sourceImage: (MPSImage *  __nonnull) sourceImage
-                             convolutionState: (MPSCNNConvolutionState * __nullable) convolutionState
-                    MPS_AVAILABLE_STARTING( macos(10.13), ios(11.0), tvos(11.0))
-                    MPS_SWIFT_NAME( encode(commandBuffer:sourceImage:convolutionState:));
+                     convolutionGradientState: (MPSCNNConvolutionGradientState * __nullable) convolutionGradientState
+                        MPS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), tvos(11.3))
+                        MPS_SWIFT_NAME( encode(commandBuffer:sourceImage:convolutionGradientState:));
+
+-(MPSImageBatch * __nonnull) encodeBatchToCommandBuffer: (nonnull id <MTLCommandBuffer>) commandBuffer
+                                           sourceImages: (MPSImageBatch *  __nonnull) sourceImage
+                              convolutionGradientStates: (MPSCNNConvolutionGradientStateBatch * __nullable) convolutionGradientState
+                        MPS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), tvos(11.3))
+                        MPS_SWIFT_NAME( encodeBatch(commandBuffer:sourceImages:convolutionGradientStates:));
+
+-(void) encodeToCommandBuffer: (nonnull id <MTLCommandBuffer>) commandBuffer
+                  sourceImage: (MPSImage *  __nonnull) sourceImage
+     convolutionGradientState: (MPSCNNConvolutionGradientState * __nullable) convolutionGradientState
+             destinationImage: (MPSImage * __nonnull) destinationImage
+                        MPS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), tvos(11.3))
+                        MPS_SWIFT_NAME(encode(commandBuffer:sourceImage:convolutionGradientState:destinationImage:));
+
+-(void) encodeBatchToCommandBuffer: (nonnull id <MTLCommandBuffer>) commandBuffer
+                      sourceImages: (MPSImageBatch *  __nonnull) sourceImage
+         convolutionGradientStates: (MPSCNNConvolutionGradientStateBatch * __nullable) convolutionGradientState
+                 destinationImages: (MPSImageBatch * __nonnull) destinationImage
+                        MPS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), tvos(11.3))
+                        MPS_SWIFT_NAME(encodeBatch(commandBuffer:sourceImages:convolutionGradientStates:destinationImages:));
 
 
 @end    /* MPSCNNConvolutionTranspose */
@@ -1434,8 +1458,7 @@
  *  @return     A new MPSKernel object, or nil if failure.
  */
 -(nullable instancetype) initWithCoder:(NSCoder * __nonnull)aDecoder
-                                device:(nonnull id <MTLDevice>) device NS_DESIGNATED_INITIALIZER
-            MPS_AVAILABLE_STARTING(macos(10.13), ios(11.0), tvos(11.0));
+                                device:(nonnull id <MTLDevice>) device NS_DESIGNATED_INITIALIZER;
 
 
 /*
@@ -1561,8 +1584,7 @@
  *  @return     A new MPSKernel object, or nil if failure.
  */
 -(nullable instancetype) initWithCoder:(NSCoder * __nonnull)aDecoder
-                                device:(nonnull id <MTLDevice>) device NS_DESIGNATED_INITIALIZER
-MPS_AVAILABLE_STARTING(macos(10.13), ios(11.0), tvos(11.0));
+                                device:(nonnull id <MTLDevice>) device NS_DESIGNATED_INITIALIZER;
 
 
 /*
diff -ruN /Applications/Xcode93-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSCNNDropout.h /Applications/Xcode93-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSCNNDropout.h
--- /Applications/Xcode93-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSCNNDropout.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode93-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSCNNDropout.h	2018-01-27 02:21:17.000000000 -0500
@@ -0,0 +1,198 @@
+//
+//  MPSCNNDropout.h
+//  MPS
+//
+//  Created by Anna Tikhonova on 9/7/17.
+//  Copyright © 2017 Apple. All rights reserved.
+//
+
+#ifndef MPSCNNDropout_h
+#define MPSCNNDropout_h
+
+#import <MPSNeuralNetwork/MPSCNNKernel.h>
+
+#ifdef __cplusplus
+extern "C" {
+#endif
+
+
+#pragma mark -
+#pragma mark MPSCNNDropoutGradientState
+
+/*!
+ *  @class      MPSCNNDropoutGradientState
+ *  @dependency This depends on Metal.framework.
+ *  @discussion The MPSCNNDropoutGradientState is used to hold the mask used by both
+ *              MPSCNNDropout forward filter and MPSCNNDropoutGradient backward filter.
+ *              The MPSCNNDropout forward filter populates the MPSCNNDropoutGradientState
+ *              object and the MPSCNNDropoutGradient backward filter consumes the state
+ *              object.
+ *
+ *              While the mask is stored internally, the mask data is accessible by the
+ *              user for debugging purposes via an accessor method.
+ */
+MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), tvos(11.3))
+@interface MPSCNNDropoutGradientState : MPSNNGradientState
+
+/*
+ * Use [MPSCNNDropout resultStateForSourceImage:...] or other variants instead
+ */
+-(nonnull instancetype) init NS_UNAVAILABLE;
+
+/*!
+ *  @abstract   Mask data accessor method.
+ *  @return     An autoreleased NSData object, containing the mask data.
+ *              The mask data is populated in the -encode call, thus the contents
+ *              are undefined until you -encode the filter.
+ *              Use for debugging purposes only.
+ *
+ *              In order to gaurantee that the mask data is correctly synchronized for CPU side access,
+ *              it is the application's responsibility to call the [gradientState synchronizeOnCommandBuffer:]
+ *              method before accessing the mask data.
+ */
+-(nonnull NSData*) maskData;
+
+@end
+
+#pragma mark -
+#pragma mark MPSCNNDropoutGradientStateBatch
+
+typedef NSArray<MPSCNNDropoutGradientState*> MPSCNNDropoutGradientStateBatch
+    MPS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), tvos(11.3));
+
+#pragma mark -
+#pragma mark MPSCNNDropout
+
+/*!
+ *  @class      MPSCNNDropout
+ *  @dependency This depends on Metal.framework
+ *  @discussion Dropout is a regularization technique used to prevent neural networks from
+ *              overfitting during training. With probability keepProbability, this filter
+ *              outputs the input element scaled by 1 / keepProbability. Otherwise, it
+ *              outputs 0. Each input element is kept or dropped independently. The scaling
+ *              is performed to keep the energy of the output unchanged.
+ */
+MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), tvos(11.3))
+@interface MPSCNNDropout : MPSCNNKernel
+
+/*! @property   keepProbability
+ *  @abstract   The probability that each element in the input is kept.
+ *              The valid range is (0.0f, 1.0f).
+ */
+@property (readonly, nonatomic) float keepProbability;
+
+/*! @property   seed
+ *  @abstract   The seed used to generate random numbers.
+ */
+@property (readonly, nonatomic) NSUInteger seed;
+
+/*! @property   maskStrideInPixels
+ *  @abstract   The mask stride in the x, y, and x dimensions, which
+ *              allows for the broadcasting the mask data.
+ *  @discussion The only valid values are 0 and 1 for each dimension.
+ *              For no broadcasting, set the values for each dimension
+ *              to 1. For broadcasting, set desired values to 0.
+ */
+@property (readonly, nonatomic) MTLSize maskStrideInPixels;
+
+/*
+ * You must use initWithDevice:keepProbability:seed:maskStrideInPixels: instead.
+ */
+-(nonnull instancetype) initWithDevice: (nonnull id <MTLDevice>) device NS_UNAVAILABLE;
+
+/*! @abstract <NSSecureCoding> support */
+-(nullable instancetype) initWithCoder: (NSCoder * __nonnull) aDecoder
+                                device: (nonnull id <MTLDevice>) device NS_DESIGNATED_INITIALIZER;
+
+/*! @abstract   Standard init with default properties per filter type.
+ *  @param      device              The device that the filter will be used on.
+ *  @param      keepProbability     The probability that each element in the input is kept.
+ *                                  The valid range is (0.0f, 1.0f).
+ *  @param      seed                The seed used to generate random numbers.
+ *  @param      maskStrideInPixels  The mask stride in the x, y, and z dimensions, which
+ *                                  allows for the broadcasting of mask data. The only valid
+ *                                  values are 0 and 1 for each dimension. For no
+ *                                  broadcasting, set the values for each dimension to 1.
+ *                                  For broadcasting, set desired values to 0.
+ *  @result     A valid MPSCNNDropout object or nil, if failure.
+ */
+-(nonnull instancetype) initWithDevice: (nonnull id <MTLDevice>) device
+                       keepProbability: (float) keepProbability
+                                  seed: (NSUInteger) seed
+                    maskStrideInPixels: (MTLSize) maskStrideInPixels NS_DESIGNATED_INITIALIZER;
+
+
+@end /* MPSCNNDroput */
+
+
+#pragma mark -
+#pragma mark MPSCNNDropoutGradient
+    
+/*!
+ *  @class      MPSCNNDropoutGradient
+ *  @dependency This depends on Metal.framework
+ *  @discussion This filter is the backward filter for the MPSCNNDropout forward filter.
+ *              It requires the mask data, along with all the associated parameters used
+ *              to generate the mask, from the forward pass. The mask is associated with
+ *              a MPSCNNDropoutGradientState object.
+ *
+ *              In this kernel, use the secondaryOffset to apply an offset to the mask data.
+ */
+MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), tvos(11.3))
+@interface MPSCNNDropoutGradient : MPSCNNGradientKernel
+
+/*! @property   keepProbability
+ *  @abstract   The probability that each element in the input is kept.
+ *              The valid range is (0.0f, 1.0f).
+ */
+@property (readonly, nonatomic) float keepProbability;
+
+/*! @property   seed
+ *  @abstract   The seed used to generate random numbers.
+ */
+@property (readonly, nonatomic) NSUInteger seed;
+
+/*! @property   maskStrideInPixels
+ *  @abstract   The mask stride in the x, y, and x dimensions, which
+ *              allows for the broadcasting the mask data.
+ *  @discussion The only valid values are 0 and 1 for each dimension.
+ *              For no broadcasting, set the values for each dimension
+ *              to 1. For broadcasting, set desired values to 0.
+ */
+@property (readonly, nonatomic) MTLSize maskStrideInPixels;
+
+/*
+ * You must use initWithDevice:keepProbability:seed:maskStrideInPixels: instead.
+ */
+-(nonnull instancetype) initWithDevice: (nonnull id <MTLDevice>) device NS_UNAVAILABLE;
+
+/*! @abstract <NSSecureCoding> support */
+-(nullable instancetype) initWithCoder: (NSCoder * __nonnull) aDecoder
+                                device: (nonnull id <MTLDevice>) device NS_DESIGNATED_INITIALIZER;
+
+/*! @abstract   Standard init with default properties per filter type.
+ *  @param      device              The device that the filter will be used on.
+ *  @param      keepProbability     The probability that each element in the input is kept.
+ *                                  The valid range is (0.0f, 1.0f).
+ *  @param      seed                The seed used to generate random numbers.
+ *  @param      maskStrideInPixels  The mask stride in the x, y, and z dimensions, which
+ *                                  allows for the broadcasting of mask data. The only valid
+ *                                  values are 0 and 1 for each dimension. For no
+ *                                  broadcasting, set the values for each dimension to 1.
+ *                                  For broadcasting, set desired values to 0.
+ *  @result     A valid MPSCNNDropoutGradient object or nil, if failure.
+ */
+-(nonnull instancetype) initWithDevice: (nonnull id <MTLDevice>) device
+                       keepProbability: (float) keepProbability
+                                  seed: (NSUInteger) seed
+                    maskStrideInPixels: (MTLSize) maskStrideInPixels NS_DESIGNATED_INITIALIZER;
+
+
+@end /* MPSCNNDroputGradient */
+
+
+#ifdef __cplusplus
+}
+#endif
+
+#endif /* MPSCNNDropout_h */
diff -ruN /Applications/Xcode93-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSCNNInstanceNormalization.h /Applications/Xcode93-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSCNNInstanceNormalization.h
--- /Applications/Xcode93-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSCNNInstanceNormalization.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode93-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSCNNInstanceNormalization.h	2018-01-27 02:21:17.000000000 -0500
@@ -0,0 +1,224 @@
+#ifndef MPSCNNInstanceNormalization_h
+#define MPSCNNInstanceNormalization_h
+
+#include <MPSNeuralNetwork/MPSCNNKernel.h>
+
+#ifdef __cplusplus
+extern "C" {
+#endif
+   
+
+
+/*!
+ *  @class      MPSCNNInstanceNormalizationGradientState
+ *  @dependency This depends on Metal.framework
+ *  @discussion A state to hold information necessary to execute a gradient
+ *              pass for MPSCNNInstanceNormalization.  Gradient states should
+ *              be created by using the forward kernel's methods.  This will
+ *              ensure that the state captures all information necessary to
+ *              execute the corresponding gradient pass.
+ */
+MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), tvos(11.3))
+@interface MPSCNNInstanceNormalizationGradientState : MPSNNGradientState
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
+
+/*!
+ *  @property   The MTLBuffer containing the gradient values for gamma and beta.
+ *              The gradient values for gamma and beta are located at offsets
+ *              from [gradientForGammaAndBeta contents] given by gradientForGammaOffset
+ *              and gradientForBiasOffset.  These offsets are in elements of 32-bit
+ *              floating point numbers.
+ */
+@property (readonly, nonatomic) __nonnull id<MTLBuffer> gradientForGammaAndBeta;
+
+/*! @property   The offset into gradientForGammaAndBeta at which to begin reading
+ *              gradient values for gamma.
+ */
+@property (readonly, nonatomic) NSUInteger gradientForGammaOffset;
+
+/*! @property   The offset into gradientForGammaAndBeta at which to begin reading
+ *              gradient values for beta.
+ */
+@property (readonly, nonatomic) NSUInteger gradientForBetaOffset;
+
+/*!
+ *  Unavailable.  Use MPSCNNInstanceNormalization state creation methods.
+ */
++(nonnull instancetype) temporaryStateWithCommandBuffer: (__nonnull id <MTLCommandBuffer>) cmdBuf
+                                      textureDescriptor: (MTLTextureDescriptor * __nonnull) descriptor NS_UNAVAILABLE;
+
+/*!
+ *  Unavailable.  Use MPSCNNInstanceNormalization state creation methods.
+ */
+-(nonnull instancetype) initWithDevice: (__nonnull id <MTLDevice>) device
+                     textureDescriptor: (MTLTextureDescriptor * __nonnull) descriptor NS_UNAVAILABLE;
+
+/*!
+ *  Unavailable.  Use MPSCNNInstanceNormalization state creation methods.
+ */
+-(nonnull instancetype) initWithResource: (__nullable id <MTLResource>) resource NS_UNAVAILABLE;
+
+@end    /* MPSCNNInstanceNormalizationGradientState */
+    
+/*! @protocol   MPSCNNInstanceNormalizationDataSource
+ *  @abstract   The MPSCNNInstanceNormalizationDataSource protocol declares the methods that an
+ *              instance of MPSCNNInstanceNormalization uses to initialize the
+ *              scale factors (gamma) and bias terms (beta).
+ */
+MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), tvos(11.3))
+@protocol MPSCNNInstanceNormalizationDataSource <NSObject>
+
+@required
+    /*!
+     *  @abstract   Return an NSData object containing the scale factors and bias terms to apply
+     *              to the normalized result.  If NULL is returned no scaling will
+     *              be applied.
+     *  @discussion The underlying data pointer, if non-NULL, must be page aligned.  No copy will
+     *              be performed.
+     */
+    -(nullable NSData*) gammaAndBeta;
+    
+    /*!
+     *  @property   The offset into the 'gammaAndBeta' buffer at which to begin reading
+     *              values for the scale factors, gamma.
+     */
+    @property (readonly, nonatomic) NSUInteger gammaOffset;
+    
+    /*!
+     *  @property   The offset into the 'gammaAndBeta' buffer at which to begin reading
+     *              values for the bias terms, beta.
+     */
+    @property (readonly, nonatomic) NSUInteger betaOffset;
+    
+    /*!
+     *  @property   The number of feature channels over which to normalize.
+     */
+    @property (readonly, nonatomic) NSUInteger numberOfFeatureChannels;
+    
+@optional
+    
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
+     */
+    -(MPSCNNInstanceNormalizationGradientState * __nonnull) updateGammaAndBetaWithCommandBuffer: (nullable id<MTLCommandBuffer>) commandBuffer
+                                                                     instanceNormalizationState: (MPSCNNInstanceNormalizationGradientState* __nonnull) instanceNormalizationState;
+    
+    /*!
+     *  Optional NSSecureCoding compatibility.
+     */
+    - (void)encodeWithCoder:(NSCoder * __nonnull)aCoder;
+    
+    - (nullable instancetype)initWithCoder:(NSCoder * __nonnull)aDecoder; // NS_DESIGNATED_INITIALIZER
+    
+    @property (class, readonly) BOOL supportsSecureCoding;
+@end    // MPSCNNInstanceNormalizationDataSource
+    
+/*!
+ *  @class      MPSCNNInstanceNormalization
+ *  @dependency This depends on Metal.framework
+ *  @discussion This kernel normalizes each image, on a per-channel basis, to
+ *              have zero mean and unit variance:
+ *
+ *              for each image:
+ *                  for each channel:
+ *                      y = (x - mean) * gamma / sqrt(variance + epsilon) + beta;
+ */
+MPS_CLASS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), tvos(11.3))
+@interface MPSCNNInstanceNormalization : MPSCNNKernel
+/*! @property   epsilon
+ *  @abstract   The epsilon value used to bias the variance when normalizing.
+ */
+@property(readwrite, nonatomic) float       epsilon;
+
+/*! @abstract   Property to control serialization of gamma and beta terms.  If YES
+ *              gamma and beta terms will be serialized upon execution of encodeWithCoder.
+ *              If NO then gamma and beta terms will not be serialized.
+ *              Default value is YES.
+ */
+@property   (readwrite, nonatomic) BOOL serializeGammaAndBeta;
+
+/*!
+ *  @abstract   Initialize a MPSCNNInstanceNormalization kernel on a device.
+ *  @param      dataSource  An object conforming to the MPSCNNInstanceNormalizationDataSource
+ *                          protocol which
+ */
+-(nonnull instancetype) initWithDevice: (nonnull id <MTLDevice>) device
+                            dataSource: (nonnull id<MPSCNNInstanceNormalizationDataSource>) dataSource NS_DESIGNATED_INITIALIZER;
+
+/*!
+ * Use initWithDevice:dataSource instead
+ */
+-(nonnull instancetype) initWithDevice: (nonnull id <MTLDevice>) device NS_UNAVAILABLE;
+
+/*! @abstract NSSecureCoding compatability
+ *  @discussion While the standard NSSecureCoding/NSCoding method
+ *              -initWithCoder: should work, since the file can't
+ *              know which device your data is allocated on, we
+ *              have to guess and may guess incorrectly.  To avoid
+ *              that problem, use initWithCoder:device instead.
+ *  @param      aDecoder    The NSCoder subclass with your serialized MPSKernel
+ *  @param      device      The MTLDevice on which to make the MPSKernel
+ *  @return     A new MPSCNNInstanceNormalization object, or nil if failure.
+ */
+-(nullable instancetype) initWithCoder:(NSCoder * __nonnull)aDecoder
+                                device:(nonnull id <MTLDevice>) device NS_DESIGNATED_INITIALIZER;
+
+/*!
+ *  @abstract   Reload data using a data source.
+ *
+ *  @param      dataSource  The data source which will provide the gamma and beta terms
+ *                          to scale and bias the normalized result respectively.
+ */
+-(void) reloadDataSource: (__nonnull id<MPSCNNInstanceNormalizationDataSource>) dataSource;
+
+/*!
+ *  @abstract   Return a MPSCNNInstanceNormalizationGradientState object for the provided
+ *              source image, source states, and destination image.
+ */
+-(MPSCNNInstanceNormalizationGradientState * __nullable) resultStateForSourceImage: (MPSImage *__nonnull) sourceImage
+                                                                      sourceStates: (NSArray <MPSState *> *__nullable) sourceStates
+                                                                  destinationImage: (MPSImage * __nonnull) destinationImage;
+@end    /* MPSCNNInstanceNormalization */
+
+/*!
+ *  @class      MPSCNNInstanceNormalizationGradient
+ *  @dependency This depends on Metal.framework
+ *  @discussion This kernel executes a gradient pass corresponding to MPSCNNInstanceNormalization.
+ *
+ */
+MPS_CLASS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), tvos(11.3))
+@interface MPSCNNInstanceNormalizationGradient : MPSCNNGradientKernel
+
+@end    /* MPSCNNInstanceNormalizationGradient */
+    
+typedef NSArray<MPSCNNInstanceNormalizationGradientState*>  MPSCNNInstanceNormalizationGradientStateBatch
+    MPS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), tvos(11.3));
+#ifdef __cplusplus
+}
+#endif
+
+
+#endif /* MPSCNNInstanceNormalization_h */
+
diff -ruN /Applications/Xcode93-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSCNNKernel.h /Applications/Xcode93-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSCNNKernel.h
--- /Applications/Xcode93-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSCNNKernel.h	2018-01-10 23:23:45.000000000 -0500
+++ /Applications/Xcode93-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSCNNKernel.h	2018-01-27 02:21:17.000000000 -0500
@@ -12,8 +12,8 @@
 #include <MPSCore/MPSKernel.h>
 #include <MPSCore/MPSImage.h>
 #include <MPSNeuralNetwork/MPSNeuralNetworkTypes.h>
+#include <MPSNeuralNetwork/MPSNNGradientState.h>
 
-@class MPSState;
 
 /*!
  *  @class      MPSCNNKernel
@@ -109,13 +109,40 @@
  *              Note that this offset applies independently to each image when the MPSImage
  *              is a container for multiple images and the MPSCNNKernel is processing multiple images (clipRect.size.depth > 1).
  *              The default value is 0 and any value specifed shall be a multiple of 4. If MPSKernel outputs N channels,
- *              destination image MUST have at least destinationFeatureChannelOffset + N channels. Using a destination
- *              image with insufficient number of feature channels result in an error.
- *              E.g. if the MPSCNNConvolution outputs 32 channels, and destination has 64 channels, then it is an error to set
+ *              the destination image MUST have at least destinationFeatureChannelOffset + N channels. Using a destination
+ *              image with insufficient number of feature channels will result in an error.
+ *              E.g. if the MPSCNNConvolution outputs 32 channels, and the destination has 64 channels, then it is an error to set
  *              destinationFeatureChannelOffset > 32.
  */
 @property (readwrite, nonatomic) NSUInteger              destinationFeatureChannelOffset;
 
+/*! @property   sourceFeatureChannelOffset
+ *  @abstract   The number of channels in the source MPSImage to skip before reading the input.
+ *  @discussion This is the starting offset into the source image in the feature channel dimension
+ *              at which source data is read. Unit: feature channels
+ *              This allows an application to read a subset of all the channels in MPSImage as input of MPSKernel.
+ *              E.g. Suppose MPSImage has 24 channels and a MPSKernel needs to read 8 channels. If
+ *              we want channels 8 to 15 of this MPSImage to be used as input, we can set sourceFeatureChannelOffset = 8.
+ *              Note that this offset applies independently to each image when the MPSImage
+ *              is a container for multiple images and the MPSCNNKernel is processing multiple images (clipRect.size.depth > 1).
+ *              The default value is 0 and any value specifed shall be a multiple of 4. If MPSKernel inputs N channels,
+ *              the source image MUST have at least sourceFeatureChannelOffset + N channels. Using a source
+ *              image with insufficient number of feature channels will result in an error.
+ *              E.g. if the MPSCNNConvolution inputs 32 channels, and the source has 64 channels, then it is an error to set
+ *              sourceFeatureChannelOffset > 32.
+ */
+@property (readwrite, nonatomic) NSUInteger              sourceFeatureChannelOffset;
+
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
@@ -175,12 +202,23 @@
  */
 @property(readonly, nonatomic) NSUInteger               strideInPixelsY;
 
+/*! @property   dilationRateX
+ *  @abstract   Stride in source coordinates from one kernel tap to the next in the X dimension.
+ */
+@property(readonly, nonatomic) NSUInteger               dilationRateX;
+
+/*! @property   dilationRate
+ *  @abstract   Stride in source coordinates from one kernel tap to the next in the Y dimension.
+ */
+@property(readonly, nonatomic) NSUInteger               dilationRateY;
+
+
 /*! @property   isBackwards
  *  @abstract   YES if the filter operates backwards.
  *  @discussion This influences how strideInPixelsX/Y should be interpreted. 
  *              Most filters either have stride 1 or are reducing, meaning that
  *              the result image is smaller than the original by roughly a factor
- *              of the stride.  A few "backward" filters (e.g unpooling) are intended
+ *              of the stride.  A few "backward" filters (e.g convolution transpose) are intended
  *              to "undo" the effects of an earlier forward filter, and so 
  *              enlarge the image. The stride is in the destination coordinate frame
  *              rather than the source coordinate frame.
@@ -188,6 +226,10 @@
 @property(readonly, nonatomic) BOOL                     isBackwards
                     MPS_AVAILABLE_STARTING( macos(10.13), ios(11.0), tvos(11.0));
 
+/*! @abstract   Returns true if the -encode call modifies the state object it accepts.  */
+@property (readonly, nonatomic) BOOL                    isStateModified
+                    MPS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), tvos(11.3));
+
 /*! @property   padding
  *  @abstract   The padding method used by the filter
  *  @discussion This influences how the destination image is sized and how
@@ -204,6 +246,7 @@
                     MPS_AVAILABLE_STARTING( macos(10.13), ios(11.0), tvos(11.0));
 
 
+
 /*! @abstract NSSecureCoding compatability
  *  @discussion While the standard NSSecureCoding/NSCoding method
  *              -initWithCoder: should work, since the file can't
@@ -212,26 +255,69 @@
  *              that problem, use initWithCoder:device instead.
  *  @param      aDecoder    The NSCoder subclass with your serialized MPSKernel
  *  @param      device      The MTLDevice on which to make the MPSKernel
- *  @return     A new MPSKernel object, or nil if failure.
- */
+ *  @return     A new MPSKernel object, or nil if failure. */
 -(nullable instancetype) initWithCoder:(NSCoder * __nonnull)aDecoder
                                 device:(nonnull id <MTLDevice>) device NS_DESIGNATED_INITIALIZER
                             MPS_AVAILABLE_STARTING(macos(10.13), ios(11.0), tvos(11.0));
 
 
-/*!
- *  @abstract   Encode a MPSCNNKernel into a command Buffer.  The operation shall proceed out-of-place.
+/*! @abstract   Encode a MPSCNNKernel into a command Buffer.  The operation shall proceed out-of-place.
  *  @discussion This is the older style of encode which reads the offset, doesn't change it,
  *              and ignores the padding method.
  *  @param      commandBuffer       A valid MTLCommandBuffer to receive the encoded filter
  *  @param      sourceImage         A valid MPSImage object containing the source image.
  *  @param      destinationImage    A valid MPSImage to be overwritten by result image. destinationImage may not alias sourceImage.
- */
+*/
 -(void) encodeToCommandBuffer: (nonnull id <MTLCommandBuffer>) commandBuffer
                   sourceImage: (MPSImage * __nonnull) sourceImage
              destinationImage: (MPSImage * __nonnull) destinationImage
                 MPS_SWIFT_NAME( encode(commandBuffer:sourceImage:destinationImage:));
 
+/*! @abstract   Encode a MPSCNNKernel with a destination state into a command Buffer.
+ *  @discussion This is typically used during training. The state is commonly a MPSNNGradientState.
+ *              Please see -resultStateForSourceImages:SourceStates: and batch+temporary variants.
+ *  @param      commandBuffer       A valid MTLCommandBuffer to receive the encoded filter
+ *  @param      sourceImage         A valid MPSImage object containing the source image.
+ *  @param      destinationState    A state to be overwritten by additional state information.
+ *  @param      destinationImage    A valid MPSImage to be overwritten by result image. destinationImage may not alias sourceImage. */
+-(void) encodeToCommandBuffer: (nonnull id <MTLCommandBuffer>) commandBuffer
+                  sourceImage: (MPSImage * __nonnull) sourceImage
+             destinationState: (MPSState * __nonnull) destinationState
+             destinationImage: (MPSImage * __nonnull) destinationImage
+    MPS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), tvos(11.3))
+    MPS_SWIFT_NAME( encode(commandBuffer:sourceImage:destinationState:destinationImage:));
+
+/*! @abstract   Encode a MPSCNNKernel into a command Buffer.  The operation shall proceed out-of-place.
+ *  @discussion This is the older style of encode which reads the offset, doesn't change it,
+ *              and ignores the padding method.
+ *  @param      commandBuffer       A valid MTLCommandBuffer to receive the encoded filter
+ *  @param      sourceImages        A valid MPSImage object containing the source images.
+ *  @param      destinationImages   A valid MPSImage to be overwritten by result images.
+ *                                  destinationImages may not alias sourceImages, even at different
+ *                                  indices. */
+-(void) encodeBatchToCommandBuffer: (nonnull id <MTLCommandBuffer>) commandBuffer
+                      sourceImages: (MPSImageBatch * __nonnull) sourceImages
+                 destinationImages: (MPSImageBatch * __nonnull) destinationImages
+                MPS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), tvos(11.3))
+                MPS_SWIFT_NAME( encodeBatch(commandBuffer:sourceImages:destinationImages:));
+
+/*! @abstract   Encode a MPSCNNKernel with a destination state into a command Buffer.
+ *  @discussion This is typically used during training. The state is commonly a MPSNNGradientState.
+ *              Please see -resultStateForSourceImages:SourceStates:destinationImage and batch+temporary variants.
+ *  @param      commandBuffer       A valid MTLCommandBuffer to receive the encoded filter
+ *  @param      sourceImages        A valid MPSImage object containing the source images.
+ *  @param      destinationStates   A list of states to be overwritten by results
+ *  @param      destinationImages   A valid MPSImage to be overwritten by result images.
+ *                                  destinationImages may not alias sourceImages, even at different
+ *                                  indices. */
+-(void) encodeBatchToCommandBuffer: (nonnull id <MTLCommandBuffer>) commandBuffer
+                      sourceImages: (MPSImageBatch * __nonnull) sourceImages
+                 destinationStates: (MPSStateBatch * __nullable) destinationStates
+                 destinationImages: (MPSImageBatch * __nonnull) destinationImages
+                MPS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), tvos(11.3))    // added in .5 support update
+                MPS_SWIFT_NAME( encodeBatch(commandBuffer:sourceImages:destinationStates:destinationImages:));
+
+
 /*! @abstract       Encode a MPSCNNKernel into a command Buffer. Create a texture to hold the result and return it.
  *  @discussion     In the first iteration on this method, encodeToCommandBuffer:sourceImage:destinationImage:
  *                  some work was left for the developer to do in the form of correctly setting the offset property
@@ -242,9 +328,35 @@
  *
  *                  This method uses the MPSNNPadding padding property to figure out how to size
  *                  the result image and to set the offset property. See discussion in MPSNeuralNetworkTypes.h.
+ *                  All images in a batch must have MPSImage.numberOfImages = 1.
+ *
+ *  @param          commandBuffer       The command buffer
+ *  @param          sourceImage         A MPSImage to use as the source images for the filter.
+ *  @result         A MPSImage or MPSTemporaryImage allocated per the destinationImageAllocator containing the output of the graph.
+ *                  The offset property will be adjusted to reflect the offset used during the encode.
+ *                  The returned image will be automatically released when the command buffer completes. If you want to
+ *                  keep it around for longer, retain the image. (ARC will do this for you if you use it later.)
+ */
+-(MPSImage * __nonnull) encodeToCommandBuffer: (nonnull id <MTLCommandBuffer>) commandBuffer
+                                  sourceImage: (MPSImage *  __nonnull) sourceImage
+                    MPS_AVAILABLE_STARTING( macos(10.13), ios(11.0), tvos(11.0))
+                    MPS_SWIFT_NAME( encode(commandBuffer:sourceImage:));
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
  *
  *  @param          commandBuffer       The command buffer
  *  @param          sourceImage         A MPSImage to use as the source images for the filter.
+ *  @param          outState            A new state object is returned here.
  *  @result         A MPSImage or MPSTemporaryImage allocated per the destinationImageAllocator containing the output of the graph.
  *                  The offset property will be adjusted to reflect the offset used during the encode.
  *                  The returned image will be automatically released when the command buffer completes. If you want to
@@ -252,8 +364,339 @@
  */
 -(MPSImage * __nonnull) encodeToCommandBuffer: (nonnull id <MTLCommandBuffer>) commandBuffer
                                   sourceImage: (MPSImage *  __nonnull) sourceImage
-                MPS_AVAILABLE_STARTING( macos(10.13), ios(11.0), tvos(11.0))
-                MPS_SWIFT_NAME( encode(commandBuffer:sourceImage:));
+                             destinationState: (__autoreleasing MPSState * __nullable * __nonnull) outState
+                  destinationStateIsTemporary: (BOOL) isTemporary
+        MPS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), tvos(11.3))
+        MPS_SWIFT_NAME( encode(commandBuffer:sourceImage:destinationState:destinationStateIsTemporary:));
+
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
+ *                  the result image and to set the offset property. See discussion in MPSNeuralNetworkTypes.h.
+ *                  All images in a batch must have MPSImage.numberOfImages = 1.
+ *
+ *  @param          commandBuffer       The command buffer
+ *  @param          sourceImages         A MPSImages to use as the source images for the filter.
+ *  @result         An array of MPSImages or MPSTemporaryImages allocated per the destinationImageAllocator
+ *                  containing the output of the graph. The offset property will be adjusted to reflect the
+ *                  offset used during the encode. The returned images will be automatically released when
+ *                  the command buffer completes. If you want to keep them around for longer, retain the images.
+ */
+-(MPSImageBatch * __nonnull) encodeBatchToCommandBuffer: (nonnull id <MTLCommandBuffer>) commandBuffer
+                                           sourceImages: (MPSImageBatch *  __nonnull) sourceImages
+                        MPS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), tvos(11.3))
+                        MPS_SWIFT_NAME( encodeBatch(commandBuffer:sourceImages:));
+
+/*! @abstract       Encode a MPSCNNKernel into a command Buffer. Create a MPSImageBatch and MPSStateBatch to hold the results and return them.
+ *  @discussion     In the first iteration on this method, encodeToCommandBuffer:sourceImage:destinationImage:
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
+ *                  Usage:
+ *                  @code
+ *                  MPSStateBatch * outStates = nil;    // autoreleased
+ *                  MPSImageBatch * result = [k encodeBatchToCommandBuffer: cmdBuf
+ *                                                            sourceImages: sourceImages
+ *                                                       destinationStates: &outStates ];
+ *                  @endcode
+ *
+ *  @param          commandBuffer       The command buffer
+ *  @param          sourceImages         A MPSImages to use as the source images for the filter.
+ *  @param          outStates            A pointer to storage to hold a MPSStateBatch* where output states are returned
+ *  @result         An array of MPSImages or MPSTemporaryImages allocated per the destinationImageAllocator
+ *                  containing the output of the graph. The offset property will be adjusted to reflect the
+ *                  offset used during the encode. The returned images will be automatically released when
+ *                  the command buffer completes. If you want to keep them around for longer, retain the images.
+ */
+-(MPSImageBatch * __nonnull) encodeBatchToCommandBuffer: (nonnull id <MTLCommandBuffer>) commandBuffer
+                                           sourceImages: (MPSImageBatch *  __nonnull) sourceImages
+                                      destinationStates: (__autoreleasing MPSStateBatch * __nullable * __nonnull) outStates
+                            destinationStateIsTemporary: (BOOL) isTemporary
+                MPS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), tvos(11.3))  // added in .5 support update
+                MPS_SWIFT_NAME( encodeBatch(commandBuffer:sourceImages:destinationStates:destinationStateIsTemporary:));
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
+-(MPSState * __nullable) resultStateForSourceImage: (MPSImage *__nonnull) sourceImage
+                                      sourceStates: (NSArray <MPSState *> *__nullable) sourceStates
+                                  destinationImage: (MPSImage *__nonnull) destinationImage
+                        MPS_SWIFT_NAME( resultState(sourceImage:sourceStates:destinationImage:))
+                        MPS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), tvos(11.3));
+-(MPSStateBatch * __nullable) resultStateBatchForSourceImage: (MPSImageBatch * __nonnull) sourceImage
+                                                sourceStates: (NSArray<MPSStateBatch *> * __nullable) sourceStates
+                                            destinationImage: (MPSImageBatch *__nonnull) destinationImage
+                        MPS_SWIFT_NAME( resultStateBatch(sourceImage:sourceStates:destinationImage:))
+                        MPS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), tvos(11.3));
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
+                                                  sourceImage: (MPSImage *__nonnull) sourceImage
+                                                 sourceStates: (NSArray <MPSState *> *__nullable) sourceStates
+                                             destinationImage: (MPSImage *__nonnull) destinationImage
+                         MPS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), tvos(11.3))
+                         MPS_SWIFT_NAME( temporaryResultState(commandBuffer:sourceImage:sourceStates:destinationImage:));
+-(MPSStateBatch * __nullable) temporaryResultStateBatchForCommandBuffer: (nonnull id <MTLCommandBuffer>) commandBuffer
+                                                            sourceImage: (MPSImageBatch *__nonnull) sourceImage
+                                                           sourceStates: (NSArray <MPSStateBatch *> *__nullable) sourceStates
+                                                       destinationImage: (MPSImageBatch *__nonnull) destinationImage
+                            MPS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), tvos(11.3))
+                            MPS_SWIFT_NAME( temporaryResultStateBatch(commandBuffer:sourceImage:sourceStates:destinationImage:));
+
+/*! @abstract   Returns YES if the same state is used for every operation in a batch
+ *  @discussion If NO, then each image in a MPSImageBatch will need a corresponding
+ *              (and different) state to go with it. Set to YES to avoid allocating
+ *              redundant state in the case when the same state is used all the time.
+ *              Default: NO    */
+-(BOOL)     isResultStateReusedAcrossBatch MPS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), tvos(11.3));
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
+-(BOOL)     appendBatchBarrier MPS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), tvos(11.3));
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
+                                MPS_AVAILABLE_STARTING( macos(10.13), ios(11.0), tvos(11.0))
+                                MPS_SWIFT_NAME( destinationImageDescriptor(sourceImages:sourceStates:));
 
 @end
 
@@ -325,6 +768,60 @@
  */
 @property (readwrite, nonatomic) NSUInteger              destinationFeatureChannelOffset;
 
+/*! @property   primarySourceFeatureChannelOffset
+ *  @abstract   The number of channels in the primary source MPSImage to skip before reading the input.
+ *  @discussion This is the starting offset into the primary source image in the feature channel dimension
+ *              at which source data is read. Unit: feature channels
+ *              This allows an application to read a subset of all the channels in MPSImage as input of MPSKernel.
+ *              E.g. Suppose MPSImage has 24 channels and a MPSKernel needs to read 8 channels. If
+ *              we want channels 8 to 15 of this MPSImage to be used as input, we can set primarySourceFeatureChannelOffset = 8.
+ *              Note that this offset applies independently to each image when the MPSImage
+ *              is a container for multiple images and the MPSCNNKernel is processing multiple images (clipRect.size.depth > 1).
+ *              The default value is 0 and any value specifed shall be a multiple of 4. If MPSKernel inputs N channels,
+ *              the source image MUST have at least primarySourceFeatureChannelOffset + N channels. Using a source
+ *              image with insufficient number of feature channels will result in an error.
+ *              E.g. if the MPSCNNConvolution inputs 32 channels, and the source has 64 channels, then it is an error to set
+ *              primarySourceFeatureChannelOffset > 32.
+ */
+@property (readwrite, nonatomic) NSUInteger              primarySourceFeatureChannelOffset MPS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), tvos(11.3));
+
+/*! @property   secondarySourceFeatureChannelOffset
+ *  @abstract   The number of channels in the secondary source MPSImage to skip before reading the input.
+ *  @discussion This is the starting offset into the secondary source image in the feature channel dimension
+ *              at which source data is read. Unit: feature channels
+ *              This allows an application to read a subset of all the channels in MPSImage as input of MPSKernel.
+ *              E.g. Suppose MPSImage has 24 channels and a MPSKernel needs to read 8 channels. If
+ *              we want channels 8 to 15 of this MPSImage to be used as input, we can set secondarySourceFeatureChannelOffset = 8.
+ *              Note that this offset applies independently to each image when the MPSImage
+ *              is a container for multiple images and the MPSCNNKernel is processing multiple images (clipRect.size.depth > 1).
+ *              The default value is 0 and any value specifed shall be a multiple of 4. If MPSKernel inputs N channels,
+ *              the source image MUST have at least primarySourceFeatureChannelOffset + N channels. Using a source
+ *              image with insufficient number of feature channels will result in an error.
+ *              E.g. if the MPSCNNConvolution inputs 32 channels, and the source has 64 channels, then it is an error to set
+ *              primarySourceFeatureChannelOffset > 32.
+ */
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
+
 /*! @property   primaryEdgeMode
  *  @abstract   The MPSImageEdgeMode to use when texture reads stray off the edge of the primary source image
  *  @discussion Most MPSKernel objects can read off the edge of the source image. This can happen
@@ -347,49 +844,89 @@
  */
 @property (readwrite, nonatomic) MPSImageEdgeMode        secondaryEdgeMode;
 
-/*! @property   kernelWidth
- *  @abstract   The width of the MPSCNNKernel filter window
+/*! @property   primaryKernelWidth
+ *  @abstract   The width of the MPSCNNBinaryKernel filter window
  *  @discussion This is the horizontal diameter of the region read by the filter for each
  *              result pixel. If the MPSCNNKernel does not have a filter window, then
  *              1 will be returned.
  */
-@property (readonly, nonatomic) NSUInteger              kernelWidth;
+@property (readonly, nonatomic) NSUInteger              primaryKernelWidth MPS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), tvos(11.3));
 
-/*! @property   kernelHeight
- *  @abstract   The height of the MPSCNNKernel filter window
+/*! @property   primaryKernelHeight
+ *  @abstract   The height of the MPSCNNBinaryKernel filter window
  *  @discussion This is the vertical diameter of the region read by the filter for each
  *              result pixel. If the MPSCNNKernel does not have a filter window, then
  *              1 will be returned.
  */
-@property (readonly, nonatomic) NSUInteger              kernelHeight;
+@property (readonly, nonatomic) NSUInteger              primaryKernelHeight MPS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), tvos(11.3));
+
+/*! @property   kernelWidth
+ *  @abstract   The width of the MPSCNNBinaryKernel filter window for the second image source
+ *  @discussion This is the horizontal diameter of the region read by the filter for each
+ *              result pixel. If the MPSCNNBinaryKernel does not have a filter window, then
+ *              1 will be returned.
+ */
+@property (readonly, nonatomic) NSUInteger              secondaryKernelWidth MPS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), tvos(11.3));
+
+/*! @property   kernelHeight
+ *  @abstract   The height of the MPSCNNBinaryKernel filter window for the second image source
+ *  @discussion This is the vertical diameter of the region read by the filter for each
+ *              result pixel. If the MPSCNNBinaryKernel does not have a filter window, then
+ *              1 will be returned.
+ */
+@property (readonly, nonatomic) NSUInteger              secondaryKernelHeight MPS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), tvos(11.3));
+
 
 /*! @property   primaryStrideInPixelsX
  *  @abstract   The downsampling (or upsampling if a backwards filter) factor in the horizontal dimension
  *              for the primary source image
  *  @discussion If the filter does not do up or downsampling, 1 is returned.
  */
-@property(readonly, nonatomic) NSUInteger               primaryStrideInPixelsX;
+@property(readwrite, nonatomic) NSUInteger              primaryStrideInPixelsX MPS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), tvos(11.3));
 
 /*! @property   primaryStrideInPixelsY
  *  @abstract   The downsampling (or upsampling if a backwards filter) factor in the vertical dimension
  *              for the primary source image
  *  @discussion If the filter does not do up or downsampling, 1 is returned.
  */
-@property(readonly, nonatomic) NSUInteger               primaryStrideInPixelsY;
+@property(readwrite, nonatomic) NSUInteger              primaryStrideInPixelsY MPS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), tvos(11.3));
 
 /*! @property   secondaryStrideInPixelsX
  *  @abstract   The downsampling (or upsampling if a backwards filter) factor in the horizontal dimension
  *              for the secondary source image
  *  @discussion If the filter does not do up or downsampling, 1 is returned.
  */
-@property(readonly, nonatomic) NSUInteger               secondaryStrideInPixelsX;
+@property(readwrite, nonatomic) NSUInteger              secondaryStrideInPixelsX MPS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), tvos(11.3));
 
 /*! @property   secondaryStrideInPixelsY
  *  @abstract   The downsampling (or upsampling if a backwards filter) factor in the vertical dimension
  *              for the secondary source image
  *  @discussion If the filter does not do up or downsampling, 1 is returned.
  */
-@property(readonly, nonatomic) NSUInteger               secondaryStrideInPixelsY;
+@property(readwrite, nonatomic) NSUInteger              secondaryStrideInPixelsY MPS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), tvos(11.3));
+
+/*! @property   dilationRateX
+ *  @abstract   Stride in source coordinates from one kernel tap to the next in the X dimension.
+ */
+@property(readonly, nonatomic) NSUInteger               primaryDilationRateX MPS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), tvos(11.3));
+
+/*! @property   dilationRate
+ *  @abstract   Stride in source coordinates from one kernel tap to the next in the Y dimension.
+ */
+@property(readonly, nonatomic) NSUInteger               primaryDilationRateY MPS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), tvos(11.3));
+
+/*! @property   dilationRateX
+ *  @abstract   Stride in source coordinates from one kernel tap to the next in the X dimension.
+ *  @discussion As applied to the secondary source image.
+ */
+@property(readonly, nonatomic) NSUInteger               secondaryDilationRateX MPS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), tvos(11.3));
+
+/*! @property   dilationRate
+ *  @abstract   Stride in source coordinates from one kernel tap to the next in the Y dimension.
+ *  @discussion As applied to the secondary source image.
+ */
+@property(readonly, nonatomic) NSUInteger               secondaryDilationRateY MPS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), tvos(11.3));
+
 
 /*! @property   isBackwards
  *  @abstract   YES if the filter operates backwards.
@@ -397,6 +934,11 @@
  */
 @property(readonly, nonatomic) BOOL                     isBackwards;
 
+/*! @abstract   Returns true if the -encode call modifies the state object it accepts.  */
+@property (readonly, nonatomic) BOOL                    isStateModified
+        MPS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), tvos(11.3));
+
+
 /*! @property   padding
  *  @abstract   The padding method used by the filter
  *  @discussion This influences how strideInPixelsX/Y should be interpreted.
@@ -440,6 +982,25 @@
              destinationImage: (MPSImage * __nonnull) destinationImage
                 MPS_SWIFT_NAME( encode(commandBuffer:primaryImage:secondaryImage:destinationImage:));
 
+/*!
+ *  @abstract   Encode a MPSCNNKernel into a command Buffer.  The operation shall proceed out-of-place.
+ *  @discussion This is the older style of encode which reads the offset, doesn't change it,
+ *              and ignores the padding method. Multiple images are processed concurrently.
+ *              All images must have MPSImage.numberOfImages = 1.
+ *  @param      commandBuffer         A valid MTLCommandBuffer to receive the encoded filter
+ *  @param      primaryImages         An array of MPSImage objects containing the primary source images.
+ *  @param      secondaryImages       An array MPSImage objects containing the secondary source images.
+ *  @param      destinationImages     An array of MPSImage objects to contain the result images.
+ *                                    destinationImages may not alias primarySourceImages or secondarySourceImages
+ *                                    in any manner.
+ */
+-(void) encodeBatchToCommandBuffer: (nonnull id <MTLCommandBuffer>) commandBuffer
+                     primaryImages: (MPSImageBatch * __nonnull) primaryImages
+                   secondaryImages: (MPSImageBatch * __nonnull) secondaryImages
+                 destinationImages: (MPSImageBatch * __nonnull) destinationImages
+                MPS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), tvos(11.3))
+                MPS_SWIFT_NAME( encodeBatch(commandBuffer:primaryImages:secondaryImages:destinationImages:));
+
 /*! @abstract       Encode a MPSCNNKernel into a command Buffer. Create a texture to hold the result and return it.
  *  @discussion     In the first iteration on this method, encodeToCommandBuffer:sourceImage:destinationImage:
  *                  some work was left for the developer to do in the form of correctly setting the offset property
@@ -461,10 +1022,508 @@
 -(MPSImage * __nonnull) encodeToCommandBuffer: (nonnull id <MTLCommandBuffer>) commandBuffer
                                  primaryImage: (MPSImage * __nonnull) primaryImage
                                secondaryImage: (MPSImage * __nonnull) secondaryImage
-                    MPS_SWIFT_NAME( encode(commandBuffer:primaryImage:secondaryImage:));
+                        MPS_SWIFT_NAME( encode(commandBuffer:primaryImage:secondaryImage:));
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
+ *  @param          primaryImage        A MPSImages to use as the primary source images for the filter.
+ *  @param          secondaryImage      A MPSImages to use as the secondary source images for the filter.
+ *  @result         A MPSImage or MPSTemporaryImage allocated per the destinationImageAllocator containing the output of the graph.
+ *                  The returned image will be automatically released when the command buffer completes. If you want to
+ *                  keep it around for longer, retain the image. (ARC will do this for you if you use it later.)
+ */
+-(MPSImageBatch * __nonnull) encodeBatchToCommandBuffer: (nonnull id <MTLCommandBuffer>) commandBuffer
+                                          primaryImages: (MPSImageBatch * __nonnull) primaryImage
+                                        secondaryImages: (MPSImageBatch * __nonnull) secondaryImage
+                        MPS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), tvos(11.3))
+                        MPS_SWIFT_NAME( encodeBatch(commandBuffer:primaryImages:secondaryImages:));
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
+ *  @param          primaryImage        A MPSImage to use as the source images for the filter.
+ *  @param          secondaryImage      A MPSImage to use as the source images for the filter.
+ *  @param          outState            The address of location to write the pointer to the result state of the operation
+ *  @param          isTemporary         YES if the outState should be a temporary object
+ *  @result         A MPSImage or MPSTemporaryImage allocated per the destinationImageAllocator containing the output of the graph.
+ *                  The offset property will be adjusted to reflect the offset used during the encode.
+ *                  The returned image will be automatically released when the command buffer completes. If you want to
+ *                  keep it around for longer, retain the image. (ARC will do this for you if you use it later.)
+ */
+-(MPSImage * __nonnull) encodeToCommandBuffer: (nonnull id <MTLCommandBuffer>) commandBuffer
+                                 primaryImage: (MPSImage *  __nonnull) primaryImage
+                               secondaryImage: (MPSImage *  __nonnull) secondaryImage
+                             destinationState: (__autoreleasing MPSState * __nullable * __nonnull) outState
+                  destinationStateIsTemporary: (BOOL) isTemporary
+                    MPS_SWIFT_NAME( encode(commandBuffer:primaryImage:secondaryImage:destinationState:destinationStateIsTemporary:))
+                    MPS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), tvos(11.3));
 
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
+ *  @param          primaryImages       A MPSImage to use as the source images for the filter.
+ *  @param          secondaryImages     A MPSImage to use as the source images for the filter.
+ *  @param          outState            A new state object is returned here.
+ *  @param          isTemporary         YES if the outState should be a temporary object
+ *  @result         A MPSImage or MPSTemporaryImage allocated per the destinationImageAllocator containing the output of the graph.
+ *                  The offset property will be adjusted to reflect the offset used during the encode.
+ *                  The returned image will be automatically released when the command buffer completes. If you want to
+ *                  keep it around for longer, retain the image. (ARC will do this for you if you use it later.)
+ */
+-(MPSImageBatch * __nonnull) encodeBatchToCommandBuffer: (nonnull id <MTLCommandBuffer>) commandBuffer
+                                          primaryImages: (MPSImageBatch *  __nonnull) primaryImages
+                                        secondaryImages: (MPSImageBatch *  __nonnull) secondaryImages
+                                      destinationStates: (__autoreleasing MPSStateBatch * __nullable * __nonnull) outState
+                            destinationStateIsTemporary: (BOOL) isTemporary
+            MPS_SWIFT_NAME( encodeBatch(commandBuffer:primaryImages:secondaryImages:destinationStates:destinationStateIsTemporary:))
+            MPS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), tvos(11.3));
+
+
+
+/*! @abstract   Allocate a MPSState (subclass) to hold the results from a -encodeBatchToCommandBuffer... operation
+ *  @discussion A graph may need to allocate storage up front before executing.  This may be
+ *              necessary to avoid using too much memory and to manage large batches.  The function
+ *              should allocate a MPSState object (if any) that will be produced by an -encode call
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
+ *              CAUTION: the result state should be made after the kernel properties are
+ *                       configured for the -encode call that will write to the state, and
+ *                       after -destinationImageDescriptorForSourceImages:sourceStates:
+ *                       is called (if it is called). Otherwise, behavior is undefined.
+ *                       Please see the description of
+ *                       -[MPSCNNKernel resultStateForSourceImage:sourceStates:destinationImage:] for more.
+ *
+ *              Default: returns nil
+ *
+ *  @param      primaryImage        The MPSImage consumed by the associated -encode call.
+ *  @param      secondaryImage      The MPSImage consumed by the associated -encode call.
+ *  @param      sourceStates        The list of MPSStates consumed by the associated -encode call,
+ *                                  for a batch size of 1.
+ *  @return     The list of states produced by the -encode call for batch size of 1.
+ *              When the batch size is not 1, this function will be called repeatedly unless
+ *              -isResultStateReusedAcrossBatch returns YES. If  -isResultStateReusedAcrossBatch
+ *              returns YES, then it will be called once per batch and the MPSStateBatch array will
+ *              contain MPSStateBatch.length references to the same object.
+ */
+-(MPSState * __nullable) resultStateForPrimaryImage: (MPSImage * __nonnull) primaryImage
+                                     secondaryImage: (MPSImage * __nonnull) secondaryImage
+                                       sourceStates: (NSArray <MPSState *> *__nullable) sourceStates
+                                   destinationImage: (MPSImage * __nonnull) destinationImage
+                            MPS_SWIFT_NAME( resultState(primaryImage:secondaryImage:sourceStates:destinationImage:))
+                            MPS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), tvos(11.3));
+
+-(MPSStateBatch * __nullable) resultStateBatchForPrimaryImage: (MPSImageBatch * __nonnull) primaryImage
+                                               secondaryImage: (MPSImageBatch * __nonnull) secondaryImage
+                                                 sourceStates: (NSArray <MPSStateBatch *> *__nullable) sourceStates
+                                             destinationImage: (MPSImageBatch * __nonnull) destinationImage
+                            MPS_SWIFT_NAME( resultStateBatch(primaryImage:secondaryImage:sourceStates:destinationImage:))
+                            MPS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), tvos(11.3));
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
+ *              CAUTION: the result state should be made after the kernel properties are
+ *                       configured for the -encode call that will write to the state, and
+ *                       after -destinationImageDescriptorForSourceImages:sourceStates:
+ *                       is called (if it is called). Otherwise, behavior is undefined.
+ *                       Please see the description of
+ *                       -[MPSCNNKernel resultStateForSourceImage:sourceStates:destinationImage] for more.
+ *
+ *              Default: returns nil
+ *
+ *  @param      commandBuffer       The command buffer to allocate the temporary storage against
+ *                                  The state will only be valid on this command buffer.
+ *  @param      primaryImage        The MPSImage consumed by the associated -encode call.
+ *  @param      secondaryImage      The MPSImage consumed by the associated -encode call.
+ *  @param      sourceStates        The list of MPSStates consumed by the associated -encode call,
+ *                                  for a batch size of 1.
+ *  @return     The list of states produced by the -encode call for batch size of 1.
+ *              When the batch size is not 1, this function will be called repeatedly unless
+ *              -isResultStateReusedAcrossBatch returns YES. If  -isResultStateReusedAcrossBatch
+ *              returns YES, then it will be called once per batch and the MPSStateBatch array will
+ *              contain MPSStateBatch.length references to the same object.
+ */
+-(MPSState * __nullable) temporaryResultStateForCommandBuffer: (nonnull id <MTLCommandBuffer>) commandBuffer
+                                                 primaryImage: (MPSImage *__nonnull) primaryImage
+                                               secondaryImage: (MPSImage *__nonnull) secondaryImage
+                                                 sourceStates: (NSArray <MPSState *> *__nullable) sourceStates
+                                             destinationImage: (MPSImage *__nonnull) destinationImage
+                        MPS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), tvos(11.3))
+                        MPS_SWIFT_NAME( temporaryResultState(commandBuffer:primaryImage:secondaryImage:sourceStates:destinationImage:));
+
+-(MPSStateBatch * __nullable) temporaryResultStateBatchForCommandBuffer: (nonnull id <MTLCommandBuffer>) commandBuffer
+                                                           primaryImage: (MPSImageBatch *__nonnull) primaryImage
+                                                         secondaryImage: (MPSImageBatch *__nonnull) secondaryImage
+                                                           sourceStates: (NSArray <MPSStateBatch *> *__nullable) sourceStates
+                                                       destinationImage: (MPSImageBatch *__nonnull) destinationImage
+                        MPS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), tvos(11.3))
+                        MPS_SWIFT_NAME( temporaryResultStateBatch(commandBuffer:primaryImage:secondaryImage:sourceStates:destinationImage:));
+
+/*! @abstract   Returns YES if the same state is used for every operation in a batch
+ *  @discussion If NO, then each image in a MPSImageBatch will need a corresponding
+ *              (and different) state to go with it. Set to YES to avoid allocating
+ *              redundant state in the case when the same state is used all the time.
+ *              Default: NO    */
+-(BOOL)     isResultStateReusedAcrossBatch MPS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), tvos(11.3));
+
+/*! @abstract   Returns YES if the filter must be run over the entire batch before its
+ *              results may be considered complete
+ *  @discussion The MPSNNGraph may split batches into sub-batches to save memory. However,
+ *              some filters, like batch statistics calculations, need to operate over
+ *              the entire batch to calculate a valid result, in this case, the mean and
+ *              variance per channel over the set of images.
+ *
+ *              In such cases, the accumulated result is commonly stored in a MPSState
+ *              containing a MTLBuffer. (MTLTextures may not be able to be read from
+ *              and written to in the same filter on some devices.) -isResultStateReusedAcrossBatch
+ *              is set to YES, so that the state is allocated once and passed in for each
+ *              sub-batch and the filter accumulates its results into it, one sub-batch
+ *              at a time. Note that sub-batches may frequently be as small as 1.
+ *
+ *              Default: NO
+ */
+-(BOOL)     appendBatchBarrier MPS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), tvos(11.3));
+
+/*! @abstract   Get a suggested destination image descriptor for a source image
+ *  @discussion Your application is certainly free to pass in any destinationImage
+ *              it likes to encodeToCommandBuffer:sourceImage:destinationImage,
+ *              within reason. This is the basic design for iOS 10. This method
+ *              is therefore not required.
+ *
+ *              However, calculating the MPSImage size and MPSCNNBinaryKernel properties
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
+ *                  b) This method may be overridden by MPSCNNBinaryKernel subclass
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
+ *                      the descriptor and any MPSCNNBinaryKernel properties. This is the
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
+ *                              Since MPSCNNBinaryKernel is a binary kernel, it is an array of length 2.
+ *  @param      sourceStates    An optional array of source states that will be passed into the -encode call
+ *  @return     an image descriptor allocated on the autorelease pool
+ */
+-(MPSImageDescriptor*__nonnull) destinationImageDescriptorForSourceImages: (NSArray<MPSImage *> * __nonnull) sourceImages
+                                                             sourceStates: (NSArray<MPSState *> * __nullable) sourceStates;
 
 @end
 
+
+/*! @class  MPSCNNGradientKernel
+ *  @discussion Gradient kernels are the backwards pass of a MPSCNNKernel
+ *              used during training to calculate gradient back propagation.
+ *              These take as arguments the gradient result from the next filter
+ *              and the source image for the forward version of the filter.
+ *              There is also a MPSNNGradientState passed from MPSCNNKernel
+ *              to MPSCNNGradientKernel that contains information about the
+ *              MPSCNNKernel parameters at the time it encoded and possibly
+ *              also additional MTLResources to enable it to do its job.
+ *
+ *@code
+ *          Training graph (partial):
+ *
+ *              ---> input image ---------> MPSCNNKernel ------>  resultImage ------>-->-->-->.
+ *                             \                  |                                           |
+ *                              '------.    MPSNNGradientState                         loss estimation
+ *                                      \         |                                           |
+ *                                       V        V                                           V
+ *              <--- result gradient <- MPSCNNGradientKernel <---  input gradient <--<--<--<---'
+ *
+ *              In general operation, starting with the input image, the sequence of events is:
+ *              1a)  Invoke padding policy to find result size for MPSCNNKernel.  This
+ *                   also configures some MPSCNNKernel parameters such as offset.
+ *              1b)  Use the MPSImageDescriptor from 1a to make resultImage.
+ *              1c)  Call MPSCNNKernel -encode...
+ *              2) stages 1a-c are repeated for other forward passes in the inference portion of the graph
+ *              3) We estimate the loss resulting from the whole inference computation so far (see MPSCNNLoss.h>
+ *              4) stages 5a-c are repeated for corresponding backward gradient passes in the graph
+ *              5a) Invoke padding policy on the MPSCNNGradientKernel shown above. This sets the
+ *                  MPSCNNGradientKernel parameters to correspond with those in the forward pass
+ *              5b) The result gradient for the MPSCNNGradientKernel is created from the MPSImageDescriptor from 5a
+ *              5c) Call MPSCNNGradientKernel -encode with the input image, input gradient, result gradient and MPSNNGradientState
+ *              6) pass the result gradient on to leftward gradient passes.
+ *@endcode
+ *
+ *              For MPSCNNKernels that are trained, there may be other accompanying training kernels that
+ *              need to be called in addition to the gradient kernel to update convolution weights or batch
+ *              normalization parameters, for example. Steps 1a-c and 5a-c can be combined in a single -encode
+ *              call. These return the result image or gradient out the left hand side.
+ *
+ *              For purposes of inheritance the gradient image is the MPSCNNBinaryKernel primary image
+ *              and the source image is the MPSCNNBinaryKernel secondary image. Various secondary properties
+ *              such as kernel size are copies of the forward inference pass parameters of similar name
+ *              are set automatically when -[MPSCNNGradientKernel destinationImageDescriptorForSourceImages:sourceStates:]
+ *              is called.
+ */
+
+MPS_CLASS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), tvos(11.3))
+@interface MPSCNNGradientKernel : MPSCNNBinaryKernel
+
+/*! @abstract   Standard init with default properties per filter type
+ *  @param      device      The device that the filter will be used on. May not be NULL.
+ *  @result     A pointer to the newly initialized object. This will fail, returning
+ *              nil if the device is not supported. Devices must be
+ *              MTLFeatureSet_iOS_GPUFamily2_v1 or later.
+ */
+-(nonnull instancetype) initWithDevice: (nonnull id <MTLDevice>) device
+NS_DESIGNATED_INITIALIZER;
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
+/*! @property   kernelOffsetX
+ *  @abstract   Offset in the kernel reference frame to position the kernel in the X dimension
+ *  @discussion In some cases, the input gradient must be upsampled with zero insertion
+ *              to account for things like strides in the forward MPSCNNKernel pass.
+ *              As such, the offset, which describes a X,Y offset in the source coordinate
+ *              space is insufficient to fully describe the offset applied to a kernel.
+ *              The kernel offset is the offset after upsampling. Both the source offset
+ *              and kernel offset are additive:  effective offset = source offset * stride + kernel offset.
+ *              The offset is applied to the (upsampled) source gradient  */
+@property (readwrite, nonatomic) NSInteger                kernelOffsetX;
+
+/*! @property   kernelOffsetY
+ *  @abstract   Offset in the kernel reference frame to position the kernel in the Y dimension
+ *  @discussion In some cases, the input gradient must be upsampled with zero insertion
+ *              to account for things like strides in the forward MPSCNNKernel pass.
+ *              As such, the offset, which describes a X,Y offset in the source coordinate
+ *              space is insufficient to fully describe the offset applied to a kernel.
+ *              The kernel offset is the offset after upsampling. Both the source offset
+ *              and kernel offset are additive:  effective offset = source offset * stride + kernel offset.
+*               The offset is applied to the (upsampled) source gradient */
+@property (readwrite, nonatomic) NSInteger                kernelOffsetY;
+
+/*! @abstract   Encode a gradient filter and return a gradient
+ *  @discussion During training, gradient filters are used to calculate the gradient
+ *              associated with the loss for each feature channel in the forward pass
+ *              source image. For those nodes that are trainable, these are then used
+ *              to refine the value used in the trainable parameter. They consume
+ *              a source gradient image which contains the gradients corresponding
+ *              with the forward pass destination image, and calculate the gradients
+ *              corresponding to the forward pass source image.
+ *
+ *              A gradient filter consumes a MPSNNGradientState object which captured
+ *              various forward pass properties such as offset and edgeMode at the time
+ *              the forward pass was encoded. These are transferred to the MPSCNNBinaryKernel
+ *              secondary image properties automatically when this method creates its
+ *              destination image.
+ *
+ *  @param      commandBuffer   The MTLCommandBuffer on which to encode
+ *  @param      sourceGradient  The gradient image from the "next" filter in the graph (in the inference direction)
+ *  @param      sourceImage     The image used as source image by the forward inference pass
+ *  @param      gradientState   The MPSNNGradientState subclass produced by the forward inference pass
+ *  @result   The result gradient from the gradient filter */
+-(MPSImage*__nonnull) encodeToCommandBuffer: (__nonnull id <MTLCommandBuffer>) commandBuffer
+                             sourceGradient: (MPSImage * __nonnull ) sourceGradient        // a.k.a. primaryImage
+                                sourceImage: (MPSImage * __nonnull ) sourceImage           // source Image from forward pass, a.k.a. secondaryImage
+                              gradientState: (MPSNNGradientState * __nonnull ) gradientState         // MPSCNNConvolutionGradientState from forward pass;
+            MPS_SWIFT_NAME( encode(commandBuffer:sourceGradient:sourceImage:gradientState:));
+
+/*! @abstract   Encode a gradient filter and return a gradient
+ *  @discussion During training, gradient filters are used to calculate the gradient
+ *              associated with the loss for each feature channel in the forward pass
+ *              source image. For those nodes that are trainable, these are then used
+ *              to refine the value used in the trainable parameter. They consume
+ *              a source gradient image which contains the gradients corresponding
+ *              with the forward pass destination image, and calculate the gradients
+ *              corresponding to the forward pass source image.
+ *
+ *              A gradient filter consumes a MPSNNGradientState object which captured
+ *              various forward pass properties such as offset and edgeMode at the time
+ *              the forward pass was encoded. These are transferred to the MPSCNNBinaryKernel
+ *              secondary image properties automatically when you use -[MPSCNNGradientKernel
+ *              destinationImageDescriptorForSourceImages:sourceStates:]. If you do not call
+ *              this method, then you are responsible for configuring all of the primary and
+ *              secondary image properties in MPSCNNBinaryKernel. Please see class description
+ *              for expected ordering of operations.
+ *
+ *  @param      commandBuffer   The MTLCommandBuffer on which to encode
+ *  @param      sourceGradient  The gradient image from the "next" filter in the graph
+ *  @param      sourceImage     The image used as source image from the forward pass
+ *  @param      gradientState   The MPSNNGradientState subclass produced by the forward pass
+ *  @param      destinationGradient  The MPSImage into which to write the filter result*/
+-(void) encodeToCommandBuffer: (__nonnull id <MTLCommandBuffer>) commandBuffer
+               sourceGradient: (MPSImage * __nonnull ) sourceGradient        // a.k.a. primaryImage
+                  sourceImage: (MPSImage * __nonnull ) sourceImage           // source Image from forward pass, a.k.a. secondaryImage
+                gradientState: (MPSNNGradientState * __nonnull ) gradientState         // MPSCNNConvolutionGradientState from forward pass;
+          destinationGradient: (MPSImage * __nonnull ) destinationGradient
+    MPS_SWIFT_NAME( encode(commandBuffer:sourceGradient:sourceImage:gradientState:destinationGradient:));
+
+/*! @abstract   Encode a gradient filter and return a gradient
+ *  @discussion During training, gradient filters are used to calculate the gradient
+ *              associated with the loss for each feature channel in the forward pass
+ *              source image. For those nodes that are trainable, these are then used
+ *              to refine the value used in the trainable parameter. They consume
+ *              a source gradient image which contains the gradients corresponding
+ *              with the forward pass destination image, and calculate the gradients
+ *              corresponding to the forward pass source image.
+ *
+ *              A gradient filter consumes a MPSNNGradientState object which captured
+ *              various forward pass properties such as offset and edgeMode at the time
+ *              the forward pass was encoded. These are transferred to the MPSCNNBinaryKernel
+ *              secondary image properties automatically when this method creates its
+ *              destination image.
+ *  @param      commandBuffer    The MTLCommandBuffer on which to encode
+ *  @param      sourceGradients  The gradient images from the "next" filter in the graph
+ *  @param      sourceImages     The images used as source image from the forward pass
+ *  @param      gradientStates   The MPSNNGradientState subclass produced by the forward pass */
+-(MPSImageBatch*__nonnull) encodeBatchToCommandBuffer: (__nonnull id <MTLCommandBuffer>) commandBuffer
+                                      sourceGradients: (MPSImageBatch * __nonnull ) sourceGradients        // a.k.a. primaryImage
+                                         sourceImages: (MPSImageBatch * __nonnull ) sourceImages           // source Image from forward pass, a.k.a. secondaryImage
+                                       gradientStates: (MPSNNGradientStateBatch * __nonnull ) gradientStates
+        MPS_SWIFT_NAME( encodeBatch(commandBuffer:sourceGradients:sourceImages:gradientStates:));
+
+/*! @abstract   Encode a gradient filter and return a gradient
+ *  @discussion During training, gradient filters are used to calculate the gradient
+ *              associated with the loss for each feature channel in the forward pass
+ *              source image. For those nodes that are trainable, these are then used
+ *              to refine the value used in the trainable parameter. They consume
+ *              a source gradient image which contains the gradients corresponding
+ *              with the forward pass destination image, and calculate the gradients
+ *              corresponding to the forward pass source image.
+ *
+ *              A gradient filter consumes a MPSNNGradientState object which captured
+ *              various forward pass properties such as offset and edgeMode at the time
+ *              the forward pass was encoded. These are transferred to the MPSCNNBinaryKernel
+ *              secondary image properties automatically when you use -[MPSCNNGradientKernel
+ *              destinationImageDescriptorForSourceImages:sourceStates:]. If you do not call
+ *              this method, then you are responsible for configuring all of the primary and
+ *              secondary image properties in MPSCNNBinaryKernel. Please see class description
+ *              for expected ordering of operations.
+ *  @param      commandBuffer    The MTLCommandBuffer on which to encode
+ *  @param      sourceGradients  The gradient images from the "next" filter in the graph
+ *  @param      sourceImages     The image used as source images from the forward pass
+ *  @param      gradientStates   An array of the MPSNNGradientState subclass produced by the forward pass
+ *  @param      destinationGradients  The MPSImages into which to write the filter result */
+-(void) encodeBatchToCommandBuffer: (__nonnull id <MTLCommandBuffer>) commandBuffer
+                   sourceGradients: (MPSImageBatch * __nonnull ) sourceGradients        // a.k.a. primaryImage
+                      sourceImages: (MPSImageBatch * __nonnull ) sourceImages           // source Image from forward pass, a.k.a. secondaryImage
+                    gradientStates: (MPSNNGradientStateBatch * __nonnull ) gradientStates
+              destinationGradients: (MPSImageBatch * __nonnull ) destinationGradients
+        MPS_SWIFT_NAME( encodeBatch(commandBuffer:sourceGradients:sourceImages:gradientStates:destinationGradients:));
+
+@end
+
+#pragma mark -
+
 #endif /* MPSCNNKernel_h */
 
diff -ruN /Applications/Xcode93-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSCNNLoss.h /Applications/Xcode93-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSCNNLoss.h
--- /Applications/Xcode93-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSCNNLoss.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode93-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSCNNLoss.h	2018-01-27 01:57:05.000000000 -0500
@@ -0,0 +1,536 @@
+//
+//  MPSCNNLoss.h
+//  MPS
+//
+//  Created by Anna Tikhonova on 10/6/17.
+//  Copyright © 2017 Apple. All rights reserved.
+//
+
+#ifndef MPSCNNLoss_h
+#define MPSCNNLoss_h
+
+#import <MPSNeuralNetwork/MPSCNNKernel.h>
+#import <MPSNeuralNetwork/MPSCNNTypes.h>
+#import <MPSCore/MPSState.h>
+
+#ifdef __cplusplus
+extern "C" {
+#endif
+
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
+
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
+#pragma mark -
+#pragma mark MPSCNNLossLabels
+
+/*!
+ *  @class      MPSCNNLossLabels
+ *  @dependency This depends on Metal.framework.
+ *  @discussion The MPSCNNLossLabels is used to hold the per-element weights buffer
+ *              used by both MPSCNNLoss forward filter and MPSCNNLossGradient backward filter.
+ *              The MPSCNNLoss forward filter populates the MPSCNNLossLabels object
+ *              and the MPSCNNLossGradient backward filter consumes the state object.
+ */
+MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), tvos(11.3))
+@interface MPSCNNLossLabels : MPSState
+
+/*!
+ *  Use one of the interfaces below instead.
+ */
+-(nonnull instancetype) init NS_UNAVAILABLE;
+
+/*!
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
+ *              Weights are optional.
+ *  @discussion The labels and weights data are copied into internal storage.
+ *  @param      device                  Device the state resources will be created on.
+ *  @param      lossImageSize           The size of the resulting loss image: { width, height, featureChannels }.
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
+ */
+-(nonnull instancetype) initWithDevice: (nonnull id<MTLDevice>)device
+                         lossImageSize: (MTLSize) lossImageSize
+                      labelsDescriptor: (MPSCNNLossDataDescriptor* _Nonnull) labelsDescriptor
+                     weightsDescriptor: (MPSCNNLossDataDescriptor* _Nullable) weightsDescriptor NS_DESIGNATED_INITIALIZER;
+
+/*!
+ *  @abstract   Loss image accessor method.
+ *  @return     An autoreleased MPSImage object, containing the loss data.
+ *              The loss data is populated in the -encode call, thus the contents
+ *              are undefined until you -encode the filter.
+ *
+ *              In order to gaurantee that the image is correctly synchronized for CPU side access,
+ *              it is the application's responsibility to call the [gradientState synchronizeOnCommandBuffer:]
+ *              method before accessing the data in the image.
+ */
+-(nonnull MPSImage*) lossImage;
+
+@end /* MPSCNNLossLabels */
+    
+
+typedef NSArray <MPSCNNLossLabels*>  MPSCNNLossLabelsBatch MPS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), tvos(11.3));
+
+#pragma mark -
+#pragma mark MPSCNNLossDescriptor
+    
+/*!
+ *  @class      MPSCNNLossDescriptor
+ *  @dependency This depends on Metal.framework.
+ *  @discussion The MPSCNNLossDescriptor specifies a loss filter descriptor.
+ *              The same descriptor can be used to initialize both the
+ *              MPSCNNLoss and the MPSCNNLossGradient filters.
+ */
+MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), tvos(11.3))
+@interface MPSCNNLossDescriptor : NSObject <NSCopying>
+
+/*! @property   lossType
+ *  @abstract   The type of a loss filter.
+ *  @discussion This parameter specifies the type of a loss filter.
+ */
+@property (readwrite, nonatomic) MPSCNNLossType lossType;
+
+/*! @property   reductionType
+ *  @abstract   The type of a reduction operation performed in the loss filter.
+ *  @discussion This parameter specifies the type of a reduction operation
+ *              performed in the loss filter.
+ */
+@property (readwrite, nonatomic) MPSCNNReductionType reductionType;
+
+/*! @property   weight
+ *  @abstract   The scale factor to apply to each element of a result.
+ *  @discussion Each element of a result is multiplied by the weight value.
+ *              The default value is 1.0f.
+ */
+@property (readwrite, nonatomic) float weight;
+
+/*!
+ * @property    labelSmoothing
+ * @abstract    The label smoothing parameter. The default value is 0.0f.
+ * @discussion  This parameter is valid only for the loss functions of the following type(s):
+ *              MPSCNNLossFunctionTypeSoftmaxCrossEntropy, MPSCNNLossFunctionTypeSigmoidCrossEntropy.
+ *
+ *              MPSCNNLossFunctionTypeSoftmaxCrossEntropy: given labels (ground truth), it is applied in the following way:
+ *              labels = labelSmoothing > 0 ? labels * (1 - labelSmoothing) + labelSmoothing / numberOfClasses : labels
+ *
+ *              MPSCNNLossFunctionTypeSigmoidCrossEntropy: given labels (ground truth), it is applied in the following way:
+ *              labels = labelSmoothing > 0 ? labels * (1 - labelSmoothing) + 0.5 * labelSmoothing : labels
+ */
+@property (readwrite, nonatomic) float labelSmoothing;
+
+/*!
+ * @property    numberOfClasses
+ * @abstract    The number of classes parameter. The default value is 1.
+ * @discussion  This parameter is valid only for the loss functions of the following type(s):
+ *              MPSCNNLossFunctionTypeSoftmaxCrossEntropy.
+ *
+ *              Given labels (ground truth), it is applied in the following way:
+ *              labels = labelSmoothing > 0 ? labels * (1 - labelSmoothing) + labelSmoothing / numberOfClasses : labels
+ */
+@property (readwrite, nonatomic) NSUInteger numberOfClasses;
+
+/*!
+ * @property    epsilon
+ * @abstract    The epsilon parameter. The default value is 1e-7.
+ * @discussion  This parameter is valid only for the loss functions of the following type(s):
+ *              MPSCNNLossTypeLog.
+ *
+ *              Given predictions and labels (ground truth), it is applied in the following way:
+ *              -(labels * log(predictions + epsilon)) - ((1 - labels) * log(1 - predictions + epsilon))
+ */
+@property (readwrite, nonatomic) float epsilon;
+
+/*!
+ * @property    delta
+ * @abstract    The delta parameter. The default value is 1.0f.
+ * @discussion  This parameter is valid only for the loss functions of the following type(s):
+ *              MPSCNNLossTypeHuber.
+ *
+ *              Given predictions and labels (ground truth), it is applied in the following way:
+ *              if (|predictions - labels| <= delta, loss = 0.5f * predictions^2
+ *              if (|predictions - labels| >  delta, loss = 0.5 * delta^2 + delta * (|predictions - labels| - delta)
+ */
+@property (readwrite, nonatomic) float delta;
+
+/*
+ * You must use one of the interfaces below instead.
+ */
+-(nonnull instancetype) init NS_UNAVAILABLE;
+
+/*!
+ *  @abstract   Make a descriptor for a MPSCNNLoss or MPSCNNLossGradient object.
+ *  @param      lossType                    The type of a loss filter.
+ *  @param      reductionType               The type of a reduction operation to apply.
+ *                                          This argument is ignored in the MPSCNNLossGradient filter.
+ *  @return     A valid MPSCNNLossDescriptor object or nil, if failure.
+ */
++(nullable MPSCNNLossDescriptor*) cnnLossDescriptorWithType:(MPSCNNLossType) lossType
+                                              reductionType:(MPSCNNReductionType) reductionType;
+
+@end /* MPSCNNLossDescriptor */
+
+
+#pragma mark -
+#pragma mark MPSCNNLoss
+
+/*!
+ *  @class      MPSCNNLoss
+ *  @dependency This depends on Metal.framework.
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
+ *
+ *              If the specified reduction operation is MPSCNNReductionTypeNone, the destinationImage should be
+ *              at least as large as the specified clipRect. The detinationImage will then contain per-element
+ *              losses. Otherse, a reduction operation will be performed, according to the specified reduction
+ *              type, and the filter will return a scalar value containing the overall loss. For more information
+ *              on the available reduction types, see MPSCNNTypes.h. Also see MPSCNNLossDescriptor for the
+ *              description of optional parameters.
+ *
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
+ *              For predictions (y) and labels (t), the available loss filter types are the following:
+ *
+ *              Mean Absolute Error loss filter. This filter measures the absolute error of the element-wise
+ *              difference between the predictions and labels.
+ *              This loss function is computed according to the following formulas:
+ *                  Compute losses:          losses = |y - t|
+ *                  Compute weighted losses: weighted_losses = weight(s) * losses
+ *                  Compute overall loss:    loss = reduce(weighted_losses, reductionType)
+ *
+ *              Mean Squared Error loss filter. This filter measures the squared error of the element-wise
+ *              difference between the predictions and labels.
+ *              This loss function is computed according to the following formulas:
+ *                  Compute losses:          losses = (y - t)^2
+ *                  Compute weighted losses: weighted_losses = weight(s) * losses
+ *                  Compute overall loss:    loss = reduce(weighted_losses, reductionType)
+ * 
+ *              SoftMax Cross Entropy loss filter. This loss filter is applied element-wise.
+ *              This loss filter combines the LogSoftMax and Negative Log Likelihood operations in a
+ *              single filter. It is useful for training a classification problem with multiple classes.
+ *              This loss function is computed according to the following formulas:
+ *                  Compute losses:          losses = t * (log(sum(exp(y) - t)
+ *                  Compute weighted losses: weighted_losses = weight(s) * losses
+ *                  Compute overall loss:    loss = reduce(weighted_losses, reductionType)
+ *
+ *              Sigmoid Cross Entropy loss filter. This loss filter is applied element-wise.
+ *              This loss function is computed according to the following formulas:
+ *                  Compute losses:          losses = max(y, 0) - y * t + log(1 + exp(-|y|))
+ *                  Compute weighted losses: weighted_losses = weight(s) * losses
+ *                  Compute overall loss:    loss = reduce(weighted_losses, reductionType)
+ *
+ *              Categorical Cross Entropy loss filter. This loss filter is applied element-wise.
+ *              This loss function is computed according to the following formulas:
+ *                  Compute losses:          losses = -t * log(y)
+ *                  Compute weighted losses: weighted_losses = weight(s) * losses
+ *                  Compute overall loss:    loss = reduce(weighted_losses, reductionType)
+ *
+ *              Hinge loss filter. This loss filter is applied element-wise.
+ *              The labels are expected to be 0.0 or 1.0.
+ *              This loss function is computed according to the following formulas:
+ *                  Compute losses:          losses = max(1 - (t * y), 0.0f)
+ *                  Compute weighted losses: weighted_losses = weight(s) * losses
+ *                  Compute overall loss:    loss = reduce(weighted_losses, reductionType)
+ *
+ *              Huber loss filter. This loss filter is applied element-wise.
+ *              This loss function is computed according to the following formulas:
+ *                  Compute losses:          if (|y - t| <= delta, losses = 0.5 * y^2
+ *                                           if (|y - t| >  delta, losses = 0.5 * delta^2 + delta * (|y - t| - delta)
+ *                  Compute weighted losses: weighted_losses = weight(s) * losses
+ *                  Compute overall loss:    loss = reduce(weighted_losses, reductionType)
+ *
+ *              Cosine Distance loss filter. This loss filter is applied element-wise.
+ *              The only valid reduction type for this loss filter is MPSCNNReductionTypeSum.
+ *              This loss function is computed according to the following formulas:
+ *                  Compute losses:          loss = 1 - reduce_sum(y * t)
+ *                  Compute overall loss:    weighted_loss = weight * loss
+ *
+ *              Log loss filter. This loss filter is applied element-wise.
+ *              This loss function is computed according to the following formulas:
+ *                  Compute losses:          losses = -(t * log(y + epsilon)) - ((1 - t) * log(1 - y + epsilon))
+ *                  Compute weighted losses: weighted_losses = weight(s) * losses
+ *                  Compute overall loss:    loss = reduce(weighted_losses, reductionType)
+ *
+ *              Kullback-Leibler Divergence loss filter. This loss filter is applied element-wise.
+ *              The input (predictions) is expected to contain log-probabilities.
+ *                  This loss function is computed according to the following formulas:
+ *                  Compute losses:          losses = t * (log(t) - y)
+ *                  Compute weighted losses: weighted_losses = weight(s) * losses
+ *                  Compute overall loss:    loss = reduce(weighted_losses, reductionType)
+ *
+ *
+ *
+ *              For predictions (y) and labels (t), the loss gradient for each available loss filter type
+ *              is computed as follows:
+ *
+ *              Mean Absolute Error loss.
+ *              The loss gradient is computed according to the following formulas:
+ *                  Compute gradient:          d/dy = (y - t) / |y - t|
+ *                  Compute weighted gradient: weighted_gradient = weight(s) * gradient
+ *
+ *              Mean Squared Error loss.
+ *              The loss gradient is computed according to the following formulas:
+ *                  Compute gradient:          d/dy = 2 * (y - t)
+ *                  Compute weighted gradient: weighted_gradient = weight(s) * gradient
+ *
+ *              SoftMax Cross Entropy loss.
+ *              The loss gradient is computed according to the following formulas:
+ *                  First, apply the same label smoothing as in the MPSCNNLoss filter.
+ *                  Compute gradient:          d/dy = y - t
+ *                  Compute weighted gradient: weighted_gradient = weight(s) * gradient
+ *
+ *              Sigmoid Cross Entropy loss.
+ *              The loss gradient is computed according to the following formulas:
+ *              First, apply the same label smoothing as in the MPSCNNLoss filter.
+ *                  Compute gradient:          d/dy = (1 / (1 + exp(-y)) - t
+ *                  Compute weighted gradient: weighted_gradient = weight(s) * gradient
+ *
+ *              Categorical Cross Entropy loss.
+ *              The loss gradient is computed according to the following formulas:
+ *                  Compute gradient:          d/dy = -t / y
+ *                  Compute weighted gradient: weighted_gradient = weight(s) * gradient
+ *
+ *              Hinge loss.
+ *              The loss gradient is computed according to the following formulas:
+ *                  Compute gradient:          d/dy = ((1 + ((1 - (2 * t)) * y)) > 0) ? 1 - (2 * t) : 0
+ *                  Compute weighted gradient: weighted_gradient = weight(s) * gradient
+ *
+ *              Huber loss.
+ *              The loss gradient is computed according to the following formulas:
+ *                  Compute gradient:          d/dy = |y - t| > delta ? delta : y - t
+ *                  Compute weighted gradient: weighted_gradient = weight(s) * gradient
+ *
+ *              Cosine Distance loss.
+ *              The loss gradient is computed according to the following formulas:
+ *                  Compute gradient:          d/dy = -t
+ *                  Compute weighted gradient: weighted_gradient = weight(s) * gradient
+ *
+ *              Log loss.
+ *              The loss gradient is computed according to the following formulas:
+ *                  Compute gradient:          d/dy = (-2 * epsilon * t - t + y + epsilon) / (y * (1 - y) + epsilon * (epsilon + 1))
+ *                  Compute weighted gradient: weighted_gradient = weight(s) * gradient
+ *
+ *              Kullback-Leibler Divergence loss.
+ *              The loss gradient is computed according to the following formulas:
+ *                  Compute gradient:          d/dy = -t / y
+ *                  Compute weighted gradient: weighted_gradient = weight(s) * gradient
+ *
+ *              The number of output feature channels remains the same as the number of input feature
+ *              channels.
+ */
+MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), tvos(11.3))
+@interface MPSCNNLoss : MPSCNNKernel
+
+/*!
+ * See MPSCNNLossDescriptor for information about the following properties.
+ */
+@property (readonly, nonatomic) MPSCNNLossType lossType;
+@property (readonly, nonatomic) MPSCNNReductionType reductionType;
+@property (readonly, nonatomic) float weight;
+@property (readonly, nonatomic) float labelSmoothing;
+@property (readonly, nonatomic) NSUInteger numberOfClasses;
+@property (readonly, nonatomic) float epsilon;
+@property (readonly, nonatomic) float delta;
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
+                        lossDescriptor: (MPSCNNLossDescriptor*_Nonnull) lossDescriptor NS_DESIGNATED_INITIALIZER;
+
+/*! @abstract <NSSecureCoding> support */
+-(nullable instancetype) initWithCoder:(NSCoder * __nonnull)aDecoder device:(nonnull id <MTLDevice>) device NS_DESIGNATED_INITIALIZER;
+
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
+-(void) encodeToCommandBuffer: (nonnull id <MTLCommandBuffer>) commandBuffer
+                  sourceImage: (MPSImage * __nonnull) sourceImage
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
+-(MPSImage*__nonnull) encodeToCommandBuffer: (nonnull id <MTLCommandBuffer>) commandBuffer
+                                sourceImage: (MPSImage * __nonnull) sourceImage
+                                   labels: (MPSCNNLossLabels * __nonnull) labels
+            MPS_SWIFT_NAME( encode(commandBuffer:sourceImage:labels:));
+
+
+-(void) encodeBatchToCommandBuffer: (nonnull id <MTLCommandBuffer>) commandBuffer
+                      sourceImages: (MPSImageBatch * __nonnull) sourceImage
+                            labels: (MPSCNNLossLabelsBatch * __nonnull) labels
+                 destinationImages: (MPSImageBatch * __nonnull) destinationImage
+            MPS_SWIFT_NAME( encode(commandBuffer:sourceImages:labels:destinationImages:));
+
+-(MPSImageBatch*__nonnull) encodeBatchToCommandBuffer: (nonnull id <MTLCommandBuffer>) commandBuffer
+                                         sourceImages: (MPSImageBatch * __nonnull) sourceImage
+                                               labels: (MPSCNNLossLabelsBatch * __nonnull) labels
+            MPS_SWIFT_NAME( encode(commandBuffer:sourceImages:labels:));
+
+@end /* MPSCNNLoss */
+
+
+#ifdef __cplusplus
+}
+#endif
+
+#endif /* MPSCNNLoss_h */
diff -ruN /Applications/Xcode93-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSCNNMath.h /Applications/Xcode93-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSCNNMath.h
--- /Applications/Xcode93-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSCNNMath.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode93-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSCNNMath.h	2018-01-27 01:57:05.000000000 -0500
@@ -0,0 +1,457 @@
+//
+//  MPSCNNMath.h
+//  MPS
+//
+//  Created by Anna Tikhonova on 11/17/17.
+//  Copyright © 2017 Apple. All rights reserved.
+//
+
+#ifndef MPSCNNMath_h
+#define MPSCNNMath_h
+
+#import <MPSNeuralNetwork/MPSCNNKernel.h>
+
+#ifdef __cplusplus
+extern "C" {
+#endif
+
+
+#pragma mark -
+#pragma mark MPSCNNArithmetic
+
+/*!
+ *  @class      MPSCNNArithmetic
+ *  @dependency This depends on Metal.framework
+ *  @discussion The MPSCNNArithmetic filter takes two source images, a primary source image and a
+ *              secondary source image, and outputs a single destination image. It applies an
+ *              element-wise arithmetic operator to each pixel in a primary source image and a
+ *              corresponding pixel in a secondary source image over a specified region.
+ *
+ *              The supported arithmetic operators are the following:
+ *              - Addition
+ *              - Subtraction
+ *              - Multiplication
+ *              - Division
+ *
+ *              This filter takes additional parameters: primaryScale, secondaryScale, and bias. The default
+ *              value for primaryScale and secondaryScale is 1.0f. The default value for bias is 0.0f. This
+ *              filter applies primaryScale, secondaryScale, and bias to the primary source pixel (x) and
+ *              secondary source pixel (y) in the following way:
+ *              - Addition:         result = ((primaryScale * x) + (secondaryScale * y)) + bias
+ *              - Subtraction:      result = ((primaryScale * x) - (secondaryScale * y)) + bias
+ *              - Multiplicaton:    result = ((primaryScale * x) * (secondaryScale * y)) + bias
+ *              - Division:         result = ((primaryScale * x) / (secondaryScale * y)) + bias
+ *
+ *              To clamp the result of an arithmetic operation, where
+ *              result = clamp(result, minimumValue, maximumValue),
+ *              set the minimumValue and maximumValue appropriately. The default value of minimumValue
+ *              is -FLT_MAX. The default value of maximumValue is FLT_MAX.
+ *
+ *              This filter also takes the following additional parameters:
+ *              - primaryStrideInPixelsX, primaryStrideInPixelsY, primaryStrideInFeatureChannels
+ *              - secondaryStrideInPixelsX, secondaryStrideInPixelsY, secondaryStrideInFeatureChannels
+ *              These parameters can be used to control broadcasting for the data stored in the primary and
+ *              secondary source images. For example, setting all strides for the primary source image to 0
+ *              will result in the primarySource image being treated as a scalar value. The only supported
+ *              values are 0 or 1. The default value of these parameters is 1.
+ *
+ *              The number of output feature channels remains the same as the number of input feature
+ *              channels.
+ *
+ *              You must use one of the sub-classes of MPSImageArithmetic.
+ */
+MPS_CLASS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), tvos(11.3))
+@interface MPSCNNArithmetic : MPSCNNBinaryKernel
+
+@property (readwrite, nonatomic) float primaryScale;
+@property (readwrite, nonatomic) float secondaryScale;
+@property (readwrite, nonatomic) float bias;
+
+/*! @property   primaryStrideInPixels
+ *  @abstract   The primarySource stride in the feature channel dimension. The only supported values are 0 or 1.
+ *              The default value for each dimension is 1.
+ */
+@property(readwrite, nonatomic) NSUInteger         primaryStrideInFeatureChannels;
+
+/*! @property   secondaryStrideInPixels
+ *  @abstract   The secondarySource stride in the feature channel dimension. The only supported values are 0 or 1.
+ *              The default value for each dimension is 1.
+ */
+@property(readwrite, nonatomic) NSUInteger         secondaryStrideInFeatureChannels;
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
+/*
+ * You must use one of the sub-classes of MPSCNNArithmetic.
+ */
+-(nonnull instancetype) initWithDevice: (nonnull id <MTLDevice>) device NS_UNAVAILABLE;
+
+@end /* MPSCNNArithmetic */
+
+
+#pragma mark -
+#pragma mark MPSCNNAdd
+    
+/*!
+ *  @class      MPSCNNAdd
+ *  @dependency This depends on Metal.framework.
+ *  @discussion Specifies the addition operator.
+ *              For each pixel in the primary source image (x) and each pixel in a secondary source image (y),
+ *              it applies the following function: result = ((primaryScale * x) + (secondaryScale * y)) + bias.
+ */
+MPS_CLASS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), tvos(11.3))
+@interface  MPSCNNAdd : MPSCNNArithmetic
+
+/*!
+ *  @abstract  Initialize the addition operator.
+ *  @param     device           The device the filter will run on.
+ *  @return    A valid MPSCNNAdd object or nil, if failure.
+ */
+-(nonnull instancetype) initWithDevice: (nonnull id <MTLDevice>) device NS_DESIGNATED_INITIALIZER;
+
+@end    /* MPSCNNAdd */
+
+
+#pragma mark -
+#pragma mark MPSCNNSubtract
+
+/*!
+ *  @class      MPSCNNSubtract
+ *  @dependency This depends on Metal.framework.
+ *  @discussion Specifies the subtraction operator.
+ *              For each pixel in the primary source image (x) and each pixel in a secondary source image (y),
+ *              it applies the following function: result = ((primaryScale * x) - (secondaryScale * y)) + bias.
+ */
+MPS_CLASS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), tvos(11.3))
+@interface  MPSCNNSubtract : MPSCNNArithmetic
+
+/*!
+ *  @abstract  Initialize the subtraction operator
+ *  @param     device           The device the filter will run on.
+ *  @return    A valid MPSCNNSubtract object or nil, if failure.
+ */
+-(nonnull instancetype) initWithDevice: (nonnull id <MTLDevice>) device NS_DESIGNATED_INITIALIZER;
+
+@end    /* MPSCNNSubtract */
+
+
+#pragma mark -
+#pragma mark MPSCNNMultiply
+
+/*!
+ *  @class      MPSCNNMultiply
+ *  @dependency This depends on Metal.framework.
+ *  @discussion Specifies the multiplication operator.
+ *              For each pixel in the primary source image (x) and each pixel in a secondary source image (y),
+ *              it applies the following function: result = ((primaryScale * x) * (secondaryScale * y)) + bias.
+ */
+MPS_CLASS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), tvos(11.3))
+@interface  MPSCNNMultiply : MPSCNNArithmetic
+
+/*!
+ *  @abstract  Initialize the multiplication operator
+ *  @param     device           The device the filter will run on.
+ *  @return    A valid MPSCNNMultiply object or nil, if failure.
+ */
+-(nonnull instancetype) initWithDevice: (nonnull id <MTLDevice>) device NS_DESIGNATED_INITIALIZER;
+
+@end    /* MPSCNNMultiply */
+    
+
+#pragma mark -
+#pragma mark MPSCNNDivide
+
+/*!
+ *  @class      MPSCNNDivide
+ *  @dependency This depends on Metal.framework.
+ *  @discussion Specifies the division operator.
+ *              For each pixel in the primary source image (x) and each pixel in a secondary source image (y),
+ *              it applies the following function: result = ((primaryScale * x) / (secondaryScale * y)) + bias.
+ */
+MPS_CLASS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), tvos(11.3))
+@interface  MPSCNNDivide : MPSCNNArithmetic
+
+/*!
+ *  @abstract  Initialize the division operator
+ *  @param     device           The device the filter will run on.
+ *  @return    A valid MPSCNNDivide object or nil, if failure.
+ */
+-(nonnull instancetype) initWithDevice: (nonnull id <MTLDevice>) device NS_DESIGNATED_INITIALIZER;
+
+@end    /* MPSCNNDivide */
+
+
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
+#ifdef __cplusplus
+}
+#endif
+
+#endif /* MPSCNNMath_h */
diff -ruN /Applications/Xcode93-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSCNNNeuron.h /Applications/Xcode93-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSCNNNeuron.h
--- /Applications/Xcode93-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSCNNNeuron.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode93-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSCNNNeuron.h	2018-01-29 05:15:48.000000000 -0500
@@ -0,0 +1,696 @@
+//
+//  MPSCNNNeuron.h
+//  MPS
+//
+//  Created by Anna Tikhonova on 10/27/17.
+//  Copyright © 2017 Apple. All rights reserved.
+//
+
+#ifndef MPSCNNNeuron_h
+#define MPSCNNNeuron_h
+
+#import <MPSNeuralNetwork/MPSCNNKernel.h>
+#import <MPSNeuralNetwork/MPSCNNNeuronType.h>
+
+#ifdef __cplusplus
+extern "C" {
+#endif
+
+    
+#pragma mark -
+#pragma mark MPSNNNeuronDescriptor
+    
+/*!
+ *  @class      MPSNNNeuronDescriptor
+ *  @dependency This depends on Metal.framework
+ *  @discussion The MPSNNNeuronDescriptor specifies a neuron descriptor.
+ *              Supported neuron types:
+ *
+ *              Neuron type "none": f(x) = x
+ *              Parameters: none
+ *
+ *              ReLU neuron filter: f(x) = x >= 0 ? x : a * x
+ *              This is called Leaky ReLU in literature. Some literature defines
+ *              classical ReLU as max(0, x). If you want this behavior, simply pass a = 0.
+ *              Parameters: a
+ *              For default behavior, set the value of a to 0.0f.
+ *
+ *              Linear neuron filter: f(x) = a * x + b
+ *              Parameters: a, b
+ *              For default behavior, set the value of a to 1.0f and the value of b to 0.0f.
+ *
+ *              Sigmoid neuron filter: f(x) = 1 / (1 + e^-x)
+ *              Parameters: none
+ *
+ *              Hard Sigmoid filter: f(x) = clamp((x * a) + b, 0, 1)
+ *              Parameters: a, b
+ *              For default behavior, set the value of a to 0.2f and the value of b to 0.5f.
+ *
+ *              Hyperbolic tangent (TanH) neuron filter: f(x) = a * tanh(b * x)
+ *              Parameters: a, b
+ *              For default behavior, set the value of a to 1.0f and the value of b to 1.0f.
+ *
+ *              Absolute neuron filter: f(x) = fabs(x)
+ *              Parameters: none
+ *
+ *              Parametric Soft Plus neuron filter: f(x) = a * log(1 + e^(b * x))
+ *              Parameters: a, b
+ *              For default behavior, set the value of a to 1.0f and the value of b to 1.0f.
+ *
+ *              Parametric Soft Sign neuron filter: f(x) = x / (1 + abs(x))
+ *              Parameters: none
+ *
+ *              Parametric ELU neuron filter: f(x) = x >= 0 ? x : a * (exp(x) - 1)
+ *              Parameters: a
+ *              For default behavior, set the value of a to 1.0f.
+ *
+ *              Parametric ReLU (PReLU) neuron filter: Same as ReLU, except parameter
+ *              aArray is per channel.
+ *              For each pixel, applies the following function: f(x_i) = x_i, if x_i >= 0
+ *                                                                     = a_i * x_i if x_i < 0
+ *              i in [0...channels-1]
+ *              i.e. parameters a_i are learned and applied to each channel separately. Compare
+ *              this to ReLu where parameter a is shared across all channels.
+ *              See https://arxiv.org/pdf/1502.01852.pdf for details.
+ *              Parameters: aArray - Array of floats containing per channel value of PReLu parameter
+ *                          count - Number of float values in array aArray.
+ *
+ *              ReLUN neuron filter: f(x) = min((x >= 0 ? x : a * x), b)
+ *              Parameters: a, b
+ *              As an example, the TensorFlow Relu6 activation layer can be implemented
+ *              by setting the parameter b to 6.0f:
+ *              https://www.tensorflow.org/api_docs/cc/class/tensorflow/ops/relu6.
+ *              For default behavior, set the value of a to 1.0f and the value of b to 6.0f.
+ */
+MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), tvos(11.3))
+@interface MPSNNNeuronDescriptor : NSObject <NSCopying>
+
+@property (readwrite, nonatomic) MPSCNNNeuronType neuronType;
+@property (readwrite, nonatomic) float a;
+@property (readwrite, nonatomic) float b;
+@property (readwrite, nonatomic) float c;
+@property (readwrite, nonatomic, nullable, retain) NSData* data; /* Note: data is retained, not copied */
+
+/*!
+ * You must use one of the interfaces below instead.
+ */
+-(nonnull instancetype) init NS_UNAVAILABLE;
+
+/*!
+ *  @abstract  Make a descriptor for a MPSCNNNeuron object.
+ *  @param     neuronType           The type of a neuron filter.
+ *  @return    A valid MPSNNNeuronDescriptor object or nil, if failure.
+ */
++(nonnull MPSNNNeuronDescriptor*) cnnNeuronDescriptorWithType: (MPSCNNNeuronType)neuronType;
+
+/*!
+ *  @abstract  Make a descriptor for a MPSCNNNeuron object.
+ *  @param     neuronType           The type of a neuron filter.
+ *  @param     a                    Parameter "a".
+ *  @return    A valid MPSNNNeuronDescriptor object or nil, if failure.
+ */
++(nonnull MPSNNNeuronDescriptor*) cnnNeuronDescriptorWithType: (MPSCNNNeuronType)neuronType
+                                                            a: (float) a;
+
+/*!
+ *  @abstract  Initialize the neuron descriptor.
+ *  @param     neuronType           The type of a neuron filter.
+ *  @param     a                    Parameter "a".
+ *  @param     b                    Parameter "b".
+ *  @return    A valid MPSNNNeuronDescriptor object or nil, if failure.
+ */
++(nonnull MPSNNNeuronDescriptor*) cnnNeuronDescriptorWithType: (MPSCNNNeuronType)neuronType
+                                                            a: (float) a
+                                                            b: (float) b;
+
+/*!
+ *  @abstract  Make a descriptor for a MPSCNNNeuron object.
+ *  @param     neuronType           The type of a neuron filter.
+ *  @param     a                    Parameter "a".
+ *  @param     b                    Parameter "b".
+ *  @param     c                    Parameter "c".
+ *  @return    A valid MPSNNNeuronDescriptor object or nil, if failure.
+ */
++(nonnull MPSNNNeuronDescriptor*) cnnNeuronDescriptorWithType: (MPSCNNNeuronType)neuronType
+                                                            a: (float) a
+                                                            b: (float) b
+                                                            c: (float) c;
+
+/*! @abstract   Make a descriptor for a neuron of type MPSCNNNeuronTypePReLU.
+ *  @discussion The PReLU neuron is the same as a ReLU neuron, except parameter "a" is per feature channel.
+ *  @param      data                A NSData containing a float array with the per feature channel value
+ *                                  of PReLu parameter. The number of float values in this array usually
+ *                                  corresponds to number of output channels in a convolution layer.
+ *                                  The descriptor retains the NSData object.
+ *  @param      noCopy              An optimization flag that tells us whether the NSData allocation is
+ *                                  suitable for use directly with no copying of the data into internal
+ *                                  storage. This allocation has to match the same restrictions as listed
+ *                                  for the newBufferWithBytesNoCopy:length:options:deallocator: method of
+ *                                  MTLBuffer.
+ *  @return     A valid MPSNNNeuronDescriptor object for a neuron of type MPSCNNNeuronTypePReLU or nil, if failure */
++(nonnull MPSNNNeuronDescriptor*) cnnNeuronPReLUDescriptorWithData: (NSData* _Nonnull) data
+                                                            noCopy: (bool) noCopy;
+
+@end /* MPSNNNeuronDescriptor */
+
+    
+#pragma mark -
+#pragma mark MPSCNNNeuron
+    
+/*!
+ *  @class      MPSCNNNeuron
+ *  @dependency This depends on Metal.framework
+ *  @discussion This filter applies a neuron activation function.
+ *              You must use one of the sub-classes of MPSCNNNeuron.
+ *
+ *  The following filter types are supported:
+ *  MPSCNNNeuronTypeNone            ///< f(x) = x
+ *  MPSCNNNeuronTypeLinear          ///< f(x) = a * x + b
+ *  MPSCNNNeuronTypeReLU            ///< f(x) = x >= 0 ? x : a * x
+ *  MPSCNNNeuronTypeSigmoid         ///< f(x) = 1 / (1 + e^-x)
+ *  MPSCNNNeuronTypeHardSigmoid     ///< f(x) = clamp((x * a) + b, 0, 1)
+ *  MPSCNNNeuronTypeTanH            ///< f(x) = a * tanh(b * x)
+ *  MPSCNNNeuronTypeAbsolute        ///< f(x) = fabs(x)
+ *  MPSCNNNeuronTypeSoftPlus        ///< f(x) = a * log(1 + e^(b * x))
+ *  MPSCNNNeuronTypeSoftSign        ///< f(x) = x / (1 + abs(x))
+ *  MPSCNNNeuronTypeELU             ///< f(x) = x >= 0 ? x : a * (exp(x) - 1)
+ *  MPSCNNNeuronTypePReLU           ///< Same as ReLU except parameter a is per channel
+ *  MPSCNNNeuronTypeReLUN           ///< f(x) = min((x >= 0 ? x : a * x), b)
+ *  MPSCNNNeuronTypePower           ///< f(x) = (a * x + b) ^ c
+ *  MPSCNNNeuronTypeExponential     ///< f(x) = c ^ (a * x + b)
+ *  MPSCNNNeuronTypeLogarithm       ///< f(x) = log_c(a * x + b)
+ */
+MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(10.0), tvos(10.0))
+@interface  MPSCNNNeuron : MPSCNNKernel
+
+@property (readonly, nonatomic) MPSCNNNeuronType neuronType MPS_AVAILABLE_STARTING(macos(10.13), ios(11.0), tvos(11.0));
+@property (readonly, nonatomic) float a;
+@property (readonly, nonatomic) float b;
+@property (readonly, nonatomic) float c;
+@property (readonly, nonatomic, retain, nullable) NSData* data MPS_AVAILABLE_STARTING(macos(10.13), ios(11.0), tvos(11.0));
+
+/*
+ * You must use initWithDevice:neuronDescriptor or use one of the sub-classes of MPSCNNNeuron instead.
+ */
+-(nonnull instancetype) initWithDevice: (nonnull id <MTLDevice>) device NS_UNAVAILABLE;
+
+/*!
+ *  @abstract  Initialize the neuron filter with a neuron descriptor.
+ *  @param     device                   The device the filter will run on.
+ *  @param     neuronDescriptor         The neuron descriptor.
+ *                                      For the neuron of type MPSCNNNeuronTypePReLU, the neuron
+ *                                      descriptor references an NSData object containing a float array
+ *                                      with the per feature channel value of PReLu parameter and, in this
+ *                                      case, the MPSCNNNeuron retains the NSData object.
+ *  @return    A valid MPSCNNNeuron object or nil, if failure.
+ */
+-(nonnull instancetype) initWithDevice: (nonnull id <MTLDevice>) device
+                      neuronDescriptor: (MPSNNNeuronDescriptor* _Nonnull) neuronDescriptor NS_DESIGNATED_INITIALIZER
+MPS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), tvos(11.3));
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
+-(nullable instancetype) initWithCoder:(NSCoder * __nonnull) aDecoder
+                                device:(nonnull id <MTLDevice>) device NS_DESIGNATED_INITIALIZER;
+
+@end    /* MPSCNNNeuron */
+    
+    
+#pragma mark -
+#pragma mark MPSCNNNeuronGradient
+
+/*!
+ *  @class      MPSCNNNeuronGradient
+ *  @dependency This depends on Metal.framework
+ *  @discussion This filter is a backward filter for the neuron activation function filter.
+ *
+ *  The following filter types are supported:
+ *  MPSCNNNeuronTypeNone            ///< df/dx = 1
+ *  MPSCNNNeuronTypeLinear          ///< df/dx = a
+ *  MPSCNNNeuronTypeReLU            ///< df/dx = [ 1, if x >= 0
+ *                                               [ a, if x <  0
+ *  MPSCNNNeuronTypeSigmoid         ///< df/dx = e^x / (e^x + 1)^2
+ *  MPSCNNNeuronTypeHardSigmoid     ///< df/dx = [ a, if (x >= 0) and (x <= 1)
+ *                                               [ 0, otherwise
+ *  MPSCNNNeuronTypeTanH            ///< df/dx = a * b * (1 - tanh^2(b * x))
+ *  MPSCNNNeuronTypeAbsolute        ///< df/dx = sign(x)
+ *  MPSCNNNeuronTypeSoftPlus        ///< df/dx = (a * b * exp(b * x)) / (exp(b * x) + 1)
+ *  MPSCNNNeuronTypeSoftSign        ///< df/dx = 1 / (|x| + 1)^2
+ *  MPSCNNNeuronTypeELU             ///< df/dx = [ a * exp(x), x <  0
+ *                                               [          1, x >= 0
+ *  MPSCNNNeuronTypePReLU           ///< df/dx = [  1, if x >= 0
+ *                                               [ aV, if x <  0
+ *  MPSCNNNeuronTypeReLUN           ///< df/dx = [ 1, if x >= 0
+ *                                               [ a, if x <  0
+ *                                               [ b, if x >= b
+ *  MPSCNNNeuronTypePower           ///< df/dx = a * c * (a * x + b)^(c - 1)
+ *  MPSCNNNeuronTypeExponential     ///< df/dx = [         a * exp(a * x + b), if c == -1
+ *                                               [ a * log(c) * c^(a * x + b), if c != -1
+ *  MPSCNNNeuronTypeLogarithm       ///< df/dx = [            a / (a * in + b), if c == -1
+ *                                               [ a / (log(c) * (a * in + b)), if c != -1
+ *
+ * The result of the above operation is multiplied with the gradient, computed
+ * by the preceeding filter (going backwards).
+ */
+MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), tvos(11.3))
+@interface MPSCNNNeuronGradient : MPSCNNGradientKernel
+
+@property (readonly, nonatomic) MPSCNNNeuronType neuronType;
+@property (readonly, nonatomic) float a;
+@property (readonly, nonatomic) float b;
+@property (readonly, nonatomic) float c;
+@property (readonly, nonatomic, retain, nullable) NSData* data;
+
+/*
+ * You must use initWithDevice:neuronDescriptor or use one of the sub-classes of MPSCNNNeuronGradient instead.
+ */
+-(nonnull instancetype) initWithDevice: (nonnull id <MTLDevice>) device NS_UNAVAILABLE;
+
+/*!
+ *  @abstract  Initialize the neuron gradient filter with a neuron descriptor.
+ *  @param     device                   The device the filter will run on.
+ *  @param     neuronDescriptor         The neuron descriptor.
+ *                                      For the neuron of type MPSCNNNeuronTypePReLU, the neuron
+ *                                      descriptor references an NSData object containing a float array
+ *                                      with the per feature channel value of PReLu parameter and, in this
+ *                                      case, the MPSCNNNeuronGradient retains the NSData object.
+ *  @return    A valid MPSCNNNeuronGradient object or nil, if failure.
+ */
+-(nonnull instancetype) initWithDevice: (nonnull id <MTLDevice>) device
+                      neuronDescriptor: (MPSNNNeuronDescriptor* _Nonnull) neuronDescriptor NS_DESIGNATED_INITIALIZER
+MPS_AVAILABLE_STARTING(macos(10.13), ios(11.0), tvos(11.0));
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
+-(nullable instancetype) initWithCoder:(NSCoder * __nonnull) aDecoder
+                                device:(nonnull id <MTLDevice>) device NS_DESIGNATED_INITIALIZER;
+
+@end /* MPSCNNNeuronGradient */
+
+
+#pragma mark -
+#pragma mark Specific MPSCNNNeuron filters
+
+/*!
+ *  @class      MPSCNNNeuronLinear
+ *  @dependency This depends on Metal.framework
+ *  @discussion Specifies the linear neuron filter. For each pixel, applies the following function: f(x) = a * x + b
+ */
+MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(10.0), tvos(10.0))
+@interface  MPSCNNNeuronLinear : MPSCNNNeuron
+
+/*!
+ *  @abstract  Initialize the linear neuron filter
+ *  @param     device   The device the filter will run on
+ *  @param     a        Filter property "a". See class discussion.
+ *  @param     b        Filter property "b". See class discussion.
+ *  @return    A valid MPSCNNNeuronLinear object or nil, if failure.
+ */
+-(nonnull instancetype) initWithDevice: (nonnull id <MTLDevice>) device
+                                     a: (float) a
+                                     b: (float) b NS_DESIGNATED_INITIALIZER;
+
+/*
+ * You must use initWithDevice:a:b instead
+ */
+-(nonnull instancetype) initWithDevice: (nonnull id <MTLDevice>) device NS_UNAVAILABLE;
+
+@end    /* MPSCNNNeuronLinear */
+    
+    
+/*!
+ *  @class MPSCNNNeuronReLU
+ *  @dependency This depends on Metal.framework
+ *  @discussion Specifies the ReLU neuron filter.
+ *              For each pixel, applies the following function: f(x) = x, if x >= 0
+ *                                                                   = a * x if x < 0
+ *              This is called Leaky ReLU in literature. Some literature defines
+ *              classical ReLU as max(0, x). If you want this behavior, simply pass a = 0
+ */
+MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(10.0), tvos(10.0))
+@interface  MPSCNNNeuronReLU : MPSCNNNeuron
+
+/*!
+ *  @abstract  Initialize the ReLU neuron filter
+ *  @param     device           The device the filter will run on
+ *  @param     a                Filter property "a". See class discussion.
+ *  @return    A valid MPSCNNNeuronReLU object or nil, if failure.
+ */
+-(nonnull instancetype) initWithDevice: (nonnull id <MTLDevice>) device
+                                     a: (float) a NS_DESIGNATED_INITIALIZER;
+
+/*
+ * Use initWithDevice:a: instead
+ */
+-(nonnull instancetype) initWithDevice: (nonnull id <MTLDevice>) device NS_UNAVAILABLE;
+
+@end    /* MPSCNNNeuronReLU */
+    
+/*!
+ *  @class MPSCNNNeuronPReLU
+ *  @dependency This depends on Metal.framework
+ *  @discussion Specifies the parametric ReLU neuron filter.
+ *              For each pixel, applies the following function: f(x_i) = x_i, if x_i >= 0
+ *                                                                     = a_i * x_i if x_i < 0
+ *              i in [0...channels-1]
+ *              i.e. parameters a_i are learned and applied to each channel separately. Compare
+ *              this to ReLu where parameter a is shared across all channels.
+ *              See https://arxiv.org/pdf/1502.01852.pdf for details.
+ */
+MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(11.0), tvos(11.0))
+@interface  MPSCNNNeuronPReLU : MPSCNNNeuron
+
+/*!
+ *  @abstract  Initialize the PReLU neuron filter
+ *  @param     device           The device the filter will run on
+ *  @param     a                Array of floats containing per channel value of PReLu parameter
+ *  @param     count            Number of float values in array a.
+ *                              This usually corresponds to number of output channels in convolution layer
+ *  @return    A valid MPSCNNNeuronPReLU object or nil, if failure.
+ */
+-(nonnull instancetype) initWithDevice: (nonnull id <MTLDevice>) device
+                                     a: (const float* _Nonnull) a
+                                 count: (NSUInteger) count NS_DESIGNATED_INITIALIZER;
+
+/*
+ * Use initWithDevice:a: instead
+ */
+-(nonnull instancetype) initWithDevice: (nonnull id <MTLDevice>) device NS_UNAVAILABLE;
+
+@end    /* MPSCNNNeuronPReLU */
+    
+    
+/*!
+ *  @class MPSCNNNeuronSigmoid
+ *  @dependency This depends on Metal.framework
+ *  @discussion Specifies the sigmoid neuron filter.  For each pixel, applies the following function: f(x) = 1 / (1 + e^-x)
+ */
+MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(10.0), tvos(10.0))
+@interface  MPSCNNNeuronSigmoid : MPSCNNNeuron
+
+/*!
+ *  @abstract  Initialize a neuron filter
+ *  @param      device          The device the filter will run on
+ *  @return     A valid MPSCNNNeuronSigmoid object or nil, if failure.
+ */
+-(nonnull instancetype) initWithDevice: (nonnull id <MTLDevice>) device NS_DESIGNATED_INITIALIZER;
+
+@end    /* MPSCNNNeuronSigmoid */
+    
+    
+/*!
+ *  @class MPSCNNNeuronHardSigmoid
+ *  @dependency This depends on Metal.framework
+ *  @discussion Specifies the hard sigmoid neuron filter.  For each pixel, applies the following function: f(x) = clamp((a * x) + b, 0, 1)
+ */
+MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(11.0), tvos(11.0))
+@interface  MPSCNNNeuronHardSigmoid : MPSCNNNeuron
+
+/*!
+ *  @abstract  Initialize a neuron filter
+ *  @param     device           The device the filter will run on
+ *  @param     a                Filter property "a". See class discussion.
+ *  @param     b                Filter property "b". See class discussion.
+ *  @return    A valid MPSCNNNeuronHardSigmoid object or nil, if failure.
+ */
+-(nonnull instancetype) initWithDevice: (nonnull id <MTLDevice>) device
+                                     a: (float) a
+                                     b: (float) b NS_DESIGNATED_INITIALIZER;
+/*
+ * Use initWithDevice:a:b: instead
+ */
+-(nonnull instancetype) initWithDevice: (nonnull id <MTLDevice>) device NS_UNAVAILABLE;
+
+@end    /* MPSCNNNeuronHardSigmoid */
+    
+    
+/*!
+ *  @class MPSCNNNeuronTanH
+ *  @dependency This depends on Metal.framework
+ *  @discussion Specifies the hyperbolic tangent neuron filter.
+ *              For each pixel, applies the following function: f(x) = a * tanh(b * x)
+ */
+MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(10.0), tvos(10.0))
+@interface  MPSCNNNeuronTanH : MPSCNNNeuron
+
+/*!
+ *  @abstract  Initialize the hyperbolic tangent neuron filter
+ *  @param     device           The device the filter will run on
+ *  @param     a                Filter property "a". See class discussion.
+ *  @param     b                Filter property "b". See class discussion.
+ *  @return    A valid MPSCNNNeuronTanH object or nil, if failure.
+ */
+-(nonnull instancetype) initWithDevice: (nonnull id <MTLDevice>) device
+                                     a: (float) a
+                                     b: (float) b NS_DESIGNATED_INITIALIZER;
+/*
+ * Use initWithDevice:a:b: instead
+ */
+-(nonnull instancetype) initWithDevice: (nonnull id <MTLDevice>) device NS_UNAVAILABLE;
+
+@end    /* MPSCNNNeuronTanH */
+
+
+/*!
+ *  @class MPSCNNNeuronAbsolute
+ *  @dependency This depends on Metal.framework
+ *  @discussion Specifies the absolute neuron filter.  For each pixel, applies the following function: f(x) = | x |
+ */
+MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(10.0), tvos(10.0))
+@interface  MPSCNNNeuronAbsolute : MPSCNNNeuron
+
+/*!
+ *  @abstract  Initialize a neuron filter
+ *  @param      device          The device the filter will run on
+ *  @return     A valid MPSCNNNeuronAbsolute object or nil, if failure.
+ */
+-(nonnull instancetype) initWithDevice: (nonnull id <MTLDevice>) device NS_DESIGNATED_INITIALIZER;
+
+@end    /* MPSCNNNeuronAbsolute */
+    
+    
+/*!
+ *  @class MPSCNNNeuronSoftPlus
+ *  @dependency This depends on Metal.framework
+ *  @discussion Specifies the parametric softplus neuron filter.
+ *              For each pixel, applies the following function: f(x) = a * log(1 + e^(b * x))
+ */
+MPS_CLASS_AVAILABLE_STARTING(macos(10.13), ios(11.0), tvos(11.0))
+@interface  MPSCNNNeuronSoftPlus : MPSCNNNeuron
+
+/*!
+ *  @abstract   Initialize a parametric softplus neuron filter
+ *  @param      device          The device the filter will run on
+ *  @param      a               Filter property "a". See class discussion.
+ *  @param      b               Filter property "b". See class discussion.
+ *  @return     A valid MPSCNNNeuronSoftPlus object or nil, if failure.
+ */
+-(nonnull instancetype) initWithDevice: (nonnull id <MTLDevice>) device
+                                     a: (float) a
+                                     b: (float) b NS_DESIGNATED_INITIALIZER;
+/*
+ * Use initWithDevice:a:b: instead
+ */
+-(nonnull instancetype) initWithDevice: (nonnull id <MTLDevice>) device NS_UNAVAILABLE;
+
+@end    /* MPSCNNNeuronSoftPlus */
+    
+    
+/*!
+ *  @class MPSCNNNeuronSoftSign
+ *  @dependency This depends on Metal.framework
+ *  @discussion Specifies the softsign neuron filter.
+ *              For each pixel, applies the following function: f(x) = x / (1 + abs(x))
+ */
+MPS_CLASS_AVAILABLE_STARTING(macos(10.13), ios(11.0), tvos(11.0))
+@interface  MPSCNNNeuronSoftSign : MPSCNNNeuron
+
+/*!
+ *  @abstract   Initialize a softsign neuron filter
+ *  @param      device          The device the filter will run on
+ *  @return     A valid MPSCNNNeuronSoftSign object or nil, if failure.
+ */
+-(nonnull instancetype) initWithDevice: (nonnull id <MTLDevice>) device NS_DESIGNATED_INITIALIZER;
+
+@end    /* MPSCNNNeuronSoftSign */
+    
+    
+/*!
+ *  @class MPSCNNNeuronELU
+ *  @dependency This depends on Metal.framework
+ *  @discussion Specifies the parametric ELU neuron filter.
+ *              For each pixel, applies the following function: f(x) = [ a * (exp(x) - 1), x <  0
+ *                                                                     [ x               , x >= 0
+ */
+MPS_CLASS_AVAILABLE_STARTING(macos(10.13), ios(11.0), tvos(11.0))
+@interface  MPSCNNNeuronELU : MPSCNNNeuron
+
+/*!
+ *  @abstract   Initialize a parametric ELU neuron filter
+ *  @param      device          The device the filter will run on
+ *  @param      a               Filter property "a". See class discussion.
+ *  @return     A valid MPSCNNNeuronELU object or nil, if failure.
+ */
+-(nonnull instancetype) initWithDevice: (nonnull id <MTLDevice>) device
+                                     a: (float) a NS_DESIGNATED_INITIALIZER;
+/*
+ * Use initWithDevice:a: instead
+ */
+-(nonnull instancetype) initWithDevice: (nonnull id <MTLDevice>) device NS_UNAVAILABLE;
+
+@end    /* MPSCNNNeuronELU */
+    
+    
+/*!
+ *  @class MPSCNNNeuronReLUN
+ *  @dependency This depends on Metal.framework
+ *  @discussion Specifies the ReLUN neuron filter.
+ *              For each pixel, applies the following function: f(x) = [ x    , x >= 0
+ *                                                                     [ a * x, x <  0
+ *                                                                     [ b    , x >= b
+ *              As an example, the TensorFlow Relu6 activation layer can be implemented
+ *              by setting the parameter b to 6.0f:
+ *              https://www.tensorflow.org/api_docs/cc/class/tensorflow/ops/relu6.
+ *
+ *              The default value of a is 1.0f and the default value of b is 6.0f.
+ */
+MPS_CLASS_AVAILABLE_STARTING(macos(10.13), ios(11.0), tvos(11.0))
+@interface  MPSCNNNeuronReLUN : MPSCNNNeuron
+
+/*!
+ *  @abstract   Initialize a ReLUN neuron filter
+ *  @param      device          The device the filter will run on
+ *  @param      a               Filter property "a". See class discussion.
+ *  @param      b               Filter property "b". See class discussion.
+ *  @return     A valid MPSCNNNeuronReLUN object or nil, if failure.
+ */
+-(nonnull instancetype) initWithDevice: (nonnull id <MTLDevice>) device
+                                     a: (float) a
+                                     b: (float) b NS_DESIGNATED_INITIALIZER;
+/*
+ * Use initWithDevice:a: instead
+ */
+-(nonnull instancetype) initWithDevice: (nonnull id <MTLDevice>) device NS_UNAVAILABLE;
+
+@end    /* MPSCNNNeuronReLUN */
+
+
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
+#ifdef __cplusplus
+}
+#endif
+
+#endif /* MPSCNNNeuron_h */
diff -ruN /Applications/Xcode93-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSCNNNeuronType.h /Applications/Xcode93-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSCNNNeuronType.h
--- /Applications/Xcode93-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSCNNNeuronType.h	2018-01-10 22:28:01.000000000 -0500
+++ /Applications/Xcode93-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSCNNNeuronType.h	2018-01-27 01:57:05.000000000 -0500
@@ -30,12 +30,12 @@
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
-    MPSCNNNeuronTypeCount      MPS_ENUM_AVAILABLE_STARTING(macos(10.13), ios(11.0), tvos(11.0)), ///< holds the number of MPSCNNNeuronTypes
+    MPSCNNNeuronTypeCount           MPS_ENUM_AVAILABLE_STARTING(macos(10.13), ios(11.0), tvos(11.0)), ///< holds the number of MPSCNNNeuronTypes
 }
 #if defined(DOXYGEN) || defined(__METAL_VERSION__)
     MPSCNNNeuronType
diff -ruN /Applications/Xcode93-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSCNNNormalization.h /Applications/Xcode93-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSCNNNormalization.h
--- /Applications/Xcode93-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSCNNNormalization.h	2018-01-10 23:23:45.000000000 -0500
+++ /Applications/Xcode93-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSCNNNormalization.h	2018-01-27 02:21:17.000000000 -0500
@@ -15,7 +15,9 @@
 extern "C" {
 #endif
 
-    
+
+#pragma mark - SpatialNormalization
+
 /*!
  *  @class MPSCNNSpatialNormalization
  *  @dependency This depends on Metal.framework
@@ -30,7 +32,7 @@
  *              parameters delta and alpha does not result in a situation where the denominator
  *              becomes zero - in such situations the resulting pixel-value is undefined.
  */
-NS_CLASS_AVAILABLE( 10_12, 10_0 )
+MPS_CLASS_AVAILABLE_STARTING( macos(10.12), ios(10.0), tvos(10.0))
 @interface MPSCNNSpatialNormalization : MPSCNNKernel
 
 /*! @property   alpha
@@ -91,11 +93,94 @@
  */
 -(nonnull instancetype) initWithDevice: (nonnull id <MTLDevice>) device NS_UNAVAILABLE;
 
+@end    /* MPSCNNSpatialNormalization */
+
+
 /*!
- * NOTE:    The encodeToCommandBuffer API in MPSUnaryImageKernel can be used to encode a
- *          MPSCNNSpatialNormalization filter to a MTLCommandBuffer.
+ *  @class MPSCNNSpatialNormalizationGradient
+ *  @dependency This depends on Metal.framework
+ *  @discussion Specifies the spatial normalization gradient filter.
+ *              The spatial normalization for a feature channel applies the filter over local regions which extend
+ *              spatially, but are in separate feature channels (i.e., they have shape 1 x kernelWidth x kernelHeight).
+ *              For each feature channel, the function computes the sum of squares of X inside each rectangle, N2(i,j).
+ *              It then divides each element of X as follows:
+ *                  Y(i,j) = X(i,j) / (delta + alpha/(kw*kh) * N2(i,j))^beta,
+ *              where kw and kh are the kernelWidth and the kernelHeight.
+ *              It is the end-users responsibility to ensure that the combination of the
+ *              parameters delta and alpha does not result in a situation where the denominator
+ *              becomes zero - in such situations the resulting pixel-value is undefined.
+ *
+ *              T(i,j) = (delta + alpha/(kw*kh) * N2(i,j))
+ *              N      = kw * kh
+ *
+ *              OutputGradient:
+ *                  dZ/dX(i,j) =  T(i,j)^(-beta) * ( dZ/dY(i,j) - (2*alpha*beta*X(i,j)/T(i,j)) * (sum_{l,k in L(i),K(j)} dZ/dY(l,k)*X(l,k)) )
+ *              N is the kernel size. The window R(k) itself is defined as:
+ *                  L(i) = [i-floor((kw-1)/2), i+floor(kw/2]
+ *                  K(j) = [j-floor((kh-1)/2), j+floor(kh/2]
+ *
+ *              For correct gradient computation all parameters must be the same as the original normalization filter.
  */
-@end    /* MPSCNNSpatialNormalization */
+
+MPS_CLASS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), tvos(11.3))
+@interface MPSCNNSpatialNormalizationGradient : MPSCNNGradientKernel
+
+/*! @property   alpha
+ *  @abstract   The value of alpha.  Default is 1.0. Must be non-negative.
+ */
+@property (readwrite, nonatomic) float   alpha;
+
+/*! @property   beta
+ *  @abstract   The value of beta.  Default is 5.0
+ */
+@property (readwrite, nonatomic) float   beta;
+
+/*! @property   delta
+ *  @abstract   The value of delta.  Default is 1.0
+ */
+@property (readwrite, nonatomic) float   delta;
+
+/*! @property   kernelWidth
+ *  @abstract   The width of the filter window
+ */
+@property(readonly, nonatomic) NSUInteger       kernelWidth;
+
+/*! @property   kernelHeight
+ *  @abstract   The height of the filter window
+ */
+@property(readonly, nonatomic) NSUInteger       kernelHeight;
+
+/*!
+ *  @abstract  Initialize a spatial normalization filter
+ *  @param      device              The device the filter will run on
+ *  @param      kernelWidth         The width of the kernel
+ *  @param      kernelHeight        The height of the kernel
+ *  @return     A valid MPSCNNSpatialNormalization object or nil, if failure.
+ *
+ *  NOTE:  For now, kernelWidth must be equal to kernelHeight
+ */
+-(nonnull instancetype) initWithDevice: (nonnull id <MTLDevice>) device
+                           kernelWidth: (NSUInteger) kernelWidth
+                          kernelHeight: (NSUInteger) kernelHeight NS_DESIGNATED_INITIALIZER;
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
+@end    /* MPSCNNSpatialNormalizationGradient */
+
+
+#pragma mark - LocalContrastNormalization
+
 
 /*!
  *  @class MPSCNNLocalContrastNormalization
@@ -204,11 +289,125 @@
  */
 -(nonnull instancetype) initWithDevice: (nonnull id <MTLDevice>) device NS_UNAVAILABLE;
 
+@end    /* MPSCNNLocalContrastNormalization */
+
+
 /*!
- * NOTE:    The encodeToCommandBuffer API in MPSUnaryImageKernel can be used to encode a
- *          MPSCNNLocalContrastNormalization filter to a MTLCommandBuffer.
+ *  @class MPSCNNLocalContrastNormalizationGradient
+ *  @dependency This depends on Metal.framework
+ *  @discussion Specifies the local contrast normalization gradient filter.
+ *              The local contrast normalization is quite similar to spatial normalization
+ *              (see @ref MPSCNNSpatialNormalization) in that it applies the filter over local regions which extend
+ *              spatially, but are in separate feature channels (i.e., they have shape 1 x kernelWidth x kernelHeight),
+ *              but instead of dividing by the local "energy" of the feature, the denominator uses the local variance
+ *              of the feature - effectively the mean value of the feature is subtracted from the signal.
+ *              For each feature channel, the function computes the variance VAR(i,j) and
+ *              mean M(i,j) of X(i,j) inside each rectangle around the spatial point (i,j).
+ *
+ *              Then the result is computed for each element of X as follows:
+ *
+ *                  Y(i,j) = pm + ps * ( X(i,j) - p0 * M(i,j)) / (delta + alpha * VAR(i,j))^beta,
+ *
+ *              where kw and kh are the kernelWidth and the kernelHeight and pm, ps and p0 are parameters that
+ *              can be used to offset and scale the result in various ways. For example setting
+ *              pm=0, ps=1, p0=1, delta=0, alpha=1.0 and beta=0.5 scales input data so that the result has
+ *              unit variance and zero mean, provided that input variance is positive.
+ *              It is the end-users responsibility to ensure that the combination of the
+ *              parameters delta and alpha does not result in a situation where the denominator
+ *              becomes zero - in such situations the resulting pixel-value is undefined. A good way to guard
+ *              against tiny variances is to regulate the expression with a small value for delta, for example
+ *              delta = 1/1024 = 0.0009765625.
+ *
+ *              T(i,j) = (delta + alpha * VAR(i,j))
+ *              N      = kw * kh
+ *
+ *              OutputGradient:
+ *                  dZ/dX(i,j) =  ps * T(i,j)^(-beta) * ( dZ/dY(i,j) - (sum_{l,k in L(i),K(j)} dZ/dY(l,k) * (((p0/N) + (2*alpha*beta/N)*(X(k,l)-1)*(X(i,j)-M(i,j)*p0)/T(i,j)))) )
+ *              N is the kernel size. The window L(i) and K(j) itself is defined as:
+ *                  L(i) = [i-floor((kw-1)/2), i+floor(kw/2]
+ *                  K(j) = [j-floor((kh-1)/2), j+floor(kh/2]
+ *
+ *              For correct gradient computation all parameters must be the same as the original normalization filter.
  */
-@end    /* MPSCNNLocalContrastNormalization */
+MPS_CLASS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), tvos(11.3))
+@interface MPSCNNLocalContrastNormalizationGradient : MPSCNNGradientKernel
+
+/*! @property   alpha
+ *  @abstract   The value of alpha.  Default is 0.0
+ *  @discussion The default value 0.0 is not recommended and is
+ *              preserved for backwards compatibility. With alpha 0,
+ *              it performs a local mean subtraction. The
+ *              MPSCNNLocalContrastNormalizationNode used with
+ *              the MPSNNGraph uses 1.0 as a default.
+ */
+@property (readwrite, nonatomic) float   alpha;
+
+/*! @property   beta
+ *  @abstract   The value of beta.  Default is 0.5
+ */
+@property (readwrite, nonatomic) float   beta;
+
+/*! @property   delta
+ *  @abstract   The value of delta.  Default is 1/1024
+ */
+@property (readwrite, nonatomic) float   delta;
+
+/*! @property   p0
+ *  @abstract   The value of p0.  Default is 1.0
+ */
+@property (readwrite, nonatomic) float   p0;
+
+/*! @property   pm
+ *  @abstract   The value of pm.  Default is 0.0
+ */
+@property (readwrite, nonatomic) float   pm;
+
+/*! @property   ps
+ *  @abstract   The value of ps.  Default is 1.0
+ */
+@property (readwrite, nonatomic) float   ps;
+
+/*! @property   kernelWidth
+ *  @abstract   The width of the filter window
+ */
+@property(readonly, nonatomic) NSUInteger       kernelWidth;
+
+/*! @property   kernelHeight
+ *  @abstract   The height of the filter window
+ */
+@property(readonly, nonatomic) NSUInteger       kernelHeight;
+
+/*!
+ *  @abstract  Initialize a local contrast normalization filter
+ *  @param      device              The device the filter will run on
+ *  @param      kernelWidth         The width of the kernel
+ *  @param      kernelHeight        The height of the kernel
+ *  @return     A valid MPSCNNLocalContrastNormalization object or nil, if failure.
+ *
+ *  NOTE:  For now, kernelWidth must be equal to kernelHeight
+ */
+-(nonnull instancetype) initWithDevice: (nonnull id <MTLDevice>) device
+                           kernelWidth: (NSUInteger) kernelWidth
+                          kernelHeight: (NSUInteger) kernelHeight NS_DESIGNATED_INITIALIZER;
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
+@end    /* MPSCNNLocalContrastNormalizationGradient */
+
+
+#pragma mark - CrossChannelNormalization
 
 
 /*!
@@ -284,11 +483,85 @@
  */
 -(nonnull instancetype) initWithDevice: (nonnull id <MTLDevice>) device NS_UNAVAILABLE;
 
+
+@end    /* MPSCNNCrossChannelNormalization */
+
+
+/*!
+ *  @class MPSCNNCrossChannelNormalizationGradient
+ *  @dependency This depends on Metal.framework
+ *  @discussion Specifies the normalization gradient filter across feature channels.
+ *               This normalization filter applies the filter to a local region across nearby feature channels,
+ *              but with no spatial extent (i.e., they have shape kernelSize x 1 x 1).
+ *              The normalized output is given by:
+ *                  Y(i,j,k) = X(i,j,k) / L(i,j,k)^beta,
+ *              where the normalizing factor is:
+ *                  L(i,j,k) = delta + alpha/N * (sum_{q in Q(k)} X(i,j,q)^2, where
+ *              N is the kernel size. The window Q(k) itself is defined as:
+ *                  Q(k) = [max(0, k-floor(N/2)), min(D-1, k+floor((N-1)/2)], where
+ *
+ *              k is the feature channel index (running from 0 to D-1) and
+ *              D is the number of feature channels, and alpha, beta and delta are paremeters.
+ *              It is the end-users responsibility to ensure that the combination of the
+ *              parameters delta and alpha does not result in a situation where the denominator
+ *              becomes zero - in such situations the resulting pixel-value is undefined.
+ *
+ *              OutputGradient:
+ *                  dZ/dX(i,j,k) = dZ/dY(i,j,k) * (L(i,j,k)^-beta) - 2 * alpha * beta * X(i,j,k) * ( sum_{r in R(k)} dZ/dY(i,j,r) * X(i,j,r) * (L(i,j,r) ^ (-beta-1)) )
+ *              N is the kernel size. The window L(i) and K(j) itself is defined as:
+ *                  R(k) = [max(0, k-floor((N-1)/2)), min(D-1, k+floor(N/2)]
+ *
+ *              For correct gradient computation all parameters must be the same as the original normalization filter.
+ */
+MPS_CLASS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), tvos(11.3))
+@interface MPSCNNCrossChannelNormalizationGradient : MPSCNNGradientKernel
+
+/*! @property   alpha
+ *  @abstract   The value of alpha.  Default is 1.0. Must be non-negative.
+ */
+@property (readwrite, nonatomic) float   alpha;
+
+/*! @property   beta
+ *  @abstract   The value of beta.  Default is 5.0
+ */
+@property (readwrite, nonatomic) float   beta;
+
+/*! @property   delta
+ *  @abstract   The value of delta.  Default is 1.0
+ */
+@property (readwrite, nonatomic) float   delta;
+
+/*! @property   kernelSize
+ *  @abstract   The size of the square filter window.  Default is 5
+ */
+@property(readonly, nonatomic) NSUInteger       kernelSize;
+
 /*!
- * NOTE:    The encodeToCommandBuffer API in MPSUnaryImageKernel can be used to encode a
- *          MPSCNNCrossChannelNormalization filter to a MTLCommandBuffer.
+ *  @abstract  Initialize a cross channel normalization gradient filter
+ *  @param      device              The device the filter will run on
+ *  @param      kernelSize          The kernel filter size in each dimension.
+ *  @return     A valid MPSCNNCrossChannelNormalization object or nil, if failure.
+ *
  */
-@end    /* MPSCNNCrossChannelNormalization */
+-(nonnull instancetype) initWithDevice: (nonnull id <MTLDevice>) device
+                            kernelSize: (NSUInteger) kernelSize NS_DESIGNATED_INITIALIZER;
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
+@end    /* MPSCNNCrossChannelNormalizationGradient */
+
+
 
 #ifdef __cplusplus
 }
diff -ruN /Applications/Xcode93-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSCNNPooling.h /Applications/Xcode93-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSCNNPooling.h
--- /Applications/Xcode93-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSCNNPooling.h	2018-01-10 22:28:01.000000000 -0500
+++ /Applications/Xcode93-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSCNNPooling.h	2018-01-27 02:21:17.000000000 -0500
@@ -17,7 +17,6 @@
 #endif
 
 
-
 /*!
  *  @class      MPSCNNPooling
  *  @dependency This depends on Metal.framework
@@ -57,8 +56,6 @@
                        strideInPixelsX: (NSUInteger) strideInPixelsX
                        strideInPixelsY: (NSUInteger) strideInPixelsY NS_DESIGNATED_INITIALIZER;
 
-
-
 /*! @abstract NSSecureCoding compatability
  *  @discussion See @ref MPSKernel#initWithCoder.
  *  @param      aDecoder    The NSCoder subclass with your serialized MPSCNNPooling
@@ -220,7 +217,6 @@
                        strideInPixelsX: (NSUInteger) strideInPixelsX
                        strideInPixelsY: (NSUInteger) strideInPixelsY NS_DESIGNATED_INITIALIZER;
 
-
 /*! @abstract NSSecureCoding compatability
  *  @discussion See @ref MPSKernel#initWithCoder.
  *  @param      aDecoder    The NSCoder subclass with your serialized MPSCNNPooling
@@ -271,9 +267,6 @@
 @property(readwrite, nonatomic) NSUInteger zeroPadSizeY;
 
 
-
-
-
 /*!
  *  @abstract   Initialize a MPSCNNPoolingAverage pooling filter
  *  @param      device              The device the filter will run on
@@ -335,19 +328,18 @@
  *  @param      device      The MTLDevice on which to make the MPSCNNPooling
  *  @return     A new MPSCNNPooling object, or nil if failure.
  */
--(nullable instancetype) initWithCoder:(NSCoder * __nonnull)aDecoder
-                                device:(nonnull id <MTLDevice>) device NS_DESIGNATED_INITIALIZER;
+-(nullable instancetype) initWithCoder: (NSCoder * __nonnull)aDecoder
+                                device: (nonnull id <MTLDevice>) device NS_DESIGNATED_INITIALIZER;
 
 @end    /* MPSCNNPoolingL2Norm */
 
-
 /*!
  *  @class MPSCNNDilatedPoolingMax
  *  @dependency This depends on Metal.framework
  *  @discussion Specifies the dilated max pooling filter.  For each pixel, returns the maximum value of pixels
- *              in the kernelWidth x kernelHeight filter region by step size dilationFactorX x dilationFactorY.
+ *              in the kernelWidth x kernelHeight filter region by step size dilationRateX x dilationRateY.
  */
-MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(11.0), tvos(11.0))
+MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(11.0), tvos(11.0) )
 @interface  MPSCNNDilatedPoolingMax : MPSCNNPooling
 
 /*! @property   dilationRateX
@@ -383,8 +375,6 @@
                        strideInPixelsX: (NSUInteger) strideInPixelsX
                        strideInPixelsY: (NSUInteger) strideInPixelsY NS_DESIGNATED_INITIALIZER;
 
-
-
 /*! @abstract NSSecureCoding compatability
  *  @discussion See @ref MPSKernel.h initWithCoder.
  *  @param      aDecoder    The NSCoder subclass with your serialized MPSCNNDilatedPoolingMax
@@ -397,6 +387,401 @@
 @end    /* MPSCNNDilatedPoolingMax */
 
 
+
+
+
+
+
+
+
+
+
+
+
+
+
+#pragma mark --
+#pragma mark Pooling Gradient Kernels
+
+/*!
+ *  @class MPSCNNPoolingGradient
+ *  @dependency This depends on Metal.framework
+ *  @discussion Specifies the base class for computing the gradient of the pooling filters.
+ *              The operation backpropagates a gradient vector using the chain rule.
+ *
+ *              Given the input gradient vector dL(x) = dL/d out(x), which is the derivative of the
+ *              loss-function wrt. (original) pooling filter output the output gradient at position y
+ *              (dL/d in(y)) is computed as follows:
+ *
+ *                  dL/d in(y) = sum_x (dL/d out(x)) * (d out(x)/d in(y)), where
+ *
+ *              the sum runs over the input gradient pixels starting from primaryOffset
+ *              extending to primaryOffset + sourceSize. Note here that we need a separate
+ *              variable 'sourceSize' to specify which input gradients are included in the output
+ *              gradient computation as this information cannot be deduced directly from the cliprect
+ *              size due to fractional striding or simply because the user wants to examine a subset
+ *              of the contributions to the gradients. In normal operation the sourceSize is specified
+ *              as the cliprect.size of the forward pooling filter in order to compute the gradients for
+ *              all outputs the forward direction produced and the primaryOffset is set to
+ *              cliprect.origin of the original forward pooling operation for the same reason.
+ *
+ *              The cliprect property of the filter allows the user to send the gradients to a new location,
+ *              which may not match the original forward pooling filter window locations:
+ *              The index 'y' in the formula above refers to the pixel location in the secondary source,
+ *              which is the source image of the original forward pooling filter and secondaryOffset specifies
+ *              the center of the first pooling window as specified in MPSCNNPooling filter specification.
+ *              The first (top leftmost) pixel written into the cliprect computes the derivative of the first pixel
+ *              within the first pooling window that is contained within the secondary source image and
+ *              subsequent values are defined by normal striding rules from secondary source to primary source.
+ *              This means that typically the cliprect is set to fill the effective source area of the original forward
+ *              operation, clamped to edges of the original source image, which in the normal case is the same size
+ *              as the size of the gradient destination image.
+ *
+ *              If there are any values in the destination cliprect that do not contribute to the forward
+ *              pooling result in the area specified by primaryOffset and sourceSize,
+ *              due to large strides or dilation factors or simply because all forward pass induced values would be
+ *              outside the source area, then those result values are set to zero.
+ *
+ *              The actual value of d out(x) / d in(y) depends on the pooling operation and these are defined in the
+ *              subclasses of MPSCNNPoolingGradient.
+ */
+MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), tvos(11.3))
+@interface  MPSCNNPoolingGradient : MPSCNNGradientKernel
+
+/*! @property   sourceSize
+ *  @abstract   An optional source size which defines together with primaryOffset, the set of input gradient
+ *              pixels to take into account in the gradient computations.
+ *  @discussion A MTLSize that together with primaryOffset indicates which part of the source gradient to consider.
+ *              If the area does not lie completely within the primary source image, the intersection between
+ *              source area rectangle and primary source bounds is used.
+ *              Default: A size where every component is NSUIntegerMax indicating the entire rest of the image,
+ *              starting from an offset (see primaryOffset).
+ */
+@property (readwrite, nonatomic) MTLSize               sourceSize;
+
+/*!
+ *  @abstract  Initialize a gradient pooling filter
+ *  @param      device              The device the filter will run on
+ *  @param      kernelWidth         The width of the kernel.  Can be an odd or even value.
+ *  @param      kernelHeight        The height of the kernel.  Can be an odd or even value.
+ *  @return     A valid MPSCNNPoolingGradient object or nil, if failure.
+ *
+ */
+-(nonnull instancetype) initWithDevice: (nonnull id <MTLDevice>) device
+                           kernelWidth: (NSUInteger) kernelWidth
+                          kernelHeight: (NSUInteger) kernelHeight;
+
+/*!
+ *  @abstract  Initialize a gradient pooling filter
+ *  @param      device              The device the filter will run on
+ *  @param      kernelWidth         The width of the kernel.  Can be an odd or even value.
+ *  @param      kernelHeight        The height of the kernel.  Can be an odd or even value.
+ *  @param      strideInPixelsX     The input stride (upsampling factor) in the x dimension.
+ *  @param      strideInPixelsY     The input stride (upsampling factor) in the y dimension.
+ *  @return     A valid MPSCNNPoolingGradient object or nil, if failure.
+ *
+ */
+-(nonnull instancetype) initWithDevice: (nonnull id <MTLDevice>) device
+                           kernelWidth: (NSUInteger) kernelWidth
+                          kernelHeight: (NSUInteger) kernelHeight
+                       strideInPixelsX: (NSUInteger) strideInPixelsX
+                       strideInPixelsY: (NSUInteger) strideInPixelsY NS_DESIGNATED_INITIALIZER;
+
+/*
+ * Use initWithDevice:kernelWidth:kernelHeight:strideInPixelsX:strideInPixelsY: instead
+ */
+-(nonnull instancetype) initWithDevice: (nonnull id <MTLDevice>) device NS_UNAVAILABLE;
+
+
+/*! @abstract NSSecureCoding compatability
+ *  @discussion See @ref MPSKernel#initWithCoder.
+ *  @param      aDecoder    The NSCoder subclass with your serialized MPSCNNPoolingGradient
+ *  @param      device      The MTLDevice on which to make the MPSCNNPoolingGradient
+ *  @return     A new MPSCNNPooling object, or nil if failure.
+ */
+-(nullable instancetype) initWithCoder:(NSCoder * __nonnull)aDecoder
+                                device:(nonnull id <MTLDevice>) device NS_DESIGNATED_INITIALIZER;
+
+@end    /* MPSCNNPoolingGradient */
+
+
+/*!
+ *  @class MPSCNNPoolingAverageGradient
+ *  @dependency This depends on Metal.framework
+ *  @discussion Specifies the filter for computing the gradient of the average pooling filter.
+ *              The operation backpropagates a gradient vector using chain rule.
+ *
+ *              Average pooling forward pass is defined as:
+ *
+ *                  out(x) = sum_{dx \in Window(x)} in(s*x+dx) / N(x), where
+ *
+ *              the pooling window definition 'Window(x)' follows MPSCNNPooling specification,
+ *              'N(x)' is effective pooling window size in pixels as specified in MPSCNNPoolingAverage,
+ *              's' is the pixel stride and in() is the source input image.
+ *
+ *              Hence the partial derivative of the output value wrt. to the input value needed in the
+ *              gradient backpropagation in MPSCNNPoolingGradient is:
+ *
+ *                  d out(x)/d in(y) = sum_{dx \in Window(x)} delta_{s*x+dx, y} / N(x), where
+ *
+ *              delta_{x,y} is the Kronecker delta symbol for which
+ *
+ *                  delta_{x,y} =  {  1, when x == y
+ *                                 {  0, otherwise.
+ *
+ *              In practice this means that the gradient value for the destination image at pixel 'x' is
+ *              the sum over these contributions coming from all pooling windows that contribute
+ *              to the average pooling computation in the forward pass, multiplied by the input
+ *              gradient value in the source area of the corresponding pooling window.
+ *
+ *              Note: As average pooling is a linear operation of its inputs, the gradient does not
+ *              depend at all on the original input values, but the original input image size is needed
+ *              so that we know the limits where the input values seize to exist to inhibit accumulation
+ *              of gradient values for those pixels. Therefore, as secondary input, any correctly sized
+ *              image will produce correct results for the gradient backpropagation and hence it is
+ *              recommended to use a temporary image of correct size (see MPSTemporaryImage) for the
+ *              secondary source image parameter.
+ */
+MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), tvos(11.3))
+@interface  MPSCNNPoolingAverageGradient : MPSCNNPoolingGradient
+
+
+/*! @property   zeroPadSizeX
+ *  @abstract   How much zero padding to apply to both left and right borders of the input image for average pooling,
+ *              when using @see edgeMode MPSImageEdgeModeClamp. For @see edgeMode MPSImageEdgeModeZero this property is
+ *              ignored and the area outside the image is interpreted to contain zeros.
+ *              The zero padding size is used to shrink the pooling window to fit inside the area bound by the source image
+ *              and its padding region, but the effect is that the normalization factor of the average computation is computed
+ *              also for the zeros in the padding region.
+ */
+@property(readwrite, nonatomic) NSUInteger zeroPadSizeX;
+
+/*! @property   zeroPadSizeY
+ *  @abstract   How much zero padding to apply to both top and bottom borders of the input image for average pooling,
+ *              when using @see edgeMode MPSImageEdgeModeClamp. For @see edgeMode MPSImageEdgeModeZero this property is
+ *              ignored and the area outside the image is interpreted to contain zeros.
+ *              The zero padding size is used to shrink the pooling window to fit inside the area bound by the source image
+ *              and its padding region, but the effect is that the normalization factor of the average computation is computed
+ *              also for the zeros in the padding region.
+ */
+@property(readwrite, nonatomic) NSUInteger zeroPadSizeY;
+
+
+/*!
+ *  @abstract  Initialize a gradient average pooling filter
+ *  @param      device              The device the filter will run on
+ *  @param      kernelWidth         The width of the kernel.  Can be an odd or even value.
+ *  @param      kernelHeight        The height of the kernel.  Can be an odd or even value.
+ *  @param      strideInPixelsX     The input stride (upsampling factor) in the x dimension.
+ *  @param      strideInPixelsY     The input stride (upsampling factor) in the y dimension.
+ *  @return     A valid MPSCNNPoolingGradient object or nil, if failure.
+ *
+ */
+-(nonnull instancetype) initWithDevice: (nonnull id <MTLDevice>) device
+                           kernelWidth: (NSUInteger) kernelWidth
+                          kernelHeight: (NSUInteger) kernelHeight
+                       strideInPixelsX: (NSUInteger) strideInPixelsX
+                       strideInPixelsY: (NSUInteger) strideInPixelsY NS_DESIGNATED_INITIALIZER;
+
+
+/*! @abstract NSSecureCoding compatability
+ *  @discussion See @ref MPSKernel#initWithCoder.
+ *  @param      aDecoder    The NSCoder subclass with your serialized MPSCNNPoolingAverageGradient
+ *  @param      device      The MTLDevice on which to make the MPSCNNPoolingAverageGradient
+ *  @return     A new MPSCNNPoolingAverageGradient object, or nil if failure.
+ */
+-(nullable instancetype) initWithCoder:(NSCoder * __nonnull)aDecoder
+                                device:(nonnull id <MTLDevice>) device NS_DESIGNATED_INITIALIZER;
+
+@end    /* MPSCNNPoolingAverageGradient */
+
+
+
+
+
+/*!
+ *  @class MPSCNNPoolingMaxGradient
+ *  @dependency This depends on Metal.framework
+ *  @discussion Specifies the filter for computing the gradient of the max pooling filter.
+ *              The operation backpropagates a gradient vector using chain rule.
+ *
+ *              Dilated Max pooling forward pass is defined as:
+ *
+ *                  out(x) = max_{dx \in Window(x)} in(s*x+D*dx), where
+ *
+ *              the pooling window definition 'Window(x)' follows MPSCNNPooling specification,
+ *              's' is the pixel stride and in() is the source input image and D is the dilation factor.
+ *              For MPSCNNPoolingMaxGradient the dilationRate 'D' is one. NOTE: For even-sized pooling
+ *              windows with dilation rate greater than one the effective pooling window is centered
+ *              around s*x with non-even windows leaning towards top-left corner. For example if
+ *              kernel width = 2, dilation rate = 3, then the pooling considers positions '-2' and '+1'
+ *              relative to the pooling window center 's*x'.
+ *
+ *              Hence the partial derivative of the output value wrt. to the input value needed in the
+ *              gradient backpropagation in MPSCNNPoolingGradient is:
+ *
+ *                  d out(x)/d in(y) = delta_{x_m, y}, where
+ *
+ *              delta_{x,y} is the Kronecker delta symbol (see MPSCNNPoolingAverageGradient) and x_m
+ *              is the index of the maximum value in the corresponding pooling window.
+ *
+ *              In practice this means that the gradient value for the destination image at pixel 'x' is
+ *              the sum over these contributions coming from all pooling windows that contribute
+ *              to the max pooling computation in the forward pass, multiplied by the input
+ *              gradient value in the source area of the corresponding pooling window. If there are
+ *              multiple maximal values within a single pooling window one of them is picked for the
+ *              gradient and this decision is implementation specific, which means that it can vary
+ *              between different architectures and even between different filter parameters.
+ *
+ *              Note: The gradient max pooling needs the secondary input image in order to compute
+ *              the indices of maximal values for each pooling window, but this means redundant computations.
+ *              Later we may add encode calls to MPSCNNPoolingMax that produce a state that contains the
+ *              coordinates of the maximal values to be consumed by the gradient filters.
+ */
+MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), tvos(11.3))
+@interface  MPSCNNPoolingMaxGradient : MPSCNNPoolingGradient
+
+
+/*!
+ *  @abstract  Initialize a gradient max pooling filter
+ *  @param      device              The device the filter will run on
+ *  @param      kernelWidth         The width of the kernel.  Can be an odd or even value.
+ *  @param      kernelHeight        The height of the kernel.  Can be an odd or even value.
+ *  @param      strideInPixelsX     The input stride (upsampling factor) in the x dimension.
+ *  @param      strideInPixelsY     The input stride (upsampling factor) in the y dimension.
+ *  @return     A valid MPSCNNPoolingGradient object or nil, if failure.
+ *
+ */
+-(nonnull instancetype) initWithDevice: (nonnull id <MTLDevice>) device
+                           kernelWidth: (NSUInteger) kernelWidth
+                          kernelHeight: (NSUInteger) kernelHeight
+                       strideInPixelsX: (NSUInteger) strideInPixelsX
+                       strideInPixelsY: (NSUInteger) strideInPixelsY NS_DESIGNATED_INITIALIZER;
+
+/*! @abstract NSSecureCoding compatability
+ *  @discussion See @ref MPSKernel#initWithCoder.
+ *  @param      aDecoder    The NSCoder subclass with your serialized MPSCNNPoolingMaxGradient
+ *  @param      device      The MTLDevice on which to make the MPSCNNPoolingMaxGradient
+ *  @return     A new MPSCNNPoolingMaxGradient object, or nil if failure.
+ */
+-(nullable instancetype) initWithCoder:(NSCoder * __nonnull)aDecoder
+                                device:(nonnull id <MTLDevice>) device NS_DESIGNATED_INITIALIZER;
+
+@end    /* MPSCNNPoolingMaxGradient */
+
+
+/*!
+ *  @class MPSCNNPoolingL2NormGradient
+ *  @dependency This depends on Metal.framework
+ *  @discussion Specifies the filter for computing the gradient of the L2-Norm pooling filter.
+ *              The operation backpropagates a gradient vector using chain rule.
+ *
+ *              L2-Norm pooling forward pass is defined as:
+ *
+ *                  out(x) = sqrt( sum_{dx \in Window(x)} in(s*x+dx) * in(s*x+dx) ), where
+ *
+ *              the pooling window definition 'Window(x)' follows MPSCNNPooling specification and
+ *              's' is the pixel stride and in() is the source input image.
+ *
+ *              Hence the partial derivative of the output value wrt. to the input value needed in the
+ *              gradient backpropagation in MPSCNNPoolingGradient is:
+ *
+ *                  d out(x)/d in(y) = sum_{dx \in Window(x)} delta_{s*x+dx, y} in(s*x+dx) / out(x), where
+ *
+ *              delta_{x,y} is the Kronecker delta symbol for which
+ *
+ *                  delta_{x,y} =  {  1, when x == y
+ *                                 {  0, otherwise,
+ *              and out(x) is the L2-norm pooling value at point 'x' defined above.
+ */
+MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), tvos(11.3))
+@interface  MPSCNNPoolingL2NormGradient : MPSCNNPoolingGradient
+
+
+
+/*!
+ *  @abstract  Initialize a gradient L2-norm pooling filter
+ *  @param      device              The device the filter will run on
+ *  @param      kernelWidth         The width of the kernel.  Can be an odd or even value.
+ *  @param      kernelHeight        The height of the kernel.  Can be an odd or even value.
+ *  @param      strideInPixelsX     The input stride (upsampling factor) in the x dimension.
+ *  @param      strideInPixelsY     The input stride (upsampling factor) in the y dimension.
+ *  @return     A valid MPSCNNPoolingL2NormGradient object or nil, if failure.
+ *
+ */
+-(nonnull instancetype) initWithDevice: (nonnull id <MTLDevice>) device
+                           kernelWidth: (NSUInteger) kernelWidth
+                          kernelHeight: (NSUInteger) kernelHeight
+                       strideInPixelsX: (NSUInteger) strideInPixelsX
+                       strideInPixelsY: (NSUInteger) strideInPixelsY NS_DESIGNATED_INITIALIZER;
+
+/*! @abstract NSSecureCoding compatability
+ *  @discussion See @ref MPSKernel#initWithCoder.
+ *  @param      aDecoder    The NSCoder subclass with your serialized MPSCNNPoolingL2NormGradient
+ *  @param      device      The MTLDevice on which to make the MPSCNNPoolingL2NormGradient
+ *  @return     A new MPSCNNPoolingL2NormGradient object, or nil if failure.
+ */
+-(nullable instancetype) initWithCoder:(NSCoder * __nonnull)aDecoder
+                                device:(nonnull id <MTLDevice>) device NS_DESIGNATED_INITIALIZER;
+
+@end    /* MPSCNNPoolingL2NormGradient */
+
+
+
+/*!
+ *  @class MPSCNNDilatedPoolingMaxGradient
+ *  @dependency This depends on Metal.framework
+ *  @discussion Specifies the filter for computing the gradient of the dilated max pooling filter.
+ *              For details see comments on MPSCNNPoolingMaxGradient.
+ */
+MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), tvos(11.3))
+@interface  MPSCNNDilatedPoolingMaxGradient : MPSCNNPoolingGradient
+
+/*!
+ *  @abstract   Initialize a MPSCNNDilatedPoolingMaxGradient pooling filter
+ *  @param      device              The device the filter will run on
+ *  @param      kernelWidth         The width of the kernel.  Can be an odd or even value.
+ *  @param      kernelHeight        The height of the kernel.  Can be an odd or even value.
+ *  @param      dilationRateX       The dilation rate in the x dimension.
+ *  @param      dilationRateY       The dilation rate in the y dimension.
+ *  @param      strideInPixelsX     The output stride (downsampling factor) in the x dimension.
+ *  @param      strideInPixelsY     The output stride (downsampling factor) in the y dimension.
+ *  @return     A valid MPSCNNDilatedPoolingMax object or nil, if failure.
+ *
+ */
+-(nonnull instancetype) initWithDevice: (nonnull id <MTLDevice>) device
+                           kernelWidth: (NSUInteger) kernelWidth
+                          kernelHeight: (NSUInteger) kernelHeight
+                         dilationRateX: (NSUInteger) dilationRateX
+                         dilationRateY: (NSUInteger) dilationRateY
+                       strideInPixelsX: (NSUInteger) strideInPixelsX
+                       strideInPixelsY: (NSUInteger) strideInPixelsY NS_DESIGNATED_INITIALIZER;
+
+/*
+ * Unavailable.  Use initWithDevice:kernelWidth:kernelHeight:dilationRateX:dilationRateY:strideInPixels:strideInPixelsY
+ */
+-(nonnull instancetype) initWithDevice: (nonnull id <MTLDevice>) device
+                           kernelWidth: (NSUInteger) kernelWidth
+                          kernelHeight: (NSUInteger) kernelHeight
+                       strideInPixelsX: (NSUInteger) strideInPixelsX
+                       strideInPixelsY: (NSUInteger) strideInPixelsY NS_UNAVAILABLE;
+
+
+/*! @abstract NSSecureCoding compatability
+ *  @discussion See @ref MPSKernel#initWithCoder.
+ *  @param      aDecoder    The NSCoder subclass with your serialized MPSCNNPoolingMaxGradient
+ *  @param      device      The MTLDevice on which to make the MPSCNNPoolingMaxGradient
+ *  @return     A new MPSCNNPoolingMaxGradient object, or nil if failure.
+ */
+-(nullable instancetype) initWithCoder:(NSCoder * __nonnull)aDecoder
+                                device:(nonnull id <MTLDevice>) device NS_DESIGNATED_INITIALIZER;
+
+@end    /* MPSCNNDilatedPoolingMaxGradient */
+
+
+
+
+
 #ifdef __cplusplus
 }
 #endif
diff -ruN /Applications/Xcode93-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSCNNSoftMax.h /Applications/Xcode93-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSCNNSoftMax.h
--- /Applications/Xcode93-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSCNNSoftMax.h	2018-01-10 22:28:01.000000000 -0500
+++ /Applications/Xcode93-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSCNNSoftMax.h	2018-01-27 01:57:05.000000000 -0500
@@ -15,15 +15,17 @@
 extern "C" {
 #endif
 
+#pragma mark - MPSCNNSoftMax
+
 
 /*!
  *  @class      MPSCNNSoftMax
  *  @dependency This depends on Metal.framework
- *  @discussion The softmax filter is a neural transfer function and is useful for classification tasks.
- *              The softmax filter is applied across feature channels and in a convolutional manner at all
- *              spatial locations. The softmax filter can be seen as the combination of an
+ *  @discussion The softMax filter is a neural transfer function and is useful for classification tasks.
+ *              The softMax filter is applied across feature channels and in a convolutional manner at all
+ *              spatial locations. The softMax filter can be seen as the combination of an
  *              activation function (exponential) and a normalization operator.
- *              For each feature channel per pixel in an image in a feature map, the softmax filter computes the following:
+ *              For each feature channel per pixel in an image in a feature map, the softMax filter computes the following:
  *                  result channel in pixel = exp(pixel(x,y,k))/sum(exp(pixel(x,y,0)) ... exp(pixel(x,y,N-1))
  *                      where N is the number of feature channels
  *
@@ -34,12 +36,57 @@
 @end    /* MPSCNNSoftMax */
 
 /*!
+ *  @class      MPSCNNSoftMaxGradient
+ *  @dependency This depends on Metal.framework
+ *  @discussion The softMax gradient filter calculates the gradient to be backpropagated.
+ *              The softMax gradient just as the softMax filter, is applied across feature channels and at all spatial locations.
+ *              It computes the gradient for a given output generated by the corresponding softMax (i.e. MPSCNNSoftMax) layer and
+ *              the gradient computed by the previous layer in the back-propagation pass.
+ *              For each feature channel in an image in a feature map, the softMax gradient filter computes the following:
+ *                  result gradient channel in pixel
+ *                      outputGradient(x,y,k) = softMax(x,y,k) * (inputGradient(x,y,k) -
+ *                                               sum(inputGradient(x,y,0) * softMax(x,y,0) ... inputGradient(x,y,N-1) * softMax(x,y,N-1)))
+ *                      where N is the number of feature channels
+ *
+ *              The incoming gradient is the primary source.
+ *              The original output of corresponding softMax is the secondary source.
+ *
+ */
+MPS_CLASS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), tvos(11.3))
+@interface MPSCNNSoftMaxGradient : MPSCNNGradientKernel
+
+/*!
+ *  @abstract   Initializes a MPSCNNSoftMaxGradient function
+ *  @param      device                          The MTLDevice on which this MPSCNNSoftMaxGradient filter will be used
+ *
+ *  @return     A valid MPSCNNSoftMaxGradient object or nil, if failure.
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
+@end    /* MPSCNNSoftMaxGradient */
+
+#pragma mark - MPSCNNLogSoftMax
+
+/*!
  *  @class      MPSCNNLogSoftMax
  *  @dependency This depends on Metal.framework
- *  @discussion The logarithmic softmax filter can be achieved by taking the natural logarithm of the
- *              the result of the softmax filter. The results are often used to construct a loss function to be
+ *  @discussion The logarithmic softMax filter can be achieved by taking the natural logarithm of the
+ *              the result of the softMax filter. The results are often used to construct a loss function to be
  *              minimized when training neural networks.
- *              For each feature channel per pixel in an image in a feature map, the logarithmic softmax filter
+ *              For each feature channel per pixel in an image in a feature map, the logarithmic softMax filter
  *              computes the following:
  *                  result channel in pixel = pixel(x,y,k)) - ln{sum(exp(pixel(x,y,0)) ... exp(pixel(x,y,N-1))}
  *                      where N is the number of feature channels and y = ln{x} satisfies e^y = x.
@@ -50,6 +97,49 @@
 
 @end    /* MPSCNNLogSoftMax */
 
+
+/*!
+ *  @class      MPSCNNLogSoftMaxGradient
+ *  @dependency This depends on Metal.framework
+ *  @discussion The logSoftMax gradient filter calculates the gradient to be backpropagated.
+ *              The logSoftMax gradient just as the log softMax filter, is applied across feature channels and at all spatial locations.
+ *              It computes the gradient for a given output generated by the corresponding logSoftMax (i.e. MPSCNNLogSoftMax) layer and
+ *              the gradient computed by the previous layer in the back-propagation pass.
+ *              For each feature channel per pixel in an image in a feature map, the logSoftMax gradient filter computes the following:
+ *                  result gradient channel in pixel
+ *                      outputGradient(x,y,k) = inputGradient(x,y,k) - exp(logSoftMax(x,y,k)) * sum(inputGradient(x,y,0) ... inputGradient(x,y,N-1))
+ *                      where N is the number of feature channels
+ *
+ *              The incoming gradient is the primary source.
+ *              The original output of corresponding logSoftMax is the secondary source.
+ *
+ */
+MPS_CLASS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), tvos(11.3))
+@interface MPSCNNLogSoftMaxGradient : MPSCNNGradientKernel
+
+/*!
+ *  @abstract   Initializes a MPSCNNLogSoftMaxGradient function
+ *  @param      device                          The MTLDevice on which this MPSCNNLogSoftMaxGradient filter will be used
+ *
+ *  @return     A valid MPSCNNLogSoftMaxGradient object or nil, if failure.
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
+@end    /* MPSCNNLogSoftMaxGradient */
+
 #ifdef __cplusplus
 }
 #endif
diff -ruN /Applications/Xcode93-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSCNNTypes.h /Applications/Xcode93-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSCNNTypes.h
--- /Applications/Xcode93-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSCNNTypes.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode93-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSCNNTypes.h	2018-01-27 01:57:05.000000000 -0500
@@ -0,0 +1,70 @@
+//
+//  MPSCNNTypes.h
+//  MPS
+//
+//  Created by Anna Tikhonova on 10/20/17.
+//  Copyright © 2017 Apple. All rights reserved.
+//
+
+#ifndef MPSCNNTypes_h
+#define MPSCNNTypes_h
+
+#pragma mark -
+#pragma mark MPSCNNLossType
+
+/*!
+ * Supported loss filter types (see MPSCNNLoss.h for more information):
+ */
+#if defined(DOXYGEN) || defined(__METAL_VERSION__)
+#    define MPS_SWIFT_NAME(_a)
+#    define MPS_ENUM_AVAILABLE_STARTING(...)
+typedef enum MPSCNNLossType
+#else
+typedef NS_ENUM(uint32_t, MPSCNNLossType)
+#endif
+{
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
+    
+    // Must be last
+    MPSCNNLossTypeCount // Holds the number of MPSCNNLossTypes
+}
+#if defined(DOXYGEN) || defined(__METAL_VERSION__)
+MPSCNNLossType
+#endif
+;
+
+
+#pragma mark -
+#pragma mark MPSCNNReductionType
+
+#if defined(DOXYGEN) || defined(__METAL_VERSION__)
+#    define MPS_SWIFT_NAME(_a)
+#    define MPS_ENUM_AVAILABLE_STARTING(...)
+typedef enum MPSCNNReductionType
+#else
+typedef NS_ENUM(int32_t, MPSCNNReductionType)
+#endif
+{
+    MPSCNNReductionTypeNone                     MPS_ENUM_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), tvos(11.3)) = 0,  // No reduction
+    MPSCNNReductionTypeSum                      MPS_ENUM_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), tvos(11.3)),      // Sum
+    MPSCNNReductionTypeMean                     MPS_ENUM_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), tvos(11.3)),      // Mean
+    MPSCNNReductionTypeSumByNonZeroWeights      MPS_ENUM_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), tvos(11.3)),      // Sum divided by the number of non-zero weights
+    
+    // Must be last
+    MPSCNNReductionTypeCount // Holds the number of MPSCNNReductionTypes
+}
+#if defined(DOXYGEN) || defined(__METAL_VERSION__)
+MPSCNNReductionType
+#endif
+;
+
+#endif /* MPSCNNTypes_h */
diff -ruN /Applications/Xcode93-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSCNNUpsampling.h /Applications/Xcode93-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSCNNUpsampling.h
--- /Applications/Xcode93-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSCNNUpsampling.h	2018-01-10 22:28:01.000000000 -0500
+++ /Applications/Xcode93-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSCNNUpsampling.h	2018-01-27 02:18:20.000000000 -0500
@@ -15,7 +15,6 @@
 extern "C" {
 #endif
 
-
 #pragma mark -
 #pragma mark MPSCNNUpsampling
 
@@ -58,7 +57,7 @@
 
 #pragma mark -
 #pragma mark MPSCNNUpsamplingNearest
-    
+
 /*!
  *  @class      MPSCNNUpsamplingNearest
  *  @dependency This depends on Metal.framework.
@@ -106,9 +105,125 @@
 @end    /* MPSCNNUpsamplingBilinear */
 
 
+#pragma mark -
+#pragma mark MPSCNNUpsamplingGradient
+    
+/*!
+ *  @class      MPSCNNUpsamplingGradient
+ *  @dependency This depends on Metal.framework
+ *  @discussion The MPSCNNUpsamplingGradient filter is used for training. It is the backward
+ *              filter for the MPSCNNUpsampling filter. It operates on the gradient input,
+ *              specifically, it reduces the size of the gradient input in the x and y dimensions.
+ *
+ *              The number of output feature channels remains the same as the number of input feature
+ *              channels.
+ *
+ *              The scaleFactor must be an integer value >= 1. The default value is 1.
+ *              If scaleFactor == 1, the filter acts as a copy kernel.
+ *
+ *              Nearest and bilinear variants are supported.
+ *
+ *              For example, for the nearest variant with scaleFactorX = scaleFactorY = 2, the
+ *              forward pass produced the following output:
+ *
+ *              Input:	    Output:
+ *                          a a b b
+ *              a b         a a b b
+ *              c d         c c d d
+ *                          c c d d
+ *
+ *              To upsample the image, the input data is replicated.
+ *
+ *              And, the backward pass for the above froward pass is computed in the following
+ *              way:
+ *
+ *              Input:		    Output:
+ *              a1 a2 b1 b2
+ *              a2 a3 b3 b4	    x y
+ *              c1 c2 d1 d2	    z w
+ *              c3 c4 d3 d4
+ *
+ *              where	x = a1 + a2 + a3 + a4
+ *                      y = b1 + b2 + b3 + b4
+ *                      z = c1 + c2 + c3 + c4
+ *                      w = d1 + d2 + d3 + d4
+ *
+ */
+MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), tvos(11.3))
+@interface MPSCNNUpsamplingGradient : MPSCNNGradientKernel
+
+/*! @property   scaleFactorX
+ *  @abstract   The downsampling scale factor for the x dimension. The default value is 1.
+ */
+@property(readonly, nonatomic) double      scaleFactorX;
+
+/*! @property   scaleFactorY
+ *  @abstract   The downsampling scale factor for the y dimension. The default value is 1.
+ */
+@property(readonly, nonatomic) double      scaleFactorY;
+
+/*
+ * You must use initWithDevice:scaleFactorX:scaleFactorY instead.
+ * You must use one of the sub-classes of MPSCNNUpsamplingGradient.
+ */
+-(nonnull instancetype) initWithDevice: (nonnull id <MTLDevice>) device NS_UNAVAILABLE;
+
+
+@end /* MPSCNNUpsamplingGradient */
+    
+    
+#pragma mark -
+#pragma mark MPSCNNUpsamplingNearestGradient
+    
+/*!
+ *  @class      MPSCNNUpsamplingNearestGradient
+ *  @dependency This depends on Metal.framework.
+ *  @discussion Specifies the nearest spatial downsampling filter.
+ */
+MPS_CLASS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), tvos(11.3))
+@interface MPSCNNUpsamplingNearestGradient : MPSCNNUpsamplingGradient
+
+/*!
+ *  @abstract  Initialize the nearest spatial upsampling filter.
+ *  @param     device                   The device the filter will run on.
+ *  @param     integerScaleFactorX      The downsampling factor for the x dimension.
+ *  @param     integerScaleFactorY      The downsampling factor for the y dimension.
+ *  @return    A valid MPSCNNUpsamplingNearestGradient object or nil, if failure.
+ */
+-(nonnull instancetype) initWithDevice: (nonnull id <MTLDevice>) device
+                   integerScaleFactorX: (NSUInteger) integerScaleFactorX
+                   integerScaleFactorY: (NSUInteger) integerScaleFactorY NS_DESIGNATED_INITIALIZER;
+
+@end /* MPSCNNUpsamplingNearestGradient */
+    
+    
+#pragma mark -
+#pragma mark MPSCNNUpsamplingBilinearGradient
+    
+/*!
+ *  @class      MPSCNNUpsamplingBilinearGradient
+ *  @dependency This depends on Metal.framework.
+ *  @discussion Specifies the bilinear spatial downsampling filter.
+ */
+MPS_CLASS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), tvos(11.3))
+@interface MPSCNNUpsamplingBilinearGradient : MPSCNNUpsamplingGradient
+
+/*!
+ *  @abstract  Initialize the bilinear spatial downsampling filter.
+ *  @param     device                   The device the filter will run on.
+ *  @param     integerScaleFactorX      The downsampling factor for the x dimension.
+ *  @param     integerScaleFactorY      The downsampling factor for the y dimension.
+ *  @return    A valid MPSCNNUpsamplingBilinearGradient object or nil, if failure.
+ */
+-(nonnull instancetype) initWithDevice: (nonnull id <MTLDevice>) device
+                   integerScaleFactorX: (NSUInteger) integerScaleFactorX
+                   integerScaleFactorY: (NSUInteger) integerScaleFactorY NS_DESIGNATED_INITIALIZER;
+
+@end    /* MPSCNNUpsamplingBilinearGradient */
+
+
 #ifdef __cplusplus
 }
 #endif
 
 #endif /* MPSCNNUpsampling_h */
-
diff -ruN /Applications/Xcode93-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSMatrixFullyConnected.h /Applications/Xcode93-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSMatrixFullyConnected.h
--- /Applications/Xcode93-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSMatrixFullyConnected.h	2018-01-04 19:55:19.000000000 -0500
+++ /Applications/Xcode93-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSMatrixFullyConnected.h	2018-01-27 02:18:20.000000000 -0500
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
diff -ruN /Applications/Xcode93-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSMatrixSum.h /Applications/Xcode93-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSMatrixSum.h
--- /Applications/Xcode93-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSMatrixSum.h	2018-01-04 19:55:19.000000000 -0500
+++ /Applications/Xcode93-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSMatrixSum.h	2018-01-27 02:21:17.000000000 -0500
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
diff -ruN /Applications/Xcode93-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSNNGradientState.h /Applications/Xcode93-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSNNGradientState.h
--- /Applications/Xcode93-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSNNGradientState.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode93-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSNNGradientState.h	2018-01-27 01:57:05.000000000 -0500
@@ -0,0 +1,30 @@
+//
+//  MPSNNGradientState.h
+//  MPSNeuralNetwork
+//
+//  Created by Ian Ollmann on 11/9/17.
+//  Copyright © 2017 Apple. All rights reserved.
+//
+
+#ifndef MPSNNGradientState_h
+#define MPSNNGradientState_h
+
+#include <MPSCore/MPSState.h>
+
+@class MPSCNNKernel;
+
+/*! @class  A state created to record a MPSCNNKernel or MPSCNNBinaryKernel properties
+ *          at the time an -encode call was made. The contents are opaque.
+ *
+ *          Gradient states must be created with [MPSCNNKernel resultStateForSourceImage:sourceStates:destinationImage:]
+ *          or analogous interfaces for binary and other kernel types. 
+ */
+MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), tvos(11.3))
+@interface MPSNNGradientState : MPSState
+
+@end
+
+typedef NSArray<MPSNNGradientState *>  MPSNNGradientStateBatch
+    MPS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), tvos(11.3));
+
+#endif /* MPSNNGradientState_h */
diff -ruN /Applications/Xcode93-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSNNGraph.h /Applications/Xcode93-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSNNGraph.h
--- /Applications/Xcode93-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSNNGraph.h	2018-01-10 23:23:45.000000000 -0500
+++ /Applications/Xcode93-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSNNGraph.h	2018-01-27 01:57:05.000000000 -0500
@@ -132,9 +132,16 @@
 -(MPSImage * __nonnull)  encodeToCommandBuffer: (nonnull id <MTLCommandBuffer>) commandBuffer
                                   sourceImages: (NSArray<MPSImage*> * __nonnull) sourceImages
                                   sourceStates: (NSArray<MPSState*> * __nullable) sourceStates
-                            intermediateImages: (NSMutableArray <MPSImage*> * __nullable) intermediateImages
+                            intermediateImages: (NSMutableArray<MPSImage*> * __nullable) intermediateImages
                              destinationStates: (NSMutableArray<MPSState*> * __nullable) destinationStates;
 
+-(MPSImageBatch * __nonnull) encodeBatchToCommandBuffer: (__nonnull id <MTLCommandBuffer>) commandBuffer
+                                           sourceImages: (NSArray<MPSImageBatch*> * __nonnull) sourceImages
+                                           sourceStates: (NSArray<MPSStateBatch*> * __nullable) sourceStates
+                                     intermediateImages: (NSMutableArray <MPSImageBatch*> * __nullable) intermediateImages
+                                      destinationStates: (NSMutableArray <MPSStateBatch *> * __nullable) destinationStates
+                                MPS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), tvos(11.3));
+
 /*! @abstract       Encode the graph to a MTLCommandBuffer
  *
  *  @discussion     IMPORTANT:  Please use [MTLCommandBuffer addCompletedHandler:] to determine when this work is
diff -ruN /Applications/Xcode93-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSNNGraphNodes.h /Applications/Xcode93-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSNNGraphNodes.h
--- /Applications/Xcode93-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSNNGraphNodes.h	2018-01-10 22:28:01.000000000 -0500
+++ /Applications/Xcode93-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSNNGraphNodes.h	2018-01-27 02:18:20.000000000 -0500
@@ -151,7 +151,7 @@
 
 /*! @abstract   Tag a image node for view later
  *  @discussion Most image nodes are private to the graph. These alias memory heavily and
- *              consequently generally have invalid state when the graph exists.  When 
+ *              consequently generally have invalid state when the graph exits.  When
  *              exportFromGraph = YES, the image is preserved and made available through
  *              the [MPSNNGraph encode... intermediateImages:... list. 
  *
@@ -167,13 +167,18 @@
  */
 @property (nonatomic, readwrite) BOOL       exportFromGraph;
 
+
+/*! @abstract   Set to true to cause the resource to be synchronized with the CPU
+ *  @discussion Ignored on non-MacOS.   */
+@property (nonatomic, readwrite) BOOL       synchronizeResource MPS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), tvos(11.3));
+
 @end
 
 /*! @class      MPSNNStateNode
  *  @abstract   A placeholder node denoting the position in the graph of a MPSState object
  *  @discussion Some filters need additional information about an image in order to function. For example
- *              an unpooling max filter needs to know which position the max result came from in the
- *              original pooling filter in order to select the right data for unpooling.  In other cases,
+ *              a max-pooling gradient filter needs to know which position the max result came from in the
+ *              original pooling filter in order to select the right data for gradient computation.  In other cases,
  *              state may be moved into a MPSState object in order to keep the filter itself immutable.
  *              The MPSState object typically encapsulates one or more MTLResource objects.
  */
@@ -185,12 +190,53 @@
  *  @discussion See MPSHandle protocol reference.  Default: nil
  */
 @property (nullable, retain, nonatomic) id <MPSHandle> handle;
+
+/*! @abstract   Tag a state node for view later
+ *  @discussion Most state nodes are private to the graph. These alias memory heavily and
+ *              consequently generally have invalid state when the graph exits.  When
+ *              exportFromGraph = YES, the image is preserved and made available through
+ *              the [MPSNNGraph encode... resultStates:... list.
+ *
+ *              CAUTION: exporting an state from a graph prevents MPS from
+ *                       recycling memory. It will nearly always cause the
+ *                       amount of memory used by the graph to increase by the size
+ *                       of the state. There will probably be a performance
+ *                       regression accordingly.  This feature should generally
+ *                       be used only when the node is needed as an input for
+ *                       further work and recomputing it is prohibitively costly.
+ *
+ *              Default: NO
+ */
+@property (nonatomic, readwrite) BOOL       exportFromGraph;
+
+/*! @abstract   Set to true to cause the resource to be synchronized with the CPU
+ *  @discussion Ignored on non-MacOS.   */
+@property (nonatomic, readwrite) BOOL       synchronizeResource MPS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), tvos(11.3));
+
 @end
 
-MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(11.0), tvos(11.0))
-@interface MPSCNNConvolutionStateNode : MPSNNStateNode
+/*! @class MPSNNGradientStateNode
+ *  @discussion During training, each MPSNNFilterNode has a corresponding
+ *              MPSNNGradientFilterNode for the gradient computation for
+ *              trainable parameter update. The two communicate through a
+ *              MPSNNGradientStateNode or subclass which carries information
+ *              about the inference pass settings to the gradient pass.
+ *              You can avoid managing these -- there will be many! -- by
+ *              using -[MPSNNFilterNode gradientFilterWithSources:] to make
+ *              the MPSNNGradientFilterNodes. That method will append
+ *              the necessary extra information like MPSNNGradientState
+ *              nodes and inference filter source image nodes to the object as
+ *              needed.*/
+MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), tvos(11.3))
+@interface MPSNNGradientStateNode : MPSNNStateNode
 @end
 
+MPS_CLASS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), tvos(11.3))
+@interface MPSCNNConvolutionGradientStateNode : MPSNNGradientStateNode
+@end
+
+@class MPSNNGradientFilterNode;
+
 /*! @class      MPSNNFilterNode
  *  @abstract   A placeholder node denoting a neural network filter stage
  *  @discussion There are as many MPSNNFilterNode subclasses as there are
@@ -230,8 +276,46 @@
  */
 @property (nullable, copy, atomic) NSString *label;
 
+/*! @abstract Return the gradient (backwards) version of this filter.
+ *  @discussion The backwards training version of the filter will be returned.
+ *              The non-gradient image and state arguments for the filter are automatically
+ *              obtained from the target.
+ *  @param  gradientImages The gradient images corresponding with the resultImage
+ *                        of the target */
+-(MPSNNGradientFilterNode*__nonnull) gradientFilterWithSources: (NSArray<MPSNNImageNode*> * __nonnull) gradientImages;
+
+/*! @abstract Return multiple gradient versions of the filter
+ *  @discussion     MPSNNFilters that consume multiple inputs generally result in
+ *                  multiple conjugate filters for the gradient computation at
+ *                  the end of training. For example, a single concatenation operation
+ *                  that concatenates multple images will result in an array of slice
+ *                  operators that carve out subsections of the input gradient image. */
+-(NSArray <MPSNNGradientFilterNode*> * __nonnull) gradientFiltersWithSources: (NSArray<MPSNNImageNode*> * __nonnull) gradientImages;
+
 @end
 
+/*! @class MPSNNGradientFilterNode
+ *  @discussion For each MPSNNFilterNode, there is a corresponding MPSNNGradientFilterNode
+ *              used for training that back propagates image gradients to refine the
+ *              various parameters in each node. Generally, it takes as input a gradient
+ *              corresponding to the result image from the MPSNNFilterNode and returns
+ *              a gradient image corresponding to the source image of the MPSNNFilterNode.
+ *              In addition, there is generally a MPSNNState produced by the MPSNNFilterNode
+ *              that is consumed by the MPSNNGradientNode and the MPSNNGradientNode generally
+ *              needs to look at the MPSNNFilterNode source image.
+ *
+ *              If you have a simple method to traverse your inference graph backwards, then
+ *              -[MPSNNFilterNode gradientFilterWithSource:] is a simple way to construct
+ *              these.
+ */
+MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), tvos(11.3))
+@interface MPSNNGradientFilterNode : MPSNNFilterNode
+
+-(MPSNNGradientFilterNode*__nonnull) gradientFilterWithSources: (MPSNNImageNode*__nonnull) sourceGradient NS_UNAVAILABLE;
+
+@end
+
+
 #pragma mark -
 #pragma mark Convolution Nodes
 
@@ -245,7 +329,8 @@
  *  @param      sourceNode              The MPSNNImageNode representing the source MPSImage for the filter
  *  @param      weights                 A pointer to a valid object conforming to the MPSCNNConvolutionDataSource
  *                                      protocol. This object is provided by you to encapsulate storage for
- *                                      convolution weights and biases.
+ *                                      convolution weights and biases. If it is used for training, it may not
+ *                                      have a neuron embedded in the convolution descriptor.
  *  @return     A new MPSNNFilter node for a MPSCNNConvolution kernel.  */
 +(nonnull instancetype) nodeWithSource: (MPSNNImageNode * __nonnull) sourceNode
                                weights: (nonnull id <MPSCNNConvolutionDataSource>) weights;
@@ -254,18 +339,20 @@
  *  @param      sourceNode              The MPSNNImageNode representing the source MPSImage for the filter
  *  @param      weights                 A pointer to a valid object conforming to the MPSCNNConvolutionDataSource
  *                                      protocol. This object is provided by you to encapsulate storage for
- *                                      convolution weights and biases.
+ *                                      convolution weights and biases. If it is used for training, it may not
+ *                                      have a neuron embedded in the convolution descriptor.
  *  @return     A new MPSNNFilter node for a MPSCNNConvolution kernel.
  */
 -(nonnull instancetype) initWithSource: (MPSNNImageNode * __nonnull) sourceNode
                                weights: (nonnull id <MPSCNNConvolutionDataSource>) weights;
 
-/*! @abstract   A node to represent a MPSCNNConvolutionState object
+/*! @abstract   A node to represent a MPSCNNConvolutionGradientState object
  *  @discussion  Use this if the convolution is mirrored by a convolution transpose node
  *               later on in the graph to make sure that the size of the image returned
  *               from the convolution transpose matches the size of the image passed in
  *               to this node. */
-@property (nonatomic, readonly, nullable) MPSCNNConvolutionStateNode * convolutionState;
+@property (nonatomic, readonly, nullable) MPSCNNConvolutionGradientStateNode * convolutionGradientState
+    MPS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), tvos(11.3));
 
 @end
 
@@ -296,7 +383,7 @@
 MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(11.0), tvos(11.0))
 /*! @abstract   A MPSNNFilterNode representing a MPSCNNBinaryConvolution kernel   */
 @interface MPSCNNBinaryConvolutionNode : MPSCNNConvolutionNode
-/*! @abstract   Init an autoreleased not representing a MPSCNNBinaryConvolution kernel
+/*! @abstract   Init an autoreleased node representing a MPSCNNBinaryConvolution kernel
  *  @param      sourceNode              The MPSNNImageNode representing the source MPSImage for the filter
  *  @param      weights                 A pointer to a valid object conforming to the MPSCNNConvolutionDataSource
  *                                      protocol. This object is provided by you to encapsulate storage for
@@ -327,15 +414,70 @@
                                   type: (MPSCNNBinaryConvolutionType) type
                                  flags: (MPSCNNBinaryConvolutionFlags) flags;
 
+
+/*! @abstract   Init an autoreleased node representing a MPSCNNBinaryConvolution kernel
+ *  @param      sourceNode              The MPSNNImageNode representing the source MPSImage for the filter
+ *  @param      weights                 A pointer to a valid object conforming to the MPSCNNConvolutionDataSource
+ *                                      protocol. This object is provided by you to encapsulate storage for
+ *                                      convolution weights and biases.
+ *  @param      outputBiasTerms         A pointer to bias terms to be applied to the convolution output.
+ *                                      See MPSCNNBinaryConvolution for more details.
+ *  @param      outputScaleTerms        A pointer to scale terms to be applied to binary convolution
+ *                                      results per output feature channel. See MPSCNNBinaryConvolution for more details.
+ *  @param      inputBiasTerms          A pointer to offset terms to be applied to the input before convolution and
+ *                                      before input scaling. See MPSCNNBinaryConvolution for more details.
+ *  @param      inputScaleTerms         A pointer to scale terms to be applied to the input before convolution,
+ *                                      but after input biasing. See MPSCNNBinaryConvolution for more details.
+ *  @param      type                    What kind of binarization strategy is to be used.
+ *  @param      flags                   See documentation of MPSCNNBinaryConvolutionFlags.
+ *  @return     A new MPSNNFilter node for a MPSCNNBinaryConvolution kernel.  */
++(nonnull instancetype) nodeWithSource: (MPSNNImageNode * __nonnull) sourceNode
+                               weights: (nonnull id <MPSCNNConvolutionDataSource>) weights
+                       outputBiasTerms: (const float * __nullable) outputBiasTerms
+                      outputScaleTerms: (const float * __nullable) outputScaleTerms
+                        inputBiasTerms: (const float * __nullable) inputBiasTerms
+                       inputScaleTerms: (const float * __nullable) inputScaleTerms
+                                  type: (MPSCNNBinaryConvolutionType) type
+                                 flags: (MPSCNNBinaryConvolutionFlags) flags
+                MPS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), tvos(11.3));
+
+/*! @abstract   Init a node representing a MPSCNNBinaryConvolution kernel
+ *  @param      sourceNode              The MPSNNImageNode representing the source MPSImage for the filter
+ *  @param      weights                 A pointer to a valid object conforming to the MPSCNNConvolutionDataSource
+ *                                      protocol. This object is provided by you to encapsulate storage for
+ *                                      convolution weights and biases.
+ *  @param      outputBiasTerms         A pointer to bias terms to be applied to the convolution output.
+ *                                      See MPSCNNBinaryConvolution for more details.
+ *  @param      outputScaleTerms        A pointer to scale terms to be applied to binary convolution
+ *                                      results per output feature channel. See MPSCNNBinaryConvolution for more details.
+ *  @param      inputBiasTerms          A pointer to offset terms to be applied to the input before convolution and
+ *                                      before input scaling. See MPSCNNBinaryConvolution for more details.
+ *  @param      inputScaleTerms         A pointer to scale terms to be applied to the input before convolution,
+ *                                      but after input biasing. See MPSCNNBinaryConvolution for more details.
+ *  @param      type                    What kind of binarization strategy is to be used.
+ *  @param      flags                   See documentation of MPSCNNBinaryConvolutionFlags.
+ *  @return     A new MPSNNFilter node for a MPSCNNBinaryConvolution kernel.
+ */
+-(nonnull instancetype) initWithSource: (MPSNNImageNode * __nonnull) sourceNode
+                               weights: (nonnull id <MPSCNNConvolutionDataSource>) weights
+                       outputBiasTerms: (const float * __nullable) outputBiasTerms
+                      outputScaleTerms: (const float * __nullable) outputScaleTerms
+                        inputBiasTerms: (const float * __nullable) inputBiasTerms
+                       inputScaleTerms: (const float * __nullable) inputScaleTerms
+                                  type: (MPSCNNBinaryConvolutionType) type
+                                 flags: (MPSCNNBinaryConvolutionFlags) flags
+            MPS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), tvos(11.3));
+
+
 /*! @abstract unavailable */
-@property (nonatomic, readonly, nullable) MPSCNNConvolutionStateNode * convolutionState NS_UNAVAILABLE;
+@property (nonatomic, readonly, nullable) MPSCNNConvolutionGradientStateNode * convolutionGradientState NS_UNAVAILABLE;
 
 @end
 
 MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(11.0), tvos(11.0))
 /*! @abstract   A MPSNNFilterNode representing a MPSCNNBinaryFullyConnected kernel   */
 @interface MPSCNNBinaryFullyConnectedNode : MPSCNNBinaryConvolutionNode
-/*! @abstract   Init an autoreleased not representing a MPSCNNBinaryFullyConnected kernel
+/*! @abstract   Init an autoreleased node representing a MPSCNNBinaryFullyConnected kernel
  *  @param      sourceNode              The MPSNNImageNode representing the source MPSImage for the filter
  *  @param      weights                 A pointer to a valid object conforming to the MPSCNNConvolutionDataSource
  *                                      protocol. This object is provided by you to encapsulate storage for
@@ -366,6 +508,61 @@
                                   type: (MPSCNNBinaryConvolutionType) type
                                  flags: (MPSCNNBinaryConvolutionFlags) flags;
 
+/*! @abstract   Init an autoreleased node representing a MPSCNNBinaryFullyConnected kernel
+ *  @param      sourceNode              The MPSNNImageNode representing the source MPSImage for the filter
+ *  @param      weights                 A pointer to a valid object conforming to the MPSCNNConvolutionDataSource
+ *                                      protocol. This object is provided by you to encapsulate storage for
+ *                                      convolution weights and biases.
+ *  @param      outputBiasTerms         A pointer to bias terms to be applied to the convolution output.
+ *                                      See MPSCNNBinaryConvolution for more details.
+ *  @param      outputScaleTerms        A pointer to scale terms to be applied to binary convolution
+ *                                      results per output feature channel. See MPSCNNBinaryConvolution for more details.
+ *  @param      inputBiasTerms          A pointer to offset terms to be applied to the input before convolution and
+ *                                      before input scaling. See MPSCNNBinaryConvolution for more details.
+ *  @param      inputScaleTerms         A pointer to scale terms to be applied to the input before convolution,
+ *                                      but after input biasing. See MPSCNNBinaryConvolution for more details.
+ *  @param      type                    What kind of binarization strategy is to be used.
+ *  @param      flags                   See documentation of MPSCNNBinaryConvolutionFlags.
+ *  @return     A new MPSNNFilter node for a MPSCNNBinaryFullyConnected kernel.  */
++(nonnull instancetype) nodeWithSource: (MPSNNImageNode * __nonnull) sourceNode
+                               weights: (nonnull id <MPSCNNConvolutionDataSource>) weights
+                       outputBiasTerms: (const float * __nullable) outputBiasTerms
+                      outputScaleTerms: (const float * __nullable) outputScaleTerms
+                        inputBiasTerms: (const float * __nullable) inputBiasTerms
+                       inputScaleTerms: (const float * __nullable) inputScaleTerms
+                                  type: (MPSCNNBinaryConvolutionType) type
+                                 flags: (MPSCNNBinaryConvolutionFlags) flags
+            MPS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), tvos(11.3));
+
+/*! @abstract   Init a node representing a MPSCNNBinaryFullyConnected kernel
+ *  @param      sourceNode              The MPSNNImageNode representing the source MPSImage for the filter
+ *  @param      weights                 A pointer to a valid object conforming to the MPSCNNConvolutionDataSource
+ *                                      protocol. This object is provided by you to encapsulate storage for
+ *                                      convolution weights and biases.
+ *  @param      outputBiasTerms         A pointer to bias terms to be applied to the convolution output.
+ *                                      See MPSCNNBinaryConvolution for more details.
+ *  @param      outputScaleTerms        A pointer to scale terms to be applied to binary convolution
+ *                                      results per output feature channel. See MPSCNNBinaryConvolution for more details.
+ *  @param      inputBiasTerms          A pointer to offset terms to be applied to the input before convolution and
+ *                                      before input scaling. See MPSCNNBinaryConvolution for more details.
+ *  @param      inputScaleTerms         A pointer to scale terms to be applied to the input before convolution,
+ *                                      but after input biasing. See MPSCNNBinaryConvolution for more details.
+ *  @param      type                    What kind of binarization strategy is to be used.
+ *  @param      flags                   See documentation of MPSCNNBinaryConvolutionFlags.
+ *  @return     A new MPSNNFilter node for a MPSCNNBinaryFullyConnected kernel.
+ */
+-(nonnull instancetype) initWithSource: (MPSNNImageNode * __nonnull) sourceNode
+                               weights: (nonnull id <MPSCNNConvolutionDataSource>) weights
+                       outputBiasTerms: (const float * __nullable) outputBiasTerms
+                      outputScaleTerms: (const float * __nullable) outputScaleTerms
+                        inputBiasTerms: (const float * __nullable) inputBiasTerms
+                       inputScaleTerms: (const float * __nullable) inputScaleTerms
+                                  type: (MPSCNNBinaryConvolutionType) type
+                                 flags: (MPSCNNBinaryConvolutionFlags) flags
+            MPS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), tvos(11.3));
+
+
+
 @end
 
 MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(11.0), tvos(11.0))
@@ -373,25 +570,26 @@
 @interface MPSCNNConvolutionTransposeNode : MPSCNNConvolutionNode
 /*! @abstract   Init an autoreleased not representing a MPSCNNConvolutionTransposeNode kernel
  *  @param      sourceNode              The MPSNNImageNode representing the source MPSImage for the filter
- *  @param      convolutionState        When the convolution transpose is used to 'undo' an earlier convolution
+ *  @param      convolutionGradientState        When the convolution transpose is used to 'undo' an earlier convolution
  *                                      in the graph, it is generally desired that the output image be the same
  *                                      size as the input image to the earlier convolution. You may optionally 
- *                                      specify this size identity by passing in the MPSNNConvolutionStateNode
+ *                                      specify this size identity by passing in the MPSNNConvolutionGradientStateNode
  *                                      created by the convolution node here.
  *  @param      weights                 A pointer to a valid object conforming to the MPSCNNConvolutionDataSource
  *                                      protocol. This object is provided by you to encapsulate storage for
  *                                      convolution weights and biases.
  *  @return     A new MPSNNFilter node for a MPSCNNConvolutionTransposeNode kernel.  */
 +(nonnull instancetype) nodeWithSource: (MPSNNImageNode * __nonnull) sourceNode
-                      convolutionState: (MPSCNNConvolutionStateNode * __nullable) convolutionState
-                               weights: (nonnull id <MPSCNNConvolutionDataSource>) weights;
+              convolutionGradientState: (MPSCNNConvolutionGradientStateNode * __nullable) convolutionGradientState
+                               weights: (nonnull id <MPSCNNConvolutionDataSource>) weights
+        MPS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), tvos(11.3));
 
 /*! @abstract   Init a node representing a MPSCNNConvolutionTransposeNode kernel
  *  @param      sourceNode              The MPSNNImageNode representing the source MPSImage for the filter
- *  @param      convolutionState        When the convolution transpose is used to 'undo' an earlier convolution
+ *  @param      convolutionGradientState        When the convolution transpose is used to 'undo' an earlier convolution
  *                                      in the graph, it is generally desired that the output image be the same
  *                                      size as the input image to the earlier convolution. You may optionally
- *                                      specify this size identity by passing in the MPSCNNConvolutionState node
+ *                                      specify this size identity by passing in the MPSCNNConvolutionGradientState node
  *                                      here.
  *  @param      weights                 A pointer to a valid object conforming to the MPSCNNConvolutionDataSource
  *                                      protocol. This object is provided by you to encapsulate storage for
@@ -399,17 +597,49 @@
  *  @return     A new MPSNNFilter node for a MPSCNNConvolutionTransposeNode kernel.
  */
 -(nonnull instancetype) initWithSource: (MPSNNImageNode * __nonnull) sourceNode
-                      convolutionState: (MPSCNNConvolutionStateNode * __nullable) convolutionState
-                               weights: (nonnull id <MPSCNNConvolutionDataSource>) weights;
+              convolutionGradientState: (MPSCNNConvolutionGradientStateNode * __nullable) convolutionGradientState
+                               weights: (nonnull id <MPSCNNConvolutionDataSource>) weights
+        MPS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), tvos(11.3));
 
 /*! @abstract unavailable */
-@property (nonatomic, readonly, nullable) MPSCNNConvolutionStateNode * convolutionState NS_UNAVAILABLE;
+@property (nonatomic, readonly, nullable) MPSCNNConvolutionGradientStateNode * convolutionGradientState NS_UNAVAILABLE;
+@end
+
+MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), tvos(11.3))
+@interface MPSCNNConvolutionGradientNode : MPSNNGradientFilterNode
+/*! @abstract   A node to represent the gradient calculation for convolution training.
+ *  @param sourceGradient   The input gradient from the 'downstream' gradient filter. Often
+ *                          that is a neuron gradient filter node.
+ *  @param sourceImage      The input image from the forward convolution node
+ *  @param gradientState    The gradient state from the forward convolution
+ *  @param weights          The data source from the forward convolution. It may not contain
+ *                          an integrated neuron. Similary, any normalization should be
+ *                          broken out into a separate node.
+ *  @return  A MPSCNNConvolutionGradientNode    */
++(nonnull instancetype) nodeWithSourceGradient: (MPSNNImageNode*__nonnull) sourceGradient
+                                   sourceImage: (MPSNNImageNode*__nonnull) sourceImage
+                      convolutionGradientState: (MPSCNNConvolutionGradientStateNode*__nonnull) gradientState
+                                       weights: (nonnull id <MPSCNNConvolutionDataSource>) weights;
+
+/*! @abstract   A node to represent the gradient calculation for convolution training.
+ *  @param sourceGradient   The input gradient from the 'downstream' gradient filter. Often
+ *                          that is a neuron gradient filter node.
+ *  @param sourceImage      The input image from the forward convolution node
+ *  @param gradientState    The gradient state from the forward convolution
+ *  @param weights          The data source from the forward convolution. It may not contain
+ *                          an integrated neuron. Similary, any normalization should be
+ *                          broken out into a separate node.
+ *  @return  A MPSCNNConvolutionGradientNode    */
+-(nonnull instancetype) initWithSourceGradient: (MPSNNImageNode*__nonnull) sourceGradient
+                                   sourceImage: (MPSNNImageNode*__nonnull) sourceImage
+                      convolutionGradientState: (MPSCNNConvolutionGradientStateNode*__nonnull) gradientState
+                                       weights: (nonnull id <MPSCNNConvolutionDataSource>) weights;
 @end
 
 #pragma mark -
 #pragma mark Neuron Nodes
 
-@class MPSCNNNeuronDescriptor;
+@class MPSNNNeuronDescriptor;
 
 /*! @abstract virtual base class for MPSCNNNeuron nodes 
  *  @discussion This is a virtual base class only. Please create a
@@ -715,6 +945,150 @@
 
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
+#pragma mark -
+#pragma mark Neuron Gradient Nodes
+
+/*! @abstract A node representing a MPSCNNNeuronGradient
+ *  @discussion We use one generic neuron gradient node
+ *              instead of having dozens of subclasses. */
+MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), tvos(11.3))
+@interface MPSCNNNeuronGradientNode : MPSNNGradientFilterNode
+
+/*! @abstract create a new neuron gradient node
+ *  @discussion See also -[MPSCNNNeuronNode gradientFilterNodeWithSources:]
+ *              for an easier way to do this */
++(nonnull instancetype) nodeWithSourceGradient: (MPSNNImageNode*__nonnull) sourceGradient
+                                   sourceImage: (MPSNNImageNode*__nonnull) sourceImage
+                                 gradientState: (MPSNNGradientStateNode*__nonnull) gradientState
+                                    descriptor: (MPSNNNeuronDescriptor*__nonnull) descriptor;
+
+/*! @abstract create a new neuron gradient node
+ *  @discussion See also -[MPSCNNNeuronNode gradientFilterNodeWithSources:]
+ *              for an easier way to do this */
+-(nonnull instancetype) initWithSourceGradient: (MPSNNImageNode*__nonnull) sourceGradient
+                                   sourceImage: (MPSNNImageNode*__nonnull) sourceImage
+                                 gradientState: (MPSNNGradientStateNode*__nonnull) gradientState
+                                    descriptor: (MPSNNNeuronDescriptor*__nonnull) descriptor;
+
+/*! @abstract The neuron descriptor */
+@property (nonatomic, readonly)  MPSNNNeuronDescriptor * __nonnull descriptor;
+
+-(nonnull instancetype) init NS_UNAVAILABLE;
+
+@end
+
+
 #pragma mark -
 #pragma mark Pooling Nodes
 
@@ -806,7 +1180,7 @@
 
 /*! @abstract Convenience initializer for MPSCNNDilatedPooling nodes with square non-overlapping kernels
  *  @param      sourceNode      The MPSNNImageNode representing the source MPSImage for the filter
- *  @param      size            kernelWidth = kernelHeight = strideInPixelsX = strideInPixelsY = dilationFactorX = dilationFactorY = size
+ *  @param      size            kernelWidth = kernelHeight = strideInPixelsX = strideInPixelsY = dilationRateX = dilationRateY = size
  *  @return     A new MPSNNFilter node for a MPSCNNDilatedPooling kernel.
  */
 +(nonnull instancetype) nodeWithSource: (MPSNNImageNode * __nonnull) sourceNode
@@ -864,6 +1238,112 @@
 
 @end
 
+MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), tvos(11.3))
+@interface MPSCNNPoolingGradientNode : MPSNNGradientFilterNode
+/*! @abstract make a pooling gradient node
+ *  @discussion  It would be much easier to use [inferencePoolingNode gradientNodeForSourceGradient:] instead.
+ *  @param      sourceGradient  The gradient from the downstream gradient filter.
+ *  @param      sourceImage     The input image to the inference pooling filter
+ *  @param      gradientState   The gradient state produced by the inference poolin filter
+ *  @param      kernelWidth     The kernel width of the inference filter
+ *  @param      kernelHeight    The kernel height of the inference filter
+ *  @param      strideInPixelsX The X stride from the inference filter
+ *  @param      strideInPixelsY The Y stride from the inference filter
+ */
++(nonnull instancetype) nodeWithSourceGradient: (MPSNNImageNode*__nonnull) sourceGradient
+                                   sourceImage: (MPSNNImageNode*__nonnull) sourceImage
+                                 gradientState: (MPSNNGradientStateNode*__nonnull) gradientState
+                                   kernelWidth: (NSUInteger) kernelWidth
+                                  kernelHeight: (NSUInteger) kernelHeight
+                               strideInPixelsX: (NSUInteger) strideInPixelsX
+                               strideInPixelsY: (NSUInteger) strideInPixelsY
+                                 paddingPolicy: (nullable id <MPSNNPadding>) paddingPolicy;
+
+/*! @abstract make a pooling gradient node
+ *  @discussion  It would be much easier to use [inferencePoolingNode gradientNodeForSourceGradient:] instead.
+ *  @param      sourceGradient  The gradient from the downstream gradient filter.
+ *  @param      sourceImage     The input image to the inference pooling filter
+ *  @param      gradientState   The gradient state produced by the inference poolin filter
+ *  @param      kernelWidth     The kernel width of the inference filter
+ *  @param      kernelHeight    The kernel height of the inference filter
+ *  @param      strideInPixelsX The X stride from the inference filter
+ *  @param      strideInPixelsY The Y stride from the inference filter
+ */
+-(nonnull instancetype) initWithSourceGradient: (MPSNNImageNode*__nonnull) sourceGradient
+                                   sourceImage: (MPSNNImageNode*__nonnull) sourceImage
+                                 gradientState: (MPSNNGradientStateNode*__nonnull) gradientState
+                                   kernelWidth: (NSUInteger) kernelWidth
+                                  kernelHeight: (NSUInteger) kernelHeight
+                               strideInPixelsX: (NSUInteger) strideInPixelsX
+                               strideInPixelsY: (NSUInteger) strideInPixelsY
+                                 paddingPolicy: (nullable id <MPSNNPadding>) paddingPolicy;
+
+@property (readonly, nonatomic) NSUInteger  kernelWidth;
+@property (readonly, nonatomic) NSUInteger  kernelHeight;
+@property (readonly, nonatomic) NSUInteger  strideInPixelsX;
+@property (readonly, nonatomic) NSUInteger  strideInPixelsY;
+
+@end
+
+MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), tvos(11.3))
+@interface MPSCNNPoolingMaxGradientNode : MPSCNNPoolingGradientNode
+@end
+
+MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), tvos(11.3))
+@interface MPSCNNPoolingAverageGradientNode : MPSCNNPoolingGradientNode
+@end
+
+MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), tvos(11.3))
+@interface MPSCNNPoolingL2NormGradientNode : MPSCNNPoolingGradientNode
+@end
+
+MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), tvos(11.3))
+@interface MPSCNNDilatedPoolingMaxGradientNode : MPSCNNPoolingGradientNode
+/*! @abstract make a pooling gradient node
+ *  @discussion  It would be much easier to use [inferencePoolingNode gradientNodeForSourceGradient:] instead.
+ *  @param      sourceGradient  The gradient from the downstream gradient filter.
+ *  @param      sourceImage     The input image to the inference pooling filter
+ *  @param      gradientState   The gradient state produced by the inference poolin filter
+ *  @param      kernelWidth     The kernel width of the inference filter
+ *  @param      kernelHeight    The kernel height of the inference filter
+ *  @param      strideInPixelsX The X stride from the inference filter
+ *  @param      strideInPixelsY The Y stride from the inference filter
+ */
++(nonnull instancetype) nodeWithSourceGradient: (MPSNNImageNode*__nonnull) sourceGradient
+                                   sourceImage: (MPSNNImageNode*__nonnull) sourceImage
+                                 gradientState: (MPSNNGradientStateNode*__nonnull) gradientState
+                                   kernelWidth: (NSUInteger) kernelWidth
+                                  kernelHeight: (NSUInteger) kernelHeight
+                               strideInPixelsX: (NSUInteger) strideInPixelsX
+                               strideInPixelsY: (NSUInteger) strideInPixelsY
+                                 dilationRateX: (NSUInteger) dilationRateX
+                                 dilationRateY: (NSUInteger) dilationRateY;
+
+/*! @abstract make a pooling gradient node
+ *  @discussion  It would be much easier to use [inferencePoolingNode gradientNodeForSourceGradient:] instead.
+ *  @param      sourceGradient  The gradient from the downstream gradient filter.
+ *  @param      sourceImage     The input image to the inference pooling filter
+ *  @param      gradientState   The gradient state produced by the inference poolin filter
+ *  @param      kernelWidth     The kernel width of the inference filter
+ *  @param      kernelHeight    The kernel height of the inference filter
+ *  @param      strideInPixelsX The X stride from the inference filter
+ *  @param      strideInPixelsY The Y stride from the inference filter
+ */
+-(nonnull instancetype) initWithSourceGradient: (MPSNNImageNode*__nonnull) sourceGradient
+                                   sourceImage: (MPSNNImageNode*__nonnull) sourceImage
+                                 gradientState: (MPSNNGradientStateNode*__nonnull) gradientState
+                                   kernelWidth: (NSUInteger) kernelWidth
+                                  kernelHeight: (NSUInteger) kernelHeight
+                               strideInPixelsX: (NSUInteger) strideInPixelsX
+                               strideInPixelsY: (NSUInteger) strideInPixelsY
+                                 dilationRateX: (NSUInteger) dilationRateX
+                                 dilationRateY: (NSUInteger) dilationRateY;
+
+@property (readonly, nonatomic) NSUInteger  dilationRateX;
+@property (readonly, nonatomic) NSUInteger  dilationRateY;
+
+@end
+
 #pragma mark - 
 #pragma mark Normalization Nodes
 
@@ -871,9 +1351,20 @@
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
@@ -909,6 +1400,40 @@
 
 @end
 
+MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), tvos(11.3))
+@interface MPSCNNSpatialNormalizationGradientNode : MPSNNGradientFilterNode
+
+@property (readwrite, nonatomic) NSUInteger  kernelWidth;
+@property (readwrite, nonatomic) NSUInteger  kernelHeight;
+
++(nonnull instancetype) nodeWithSourceGradient: (MPSNNImageNode*__nonnull) sourceGradient
+                                   sourceImage: (MPSNNImageNode*__nonnull) sourceImage
+                                 gradientState: (MPSNNGradientStateNode*__nonnull) gradientState
+                                    kernelSize: (NSUInteger) kernelSize;
+
+-(nonnull instancetype) initWithSourceGradient: (MPSNNImageNode*__nonnull) sourceGradient
+                                   sourceImage: (MPSNNImageNode*__nonnull) sourceImage
+                                 gradientState: (MPSNNGradientStateNode*__nonnull) gradientState
+                                    kernelSize: (NSUInteger) kernelSize;
+
+/*! @property   alpha
+ *  @abstract   The value of alpha.  Default is 1.0. Must be non-negative.
+ */
+@property (readwrite, nonatomic) float   alpha;
+
+/*! @property   beta
+ *  @abstract   The value of beta.  Default is 5.0
+ */
+@property (readwrite, nonatomic) float   beta;
+
+/*! @property   delta
+ *  @abstract   The value of delta.  Default is 1.0
+ */
+@property (readwrite, nonatomic) float   delta;
+
+@end
+
+
 /*! @abstract Node representing MPSCNNLocalContrastNormalization
  *  @discussion  The result is computed for each element of X as follows:
  *
@@ -945,6 +1470,60 @@
 
 @end
 
+MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), tvos(11.3))
+@interface MPSCNNLocalContrastNormalizationGradientNode : MPSNNGradientFilterNode
++(nonnull instancetype) nodeWithSourceGradient: (MPSNNImageNode*__nonnull) sourceGradient
+                                   sourceImage: (MPSNNImageNode*__nonnull) sourceImage
+                                 gradientState: (MPSNNGradientStateNode*__nonnull) gradientState
+                                   kernelWidth: (NSUInteger) kernelWidth
+                                  kernelHeight: (NSUInteger) kernelHeight;
+
+-(nonnull instancetype) initWithSourceGradient: (MPSNNImageNode*__nonnull) sourceGradient
+                                   sourceImage: (MPSNNImageNode*__nonnull) sourceImage
+                                 gradientState: (MPSNNGradientStateNode*__nonnull) gradientState
+                                   kernelWidth: (NSUInteger) kernelWidth
+                                  kernelHeight: (NSUInteger) kernelHeight;
+
+/*! @property   alpha
+ *  @abstract   The value of alpha.  Default is 0.0
+ *  @discussion The default value 0.0 is not recommended and is
+ *              preserved for backwards compatibility. With alpha 0,
+ *              it performs a local mean subtraction. The
+ *              MPSCNNLocalContrastNormalizationNode used with
+ *              the MPSNNGraph uses 1.0 as a default.
+ */
+@property (readwrite, nonatomic) float   alpha;
+
+/*! @property   beta
+ *  @abstract   The value of beta.  Default is 0.5
+ */
+@property (readwrite, nonatomic) float   beta;
+
+/*! @property   delta
+ *  @abstract   The value of delta.  Default is 1/1024
+ */
+@property (readwrite, nonatomic) float   delta;
+
+/*! @property   p0
+ *  @abstract   The value of p0.  Default is 1.0
+ */
+@property (readwrite, nonatomic) float   p0;
+
+/*! @property   pm
+ *  @abstract   The value of pm.  Default is 0.0
+ */
+@property (readwrite, nonatomic) float   pm;
+
+/*! @property   ps
+ *  @abstract   The value of ps.  Default is 1.0
+ */
+@property (readwrite, nonatomic) float   ps;
+
+@property (readonly, nonatomic) NSUInteger kernelWidth;
+@property (readonly, nonatomic) NSUInteger kernelHeight;
+
+@end
+
 /*! @abstract Node representing MPSCNNCrossChannelNormalization
  *  @discussion  The normalized output is given by:
  *                  Y(i,j,k) = X(i,j,k) / L(i,j,k)^beta,
@@ -974,6 +1553,58 @@
 -(nonnull instancetype) initWithSource: (MPSNNImageNode * __nonnull) sourceNode
                             kernelSize: (NSUInteger) kernelSize NS_DESIGNATED_INITIALIZER;
 -(nonnull instancetype) initWithSource: (MPSNNImageNode * __nonnull) sourceNode NS_DESIGNATED_INITIALIZER;
+@end
+
+MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), tvos(11.3))
+@interface MPSCNNCrossChannelNormalizationGradientNode : MPSNNGradientFilterNode
++(nonnull instancetype) nodeWithSourceGradient: (MPSNNImageNode*__nonnull) sourceGradient
+                                   sourceImage: (MPSNNImageNode*__nonnull) sourceImage
+                                 gradientState: (MPSNNGradientStateNode*__nonnull) gradientState
+                                    kernelSize: (NSUInteger) kernelSize;
+
+-(nonnull instancetype) initWithSourceGradient: (MPSNNImageNode*__nonnull) sourceGradient
+                                   sourceImage: (MPSNNImageNode*__nonnull) sourceImage
+                                 gradientState: (MPSNNGradientStateNode*__nonnull) gradientState
+                                    kernelSize: (NSUInteger) kernelSize;
+
+@property (readonly, nonatomic) NSUInteger kernelSize;
+
+@end
+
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
+@protocol MPSCNNBatchNormalizationDataSource;
+
+MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), tvos(11.3))
+@interface MPSCNNBatchNormalizationNode : MPSNNFilterNode
+
++(nonnull instancetype) nodeWithSource: (MPSNNImageNode * __nonnull) source
+                            dataSource: (nonnull id <MPSCNNBatchNormalizationDataSource>) dataSource;
+
+-(nonnull instancetype) initWithSource: (MPSNNImageNode * __nonnull) source
+                            dataSource: (nonnull id <MPSCNNBatchNormalizationDataSource>) dataSource;
 
 @end
 
@@ -1089,6 +1720,111 @@
 @end
 
 #pragma mark -
+#pragma mark Dropout
+
+MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), tvos(11.3))
+@interface MPSCNNDropoutNode : MPSNNFilterNode
++(nonnull instancetype) nodeWithSource: (MPSNNImageNode * __nonnull) source;
+-(nonnull instancetype) initWithSource: (MPSNNImageNode * __nonnull) source;
+
++(nonnull instancetype) nodeWithSource: (MPSNNImageNode * __nonnull) source
+                       keepProbability: (float) keepProbability;
+
+-(nonnull instancetype) initWithSource: (MPSNNImageNode * __nonnull) source
+                       keepProbability: (float) keepProbability;
+
++(nonnull instancetype) nodeWithSource: (MPSNNImageNode * __nonnull) source
+                       keepProbability: (float) keepProbability
+                                  seed: (NSUInteger) seed
+                    maskStrideInPixels: (MTLSize) maskStrideInPixels;
+
+-(nonnull instancetype) initWithSource: (MPSNNImageNode * __nonnull) source
+                       keepProbability: (float) keepProbability
+                                  seed: (NSUInteger) seed
+                    maskStrideInPixels: (MTLSize) maskStrideInPixels NS_DESIGNATED_INITIALIZER;
+
+@property (readonly, nonatomic) float keepProbability;
+@property (readonly, nonatomic) NSUInteger seed;
+@property (readonly, nonatomic) MTLSize maskStrideInPixels;
+
+@end
+
+MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), tvos(11.3))
+@interface MPSCNNDropoutGradientNode : MPSNNGradientFilterNode
+/*! @abstract create a new dropout gradient node
+ *  @discussion See also -[MPSCNNNeuronNode gradientFilterNodeWithSources:]
+ *              for an easier way to do this */
++(nonnull instancetype) nodeWithSourceGradient: (MPSNNImageNode*__nonnull) sourceGradient
+                                   sourceImage: (MPSNNImageNode*__nonnull) sourceImage
+                                 gradientState: (MPSNNGradientStateNode*__nonnull) gradientState
+                               keepProbability: (float) keepProbability
+                                          seed: (NSUInteger) seed
+                            maskStrideInPixels: (MTLSize) maskStrideInPixels;
+
+/*! @abstract create a new dropout gradient node
+ *  @discussion See also -[MPSCNNNeuronNode gradientFilterNodeWithSources:]
+ *              for an easier way to do this */
+-(nonnull instancetype) initWithSourceGradient: (MPSNNImageNode*__nonnull) sourceGradient
+                                   sourceImage: (MPSNNImageNode*__nonnull) sourceImage
+                                 gradientState: (MPSNNGradientStateNode*__nonnull) gradientState
+                               keepProbability: (float) keepProbability
+                                          seed: (NSUInteger) seed
+                            maskStrideInPixels: (MTLSize) maskStrideInPixels;
+
+@property (readonly, nonatomic) float keepProbability;
+@property (readonly, nonatomic) NSUInteger seed;
+@property (readonly, nonatomic) MTLSize maskStrideInPixels;
+
+@end
+
+#pragma mark -
+#pragma mark Loss
+
+@class MPSCNNLossDescriptor;
+
+/*! @class MPSNNLabelsNode
+ *  @discussion  The labels and weights for each MPSImage are passed in
+ *               separately to the graph in a MPSNNLabels object. If
+ *               the batch interface is used then there will be a
+ *               MPSStateBatch of these of the same size as the MPSImageBatch
+ *               that holds the images.  The MPSNNLabelsNode is a place
+ *               holder in the graph for these nodes. The MPSNNLabels node
+ *               is taken as an input to the Loss node*/
+MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), tvos(11.3))
+@interface MPSNNLabelsNode : MPSNNStateNode
+@end
+
+MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), tvos(11.3))
+/*! @class MPSCNNLossNode
+ *  @discussion  This node calculates loss information during training
+ *               typically immediately after the inference portion
+ *               of network evaluation is performed. The result image
+ *               of the loss operations is typically the first gradient
+ *               image to be comsumed by the gradient passes that work
+ *               their way back up the graph. In addition, the node will
+ *               update the loss image in the MPSNNLabels with the
+ *               desired estimate of correctness. */
+@interface MPSCNNLossNode : MPSNNFilterNode
+
++(nonnull instancetype) nodeWithSource: (MPSNNImageNode * __nonnull) source
+                        lossDescriptor: (MPSCNNLossDescriptor * __nonnull) descriptor;
+
+-(nonnull instancetype) initWithSource: (MPSNNImageNode * __nonnull) source
+                        lossDescriptor: (MPSCNNLossDescriptor * __nonnull) descriptor;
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
+
+
+#pragma mark -
 #pragma mark Other Nodes
 
 MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(11.0), tvos(11.0))
@@ -1158,6 +1894,36 @@
 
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
@@ -1175,6 +1941,19 @@
 
 @end
 
+MPS_CLASS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), tvos(11.3))
+/*! Node representing a MPSCNNSoftMaxGradient kernel */
+@interface MPSCNNSoftMaxGradientNode : MPSNNGradientFilterNode
++(nonnull instancetype) nodeWithSourceGradient: (MPSNNImageNode*__nonnull) sourceGradient
+                                   sourceImage: (MPSNNImageNode*__nonnull) sourceImage
+                                 gradientState: (MPSNNGradientStateNode*__nonnull) gradientState;
+
+-(nonnull instancetype) initWithSourceGradient: (MPSNNImageNode*__nonnull) sourceGradient
+                                   sourceImage: (MPSNNImageNode*__nonnull) sourceImage
+                                 gradientState: (MPSNNGradientStateNode*__nonnull) gradientState;
+
+@end
+
 MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(11.0), tvos(11.0))
 /*! Node representing a MPSCNNLogSoftMax kernel */
 @interface MPSCNNLogSoftMaxNode : MPSNNFilterNode
@@ -1192,6 +1971,18 @@
 
 @end
 
+MPS_CLASS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), tvos(11.3))
+/*! Node representing a MPSCNNLogSoftMaxGradient kernel */
+@interface MPSCNNLogSoftMaxGradientNode : MPSNNGradientFilterNode
++(nonnull instancetype) nodeWithSourceGradient: (MPSNNImageNode*__nonnull) sourceGradient
+                                   sourceImage: (MPSNNImageNode*__nonnull) sourceImage
+                                 gradientState: (MPSNNGradientStateNode*__nonnull) gradientState;
+
+-(nonnull instancetype) initWithSourceGradient: (MPSNNImageNode*__nonnull) sourceGradient
+                                   sourceImage: (MPSNNImageNode*__nonnull) sourceImage
+                                 gradientState: (MPSNNGradientStateNode*__nonnull) gradientState;
+@end
+
 
 MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(11.0), tvos(11.0))
 /*! Node representing a MPSCNNUpsamplingNearest kernel */
@@ -1249,6 +2040,80 @@
 
 @end
 
+MPS_CLASS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), tvos(11.3))
+/*! Node representing a MPSCNNUpsamplingNearest kernel */
+@interface MPSCNNUpsamplingNearestGradientNode : MPSNNGradientFilterNode
+
+/*! @abstract   A node to represent the gradient calculation for nearest upsampling training.
+ *  @discussion [forwardFilter gradientFilterWithSources:] is a more convient way to do this.
+ *  @param sourceGradient   The input gradient from the 'downstream' gradient filter.
+ *  @param sourceImage      The input image from the forward filter node
+ *  @param gradientState    The gradient state from the forward filter
+ *  @param scaleFactorX     The X scale factor from the forward pass
+ *  @param scaleFactorY     The Y scale factor from the forward pass
+ *  @return  A MPSCNNUpsamplingNearestGradientNode    */
++(nonnull instancetype) nodeWithSourceGradient: (MPSNNImageNode*__nonnull) sourceGradient
+                                   sourceImage: (MPSNNImageNode*__nonnull) sourceImage
+                                 gradientState: (MPSNNGradientStateNode*__nonnull) gradientState
+                                  scaleFactorX: (double) scaleFactorX
+                                  scaleFactorY: (double) scaleFactorY;
+
+/*! @abstract   A node to represent the gradient calculation for nearest upsampling training.
+ *  @discussion [forwardFilter gradientFilterWithSources:] is a more convient way to do this.
+ *  @param sourceGradient   The input gradient from the 'downstream' gradient filter.
+ *  @param sourceImage      The input image from the forward filter node
+ *  @param gradientState    The gradient state from the forward filter
+ *  @param scaleFactorX     The X scale factor from the forward pass
+ *  @param scaleFactorY     The Y scale factor from the forward pass
+ *  @return  A MPSCNNUpsamplingNearestGradientNode    */
+-(nonnull instancetype) initWithSourceGradient: (MPSNNImageNode*__nonnull) sourceGradient
+                                   sourceImage: (MPSNNImageNode*__nonnull) sourceImage
+                                 gradientState: (MPSNNGradientStateNode*__nonnull) gradientState
+                                  scaleFactorX: (double) scaleFactorX
+                                  scaleFactorY: (double) scaleFactorY;
+
+
+@property (nonatomic, readonly)    double  scaleFactorX;
+@property (nonatomic, readonly)    double  scaleFactorY;
+
+@end
+
+MPS_CLASS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), tvos(11.3))
+/*! Node representing a MPSCNNUpsamplingBilinear kernel */
+@interface MPSCNNUpsamplingBilinearGradientNode : MPSNNGradientFilterNode
+
+/*! @abstract   A node to represent the gradient calculation for nearest upsampling training.
+ *  @discussion [forwardFilter gradientFilterWithSources:] is a more convient way to do this.
+ *  @param sourceGradient   The input gradient from the 'downstream' gradient filter.
+ *  @param sourceImage      The input image from the forward filter node
+ *  @param gradientState    The gradient state from the forward filter
+ *  @param scaleFactorX     The X scale factor from the forward pass
+ *  @param scaleFactorY     The Y scale factor from the forward pass
+ *  @return  A MPSCNNUpsamplingBilinearGradientNode    */
++(nonnull instancetype) nodeWithSourceGradient: (MPSNNImageNode*__nonnull) sourceGradient
+                                   sourceImage: (MPSNNImageNode*__nonnull) sourceImage
+                                 gradientState: (MPSNNGradientStateNode*__nonnull) gradientState
+                                  scaleFactorX: (double) scaleFactorX
+                                  scaleFactorY: (double) scaleFactorY;
+
+/*! @abstract   A node to represent the gradient calculation for nearest upsampling training.
+ *  @discussion [forwardFilter gradientFilterWithSources:] is a more convient way to do this.
+ *  @param sourceGradient   The input gradient from the 'downstream' gradient filter.
+ *  @param sourceImage      The input image from the forward filter node
+ *  @param gradientState    The gradient state from the forward filter
+ *  @param scaleFactorX     The X scale factor from the forward pass
+ *  @param scaleFactorY     The Y scale factor from the forward pass
+ *  @return  A MPSCNNUpsamplingBilinearGradientNode    */
+-(nonnull instancetype) initWithSourceGradient: (MPSNNImageNode*__nonnull) sourceGradient
+                                   sourceImage: (MPSNNImageNode*__nonnull) sourceImage
+                                 gradientState: (MPSNNGradientStateNode*__nonnull) gradientState
+                                  scaleFactorX: (double) scaleFactorX
+                                  scaleFactorY: (double) scaleFactorY;
+
+@property (nonatomic, readonly)    double  scaleFactorX;
+@property (nonatomic, readonly)    double  scaleFactorY;
+
+@end
 
 
 #endif /* MPSNNGraphNodes_h */
diff -ruN /Applications/Xcode93-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSNNReduce.h /Applications/Xcode93-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSNNReduce.h
--- /Applications/Xcode93-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSNNReduce.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode93-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSNNReduce.h	2018-01-27 02:21:17.000000000 -0500
@@ -0,0 +1,364 @@
+//
+//  MPSNNReduce.h
+//  MPSNeuralNetwork
+//
+//  Created by Dhruv Saksena on 10/31/17.
+//  Copyright © 2017 Apple. All rights reserved.
+//
+
+#ifndef MPSNNReduce_h
+#define MPSNNReduce_h
+
+#include <MPSNeuralNetwork/MPSCNNKernel.h>
+
+#ifdef __cplusplus
+extern "C" {
+#endif
+
+
+/*!
+ *  @class      MPSNNReduceUnary
+ *  @discussion The MPSNNReduce performs a reduction operation
+ *              The reduction operations supported are:
+ *                   - Reduce row min
+ *                   - Reduce column min
+ *                   - Reduce feature channels min
+ *                   - Reduce row max
+ *                   - Reduce column max
+ *                   - Reduce feature channels max
+ *                   - Reduce row mean
+ *                   - Reduce column mean
+ *                   - Reduce feature channels mean
+ *                   - Reduce row sum
+ *                   - Reduce column sum
+ *                   - Reduce feature channels sum
+ */
+MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), tvos(11.3))
+@interface  MPSNNReduceUnary : MPSCNNKernel
+
+/*! @property   clipRectSource
+ *  @abstract   The source rectangle to use when reading data.
+ *  @discussion A MTLRegion that indicates which part of the source to read. If the clipRectSource does not lie
+ *              completely within the source image, the intersection of the image bounds and clipRectSource will
+ *              be used. The clipRectSource replaces the MPSCNNKernel offset parameter for this filter.
+ *              The latter is ignored.   Default: MPSRectNoClip, use the entire source texture.
+ *
+ */
+@property (readwrite, nonatomic) MTLRegion clipRectSource;
+
+/*
+ * You must use one of the sub-classes of MPSNNReduceUnary.
+ */
+-(nonnull instancetype) initWithDevice: (nonnull id <MTLDevice>) device     NS_UNAVAILABLE;
+
+@end  /* MPSNNReduceUnary */
+
+
+/*!
+ *  @class      MPSNNReduceRowMin
+ *  @discussion The MPSNNReduceRowMin performs a reduction operation returning the mininmum value for each row of an image
+ */
+MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), tvos(11.3))
+@interface  MPSNNReduceRowMin : MPSNNReduceUnary
+
+/*!
+ *  @abstract Specifies information to apply the reduction operation on an image.
+ *  @param    device            The device the filter will run on
+ *  @return     A valid MPSNNReduceRowMin object or nil, if failure.
+ */
+
+-(nonnull instancetype) initWithDevice: (nonnull id <MTLDevice>) device     NS_DESIGNATED_INITIALIZER;
+
+@end  /* MPSNNReduceRowMin */
+
+
+/*!
+ *  @class      MPSNNReduceColumnMin
+ *  @discussion The MPSNNReduceColumnMin performs a reduction operation returning the mininmum value for each column of an image
+ */
+MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), tvos(11.3))
+@interface  MPSNNReduceColumnMin : MPSNNReduceUnary
+
+/*!
+ *  @abstract Specifies information to apply the reduction operation on an image.
+ *  @param    device            The device the filter will run on
+ *  @return     A valid MPSNNReduceColumnMin object or nil, if failure.
+ */
+
+-(nonnull instancetype) initWithDevice: (nonnull id <MTLDevice>) device     NS_DESIGNATED_INITIALIZER;
+
+@end  /* MPSNNReduceColumnMin */
+
+/*!
+ *  @class      MPSNNReduceFeatureChannelsMin
+ *  @discussion The MPSNNReduceFeatureChannelsMin performs a reduction operation returning the mininmum value for feature channels of an image
+ */
+MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), tvos(11.3))
+@interface  MPSNNReduceFeatureChannelsMin : MPSNNReduceUnary
+
+/*!
+ *  @abstract Specifies information to apply the reduction operation on an image.
+ *  @param    device            The device the filter will run on
+ *  @return     A valid MPSNNReduceFeatureChannelsMin object or nil, if failure.
+ */
+
+-(nonnull instancetype) initWithDevice: (nonnull id <MTLDevice>) device     NS_DESIGNATED_INITIALIZER;
+
+@end  /* MPSNNReduceFeatureChannelsMin */
+
+
+/*!
+ *  @class      MPSNNReduceRowMax
+ *  @discussion The MPSNNReduceRowMax performs a reduction operation returning the maximum value for each row of an image
+ */
+MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), tvos(11.3))
+@interface  MPSNNReduceRowMax : MPSNNReduceUnary
+
+/*!
+ *  @abstract Specifies information to apply the reduction operation on an image.
+ *  @param    device            The device the filter will run on
+ *  @return     A valid MPSNNReduceRowMax object or nil, if failure.
+ */
+
+-(nonnull instancetype) initWithDevice: (nonnull id <MTLDevice>) device     NS_DESIGNATED_INITIALIZER;
+
+@end  /* MPSNNReducenRowMax */
+
+/*!
+ *  @class      MPSNNReduceColumnMax
+ *  @discussion The MPSNNReduceColumnMax performs a reduction operation returning the maximum value for each column of an image
+ */
+MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), tvos(11.3))
+@interface  MPSNNReduceColumnMax : MPSNNReduceUnary
+
+/*!
+ *  @abstract Specifies information to apply the reduction operation on an image.
+ *  @param    device            The device the filter will run on
+ *  @return     A valid MPSNNReduceColumnMax object or nil, if failure.
+ */
+
+-(nonnull instancetype) initWithDevice: (nonnull id <MTLDevice>) device     NS_DESIGNATED_INITIALIZER;
+
+@end  /* MPSNNReduceColumnMax */
+
+/*!
+ *  @class      MPSNNReduceFeatureChannelsMax
+ *  @discussion The MPSNNReduceFeatureChannelsMax performs a reduction operation returning the maxinmum value for feature channels of an image
+ */
+MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), tvos(11.3))
+@interface  MPSNNReduceFeatureChannelsMax : MPSNNReduceUnary
+
+/*!
+ *  @abstract Specifies information to apply the reduction operation on an image.
+ *  @param    device            The device the filter will run on
+ *  @return     A valid MPSNNReduceFeatureChannelsMax object or nil, if failure.
+ */
+
+-(nonnull instancetype) initWithDevice: (nonnull id <MTLDevice>) device     NS_DESIGNATED_INITIALIZER;
+
+@end  /* MPSNNReduceFeatureChannelsMax */
+
+
+/*!
+ *  @class      MPSNNReduceRowMean
+ *  @discussion The MPSNNReduceRowMean performs a reduction operation returning the mean value for each row of an image
+ */
+MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), tvos(11.3))
+@interface  MPSNNReduceRowMean : MPSNNReduceUnary
+
+/*!
+ *  @abstract Specifies information to apply the reduction operation on an image.
+ *  @param    device            The device the filter will run on
+ *  @return     A valid MPSNNReduceRowMean object or nil, if failure.
+ */
+
+-(nonnull instancetype) initWithDevice: (nonnull id <MTLDevice>) device     NS_DESIGNATED_INITIALIZER;
+
+@end  /* MPSNNReduceRowMean */
+
+/*!
+ *  @class      MPSNNReduceColumnMean
+ *  @discussion The MPSNNReduceColumnMean performs a reduction operation returning the mean value for each column of an image
+ */
+MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), tvos(11.3))
+@interface  MPSNNReduceColumnMean : MPSNNReduceUnary
+
+/*!
+ *  @abstract Specifies information to apply the reduction operation on an image.
+ *  @param    device            The device the filter will run on
+ *  @return     A valid MPSNNReduceColumnMean object or nil, if failure.
+ */
+
+-(nonnull instancetype) initWithDevice: (nonnull id <MTLDevice>) device     NS_DESIGNATED_INITIALIZER;
+
+@end  /* MPSNNReduceColumnMean */
+
+/*!
+ *  @class      MPSNNReduceFeatureChannelsMean
+ *  @discussion The MPSNNReduceFeatureChannelsMean performs a reduction operation returning the mean value for each column of an image
+ */
+MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), tvos(11.3))
+@interface  MPSNNReduceFeatureChannelsMean : MPSNNReduceUnary
+
+/*!
+ *  @abstract Specifies information to apply the reduction operation on an image.
+ *  @param    device            The device the filter will run on
+ *  @return     A valid MPSNNReduceFeatureChannelsMean object or nil, if failure.
+ */
+
+-(nonnull instancetype) initWithDevice: (nonnull id <MTLDevice>) device     NS_DESIGNATED_INITIALIZER;
+
+@end  /* MPSNNReduceFeatureChannelsMean */
+
+/*!
+ *  @class      MPSNNReduceRowSum
+ *  @discussion The MPSNNReduceRowSum performs a reduction operation returning the sum for each row of an image
+ */
+MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), tvos(11.3))
+@interface  MPSNNReduceRowSum : MPSNNReduceUnary
+
+/*!
+ *  @abstract Specifies information to apply the reduction operation on an image.
+ *  @param    device            The device the filter will run on
+ *  @return     A valid MPSNNReduceRowSum object or nil, if failure.
+ */
+
+-(nonnull instancetype) initWithDevice: (nonnull id <MTLDevice>) device     NS_DESIGNATED_INITIALIZER;
+
+@end  /* MPSNNReduceRowSum */
+
+/*!
+ *  @class      MPSNNReduceColumnSum
+ *  @discussion The MPSNNReduceColumnSum performs a reduction operation returning the sum for each column of an image
+ */
+MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), tvos(11.3))
+@interface  MPSNNReduceColumnSum : MPSNNReduceUnary
+
+/*!
+ *  @abstract Specifies information to apply the reduction operation on an image.
+ *  @param    device            The device the filter will run on
+ *  @return     A valid MPSNNReduceColumnSum object or nil, if failure.
+ */
+
+-(nonnull instancetype) initWithDevice: (nonnull id <MTLDevice>) device     NS_DESIGNATED_INITIALIZER;
+
+@end  /* MPSNNReduceColumnSum */
+
+
+/*!
+ *  @class      MPSNNReduceFeatureChannelsSum
+ *  @discussion The MPSNNReduceFeatureChannelsSum performs a reduction operation returning the sum for each column of an image
+ */
+MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), tvos(11.3))
+@interface  MPSNNReduceFeatureChannelsSum : MPSNNReduceUnary
+
+/*! @property   weight
+ *  @abstract   The scale factor to apply to each feature channel value
+ *  @discussion Each feature channel is multiplied by the weight value to compute a weighted sum or mean across feature channels
+ *              The default value is 1.0.
+ */
+@property (readwrite, nonatomic) float weight;
+
+/*!
+ *  @abstract Specifies information to apply the reduction operation on an image.
+ *  @param    device            The device the filter will run on
+ *  @return     A valid MPSNNReduceFeatureChannelsSum object or nil, if failure.
+ */
+
+-(nonnull instancetype) initWithDevice: (nonnull id <MTLDevice>) device     NS_DESIGNATED_INITIALIZER;
+
+@end  /* MPSNNReduceFeatureChannelsSum */
+
+
+#pragma mark -
+#pragma mark MPSNNReduceBinary
+
+/*!
+ *  @class      MPSNNReduceBinary
+ *  @discussion The MPSNNReduce performs a reduction operation
+ *              The reduction operations supported are:
+ *                   - Reduce feature channels mean
+ */
+MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), tvos(11.3))
+@interface  MPSNNReduceBinary : MPSCNNBinaryKernel
+
+/*!
+ *  @abstract   The source rectangle to use when reading data from primary source
+ *  @discussion A MTLRegion that indicates which part of the primary source to read. If the clipRectPrimarySource does not lie
+ *              completely within the primary source image, the intersection of the image bounds and clipRectPrimarySource will
+ *              be used. The primarySourceClipRect replaces the MPSBinaryImageKernel primaryOffset parameter for this filter.
+ *              The latter is ignored.   Default: MPSRectNoClip, use the entire source texture.
+ *
+ *              The clipRect specified in MPSBinaryImageKernel is used to control the origin in the destination texture
+ *              where the min, max values are written.  The clipRect.width must be >=2.  The clipRect.height must be >= 1.
+ *
+ */
+@property (readwrite, nonatomic) MTLRegion primarySourceClipRect;
+
+/*!
+ *  @abstract   The source rectangle to use when reading data from secondary source
+ *  @discussion A MTLRegion that indicates which part of the secondary source to read. If the clipRectSecondarySource does not lie
+ *              completely within the secondary source image, the intersection of the image bounds and clipRectSecondarySource will
+ *              be used. The secondarySourceClipRect replaces the MPSBinaryImageKernel secondaryOffset parameter for this filter.
+ *              The latter is ignored.   Default: MPSRectNoClip, use the entire source texture.
+ *
+ *              The clipRect specified in MPSBinaryImageKernel is used to control the origin in the destination texture
+ *              where the min, max values are written.  The clipRect.width must be >=2.  The clipRect.height must be >= 1.
+ *
+ */
+@property (readwrite, nonatomic) MTLRegion secondarySourceClipRect;
+
+/*
+ * You must use one of the sub-classes of MPSNNReduceBinary.
+ */
+-(nonnull instancetype) initWithDevice: (nonnull id <MTLDevice>) device     NS_UNAVAILABLE;
+
+@end  /* MPSNNReduceBinary */
+
+
+MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), tvos(11.3))
+@interface  MPSNNReduceFeatureChannelsAndWeightsMean : MPSNNReduceBinary
+
+/*!
+ *  @abstract Specifies information to apply the reduction operation on an image.
+ *  @param    device            The device the filter will run on
+ *  @return   A valid MPSNNReduceFeatureChannelsAndWeightsMean object or nil, if failure.
+ */
+-(nonnull instancetype) initWithDevice: (nonnull id <MTLDevice>) device     NS_DESIGNATED_INITIALIZER;
+
+@end  /* MPSNNReduceFeatureChannelsAndWeightsMean */
+
+MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), tvos(11.3))
+@interface  MPSNNReduceFeatureChannelsAndWeightsSum : MPSNNReduceBinary
+
+/*!
+ *  @abstract   A boolean to indicate whether the reduction should perform a weighted sum of feature channels with non-zero weights
+ *  @discussion If false, computes a dot product of the feature channels and weights.
+ *              If true, computes a dot product of the feature channels and weights divided by the number of non-zero weights
+ */
+@property (readonly, nonatomic) bool doWeightedSumByNonZeroWeights;
+
+/*!
+ *  @abstract Specifies information to apply the reduction operation on an image.
+ *  @param    device            The device the filter will run on
+ *  @return   A valid MPSNNReduceFeatureChannelsAndWeightsMean object or nil, if failure.
+ */
+-(nonnull instancetype) initWithDevice: (nonnull id <MTLDevice>) device ;
+
+/*!
+ *  @abstract Specifies information to apply the reduction operation on an image.
+ *  @param    device                         The device the filter will run on
+ *  @param    doWeightedSumByNonZeroWeights  A boolean to indicate whether to compute a weighted sum or
+ *                                           weighted sum divided by the number of non-zero weights
+ *  @return   A valid MPSNNReduceFeatureChannelsAndWeightsSum object or nil, if failure.
+ */
+-(nonnull instancetype) initWithDevice: (nonnull id <MTLDevice>) device
+                  doWeightedSumByNonZeroWeights: (bool)doWeightedSumByNonZeroWeights NS_DESIGNATED_INITIALIZER;
+
+@end  /* MPSNNReduceFeatureChannelsAndWeightsSum */
+
+#ifdef __cplusplus
+}
+#endif
+
+#endif /* MPSNNReduce_h */
diff -ruN /Applications/Xcode93-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSNNReshape.h /Applications/Xcode93-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSNNReshape.h
--- /Applications/Xcode93-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSNNReshape.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode93-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSNNReshape.h	2018-01-27 01:57:05.000000000 -0500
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
diff -ruN /Applications/Xcode93-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSNNSlice.h /Applications/Xcode93-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSNNSlice.h
--- /Applications/Xcode93-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSNNSlice.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode93-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSNNSlice.h	2018-01-27 01:57:05.000000000 -0500
@@ -0,0 +1,59 @@
+//
+//  MPSNNSlice.h
+//  MPSNeuralNetwork
+//
+//  Created by Aaftab Munshi on 11/27/17.
+//  Copyright © 2017 Apple. All rights reserved.
+//
+
+#ifndef MPSNNSlice_h
+#define MPSNNSlice_h
+
+#include <MPSNeuralNetwork/MPSCNNKernel.h>
+
+#ifdef __cplusplus
+extern "C" {
+#endif
+
+/*
+ *  @class      MPSNNSlice
+ *  @dependency This depends on Metal.framework
+ *  @abstract   Describes a slice operation
+ *  @discussion The slice kernel is used to extract a slice from a source MPSImage.  The extracted slice is copied
+ *              to a destination MPSImage.  The offset and sourceFeatureChannelOffset specify the following:
+ *                  - the (x, y) location in the source image
+ *                  - the starting feature channel offset in the source image
+ *
+ *              The clipRect specifies the starting (x, y) position in the destination image to copy the slice and
+ *              the size (width, height) in pixels of the slice.  The featureChannelsInSlice specifies the number of
+ *              feature channels to be extracted from the source image for the slice.  The featureChannels extracted
+ *              from the slice are copied to the destination MPSImage starting at feature channel offset 0.
+ *
+ *              Some examples of slice operations can be found at:
+ *                   http://mxnet.incubator.apache.org/api/python/ndarray.html?highlight=slice#mxnet.ndarray.slice
+ *                   https://www.tensorflow.org/api_docs/python/tf/slice
+ */
+
+MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), tvos(11.3))
+@interface MPSNNSlice : MPSCNNKernel
+
+/*!
+ *  @abstract Initialize a MPSNNSlice kernel
+ *  @param    device            The device the filter will run on
+ *  @return   A valid MPSNNSlice object or nil, if failure.
+ */
+-(nonnull instancetype) initWithDevice: (nonnull id <MTLDevice>) device     NS_DESIGNATED_INITIALIZER;
+
+
+-(nullable instancetype) initWithCoder:(NSCoder * __nonnull)aDecoder
+                                device:(__nonnull id<MTLDevice>)device    NS_DESIGNATED_INITIALIZER;
+
+@end  /* MPSNNSlice */
+
+
+#ifdef __cplusplus
+}
+#endif
+
+#endif /* MPSNNSlice_h */
+
diff -ruN /Applications/Xcode93-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSNeuralNetwork.h /Applications/Xcode93-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSNeuralNetwork.h
--- /Applications/Xcode93-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSNeuralNetwork.h	2018-01-10 22:28:01.000000000 -0500
+++ /Applications/Xcode93-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSNeuralNetwork.h	2018-01-27 01:57:05.000000000 -0500
@@ -9,11 +9,19 @@
 #import <MPSNeuralNetwork/MPSCNNKernel.h>
 #import <MPSNeuralNetwork/MPSCNNConvolution.h>
 #import <MPSNeuralNetwork/MPSCNNPooling.h>
+#import <MPSNeuralNetwork/MPSCNNLoss.h>
+#import <MPSNeuralNetwork/MPSCNNMath.h>
 #import <MPSNeuralNetwork/MPSCNNNormalization.h>
 #import <MPSNeuralNetwork/MPSCNNSoftMax.h>
 #import <MPSNeuralNetwork/MPSCNNUpsampling.h>
+#import <MPSNeuralNetwork/MPSCNNBatchNormalization.h>
+#import <MPSNeuralNetwork/MPSCNNInstanceNormalization.h>
+#import <MPSNeuralNetwork/MPSCNNDropout.h>
 #import <MPSNeuralNetwork/MPSRNNLayer.h>
 #import <MPSNeuralNetwork/MPSMatrixLayer.h>
+#import <MPSNeuralNetwork/MPSNNReduce.h>
+#import <MPSNeuralNetwork/MPSNNReshape.h>
+#import <MPSNeuralNetwork/MPSNNSlice.h>
 
 #import <MPSNeuralNetwork/MPSNNGraph.h>
 
diff -ruN /Applications/Xcode93-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSNeuralNetworkTypes.h /Applications/Xcode93-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSNeuralNetworkTypes.h
--- /Applications/Xcode93-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSNeuralNetworkTypes.h	2018-01-10 23:23:45.000000000 -0500
+++ /Applications/Xcode93-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSNeuralNetworkTypes.h	2018-01-27 02:21:17.000000000 -0500
@@ -83,7 +83,40 @@
     MPSCNNBinaryConvolutionType
 #endif
 ;
-
+    
+/*! @enum        MPSNNConvolutionAccumulatorPrecisionOption
+ *  @memberof    MPSCNNConvolution
+ *  @abstract    Options set on MPSCNNConvolution objects to control precision of accumulator used.
+ *  @discussion  Convolution operation involves sequence of multiply-accumulate operation i.e.
+ *                         accumulator = imageData * weight + accumulator
+ *               Default MPSDataType for both imageData and weight is MPSDataTypeFloat16 i.e. half precision float.
+ *               Multiply-accumulate result (imageData * weight + accumulator) needs to be rounded to precision of accumulator.
+ *               MPS allows either half float or full float accumulator type using appropriate flags.
+ *               The choice of accmulator precision should be based on how much precision loss application can sustain
+ *               without significanly affecting accuracy of network.
+ *               Default accumulator precision is half (MPSNNConvolutionAccumulatorPrecisionOptionHalf).
+ *               If accumulation of computational rounding error in the result is excessive,
+ *               user can specify MPSNNConvolutionAccumulatorPrecisionOptionFloat for full float accumulator.
+ *               Note that on some devices, which doesnt provide IEEE compliant half arithmetic (A10 and older), half precision
+ *               accumulator can cause excessive loss of precision causing severe loss in accuracy. MPS automatically
+ *               ignores this option on those hardware and uses full float accumulator. On hardware that do support IEEE
+ *               compliant half arithmetic and half accumulator do meet applications accuracy requirements, it can provide
+ *               significant performance benefits.
+ */
+    
+#if defined(DOXYGEN)
+typedef enum MPSNNConvolutionAccumulatorPrecisionOption
+#else
+typedef NS_OPTIONS(NSUInteger, MPSNNConvolutionAccumulatorPrecisionOption)
+#endif
+{
+    /*! Set accumulator type to half precision float. */
+    MPSNNConvolutionAccumulatorPrecisionOptionHalf        MPS_ENUM_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), tvos(11.3)) MPS_SWIFT_NAME(none) = 0U,
+        
+    /*! Set accumulator type to single precision float. */
+    MPSNNConvolutionAccumulatorPrecisionOptionFloat        MPS_ENUM_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), tvos(11.3))  = 1U << 1,
+        
+};
 
     
 /*! @enum       MPSNNPaddingMethod
@@ -143,7 +176,7 @@
  *              in the MPSNNPaddingMethod. There is no provision for a MPSNNPaddingMethodSize without a remainder
  *              policy or vice versa. It is in practice used as a bit field.
  *
- *              Most MPSNN filters are considered forward filters. Some (e.g. convolution transpose and unpooling)
+ *              Most MPSNN filters are considered forward filters. Some (e.g. convolution transpose)
  *              are considered reverse filters. For the reverse filters, the image stride is measured in destination
  *              values rather than source values and has the effect of enlarging the image rather than reducing it.
  *              When a reverse filter is used to "undo" the effects of a forward filter, the MPSNNPaddingMethodSize should
@@ -290,7 +323,7 @@
      *                      return (sourceSize + stride - 1) / stride;          // sourceSize / stride, round up
      *                  }
      *
-     *                  // Typical destination size in one dimension for reverse filters (e.g. unpooling, convolution transpose)
+     *                  // Typical destination size in one dimension for reverse filters (e.g. convolution transpose)
      *                  static int DestSizeReverse( int sourceSize, int stride, int filterWindowSize, Style style ){
      *                      return (sourceSize-1) * stride +        // center tap for the last N-1 results. Take stride into account
      *                              1 +                             // center tap for the first result
@@ -339,6 +372,10 @@
                                                                    sourceStates: (NSArray <MPSState *> * __nullable) sourceStates
                                                                       forKernel: (MPSKernel * __nonnull) kernel
                                                             suggestedDescriptor: (MPSImageDescriptor * __nonnull) inDescriptor;
+
+    /*! @abstract   Make a "inverted" padding policy suitable for a training gradient pass.  */
+    -(instancetype __nullable) inverse MPS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), tvos(11.3));
+
 @end
 
 /*! @abstract   This class provides some pre-rolled padding policies for common tasks
@@ -364,7 +401,7 @@
  *
  *                  This padding method attempts to reproduce TensorFlow padding for average pooling.
  *                  In addition to setting MPSNNPaddingMethodSizeSame | MPSNNPaddingMethodAlignCentered |
- *                  MPSNNPaddingMethodAddRemainderToTopLeft, it also configures the filter to run with
+ *                  MPSNNPaddingMethodAddRemainderToBottomRight, it also configures the filter to run with
  *                  MPSImageEdgeModeClamp, which (as a special case for average pooling only), normalizes the
  *                  sum of contributing samples to the area of valid contributing pixels only.
  *
@@ -384,7 +421,10 @@
  *                       }
  *                  @endcode
  */
-+ (instancetype __nonnull) paddingForTensorflowAveragePooling;
++ (instancetype __nonnull) paddingForTensorflowAveragePooling MPS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), tvos(11.3));  // same size centering mode
+
+/*! @abstract Typical pooling padding policy for valid only mode */
++ (instancetype __nonnull) paddingForTensorflowAveragePoolingValidOnly  MPS_AVAILABLE_STARTING( macos(10.13.4), ios(11.3), tvos(11.3));
 
 /*! @abstract  Human readable description of what the padding policy does */
 -(NSString * __nonnull) label;
@@ -393,7 +433,7 @@
    
 /*! @abstract   MPSStates conforming to this protocol contain information about a image size elsewhere in the graph
  *  @discussion In some graphs a sequence of operations are done, then they are undone ins a series of 'reverse' 
- *              operations. Examples might be pooling vs unpooling / upsampling,  or convolution vs. convolution transpose.
+ *              operations. Examples might be pooling vs pooling gradient / upsampling,  or convolution vs. convolution transpose.
  *              In such cases, the 'reverse' pass generally is converting from a smaller image to a larger image,
  *              and there is insufficient information to do this correctly. Several answers exist and we don't know
  *              which is correct.

```