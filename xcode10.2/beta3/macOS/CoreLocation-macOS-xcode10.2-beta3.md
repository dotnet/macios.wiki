#CoreLocation.framework

``` diff
diff -ruN /Applications/Xcode102-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreLocation.framework/Headers/CLRegion.h /Applications/Xcode102-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreLocation.framework/Headers/CLRegion.h
--- /Applications/Xcode102-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreLocation.framework/Headers/CLRegion.h	2019-01-26 04:58:17.000000000 -0500
+++ /Applications/Xcode102-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreLocation.framework/Headers/CLRegion.h	2019-02-11 02:57:42.000000000 -0500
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