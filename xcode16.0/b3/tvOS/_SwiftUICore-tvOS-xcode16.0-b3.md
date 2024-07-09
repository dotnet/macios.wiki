#_SwiftUICore.framework

``` diff
diff -ruN /Applications/Xcode_16.0.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/_SwiftUICore.framework/Headers/SwiftUICore.h /Applications/Xcode_16.0.0-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/_SwiftUICore.framework/Headers/SwiftUICore.h
--- /Applications/Xcode_16.0.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/_SwiftUICore.framework/Headers/SwiftUICore.h	1970-01-01 01:00:00
+++ /Applications/Xcode_16.0.0-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/_SwiftUICore.framework/Headers/SwiftUICore.h	2024-06-29 06:01:45
@@ -0,0 +1,19 @@
+// Copyright © 2023 Apple Inc. All rights reserved.
+
+#if !__METAL_VERSION__
+#import <TargetConditionals.h>
+#import <Foundation/Foundation.h>
+#import <CoreGraphics/CoreGraphics.h>
+#import <CoreText/CoreText.h>
+
+#if __has_include(<QuartzCore/QuartzCore.h>)
+#import <QuartzCore/QuartzCore.h>
+#endif
+
+#if TARGET_OS_VISION && __has_include(<Spatial/Spatial.h>)
+#import <Spatial/Spatial.h>
+#endif
+
+#else
+#include <SwiftUI/SwiftUI_Metal.h>
+#endif
diff -ruN /Applications/Xcode_16.0.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/_SwiftUICore.framework/Headers/SwiftUI_Metal.h /Applications/Xcode_16.0.0-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/_SwiftUICore.framework/Headers/SwiftUI_Metal.h
--- /Applications/Xcode_16.0.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/_SwiftUICore.framework/Headers/SwiftUI_Metal.h	1970-01-01 01:00:00
+++ /Applications/Xcode_16.0.0-beta3.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/_SwiftUICore.framework/Headers/SwiftUI_Metal.h	2024-06-29 06:01:45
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