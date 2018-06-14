#GameplayKit.framework
https://github.com/xamarin/xamarin-macios/pull/4248

``` diff
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameplayKit.framework/Headers/GKAgent.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameplayKit.framework/Headers/GKAgent.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameplayKit.framework/Headers/GKAgent.h	2018-04-27 20:05:59.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameplayKit.framework/Headers/GKAgent.h	2018-05-23 19:43:32.000000000 -0700
@@ -45,7 +45,7 @@
  * these values should be scaled and biased into their target coordinate system and a simple filter on top ensures
  * any noise generated from the steering logic doesn't affect the visual represtentation.
  */
-GK_BASE_AVAILABILITY @interface GKAgent : GKComponent <NSCoding>
+GK_BASE_AVAILABILITY @interface GKAgent : GKComponent <NSSecureCoding>
 
 /**
  * Object which has agentDidUpdate called on it during this agent's behavior updatekbeha
@@ -102,7 +102,7 @@
  * game model is on a flat 2D plane but the visuals are displayed on an angle where one of the logical axes are used for
  * simulated depth as well as some translation in the display plane.
  */
-GK_BASE_AVAILABILITY @interface GKAgent2D : GKAgent <NSCoding>
+GK_BASE_AVAILABILITY @interface GKAgent2D : GKAgent <NSSecureCoding>
 
 /**
  * Position of the agent on the logical XY plane
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameplayKit.framework/Headers/GKComponent.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameplayKit.framework/Headers/GKComponent.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameplayKit.framework/Headers/GKComponent.h	2018-04-25 17:26:39.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameplayKit.framework/Headers/GKComponent.h	2018-05-30 21:10:59.000000000 -0700
@@ -20,7 +20,7 @@
  
  @see GKComponentSystem
  */
-GK_BASE_AVAILABILITY @interface GKComponent : NSObject <NSCopying, NSCoding>
+GK_BASE_AVAILABILITY @interface GKComponent : NSObject <NSCopying, NSSecureCoding>
 
 /**
  * The entity that this component belongs to. Defaults to nil until the component is added to an entity.
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameplayKit.framework/Headers/GKEntity.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameplayKit.framework/Headers/GKEntity.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameplayKit.framework/Headers/GKEntity.h	2018-04-25 17:26:39.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameplayKit.framework/Headers/GKEntity.h	2018-05-30 21:10:59.000000000 -0700
@@ -15,12 +15,12 @@
  * An entity is the general purpose object in an entity-component system.
  * Entites have many components but components are associated with only a single entity.
  * 
- * Note: GKEntity supports NSCopying and NSCoding, but your custom GKComponent's must also support NSCopying and NSCoding
+ * Note: GKEntity supports NSCopying and NSSecureCoding, but your custom GKComponent's must also support NSCopying and NSSecureCoding
  *
  * @see GKComponent
  * @see GKComponentSystem
  */
-GK_BASE_AVAILABILITY @interface GKEntity : NSObject <NSCopying, NSCoding>
+GK_BASE_AVAILABILITY @interface GKEntity : NSObject <NSCopying, NSSecureCoding>
 
 /**
  * Creates a new entity ready to have components added to it.
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameplayKit.framework/Headers/GKGraph.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameplayKit.framework/Headers/GKGraph.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameplayKit.framework/Headers/GKGraph.h	2018-04-25 17:26:39.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameplayKit.framework/Headers/GKGraph.h	2018-05-30 21:10:59.000000000 -0700
@@ -14,7 +14,7 @@
 /**
  * Representation of a directed graph of GKGraphNodes
  */
-GK_BASE_AVAILABILITY @interface GKGraph : NSObject <NSCopying, NSCoding>
+GK_BASE_AVAILABILITY @interface GKGraph : NSObject <NSCopying, NSSecureCoding>
 
 /**
  * The list of nodes in this graph
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameplayKit.framework/Headers/GKGraphNode.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameplayKit.framework/Headers/GKGraphNode.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameplayKit.framework/Headers/GKGraphNode.h	2018-04-25 17:26:39.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameplayKit.framework/Headers/GKGraphNode.h	2018-05-30 21:10:59.000000000 -0700
@@ -12,7 +12,7 @@
 /**
  * A node in a directed graph. Edges are directed and can have variable costs.
  */
-GK_BASE_AVAILABILITY @interface GKGraphNode : NSObject <NSCoding>
+GK_BASE_AVAILABILITY @interface GKGraphNode : NSObject <NSSecureCoding>
 
 /**
  * List of other graph nodes that this node has an edge leading to.
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameplayKit.framework/Headers/GKObstacle.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameplayKit.framework/Headers/GKObstacle.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameplayKit.framework/Headers/GKObstacle.h	2018-04-25 17:26:39.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameplayKit.framework/Headers/GKObstacle.h	2018-05-30 21:11:00.000000000 -0700
@@ -44,7 +44,7 @@
 /**
  * An obstacle with an impassible closed polygon
  */
-GK_BASE_AVAILABILITY @interface GKPolygonObstacle : GKObstacle <NSCoding>
+GK_BASE_AVAILABILITY @interface GKPolygonObstacle : GKObstacle <NSSecureCoding>
 
 /**
  * Number of vertices on this polygon
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameplayKit.framework/Headers/GKScene.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameplayKit.framework/Headers/GKScene.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameplayKit.framework/Headers/GKScene.h	2018-04-25 17:26:39.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameplayKit.framework/Headers/GKScene.h	2018-05-30 21:11:00.000000000 -0700
@@ -23,7 +23,7 @@
 /**
  A scene stores and handles loading of data related to a particular scene.
  */
-GK_BASE_AVAILABILITY_2 @interface GKScene : NSObject <NSCopying, NSCoding>
+GK_BASE_AVAILABILITY_2 @interface GKScene : NSObject <NSCopying, NSSecureCoding>
 
 /**
  Loads a scene from a file contained within the bundle.

```