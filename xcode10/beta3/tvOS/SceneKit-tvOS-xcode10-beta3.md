#SceneKit.framework

``` diff
diff -ruN /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/SceneKit.framework/Headers/SCNPhysicsWorld.h /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/SceneKit.framework/Headers/SCNPhysicsWorld.h
--- /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/SceneKit.framework/Headers/SCNPhysicsWorld.h	2018-06-14 08:49:42.000000000 -0400
+++ /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/SceneKit.framework/Headers/SCNPhysicsWorld.h	2018-06-29 12:41:51.000000000 -0400
@@ -63,7 +63,9 @@
 @property(nonatomic) NSTimeInterval timeStep;
 
 //A delegate that is called when two physic bodies come in contact with each other.
-@property(atomic, assign, nullable) id <SCNPhysicsContactDelegate> contactDelegate;
+//On iOS 11 or lower the property is unsafe_unretained and it's the responsibility of the client to set it to nil before deallocating the delegate.
+//Starting in iOS12, the property is weak
+@property(atomic, weak, nullable) id <SCNPhysicsContactDelegate> contactDelegate;
 
 //Behaviors management
 - (void)addBehavior:(SCNPhysicsBehavior *)behavior;
diff -ruN /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/SceneKit.framework/Headers/SCNSceneRenderer.h /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/SceneKit.framework/Headers/SCNSceneRenderer.h
--- /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/SceneKit.framework/Headers/SCNSceneRenderer.h	2018-06-14 05:00:04.000000000 -0400
+++ /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/SceneKit.framework/Headers/SCNSceneRenderer.h	2018-06-29 12:41:51.000000000 -0400
@@ -94,7 +94,7 @@
  @property delegate
  @abstract Specifies the renderer delegate.
  */
-@property(nonatomic, assign, nullable) id <SCNSceneRendererDelegate> delegate;
+@property(nonatomic, weak, nullable) id <SCNSceneRendererDelegate> delegate;
 
 /*!
  @method hitTest:options:
diff -ruN /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/SceneKit.framework/Headers/SCNShadable.h /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/SceneKit.framework/Headers/SCNShadable.h
--- /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/SceneKit.framework/Headers/SCNShadable.h	2018-06-14 08:49:42.000000000 -0400
+++ /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/SceneKit.framework/Headers/SCNShadable.h	2018-06-29 10:31:30.000000000 -0400
@@ -93,112 +93,131 @@
  @abstract Dictionary of shader modifiers snippets, targeting entry points. The valid keys are the entry points described in the "Shader Modifier Entry Point" constants. The values are the code snippets formatted as described below.
  @discussion Shader modifiers allow you to inject shader code in the standard shaders of SceneKit. This injection is allowed in few controlled entry points, allowing specific kind of tasks in specific context. Each modifier can operate on specific structures along with access to global uniforms, that could be the standard SceneKit uniforms or its own declared uniforms.
  
+ Shader modifiers can be used to tweak SceneKit rendering by adding custom code at the following entry points:
+     1. vertex   (SCNShaderModifierEntryPointGeometry)
+     2. surface  (SCNShaderModifierEntryPointSurface)
+     3. lighting (SCNShaderModifierEntryPointLightingModel)
+     4. fragment (SCNShaderModifierEntryPointFragment)
+ See below for a detailed explanation of these entry points and the context they provide.
+ 
+ Shader modifiers can be written in either GLSL or the Metal Shading Language. Metal shaders won't run on iOS 8 and macOS 10.10 or earlier.
+ 
  The structure of a shader modifier is:
  
- | // Custom GLSL uniforms declarations are of the form: [uniform type uniformName [= defaultValue]]
- | uniform float myGrayAmount = 3.0;
- |
- | // Custom Metal uniforms declarations require a #pragma and are of the form: [type name]
- | #pragma arguments
- | float myGrayAmount;
- |
- | // In Metal, you can also transfer varying values from the vertex shader (geometry modifier) to the fragment shader (surface/fragment modifier)
- | // In one (or both) of the modifier, declare the varying values
- | #pragma varyings
- | half3 myVec;
- |
- | // Output varying values in the geometry modifier
- | out.myVec = _geometry.normal.xyz * 0.5h + 0.5h;
- |
- | // And use them in the fragment modifier
- | _output.color.rgb = saturate(in.myVec);
- |
- | // Optional global function definitions (for Metal: references to uniforms in global functions are not supported).
- | float mySin(float t) {
- |    return sin(t);
- | }
- |
- | [#pragma transparent | opaque]
- | [#pragma body]
- |
- | // the shader modifier code snippet itself
- | float3 myColor = myGrayAmount;
- | _output.color.rgb += myColor;
+     GLSL
+     | uniform float myGrayAmount = 3.0; // Custom GLSL uniforms declarations are of the form `[uniform type uniformName [= defaultValue]]`
+     |
+     | // Optional global function definitions (for Metal: references to uniforms in global functions are not supported).
+     | float mySin(float t) {
+     |    return sin(t);
+     | }
+     |
+     | [#pragma transparent | opaque]
+     | [#pragma body]
+     |
+     | // the shader modifier code snippet itself
+     | vec3 myColor = myGrayAmount;
+     | _output.color.rgb += myColor;
+ 
+     Metal Shading Language
+     | #pragma arguments
+     | float myGrayAmount; // Custom Metal uniforms declarations require a #pragma and are of the form `[type name]`
+     |
+     | // Optional global function definitions (for Metal: references to uniforms in global functions are not supported).
+     | float mySin(float t) {
+     |    return sin(t);
+     | }
+     |
+     | [#pragma transparent | opaque]
+     | [#pragma body]
+     |
+     | // the shader modifier code snippet itself
+     | float3 myColor = myGrayAmount;
+     | _output.color.rgb += myColor;
  
  The `#pragma body` directive
- Is only needed if you declared functions that must not be included in the shader code itself.
+     Is only needed if you declared functions that must not be included in the shader code itself.
  
  The `#pragma transparent` directive
- Forces the rendering to be blended using the following equation:
- _output.color.rgb + (1 - _output.color.a) * dst.rgb;
- where `dst` represents the current fragment color. The rgb components must be premultiplied.
+     Forces the rendering to be blended using the following equation:
+         _output.color.rgb + (1 - _output.color.a) * dst.rgb;
+     where `dst` represents the current fragment color. The rgb components must be premultiplied.
  
  The `#pragma opaque` directive
- Forces the rendering to be opaque. It then ignores the alpha component of the fragment.
+     Forces the rendering to be opaque. It then ignores the alpha component of the fragment.
  
- The SCNGeometry and SCNMaterial classes are key-value coding compliant classes, which means that you can set values for arbitrary keys. Even if the key `myAmplitude` is not a declared property of the class, you can still set a value for it.
- Declaring a `myAmplitude` uniform in the shader modifier makes SceneKit observe the reveiver's `myAmplitude` key. Any change to that key will make SceneKit bind the uniform with the new value.
- Common scalar types wrapped by NSValue are supported.
- Metal Only: 
- - MTLBuffer are also supported as values (introduced in macOS 10.13, iOS 11.0 and tvOS 11.0)
- - Complex data types (struct) declared in the Metal shader are supported.
-    - You can set them as a whole using NSData.
-    - Or you can set individual struct members using the member name as key and a value compatible with the member type.
- 
- Custom uniforms can be animated using explicit animations.
- 
- The following GLSL and Metal Shading Language types (and Objective-C counterparts) can be used to declare (and bind) custom uniforms:
- 
- GLSL          | Metal Shading Language | Objective-C
- --------------┼------------------------┼------------------
- int           | int                    | NSNumber, NSInteger, int
- float         | float                  | NSNumber, CGFloat, float, double
- vec2          | float2                 | CGPoint
- vec3          | float3                 | SCNVector3
- vec4          | float4                 | SCNVector4
- mat4, mat44   | float4x4               | SCNMatrix4
- sampler2D     | texture2d              | SCNMaterialProperty
- samplerCube   | texturecube            | SCNMaterialProperty (with a cube map)
- 
- The following prefixes are reserved by SceneKit and should not be used in custom names:
- u_
- a_
- v_
- 
- SceneKit declares the following built-in uniforms:
- 
- GLSL                                        | Metal Shading Language                                |
- --------------------------------------------┼-------------------------------------------------------┤
- float u_time                                | float    scn_frame.time                               | The current time, in seconds
- vec2  u_inverseResolution                   | float2   scn_frame.inverseResolution                  | 1.0 / screen size
- --------------------------------------------┼-------------------------------------------------------┤
- mat4  u_viewTransform                       | float4x4 scn_frame.viewTransform                      | See SCNViewTransform
- mat4  u_inverseViewTransform                | float4x4 scn_frame.inverseViewTransform               |
- mat4  u_projectionTransform                 | float4x4 scn_frame.projectionTransform                | See SCNProjectionTransform
- mat4  u_inverseProjectionTransform          | float4x4 scn_frame.inverseProjectionTransform         |
- --------------------------------------------┼-------------------------------------------------------┤
- mat4  u_normalTransform                     | float4x4 scn_node.normalTransform                     | See SCNNormalTransform
- mat4  u_modelTransform                      | float4x4 scn_node.modelTransform                      | See SCNModelTransform
- mat4  u_inverseModelTransform               | float4x4 scn_node.inverseModelTransform               |
- mat4  u_modelViewTransform                  | float4x4 scn_node.modelViewTransform                  | See SCNModelViewTransform
- mat4  u_inverseModelViewTransform           | float4x4 scn_node.inverseModelViewTransform           |
- mat4  u_modelViewProjectionTransform        | float4x4 scn_node.modelViewProjectionTransform        | See SCNModelViewProjectionTransform
- mat4  u_inverseModelViewProjectionTransform | float4x4 scn_node.inverseModelViewProjectionTransform |
- --------------------------------------------┼-------------------------------------------------------┤
- mat2x3 u_boundingBox;                       | float2x3 scn_node.boundingBox                         | The bounding box of the current geometry, in model space, u_boundingBox[0].xyz and u_boundingBox[1].xyz being respectively the minimum and maximum corner of the box.
- mat2x3 u_worldBoundingBox;                  | float2x3 scn_node.worldBoundingBox                    | The bounding box of the current geometry, in world space.
-
- When writing shaders using the Metal Shading Language a complete description of the type of the scn_frame variable (SCNSceneBuffer) can be found in the <SceneKit/scn_metal> header file.
- The type of the scn_node variable is generated at compile time and there's no corresponding header file in the framework.
+ When using Metal, you can also transfer varying values from the vertex shader (geometry shader modifier) to the fragment shader (surface and/or fragment shader modifier):
+     1. Start by declaring the varying values in at least one of the shader modifiers:
  
- Shader modifiers can be used to tweak SceneKit rendering by adding custom code at the following entry points:
- 1. vertex
- 2. surface
- 3. lighting
- 4. fragment
- See below for a detailed explanation of these entry points and the context they provide.
+         Metal Shading Language
+         | #pragma varyings
+         | half3 myVec;
+ 
+     2. Then write the varying values from the vertex shader (geometry shader modifier):
+ 
+         Metal Shading Language
+         | #pragma body
+         | out.myVec = _geometry.normal.xyz * 0.5h + 0.5h;
+ 
+     3. Finally read the varying values from the fragment shader (surface and/or fragment shader modifier):
+ 
+         Metal Shading Language
+         | _output.color.rgb = saturate(in.myVec);
+ 
+  SceneKit declares the following built-in uniforms:
+ 
+     GLSL                                        | Metal Shading Language                                |
+     --------------------------------------------┼-------------------------------------------------------┤
+     float u_time                                | float    scn_frame.time                               | The current time, in seconds
+     vec2  u_inverseResolution                   | float2   scn_frame.inverseResolution                  | 1.0 / screen size
+     --------------------------------------------┼-------------------------------------------------------┤
+     mat4  u_viewTransform                       | float4x4 scn_frame.viewTransform                      | See SCNViewTransform
+     mat4  u_inverseViewTransform                | float4x4 scn_frame.inverseViewTransform               |
+     mat4  u_projectionTransform                 | float4x4 scn_frame.projectionTransform                | See SCNProjectionTransform
+     mat4  u_inverseProjectionTransform          | float4x4 scn_frame.inverseProjectionTransform         |
+     --------------------------------------------┼-------------------------------------------------------┤
+     mat4  u_normalTransform                     | float4x4 scn_node.normalTransform                     | See SCNNormalTransform
+     mat4  u_modelTransform                      | float4x4 scn_node.modelTransform                      | See SCNModelTransform
+     mat4  u_inverseModelTransform               | float4x4 scn_node.inverseModelTransform               |
+     mat4  u_modelViewTransform                  | float4x4 scn_node.modelViewTransform                  | See SCNModelViewTransform
+     mat4  u_inverseModelViewTransform           | float4x4 scn_node.inverseModelViewTransform           |
+     mat4  u_modelViewProjectionTransform        | float4x4 scn_node.modelViewProjectionTransform        | See SCNModelViewProjectionTransform
+     mat4  u_inverseModelViewProjectionTransform | float4x4 scn_node.inverseModelViewProjectionTransform |
+     --------------------------------------------┼-------------------------------------------------------┤
+     mat2x3 u_boundingBox;                       | float2x3 scn_node.boundingBox                         | The bounding box of the current geometry, in model space, u_boundingBox[0].xyz and u_boundingBox[1].xyz being respectively the minimum and maximum corner of the box.
+     mat2x3 u_worldBoundingBox;                  | float2x3 scn_node.worldBoundingBox                    | The bounding box of the current geometry, in world space.
+
+     When writing shaders using the Metal Shading Language a complete description of the type of the scn_frame variable (SCNSceneBuffer) can be found in the <SceneKit/scn_metal> header file.
+     The type of the scn_node variable is generated at compile time and there's no corresponding header file in the framework.
+ 
+ In addition to these built-in uniforms, it is possible to use custom uniforms:
+ 
+     The SCNGeometry and SCNMaterial classes are key-value coding compliant classes, which means that you can set values for arbitrary keys. Even if the key `myAmplitude` is not a declared property of the class, you can still set a value for it.
+     Declaring a `myAmplitude` uniform in the shader modifier makes SceneKit observe the reveiver's `myAmplitude` key. Any change to that key will make SceneKit bind the uniform with the new value.
+
+     The following GLSL and Metal Shading Language types (and their Objective-C counterparts) can be used to declare (and bind) custom uniforms:
+ 
+        GLSL        | Metal Shading Language | Objective-C                           |
+        ------------┼------------------------┼---------------------------------------┤
+        int         | int                    | NSNumber, NSInteger, int              |
+        float       | float                  | NSNumber, CGFloat, float, double      |
+        vec2        | float2                 | CGPoint                               |
+        vec3        | float3                 | SCNVector3                            |
+        vec4        | float4                 | SCNVector4                            |
+        mat4, mat44 | float4x4               | SCNMatrix4                            |
+        sampler2D   | texture2d              | SCNMaterialProperty                   |
+        samplerCube | texturecube            | SCNMaterialProperty (with a cube map) |
+        -           | device const T*        | MTLBuffer                             | Feature introduced in macOS 10.13, iOS 11.0 and tvOS 11.0
+        -           | struct {...}           | NSData                                | The entire struct can be set using NSData but it is also possible to set individual members using the member's name as a key and a value compatible with the member's type
+ 
+     Common scalar types wrapped into a NSValue are also supported.
+ 
+     The following prefixes are reserved by SceneKit and should not be used in custom names:
+         1. u_
+         2. a_
+         3. v_
  
- Shader modifiers can be written in GLSL or Metal. Metal shaders won't run on iOS 8 and macOS 10.10 or earlier.
+     Custom uniforms can be animated using explicit animations.
  */
 @property(nonatomic, copy, nullable) NSDictionary<SCNShaderModifierEntryPoint, NSString *> *shaderModifiers API_AVAILABLE(macos(10.9));
 
@@ -338,7 +357,7 @@
  @abstract This is the entry point to operate on the geometry vertices, for example deforming them.
  @discussion It operates entirely in the vertex shader stage. It's input is the geometry structure:
  
- Structures available from this entry point:
+ Structures available from the SCNShaderModifierEntryPointGeometry entry point:
  
  | struct SCNShaderGeometry {
  |    float4 position;
@@ -377,7 +396,7 @@
  @constant SCNShaderModifierEntryPointSurface
  @abstract This is the entry point to alter the surface representation of the material, before the lighting has taken place.
  
- Structures available from this entry point:
+ Structures available from the SCNShaderModifierEntryPointSurface entry point:
  
  | struct SCNShaderSurface {
  |    float3 view;                     // Direction from the point on the surface toward the camera (V)
@@ -454,7 +473,7 @@
  @abstract This is the entry point to provide custom lighting equation. The fragment will be called for each active light
  of the scene and will need to accumulate lighting contribution for the vertex or the fragment in the _lightingContribution structure, using the light structure given.
  
- Structures available from the this entry point:
+ Structures available from the SCNShaderModifierEntryPointLightingModel entry point:
  
  | All the structures available from the SCNShaderModifierEntryPointSurface entry point
  |
@@ -478,7 +497,7 @@
  | Access: ReadOnly
  | Stages: Vertex shader and fragment shader
  
- Example: wrap diffuse lighting
+ Example: Wrap diffuse lighting
  
      GLSL
      | uniform float WrapFactor = 0.5;
@@ -498,7 +517,6 @@
      | float3 halfVector = normalize(_light.direction + _surface.view);
      | dotProduct = max(0.0, pow(max(0.0, dot(_surface.normal, halfVector)), _surface.shininess));
      | _lightingContribution.specular += (dotProduct * _light.intensity.rgb);
- 
  */
 SCN_EXPORT SCNShaderModifierEntryPoint const SCNShaderModifierEntryPointLightingModel API_AVAILABLE(macos(10.9));
 
@@ -507,7 +525,7 @@
  @abstract This is the last entry point in the fragment shader, where you can alter the final color returned by the shader.
  @discussion You can alter the final color by reading and writing to the output color via the output structure below.
  
- Structures available from the this entry point:
+ Structures available from the SCNShaderModifierEntryPointFragment entry point:
  
  | All the structures available from the SCNShaderModifierEntryPointSurface entry point
  |
@@ -521,14 +539,13 @@
  | Access: ReadWrite
  | Stages: Fragment shader only
  
- Example: inverse final color
+ Example: Inverse final color
  
      GLSL
      | _output.color.rgb = vec3(1.0) - _output.color.rgb;
  
      Metal Shading Language
      | _output.color.rgb = 1.0 - _output.color.rgb;
- 
  */
 SCN_EXPORT SCNShaderModifierEntryPoint const SCNShaderModifierEntryPointFragment API_AVAILABLE(macos(10.9));
 

```