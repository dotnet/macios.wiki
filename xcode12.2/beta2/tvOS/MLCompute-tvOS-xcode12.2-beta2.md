# MLCompute.framework
https://github.com/xamarin/xamarin-macios/pull/9806

``` diff
diff -ruN /Applications/Xcode_12.2.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCDevice.h /Applications/Xcode_12.2.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCDevice.h
--- /Applications/Xcode_12.2.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCDevice.h	2020-09-13 14:47:46.000000000 -0400
+++ /Applications/Xcode_12.2.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCDevice.h	2020-09-24 14:36:11.000000000 -0400
@@ -13,7 +13,13 @@
 NS_ASSUME_NONNULL_BEGIN
 
 /*! @class      MLCDevice
-    @discussion A device that will be used to execute a neural network
+    @discussion A device that will be used to execute a neural network.
+                If a MLCdevice is created with multiple devices using the [devicesWithType:selectMultipleDvices], on configurations
+                where multiple GPUs are available such as on the Mac Pro, the framework may transparently schedule the execution
+                across multiple GPUs.  There are some requirements for a MLCDevice with multiple devices such as there can only be
+                one training and/or inference graph associated with this device.  If multiple graphs are used, they must be compiled using
+                MLCGraphCompilationOptionsLinkGraphs specified in compileOptions and the multiple graphs should be linked together
+                with linkWithGraphs.
  */
 MLCOMPUTE_CLASS_AVAILABLE_STARTING(macos(11.0), ios(14.0), tvos(14.0))
 @interface MLCDevice : NSObject<NSCopying>
@@ -45,6 +51,14 @@
  */
 + (instancetype _Nullable)deviceWithType:(MLCDeviceType)type;
 
+/*! @abstract   Create a MLCDevice object that uses multiple devices if available
+    @param      type    A device type
+    @param      selectsMultipleComputeDevices    A boolean to indicate whether to select multiple compute devices
+    @return     A new device object
+ */
++ (instancetype _Nullable)deviceWithType:(MLCDeviceType)type
+           selectsMultipleComputeDevices:(BOOL)selectsMultipleComputeDevices;
+
 /*! @abstract   Create a MLCDevice object
     @discussion This method can be used by developers to select specific GPUs
     @param      gpus    List of Metal devices
diff -ruN /Applications/Xcode_12.2.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCInferenceGraph.h /Applications/Xcode_12.2.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCInferenceGraph.h
--- /Applications/Xcode_12.2.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCInferenceGraph.h	2020-09-14 12:39:35.000000000 -0400
+++ /Applications/Xcode_12.2.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCInferenceGraph.h	2020-09-24 13:30:34.000000000 -0400
@@ -80,7 +80,7 @@
     @param      graphs     The list of inference graphs to link
     @return     A boolean indicating success or failure
  */
-- (BOOL)linkWithGraphs:(NSArray<MLCInferenceGraph *> * _Nullable)graphs
+- (BOOL)linkWithGraphs:(NSArray<MLCInferenceGraph *> *)graphs
     NS_SWIFT_NAME(link(with:));
 
 /*! @abstract   Execute the inference graph with given input data
diff -ruN /Applications/Xcode_12.2.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCTrainingGraph.h /Applications/Xcode_12.2.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCTrainingGraph.h
--- /Applications/Xcode_12.2.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCTrainingGraph.h	2020-09-13 14:53:10.000000000 -0400
+++ /Applications/Xcode_12.2.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCTrainingGraph.h	2020-09-24 13:30:35.000000000 -0400
@@ -111,7 +111,7 @@
     @param      graphs       The list of training graphs to link
     @return     A boolean indicating success or failure
  */
-- (BOOL)linkWithGraphs:(NSArray<MLCTrainingGraph *> * _Nullable)graphs;
+- (BOOL)linkWithGraphs:(NSArray<MLCTrainingGraph *> *)graphs;
 
 /*! @abstract   Get the gradient tensor for an input tensor
     @param      input   The input tensor
diff -ruN /Applications/Xcode_12.2.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCTypes.h /Applications/Xcode_12.2.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCTypes.h
--- /Applications/Xcode_12.2.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCTypes.h	2020-09-13 14:53:11.000000000 -0400
+++ /Applications/Xcode_12.2.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCTypes.h	2020-09-24 04:14:06.000000000 -0400
@@ -84,9 +84,6 @@
     MLCDeviceTypeGPU NS_SWIFT_NAME(gpu) = 1,
     /*! The any device type.  When selected, the framework will automatically use the appropriate devices to achieve the best
      *  performance.
-     *
-     *  @discussion On configurations where multiple GPUs are available such as on the Mac Pro, the framework will also transparently
-     *      schedule the execution across multiple GPUs.
      */
     MLCDeviceTypeAny = 2,
 

```