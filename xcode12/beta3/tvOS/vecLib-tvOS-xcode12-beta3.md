#vecLib.framework

``` diff
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Accelerate.framework/Frameworks/vecLib.framework/Headers/BNNS/bnns.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Accelerate.framework/Frameworks/vecLib.framework/Headers/BNNS/bnns.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Accelerate.framework/Frameworks/vecLib.framework/Headers/BNNS/bnns.h	2020-06-09 02:52:30.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Accelerate.framework/Frameworks/vecLib.framework/Headers/BNNS/bnns.h	2020-07-17 15:49:39.000000000 -0400
@@ -59,7 +59,7 @@
  */
 BNNSFilter BNNSFilterCreateLayerConvolution(const BNNSLayerParametersConvolution * layer_params,
                                             const BNNSFilterParameters * _Nullable filter_params)
-__API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0));
+__API_AVAILABLE(macos(11.0), ios(14.0), watchos(7.0), tvos(14.0));
 
 /*!
 
@@ -77,7 +77,7 @@
  */
 BNNSFilter BNNSFilterCreateLayerTransposedConvolution(const BNNSLayerParametersConvolution * layer_params,
                                                       const BNNSFilterParameters * _Nullable filter_params)
-__API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0));
+__API_AVAILABLE(macos(11.0), ios(14.0), watchos(7.0), tvos(14.0));
 
 /*!
 
@@ -95,7 +95,7 @@
  */
 BNNSFilter BNNSFilterCreateLayerFullyConnected(const BNNSLayerParametersFullyConnected * layer_params,
                                                const BNNSFilterParameters * _Nullable filter_params)
-__API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0));
+__API_AVAILABLE(macos(11.0), ios(14.0), watchos(7.0), tvos(14.0));
 
 /*!
 
@@ -113,7 +113,7 @@
  */
 BNNSFilter BNNSFilterCreateLayerPooling(const BNNSLayerParametersPooling * layer_params,
                                         const BNNSFilterParameters * _Nullable filter_params)
-__API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0));
+__API_AVAILABLE(macos(11.0), ios(14.0), watchos(7.0), tvos(14.0));
 
 /*!
 
@@ -131,7 +131,7 @@
  */
 BNNSFilter BNNSFilterCreateLayerActivation(const BNNSLayerParametersActivation * layer_params,
                                            const BNNSFilterParameters * _Nullable filter_params)
-__API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0));
+__API_AVAILABLE(macos(11.0), ios(14.0), watchos(7.0), tvos(14.0));
 
 /*!
 
@@ -148,7 +148,7 @@
  */
 BNNSFilter BNNSFilterCreateLayerLoss(const void * _Nonnull layer_params,
                                      const BNNSFilterParameters * _Nullable filter_params)
-__API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0));
+__API_AVAILABLE(macos(11.0), ios(14.0), watchos(7.0), tvos(14.0));
 
 /*!
 
@@ -167,7 +167,7 @@
 BNNSFilter BNNSFilterCreateLayerNormalization(BNNSFilterType normType,
                                               const BNNSLayerParametersNormalization * layer_params,
                                               const BNNSFilterParameters * _Nullable filter_params)
-__API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0));
+__API_AVAILABLE(macos(11.0), ios(14.0), watchos(7.0), tvos(14.0));
 
 /*!
 
@@ -184,7 +184,7 @@
  */
 BNNSFilter BNNSFilterCreateLayerArithmetic(const BNNSLayerParametersArithmetic * layer_params,
                                            const BNNSFilterParameters * _Nullable filter_params)
-__API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0));
+__API_AVAILABLE(macos(11.0), ios(14.0), watchos(7.0), tvos(14.0));
 
 /*!
 
@@ -201,7 +201,7 @@
  */
 BNNSFilter BNNSFilterCreateLayerPermute(const BNNSLayerParametersPermute * layer_params,
                                         const BNNSFilterParameters * _Nullable filter_params)
-__API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0));
+__API_AVAILABLE(macos(11.0), ios(14.0), watchos(7.0), tvos(14.0));
 
 /*
  @abstract Create a dropout filter
@@ -218,7 +218,7 @@
  */
 BNNSFilter BNNSFilterCreateLayerDropout(const BNNSLayerParametersDropout * layer_params,
                                         const BNNSFilterParameters * _Nullable filter_params)
-__API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0));
+__API_AVAILABLE(macos(11.0), ios(14.0), watchos(7.0), tvos(14.0));
 
 /*!
  @abstract Create a padding filter
@@ -236,7 +236,7 @@
 
 BNNSFilter _Nullable BNNSFilterCreateLayerPadding(const BNNSLayerParametersPadding * layer_params,
                                         const BNNSFilterParameters * _Nullable filter_params)
-__API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0));
+__API_AVAILABLE(macos(11.0), ios(14.0), watchos(7.0), tvos(14.0));
 
 /*! @abstract Create a layer representing a broadcast matrix multiplication
  *
@@ -250,7 +250,7 @@
  */
 BNNSFilter BNNSFilterCreateLayerBroadcastMatMul(const BNNSLayerParametersBroadcastMatMul *layer_params,
                                                 const BNNSFilterParameters  * _Nullable filter_params)
-__API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0));
+__API_AVAILABLE(macos(11.0), ios(14.0), watchos(7.0), tvos(14.0));
 
 /*! @abstract Creates a layer representing an arbitrary tensor contraction
  *
@@ -265,7 +265,7 @@
  */
 BNNSFilter BNNSFilterCreateLayerTensorContraction(const BNNSLayerParametersTensorContraction *layer_params,
                                                   const BNNSFilterParameters  * _Nullable filter_params)
-__API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0));
+__API_AVAILABLE(macos(11.0), ios(14.0), watchos(7.0), tvos(14.0));
 
 /*! @abstract Create a layer representing a Gram matrix calculation
  *
@@ -281,7 +281,7 @@
  */
 BNNSFilter BNNSFilterCreateLayerGram(const BNNSLayerParametersGram *layer_params,
                                      const BNNSFilterParameters  * _Nullable filter_params)
-__API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0));
+__API_AVAILABLE(macos(11.0), ios(14.0), watchos(7.0), tvos(14.0));
 
 /*! @abstract Create a layer representing a resizing in one or more dimensions
  *
@@ -295,7 +295,7 @@
 */
 BNNSFilter BNNSFilterCreateLayerResize(const BNNSLayerParametersResize *layer_params,
                                        const BNNSFilterParameters * _Nullable filter_params)
-__API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0));
+__API_AVAILABLE(macos(11.0), ios(14.0), watchos(7.0), tvos(14.0));
 
 /*! @abstract Create a multiheaded attention layer
  *
@@ -309,7 +309,7 @@
  */
 BNNSFilter BNNSFilterCreateLayerMultiheadAttention(const BNNSLayerParametersMultiheadAttention * layer_params,
                                                    const BNNSFilterParameters * _Nullable filter_params)
-__API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0));
+__API_AVAILABLE(macos(11.0), ios(14.0), watchos(7.0), tvos(14.0));
 
 /*! @abstract Create a reduction layer
  *
@@ -323,7 +323,7 @@
  */
 BNNSFilter BNNSFilterCreateLayerReduction(const BNNSLayerParametersReduction * layer_params,
                                           const BNNSFilterParameters * _Nullable filter_params)
-__API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0));
+__API_AVAILABLE(macos(11.0), ios(14.0), watchos(7.0), tvos(14.0));
 
 /*!
 
@@ -362,7 +362,7 @@
                                       const BNNSFilterType * filter_type,
                                       const void *_Nonnull *_Nonnull layer_params,
                                       const BNNSFilterParameters * _Nullable filter_params)
-__API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0));
+__API_AVAILABLE(macos(11.0), ios(14.0), watchos(7.0), tvos(14.0));
 
 #pragma mark - Inference
 
@@ -429,7 +429,7 @@
                                 const void * _Nonnull in, size_t in_stride,
                                 void * _Nonnull out, size_t out_stride,
                                 size_t * _Nullable indices, size_t idx_stride)
-__API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0));
+__API_AVAILABLE(macos(11.0), ios(14.0), watchos(7.0), tvos(14.0));
 
 /*!
 
@@ -446,7 +446,7 @@
                             const void * inA,
                             const void * inB,
                             void * out)
-__API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0));
+__API_AVAILABLE(macos(11.0), ios(14.0), watchos(7.0), tvos(14.0));
 
 /*!
 
@@ -476,7 +476,7 @@
                                  size_t inB_stride,
                                  void * out,
                                  size_t out_stride)
-__API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0));
+__API_AVAILABLE(macos(11.0), ios(14.0), watchos(7.0), tvos(14.0));
 
 /*!
 
@@ -517,7 +517,7 @@
                                       void * out,
                                       size_t out_stride,
                                       bool training)
-__API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0));
+__API_AVAILABLE(macos(11.0), ios(14.0), watchos(7.0), tvos(14.0));
 
 /*!
 
@@ -548,7 +548,7 @@
                               void * out,
                               size_t out_stride,
                               bool training)
-__API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0));
+__API_AVAILABLE(macos(11.0), ios(14.0), watchos(7.0), tvos(14.0));
 
 /*!
 
@@ -593,7 +593,7 @@
                                    const size_t * in_stride,
                                    void * out,
                                    size_t out_stride)
-__API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0));
+__API_AVAILABLE(macos(11.0), ios(14.0), watchos(7.0), tvos(14.0));
 
 
 /*! @abstract Applies a previously created multihead attention layer
@@ -645,7 +645,7 @@
                                 BNNSNDArrayDescriptor const* _Nullable add_to_attention,
                                 size_t * _Nullable backprop_cache_size, void * _Nullable backprop_cache,
                                 size_t * _Nullable workspace_size, void * _Nullable workspace)
-__API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0));
+__API_AVAILABLE(macos(11.0), ios(14.0), watchos(7.0), tvos(14.0));
 
 #pragma mark - Filter destruction
 
@@ -710,7 +710,7 @@
                       const BNNSNDArrayDescriptor *_Nonnull *_Nonnull gradients,
                       BNNSNDArrayDescriptor * _Nullable * _Nullable accumulators,
                       const BNNSFilterParameters * _Nullable filter_params)
-__API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0));
+__API_AVAILABLE(macos(11.0), ios(14.0), watchos(7.0), tvos(14.0));
 
 /*!
 
@@ -816,7 +816,7 @@
                                  size_t out_delta_stride,
                                  BNNSNDArrayDescriptor * _Nullable weights_delta,
                                  BNNSNDArrayDescriptor * _Nullable bias_delta)
-__API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0));
+__API_AVAILABLE(macos(11.0), ios(14.0), watchos(7.0), tvos(14.0));
 
 /*!
 
@@ -861,7 +861,7 @@
                                         BNNSNDArrayDescriptor * _Nullable bias_delta,
                                         const size_t * _Nullable indices,
                                         size_t idx_stride)
-__API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0));
+__API_AVAILABLE(macos(11.0), ios(14.0), watchos(7.0), tvos(14.0));
 
 /*!
 
@@ -969,7 +969,7 @@
                                          size_t out_delta_stride,
                                          BNNSNDArrayDescriptor * _Nullable weights_delta,
                                          BNNSNDArrayDescriptor * _Nullable bias_delta)
-__API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0));
+__API_AVAILABLE(macos(11.0), ios(14.0), watchos(7.0), tvos(14.0));
 
 /*!
 
@@ -1007,7 +1007,7 @@
                                               size_t out_delta_stride,
                                               BNNSNDArrayDescriptor * _Nullable beta_delta,
                                               BNNSNDArrayDescriptor * _Nullable gamma_delta)
-__API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0));
+__API_AVAILABLE(macos(11.0), ios(14.0), watchos(7.0), tvos(14.0));
 
 /*!
 
@@ -1056,7 +1056,7 @@
                                       BNNSNDArrayDescriptor * out_delta,
                                       size_t out_delta_stride,
                                       BNNSNDArrayDescriptor * _Nullable * _Nullable delta_parameters)
-__API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0));
+__API_AVAILABLE(macos(11.0), ios(14.0), watchos(7.0), tvos(14.0));
 
 /*!
 
@@ -1097,7 +1097,7 @@
                                            const size_t out_stride,
                                            BNNSNDArrayDescriptor * out_delta,
                                            const size_t out_delta_stride)
-__API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0));
+__API_AVAILABLE(macos(11.0), ios(14.0), watchos(7.0), tvos(14.0));
 
 /*!
 
@@ -1120,7 +1120,7 @@
                                         size_t in_delta_stride,
                                         const BNNSNDArrayDescriptor * out_delta,
                                         size_t out_delta_stride)
-__API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0));
+__API_AVAILABLE(macos(11.0), ios(14.0), watchos(7.0), tvos(14.0));
 
 /*!
 
@@ -1172,7 +1172,7 @@
                              void * out,
                              BNNSNDArrayDescriptor * _Nullable in_delta,
                              size_t in_delta_stride)
-__API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0));
+__API_AVAILABLE(macos(11.0), ios(14.0), watchos(7.0), tvos(14.0));
 
 /*!
 
@@ -1218,7 +1218,7 @@
                                      size_t weights_size,
                                      const BNNSNDArrayDescriptor * out_delta,
                                      size_t out_delta_stride)
-__API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0));
+__API_AVAILABLE(macos(11.0), ios(14.0), watchos(7.0), tvos(14.0));
 
 /*! @abstract Applies a previously created multihead attention layer backwards to obtain gradients
  *
@@ -1280,7 +1280,7 @@
                                         size_t backprop_cache_size, void * _Nullable backprop_cache,
                                         size_t * _Nullable workspace_size, void * _Nullable workspace
                                         )
-__API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0));
+__API_AVAILABLE(macos(11.0), ios(14.0), watchos(7.0), tvos(14.0));
 
 #pragma mark - Direct inference
 
@@ -1289,7 +1289,7 @@
  @return minimum bytes capacity of the training cache buffer
  */
 size_t BNNSComputeLSTMTrainingCacheCapacity(const BNNSLayerParametersLSTM * layer_params)
-__API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0));
+__API_AVAILABLE(macos(11.0), ios(14.0), watchos(7.0), tvos(14.0));
 
 /*!
 
@@ -1309,7 +1309,7 @@
                                             const BNNSFilterParameters * _Nullable filter_params,
                                             void * _Nullable training_cache_ptr,
                                             const size_t training_cache_capacity)
-__API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0));
+__API_AVAILABLE(macos(11.0), ios(14.0), watchos(7.0), tvos(14.0));
 
 /*!
 
@@ -1334,7 +1334,7 @@
                                    size_t batch_size,
                                    size_t in_stride,
                                    size_t out_stride)
-__API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0));
+__API_AVAILABLE(macos(11.0), ios(14.0), watchos(7.0), tvos(14.0));
 
 /*!
 
@@ -1349,7 +1349,7 @@
 int BNNSCopy(BNNSNDArrayDescriptor * dest,
              BNNSNDArrayDescriptor const * src,
              const BNNSFilterParameters * _Nullable filter_params)
-__API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0));
+__API_AVAILABLE(macos(11.0), ios(14.0), watchos(7.0), tvos(14.0));
 
 /*!
  * @abstract Directly apply a broadcast matrix multiplication layer.
@@ -1372,7 +1372,7 @@
                                     const BNNSNDArrayDescriptor * inputB,
                                     const BNNSNDArrayDescriptor * output,
                                     const BNNSFilterParameters * _Nullable filter_params)
-__API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0));
+__API_AVAILABLE(macos(11.0), ios(14.0), watchos(7.0), tvos(14.0));
 
 /*! @abstract Transposes a tensor by swapping two of its dimensions.
  *
@@ -1400,7 +1400,7 @@
                   const BNNSNDArrayDescriptor *src,
                   size_t axis0, size_t axis1,
                   const BNNSFilterParameters * _Nullable filter_params)
-__API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0));
+__API_AVAILABLE(macos(11.0), ios(14.0), watchos(7.0), tvos(14.0));
 
 /*!
   @abstract Apply Reduction on selected axis
@@ -1414,7 +1414,7 @@
 */
 int BNNSDirectApplyReduction(const BNNSLayerParametersReduction * layer_params,
                              const BNNSFilterParameters * _Nullable filter_params)
-__API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0));
+__API_AVAILABLE(macos(11.0), ios(14.0), watchos(7.0), tvos(14.0));
 
 /*!
  @abstract create and return a new tensor of bool type by comparing two input tensors
@@ -1430,7 +1430,7 @@
  @return the error code of the processing - error only if I/O tensor descriptors have invalid or mismatching information
  */
 int BNNSCompareTensor(const BNNSNDArrayDescriptor * in0, const BNNSNDArrayDescriptor * in1, BNNSRelationalOperator op, BNNSNDArrayDescriptor * out)
-__API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0));
+__API_AVAILABLE(macos(11.0), ios(14.0), watchos(7.0), tvos(14.0));
 
 /*!
  @abstract Returns top K values
@@ -1454,7 +1454,7 @@
                         BNNSNDArrayDescriptor *best_values, size_t best_values_batch_stride,
                         BNNSNDArrayDescriptor *best_indices, size_t best_indices_batch_stride,
                         const BNNSFilterParameters * _Nullable filter_params)
-__API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0));
+__API_AVAILABLE(macos(11.0), ios(14.0), watchos(7.0), tvos(14.0));
 
 /*!
  @abstract Given a tensor index for each member of a batch, returns a boolean vector indicating whether each index
@@ -1490,7 +1490,7 @@
                           const BNNSNDArrayDescriptor *test_indices, size_t test_indices_batch_stride,
                           BNNSNDArrayDescriptor *output, size_t output_batch_stride,
                           const BNNSFilterParameters * _Nullable filter_params)
-__API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0));
+__API_AVAILABLE(macos(11.0), ios(14.0), watchos(7.0), tvos(14.0));
 
 
 #pragma mark - Direct Apply Backward
@@ -1510,7 +1510,7 @@
                                      const BNNSFilterParameters * _Nullable filter_params,
                                      const void * _Nullable training_cache_ptr,
                                      const size_t training_cache_capacity)
-__API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0));
+__API_AVAILABLE(macos(11.0), ios(14.0), watchos(7.0), tvos(14.0));
 
 #pragma mark - Utility
 
@@ -1529,7 +1529,7 @@
           On failure, a BNNSNDArrayDescriptor with data member set to NULL.
  */
 BNNSNDArrayDescriptor BNNSGetPointer(BNNSFilter filter, BNNSPointerSpecifier target)
-__API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0));
+__API_AVAILABLE(macos(11.0), ios(14.0), watchos(7.0), tvos(14.0));
 
 #pragma mark - Deprecated Filter Creation Functions
 
@@ -1553,7 +1553,7 @@
                                             const BNNSImageStackDescriptor * out_desc,
                                             const BNNSConvolutionLayerParameters * layer_params,
                                             const BNNSFilterParameters * _Nullable filter_params)
-__API_DEPRECATED_WITH_REPLACEMENT("BNNSFilterCreateLayerConvolution", macos(10.12, 10.16), ios(10.0, 14.0), watchos(3.0, 7.0), tvos(10.0, 14.0));
+__API_DEPRECATED_WITH_REPLACEMENT("BNNSFilterCreateLayerConvolution", macos(10.12, 11.0), ios(10.0, 14.0), watchos(3.0, 7.0), tvos(10.0, 14.0));
 
 /*!
 
@@ -1575,7 +1575,7 @@
                                                const BNNSVectorDescriptor * out_desc,
                                                const BNNSFullyConnectedLayerParameters * layer_params,
                                                const BNNSFilterParameters * _Nullable filter_params)
-__API_DEPRECATED_WITH_REPLACEMENT("BNNSFilterCreateLayerFullyConnected", macos(10.12, 10.16), ios(10.0, 14.0), watchos(3.0, 7.0), tvos(10.0, 14.0));
+__API_DEPRECATED_WITH_REPLACEMENT("BNNSFilterCreateLayerFullyConnected", macos(10.12, 11.0), ios(10.0, 14.0), watchos(3.0, 7.0), tvos(10.0, 14.0));
 
 /*!
 
@@ -1597,7 +1597,7 @@
                                         const BNNSImageStackDescriptor * out_desc,
                                         const BNNSPoolingLayerParameters * layer_params,
                                         const BNNSFilterParameters * _Nullable filter_params)
-__API_DEPRECATED_WITH_REPLACEMENT("BNNSFilterCreateLayerPooling", macos(10.12, 10.16), ios(10.0, 14.0), watchos(3.0, 7.0), tvos(10.0, 14.0));
+__API_DEPRECATED_WITH_REPLACEMENT("BNNSFilterCreateLayerPooling", macos(10.12, 11.0), ios(10.0, 14.0), watchos(3.0, 7.0), tvos(10.0, 14.0));
 
 /*!
 
@@ -1618,7 +1618,7 @@
                                                  const BNNSVectorDescriptor * out_desc,
                                                  const BNNSActivation * activation,
                                                  const BNNSFilterParameters * _Nullable filter_params)
-__API_DEPRECATED_WITH_REPLACEMENT("BNNSFilterCreateLayerActivation", macos(10.13, 10.16), ios(11.0, 14.0), watchos(4.0, 7.0), tvos(11.0, 14.0));
+__API_DEPRECATED_WITH_REPLACEMENT("BNNSFilterCreateLayerActivation", macos(10.13, 11.0), ios(11.0, 14.0), watchos(4.0, 7.0), tvos(11.0, 14.0));
 
 #if !__has_include( <Availability.h> )
 #undef __API_AVAILABLE
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Accelerate.framework/Frameworks/vecLib.framework/Headers/BNNS/bnns_constants.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Accelerate.framework/Frameworks/vecLib.framework/Headers/BNNS/bnns_constants.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Accelerate.framework/Frameworks/vecLib.framework/Headers/BNNS/bnns_constants.h	2020-07-06 00:32:51.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Accelerate.framework/Frameworks/vecLib.framework/Headers/BNNS/bnns_constants.h	2020-07-17 21:43:01.000000000 -0400
@@ -89,29 +89,29 @@
   BNNSDataTypeFloat32          __API_AVAILABLE(macos(10.12), ios(10.0), watchos(3.0), tvos(10.0)) = BNNSDataTypeFloatBit | 32,
 
   BNNSDataTypeIntBit           __API_AVAILABLE(macos(10.12), ios(10.0), watchos(3.0), tvos(10.0)) = 0x20000,
-  BNNSDataTypeInt1             __API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0)) = BNNSDataTypeIntBit | 1,
-  BNNSDataTypeInt2             __API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0)) = BNNSDataTypeIntBit | 2,
-  BNNSDataTypeInt4             __API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0)) = BNNSDataTypeIntBit | 4,
+  BNNSDataTypeInt1             __API_AVAILABLE(macos(11.0), ios(14.0), watchos(7.0), tvos(14.0)) = BNNSDataTypeIntBit | 1,
+  BNNSDataTypeInt2             __API_AVAILABLE(macos(11.0), ios(14.0), watchos(7.0), tvos(14.0)) = BNNSDataTypeIntBit | 2,
+  BNNSDataTypeInt4             __API_AVAILABLE(macos(11.0), ios(14.0), watchos(7.0), tvos(14.0)) = BNNSDataTypeIntBit | 4,
   BNNSDataTypeInt8             __API_AVAILABLE(macos(10.12), ios(10.0), watchos(3.0), tvos(10.0)) = BNNSDataTypeIntBit | 8,
   BNNSDataTypeInt16            __API_AVAILABLE(macos(10.12), ios(10.0), watchos(3.0), tvos(10.0)) = BNNSDataTypeIntBit | 16,
   BNNSDataTypeInt32            __API_AVAILABLE(macos(10.12), ios(10.0), watchos(3.0), tvos(10.0)) = BNNSDataTypeIntBit | 32,
 
   BNNSDataTypeUIntBit          __API_AVAILABLE(macos(10.13), ios(11.0), watchos(4.0), tvos(11.0)) = 0x40000,
-  BNNSDataTypeUInt1            __API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0)) = BNNSDataTypeUIntBit | 1,
-  BNNSDataTypeUInt2            __API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0)) = BNNSDataTypeUIntBit | 2,
-  BNNSDataTypeUInt4            __API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0)) = BNNSDataTypeUIntBit | 4,
+  BNNSDataTypeUInt1            __API_AVAILABLE(macos(11.0), ios(14.0), watchos(7.0), tvos(14.0)) = BNNSDataTypeUIntBit | 1,
+  BNNSDataTypeUInt2            __API_AVAILABLE(macos(11.0), ios(14.0), watchos(7.0), tvos(14.0)) = BNNSDataTypeUIntBit | 2,
+  BNNSDataTypeUInt4            __API_AVAILABLE(macos(11.0), ios(14.0), watchos(7.0), tvos(14.0)) = BNNSDataTypeUIntBit | 4,
   BNNSDataTypeUInt8            __API_AVAILABLE(macos(10.13), ios(11.0), watchos(4.0), tvos(11.0)) = BNNSDataTypeUIntBit | 8,
   BNNSDataTypeUInt16           __API_AVAILABLE(macos(10.13), ios(11.0), watchos(4.0), tvos(11.0)) = BNNSDataTypeUIntBit | 16,
   BNNSDataTypeUInt32           __API_AVAILABLE(macos(10.13), ios(11.0), watchos(4.0), tvos(11.0)) = BNNSDataTypeUIntBit | 32,
 
   BNNSDataTypeIndexedBit       __API_AVAILABLE(macos(10.12), ios(10.0), watchos(3.0), tvos(10.0)) = 0x80000,
-  BNNSDataTypeIndexed1         __API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0)) = BNNSDataTypeIndexedBit | 1,
-  BNNSDataTypeIndexed2         __API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0)) = BNNSDataTypeIndexedBit | 2,
-  BNNSDataTypeIndexed4         __API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0)) = BNNSDataTypeIndexedBit | 4,
+  BNNSDataTypeIndexed1         __API_AVAILABLE(macos(11.0), ios(14.0), watchos(7.0), tvos(14.0)) = BNNSDataTypeIndexedBit | 1,
+  BNNSDataTypeIndexed2         __API_AVAILABLE(macos(11.0), ios(14.0), watchos(7.0), tvos(14.0)) = BNNSDataTypeIndexedBit | 2,
+  BNNSDataTypeIndexed4         __API_AVAILABLE(macos(11.0), ios(14.0), watchos(7.0), tvos(14.0)) = BNNSDataTypeIndexedBit | 4,
   BNNSDataTypeIndexed8         __API_AVAILABLE(macos(10.12), ios(10.0), watchos(3.0), tvos(10.0)) = BNNSDataTypeIndexedBit | 8,
 
-  BNNSDataTypeMiscellaneousBit __API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0)) = 0x100000,
-  BNNSDataTypeBoolean          __API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0)) = BNNSDataTypeMiscellaneousBit | 8,
+  BNNSDataTypeMiscellaneousBit __API_AVAILABLE(macos(11.0), ios(14.0), watchos(7.0), tvos(14.0)) = 0x100000,
+  BNNSDataTypeBoolean          __API_AVAILABLE(macos(11.0), ios(14.0), watchos(7.0), tvos(14.0)) = BNNSDataTypeMiscellaneousBit | 8,
 );
 
 /*!
@@ -141,12 +141,12 @@
 BNNS_ENUM(BNNSPoolingFunction, uint32_t,
 
   BNNSPoolingFunctionMax                        __API_AVAILABLE(macos(10.12), ios(10.0), watchos(3.0), tvos(10.0)) = 0,
-  BNNSPoolingFunctionAverageCountIncludePadding __API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0)) = 1,
-  BNNSPoolingFunctionAverageCountExcludePadding __API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0)) = 2,
-  BNNSPoolingFunctionUnMax                      __API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0)) = 3,
-  BNNSPoolingFunctionL2Norm                     __API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0)) = 4,
+  BNNSPoolingFunctionAverageCountIncludePadding __API_AVAILABLE(macos(11.0), ios(14.0), watchos(7.0), tvos(14.0)) = 1,
+  BNNSPoolingFunctionAverageCountExcludePadding __API_AVAILABLE(macos(11.0), ios(14.0), watchos(7.0), tvos(14.0)) = 2,
+  BNNSPoolingFunctionUnMax                      __API_AVAILABLE(macos(11.0), ios(14.0), watchos(7.0), tvos(14.0)) = 3,
+  BNNSPoolingFunctionL2Norm                     __API_AVAILABLE(macos(11.0), ios(14.0), watchos(7.0), tvos(14.0)) = 4,
 
-  BNNSPoolingFunctionAverage  __API_DEPRECATED_WITH_REPLACEMENT("BNNSPoolingFunctionAverageCountIncludePadding", macos(10.12, 10.16), ios(10.0, 14.0), watchos(3.0, 7.0), tvos(10.0, 14.0)) = BNNSPoolingFunctionAverageCountIncludePadding,
+  BNNSPoolingFunctionAverage  __API_DEPRECATED_WITH_REPLACEMENT("BNNSPoolingFunctionAverageCountIncludePadding", macos(10.12, 11.0), ios(10.0, 14.0), watchos(3.0, 7.0), tvos(10.0, 14.0)) = BNNSPoolingFunctionAverageCountIncludePadding,
 
 );
 
@@ -274,25 +274,25 @@
   BNNSActivationFunctionIntegerLinearSaturate            __API_AVAILABLE(macos(10.13), ios(11.0), watchos(4.0), tvos(11.0)) =  9,
   BNNSActivationFunctionIntegerLinearSaturatePerChannel  __API_AVAILABLE(macos(10.13), ios(11.0), watchos(4.0), tvos(11.0)) = 10,
   BNNSActivationFunctionSoftmax                          __API_AVAILABLE(macos(10.13), ios(11.0), watchos(4.0), tvos(11.0)) = 11,
-  BNNSActivationFunctionGELUApproximation                __API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0)) = 12,
-  BNNSActivationFunctionGumbel                           __API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0)) = 13,
-  BNNSActivationFunctionGumbelMax                        __API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0)) = 14,
-  BNNSActivationFunctionHardSigmoid                      __API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0)) = 15,
-  BNNSActivationFunctionSoftplus                         __API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0)) = 16,
-  BNNSActivationFunctionSoftsign                         __API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0)) = 17,
-  BNNSActivationFunctionELU                              __API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0)) = 18,
-  BNNSActivationFunctionClampedLeakyRectifiedLinear      __API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0)) = 19,
-  BNNSActivationFunctionLinearWithBias                   __API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0)) = 20,
-  BNNSActivationFunctionLogSoftmax                       __API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0)) = 21,
-  BNNSActivationFunctionLogSigmoid                       __API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0)) = 22,
-  BNNSActivationFunctionSELU                             __API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0)) = 23,
-  BNNSActivationFunctionCELU                             __API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0)) = 24,
-  BNNSActivationFunctionHardShrink                       __API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0)) = 25,
-  BNNSActivationFunctionSoftShrink                       __API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0)) = 26,
-  BNNSActivationFunctionTanhShrink                       __API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0)) = 27,
-  BNNSActivationFunctionThreshold                        __API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0)) = 28,
-  BNNSActivationFunctionPReLUPerChannel                  __API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0)) = 29,
-  BNNSActivationFunctionGELUApproximation2               __API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0)) = 30,
+  BNNSActivationFunctionGELUApproximation                __API_AVAILABLE(macos(11.0), ios(14.0), watchos(7.0), tvos(14.0)) = 12,
+  BNNSActivationFunctionGumbel                           __API_AVAILABLE(macos(11.0), ios(14.0), watchos(7.0), tvos(14.0)) = 13,
+  BNNSActivationFunctionGumbelMax                        __API_AVAILABLE(macos(11.0), ios(14.0), watchos(7.0), tvos(14.0)) = 14,
+  BNNSActivationFunctionHardSigmoid                      __API_AVAILABLE(macos(11.0), ios(14.0), watchos(7.0), tvos(14.0)) = 15,
+  BNNSActivationFunctionSoftplus                         __API_AVAILABLE(macos(11.0), ios(14.0), watchos(7.0), tvos(14.0)) = 16,
+  BNNSActivationFunctionSoftsign                         __API_AVAILABLE(macos(11.0), ios(14.0), watchos(7.0), tvos(14.0)) = 17,
+  BNNSActivationFunctionELU                              __API_AVAILABLE(macos(11.0), ios(14.0), watchos(7.0), tvos(14.0)) = 18,
+  BNNSActivationFunctionClampedLeakyRectifiedLinear      __API_AVAILABLE(macos(11.0), ios(14.0), watchos(7.0), tvos(14.0)) = 19,
+  BNNSActivationFunctionLinearWithBias                   __API_AVAILABLE(macos(11.0), ios(14.0), watchos(7.0), tvos(14.0)) = 20,
+  BNNSActivationFunctionLogSoftmax                       __API_AVAILABLE(macos(11.0), ios(14.0), watchos(7.0), tvos(14.0)) = 21,
+  BNNSActivationFunctionLogSigmoid                       __API_AVAILABLE(macos(11.0), ios(14.0), watchos(7.0), tvos(14.0)) = 22,
+  BNNSActivationFunctionSELU                             __API_AVAILABLE(macos(11.0), ios(14.0), watchos(7.0), tvos(14.0)) = 23,
+  BNNSActivationFunctionCELU                             __API_AVAILABLE(macos(11.0), ios(14.0), watchos(7.0), tvos(14.0)) = 24,
+  BNNSActivationFunctionHardShrink                       __API_AVAILABLE(macos(11.0), ios(14.0), watchos(7.0), tvos(14.0)) = 25,
+  BNNSActivationFunctionSoftShrink                       __API_AVAILABLE(macos(11.0), ios(14.0), watchos(7.0), tvos(14.0)) = 26,
+  BNNSActivationFunctionTanhShrink                       __API_AVAILABLE(macos(11.0), ios(14.0), watchos(7.0), tvos(14.0)) = 27,
+  BNNSActivationFunctionThreshold                        __API_AVAILABLE(macos(11.0), ios(14.0), watchos(7.0), tvos(14.0)) = 28,
+  BNNSActivationFunctionPReLUPerChannel                  __API_AVAILABLE(macos(11.0), ios(14.0), watchos(7.0), tvos(14.0)) = 29,
+  BNNSActivationFunctionGELUApproximation2               __API_AVAILABLE(macos(11.0), ios(14.0), watchos(7.0), tvos(14.0)) = 30,
 
 );
 
@@ -451,16 +451,16 @@
  */
 BNNS_ENUM(BNNSLossFunction, uint32_t,
 
-          BNNSLossFunctionSoftmaxCrossEntropy      __API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0)) =  1,
-          BNNSLossFunctionSigmoidCrossEntropy      __API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0)) =  2,
-          BNNSLossFunctionMeanSquareError          __API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0)) =  3,
-          BNNSLossFunctionHuber                    __API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0)) =  4,
-          BNNSLossFunctionYolo                     __API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0)) =  5,
-          BNNSLossFunctionLog                      __API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0)) =  6,
-          BNNSLossFunctionCosineDistance           __API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0)) =  7,
-          BNNSLossFunctionHinge                    __API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0)) =  8,
-          BNNSLossFunctionMeanAbsoluteError        __API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0)) =  9,
-          BNNSLossFunctionCategoricalCrossEntropy  __API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0)) = 10,
+          BNNSLossFunctionSoftmaxCrossEntropy      __API_AVAILABLE(macos(11.0), ios(14.0), watchos(7.0), tvos(14.0)) =  1,
+          BNNSLossFunctionSigmoidCrossEntropy      __API_AVAILABLE(macos(11.0), ios(14.0), watchos(7.0), tvos(14.0)) =  2,
+          BNNSLossFunctionMeanSquareError          __API_AVAILABLE(macos(11.0), ios(14.0), watchos(7.0), tvos(14.0)) =  3,
+          BNNSLossFunctionHuber                    __API_AVAILABLE(macos(11.0), ios(14.0), watchos(7.0), tvos(14.0)) =  4,
+          BNNSLossFunctionYolo                     __API_AVAILABLE(macos(11.0), ios(14.0), watchos(7.0), tvos(14.0)) =  5,
+          BNNSLossFunctionLog                      __API_AVAILABLE(macos(11.0), ios(14.0), watchos(7.0), tvos(14.0)) =  6,
+          BNNSLossFunctionCosineDistance           __API_AVAILABLE(macos(11.0), ios(14.0), watchos(7.0), tvos(14.0)) =  7,
+          BNNSLossFunctionHinge                    __API_AVAILABLE(macos(11.0), ios(14.0), watchos(7.0), tvos(14.0)) =  8,
+          BNNSLossFunctionMeanAbsoluteError        __API_AVAILABLE(macos(11.0), ios(14.0), watchos(7.0), tvos(14.0)) =  9,
+          BNNSLossFunctionCategoricalCrossEntropy  __API_AVAILABLE(macos(11.0), ios(14.0), watchos(7.0), tvos(14.0)) = 10,
           );
 
 /*!
@@ -487,11 +487,11 @@
  */
 BNNS_ENUM(BNNSLossReductionFunction, uint32_t,
 
-          BNNSLossReductionNone               __API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0)) = 0,
-          BNNSLossReductionSum                __API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0)) = 1,
-          BNNSLossReductionWeightedMean       __API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0)) = 2,
-          BNNSLossReductionMean               __API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0)) = 3,
-          BNNSLossReductionNonZeroWeightMean  __API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0)) = 4,
+          BNNSLossReductionNone               __API_AVAILABLE(macos(11.0), ios(14.0), watchos(7.0), tvos(14.0)) = 0,
+          BNNSLossReductionSum                __API_AVAILABLE(macos(11.0), ios(14.0), watchos(7.0), tvos(14.0)) = 1,
+          BNNSLossReductionWeightedMean       __API_AVAILABLE(macos(11.0), ios(14.0), watchos(7.0), tvos(14.0)) = 2,
+          BNNSLossReductionMean               __API_AVAILABLE(macos(11.0), ios(14.0), watchos(7.0), tvos(14.0)) = 3,
+          BNNSLossReductionNonZeroWeightMean  __API_AVAILABLE(macos(11.0), ios(14.0), watchos(7.0), tvos(14.0)) = 4,
           );
 
 /*!
@@ -674,34 +674,34 @@
  */
 BNNS_ENUM(BNNSArithmeticFunction, uint32_t,
 
-          BNNSArithmeticAdd                   __API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0)) =  0,
-          BNNSArithmeticSubtract              __API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0)) =  1,
-          BNNSArithmeticMultiply              __API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0)) =  2,
-          BNNSArithmeticDivide                __API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0)) =  3,
-          BNNSArithmeticSquareRoot            __API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0)) =  4,
-          BNNSArithmeticReciprocalSquareRoot  __API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0)) =  5,
-          BNNSArithmeticCeil                  __API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0)) =  6,
-          BNNSArithmeticFloor                 __API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0)) =  7,
-          BNNSArithmeticRound                 __API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0)) =  8,
-          BNNSArithmeticSin                   __API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0)) =  9,
-          BNNSArithmeticCos                   __API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0)) = 10,
-          BNNSArithmeticTan                   __API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0)) = 11,
-          BNNSArithmeticAsin                  __API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0)) = 12,
-          BNNSArithmeticAcos                  __API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0)) = 13,
-          BNNSArithmeticAtan                  __API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0)) = 14,
-          BNNSArithmeticSinh                  __API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0)) = 15,
-          BNNSArithmeticCosh                  __API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0)) = 16,
-          BNNSArithmeticTanh                  __API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0)) = 17,
-          BNNSArithmeticAsinh                 __API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0)) = 18,
-          BNNSArithmeticAcosh                 __API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0)) = 19,
-          BNNSArithmeticAtanh                 __API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0)) = 20,
-          BNNSArithmeticPow                   __API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0)) = 21,
-          BNNSArithmeticExp                   __API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0)) = 22,
-          BNNSArithmeticExp2                  __API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0)) = 23,
-          BNNSArithmeticLog                   __API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0)) = 24,
-          BNNSArithmeticLog2                  __API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0)) = 25,
-          BNNSArithmeticMultiplyNoNaN         __API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0)) = 26,
-          BNNSArithmeticDivideNoNaN           __API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0)) = 27,
+          BNNSArithmeticAdd                   __API_AVAILABLE(macos(11.0), ios(14.0), watchos(7.0), tvos(14.0)) =  0,
+          BNNSArithmeticSubtract              __API_AVAILABLE(macos(11.0), ios(14.0), watchos(7.0), tvos(14.0)) =  1,
+          BNNSArithmeticMultiply              __API_AVAILABLE(macos(11.0), ios(14.0), watchos(7.0), tvos(14.0)) =  2,
+          BNNSArithmeticDivide                __API_AVAILABLE(macos(11.0), ios(14.0), watchos(7.0), tvos(14.0)) =  3,
+          BNNSArithmeticSquareRoot            __API_AVAILABLE(macos(11.0), ios(14.0), watchos(7.0), tvos(14.0)) =  4,
+          BNNSArithmeticReciprocalSquareRoot  __API_AVAILABLE(macos(11.0), ios(14.0), watchos(7.0), tvos(14.0)) =  5,
+          BNNSArithmeticCeil                  __API_AVAILABLE(macos(11.0), ios(14.0), watchos(7.0), tvos(14.0)) =  6,
+          BNNSArithmeticFloor                 __API_AVAILABLE(macos(11.0), ios(14.0), watchos(7.0), tvos(14.0)) =  7,
+          BNNSArithmeticRound                 __API_AVAILABLE(macos(11.0), ios(14.0), watchos(7.0), tvos(14.0)) =  8,
+          BNNSArithmeticSin                   __API_AVAILABLE(macos(11.0), ios(14.0), watchos(7.0), tvos(14.0)) =  9,
+          BNNSArithmeticCos                   __API_AVAILABLE(macos(11.0), ios(14.0), watchos(7.0), tvos(14.0)) = 10,
+          BNNSArithmeticTan                   __API_AVAILABLE(macos(11.0), ios(14.0), watchos(7.0), tvos(14.0)) = 11,
+          BNNSArithmeticAsin                  __API_AVAILABLE(macos(11.0), ios(14.0), watchos(7.0), tvos(14.0)) = 12,
+          BNNSArithmeticAcos                  __API_AVAILABLE(macos(11.0), ios(14.0), watchos(7.0), tvos(14.0)) = 13,
+          BNNSArithmeticAtan                  __API_AVAILABLE(macos(11.0), ios(14.0), watchos(7.0), tvos(14.0)) = 14,
+          BNNSArithmeticSinh                  __API_AVAILABLE(macos(11.0), ios(14.0), watchos(7.0), tvos(14.0)) = 15,
+          BNNSArithmeticCosh                  __API_AVAILABLE(macos(11.0), ios(14.0), watchos(7.0), tvos(14.0)) = 16,
+          BNNSArithmeticTanh                  __API_AVAILABLE(macos(11.0), ios(14.0), watchos(7.0), tvos(14.0)) = 17,
+          BNNSArithmeticAsinh                 __API_AVAILABLE(macos(11.0), ios(14.0), watchos(7.0), tvos(14.0)) = 18,
+          BNNSArithmeticAcosh                 __API_AVAILABLE(macos(11.0), ios(14.0), watchos(7.0), tvos(14.0)) = 19,
+          BNNSArithmeticAtanh                 __API_AVAILABLE(macos(11.0), ios(14.0), watchos(7.0), tvos(14.0)) = 20,
+          BNNSArithmeticPow                   __API_AVAILABLE(macos(11.0), ios(14.0), watchos(7.0), tvos(14.0)) = 21,
+          BNNSArithmeticExp                   __API_AVAILABLE(macos(11.0), ios(14.0), watchos(7.0), tvos(14.0)) = 22,
+          BNNSArithmeticExp2                  __API_AVAILABLE(macos(11.0), ios(14.0), watchos(7.0), tvos(14.0)) = 23,
+          BNNSArithmeticLog                   __API_AVAILABLE(macos(11.0), ios(14.0), watchos(7.0), tvos(14.0)) = 24,
+          BNNSArithmeticLog2                  __API_AVAILABLE(macos(11.0), ios(14.0), watchos(7.0), tvos(14.0)) = 25,
+          BNNSArithmeticMultiplyNoNaN         __API_AVAILABLE(macos(11.0), ios(14.0), watchos(7.0), tvos(14.0)) = 26,
+          BNNSArithmeticDivideNoNaN           __API_AVAILABLE(macos(11.0), ios(14.0), watchos(7.0), tvos(14.0)) = 27,
           );
 
 /*!
@@ -724,9 +724,9 @@
  */
 BNNS_ENUM(BNNSDescriptorType, uint32_t,
 
-          BNNSConstant   __API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0)) = 0,
-          BNNSSample     __API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0)) = 1,
-          BNNSParameter  __API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0)) = 2
+          BNNSConstant   __API_AVAILABLE(macos(11.0), ios(14.0), watchos(7.0), tvos(14.0)) = 0,
+          BNNSSample     __API_AVAILABLE(macos(11.0), ios(14.0), watchos(7.0), tvos(14.0)) = 1,
+          BNNSParameter  __API_AVAILABLE(macos(11.0), ios(14.0), watchos(7.0), tvos(14.0)) = 2
           );
 
 /*!
@@ -745,9 +745,9 @@
  */
 BNNS_ENUM(BNNSOptimizerFunction, uint32_t,
 
-          BNNSOptimizerFunctionSGDMomentum  __API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0)) = 1,
-          BNNSOptimizerFunctionAdam         __API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0)) = 2,
-          BNNSOptimizerFunctionRMSProp      __API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0)) = 3,
+          BNNSOptimizerFunctionSGDMomentum  __API_AVAILABLE(macos(11.0), ios(14.0), watchos(7.0), tvos(14.0)) = 1,
+          BNNSOptimizerFunctionAdam         __API_AVAILABLE(macos(11.0), ios(14.0), watchos(7.0), tvos(14.0)) = 2,
+          BNNSOptimizerFunctionRMSProp      __API_AVAILABLE(macos(11.0), ios(14.0), watchos(7.0), tvos(14.0)) = 3,
           );
 
 /*!
@@ -766,9 +766,9 @@
  */
 BNNS_ENUM(BNNSOptimizerRegularizationFunction, uint32_t,
 
-          BNNSOptimizerRegularizationNone  __API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0)) = 0,
-          BNNSOptimizerRegularizationL1    __API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0)) = 1,
-          BNNSOptimizerRegularizationL2    __API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0)) = 2,
+          BNNSOptimizerRegularizationNone  __API_AVAILABLE(macos(11.0), ios(14.0), watchos(7.0), tvos(14.0)) = 0,
+          BNNSOptimizerRegularizationL1    __API_AVAILABLE(macos(11.0), ios(14.0), watchos(7.0), tvos(14.0)) = 1,
+          BNNSOptimizerRegularizationL2    __API_AVAILABLE(macos(11.0), ios(14.0), watchos(7.0), tvos(14.0)) = 2,
 
           );
 
@@ -796,9 +796,9 @@
  */
 BNNS_ENUM(BNNSOptimizerSGDMomentumVariant, uint32_t,
 
-          BNNSSGDMomentumVariant0  __API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0)) = 0,
-          BNNSSGDMomentumVariant1  __API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0)) = 1,
-          BNNSSGDMomentumVariant2  __API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0)) = 2,
+          BNNSSGDMomentumVariant0  __API_AVAILABLE(macos(11.0), ios(14.0), watchos(7.0), tvos(14.0)) = 0,
+          BNNSSGDMomentumVariant1  __API_AVAILABLE(macos(11.0), ios(14.0), watchos(7.0), tvos(14.0)) = 1,
+          BNNSSGDMomentumVariant2  __API_AVAILABLE(macos(11.0), ios(14.0), watchos(7.0), tvos(14.0)) = 2,
 
           );
 
@@ -826,12 +826,12 @@
  */
 BNNS_ENUM(BNNSFilterType, uint32_t,
 
-          BNNSConvolution     __API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0)) = 0,
-          BNNSFullyConnected  __API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0)) = 1,
-          BNNSBatchNorm       __API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0)) = 2,
-          BNNSInstanceNorm    __API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0)) = 3,
-          BNNSLayerNorm       __API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0)) = 4,
-          BNNSGroupNorm       __API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0)) = 5,
+          BNNSConvolution     __API_AVAILABLE(macos(11.0), ios(14.0), watchos(7.0), tvos(14.0)) = 0,
+          BNNSFullyConnected  __API_AVAILABLE(macos(11.0), ios(14.0), watchos(7.0), tvos(14.0)) = 1,
+          BNNSBatchNorm       __API_AVAILABLE(macos(11.0), ios(14.0), watchos(7.0), tvos(14.0)) = 2,
+          BNNSInstanceNorm    __API_AVAILABLE(macos(11.0), ios(14.0), watchos(7.0), tvos(14.0)) = 3,
+          BNNSLayerNorm       __API_AVAILABLE(macos(11.0), ios(14.0), watchos(7.0), tvos(14.0)) = 4,
+          BNNSGroupNorm       __API_AVAILABLE(macos(11.0), ios(14.0), watchos(7.0), tvos(14.0)) = 5,
           );
 
 /*!
@@ -886,22 +886,22 @@
  */
 BNNS_ENUM(BNNSReduceFunction, uint32_t,
 
-          BNNSReduceFunctionMax          __API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0)) = 0,
-          BNNSReduceFunctionMin          __API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0)) = 1,
-          BNNSReduceFunctionArgMax       __API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0)) = 2,
-          BNNSReduceFunctionArgMin       __API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0)) = 3,
-          BNNSReduceFunctionMean         __API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0)) = 4,
-          BNNSReduceFunctionMeanNonZero  __API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0)) = 5,
-          BNNSReduceFunctionSum          __API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0)) = 6,
-          BNNSReduceFunctionSumSquare    __API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0)) = 7,
-          BNNSReduceFunctionSumLog       __API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0)) = 8,
-          BNNSReduceFunctionL1Norm       __API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0)) = 9,
-          BNNSReduceFunctionLogicalOr    __API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0)) = 10,
-          BNNSReduceFunctionLogicalAnd   __API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0)) = 11,
+          BNNSReduceFunctionMax          __API_AVAILABLE(macos(11.0), ios(14.0), watchos(7.0), tvos(14.0)) = 0,
+          BNNSReduceFunctionMin          __API_AVAILABLE(macos(11.0), ios(14.0), watchos(7.0), tvos(14.0)) = 1,
+          BNNSReduceFunctionArgMax       __API_AVAILABLE(macos(11.0), ios(14.0), watchos(7.0), tvos(14.0)) = 2,
+          BNNSReduceFunctionArgMin       __API_AVAILABLE(macos(11.0), ios(14.0), watchos(7.0), tvos(14.0)) = 3,
+          BNNSReduceFunctionMean         __API_AVAILABLE(macos(11.0), ios(14.0), watchos(7.0), tvos(14.0)) = 4,
+          BNNSReduceFunctionMeanNonZero  __API_AVAILABLE(macos(11.0), ios(14.0), watchos(7.0), tvos(14.0)) = 5,
+          BNNSReduceFunctionSum          __API_AVAILABLE(macos(11.0), ios(14.0), watchos(7.0), tvos(14.0)) = 6,
+          BNNSReduceFunctionSumSquare    __API_AVAILABLE(macos(11.0), ios(14.0), watchos(7.0), tvos(14.0)) = 7,
+          BNNSReduceFunctionSumLog       __API_AVAILABLE(macos(11.0), ios(14.0), watchos(7.0), tvos(14.0)) = 8,
+          BNNSReduceFunctionL1Norm       __API_AVAILABLE(macos(11.0), ios(14.0), watchos(7.0), tvos(14.0)) = 9,
+          BNNSReduceFunctionLogicalOr    __API_AVAILABLE(macos(11.0), ios(14.0), watchos(7.0), tvos(14.0)) = 10,
+          BNNSReduceFunctionLogicalAnd   __API_AVAILABLE(macos(11.0), ios(14.0), watchos(7.0), tvos(14.0)) = 11,
 
           // Friendly aliases
-          BNNSReduceFunctionAny           __API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0)) = BNNSReduceFunctionLogicalOr,
-          BNNSReduceFunctionAll           __API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0)) = BNNSReduceFunctionLogicalAnd,
+          BNNSReduceFunctionAny           __API_AVAILABLE(macos(11.0), ios(14.0), watchos(7.0), tvos(14.0)) = BNNSReduceFunctionLogicalOr,
+          BNNSReduceFunctionAll           __API_AVAILABLE(macos(11.0), ios(14.0), watchos(7.0), tvos(14.0)) = BNNSReduceFunctionLogicalAnd,
           );
 
 /*!
@@ -911,8 +911,8 @@
  */
 BNNS_ENUM(BNNSLayerFlags, uint32_t,
 
-          BNNSLayerFlagsLSTMBidirectional       __API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0)) = 0x0001,
-          BNNSLayerFlagsLSTMDefaultActivations  __API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0)) = 0x0002,
+          BNNSLayerFlagsLSTMBidirectional       __API_AVAILABLE(macos(11.0), ios(14.0), watchos(7.0), tvos(14.0)) = 0x0001,
+          BNNSLayerFlagsLSTMDefaultActivations  __API_AVAILABLE(macos(11.0), ios(14.0), watchos(7.0), tvos(14.0)) = 0x0002,
           );
 
 /*!
@@ -1127,44 +1127,44 @@
 BNNS_ENUM(BNNSDataLayout, uint32_t,
 
   // 1-dimensional layouts (are identical and only included for ease of use and consistent numbering)
-  BNNSDataLayoutVector                         __API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0)) = 0x10000,
-  BNNSDataLayout1DLastMajor                    __API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0)) = 0x18000,
-  BNNSDataLayout1DFirstMajor                   __API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0)) = 0x18001,
+  BNNSDataLayoutVector                         __API_AVAILABLE(macos(11.0), ios(14.0), watchos(7.0), tvos(14.0)) = 0x10000,
+  BNNSDataLayout1DLastMajor                    __API_AVAILABLE(macos(11.0), ios(14.0), watchos(7.0), tvos(14.0)) = 0x18000,
+  BNNSDataLayout1DFirstMajor                   __API_AVAILABLE(macos(11.0), ios(14.0), watchos(7.0), tvos(14.0)) = 0x18001,
 
   // 2-dimensional layouts
-  BNNSDataLayoutRowMajorMatrix                 __API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0)) = 0x20000,
-  BNNSDataLayoutColumnMajorMatrix              __API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0)) = 0x20001,
-  BNNSDataLayout2DLastMajor                    __API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0)) = 0x28000,
-  BNNSDataLayout2DFirstMajor                   __API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0)) = 0x28001,
+  BNNSDataLayoutRowMajorMatrix                 __API_AVAILABLE(macos(11.0), ios(14.0), watchos(7.0), tvos(14.0)) = 0x20000,
+  BNNSDataLayoutColumnMajorMatrix              __API_AVAILABLE(macos(11.0), ios(14.0), watchos(7.0), tvos(14.0)) = 0x20001,
+  BNNSDataLayout2DLastMajor                    __API_AVAILABLE(macos(11.0), ios(14.0), watchos(7.0), tvos(14.0)) = 0x28000,
+  BNNSDataLayout2DFirstMajor                   __API_AVAILABLE(macos(11.0), ios(14.0), watchos(7.0), tvos(14.0)) = 0x28001,
 
   // 3-dimensional layouts
   BNNSDataLayoutImageCHW                       __API_AVAILABLE(macos(10.15), ios(13.0), watchos(6.0), tvos(13.0)) = 0x30000,
-  BNNSDataLayout3DLastMajor                    __API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0)) = 0x38000,
-  BNNSDataLayout3DFirstMajor                   __API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0)) = 0x38001,
+  BNNSDataLayout3DLastMajor                    __API_AVAILABLE(macos(11.0), ios(14.0), watchos(7.0), tvos(14.0)) = 0x38000,
+  BNNSDataLayout3DFirstMajor                   __API_AVAILABLE(macos(11.0), ios(14.0), watchos(7.0), tvos(14.0)) = 0x38001,
 
   // 4-dimensional layouts
-  BNNSDataLayoutConvolutionWeightsOIHW         __API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0)) = 0x40000,
-  BNNSDataLayoutConvolutionWeightsOIHrWr       __API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0)) = 0x40001,
-  BNNSDataLayoutConvolutionWeightsIOHrWr       __API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0)) = 0x40002,
-  BNNSDataLayoutConvolutionWeightsOIHW_Pack32  __API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0)) = 0x40010,
-  BNNSDataLayout4DLastMajor                    __API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0)) = 0x48000,
-  BNNSDataLayout4DFirstMajor                   __API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0)) = 0x48001,
+  BNNSDataLayoutConvolutionWeightsOIHW         __API_AVAILABLE(macos(11.0), ios(14.0), watchos(7.0), tvos(14.0)) = 0x40000,
+  BNNSDataLayoutConvolutionWeightsOIHrWr       __API_AVAILABLE(macos(11.0), ios(14.0), watchos(7.0), tvos(14.0)) = 0x40001,
+  BNNSDataLayoutConvolutionWeightsIOHrWr       __API_AVAILABLE(macos(11.0), ios(14.0), watchos(7.0), tvos(14.0)) = 0x40002,
+  BNNSDataLayoutConvolutionWeightsOIHW_Pack32  __API_AVAILABLE(macos(11.0), ios(14.0), watchos(7.0), tvos(14.0)) = 0x40010,
+  BNNSDataLayout4DLastMajor                    __API_AVAILABLE(macos(11.0), ios(14.0), watchos(7.0), tvos(14.0)) = 0x48000,
+  BNNSDataLayout4DFirstMajor                   __API_AVAILABLE(macos(11.0), ios(14.0), watchos(7.0), tvos(14.0)) = 0x48001,
 
   // 5-dimensional layouts
-  BNNSDataLayout5DLastMajor                    __API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0)) = 0x58000,
-  BNNSDataLayout5DFirstMajor                   __API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0)) = 0x58001,
+  BNNSDataLayout5DLastMajor                    __API_AVAILABLE(macos(11.0), ios(14.0), watchos(7.0), tvos(14.0)) = 0x58000,
+  BNNSDataLayout5DFirstMajor                   __API_AVAILABLE(macos(11.0), ios(14.0), watchos(7.0), tvos(14.0)) = 0x58001,
 
   // 6-dimensional layouts
-  BNNSDataLayout6DLastMajor                    __API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0)) = 0x68000,
-  BNNSDataLayout6DFirstMajor                   __API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0)) = 0x68001,
+  BNNSDataLayout6DLastMajor                    __API_AVAILABLE(macos(11.0), ios(14.0), watchos(7.0), tvos(14.0)) = 0x68000,
+  BNNSDataLayout6DFirstMajor                   __API_AVAILABLE(macos(11.0), ios(14.0), watchos(7.0), tvos(14.0)) = 0x68001,
 
   // 7-dimensional layouts
-  BNNSDataLayout7DLastMajor                    __API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0)) = 0x78000,
-  BNNSDataLayout7DFirstMajor                   __API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0)) = 0x78001,
+  BNNSDataLayout7DLastMajor                    __API_AVAILABLE(macos(11.0), ios(14.0), watchos(7.0), tvos(14.0)) = 0x78000,
+  BNNSDataLayout7DFirstMajor                   __API_AVAILABLE(macos(11.0), ios(14.0), watchos(7.0), tvos(14.0)) = 0x78001,
 
   // 8-dimensional layouts
-  BNNSDataLayout8DLastMajor                    __API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0)) = 0x88000,
-  BNNSDataLayout8DFirstMajor                   __API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0)) = 0x88001,
+  BNNSDataLayout8DLastMajor                    __API_AVAILABLE(macos(11.0), ios(14.0), watchos(7.0), tvos(14.0)) = 0x88000,
+  BNNSDataLayout8DFirstMajor                   __API_AVAILABLE(macos(11.0), ios(14.0), watchos(7.0), tvos(14.0)) = 0x88001,
 );
 
 /*! @abstract Interpolation methods for resize.
@@ -1174,8 +1174,8 @@
  */
 BNNS_ENUM(BNNSInterpolationMethod, uint32_t,
 
-          BNNSInterpolationMethodNearest  __API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0)) = 0,
-          BNNSInterpolationMethodLinear   __API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0)) = 1,
+          BNNSInterpolationMethodNearest  __API_AVAILABLE(macos(11.0), ios(14.0), watchos(7.0), tvos(14.0)) = 0,
+          BNNSInterpolationMethodLinear   __API_AVAILABLE(macos(11.0), ios(14.0), watchos(7.0), tvos(14.0)) = 1,
           );
 
 /*! @abstract padding modes for padding.
@@ -1185,9 +1185,9 @@
  * @constant BNNSPaddingModeSymmetric - padded area is filled up so that the padded area and the adjacent area with input data form an even-symmetric pattern: x x A B -> B A A B
 */
 BNNS_ENUM(BNNSPaddingMode, uint32_t,
-    BNNSPaddingModeConstant   __API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0)) = 0,
-    BNNSPaddingModeReflect    __API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0)) = 1,
-    BNNSPaddingModeSymmetric  __API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0)) = 2,
+    BNNSPaddingModeConstant   __API_AVAILABLE(macos(11.0), ios(14.0), watchos(7.0), tvos(14.0)) = 0,
+    BNNSPaddingModeReflect    __API_AVAILABLE(macos(11.0), ios(14.0), watchos(7.0), tvos(14.0)) = 1,
+    BNNSPaddingModeSymmetric  __API_AVAILABLE(macos(11.0), ios(14.0), watchos(7.0), tvos(14.0)) = 2,
 );
 
 /*!
@@ -1232,18 +1232,18 @@
 
 */
 BNNS_ENUM(BNNSRelationalOperator, uint32_t,
-    BNNSRelationalOperatorEqual         __API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0)) =  0,
-    BNNSRelationalOperatorLess          __API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0)) =  1,
-    BNNSRelationalOperatorLessEqual     __API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0)) =  2,
-    BNNSRelationalOperatorGreater       __API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0)) =  3,
-    BNNSRelationalOperatorGreaterEqual  __API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0)) =  4,
-    BNNSRelationalOperatorNotEqual      __API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0)) =  5,
-    BNNSRelationalOperatorLogicalAND    __API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0)) =  6,
-    BNNSRelationalOperatorLogicalOR     __API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0)) =  7,
-    BNNSRelationalOperatorLogicalNOT    __API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0)) =  8,
-    BNNSRelationalOperatorLogicalNAND   __API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0)) =  9,
-    BNNSRelationalOperatorLogicalNOR    __API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0)) = 10,
-    BNNSRelationalOperatorLogicalXOR    __API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0)) = 11,
+    BNNSRelationalOperatorEqual         __API_AVAILABLE(macos(11.0), ios(14.0), watchos(7.0), tvos(14.0)) =  0,
+    BNNSRelationalOperatorLess          __API_AVAILABLE(macos(11.0), ios(14.0), watchos(7.0), tvos(14.0)) =  1,
+    BNNSRelationalOperatorLessEqual     __API_AVAILABLE(macos(11.0), ios(14.0), watchos(7.0), tvos(14.0)) =  2,
+    BNNSRelationalOperatorGreater       __API_AVAILABLE(macos(11.0), ios(14.0), watchos(7.0), tvos(14.0)) =  3,
+    BNNSRelationalOperatorGreaterEqual  __API_AVAILABLE(macos(11.0), ios(14.0), watchos(7.0), tvos(14.0)) =  4,
+    BNNSRelationalOperatorNotEqual      __API_AVAILABLE(macos(11.0), ios(14.0), watchos(7.0), tvos(14.0)) =  5,
+    BNNSRelationalOperatorLogicalAND    __API_AVAILABLE(macos(11.0), ios(14.0), watchos(7.0), tvos(14.0)) =  6,
+    BNNSRelationalOperatorLogicalOR     __API_AVAILABLE(macos(11.0), ios(14.0), watchos(7.0), tvos(14.0)) =  7,
+    BNNSRelationalOperatorLogicalNOT    __API_AVAILABLE(macos(11.0), ios(14.0), watchos(7.0), tvos(14.0)) =  8,
+    BNNSRelationalOperatorLogicalNAND   __API_AVAILABLE(macos(11.0), ios(14.0), watchos(7.0), tvos(14.0)) =  9,
+    BNNSRelationalOperatorLogicalNOR    __API_AVAILABLE(macos(11.0), ios(14.0), watchos(7.0), tvos(14.0)) = 10,
+    BNNSRelationalOperatorLogicalXOR    __API_AVAILABLE(macos(11.0), ios(14.0), watchos(7.0), tvos(14.0)) = 11,
 );
 
 /*! @abstract Pointer extraction specifiers
@@ -1256,8 +1256,8 @@
  */
 BNNS_ENUM(BNNSPointerSpecifier, uint32_t,
 
-          BNNSPointerSpecifierAlpha  __API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0)) = 0,
-          BNNSPointerSpecifierBeta   __API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0)) = 1
+          BNNSPointerSpecifierAlpha  __API_AVAILABLE(macos(11.0), ios(14.0), watchos(7.0), tvos(14.0)) = 0,
+          BNNSPointerSpecifierBeta   __API_AVAILABLE(macos(11.0), ios(14.0), watchos(7.0), tvos(14.0)) = 1
           );
 
 /*! @abstract Flags to control behaviors on BNNSNDArrayDescriptors
@@ -1272,8 +1272,8 @@
  */
 BNNS_ENUM(BNNSNDArrayFlags, uint32_t,
 
-          BNNSNDArrayFlagBackpropSet          __API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0)) = 0,
-          BNNSNDArrayFlagBackpropAccumulate   __API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0)) = 1,
+          BNNSNDArrayFlagBackpropSet          __API_AVAILABLE(macos(11.0), ios(14.0), watchos(7.0), tvos(14.0)) = 0,
+          BNNSNDArrayFlagBackpropAccumulate   __API_AVAILABLE(macos(11.0), ios(14.0), watchos(7.0), tvos(14.0)) = 1,
           );
 
 #if !__has_include( <Availability.h> )
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Accelerate.framework/Frameworks/vecLib.framework/Headers/BNNS/bnns_structures.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Accelerate.framework/Frameworks/vecLib.framework/Headers/BNNS/bnns_structures.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Accelerate.framework/Frameworks/vecLib.framework/Headers/BNNS/bnns_structures.h	2020-07-06 00:32:12.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Accelerate.framework/Frameworks/vecLib.framework/Headers/BNNS/bnns_structures.h	2020-07-17 21:41:02.000000000 -0400
@@ -1309,7 +1309,7 @@
   float        data_bias;
 
 } BNNSImageStackDescriptor
-__API_DEPRECATED("BNNS switched to new Layer Parameters data structures",macos(10.12, 10.16), ios(10.0, 14.0), watchos(3.0, 7.0), tvos(10.0, 14.0));
+__API_DEPRECATED("BNNS switched to new Layer Parameters data structures",macos(10.12, 11.0), ios(10.0, 14.0), watchos(3.0, 7.0), tvos(10.0, 14.0));
 
 /*!
 
@@ -1338,7 +1338,7 @@
   float        data_bias;
 
 } BNNSVectorDescriptor
-__API_DEPRECATED("BNNS switched to new Layer Parameters data structures", macos(10.12, 10.16), ios(10.0, 14.0), watchos(3.0, 7.0), tvos(10.0, 14.0));
+__API_DEPRECATED("BNNS switched to new Layer Parameters data structures", macos(10.12, 11.0), ios(10.0, 14.0), watchos(3.0, 7.0), tvos(10.0, 14.0));
 
 /*!
 
@@ -1362,7 +1362,7 @@
   const float * _Nullable data_table;
 
 } BNNSLayerData
-__API_DEPRECATED("BNNS switched to new Layer Parameters data structures", macos(10.12, 10.16), ios(10.0, 14.0), watchos(3.0, 7.0), tvos(10.0, 14.0));
+__API_DEPRECATED("BNNS switched to new Layer Parameters data structures", macos(10.12, 11.0), ios(10.0, 14.0), watchos(3.0, 7.0), tvos(10.0, 14.0));
 
 /*!
 
@@ -1401,7 +1401,7 @@
  @field activation Layer activation function
 
 */
-typedef struct __API_DEPRECATED_WITH_REPLACEMENT("BNNSLayerParametersConvolution", macos(10.12, 10.16), ios(10.0, 14.0), watchos(3.0, 7.0), tvos(10.0, 14.0)) {
+typedef struct __API_DEPRECATED_WITH_REPLACEMENT("BNNSLayerParametersConvolution", macos(10.12, 11.0), ios(10.0, 14.0), watchos(3.0, 7.0), tvos(10.0, 14.0)) {
 
   size_t x_stride;
   size_t y_stride;
@@ -1417,7 +1417,7 @@
   BNNSActivation activation;
 
 } BNNSConvolutionLayerParameters
-__API_DEPRECATED_WITH_REPLACEMENT("BNNSLayerParametersConvolution", macos(10.12, 10.16), ios(10.0, 14.0), watchos(3.0, 7.0), tvos(10.0, 14.0));
+__API_DEPRECATED_WITH_REPLACEMENT("BNNSLayerParametersConvolution", macos(10.12, 11.0), ios(10.0, 14.0), watchos(3.0, 7.0), tvos(10.0, 14.0));
 
 /*!
 
@@ -1439,7 +1439,7 @@
  @field activation Layer activation function
 
 */
-typedef struct __API_DEPRECATED_WITH_REPLACEMENT("BNNSLayerParametersFullyConnected", macos(10.12, 10.16), ios(10.0, 14.0), watchos(3.0, 7.0), tvos(10.0, 14.0)) {
+typedef struct __API_DEPRECATED_WITH_REPLACEMENT("BNNSLayerParametersFullyConnected", macos(10.12, 11.0), ios(10.0, 14.0), watchos(3.0, 7.0), tvos(10.0, 14.0)) {
   size_t in_size;
   size_t out_size;
 
@@ -1448,7 +1448,7 @@
   BNNSActivation activation;
 
 } BNNSFullyConnectedLayerParameters
-__API_DEPRECATED_WITH_REPLACEMENT("BNNSLayerParametersFullyConnected", macos(10.12, 10.16), ios(10.0, 14.0), watchos(3.0, 7.0), tvos(10.0, 14.0));
+__API_DEPRECATED_WITH_REPLACEMENT("BNNSLayerParametersFullyConnected", macos(10.12, 11.0), ios(10.0, 14.0), watchos(3.0, 7.0), tvos(10.0, 14.0));
 
 /*!
  @abstract Pooling layer parameters (DEPRECATED, Use BNNSLayerParametersPooling)
@@ -1480,7 +1480,7 @@
  @field activation Layer activation function
  */
 
-typedef struct __API_DEPRECATED_WITH_REPLACEMENT("BNNSLayerParametersPooling", macos(10.12, 10.16), ios(10.0, 14.0), watchos(3.0, 7.0), tvos(10.0, 14.0)) {
+typedef struct __API_DEPRECATED_WITH_REPLACEMENT("BNNSLayerParametersPooling", macos(10.12, 11.0), ios(10.0, 14.0), watchos(3.0, 7.0), tvos(10.0, 14.0)) {
   size_t x_stride;
   size_t y_stride;
   size_t x_padding;
@@ -1495,7 +1495,7 @@
   BNNSActivation activation;
 
 } BNNSPoolingLayerParameters
-__API_DEPRECATED_WITH_REPLACEMENT("BNNSLayerParametersPooling", macos(10.12, 10.16), ios(10.0, 14.0), watchos(3.0, 7.0), tvos(10.0, 14.0));
+__API_DEPRECATED_WITH_REPLACEMENT("BNNSLayerParametersPooling", macos(10.12, 11.0), ios(10.0, 14.0), watchos(3.0, 7.0), tvos(10.0, 14.0));
 
 #pragma mark - Filter parameters
 
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Accelerate.framework/Frameworks/vecLib.framework/Headers/vBasicOps.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Accelerate.framework/Frameworks/vecLib.framework/Headers/vBasicOps.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Accelerate.framework/Frameworks/vecLib.framework/Headers/vBasicOps.h	2020-07-06 00:32:12.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Accelerate.framework/Frameworks/vecLib.framework/Headers/vBasicOps.h	2020-07-16 19:35:02.000000000 -0400
@@ -3,7 +3,7 @@
  
      Contains:   Basic Algebraic Operations for AltiVec
  
-     Version:    vecLib-758.0
+     Version:    vecLib-760.0
  
      Copyright:  Copyright (c) 1999-2020 by Apple Inc. All rights reserved.
  
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Accelerate.framework/Frameworks/vecLib.framework/Headers/vBigNum.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Accelerate.framework/Frameworks/vecLib.framework/Headers/vBigNum.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Accelerate.framework/Frameworks/vecLib.framework/Headers/vBigNum.h	2020-07-01 15:12:54.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Accelerate.framework/Frameworks/vecLib.framework/Headers/vBigNum.h	2020-07-17 21:43:00.000000000 -0400
@@ -3,7 +3,7 @@
  
      Contains:   Algebraic and logical operations on large operands.
  
-     Version:    vecLib-758.0
+     Version:    vecLib-760.0
  
      Copyright:  Copyright (c) 1999-2020 by Apple Inc. All rights reserved.
  
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Accelerate.framework/Frameworks/vecLib.framework/Headers/vDSP.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Accelerate.framework/Frameworks/vecLib.framework/Headers/vDSP.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Accelerate.framework/Frameworks/vecLib.framework/Headers/vDSP.h	2020-07-01 15:14:24.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Accelerate.framework/Frameworks/vecLib.framework/Headers/vDSP.h	2020-07-17 21:43:01.000000000 -0400
@@ -3,7 +3,7 @@
 
     Contains:   AltiVec DSP Interfaces
 
-    Version:    vecLib-758.0
+    Version:    vecLib-760.0
 
     Copyright:  Copyright (c) 2000-2020 by Apple Inc. All rights reserved.
 
@@ -238,7 +238,7 @@
     vDSP_Version0 is a major version number.
     vDSP_Version1 is a minor version number.
 */
-#define vDSP_Version0   758
+#define vDSP_Version0   760
 #define vDSP_Version1   0
 
 
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Accelerate.framework/Frameworks/vecLib.framework/Headers/vDSP_translate.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Accelerate.framework/Frameworks/vecLib.framework/Headers/vDSP_translate.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Accelerate.framework/Frameworks/vecLib.framework/Headers/vDSP_translate.h	2020-07-01 15:12:54.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Accelerate.framework/Frameworks/vecLib.framework/Headers/vDSP_translate.h	2020-07-17 02:24:39.000000000 -0400
@@ -3,7 +3,7 @@
  
      Contains:   Master include for vecLib framework
  
-     Version:    vecLib-758.0
+     Version:    vecLib-760.0
  
      Copyright:  Copyright (c) 2000-2020 by Apple Inc. All rights reserved.
  
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Accelerate.framework/Frameworks/vecLib.framework/Headers/vForce.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Accelerate.framework/Frameworks/vecLib.framework/Headers/vForce.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Accelerate.framework/Frameworks/vecLib.framework/Headers/vForce.h	2020-07-01 15:10:12.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Accelerate.framework/Frameworks/vecLib.framework/Headers/vForce.h	2020-07-16 19:36:35.000000000 -0400
@@ -1,5 +1,5 @@
 /*
-vForce.h (from vecLib-758.0)
+vForce.h (from vecLib-760.0)
 Copyright (c) 1999-2020 by Apple Inc. All rights reserved.
 
 @APPLE_LICENSE_HEADER_START@
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Accelerate.framework/Frameworks/vecLib.framework/Headers/vecLib.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Accelerate.framework/Frameworks/vecLib.framework/Headers/vecLib.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Accelerate.framework/Frameworks/vecLib.framework/Headers/vecLib.h	2020-07-01 15:09:01.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Accelerate.framework/Frameworks/vecLib.framework/Headers/vecLib.h	2020-07-16 19:31:54.000000000 -0400
@@ -3,7 +3,7 @@
  
      Contains:   Master include for vecLib framework
  
-     Version:    vecLib-758.0
+     Version:    vecLib-760.0
  
      Copyright:  Copyright (c) 2000-2020 by Apple Inc. All rights reserved.
  
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Accelerate.framework/Frameworks/vecLib.framework/Headers/vecLibTypes.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Accelerate.framework/Frameworks/vecLib.framework/Headers/vecLibTypes.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Accelerate.framework/Frameworks/vecLib.framework/Headers/vecLibTypes.h	2020-07-01 15:10:12.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Accelerate.framework/Frameworks/vecLib.framework/Headers/vecLibTypes.h	2020-07-17 15:46:08.000000000 -0400
@@ -3,7 +3,7 @@
  
      Contains:   Master include for vecLib framework
  
-     Version:    vecLib-758.0
+     Version:    vecLib-760.0
  
      Copyright:  Copyright (c) 2000-2020 by Apple Inc. All rights reserved.
  
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Accelerate.framework/Frameworks/vecLib.framework/Headers/vectorOps.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Accelerate.framework/Frameworks/vecLib.framework/Headers/vectorOps.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Accelerate.framework/Frameworks/vecLib.framework/Headers/vectorOps.h	2020-07-01 15:10:12.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Accelerate.framework/Frameworks/vecLib.framework/Headers/vectorOps.h	2020-07-17 06:24:34.000000000 -0400
@@ -3,7 +3,7 @@
  
      Contains:   vector and matrix functions for AltiVec
  
-     Version:    vecLib-758.0
+     Version:    vecLib-760.0
  
      Copyright:  Copyright (c) 1999-2020 by Apple Inc. All rights reserved.
  
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Accelerate.framework/Frameworks/vecLib.framework/Headers/vfp.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Accelerate.framework/Frameworks/vecLib.framework/Headers/vfp.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Accelerate.framework/Frameworks/vecLib.framework/Headers/vfp.h	2020-07-01 15:09:01.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/Accelerate.framework/Frameworks/vecLib.framework/Headers/vfp.h	2020-07-17 21:43:00.000000000 -0400
@@ -1,4 +1,4 @@
-/*  vfp.h (from vecLib-758.0)
+/*  vfp.h (from vecLib-760.0)
  *  Copyright (c) 1999-2020 by Apple Inc. All rights reserved.
  *
  *  Overview:
@@ -62,8 +62,10 @@
 extern vFloat vtruncf(vFloat) API_AVAILABLE(macos(10.9), ios(6.0));
 extern vFloat  vnintf(vFloat) API_AVAILABLE(macos(10.5), ios(6.0));
 /*  The legacy name vintf is not available on iOS, and is deprecated on macOS.  Use vtruncf instead.      */
+#if __x86_64__ || __i386__
 extern vFloat   vintf(vFloat) API_DEPRECATED_WITH_REPLACEMENT("vtruncf", macos(10.5, 10.14)) API_UNAVAILABLE(ios, tvos, watchos);
 #endif
+#endif
 
 
 #if !defined __has_feature
@@ -249,7 +251,9 @@
 extern vFloat  vnextafterf(vFloat, vFloat) API_AVAILABLE(macos(10.0), ios(6.0));
 extern vUInt32  vclassifyf(vFloat)         API_AVAILABLE(macos(10.0), ios(6.0));
 /*  The legacy name vfabf is not available on iOS.  Use vfabsf instead.       */
+#if __x86_64__ || __i386__
 extern vFloat        vfabf(vFloat)         API_AVAILABLE(macos(10.0)) API_UNAVAILABLE(ios, watchos, tvos);
+#endif
 
 /*  Generalized Table Lookup
  *

```