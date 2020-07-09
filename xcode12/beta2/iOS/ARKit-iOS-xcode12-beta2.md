#ARKit.framework
https://github.com/xamarin/xamarin-macios/pull/9050

``` diff
diff -ruN /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARGeoAnchor.h /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARGeoAnchor.h
--- /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARGeoAnchor.h	2020-06-18 10:43:35.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARGeoAnchor.h	2020-07-01 15:14:26.000000000 -0400
@@ -61,7 +61,7 @@
  @discussion ARKit will query the ground level altitude during runtime, and populate the altitude as soon as that information becomes available.
  @param coordinate Coordinates.
  */
-- (instancetype)initWithCoordinate:(CLLocationCoordinate2D)coordinate;
+- (instancetype)initWithCoordinate:(CLLocationCoordinate2D)coordinate NS_REFINED_FOR_SWIFT;
 
 /**
  Initializes a new ARGeoAnchor with the given coordinates and altitude.
@@ -69,7 +69,7 @@
  @param coordinate Coordinates.
  @param altitude Altitude in meters.
  */
-- (instancetype)initWithCoordinate:(CLLocationCoordinate2D)coordinate altitude:(CLLocationDistance)altitude;
+- (instancetype)initWithCoordinate:(CLLocationCoordinate2D)coordinate altitude:(CLLocationDistance)altitude NS_REFINED_FOR_SWIFT;
 
 /**
  Initializes a new named ARGeoAnchor with the given coordinates.
@@ -78,7 +78,7 @@
  @param name Name of the anchor.
  @param coordinate Coordinates.
  */
-- (instancetype)initWithName:(NSString *)name coordinate:(CLLocationCoordinate2D)coordinate;
+- (instancetype)initWithName:(NSString *)name coordinate:(CLLocationCoordinate2D)coordinate NS_REFINED_FOR_SWIFT;
 
 /**
  Initializes a new named ARGeoAnchor with the given coordinates and altitude.
@@ -87,7 +87,7 @@
  @param coordinate Coordinates.
  @param altitude Altitude in meters.
  */
-- (instancetype)initWithName:(NSString *)name coordinate:(CLLocationCoordinate2D)coordinate altitude:(CLLocationDistance)altitude;
+- (instancetype)initWithName:(NSString *)name coordinate:(CLLocationCoordinate2D)coordinate altitude:(CLLocationDistance)altitude NS_REFINED_FOR_SWIFT;
 
 /** Unavailable */
 - (instancetype)initWithTransform:(simd_float4x4)transform NS_UNAVAILABLE;
diff -ruN /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARGeoTrackingTypes.h /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARGeoTrackingTypes.h
--- /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARGeoTrackingTypes.h	2020-06-18 10:43:35.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARGeoTrackingTypes.h	2020-07-01 15:14:26.000000000 -0400
@@ -66,6 +66,9 @@
     /** Waiting for a location point that meets accuracy threshold before starting geo tracking. */
     ARGeoTrackingStateReasonWaitingForLocation,
 
+    /** Waiting for availability check on first location point to complete. */
+    ARGeoTrackingStateReasonWaitingForAvailabilityCheck,
+
     /** Geo tracking data hasn't been downloaded yet. */
     ARGeoTrackingStateReasonGeoDataNotLoaded,
 
diff -ruN /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARSkeletonDefinition.h /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARSkeletonDefinition.h
--- /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARSkeletonDefinition.h	2020-06-06 11:08:15.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/ARKit.framework/Headers/ARSkeletonDefinition.h	2020-07-01 15:14:26.000000000 -0400
@@ -19,17 +19,6 @@
 FOUNDATION_EXTERN ARSkeletonJointName const ARSkeletonJointNameRightFoot                       API_AVAILABLE(ios(13.0));
 FOUNDATION_EXTERN ARSkeletonJointName const ARSkeletonJointNameLeftShoulder                    API_AVAILABLE(ios(13.0));
 FOUNDATION_EXTERN ARSkeletonJointName const ARSkeletonJointNameRightShoulder                   API_AVAILABLE(ios(13.0));
-FOUNDATION_EXTERN ARSkeletonJointName const ARSkeletonJointNameNeck                            API_AVAILABLE(ios(14.0));
-FOUNDATION_EXTERN ARSkeletonJointName const ARSkeletonJointNameLeftForearm                     API_AVAILABLE(ios(14.0));
-FOUNDATION_EXTERN ARSkeletonJointName const ARSkeletonJointNameRightForearm                    API_AVAILABLE(ios(14.0));
-FOUNDATION_EXTERN ARSkeletonJointName const ARSkeletonJointNameLeftUpLeg                       API_AVAILABLE(ios(14.0));
-FOUNDATION_EXTERN ARSkeletonJointName const ARSkeletonJointNameRightUpLeg                      API_AVAILABLE(ios(14.0));
-FOUNDATION_EXTERN ARSkeletonJointName const ARSkeletonJointNameLeftLeg                         API_AVAILABLE(ios(14.0));
-FOUNDATION_EXTERN ARSkeletonJointName const ARSkeletonJointNameRightLeg                        API_AVAILABLE(ios(14.0));
-FOUNDATION_EXTERN ARSkeletonJointName const ARSkeletonJointNameLeftEye                         API_AVAILABLE(ios(14.0));
-FOUNDATION_EXTERN ARSkeletonJointName const ARSkeletonJointNameRightEye                        API_AVAILABLE(ios(14.0));
-FOUNDATION_EXTERN ARSkeletonJointName const ARSkeletonJointNameLeftEar                         API_AVAILABLE(ios(14.0));
-FOUNDATION_EXTERN ARSkeletonJointName const ARSkeletonJointNameRightEar                        API_AVAILABLE(ios(14.0));
 
 
 @class ARSkeleton2D;

```