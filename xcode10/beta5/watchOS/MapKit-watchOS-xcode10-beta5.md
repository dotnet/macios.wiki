#MapKit.framework

``` diff
diff -ruN /Applications/Xcode10-beta4.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKAnnotationView.h /Applications/Xcode10-beta5.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKAnnotationView.h
--- /Applications/Xcode10-beta4.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKAnnotationView.h	2018-07-08 18:46:25.000000000 -0400
+++ /Applications/Xcode10-beta5.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKAnnotationView.h	2018-07-27 12:35:18.000000000 -0400
@@ -73,11 +73,13 @@
 // calloutOffset is the offset in screen points from the top-middle of the annotation view, where the anchor of the callout should be shown.
 @property (nonatomic) CGPoint calloutOffset;
 
+#if !TARGET_OS_IPHONE
 // leftCalloutOffset is the offset in screen points from the middle-left of the annotation view, where the anchor of the callout should be shown when oriented off the left side of the annotation view
-@property (nonatomic) CGPoint leftCalloutOffset  API_PROHIBITED(ios, tvos);
+@property (nonatomic) CGPoint leftCalloutOffset;
 
 // rightCalloutOffset is the offset in screen points from the middle-right of the annotation view, where the anchor of the callout should be shown when oriented off the right side of the annotation view
-@property (nonatomic) CGPoint rightCalloutOffset  API_PROHIBITED(ios, tvos);
+@property (nonatomic) CGPoint rightCalloutOffset;
+#endif
 
 // Defaults to YES. If NO, ignores touch events and subclasses may draw differently.
 @property (nonatomic, getter=isEnabled) BOOL enabled;

```