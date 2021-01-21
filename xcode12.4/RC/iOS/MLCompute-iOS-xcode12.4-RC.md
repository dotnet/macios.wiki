#MLCompute.framework

``` diff
diff -ruN /Applications/Xcode_12.3.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCLSTMLayer.h /Applications/Xcode_12.4.0-rc.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCLSTMLayer.h
--- /Applications/Xcode_12.3.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCLSTMLayer.h	2020-11-30 01:04:56.000000000 -0500
+++ /Applications/Xcode_12.4.0-rc.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCLSTMLayer.h	2021-01-08 12:24:45.000000000 -0500
@@ -20,7 +20,8 @@
 NS_ASSUME_NONNULL_BEGIN
 
 /*! @class      MLCLSTMLayer
-    @discussion A LSTM layer
+    @abstract   A LSTM layer
+    @discussion The hidden and cell state for inputs and outputs have a layout of [numberOfLayers, numberOfDirections, batchSize, hiddenSize].
  */
 MLCOMPUTE_CLASS_AVAILABLE_STARTING(macos(11.0), ios(14.0), tvos(14.0))
 @interface MLCLSTMLayer : MLCLayer

```