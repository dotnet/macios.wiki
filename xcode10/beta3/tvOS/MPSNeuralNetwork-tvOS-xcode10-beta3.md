#MPSNeuralNetwork.framework

``` diff
diff -ruN /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSCNNBatchNormalization.h /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSCNNBatchNormalization.h
--- /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSCNNBatchNormalization.h	2018-06-14 08:49:38.000000000 -0400
+++ /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSCNNBatchNormalization.h	2018-06-29 12:41:23.000000000 -0400
@@ -148,7 +148,7 @@
  *              scale factors, bias terms, and batch statistics.
  */
 MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), tvos(11.3))
-@protocol MPSCNNBatchNormalizationDataSource <NSObject>
+@protocol MPSCNNBatchNormalizationDataSource <NSObject, NSCopying>
 
 @required
     
@@ -200,6 +200,7 @@
 @optional
     /*! @abstract       Compute new gamma and beta values using current values and gradients contained within a
      *                  MPSCNNBatchNormalizationState.  Perform the update using a GPU.
+     *  @discussion     This operation is expected to also decrement the read count of batchNormalizationState by 1.
      *
      *  @param          commandBuffer               The command buffer on which to encode the update.
      *
@@ -214,6 +215,7 @@
     
     /*! @abstract       Compute new mean and variance values using current batch statistics contained within a
      *                  MPSCNNBatchNormalizationState.  Perform the update using a GPU.
+     *  @discussion     This operation is expected to also decrement the read count of batchNormalizationState by 1.
      *
      *  @param          commandBuffer               The command buffer on which to encode the update.
      *
@@ -264,13 +266,6 @@
     @property (class, readonly) BOOL supportsSecureCoding;
     
     /*!
-     *  @abstract   Optional copy method to create a copy of the data source.
-     *
-     *  @param      zone    The NSZone on which to allocate.
-     */
-    - (nonnull instancetype) copyWithZone: (nullable NSZone*) zone MPS_AVAILABLE_STARTING(macos(10.14), ios(12.0), tvos(12.0));
-    
-    /*!
      *  @abstract   Optional copy method to create a copy of the data source for use with a new device.
      *
      *  @param      zone    The NSZone on which to allocate.
@@ -368,7 +363,8 @@
  *  @param      commandBuffer               A valid command buffer to receive the kernel.
  *  @param      sourceImage                 The source MPSImage.
  *  @param      batchNormalizationState     A MPSCNNBatchNormalizationState containing weights and/or
- *                                          statistics to use for the batch normalization.
+ *                                          statistics to use for the batch normalization. If the state
+ *                                          is temporary its read count will be decremented.
  *  @param      destinationImage            An MPSImage to contain the resulting normalized and scaled
  *                                          image.
  */
@@ -384,7 +380,8 @@
  *  @param      commandBuffer               A valid command buffer to receive the kernel.
  *  @param      sourceImages                The batch of source images.
  *  @param      batchNormalizationState     A MPSCNNBatchNormalizationState containing weights and/or
- *                                          statistics to use for the batch normalization.
+ *                                          statistics to use for the batch normalization. If the state
+ *                                          is temporary its read count will be decremented.
  *  @param      destinationImages           The batch of images to contain the normalized and scaled
  *                                          result images.
  */
@@ -571,6 +568,36 @@
  */
 MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), tvos(11.3))
 @interface  MPSCNNBatchNormalizationGradient : MPSCNNGradientKernel
+/*!
+ *  @abstract   Initializes a batch normalization gradient kernel using a device and neuron descriptor.
+ *  @param      device                          The MTLDevice on which this filter will be used
+ *  @param      fusedNeuronDescriptor           A MPSNNNeuronDescriptor object which specifies a neuron activation function whose
+ *                                              gradient should be applied prior to computing the resulting gradient.
+ *                                              This neuron descriptor should match that used in the corresponding forward batch
+ *                                              normalization kernel as well as the preceeding batch normalization statistics gradient
+ *                                              kernel.
+ *
+ *  @return     A valid MPSCNNBatchNormalizationGradient object or nil, if failure.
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
+ *  @return     A new MPSCNNBatchNormalizationGradient object, or nil if failure.
+ */
+-(nullable instancetype) initWithCoder:(NSCoder * __nonnull)aDecoder
+                                device:(nonnull id <MTLDevice>) device NS_DESIGNATED_INITIALIZER;
+
 /*! @abstract       Encode this operation to a command buffer for a single image.
  *  @param          commandBuffer               The command buffer.
  *  @param          sourceGradient              An MPSImage containing the gradient of the loss function with
@@ -578,7 +605,7 @@
  *  @param          sourceImage                 An MPSImage containing the source image for batch normalization.
  *  @param          batchNormalizationState     A valid MPSCNNBatchNormalizationState object which
  *                                              has been previously updated using a MPSCNNBatchNormalizationStatisticsGradient
- *                                              kernel and the source images.
+ *                                              kernel and the source images. If the state is temporary its read count will be decremented.
  *  @param          destinationGradient         An MPSImage which contains the gradient of the loss function with respect to the source image.
  */
 -(void) encodeToCommandBuffer: (__nonnull id <MTLCommandBuffer>) commandBuffer
@@ -596,7 +623,7 @@
  *                                              batch normalization.
  *  @param          batchNormalizationState     A valid MPSCNNBatchNormalizationState object which
  *                                              has been previously updated using a MPSCNNBatchNormalizationStatisticsGradient
- *                                              kernel and the source images.
+ *                                              kernel and the source images. If the state is temporary its read count will be decremented.
  *  @param          destinationGradients        An MPSImageBatch whose images will contain the gradient
  *                                              of the loss function with respect to the source images.
  */
@@ -706,7 +733,8 @@
  *                                              gradients for the loss function with respect to the scale and
  *                                              bias parameters used to compute the batch normalization.  The
  *                                              state will be considered to be completely updated when all
- *                                              MPSImages in the training batch have been processed.
+ *                                              MPSImages in the training batch have been processed.  If the state
+ *                                              is temporary its read count will be decremented.
  */
 -(void) encodeBatchToCommandBuffer: (nonnull id <MTLCommandBuffer>) commandBuffer
                    sourceGradients: (MPSImageBatch * __nonnull) sourceGradients
diff -ruN /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSCNNConvolution.h /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSCNNConvolution.h
--- /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSCNNConvolution.h	2018-06-14 08:50:14.000000000 -0400
+++ /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSCNNConvolution.h	2018-06-29 12:41:23.000000000 -0400
@@ -120,6 +120,8 @@
  *              which require per-channel parameter values. For those kind of neuron activation functions,
  *              use appropriate setter functions. Default is descriptor with neuronType MPSCNNNeuronTypeNone.
  *
+ *              Note: in certain cases the neuron descriptor will be cached by the MPSNNGraph or the
+ *              MPSCNNConvolution. If the neuron type changes after either is made, behavior is undefined.
  */
 @property(readwrite, nonatomic, retain) MPSNNNeuronDescriptor* __nonnull fusedNeuronDescriptor
                                         MPS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), tvos(11.3));
@@ -224,6 +226,9 @@
  *              this comes from:
  *              https://arxiv.org/pdf/1502.03167v3.pdf
  *
+ *              Note: in certain cases the batch normalization parameters will be cached by the MPSNNGraph
+ *              or the MPSCNNConvolution. If the batch normalization parameters change after either is made,
+ *              behavior is undefined.
  *
  *  @param      mean                        Pointer to an array of floats of mean for each output feature channel
  *  @param      variance                    Pointer to an array of floats of variance for each output feature channel
@@ -251,6 +256,9 @@
  *              which require per-channel parameter values. For those kind of neuron activation functions,
  *              use appropriate setter functions.
  *
+ *              Note: in certain cases, the neuron descriptor will be cached by the MPSNNGraph or the
+ *              MPSCNNConvolution. If the neuron type changes after either is made, behavior is undefined.
+ *
  *  @param      neuronType      type of neuron activation function. For full list see MPSCNNNeuronType.h
  *  @param      parameterA      parameterA of neuron activation that is shared across all channels of convolution output.
  *  @param      parameterB      parameterB of neuron activation that is shared across all channels of convolution output.
@@ -303,6 +311,9 @@
  *              neuron application i.e. output of convolution is first batch normalized followed
  *              by neuron activation. This function automatically sets neuronType to MPSCNNNeuronTypePReLU.
  *
+ *              Note: in certain cases the neuron descriptor will be cached by the MPSNNGraph or the
+ *              MPSCNNConvolution. If the neuron type changes after either is made, behavior is undefined.
+ *
  *  @param      A       An array containing per-channel float values for neuron parameter A.
  *                      Number of entries must be equal to outputFeatureChannels.
  */
@@ -538,7 +549,7 @@
  *              MPSCNNConvolutionDataSources, then the data source objects may be called 
  *              reentrantly.
  */
-@protocol MPSCNNConvolutionDataSource <NSObject>
+@protocol MPSCNNConvolutionDataSource <NSCopying, NSObject>
 
 @required
     
@@ -657,6 +668,10 @@
     -(MPSCNNWeightsQuantizationType) weightsQuantizationType;
     
     /*! @abstract   Callback for the MPSNNGraph to update the convolution weights on GPU.
+     *  @discussion It is the resposibility of this method to decrement the read count of both the gradientState
+     *              and the sourceState before returning.  BUG: prior to macOS 10.14, ios/tvos 12.0, the MPSNNGraph
+     *              incorrectly decrements the readcount of the gradientState after this method is called.
+     *
      *  @param      commandBuffer   The command buffer on which to do the update.
      *                              MPSCNNConvolutionGradientNode.MPSNNTrainingStyle controls where you want your update
      *                              to happen. Provide implementation of this function for GPU side update.
@@ -696,9 +711,6 @@
      *             data source.
      */
     -(nonnull instancetype) copyWithZone: (nullable NSZone*) zone
-                            MPS_AVAILABLE_STARTING(macos(10.14), ios(12.0), tvos(12.0));
-
-    -(nonnull instancetype) copyWithZone: (nullable NSZone*) zone
                                   device: (nullable id <MTLDevice>) device MPS_AVAILABLE_STARTING(macos(10.14), ios(12.0), tvos(12.0));
 
 
diff -ruN /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSCNNInstanceNormalization.h /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSCNNInstanceNormalization.h
--- /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSCNNInstanceNormalization.h	2018-06-14 08:50:14.000000000 -0400
+++ /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSCNNInstanceNormalization.h	2018-06-29 12:41:23.000000000 -0400
@@ -89,7 +89,7 @@
  *              scale factors (gamma) and bias terms (beta).
  */
 MPS_CLASS_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), tvos(11.3))
-@protocol MPSCNNInstanceNormalizationDataSource <NSObject>
+@protocol MPSCNNInstanceNormalizationDataSource <NSObject, NSCopying>
 
 @required
     /*!
@@ -126,6 +126,9 @@
      *                  returned from the function will be used for that.  A batch of states will be passed in.
      *                  You should accumulate the gradients and then update the weights.
      *
+     *                  This operation is expected to also decrement the read count of instanceNormalizationStateBatch by 1,
+     *                  if the states are temporary.
+     *
      *  @param          commandBuffer                   The command buffer on which to encode the update.
      *
      *  @param          instanceNormalizationStateBatch A batch of MPSCNNInstanceNormalizationGradientState objects containing
@@ -161,13 +164,6 @@
     @property (class, readonly) BOOL supportsSecureCoding;
     
     /*!
-     *  @abstract   Optional copy method to create a copy of the data source.
-     *
-     *  @param      zone    The NSZone on which to allocate.
-     */
-    - (nonnull instancetype) copyWithZone: (nullable NSZone*) zone MPS_AVAILABLE_STARTING(macos(10.14), ios(12.0), tvos(12.0));
-    
-    /*!
      *  @abstract   Optional copy method to create a copy of the data source for use with a new device.
      *
      *  @param      zone    The NSZone on which to allocate.
diff -ruN /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSCNNNeuron.h /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSCNNNeuron.h
--- /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSCNNNeuron.h	2018-06-10 22:22:54.000000000 -0400
+++ /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSCNNNeuron.h	2018-06-29 10:31:26.000000000 -0400
@@ -324,7 +324,9 @@
  */
 -(nonnull instancetype) initWithDevice: (nonnull id <MTLDevice>) device
                                      a: (float) a
-                                     b: (float) b NS_DESIGNATED_INITIALIZER;
+                                     b: (float) b NS_DESIGNATED_INITIALIZER
+                MPS_AVAILABLE_STARTING_BUT_DEPRECATED(  "Please use MPSCNNNeuron initWithDevice:neuronDescriptor.",
+                                                      macos(10.13, 10.14), ios(10.0, 12.0), tvos(10.0, 12.0));
 
 /*
  * You must use initWithDevice:a:b instead
@@ -353,7 +355,10 @@
  *  @return    A valid MPSCNNNeuronReLU object or nil, if failure.
  */
 -(nonnull instancetype) initWithDevice: (nonnull id <MTLDevice>) device
-                                     a: (float) a NS_DESIGNATED_INITIALIZER;
+                                     a: (float) a NS_DESIGNATED_INITIALIZER
+    MPS_AVAILABLE_STARTING_BUT_DEPRECATED(  "Please use MPSCNNNeuron initWithDevice:neuronDescriptor.",
+                                      macos(10.13, 10.14), ios(10.0, 12.0), tvos(10.0, 12.0));
+
 
 /*
  * Use initWithDevice:a: instead
@@ -386,7 +391,10 @@
  */
 -(nonnull instancetype) initWithDevice: (nonnull id <MTLDevice>) device
                                      a: (const float* _Nonnull) a
-                                 count: (NSUInteger) count NS_DESIGNATED_INITIALIZER;
+                                 count: (NSUInteger) count NS_DESIGNATED_INITIALIZER
+            MPS_AVAILABLE_STARTING_BUT_DEPRECATED(  "Please use MPSCNNNeuron initWithDevice:neuronDescriptor.",
+                                      macos(10.13, 10.14), ios(10.0, 12.0), tvos(10.0, 12.0));
+
 
 /*
  * Use initWithDevice:a: instead
@@ -409,7 +417,10 @@
  *  @param      device          The device the filter will run on
  *  @return     A valid MPSCNNNeuronSigmoid object or nil, if failure.
  */
--(nonnull instancetype) initWithDevice: (nonnull id <MTLDevice>) device NS_DESIGNATED_INITIALIZER;
+-(nonnull instancetype) initWithDevice: (nonnull id <MTLDevice>) device NS_DESIGNATED_INITIALIZER
+                MPS_AVAILABLE_STARTING_BUT_DEPRECATED(  "Please use MPSCNNNeuron initWithDevice:neuronDescriptor.",
+                                      macos(10.13, 10.14), ios(10.0, 12.0), tvos(10.0, 12.0));
+
 
 @end    /* MPSCNNNeuronSigmoid */
     
@@ -431,7 +442,10 @@
  */
 -(nonnull instancetype) initWithDevice: (nonnull id <MTLDevice>) device
                                      a: (float) a
-                                     b: (float) b NS_DESIGNATED_INITIALIZER;
+                                     b: (float) b NS_DESIGNATED_INITIALIZER
+                MPS_AVAILABLE_STARTING_BUT_DEPRECATED(  "Please use MPSCNNNeuron initWithDevice:neuronDescriptor.",
+                                      macos(10.13, 10.14), ios(10.0, 12.0), tvos(10.0, 12.0));
+
 /*
  * Use initWithDevice:a:b: instead
  */
@@ -458,7 +472,10 @@
  */
 -(nonnull instancetype) initWithDevice: (nonnull id <MTLDevice>) device
                                      a: (float) a
-                                     b: (float) b NS_DESIGNATED_INITIALIZER;
+                                     b: (float) b NS_DESIGNATED_INITIALIZER
+            MPS_AVAILABLE_STARTING_BUT_DEPRECATED(  "Please use MPSCNNNeuron initWithDevice:neuronDescriptor.",
+                                      macos(10.13, 10.14), ios(10.0, 12.0), tvos(10.0, 12.0));
+
 /*
  * Use initWithDevice:a:b: instead
  */
@@ -480,7 +497,10 @@
  *  @param      device          The device the filter will run on
  *  @return     A valid MPSCNNNeuronAbsolute object or nil, if failure.
  */
--(nonnull instancetype) initWithDevice: (nonnull id <MTLDevice>) device NS_DESIGNATED_INITIALIZER;
+-(nonnull instancetype) initWithDevice: (nonnull id <MTLDevice>) device NS_DESIGNATED_INITIALIZER
+            MPS_AVAILABLE_STARTING_BUT_DEPRECATED(  "Please use MPSCNNNeuron initWithDevice:neuronDescriptor.",
+                                      macos(10.13, 10.14), ios(10.0, 12.0), tvos(10.0, 12.0));
+
 
 @end    /* MPSCNNNeuronAbsolute */
     
@@ -503,7 +523,10 @@
  */
 -(nonnull instancetype) initWithDevice: (nonnull id <MTLDevice>) device
                                      a: (float) a
-                                     b: (float) b NS_DESIGNATED_INITIALIZER;
+                                     b: (float) b NS_DESIGNATED_INITIALIZER
+        MPS_AVAILABLE_STARTING_BUT_DEPRECATED(  "Please use MPSCNNNeuron initWithDevice:neuronDescriptor.",
+                                      macos(10.13, 10.14), ios(10.0, 12.0), tvos(10.0, 12.0));
+
 /*
  * Use initWithDevice:a:b: instead
  */
@@ -526,7 +549,10 @@
  *  @param      device          The device the filter will run on
  *  @return     A valid MPSCNNNeuronSoftSign object or nil, if failure.
  */
--(nonnull instancetype) initWithDevice: (nonnull id <MTLDevice>) device NS_DESIGNATED_INITIALIZER;
+-(nonnull instancetype) initWithDevice: (nonnull id <MTLDevice>) device NS_DESIGNATED_INITIALIZER
+        MPS_AVAILABLE_STARTING_BUT_DEPRECATED(  "Please use MPSCNNNeuron initWithDevice:neuronDescriptor.",
+                                      macos(10.13, 10.14), ios(10.0, 12.0), tvos(10.0, 12.0));
+
 
 @end    /* MPSCNNNeuronSoftSign */
     
@@ -548,7 +574,10 @@
  *  @return     A valid MPSCNNNeuronELU object or nil, if failure.
  */
 -(nonnull instancetype) initWithDevice: (nonnull id <MTLDevice>) device
-                                     a: (float) a NS_DESIGNATED_INITIALIZER;
+                                     a: (float) a NS_DESIGNATED_INITIALIZER
+    MPS_AVAILABLE_STARTING_BUT_DEPRECATED(  "Please use MPSCNNNeuron initWithDevice:neuronDescriptor.",
+                                      macos(10.13, 10.14), ios(10.0, 12.0), tvos(10.0, 12.0));
+
 /*
  * Use initWithDevice:a: instead
  */
@@ -581,7 +610,10 @@
  */
 -(nonnull instancetype) initWithDevice: (nonnull id <MTLDevice>) device
                                      a: (float) a
-                                     b: (float) b NS_DESIGNATED_INITIALIZER;
+                                     b: (float) b NS_DESIGNATED_INITIALIZER
+        MPS_AVAILABLE_STARTING_BUT_DEPRECATED(  "Please use MPSCNNNeuron initWithDevice:neuronDescriptor.",
+                                      macos(10.13, 10.14), ios(10.0, 12.0), tvos(10.0, 12.0));
+
 /*
  * Use initWithDevice:a: instead
  */
@@ -611,7 +643,10 @@
 -(nonnull instancetype) initWithDevice: (nonnull id <MTLDevice>) device
                                      a: (float) a
                                      b: (float) b
-                                     c: (float) c NS_DESIGNATED_INITIALIZER;
+                                     c: (float) c NS_DESIGNATED_INITIALIZER
+    MPS_AVAILABLE_STARTING_BUT_DEPRECATED(  "Please use MPSCNNNeuron initWithDevice:neuronDescriptor.",
+                                      macos(10.13, 10.14), ios(10.0, 12.0), tvos(10.0, 12.0));
+
 /*
  * Use initWithDevice:a:b:c instead
  */
@@ -642,7 +677,10 @@
 -(nonnull instancetype) initWithDevice: (nonnull id <MTLDevice>) device
                                      a: (float) a
                                      b: (float) b
-                                     c: (float) c NS_DESIGNATED_INITIALIZER;
+                                     c: (float) c NS_DESIGNATED_INITIALIZER
+    MPS_AVAILABLE_STARTING_BUT_DEPRECATED(  "Please use MPSCNNNeuron initWithDevice:neuronDescriptor.",
+                                      macos(10.13, 10.14), ios(10.0, 12.0), tvos(10.0, 12.0));
+
 /*
  * Use initWithDevice:a:b:c instead
  */
@@ -673,7 +711,10 @@
 -(nonnull instancetype) initWithDevice: (nonnull id <MTLDevice>) device
                                      a: (float) a
                                      b: (float) b
-                                     c: (float) c NS_DESIGNATED_INITIALIZER;
+                                     c: (float) c NS_DESIGNATED_INITIALIZER
+    MPS_AVAILABLE_STARTING_BUT_DEPRECATED(  "Please use MPSCNNNeuron initWithDevice:neuronDescriptor.",
+                                      macos(10.13, 10.14), ios(10.0, 12.0), tvos(10.0, 12.0));
+
 /*
  * Use initWithDevice:a:b:c instead
  */
diff -ruN /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSCNNNeuronType.h /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSCNNNeuronType.h
--- /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSCNNNeuronType.h	2018-06-14 00:57:17.000000000 -0400
+++ /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSCNNNeuronType.h	2018-06-29 12:41:23.000000000 -0400
@@ -19,7 +19,7 @@
 #endif
 {
     MPSCNNNeuronTypeNone            MPS_ENUM_AVAILABLE_STARTING(macos(10.13), ios(11.0), tvos(11.0)) MPS_SWIFT_NAME(none) = 0, ///< f(x) = x
-    MPSCNNNeuronTypeReLU            MPS_ENUM_AVAILABLE_STARTING(macos(10.13), ios(11.0), tvos(11.0)), ///< f(x) = x >= 0 ? x : a * x
+    MPSCNNNeuronTypeReLU            MPS_ENUM_AVAILABLE_STARTING(macos(10.13), ios(11.0), tvos(11.0)), ///< f(x) = x >= 0 ? x : a * x;  rectified linear unit
     MPSCNNNeuronTypeLinear          MPS_ENUM_AVAILABLE_STARTING(macos(10.13), ios(11.0), tvos(11.0)), ///< f(x) = a * x + b
     MPSCNNNeuronTypeSigmoid         MPS_ENUM_AVAILABLE_STARTING(macos(10.13), ios(11.0), tvos(11.0)), ///< f(x) = 1 / (1 + e^-x)
     MPSCNNNeuronTypeHardSigmoid     MPS_ENUM_AVAILABLE_STARTING(macos(10.13), ios(11.0), tvos(11.0)), ///< f(x) = clamp((x * a) + b, 0, 1)
@@ -27,9 +27,9 @@
     MPSCNNNeuronTypeAbsolute        MPS_ENUM_AVAILABLE_STARTING(macos(10.13), ios(11.0), tvos(11.0)), ///< f(x) = fabs(x)
     MPSCNNNeuronTypeSoftPlus        MPS_ENUM_AVAILABLE_STARTING(macos(10.13), ios(11.0), tvos(11.0)), ///< f(x) = a * log(1 + e^(b * x))
     MPSCNNNeuronTypeSoftSign        MPS_ENUM_AVAILABLE_STARTING(macos(10.13), ios(11.0), tvos(11.0)), ///< f(x) = x / (1 + abs(x))
-    MPSCNNNeuronTypeELU             MPS_ENUM_AVAILABLE_STARTING(macos(10.13), ios(11.0), tvos(11.0)), ///< f(x) = x >= 0 ? x : a * (exp(x) - 1)
-    MPSCNNNeuronTypePReLU           MPS_ENUM_AVAILABLE_STARTING(macos(10.13), ios(11.0), tvos(11.0)), ///< Same as ReLU except parameter a is per channel
-    MPSCNNNeuronTypeReLUN           MPS_ENUM_AVAILABLE_STARTING(macos(10.13), ios(11.0), tvos(11.0)), ///< f(x) = min((x >= 0 ? x : a * x), b)
+    MPSCNNNeuronTypeELU             MPS_ENUM_AVAILABLE_STARTING(macos(10.13), ios(11.0), tvos(11.0)), ///< f(x) = x >= 0 ? x : a * (exp(x) - 1); exponential linear unit
+    MPSCNNNeuronTypePReLU           MPS_ENUM_AVAILABLE_STARTING(macos(10.13), ios(11.0), tvos(11.0)), ///< Same as ReLU except parameter a is per channel; parameterized rectified linear unit
+    MPSCNNNeuronTypeReLUN           MPS_ENUM_AVAILABLE_STARTING(macos(10.13), ios(11.0), tvos(11.0)), ///< f(x) = min((x >= 0 ? x : a * x), b); clamped rectified liniear unit
     MPSCNNNeuronTypePower           MPS_ENUM_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), tvos(11.3)), ///< f(x) = (a * x + b) ^ c
     MPSCNNNeuronTypeExponential     MPS_ENUM_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), tvos(11.3)), ///< f(x) = c ^ (a * x + b)
     MPSCNNNeuronTypeLogarithm       MPS_ENUM_AVAILABLE_STARTING(macos(10.13.4), ios(11.3), tvos(11.3)), ///< f(x) = log_c(a * x + b)
diff -ruN /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSNNGraph.h /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSNNGraph.h
--- /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSNNGraph.h	2018-06-14 08:49:38.000000000 -0400
+++ /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSNNGraph.h	2018-06-29 12:41:23.000000000 -0400
@@ -43,7 +43,11 @@
  *              your NSCoder should conform to the <MPSDeviceProvider> protocol.
  *
  *              You may find it helpful to set MPSKernelOptionsVerbose on the graph when
- *              debugging.
+ *              debugging. To turn this on during MPSKernel initialization (including
+ *              MPSNNGraph initialization) set the MPS_LOG_INFO environment variable.
+ *              There is a lot of information about what optimizations are done to your
+ *              graph, including some information on why certain optimizations were not
+ *              made.
  */
 MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(11.0), tvos(11.0))
 @interface MPSNNGraph : MPSKernel <NSCopying, NSSecureCoding>
diff -ruN /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSNNGraphNodes.h /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSNNGraphNodes.h
--- /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSNNGraphNodes.h	2018-06-10 22:22:54.000000000 -0400
+++ /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSNNGraphNodes.h	2018-06-29 12:41:23.000000000 -0400
@@ -734,6 +734,11 @@
 MPS_CLASS_AVAILABLE_STARTING( macos(10.13), ios(11.0), tvos(11.0))
 @interface MPSCNNNeuronNode : MPSNNFilterNode
 
+/*! @abstract Create a neuron node of the appropriate type with a MPSNNNeuronDescriptor */
++(nonnull instancetype) nodeWithSource: (MPSNNImageNode* __nonnull) sourceNode
+                            descriptor: (MPSNNNeuronDescriptor * __nonnull) descriptor
+    MPS_AVAILABLE_STARTING(macos(10.14), ios(12.0), tvos(12.0));
+
 /*! @abstract filter parameter a */
 @property (nonatomic, readonly)  float a;
 
diff -ruN /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSNNOptimizers.h /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSNNOptimizers.h
--- /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSNNOptimizers.h	2018-06-10 22:22:54.000000000 -0400
+++ /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSNNOptimizers.h	2018-06-29 10:30:50.000000000 -0400
@@ -412,6 +412,44 @@
  *  @abstract   Encode an MPSNNOptimizerStochasticGradientDescent object to a command buffer to perform out of place update
  *
  *  @param      commandBuffer                              A valid MTLCommandBuffer to receive the encoded kernel.
+ *  @param      batchNormalizationState                    A valid MPSCNNBatchNormalizationState object which specifies the input state with gradients and original gamma/beta for this update.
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
+-(void) encodeToCommandBuffer: (__nonnull id<MTLCommandBuffer>) commandBuffer
+      batchNormalizationState: (MPSCNNBatchNormalizationState* __nonnull) batchNormalizationState
+         inputMomentumVectors: (nullable NSArray<MPSVector *>*) inputMomentumVectors
+                  resultState: (nonnull MPSCNNNormalizationGammaAndBetaState *) resultState
+MPS_SWIFT_NAME(encode(commandBuffer:batchNormalizationState:inputMomentumVectors:resultState:));
+
+/*!
+ *  @abstract   Encode an MPSNNOptimizerStochasticGradientDescent object to a command buffer to perform out of place update
+ *
+ *  @param      commandBuffer                              A valid MTLCommandBuffer to receive the encoded kernel.
  *  @param      batchNormalizationGradientState            A valid MPSCNNBatchNormalizationState object which specifies the input state with gradients for this update.
  *  @param      batchNormalizationSourceState              A valid MPSCNNBatchNormalizationState object which specifies the input state with original gamma/beta for this update.
  *  @param      inputMomentumVectors                       An array MPSVector object which specifies the gradient momentum vectors which will
@@ -593,6 +631,36 @@
  *  @abstract   Encode an MPSNNOptimizerRMSProp object to a command buffer to perform out of place update
  *
  *  @param      commandBuffer                              A valid MTLCommandBuffer to receive the encoded kernel.
+ *  @param      batchNormalizationState                    A valid MPSCNNBatchNormalizationState object which specifies the input state with gradients and original gamma/beta for this update.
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
+-(void) encodeToCommandBuffer: (__nonnull id<MTLCommandBuffer>) commandBuffer
+      batchNormalizationState: (MPSCNNBatchNormalizationState* __nonnull) batchNormalizationState
+     inputSumOfSquaresVectors: (nullable NSArray<MPSVector *>*) inputSumOfSquaresVectors
+                  resultState: (nonnull MPSCNNNormalizationGammaAndBetaState *) resultState
+MPS_SWIFT_NAME(encode(commandBuffer:batchNormalizationState:inputSumOfSquaresVectors:resultState:));
+
+/*!
+ *  @abstract   Encode an MPSNNOptimizerRMSProp object to a command buffer to perform out of place update
+ *
+ *  @param      commandBuffer                              A valid MTLCommandBuffer to receive the encoded kernel.
  *  @param      batchNormalizationGradientState            A valid MPSCNNBatchNormalizationState object which specifies the input state with gradients for this update.
  *  @param      batchNormalizationSourceState              A valid MPSCNNBatchNormalizationState object which specifies the input state with original gamma/beta for this update.
  *  @param      inputSumOfSquaresVectors                   An array MPSVector object which specifies the gradient sumOfSquares vectors which will
@@ -791,8 +859,38 @@
                   resultState: (nonnull MPSCNNConvolutionWeightsAndBiasesState *) resultState
 MPS_SWIFT_NAME(encode(commandBuffer:convolutionGradientState:convolutionSourceState:inputMomentumVectors:inputVelocityVectors:resultState:));
 
-
-
+/*!
+ *  @abstract   Encode an MPSNNOptimizerAdam object to a command buffer to perform out of place update
+ *
+ *  @param      commandBuffer                              A valid MTLCommandBuffer to receive the encoded kernel.
+ *  @param      batchNormalizationState                    A valid MPSCNNBatchNormalizationState object which specifies the input state with gradients and original gamma/beta for this update.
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
+-(void) encodeToCommandBuffer: (__nonnull id<MTLCommandBuffer>) commandBuffer
+      batchNormalizationState: (MPSCNNBatchNormalizationState* __nonnull) batchNormalizationState
+         inputMomentumVectors: (nullable NSArray<MPSVector *>*) inputMomentumVectors
+         inputVelocityVectors: (nullable NSArray<MPSVector *>*) inputVelocityVectors
+                  resultState: (nonnull MPSCNNNormalizationGammaAndBetaState *) resultState
+MPS_SWIFT_NAME(encode(commandBuffer:batchNormalizationState:inputMomentumVectors:inputVelocityVectors:resultState:));
 
 /*!
  *  @abstract   Encode an MPSNNOptimizerAdam object to a command buffer to perform out of place update

```