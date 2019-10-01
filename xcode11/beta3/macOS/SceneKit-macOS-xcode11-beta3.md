#SceneKit.framework
https://github.com/xamarin/xamarin-macios/pull/7140

``` diff
diff -ruN /tmp/95550-21666/SceneKit.framework/Headers/SCNShadable.h /Applications/Xcode11-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/SceneKit.framework/Headers/SCNShadable.h
--- /tmp/95550-21666/SceneKit.framework/Headers/SCNShadable.h	2019-07-02 15:22:22.000000000 -0400
+++ /Applications/Xcode11-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/SceneKit.framework/Headers/SCNShadable.h	2019-06-28 06:34:14.000000000 -0400
@@ -418,7 +418,7 @@
  Example: Simple sinusoidal deformation
  
      GLSL
-     | uniform Amplitude = 0.1;
+     | uniform float Amplitude = 0.1;
      |
      | _geometry.position.xyz += _geometry.normal * (Amplitude * _geometry.position.y * _geometry.position.x) * sin(u_time);
  
@@ -426,7 +426,7 @@
      | #pragma arguments
      | float Amplitude;
      |
-     | _geometry.position.xyz += _geometry.normal * (Amplitude * _geometry.position.y * _geometry.position.x) * sin(u_time);
+     | _geometry.position.xyz += _geometry.normal * (Amplitude * _geometry.position.y * _geometry.position.x) * sin(scn_frame.time);
  
  */
 SCN_EXPORT SCNShaderModifierEntryPoint const SCNShaderModifierEntryPointGeometry API_AVAILABLE(macos(10.9));

```