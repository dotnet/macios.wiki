#GameController.framework
https://github.com/xamarin/xamarin-macios/pull/9431

``` diff
diff -ruN /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameController.framework/Headers/GCColor.h /Applications/Xcode_12.0.0-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameController.framework/Headers/GCColor.h
--- /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameController.framework/Headers/GCColor.h	2020-07-30 18:53:36.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameController.framework/Headers/GCColor.h	2020-08-13 07:35:02.000000000 -0400
@@ -1,6 +1,6 @@
 //
 //  GCColor.h
-//  CoreController
+//  GameController
 //
 //  Copyright © 2020 Apple Inc. All rights reserved.
 //
diff -ruN /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameController.framework/Headers/GCControllerElement.h /Applications/Xcode_12.0.0-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameController.framework/Headers/GCControllerElement.h
--- /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameController.framework/Headers/GCControllerElement.h	2020-07-30 18:53:37.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameController.framework/Headers/GCControllerElement.h	2020-08-13 07:35:03.000000000 -0400
@@ -10,6 +10,34 @@
 NS_ASSUME_NONNULL_BEGIN
 
 /**
+ Elements on a GCDevice can be used for system gestures. The system gesture state represents how input is handled in the app
+ for a controller element that is bound to a system gesture.
+ 
+ @example The Options button on an extended gamepad can be bound to take a screenshot with a long press. This occurs outside of
+ the control of the app. If a user presses the Options button, the system gesture recognizer will run by default. If a long press is detected,
+ input will not be forwarded to your app (your application won't see the Options button was pressed at all). If a long press is not detected,
+ input will be forwared to your app, with a delay.
+ 
+ If you do not want any delay in receiving input for this element, you have two options
+ - Set the preferred state of the element to GCSystemGestureStateAlwaysReceive. The system gesture recognize will run
+ concurrently with input being sent to your app. This removes input delay, but can lead to system gestures being triggered
+ simulatenously with in-app actions.
+ - Set the preferred state of the element to GCSystemGestureStateDisabled. This will disable the system gesture recognizer - your app
+ will receive full control of the input for this element.
+ 
+ @see GCControllerElement.boundToSystemGesture
+ @see GCControllerElement.preferredSystemGestureState
+ */
+typedef NS_ENUM(NSInteger, GCSystemGestureState) {
+    /** System gesture recognizers will run before input is sent to app, this is the default state */
+    GCSystemGestureStateEnabled = 0,
+    /** Input is sent to app and processed by system gesture recognizers simultaneously */
+    GCSystemGestureStateAlwaysReceive,
+    /** System gesture recognizers will not run at all. Input is passed directly to app */
+    GCSystemGestureStateDisabled
+} NS_SWIFT_NAME(GCControllerElement.SystemGestureState);
+
+/**
  Every controller element knows which collection it belongs to and whether its input value is analog or digital.
  */
 API_AVAILABLE(macos(10.9), ios(7.0), tvos(7.0))
@@ -28,6 +56,26 @@
 @property (nonatomic, readonly, getter = isAnalog) BOOL analog;
 
 /**
+ Check if the element is bound to a system gesture.
+ Defaults to NO for most elements.
+ 
+ @see preferredSystemGestureState
+ @see GCSystemGestureState
+ */
+@property (nonatomic, readonly, getter = isBoundToSystemGesture) BOOL boundToSystemGesture;
+
+/**
+ The preferred system gesture state for this element.
+ Defaults to GCSystemGestureStateEnabled for most elements
+ 
+ @note This is merely the preferred system gesture state - it is not guaranteed to be respected by the system.
+ @note It is highly recommended to leave this set to the default value, however there may be situations (for example, game
+ streaming apps) where it is preferrable to disable system gestures.
+ @see boundToSystemGesture
+ */
+@property (nonatomic, readwrite) GCSystemGestureState preferredSystemGestureState;
+
+/**
  The element's SF Symbols name
  */
 @property (nonatomic, strong, nullable) NSString *sfSymbolsName;
diff -ruN /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameController.framework/Headers/GCDevice.h /Applications/Xcode_12.0.0-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameController.framework/Headers/GCDevice.h
--- /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameController.framework/Headers/GCDevice.h	2020-07-30 18:53:36.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameController.framework/Headers/GCDevice.h	2020-08-13 07:35:02.000000000 -0400
@@ -1,6 +1,6 @@
 //
 //  GCDevice.h
-//  CoreController
+//  GameController
 //
 //  Copyright © 2020 Apple Inc. All rights reserved.
 //
diff -ruN /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameController.framework/Headers/GCDeviceBattery.h /Applications/Xcode_12.0.0-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameController.framework/Headers/GCDeviceBattery.h
--- /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameController.framework/Headers/GCDeviceBattery.h	2020-07-30 18:53:36.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameController.framework/Headers/GCDeviceBattery.h	2020-08-13 07:35:02.000000000 -0400
@@ -1,6 +1,6 @@
 //
 //  GCDeviceBattery.h
-//  CoreController
+//  GameController
 //
 //  Copyright © 2020 Apple Inc. All rights reserved.
 //
diff -ruN /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameController.framework/Headers/GCDeviceCursor.h /Applications/Xcode_12.0.0-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameController.framework/Headers/GCDeviceCursor.h
--- /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameController.framework/Headers/GCDeviceCursor.h	2020-07-30 18:53:37.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameController.framework/Headers/GCDeviceCursor.h	2020-08-13 07:35:03.000000000 -0400
@@ -1,6 +1,6 @@
 //
 //  GCControllerCursor.h
-//  CoreController
+//  GameController
 //
 //  Copyright © 2020 Apple Inc. All rights reserved.
 //
diff -ruN /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameController.framework/Headers/GCDeviceLight.h /Applications/Xcode_12.0.0-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameController.framework/Headers/GCDeviceLight.h
--- /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameController.framework/Headers/GCDeviceLight.h	2020-07-30 18:53:36.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameController.framework/Headers/GCDeviceLight.h	2020-08-13 07:35:03.000000000 -0400
@@ -1,6 +1,6 @@
 //
 //  GCDeviceLight.h
-//  CoreController
+//  GameController
 //
 //  Copyright © 2020 Apple Inc. All rights reserved.
 //
diff -ruN /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameController.framework/Headers/GCEventViewController.h /Applications/Xcode_12.0.0-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameController.framework/Headers/GCEventViewController.h
--- /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameController.framework/Headers/GCEventViewController.h	2020-07-30 18:53:36.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameController.framework/Headers/GCEventViewController.h	2020-08-13 07:35:02.000000000 -0400
@@ -1,6 +1,6 @@
 //
 //  GCEventViewController.h
-//  CoreController
+//  GameController
 //
 //  Copyright © 2018 Apple Inc. All rights reserved.
 //
diff -ruN /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameController.framework/Headers/GCInputNames.h /Applications/Xcode_12.0.0-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameController.framework/Headers/GCInputNames.h
--- /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameController.framework/Headers/GCInputNames.h	2020-07-30 18:53:36.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameController.framework/Headers/GCInputNames.h	2020-08-13 07:35:02.000000000 -0400
@@ -1,6 +1,6 @@
 //
 //  GCInputNames.h
-//  CoreController
+//  GameController
 //
 //  Copyright © 2020 Apple Inc. All rights reserved.
 //
diff -ruN /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameController.framework/Headers/GCKeyCodes.h /Applications/Xcode_12.0.0-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameController.framework/Headers/GCKeyCodes.h
--- /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameController.framework/Headers/GCKeyCodes.h	2020-07-31 13:10:09.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameController.framework/Headers/GCKeyCodes.h	2020-08-13 13:17:01.000000000 -0400
@@ -1,6 +1,6 @@
 //
 //  GCKeyCodes.h
-//  CoreController
+//  GameController
 //
 //  Copyright © 2020 Apple Inc. All rights reserved.
 //
diff -ruN /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameController.framework/Headers/GCKeyNames.h /Applications/Xcode_12.0.0-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameController.framework/Headers/GCKeyNames.h
--- /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameController.framework/Headers/GCKeyNames.h	2020-07-30 18:53:37.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameController.framework/Headers/GCKeyNames.h	2020-08-13 07:36:51.000000000 -0400
@@ -1,6 +1,6 @@
 //
 //  GCKeys.h
-//  CoreController
+//  GameController
 //
 //  Copyright © 2020 Apple Inc. All rights reserved.
 //
diff -ruN /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameController.framework/Headers/GCKeyboard.h /Applications/Xcode_12.0.0-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameController.framework/Headers/GCKeyboard.h
--- /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameController.framework/Headers/GCKeyboard.h	2020-07-30 18:53:37.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameController.framework/Headers/GCKeyboard.h	2020-08-13 07:35:03.000000000 -0400
@@ -1,6 +1,6 @@
 //
 //  GCKeyboard.h
-//  CoreController
+//  GameController
 //
 //  Copyright © 2020 Apple Inc. All rights reserved.
 //
diff -ruN /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameController.framework/Headers/GCKeyboardInput.h /Applications/Xcode_12.0.0-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameController.framework/Headers/GCKeyboardInput.h
--- /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameController.framework/Headers/GCKeyboardInput.h	2020-07-30 18:53:36.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameController.framework/Headers/GCKeyboardInput.h	2020-08-13 07:35:02.000000000 -0400
@@ -1,6 +1,6 @@
 //
 //  GCKeyboardInput.h
-//  CoreController
+//  GameController
 //
 //  Copyright © 2020 Apple Inc. All rights reserved.
 //
diff -ruN /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameController.framework/Headers/GCMouse.h /Applications/Xcode_12.0.0-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameController.framework/Headers/GCMouse.h
--- /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameController.framework/Headers/GCMouse.h	2020-07-30 18:53:37.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameController.framework/Headers/GCMouse.h	2020-08-13 07:35:03.000000000 -0400
@@ -1,6 +1,6 @@
 //
 //  GCMouse.h
-//  CoreController
+//  GameController
 //
 //  Copyright © 2020 Apple Inc. All rights reserved.
 //
diff -ruN /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameController.framework/Headers/GCMouseInput.h /Applications/Xcode_12.0.0-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameController.framework/Headers/GCMouseInput.h
--- /Applications/Xcode_12.0.0-beta4.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameController.framework/Headers/GCMouseInput.h	2020-07-30 18:53:36.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta5.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameController.framework/Headers/GCMouseInput.h	2020-08-13 07:35:03.000000000 -0400
@@ -1,6 +1,6 @@
 //
 //  GCMouseInput.h
-//  CoreController
+//  GameController
 //
 //  Copyright © 2020 Apple Inc. All rights reserved.
 //

```