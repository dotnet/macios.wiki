#MapKit.framework
https://github.com/xamarin/xamarin-macios/pull/9314

``` diff
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKAnnotationView.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKAnnotationView.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKAnnotationView.h	2020-03-06 13:50:48.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKAnnotationView.h	2020-06-06 08:31:33.000000000 -0400
@@ -33,10 +33,17 @@
 static const MKFeatureDisplayPriority MKFeatureDisplayPriorityDefaultHigh NS_AVAILABLE(10_13, 11_0) __TVOS_AVAILABLE(11_0) API_UNAVAILABLE(watchos) = 750;
 static const MKFeatureDisplayPriority MKFeatureDisplayPriorityDefaultLow NS_AVAILABLE(10_13, 11_0) __TVOS_AVAILABLE(11_0) API_UNAVAILABLE(watchos) = 250;
 
+typedef float MKAnnotationViewZPriority NS_TYPED_EXTENSIBLE_ENUM API_AVAILABLE(ios(14.0), macos(10.16), tvos(14.0)) API_UNAVAILABLE(watchos);
+static const MKAnnotationViewZPriority MKAnnotationViewZPriorityMax API_AVAILABLE(ios(14.0), macos(10.16), tvos(14.0)) API_UNAVAILABLE(watchos) = 1000;
+static const MKAnnotationViewZPriority MKAnnotationViewZPriorityDefaultSelected API_AVAILABLE(ios(14.0), macos(10.16), tvos(14.0)) API_UNAVAILABLE(watchos) = 1000;
+static const MKAnnotationViewZPriority MKAnnotationViewZPriorityDefaultUnselected API_AVAILABLE(ios(14.0), macos(10.16), tvos(14.0)) API_UNAVAILABLE(watchos) = 500;
+static const MKAnnotationViewZPriority MKAnnotationViewZPriorityMin API_AVAILABLE(ios(14.0), macos(10.16), tvos(14.0)) API_UNAVAILABLE(watchos) = 0;
+
 typedef NS_ENUM(NSInteger, MKAnnotationViewCollisionMode) {
     MKAnnotationViewCollisionModeRectangle,
-    MKAnnotationViewCollisionModeCircle
-} NS_AVAILABLE(10_13, 11_0) __TVOS_AVAILABLE(11_0) API_UNAVAILABLE(watchos);
+    MKAnnotationViewCollisionModeCircle,
+    MKAnnotationViewCollisionModeNone API_AVAILABLE(ios(14.0), macos(10.16), tvos(14.0)) API_UNAVAILABLE(watchos)
+} API_AVAILABLE(ios(11.0), macos(10.13), tvos(11.0)) API_UNAVAILABLE(watchos);
 
 @protocol MKAnnotation;
 
@@ -134,6 +141,9 @@
 // Default is MKFeatureDisplayPriorityRequired, other values opts into collision occlusion by priority.
 @property (nonatomic) MKFeatureDisplayPriority displayPriority NS_AVAILABLE(10_13, 11_0) __TVOS_AVAILABLE(11_0);
 
+@property (nonatomic) MKAnnotationViewZPriority zPriority API_AVAILABLE(ios(14.0), macos(10.16), tvos(14.0)) API_UNAVAILABLE(watchos);
+@property (nonatomic) MKAnnotationViewZPriority selectedZPriority API_AVAILABLE(ios(14.0), macos(10.16), tvos(14.0)) API_UNAVAILABLE(watchos);
+
 // Default collision mode is rectangle.
 @property (nonatomic) MKAnnotationViewCollisionMode collisionMode NS_AVAILABLE(10_13, 11_0) __TVOS_AVAILABLE(11_0);
 
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKCircleRenderer.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKCircleRenderer.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKCircleRenderer.h	2020-03-06 13:47:49.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKCircleRenderer.h	2020-06-18 10:46:49.000000000 -0400
@@ -17,6 +17,14 @@
 
 @property (nonatomic, readonly) MKCircle *circle;
 
+/* These values define the subregion of the path used to draw the
+ * stroke. The values must be in the range [0,1] with zero
+ * representing North, and positive values increasing in the clockwise direction.
+ * strokeStart defaults to 0 and strokeEnd to 1
+ */
+@property (nonatomic, assign) CGFloat strokeStart API_AVAILABLE(ios(14.0), tvos(14.0), macos(10.16)) API_UNAVAILABLE(watchos);
+@property (nonatomic, assign) CGFloat strokeEnd API_AVAILABLE(ios(14.0), tvos(14.0), macos(10.16)) API_UNAVAILABLE(watchos);
+
 @end
 
 NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKCompassButton.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKCompassButton.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKCompassButton.h	2020-03-06 13:47:48.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKCompassButton.h	2020-06-18 10:46:48.000000000 -0400
@@ -5,15 +5,27 @@
 //  Copyright © 2017 Apple, Inc. All rights reserved.
 //
 
-#import <UIKit/UIView.h>
+#import <MapKit/MKFoundation.h>
 #import <MapKit/MKTypes.h>
 
+#if MK_SUPPORTS_VIEW_CLASSES
+
+#if TARGET_OS_IPHONE
+#import <UIKit/UIKit.h>
+#else
+#import <AppKit/AppKit.h>
+#endif
+
 @class MKMapView;
 
 NS_ASSUME_NONNULL_BEGIN
 
-NS_CLASS_AVAILABLE_IOS(11_0) __TVOS_UNAVAILABLE
+API_AVAILABLE(ios(11), macos(10.16), macCatalyst(13.0)) API_UNAVAILABLE(watchos, tvos)
+#if TARGET_OS_IPHONE
 @interface MKCompassButton : UIView
+#else
+@interface MKCompassButton : NSView
+#endif
 
 + (instancetype)compassButtonWithMapView:(nullable MKMapView *)mapView;
 @property (nonatomic, nullable, weak) MKMapView *mapView;
@@ -22,3 +34,5 @@
 @end
 
 NS_ASSUME_NONNULL_END
+
+#endif
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKGradientPolylineRenderer.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKGradientPolylineRenderer.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKGradientPolylineRenderer.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKGradientPolylineRenderer.h	2020-06-18 10:46:49.000000000 -0400
@@ -0,0 +1,28 @@
+//
+//  MKMultiPolylineRenderer.h
+//  MapKit
+//
+//  Copyright (c) 2020, Apple Inc. All rights reserved.
+//
+
+#import <MapKit/MKFoundation.h>
+#import <MapKit/MKPolylineRenderer.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+API_AVAILABLE(ios(14.0), tvos(14.0), macos(10.16)) API_UNAVAILABLE(watchos)
+@interface MKGradientPolylineRenderer : MKPolylineRenderer
+
+@property (nonatomic, copy, readonly) NSArray<NSNumber *> *locations NS_REFINED_FOR_SWIFT;
+
+#if TARGET_OS_IPHONE
+@property (nonatomic, copy, readonly) NSArray<UIColor *> *colors;
+- (void)setColors:(NSArray<UIColor *> *)colors atLocations:(NSArray<NSNumber *> *)locations NS_REFINED_FOR_SWIFT;
+#else
+@property (nonatomic, copy, readonly) NSArray<NSColor *> *colors;
+- (void)setColors:(NSArray<NSColor *> *)colors atLocations:(NSArray<NSNumber *> *)locations NS_REFINED_FOR_SWIFT;
+#endif
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKLocalPointsOfInterestRequest.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKLocalPointsOfInterestRequest.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKLocalPointsOfInterestRequest.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKLocalPointsOfInterestRequest.h	2020-06-18 10:46:49.000000000 -0400
@@ -0,0 +1,30 @@
+//
+//  MKLocalPointsOfInterestRequest.h
+//  MapKit
+//
+//  Copyright (c) 2020, Apple Inc. All rights reserved.
+//
+
+#import <MapKit/MKGeometry.h>
+#import <MapKit/MKPointOfInterestFilter.h>
+
+MK_EXTERN const CLLocationDistance MKPointsOfInterestRequestMaxRadius API_AVAILABLE(ios(14.0), macos(10.16), tvos(14.0)) API_UNAVAILABLE(watchos);
+
+NS_ASSUME_NONNULL_BEGIN
+
+API_AVAILABLE(ios(14.0), macos(10.16), tvos(14.0)) API_UNAVAILABLE(watchos)
+@interface MKLocalPointsOfInterestRequest : NSObject <NSCopying>
+
+- (instancetype)init NS_UNAVAILABLE;
+- (instancetype)initWithCenterCoordinate:(CLLocationCoordinate2D)coordinate radius:(CLLocationDistance)radius NS_DESIGNATED_INITIALIZER;
+- (instancetype)initWithCoordinateRegion:(MKCoordinateRegion)region NS_DESIGNATED_INITIALIZER;
+
+@property (nonatomic, readonly) CLLocationCoordinate2D coordinate;
+@property (nonatomic, readonly) CLLocationDistance radius;
+@property (nonatomic, readonly) MKCoordinateRegion region;
+@property (nonatomic, copy, nullable) MKPointOfInterestFilter *pointOfInterestFilter;
+
+@end
+
+NS_ASSUME_NONNULL_END
+
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKLocalSearch.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKLocalSearch.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKLocalSearch.h	2020-03-06 13:47:48.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKLocalSearch.h	2020-06-18 10:46:49.000000000 -0400
@@ -9,6 +9,7 @@
 
 NS_ASSUME_NONNULL_BEGIN
 
+@class MKLocalPointsOfInterestRequest;
 @class MKLocalSearchRequest;
 @class MKLocalSearchResponse;
 
@@ -21,6 +22,10 @@
 // after this method returns do not affect the request used in -startWithCompletionHandler:
 - (instancetype)initWithRequest:(MKLocalSearchRequest *)request NS_DESIGNATED_INITIALIZER;
 
+// The request will be copied during initialization, so any changes made to the request
+// after this method returns do not affect the request used in -startWithCompletionHandler:
+- (instancetype)initWithPointsOfInterestRequest:(MKLocalPointsOfInterestRequest *)request NS_DESIGNATED_INITIALIZER API_AVAILABLE(ios(14.0), macos(10.16), tvos(14.0)) API_UNAVAILABLE(watchos);
+
 // Any calls to -startWithCompletionHandler: while -[MKLocalSearch isSearching] will fail.
 // completionHandler will be called on the main queue
 - (void)startWithCompletionHandler:(MKLocalSearchCompletionHandler)completionHandler;
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKMapView.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKMapView.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKMapView.h	2020-03-09 19:13:32.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKMapView.h	2020-06-18 10:55:30.000000000 -0400
@@ -32,8 +32,8 @@
 typedef NS_ENUM(NSInteger, MKUserTrackingMode) {
 	MKUserTrackingModeNone = 0, // the user's location is not followed
 	MKUserTrackingModeFollow, // the map follows the user's location
-	MKUserTrackingModeFollowWithHeading API_UNAVAILABLE(tvos), // the map follows the user's location and heading
-} NS_ENUM_AVAILABLE(NA, 5_0) __TVOS_AVAILABLE(9_2) API_UNAVAILABLE(watchos);
+    MKUserTrackingModeFollowWithHeading API_UNAVAILABLE(macos) API_UNAVAILABLE(tvos), // the map follows the user's location and heading
+} API_AVAILABLE(ios(5.0), tvos(9.2), macos(10.16)) API_UNAVAILABLE(watchos);
 
 MK_EXTERN NSString * const MKMapViewDefaultAnnotationViewReuseIdentifier NS_AVAILABLE(10_13, 11_0) __TVOS_AVAILABLE(11_0);
 MK_EXTERN NSString * const MKMapViewDefaultClusterAnnotationViewReuseIdentifier NS_AVAILABLE(10_13, 11_0) __TVOS_AVAILABLE(11_0);
@@ -109,11 +109,8 @@
 @property (nonatomic, getter=isRotateEnabled) BOOL rotateEnabled NS_AVAILABLE(10_9, 7_0) API_UNAVAILABLE(tvos);
 @property (nonatomic, getter=isPitchEnabled) BOOL pitchEnabled NS_AVAILABLE(10_9, 7_0) API_UNAVAILABLE(tvos);
 
-#if TARGET_OS_OSX || TARGET_OS_MACCATALYST
+@property (nonatomic) BOOL showsPitchControl API_AVAILABLE(macos(10.16), macCatalyst(14.0)) API_UNAVAILABLE(ios, watchos, tvos);
 @property (nonatomic) BOOL showsZoomControls API_AVAILABLE(macos(10.9), macCatalyst(13.0)) API_UNAVAILABLE(ios, watchos, tvos);
-#endif
-
-
 @property (nonatomic) BOOL showsCompass NS_AVAILABLE(10_9, 9_0) API_UNAVAILABLE(tvos);
 @property (nonatomic) BOOL showsScale NS_AVAILABLE(10_10, 9_0);
 
@@ -128,10 +125,8 @@
 // The annotation representing the user's location
 @property (nonatomic, readonly) MKUserLocation *userLocation;
 
-#if TARGET_OS_IPHONE
-@property (nonatomic) MKUserTrackingMode userTrackingMode NS_AVAILABLE(NA, 5_0);
-- (void)setUserTrackingMode:(MKUserTrackingMode)mode animated:(BOOL)animated NS_AVAILABLE(NA, 5_0);
-#endif
+@property (nonatomic) MKUserTrackingMode userTrackingMode API_AVAILABLE(ios(5.0), tvos(9.2), macos(10.16)) API_UNAVAILABLE(watchos);
+- (void)setUserTrackingMode:(MKUserTrackingMode)mode animated:(BOOL)animated API_AVAILABLE(ios(5.0), tvos(9.2), macos(10.16)) API_UNAVAILABLE(watchos);
 
 // Returns YES if the user's location is displayed within the currently visible map region.
 @property (nonatomic, readonly, getter=isUserLocationVisible) BOOL userLocationVisible;
@@ -259,9 +254,7 @@
 - (void)mapView:(MKMapView *)mapView annotationView:(MKAnnotationView *)view didChangeDragState:(MKAnnotationViewDragState)newState 
    fromOldState:(MKAnnotationViewDragState)oldState NS_AVAILABLE(10_9, 4_0) API_UNAVAILABLE(tvos);
 
-#if TARGET_OS_IPHONE
-- (void)mapView:(MKMapView *)mapView didChangeUserTrackingMode:(MKUserTrackingMode)mode animated:(BOOL)animated NS_AVAILABLE(NA, 5_0);
-#endif
+- (void)mapView:(MKMapView *)mapView didChangeUserTrackingMode:(MKUserTrackingMode)mode animated:(BOOL)animated API_AVAILABLE(ios(5.0), tvos(9.2), macos(10.16)) API_UNAVAILABLE(watchos);
 
 - (MKOverlayRenderer *)mapView:(MKMapView *)mapView rendererForOverlay:(id <MKOverlay>)overlay NS_AVAILABLE(10_9, 7_0);
 - (void)mapView:(MKMapView *)mapView didAddOverlayRenderers:(NSArray<MKOverlayRenderer *> *)renderers NS_AVAILABLE(10_9, 7_0);
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKMarkerAnnotationView.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKMarkerAnnotationView.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKMarkerAnnotationView.h	2020-03-06 13:47:48.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKMarkerAnnotationView.h	2020-06-18 10:46:49.000000000 -0400
@@ -14,18 +14,27 @@
 
 NS_ASSUME_NONNULL_BEGIN
 
-NS_CLASS_AVAILABLE_IOS(11_0) __TVOS_AVAILABLE(11_0) API_UNAVAILABLE(watchos)
+API_AVAILABLE(ios(11.0), tvos(11.0), macos(10.16)) API_UNAVAILABLE(watchos)
 @interface MKMarkerAnnotationView : MKAnnotationView
 
 @property (nonatomic) MKFeatureVisibility titleVisibility;
 @property (nonatomic) MKFeatureVisibility subtitleVisibility;
 
+#if TARGET_OS_IPHONE
 @property (nonatomic, copy, nullable) UIColor *markerTintColor UI_APPEARANCE_SELECTOR;
 
 @property (nonatomic, copy, nullable) UIColor *glyphTintColor UI_APPEARANCE_SELECTOR;
 @property (nonatomic, copy, nullable) NSString *glyphText UI_APPEARANCE_SELECTOR;
 @property (nonatomic, copy, nullable) UIImage *glyphImage UI_APPEARANCE_SELECTOR;
 @property (nonatomic, copy, nullable) UIImage *selectedGlyphImage UI_APPEARANCE_SELECTOR;
+#else
+@property (nonatomic, copy, nullable) NSColor *markerTintColor;
+
+@property (nonatomic, copy, nullable) NSColor *glyphTintColor;
+@property (nonatomic, copy, nullable) NSString *glyphText;
+@property (nonatomic, copy, nullable) NSImage *glyphImage;
+@property (nonatomic, copy, nullable) NSImage *selectedGlyphImage;
+#endif
 
 @property (nonatomic) BOOL animatesWhenAdded;
 
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKMultiPoint.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKMultiPoint.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKMultiPoint.h	2020-03-06 13:47:48.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKMultiPoint.h	2020-06-18 10:46:48.000000000 -0400
@@ -22,6 +22,11 @@
 // must be large enough to hold range.length coordinates.
 - (void)getCoordinates:(CLLocationCoordinate2D *)coords range:(NSRange)range;
 
+// Conveniences for determining the location/fraction (0.0 -> 1.0) distance-wise
+// at which a point or set of points exists on the shape
+- (CGFloat)locationAtPointIndex:(NSUInteger)index API_AVAILABLE(ios(14.0), tvos(14.0), macos(10.16)) API_UNAVAILABLE(watchos);
+- (NSArray<NSNumber *> *)locationsAtPointIndexes:(NSIndexSet *)indexes NS_REFINED_FOR_SWIFT API_AVAILABLE(ios(14.0), tvos(14.0), macos(10.16)) API_UNAVAILABLE(watchos);
+
 @end
 
 NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKPitchControl.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKPitchControl.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKPitchControl.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKPitchControl.h	2020-06-18 10:46:49.000000000 -0400
@@ -0,0 +1,37 @@
+//
+//  MKPitchControl.h
+//  MapKit
+//
+//  Created by Sean Meiners on 2/24/20.
+//  Copyright © 2020 Apple, Inc. All rights reserved.
+//
+
+#import <MapKit/MKFoundation.h>
+
+#if MK_SUPPORTS_VIEW_CLASSES
+
+#if TARGET_OS_IPHONE
+#import <UIKit/UIKit.h>
+#else
+#import <AppKit/AppKit.h>
+#endif
+
+@class MKMapView;
+
+NS_ASSUME_NONNULL_BEGIN
+
+API_AVAILABLE(macos(10.16), macCatalyst(14.0)) API_UNAVAILABLE(ios, watchos, tvos)
+#if TARGET_OS_IPHONE
+@interface MKPitchControl : UIView
+#else
+@interface MKPitchControl : NSView
+#endif
+
++ (instancetype)pitchControlWithMapView:(nullable MKMapView *)mapView;
+@property (nonatomic, nullable, weak) MKMapView *mapView;
+
+@end
+
+NS_ASSUME_NONNULL_END
+
+#endif // MK_SUPPORTS_VIEW_CLASSES
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKPolygonRenderer.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKPolygonRenderer.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKPolygonRenderer.h	2020-03-06 13:47:48.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKPolygonRenderer.h	2020-06-18 10:46:48.000000000 -0400
@@ -16,6 +16,15 @@
 - (instancetype)initWithPolygon:(MKPolygon *)polygon;
 @property (nonatomic, readonly) MKPolygon *polygon;
 
+/* These values define the subregion of the path used to draw the
+ * stroke. The values must be in the range [0,1] with zero
+ * representing the start of the path and one the end. Values in
+ * between zero and one are interpolated linearly along the length.
+ * strokeStart defaults to 0 and strokeEnd to 1
+ */
+@property (nonatomic, assign) CGFloat strokeStart API_AVAILABLE(ios(14.0), tvos(14.0), macos(10.16)) API_UNAVAILABLE(watchos);
+@property (nonatomic, assign) CGFloat strokeEnd API_AVAILABLE(ios(14.0), tvos(14.0), macos(10.16)) API_UNAVAILABLE(watchos);
+
 @end
 
 NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKPolylineRenderer.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKPolylineRenderer.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKPolylineRenderer.h	2020-03-06 13:47:49.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKPolylineRenderer.h	2020-06-18 10:46:49.000000000 -0400
@@ -18,6 +18,15 @@
 
 @property (nonatomic, readonly) MKPolyline *polyline;
 
+/* These values define the subregion of the path used to draw the
+ * polyline. The values must be in the range [0,1] with zero
+ * representing the start of the polyline and one the end. Values in
+ * between zero and one are interpolated linearly along the polyline
+ * length. strokeStart defaults to 0 and strokeEnd to 1
+ */
+@property (nonatomic, assign) CGFloat strokeStart API_AVAILABLE(ios(14.0), tvos(14.0), macos(10.16)) API_UNAVAILABLE(watchos);
+@property (nonatomic, assign) CGFloat strokeEnd API_AVAILABLE(ios(14.0), tvos(14.0), macos(10.16)) API_UNAVAILABLE(watchos);
+
 @end
 
 NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKTypes.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKTypes.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKTypes.h	2020-03-06 13:47:48.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKTypes.h	2020-06-18 10:46:48.000000000 -0400
@@ -33,6 +33,6 @@
     MKFeatureVisibilityAdaptive,
     MKFeatureVisibilityHidden,
     MKFeatureVisibilityVisible
-} API_AVAILABLE(ios(11.0), tvos(11.0)) API_UNAVAILABLE(macos, watchos);
+} API_AVAILABLE(ios(11.0), tvos(11.0), macos(10.16)) API_UNAVAILABLE(watchos);
 
 NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKUserLocationView.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKUserLocationView.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKUserLocationView.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKUserLocationView.h	2020-06-18 10:46:48.000000000 -0400
@@ -0,0 +1,23 @@
+//
+//  MKUserLocationView.h
+//  MapKit
+//
+//  Copyright © 2019 Apple, Inc. All rights reserved.
+//
+
+#import <MapKit/MKFoundation.h>
+
+#if MK_SUPPORTS_VIEW_CLASSES
+
+#import <MapKit/MKAnnotationView.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+API_AVAILABLE(ios(14.0), tvos(14.0), macos(10.16)) API_UNAVAILABLE(watchos)
+@interface MKUserLocationView : MKAnnotationView
+
+@end
+
+NS_ASSUME_NONNULL_END
+
+#endif // MK_SUPPORTS_VIEW_CLASSES
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKZoomControl.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKZoomControl.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKZoomControl.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKZoomControl.h	2020-06-18 10:46:49.000000000 -0400
@@ -0,0 +1,37 @@
+//
+//  MKZoomView.h
+//  MapKit
+//
+//  Created by Sean Meiners on 2/27/20.
+//  Copyright © 2020 Apple, Inc. All rights reserved.
+//
+
+#import <MapKit/MKFoundation.h>
+
+#if MK_SUPPORTS_VIEW_CLASSES
+
+#if TARGET_OS_IPHONE
+#import <UIKit/UIKit.h>
+#else
+#import <AppKit/AppKit.h>
+#endif
+
+@class MKMapView;
+
+NS_ASSUME_NONNULL_BEGIN
+
+API_AVAILABLE(macos(10.16), macCatalyst(14.0)) API_UNAVAILABLE(ios, watchos, tvos)
+#if TARGET_OS_IPHONE
+@interface MKZoomControl : UIView
+#else
+@interface MKZoomControl : NSView
+#endif
+
++ (instancetype)zoomControlWithMapView:(nullable MKMapView *)mapView;
+@property (nonatomic, nullable, weak) MKMapView *mapView;
+
+@end
+
+NS_ASSUME_NONNULL_END
+
+#endif // MK_SUPPORTS_VIEW_CLASSES
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MapKit.apinotes /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MapKit.apinotes
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MapKit.apinotes	2020-04-27 23:09:15.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MapKit.apinotes	2020-06-18 03:05:56.000000000 -0400
@@ -55,6 +55,11 @@
   - Selector: "convertRegion:toRectToView:"
     MethodKind: Instance
     SwiftName: "convert(_:toRectTo:)"
+- Name: MKLocalSearch
+  Methods:
+  - Selector: "initWithPointsOfInterestRequest:"
+    MethodKind: Instance
+    SwiftName: "init(request:)"
 - Name: MKOverlayRenderer
   Methods:
   - Selector: "setNeedsDisplayInMapRect:"
@@ -156,6 +161,8 @@
   SwiftName: MKMapRect.world
 - Name: MKMapRectNull
   SwiftName: MKMapRect.null
+- Name: MKPointsOfInterestRequestMaxRadius
+  SwiftName: MKLocalPointsOfInterestRequest.maxRadius
 Tags:
 - Name: MKErrorCode
   NSErrorDomain: MKErrorDomain
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MapKit.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MapKit.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MapKit.h	2020-03-06 13:50:43.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MapKit.h	2020-06-18 10:46:49.000000000 -0400
@@ -17,9 +17,12 @@
 #if __has_include(<MapKit/MKMapView.h>)
 #import <MapKit/MKAnnotationView.h>
 #import <MapKit/MKMapView.h>
+#import <MapKit/MKMarkerAnnotationView.h>
 #import <MapKit/MKPinAnnotationView.h>
 #import <MapKit/MKUserLocation.h>
+#import <MapKit/MKUserLocationView.h>
 #import <MapKit/MKClusterAnnotation.h>
+#import <MapKit/MKCompassButton.h>
 #import <MapKit/MKOverlay.h>
 #import <MapKit/MKShape.h>
 #import <MapKit/MKPointAnnotation.h>
@@ -32,11 +35,13 @@
 #import <MapKit/MKPolygon.h>
 #import <MapKit/MKCircle.h>
 #import <MapKit/MKGeodesicPolyline.h>
+#import <MapKit/MKGradientPolylineRenderer.h>
 #import <MapKit/MKOverlayRenderer.h>
 #import <MapKit/MKOverlayPathRenderer.h>
 #import <MapKit/MKPolygonRenderer.h>
 #import <MapKit/MKPolylineRenderer.h>
 #import <MapKit/MKCircleRenderer.h>
+#import <MapKit/MKLocalPointsOfInterestRequest.h>
 #import <MapKit/MKLocalSearch.h>
 #import <MapKit/MKLocalSearchCompleter.h>
 #import <MapKit/MKLocalSearchRequest.h>
@@ -56,10 +61,11 @@
 #import <MapKit/MKMapCameraBoundary.h>
 #import <MapKit/MKPointOfInterestCategory.h>
 #import <MapKit/MKPointOfInterestFilter.h>
+#import <MapKit/MKPitchControl.h>
+#import <MapKit/MKZoomControl.h>
 
 #if TARGET_OS_IPHONE
 #import <MapKit/MKReverseGeocoder.h>
-#import <MapKit/MKMarkerAnnotationView.h>
 #import <MapKit/MKOverlayView.h>
 #import <MapKit/MKOverlayPathView.h>
 #import <MapKit/MKPolygonView.h>
@@ -70,7 +76,6 @@
 #endif // TARGET_OS_IPHONE
 
 #if TARGET_OS_IOS || TARGET_OS_MACCATALYST
-#import <MapKit/MKCompassButton.h>
 #import <MapKit/MKUserTrackingButton.h>
 #endif // TARGET_OS_IOS || TARGET_OS_MACCATALYST
 

```