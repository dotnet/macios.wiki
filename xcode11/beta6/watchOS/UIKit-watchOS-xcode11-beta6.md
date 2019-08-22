#UIKit.framework
https://github.com/xamarin/xamarin-macios/pull/6807

``` diff
diff -ruN /tmp/2602-1793/UIKit.framework/Headers/UIKitCore.h /Applications/Xcode11-beta6.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIKitCore.h
--- /tmp/2602-1793/UIKit.framework/Headers/UIKitCore.h	2019-08-19 19:27:56.000000000 -0400
+++ /Applications/Xcode11-beta6.app/Contents/Developer/Platforms/WatchOS.platform/Developer/SDKs/WatchOS.sdk/System/Library/Frameworks/UIKit.framework/Headers/UIKitCore.h	2019-08-06 20:59:27.000000000 -0400
@@ -450,6 +450,7 @@
 
 #if __has_include(<UIKit/UIContextMenuInteraction.h>)
 #import <UIKit/UIContextMenuInteraction.h>
+#import <UIKit/UIContextMenuConfiguration.h>
 #endif
 
 #if __has_include(<UIKit/UITextFormattingCoordinator.h>)

```