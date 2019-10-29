#CoreGraphics.framework

https://github.com/xamarin/xamarin-macios/pull/7327

``` diff
diff -ruN /Applications/Xcode112-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreGraphics.framework/Headers/CGEventTypes.h /Applications/Xcode112-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreGraphics.framework/Headers/CGEventTypes.h
--- /Applications/Xcode112-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreGraphics.framework/Headers/CGEventTypes.h	2019-08-18 20:56:46.000000000 -0400
+++ /Applications/Xcode112-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreGraphics.framework/Headers/CGEventTypes.h	2019-10-07 19:47:59.000000000 -0400
@@ -374,7 +374,11 @@
   
   /* Added in 10.5; made public in 10.7 */
   kCGMouseEventWindowUnderMousePointer = 91,
-  kCGMouseEventWindowUnderMousePointerThatCanHandleThisEvent = 92
+  kCGMouseEventWindowUnderMousePointerThatCanHandleThisEvent = 92,
+
+  /* Unaccelerated pointer movement */
+  kCGEventUnacceleratedPointerMovementX = 170,
+  kCGEventUnacceleratedPointerMovementY = 171
 };
 
 /* Constants used with the `kCGMouseEventSubtype' event field. */

```
