#ARKit.framework
https://github.com/xamarin/xamarin-macios/pull/6460

``` diff
diff -ruN /tmp/92554-22398/ARKit.framework/Headers/ARCoachingOverlayView.h /Applications/Xcode11-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARCoachingOverlayView.h
--- /tmp/92554-22398/ARKit.framework/Headers/ARCoachingOverlayView.h	2019-07-02 15:15:06.000000000 -0400
+++ /Applications/Xcode11-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARCoachingOverlayView.h	2019-06-28 09:41:44.000000000 -0400
@@ -74,15 +74,27 @@
 /**
  Whether or not the view is currently active.
 
- @discussion Set this to transition to the activated or deactivated state. On activation the view will check the current session, and if
- relocalization is needed it will present a modified UI with relocalization coaching and a reset button.
-
  @see -[ARCoachingOverlayView setActive:animated:]
  */
 @property (nonatomic, assign, getter=isActive) BOOL active;
 
 /**
  Transition the view to either an activated or deactivated state
+
+ @discussion On activation the view will check the current session, and if relocalization is needed it will present a modified UI with
+ relocalization coaching and a reset button.
+
+ On deactivation the view will become hidden
+ @param active Whether the view should activate, or deactivate
+
+ @see -[ARCoachingOverlayView setActive:animated:]
+ @see -[ARCoachingOverlayViewDelegate coachingOverlayViewDidTriggerReset:]
+ */
+- (void)setActive:(BOOL)active
+API_DEPRECATED("Replace with setActive:animated:", ios(13.0, 13.0));
+
+/**
+ Transition the view to either an activated or deactivated state
  
  @discussion On activation the view will check the current session, and if relocalization is needed it will present a modified UI with
  relocalization coaching and a reset button.
diff -ruN /tmp/92554-22398/ARKit.framework/Headers/ARCollaborationData.h /Applications/Xcode11-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARCollaborationData.h
--- /tmp/92554-22398/ARKit.framework/Headers/ARCollaborationData.h	2019-07-02 15:15:06.000000000 -0400
+++ /Applications/Xcode11-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARCollaborationData.h	2019-06-28 09:41:43.000000000 -0400
@@ -11,27 +11,33 @@
 NS_ASSUME_NONNULL_BEGIN
 
 /**
+ A value describing the priority of the collaboration data.
+ */
+API_AVAILABLE(ios(13.0))
+typedef NS_ENUM(NSInteger, ARCollaborationDataPriority) {
+    
+    /// The data is important for establishing or continuing a collaborative session. For best results, use network transmission mechanisms that ensure delivery, such as MCSessionSendDataModeReliable.
+    ARCollaborationDataPriorityCritical,
+    
+    /// The data is time-sensitive but not important to collaborative session quality. Timely synchronization of this data between participants produces a smoother shared session, but the session can continue if the data is not received.
+    /// For best results, use network transmission mechanisms that prioritize speed over delivery guarantees, such as MCSessionSendDataModeUnreliable.
+    ARCollaborationDataPriorityOptional,
+} NS_SWIFT_NAME(ARCollaborationData.Priority);
+
+/**
  Object representing data for collaborative session.
  
  @discussion This data needs to be sent to each participants in the collaborative session.
  */
 API_AVAILABLE(ios(13.0))
 NS_SWIFT_NAME(ARSession.CollaborationData)
-@interface ARCollaborationData : NSObject
+@interface ARCollaborationData : NSObject <NSSecureCoding>
 
 /**
- Data representation of the object.
- @discussion The data representation should be sent to other participants in the collaborative session.
- */
-@property (nonatomic, readonly) NSData *data;
-
-/**
- Initialize from data representation.
- @discussion This data is recieved from other participants in the collaborative session.
- 
- @param data Data representation.
+ Network priority of the data.
+ @discussion The network implementation should respect this flag and choose the appropriate protocol.
  */
-- (instancetype)initWithData:(NSData *)data;
+@property (nonatomic, readonly) ARCollaborationDataPriority priority;
 
 /** Unavailable */
 - (instancetype)init NS_UNAVAILABLE;
diff -ruN /tmp/92554-22398/ARKit.framework/Headers/ARConfiguration.h /Applications/Xcode11-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARConfiguration.h
--- /tmp/92554-22398/ARKit.framework/Headers/ARConfiguration.h	2019-07-02 15:15:06.000000000 -0400
+++ /Applications/Xcode11-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARConfiguration.h	2019-06-28 09:41:43.000000000 -0400
@@ -142,19 +142,23 @@
 @property (nonatomic, assign) BOOL providesAudioData;
 
 /**
-The type of semantic understanding to provide with each frame.
+ The type of semantic understanding to provide with each frame.
 
-@discussion  Use `+[ARConfiguration supportsFrameSemantics:]` to check if an option is supported before setting. An exception is thrown if the
-option is not supported. Defaults to ARFrameSemanticNone.
-@see ARFrameSemantics
-@see +[ARConfiguration supportsFrameSemantics:]
+ @discussion Use the `supportsFrameSemantics` class method to check if the configuration type you intend to run supports the set of frame semantics. For example, when running a session with
+ a configuration of type ARWorldTrackingConfiguration one would need to use `+[ ARWorldTrackingConfiguration supportsFrameSemantics:]` to perform said check.
+ An exception is thrown if the option
+ is not supported. Defaults to ARFrameSemanticNone.
+ @see ARFrameSemantics
+ @see +[ARConfiguration supportsFrameSemantics:]
 */
 @property (nonatomic, assign) ARFrameSemantics frameSemantics API_AVAILABLE(ios(13.0));
 
 /**
  Determines whether the type of frame semantics is supported by the device and ARConfiguration class.
 
- @discussion Semantic frame understanding is not supported on all devices.
+ @discussion Semantic frame understanding is not supported on all devices. Use the `supportsFrameSemantics` class method to check if the configuration type you intend to run supports the
+ set of frame semantics. For example, when running a session with a configuration of type ARWorldTrackingConfiguration one would need to use
+ `+[ ARWorldTrackingConfiguration supportsFrameSemantics:]` to perform said check.
  @see ARFrameSemantics
 */
 + (BOOL)supportsFrameSemantics:(ARFrameSemantics)frameSemantics API_AVAILABLE(ios(13.0));
@@ -456,7 +460,7 @@
  Enables the estimation of a scale factor which may be used to correct the physical size of a skeleton in 3D.
  @discussion If set to true ARKit will attempt to use the computed camera positions in order to compute the scale by which the given physical size
  differs from the default one. The information about the estimated scale can be found as the property estimatedScaleFactor on the ARBodyAnchor.
- @note When set to true the transform of a returned ARBodyAnchor will use the estimated scale factor to correct the translation. Default value is YES.
+ @note When set to true the transform of a returned ARBodyAnchor will use the estimated scale factor to correct the translation. Default value is NO.
  */
 @property (nonatomic, assign) BOOL automaticSkeletonScaleEstimationEnabled;
 /**
diff -ruN /tmp/92554-22398/ARKit.framework/Headers/ARFaceAnchor.h /Applications/Xcode11-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARFaceAnchor.h
--- /tmp/92554-22398/ARKit.framework/Headers/ARFaceAnchor.h	2019-07-02 15:15:06.000000000 -0400
+++ /Applications/Xcode11-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARFaceAnchor.h	2019-06-28 09:39:29.000000000 -0400
@@ -13,6 +13,9 @@
 /**
  Blend shape locations of a face geometry.
  @discussion Each location defines an area of the face that can be displaced with a provided coefficient.
+ @note Blend shapes are computed based on the captured image. For example, if the detected person has a closed right eye, the eye on the left side of the captured image will appear closed and reported as
+ blend shape activation  by ARKit.
+ @see -[ARFrame capturedImage]
  */
 typedef NSString *ARBlendShapeLocation NS_STRING_ENUM NS_SWIFT_NAME(ARFaceAnchor.BlendShapeLocation) API_AVAILABLE(ios(11.0));
 FOUNDATION_EXTERN ARBlendShapeLocation const ARBlendShapeLocationBrowDownLeft           API_AVAILABLE(ios(11.0));
diff -ruN /tmp/92554-22398/ARKit.framework/Headers/ARFrame.h /Applications/Xcode11-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARFrame.h
--- /tmp/92554-22398/ARKit.framework/Headers/ARFrame.h	2019-07-02 15:15:06.000000000 -0400
+++ /Applications/Xcode11-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARFrame.h	2019-06-28 09:41:43.000000000 -0400
@@ -120,7 +120,7 @@
 /**
  A list of anchors in the scene.
  */
-@property (nonatomic, copy, readonly) NSArray<ARAnchor *> *anchors;
+@property (nonatomic, copy, readonly) NSArray<__kindof ARAnchor *> *anchors;
 
 /**
  A light estimate representing the light in the scene.
diff -ruN /tmp/92554-22398/ARKit.framework/Headers/ARMatteGenerator.h /Applications/Xcode11-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARMatteGenerator.h
--- /tmp/92554-22398/ARKit.framework/Headers/ARMatteGenerator.h	2019-07-02 15:15:05.000000000 -0400
+++ /Applications/Xcode11-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARMatteGenerator.h	2019-06-28 09:41:43.000000000 -0400
@@ -62,7 +62,7 @@
  @discussion The caller can use depth information when compositing a virtual object with the captured scene. This API returns the dilated linear depth to the caller. The reprojection of this depth to the caller's scene space is carried out externally.
  @param frame Current ARFrame containing camera image and estimated depth buffer. The caller is to ensure that a valid depth buffer is present.
  @param commandBuffer Metal command buffer for encoding depth dilation operations. The command buffer is committed by the caller externally.
- @return Dilated depth MTLTexture for the given ARFrame at the segmentation stencil resolution. The texture consists of a single channel and is of type float32.
+ @return Dilated depth MTLTexture for the given ARFrame at the segmentation stencil resolution. The texture consists of a single channel and is of type float16.
  */
 - (id <MTLTexture>)generateDilatedDepthFromFrame:(ARFrame*)frame commandBuffer:(id <MTLCommandBuffer>)commandBuffer;
 
diff -ruN /tmp/92554-22398/ARKit.framework/Headers/ARSession.h /Applications/Xcode11-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARSession.h
--- /tmp/92554-22398/ARKit.framework/Headers/ARSession.h	2019-07-02 15:15:06.000000000 -0400
+++ /Applications/Xcode11-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARSession.h	2019-06-28 09:39:30.000000000 -0400
@@ -34,7 +34,10 @@
     ARSessionRunOptionResetTracking           = (1 << 0),
     
     /** The session will remove existing anchors. */
-    ARSessionRunOptionRemoveExistingAnchors   = (1 << 1)
+    ARSessionRunOptionRemoveExistingAnchors   = (1 << 1),
+    
+    /** The session will stop currently active tracked raycasts. */
+    ARSessionRunOptionStopTrackedRaycasts   = (1 << 2)
 } NS_SWIFT_NAME(ARSession.RunOptions);
 
 /**
@@ -105,14 +108,14 @@
  @discussion The anchor will be added in the next frame update.
  @param anchor The anchor to add.
  */
-- (void)addAnchor:(ARAnchor *)anchor NS_SWIFT_NAME(add(anchor:));
+- (void)addAnchor:(__kindof ARAnchor *)anchor NS_SWIFT_NAME(add(anchor:));
 
 /**
  Removes an anchor from the session.
  @discussion The anchor will be removed from subsequent frame updates.
  @param anchor The anchor to remove.
  */
-- (void)removeAnchor:(ARAnchor *)anchor NS_SWIFT_NAME(remove(anchor:));
+- (void)removeAnchor:(__kindof ARAnchor *)anchor NS_SWIFT_NAME(remove(anchor:));
 
 /**
  Sets the world origin of the session to be at the position and orientation
@@ -295,7 +298,7 @@
  @param session The session being run.
  @param anchors An array of added anchors.
  */
-- (void)session:(ARSession *)session didAddAnchors:(NSArray<ARAnchor*>*)anchors;
+- (void)session:(ARSession *)session didAddAnchors:(NSArray<__kindof ARAnchor*>*)anchors;
 
 /**
  This is called when anchors are updated.
@@ -303,7 +306,7 @@
  @param session The session being run.
  @param anchors An array of updated anchors.
  */
-- (void)session:(ARSession *)session didUpdateAnchors:(NSArray<ARAnchor*>*)anchors;
+- (void)session:(ARSession *)session didUpdateAnchors:(NSArray<__kindof ARAnchor*>*)anchors;
 
 /**
  This is called when anchors are removed from the session.
@@ -311,7 +314,7 @@
  @param session The session being run.
  @param anchors An array of removed anchors.
  */
-- (void)session:(ARSession *)session didRemoveAnchors:(NSArray<ARAnchor*>*)anchors;
+- (void)session:(ARSession *)session didRemoveAnchors:(NSArray<__kindof ARAnchor*>*)anchors;
 
 @end
 
diff -ruN /tmp/92554-22398/ARKit.framework/Headers/ARSkeletonDefinition.h /Applications/Xcode11-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARSkeletonDefinition.h
--- /tmp/92554-22398/ARKit.framework/Headers/ARSkeletonDefinition.h	2019-07-02 15:15:07.000000000 -0400
+++ /Applications/Xcode11-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARSkeletonDefinition.h	2019-06-28 09:41:44.000000000 -0400
@@ -45,6 +45,11 @@
 @property (class, nonatomic, readonly) ARSkeletonDefinition *defaultBody2DSkeletonDefinition;
 
 /**
+ The number of joints.
+ */
+@property (nonatomic, readonly) NSUInteger jointCount;
+
+/**
  The joint names.
  */
 @property (nonatomic, readonly) NSArray<NSString *> *jointNames;
diff -ruN /tmp/92554-22398/ARKit.framework/Headers/ARWorldMap.h /Applications/Xcode11-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARWorldMap.h
--- /tmp/92554-22398/ARKit.framework/Headers/ARWorldMap.h	2019-07-02 15:15:06.000000000 -0400
+++ /Applications/Xcode11-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARWorldMap.h	2019-06-28 09:41:43.000000000 -0400
@@ -35,7 +35,7 @@
 /**
  A list of anchors in the map.
  */
-@property (nonatomic, copy) NSArray<ARAnchor *> *anchors;
+@property (nonatomic, copy) NSArray<__kindof ARAnchor *> *anchors;
 
 /**
  The feature points in the map.

```