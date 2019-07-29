#GameController.framework

``` diff
diff -ruN /tmp/16603-10181/GameController.framework/Headers/GCController.h /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/GameController.framework/Headers/GCController.h
--- /tmp/16603-10181/GameController.framework/Headers/GCController.h	2019-07-29 14:47:04.000000000 -0400
+++ /Applications/Xcode11-beta5.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/GameController.framework/Headers/GCController.h	2019-07-25 17:44:19.000000000 -0400
@@ -132,7 +132,7 @@
  This can be set both for the application to keep track of controllers and as a signal to make a controller display a player
  index on a set of LEDs or some other mechanism.
  
- A controller is not guranteed to have a visual display of the playerIndex, playerIndex does not persist for a controller
+ A controller is not guaranteed to have a visual display of the playerIndex, playerIndex does not persist for a controller
  with regards to a system.
  
  Negative values less than GCControllerPlayerIndexUnset will just map back to GCControllerPlayerIndexUnset when read back.

```