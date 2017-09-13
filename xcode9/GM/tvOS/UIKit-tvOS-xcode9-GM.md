#UIKit.framework
https://github.com/xamarin/xamarin-macios/pull/2670

``` diff
diff -ruN /Applications/Xcode9-beta6.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIGraphicsImageRenderer.h /Applications/Xcode9-GM.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIGraphicsImageRenderer.h
--- /Applications/Xcode9-beta6.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIGraphicsImageRenderer.h	2017-08-16 22:54:45.000000000 -0400
+++ /Applications/Xcode9-GM.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIGraphicsImageRenderer.h	2017-08-18 23:21:49.000000000 -0400
@@ -17,12 +17,12 @@
 
 NS_CLASS_AVAILABLE_IOS(10_0) @interface UIGraphicsImageRendererFormat : UIGraphicsRendererFormat
 
-@property (nonatomic) CGFloat scale; // display scale of the context. The defaultFormat uses the scale most appropriate for the device.
-@property (nonatomic) BOOL opaque; // indicates the bitmap context will draw fully opaque. The defaultFormat sets this to NO.
-@property (nonatomic) BOOL prefersExtendedRange; // indicates the bitmap context should draw into a context capable of rendering extended color images. The defaultFormat sets this to NO on hardware that does not support deep color, YES on hardware that does.
+@property (nonatomic) CGFloat scale; // display scale of the context. The preferredFormat uses the scale most appropriate for the main screen's current configuration.
+@property (nonatomic) BOOL opaque; // indicates the bitmap context will draw fully opaque. The preferredFormat sets this to NO.
+@property (nonatomic) BOOL prefersExtendedRange; // indicates the bitmap context should draw into a context capable of rendering extended color images. The preferredFormat sets this according to the main screen's current configuration.
 
 // Returns a format optimized for the specified trait collection, taking into account properties such as displayScale and displayGamut.
-// Traits that are not specified will be ignored, with their corresponding format properties defaulting to the values in defaultFormat.
+// Traits that are not specified will be ignored, with their corresponding format properties defaulting to the values in preferredFormat.
 + (instancetype)formatForTraitCollection:(UITraitCollection *)traitCollection NS_AVAILABLE_IOS(11_0);
 
 @end
diff -ruN /Applications/Xcode9-beta6.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIGraphicsRenderer.h /Applications/Xcode9-GM.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIGraphicsRenderer.h
--- /Applications/Xcode9-beta6.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIGraphicsRenderer.h	2017-08-16 22:54:45.000000000 -0400
+++ /Applications/Xcode9-GM.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIGraphicsRenderer.h	2017-08-18 23:21:49.000000000 -0400
@@ -19,7 +19,10 @@
 NS_CLASS_AVAILABLE_IOS(10_0) @interface UIGraphicsRendererFormat : NSObject <NSCopying>
 
 // returns a default configured format object, best suited for the current device.
-+ (instancetype)defaultFormat;
++ (instancetype)defaultFormat API_DEPRECATED_WITH_REPLACEMENT("+preferredFormat", tvos(10.0, 11.0)) API_AVAILABLE(ios(10.0), watchos(3.0));
+
+// Returns a new format object best suited for the main screen’s current configuration.
++ (instancetype)preferredFormat API_AVAILABLE(ios(11.0), tvos(11.0), watchos(4.0));
 
 // returns the bounds for drawing into the owning UIGraphicsRendererContext.
 @property (nonatomic, readonly) CGRect bounds;

```