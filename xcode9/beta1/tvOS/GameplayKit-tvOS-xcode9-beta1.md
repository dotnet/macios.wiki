#GameplayKit.framework

``` diff
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameplayKit.framework/Headers/GKDecisionTree.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameplayKit.framework/Headers/GKDecisionTree.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameplayKit.framework/Headers/GKDecisionTree.h	2016-07-28 17:54:23.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameplayKit.framework/Headers/GKDecisionTree.h	2017-05-19 23:36:16.000000000 -0400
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
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameplayKit.framework/Headers/GKSCNNodeComponent.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameplayKit.framework/Headers/GKSCNNodeComponent.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameplayKit.framework/Headers/GKSCNNodeComponent.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameplayKit.framework/Headers/GKSCNNodeComponent.h	2017-05-18 22:17:36.000000000 -0400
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
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameplayKit.framework/Headers/GKScene.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameplayKit.framework/Headers/GKScene.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameplayKit.framework/Headers/GKScene.h	2016-07-28 17:54:23.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameplayKit.framework/Headers/GKScene.h	2017-05-18 22:17:36.000000000 -0400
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
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameplayKit.framework/Headers/GKVersion.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameplayKit.framework/Headers/GKVersion.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameplayKit.framework/Headers/GKVersion.h	2016-11-02 19:16:04.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameplayKit.framework/Headers/GKVersion.h	2017-05-18 22:17:36.000000000 -0400
@@ -1 +1 @@
-#define GK_VERSION 69000000
+#define GK_VERSION 78000000
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameplayKit.framework/Headers/GameplayKit.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameplayKit.framework/Headers/GameplayKit.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameplayKit.framework/Headers/GameplayKit.h	2016-07-28 17:54:23.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameplayKit.framework/Headers/GameplayKit.h	2017-05-18 22:17:36.000000000 -0400
@@ -41,3 +41,5 @@
 #import <GameplayKit/GKScene.h>
 #import <GameplayKit/GKSKNodeComponent.h>
 #import <GameplayKit/SpriteKit+Additions.h>
+#import <GameplayKit/GKSCNNodeComponent.h>
+#import <GameplayKit/SceneKit+Additions.h>
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameplayKit.framework/Headers/GameplayKitBase.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameplayKit.framework/Headers/GameplayKitBase.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameplayKit.framework/Headers/GameplayKitBase.h	2016-07-28 17:54:23.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameplayKit.framework/Headers/GameplayKitBase.h	2017-05-18 22:17:36.000000000 -0400
@@ -22,6 +22,7 @@
 //Availability
 #define GK_BASE_AVAILABILITY NS_CLASS_AVAILABLE(10_11, 9_0)
 #define GK_BASE_AVAILABILITY_2 NS_CLASS_AVAILABLE(10_12, 10_0)
+#define GK_BASE_AVAILABILITY_3 NS_CLASS_AVAILABLE(10_13, 11_0)
 
 #define GK_AVAILABLE __OSX_AVAILABLE_STARTING
 
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameplayKit.framework/Headers/SceneKit+Additions.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameplayKit.framework/Headers/SceneKit+Additions.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameplayKit.framework/Headers/SceneKit+Additions.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameplayKit.framework/Headers/SceneKit+Additions.h	2017-05-18 22:17:36.000000000 -0400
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