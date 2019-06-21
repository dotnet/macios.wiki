# QuartzCore.framework
https://github.com/xamarin/xamarin-macios/pull/6397

``` diff
diff -ruN /tmp/68177-12107/QuartzCore.framework/Headers/CADisplayLink.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/QuartzCore.framework/Headers/CADisplayLink.h
--- /tmp/68177-12107/QuartzCore.framework/Headers/CADisplayLink.h	2019-06-05 16:44:46.000000000 -0700
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/QuartzCore.framework/Headers/CADisplayLink.h	2019-06-01 13:42:18.000000000 -0700
@@ -12,7 +12,7 @@
 
 /** Class representing a timer bound to the display vsync. **/
 
-API_AVAILABLE(macos(10.14), ios(3.1), watchos(2.0), tvos(9.0))
+API_AVAILABLE(ios(3.1), watchos(2.0), tvos(9.0)) API_UNAVAILABLE(macos)
 @interface CADisplayLink : NSObject
 {
 @private
@@ -54,7 +54,7 @@
 /* The next timestamp that the client should target their render for. */
 
 @property(readonly, nonatomic) CFTimeInterval targetTimestamp
-    API_AVAILABLE(macos(10.14), ios(10.0), watchos(3.0), tvos(10.0));
+    API_AVAILABLE(ios(10.0), watchos(3.0), tvos(10.0));
 
 /* When true the object is prevented from firing. Initial state is
  * false. */
diff -ruN /tmp/68177-12107/QuartzCore.framework/Headers/CALayer.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/QuartzCore.framework/Headers/CALayer.h
--- /tmp/68177-12107/QuartzCore.framework/Headers/CALayer.h	2019-06-05 16:44:46.000000000 -0700
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/QuartzCore.framework/Headers/CALayer.h	2019-06-01 13:39:49.000000000 -0700
@@ -484,6 +485,18 @@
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
@@ -867,6 +880,13 @@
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
diff -ruN /tmp/68177-12107/QuartzCore.framework/Headers/CAMetalLayer.h /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/QuartzCore.framework/Headers/CAMetalLayer.h
--- /tmp/68177-12107/QuartzCore.framework/Headers/CAMetalLayer.h	2019-06-05 16:44:46.000000000 -0700
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/QuartzCore.framework/Headers/CAMetalLayer.h	2019-06-01 22:38:00.000000000 -0700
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
@@ -98,14 +105,21 @@
 
 @property BOOL presentsWithTransaction;
 
+/* The colorspace of the rendered frames. If nil, no colormatching occurs.
+ * If non-nil, the rendered content will be colormatched to the colorspace of
+ * the context containing this layer (typically the display's colorspace). */
+
+@property (nullable) CGColorSpaceRef colorspace;
 
diff -ruN /tmp/68177-12107/QuartzCore.framework/Headers/QuartzCore.apinotes /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/QuartzCore.framework/Headers/QuartzCore.apinotes
--- /tmp/68177-12107/QuartzCore.framework/Headers/QuartzCore.apinotes	2019-03-01 17:20:03.000000000 -0800
+++ /Applications/Xcode11-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/QuartzCore.framework/Headers/QuartzCore.apinotes	2019-05-24 20:20:06.000000000 -0700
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