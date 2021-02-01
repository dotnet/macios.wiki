#MetalPerformanceShadersGraph.framework

``` diff
diff -ruN /Applications/Xcode_12.4.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MetalPerformanceShadersGraph.framework/Headers/MPSGraphGatherNDOps.h /Applications/Xcode_12.5.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MetalPerformanceShadersGraph.framework/Headers/MPSGraphGatherNDOps.h
--- /Applications/Xcode_12.4.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MetalPerformanceShadersGraph.framework/Headers/MPSGraphGatherNDOps.h	2020-11-30 07:31:52.000000000 -0500
+++ /Applications/Xcode_12.5.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MetalPerformanceShadersGraph.framework/Headers/MPSGraphGatherNDOps.h	2021-01-29 03:09:11.000000000 -0500
@@ -1,54 +1,14 @@
 //
-//  MPSGatherNDOps.h
+//  MPSGraphGatherNDOps.h
 //  MPSGraph
 //
-//  Created on 3/10/20.
-//  Copyright © 2020 Apple Inc. All rights reserved.
+//  Created by Chris Bayley on 12/2/20.
+//  Copyright © 2020 Dhruv Saksena. All rights reserved.
 //
 
-#ifndef MPSGatherNDOps_h
-#define MPSGatherNDOps_h
+#ifndef MPSGraphGatherNDOps_h
+#define MPSGraphGatherNDOps_h
 
-NS_ASSUME_NONNULL_BEGIN
+#import "MPSGraphGatherOps.h"
 
-MPS_CLASS_AVAILABLE_STARTING(macos(11.0), ios(14.0), tvos(14.0))
-@interface MPSGraph(GatherNDOps)
-/*!
- *  @abstract   Create GatherND op and return the result tensor
- *  @discussion Gathers the slices in updatesTensor to the result tensor along the indices in indicesTensor.
- *              The gather is defined as
- *              @code
- *              B = batchDims
- *              U = updates.rank - B
- *              P = res.rank - B
- *              Q = inds.rank - B
- *              K = inds.shape[-1]
- *              index_slice = indices[i_{b0},...,i_{bB},i_{0},..,i_{Q-1}]
- *              res[i_{b0},...,i_{bB},i_{0},...,i_{Q-1}] = updates[i_{b0},...,i_{bB},index_slice[0],...,index_slice[K-1]]
- *              @endcode
- *              The tensors have the following shape requirements
- *              @code
- *              U > 0; P > 0; Q > 0
- *              K <= U
- *              P = (U-K) + Q-1
- *              indices.shape[0:Q-1] = res.shape[0:Q-1]
- *              res.shape[Q:P] = updates.shape[K:U]
- *              @endcode
- *
- *  @param      updatesTensor       Tensor containing slices to be inserted into the result tensor
- *  @param      indicesTensor       Tensor containg the updates indices to read slices from
- *  @param      batchDimensions  The number of batch dimensions
- *  @param      name                           The name for the operation
- *
- *  @return     A valid MPSGraphTensor object
-*/
--(MPSGraphTensor *) gatherNDWithUpdatesTensor:(MPSGraphTensor *) updatesTensor
-                                indicesTensor:(MPSGraphTensor *) indicesTensor
-                              batchDimensions:(NSUInteger) batchDimensions
-                                         name:(NSString * _Nullable) name;
-
-@end
-
-NS_ASSUME_NONNULL_END
-
-#endif /* MPSGatherNDOps_h */
+#endif /* MPSGraphGatherNDOps_h */
diff -ruN /Applications/Xcode_12.4.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MetalPerformanceShadersGraph.framework/Headers/MPSGraphGatherOps.h /Applications/Xcode_12.5.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MetalPerformanceShadersGraph.framework/Headers/MPSGraphGatherOps.h
--- /Applications/Xcode_12.4.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MetalPerformanceShadersGraph.framework/Headers/MPSGraphGatherOps.h	2020-11-30 07:31:52.000000000 -0500
+++ /Applications/Xcode_12.5.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MetalPerformanceShadersGraph.framework/Headers/MPSGraphGatherOps.h	2021-01-29 12:53:06.000000000 -0500
@@ -12,6 +12,44 @@
 NS_ASSUME_NONNULL_BEGIN
 
 MPS_CLASS_AVAILABLE_STARTING(macos(11.0), ios(14.0), tvos(14.0))
+@interface MPSGraph(GatherNDOps)
+/*!
+ *  @abstract   Create GatherND op and return the result tensor
+ *  @discussion Gathers the slices in updatesTensor to the result tensor along the indices in indicesTensor.
+ *              The gather is defined as
+ *              @code
+ *              B = batchDims
+ *              U = updates.rank - B
+ *              P = res.rank - B
+ *              Q = inds.rank - B
+ *              K = inds.shape[-1]
+ *              index_slice = indices[i_{b0},...,i_{bB},i_{0},..,i_{Q-1}]
+ *              res[i_{b0},...,i_{bB},i_{0},...,i_{Q-1}] = updates[i_{b0},...,i_{bB},index_slice[0],...,index_slice[K-1]]
+ *              @endcode
+ *              The tensors have the following shape requirements
+ *              @code
+ *              U > 0; P > 0; Q > 0
+ *              K <= U
+ *              P = (U-K) + Q-1
+ *              indices.shape[0:Q-1] = res.shape[0:Q-1]
+ *              res.shape[Q:P] = updates.shape[K:U]
+ *              @endcode
+ *
+ *  @param      updatesTensor       Tensor containing slices to be inserted into the result tensor
+ *  @param      indicesTensor       Tensor containg the updates indices to read slices from
+ *  @param      batchDimensions  The number of batch dimensions
+ *  @param      name                           The name for the operation
+ *
+ *  @return     A valid MPSGraphTensor object
+*/
+-(MPSGraphTensor *) gatherNDWithUpdatesTensor:(MPSGraphTensor *) updatesTensor
+                                indicesTensor:(MPSGraphTensor *) indicesTensor
+                              batchDimensions:(NSUInteger) batchDimensions
+                                         name:(NSString * _Nullable) name;
+
+@end
+
+MPS_CLASS_AVAILABLE_STARTING(macos(11.0), ios(14.0), tvos(14.0))
 @interface MPSGraph(GatherOps)
 
 /*!
diff -ruN /Applications/Xcode_12.4.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MetalPerformanceShadersGraph.framework/Headers/MPSGraphScatterNDOps.h /Applications/Xcode_12.5.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MetalPerformanceShadersGraph.framework/Headers/MPSGraphScatterNDOps.h
--- /Applications/Xcode_12.4.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MetalPerformanceShadersGraph.framework/Headers/MPSGraphScatterNDOps.h	2020-11-30 07:31:52.000000000 -0500
+++ /Applications/Xcode_12.5.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MetalPerformanceShadersGraph.framework/Headers/MPSGraphScatterNDOps.h	2021-01-29 12:53:06.000000000 -0500
@@ -11,6 +11,29 @@
 
 NS_ASSUME_NONNULL_BEGIN
 
+/*!
+ *  @typedef    MPSGraphScatterMode
+ *  @abstract   Scatter mode
+ *
+ *  @constant   MPSGraphScatterModeAdd              Add
+ *  @constant   MPSGraphScatterModeSub              Sub
+ *  @constant   MPSGraphScatterModeMul               Multiply
+ *  @constant   MPSGraphScatterModeDiv               Divide
+ *  @constant   MPSGraphScatterModeMin               Minimum
+ *  @constant   MPSGraphScatterModeMax              Maximum
+ *  @constant   MPSGraphScatterModeSet               Set
+ */
+typedef NS_ENUM(NSInteger, MPSGraphScatterMode)
+{
+    MPSGraphScatterModeAdd     MPS_ENUM_AVAILABLE_STARTING(macos(11.0), ios(14.0), tvos(14.0)) MPS_SWIFT_NAME(add) =  0L,
+    MPSGraphScatterModeSub     MPS_ENUM_AVAILABLE_STARTING(macos(11.0), ios(14.0), tvos(14.0))                     =  1L,
+    MPSGraphScatterModeMul     MPS_ENUM_AVAILABLE_STARTING(macos(11.0), ios(14.0), tvos(14.0))                     =  2L,
+    MPSGraphScatterModeDiv     MPS_ENUM_AVAILABLE_STARTING(macos(11.0), ios(14.0), tvos(14.0))                     =  3L,
+    MPSGraphScatterModeMin     MPS_ENUM_AVAILABLE_STARTING(macos(11.0), ios(14.0), tvos(14.0))                     =  4L,
+    MPSGraphScatterModeMax     MPS_ENUM_AVAILABLE_STARTING(macos(11.0), ios(14.0), tvos(14.0))                     =  5L,
+    MPSGraphScatterModeSet     MPS_ENUM_AVAILABLE_STARTING(macos(11.0), ios(14.0), tvos(14.0))                     =  6L,
+};
+
 MPS_CLASS_AVAILABLE_STARTING(macos(11.0), ios(14.0), tvos(14.0))
 @interface MPSGraph(ScatterNDOps)
 
@@ -39,6 +62,43 @@
  *  @param      indicesTensor      Tensor containg the result indices to insert slices at
  *  @param      shape                        The shape of the result tensor
  *  @param      batchDimensions  The number of batch dimensions
+ *  @param      mode                           The type of update to use on the destination
+ *  @param      name                           The name for the operation
+ *
+ *  @return     A valid MPSGraphTensor object
+ */
+-(MPSGraphTensor *) scatterNDWithUpdatesTensor:(MPSGraphTensor *) updatesTensor
+                                 indicesTensor:(MPSGraphTensor *) indicesTensor
+                                         shape:(MPSShape *) shape
+                               batchDimensions:(NSUInteger) batchDimensions
+                                          mode:(MPSGraphScatterMode) mode
+                                          name:(NSString * _Nullable) name;
+
+/*!
+ *  @abstract   Create ScatterND op and return the result tensor
+ *  @discussion Scatters the slices in updatesTensor to the result tensor along the indices in indicesTensor.
+ *              The scatter is defined as
+ *              @code
+ *              B = batchDims
+ *              U = updates.rank - B
+ *              P = res.rank - B
+ *              Q = inds.rank - B
+ *              K = inds.shape[-1]
+ *              index_slice = indices[i_{b0},...,i_{bB},i_{0},..,i_{Q-1}]
+ *              res[i_{b0},...,i_{bB},index_slice[0],...,index_slice[K-1]] = updates[i_{b0},...,i_{bB},i_{0},...,i_{Q-1}]
+ *              @endcode
+ *              Collsions will be summed, and slices not set by indices are set to 0. The tensors have the following shape requirements
+ *              @code
+ *              K <= P
+ *              U = (P-K) + Q-1
+ *              indices.shape[0:Q-1] = updates.shape[0:Q-1]
+ *              updates.shape[Q:U] = res.shape[K:P]
+ *              @endcode
+ *
+ *  @param      updatesTensor      Tensor containing slices to be inserted into the result tensor
+ *  @param      indicesTensor      Tensor containg the result indices to insert slices at
+ *  @param      shape                        The shape of the result tensor
+ *  @param      batchDimensions  The number of batch dimensions
  *  @param      name                           The name for the operation
  *
  *  @return     A valid MPSGraphTensor object
diff -ruN /Applications/Xcode_12.4.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MetalPerformanceShadersGraph.framework/Headers/MPSGraphTensorShapeOps.h /Applications/Xcode_12.5.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MetalPerformanceShadersGraph.framework/Headers/MPSGraphTensorShapeOps.h
--- /Applications/Xcode_12.4.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MetalPerformanceShadersGraph.framework/Headers/MPSGraphTensorShapeOps.h	2020-11-30 07:31:53.000000000 -0500
+++ /Applications/Xcode_12.5.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MetalPerformanceShadersGraph.framework/Headers/MPSGraphTensorShapeOps.h	2021-01-29 12:53:06.000000000 -0500
@@ -33,6 +33,101 @@
                          length:(NSInteger) length
                            name:(NSString * _Nullable) name;
 
+/*!
+ *  @abstract   Create strided slice op and return the result tensor
+ *  @discussion Slices a tensor starting from `starts`, stopping short before `ends` stepping
+ *              `strides` paces between each value. Semantics based on
+ *              https://www.tensorflow.org/api_docs/python/tf/strided_slice.
+ *
+ *  @param      tensor      Tensor to be sliced
+ *  @param      starts      Array of numbers specifying starting point per dimension
+ *  @param      ends          Array of numbers specifying ending point per dimension
+ *  @param      strides   Array of numbers specifying strides per dimension
+ *  @param      name           The name for the operation
+ *
+ *  @return     A valid MPSGraphTensor object
+ */
+
+-(MPSGraphTensor *) sliceTensor:(MPSGraphTensor *) tensor
+                         starts:(NSArray<NSNumber *> *) starts
+                           ends:(NSArray<NSNumber *> *) ends
+                        strides:(NSArray<NSNumber *> *) strides
+                           name:(NSString * _Nullable) name;
+
+/*!
+ *  @abstract   Create strided slice op and return the result tensor
+ *  @discussion Slices a tensor starting from `starts`, stopping short before `ends` stepping
+ *              `strides` paces between each value. Semantics based on
+ *              https://www.tensorflow.org/api_docs/python/tf/strided_slice.
+ *
+ *  @param      tensor              Tensor to be sliced
+ *  @param      starts              Array of numbers specifying starting point per dimension
+ *  @param      ends                  Array of numbers specifying ending point per dimension
+ *  @param      strides           Array of numbers specifying strides per dimension
+ *  @param      startMask       Bitmask indicating dimensions whose `starts` values should be ignored.
+ *  @param      endMask           Bitmask indicating dimensions whose `ends` values should be ignored.
+ *  @param      squeezeMask   Bitmask indicating dimensions that should be squeezed out from the result.
+ *  @param      name                  The name for the operation
+ *
+ *  @return     A valid MPSGraphTensor object
+ */
+
+-(MPSGraphTensor *) sliceTensor:(MPSGraphTensor *) tensor
+                         starts:(NSArray<NSNumber *> *) starts
+                           ends:(NSArray<NSNumber *> *) ends
+                        strides:(NSArray<NSNumber *> *) strides
+                      startMask:(uint32_t) startMask
+                        endMask:(uint32_t) endMask
+                    squeezeMask:(uint32_t) squeezeMask
+                           name:(NSString * _Nullable) name;
+
+/*!
+ *  @abstract   Create strided slice gradient op and return the result tensor
+ *
+ *  @param      inputGradientTensor      Input gradient
+ *  @param      fwdInShapeTensor    Shape of the forward pass input = shape of gradient output
+ *  @param      starts      Array of numbers specifying starting point per dimension
+ *  @param      ends          Array of numbers specifying ending point per dimension
+ *  @param      strides   Array of numbers specifying strides per dimension
+ *  @param      name           The name for the operation
+ *
+ *  @return     A valid MPSGraphTensor object
+ */
+
+-(MPSGraphTensor *) sliceGradientTensor:(MPSGraphTensor *) inputGradientTensor
+                       fwdInShapeTensor:(MPSGraphTensor *) fwdInShapeTensor
+                                 starts:(NSArray<NSNumber *> *) starts
+                                   ends:(NSArray<NSNumber *> *) ends
+                                strides:(NSArray<NSNumber *> *) strides
+                                   name:(NSString * _Nullable) name;
+
+/*!
+ *  @abstract   Create strided slice gradient op and return the result tensor
+ *
+ *  @param      inputGradientTensor      Input gradient
+ *  @param      fwdInShapeTensor    Shape of the forward pass input = shape of gradient output
+ *  @param      starts              Array of numbers specifying starting point per dimension
+ *  @param      ends                  Array of numbers specifying ending point per dimension
+ *  @param      strides           Array of numbers specifying strides per dimension
+ *  @param      startMask       Bitmask indicating dimensions whose `starts` values should be ignored.
+ *  @param      endMask           Bitmask indicating dimensions whose `ends` values should be ignored.
+ *  @param      squeezeMask   Bitmask indicating dimensions that should be squeezed out from the result.
+ *  @param      name                  The name for the operation
+ *
+ *  @return     A valid MPSGraphTensor object
+ */
+
+-(MPSGraphTensor *) sliceGradientTensor:(MPSGraphTensor *) inputGradientTensor
+                       fwdInShapeTensor:(MPSGraphTensor *) fwdInShapeTensor
+                                 starts:(NSArray<NSNumber *> *) starts
+                                   ends:(NSArray<NSNumber *> *) ends
+                                strides:(NSArray<NSNumber *> *) strides
+                              startMask:(uint32_t) startMask
+                                endMask:(uint32_t) endMask
+                            squeezeMask:(uint32_t) squeezeMask
+                                   name:(NSString * _Nullable) name;
+
+
 -(MPSGraphTensor *) concatTensor:(MPSGraphTensor *) tensor
                       withTensor:(MPSGraphTensor *) tensor2
                        dimension:(NSUInteger) dimensionIndex

```