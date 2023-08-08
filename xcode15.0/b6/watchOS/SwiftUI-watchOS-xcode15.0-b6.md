#SwiftUI.framework

``` diff
diff -ruN /Applications/Xcode_15.0.0-beta5.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/SwiftUI.framework/Headers/SwiftUI.h /Applications/Xcode_15.0.0-beta6.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/SwiftUI.framework/Headers/SwiftUI.h
--- /Applications/Xcode_15.0.0-beta5.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/SwiftUI.framework/Headers/SwiftUI.h	2023-07-16 12:43:45
+++ /Applications/Xcode_15.0.0-beta6.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/SwiftUI.framework/Headers/SwiftUI.h	2023-08-02 06:17:13
@@ -1,4 +1,19 @@
 // Copyright © 2015 Apple Inc. All rights reserved.
 
-#import <UIKit/UIKit.h>
-#import <WatchKit/WatchKit.h>
+#import <TargetConditionals.h>
+
+#if !__METAL_VERSION__
+    #if TARGET_OS_OSX && __has_include(<AppKit/AppKit.h>)
+    # import <AppKit/AppKit.h>
+    #endif
+
+    #if !TARGET_OS_OSX && __has_include(<UIKit/UIKit.h>)
+    # import <UIKit/UIKit.h>
+    #endif
+
+    #if TARGET_OS_WATCH && __has_include(<WatchKit/WatchKit.h>)
+    # import <WatchKit/WatchKit.h>
+    #endif
+#else
+# include <SwiftUI/SwiftUI_Metal.h>
+#endif
diff -ruN /Applications/Xcode_15.0.0-beta5.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/SwiftUI.framework/Headers/SwiftUI_Metal.h /Applications/Xcode_15.0.0-beta6.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/SwiftUI.framework/Headers/SwiftUI_Metal.h
--- /Applications/Xcode_15.0.0-beta5.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/SwiftUI.framework/Headers/SwiftUI_Metal.h	1969-12-31 19:00:00
+++ /Applications/Xcode_15.0.0-beta6.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/SwiftUI.framework/Headers/SwiftUI_Metal.h	2023-08-02 06:17:13
@@ -0,0 +1,33 @@
+// Copyright © 2022 Apple Inc. All rights reserved.
+
+#ifndef SWIFTUI_METAL_H
+#define SWIFTUI_METAL_H
+
+#import <TargetConditionals.h>
+
+#if !TARGET_OS_WATCH && __METAL_VERSION__
+
+#include <metal_stdlib>
+
+namespace SwiftUI {
+
+/// A region of a rasterized layer.
+struct Layer {
+  metal::texture2d<half> tex;
+  float2 info[5];
+
+  /// Samples the layer at `p`, in user-space coordinates,
+  /// interpolating linearly between pixel values. Returns an RGBA
+  /// pixel value, with color components premultipled by alpha (i.e.
+  /// [R*A, G*A, B*A, A]), in the layer's working color space.
+  half4 sample(float2 p) const {
+    p = metal::fma(p.x, info[0], metal::fma(p.y, info[1], info[2]));
+    p = metal::clamp(p, info[3], info[4]);
+    return tex.sample(metal::sampler(metal::filter::linear), p);
+  }
+};
+
+} // namespace SwiftUI
+
+#endif // !TARGET_OS_WATCH && __METAL_VERSION__
+#endif // SWIFTUI_METAL_H

```