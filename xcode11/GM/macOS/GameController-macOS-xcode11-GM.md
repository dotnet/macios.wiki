#GameController.framework

``` diff
diff -ruN /tmp/4000-14591/GameController.framework/Headers/GCController.h /Applications/Xcode11-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/GameController.framework/Headers/GCController.h
--- /tmp/4000-14591/GameController.framework/Headers/GCController.h	2019-09-10 16:32:20.000000000 -0400
+++ /Applications/Xcode11-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/GameController.framework/Headers/GCController.h	2019-08-13 03:23:45.000000000 -0400
@@ -242,7 +242,6 @@
  */
 + (GCController *) controllerWithExtendedGamepad API_AVAILABLE(macos(10.15), ios(13.0), tvos(13.0));
 
-
 @end
 
 NS_ASSUME_NONNULL_END
diff -ruN /tmp/4000-14591/GameController.framework/Headers/GameController.h /Applications/Xcode11-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/GameController.framework/Headers/GameController.h
--- /tmp/4000-14591/GameController.framework/Headers/GameController.h	2019-09-10 16:32:20.000000000 -0400
+++ /Applications/Xcode11-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/GameController.framework/Headers/GameController.h	2019-08-19 21:29:59.000000000 -0400
@@ -31,6 +31,5 @@
 #import <GameController/GCMicroGamepad.h>
 #import <GameController/GCMicroGamepadSnapshot.h>
 
-
 #import <GameController/GCController.h>
 #import <GameController/GCEventViewController.h>

```