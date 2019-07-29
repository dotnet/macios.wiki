#SpriteKit.framework

``` diff
diff -ruN /tmp/22092-5719/SpriteKit.framework/Headers/SKAction.h /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/SpriteKit.framework/Headers/SKAction.h
--- /tmp/22092-5719/SpriteKit.framework/Headers/SKAction.h	2019-07-29 14:47:45.000000000 -0400
+++ /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/SpriteKit.framework/Headers/SKAction.h	2019-07-25 17:53:54.000000000 -0400
@@ -31,7 +31,7 @@
     SKActionTimingEaseIn,
     SKActionTimingEaseOut,
     SKActionTimingEaseInEaseOut
-} API_AVAILABLE(macos(10.9), ios(7.0));
+} NS_ENUM_AVAILABLE(10_9, 7_0);
 
 /**
  A custom timing function for SKActions. Input time will be linear 0.0-1.0
diff -ruN /tmp/22092-5719/SpriteKit.framework/Headers/SKAttribute.h /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/SpriteKit.framework/Headers/SKAttribute.h
--- /tmp/22092-5719/SpriteKit.framework/Headers/SKAttribute.h	2019-07-29 14:47:45.000000000 -0400
+++ /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/SpriteKit.framework/Headers/SKAttribute.h	2019-07-25 17:52:09.000000000 -0400
@@ -11,8 +11,6 @@
 #import <SpriteKit/SpriteKitBase.h>
 #import <simd/simd.h>
 
-extern unsigned short floatToHalfFloat(float f);
-
 NS_ASSUME_NONNULL_BEGIN
 
 typedef NS_ENUM(NSInteger, SKAttributeType) {
@@ -28,7 +26,7 @@
     SKAttributeTypeVectorHalfFloat3     =    7,
     SKAttributeTypeVectorHalfFloat4     =    8,
     
-} API_AVAILABLE(macos(10.11), ios(9.0));
+} NS_ENUM_AVAILABLE(10_11, 9_0);
 
 NS_CLASS_AVAILABLE(10_11, 9_0)
 SK_EXPORT @interface SKAttribute : NSObject <NSSecureCoding>
diff -ruN /tmp/22092-5719/SpriteKit.framework/Headers/SKEmitterNode.h /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/SpriteKit.framework/Headers/SKEmitterNode.h
--- /tmp/22092-5719/SpriteKit.framework/Headers/SKEmitterNode.h	2019-07-29 14:47:45.000000000 -0400
+++ /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/SpriteKit.framework/Headers/SKEmitterNode.h	2019-07-25 17:44:04.000000000 -0400
@@ -18,7 +18,7 @@
     SKParticleRenderOrderOldestLast,
     SKParticleRenderOrderOldestFirst,
     SKParticleRenderOrderDontCare,
-} API_AVAILABLE(macos(10.11), ios(9.0));
+} NS_ENUM_AVAILABLE(10_11, 9_0);
 
 NS_ASSUME_NONNULL_BEGIN
 
diff -ruN /tmp/22092-5719/SpriteKit.framework/Headers/SKLabelNode.h /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/SpriteKit.framework/Headers/SKLabelNode.h
--- /tmp/22092-5719/SpriteKit.framework/Headers/SKLabelNode.h	2019-07-29 14:47:46.000000000 -0400
+++ /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/SpriteKit.framework/Headers/SKLabelNode.h	2019-07-25 17:52:08.000000000 -0400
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
 
diff -ruN /tmp/22092-5719/SpriteKit.framework/Headers/SKNode.h /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/SpriteKit.framework/Headers/SKNode.h
--- /tmp/22092-5719/SpriteKit.framework/Headers/SKNode.h	2019-07-29 14:47:46.000000000 -0400
+++ /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/SpriteKit.framework/Headers/SKNode.h	2019-07-25 17:45:40.000000000 -0400
@@ -29,7 +29,7 @@
     SKBlendModeScreen        = 5,    // Blends the source and destination colors by multiplying one minus the source with the destination and adding the source.
     SKBlendModeReplace       = 6,    // Replaces the destination with the source (ignores alpha).
     SKBlendModeMultiplyAlpha = 7     // Blends the source and destination colors by multiplying them (with alpha).
-} API_AVAILABLE(macos(10.9), ios(7.0));
+} NS_ENUM_AVAILABLE(10_9, 7_0);
 
 typedef NS_ENUM(NSInteger, SKNodeFocusBehavior) {
     SKNodeFocusBehaviorNone = 0,    // Not focusable and node has no impact on other nodes that have focus interaction enabled.  This is the default.
diff -ruN /tmp/22092-5719/SpriteKit.framework/Headers/SKRenderer.h /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/SpriteKit.framework/Headers/SKRenderer.h
--- /tmp/22092-5719/SpriteKit.framework/Headers/SKRenderer.h	2019-07-29 14:47:45.000000000 -0400
+++ /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/SpriteKit.framework/Headers/SKRenderer.h	2019-07-25 17:52:10.000000000 -0400
@@ -8,8 +8,8 @@
 #import <SpriteKit/SpriteKitBase.h>
 #import <SpriteKit/SKScene.h>
 
-/* SKRenderer is not available for WatchKit apps and the iOS simulator */
-#if SKVIEW_AVAILABLE && !TARGET_OS_SIMULATOR
+/* SKRenderer is not available for WatchKit apps*/
+#if SKVIEW_AVAILABLE
 
 #import <Metal/Metal.h>
 
diff -ruN /tmp/22092-5719/SpriteKit.framework/Headers/SKScene.h /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/SpriteKit.framework/Headers/SKScene.h
--- /tmp/22092-5719/SpriteKit.framework/Headers/SKScene.h	2019-07-29 14:47:45.000000000 -0400
+++ /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/SpriteKit.framework/Headers/SKScene.h	2019-07-25 17:39:11.000000000 -0400
@@ -22,7 +22,7 @@
     SKSceneScaleModeAspectFill,     /* Scale the SKScene to fill the SKView while preserving the scene's aspect ratio. Some cropping may occur if the view has a different aspect ratio. */
     SKSceneScaleModeAspectFit,      /* Scale the SKScene to fit within the SKView while preserving the scene's aspect ratio. Some letterboxing may occur if the view has a different aspect ratio. */
     SKSceneScaleModeResizeFill      /* Modify the SKScene's actual size to exactly match the SKView. */
-} API_AVAILABLE(macos(10.9), ios(7.0));
+} NS_ENUM_AVAILABLE(10_9, 7_0);
 
 API_AVAILABLE(ios(8.0), tvos(9.0), watchos(1.0), macos(10.10)) @protocol SKSceneDelegate <NSObject>
 @optional
diff -ruN /tmp/22092-5719/SpriteKit.framework/Headers/SKTexture.h /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/SpriteKit.framework/Headers/SKTexture.h
--- /tmp/22092-5719/SpriteKit.framework/Headers/SKTexture.h	2019-07-29 14:47:46.000000000 -0400
+++ /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/SpriteKit.framework/Headers/SKTexture.h	2019-07-21 20:22:36.000000000 -0400
@@ -15,7 +15,7 @@
 typedef NS_ENUM(NSInteger, SKTextureFilteringMode) {
     SKTextureFilteringNearest,
     SKTextureFilteringLinear,
-} API_AVAILABLE(macos(10.9), ios(7.0));
+} NS_ENUM_AVAILABLE(10_9, 7_0);
 
 NS_ASSUME_NONNULL_BEGIN
 
diff -ruN /tmp/22092-5719/SpriteKit.framework/Headers/SKTileDefinition.h /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/SpriteKit.framework/Headers/SKTileDefinition.h
--- /tmp/22092-5719/SpriteKit.framework/Headers/SKTileDefinition.h	2019-07-29 14:47:46.000000000 -0400
+++ /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/SpriteKit.framework/Headers/SKTileDefinition.h	2019-07-25 17:52:09.000000000 -0400
@@ -17,7 +17,7 @@
     SKTileDefinitionRotation90,
     SKTileDefinitionRotation180,
     SKTileDefinitionRotation270
-} API_AVAILABLE(macos(10.12), ios(10.0));
+} NS_ENUM_AVAILABLE(10_12, 10_0);
 
 /**
  A tile definition contains the information needed to represent a single type of tile within a tile map.
diff -ruN /tmp/22092-5719/SpriteKit.framework/Headers/SKTileSet.h /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/SpriteKit.framework/Headers/SKTileSet.h
--- /tmp/22092-5719/SpriteKit.framework/Headers/SKTileSet.h	2019-07-29 14:47:46.000000000 -0400
+++ /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/SpriteKit.framework/Headers/SKTileSet.h	2019-07-21 17:59:25.000000000 -0400
@@ -21,7 +21,7 @@
     SKTileSetTypeIsometric,
     SKTileSetTypeHexagonalFlat,
     SKTileSetTypeHexagonalPointy,
-} API_AVAILABLE(macos(10.12), ios(10.0));
+} NS_ENUM_AVAILABLE(10_12, 10_0);
 
 /**
  The adjacency mask is used to specify which neighboring tiles need to be filled in for a rule to go into effect.
@@ -94,7 +94,7 @@
     
     // Pre-defined values for an upper left-facing corner tile.
     SKTileAdjacencyUpperLeftCorner = SKTileAdjacencyUp | SKTileAdjacencyUpperRight | SKTileAdjacencyRight | SKTileAdjacencyDown | SKTileAdjacencyLowerLeft | SKTileAdjacencyLeft | SKTileAdjacencyUpperLeft,
-} API_AVAILABLE(macos(10.12), ios(10.0));
+} NS_ENUM_AVAILABLE(10_12, 10_0);
 
 @class SKTileGroup, SKTileGroupRule;
 
diff -ruN /tmp/22092-5719/SpriteKit.framework/Headers/SKTransition.h /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/SpriteKit.framework/Headers/SKTransition.h
--- /tmp/22092-5719/SpriteKit.framework/Headers/SKTransition.h	2019-07-29 14:47:46.000000000 -0400
+++ /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/SpriteKit.framework/Headers/SKTransition.h	2019-07-25 17:52:10.000000000 -0400
@@ -18,7 +18,7 @@
     SKTransitionDirectionDown,
     SKTransitionDirectionRight,
     SKTransitionDirectionLeft
-} API_AVAILABLE(macos(10.9), ios(7.0));
+} NS_ENUM_AVAILABLE(10_9, 7_0);
 
 /**
  A transition style from one scene to another.
diff -ruN /tmp/22092-5719/SpriteKit.framework/Headers/SKUniform.h /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/SpriteKit.framework/Headers/SKUniform.h
--- /tmp/22092-5719/SpriteKit.framework/Headers/SKUniform.h	2019-07-29 14:47:46.000000000 -0400
+++ /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/SpriteKit.framework/Headers/SKUniform.h	2019-07-25 17:55:37.000000000 -0400
@@ -11,7 +11,7 @@
 #import <SpriteKit/SKTexture.h>
 #import <simd/simd.h>
 
-#if !TARGET_OS_UIKITFORMAC && __has_include(<GLKit/GLKMath.h>)
+#if !TARGET_OS_MACCATALYST && __has_include(<GLKit/GLKMath.h>)
 #import <GLKit/GLKMath.h>
 #endif
 
@@ -25,7 +25,7 @@
     SKUniformTypeFloatMatrix3       =    6,
     SKUniformTypeFloatMatrix4       =    7,
     SKUniformTypeTexture            =    8,
-} API_AVAILABLE(macos(10.10), ios(8.0));
+} NS_ENUM_AVAILABLE(10_10, 8_0);
 
 
 NS_ASSUME_NONNULL_BEGIN
@@ -132,7 +132,7 @@
 - (instancetype)initWithName:(NSString *)name matrixFloat3x3:(matrix_float3x3)value API_AVAILABLE(ios(10.0), tvos(10.0), watchos(3.0), macos(10.12));
 - (instancetype)initWithName:(NSString *)name matrixFloat4x4:(matrix_float4x4)value API_AVAILABLE(ios(10.0), tvos(10.0), watchos(3.0), macos(10.12));
 
-#if !TARGET_OS_UIKITFORMAC && __has_include(<GLKit/GLKMath.h>)
+#if !TARGET_OS_MACCATALYST && __has_include(<GLKit/GLKMath.h>)
 @property GLKVector2 floatVector2Value NS_DEPRECATED(10_8, 10_12, 7_0, 10_0);
 @property GLKVector3 floatVector3Value NS_DEPRECATED(10_8, 10_12, 7_0, 10_0);
 @property GLKVector4 floatVector4Value NS_DEPRECATED(10_8, 10_12, 7_0, 10_0);

```