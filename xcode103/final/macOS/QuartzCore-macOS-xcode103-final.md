#QuartzCore.framework

``` diff
diff -ruN /tmp/28951-8561/QuartzCore.framework/Headers/CAMetalLayer.h /Applications/Xcode103.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/QuartzCore.framework/Headers/CAMetalLayer.h
--- /tmp/28951-8561/QuartzCore.framework/Headers/CAMetalLayer.h	2019-07-22 14:16:40.000000000 -0500
+++ /Applications/Xcode103.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/QuartzCore.framework/Headers/CAMetalLayer.h	2019-06-23 23:53:25.000000000 -0500
@@ -110,6 +110,7 @@
 
 @property BOOL wantsExtendedDynamicRangeContent;
 
+
 /* This property controls if this layer and its drawables will be synchronized
  * to the display's Vsync. The default value is YES. */
 

```