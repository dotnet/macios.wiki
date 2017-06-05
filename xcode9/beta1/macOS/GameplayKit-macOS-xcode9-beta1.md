#GameplayKit.framework

``` diff
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/GameplayKit.framework/Headers/GKDecisionTree.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/GameplayKit.framework/Headers/GKDecisionTree.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/GameplayKit.framework/Headers/GKDecisionTree.h	2016-07-30 21:18:45.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/GameplayKit.framework/Headers/GKDecisionTree.h	2017-05-19 23:36:16.000000000 -0400
@@ -41,6 +41,7 @@
  */
 - (instancetype)createBranchWithWeight:(NSInteger)weight attribute:(id <NSObject>)attribute;
 
+
 @end
 
 
@@ -90,6 +91,22 @@
 - (instancetype)initWithExamples:(NSArray <NSArray <id <NSObject>>*>*)examples actions:(NSArray <id <NSObject>>*)actions attributes:(NSArray <id <NSObject>>*)attributes;
 
 /**
+ * Initializes a decision tree from the contents of a file
+ *
+ * @param url The URL from which the contents will be loaded
+ * @return The instance of the decision tree constructed
+ */
+- (instancetype)initWithURL:(NSURL *)url error:(NSError * _Nullable)error;
+
+/**
+ * Exports a decision tree to the given URL
+ *
+ * @param url The URL to which the contents will be exported
+ * @return The response indicating the status of the decision tree being successfully exported
+ */
+- (BOOL)exportToURL:(NSURL *)url error:(NSError * _Nullable)error;
+
+/**
  * Will branch down from the root node to find the correct action attribute for the given collection of results and their respective attributes
  *
  * @param answers The dictionary of attributes (keys) and their answers (values)
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/GameplayKit.framework/Headers/GKSCNNodeComponent.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/GameplayKit.framework/Headers/GKSCNNodeComponent.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/GameplayKit.framework/Headers/GKSCNNodeComponent.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/GameplayKit.framework/Headers/GKSCNNodeComponent.h	2017-05-07 04:28:52.000000000 -0400
@@ -0,0 +1,45 @@
+//
+//  GKSCNNodeComponent.h
+//  GameplayKit
+//
+//  Copyright © 2017 Apple. All rights reserved.
+//
+
+#import <GameplayKit/GKComponent.h>
+#import <GameplayKit/GKAgent.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+@class SCNNode;
+
+/**
+ A component that encapsulates a SceneKit node.
+ */
+GK_BASE_AVAILABILITY_3 @interface GKSCNNodeComponent : GKComponent <GKAgentDelegate>
+
+/**
+ * Creates a component that encapsulate the given SceneKit node. When the component is
+ * added to an entity, the SCNNode's entity property will be set.
+ *
+ * @param node Node to associate with the component.
+ * @see SCNNode.entity
+ */
++ (instancetype)componentWithNode:(SCNNode *)node;
+
+/**
+ * Initializes component to encapsulate the given SceneKit node. When the component is
+ * added to an entity, the SCNNode's entity property will be set.
+ *
+ * @param node Node to associate with the component.
+ * @see SCNNode.entity
+ */
+- (instancetype)initWithNode:(SCNNode *)node;
+
+/**
+ * The SceneKit node this component encapsulates.
+ */
+@property (nonatomic, readonly) SCNNode *node;
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/GameplayKit.framework/Headers/GKScene.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/GameplayKit.framework/Headers/GKScene.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/GameplayKit.framework/Headers/GKScene.h	2016-07-30 21:18:45.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/GameplayKit.framework/Headers/GKScene.h	2017-05-07 04:28:52.000000000 -0400
@@ -31,6 +31,11 @@
 + (nullable instancetype)sceneWithFileNamed:(NSString *)filename;
 
 /**
+ Loads a scene from a file contained within the bundle and link with the specified rootNode.
+ */
++ (nullable instancetype)sceneWithFileNamed:(NSString *)filename rootNode:(id <GKSceneRootNodeType>) rootNode;
+
+/**
  The entities of this scene.
  */
 @property (nonatomic, readonly) NSArray<GKEntity *> *entities;
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/GameplayKit.framework/Headers/GKVersion.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/GameplayKit.framework/Headers/GKVersion.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/GameplayKit.framework/Headers/GKVersion.h	2016-11-02 21:33:37.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/GameplayKit.framework/Headers/GKVersion.h	2017-05-07 04:28:52.000000000 -0400
@@ -1 +1 @@
-#define GK_VERSION 69000000
+#define GK_VERSION 78000000
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/GameplayKit.framework/Headers/GameplayKit.apinotes /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/GameplayKit.framework/Headers/GameplayKit.apinotes
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/GameplayKit.framework/Headers/GameplayKit.apinotes	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/GameplayKit.framework/Headers/GameplayKit.apinotes	2017-05-07 04:28:52.000000000 -0400
@@ -0,0 +1,269 @@
+---
+Name: GameplayKit
+Classes:
+- Name: GKComponent
+  Methods:
+  - Selector: 'updateWithDeltaTime:'
+    SwiftName: update(deltaTime:)
+    MethodKind: Instance
+- Name: GKComponentSystem
+  Methods:
+  - Selector: 'addComponentWithEntity:'
+    SwiftName: addComponent(foundIn:)
+    MethodKind: Instance
+  - Selector: 'removeComponentWithEntity:'
+    SwiftName: removeComponent(foundIn:)
+    MethodKind: Instance
+  - Selector: 'updateWithDeltaTime:'
+    SwiftName: update(deltaTime:)
+    MethodKind: Instance
+- Name: GKCompositeBehavior
+  Methods:
+  - Selector: 'behaviorWithBehaviors:andWeights:'
+    SwiftName: init(behaviors:weights:)
+    MethodKind: Instance
+- Name: GKDecisionNode
+  Methods:
+  - Selector: 'createBranchWithValue:attribute:'
+    SwiftName: createBranch(value:attribute:)
+    MethodKind: Instance
+  - Selector: 'createBranchWithPredicate:attribute:'
+    SwiftName: createBranch(predicate:attribute:)
+    MethodKind: Instance
+  - Selector: 'createBranchWithWeight:attribute:'
+    SwiftName: createBranch(weight:attribute:)
+    MethodKind: Instance
+- Name: GKEntity
+  Methods:
+  - Selector: 'updateWithDeltaTime:'
+    SwiftName: update(deltaTime:)
+    MethodKind: Instance
+- Name: GKGameModel
+  Methods:
+  - Selector: 'unapplyGameModelUpdate:'
+    SwiftName: unapply(_:)
+    MethodKind: Instance
+- Name: GKGoal
+  Methods:
+  - Selector: 'goalToSeekAgent:'
+    SwiftName: init(toSeek:)
+    MethodKind: Instance
+  - Selector: 'goalToFleeAgent:'
+    SwiftName: init(toFlee:)
+    MethodKind: Instance
+  - Selector: 'goalToInterceptAgent:maxPredictionTime:'
+    SwiftName: init(toIntercept:maxPredictionTime:)
+    MethodKind: Instance
+- Name: GKGraph
+  Methods:
+  - Selector: 'initWithNodes:'
+    SwiftName: init(_:)
+    MethodKind: Instance
+  - Selector: 'connectNodeToLowestCostNode:bidirectional:'
+    SwiftName: connectToLowestCostNode(node:bidirectional:)
+    MethodKind: Instance
+  - Selector: 'removeNodes:'
+    SwiftName: remove(_:)
+    MethodKind: Instance
+  - Selector: 'addNodes:'
+    SwiftName: add(_:)
+    MethodKind: Instance
+- Name: GKGridGraph
+  Methods:
+  - Selector: 'nodeAtGridPosition:'
+    SwiftName: node(atGridPosition:)
+    MethodKind: Instance
+  - Selector: 'connectNodeToAdjacentNodes:'
+    SwiftName: connectToAdjacentNodes(node:)
+    MethodKind: Instance
+  - Selector: 'initWithNodes:'
+    SwiftName: init(_:)
+    MethodKind: Instance
+- Name: GKMeshGraph
+  Methods:
+  - Selector: 'connectNodeUsingObstacles:'
+    SwiftName: connectUsingObstacles(node:)
+    MethodKind: Instance
+  - Selector: 'initWithNodes:'
+    SwiftName: init(_:)
+    MethodKind: Instance
+- Name: GKNoise
+  Methods:
+  - Selector: 'initWithNoiseSource:'
+    SwiftName: init(_:)
+    MethodKind: Instance
+  - Selector: 'initWithNoiseSource:gradientColors:'
+    SwiftName: init(_:gradientColors:)
+    MethodKind: Instance
+  - Selector: 'clampWithLowerBound:upperBound:'
+    SwiftName: clamp(lowerBound:upperBound:)
+    MethodKind: Instance
+  - Selector: 'raiseToPower:'
+    SwiftName: raiseToPower(_:)
+    MethodKind: Instance
+  - Selector: 'applyTurbulenceWithFrequency:power:roughness:seed:'
+    SwiftName: applyTurbulence(frequency:power:roughness:seed:)
+    MethodKind: Instance
+  - Selector: 'remapValuesToCurveWithControlPoints:'
+    SwiftName: remapValues(toCurveWithControlPoints:)
+    MethodKind: Instance
+  - Selector: 'remapValuesToTerracesWithPeaks:terracesInverted:'
+    SwiftName: remapValues(toTerracesWithPeaks:terracesInverted:)
+    MethodKind: Instance
+  - Selector: 'addWithNoise:'
+    SwiftName: add(_:)
+    MethodKind: Instance
+  - Selector: 'multiplyWithNoise:'
+    SwiftName: multiply(_:)
+    MethodKind: Instance
+  - Selector: 'minimumWithNoise:'
+    SwiftName: minimum(_:)
+    MethodKind: Instance
+  - Selector: 'maximumWithNoise:'
+    SwiftName: maximum(_:)
+    MethodKind: Instance
+  - Selector: 'raiseToPowerWithNoise:'
+    SwiftName: raiseToPower(_:)
+    MethodKind: Instance
+  - Selector: 'displaceXWithNoise:yWithNoise:zWithNoise:'
+    SwiftName: displaceWithNoises(x:y:z:)
+    MethodKind: Instance
+- Name: GKNoiseMap
+  Methods:
+  - Selector: 'initWithNoise:'
+    SwiftName: init(_:)
+    MethodKind: Instance
+  - Selector: 'initWithNoise:size:origin:sampleCount:seamless:'
+    SwiftName: init(_:size:origin:sampleCount:seamless:)
+    MethodKind: Instance
+  - Selector: 'valueAtPosition:'
+    SwiftName: value(at:)
+    MethodKind: Instance
+  - Selector: 'interpolatedValueAtPosition:'
+    SwiftName: interpolatedValue(at:)
+    MethodKind: Instance
+  - Selector: 'setValue:atPosition:'
+    SwiftName: setValue(_:at:)
+    MethodKind: Instance
+- Name: GKObstacleGraph
+  Methods:
+  - Selector: 'connectNodeUsingObstacles:'
+    SwiftName: connectUsingObstacles(node:)
+    MethodKind: Instance
+  - Selector: 'connectNodeUsingObstacles:ignoringObstacles:'
+    SwiftName: connectUsingObstacles(node:ignoring:)
+    MethodKind: Instance
+  - Selector: 'connectNodeUsingObstacles:ignoringBufferRadiusOfObstacles:'
+    SwiftName: connectUsingObstacles(node:ignoringBufferRadiusOf:)
+    MethodKind: Instance
+  - Selector: 'initWithNodes:'
+    SwiftName: init(_:)
+    MethodKind: Instance
+- Name: GKOctree
+  Methods:
+  - Selector: 'addElement:withPoint:'
+    SwiftName: add(_:at:)
+    MethodKind: Instance
+  - Selector: 'addElement:withBox:'
+    SwiftName: add(_:in:)
+    MethodKind: Instance
+  - Selector: 'elementsAtPoint:'
+    SwiftName: elements(at:)
+    MethodKind: Instance
+  - Selector: 'removeElement:'
+    SwiftName: remove(_:)
+    MethodKind: Instance
+  - Selector: 'removeElement:withNode:'
+    SwiftName: remove(_:using:)
+    MethodKind: Instance
+- Name: GKQuadtree
+  Methods:
+  - Selector: 'addElement:withPoint:'
+    SwiftName: add(_:at:)
+    MethodKind: Instance
+  - Selector: 'addElement:withQuad:'
+    SwiftName: add(_:in:)
+    MethodKind: Instance
+  - Selector: 'elementsAtPoint:'
+    SwiftName: elements(at:)
+    MethodKind: Instance
+  - Selector: 'removeElement:'
+    SwiftName: remove(_:)
+    MethodKind: Instance
+  - Selector: 'removeElement:withNode:'
+    SwiftName: remove(_:using:)
+    MethodKind: Instance
+- Name: GKRtree
+  Methods:
+  - Selector: 'addElement:boundingRectMin:boundingRectMax:splitStrategy:'
+    SwiftName: add(_:boundingRectMin:boundingRectMax:splitStrategy:)
+    MethodKind: Instance
+  - Selector: 'removeElement:boundingRectMin:boundingRectMax:'
+    SwiftName: remove(_:boundingRectMin:boundingRectMax:)
+    MethodKind: Instance
+- Name: NSArray
+  Methods:
+  - Selector: 'shuffledArrayWithRandomSource:'
+    SwiftName: shuffled(using:)
+    MethodKind: Instance
+- Name: GKARC4RandomSource 
+  Methods:
+  - Selector: 'dropValuesWithCount:'
+    SwiftName: dropValues(_:)
+    MethodKind: Instance
+- Name: GKRuleSystem
+  Methods:
+  - Selector: 'addRule:'
+    SwiftName: add(_:)
+    MethodKind: Instance
+  - Selector: 'addRulesFromArray:'
+    SwiftName: add(_:)
+    MethodKind: Instance
+- Name: GKRule
+  Methods:
+  - Selector: 'evaluatePredicateWithSystem:'
+    SwiftName: evaluatePredicate(in:)
+    MethodKind: Instance
+  - Selector: 'performActionWithSystem:'
+    SwiftName: performAction(in:)
+    MethodKind: Instance
+  - Selector: 'ruleWithBlockPredicate:action:'
+    SwiftName: init(evaluator:action:)
+    MethodKind: Instance
+- Name: GKState
+  Methods:
+  - Selector: 'didEnterWithPreviousState:'
+    SwiftName: didEnter(from:)
+    MethodKind: Instance
+  - Selector: 'updateWithDeltaTime:'
+    SwiftName: update(deltaTime:)
+    MethodKind: Instance
+  - Selector: 'willExitWithNextState:'
+    SwiftName: willExit(to:)
+    MethodKind: Instance
+- Name: GKStateMachine
+  Methods:
+  - Selector: 'updateWithDeltaTime:'
+    SwiftName: update(deltaTime:)
+    MethodKind: Instance
+  - Selector: 'canEnterState:'
+    SwiftName: canEnter(:_)
+    MethodKind: Instance
+  - Selector: 'enterState:'
+    SwiftName: enter(_:)
+    MethodKind: Instance
+  - Selector: 'stateForClass:'
+    MethodKind: Instance
+    SwiftPrivate: true
+- Name: SKTileMapNode
+  Methods:
+  - Selector: 'tileMapNodesWithTileSet:columns:rows:tileSize:fromNoiseMap:tileTypeNoiseMapThresholds:'
+    SwiftName: tileMapNodes(tileSet:columns:rows:tileSize:from:tileTypeNoiseMapThresholds:)
+    MethodKind: Class
+
+Protocols:
+- Name: GKRandom
+  Methods:
+  - Selector: 'nextIntWithUpperBound:'
+    SwiftName: nextInt(upperBound:)
+    MethodKind: Instance
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/GameplayKit.framework/Headers/GameplayKit.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/GameplayKit.framework/Headers/GameplayKit.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/GameplayKit.framework/Headers/GameplayKit.h	2016-07-30 21:18:45.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/GameplayKit.framework/Headers/GameplayKit.h	2017-05-07 04:28:52.000000000 -0400
@@ -41,3 +41,5 @@
 #import <GameplayKit/GKScene.h>
 #import <GameplayKit/GKSKNodeComponent.h>
 #import <GameplayKit/SpriteKit+Additions.h>
+#import <GameplayKit/GKSCNNodeComponent.h>
+#import <GameplayKit/SceneKit+Additions.h>
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/GameplayKit.framework/Headers/GameplayKitBase.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/GameplayKit.framework/Headers/GameplayKitBase.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/GameplayKit.framework/Headers/GameplayKitBase.h	2016-07-30 21:18:45.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/GameplayKit.framework/Headers/GameplayKitBase.h	2017-05-07 04:28:52.000000000 -0400
@@ -22,6 +22,7 @@
 //Availability
 #define GK_BASE_AVAILABILITY NS_CLASS_AVAILABLE(10_11, 9_0)
 #define GK_BASE_AVAILABILITY_2 NS_CLASS_AVAILABLE(10_12, 10_0)
+#define GK_BASE_AVAILABILITY_3 NS_CLASS_AVAILABLE(10_13, 11_0)
 
 #define GK_AVAILABLE __OSX_AVAILABLE_STARTING
 
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/GameplayKit.framework/Headers/SceneKit+Additions.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/GameplayKit.framework/Headers/SceneKit+Additions.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/GameplayKit.framework/Headers/SceneKit+Additions.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/GameplayKit.framework/Headers/SceneKit+Additions.h	2017-05-07 04:28:52.000000000 -0400
@@ -0,0 +1,37 @@
+/**
+ @header
+ 
+ 
+ SceneKit framework category additions related to GameplayKit integration.
+ 
+ 
+ @copyright 2017 Apple, Inc. All rights reserve.
+ 
+ */
+
+#import <SceneKit/SceneKit.h>
+
+#import <GameplayKit/GKEntity.h>
+#import <GameplayKit/GKScene.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+@interface SCNNode (GameplayKit)
+
+/**
+ * The GKEntity associated with the node via a GKSCNNodeComponent.
+ *
+ * @see GKEntity
+ */
+@property (nonatomic, weak) GKEntity *entity NS_AVAILABLE(10_13, 11_0);
+
+@end
+
+/**
+ * Adds conformance to GKSceneRootNodeType for usage as rootNode of GKScene 
+ */
+@interface SCNScene (GameplayKit) <GKSceneRootNodeType>
+
+@end
+
+NS_ASSUME_NONNULL_END

```