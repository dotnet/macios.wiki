# MLCompute.framework
https://github.com/xamarin/xamarin-macios/pull/9406

``` diff
diff -ruN /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCLayer.h /Applications/Xcode_12.0.0-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCLayer.h
--- /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCLayer.h	2020-07-30 18:53:51.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCLayer.h	2020-08-13 07:35:19.000000000 -0400
@@ -41,12 +41,12 @@
  */
 @property (readwrite, nonatomic) BOOL isDebuggingEnabled;
 
-/*! @abstract   Determine whether the given data type is supported by the device when run with this layer
+/*! @abstract   Determine whether instances of this layer accept source tensors of the given data type on the given device.
     @param      dataType   A data type of a possible input tensor to the layer
-    @param      deviceType   The type of the device
+    @param      device     A device
     @return     A boolean indicating whether the data type is supported
  */
-- (BOOL)supportsDataType:(MLCDataType)dataType forDeviceType:(MLCDeviceType)deviceType;
++ (BOOL)supportsDataType:(MLCDataType)dataType onDevice:(MLCDevice *)device;
 
 /* This is a virtual base class. Make MLCLayer subclass objects instead. */
 + (instancetype)new NS_UNAVAILABLE;
diff -ruN /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCLossLayer.h /Applications/Xcode_12.0.0-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCLossLayer.h
--- /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCLossLayer.h	2020-07-31 13:12:25.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCLossLayer.h	2020-08-13 13:11:27.000000000 -0400
@@ -14,7 +14,6 @@
 
 @class MLCDevice;
 @class MLCTensor;
-@protocol MLCCustomLossFunction;
 
 NS_ASSUME_NONNULL_BEGIN
 
diff -ruN /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCSGDOptimizer.h /Applications/Xcode_12.0.0-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCSGDOptimizer.h
--- /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCSGDOptimizer.h	2020-07-30 18:53:50.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCSGDOptimizer.h	2020-08-13 07:35:18.000000000 -0400
@@ -24,13 +24,6 @@
  */
 @property (readonly, nonatomic) float momentumScale;
 
-/*! @property   usesNestrovMomentum
-    @abstract   A boolean that specifies whether to apply nesterov momentum or not.
-    @discussion The default is false.
- */
-@property (readonly, nonatomic) BOOL usesNestrovMomentum
-    API_DEPRECATED("Please use -usesNesterovMomentum instead", macos(10.16, 11.0), ios(14.0, 14.0), tvos(14.0, 14.0));
-
 /*! @property   usesNesterovMomentum
     @abstract   A boolean that specifies whether to apply nesterov momentum or not.
     @discussion The default is false.
diff -ruN /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCTrainingGraph.h /Applications/Xcode_12.0.0-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCTrainingGraph.h
--- /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCTrainingGraph.h	2020-07-30 18:53:51.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCTrainingGraph.h	2020-08-13 07:35:19.000000000 -0400
@@ -32,23 +32,12 @@
  */
 @property (readonly, nonatomic, nullable, retain) MLCOptimizer *optimizer;
 
-/*! @abstract   Create a training graph
-    @param      graphObjects    The layers from these graph objects will be added to the training graph
-    @param      lossLayer           The loss layer to use.  The loss layer can also be added to the training graph
-                              using nodeWithLayer:sources:lossLabels
-    @param      optimizer           The optimizer to use
-    @return     A new training graph object
- */
-+ (instancetype)trainingGraphWithGraphObjects:(NSArray<MLCGraph *> *)graphObjects
-                                    lossLayer:(MLCLayer * _Nullable)lossLayer
-                                    optimizer:(MLCOptimizer * _Nullable)optimizer
-    API_DEPRECATED("Please use +graphWithGraphObjects:lossLayer:optimizer: instead",
-                   macos(10.16, 11.0), ios(14.0, 14.0), tvos(14.0, 14.0))
-    NS_REFINED_FOR_SWIFT;
-
 /*! @property   The device memory size used by the training graph
     @abstract   Returns the total size in bytes of device memory used for all intermediate tensors
                 for forward, gradient passes and optimizer update for all layers in the training graph.
+                We recommend executing an iteration before checking the device memory size as
+                the buffers needed get allocated when the corresponding pass such as gradient,
+                optimizer update is executed.
     @return     A NSUInteger value
  */
 @property (readonly, nonatomic) NSUInteger   deviceMemorySize;

```