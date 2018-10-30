#UIKit.framework

``` diff
diff -ruN /Applications/Xcode101-beta3.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIKitCore.h /Applications/Xcode101.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIKitCore.h
--- /Applications/Xcode101-beta3.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIKitCore.h	2018-10-11 09:33:29.000000000 -0400
+++ /Applications/Xcode101.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIKitCore.h	2018-10-16 01:39:21.000000000 -0400
@@ -369,3 +369,6 @@
 #import <UIKit/UIFocusMovementHint.h>
 #endif
 
+#if __has_include(<UIKit/UIPencilInteraction.h>)
+    #import <UIKit/UIPencilInteraction.h>
+#endif

```