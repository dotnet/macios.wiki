#CoreLocation.framework

``` diff
diff -ruN /Applications/Xcode102-beta2.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/CoreLocation.framework/Headers/CLRegion.h /Applications/Xcode102-beta3.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/CoreLocation.framework/Headers/CLRegion.h
--- /Applications/Xcode102-beta2.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/CoreLocation.framework/Headers/CLRegion.h	2019-02-01 03:56:07.000000000 -0500
+++ /Applications/Xcode102-beta3.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/CoreLocation.framework/Headers/CLRegion.h	2019-02-14 06:15:23.000000000 -0500
@@ -21,7 +21,7 @@
  *    Represents the current state of the device with reference to a region.
  *
  */
-typedef NS_ENUM(NSInteger, CLRegionState) {
+typedef NS_CLOSED_ENUM(NSInteger, CLRegionState) {
 	CLRegionStateUnknown,
 	CLRegionStateInside,
 	CLRegionStateOutside

```