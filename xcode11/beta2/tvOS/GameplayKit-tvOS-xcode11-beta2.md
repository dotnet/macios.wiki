#GameplayKit.framework

``` diff
diff -ruN /tmp/67513-15552/GameplayKit.framework/Headers/GKPath.h /Applications/Xcode11-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameplayKit.framework/Headers/GKPath.h
--- /tmp/67513-15552/GameplayKit.framework/Headers/GKPath.h	2019-06-17 14:08:04.000000000 -0400
+++ /Applications/Xcode11-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameplayKit.framework/Headers/GKPath.h	2019-06-13 23:51:17.000000000 -0400
@@ -40,13 +40,13 @@
 #if (defined(SWIFT_SDK_OVERLAY_GAMEPLAYKIT_EPOCH) && SWIFT_SDK_OVERLAY_GAMEPLAYKIT_EPOCH >= 1)
 + (instancetype)pathWithPoints:(vector_float2 *)points count:(size_t)count radius:(float)radius cyclical:(BOOL)cyclical NS_REFINED_FOR_SWIFT;
 - (instancetype)initWithPoints:(vector_float2 *)points count:(size_t)count radius:(float)radius cyclical:(BOOL)cyclical NS_REFINED_FOR_SWIFT;
-+ (instancetype)pathWithFloat3Points:(vector_float3 *)points count:(size_t)count radius:(float)radius cyclical:(BOOL)cyclical API_AVAILABLE(macos(10.12), ios(10.0)) NS_REFINED_FOR_SWIFT;
-- (instancetype)initWithFloat3Points:(vector_float3 *)points count:(size_t)count radius:(float)radius cyclical:(BOOL)cyclical API_AVAILABLE(macos(10.12), ios(10.0)) NS_REFINED_FOR_SWIFT;
++ (instancetype)pathWithFloat3Points:(vector_float3 *)points count:(size_t)count radius:(float)radius cyclical:(BOOL)cyclical NS_AVAILABLE(10_12, 10_0) NS_REFINED_FOR_SWIFT;
+- (instancetype)initWithFloat3Points:(vector_float3 *)points count:(size_t)count radius:(float)radius cyclical:(BOOL)cyclical NS_AVAILABLE(10_12, 10_0) NS_REFINED_FOR_SWIFT;
 #else
 + (instancetype)pathWithPoints:(vector_float2 *)points count:(size_t)count radius:(float)radius cyclical:(BOOL)cyclical;
 - (instancetype)initWithPoints:(vector_float2 *)points count:(size_t)count radius:(float)radius cyclical:(BOOL)cyclical;
-+ (instancetype)pathWithFloat3Points:(vector_float3 *)points count:(size_t)count radius:(float)radius cyclical:(BOOL)cyclical API_AVAILABLE(macos(10.12), ios(10.0));
-- (instancetype)initWithFloat3Points:(vector_float3 *)points count:(size_t)count radius:(float)radius cyclical:(BOOL)cyclical API_AVAILABLE(macos(10.12), ios(10.0));
++ (instancetype)pathWithFloat3Points:(vector_float3 *)points count:(size_t)count radius:(float)radius cyclical:(BOOL)cyclical NS_AVAILABLE(10_12, 10_0);
+- (instancetype)initWithFloat3Points:(vector_float3 *)points count:(size_t)count radius:(float)radius cyclical:(BOOL)cyclical NS_AVAILABLE(10_12, 10_0);
 #endif
 
 /**
@@ -64,12 +64,12 @@
  * Returns the 2D point at the given index.  Returns (x,y,0) if the underlying points are (x,y)
  */
 -(vector_float2)pointAtIndex:(NSUInteger)index NS_DEPRECATED(10_11, 10_12, 9_0, 10_0);
--(vector_float2)float2AtIndex:(NSUInteger)index API_AVAILABLE(macos(10.12), ios(10.0));
+-(vector_float2)float2AtIndex:(NSUInteger)index NS_AVAILABLE(10_12, 10_0);
 
 /*
  * Returns the 3D point at the given index.  Returns (x,y,0) if the underlying points are (x,y)
  */
--(vector_float3)float3AtIndex:(NSUInteger)index API_AVAILABLE(macos(10.12), ios(10.0));
+-(vector_float3)float3AtIndex:(NSUInteger)index NS_AVAILABLE(10_12, 10_0);
 
 @end
 
diff -ruN /tmp/67513-15552/GameplayKit.framework/Headers/SceneKit+Additions.h /Applications/Xcode11-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameplayKit.framework/Headers/SceneKit+Additions.h
--- /tmp/67513-15552/GameplayKit.framework/Headers/SceneKit+Additions.h	2019-06-17 14:08:04.000000000 -0400
+++ /Applications/Xcode11-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameplayKit.framework/Headers/SceneKit+Additions.h	2019-06-13 23:51:18.000000000 -0400
@@ -23,7 +23,7 @@
  *
  * @see GKEntity
  */
-@property (nonatomic, weak) GKEntity *entity API_AVAILABLE(macos(10.13), ios(11.0));
+@property (nonatomic, weak) GKEntity *entity NS_AVAILABLE(10_13, 11_0);
 
 @end
 
diff -ruN /tmp/67513-15552/GameplayKit.framework/Headers/SpriteKit+Additions.h /Applications/Xcode11-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameplayKit.framework/Headers/SpriteKit+Additions.h
--- /tmp/67513-15552/GameplayKit.framework/Headers/SpriteKit+Additions.h	2019-06-17 14:08:04.000000000 -0400
+++ /Applications/Xcode11-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameplayKit.framework/Headers/SpriteKit+Additions.h	2019-06-13 23:51:18.000000000 -0400
@@ -46,7 +46,7 @@
  *
  * @see GKEntity
  */
-@property (nonatomic, weak) GKEntity *entity API_AVAILABLE(macos(10.12), ios(10.0));
+@property (nonatomic, weak) GKEntity *entity NS_AVAILABLE(10_12, 10_0);
 
 @end
 
@@ -90,7 +90,7 @@
  *
  * @param noiseMap the GKNoiseMap from which to create the texture.
  */
-+ (instancetype)textureWithNoiseMap:(GKNoiseMap *)noiseMap API_AVAILABLE(macos(10.12), ios(10.0));
++ (instancetype)textureWithNoiseMap:(GKNoiseMap *)noiseMap NS_AVAILABLE(10_12, 10_0);
 
 @end
 

```