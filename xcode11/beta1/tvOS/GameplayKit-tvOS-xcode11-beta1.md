#GameplayKit.framework

``` diff
diff -ruN /tmp/64254-22290/GameplayKit.framework/Headers/GKCompositeBehavior.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameplayKit.framework/Headers/GKCompositeBehavior.h
--- /tmp/64254-22290/GameplayKit.framework/Headers/GKCompositeBehavior.h	2019-06-05 16:03:10.000000000 -0700
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameplayKit.framework/Headers/GKCompositeBehavior.h	2019-06-01 22:38:55.000000000 -0700
@@ -13,6 +13,7 @@
  * A GKBehavior that can also contain a number of sub-behaviors
  * Sub-behaviors and goals are both weighted and produce a force to apply to a GKAGENT
  */
+GK_DEFAULT
 @interface GKCompositeBehavior : GKBehavior
 
 /**
@@ -73,4 +74,4 @@
 
 @end
 
-NS_ASSUME_NONNULL_END
\ No newline at end of file
+NS_ASSUME_NONNULL_END
diff -ruN /tmp/64254-22290/GameplayKit.framework/Headers/GKDecisionTree.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameplayKit.framework/Headers/GKDecisionTree.h
--- /tmp/64254-22290/GameplayKit.framework/Headers/GKDecisionTree.h	2019-06-05 16:03:10.000000000 -0700
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameplayKit.framework/Headers/GKDecisionTree.h	2019-05-18 20:24:28.000000000 -0700
@@ -15,7 +15,7 @@
 /**
  * Creates a numeric branch to a node containing the specified attribute
  *
- * @param branch The branch of this node for the specified value
+ * @param value The value to create a branch with
  * @param attribute The attribute of the created node
  * @return The node lead to by the branch
  */
@@ -24,7 +24,7 @@
 /**
  * Creates a predicated branch to a node containing the specified attribute
  *
- * @param branch The branch of this node for the provided predicate
+ * @param predicate The predicate to create a branch with
  * @param attribute The attribute of the created node
  * @return The node lead to by the branch
  */
@@ -33,7 +33,7 @@
 /**
  * Creates a random branch to a node containing the specified attribute
  *
- * @param branch The branch of this node with the given weight (weighted for random selection)
+ * @param weight The weight to create a branch with (weighted for random selection)
  * @param attribute The attribute of the created node
  * @return The node lead to by the branch
  *
@@ -71,7 +71,7 @@
  * Initializes and constructs a decision tree by learning from the provided examples & attributes
  *
  * @param examples Must be an array of examples (with each example being a collection of the various attributes at a given state)
- * @param results An array of the corresponding results for each example. Ordered such that the first result matches with the first example in examples.
+ * @param actions An array of the corresponding actions for each example. Ordered such that the first action matches with the first example in examples.
  * @param attributes The list of attributes. Ordered such that the first attribute matches with the first result in each example.
  * So if we have two attributes: [distance, jump height], and two examples: [[20, 8], [15, 14]], and the resulting actions here: [Roll, Jump], we can think of this as a matrix:
  *
diff -ruN /tmp/64254-22290/GameplayKit.framework/Headers/GKGoal.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameplayKit.framework/Headers/GKGoal.h
--- /tmp/64254-22290/GameplayKit.framework/Headers/GKGoal.h	2019-06-05 16:03:10.000000000 -0700
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameplayKit.framework/Headers/GKGoal.h	2019-06-01 13:43:37.000000000 -0700
@@ -37,7 +37,7 @@
 
 /**
  * Creates a goal to avoid colliding with a group of agents taking into account those agent's momentum
- * @param timeBeforeCollisionToAvoid how far ahead in the future, in seconds, should we look for potential collisions
+ * @param maxPredictionTime how far ahead in the future, in seconds, should we look for potential collisions
  */
 + (instancetype)goalToAvoidAgents:(NSArray<GKAgent *> *)agents maxPredictionTime:(NSTimeInterval)maxPredictionTime;
 
@@ -70,7 +70,6 @@
 
 /**
  * Creates a goal that will make the agent appear to wander, aimlessly moving forward and turning randomly
- * @param deltaTime how much time, in seconds, has elapsed since the last simulation step
  * @param speed the speed at which to wander
  */
 + (instancetype)goalToWander:(float)speed;
diff -ruN /tmp/64254-22290/GameplayKit.framework/Headers/GKGraph.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameplayKit.framework/Headers/GKGraph.h
--- /tmp/64254-22290/GameplayKit.framework/Headers/GKGraph.h	2019-06-05 16:03:10.000000000 -0700
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameplayKit.framework/Headers/GKGraph.h	2019-06-01 22:38:54.000000000 -0700
@@ -55,7 +55,7 @@
  * If it doesn't exist, the array returned will be empty.
  * Asserts if neither of these nodes are in this graph.  Use [GKGraphNode findPathFromNode:] instead.
  * @param startNode node to start pathing from
- * @param toNode goal node of the pathfinding attempt
+ * @param endNode goal node of the pathfinding attempt
  */
 - (NSArray<__kindof GKGraphNode *> *)findPathFromNode:(GKGraphNode*)startNode toNode:(GKGraphNode*)endNode;
 
diff -ruN /tmp/64254-22290/GameplayKit.framework/Headers/GKGraphNode.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameplayKit.framework/Headers/GKGraphNode.h
--- /tmp/64254-22290/GameplayKit.framework/Headers/GKGraphNode.h	2019-06-05 16:03:10.000000000 -0700
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameplayKit.framework/Headers/GKGraphNode.h	2019-06-01 22:38:54.000000000 -0700
@@ -22,7 +22,7 @@
 /**
  * Add a connection to a group of other nodes indicating those nodes can be reached from this node.
  * A new connection is not created if it already exists.
- * @param array of nodes that are end points for their respective connections
+ * @param nodes The array of nodes that are end points for their respective connections
  * @param bidirectional should a connection also be added connecting the destination node back to this node?
  */
 - (void)addConnectionsToNodes:(NSArray<GKGraphNode *> *)nodes bidirectional:(BOOL)bidirectional;
@@ -30,14 +30,14 @@
 /**
  * Removes connections to a group of other nodes indicating those nodes can no longer be reached from this node.
  * Nothing happens if a particular connection does not exist.
- * @param node the end point of the edge to be removed
+ * @param nodes The array of nodes that are end points of the edges to be removed
   * @param bidirectional should the connection also be added the destination node back to this node also be removed if it exists?
  */
 - (void)removeConnectionsToNodes:(NSArray<GKGraphNode *> *)nodes bidirectional:(BOOL)bidirectional;
 
 /**
  * Returns the estimated heuristic cost to reach the indicated node from this node
- * @param the end point of the edge who's cost is to be estimated
+ * @param node The end point of the edge who's cost is to be estimated
  */
 - (float)estimatedCostToNode:(GKGraphNode *)node;
 
diff -ruN /tmp/64254-22290/GameplayKit.framework/Headers/GKGridGraph.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameplayKit.framework/Headers/GKGridGraph.h
--- /tmp/64254-22290/GameplayKit.framework/Headers/GKGridGraph.h	2019-06-05 16:03:10.000000000 -0700
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameplayKit.framework/Headers/GKGridGraph.h	2019-06-01 22:38:55.000000000 -0700
@@ -39,8 +39,7 @@
 
 /**
  * Creates a bidirectional graph connecting all of the points on a 2D grid
- * @param x starting x value of the grid
- * @param y starting y value of the grid
+ * @param position starting position in the grid
  * @param width how wide the grid will be; the grid will continue along the positive X axis from the starting x value
  * @param height how high the grid will be; the grid will continue along the positive Y axis from the starting y value
  * @param diagonalsAllowed should diagonal connections between nodes be made?  If not, only cardinal directions will be connected.
@@ -50,8 +49,7 @@
 
 /**
  * Creates a bidirectional graph connecting all of the points on a 2D grid
- * @param x starting x value of the grid
- * @param y starting y value of the grid
+ * @param position starting position in the grid
  * @param width how wide the grid will be; the grid will continue along the positive X axis from the starting x value
  * @param height how high the grid will be; the grid will continue along the positive Y axis from the starting y value
  * @param diagonalsAllowed should diagonal connections between nodes be made?  If not, only cardinal directions will be connected.
@@ -63,8 +61,7 @@
 /**
  * Returns the GKGridGraphNode at the indicated X and Y coordinate
  * Returns nil if it is outside the bounds of minCoordinates and maxCoordinates
- * @param x x coordinate of the grid node to return
- * @param y y coordinate of the grid node to return
+ * @param position starting position in the grid
  */
 - (nullable NodeType)nodeAtGridPosition:(vector_int2)position;
 
diff -ruN /tmp/64254-22290/GameplayKit.framework/Headers/GKMeshGraph.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameplayKit.framework/Headers/GKMeshGraph.h
--- /tmp/64254-22290/GameplayKit.framework/Headers/GKMeshGraph.h	2019-06-05 16:03:10.000000000 -0700
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameplayKit.framework/Headers/GKMeshGraph.h	2019-06-01 13:41:08.000000000 -0700
@@ -55,8 +55,8 @@
  * Creates a graph with a given buffer radius
  * Obstacles can then be added to this graph prior to a call to [GKMeshGraph trianglulate]
  * @param bufferRadius the circular radius of a potential agent that will navigate this graph.  Obstacles are extruded by this amount to create the graph.  Must be positive.  Negative values are clipped to 0.0f
- * @param minCoordinate the minimum coordinate (lower left corner) of the bounding box that will encapsulate this graph.  No obstacles should fall outside this bounding box.
- * @param maxCoordinate the maximum coordinate (upper right corner) of the bounding box that will encapsulate this graph.  No obstacles should fall outside this bounding box.
+ * @param min the minimum coordinate (lower left corner) of the bounding box that will encapsulate this graph.  No obstacles should fall outside this bounding box.
+ * @param max the maximum coordinate (upper right corner) of the bounding box that will encapsulate this graph.  No obstacles should fall outside this bounding box.
  * @param nodeClass the class of the nodes that this graph should create.  Must descend from GKGraphNode2D
  */
 + (instancetype)graphWithBufferRadius:(float)bufferRadius minCoordinate:(vector_float2)min maxCoordinate:(vector_float2)max nodeClass:(Class)nodeClass;
diff -ruN /tmp/64254-22290/GameplayKit.framework/Headers/GKNoiseMap.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameplayKit.framework/Headers/GKNoiseMap.h
--- /tmp/64254-22290/GameplayKit.framework/Headers/GKNoiseMap.h	2019-06-05 16:03:10.000000000 -0700
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameplayKit.framework/Headers/GKNoiseMap.h	2019-06-01 22:40:56.000000000 -0700
@@ -122,7 +122,6 @@
  * @param position Sample index of the extracted 2D plane at which to set the value.  Valid range
  * is from 0 to sampleCount-1, inclusive.
  *
- * @return The noise map value at the specified sample index.
  */
 - (void)setValue:(float)value atPosition:(vector_int2)position;
 
diff -ruN /tmp/64254-22290/GameplayKit.framework/Headers/GKPath.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameplayKit.framework/Headers/GKPath.h
--- /tmp/64254-22290/GameplayKit.framework/Headers/GKPath.h	2019-06-05 16:03:10.000000000 -0700
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameplayKit.framework/Headers/GKPath.h	2019-06-01 22:38:54.000000000 -0700
@@ -40,13 +40,13 @@
 #if (defined(SWIFT_SDK_OVERLAY_GAMEPLAYKIT_EPOCH) && SWIFT_SDK_OVERLAY_GAMEPLAYKIT_EPOCH >= 1)
 + (instancetype)pathWithPoints:(vector_float2 *)points count:(size_t)count radius:(float)radius cyclical:(BOOL)cyclical NS_REFINED_FOR_SWIFT;
 - (instancetype)initWithPoints:(vector_float2 *)points count:(size_t)count radius:(float)radius cyclical:(BOOL)cyclical NS_REFINED_FOR_SWIFT;
-+ (instancetype)pathWithFloat3Points:(vector_float3 *)points count:(size_t)count radius:(float)radius cyclical:(BOOL)cyclical API_AVAILABLE(mac(10.12), ios(mac(10.12))) NS_REFINED_FOR_SWIFT;
-- (instancetype)initWithFloat3Points:(vector_float3 *)points count:(size_t)count radius:(float)radius cyclical:(BOOL)cyclical API_AVAILABLE(mac(10.12), ios(mac(10.12))) NS_REFINED_FOR_SWIFT;
++ (instancetype)pathWithFloat3Points:(vector_float3 *)points count:(size_t)count radius:(float)radius cyclical:(BOOL)cyclical NS_AVAILABLE(10_12, 10_0) NS_REFINED_FOR_SWIFT;
+- (instancetype)initWithFloat3Points:(vector_float3 *)points count:(size_t)count radius:(float)radius cyclical:(BOOL)cyclical NS_AVAILABLE(10_12, 10_0) NS_REFINED_FOR_SWIFT;
 #else
 + (instancetype)pathWithPoints:(vector_float2 *)points count:(size_t)count radius:(float)radius cyclical:(BOOL)cyclical;
 - (instancetype)initWithPoints:(vector_float2 *)points count:(size_t)count radius:(float)radius cyclical:(BOOL)cyclical;
-+ (instancetype)pathWithFloat3Points:(vector_float3 *)points count:(size_t)count radius:(float)radius cyclical:(BOOL)cyclical API_AVAILABLE(mac(10.12), ios(mac(10.12)));
-- (instancetype)initWithFloat3Points:(vector_float3 *)points count:(size_t)count radius:(float)radius cyclical:(BOOL)cyclical API_AVAILABLE(mac(10.12), ios(mac(10.12)));
++ (instancetype)pathWithFloat3Points:(vector_float3 *)points count:(size_t)count radius:(float)radius cyclical:(BOOL)cyclical NS_AVAILABLE(10_12, 10_0);
+- (instancetype)initWithFloat3Points:(vector_float3 *)points count:(size_t)count radius:(float)radius cyclical:(BOOL)cyclical NS_AVAILABLE(10_12, 10_0);
 #endif
 
 /**
@@ -64,12 +64,12 @@
  * Returns the 2D point at the given index.  Returns (x,y,0) if the underlying points are (x,y)
  */
 -(vector_float2)pointAtIndex:(NSUInteger)index NS_DEPRECATED(10_11, 10_12, 9_0, 10_0);
--(vector_float2)float2AtIndex:(NSUInteger)index API_AVAILABLE(mac(10.12), ios(mac(10.12)));
+-(vector_float2)float2AtIndex:(NSUInteger)index NS_AVAILABLE(10_12, 10_0);
 
 /*
  * Returns the 3D point at the given index.  Returns (x,y,0) if the underlying points are (x,y)
  */
--(vector_float3)float3AtIndex:(NSUInteger)index API_AVAILABLE(mac(10.12), ios(mac(10.12)));
+-(vector_float3)float3AtIndex:(NSUInteger)index NS_AVAILABLE(10_12, 10_0);
 
 @end
 
diff -ruN /tmp/64254-22290/GameplayKit.framework/Headers/GKQuadtree.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameplayKit.framework/Headers/GKQuadtree.h
--- /tmp/64254-22290/GameplayKit.framework/Headers/GKQuadtree.h	2019-06-05 16:03:10.000000000 -0700
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameplayKit.framework/Headers/GKQuadtree.h	2019-06-01 22:38:54.000000000 -0700
@@ -32,7 +32,7 @@
  * Creates a quadtree with a bounding quad and minimum allowed cell size
  *
  * @param quad the quad that specifies of the bounds of this quadtree. Elements must only be within these bounds.
- * @param minimumCellSize the minimum allowed cell size.  The quadtree will not create quadrants that have a width or height smaller than this size.
+ * @param minCellSize the minimum allowed cell size.  The quadtree will not create quadrants that have a width or height smaller than this size.
  */
 +(instancetype)quadtreeWithBoundingQuad:(GKQuad)quad minimumCellSize:(float)minCellSize;
 -(instancetype)initWithBoundingQuad:(GKQuad)quad minimumCellSize:(float)minCellSize NS_DESIGNATED_INITIALIZER;
@@ -51,7 +51,7 @@
  * Adds an NSObject to this quadtree with a given quad.
  * This data will reside in the lowest node that its quad fits in completely.
  *
- * @param data the data to store
+ * @param element the element to store
  * @param quad the quad associated with the element you want to store
  * @return the quad tree node the element was added to
  */
@@ -68,7 +68,7 @@
 /**
  * Returns all of the elements that resides in quad tree nodes which intersect the given quad
  *
- * @param quadOrigin the quad you want to test
+ * @param quad the quad you want to test
  * @return an NSArray of all the elements in all of the nodes that intersect the given quad
  *
  */
@@ -88,7 +88,7 @@
  * Removes the given NSObject from the given quadtree node
  * Note that this is not an exhaustive search and is faster than removeData:
  *
- * @param element the element to be removed
+ * @param data the data to be removed
  * @param node the node in which this data resides
  * @return returns YES if the data was removed, NO otherwise
  */
diff -ruN /tmp/64254-22290/GameplayKit.framework/Headers/GKRTree.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameplayKit.framework/Headers/GKRTree.h
--- /tmp/64254-22290/GameplayKit.framework/Headers/GKRTree.h	2019-06-05 16:03:10.000000000 -0700
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameplayKit.framework/Headers/GKRTree.h	2019-06-01 22:38:55.000000000 -0700
@@ -68,7 +68,7 @@
 /**
  * Queries all the elements that are in this RTree within the given bounding rect.
  *
- * @param min the min point (lower left) of the rect to query
+ * @param rectMin the min point (lower left) of the rect to query
  * @param rectMax the max point (upper right) of the rect to query
  *
  * @return an NSArray of all of the elements that fall within the query rect
diff -ruN /tmp/64254-22290/GameplayKit.framework/Headers/GKState.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameplayKit.framework/Headers/GKState.h
--- /tmp/64254-22290/GameplayKit.framework/Headers/GKState.h	2019-06-05 16:03:10.000000000 -0700
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameplayKit.framework/Headers/GKState.h	2019-06-01 22:38:55.000000000 -0700
@@ -61,7 +61,7 @@
 /**
  * Called by GKStateMachine when it is updated
  *
- * @param deltaTime the time, in seconds, since the last update
+ * @param seconds the time in seconds since the last update
  */
 - (void)updateWithDeltaTime:(NSTimeInterval)seconds;
 
diff -ruN /tmp/64254-22290/GameplayKit.framework/Headers/GameplayKitBase.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameplayKit.framework/Headers/GameplayKitBase.h
--- /tmp/64254-22290/GameplayKit.framework/Headers/GameplayKitBase.h	2019-06-05 16:03:10.000000000 -0700
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameplayKit.framework/Headers/GameplayKitBase.h	2019-06-01 22:38:55.000000000 -0700
@@ -19,6 +19,9 @@
 #define GK_EXPORT extern __attribute__((visibility ("default")))
 #endif
 
+//Visibility
+#define GK_DEFAULT __attribute__((visibility ("default")))
+
 //Availability
 #define GK_BASE_AVAILABILITY NS_CLASS_AVAILABLE(10_11, 9_0)
 #define GK_BASE_AVAILABILITY_2 NS_CLASS_AVAILABLE(10_12, 10_0)
diff -ruN /tmp/64254-22290/GameplayKit.framework/Headers/SceneKit+Additions.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameplayKit.framework/Headers/SceneKit+Additions.h
--- /tmp/64254-22290/GameplayKit.framework/Headers/SceneKit+Additions.h	2019-06-05 16:03:10.000000000 -0700
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameplayKit.framework/Headers/SceneKit+Additions.h	2019-06-01 22:38:55.000000000 -0700
@@ -23,7 +23,7 @@
  *
  * @see GKEntity
  */
-@property (nonatomic, weak) GKEntity *entity API_AVAILABLE(mac(10.13), ios(mac(10.13)));
+@property (nonatomic, weak) GKEntity *entity NS_AVAILABLE(10_13, 11_0);
 
 @end
 
diff -ruN /tmp/64254-22290/GameplayKit.framework/Headers/SpriteKit+Additions.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameplayKit.framework/Headers/SpriteKit+Additions.h
--- /tmp/64254-22290/GameplayKit.framework/Headers/SpriteKit+Additions.h	2019-06-05 16:03:10.000000000 -0700
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameplayKit.framework/Headers/SpriteKit+Additions.h	2019-06-01 22:38:55.000000000 -0700
@@ -46,7 +46,7 @@
  *
  * @see GKEntity
  */
-@property (nonatomic, weak) GKEntity *entity API_AVAILABLE(mac(10.12), ios(mac(10.12)));
+@property (nonatomic, weak) GKEntity *entity NS_AVAILABLE(10_12, 10_0);
 
 @end
 
@@ -90,7 +90,7 @@
  *
  * @param noiseMap the GKNoiseMap from which to create the texture.
  */
-+ (instancetype)textureWithNoiseMap:(GKNoiseMap *)noiseMap API_AVAILABLE(mac(10.12), ios(mac(10.12)));
++ (instancetype)textureWithNoiseMap:(GKNoiseMap *)noiseMap NS_AVAILABLE(10_12, 10_0);
 
 @end
 

```