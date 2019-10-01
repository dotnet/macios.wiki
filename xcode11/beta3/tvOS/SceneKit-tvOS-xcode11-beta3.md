#SceneKit.framework
https://github.com/xamarin/xamarin-macios/pull/7140

``` diff
diff -ruN /tmp/1499-6498/SceneKit.framework/Headers/SCNShadable.h /Applications/Xcode11-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/SceneKit.framework/Headers/SCNShadable.h
--- /tmp/1499-6498/SceneKit.framework/Headers/SCNShadable.h	2019-07-02 15:24:21.000000000 -0400
+++ /Applications/Xcode11-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/SceneKit.framework/Headers/SCNShadable.h	2019-06-28 06:38:46.000000000 -0400
@@ -379,7 +379,7 @@
  Example: Simple sinusoidal deformation
  
      GLSL
-     | uniform Amplitude = 0.1;
+     | uniform float Amplitude = 0.1;
      |
      | _geometry.position.xyz += _geometry.normal * (Amplitude * _geometry.position.y * _geometry.position.x) * sin(u_time);
  
@@ -387,7 +387,7 @@
      | #pragma arguments
      | float Amplitude;
      |
-     | _geometry.position.xyz += _geometry.normal * (Amplitude * _geometry.position.y * _geometry.position.x) * sin(u_time);
+     | _geometry.position.xyz += _geometry.normal * (Amplitude * _geometry.position.y * _geometry.position.x) * sin(scn_frame.time);
  
  */
 SCN_EXPORT SCNShaderModifierEntryPoint const SCNShaderModifierEntryPointGeometry API_AVAILABLE(macos(10.9));

```