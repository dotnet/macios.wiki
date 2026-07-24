#ARKit.framework
https://github.com/dotnet/macios/pull/26271

``` diff
diff -ruN /Applications/Xcode_27.0.0-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARCamera.h /Applications/Xcode_27.0.0-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARCamera.h
--- /Applications/Xcode_27.0.0-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARCamera.h	2026-06-28 00:26:18
+++ /Applications/Xcode_27.0.0-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARCamera.h	2026-07-11 06:56:55
@@ -111,9 +111,34 @@
 - (simd_float4x4)projectionMatrixForOrientation:(UIInterfaceOrientation)orientation
                                    viewportSize:(CGSize)viewportSize
                                           zNear:(CGFloat)zNear
-                                           zFar:(CGFloat)zFar;
+                                           zFar:(CGFloat)zFar
+    API_DEPRECATED("Use projectionMatrixForViewRotationAngle:viewportSize:zNear:zFar:", ios(11.0, 27.0));
 
 /**
+ Creates a projection matrix for the camera given rendering parameters.
+
+ The projection matrix returned provides an aspect fill for the provided viewport size and view angle.
+ If zFar is set to 0, an infinite projection matrix will be returned.
+
+ The view angle, in degrees, is the clockwise rotation needed to keep the camera image level with the horizon
+ (`0` LandscapeRight, `90` Portrait, `180` LandscapeLeft, `270` PortraitUpsideDown). Obtain it from
+ `ARSession.viewRotationAngle`.
+
+ - Parameters:
+   - viewRotationAngle: View rotation angle in degrees.
+   - viewportSize: Viewport size.
+   - zNear: Near depth limit.
+   - zFar: Far depth limit.
+
+ - Returns: The projection matrix for the given parameters.
+*/
+- (simd_float4x4)projectionMatrixForViewRotationAngle:(CGFloat)viewRotationAngle
+                                         viewportSize:(CGSize)viewportSize
+                                                zNear:(CGFloat)zNear
+                                                 zFar:(CGFloat)zFar NS_SWIFT_NAME(projectionMatrix(viewRotationAngle:viewportSize:zNear:zFar:))
+                                                          API_AVAILABLE(ios(27.0));
+
+/**
  Project a 3D point in world coordinate system into 2D viewport space.
 
  - Parameters:
@@ -123,9 +148,27 @@
 
  - Returns: 2D point in viewport coordinate system with origin at top-left.
 */
-- (CGPoint)projectPoint:(simd_float3)point orientation:(UIInterfaceOrientation)orientation viewportSize:(CGSize)viewportSize;
+- (CGPoint)projectPoint:(simd_float3)point
+            orientation:(UIInterfaceOrientation)orientation
+           viewportSize:(CGSize)viewportSize API_DEPRECATED("Use projectPoint:viewRotationAngle:viewportSize:", ios(11.0, 27.0));
 
 /**
+ Project a 3D point in world coordinate system into 2D viewport space.
+
+ The view angle, in degrees, is the clockwise rotation needed to keep the camera image level with the horizon
+ (`0` LandscapeRight, `90` Portrait, `180` LandscapeLeft, `270` PortraitUpsideDown). Obtain it from
+ `ARSession.viewRotationAngle`.
+
+ - Parameters:
+   - point: 3D point in world coordinate system.
+   - viewRotationAngle: View rotation angle in degrees.
+   - viewportSize: Viewport (or image) size.
+
+ - Returns: 2D point in viewport coordinate system with origin at top-left.
+*/
+- (CGPoint)projectPoint:(simd_float3)point viewRotationAngle:(CGFloat)viewRotationAngle viewportSize:(CGSize)viewportSize API_AVAILABLE(ios(27.0));
+
+/**
  Unproject a 2D point from the viewport onto a plane in 3D world coordinates.
 
  A 2D point in the viewport coordinate space can refer to any point along a line segment
@@ -141,9 +184,34 @@
 - (simd_float3)unprojectPoint:(CGPoint)point
        ontoPlaneWithTransform:(simd_float4x4)planeTransform
                   orientation:(UIInterfaceOrientation)orientation
-                 viewportSize:(CGSize)viewportSize API_AVAILABLE(ios(12.0))NS_REFINED_FOR_SWIFT;
+                 viewportSize:(CGSize)viewportSize
+    API_DEPRECATED("Use unprojectPoint:ontoPlaneWithTransform:viewRotationAngle:viewportSize:", ios(12.0, 27.0))NS_REFINED_FOR_SWIFT;
 
 /**
+ Unproject a 2D point from the viewport onto a plane in 3D world coordinates.
+
+ A 2D point in the viewport coordinate space can refer to any point along a line segment in the 3D coordinate space.
+ Unprojecting calculates the 3D position of the point along this line segment that intersects the provided plane.
+
+ The view angle, in degrees, is the clockwise rotation needed to keep the camera image level with the horizon
+ (`0` LandscapeRight, `90` Portrait, `180` LandscapeLeft, `270` PortraitUpsideDown). Obtain it from
+ `ARSession.viewRotationAngle`.
+
+ - Parameters:
+   - point: A point in the viewport coordinate system with origin at top-left.
+   - planeTransform: The transform used to define the coordinate system of the plane.
+     The coordinate system's positive Y axis is assumed to be the normal of the plane.
+   - viewRotationAngle: View rotation angle in degrees.
+   - viewportSize: The size of the viewport.
+
+ - Returns: 3D position in world coordinates or `NAN` values if unprojection is not possible.
+*/
+- (simd_float3)unprojectPoint:(CGPoint)point
+       ontoPlaneWithTransform:(simd_float4x4)planeTransform
+            viewRotationAngle:(CGFloat)viewRotationAngle
+                 viewportSize:(CGSize)viewportSize API_AVAILABLE(ios(27.0))NS_REFINED_FOR_SWIFT;
+
+/**
  Returns the view matrix for the camera with a given interface orientation.
 
  The view matrix can be used to transform geometry from world space into camera space for a given orientation.
@@ -152,7 +220,22 @@
 
  - Returns: The view matrix for the given orientation.
 */
-- (simd_float4x4)viewMatrixForOrientation:(UIInterfaceOrientation)orientation;
+- (simd_float4x4)viewMatrixForOrientation:(UIInterfaceOrientation)orientation API_DEPRECATED("Use viewMatrixForViewRotationAngle:", ios(11.0, 27.0));
+
+/**
+ Returns the view matrix for the camera with a given view angle.
+
+ The view matrix can be used to transform geometry from world space into camera space for a given view angle.
+
+ The view angle, in degrees, is the clockwise rotation needed to keep the camera image level with the horizon
+ (`0` LandscapeRight, `90` Portrait, `180` LandscapeLeft, `270` PortraitUpsideDown). Obtain it from
+ `ARSession.viewRotationAngle`.
+
+ - Parameter viewRotationAngle: The view rotation angle, in degrees, that will be used to render the camera's view.
+
+ - Returns: The view matrix for the given view angle.
+*/
+- (simd_float4x4)viewMatrixForViewRotationAngle:(CGFloat)viewRotationAngle NS_SWIFT_NAME(viewMatrix(viewRotationAngle:)) API_AVAILABLE(ios(27.0));
 
 
 /**
diff -ruN /Applications/Xcode_27.0.0-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARConfiguration.h /Applications/Xcode_27.0.0-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARConfiguration.h
--- /Applications/Xcode_27.0.0-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARConfiguration.h	2026-06-28 00:26:18
+++ /Applications/Xcode_27.0.0-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARConfiguration.h	2026-07-11 06:56:54
@@ -325,16 +325,30 @@
 /**
  Objects to detect in the scene.
 
- If set, the session will attempt to detect the specified objects. When an object is detected an `ARObjectAnchor` will be added to the
- session.
+ The system keeps the object's pose stable in world space, consuming less power. Virtual content stays aligned with the
+ object as long as it doesn't move; if the object moves, the system may delay the pose update. When an object is
+ detected, an `ARObjectAnchor` is added to the session.
+
+ Use this property for objects that are mostly stationary. For moving or handheld objects that need precise, per-frame
+ updates, use `trackingObjects` instead.
+
+ - Note: Supports both the `.arobject` format (introduced in iOS 12) and the `.referenceobject` format (introduced in
+ iOS 27). A single session can't use both formats.
 */
 @property (nonatomic, copy) NSSet<ARReferenceObject *> *detectionObjects API_AVAILABLE(ios(12.0));
 
 /**
  Objects to track in the scene.
 
- If set, the session will attempt to track the specified objects. When an object is detected an `ARObjectAnchor` will be added to the
- session.
+ The system tracks the object at the full frame rate of the selected `videoFormat`. When an object is tracked, an
+ `ARObjectAnchor` is added to the session.
+
+ Use this property for moving or handheld objects that require precise, per-frame pose updates. High frame-rate tracking
+ significantly increases power consumption and processing load. For mostly stationary objects, use `detectionObjects`
+ instead.
+
+ - Note: Only the `.referenceobject` format (introduced in iOS 27) is supported; the older `.arobject` format works only
+ with `detectionObjects`. A single session can't use both formats.
 */
 @property (nonatomic, copy) NSSet<ARReferenceObject *> *trackingObjects API_AVAILABLE(ios(27.0));
 
@@ -806,16 +820,30 @@
 /**
  Objects to detect in the scene.
 
- If set, the session will attempt to detect the specified objects. When an object is detected an `ARObjectAnchor` will be added to the
- session.
+ The system keeps the object's pose stable in world space, consuming less power. Virtual content stays aligned with the
+ object as long as it doesn't move; if the object moves, the system may delay the pose update. When an object is
+ detected, an `ARObjectAnchor` is added to the session.
+
+ Use this property for objects that are mostly stationary. For moving or handheld objects that need precise, per-frame
+ updates, use `trackingObjects` instead.
+
+ - Note: Supports both the `.arobject` format (introduced in iOS 12) and the `.referenceobject` format (introduced in
+ iOS 27). A single session can't use both formats.
 */
 @property (nonatomic, copy) NSSet<ARReferenceObject *> *detectionObjects;
 
 /**
  Objects to track in the scene.
 
- If set, the session will attempt to track the specified objects. When an object is detected an `ARObjectAnchor` will be added to the
- session.
+ The system tracks the object at the full frame rate of the selected `videoFormat`. When an object is tracked, an
+ `ARObjectAnchor` is added to the session.
+
+ Use this property for moving or handheld objects that require precise, per-frame pose updates. High frame-rate tracking
+ significantly increases power consumption and processing load. For mostly stationary objects, use `detectionObjects`
+ instead.
+
+ - Note: Only the `.referenceobject` format (introduced in iOS 27) is supported; the older `.arobject` format works only
+ with `detectionObjects`. A single session can't use both formats.
 */
 @property (nonatomic, copy) NSSet<ARReferenceObject *> *trackingObjects API_AVAILABLE(ios(27.0));
 
diff -ruN /Applications/Xcode_27.0.0-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARError.h /Applications/Xcode_27.0.0-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARError.h
--- /Applications/Xcode_27.0.0-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARError.h	2026-06-28 00:26:19
+++ /Applications/Xcode_27.0.0-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARError.h	2026-07-11 06:56:55
@@ -54,7 +54,10 @@
     /** Invalid reference image */
     ARErrorCodeInvalidReferenceImage API_AVAILABLE(ios(11.3)) = 300,
 
-    /** Invalid reference object. */
+    /** Invalid reference object. Occurs when the framework can't load a reference object,
+     when the reference object's format doesn't support a requested operation, or when a
+     configuration mixes legacy `.arobject` and `.referenceobject` reference objects in
+     the same session. Inspect `userInfo` for the specific reason. */
     ARErrorCodeInvalidReferenceObject API_AVAILABLE(ios(12.0)) = 301,
 
     /** Invalid world map. */
diff -ruN /Applications/Xcode_27.0.0-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARFrame.h /Applications/Xcode_27.0.0-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARFrame.h
--- /Applications/Xcode_27.0.0-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARFrame.h	2026-06-28 00:26:18
+++ /Applications/Xcode_27.0.0-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARFrame.h	2026-07-11 06:56:54
@@ -270,7 +270,30 @@
 
  - Returns: The display transform matrix.
 */
-- (CGAffineTransform)displayTransformForOrientation:(UIInterfaceOrientation)orientation viewportSize:(CGSize)viewportSize;
+- (CGAffineTransform)displayTransformForOrientation:(UIInterfaceOrientation)orientation
+                                       viewportSize:(CGSize)viewportSize
+    API_DEPRECATED("Use displayTransformForViewRotationAngle:viewportSize:", ios(11.0, 27.0));
+
+/**
+ Returns a display transform for the provided viewport size and view angle.
+
+ The display transform can be used to convert normalized points in the image-space coordinate system
+ of the captured image to normalized points in the view's coordinate space. The transform provides the correct rotation
+ and aspect-fill for presenting the captured image in the given view angle and size.
+
+ The view angle, in degrees, is the clockwise rotation needed to keep the camera image level with the horizon
+ (`0` LandscapeRight, `90` Portrait, `180` LandscapeLeft, `270` PortraitUpsideDown). Obtain it from
+ `ARSession.viewRotationAngle`.
+
+ - Parameters:
+   - viewRotationAngle: The view rotation angle, in degrees, of the viewport.
+   - viewportSize: The size of the viewport.
+
+ - Returns: The display transform matrix.
+*/
+- (CGAffineTransform)displayTransformForViewRotationAngle:(CGFloat)viewRotationAngle
+                                             viewportSize:(CGSize)viewportSize NS_SWIFT_NAME(displayTransform(viewRotationAngle:viewportSize:))
+                                                              API_AVAILABLE(ios(27.0));
 
 
 /**
diff -ruN /Applications/Xcode_27.0.0-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARObjectAnchor.h /Applications/Xcode_27.0.0-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARObjectAnchor.h
--- /Applications/Xcode_27.0.0-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARObjectAnchor.h	2026-06-28 00:26:19
+++ /Applications/Xcode_27.0.0-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARObjectAnchor.h	2026-07-11 06:56:55
@@ -15,7 +15,27 @@
 @class ARReferenceObject;
 
 /**
- An anchor representing an object in the world.
+ An anchor for a real-world 3D object that ARKit detects in the physical environment.
+
+ When you run a world-tracking AR session and specify ``ARReferenceObject`` objects
+ for the session configuration's ``ARWorldTrackingConfiguration/detectionObjects`` or ``ARWorldTrackingConfiguration/trackingObjects`` property,
+ ARKit searches for those objects in the real-world environment. When the session
+ recognizes an object, it automatically adds to its list of anchors an
+ ``ARObjectAnchor`` for each match.
+
+ For objects loaded from a `.referenceobject` file, use ``ARTrackable/isTracked``
+ to determine whether ARKit is currently tracking the object. ARKit keeps the
+ anchor in the session even when tracking is temporarily lost, so check
+ ``ARTrackable/isTracked`` before relying on the anchor's transform. For objects
+ loaded from the older `.arobject` format, ``ARTrackable/isTracked`` always
+ returns `true` and doesn't reflect tracking state.
+
+ To place virtual 3D content that matches the position or size of the detected
+ object, use the anchor's inherited ``ARAnchor/transform`` property together with the
+ ``ARReferenceObject/center`` and ``ARReferenceObject/extent`` of the anchor's
+ ``ARObjectAnchor/referenceObject``. Starting in iOS 27, you can also
+ render the trained model directly: if the reference object's ``ARReferenceObject/usdzFile``
+ URL is non-nil, load that USDZ file and overlay it on the real object.
  */
 API_AVAILABLE(ios(12.0))
 NS_SWIFT_SENDABLE
diff -ruN /Applications/Xcode_27.0.0-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARReferenceObject.h /Applications/Xcode_27.0.0-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARReferenceObject.h
--- /Applications/Xcode_27.0.0-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARReferenceObject.h	2026-06-28 00:26:19
+++ /Applications/Xcode_27.0.0-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARReferenceObject.h	2026-07-11 06:56:55
@@ -23,7 +23,29 @@
 @class ARPointCloud;
 
 /**
- A reference object to track in the scene.
+ A 3D object that ARKit can detect or track in the scene.
+
+ Train a reference object in the Create ML app to produce a `.referenceobject`
+ file. Load the file from a local file URL with
+ ``ARReferenceObject/init(archiveURL:)``, then assign the resulting reference
+ object to either ``ARWorldTrackingConfiguration/detectionObjects`` or
+ ``ARWorldTrackingConfiguration/trackingObjects`` on your
+ ``ARWorldTrackingConfiguration``, depending on whether the object moves in the
+ scene:
+
+ - Use ``ARWorldTrackingConfiguration/detectionObjects`` for objects that are
+ mostly stationary. The system holds the pose stable in world space, consuming less power.
+ - Use ``ARWorldTrackingConfiguration/trackingObjects`` for moving or handheld
+ objects when you need precise pose updates. The system tracks the object at the full
+ frame rate of the selected ``ARConfiguration/videoFormat``.
+
+ ARKit on iOS supports the `.referenceobject` format starting in iOS 27. If you
+ already have `.referenceobject` files from a visionOS app, you can use them in
+ your iOS app without retraining.
+
+ - Note: ARKit also continues to load the older `.arobject` format (introduced in iOS 12).
+ Those files work only with ``ARWorldTrackingConfiguration/detectionObjects``. A single
+ session can't mix the two formats.
  */
 API_AVAILABLE(ios(12.0))
 NS_SWIFT_SENDABLE
@@ -62,6 +84,8 @@
 
 /**
  The feature points of the object.
+
+ For reference objects loaded from a `.referenceobject` file, this property returns an empty point cloud.
  */
 @property (nonatomic, strong, readonly) ARPointCloud *rawFeaturePoints API_DEPRECATED("Only supported for legacy reference objects.", ios(12.0, 27.0))
     ;
@@ -88,7 +112,7 @@
  Initializes a new reference object with the contents of an archive at the specified URL.
 
  - Parameters:
-   - url: The `URL` from which to read data (.arobject archive).
+   - url: The local file `URL` from which to read data (`.arobject` or `.referenceobject` archive).
    - error: The error to populate if the object could not be initialized.
 
  - Returns: An initialized reference object.
@@ -101,6 +125,8 @@
  The `URL` path should use `ARReferenceObjectArchiveExtension` (.arobject) for the file extension.
  If serialization across devices is desired, NSKeyedArchiver should be used instead.
 
+ You can't export reference objects loaded from a `.referenceobject` file.
+
  - Parameters:
    - url: The `URL` at which to write the exported object.
    - previewImage: An optional preview image to include in the archive.
@@ -118,6 +144,8 @@
  This can be used to change the reference object's origin with respect to the physical object. Providing
  a transform local to the current object's coordinate space will return an object with the transform's position and orientation as the origin.
 
+ For reference objects loaded from a `.referenceobject` file, this method returns the same reference object unchanged.
+
  - Parameter transform: The rotation and translation to apply to the object's origin.
 
  - Returns: A reference object with updated origin.
@@ -130,6 +158,8 @@
 
  This can be used to combine multiple scans of the same object for detection in different conditions. The object being merged
  must share similar feature points for the merge to succeed.
+
+ You can't merge reference objects loaded from a `.referenceobject` file.
 
  - Parameters:
    - object: The reference object to align and merge.
diff -ruN /Applications/Xcode_27.0.0-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARSession.h /Applications/Xcode_27.0.0-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARSession.h
--- /Applications/Xcode_27.0.0-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARSession.h	2026-06-28 00:26:19
+++ /Applications/Xcode_27.0.0-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARSession.h	2026-07-11 06:56:55
@@ -23,6 +23,7 @@
 @class ARRaycastQuery;
 @class ARRaycastResult;
 @class ARTrackedRaycast;
+@class CALayer;
 
 @protocol ARSessionDelegate;
 
@@ -262,6 +263,24 @@
                                           completion:(void (^)(ARFrame *_Nullable frame, NSError *_Nullable error))completion API_AVAILABLE(ios(26.0))
                                                          API_UNAVAILABLE(visionos);
 
+/**
+ The layer that displays the `ARFrame`, required before `viewRotationAngle` becomes available.
+
+ Assign the layer that presents the camera image. Renderers such as `ARSCNView`, `ARSKView`, `ARView`, and
+ `RealityView` set this for you.
+ */
+@property (nonatomic, weak, nullable) CALayer *viewLayer API_AVAILABLE(ios(27.0));
+
+/**
+ The angle, in degrees, to rotate a view by so the `ARFrame` it displays stays level with the horizon as the device
+ rotates.
+
+ Updates in step with the system UI rotation. The value is normalized to `[0, 360)` (`0` at LandscapeRight, `90` at
+ Portrait, `180` at LandscapeLeft, `270` at PortraitUpsideDown), or `NaN` until the angle is available (`viewLayer` is
+ set and on screen).
+ */
+@property (atomic, readonly) CGFloat viewRotationAngle API_AVAILABLE(ios(27.0)) NS_REFINED_FOR_SWIFT;
+
 @end
 
 #pragma mark - ARSessionObserver
@@ -364,6 +383,19 @@
    - geoTrackingStatus: Latest geo tracking status.
 */
 - (void)session:(ARSession *)session didChangeGeoTrackingStatus:(ARGeoTrackingStatus *)geoTrackingStatus API_AVAILABLE(ios(14.0));
+
+/**
+ This is called when the view rotation angle changes.
+
+ ARKit calls this method when a new angle becomes available, in step with the system UI rotation. Implement it to
+ rotate a view by the given angle so the `ARFrame` it displays stays level with the horizon as the device rotates.
+
+ - Parameters:
+   - session: The session that provides the angle.
+   - viewRotationAngle: The angle, in degrees, normalized to `[0, 360)` (`0` at LandscapeRight, `90` at Portrait,
+     `180` at LandscapeLeft, and `270` at PortraitUpsideDown).
+ */
+- (void)session:(ARSession *)session didChangeViewRotationAngle:(CGFloat)viewRotationAngle API_AVAILABLE(ios(27.0));
 
 @end
 

```