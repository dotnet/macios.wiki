# MLCompute.framework
https://github.com/xamarin/xamarin-macios/pull/10905

``` diff
diff -ruN /Applications/Xcode_12.5.0-beta.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCGraph.h /Applications/Xcode_12.5.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCGraph.h
--- /Applications/Xcode_12.5.0-beta.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCGraph.h	2021-01-28 15:31:12.000000000 -0500
+++ /Applications/Xcode_12.5.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCGraph.h	2021-02-15 02:35:33.000000000 -0500
@@ -142,19 +142,19 @@
 NS_REFINED_FOR_SWIFT;
 
 /*! @abstract   Add a scatter layer to the graph
-    @param      dimension       The dimension along which to index
-    @param      source              The updates to use with scattering with index positions specified in indices to result tensor
-    @param      indices            The index of elements to scatter
-    @param      copyFrom          The source tensor whose data is  to be first copied to the result tensor
-    @param      reduceType     The reduction type applied for all values in source tensor that are scattered to a specific location in the result tensor.
-                            Must be: MLCReductionTypeNone or MLCReductionTypeSum.
+    @param      dimension             The dimension along which to index
+    @param      source                    The updates to use with scattering with index positions specified in indices to result tensor
+    @param      indices                  The index of elements to scatter
+    @param      copyFrom                The source tensor whose data is  to be first copied to the result tensor
+    @param      reductionType     The reduction type applied for all values in source tensor that are scattered to a specific location in the result tensor.
+                                Must be: MLCReductionTypeNone or MLCReductionTypeSum.
     @return     A result tensor
  */
 - (MLCTensor * _Nullable)scatterWithDimension:(NSUInteger)dimension
                                        source:(MLCTensor *)source
                                       indices:(MLCTensor *)indices
                                      copyFrom:(MLCTensor *)copyFrom
-                                   reduceType:(MLCReductionType)reduceType
+                                reductionType:(MLCReductionType)reductionType
 MLCOMPUTE_AVAILABLE_STARTING(macos(11.3), ios(14.5), tvos(14.5));
 
 /*! @abstract   Add a gather layer to the graph
diff -ruN /Applications/Xcode_12.5.0-beta.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCScatterLayer.h /Applications/Xcode_12.5.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCScatterLayer.h
--- /Applications/Xcode_12.5.0-beta.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCScatterLayer.h	2021-01-28 15:31:11.000000000 -0500
+++ /Applications/Xcode_12.5.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCScatterLayer.h	2021-02-15 02:35:32.000000000 -0500
@@ -26,19 +26,19 @@
  */
 @property (readonly, nonatomic) NSUInteger dimension;
 
-/*! @property   reduceType
+/*! @property   reductionType
     @abstract   The reduction type applied for all values in source tensor that are scattered to a specific location in the result tensor.
                 Must be: MLCReductionTypeNone or MLCReductionTypeSum. 
  */
-@property (readonly, nonatomic) MLCReductionType reduceType;
+@property (readonly, nonatomic) MLCReductionType reductionType;
 
 /*! @abstract   Create a scatter layer
     @param      dimension  The dimension along which to index
-    @param      reduceType  The reduction type to use
+    @param      reductionType  The reduction type to use
     @return     A new scatter layer
  */
 + (instancetype _Nullable)layerWithDimension:(NSUInteger)dimension
-                                  reduceType:(MLCReductionType)reduceType;
+                               reductionType:(MLCReductionType)reductionType;
 
 @end
 

```