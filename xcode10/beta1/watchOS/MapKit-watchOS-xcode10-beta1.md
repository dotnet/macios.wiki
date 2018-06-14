#MapKit.framework
https://github.com/xamarin/xamarin-macios/pull/4256

``` diff
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKAnnotationView.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKAnnotationView.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKAnnotationView.h	1969-12-31 16:00:00.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKAnnotationView.h	2018-05-30 21:11:01.000000000 -0700
@@ -0,0 +1,146 @@
+//
+//  MKAnnotationView.h
+//  MapKit
+//
+//  Copyright (c) 2009-2014, Apple Inc. All rights reserved.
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
+NS_ASSUME_NONNULL_BEGIN
+
+// Post this notification to re-query callout information.
+MK_EXTERN NSString * const MKAnnotationCalloutInfoDidChangeNotification;
+
+typedef NS_ENUM(NSUInteger, MKAnnotationViewDragState) {
+    MKAnnotationViewDragStateNone = 0,      // View is at rest, sitting on the map.
+    MKAnnotationViewDragStateStarting,      // View is beginning to drag (e.g. pin lift)
+    MKAnnotationViewDragStateDragging,      // View is dragging ("lift" animations are complete)
+    MKAnnotationViewDragStateCanceling,     // View was not dragged and should return to its starting position (e.g. pin drop)
+    MKAnnotationViewDragStateEnding         // View was dragged, new coordinate is set and view should return to resting position (e.g. pin drop)
+} NS_ENUM_AVAILABLE(10_9, 4_0) __TVOS_PROHIBITED __WATCHOS_PROHIBITED;
+
+typedef float MKFeatureDisplayPriority NS_TYPED_EXTENSIBLE_ENUM NS_AVAILABLE(10_13, 11_0) __TVOS_AVAILABLE(11_0) __WATCHOS_PROHIBITED;
+static const MKFeatureDisplayPriority MKFeatureDisplayPriorityRequired NS_AVAILABLE(10_13, 11_0) __TVOS_AVAILABLE(11_0) __WATCHOS_PROHIBITED = 1000;
+static const MKFeatureDisplayPriority MKFeatureDisplayPriorityDefaultHigh NS_AVAILABLE(10_13, 11_0) __TVOS_AVAILABLE(11_0) __WATCHOS_PROHIBITED = 750;
+static const MKFeatureDisplayPriority MKFeatureDisplayPriorityDefaultLow NS_AVAILABLE(10_13, 11_0) __TVOS_AVAILABLE(11_0) __WATCHOS_PROHIBITED = 250;
+
+typedef NS_ENUM(NSInteger, MKAnnotationViewCollisionMode) {
+    MKAnnotationViewCollisionModeRectangle,
+    MKAnnotationViewCollisionModeCircle
+} NS_AVAILABLE(10_13, 11_0) __TVOS_AVAILABLE(11_0) __WATCHOS_PROHIBITED;
+
+@protocol MKAnnotation;
+
+#if TARGET_OS_IPHONE
+NS_CLASS_AVAILABLE(NA, 3_0) __TVOS_AVAILABLE(9_2) __WATCHOS_PROHIBITED
+@interface MKAnnotationView : UIView
+#else
+NS_CLASS_AVAILABLE(10_9, NA)
+@interface MKAnnotationView : NSView
+#endif
+
+- (instancetype)initWithAnnotation:(nullable id <MKAnnotation>)annotation reuseIdentifier:(nullable NSString *)reuseIdentifier NS_DESIGNATED_INITIALIZER;
+- (nullable instancetype)initWithCoder:(NSCoder *)aDecoder NS_DESIGNATED_INITIALIZER;
+
+@property (nonatomic, readonly, nullable) NSString *reuseIdentifier;
+
+// Classes that override must call super.
+- (void)prepareForReuse;
+
+- (void)prepareForDisplay NS_REQUIRES_SUPER NS_AVAILABLE(10_13, 11_0) __TVOS_AVAILABLE(11_0);
+
+@property (nonatomic, strong, nullable) id <MKAnnotation> annotation;
+
+#if TARGET_OS_IPHONE
+@property (nonatomic, strong, nullable) UIImage *image;
+#else
+@property (nonatomic, strong, nullable) NSImage *image;
+#endif
+
+// By default, the center of annotation view is placed over the coordinate of the annotation.
+// centerOffset is the offset in screen points from the center of the annotion view.
+@property (nonatomic) CGPoint centerOffset;
+
+// calloutOffset is the offset in screen points from the top-middle of the annotation view, where the anchor of the callout should be shown.
+@property (nonatomic) CGPoint calloutOffset;
+
+#if !TARGET_OS_IPHONE
+// leftCalloutOffset is the offset in screen points from the middle-left of the annotation view, where the anchor of the callout should be shown when oriented off the left side of the annotation view
+@property (nonatomic) CGPoint leftCalloutOffset;
+
+// rightCalloutOffset is the offset in screen points from the middle-right of the annotation view, where the anchor of the callout should be shown when oriented off the right side of the annotation view
+@property (nonatomic) CGPoint rightCalloutOffset;
+#endif
+
+// Defaults to YES. If NO, ignores touch events and subclasses may draw differently.
+@property (nonatomic, getter=isEnabled) BOOL enabled;
+
+// Defaults to NO. This gets set/cleared automatically when touch enters/exits during tracking and cleared on up.
+@property (nonatomic, getter=isHighlighted) BOOL highlighted;
+
+// Defaults to NO. Becomes YES when tapped/clicked on in the map view.
+@property (nonatomic, getter=isSelected) BOOL selected;
+- (void)setSelected:(BOOL)selected animated:(BOOL)animated;
+
+// If YES, a standard callout bubble will be shown when the annotation is selected.
+// The annotation must have a title for the callout to be shown.
+@property (nonatomic) BOOL canShowCallout;
+
+// The left accessory view to be used in the standard callout.
+#if TARGET_OS_IPHONE
+@property (strong, nonatomic, nullable) UIView *leftCalloutAccessoryView;
+#else
+@property (strong, nonatomic, nullable) NSView *leftCalloutAccessoryView;
+#endif
+
+// The right accessory view to be used in the standard callout.
+#if TARGET_OS_IPHONE
+@property (strong, nonatomic, nullable) UIView *rightCalloutAccessoryView;
+#else
+@property (strong, nonatomic, nullable) NSView *rightCalloutAccessoryView;
+#endif
+
+// The detail accessory view to be used in the standard callout.
+#if TARGET_OS_IPHONE
+@property (nonatomic, strong, nullable) UIView *detailCalloutAccessoryView NS_AVAILABLE(10_11, 9_0);
+#else
+@property (nonatomic, strong, nullable) NSView *detailCalloutAccessoryView NS_AVAILABLE(10_11, 9_0);
+#endif
+
+// If YES and the underlying id<MKAnnotation> responds to setCoordinate:, 
+// the user will be able to drag this annotation view around the map.
+@property (nonatomic, getter=isDraggable) BOOL draggable NS_AVAILABLE(10_9, 4_0) __TVOS_PROHIBITED;
+
+// Automatically set to MKAnnotationViewDragStateStarting, Canceling, and Ending when necessary.
+// Implementer is responsible for transitioning to Dragging and None states as appropriate.
+@property (nonatomic) MKAnnotationViewDragState dragState NS_AVAILABLE(10_9, 4_0) __TVOS_PROHIBITED;
+
+// Developers targeting iOS 4.2 and after must use setDragState:animated: instead of setDragState:.
+- (void)setDragState:(MKAnnotationViewDragState)newDragState animated:(BOOL)animated NS_AVAILABLE(10_9, 4_2) __TVOS_PROHIBITED;
+
+// Annotation views with equal non-nil identifiers can cluster together.
+@property (nonatomic, copy, nullable) NSString *clusteringIdentifier  NS_AVAILABLE(10_13, 11_0) __TVOS_AVAILABLE(11_0);
+
+// If non-nil this is the annotation view this view is clustered into.
+@property (nonatomic, weak, readonly, nullable) MKAnnotationView *clusterAnnotationView NS_AVAILABLE(10_13, 11_0) __TVOS_AVAILABLE(11_0);
+
+// Default is MKFeatureDisplayPriorityRequired, other values opts into collision occlusion by priority.
+@property (nonatomic) MKFeatureDisplayPriority displayPriority NS_AVAILABLE(10_13, 11_0) __TVOS_AVAILABLE(11_0);
+
+// Default collision mode is rectangle.
+@property (nonatomic) MKAnnotationViewCollisionMode collisionMode NS_AVAILABLE(10_13, 11_0) __TVOS_AVAILABLE(11_0);
+
+@end
+
+NS_ASSUME_NONNULL_END
+
+#endif // MK_SUPPORTS_VIEW_CLASSES
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKCircle.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKCircle.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKCircle.h	1969-12-31 16:00:00.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKCircle.h	2018-05-31 01:39:50.000000000 -0700
@@ -0,0 +1,30 @@
+//
+//  MKCircle.h
+//  MapKit
+//
+//  Copyright (c) 2010-2014, Apple Inc. All rights reserved.
+//
+
+#import <MapKit/MKShape.h>
+#import <MapKit/MKOverlay.h>
+#import <MapKit/MKGeometry.h>
+#import <MapKit/MKFoundation.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+NS_CLASS_AVAILABLE(10_9, 4_0) __TVOS_AVAILABLE(9_2) __WATCHOS_PROHIBITED
+@interface MKCircle : MKShape <MKOverlay>
+
++ (instancetype)circleWithCenterCoordinate:(CLLocationCoordinate2D)coord
+                                  radius:(CLLocationDistance)radius;
+
++ (instancetype)circleWithMapRect:(MKMapRect)mapRect; // radius will be determined from MAX(width, height)
+
+@property (nonatomic, readonly) CLLocationCoordinate2D coordinate;
+@property (nonatomic, readonly) CLLocationDistance radius;
+
+@property (nonatomic, readonly) MKMapRect boundingMapRect; 
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKCircleRenderer.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKCircleRenderer.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKCircleRenderer.h	1969-12-31 16:00:00.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKCircleRenderer.h	2018-05-31 01:39:50.000000000 -0700
@@ -0,0 +1,22 @@
+//
+//  MKCircleRenderer.h
+//  MapKit
+//
+//  Copyright (c) 2010-2014, Apple Inc. All rights reserved.
+//
+
+#import <MapKit/MKOverlayPathRenderer.h>
+#import <MapKit/MKCircle.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+NS_CLASS_AVAILABLE(10_9, 7_0) __TVOS_AVAILABLE(9_2) __WATCHOS_PROHIBITED
+@interface MKCircleRenderer : MKOverlayPathRenderer
+
+- (instancetype)initWithCircle:(MKCircle *)circle;
+
+@property (nonatomic, readonly) MKCircle *circle;
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKCircleView.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKCircleView.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKCircleView.h	1969-12-31 16:00:00.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKCircleView.h	2018-05-31 01:39:50.000000000 -0700
@@ -0,0 +1,26 @@
+//
+//  MKCircleView.h
+//  MapKit
+//
+//  Copyright (c) 2010-2014, Apple Inc. All rights reserved.
+//
+
+#import <Foundation/Foundation.h>
+#import <MapKit/MKFoundation.h>
+
+#if MK_SUPPORTS_VIEW_CLASSES
+
+#import <MapKit/MKCircle.h>
+#import <MapKit/MKOverlayPathView.h>
+
+// Prefer MKCircleRenderer
+NS_CLASS_AVAILABLE(NA, 4_0) __TVOS_PROHIBITED __WATCHOS_PROHIBITED
+@interface MKCircleView : MKOverlayPathView
+
+- (instancetype)initWithCircle:(MKCircle *)circle NS_DEPRECATED_IOS(4_0, 7_0);
+
+@property (nonatomic, readonly) MKCircle *circle NS_DEPRECATED_IOS(4_0, 7_0);
+
+@end
+
+#endif // MK_SUPPORTS_VIEW_CLASSES
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKDirections.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKDirections.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKDirections.h	1969-12-31 16:00:00.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKDirections.h	2018-05-31 01:39:50.000000000 -0700
@@ -0,0 +1,36 @@
+//
+//  MKDirections.h
+//  MapKit
+//
+//  Copyright (c) 2013-2014, Apple Inc. All rights reserved.
+//
+
+#import <MapKit/MKFoundation.h>
+
+@class MKDirectionsRequest;
+@class MKDirectionsResponse;
+@class MKETAResponse;
+
+NS_ASSUME_NONNULL_BEGIN
+
+typedef void (^MKDirectionsHandler)(MKDirectionsResponse * __nullable response, NSError * __nullable error);
+typedef void (^MKETAHandler)(MKETAResponse * __nullable response, NSError * __nullable error);
+
+NS_CLASS_AVAILABLE(10_9, 7_0) __TVOS_AVAILABLE(9_2) __WATCHOS_PROHIBITED
+@interface MKDirections : NSObject
+
+// The request will be copied during initialization, so any changes made to the request
+// after this method returns do not affect the request used in -calculateDirectionsWithCompletionHandler:
+- (instancetype)initWithRequest:(MKDirectionsRequest *)request NS_DESIGNATED_INITIALIZER;
+
+// Any calls to -calculateDirectionsWithCompletionHandler: or calculateETAWithCompletionHandler
+// while -[MKDirections isCalculating] will fail. completionHandler will be called on the main queue
+- (void)calculateDirectionsWithCompletionHandler:(MKDirectionsHandler)completionHandler;
+- (void)calculateETAWithCompletionHandler:(MKETAHandler)completionHandler;
+- (void)cancel;
+
+@property (nonatomic, readonly, getter=isCalculating) BOOL calculating;
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKDirectionsRequest.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKDirectionsRequest.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKDirectionsRequest.h	1969-12-31 16:00:00.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKDirectionsRequest.h	2018-05-31 01:39:50.000000000 -0700
@@ -0,0 +1,44 @@
+//
+//  MKDirectionsRequest.h
+//  MapKit
+//
+//  Copyright (c) 2012-2014, Apple Inc. All rights reserved.
+//
+
+#import <Foundation/Foundation.h>
+#import <MapKit/MKMapItem.h>
+#import <MapKit/MKDirectionsTypes.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+NS_CLASS_AVAILABLE(10_9, 6_0) __TVOS_AVAILABLE(9_2) __WATCHOS_PROHIBITED
+@interface MKDirectionsRequest : NSObject
+
+@property (nonatomic, strong, nullable) MKMapItem *source;
+- (void)setSource:(nullable MKMapItem *)source NS_AVAILABLE(10_9, 7_0);
+
+@property (nonatomic, strong, nullable) MKMapItem *destination;
+- (void)setDestination:(nullable MKMapItem *)destination NS_AVAILABLE(10_9, 7_0);
+
+@end
+
+@interface MKDirectionsRequest (MKRequestOptions)
+
+@property (nonatomic) MKDirectionsTransportType transportType NS_AVAILABLE(10_9, 7_0); // Default is MKDirectionsTransportTypeAny
+
+@property (nonatomic) BOOL requestsAlternateRoutes NS_AVAILABLE(10_9, 7_0); // if YES and there is more than one reasonable way to route from source to destination, allow the route server to return multiple routes. Default is NO.
+
+// Set either departure or arrival date to hint to the route server when the trip will take place.
+@property (nonatomic, copy, nullable) NSDate *departureDate NS_AVAILABLE(10_9, 7_0);
+@property (nonatomic, copy, nullable) NSDate *arrivalDate NS_AVAILABLE(10_9, 7_0);
+
+@end
+
+@interface MKDirectionsRequest (MKDirectionsURL)
+
+- (instancetype)initWithContentsOfURL:(NSURL *)url NS_AVAILABLE(10_9, 6_0);
++ (BOOL)isDirectionsRequestURL:(NSURL *)url NS_AVAILABLE(10_9, 6_0);
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKDirectionsResponse.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKDirectionsResponse.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKDirectionsResponse.h	1969-12-31 16:00:00.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKDirectionsResponse.h	2018-05-31 01:39:50.000000000 -0700
@@ -0,0 +1,75 @@
+//
+//  MKDirectionsResponse.h
+//  MapKit
+//
+//  Copyright (c) 2013-2014, Apple Inc. All rights reserved.
+//
+
+#import <MapKit/MKFoundation.h>
+#import <MapKit/MKDirectionsTypes.h>
+#import <CoreLocation/CoreLocation.h>
+
+@class MKMapItem;
+@class MKPolyline;
+@class MKRoute;
+@class MKRouteStep;
+
+NS_ASSUME_NONNULL_BEGIN
+
+NS_CLASS_AVAILABLE(10_9, 7_0) __TVOS_AVAILABLE(9_2) __WATCHOS_PROHIBITED
+@interface MKDirectionsResponse : NSObject
+
+// Source and destination may be filled with additional details compared to the request object.
+@property (nonatomic, readonly) MKMapItem *source;
+@property (nonatomic, readonly) MKMapItem *destination;
+
+@property (nonatomic, readonly) NSArray<MKRoute *> *routes;
+
+@end
+
+NS_CLASS_AVAILABLE(10_9, 7_0) __TVOS_AVAILABLE(9_2) __WATCHOS_PROHIBITED
+@interface MKRoute : NSObject
+
+@property (nonatomic, readonly) NSString *name; // localized description of the route's significant feature, e.g. "US-101"
+
+@property (nonatomic, readonly) NSArray<NSString *> *advisoryNotices; // localized notices of route conditions. e.g. "Avoid during winter storms"
+
+@property (nonatomic, readonly) CLLocationDistance distance; // overall route distance in meters
+@property (nonatomic, readonly) NSTimeInterval expectedTravelTime;
+
+@property (nonatomic, readonly) MKDirectionsTransportType transportType; // overall route transport type
+
+@property (nonatomic, readonly) MKPolyline *polyline; // detailed route geometry
+
+@property (nonatomic, readonly) NSArray<MKRouteStep *> *steps;
+
+@end
+
+NS_CLASS_AVAILABLE(10_9, 7_0) __TVOS_AVAILABLE(9_2) __WATCHOS_PROHIBITED
+@interface MKRouteStep : NSObject
+
+@property (nonatomic, readonly) NSString *instructions; // localized written instructions
+@property (nonatomic, readonly, nullable) NSString *notice; // additional localized legal or warning notice related to this step (e.g. "Do not cross tracks when lights flash")
+
+@property (nonatomic, readonly) MKPolyline *polyline; // detailed step geometry
+
+@property (nonatomic, readonly) CLLocationDistance distance; // step distance in meters
+
+@property (nonatomic, readonly) MKDirectionsTransportType transportType; // step transport type (may differ from overall route transport type)
+
+@end
+
+NS_CLASS_AVAILABLE(10_9, 7_0) __TVOS_AVAILABLE(9_2) __WATCHOS_PROHIBITED
+@interface MKETAResponse : NSObject
+
+// Source and destination may be filled with additional details compared to the request object.
+@property (nonatomic, readonly) MKMapItem *source;
+@property (nonatomic, readonly) MKMapItem *destination;
+@property (nonatomic, readonly) NSTimeInterval expectedTravelTime;
+@property (nonatomic, readonly) CLLocationDistance distance NS_AVAILABLE(10_11, 9_0); // overall route distance in meters
+@property (nonatomic, readonly) NSDate *expectedArrivalDate NS_AVAILABLE(10_11, 9_0);
+@property (nonatomic, readonly) NSDate *expectedDepartureDate NS_AVAILABLE(10_11, 9_0);
+@property (nonatomic, readonly) MKDirectionsTransportType transportType NS_AVAILABLE(10_11, 9_0);
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKDirectionsTypes.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKDirectionsTypes.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKDirectionsTypes.h	1969-12-31 16:00:00.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKDirectionsTypes.h	2018-05-31 01:39:50.000000000 -0700
@@ -0,0 +1,15 @@
+//
+//  MKDirectionsTypes.h
+//  MapKit
+//
+//  Copyright (c) 2013-2014, Apple Inc. All rights reserved.
+//
+
+#import <MapKit/MKFoundation.h>
+
+typedef NS_OPTIONS(NSUInteger, MKDirectionsTransportType) {
+    MKDirectionsTransportTypeAutomobile = 1 << 0,
+    MKDirectionsTransportTypeWalking = 1 << 1,
+    MKDirectionsTransportTypeTransit NS_ENUM_AVAILABLE(10_11, 9_0) = 1 << 2, // Only supported for ETA calculations
+    MKDirectionsTransportTypeAny = 0x0FFFFFFF
+} NS_ENUM_AVAILABLE(10_9, 7_0) __TVOS_AVAILABLE(9_2) __WATCHOS_PROHIBITED;
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKFoundation.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKFoundation.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKFoundation.h	2018-03-14 02:16:39.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKFoundation.h	2018-05-31 01:39:50.000000000 -0700
@@ -15,3 +15,5 @@
 #endif
 
 #define MK_CLASS_AVAILABLE(_macIntro, _iphoneIntro) __attribute__((visibility("default"))) NS_CLASS_AVAILABLE(_macIntro, _iphoneIntro)
+
+#define MK_SUPPORTS_VIEW_CLASSES (__has_include(<UIKit/UIView.h>) || !TARGET_OS_IPHONE)
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKGeodesicPolyline.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKGeodesicPolyline.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKGeodesicPolyline.h	1969-12-31 16:00:00.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKGeodesicPolyline.h	2018-05-31 01:39:50.000000000 -0700
@@ -0,0 +1,24 @@
+//
+//  MKGeodesicPolyline.h
+//  MapKit
+//
+//  Copyright (c) 2013-2014, Apple Inc. All rights reserved.
+//
+
+#import <MapKit/MKPolyline.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+/*
+ An MKGeodesicPolyline follows the shortest path along the surface of the earth,
+ which may appear as a curved line when drawn on the projected MKMapView.
+ */
+NS_CLASS_AVAILABLE(10_9, 7_0) __TVOS_AVAILABLE(9_2) __WATCHOS_PROHIBITED
+@interface MKGeodesicPolyline : MKPolyline
+
++ (instancetype)polylineWithPoints:(const MKMapPoint *)points count:(NSUInteger)count;
++ (instancetype)polylineWithCoordinates:(const CLLocationCoordinate2D *)coords count:(NSUInteger)count;
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKLocalSearch.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKLocalSearch.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKLocalSearch.h	1969-12-31 16:00:00.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKLocalSearch.h	2018-05-31 01:39:50.000000000 -0700
@@ -0,0 +1,33 @@
+//
+//  MKLocalSearch.h
+//  MapKit
+//
+//  Copyright (c) 2012-2014, Apple Inc. All rights reserved.
+//
+
+#import <MapKit/MKFoundation.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+@class MKLocalSearchRequest;
+@class MKLocalSearchResponse;
+
+typedef void (^MKLocalSearchCompletionHandler)(MKLocalSearchResponse * __nullable response, NSError * __nullable error);
+
+NS_CLASS_AVAILABLE(10_9, 6_1) __TVOS_AVAILABLE(9_2) __WATCHOS_PROHIBITED
+@interface MKLocalSearch : NSObject
+
+// The request will be copied during initialization, so any changes made to the request
+// after this method returns do not affect the request used in -startWithCompletionHandler:
+- (instancetype)initWithRequest:(MKLocalSearchRequest *)request NS_DESIGNATED_INITIALIZER;
+
+// Any calls to -startWithCompletionHandler: while -[MKLocalSearch isSearching] will fail.
+// completionHandler will be called on the main queue
+- (void)startWithCompletionHandler:(MKLocalSearchCompletionHandler)completionHandler;
+- (void)cancel;
+
+@property (nonatomic, readonly, getter=isSearching) BOOL searching;
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKLocalSearchCompleter.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKLocalSearchCompleter.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKLocalSearchCompleter.h	1969-12-31 16:00:00.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKLocalSearchCompleter.h	2018-05-31 01:39:50.000000000 -0700
@@ -0,0 +1,62 @@
+//
+//  MKLocalSearchCompleter.h
+//  MapKit
+//
+//  Copyright (c) 2016, Apple Inc. All rights reserved.
+//
+
+#import <MapKit/MapKit.h>
+#import <MapKit/MKLocalSearchRequest.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+@class MKLocalSearchCompletion;
+@protocol MKLocalSearchCompleterDelegate;
+
+typedef NS_ENUM(NSInteger, MKSearchCompletionFilterType) {
+    MKSearchCompletionFilterTypeLocationsAndQueries = 0, // Returns completions for points of interest as well as query suggestions (e.g., "coffee")
+    MKSearchCompletionFilterTypeLocationsOnly, // Returns completions only for points of interest
+} NS_ENUM_AVAILABLE(10_11_4, 9_3) __TVOS_AVAILABLE(9_2) __WATCHOS_PROHIBITED;
+
+NS_CLASS_AVAILABLE(10_11_4, 9_3) __TVOS_AVAILABLE(9_2) __WATCHOS_PROHIBITED
+@interface MKLocalSearchCompleter : NSObject
+
+@property (nonatomic, copy) NSString *queryFragment;
+@property (nonatomic, assign) MKCoordinateRegion region;
+@property (nonatomic, assign) MKSearchCompletionFilterType filterType; // Defaults to MKSearchCompletionFilterTypeLocationsAndQueries
+
+@property (nonatomic, weak, nullable) id<MKLocalSearchCompleterDelegate> delegate;
+
+@property (nonatomic, readonly, strong) NSArray<MKLocalSearchCompletion *> *results;
+
+@property (nonatomic, readonly, getter=isSearching) BOOL searching;
+
+- (void)cancel;
+
+@end
+
+NS_CLASS_AVAILABLE(10_11_4, 9_3) __TVOS_AVAILABLE(9_2) __WATCHOS_PROHIBITED
+@protocol MKLocalSearchCompleterDelegate <NSObject>
+@optional
+
+- (void)completerDidUpdateResults:(MKLocalSearchCompleter *)completer;
+- (void)completer:(MKLocalSearchCompleter *)completer didFailWithError:(NSError *)error;
+
+@end
+
+NS_CLASS_AVAILABLE(10_11_4, 9_3) __TVOS_AVAILABLE(9_2) __WATCHOS_PROHIBITED
+@interface MKLocalSearchCompletion : NSObject
+
+@property (nonatomic, readonly, strong) NSString *title;
+@property (nonatomic, readonly, strong) NSArray<NSValue *> *titleHighlightRanges; // NSValue-wrapped NSRanges
+
+@property (nonatomic, readonly, strong) NSString *subtitle;
+@property (nonatomic, readonly, strong) NSArray<NSValue *> *subtitleHighlightRanges; // NSValue-wrapped NSRanges
+
+@end
+
+@interface MKLocalSearchRequest ()
+- (instancetype)initWithCompletion:(MKLocalSearchCompletion *)completion NS_AVAILABLE(10_11_4, 9_3) __TVOS_AVAILABLE(9_2) __WATCHOS_PROHIBITED;
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKLocalSearchRequest.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKLocalSearchRequest.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKLocalSearchRequest.h	1969-12-31 16:00:00.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKLocalSearchRequest.h	2018-05-31 01:39:50.000000000 -0700
@@ -0,0 +1,21 @@
+//
+//  MKLocalSearchRequest.h
+//  MapKit
+//
+//  Copyright (c) 2012-2014, Apple Inc. All rights reserved.
+//
+
+#import <MapKit/MKFoundation.h>
+#import <MapKit/MKGeometry.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+NS_CLASS_AVAILABLE(10_9, 6_1) __TVOS_AVAILABLE(9_2) __WATCHOS_PROHIBITED
+@interface MKLocalSearchRequest : NSObject <NSCopying>
+
+@property (nonatomic, copy, nullable) NSString *naturalLanguageQuery;
+@property (nonatomic, assign) MKCoordinateRegion region;
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKLocalSearchResponse.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKLocalSearchResponse.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKLocalSearchResponse.h	1969-12-31 16:00:00.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKLocalSearchResponse.h	2018-05-31 01:39:50.000000000 -0700
@@ -0,0 +1,25 @@
+//
+//  MKLocalSearchResponse.h
+//  MapKit
+//
+//  Copyright (c) 2012-2014, Apple Inc. All rights reserved.
+//
+
+#import <MapKit/MKFoundation.h>
+#import <MapKit/MKGeometry.h>
+
+@class MKMapItem;
+
+NS_ASSUME_NONNULL_BEGIN
+
+NS_CLASS_AVAILABLE(10_9, 6_1) __TVOS_AVAILABLE(9_2) __WATCHOS_PROHIBITED
+@interface MKLocalSearchResponse : NSObject
+
+// An array of MKMapItems sorted by relevance in descending order
+@property (nonatomic, readonly) NSArray<MKMapItem *> *mapItems;
+
+@property (nonatomic, readonly) MKCoordinateRegion boundingRegion;
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKMapCamera.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKMapCamera.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKMapCamera.h	1969-12-31 16:00:00.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKMapCamera.h	2018-05-31 01:39:50.000000000 -0700
@@ -0,0 +1,42 @@
+//
+//  MKMapCamera.h
+//  MapKit
+//
+//  Copyright (c) 2013-2014, Apple Inc. All rights reserved.
+//
+
+#import <Foundation/Foundation.h>
+#import <MapKit/MKFoundation.h>
+
+#if __has_include(<UIKit/UIView.h>) || !TARGET_OS_IPHONE
+
+#import <CoreLocation/CoreLocation.h>
+#import <CoreGraphics/CoreGraphics.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+NS_CLASS_AVAILABLE(10_9, 7_0) __TVOS_AVAILABLE(9_2) __WATCHOS_PROHIBITED
+@interface MKMapCamera : NSObject <NSSecureCoding, NSCopying>
+
+@property (nonatomic) CLLocationCoordinate2D centerCoordinate;
+@property (nonatomic) CLLocationDirection heading;
+@property (nonatomic) CGFloat pitch; // In degrees where 0 is looking straight down. Pitch may be clamped to an appropriate value.
+@property (nonatomic) CLLocationDistance altitude;
+
++ (instancetype)camera;
+
++ (instancetype)cameraLookingAtCenterCoordinate:(CLLocationCoordinate2D)centerCoordinate
+                              fromEyeCoordinate:(CLLocationCoordinate2D)eyeCoordinate
+                                    eyeAltitude:(CLLocationDistance)eyeAltitude;
+
++ (instancetype)cameraLookingAtCenterCoordinate:(CLLocationCoordinate2D)centerCoordinate
+                                   fromDistance:(CLLocationDistance)distance
+                                          pitch:(CGFloat)pitch
+                                        heading:(CLLocationDirection)heading NS_AVAILABLE(10_11, 9_0);
+
+
+@end
+
+NS_ASSUME_NONNULL_END
+
+#endif
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKMapSnapshot.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKMapSnapshot.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKMapSnapshot.h	1969-12-31 16:00:00.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKMapSnapshot.h	2018-05-31 01:39:50.000000000 -0700
@@ -0,0 +1,32 @@
+//
+//  MKMapSnapshot.h
+//  MapKit
+//
+//  Copyright (c) 2013-2014, Apple Inc. All rights reserved.
+//
+
+#import <MapKit/MKFoundation.h>
+#import <MapKit/MKGeometry.h>
+
+#if TARGET_OS_IPHONE
+#import <UIKit/UIImage.h>
+#else
+#import <AppKit/AppKit.h>
+#endif
+
+NS_ASSUME_NONNULL_BEGIN
+
+NS_CLASS_AVAILABLE(10_9, 7_0) __TVOS_AVAILABLE(9_2) __WATCHOS_PROHIBITED
+@interface MKMapSnapshot : NSObject
+
+#if TARGET_OS_IPHONE
+@property (nonatomic, readonly) UIImage *image;
+- (CGPoint)pointForCoordinate:(CLLocationCoordinate2D)coordinate;
+#else
+@property (nonatomic, readonly) NSImage *image;
+- (NSPoint)pointForCoordinate:(CLLocationCoordinate2D)coordinate;
+#endif
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKMapSnapshotOptions.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKMapSnapshotOptions.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKMapSnapshotOptions.h	1969-12-31 16:00:00.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKMapSnapshotOptions.h	2018-05-31 01:39:50.000000000 -0700
@@ -0,0 +1,45 @@
+//
+//  MKMapSnapshotOptions.h
+//  MapKit
+//
+//  Copyright (c) 2013-2014, Apple Inc. All rights reserved.
+//
+
+#import <MapKit/MKFoundation.h>
+
+#if __has_include(<UIKit/UIView.h>) || !TARGET_OS_IPHONE
+
+#import <MapKit/MKGeometry.h>
+#import <MapKit/MKTypes.h>
+#import <MapKit/MKMapView.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+NS_CLASS_AVAILABLE(10_9, 7_0) __TVOS_AVAILABLE(9_2) __WATCHOS_PROHIBITED
+@interface MKMapSnapshotOptions : NSObject <NSCopying>
+
+@property (nonatomic, copy) MKMapCamera *camera;
+@property (nonatomic, assign) MKMapRect mapRect;
+@property (nonatomic, assign) MKCoordinateRegion region;
+@property (nonatomic, assign) MKMapType mapType;
+
+@property (nonatomic) BOOL showsPointsOfInterest; // Affects MKMapTypeStandard and MKMapTypeHybrid
+@property (nonatomic) BOOL showsBuildings; // Affects MKMapTypeStandard
+
+// The size of the image to create. Defaults to 256x256
+#if TARGET_OS_IPHONE
+@property (nonatomic, assign) CGSize size;
+#else
+@property (nonatomic, assign) NSSize size;
+#endif
+
+#if TARGET_OS_IPHONE
+// Defaults to the device's screen scale
+@property (nonatomic, assign) CGFloat scale;
+#endif
+
+@end
+
+NS_ASSUME_NONNULL_END
+
+#endif
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKMapSnapshotter.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKMapSnapshotter.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKMapSnapshotter.h	1969-12-31 16:00:00.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKMapSnapshotter.h	2018-05-31 01:39:50.000000000 -0700
@@ -0,0 +1,30 @@
+//
+//  MKMapSnapshotter.h
+//  MapKit
+//
+//  Copyright (c) 2013-2014, Apple Inc. All rights reserved.
+//
+
+#import <MapKit/MKFoundation.h>
+
+@class MKMapSnapshotOptions;
+@class MKMapSnapshot;
+
+NS_ASSUME_NONNULL_BEGIN
+
+typedef void (^MKMapSnapshotCompletionHandler)(MKMapSnapshot * __nullable snapshot, NSError * __nullable error);
+
+NS_CLASS_AVAILABLE(10_9, 7_0) __TVOS_AVAILABLE(9_2) __WATCHOS_PROHIBITED
+@interface MKMapSnapshotter : NSObject
+
+- (instancetype)initWithOptions:(MKMapSnapshotOptions *)options NS_DESIGNATED_INITIALIZER;
+
+- (void)startWithCompletionHandler:(MKMapSnapshotCompletionHandler)completionHandler; // defaults to the main queue
+- (void)startWithQueue:(dispatch_queue_t)queue completionHandler:(MKMapSnapshotCompletionHandler)completionHandler;
+- (void)cancel;
+
+@property (nonatomic, readonly, getter=isLoading) BOOL loading;
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKMapView.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKMapView.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKMapView.h	1969-12-31 16:00:00.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKMapView.h	2018-05-31 01:39:50.000000000 -0700
@@ -0,0 +1,274 @@
+//
+//  MKMapView.h
+//  MapKit
+//
+//  Copyright (c) 2009-2014, Apple Inc. All rights reserved.
+//
+
+#import <MapKit/MKFoundation.h>
+
+#if MK_SUPPORTS_VIEW_CLASSES
+
+#import <MapKit/MKAnnotationView.h>
+#import <MapKit/MKGeometry.h>
+#import <MapKit/MKTypes.h>
+#import <MapKit/MKOverlay.h>
+#import <MapKit/MKOverlayRenderer.h>
+#if TARGET_OS_IPHONE
+#import <MapKit/MKOverlayView.h>
+#endif
+
+@class MKUserLocation;
+@class MKMapCamera;
+@class MKClusterAnnotation;
+
+@protocol MKMapViewDelegate;
+
+NS_ASSUME_NONNULL_BEGIN
+
+typedef NS_ENUM(NSInteger, MKUserTrackingMode) {
+	MKUserTrackingModeNone = 0, // the user's location is not followed
+	MKUserTrackingModeFollow, // the map follows the user's location
+	MKUserTrackingModeFollowWithHeading __TVOS_PROHIBITED, // the map follows the user's location and heading
+} NS_ENUM_AVAILABLE(NA, 5_0) __TVOS_AVAILABLE(9_2) __WATCHOS_PROHIBITED;
+
+MK_EXTERN NSString * const MKMapViewDefaultAnnotationViewReuseIdentifier NS_AVAILABLE(10_13, 11_0) __TVOS_AVAILABLE(11_0);
+MK_EXTERN NSString * const MKMapViewDefaultClusterAnnotationViewReuseIdentifier NS_AVAILABLE(10_13, 11_0) __TVOS_AVAILABLE(11_0);
+
+#if TARGET_OS_IPHONE
+NS_CLASS_AVAILABLE(NA, 3_0) __TVOS_AVAILABLE(9_2) __WATCHOS_PROHIBITED
+@interface MKMapView : UIView <NSCoding>
+#else
+NS_CLASS_AVAILABLE(10_9, NA)
+@interface MKMapView : NSView <NSCoding>
+#endif
+
+@property (nonatomic, weak, nullable) id <MKMapViewDelegate> delegate;
+
+// Changing the map type or region can cause the map to start loading map content.
+// The loading delegate methods will be called as map content is loaded.
+@property (nonatomic) MKMapType mapType;
+
+// Region is the coordinate and span of the map.
+// Region may be modified to fit the aspect ratio of the view using regionThatFits:.
+@property (nonatomic) MKCoordinateRegion region;
+- (void)setRegion:(MKCoordinateRegion)region animated:(BOOL)animated;
+
+// centerCoordinate allows the coordinate of the region to be changed without changing the zoom level.
+@property (nonatomic) CLLocationCoordinate2D centerCoordinate;
+- (void)setCenterCoordinate:(CLLocationCoordinate2D)coordinate animated:(BOOL)animated;
+
+// Returns a region of the aspect ratio of the map view that contains the given region, with the same center point.
+- (MKCoordinateRegion)regionThatFits:(MKCoordinateRegion)region;
+
+// Access the visible region of the map in projected coordinates.
+@property (nonatomic) MKMapRect visibleMapRect;
+- (void)setVisibleMapRect:(MKMapRect)mapRect animated:(BOOL)animate;
+
+// Returns an MKMapRect modified to fit the aspect ratio of the map.
+- (MKMapRect)mapRectThatFits:(MKMapRect)mapRect;
+
+// Edge padding is the minumum padding on each side around the specified MKMapRect.
+#if TARGET_OS_IPHONE
+- (void)setVisibleMapRect:(MKMapRect)mapRect edgePadding:(UIEdgeInsets)insets animated:(BOOL)animate;
+- (MKMapRect)mapRectThatFits:(MKMapRect)mapRect edgePadding:(UIEdgeInsets)insets;
+#else
+- (void)setVisibleMapRect:(MKMapRect)mapRect edgePadding:(NSEdgeInsets)insets animated:(BOOL)animate;
+- (MKMapRect)mapRectThatFits:(MKMapRect)mapRect edgePadding:(NSEdgeInsets)insets;
+#endif
+
+@property (nonatomic, copy) MKMapCamera *camera NS_AVAILABLE(10_9, 7_0);
+- (void)setCamera:(MKMapCamera *)camera animated:(BOOL)animated NS_AVAILABLE(10_9, 7_0);
+
+#if TARGET_OS_IPHONE
+- (CGPoint)convertCoordinate:(CLLocationCoordinate2D)coordinate toPointToView:(nullable UIView *)view;
+- (CLLocationCoordinate2D)convertPoint:(CGPoint)point toCoordinateFromView:(nullable UIView *)view;
+- (CGRect)convertRegion:(MKCoordinateRegion)region toRectToView:(nullable UIView *)view;
+- (MKCoordinateRegion)convertRect:(CGRect)rect toRegionFromView:(nullable UIView *)view;
+#else
+- (CGPoint)convertCoordinate:(CLLocationCoordinate2D)coordinate toPointToView:(nullable NSView *)view;
+- (CLLocationCoordinate2D)convertPoint:(CGPoint)point toCoordinateFromView:(nullable NSView *)view;
+- (CGRect)convertRegion:(MKCoordinateRegion)region toRectToView:(nullable NSView *)view;
+- (MKCoordinateRegion)convertRect:(CGRect)rect toRegionFromView:(nullable NSView *)view;
+#endif
+
+// Control the types of user interaction available
+// Zoom and scroll are enabled by default.
+@property (nonatomic, getter=isZoomEnabled) BOOL zoomEnabled;
+@property (nonatomic, getter=isScrollEnabled) BOOL scrollEnabled;
+// Rotate and pitch are enabled by default on Mac OS X and on iOS 7.0 and later.
+@property (nonatomic, getter=isRotateEnabled) BOOL rotateEnabled NS_AVAILABLE(10_9, 7_0) __TVOS_PROHIBITED;
+@property (nonatomic, getter=isPitchEnabled) BOOL pitchEnabled NS_AVAILABLE(10_9, 7_0) __TVOS_PROHIBITED;
+
+#if !TARGET_OS_IPHONE
+@property (nonatomic) BOOL showsZoomControls NS_AVAILABLE(10_9, NA);
+#endif
+
+
+@property (nonatomic) BOOL showsCompass NS_AVAILABLE(10_9, 9_0) __TVOS_PROHIBITED;
+@property (nonatomic) BOOL showsScale NS_AVAILABLE(10_10, 9_0);
+
+@property (nonatomic) BOOL showsPointsOfInterest NS_AVAILABLE(10_9, 7_0); // Affects MKMapTypeStandard and MKMapTypeHybrid
+@property (nonatomic) BOOL showsBuildings NS_AVAILABLE(10_9, 7_0); // Affects MKMapTypeStandard
+@property (nonatomic) BOOL showsTraffic NS_AVAILABLE(10_11, 9_0); // Affects MKMapTypeStandard and MKMapTypeHybrid
+
+// Set to YES to add the user location annotation to the map and start updating its location
+@property (nonatomic) BOOL showsUserLocation;
+
+// The annotation representing the user's location
+@property (nonatomic, readonly) MKUserLocation *userLocation;
+
+#if TARGET_OS_IPHONE
+@property (nonatomic) MKUserTrackingMode userTrackingMode NS_AVAILABLE(NA, 5_0);
+- (void)setUserTrackingMode:(MKUserTrackingMode)mode animated:(BOOL)animated NS_AVAILABLE(NA, 5_0);
+#endif
+
+// Returns YES if the user's location is displayed within the currently visible map region.
+@property (nonatomic, readonly, getter=isUserLocationVisible) BOOL userLocationVisible;
+
+// Annotations are models used to annotate coordinates on the map. 
+// Implement mapView:viewForAnnotation: on MKMapViewDelegate to return the annotation view for each annotation.
+- (void)addAnnotation:(id <MKAnnotation>)annotation;
+- (void)addAnnotations:(NSArray<id<MKAnnotation>> *)annotations;
+
+- (void)removeAnnotation:(id <MKAnnotation>)annotation;
+- (void)removeAnnotations:(NSArray<id<MKAnnotation>> *)annotations;
+
+@property (nonatomic, readonly) NSArray<id<MKAnnotation>> *annotations;
+- (NSSet<id<MKAnnotation>> *)annotationsInMapRect:(MKMapRect)mapRect NS_AVAILABLE(10_9, 4_2);
+
+// Currently displayed view for an annotation; returns nil if the view for the annotation isn't being displayed.
+- (nullable MKAnnotationView *)viewForAnnotation:(id <MKAnnotation>)annotation;
+
+// Used by the delegate to acquire a reusable annotation view, or create a new view for registered class, in lieu of allocating a new one.
+- (nullable MKAnnotationView *)dequeueReusableAnnotationViewWithIdentifier:(NSString *)identifier;
+
+// Used by the delegate to acquire a reusable annotation view, or create a new view for registered class, in lieu of allocating a new one. Throws an exception if view could not be aquired.
+- (MKAnnotationView *)dequeueReusableAnnotationViewWithIdentifier:(NSString *)identifier forAnnotation:(id<MKAnnotation>)annotation NS_AVAILABLE(10_13, 11_0) __TVOS_AVAILABLE(11_0);
+
+// Register a MKAnnotationView subclass to be instantiated when dequeueReusableAnnotationViewWithIdentifier: does not have a view to reuse.
+- (void)registerClass:(nullable Class)viewClass forAnnotationViewWithReuseIdentifier:(NSString *)identifier NS_AVAILABLE(10_13, 11_0) __TVOS_AVAILABLE(11_0);
+
+// Select or deselect a given annotation.  Asks the delegate for the corresponding annotation view if necessary.
+- (void)selectAnnotation:(id <MKAnnotation>)annotation animated:(BOOL)animated;
+- (void)deselectAnnotation:(nullable id <MKAnnotation>)annotation animated:(BOOL)animated;
+@property (nonatomic, copy) NSArray<id<MKAnnotation>> *selectedAnnotations;
+
+// annotationVisibleRect is the visible rect where the annotations views are currently displayed.
+// The delegate can use annotationVisibleRect when animating the adding of the annotations views in mapView:didAddAnnotationViews:
+@property (nonatomic, readonly) CGRect annotationVisibleRect;
+
+// Position the map such that the provided array of annotations are all visible to the fullest extent possible.
+- (void)showAnnotations:(NSArray<id<MKAnnotation>> *)annotations animated:(BOOL)animated NS_AVAILABLE(10_9, 7_0);
+
+@end
+
+typedef NS_ENUM(NSInteger, MKOverlayLevel) {
+    MKOverlayLevelAboveRoads = 0, // note that labels include shields and point of interest icons.
+    MKOverlayLevelAboveLabels
+} NS_ENUM_AVAILABLE(10_9, 7_0) __TVOS_AVAILABLE(9_2) __WATCHOS_PROHIBITED;
+
+@interface MKMapView (OverlaysAPI)
+
+// Overlays are models used to represent areas to be drawn on top of the map.
+// This is in contrast to annotations, which represent points on the map.
+// Implement -mapView:rendererForOverlay: on MKMapViewDelegate to return the renderer for each overlay.
+- (void)addOverlay:(id <MKOverlay>)overlay level:(MKOverlayLevel)level NS_AVAILABLE(10_9, 7_0);
+- (void)addOverlays:(NSArray<id<MKOverlay>> *)overlays level:(MKOverlayLevel)level NS_AVAILABLE(10_9, 7_0);
+
+- (void)removeOverlay:(id <MKOverlay>)overlay NS_AVAILABLE(10_9, 4_0);
+- (void)removeOverlays:(NSArray<id<MKOverlay>> *)overlays NS_AVAILABLE(10_9, 4_0);
+
+- (void)insertOverlay:(id <MKOverlay>)overlay atIndex:(NSUInteger)index level:(MKOverlayLevel)level NS_AVAILABLE(10_9, 7_0);
+
+- (void)insertOverlay:(id <MKOverlay>)overlay aboveOverlay:(id <MKOverlay>)sibling NS_AVAILABLE(10_9, 4_0);
+- (void)insertOverlay:(id <MKOverlay>)overlay belowOverlay:(id <MKOverlay>)sibling NS_AVAILABLE(10_9, 4_0);
+
+- (void)exchangeOverlay:(id <MKOverlay>)overlay1 withOverlay:(id <MKOverlay>)overlay2 NS_AVAILABLE(10_9, 7_0);
+
+@property (nonatomic, readonly) NSArray<id<MKOverlay>> *overlays NS_AVAILABLE(10_9, 4_0);
+- (NSArray<id<MKOverlay>> *)overlaysInLevel:(MKOverlayLevel)level NS_AVAILABLE(10_9, 7_0);
+
+// Current renderer for overlay; returns nil if the overlay is not shown.
+- (nullable MKOverlayRenderer *)rendererForOverlay:(id <MKOverlay>)overlay NS_AVAILABLE(10_9, 7_0);
+
+#if TARGET_OS_IPHONE
+// Currently displayed view for overlay; returns nil if the view has not been created yet.
+// Prefer using MKOverlayRenderer and -rendererForOverlay.
+- (MKOverlayView *)viewForOverlay:(id <MKOverlay>)overlay NS_DEPRECATED_IOS(4_0, 7_0) __TVOS_PROHIBITED;
+#endif
+
+// These methods operate implicitly on overlays in MKOverlayLevelAboveLabels and may be deprecated in a future release in favor of the methods that specify the level.
+- (void)addOverlay:(id <MKOverlay>)overlay NS_AVAILABLE(10_9, 4_0);
+- (void)addOverlays:(NSArray<id<MKOverlay>> *)overlays NS_AVAILABLE(10_9, 4_0);
+
+- (void)insertOverlay:(id <MKOverlay>)overlay atIndex:(NSUInteger)index NS_AVAILABLE(10_9, 4_0);
+- (void)exchangeOverlayAtIndex:(NSUInteger)index1 withOverlayAtIndex:(NSUInteger)index2 NS_AVAILABLE(10_9, 4_0);
+
+@end
+
+__WATCHOS_PROHIBITED
+@protocol MKMapViewDelegate <NSObject>
+@optional
+
+- (void)mapView:(MKMapView *)mapView regionWillChangeAnimated:(BOOL)animated;
+- (void)mapView:(MKMapView *)mapView regionDidChangeAnimated:(BOOL)animated;
+
+- (void)mapViewDidChangeVisibleRegion:(MKMapView *)mapView API_AVAILABLE(ios(11), tvos(11), macos(10.13));
+
+- (void)mapViewWillStartLoadingMap:(MKMapView *)mapView;
+- (void)mapViewDidFinishLoadingMap:(MKMapView *)mapView;
+- (void)mapViewDidFailLoadingMap:(MKMapView *)mapView withError:(NSError *)error;
+
+- (void)mapViewWillStartRenderingMap:(MKMapView *)mapView NS_AVAILABLE(10_9, 7_0);
+- (void)mapViewDidFinishRenderingMap:(MKMapView *)mapView fullyRendered:(BOOL)fullyRendered NS_AVAILABLE(10_9, 7_0);
+
+// mapView:viewForAnnotation: provides the view for each annotation.
+// This method may be called for all or some of the added annotations.
+// For MapKit provided annotations (eg. MKUserLocation) return nil to use the MapKit provided annotation view.
+- (nullable MKAnnotationView *)mapView:(MKMapView *)mapView viewForAnnotation:(id <MKAnnotation>)annotation;
+
+// mapView:didAddAnnotationViews: is called after the annotation views have been added and positioned in the map.
+// The delegate can implement this method to animate the adding of the annotations views.
+// Use the current positions of the annotation views as the destinations of the animation.
+- (void)mapView:(MKMapView *)mapView didAddAnnotationViews:(NSArray<MKAnnotationView *> *)views;
+
+#if TARGET_OS_IPHONE
+// mapView:annotationView:calloutAccessoryControlTapped: is called when the user taps on left & right callout accessory UIControls.
+- (void)mapView:(MKMapView *)mapView annotationView:(MKAnnotationView *)view calloutAccessoryControlTapped:(UIControl *)control __TVOS_PROHIBITED;
+#endif
+
+- (void)mapView:(MKMapView *)mapView didSelectAnnotationView:(MKAnnotationView *)view NS_AVAILABLE(10_9, 4_0);
+- (void)mapView:(MKMapView *)mapView didDeselectAnnotationView:(MKAnnotationView *)view NS_AVAILABLE(10_9, 4_0);
+
+- (void)mapViewWillStartLocatingUser:(MKMapView *)mapView NS_AVAILABLE(10_9, 4_0);
+- (void)mapViewDidStopLocatingUser:(MKMapView *)mapView NS_AVAILABLE(10_9, 4_0);
+- (void)mapView:(MKMapView *)mapView didUpdateUserLocation:(MKUserLocation *)userLocation NS_AVAILABLE(10_9, 4_0);
+- (void)mapView:(MKMapView *)mapView didFailToLocateUserWithError:(NSError *)error NS_AVAILABLE(10_9, 4_0);
+
+- (void)mapView:(MKMapView *)mapView annotationView:(MKAnnotationView *)view didChangeDragState:(MKAnnotationViewDragState)newState 
+   fromOldState:(MKAnnotationViewDragState)oldState NS_AVAILABLE(10_9, 4_0) __TVOS_PROHIBITED;
+
+#if TARGET_OS_IPHONE
+- (void)mapView:(MKMapView *)mapView didChangeUserTrackingMode:(MKUserTrackingMode)mode animated:(BOOL)animated NS_AVAILABLE(NA, 5_0);
+#endif
+
+- (MKOverlayRenderer *)mapView:(MKMapView *)mapView rendererForOverlay:(id <MKOverlay>)overlay NS_AVAILABLE(10_9, 7_0);
+- (void)mapView:(MKMapView *)mapView didAddOverlayRenderers:(NSArray<MKOverlayRenderer *> *)renderers NS_AVAILABLE(10_9, 7_0);
+
+#if TARGET_OS_IPHONE
+// Prefer -mapView:rendererForOverlay:
+- (MKOverlayView *)mapView:(MKMapView *)mapView viewForOverlay:(id <MKOverlay>)overlay NS_DEPRECATED_IOS(4_0, 7_0) __TVOS_PROHIBITED;
+// Called after the provided overlay views have been added and positioned in the map.
+// Prefer -mapView:didAddOverlayRenderers:
+- (void)mapView:(MKMapView *)mapView didAddOverlayViews:(NSArray *)overlayViews NS_DEPRECATED_IOS(4_0, 7_0) __TVOS_PROHIBITED;
+#endif
+
+// Return nil for default MKClusterAnnotation, it is illegal to return a cluster annotation not containing the identical array of member annotations given.
+- (MKClusterAnnotation *)mapView:(MKMapView *)mapView clusterAnnotationForMemberAnnotations:(NSArray<id<MKAnnotation>>*)memberAnnotations NS_AVAILABLE(10_13, 11_0) __TVOS_AVAILABLE(11_0) __WATCHOS_PROHIBITED;
+
+@end
+
+NS_ASSUME_NONNULL_END
+
+#endif // MK_SUPPORTS_VIEW_CLASSES
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKMarkerAnnotationView.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKMarkerAnnotationView.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKMarkerAnnotationView.h	1969-12-31 16:00:00.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKMarkerAnnotationView.h	2018-05-31 01:39:50.000000000 -0700
@@ -0,0 +1,36 @@
+//
+//  MKMarkerAnnotationView.h
+//  MapKit
+//
+//  Copyright © 2017 Apple, Inc. All rights reserved.
+//
+
+#import <MapKit/MKFoundation.h>
+
+#if MK_SUPPORTS_VIEW_CLASSES
+
+#import <MapKit/MKAnnotationView.h>
+#import <MapKit/MKTypes.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+NS_CLASS_AVAILABLE_IOS(11_0) __TVOS_AVAILABLE(11_0) __WATCHOS_PROHIBITED
+@interface MKMarkerAnnotationView : MKAnnotationView
+
+@property (nonatomic) MKFeatureVisibility titleVisibility;
+@property (nonatomic) MKFeatureVisibility subtitleVisibility;
+
+@property (nonatomic, copy, nullable) UIColor *markerTintColor UI_APPEARANCE_SELECTOR;
+
+@property (nonatomic, copy, nullable) UIColor *glyphTintColor UI_APPEARANCE_SELECTOR;
+@property (nonatomic, copy, nullable) NSString *glyphText UI_APPEARANCE_SELECTOR;
+@property (nonatomic, copy, nullable) UIImage *glyphImage UI_APPEARANCE_SELECTOR;
+@property (nonatomic, copy, nullable) UIImage *selectedGlyphImage UI_APPEARANCE_SELECTOR;
+
+@property (nonatomic) BOOL animatesWhenAdded;
+
+@end
+
+NS_ASSUME_NONNULL_END
+
+#endif // MK_SUPPORTS_VIEW_CLASSES
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKMultiPoint.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKMultiPoint.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKMultiPoint.h	1969-12-31 16:00:00.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKMultiPoint.h	2018-05-31 01:39:50.000000000 -0700
@@ -0,0 +1,27 @@
+//
+//  MKMultiPoint.h
+//  MapKit
+//
+//  Copyright (c) 2010-2014, Apple Inc. All rights reserved.
+//
+
+#import <MapKit/MKFoundation.h>
+#import <MapKit/MKShape.h>
+#import <MapKit/MKGeometry.h>
+#import <MapKit/MKTypes.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+NS_CLASS_AVAILABLE(10_9, 4_0) __TVOS_AVAILABLE(9_2) __WATCHOS_PROHIBITED
+@interface MKMultiPoint : MKShape
+
+- (MKMapPoint *)points NS_RETURNS_INNER_POINTER;
+@property (nonatomic, readonly) NSUInteger pointCount;
+
+// Unproject and copy points into the provided array of coordinates that
+// must be large enough to hold range.length coordinates.
+- (void)getCoordinates:(CLLocationCoordinate2D *)coords range:(NSRange)range;
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKOverlay.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKOverlay.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKOverlay.h	1969-12-31 16:00:00.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKOverlay.h	2018-05-31 01:39:50.000000000 -0700
@@ -0,0 +1,36 @@
+//
+//  MKOverlay.h
+//  MapKit
+//
+//  Copyright (c) 2010-2014, Apple Inc. All rights reserved.
+//
+
+#import <MapKit/MKFoundation.h>
+#import <MapKit/MKAnnotation.h>
+#import <MapKit/MKTypes.h>
+#import <MapKit/MKGeometry.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+__WATCHOS_PROHIBITED
+@protocol MKOverlay <MKAnnotation>
+@required
+
+// From MKAnnotation, for areas this should return the centroid of the area.
+@property (nonatomic, readonly) CLLocationCoordinate2D coordinate;
+
+// boundingMapRect should be the smallest rectangle that completely contains the overlay.
+// For overlays that span the 180th meridian, boundingMapRect should have either a negative MinX or a MaxX that is greater than MKMapSizeWorld.width.
+@property (nonatomic, readonly) MKMapRect boundingMapRect;
+
+@optional
+// Implement intersectsMapRect to provide more precise control over when the view for the overlay should be shown.
+// If omitted, MKMapRectIntersectsRect([overlay boundingRect], mapRect) will be used instead.
+- (BOOL)intersectsMapRect:(MKMapRect)mapRect;
+
+// If this method is implemented and returns YES, MKMapView may use it as a hint to skip loading or drawing the built in map content in the area covered by this overlay.
+- (BOOL)canReplaceMapContent NS_AVAILABLE(10_9, 7_0);
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKOverlayPathRenderer.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKOverlayPathRenderer.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKOverlayPathRenderer.h	1969-12-31 16:00:00.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKOverlayPathRenderer.h	2018-05-31 01:39:50.000000000 -0700
@@ -0,0 +1,53 @@
+//
+//  MKOverlayPathRenderer.h
+//  MapKit
+//
+//  Copyright (c) 2013-2014, Apple Inc. All rights reserved.
+//
+
+#import <MapKit/MKFoundation.h>
+#import <MapKit/MKOverlayRenderer.h>
+#if TARGET_OS_IPHONE
+#import <UIKit/UIKit.h>
+#else
+#import <AppKit/AppKit.h>
+#endif
+
+NS_ASSUME_NONNULL_BEGIN
+
+NS_CLASS_AVAILABLE(10_9, 7_0) __TVOS_AVAILABLE(9_2) __WATCHOS_PROHIBITED
+@interface MKOverlayPathRenderer : MKOverlayRenderer
+
+#if TARGET_OS_IPHONE
+@property (strong, nullable) UIColor *fillColor;
+@property (strong, nullable) UIColor *strokeColor;
+#else
+@property (strong, nullable) NSColor *fillColor;
+@property (strong, nullable) NSColor *strokeColor;
+#endif
+
+@property CGFloat lineWidth; // defaults to 0, which is MKRoadWidthAtZoomScale(currentZoomScale)
+@property CGLineJoin lineJoin; // defaults to kCGLineJoinRound
+@property CGLineCap lineCap; // defaults to kCGLineCapRound
+@property CGFloat miterLimit; // defaults to 10
+@property CGFloat lineDashPhase; // defaults to 0
+@property (copy, nullable) NSArray<NSNumber *> *lineDashPattern; // defaults to nil
+
+// subclassers should override this to create a path and then set it on
+// themselves with self.path = newPath;
+- (void)createPath;
+// returns cached path or calls createPath if path has not yet been created
+@property (null_resettable) CGPathRef path; // path will be retained
+- (void)invalidatePath;
+
+// subclassers may override these
+- (void)applyStrokePropertiesToContext:(CGContextRef)context
+                           atZoomScale:(MKZoomScale)zoomScale;
+- (void)applyFillPropertiesToContext:(CGContextRef)context
+                         atZoomScale:(MKZoomScale)zoomScale;
+- (void)strokePath:(CGPathRef)path inContext:(CGContextRef)context;
+- (void)fillPath:(CGPathRef)path inContext:(CGContextRef)context;
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKOverlayPathView.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKOverlayPathView.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKOverlayPathView.h	1969-12-31 16:00:00.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKOverlayPathView.h	2018-05-31 01:39:50.000000000 -0700
@@ -0,0 +1,47 @@
+//
+//  MKOverlayPathView.h
+//  MapKit
+//
+//  Copyright (c) 2010-2014, Apple Inc. All rights reserved.
+//
+
+#import <MapKit/MKFoundation.h>
+
+#if MK_SUPPORTS_VIEW_CLASSES
+
+#import <UIKit/UIKit.h>
+
+#import <MapKit/MKOverlayView.h>
+
+// Prefer MKOverlayPathRenderer
+NS_CLASS_AVAILABLE(NA, 4_0) __TVOS_PROHIBITED __WATCHOS_PROHIBITED
+@interface MKOverlayPathView : MKOverlayView
+
+@property (strong) UIColor *fillColor NS_DEPRECATED_IOS(4_0, 7_0);
+@property (strong) UIColor *strokeColor NS_DEPRECATED_IOS(4_0, 7_0);
+
+@property CGFloat lineWidth NS_DEPRECATED_IOS(4_0, 7_0); // defaults to 0, which is MKRoadWidthAtZoomScale(currentZoomScale)
+@property CGLineJoin lineJoin NS_DEPRECATED_IOS(4_0, 7_0); // defaults to kCGLineJoinRound
+@property CGLineCap lineCap NS_DEPRECATED_IOS(4_0, 7_0); // defaults to kCGLineCapRound
+@property CGFloat miterLimit NS_DEPRECATED_IOS(4_0, 7_0); // defaults to 10
+@property CGFloat lineDashPhase NS_DEPRECATED_IOS(4_0, 7_0); // defaults to 0
+@property (copy) NSArray *lineDashPattern NS_DEPRECATED_IOS(4_0, 7_0); // an array of NSNumbers, defaults to nil
+
+// subclassers should override this to create a path and then set it on
+// themselves with self.path = newPath;
+- (void)createPath NS_DEPRECATED_IOS(4_0, 7_0);
+// returns cached path or calls createPath if path has not yet been created
+@property CGPathRef path NS_DEPRECATED_IOS(4_0, 7_0); // path will be retained
+- (void)invalidatePath NS_DEPRECATED_IOS(4_0, 7_0);
+
+// subclassers may override these
+- (void)applyStrokePropertiesToContext:(CGContextRef)context
+                           atZoomScale:(MKZoomScale)zoomScale NS_DEPRECATED_IOS(4_0, 7_0);
+- (void)applyFillPropertiesToContext:(CGContextRef)context
+                         atZoomScale:(MKZoomScale)zoomScale NS_DEPRECATED_IOS(4_0, 7_0);
+- (void)strokePath:(CGPathRef)path inContext:(CGContextRef)context NS_DEPRECATED_IOS(4_0, 7_0);
+- (void)fillPath:(CGPathRef)path inContext:(CGContextRef)context NS_DEPRECATED_IOS(4_0, 7_0);
+
+@end
+
+#endif // MK_SUPPORTS_VIEW_CLASSES
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKOverlayRenderer.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKOverlayRenderer.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKOverlayRenderer.h	1969-12-31 16:00:00.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKOverlayRenderer.h	2018-05-31 01:39:50.000000000 -0700
@@ -0,0 +1,59 @@
+//
+//  MKOverlayRenderer.h
+//  MapKit
+//
+//  Copyright (c) 2010-2014, Apple Inc. All rights reserved.
+//
+
+#import <MapKit/MKFoundation.h>
+#import <MapKit/MKGeometry.h>
+#import <MapKit/MKOverlay.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+NS_CLASS_AVAILABLE(10_9, 7_0) __TVOS_AVAILABLE(9_2) __WATCHOS_PROHIBITED
+@interface MKOverlayRenderer : NSObject
+
+- (instancetype)initWithOverlay:(id <MKOverlay>)overlay NS_DESIGNATED_INITIALIZER;
+
+@property (nonatomic, readonly) id <MKOverlay> overlay;
+
+// Convert points relative to this view to absolute MKMapPoints
+- (CGPoint)pointForMapPoint:(MKMapPoint)mapPoint;
+- (MKMapPoint)mapPointForPoint:(CGPoint)point;
+
+- (CGRect)rectForMapRect:(MKMapRect)mapRect;
+- (MKMapRect)mapRectForRect:(CGRect)rect;
+
+// Return YES if the renderer is currently ready to draw in the specified rect.
+// Return NO if the renderer will not draw in the specified rect or if the
+// data necessary to draw in the specified rect is not available.  In the 
+// case where the renderer may want to draw in the specified rect but the data is
+// not available, use setNeedsDisplayInMapRect:zoomLevel: to signal when the
+// data does become available.
+- (BOOL)canDrawMapRect:(MKMapRect)mapRect
+             zoomScale:(MKZoomScale)zoomScale;
+
+- (void)drawMapRect:(MKMapRect)mapRect
+          zoomScale:(MKZoomScale)zoomScale
+          inContext:(CGContextRef)context;
+
+- (void)setNeedsDisplay;
+
+- (void)setNeedsDisplayInMapRect:(MKMapRect)mapRect;     
+
+- (void)setNeedsDisplayInMapRect:(MKMapRect)mapRect
+                       zoomScale:(MKZoomScale)zoomScale;
+
+@property CGFloat alpha;
+
+@property (readonly) CGFloat contentScaleFactor;
+
+@end
+
+// Road widths are typically not drawn to scale on the map.  This function
+// returns the approximate width in points of roads at the specified zoomScale.
+// The result of this function is suitable for use with CGContextSetLineWidth.
+MK_EXTERN CGFloat MKRoadWidthAtZoomScale(MKZoomScale zoomScale) NS_AVAILABLE(10_9, 4_0) __TVOS_AVAILABLE(9_2) __WATCHOS_PROHIBITED;
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKOverlayView.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKOverlayView.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKOverlayView.h	1969-12-31 16:00:00.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKOverlayView.h	2018-05-31 01:39:50.000000000 -0700
@@ -0,0 +1,57 @@
+//
+//  MKOverlayView.h
+//  MapKit
+//
+//  Copyright (c) 2010-2014, Apple Inc. All rights reserved.
+//
+
+#import <MapKit/MKFoundation.h>
+
+#if MK_SUPPORTS_VIEW_CLASSES
+
+#import <UIKit/UIKit.h>
+#import <MapKit/MKGeometry.h>
+#import <MapKit/MKOverlay.h>
+
+
+// Prefer MKOverlayRenderer
+NS_CLASS_AVAILABLE(NA, 4_0) __TVOS_PROHIBITED __WATCHOS_PROHIBITED
+@interface MKOverlayView : UIView
+
+- (instancetype)initWithOverlay:(id <MKOverlay>)overlay NS_DESIGNATED_INITIALIZER NS_DEPRECATED_IOS(4_0, 7_0);
+
+@property (nonatomic, readonly) id <MKOverlay> overlay NS_DEPRECATED_IOS(4_0, 7_0);
+
+// Convert screen points relative to this view to absolute MKMapPoints
+- (CGPoint)pointForMapPoint:(MKMapPoint)mapPoint NS_DEPRECATED_IOS(4_0, 7_0);
+- (MKMapPoint)mapPointForPoint:(CGPoint)point NS_DEPRECATED_IOS(4_0, 7_0);
+
+- (CGRect)rectForMapRect:(MKMapRect)mapRect NS_DEPRECATED_IOS(4_0, 7_0);
+- (MKMapRect)mapRectForRect:(CGRect)rect NS_DEPRECATED_IOS(4_0, 7_0);
+
+// Return YES if the view is currently ready to draw in the specified rect.
+// Return NO if the view will not draw in the specified rect or if the
+// data necessary to draw in the specified rect is not available.  In the 
+// case where the view may want to draw in the specified rect but the data is
+// not available, use setNeedsDisplayInMapRect:zoomLevel: to signal when the
+// data does become available.
+- (BOOL)canDrawMapRect:(MKMapRect)mapRect
+             zoomScale:(MKZoomScale)zoomScale NS_DEPRECATED_IOS(4_0, 7_0);
+
+- (void)drawMapRect:(MKMapRect)mapRect
+          zoomScale:(MKZoomScale)zoomScale
+          inContext:(CGContextRef)context NS_DEPRECATED_IOS(4_0, 7_0);
+
+- (void)setNeedsDisplayInMapRect:(MKMapRect)mapRect NS_DEPRECATED_IOS(4_0, 7_0);
+
+- (void)setNeedsDisplayInMapRect:(MKMapRect)mapRect
+                       zoomScale:(MKZoomScale)zoomScale NS_DEPRECATED_IOS(4_0, 7_0);
+
+@end
+
+// Road widths are typically not drawn to scale on the map.  This function
+// returns the approximate width in points of roads at the specified zoomScale.
+// The result of this function is suitable for use with CGContextSetLineWidth.
+MK_EXTERN CGFloat MKRoadWidthAtZoomScale(MKZoomScale zoomScale) NS_AVAILABLE(10_9, 4_0) __WATCHOS_PROHIBITED;
+
+#endif // MK_SUPPORTS_VIEW_CLASSES
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKPinAnnotationView.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKPinAnnotationView.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKPinAnnotationView.h	1969-12-31 16:00:00.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKPinAnnotationView.h	2018-05-31 01:39:50.000000000 -0700
@@ -0,0 +1,49 @@
+//
+//  MKPinAnnotationView.h
+//  MapKit
+//
+//  Copyright (c) 2009-2014, Apple Inc. All rights reserved.
+//
+
+#import <MapKit/MKFoundation.h>
+
+#if MK_SUPPORTS_VIEW_CLASSES
+
+#import <MapKit/MKAnnotationView.h>
+
+typedef NS_ENUM(NSUInteger, MKPinAnnotationColor) {
+    MKPinAnnotationColorRed = 0,
+    MKPinAnnotationColorGreen,
+    MKPinAnnotationColorPurple
+} NS_ENUM_DEPRECATED(10_9, 10_11, 3_0, 9_0, "Use MKPinAnnotationView's pinTintColor instead") __TVOS_PROHIBITED __WATCHOS_PROHIBITED;
+
+NS_ASSUME_NONNULL_BEGIN
+
+NS_CLASS_AVAILABLE(10_9, 3_0) __TVOS_AVAILABLE(9_2) __WATCHOS_PROHIBITED
+@interface MKPinAnnotationView : MKAnnotationView
+
+#if TARGET_OS_IPHONE
++ (UIColor *)redPinColor NS_AVAILABLE(10_11, 9_0);
++ (UIColor *)greenPinColor NS_AVAILABLE(10_11, 9_0);
++ (UIColor *)purplePinColor NS_AVAILABLE(10_11, 9_0);
+#else
++ (NSColor *)redPinColor NS_AVAILABLE(10_11, 9_0);
++ (NSColor *)greenPinColor NS_AVAILABLE(10_11, 9_0);
++ (NSColor *)purplePinColor NS_AVAILABLE(10_11, 9_0);
+#endif
+
+#if TARGET_OS_IPHONE
+@property (NS_NONATOMIC_IOSONLY, strong, null_resettable) UIColor *pinTintColor NS_AVAILABLE(10_11, 9_0) UI_APPEARANCE_SELECTOR;
+#else
+@property (NS_NONATOMIC_IOSONLY, strong, null_resettable) NSColor *pinTintColor NS_AVAILABLE(10_11, 9_0);
+#endif
+
+@property (nonatomic) BOOL animatesDrop;
+
+@property (nonatomic) MKPinAnnotationColor pinColor NS_DEPRECATED(10_9, 10_11, 3_0, 9_0, "Use pinTintColor instead") __TVOS_PROHIBITED;
+
+@end
+
+NS_ASSUME_NONNULL_END
+
+#endif // MK_SUPPORTS_VIEW_CLASSES
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKPointAnnotation.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKPointAnnotation.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKPointAnnotation.h	1969-12-31 16:00:00.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKPointAnnotation.h	2018-05-31 01:39:50.000000000 -0700
@@ -0,0 +1,22 @@
+//
+//  MKPointAnnotation.h
+//  MapKit
+//
+//  Copyright (c) 2010-2014, Apple Inc. All rights reserved.
+//
+
+#import <MapKit/MKFoundation.h>
+#import <MapKit/MKShape.h>
+#import <MapKit/MKFoundation.h>
+#import <CoreLocation/CLLocation.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+NS_CLASS_AVAILABLE(10_9, 4_0) __TVOS_AVAILABLE(9_2) __WATCHOS_PROHIBITED
+@interface MKPointAnnotation : MKShape
+
+@property (nonatomic, assign) CLLocationCoordinate2D coordinate;
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKPolygon.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKPolygon.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKPolygon.h	1969-12-31 16:00:00.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKPolygon.h	2018-05-31 01:39:50.000000000 -0700
@@ -0,0 +1,27 @@
+//
+//  MKPolygon.h
+//  MapKit
+//
+//  Copyright (c) 2010-2014, Apple Inc. All rights reserved.
+//
+
+#import <MapKit/MKFoundation.h>
+#import <MapKit/MKMultiPoint.h>
+#import <MapKit/MKOverlay.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+NS_CLASS_AVAILABLE(10_9, 4_0) __TVOS_AVAILABLE(9_2) __WATCHOS_PROHIBITED
+@interface MKPolygon : MKMultiPoint <MKOverlay>
+
++ (instancetype)polygonWithPoints:(const MKMapPoint *)points count:(NSUInteger)count;
++ (instancetype)polygonWithPoints:(const MKMapPoint *)points count:(NSUInteger)count interiorPolygons:(nullable NSArray<MKPolygon *> *)interiorPolygons;
+
++ (instancetype)polygonWithCoordinates:(const CLLocationCoordinate2D *)coords count:(NSUInteger)count;
++ (instancetype)polygonWithCoordinates:(const CLLocationCoordinate2D *)coords count:(NSUInteger)count interiorPolygons:(nullable NSArray<MKPolygon *> *)interiorPolygons;
+
+@property (readonly, nullable) NSArray<MKPolygon *> *interiorPolygons;
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKPolygonRenderer.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKPolygonRenderer.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKPolygonRenderer.h	1969-12-31 16:00:00.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKPolygonRenderer.h	2018-05-31 01:39:50.000000000 -0700
@@ -0,0 +1,21 @@
+//
+//  MKPolygonRenderer.h
+//  MapKit
+//
+//  Copyright (c) 2013-2014, Apple Inc. All rights reserved.
+//
+
+#import <MapKit/MKOverlayPathRenderer.h>
+#import <MapKit/MKPolygon.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+NS_CLASS_AVAILABLE(10_9, 7_0) __TVOS_AVAILABLE(9_2) __WATCHOS_PROHIBITED
+@interface MKPolygonRenderer : MKOverlayPathRenderer
+
+- (instancetype)initWithPolygon:(MKPolygon *)polygon;
+@property (nonatomic, readonly) MKPolygon *polygon;
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKPolygonView.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKPolygonView.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKPolygonView.h	1969-12-31 16:00:00.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKPolygonView.h	2018-05-31 01:39:50.000000000 -0700
@@ -0,0 +1,24 @@
+//
+//  MKPolygonView.h
+//  MapKit
+//
+//  Copyright (c) 2010-2014, Apple Inc. All rights reserved.
+//
+
+#import <MapKit/MKFoundation.h>
+
+#if MK_SUPPORTS_VIEW_CLASSES
+
+#import <MapKit/MKPolygon.h>
+#import <MapKit/MKOverlayPathView.h>
+
+// Prefer MKPolygonRenderer
+NS_CLASS_AVAILABLE(NA, 4_0) __TVOS_PROHIBITED __WATCHOS_PROHIBITED
+@interface MKPolygonView : MKOverlayPathView
+
+- (instancetype)initWithPolygon:(MKPolygon *)polygon NS_DEPRECATED_IOS(4_0, 7_0);
+@property (nonatomic, readonly) MKPolygon *polygon NS_DEPRECATED_IOS(4_0, 7_0);
+
+@end
+
+#endif // MK_SUPPORTS_VIEW_CLASSES
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKPolyline.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKPolyline.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKPolyline.h	1969-12-31 16:00:00.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKPolyline.h	2018-05-31 01:39:50.000000000 -0700
@@ -0,0 +1,22 @@
+//
+//  MKPolyline.h
+//  MapKit
+//
+//  Copyright (c) 2010-2014, Apple Inc. All rights reserved.
+//
+
+#import <MapKit/MKMultiPoint.h>
+#import <MapKit/MKOverlay.h>
+#import <MapKit/MKFoundation.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+NS_CLASS_AVAILABLE(10_9, 4_0) __TVOS_AVAILABLE(9_2) __WATCHOS_PROHIBITED
+@interface MKPolyline : MKMultiPoint <MKOverlay>
+
++ (instancetype)polylineWithPoints:(const MKMapPoint *)points count:(NSUInteger)count;
++ (instancetype)polylineWithCoordinates:(const CLLocationCoordinate2D *)coords count:(NSUInteger)count;
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKPolylineRenderer.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKPolylineRenderer.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKPolylineRenderer.h	1969-12-31 16:00:00.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKPolylineRenderer.h	2018-05-31 01:39:50.000000000 -0700
@@ -0,0 +1,23 @@
+//
+//  MKPolylineRenderer.h
+//  MapKit
+//
+//  Copyright (c) 2013-2014, Apple Inc. All rights reserved.
+//
+
+#import <MapKit/MKFoundation.h>
+#import <MapKit/MKOverlayPathRenderer.h>
+#import <MapKit/MKPolyline.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+NS_CLASS_AVAILABLE(10_9, 7_0) __TVOS_AVAILABLE(9_2) __WATCHOS_PROHIBITED
+@interface MKPolylineRenderer : MKOverlayPathRenderer
+
+- (instancetype)initWithPolyline:(MKPolyline *)polyline;
+
+@property (nonatomic, readonly) MKPolyline *polyline;
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKPolylineView.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKPolylineView.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKPolylineView.h	1969-12-31 16:00:00.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKPolylineView.h	2018-05-31 01:39:50.000000000 -0700
@@ -0,0 +1,27 @@
+//
+//  MKPolylineView.h
+//  MapKit
+//
+//  Copyright (c) 2010-2014, Apple Inc. All rights reserved.
+//
+
+#import <MapKit/MKFoundation.h>
+
+#if MK_SUPPORTS_VIEW_CLASSES
+
+#import <UIKit/UIKit.h>
+
+#import <MapKit/MKPolyline.h>
+#import <MapKit/MKOverlayPathView.h>
+
+// Prefer MKPolylineRenderer
+NS_CLASS_AVAILABLE(NA, 4_0) __TVOS_PROHIBITED __WATCHOS_PROHIBITED
+@interface MKPolylineView : MKOverlayPathView
+
+- (instancetype)initWithPolyline:(MKPolyline *)polyline NS_DEPRECATED_IOS(4_0, 7_0);
+
+@property (nonatomic, readonly) MKPolyline *polyline NS_DEPRECATED_IOS(4_0, 7_0);
+
+@end
+
+#endif // MK_SUPPORTS_VIEW_CLASSES
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKReverseGeocoder.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKReverseGeocoder.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKReverseGeocoder.h	1969-12-31 16:00:00.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKReverseGeocoder.h	2018-05-31 01:39:50.000000000 -0700
@@ -0,0 +1,44 @@
+//
+//  MKReverseGeocoder.h
+//  MapKit
+//
+//  Copyright (c) 2009-2014, Apple Inc. All rights reserved.
+//
+
+#import <Foundation/Foundation.h>
+#import <CoreLocation/CLLocation.h>
+#import <MapKit/MKTypes.h>
+#import <MapKit/MKFoundation.h>
+#import <MapKit/MKPlacemark.h>
+
+@protocol MKReverseGeocoderDelegate;
+
+// MKReverseGeocoder is now deprecated.
+// Use CLGeocoder in CoreLocation instead.
+NS_CLASS_DEPRECATED(NA, NA, 3_0, 5_0) __TVOS_PROHIBITED __WATCHOS_PROHIBITED
+@interface MKReverseGeocoder : NSObject
+
+- (instancetype)initWithCoordinate:(CLLocationCoordinate2D)coordinate NS_DEPRECATED_IOS(3_0,5_0);
+
+
+// A MKReverseGeocoder object should only be started once.
+- (void)start NS_DEPRECATED_IOS(3_0,5_0);
+- (void)cancel NS_DEPRECATED_IOS(3_0,5_0);
+
+@property (nonatomic, weak) id<MKReverseGeocoderDelegate> delegate    NS_DEPRECATED_IOS(3_0,5_0);
+@property (nonatomic, readonly) CLLocationCoordinate2D coordinate       NS_DEPRECATED_IOS(3_0,5_0);
+@property (nonatomic, readonly) MKPlacemark *placemark                  NS_DEPRECATED_IOS(3_2,5_0);
+@property (nonatomic, readonly, getter=isQuerying) BOOL querying        NS_DEPRECATED_IOS(3_0,5_0);
+
+@end
+
+NS_CLASS_DEPRECATED(NA, NA, 3_0, 5_0) __TVOS_PROHIBITED __WATCHOS_PROHIBITED
+@protocol MKReverseGeocoderDelegate <NSObject>
+@required
+- (void)reverseGeocoder:(MKReverseGeocoder *)geocoder didFindPlacemark:(MKPlacemark *)placemark NS_DEPRECATED_IOS(3_0,5_0);
+// There are at least two types of errors:
+//   - Errors sent up from the underlying connection (temporary condition)
+//   - Result not found errors (permanent condition).  The result not found errors
+//     will have the domain MKErrorDomain and the code MKErrorPlacemarkNotFound
+- (void)reverseGeocoder:(MKReverseGeocoder *)geocoder didFailWithError:(NSError *)error NS_DEPRECATED_IOS(3_0,5_0);
+@end
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKScaleView.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKScaleView.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKScaleView.h	1969-12-31 16:00:00.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKScaleView.h	2018-05-31 01:39:50.000000000 -0700
@@ -0,0 +1,38 @@
+//
+//  MKScaleView.h
+//  Maps
+//
+//  Copyright 2017, Apple. All rights reserved.
+//
+
+#import <MapKit/MKFoundation.h>
+
+#if MK_SUPPORTS_VIEW_CLASSES
+
+// System
+#import <UIKit/UIKit.h>
+#import <MapKit/MKTypes.h>
+
+@class MKMapView;
+
+typedef NS_ENUM(NSInteger, MKScaleViewAlignment) {
+    MKScaleViewAlignmentLeading,
+    MKScaleViewAlignmentTrailing,
+} NS_AVAILABLE_IOS(11_0) __TVOS_AVAILABLE(11_0);
+
+NS_ASSUME_NONNULL_BEGIN
+
+NS_CLASS_AVAILABLE_IOS(11_0) __TVOS_AVAILABLE(11_0)
+@interface MKScaleView : UIView
+
++ (instancetype)scaleViewWithMapView:(nullable MKMapView *)mapView;
+@property (nonatomic, nullable, weak) MKMapView *mapView;
+
+@property (nonatomic, assign) MKFeatureVisibility scaleVisibility;
+@property (nonatomic, assign) MKScaleViewAlignment legendAlignment;
+
+@end
+
+NS_ASSUME_NONNULL_END
+
+#endif // MK_SUPPORTS_VIEW_CLASSES
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKShape.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKShape.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKShape.h	1969-12-31 16:00:00.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKShape.h	2018-05-31 01:39:50.000000000 -0700
@@ -0,0 +1,21 @@
+//
+//  MKShape.h
+//  MapKit
+//
+//  Copyright (c) 2010-2014, Apple Inc. All rights reserved.
+//
+
+#import <MapKit/MKFoundation.h>
+#import <MapKit/MKAnnotation.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+NS_CLASS_AVAILABLE(10_9, 4_0) __TVOS_AVAILABLE(9_2) __WATCHOS_PROHIBITED
+@interface MKShape : NSObject <MKAnnotation>
+
+@property (nonatomic, copy, nullable) NSString *title;
+@property (nonatomic, copy, nullable) NSString *subtitle;
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKTileOverlay.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKTileOverlay.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKTileOverlay.h	1969-12-31 16:00:00.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKTileOverlay.h	2018-05-31 01:39:50.000000000 -0700
@@ -0,0 +1,51 @@
+//
+//  MKTileOverlay.h
+//  MapKit
+//
+//  Copyright (c) 2013-2014, Apple Inc. All rights reserved.
+//
+
+#import <MapKit/MKFoundation.h>
+#import <MapKit/MKOverlay.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+// MKTileOverlay represents a data source for raster image tiles in the spherical mercator projection (EPSG:3857).
+NS_CLASS_AVAILABLE(10_9, 7_0) __TVOS_AVAILABLE(9_2) __WATCHOS_PROHIBITED
+@interface MKTileOverlay : NSObject <MKOverlay>
+
+- (instancetype)initWithURLTemplate:(nullable NSString *)URLTemplate NS_DESIGNATED_INITIALIZER; // URL template is a string where the substrings "{x}", "{y}", "{z}", and "{scale}" are replaced with values from a tile path to create a URL to load. For example: http://server/path?x={x}&y={y}&z={z}&scale={scale}.
+
+@property CGSize tileSize; // default is 256x256
+
+@property (getter=isGeometryFlipped) BOOL geometryFlipped; // Default is NO. If NO, a tile at x=0, y=0 is the upper left, otherwise it is in the lower left.
+
+// The minimum/maximum zoom level at which tile data is available for this overlay. A tile at level 0 covers the entire world, at level 1 it covers 1/4th of the world, at level 2 it covers 1/16th of the world, and so on.
+@property NSInteger minimumZ;
+@property NSInteger maximumZ;
+
+@property (readonly, nullable) NSString *URLTemplate;
+
+@property (nonatomic) BOOL canReplaceMapContent;
+
+@end
+
+typedef struct {
+    NSInteger x;
+    NSInteger y;
+    NSInteger z;
+    CGFloat contentScaleFactor; // The screen scale that the tile will be shown on. Either 1.0 or 2.0.
+} MKTileOverlayPath;
+
+// Subclassers may override these methods to customize the loading behavior of MKTileOverlay
+@interface MKTileOverlay (CustomLoading)
+
+- (NSURL *)URLForTilePath:(MKTileOverlayPath)path; // default implementation fills out the URLTemplate
+
+// Load the requested tile and call the callback block with the tile data or with an error if the tile could not be loaded. The default implementation first uses -URLForTilePath to get a URL and then it loads it asynchronously.
+- (void)loadTileAtPath:(MKTileOverlayPath)path result:(void (^)(NSData * __nullable tileData, NSError * __nullable error))result;
+
+@end
+
+NS_ASSUME_NONNULL_END
+
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKTileOverlayRenderer.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKTileOverlayRenderer.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKTileOverlayRenderer.h	1969-12-31 16:00:00.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKTileOverlayRenderer.h	2018-05-31 01:39:50.000000000 -0700
@@ -0,0 +1,23 @@
+//
+//  MKTileOverlayRenderer.h
+//  MapKit
+//
+//  Copyright (c) 2013-2014, Apple Inc. All rights reserved.
+//
+
+#import <MapKit/MKFoundation.h>
+#import <MapKit/MKOverlayRenderer.h>
+#import <MapKit/MKTileOverlay.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+NS_CLASS_AVAILABLE(10_9, 7_0) __TVOS_AVAILABLE(9_2) __WATCHOS_PROHIBITED
+@interface MKTileOverlayRenderer : MKOverlayRenderer
+
+- (instancetype)initWithTileOverlay:(MKTileOverlay *)overlay;
+
+- (void)reloadData;
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKTypes.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKTypes.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKTypes.h	1969-12-31 16:00:00.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKTypes.h	2018-05-31 01:39:50.000000000 -0700
@@ -0,0 +1,37 @@
+//
+//  MKTypes.h
+//  MapKit
+//
+//  Copyright (c) 2009-2014, Apple Inc. All rights reserved.
+//
+
+#import <MapKit/MKFoundation.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+typedef NS_ENUM(NSUInteger, MKMapType) {
+    MKMapTypeStandard = 0,
+    MKMapTypeSatellite,
+    MKMapTypeHybrid,
+    MKMapTypeSatelliteFlyover NS_ENUM_AVAILABLE(10_11, 9_0),
+    MKMapTypeHybridFlyover NS_ENUM_AVAILABLE(10_11, 9_0),
+    MKMapTypeMutedStandard NS_ENUM_AVAILABLE(10_13, 11_0) __TVOS_AVAILABLE(11_0),
+} NS_ENUM_AVAILABLE(10_9, 3_0) __TVOS_AVAILABLE(9_2) __WATCHOS_PROHIBITED;
+
+MK_EXTERN NSString *MKErrorDomain __TVOS_AVAILABLE(9_2);
+
+typedef NS_ENUM(NSUInteger, MKErrorCode) {
+    MKErrorUnknown = 1,
+    MKErrorServerFailure,
+    MKErrorLoadingThrottled,
+    MKErrorPlacemarkNotFound,
+    MKErrorDirectionsNotFound NS_ENUM_AVAILABLE(10_9, 7_0)
+} NS_ENUM_AVAILABLE(10_9, 3_0) __TVOS_AVAILABLE(9_2) __WATCHOS_PROHIBITED;
+
+typedef NS_ENUM(NSInteger, MKFeatureVisibility) {
+    MKFeatureVisibilityAdaptive,
+    MKFeatureVisibilityHidden,
+    MKFeatureVisibilityVisible
+} NS_AVAILABLE_IOS(11_0) __TVOS_AVAILABLE(11_0) __WATCHOS_PROHIBITED;
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKUserLocation.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKUserLocation.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKUserLocation.h	1969-12-31 16:00:00.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKUserLocation.h	2018-05-31 01:39:50.000000000 -0700
@@ -0,0 +1,36 @@
+//
+//  MKUserLocation.h
+//  MapKit
+//
+//  Copyright (c) 2009-2014, Apple Inc. All rights reserved.
+//
+
+#import <MapKit/MKFoundation.h>
+#import <MapKit/MKAnnotation.h>
+
+@class CLLocation;
+@class MKUserLocationInternal;
+
+NS_ASSUME_NONNULL_BEGIN
+
+NS_CLASS_AVAILABLE(10_9, 3_0) __TVOS_AVAILABLE(9_2) __WATCHOS_PROHIBITED
+@interface MKUserLocation : NSObject <MKAnnotation>
+
+// Returns YES if the user's location is being updated.
+@property (readonly, nonatomic, getter=isUpdating) BOOL updating;
+
+// Returns nil if the owning MKMapView's showsUserLocation is NO or the user's location has yet to be determined.
+@property (readonly, nonatomic, nullable) CLLocation *location;
+
+// Returns nil if not in MKUserTrackingModeFollowWithHeading
+@property (readonly, nonatomic, nullable) CLHeading *heading NS_AVAILABLE(10_9, 5_0) __TVOS_PROHIBITED;
+
+// The title to be displayed for the user location annotation.
+@property (nonatomic, copy, nullable) NSString *title;
+
+// The subtitle to be displayed for the user location annotation.
+@property (nonatomic, copy, nullable) NSString *subtitle;
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKUserTrackingBarButtonItem.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKUserTrackingBarButtonItem.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKUserTrackingBarButtonItem.h	1969-12-31 16:00:00.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKUserTrackingBarButtonItem.h	2018-05-31 01:39:50.000000000 -0700
@@ -0,0 +1,28 @@
+//
+//  MKUserTrackingBarButtonItem.h
+//  MapKit
+//
+//  Copyright (c) 2010-2014, Apple Inc. All rights reserved.
+//
+
+#import <MapKit/MKFoundation.h>
+
+#if MK_SUPPORTS_VIEW_CLASSES
+
+#import <UIKit/UIBarButtonItem.h>
+
+@class MKMapView;
+
+NS_ASSUME_NONNULL_BEGIN
+
+NS_CLASS_AVAILABLE(NA, 5_0) __TVOS_PROHIBITED __WATCHOS_PROHIBITED
+@interface MKUserTrackingBarButtonItem : UIBarButtonItem
+
+- (instancetype)initWithMapView:(nullable MKMapView *)mapView NS_DESIGNATED_INITIALIZER;
+@property (nonatomic, strong, nullable) MKMapView *mapView;
+
+@end
+
+NS_ASSUME_NONNULL_END
+
+#endif // MK_SUPPORTS_VIEW_CLASSES
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MapKit.apinotes /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MapKit.apinotes
--- /Applications/Xcode94.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MapKit.apinotes	2018-03-14 02:16:39.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MapKit.apinotes	2018-05-21 00:21:41.000000000 -0700
@@ -1,5 +1,300 @@
 ---
 Name:            MapKit
+Classes:
+# Swift 4.2 renames
+- Name: MKDirectionsRequest
+  SwiftName: MKDirections.Request
+- Name: MKDirectionsResponse
+  SwiftName: MKDirections.Response
+- Name: MKETAResponse
+  SwiftName: MKDirections.ETAResponse
+- Name: MKLocalSearchRequest
+  SwiftName: MKLocalSearch.Request
+- Name: MKLocalSearchResponse
+  SwiftName: MKLocalSearch.Response
+- Name: MKMapSnapshot
+  SwiftName: MKMapSnapshotter.Snapshot
+- Name: MKMapSnapshotOptions
+  SwiftName: MKMapSnapshotter.Options
+- Name: MKRouteStep
+  SwiftName: MKRoute.Step
+- Name: MKMapView
+  Methods:
+  - Selector: "addOverlay:"
+    MethodKind: Instance
+    SwiftName: "addOverlay(_:)"
+  - Selector: "addOverlay:level:"
+    MethodKind: Instance
+    SwiftName: "addOverlay(_:level:)"
+  - Selector: "removeOverlay:"
+    MethodKind: Instance
+    SwiftName: "removeOverlay(_:)"
+  - Selector: "insertOverlay:atIndex:"
+    MethodKind: Instance
+    SwiftName: "insertOverlay(_:at:)"
+  - Selector: "insertOverlay:atIndex:level:"
+    MethodKind: Instance
+    SwiftName: "insertOverlay(_:at:level:)"
+  - Selector: "insertOverlay:aboveOverlay:"
+    MethodKind: Instance
+    SwiftName: "insertOverlay(_:above:)"
+  - Selector: "insertOverlay:belowOverlay:"
+    MethodKind: Instance
+    SwiftName: "insertOverlay(_:below:)"
+  - Selector: "convertRegion:toRectToView:"
+    MethodKind: Instance
+    SwiftName: "convert(_:toRectTo:)"
+- Name: MKOverlayRenderer
+  Methods:
+  - Selector: "setNeedsDisplayInMapRect:"
+    MethodKind: Instance
+    SwiftName: "setNeedsDisplay(_:)"
+  - Selector: "setNeedsDisplayInMapRect:zoomScale:"
+    MethodKind: Instance
+    SwiftName: "setNeedsDisplay(_:zoomScale:)"
+Functions:
+# Swift 4.2 Renames
+- Name: MKCoordinateRegionMake
+  SwiftName: "MKCoordinateRegion.init(center:span:)"
+- Name: MKCoordinateRegionMakeWithDistance
+  SwiftName: "MKCoordinateRegion.init(center:latitudinalMeters:longitudinalMeters:)"
+- Name: MKCoordinateSpanMake
+  SwiftName: "MKCoordinateSpan.init(latitudeDelta:longitudeDelta:)"
+- Name: MKMapPointMake
+  SwiftName: "MKMapPoint.init(x:y:)"
+- Name: MKMapSizeMake
+  SwiftName: "MKMapSize.init(width:height:)"
+- Name: MKMapRectMake
+  SwiftName: "MKMapRect.init(x:y:width:height:)"
+- Name: MKMapPointForCoordinate
+  SwiftName: "MKMapPoint.init(_:)"
+- Name: MKCoordinateRegionForMapRect
+  SwiftName: "MKCoordinateRegion.init(_:)"
+- Name: MKCoordinateForMapPoint
+  SwiftName: "getter:MKMapPoint.coordinate(self:)"
+- Name: MKMapRectGetMinX
+  SwiftName: "getter:MKMapRect.minX(self:)"
+- Name: MKMapRectGetMaxX
+  SwiftName: "getter:MKMapRect.maxX(self:)"
+- Name: MKMapRectGetMidX
+  SwiftName: "getter:MKMapRect.midX(self:)"
+- Name: MKMapRectGetMinY
+  SwiftName: "getter:MKMapRect.minY(self:)"
+- Name: MKMapRectGetMaxY
+  SwiftName: "getter:MKMapRect.maxY(self:)"
+- Name: MKMapRectGetMidY
+  SwiftName: "getter:MKMapRect.midY(self:)"
+- Name: MKMapRectGetWidth
+  SwiftName: "getter:MKMapRect.width(self:)"
+- Name: MKMapRectGetHeight
+  SwiftName: "getter:MKMapRect.height(self:)"
+- Name: MKMapRectIsEmpty
+  SwiftName: "getter:MKMapRect.isEmpty(self:)"
+- Name: MKMapRectIsNull
+  SwiftName: "getter:MKMapRect.isNull(self:)"
+- Name: MKMapRectSpans180thMeridian
+  SwiftName: "getter:MKMapRect.spans180thMeridian(self:)"
+- Name: MKMapRectRemainder
+  SwiftName: "getter:MKMapRect.remainder(self:)"
+- Name: MKMapRectUnion
+  SwiftName: "MKMapRect.union(self:_:)"
+- Name: MKMapRectIntersection
+  SwiftName: "MKMapRect.intersection(self:_:)"
+- Name: MKMapRectInset
+  SwiftName: "MKMapRect.insetBy(self:dx:dy:)"
+- Name: MKMapRectOffset
+  SwiftName: "MKMapRect.offsetBy(self:dx:dy:)"
+- Name: MKMapRectContainsPoint
+  SwiftName: "MKMapRect.contains(self:_:)"
+- Name: MKMapRectContainsRect
+  SwiftName: "MKMapRect.contains(self:_:)"
+- Name: MKMapRectIntersectsRect
+  SwiftName: "MKMapRect.intersects(self:_:)"
+- Name: MKMetersBetweenMapPoints
+  SwiftName: "MKMapPoint.distance(self:to:)"
+Globals:
+# Swift 4.2 Renames
+- Name: MKMapSizeWorld
+  SwiftName: MKMapSize.world
+- Name: MKMapRectWorld
+  SwiftName: MKMapRect.world
+- Name: MKMapRectNull
+  SwiftName: MKMapRect.null
 Tags:
 - Name: MKErrorCode
   NSErrorDomain: MKErrorDomain
+# Swift 4.2 Renames
+- Name: MKAnnotationViewDragState
+  SwiftName: MKAnnotationView.DragState
+- Name: MKAnnotationViewCollisionMode
+  SwiftName: MKAnnotationView.CollisionMode
+- Name: MKDistanceFormatterUnits
+  SwiftName: MKDistanceFormatter.Units
+- Name: MKDistanceFormatterUnitStyle
+  SwiftName: MKDistanceFormatter.UnitStyle
+- Name: MKSearchCompletionFilterType
+  SwiftName: MKLocalSearchCompleter.FilterType
+- Name: MKScaleViewAlignment
+  SwiftName: MKScaleView.Alignment
+- Name: MKTileOverlayPath
+  SwiftName: MKTileOverlay.Path
+Typedefs:
+- Name: MKDirectionsHandler
+  SwiftName: MKDirections.DirectionsHandler
+- Name: MKETAHandler
+  SwiftName: MKDirections.ETAHandler
+- Name: MKLocalSearchCompletionHandler
+  SwiftName: MKLocalSearch.CompletionHandler
+- Name: MKMapSnapshotCompletionHandler
+  SwiftName: MKMapSnapshotter.CompletionHandler
+
+SwiftVersions:
+#
+# Swift 4 and below specific conversions
+#
+- Version: 4
+  Classes:
+  # Swift 4.2 renames
+  - Name: MKDirectionsRequest
+    SwiftName: MKDirectionsRequest
+  - Name: MKDirectionsResponse
+    SwiftName: MKDirectionsResponse
+  - Name: MKETAResponse
+    SwiftName: MKETAResponse
+  - Name: MKLocalSearchRequest
+    SwiftName: MKLocalSearchRequest
+  - Name: MKLocalSearchResponse
+    SwiftName: MKLocalSearchResponse
+  - Name: MKMapSnapshot
+    SwiftName: MKMapSnapshot
+  - Name: MKMapSnapshotOptions
+    SwiftName: MKMapSnapshotOptions
+  - Name: MKRouteStep
+    SwiftName: MKRouteStep
+  - Name: MKMapView
+    Methods:
+    - Selector: "addOverlay:"
+      MethodKind: Instance
+      SwiftName: "add(_:)"
+    - Selector: "addOverlay:level:"
+      MethodKind: Instance
+      SwiftName: "add(_:level:)"
+    - Selector: "removeOverlay:"
+      MethodKind: Instance
+      SwiftName: "remove(_:)"
+    - Selector: "insertOverlay:atIndex:"
+      MethodKind: Instance
+      SwiftName: "insert(_:at:)"
+    - Selector: "insertOverlay:atIndex:level:"
+      MethodKind: Instance
+      SwiftName: "insert(_:at:level:)"
+    - Selector: "insertOverlay:aboveOverlay:"
+      MethodKind: Instance
+      SwiftName: "insert(_:above:)"
+    - Selector: "insertOverlay:belowOverlay:"
+      MethodKind: Instance
+      SwiftName: "insert(_:below:)"
+    - Selector: "convertRegion:toRectToView:"
+      MethodKind: Instance
+      SwiftName: "convertRegion(_:toRectTo:)"
+  - Name: MKOverlayRenderer
+    Methods:
+    - Selector: "setNeedsDisplayInMapRect:"
+      MethodKind: Instance
+      SwiftName: "setNeedsDisplayIn(_:)"
+    - Selector: "setNeedsDisplayInMapRect:zoomScale:"
+      MethodKind: Instance
+      SwiftName: "setNeedsDisplayIn(_:zoomScale:)"
+  Functions:
+  # Swift 4.2 Renames
+  - Name: MKCoordinateRegionMake
+    SwiftName: MKCoordinateRegionMake
+  - Name: MKCoordinateRegionMakeWithDistance
+    SwiftName: MKCoordinateRegionMakeWithDistance
+  - Name: MKCoordinateSpanMake
+    SwiftName: MKCoordinateSpanMake
+  - Name: MKMapPointMake
+    SwiftName: MKMapPointMake
+  - Name: MKMapSizeMake
+    SwiftName: MKMapSizeMake
+  - Name: MKMapRectMake
+    SwiftName: MKMapRectMake
+  - Name: MKMapPointForCoordinate
+    SwiftName: MKMapPointForCoordinate
+  - Name: MKCoordinateRegionForMapRect
+    SwiftName: MKCoordinateRegionForMapRect
+  - Name: MKCoordinateForMapPoint
+    SwiftName: MKCoordinateForMapPoint
+  - Name: MKMapRectGetMinX
+    SwiftName: MKMapRectGetMinX
+  - Name: MKMapRectGetMaxX
+    SwiftName: MKMapRectGetMaxX
+  - Name: MKMapRectGetMidX
+    SwiftName: MKMapRectGetMidX
+  - Name: MKMapRectGetMinY
+    SwiftName: MKMapRectGetMinY
+  - Name: MKMapRectGetMaxY
+    SwiftName: MKMapRectGetMaxY
+  - Name: MKMapRectGetMidY
+    SwiftName: MKMapRectGetMidY
+  - Name: MKMapRectGetWidth
+    SwiftName: MKMapRectGetWidth
+  - Name: MKMapRectGetHeight
+    SwiftName: MKMapRectGetHeight
+  - Name: MKMapRectIsEmpty
+    SwiftName: MKMapRectIsEmpty
+  - Name: MKMapRectIsNull
+    SwiftName: MKMapRectIsNull
+  - Name: MKMapRectSpans180thMeridian
+    SwiftName: MKMapRectSpans180thMeridian
+  - Name: MKMapRectRemainder
+    SwiftName: MKMapRectRemainder
+  - Name: MKMapRectUnion
+    SwiftName: MKMapRectUnion
+  - Name: MKMapRectIntersection
+    SwiftName: MKMapRectIntersection
+  - Name: MKMapRectInset
+    SwiftName: MKMapRectInset
+  - Name: MKMapRectOffset
+    SwiftName: MKMapRectOffset
+  - Name: MKMapRectContainsPoint
+    SwiftName: MKMapRectContainsPoint
+  - Name: MKMapRectContainsRect
+    SwiftName: MKMapRectContainsRect
+  - Name: MKMapRectIntersectsRect
+    SwiftName: MKMapRectIntersectsRect
+  - Name: MKMetersBetweenMapPoints
+    SwiftName: MKMetersBetweenMapPoints
+  Globals:
+  # Swift 4.2 Renames
+  - Name: MKMapSizeWorld
+    SwiftName: MKMapSizeWorld
+  - Name: MKMapRectWorld
+    SwiftName: MKMapRectWorld
+  - Name: MKMapRectNull
+    SwiftName: MKMapRectNull
+  Tags:
+  # Swift 4.2 Renames
+  - Name: MKAnnotationViewDragState
+    SwiftName: MKAnnotationViewDragState
+  - Name: MKAnnotationViewCollisionMode
+    SwiftName: MKAnnotationViewCollisionMode
+  - Name: MKDistanceFormatterUnits
+    SwiftName: MKDistanceFormatterUnits
+  - Name: MKDistanceFormatterUnitStyle
+    SwiftName: MKDistanceFormatterUnitStyle
+  - Name: MKSearchCompletionFilterType
+    SwiftName: MKSearchCompletionFilterType
+  - Name: MKScaleViewAlignment
+    SwiftName: MKScaleViewAlignment
+  - Name: MKTileOverlayPath
+    SwiftName: MKTileOverlayPath
+  Typedefs:
+  - Name: MKDirectionsHandler
+    SwiftName: MKDirectionsHandler
+  - Name: MKETAHandler
+    SwiftName: MKETAHandler
+  - Name: MKLocalSearchCompletionHandler
+    SwiftName: MKLocalSearchCompletionHandler
+  - Name: MKMapSnapshotCompletionHandler
+    SwiftName: MKMapSnapshotCompletionHandler
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MapKit.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MapKit.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MapKit.h	2018-03-14 02:16:39.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MapKit.h	2018-05-31 01:39:50.000000000 -0700
@@ -57,9 +57,12 @@
 #import <MapKit/MKPolylineView.h>
 #import <MapKit/MKCircleView.h>
 #import <MapKit/MKScaleView.h>
+#import <MapKit/MKUserTrackingBarButtonItem.h>
+#endif // TARGET_OS_IPHONE
+
+#if TARGET_OS_IOS
 #import <MapKit/MKCompassButton.h>
 #import <MapKit/MKUserTrackingButton.h>
-#import <MapKit/MKUserTrackingBarButtonItem.h>
-#endif
+#endif // TARGET_OS_IOS
 
-#endif
+#endif // __has_include(<MapKit/MKMapView.h>)

```