#MetalPerformanceShadersGraph.framework

``` diff
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MetalPerformanceShadersGraph.framework/Headers/MPSGraph.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MetalPerformanceShadersGraph.framework/Headers/MPSGraph.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MetalPerformanceShadersGraph.framework/Headers/MPSGraph.h	2020-07-01 15:08:41.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MetalPerformanceShadersGraph.framework/Headers/MPSGraph.h	2020-07-17 21:42:21.000000000 -0400
@@ -26,11 +26,11 @@
  */
 typedef NS_ENUM(uint64_t, MPSGraphOptions)
 {
-    MPSGraphOptionsNone                                            MPS_ENUM_AVAILABLE_STARTING(macos(10.16), ios(14.0), tvos(14.0)) MPS_SWIFT_NAME(none) =   0,
-    MPSGraphOptionsSynchronizeResults                              MPS_ENUM_AVAILABLE_STARTING(macos(10.16), ios(14.0), tvos(14.0))                      =   1L,
-    MPSGraphOptionsVerbose                                         MPS_ENUM_AVAILABLE_STARTING(macos(10.16), ios(14.0), tvos(14.0))                      =   2L,
+    MPSGraphOptionsNone                                            MPS_ENUM_AVAILABLE_STARTING(macos(11.0), ios(14.0), tvos(14.0)) MPS_SWIFT_NAME(none) =   0,
+    MPSGraphOptionsSynchronizeResults                              MPS_ENUM_AVAILABLE_STARTING(macos(11.0), ios(14.0), tvos(14.0))                      =   1L,
+    MPSGraphOptionsVerbose                                         MPS_ENUM_AVAILABLE_STARTING(macos(11.0), ios(14.0), tvos(14.0))                      =   2L,
     
-    MPSGraphOptionsDefault                                         MPS_ENUM_AVAILABLE_STARTING(macos(10.16), ios(14.0), tvos(14.0))                      =   MPSGraphOptionsSynchronizeResults,
+    MPSGraphOptionsDefault                                         MPS_ENUM_AVAILABLE_STARTING(macos(11.0), ios(14.0), tvos(14.0))                      =   MPSGraphOptionsSynchronizeResults,
 };
 
 /*! @abstract   A dictionary of tensors and correspondiing tensorData for them
@@ -59,7 +59,7 @@
  *  @abstract   A structure which consists of all the levers users can use to synchronize and schedule their graph execution
  *
  */
-MPS_CLASS_AVAILABLE_STARTING( macos(10.16), ios(14.0), tvos(14.0))
+MPS_CLASS_AVAILABLE_STARTING( macos(11.0), ios(14.0), tvos(14.0))
 @interface MPSGraphExecutionDescriptor : NSObject
 
 /*! @property   scheduledHandler
@@ -85,7 +85,7 @@
  *  @discussion An MPSGraph is a symbolic representation of operations to be utilized to execute compute graphs on a device.
  *
  */
-MPS_CLASS_AVAILABLE_STARTING( macos(10.16), ios(14.0), tvos(14.0))
+MPS_CLASS_AVAILABLE_STARTING( macos(11.0), ios(14.0), tvos(14.0))
 @interface MPSGraph : NSObject
 
 /*! @property   options
@@ -119,7 +119,8 @@
  */
 -(MPSGraphTensorDataDictionary *) runWithFeeds:(MPSGraphTensorDataDictionary *) feeds
                                  targetTensors:(NSArray<MPSGraphTensor *> *) targetTensors
-                              targetOperations:(NSArray<MPSGraphOperation *> * _Nullable) targetOperations;
+                              targetOperations:(NSArray<MPSGraphOperation *> * _Nullable) targetOperations
+MPS_SWIFT_NAME( run(feeds:targetTensors:targetOperations:) );
 
 /*!
  *  @abstract   Runs the graph for given feeds to return targetTensor values, ensuring all target operations also executed. This call blocks till execution has completed.
@@ -134,7 +135,8 @@
 -(MPSGraphTensorDataDictionary *) runWithMTLCommandQueue:(id<MTLCommandQueue>) commandQueue
                                                    feeds:(MPSGraphTensorDataDictionary *) feeds
                                            targetTensors:(NSArray<MPSGraphTensor *> *) targetTensors
-                                        targetOperations:(NSArray<MPSGraphOperation *> * _Nullable) targetOperations;
+                                        targetOperations:(NSArray<MPSGraphOperation *> * _Nullable) targetOperations
+MPS_SWIFT_NAME( run(with:feeds:targetTensors:targetOperations:) );
 
 /*!
  *  @abstract   Runs the graph for given feeds to return targetTensor values in the resultsDictionary provided by the user,
@@ -149,7 +151,8 @@
 -(void) runWithMTLCommandQueue:(id<MTLCommandQueue>) commandQueue
                          feeds:(MPSGraphTensorDataDictionary *) feeds
               targetOperations:(NSArray<MPSGraphOperation *> * _Nullable) targetOperations
-             resultsDictionary:(MPSGraphTensorDataDictionary *) resultsDictionary;
+             resultsDictionary:(MPSGraphTensorDataDictionary *) resultsDictionary
+MPS_SWIFT_NAME( run(with:feeds:targetOperations:resultsDictionary:) );
 
 
 // Async methods
@@ -168,7 +171,8 @@
 -(MPSGraphTensorDataDictionary *) runAsyncWithFeeds:(MPSGraphTensorDataDictionary *) feeds
                                       targetTensors:(NSArray<MPSGraphTensor *> *) targetTensors
                                    targetOperations:(NSArray<MPSGraphOperation *> * _Nullable) targetOperations
-                                executionDescriptor:(MPSGraphExecutionDescriptor * _Nullable) executionDescriptor;
+                                executionDescriptor:(MPSGraphExecutionDescriptor * _Nullable) executionDescriptor
+MPS_SWIFT_NAME( runAsync(feeds:targetTensors:targetOperations:executionDescriptor:) );
 
 
 /*!
@@ -187,7 +191,8 @@
                                                         feeds:(MPSGraphTensorDataDictionary *) feeds
                                                 targetTensors:(NSArray<MPSGraphTensor *> *) targetTensors
                                              targetOperations:(NSArray<MPSGraphOperation *> * _Nullable) targetOperations
-                                          executionDescriptor:(MPSGraphExecutionDescriptor * _Nullable) executionDescriptor;
+                                          executionDescriptor:(MPSGraphExecutionDescriptor * _Nullable) executionDescriptor
+MPS_SWIFT_NAME( runAsync(with:feeds:targetTensors:targetOperations:executionDescriptor:) );
 
 /*!
  *  @abstract   Runs the graph for given feeds to return targetTensor values in the resultsDictionary provided by the user,
@@ -204,7 +209,8 @@
                               feeds:(MPSGraphTensorDataDictionary *) feeds
                    targetOperations:(NSArray<MPSGraphOperation *> * _Nullable) targetOperations
                   resultsDictionary:(MPSGraphTensorDataDictionary *) resultsDictionary
-                executionDescriptor:(MPSGraphExecutionDescriptor * _Nullable) executionDescriptor;
+                executionDescriptor:(MPSGraphExecutionDescriptor * _Nullable) executionDescriptor
+MPS_SWIFT_NAME( runAsync(with:feeds:targetOperations:resultsDictionary:executionDescriptor:) );
 
 /*!
  *  @abstract   Encodes graph for given feeds to return targetTensor values, ensuring all target operations also executed.
@@ -222,7 +228,8 @@
                                                   feeds:(MPSGraphTensorDataDictionary *) feeds
                                           targetTensors:(NSArray<MPSGraphTensor *> *) targetTensors
                                        targetOperations:(NSArray<MPSGraphOperation *> * _Nullable) targetOperations
-                                    executionDescriptor:(MPSGraphExecutionDescriptor * _Nullable) executionDescriptor;
+                                    executionDescriptor:(MPSGraphExecutionDescriptor * _Nullable) executionDescriptor
+MPS_SWIFT_NAME( encode(to:feeds:targetTensors:targetOperations:executionDescriptor:) );
 
 /*!
  *  @abstract   Encodes the graph for given feeds to return targetTensor values in the resultsDictionary provided by the user,
@@ -239,7 +246,8 @@
                         feeds:(MPSGraphTensorDataDictionary *) feeds
              targetOperations:(NSArray<MPSGraphOperation *> * _Nullable) targetOperations
             resultsDictionary:(MPSGraphTensorDataDictionary *) resultsDictionary
-          executionDescriptor:(MPSGraphExecutionDescriptor * _Nullable) executionDescriptor;
+          executionDescriptor:(MPSGraphExecutionDescriptor * _Nullable) executionDescriptor
+MPS_SWIFT_NAME( encode(to:feeds:targetOperations:resultsDictionary:executionDescriptor:) );
 
 
 @end
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MetalPerformanceShadersGraph.framework/Headers/MPSGraphArithmeticOps.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MetalPerformanceShadersGraph.framework/Headers/MPSGraphArithmeticOps.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MetalPerformanceShadersGraph.framework/Headers/MPSGraphArithmeticOps.h	2020-07-01 15:13:59.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MetalPerformanceShadersGraph.framework/Headers/MPSGraphArithmeticOps.h	2020-07-17 02:24:43.000000000 -0400
@@ -107,27 +107,27 @@
                               name:(NSString * _Nullable) name;
 
 
--(MPSGraphTensor *) aSinWithTensor:(MPSGraphTensor *) tensor
+-(MPSGraphTensor *) asinWithTensor:(MPSGraphTensor *) tensor
                               name:(NSString * _Nullable) name;
 
 
--(MPSGraphTensor *) aCosWithTensor:(MPSGraphTensor *) tensor
+-(MPSGraphTensor *) acosWithTensor:(MPSGraphTensor *) tensor
                               name:(NSString * _Nullable) name;
 
 
--(MPSGraphTensor *) aTanWithTensor:(MPSGraphTensor *) tensor
+-(MPSGraphTensor *) atanWithTensor:(MPSGraphTensor *) tensor
                               name:(NSString * _Nullable) name;
 
 
--(MPSGraphTensor *) aSinhWithTensor:(MPSGraphTensor *) tensor
+-(MPSGraphTensor *) asinhWithTensor:(MPSGraphTensor *) tensor
                                name:(NSString * _Nullable) name;
 
 
--(MPSGraphTensor *) aCoshWithTensor:(MPSGraphTensor *) tensor
+-(MPSGraphTensor *) acoshWithTensor:(MPSGraphTensor *) tensor
                                name:(NSString * _Nullable) name;
 
 
--(MPSGraphTensor *) aTanhWithTensor:(MPSGraphTensor *) tensor
+-(MPSGraphTensor *) atanhWithTensor:(MPSGraphTensor *) tensor
                                name:(NSString * _Nullable) name;
 
 
@@ -168,7 +168,8 @@
  */
 -(MPSGraphTensor *) additionWithPrimaryTensor:(MPSGraphTensor *) primaryTensor
                               secondaryTensor:(MPSGraphTensor *) secondaryTensor
-                                         name:(NSString * _Nullable) name;
+                                         name:(NSString * _Nullable) name
+MPS_SWIFT_NAME( addition(_:_:name:) );
 
 
 
@@ -187,7 +188,8 @@
  */
 -(MPSGraphTensor *) subtractionWithPrimaryTensor:(MPSGraphTensor *) primaryTensor
                                  secondaryTensor:(MPSGraphTensor *) secondaryTensor
-                                            name:(NSString * _Nullable) name;
+                                            name:(NSString * _Nullable) name
+MPS_SWIFT_NAME( subtraction(_:_:name:) );
 
 
 
@@ -206,7 +208,8 @@
  */
 -(MPSGraphTensor *) multiplicationWithPrimaryTensor:(MPSGraphTensor *) primaryTensor
                                     secondaryTensor:(MPSGraphTensor *) secondaryTensor
-                                               name:(NSString * _Nullable) name;
+                                               name:(NSString * _Nullable) name
+MPS_SWIFT_NAME( multiplication(_:_:name:) );
 
 /*!
  *  @abstract   Create Divide op and return the result tensor, it supports broadcasting as well
@@ -223,107 +226,124 @@
  */
 -(MPSGraphTensor *) divisionWithPrimaryTensor:(MPSGraphTensor *) primaryTensor
                               secondaryTensor:(MPSGraphTensor *) secondaryTensor
-                                         name:(NSString * _Nullable) name;
+                                         name:(NSString * _Nullable) name
+MPS_SWIFT_NAME( division(_:_:name:) );
 
 
 
 -(MPSGraphTensor *) moduloWithPrimaryTensor:(MPSGraphTensor *) primaryTensor
                             secondaryTensor:(MPSGraphTensor *) secondaryTensor
-                                       name:(NSString * _Nullable) name;
+                                       name:(NSString * _Nullable) name
+MPS_SWIFT_NAME( modulo(_:_:name:) );
 
 
 
 -(MPSGraphTensor *) powerWithPrimaryTensor:(MPSGraphTensor *) primaryTensor
                            secondaryTensor:(MPSGraphTensor *) secondaryTensor
-                                      name:(NSString * _Nullable) name;
+                                      name:(NSString * _Nullable) name
+MPS_SWIFT_NAME( power(_:_:name:) );
 
 
 
 -(MPSGraphTensor *) minimumWithPrimaryTensor:(MPSGraphTensor *) primaryTensor
                              secondaryTensor:(MPSGraphTensor *) secondaryTensor
-                                        name:(NSString * _Nullable) name;
+                                        name:(NSString * _Nullable) name
+MPS_SWIFT_NAME( minimum(_:_:name:) );
 
 
 
 -(MPSGraphTensor *) maximumWithPrimaryTensor:(MPSGraphTensor *) primaryTensor
                              secondaryTensor:(MPSGraphTensor *) secondaryTensor
-                                        name:(NSString * _Nullable) name;
+                                        name:(NSString * _Nullable) name
+MPS_SWIFT_NAME( maximum(_:_:name:) );
 
 
 
 -(MPSGraphTensor *) equalWithPrimaryTensor:(MPSGraphTensor *) primaryTensor
                            secondaryTensor:(MPSGraphTensor *) secondaryTensor
-                                      name:(NSString * _Nullable) name;
+                                      name:(NSString * _Nullable) name
+MPS_SWIFT_NAME( equal(_:_:name:) );
 
 
 
 -(MPSGraphTensor *) notEqualWithPrimaryTensor:(MPSGraphTensor *) primaryTensor
                               secondaryTensor:(MPSGraphTensor *) secondaryTensor
-                                         name:(NSString * _Nullable) name;
+                                         name:(NSString * _Nullable) name
+MPS_SWIFT_NAME( notEqual(_:_:name:) );
 
 
 
 -(MPSGraphTensor *) lessThanWithPrimaryTensor:(MPSGraphTensor *) primaryTensor
                               secondaryTensor:(MPSGraphTensor *) secondaryTensor
-                                         name:(NSString * _Nullable) name;
+                                         name:(NSString * _Nullable) name
+MPS_SWIFT_NAME( lessThan(_:_:name:) );
 
 
 
 -(MPSGraphTensor *) lessThanOrEqualToWithPrimaryTensor:(MPSGraphTensor *) primaryTensor
                                        secondaryTensor:(MPSGraphTensor *) secondaryTensor
-                                                  name:(NSString * _Nullable) name;
+                                                  name:(NSString * _Nullable) name
+MPS_SWIFT_NAME( lessThanOrEqualTo(_:_:name:) );
 
 
 
 -(MPSGraphTensor *) greaterThanWithPrimaryTensor:(MPSGraphTensor *) primaryTensor
                                  secondaryTensor:(MPSGraphTensor *) secondaryTensor
-                                            name:(NSString * _Nullable) name;
+                                            name:(NSString * _Nullable) name
+MPS_SWIFT_NAME( greaterThan(_:_:name:) );
 
 
 
 -(MPSGraphTensor *) greaterThanOrEqualToWithPrimaryTensor:(MPSGraphTensor *) primaryTensor
                                           secondaryTensor:(MPSGraphTensor *) secondaryTensor
-                                                     name:(NSString * _Nullable) name;
+                                                     name:(NSString * _Nullable) name
+MPS_SWIFT_NAME( greaterThanOrEqualTo(_:_:name:) );
 
 
 
 -(MPSGraphTensor *) logicalANDWithPrimaryTensor:(MPSGraphTensor *) primaryTensor
                                 secondaryTensor:(MPSGraphTensor *) secondaryTensor
-                                           name:(NSString * _Nullable) name;
+                                           name:(NSString * _Nullable) name
+MPS_SWIFT_NAME( logicalAND(_:_:name:) );
 
 
 
 -(MPSGraphTensor *) logicalORWithPrimaryTensor:(MPSGraphTensor *) primaryTensor
                                secondaryTensor:(MPSGraphTensor *) secondaryTensor
-                                          name:(NSString * _Nullable) name;
+                                          name:(NSString * _Nullable) name
+MPS_SWIFT_NAME( logicalOR(_:_:name:) );
 
 
 
 -(MPSGraphTensor *) logicalNANDWithPrimaryTensor:(MPSGraphTensor *) primaryTensor
                                  secondaryTensor:(MPSGraphTensor *) secondaryTensor
-                                            name:(NSString * _Nullable) name;
+                                            name:(NSString * _Nullable) name
+MPS_SWIFT_NAME( logicalNAND(_:_:name:) );
 
 
 
 -(MPSGraphTensor *) logicalNORWithPrimaryTensor:(MPSGraphTensor *) primaryTensor
                                 secondaryTensor:(MPSGraphTensor *) secondaryTensor
-                                           name:(NSString * _Nullable) name;
+                                           name:(NSString * _Nullable) name
+MPS_SWIFT_NAME( logicalNOR(_:_:name:) );
 
 
 
 -(MPSGraphTensor *) logicalXORWithPrimaryTensor:(MPSGraphTensor *) primaryTensor
                                 secondaryTensor:(MPSGraphTensor *) secondaryTensor
-                                           name:(NSString * _Nullable) name;
+                                           name:(NSString * _Nullable) name
+MPS_SWIFT_NAME( logicalXOR(_:_:name:) );
 
 
 
 -(MPSGraphTensor *) logicalXNORWithPrimaryTensor:(MPSGraphTensor *) primaryTensor
                                  secondaryTensor:(MPSGraphTensor *) secondaryTensor
-                                            name:(NSString * _Nullable) name;
+                                            name:(NSString * _Nullable) name
+MPS_SWIFT_NAME( logicalXNOR(_:_:name:) );
 
 
 
--(MPSGraphTensor *) aTan2WithPrimaryTensor:(MPSGraphTensor *) primaryTensor
+-(MPSGraphTensor *) atan2WithPrimaryTensor:(MPSGraphTensor *) primaryTensor
                            secondaryTensor:(MPSGraphTensor *) secondaryTensor
                                       name:(NSString * _Nullable) name;
 
@@ -335,13 +355,15 @@
 -(MPSGraphTensor *) selectWithPredicateTensor:(MPSGraphTensor *) predicateTensor
                           truePredicateTensor:(MPSGraphTensor *) truePredicateTensor
                          falsePredicateTensor:(MPSGraphTensor *) falseSelectTensor
-                                         name:(NSString * _Nullable) name;
+                                         name:(NSString * _Nullable) name
+MPS_SWIFT_NAME( select(predicate:trueTensor:falseTensor:name:) );
 
 
 -(MPSGraphTensor *) clampWithTensor:(MPSGraphTensor *) tensor
                      minValueTensor:(MPSGraphTensor *) minValueTensor
                      maxValueTensor:(MPSGraphTensor *) maxValueTensor
-                               name:(NSString * _Nullable) name;
+                               name:(NSString * _Nullable) name
+MPS_SWIFT_NAME( clamp(_:min:max:name:) );
 
 
 @end
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MetalPerformanceShadersGraph.framework/Headers/MPSGraphAutomaticDifferentiation.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MetalPerformanceShadersGraph.framework/Headers/MPSGraphAutomaticDifferentiation.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MetalPerformanceShadersGraph.framework/Headers/MPSGraphAutomaticDifferentiation.h	2020-06-09 03:22:37.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MetalPerformanceShadersGraph.framework/Headers/MPSGraphAutomaticDifferentiation.h	2020-07-17 02:24:43.000000000 -0400
@@ -26,7 +26,8 @@
  */
 -(NSDictionary<MPSGraphTensor *, MPSGraphTensor *> *) gradientForPrimaryTensor:(MPSGraphTensor *) primaryTensor
                                                                    withTensors:(NSArray<MPSGraphTensor *> *) tensors
-                                                                          name:(NSString * _Nullable) name;
+                                                                          name:(NSString * _Nullable) name
+MPS_SWIFT_NAME( gradients(of:with:name:) );
 
 @end
 
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MetalPerformanceShadersGraph.framework/Headers/MPSGraphConvolutionOps.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MetalPerformanceShadersGraph.framework/Headers/MPSGraphConvolutionOps.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MetalPerformanceShadersGraph.framework/Headers/MPSGraphConvolutionOps.h	2020-07-01 15:12:31.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MetalPerformanceShadersGraph.framework/Headers/MPSGraphConvolutionOps.h	2020-07-17 02:24:43.000000000 -0400
@@ -71,22 +71,25 @@
 
 
 
--(MPSGraphTensor *) convolution2DWithSourceTensor:(MPSGraphTensor *) sourceTensor
-                                    weightsTensor:(MPSGraphTensor *) weightsTensor
+-(MPSGraphTensor *) convolution2DWithSourceTensor:(MPSGraphTensor *) source
+                                    weightsTensor:(MPSGraphTensor *) weights
                                        descriptor:(MPSGraphConvolution2DOpDescriptor *) descriptor
-                                             name:(NSString * _Nullable) name;
+                                             name:(NSString * _Nullable) name
+MPS_SWIFT_NAME( convolution2D(_:weights:descriptor:name:) );
 
--(MPSGraphTensor *) convolution2DDataGradientWithIncomingGradientTensor:(MPSGraphTensor *) incomingGradientTensor
-                                                          weightsTensor:(MPSGraphTensor *) weightsTensor
+-(MPSGraphTensor *) convolution2DDataGradientWithIncomingGradientTensor:(MPSGraphTensor *) incomingGradient
+                                                          weightsTensor:(MPSGraphTensor *) weights
                                                             outputShape:(MPSShape *) outputShape
                                            forwardConvolutionDescriptor:(MPSGraphConvolution2DOpDescriptor *) forwardConvolutionDescriptor
-                                                                   name:(NSString * _Nullable) name;
+                                                                   name:(NSString * _Nullable) name
+MPS_SWIFT_NAME( convolution2DDataGradient(_:weights:outputShape:forwardConvolutionDescriptor:name:) );
 
--(MPSGraphTensor *) convolution2DWeightsGradientWithIncomingGradientTensor:(MPSGraphTensor *) incomingGradientTensor
-                                                              sourceTensor:(MPSGraphTensor *) sourceTensor
+-(MPSGraphTensor *) convolution2DWeightsGradientWithIncomingGradientTensor:(MPSGraphTensor *) incomingGradient
+                                                              sourceTensor:(MPSGraphTensor *) source
                                                                outputShape:(MPSShape *) outputShape
                                               forwardConvolutionDescriptor:(MPSGraphConvolution2DOpDescriptor *) forwardConvolutionDescriptor
-                                                                      name:(NSString * _Nullable) name;
+                                                                      name:(NSString * _Nullable) name
+MPS_SWIFT_NAME( convolution2DWeightsGradient(_:source:outputShape:forwardConvolutionDescriptor:name:) );
 
 @end
 
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MetalPerformanceShadersGraph.framework/Headers/MPSGraphConvolutionTransposeOps.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MetalPerformanceShadersGraph.framework/Headers/MPSGraphConvolutionTransposeOps.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MetalPerformanceShadersGraph.framework/Headers/MPSGraphConvolutionTransposeOps.h	2020-06-09 03:22:37.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MetalPerformanceShadersGraph.framework/Headers/MPSGraphConvolutionTransposeOps.h	2020-07-17 02:24:43.000000000 -0400
@@ -2,8 +2,8 @@
 //  Header.h
 //  MetalPerformanceShadersGraph
 //
-//  Created by Inam ur Rahman on 5/15/20.
-//  Copyright © 2020 Dhruv Saksena. All rights reserved.
+//  Created on 5/15/20.
+//  Copyright © 2020 Apple Inc. All rights reserved.
 //
 
 #ifndef MPSGraphConvolutionTransposeOps_h
@@ -32,19 +32,22 @@
                                              weightsTensor:(MPSGraphTensor *) weights
                                                outputShape:(MPSShape*) outputShape
                                                 descriptor:(MPSGraphConvolution2DOpDescriptor *) descriptor
-                                                      name:(NSString * _Nullable) name;
+                                                      name:(NSString * _Nullable) name
+MPS_SWIFT_NAME( convolutionTranspose2D(_:weights:outputShape:descriptor:name:) );
 
--(MPSGraphTensor *) convolutionTranspose2DDataGradientWithIncomingGradientTensor:(MPSGraphTensor *) ncomingGradientTensor
-                                                                   weightsTensor:(MPSGraphTensor *) weightsTensor
+-(MPSGraphTensor *) convolutionTranspose2DDataGradientWithIncomingGradientTensor:(MPSGraphTensor *) incomingGradient
+                                                                   weightsTensor:(MPSGraphTensor *) weights
                                                                      outputShape:(MPSShape *) outputShape
                                                     forwardConvolutionDescriptor:(MPSGraphConvolution2DOpDescriptor *) forwardConvolutionDescriptor
-                                                                            name:(NSString * _Nullable) name;
+                                                                            name:(NSString * _Nullable) name
+MPS_SWIFT_NAME( convolutionTranspose2DDataGradient(_:weights:outputShape:forwardConvolutionDescriptor:name:) );
 
 -(MPSGraphTensor *) convolutionTranspose2DWeightsGradientWithIncomingGradientTensor:(MPSGraphTensor *) incomingGradientTensor
-                                                                       sourceTensor:(MPSGraphTensor *) sourceTensor
+                                                                       sourceTensor:(MPSGraphTensor *) source
                                                                         outputShape:(MPSShape *) outputShape
                                                        forwardConvolutionDescriptor:(MPSGraphConvolution2DOpDescriptor *) forwardConvolutionDescriptor
-                                                                               name:(NSString * _Nullable) name;
+                                                                               name:(NSString * _Nullable) name
+MPS_SWIFT_NAME( convolutionTranspose2DWeightsGradient(_:weights:outputShape:forwardConvolutionDescriptor:name:) );
 
 @end
 
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MetalPerformanceShadersGraph.framework/Headers/MPSGraphCore.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MetalPerformanceShadersGraph.framework/Headers/MPSGraphCore.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MetalPerformanceShadersGraph.framework/Headers/MPSGraphCore.h	2020-06-09 03:22:37.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MetalPerformanceShadersGraph.framework/Headers/MPSGraphCore.h	2020-07-17 21:40:20.000000000 -0400
@@ -52,13 +52,13 @@
  */
 typedef NS_ENUM(NSUInteger, MPSGraphTensorNamedDataLayout)
 {
-    MPSGraphTensorNamedDataLayoutNCHW       MPS_ENUM_AVAILABLE_STARTING(macos(10.16), ios(14.0), tvos(14.0)) MPS_SWIFT_NAME(NCHW)   =  0L,
-    MPSGraphTensorNamedDataLayoutNHWC       MPS_ENUM_AVAILABLE_STARTING(macos(10.16), ios(14.0), tvos(14.0))                        =  1L,
-    MPSGraphTensorNamedDataLayoutOIHW       MPS_ENUM_AVAILABLE_STARTING(macos(10.16), ios(14.0), tvos(14.0))                        =  2L,
-    MPSGraphTensorNamedDataLayoutHWIO       MPS_ENUM_AVAILABLE_STARTING(macos(10.16), ios(14.0), tvos(14.0))                        =  3L,
-    MPSGraphTensorNamedDataLayoutCHW        MPS_ENUM_AVAILABLE_STARTING(macos(10.16), ios(14.0), tvos(14.0))                        =  4L,
-    MPSGraphTensorNamedDataLayoutHWC        MPS_ENUM_AVAILABLE_STARTING(macos(10.16), ios(14.0), tvos(14.0))                        =  5L,
-    MPSGraphTensorNamedDataLayoutHW         MPS_ENUM_AVAILABLE_STARTING(macos(10.16), ios(14.0), tvos(14.0))                        =  6L,
+    MPSGraphTensorNamedDataLayoutNCHW       MPS_ENUM_AVAILABLE_STARTING(macos(11.0), ios(14.0), tvos(14.0)) MPS_SWIFT_NAME(NCHW)   =  0L,
+    MPSGraphTensorNamedDataLayoutNHWC       MPS_ENUM_AVAILABLE_STARTING(macos(11.0), ios(14.0), tvos(14.0))                        =  1L,
+    MPSGraphTensorNamedDataLayoutOIHW       MPS_ENUM_AVAILABLE_STARTING(macos(11.0), ios(14.0), tvos(14.0))                        =  2L,
+    MPSGraphTensorNamedDataLayoutHWIO       MPS_ENUM_AVAILABLE_STARTING(macos(11.0), ios(14.0), tvos(14.0))                        =  3L,
+    MPSGraphTensorNamedDataLayoutCHW        MPS_ENUM_AVAILABLE_STARTING(macos(11.0), ios(14.0), tvos(14.0))                        =  4L,
+    MPSGraphTensorNamedDataLayoutHWC        MPS_ENUM_AVAILABLE_STARTING(macos(11.0), ios(14.0), tvos(14.0))                        =  5L,
+    MPSGraphTensorNamedDataLayoutHW         MPS_ENUM_AVAILABLE_STARTING(macos(11.0), ios(14.0), tvos(14.0))                        =  6L,
 };
 
 /*!
@@ -71,9 +71,9 @@
  */
 typedef NS_ENUM(NSUInteger, MPSGraphPaddingStyle)
 {
-    MPSGraphPaddingStyleExplicit       MPS_ENUM_AVAILABLE_STARTING(macos(10.16), ios(14.0), tvos(14.0)) MPS_SWIFT_NAME(explicit)   =  0L,
-    MPSGraphPaddingStyleTF_VALID       MPS_ENUM_AVAILABLE_STARTING(macos(10.16), ios(14.0), tvos(14.0))                            =  1L,
-    MPSGraphPaddingStyleTF_SAME        MPS_ENUM_AVAILABLE_STARTING(macos(10.16), ios(14.0), tvos(14.0))                            =  2L,
+    MPSGraphPaddingStyleExplicit       MPS_ENUM_AVAILABLE_STARTING(macos(11.0), ios(14.0), tvos(14.0)) MPS_SWIFT_NAME(explicit)   =  0L,
+    MPSGraphPaddingStyleTF_VALID       MPS_ENUM_AVAILABLE_STARTING(macos(11.0), ios(14.0), tvos(14.0))                            =  1L,
+    MPSGraphPaddingStyleTF_SAME        MPS_ENUM_AVAILABLE_STARTING(macos(11.0), ios(14.0), tvos(14.0))                            =  2L,
 };
 
 /*!
@@ -86,9 +86,9 @@
  */
 typedef NS_ENUM(NSInteger, MPSGraphPaddingMode)
 {
-    MPSGraphPaddingModeConstant     MPS_ENUM_AVAILABLE_STARTING(macos(10.16), ios(14.0), tvos(14.0)) MPS_SWIFT_NAME(constant) =  0L,
-    MPSGraphPaddingModeReflect      MPS_ENUM_AVAILABLE_STARTING(macos(10.16), ios(14.0), tvos(14.0))                          =  1L,
-    MPSGraphPaddingModeSymmetric    MPS_ENUM_AVAILABLE_STARTING(macos(10.16), ios(14.0), tvos(14.0))                          =  2L,
+    MPSGraphPaddingModeConstant     MPS_ENUM_AVAILABLE_STARTING(macos(11.0), ios(14.0), tvos(14.0)) MPS_SWIFT_NAME(constant) =  0L,
+    MPSGraphPaddingModeReflect      MPS_ENUM_AVAILABLE_STARTING(macos(11.0), ios(14.0), tvos(14.0))                          =  1L,
+    MPSGraphPaddingModeSymmetric    MPS_ENUM_AVAILABLE_STARTING(macos(11.0), ios(14.0), tvos(14.0))                          =  2L,
 };
 
 NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MetalPerformanceShadersGraph.framework/Headers/MPSGraphDevice.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MetalPerformanceShadersGraph.framework/Headers/MPSGraphDevice.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MetalPerformanceShadersGraph.framework/Headers/MPSGraphDevice.h	2020-06-09 03:22:37.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MetalPerformanceShadersGraph.framework/Headers/MPSGraphDevice.h	2020-07-17 06:23:51.000000000 -0400
@@ -21,7 +21,7 @@
  */
 typedef NS_ENUM(uint32_t, MPSGraphDeviceType)
 {
-    MPSGraphDeviceTypeMetal                            MPS_ENUM_AVAILABLE_STARTING(macos(10.16), ios(14.0), tvos(14.0)) MPS_SWIFT_NAME(metal)  =   0L,
+    MPSGraphDeviceTypeMetal                            MPS_ENUM_AVAILABLE_STARTING(macos(11.0), ios(14.0), tvos(14.0)) MPS_SWIFT_NAME(metal)  =   0L,
 };
 
 @interface MPSGraphDevice : NSObject
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MetalPerformanceShadersGraph.framework/Headers/MPSGraphGatherNDOps.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MetalPerformanceShadersGraph.framework/Headers/MPSGraphGatherNDOps.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MetalPerformanceShadersGraph.framework/Headers/MPSGraphGatherNDOps.h	2020-06-09 03:22:37.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MetalPerformanceShadersGraph.framework/Headers/MPSGraphGatherNDOps.h	2020-07-17 02:24:43.000000000 -0400
@@ -2,8 +2,8 @@
 //  MPSGatherNDOps.h
 //  MPSGraph
 //
-//  Created by Chris Bayley on 3/10/20.
-//  Copyright © 2020 Dhruv Saksena. All rights reserved.
+//  Created on 3/10/20.
+//  Copyright © 2020 Apple Inc. All rights reserved.
 //
 
 #ifndef MPSGatherNDOps_h
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MetalPerformanceShadersGraph.framework/Headers/MPSGraphGatherOps.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MetalPerformanceShadersGraph.framework/Headers/MPSGraphGatherOps.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MetalPerformanceShadersGraph.framework/Headers/MPSGraphGatherOps.h	2020-06-09 03:22:37.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MetalPerformanceShadersGraph.framework/Headers/MPSGraphGatherOps.h	2020-07-17 02:24:43.000000000 -0400
@@ -2,8 +2,8 @@
 //  MPSGatherOps.h
 //  MPSGraph
 //
-//  Created by Chris Bayley on 3/10/20.
-//  Copyright © 2020 Dhruv Saksena. All rights reserved.
+//  Created on 3/10/20.
+//  Copyright © 2020 Apple Inc. All rights reserved.
 //
 
 #ifndef MPSGatherOps_h
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MetalPerformanceShadersGraph.framework/Headers/MPSGraphLossOps.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MetalPerformanceShadersGraph.framework/Headers/MPSGraphLossOps.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MetalPerformanceShadersGraph.framework/Headers/MPSGraphLossOps.h	2020-06-09 03:22:37.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MetalPerformanceShadersGraph.framework/Headers/MPSGraphLossOps.h	2020-07-17 06:23:52.000000000 -0400
@@ -22,8 +22,8 @@
  */
 typedef NS_ENUM(uint64_t, MPSGraphLossReductionType)
 {
-    MPSGraphLossReductionTypeAxis                                            MPS_ENUM_AVAILABLE_STARTING(macos(10.16), ios(14.0), tvos(14.0)) MPS_SWIFT_NAME(none) =   0,
-    MPSGraphLossReductionTypeSum                                             MPS_ENUM_AVAILABLE_STARTING(macos(10.16), ios(14.0), tvos(14.0))                      =   1L,
+    MPSGraphLossReductionTypeAxis                                            MPS_ENUM_AVAILABLE_STARTING(macos(11.0), ios(14.0), tvos(14.0)) MPS_SWIFT_NAME(none) =   0,
+    MPSGraphLossReductionTypeSum                                             MPS_ENUM_AVAILABLE_STARTING(macos(11.0), ios(14.0), tvos(14.0))                      =   1L,
 };
 
 @interface MPSGraph(MPSGraphLossOps)
@@ -40,11 +40,12 @@
  *
  * @return     A valid MPSGraphTensor object.
  */
--(MPSGraphTensor *) softMaxCrossEntropyLossWithSourceTensor:(MPSGraphTensor *) sourceTensor
-                                               labelsTensor:(MPSGraphTensor *) labelsTensor
-                                                       axis:(NSInteger) axis
-                                              reductionType:(MPSGraphLossReductionType) reductionType
-                                                       name:(NSString * _Nullable) name;
+-(MPSGraphTensor *) softMaxCrossEntropyWithSourceTensor:(MPSGraphTensor *) sourceTensor
+                                           labelsTensor:(MPSGraphTensor *) labelsTensor
+                                                   axis:(NSInteger) axis
+                                          reductionType:(MPSGraphLossReductionType) reductionType
+                                                   name:(NSString * _Nullable) name
+MPS_SWIFT_NAME( softMaxCrossEntropy(_:labels:axis:reuctionType:name:) );
 
 /*!
  * @abstract   Create a softmax cross entropy loss op and return the result tensor
@@ -63,7 +64,8 @@
                                                              labelsTensor:(MPSGraphTensor *) labelsTensor
                                                                      axis:(NSInteger) axis
                                                             reductionType:(MPSGraphLossReductionType) reductionType
-                                                                     name:(NSString * _Nullable) name;
+                                                                     name:(NSString * _Nullable) name
+MPS_SWIFT_NAME( softMaxCrossEntropyGradient(_:source:labels:axis:reuctionType:name:) );
 
 @end
 
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MetalPerformanceShadersGraph.framework/Headers/MPSGraphMatrixMultiplicationOps.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MetalPerformanceShadersGraph.framework/Headers/MPSGraphMatrixMultiplicationOps.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MetalPerformanceShadersGraph.framework/Headers/MPSGraphMatrixMultiplicationOps.h	2020-06-09 03:22:37.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MetalPerformanceShadersGraph.framework/Headers/MPSGraphMatrixMultiplicationOps.h	2020-07-17 02:24:43.000000000 -0400
@@ -31,7 +31,7 @@
 -(MPSGraphTensor *) matrixMultiplicationWithPrimaryTensor:(MPSGraphTensor *) primaryTensor
                                           secondaryTensor:(MPSGraphTensor *) secondaryTensor
                                                      name:(NSString * _Nullable) name
-MPS_SWIFT_NAME(matrixMultiplication(primaryTensor:secondaryTensor:name));
+MPS_SWIFT_NAME( matrixMultiplication(primary:secondary:name:) );
 
 
 
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MetalPerformanceShadersGraph.framework/Headers/MPSGraphMemoryOps.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MetalPerformanceShadersGraph.framework/Headers/MPSGraphMemoryOps.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MetalPerformanceShadersGraph.framework/Headers/MPSGraphMemoryOps.h	2020-06-09 03:22:37.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MetalPerformanceShadersGraph.framework/Headers/MPSGraphMemoryOps.h	2020-07-17 21:35:01.000000000 -0400
@@ -41,40 +41,91 @@
  */
 -(MPSGraphTensor *) placeholderWithShape:(MPSShape * _Nullable) shape
                                 dataType:(MPSDataType) dataType
-                                    name:(NSString * _Nullable) name;
+                                    name:(NSString * _Nullable) name
+MPS_SWIFT_NAME( placeholder(shape:dataType:name:) );
 
 /*!
  *  @abstract   Create a placeholder op and return the result tensor
  *              dataType of the placeholder tensor set to MPSDataTypeFloat32
  *
  *  @param      shape                            shape of the output tensor, nil shape will result in an unranked tensor
- *  @param      name                              name for the placeholder operation
+ *  @param      name                              name for the operation
  *
  *  @return     A valid MPSGraphTensor object.
  */
 -(MPSGraphTensor *) placeholderWithShape:(MPSShape * _Nullable) shape
-                                    name:(NSString * _Nullable) name;
+                                    name:(NSString * _Nullable) name
+MPS_SWIFT_NAME( placeholder(shape:name:) );
 
+
+/*!
+ *  @abstract   Create a constant op and return the result tensor
+ *
+ *  @param      data                              data for the tensor, number of bytes should be sizeof(dataType) * numberOfElements
+ *  @param      shape                            shape of the output tensor, has to be statically shaped
+ *  @param      dataType                     dataType of theconstant tensor
+ *
+ *  @return     A valid MPSGraphTensor object.
+ */
 -(MPSGraphTensor *) constantWithData:(NSData *) data
                                shape:(MPSShape *) shape
-                            dataType:(MPSDataType) dataType;
+                            dataType:(MPSDataType) dataType
+MPS_SWIFT_NAME( constant(_:shape:dataType:) );
 
+/*!
+ *  @abstract   Create a constant op and return the result tensor
+ *
+ *  @param      scalar                          scalar to fill the entire tensor values with
+ *  @param      shape                            shape of the output tensor, has to be statically shaped
+ *  @param      dataType                     dataType of theconstant tensor
+ *
+ *  @return     A valid MPSGraphTensor object.
+ */
 -(MPSGraphTensor *) constantWithScalar:(double) scalar
                                  shape:(MPSShape *) shape
-                              dataType:(MPSDataType) dataType;
+                              dataType:(MPSDataType) dataType
+MPS_SWIFT_NAME( constant(_:shape:dataType:) );
 
-// FIXME: What does this resource tensor output if user targets it?
+/*!
+ *  @abstract   Create a variable op and return the result tensor
+ *
+ *  @param      data                              data for the tensor, number of bytes should be sizeof(dataType) * numberOfElements
+ *  @param      shape                            shape of the output tensor, has to be statically shaped
+ *  @param      dataType                     dataType of theconstant tensor
+ *  @param      name                              name for the operation
+ *
+ *  @return     A valid MPSGraphTensor object.
+ */
 -(MPSGraphTensor *) variableWithData:(NSData *) data
                                shape:(MPSShape *) shape
                             dataType:(MPSDataType) dataType
                                 name:(NSString * _Nullable) name;
 
+/*!
+ *  @abstract   Create a read op which reads at this point of execution of the graph and return the result tensor
+ *
+ *  @param      variable                     variable resource tensor to read from
+ *  @param      name                              name for the operation
+ *
+ *  @return     A valid MPSGraphTensor object.
+ */
 -(MPSGraphTensor *) readVariable:(MPSGraphTensor *) variable
-                            name:(NSString * _Nullable) name;
+                            name:(NSString * _Nullable) name
+MPS_SWIFT_NAME( read(_:name:) );
 
+/*!
+ *  @abstract   Create a read op which reads at this point of execution of the graph and return the result tensor
+ *
+ *  @param      variable                     variable resource tensor to read from
+ *  @param      tensor                         tensor to assign to variable
+ *  @param      name                              name for the operation
+ *
+ *  @return     A valid MPSGraphTensor object.
+ */
 -(MPSGraphOperation *) assignVariable:(MPSGraphTensor *) variable
                     withValueOfTensor:(MPSGraphTensor *) tensor
-                                 name:(NSString * _Nullable) name;
+                                 name:(NSString * _Nullable) name
+MPS_SWIFT_NAME( assign(_:tensor:name:) );
 
 
 @end
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MetalPerformanceShadersGraph.framework/Headers/MPSGraphNormalizationOps.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MetalPerformanceShadersGraph.framework/Headers/MPSGraphNormalizationOps.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MetalPerformanceShadersGraph.framework/Headers/MPSGraphNormalizationOps.h	2020-07-01 15:13:59.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MetalPerformanceShadersGraph.framework/Headers/MPSGraphNormalizationOps.h	2020-07-17 21:35:01.000000000 -0400
@@ -23,10 +23,10 @@
  * @param      name                     name for the placeholder operation
  *
  * @return     A valid MPSGraphTensor object.
-*/
--(MPSGraphTensor *) meanWithTensor:(MPSGraphTensor *) tensor
-                              axes:(NSArray<NSNumber *> *) axes
-                              name:(NSString * _Nullable) name;
+ */
+-(MPSGraphTensor *) meanOfTensor:(MPSGraphTensor *) tensor
+                            axes:(NSArray<NSNumber *> *) axes
+                            name:(NSString * _Nullable) name;
 
 /*!
  * @abstract   Create a variance op when you already have a precomputed mean and return the result tensor
@@ -36,11 +36,11 @@
  * @param      name                   name for the placeholder operation
  *
  * @return     A valid MPSGraphTensor object.
-*/
--(MPSGraphTensor *) varianceWithTensor:(MPSGraphTensor *) tensor
-                            meanTensor:(MPSGraphTensor *) meanTensor
-                                  axes:(NSArray<NSNumber *> *) axes
-                                  name:(NSString * _Nullable) name;
+ */
+-(MPSGraphTensor *) varianceOfTensor:(MPSGraphTensor *) tensor
+                          meanTensor:(MPSGraphTensor *) meanTensor
+                                axes:(NSArray<NSNumber *> *) axes
+                                name:(NSString * _Nullable) name;
 
 /*!
  * @abstract   Create a variance op and return the result tensor
@@ -50,10 +50,10 @@
  * @param      name                   name for the placeholder operation
  *
  * @return     A valid MPSGraphTensor object.
-*/
--(MPSGraphTensor *) varianceWithTensor:(MPSGraphTensor *) tensor
-                                  axes:(NSArray<NSNumber *> *) axes
-                                  name:(NSString * _Nullable) name;
+ */
+-(MPSGraphTensor *) varianceOfTensor:(MPSGraphTensor *) tensor
+                                axes:(NSArray<NSNumber *> *) axes
+                                name:(NSString * _Nullable) name;
 
 /*!
  * @abstract   Create a batch normalization op and return the result tensor
@@ -67,8 +67,8 @@
  *             For batch normalization, gamma and beta would typically be 1x1x1xC i.e. one value per channel.
  *
  *
- * @param      meanTensor                     mean
- * @param      varianceTensor            variance
+ * @param      mean                                  mean
+ * @param      variance                         variance
  * @param      gamma                                Tensor used to scale the normalized result
  * @param      beta                                  Tensor used to bias the normalized result
  * @param      epsilon                            A small value to add to the variance when normalizing the inputs.
@@ -78,12 +78,13 @@
 */
 
 -(MPSGraphTensor *) normalizationWithTensor:(MPSGraphTensor *) tensor
-                                 meanTensor:(MPSGraphTensor *) meanTensor
-                             varianceTensor:(MPSGraphTensor *) varianceTensor
+                                 meanTensor:(MPSGraphTensor *) mean
+                             varianceTensor:(MPSGraphTensor *) variance
                                 gammaTensor:(MPSGraphTensor * _Nullable) gamma
                                  betaTensor:(MPSGraphTensor * _Nullable) beta
                                     epsilon:(float) epsilon
-                                       name:(NSString * _Nullable) name;
+                                       name:(NSString * _Nullable) name
+MPS_SWIFT_NAME( normalize(_:mean:variance:gamma:beta:epsilon:name:) );
 
 
 -(MPSGraphTensor *) normalizationGammaGradientWithIncomingGradientTensor:(MPSGraphTensor *) incomingGradientTensor
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MetalPerformanceShadersGraph.framework/Headers/MPSGraphOperation.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MetalPerformanceShadersGraph.framework/Headers/MPSGraphOperation.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MetalPerformanceShadersGraph.framework/Headers/MPSGraphOperation.h	2020-06-09 03:22:37.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MetalPerformanceShadersGraph.framework/Headers/MPSGraphOperation.h	2020-07-17 06:23:52.000000000 -0400
@@ -21,7 +21,7 @@
  *  @discussion NSCopy will cause a refrence to be taken, this is so NSDictionary can work with the tensor.
  *              All operations  are created, owned and destroyed by the MPSGraph
  */
-MPS_CLASS_AVAILABLE_STARTING( macos(10.16), ios(14.0), tvos(14.0))
+MPS_CLASS_AVAILABLE_STARTING( macos(11.0), ios(14.0), tvos(14.0))
 @interface MPSGraphOperation : NSObject <NSCopying>
 
 /*! @property   inputTensors
@@ -37,7 +37,7 @@
 /*! @property   controlDependencies
  *  @discussion operations guaranteed to execute before this operation
  */
-@property (readonly, nonnull, nonatomic) NSMutableArray<MPSGraphOperation *> *controlDependencies;
+@property (readonly, nonnull, nonatomic) NSArray<MPSGraphOperation *> *controlDependencies;
 
 /*! @property   graph
  *  @discussion graph on which the operation is defined
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MetalPerformanceShadersGraph.framework/Headers/MPSGraphOptimizerOps.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MetalPerformanceShadersGraph.framework/Headers/MPSGraphOptimizerOps.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MetalPerformanceShadersGraph.framework/Headers/MPSGraphOptimizerOps.h	2020-06-09 03:22:37.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MetalPerformanceShadersGraph.framework/Headers/MPSGraphOptimizerOps.h	2020-07-17 02:24:43.000000000 -0400
@@ -29,12 +29,14 @@
 -(MPSGraphTensor *) stochasticGradientDescentWithLearningRateTensor:(MPSGraphTensor *) learningRateTensor
                                                        valuesTensor:(MPSGraphTensor *) valuesTensor
                                                      gradientTensor:(MPSGraphTensor *) gradientTensor
-                                                               name:(NSString * _Nullable) name;
+                                                               name:(NSString * _Nullable) name
+MPS_SWIFT_NAME( stochasticGradientDescent(learningRate:values:gradient:name:) );
 
 -(MPSGraphOperation *) applyStochasticGradientDescentWithLearningRateTensor:(MPSGraphTensor *) learningRateTensor
                                                                    variable:(MPSGraphVariableOp *) variable
                                                              gradientTensor:(MPSGraphTensor *) gradientTensor
-                                                                       name:(NSString * _Nullable) name;
+                                                                       name:(NSString * _Nullable) name
+MPS_SWIFT_NAME( applyStochasticGradientDescent(learningRate:variable:gradient:name:) );
 
 @end
 
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MetalPerformanceShadersGraph.framework/Headers/MPSGraphRandomOps.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MetalPerformanceShadersGraph.framework/Headers/MPSGraphRandomOps.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MetalPerformanceShadersGraph.framework/Headers/MPSGraphRandomOps.h	2020-06-09 03:22:37.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MetalPerformanceShadersGraph.framework/Headers/MPSGraphRandomOps.h	2020-07-17 02:24:43.000000000 -0400
@@ -2,8 +2,8 @@
 //  MPSGraphRandomOps.h
 //  MPSGraph
 //
-//  Created by Dhruv Saksena on 6/1/20.
-//  Copyright © 2020 Dhruv Saksena. All rights reserved.
+//  Created on 6/1/20.
+//  Copyright © 2020 Apple Inc. All rights reserved.
 //
 
 #ifndef MPSGraphRandomOps_h
@@ -17,11 +17,13 @@
 
 -(MPSGraphTensor *) dropoutTensor:(MPSGraphTensor *) tensor
                              rate:(double) rate
-                             name:(NSString * _Nullable) name;
+                             name:(NSString * _Nullable) name
+MPS_SWIFT_NAME( dropout(_:rate:name:) );
 
 -(MPSGraphTensor *) dropoutTensor:(MPSGraphTensor *) tensor
-                       rateTensor:(MPSGraphTensor *) rateTensor
-                             name:(NSString * _Nullable) name;
+                       rateTensor:(MPSGraphTensor *) rate
+                             name:(NSString * _Nullable) name
+MPS_SWIFT_NAME( dropout(_:rate:name:) );
 
 @end
 
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MetalPerformanceShadersGraph.framework/Headers/MPSGraphResizeOps.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MetalPerformanceShadersGraph.framework/Headers/MPSGraphResizeOps.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MetalPerformanceShadersGraph.framework/Headers/MPSGraphResizeOps.h	2020-06-09 03:22:37.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MetalPerformanceShadersGraph.framework/Headers/MPSGraphResizeOps.h	2020-07-17 06:23:51.000000000 -0400
@@ -13,8 +13,8 @@
 
 typedef NS_ENUM(NSUInteger, MPSGraphResizeMode)
 {
-    MPSGraphResizeNearest        MPS_ENUM_AVAILABLE_STARTING(macos(10.16), ios(14.0), tvos(14.0)) MPS_SWIFT_NAME(explicit)  =  0L,
-    MPSGraphResizeBilinear       MPS_ENUM_AVAILABLE_STARTING(macos(10.16), ios(14.0), tvos(14.0))                           =  1L,
+    MPSGraphResizeNearest        MPS_ENUM_AVAILABLE_STARTING(macos(11.0), ios(14.0), tvos(14.0)) MPS_SWIFT_NAME(explicit)  =  0L,
+    MPSGraphResizeBilinear       MPS_ENUM_AVAILABLE_STARTING(macos(11.0), ios(14.0), tvos(14.0))                           =  1L,
 };
 
 @interface MPSGraph(MPSGraphResizeOps)
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MetalPerformanceShadersGraph.framework/Headers/MPSGraphScatterNDOps.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MetalPerformanceShadersGraph.framework/Headers/MPSGraphScatterNDOps.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MetalPerformanceShadersGraph.framework/Headers/MPSGraphScatterNDOps.h	2020-06-09 03:22:37.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MetalPerformanceShadersGraph.framework/Headers/MPSGraphScatterNDOps.h	2020-07-17 02:24:44.000000000 -0400
@@ -2,8 +2,8 @@
 //  MPSScatterNDOps.h
 //  MPSGraph
 //
-//  Created by Chris Bayley on 3/6/20.
-//  Copyright © 2020 Dhruv Saksena. All rights reserved.
+//  Created on 3/6/20.
+//  Copyright © 2020 Apple Inc. All rights reserved.
 //
 
 #ifndef MPSScatterNDOps_h
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MetalPerformanceShadersGraph.framework/Headers/MPSGraphTensor.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MetalPerformanceShadersGraph.framework/Headers/MPSGraphTensor.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MetalPerformanceShadersGraph.framework/Headers/MPSGraphTensor.h	2020-06-09 03:22:37.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MetalPerformanceShadersGraph.framework/Headers/MPSGraphTensor.h	2020-07-17 06:23:52.000000000 -0400
@@ -21,7 +21,7 @@
  *  @discussion NSCopy will cause a refrence to be taken, this is so NSDictionary can work with the tensor.
  *              All tensors are created, owned and destroyed by the MPSGraph
  */
-MPS_CLASS_AVAILABLE_STARTING( macos(10.16), ios(14.0), tvos(14.0))
+MPS_CLASS_AVAILABLE_STARTING( macos(11.0), ios(14.0), tvos(14.0))
 @interface MPSGraphTensor : NSObject <NSCopying>
 
 /*! @property   shape
@@ -40,11 +40,6 @@
  */
 @property (readonly, nonnull, nonatomic) MPSGraphOperation *operation;
 
-/*! @property   name
- *  @discussion name of the Tensor
- */
-@property (readonly, nonnull, nonatomic) NSString *name;
-
 /*!
  *  @brief Unvaiable, please utilize graph methods to create and initialize tensors
  */
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MetalPerformanceShadersGraph.framework/Headers/MPSGraphTensorData.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MetalPerformanceShadersGraph.framework/Headers/MPSGraphTensorData.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MetalPerformanceShadersGraph.framework/Headers/MPSGraphTensorData.h	2020-07-01 15:13:59.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MetalPerformanceShadersGraph.framework/Headers/MPSGraphTensorData.h	2020-07-17 21:40:20.000000000 -0400
@@ -19,7 +19,7 @@
  *  @discussion MPSGraphTensorData is how we pass data to an MPSGraph, a reference will be taken to your data and used just in time when MPSGraph is run.
  *
  */
-MPS_CLASS_AVAILABLE_STARTING( macos(10.16), ios(14.0), tvos(14.0))
+MPS_CLASS_AVAILABLE_STARTING( macos(11.0), ios(14.0), tvos(14.0))
 @interface MPSGraphTensorData : NSObject
 
 /*! @property   shape
@@ -59,35 +59,40 @@
  */
 -(instancetype) initWithMTLBuffer:(id<MTLBuffer>) buffer
                             shape:(MPSShape *) shape
-                         dataType:(MPSDataType) dataType;
+                         dataType:(MPSDataType) dataType
+MPS_SWIFT_NAME( init(_:shape:dataType:) );
 
 /*! @abstract   Initialize an MPSGraphTensorData with an MPSMatriix
  *              The device of the MPSMatrix will be used to get the MPSDevice for this MPSGraphTensorData.
  *  @param      matrix  MPSMatrix to be used within the MPSGraphTensorData
  *  @return     A valid MPSGraphTensorData, or nil if allocation failure.
  */
--(instancetype) initWithMPSMatrix:(MPSMatrix *) matrix;
+-(instancetype) initWithMPSMatrix:(MPSMatrix *) matrix
+MPS_SWIFT_NAME( init(_:) );
 
 /*! @abstract   Initialize an MPSGraphTensorData with an MPSVector
  *              The device of the MPSVector will be used to get the MPSDevice for this MPSGraphTensorData.
  *  @param      vector  MPSVector to be used within the MPSGraphTensorData
  *  @return     A valid MPSGraphTensorData, or nil if allocation failure.
  */
--(instancetype) initWithMPSVector:(MPSVector *) vector;
+-(instancetype) initWithMPSVector:(MPSVector *) vector
+MPS_SWIFT_NAME( init(_:) );
 
 /*! @abstract   Initialize an MPSGraphTensorData with an MPSNDArray
  *              The device of the MPSNDArray will be used to get the MPSDevice for this MPSGraphTensorData.
  *  @param      ndarray  MPSNDArray to be used within the MPSGraphTensorData
  *  @return     A valid MPSGraphTensorData, or nil if allocation failure.
  */
--(instancetype) initWithMPSNDArray:(MPSNDArray *) ndarray;
+-(instancetype) initWithMPSNDArray:(MPSNDArray *) ndarray
+MPS_SWIFT_NAME( init(_:) );
 
 /*! @abstract   Initialize an MPSGraphTensorData with an MPSImage batch, the dataLayout used will be NHWC,
  *              call a transpose or permute to change to a layout of your choice.
  *  @param      imageBatch  The device on which the kernel will run
  *  @return     A valid MPSGraphTensorData, or nil if allocation failure.
  */
--(instancetype) initWithMPSImageBatch:(MPSImageBatch *) imageBatch;
+-(instancetype) initWithMPSImageBatch:(MPSImageBatch *) imageBatch
+MPS_SWIFT_NAME( init(_:) );
 
 /*! @abstract   Return an mpsndarray object will copy contents if the contents are not stored in an MPSNDArray
  *  @return     A valid MPSNDArray, or nil if allocation fails.
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MetalPerformanceShadersGraph.framework/Headers/MPSGraphTensorShapeOps.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MetalPerformanceShadersGraph.framework/Headers/MPSGraphTensorShapeOps.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MetalPerformanceShadersGraph.framework/Headers/MPSGraphTensorShapeOps.h	2020-06-09 03:22:37.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MetalPerformanceShadersGraph.framework/Headers/MPSGraphTensorShapeOps.h	2020-07-17 02:24:44.000000000 -0400
@@ -18,7 +18,8 @@
 
 -(MPSGraphTensor *) reshapeTensor:(MPSGraphTensor *) tensor
                         withShape:(MPSShape *) shape
-                             name:(NSString * _Nullable) name;
+                             name:(NSString * _Nullable) name
+MPS_SWIFT_NAME( reshape(_:shape:name:) );
 
 -(MPSGraphTensor *) transposeTensor:(MPSGraphTensor *) tensor
                           dimension:(NSUInteger) dimensionIndex

```