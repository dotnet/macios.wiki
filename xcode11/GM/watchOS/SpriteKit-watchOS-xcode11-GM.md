#SpriteKit.framework

``` diff
diff -ruN /tmp/11687-13727/SpriteKit.framework/Headers/SKAction.h /Applications/Xcode11-GM.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/SpriteKit.framework/Headers/SKAction.h
--- /tmp/11687-13727/SpriteKit.framework/Headers/SKAction.h	2019-09-10 16:34:27.000000000 -0400
+++ /Applications/Xcode11-GM.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/SpriteKit.framework/Headers/SKAction.h	2019-09-05 18:36:09.000000000 -0400
@@ -31,7 +31,7 @@
     SKActionTimingEaseIn,
     SKActionTimingEaseOut,
     SKActionTimingEaseInEaseOut
-} API_AVAILABLE(macos(10.9), ios(7.0));
+} NS_ENUM_AVAILABLE(10_9, 7_0);
 
 /**
  A custom timing function for SKActions. Input time will be linear 0.0-1.0
diff -ruN /tmp/11687-13727/SpriteKit.framework/Headers/SKAttribute.h /Applications/Xcode11-GM.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/SpriteKit.framework/Headers/SKAttribute.h
--- /tmp/11687-13727/SpriteKit.framework/Headers/SKAttribute.h	2019-09-10 16:34:27.000000000 -0400
+++ /Applications/Xcode11-GM.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/SpriteKit.framework/Headers/SKAttribute.h	2019-09-05 18:38:11.000000000 -0400
@@ -26,7 +26,7 @@
     SKAttributeTypeVectorHalfFloat3     =    7,
     SKAttributeTypeVectorHalfFloat4     =    8,
     
-} API_AVAILABLE(macos(10.11), ios(9.0));
+} NS_ENUM_AVAILABLE(10_11, 9_0);
 
 NS_CLASS_AVAILABLE(10_11, 9_0)
 SK_EXPORT @interface SKAttribute : NSObject <NSSecureCoding>
diff -ruN /tmp/11687-13727/SpriteKit.framework/Headers/SKEmitterNode.h /Applications/Xcode11-GM.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/SpriteKit.framework/Headers/SKEmitterNode.h
--- /tmp/11687-13727/SpriteKit.framework/Headers/SKEmitterNode.h	2019-09-10 16:34:27.000000000 -0400
+++ /Applications/Xcode11-GM.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/SpriteKit.framework/Headers/SKEmitterNode.h	2019-08-13 03:23:36.000000000 -0400
@@ -18,7 +18,7 @@
     SKParticleRenderOrderOldestLast,
     SKParticleRenderOrderOldestFirst,
     SKParticleRenderOrderDontCare,
-} API_AVAILABLE(macos(10.11), ios(9.0));
+} NS_ENUM_AVAILABLE(10_11, 9_0);
 
 NS_ASSUME_NONNULL_BEGIN
 
diff -ruN /tmp/11687-13727/SpriteKit.framework/Headers/SKLabelNode.h /Applications/Xcode11-GM.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/SpriteKit.framework/Headers/SKLabelNode.h
--- /tmp/11687-13727/SpriteKit.framework/Headers/SKLabelNode.h	2019-09-10 16:34:27.000000000 -0400
+++ /Applications/Xcode11-GM.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/SpriteKit.framework/Headers/SKLabelNode.h	2019-09-05 18:38:11.000000000 -0400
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
 
diff -ruN /tmp/11687-13727/SpriteKit.framework/Headers/SKNode.h /Applications/Xcode11-GM.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/SpriteKit.framework/Headers/SKNode.h
--- /tmp/11687-13727/SpriteKit.framework/Headers/SKNode.h	2019-09-10 16:34:27.000000000 -0400
+++ /Applications/Xcode11-GM.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/SpriteKit.framework/Headers/SKNode.h	2019-09-03 21:27:16.000000000 -0400
@@ -29,7 +29,7 @@
     SKBlendModeScreen        = 5,    // Blends the source and destination colors by multiplying one minus the source with the destination and adding the source.
     SKBlendModeReplace       = 6,    // Replaces the destination with the source (ignores alpha).
     SKBlendModeMultiplyAlpha = 7     // Blends the source and destination colors by multiplying them (with alpha).
-} API_AVAILABLE(macos(10.9), ios(7.0));
+} NS_ENUM_AVAILABLE(10_9, 7_0);
 
 typedef NS_ENUM(NSInteger, SKNodeFocusBehavior) {
     SKNodeFocusBehaviorNone = 0,    // Not focusable and node has no impact on other nodes that have focus interaction enabled.  This is the default.
diff -ruN /tmp/11687-13727/SpriteKit.framework/Headers/SKScene.h /Applications/Xcode11-GM.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/SpriteKit.framework/Headers/SKScene.h
--- /tmp/11687-13727/SpriteKit.framework/Headers/SKScene.h	2019-09-10 16:34:27.000000000 -0400
+++ /Applications/Xcode11-GM.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/SpriteKit.framework/Headers/SKScene.h	2019-07-28 22:12:07.000000000 -0400
@@ -22,7 +22,7 @@
     SKSceneScaleModeAspectFill,     /* Scale the SKScene to fill the SKView while preserving the scene's aspect ratio. Some cropping may occur if the view has a different aspect ratio. */
     SKSceneScaleModeAspectFit,      /* Scale the SKScene to fit within the SKView while preserving the scene's aspect ratio. Some letterboxing may occur if the view has a different aspect ratio. */
     SKSceneScaleModeResizeFill      /* Modify the SKScene's actual size to exactly match the SKView. */
-} API_AVAILABLE(macos(10.9), ios(7.0));
+} NS_ENUM_AVAILABLE(10_9, 7_0);
 
 API_AVAILABLE(ios(8.0), tvos(9.0), watchos(1.0), macos(10.10)) @protocol SKSceneDelegate <NSObject>
 @optional
diff -ruN /tmp/11687-13727/SpriteKit.framework/Headers/SKTexture.h /Applications/Xcode11-GM.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/SpriteKit.framework/Headers/SKTexture.h
--- /tmp/11687-13727/SpriteKit.framework/Headers/SKTexture.h	2019-09-10 16:34:27.000000000 -0400
+++ /Applications/Xcode11-GM.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/SpriteKit.framework/Headers/SKTexture.h	2019-09-03 21:24:44.000000000 -0400
@@ -15,7 +15,7 @@
 typedef NS_ENUM(NSInteger, SKTextureFilteringMode) {
     SKTextureFilteringNearest,
     SKTextureFilteringLinear,
-} API_AVAILABLE(macos(10.9), ios(7.0));
+} NS_ENUM_AVAILABLE(10_9, 7_0);
 
 NS_ASSUME_NONNULL_BEGIN
 
diff -ruN /tmp/11687-13727/SpriteKit.framework/Headers/SKTileDefinition.h /Applications/Xcode11-GM.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/SpriteKit.framework/Headers/SKTileDefinition.h
--- /tmp/11687-13727/SpriteKit.framework/Headers/SKTileDefinition.h	2019-09-10 16:34:27.000000000 -0400
+++ /Applications/Xcode11-GM.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/SpriteKit.framework/Headers/SKTileDefinition.h	2019-08-13 03:25:12.000000000 -0400
@@ -17,7 +17,7 @@
     SKTileDefinitionRotation90,
     SKTileDefinitionRotation180,
     SKTileDefinitionRotation270
-} API_AVAILABLE(macos(10.12), ios(10.0));
+} NS_ENUM_AVAILABLE(10_12, 10_0);
 
 /**
  A tile definition contains the information needed to represent a single type of tile within a tile map.
diff -ruN /tmp/11687-13727/SpriteKit.framework/Headers/SKTileSet.h /Applications/Xcode11-GM.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/SpriteKit.framework/Headers/SKTileSet.h
--- /tmp/11687-13727/SpriteKit.framework/Headers/SKTileSet.h	2019-09-10 16:34:27.000000000 -0400
+++ /Applications/Xcode11-GM.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/SpriteKit.framework/Headers/SKTileSet.h	2019-09-03 21:27:18.000000000 -0400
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
 
diff -ruN /tmp/11687-13727/SpriteKit.framework/Headers/SKTransition.h /Applications/Xcode11-GM.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/SpriteKit.framework/Headers/SKTransition.h
--- /tmp/11687-13727/SpriteKit.framework/Headers/SKTransition.h	2019-09-10 16:34:27.000000000 -0400
+++ /Applications/Xcode11-GM.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/SpriteKit.framework/Headers/SKTransition.h	2019-09-05 18:38:13.000000000 -0400
@@ -18,7 +18,7 @@
     SKTransitionDirectionDown,
     SKTransitionDirectionRight,
     SKTransitionDirectionLeft
-} API_AVAILABLE(macos(10.9), ios(7.0));
+} NS_ENUM_AVAILABLE(10_9, 7_0);
 
 /**
  A transition style from one scene to another.
diff -ruN /tmp/11687-13727/SpriteKit.framework/Headers/SKUniform.h /Applications/Xcode11-GM.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/SpriteKit.framework/Headers/SKUniform.h
--- /tmp/11687-13727/SpriteKit.framework/Headers/SKUniform.h	2019-09-10 16:34:27.000000000 -0400
+++ /Applications/Xcode11-GM.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/SpriteKit.framework/Headers/SKUniform.h	2019-09-03 21:30:18.000000000 -0400
@@ -25,7 +25,7 @@
     SKUniformTypeFloatMatrix3       =    6,
     SKUniformTypeFloatMatrix4       =    7,
     SKUniformTypeTexture            =    8,
-} API_AVAILABLE(macos(10.10), ios(8.0));
+} NS_ENUM_AVAILABLE(10_10, 8_0);
 
 
 NS_ASSUME_NONNULL_BEGIN
diff -ruN /tmp/11687-13727/SpriteKit.framework/Headers/SKVersion.h /Applications/Xcode11-GM.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/SpriteKit.framework/Headers/SKVersion.h
--- /tmp/11687-13727/SpriteKit.framework/Headers/SKVersion.h	2019-09-10 16:34:27.000000000 -0400
+++ /Applications/Xcode11-GM.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/SpriteKit.framework/Headers/SKVersion.h	2019-09-05 18:38:12.000000000 -0400
@@ -1 +1 @@
-#define SK_VERSION 25001000
+#define SK_VERSION 25034001

```