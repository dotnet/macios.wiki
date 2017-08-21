#SceneKit.framework

``` diff
diff -ruN /Applications/Xcode9-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/SceneKit.framework/Headers/SCNGeometry.h /Applications/Xcode9-beta6.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/SceneKit.framework/Headers/SCNGeometry.h
--- /Applications/Xcode9-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/SceneKit.framework/Headers/SCNGeometry.h	2017-07-28 02:53:43.000000000 -0400
+++ /Applications/Xcode9-beta6.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/SceneKit.framework/Headers/SCNGeometry.h	2017-08-08 23:17:21.000000000 -0400
@@ -429,7 +429,7 @@
 
 /*!
  @property tessellationPartitionMode
- @abstract Specifies the tessellation partition mode. Defaults to MTLTessellationPartitionModePow2.
+ @abstract Specifies the tessellation partition mode. Defaults to MTLTessellationPartitionModeInteger.
  */
 @property(nonatomic) MTLTessellationPartitionMode tessellationPartitionMode;
 
diff -ruN /Applications/Xcode9-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/SceneKit.framework/Headers/SCNShadable.h /Applications/Xcode9-beta6.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/SceneKit.framework/Headers/SCNShadable.h
--- /Applications/Xcode9-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/SceneKit.framework/Headers/SCNShadable.h	2017-07-28 02:53:43.000000000 -0400
+++ /Applications/Xcode9-beta6.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/SceneKit.framework/Headers/SCNShadable.h	2017-08-09 07:55:06.000000000 -0400
@@ -107,7 +107,7 @@
  |
  | // In Metal, you can also transfer varying values from the vertex shader (geometry modifier) to the fragment shader (surface/fragment modifier)
  | // In one (or both) of the modifier, declare the varying values
- | #pragma varying
+ | #pragma varyings
  | half3 myVec;
  |
  | // Output varying values in the geometry modifier
@@ -150,18 +150,18 @@
  
  Custom uniforms can be animated using explicit animations.
  
- The following GLSL types (and Objective-C counterparts) can be used to declare (and bind) custom uniforms:
+ The following GLSL and Metal Shading Language types (and Objective-C counterparts) can be used to declare (and bind) custom uniforms:
  
- GLSL types    | Objective-C types
- --------------------------------------
- int           | NSNumber, NSInteger, int
- float         | NSNumber, CGFloat, float, double
- vec2          | CGPoint
- vec3          | SCNVector3
- vec4          | SCNVector4
- mat4, mat44   | SCNMatrix4
- sampler2D     | SCNMaterialProperty
- samplerCube   | SCNMaterialProperty (with a cube map)
+ GLSL          | Metal Shading Language | Objective-C
+ --------------┼------------------------┼------------------
+ int           | int                    | NSNumber, NSInteger, int
+ float         | float                  | NSNumber, CGFloat, float, double
+ vec2          | float2                 | CGPoint
+ vec3          | float3                 | SCNVector3
+ vec4          | float4                 | SCNVector4
+ mat4, mat44   | float4x4               | SCNMatrix4
+ sampler2D     |                        | SCNMaterialProperty
+ samplerCube   |                        | SCNMaterialProperty (with a cube map)
  
  The following prefixes are reserved by SceneKit and should not be used in custom names:
  u_
@@ -169,29 +169,29 @@
  v_
  
  SceneKit declares the following built-in uniforms:
- float u_time;                               // The current time, in seconds
- vec2  u_inverseResolution;                  // 1./screen size (available since iOS 9 and macOS 10.11)
- -------------------------------------------------------------------------------------
- mat4  u_modelTransform                      // See SCNModelTransform
- mat4  u_viewTransform                       // See SCNViewTransform
- mat4  u_projectionTransform                 // See SCNProjectionTransform
- mat4  u_normalTransform                     // See SCNNormalTransform
- mat4  u_modelViewTransform                  // See SCNModelViewTransform
- mat4  u_modelViewProjectionTransform        // See SCNModelViewProjectionTransform
- -------------------------------------------------------------------------------------
- mat4  u_inverseModelTransform               // The inverse matrix of u_modelTransform
- mat4  u_inverseViewTransform                // The inverse matrix of u_viewTransform
- mat4  u_inverseProjectionTransform          // The inverse matrix of u_projectionTransform
- mat4  u_inverseModelViewTransform           // The inverse matrix of u_modelViewTransform
- mat4  u_inverseModelViewProjectionTransform // The inverse matrix of u_modelViewProjectionTransform
- -------------------------------------------------------------------------------------
- mat2x3 u_boundingBox;                       // The bounding box of the current geometry, in model space, u_boundingBox[0].xyz and u_boundingBox[1].xyz being respectively the minimum and maximum corner of the box.
- 
- When writing MetalSL shaders (and not going through the GLSL->MetalSL converter), the node dependant parameters are stored in a struct named scn_node (dropping the u_) and the frame dependant are stored in a struct named scn_frame.
- For example u_boundingBox -> scn_node.boundingBox
-             u_modelViewTransform -> scn_node.modelViewTransform
-             u_time -> scn_frame.time
- You can find the complete description of the scn_frame structure (SCNSceneBuffer) in the scn_metal file. The scn_node struct is generated at compile time and have no static definition.
+ 
+ GLSL                                        | Metal Shading Language                                |
+ --------------------------------------------┼-------------------------------------------------------┤
+ float u_time                                | float    scn_frame.time                               | The current time, in seconds
+ vec2  u_inverseResolution                   | float2   scn_frame.inverseResolution                  | 1.0 / screen size
+ --------------------------------------------┼-------------------------------------------------------┤
+ mat4  u_viewTransform                       | float4x4 scn_frame.viewTransform                      | See SCNViewTransform
+ mat4  u_inverseViewTransform                | float4x4 scn_frame.inverseViewTransform               |
+ mat4  u_projectionTransform                 | float4x4 scn_frame.projectionTransform                | See SCNProjectionTransform
+ mat4  u_inverseProjectionTransform          | float4x4 scn_frame.inverseProjectionTransform         |
+ --------------------------------------------┼-------------------------------------------------------┤
+ mat4  u_normalTransform                     | float4x4 scn_node.normalTransform                     | See SCNNormalTransform
+ mat4  u_modelTransform                      | float4x4 scn_node.modelTransform                      | See SCNModelTransform
+ mat4  u_inverseModelTransform               | float4x4 scn_node.inverseModelTransform               |
+ mat4  u_modelViewTransform                  | float4x4 scn_node.modelViewTransform                  | See SCNModelViewTransform
+ mat4  u_inverseModelViewTransform           | float4x4 scn_node.inverseModelViewTransform           |
+ mat4  u_modelViewProjectionTransform        | float4x4 scn_node.modelViewProjectionTransform        | See SCNModelViewProjectionTransform
+ mat4  u_inverseModelViewProjectionTransform | float4x4 scn_node.inverseModelViewProjectionTransform |
+ --------------------------------------------┼-------------------------------------------------------┤
+ mat2x3 u_boundingBox;                       | float2x3 scn_node.boundingBox                         | The bounding box of the current geometry, in model space, u_boundingBox[0].xyz and u_boundingBox[1].xyz being respectively the minimum and maximum corner of the box.
+ 
+ When writing shaders using the Metal Shading Language a complete description of the type of the scn_frame variable (SCNSceneBuffer) can be found in the <SceneKit/scn_metal> header file.
+ The type of the scn_node variable is generated at compile time and there's no corresponding header file in the framework.
  
  Shader modifiers can be used to tweak SceneKit rendering by adding custom code at the following entry points:
  1. vertex

```