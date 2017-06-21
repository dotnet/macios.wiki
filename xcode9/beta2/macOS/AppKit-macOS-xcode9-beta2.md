#AppKit.framework

## Chris

``` diff

diff -ruN /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSWindowController.h /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSWindowController.h
--- /Applications/Xcode9-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSWindowController.h	2017-05-25 22:46:18.000000000 -0400
+++ /Applications/Xcode9-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AppKit.framework/Headers/NSWindowController.h	2017-06-15 22:25:10.000000000 -0400
@@ -15,7 +15,7 @@
 
 @class NSArray, NSDocument, NSStoryboard, NSViewController, NSWindow;
 
-@interface NSWindowController : NSResponder <NSCoding, NSSeguePerforming> {
+@interface NSWindowController : NSResponder <NSSeguePerforming> {
 @private
     NSWindow *_window;
     NSNibName _windowNibName;

```
