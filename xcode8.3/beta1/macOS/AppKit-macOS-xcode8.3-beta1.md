#AppKit.framework

``` diff
diff -ruN /Applications/Xcode82.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSApplication.h /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSApplication.h
--- /Applications/Xcode82.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSApplication.h	2016-11-28 23:51:03.000000000 -0500
+++ /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSApplication.h	2017-01-16 21:25:27.000000000 -0500
@@ -62,6 +62,7 @@
 #define NSAppKitVersionNumber10_11_3 1404.34
 #define NSAppKitVersionNumber10_12 1504
 #define NSAppKitVersionNumber10_12_1 1504.60
+#define NSAppKitVersionNumber10_12_2 1504.76
 
 
 /* Modes passed to NSRunLoop */
diff -ruN /Applications/Xcode82.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSRulerView.h /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSRulerView.h
--- /Applications/Xcode82.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSRulerView.h	2016-10-10 22:25:11.000000000 -0400
+++ /Applications/Xcode83-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.12.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSRulerView.h	2017-01-16 21:25:32.000000000 -0500
@@ -19,8 +19,7 @@
 };
 
 @interface NSRulerView : NSView {
-  /*All instance variables are private*/
-  @private
+@private
     NSScrollView *_scrollView;
     NSRulerOrientation _orientation;
 
@@ -61,7 +60,7 @@
 
 /**************************** Basic setup ****************************/
 
-@property (nullable, assign) NSScrollView *scrollView;
+@property (nullable, weak) NSScrollView *scrollView;
     // A ruler uses its scrollView to finds it's document view to see whether it should be flipped.  The set method is generally called only by the scroll view itself.  You should not have to set this.
 
 @property NSRulerOrientation orientation;
@@ -95,7 +94,7 @@
 
 /**************************** Client view setup ****************************/
 
-@property (nullable, assign) NSView *clientView;
+@property (nullable, weak) NSView *clientView;
 
 - (void)addMarker:(NSRulerMarker *)marker;
 - (void)removeMarker:(NSRulerMarker *)marker;

```