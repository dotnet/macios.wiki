#MPSNeuralNetwork.framework

``` diff
diff -ruN /Applications/Xcode_13.0.0-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSNNReduce.h /Applications/Xcode_13.0.0-rc.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSNNReduce.h
--- /Applications/Xcode_13.0.0-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSNNReduce.h	2021-08-07 08:50:40.000000000 -0400
+++ /Applications/Xcode_13.0.0-rc.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSNNReduce.h	2021-08-03 21:49:36.000000000 -0400
@@ -46,13 +46,6 @@
  */
 @property (readwrite, nonatomic) MTLRegion clipRectSource;
 
-/*!
- * @discussion Since the clipRectSource replaces the MPSCNNKernel offset parameter for this filter,
- *             this property is deprecated..
- */
-@property (readwrite, nonatomic) MPSOffset offset    MPS_AVAILABLE_STARTING_BUT_DEPRECATED( "Please use clipRectSource property instead",
-                                                                                           macos(10.13.4, 10.15), ios(11.3, 13.0), tvos(11.3, 13.0) )  MPS_UNAVAILABLE(macCatalyst);
-
 /*
  * You must use one of the sub-classes of MPSNNReduceUnary.
  */
@@ -477,20 +470,6 @@
  */
 @property (readwrite, nonatomic) MTLRegion secondarySourceClipRect;
 
-/*!
- * @discussion Since the clipRectSource replaces the MPSCNNKernel offset parameter for this filter,
- *             this property is deprecated..
- */
-@property (readwrite, nonatomic) MPSOffset primaryOffset    MPS_AVAILABLE_STARTING_BUT_DEPRECATED( "Please use primarySourceClipRect property instead",
-                                                                                           macos(10.13.4, 10.15), ios(11.3, 13.0), tvos(11.3, 13.0) )  MPS_UNAVAILABLE(macCatalyst);
-
-/*!
- * @discussion Since the clipRectSource replaces the MPSCNNKernel offset parameter for this filter,
- *             this property is deprecated..
- */
-@property (readwrite, nonatomic) MPSOffset secondaryOffset    MPS_AVAILABLE_STARTING_BUT_DEPRECATED( "Please use secondarySourceClipRect property instead",
-                                                                                           macos(10.13.4, 10.15), ios(11.3, 13.0), tvos(11.3, 13.0) )  MPS_UNAVAILABLE(macCatalyst);
-
 /*
  * You must use one of the sub-classes of MPSNNReduceBinary.
  */
diff -ruN /Applications/Xcode_13.0.0-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSNeuralNetworkTypes.h /Applications/Xcode_13.0.0-rc.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSNeuralNetworkTypes.h
--- /Applications/Xcode_13.0.0-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSNeuralNetworkTypes.h	2021-08-07 08:53:50.000000000 -0400
+++ /Applications/Xcode_13.0.0-rc.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MetalPerformanceShaders.framework/Frameworks/MPSNeuralNetwork.framework/Headers/MPSNeuralNetworkTypes.h	2021-08-03 21:49:36.000000000 -0400
@@ -295,8 +295,8 @@
  *              from fusing away nodes involving images created by the padding policy because it doesn't know what the
  *              custom padding policy does. If the changes made by the padding policy modify to the MPSImageDescriptor
  *              alone (and not, critically, the MPSKernel properties or image dimensions) then it may be acceptable to pass
- *              MPSNNPaddingMethodCustomAllowForNodeFusion, which allows the fusion to proceed even with a custom
- *              padding policy. In usage of MPSNNPaddingMethodCustomAllowForNodeFusion, you are guaranteeing to MPS
+ *              MPSNNPaddingMethodCustomWhitelistForNodeFusion, which allows the fusion to proceed even with a custom
+ *              padding policy. In usage of MPSNNPaddingMethodCustomWhitelistForNodeFusion, you are guaranteeing to MPS
  *              that it can fuse the node with an adjacent filter node if it can. It makes no further checks.   You can
  *              get a detailed printout of graph optimizations including reasons why they didn't happen by setting the
  *              MPS_LOG_INFO environment variable.
@@ -340,8 +340,7 @@
         MPSNNPaddingMethodSizeSame                      MPS_ENUM_AVAILABLE_STARTING( macos(10.13), ios(11.0), macCatalyst(13.0), tvos(11.0))  = 1UL << 4,        ///< The result is the same size as the input image (before strides)
         MPSNNPaddingMethodSizeFull                      MPS_ENUM_AVAILABLE_STARTING( macos(10.13), ios(11.0), macCatalyst(13.0), tvos(11.0))  = 2UL << 4,        ///< The result is the largest image for which *any* source pixel is valid for result pixels
         MPSNNPaddingMethodSize_reserved                 MPS_ENUM_AVAILABLE_STARTING( macos(10.13), ios(11.0), macCatalyst(13.0), tvos(11.0))  = 3UL << 4,
-        MPSNNPaddingMethodCustomWhitelistForNodeFusion  MPS_ENUM_AVAILABLE_STARTING_BUT_DEPRECATED("Use MPSNNPaddingMethodCustomAllowForNodeFusion instead.",  macos(10.14, 12.0), ios(12.0, 15.0), macCatalyst(13.0, 15.0), tvos(12.0, 15.0))  = (1UL << 13),
-        MPSNNPaddingMethodCustomAllowForNodeFusion      MPS_ENUM_AVAILABLE_STARTING( macos(12.0), ios(15.0), macCatalyst(15.0), tvos(15.0))  = (1UL << 13),   ///< By itself, MPSNNPaddingMethodCustom will inhibit automatic fusion between nodes producing and consuming the image described by the padding policy. MPSNNPaddingMethodCustomAllowForNodeFusion signals that the custom method is benign and fusion may go ahead.
+        MPSNNPaddingMethodCustomWhitelistForNodeFusion  MPS_ENUM_AVAILABLE_STARTING( macos(10.14), ios(12.0), macCatalyst(13.0), tvos(12.0))  = (1UL << 13),   ///< By itself, MPSNNPaddingMethodCustom will inhibit automatic fusion between nodes producing and consuming the image described by the padding policy. MPSNNPaddingMethodCustomWhitelistForNodeFusion signals that the custom method is benign and fusion may go ahead.
         MPSNNPaddingMethodCustom                        MPS_ENUM_AVAILABLE_STARTING( macos(10.13), ios(11.0), macCatalyst(13.0), tvos(11.0))  = (1UL << 14),   ///< Use destinationImageDescriptorForSourceImages:sourceStates:forKernel:suggestedDescriptor: to calculate padding and offset.
         MPSNNPaddingMethodSizeMask                      MPS_ENUM_AVAILABLE_STARTING( macos(10.13), ios(11.0), macCatalyst(13.0), tvos(11.0))  = 0x7f0,
 

```