#MLCompute.framework
https://github.com/xamarin/xamarin-macios/pull/9335

``` diff
diff -ruN /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCTrainingGraph.h /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCTrainingGraph.h
--- /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCTrainingGraph.h	2020-07-17 06:23:32.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/MLCompute.framework/Headers/MLCTrainingGraph.h	2020-07-30 08:14:52.000000000 -0400
@@ -50,7 +50,8 @@
                                     lossLayer:(MLCLayer * _Nullable)lossLayer
                                     optimizer:(MLCOptimizer * _Nullable)optimizer
     API_DEPRECATED("Please use +graphWithGraphObjects:lossLayer:optimizer: instead",
-                   macos(10.16, 11.0), ios(14.0, 14.0), tvos(14.0, 14.0));
+                   macos(10.16, 11.0), ios(14.0, 14.0), tvos(14.0, 14.0))
+    NS_REFINED_FOR_SWIFT;
 
 /*! @abstract   Create a training graph
     @param      graphObjects    The layers from these graph objects will be added to the training graph

```