#QuartzCore.framework

``` diff
diff -ruN /Applications/Xcode_16.4.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/QuartzCore.framework/Headers/CAAnimation.h /Applications/Xcode_26.0.0-beta.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/QuartzCore.framework/Headers/CAAnimation.h
--- /Applications/Xcode_16.4.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/QuartzCore.framework/Headers/CAAnimation.h	2025-04-19 01:46:56
+++ /Applications/Xcode_26.0.0-beta.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/QuartzCore.framework/Headers/CAAnimation.h	2025-06-02 23:06:36
@@ -1,6 +1,6 @@
 /* CoreAnimation - CAAnimation.h
 
-   Copyright (c) 2006-2022, Apple Inc.
+   Copyright (c) 2006-2025, Apple Inc.
    All rights reserved. */
 
 #ifdef __OBJC__
@@ -342,7 +342,6 @@
 @property float startProgress;
 @property float endProgress;
 
-
 /* An optional filter object implementing the transition. When set the
  * `type' and `subtype' properties are ignored. The filter must
  * implement `inputImage', `inputTargetImage' and `inputTime' input
@@ -350,8 +349,8 @@
  * the `inputExtent' key, which will be set to a rectangle describing
  * the region in which the transition should run. Defaults to nil. */
 
-@property(nullable, strong) id filter;
-
+@property(nullable, strong) id filter
+  API_AVAILABLE(macCatalyst(13.1)) API_UNAVAILABLE(ios, tvos, watchos, visionos);
 
 @end
 
diff -ruN /Applications/Xcode_16.4.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/QuartzCore.framework/Headers/CABase.h /Applications/Xcode_26.0.0-beta.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/QuartzCore.framework/Headers/CABase.h
--- /Applications/Xcode_16.4.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/QuartzCore.framework/Headers/CABase.h	2025-04-19 01:46:55
+++ /Applications/Xcode_26.0.0-beta.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/QuartzCore.framework/Headers/CABase.h	2025-06-03 23:36:36
@@ -1,6 +1,6 @@
 /* CoreAnimation - CABase.h
 
-   Copyright (c) 2006-2022, Apple Inc.
+   Copyright (c) 2006-2025, Apple Inc.
    All rights reserved. */
 
 #ifndef CABASE_H
diff -ruN /Applications/Xcode_16.4.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/QuartzCore.framework/Headers/CAConstraintLayoutManager.h /Applications/Xcode_26.0.0-beta.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/QuartzCore.framework/Headers/CAConstraintLayoutManager.h
--- /Applications/Xcode_16.4.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/QuartzCore.framework/Headers/CAConstraintLayoutManager.h	2025-04-19 01:46:55
+++ /Applications/Xcode_26.0.0-beta.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/QuartzCore.framework/Headers/CAConstraintLayoutManager.h	2025-06-03 23:36:36
@@ -1,12 +1,15 @@
 /* CoreAnimation - CAConstraintLayoutManager.h
 
-   Copyright (c) 2006-2022, Apple Inc.
+   Copyright (c) 2006-2025, Apple Inc.
    All rights reserved. */
 
 #ifdef __OBJC__
 
 #import <QuartzCore/CALayer.h>
 
+API_AVAILABLE_BEGIN(macCatalyst(13.1))
+API_UNAVAILABLE_BEGIN(ios, tvos, watchos, visionos)
+
 /* The constraint-based layout manager add a `constraints' layer
  * property, an array of CAConstraint objects. Each object describes
  * one geometry relationship between two layers. Layout is then
@@ -112,5 +115,8 @@
 @end
 
 NS_HEADER_AUDIT_END(nullability, sendability)
+
+API_UNAVAILABLE_END
+API_AVAILABLE_END
 
 #endif
diff -ruN /Applications/Xcode_16.4.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/QuartzCore.framework/Headers/CADisplayLink.h /Applications/Xcode_26.0.0-beta.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/QuartzCore.framework/Headers/CADisplayLink.h
--- /Applications/Xcode_16.4.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/QuartzCore.framework/Headers/CADisplayLink.h	2025-04-19 01:46:56
+++ /Applications/Xcode_26.0.0-beta.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/QuartzCore.framework/Headers/CADisplayLink.h	2025-06-03 23:36:37
@@ -1,6 +1,6 @@
 /* CoreAnimation - CADisplayLink.h
 
-   Copyright (c) 2009-2022, Apple Inc.
+   Copyright (c) 2009-2025, Apple Inc.
    All rights reserved. */
 
 #ifdef __OBJC__
diff -ruN /Applications/Xcode_16.4.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/QuartzCore.framework/Headers/CAEAGLLayer.h /Applications/Xcode_26.0.0-beta.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/QuartzCore.framework/Headers/CAEAGLLayer.h
--- /Applications/Xcode_16.4.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/QuartzCore.framework/Headers/CAEAGLLayer.h	1969-12-31 19:00:00
+++ /Applications/Xcode_26.0.0-beta.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/QuartzCore.framework/Headers/CAEAGLLayer.h	2025-06-03 23:36:37
@@ -0,0 +1,48 @@
+/* CoreAnimation - CAEAGLLayer.h
+
+   Copyright (c) 2007-2025, Apple Inc.
+   All rights reserved. */
+
+#ifdef __OBJC__
+
+#if __has_include(<OpenGLES/EAGLDrawable.h>)
+
+#import <QuartzCore/CALayer.h>
+#import <OpenGLES/EAGLDrawable.h>
+
+NS_HEADER_AUDIT_BEGIN(nullability, sendability)
+
+/* CAEAGLLayer is a layer that implements the EAGLDrawable protocol,
+ * allowing it to be used as an OpenGLES render target. Use the
+ * `drawableProperties' property defined by the protocol to configure
+ * the created surface. */
+
+#ifndef GLES_SILENCE_DEPRECATION
+API_DEPRECATED("OpenGLES is deprecated. (Define GLES_SILENCE_DEPRECATION to silence these warnings)", ios(2.0, 12.0), tvos(9.0, 12.0))
+API_UNAVAILABLE(macos, watchos, visionos)
+#else
+API_AVAILABLE(ios(2.0), tvos(9.0)) API_UNAVAILABLE(macos, watchos, visionos)
+#endif
+@interface CAEAGLLayer : CALayer <EAGLDrawable>
+{
+@private
+  struct _CAEAGLNativeWindow *_win;
+}
+
+/* When false (the default value) changes to the layer's render buffer
+ * appear on-screen asynchronously to normal layer updates. When true,
+ * changes to the GLES content are sent to the screen via the standard
+ * CATransaction mechanisms. */
+
+@property BOOL presentsWithTransaction API_AVAILABLE(macos(11.0), ios(9.0), tvos(9.0)) API_UNAVAILABLE(watchos);
+
+/* Note: the default value of the `opaque' property in this class is true,
+ * not false as in CALayer. */
+
+@end
+
+NS_HEADER_AUDIT_END(nullability, sendability)
+
+#endif /* __has_include(<OpenGLES/EAGLDrawable.h>) */
+
+#endif /* __OBJC__ */
diff -ruN /Applications/Xcode_16.4.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/QuartzCore.framework/Headers/CAEDRMetadata.h /Applications/Xcode_26.0.0-beta.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/QuartzCore.framework/Headers/CAEDRMetadata.h
--- /Applications/Xcode_16.4.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/QuartzCore.framework/Headers/CAEDRMetadata.h	2025-04-19 01:46:56
+++ /Applications/Xcode_26.0.0-beta.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/QuartzCore.framework/Headers/CAEDRMetadata.h	2025-06-03 23:36:36
@@ -1,20 +1,18 @@
 /* CoreAnimation - CAEDRMetadata.h
 
- Copyright (c) 2018-2022, Apple Inc.
+ Copyright (c) 2018-2025, Apple Inc.
  All rights reserved. */
 
 #ifndef CAEDRMetadata_h
 #define CAEDRMetadata_h
 
-
-
 #ifdef __OBJC__
 
 #include <Foundation/NSObject.h>
 
 NS_HEADER_AUDIT_BEGIN(nullability, sendability)
 
-API_AVAILABLE(macos(10.15), ios(16.0)) API_UNAVAILABLE(watchos)
+API_AVAILABLE(macos(10.15), ios(16.0)) API_UNAVAILABLE(tvos, watchos)
 @interface CAEDRMetadata : NSObject<NSCopying, NSSecureCoding>
 {
 @private
@@ -115,7 +113,5 @@
 NS_HEADER_AUDIT_END(nullability, sendability)
 
 #endif /* __OBJC__ */
-
-
 
 #endif /* CAEDRMetadata_h */
diff -ruN /Applications/Xcode_16.4.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/QuartzCore.framework/Headers/CAEmitterCell.h /Applications/Xcode_26.0.0-beta.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/QuartzCore.framework/Headers/CAEmitterCell.h
--- /Applications/Xcode_16.4.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/QuartzCore.framework/Headers/CAEmitterCell.h	2025-04-19 02:47:46
+++ /Applications/Xcode_26.0.0-beta.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/QuartzCore.framework/Headers/CAEmitterCell.h	2025-06-02 23:01:48
@@ -1,6 +1,6 @@
 /* CoreAnimation - CAEmitterCell.h
 
-   Copyright (c) 2007-2022, Apple Inc.
+   Copyright (c) 2007-2025, Apple Inc.
    All rights reserved. */
 
 #ifdef __OBJC__
diff -ruN /Applications/Xcode_16.4.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/QuartzCore.framework/Headers/CAEmitterLayer.h /Applications/Xcode_26.0.0-beta.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/QuartzCore.framework/Headers/CAEmitterLayer.h
--- /Applications/Xcode_16.4.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/QuartzCore.framework/Headers/CAEmitterLayer.h	2025-04-19 03:19:47
+++ /Applications/Xcode_26.0.0-beta.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/QuartzCore.framework/Headers/CAEmitterLayer.h	2025-05-28 02:13:56
@@ -1,6 +1,6 @@
 /* CoreAnimation - CAEmitterLayer.h
 
-   Copyright (c) 2007-2022, Apple Inc.
+   Copyright (c) 2007-2025, Apple Inc.
    All rights reserved. */
 
 /* Particle emitter layer.
diff -ruN /Applications/Xcode_16.4.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/QuartzCore.framework/Headers/CAFrameRateRange.h /Applications/Xcode_26.0.0-beta.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/QuartzCore.framework/Headers/CAFrameRateRange.h
--- /Applications/Xcode_16.4.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/QuartzCore.framework/Headers/CAFrameRateRange.h	2025-04-19 01:46:56
+++ /Applications/Xcode_26.0.0-beta.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/QuartzCore.framework/Headers/CAFrameRateRange.h	2025-06-03 23:36:37
@@ -1,6 +1,6 @@
 /* CoreAnimation - CAFrameRateRange.h
 
-   Copyright (c) 2020-2022, Apple Inc.
+   Copyright (c) 2020-2025, Apple Inc.
    All rights reserved. */
 
 #ifndef CAFRAMERATERANGE_H
diff -ruN /Applications/Xcode_16.4.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/QuartzCore.framework/Headers/CAGradientLayer.h /Applications/Xcode_26.0.0-beta.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/QuartzCore.framework/Headers/CAGradientLayer.h
--- /Applications/Xcode_16.4.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/QuartzCore.framework/Headers/CAGradientLayer.h	2025-04-19 01:46:55
+++ /Applications/Xcode_26.0.0-beta.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/QuartzCore.framework/Headers/CAGradientLayer.h	2025-06-03 23:36:36
@@ -1,6 +1,6 @@
 /* CoreAnimation - CAGradientLayer.h
 
-   Copyright (c) 2008-2022, Apple Inc.
+   Copyright (c) 2008-2025, Apple Inc.
    All rights reserved. */
 
 /* The gradient layer draws a color gradient over its background color,
diff -ruN /Applications/Xcode_16.4.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/QuartzCore.framework/Headers/CALayer.h /Applications/Xcode_26.0.0-beta.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/QuartzCore.framework/Headers/CALayer.h
--- /Applications/Xcode_16.4.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/QuartzCore.framework/Headers/CALayer.h	2025-04-19 01:46:56
+++ /Applications/Xcode_26.0.0-beta.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/QuartzCore.framework/Headers/CALayer.h	2025-06-02 23:06:36
@@ -1,6 +1,6 @@
 /* CoreAnimation - CALayer.h
 
-   Copyright (c) 2006-2022, Apple Inc.
+   Copyright (c) 2006-2025, Apple Inc.
    All rights reserved. */
 
 #ifdef __OBJC__
@@ -14,10 +14,8 @@
 
 @class NSEnumerator, CAAnimation, CALayerArray;
 @protocol CAAction, CALayerDelegate;
-
 @protocol CALayoutManager;
 
-
 NS_HEADER_AUDIT_BEGIN(nullability, sendability)
 
 typedef NSString * CALayerContentsGravity NS_TYPED_ENUM API_AVAILABLE(macos(10.5), ios(2.0), tvos(9.0)) API_UNAVAILABLE(watchos);
@@ -25,7 +23,6 @@
 typedef NSString * CALayerContentsFilter NS_TYPED_ENUM API_AVAILABLE(macos(10.5), ios(2.0), tvos(9.0)) API_UNAVAILABLE(watchos);
 typedef NSString * CALayerCornerCurve NS_TYPED_ENUM API_AVAILABLE(macos(10.15), ios(13.0), tvos(13.0)) API_UNAVAILABLE(watchos);
 
-
 /* Bit definitions for `autoresizingMask' property. */
 
 typedef NS_OPTIONS (unsigned int, CAAutoresizingMask)
@@ -37,10 +34,8 @@
   kCALayerMinYMargin    = 1U << 3,
   kCALayerHeightSizable = 1U << 4,
   kCALayerMaxYMargin    = 1U << 5
-};
+} API_AVAILABLE(macCatalyst(13.1)) API_UNAVAILABLE(ios, tvos, watchos, visionos);
 
-
-
 /* Options that control when to tone map CALayer contents and
    CAMetalLayer drawables. Defaults to CAToneMapModeAutomatic. */
 typedef NSString * CAToneMapMode NS_TYPED_ENUM NS_SWIFT_NAME(CALayer.ToneMapMode)
@@ -60,6 +55,44 @@
 extern CAToneMapMode const CAToneMapModeIfSupported NS_SWIFT_NAME(ifSupported)
 API_AVAILABLE(macos(15.0), ios(18.0), tvos(18.0), visionos(2.0)) API_UNAVAILABLE(watchos);
 
+/* Options that control how to tone map the CGColors and contents of the layer. */
+
+typedef NSString * CADynamicRange NS_TYPED_ENUM NS_SWIFT_NAME(CALayer.DynamicRange)
+API_AVAILABLE(macos(26.0), ios(26.0), tvos(26.0), visionos(26.0)) API_UNAVAILABLE(watchos);
+
+/* Automatic dynamic range. The system will decide how much dynamic range to use.
+ * If the `contents' of the layer or CGColors on the layer contain headroom
+ * tagging above 1.0, then the system will engage EDR mode. If you want to
+ * render the content in an SDR form, you should explicitly use
+ * CADynamicRangeStandard. If user will be primarily focused on this view, such
+ * as a fullscreen layer or an editing canvas, you may explicitly set
+ * CADynamicRangeHigh. */
+
+extern CADynamicRange const CADynamicRangeAutomatic NS_SWIFT_NAME(automatic)
+API_AVAILABLE(macos(26.0), ios(26.0), tvos(26.0), visionos(26.0)) API_UNAVAILABLE(watchos);
+
+/* Standard dynamic range. Any tonemapped images or colors with headroom tagging
+ * will be tonemapped to a maximum pixel value of 1.0. */
+
+extern CADynamicRange const CADynamicRangeStandard NS_SWIFT_NAME(standard)
+API_AVAILABLE(macos(26.0), ios(26.0), tvos(26.0), visionos(26.0)) API_UNAVAILABLE(watchos);
+
+/* Uses extended dynamic range, but brightness is modulated to optimize for
+ * co-existence with other composited content. For best results, images should
+ * contain contentAverageLightLevel metadata. Refer to CGImage API for more
+ * details. */
+
+extern CADynamicRange const CADynamicRangeConstrainedHigh NS_SWIFT_NAME(constrainedHigh)
+API_AVAILABLE(macos(26.0), ios(26.0), tvos(26.0), visionos(26.0)) API_UNAVAILABLE(watchos);
+
+/* High dynamic range. Provides the best HDR quality. This should be reserved
+ * for situations where the user is expected to be focused on the media, such as
+ * larger views in an image editing/viewing app, or annotating/drawing with HDR colors. */
+
+extern CADynamicRange const CADynamicRangeHigh NS_SWIFT_NAME(high)
+API_AVAILABLE(macos(26.0), ios(26.0), tvos(26.0), visionos(26.0)) API_UNAVAILABLE(watchos);
+
+
 /* Bit definitions for `edgeAntialiasingMask' property. */
 
 typedef NS_OPTIONS (unsigned int, CAEdgeAntialiasingMask)
@@ -128,24 +161,6 @@
 
 /** Property methods. **/
 
-
-
-
-
-
-
-
-
-
-
-
-
-
-
-
-
-
-
 /* CALayer implements the standard NSKeyValueCoding protocol for all
  * Objective C properties defined by the class and its subclasses. It
  * dynamically implements missing accessor methods for properties
@@ -160,10 +175,9 @@
  *      CGPoint                 NSValue
  *      CGSize                  NSValue
  *      CGRect                  NSValue
- *      CGAffineTransform       NSAffineTransform
+ *      CGAffineTransform       NSValue (NSAffineTransform on macOS)
  *      CATransform3D           NSValue  */
 
-
 /* Returns the default value of the named property, or nil if no
  * default value is known. Subclasses that override this method to
  * define default values for their own properties should call `super'
@@ -422,25 +436,53 @@
 @property(copy) CALayerContentsFormat contentsFormat
   API_AVAILABLE(macos(10.12), ios(10.0), tvos(10.0)) API_UNAVAILABLE(watchos);
 
-
 /* If YES, contents of the layer can be displayed up to its NSScreen's
  * maximumExtendedDynamicRangeColorComponentValue or UIScreen's
  * currentEDRHeadroom. If NO, contents are clipped or tonemapped to 1.0 (SDR).
  * `contents` with a CGColorSpaceRef conforming to ITU-R 2100
- * (CGColorSpaceUsesITUR_2100TF) will be tonemapped. Setting this value to
- * YES may have a significant impact on power consumption and therefore
- * should only be set when displaying EDR contents. The default value is NO. */
+ * (CGColorSpaceUsesITUR_2100TF) will be tonemapped. This only effects the
+ * tonemapping of the receiving layer.
+ 
+ * Setting this value to YES may have a significant impact on power consumption
+ * and therefore should only be set when displaying EDR contents.
+ * It is recommended to migrate to 'preferredDynamicRange', which requires that
+ * the layer contain a CGColor or `contents' with headroom tagging greater
+ * than 1.0 in order to activate EDR. If 'preferredDynamicRange' is set to a
+ * value other than 'CADynamicRangeStandard', contents will not be tone mapped
+ * to SDR, even if 'wantsExtendedDynamicRangeContent' is set to NO.
+ *
+ * The default value is NO.
+ */
 
 @property BOOL wantsExtendedDynamicRangeContent
-  API_AVAILABLE(macos(14.0), ios(17.0), macCatalyst(17.0)) API_UNAVAILABLE(tvos, watchos);
+API_DEPRECATED("Use preferredDynamicRange instead", macos(14.0, 26.0), ios(17.0, 26.0))
+API_UNAVAILABLE(tvos, watchos);
 
-
 /* Options that control when to tone map CALayer contents and
    CAMetalLayer drawables. */
 @property(copy) CAToneMapMode toneMapMode
 API_AVAILABLE(macos(15.0), ios(18.0), tvos(18.0), visionos(2.0)) API_UNAVAILABLE(watchos);
 
+/* Controls the dynamic range used to render CGColors and `contents' of the
+ * layer that have headroom tagging greater thah 1.0. This only effects the
+ * tonemapping of the receiving layer (not ancestors or descendants). Defaults
+ * to CADynamicRangeAutomatic. Applications that were compiled against SDKs
+ * prior to macOS 16 or iOS 19 default to CADynamicRangeStandard. */
 
+@property(copy) CADynamicRange preferredDynamicRange
+API_AVAILABLE(macos(26.0), ios(26.0), tvos(26.0), visionos(26.0)) API_UNAVAILABLE(watchos);
+
+/* The amount of EDR headroom used by `contents' of the layer. Setting this
+ * property can help reduce the power impact when using a limited amount of
+ * dynamic range. If the `contents' is a CGImageRef with content headroom, or
+ * an IOSurfaceRef with kIOSurfaceContentHeadroom, this property does not need
+ * to be set. CAMetalLayers can use this value to define how much headroom is
+ * needed by their MTLDrawables. Defaults to 0, which means untagged. Values
+ * greater than 0, and less than 1.0 are undefined. */
+
+@property CGFloat contentsHeadroom
+  API_AVAILABLE(macos(26.0), ios(26.0), tvos(26.0), visionos(26.0)) API_UNAVAILABLE(watchos);
+
 /* If YES, allows the layer's content to render at arbitrary integer scales
    to preserve high-quality vector graphics. This only affects content drawn
    through -drawLayerInContext or -drawInContext. Changing this value will
@@ -449,8 +491,6 @@
 @property BOOL wantsDynamicContentScaling
   API_AVAILABLE(visionos(1.0)) API_UNAVAILABLE(macos, ios, tvos, watchos);
 
-
-
 /* The filter types to use when rendering the `contents' property of
  * the layer. The minification filter is used when to reduce the size
  * of image data, the magnification filter to increase the size of
@@ -535,16 +575,8 @@
 
 @property CAEdgeAntialiasingMask edgeAntialiasingMask;
 
-
-
-
-
-
-
-
-
 /* When true this layer is allowed to antialias its edges, as requested
- * by the edgeAntialiasingMask.
+ * by the value of the edgeAntialiasingMask property.
  *
  * The default value is read from the CALayerAllowsEdgeAntialiasing
  * property in the main bundle's Info.plist. On iOS, if that property
@@ -552,7 +584,6 @@
  * instead. If no value is found in the Info.plist the default value is
  * YES on macOS and NO on iOS. */
 
-
 @property BOOL allowsEdgeAntialiasing
     API_AVAILABLE(macos(10.10), ios(2.0), tvos(9.0)) API_UNAVAILABLE(watchos);
 
@@ -603,18 +634,6 @@
 
 @property float opacity;
 
-
-
-
-
-
-
-
-
-
-
-
-
 /* When true, and the layer's opacity property is less than one, the
  * layer is allowed to composite itself as a group separate from its
  * parent. This gives the correct results when the layer contains
@@ -624,9 +643,9 @@
  * property in the main bundle's Info.plist. On iOS, if that property
  * is not found, the UIViewGroupOpacity property will be used instead.
  * If no value is found in the Info.plist the default value is YES on
- * macOS and NO on iOS. */
+ * macOS and iOS applications linked against the iOS 7 SDK or later,
+ * and NO for iOS applications linked against an earlier SDK. */
 
-
 @property BOOL allowsGroupOpacity
     API_AVAILABLE(macos(10.10), ios(2.0), tvos(9.0)) API_UNAVAILABLE(watchos);
 
@@ -709,23 +728,21 @@
 
 /** Layout methods. **/
 
-
 /* A bitmask defining how the layer is resized when the bounds of its
  * superlayer changes. See the CAAutoresizingMask enum for the bit
  * definitions. Default value is zero. */
 
-@property CAAutoresizingMask autoresizingMask;
+@property CAAutoresizingMask autoresizingMask
+  API_AVAILABLE(macCatalyst(13.1)) API_UNAVAILABLE(ios, tvos, watchos, visionos);
 
-
-
 /* The object responsible for assigning frame rects to sublayers,
  * should implement methods from the CALayoutManager informal protocol.
  * When nil (the default value) only the autoresizing style of layout
  * is done (unless a subclass overrides -layoutSublayers). */
 
-@property(nullable, strong) id <CALayoutManager> layoutManager;
+@property(nullable, strong) id <CALayoutManager> layoutManager
+  API_AVAILABLE(macCatalyst(13.1)) API_UNAVAILABLE(ios, tvos, watchos, visionos);
 
-
 /* Returns the preferred frame size of the layer in the coordinate
  * space of the superlayer. The default implementation calls the layout
  * manager if one exists and it implements the -preferredSizeOfLayer:
@@ -764,16 +781,17 @@
 
 - (void)layoutSublayers;
 
-
 /* NSView-style springs and struts layout. -resizeSublayersWithOldSize:
  * is called when the layer's bounds rect is changed. It calls
  * -resizeWithOldSuperlayerSize: to resize the sublayer's frame to
  * match the new superlayer bounds based on the sublayer's autoresizing
  * mask. */
 
-- (void)resizeSublayersWithOldSize:(CGSize)size;
-- (void)resizeWithOldSuperlayerSize:(CGSize)size;
+- (void)resizeSublayersWithOldSize:(CGSize)size
+  API_AVAILABLE(macCatalyst(13.1)) API_UNAVAILABLE(ios, tvos, watchos, visionos);
 
+- (void)resizeWithOldSuperlayerSize:(CGSize)size
+  API_AVAILABLE(macCatalyst(13.1)) API_UNAVAILABLE(ios, tvos, watchos, visionos);
 
 /** Action methods. **/
 
@@ -899,9 +917,9 @@
 
 @end
 
-
 /** Layout manager protocol. **/
 
+API_AVAILABLE(macCatalyst(13.1)) API_UNAVAILABLE(ios, tvos, watchos, visionos)
 @protocol CALayoutManager <NSObject>
 @optional
 
@@ -924,7 +942,6 @@
 
 @end
 
-
 /** Action (event handler) protocol. **/
 
 API_AVAILABLE(macos(10.5), ios(2.0), tvos(9.0)) API_UNAVAILABLE(watchos)
@@ -1023,6 +1040,8 @@
   API_AVAILABLE(macos(10.12), ios(10.0), tvos(10.0)) API_UNAVAILABLE(watchos);
 CA_EXTERN CALayerContentsFormat const kCAContentsFormatGray8Uint /* Grayscale with alpha (if not opaque) UInt8 per component */
   API_AVAILABLE(macos(10.12), ios(10.0), tvos(10.0)) API_UNAVAILABLE(watchos);
+CA_EXTERN CALayerContentsFormat const kCAContentsFormatAutomatic NS_SWIFT_NAME (automatic) /* Automatically choose optimal format for CG drawing commands */
+  API_AVAILABLE(macos(10.14), ios(12.0), tvos(12.0)) API_UNAVAILABLE(watchos);
 
 /** Contents filter names. **/
 
diff -ruN /Applications/Xcode_16.4.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/QuartzCore.framework/Headers/CAMediaTiming.h /Applications/Xcode_26.0.0-beta.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/QuartzCore.framework/Headers/CAMediaTiming.h
--- /Applications/Xcode_16.4.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/QuartzCore.framework/Headers/CAMediaTiming.h	2025-04-19 01:46:56
+++ /Applications/Xcode_26.0.0-beta.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/QuartzCore.framework/Headers/CAMediaTiming.h	2025-06-03 23:36:37
@@ -1,6 +1,6 @@
 /* CoreAnimation - CAMediaTiming.h
 
-   Copyright (c) 2006-2022, Apple Inc.
+   Copyright (c) 2006-2025, Apple Inc.
    All rights reserved. */
 
 #ifdef __OBJC__
diff -ruN /Applications/Xcode_16.4.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/QuartzCore.framework/Headers/CAMediaTimingFunction.h /Applications/Xcode_26.0.0-beta.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/QuartzCore.framework/Headers/CAMediaTimingFunction.h
--- /Applications/Xcode_16.4.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/QuartzCore.framework/Headers/CAMediaTimingFunction.h	2025-04-19 01:46:56
+++ /Applications/Xcode_26.0.0-beta.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/QuartzCore.framework/Headers/CAMediaTimingFunction.h	2025-06-03 23:36:36
@@ -1,6 +1,6 @@
 /* CoreAnimation - CAMediaTimingFunction.h
 
-   Copyright (c) 2006-2022, Apple Inc.
+   Copyright (c) 2006-2025, Apple Inc.
    All rights reserved. */
 
 #ifdef __OBJC__
diff -ruN /Applications/Xcode_16.4.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/QuartzCore.framework/Headers/CAMetalDisplayLink.h /Applications/Xcode_26.0.0-beta.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/QuartzCore.framework/Headers/CAMetalDisplayLink.h
--- /Applications/Xcode_16.4.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/QuartzCore.framework/Headers/CAMetalDisplayLink.h	2025-04-19 01:46:55
+++ /Applications/Xcode_26.0.0-beta.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/QuartzCore.framework/Headers/CAMetalDisplayLink.h	2025-06-03 23:36:36
@@ -1,6 +1,6 @@
 /* CoreAnimation - CAMetalDisplayLink.h
 
-   Copyright (c) 2023, Apple Inc.
+   Copyright (c) 2023-2025, Apple Inc.
    All rights reserved. */
 
 #ifdef __OBJC__
diff -ruN /Applications/Xcode_16.4.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/QuartzCore.framework/Headers/CAMetalLayer.h /Applications/Xcode_26.0.0-beta.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/QuartzCore.framework/Headers/CAMetalLayer.h
--- /Applications/Xcode_16.4.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/QuartzCore.framework/Headers/CAMetalLayer.h	2025-04-19 01:46:56
+++ /Applications/Xcode_26.0.0-beta.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/QuartzCore.framework/Headers/CAMetalLayer.h	2025-06-02 23:06:36
@@ -1,6 +1,6 @@
 /* CoreAnimation - CAMetalLayer.h
 
-   Copyright (c) 2013-2022, Apple Inc.
+   Copyright (c) 2013-2025, Apple Inc.
    All rights reserved. */
 
 #ifdef __OBJC__
@@ -8,17 +8,14 @@
 #if __has_include(<Metal/MTLDrawable.h>)
 
 #import <QuartzCore/CALayer.h>
-
-
 #import <QuartzCore/CAEDRMetadata.h>
-
-
 #import <Metal/MTLPixelFormat.h>
 #import <Metal/MTLDrawable.h>
 
 @protocol MTLDevice;
 @protocol MTLTexture;
 @protocol MTLDrawable;
+@protocol MTLResidencySet;
 
 @class CAMetalLayer, NSDictionary;
 
@@ -49,11 +46,11 @@
 /* Note: The default value of the `opaque' property for CAMetalLayer
  * instances is true. */
 
-
+#if TARGET_OS_SIMULATOR
+API_AVAILABLE(macos(10.11), ios(13.0), tvos(13.0)) API_UNAVAILABLE(watchos)
+#else
 API_AVAILABLE(macos(10.11), ios(8.0), tvos(9.0)) API_UNAVAILABLE(watchos)
-
-
-
+#endif
 @interface CAMetalLayer : CALayer
 {
 @private
@@ -124,34 +121,29 @@
 
 @property (nullable) CGColorSpaceRef colorspace;
 
-
 /* If any rendering context on the screen has this enabled, all content will be
  * clamped to its NSScreen’s maximumExtendedDynamicRangeColorComponentValue
  * rather than 1.0. The default is NO.  */
 
 @property BOOL wantsExtendedDynamicRangeContent
-API_AVAILABLE(macos(10.11), ios(16.0), macCatalyst(16.0)) API_UNAVAILABLE(tvos, watchos);
+  API_AVAILABLE(macos(10.11), ios(16.0)) API_UNAVAILABLE(tvos, watchos);
 
-
-
-
 /* Metadata describing extended dynamic range content in the layer's drawable.
  * Must be set before calling nextDrawable. If non-nil, content may be
  * tone mapped to match the current display characteristics. If nil, samples
  * will be rendered without tone mapping and values above the maximum EDR value
  * -[NSScreen maximumExtendedDynamicRangeColorComponentValue] may be clamped.
  * Defaults to nil. */
-@property (strong, nullable) CAEDRMetadata *EDRMetadata API_AVAILABLE(macos(10.15), ios(16.0)) API_UNAVAILABLE(watchos);
+@property (strong, nullable) CAEDRMetadata *EDRMetadata
+  API_AVAILABLE(macos(10.15), ios(16.0)) API_UNAVAILABLE(tvos, watchos);
 
-
-
-
 /* This property controls if this layer and its drawables will be synchronized
  * to the display's Vsync. The default value is YES. */
 
-@property BOOL displaySyncEnabled API_AVAILABLE(macos(10.13));
+@property BOOL displaySyncEnabled
+  API_AVAILABLE(macos(10.13), macCatalyst(13.1))
+  API_UNAVAILABLE(ios, tvos, watchos, visionos);
 
-
 /* Controls if `-nextDrawable' is allowed to timeout after 1 second and return
  * nil if * the system does not have a free drawable available. The default
  * value is YES. If set to NO, then `-nextDrawable' will block forever until a
@@ -164,6 +156,21 @@
 
 @property(nullable, copy) NSDictionary *developerHUDProperties
   API_AVAILABLE(macos(13.0), ios(16.0), tvos(16.0)) API_UNAVAILABLE(watchos);
+
+/* Metal residency set containing resources for presenting layer's drawables
+ *
+ * Applications should use this residency set to ensure all Metal resources
+ * needed to render into or present drawables are resident before use. The
+ * residency set will be updated automatically to always track the latest
+ * resources. When the `device` property is changed, the previous residency
+ * set will be invalidated and the application must request a new instance.
+ * Applications must not make any modifications to this residency set. The
+ * residency set will not be available if the device propery is nil, or if 
+ * it does not support residency sets. */
+
+@property (readonly) id<MTLResidencySet> residencySet
+  API_AVAILABLE(macos(26.0), ios(26.0), tvos(26.0), visionos(26.0))
+  API_UNAVAILABLE(watchos);
 
 @end
 
diff -ruN /Applications/Xcode_16.4.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/QuartzCore.framework/Headers/CAOpenGLLayer.h /Applications/Xcode_26.0.0-beta.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/QuartzCore.framework/Headers/CAOpenGLLayer.h
--- /Applications/Xcode_16.4.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/QuartzCore.framework/Headers/CAOpenGLLayer.h	2025-04-19 01:46:56
+++ /Applications/Xcode_26.0.0-beta.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/QuartzCore.framework/Headers/CAOpenGLLayer.h	2025-06-03 23:36:37
@@ -1,10 +1,12 @@
 /* CoreAnimation - CAOpenGLLayer.h
 
-   Copyright (c) 2006-2022, Apple Inc.
+   Copyright (c) 2006-2025, Apple Inc.
    All rights reserved. */
 
 #ifdef __OBJC__
 
+#if __has_include(<OpenGL/OpenGL.h>)
+
 #import <QuartzCore/CALayer.h>
 #import <CoreVideo/CVBase.h>
 #import <OpenGL/OpenGL.h>
@@ -12,10 +14,12 @@
 NS_HEADER_AUDIT_BEGIN(nullability, sendability)
 
 #ifndef GL_SILENCE_DEPRECATION
-API_DEPRECATED("OpenGL is deprecated", macos(10.5, 10.14))
+API_DEPRECATED("OpenGL is deprecated. (Define GL_SILENCE_DEPRECATION to silence these warnings)",
+    macos(10.5, 10.14), macCatalyst(13.1, 13.1))
 #else
-API_AVAILABLE(macos(10.5))
+API_AVAILABLE(macos(10.5), macCatalyst(13.1))
 #endif
+API_UNAVAILABLE(ios, tvos, watchos, visionos)
 @interface CAOpenGLLayer : CALayer
 {
 @private
@@ -81,16 +85,17 @@
 
 @property (nullable) CGColorSpaceRef colorspace;
 
-
 /* If any rendering context on the screen has this enabled, all content will be
  * clamped to its NSScreen’s maximumExtendedDynamicRangeColorComponentValue
  * rather than 1.0. The default is NO.  */
 
-@property BOOL wantsExtendedDynamicRangeContent;
+@property BOOL wantsExtendedDynamicRangeContent
+  API_AVAILABLE(macos(10.11));
 
-
 @end
 
 NS_HEADER_AUDIT_END(nullability, sendability)
 
-#endif
+#endif /* __has_include(<OpenGL/OpenGL.h>) */
+
+#endif /* __OBJC__ */
diff -ruN /Applications/Xcode_16.4.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/QuartzCore.framework/Headers/CARemoteLayerClient.h /Applications/Xcode_26.0.0-beta.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/QuartzCore.framework/Headers/CARemoteLayerClient.h
--- /Applications/Xcode_16.4.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/QuartzCore.framework/Headers/CARemoteLayerClient.h	2025-04-19 01:46:56
+++ /Applications/Xcode_26.0.0-beta.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/QuartzCore.framework/Headers/CARemoteLayerClient.h	2025-06-03 23:36:37
@@ -1,6 +1,6 @@
 /* CoreAnimation - CARemoteLayerClient.h
 
-   Copyright (c) 2010-2022, Apple Inc.
+   Copyright (c) 2010-2025, Apple Inc.
    All rights reserved. */
 
 #ifdef __OBJC__
@@ -13,7 +13,8 @@
 
 NS_HEADER_AUDIT_BEGIN(nullability, sendability)
 
-API_AVAILABLE(macos(10.7))
+API_AVAILABLE(macos(10.7), macCatalyst(13.1))
+API_UNAVAILABLE(ios, tvos, watchos, visionos)
 @interface CARemoteLayerClient : NSObject
 {
 @private
diff -ruN /Applications/Xcode_16.4.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/QuartzCore.framework/Headers/CARemoteLayerServer.h /Applications/Xcode_26.0.0-beta.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/QuartzCore.framework/Headers/CARemoteLayerServer.h
--- /Applications/Xcode_16.4.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/QuartzCore.framework/Headers/CARemoteLayerServer.h	2025-04-19 01:46:55
+++ /Applications/Xcode_26.0.0-beta.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/QuartzCore.framework/Headers/CARemoteLayerServer.h	2025-06-03 23:36:36
@@ -1,6 +1,6 @@
 /* CoreAnimation - CARemoteLayerServer.h
 
-   Copyright (c) 2010-2022, Apple Inc.
+   Copyright (c) 2010-2025, Apple Inc.
    All rights reserved. */
 
 #ifdef __OBJC__
@@ -11,7 +11,8 @@
 
 NS_HEADER_AUDIT_BEGIN(nullability, sendability)
 
-API_AVAILABLE(macos(10.7))
+API_AVAILABLE(macos(10.7), macCatalyst(13.1))
+API_UNAVAILABLE(ios, tvos, watchos, visionos)
 @interface CARemoteLayerServer : NSObject
 {
 }
diff -ruN /Applications/Xcode_16.4.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/QuartzCore.framework/Headers/CARenderer.h /Applications/Xcode_26.0.0-beta.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/QuartzCore.framework/Headers/CARenderer.h
--- /Applications/Xcode_16.4.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/QuartzCore.framework/Headers/CARenderer.h	2025-04-19 01:46:55
+++ /Applications/Xcode_26.0.0-beta.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/QuartzCore.framework/Headers/CARenderer.h	2025-05-30 00:49:17
@@ -1,9 +1,8 @@
 /* CoreAnimation - CARenderer.h
 
-   Copyright (c) 2007-2022, Apple Inc.
+   Copyright (c) 2007-2025, Apple Inc.
    All rights reserved. */
 
-
 /* This class lets an application manually drive the rendering of a
  * layer tree into an OpenGL rendering context. This is _not_ the
  * best solution for real-time output, use an NSView to host a layer
@@ -30,7 +29,6 @@
  *    from the -render method, the default values will be preserved.
  */
 
-
 #ifdef __OBJC__
 
 #import <QuartzCore/CABase.h>
@@ -49,19 +47,18 @@
   struct CARendererPriv *_priv;
 }
 
-
 /* Create a new renderer object. Its render target is the specified
  * Core OpenGL context. 'dict' is an optional dictionary of parameters.  */
 
 + (CARenderer *)rendererWithCGLContext:(void *)ctx
     options:(nullable NSDictionary *)dict
 #ifndef GL_SILENCE_DEPRECATION
-    API_DEPRECATED("+rendererWithMTLTexture", macos(10.5, 10.14));
+    API_DEPRECATED("OpenGL is deprecated. (Define GL_SILENCE_DEPRECATION to silence these warnings)",
+        macos(10.5, 10.14), macCatalyst(13.1, 13.1))
 #else
-    API_AVAILABLE(macos(10.5));
+    API_AVAILABLE(macos(10.5), macCatalyst(13.1))
 #endif
-
-
+    API_UNAVAILABLE(ios, tvos, watchos, visionos);
 
 /* Create a new renderer object. Its render target is the specified
  * texture. 'dict' is an optional dictionary of parameters.  */
diff -ruN /Applications/Xcode_16.4.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/QuartzCore.framework/Headers/CAReplicatorLayer.h /Applications/Xcode_26.0.0-beta.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/QuartzCore.framework/Headers/CAReplicatorLayer.h
--- /Applications/Xcode_16.4.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/QuartzCore.framework/Headers/CAReplicatorLayer.h	2025-04-19 01:46:55
+++ /Applications/Xcode_26.0.0-beta.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/QuartzCore.framework/Headers/CAReplicatorLayer.h	2025-06-03 23:36:36
@@ -1,6 +1,6 @@
 /* CoreAnimation - CAReplicatorLayer.h
 
-   Copyright (c) 2008-2022, Apple Inc.
+   Copyright (c) 2008-2025, Apple Inc.
    All rights reserved. */
 
 #ifdef __OBJC__
diff -ruN /Applications/Xcode_16.4.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/QuartzCore.framework/Headers/CAScrollLayer.h /Applications/Xcode_26.0.0-beta.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/QuartzCore.framework/Headers/CAScrollLayer.h
--- /Applications/Xcode_16.4.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/QuartzCore.framework/Headers/CAScrollLayer.h	2025-04-19 01:46:56
+++ /Applications/Xcode_26.0.0-beta.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/QuartzCore.framework/Headers/CAScrollLayer.h	2025-06-03 23:36:37
@@ -1,6 +1,6 @@
 /* CoreAnimation - CAScrollLayer.h
 
-   Copyright (c) 2006-2022, Apple Inc.
+   Copyright (c) 2006-2025, Apple Inc.
    All rights reserved. */
 
 #ifdef __OBJC__
diff -ruN /Applications/Xcode_16.4.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/QuartzCore.framework/Headers/CAShapeLayer.h /Applications/Xcode_26.0.0-beta.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/QuartzCore.framework/Headers/CAShapeLayer.h
--- /Applications/Xcode_16.4.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/QuartzCore.framework/Headers/CAShapeLayer.h	2025-04-19 02:38:21
+++ /Applications/Xcode_26.0.0-beta.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/QuartzCore.framework/Headers/CAShapeLayer.h	2025-06-01 23:52:06
@@ -1,6 +1,6 @@
 /* CoreAnimation - CAShapeLayer.h
 
-   Copyright (c) 2008-2022, Apple Inc.
+   Copyright (c) 2008-2025, Apple Inc.
    All rights reserved. */
 
 #ifdef __OBJC__
diff -ruN /Applications/Xcode_16.4.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/QuartzCore.framework/Headers/CATextLayer.h /Applications/Xcode_26.0.0-beta.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/QuartzCore.framework/Headers/CATextLayer.h
--- /Applications/Xcode_16.4.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/QuartzCore.framework/Headers/CATextLayer.h	2025-04-19 01:46:56
+++ /Applications/Xcode_26.0.0-beta.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/QuartzCore.framework/Headers/CATextLayer.h	2025-06-03 23:36:37
@@ -1,6 +1,6 @@
 /* CoreAnimation - CATextLayer.h
 
-   Copyright (c) 2006-2022, Apple Inc.
+   Copyright (c) 2006-2025, Apple Inc.
    All rights reserved. */
 
 #ifdef __OBJC__
@@ -28,17 +28,10 @@
 
 @property(nullable, copy) id string;
 
-
 /* The font to use, currently may be either a CTFontRef (toll-free
- * bridged from NSFont), a CGFontRef, or a string naming the font.
+ * bridged from NSFont or UIFont), a CGFontRef, or a string naming the font.
  * Defaults to the Helvetica font. Only used when the `string' property
  * is not an NSAttributedString. */
-
-
-
-
-
-
 
 @property(nullable) CFTypeRef font;
 
diff -ruN /Applications/Xcode_16.4.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/QuartzCore.framework/Headers/CATiledLayer.h /Applications/Xcode_26.0.0-beta.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/QuartzCore.framework/Headers/CATiledLayer.h
--- /Applications/Xcode_16.4.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/QuartzCore.framework/Headers/CATiledLayer.h	2025-04-19 01:46:55
+++ /Applications/Xcode_26.0.0-beta.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/QuartzCore.framework/Headers/CATiledLayer.h	2025-06-03 23:36:36
@@ -1,6 +1,6 @@
 /* CoreAnimation - CATiledLayer.h
 
-   Copyright (c) 2006-2022, Apple Inc.
+   Copyright (c) 2006-2025, Apple Inc.
    All rights reserved. */
 
 /* This is a subclass of CALayer providing a way to asynchronously
diff -ruN /Applications/Xcode_16.4.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/QuartzCore.framework/Headers/CATransaction.h /Applications/Xcode_26.0.0-beta.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/QuartzCore.framework/Headers/CATransaction.h
--- /Applications/Xcode_16.4.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/QuartzCore.framework/Headers/CATransaction.h	2025-04-19 02:30:41
+++ /Applications/Xcode_26.0.0-beta.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/QuartzCore.framework/Headers/CATransaction.h	2025-06-02 23:01:48
@@ -1,6 +1,6 @@
 /* CoreAnimation - CATransaction.h
 
-   Copyright (c) 2006-2022, Apple Inc.
+   Copyright (c) 2006-2025, Apple Inc.
    All rights reserved. */
 
 #ifdef __OBJC__
diff -ruN /Applications/Xcode_16.4.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/QuartzCore.framework/Headers/CATransform3D.h /Applications/Xcode_26.0.0-beta.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/QuartzCore.framework/Headers/CATransform3D.h
--- /Applications/Xcode_16.4.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/QuartzCore.framework/Headers/CATransform3D.h	2025-04-19 02:30:40
+++ /Applications/Xcode_26.0.0-beta.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/QuartzCore.framework/Headers/CATransform3D.h	2025-05-28 02:13:56
@@ -1,6 +1,6 @@
 /* CoreAnimation - CATransform3D.h
 
-   Copyright (c) 2006-2022, Apple Inc.
+   Copyright (c) 2006-2025, Apple Inc.
    All rights reserved. */
 
 #ifndef CATRANSFORM_H
diff -ruN /Applications/Xcode_16.4.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/QuartzCore.framework/Headers/CATransformLayer.h /Applications/Xcode_26.0.0-beta.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/QuartzCore.framework/Headers/CATransformLayer.h
--- /Applications/Xcode_16.4.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/QuartzCore.framework/Headers/CATransformLayer.h	2025-04-19 01:46:56
+++ /Applications/Xcode_26.0.0-beta.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/QuartzCore.framework/Headers/CATransformLayer.h	2025-06-03 23:36:37
@@ -1,6 +1,6 @@
 /* CoreAnimation - CATransformLayer.h
 
-   Copyright (c) 2006-2022, Apple Inc.
+   Copyright (c) 2006-2025, Apple Inc.
    All rights reserved. */
 
 #ifdef __OBJC__
diff -ruN /Applications/Xcode_16.4.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/QuartzCore.framework/Headers/CAValueFunction.h /Applications/Xcode_26.0.0-beta.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/QuartzCore.framework/Headers/CAValueFunction.h
--- /Applications/Xcode_16.4.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/QuartzCore.framework/Headers/CAValueFunction.h	2025-04-19 01:46:55
+++ /Applications/Xcode_26.0.0-beta.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/QuartzCore.framework/Headers/CAValueFunction.h	2025-06-03 23:36:36
@@ -1,6 +1,6 @@
 /* CoreAnimation - CAValueFunction.h
 
-   Copyright (c) 2008-2022, Apple Inc.
+   Copyright (c) 2008-2025, Apple Inc.
    All rights reserved. */
 
 #ifdef __OBJC__
diff -ruN /Applications/Xcode_16.4.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/QuartzCore.framework/Headers/CoreAnimation.h /Applications/Xcode_26.0.0-beta.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/QuartzCore.framework/Headers/CoreAnimation.h
--- /Applications/Xcode_16.4.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/QuartzCore.framework/Headers/CoreAnimation.h	2025-04-19 01:46:54
+++ /Applications/Xcode_26.0.0-beta.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/QuartzCore.framework/Headers/CoreAnimation.h	2025-06-03 23:36:35
@@ -1,6 +1,6 @@
 /* CoreAnimation - CoreAnimation.h
 
-   Copyright (c) 2006-2022, Apple Inc.
+   Copyright (c) 2006-2025, Apple Inc.
    All rights reserved. */
 
 #ifndef COREANIMATION_H
@@ -14,13 +14,9 @@
 #endif
 
 #import <QuartzCore/CAAnimation.h>
-
 #import <QuartzCore/CAConstraintLayoutManager.h>
-
 #import <QuartzCore/CADisplayLink.h>
-
-
-
+#import <QuartzCore/CAEAGLLayer.h>
 #import <QuartzCore/CAMetalLayer.h>
 #import <QuartzCore/CAMetalDisplayLink.h>
 #import <QuartzCore/CAEmitterCell.h>
@@ -30,13 +26,9 @@
 #import <QuartzCore/CALayer.h>
 #import <QuartzCore/CAMediaTiming.h>
 #import <QuartzCore/CAMediaTimingFunction.h>
-
 #import <QuartzCore/CAOpenGLLayer.h>
-
-
 #import <QuartzCore/CARemoteLayerClient.h>
 #import <QuartzCore/CARemoteLayerServer.h>
-
 #import <QuartzCore/CARenderer.h>
 #import <QuartzCore/CAReplicatorLayer.h>
 #import <QuartzCore/CAScrollLayer.h>
@@ -47,10 +39,6 @@
 #import <QuartzCore/CATransform3D.h>
 #import <QuartzCore/CATransformLayer.h>
 #import <QuartzCore/CAValueFunction.h>
-
-
 #import <QuartzCore/CAEDRMetadata.h>
-
-
 
 #endif /* COREANIMATION_H */
diff -ruN /Applications/Xcode_16.4.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/QuartzCore.framework/Headers/QuartzCore.apinotes /Applications/Xcode_26.0.0-beta.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/QuartzCore.framework/Headers/QuartzCore.apinotes
--- /Applications/Xcode_16.4.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/QuartzCore.framework/Headers/QuartzCore.apinotes	2025-04-19 03:03:26
+++ /Applications/Xcode_26.0.0-beta.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/QuartzCore.framework/Headers/QuartzCore.apinotes	2025-05-30 00:37:11
@@ -109,6 +109,8 @@
       SwiftName: kCAContentsFormatRGBA16Float
     - Name: kCAContentsFormatGray8Uint
       SwiftName: kCAContentsFormatGray8Uint
+    - Name: kCAContentsFormatAutomatic
+      SwiftName: kCAContentsFormatAutomatic
 #
 # CAMediaTimingFillMode
 #
@@ -219,6 +221,8 @@
   SwiftName: RGBA16Float
 - Name: kCAContentsFormatGray8Uint
   SwiftName: gray8Uint
+- Name: kCAContentsFormatAutomatic
+  SwiftName: automatic
 #
 #CAMediaTimingFillMode
 - Name: kCAFillModeForwards
diff -ruN /Applications/Xcode_16.4.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/QuartzCore.framework/Headers/QuartzCore.h /Applications/Xcode_26.0.0-beta.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/QuartzCore.framework/Headers/QuartzCore.h
--- /Applications/Xcode_16.4.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/QuartzCore.framework/Headers/QuartzCore.h	2025-04-19 01:46:54
+++ /Applications/Xcode_26.0.0-beta.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/QuartzCore.framework/Headers/QuartzCore.h	2025-06-03 23:36:35
@@ -1,21 +1,18 @@
 /* QuartzCore.h
 
-   Copyright (c) 2004-2022, Apple Inc.
+   Copyright (c) 2004-2025, Apple Inc.
    All rights reserved. */
 
 #ifndef QUARTZCORE_H
 #define QUARTZCORE_H
 
-
-#if !__has_feature(modules)
+#if __has_include(<QuartzCore/CoreImage.h>) && !__has_feature(modules)
 #include <QuartzCore/CoreImage.h>
 #endif
 
-
-#if !__has_feature(modules)
+#if __has_include(<QuartzCore/CoreVideo.h>) && !__has_feature(modules)
 #include <QuartzCore/CoreVideo.h>
 #endif
-
 
 #include <QuartzCore/CoreAnimation.h>
 

```