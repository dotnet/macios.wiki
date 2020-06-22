#MetalPerformanceShadersGraph.framework

``` diff
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShadersGraph.framework/Headers/MPSGraph.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShadersGraph.framework/Headers/MPSGraph.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShadersGraph.framework/Headers/MPSGraph.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShadersGraph.framework/Headers/MPSGraph.h	2020-06-09 03:22:37.000000000 -0400
@@ -0,0 +1,249 @@
+//
+//  MPSGraph.h
+//  MetalPerformanceShadersGraph
+//
+//  Created on 11/10/19.
+//  Copyright © 2019 Apple Inc. All rights reserved.
+//
+
+#ifndef MPSGraph_h
+#define MPSGraph_h
+
+#import <MetalPerformanceShadersGraph/MPSGraphCore.h>
+#import <MetalPerformanceShadersGraph/MPSGraphTensor.h>
+#import <MetalPerformanceShadersGraph/MPSGraphTensorData.h>
+#import <MetalPerformanceShadersGraph/MPSGraphOperation.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+/*!
+ *  @typedef    MPSGraphOptions
+ *  @abstract   Options to be utilized by the graph
+ *
+ *  @constant   MPSGraphOptionsNone                                   No Options
+ *  @constant   MPSGraphOptionsSynchronizeResults            Synchronize results using a blit encoder if on a GPU
+ *  @constant   MPSGraphOptionsVerbose                               Prints more logging info
+ */
+typedef NS_ENUM(uint64_t, MPSGraphOptions)
+{
+    MPSGraphOptionsNone                                            MPS_ENUM_AVAILABLE_STARTING(macos(10.16), ios(14.0), tvos(14.0)) MPS_SWIFT_NAME(none) =   0,
+    MPSGraphOptionsSynchronizeResults                              MPS_ENUM_AVAILABLE_STARTING(macos(10.16), ios(14.0), tvos(14.0))                      =   1L,
+    MPSGraphOptionsVerbose                                         MPS_ENUM_AVAILABLE_STARTING(macos(10.16), ios(14.0), tvos(14.0))                      =   2L,
+    
+    MPSGraphOptionsDefault                                         MPS_ENUM_AVAILABLE_STARTING(macos(10.16), ios(14.0), tvos(14.0))                      =   MPSGraphOptionsSynchronizeResults,
+};
+
+/*! @abstract   A dictionary of tensors and correspondiing tensorData for them
+ */
+typedef NSDictionary<MPSGraphTensor*, MPSGraphTensorData *> MPSGraphTensorDataDictionary;
+
+/*! @abstract   A dictionary of tensors and correspondiing shapes for them
+ */
+typedef NSDictionary<MPSGraphTensor*, MPSGraphShapedType *> MPSGraphTensorShapedTypeDictionary;
+
+/*! @abstract   A notification when graph execution: has finished
+ *  @param      resultsDictionary  If no error, the image produced by the graph operation.
+ *  @param      error   If an error occurs, more information might be found here.
+ */
+typedef void (^MPSGraphCompletionHandler)(MPSGraphTensorDataDictionary * resultsDictionary,
+                                          NSError * _Nullable error);
+
+/*! @abstract   A notification when graph execution: has finished
+ *  @param      resultsDictionary  If no error, the image produced by the graph operation.
+ *  @param      error   If an error occurs, more information might be found here.
+ */
+typedef void (^MPSGraphScheduledHandler)(MPSGraphTensorDataDictionary * resultsDictionary,
+                                         NSError * _Nullable error);
+
+/*! @class      MPSGraphExecutionDescriptor
+ *  @abstract   A structure which consists of all the levers users can use to synchronize and schedule their graph execution
+ *
+ */
+MPS_CLASS_AVAILABLE_STARTING( macos(10.16), ios(14.0), tvos(14.0))
+@interface MPSGraphExecutionDescriptor : NSObject
+
+/*! @property   scheduledHandler
+ *  @discussion scheduledHandler for the graph, default value is nil
+ */
+@property (readwrite, atomic) MPSGraphScheduledHandler scheduledHandler;
+
+/*! @property   completionHandler
+ *  @discussion completionHandler for the graph, default value is nil
+ */
+@property (readwrite, atomic) MPSGraphCompletionHandler completionHandler;
+
+/*! @property   waitUntilCompleted
+ *  @discussion waitUntilCompleted for the graph, default value is false
+ */
+@property (readwrite, atomic) BOOL waitUntilCompleted;
+
+
+@end
+
+/*! @class      MPSGraph
+ *  @abstract   Optimized representation of a compute graph of MPSGraphOperations and MPSGraphTensors
+ *  @discussion An MPSGraph is a symbolic representation of operations to be utilized to execute compute graphs on a device.
+ *
+ */
+MPS_CLASS_AVAILABLE_STARTING( macos(10.16), ios(14.0), tvos(14.0))
+@interface MPSGraph : NSObject
+
+/*! @property   options
+ *  @discussion options for the graph, default value is MPSGraphOptionsDefault
+ */
+@property (readwrite, atomic) MPSGraphOptions options;
+
+/*!
+ *  @brief Create a new MPSGraph to insert nodes in
+ */
++(instancetype) new;
+
+/*!
+ *  @brief Initialize an MPSGraph to insert nodes in
+ */
+-(instancetype) init;
+
+/*! @property   placeholderTensors
+ *  @discussion an array of all the placeholderTensors
+ */
+@property (readonly, nonnull, nonatomic) NSArray<MPSGraphTensor *> *placeholderTensors;
+
+/*!
+ *  @abstract   Runs the graph for given feeds to return targetTensor values, ensuring all target operations also executed. This call blocks till execution has completed.
+ *
+ *  @param      feeds                                                       Feeds dictionary for the placeholder tensors
+ *  @param      targetTensors                                     Tensors for which the caller wishes MPSGraphTensorData to be returned
+ *  @param      targetOperations                              Operations to be completed at the end of the run
+ *
+ *  @return     A valid MPSGraphTensor : MPSGraphTensorData dictionary with results synchronized to the CPU memory.
+ */
+-(MPSGraphTensorDataDictionary *) runWithFeeds:(MPSGraphTensorDataDictionary *) feeds
+                                 targetTensors:(NSArray<MPSGraphTensor *> *) targetTensors
+                              targetOperations:(NSArray<MPSGraphOperation *> * _Nullable) targetOperations;
+
+/*!
+ *  @abstract   Runs the graph for given feeds to return targetTensor values, ensuring all target operations also executed. This call blocks till execution has completed.
+ *
+ *  @param      commandQueue                                       CommandQueue passed to exectute the graph on
+ *  @param      feeds                                                       Feeds dictionary for the placeholder tensors
+ *  @param      targetTensors                                     Tensors for which the caller wishes MPSGraphTensorData to be returned
+ *  @param      targetOperations                              Operations to be completed at the end of the run
+ *
+ *  @return     A valid MPSGraphTensor : MPSGraphTensorData dictionary with results synchronized to the CPU memory.
+ */
+-(MPSGraphTensorDataDictionary *) runWithMTLCommandQueue:(id<MTLCommandQueue>) commandQueue
+                                                   feeds:(MPSGraphTensorDataDictionary *) feeds
+                                           targetTensors:(NSArray<MPSGraphTensor *> *) targetTensors
+                                        targetOperations:(NSArray<MPSGraphOperation *> * _Nullable) targetOperations;
+
+/*!
+ *  @abstract   Runs the graph for given feeds to return targetTensor values in the resultsDictionary provided by the user,
+ *              ensuring all target operations also executed. This call blocks till execution has completed.
+ *
+ *  @param      commandQueue                                       CommandQueue passed to exectute the graph on
+ *  @param      feeds                                                       Feeds dictionary for the placeholder tensors
+ *  @param      targetOperations                              Operations to be completed at the end of the run
+ *  @param      resultsDictionary                            MPSGraphTensors dictionary passed by user, these will be filled with graph output data
+ *
+ */
+-(void) runWithMTLCommandQueue:(id<MTLCommandQueue>) commandQueue
+                         feeds:(MPSGraphTensorDataDictionary *) feeds
+              targetOperations:(NSArray<MPSGraphOperation *> * _Nullable) targetOperations
+             resultsDictionary:(MPSGraphTensorDataDictionary *) resultsDictionary;
+
+
+// Async methods
+
+/*!
+ *  @abstract   Runs the graph for given feeds to return targetTensor values, ensuring all target operations also executed.
+ *              This call  is asynchronous and will return immediately if a completionHandler is set.
+ *
+ *  @param      feeds                                                       Feeds dictionary for the placeholder tensors
+ *  @param      targetTensors                                     Tensors for which the caller wishes MPSGraphTensorData to be returned
+ *  @param      targetOperations                              Operations to be completed at the end of the run
+ *  @param      executionDescriptor                       ExecutionDescriptor to be passed in and used,
+ *
+ *  @return     A valid MPSGraphTensor : MPSGraphTensorData dictionary with results synchronized to the CPU memory.
+ */
+-(MPSGraphTensorDataDictionary *) runAsyncWithFeeds:(MPSGraphTensorDataDictionary *) feeds
+                                      targetTensors:(NSArray<MPSGraphTensor *> *) targetTensors
+                                   targetOperations:(NSArray<MPSGraphOperation *> * _Nullable) targetOperations
+                                executionDescriptor:(MPSGraphExecutionDescriptor * _Nullable) executionDescriptor;
+
+
+/*!
+ *  @abstract   Runs the graph for given feeds to return targetTensor values, ensuring all target operations also executed.
+ *              This call  is asynchronous and will return immediately if a completionHandler is set.
+ *
+ *  @param      commandQueue                                       CommandQueue passed to exectute the graph on
+ *  @param      feeds                                                       Feeds dictionary for the placeholder tensors
+ *  @param      targetTensors                                     Tensors for which the caller wishes MPSGraphTensorData to be returned
+ *  @param      targetOperations                              Operations to be completed at the end of the run
+ *  @param      executionDescriptor                       ExecutionDescriptor to be passed in and used,
+ *
+ *  @return     A valid MPSGraphTensor : MPSGraphTensorData dictionary with results synchronized to the CPU memory if MPSGraphOptionsSynchronizeResults set.
+ */
+-(MPSGraphTensorDataDictionary *) runAsyncWithMTLCommandQueue:(id<MTLCommandQueue>) commandQueue
+                                                        feeds:(MPSGraphTensorDataDictionary *) feeds
+                                                targetTensors:(NSArray<MPSGraphTensor *> *) targetTensors
+                                             targetOperations:(NSArray<MPSGraphOperation *> * _Nullable) targetOperations
+                                          executionDescriptor:(MPSGraphExecutionDescriptor * _Nullable) executionDescriptor;
+
+/*!
+ *  @abstract   Runs the graph for given feeds to return targetTensor values in the resultsDictionary provided by the user,
+ *              ensuring all target operations also executed. This call  is asynchronous and will return immediately if a completionHandler is set.
+ *
+ *  @param      commandQueue                                       CommandQueue passed to exectute the graph on
+ *  @param      feeds                                                       Feeds dictionary for the placeholder tensors
+ *  @param      targetOperations                              Operations to be completed at the end of the run
+ *  @param      resultsDictionary                            MPSGraphTensors dictionary passed by user, these will be filled with graph output data
+ *  @param      executionDescriptor                       ExecutionDescriptor to be passed in and used,
+ *
+ */
+-(void) runAsyncWithMTLCommandQueue:(id<MTLCommandQueue>) commandQueue
+                              feeds:(MPSGraphTensorDataDictionary *) feeds
+                   targetOperations:(NSArray<MPSGraphOperation *> * _Nullable) targetOperations
+                  resultsDictionary:(MPSGraphTensorDataDictionary *) resultsDictionary
+                executionDescriptor:(MPSGraphExecutionDescriptor * _Nullable) executionDescriptor;
+
+/*!
+ *  @abstract   Encodes graph for given feeds to return targetTensor values, ensuring all target operations also executed.
+ *              This call  is asynchronous and will return immediately if a completionHandler is set.
+ *
+ *  @param      commandBuffer                                      commandBuffer passed to exectute the graph on
+ *  @param      feeds                                                       Feeds dictionary for the placeholder tensors
+ *  @param      targetTensors                                     Tensors for which the caller wishes MPSGraphTensorData to be returned
+ *  @param      targetOperations                              Operations to be completed at the end of the run
+ *  @param      executionDescriptor                       ExecutionDescriptor to be passed in and used,
+ *
+ *  @return     A valid MPSGraphTensor : MPSGraphTensorData dictionary with results synchronized to the CPU memory if MPSGraphOptionsSynchronizeResults set.
+ */
+-(MPSGraphTensorDataDictionary *) encodeToCommandBuffer:(MPSCommandBuffer *) commandBuffer
+                                                  feeds:(MPSGraphTensorDataDictionary *) feeds
+                                          targetTensors:(NSArray<MPSGraphTensor *> *) targetTensors
+                                       targetOperations:(NSArray<MPSGraphOperation *> * _Nullable) targetOperations
+                                    executionDescriptor:(MPSGraphExecutionDescriptor * _Nullable) executionDescriptor;
+
+/*!
+ *  @abstract   Encodes the graph for given feeds to return targetTensor values in the resultsDictionary provided by the user,
+ *              ensuring all target operations also executed. This call  is asynchronous and will return immediately if a completionHandler is set.
+ *
+ *  @param      commandBuffer                                      commandBuffer passed to exectute the graph on
+ *  @param      feeds                                                       Feeds dictionary for the placeholder tensors
+ *  @param      targetOperations                              Operations to be completed at the end of the run
+ *  @param      resultsDictionary                            MPSGraphTensors dictionary passed by user, these will be filled with graph output data
+ *  @param      executionDescriptor                       ExecutionDescriptor to be passed in and used,
+ *
+ */
+-(void) encodeToCommandBuffer:(MPSCommandBuffer *) commandBuffer
+                        feeds:(MPSGraphTensorDataDictionary *) feeds
+             targetOperations:(NSArray<MPSGraphOperation *> * _Nullable) targetOperations
+            resultsDictionary:(MPSGraphTensorDataDictionary *) resultsDictionary
+          executionDescriptor:(MPSGraphExecutionDescriptor * _Nullable) executionDescriptor;
+
+
+@end
+
+NS_ASSUME_NONNULL_END
+
+#endif /* MPSGraph_h */
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShadersGraph.framework/Headers/MPSGraphActivationOps.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShadersGraph.framework/Headers/MPSGraphActivationOps.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShadersGraph.framework/Headers/MPSGraphActivationOps.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShadersGraph.framework/Headers/MPSGraphActivationOps.h	2020-06-18 10:47:06.000000000 -0400
@@ -0,0 +1,50 @@
+//
+//  MPSGraphActivationOps.h
+//  MetalPerformanceShadersGraph
+//
+//  Created on 12/13/19.
+//  Copyright © 2019 Apple Inc. All rights reserved.
+//
+
+#ifndef MPSGraphActivationOps_h
+#define MPSGraphActivationOps_h
+
+#import <MetalPerformanceShadersGraph/MPSGraph.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+@interface MPSGraph(MPSGraphActivationOps)
+
+
+-(MPSGraphTensor *) reLUWithTensor:(MPSGraphTensor *) tensor
+                              name:(NSString * _Nullable) name;
+
+
+-(MPSGraphTensor *) reLUGradientWithIncomingGradient:(MPSGraphTensor *) gradient
+                                        sourceTensor:(MPSGraphTensor *) source
+                                                name:(NSString * _Nullable) name;
+
+
+-(MPSGraphTensor *) sigmoidWithTensor:(MPSGraphTensor *) tensor
+                                 name:(NSString * _Nullable) name;
+
+
+-(MPSGraphTensor *) sigmoidGradientWithIncomingGradient:(MPSGraphTensor *) gradient
+                                           sourceTensor:(MPSGraphTensor *) source
+                                                   name:(NSString * _Nullable) name;
+
+
+-(MPSGraphTensor *) softMaxWithTensor:(MPSGraphTensor *) tensor
+                                 axis:(NSInteger) axis
+                                 name:(NSString * _Nullable) name;
+
+-(MPSGraphTensor *) softMaxGradientWithIncomingGradient:(MPSGraphTensor *) gradient
+                                           sourceTensor:(MPSGraphTensor *) source
+                                                   axis:(NSInteger) axis
+                                                   name:(NSString * _Nullable) name;
+
+@end
+
+NS_ASSUME_NONNULL_END
+
+#endif /* MPSGraphActivationOps_h */
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShadersGraph.framework/Headers/MPSGraphArithmeticOps.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShadersGraph.framework/Headers/MPSGraphArithmeticOps.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShadersGraph.framework/Headers/MPSGraphArithmeticOps.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShadersGraph.framework/Headers/MPSGraphArithmeticOps.h	2020-06-18 10:41:55.000000000 -0400
@@ -0,0 +1,351 @@
+//
+//  MPSGraphArithmeticOps.h
+//  MetalPerformanceShadersGraph
+//
+//  Created on 11/10/19.
+//  Copyright © 2019 Apple Inc. All rights reserved.
+//
+
+#ifndef MPSGraphArithmeticOps_h
+#define MPSGraphArithmeticOps_h
+
+#import <MetalPerformanceShadersGraph/MPSGraph.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+
+
+@interface MPSGraph(MPSGraphArithmeticOps)
+
+
+#pragma mark - UnaryArithmeticOps
+
+-(MPSGraphTensor *) identityWithTensor:(MPSGraphTensor *) tensor
+                                  name:(NSString * _Nullable) name;
+
+-(MPSGraphTensor *) exponentWithTensor:(MPSGraphTensor *) tensor
+                                  name:(NSString * _Nullable) name;
+
+-(MPSGraphTensor *) exponentBase2WithTensor:(MPSGraphTensor *) tensor
+                                       name:(NSString * _Nullable) name;
+
+-(MPSGraphTensor *) exponentBase10WithTensor:(MPSGraphTensor *) tensor
+                                        name:(NSString * _Nullable) name;
+
+-(MPSGraphTensor *) logarithmWithTensor:(MPSGraphTensor *) tensor
+                                   name:(NSString * _Nullable) name;
+
+-(MPSGraphTensor *) logarithmBase2WithTensor:(MPSGraphTensor *) tensor
+                                        name:(NSString * _Nullable) name;
+
+-(MPSGraphTensor *) logarithmBase10WithTensor:(MPSGraphTensor *) tensor
+                                         name:(NSString * _Nullable) name;
+
+-(MPSGraphTensor *) squareWithTensor:(MPSGraphTensor *) tensor
+                                name:(NSString * _Nullable) name;
+
+-(MPSGraphTensor *) squareRootWithTensor:(MPSGraphTensor *) tensor
+                                    name:(NSString * _Nullable) name;
+
+-(MPSGraphTensor *) reverseSquareRootWithTensor:(MPSGraphTensor *) tensor
+                                           name:(NSString * _Nullable) name;
+
+-(MPSGraphTensor *) reciprocalWithTensor:(MPSGraphTensor *) tensor
+                                    name:(NSString * _Nullable) name;
+
+-(MPSGraphTensor *) absoluteWithTensor:(MPSGraphTensor *) tensor
+                                  name:(NSString * _Nullable) name;
+
+-(MPSGraphTensor *) negativeWithTensor:(MPSGraphTensor *) tensor
+                                  name:(NSString * _Nullable) name;
+
+-(MPSGraphTensor *) signWithTensor:(MPSGraphTensor *) tensor
+                              name:(NSString * _Nullable) name;
+
+
+-(MPSGraphTensor *) signbitWithTensor:(MPSGraphTensor *) tensor
+                                 name:(NSString * _Nullable) name;
+
+
+-(MPSGraphTensor *) ceilWithTensor:(MPSGraphTensor *) tensor
+                              name:(NSString * _Nullable) name;
+
+
+-(MPSGraphTensor *) floorWithTensor:(MPSGraphTensor *) tensor
+                               name:(NSString * _Nullable) name;
+
+
+-(MPSGraphTensor *) roundWithTensor:(MPSGraphTensor *) tensor
+                               name:(NSString * _Nullable) name;
+
+
+-(MPSGraphTensor *) rintWithTensor:(MPSGraphTensor *) tensor
+                              name:(NSString * _Nullable) name;
+
+
+-(MPSGraphTensor *) sinWithTensor:(MPSGraphTensor *) tensor
+                             name:(NSString * _Nullable) name;
+
+
+-(MPSGraphTensor *) cosWithTensor:(MPSGraphTensor *) tensor
+                             name:(NSString * _Nullable) name;
+
+
+-(MPSGraphTensor *) tanWithTensor:(MPSGraphTensor *) tensor
+                             name:(NSString * _Nullable) name;
+
+
+-(MPSGraphTensor *) sinhWithTensor:(MPSGraphTensor *) tensor
+                              name:(NSString * _Nullable) name;
+
+
+-(MPSGraphTensor *) coshWithTensor:(MPSGraphTensor *) tensor
+                              name:(NSString * _Nullable) name;
+
+
+-(MPSGraphTensor *) tanhWithTensor:(MPSGraphTensor *) tensor
+                              name:(NSString * _Nullable) name;
+
+
+-(MPSGraphTensor *) aSinWithTensor:(MPSGraphTensor *) tensor
+                              name:(NSString * _Nullable) name;
+
+
+-(MPSGraphTensor *) aCosWithTensor:(MPSGraphTensor *) tensor
+                              name:(NSString * _Nullable) name;
+
+
+-(MPSGraphTensor *) aTanWithTensor:(MPSGraphTensor *) tensor
+                              name:(NSString * _Nullable) name;
+
+
+-(MPSGraphTensor *) aSinhWithTensor:(MPSGraphTensor *) tensor
+                               name:(NSString * _Nullable) name;
+
+
+-(MPSGraphTensor *) aCoshWithTensor:(MPSGraphTensor *) tensor
+                               name:(NSString * _Nullable) name;
+
+
+-(MPSGraphTensor *) aTanhWithTensor:(MPSGraphTensor *) tensor
+                               name:(NSString * _Nullable) name;
+
+
+-(MPSGraphTensor *) notWithTensor:(MPSGraphTensor *) tensor
+                             name:(NSString * _Nullable) name;
+
+
+-(MPSGraphTensor *) isInfiniteWithTensor:(MPSGraphTensor *) tensor
+                                    name:(NSString * _Nullable) name;
+
+
+-(MPSGraphTensor *) isFiniteWithTensor:(MPSGraphTensor *) tensor
+                                  name:(NSString * _Nullable) name;
+
+
+-(MPSGraphTensor *) isNaNWithTensor:(MPSGraphTensor *) tensor
+                               name:(NSString * _Nullable) name;
+
+
+-(MPSGraphTensor *) erfWithTensor:(MPSGraphTensor *) tensor
+                             name:(NSString * _Nullable) name;
+
+
+#pragma mark - BinaryArithmeticOps
+
+/*!
+ *  @abstract   Create Add op and return the result tensor, it supports broadcasting as well
+ *
+ *  @code
+ *              resultTensor = primaryTensor + secondaryTensor
+ *  @endcode
+ *
+ *  @param      primaryTensor          LHS tensor of the binary Op
+ *  @param      secondaryTensor      RHS tensor of the binary Op
+ *  @param      name                              name for the operation
+ *
+ *  @return     A valid MPSGraphTensor object.
+ */
+-(MPSGraphTensor *) additionWithPrimaryTensor:(MPSGraphTensor *) primaryTensor
+                              secondaryTensor:(MPSGraphTensor *) secondaryTensor
+                                         name:(NSString * _Nullable) name;
+
+
+
+/*!
+ *  @abstract   Create Subtract op and return the result tensor, it supports broadcasting as well
+ *
+ *  @code
+ *              resultTensor = primaryTensor - secondaryTensor
+ *  @endcode
+ *
+ *  @param      primaryTensor          LHS tensor of the binary Op
+ *  @param      secondaryTensor      RHS tensor of the binary Op
+ *  @param      name                              name for the operation
+ *
+ *  @return     A valid MPSGraphTensor object.
+ */
+-(MPSGraphTensor *) subtractionWithPrimaryTensor:(MPSGraphTensor *) primaryTensor
+                                 secondaryTensor:(MPSGraphTensor *) secondaryTensor
+                                            name:(NSString * _Nullable) name;
+
+
+
+/*!
+ *  @abstract   Create Multiply op and return the result tensor, it supports broadcasting as well
+ *
+ *  @code
+ *              resultTensor = primaryTensor * secondaryTensor
+ *  @endcode
+ *
+ *  @param      primaryTensor          LHS tensor of the binary Op
+ *  @param      secondaryTensor      RHS tensor of the binary Op
+ *  @param      name                              name for the operation
+ *
+ *  @return     A valid MPSGraphTensor object.
+ */
+-(MPSGraphTensor *) multiplicationWithPrimaryTensor:(MPSGraphTensor *) primaryTensor
+                                    secondaryTensor:(MPSGraphTensor *) secondaryTensor
+                                               name:(NSString * _Nullable) name;
+
+/*!
+ *  @abstract   Create Divide op and return the result tensor, it supports broadcasting as well
+ *
+ *  @code
+ *              resultTensor = primaryTensor / secondaryTensor
+ *  @endcode
+ *
+ *  @param      primaryTensor          LHS tensor of the binary Op
+ *  @param      secondaryTensor      RHS tensor of the binary Op
+ *  @param      name                              name for the operation
+ *
+ *  @return     A valid MPSGraphTensor object.
+ */
+-(MPSGraphTensor *) divisionWithPrimaryTensor:(MPSGraphTensor *) primaryTensor
+                              secondaryTensor:(MPSGraphTensor *) secondaryTensor
+                                         name:(NSString * _Nullable) name;
+
+
+
+-(MPSGraphTensor *) moduloWithPrimaryTensor:(MPSGraphTensor *) primaryTensor
+                            secondaryTensor:(MPSGraphTensor *) secondaryTensor
+                                       name:(NSString * _Nullable) name;
+
+
+
+-(MPSGraphTensor *) powerWithPrimaryTensor:(MPSGraphTensor *) primaryTensor
+                           secondaryTensor:(MPSGraphTensor *) secondaryTensor
+                                      name:(NSString * _Nullable) name;
+
+
+
+-(MPSGraphTensor *) minimumWithPrimaryTensor:(MPSGraphTensor *) primaryTensor
+                             secondaryTensor:(MPSGraphTensor *) secondaryTensor
+                                        name:(NSString * _Nullable) name;
+
+
+
+-(MPSGraphTensor *) maximumWithPrimaryTensor:(MPSGraphTensor *) primaryTensor
+                             secondaryTensor:(MPSGraphTensor *) secondaryTensor
+                                        name:(NSString * _Nullable) name;
+
+
+
+-(MPSGraphTensor *) equalWithPrimaryTensor:(MPSGraphTensor *) primaryTensor
+                           secondaryTensor:(MPSGraphTensor *) secondaryTensor
+                                      name:(NSString * _Nullable) name;
+
+
+
+-(MPSGraphTensor *) notEqualWithPrimaryTensor:(MPSGraphTensor *) primaryTensor
+                              secondaryTensor:(MPSGraphTensor *) secondaryTensor
+                                         name:(NSString * _Nullable) name;
+
+
+
+-(MPSGraphTensor *) lessThanWithPrimaryTensor:(MPSGraphTensor *) primaryTensor
+                              secondaryTensor:(MPSGraphTensor *) secondaryTensor
+                                         name:(NSString * _Nullable) name;
+
+
+
+-(MPSGraphTensor *) lessThanOrEqualToWithPrimaryTensor:(MPSGraphTensor *) primaryTensor
+                                       secondaryTensor:(MPSGraphTensor *) secondaryTensor
+                                                  name:(NSString * _Nullable) name;
+
+
+
+-(MPSGraphTensor *) greaterThanWithPrimaryTensor:(MPSGraphTensor *) primaryTensor
+                                 secondaryTensor:(MPSGraphTensor *) secondaryTensor
+                                            name:(NSString * _Nullable) name;
+
+
+
+-(MPSGraphTensor *) greaterThanOrEqualToWithPrimaryTensor:(MPSGraphTensor *) primaryTensor
+                                          secondaryTensor:(MPSGraphTensor *) secondaryTensor
+                                                     name:(NSString * _Nullable) name;
+
+
+
+-(MPSGraphTensor *) logicalANDWithPrimaryTensor:(MPSGraphTensor *) primaryTensor
+                                secondaryTensor:(MPSGraphTensor *) secondaryTensor
+                                           name:(NSString * _Nullable) name;
+
+
+
+-(MPSGraphTensor *) logicalORWithPrimaryTensor:(MPSGraphTensor *) primaryTensor
+                               secondaryTensor:(MPSGraphTensor *) secondaryTensor
+                                          name:(NSString * _Nullable) name;
+
+
+
+-(MPSGraphTensor *) logicalNANDWithPrimaryTensor:(MPSGraphTensor *) primaryTensor
+                                 secondaryTensor:(MPSGraphTensor *) secondaryTensor
+                                            name:(NSString * _Nullable) name;
+
+
+
+-(MPSGraphTensor *) logicalNORWithPrimaryTensor:(MPSGraphTensor *) primaryTensor
+                                secondaryTensor:(MPSGraphTensor *) secondaryTensor
+                                           name:(NSString * _Nullable) name;
+
+
+
+-(MPSGraphTensor *) logicalXORWithPrimaryTensor:(MPSGraphTensor *) primaryTensor
+                                secondaryTensor:(MPSGraphTensor *) secondaryTensor
+                                           name:(NSString * _Nullable) name;
+
+
+
+-(MPSGraphTensor *) logicalXNORWithPrimaryTensor:(MPSGraphTensor *) primaryTensor
+                                 secondaryTensor:(MPSGraphTensor *) secondaryTensor
+                                            name:(NSString * _Nullable) name;
+
+
+
+-(MPSGraphTensor *) aTan2WithPrimaryTensor:(MPSGraphTensor *) primaryTensor
+                           secondaryTensor:(MPSGraphTensor *) secondaryTensor
+                                      name:(NSString * _Nullable) name;
+
+
+
+
+#pragma mark - TernaryArithmeticOps
+
+-(MPSGraphTensor *) selectWithPredicateTensor:(MPSGraphTensor *) predicateTensor
+                          truePredicateTensor:(MPSGraphTensor *) truePredicateTensor
+                         falsePredicateTensor:(MPSGraphTensor *) falseSelectTensor
+                                         name:(NSString * _Nullable) name;
+
+
+-(MPSGraphTensor *) clampWithTensor:(MPSGraphTensor *) tensor
+                     minValueTensor:(MPSGraphTensor *) minValueTensor
+                     maxValueTensor:(MPSGraphTensor *) maxValueTensor
+                               name:(NSString * _Nullable) name;
+
+
+@end
+
+NS_ASSUME_NONNULL_END
+
+#endif /* MPSGraphArithmeticOps_h */
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShadersGraph.framework/Headers/MPSGraphAutomaticDifferentiation.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShadersGraph.framework/Headers/MPSGraphAutomaticDifferentiation.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShadersGraph.framework/Headers/MPSGraphAutomaticDifferentiation.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShadersGraph.framework/Headers/MPSGraphAutomaticDifferentiation.h	2020-06-18 10:47:06.000000000 -0400
@@ -0,0 +1,36 @@
+//
+//  MPSGraphAutomaticDifferentiation.h
+//  MPSGraph
+//
+//  Created on 3/28/20.
+//  Copyright © 2020 Apple Inc. All rights reserved.
+//
+
+#ifndef MPSGraphGradientOps_h
+#define MPSGraphGradientOps_h
+
+#import <MetalPerformanceShadersGraph/MPSGraph.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+@interface MPSGraph(MPSGraphGradientOps)
+
+/*!
+ * @abstract   Calculates partial derviative of primaryTensor wrt secondaryTensor
+ *
+ * @param      primaryTensor            tensor to be differentiated (numerator)
+ * @param      tensors                         tensors to do the differentiation with (denominator)
+ * @param      name                               name for the gradient operation
+ *
+ * @return     A valid MPSGraphTensor dictionary object containing partial derivative d(primaryTensor)/d(secondaryTensor) for each tensor as key
+ */
+-(NSDictionary<MPSGraphTensor *, MPSGraphTensor *> *) gradientForPrimaryTensor:(MPSGraphTensor *) primaryTensor
+                                                                   withTensors:(NSArray<MPSGraphTensor *> *) tensors
+                                                                          name:(NSString * _Nullable) name;
+
+@end
+
+NS_ASSUME_NONNULL_END
+
+
+#endif /* MPSGraphGradientOps_h */
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShadersGraph.framework/Headers/MPSGraphConvolutionOps.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShadersGraph.framework/Headers/MPSGraphConvolutionOps.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShadersGraph.framework/Headers/MPSGraphConvolutionOps.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShadersGraph.framework/Headers/MPSGraphConvolutionOps.h	2020-06-09 03:22:37.000000000 -0400
@@ -0,0 +1,95 @@
+//
+//  MPSGraphConvolutionOps.h
+//  MetalPerformanceShadersGraph
+//
+//  Created on 12/20/19.
+//  Copyright © 2019 Apple Inc. All rights reserved.
+//
+
+#ifndef MPSGraphConvolutionOps_h
+#define MPSGraphConvolutionOps_h
+
+#import <MetalPerformanceShadersGraph/MPSGraph.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+@interface MPSGraphConvolution2DOpDescriptor : NSObject<NSCopying>
+
+
+@property (readwrite, nonatomic) NSUInteger strideInX;
+@property (readwrite, nonatomic) NSUInteger strideInY;
+@property (readwrite, nonatomic) NSUInteger dilationRateInX;
+@property (readwrite, nonatomic) NSUInteger dilationRateInY;
+
+@property (readwrite, nonatomic) NSUInteger paddingLeft;
+@property (readwrite, nonatomic) NSUInteger paddingRight;
+@property (readwrite, nonatomic) NSUInteger paddingTop;
+@property (readwrite, nonatomic) NSUInteger paddingBottom;
+
+@property (readwrite, nonatomic) MPSGraphPaddingStyle paddingStyle;
+@property (readwrite, nonatomic) MPSGraphTensorNamedDataLayout dataLayout;
+@property (readwrite, nonatomic) MPSGraphTensorNamedDataLayout weightsLayout;
+
+/*! @property   groups
+ *  @discussion groups of the operation
+ */
+@property (readwrite, nonatomic) NSUInteger groups;
+
+
++(nullable instancetype) descriptorWithStrideInX:(NSUInteger) strideInX
+                                       strideInY:(NSUInteger) strideInY
+                                 dilationRateInX:(NSUInteger) dilationRateInX
+                                 dilationRateInY:(NSUInteger) dilationRateInY
+                                          groups:(NSUInteger) groups
+                                     paddingLeft:(NSUInteger) paddingLeft
+                                    paddingRight:(NSUInteger) paddingRight
+                                      paddingTop:(NSUInteger) paddingTop
+                                   paddingBottom:(NSUInteger) paddingBottom
+                                    paddingStyle:(MPSGraphPaddingStyle) paddingStyle
+                                      dataLayout:(MPSGraphTensorNamedDataLayout) dataLayout
+                                   weightsLayout:(MPSGraphTensorNamedDataLayout) weightsLayout;
+
++(nullable instancetype) descriptorWithStrideInX:(NSUInteger) strideInX
+                                       strideInY:(NSUInteger) strideInY
+                                 dilationRateInX:(NSUInteger) dilationRateInX
+                                 dilationRateInY:(NSUInteger) dilationRateInY
+                                          groups:(NSUInteger) groups
+                                    paddingStyle:(MPSGraphPaddingStyle) paddingStyle
+                                      dataLayout:(MPSGraphTensorNamedDataLayout) dataLayout
+                                   weightsLayout:(MPSGraphTensorNamedDataLayout) weightsLayout;
+
+
+-(void) setExplicitPaddingWithPaddingLeft:(NSUInteger) paddingLeft
+                             paddingRight:(NSUInteger) paddingRight
+                               paddingTop:(NSUInteger) paddingTop
+                            paddingBottom:(NSUInteger) paddingBottom;
+
+
+@end
+
+@interface MPSGraph(MPSGraphConvolutionOps)
+
+
+
+-(MPSGraphTensor *) convolution2DWithSourceTensor:(MPSGraphTensor *) sourceTensor
+                                    weightsTensor:(MPSGraphTensor *) weightsTensor
+                                       descriptor:(MPSGraphConvolution2DOpDescriptor *) descriptor
+                                             name:(NSString * _Nullable) name;
+
+-(MPSGraphTensor *) convolution2DDataGradientWithIncomingGradientTensor:(MPSGraphTensor *) incomingGradientTensor
+                                                          weightsTensor:(MPSGraphTensor *) weightsTensor
+                                                            outputShape:(MPSShape *) outputShape
+                                           forwardConvolutionDescriptor:(MPSGraphConvolution2DOpDescriptor *) forwardConvolutionDescriptor
+                                                                   name:(NSString * _Nullable) name;
+
+-(MPSGraphTensor *) convolution2DWeightsGradientWithIncomingGradientTensor:(MPSGraphTensor *) incomingGradientTensor
+                                                              sourceTensor:(MPSGraphTensor *) sourceTensor
+                                                               outputShape:(MPSShape *) outputShape
+                                              forwardConvolutionDescriptor:(MPSGraphConvolution2DOpDescriptor *) forwardConvolutionDescriptor
+                                                                      name:(NSString * _Nullable) name;
+
+@end
+
+NS_ASSUME_NONNULL_END
+
+#endif /* MPSGraphConvolutionOps_h */
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShadersGraph.framework/Headers/MPSGraphConvolutionTransposeOps.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShadersGraph.framework/Headers/MPSGraphConvolutionTransposeOps.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShadersGraph.framework/Headers/MPSGraphConvolutionTransposeOps.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShadersGraph.framework/Headers/MPSGraphConvolutionTransposeOps.h	2020-06-18 10:47:06.000000000 -0400
@@ -0,0 +1,53 @@
+//
+//  Header.h
+//  MetalPerformanceShadersGraph
+//
+//  Created by Inam ur Rahman on 5/15/20.
+//  Copyright © 2020 Dhruv Saksena. All rights reserved.
+//
+
+#ifndef MPSGraphConvolutionTransposeOps_h
+#define MPSGraphConvolutionTransposeOps_h
+
+#import <MetalPerformanceShadersGraph/MPSGraphConvolutionOps.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+@interface MPSGraph(MPSGraphConvolutionTransposeOps)
+
+/*! Convolution Tranpose op is exactly the same as convolution gradint with respect to input image (convolution2DDataGradient)
+ *  Weights tensor and source tensors are interpreted as they are in convolution2DDataGradientWithIncomingGradient. For example
+ *  if weightsTensor layout is HWIO, inner most (fastest moving) dimension, denoted by O here should be equal to inputFeatureChannels i.e. number of channels in source tensor
+ *  and next fasted moving dimension denoated by I is equal to number of channels in returns (destination) tensor outputFeatureChannels.
+ *  TensorFlow interprets the weights tensor same way excpet that it states weights are in HWOI format. We dont define another weights format enum
+ *  rather we reinterpret HWIO just like TensorFlow does for gradient with data. 
+ *  Normally in auto encoder, convoluton transpose
+ *  is associated with regular convolution i.e. convolution downsamples by stride s and convolution tranpose upsamples by factor s. In that case, convolution
+ *  transpose can map same source size to multiple destination sizes. The relationship between sourceWidth and destinationWidth is
+ *                     (sourceWidth - 1) * stride + 1 + (kernelWidth - 1) * dilationRate <= destinationWidth + paddingLeft + paddingRight
+ *  so there are stride -1 destinationWidth that give same sourceWidth. In order to disambiguate, outputShape parameter is used. This is what TensorFlow does.
+ *  PyTourch takes additional outputPadding that is applied to destination size.
+ */
+-(MPSGraphTensor *) convolutionTranspose2DWithSourceTensor:(MPSGraphTensor *) source
+                                             weightsTensor:(MPSGraphTensor *) weights
+                                               outputShape:(MPSShape*) outputShape
+                                                descriptor:(MPSGraphConvolution2DOpDescriptor *) descriptor
+                                                      name:(NSString * _Nullable) name;
+
+-(MPSGraphTensor *) convolutionTranspose2DDataGradientWithIncomingGradientTensor:(MPSGraphTensor *) ncomingGradientTensor
+                                                                   weightsTensor:(MPSGraphTensor *) weightsTensor
+                                                                     outputShape:(MPSShape *) outputShape
+                                                    forwardConvolutionDescriptor:(MPSGraphConvolution2DOpDescriptor *) forwardConvolutionDescriptor
+                                                                            name:(NSString * _Nullable) name;
+
+-(MPSGraphTensor *) convolutionTranspose2DWeightsGradientWithIncomingGradientTensor:(MPSGraphTensor *) incomingGradientTensor
+                                                                       sourceTensor:(MPSGraphTensor *) sourceTensor
+                                                                        outputShape:(MPSShape *) outputShape
+                                                       forwardConvolutionDescriptor:(MPSGraphConvolution2DOpDescriptor *) forwardConvolutionDescriptor
+                                                                               name:(NSString * _Nullable) name;
+
+@end
+
+NS_ASSUME_NONNULL_END
+
+#endif /* Header_h */
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShadersGraph.framework/Headers/MPSGraphCore.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShadersGraph.framework/Headers/MPSGraphCore.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShadersGraph.framework/Headers/MPSGraphCore.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShadersGraph.framework/Headers/MPSGraphCore.h	2020-06-18 10:43:12.000000000 -0400
@@ -0,0 +1,96 @@
+//
+//  MPSGraphCore.h
+//  MetalPerformanceShadersGraph
+//
+//  Created on 11/10/19.
+//  Copyright © 2019 Apple Inc. All rights reserved.
+//
+
+#ifndef MPSGraphCore_h
+#define MPSGraphCore_h
+
+#import <Foundation/Foundation.h>
+#import <MetalPerformanceShaders/MetalPerformanceShaders.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+@interface MPSGraphShapedType: NSObject<NSCopying>
+
+/*! @property   shape
+ *  @discussion shape of the shapedType
+ */
+@property (readwrite, nullable, copy, atomic) MPSShape *shape;
+
+/*! @property   dataType
+ *  @discussion dataType of the shapedType
+ */
+@property (readwrite, atomic) MPSDataType dataType;
+
+/*! @abstract   Initialize an MPSGraphShapedType
+ *  @param      shape  The MPSShape
+ *  @param      dataType  The dataType of the shaped type
+ *  @return     A valid MPSGraphShapedType, or nil if allocation failure.
+ */
+-(instancetype) initWithShape:(MPSShape * _Nullable) shape
+                     dataType:(MPSDataType) dataType;
+
+-(BOOL)isEqualTo:(MPSGraphShapedType * _Nullable)object;
+
+@end
+
+/*!
+ *  @typedef    MPSGraphTensorNamedDataLayout
+ *  @abstract   Tensor Layout
+ *
+ *  @constant   MPSGraphTensorNamedDataLayoutNCHW           LayoutNCHW
+ *  @constant   MPSGraphTensorNamedDataLayoutNHWC           LayoutNHWC
+ *  @constant   MPSGraphTensorNamedDataLayoutOIHW            LayoutOIHW
+ *  @constant   MPSGraphTensorNamedDataLayoutHWIO            LayoutHWIO
+ *  @constant   MPSGraphTensorNamedDataLayoutCHW             LayoutCHW
+ *  @constant   MPSGraphTensorNamedDataLayoutHWC             LayoutHWC
+ *  @constant   MPSGraphTensorNamedDataLayoutHW                LayoutHW
+ */
+typedef NS_ENUM(NSUInteger, MPSGraphTensorNamedDataLayout)
+{
+    MPSGraphTensorNamedDataLayoutNCHW       MPS_ENUM_AVAILABLE_STARTING(macos(10.16), ios(14.0), tvos(14.0)) MPS_SWIFT_NAME(NCHW)   =  0L,
+    MPSGraphTensorNamedDataLayoutNHWC       MPS_ENUM_AVAILABLE_STARTING(macos(10.16), ios(14.0), tvos(14.0))                        =  1L,
+    MPSGraphTensorNamedDataLayoutOIHW       MPS_ENUM_AVAILABLE_STARTING(macos(10.16), ios(14.0), tvos(14.0))                        =  2L,
+    MPSGraphTensorNamedDataLayoutHWIO       MPS_ENUM_AVAILABLE_STARTING(macos(10.16), ios(14.0), tvos(14.0))                        =  3L,
+    MPSGraphTensorNamedDataLayoutCHW        MPS_ENUM_AVAILABLE_STARTING(macos(10.16), ios(14.0), tvos(14.0))                        =  4L,
+    MPSGraphTensorNamedDataLayoutHWC        MPS_ENUM_AVAILABLE_STARTING(macos(10.16), ios(14.0), tvos(14.0))                        =  5L,
+    MPSGraphTensorNamedDataLayoutHW         MPS_ENUM_AVAILABLE_STARTING(macos(10.16), ios(14.0), tvos(14.0))                        =  6L,
+};
+
+/*!
+ *  @typedef    MPSGraphPaddingStyle
+ *  @abstract   Tensor Layout
+ *
+ *  @constant   MPSGraphPaddingStyleExplicit                 Explicit
+ *  @constant   MPSGraphPaddingStyleTF_SAME           TF_SAME
+ *  @constant   MPSGraphPaddingStyleTF_VALID           TF_VALID
+ */
+typedef NS_ENUM(NSUInteger, MPSGraphPaddingStyle)
+{
+    MPSGraphPaddingStyleExplicit       MPS_ENUM_AVAILABLE_STARTING(macos(10.16), ios(14.0), tvos(14.0)) MPS_SWIFT_NAME(explicit)   =  0L,
+    MPSGraphPaddingStyleTF_VALID       MPS_ENUM_AVAILABLE_STARTING(macos(10.16), ios(14.0), tvos(14.0))                            =  1L,
+    MPSGraphPaddingStyleTF_SAME        MPS_ENUM_AVAILABLE_STARTING(macos(10.16), ios(14.0), tvos(14.0))                            =  2L,
+};
+
+/*!
+ *  @typedef    MPSGraphPaddingMode
+ *  @abstract   Tensor Padding mode
+ *
+ *  @constant   MPSGraphPaddingModeConstant                 Constant
+ *  @constant   MPSGraphPaddingModeReflect                    Reflect
+ *  @constant   MPSGraphPaddingModeSymmetric              Symmetric
+ */
+typedef NS_ENUM(NSInteger, MPSGraphPaddingMode)
+{
+    MPSGraphPaddingModeConstant     MPS_ENUM_AVAILABLE_STARTING(macos(10.16), ios(14.0), tvos(14.0)) MPS_SWIFT_NAME(constant) =  0L,
+    MPSGraphPaddingModeReflect      MPS_ENUM_AVAILABLE_STARTING(macos(10.16), ios(14.0), tvos(14.0))                          =  1L,
+    MPSGraphPaddingModeSymmetric    MPS_ENUM_AVAILABLE_STARTING(macos(10.16), ios(14.0), tvos(14.0))                          =  2L,
+};
+
+NS_ASSUME_NONNULL_END
+
+#endif /* MPSGraphCore_h */
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShadersGraph.framework/Headers/MPSGraphDevice.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShadersGraph.framework/Headers/MPSGraphDevice.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShadersGraph.framework/Headers/MPSGraphDevice.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShadersGraph.framework/Headers/MPSGraphDevice.h	2020-06-18 10:47:06.000000000 -0400
@@ -0,0 +1,50 @@
+//
+//  MPSGraphDevice.h
+//  MetalPerformanceShadersGraph
+//
+//  Created on 11/12/19.
+//  Copyright © 2019 Apple Inc. All rights reserved.
+//
+
+#ifndef MPSGraphDevice_h
+#define MPSGraphDevice_h
+
+#import <MetalPerformanceShadersGraph/MPSGraphCore.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+/*!
+ *  @typedef    MPSGraphDeviceType
+ *  @abstract   Device type, Metal
+ *
+ *  @constant   MPSGraphDeviceTypeMetal           Device of type Metal
+ */
+typedef NS_ENUM(uint32_t, MPSGraphDeviceType)
+{
+    MPSGraphDeviceTypeMetal                            MPS_ENUM_AVAILABLE_STARTING(macos(10.16), ios(14.0), tvos(14.0)) MPS_SWIFT_NAME(metal)  =   0L,
+};
+
+@interface MPSGraphDevice : NSObject
+
+/*! @property   deviceType
+ */
+@property (readonly, nonatomic) MPSGraphDeviceType type;
+
+/*! @property   metalDevice
+ *  @discussion if deviceType GPU then returns MTLDevice or nil
+ */
+@property (readonly, nonatomic, nullable) id<MTLDevice> metalDevice;
+
+/*!
+ *  @abstract   Creates a MEtal MPSGraphDevice from a MTLDevice
+ *
+ *  @param      metalDevice                                           MTLDevice to create an MPSGraphDevice from
+ *  @return     A valid MPSGraphDevice
+ */
++(instancetype) deviceWithMTLDevice:(id<MTLDevice>) metalDevice;
+
+@end
+
+NS_ASSUME_NONNULL_END
+
+#endif /* MPSGraphDevice_h */
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShadersGraph.framework/Headers/MPSGraphGatherNDOps.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShadersGraph.framework/Headers/MPSGraphGatherNDOps.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShadersGraph.framework/Headers/MPSGraphGatherNDOps.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShadersGraph.framework/Headers/MPSGraphGatherNDOps.h	2020-06-18 10:47:06.000000000 -0400
@@ -0,0 +1,53 @@
+//
+//  MPSGatherNDOps.h
+//  MPSGraph
+//
+//  Created by Chris Bayley on 3/10/20.
+//  Copyright © 2020 Dhruv Saksena. All rights reserved.
+//
+
+#ifndef MPSGatherNDOps_h
+#define MPSGatherNDOps_h
+
+NS_ASSUME_NONNULL_BEGIN
+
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
+NS_ASSUME_NONNULL_END
+
+#endif /* MPSGatherNDOps_h */
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShadersGraph.framework/Headers/MPSGraphGatherOps.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShadersGraph.framework/Headers/MPSGraphGatherOps.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShadersGraph.framework/Headers/MPSGraphGatherOps.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShadersGraph.framework/Headers/MPSGraphGatherOps.h	2020-06-18 10:47:06.000000000 -0400
@@ -0,0 +1,57 @@
+//
+//  MPSGatherOps.h
+//  MPSGraph
+//
+//  Created by Chris Bayley on 3/10/20.
+//  Copyright © 2020 Dhruv Saksena. All rights reserved.
+//
+
+#ifndef MPSGatherOps_h
+#define MPSGatherOps_h
+
+NS_ASSUME_NONNULL_BEGIN
+
+@interface MPSGraph(GatherOps)
+
+/*!
+ *  @abstract   Create Gather op and return the result tensor
+ *  @discussion Gathers the values in updatesTensor to the result tensor along the indices in indicesTensor.
+ *              The gather is defined as
+ *              @code
+ *              B = batchDims
+ *              U = updates.rank
+ *              P = res.rank
+ *              Q = inds.rank
+ *
+ *              res[p_{0},...p_{axis-1},                               i_{B},...,i_{Q}, ...,p_{axis+1},...,p{U-1}] =
+ *              updates[p_{0},...p_{axis-1}, indices[p_{0},...,p_{B-1},i_{B},...,i_{Q}, ...,p_{axis+1},...,p{U-1}]
+ *
+ *              @endcode
+ *              The tensors have the following shape requirements
+ *              @code
+ *              P = Q-B + U-1
+ *              indices.shape[0:B] = updates.shape[0:B] = res.shape[0:B]
+ *              res.shape[0:axis] = updates.shape[0:axis]
+ *              res.shape[axis:axis+Q-B] = indices.shape[B:]
+ *              res.shape[axis+1+Q-B:] = updates.shape[axis+1:]
+ *              @endcode
+ *
+ *  @param      updatesTensor      Tensor containing slices to be inserted into the result tensor
+ *  @param      indicesTensor      Tensor containg the updates indices to read slices from
+ *  @param      axis                          The dimension on which to perform the gather
+ *  @param      batchDimensions  The number of batch dimensions
+ *  @param      name                          The name for the operation
+ *
+ *  @return     A valid MPSGraphTensor object
+*/
+-(MPSGraphTensor *) gatherWithUpdatesTensor:(MPSGraphTensor *) updatesTensor
+                              indicesTensor:(MPSGraphTensor *) indicesTensor
+                                       axis:(NSUInteger) axis
+                            batchDimensions:(NSUInteger) batchDimensions
+                                       name:(NSString * _Nullable) name;
+
+@end
+
+NS_ASSUME_NONNULL_END
+
+#endif /* MPSGatherOps_h */
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShadersGraph.framework/Headers/MPSGraphLossOps.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShadersGraph.framework/Headers/MPSGraphLossOps.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShadersGraph.framework/Headers/MPSGraphLossOps.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShadersGraph.framework/Headers/MPSGraphLossOps.h	2020-06-18 10:47:07.000000000 -0400
@@ -0,0 +1,72 @@
+//
+//  MPSGraphLossOps.h
+//  MPSGraph
+//
+//  Created on 3/27/20.
+//  Copyright © 2020 Apple Inc. All rights reserved.
+//
+
+#ifndef MPSGraphLossOps_h
+#define MPSGraphLossOps_h
+
+#import <MetalPerformanceShadersGraph/MPSGraph.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+/*!
+ *  @typedef    MPSGraphLossReductionType
+ *  @abstract   Options to be utilized by the graph
+ *
+ *  @constant   MPSGraphLossReductionTypeAxis                                   No Reductions
+ *  @constant   MPSGraphLossReductionTypeSum                                    ReduceSum down to a scalar
+ */
+typedef NS_ENUM(uint64_t, MPSGraphLossReductionType)
+{
+    MPSGraphLossReductionTypeAxis                                            MPS_ENUM_AVAILABLE_STARTING(macos(10.16), ios(14.0), tvos(14.0)) MPS_SWIFT_NAME(none) =   0,
+    MPSGraphLossReductionTypeSum                                             MPS_ENUM_AVAILABLE_STARTING(macos(10.16), ios(14.0), tvos(14.0))                      =   1L,
+};
+
+@interface MPSGraph(MPSGraphLossOps)
+
+/*!
+ * @abstract   Create a softmax cross entropy loss op and return the result tensor
+ *
+ *
+ * @param      sourceTensor                 sourceTensor
+ * @param      labelsTensor                 labelsTensor
+ * @param      axis               axis over which loss reuction happens
+ * @param      reductionType               reductionType which reduces across all other axes
+ * @param      name                                   name for the operation
+ *
+ * @return     A valid MPSGraphTensor object.
+ */
+-(MPSGraphTensor *) softMaxCrossEntropyLossWithSourceTensor:(MPSGraphTensor *) sourceTensor
+                                               labelsTensor:(MPSGraphTensor *) labelsTensor
+                                                       axis:(NSInteger) axis
+                                              reductionType:(MPSGraphLossReductionType) reductionType
+                                                       name:(NSString * _Nullable) name;
+
+/*!
+ * @abstract   Create a softmax cross entropy loss op and return the result tensor
+ *
+ * @param      gradientTensor            gradientTensor
+ * @param      sourceTensor                 sourceTensor
+ * @param      labelsTensor                 labelsTensor
+ * @param      axis               axis over which loss reuction happens
+ * @param      reductionType               reductionType which reduces across all other axes
+ * @param      name                                   name for the operation
+ *
+ * @return     A valid MPSGraphTensor object.
+ */
+-(MPSGraphTensor *) softMaxCrossEntropyGradientWithIncomingGradientTensor:(MPSGraphTensor *) gradientTensor
+                                                             sourceTensor:(MPSGraphTensor *) sourceTensor
+                                                             labelsTensor:(MPSGraphTensor *) labelsTensor
+                                                                     axis:(NSInteger) axis
+                                                            reductionType:(MPSGraphLossReductionType) reductionType
+                                                                     name:(NSString * _Nullable) name;
+
+@end
+
+NS_ASSUME_NONNULL_END
+
+#endif /* MPSGraphLossOps_h */
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShadersGraph.framework/Headers/MPSGraphMatrixMultiplicationOps.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShadersGraph.framework/Headers/MPSGraphMatrixMultiplicationOps.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShadersGraph.framework/Headers/MPSGraphMatrixMultiplicationOps.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShadersGraph.framework/Headers/MPSGraphMatrixMultiplicationOps.h	2020-06-18 10:47:07.000000000 -0400
@@ -0,0 +1,43 @@
+//
+//  MPSGraphMatrixMultiplicationOps.h
+//  MetalPerformanceShadersGraph
+//
+//  Created on 12/8/19.
+//  Copyright © 2019 Apple Inc. All rights reserved.
+//
+
+#ifndef MPSGraphMatrixMultiplicationOps_h
+#define MPSGraphMatrixMultiplicationOps_h
+
+#import <MetalPerformanceShadersGraph/MPSGraph.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+@interface MPSGraph(MPSGraphMatrixMultiplicationOps)
+
+/*!
+ *  @abstract   Create  MatMul op and return the result tensor, it supports broadcasting as well
+ *
+ *  @code
+ *              resultTensor = matmul(primaryTensor, secondaryTensor)
+ *  @endcode
+ *
+ *  @param      primaryTensor          LHS tensor of the binary Op
+ *  @param      secondaryTensor      RHS tensor of the binary Op
+ *  @param      name                              name for the operation
+ *
+ *  @return     A valid MPSGraphTensor object.
+ */
+-(MPSGraphTensor *) matrixMultiplicationWithPrimaryTensor:(MPSGraphTensor *) primaryTensor
+                                          secondaryTensor:(MPSGraphTensor *) secondaryTensor
+                                                     name:(NSString * _Nullable) name
+MPS_SWIFT_NAME(matrixMultiplication(primaryTensor:secondaryTensor:name));
+
+
+
+@end
+
+
+NS_ASSUME_NONNULL_END
+
+#endif /* MPSGraphMatrixMultiplicationOps_h */
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShadersGraph.framework/Headers/MPSGraphMemoryOps.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShadersGraph.framework/Headers/MPSGraphMemoryOps.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShadersGraph.framework/Headers/MPSGraphMemoryOps.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShadersGraph.framework/Headers/MPSGraphMemoryOps.h	2020-06-18 10:47:06.000000000 -0400
@@ -0,0 +1,85 @@
+//
+//  MPSGraphMemoryOps.h
+//  MetalPerformanceShadersGraph
+//
+//  Created on 11/10/19.
+//  Copyright © 2019 Apple Inc. All rights reserved.
+//
+
+#ifndef MPSGraphMemoryOps_h
+#define MPSGraphMemoryOps_h
+
+#import <MetalPerformanceShadersGraph/MPSGraph.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+@interface MPSGraphVariableOp : MPSGraphOperation
+
+/*! @property   shape
+ *  @discussion shape of the variable
+ */
+@property (readonly, nonnull, nonatomic) MPSShape *shape;
+
+/*! @property   dataType
+ *  @discussion dataType of the variable
+ */
+@property (readonly, nonatomic) MPSDataType dataType;
+
+@end
+
+@interface MPSGraph(MemoryOps)
+
+/*!
+ *  @abstract   Create a placeholder op and return the result tensor
+ *
+ *
+ *  @param      shape                            shape of the output tensor, nil shape will result in an unranked tensor
+ *  @param      dataType                     dataType of the placeholder tensor
+ *  @param      name                              name for the placeholder operation
+ *
+ *  @return     A valid MPSGraphTensor object.
+ */
+-(MPSGraphTensor *) placeholderWithShape:(MPSShape * _Nullable) shape
+                                dataType:(MPSDataType) dataType
+                                    name:(NSString * _Nullable) name;
+
+/*!
+ *  @abstract   Create a placeholder op and return the result tensor
+ *              dataType of the placeholder tensor set to MPSDataTypeFloat32
+ *
+ *  @param      shape                            shape of the output tensor, nil shape will result in an unranked tensor
+ *  @param      name                              name for the placeholder operation
+ *
+ *  @return     A valid MPSGraphTensor object.
+ */
+-(MPSGraphTensor *) placeholderWithShape:(MPSShape * _Nullable) shape
+                                    name:(NSString * _Nullable) name;
+
+-(MPSGraphTensor *) constantWithData:(NSData *) data
+                               shape:(MPSShape *) shape
+                            dataType:(MPSDataType) dataType;
+
+-(MPSGraphTensor *) constantWithScalar:(double) scalar
+                                 shape:(MPSShape *) shape
+                              dataType:(MPSDataType) dataType;
+
+// FIXME: What does this resource tensor output if user targets it?
+-(MPSGraphTensor *) variableWithData:(NSData *) data
+                               shape:(MPSShape *) shape
+                            dataType:(MPSDataType) dataType
+                                name:(NSString * _Nullable) name;
+
+-(MPSGraphTensor *) readVariable:(MPSGraphTensor *) variable
+                            name:(NSString * _Nullable) name;
+
+-(MPSGraphOperation *) assignVariable:(MPSGraphTensor *) variable
+                    withValueOfTensor:(MPSGraphTensor *) tensor
+                                 name:(NSString * _Nullable) name;
+
+
+@end
+
+
+NS_ASSUME_NONNULL_END
+
+#endif /* MPSGraphMemoryOps_h */
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShadersGraph.framework/Headers/MPSGraphNormalizationOps.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShadersGraph.framework/Headers/MPSGraphNormalizationOps.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShadersGraph.framework/Headers/MPSGraphNormalizationOps.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShadersGraph.framework/Headers/MPSGraphNormalizationOps.h	2020-06-09 03:22:37.000000000 -0400
@@ -0,0 +1,119 @@
+//
+//  MPSGraphNormalizationOps.h
+//  MetalPerformanceShadersGraph
+//
+//  Created on 2/7/20.
+//  Copyright © 2020 Apple Inc. All rights reserved.
+//
+
+#ifndef MPSGraphNormalizationOps_h
+#define MPSGraphNormalizationOps_h
+
+#import <MetalPerformanceShadersGraph/MetalPerformanceShadersGraph.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+@interface MPSGraph(MPSGraphNormalizationOps)
+
+/*!
+ * @abstract   Create a mean op and return the result tensor
+ *
+ *
+ * @param      axes                     A list of axes over which to perform the reduction. The order of dimensions goes from the slowest moving at axis=0 to the fastest moving dimension.
+ * @param      name                     name for the placeholder operation
+ *
+ * @return     A valid MPSGraphTensor object.
+*/
+-(MPSGraphTensor *) meanWithTensor:(MPSGraphTensor *) tensor
+                              axes:(NSArray<NSNumber *> *) axes
+                              name:(NSString * _Nullable) name;
+
+/*!
+ * @abstract   Create a variance op when you already have a precomputed mean and return the result tensor
+ *
+ *
+ * @param      axes                   A list of axes over which to perform the reduction such that the order of dimensions goes from the slowest moving at axis=0 to the fastest moving dimension.
+ * @param      name                   name for the placeholder operation
+ *
+ * @return     A valid MPSGraphTensor object.
+*/
+-(MPSGraphTensor *) varianceWithTensor:(MPSGraphTensor *) tensor
+                            meanTensor:(MPSGraphTensor *) meanTensor
+                                  axes:(NSArray<NSNumber *> *) axes
+                                  name:(NSString * _Nullable) name;
+
+/*!
+ * @abstract   Create a variance op and return the result tensor
+ *
+ *
+ * @param      axes                   A list of axes over which to perform the reduction. Tthe order of dimensions goes from the slowest moving at axis=0 to the fastest moving dimension.
+ * @param      name                   name for the placeholder operation
+ *
+ * @return     A valid MPSGraphTensor object.
+*/
+-(MPSGraphTensor *) varianceWithTensor:(MPSGraphTensor *) tensor
+                                  axes:(NSArray<NSNumber *> *) axes
+                                  name:(NSString * _Nullable) name;
+
+/*!
+ * @abstract   Create a batch normalization op and return the result tensor
+ *
+ * @discussion The mean and variance tensors should be outputs of meanWithTensor:axes:name and varianceWithTensor:meanTensor:axes:name.
+ *             Use the axes parameter to achieve different types of normalizations.
+ *             For example (assuming your data is in NxHxWxC format)
+ *                  Batch normalization: axes = [0, 1, 2]
+ *                  Instance normalization: axes = [1, 2]
+ *             Shapes for gamma and beta must match the input data along at least one dimension and will be broadcast along the rest.
+ *             For batch normalization, gamma and beta would typically be 1x1x1xC i.e. one value per channel.
+ *
+ *
+ * @param      meanTensor                     mean
+ * @param      varianceTensor            variance
+ * @param      gamma                                Tensor used to scale the normalized result
+ * @param      beta                                  Tensor used to bias the normalized result
+ * @param      epsilon                            A small value to add to the variance when normalizing the inputs.
+ * @param      name                                   name for the placeholder operation
+ *
+ * @return     A valid MPSGraphTensor object.
+*/
+
+-(MPSGraphTensor *) normalizationWithTensor:(MPSGraphTensor *) tensor
+                                 meanTensor:(MPSGraphTensor *) meanTensor
+                             varianceTensor:(MPSGraphTensor *) varianceTensor
+                                gammaTensor:(MPSGraphTensor * _Nullable) gamma
+                                 betaTensor:(MPSGraphTensor * _Nullable) beta
+                                    epsilon:(float) epsilon
+                                       name:(NSString * _Nullable) name;
+
+
+-(MPSGraphTensor *) normalizationGammaGradientWithIncomingGradientTensor:(MPSGraphTensor *) incomingGradientTensor
+                                                            sourceTensor:(MPSGraphTensor *) sourceTensor
+                                                              meanTensor:(MPSGraphTensor *) meanTensor
+                                                          varianceTensor:(MPSGraphTensor *) varianceTensor
+                                                           reductionAxes:(NSArray<NSNumber *> *) axes
+                                                                 epsilon:(float) epsilon
+                                                                    name:(NSString * _Nullable) name;
+
+-(MPSGraphTensor *) normalizationBetaGradientWithIncomingGradientTensor:(MPSGraphTensor *) incomingGradientTensor
+                                                           sourceTensor:(MPSGraphTensor *) sourceTensor
+                                                          reductionAxes:(NSArray<NSNumber *> *) axes
+                                                                   name:(NSString * _Nullable) name;
+
+-(MPSGraphTensor *) normalizationGradientWithIncomingGradientTensor:(MPSGraphTensor *) incomingGradientTensor
+                                                       sourceTensor:(MPSGraphTensor *) sourceTensor
+                                                         meanTensor:(MPSGraphTensor *) meanTensor
+                                                     varianceTensor:(MPSGraphTensor *) varianceTensor
+                                                        gammaTensor:(MPSGraphTensor * _Nullable) gamma
+                                                gammaGradientTensor:(MPSGraphTensor * _Nullable) gammaGradient
+                                                 betaGradientTensor:(MPSGraphTensor * _Nullable) betaGradient
+                                                      reductionAxes:(NSArray<NSNumber *> *) axes
+                                                            epsilon:(float) epsilon
+                                                               name:(NSString * _Nullable) name;
+
+@end
+
+NS_ASSUME_NONNULL_END
+
+
+#endif /* MPSGraphNormalizationOps_h */
+
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShadersGraph.framework/Headers/MPSGraphOneHotOps.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShadersGraph.framework/Headers/MPSGraphOneHotOps.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShadersGraph.framework/Headers/MPSGraphOneHotOps.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShadersGraph.framework/Headers/MPSGraphOneHotOps.h	2020-06-18 10:47:06.000000000 -0400
@@ -0,0 +1,80 @@
+//
+//  MPSOneHotOps.h
+//  MPSGraph
+//
+//  Created on 3/18/20.
+//  Copyright © 2020 Apple Inc. All rights reserved.
+//
+
+#ifndef MPSOneHotOps_h
+#define MPSOneHotOps_h
+
+#import <MetalPerformanceShadersGraph/MPSGraph.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+@interface MPSGraph(MPSGraphOneHotOps)
+
+/*!
+ *  @abstract   Create  oneHot op and return the result tensor
+ *
+ *  @discussion Creates a tensor of rank equal to the indicesTensor rank + 1.
+ *              A new axis is inserted at the axis specified, or the minor axis if axis is -1.
+ *              The values at the indices in the indicesTensor will have the onValue,
+ *              and all other values will be set to the offValue.
+ *
+ *  @param      indicesTensor            Tensor of indices for on values
+ *  @param      depth                              Depth of the oneHot vector along the axis
+ *  @param      axis                                The axis to insert the new oneHot vector at.
+ *                                 Defaults to -1, the minor axis
+ *  @param      dataType                       MPSDataType of the result tensor
+ *                                 Defaults to MPSDataTypeFloat
+ *  @param      onValue                         The value for indices designated by the indicesTensor. This value must match the specified data type.
+ *                                 Defaults to 1.0f
+ *  @param      offValue                       The value for indices not designated by the indicesTensor. This value must match the specified data type.
+ *                                 Defaults to 0.0f
+ *  @param      name                                Name for the operation
+ *
+ *  @return     A valid MPSGraphTensor object.
+*/
+-(MPSGraphTensor *) oneHotWithIndicesTensor:(MPSGraphTensor *) indicesTensor
+                                      depth:(NSUInteger) depth
+                                       axis:(NSUInteger) axis
+                                   dataType:(MPSDataType) dataType
+                                    onValue:(double) onValue
+                                   offValue:(double) offValue
+                                       name:(NSString * _Nullable) name;
+
+-(MPSGraphTensor *) oneHotWithIndicesTensor:(MPSGraphTensor *) indicesTensor
+                                      depth:(NSUInteger) depth
+                                   dataType:(MPSDataType) dataType
+                                    onValue:(double) onValue
+                                   offValue:(double) offValue
+                                       name:(NSString * _Nullable) name;
+
+-(MPSGraphTensor *) oneHotWithIndicesTensor:(MPSGraphTensor *) indicesTensor
+                                      depth:(NSUInteger) depth
+                                       axis:(NSUInteger) axis
+                                   dataType:(MPSDataType) dataType
+                                       name:(NSString * _Nullable) name;
+
+-(MPSGraphTensor *) oneHotWithIndicesTensor:(MPSGraphTensor *) indicesTensor
+                                      depth:(NSUInteger) depth
+                                       axis:(NSUInteger) axis
+                                       name:(NSString * _Nullable) name;
+
+-(MPSGraphTensor *) oneHotWithIndicesTensor:(MPSGraphTensor *) indicesTensor
+                                      depth:(NSUInteger) depth
+                                   dataType:(MPSDataType) dataType
+                                       name:(NSString * _Nullable) name;
+
+-(MPSGraphTensor *) oneHotWithIndicesTensor:(MPSGraphTensor *) indicesTensor
+                                      depth:(NSUInteger) depth
+                                       name:(NSString * _Nullable) name;
+
+@end
+
+NS_ASSUME_NONNULL_END
+
+
+#endif /* MPSOneHotOps_h */
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShadersGraph.framework/Headers/MPSGraphOperation.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShadersGraph.framework/Headers/MPSGraphOperation.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShadersGraph.framework/Headers/MPSGraphOperation.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShadersGraph.framework/Headers/MPSGraphOperation.h	2020-06-18 10:47:07.000000000 -0400
@@ -0,0 +1,62 @@
+//
+//  MPSGraphOperation.h
+//  MetalPerformanceShadersGraph
+//
+//  Created on 11/10/19.
+//  Copyright © 2019 Apple Inc. All rights reserved.
+//
+
+#ifndef MPSGraphOperation_h
+#define MPSGraphOperation_h
+
+#import <MetalPerformanceShadersGraph/MPSGraphCore.h>
+#import <MetalPerformanceShadersGraph/MPSGraphTensor.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+@class MPSGraph;
+
+/*! @class      MPSGraphOperation
+ *  @abstract   Symbolic representation of a compute operation, all tensors are created, owned and destroyed by the MPSGraph
+ *  @discussion NSCopy will cause a refrence to be taken, this is so NSDictionary can work with the tensor.
+ *              All operations  are created, owned and destroyed by the MPSGraph
+ */
+MPS_CLASS_AVAILABLE_STARTING( macos(10.16), ios(14.0), tvos(14.0))
+@interface MPSGraphOperation : NSObject <NSCopying>
+
+/*! @property   inputTensors
+ *  @discussion inputTensors of the operation
+ */
+@property (readonly, nonnull, nonatomic) NSArray<MPSGraphTensor *> *inputTensors;
+
+/*! @property   outputTensors
+ *  @discussion outputTensors of the operation
+ */
+@property (readonly, nonnull, nonatomic) NSArray<MPSGraphTensor *> *outputTensors;
+
+/*! @property   controlDependencies
+ *  @discussion operations guaranteed to execute before this operation
+ */
+@property (readonly, nonnull, nonatomic) NSMutableArray<MPSGraphOperation *> *controlDependencies;
+
+/*! @property   graph
+ *  @discussion graph on which the operation is defined
+ */
+@property (readonly, nonatomic) MPSGraph *graph;
+
+/*! @property   name
+ *  @discussion name of the operation
+ */
+@property (readonly, nonnull, nonatomic) NSString *name;
+
+/*!
+ *  @brief Unvaiable, please utilize graph methods to create and initialize operations
+ */
+-(instancetype) init NS_UNAVAILABLE;
+
+
+@end
+
+NS_ASSUME_NONNULL_END
+
+#endif /* MPSGraphOperation_h */
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShadersGraph.framework/Headers/MPSGraphOptimizerOps.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShadersGraph.framework/Headers/MPSGraphOptimizerOps.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShadersGraph.framework/Headers/MPSGraphOptimizerOps.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShadersGraph.framework/Headers/MPSGraphOptimizerOps.h	2020-06-18 10:47:06.000000000 -0400
@@ -0,0 +1,44 @@
+//
+//  MPSGraphOptimizerOps.h
+//  MetalPerformanceShadersGraph
+//
+//  Created on 2/4/20.
+//  Copyright © 2020 Apple Inc. All rights reserved.
+//
+
+#ifndef MPSGraphOptimizerOps_h
+#define MPSGraphOptimizerOps_h
+
+#import <MetalPerformanceShadersGraph/MPSGraph.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+
+@interface MPSGraph(MPSGraphOptimizerOps)
+
+/*!
+ *  @abstract      StochasticGradientDescent
+ *  @discussion The StochasticGradientDescent performs a gradient descent
+ *
+ *              variable = variable - (learningRate * g)
+ *
+ *              where,
+ *                g    is gradient of error wrt variable
+ *
+ */
+-(MPSGraphTensor *) stochasticGradientDescentWithLearningRateTensor:(MPSGraphTensor *) learningRateTensor
+                                                       valuesTensor:(MPSGraphTensor *) valuesTensor
+                                                     gradientTensor:(MPSGraphTensor *) gradientTensor
+                                                               name:(NSString * _Nullable) name;
+
+-(MPSGraphOperation *) applyStochasticGradientDescentWithLearningRateTensor:(MPSGraphTensor *) learningRateTensor
+                                                                   variable:(MPSGraphVariableOp *) variable
+                                                             gradientTensor:(MPSGraphTensor *) gradientTensor
+                                                                       name:(NSString * _Nullable) name;
+
+@end
+
+NS_ASSUME_NONNULL_END
+
+
+#endif /* MPSGraphOptimizerOps_h */
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShadersGraph.framework/Headers/MPSGraphPoolingOps.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShadersGraph.framework/Headers/MPSGraphPoolingOps.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShadersGraph.framework/Headers/MPSGraphPoolingOps.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShadersGraph.framework/Headers/MPSGraphPoolingOps.h	2020-06-18 10:43:12.000000000 -0400
@@ -0,0 +1,91 @@
+//
+//  MPSGraphPoolingOps.h
+//  MetalPerformanceShadersGraph
+//
+//  Created on 2/4/20.
+//  Copyright © 2020 Apple Inc. All rights reserved.
+//
+
+#ifndef MPSGraphPoolingOps_h
+#define MPSGraphPoolingOps_h
+
+#import <MetalPerformanceShadersGraph/MPSGraph.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+@interface MPSGraphPooling2DOpDescriptor : NSObject<NSCopying>
+
+/*! @property   groups
+ *  @discussion groups of the operation
+ */
+@property (readwrite, nonatomic) NSUInteger kernelWidth;
+@property (readwrite, nonatomic) NSUInteger kernelHeight;
+
+@property (readwrite, nonatomic) NSUInteger strideInX;
+@property (readwrite, nonatomic) NSUInteger strideInY;
+@property (readwrite, nonatomic) NSUInteger dilationRateInX;
+@property (readwrite, nonatomic) NSUInteger dilationRateInY;
+
+@property (readwrite, nonatomic) NSUInteger paddingLeft;
+@property (readwrite, nonatomic) NSUInteger paddingRight;
+@property (readwrite, nonatomic) NSUInteger paddingTop;
+@property (readwrite, nonatomic) NSUInteger paddingBottom;
+
+@property (readwrite, nonatomic) MPSGraphPaddingStyle paddingStyle;
+@property (readwrite, nonatomic) MPSGraphTensorNamedDataLayout dataLayout;
+
+
++(nullable instancetype) descriptorWithKernelWidth:(NSUInteger) kernelWidth
+                                      kernelHeight:(NSUInteger) kernelHeight
+                                         strideInX:(NSUInteger) strideInX
+                                         strideInY:(NSUInteger) strideInY
+                                   dilationRateInX:(NSUInteger) dilationRateInX
+                                   dilationRateInY:(NSUInteger) dilationRateInY
+                                       paddingLeft:(NSUInteger) paddingLeft
+                                      paddingRight:(NSUInteger) paddingRight
+                                        paddingTop:(NSUInteger) paddingTop
+                                     paddingBottom:(NSUInteger) paddingBottom
+                                      paddingStyle:(MPSGraphPaddingStyle) paddingStyle
+                                        dataLayout:(MPSGraphTensorNamedDataLayout) dataLayout;
+
++(nullable instancetype) descriptorWithKernelWidth:(NSUInteger) kernelWidth
+                                      kernelHeight:(NSUInteger) kernelHeight
+                                         strideInX:(NSUInteger) strideInX
+                                         strideInY:(NSUInteger) strideInY
+                                      paddingStyle:(MPSGraphPaddingStyle) paddingStyle
+                                        dataLayout:(MPSGraphTensorNamedDataLayout) dataLayout;
+
+
+-(void) setExplicitPaddingWithPaddingLeft:(NSUInteger) paddingLeft
+                             paddingRight:(NSUInteger) paddingRight
+                               paddingTop:(NSUInteger) paddingTop
+                            paddingBottom:(NSUInteger) paddingBottom;
+
+@end
+
+@interface MPSGraph(MPSGraphPoolingOps)
+
+-(MPSGraphTensor *) maxPooling2DWithSourceTensor:(MPSGraphTensor *) source
+                                      descriptor:(MPSGraphPooling2DOpDescriptor *) descriptor
+                                            name:(NSString * _Nullable) name;
+
+-(MPSGraphTensor *) maxPooling2DGradientWithGradientTensor:(MPSGraphTensor *) gradient
+                                              sourceTensor:(MPSGraphTensor *) source
+                                                descriptor:(MPSGraphPooling2DOpDescriptor *) descriptor
+                                                      name:(NSString * _Nullable) name;
+
+-(MPSGraphTensor *) avgPooling2DWithSourceTensor:(MPSGraphTensor *) source
+                                      descriptor:(MPSGraphPooling2DOpDescriptor *) descriptor
+                                            name:(NSString * _Nullable) name;
+
+-(MPSGraphTensor *) avgPooling2DGradientWithGradientTensor:(MPSGraphTensor *) gradient
+                                              sourceTensor:(MPSGraphTensor *) source
+                                                descriptor:(MPSGraphPooling2DOpDescriptor *) descriptor
+                                                      name:(NSString * _Nullable) name;
+
+@end
+
+NS_ASSUME_NONNULL_END
+
+
+#endif /* MPSGraphPoolingOps_h */
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShadersGraph.framework/Headers/MPSGraphRandomOps.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShadersGraph.framework/Headers/MPSGraphRandomOps.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShadersGraph.framework/Headers/MPSGraphRandomOps.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShadersGraph.framework/Headers/MPSGraphRandomOps.h	2020-06-18 10:47:06.000000000 -0400
@@ -0,0 +1,30 @@
+//
+//  MPSGraphRandomOps.h
+//  MPSGraph
+//
+//  Created by Dhruv Saksena on 6/1/20.
+//  Copyright © 2020 Dhruv Saksena. All rights reserved.
+//
+
+#ifndef MPSGraphRandomOps_h
+#define MPSGraphRandomOps_h
+
+#import <MetalPerformanceShadersGraph/MPSGraph.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+@interface MPSGraph(MPSGraphRandomOps)
+
+-(MPSGraphTensor *) dropoutTensor:(MPSGraphTensor *) tensor
+                             rate:(double) rate
+                             name:(NSString * _Nullable) name;
+
+-(MPSGraphTensor *) dropoutTensor:(MPSGraphTensor *) tensor
+                       rateTensor:(MPSGraphTensor *) rateTensor
+                             name:(NSString * _Nullable) name;
+
+@end
+
+NS_ASSUME_NONNULL_END
+
+#endif /* MPSGraphRandomOps_h */
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShadersGraph.framework/Headers/MPSGraphReductionOps.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShadersGraph.framework/Headers/MPSGraphReductionOps.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShadersGraph.framework/Headers/MPSGraphReductionOps.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShadersGraph.framework/Headers/MPSGraphReductionOps.h	2020-06-18 10:47:07.000000000 -0400
@@ -0,0 +1,54 @@
+//
+//  MPSGraphReductionOps.h
+//  MetalPerformanceShadersGraph
+//
+//  Created on 12/13/19.
+//  Copyright © 2019 Apple Inc. All rights reserved.
+//
+
+#ifndef MPSGraphReductionOps_h
+#define MPSGraphReductionOps_h
+
+#import <MetalPerformanceShadersGraph/MPSGraph.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+@interface MPSGraph(MPSGraphReductionOps)
+
+-(MPSGraphTensor *) reductionSumWithTensor:(MPSGraphTensor *) tensor
+                                      axis:(NSInteger) axis
+                                      name:(NSString * _Nullable) name;
+
+-(MPSGraphTensor *) reductionSumWithTensor:(MPSGraphTensor *) tensor
+                                      axes:(NSArray<NSNumber *> *)axes
+                                      name:(NSString * _Nullable) name;
+
+-(MPSGraphTensor *) reductionMaximumWithTensor:(MPSGraphTensor *) tensor
+                                          axis:(NSInteger) axis
+                                          name:(NSString * _Nullable) name;
+
+-(MPSGraphTensor *) reductionMaximumWithTensor:(MPSGraphTensor *) tensor
+                                          axes:(NSArray<NSNumber *> *)axes
+                                          name:(NSString * _Nullable) name;
+
+-(MPSGraphTensor *) reductionMinimumWithTensor:(MPSGraphTensor *) tensor
+                                          axis:(NSInteger) axis
+                                          name:(NSString * _Nullable) name;
+
+-(MPSGraphTensor *) reductionMinimumWithTensor:(MPSGraphTensor *) tensor
+                                          axes:(NSArray<NSNumber *> *)axes
+                                          name:(NSString * _Nullable) name;
+
+-(MPSGraphTensor *) reductionProductWithTensor:(MPSGraphTensor *) tensor
+                                          axis:(NSInteger) axis
+                                          name:(NSString * _Nullable) name;
+
+-(MPSGraphTensor *) reductionProductWithTensor:(MPSGraphTensor *) tensor
+                                          axes:(NSArray<NSNumber *> *)axes
+                                          name:(NSString * _Nullable) name;
+
+@end
+
+NS_ASSUME_NONNULL_END
+
+#endif /* MPSGraphReductionOps_h */
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShadersGraph.framework/Headers/MPSGraphResizeOps.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShadersGraph.framework/Headers/MPSGraphResizeOps.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShadersGraph.framework/Headers/MPSGraphResizeOps.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShadersGraph.framework/Headers/MPSGraphResizeOps.h	2020-06-18 10:47:06.000000000 -0400
@@ -0,0 +1,71 @@
+//
+//  MPSGraphResizeOps.h
+//  MPSGraph
+//
+//  Created on 3/13/20.
+//  Copyright © 2020 Apple Inc. All rights reserved.
+//
+
+#ifndef MPSGraphResizeOps_h
+#define MPSGraphResizeOps_h
+
+NS_ASSUME_NONNULL_BEGIN
+
+typedef NS_ENUM(NSUInteger, MPSGraphResizeMode)
+{
+    MPSGraphResizeNearest        MPS_ENUM_AVAILABLE_STARTING(macos(10.16), ios(14.0), tvos(14.0)) MPS_SWIFT_NAME(explicit)  =  0L,
+    MPSGraphResizeBilinear       MPS_ENUM_AVAILABLE_STARTING(macos(10.16), ios(14.0), tvos(14.0))                           =  1L,
+};
+
+@interface MPSGraph(MPSGraphResizeOps)
+
+/*!
+ *  @abstract   Create Resize op and return the result tensor
+ *  @discussion Resamples input images to given size. Result images will be distorted if size is of different aspect ratio.
+ *              Resize supports the following modes:
+ *                  Nearest Neighnor - values are interpolated using the closest neighbor pixel
+ *                  Bilinear - values are computed using bilinear interpolation of 4 neighboring pixels
+ *
+ *              Destination indices are computed using direct index scaling by default, with no offset added.
+ *              If the centerResult parameter is true, the destination indices will be scaled and shifted to be centered
+ *              on the input image.
+ *              If the alignCorners parameter is true, the corners of the result images will match the input images.
+ *              Scaling will be modified to a factor of (size - 1) / (inputSize - 1). When alignCorners is true, the
+ *              centerResult parameter does nothing.
+ *
+ *              In order to achieve the same behavior as OpenCV's resize and TensorFlowV2's resize,
+ *              @code
+ *                  centerResult = YES;
+ *                  alginCorners = NO;
+ *              @endcode
+ *
+ *              To achieve the same behavior as TensorFlowV1 resize
+ *              @code
+ *                  centerResult = NO;
+ *              @endcode
+ *
+ *  @param      imagesTensor    Tensor containing input images.
+ *  @param      size                      A 2-element shape as [newHeight, newWidth]
+ *  @param      mode                      The resampling mode to use.
+ *  @param      centerResult    Controls if the result image is centered on the input image. When NO, the result will have the top left corner aligned
+ *  @param      alignCorners    When YES, the result image will have the same value as the input image in the corners
+ *  @param      layout                  Specifies what layout the provided tensor is in. The returned tensor will follow the same layout.
+ *                            Valid layouts are NHWC, NCHW, HWC, CHW, and HW.
+ *  @param      name                      The name for the operation
+ *
+ *  @return     A valid MPSGraphTensor object
+ */
+-(MPSGraphTensor *) resizeTensor:(MPSGraphTensor *) imagesTensor
+                            size:(MPSShape *) size
+                            mode:(MPSGraphResizeMode) mode
+                    centerResult:(BOOL) centerResult
+                    alignCorners:(BOOL) alignCorners
+                          layout:(MPSGraphTensorNamedDataLayout) layout
+                            name:(NSString * _Nullable) name;
+
+@end
+
+NS_ASSUME_NONNULL_END
+
+
+#endif /* MPSGraphResizeOps_h */
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShadersGraph.framework/Headers/MPSGraphScatterNDOps.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShadersGraph.framework/Headers/MPSGraphScatterNDOps.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShadersGraph.framework/Headers/MPSGraphScatterNDOps.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShadersGraph.framework/Headers/MPSGraphScatterNDOps.h	2020-06-18 10:47:07.000000000 -0400
@@ -0,0 +1,55 @@
+//
+//  MPSScatterNDOps.h
+//  MPSGraph
+//
+//  Created by Chris Bayley on 3/6/20.
+//  Copyright © 2020 Dhruv Saksena. All rights reserved.
+//
+
+#ifndef MPSScatterNDOps_h
+#define MPSScatterNDOps_h
+
+NS_ASSUME_NONNULL_BEGIN
+
+@interface MPSGraph(ScatterNDOps)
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
+ *  @param      name                           The name for the operation
+ *
+ *  @return     A valid MPSGraphTensor object
+ */
+-(MPSGraphTensor *) scatterNDWithUpdatesTensor:(MPSGraphTensor *) updatesTensor
+                                 indicesTensor:(MPSGraphTensor *) indicesTensor
+                                         shape:(MPSShape *) shape
+                               batchDimensions:(NSUInteger) batchDimensions
+                                          name:(NSString * _Nullable) name;
+
+@end
+
+NS_ASSUME_NONNULL_END
+
+#endif /* MPSScatterNDOps_h */
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShadersGraph.framework/Headers/MPSGraphTensor.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShadersGraph.framework/Headers/MPSGraphTensor.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShadersGraph.framework/Headers/MPSGraphTensor.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShadersGraph.framework/Headers/MPSGraphTensor.h	2020-06-18 10:47:07.000000000 -0400
@@ -0,0 +1,58 @@
+//
+//  MPSGraphTensor.h
+//  MetalPerformanceShadersGraph
+//
+//  Created on 11/10/19.
+//  Copyright © 2019 Apple Inc. All rights reserved.
+//
+
+#ifndef MPSGraphTensor_h
+#define MPSGraphTensor_h
+
+#import <MetalPerformanceShadersGraph/MPSGraphCore.h>
+
+// Forward declaration
+@class MPSGraphOperation;
+
+NS_ASSUME_NONNULL_BEGIN
+
+/*! @class      MPSGraphTensor
+ *  @abstract   Symbolic representation of a compute datatype
+ *  @discussion NSCopy will cause a refrence to be taken, this is so NSDictionary can work with the tensor.
+ *              All tensors are created, owned and destroyed by the MPSGraph
+ */
+MPS_CLASS_AVAILABLE_STARTING( macos(10.16), ios(14.0), tvos(14.0))
+@interface MPSGraphTensor : NSObject <NSCopying>
+
+/*! @property   shape
+ *  @discussion shape of the tensor, nil shape represents an unranked tensor,
+ *              -1 value for a dimension represents that it will be resolved via shape inference at runtime and it can be anything
+ */
+@property (nullable, readonly, copy, nonatomic) MPSShape *shape;
+
+/*! @property   dataType
+ *  @discussion dataType of the tensor
+ */
+@property (readonly, nonatomic) MPSDataType dataType;
+
+/*! @property   operation
+ *  @discussion operation  responsible for creating this tensor
+ */
+@property (readonly, nonnull, nonatomic) MPSGraphOperation *operation;
+
+/*! @property   name
+ *  @discussion name of the Tensor
+ */
+@property (readonly, nonnull, nonatomic) NSString *name;
+
+/*!
+ *  @brief Unvaiable, please utilize graph methods to create and initialize tensors
+ */
+-(instancetype) init NS_UNAVAILABLE;
+
+@end
+
+NS_ASSUME_NONNULL_END
+
+
+#endif /* MPSGraphTensor_h */
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShadersGraph.framework/Headers/MPSGraphTensorData.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShadersGraph.framework/Headers/MPSGraphTensorData.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShadersGraph.framework/Headers/MPSGraphTensorData.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShadersGraph.framework/Headers/MPSGraphTensorData.h	2020-06-18 10:47:06.000000000 -0400
@@ -0,0 +1,102 @@
+//
+//  MPSGraphTensorData.h
+//  MPSGraph
+//
+//  Created on 2/4/20.
+//  Copyright © 2020 Apple Inc. All rights reserved.
+//
+
+#ifndef MPSGraphTensorData_h
+#define MPSGraphTensorData_h
+
+#import <MetalPerformanceShadersGraph/MPSGraphCore.h>
+#import <MetalPerformanceShadersGraph/MPSGraphDevice.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+/*! @class      MPSGraphTensorData
+ *  @abstract   Representation of a compute datatype
+ *  @discussion MPSGraphTensorData is how we pass data to an MPSGraph, a reference will be taken to your data and used just in time when MPSGraph is run.
+ *
+ */
+MPS_CLASS_AVAILABLE_STARTING( macos(10.16), ios(14.0), tvos(14.0))
+@interface MPSGraphTensorData : NSObject
+
+/*! @property   shape
+ *  @discussion shape of the tensorData
+ */
+@property (readonly, copy, nonatomic) MPSShape *shape;
+
+/*! @property   dataType
+ *  @discussion dataType of the tensorData
+ */
+@property (readonly, nonatomic) MPSDataType dataType;
+
+/*! @property   device
+ *  @discussion device of the tensorData
+ */
+@property (readonly, nonatomic) MPSGraphDevice * device;
+
+/*! @abstract   Initialize an MPSGraphTensorData with an NSData on an MPSDevice
+ *  @param      device  MPSDevice on which the MPSGraphTensorData exists
+ *  @param      data  NSData from which to copy the contents
+ *  @param      shape  shape of the output tensor
+ *  @param      dataType  dataType of the placeholder tensor
+ *  @return     A valid MPSGraphTensorData, or nil if allocation failure.
+ */
+
+-(instancetype) initWithDevice:(MPSGraphDevice *) device
+                          data:(NSData *) data
+                         shape:(MPSShape *) shape
+                      dataType:(MPSDataType) dataType;
+
+/*! @abstract   Initialize an MPSGraphTensorData with an MTLBuffer
+ *              The device of the MTLBuffer will be used to get the MPSDevice for this MPSGraphTensorData.
+ *  @param      buffer  MTLBuffer to be used within the MPSGraphTensorData
+ *  @param      shape  shape of the output tensor
+ *  @param      dataType  dataType of the placeholder tensor
+ *  @return     A valid MPSGraphTensorData, or nil if allocation failure.
+ */
+-(instancetype) initWithMTLBuffer:(id<MTLBuffer>) buffer
+                            shape:(MPSShape *) shape
+                         dataType:(MPSDataType) dataType;
+
+/*! @abstract   Initialize an MPSGraphTensorData with an MPSMatriix
+ *              The device of the MPSMatrix will be used to get the MPSDevice for this MPSGraphTensorData.
+ *  @param      matrix  MPSMatrix to be used within the MPSGraphTensorData
+ *  @return     A valid MPSGraphTensorData, or nil if allocation failure.
+ */
+-(instancetype) initWithMPSMatrix:(MPSMatrix *) matrix;
+
+/*! @abstract   Initialize an MPSGraphTensorData with an MPSVector
+ *              The device of the MPSVector will be used to get the MPSDevice for this MPSGraphTensorData.
+ *  @param      vector  MPSVector to be used within the MPSGraphTensorData
+ *  @return     A valid MPSGraphTensorData, or nil if allocation failure.
+ */
+-(instancetype) initWithMPSVector:(MPSVector *) vector;
+
+/*! @abstract   Initialize an MPSGraphTensorData with an MPSNDArray
+ *              The device of the MPSNDArray will be used to get the MPSDevice for this MPSGraphTensorData.
+ *  @param      ndarray  MPSNDArray to be used within the MPSGraphTensorData
+ *  @return     A valid MPSGraphTensorData, or nil if allocation failure.
+ */
+-(instancetype) initWithMPSNDArray:(MPSNDArray *) ndarray;
+
+/*! @abstract   Initialize an MPSGraphTensorData with an MPSImage batch, the dataLayout used will be NHWC,
+ *              call a transpose or permute to change to a layout of your choice.
+ *  @param      imageBatch  The device on which the kernel will run
+ *  @return     A valid MPSGraphTensorData, or nil if allocation failure.
+ */
+-(instancetype) initWithMPSImageBatch:(MPSImageBatch *) imageBatch;
+
+/*! @abstract   Return an mpsndarray object will copy contents if the contents are not stored in an MPSNDArray
+ *  @return     A valid MPSNDArray, or nil if allocation fails.
+ */
+-(MPSNDArray *)mpsndarray;
+
+@end
+
+NS_ASSUME_NONNULL_END
+
+
+#endif /* MPSGraphTensorData_h */
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShadersGraph.framework/Headers/MPSGraphTensorShapeOps.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShadersGraph.framework/Headers/MPSGraphTensorShapeOps.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShadersGraph.framework/Headers/MPSGraphTensorShapeOps.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShadersGraph.framework/Headers/MPSGraphTensorShapeOps.h	2020-06-18 10:47:07.000000000 -0400
@@ -0,0 +1,71 @@
+//
+//  MPSGraphTensorShapeOps.h
+//  MetalPerformanceShadersGraph
+//
+//  Created on 12/16/19.
+//  Copyright © 2019 Apple Inc. All rights reserved.
+//
+
+#ifndef MPSGraphTensorShapeOps_h
+#define MPSGraphTensorShapeOps_h
+
+
+#import <MetalPerformanceShadersGraph/MPSGraph.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+@interface MPSGraph(MPSGraphTensorShapeOps)
+
+-(MPSGraphTensor *) reshapeTensor:(MPSGraphTensor *) tensor
+                        withShape:(MPSShape *) shape
+                             name:(NSString * _Nullable) name;
+
+-(MPSGraphTensor *) transposeTensor:(MPSGraphTensor *) tensor
+                          dimension:(NSUInteger) dimensionIndex
+                      withDimension:(NSUInteger) dimensionIndex2
+                               name:(NSString * _Nullable) name;
+
+-(MPSGraphTensor *) sliceTensor:(MPSGraphTensor *) tensor
+                      dimension:(NSUInteger) dimensionIndex
+                          start:(NSInteger) start
+                         length:(NSInteger) length
+                           name:(NSString * _Nullable) name;
+
+-(MPSGraphTensor *) concatTensor:(MPSGraphTensor *) tensor
+                      withTensor:(MPSGraphTensor *) tensor2
+                       dimension:(NSUInteger) dimensionIndex
+                            name:(NSString * _Nullable) name;
+
+-(MPSGraphTensor *) concatTensors:(NSArray<MPSGraphTensor *> *) tensors
+                       dimension:(NSUInteger) dimensionIndex
+                            name:(NSString * _Nullable) name;
+
+-(MPSGraphTensor *) tileTensor:(MPSGraphTensor *) tensor
+                withMultiplier:(MPSShape *) multiplier
+                          name:(NSString * _Nullable) name;
+
+-(MPSGraphTensor *) tileGradientWithIncomingGradientTensor:(MPSGraphTensor *) incomingGradientTensor
+                                              sourceTensor:(MPSGraphTensor *) sourceTensor
+                                            withMultiplier:(MPSShape *) multiplier
+                                                      name:(NSString * _Nullable) name;
+
+
+-(MPSGraphTensor *)padTensor:(MPSGraphTensor *) tensor
+             withPaddingMode:(MPSGraphPaddingMode)paddingMode
+                 leftPadding:(MPSShape *) leftPadding
+                rightPadding:(MPSShape *) rightPadding
+               constantValue:(double)constantValue
+                        name:(NSString * _Nullable) name;
+                        
+-(MPSGraphTensor *)padGradientWithIncomingGradientTensor:(MPSGraphTensor *) incomingGradientTensor
+                                            sourceTensor:(MPSGraphTensor *) sourceTensor
+                                             paddingMode:(MPSGraphPaddingMode)paddingMode
+                                             leftPadding:(MPSShape *) leftPadding
+                                            rightPadding:(MPSShape *) rightPadding
+                                                    name:(NSString * _Nullable) name;
+
+@end
+
+NS_ASSUME_NONNULL_END
+
+#endif /* MPSGraphTensorShapeOps_h */
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShadersGraph.framework/Headers/MetalPerformanceShadersGraph.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShadersGraph.framework/Headers/MetalPerformanceShadersGraph.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShadersGraph.framework/Headers/MetalPerformanceShadersGraph.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MetalPerformanceShadersGraph.framework/Headers/MetalPerformanceShadersGraph.h	2020-06-18 10:47:07.000000000 -0400
@@ -0,0 +1,30 @@
+//
+//  MetalPerformanceShadersGraph.h
+//  MetalPerformanceShadersGraph
+//
+//  Copyright © 2019 Apple Inc. All rights reserved.
+//
+
+#import <MetalPerformanceShadersGraph/MPSGraph.h>
+#import <MetalPerformanceShadersGraph/MPSGraphDevice.h>
+
+#import <MetalPerformanceShadersGraph/MPSGraphAutomaticDifferentiation.h>
+#import <MetalPerformanceShadersGraph/MPSGraphActivationOps.h>
+#import <MetalPerformanceShadersGraph/MPSGraphArithmeticOps.h>
+#import <MetalPerformanceShadersGraph/MPSGraphConvolutionOps.h>
+#import <MetalPerformanceShadersGraph/MPSGraphConvolutionTransposeOps.h>
+#import <MetalPerformanceShadersGraph/MPSGraphGatherNDOps.h>
+#import <MetalPerformanceShadersGraph/MPSGraphGatherOps.h>
+#import <MetalPerformanceShadersGraph/MPSGraphLossOps.h>
+#import <MetalPerformanceShadersGraph/MPSGraphMatrixMultiplicationOps.h>
+#import <MetalPerformanceShadersGraph/MPSGraphMemoryOps.h>
+#import <MetalPerformanceShadersGraph/MPSGraphNormalizationOps.h>
+#import <MetalPerformanceShadersGraph/MPSGraphOneHotOps.h>
+#import <MetalPerformanceShadersGraph/MPSGraphOptimizerOps.h>
+#import <MetalPerformanceShadersGraph/MPSGraphPoolingOps.h>
+#import <MetalPerformanceShadersGraph/MPSGraphRandomOps.h>
+#import <MetalPerformanceShadersGraph/MPSGraphReductionOps.h>
+#import <MetalPerformanceShadersGraph/MPSGraphResizeOps.h>
+#import <MetalPerformanceShadersGraph/MPSGraphScatterNDOps.h>
+
+#import <MetalPerformanceShadersGraph/MPSGraphTensorShapeOps.h>

```