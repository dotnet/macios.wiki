#GameController.framework
## Whitney

``` diff
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/GameController.framework/Headers/GCColor.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/GameController.framework/Headers/GCColor.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/GameController.framework/Headers/GCColor.h	2020-08-13 13:17:02.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/GameController.framework/Headers/GCColor.h	1969-12-31 19:00:00.000000000 -0500
@@ -1,29 +0,0 @@
-//
-//  GCColor.h
-//  GameController
-//
-//  Copyright © 2020 Apple Inc. All rights reserved.
-//
-
-#import <Foundation/Foundation.h>
-
-NS_ASSUME_NONNULL_BEGIN
-
-/**
- Represents a color used by a GCDeviceLight.
- 
- @see GCDeviceLight
-*/
-API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0))
-@interface GCColor : NSObject<NSCopying, NSSecureCoding>
-
-- (instancetype)init NS_UNAVAILABLE;
-- (instancetype)initWithRed:(float)red green:(float)green blue:(float)blue;
-
-@property (readonly) float red;
-@property (readonly) float green;
-@property (readonly) float blue;
-
-@end
-
-NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/GameController.framework/Headers/GCController.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/GameController.framework/Headers/GCController.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/GameController.framework/Headers/GCController.h	2020-08-13 13:18:44.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/GameController.framework/Headers/GCController.h	2020-08-10 13:41:32.000000000 -0400
@@ -5,22 +5,11 @@
 //  Copyright (c) 2012 Apple Inc. All rights reserved.
 //
 
-#import <TargetConditionals.h>
-
+#import <Foundation/Foundation.h>
 #import <GameController/GameController.h>
 #import <GameController/GCExtern.h>
-#import <GameController/GCColor.h>
-
-#if TARGET_OS_OSX
-#import <IOKit/hid/IOHIDBase.h>
-#endif
 
 @class GCMotion;
-@class CHHapticEngine;
-@class GCDeviceHaptics;
-@class GCDeviceLight;
-@class GCDeviceBattery;
-#import <Foundation/Foundation.h>
 
 NS_ASSUME_NONNULL_BEGIN
 
@@ -46,29 +35,8 @@
  @see NSNotificationCenter
  @see GCController.controllers
  */
-GAMECONTROLLER_EXTERN NSString *const GCControllerDidConnectNotification API_AVAILABLE(macos(10.9), ios(7.0), tvos(7.0));
-GAMECONTROLLER_EXTERN NSString *const GCControllerDidDisconnectNotification API_AVAILABLE(macos(10.9), ios(7.0), tvos(7.0));
-
-/**
-Use these constants with NSNotificationCenter to listen to a controller becoming the most recently used controller.
-This is a good time to swap out UI to match the new current controller, and unregister any handlers with
- the old current controller.
-
-The 'object' property of the notification will contain the GCController that became the current controller.
-For example:
-
-- (void)controllerDidBecomeCurrent:(NSNotification *)note {
-
-GCController *controller = note.object;
-
-...
-}
-
-@see NSNotificationCenter
-@see GCController.controllers
-*/
-GAMECONTROLLER_EXTERN NSString *const GCControllerDidBecomeCurrentNotification API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));
-GAMECONTROLLER_EXTERN NSString *const GCControllerDidStopBeingCurrentNotification API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));
+GAMECONTROLLER_EXTERN NSString *const GCControllerDidConnectNotification;
+GAMECONTROLLER_EXTERN NSString *const GCControllerDidDisconnectNotification;
 
 /**
  This is the player index that a connected controller will have if it has never been assigned a player index on the current system.
@@ -83,7 +51,6 @@
     GCControllerPlayerIndex4,
 };
 
-
 /**
  Controllers are available to an application that links to GameController.framework. There are 2 ways to access controllers
  paired to the system, adopt both to ensure the best user experience:
@@ -91,12 +58,12 @@
  1: Querying for the the current array or controllers using [GCController controllers].
  2: Registering for Connection/Disconnection notifications from NSNotificationCenter.
  
- Only controllers that support one of the allowed profiles, such as GCExtendedGamepad, will be enumerated. Check for the profile
+ Only controllers that support one of the allowed profiles, such as GCGamepad, will be enumerated. Check for the profile
  supported before using a controller in your application. Ignore a controller that doesn't support a profile that suits
  your application, as the user will expect their controller to either be fully supported or not supported at all.
   */
-API_AVAILABLE(macos(10.9), ios(7.0), tvos(7.0))
-@interface GCController : NSObject<GCDevice>
+GAMECONTROLLER_EXPORT
+@interface GCController : NSObject
 
 /**
  Set this block to be notified when a user intends to suspend or resume the current game state. A controller will have a button
@@ -113,15 +80,33 @@
  */
 @property (nonatomic, copy, nullable) void (^controllerPausedHandler)(GCController *controller) API_DEPRECATED("controllerPausedHandler has been deprecated. Use the Menu button found on the controller's profile, if it exists.", macos(10.9, 10.15), ios(7.0, 13.0), tvos(9.0, 13.0));
 
+/**
+ The dispatch queue that element value change handlers are submitted on. The default queue is main, and setting this to any
+ other queue will make value change handlers dispatch async on the given queue. This is useful if the main game loop
+ of the application is not on main, or if input logic is handled on another thread from the main game loop.
+ 
+ @see GCControllerAxisInput.valueChangedHandler
+ @see GCControllerButtonInput.valueChangedHandler
+ @see GCControllerButtonInput.pressedChangedHandler
+ @see GCControllerDirectionPad.valueChangedHandler
+ @see GCMotion.valueChangedHandler
+ */
+#if defined(OS_OBJECT_USE_OBJC) && OS_OBJECT_USE_OBJC==1
+@property (nonatomic, retain) dispatch_queue_t handlerQueue;
+#else
+@property (nonatomic, assign) dispatch_queue_t handlerQueue;
+#endif
 
 /**
- The most recently used game controller. If a user actuates a game controller input, that controller will become the current one.
- 
- @note This is useful for single player games where you only care about whether an input is pressed, and not where it came from. You
- will still need to register for changes to GCController.current so that your UI can remain up-to-date with the current controller.
+ A vendor supplied name. May be nil, and is not guaranteed to be unique. This should not be used as a key in a dictionary,
+ but simply as a way to present some basic information about the controller in testing or to the user.
  */
-@property (class, atomic, strong, readonly, nullable) GCController *current API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));
+@property (nonatomic, readonly, copy, nullable) NSString *vendorName;
 
+/**
+ The product category the controller belongs to. This is useful for setting appropriate UI elements based on what type of controller is connected.
+ */
+@property (nonatomic, readonly) NSString * productCategory API_AVAILABLE(macos(10.15), ios(13.0), tvos(13.0));
 
 /**
  A controller may be form fitting or otherwise closely attached to the device. This closeness to other inputs on the device
@@ -155,14 +140,6 @@
 @property (nonatomic) GCControllerPlayerIndex playerIndex;
 
 /**
- Gets the battery information if controller supports one
- 
- This property is useful when you try to notify your user to change or charge controller before it runs out of battery life
- or simply display the current battery level and status.
- */
-@property (nonatomic, copy, readonly, nullable) GCDeviceBattery *battery API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));
-
-/**
  Gets the profile for the controller that suits current application.
  
  There are several supported profiles, with an additional optional profile for motion as well.
@@ -178,10 +155,9 @@
  application requires a specific kind of profile.
  @see motion
  */
-@property (nonatomic, strong, readonly, nullable) GCGamepad *gamepad API_DEPRECATED_WITH_REPLACEMENT("extendedGamepad", macos(10.9, 10.12), ios(7.0, 10.0), tvos(7.0, 10.0));
-@property (nonatomic, strong, readonly, nullable) GCMicroGamepad *microGamepad;
-@property (nonatomic, strong, readonly, nullable) GCExtendedGamepad *extendedGamepad;
-
+@property (nonatomic, retain, readonly, nullable) GCGamepad *gamepad API_DEPRECATED_WITH_REPLACEMENT("-extendedGamepad", macos(10.9, 10.12), ios(7.0, 10.0), tvos(7.0, 10.0));
+@property (nonatomic, retain, readonly, nullable) GCMicroGamepad *microGamepad;
+@property (nonatomic, retain, readonly, nullable) GCExtendedGamepad *extendedGamepad;
 
 /**
  Gets the motion input profile. This profile is optional and may be available if the controller is attached to a device that supports motion.
@@ -189,25 +165,7 @@
  @see gamepad
  @see extendedGamepad
  */
-@property (nonatomic, strong, readonly, nullable) GCMotion *motion API_AVAILABLE(macos(10.10), ios(8.0), tvos(8.0));
-
-/**
- Gets the light for the controller, if one exists.
- 
- A controller's light can be used to signal information to the player, such as using different light colors based on the player
- index. It can also be used to react to in-game events and enhance user immersion.
- */
-@property (nonatomic, retain, readonly, nullable) GCDeviceLight *light API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));
-
-/**
- Gets the haptics for the controller, if one exists.
- 
- Use this property to create CHHapticEngine instances according to your needs. 
- 
- @note Haptics are a drain on the controller's battery, and can be distracting when used excessively. 
- */
-@property (nonatomic, retain, readonly, nullable) GCDeviceHaptics *haptics API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));
-
+@property (nonatomic, retain, readonly, nullable) GCMotion *motion API_AVAILABLE(macos(10.10), ios(8.0), tvos(8.0));
 
 /**
  Polls the state vector of the controller and saves it to a new and writable instance of GCController.
@@ -218,7 +176,7 @@
  @see snapshot
  @return A new controller with the duplicated state vector of the current controller
  */
-- (GCController *)capture API_AVAILABLE(macos(10.15), ios(13.0), tvos(13.0));
+- (GCController *) capture API_AVAILABLE(macos(10.15), ios(13.0), tvos(13.0));
 
 /**
  Get a list of controllers currently attached to the system.
@@ -228,7 +186,6 @@
  */
 + (NSArray<GCController *> *)controllers;
 
-
 /**
  Start discovery of new wireless controllers that are discoverable. This is an asynchronous and the supplied completionHandler
  will get called once no more devices can be found. If there are already multiple controllers available for use, there
@@ -273,7 +230,7 @@
  @see snapshot
  @return A new controller with a micro gamepad profile
  */
-+ (GCController *)controllerWithMicroGamepad API_AVAILABLE(macos(10.15), ios(13.0), tvos(13.0));
++ (GCController *) controllerWithMicroGamepad API_AVAILABLE(macos(10.15), ios(13.0), tvos(13.0));
 
 /**
  Creates a controller with an extended gamepad profile.
@@ -283,14 +240,7 @@
  @see snapshot
  @return A new controller with an extended gamepad profile
  */
-+ (GCController *)controllerWithExtendedGamepad API_AVAILABLE(macos(10.15), ios(13.0), tvos(13.0));
-
-#if TARGET_OS_OSX
-/**
- Returns YES if the given HID device is supported by the Game Controller framework, and will have an associated GCController instance.
- */
-+ (BOOL)supportsHIDDevice:(IOHIDDeviceRef)device API_AVAILABLE(macos(11.0)) API_UNAVAILABLE(ios, tvos);
-#endif
++ (GCController *) controllerWithExtendedGamepad API_AVAILABLE(macos(10.15), ios(13.0), tvos(13.0));
 
 @end
 
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/GameController.framework/Headers/GCControllerAxisInput.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/GameController.framework/Headers/GCControllerAxisInput.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/GameController.framework/Headers/GCControllerAxisInput.h	2020-08-13 13:17:02.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/GameController.framework/Headers/GCControllerAxisInput.h	2020-06-06 01:07:00.000000000 -0400
@@ -5,14 +5,13 @@
 //  Copyright (c) 2012 Apple Inc. All rights reserved.
 //
 
+#import <Foundation/Foundation.h>
 
 #import <GameController/GameController.h>
 #import <GameController/GCExtern.h>
-#import <Foundation/Foundation.h>
 
 NS_ASSUME_NONNULL_BEGIN
 
-API_AVAILABLE(macos(10.9), ios(7.0), tvos(7.0))
 @interface GCControllerAxisInput : GCControllerElement
 
 /**
@@ -41,7 +40,7 @@
  @note If the controller's snapshot flag is set to NO, this method has no effect.
  @see value
  */
-- (void)setValue:(float)value API_AVAILABLE(macos(10.15), ios(13.0), tvos(13.0));
+- (void)setValue:(float)value;
 
 @end
 
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/GameController.framework/Headers/GCControllerButtonInput.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/GameController.framework/Headers/GCControllerButtonInput.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/GameController.framework/Headers/GCControllerButtonInput.h	2020-08-13 13:17:02.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/GameController.framework/Headers/GCControllerButtonInput.h	2020-08-10 13:39:57.000000000 -0400
@@ -5,13 +5,13 @@
 //  Copyright (c) 2012 Apple Inc. All rights reserved.
 //
 
+#import <Foundation/Foundation.h>
 
 #import <GameController/GameController.h>
-#import <Foundation/Foundation.h>
 
 NS_ASSUME_NONNULL_BEGIN
 
-API_AVAILABLE(macos(10.9), ios(7.0), tvos(7.0))
+GAMECONTROLLER_EXPORT
 @interface GCControllerButtonInput : GCControllerElement
 
 /**
@@ -34,19 +34,6 @@
 @property (nonatomic, copy, nullable) GCControllerButtonValueChangedHandler pressedChangedHandler API_AVAILABLE(macos(10.10), ios(8.0), tvos(8.0));
 
 /**
- Set this block if you want to be notified when the touched state on this button changes.
-  
- @param button the element that has been modified.
- @param value the value the button was set to at the time the valueChangedHandler fired.
- @param pressed the pressed state of the button at the time the valueChangedHandler fired.
- @param touched the touched state of the button at the time the valueChangedHandler fired.
- @see value
- @see pressed
-*/
-typedef void (^GCControllerButtonTouchedChangedHandler)(GCControllerButtonInput *button, float value, BOOL pressed, BOOL touched);
-@property (nonatomic, copy, nullable) GCControllerButtonTouchedChangedHandler touchedChangedHandler API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));
-
-/**
  A normalized value for the input. Between 0 and 1 for button inputs. Values are saturated and thus never exceed the range of [0, 1].
  @see valueChangedHandler
  @see pressed
@@ -60,33 +47,19 @@
  As a general guideline a button is pressed if the value exceeds 0. However there may be hysterisis applied
  to counter noisy input values, thus incidental values around the threshold value may not trigger a change
  in pressed state.
- 
- Others buttons may support two-stage actuation, where the button reports a value between 0 and 1 but is only considered
- pressed when its value is greater than some threshold other than 0.
  @see pressedChangedHandler
  @see value
  */
 @property (nonatomic, readonly, getter = isPressed) BOOL pressed;
 
 /**
- Some buttons feature capacitive touch capabilities where the user can touch the button
- without pressing it. In such cases, a button will be touched before it is pressed.
- 
- For buttons without capacitive sensing, the touched state is true if the value exceeds 0.
- 
- @see touchChangedHandler
- @see pressed
- */
-@property (nonatomic, readonly, getter = isTouched) BOOL touched;
-
-/**
  Sets the normalized value for the button input. Will update the pressed state of the button.
 
  @param value the value to set the input to.
  @note If the controller's snapshot flag is set to NO, this method has no effect.
  @see value
  */
-- (void)setValue:(float)value API_AVAILABLE(macos(10.15), ios(13.0), tvos(13.0));
+- (void)setValue:(float)value;
 
 @end
 
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/GameController.framework/Headers/GCControllerDirectionPad.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/GameController.framework/Headers/GCControllerDirectionPad.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/GameController.framework/Headers/GCControllerDirectionPad.h	2020-08-13 13:17:01.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/GameController.framework/Headers/GCControllerDirectionPad.h	2020-06-06 01:07:00.000000000 -0400
@@ -5,12 +5,12 @@
 //  Copyright (c) 2012 Apple Inc. All rights reserved.
 //
 
+#import <Foundation/Foundation.h>
 
-#import <GameController/GCControllerElement.h>
+#import <GameController/GameController.h>
 
 @class GCControllerAxisInput;
 @class GCControllerButtonInput;
-#import <Foundation/Foundation.h>
 
 NS_ASSUME_NONNULL_BEGIN
 
@@ -18,7 +18,7 @@
  A direction pad is a common grouping of 2 axis inputs where the input can also be interpreted as 2 sets of mutually exclusive button pairs.
  Only one button in each pair, {up, down} and {left, right}, can be pressed at any one time.
  */
-API_AVAILABLE(macos(10.9), ios(7.0), tvos(7.0))
+GAMECONTROLLER_EXPORT
 @interface GCControllerDirectionPad : GCControllerElement
 
 /**
@@ -49,7 +49,7 @@
  @see value
  @see pressed
  */
-- (void)setValueForXAxis:(float)xAxis yAxis:(float)yAxis API_AVAILABLE(macos(10.15), ios(13.0), tvos(13.0));
+- (void)setValueForXAxis:(float)xAxis yAxis:(float)yAxis;
 
 @end
 
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/GameController.framework/Headers/GCControllerElement.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/GameController.framework/Headers/GCControllerElement.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/GameController.framework/Headers/GCControllerElement.h	2020-08-13 13:17:02.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/GameController.framework/Headers/GCControllerElement.h	2020-08-10 13:39:57.000000000 -0400
@@ -10,34 +10,6 @@
 NS_ASSUME_NONNULL_BEGIN
 
 /**
- Elements on a GCDevice can be used for system gestures. The system gesture state represents how input is handled in the app
- for a controller element that is bound to a system gesture.
- 
- @example The Options button on an extended gamepad can be bound to take a screenshot with a long press. This occurs outside of
- the control of the app. If a user presses the Options button, the system gesture recognizer will run by default. If a long press is detected,
- input will not be forwarded to your app (your application won't see the Options button was pressed at all). If a long press is not detected,
- input will be forwared to your app, with a delay.
- 
- If you do not want any delay in receiving input for this element, you have two options
- - Set the preferred state of the element to GCSystemGestureStateAlwaysReceive. The system gesture recognize will run
- concurrently with input being sent to your app. This removes input delay, but can lead to system gestures being triggered
- simulatenously with in-app actions.
- - Set the preferred state of the element to GCSystemGestureStateDisabled. This will disable the system gesture recognizer - your app
- will receive full control of the input for this element.
- 
- @see GCControllerElement.boundToSystemGesture
- @see GCControllerElement.preferredSystemGestureState
- */
-typedef NS_ENUM(NSInteger, GCSystemGestureState) {
-    /** System gesture recognizers will run before input is sent to app, this is the default state */
-    GCSystemGestureStateEnabled = 0,
-    /** Input is sent to app and processed by system gesture recognizers simultaneously */
-    GCSystemGestureStateAlwaysReceive,
-    /** System gesture recognizers will not run at all. Input is passed directly to app */
-    GCSystemGestureStateDisabled
-} NS_SWIFT_NAME(GCControllerElement.SystemGestureState);
-
-/**
  Every controller element knows which collection it belongs to and whether its input value is analog or digital.
  */
 API_AVAILABLE(macos(10.9), ios(7.0), tvos(7.0))
@@ -55,42 +27,6 @@
  */
 @property (nonatomic, readonly, getter = isAnalog) BOOL analog;
 
-/**
- Check if the element is bound to a system gesture.
- Defaults to NO for most elements.
- 
- @see preferredSystemGestureState
- @see GCSystemGestureState
- */
-@property (nonatomic, readonly, getter = isBoundToSystemGesture) BOOL boundToSystemGesture;
-
-/**
- The preferred system gesture state for this element.
- Defaults to GCSystemGestureStateEnabled for most elements
- 
- @note This is merely the preferred system gesture state - it is not guaranteed to be respected by the system.
- @note It is highly recommended to leave this set to the default value, however there may be situations (for example, game
- streaming apps) where it is preferrable to disable system gestures.
- @see boundToSystemGesture
- */
-@property (nonatomic, readwrite) GCSystemGestureState preferredSystemGestureState;
-
-/**
- The element's SF Symbols name
- */
-@property (nonatomic, strong, nullable) NSString *sfSymbolsName;
-
-/**
- The element's localized name
- */
-@property (nonatomic, strong, nullable) NSString *localizedName;
-
-/**
- A set of aliases that can be used to access this element with keyed subscript notation.
- 
- */
-@property (nonatomic, readonly) NSSet<NSString *> *aliases API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));
-
 @end
 
 NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/GameController.framework/Headers/GCControllerTouchpad.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/GameController.framework/Headers/GCControllerTouchpad.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/GameController.framework/Headers/GCControllerTouchpad.h	2020-08-13 13:17:02.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/GameController.framework/Headers/GCControllerTouchpad.h	1969-12-31 19:00:00.000000000 -0500
@@ -1,101 +0,0 @@
-//
-//  GCControllerTouchpad.h
-//  GameControllerFramework_iOS
-//
-//  Copyright © 2019 Apple Inc. All rights reserved.
-//
-
-#import <GameController/GameController.h>
-
-@class GCControllerDirectionPad;
-#import <Foundation/Foundation.h>
-
-NS_ASSUME_NONNULL_BEGIN
-
-/**
- Represents the current state of a touch event on a touchpad.
- */
-typedef NS_ENUM(NSInteger, GCTouchState) {
-    GCTouchStateUp,
-    GCTouchStateDown,
-    GCTouchStateMoving
-} NS_SWIFT_NAME(GCControllerTouchpad.TouchState);
-
-/**
- A touchpad is a touch-based two axis input with a notion of "touch state". It keeps track of
- whether the touchpad is actively being touched, and generates events based on a
- change in touch state.
- */
-API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0))
-@interface GCControllerTouchpad : GCControllerElement
-
-/**
- Button is the button built into the touch surface.
- 
- */
-@property (nonatomic, readonly) GCControllerButtonInput *button;
-
-/**
- Set this block if you want to be notified when an axis or the touch state changes.
- 
- @param touchpad the touchpad collection whose axes or touch state has been modified.
- @param xValue the value x axis was set to at the time the handler fired.
- @param yValue the value y axis was set to at the time the handler fired.
- @param buttonValue the value of the touch surface button at the time the handler fired.
- @param buttonPressed the pressed state of the touch surface button at the time the handler fired.
- */
-typedef void (^GCControllerTouchpadHandler)(GCControllerTouchpad *touchpad, float xValue, float yValue, float buttonValue, BOOL buttonPressed);
-
-/**
- Called when a touch event begins on the touchpad.
- */
-@property (nonatomic, copy, nullable) GCControllerTouchpadHandler touchDown;
-
-/**
- Called when a touch event continues on the touchpad, but not when it begins or ends.
- */
-@property (nonatomic, copy, nullable) GCControllerTouchpadHandler touchMoved;
-
-/**
- Called when a touch event ends on the touchpad.
- */
-@property (nonatomic, copy, nullable) GCControllerTouchpadHandler touchUp;
-
-/**
- The touch surface is a 2-axis control that represents the position of a touch event on the touchpad.
- 
- The axes will indicate the most recent touch position - a non-zero value does not indicate that the
- surface is being touched, and a value of (0, 0) does not indicate the surface is not being touched.
- 
- @see touchState - Should be polled in conjunction with touchSurface to determine if values are valid
- */
-@property (nonatomic, readonly) GCControllerDirectionPad *touchSurface;
-
-/**
- Indicates the current state of the touch event on the touchpad.
- */
-@property (nonatomic, readonly) GCTouchState touchState;
-
-/**
- The touchpad can use the raw position values of its surface as D-pad values, or it can create a virtual dpad centered around the first contact point with the surface.
- 
- If NO; a smaller sliding window is created around the initial touch point and subsequent movement is relative to that center. Movement outside the window will slide the window with it to re-center it. This is great for surfaces where there is no clear sense of a middle and drift over time is an issue.
- 
- If YES; the absolute values are used and any drift will have to managed manually either through user traning or by a developer using the dpad.
- 
- The default value for this property is YES, meaning the touch surface's raw positional values are reported.
- */
-@property (nonatomic) BOOL reportsAbsoluteTouchSurfaceValues;
-
-/**
- Sets the normalized value for the touchpad's axes, as well as its current touch and button state.
- 
- @note If the controller's snapshot flag is set to NO, this method has no effect.
- @see touchSurface
- @see touchState
- */
-- (void)setValueForXAxis:(float)xAxis yAxis:(float)yAxis touchDown:(BOOL)touchDown buttonValue:(float)buttonValue;
-
-@end
-
-NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/GameController.framework/Headers/GCDevice.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/GameController.framework/Headers/GCDevice.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/GameController.framework/Headers/GCDevice.h	2020-08-13 13:17:02.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/GameController.framework/Headers/GCDevice.h	1969-12-31 19:00:00.000000000 -0500
@@ -1,56 +0,0 @@
-//
-//  GCDevice.h
-//  GameController
-//
-//  Copyright © 2020 Apple Inc. All rights reserved.
-//
-
-#import <TargetConditionals.h>
-
-@class GCPhysicalInputProfile;
-
-#import <Foundation/Foundation.h>
-
-NS_ASSUME_NONNULL_BEGIN
-
-API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0))
-@protocol GCDevice <NSObject>
-
-/**
- The dispatch queue that element value change handlers are submitted on. The default queue is main, and setting this to any
- other queue will make value change handlers dispatch async on the given queue. This is useful if the main game loop
- of the application is not on main, or if input logic is handled on another thread from the main game loop.
- 
- @see GCControllerAxisInput.valueChangedHandler
- @see GCControllerButtonInput.valueChangedHandler
- @see GCControllerButtonInput.pressedChangedHandler
- @see GCControllerDirectionPad.valueChangedHandler
- @see GCMotion.valueChangedHandler
- */
-@property (nonatomic, strong) dispatch_queue_t handlerQueue API_AVAILABLE(macos(10.9), ios(7.0), tvos(7.0));
-
-/**
- A vendor supplied name. May be nil, and is not guaranteed to be unique. This should not be used as a key in a dictionary,
- but simply as a way to present some basic information about the device in testing or to the user.
- */
-@property (nonatomic, readonly, copy, nullable) NSString *vendorName API_AVAILABLE(macos(10.9), ios(7.0), tvos(7.0));
-
-/**
- The product category the controller belongs to. This is useful for setting appropriate UI elements based on what type of device is connected.
- */
-@property (nonatomic, readonly) NSString *productCategory API_AVAILABLE(macos(10.15), ios(13.0), tvos(13.0));
-
-/**
- Gets the physical input profile for the device.
-
- @note This is equivalent to the controller's gamepad, microGamepad, or extendedGamepad instance.
- @see GCController.gamepad
- @see GCController.microGamepad
- @see GCController.extendedGamepad
-*/
-@property (nonatomic, strong, readonly) GCPhysicalInputProfile *physicalInputProfile API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));
-
-
-@end
-
-NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/GameController.framework/Headers/GCDeviceBattery.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/GameController.framework/Headers/GCDeviceBattery.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/GameController.framework/Headers/GCDeviceBattery.h	2020-08-13 13:17:02.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/GameController.framework/Headers/GCDeviceBattery.h	1969-12-31 19:00:00.000000000 -0500
@@ -1,51 +0,0 @@
-//
-//  GCDeviceBattery.h
-//  GameController
-//
-//  Copyright © 2020 Apple Inc. All rights reserved.
-//
-
-#import <GameController/GCExtern.h>
-#import <Foundation/Foundation.h>
-
-NS_ASSUME_NONNULL_BEGIN
-
-/**
- This is the battery status and it's represented by one of the following values:
- GCControllerBatteryStateUnknown means that the current state of battery is unknown or cannot be determined
- GCControllerBatteryStateDischarging means that controller is on battery and discharging at this moment
- GCControllerBatteryStateCharging means that controller is plugged in, but it's battery level is less than 100%
- GCControllerBatteryStateFull means that controller is plugged in and it's battery level is 100%
- */
-typedef NS_ENUM(NSInteger, GCDeviceBatteryState) {
-    GCDeviceBatteryStateUnknown = -1,
-    GCDeviceBatteryStateDischarging,
-    GCDeviceBatteryStateCharging,
-    GCDeviceBatteryStateFull
-} NS_SWIFT_NAME(GCDeviceBattery.State);
-
-/**
- A controller battery is an abstract representation of the battery level and battery status of a GCController instance.
-*/
-API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0))
-@interface GCDeviceBattery : NSObject
-
-/**
- This is the battery level for controller.
- Battery level ranges from 0.0 (fully discharged) to 1.0 (100% charged) and defaults to 0
-*/
-@property(nonatomic, readonly) float batteryLevel;
-
-/**
- A battery state for controller, defaults to GCControllerBatteryStateUnknown
- 
- @note This property might be useful if you display the information about currently connected controller for player's convenience
- */
-@property(nonatomic, readonly) GCDeviceBatteryState batteryState;
-
-
-- (instancetype)init NS_UNAVAILABLE;
-
-@end
-
-NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/GameController.framework/Headers/GCDeviceCursor.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/GameController.framework/Headers/GCDeviceCursor.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/GameController.framework/Headers/GCDeviceCursor.h	2020-08-13 13:17:02.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/GameController.framework/Headers/GCDeviceCursor.h	1969-12-31 19:00:00.000000000 -0500
@@ -1,24 +0,0 @@
-//
-//  GCControllerCursor.h
-//  GameController
-//
-//  Copyright © 2020 Apple Inc. All rights reserved.
-//
-
-
-#import <GameController/GCControllerDirectionPad.h>
-#import <Foundation/Foundation.h>
-
-NS_ASSUME_NONNULL_BEGIN
-
-/**
- A cursor is a Direction Pad that has its axis extended from [-1; 1] to [width; height] range
- Up, down, left, right allows to use mouse to simulate DirectionaPad or Thumbstick since values are normalized for these elements
- */
-
-API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0))
-@interface GCDeviceCursor : GCControllerDirectionPad
-
-@end
-
-NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/GameController.framework/Headers/GCDeviceHaptics.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/GameController.framework/Headers/GCDeviceHaptics.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/GameController.framework/Headers/GCDeviceHaptics.h	2020-08-13 13:17:02.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/GameController.framework/Headers/GCDeviceHaptics.h	1969-12-31 19:00:00.000000000 -0500
@@ -1,68 +0,0 @@
-//
-//  GCDeviceHaptics.h
-//  GameController
-//
-//  Copyright © 2020 Apple Inc. All rights reserved.
-//
-
-#import <Foundation/Foundation.h>
-#import <GameController/GCExtern.h>
-
-@class CHHapticEngine;
-
-NS_ASSUME_NONNULL_BEGIN
-
-/**
- A GCHapticsLocality represents the locations of haptic actuators on a controller. You can create a haptic engine with a given
- GCHapticsLocality, and any patterns you send to that engine will play on all specified actuators.
- 
- ```
- CHHapticEngine *engine = [controller.haptics createEngineWithLocality:GCHapticsLocalityDefault];
- ```
- 
- @see GCDeviceHaptics
-*/
-typedef NSString* GCHapticsLocality NS_TYPED_ENUM API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));
-GAMECONTROLLER_EXTERN GCHapticsLocality const GCHapticsLocalityDefault API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0)); // guaranteed to be supported
-GAMECONTROLLER_EXTERN GCHapticsLocality const GCHapticsLocalityAll API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0)); // guaranteed to be supported
-GAMECONTROLLER_EXTERN GCHapticsLocality const GCHapticsLocalityHandles API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));
-GAMECONTROLLER_EXTERN GCHapticsLocality const GCHapticsLocalityLeftHandle API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));
-GAMECONTROLLER_EXTERN GCHapticsLocality const GCHapticsLocalityRightHandle API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));
-GAMECONTROLLER_EXTERN GCHapticsLocality const GCHapticsLocalityTriggers API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));
-GAMECONTROLLER_EXTERN GCHapticsLocality const GCHapticsLocalityLeftTrigger API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));
-GAMECONTROLLER_EXTERN GCHapticsLocality const GCHapticsLocalityRightTrigger API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));
-
-GAMECONTROLLER_EXTERN const float GCHapticDurationInfinite API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));
-
-API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0))
-@interface GCDeviceHaptics : NSObject
-
-/**
- The set of supported haptic localities for this device - representing the locations of its haptic actuators.
- 
- @note GCHapticsLocalityDefault and GCHapticsLocalityAll are guaranteed to be supported - and they may be equivalent.
- 
- @see GCHapticsLocality
-*/
-@property (nonatomic, strong, readonly) NSSet<GCHapticsLocality> *supportedLocalities;
-
-- (instancetype)init NS_UNAVAILABLE;
-
-/**
- Creates and returns a new instance of CHHapticEngine with a given GCHapticsLocality. Any patterns you send to this engine will play on
- all specified actuators.
-
- @note Often times, it is best to use GCHapticsLocalityDefault. Engines created with the default locality will give users an expected
- haptic experience. On most game controllers, this will cause your haptic patterns to play on the handles. If you want to play different
- experiences on different actuators (for example, using the left handle actuator as a woofer and the right actuator as a tweeter), you can
- create multiple engines (for example, one with a GCHapticsLocalityLeftHandle locality and another with a GCHapticsLocalityRightHandle
- locality).
- 
- @see CHHapticEngine
- @see GCHapticsLocality
- */
-- (CHHapticEngine * _Nullable)createEngineWithLocality:(GCHapticsLocality)locality;
-
-@end
-
-NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/GameController.framework/Headers/GCDeviceLight.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/GameController.framework/Headers/GCDeviceLight.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/GameController.framework/Headers/GCDeviceLight.h	2020-08-13 13:17:02.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/GameController.framework/Headers/GCDeviceLight.h	1969-12-31 19:00:00.000000000 -0500
@@ -1,27 +0,0 @@
-//
-//  GCDeviceLight.h
-//  GameController
-//
-//  Copyright © 2020 Apple Inc. All rights reserved.
-//
-
-
-#import <GameController/GCExtern.h>
-#import <GameController/GCColor.h>
-#import <Foundation/Foundation.h>
-
-NS_ASSUME_NONNULL_BEGIN
-
-/**
- A controller light is an abstract representation of the light-emitting capabilities of a GCController instance.
-*/
-API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0))
-@interface GCDeviceLight : NSObject
-
-@property (nonatomic, copy) GCColor *color;
-
-- (instancetype)init NS_UNAVAILABLE;
-
-@end
-
-NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/GameController.framework/Headers/GCDualShockGamepad.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/GameController.framework/Headers/GCDualShockGamepad.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/GameController.framework/Headers/GCDualShockGamepad.h	2020-08-13 13:17:02.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/GameController.framework/Headers/GCDualShockGamepad.h	1969-12-31 19:00:00.000000000 -0500
@@ -1,26 +0,0 @@
-//
-//  GCDualShockGamepad.h
-//  GameController
-//
-//  Copyright © 2019 Apple Inc. All rights reserved.
-//
-
-#import <GameController/GCExtendedGamepad.h>
-
-/**
- The GCDualShockGamepad profile represents any supported DualShock 4 controller. 
-
- @see GCExtendedGamepad
- @see GCMotion
-*/
-API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0))
-@interface GCDualShockGamepad : GCExtendedGamepad
-
-/**
- DualShock controllers have a touchpad with a button and two-finger tracking.
-*/
-@property (nonatomic, readonly) GCControllerButtonInput *touchpadButton;
-@property (nonatomic, readonly) GCControllerDirectionPad *touchpadPrimary;
-@property (nonatomic, readonly) GCControllerDirectionPad *touchpadSecondary;
-
-@end
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/GameController.framework/Headers/GCEventViewController.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/GameController.framework/Headers/GCEventViewController.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/GameController.framework/Headers/GCEventViewController.h	2020-08-13 13:17:02.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/GameController.framework/Headers/GCEventViewController.h	2020-08-10 13:39:57.000000000 -0400
@@ -1,14 +1,10 @@
 //
 //  GCEventViewController.h
-//  GameController
+//  CoreController
 //
 //  Copyright © 2018 Apple Inc. All rights reserved.
 //
 
-#import <TargetConditionals.h>
-
-#import <Foundation/Foundation.h>
-
 #if TARGET_OS_IPHONE
 #import <UIKit/UIViewController.h>
 #else
@@ -49,6 +45,6 @@
  @see GCController
  @see UIView.userInteractionEnabled
  */
-@property (nonatomic) BOOL controllerUserInteractionEnabled;
+@property (nonatomic, assign) BOOL controllerUserInteractionEnabled;
 
 @end
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/GameController.framework/Headers/GCExtendedGamepad.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/GameController.framework/Headers/GCExtendedGamepad.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/GameController.framework/Headers/GCExtendedGamepad.h	2020-08-21 12:59:34.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/GameController.framework/Headers/GCExtendedGamepad.h	2020-08-10 13:41:32.000000000 -0400
@@ -5,9 +5,8 @@
 //  Copyright (c) 2012 Apple Inc. All rights reserved.
 //
 
-#import <GameController/GCExtern.h>
-#import <GameController/GCPhysicalInputProfile.h>
 #import <Foundation/Foundation.h>
+#import <GameController/GCExtern.h>
 
 NS_ASSUME_NONNULL_BEGIN
 
@@ -28,11 +27,8 @@
  A profile maps the hardware notion of a controller into a logical controller. One that a developer can
  design for and depend on, no matter the underlying hardware.
  */
-API_AVAILABLE(macos(10.9), ios(7.0), tvos(7.0))
-#pragma clang diagnostic push
-#pragma clang diagnostic ignored "-Wunguarded-availability"
-@interface GCExtendedGamepad : GCPhysicalInputProfile
-#pragma clang diagnostic pop
+GAMECONTROLLER_EXPORT
+@interface GCExtendedGamepad : NSObject
 
 /**
  A profile keeps a reference to the controller that this profile is mapping input from.
@@ -96,11 +92,6 @@
 @property (nonatomic, readonly, nullable) GCControllerButtonInput *buttonOptions API_AVAILABLE(macos(10.15), ios(13.0), tvos(13.0));
 
 /**
- Button home is a special menu button. If the system does not consume button home events, they will be passed to your application and should be used to enter a secondary menu, and pause the game.
-*/
-@property (nonatomic, readonly, nullable) GCControllerButtonInput *buttonHome API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));
-
-/**
  A thumbstick is a 2-axis control that is physically required to be analog. All the elements of this directional input are thus analog.
  */
 @property (nonatomic, readonly) GCControllerDirectionPad *leftThumbstick;
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/GameController.framework/Headers/GCExtendedGamepadSnapshot.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/GameController.framework/Headers/GCExtendedGamepadSnapshot.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/GameController.framework/Headers/GCExtendedGamepadSnapshot.h	2020-08-21 13:06:08.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/GameController.framework/Headers/GCExtendedGamepadSnapshot.h	2020-08-10 13:39:57.000000000 -0400
@@ -6,7 +6,6 @@
 //
 
 #import <GameController/GameController.h>
-#import <Foundation/Foundation.h>
 
 NS_ASSUME_NONNULL_BEGIN
 
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/GameController.framework/Headers/GCExtern.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/GameController.framework/Headers/GCExtern.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/GameController.framework/Headers/GCExtern.h	2020-08-13 09:33:00.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/GameController.framework/Headers/GCExtern.h	2020-08-10 13:39:57.000000000 -0400
@@ -10,3 +10,5 @@
 #else
 #define GAMECONTROLLER_EXTERN	        extern __attribute__((visibility ("default")))
 #endif
+
+#define GAMECONTROLLER_EXPORT API_AVAILABLE(macos(10.9), ios(7.0), tvos(7.0))
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/GameController.framework/Headers/GCGamepad.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/GameController.framework/Headers/GCGamepad.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/GameController.framework/Headers/GCGamepad.h	2020-08-13 13:17:02.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/GameController.framework/Headers/GCGamepad.h	2020-08-10 13:39:57.000000000 -0400
@@ -5,9 +5,8 @@
 //  Copyright (c) 2012 Apple Inc. All rights reserved.
 //
 
-#import <GameController/GCExtern.h>
-#import <GameController/GCPhysicalInputProfile.h>
 #import <Foundation/Foundation.h>
+#import <GameController/GCExtern.h>
 
 NS_ASSUME_NONNULL_BEGIN
 
@@ -27,19 +26,12 @@
  */
 
 API_DEPRECATED_WITH_REPLACEMENT("GCExtendedGamepad", macos(10.9, 10.12), ios(7.0, 10.0), tvos(7.0, 10.0))
-#pragma clang diagnostic push
-#pragma clang diagnostic ignored "-Wunguarded-availability"
-@interface GCGamepad : GCPhysicalInputProfile
-#pragma clang diagnostic pop
+@interface GCGamepad : NSObject
 
 /**
  A profile keeps a reference to the controller that this profile is mapping input from.
  */
-#if !__has_feature(objc_arc)
-@property (nonatomic, readonly, assign) GCController *controller;
-#else
 @property (nonatomic, readonly, weak) GCController *controller;
-#endif
 
 /**
  Set this block if you want to be notified when a value on a element changed. If multiple elements have changed this block will be called
@@ -49,7 +41,6 @@
  @param gamepad this gamepad that is being used to map the raw input data into logical values on controller elements such as the dpad or the buttons.
  @param element the element that has been modified.
  */
-API_DEPRECATED("GCGamepad has been deprecated", macos(10.9, 10.12), ios(7.0, 10.0), tvos(7.0, 10.0))
 typedef void (^GCGamepadValueChangedHandler)(GCGamepad *gamepad, GCControllerElement *element);
 @property (nonatomic, copy, nullable) GCGamepadValueChangedHandler valueChangedHandler;
 
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/GameController.framework/Headers/GCGamepadSnapshot.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/GameController.framework/Headers/GCGamepadSnapshot.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/GameController.framework/Headers/GCGamepadSnapshot.h	2020-08-13 13:17:02.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/GameController.framework/Headers/GCGamepadSnapshot.h	2020-08-10 13:39:57.000000000 -0400
@@ -6,7 +6,6 @@
 //
 
 #import <GameController/GameController.h>
-#import <Foundation/Foundation.h>
 
 NS_ASSUME_NONNULL_BEGIN
 
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/GameController.framework/Headers/GCInputNames.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/GameController.framework/Headers/GCInputNames.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/GameController.framework/Headers/GCInputNames.h	2020-08-13 13:17:02.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/GameController.framework/Headers/GCInputNames.h	1969-12-31 19:00:00.000000000 -0500
@@ -1,64 +0,0 @@
-//
-//  GCInputNames.h
-//  GameController
-//
-//  Copyright © 2020 Apple Inc. All rights reserved.
-//
-
-#import <Foundation/Foundation.h>
-
-#import <GameController/GCExtern.h>
-
-/**
-A set of commonly used strings that can be used to access controller buttons
- 
-@example controller.physicalInputProfile.buttons[GCInputButtonA]
- 
-@see GCController.h
-@see GCPhysicalInputProfile.h
-*/
-
-GAMECONTROLLER_EXTERN NSString *const GCInputButtonA API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));
-GAMECONTROLLER_EXTERN NSString *const GCInputButtonB API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));
-GAMECONTROLLER_EXTERN NSString *const GCInputButtonX API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));
-GAMECONTROLLER_EXTERN NSString *const GCInputButtonY API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));
-
-GAMECONTROLLER_EXTERN NSString *const GCInputDirectionPad API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));
-GAMECONTROLLER_EXTERN NSString *const GCInputLeftThumbstick API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));
-GAMECONTROLLER_EXTERN NSString *const GCInputRightThumbstick API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));
-
-GAMECONTROLLER_EXTERN NSString *const GCInputLeftShoulder API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));
-GAMECONTROLLER_EXTERN NSString *const GCInputRightShoulder API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));
-GAMECONTROLLER_EXTERN NSString *const GCInputLeftTrigger API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));
-GAMECONTROLLER_EXTERN NSString *const GCInputRightTrigger API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));
-GAMECONTROLLER_EXTERN NSString *const GCInputLeftThumbstickButton API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));
-GAMECONTROLLER_EXTERN NSString *const GCInputRightThumbstickButton API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));
-
-GAMECONTROLLER_EXTERN NSString *const GCInputButtonHome API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));
-GAMECONTROLLER_EXTERN NSString *const GCInputButtonMenu API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));
-GAMECONTROLLER_EXTERN NSString *const GCInputButtonOptions API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));
-
-/**
-A set of strings commonly used to access Xbox buttons
- 
-@example controller.physicalInputProfile.buttons[GCInputButtonPaddleOne]
- 
-@see GCController.h
-@see GCPhysicalInputProfile.h
-*/
-GAMECONTROLLER_EXTERN NSString *const GCInputXboxPaddleOne API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));
-GAMECONTROLLER_EXTERN NSString *const GCInputXboxPaddleTwo API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));
-GAMECONTROLLER_EXTERN NSString *const GCInputXboxPaddleThree API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));
-GAMECONTROLLER_EXTERN NSString *const GCInputXboxPaddleFour API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));
-
-/**
-A set of strings commonly used to access DualShock buttons
- 
-@example controller.physicalInputProfile.dpads[GCInputDualShockTouchpadOne]
- 
-@see GCController.h
-@see GCPhysicalInputProfile.h
-*/
-GAMECONTROLLER_EXTERN NSString *const GCInputDualShockTouchpadOne API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));
-GAMECONTROLLER_EXTERN NSString *const GCInputDualShockTouchpadTwo API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));
-GAMECONTROLLER_EXTERN NSString *const GCInputDualShockTouchpadButton API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/GameController.framework/Headers/GCKeyCodes.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/GameController.framework/Headers/GCKeyCodes.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/GameController.framework/Headers/GCKeyCodes.h	2020-08-21 12:56:26.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/GameController.framework/Headers/GCKeyCodes.h	1969-12-31 19:00:00.000000000 -0500
@@ -1,171 +0,0 @@
-//
-//  GCKeyCodes.h
-//  GameController
-//
-//  Copyright © 2020 Apple Inc. All rights reserved.
-//
-
-#import <GameController/GCExtern.h>
-#import <Foundation/Foundation.h>
-
-NS_ASSUME_NONNULL_BEGIN
-/**
- A set of low level key codes that can be used to access keyboard buttons
- 
- @example [keyboard.keyboardInput buttonForKeyCode:GCKeyCodeSpacebar]
- 
- @see GCKeyboardInput.h
- */
-
-typedef CFIndex GCKeyCode NS_TYPED_ENUM API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));
-
-GAMECONTROLLER_EXTERN GCKeyCode const GCKeyCodeKeyA API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));                        /* a or A */
-GAMECONTROLLER_EXTERN GCKeyCode const GCKeyCodeKeyB API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));                        /* b or B */
-GAMECONTROLLER_EXTERN GCKeyCode const GCKeyCodeKeyC API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));                        /* c or C */
-GAMECONTROLLER_EXTERN GCKeyCode const GCKeyCodeKeyD API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));                        /* d or D */
-GAMECONTROLLER_EXTERN GCKeyCode const GCKeyCodeKeyE API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));                        /* e or E */
-GAMECONTROLLER_EXTERN GCKeyCode const GCKeyCodeKeyF API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));                        /* f or F */
-GAMECONTROLLER_EXTERN GCKeyCode const GCKeyCodeKeyG API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));                        /* g or G */
-GAMECONTROLLER_EXTERN GCKeyCode const GCKeyCodeKeyH API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));                        /* h or H */
-GAMECONTROLLER_EXTERN GCKeyCode const GCKeyCodeKeyI API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));                        /* i or I */
-GAMECONTROLLER_EXTERN GCKeyCode const GCKeyCodeKeyJ API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));                        /* j or J */
-GAMECONTROLLER_EXTERN GCKeyCode const GCKeyCodeKeyK API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));                        /* k or K */
-GAMECONTROLLER_EXTERN GCKeyCode const GCKeyCodeKeyL API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));                        /* l or L */
-GAMECONTROLLER_EXTERN GCKeyCode const GCKeyCodeKeyM API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));                        /* m or M */
-GAMECONTROLLER_EXTERN GCKeyCode const GCKeyCodeKeyN API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));                        /* n or N */
-GAMECONTROLLER_EXTERN GCKeyCode const GCKeyCodeKeyO API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));                        /* o or O */
-GAMECONTROLLER_EXTERN GCKeyCode const GCKeyCodeKeyP API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));                        /* p or P */
-GAMECONTROLLER_EXTERN GCKeyCode const GCKeyCodeKeyQ API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));                        /* q or Q */
-GAMECONTROLLER_EXTERN GCKeyCode const GCKeyCodeKeyR API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));                        /* r or R */
-GAMECONTROLLER_EXTERN GCKeyCode const GCKeyCodeKeyS API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));                        /* s or S */
-GAMECONTROLLER_EXTERN GCKeyCode const GCKeyCodeKeyT API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));                        /* t or T */
-GAMECONTROLLER_EXTERN GCKeyCode const GCKeyCodeKeyU API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));                        /* u or U */
-GAMECONTROLLER_EXTERN GCKeyCode const GCKeyCodeKeyV API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));                        /* v or V */
-GAMECONTROLLER_EXTERN GCKeyCode const GCKeyCodeKeyW API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));                        /* w or W */
-GAMECONTROLLER_EXTERN GCKeyCode const GCKeyCodeKeyX API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));                        /* x or X */
-GAMECONTROLLER_EXTERN GCKeyCode const GCKeyCodeKeyY API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));                        /* y or Y */
-GAMECONTROLLER_EXTERN GCKeyCode const GCKeyCodeKeyZ API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));                        /* z or Z */
-GAMECONTROLLER_EXTERN GCKeyCode const GCKeyCodeOne API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));                         /* 1 or ! */
-GAMECONTROLLER_EXTERN GCKeyCode const GCKeyCodeTwo API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));                         /* 2 or @ */
-GAMECONTROLLER_EXTERN GCKeyCode const GCKeyCodeThree API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));                       /* 3 or # */
-GAMECONTROLLER_EXTERN GCKeyCode const GCKeyCodeFour API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));                        /* 4 or $ */
-GAMECONTROLLER_EXTERN GCKeyCode const GCKeyCodeFive API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));                        /* 5 or % */
-GAMECONTROLLER_EXTERN GCKeyCode const GCKeyCodeSix API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));                         /* 6 or ^ */
-GAMECONTROLLER_EXTERN GCKeyCode const GCKeyCodeSeven API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));                       /* 7 or & */
-GAMECONTROLLER_EXTERN GCKeyCode const GCKeyCodeEight API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));                       /* 8 or * */
-GAMECONTROLLER_EXTERN GCKeyCode const GCKeyCodeNine API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));                        /* 9 or ( */
-GAMECONTROLLER_EXTERN GCKeyCode const GCKeyCodeZero API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));                        /* 0 or ) */
-GAMECONTROLLER_EXTERN GCKeyCode const GCKeyCodeReturnOrEnter API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));               /* Return (Enter) */
-GAMECONTROLLER_EXTERN GCKeyCode const GCKeyCodeEscape API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));                      /* Escape */
-GAMECONTROLLER_EXTERN GCKeyCode const GCKeyCodeDeleteOrBackspace API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));           /* Delete (Backspace) */
-GAMECONTROLLER_EXTERN GCKeyCode const GCKeyCodeTab API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));                         /* Tab */
-GAMECONTROLLER_EXTERN GCKeyCode const GCKeyCodeSpacebar API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));                    /* Spacebar */
-GAMECONTROLLER_EXTERN GCKeyCode const GCKeyCodeHyphen API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));                      /* - or _ */
-GAMECONTROLLER_EXTERN GCKeyCode const GCKeyCodeEqualSign API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));                   /* = or + */
-GAMECONTROLLER_EXTERN GCKeyCode const GCKeyCodeOpenBracket API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));                 /* [ or { */
-GAMECONTROLLER_EXTERN GCKeyCode const GCKeyCodeCloseBracket API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));                /* ] or } */
-GAMECONTROLLER_EXTERN GCKeyCode const GCKeyCodeBackslash API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));                   /* \ or | */
-GAMECONTROLLER_EXTERN GCKeyCode const GCKeyCodeNonUSPound API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));                  /* Non-US # or _ */
-GAMECONTROLLER_EXTERN GCKeyCode const GCKeyCodeSemicolon API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));                   /* ; or : */
-GAMECONTROLLER_EXTERN GCKeyCode const GCKeyCodeQuote API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));                       /* ' or " */
-GAMECONTROLLER_EXTERN GCKeyCode const GCKeyCodeGraveAccentAndTilde API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));         /* Grave Accent and Tilde */
-GAMECONTROLLER_EXTERN GCKeyCode const GCKeyCodeComma API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));                       /* , or < */
-GAMECONTROLLER_EXTERN GCKeyCode const GCKeyCodePeriod API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));                      /* . or > */
-GAMECONTROLLER_EXTERN GCKeyCode const GCKeyCodeSlash API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));                       /* / or ? */
-GAMECONTROLLER_EXTERN GCKeyCode const GCKeyCodeCapsLock API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));                    /* Caps Lock */
-
-/* Function keys */
-GAMECONTROLLER_EXTERN GCKeyCode const GCKeyCodeF1 API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));                          /* F1 */
-GAMECONTROLLER_EXTERN GCKeyCode const GCKeyCodeF2 API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));                          /* F2 */
-GAMECONTROLLER_EXTERN GCKeyCode const GCKeyCodeF3 API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));                          /* F3 */
-GAMECONTROLLER_EXTERN GCKeyCode const GCKeyCodeF4 API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));                          /* F4 */
-GAMECONTROLLER_EXTERN GCKeyCode const GCKeyCodeF5 API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));                          /* F5 */
-GAMECONTROLLER_EXTERN GCKeyCode const GCKeyCodeF6 API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));                          /* F6 */
-GAMECONTROLLER_EXTERN GCKeyCode const GCKeyCodeF7 API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));                          /* F7 */
-GAMECONTROLLER_EXTERN GCKeyCode const GCKeyCodeF8 API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));                          /* F8 */
-GAMECONTROLLER_EXTERN GCKeyCode const GCKeyCodeF9 API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));                          /* F9 */
-GAMECONTROLLER_EXTERN GCKeyCode const GCKeyCodeF10 API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));                         /* F10 */
-GAMECONTROLLER_EXTERN GCKeyCode const GCKeyCodeF11 API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));                         /* F11 */
-GAMECONTROLLER_EXTERN GCKeyCode const GCKeyCodeF12 API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));                         /* F12 */
-
-GAMECONTROLLER_EXTERN GCKeyCode const GCKeyCodePrintScreen API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));                 /* Print Screen */
-GAMECONTROLLER_EXTERN GCKeyCode const GCKeyCodeScrollLock API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));                  /* Scroll Lock */
-GAMECONTROLLER_EXTERN GCKeyCode const GCKeyCodePause API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));                       /* Pause */
-GAMECONTROLLER_EXTERN GCKeyCode const GCKeyCodeInsert API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));                      /* Insert */
-GAMECONTROLLER_EXTERN GCKeyCode const GCKeyCodeHome API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));                        /* Home */
-GAMECONTROLLER_EXTERN GCKeyCode const GCKeyCodePageUp API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));                      /* Page Up */
-GAMECONTROLLER_EXTERN GCKeyCode const GCKeyCodeDeleteForward API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));               /* Delete Forward */
-GAMECONTROLLER_EXTERN GCKeyCode const GCKeyCodeEnd API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));                         /* End */
-GAMECONTROLLER_EXTERN GCKeyCode const GCKeyCodePageDown API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));                    /* Page Down */
-GAMECONTROLLER_EXTERN GCKeyCode const GCKeyCodeRightArrow API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));                  /* Right Arrow */
-GAMECONTROLLER_EXTERN GCKeyCode const GCKeyCodeLeftArrow API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));                   /* Left Arrow */
-GAMECONTROLLER_EXTERN GCKeyCode const GCKeyCodeDownArrow API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));                   /* Down Arrow */
-GAMECONTROLLER_EXTERN GCKeyCode const GCKeyCodeUpArrow API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));                     /* Up Arrow */
-
-/* Keypad (numpad) keys */
-GAMECONTROLLER_EXTERN GCKeyCode const GCKeyCodeKeypadNumLock API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));               /* Keypad NumLock or Clear */
-GAMECONTROLLER_EXTERN GCKeyCode const GCKeyCodeKeypadSlash API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));                 /* Keypad / */
-GAMECONTROLLER_EXTERN GCKeyCode const GCKeyCodeKeypadAsterisk API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));              /* Keypad * */
-GAMECONTROLLER_EXTERN GCKeyCode const GCKeyCodeKeypadHyphen API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));                /* Keypad - */
-GAMECONTROLLER_EXTERN GCKeyCode const GCKeyCodeKeypadPlus API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));                  /* Keypad + */
-GAMECONTROLLER_EXTERN GCKeyCode const GCKeyCodeKeypadEnter API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));                 /* Keypad Enter */
-GAMECONTROLLER_EXTERN GCKeyCode const GCKeyCodeKeypad1 API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));                     /* Keypad 1 or End */
-GAMECONTROLLER_EXTERN GCKeyCode const GCKeyCodeKeypad2 API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));                     /* Keypad 2 or Down Arrow */
-GAMECONTROLLER_EXTERN GCKeyCode const GCKeyCodeKeypad3 API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));                     /* Keypad 3 or Page Down */
-GAMECONTROLLER_EXTERN GCKeyCode const GCKeyCodeKeypad4 API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));                     /* Keypad 4 or Left Arrow */
-GAMECONTROLLER_EXTERN GCKeyCode const GCKeyCodeKeypad5 API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));                     /* Keypad 5 */
-GAMECONTROLLER_EXTERN GCKeyCode const GCKeyCodeKeypad6 API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));                     /* Keypad 6 or Right Arrow */
-GAMECONTROLLER_EXTERN GCKeyCode const GCKeyCodeKeypad7 API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));                     /* Keypad 7 or Home */
-GAMECONTROLLER_EXTERN GCKeyCode const GCKeyCodeKeypad8 API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));                     /* Keypad 8 or Up Arrow */
-GAMECONTROLLER_EXTERN GCKeyCode const GCKeyCodeKeypad9 API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));                     /* Keypad 9 or Page Up */
-GAMECONTROLLER_EXTERN GCKeyCode const GCKeyCodeKeypad0 API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));                     /* Keypad 0 or Insert */
-GAMECONTROLLER_EXTERN GCKeyCode const GCKeyCodeKeypadPeriod API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));                /* Keypad . or Delete */
-GAMECONTROLLER_EXTERN GCKeyCode const GCKeyCodeKeypadEqualSign API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));             /* Keypad = */
-GAMECONTROLLER_EXTERN GCKeyCode const GCKeyCodeNonUSBackslash API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));              /* Non-US \ or | */
-
-GAMECONTROLLER_EXTERN GCKeyCode const GCKeyCodeApplication API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));                 /* Application */
-GAMECONTROLLER_EXTERN GCKeyCode const GCKeyCodePower API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));                       /* Power */
-
-GAMECONTROLLER_EXTERN GCKeyCode const GCKeyCodeInternational1 API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));              /* International1 */
-GAMECONTROLLER_EXTERN GCKeyCode const GCKeyCodeInternational2 API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));              /* International2 */
-GAMECONTROLLER_EXTERN GCKeyCode const GCKeyCodeInternational3 API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));              /* International3 */
-GAMECONTROLLER_EXTERN GCKeyCode const GCKeyCodeInternational4 API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));              /* International4 */
-GAMECONTROLLER_EXTERN GCKeyCode const GCKeyCodeInternational5 API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));              /* International5 */
-GAMECONTROLLER_EXTERN GCKeyCode const GCKeyCodeInternational6 API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));              /* International6 */
-GAMECONTROLLER_EXTERN GCKeyCode const GCKeyCodeInternational7 API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));              /* International7 */
-GAMECONTROLLER_EXTERN GCKeyCode const GCKeyCodeInternational8 API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));              /* International8 */
-GAMECONTROLLER_EXTERN GCKeyCode const GCKeyCodeInternational9 API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));              /* International9 */
-
-/* LANG1: On Apple keyboard for Japanese, this is the kana switch (かな) key */
-/* On Korean keyboards, this is the Hangul/English toggle key. */
-GAMECONTROLLER_EXTERN GCKeyCode const GCKeyCodeLANG1 API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));                       /* LANG1 */
-
-/* LANG2: On Apple keyboards for Japanese, this is the alphanumeric (英数) key */
-/* On Korean keyboards, this is the Hanja conversion key. */
-GAMECONTROLLER_EXTERN GCKeyCode const GCKeyCodeLANG2 API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));                       /* LANG2 */
-
-/* LANG3: Defines the Katakana key for Japanese USB word-processing keyboards. */
-GAMECONTROLLER_EXTERN GCKeyCode const GCKeyCodeLANG3 API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));                       /* LANG3 */
-
-/* LANG4: Defines the Hiragana key for Japanese USB word-processing keyboards. */
-GAMECONTROLLER_EXTERN GCKeyCode const GCKeyCodeLANG4 API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));                       /* LANG4 */
-
-/* LANG5: Defines the Zenkaku/Hankaku key for Japanese USB word-processing keyboards. */
-GAMECONTROLLER_EXTERN GCKeyCode const GCKeyCodeLANG5 API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));                       /* LANG5 */
-
-/* LANG6-9: Reserved for language-specific functions, such as Front End Processors and Input Method Editors. */
-GAMECONTROLLER_EXTERN GCKeyCode const GCKeyCodeLANG6 API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));                       /* LANG6 */
-GAMECONTROLLER_EXTERN GCKeyCode const GCKeyCodeLANG7 API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));                       /* LANG7 */
-GAMECONTROLLER_EXTERN GCKeyCode const GCKeyCodeLANG8 API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));                       /* LANG8 */
-GAMECONTROLLER_EXTERN GCKeyCode const GCKeyCodeLANG9 API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));                       /* LANG9 */
-
-GAMECONTROLLER_EXTERN GCKeyCode const GCKeyCodeLeftControl API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));                 /* Left Control */
-GAMECONTROLLER_EXTERN GCKeyCode const GCKeyCodeLeftShift API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));                   /* Left Shift */
-GAMECONTROLLER_EXTERN GCKeyCode const GCKeyCodeLeftAlt API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));                     /* Left Alt */
-GAMECONTROLLER_EXTERN GCKeyCode const GCKeyCodeLeftGUI API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));                     /* Left GUI */
-GAMECONTROLLER_EXTERN GCKeyCode const GCKeyCodeRightControl API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));                /* Right Control */
-GAMECONTROLLER_EXTERN GCKeyCode const GCKeyCodeRightShift API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));                  /* Right Shift */
-GAMECONTROLLER_EXTERN GCKeyCode const GCKeyCodeRightAlt API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));                    /* Right Alt */
-GAMECONTROLLER_EXTERN GCKeyCode const GCKeyCodeRightGUI API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));                    /* Right GUI */
-
-NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/GameController.framework/Headers/GCKeyNames.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/GameController.framework/Headers/GCKeyNames.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/GameController.framework/Headers/GCKeyNames.h	2020-08-21 12:59:35.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/GameController.framework/Headers/GCKeyNames.h	1969-12-31 19:00:00.000000000 -0500
@@ -1,169 +0,0 @@
-//
-//  GCKeys.h
-//  GameController
-//
-//  Copyright © 2020 Apple Inc. All rights reserved.
-//
-#import <GameController/GCExtern.h>
-#import <Foundation/Foundation.h>
-
-NS_ASSUME_NONNULL_BEGIN
-
-/**
-A set of strings that can be used to access keyboard buttons
- 
- @example keyboard.physicalInputProfile.buttons[GCKeySpacebar]
- 
-@see GCKeyboardInput.h
-@see GCPhysicalInputProfile.h
-*/
-
-GAMECONTROLLER_EXTERN NSString *const GCKeyA API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));                           /* a or A */
-GAMECONTROLLER_EXTERN NSString *const GCKeyB API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));                           /* b or B */
-GAMECONTROLLER_EXTERN NSString *const GCKeyC API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));                           /* c or C */
-GAMECONTROLLER_EXTERN NSString *const GCKeyD API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));                           /* d or D */
-GAMECONTROLLER_EXTERN NSString *const GCKeyE API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));                           /* e or E */
-GAMECONTROLLER_EXTERN NSString *const GCKeyF API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));                           /* f or F */
-GAMECONTROLLER_EXTERN NSString *const GCKeyG API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));                           /* g or G */
-GAMECONTROLLER_EXTERN NSString *const GCKeyH API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));                           /* h or H */
-GAMECONTROLLER_EXTERN NSString *const GCKeyI API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));                           /* i or I */
-GAMECONTROLLER_EXTERN NSString *const GCKeyJ API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));                           /* j or J */
-GAMECONTROLLER_EXTERN NSString *const GCKeyK API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));                           /* k or K */
-GAMECONTROLLER_EXTERN NSString *const GCKeyL API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));                           /* l or L */
-GAMECONTROLLER_EXTERN NSString *const GCKeyM API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));                           /* m or M */
-GAMECONTROLLER_EXTERN NSString *const GCKeyN API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));                           /* n or N */
-GAMECONTROLLER_EXTERN NSString *const GCKeyO API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));                           /* o or O */
-GAMECONTROLLER_EXTERN NSString *const GCKeyP API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));                           /* p or P */
-GAMECONTROLLER_EXTERN NSString *const GCKeyQ API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));                           /* q or Q */
-GAMECONTROLLER_EXTERN NSString *const GCKeyR API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));                           /* r or R */
-GAMECONTROLLER_EXTERN NSString *const GCKeyS API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));                           /* s or S */
-GAMECONTROLLER_EXTERN NSString *const GCKeyT API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));                           /* t or T */
-GAMECONTROLLER_EXTERN NSString *const GCKeyU API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));                           /* u or U */
-GAMECONTROLLER_EXTERN NSString *const GCKeyV API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));                           /* v or V */
-GAMECONTROLLER_EXTERN NSString *const GCKeyW API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));                           /* w or W */
-GAMECONTROLLER_EXTERN NSString *const GCKeyX API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));                           /* x or X */
-GAMECONTROLLER_EXTERN NSString *const GCKeyY API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));                           /* y or Y */
-GAMECONTROLLER_EXTERN NSString *const GCKeyZ API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));                           /* z or Z */
-GAMECONTROLLER_EXTERN NSString *const GCKeyOne API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));                         /* 1 or ! */
-GAMECONTROLLER_EXTERN NSString *const GCKeyTwo API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));                         /* 2 or @ */
-GAMECONTROLLER_EXTERN NSString *const GCKeyThree API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));                       /* 3 or # */
-GAMECONTROLLER_EXTERN NSString *const GCKeyFour API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));                        /* 4 or $ */
-GAMECONTROLLER_EXTERN NSString *const GCKeyFive API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));                        /* 5 or % */
-GAMECONTROLLER_EXTERN NSString *const GCKeySix API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));                         /* 6 or ^ */
-GAMECONTROLLER_EXTERN NSString *const GCKeySeven API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));                       /* 7 or & */
-GAMECONTROLLER_EXTERN NSString *const GCKeyEight API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));                       /* 8 or * */
-GAMECONTROLLER_EXTERN NSString *const GCKeyNine API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));                        /* 9 or ( */
-GAMECONTROLLER_EXTERN NSString *const GCKeyZero API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));                        /* 0 or ) */
-GAMECONTROLLER_EXTERN NSString *const GCKeyReturnOrEnter API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));               /* Return (Enter) */
-GAMECONTROLLER_EXTERN NSString *const GCKeyEscape API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));                      /* Escape */
-GAMECONTROLLER_EXTERN NSString *const GCKeyDeleteOrBackspace API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));           /* Delete (Backspace) */
-GAMECONTROLLER_EXTERN NSString *const GCKeyTab API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));                         /* Tab */
-GAMECONTROLLER_EXTERN NSString *const GCKeySpacebar API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));                    /* Spacebar */
-GAMECONTROLLER_EXTERN NSString *const GCKeyHyphen API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));                      /* - or _ */
-GAMECONTROLLER_EXTERN NSString *const GCKeyEqualSign API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));                   /* = or + */
-GAMECONTROLLER_EXTERN NSString *const GCKeyOpenBracket API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));                 /* [ or { */
-GAMECONTROLLER_EXTERN NSString *const GCKeyCloseBracket API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));                /* ] or } */
-GAMECONTROLLER_EXTERN NSString *const GCKeyBackslash API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));                   /* \ or | */
-GAMECONTROLLER_EXTERN NSString *const GCKeyNonUSPound API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));                  /* Non-US # or _ */
-GAMECONTROLLER_EXTERN NSString *const GCKeySemicolon API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));                   /* ; or : */
-GAMECONTROLLER_EXTERN NSString *const GCKeyQuote API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));                       /* ' or " */
-GAMECONTROLLER_EXTERN NSString *const GCKeyGraveAccentAndTilde API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));         /* Grave Accent and Tilde */
-GAMECONTROLLER_EXTERN NSString *const GCKeyComma API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));                       /* , or < */
-GAMECONTROLLER_EXTERN NSString *const GCKeyPeriod API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));                      /* . or > */
-GAMECONTROLLER_EXTERN NSString *const GCKeySlash API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));                       /* / or ? */
-GAMECONTROLLER_EXTERN NSString *const GCKeyCapsLock API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));                    /* Caps Lock */
-
-/* Function keys */
-GAMECONTROLLER_EXTERN NSString *const GCKeyF1 API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));                          /* F1 */
-GAMECONTROLLER_EXTERN NSString *const GCKeyF2 API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));                          /* F2 */
-GAMECONTROLLER_EXTERN NSString *const GCKeyF3 API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));                          /* F3 */
-GAMECONTROLLER_EXTERN NSString *const GCKeyF4 API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));                          /* F4 */
-GAMECONTROLLER_EXTERN NSString *const GCKeyF5 API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));                          /* F5 */
-GAMECONTROLLER_EXTERN NSString *const GCKeyF6 API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));                          /* F6 */
-GAMECONTROLLER_EXTERN NSString *const GCKeyF7 API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));                          /* F7 */
-GAMECONTROLLER_EXTERN NSString *const GCKeyF8 API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));                          /* F8 */
-GAMECONTROLLER_EXTERN NSString *const GCKeyF9 API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));                          /* F9 */
-GAMECONTROLLER_EXTERN NSString *const GCKeyF10 API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));                         /* F10 */
-GAMECONTROLLER_EXTERN NSString *const GCKeyF11 API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));                         /* F11 */
-GAMECONTROLLER_EXTERN NSString *const GCKeyF12 API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));                         /* F12 */
-GAMECONTROLLER_EXTERN NSString *const GCKeyPrintScreen API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));                 /* Print Screen */
-GAMECONTROLLER_EXTERN NSString *const GCKeyScrollLock API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));                  /* Scroll Lock */
-GAMECONTROLLER_EXTERN NSString *const GCKeyPause API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));                       /* Pause */
-GAMECONTROLLER_EXTERN NSString *const GCKeyInsert API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));                      /* Insert */
-GAMECONTROLLER_EXTERN NSString *const GCKeyHome API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));                        /* Home */
-GAMECONTROLLER_EXTERN NSString *const GCKeyPageUp API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));                      /* Page Up */
-GAMECONTROLLER_EXTERN NSString *const GCKeyDeleteForward API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));               /* Delete Forward */
-GAMECONTROLLER_EXTERN NSString *const GCKeyEnd API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));                         /* End */
-GAMECONTROLLER_EXTERN NSString *const GCKeyPageDown API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));                    /* Page Down */
-GAMECONTROLLER_EXTERN NSString *const GCKeyRightArrow API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));                  /* Right Arrow */
-GAMECONTROLLER_EXTERN NSString *const GCKeyLeftArrow API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));                   /* Left Arrow */
-GAMECONTROLLER_EXTERN NSString *const GCKeyDownArrow API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));                   /* Down Arrow */
-GAMECONTROLLER_EXTERN NSString *const GCKeyUpArrow API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));                     /* Up Arrow */
-
-/* Keypad (numpad) keys */
-GAMECONTROLLER_EXTERN NSString *const GCKeyKeypadNumLock API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));               /* Keypad NumLock or Clear */
-GAMECONTROLLER_EXTERN NSString *const GCKeyKeypadSlash API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));                 /* Keypad / */
-GAMECONTROLLER_EXTERN NSString *const GCKeyKeypadAsterisk API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));              /* Keypad * */
-GAMECONTROLLER_EXTERN NSString *const GCKeyKeypadHyphen API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));                /* Keypad - */
-GAMECONTROLLER_EXTERN NSString *const GCKeyKeypadPlus API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));                  /* Keypad + */
-GAMECONTROLLER_EXTERN NSString *const GCKeyKeypadEnter API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));                 /* Keypad Enter */
-GAMECONTROLLER_EXTERN NSString *const GCKeyKeypad1 API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));                     /* Keypad 1 or End */
-GAMECONTROLLER_EXTERN NSString *const GCKeyKeypad2 API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));                     /* Keypad 2 or Down Arrow */
-GAMECONTROLLER_EXTERN NSString *const GCKeyKeypad3 API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));                     /* Keypad 3 or Page Down */
-GAMECONTROLLER_EXTERN NSString *const GCKeyKeypad4 API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));                     /* Keypad 4 or Left Arrow */
-GAMECONTROLLER_EXTERN NSString *const GCKeyKeypad5 API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));                     /* Keypad 5 */
-GAMECONTROLLER_EXTERN NSString *const GCKeyKeypad6 API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));                     /* Keypad 6 or Right Arrow */
-GAMECONTROLLER_EXTERN NSString *const GCKeyKeypad7 API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));                     /* Keypad 7 or Home */
-GAMECONTROLLER_EXTERN NSString *const GCKeyKeypad8 API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));                     /* Keypad 8 or Up Arrow */
-GAMECONTROLLER_EXTERN NSString *const GCKeyKeypad9 API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));                     /* Keypad 9 or Page Up */
-GAMECONTROLLER_EXTERN NSString *const GCKeyKeypad0 API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));                     /* Keypad 0 or Insert */
-GAMECONTROLLER_EXTERN NSString *const GCKeyKeypadPeriod API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));                /* Keypad . or Delete */
-GAMECONTROLLER_EXTERN NSString *const GCKeyKeypadEqualSign API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));             /* Keypad = */
-GAMECONTROLLER_EXTERN NSString *const GCKeyNonUSBackslash API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));              /* Non-US \ or | */
-
-GAMECONTROLLER_EXTERN NSString *const GCKeyApplication API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));                 /* Application */
-GAMECONTROLLER_EXTERN NSString *const GCKeyPower API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));                       /* Power */
-
-GAMECONTROLLER_EXTERN NSString *const GCKeyInternational1 API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));              /* International1 */
-GAMECONTROLLER_EXTERN NSString *const GCKeyInternational2 API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));              /* International2 */
-GAMECONTROLLER_EXTERN NSString *const GCKeyInternational3 API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));              /* International3 */
-GAMECONTROLLER_EXTERN NSString *const GCKeyInternational4 API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));              /* International4 */
-GAMECONTROLLER_EXTERN NSString *const GCKeyInternational5 API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));              /* International5 */
-GAMECONTROLLER_EXTERN NSString *const GCKeyInternational6 API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));              /* International6 */
-GAMECONTROLLER_EXTERN NSString *const GCKeyInternational7 API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));              /* International7 */
-GAMECONTROLLER_EXTERN NSString *const GCKeyInternational8 API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));              /* International8 */
-GAMECONTROLLER_EXTERN NSString *const GCKeyInternational9 API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));              /* International9 */
-
-/* LANG1: On Apple keyboard for Japanese, this is the kana switch (かな) key */
-/* On Korean keyboards, this is the Hangul/English toggle key. */
-GAMECONTROLLER_EXTERN NSString *const GCKeyLANG1 API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));                       /* LANG1 */
-
-/* LANG2: On Apple keyboards for Japanese, this is the alphanumeric (英数) key */
-/* On Korean keyboards, this is the Hanja conversion key. */
-GAMECONTROLLER_EXTERN NSString *const GCKeyLANG2 API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));                       /* LANG2 */
-
-/* LANG3: Defines the Katakana key for Japanese USB word-processing keyboards. */
-GAMECONTROLLER_EXTERN NSString *const GCKeyLANG3 API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));                       /* LANG3 */
-
-/* LANG4: Defines the Hiragana key for Japanese USB word-processing keyboards. */
-GAMECONTROLLER_EXTERN NSString *const GCKeyLANG4 API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));                       /* LANG4 */
-
-/* LANG5: Defines the Zenkaku/Hankaku key for Japanese USB word-processing keyboards. */
-GAMECONTROLLER_EXTERN NSString *const GCKeyLANG5 API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));                       /* LANG5 */
-
-/* LANG6-9: Reserved for language-specific functions, such as Front End Processors and Input Method Editors. */
-GAMECONTROLLER_EXTERN NSString *const GCKeyLANG6 API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));                       /* LANG6 */
-GAMECONTROLLER_EXTERN NSString *const GCKeyLANG7 API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));                       /* LANG7 */
-GAMECONTROLLER_EXTERN NSString *const GCKeyLANG8 API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));                       /* LANG8 */
-GAMECONTROLLER_EXTERN NSString *const GCKeyLANG9 API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));                       /* LANG9 */
-
-GAMECONTROLLER_EXTERN NSString *const GCKeyLeftControl API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));                 /* Left Control */
-GAMECONTROLLER_EXTERN NSString *const GCKeyLeftShift API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));                   /* Left Shift */
-GAMECONTROLLER_EXTERN NSString *const GCKeyLeftAlt API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));                     /* Left Alt */
-GAMECONTROLLER_EXTERN NSString *const GCKeyLeftGUI API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));                     /* Left GUI */
-GAMECONTROLLER_EXTERN NSString *const GCKeyRightControl API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));                /* Right Control */
-GAMECONTROLLER_EXTERN NSString *const GCKeyRightShift API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));                  /* Right Shift */
-GAMECONTROLLER_EXTERN NSString *const GCKeyRightAlt API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));                    /* Right Alt */
-GAMECONTROLLER_EXTERN NSString *const GCKeyRightGUI API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));                    /* Right GUI */
-
-NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/GameController.framework/Headers/GCKeyboard.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/GameController.framework/Headers/GCKeyboard.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/GameController.framework/Headers/GCKeyboard.h	2020-08-13 13:17:02.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/GameController.framework/Headers/GCKeyboard.h	1969-12-31 19:00:00.000000000 -0500
@@ -1,55 +0,0 @@
-//
-//  GCKeyboard.h
-//  GameController
-//
-//  Copyright © 2020 Apple Inc. All rights reserved.
-//
-
-#import <GameController/GameController.h>
-#import <GameController/GCExtern.h>
-
-#import <Foundation/Foundation.h>
-
-NS_ASSUME_NONNULL_BEGIN
-
-/**
- Use these constants with NSNotificationCenter to listen to connection and disconnection events
- 
- Use GCKeyboardDidConnectNotification for observing keyboard connection
- Use GCKeyboardDidDisconnectNotification for observing keyboard disconnection
- 
- The 'object' property of the notification will contain the GCKeyboard that was connected or disconnected.
- 
- @see NSNotificationCetner
- @note All connected keyboards are coalesced into one keyboard object, so notification about connection/disconnection will only be delivered once until last keyboard disconnects.
- */
-GAMECONTROLLER_EXTERN NSString *const GCKeyboardDidConnectNotification API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));
-GAMECONTROLLER_EXTERN NSString *const GCKeyboardDidDisconnectNotification API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));
-
-/**
- GCKeyboard is available to an application that links to GameController.framework
- There are 2 ways to access keyboard paired to the system:
- 1: Querying for the coalescedKeyboard using [GCKeyboard coalescedKeyboard]
- 2: Registering for Connection/Disconnection notifications from NSNotificationCenter
- 
- @note All connected keyboards are coalesced into one keyboard object, so notification about connection/disconnection will only be delivered once.
- */
-API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0))
-@interface GCKeyboard : NSObject<GCDevice>
-
-/**
- Unlike GCController GCKeyboard only has one input profile.
- 
- This profile allows you to query buttons and button state
- */
-@property (nonatomic, strong, readonly, nullable) GCKeyboardInput *keyboardInput API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));
-
-/**
- Keyboard object that represents all keyboards connected to the device
- Should be used to query key states every time input needs to be handled
- */
-@property (class, atomic, strong, readonly, nullable) GCKeyboard *coalescedKeyboard API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));
-
-@end
-
-NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/GameController.framework/Headers/GCKeyboardInput.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/GameController.framework/Headers/GCKeyboardInput.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/GameController.framework/Headers/GCKeyboardInput.h	2020-08-13 13:17:02.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/GameController.framework/Headers/GCKeyboardInput.h	1969-12-31 19:00:00.000000000 -0500
@@ -1,49 +0,0 @@
-//
-//  GCKeyboardInput.h
-//  GameController
-//
-//  Copyright © 2020 Apple Inc. All rights reserved.
-//
-
-#import <GameController/GCExtern.h>
-#import <GameController/GCPhysicalInputProfile.h>
-#import <Foundation/Foundation.h>
-
-NS_ASSUME_NONNULL_BEGIN
-
-/**
- Keyboard profile. Contains the current state of buttons specified in GCKeyCodes.h.
-        
- GCKeyboardInput is designed primarly for input polling. For the best text input experience, UIKit/AppKit usage is recommended.
- */
-API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0))
-@interface GCKeyboardInput : GCPhysicalInputProfile
-
-/**
- Set this block if you want to be notified when a value of a key changed. If multiple keys have changed this block will be called
-cd  for each key that changed.
- 
- @param keyboard this keyboard that is being used to map the raw input data into logical values on keyboard keys.
- @param key the key that has been modified
- @param pressed the state of the key at the moment of block calling
- */
-typedef void (^GCKeyboardValueChangedHandler)(GCKeyboardInput *keyboard, GCDeviceButtonInput *key, GCKeyCode keyCode, BOOL pressed);
-@property (nonatomic, copy, nullable) GCKeyboardValueChangedHandler keyChangedHandler;
-
-/**
- Before querying any key for a value it might be useful to check if any key is actually pressed
- */
-@property (nonatomic, readonly, getter = isAnyKeyPressed) BOOL anyKeyPressed;
-
-/**
- Alongside general subscript notation of GCPhysicalInputProfile keys can be accessed using this method.
- 
- @example [keyboard buttonForKey:GCKeyCode.UpArrow] == keyboard[GCKeyUpArrow]
- @param code is a low level key code that can be used for accessing a keyboard button.
- @note Full list of supported key constants can be found in GCKeyCodes.h and GCKeyNames.h
- */
-- (GCDeviceButtonInput * _Nullable)buttonForKeyCode:(GCKeyCode)code;
-
-@end
-
-NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/GameController.framework/Headers/GCMicroGamepad.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/GameController.framework/Headers/GCMicroGamepad.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/GameController.framework/Headers/GCMicroGamepad.h	2020-08-21 13:06:07.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/GameController.framework/Headers/GCMicroGamepad.h	2020-08-10 13:41:32.000000000 -0400
@@ -5,9 +5,8 @@
 //  Copyright (c) 2014 Apple Inc. All rights reserved.
 //
 
-#import <GameController/GCExtern.h>
-#import <GameController/GCPhysicalInputProfile.h>
 #import <Foundation/Foundation.h>
+#import <GameController/GCExtern.h>
 
 NS_ASSUME_NONNULL_BEGIN
 
@@ -26,10 +25,7 @@
  and depend on, no matter the underlying hardware.
  */
 API_AVAILABLE(macos(10.11), ios(9.0), tvos(9.0))
-#pragma clang diagnostic push
-#pragma clang diagnostic ignored "-Wunguarded-availability"
-@interface GCMicroGamepad : GCPhysicalInputProfile
-#pragma clang diagnostic pop
+@interface GCMicroGamepad : NSObject
 
 /**
  A profile keeps a reference to the controller that this profile is mapping input from.
@@ -66,14 +62,14 @@
 /**
  Optionally analog in the Micro profile. All the elements of this directional input are either analog or digital.
  */
-@property (nonatomic, readonly, strong) GCControllerDirectionPad *dpad;
+@property (nonatomic, readonly, retain) GCControllerDirectionPad *dpad;
 
 /**
  The Micro profile has two buttons that are optionally analog in the Micro profile.
  Button A is the primary action button, it indicates affirmative action and should be used to advance in menus
  or perform the primary action in gameplay.
  */
-@property (nonatomic, readonly, strong) GCControllerButtonInput *buttonA;
+@property (nonatomic, readonly, retain) GCControllerButtonInput *buttonA;
 
 /**
  Button X is the secondary action button, it indicates an alternate affirmative action and should be used to perform
@@ -83,7 +79,7 @@
  used to present menu content or to retreat in a menu flow.
  @see buttonA
  */
-@property (nonatomic, readonly, strong) GCControllerButtonInput *buttonX;
+@property (nonatomic, readonly, retain) GCControllerButtonInput *buttonX;
 
 /**
  Button menu is the primary menu button, and should be used to enter the main menu and pause the game.
@@ -99,14 +95,14 @@
  
  The default value for this property is NO, meaning a sliding window is used for the dpad.
  */
-@property (nonatomic) BOOL reportsAbsoluteDpadValues;
+@property (nonatomic, assign) BOOL reportsAbsoluteDpadValues;
 
 /**
  Allows the Micro profile to monitor the orientation of the controller, if the controller is positioned in landscape orientation, D-pad input values will be transposed 90 degrees to match the new orientation.
  
  The default value for this property is NO.
  */
-@property (nonatomic) BOOL allowsRotation;
+@property (nonatomic, assign) BOOL allowsRotation;
 
 /**
  Sets the state vector of the micro gamepad to a copy of the input micro gamepad's state vector.
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/GameController.framework/Headers/GCMicroGamepadSnapshot.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/GameController.framework/Headers/GCMicroGamepadSnapshot.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/GameController.framework/Headers/GCMicroGamepadSnapshot.h	2020-08-13 13:17:02.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/GameController.framework/Headers/GCMicroGamepadSnapshot.h	2020-08-10 13:39:57.000000000 -0400
@@ -6,7 +6,6 @@
 //
 
 #import <GameController/GameController.h>
-#import <Foundation/Foundation.h>
 
 NS_ASSUME_NONNULL_BEGIN
 
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/GameController.framework/Headers/GCMotion.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/GameController.framework/Headers/GCMotion.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/GameController.framework/Headers/GCMotion.h	2020-08-21 13:06:07.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/GameController.framework/Headers/GCMotion.h	2020-08-10 13:39:57.000000000 -0400
@@ -103,7 +103,7 @@
  @see GCController
  */
 #if !__has_feature(objc_arc)
-@property (nonatomic, readonly, weak) GCController *controller;
+@property (nonatomic, readonly, assign) GCController *controller;
 #else
 @property (nonatomic, readonly, weak) GCController *controller;
 #endif
@@ -115,96 +115,45 @@
 @property (nonatomic, copy, nullable) GCMotionValueChangedHandler valueChangedHandler;
 
 /**
- If this property is returns YES, you are responsible for setting sensorsActive to YES when you need motion data from the controller.
- 
- Some controllers, such as the Siri Remote, automatically activate and deactivate motion sensors. In such a case, this property
- will return NO.
- 
- @see sensorsActive
- */
-@property (nonatomic, readonly) BOOL sensorsRequireManualActivation API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));
-
-/**
- Set this property to YES when you wish to receive motion data from the controller. When you set this property to NO, the motion sensors
- will be disabled and the GCMotion profile will not be updated.
- 
- @note It is highly recommended that you only enable sensor during the period of time you directly need motion data. Motion sensors
- can drain controller battery, device battery, and needlessly consume Bluetooth bandwidth.
- 
- @see sensorsRequireManualActivation
-*/
-@property (nonatomic) BOOL sensorsActive API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));
-
-/**
- Returns YES if the controller is capable of reporting gravity and user acceleration separately.
- 
- @note Some controllers do not separate gravity from user acceleration, and only report the total acceleration of the controller.
- Query whether the connected controller has the ability to separate gravity and user acceleration, and it doesn’t, use acceleration instead.
- 
- @see acceleration
-*/
-@property (nonatomic, readonly) BOOL hasGravityAndUserAcceleration API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));
-
-/**
  The gravity vector expressed in the controller's reference frame.
  
  Note that the total acceleration of the controller is equal to gravity plus userAcceleration.
  
  @see userAcceleration
- @see acceleration
  */
-@property (nonatomic, readonly) GCAcceleration gravity;
+@property (nonatomic, assign, readonly) GCAcceleration gravity;
 
 /**
  The acceleration that the user is giving to the controller.
  
  Note that the total acceleration of the controller is equal to gravity plus userAcceleration.
  
- @see gravity
- @see acceleration
- */
-@property (nonatomic, readonly) GCAcceleration userAcceleration;
-
-/**
- The total acceleration of the controller.
-
- @see gravity
  @see userAcceleration
  */
-@property (nonatomic, readonly) GCAcceleration acceleration API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));
+@property (nonatomic, assign, readonly) GCAcceleration userAcceleration;
 
 /**
  The controller generating the motion data has sensors that can accurately determine the current attitude and rotation rate. If this is enabled the motion data for attitude and rotation rate are usable for inputs.
  */
-@property (nonatomic, readonly) BOOL hasAttitudeAndRotationRate API_DEPRECATED("hasAttitudeAndRotationRate has been deprecated, use -hasAttitude and -hasRotationRate instead", macos(10.13, 11.0), ios(11.0, 14.0), tvos(11.0, 14.0));
-
-/**
- The controller generating the motion data has sensors that can accurately determine the current attitude. If this is enabled the motion data for attitude is usable for inputs.
- */
-@property (nonatomic, readonly) BOOL hasAttitude API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));
-
-/**
- The controller generating the motion data has sensors that can accurately determine the current rotation rate. If this is enabled the motion data for rotation rate is usable for inputs.
- */
-@property (nonatomic, readonly) BOOL hasRotationRate API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));
+@property (nonatomic, assign, readonly) BOOL hasAttitudeAndRotationRate API_AVAILABLE(macos(10.13), ios(11.0), tvos(11.0));
 
 /**
  The current attitude of the controller.
  
  @note Remotes without accurate attitude and rotation rate can not determine a stable attitude so the values will be (0,0,0,1) at all times.
- @see hasAttitude
+ @see hasAttitudeAndRotationRate
  @see GCMicroGamepad
  */
-@property (nonatomic, readonly) GCQuaternion attitude API_AVAILABLE(macos(10.13), ios(11.0), tvos(11.0));
+@property (nonatomic, assign, readonly) GCQuaternion attitude API_AVAILABLE(macos(10.13), ios(11.0), tvos(11.0));
 
 /**
  The current rotation rate of the controller.
  
  @note Remotes without accurate attitude and rotation rate can not determine a stable rotation rate so the values will be (0,0,0) at all times.
- @see hasRotationRate
+ @see hasAttitudeAndRotationRate
  @see GCMicroGamepad
  */
-@property (nonatomic, readonly) GCRotationRate rotationRate API_AVAILABLE(macos(10.13), ios(11.0), tvos(11.0));
+@property (nonatomic, assign, readonly) GCRotationRate rotationRate API_AVAILABLE(macos(10.13), ios(11.0), tvos(11.0));
 
 /**
  Sets the gravity vector expressed in the controller's reference frame.
@@ -223,14 +172,6 @@
 - (void)setUserAcceleration:(GCAcceleration)userAcceleration API_AVAILABLE(macos(10.15), ios(13.0), tvos(13.0));
 
 /**
- Sets the acceleration that the user is giving to the controller.
- 
- @note If the controller's snapshot flag is set to NO, this method has no effect.
- @see userAcceleration
- */
-- (void)setAcceleration:(GCAcceleration)acceleration API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));
-
-/**
  Sets the current rotation rate of the controller.
  
  @note If the controller's snapshot flag is set to NO, this method has no effect.
@@ -252,7 +193,7 @@
  @note If the controller's snapshot flag is set to NO, this method has no effect.
  @see GCController.snapshot
  */
-- (void)setStateFromMotion:(GCMotion *)motion API_AVAILABLE(macos(10.15), ios(13.0), tvos(13.0));
+- (void) setStateFromMotion:(GCMotion *)motion API_AVAILABLE(macos(10.15), ios(13.0), tvos(13.0));
 
 @end
 
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/GameController.framework/Headers/GCMouse.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/GameController.framework/Headers/GCMouse.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/GameController.framework/Headers/GCMouse.h	2020-08-13 13:17:02.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/GameController.framework/Headers/GCMouse.h	1969-12-31 19:00:00.000000000 -0500
@@ -1,95 +0,0 @@
-//
-//  GCMouse.h
-//  GameController
-//
-//  Copyright © 2020 Apple Inc. All rights reserved.
-//
-
-#import <GameController/GameController.h>
-#import <GameController/GCExtern.h>
-
-#import <Foundation/Foundation.h>
-
-NS_ASSUME_NONNULL_BEGIN
-
-/**
- Use these constants with NSNotificationCenter to listen to connection and disconnection events.
- 
- Use GCMouseDidConnectNotification for observing connections of mice.
- Use GCMouserDidDisconnectNotification for observing disconnections of mice.
- 
- Connections and disconnections of mice will also be reflected in the mice array
- of the GCMouse class.
- 
- The 'object' property of the notification will contain the GCMouse that was connected or disconnected.
- For example:
- 
- - (void)controllerDidConnect:(NSNotification *)note {
- 
- GCMouse *mouse = note.object;
- 
- ....
- }
- 
- @see NSNotificationCenter
- @see GCMouse.mice
- */
-GAMECONTROLLER_EXTERN NSString *const GCMouseDidConnectNotification API_AVAILABLE(macos(11.0), ios(14.0));
-GAMECONTROLLER_EXTERN NSString *const GCMouseDidDisconnectNotification API_AVAILABLE(macos(11.0), ios(14.0));
-
-/**
-Use these constants with NSNotificationCenter to listen to a controller becoming the most recently used mouse.
-This is a good time to swap out UI to match the new current mouse, and unregister any handlers with
- the old current controller.
-
-The 'object' property of the notification will contain the GCMouse that became the current one.
-For example:
-
-- (void)mouseDidBecomeCurrent:(NSNotification *)note {
-
-GCMouse *mouse = note.object;
-
-...
-}
-
-@see NSNotificationCenter
-@see GCMouse.mice
-@see GCMouse.current
-*/
-GAMECONTROLLER_EXTERN NSString *const GCMouseDidBecomeCurrentNotification API_AVAILABLE(macos(11.0), ios(14.0));
-GAMECONTROLLER_EXTERN NSString *const GCMouseDidStopBeingCurrentNotification API_AVAILABLE(macos(11.0), ios(14.0));
-
-/**
- Mice are available to an application that links to GameController.framework. There are 2 ways to access mice
- paired to the system. Adopt both to ensure the best user experience:
- 
- 1: Querying for the current array of mice using [GCMouse mice]
- 2: Registering for Connection/Disconnection notifications from NSNotificationCenter.
- */
-API_AVAILABLE(macos(11.0), ios(14.0))
-@interface GCMouse : NSObject<GCDevice>
-
-/**
- Unlike GCController GCMouse supports only one input profile
- Profile contains mouse buttons, scroll wheel and  pointer delta.
- */
-@property (nonatomic, strong, readonly, nullable) GCMouseInput *mouseInput;
-
-/**
- The most recently used mouse device. If a user actuates a mouse input, that mouse will become the current one.
- @see GCMouseDidBecomeCurrentNotification
- @see GCMouseDidStopBeingCurrentNotification
- */
-@property (class, atomic, strong, readonly, nullable) GCMouse *current;
-
-/*
- Get a list of mice currently attached to the system
- 
- @see GCMouseDidConnectNotification
- @see GCMouseDidDisconnectNotification
- */
-+ (NSArray<GCMouse *> *)mice;
-
-@end
-
-NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/GameController.framework/Headers/GCMouseInput.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/GameController.framework/Headers/GCMouseInput.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/GameController.framework/Headers/GCMouseInput.h	2020-08-13 13:17:02.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/GameController.framework/Headers/GCMouseInput.h	1969-12-31 19:00:00.000000000 -0500
@@ -1,50 +0,0 @@
-//
-//  GCMouseInput.h
-//  GameController
-//
-//  Copyright © 2020 Apple Inc. All rights reserved.
-//
-
-#import <GameController/GCExtern.h>
-#import <GameController/GCPhysicalInputProfile.h>
-
-@class GCDeviceCursor;
-#import <Foundation/Foundation.h>
-
-NS_ASSUME_NONNULL_BEGIN
-
-/**
- Mouse profile that represent a physical mouse object with two axis cursor, two axis scroll,
- left button, optional right and middle buttons and optional set of auxiliary buttons.
- 
- It only provides information about raw mouse movement deltas. For the valid cursor position
- at given point in time, use UIHoverGestureRecognizer and NSEvent.mouseLocation.
- */
-API_AVAILABLE(macos(11.0), ios(14.0))
-@interface GCMouseInput : GCPhysicalInputProfile
-
-/**
- Set this block if you want to be notified when the mouse was moved
- @param mouse this mouse that is being used for input
- @param deltaX the value of raw mouse delta along x axis. Not affected by mouse sensitivity settings
- @param deltaY the value of raw mouse delta along y axis. Not affected by mouse sensitivity settings
-*/
-typedef void (^GCMouseMoved)(GCMouseInput* mouse, float deltaX, float deltaY);
-@property (nonatomic, copy, nullable) GCMouseMoved mouseMovedHandler;
-
-/**
- Scroll is a dpad with undefined range.
- */
-@property(readonly, nonatomic) GCDeviceCursor* scroll;
-
-/**
- Mouse buttons that can be used only as digital inputs
- */
-@property (nonatomic, readonly) GCDeviceButtonInput *leftButton;
-@property (nullable, nonatomic, readonly) GCDeviceButtonInput *rightButton;
-@property (nullable, nonatomic, readonly) GCDeviceButtonInput *middleButton;
-@property (nullable, nonatomic, readonly) NSArray<GCDeviceButtonInput*> *auxiliaryButtons;
-
-@end
-
-NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/GameController.framework/Headers/GCPhysicalInputProfile.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/GameController.framework/Headers/GCPhysicalInputProfile.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/GameController.framework/Headers/GCPhysicalInputProfile.h	2020-08-21 12:56:26.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/GameController.framework/Headers/GCPhysicalInputProfile.h	1969-12-31 19:00:00.000000000 -0500
@@ -1,95 +0,0 @@
-//
-//  GCControllerProfile.h
-//  GameController
-//
-//  Copyright (c) 2019 Apple Inc. All rights reserved.
-//
-
-
-@protocol GCDevice;
-@class GCControllerElement;
-@class GCControllerButtonInput;
-@class GCControllerAxisInput;
-@class GCControllerDirectionPad;
-
-@compatibility_alias GCDeviceElement GCControllerElement;
-@compatibility_alias GCDeviceButtonInput GCControllerButtonInput;
-@compatibility_alias GCDeviceAxisInput GCControllerAxisInput;
-@compatibility_alias GCDeviceDirectionPad GCControllerDirectionPad;
-
-#import <Foundation/Foundation.h>
-
-NS_ASSUME_NONNULL_BEGIN
-
-/**
-A game controller profile representing physical buttons, thumbsticks, dpads, etc... on a controller.
-
-All controller profiles provide a base level of information about the controller they belong to.
-
-A profile maps the hardware notion of a controller into a logical controller. One that a developer can design for
-and depend on, no matter the underlying hardware.
-*/
-API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0))
-@interface GCPhysicalInputProfile : NSObject
-
-/**
- A profile keeps a reference to the device that this profile is mapping input from
- */
-@property (nonatomic, readonly, weak) id<GCDevice> device API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));
-
-/**
- The last time elements of this profile were updated.
- */
-@property (atomic, readonly) NSTimeInterval lastEventTimestamp API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));
-
-/**
- The following properties allow for runtime lookup of any input element on a profile, when provided with a valid alias.
-
- @example extendedGamepad.elements["Button A"] == extendedGamepad.buttonA // YES
- @example extendedGamepad.dpads["Left Thumbstick"] == extendedGamepad.leftThumbstick // YES
- @example extendedGamepad.dpads["Button B"] // returns nil, "Button B" is not a GCControllerDirectionPad
-*/
-@property (nonatomic, readonly, strong) NSDictionary<NSString *, GCDeviceElement *> *elements API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));
-@property (nonatomic, readonly, strong) NSDictionary<NSString *, GCDeviceButtonInput *> *buttons API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));
-@property (nonatomic, readonly, strong) NSDictionary<NSString *, GCDeviceAxisInput *> *axes API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));
-@property (nonatomic, readonly, strong) NSDictionary<NSString *, GCDeviceDirectionPad *> *dpads API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));
-
-/**
- The following properties allow for dynamic querying of the input elements available on a profile.
-*/
-@property (nonatomic, readonly, strong) NSSet<GCDeviceElement *> *allElements API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));
-@property (nonatomic, readonly, strong) NSSet<GCDeviceButtonInput *> *allButtons API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));
-@property (nonatomic, readonly, strong) NSSet<GCDeviceAxisInput *> *allAxes API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));
-@property (nonatomic, readonly, strong) NSSet<GCDeviceDirectionPad *> *allDpads API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));
-
-/**
- Profile elements can be accessed using keyed subscript notation, with a valid alias of its inputs.
- 
- @example extendedGamepad["Button A"] == extendedGamepad.buttonA // YES
- @example microGamepad["Button X"] == microGamepad.buttonX // YES
- @note Equivalent to -elements
- */
-- (__kindof GCDeviceElement * _Nullable)objectForKeyedSubscript:(NSString *)key API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));
-
-/**
- Polls the state vector of the physical input input and saves it to a new and writable instance of GCPhysicalInputProfile.
- 
- If your application is heavily multithreaded this may also be useful to guarantee atomicity of input handling as
- a snapshot will not change based on user input once it is taken.
- 
- @see snapshot
- @return A new physical input profile with the duplicated state vector of the current physical input
- */
-- (instancetype)capture API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));
-
-/**
- Sets the state vector of the physical input profile to a copy of the passed in physical input profile's state vector.
- 
- @note If the controller's snapshot flag is set to NO, this method has no effect.
- @see GCController.snapshot
- */
-- (void)setStateFromPhysicalInput:(GCPhysicalInputProfile *)physicalInput API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));
-
-@end
-
-NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/GameController.framework/Headers/GCXboxGamepad.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/GameController.framework/Headers/GCXboxGamepad.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/GameController.framework/Headers/GCXboxGamepad.h	2020-08-13 13:17:01.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/GameController.framework/Headers/GCXboxGamepad.h	1969-12-31 19:00:00.000000000 -0500
@@ -1,32 +0,0 @@
-//
-//  GCXboxGamepad.h
-//  GameController
-//
-//  Copyright © 2019 Apple Inc. All rights reserved.
-//
-
-#import <GameController/GCExtendedGamepad.h>
-
-/**
- The GCXboxGamepad profile represents any supported Xbox controller.
-
- @see GCExtendedGamepad
-*/
-API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0))
-@interface GCXboxGamepad : GCExtendedGamepad
-
-/**
- Some Xbox controller variants can support up to four additional buttons.
- 
- @example The standard Bluetooth-enabled Xbox Wireless Controller does not have paddle buttons
- @example The Xbox Elite Wireless Controller has four extra digital buttons.
- 
- @note The four extra digital buttons on the Xbox Elite Wireless Controller are only directly addressable when the controller
-    is on its default mapping profile. Otherwise, the paddle buttons are directly bound to other inputs on the controller.
- */
-@property (nonatomic, readonly, nullable) GCControllerButtonInput *paddleButton1;
-@property (nonatomic, readonly, nullable) GCControllerButtonInput *paddleButton2;
-@property (nonatomic, readonly, nullable) GCControllerButtonInput *paddleButton3;
-@property (nonatomic, readonly, nullable) GCControllerButtonInput *paddleButton4;
-
-@end
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/GameController.framework/Headers/GameController.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/GameController.framework/Headers/GameController.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/GameController.framework/Headers/GameController.h	2020-08-13 09:33:00.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/GameController.framework/Headers/GameController.h	2020-06-06 01:07:00.000000000 -0400
@@ -14,44 +14,22 @@
 #endif
 
 #import <GameController/GCExtern.h>
-#import <GameController/GCColor.h>
-
-#import <GameController/GCDeviceLight.h>
-#import <GameController/GCDeviceBattery.h>
 
 #import <GameController/GCControllerElement.h>
 #import <GameController/GCControllerAxisInput.h>
 #import <GameController/GCControllerButtonInput.h>
 #import <GameController/GCControllerDirectionPad.h>
-#import <GameController/GCControllerTouchpad.h>
-#import <GameController/GCDeviceCursor.h>
 
 #import <GameController/GCMotion.h>
 
-#import <GameController/GCPhysicalInputProfile.h>
-#import <GameController/GCInputNames.h>
-
 #import <GameController/GCGamepad.h>
 #import <GameController/GCGamepadSnapshot.h>
 
 #import <GameController/GCExtendedGamepad.h>
 #import <GameController/GCExtendedGamepadSnapshot.h>
 
-#import <GameController/GCKeyCodes.h>
-#import <GameController/GCKeyNames.h>
-#import <GameController/GCKeyboardInput.h>
-#import <GameController/GCMouseInput.h>
-
-#import <GameController/GCXboxGamepad.h>
-#import <GameController/GCDualShockGamepad.h>
-
 #import <GameController/GCMicroGamepad.h>
 #import <GameController/GCMicroGamepadSnapshot.h>
 
-#import <GameController/GCDevice.h>
 #import <GameController/GCController.h>
-#import <GameController/GCKeyboard.h>
-#import <GameController/GCMouse.h>
 #import <GameController/GCEventViewController.h>
-
-#import <GameController/GCDeviceHaptics.h>

```