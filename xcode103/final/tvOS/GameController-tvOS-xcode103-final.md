#GameController.framework

``` diff
diff -ruN /tmp/33810-18733/GameController.framework/Headers/GCController.h /Applications/Xcode103.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameController.framework/Headers/GCController.h
--- /tmp/33810-18733/GameController.framework/Headers/GCController.h	2019-07-22 14:17:15.000000000 -0500
+++ /Applications/Xcode103.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameController.framework/Headers/GCController.h	2019-07-08 19:12:06.000000000 -0500
@@ -180,7 +180,7 @@
  @see gamepad
  @see extendedGamepad
  */
-@property (nonatomic, retain, readonly, nullable) GCMotion *motion API_AVAILABLE(macos(10.10), ios(8.0));
+@property (nonatomic, retain, readonly, nullable) GCMotion *motion NS_AVAILABLE(10_10, 8_0);
 
 /**
  Get a list of controllers currently attached to the system.
diff -ruN /tmp/33810-18733/GameController.framework/Headers/GCControllerButtonInput.h /Applications/Xcode103.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameController.framework/Headers/GCControllerButtonInput.h
--- /tmp/33810-18733/GameController.framework/Headers/GCControllerButtonInput.h	2019-07-22 14:17:15.000000000 -0500
+++ /Applications/Xcode103.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameController.framework/Headers/GCControllerButtonInput.h	2019-07-08 19:11:35.000000000 -0500
@@ -29,7 +29,7 @@
  will get called less often than the valueChangedHandler with the additional feature of the pressed state
  being different to the last time it was called.
  */
-@property (nonatomic, copy, nullable) GCControllerButtonValueChangedHandler pressedChangedHandler API_AVAILABLE(macos(10.10), ios(8.0));
+@property (nonatomic, copy, nullable) GCControllerButtonValueChangedHandler pressedChangedHandler NS_AVAILABLE(10_10, 8_0);
 
 /**
  A normalized value for the input. Between 0 and 1 for button inputs. Values are saturated and thus never exceed the range of [0, 1].

```