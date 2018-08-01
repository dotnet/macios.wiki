#CoreGraphics.framework
https://github.com/xamarin/xamarin-macios/pull/4198

``` diff
diff -ruN /Applications/Xcode10-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreGraphics.framework/Headers/CGColorSpace.h /Applications/Xcode10-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreGraphics.framework/Headers/CGColorSpace.h
--- /Applications/Xcode10-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreGraphics.framework/Headers/CGColorSpace.h	2018-07-12 00:47:06.000000000 -0400
+++ /Applications/Xcode10-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreGraphics.framework/Headers/CGColorSpace.h	2018-07-27 12:35:11.000000000 -0400
@@ -36,7 +36,8 @@
     kCGColorSpaceModelLab,
     kCGColorSpaceModelDeviceN,
     kCGColorSpaceModelIndexed,
-    kCGColorSpaceModelPattern
+    kCGColorSpaceModelPattern,
+    kCGColorSpaceModelXYZ
 };
 
 CF_ASSUME_NONNULL_BEGIN
diff -ruN /Applications/Xcode10-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreGraphics.framework/Headers/CGDirectDisplayMetal.h /Applications/Xcode10-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreGraphics.framework/Headers/CGDirectDisplayMetal.h
--- /Applications/Xcode10-beta4.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreGraphics.framework/Headers/CGDirectDisplayMetal.h	2018-07-08 02:05:34.000000000 -0400
+++ /Applications/Xcode10-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreGraphics.framework/Headers/CGDirectDisplayMetal.h	2018-07-23 21:43:40.000000000 -0400
@@ -12,10 +12,18 @@
 
 @protocol MTLDevice;
 
+#ifndef NS_RETURNS_RETAINED
+# if __has_feature(attribute_ns_returns_retained)
+#  define NS_RETURNS_RETAINED __attribute__((ns_returns_retained))
+# else
+#  define NS_RETURNS_RETAINED
+# endif
+#endif
+
 /* Return the Metal device for the GPU currently being used to drive a given display */
 /* Note: On systems with automatic graphics switching enabled, this value can change at
    almost any time. */
-CG_EXTERN id<MTLDevice> __nullable CGDirectDisplayCopyCurrentMetalDevice(CGDirectDisplayID display) CF_RETURNS_RETAINED CG_AVAILABLE_STARTING(10.11);
+CG_EXTERN id<MTLDevice> __nullable CGDirectDisplayCopyCurrentMetalDevice(CGDirectDisplayID display) NS_RETURNS_RETAINED CG_AVAILABLE_STARTING(10.11);
 
 #endif /* __OBJC__ */
 

```