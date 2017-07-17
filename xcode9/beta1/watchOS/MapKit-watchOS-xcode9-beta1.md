# MapKit.framework
## Sebastien

``` diff
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKClusterAnnotation.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKClusterAnnotation.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKClusterAnnotation.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKClusterAnnotation.h	2017-05-25 07:37:04.000000000 -0400
@@ -0,0 +1,25 @@
+//
+//  MKClusterAnnotation.h
+//  MapKit
+//
+//  Copyright © 2016 Apple, Inc. All rights reserved.
+//
+
+#import <MapKit/MKAnnotation.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+NS_CLASS_AVAILABLE(10_13, 11_0) __TVOS_AVAILABLE(11_0) __WATCHOS_PROHIBITED
+@interface MKClusterAnnotation : NSObject <MKAnnotation>
+
+@property (nonatomic, copy, nullable) NSString *title;
+@property (nonatomic, copy, nullable) NSString *subtitle;
+@property (nonatomic, readonly) NSArray<id<MKAnnotation>> *memberAnnotations;
+
+- (instancetype)init NS_UNAVAILABLE;
+
+- (instancetype)initWithMemberAnnotations:(NSArray<id<MKAnnotation>> *)memberAnnotations NS_DESIGNATED_INITIALIZER;
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKMapItem.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKMapItem.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKMapItem.h	2016-09-23 19:23:03.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKMapItem.h	2017-05-25 07:37:04.000000000 -0400
@@ -48,4 +48,16 @@
 
 MK_EXTERN NSString * const MKLaunchOptionsCameraKey             NS_AVAILABLE(10_10, 7_1) __TVOS_PROHIBITED; // Key to MKMapCamera object
 
+
+@interface MKMapItem (MKMapItemSerialization) <NSSecureCoding>
+@end
+
+MK_EXTERN NSString * const MKMapItemTypeIdentifier NS_AVAILABLE(10_13, 11_0);
+
+
+#if TARGET_OS_IOS
+@interface MKMapItem (MKMapItemDragAndDropSupport) <NSItemProviderReading, NSItemProviderWriting>
+@end
+#endif
+
 NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MapKit.h /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MapKit.h
--- /Applications/Xcode.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MapKit.h	2016-09-23 19:23:03.000000000 -0400
+++ /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MapKit.h	2017-05-25 07:37:03.000000000 -0400
@@ -19,6 +19,7 @@
 #import <MapKit/MKMapView.h>
 #import <MapKit/MKPinAnnotationView.h>
 #import <MapKit/MKUserLocation.h>
+#import <MapKit/MKClusterAnnotation.h>
 #import <MapKit/MKOverlay.h>
 #import <MapKit/MKShape.h>
 #import <MapKit/MKPointAnnotation.h>
@@ -49,11 +50,15 @@
 
 #if TARGET_OS_IPHONE
 #import <MapKit/MKReverseGeocoder.h>
+#import <MapKit/MKMarkerAnnotationView.h>
 #import <MapKit/MKOverlayView.h>
 #import <MapKit/MKOverlayPathView.h>
 #import <MapKit/MKPolygonView.h>
 #import <MapKit/MKPolylineView.h>
 #import <MapKit/MKCircleView.h>
+#import <MapKit/MKScaleView.h>
+#import <MapKit/MKCompassButton.h>
+#import <MapKit/MKUserTrackingButton.h>
 #import <MapKit/MKUserTrackingBarButtonItem.h>
 #endif
 

```