#MapKit.framework

``` diff
diff -ruN /Applications/Xcode10-beta5.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MapKit.apinotes /Applications/Xcode10-beta6.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MapKit.apinotes
--- /Applications/Xcode10-beta5.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MapKit.apinotes	2018-07-26 03:46:02.000000000 -0400
+++ /Applications/Xcode10-beta6.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/MapKit.framework/Headers/MapKit.apinotes	2018-08-09 02:08:18.000000000 -0400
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