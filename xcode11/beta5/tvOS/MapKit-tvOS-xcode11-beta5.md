#MapKit.framework
https://github.com/xamarin/xamarin-macios/pull/6934

``` diff
diff -ruN /tmp/22092-5719/MapKit.framework/Headers/MKAnnotation.h /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKAnnotation.h
--- /tmp/22092-5719/MapKit.framework/Headers/MKAnnotation.h	2019-07-29 14:47:49.000000000 -0400
+++ /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKAnnotation.h	2019-07-25 17:52:12.000000000 -0400
@@ -24,7 +24,7 @@
 @property (nonatomic, readonly, copy, nullable) NSString *subtitle;
 
 // Called as a result of dragging an annotation view.
-- (void)setCoordinate:(CLLocationCoordinate2D)newCoordinate API_AVAILABLE(macos(10.9), ios(4.0));
+- (void)setCoordinate:(CLLocationCoordinate2D)newCoordinate NS_AVAILABLE(10_9, 4_0);
 
 @end
 
diff -ruN /tmp/22092-5719/MapKit.framework/Headers/MKAnnotationView.h /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKAnnotationView.h
--- /tmp/22092-5719/MapKit.framework/Headers/MKAnnotationView.h	2019-07-29 14:47:49.000000000 -0400
+++ /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKAnnotationView.h	2019-07-25 17:55:37.000000000 -0400
@@ -26,17 +26,17 @@
     MKAnnotationViewDragStateDragging,      // View is dragging ("lift" animations are complete)
     MKAnnotationViewDragStateCanceling,     // View was not dragged and should return to its starting position (e.g. pin drop)
     MKAnnotationViewDragStateEnding         // View was dragged, new coordinate is set and view should return to resting position (e.g. pin drop)
-} API_AVAILABLE(macos(10.9), ios(4.0)) API_UNAVAILABLE(tvos, watchos);
+} NS_ENUM_AVAILABLE(10_9, 4_0) API_UNAVAILABLE(tvos, watchos);
 
-typedef float MKFeatureDisplayPriority NS_TYPED_EXTENSIBLE_ENUM API_AVAILABLE(macos(10.13), ios(11.0)) __TVOS_AVAILABLE(11_0) API_UNAVAILABLE(watchos);
-static const MKFeatureDisplayPriority MKFeatureDisplayPriorityRequired API_AVAILABLE(macos(10.13), ios(11.0)) __TVOS_AVAILABLE(11_0) API_UNAVAILABLE(watchos) = 1000;
-static const MKFeatureDisplayPriority MKFeatureDisplayPriorityDefaultHigh API_AVAILABLE(macos(10.13), ios(11.0)) __TVOS_AVAILABLE(11_0) API_UNAVAILABLE(watchos) = 750;
-static const MKFeatureDisplayPriority MKFeatureDisplayPriorityDefaultLow API_AVAILABLE(macos(10.13), ios(11.0)) __TVOS_AVAILABLE(11_0) API_UNAVAILABLE(watchos) = 250;
+typedef float MKFeatureDisplayPriority NS_TYPED_EXTENSIBLE_ENUM NS_AVAILABLE(10_13, 11_0) __TVOS_AVAILABLE(11_0) API_UNAVAILABLE(watchos);
+static const MKFeatureDisplayPriority MKFeatureDisplayPriorityRequired NS_AVAILABLE(10_13, 11_0) __TVOS_AVAILABLE(11_0) API_UNAVAILABLE(watchos) = 1000;
+static const MKFeatureDisplayPriority MKFeatureDisplayPriorityDefaultHigh NS_AVAILABLE(10_13, 11_0) __TVOS_AVAILABLE(11_0) API_UNAVAILABLE(watchos) = 750;
+static const MKFeatureDisplayPriority MKFeatureDisplayPriorityDefaultLow NS_AVAILABLE(10_13, 11_0) __TVOS_AVAILABLE(11_0) API_UNAVAILABLE(watchos) = 250;
 
 typedef NS_ENUM(NSInteger, MKAnnotationViewCollisionMode) {
     MKAnnotationViewCollisionModeRectangle,
     MKAnnotationViewCollisionModeCircle
-} API_AVAILABLE(macos(10.13), ios(11.0)) __TVOS_AVAILABLE(11_0) API_UNAVAILABLE(watchos);
+} NS_AVAILABLE(10_13, 11_0) __TVOS_AVAILABLE(11_0) API_UNAVAILABLE(watchos);
 
 @protocol MKAnnotation;
 
@@ -56,7 +56,7 @@
 // Classes that override must call super.
 - (void)prepareForReuse;
 
-- (void)prepareForDisplay NS_REQUIRES_SUPER API_AVAILABLE(macos(10.13), ios(11.0)) __TVOS_AVAILABLE(11_0);
+- (void)prepareForDisplay NS_REQUIRES_SUPER NS_AVAILABLE(10_13, 11_0) __TVOS_AVAILABLE(11_0);
 
 @property (nonatomic, strong, nullable) id <MKAnnotation> annotation;
 
@@ -74,10 +74,10 @@
 @property (nonatomic) CGPoint calloutOffset;
 
 // leftCalloutOffset is the offset in screen points from the middle-left of the annotation view, where the anchor of the callout should be shown when oriented off the left side of the annotation view
-@property (nonatomic) CGPoint leftCalloutOffset API_AVAILABLE(macos(10.9), uikitformac(13.0)) API_UNAVAILABLE(ios, tvos, watchos);
+@property (nonatomic) CGPoint leftCalloutOffset API_AVAILABLE(macos(10.9), macCatalyst(13.0)) API_UNAVAILABLE(ios, tvos, watchos);
 
 // rightCalloutOffset is the offset in screen points from the middle-right of the annotation view, where the anchor of the callout should be shown when oriented off the right side of the annotation view
-@property (nonatomic) CGPoint rightCalloutOffset API_AVAILABLE(macos(10.9), uikitformac(13.0)) API_UNAVAILABLE(ios, tvos, watchos);
+@property (nonatomic) CGPoint rightCalloutOffset API_AVAILABLE(macos(10.9), macCatalyst(13.0)) API_UNAVAILABLE(ios, tvos, watchos);
 
 // Defaults to YES. If NO, ignores touch events and subclasses may draw differently.
 @property (nonatomic, getter=isEnabled) BOOL enabled;
@@ -109,33 +109,33 @@
 
 // The detail accessory view to be used in the standard callout.
 #if TARGET_OS_IPHONE
-@property (nonatomic, strong, nullable) UIView *detailCalloutAccessoryView API_AVAILABLE(macos(10.11), ios(9.0));
+@property (nonatomic, strong, nullable) UIView *detailCalloutAccessoryView NS_AVAILABLE(10_11, 9_0);
 #else
-@property (nonatomic, strong, nullable) NSView *detailCalloutAccessoryView API_AVAILABLE(macos(10.11), ios(9.0));
+@property (nonatomic, strong, nullable) NSView *detailCalloutAccessoryView NS_AVAILABLE(10_11, 9_0);
 #endif
 
 // If YES and the underlying id<MKAnnotation> responds to setCoordinate:, 
 // the user will be able to drag this annotation view around the map.
-@property (nonatomic, getter=isDraggable) BOOL draggable API_AVAILABLE(macos(10.9), ios(4.0)) API_UNAVAILABLE(tvos);
+@property (nonatomic, getter=isDraggable) BOOL draggable NS_AVAILABLE(10_9, 4_0) API_UNAVAILABLE(tvos);
 
 // Automatically set to MKAnnotationViewDragStateStarting, Canceling, and Ending when necessary.
 // Implementer is responsible for transitioning to Dragging and None states as appropriate.
-@property (nonatomic) MKAnnotationViewDragState dragState API_AVAILABLE(macos(10.9), ios(4.0)) API_UNAVAILABLE(tvos);
+@property (nonatomic) MKAnnotationViewDragState dragState NS_AVAILABLE(10_9, 4_0) API_UNAVAILABLE(tvos);
 
 // Developers targeting iOS 4.2 and after must use setDragState:animated: instead of setDragState:.
-- (void)setDragState:(MKAnnotationViewDragState)newDragState animated:(BOOL)animated API_AVAILABLE(macos(10.9), ios(4.2)) API_UNAVAILABLE(tvos);
+- (void)setDragState:(MKAnnotationViewDragState)newDragState animated:(BOOL)animated NS_AVAILABLE(10_9, 4_2) API_UNAVAILABLE(tvos);
 
 // Annotation views with equal non-nil identifiers can cluster together.
-@property (nonatomic, copy, nullable) NSString *clusteringIdentifier  API_AVAILABLE(macos(10.13), ios(11.0)) __TVOS_AVAILABLE(11_0);
+@property (nonatomic, copy, nullable) NSString *clusteringIdentifier  NS_AVAILABLE(10_13, 11_0) __TVOS_AVAILABLE(11_0);
 
 // If non-nil this is the annotation view this view is clustered into.
-@property (nonatomic, weak, readonly, nullable) MKAnnotationView *clusterAnnotationView API_AVAILABLE(macos(10.13), ios(11.0)) __TVOS_AVAILABLE(11_0);
+@property (nonatomic, weak, readonly, nullable) MKAnnotationView *clusterAnnotationView NS_AVAILABLE(10_13, 11_0) __TVOS_AVAILABLE(11_0);
 
 // Default is MKFeatureDisplayPriorityRequired, other values opts into collision occlusion by priority.
-@property (nonatomic) MKFeatureDisplayPriority displayPriority API_AVAILABLE(macos(10.13), ios(11.0)) __TVOS_AVAILABLE(11_0);
+@property (nonatomic) MKFeatureDisplayPriority displayPriority NS_AVAILABLE(10_13, 11_0) __TVOS_AVAILABLE(11_0);
 
 // Default collision mode is rectangle.
-@property (nonatomic) MKAnnotationViewCollisionMode collisionMode API_AVAILABLE(macos(10.13), ios(11.0)) __TVOS_AVAILABLE(11_0);
+@property (nonatomic) MKAnnotationViewCollisionMode collisionMode NS_AVAILABLE(10_13, 11_0) __TVOS_AVAILABLE(11_0);
 
 @end
 
diff -ruN /tmp/22092-5719/MapKit.framework/Headers/MKDirectionsRequest.h /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKDirectionsRequest.h
--- /tmp/22092-5719/MapKit.framework/Headers/MKDirectionsRequest.h	2019-07-29 14:47:50.000000000 -0400
+++ /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKDirectionsRequest.h	2019-07-25 17:52:14.000000000 -0400
@@ -15,29 +15,29 @@
 @interface MKDirectionsRequest : NSObject
 
 @property (nonatomic, strong, nullable) MKMapItem *source;
-- (void)setSource:(nullable MKMapItem *)source API_AVAILABLE(macos(10.9), ios(7.0));
+- (void)setSource:(nullable MKMapItem *)source NS_AVAILABLE(10_9, 7_0);
 
 @property (nonatomic, strong, nullable) MKMapItem *destination;
-- (void)setDestination:(nullable MKMapItem *)destination API_AVAILABLE(macos(10.9), ios(7.0));
+- (void)setDestination:(nullable MKMapItem *)destination NS_AVAILABLE(10_9, 7_0);
 
 @end
 
 @interface MKDirectionsRequest (MKRequestOptions)
 
-@property (nonatomic) MKDirectionsTransportType transportType API_AVAILABLE(macos(10.9), ios(7.0)); // Default is MKDirectionsTransportTypeAny
+@property (nonatomic) MKDirectionsTransportType transportType NS_AVAILABLE(10_9, 7_0); // Default is MKDirectionsTransportTypeAny
 
-@property (nonatomic) BOOL requestsAlternateRoutes API_AVAILABLE(macos(10.9), ios(7.0)); // if YES and there is more than one reasonable way to route from source to destination, allow the route server to return multiple routes. Default is NO.
+@property (nonatomic) BOOL requestsAlternateRoutes NS_AVAILABLE(10_9, 7_0); // if YES and there is more than one reasonable way to route from source to destination, allow the route server to return multiple routes. Default is NO.
 
 // Set either departure or arrival date to hint to the route server when the trip will take place.
-@property (nonatomic, copy, nullable) NSDate *departureDate API_AVAILABLE(macos(10.9), ios(7.0));
-@property (nonatomic, copy, nullable) NSDate *arrivalDate API_AVAILABLE(macos(10.9), ios(7.0));
+@property (nonatomic, copy, nullable) NSDate *departureDate NS_AVAILABLE(10_9, 7_0);
+@property (nonatomic, copy, nullable) NSDate *arrivalDate NS_AVAILABLE(10_9, 7_0);
 
 @end
 
 @interface MKDirectionsRequest (MKDirectionsURL)
 
-- (instancetype)initWithContentsOfURL:(NSURL *)url API_AVAILABLE(macos(10.9), ios(6.0));
-+ (BOOL)isDirectionsRequestURL:(NSURL *)url API_AVAILABLE(macos(10.9), ios(6.0));
+- (instancetype)initWithContentsOfURL:(NSURL *)url NS_AVAILABLE(10_9, 6_0);
++ (BOOL)isDirectionsRequestURL:(NSURL *)url NS_AVAILABLE(10_9, 6_0);
 
 @end
 
diff -ruN /tmp/22092-5719/MapKit.framework/Headers/MKDirectionsResponse.h /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKDirectionsResponse.h
--- /tmp/22092-5719/MapKit.framework/Headers/MKDirectionsResponse.h	2019-07-29 14:47:50.000000000 -0400
+++ /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKDirectionsResponse.h	2019-07-25 17:52:12.000000000 -0400
@@ -66,10 +66,10 @@
 @property (nonatomic, readonly) MKMapItem *source;
 @property (nonatomic, readonly) MKMapItem *destination;
 @property (nonatomic, readonly) NSTimeInterval expectedTravelTime;
-@property (nonatomic, readonly) CLLocationDistance distance API_AVAILABLE(macos(10.11), ios(9.0)); // overall route distance in meters
-@property (nonatomic, readonly) NSDate *expectedArrivalDate API_AVAILABLE(macos(10.11), ios(9.0));
-@property (nonatomic, readonly) NSDate *expectedDepartureDate API_AVAILABLE(macos(10.11), ios(9.0));
-@property (nonatomic, readonly) MKDirectionsTransportType transportType API_AVAILABLE(macos(10.11), ios(9.0));
+@property (nonatomic, readonly) CLLocationDistance distance NS_AVAILABLE(10_11, 9_0); // overall route distance in meters
+@property (nonatomic, readonly) NSDate *expectedArrivalDate NS_AVAILABLE(10_11, 9_0);
+@property (nonatomic, readonly) NSDate *expectedDepartureDate NS_AVAILABLE(10_11, 9_0);
+@property (nonatomic, readonly) MKDirectionsTransportType transportType NS_AVAILABLE(10_11, 9_0);
 @end
 
 NS_ASSUME_NONNULL_END
diff -ruN /tmp/22092-5719/MapKit.framework/Headers/MKDirectionsTypes.h /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKDirectionsTypes.h
--- /tmp/22092-5719/MapKit.framework/Headers/MKDirectionsTypes.h	2019-07-29 14:47:49.000000000 -0400
+++ /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKDirectionsTypes.h	2019-07-25 17:52:12.000000000 -0400
@@ -10,6 +10,6 @@
 typedef NS_OPTIONS(NSUInteger, MKDirectionsTransportType) {
     MKDirectionsTransportTypeAutomobile = 1 << 0,
     MKDirectionsTransportTypeWalking = 1 << 1,
-    MKDirectionsTransportTypeTransit API_AVAILABLE(macos(10.11), ios(9.0)) = 1 << 2, // Only supported for ETA calculations
+    MKDirectionsTransportTypeTransit NS_ENUM_AVAILABLE(10_11, 9_0) = 1 << 2, // Only supported for ETA calculations
     MKDirectionsTransportTypeAny = 0x0FFFFFFF
-} API_AVAILABLE(macos(10.9), ios(7.0)) __TVOS_AVAILABLE(9_2) API_UNAVAILABLE(watchos);
+} NS_ENUM_AVAILABLE(10_9, 7_0) __TVOS_AVAILABLE(9_2) API_UNAVAILABLE(watchos);
diff -ruN /tmp/22092-5719/MapKit.framework/Headers/MKDistanceFormatter.h /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKDistanceFormatter.h
--- /tmp/22092-5719/MapKit.framework/Headers/MKDistanceFormatter.h	2019-07-29 14:47:49.000000000 -0400
+++ /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKDistanceFormatter.h	2019-07-25 17:52:13.000000000 -0400
@@ -24,7 +24,7 @@
     MKDistanceFormatterUnitsMetric,
     MKDistanceFormatterUnitsImperial,
     MKDistanceFormatterUnitsImperialWithYards
-} API_AVAILABLE(macos(10.9), ios(7.0)) __TVOS_AVAILABLE(9_2);
+} NS_ENUM_AVAILABLE(10_9, 7_0) __TVOS_AVAILABLE(9_2);
 
 @property (assign, NS_NONATOMIC_IOSONLY) MKDistanceFormatterUnits units;
 
@@ -32,7 +32,7 @@
     MKDistanceFormatterUnitStyleDefault = 0,    // Whether to abbreviate depends on units, locale, and user interface language
     MKDistanceFormatterUnitStyleAbbreviated,    // Ex. km
     MKDistanceFormatterUnitStyleFull            // Ex. kilometers
-} API_AVAILABLE(macos(10.9), ios(7.0)) __TVOS_AVAILABLE(9_2);
+} NS_ENUM_AVAILABLE(10_9, 7_0) __TVOS_AVAILABLE(9_2);
 
 @property (assign, NS_NONATOMIC_IOSONLY) MKDistanceFormatterUnitStyle unitStyle;
 
diff -ruN /tmp/22092-5719/MapKit.framework/Headers/MKGeometry.h /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKGeometry.h
--- /tmp/22092-5719/MapKit.framework/Headers/MKGeometry.h	2019-07-29 14:47:50.000000000 -0400
+++ /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKGeometry.h	2019-07-25 17:52:13.000000000 -0400
@@ -67,21 +67,21 @@
 typedef CGFloat MKZoomScale;
 #endif
 
-MK_EXTERN const MKMapSize MKMapSizeWorld API_AVAILABLE(macos(10.9), ios(4.0)) __TVOS_AVAILABLE(9_2);
+MK_EXTERN const MKMapSize MKMapSizeWorld NS_AVAILABLE(10_9, 4_0) __TVOS_AVAILABLE(9_2);
 // The rect that contains every map point in the world.
-MK_EXTERN const MKMapRect MKMapRectWorld API_AVAILABLE(macos(10.9), ios(4.0)) __TVOS_AVAILABLE(9_2);
+MK_EXTERN const MKMapRect MKMapRectWorld NS_AVAILABLE(10_9, 4_0) __TVOS_AVAILABLE(9_2);
 
 // Conversion between unprojected and projected coordinates
-MK_EXTERN MKMapPoint MKMapPointForCoordinate(CLLocationCoordinate2D coordinate) API_AVAILABLE(macos(10.9), ios(4.0)) __TVOS_AVAILABLE(9_2);
-MK_EXTERN CLLocationCoordinate2D MKCoordinateForMapPoint(MKMapPoint mapPoint) API_AVAILABLE(macos(10.9), ios(4.0)) __TVOS_AVAILABLE(9_2);
+MK_EXTERN MKMapPoint MKMapPointForCoordinate(CLLocationCoordinate2D coordinate) NS_AVAILABLE(10_9, 4_0) __TVOS_AVAILABLE(9_2);
+MK_EXTERN CLLocationCoordinate2D MKCoordinateForMapPoint(MKMapPoint mapPoint) NS_AVAILABLE(10_9, 4_0) __TVOS_AVAILABLE(9_2);
 
 // Conversion between distances and projected coordinates
-MK_EXTERN CLLocationDistance MKMetersPerMapPointAtLatitude(CLLocationDegrees latitude) API_AVAILABLE(macos(10.9), ios(4.0)) __TVOS_AVAILABLE(9_2);
-MK_EXTERN double MKMapPointsPerMeterAtLatitude(CLLocationDegrees latitude) API_AVAILABLE(macos(10.9), ios(4.0)) __TVOS_AVAILABLE(9_2);
+MK_EXTERN CLLocationDistance MKMetersPerMapPointAtLatitude(CLLocationDegrees latitude) NS_AVAILABLE(10_9, 4_0) __TVOS_AVAILABLE(9_2);
+MK_EXTERN double MKMapPointsPerMeterAtLatitude(CLLocationDegrees latitude) NS_AVAILABLE(10_9, 4_0) __TVOS_AVAILABLE(9_2);
 
-MK_EXTERN CLLocationDistance MKMetersBetweenMapPoints(MKMapPoint a, MKMapPoint b) API_AVAILABLE(macos(10.9), ios(4.0)) __TVOS_AVAILABLE(9_2);
+MK_EXTERN CLLocationDistance MKMetersBetweenMapPoints(MKMapPoint a, MKMapPoint b) NS_AVAILABLE(10_9, 4_0) __TVOS_AVAILABLE(9_2);
 
-MK_EXTERN const MKMapRect MKMapRectNull API_AVAILABLE(macos(10.9), ios(4.0)) __TVOS_AVAILABLE(9_2);
+MK_EXTERN const MKMapRect MKMapRectNull NS_AVAILABLE(10_9, 4_0) __TVOS_AVAILABLE(9_2);
 
 #if (__IPHONE_4_0 <= __IPHONE_OS_VERSION_MAX_ALLOWED || __MAC_10_9 <= __MAC_OS_X_VERSION_MAX_ALLOWED)
 
@@ -153,24 +153,24 @@
 }
 #endif
 
-MK_EXTERN MKMapRect MKMapRectUnion(MKMapRect rect1, MKMapRect rect2) API_AVAILABLE(macos(10.9), ios(4.0)) __TVOS_AVAILABLE(9_2);
-MK_EXTERN MKMapRect MKMapRectIntersection(MKMapRect rect1, MKMapRect rect2) API_AVAILABLE(macos(10.9), ios(4.0)) __TVOS_AVAILABLE(9_2);
-MK_EXTERN MKMapRect MKMapRectInset(MKMapRect rect, double dx, double dy) API_AVAILABLE(macos(10.9), ios(4.0)) __TVOS_AVAILABLE(9_2);
-MK_EXTERN MKMapRect MKMapRectOffset(MKMapRect rect, double dx, double dy) API_AVAILABLE(macos(10.9), ios(4.0)) __TVOS_AVAILABLE(9_2);
-MK_EXTERN void MKMapRectDivide(MKMapRect rect, MKMapRect *slice, MKMapRect *remainder, double amount, CGRectEdge edge) API_AVAILABLE(macos(10.9), ios(4.0)) __TVOS_AVAILABLE(9_2);
-
-MK_EXTERN BOOL MKMapRectContainsPoint(MKMapRect rect, MKMapPoint point) API_AVAILABLE(macos(10.9), ios(4.0)) __TVOS_AVAILABLE(9_2);
-MK_EXTERN BOOL MKMapRectContainsRect(MKMapRect rect1, MKMapRect rect2) API_AVAILABLE(macos(10.9), ios(4.0)) __TVOS_AVAILABLE(9_2);
-MK_EXTERN BOOL MKMapRectIntersectsRect(MKMapRect rect1, MKMapRect rect2) API_AVAILABLE(macos(10.9), ios(4.0)) __TVOS_AVAILABLE(9_2);
+MK_EXTERN MKMapRect MKMapRectUnion(MKMapRect rect1, MKMapRect rect2) NS_AVAILABLE(10_9, 4_0) __TVOS_AVAILABLE(9_2);
+MK_EXTERN MKMapRect MKMapRectIntersection(MKMapRect rect1, MKMapRect rect2) NS_AVAILABLE(10_9, 4_0) __TVOS_AVAILABLE(9_2);
+MK_EXTERN MKMapRect MKMapRectInset(MKMapRect rect, double dx, double dy) NS_AVAILABLE(10_9, 4_0) __TVOS_AVAILABLE(9_2);
+MK_EXTERN MKMapRect MKMapRectOffset(MKMapRect rect, double dx, double dy) NS_AVAILABLE(10_9, 4_0) __TVOS_AVAILABLE(9_2);
+MK_EXTERN void MKMapRectDivide(MKMapRect rect, MKMapRect *slice, MKMapRect *remainder, double amount, CGRectEdge edge) NS_AVAILABLE(10_9, 4_0) __TVOS_AVAILABLE(9_2);
+
+MK_EXTERN BOOL MKMapRectContainsPoint(MKMapRect rect, MKMapPoint point) NS_AVAILABLE(10_9, 4_0) __TVOS_AVAILABLE(9_2);
+MK_EXTERN BOOL MKMapRectContainsRect(MKMapRect rect1, MKMapRect rect2) NS_AVAILABLE(10_9, 4_0) __TVOS_AVAILABLE(9_2);
+MK_EXTERN BOOL MKMapRectIntersectsRect(MKMapRect rect1, MKMapRect rect2) NS_AVAILABLE(10_9, 4_0) __TVOS_AVAILABLE(9_2);
 
-MK_EXTERN MKCoordinateRegion MKCoordinateRegionForMapRect(MKMapRect rect) API_AVAILABLE(macos(10.9), ios(4.0)) __TVOS_AVAILABLE(9_2);
+MK_EXTERN MKCoordinateRegion MKCoordinateRegionForMapRect(MKMapRect rect) NS_AVAILABLE(10_9, 4_0) __TVOS_AVAILABLE(9_2);
 
-MK_EXTERN BOOL MKMapRectSpans180thMeridian(MKMapRect rect) API_AVAILABLE(macos(10.9), ios(4.0)) __TVOS_AVAILABLE(9_2);
+MK_EXTERN BOOL MKMapRectSpans180thMeridian(MKMapRect rect) NS_AVAILABLE(10_9, 4_0) __TVOS_AVAILABLE(9_2);
 // For map rects that span the 180th meridian, this returns the portion of the rect
 // that lies outside of the world rect wrapped around to the other side of the
 // world.  The portion of the rect that lies inside the world rect can be 
 // determined with MKMapRectIntersection(rect, MKMapRectWorld).
-MK_EXTERN MKMapRect MKMapRectRemainder(MKMapRect rect) API_AVAILABLE(macos(10.9), ios(4.0)) __TVOS_AVAILABLE(9_2);
+MK_EXTERN MKMapRect MKMapRectRemainder(MKMapRect rect) NS_AVAILABLE(10_9, 4_0) __TVOS_AVAILABLE(9_2);
 
 
 @interface NSValue (NSValueMapKitGeometryExtensions)
diff -ruN /tmp/22092-5719/MapKit.framework/Headers/MKLocalSearchCompleter.h /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKLocalSearchCompleter.h
--- /tmp/22092-5719/MapKit.framework/Headers/MKLocalSearchCompleter.h	2019-07-29 14:47:50.000000000 -0400
+++ /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKLocalSearchCompleter.h	2019-07-25 17:52:14.000000000 -0400
@@ -65,7 +65,7 @@
 @end
 
 @interface MKLocalSearchRequest ()
-- (instancetype)initWithCompletion:(MKLocalSearchCompletion *)completion NS_DESIGNATED_INITIALIZER API_AVAILABLE(macos(10.11_4), ios(9.3)) __TVOS_AVAILABLE(9_2) API_UNAVAILABLE(watchos);
+- (instancetype)initWithCompletion:(MKLocalSearchCompletion *)completion NS_DESIGNATED_INITIALIZER NS_AVAILABLE(10_11_4, 9_3) __TVOS_AVAILABLE(9_2) API_UNAVAILABLE(watchos);
 @end
 
 NS_ASSUME_NONNULL_END
diff -ruN /tmp/22092-5719/MapKit.framework/Headers/MKMapCamera.h /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKMapCamera.h
--- /tmp/22092-5719/MapKit.framework/Headers/MKMapCamera.h	2019-07-29 14:47:49.000000000 -0400
+++ /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKMapCamera.h	2019-07-25 17:52:13.000000000 -0400
@@ -33,7 +33,7 @@
 + (instancetype)cameraLookingAtCenterCoordinate:(CLLocationCoordinate2D)centerCoordinate
                                    fromDistance:(CLLocationDistance)distance
                                           pitch:(CGFloat)pitch
-                                        heading:(CLLocationDirection)heading API_AVAILABLE(macos(10.11), ios(9.0));
+                                        heading:(CLLocationDirection)heading NS_AVAILABLE(10_11, 9_0);
 
 
 @end
diff -ruN /tmp/22092-5719/MapKit.framework/Headers/MKMapItem.h /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKMapItem.h
--- /tmp/22092-5719/MapKit.framework/Headers/MKMapItem.h	2019-07-29 14:47:50.000000000 -0400
+++ /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKMapItem.h	2019-07-25 17:52:13.000000000 -0400
@@ -23,7 +23,7 @@
 
 @property (nonatomic, strong, nullable) NSURL *url;
 
-@property (nonatomic, copy, nullable) NSTimeZone *timeZone API_AVAILABLE(macos(10.11), ios(9.0));
+@property (nonatomic, copy, nullable) NSTimeZone *timeZone NS_AVAILABLE(10_11, 9_0);
 
 @property (nonatomic, copy, nullable) MKPointOfInterestCategory pointOfInterestCategory API_AVAILABLE(ios(13.0), macos(10.15), tvos(13.0)) API_UNAVAILABLE(watchos);
 
@@ -35,27 +35,27 @@
 
 @end
 
-MK_EXTERN NSString * const MKLaunchOptionsDirectionsModeKey     API_AVAILABLE(macos(10.9), ios(6.0)) API_UNAVAILABLE(tvos); // Key to a directions mode
-MK_EXTERN NSString * const MKLaunchOptionsMapTypeKey            API_AVAILABLE(macos(10.9), ios(6.0)) API_UNAVAILABLE(tvos, watchos); // Key to an NSNumber corresponding to a MKMapType
-MK_EXTERN NSString * const MKLaunchOptionsShowsTrafficKey       API_AVAILABLE(macos(10.9), ios(6.0)) API_UNAVAILABLE(tvos, watchos); // Key to a boolean NSNumber
+MK_EXTERN NSString * const MKLaunchOptionsDirectionsModeKey     NS_AVAILABLE(10_9, 6_0) API_UNAVAILABLE(tvos); // Key to a directions mode
+MK_EXTERN NSString * const MKLaunchOptionsMapTypeKey            NS_AVAILABLE(10_9, 6_0) API_UNAVAILABLE(tvos, watchos); // Key to an NSNumber corresponding to a MKMapType
+MK_EXTERN NSString * const MKLaunchOptionsShowsTrafficKey       NS_AVAILABLE(10_9, 6_0) API_UNAVAILABLE(tvos, watchos); // Key to a boolean NSNumber
 
 // Directions modes
-MK_EXTERN NSString * const MKLaunchOptionsDirectionsModeDefault API_AVAILABLE(macos(10.12), ios(10.0)) __WATCHOS_AVAILABLE(3_0) API_UNAVAILABLE(tvos); // Will pick the best directions mode, given the user's preferences
-MK_EXTERN NSString * const MKLaunchOptionsDirectionsModeDriving API_AVAILABLE(macos(10.9), ios(6.0)) API_UNAVAILABLE(tvos);
-MK_EXTERN NSString * const MKLaunchOptionsDirectionsModeWalking API_AVAILABLE(macos(10.9), ios(6.0)) API_UNAVAILABLE(tvos);
-MK_EXTERN NSString * const MKLaunchOptionsDirectionsModeTransit API_AVAILABLE(macos(10.11), ios(9.0)) API_UNAVAILABLE(tvos);
+MK_EXTERN NSString * const MKLaunchOptionsDirectionsModeDefault NS_AVAILABLE(10_12, 10_0) __WATCHOS_AVAILABLE(3_0) API_UNAVAILABLE(tvos); // Will pick the best directions mode, given the user's preferences
+MK_EXTERN NSString * const MKLaunchOptionsDirectionsModeDriving NS_AVAILABLE(10_9, 6_0) API_UNAVAILABLE(tvos);
+MK_EXTERN NSString * const MKLaunchOptionsDirectionsModeWalking NS_AVAILABLE(10_9, 6_0) API_UNAVAILABLE(tvos);
+MK_EXTERN NSString * const MKLaunchOptionsDirectionsModeTransit NS_AVAILABLE(10_11, 9_0) API_UNAVAILABLE(tvos);
 
 // If center and span are present, having a camera as well is undefined
-MK_EXTERN NSString * const MKLaunchOptionsMapCenterKey          API_AVAILABLE(macos(10.9), ios(6.0)) API_UNAVAILABLE(tvos); // Key to an NSValue-encoded CLLocationCoordinate2D
-MK_EXTERN NSString * const MKLaunchOptionsMapSpanKey            API_AVAILABLE(macos(10.9), ios(6.0)) API_UNAVAILABLE(tvos); // Key to an NSValue-encoded MKCoordinateSpan
+MK_EXTERN NSString * const MKLaunchOptionsMapCenterKey          NS_AVAILABLE(10_9, 6_0) API_UNAVAILABLE(tvos); // Key to an NSValue-encoded CLLocationCoordinate2D
+MK_EXTERN NSString * const MKLaunchOptionsMapSpanKey            NS_AVAILABLE(10_9, 6_0) API_UNAVAILABLE(tvos); // Key to an NSValue-encoded MKCoordinateSpan
 
-MK_EXTERN NSString * const MKLaunchOptionsCameraKey             API_AVAILABLE(macos(10.10), ios(7.1)) API_UNAVAILABLE(tvos); // Key to MKMapCamera object
+MK_EXTERN NSString * const MKLaunchOptionsCameraKey             NS_AVAILABLE(10_10, 7_1) API_UNAVAILABLE(tvos); // Key to MKMapCamera object
 
 
 @interface MKMapItem (MKMapItemSerialization) <NSSecureCoding>
 @end
 
-MK_EXTERN NSString * const MKMapItemTypeIdentifier API_AVAILABLE(macos(10.13), ios(11.0));
+MK_EXTERN NSString * const MKMapItemTypeIdentifier NS_AVAILABLE(10_13, 11_0);
 
 
 #if TARGET_OS_IOS
diff -ruN /tmp/22092-5719/MapKit.framework/Headers/MKMapView.h /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKMapView.h
--- /tmp/22092-5719/MapKit.framework/Headers/MKMapView.h	2019-07-29 14:47:50.000000000 -0400
+++ /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKMapView.h	2019-07-25 17:55:27.000000000 -0400
@@ -35,8 +35,8 @@
 	MKUserTrackingModeFollowWithHeading API_UNAVAILABLE(tvos), // the map follows the user's location and heading
 } NS_ENUM_AVAILABLE(NA, 5_0) __TVOS_AVAILABLE(9_2) API_UNAVAILABLE(watchos);
 
-MK_EXTERN NSString * const MKMapViewDefaultAnnotationViewReuseIdentifier API_AVAILABLE(macos(10.13), ios(11.0)) __TVOS_AVAILABLE(11_0);
-MK_EXTERN NSString * const MKMapViewDefaultClusterAnnotationViewReuseIdentifier API_AVAILABLE(macos(10.13), ios(11.0)) __TVOS_AVAILABLE(11_0);
+MK_EXTERN NSString * const MKMapViewDefaultAnnotationViewReuseIdentifier NS_AVAILABLE(10_13, 11_0) __TVOS_AVAILABLE(11_0);
+MK_EXTERN NSString * const MKMapViewDefaultClusterAnnotationViewReuseIdentifier NS_AVAILABLE(10_13, 11_0) __TVOS_AVAILABLE(11_0);
 
 #if TARGET_OS_IPHONE
 NS_CLASS_AVAILABLE(NA, 3_0) __TVOS_AVAILABLE(9_2) API_UNAVAILABLE(watchos)
@@ -80,8 +80,8 @@
 - (MKMapRect)mapRectThatFits:(MKMapRect)mapRect edgePadding:(NSEdgeInsets)insets;
 #endif
 
-@property (nonatomic, copy) MKMapCamera *camera API_AVAILABLE(macos(10.9), ios(7.0));
-- (void)setCamera:(MKMapCamera *)camera animated:(BOOL)animated API_AVAILABLE(macos(10.9), ios(7.0));
+@property (nonatomic, copy) MKMapCamera *camera NS_AVAILABLE(10_9, 7_0);
+- (void)setCamera:(MKMapCamera *)camera animated:(BOOL)animated NS_AVAILABLE(10_9, 7_0);
 
 @property (nonatomic, copy, null_resettable) MKMapCameraZoomRange *cameraZoomRange API_AVAILABLE(ios(13.0), macos(10.15), tvos(13.0)) API_UNAVAILABLE(watchos);
 - (void)setCameraZoomRange:(nullable MKMapCameraZoomRange *)cameraZoomRange animated:(BOOL)animated API_AVAILABLE(ios(13.0), macos(10.15), tvos(13.0)) API_UNAVAILABLE(watchos);
@@ -106,21 +106,21 @@
 @property (nonatomic, getter=isZoomEnabled) BOOL zoomEnabled;
 @property (nonatomic, getter=isScrollEnabled) BOOL scrollEnabled;
 // Rotate and pitch are enabled by default on Mac OS X and on iOS 7.0 and later.
-@property (nonatomic, getter=isRotateEnabled) BOOL rotateEnabled API_AVAILABLE(macos(10.9), ios(7.0)) API_UNAVAILABLE(tvos);
-@property (nonatomic, getter=isPitchEnabled) BOOL pitchEnabled API_AVAILABLE(macos(10.9), ios(7.0)) API_UNAVAILABLE(tvos);
+@property (nonatomic, getter=isRotateEnabled) BOOL rotateEnabled NS_AVAILABLE(10_9, 7_0) API_UNAVAILABLE(tvos);
+@property (nonatomic, getter=isPitchEnabled) BOOL pitchEnabled NS_AVAILABLE(10_9, 7_0) API_UNAVAILABLE(tvos);
 
-#if TARGET_OS_OSX || TARGET_OS_UIKITFORMAC
-@property (nonatomic) BOOL showsZoomControls API_AVAILABLE(macos(10.9), uikitformac(13.0)) API_UNAVAILABLE(ios, watchos, tvos);
+#if TARGET_OS_OSX || TARGET_OS_MACCATALYST
+@property (nonatomic) BOOL showsZoomControls API_AVAILABLE(macos(10.9), macCatalyst(13.0)) API_UNAVAILABLE(ios, watchos, tvos);
 #endif
 
 
-@property (nonatomic) BOOL showsCompass API_AVAILABLE(macos(10.9), ios(9.0)) API_UNAVAILABLE(tvos);
-@property (nonatomic) BOOL showsScale API_AVAILABLE(macos(10.10), ios(9.0));
+@property (nonatomic) BOOL showsCompass NS_AVAILABLE(10_9, 9_0) API_UNAVAILABLE(tvos);
+@property (nonatomic) BOOL showsScale NS_AVAILABLE(10_10, 9_0);
 
 @property (nonatomic, copy, nullable) MKPointOfInterestFilter *pointOfInterestFilter API_AVAILABLE(ios(13.0), macos(10.15), tvos(13.0)) API_UNAVAILABLE(watchos);
 @property (nonatomic) BOOL showsPointsOfInterest API_DEPRECATED("Use pointOfInterestFilter", macos(10.9, 10.15), ios(7.0, 13.0), tvos(9.0, 13.0)) API_UNAVAILABLE(watchos); // Affects MKMapTypeStandard and MKMapTypeHybrid
-@property (nonatomic) BOOL showsBuildings API_AVAILABLE(macos(10.9), ios(7.0)); // Affects MKMapTypeStandard
-@property (nonatomic) BOOL showsTraffic API_AVAILABLE(macos(10.11), ios(9.0)); // Affects MKMapTypeStandard and MKMapTypeHybrid
+@property (nonatomic) BOOL showsBuildings NS_AVAILABLE(10_9, 7_0); // Affects MKMapTypeStandard
+@property (nonatomic) BOOL showsTraffic NS_AVAILABLE(10_11, 9_0); // Affects MKMapTypeStandard and MKMapTypeHybrid
 
 // Set to YES to add the user location annotation to the map and start updating its location
 @property (nonatomic) BOOL showsUserLocation;
@@ -145,7 +145,7 @@
 - (void)removeAnnotations:(NSArray<id<MKAnnotation>> *)annotations;
 
 @property (nonatomic, readonly) NSArray<id<MKAnnotation>> *annotations;
-- (NSSet<id<MKAnnotation>> *)annotationsInMapRect:(MKMapRect)mapRect API_AVAILABLE(macos(10.9), ios(4.2));
+- (NSSet<id<MKAnnotation>> *)annotationsInMapRect:(MKMapRect)mapRect NS_AVAILABLE(10_9, 4_2);
 
 // Currently displayed view for an annotation; returns nil if the view for the annotation isn't being displayed.
 - (nullable MKAnnotationView *)viewForAnnotation:(id <MKAnnotation>)annotation;
@@ -154,10 +154,10 @@
 - (nullable MKAnnotationView *)dequeueReusableAnnotationViewWithIdentifier:(NSString *)identifier;
 
 // Used by the delegate to acquire a reusable annotation view, or create a new view for registered class, in lieu of allocating a new one. Throws an exception if view could not be aquired.
-- (MKAnnotationView *)dequeueReusableAnnotationViewWithIdentifier:(NSString *)identifier forAnnotation:(id<MKAnnotation>)annotation API_AVAILABLE(macos(10.13), ios(11.0)) __TVOS_AVAILABLE(11_0);
+- (MKAnnotationView *)dequeueReusableAnnotationViewWithIdentifier:(NSString *)identifier forAnnotation:(id<MKAnnotation>)annotation NS_AVAILABLE(10_13, 11_0) __TVOS_AVAILABLE(11_0);
 
 // Register a MKAnnotationView subclass to be instantiated when dequeueReusableAnnotationViewWithIdentifier: does not have a view to reuse.
-- (void)registerClass:(nullable Class)viewClass forAnnotationViewWithReuseIdentifier:(NSString *)identifier API_AVAILABLE(macos(10.13), ios(11.0)) __TVOS_AVAILABLE(11_0);
+- (void)registerClass:(nullable Class)viewClass forAnnotationViewWithReuseIdentifier:(NSString *)identifier NS_AVAILABLE(10_13, 11_0) __TVOS_AVAILABLE(11_0);
 
 // Select or deselect a given annotation.  Asks the delegate for the corresponding annotation view if necessary.
 - (void)selectAnnotation:(id <MKAnnotation>)annotation animated:(BOOL)animated;
@@ -169,38 +169,38 @@
 @property (nonatomic, readonly) CGRect annotationVisibleRect;
 
 // Position the map such that the provided array of annotations are all visible to the fullest extent possible.
-- (void)showAnnotations:(NSArray<id<MKAnnotation>> *)annotations animated:(BOOL)animated API_AVAILABLE(macos(10.9), ios(7.0));
+- (void)showAnnotations:(NSArray<id<MKAnnotation>> *)annotations animated:(BOOL)animated NS_AVAILABLE(10_9, 7_0);
 
 @end
 
 typedef NS_ENUM(NSInteger, MKOverlayLevel) {
     MKOverlayLevelAboveRoads = 0, // note that labels include shields and point of interest icons.
     MKOverlayLevelAboveLabels
-} API_AVAILABLE(macos(10.9), ios(7.0)) __TVOS_AVAILABLE(9_2) API_UNAVAILABLE(watchos);
+} NS_ENUM_AVAILABLE(10_9, 7_0) __TVOS_AVAILABLE(9_2) API_UNAVAILABLE(watchos);
 
 @interface MKMapView (OverlaysAPI)
 
 // Overlays are models used to represent areas to be drawn on top of the map.
 // This is in contrast to annotations, which represent points on the map.
 // Implement -mapView:rendererForOverlay: on MKMapViewDelegate to return the renderer for each overlay.
-- (void)addOverlay:(id <MKOverlay>)overlay level:(MKOverlayLevel)level API_AVAILABLE(macos(10.9), ios(7.0));
-- (void)addOverlays:(NSArray<id<MKOverlay>> *)overlays level:(MKOverlayLevel)level API_AVAILABLE(macos(10.9), ios(7.0));
+- (void)addOverlay:(id <MKOverlay>)overlay level:(MKOverlayLevel)level NS_AVAILABLE(10_9, 7_0);
+- (void)addOverlays:(NSArray<id<MKOverlay>> *)overlays level:(MKOverlayLevel)level NS_AVAILABLE(10_9, 7_0);
 
-- (void)removeOverlay:(id <MKOverlay>)overlay API_AVAILABLE(macos(10.9), ios(4.0));
-- (void)removeOverlays:(NSArray<id<MKOverlay>> *)overlays API_AVAILABLE(macos(10.9), ios(4.0));
+- (void)removeOverlay:(id <MKOverlay>)overlay NS_AVAILABLE(10_9, 4_0);
+- (void)removeOverlays:(NSArray<id<MKOverlay>> *)overlays NS_AVAILABLE(10_9, 4_0);
 
-- (void)insertOverlay:(id <MKOverlay>)overlay atIndex:(NSUInteger)index level:(MKOverlayLevel)level API_AVAILABLE(macos(10.9), ios(7.0));
+- (void)insertOverlay:(id <MKOverlay>)overlay atIndex:(NSUInteger)index level:(MKOverlayLevel)level NS_AVAILABLE(10_9, 7_0);
 
-- (void)insertOverlay:(id <MKOverlay>)overlay aboveOverlay:(id <MKOverlay>)sibling API_AVAILABLE(macos(10.9), ios(4.0));
-- (void)insertOverlay:(id <MKOverlay>)overlay belowOverlay:(id <MKOverlay>)sibling API_AVAILABLE(macos(10.9), ios(4.0));
+- (void)insertOverlay:(id <MKOverlay>)overlay aboveOverlay:(id <MKOverlay>)sibling NS_AVAILABLE(10_9, 4_0);
+- (void)insertOverlay:(id <MKOverlay>)overlay belowOverlay:(id <MKOverlay>)sibling NS_AVAILABLE(10_9, 4_0);
 
-- (void)exchangeOverlay:(id <MKOverlay>)overlay1 withOverlay:(id <MKOverlay>)overlay2 API_AVAILABLE(macos(10.9), ios(7.0));
+- (void)exchangeOverlay:(id <MKOverlay>)overlay1 withOverlay:(id <MKOverlay>)overlay2 NS_AVAILABLE(10_9, 7_0);
 
-@property (nonatomic, readonly) NSArray<id<MKOverlay>> *overlays API_AVAILABLE(macos(10.9), ios(4.0));
-- (NSArray<id<MKOverlay>> *)overlaysInLevel:(MKOverlayLevel)level API_AVAILABLE(macos(10.9), ios(7.0));
+@property (nonatomic, readonly) NSArray<id<MKOverlay>> *overlays NS_AVAILABLE(10_9, 4_0);
+- (NSArray<id<MKOverlay>> *)overlaysInLevel:(MKOverlayLevel)level NS_AVAILABLE(10_9, 7_0);
 
 // Current renderer for overlay; returns nil if the overlay is not shown.
-- (nullable MKOverlayRenderer *)rendererForOverlay:(id <MKOverlay>)overlay API_AVAILABLE(macos(10.9), ios(7.0));
+- (nullable MKOverlayRenderer *)rendererForOverlay:(id <MKOverlay>)overlay NS_AVAILABLE(10_9, 7_0);
 
 #if TARGET_OS_IPHONE
 // Currently displayed view for overlay; returns nil if the view has not been created yet.
@@ -209,11 +209,11 @@
 #endif
 
 // These methods operate implicitly on overlays in MKOverlayLevelAboveLabels and may be deprecated in a future release in favor of the methods that specify the level.
-- (void)addOverlay:(id <MKOverlay>)overlay API_AVAILABLE(macos(10.9), ios(4.0));
-- (void)addOverlays:(NSArray<id<MKOverlay>> *)overlays API_AVAILABLE(macos(10.9), ios(4.0));
+- (void)addOverlay:(id <MKOverlay>)overlay NS_AVAILABLE(10_9, 4_0);
+- (void)addOverlays:(NSArray<id<MKOverlay>> *)overlays NS_AVAILABLE(10_9, 4_0);
 
-- (void)insertOverlay:(id <MKOverlay>)overlay atIndex:(NSUInteger)index API_AVAILABLE(macos(10.9), ios(4.0));
-- (void)exchangeOverlayAtIndex:(NSUInteger)index1 withOverlayAtIndex:(NSUInteger)index2 API_AVAILABLE(macos(10.9), ios(4.0));
+- (void)insertOverlay:(id <MKOverlay>)overlay atIndex:(NSUInteger)index NS_AVAILABLE(10_9, 4_0);
+- (void)exchangeOverlayAtIndex:(NSUInteger)index1 withOverlayAtIndex:(NSUInteger)index2 NS_AVAILABLE(10_9, 4_0);
 
 @end
 
@@ -230,8 +230,8 @@
 - (void)mapViewDidFinishLoadingMap:(MKMapView *)mapView;
 - (void)mapViewDidFailLoadingMap:(MKMapView *)mapView withError:(NSError *)error;
 
-- (void)mapViewWillStartRenderingMap:(MKMapView *)mapView API_AVAILABLE(macos(10.9), ios(7.0));
-- (void)mapViewDidFinishRenderingMap:(MKMapView *)mapView fullyRendered:(BOOL)fullyRendered API_AVAILABLE(macos(10.9), ios(7.0));
+- (void)mapViewWillStartRenderingMap:(MKMapView *)mapView NS_AVAILABLE(10_9, 7_0);
+- (void)mapViewDidFinishRenderingMap:(MKMapView *)mapView fullyRendered:(BOOL)fullyRendered NS_AVAILABLE(10_9, 7_0);
 
 // mapView:viewForAnnotation: provides the view for each annotation.
 // This method may be called for all or some of the added annotations.
@@ -248,23 +248,23 @@
 - (void)mapView:(MKMapView *)mapView annotationView:(MKAnnotationView *)view calloutAccessoryControlTapped:(UIControl *)control API_UNAVAILABLE(tvos);
 #endif
 
-- (void)mapView:(MKMapView *)mapView didSelectAnnotationView:(MKAnnotationView *)view API_AVAILABLE(macos(10.9), ios(4.0));
-- (void)mapView:(MKMapView *)mapView didDeselectAnnotationView:(MKAnnotationView *)view API_AVAILABLE(macos(10.9), ios(4.0));
+- (void)mapView:(MKMapView *)mapView didSelectAnnotationView:(MKAnnotationView *)view NS_AVAILABLE(10_9, 4_0);
+- (void)mapView:(MKMapView *)mapView didDeselectAnnotationView:(MKAnnotationView *)view NS_AVAILABLE(10_9, 4_0);
 
-- (void)mapViewWillStartLocatingUser:(MKMapView *)mapView API_AVAILABLE(macos(10.9), ios(4.0));
-- (void)mapViewDidStopLocatingUser:(MKMapView *)mapView API_AVAILABLE(macos(10.9), ios(4.0));
-- (void)mapView:(MKMapView *)mapView didUpdateUserLocation:(MKUserLocation *)userLocation API_AVAILABLE(macos(10.9), ios(4.0));
-- (void)mapView:(MKMapView *)mapView didFailToLocateUserWithError:(NSError *)error API_AVAILABLE(macos(10.9), ios(4.0));
+- (void)mapViewWillStartLocatingUser:(MKMapView *)mapView NS_AVAILABLE(10_9, 4_0);
+- (void)mapViewDidStopLocatingUser:(MKMapView *)mapView NS_AVAILABLE(10_9, 4_0);
+- (void)mapView:(MKMapView *)mapView didUpdateUserLocation:(MKUserLocation *)userLocation NS_AVAILABLE(10_9, 4_0);
+- (void)mapView:(MKMapView *)mapView didFailToLocateUserWithError:(NSError *)error NS_AVAILABLE(10_9, 4_0);
 
 - (void)mapView:(MKMapView *)mapView annotationView:(MKAnnotationView *)view didChangeDragState:(MKAnnotationViewDragState)newState 
-   fromOldState:(MKAnnotationViewDragState)oldState API_AVAILABLE(macos(10.9), ios(4.0)) API_UNAVAILABLE(tvos);
+   fromOldState:(MKAnnotationViewDragState)oldState NS_AVAILABLE(10_9, 4_0) API_UNAVAILABLE(tvos);
 
 #if TARGET_OS_IPHONE
 - (void)mapView:(MKMapView *)mapView didChangeUserTrackingMode:(MKUserTrackingMode)mode animated:(BOOL)animated NS_AVAILABLE(NA, 5_0);
 #endif
 
-- (MKOverlayRenderer *)mapView:(MKMapView *)mapView rendererForOverlay:(id <MKOverlay>)overlay API_AVAILABLE(macos(10.9), ios(7.0));
-- (void)mapView:(MKMapView *)mapView didAddOverlayRenderers:(NSArray<MKOverlayRenderer *> *)renderers API_AVAILABLE(macos(10.9), ios(7.0));
+- (MKOverlayRenderer *)mapView:(MKMapView *)mapView rendererForOverlay:(id <MKOverlay>)overlay NS_AVAILABLE(10_9, 7_0);
+- (void)mapView:(MKMapView *)mapView didAddOverlayRenderers:(NSArray<MKOverlayRenderer *> *)renderers NS_AVAILABLE(10_9, 7_0);
 
 #if TARGET_OS_IPHONE
 // Prefer -mapView:rendererForOverlay:
@@ -275,7 +275,7 @@
 #endif
 
 // Return nil for default MKClusterAnnotation, it is illegal to return a cluster annotation not containing the identical array of member annotations given.
-- (MKClusterAnnotation *)mapView:(MKMapView *)mapView clusterAnnotationForMemberAnnotations:(NSArray<id<MKAnnotation>>*)memberAnnotations API_AVAILABLE(macos(10.13), ios(11.0)) __TVOS_AVAILABLE(11_0) API_UNAVAILABLE(watchos);
+- (MKClusterAnnotation *)mapView:(MKMapView *)mapView clusterAnnotationForMemberAnnotations:(NSArray<id<MKAnnotation>>*)memberAnnotations NS_AVAILABLE(10_13, 11_0) __TVOS_AVAILABLE(11_0) API_UNAVAILABLE(watchos);
 
 @end
 
diff -ruN /tmp/22092-5719/MapKit.framework/Headers/MKOverlay.h /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKOverlay.h
--- /tmp/22092-5719/MapKit.framework/Headers/MKOverlay.h	2019-07-29 14:47:49.000000000 -0400
+++ /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKOverlay.h	2019-07-25 17:52:12.000000000 -0400
@@ -29,7 +29,7 @@
 - (BOOL)intersectsMapRect:(MKMapRect)mapRect;
 
 // If this method is implemented and returns YES, MKMapView may use it as a hint to skip loading or drawing the built in map content in the area covered by this overlay.
-- (BOOL)canReplaceMapContent API_AVAILABLE(macos(10.9), ios(7.0));
+- (BOOL)canReplaceMapContent NS_AVAILABLE(10_9, 7_0);
 
 @end
 
diff -ruN /tmp/22092-5719/MapKit.framework/Headers/MKOverlayRenderer.h /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKOverlayRenderer.h
--- /tmp/22092-5719/MapKit.framework/Headers/MKOverlayRenderer.h	2019-07-29 14:47:50.000000000 -0400
+++ /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKOverlayRenderer.h	2019-07-25 17:52:14.000000000 -0400
@@ -54,6 +54,6 @@
 // Road widths are typically not drawn to scale on the map.  This function
 // returns the approximate width in points of roads at the specified zoomScale.
 // The result of this function is suitable for use with CGContextSetLineWidth.
-MK_EXTERN CGFloat MKRoadWidthAtZoomScale(MKZoomScale zoomScale) API_AVAILABLE(macos(10.9), ios(4.0)) __TVOS_AVAILABLE(9_2) API_UNAVAILABLE(watchos);
+MK_EXTERN CGFloat MKRoadWidthAtZoomScale(MKZoomScale zoomScale) NS_AVAILABLE(10_9, 4_0) __TVOS_AVAILABLE(9_2) API_UNAVAILABLE(watchos);
 
 NS_ASSUME_NONNULL_END
diff -ruN /tmp/22092-5719/MapKit.framework/Headers/MKOverlayView.h /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKOverlayView.h
--- /tmp/22092-5719/MapKit.framework/Headers/MKOverlayView.h	2019-07-29 14:47:50.000000000 -0400
+++ /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKOverlayView.h	2019-07-25 17:52:14.000000000 -0400
@@ -52,6 +52,6 @@
 // Road widths are typically not drawn to scale on the map.  This function
 // returns the approximate width in points of roads at the specified zoomScale.
 // The result of this function is suitable for use with CGContextSetLineWidth.
-MK_EXTERN CGFloat MKRoadWidthAtZoomScale(MKZoomScale zoomScale) API_AVAILABLE(macos(10.9), ios(4.0)) API_UNAVAILABLE(watchos);
+MK_EXTERN CGFloat MKRoadWidthAtZoomScale(MKZoomScale zoomScale) NS_AVAILABLE(10_9, 4_0) API_UNAVAILABLE(watchos);
 
 #endif // MK_SUPPORTS_VIEW_CLASSES
diff -ruN /tmp/22092-5719/MapKit.framework/Headers/MKPinAnnotationView.h /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKPinAnnotationView.h
--- /tmp/22092-5719/MapKit.framework/Headers/MKPinAnnotationView.h	2019-07-29 14:47:50.000000000 -0400
+++ /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKPinAnnotationView.h	2019-07-25 17:52:14.000000000 -0400
@@ -23,19 +23,19 @@
 @interface MKPinAnnotationView : MKAnnotationView
 
 #if TARGET_OS_IPHONE
-+ (UIColor *)redPinColor API_AVAILABLE(macos(10.11), ios(9.0));
-+ (UIColor *)greenPinColor API_AVAILABLE(macos(10.11), ios(9.0));
-+ (UIColor *)purplePinColor API_AVAILABLE(macos(10.11), ios(9.0));
++ (UIColor *)redPinColor NS_AVAILABLE(10_11, 9_0);
++ (UIColor *)greenPinColor NS_AVAILABLE(10_11, 9_0);
++ (UIColor *)purplePinColor NS_AVAILABLE(10_11, 9_0);
 #else
-+ (NSColor *)redPinColor API_AVAILABLE(macos(10.11), ios(9.0));
-+ (NSColor *)greenPinColor API_AVAILABLE(macos(10.11), ios(9.0));
-+ (NSColor *)purplePinColor API_AVAILABLE(macos(10.11), ios(9.0));
++ (NSColor *)redPinColor NS_AVAILABLE(10_11, 9_0);
++ (NSColor *)greenPinColor NS_AVAILABLE(10_11, 9_0);
++ (NSColor *)purplePinColor NS_AVAILABLE(10_11, 9_0);
 #endif
 
 #if TARGET_OS_IPHONE
-@property (NS_NONATOMIC_IOSONLY, strong, null_resettable) UIColor *pinTintColor API_AVAILABLE(macos(10.11), ios(9.0)) UI_APPEARANCE_SELECTOR;
+@property (NS_NONATOMIC_IOSONLY, strong, null_resettable) UIColor *pinTintColor NS_AVAILABLE(10_11, 9_0) UI_APPEARANCE_SELECTOR;
 #else
-@property (NS_NONATOMIC_IOSONLY, strong, null_resettable) NSColor *pinTintColor API_AVAILABLE(macos(10.11), ios(9.0));
+@property (NS_NONATOMIC_IOSONLY, strong, null_resettable) NSColor *pinTintColor NS_AVAILABLE(10_11, 9_0);
 #endif
 
 @property (nonatomic) BOOL animatesDrop;
diff -ruN /tmp/22092-5719/MapKit.framework/Headers/MKPlacemark.h /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKPlacemark.h
--- /tmp/22092-5719/MapKit.framework/Headers/MKPlacemark.h	2019-07-29 14:47:49.000000000 -0400
+++ /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKPlacemark.h	2019-07-25 17:52:13.000000000 -0400
@@ -16,7 +16,7 @@
 NS_CLASS_AVAILABLE(10_9, 3_0) __TVOS_AVAILABLE(9_2)
 @interface MKPlacemark : CLPlacemark <MKAnnotation>
 
-- (instancetype)initWithCoordinate:(CLLocationCoordinate2D)coordinate API_AVAILABLE(macos(10.12), ios(10.0)) __TVOS_AVAILABLE(10_0) __WATCHOS_AVAILABLE(3_0);
+- (instancetype)initWithCoordinate:(CLLocationCoordinate2D)coordinate NS_AVAILABLE(10_12, 10_0) __TVOS_AVAILABLE(10_0) __WATCHOS_AVAILABLE(3_0);
 
 // An address dictionary is a dictionary in the same form as returned by 
 // ABRecordCopyValue(person, kABPersonAddressProperty).
@@ -24,7 +24,7 @@
                  addressDictionary:(nullable NSDictionary<NSString *, id> *)addressDictionary;
 
 - (instancetype)initWithCoordinate:(CLLocationCoordinate2D)coordinate
-                 postalAddress:(nonnull CNPostalAddress *)postalAddress API_AVAILABLE(macos(10.12), ios(10.0)) __WATCHOS_AVAILABLE(3_0) __TVOS_UNAVAILABLE;
+                 postalAddress:(nonnull CNPostalAddress *)postalAddress NS_AVAILABLE(10_12, 10_0) __WATCHOS_AVAILABLE(3_0) __TVOS_UNAVAILABLE;
 
 // To create an MKPlacemark from a CLPlacemark, call [MKPlacemark initWithPlacemark:] passing the CLPlacemark instance that is returned by CLGeocoder.
 // See CLGeocoder.h and CLPlacemark.h in CoreLocation for more information.
diff -ruN /tmp/22092-5719/MapKit.framework/Headers/MKPointOfInterestCategory.h /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKPointOfInterestCategory.h
--- /tmp/22092-5719/MapKit.framework/Headers/MKPointOfInterestCategory.h	2019-07-29 14:47:50.000000000 -0400
+++ /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKPointOfInterestCategory.h	2019-07-25 17:45:54.000000000 -0400
@@ -37,11 +37,9 @@
 MK_EXTERN MKPointOfInterestCategory const MKPointOfInterestCategoryPark API_AVAILABLE(ios(13.0), macos(10.15), tvos(13.0)) API_UNAVAILABLE(watchos);
 MK_EXTERN MKPointOfInterestCategory const MKPointOfInterestCategoryParking API_AVAILABLE(ios(13.0), macos(10.15), tvos(13.0)) API_UNAVAILABLE(watchos);
 MK_EXTERN MKPointOfInterestCategory const MKPointOfInterestCategoryPharmacy API_AVAILABLE(ios(13.0), macos(10.15), tvos(13.0)) API_UNAVAILABLE(watchos);
-MK_EXTERN MKPointOfInterestCategory const MKPointOfInterestCategoryPlayground API_AVAILABLE(ios(13.0), macos(10.15), tvos(13.0)) API_UNAVAILABLE(watchos);
 MK_EXTERN MKPointOfInterestCategory const MKPointOfInterestCategoryPolice API_AVAILABLE(ios(13.0), macos(10.15), tvos(13.0)) API_UNAVAILABLE(watchos);
 MK_EXTERN MKPointOfInterestCategory const MKPointOfInterestCategoryPostOffice API_AVAILABLE(ios(13.0), macos(10.15), tvos(13.0)) API_UNAVAILABLE(watchos);
 MK_EXTERN MKPointOfInterestCategory const MKPointOfInterestCategoryPublicTransport API_AVAILABLE(ios(13.0), macos(10.15), tvos(13.0)) API_UNAVAILABLE(watchos);
-MK_EXTERN MKPointOfInterestCategory const MKPointOfInterestCategoryReligiousSite API_AVAILABLE(ios(13.0), macos(10.15), tvos(13.0)) API_UNAVAILABLE(watchos);
 MK_EXTERN MKPointOfInterestCategory const MKPointOfInterestCategoryRestaurant API_AVAILABLE(ios(13.0), macos(10.15), tvos(13.0)) API_UNAVAILABLE(watchos);
 MK_EXTERN MKPointOfInterestCategory const MKPointOfInterestCategoryRestroom API_AVAILABLE(ios(13.0), macos(10.15), tvos(13.0)) API_UNAVAILABLE(watchos);
 MK_EXTERN MKPointOfInterestCategory const MKPointOfInterestCategorySchool API_AVAILABLE(ios(13.0), macos(10.15), tvos(13.0)) API_UNAVAILABLE(watchos);
diff -ruN /tmp/22092-5719/MapKit.framework/Headers/MKTypes.h /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKTypes.h
--- /tmp/22092-5719/MapKit.framework/Headers/MKTypes.h	2019-07-29 14:47:50.000000000 -0400
+++ /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKTypes.h	2019-07-25 17:52:13.000000000 -0400
@@ -13,10 +13,10 @@
     MKMapTypeStandard = 0,
     MKMapTypeSatellite,
     MKMapTypeHybrid,
-    MKMapTypeSatelliteFlyover API_AVAILABLE(macos(10.11), ios(9.0)),
-    MKMapTypeHybridFlyover API_AVAILABLE(macos(10.11), ios(9.0)),
-    MKMapTypeMutedStandard API_AVAILABLE(macos(10.13), ios(11.0)) __TVOS_AVAILABLE(11_0),
-} API_AVAILABLE(macos(10.9), ios(3.0)) __TVOS_AVAILABLE(9_2) API_UNAVAILABLE(watchos);
+    MKMapTypeSatelliteFlyover NS_ENUM_AVAILABLE(10_11, 9_0),
+    MKMapTypeHybridFlyover NS_ENUM_AVAILABLE(10_11, 9_0),
+    MKMapTypeMutedStandard NS_ENUM_AVAILABLE(10_13, 11_0) __TVOS_AVAILABLE(11_0),
+} NS_ENUM_AVAILABLE(10_9, 3_0) __TVOS_AVAILABLE(9_2) API_UNAVAILABLE(watchos);
 
 MK_EXTERN NSString *MKErrorDomain __TVOS_AVAILABLE(9_2);
 
@@ -25,9 +25,9 @@
     MKErrorServerFailure,
     MKErrorLoadingThrottled,
     MKErrorPlacemarkNotFound,
-    MKErrorDirectionsNotFound API_AVAILABLE(macos(10.9), ios(7.0)),
+    MKErrorDirectionsNotFound NS_ENUM_AVAILABLE(10_9, 7_0),
     MKErrorDecodingFailed API_AVAILABLE(ios(13.0), tvos(13.0), macos(10.15)) API_UNAVAILABLE(watchos),
-} API_AVAILABLE(macos(10.9), ios(3.0)) __TVOS_AVAILABLE(9_2) API_UNAVAILABLE(watchos);
+} NS_ENUM_AVAILABLE(10_9, 3_0) __TVOS_AVAILABLE(9_2) API_UNAVAILABLE(watchos);
 
 typedef NS_ENUM(NSInteger, MKFeatureVisibility) {
     MKFeatureVisibilityAdaptive,
diff -ruN /tmp/22092-5719/MapKit.framework/Headers/MKUserLocation.h /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKUserLocation.h
--- /tmp/22092-5719/MapKit.framework/Headers/MKUserLocation.h	2019-07-29 14:47:50.000000000 -0400
+++ /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKUserLocation.h	2019-07-25 17:52:14.000000000 -0400
@@ -23,7 +23,7 @@
 @property (readonly, nonatomic, nullable) CLLocation *location;
 
 // Returns nil if not in MKUserTrackingModeFollowWithHeading
-@property (readonly, nonatomic, nullable) CLHeading *heading API_AVAILABLE(macos(10.9), ios(5.0)) API_UNAVAILABLE(tvos);
+@property (readonly, nonatomic, nullable) CLHeading *heading NS_AVAILABLE(10_9, 5_0) API_UNAVAILABLE(tvos);
 
 // The title to be displayed for the user location annotation.
 @property (nonatomic, copy, nullable) NSString *title;
diff -ruN /tmp/22092-5719/MapKit.framework/Headers/MapKit.h /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MapKit.h
--- /tmp/22092-5719/MapKit.framework/Headers/MapKit.h	2019-07-29 14:47:50.000000000 -0400
+++ /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MapKit.h	2019-07-25 17:56:55.000000000 -0400
@@ -69,9 +69,9 @@
 #import <MapKit/MKUserTrackingBarButtonItem.h>
 #endif // TARGET_OS_IPHONE
 
-#if TARGET_OS_IOS || TARGET_OS_UIKITFORMAC
+#if TARGET_OS_IOS || TARGET_OS_MACCATALYST
 #import <MapKit/MKCompassButton.h>
 #import <MapKit/MKUserTrackingButton.h>
-#endif // TARGET_OS_IOS || TARGET_OS_UIKITFORMAC
+#endif // TARGET_OS_IOS || TARGET_OS_MACCATALYST
 
 #endif // __has_include(<MapKit/MKMapView.h>)
diff -ruN /tmp/22092-5719/MapKit.framework/Headers/NSUserActivity+MKMapItem.h /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/NSUserActivity+MKMapItem.h
--- /tmp/22092-5719/MapKit.framework/Headers/NSUserActivity+MKMapItem.h	2019-07-29 14:47:49.000000000 -0400
+++ /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/NSUserActivity+MKMapItem.h	2019-07-25 17:52:14.000000000 -0400
@@ -11,6 +11,6 @@
 
 @interface NSUserActivity (MKMapItem)
 
-@property (nonatomic, strong) MKMapItem *mapItem API_AVAILABLE(macos(10.12), ios(10.0)) __TVOS_AVAILABLE(10_0) __WATCHOS_AVAILABLE(3_0);
+@property (nonatomic, strong) MKMapItem *mapItem NS_AVAILABLE(10_12, 10_0) __TVOS_AVAILABLE(10_0) __WATCHOS_AVAILABLE(3_0);
 
 @end

```