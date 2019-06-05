#MapKit.framework

``` diff
diff -ruN /tmp/64254-22290/MapKit.framework/Headers/MKAnnotation.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKAnnotation.h
--- /tmp/64254-22290/MapKit.framework/Headers/MKAnnotation.h	2019-06-05 16:03:08.000000000 -0700
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKAnnotation.h	2019-06-01 22:37:52.000000000 -0700
@@ -24,7 +24,7 @@
 @property (nonatomic, readonly, copy, nullable) NSString *subtitle;
 
 // Called as a result of dragging an annotation view.
-- (void)setCoordinate:(CLLocationCoordinate2D)newCoordinate API_AVAILABLE(mac(10.9), ios(mac(10.9)));
+- (void)setCoordinate:(CLLocationCoordinate2D)newCoordinate NS_AVAILABLE(10_9, 4_0);
 
 @end
 
diff -ruN /tmp/64254-22290/MapKit.framework/Headers/MKAnnotationView.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKAnnotationView.h
--- /tmp/64254-22290/MapKit.framework/Headers/MKAnnotationView.h	2019-06-05 16:03:08.000000000 -0700
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKAnnotationView.h	2019-06-01 13:39:42.000000000 -0700
@@ -26,22 +26,22 @@
     MKAnnotationViewDragStateDragging,      // View is dragging ("lift" animations are complete)
     MKAnnotationViewDragStateCanceling,     // View was not dragged and should return to its starting position (e.g. pin drop)
     MKAnnotationViewDragStateEnding         // View was dragged, new coordinate is set and view should return to resting position (e.g. pin drop)
-} NS_ENUM_AVAILABLE(10_9, 4_0) __TVOS_PROHIBITED __WATCHOS_PROHIBITED;
+} NS_ENUM_AVAILABLE(10_9, 4_0) API_UNAVAILABLE(tvos, watchos);
 
-typedef float MKFeatureDisplayPriority NS_TYPED_EXTENSIBLE_ENUM API_AVAILABLE(mac(10.13), ios(mac(10.13))) __TVOS_AVAILABLE(11_0) __WATCHOS_PROHIBITED;
-static const MKFeatureDisplayPriority MKFeatureDisplayPriorityRequired API_AVAILABLE(mac(10.13), ios(mac(10.13))) __TVOS_AVAILABLE(11_0) __WATCHOS_PROHIBITED = 1000;
-static const MKFeatureDisplayPriority MKFeatureDisplayPriorityDefaultHigh API_AVAILABLE(mac(10.13), ios(mac(10.13))) __TVOS_AVAILABLE(11_0) __WATCHOS_PROHIBITED = 750;
-static const MKFeatureDisplayPriority MKFeatureDisplayPriorityDefaultLow API_AVAILABLE(mac(10.13), ios(mac(10.13))) __TVOS_AVAILABLE(11_0) __WATCHOS_PROHIBITED = 250;
+typedef float MKFeatureDisplayPriority NS_TYPED_EXTENSIBLE_ENUM NS_AVAILABLE(10_13, 11_0) __TVOS_AVAILABLE(11_0) API_UNAVAILABLE(watchos);
+static const MKFeatureDisplayPriority MKFeatureDisplayPriorityRequired NS_AVAILABLE(10_13, 11_0) __TVOS_AVAILABLE(11_0) API_UNAVAILABLE(watchos) = 1000;
+static const MKFeatureDisplayPriority MKFeatureDisplayPriorityDefaultHigh NS_AVAILABLE(10_13, 11_0) __TVOS_AVAILABLE(11_0) API_UNAVAILABLE(watchos) = 750;
+static const MKFeatureDisplayPriority MKFeatureDisplayPriorityDefaultLow NS_AVAILABLE(10_13, 11_0) __TVOS_AVAILABLE(11_0) API_UNAVAILABLE(watchos) = 250;
 
 typedef NS_ENUM(NSInteger, MKAnnotationViewCollisionMode) {
     MKAnnotationViewCollisionModeRectangle,
     MKAnnotationViewCollisionModeCircle
-} API_AVAILABLE(mac(10.13), ios(mac(10.13))) __TVOS_AVAILABLE(11_0) __WATCHOS_PROHIBITED;
+} NS_AVAILABLE(10_13, 11_0) __TVOS_AVAILABLE(11_0) API_UNAVAILABLE(watchos);
 
 @protocol MKAnnotation;
 
 #if TARGET_OS_IPHONE
-NS_CLASS_AVAILABLE(NA, 3_0) __TVOS_AVAILABLE(9_2) __WATCHOS_PROHIBITED
+NS_CLASS_AVAILABLE(NA, 3_0) __TVOS_AVAILABLE(9_2) API_UNAVAILABLE(watchos)
 @interface MKAnnotationView : UIView
 #else
 NS_CLASS_AVAILABLE(10_9, NA)
@@ -56,7 +56,7 @@
 // Classes that override must call super.
 - (void)prepareForReuse;
 
-- (void)prepareForDisplay NS_REQUIRES_SUPER API_AVAILABLE(mac(10.13), ios(mac(10.13))) __TVOS_AVAILABLE(11_0);
+- (void)prepareForDisplay NS_REQUIRES_SUPER NS_AVAILABLE(10_13, 11_0) __TVOS_AVAILABLE(11_0);
 
 @property (nonatomic, strong, nullable) id <MKAnnotation> annotation;
 
@@ -111,33 +111,33 @@
 
 // The detail accessory view to be used in the standard callout.
 #if TARGET_OS_IPHONE
-@property (nonatomic, strong, nullable) UIView *detailCalloutAccessoryView API_AVAILABLE(mac(10.11), ios(mac(10.11)));
+@property (nonatomic, strong, nullable) UIView *detailCalloutAccessoryView NS_AVAILABLE(10_11, 9_0);
 #else
-@property (nonatomic, strong, nullable) NSView *detailCalloutAccessoryView API_AVAILABLE(mac(10.11), ios(mac(10.11)));
+@property (nonatomic, strong, nullable) NSView *detailCalloutAccessoryView NS_AVAILABLE(10_11, 9_0);
 #endif
 
 // If YES and the underlying id<MKAnnotation> responds to setCoordinate:, 
 // the user will be able to drag this annotation view around the map.
-@property (nonatomic, getter=isDraggable) BOOL draggable API_AVAILABLE(mac(10.9), ios(mac(10.9))) __TVOS_PROHIBITED;
+@property (nonatomic, getter=isDraggable) BOOL draggable NS_AVAILABLE(10_9, 4_0) API_UNAVAILABLE(tvos);
 
 // Automatically set to MKAnnotationViewDragStateStarting, Canceling, and Ending when necessary.
 // Implementer is responsible for transitioning to Dragging and None states as appropriate.
-@property (nonatomic) MKAnnotationViewDragState dragState API_AVAILABLE(mac(10.9), ios(mac(10.9))) __TVOS_PROHIBITED;
+@property (nonatomic) MKAnnotationViewDragState dragState NS_AVAILABLE(10_9, 4_0) API_UNAVAILABLE(tvos);
 
 // Developers targeting iOS 4.2 and after must use setDragState:animated: instead of setDragState:.
-- (void)setDragState:(MKAnnotationViewDragState)newDragState animated:(BOOL)animated API_AVAILABLE(mac(10.9), ios(mac(10.9))) __TVOS_PROHIBITED;
+- (void)setDragState:(MKAnnotationViewDragState)newDragState animated:(BOOL)animated NS_AVAILABLE(10_9, 4_2) API_UNAVAILABLE(tvos);
 
 // Annotation views with equal non-nil identifiers can cluster together.
-@property (nonatomic, copy, nullable) NSString *clusteringIdentifier  API_AVAILABLE(mac(10.13), ios(mac(10.13))) __TVOS_AVAILABLE(11_0);
+@property (nonatomic, copy, nullable) NSString *clusteringIdentifier  NS_AVAILABLE(10_13, 11_0) __TVOS_AVAILABLE(11_0);
 
 // If non-nil this is the annotation view this view is clustered into.
-@property (nonatomic, weak, readonly, nullable) MKAnnotationView *clusterAnnotationView API_AVAILABLE(mac(10.13), ios(mac(10.13))) __TVOS_AVAILABLE(11_0);
+@property (nonatomic, weak, readonly, nullable) MKAnnotationView *clusterAnnotationView NS_AVAILABLE(10_13, 11_0) __TVOS_AVAILABLE(11_0);
 
 // Default is MKFeatureDisplayPriorityRequired, other values opts into collision occlusion by priority.
-@property (nonatomic) MKFeatureDisplayPriority displayPriority API_AVAILABLE(mac(10.13), ios(mac(10.13))) __TVOS_AVAILABLE(11_0);
+@property (nonatomic) MKFeatureDisplayPriority displayPriority NS_AVAILABLE(10_13, 11_0) __TVOS_AVAILABLE(11_0);
 
 // Default collision mode is rectangle.
-@property (nonatomic) MKAnnotationViewCollisionMode collisionMode API_AVAILABLE(mac(10.13), ios(mac(10.13))) __TVOS_AVAILABLE(11_0);
+@property (nonatomic) MKAnnotationViewCollisionMode collisionMode NS_AVAILABLE(10_13, 11_0) __TVOS_AVAILABLE(11_0);
 
 @end
 
diff -ruN /tmp/64254-22290/MapKit.framework/Headers/MKCircle.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKCircle.h
--- /tmp/64254-22290/MapKit.framework/Headers/MKCircle.h	2019-06-05 16:03:08.000000000 -0700
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKCircle.h	2019-06-01 22:37:54.000000000 -0700
@@ -12,7 +12,7 @@
 
 NS_ASSUME_NONNULL_BEGIN
 
-NS_CLASS_AVAILABLE(10_9, 4_0) __TVOS_AVAILABLE(9_2) __WATCHOS_PROHIBITED
+NS_CLASS_AVAILABLE(10_9, 4_0) __TVOS_AVAILABLE(9_2) API_UNAVAILABLE(watchos)
 @interface MKCircle : MKShape <MKOverlay>
 
 + (instancetype)circleWithCenterCoordinate:(CLLocationCoordinate2D)coord
diff -ruN /tmp/64254-22290/MapKit.framework/Headers/MKCircleRenderer.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKCircleRenderer.h
--- /tmp/64254-22290/MapKit.framework/Headers/MKCircleRenderer.h	2019-06-05 16:03:07.000000000 -0700
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKCircleRenderer.h	2019-06-01 22:37:54.000000000 -0700
@@ -10,7 +10,7 @@
 
 NS_ASSUME_NONNULL_BEGIN
 
-NS_CLASS_AVAILABLE(10_9, 7_0) __TVOS_AVAILABLE(9_2) __WATCHOS_PROHIBITED
+NS_CLASS_AVAILABLE(10_9, 7_0) __TVOS_AVAILABLE(9_2) API_UNAVAILABLE(watchos)
 @interface MKCircleRenderer : MKOverlayPathRenderer
 
 - (instancetype)initWithCircle:(MKCircle *)circle;
diff -ruN /tmp/64254-22290/MapKit.framework/Headers/MKCircleView.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKCircleView.h
--- /tmp/64254-22290/MapKit.framework/Headers/MKCircleView.h	2019-06-05 16:03:08.000000000 -0700
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKCircleView.h	2019-06-01 22:37:55.000000000 -0700
@@ -14,7 +14,7 @@
 #import <MapKit/MKOverlayPathView.h>
 
 // Prefer MKCircleRenderer
-NS_CLASS_AVAILABLE(NA, 4_0) __TVOS_PROHIBITED __WATCHOS_PROHIBITED
+API_DEPRECATED_WITH_REPLACEMENT("MKCircleRenderer", ios(4.0, 13.0)) API_UNAVAILABLE(macos, tvos, watchos)
 @interface MKCircleView : MKOverlayPathView
 
 - (instancetype)initWithCircle:(MKCircle *)circle NS_DEPRECATED_IOS(4_0, 7_0);
diff -ruN /tmp/64254-22290/MapKit.framework/Headers/MKClusterAnnotation.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKClusterAnnotation.h
--- /tmp/64254-22290/MapKit.framework/Headers/MKClusterAnnotation.h	2019-06-05 16:03:08.000000000 -0700
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKClusterAnnotation.h	2019-06-01 22:37:54.000000000 -0700
@@ -9,7 +9,7 @@
 
 NS_ASSUME_NONNULL_BEGIN
 
-NS_CLASS_AVAILABLE(10_13, 11_0) __TVOS_AVAILABLE(11_0) __WATCHOS_PROHIBITED
+NS_CLASS_AVAILABLE(10_13, 11_0) __TVOS_AVAILABLE(11_0) API_UNAVAILABLE(watchos)
 @interface MKClusterAnnotation : NSObject <MKAnnotation>
 
 @property (nonatomic, copy, nullable) NSString *title;
diff -ruN /tmp/64254-22290/MapKit.framework/Headers/MKDirections.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKDirections.h
--- /tmp/64254-22290/MapKit.framework/Headers/MKDirections.h	2019-06-05 16:03:08.000000000 -0700
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKDirections.h	2019-06-01 22:37:54.000000000 -0700
@@ -16,7 +16,7 @@
 typedef void (^MKDirectionsHandler)(MKDirectionsResponse * __nullable response, NSError * __nullable error);
 typedef void (^MKETAHandler)(MKETAResponse * __nullable response, NSError * __nullable error);
 
-NS_CLASS_AVAILABLE(10_9, 7_0) __TVOS_AVAILABLE(9_2) __WATCHOS_PROHIBITED
+NS_CLASS_AVAILABLE(10_9, 7_0) __TVOS_AVAILABLE(9_2) API_UNAVAILABLE(watchos)
 @interface MKDirections : NSObject
 
 // The request will be copied during initialization, so any changes made to the request
diff -ruN /tmp/64254-22290/MapKit.framework/Headers/MKDirectionsRequest.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKDirectionsRequest.h
--- /tmp/64254-22290/MapKit.framework/Headers/MKDirectionsRequest.h	2019-06-05 16:03:08.000000000 -0700
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKDirectionsRequest.h	2019-06-01 22:37:55.000000000 -0700
@@ -11,33 +11,33 @@
 
 NS_ASSUME_NONNULL_BEGIN
 
-NS_CLASS_AVAILABLE(10_9, 6_0) __TVOS_AVAILABLE(9_2) __WATCHOS_PROHIBITED
+NS_CLASS_AVAILABLE(10_9, 6_0) __TVOS_AVAILABLE(9_2) API_UNAVAILABLE(watchos)
 @interface MKDirectionsRequest : NSObject
 
 @property (nonatomic, strong, nullable) MKMapItem *source;
-- (void)setSource:(nullable MKMapItem *)source API_AVAILABLE(mac(10.9), ios(mac(10.9)));
+- (void)setSource:(nullable MKMapItem *)source NS_AVAILABLE(10_9, 7_0);
 
 @property (nonatomic, strong, nullable) MKMapItem *destination;
-- (void)setDestination:(nullable MKMapItem *)destination API_AVAILABLE(mac(10.9), ios(mac(10.9)));
+- (void)setDestination:(nullable MKMapItem *)destination NS_AVAILABLE(10_9, 7_0);
 
 @end
 
 @interface MKDirectionsRequest (MKRequestOptions)
 
-@property (nonatomic) MKDirectionsTransportType transportType API_AVAILABLE(mac(10.9), ios(mac(10.9))); // Default is MKDirectionsTransportTypeAny
+@property (nonatomic) MKDirectionsTransportType transportType NS_AVAILABLE(10_9, 7_0); // Default is MKDirectionsTransportTypeAny
 
-@property (nonatomic) BOOL requestsAlternateRoutes API_AVAILABLE(mac(10.9), ios(mac(10.9))); // if YES and there is more than one reasonable way to route from source to destination, allow the route server to return multiple routes. Default is NO.
+@property (nonatomic) BOOL requestsAlternateRoutes NS_AVAILABLE(10_9, 7_0); // if YES and there is more than one reasonable way to route from source to destination, allow the route server to return multiple routes. Default is NO.
 
 // Set either departure or arrival date to hint to the route server when the trip will take place.
-@property (nonatomic, copy, nullable) NSDate *departureDate API_AVAILABLE(mac(10.9), ios(mac(10.9)));
-@property (nonatomic, copy, nullable) NSDate *arrivalDate API_AVAILABLE(mac(10.9), ios(mac(10.9)));
+@property (nonatomic, copy, nullable) NSDate *departureDate NS_AVAILABLE(10_9, 7_0);
+@property (nonatomic, copy, nullable) NSDate *arrivalDate NS_AVAILABLE(10_9, 7_0);
 
 @end
 
 @interface MKDirectionsRequest (MKDirectionsURL)
 
-- (instancetype)initWithContentsOfURL:(NSURL *)url API_AVAILABLE(mac(10.9), ios(mac(10.9)));
-+ (BOOL)isDirectionsRequestURL:(NSURL *)url API_AVAILABLE(mac(10.9), ios(mac(10.9)));
+- (instancetype)initWithContentsOfURL:(NSURL *)url NS_AVAILABLE(10_9, 6_0);
++ (BOOL)isDirectionsRequestURL:(NSURL *)url NS_AVAILABLE(10_9, 6_0);
 
 @end
 
diff -ruN /tmp/64254-22290/MapKit.framework/Headers/MKDirectionsResponse.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKDirectionsResponse.h
--- /tmp/64254-22290/MapKit.framework/Headers/MKDirectionsResponse.h	2019-06-05 16:03:08.000000000 -0700
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKDirectionsResponse.h	2019-06-01 22:37:53.000000000 -0700
@@ -16,7 +16,7 @@
 
 NS_ASSUME_NONNULL_BEGIN
 
-NS_CLASS_AVAILABLE(10_9, 7_0) __TVOS_AVAILABLE(9_2) __WATCHOS_PROHIBITED
+NS_CLASS_AVAILABLE(10_9, 7_0) __TVOS_AVAILABLE(9_2) API_UNAVAILABLE(watchos)
 @interface MKDirectionsResponse : NSObject
 
 // Source and destination may be filled with additional details compared to the request object.
@@ -27,7 +27,7 @@
 
 @end
 
-NS_CLASS_AVAILABLE(10_9, 7_0) __TVOS_AVAILABLE(9_2) __WATCHOS_PROHIBITED
+NS_CLASS_AVAILABLE(10_9, 7_0) __TVOS_AVAILABLE(9_2) API_UNAVAILABLE(watchos)
 @interface MKRoute : NSObject
 
 @property (nonatomic, readonly) NSString *name; // localized description of the route's significant feature, e.g. "US-101"
@@ -45,7 +45,7 @@
 
 @end
 
-NS_CLASS_AVAILABLE(10_9, 7_0) __TVOS_AVAILABLE(9_2) __WATCHOS_PROHIBITED
+NS_CLASS_AVAILABLE(10_9, 7_0) __TVOS_AVAILABLE(9_2) API_UNAVAILABLE(watchos)
 @interface MKRouteStep : NSObject
 
 @property (nonatomic, readonly) NSString *instructions; // localized written instructions
@@ -59,17 +59,17 @@
 
 @end
 
-NS_CLASS_AVAILABLE(10_9, 7_0) __TVOS_AVAILABLE(9_2) __WATCHOS_PROHIBITED
+NS_CLASS_AVAILABLE(10_9, 7_0) __TVOS_AVAILABLE(9_2) API_UNAVAILABLE(watchos)
 @interface MKETAResponse : NSObject
 
 // Source and destination may be filled with additional details compared to the request object.
 @property (nonatomic, readonly) MKMapItem *source;
 @property (nonatomic, readonly) MKMapItem *destination;
 @property (nonatomic, readonly) NSTimeInterval expectedTravelTime;
-@property (nonatomic, readonly) CLLocationDistance distance API_AVAILABLE(mac(10.11), ios(mac(10.11))); // overall route distance in meters
-@property (nonatomic, readonly) NSDate *expectedArrivalDate API_AVAILABLE(mac(10.11), ios(mac(10.11)));
-@property (nonatomic, readonly) NSDate *expectedDepartureDate API_AVAILABLE(mac(10.11), ios(mac(10.11)));
-@property (nonatomic, readonly) MKDirectionsTransportType transportType API_AVAILABLE(mac(10.11), ios(mac(10.11)));
+@property (nonatomic, readonly) CLLocationDistance distance NS_AVAILABLE(10_11, 9_0); // overall route distance in meters
+@property (nonatomic, readonly) NSDate *expectedArrivalDate NS_AVAILABLE(10_11, 9_0);
+@property (nonatomic, readonly) NSDate *expectedDepartureDate NS_AVAILABLE(10_11, 9_0);
+@property (nonatomic, readonly) MKDirectionsTransportType transportType NS_AVAILABLE(10_11, 9_0);
 @end
 
 NS_ASSUME_NONNULL_END
diff -ruN /tmp/64254-22290/MapKit.framework/Headers/MKDirectionsTypes.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKDirectionsTypes.h
--- /tmp/64254-22290/MapKit.framework/Headers/MKDirectionsTypes.h	2019-06-05 16:03:08.000000000 -0700
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKDirectionsTypes.h	2019-06-01 22:37:53.000000000 -0700
@@ -12,4 +12,4 @@
     MKDirectionsTransportTypeWalking = 1 << 1,
     MKDirectionsTransportTypeTransit NS_ENUM_AVAILABLE(10_11, 9_0) = 1 << 2, // Only supported for ETA calculations
     MKDirectionsTransportTypeAny = 0x0FFFFFFF
-} NS_ENUM_AVAILABLE(10_9, 7_0) __TVOS_AVAILABLE(9_2) __WATCHOS_PROHIBITED;
+} NS_ENUM_AVAILABLE(10_9, 7_0) __TVOS_AVAILABLE(9_2) API_UNAVAILABLE(watchos);
diff -ruN /tmp/64254-22290/MapKit.framework/Headers/MKGeoJSONSerialization.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKGeoJSONSerialization.h
--- /tmp/64254-22290/MapKit.framework/Headers/MKGeoJSONSerialization.h	1969-12-31 16:00:00.000000000 -0800
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKGeoJSONSerialization.h	2019-06-01 22:37:53.000000000 -0700
@@ -0,0 +1,60 @@
+//
+//  MKGeoJSONSerialization.h
+//  MapKit
+//
+//  Copyright (c) 2019, Apple Inc. All rights reserved.
+//
+
+#import <MapKit/MapKit.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+API_AVAILABLE(ios(13.0), tvos(13.0), macos(10.15)) API_UNAVAILABLE(watchos)
+@protocol MKGeoJSONObject <NSObject>
+@end
+
+API_AVAILABLE(ios(13.0), tvos(13.0), macos(10.15)) API_UNAVAILABLE(watchos)
+@interface MKGeoJSONDecoder : NSObject
+
+- (NSArray<id<MKGeoJSONObject>> * _Nullable)geoJSONObjectsWithData:(NSData *)data error:(NSError ** _Nullable)errorPtr NS_SWIFT_NAME(decode(_:));
+
+@end
+
+API_AVAILABLE(ios(13.0), tvos(13.0), macos(10.15)) API_UNAVAILABLE(watchos)
+@interface MKGeoJSONFeature : NSObject <MKGeoJSONObject>
+
+// If set, will be either a string or a number, depending on the original source data
+@property (nonatomic, readonly, nullable) NSString *identifier;
+
+// Serialized JSON
+@property (nonatomic, readonly, nullable) NSData *properties;
+
+@property (nonatomic, readonly) NSArray<__kindof MKShape<MKGeoJSONObject> *> *geometry;
+
+@end
+
+API_AVAILABLE(ios(13.0), tvos(13.0), macos(10.15)) API_UNAVAILABLE(watchos)
+@interface MKPointAnnotation (MKGeoJSONSerialization) <MKGeoJSONObject>
+@end
+
+API_AVAILABLE(ios(13.0), tvos(13.0), macos(10.15)) API_UNAVAILABLE(watchos)
+@interface MKMultiPoint (MKGeoJSONSerialization) <MKGeoJSONObject>
+@end
+
+API_AVAILABLE(ios(13.0), tvos(13.0), macos(10.15)) API_UNAVAILABLE(watchos)
+@interface MKMultiPolyline (MKGeoJSONSerialization) <MKGeoJSONObject>
+@end
+
+API_AVAILABLE(ios(13.0), tvos(13.0), macos(10.15)) API_UNAVAILABLE(watchos)
+@interface MKMultiPolygon (MKGeoJSONSerialization) <MKGeoJSONObject>
+@end
+
+API_AVAILABLE(ios(13.0), tvos(13.0), macos(10.15)) API_UNAVAILABLE(watchos)
+@interface MKPolyline (MKGeoJSONSerialization) <MKGeoJSONObject>
+@end
+
+API_AVAILABLE(ios(13.0), tvos(13.0), macos(10.15)) API_UNAVAILABLE(watchos)
+@interface MKPolygon (MKGeoJSONSerialization) <MKGeoJSONObject>
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /tmp/64254-22290/MapKit.framework/Headers/MKGeodesicPolyline.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKGeodesicPolyline.h
--- /tmp/64254-22290/MapKit.framework/Headers/MKGeodesicPolyline.h	2019-06-05 16:03:07.000000000 -0700
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKGeodesicPolyline.h	2019-06-01 22:37:55.000000000 -0700
@@ -13,7 +13,7 @@
  An MKGeodesicPolyline follows the shortest path along the surface of the earth,
  which may appear as a curved line when drawn on the projected MKMapView.
  */
-NS_CLASS_AVAILABLE(10_9, 7_0) __TVOS_AVAILABLE(9_2) __WATCHOS_PROHIBITED
+NS_CLASS_AVAILABLE(10_9, 7_0) __TVOS_AVAILABLE(9_2) API_UNAVAILABLE(watchos)
 @interface MKGeodesicPolyline : MKPolyline
 
 + (instancetype)polylineWithPoints:(const MKMapPoint *)points count:(NSUInteger)count;
diff -ruN /tmp/64254-22290/MapKit.framework/Headers/MKGeometry.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKGeometry.h
--- /tmp/64254-22290/MapKit.framework/Headers/MKGeometry.h	2019-06-05 16:03:08.000000000 -0700
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKGeometry.h	2019-06-01 22:37:53.000000000 -0700
@@ -67,21 +67,21 @@
 typedef CGFloat MKZoomScale;
 #endif
 
-MK_EXTERN const MKMapSize MKMapSizeWorld API_AVAILABLE(mac(10.9), ios(mac(10.9))) __TVOS_AVAILABLE(9_2);
+MK_EXTERN const MKMapSize MKMapSizeWorld NS_AVAILABLE(10_9, 4_0) __TVOS_AVAILABLE(9_2);
 // The rect that contains every map point in the world.
-MK_EXTERN const MKMapRect MKMapRectWorld API_AVAILABLE(mac(10.9), ios(mac(10.9))) __TVOS_AVAILABLE(9_2);
+MK_EXTERN const MKMapRect MKMapRectWorld NS_AVAILABLE(10_9, 4_0) __TVOS_AVAILABLE(9_2);
 
 // Conversion between unprojected and projected coordinates
-MK_EXTERN MKMapPoint MKMapPointForCoordinate(CLLocationCoordinate2D coordinate) API_AVAILABLE(mac(10.9), ios(mac(10.9))) __TVOS_AVAILABLE(9_2);
-MK_EXTERN CLLocationCoordinate2D MKCoordinateForMapPoint(MKMapPoint mapPoint) API_AVAILABLE(mac(10.9), ios(mac(10.9))) __TVOS_AVAILABLE(9_2);
+MK_EXTERN MKMapPoint MKMapPointForCoordinate(CLLocationCoordinate2D coordinate) NS_AVAILABLE(10_9, 4_0) __TVOS_AVAILABLE(9_2);
+MK_EXTERN CLLocationCoordinate2D MKCoordinateForMapPoint(MKMapPoint mapPoint) NS_AVAILABLE(10_9, 4_0) __TVOS_AVAILABLE(9_2);
 
 // Conversion between distances and projected coordinates
-MK_EXTERN CLLocationDistance MKMetersPerMapPointAtLatitude(CLLocationDegrees latitude) API_AVAILABLE(mac(10.9), ios(mac(10.9))) __TVOS_AVAILABLE(9_2);
-MK_EXTERN double MKMapPointsPerMeterAtLatitude(CLLocationDegrees latitude) API_AVAILABLE(mac(10.9), ios(mac(10.9))) __TVOS_AVAILABLE(9_2);
+MK_EXTERN CLLocationDistance MKMetersPerMapPointAtLatitude(CLLocationDegrees latitude) NS_AVAILABLE(10_9, 4_0) __TVOS_AVAILABLE(9_2);
+MK_EXTERN double MKMapPointsPerMeterAtLatitude(CLLocationDegrees latitude) NS_AVAILABLE(10_9, 4_0) __TVOS_AVAILABLE(9_2);
 
-MK_EXTERN CLLocationDistance MKMetersBetweenMapPoints(MKMapPoint a, MKMapPoint b) API_AVAILABLE(mac(10.9), ios(mac(10.9))) __TVOS_AVAILABLE(9_2);
+MK_EXTERN CLLocationDistance MKMetersBetweenMapPoints(MKMapPoint a, MKMapPoint b) NS_AVAILABLE(10_9, 4_0) __TVOS_AVAILABLE(9_2);
 
-MK_EXTERN const MKMapRect MKMapRectNull API_AVAILABLE(mac(10.9), ios(mac(10.9))) __TVOS_AVAILABLE(9_2);
+MK_EXTERN const MKMapRect MKMapRectNull NS_AVAILABLE(10_9, 4_0) __TVOS_AVAILABLE(9_2);
 
 #if (__IPHONE_4_0 <= __IPHONE_OS_VERSION_MAX_ALLOWED || __MAC_10_9 <= __MAC_OS_X_VERSION_MAX_ALLOWED)
 
@@ -153,24 +153,24 @@
 }
 #endif
 
-MK_EXTERN MKMapRect MKMapRectUnion(MKMapRect rect1, MKMapRect rect2) API_AVAILABLE(mac(10.9), ios(mac(10.9))) __TVOS_AVAILABLE(9_2);
-MK_EXTERN MKMapRect MKMapRectIntersection(MKMapRect rect1, MKMapRect rect2) API_AVAILABLE(mac(10.9), ios(mac(10.9))) __TVOS_AVAILABLE(9_2);
-MK_EXTERN MKMapRect MKMapRectInset(MKMapRect rect, double dx, double dy) API_AVAILABLE(mac(10.9), ios(mac(10.9))) __TVOS_AVAILABLE(9_2);
-MK_EXTERN MKMapRect MKMapRectOffset(MKMapRect rect, double dx, double dy) API_AVAILABLE(mac(10.9), ios(mac(10.9))) __TVOS_AVAILABLE(9_2);
-MK_EXTERN void MKMapRectDivide(MKMapRect rect, MKMapRect *slice, MKMapRect *remainder, double amount, CGRectEdge edge) API_AVAILABLE(mac(10.9), ios(mac(10.9))) __TVOS_AVAILABLE(9_2);
-
-MK_EXTERN BOOL MKMapRectContainsPoint(MKMapRect rect, MKMapPoint point) API_AVAILABLE(mac(10.9), ios(mac(10.9))) __TVOS_AVAILABLE(9_2);
-MK_EXTERN BOOL MKMapRectContainsRect(MKMapRect rect1, MKMapRect rect2) API_AVAILABLE(mac(10.9), ios(mac(10.9))) __TVOS_AVAILABLE(9_2);
-MK_EXTERN BOOL MKMapRectIntersectsRect(MKMapRect rect1, MKMapRect rect2) API_AVAILABLE(mac(10.9), ios(mac(10.9))) __TVOS_AVAILABLE(9_2);
+MK_EXTERN MKMapRect MKMapRectUnion(MKMapRect rect1, MKMapRect rect2) NS_AVAILABLE(10_9, 4_0) __TVOS_AVAILABLE(9_2);
+MK_EXTERN MKMapRect MKMapRectIntersection(MKMapRect rect1, MKMapRect rect2) NS_AVAILABLE(10_9, 4_0) __TVOS_AVAILABLE(9_2);
+MK_EXTERN MKMapRect MKMapRectInset(MKMapRect rect, double dx, double dy) NS_AVAILABLE(10_9, 4_0) __TVOS_AVAILABLE(9_2);
+MK_EXTERN MKMapRect MKMapRectOffset(MKMapRect rect, double dx, double dy) NS_AVAILABLE(10_9, 4_0) __TVOS_AVAILABLE(9_2);
+MK_EXTERN void MKMapRectDivide(MKMapRect rect, MKMapRect *slice, MKMapRect *remainder, double amount, CGRectEdge edge) NS_AVAILABLE(10_9, 4_0) __TVOS_AVAILABLE(9_2);
+
+MK_EXTERN BOOL MKMapRectContainsPoint(MKMapRect rect, MKMapPoint point) NS_AVAILABLE(10_9, 4_0) __TVOS_AVAILABLE(9_2);
+MK_EXTERN BOOL MKMapRectContainsRect(MKMapRect rect1, MKMapRect rect2) NS_AVAILABLE(10_9, 4_0) __TVOS_AVAILABLE(9_2);
+MK_EXTERN BOOL MKMapRectIntersectsRect(MKMapRect rect1, MKMapRect rect2) NS_AVAILABLE(10_9, 4_0) __TVOS_AVAILABLE(9_2);
 
-MK_EXTERN MKCoordinateRegion MKCoordinateRegionForMapRect(MKMapRect rect) API_AVAILABLE(mac(10.9), ios(mac(10.9))) __TVOS_AVAILABLE(9_2);
+MK_EXTERN MKCoordinateRegion MKCoordinateRegionForMapRect(MKMapRect rect) NS_AVAILABLE(10_9, 4_0) __TVOS_AVAILABLE(9_2);
 
-MK_EXTERN BOOL MKMapRectSpans180thMeridian(MKMapRect rect) API_AVAILABLE(mac(10.9), ios(mac(10.9))) __TVOS_AVAILABLE(9_2);
+MK_EXTERN BOOL MKMapRectSpans180thMeridian(MKMapRect rect) NS_AVAILABLE(10_9, 4_0) __TVOS_AVAILABLE(9_2);
 // For map rects that span the 180th meridian, this returns the portion of the rect
 // that lies outside of the world rect wrapped around to the other side of the
 // world.  The portion of the rect that lies inside the world rect can be 
 // determined with MKMapRectIntersection(rect, MKMapRectWorld).
-MK_EXTERN MKMapRect MKMapRectRemainder(MKMapRect rect) API_AVAILABLE(mac(10.9), ios(mac(10.9))) __TVOS_AVAILABLE(9_2);
+MK_EXTERN MKMapRect MKMapRectRemainder(MKMapRect rect) NS_AVAILABLE(10_9, 4_0) __TVOS_AVAILABLE(9_2);
 
 
 @interface NSValue (NSValueMapKitGeometryExtensions)
@@ -178,8 +178,8 @@
 + (NSValue *)valueWithMKCoordinate:(CLLocationCoordinate2D)coordinate __TVOS_AVAILABLE(9_2);
 + (NSValue *)valueWithMKCoordinateSpan:(MKCoordinateSpan)span __TVOS_AVAILABLE(9_2);
 
-@property (readonly) CLLocationCoordinate2D MKCoordinateValue __TVOS_AVAILABLE(9_2);
-@property (readonly) MKCoordinateSpan MKCoordinateSpanValue __TVOS_AVAILABLE(9_2);
+@property (atomic, readonly) CLLocationCoordinate2D MKCoordinateValue __TVOS_AVAILABLE(9_2);
+@property (atomic, readonly) MKCoordinateSpan MKCoordinateSpanValue __TVOS_AVAILABLE(9_2);
 
 @end
 
diff -ruN /tmp/64254-22290/MapKit.framework/Headers/MKLocalSearch.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKLocalSearch.h
--- /tmp/64254-22290/MapKit.framework/Headers/MKLocalSearch.h	2019-06-05 16:03:07.000000000 -0700
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKLocalSearch.h	2019-06-01 22:37:54.000000000 -0700
@@ -14,7 +14,7 @@
 
 typedef void (^MKLocalSearchCompletionHandler)(MKLocalSearchResponse * __nullable response, NSError * __nullable error);
 
-NS_CLASS_AVAILABLE(10_9, 6_1) __TVOS_AVAILABLE(9_2) __WATCHOS_PROHIBITED
+NS_CLASS_AVAILABLE(10_9, 6_1) __TVOS_AVAILABLE(9_2) API_UNAVAILABLE(watchos)
 @interface MKLocalSearch : NSObject
 
 // The request will be copied during initialization, so any changes made to the request
diff -ruN /tmp/64254-22290/MapKit.framework/Headers/MKLocalSearchCompleter.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKLocalSearchCompleter.h
--- /tmp/64254-22290/MapKit.framework/Headers/MKLocalSearchCompleter.h	2019-06-05 16:03:08.000000000 -0700
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKLocalSearchCompleter.h	2019-06-01 22:37:54.000000000 -0700
@@ -11,19 +11,28 @@
 NS_ASSUME_NONNULL_BEGIN
 
 @class MKLocalSearchCompletion;
+@class MKPointOfInterestFilter;
 @protocol MKLocalSearchCompleterDelegate;
 
 typedef NS_ENUM(NSInteger, MKSearchCompletionFilterType) {
     MKSearchCompletionFilterTypeLocationsAndQueries = 0, // Returns completions for points of interest as well as query suggestions (e.g., "coffee")
     MKSearchCompletionFilterTypeLocationsOnly, // Returns completions only for points of interest
-} NS_ENUM_AVAILABLE(10_11_4, 9_3) __TVOS_AVAILABLE(9_2) __WATCHOS_PROHIBITED;
+} API_DEPRECATED("Use MKLocalSearchCompleterResultType", ios(9.3, 13.0), macos(10.11.4, 10.15), tvos(9.2, 13.0)) API_UNAVAILABLE(watchos);
 
-NS_CLASS_AVAILABLE(10_11_4, 9_3) __TVOS_AVAILABLE(9_2) __WATCHOS_PROHIBITED
+typedef NS_OPTIONS(NSUInteger, MKLocalSearchCompleterResultType) {
+    MKLocalSearchCompleterResultTypeAddress = 1 << 0,
+    MKLocalSearchCompleterResultTypePointOfInterest = 1 << 1,
+    MKLocalSearchCompleterResultTypeQuery = 1 << 2
+} API_AVAILABLE(ios(13.0), macos(10.15), tvos(13.0)) API_UNAVAILABLE(watchos);
+
+NS_CLASS_AVAILABLE(10_11_4, 9_3) __TVOS_AVAILABLE(9_2) API_UNAVAILABLE(watchos)
 @interface MKLocalSearchCompleter : NSObject
 
 @property (nonatomic, copy) NSString *queryFragment;
 @property (nonatomic, assign) MKCoordinateRegion region;
-@property (nonatomic, assign) MKSearchCompletionFilterType filterType; // Defaults to MKSearchCompletionFilterTypeLocationsAndQueries
+@property (nonatomic, assign) MKSearchCompletionFilterType filterType API_DEPRECATED("Use resultTypes", ios(9.3, 13.0), macos(10.11.4, 10.15), tvos(9.2, 13.0)) API_UNAVAILABLE(watchos); // Defaults to MKSearchCompletionFilterTypeLocationsAndQueries
+@property (nonatomic, assign) MKLocalSearchCompleterResultType resultTypes API_AVAILABLE(ios(13.0), macos(10.15), tvos(13.0)) API_UNAVAILABLE(watchos);
+@property (nonatomic, copy, nullable) MKPointOfInterestFilter *pointOfInterestFilter API_AVAILABLE(ios(13.0), macos(10.15), tvos(13.0)) API_UNAVAILABLE(watchos);
 
 @property (nonatomic, weak, nullable) id<MKLocalSearchCompleterDelegate> delegate;
 
@@ -35,7 +44,7 @@
 
 @end
 
-NS_CLASS_AVAILABLE(10_11_4, 9_3) __TVOS_AVAILABLE(9_2) __WATCHOS_PROHIBITED
+NS_CLASS_AVAILABLE(10_11_4, 9_3) __TVOS_AVAILABLE(9_2) API_UNAVAILABLE(watchos)
 @protocol MKLocalSearchCompleterDelegate <NSObject>
 @optional
 
@@ -44,7 +53,7 @@
 
 @end
 
-NS_CLASS_AVAILABLE(10_11_4, 9_3) __TVOS_AVAILABLE(9_2) __WATCHOS_PROHIBITED
+NS_CLASS_AVAILABLE(10_11_4, 9_3) __TVOS_AVAILABLE(9_2) API_UNAVAILABLE(watchos)
 @interface MKLocalSearchCompletion : NSObject
 
 @property (nonatomic, readonly, strong) NSString *title;
@@ -56,7 +65,7 @@
 @end
 
 @interface MKLocalSearchRequest ()
-- (instancetype)initWithCompletion:(MKLocalSearchCompletion *)completion API_AVAILABLE(mac(10.11_4), ios(mac(10.11_4))) __TVOS_AVAILABLE(9_2) __WATCHOS_PROHIBITED;
+- (instancetype)initWithCompletion:(MKLocalSearchCompletion *)completion NS_DESIGNATED_INITIALIZER NS_AVAILABLE(10_11_4, 9_3) __TVOS_AVAILABLE(9_2) API_UNAVAILABLE(watchos);
 @end
 
 NS_ASSUME_NONNULL_END
diff -ruN /tmp/64254-22290/MapKit.framework/Headers/MKLocalSearchRequest.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKLocalSearchRequest.h
--- /tmp/64254-22290/MapKit.framework/Headers/MKLocalSearchRequest.h	2019-06-05 16:03:08.000000000 -0700
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKLocalSearchRequest.h	2019-06-01 22:37:52.000000000 -0700
@@ -8,14 +8,28 @@
 #import <MapKit/MKFoundation.h>
 #import <MapKit/MKGeometry.h>
 
+@class MKPointOfInterestFilter;
+
 NS_ASSUME_NONNULL_BEGIN
 
-NS_CLASS_AVAILABLE(10_9, 6_1) __TVOS_AVAILABLE(9_2) __WATCHOS_PROHIBITED
+typedef NS_OPTIONS(NSUInteger, MKLocalSearchResultType) {
+    MKLocalSearchResultTypeAddress = 1 << 0,
+    MKLocalSearchResultTypePointOfInterest = 1 << 1
+} API_AVAILABLE(ios(13.0), macos(10.15), tvos(13.0)) API_UNAVAILABLE(watchos);
+
+NS_CLASS_AVAILABLE(10_9, 6_1) __TVOS_AVAILABLE(9_2) API_UNAVAILABLE(watchos)
 @interface MKLocalSearchRequest : NSObject <NSCopying>
 
+- (instancetype)init NS_DESIGNATED_INITIALIZER;
+- (instancetype)initWithNaturalLanguageQuery:(NSString *)naturalLanguageQuery NS_REFINED_FOR_SWIFT API_AVAILABLE(ios(13.0), tvos(13.0), macos(10.15)) API_UNAVAILABLE(watchos);
+- (instancetype)initWithNaturalLanguageQuery:(NSString *)naturalLanguageQuery region:(MKCoordinateRegion)region NS_REFINED_FOR_SWIFT API_AVAILABLE(ios(13.0), tvos(13.0), macos(10.15)) API_UNAVAILABLE(watchos);
+
 @property (nonatomic, copy, nullable) NSString *naturalLanguageQuery;
 @property (nonatomic, assign) MKCoordinateRegion region;
 
+@property (nonatomic, assign) MKLocalSearchResultType resultTypes API_AVAILABLE(ios(13.0), macos(10.15), tvos(13.0)) API_UNAVAILABLE(watchos);
+@property (nonatomic, copy, nullable) MKPointOfInterestFilter *pointOfInterestFilter API_AVAILABLE(ios(13.0), macos(10.15), tvos(13.0)) API_UNAVAILABLE(watchos);
+
 @end
 
 NS_ASSUME_NONNULL_END
diff -ruN /tmp/64254-22290/MapKit.framework/Headers/MKLocalSearchResponse.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKLocalSearchResponse.h
--- /tmp/64254-22290/MapKit.framework/Headers/MKLocalSearchResponse.h	2019-06-05 16:03:08.000000000 -0700
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKLocalSearchResponse.h	2019-06-01 22:37:54.000000000 -0700
@@ -12,7 +12,7 @@
 
 NS_ASSUME_NONNULL_BEGIN
 
-NS_CLASS_AVAILABLE(10_9, 6_1) __TVOS_AVAILABLE(9_2) __WATCHOS_PROHIBITED
+NS_CLASS_AVAILABLE(10_9, 6_1) __TVOS_AVAILABLE(9_2) API_UNAVAILABLE(watchos)
 @interface MKLocalSearchResponse : NSObject
 
 // An array of MKMapItems sorted by relevance in descending order
diff -ruN /tmp/64254-22290/MapKit.framework/Headers/MKMapCamera.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKMapCamera.h
--- /tmp/64254-22290/MapKit.framework/Headers/MKMapCamera.h	2019-06-05 16:03:07.000000000 -0700
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKMapCamera.h	2019-06-01 22:37:54.000000000 -0700
@@ -15,13 +15,14 @@
 
 NS_ASSUME_NONNULL_BEGIN
 
-NS_CLASS_AVAILABLE(10_9, 7_0) __TVOS_AVAILABLE(9_2) __WATCHOS_PROHIBITED
+NS_CLASS_AVAILABLE(10_9, 7_0) __TVOS_AVAILABLE(9_2) API_UNAVAILABLE(watchos)
 @interface MKMapCamera : NSObject <NSSecureCoding, NSCopying>
 
 @property (nonatomic) CLLocationCoordinate2D centerCoordinate;
+@property (nonatomic) CLLocationDistance centerCoordinateDistance API_AVAILABLE(ios(13.0), macos(10.15), tvos(13.0)) API_UNAVAILABLE(watchos);
 @property (nonatomic) CLLocationDirection heading;
 @property (nonatomic) CGFloat pitch; // In degrees where 0 is looking straight down. Pitch may be clamped to an appropriate value.
-@property (nonatomic) CLLocationDistance altitude;
+@property (nonatomic) CLLocationDistance altitude API_DEPRECATED("Use centerCoordinateDistance", ios(7.0, API_TO_BE_DEPRECATED), macos(10.9, API_TO_BE_DEPRECATED), tvos(9.2, API_TO_BE_DEPRECATED)) API_UNAVAILABLE(watchos);
 
 + (instancetype)camera;
 
@@ -32,7 +33,7 @@
 + (instancetype)cameraLookingAtCenterCoordinate:(CLLocationCoordinate2D)centerCoordinate
                                    fromDistance:(CLLocationDistance)distance
                                           pitch:(CGFloat)pitch
-                                        heading:(CLLocationDirection)heading API_AVAILABLE(mac(10.11), ios(mac(10.11)));
+                                        heading:(CLLocationDirection)heading NS_AVAILABLE(10_11, 9_0);
 
 
 @end
diff -ruN /tmp/64254-22290/MapKit.framework/Headers/MKMapCameraBoundary.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKMapCameraBoundary.h
--- /tmp/64254-22290/MapKit.framework/Headers/MKMapCameraBoundary.h	1969-12-31 16:00:00.000000000 -0800
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKMapCameraBoundary.h	2019-06-01 22:37:53.000000000 -0700
@@ -0,0 +1,29 @@
+//
+//  MKMapCameraBoundary.h
+//  MapKit
+//
+//  Copyright © 2018 Apple, Inc. All rights reserved.
+//
+
+#import <MapKit/MKFoundation.h>
+#import <MapKit/MKGeometry.h>
+
+#if MK_SUPPORTS_VIEW_CLASSES
+
+NS_ASSUME_NONNULL_BEGIN
+
+API_AVAILABLE(ios(13.0), macos(10.15), tvos(13.0)) API_UNAVAILABLE(watchos)
+@interface MKMapCameraBoundary : NSObject <NSSecureCoding, NSCopying>
+
+- (nullable instancetype)initWithMapRect:(MKMapRect)mapRect NS_DESIGNATED_INITIALIZER;
+- (nullable instancetype)initWithCoordinateRegion:(MKCoordinateRegion)region NS_DESIGNATED_INITIALIZER;
+- (nullable instancetype)initWithCoder:(nonnull NSCoder *)coder NS_DESIGNATED_INITIALIZER;
+
+@property (nonatomic, readonly) MKMapRect mapRect;
+@property (nonatomic, readonly) MKCoordinateRegion region;
+
+@end
+
+NS_ASSUME_NONNULL_END
+
+#endif
diff -ruN /tmp/64254-22290/MapKit.framework/Headers/MKMapCameraZoomRange.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKMapCameraZoomRange.h
--- /tmp/64254-22290/MapKit.framework/Headers/MKMapCameraZoomRange.h	1969-12-31 16:00:00.000000000 -0800
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKMapCameraZoomRange.h	2019-06-01 22:37:53.000000000 -0700
@@ -0,0 +1,32 @@
+//
+//  MKMapCameraZoomRange.h
+//  MapKit
+//
+//  Copyright © 2018 Apple, Inc. All rights reserved.
+//
+
+#import <MapKit/MKFoundation.h>
+
+#if MK_SUPPORTS_VIEW_CLASSES
+
+#import <CoreLocation/CoreLocation.h>
+
+MK_EXTERN const CLLocationDistance MKMapCameraZoomDefault API_AVAILABLE(ios(13.0), macos(10.15), tvos(13.0)) API_UNAVAILABLE(watchos);
+
+NS_ASSUME_NONNULL_BEGIN
+
+API_AVAILABLE(ios(13.0), macos(10.15), tvos(13.0)) API_UNAVAILABLE(watchos)
+@interface MKMapCameraZoomRange : NSObject <NSSecureCoding, NSCopying>
+
+- (nullable instancetype)initWithMinCenterCoordinateDistance:(CLLocationDistance)minDistance maxCenterCoordinateDistance:(CLLocationDistance)maxDistance NS_DESIGNATED_INITIALIZER;
+- (nullable instancetype)initWithMinCenterCoordinateDistance:(CLLocationDistance)minDistance;
+- (nullable instancetype)initWithMaxCenterCoordinateDistance:(CLLocationDistance)maxDistance;
+
+@property (nonatomic, readonly) CLLocationDistance minCenterCoordinateDistance;
+@property (nonatomic, readonly) CLLocationDistance maxCenterCoordinateDistance;
+
+@end
+
+NS_ASSUME_NONNULL_END
+
+#endif
diff -ruN /tmp/64254-22290/MapKit.framework/Headers/MKMapItem.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKMapItem.h
--- /tmp/64254-22290/MapKit.framework/Headers/MKMapItem.h	2019-06-05 16:03:08.000000000 -0700
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKMapItem.h	2019-06-01 22:37:53.000000000 -0700
@@ -7,6 +7,7 @@
 
 #import <MapKit/MKFoundation.h>
 #import <MapKit/MKPlacemark.h>
+#import <MapKit/MKPointOfInterestCategory.h>
 
 NS_ASSUME_NONNULL_BEGIN
 
@@ -22,37 +23,39 @@
 
 @property (nonatomic, strong, nullable) NSURL *url;
 
-@property (nonatomic, copy, nullable) NSTimeZone *timeZone API_AVAILABLE(mac(10.11), ios(mac(10.11)));
+@property (nonatomic, copy, nullable) NSTimeZone *timeZone NS_AVAILABLE(10_11, 9_0);
+
+@property (nonatomic, copy, nullable) MKPointOfInterestCategory pointOfInterestCategory API_AVAILABLE(ios(13.0), macos(10.15), tvos(13.0)) API_UNAVAILABLE(watchos);
 
 + (MKMapItem *)mapItemForCurrentLocation;
 - (instancetype)initWithPlacemark:(MKPlacemark *)placemark;
 
-- (BOOL)openInMapsWithLaunchOptions:(nullable NSDictionary<NSString *, id> *)launchOptions __TVOS_PROHIBITED;
-+ (BOOL)openMapsWithItems:(NSArray<MKMapItem *> *)mapItems launchOptions:(nullable NSDictionary<NSString *, id> *)launchOptions __TVOS_PROHIBITED;
+- (BOOL)openInMapsWithLaunchOptions:(nullable NSDictionary<NSString *, id> *)launchOptions API_UNAVAILABLE(tvos);
++ (BOOL)openMapsWithItems:(NSArray<MKMapItem *> *)mapItems launchOptions:(nullable NSDictionary<NSString *, id> *)launchOptions API_UNAVAILABLE(tvos);
 
 @end
 
-MK_EXTERN NSString * const MKLaunchOptionsDirectionsModeKey     API_AVAILABLE(mac(10.9), ios(mac(10.9))) __TVOS_PROHIBITED; // Key to a directions mode
-MK_EXTERN NSString * const MKLaunchOptionsMapTypeKey            API_AVAILABLE(mac(10.9), ios(mac(10.9))) __TVOS_PROHIBITED __WATCHOS_PROHIBITED; // Key to an NSNumber corresponding to a MKMapType
-MK_EXTERN NSString * const MKLaunchOptionsShowsTrafficKey       API_AVAILABLE(mac(10.9), ios(mac(10.9))) __TVOS_PROHIBITED __WATCHOS_PROHIBITED; // Key to a boolean NSNumber
+MK_EXTERN NSString * const MKLaunchOptionsDirectionsModeKey     NS_AVAILABLE(10_9, 6_0) API_UNAVAILABLE(tvos); // Key to a directions mode
+MK_EXTERN NSString * const MKLaunchOptionsMapTypeKey            NS_AVAILABLE(10_9, 6_0) API_UNAVAILABLE(tvos, watchos); // Key to an NSNumber corresponding to a MKMapType
+MK_EXTERN NSString * const MKLaunchOptionsShowsTrafficKey       NS_AVAILABLE(10_9, 6_0) API_UNAVAILABLE(tvos, watchos); // Key to a boolean NSNumber
 
 // Directions modes
-MK_EXTERN NSString * const MKLaunchOptionsDirectionsModeDefault API_AVAILABLE(mac(10.12), ios(mac(10.12))) __TVOS_PROHIBITED __WATCHOS_AVAILABLE(3_0); // Will pick the best directions mode, given the user's preferences
-MK_EXTERN NSString * const MKLaunchOptionsDirectionsModeDriving API_AVAILABLE(mac(10.9), ios(mac(10.9))) __TVOS_PROHIBITED;
-MK_EXTERN NSString * const MKLaunchOptionsDirectionsModeWalking API_AVAILABLE(mac(10.9), ios(mac(10.9))) __TVOS_PROHIBITED;
-MK_EXTERN NSString * const MKLaunchOptionsDirectionsModeTransit API_AVAILABLE(mac(10.11), ios(mac(10.11))) __TVOS_PROHIBITED;
+MK_EXTERN NSString * const MKLaunchOptionsDirectionsModeDefault NS_AVAILABLE(10_12, 10_0) __WATCHOS_AVAILABLE(3_0) API_UNAVAILABLE(tvos); // Will pick the best directions mode, given the user's preferences
+MK_EXTERN NSString * const MKLaunchOptionsDirectionsModeDriving NS_AVAILABLE(10_9, 6_0) API_UNAVAILABLE(tvos);
+MK_EXTERN NSString * const MKLaunchOptionsDirectionsModeWalking NS_AVAILABLE(10_9, 6_0) API_UNAVAILABLE(tvos);
+MK_EXTERN NSString * const MKLaunchOptionsDirectionsModeTransit NS_AVAILABLE(10_11, 9_0) API_UNAVAILABLE(tvos);
 
 // If center and span are present, having a camera as well is undefined
-MK_EXTERN NSString * const MKLaunchOptionsMapCenterKey          API_AVAILABLE(mac(10.9), ios(mac(10.9))) __TVOS_PROHIBITED; // Key to an NSValue-encoded CLLocationCoordinate2D
-MK_EXTERN NSString * const MKLaunchOptionsMapSpanKey            API_AVAILABLE(mac(10.9), ios(mac(10.9))) __TVOS_PROHIBITED; // Key to an NSValue-encoded MKCoordinateSpan
+MK_EXTERN NSString * const MKLaunchOptionsMapCenterKey          NS_AVAILABLE(10_9, 6_0) API_UNAVAILABLE(tvos); // Key to an NSValue-encoded CLLocationCoordinate2D
+MK_EXTERN NSString * const MKLaunchOptionsMapSpanKey            NS_AVAILABLE(10_9, 6_0) API_UNAVAILABLE(tvos); // Key to an NSValue-encoded MKCoordinateSpan
 
-MK_EXTERN NSString * const MKLaunchOptionsCameraKey             API_AVAILABLE(mac(10.10), ios(mac(10.10))) __TVOS_PROHIBITED; // Key to MKMapCamera object
+MK_EXTERN NSString * const MKLaunchOptionsCameraKey             NS_AVAILABLE(10_10, 7_1) API_UNAVAILABLE(tvos); // Key to MKMapCamera object
 
 
 @interface MKMapItem (MKMapItemSerialization) <NSSecureCoding>
 @end
 
-MK_EXTERN NSString * const MKMapItemTypeIdentifier API_AVAILABLE(mac(10.13), ios(mac(10.13)));
+MK_EXTERN NSString * const MKMapItemTypeIdentifier NS_AVAILABLE(10_13, 11_0);
 
 
 #if TARGET_OS_IOS
diff -ruN /tmp/64254-22290/MapKit.framework/Headers/MKMapSnapshot.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKMapSnapshot.h
--- /tmp/64254-22290/MapKit.framework/Headers/MKMapSnapshot.h	2019-06-05 16:03:08.000000000 -0700
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKMapSnapshot.h	2019-06-01 22:37:53.000000000 -0700
@@ -16,12 +16,13 @@
 
 NS_ASSUME_NONNULL_BEGIN
 
-NS_CLASS_AVAILABLE(10_9, 7_0) __TVOS_AVAILABLE(9_2) __WATCHOS_PROHIBITED
+NS_CLASS_AVAILABLE(10_9, 7_0) __TVOS_AVAILABLE(9_2) API_UNAVAILABLE(watchos)
 @interface MKMapSnapshot : NSObject
 
 #if TARGET_OS_IPHONE
 @property (nonatomic, readonly) UIImage *image;
 - (CGPoint)pointForCoordinate:(CLLocationCoordinate2D)coordinate;
+@property (nonatomic, readonly) UITraitCollection *traitCollection API_AVAILABLE(ios(13.0), tvos(13.0)) API_UNAVAILABLE(watchos) API_UNAVAILABLE(macos);
 #else
 @property (nonatomic, readonly) NSImage *image;
 @property (nonatomic, readonly) NSAppearance *appearance API_AVAILABLE(macos(10.14)) API_UNAVAILABLE(ios, tvos, watchos);
diff -ruN /tmp/64254-22290/MapKit.framework/Headers/MKMapSnapshotOptions.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKMapSnapshotOptions.h
--- /tmp/64254-22290/MapKit.framework/Headers/MKMapSnapshotOptions.h	2019-06-05 16:03:08.000000000 -0700
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKMapSnapshotOptions.h	2019-06-01 22:37:53.000000000 -0700
@@ -13,9 +13,11 @@
 #import <MapKit/MKTypes.h>
 #import <MapKit/MKMapView.h>
 
+@class MKPointOfInterestFilter;
+
 NS_ASSUME_NONNULL_BEGIN
 
-NS_CLASS_AVAILABLE(10_9, 7_0) __TVOS_AVAILABLE(9_2) __WATCHOS_PROHIBITED
+NS_CLASS_AVAILABLE(10_9, 7_0) __TVOS_AVAILABLE(9_2) API_UNAVAILABLE(watchos)
 @interface MKMapSnapshotOptions : NSObject <NSCopying>
 
 @property (nonatomic, copy) MKMapCamera *camera;
@@ -23,7 +25,8 @@
 @property (nonatomic, assign) MKCoordinateRegion region;
 @property (nonatomic, assign) MKMapType mapType;
 
-@property (nonatomic) BOOL showsPointsOfInterest; // Affects MKMapTypeStandard and MKMapTypeHybrid
+@property (nonatomic, copy, nullable) MKPointOfInterestFilter *pointOfInterestFilter API_AVAILABLE(ios(13.0), macos(10.15), tvos(13.0)) API_UNAVAILABLE(watchos);
+@property (nonatomic) BOOL showsPointsOfInterest API_DEPRECATED("Use pointOfInterestFilter", macos(10.9, 10.15), ios(7.0, 13.0), tvos(9.2, 13.0)) API_UNAVAILABLE(watchos); // Affects MKMapTypeStandard and MKMapTypeHybrid
 @property (nonatomic) BOOL showsBuildings; // Affects MKMapTypeStandard
 
 // The size of the image to create. Defaults to 256x256
@@ -36,7 +39,8 @@
 
 #if TARGET_OS_IPHONE
 // Defaults to the device's screen scale
-@property (nonatomic, assign) CGFloat scale;
+@property (nonatomic, assign) CGFloat scale API_DEPRECATED("Use traitCollection.displayScale", ios(7.0, API_TO_BE_DEPRECATED), tvos(9.2, API_TO_BE_DEPRECATED));
+@property (nonatomic, copy) UITraitCollection *traitCollection API_AVAILABLE(ios(13.0), tvos(13.0)) API_UNAVAILABLE(watchos) API_UNAVAILABLE(macos);
 #endif
 
 @end
diff -ruN /tmp/64254-22290/MapKit.framework/Headers/MKMapSnapshotter.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKMapSnapshotter.h
--- /tmp/64254-22290/MapKit.framework/Headers/MKMapSnapshotter.h	2019-06-05 16:03:08.000000000 -0700
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKMapSnapshotter.h	2019-06-01 22:37:53.000000000 -0700
@@ -14,7 +14,7 @@
 
 typedef void (^MKMapSnapshotCompletionHandler)(MKMapSnapshot * __nullable snapshot, NSError * __nullable error);
 
-NS_CLASS_AVAILABLE(10_9, 7_0) __TVOS_AVAILABLE(9_2) __WATCHOS_PROHIBITED
+NS_CLASS_AVAILABLE(10_9, 7_0) __TVOS_AVAILABLE(9_2) API_UNAVAILABLE(watchos)
 @interface MKMapSnapshotter : NSObject
 
 - (instancetype)initWithOptions:(MKMapSnapshotOptions *)options NS_DESIGNATED_INITIALIZER;
diff -ruN /tmp/64254-22290/MapKit.framework/Headers/MKMapView.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKMapView.h
--- /tmp/64254-22290/MapKit.framework/Headers/MKMapView.h	2019-06-05 16:03:08.000000000 -0700
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKMapView.h	2019-06-01 13:44:13.000000000 -0700
@@ -20,7 +20,10 @@
 
 @class MKUserLocation;
 @class MKMapCamera;
+@class MKMapCameraZoomRange;
+@class MKMapCameraBoundary;
 @class MKClusterAnnotation;
+@class MKPointOfInterestFilter;
 
 @protocol MKMapViewDelegate;
 
@@ -29,14 +32,14 @@
 typedef NS_ENUM(NSInteger, MKUserTrackingMode) {
 	MKUserTrackingModeNone = 0, // the user's location is not followed
 	MKUserTrackingModeFollow, // the map follows the user's location
-	MKUserTrackingModeFollowWithHeading __TVOS_PROHIBITED, // the map follows the user's location and heading
-} NS_ENUM_AVAILABLE(NA, 5_0) __TVOS_AVAILABLE(9_2) __WATCHOS_PROHIBITED;
+	MKUserTrackingModeFollowWithHeading API_UNAVAILABLE(tvos), // the map follows the user's location and heading
+} NS_ENUM_AVAILABLE(NA, 5_0) __TVOS_AVAILABLE(9_2) API_UNAVAILABLE(watchos);
 
-MK_EXTERN NSString * const MKMapViewDefaultAnnotationViewReuseIdentifier API_AVAILABLE(mac(10.13), ios(mac(10.13))) __TVOS_AVAILABLE(11_0);
-MK_EXTERN NSString * const MKMapViewDefaultClusterAnnotationViewReuseIdentifier API_AVAILABLE(mac(10.13), ios(mac(10.13))) __TVOS_AVAILABLE(11_0);
+MK_EXTERN NSString * const MKMapViewDefaultAnnotationViewReuseIdentifier NS_AVAILABLE(10_13, 11_0) __TVOS_AVAILABLE(11_0);
+MK_EXTERN NSString * const MKMapViewDefaultClusterAnnotationViewReuseIdentifier NS_AVAILABLE(10_13, 11_0) __TVOS_AVAILABLE(11_0);
 
 #if TARGET_OS_IPHONE
-NS_CLASS_AVAILABLE(NA, 3_0) __TVOS_AVAILABLE(9_2) __WATCHOS_PROHIBITED
+NS_CLASS_AVAILABLE(NA, 3_0) __TVOS_AVAILABLE(9_2) API_UNAVAILABLE(watchos)
 @interface MKMapView : UIView <NSCoding>
 #else
 NS_CLASS_AVAILABLE(10_9, NA)
@@ -77,8 +80,14 @@
 - (MKMapRect)mapRectThatFits:(MKMapRect)mapRect edgePadding:(NSEdgeInsets)insets;
 #endif
 
-@property (nonatomic, copy) MKMapCamera *camera API_AVAILABLE(mac(10.9), ios(mac(10.9)));
-- (void)setCamera:(MKMapCamera *)camera animated:(BOOL)animated API_AVAILABLE(mac(10.9), ios(mac(10.9)));
+@property (nonatomic, copy) MKMapCamera *camera NS_AVAILABLE(10_9, 7_0);
+- (void)setCamera:(MKMapCamera *)camera animated:(BOOL)animated NS_AVAILABLE(10_9, 7_0);
+
+@property (nonatomic, copy, null_resettable) MKMapCameraZoomRange *cameraZoomRange API_AVAILABLE(ios(13.0), macos(10.15), tvos(13.0)) API_UNAVAILABLE(watchos);
+- (void)setCameraZoomRange:(nullable MKMapCameraZoomRange *)cameraZoomRange animated:(BOOL)animated API_AVAILABLE(ios(13.0), macos(10.15), tvos(13.0)) API_UNAVAILABLE(watchos);
+
+@property (nonatomic, copy, nullable) MKMapCameraBoundary *cameraBoundary API_AVAILABLE(ios(13.0), macos(10.15), tvos(13.0)) API_UNAVAILABLE(watchos);
+- (void)setCameraBoundary:(nullable MKMapCameraBoundary *)cameraBoundary animated:(BOOL)animated API_AVAILABLE(ios(13.0), macos(10.15), tvos(13.0)) API_UNAVAILABLE(watchos);
 
 #if TARGET_OS_IPHONE
 - (CGPoint)convertCoordinate:(CLLocationCoordinate2D)coordinate toPointToView:(nullable UIView *)view;
@@ -97,20 +106,21 @@
 @property (nonatomic, getter=isZoomEnabled) BOOL zoomEnabled;
 @property (nonatomic, getter=isScrollEnabled) BOOL scrollEnabled;
 // Rotate and pitch are enabled by default on Mac OS X and on iOS 7.0 and later.
-@property (nonatomic, getter=isRotateEnabled) BOOL rotateEnabled API_AVAILABLE(mac(10.9), ios(mac(10.9))) __TVOS_PROHIBITED;
-@property (nonatomic, getter=isPitchEnabled) BOOL pitchEnabled API_AVAILABLE(mac(10.9), ios(mac(10.9))) __TVOS_PROHIBITED;
+@property (nonatomic, getter=isRotateEnabled) BOOL rotateEnabled NS_AVAILABLE(10_9, 7_0) API_UNAVAILABLE(tvos);
+@property (nonatomic, getter=isPitchEnabled) BOOL pitchEnabled NS_AVAILABLE(10_9, 7_0) API_UNAVAILABLE(tvos);
 
-#if !TARGET_OS_IPHONE
-@property (nonatomic) BOOL showsZoomControls NS_AVAILABLE(10_9, NA);
+#if TARGET_OS_OSX || TARGET_OS_UIKITFORMAC
+@property (nonatomic) BOOL showsZoomControls API_AVAILABLE(macos(10.9), uikitformac(13.0)) API_UNAVAILABLE(ios, watchos, tvos);
 #endif
 
 
-@property (nonatomic) BOOL showsCompass API_AVAILABLE(mac(10.9), ios(mac(10.9))) __TVOS_PROHIBITED;
-@property (nonatomic) BOOL showsScale API_AVAILABLE(mac(10.10), ios(mac(10.10)));
+@property (nonatomic) BOOL showsCompass NS_AVAILABLE(10_9, 9_0) API_UNAVAILABLE(tvos);
+@property (nonatomic) BOOL showsScale NS_AVAILABLE(10_10, 9_0);
 
-@property (nonatomic) BOOL showsPointsOfInterest API_AVAILABLE(mac(10.9), ios(mac(10.9))); // Affects MKMapTypeStandard and MKMapTypeHybrid
-@property (nonatomic) BOOL showsBuildings API_AVAILABLE(mac(10.9), ios(mac(10.9))); // Affects MKMapTypeStandard
-@property (nonatomic) BOOL showsTraffic API_AVAILABLE(mac(10.11), ios(mac(10.11))); // Affects MKMapTypeStandard and MKMapTypeHybrid
+@property (nonatomic, copy, nullable) MKPointOfInterestFilter *pointOfInterestFilter API_AVAILABLE(ios(13.0), macos(10.15), tvos(13.0)) API_UNAVAILABLE(watchos);
+@property (nonatomic) BOOL showsPointsOfInterest API_DEPRECATED("Use pointOfInterestFilter", macos(10.9, 10.15), ios(7.0, 13.0), tvos(9.0, 13.0)) API_UNAVAILABLE(watchos); // Affects MKMapTypeStandard and MKMapTypeHybrid
+@property (nonatomic) BOOL showsBuildings NS_AVAILABLE(10_9, 7_0); // Affects MKMapTypeStandard
+@property (nonatomic) BOOL showsTraffic NS_AVAILABLE(10_11, 9_0); // Affects MKMapTypeStandard and MKMapTypeHybrid
 
 // Set to YES to add the user location annotation to the map and start updating its location
 @property (nonatomic) BOOL showsUserLocation;
@@ -135,7 +145,7 @@
 - (void)removeAnnotations:(NSArray<id<MKAnnotation>> *)annotations;
 
 @property (nonatomic, readonly) NSArray<id<MKAnnotation>> *annotations;
-- (NSSet<id<MKAnnotation>> *)annotationsInMapRect:(MKMapRect)mapRect API_AVAILABLE(mac(10.9), ios(mac(10.9)));
+- (NSSet<id<MKAnnotation>> *)annotationsInMapRect:(MKMapRect)mapRect NS_AVAILABLE(10_9, 4_2);
 
 // Currently displayed view for an annotation; returns nil if the view for the annotation isn't being displayed.
 - (nullable MKAnnotationView *)viewForAnnotation:(id <MKAnnotation>)annotation;
@@ -144,10 +154,10 @@
 - (nullable MKAnnotationView *)dequeueReusableAnnotationViewWithIdentifier:(NSString *)identifier;
 
 // Used by the delegate to acquire a reusable annotation view, or create a new view for registered class, in lieu of allocating a new one. Throws an exception if view could not be aquired.
-- (MKAnnotationView *)dequeueReusableAnnotationViewWithIdentifier:(NSString *)identifier forAnnotation:(id<MKAnnotation>)annotation API_AVAILABLE(mac(10.13), ios(mac(10.13))) __TVOS_AVAILABLE(11_0);
+- (MKAnnotationView *)dequeueReusableAnnotationViewWithIdentifier:(NSString *)identifier forAnnotation:(id<MKAnnotation>)annotation NS_AVAILABLE(10_13, 11_0) __TVOS_AVAILABLE(11_0);
 
 // Register a MKAnnotationView subclass to be instantiated when dequeueReusableAnnotationViewWithIdentifier: does not have a view to reuse.
-- (void)registerClass:(nullable Class)viewClass forAnnotationViewWithReuseIdentifier:(NSString *)identifier API_AVAILABLE(mac(10.13), ios(mac(10.13))) __TVOS_AVAILABLE(11_0);
+- (void)registerClass:(nullable Class)viewClass forAnnotationViewWithReuseIdentifier:(NSString *)identifier NS_AVAILABLE(10_13, 11_0) __TVOS_AVAILABLE(11_0);
 
 // Select or deselect a given annotation.  Asks the delegate for the corresponding annotation view if necessary.
 - (void)selectAnnotation:(id <MKAnnotation>)annotation animated:(BOOL)animated;
@@ -159,55 +169,55 @@
 @property (nonatomic, readonly) CGRect annotationVisibleRect;
 
 // Position the map such that the provided array of annotations are all visible to the fullest extent possible.
-- (void)showAnnotations:(NSArray<id<MKAnnotation>> *)annotations animated:(BOOL)animated API_AVAILABLE(mac(10.9), ios(mac(10.9)));
+- (void)showAnnotations:(NSArray<id<MKAnnotation>> *)annotations animated:(BOOL)animated NS_AVAILABLE(10_9, 7_0);
 
 @end
 
 typedef NS_ENUM(NSInteger, MKOverlayLevel) {
     MKOverlayLevelAboveRoads = 0, // note that labels include shields and point of interest icons.
     MKOverlayLevelAboveLabels
-} NS_ENUM_AVAILABLE(10_9, 7_0) __TVOS_AVAILABLE(9_2) __WATCHOS_PROHIBITED;
+} NS_ENUM_AVAILABLE(10_9, 7_0) __TVOS_AVAILABLE(9_2) API_UNAVAILABLE(watchos);
 
 @interface MKMapView (OverlaysAPI)
 
 // Overlays are models used to represent areas to be drawn on top of the map.
 // This is in contrast to annotations, which represent points on the map.
 // Implement -mapView:rendererForOverlay: on MKMapViewDelegate to return the renderer for each overlay.
-- (void)addOverlay:(id <MKOverlay>)overlay level:(MKOverlayLevel)level API_AVAILABLE(mac(10.9), ios(mac(10.9)));
-- (void)addOverlays:(NSArray<id<MKOverlay>> *)overlays level:(MKOverlayLevel)level API_AVAILABLE(mac(10.9), ios(mac(10.9)));
+- (void)addOverlay:(id <MKOverlay>)overlay level:(MKOverlayLevel)level NS_AVAILABLE(10_9, 7_0);
+- (void)addOverlays:(NSArray<id<MKOverlay>> *)overlays level:(MKOverlayLevel)level NS_AVAILABLE(10_9, 7_0);
 
-- (void)removeOverlay:(id <MKOverlay>)overlay API_AVAILABLE(mac(10.9), ios(mac(10.9)));
-- (void)removeOverlays:(NSArray<id<MKOverlay>> *)overlays API_AVAILABLE(mac(10.9), ios(mac(10.9)));
+- (void)removeOverlay:(id <MKOverlay>)overlay NS_AVAILABLE(10_9, 4_0);
+- (void)removeOverlays:(NSArray<id<MKOverlay>> *)overlays NS_AVAILABLE(10_9, 4_0);
 
-- (void)insertOverlay:(id <MKOverlay>)overlay atIndex:(NSUInteger)index level:(MKOverlayLevel)level API_AVAILABLE(mac(10.9), ios(mac(10.9)));
+- (void)insertOverlay:(id <MKOverlay>)overlay atIndex:(NSUInteger)index level:(MKOverlayLevel)level NS_AVAILABLE(10_9, 7_0);
 
-- (void)insertOverlay:(id <MKOverlay>)overlay aboveOverlay:(id <MKOverlay>)sibling API_AVAILABLE(mac(10.9), ios(mac(10.9)));
-- (void)insertOverlay:(id <MKOverlay>)overlay belowOverlay:(id <MKOverlay>)sibling API_AVAILABLE(mac(10.9), ios(mac(10.9)));
+- (void)insertOverlay:(id <MKOverlay>)overlay aboveOverlay:(id <MKOverlay>)sibling NS_AVAILABLE(10_9, 4_0);
+- (void)insertOverlay:(id <MKOverlay>)overlay belowOverlay:(id <MKOverlay>)sibling NS_AVAILABLE(10_9, 4_0);
 
-- (void)exchangeOverlay:(id <MKOverlay>)overlay1 withOverlay:(id <MKOverlay>)overlay2 API_AVAILABLE(mac(10.9), ios(mac(10.9)));
+- (void)exchangeOverlay:(id <MKOverlay>)overlay1 withOverlay:(id <MKOverlay>)overlay2 NS_AVAILABLE(10_9, 7_0);
 
-@property (nonatomic, readonly) NSArray<id<MKOverlay>> *overlays API_AVAILABLE(mac(10.9), ios(mac(10.9)));
-- (NSArray<id<MKOverlay>> *)overlaysInLevel:(MKOverlayLevel)level API_AVAILABLE(mac(10.9), ios(mac(10.9)));
+@property (nonatomic, readonly) NSArray<id<MKOverlay>> *overlays NS_AVAILABLE(10_9, 4_0);
+- (NSArray<id<MKOverlay>> *)overlaysInLevel:(MKOverlayLevel)level NS_AVAILABLE(10_9, 7_0);
 
 // Current renderer for overlay; returns nil if the overlay is not shown.
-- (nullable MKOverlayRenderer *)rendererForOverlay:(id <MKOverlay>)overlay API_AVAILABLE(mac(10.9), ios(mac(10.9)));
+- (nullable MKOverlayRenderer *)rendererForOverlay:(id <MKOverlay>)overlay NS_AVAILABLE(10_9, 7_0);
 
 #if TARGET_OS_IPHONE
 // Currently displayed view for overlay; returns nil if the view has not been created yet.
 // Prefer using MKOverlayRenderer and -rendererForOverlay.
-- (MKOverlayView *)viewForOverlay:(id <MKOverlay>)overlay NS_DEPRECATED_IOS(4_0, 7_0) __TVOS_PROHIBITED;
+- (MKOverlayView *)viewForOverlay:(id <MKOverlay>)overlay API_DEPRECATED_WITH_REPLACEMENT("-rendererForOverlay:", ios(4.0, 13.0)) API_UNAVAILABLE(macos, tvos, watchos);
 #endif
 
 // These methods operate implicitly on overlays in MKOverlayLevelAboveLabels and may be deprecated in a future release in favor of the methods that specify the level.
-- (void)addOverlay:(id <MKOverlay>)overlay API_AVAILABLE(mac(10.9), ios(mac(10.9)));
-- (void)addOverlays:(NSArray<id<MKOverlay>> *)overlays API_AVAILABLE(mac(10.9), ios(mac(10.9)));
+- (void)addOverlay:(id <MKOverlay>)overlay NS_AVAILABLE(10_9, 4_0);
+- (void)addOverlays:(NSArray<id<MKOverlay>> *)overlays NS_AVAILABLE(10_9, 4_0);
 
-- (void)insertOverlay:(id <MKOverlay>)overlay atIndex:(NSUInteger)index API_AVAILABLE(mac(10.9), ios(mac(10.9)));
-- (void)exchangeOverlayAtIndex:(NSUInteger)index1 withOverlayAtIndex:(NSUInteger)index2 API_AVAILABLE(mac(10.9), ios(mac(10.9)));
+- (void)insertOverlay:(id <MKOverlay>)overlay atIndex:(NSUInteger)index NS_AVAILABLE(10_9, 4_0);
+- (void)exchangeOverlayAtIndex:(NSUInteger)index1 withOverlayAtIndex:(NSUInteger)index2 NS_AVAILABLE(10_9, 4_0);
 
 @end
 
-__WATCHOS_PROHIBITED
+API_UNAVAILABLE(watchos)
 @protocol MKMapViewDelegate <NSObject>
 @optional
 
@@ -220,8 +230,8 @@
 - (void)mapViewDidFinishLoadingMap:(MKMapView *)mapView;
 - (void)mapViewDidFailLoadingMap:(MKMapView *)mapView withError:(NSError *)error;
 
-- (void)mapViewWillStartRenderingMap:(MKMapView *)mapView API_AVAILABLE(mac(10.9), ios(mac(10.9)));
-- (void)mapViewDidFinishRenderingMap:(MKMapView *)mapView fullyRendered:(BOOL)fullyRendered API_AVAILABLE(mac(10.9), ios(mac(10.9)));
+- (void)mapViewWillStartRenderingMap:(MKMapView *)mapView NS_AVAILABLE(10_9, 7_0);
+- (void)mapViewDidFinishRenderingMap:(MKMapView *)mapView fullyRendered:(BOOL)fullyRendered NS_AVAILABLE(10_9, 7_0);
 
 // mapView:viewForAnnotation: provides the view for each annotation.
 // This method may be called for all or some of the added annotations.
@@ -235,37 +245,37 @@
 
 #if TARGET_OS_IPHONE
 // mapView:annotationView:calloutAccessoryControlTapped: is called when the user taps on left & right callout accessory UIControls.
-- (void)mapView:(MKMapView *)mapView annotationView:(MKAnnotationView *)view calloutAccessoryControlTapped:(UIControl *)control __TVOS_PROHIBITED;
+- (void)mapView:(MKMapView *)mapView annotationView:(MKAnnotationView *)view calloutAccessoryControlTapped:(UIControl *)control API_UNAVAILABLE(tvos);
 #endif
 
-- (void)mapView:(MKMapView *)mapView didSelectAnnotationView:(MKAnnotationView *)view API_AVAILABLE(mac(10.9), ios(mac(10.9)));
-- (void)mapView:(MKMapView *)mapView didDeselectAnnotationView:(MKAnnotationView *)view API_AVAILABLE(mac(10.9), ios(mac(10.9)));
+- (void)mapView:(MKMapView *)mapView didSelectAnnotationView:(MKAnnotationView *)view NS_AVAILABLE(10_9, 4_0);
+- (void)mapView:(MKMapView *)mapView didDeselectAnnotationView:(MKAnnotationView *)view NS_AVAILABLE(10_9, 4_0);
 
-- (void)mapViewWillStartLocatingUser:(MKMapView *)mapView API_AVAILABLE(mac(10.9), ios(mac(10.9)));
-- (void)mapViewDidStopLocatingUser:(MKMapView *)mapView API_AVAILABLE(mac(10.9), ios(mac(10.9)));
-- (void)mapView:(MKMapView *)mapView didUpdateUserLocation:(MKUserLocation *)userLocation API_AVAILABLE(mac(10.9), ios(mac(10.9)));
-- (void)mapView:(MKMapView *)mapView didFailToLocateUserWithError:(NSError *)error API_AVAILABLE(mac(10.9), ios(mac(10.9)));
+- (void)mapViewWillStartLocatingUser:(MKMapView *)mapView NS_AVAILABLE(10_9, 4_0);
+- (void)mapViewDidStopLocatingUser:(MKMapView *)mapView NS_AVAILABLE(10_9, 4_0);
+- (void)mapView:(MKMapView *)mapView didUpdateUserLocation:(MKUserLocation *)userLocation NS_AVAILABLE(10_9, 4_0);
+- (void)mapView:(MKMapView *)mapView didFailToLocateUserWithError:(NSError *)error NS_AVAILABLE(10_9, 4_0);
 
 - (void)mapView:(MKMapView *)mapView annotationView:(MKAnnotationView *)view didChangeDragState:(MKAnnotationViewDragState)newState 
-   fromOldState:(MKAnnotationViewDragState)oldState API_AVAILABLE(mac(10.9), ios(mac(10.9))) __TVOS_PROHIBITED;
+   fromOldState:(MKAnnotationViewDragState)oldState NS_AVAILABLE(10_9, 4_0) API_UNAVAILABLE(tvos);
 
 #if TARGET_OS_IPHONE
 - (void)mapView:(MKMapView *)mapView didChangeUserTrackingMode:(MKUserTrackingMode)mode animated:(BOOL)animated NS_AVAILABLE(NA, 5_0);
 #endif
 
-- (MKOverlayRenderer *)mapView:(MKMapView *)mapView rendererForOverlay:(id <MKOverlay>)overlay API_AVAILABLE(mac(10.9), ios(mac(10.9)));
-- (void)mapView:(MKMapView *)mapView didAddOverlayRenderers:(NSArray<MKOverlayRenderer *> *)renderers API_AVAILABLE(mac(10.9), ios(mac(10.9)));
+- (MKOverlayRenderer *)mapView:(MKMapView *)mapView rendererForOverlay:(id <MKOverlay>)overlay NS_AVAILABLE(10_9, 7_0);
+- (void)mapView:(MKMapView *)mapView didAddOverlayRenderers:(NSArray<MKOverlayRenderer *> *)renderers NS_AVAILABLE(10_9, 7_0);
 
 #if TARGET_OS_IPHONE
 // Prefer -mapView:rendererForOverlay:
-- (MKOverlayView *)mapView:(MKMapView *)mapView viewForOverlay:(id <MKOverlay>)overlay NS_DEPRECATED_IOS(4_0, 7_0) __TVOS_PROHIBITED;
+- (MKOverlayView *)mapView:(MKMapView *)mapView viewForOverlay:(id <MKOverlay>)overlay API_DEPRECATED_WITH_REPLACEMENT("-mapView:rendererForOverlay:", ios(4.0, 13.0)) API_UNAVAILABLE(macos, tvos, watchos);
 // Called after the provided overlay views have been added and positioned in the map.
 // Prefer -mapView:didAddOverlayRenderers:
-- (void)mapView:(MKMapView *)mapView didAddOverlayViews:(NSArray *)overlayViews NS_DEPRECATED_IOS(4_0, 7_0) __TVOS_PROHIBITED;
+- (void)mapView:(MKMapView *)mapView didAddOverlayViews:(NSArray *)overlayViews API_DEPRECATED_WITH_REPLACEMENT("-mapView:didAddOverlayRenderers:", ios(4.0, 13.0)) API_UNAVAILABLE(macos, tvos, watchos);
 #endif
 
 // Return nil for default MKClusterAnnotation, it is illegal to return a cluster annotation not containing the identical array of member annotations given.
-- (MKClusterAnnotation *)mapView:(MKMapView *)mapView clusterAnnotationForMemberAnnotations:(NSArray<id<MKAnnotation>>*)memberAnnotations API_AVAILABLE(mac(10.13), ios(mac(10.13))) __TVOS_AVAILABLE(11_0) __WATCHOS_PROHIBITED;
+- (MKClusterAnnotation *)mapView:(MKMapView *)mapView clusterAnnotationForMemberAnnotations:(NSArray<id<MKAnnotation>>*)memberAnnotations NS_AVAILABLE(10_13, 11_0) __TVOS_AVAILABLE(11_0) API_UNAVAILABLE(watchos);
 
 @end
 
diff -ruN /tmp/64254-22290/MapKit.framework/Headers/MKMarkerAnnotationView.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKMarkerAnnotationView.h
--- /tmp/64254-22290/MapKit.framework/Headers/MKMarkerAnnotationView.h	2019-06-05 16:03:08.000000000 -0700
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKMarkerAnnotationView.h	2019-06-01 22:37:54.000000000 -0700
@@ -14,7 +14,7 @@
 
 NS_ASSUME_NONNULL_BEGIN
 
-NS_CLASS_AVAILABLE_IOS(11_0) __TVOS_AVAILABLE(11_0) __WATCHOS_PROHIBITED
+NS_CLASS_AVAILABLE_IOS(11_0) __TVOS_AVAILABLE(11_0) API_UNAVAILABLE(watchos)
 @interface MKMarkerAnnotationView : MKAnnotationView
 
 @property (nonatomic) MKFeatureVisibility titleVisibility;
diff -ruN /tmp/64254-22290/MapKit.framework/Headers/MKMultiPoint.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKMultiPoint.h
--- /tmp/64254-22290/MapKit.framework/Headers/MKMultiPoint.h	2019-06-05 16:03:08.000000000 -0700
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKMultiPoint.h	2019-06-01 22:37:53.000000000 -0700
@@ -12,7 +12,7 @@
 
 NS_ASSUME_NONNULL_BEGIN
 
-NS_CLASS_AVAILABLE(10_9, 4_0) __TVOS_AVAILABLE(9_2) __WATCHOS_PROHIBITED
+NS_CLASS_AVAILABLE(10_9, 4_0) __TVOS_AVAILABLE(9_2) API_UNAVAILABLE(watchos)
 @interface MKMultiPoint : MKShape
 
 - (MKMapPoint *)points NS_RETURNS_INNER_POINTER;
diff -ruN /tmp/64254-22290/MapKit.framework/Headers/MKMultiPolygon.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKMultiPolygon.h
--- /tmp/64254-22290/MapKit.framework/Headers/MKMultiPolygon.h	1969-12-31 16:00:00.000000000 -0800
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKMultiPolygon.h	2019-06-01 22:37:53.000000000 -0700
@@ -0,0 +1,23 @@
+//
+//  MKMultiPolygon.h
+//  MapKit
+//
+//  Copyright (c) 2019, Apple Inc. All rights reserved.
+//
+
+#import <MapKit/MKOverlay.h>
+#import <MapKit/MKPolygon.h>
+#import <MapKit/MKShape.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+API_AVAILABLE(ios(13.0), tvos(13.0), macos(10.15)) API_UNAVAILABLE(watchos)
+@interface MKMultiPolygon : MKShape <MKOverlay>
+
+- (instancetype)initWithPolygons:(NSArray<MKPolygon *> *)polygons NS_DESIGNATED_INITIALIZER;
+
+@property (nonatomic, readonly, copy) NSArray<MKPolygon *> *polygons;
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /tmp/64254-22290/MapKit.framework/Headers/MKMultiPolygonRenderer.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKMultiPolygonRenderer.h
--- /tmp/64254-22290/MapKit.framework/Headers/MKMultiPolygonRenderer.h	1969-12-31 16:00:00.000000000 -0800
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKMultiPolygonRenderer.h	2019-06-01 22:37:54.000000000 -0700
@@ -0,0 +1,22 @@
+//
+//  MKMultiPolygonRenderer.h
+//  MapKit
+//
+//  Copyright (c) 2019, Apple Inc. All rights reserved.
+//
+
+#import <MapKit/MKMultiPolygon.h>
+#import <MapKit/MKOverlayPathRenderer.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+API_AVAILABLE(ios(13.0), tvos(13.0), macos(10.15)) API_UNAVAILABLE(watchos)
+@interface MKMultiPolygonRenderer : MKOverlayPathRenderer
+
+- (instancetype)initWithMultiPolygon:(MKMultiPolygon *)multiPolygon;
+
+@property (nonatomic, readonly) MKMultiPolygon *multiPolygon;
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /tmp/64254-22290/MapKit.framework/Headers/MKMultiPolyline.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKMultiPolyline.h
--- /tmp/64254-22290/MapKit.framework/Headers/MKMultiPolyline.h	1969-12-31 16:00:00.000000000 -0800
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKMultiPolyline.h	2019-06-01 22:37:54.000000000 -0700
@@ -0,0 +1,23 @@
+//
+//  MKMultiPolyline.h
+//  MapKit
+//
+//  Copyright (c) 2019, Apple Inc. All rights reserved.
+//
+
+#import <MapKit/MKOverlay.h>
+#import <MapKit/MKPolyline.h>
+#import <MapKit/MKShape.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+API_AVAILABLE(ios(13.0), tvos(13.0), macos(10.15)) API_UNAVAILABLE(watchos)
+@interface MKMultiPolyline : MKShape <MKOverlay>
+
+- (instancetype)initWithPolylines:(NSArray<MKPolyline *> *)polylines NS_DESIGNATED_INITIALIZER;
+
+@property (nonatomic, readonly, copy) NSArray<MKPolyline *> *polylines;
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /tmp/64254-22290/MapKit.framework/Headers/MKMultiPolylineRenderer.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKMultiPolylineRenderer.h
--- /tmp/64254-22290/MapKit.framework/Headers/MKMultiPolylineRenderer.h	1969-12-31 16:00:00.000000000 -0800
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKMultiPolylineRenderer.h	2019-06-01 22:37:54.000000000 -0700
@@ -0,0 +1,22 @@
+//
+//  MKMultiPolylineRenderer.h
+//  MapKit
+//
+//  Copyright (c) 2019, Apple Inc. All rights reserved.
+//
+
+#import <MapKit/MKMultiPolyline.h>
+#import <MapKit/MKOverlayPathRenderer.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+API_AVAILABLE(ios(13.0), tvos(13.0), macos(10.15)) API_UNAVAILABLE(watchos)
+@interface MKMultiPolylineRenderer : MKOverlayPathRenderer
+
+- (instancetype)initWithMultiPolyline:(MKMultiPolyline *)multiPolyline;
+
+@property (nonatomic, readonly) MKMultiPolyline *multiPolyline;
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /tmp/64254-22290/MapKit.framework/Headers/MKOverlay.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKOverlay.h
--- /tmp/64254-22290/MapKit.framework/Headers/MKOverlay.h	2019-06-05 16:03:08.000000000 -0700
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKOverlay.h	2019-06-01 22:37:53.000000000 -0700
@@ -12,7 +12,7 @@
 
 NS_ASSUME_NONNULL_BEGIN
 
-__WATCHOS_PROHIBITED
+API_AVAILABLE(ios(4.0), tvos(9.2), macos(10.9)) API_UNAVAILABLE(watchos)
 @protocol MKOverlay <MKAnnotation>
 @required
 
@@ -29,7 +29,7 @@
 - (BOOL)intersectsMapRect:(MKMapRect)mapRect;
 
 // If this method is implemented and returns YES, MKMapView may use it as a hint to skip loading or drawing the built in map content in the area covered by this overlay.
-- (BOOL)canReplaceMapContent API_AVAILABLE(mac(10.9), ios(mac(10.9)));
+- (BOOL)canReplaceMapContent NS_AVAILABLE(10_9, 7_0);
 
 @end
 
diff -ruN /tmp/64254-22290/MapKit.framework/Headers/MKOverlayPathRenderer.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKOverlayPathRenderer.h
--- /tmp/64254-22290/MapKit.framework/Headers/MKOverlayPathRenderer.h	2019-06-05 16:03:08.000000000 -0700
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKOverlayPathRenderer.h	2019-06-01 22:37:54.000000000 -0700
@@ -15,7 +15,7 @@
 
 NS_ASSUME_NONNULL_BEGIN
 
-NS_CLASS_AVAILABLE(10_9, 7_0) __TVOS_AVAILABLE(9_2) __WATCHOS_PROHIBITED
+NS_CLASS_AVAILABLE(10_9, 7_0) __TVOS_AVAILABLE(9_2) API_UNAVAILABLE(watchos)
 @interface MKOverlayPathRenderer : MKOverlayRenderer
 
 #if TARGET_OS_IPHONE
@@ -33,6 +33,16 @@
 @property CGFloat lineDashPhase; // defaults to 0
 @property (copy, nullable) NSArray<NSNumber *> *lineDashPattern; // defaults to nil
 
+/*
+ For renderers which support vector drawing, controls whether the overlay is rendered
+ as a bitmap when being composited with the map.
+
+ When false (the default), the overlay will be rendered as vector geometry whenever possible.
+ Note that certain geometry or configurations may force rasterization even when the value
+ of this property is false.
+ */
+@property (nonatomic, assign) BOOL shouldRasterize API_AVAILABLE(ios(13.0), tvos(13.0), macos(10.15)) API_UNAVAILABLE(watchos);
+
 // subclassers should override this to create a path and then set it on
 // themselves with self.path = newPath;
 - (void)createPath;
diff -ruN /tmp/64254-22290/MapKit.framework/Headers/MKOverlayPathView.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKOverlayPathView.h
--- /tmp/64254-22290/MapKit.framework/Headers/MKOverlayPathView.h	2019-06-05 16:03:08.000000000 -0700
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKOverlayPathView.h	2019-06-01 22:37:54.000000000 -0700
@@ -14,7 +14,7 @@
 #import <MapKit/MKOverlayView.h>
 
 // Prefer MKOverlayPathRenderer
-NS_CLASS_AVAILABLE(NA, 4_0) __TVOS_PROHIBITED __WATCHOS_PROHIBITED
+API_DEPRECATED_WITH_REPLACEMENT("MKOverlayPathRenderer", ios(4.0, 13.0)) API_UNAVAILABLE(macos, tvos, watchos)
 @interface MKOverlayPathView : MKOverlayView
 
 @property (strong) UIColor *fillColor NS_DEPRECATED_IOS(4_0, 7_0);
diff -ruN /tmp/64254-22290/MapKit.framework/Headers/MKOverlayRenderer.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKOverlayRenderer.h
--- /tmp/64254-22290/MapKit.framework/Headers/MKOverlayRenderer.h	2019-06-05 16:03:08.000000000 -0700
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKOverlayRenderer.h	2019-06-01 22:37:54.000000000 -0700
@@ -11,7 +11,7 @@
 
 NS_ASSUME_NONNULL_BEGIN
 
-NS_CLASS_AVAILABLE(10_9, 7_0) __TVOS_AVAILABLE(9_2) __WATCHOS_PROHIBITED
+NS_CLASS_AVAILABLE(10_9, 7_0) __TVOS_AVAILABLE(9_2) API_UNAVAILABLE(watchos)
 @interface MKOverlayRenderer : NSObject
 
 - (instancetype)initWithOverlay:(id <MKOverlay>)overlay NS_DESIGNATED_INITIALIZER;
@@ -45,15 +45,15 @@
 - (void)setNeedsDisplayInMapRect:(MKMapRect)mapRect
                        zoomScale:(MKZoomScale)zoomScale;
 
-@property CGFloat alpha;
+@property (atomic) CGFloat alpha;
 
-@property (readonly) CGFloat contentScaleFactor;
+@property (atomic, readonly) CGFloat contentScaleFactor;
 
 @end
 
 // Road widths are typically not drawn to scale on the map.  This function
 // returns the approximate width in points of roads at the specified zoomScale.
 // The result of this function is suitable for use with CGContextSetLineWidth.
-MK_EXTERN CGFloat MKRoadWidthAtZoomScale(MKZoomScale zoomScale) API_AVAILABLE(mac(10.9), ios(mac(10.9))) __TVOS_AVAILABLE(9_2) __WATCHOS_PROHIBITED;
+MK_EXTERN CGFloat MKRoadWidthAtZoomScale(MKZoomScale zoomScale) NS_AVAILABLE(10_9, 4_0) __TVOS_AVAILABLE(9_2) API_UNAVAILABLE(watchos);
 
 NS_ASSUME_NONNULL_END
diff -ruN /tmp/64254-22290/MapKit.framework/Headers/MKOverlayView.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKOverlayView.h
--- /tmp/64254-22290/MapKit.framework/Headers/MKOverlayView.h	2019-06-05 16:03:08.000000000 -0700
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKOverlayView.h	2019-06-01 22:37:55.000000000 -0700
@@ -15,7 +15,7 @@
 
 
 // Prefer MKOverlayRenderer
-NS_CLASS_AVAILABLE(NA, 4_0) __TVOS_PROHIBITED __WATCHOS_PROHIBITED
+API_DEPRECATED_WITH_REPLACEMENT("MKOverlayRenderer", ios(4.0, 13.0)) API_UNAVAILABLE(macos, tvos, watchos)
 @interface MKOverlayView : UIView
 
 - (instancetype)initWithOverlay:(id <MKOverlay>)overlay NS_DESIGNATED_INITIALIZER NS_DEPRECATED_IOS(4_0, 7_0);
@@ -52,6 +52,6 @@
 // Road widths are typically not drawn to scale on the map.  This function
 // returns the approximate width in points of roads at the specified zoomScale.
 // The result of this function is suitable for use with CGContextSetLineWidth.
-MK_EXTERN CGFloat MKRoadWidthAtZoomScale(MKZoomScale zoomScale) API_AVAILABLE(mac(10.9), ios(mac(10.9))) __WATCHOS_PROHIBITED;
+MK_EXTERN CGFloat MKRoadWidthAtZoomScale(MKZoomScale zoomScale) NS_AVAILABLE(10_9, 4_0) API_UNAVAILABLE(watchos);
 
 #endif // MK_SUPPORTS_VIEW_CLASSES
diff -ruN /tmp/64254-22290/MapKit.framework/Headers/MKPinAnnotationView.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKPinAnnotationView.h
--- /tmp/64254-22290/MapKit.framework/Headers/MKPinAnnotationView.h	2019-06-05 16:03:08.000000000 -0700
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKPinAnnotationView.h	2019-06-01 22:37:55.000000000 -0700
@@ -15,32 +15,32 @@
     MKPinAnnotationColorRed = 0,
     MKPinAnnotationColorGreen,
     MKPinAnnotationColorPurple
-} NS_ENUM_DEPRECATED(10_9, 10_11, 3_0, 9_0, "Use MKPinAnnotationView's pinTintColor instead") __TVOS_PROHIBITED __WATCHOS_PROHIBITED;
+} NS_ENUM_DEPRECATED(10_9, 10_11, 3_0, 9_0, "Use MKPinAnnotationView's pinTintColor instead") API_UNAVAILABLE(tvos) API_UNAVAILABLE(watchos);
 
 NS_ASSUME_NONNULL_BEGIN
 
-NS_CLASS_AVAILABLE(10_9, 3_0) __TVOS_AVAILABLE(9_2) __WATCHOS_PROHIBITED
+NS_CLASS_AVAILABLE(10_9, 3_0) __TVOS_AVAILABLE(9_2) API_UNAVAILABLE(watchos)
 @interface MKPinAnnotationView : MKAnnotationView
 
 #if TARGET_OS_IPHONE
-+ (UIColor *)redPinColor API_AVAILABLE(mac(10.11), ios(mac(10.11)));
-+ (UIColor *)greenPinColor API_AVAILABLE(mac(10.11), ios(mac(10.11)));
-+ (UIColor *)purplePinColor API_AVAILABLE(mac(10.11), ios(mac(10.11)));
++ (UIColor *)redPinColor NS_AVAILABLE(10_11, 9_0);
++ (UIColor *)greenPinColor NS_AVAILABLE(10_11, 9_0);
++ (UIColor *)purplePinColor NS_AVAILABLE(10_11, 9_0);
 #else
-+ (NSColor *)redPinColor API_AVAILABLE(mac(10.11), ios(mac(10.11)));
-+ (NSColor *)greenPinColor API_AVAILABLE(mac(10.11), ios(mac(10.11)));
-+ (NSColor *)purplePinColor API_AVAILABLE(mac(10.11), ios(mac(10.11)));
++ (NSColor *)redPinColor NS_AVAILABLE(10_11, 9_0);
++ (NSColor *)greenPinColor NS_AVAILABLE(10_11, 9_0);
++ (NSColor *)purplePinColor NS_AVAILABLE(10_11, 9_0);
 #endif
 
 #if TARGET_OS_IPHONE
-@property (NS_NONATOMIC_IOSONLY, strong, null_resettable) UIColor *pinTintColor API_AVAILABLE(mac(10.11), ios(mac(10.11))) UI_APPEARANCE_SELECTOR;
+@property (NS_NONATOMIC_IOSONLY, strong, null_resettable) UIColor *pinTintColor NS_AVAILABLE(10_11, 9_0) UI_APPEARANCE_SELECTOR;
 #else
-@property (NS_NONATOMIC_IOSONLY, strong, null_resettable) NSColor *pinTintColor API_AVAILABLE(mac(10.11), ios(mac(10.11)));
+@property (NS_NONATOMIC_IOSONLY, strong, null_resettable) NSColor *pinTintColor NS_AVAILABLE(10_11, 9_0);
 #endif
 
 @property (nonatomic) BOOL animatesDrop;
 
-@property (nonatomic) MKPinAnnotationColor pinColor NS_DEPRECATED(10_9, 10_11, 3_0, 9_0, "Use pinTintColor instead") __TVOS_PROHIBITED;
+@property (nonatomic) MKPinAnnotationColor pinColor NS_DEPRECATED(10_9, 10_11, 3_0, 9_0, "Use pinTintColor instead") API_UNAVAILABLE(tvos);
 
 @end
 
diff -ruN /tmp/64254-22290/MapKit.framework/Headers/MKPlacemark.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKPlacemark.h
--- /tmp/64254-22290/MapKit.framework/Headers/MKPlacemark.h	2019-06-05 16:03:08.000000000 -0700
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKPlacemark.h	2019-06-01 22:37:53.000000000 -0700
@@ -16,7 +16,7 @@
 NS_CLASS_AVAILABLE(10_9, 3_0) __TVOS_AVAILABLE(9_2)
 @interface MKPlacemark : CLPlacemark <MKAnnotation>
 
-- (instancetype)initWithCoordinate:(CLLocationCoordinate2D)coordinate API_AVAILABLE(mac(10.12), ios(mac(10.12))) __TVOS_AVAILABLE(10_0) __WATCHOS_AVAILABLE(3_0);
+- (instancetype)initWithCoordinate:(CLLocationCoordinate2D)coordinate NS_AVAILABLE(10_12, 10_0) __TVOS_AVAILABLE(10_0) __WATCHOS_AVAILABLE(3_0);
 
 // An address dictionary is a dictionary in the same form as returned by 
 // ABRecordCopyValue(person, kABPersonAddressProperty).
@@ -24,7 +24,7 @@
                  addressDictionary:(nullable NSDictionary<NSString *, id> *)addressDictionary;
 
 - (instancetype)initWithCoordinate:(CLLocationCoordinate2D)coordinate
-                 postalAddress:(nonnull CNPostalAddress *)postalAddress API_AVAILABLE(mac(10.12), ios(mac(10.12))) __WATCHOS_AVAILABLE(3_0) __TVOS_UNAVAILABLE;
+                 postalAddress:(nonnull CNPostalAddress *)postalAddress NS_AVAILABLE(10_12, 10_0) __WATCHOS_AVAILABLE(3_0) __TVOS_UNAVAILABLE;
 
 // To create an MKPlacemark from a CLPlacemark, call [MKPlacemark initWithPlacemark:] passing the CLPlacemark instance that is returned by CLGeocoder.
 // See CLGeocoder.h and CLPlacemark.h in CoreLocation for more information.
diff -ruN /tmp/64254-22290/MapKit.framework/Headers/MKPointAnnotation.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKPointAnnotation.h
--- /tmp/64254-22290/MapKit.framework/Headers/MKPointAnnotation.h	2019-06-05 16:03:08.000000000 -0700
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKPointAnnotation.h	2019-06-01 22:37:53.000000000 -0700
@@ -12,9 +12,13 @@
 
 NS_ASSUME_NONNULL_BEGIN
 
-NS_CLASS_AVAILABLE(10_9, 4_0) __TVOS_AVAILABLE(9_2) __WATCHOS_PROHIBITED
+NS_CLASS_AVAILABLE(10_9, 4_0) __TVOS_AVAILABLE(9_2) API_UNAVAILABLE(watchos)
 @interface MKPointAnnotation : MKShape
 
+- (instancetype)init NS_DESIGNATED_INITIALIZER;
+- (instancetype)initWithCoordinate:(CLLocationCoordinate2D)coordinate NS_REFINED_FOR_SWIFT API_AVAILABLE(ios(13.0), tvos(13.0), macos(10.15)) API_UNAVAILABLE(watchos);
+- (instancetype)initWithCoordinate:(CLLocationCoordinate2D)coordinate title:(nullable NSString *)title subtitle:(nullable NSString *)subtitle NS_REFINED_FOR_SWIFT API_AVAILABLE(ios(13.0), tvos(13.0), macos(10.15)) API_UNAVAILABLE(watchos);
+
 @property (nonatomic, assign) CLLocationCoordinate2D coordinate;
 
 @end
diff -ruN /tmp/64254-22290/MapKit.framework/Headers/MKPointOfInterestCategory.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKPointOfInterestCategory.h
--- /tmp/64254-22290/MapKit.framework/Headers/MKPointOfInterestCategory.h	1969-12-31 16:00:00.000000000 -0800
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKPointOfInterestCategory.h	2019-06-01 22:39:38.000000000 -0700
@@ -0,0 +1,53 @@
+//
+//  MKPointOfInterestCategory.h
+//  MapKit
+//
+//  Copyright (c) 2019, Apple Inc. All rights reserved.
+//
+
+#import <MapKit/MKFoundation.h>
+
+typedef NSString * MKPointOfInterestCategory NS_TYPED_ENUM;
+
+MK_EXTERN MKPointOfInterestCategory const MKPointOfInterestCategoryAirport API_AVAILABLE(ios(13.0), macos(10.15), tvos(13.0)) API_UNAVAILABLE(watchos);
+MK_EXTERN MKPointOfInterestCategory const MKPointOfInterestCategoryAmusementPark API_AVAILABLE(ios(13.0), macos(10.15), tvos(13.0)) API_UNAVAILABLE(watchos);
+MK_EXTERN MKPointOfInterestCategory const MKPointOfInterestCategoryAquarium API_AVAILABLE(ios(13.0), macos(10.15), tvos(13.0)) API_UNAVAILABLE(watchos);
+MK_EXTERN MKPointOfInterestCategory const MKPointOfInterestCategoryATM NS_SWIFT_NAME(atm) API_AVAILABLE(ios(13.0), macos(10.15), tvos(13.0)) API_UNAVAILABLE(watchos);
+MK_EXTERN MKPointOfInterestCategory const MKPointOfInterestCategoryBakery API_AVAILABLE(ios(13.0), macos(10.15), tvos(13.0)) API_UNAVAILABLE(watchos);
+MK_EXTERN MKPointOfInterestCategory const MKPointOfInterestCategoryBank API_AVAILABLE(ios(13.0), macos(10.15), tvos(13.0)) API_UNAVAILABLE(watchos);
+MK_EXTERN MKPointOfInterestCategory const MKPointOfInterestCategoryBeach API_AVAILABLE(ios(13.0), macos(10.15), tvos(13.0)) API_UNAVAILABLE(watchos);
+MK_EXTERN MKPointOfInterestCategory const MKPointOfInterestCategoryBrewery API_AVAILABLE(ios(13.0), macos(10.15), tvos(13.0)) API_UNAVAILABLE(watchos);
+MK_EXTERN MKPointOfInterestCategory const MKPointOfInterestCategoryCafe API_AVAILABLE(ios(13.0), macos(10.15), tvos(13.0)) API_UNAVAILABLE(watchos);
+MK_EXTERN MKPointOfInterestCategory const MKPointOfInterestCategoryCampground API_AVAILABLE(ios(13.0), macos(10.15), tvos(13.0)) API_UNAVAILABLE(watchos);
+MK_EXTERN MKPointOfInterestCategory const MKPointOfInterestCategoryCarRental API_AVAILABLE(ios(13.0), macos(10.15), tvos(13.0)) API_UNAVAILABLE(watchos);
+MK_EXTERN MKPointOfInterestCategory const MKPointOfInterestCategoryEVCharger API_AVAILABLE(ios(13.0), macos(10.15), tvos(13.0)) API_UNAVAILABLE(watchos);
+MK_EXTERN MKPointOfInterestCategory const MKPointOfInterestCategoryFireStation API_AVAILABLE(ios(13.0), macos(10.15), tvos(13.0)) API_UNAVAILABLE(watchos);
+MK_EXTERN MKPointOfInterestCategory const MKPointOfInterestCategoryFitnessCenter API_AVAILABLE(ios(13.0), macos(10.15), tvos(13.0)) API_UNAVAILABLE(watchos);
+MK_EXTERN MKPointOfInterestCategory const MKPointOfInterestCategoryFoodMarket API_AVAILABLE(ios(13.0), macos(10.15), tvos(13.0)) API_UNAVAILABLE(watchos);
+MK_EXTERN MKPointOfInterestCategory const MKPointOfInterestCategoryGasStation API_AVAILABLE(ios(13.0), macos(10.15), tvos(13.0)) API_UNAVAILABLE(watchos);
+MK_EXTERN MKPointOfInterestCategory const MKPointOfInterestCategoryHospital API_AVAILABLE(ios(13.0), macos(10.15), tvos(13.0)) API_UNAVAILABLE(watchos);
+MK_EXTERN MKPointOfInterestCategory const MKPointOfInterestCategoryHotel API_AVAILABLE(ios(13.0), macos(10.15), tvos(13.0)) API_UNAVAILABLE(watchos);
+MK_EXTERN MKPointOfInterestCategory const MKPointOfInterestCategoryLaundry API_AVAILABLE(ios(13.0), macos(10.15), tvos(13.0)) API_UNAVAILABLE(watchos);
+MK_EXTERN MKPointOfInterestCategory const MKPointOfInterestCategoryLibrary API_AVAILABLE(ios(13.0), macos(10.15), tvos(13.0)) API_UNAVAILABLE(watchos);
+MK_EXTERN MKPointOfInterestCategory const MKPointOfInterestCategoryMarina API_AVAILABLE(ios(13.0), macos(10.15), tvos(13.0)) API_UNAVAILABLE(watchos);
+MK_EXTERN MKPointOfInterestCategory const MKPointOfInterestCategoryMovieTheater API_AVAILABLE(ios(13.0), macos(10.15), tvos(13.0)) API_UNAVAILABLE(watchos);
+MK_EXTERN MKPointOfInterestCategory const MKPointOfInterestCategoryMuseum API_AVAILABLE(ios(13.0), macos(10.15), tvos(13.0)) API_UNAVAILABLE(watchos);
+MK_EXTERN MKPointOfInterestCategory const MKPointOfInterestCategoryNationalPark API_AVAILABLE(ios(13.0), macos(10.15), tvos(13.0)) API_UNAVAILABLE(watchos);
+MK_EXTERN MKPointOfInterestCategory const MKPointOfInterestCategoryNightlife API_AVAILABLE(ios(13.0), macos(10.15), tvos(13.0)) API_UNAVAILABLE(watchos);
+MK_EXTERN MKPointOfInterestCategory const MKPointOfInterestCategoryPark API_AVAILABLE(ios(13.0), macos(10.15), tvos(13.0)) API_UNAVAILABLE(watchos);
+MK_EXTERN MKPointOfInterestCategory const MKPointOfInterestCategoryParking API_AVAILABLE(ios(13.0), macos(10.15), tvos(13.0)) API_UNAVAILABLE(watchos);
+MK_EXTERN MKPointOfInterestCategory const MKPointOfInterestCategoryPharmacy API_AVAILABLE(ios(13.0), macos(10.15), tvos(13.0)) API_UNAVAILABLE(watchos);
+MK_EXTERN MKPointOfInterestCategory const MKPointOfInterestCategoryPlayground API_AVAILABLE(ios(13.0), macos(10.15), tvos(13.0)) API_UNAVAILABLE(watchos);
+MK_EXTERN MKPointOfInterestCategory const MKPointOfInterestCategoryPolice API_AVAILABLE(ios(13.0), macos(10.15), tvos(13.0)) API_UNAVAILABLE(watchos);
+MK_EXTERN MKPointOfInterestCategory const MKPointOfInterestCategoryPostOffice API_AVAILABLE(ios(13.0), macos(10.15), tvos(13.0)) API_UNAVAILABLE(watchos);
+MK_EXTERN MKPointOfInterestCategory const MKPointOfInterestCategoryPublicTransport API_AVAILABLE(ios(13.0), macos(10.15), tvos(13.0)) API_UNAVAILABLE(watchos);
+MK_EXTERN MKPointOfInterestCategory const MKPointOfInterestCategoryReligiousSite API_AVAILABLE(ios(13.0), macos(10.15), tvos(13.0)) API_UNAVAILABLE(watchos);
+MK_EXTERN MKPointOfInterestCategory const MKPointOfInterestCategoryRestaurant API_AVAILABLE(ios(13.0), macos(10.15), tvos(13.0)) API_UNAVAILABLE(watchos);
+MK_EXTERN MKPointOfInterestCategory const MKPointOfInterestCategoryRestroom API_AVAILABLE(ios(13.0), macos(10.15), tvos(13.0)) API_UNAVAILABLE(watchos);
+MK_EXTERN MKPointOfInterestCategory const MKPointOfInterestCategorySchool API_AVAILABLE(ios(13.0), macos(10.15), tvos(13.0)) API_UNAVAILABLE(watchos);
+MK_EXTERN MKPointOfInterestCategory const MKPointOfInterestCategoryStadium API_AVAILABLE(ios(13.0), macos(10.15), tvos(13.0)) API_UNAVAILABLE(watchos);
+MK_EXTERN MKPointOfInterestCategory const MKPointOfInterestCategoryStore API_AVAILABLE(ios(13.0), macos(10.15), tvos(13.0)) API_UNAVAILABLE(watchos);
+MK_EXTERN MKPointOfInterestCategory const MKPointOfInterestCategoryTheater API_AVAILABLE(ios(13.0), macos(10.15), tvos(13.0)) API_UNAVAILABLE(watchos);
+MK_EXTERN MKPointOfInterestCategory const MKPointOfInterestCategoryUniversity API_AVAILABLE(ios(13.0), macos(10.15), tvos(13.0)) API_UNAVAILABLE(watchos);
+MK_EXTERN MKPointOfInterestCategory const MKPointOfInterestCategoryWinery API_AVAILABLE(ios(13.0), macos(10.15), tvos(13.0)) API_UNAVAILABLE(watchos);
+MK_EXTERN MKPointOfInterestCategory const MKPointOfInterestCategoryZoo API_AVAILABLE(ios(13.0), macos(10.15), tvos(13.0)) API_UNAVAILABLE(watchos);
diff -ruN /tmp/64254-22290/MapKit.framework/Headers/MKPointOfInterestFilter.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKPointOfInterestFilter.h
--- /tmp/64254-22290/MapKit.framework/Headers/MKPointOfInterestFilter.h	1969-12-31 16:00:00.000000000 -0800
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKPointOfInterestFilter.h	2019-06-01 22:37:54.000000000 -0700
@@ -0,0 +1,27 @@
+//
+//  MKPointOfInterestFilter.h
+//  MapKit
+//
+//  Copyright (c) 2019, Apple Inc. All rights reserved.
+//
+
+#import <MapKit/MKFoundation.h>
+#import <MapKit/MKPointOfInterestCategory.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+API_AVAILABLE(ios(13.0), tvos(13.0), macos(10.15)) API_UNAVAILABLE(watchos)
+@interface MKPointOfInterestFilter : NSObject <NSSecureCoding, NSCopying>
+
+@property (nonatomic, class, readonly) MKPointOfInterestFilter *filterIncludingAllCategories;
+@property (nonatomic, class, readonly) MKPointOfInterestFilter *filterExcludingAllCategories;
+
+- (instancetype)initIncludingCategories:(NSArray<MKPointOfInterestCategory> *)categories NS_DESIGNATED_INITIALIZER;
+- (instancetype)initExcludingCategories:(NSArray<MKPointOfInterestCategory> *)categories NS_DESIGNATED_INITIALIZER;
+
+- (BOOL)includesCategory:(MKPointOfInterestCategory)category;
+- (BOOL)excludesCategory:(MKPointOfInterestCategory)category;
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /tmp/64254-22290/MapKit.framework/Headers/MKPolygon.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKPolygon.h
--- /tmp/64254-22290/MapKit.framework/Headers/MKPolygon.h	2019-06-05 16:03:07.000000000 -0700
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKPolygon.h	2019-06-01 22:37:53.000000000 -0700
@@ -11,7 +11,7 @@
 
 NS_ASSUME_NONNULL_BEGIN
 
-NS_CLASS_AVAILABLE(10_9, 4_0) __TVOS_AVAILABLE(9_2) __WATCHOS_PROHIBITED
+NS_CLASS_AVAILABLE(10_9, 4_0) __TVOS_AVAILABLE(9_2) API_UNAVAILABLE(watchos)
 @interface MKPolygon : MKMultiPoint <MKOverlay>
 
 + (instancetype)polygonWithPoints:(const MKMapPoint *)points count:(NSUInteger)count;
@@ -20,7 +20,7 @@
 + (instancetype)polygonWithCoordinates:(const CLLocationCoordinate2D *)coords count:(NSUInteger)count;
 + (instancetype)polygonWithCoordinates:(const CLLocationCoordinate2D *)coords count:(NSUInteger)count interiorPolygons:(nullable NSArray<MKPolygon *> *)interiorPolygons;
 
-@property (readonly, nullable) NSArray<MKPolygon *> *interiorPolygons;
+@property (atomic, readonly, nullable) NSArray<MKPolygon *> *interiorPolygons;
 
 @end
 
diff -ruN /tmp/64254-22290/MapKit.framework/Headers/MKPolygonRenderer.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKPolygonRenderer.h
--- /tmp/64254-22290/MapKit.framework/Headers/MKPolygonRenderer.h	2019-06-05 16:03:08.000000000 -0700
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKPolygonRenderer.h	2019-06-01 22:37:53.000000000 -0700
@@ -10,7 +10,7 @@
 
 NS_ASSUME_NONNULL_BEGIN
 
-NS_CLASS_AVAILABLE(10_9, 7_0) __TVOS_AVAILABLE(9_2) __WATCHOS_PROHIBITED
+NS_CLASS_AVAILABLE(10_9, 7_0) __TVOS_AVAILABLE(9_2) API_UNAVAILABLE(watchos)
 @interface MKPolygonRenderer : MKOverlayPathRenderer
 
 - (instancetype)initWithPolygon:(MKPolygon *)polygon;
diff -ruN /tmp/64254-22290/MapKit.framework/Headers/MKPolygonView.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKPolygonView.h
--- /tmp/64254-22290/MapKit.framework/Headers/MKPolygonView.h	2019-06-05 16:03:08.000000000 -0700
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKPolygonView.h	2019-06-01 22:37:54.000000000 -0700
@@ -13,7 +13,7 @@
 #import <MapKit/MKOverlayPathView.h>
 
 // Prefer MKPolygonRenderer
-NS_CLASS_AVAILABLE(NA, 4_0) __TVOS_PROHIBITED __WATCHOS_PROHIBITED
+API_DEPRECATED_WITH_REPLACEMENT("MKPolygonRenderer", ios(4.0, 13.0)) API_UNAVAILABLE(macos, tvos, watchos)
 @interface MKPolygonView : MKOverlayPathView
 
 - (instancetype)initWithPolygon:(MKPolygon *)polygon NS_DEPRECATED_IOS(4_0, 7_0);
diff -ruN /tmp/64254-22290/MapKit.framework/Headers/MKPolyline.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKPolyline.h
--- /tmp/64254-22290/MapKit.framework/Headers/MKPolyline.h	2019-06-05 16:03:07.000000000 -0700
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKPolyline.h	2019-06-01 22:37:55.000000000 -0700
@@ -11,7 +11,7 @@
 
 NS_ASSUME_NONNULL_BEGIN
 
-NS_CLASS_AVAILABLE(10_9, 4_0) __TVOS_AVAILABLE(9_2) __WATCHOS_PROHIBITED
+NS_CLASS_AVAILABLE(10_9, 4_0) __TVOS_AVAILABLE(9_2) API_UNAVAILABLE(watchos)
 @interface MKPolyline : MKMultiPoint <MKOverlay>
 
 + (instancetype)polylineWithPoints:(const MKMapPoint *)points count:(NSUInteger)count;
diff -ruN /tmp/64254-22290/MapKit.framework/Headers/MKPolylineRenderer.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKPolylineRenderer.h
--- /tmp/64254-22290/MapKit.framework/Headers/MKPolylineRenderer.h	2019-06-05 16:03:08.000000000 -0700
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKPolylineRenderer.h	2019-06-01 22:37:55.000000000 -0700
@@ -11,7 +11,7 @@
 
 NS_ASSUME_NONNULL_BEGIN
 
-NS_CLASS_AVAILABLE(10_9, 7_0) __TVOS_AVAILABLE(9_2) __WATCHOS_PROHIBITED
+NS_CLASS_AVAILABLE(10_9, 7_0) __TVOS_AVAILABLE(9_2) API_UNAVAILABLE(watchos)
 @interface MKPolylineRenderer : MKOverlayPathRenderer
 
 - (instancetype)initWithPolyline:(MKPolyline *)polyline;
diff -ruN /tmp/64254-22290/MapKit.framework/Headers/MKPolylineView.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKPolylineView.h
--- /tmp/64254-22290/MapKit.framework/Headers/MKPolylineView.h	2019-06-05 16:03:08.000000000 -0700
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKPolylineView.h	2019-06-01 22:37:53.000000000 -0700
@@ -15,7 +15,7 @@
 #import <MapKit/MKOverlayPathView.h>
 
 // Prefer MKPolylineRenderer
-NS_CLASS_AVAILABLE(NA, 4_0) __TVOS_PROHIBITED __WATCHOS_PROHIBITED
+API_DEPRECATED_WITH_REPLACEMENT("MKPolylineRenderer", ios(4.0, 13.0)) API_UNAVAILABLE(macos, tvos, watchos)
 @interface MKPolylineView : MKOverlayPathView
 
 - (instancetype)initWithPolyline:(MKPolyline *)polyline NS_DEPRECATED_IOS(4_0, 7_0);
diff -ruN /tmp/64254-22290/MapKit.framework/Headers/MKReverseGeocoder.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKReverseGeocoder.h
--- /tmp/64254-22290/MapKit.framework/Headers/MKReverseGeocoder.h	2019-06-05 16:03:08.000000000 -0700
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKReverseGeocoder.h	2019-06-01 22:37:53.000000000 -0700
@@ -15,7 +15,7 @@
 
 // MKReverseGeocoder is now deprecated.
 // Use CLGeocoder in CoreLocation instead.
-NS_CLASS_DEPRECATED(NA, NA, 3_0, 5_0) __TVOS_PROHIBITED __WATCHOS_PROHIBITED
+NS_CLASS_DEPRECATED(NA, NA, 3_0, 5_0) API_UNAVAILABLE(tvos, watchos)
 @interface MKReverseGeocoder : NSObject
 
 - (instancetype)initWithCoordinate:(CLLocationCoordinate2D)coordinate NS_DEPRECATED_IOS(3_0,5_0);
@@ -32,7 +32,7 @@
 
 @end
 
-NS_CLASS_DEPRECATED(NA, NA, 3_0, 5_0) __TVOS_PROHIBITED __WATCHOS_PROHIBITED
+NS_CLASS_DEPRECATED(NA, NA, 3_0, 5_0) API_UNAVAILABLE(tvos, watchos)
 @protocol MKReverseGeocoderDelegate <NSObject>
 @required
 - (void)reverseGeocoder:(MKReverseGeocoder *)geocoder didFindPlacemark:(MKPlacemark *)placemark NS_DEPRECATED_IOS(3_0,5_0);
diff -ruN /tmp/64254-22290/MapKit.framework/Headers/MKShape.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKShape.h
--- /tmp/64254-22290/MapKit.framework/Headers/MKShape.h	2019-06-05 16:03:08.000000000 -0700
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKShape.h	2019-06-01 22:37:54.000000000 -0700
@@ -10,7 +10,7 @@
 
 NS_ASSUME_NONNULL_BEGIN
 
-NS_CLASS_AVAILABLE(10_9, 4_0) __TVOS_AVAILABLE(9_2) __WATCHOS_PROHIBITED
+NS_CLASS_AVAILABLE(10_9, 4_0) __TVOS_AVAILABLE(9_2) API_UNAVAILABLE(watchos)
 @interface MKShape : NSObject <MKAnnotation>
 
 @property (nonatomic, copy, nullable) NSString *title;
diff -ruN /tmp/64254-22290/MapKit.framework/Headers/MKTileOverlay.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKTileOverlay.h
--- /tmp/64254-22290/MapKit.framework/Headers/MKTileOverlay.h	2019-06-05 16:03:08.000000000 -0700
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKTileOverlay.h	2019-06-01 22:37:54.000000000 -0700
@@ -11,20 +11,20 @@
 NS_ASSUME_NONNULL_BEGIN
 
 // MKTileOverlay represents a data source for raster image tiles in the spherical mercator projection (EPSG:3857).
-NS_CLASS_AVAILABLE(10_9, 7_0) __TVOS_AVAILABLE(9_2) __WATCHOS_PROHIBITED
+NS_CLASS_AVAILABLE(10_9, 7_0) __TVOS_AVAILABLE(9_2) API_UNAVAILABLE(watchos)
 @interface MKTileOverlay : NSObject <MKOverlay>
 
 - (instancetype)initWithURLTemplate:(nullable NSString *)URLTemplate NS_DESIGNATED_INITIALIZER; // URL template is a string where the substrings "{x}", "{y}", "{z}", and "{scale}" are replaced with values from a tile path to create a URL to load. For example: http://server/path?x={x}&y={y}&z={z}&scale={scale}.
 
-@property CGSize tileSize; // default is 256x256
+@property (atomic) CGSize tileSize; // default is 256x256
 
-@property (getter=isGeometryFlipped) BOOL geometryFlipped; // Default is NO. If NO, a tile at x=0, y=0 is the upper left, otherwise it is in the lower left.
+@property (atomic, getter=isGeometryFlipped) BOOL geometryFlipped; // Default is NO. If NO, a tile at x=0, y=0 is the upper left, otherwise it is in the lower left.
 
 // The minimum/maximum zoom level at which tile data is available for this overlay. A tile at level 0 covers the entire world, at level 1 it covers 1/4th of the world, at level 2 it covers 1/16th of the world, and so on.
-@property NSInteger minimumZ;
-@property NSInteger maximumZ;
+@property (atomic) NSInteger minimumZ;
+@property (atomic) NSInteger maximumZ;
 
-@property (readonly, nullable) NSString *URLTemplate;
+@property (atomic, readonly, nullable) NSString *URLTemplate;
 
 @property (nonatomic) BOOL canReplaceMapContent;
 
diff -ruN /tmp/64254-22290/MapKit.framework/Headers/MKTileOverlayRenderer.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKTileOverlayRenderer.h
--- /tmp/64254-22290/MapKit.framework/Headers/MKTileOverlayRenderer.h	2019-06-05 16:03:08.000000000 -0700
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKTileOverlayRenderer.h	2019-06-01 22:37:55.000000000 -0700
@@ -11,7 +11,7 @@
 
 NS_ASSUME_NONNULL_BEGIN
 
-NS_CLASS_AVAILABLE(10_9, 7_0) __TVOS_AVAILABLE(9_2) __WATCHOS_PROHIBITED
+NS_CLASS_AVAILABLE(10_9, 7_0) __TVOS_AVAILABLE(9_2) API_UNAVAILABLE(watchos)
 @interface MKTileOverlayRenderer : MKOverlayRenderer
 
 - (instancetype)initWithTileOverlay:(MKTileOverlay *)overlay;
diff -ruN /tmp/64254-22290/MapKit.framework/Headers/MKTypes.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKTypes.h
--- /tmp/64254-22290/MapKit.framework/Headers/MKTypes.h	2019-06-05 16:03:08.000000000 -0700
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKTypes.h	2019-06-01 22:37:53.000000000 -0700
@@ -16,7 +16,7 @@
     MKMapTypeSatelliteFlyover NS_ENUM_AVAILABLE(10_11, 9_0),
     MKMapTypeHybridFlyover NS_ENUM_AVAILABLE(10_11, 9_0),
     MKMapTypeMutedStandard NS_ENUM_AVAILABLE(10_13, 11_0) __TVOS_AVAILABLE(11_0),
-} NS_ENUM_AVAILABLE(10_9, 3_0) __TVOS_AVAILABLE(9_2) __WATCHOS_PROHIBITED;
+} NS_ENUM_AVAILABLE(10_9, 3_0) __TVOS_AVAILABLE(9_2) API_UNAVAILABLE(watchos);
 
 MK_EXTERN NSString *MKErrorDomain __TVOS_AVAILABLE(9_2);
 
@@ -25,13 +25,14 @@
     MKErrorServerFailure,
     MKErrorLoadingThrottled,
     MKErrorPlacemarkNotFound,
-    MKErrorDirectionsNotFound NS_ENUM_AVAILABLE(10_9, 7_0)
-} NS_ENUM_AVAILABLE(10_9, 3_0) __TVOS_AVAILABLE(9_2) __WATCHOS_PROHIBITED;
+    MKErrorDirectionsNotFound NS_ENUM_AVAILABLE(10_9, 7_0),
+    MKErrorDecodingFailed API_AVAILABLE(ios(13.0), tvos(13.0), macos(10.15)) API_UNAVAILABLE(watchos),
+} NS_ENUM_AVAILABLE(10_9, 3_0) __TVOS_AVAILABLE(9_2) API_UNAVAILABLE(watchos);
 
 typedef NS_ENUM(NSInteger, MKFeatureVisibility) {
     MKFeatureVisibilityAdaptive,
     MKFeatureVisibilityHidden,
     MKFeatureVisibilityVisible
-} NS_AVAILABLE_IOS(11_0) __TVOS_AVAILABLE(11_0) __WATCHOS_PROHIBITED;
+} API_AVAILABLE(ios(11.0), tvos(11.0)) API_UNAVAILABLE(macos, watchos);
 
 NS_ASSUME_NONNULL_END
diff -ruN /tmp/64254-22290/MapKit.framework/Headers/MKUserLocation.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKUserLocation.h
--- /tmp/64254-22290/MapKit.framework/Headers/MKUserLocation.h	2019-06-05 16:03:08.000000000 -0700
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKUserLocation.h	2019-06-01 22:37:55.000000000 -0700
@@ -13,7 +13,7 @@
 
 NS_ASSUME_NONNULL_BEGIN
 
-NS_CLASS_AVAILABLE(10_9, 3_0) __TVOS_AVAILABLE(9_2) __WATCHOS_PROHIBITED
+NS_CLASS_AVAILABLE(10_9, 3_0) __TVOS_AVAILABLE(9_2) API_UNAVAILABLE(watchos)
 @interface MKUserLocation : NSObject <MKAnnotation>
 
 // Returns YES if the user's location is being updated.
@@ -23,7 +23,7 @@
 @property (readonly, nonatomic, nullable) CLLocation *location;
 
 // Returns nil if not in MKUserTrackingModeFollowWithHeading
-@property (readonly, nonatomic, nullable) CLHeading *heading API_AVAILABLE(mac(10.9), ios(mac(10.9))) __TVOS_PROHIBITED;
+@property (readonly, nonatomic, nullable) CLHeading *heading NS_AVAILABLE(10_9, 5_0) API_UNAVAILABLE(tvos);
 
 // The title to be displayed for the user location annotation.
 @property (nonatomic, copy, nullable) NSString *title;
diff -ruN /tmp/64254-22290/MapKit.framework/Headers/MKUserTrackingBarButtonItem.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKUserTrackingBarButtonItem.h
--- /tmp/64254-22290/MapKit.framework/Headers/MKUserTrackingBarButtonItem.h	2019-06-05 16:03:08.000000000 -0700
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKUserTrackingBarButtonItem.h	2019-06-01 22:37:53.000000000 -0700
@@ -15,7 +15,7 @@
 
 NS_ASSUME_NONNULL_BEGIN
 
-NS_CLASS_AVAILABLE(NA, 5_0) __TVOS_PROHIBITED __WATCHOS_PROHIBITED
+NS_CLASS_AVAILABLE(NA, 5_0) API_UNAVAILABLE(tvos, watchos)
 @interface MKUserTrackingBarButtonItem : UIBarButtonItem
 
 - (instancetype)initWithMapView:(nullable MKMapView *)mapView NS_DESIGNATED_INITIALIZER;
diff -ruN /tmp/64254-22290/MapKit.framework/Headers/MKUserTrackingButton.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKUserTrackingButton.h
--- /tmp/64254-22290/MapKit.framework/Headers/MKUserTrackingButton.h	2019-06-05 16:03:07.000000000 -0700
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKUserTrackingButton.h	2019-06-01 22:37:54.000000000 -0700
@@ -11,7 +11,7 @@
 
 NS_ASSUME_NONNULL_BEGIN
 
-NS_CLASS_AVAILABLE_IOS(11_0) __TVOS_PROHIBITED
+NS_CLASS_AVAILABLE_IOS(11_0) API_UNAVAILABLE(tvos) API_UNAVAILABLE(watchos)
 @interface MKUserTrackingButton : UIView
 
 + (instancetype)userTrackingButtonWithMapView:(nullable MKMapView *)mapView;
diff -ruN /tmp/64254-22290/MapKit.framework/Headers/MapKit.apinotes /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MapKit.apinotes
--- /tmp/64254-22290/MapKit.framework/Headers/MapKit.apinotes	2019-03-13 18:12:43.000000000 -0700
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MapKit.apinotes	2019-05-29 15:48:15.000000000 -0700
@@ -1,6 +1,17 @@
 ---
 Name:            MapKit
 Classes:
+- Name: MKMultiPolyline
+  Methods:
+  - Selector: "initWithPolylines:"
+    MethodKind: Instance
+    SwiftName: "init(_:)"
+- Name: MKMultiPolygon
+  Methods:
+  - Selector: "initWithPolygons:"
+    MethodKind: Instance
+    SwiftName: "init(_:)"
+
 # Swift 4.2 renames
 - Name: MKDirectionsRequest
   SwiftName: MKDirections.Request
@@ -52,18 +63,43 @@
   - Selector: "setNeedsDisplayInMapRect:zoomScale:"
     MethodKind: Instance
     SwiftName: "setNeedsDisplay(_:zoomScale:)"
+- Name: MKMapCameraZoomRange
+  SwiftName: "MKMapView.CameraZoomRange"
+- Name: MKMapCameraBoundary
+  SwiftName: "MKMapView.CameraBoundary"
+- Name: MKPointOfInterestFilter
+  Properties:
+  - Name: "filterIncludingAllCategories"
+    PropertyKind: Class
+    SwiftName: "includingAll"
+  - Name: "filterExcludingAllCategories"
+    PropertyKind: Class
+    SwiftName: "excludingAll"
+  Methods:
+  - Selector: "initIncludingCategories:"
+    MethodKind: Instance
+    SwiftName: "init(including:)"
+  - Selector: "initExcludingCategories:"
+    MethodKind: Instance
+    SwiftName: "init(excluding:)"
+  - Selector: "includesCategory:"
+    MethodKind: Instance
+    SwiftName: "includes(_:)"
+  - Selector: "excludesCategory:"
+    MethodKind: Instance
+    SwiftName: "excludes(_:)"
 Functions:
 # Swift 4.2 Renames
 - Name: MKCoordinateRegionMake
-  SwiftName: "MKCoordinateRegion.init(center:span:)"
+  Availability: nonswift
 - Name: MKCoordinateRegionMakeWithDistance
   SwiftName: "MKCoordinateRegion.init(center:latitudinalMeters:longitudinalMeters:)"
 - Name: MKCoordinateSpanMake
-  SwiftName: "MKCoordinateSpan.init(latitudeDelta:longitudeDelta:)"
+  Availability: nonswift
 - Name: MKMapPointMake
-  SwiftName: "MKMapPoint.init(x:y:)"
+  Availability: nonswift
 - Name: MKMapSizeMake
-  SwiftName: "MKMapSize.init(width:height:)"
+  Availability: nonswift
 - Name: MKMapRectMake
   SwiftName: "MKMapRect.init(x:y:width:height:)"
 - Name: MKMapPointForCoordinate
@@ -138,6 +174,10 @@
   SwiftName: MKScaleView.Alignment
 - Name: MKTileOverlayPath
   SwiftName: MKTileOverlay.Path
+- Name: MKLocalSearchCompleterResultType
+  SwiftName: MKLocalSearchCompleter.ResultType
+- Name: MKLocalSearchResultType
+  SwiftName: MKLocalSearch.ResultType
 Typedefs:
 - Name: MKDirectionsHandler
   SwiftName: MKDirections.DirectionsHandler
diff -ruN /tmp/64254-22290/MapKit.framework/Headers/MapKit.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MapKit.h
--- /tmp/64254-22290/MapKit.framework/Headers/MapKit.h	2019-06-05 16:03:08.000000000 -0700
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MapKit.h	2019-06-01 22:41:23.000000000 -0700
@@ -24,6 +24,10 @@
 #import <MapKit/MKShape.h>
 #import <MapKit/MKPointAnnotation.h>
 #import <MapKit/MKMultiPoint.h>
+#import <MapKit/MKMultiPolygon.h>
+#import <MapKit/MKMultiPolygonRenderer.h>
+#import <MapKit/MKMultiPolyline.h>
+#import <MapKit/MKMultiPolylineRenderer.h>
 #import <MapKit/MKPolyline.h>
 #import <MapKit/MKPolygon.h>
 #import <MapKit/MKCircle.h>
@@ -47,6 +51,11 @@
 #import <MapKit/MKTileOverlayRenderer.h>
 #import <MapKit/MKTypes.h>
 #import <MapKit/MKMapCamera.h>
+#import <MapKit/MKGeoJSONSerialization.h>
+#import <MapKit/MKMapCameraZoomRange.h>
+#import <MapKit/MKMapCameraBoundary.h>
+#import <MapKit/MKPointOfInterestCategory.h>
+#import <MapKit/MKPointOfInterestFilter.h>
 
 #if TARGET_OS_IPHONE
 #import <MapKit/MKReverseGeocoder.h>
@@ -60,9 +69,9 @@
 #import <MapKit/MKUserTrackingBarButtonItem.h>
 #endif // TARGET_OS_IPHONE
 
-#if TARGET_OS_IOS
+#if TARGET_OS_IOS || TARGET_OS_UIKITFORMAC
 #import <MapKit/MKCompassButton.h>
 #import <MapKit/MKUserTrackingButton.h>
-#endif // TARGET_OS_IOS
+#endif // TARGET_OS_IOS || TARGET_OS_UIKITFORMAC
 
 #endif // __has_include(<MapKit/MKMapView.h>)
diff -ruN /tmp/64254-22290/MapKit.framework/Headers/NSUserActivity+MKMapItem.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/NSUserActivity+MKMapItem.h
--- /tmp/64254-22290/MapKit.framework/Headers/NSUserActivity+MKMapItem.h	2019-06-05 16:03:08.000000000 -0700
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/NSUserActivity+MKMapItem.h	2019-06-01 22:37:55.000000000 -0700
@@ -11,6 +11,6 @@
 
 @interface NSUserActivity (MKMapItem)
 
-@property (nonatomic, strong) MKMapItem *mapItem API_AVAILABLE(mac(10.12), ios(mac(10.12))) __TVOS_AVAILABLE(10_0) __WATCHOS_AVAILABLE(3_0);
+@property (nonatomic, strong) MKMapItem *mapItem NS_AVAILABLE(10_12, 10_0) __TVOS_AVAILABLE(10_0) __WATCHOS_AVAILABLE(3_0);
 
 @end

```