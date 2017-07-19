# QuartzCore.framework
## Sebastien

``` diff
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/QuartzCore.framework/Headers/CAAnimation.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/QuartzCore.framework/Headers/CAAnimation.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/QuartzCore.framework/Headers/CAAnimation.h	2017-03-06 23:04:42.000000000 -0500
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/QuartzCore.framework/Headers/CAAnimation.h	2017-05-23 18:44:05.000000000 -0400
@@ -15,7 +15,7 @@
 
 CA_CLASS_AVAILABLE (10.5, 2.0, 9.0, 2.0)
 @interface CAAnimation : NSObject
-    <NSCoding, NSCopying, CAMediaTiming, CAAction>
+    <NSSecureCoding, NSCopying, CAMediaTiming, CAAction>
 {
 @private
   void *_attr;
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/QuartzCore.framework/Headers/CABase.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/QuartzCore.framework/Headers/CABase.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/QuartzCore.framework/Headers/CABase.h	2017-03-06 23:58:56.000000000 -0500
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/QuartzCore.framework/Headers/CABase.h	2017-05-23 18:44:05.000000000 -0400
@@ -73,9 +73,7 @@
 # define CA_AVAILABLE_BUT_DEPREDATED_IOS(...)
 #endif
 
-/* Clunky, but we have no better way of specifying OSX only. */
-
-#if !TARGET_OS_IPHONE && !TARGET_OS_WATCH && !TARGET_OS_TV
+#if TARGET_OS_OSX
 # define CA_OSX_VERSION(v) ((v) > 0 && MAC_OS_X_VERSION_MIN_REQUIRED >= (v))
 #else
 # define CA_OSX_VERSION(v) (0)
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/QuartzCore.framework/Headers/CAConstraintLayoutManager.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/QuartzCore.framework/Headers/CAConstraintLayoutManager.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/QuartzCore.framework/Headers/CAConstraintLayoutManager.h	2017-03-06 23:58:55.000000000 -0500
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/QuartzCore.framework/Headers/CAConstraintLayoutManager.h	2017-05-23 18:44:05.000000000 -0400
@@ -68,7 +68,7 @@
 /** The class representing a single layout constraint. **/
 
 CA_CLASS_AVAILABLE (10.5)
-@interface CAConstraint : NSObject <NSCoding>
+@interface CAConstraint : NSObject <NSSecureCoding>
 {
 @private
   NSString *_srcId;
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
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/QuartzCore.framework/Headers/CAEmitterCell.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/QuartzCore.framework/Headers/CAEmitterCell.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/QuartzCore.framework/Headers/CAEmitterCell.h	2017-02-23 01:55:41.000000000 -0500
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/QuartzCore.framework/Headers/CAEmitterCell.h	2017-05-21 23:56:47.000000000 -0400
@@ -8,7 +8,7 @@
 NS_ASSUME_NONNULL_BEGIN
 
 CA_CLASS_AVAILABLE (10.6, 5.0, 9.0, 2.0)
-@interface CAEmitterCell : NSObject <NSCoding, CAMediaTiming>
+@interface CAEmitterCell : NSObject <NSSecureCoding, CAMediaTiming>
 {
 @private
   void *_attr[2];
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/QuartzCore.framework/Headers/CALayer.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/QuartzCore.framework/Headers/CALayer.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/QuartzCore.framework/Headers/CALayer.h	2017-03-06 23:58:55.000000000 -0500
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/QuartzCore.framework/Headers/CALayer.h	2017-05-23 18:44:05.000000000 -0400
@@ -39,10 +39,20 @@
   kCALayerTopEdge       = 1U << 3,      /* Maximum Y edge. */
 };
 
+/* Bit definitions for `maskedCorners' property. */
+
+typedef NS_OPTIONS (NSUInteger, CACornerMask)
+{
+  kCALayerMinXMinYCorner = 1U << 0,
+  kCALayerMaxXMinYCorner = 1U << 1,
+  kCALayerMinXMaxYCorner = 1U << 2,
+  kCALayerMaxXMaxYCorner = 1U << 3,
+};
+
 /** The base layer class. **/
 
 CA_CLASS_AVAILABLE (10.5, 2.0, 9.0, 2.0)
-@interface CALayer : NSObject <NSCoding, CAMediaTiming>
+@interface CALayer : NSObject <NSSecureCoding, CAMediaTiming>
 {
 @private
   struct _CALayerIvars {
@@ -50,7 +60,7 @@
     uint32_t magic;
     void *layer;
 #if TARGET_OS_MAC && !TARGET_RT_64_BIT
-    void *unused1[8];
+    void * _Nonnull unused1[8];
 #endif
   } _attr;
 }
@@ -468,6 +478,12 @@
 
 @property CGFloat cornerRadius;
 
+/* Defines which of the four corners receives the masking when using
+ * `cornerRadius' property. Defaults to all four corners. */
+
+@property CACornerMask maskedCorners
+  CA_AVAILABLE_STARTING (10.13, 11.0, 11.0, 4.0);
+
 /* The width of the layer's border, inset from the layer bounds. The
  * border is composited above the layer's content and sublayers and
  * includes the effects of the `cornerRadius' property. Defaults to
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/QuartzCore.framework/Headers/CAMediaTimingFunction.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/QuartzCore.framework/Headers/CAMediaTimingFunction.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/QuartzCore.framework/Headers/CAMediaTimingFunction.h	2017-03-06 23:58:56.000000000 -0500
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/QuartzCore.framework/Headers/CAMediaTimingFunction.h	2017-05-23 18:44:05.000000000 -0400
@@ -17,7 +17,7 @@
  * duration of one keyframe). */
 
 CA_CLASS_AVAILABLE (10.5, 2.0, 9.0, 2.0)
-@interface CAMediaTimingFunction : NSObject <NSCoding>
+@interface CAMediaTimingFunction : NSObject <NSSecureCoding>
 {
 @private
   struct CAMediaTimingFunctionPrivate *_priv;
@@ -41,7 +41,7 @@
 
 /* 'idx' is a value from 0 to 3 inclusive. */
 
-- (void)getControlPointAtIndex:(size_t)idx values:(float[2])ptr;
+- (void)getControlPointAtIndex:(size_t)idx values:(float[_Nonnull 2])ptr;
 
 @end
 
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/QuartzCore.framework/Headers/CAMetalLayer.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/QuartzCore.framework/Headers/CAMetalLayer.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/QuartzCore.framework/Headers/CAMetalLayer.h	2017-03-06 23:58:55.000000000 -0500
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/QuartzCore.framework/Headers/CAMetalLayer.h	2017-05-23 18:44:05.000000000 -0400
@@ -102,6 +102,15 @@
 
 @property BOOL wantsExtendedDynamicRangeContent;
 
+/* This property controls if this layer and its drawables will be synchronized
+ * to the display's Vsync. The default value is YES. */
+@property BOOL displaySyncEnabled CA_AVAILABLE_STARTING (10.13);
+
+/* This property controls if nextDrawable is allowed to timeout and return nil if
+ * the system does not have a free drawable available for longer than one second.
+ * The default value is YES. */
+@property BOOL allowsNextDrawableTimeout CA_AVAILABLE_STARTING (10.13, 11.0, 11.0, 4.0);
+
 @end
 
 NS_ASSUME_NONNULL_END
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
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/QuartzCore.framework/Headers/CAValueFunction.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/QuartzCore.framework/Headers/CAValueFunction.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/QuartzCore.framework/Headers/CAValueFunction.h	2017-03-06 23:58:56.000000000 -0500
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/QuartzCore.framework/Headers/CAValueFunction.h	2017-05-23 18:44:05.000000000 -0400
@@ -9,7 +9,7 @@
 NS_ASSUME_NONNULL_BEGIN
 
 CA_CLASS_AVAILABLE (10.6, 3.0, 9.0, 2.0)
-@interface CAValueFunction : NSObject <NSCoding>
+@interface CAValueFunction : NSObject <NSSecureCoding>
 {
 @protected
   NSString *_string;
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/QuartzCore.framework/Headers/CoreAnimation.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/QuartzCore.framework/Headers/CoreAnimation.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/QuartzCore.framework/Headers/CoreAnimation.h	2017-03-06 23:58:55.000000000 -0500
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/QuartzCore.framework/Headers/CoreAnimation.h	2017-05-23 18:44:05.000000000 -0400
@@ -14,7 +14,6 @@
 #import <QuartzCore/CAAnimation.h>
 #import <QuartzCore/CAConstraintLayoutManager.h>
 #import <QuartzCore/CAMetalLayer.h>
-#import <QuartzCore/CAEmitterBehavior.h>
 #import <QuartzCore/CAEmitterCell.h>
 #import <QuartzCore/CAEmitterLayer.h>
 #import <QuartzCore/CAGradientLayer.h>
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/QuartzCore.framework/Headers/QuartzCore.apinotes /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/QuartzCore.framework/Headers/QuartzCore.apinotes
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/QuartzCore.framework/Headers/QuartzCore.apinotes	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/QuartzCore.framework/Headers/QuartzCore.apinotes	2017-05-23 18:44:05.000000000 -0400
@@ -0,0 +1,22 @@
+Name: QuartzCore
+Classes:
+  - Name: CALayer
+    Methods:
+      - Selector: 'setNeedsDisplayInRect:'
+        SwiftName: setNeedsDisplay(_:)
+        MethodKind: Instance
+SwiftVersions:
+- Version: 3
+  Classes:
+    - Name: CALayer
+      Methods:
+        - Selector: 'setNeedsDisplayInRect:'
+          SwiftName: setNeedsDisplayIn(_:)
+          MethodKind: Instance
+    - Name: CAMediaTimingFunction
+      Methods:
+        - Selector: 'getControlPointAtIndex:values:'
+          MethodKind: Instance
+          Parameters:
+            - Position: 1
+              Nullability: U
\ No newline at end of file

```