# QuartzCore.framework
https://github.com/xamarin/xamarin-macios/pull/6611

``` diff
diff -ruN /tmp/20144-16294/QuartzCore.framework/Headers/CAEDRMetadata.h /Applications/Xcode11-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/QuartzCore.framework/Headers/CAEDRMetadata.h
--- /tmp/20144-16294/QuartzCore.framework/Headers/CAEDRMetadata.h	2019-07-17 15:21:16.000000000 -0400
+++ /Applications/Xcode11-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/QuartzCore.framework/Headers/CAEDRMetadata.h	2019-07-08 01:31:00.000000000 -0400
@@ -8,7 +8,7 @@
 
 NS_ASSUME_NONNULL_BEGIN
 
-API_AVAILABLE(macos(10.14.6))
+API_AVAILABLE(macos(10.15))
 @interface CAEDRMetadata : NSObject
 {
 @private
diff -ruN /tmp/20144-16294/QuartzCore.framework/Headers/CAMetalLayer.h /Applications/Xcode11-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/QuartzCore.framework/Headers/CAMetalLayer.h
--- /tmp/20144-16294/QuartzCore.framework/Headers/CAMetalLayer.h	2019-07-17 15:21:16.000000000 -0400
+++ /Applications/Xcode11-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/QuartzCore.framework/Headers/CAMetalLayer.h	2019-07-08 01:31:02.000000000 -0400
@@ -124,7 +124,7 @@
  * will be rendered without tone mapping and values above the maximum EDR value
  * -[NSScreen maximumExtendedDynamicRangeColorComponentValue] may be clamped.
  * Defaults to nil. */
-@property (strong, nullable) CAEDRMetadata *EDRMetadata API_AVAILABLE(macos(10.14.6));
+@property (strong, nullable) CAEDRMetadata *EDRMetadata API_AVAILABLE(macos(10.15));
 
 /* This property controls if this layer and its drawables will be synchronized
  * to the display's Vsync. The default value is YES. */

```