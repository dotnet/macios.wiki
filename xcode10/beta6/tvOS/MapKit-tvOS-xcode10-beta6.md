#MapKit.framework

``` diff
diff -ruN /Applications/Xcode10-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKAnnotationView.h /Applications/Xcode10-beta6.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKAnnotationView.h
--- /Applications/Xcode10-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKAnnotationView.h	2018-07-28 01:16:24.000000000 -0400
+++ /Applications/Xcode10-beta6.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MKAnnotationView.h	2018-08-10 15:06:46.000000000 -0400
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
diff -ruN /Applications/Xcode10-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MapKit.apinotes /Applications/Xcode10-beta6.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MapKit.apinotes
--- /Applications/Xcode10-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MapKit.apinotes	2018-07-26 03:46:02.000000000 -0400
+++ /Applications/Xcode10-beta6.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MapKit.apinotes	2018-08-09 02:08:18.000000000 -0400
@@ -131,7 +131,7 @@
 - Name: MKDistanceFormatterUnits
   SwiftName: MKDistanceFormatter.Units
 - Name: MKDistanceFormatterUnitStyle
-  SwiftName: MKDistanceFormatter.UnitStyle
+  SwiftName: MKDistanceFormatter.DistanceUnitStyle
 - Name: MKSearchCompletionFilterType
   SwiftName: MKLocalSearchCompleter.FilterType
 - Name: MKScaleViewAlignment

```