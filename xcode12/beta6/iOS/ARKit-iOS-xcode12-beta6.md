#ARKit.framework

``` diff
diff -ruN /Applications/Xcode_12.0.0-beta5.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARConfiguration.h /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARConfiguration.h
--- /Applications/Xcode_12.0.0-beta5.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARConfiguration.h	2020-08-13 13:12:19.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARConfiguration.h	2020-08-21 12:57:44.000000000 -0400
@@ -57,7 +57,7 @@
     ARFrameSemanticSceneDepth API_AVAILABLE(ios(14.0)) = (1 << 3),
     
     /**
-     Filtered Scene Depth.
+     Smoothed Scene Depth.
      @discussion Each capturedImage will have an associated scene depth data that is temporally smoothed.
      @see - [ARFrame smoothedSceneDepth]
     */

```