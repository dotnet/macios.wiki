#MapKit.framework

``` diff
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKAnnotationView.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKAnnotationView.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKAnnotationView.h	2018-04-25 17:30:42.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKAnnotationView.h	2018-05-30 21:11:01.000000000 -0700
@@ -6,6 +6,9 @@
 //
 
 #import <MapKit/MKFoundation.h>
+
+#if MK_SUPPORTS_VIEW_CLASSES
+
 #if TARGET_OS_IPHONE
 #import <UIKit/UIKit.h>
 #else
@@ -139,3 +142,5 @@
 @end
 
 NS_ASSUME_NONNULL_END
+
+#endif // MK_SUPPORTS_VIEW_CLASSES
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKCircleView.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKCircleView.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKCircleView.h	2018-04-25 17:30:42.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKCircleView.h	2018-05-30 21:11:01.000000000 -0700
@@ -6,8 +6,11 @@
 //
 
 #import <Foundation/Foundation.h>
-#import <MapKit/MKCircle.h>
 #import <MapKit/MKFoundation.h>
+
+#if MK_SUPPORTS_VIEW_CLASSES
+
+#import <MapKit/MKCircle.h>
 #import <MapKit/MKOverlayPathView.h>
 
 // Prefer MKCircleRenderer
@@ -19,3 +22,5 @@
 @property (nonatomic, readonly) MKCircle *circle NS_DEPRECATED_IOS(4_0, 7_0);
 
 @end
+
+#endif // MK_SUPPORTS_VIEW_CLASSES
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKFoundation.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKFoundation.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKFoundation.h	2018-04-25 17:30:42.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKFoundation.h	2018-05-30 21:11:01.000000000 -0700
@@ -15,3 +15,5 @@
 #endif
 
 #define MK_CLASS_AVAILABLE(_macIntro, _iphoneIntro) __attribute__((visibility("default"))) NS_CLASS_AVAILABLE(_macIntro, _iphoneIntro)
+
+#define MK_SUPPORTS_VIEW_CLASSES (__has_include(<UIKit/UIView.h>) || !TARGET_OS_IPHONE)
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKLocalSearchCompleter.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKLocalSearchCompleter.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKLocalSearchCompleter.h	2018-04-25 17:30:42.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKLocalSearchCompleter.h	2018-05-30 21:11:01.000000000 -0700
@@ -35,6 +35,7 @@
 
 @end
 
+NS_CLASS_AVAILABLE(10_11_4, 9_3) __TVOS_AVAILABLE(9_2) __WATCHOS_PROHIBITED
 @protocol MKLocalSearchCompleterDelegate <NSObject>
 @optional
 
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKMapCamera.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKMapCamera.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKMapCamera.h	2018-04-25 17:30:42.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKMapCamera.h	2018-05-30 21:11:01.000000000 -0700
@@ -7,6 +7,9 @@
 
 #import <Foundation/Foundation.h>
 #import <MapKit/MKFoundation.h>
+
+#if __has_include(<UIKit/UIView.h>) || !TARGET_OS_IPHONE
+
 #import <CoreLocation/CoreLocation.h>
 #import <CoreGraphics/CoreGraphics.h>
 
@@ -35,3 +38,5 @@
 @end
 
 NS_ASSUME_NONNULL_END
+
+#endif
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKMapSnapshotOptions.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKMapSnapshotOptions.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKMapSnapshotOptions.h	2018-04-25 17:30:42.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKMapSnapshotOptions.h	2018-05-30 21:11:01.000000000 -0700
@@ -6,6 +6,9 @@
 //
 
 #import <MapKit/MKFoundation.h>
+
+#if __has_include(<UIKit/UIView.h>) || !TARGET_OS_IPHONE
+
 #import <MapKit/MKGeometry.h>
 #import <MapKit/MKTypes.h>
 #import <MapKit/MKMapView.h>
@@ -38,3 +41,5 @@
 @end
 
 NS_ASSUME_NONNULL_END
+
+#endif
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKMapView.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKMapView.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKMapView.h	2018-04-25 17:30:42.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKMapView.h	2018-05-31 01:39:50.000000000 -0700
@@ -5,8 +5,11 @@
 //  Copyright (c) 2009-2014, Apple Inc. All rights reserved.
 //
 
-#import <MapKit/MKAnnotationView.h>
 #import <MapKit/MKFoundation.h>
+
+#if MK_SUPPORTS_VIEW_CLASSES
+
+#import <MapKit/MKAnnotationView.h>
 #import <MapKit/MKGeometry.h>
 #import <MapKit/MKTypes.h>
 #import <MapKit/MKOverlay.h>
@@ -141,7 +144,7 @@
 - (nullable MKAnnotationView *)dequeueReusableAnnotationViewWithIdentifier:(NSString *)identifier;
 
 // Used by the delegate to acquire a reusable annotation view, or create a new view for registered class, in lieu of allocating a new one. Throws an exception if view could not be aquired.
-- (MKAnnotationView *)dequeueReusableAnnotationViewWithIdentifier:(NSString *)identifier forAnnotation:(id<MKAnnotation>)annotation;
+- (MKAnnotationView *)dequeueReusableAnnotationViewWithIdentifier:(NSString *)identifier forAnnotation:(id<MKAnnotation>)annotation NS_AVAILABLE(10_13, 11_0) __TVOS_AVAILABLE(11_0);
 
 // Register a MKAnnotationView subclass to be instantiated when dequeueReusableAnnotationViewWithIdentifier: does not have a view to reuse.
 - (void)registerClass:(nullable Class)viewClass forAnnotationViewWithReuseIdentifier:(NSString *)identifier NS_AVAILABLE(10_13, 11_0) __TVOS_AVAILABLE(11_0);
@@ -211,6 +214,8 @@
 - (void)mapView:(MKMapView *)mapView regionWillChangeAnimated:(BOOL)animated;
 - (void)mapView:(MKMapView *)mapView regionDidChangeAnimated:(BOOL)animated;
 
+- (void)mapViewDidChangeVisibleRegion:(MKMapView *)mapView API_AVAILABLE(ios(11), tvos(11), macos(10.13));
+
 - (void)mapViewWillStartLoadingMap:(MKMapView *)mapView;
 - (void)mapViewDidFinishLoadingMap:(MKMapView *)mapView;
 - (void)mapViewDidFailLoadingMap:(MKMapView *)mapView withError:(NSError *)error;
@@ -265,3 +270,5 @@
 @end
 
 NS_ASSUME_NONNULL_END
+
+#endif // MK_SUPPORTS_VIEW_CLASSES
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKMarkerAnnotationView.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKMarkerAnnotationView.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKMarkerAnnotationView.h	2018-04-25 17:30:42.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKMarkerAnnotationView.h	2018-05-30 21:11:01.000000000 -0700
@@ -6,6 +6,9 @@
 //
 
 #import <MapKit/MKFoundation.h>
+
+#if MK_SUPPORTS_VIEW_CLASSES
+
 #import <MapKit/MKAnnotationView.h>
 #import <MapKit/MKTypes.h>
 
@@ -29,3 +32,5 @@
 @end
 
 NS_ASSUME_NONNULL_END
+
+#endif // MK_SUPPORTS_VIEW_CLASSES
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKOverlayPathView.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKOverlayPathView.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKOverlayPathView.h	2018-04-25 17:30:42.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKOverlayPathView.h	2018-05-30 21:11:01.000000000 -0700
@@ -5,10 +5,13 @@
 //  Copyright (c) 2010-2014, Apple Inc. All rights reserved.
 //
 
+#import <MapKit/MKFoundation.h>
+
+#if MK_SUPPORTS_VIEW_CLASSES
+
 #import <UIKit/UIKit.h>
 
 #import <MapKit/MKOverlayView.h>
-#import <MapKit/MKFoundation.h>
 
 // Prefer MKOverlayPathRenderer
 NS_CLASS_AVAILABLE(NA, 4_0) __TVOS_PROHIBITED __WATCHOS_PROHIBITED
@@ -40,3 +43,5 @@
 - (void)fillPath:(CGPathRef)path inContext:(CGContextRef)context NS_DEPRECATED_IOS(4_0, 7_0);
 
 @end
+
+#endif // MK_SUPPORTS_VIEW_CLASSES
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKOverlayView.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKOverlayView.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKOverlayView.h	2018-04-25 17:30:42.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKOverlayView.h	2018-05-30 21:11:01.000000000 -0700
@@ -5,10 +5,13 @@
 //  Copyright (c) 2010-2014, Apple Inc. All rights reserved.
 //
 
+#import <MapKit/MKFoundation.h>
+
+#if MK_SUPPORTS_VIEW_CLASSES
+
 #import <UIKit/UIKit.h>
 #import <MapKit/MKGeometry.h>
 #import <MapKit/MKOverlay.h>
-#import <MapKit/MKFoundation.h>
 
 
 // Prefer MKOverlayRenderer
@@ -50,3 +53,5 @@
 // returns the approximate width in points of roads at the specified zoomScale.
 // The result of this function is suitable for use with CGContextSetLineWidth.
 MK_EXTERN CGFloat MKRoadWidthAtZoomScale(MKZoomScale zoomScale) NS_AVAILABLE(10_9, 4_0) __WATCHOS_PROHIBITED;
+
+#endif // MK_SUPPORTS_VIEW_CLASSES
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKPinAnnotationView.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKPinAnnotationView.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKPinAnnotationView.h	2018-04-25 17:30:42.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKPinAnnotationView.h	2018-05-30 21:11:01.000000000 -0700
@@ -6,6 +6,9 @@
 //
 
 #import <MapKit/MKFoundation.h>
+
+#if MK_SUPPORTS_VIEW_CLASSES
+
 #import <MapKit/MKAnnotationView.h>
 
 typedef NS_ENUM(NSUInteger, MKPinAnnotationColor) {
@@ -42,3 +45,5 @@
 @end
 
 NS_ASSUME_NONNULL_END
+
+#endif // MK_SUPPORTS_VIEW_CLASSES
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKPolygonView.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKPolygonView.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKPolygonView.h	2018-04-25 17:30:42.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKPolygonView.h	2018-05-30 21:11:01.000000000 -0700
@@ -5,9 +5,12 @@
 //  Copyright (c) 2010-2014, Apple Inc. All rights reserved.
 //
 
+#import <MapKit/MKFoundation.h>
+
+#if MK_SUPPORTS_VIEW_CLASSES
+
 #import <MapKit/MKPolygon.h>
 #import <MapKit/MKOverlayPathView.h>
-#import <MapKit/MKFoundation.h>
 
 // Prefer MKPolygonRenderer
 NS_CLASS_AVAILABLE(NA, 4_0) __TVOS_PROHIBITED __WATCHOS_PROHIBITED
@@ -17,3 +20,5 @@
 @property (nonatomic, readonly) MKPolygon *polygon NS_DEPRECATED_IOS(4_0, 7_0);
 
 @end
+
+#endif // MK_SUPPORTS_VIEW_CLASSES
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKPolylineView.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKPolylineView.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKPolylineView.h	2018-04-25 17:30:42.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKPolylineView.h	2018-05-30 21:11:01.000000000 -0700
@@ -5,11 +5,14 @@
 //  Copyright (c) 2010-2014, Apple Inc. All rights reserved.
 //
 
+#import <MapKit/MKFoundation.h>
+
+#if MK_SUPPORTS_VIEW_CLASSES
+
 #import <UIKit/UIKit.h>
 
 #import <MapKit/MKPolyline.h>
 #import <MapKit/MKOverlayPathView.h>
-#import <MapKit/MKFoundation.h>
 
 // Prefer MKPolylineRenderer
 NS_CLASS_AVAILABLE(NA, 4_0) __TVOS_PROHIBITED __WATCHOS_PROHIBITED
@@ -20,3 +23,5 @@
 @property (nonatomic, readonly) MKPolyline *polyline NS_DEPRECATED_IOS(4_0, 7_0);
 
 @end
+
+#endif // MK_SUPPORTS_VIEW_CLASSES
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKScaleView.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKScaleView.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKScaleView.h	2018-04-25 17:30:42.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKScaleView.h	2018-05-30 21:11:01.000000000 -0700
@@ -5,6 +5,10 @@
 //  Copyright 2017, Apple. All rights reserved.
 //
 
+#import <MapKit/MKFoundation.h>
+
+#if MK_SUPPORTS_VIEW_CLASSES
+
 // System
 #import <UIKit/UIKit.h>
 #import <MapKit/MKTypes.h>
@@ -31,3 +35,4 @@
 
 NS_ASSUME_NONNULL_END
 
+#endif // MK_SUPPORTS_VIEW_CLASSES
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKUserTrackingBarButtonItem.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKUserTrackingBarButtonItem.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKUserTrackingBarButtonItem.h	2018-04-25 17:30:42.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKUserTrackingBarButtonItem.h	2018-05-30 21:11:01.000000000 -0700
@@ -5,9 +5,12 @@
 //  Copyright (c) 2010-2014, Apple Inc. All rights reserved.
 //
 
-#import <UIKit/UIBarButtonItem.h>
 #import <MapKit/MKFoundation.h>
 
+#if MK_SUPPORTS_VIEW_CLASSES
+
+#import <UIKit/UIBarButtonItem.h>
+
 @class MKMapView;
 
 NS_ASSUME_NONNULL_BEGIN
@@ -21,3 +24,5 @@
 @end
 
 NS_ASSUME_NONNULL_END
+
+#endif // MK_SUPPORTS_VIEW_CLASSES
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MapKit.apinotes /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MapKit.apinotes
--- /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MapKit.apinotes	2018-04-25 17:30:42.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MapKit.apinotes	2018-05-21 00:21:41.000000000 -0700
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
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MapKit.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MapKit.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MapKit.h	2018-04-25 17:30:42.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MapKit.h	2018-05-30 21:11:01.000000000 -0700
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