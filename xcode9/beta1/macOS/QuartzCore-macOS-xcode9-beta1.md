# QuartzCore.framework
## Sebastien

``` diff
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/QuartzCore.framework/Headers/CAEmitterBehavior.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/QuartzCore.framework/Headers/CAEmitterBehavior.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/QuartzCore.framework/Headers/CAEmitterBehavior.h	2017-03-06 23:58:55.000000000 -0500
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/QuartzCore.framework/Headers/CAEmitterBehavior.h	1969-12-31 19:00:00.000000000 -0500
@@ -1,140 +0,0 @@
-/* CoreAnimation - CAEmitterBehavior.h
-
-   Copyright (c) 2013-2017, Apple Inc.
-   All rights reserved. */
-
-#import <QuartzCore/CALayer.h>
-
-NS_ASSUME_NONNULL_BEGIN
-
-CA_CLASS_AVAILABLE (10.9, 7.0, 9.0, 2.0)
-@interface CAEmitterBehavior : NSObject <NSCoding>
-{
-@private
-  unsigned int _type;
-  NSString *_name;
-  void *_attr;
-  void *_cache;
-  uint32_t _flags;
-}
-
-+ (NSArray<NSString *> *)behaviorTypes;
-
-+ (CAEmitterBehavior *)behaviorWithType:(NSString *)type;
-- (id)initWithType:(NSString *)type;
-
-@property(readonly) NSString *type;
-
-@property(nullable, copy) NSString *name;
-
-@property(getter=isEnabled) BOOL enabled;
-
-- (NSArray *)inputKeys;
-+ (NSDictionary *)attributesForKey:(NSString *)key;
-- (NSDictionary *)attributesForKeyPath:(NSString *)keyPath;
-
-@end
-
-/** Behavior types. **/
-
-/* `wave': Adds a force vector to each particle, modulating the
- * force value by a time-based wave function.
- *
- * CAPoint3D force: force vector [X Y Z].
- *
- * CGFloat frequency: oscillation frequency. The actual modulation
- * value is a triangular wave of the specified frequency composed with
- * a quadratic smoothstep function. */
-
-CA_EXTERN NSString * const kCAEmitterBehaviorWave;
-
-/* `drag': Adds a constant drag force to each particle.
- *
- * CGFloat drag: slowing amount, the force on the particle is
- * calculated as "V * -drag" where "V" is the particle's current
- * velocity. */
-
-CA_EXTERN NSString * const kCAEmitterBehaviorDrag;
-
-/* `alignToMotion': Aligns the particle image's Y axis to its velocity
- * vector.
- *
- * CGFloat rotation: angle in rotations to apply in addition to
- * orientation of the velocity vector.
- *
- * BOOL preservesDepth: if true will operate in 3D, i.e. by picking
- * an axis orthogonal to the required rotation. If false (the default)
- * operates in 2D by rotating about the Z axis. Note that only `plane'
- * type particles support a 3D orientation. */
-
-CA_EXTERN NSString * const kCAEmitterBehaviorAlignToMotion;
-
-/* `valueOverLife': Defines a particle property as a function of
- * their current time.
- *
- * NSString *keyPath: name of the property to change.
- * NSArray<NSNumber> *values: array of numeric values.
- * NSArray<NSNumber> *locations: optional array of stop-locations.
- *
- * The particles current time is divided by its lifetime to give a
- * value in the [0,1] range, which is then interpolated into the values
- * array. The property is then replaced by the color from the gradient.
- *
- * Supported property names include: `position.x', `position.y',
- * `position.z', `velocity.x', `velocity.y', `velocity.z', `mass',
- * `rotation', `spin', scale', `scaleSpeed', `color.red',
- * `color.green', `color.blue', `color.alpha'. */
-
-CA_EXTERN NSString * const kCAEmitterBehaviorValueOverLife;
-
-/* `colorOverLife': Defines the color of each particle as a function
- * of their current time.
- *
- * NSArray<CGColorRef> *colors: array of gradient color stops.
- * NSArray<NSNumber> *locations: optional array of stop-locations.
- *
- * The particles current time is divided by its lifetime to give a
- * value in the [0,1] range, which is then interpolated into the
- * gradient. The particle's color is then replaced by the color from
- * the gradient. */
-
-CA_EXTERN NSString * const kCAEmitterBehaviorColorOverLife;
-
-/* `light': Three-dimensional lighting.
- *
- * CGColorRef color: the light's color, alpha is ignored.
- * CGPoint position: the light's 2D position.
- * CGFloat zPosition: the light's position on Z axis.
- * NSNumber falloff, falloffDistance: falloff values.
- * NSNumber spot: if true, light is a spot-light.
- * NSNumber appliesAlpha: if true, lit object's alpha is also affected.
- *
- * For spot-lights:
- *   NSNumber directionLatitude, directionLongitude: the light's direction.
- *   NSNumber coneAngle, coneEdgeSoftness: the spot's lighting cone. */
-
-CA_EXTERN NSString * const kCAEmitterBehaviorLight;
-
-/* `attractor': force field.
- *
- * NSString attractorType: "radial" (default), "axial" or "planar".
- * NSNumber stiffness: the spring stiffness.
- * NSNumber radius: attractor radius, no effect inside.
- * CGPoint position: the attractor's 2D position.
- * CGFloat zPosition: the attractor's position on Z axis.
- * NSNumber orientationLatitude, orientationLongitude: the orientation
- * used as the axis of axial attractors or normal of planar attractors.
- * NSNumber falloff, falloffDistance: falloff values. */
-
-CA_EXTERN NSString * const kCAEmitterBehaviorAttractor;
-
-/* `simpleAttractor': simple radial force field.
- *
- * NSNumber stiffness: the spring stiffness.
- * NSNumber radius: attractor radius, no effect inside.
- * CGPoint position: the attractor's 2D position.
- * NSNumber falloff: falloff value. */
-
-CA_EXTERN NSString * const kCAEmitterBehaviorSimpleAttractor;
-
-NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/QuartzCore.framework/Headers/CARenderer.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/QuartzCore.framework/Headers/CARenderer.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/QuartzCore.framework/Headers/CARenderer.h	2017-03-06 23:58:55.000000000 -0500
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/QuartzCore.framework/Headers/CARenderer.h	2017-05-23 18:44:05.000000000 -0400
@@ -34,6 +34,7 @@
 #import <Foundation/NSObject.h>
 
 @class NSDictionary, CALayer;
+@protocol MTLTexture;
 
 NS_ASSUME_NONNULL_BEGIN
 
@@ -50,6 +51,12 @@
 + (CARenderer *)rendererWithCGLContext:(void *)ctx
     options:(nullable NSDictionary *)dict;
 
+/* Create a new renderer object. Its render target is the specified
+ * texture. 'dict' is an optional dictionary of parameters.  */
+
++ (CARenderer *)rendererWithMTLTexture:(id<MTLTexture>)tex
+    options:(nullable NSDictionary *)dict CA_AVAILABLE_STARTING(10.13, 11.0, 11.0, 4.0);
+
 /* The root layer associated with the renderer. */
 
 @property(nullable, strong) CALayer *layer;
@@ -91,4 +98,11 @@
 
 @end
 
+/** Options for the renderer options dictionary. **/
+
+/* The CGColorSpaceRef object defining the output color space. */
+
+CA_EXTERN NSString * const kCARendererColorSpace
+    CA_AVAILABLE_STARTING (10.6, 2.0, 9.0, 2.0);
+
 NS_ASSUME_NONNULL_END
```