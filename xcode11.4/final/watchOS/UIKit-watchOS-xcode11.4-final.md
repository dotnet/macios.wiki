#UIKit.framework

``` diff
diff -ruN /Applications/Xcode114-beta3.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIGeometry.h /Applications/Xcode.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIGeometry.h
--- /Applications/Xcode114-beta3.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIGeometry.h	2020-02-26 04:24:46.000000000 -0500
+++ /Applications/Xcode.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIGeometry.h	2020-03-09 19:11:18.000000000 -0400
@@ -57,6 +57,12 @@
     UIRectCornerAllCorners  = ~0UL
 };
 
+typedef NS_OPTIONS(NSUInteger, UIAxis) {
+    UIAxisNeither    = 0,
+    UIAxisHorizontal = 1 << 0,
+    UIAxisVertical   = 1 << 1,
+    UIAxisBoth       = (UIAxisHorizontal | UIAxisVertical),
+} API_AVAILABLE(ios(13.4), tvos(13.4)) API_UNAVAILABLE(watchos);
 
 #ifdef FOUNDATION_HAS_DIRECTIONAL_GEOMETRY
 
diff -ruN /Applications/Xcode114-beta3.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIKitCore.h /Applications/Xcode.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIKitCore.h
--- /Applications/Xcode114-beta3.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIKitCore.h	2020-02-28 05:32:14.000000000 -0500
+++ /Applications/Xcode.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIKitCore.h	2020-03-06 13:50:00.000000000 -0500
@@ -458,3 +458,8 @@
 #import <UIKit/UITextFormattingCoordinator.h>
 #endif
 
+#if __has_include(<UIKit/UIPointerInteraction.h>)
+#import <UIKit/UIPointerInteraction.h>
+#import <UIKit/UIPointerStyle.h>
+#import <UIKit/UIPointerRegion.h>
+#endif

```