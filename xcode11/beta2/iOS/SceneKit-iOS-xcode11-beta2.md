#SceneKit.framework
https://github.com/xamarin/xamarin-macios/pull/7140

``` diff
diff -ruN /tmp/59035-583/SceneKit.framework/Headers/SCNMaterial.h /Applications/Xcode11-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/SceneKit.framework/Headers/SCNMaterial.h
--- /tmp/59035-583/SceneKit.framework/Headers/SCNMaterial.h	2019-06-17 14:07:07.000000000 -0400
+++ /Applications/Xcode11-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/SceneKit.framework/Headers/SCNMaterial.h	2019-06-14 02:39:37.000000000 -0400
@@ -77,6 +77,12 @@
    and
      <ambient> — The 'ambient' property of the SCNMaterial instance
      <diffuse> — The 'diffuse' property of the SCNMaterial instance
+
+ SCNLightingModelShadowOnly:
+    Produces a shaded surface that only renders received shadows.
+    Use this lighting model in combination with a multiply blend mode to compose shadows over the background.
+    The typical use case is to use on a plane that receive shadows in a AR application.
+    The shadow intensity can be adjusted using the alpha of the lights's shadow color.
  */
 
 typedef NSString * SCNLightingModel NS_STRING_ENUM;
@@ -85,6 +91,7 @@
 SCN_EXPORT SCNLightingModel const SCNLightingModelLambert;
 SCN_EXPORT SCNLightingModel const SCNLightingModelConstant;
 SCN_EXPORT SCNLightingModel const SCNLightingModelPhysicallyBased API_AVAILABLE(macos(10.12), ios(10.0), tvos(10.0));
+SCN_EXPORT SCNLightingModel const SCNLightingModelShadowOnly API_AVAILABLE(macos(10.15), ios(13.0), tvos(13.0), watchos(6.0));
 
 typedef NS_ENUM(NSUInteger, SCNFillMode) {
     SCNFillModeFill  = 0,
diff -ruN /tmp/59035-583/SceneKit.framework/Headers/SCNParticleSystem.h /Applications/Xcode11-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/SceneKit.framework/Headers/SCNParticleSystem.h
--- /tmp/59035-583/SceneKit.framework/Headers/SCNParticleSystem.h	2019-06-17 14:07:07.000000000 -0400
+++ /Applications/Xcode11-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/SceneKit.framework/Headers/SCNParticleSystem.h	2019-06-13 23:52:31.000000000 -0400
@@ -175,7 +175,7 @@
 @property(nonatomic) CGFloat inputBias;
 
 // Specifies an origin for the variation mode "SCNParticleInputModeOverDistance".
-@property(nonatomic, unsafe_unretained, nullable) SCNNode *inputOrigin;
+@property(nonatomic, weak, nullable) SCNNode *inputOrigin;
 
 // Specifies which property to use as input for the input mode "SCNParticleInputModeOverOtherProperty".
 @property(nonatomic, copy, nullable) SCNParticleProperty inputProperty;
diff -ruN /tmp/59035-583/SceneKit.framework/Headers/SCNSceneRenderer.h /Applications/Xcode11-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/SceneKit.framework/Headers/SCNSceneRenderer.h
--- /tmp/59035-583/SceneKit.framework/Headers/SCNSceneRenderer.h	2019-06-17 14:07:07.000000000 -0400
+++ /Applications/Xcode11-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/SceneKit.framework/Headers/SCNSceneRenderer.h	2019-06-14 04:58:15.000000000 -0400
@@ -94,7 +94,7 @@
  @property delegate
  @abstract Specifies the renderer delegate.
  */
-@property(nonatomic, unsafe_unretained, nullable) id <SCNSceneRendererDelegate> delegate;
+@property(nonatomic, weak, nullable) id <SCNSceneRendererDelegate> delegate;
 
 /*!
  @method hitTest:options:

```