#SpriteKit.framework

``` diff
diff -ruN /tmp/33810-18733/SpriteKit.framework/Headers/SKAction.h /Applications/Xcode103.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/SpriteKit.framework/Headers/SKAction.h
--- /tmp/33810-18733/SpriteKit.framework/Headers/SKAction.h	2019-07-22 14:17:14.000000000 -0500
+++ /Applications/Xcode103.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/SpriteKit.framework/Headers/SKAction.h	2019-02-22 23:24:40.000000000 -0600
@@ -31,7 +31,7 @@
     SKActionTimingEaseIn,
     SKActionTimingEaseOut,
     SKActionTimingEaseInEaseOut
-} API_AVAILABLE(macos(10.9), ios(7.0));
+} NS_ENUM_AVAILABLE(10_9, 7_0);
 
 /**
  A custom timing function for SKActions. Input time will be linear 0.0-1.0
@@ -65,7 +65,7 @@
  the 'timingMode' property is taken into account, defaults to nil
  @see SKActionTimingFunction
  */
-@property (nonatomic) SKActionTimingFunction timingFunction API_AVAILABLE(macos(10.10), ios(8.0));
+@property (nonatomic) SKActionTimingFunction timingFunction NS_AVAILABLE(10_10, 8_0);
 
 /** A speed factor that modifies how fast an action runs. Default value is 1.0 */
 @property (nonatomic) CGFloat speed;
@@ -153,7 +153,7 @@
  Adjust the sprite's xScale & yScale to achieve the desired size (in parent's coordinate space)
  @param duration The duration of the animation, in seconds
 */
-+ (SKAction *)scaleToSize:(CGSize)size duration:(NSTimeInterval)duration API_AVAILABLE(macos(10.12), ios(10.0));
++ (SKAction *)scaleToSize:(CGSize)size duration:(NSTimeInterval)duration NS_AVAILABLE(10_12, 10_0);
 
 /** Creates an action that runs a collection of actions sequentially
  @param sequence An array of SKAction objects
@@ -218,31 +218,31 @@
 + (SKAction *)fadeAlphaTo:(CGFloat)alpha duration:(NSTimeInterval)duration;
 
 /** Creates an action that hides a node */
-+ (SKAction *)hide API_AVAILABLE(macos(10.10), ios(8.0));
++ (SKAction *)hide NS_AVAILABLE(10_10, 8_0);
 
 /** Creates an action that unhides a node */
-+ (SKAction *)unhide API_AVAILABLE(macos(10.10), ios(8.0));
++ (SKAction *)unhide NS_AVAILABLE(10_10, 8_0);
 
 /** Creates an action that changes a sprite’s texture
  @param texture The new texture to use on the sprite
  */
-+ (SKAction *)setTexture:(SKTexture *)texture API_AVAILABLE(macos(10.10), ios(7.1));
-+ (SKAction *)setNormalTexture:(SKTexture *)texture API_AVAILABLE(macos(10.11), ios(9.0));
++ (SKAction *)setTexture:(SKTexture *)texture NS_AVAILABLE(10_10, 7_1);
++ (SKAction *)setNormalTexture:(SKTexture *)texture NS_AVAILABLE(10_11, 9_0);
 
 /** Creates an action that changes a sprite’s texture, possibly resizing the sprite
  @param texture The new texture to use on the sprite
  @param resize If YES, the sprite is resized to match the new texture.
  If NO, the size of the sprite is unchanged.
  */
-+ (SKAction *)setTexture:(SKTexture *)texture resize:(BOOL)resize API_AVAILABLE(macos(10.10), ios(7.1));
-+ (SKAction *)setNormalTexture:(SKTexture *)texture resize:(BOOL)resize API_AVAILABLE(macos(10.11), ios(9.0));
++ (SKAction *)setTexture:(SKTexture *)texture resize:(BOOL)resize NS_AVAILABLE(10_10, 7_1);
++ (SKAction *)setNormalTexture:(SKTexture *)texture resize:(BOOL)resize NS_AVAILABLE(10_11, 9_0);
 
 /** Creates an action that animates changes to a sprite’s texture
  @param textures An array of textures to use when animating a sprite
  @param timePerFrame The amount of time that each texture is displayed
  */
 + (SKAction *)animateWithTextures:(NSArray<SKTexture*> *)textures timePerFrame:(NSTimeInterval)sec;
-+ (SKAction *)animateWithNormalTextures:(NSArray<SKTexture*> *)textures timePerFrame:(NSTimeInterval)sec API_AVAILABLE(macos(10.11), ios(9.0));
++ (SKAction *)animateWithNormalTextures:(NSArray<SKTexture*> *)textures timePerFrame:(NSTimeInterval)sec NS_AVAILABLE(10_11, 9_0);
 
 /** Creates an action that animates changes to a sprite’s texture
  @param textures An array of textures to use when animating a sprite
@@ -257,7 +257,7 @@
  set to the final texture in the array.
  */
 + (SKAction *)animateWithTextures:(NSArray<SKTexture*> *)textures timePerFrame:(NSTimeInterval)sec resize:(BOOL)resize restore:(BOOL)restore;
-+ (SKAction *)animateWithNormalTextures:(NSArray<SKTexture*> *)textures timePerFrame:(NSTimeInterval)sec resize:(BOOL)resize restore:(BOOL)restore API_AVAILABLE(macos(10.11), ios(9.0));
++ (SKAction *)animateWithNormalTextures:(NSArray<SKTexture*> *)textures timePerFrame:(NSTimeInterval)sec resize:(BOOL)resize restore:(BOOL)restore NS_AVAILABLE(10_11, 9_0);
 
 /** Creates an action that plays a sound
  @param soundFile The name of a sound file in the app’s bundle
@@ -283,14 +283,14 @@
  @param duration The duration of the animation, in seconds
  @see SKFieldNode
  */
-+ (SKAction *)falloffTo:(float)falloff duration:(NSTimeInterval)duration API_AVAILABLE(macos(10.10), ios(8.0));
++ (SKAction *)falloffTo:(float)falloff duration:(NSTimeInterval)duration NS_AVAILABLE(10_10, 8_0);
 
 /** Creates an action that sets the falloff of a field
  @param falloff The value to modify falloff by
  @param duration The duration of the animation, in seconds
  @see SKFieldNode
  */
-+ (SKAction *)falloffBy:(float)falloff duration:(NSTimeInterval)duration API_AVAILABLE(macos(10.10), ios(8.0));
++ (SKAction *)falloffBy:(float)falloff duration:(NSTimeInterval)duration NS_AVAILABLE(10_10, 8_0);
 
 
 /** Creates an action that moves the node along a relative path, orienting the
@@ -346,7 +346,7 @@
  @param rootNode Where to start the inverse kinematic operation from
  @param duration The duration of the animation, in seconds
  */
-+ (SKAction *)reachTo:(CGPoint)position rootNode:(SKNode *)root duration:(NSTimeInterval)duration API_AVAILABLE(macos(10.10), ios(8.0));
++ (SKAction *)reachTo:(CGPoint)position rootNode:(SKNode *)root duration:(NSTimeInterval)duration NS_AVAILABLE(10_10, 8_0);
 
 /** Creates an action that performs an inverse kinematic reach.
  This action must be run on a descendent of the rootNode for animation to occur.
@@ -355,7 +355,7 @@
  @param rootNode Where to start the inverse kinematic operation from
  @param velocity The speed in points per second of the end node in the chain
  */
-+ (SKAction *)reachTo:(CGPoint)position rootNode:(SKNode *)root velocity:(CGFloat)velocity API_AVAILABLE(macos(10.10), ios(8.0));
++ (SKAction *)reachTo:(CGPoint)position rootNode:(SKNode *)root velocity:(CGFloat)velocity NS_AVAILABLE(10_10, 8_0);
 
 /** Creates an action that performs an inverse kinematic reach.
  This action must be run on a descendent of the rootNode for animation to occur.
@@ -364,7 +364,7 @@
  @param rootNode Where to start the inverse kinematic operation from
  @param duration The duration of the animation, in seconds
  */
-+ (SKAction *)reachToNode:(SKNode *)node rootNode:(SKNode *)root duration:(NSTimeInterval)sec API_AVAILABLE(macos(10.10), ios(8.0));
++ (SKAction *)reachToNode:(SKNode *)node rootNode:(SKNode *)root duration:(NSTimeInterval)sec NS_AVAILABLE(10_10, 8_0);
 
 /** Creates an action that performs an inverse kinematic reach.
  This action must be run on a descendent of the rootNode for animation to occur.
@@ -373,21 +373,21 @@
  @param rootNode Where to start the inverse kinematic operation from
  @param velocity The speed in points per second of the end node in the chain
  */
-+ (SKAction *)reachToNode:(SKNode *)node rootNode:(SKNode *)root velocity:(CGFloat)velocity API_AVAILABLE(macos(10.10), ios(8.0));
++ (SKAction *)reachToNode:(SKNode *)node rootNode:(SKNode *)root velocity:(CGFloat)velocity NS_AVAILABLE(10_10, 8_0);
 
 /** Creates an action that sets the strength of a field
  @param strength The new value for strength
  @param duration The duration of the animation, in seconds
  @see SKFieldNode
  */
-+ (SKAction *)strengthTo:(float)strength duration:(NSTimeInterval)duration API_AVAILABLE(macos(10.10), ios(8.0));
++ (SKAction *)strengthTo:(float)strength duration:(NSTimeInterval)duration NS_AVAILABLE(10_10, 8_0);
 
 /** Creates an action that sets the strength of a field
  @param strength The value to modify strength by
  @param duration The duration of the animation, in seconds
  @see SKFieldNode
  */
-+ (SKAction *)strengthBy:(float)strength duration:(NSTimeInterval)duration API_AVAILABLE(macos(10.10), ios(8.0));
++ (SKAction *)strengthBy:(float)strength duration:(NSTimeInterval)duration NS_AVAILABLE(10_10, 8_0);
 
 /** Creates an action that idles for a specified period of time
  @param duration The duration of the idle, in seconds
@@ -438,64 +438,64 @@
 /** Creates an action of the given name from an action file.
  @param name The name of the action
  */
-+ (nullable SKAction *)actionNamed:(NSString *)name API_AVAILABLE(macos(10.11), ios(9.0));
++ (nullable SKAction *)actionNamed:(NSString *)name NS_AVAILABLE(10_11, 9_0);
 
 /** Creates an action of the given name from an action file with a new duration.
  @param name The name of the action
  @param duration The duration of the action
  */
-+ (nullable SKAction *)actionNamed:(NSString *)name duration:(NSTimeInterval)duration API_AVAILABLE(macos(10.11), ios(9.0));
++ (nullable SKAction *)actionNamed:(NSString *)name duration:(NSTimeInterval)duration NS_AVAILABLE(10_11, 9_0);
 
 /** Creates an action of the given name from an action file.
  @param name The name of the action
  @param url The url of the file containing the action
  */
-+ (nullable SKAction *)actionNamed:(NSString *)name fromURL:(NSURL *)url API_AVAILABLE(macos(10.11), ios(9.0));
++ (nullable SKAction *)actionNamed:(NSString *)name fromURL:(NSURL *)url NS_AVAILABLE(10_11, 9_0);
 
 /** Creates an action of the given name from an action file with a new duration.
  @param name The name of the action
  @param url The url of the file containing the action
  @param duration The duration of the action
  */
-+ (nullable SKAction *)actionNamed:(NSString *)name fromURL:(NSURL *)url duration:(NSTimeInterval)duration API_AVAILABLE(macos(10.11), ios(9.0));
++ (nullable SKAction *)actionNamed:(NSString *)name fromURL:(NSURL *)url duration:(NSTimeInterval)duration NS_AVAILABLE(10_11, 9_0);
 
 @end
 
 @interface SKAction (NodeWithPhysicsBody)
 
-+ (SKAction *)changeChargeTo:(float)v duration:(NSTimeInterval)duration API_AVAILABLE(macos(10.11), ios(9.0));
-+ (SKAction *)changeChargeBy:(float)v duration:(NSTimeInterval)duration API_AVAILABLE(macos(10.11), ios(9.0));
++ (SKAction *)changeChargeTo:(float)v duration:(NSTimeInterval)duration NS_AVAILABLE(10_11, 9_0);
++ (SKAction *)changeChargeBy:(float)v duration:(NSTimeInterval)duration NS_AVAILABLE(10_11, 9_0);
 
-+ (SKAction *)changeMassTo:(float)v duration:(NSTimeInterval)duration API_AVAILABLE(macos(10.11), ios(9.0));
-+ (SKAction *)changeMassBy:(float)v duration:(NSTimeInterval)duration API_AVAILABLE(macos(10.11), ios(9.0));
++ (SKAction *)changeMassTo:(float)v duration:(NSTimeInterval)duration NS_AVAILABLE(10_11, 9_0);
++ (SKAction *)changeMassBy:(float)v duration:(NSTimeInterval)duration NS_AVAILABLE(10_11, 9_0);
 
-+ (SKAction *)applyForce:(CGVector)force duration:(NSTimeInterval)duration API_AVAILABLE(macos(10.11), ios(9.0));
-+ (SKAction *)applyForce:(CGVector)force atPoint:(CGPoint)point duration:(NSTimeInterval)duration API_AVAILABLE(macos(10.11), ios(9.0));
++ (SKAction *)applyForce:(CGVector)force duration:(NSTimeInterval)duration NS_AVAILABLE(10_11, 9_0);
++ (SKAction *)applyForce:(CGVector)force atPoint:(CGPoint)point duration:(NSTimeInterval)duration NS_AVAILABLE(10_11, 9_0);
 
-+ (SKAction *)applyTorque:(CGFloat)torque duration:(NSTimeInterval)duration API_AVAILABLE(macos(10.11), ios(9.0));
++ (SKAction *)applyTorque:(CGFloat)torque duration:(NSTimeInterval)duration NS_AVAILABLE(10_11, 9_0);
 
-+ (SKAction *)applyImpulse:(CGVector)impulse duration:(NSTimeInterval)duration API_AVAILABLE(macos(10.11), ios(9.0));
-+ (SKAction *)applyImpulse:(CGVector)impulse atPoint:(CGPoint)point duration:(NSTimeInterval)duration API_AVAILABLE(macos(10.11), ios(9.0));
++ (SKAction *)applyImpulse:(CGVector)impulse duration:(NSTimeInterval)duration NS_AVAILABLE(10_11, 9_0);
++ (SKAction *)applyImpulse:(CGVector)impulse atPoint:(CGPoint)point duration:(NSTimeInterval)duration NS_AVAILABLE(10_11, 9_0);
 
-+ (SKAction *)applyAngularImpulse:(CGFloat)impulse duration:(NSTimeInterval)duration API_AVAILABLE(macos(10.11), ios(9.0));
++ (SKAction *)applyAngularImpulse:(CGFloat)impulse duration:(NSTimeInterval)duration NS_AVAILABLE(10_11, 9_0);
 
 @end
 
 @interface SKAction (PlaybackControl)
 
-+ (SKAction *)play API_AVAILABLE(macos(10.11), ios(9.0));
-+ (SKAction *)pause API_AVAILABLE(macos(10.11), ios(9.0));
-+ (SKAction *)stop API_AVAILABLE(macos(10.11), ios(9.0));
++ (SKAction *)play NS_AVAILABLE(10_11, 9_0);
++ (SKAction *)pause NS_AVAILABLE(10_11, 9_0);
++ (SKAction *)stop NS_AVAILABLE(10_11, 9_0);
 
-+ (SKAction *)changePlaybackRateTo:(float)v duration:(NSTimeInterval)duration API_AVAILABLE(macos(10.11), ios(9.0));
-+ (SKAction *)changePlaybackRateBy:(float)v duration:(NSTimeInterval)duration API_AVAILABLE(macos(10.11), ios(9.0));
++ (SKAction *)changePlaybackRateTo:(float)v duration:(NSTimeInterval)duration NS_AVAILABLE(10_11, 9_0);
++ (SKAction *)changePlaybackRateBy:(float)v duration:(NSTimeInterval)duration NS_AVAILABLE(10_11, 9_0);
 
 @end
 
 @interface SKAction (MixerControl)
 
-+ (SKAction *)changeVolumeTo:(float)v duration:(NSTimeInterval)duration API_AVAILABLE(macos(10.11), ios(9.0));
-+ (SKAction *)changeVolumeBy:(float)v duration:(NSTimeInterval)duration API_AVAILABLE(macos(10.11), ios(9.0));
++ (SKAction *)changeVolumeTo:(float)v duration:(NSTimeInterval)duration NS_AVAILABLE(10_11, 9_0);
++ (SKAction *)changeVolumeBy:(float)v duration:(NSTimeInterval)duration NS_AVAILABLE(10_11, 9_0);
 
 @end
 
diff -ruN /tmp/33810-18733/SpriteKit.framework/Headers/SKAttribute.h /Applications/Xcode103.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/SpriteKit.framework/Headers/SKAttribute.h
--- /tmp/33810-18733/SpriteKit.framework/Headers/SKAttribute.h	2019-07-22 14:17:14.000000000 -0500
+++ /Applications/Xcode103.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/SpriteKit.framework/Headers/SKAttribute.h	2019-07-08 19:11:43.000000000 -0500
@@ -26,7 +26,7 @@
     SKAttributeTypeVectorHalfFloat3     =    7,
     SKAttributeTypeVectorHalfFloat4     =    8,
     
-} API_AVAILABLE(macos(10.11), ios(9.0));
+} NS_ENUM_AVAILABLE(10_11, 9_0);
 
 NS_CLASS_AVAILABLE(10_11, 9_0)
 SK_EXPORT @interface SKAttribute : NSObject <NSSecureCoding>
diff -ruN /tmp/33810-18733/SpriteKit.framework/Headers/SKAudioNode.h /Applications/Xcode103.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/SpriteKit.framework/Headers/SKAudioNode.h
--- /tmp/33810-18733/SpriteKit.framework/Headers/SKAudioNode.h	2019-07-22 14:17:14.000000000 -0500
+++ /Applications/Xcode103.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/SpriteKit.framework/Headers/SKAudioNode.h	2019-07-08 19:11:43.000000000 -0500
@@ -25,7 +25,7 @@
  * @see AVAudio3DMixing
  * @see SKScene.listener
  */
-SK_EXPORT API_AVAILABLE(macos(10.11), ios(9.0)) @interface SKAudioNode : SKNode <NSSecureCoding>
+SK_EXPORT NS_AVAILABLE(10_11, 9_0) @interface SKAudioNode : SKNode <NSSecureCoding>
 
 /**Creates a SpriteKit scene graph audio node from the given AVAudioNode.
  * @see AVAudioNode
@@ -72,17 +72,17 @@
  */
 @interface SKAction (SKAudioNode)
 
-+ (SKAction *)stereoPanTo:(float)v duration:(NSTimeInterval)duration API_AVAILABLE(macos(10.11), ios(9.0));
-+ (SKAction *)stereoPanBy:(float)v duration:(NSTimeInterval)duration API_AVAILABLE(macos(10.11), ios(9.0));
++ (SKAction *)stereoPanTo:(float)v duration:(NSTimeInterval)duration NS_AVAILABLE(10_11, 9_0);
++ (SKAction *)stereoPanBy:(float)v duration:(NSTimeInterval)duration NS_AVAILABLE(10_11, 9_0);
 
-+ (SKAction *)changeReverbTo:(float)v duration:(NSTimeInterval)duration API_AVAILABLE(macos(10.11), ios(9.0));
-+ (SKAction *)changeReverbBy:(float)v duration:(NSTimeInterval)duration API_AVAILABLE(macos(10.11), ios(9.0));
++ (SKAction *)changeReverbTo:(float)v duration:(NSTimeInterval)duration NS_AVAILABLE(10_11, 9_0);
++ (SKAction *)changeReverbBy:(float)v duration:(NSTimeInterval)duration NS_AVAILABLE(10_11, 9_0);
 
-+ (SKAction *)changeObstructionTo:(float)v duration:(NSTimeInterval)duration API_AVAILABLE(macos(10.11), ios(9.0));
-+ (SKAction *)changeObstructionBy:(float)v duration:(NSTimeInterval)duration API_AVAILABLE(macos(10.11), ios(9.0));
++ (SKAction *)changeObstructionTo:(float)v duration:(NSTimeInterval)duration NS_AVAILABLE(10_11, 9_0);
++ (SKAction *)changeObstructionBy:(float)v duration:(NSTimeInterval)duration NS_AVAILABLE(10_11, 9_0);
 
-+ (SKAction *)changeOcclusionTo:(float)v duration:(NSTimeInterval)duration API_AVAILABLE(macos(10.11), ios(9.0));
-+ (SKAction *)changeOcclusionBy:(float)v duration:(NSTimeInterval)duration API_AVAILABLE(macos(10.11), ios(9.0));
++ (SKAction *)changeOcclusionTo:(float)v duration:(NSTimeInterval)duration NS_AVAILABLE(10_11, 9_0);
++ (SKAction *)changeOcclusionBy:(float)v duration:(NSTimeInterval)duration NS_AVAILABLE(10_11, 9_0);
 
 @end
 
diff -ruN /tmp/33810-18733/SpriteKit.framework/Headers/SKCameraNode.h /Applications/Xcode103.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/SpriteKit.framework/Headers/SKCameraNode.h
--- /tmp/33810-18733/SpriteKit.framework/Headers/SKCameraNode.h	2019-07-22 14:17:14.000000000 -0500
+++ /Applications/Xcode103.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/SpriteKit.framework/Headers/SKCameraNode.h	2019-07-08 19:11:43.000000000 -0500
@@ -28,7 +28,7 @@
  * In order to use a camera; set it on the scene that contains the camera.
  * @see SKScene.camera
  */
-SK_EXPORT API_AVAILABLE(macos(10.11), ios(9.0)) @interface SKCameraNode : SKNode
+SK_EXPORT NS_AVAILABLE(10_11, 9_0) @interface SKCameraNode : SKNode
 
 /**Checks if the node is contained inside the viewport of the camera.
  * The camera and node must both be in the same scene and presented on a view in order
diff -ruN /tmp/33810-18733/SpriteKit.framework/Headers/SKEffectNode.h /Applications/Xcode103.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/SpriteKit.framework/Headers/SKEffectNode.h
--- /tmp/33810-18733/SpriteKit.framework/Headers/SKEffectNode.h	2019-07-22 14:17:14.000000000 -0500
+++ /Applications/Xcode103.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/SpriteKit.framework/Headers/SKEffectNode.h	2019-07-08 19:11:43.000000000 -0500
@@ -62,10 +62,10 @@
  Optional dictionary of SKAttributeValues
  Attributes can be used with custom SKShaders.
  */
-@property (nonatomic, nonnull, copy) NSDictionary<NSString *, SKAttributeValue *> *attributeValues API_AVAILABLE(macos(10.12), ios(10.0));
+@property (nonatomic, nonnull, copy) NSDictionary<NSString *, SKAttributeValue *> *attributeValues NS_AVAILABLE(10_12, 10_0);
 
-- (nullable SKAttributeValue*)valueForAttributeNamed:(nonnull NSString *)key API_AVAILABLE(macos(10.12), ios(10.0));
-- (void)setValue:(SKAttributeValue*)value forAttributeNamed:(nonnull NSString *)key NS_SWIFT_NAME(setValue(_:forAttribute:)) API_AVAILABLE(macos(10.12), ios(10.0));
+- (nullable SKAttributeValue*)valueForAttributeNamed:(nonnull NSString *)key NS_AVAILABLE(10_12, 10_0);
+- (void)setValue:(SKAttributeValue*)value forAttributeNamed:(nonnull NSString *)key NS_SWIFT_NAME(setValue(_:forAttribute:)) NS_AVAILABLE(10_12, 10_0);
 
 @end
 
diff -ruN /tmp/33810-18733/SpriteKit.framework/Headers/SKEmitterNode.h /Applications/Xcode103.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/SpriteKit.framework/Headers/SKEmitterNode.h
--- /tmp/33810-18733/SpriteKit.framework/Headers/SKEmitterNode.h	2019-07-22 14:17:14.000000000 -0500
+++ /Applications/Xcode103.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/SpriteKit.framework/Headers/SKEmitterNode.h	2019-07-08 17:05:31.000000000 -0500
@@ -18,7 +18,7 @@
     SKParticleRenderOrderOldestLast,
     SKParticleRenderOrderOldestFirst,
     SKParticleRenderOrderDontCare,
-} API_AVAILABLE(macos(10.11), ios(9.0));
+} NS_ENUM_AVAILABLE(10_11, 9_0);
 
 NS_ASSUME_NONNULL_BEGIN
 
@@ -223,10 +223,10 @@
  Optional dictionary of SKAttributeValues
  Attributes can be used with custom SKShaders.
  */
-@property (nonatomic, nonnull, copy) NSDictionary<NSString *, SKAttributeValue *> *attributeValues API_AVAILABLE(macos(10.12), ios(10.0));
+@property (nonatomic, nonnull, copy) NSDictionary<NSString *, SKAttributeValue *> *attributeValues NS_AVAILABLE(10_12, 10_0);
 
-- (nullable SKAttributeValue*)valueForAttributeNamed:(nonnull NSString *)key API_AVAILABLE(macos(10.12), ios(10.0));
-- (void)setValue:(SKAttributeValue*)value forAttributeNamed:(nonnull NSString *)key NS_SWIFT_NAME(setValue(_:forAttribute:)) API_AVAILABLE(macos(10.12), ios(10.0));
+- (nullable SKAttributeValue*)valueForAttributeNamed:(nonnull NSString *)key NS_AVAILABLE(10_12, 10_0);
+- (void)setValue:(SKAttributeValue*)value forAttributeNamed:(nonnull NSString *)key NS_SWIFT_NAME(setValue(_:forAttribute:)) NS_AVAILABLE(10_12, 10_0);
 
 
 /**
@@ -237,7 +237,7 @@
 /**
  The order in which particles will be rendered. Defaults to SKParticleRenderOrderOldestLast.
  */
-@property (nonatomic) SKParticleRenderOrder particleRenderOrder API_AVAILABLE(macos(10.11), ios(9.0));
+@property (nonatomic) SKParticleRenderOrder particleRenderOrder NS_AVAILABLE(10_11, 9_0);
 
 
 /**
diff -ruN /tmp/33810-18733/SpriteKit.framework/Headers/SKFieldNode.h /Applications/Xcode103.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/SpriteKit.framework/Headers/SKFieldNode.h
--- /tmp/33810-18733/SpriteKit.framework/Headers/SKFieldNode.h	2019-07-22 14:17:14.000000000 -0500
+++ /Applications/Xcode103.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/SpriteKit.framework/Headers/SKFieldNode.h	2019-07-08 17:05:31.000000000 -0500
@@ -16,7 +16,7 @@
 
 NS_ASSUME_NONNULL_BEGIN
 
-SK_EXPORT API_AVAILABLE(macos(10.10), ios(8.0)) @interface SKFieldNode : SKNode
+SK_EXPORT NS_AVAILABLE(10_10, 8_0) @interface SKFieldNode : SKNode
 
 /** The region property is the domain of the field's effect. No force is applied to objects outside the region.
  */
diff -ruN /tmp/33810-18733/SpriteKit.framework/Headers/SKLabelNode.h /Applications/Xcode103.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/SpriteKit.framework/Headers/SKLabelNode.h
--- /tmp/33810-18733/SpriteKit.framework/Headers/SKLabelNode.h	2019-07-22 14:17:14.000000000 -0500
+++ /Applications/Xcode103.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/SpriteKit.framework/Headers/SKLabelNode.h	2019-07-08 19:11:43.000000000 -0500
@@ -13,13 +13,13 @@
     SKLabelVerticalAlignmentModeCenter      = 1,
     SKLabelVerticalAlignmentModeTop         = 2,
     SKLabelVerticalAlignmentModeBottom      = 3,
-} API_AVAILABLE(macos(10.9), ios(7.0));
+} NS_ENUM_AVAILABLE(10_9, 7_0);
 
 typedef NS_ENUM(NSInteger, SKLabelHorizontalAlignmentMode) {
     SKLabelHorizontalAlignmentModeCenter    = 0,
     SKLabelHorizontalAlignmentModeLeft      = 1,
     SKLabelHorizontalAlignmentModeRight     = 2,
-} API_AVAILABLE(macos(10.9), ios(7.0));
+} NS_ENUM_AVAILABLE(10_9, 7_0);
 
 NS_ASSUME_NONNULL_BEGIN
 
@@ -29,7 +29,7 @@
 SK_EXPORT @interface SKLabelNode : SKNode
 
 + (instancetype)labelNodeWithText:(nullable NSString *)text;
-+ (instancetype)labelNodeWithAttributedText:(nullable NSAttributedString *)attributedText API_AVAILABLE(macos(10.13), ios(11));
++ (instancetype)labelNodeWithAttributedText:(nullable NSAttributedString *)attributedText NS_AVAILABLE(10_13, 11);
 + (instancetype)labelNodeWithFontNamed:(nullable NSString *)fontName;
 
 - (instancetype)initWithFontNamed:(nullable NSString *)fontName;
diff -ruN /tmp/33810-18733/SpriteKit.framework/Headers/SKLightNode.h /Applications/Xcode103.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/SpriteKit.framework/Headers/SKLightNode.h
--- /tmp/33810-18733/SpriteKit.framework/Headers/SKLightNode.h	2019-07-22 14:17:14.000000000 -0500
+++ /Applications/Xcode103.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/SpriteKit.framework/Headers/SKLightNode.h	2019-07-08 19:11:43.000000000 -0500
@@ -12,7 +12,7 @@
 
 NS_ASSUME_NONNULL_BEGIN
 
-SK_EXPORT API_AVAILABLE(macos(10.10), ios(8.0)) @interface SKLightNode : SKNode
+SK_EXPORT NS_AVAILABLE(10_10, 8_0) @interface SKLightNode : SKNode
 
 /**
  Enables or disables lighting contribution from this light node.
diff -ruN /tmp/33810-18733/SpriteKit.framework/Headers/SKMutableTexture.h /Applications/Xcode103.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/SpriteKit.framework/Headers/SKMutableTexture.h
--- /tmp/33810-18733/SpriteKit.framework/Headers/SKMutableTexture.h	2019-07-22 14:17:14.000000000 -0500
+++ /Applications/Xcode103.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/SpriteKit.framework/Headers/SKMutableTexture.h	2019-07-08 19:11:43.000000000 -0500
@@ -12,7 +12,7 @@
 
 /* SKMutableTextures are not currently supported in the simulator */
 
-SK_EXPORT API_AVAILABLE(macos(10.10), ios(8.0)) @interface SKMutableTexture : SKTexture
+SK_EXPORT NS_AVAILABLE(10_10, 8_0) @interface SKMutableTexture : SKTexture
 
 /**
  Create a mutable texture with a specfic size.
diff -ruN /tmp/33810-18733/SpriteKit.framework/Headers/SKNode.h /Applications/Xcode103.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/SpriteKit.framework/Headers/SKNode.h
--- /tmp/33810-18733/SpriteKit.framework/Headers/SKNode.h	2019-07-22 14:17:14.000000000 -0500
+++ /Applications/Xcode103.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/SpriteKit.framework/Headers/SKNode.h	2019-07-08 17:05:31.000000000 -0500
@@ -29,7 +29,7 @@
     SKBlendModeScreen        = 5,    // Blends the source and destination colors by multiplying one minus the source with the destination and adding the source.
     SKBlendModeReplace       = 6,    // Replaces the destination with the source (ignores alpha).
     SKBlendModeMultiplyAlpha = 7     // Blends the source and destination colors by multiplying them (with alpha).
-} API_AVAILABLE(macos(10.9), ios(7.0));
+} NS_ENUM_AVAILABLE(10_9, 7_0);
 
 typedef NS_ENUM(NSInteger, SKNodeFocusBehavior) {
     SKNodeFocusBehaviorNone = 0,    // Not focusable and node has no impact on other nodes that have focus interaction enabled.  This is the default.
@@ -207,7 +207,7 @@
 - (void)removeAllChildren;
 
 - (void)removeFromParent;
-- (void)moveToParent:(SKNode *)parent API_AVAILABLE(macos(10.11), ios(9.0));
+- (void)moveToParent:(SKNode *)parent NS_AVAILABLE(10_11, 9_0);
 
 - (nullable SKNode *)childNodeWithName:(NSString *)name;
 
@@ -224,7 +224,7 @@
  * @param name An Xpath style path that can include simple regular expressions for matching node names.
  * @see enumerateChildNodesWithName:usingBlock:
  */
-- (NSArray<SKNode*> *)objectForKeyedSubscript:(NSString *)name API_AVAILABLE(macos(10.10), ios(8.0));
+- (NSArray<SKNode*> *)objectForKeyedSubscript:(NSString *)name NS_AVAILABLE(10_10, 8_0);
 
 /* Returns true if the specified parent is in this node's chain of parents */
 
diff -ruN /tmp/33810-18733/SpriteKit.framework/Headers/SKPhysicsBody.h /Applications/Xcode103.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/SpriteKit.framework/Headers/SKPhysicsBody.h
--- /tmp/33810-18733/SpriteKit.framework/Headers/SKPhysicsBody.h	2019-07-22 14:17:14.000000000 -0500
+++ /Applications/Xcode103.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/SpriteKit.framework/Headers/SKPhysicsBody.h	2019-07-08 17:05:31.000000000 -0500
@@ -83,7 +83,7 @@
  @param texture the texture to be interpreted
  @param size of the generated physics body
  */
-+ (SKPhysicsBody *)bodyWithTexture:(SKTexture*)texture size:(CGSize)size API_AVAILABLE(macos(10.10), ios(8.0));
++ (SKPhysicsBody *)bodyWithTexture:(SKTexture*)texture size:(CGSize)size NS_AVAILABLE(10_10, 8_0);
 
 /**
  Creates a body from the alpha values in the supplied texture.
@@ -91,7 +91,7 @@
  @param alphaThreshold the alpha value above which a pixel is interpreted as opaque
  @param size of the generated physics body
  */
-+ (SKPhysicsBody *)bodyWithTexture:(SKTexture*)texture alphaThreshold:(float)alphaThreshold size:(CGSize)size API_AVAILABLE(macos(10.10), ios(8.0));
++ (SKPhysicsBody *)bodyWithTexture:(SKTexture*)texture alphaThreshold:(float)alphaThreshold size:(CGSize)size NS_AVAILABLE(10_10, 8_0);
 
 
 /**
@@ -102,7 +102,7 @@
 @property (nonatomic, getter = isDynamic) BOOL dynamic;
 @property (nonatomic) BOOL usesPreciseCollisionDetection;
 @property (nonatomic) BOOL allowsRotation;
-@property (nonatomic) BOOL pinned API_AVAILABLE(macos(10.10), ios(8.0));
+@property (nonatomic) BOOL pinned NS_AVAILABLE(10_10, 8_0);
 
 
 /**
@@ -122,7 +122,7 @@
  electric and magnetic fields. Note that this is a unitless quantity, it is up to the developer to
  set charge and field strength appropriately. Defaults to 0.0
  */
-@property (nonatomic) CGFloat charge API_AVAILABLE(macos(10.10), ios(8.0));
+@property (nonatomic) CGFloat charge NS_AVAILABLE(10_10, 8_0);
 
 /**
  Determines the 'bounciness' of the physics body (0.0 - 1.0). Defaults to 0.2
@@ -173,7 +173,7 @@
  Defines what logical 'categories' of fields this body responds to. Defaults to all bits set (all categories).
  Can be forced off via affectedByGravity.
  */
-@property (nonatomic, assign) uint32_t fieldBitMask API_AVAILABLE(macos(10.10), ios(8.0));
+@property (nonatomic, assign) uint32_t fieldBitMask NS_AVAILABLE(10_10, 8_0);
 
 /**
  Defines what logical 'categories' this body belongs to. Defaults to all bits set (all categories).
diff -ruN /tmp/33810-18733/SpriteKit.framework/Headers/SKPhysicsWorld.h /Applications/Xcode103.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/SpriteKit.framework/Headers/SKPhysicsWorld.h
--- /tmp/33810-18733/SpriteKit.framework/Headers/SKPhysicsWorld.h	2019-07-22 14:17:14.000000000 -0500
+++ /Applications/Xcode103.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/SpriteKit.framework/Headers/SKPhysicsWorld.h	2019-07-08 19:11:43.000000000 -0500
@@ -34,7 +34,7 @@
 - (void)removeJoint:(SKPhysicsJoint *)joint;
 - (void)removeAllJoints;
 
-- (vector_float3)sampleFieldsAt:(vector_float3)position API_AVAILABLE(macos(10.10), ios(8.0));
+- (vector_float3)sampleFieldsAt:(vector_float3)position NS_AVAILABLE(10_10, 8_0);
 
 - (nullable SKPhysicsBody *)bodyAtPoint:(CGPoint)point;
 - (nullable SKPhysicsBody *)bodyInRect:(CGRect)rect;
diff -ruN /tmp/33810-18733/SpriteKit.framework/Headers/SKReachConstraints.h /Applications/Xcode103.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/SpriteKit.framework/Headers/SKReachConstraints.h
--- /tmp/33810-18733/SpriteKit.framework/Headers/SKReachConstraints.h	2019-07-22 14:17:14.000000000 -0500
+++ /Applications/Xcode103.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/SpriteKit.framework/Headers/SKReachConstraints.h	2019-07-08 19:11:43.000000000 -0500
@@ -10,7 +10,7 @@
 #import <Foundation/Foundation.h>
 #import <SpriteKit/SpriteKitBase.h>
 
-SK_EXPORT API_AVAILABLE(macos(10.10), ios(8.0)) @interface SKReachConstraints : NSObject <NSSecureCoding>
+SK_EXPORT NS_AVAILABLE(10_10, 8_0) @interface SKReachConstraints : NSObject <NSSecureCoding>
 
 /**
  Lower angle limit in radians
diff -ruN /tmp/33810-18733/SpriteKit.framework/Headers/SKReferenceNode.h /Applications/Xcode103.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/SpriteKit.framework/Headers/SKReferenceNode.h
--- /tmp/33810-18733/SpriteKit.framework/Headers/SKReferenceNode.h	2019-07-22 14:17:14.000000000 -0500
+++ /Applications/Xcode103.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/SpriteKit.framework/Headers/SKReferenceNode.h	2019-07-08 19:11:43.000000000 -0500
@@ -12,7 +12,7 @@
 
 NS_ASSUME_NONNULL_BEGIN
 
-SK_EXPORT API_AVAILABLE(macos(10.11), ios(9.0)) @interface SKReferenceNode : SKNode
+SK_EXPORT NS_AVAILABLE(10_11, 9_0) @interface SKReferenceNode : SKNode
 
 /** Create a reference node with a url */
 - (instancetype)initWithURL:(nullable NSURL *)url NS_DESIGNATED_INITIALIZER;
diff -ruN /tmp/33810-18733/SpriteKit.framework/Headers/SKRegion.h /Applications/Xcode103.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/SpriteKit.framework/Headers/SKRegion.h
--- /tmp/33810-18733/SpriteKit.framework/Headers/SKRegion.h	2019-07-22 14:17:14.000000000 -0500
+++ /Applications/Xcode103.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/SpriteKit.framework/Headers/SKRegion.h	2019-07-08 19:11:43.000000000 -0500
@@ -10,7 +10,7 @@
 
 NS_ASSUME_NONNULL_BEGIN
 
-SK_EXPORT API_AVAILABLE(macos(10.10), ios(8.0)) @interface SKRegion : NSObject <NSCopying, NSSecureCoding>
+SK_EXPORT NS_AVAILABLE(10_10, 8_0) @interface SKRegion : NSObject <NSCopying, NSSecureCoding>
 
 @property (nonatomic, readonly, nullable) CGPathRef path;
 
diff -ruN /tmp/33810-18733/SpriteKit.framework/Headers/SKRenderer.h /Applications/Xcode103.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/SpriteKit.framework/Headers/SKRenderer.h
--- /tmp/33810-18733/SpriteKit.framework/Headers/SKRenderer.h	2019-07-22 14:17:14.000000000 -0500
+++ /Applications/Xcode103.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/SpriteKit.framework/Headers/SKRenderer.h	2019-07-08 19:11:43.000000000 -0500
@@ -18,7 +18,7 @@
 /**
  A renderer for displaying a SpriteKit scene in an existing Metal workflow.
  */
-API_AVAILABLE(macos(10.13), ios(11.0))
+NS_AVAILABLE(10_13, 11_0)
 SK_EXPORT @interface SKRenderer : NSObject
 
 /**
diff -ruN /tmp/33810-18733/SpriteKit.framework/Headers/SKScene.h /Applications/Xcode103.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/SpriteKit.framework/Headers/SKScene.h
--- /tmp/33810-18733/SpriteKit.framework/Headers/SKScene.h	2019-07-22 14:17:14.000000000 -0500
+++ /Applications/Xcode103.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/SpriteKit.framework/Headers/SKScene.h	2019-02-22 23:24:40.000000000 -0600
@@ -22,9 +22,9 @@
     SKSceneScaleModeAspectFill,     /* Scale the SKScene to fill the SKView while preserving the scene's aspect ratio. Some cropping may occur if the view has a different aspect ratio. */
     SKSceneScaleModeAspectFit,      /* Scale the SKScene to fit within the SKView while preserving the scene's aspect ratio. Some letterboxing may occur if the view has a different aspect ratio. */
     SKSceneScaleModeResizeFill      /* Modify the SKScene's actual size to exactly match the SKView. */
-} API_AVAILABLE(macos(10.9), ios(7.0));
+} NS_ENUM_AVAILABLE(10_9, 7_0);
 
-API_AVAILABLE(macos(10.10), ios(8.0)) @protocol SKSceneDelegate <NSObject>
+NS_AVAILABLE(10_10, 8_0) @protocol SKSceneDelegate <NSObject>
 @optional
 - (void)update:(NSTimeInterval)currentTime forScene:(SKScene *)scene;
 - (void)didEvaluateActionsForScene:(SKScene *)scene;
@@ -53,7 +53,7 @@
 
 /* This is called once after the scene has been initialized or decoded,
  this is the recommended place to perform one-time setup */
-- (void)sceneDidLoad API_AVAILABLE(macos(10.12), ios(10.0));
+- (void)sceneDidLoad NS_AVAILABLE(10_12, 10_0);
 
 @property (nonatomic) CGSize size;
 
@@ -65,19 +65,19 @@
 /**
  The camera that is used to obtain the view scale and translation based on where the camera is in relation to the scene.
  */
-@property (nonatomic, weak, nullable) SKCameraNode *camera API_AVAILABLE(macos(10.11), ios(9.0));
+@property (nonatomic, weak, nullable) SKCameraNode *camera NS_AVAILABLE(10_11, 9_0);
 
 /**
  The node that is currently the listener for positional audio coming from SKAudioNodes
  @see SKAudioNode
  */
-@property (nonatomic, weak, nullable) SKNode *listener API_AVAILABLE(macos(10.11), ios(9.0));
+@property (nonatomic, weak, nullable) SKNode *listener NS_AVAILABLE(10_11, 9_0);
 
 /**
  The audio engine that the listener and the scene's audio nodes use to process their sound through.
  */
 #if __has_include(<AVFoundation/AVAudioEngine.h>)
-@property (nonatomic, retain, readonly) AVAudioEngine *audioEngine API_AVAILABLE(macos(10.11), ios(9.0));
+@property (nonatomic, retain, readonly) AVAudioEngine *audioEngine NS_AVAILABLE(10_11, 9_0);
 #endif
 
 /**
@@ -85,7 +85,7 @@
  */
 @property (nonatomic, retain) SKColor *backgroundColor;
 
-@property (nonatomic, weak, nullable) id<SKSceneDelegate> delegate API_AVAILABLE(macos(10.10), ios(8.0));
+@property (nonatomic, weak, nullable) id<SKSceneDelegate> delegate NS_AVAILABLE(10_10, 8_0);
 
 /**
  Used to choose the origin of the scene's coordinate system
@@ -128,14 +128,14 @@
 /**
  Override this to perform game logic. Called exactly once per frame after any enabled constraints have been applied. Any additional actions applied is not evaluated until the next update. Any changes to physics bodies is not simulated until the next update. Any changes to constarints will not be applied until the next update.
  */
-- (void)didApplyConstraints API_AVAILABLE(macos(10.10), ios(8.0));
+- (void)didApplyConstraints NS_AVAILABLE(10_10, 8_0);
 
 /**
  Override this to perform game logic. Called after all update logic has been completed. Any additional actions applied are not evaluated until the next update. Any changes to physics bodies are not simulated until the next update. Any changes to constarints will not be applied until the next update.
  
  No futher update logic will be applied to the scene after this call. Any values set on nodes here will be used when the scene is rendered for the current frame.
  */
-- (void)didFinishUpdate API_AVAILABLE(macos(10.10), ios(8.0));
+- (void)didFinishUpdate NS_AVAILABLE(10_10, 8_0);
 
 #if SKVIEW_AVAILABLE
 - (void)didMoveToView:(SKView *)view;
diff -ruN /tmp/33810-18733/SpriteKit.framework/Headers/SKShader.h /Applications/Xcode103.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/SpriteKit.framework/Headers/SKShader.h
--- /tmp/33810-18733/SpriteKit.framework/Headers/SKShader.h	2019-07-22 14:17:14.000000000 -0500
+++ /Applications/Xcode103.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/SpriteKit.framework/Headers/SKShader.h	2019-07-08 19:11:43.000000000 -0500
@@ -87,7 +87,7 @@
 - (nullable SKUniform *)uniformNamed:(NSString *)name;
 - (void)removeUniformNamed:(NSString *)name;
 
-@property (nonatomic, copy, nonnull) NSArray<SKAttribute*> *attributes API_AVAILABLE(macos(10.11), ios(9.0));
+@property (nonatomic, copy, nonnull) NSArray<SKAttribute*> *attributes NS_AVAILABLE(10_11, 9_0);
 
 @end
 
diff -ruN /tmp/33810-18733/SpriteKit.framework/Headers/SKShapeNode.h /Applications/Xcode103.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/SpriteKit.framework/Headers/SKShapeNode.h
--- /tmp/33810-18733/SpriteKit.framework/Headers/SKShapeNode.h	2019-07-22 14:17:14.000000000 -0500
+++ /Applications/Xcode103.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/SpriteKit.framework/Headers/SKShapeNode.h	2019-07-08 19:11:43.000000000 -0500
@@ -24,39 +24,39 @@
 SK_EXPORT @interface SKShapeNode : SKNode
 
 /* Create a Shape Node using a CGPathRef, optionally centered at the Node's origin. */
-+ (instancetype)shapeNodeWithPath:(CGPathRef)path API_AVAILABLE(macos(10.10), ios(8.0));
-+ (instancetype)shapeNodeWithPath:(CGPathRef)path centered:(BOOL)centered API_AVAILABLE(macos(10.10), ios(8.0));
++ (instancetype)shapeNodeWithPath:(CGPathRef)path NS_AVAILABLE(10_10, 8_0);
++ (instancetype)shapeNodeWithPath:(CGPathRef)path centered:(BOOL)centered NS_AVAILABLE(10_10, 8_0);
 
 /* Create a Shape Node representing a Rect. */
-+ (instancetype)shapeNodeWithRect:(CGRect)rect API_AVAILABLE(macos(10.10), ios(8.0));
++ (instancetype)shapeNodeWithRect:(CGRect)rect NS_AVAILABLE(10_10, 8_0);
 
 /* Create a Shape Node representing a rect centered at the Node's origin. */
-+ (instancetype)shapeNodeWithRectOfSize:(CGSize)size API_AVAILABLE(macos(10.10), ios(8.0));
++ (instancetype)shapeNodeWithRectOfSize:(CGSize)size NS_AVAILABLE(10_10, 8_0);
 
 
 /* Create a Shape Node representing a rounded rect with a corner radius */
-+ (instancetype)shapeNodeWithRect:(CGRect)rect cornerRadius:(CGFloat)cornerRadius API_AVAILABLE(macos(10.10), ios(8.0));
++ (instancetype)shapeNodeWithRect:(CGRect)rect cornerRadius:(CGFloat)cornerRadius NS_AVAILABLE(10_10, 8_0);
 
 /* Create a Shape Node representing a rounded rect with a corner radius centered at the Node's origin. */
-+ (instancetype)shapeNodeWithRectOfSize:(CGSize)size cornerRadius:(CGFloat)cornerRadius API_AVAILABLE(macos(10.10), ios(8.0));
++ (instancetype)shapeNodeWithRectOfSize:(CGSize)size cornerRadius:(CGFloat)cornerRadius NS_AVAILABLE(10_10, 8_0);
 
 
 /* Create a Shape Node representing an circle centered at the Node's origin. */
-+ (instancetype)shapeNodeWithCircleOfRadius:(CGFloat)radius API_AVAILABLE(macos(10.10), ios(8.0));
++ (instancetype)shapeNodeWithCircleOfRadius:(CGFloat)radius NS_AVAILABLE(10_10, 8_0);
 
 
 /* Create a Shape Node representing an Ellipse inscribed within a Rect */
-+ (instancetype)shapeNodeWithEllipseInRect:(CGRect)rect API_AVAILABLE(macos(10.10), ios(8.0));
++ (instancetype)shapeNodeWithEllipseInRect:(CGRect)rect NS_AVAILABLE(10_10, 8_0);
 
 /* Create a Shape Node representing an Ellipse inscribed within a Rect centered at the Node's origin. */
-+ (instancetype)shapeNodeWithEllipseOfSize:(CGSize)size API_AVAILABLE(macos(10.10), ios(8.0));
++ (instancetype)shapeNodeWithEllipseOfSize:(CGSize)size NS_AVAILABLE(10_10, 8_0);
 
 
 /* Create a Shape Node representing an a series of Points interpreted as line segments */
-+ (instancetype)shapeNodeWithPoints:(CGPoint *)points count:(size_t)numPoints API_AVAILABLE(macos(10.10), ios(8.0));
++ (instancetype)shapeNodeWithPoints:(CGPoint *)points count:(size_t)numPoints NS_AVAILABLE(10_10, 8_0);
 
 /* Create a Shape Node representing a smoothed spline that passes through a series of Points */
-+ (instancetype)shapeNodeWithSplinePoints:(CGPoint *)points count:(size_t)numPoints API_AVAILABLE(macos(10.10), ios(8.0));
++ (instancetype)shapeNodeWithSplinePoints:(CGPoint *)points count:(size_t)numPoints NS_AVAILABLE(10_10, 8_0);
 
 /**
  The CGPath to be drawn (in the Node's coordinate space)
@@ -115,26 +115,26 @@
 @property (nonatomic, readonly) CGFloat lineLength;
 
 /* An optional Texture used for the filling the Shape */
-@property (nonatomic, retain, nullable) SKTexture *fillTexture API_AVAILABLE(macos(10.10), ios(8.0));
+@property (nonatomic, retain, nullable) SKTexture *fillTexture NS_AVAILABLE(10_10, 8_0);
 
 /* An optional SKShader used for the filling the Shape */
-@property (nonatomic, retain, nullable) SKShader *fillShader API_AVAILABLE(macos(10.10), ios(8.0));
+@property (nonatomic, retain, nullable) SKShader *fillShader NS_AVAILABLE(10_10, 8_0);
 
 
 /* An optional Texture used for the Shape's stroke. */
-@property (nonatomic, retain, nullable) SKTexture *strokeTexture API_AVAILABLE(macos(10.10), ios(8.0));
+@property (nonatomic, retain, nullable) SKTexture *strokeTexture NS_AVAILABLE(10_10, 8_0);
 
 /* An optional SKShader used for the Shape's Stroke. */
-@property (nonatomic, retain, nullable) SKShader *strokeShader API_AVAILABLE(macos(10.10), ios(8.0));
+@property (nonatomic, retain, nullable) SKShader *strokeShader NS_AVAILABLE(10_10, 8_0);
 
 /**
  Optional dictionary of SKAttributeValues
  Attributes can be used with custom SKShaders.
  */
-@property (nonatomic, nonnull, copy) NSDictionary<NSString *, SKAttributeValue *> *attributeValues API_AVAILABLE(macos(10.12), ios(10.0));
+@property (nonatomic, nonnull, copy) NSDictionary<NSString *, SKAttributeValue *> *attributeValues NS_AVAILABLE(10_12, 10_0);
 
-- (nullable SKAttributeValue*)valueForAttributeNamed:(nonnull NSString *)key API_AVAILABLE(macos(10.12), ios(10.0));
-- (void)setValue:(SKAttributeValue*)value forAttributeNamed:(nonnull NSString *)key NS_SWIFT_NAME(setValue(_:forAttribute:)) API_AVAILABLE(macos(10.12), ios(10.0));
+- (nullable SKAttributeValue*)valueForAttributeNamed:(nonnull NSString *)key NS_AVAILABLE(10_12, 10_0);
+- (void)setValue:(SKAttributeValue*)value forAttributeNamed:(nonnull NSString *)key NS_SWIFT_NAME(setValue(_:forAttribute:)) NS_AVAILABLE(10_12, 10_0);
 
 @end
 
diff -ruN /tmp/33810-18733/SpriteKit.framework/Headers/SKSpriteNode.h /Applications/Xcode103.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/SpriteKit.framework/Headers/SKSpriteNode.h
--- /tmp/33810-18733/SpriteKit.framework/Headers/SKSpriteNode.h	2019-07-22 14:17:14.000000000 -0500
+++ /Applications/Xcode103.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/SpriteKit.framework/Headers/SKSpriteNode.h	2019-07-11 10:28:32.000000000 -0500
@@ -112,7 +112,7 @@
  @see SKLightNode
  @see lightingBitMask
  */
-@property (nonatomic, retain, nullable) SKTexture *normalTexture API_AVAILABLE(macos(10.10), ios(8.0));
+@property (nonatomic, retain, nullable) SKTexture *normalTexture NS_AVAILABLE(10_10, 8_0);
 
 
 /**
@@ -123,11 +123,11 @@
  
  When used together with a normal texture, complex lighting effects can be used.
  */
-@property (nonatomic) uint32_t lightingBitMask API_AVAILABLE(macos(10.10), ios(8.0));
+@property (nonatomic) uint32_t lightingBitMask NS_AVAILABLE(10_10, 8_0);
 
-@property (nonatomic) uint32_t shadowCastBitMask API_AVAILABLE(macos(10.10), ios(8.0));
+@property (nonatomic) uint32_t shadowCastBitMask NS_AVAILABLE(10_10, 8_0);
 
-@property (nonatomic) uint32_t shadowedBitMask API_AVAILABLE(macos(10.10), ios(8.0));
+@property (nonatomic) uint32_t shadowedBitMask NS_AVAILABLE(10_10, 8_0);
 
 
 
@@ -165,18 +165,18 @@
 /**
  Adjust the sprite's xScale & yScale to achieve the desired size (in parent's coordinate space)
  */
-- (void)scaleToSize:(CGSize)size API_AVAILABLE(macos(10.12), ios(10.0));
+- (void)scaleToSize:(CGSize)size NS_AVAILABLE(10_12, 10_0);
 
-@property (nonatomic, retain, nullable) SKShader *shader API_AVAILABLE(macos(10.10), ios(8.0));
+@property (nonatomic, retain, nullable) SKShader *shader NS_AVAILABLE(10_10, 8_0);
 
 /**
  Optional dictionary of SKAttributeValues
  Attributes can be used with custom SKShaders.
  */
-@property (nonatomic, nonnull, copy) NSDictionary<NSString *, SKAttributeValue *> *attributeValues API_AVAILABLE(macos(10.12), ios(10.0));
+@property (nonatomic, nonnull, copy) NSDictionary<NSString *, SKAttributeValue *> *attributeValues NS_AVAILABLE(10_12, 10_0);
 
-- (nullable SKAttributeValue*)valueForAttributeNamed:(nonnull NSString *)key API_AVAILABLE(macos(10.12), ios(10.0));
-- (void)setValue:(SKAttributeValue*)value forAttributeNamed:(nonnull NSString *)key NS_SWIFT_NAME(setValue(_:forAttribute:)) API_AVAILABLE(macos(10.12), ios(10.0));
+- (nullable SKAttributeValue*)valueForAttributeNamed:(nonnull NSString *)key NS_AVAILABLE(10_12, 10_0);
+- (void)setValue:(SKAttributeValue*)value forAttributeNamed:(nonnull NSString *)key NS_SWIFT_NAME(setValue(_:forAttribute:)) NS_AVAILABLE(10_12, 10_0);
 
 @end
 
diff -ruN /tmp/33810-18733/SpriteKit.framework/Headers/SKTexture.h /Applications/Xcode103.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/SpriteKit.framework/Headers/SKTexture.h
--- /tmp/33810-18733/SpriteKit.framework/Headers/SKTexture.h	2019-07-22 14:17:14.000000000 -0500
+++ /Applications/Xcode103.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/SpriteKit.framework/Headers/SKTexture.h	2019-07-08 19:12:13.000000000 -0500
@@ -15,7 +15,7 @@
 typedef NS_ENUM(NSInteger, SKTextureFilteringMode) {
     SKTextureFilteringNearest,
     SKTextureFilteringLinear,
-} API_AVAILABLE(macos(10.9), ios(7.0));
+} NS_ENUM_AVAILABLE(10_9, 7_0);
 
 NS_ASSUME_NONNULL_BEGIN
 
@@ -47,7 +47,7 @@
  @param rect the size of the resulting texture.
  @param smoothness how similar neighboring pixels are. A value of zero is like static, one is smooth.
  */
-+ (instancetype)textureVectorNoiseWithSmoothness:(CGFloat)smoothness size:(CGSize)size API_AVAILABLE(macos(10.10), ios(8.0));
++ (instancetype)textureVectorNoiseWithSmoothness:(CGFloat)smoothness size:(CGSize)size NS_AVAILABLE(10_10, 8_0);
 
 
 /**
@@ -57,7 +57,7 @@
  @param smoothness how similar neighboring pixels are. A value of zero is like static, one is smooth.
  @param grayscale if YES, RGB and A will all be the same. If no, RGB and A will all be different. A is not pre-multiplied, because the intent is that if you read a texel in a shader, all four values will be exactly the same value if grayscale, or four different, uncorrelated values if not grayscale.
  */
-+ (instancetype)textureNoiseWithSmoothness:(CGFloat)smoothness size:(CGSize)size grayscale:(BOOL)grayscale API_AVAILABLE(macos(10.10), ios(8.0));
++ (instancetype)textureNoiseWithSmoothness:(CGFloat)smoothness size:(CGSize)size grayscale:(BOOL)grayscale NS_AVAILABLE(10_10, 8_0);
 
 
 /**
@@ -107,7 +107,7 @@
 /**
  Create new texture by generating a normal map texture.
   */
-- (instancetype)textureByGeneratingNormalMap API_AVAILABLE(macos(10.10), ios(8.0));
+- (instancetype)textureByGeneratingNormalMap NS_AVAILABLE(10_10, 8_0);
 
 
 /**
@@ -116,7 +116,7 @@
  @param smoothness the smooth level of the generated normal map.
  @param contrast  the scale applied to the generated normal map.
  */
-- (instancetype)textureByGeneratingNormalMapWithSmoothness:(CGFloat)smoothness contrast:(CGFloat)contrast API_AVAILABLE(macos(10.10), ios(8.0));
+- (instancetype)textureByGeneratingNormalMapWithSmoothness:(CGFloat)smoothness contrast:(CGFloat)contrast NS_AVAILABLE(10_10, 8_0);
 
 /**
  Used to choose the area of the texture you want to display. The origin and size should both be in the range 0.0 - 1.0, values outside of this range produces unpredictable results. Defaults to the entire texture {(0,0) (1,1)}.
@@ -143,7 +143,7 @@
 /**
  Convert the current SKTexture into a CGImageRef object
  */
-- (CGImageRef)CGImage CF_RETURNS_RETAINED API_AVAILABLE(macos(10.11), ios(9.0));
+- (CGImageRef)CGImage CF_RETURNS_RETAINED NS_AVAILABLE(10_11, 9_0);
 
 /**
  Start a texture preload operation on an array of textures
diff -ruN /tmp/33810-18733/SpriteKit.framework/Headers/SKTextureAtlas.h /Applications/Xcode103.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/SpriteKit.framework/Headers/SKTextureAtlas.h
--- /tmp/33810-18733/SpriteKit.framework/Headers/SKTextureAtlas.h	2019-07-22 14:17:14.000000000 -0500
+++ /Applications/Xcode103.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/SpriteKit.framework/Headers/SKTextureAtlas.h	2019-07-08 19:11:43.000000000 -0500
@@ -17,7 +17,7 @@
 + (instancetype)atlasNamed:(NSString *)name;
 
 /* Create a texture atlas on the fly */
-+ (instancetype)atlasWithDictionary:(NSDictionary<NSString*, id> *)properties API_AVAILABLE(macos(10.10), ios(8.0));
++ (instancetype)atlasWithDictionary:(NSDictionary<NSString*, id> *)properties NS_AVAILABLE(10_10, 8_0);
 
 /* Individual texture for image name within the atlas */
 - (SKTexture *)textureNamed:(NSString *)name;
@@ -39,7 +39,7 @@
  @param foundAtlases is an array of the SKTextureAtlas, that were located and preloaded.
  @param error will contain which ones couldn't be found.
  */
-+ (void)preloadTextureAtlasesNamed:(NSArray<NSString *> *)atlasNames withCompletionHandler:(void (^)(NSError * __nullable error, NSArray<SKTextureAtlas *> *foundAtlases))completionHandler API_AVAILABLE(macos(10.11), ios(9.0));
++ (void)preloadTextureAtlasesNamed:(NSArray<NSString *> *)atlasNames withCompletionHandler:(void (^)(NSError * __nullable error, NSArray<SKTextureAtlas *> *foundAtlases))completionHandler NS_AVAILABLE(10_11, 9_0);
 
 /**
  Request that this texture atlas be loaded into vram on the next render update, with a callback handler.
diff -ruN /tmp/33810-18733/SpriteKit.framework/Headers/SKTileDefinition.h /Applications/Xcode103.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/SpriteKit.framework/Headers/SKTileDefinition.h
--- /tmp/33810-18733/SpriteKit.framework/Headers/SKTileDefinition.h	2019-07-22 14:17:14.000000000 -0500
+++ /Applications/Xcode103.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/SpriteKit.framework/Headers/SKTileDefinition.h	2019-07-08 19:12:13.000000000 -0500
@@ -17,12 +17,12 @@
     SKTileDefinitionRotation90,
     SKTileDefinitionRotation180,
     SKTileDefinitionRotation270
-} API_AVAILABLE(macos(10.12), ios(10.0));
+} NS_ENUM_AVAILABLE(10_12, 10_0);
 
 /**
  A tile definition contains the information needed to represent a single type of tile within a tile map.
  */
-SK_EXPORT API_AVAILABLE(macos(10.12), ios(10.0)) @interface SKTileDefinition : NSObject <NSCopying, NSSecureCoding>
+SK_EXPORT NS_AVAILABLE(10_12, 10_0) @interface SKTileDefinition : NSObject <NSCopying, NSSecureCoding>
 
 /**
  Create a tile definition with an SKTexture, and set its size to the SKTexture's width/height.
diff -ruN /tmp/33810-18733/SpriteKit.framework/Headers/SKTileMapNode.h /Applications/Xcode103.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/SpriteKit.framework/Headers/SKTileMapNode.h
--- /tmp/33810-18733/SpriteKit.framework/Headers/SKTileMapNode.h	2019-07-22 14:17:14.000000000 -0500
+++ /Applications/Xcode103.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/SpriteKit.framework/Headers/SKTileMapNode.h	2019-07-08 17:05:07.000000000 -0500
@@ -15,7 +15,7 @@
 /**
  A SpriteKit node used to render a 2D array of textured sprites. Uses SKTileSet to determine what textures it can use to render. Separate tile map nodes can be layered on top of one another to achieve various effects, such as parallax scrolling.
  */
-SK_EXPORT API_AVAILABLE(macos(10.12), ios(10.0)) @interface SKTileMapNode : SKNode <NSCopying, NSSecureCoding>
+SK_EXPORT NS_AVAILABLE(10_12, 10_0) @interface SKTileMapNode : SKNode <NSCopying, NSSecureCoding>
 
 /**
  Create a tile map node with the specified tile set and dimensions. The tiles of the map will be empty, equivalent to the nil tile definition/group.
@@ -130,10 +130,10 @@
  Optional dictionary of SKAttributeValues
  Attributes can be used with custom SKShaders.
  */
-@property (nonatomic, nonnull, copy) NSDictionary<NSString *, SKAttributeValue *> *attributeValues API_AVAILABLE(macos(10.12), ios(10.0));
+@property (nonatomic, nonnull, copy) NSDictionary<NSString *, SKAttributeValue *> *attributeValues NS_AVAILABLE(10_12, 10_0);
 
-- (nullable SKAttributeValue*)valueForAttributeNamed:(nonnull NSString *)key API_AVAILABLE(macos(10.12), ios(10.0));
-- (void)setValue:(SKAttributeValue*)value forAttributeNamed:(nonnull NSString *)key NS_SWIFT_NAME(setValue(_:forAttribute:)) API_AVAILABLE(macos(10.12), ios(10.0));
+- (nullable SKAttributeValue*)valueForAttributeNamed:(nonnull NSString *)key NS_AVAILABLE(10_12, 10_0);
+- (void)setValue:(SKAttributeValue*)value forAttributeNamed:(nonnull NSString *)key NS_SWIFT_NAME(setValue(_:forAttribute:)) NS_AVAILABLE(10_12, 10_0);
 
 /**
  Bitmask to indicate being lit by a set of lights using overlapping lighting categories.
diff -ruN /tmp/33810-18733/SpriteKit.framework/Headers/SKTileSet.h /Applications/Xcode103.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/SpriteKit.framework/Headers/SKTileSet.h
--- /tmp/33810-18733/SpriteKit.framework/Headers/SKTileSet.h	2019-07-22 14:17:14.000000000 -0500
+++ /Applications/Xcode103.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/SpriteKit.framework/Headers/SKTileSet.h	2019-07-08 17:05:07.000000000 -0500
@@ -21,7 +21,7 @@
     SKTileSetTypeIsometric,
     SKTileSetTypeHexagonalFlat,
     SKTileSetTypeHexagonalPointy,
-} API_AVAILABLE(macos(10.12), ios(10.0));
+} NS_ENUM_AVAILABLE(10_12, 10_0);
 
 /**
  The adjacency mask is used to specify which neighboring tiles need to be filled in for a rule to go into effect.
@@ -94,14 +94,14 @@
     
     // Pre-defined values for an upper left-facing corner tile.
     SKTileAdjacencyUpperLeftCorner = SKTileAdjacencyUp | SKTileAdjacencyUpperRight | SKTileAdjacencyRight | SKTileAdjacencyDown | SKTileAdjacencyLowerLeft | SKTileAdjacencyLeft | SKTileAdjacencyUpperLeft,
-} API_AVAILABLE(macos(10.12), ios(10.0));
+} NS_ENUM_AVAILABLE(10_12, 10_0);
 
 @class SKTileGroup, SKTileGroupRule;
 
 /**
  A tile set contains all of the tile definitions that are available for use in a tile map. In addition, it also contains tile groups, which define collections of related tile definitions and the rules that govern their placement.
  */
-SK_EXPORT API_AVAILABLE(macos(10.12), ios(10.0)) @interface SKTileSet : NSObject <NSCopying, NSSecureCoding>
+SK_EXPORT NS_AVAILABLE(10_12, 10_0) @interface SKTileSet : NSObject <NSCopying, NSSecureCoding>
 
 /**
  Create a tile set with the specified tile groups.
@@ -168,7 +168,7 @@
 /**
  A tile group encapsulates a collection of related tile definitions that are designed to be pieced together within a tile map. How those tiles are pieced together is governed by the set of rules. When a tile group is placed in a tile map, the map evaluates the rules to determine which tiles should be placed to achieve the desired outcome.
  */
-SK_EXPORT API_AVAILABLE(macos(10.12), ios(10.0)) @interface SKTileGroup : NSObject <NSCopying, NSSecureCoding>
+SK_EXPORT NS_AVAILABLE(10_12, 10_0) @interface SKTileGroup : NSObject <NSCopying, NSSecureCoding>
 
 /**
  Create a simple tile group for a single tile definition. This creates and initializes the SKTileGroupRule necessary to place the provided tile definition in a tile map.
@@ -214,7 +214,7 @@
 /**
  A tile group rule defines how a certain type of tile should be placed on the map. These tiles are like puzzle pieces, and the rules define how they should be pieced together. This is accomplished by defining which neighboring spaces need to be filled with tiles that belong to the same group, and which tiles are required to be empty. The required pattern of neighboring tiles is defined using the SKTileAdjacencyMask.
  */
-SK_EXPORT API_AVAILABLE(macos(10.12), ios(10.0)) @interface SKTileGroupRule : NSObject <NSCopying, NSSecureCoding>
+SK_EXPORT NS_AVAILABLE(10_12, 10_0) @interface SKTileGroupRule : NSObject <NSCopying, NSSecureCoding>
 
 /**
  Create a tile group rule with the specified adjacency and tile definitions.
diff -ruN /tmp/33810-18733/SpriteKit.framework/Headers/SKTransformNode.h /Applications/Xcode103.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/SpriteKit.framework/Headers/SKTransformNode.h
--- /tmp/33810-18733/SpriteKit.framework/Headers/SKTransformNode.h	2019-07-22 14:17:14.000000000 -0500
+++ /Applications/Xcode103.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/SpriteKit.framework/Headers/SKTransformNode.h	2019-07-08 19:11:43.000000000 -0500
@@ -19,7 +19,7 @@
  * The physics and constraints of the children will behave as if none
  * of them were transformed.
  */
-API_AVAILABLE(macos(10.13), ios(11.0)) SK_EXPORT @interface SKTransformNode : SKNode
+NS_AVAILABLE(10_13, 11_0) SK_EXPORT @interface SKTransformNode : SKNode
 
 @property (nonatomic) CGFloat xRotation;
 @property (nonatomic) CGFloat yRotation;
diff -ruN /tmp/33810-18733/SpriteKit.framework/Headers/SKTransition.h /Applications/Xcode103.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/SpriteKit.framework/Headers/SKTransition.h
--- /tmp/33810-18733/SpriteKit.framework/Headers/SKTransition.h	2019-07-22 14:17:14.000000000 -0500
+++ /Applications/Xcode103.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/SpriteKit.framework/Headers/SKTransition.h	2019-07-08 19:11:43.000000000 -0500
@@ -18,7 +18,7 @@
     SKTransitionDirectionDown,
     SKTransitionDirectionRight,
     SKTransitionDirectionLeft
-} API_AVAILABLE(macos(10.9), ios(7.0));
+} NS_ENUM_AVAILABLE(10_9, 7_0);
 
 /**
  A transition style from one scene to another.
diff -ruN /tmp/33810-18733/SpriteKit.framework/Headers/SKUniform.h /Applications/Xcode103.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/SpriteKit.framework/Headers/SKUniform.h
--- /tmp/33810-18733/SpriteKit.framework/Headers/SKUniform.h	2019-07-22 14:17:14.000000000 -0500
+++ /Applications/Xcode103.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/SpriteKit.framework/Headers/SKUniform.h	2019-07-08 17:05:07.000000000 -0500
@@ -25,7 +25,7 @@
     SKUniformTypeFloatMatrix3       =    6,
     SKUniformTypeFloatMatrix4       =    7,
     SKUniformTypeTexture            =    8,
-} API_AVAILABLE(macos(10.10), ios(8.0));
+} NS_ENUM_AVAILABLE(10_10, 8_0);
 
 
 NS_ASSUME_NONNULL_BEGIN
@@ -62,7 +62,7 @@
  @param name the name of the shader uniform.
  @param value the float vector2 value associated with this uniform.
  */
-+ (instancetype)uniformWithName:(NSString *)name vectorFloat2:(vector_float2)value API_AVAILABLE(macos(10.12), ios(10.0));
++ (instancetype)uniformWithName:(NSString *)name vectorFloat2:(vector_float2)value NS_AVAILABLE(10_12, 10_0);
 
 /**
  Create a shader uniform with a given name, and a float vector3 value
@@ -70,7 +70,7 @@
  @param name the name of the shader uniform.
  @param value the float vector3 value associated with this uniform.
  */
-+ (instancetype)uniformWithName:(NSString *)name vectorFloat3:(vector_float3)value API_AVAILABLE(macos(10.12), ios(10.0));
++ (instancetype)uniformWithName:(NSString *)name vectorFloat3:(vector_float3)value NS_AVAILABLE(10_12, 10_0);
 
 /**
  Create a shader uniform with a given name, and a float vector4 value
@@ -78,7 +78,7 @@
  @param name the name of the shader uniform.
  @param value the float vector4 value associated with this uniform.
  */
-+ (instancetype)uniformWithName:(NSString *)name vectorFloat4:(vector_float4)value API_AVAILABLE(macos(10.12), ios(10.0));
++ (instancetype)uniformWithName:(NSString *)name vectorFloat4:(vector_float4)value NS_AVAILABLE(10_12, 10_0);
 
 /**
  Create a shader uniform with a given name, and a 2x2 matrix value
@@ -86,7 +86,7 @@
  @param name the name of the shader uniform.
  @param value the 2x2 matrix value associated with this uniform.
  */
-+ (instancetype)uniformWithName:(NSString *)name matrixFloat2x2:(matrix_float2x2)value API_AVAILABLE(macos(10.12), ios(10.0));
++ (instancetype)uniformWithName:(NSString *)name matrixFloat2x2:(matrix_float2x2)value NS_AVAILABLE(10_12, 10_0);
 
 /**
  Create a shader uniform with a given name, and a 3x3 matrix value
@@ -94,7 +94,7 @@
  @param name the name of the shader uniform.
  @param value the 3x3 matrix value associated with this uniform.
  */
-+ (instancetype)uniformWithName:(NSString *)name matrixFloat3x3:(matrix_float3x3)value API_AVAILABLE(macos(10.12), ios(10.0));
++ (instancetype)uniformWithName:(NSString *)name matrixFloat3x3:(matrix_float3x3)value NS_AVAILABLE(10_12, 10_0);
 
 /**
  Create a shader uniform with a given name, and a 4x4 matrix value
@@ -102,7 +102,7 @@
  @param name the name of the shader uniform.
  @param value the 4x4 matrix value associated with this uniform.
  */
-+ (instancetype)uniformWithName:(NSString *)name matrixFloat4x4:(matrix_float4x4)value API_AVAILABLE(macos(10.12), ios(10.0));
++ (instancetype)uniformWithName:(NSString *)name matrixFloat4x4:(matrix_float4x4)value NS_AVAILABLE(10_12, 10_0);
 
 /* The name by which this uniform will be referenced in a shader */
 @property (nonatomic, readonly) NSString *name;
@@ -115,22 +115,22 @@
 
 /* Access to the value associated with the uniform */
 @property (nonatomic) float floatValue;
-@property (nonatomic) vector_float2 vectorFloat2Value API_AVAILABLE(macos(10.12), ios(10.0));
-@property (nonatomic) vector_float3 vectorFloat3Value API_AVAILABLE(macos(10.12), ios(10.0));
-@property (nonatomic) vector_float4 vectorFloat4Value API_AVAILABLE(macos(10.12), ios(10.0));
-@property (nonatomic) matrix_float2x2 matrixFloat2x2Value API_AVAILABLE(macos(10.12), ios(10.0));
-@property (nonatomic) matrix_float3x3 matrixFloat3x3Value API_AVAILABLE(macos(10.12), ios(10.0));
-@property (nonatomic) matrix_float4x4 matrixFloat4x4Value API_AVAILABLE(macos(10.12), ios(10.0));
+@property (nonatomic) vector_float2 vectorFloat2Value NS_AVAILABLE(10_12, 10_0);
+@property (nonatomic) vector_float3 vectorFloat3Value NS_AVAILABLE(10_12, 10_0);
+@property (nonatomic) vector_float4 vectorFloat4Value NS_AVAILABLE(10_12, 10_0);
+@property (nonatomic) matrix_float2x2 matrixFloat2x2Value NS_AVAILABLE(10_12, 10_0);
+@property (nonatomic) matrix_float3x3 matrixFloat3x3Value NS_AVAILABLE(10_12, 10_0);
+@property (nonatomic) matrix_float4x4 matrixFloat4x4Value NS_AVAILABLE(10_12, 10_0);
 
 - (instancetype)initWithName:(NSString *)name;
 - (instancetype)initWithName:(NSString *)name texture:(nullable SKTexture*)texture;
 - (instancetype)initWithName:(NSString *)name float:(float)value;
-- (instancetype)initWithName:(NSString *)name vectorFloat2:(vector_float2)value API_AVAILABLE(macos(10.12), ios(10.0));
-- (instancetype)initWithName:(NSString *)name vectorFloat3:(vector_float3)value API_AVAILABLE(macos(10.12), ios(10.0));
-- (instancetype)initWithName:(NSString *)name vectorFloat4:(vector_float4)value API_AVAILABLE(macos(10.12), ios(10.0));
-- (instancetype)initWithName:(NSString *)name matrixFloat2x2:(matrix_float2x2)value API_AVAILABLE(macos(10.12), ios(10.0));
-- (instancetype)initWithName:(NSString *)name matrixFloat3x3:(matrix_float3x3)value API_AVAILABLE(macos(10.12), ios(10.0));
-- (instancetype)initWithName:(NSString *)name matrixFloat4x4:(matrix_float4x4)value API_AVAILABLE(macos(10.12), ios(10.0));
+- (instancetype)initWithName:(NSString *)name vectorFloat2:(vector_float2)value NS_AVAILABLE(10_12, 10_0);
+- (instancetype)initWithName:(NSString *)name vectorFloat3:(vector_float3)value NS_AVAILABLE(10_12, 10_0);
+- (instancetype)initWithName:(NSString *)name vectorFloat4:(vector_float4)value NS_AVAILABLE(10_12, 10_0);
+- (instancetype)initWithName:(NSString *)name matrixFloat2x2:(matrix_float2x2)value NS_AVAILABLE(10_12, 10_0);
+- (instancetype)initWithName:(NSString *)name matrixFloat3x3:(matrix_float3x3)value NS_AVAILABLE(10_12, 10_0);
+- (instancetype)initWithName:(NSString *)name matrixFloat4x4:(matrix_float4x4)value NS_AVAILABLE(10_12, 10_0);
 
 #if __has_include(<GLKit/GLKMath.h>)
 @property GLKVector2 floatVector2Value NS_DEPRECATED(10_8, 10_12, 7_0, 10_0);
diff -ruN /tmp/33810-18733/SpriteKit.framework/Headers/SKVideoNode.h /Applications/Xcode103.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/SpriteKit.framework/Headers/SKVideoNode.h
--- /tmp/33810-18733/SpriteKit.framework/Headers/SKVideoNode.h	2019-07-22 14:17:14.000000000 -0500
+++ /Applications/Xcode103.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/SpriteKit.framework/Headers/SKVideoNode.h	2019-07-08 19:11:43.000000000 -0500
@@ -28,13 +28,13 @@
  Create a video node from a file.
  */
 + (SKVideoNode *)videoNodeWithVideoFileNamed:(NSString *)videoFile NS_DEPRECATED(10_8, 10_11, 7_0, 9_0);
-+ (SKVideoNode *)videoNodeWithFileNamed:(NSString *)videoFile API_AVAILABLE(macos(10.11), ios(9.0));
++ (SKVideoNode *)videoNodeWithFileNamed:(NSString *)videoFile NS_AVAILABLE(10_11, 9_0);
 
 /**
  Create a video node from a URL.
  */
 + (SKVideoNode *)videoNodeWithVideoURL:(NSURL *)videoURL NS_DEPRECATED(10_8, 10_11, 7_0, 9_0);
-+ (SKVideoNode *)videoNodeWithURL:(NSURL *)videoURL API_AVAILABLE(macos(10.11), ios(9.0));
++ (SKVideoNode *)videoNodeWithURL:(NSURL *)videoURL NS_AVAILABLE(10_11, 9_0);
 
 /**
  Designated Initializer.
@@ -47,10 +47,10 @@
  Initialize a video node from a file.
  */
 - (instancetype)initWithVideoFileNamed:(NSString *)videoFile NS_DESIGNATED_INITIALIZER NS_DEPRECATED(10_8, 10_10, 7_0, 8_0);
-- (instancetype)initWithFileNamed:(NSString *)videoFile NS_DESIGNATED_INITIALIZER API_AVAILABLE(macos(10.10), ios(8.0));
+- (instancetype)initWithFileNamed:(NSString *)videoFile NS_DESIGNATED_INITIALIZER NS_AVAILABLE(10_10, 8_0);
 
 - (instancetype)initWithVideoURL:(NSURL *)url NS_DESIGNATED_INITIALIZER NS_DEPRECATED(10_8, 10_10, 7_0, 8_0);
-- (instancetype)initWithURL:(NSURL *)url NS_DESIGNATED_INITIALIZER API_AVAILABLE(macos(10.10), ios(8.0));
+- (instancetype)initWithURL:(NSURL *)url NS_DESIGNATED_INITIALIZER NS_AVAILABLE(10_10, 8_0);
 
 /**
  Support coding and decoding via NSKeyedArchiver.
diff -ruN /tmp/33810-18733/SpriteKit.framework/Headers/SKView.h /Applications/Xcode103.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/SpriteKit.framework/Headers/SKView.h
--- /tmp/33810-18733/SpriteKit.framework/Headers/SKView.h	2019-07-22 14:17:14.000000000 -0500
+++ /Applications/Xcode103.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/SpriteKit.framework/Headers/SKView.h	2019-07-08 19:12:13.000000000 -0500
@@ -48,9 +48,9 @@
 @property (nonatomic) BOOL showsFPS;
 @property (nonatomic) BOOL showsDrawCount;
 @property (nonatomic) BOOL showsNodeCount;
-@property (nonatomic) BOOL showsQuadCount API_AVAILABLE(macos(10.10), ios(8.0));
-@property (nonatomic) BOOL showsPhysics API_AVAILABLE(macos(10.10), ios(8.0));
-@property (nonatomic) BOOL showsFields API_AVAILABLE(macos(10.10), ios(8.0));
+@property (nonatomic) BOOL showsQuadCount NS_AVAILABLE(10_10, 8_0);
+@property (nonatomic) BOOL showsPhysics NS_AVAILABLE(10_10, 8_0);
+@property (nonatomic) BOOL showsFields NS_AVAILABLE(10_10, 8_0);
 
 
 /**
@@ -62,7 +62,7 @@
  Toggles whether the view allows transparent rendering. This allows content under the view to show through if
  a non-opaque backgroundColor is set on the scene. Defaults to NO.
  */
-@property (nonatomic) BOOL allowsTransparency API_AVAILABLE(macos(10.10), ios(8.0));
+@property (nonatomic) BOOL allowsTransparency NS_AVAILABLE(10_10, 8_0);
 
 /**
  Ignores sibling and traversal order to sort the rendered contents of a scene into the most efficient batching possible.
@@ -76,18 +76,18 @@
 @property (nonatomic) BOOL ignoresSiblingOrder;
 
 
-@property (nonatomic) BOOL shouldCullNonVisibleNodes API_AVAILABLE(macos(10.10), ios(8.0));
+@property (nonatomic) BOOL shouldCullNonVisibleNodes NS_AVAILABLE(10_10, 8_0);
 
 
 /* Defines the desired rate for this SKView to it's content. 
  Actual rate maybe be limited by hardware or other software. */
-@property (nonatomic) NSInteger preferredFramesPerSecond API_AVAILABLE(macos(10.12), ios(10.0));
+@property (nonatomic) NSInteger preferredFramesPerSecond NS_AVAILABLE(10_12, 10_0);
 
 
 /**
  Optional view delegate, see SKViewDelegate.
  */
-@property (nonatomic, weak, nullable) NSObject<SKViewDelegate> *delegate API_AVAILABLE(macos(10.12), ios(10.0));
+@property (nonatomic, weak, nullable) NSObject<SKViewDelegate> *delegate NS_AVAILABLE(10_12, 10_0);
 
 
 /* Deprecated, please use preferredFramesPerSecond.
@@ -157,7 +157,7 @@
 
 
 
-SK_EXPORT API_AVAILABLE(macos(10.12), ios(10.0)) @protocol SKViewDelegate <NSObject>
+SK_EXPORT NS_AVAILABLE(10_12, 10_0) @protocol SKViewDelegate <NSObject>
 @optional
 /**
  Allows the client to dynamically control the render rate.
diff -ruN /tmp/33810-18733/SpriteKit.framework/Headers/SKWarpGeometry.h /Applications/Xcode103.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/SpriteKit.framework/Headers/SKWarpGeometry.h
--- /tmp/33810-18733/SpriteKit.framework/Headers/SKWarpGeometry.h	2019-07-22 14:17:14.000000000 -0500
+++ /Applications/Xcode103.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/SpriteKit.framework/Headers/SKWarpGeometry.h	2019-07-11 10:29:11.000000000 -0500
@@ -16,7 +16,7 @@
 @class SKTexture, SKShader, SKWarpGeometry, SKWarpGeometryGrid;
 
 
-SK_EXPORT API_AVAILABLE(macos(10.12), ios(10.0)) @protocol SKWarpable <NSObject>
+SK_EXPORT NS_AVAILABLE(10_12, 10_0) @protocol SKWarpable <NSObject>
 
 /* Warp geometry used to define the distortion */
 @property (nonatomic, nullable) SKWarpGeometry *warpGeometry;
@@ -30,10 +30,10 @@
 
 
 /* Base class for future expansion */
-SK_EXPORT API_AVAILABLE(macos(10.12), ios(10.0)) @interface SKWarpGeometry : NSObject <NSCopying, NSSecureCoding>
+SK_EXPORT NS_AVAILABLE(10_12, 10_0) @interface SKWarpGeometry : NSObject <NSCopying, NSSecureCoding>
 @end
 
-SK_EXPORT API_AVAILABLE(macos(10.12), ios(10.0)) @interface SKWarpGeometryGrid : SKWarpGeometry <NSSecureCoding>
+SK_EXPORT NS_AVAILABLE(10_12, 10_0) @interface SKWarpGeometryGrid : SKWarpGeometry <NSSecureCoding>
 
 - (nullable instancetype)initWithCoder:(NSCoder *)aDecoder NS_DESIGNATED_INITIALIZER;
 
@@ -124,7 +124,7 @@
  from the node current warp.
  */
 + (nullable SKAction *)warpTo:(SKWarpGeometry *)warp
-                     duration:(NSTimeInterval)duration API_AVAILABLE(macos(10.12), ios(10.0));
+                     duration:(NSTimeInterval)duration NS_AVAILABLE(10_12, 10_0);
 
 /* Animate through an array of warps
  
@@ -132,7 +132,7 @@
  Times are specified in seconds and must be increasing values.
  */
 + (nullable SKAction *)animateWithWarps:(NSArray<SKWarpGeometry *> *)warps
-                                  times:(NSArray<NSNumber *> *)times API_AVAILABLE(macos(10.12), ios(10.0));
+                                  times:(NSArray<NSNumber *> *)times NS_AVAILABLE(10_12, 10_0);
 
 /* Animate through an array of warps
  
@@ -142,7 +142,7 @@
  */
 + (nullable SKAction *)animateWithWarps:(NSArray<SKWarpGeometry *> *)warps
                                   times:(NSArray<NSNumber *> *)times
-                                restore:(BOOL)restore API_AVAILABLE(macos(10.12), ios(10.0));
+                                restore:(BOOL)restore NS_AVAILABLE(10_12, 10_0);
 @end
 
 NS_ASSUME_NONNULL_END

```