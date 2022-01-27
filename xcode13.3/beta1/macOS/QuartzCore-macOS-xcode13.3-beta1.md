#QuartzCore.framework

``` diff
diff -ruN /Applications/Xcode_13.2.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/QuartzCore.framework/Headers/CALayer.h /Applications/Xcode_13.3.0-beta.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/QuartzCore.framework/Headers/CALayer.h
--- /Applications/Xcode_13.2.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/QuartzCore.framework/Headers/CALayer.h	2021-11-19 17:03:42.000000000 -0500
+++ /Applications/Xcode_13.3.0-beta.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/QuartzCore.framework/Headers/CALayer.h	2022-01-25 12:56:38.000000000 -0500
@@ -313,9 +313,9 @@
 
 /** Layer content properties and methods. **/
 
-/* An object providing the contents of the layer, typically a CGImageRef,
- * but may be something else. (For example, NSImage objects are
- * supported on Mac OS X 10.6 and later.) Default value is nil.
+/* An object providing the contents of the layer, typically a CGImageRef
+ * or an IOSurfaceRef, but may be something else. (For example, NSImage
+ * objects are supported on Mac OS X 10.6 and later.) Default value is nil.
  * Animatable. */
 
 @property(nullable, strong) id contents;

```