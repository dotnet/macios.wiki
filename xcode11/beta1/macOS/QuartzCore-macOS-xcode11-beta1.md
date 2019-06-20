# QuartzCore.framework
## Sebastien

``` diff
diff -ruN /tmp/70810-24984/QuartzCore.framework/Headers/CADisplayLink.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/QuartzCore.framework/Headers/CADisplayLink.h
--- /tmp/70810-24984/QuartzCore.framework/Headers/CADisplayLink.h	1969-12-31 16:00:00.000000000 -0800
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/QuartzCore.framework/Headers/CADisplayLink.h	2019-05-24 20:27:14.000000000 -0700
@@ -0,0 +1,85 @@
+/* CoreAnimation - CADisplayLink.h
+
+   Copyright (c) 2009-2018, Apple Inc.
+   All rights reserved. */
+
+#import <QuartzCore/CABase.h>
+#import <Foundation/NSObject.h>
+
+@class NSString, NSRunLoop;
+
+NS_ASSUME_NONNULL_BEGIN
+
+/** Class representing a timer bound to the display vsync. **/
+
+API_AVAILABLE(ios(3.1), watchos(2.0), tvos(9.0)) API_UNAVAILABLE(macos)
+@interface CADisplayLink : NSObject
+{
+@private
+  void *_impl;
+}
+
+/* Create a new display link object for the main display. It will
+ * invoke the method called 'sel' on 'target', the method has the
+ * signature '(void)selector:(CADisplayLink *)sender'. */
+
++ (CADisplayLink *)displayLinkWithTarget:(id)target selector:(SEL)sel;
+
+/* Adds the receiver to the given run-loop and mode. Unless paused, it
+ * will fire every vsync until removed. Each object may only be added
+ * to a single run-loop, but it may be added in multiple modes at once.
+ * While added to a run-loop it will implicitly be retained. */
+
+- (void)addToRunLoop:(NSRunLoop *)runloop forMode:(NSRunLoopMode)mode;
+
+/* Removes the receiver from the given mode of the runloop. This will
+ * implicitly release it when removed from the last mode it has been
+ * registered for. */
+
+- (void)removeFromRunLoop:(NSRunLoop *)runloop forMode:(NSRunLoopMode)mode;
+
+/* Removes the object from all runloop modes (releasing the receiver if
+ * it has been implicitly retained) and releases the 'target' object. */
+
+- (void)invalidate;
+
+/* The current time, and duration of the display frame associated with
+ * the most recent target invocation. Time is represented using the
+ * normal Core Animation conventions, i.e. Mach host time converted to
+ * seconds. */
+
+@property(readonly, nonatomic) CFTimeInterval timestamp;
+@property(readonly, nonatomic) CFTimeInterval duration;
+
+/* The next timestamp that the client should target their render for. */
+
+@property(readonly, nonatomic) CFTimeInterval targetTimestamp
+    API_AVAILABLE(ios(10.0), watchos(3.0), tvos(10.0));
+
+/* When true the object is prevented from firing. Initial state is
+ * false. */
+
+@property(getter=isPaused, nonatomic) BOOL paused;
+
+/* Defines how many display frames must pass between each time the
+ * display link fires. Default value is one, which means the display
+ * link will fire for every display frame. Setting the interval to two
+ * will cause the display link to fire every other display frame, and
+ * so on. The behavior when using values less than one is undefined.
+ * DEPRECATED - use preferredFramesPerSecond. */
+
+@property(nonatomic) NSInteger frameInterval
+  API_DEPRECATED("preferredFramesPerSecond", ios(3.1, 10.0), 
+                 watchos(2.0, 3.0), tvos(9.0, 10.0));
+
+/* Defines the desired callback rate in frames-per-second for this display
+ * link. If set to zero, the default value, the display link will fire at the
+ * native cadence of the display hardware. The display link will make a
+ * best-effort attempt at issuing callbacks at the requested rate. */
+
+@property(nonatomic) NSInteger preferredFramesPerSecond
+    API_AVAILABLE(ios(10.0), watchos(3.0), tvos(10.0));
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /tmp/70810-24984/QuartzCore.framework/Headers/CAGradientLayer.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/QuartzCore.framework/Headers/CAGradientLayer.h
--- /tmp/70810-24984/QuartzCore.framework/Headers/CAGradientLayer.h	2019-06-05 16:45:16.000000000 -0700
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/QuartzCore.framework/Headers/CAGradientLayer.h	2019-05-24 20:27:13.000000000 -0700
@@ -500,6 +501,18 @@
 @property CACornerMask maskedCorners
   API_AVAILABLE(macos(10.13), ios(11.0), watchos(4.0), tvos(11.0));
 
+/* Defines the curve used for rendering the rounded corners of the layer.
+ * Defaults to 'kCACornerCurveCircular'. */
+
+@property(copy) CALayerCornerCurve cornerCurve
+  API_AVAILABLE(macos(10.15), ios(13.0), watchos(6.0), tvos(13.0));
+
+/* Expansion scale factor applied to the rounded corner bounding box size
+ * when specific corner curve is used. */
+
++ (CGFloat)cornerCurveExpansionFactor:(CALayerCornerCurve)curve
+  API_AVAILABLE(macos(10.15), ios(13.0), watchos(6.0), tvos(13.0));
+
 /* The width of the layer's border, inset from the layer bounds. The
  * border is composited above the layer's content and sublayers and
  * includes the effects of the `cornerRadius' property. Defaults to
@@ -929,6 +942,13 @@
 CA_EXTERN CALayerContentsFilter const kCAFilterTrilinear
     API_AVAILABLE(macos(10.6), ios(3.0), watchos(2.0), tvos(9.0));
 
+/** Corner curve names. **/
+
+CA_EXTERN CALayerCornerCurve const kCACornerCurveCircular
+    API_AVAILABLE(macos(10.15), ios(13.0), watchos(6.0), tvos(13.0));
+CA_EXTERN CALayerCornerCurve const kCACornerCurveContinuous
+    API_AVAILABLE(macos(10.15), ios(13.0), watchos(6.0), tvos(13.0));
+
 /** Layer event names. **/
 
 CA_EXTERN NSString * const kCAOnOrderIn
diff -ruN /tmp/70810-24984/QuartzCore.framework/Headers/CAMetalLayer.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/QuartzCore.framework/Headers/CAMetalLayer.h
--- /tmp/70810-24984/QuartzCore.framework/Headers/CAMetalLayer.h	2019-06-05 16:45:16.000000000 -0700
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/QuartzCore.framework/Headers/CAMetalLayer.h	2019-05-24 20:27:14.000000000 -0700
@@ -49,11 +49,16 @@
 
 /* This property determines which MTLDevice the MTLTexture objects for
  * the drawables will be created from.
- * On iOS this defaults to the device returned by MTLCreateSystemDefaultDevice().
- * On MacOS this defaults to nil and must be set explicitly before asking for
+ * On iOS this defaults to MTLCreateSystemDefaultDevice().
+ * On macOS this defaults to nil and must be set explicitly before asking for
  * the first drawable. */
 
-@property(nullable, retain) id <MTLDevice> device;
+@property(nullable, retain) id<MTLDevice> device;
+
+/* This property returns the preferred MTLDevice for this CAMetalLayer. */
+
+@property(nullable, readonly) id<MTLDevice> preferredDevice
+  API_AVAILABLE(macos(10.15), ios(13.0), watchos(6.0), tvos(13.0));
 
 /* This property controls the pixel format of the MTLTexture objects.
  * The two supported values are MTLPixelFormatBGRA8Unorm and
@@ -77,19 +82,21 @@
 
 @property CGSize drawableSize;
 
-/* Get the swap queue's next available drawable. Always blocks until a drawable is available.
- * Can return nil under the following conditions:
+/* Get the swap queue's next available drawable. Always blocks until a drawable
+ * is available. Can return nil under the following conditions:
  *     1) The layer has an invalid combination of drawable properties.
- *     2) All drawables in the swap queue are in-use and the 1 second timeout has elapsed.
- *        (except when `allowsNextDrawableTimeout' is set to NO)
+ *     2) All drawables in the swap queue are in-use and the 1 second timeout
+ *        has elapsed. (except when `allowsNextDrawableTimeout' is set to NO)
  *     3) Process is out of memory. */
 
-- (nullable id <CAMetalDrawable>)nextDrawable;
+- (nullable id<CAMetalDrawable>)nextDrawable;
 
-/* Controls the number maximum number of drawables in the swap queue. The default value is 3.
- * Values set outside of range [2, 3] are ignored and an exception will be thrown. */
+/* Controls the number maximum number of drawables in the swap queue. The
+ * default value is 3. Values set outside of range [2, 3] are ignored and an
+ * exception will be thrown. */
 
-@property NSUInteger maximumDrawableCount API_AVAILABLE(macos(10.13.2), ios(11.2), watchos(4.2), tvos(11.2));
+@property NSUInteger maximumDrawableCount
+  API_AVAILABLE(macos(10.13.2), ios(11.2), watchos(4.2), tvos(11.2));
 
 /* When false (the default value) changes to the layer's render buffer
  * appear on-screen asynchronously to normal layer updates. When true,
diff -ruN /tmp/70810-24984/QuartzCore.framework/Headers/CARenderer.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/QuartzCore.framework/Headers/CARenderer.h
--- /tmp/70810-24984/QuartzCore.framework/Headers/CARenderer.h	2019-06-05 16:45:16.000000000 -0700
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/QuartzCore.framework/Headers/CARenderer.h	2019-05-24 20:27:13.000000000 -0700
@@ -38,7 +38,7 @@
 
 NS_ASSUME_NONNULL_BEGIN
 
-API_AVAILABLE(macos(10.5), ios(2.0), watchos(2.0), tvos(9.0))
+API_AVAILABLE(macos(10.5)) API_UNAVAILABLE(ios, watchos, tvos)
 @interface CARenderer : NSObject
 {
 @private
@@ -61,7 +61,7 @@
 
 + (CARenderer *)rendererWithMTLTexture:(id<MTLTexture>)tex
     options:(nullable NSDictionary *)dict
-    API_AVAILABLE(macos(10.13), ios(11.0), watchos(4.0), tvos(11.0));
+    API_AVAILABLE(macos(10.13)) API_UNAVAILABLE(ios, watchos, tvos);
 
 /* The root layer associated with the renderer. */
 
@@ -112,13 +112,18 @@
 /* The CGColorSpaceRef object defining the output color space. */
 
 CA_EXTERN NSString * const kCARendererColorSpace
-    API_AVAILABLE(macos(10.6), ios(2.0), watchos(2.0), tvos(9.0));
+    API_AVAILABLE(macos(10.6)) API_UNAVAILABLE(ios, watchos, tvos);
 
 /* The Metal Command Queue object against which to submit work.
- * The client can issue blits and other synchronization operations
- * to this queue after rendering if necessary. */
+ *
+ * If the client provides a queue, then we will only commit our
+ * command buffer and let the client handle it's own synchronization
+ * and/or resource synchronization blits.
+ *
+ * If none is provided, then we will use an internal queue which
+ * automatically commits and waitUntilScheduled. */
 
 CA_EXTERN NSString * const kCARendererMetalCommandQueue
-    API_AVAILABLE(macos(10.14), ios(12.0), watchos(5.0), tvos(12.0));
+    API_AVAILABLE(macos(10.14)) API_UNAVAILABLE(ios, watchos, tvos);
 
 NS_ASSUME_NONNULL_END
diff -ruN /tmp/70810-24984/QuartzCore.framework/Headers/CoreAnimation.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/QuartzCore.framework/Headers/CoreAnimation.h
--- /tmp/70810-24984/QuartzCore.framework/Headers/CoreAnimation.h	2019-06-05 16:45:16.000000000 -0700
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/QuartzCore.framework/Headers/CoreAnimation.h	2019-05-24 20:27:14.000000000 -0700
@@ -13,6 +13,7 @@
 #import <Foundation/Foundation.h>
 #import <QuartzCore/CAAnimation.h>
 #import <QuartzCore/CAConstraintLayoutManager.h>
+#import <QuartzCore/CADisplayLink.h>
 #import <QuartzCore/CAMetalLayer.h>
 #import <QuartzCore/CAEmitterCell.h>
 #import <QuartzCore/CAEmitterLayer.h>
diff -ruN /tmp/70810-24984/QuartzCore.framework/Headers/QuartzCore.apinotes /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/QuartzCore.framework/Headers/QuartzCore.apinotes
--- /tmp/70810-24984/QuartzCore.framework/Headers/QuartzCore.apinotes	2019-03-01 17:20:03.000000000 -0800
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/QuartzCore.framework/Headers/QuartzCore.apinotes	2019-05-24 20:20:06.000000000 -0700
@@ -281,3 +281,9 @@
   SwiftName: round
 - Name: kCALineCapSquare
   SwiftName: square
+#
+#CALayerCornerCurve
+- Name: kCACornerCurveCircular
+  SwiftName: circular
+- Name: kCACornerCurveContinuous
+  SwiftName: continuous

```