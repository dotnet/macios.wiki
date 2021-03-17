# GameController.framework
https://github.com/xamarin/xamarin-macios/pull/10893

``` diff
diff -ruN /Applications/Xcode_12.4.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameController.framework/Headers/GCControllerButtonInput.h /Applications/Xcode_12.5.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameController.framework/Headers/GCControllerButtonInput.h
--- /Applications/Xcode_12.4.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameController.framework/Headers/GCControllerButtonInput.h	2020-11-30 01:04:40.000000000 -0500
+++ /Applications/Xcode_12.5.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameController.framework/Headers/GCControllerButtonInput.h	2021-01-28 15:30:47.000000000 -0500
@@ -6,7 +6,7 @@
 //
 
 
-#import <GameController/GameController.h>
+#import <GameController/GCControllerElement.h>
 #import <Foundation/Foundation.h>
 
 NS_ASSUME_NONNULL_BEGIN
diff -ruN /Applications/Xcode_12.4.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameController.framework/Headers/GCControllerTouchpad.h /Applications/Xcode_12.5.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameController.framework/Headers/GCControllerTouchpad.h
--- /Applications/Xcode_12.4.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameController.framework/Headers/GCControllerTouchpad.h	2020-11-30 01:04:40.000000000 -0500
+++ /Applications/Xcode_12.5.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameController.framework/Headers/GCControllerTouchpad.h	2021-01-28 15:30:48.000000000 -0500
@@ -5,10 +5,10 @@
 //  Copyright © 2019 Apple Inc. All rights reserved.
 //
 
-#import <GameController/GameController.h>
+#import <GameController/GCControllerElement.h>
 
 @class GCControllerDirectionPad;
-#import <Foundation/Foundation.h>
+@class GCControllerButtonInput;
 
 NS_ASSUME_NONNULL_BEGIN
 
diff -ruN /Applications/Xcode_12.4.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameController.framework/Headers/GCDirectionalGamepad.h /Applications/Xcode_12.5.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameController.framework/Headers/GCDirectionalGamepad.h
--- /Applications/Xcode_12.4.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameController.framework/Headers/GCDirectionalGamepad.h	2020-11-30 01:04:40.000000000 -0500
+++ /Applications/Xcode_12.5.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameController.framework/Headers/GCDirectionalGamepad.h	2021-01-28 15:30:48.000000000 -0500
@@ -18,9 +18,10 @@
     - The gamepad does not support motion, meaning
         - -[GCController motion] is always nil
         - -[GCDirectionalGamepad allowsRotation] is always NO
-    - The gamepad has a digital dpad, meaning
-        - -[GCDirectionalGamepad dpad].analog is always NO
-        - -[GCDirectionalGamepad reportsAbsoluteDpadValues] is always YES
+ 
+ Additionally, the gamepad may have a digital or analog dpad.
+        - -[GCDirectionalGamepad dpad].analog may be YES or NO
+        - If -[GCDirectionalGamepad dpad].analog is NO, then -[GCDirectionalGamepad reportsAbsoluteDpadValues] is always YES
  
  A profile maps the hardware notion of a controller into a logical controller. One that a developer can design for
  and depend on, no matter the underlying hardware. If your game supports GCMicroGamepad, but does not need
diff -ruN /Applications/Xcode_12.4.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameController.framework/Headers/GCDualSenseAdaptiveTrigger.h /Applications/Xcode_12.5.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameController.framework/Headers/GCDualSenseAdaptiveTrigger.h
--- /Applications/Xcode_12.4.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameController.framework/Headers/GCDualSenseAdaptiveTrigger.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_12.5.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameController.framework/Headers/GCDualSenseAdaptiveTrigger.h	2021-01-29 12:52:21.000000000 -0500
@@ -0,0 +1,112 @@
+//  
+//  GCDualSenseAdaptiveTrigger.h
+//  GameController
+//
+//  Copyright © 2020 Apple Inc. All rights reserved.
+//
+
+#import <GameController/GCControllerButtonInput.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+typedef NS_ENUM(NSInteger, GCDualSenseAdaptiveTriggerMode) {
+    /** The adaptive trigger effect is disabled. */
+    GCDualSenseAdaptiveTriggerModeOff = 0,
+    /** The adaptive trigger effect provides constant feedback from the start position onwards. */
+    GCDualSenseAdaptiveTriggerModeFeedback = 1,
+    /** The adaptive trigger effect provides feedback from the start position to the end position, emulating the feeling of pulling the trigger on a weapon. */
+    GCDualSenseAdaptiveTriggerModeWeapon = 2,
+    /** The adaptive trigger effect provides a constant vibration effect from the start position onwards. */
+    GCDualSenseAdaptiveTriggerModeVibration = 3
+} NS_SWIFT_NAME(GCDualSenseAdaptiveTrigger.Mode);
+
+typedef NS_ENUM(NSInteger, GCDualSenseAdaptiveTriggerStatus) {
+    /** The adaptive trigger status cannot be determined. */
+    GCDualSenseAdaptiveTriggerStatusUnknown = -1,
+    /** The adaptive trigger is in feedback mode, and a resistive load has not been applied yet. */
+    GCDualSenseAdaptiveTriggerStatusFeedbackNoLoad,
+    /** The adaptive trigger is in feedback mode, and a resistive load is applied. */
+    GCDualSenseAdaptiveTriggerStatusFeedbackLoadApplied,
+    /** The adaptive trigger is in weapon mode, the trigger is ready to fire, and a resistive load has not been applied yet. */
+    GCDualSenseAdaptiveTriggerStatusWeaponReady,
+    /** The adaptive trigger is in weapon mode, the trigger is firing, and a resistive load is currently being applied. */
+    GCDualSenseAdaptiveTriggerStatusWeaponFiring,
+    /** The adaptive trigger is in weapon mode, the trigger has fired, and a resistive load is no longer being applied. */
+    GCDualSenseAdaptiveTriggerStatusWeaponFired,
+    /** The adaptive trigger is in vibration mode, and the trigger is not vibrating. */
+    GCDualSenseAdaptiveTriggerStatusVibrationNotVibrating,
+    /** The adaptive trigger is in vibration mode, and the trigger is currently vibrating. */
+    GCDualSenseAdaptiveTriggerStatusVibrationIsVibrating,
+} NS_SWIFT_NAME(GCDualSenseAdaptiveTrigger.Status);
+
+/**
+ DualSense triggers are required to be analog inputs. Common uses would be acceleration and decelleration in a driving game for example.
+ 
+ GCDualSenseAdaptiveTrigger respresents an adaptive trigger on the Sony DualSense controller, allowing you to specify a dynamic resistance force
+ that is applied when pulling the trigger. This can, for example, be used to emulate the feeling of pulling back a bow string, firing a weapon, or pulling a lever.
+ 
+ @see GCDualSenseGamepad
+ */
+API_AVAILABLE(macos(11.3), ios(14.5), tvos(14.5))
+@interface GCDualSenseAdaptiveTrigger : GCControllerButtonInput
+
+/**
+ The mode that the adaptive trigger is currently in. This property reflects the physical state of the triggers - and requires a response from the controller.
+ It does not update immediately after calling -[GCDualSenseAdaptiveTrigger setMode...].
+ 
+ @see GCDualSenseAdaptiveTriggerMode
+ */
+@property (nonatomic, readonly) GCDualSenseAdaptiveTriggerMode mode;
+
+/**
+ The current status of the adaptive trigger - whether it is ready to apply a load, is currently applying a load, or has finished applying a load.
+ 
+ @see GCDualSenseAdaptiveTriggerStatus
+ */
+@property (nonatomic, readonly) GCDualSenseAdaptiveTriggerStatus status;
+
+/**
+ A normalized float from [0-1], with 0 representing the lowest possible trigger arm position and 1 representing the maximum trigger arm position.
+ 
+ @see GCDualSenseAdaptiveTriggerStatus
+ */
+@property (nonatomic, readonly) float armPosition;
+
+/**
+ Sets the adaptive trigger to feedback mode. The start position and strength of the effect can be set arbitrarily. The trigger arm will continue to provide a
+ constant degree of feedback whenever it is depressed further than the start position.
+ 
+ @param startPosition - A normalized float from [0-1], with 0 representing the smallest possible trigger depression and 1 representing the maximum trigger depression.
+ @param resistiveStrength - A normalized float from [0-1], with 0 representing the minimum effect strength (off entirely) and 1 representing the maximum effect strength.
+ */
+- (void)setModeFeedbackWithStartPosition:(float)startPosition resistiveStrength:(float)resistiveStrength;
+
+/**
+ Sets the adaptive trigger to weapon mode. The start position, end position, and strength of the effect can be set arbitrarily; however the end position must be larger than the start position.
+ The trigger arm will continue to provide a constant degree of feedback whenever it is depressed further than the start position. Once the trigger arm has been depressed past the end
+ position, the strength of the effect will immediately fall to zero, providing a "sense of release" similar to that provided by pulling the trigger of a weapon.
+ 
+ @param startPosition - A normalized float from [0-1], with 0 representing the smallest possible depression and 1 representing the maximum trigger depression. The effect will begin once the trigger is depressed beyond this point.
+ @param endPosition - A normalized float from [0-1], with 0 representing the smallest possible depression and 1 representing the maximum trigger depression. Must be greater than startPosition. The effect will end once the trigger is depressed beyond this point.
+ @param resistiveStrength - A normalized float from [0-1], with 0 representing the minimum effect strength (off entirely) and 1 representing the maximum effect strength.
+ */
+- (void)setModeWeaponWithStartPosition:(float)startPosition endPosition:(float)endPosition resistiveStrength:(float)resistiveStrength;
+
+/**
+ Sets the adaptive trigger to vibration mode. The start position, amplitude, and frequency of the effect can be set arbitrarily. The trigger arm will continue to strike against
+ the trigger whenever it is depressed further than the start position, providing a "sense of vibration".
+ 
+ @param startPosition - A normalized float from [0-1], with 0 representing the smallest possible depression and 1 representing the maximum trigger depression. The effect will begin once the trigger is depressed beyond this point.
+ @param amplitude - A normalized float from [0-1], with 0 representing the minimum effect strength (off entirely) and 1 representing the maximum effect strength.
+ @param frequency - A normalized float from [0-1], with 0 representing the minimum frequency and 1 representing the maximum frequency of the vibration effect.
+ */
+- (void)setModeVibrationWithStartPosition:(float)startPosition amplitude:(float)amplitude frequency:(float)frequency;
+
+/**
+ Sets the adaptive trigger to off mode. This turns off the adaptive trigger effect.
+ */
+- (void)setModeOff;
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_12.4.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameController.framework/Headers/GCDualSenseGamepad.h /Applications/Xcode_12.5.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameController.framework/Headers/GCDualSenseGamepad.h
--- /Applications/Xcode_12.4.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameController.framework/Headers/GCDualSenseGamepad.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_12.5.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameController.framework/Headers/GCDualSenseGamepad.h	2021-01-28 15:30:49.000000000 -0500
@@ -0,0 +1,40 @@
+//  
+//  GCDualSenseGamepad.h
+//  GameController
+//
+//  Copyright © 2020 Apple Inc. All rights reserved.
+//
+
+#import <GameController/GCExtendedGamepad.h>
+#import <GameController/GCDualSenseAdaptiveTrigger.h>
+
+NS_ASSUME_NONNULL_BEGIN
+
+/**
+ The GCDualSenseGamepad profile represents any supported DualSense controller.
+
+ @see GCExtendedGamepad
+ @see GCMotion
+*/
+API_AVAILABLE(macos(11.3), ios(14.5), tvos(14.5))
+@interface GCDualSenseGamepad : GCExtendedGamepad
+
+/**
+ DualSense controllers have a touchpad with a button and two-finger tracking.
+*/
+@property (nonatomic, readonly) GCControllerButtonInput *touchpadButton;
+@property (nonatomic, readonly) GCControllerDirectionPad *touchpadPrimary;
+@property (nonatomic, readonly) GCControllerDirectionPad *touchpadSecondary;
+
+/**
+ Triggers are required to be analog inputs. Common uses would be acceleration and decelleration in a driving game for example.
+ 
+ The DualSense has adaptive triggers, allowing you to specify a dynamic resistance force that is applied when pulling the trigger. This can,
+ for example, be used to emulate the feeling of pulling back a bow string, firing a weapon, or pulling a lever.
+ */
+@property (nonatomic, readonly) GCDualSenseAdaptiveTrigger *leftTrigger;
+@property (nonatomic, readonly) GCDualSenseAdaptiveTrigger *rightTrigger;
+
+@end
+
+NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_12.4.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameController.framework/Headers/GameController.h /Applications/Xcode_12.5.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameController.framework/Headers/GameController.h
--- /Applications/Xcode_12.4.0.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameController.framework/Headers/GameController.h	2020-11-30 01:01:54.000000000 -0500
+++ /Applications/Xcode_12.5.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameController.framework/Headers/GameController.h	2021-01-28 15:26:38.000000000 -0500
@@ -7,12 +7,6 @@
 
 #import <Foundation/Foundation.h>
 
-#if TARGET_OS_IPHONE
-#import <UIKit/UIViewController.h>
-#else
-#import <AppKit/NSViewController.h>
-#endif
-
 #import <GameController/GCExtern.h>
 #import <GameController/GCColor.h>
 
@@ -24,6 +18,7 @@
 #import <GameController/GCControllerButtonInput.h>
 #import <GameController/GCControllerDirectionPad.h>
 #import <GameController/GCControllerTouchpad.h>
+#import <GameController/GCDualSenseAdaptiveTrigger.h>
 #import <GameController/GCDeviceCursor.h>
 
 #import <GameController/GCMotion.h>
@@ -44,6 +39,7 @@
 
 #import <GameController/GCXboxGamepad.h>
 #import <GameController/GCDualShockGamepad.h>
+#import <GameController/GCDualSenseGamepad.h>
 
 #import <GameController/GCMicroGamepad.h>
 #import <GameController/GCMicroGamepadSnapshot.h>

```