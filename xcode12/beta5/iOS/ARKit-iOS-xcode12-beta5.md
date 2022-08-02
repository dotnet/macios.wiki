#ARKit.framework
https://github.com/xamarin/xamarin-macios/pull/9402

``` diff
diff -ruN /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARConfiguration.h /Applications/Xcode_12.0.0-beta5.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARConfiguration.h
--- /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARConfiguration.h	2020-07-31 13:13:17.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta5.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARConfiguration.h	2020-08-13 13:12:19.000000000 -0400
@@ -51,11 +51,18 @@
     
     /**
      Scene Depth.
-     @discussion Each capturedImage will have an associated captured depth data.
+     @discussion Each capturedImage will have an associated scene depth data.
      @see - [ARFrame sceneDepth]
     */
     ARFrameSemanticSceneDepth API_AVAILABLE(ios(14.0)) = (1 << 3),
     
+    /**
+     Filtered Scene Depth.
+     @discussion Each capturedImage will have an associated scene depth data that is temporally smoothed.
+     @see - [ARFrame smoothedSceneDepth]
+    */
+    ARFrameSemanticSmoothedSceneDepth API_AVAILABLE(ios(14.0)) = (1 << 4),
+    
 } NS_SWIFT_NAME(ARConfiguration.FrameSemantics);
 
 /**
diff -ruN /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARFrame.h /Applications/Xcode_12.0.0-beta5.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARFrame.h
--- /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARFrame.h	2020-07-31 13:13:17.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta5.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARFrame.h	2020-08-13 13:19:11.000000000 -0400
@@ -183,6 +183,13 @@
 @property (nonatomic, strong, nullable, readonly) ARDepthData *sceneDepth API_AVAILABLE(ios(14.0));
 
 /**
+ Scene depth data, smoothed for temporal consistency.
+ @see ARFrameSemanticSmoothedSceneDepth.
+ @see -[ARConfiguration setFrameSemantics:]
+ */
+@property (nonatomic, strong, nullable, readonly) ARDepthData *smoothedSceneDepth API_AVAILABLE(ios(14.0));
+
+/**
  Searches the frame for objects corresponding to a point in the captured image.
  
  @discussion A 2D point in the captured image’s coordinate space can refer to any point along a line segment

```