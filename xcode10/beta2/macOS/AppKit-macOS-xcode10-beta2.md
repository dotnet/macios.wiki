#AppKit.framework
https://github.com/xamarin/xamarin-macios/pull/4326
``` diff
diff -ruN /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSBezierPath.h /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSBezierPath.h
--- /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSBezierPath.h	2018-05-28 21:39:29.000000000 -0400
+++ /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSBezierPath.h	2018-06-14 00:37:57.000000000 -0400
@@ -37,7 +37,7 @@
     NSBezierPathElementClosePath
 };
 
-@interface NSBezierPath : NSObject <NSCopying, NSCoding>
+@interface NSBezierPath : NSObject <NSCopying, NSSecureCoding>
 {
     @private
     NSInteger _elementCount APPKIT_IVAR;
diff -ruN /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSGradient.h /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSGradient.h
--- /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSGradient.h	2018-05-28 21:39:30.000000000 -0400
+++ /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSGradient.h	2018-06-14 00:37:58.000000000 -0400
@@ -48,7 +48,7 @@
 */
 
 NS_CLASS_AVAILABLE(10_5, NA)
-@interface NSGradient : NSObject <NSCopying, NSCoding> {
+@interface NSGradient : NSObject <NSCopying, NSSecureCoding> {
 @private
     NSArray *_colorArray APPKIT_IVAR;
     NSColorSpace *_colorSpace APPKIT_IVAR;
diff -ruN /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSOpenGL.h /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSOpenGL.h
--- /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSOpenGL.h	2018-05-28 21:39:30.000000000 -0400
+++ /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSOpenGL.h	2018-06-14 00:37:58.000000000 -0400
@@ -14,14 +14,14 @@
 @class NSData, NSView, NSScreen;
 
 /* Option names for NSOpenGLSetOption() and NSOpenGLGetOption() */
-typedef enum {
+typedef NS_ENUM(uint32_t, NSOpenGLGlobalOption) {
 	NSOpenGLGOFormatCacheSize  = 501,	/* Set the size of the pixel format cache        */
 	NSOpenGLGOClearFormatCache = 502,	/* Reset the pixel format cache if true          */
 	NSOpenGLGORetainRenderers  = 503,	/* Whether to retain loaded renderers in memory  */
 	NSOpenGLGOUseBuildCache    = 506,	/* Enable the function compilation block cache.  Off by default.  Must be enabled at startup. */
 
 	NSOpenGLGOResetLibrary NS_ENUM_DEPRECATED_MAC(10_0, 10_4) = 504
-} NSOpenGLGlobalOption;
+};
 
 
 /*
diff -ruN /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSShadow.h /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSShadow.h
--- /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSShadow.h	2018-05-28 21:39:31.000000000 -0400
+++ /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSShadow.h	2018-06-14 00:37:59.000000000 -0400
@@ -15,7 +15,7 @@
 
 @class NSColor;
 
-@interface NSShadow : NSObject <NSCopying, NSCoding> {
+@interface NSShadow : NSObject <NSCopying, NSSecureCoding> {
     /*All instance variables are private*/
     NSUInteger _shadowFlags APPKIT_IVAR;
     NSSize _shadowOffset APPKIT_IVAR;
```
