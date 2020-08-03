#GameController.framework
https://github.com/xamarin/xamarin-macios/pull/9265

``` diff
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/GameController.framework/Headers/GCColor.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/GameController.framework/Headers/GCColor.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/GameController.framework/Headers/GCColor.h	2020-06-13 21:00:21.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/GameController.framework/Headers/GCColor.h	2020-07-17 06:23:09.000000000 -0400
@@ -10,11 +10,11 @@
 NS_ASSUME_NONNULL_BEGIN
 
 /**
- Represents a color used by a GCControllerLight.
+ Represents a color used by a GCDeviceLight.
  
- @see GCControllerLight
+ @see GCDeviceLight
 */
-API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0))
+API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0))
 @interface GCColor : NSObject<NSCopying, NSSecureCoding>
 
 - (instancetype)init NS_UNAVAILABLE;
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/GameController.framework/Headers/GCController.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/GameController.framework/Headers/GCController.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/GameController.framework/Headers/GCController.h	2020-07-01 15:09:40.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/GameController.framework/Headers/GCController.h	2020-07-17 06:23:09.000000000 -0400
@@ -67,8 +67,8 @@
 @see NSNotificationCenter
 @see GCController.controllers
 */
-GAMECONTROLLER_EXTERN NSString *const GCControllerDidBecomeCurrentNotification API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0));
-GAMECONTROLLER_EXTERN NSString *const GCControllerDidStopBeingCurrentNotification API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0));
+GAMECONTROLLER_EXTERN NSString *const GCControllerDidBecomeCurrentNotification API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));
+GAMECONTROLLER_EXTERN NSString *const GCControllerDidStopBeingCurrentNotification API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));
 
 /**
  This is the player index that a connected controller will have if it has never been assigned a player index on the current system.
@@ -120,7 +120,7 @@
  @note This is useful for single player games where you only care about whether an input is pressed, and not where it came from. You
  will still need to register for changes to GCController.current so that your UI can remain up-to-date with the current controller.
  */
-@property (class, atomic, strong, readonly, nullable) GCController *current API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0));
+@property (class, atomic, strong, readonly, nullable) GCController *current API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));
 
 
 /**
@@ -160,7 +160,7 @@
  This property is useful when you try to notify your user to change or charge controller before it runs out of battery life
  or simply display the current battery level and status.
  */
-@property (nonatomic, copy, readonly, nullable) GCDeviceBattery *battery API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0));
+@property (nonatomic, copy, readonly, nullable) GCDeviceBattery *battery API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));
 
 /**
  Gets the profile for the controller that suits current application.
@@ -197,7 +197,7 @@
  A controller's light can be used to signal information to the player, such as using different light colors based on the player
  index. It can also be used to react to in-game events and enhance user immersion.
  */
-@property (nonatomic, retain, readonly, nullable) GCDeviceLight *light API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0));
+@property (nonatomic, retain, readonly, nullable) GCDeviceLight *light API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));
 
 /**
  Gets the haptics for the controller, if one exists.
@@ -206,7 +206,7 @@
  
  @note Haptics are a drain on the controller's battery, and can be distracting when used excessively. 
  */
-@property (nonatomic, retain, readonly, nullable) GCDeviceHaptics *haptics API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0));
+@property (nonatomic, retain, readonly, nullable) GCDeviceHaptics *haptics API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));
 
 
 /**
@@ -289,7 +289,7 @@
 /**
  Returns YES if the given HID device is supported by the Game Controller framework, and will have an associated GCController instance.
  */
-+ (BOOL)supportsHIDDevice:(IOHIDDeviceRef)device API_AVAILABLE(macos(10.16)) API_UNAVAILABLE(ios, tvos);
++ (BOOL)supportsHIDDevice:(IOHIDDeviceRef)device API_AVAILABLE(macos(11.0)) API_UNAVAILABLE(ios, tvos);
 #endif
 
 @end
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/GameController.framework/Headers/GCControllerButtonInput.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/GameController.framework/Headers/GCControllerButtonInput.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/GameController.framework/Headers/GCControllerButtonInput.h	2020-06-13 21:00:21.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/GameController.framework/Headers/GCControllerButtonInput.h	2020-07-17 06:23:09.000000000 -0400
@@ -44,7 +44,7 @@
  @see pressed
 */
 typedef void (^GCControllerButtonTouchedChangedHandler)(GCControllerButtonInput *button, float value, BOOL pressed, BOOL touched);
-@property (nonatomic, copy, nullable) GCControllerButtonTouchedChangedHandler touchedChangedHandler API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0));
+@property (nonatomic, copy, nullable) GCControllerButtonTouchedChangedHandler touchedChangedHandler API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));
 
 /**
  A normalized value for the input. Between 0 and 1 for button inputs. Values are saturated and thus never exceed the range of [0, 1].
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/GameController.framework/Headers/GCControllerElement.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/GameController.framework/Headers/GCControllerElement.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/GameController.framework/Headers/GCControllerElement.h	2020-06-13 21:00:21.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/GameController.framework/Headers/GCControllerElement.h	2020-07-17 06:23:10.000000000 -0400
@@ -41,7 +41,7 @@
  A set of aliases that can be used to access this element with keyed subscript notation.
  
  */
-@property (nonatomic, readonly) NSSet<NSString *> *aliases API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0));
+@property (nonatomic, readonly) NSSet<NSString *> *aliases API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));
 
 @end
 
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/GameController.framework/Headers/GCControllerTouchpad.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/GameController.framework/Headers/GCControllerTouchpad.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/GameController.framework/Headers/GCControllerTouchpad.h	2020-06-13 21:00:21.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/GameController.framework/Headers/GCControllerTouchpad.h	2020-07-17 06:23:09.000000000 -0400
@@ -26,7 +26,7 @@
  whether the touchpad is actively being touched, and generates events based on a
  change in touch state.
  */
-API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0))
+API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0))
 @interface GCControllerTouchpad : GCControllerElement
 
 /**
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/GameController.framework/Headers/GCDevice.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/GameController.framework/Headers/GCDevice.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/GameController.framework/Headers/GCDevice.h	2020-06-13 21:00:21.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/GameController.framework/Headers/GCDevice.h	2020-07-17 06:23:09.000000000 -0400
@@ -13,7 +13,7 @@
 
 NS_ASSUME_NONNULL_BEGIN
 
-API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0))
+API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0))
 @protocol GCDevice <NSObject>
 
 /**
@@ -27,13 +27,13 @@
  @see GCControllerDirectionPad.valueChangedHandler
  @see GCMotion.valueChangedHandler
  */
-@property (nonatomic, strong) dispatch_queue_t handlerQueue;
+@property (nonatomic, strong) dispatch_queue_t handlerQueue API_AVAILABLE(macos(10.9), ios(7.0), tvos(7.0));
 
 /**
  A vendor supplied name. May be nil, and is not guaranteed to be unique. This should not be used as a key in a dictionary,
  but simply as a way to present some basic information about the device in testing or to the user.
  */
-@property (nonatomic, readonly, copy, nullable) NSString *vendorName;
+@property (nonatomic, readonly, copy, nullable) NSString *vendorName API_AVAILABLE(macos(10.9), ios(7.0), tvos(7.0));
 
 /**
  The product category the controller belongs to. This is useful for setting appropriate UI elements based on what type of device is connected.
@@ -48,7 +48,7 @@
  @see GCController.microGamepad
  @see GCController.extendedGamepad
 */
-@property (nonatomic, strong, readonly) GCPhysicalInputProfile *physicalInputProfile API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0));
+@property (nonatomic, strong, readonly) GCPhysicalInputProfile *physicalInputProfile API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));
 
 
 @end
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/GameController.framework/Headers/GCDeviceBattery.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/GameController.framework/Headers/GCDeviceBattery.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/GameController.framework/Headers/GCDeviceBattery.h	2020-06-13 21:00:21.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/GameController.framework/Headers/GCDeviceBattery.h	2020-07-17 06:23:09.000000000 -0400
@@ -22,12 +22,12 @@
     GCDeviceBatteryStateDischarging,
     GCDeviceBatteryStateCharging,
     GCDeviceBatteryStateFull
-} NS_SWIFT_NAME(GCDevice.BatteryState);
+} NS_SWIFT_NAME(GCDeviceBattery.State);
 
 /**
  A controller battery is an abstract representation of the battery level and battery status of a GCController instance.
 */
-API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0))
+API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0))
 @interface GCDeviceBattery : NSObject
 
 /**
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/GameController.framework/Headers/GCDeviceCursor.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/GameController.framework/Headers/GCDeviceCursor.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/GameController.framework/Headers/GCDeviceCursor.h	2020-06-13 21:00:21.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/GameController.framework/Headers/GCDeviceCursor.h	2020-07-17 06:23:10.000000000 -0400
@@ -16,7 +16,7 @@
  Up, down, left, right allows to use mouse to simulate DirectionaPad or Thumbstick since values are normalized for these elements
  */
 
-API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0))
+API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0))
 @interface GCDeviceCursor : GCControllerDirectionPad
 
 @end
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/GameController.framework/Headers/GCDeviceHaptics.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/GameController.framework/Headers/GCDeviceHaptics.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/GameController.framework/Headers/GCDeviceHaptics.h	2020-06-13 21:00:21.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/GameController.framework/Headers/GCDeviceHaptics.h	2020-07-17 06:23:09.000000000 -0400
@@ -22,17 +22,19 @@
  
  @see GCDeviceHaptics
 */
-typedef NSString* GCHapticsLocality NS_TYPED_ENUM API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0));
-GAMECONTROLLER_EXTERN GCHapticsLocality const GCHapticsLocalityDefault API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0)); // guaranteed to be supported
-GAMECONTROLLER_EXTERN GCHapticsLocality const GCHapticsLocalityAll API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0)); // guaranteed to be supported
-GAMECONTROLLER_EXTERN GCHapticsLocality const GCHapticsLocalityHandles API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0));
-GAMECONTROLLER_EXTERN GCHapticsLocality const GCHapticsLocalityLeftHandle API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0));
-GAMECONTROLLER_EXTERN GCHapticsLocality const GCHapticsLocalityRightHandle API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0));
-GAMECONTROLLER_EXTERN GCHapticsLocality const GCHapticsLocalityTriggers API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0));
-GAMECONTROLLER_EXTERN GCHapticsLocality const GCHapticsLocalityLeftTrigger API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0));
-GAMECONTROLLER_EXTERN GCHapticsLocality const GCHapticsLocalityRightTrigger API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0));
+typedef NSString* GCHapticsLocality NS_TYPED_ENUM API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));
+GAMECONTROLLER_EXTERN GCHapticsLocality const GCHapticsLocalityDefault API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0)); // guaranteed to be supported
+GAMECONTROLLER_EXTERN GCHapticsLocality const GCHapticsLocalityAll API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0)); // guaranteed to be supported
+GAMECONTROLLER_EXTERN GCHapticsLocality const GCHapticsLocalityHandles API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));
+GAMECONTROLLER_EXTERN GCHapticsLocality const GCHapticsLocalityLeftHandle API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));
+GAMECONTROLLER_EXTERN GCHapticsLocality const GCHapticsLocalityRightHandle API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));
+GAMECONTROLLER_EXTERN GCHapticsLocality const GCHapticsLocalityTriggers API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));
+GAMECONTROLLER_EXTERN GCHapticsLocality const GCHapticsLocalityLeftTrigger API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));
+GAMECONTROLLER_EXTERN GCHapticsLocality const GCHapticsLocalityRightTrigger API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));
 
-API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0))
+GAMECONTROLLER_EXTERN const float GCHapticDurationInfinite API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));
+
+API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0))
 @interface GCDeviceHaptics : NSObject
 
 /**
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/GameController.framework/Headers/GCDeviceLight.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/GameController.framework/Headers/GCDeviceLight.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/GameController.framework/Headers/GCDeviceLight.h	2020-06-13 21:00:21.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/GameController.framework/Headers/GCDeviceLight.h	2020-07-17 06:23:09.000000000 -0400
@@ -15,7 +15,7 @@
 /**
  A controller light is an abstract representation of the light-emitting capabilities of a GCController instance.
 */
-API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0))
+API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0))
 @interface GCDeviceLight : NSObject
 
 @property (nonatomic, copy) GCColor *color;
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/GameController.framework/Headers/GCDualShockGamepad.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/GameController.framework/Headers/GCDualShockGamepad.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/GameController.framework/Headers/GCDualShockGamepad.h	2020-06-13 21:00:21.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/GameController.framework/Headers/GCDualShockGamepad.h	2020-07-17 06:23:10.000000000 -0400
@@ -13,7 +13,7 @@
  @see GCExtendedGamepad
  @see GCMotion
 */
-API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0))
+API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0))
 @interface GCDualShockGamepad : GCExtendedGamepad
 
 /**
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/GameController.framework/Headers/GCExtendedGamepad.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/GameController.framework/Headers/GCExtendedGamepad.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/GameController.framework/Headers/GCExtendedGamepad.h	2020-06-08 01:15:28.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/GameController.framework/Headers/GCExtendedGamepad.h	2020-07-16 19:34:09.000000000 -0400
@@ -29,7 +29,19 @@
  design for and depend on, no matter the underlying hardware.
  */
 API_AVAILABLE(macos(10.9), ios(7.0), tvos(7.0))
+#pragma clang diagnostic push
+#pragma clang diagnostic ignored "-Wunguarded-availability"
 @interface GCExtendedGamepad : GCPhysicalInputProfile
+#pragma clang diagnostic pop
+
+/**
+ A profile keeps a reference to the controller that this profile is mapping input from.
+ */
+#if !__has_feature(objc_arc)
+@property (nonatomic, readonly, assign) GCController *controller;
+#else
+@property (nonatomic, readonly, weak) GCController *controller;
+#endif
 
 /**
  Set this block if you want to be notified when a value on a element changed. If multiple elements have changed this block will be called
@@ -86,7 +98,7 @@
 /**
  Button home is a special menu button. If the system does not consume button home events, they will be passed to your application and should be used to enter a secondary menu, and pause the game.
 */
-@property (nonatomic, readonly, nullable) GCControllerButtonInput *buttonHome API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0));
+@property (nonatomic, readonly, nullable) GCControllerButtonInput *buttonHome API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));
 
 /**
  A thumbstick is a 2-axis control that is physically required to be analog. All the elements of this directional input are thus analog.
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/GameController.framework/Headers/GCGamepad.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/GameController.framework/Headers/GCGamepad.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/GameController.framework/Headers/GCGamepad.h	2020-06-13 21:00:21.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/GameController.framework/Headers/GCGamepad.h	2020-07-17 06:23:09.000000000 -0400
@@ -27,7 +27,19 @@
  */
 
 API_DEPRECATED_WITH_REPLACEMENT("GCExtendedGamepad", macos(10.9, 10.12), ios(7.0, 10.0), tvos(7.0, 10.0))
+#pragma clang diagnostic push
+#pragma clang diagnostic ignored "-Wunguarded-availability"
 @interface GCGamepad : GCPhysicalInputProfile
+#pragma clang diagnostic pop
+
+/**
+ A profile keeps a reference to the controller that this profile is mapping input from.
+ */
+#if !__has_feature(objc_arc)
+@property (nonatomic, readonly, assign) GCController *controller;
+#else
+@property (nonatomic, readonly, weak) GCController *controller;
+#endif
 
 /**
  Set this block if you want to be notified when a value on a element changed. If multiple elements have changed this block will be called
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/GameController.framework/Headers/GCInputNames.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/GameController.framework/Headers/GCInputNames.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/GameController.framework/Headers/GCInputNames.h	2020-06-13 21:00:21.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/GameController.framework/Headers/GCInputNames.h	2020-07-17 06:23:09.000000000 -0400
@@ -18,25 +18,25 @@
 @see GCPhysicalInputProfile.h
 */
 
-GAMECONTROLLER_EXTERN NSString *const GCInputButtonA API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0));
-GAMECONTROLLER_EXTERN NSString *const GCInputButtonB API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0));
-GAMECONTROLLER_EXTERN NSString *const GCInputButtonX API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0));
-GAMECONTROLLER_EXTERN NSString *const GCInputButtonY API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0));
-
-GAMECONTROLLER_EXTERN NSString *const GCInputDirectionPad API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0));
-GAMECONTROLLER_EXTERN NSString *const GCInputLeftThumbstick API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0));
-GAMECONTROLLER_EXTERN NSString *const GCInputRightThumbstick API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0));
-
-GAMECONTROLLER_EXTERN NSString *const GCInputLeftShoulder API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0));
-GAMECONTROLLER_EXTERN NSString *const GCInputRightShoulder API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0));
-GAMECONTROLLER_EXTERN NSString *const GCInputLeftTrigger API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0));
-GAMECONTROLLER_EXTERN NSString *const GCInputRightTrigger API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0));
-GAMECONTROLLER_EXTERN NSString *const GCInputLeftThumbstickButton API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0));
-GAMECONTROLLER_EXTERN NSString *const GCInputRightThumbstickButton API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0));
-
-GAMECONTROLLER_EXTERN NSString *const GCInputButtonHome API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0));
-GAMECONTROLLER_EXTERN NSString *const GCInputButtonMenu API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0));
-GAMECONTROLLER_EXTERN NSString *const GCInputButtonOptions API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0));
+GAMECONTROLLER_EXTERN NSString *const GCInputButtonA API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));
+GAMECONTROLLER_EXTERN NSString *const GCInputButtonB API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));
+GAMECONTROLLER_EXTERN NSString *const GCInputButtonX API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));
+GAMECONTROLLER_EXTERN NSString *const GCInputButtonY API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));
+
+GAMECONTROLLER_EXTERN NSString *const GCInputDirectionPad API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));
+GAMECONTROLLER_EXTERN NSString *const GCInputLeftThumbstick API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));
+GAMECONTROLLER_EXTERN NSString *const GCInputRightThumbstick API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));
+
+GAMECONTROLLER_EXTERN NSString *const GCInputLeftShoulder API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));
+GAMECONTROLLER_EXTERN NSString *const GCInputRightShoulder API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));
+GAMECONTROLLER_EXTERN NSString *const GCInputLeftTrigger API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));
+GAMECONTROLLER_EXTERN NSString *const GCInputRightTrigger API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));
+GAMECONTROLLER_EXTERN NSString *const GCInputLeftThumbstickButton API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));
+GAMECONTROLLER_EXTERN NSString *const GCInputRightThumbstickButton API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));
+
+GAMECONTROLLER_EXTERN NSString *const GCInputButtonHome API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));
+GAMECONTROLLER_EXTERN NSString *const GCInputButtonMenu API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));
+GAMECONTROLLER_EXTERN NSString *const GCInputButtonOptions API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));
 
 /**
 A set of strings commonly used to access Xbox buttons
@@ -46,10 +46,10 @@
 @see GCController.h
 @see GCPhysicalInputProfile.h
 */
-GAMECONTROLLER_EXTERN NSString *const GCInputXboxPaddleOne API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0));
-GAMECONTROLLER_EXTERN NSString *const GCInputXboxPaddleTwo API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0));
-GAMECONTROLLER_EXTERN NSString *const GCInputXboxPaddleThree API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0));
-GAMECONTROLLER_EXTERN NSString *const GCInputXboxPaddleFour API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0));
+GAMECONTROLLER_EXTERN NSString *const GCInputXboxPaddleOne API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));
+GAMECONTROLLER_EXTERN NSString *const GCInputXboxPaddleTwo API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));
+GAMECONTROLLER_EXTERN NSString *const GCInputXboxPaddleThree API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));
+GAMECONTROLLER_EXTERN NSString *const GCInputXboxPaddleFour API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));
 
 /**
 A set of strings commonly used to access DualShock buttons
@@ -59,6 +59,6 @@
 @see GCController.h
 @see GCPhysicalInputProfile.h
 */
-GAMECONTROLLER_EXTERN NSString *const GCInputDualShockTouchpadOne API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0));
-GAMECONTROLLER_EXTERN NSString *const GCInputDualShockTouchpadTwo API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0));
-GAMECONTROLLER_EXTERN NSString *const GCInputDualShockTouchpadButton API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0));
+GAMECONTROLLER_EXTERN NSString *const GCInputDualShockTouchpadOne API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));
+GAMECONTROLLER_EXTERN NSString *const GCInputDualShockTouchpadTwo API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));
+GAMECONTROLLER_EXTERN NSString *const GCInputDualShockTouchpadButton API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/GameController.framework/Headers/GCKeyCodes.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/GameController.framework/Headers/GCKeyCodes.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/GameController.framework/Headers/GCKeyCodes.h	2020-07-01 15:08:28.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/GameController.framework/Headers/GCKeyCodes.h	2020-07-17 21:41:52.000000000 -0400
@@ -17,155 +17,155 @@
  @see GCKeyboardInput.h
  */
 
-typedef CFIndex GCKeyCode NS_TYPED_ENUM API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0));
+typedef CFIndex GCKeyCode NS_TYPED_ENUM API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));
 
-GAMECONTROLLER_EXTERN GCKeyCode const GCKeyCodeKeyA API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0));                        /* a or A */
-GAMECONTROLLER_EXTERN GCKeyCode const GCKeyCodeKeyB API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0));                        /* b or B */
-GAMECONTROLLER_EXTERN GCKeyCode const GCKeyCodeKeyC API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0));                        /* c or C */
-GAMECONTROLLER_EXTERN GCKeyCode const GCKeyCodeKeyD API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0));                        /* d or D */
-GAMECONTROLLER_EXTERN GCKeyCode const GCKeyCodeKeyE API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0));                        /* e or E */
-GAMECONTROLLER_EXTERN GCKeyCode const GCKeyCodeKeyF API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0));                        /* f or F */
-GAMECONTROLLER_EXTERN GCKeyCode const GCKeyCodeKeyG API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0));                        /* g or G */
-GAMECONTROLLER_EXTERN GCKeyCode const GCKeyCodeKeyH API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0));                        /* h or H */
-GAMECONTROLLER_EXTERN GCKeyCode const GCKeyCodeKeyI API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0));                        /* i or I */
-GAMECONTROLLER_EXTERN GCKeyCode const GCKeyCodeKeyJ API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0));                        /* j or J */
-GAMECONTROLLER_EXTERN GCKeyCode const GCKeyCodeKeyK API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0));                        /* k or K */
-GAMECONTROLLER_EXTERN GCKeyCode const GCKeyCodeKeyL API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0));                        /* l or L */
-GAMECONTROLLER_EXTERN GCKeyCode const GCKeyCodeKeyM API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0));                        /* m or M */
-GAMECONTROLLER_EXTERN GCKeyCode const GCKeyCodeKeyN API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0));                        /* n or N */
-GAMECONTROLLER_EXTERN GCKeyCode const GCKeyCodeKeyO API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0));                        /* o or O */
-GAMECONTROLLER_EXTERN GCKeyCode const GCKeyCodeKeyP API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0));                        /* p or P */
-GAMECONTROLLER_EXTERN GCKeyCode const GCKeyCodeKeyQ API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0));                        /* q or Q */
-GAMECONTROLLER_EXTERN GCKeyCode const GCKeyCodeKeyR API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0));                        /* r or R */
-GAMECONTROLLER_EXTERN GCKeyCode const GCKeyCodeKeyS API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0));                        /* s or S */
-GAMECONTROLLER_EXTERN GCKeyCode const GCKeyCodeKeyT API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0));                        /* t or T */
-GAMECONTROLLER_EXTERN GCKeyCode const GCKeyCodeKeyU API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0));                        /* u or U */
-GAMECONTROLLER_EXTERN GCKeyCode const GCKeyCodeKeyV API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0));                        /* v or V */
-GAMECONTROLLER_EXTERN GCKeyCode const GCKeyCodeKeyW API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0));                        /* w or W */
-GAMECONTROLLER_EXTERN GCKeyCode const GCKeyCodeKeyX API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0));                        /* x or X */
-GAMECONTROLLER_EXTERN GCKeyCode const GCKeyCodeKeyY API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0));                        /* y or Y */
-GAMECONTROLLER_EXTERN GCKeyCode const GCKeyCodeKeyZ API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0));                        /* z or Z */
-GAMECONTROLLER_EXTERN GCKeyCode const GCKeyCodeOne API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0));                         /* 1 or ! */
-GAMECONTROLLER_EXTERN GCKeyCode const GCKeyCodeTwo API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0));                         /* 2 or @ */
-GAMECONTROLLER_EXTERN GCKeyCode const GCKeyCodeThree API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0));                       /* 3 or # */
-GAMECONTROLLER_EXTERN GCKeyCode const GCKeyCodeFour API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0));                        /* 4 or $ */
-GAMECONTROLLER_EXTERN GCKeyCode const GCKeyCodeFive API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0));                        /* 5 or % */
-GAMECONTROLLER_EXTERN GCKeyCode const GCKeyCodeSix API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0));                         /* 6 or ^ */
-GAMECONTROLLER_EXTERN GCKeyCode const GCKeyCodeSeven API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0));                       /* 7 or & */
-GAMECONTROLLER_EXTERN GCKeyCode const GCKeyCodeEight API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0));                       /* 8 or * */
-GAMECONTROLLER_EXTERN GCKeyCode const GCKeyCodeNine API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0));                        /* 9 or ( */
-GAMECONTROLLER_EXTERN GCKeyCode const GCKeyCodeZero API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0));                        /* 0 or ) */
-GAMECONTROLLER_EXTERN GCKeyCode const GCKeyCodeReturnOrEnter API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0));               /* Return (Enter) */
-GAMECONTROLLER_EXTERN GCKeyCode const GCKeyCodeEscape API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0));                      /* Escape */
-GAMECONTROLLER_EXTERN GCKeyCode const GCKeyCodeDeleteOrBackspace API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0));           /* Delete (Backspace) */
-GAMECONTROLLER_EXTERN GCKeyCode const GCKeyCodeTab API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0));                         /* Tab */
-GAMECONTROLLER_EXTERN GCKeyCode const GCKeyCodeSpacebar API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0));                    /* Spacebar */
-GAMECONTROLLER_EXTERN GCKeyCode const GCKeyCodeHyphen API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0));                      /* - or _ */
-GAMECONTROLLER_EXTERN GCKeyCode const GCKeyCodeEqualSign API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0));                   /* = or + */
-GAMECONTROLLER_EXTERN GCKeyCode const GCKeyCodeOpenBracket API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0));                 /* [ or { */
-GAMECONTROLLER_EXTERN GCKeyCode const GCKeyCodeCloseBracket API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0));                /* ] or } */
-GAMECONTROLLER_EXTERN GCKeyCode const GCKeyCodeBackslash API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0));                   /* \ or | */
-GAMECONTROLLER_EXTERN GCKeyCode const GCKeyCodeNonUSPound API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0));                  /* Non-US # or _ */
-GAMECONTROLLER_EXTERN GCKeyCode const GCKeyCodeSemicolon API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0));                   /* ; or : */
-GAMECONTROLLER_EXTERN GCKeyCode const GCKeyCodeQuote API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0));                       /* ' or " */
-GAMECONTROLLER_EXTERN GCKeyCode const GCKeyCodeGraveAccentAndTilde API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0));         /* Grave Accent and Tilde */
-GAMECONTROLLER_EXTERN GCKeyCode const GCKeyCodeComma API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0));                       /* , or < */
-GAMECONTROLLER_EXTERN GCKeyCode const GCKeyCodePeriod API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0));                      /* . or > */
-GAMECONTROLLER_EXTERN GCKeyCode const GCKeyCodeSlash API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0));                       /* / or ? */
-GAMECONTROLLER_EXTERN GCKeyCode const GCKeyCodeCapsLock API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0));                    /* Caps Lock */
+GAMECONTROLLER_EXTERN GCKeyCode const GCKeyCodeKeyA API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));                        /* a or A */
+GAMECONTROLLER_EXTERN GCKeyCode const GCKeyCodeKeyB API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));                        /* b or B */
+GAMECONTROLLER_EXTERN GCKeyCode const GCKeyCodeKeyC API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));                        /* c or C */
+GAMECONTROLLER_EXTERN GCKeyCode const GCKeyCodeKeyD API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));                        /* d or D */
+GAMECONTROLLER_EXTERN GCKeyCode const GCKeyCodeKeyE API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));                        /* e or E */
+GAMECONTROLLER_EXTERN GCKeyCode const GCKeyCodeKeyF API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));                        /* f or F */
+GAMECONTROLLER_EXTERN GCKeyCode const GCKeyCodeKeyG API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));                        /* g or G */
+GAMECONTROLLER_EXTERN GCKeyCode const GCKeyCodeKeyH API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));                        /* h or H */
+GAMECONTROLLER_EXTERN GCKeyCode const GCKeyCodeKeyI API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));                        /* i or I */
+GAMECONTROLLER_EXTERN GCKeyCode const GCKeyCodeKeyJ API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));                        /* j or J */
+GAMECONTROLLER_EXTERN GCKeyCode const GCKeyCodeKeyK API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));                        /* k or K */
+GAMECONTROLLER_EXTERN GCKeyCode const GCKeyCodeKeyL API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));                        /* l or L */
+GAMECONTROLLER_EXTERN GCKeyCode const GCKeyCodeKeyM API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));                        /* m or M */
+GAMECONTROLLER_EXTERN GCKeyCode const GCKeyCodeKeyN API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));                        /* n or N */
+GAMECONTROLLER_EXTERN GCKeyCode const GCKeyCodeKeyO API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));                        /* o or O */
+GAMECONTROLLER_EXTERN GCKeyCode const GCKeyCodeKeyP API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));                        /* p or P */
+GAMECONTROLLER_EXTERN GCKeyCode const GCKeyCodeKeyQ API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));                        /* q or Q */
+GAMECONTROLLER_EXTERN GCKeyCode const GCKeyCodeKeyR API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));                        /* r or R */
+GAMECONTROLLER_EXTERN GCKeyCode const GCKeyCodeKeyS API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));                        /* s or S */
+GAMECONTROLLER_EXTERN GCKeyCode const GCKeyCodeKeyT API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));                        /* t or T */
+GAMECONTROLLER_EXTERN GCKeyCode const GCKeyCodeKeyU API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));                        /* u or U */
+GAMECONTROLLER_EXTERN GCKeyCode const GCKeyCodeKeyV API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));                        /* v or V */
+GAMECONTROLLER_EXTERN GCKeyCode const GCKeyCodeKeyW API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));                        /* w or W */
+GAMECONTROLLER_EXTERN GCKeyCode const GCKeyCodeKeyX API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));                        /* x or X */
+GAMECONTROLLER_EXTERN GCKeyCode const GCKeyCodeKeyY API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));                        /* y or Y */
+GAMECONTROLLER_EXTERN GCKeyCode const GCKeyCodeKeyZ API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));                        /* z or Z */
+GAMECONTROLLER_EXTERN GCKeyCode const GCKeyCodeOne API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));                         /* 1 or ! */
+GAMECONTROLLER_EXTERN GCKeyCode const GCKeyCodeTwo API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));                         /* 2 or @ */
+GAMECONTROLLER_EXTERN GCKeyCode const GCKeyCodeThree API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));                       /* 3 or # */
+GAMECONTROLLER_EXTERN GCKeyCode const GCKeyCodeFour API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));                        /* 4 or $ */
+GAMECONTROLLER_EXTERN GCKeyCode const GCKeyCodeFive API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));                        /* 5 or % */
+GAMECONTROLLER_EXTERN GCKeyCode const GCKeyCodeSix API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));                         /* 6 or ^ */
+GAMECONTROLLER_EXTERN GCKeyCode const GCKeyCodeSeven API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));                       /* 7 or & */
+GAMECONTROLLER_EXTERN GCKeyCode const GCKeyCodeEight API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));                       /* 8 or * */
+GAMECONTROLLER_EXTERN GCKeyCode const GCKeyCodeNine API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));                        /* 9 or ( */
+GAMECONTROLLER_EXTERN GCKeyCode const GCKeyCodeZero API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));                        /* 0 or ) */
+GAMECONTROLLER_EXTERN GCKeyCode const GCKeyCodeReturnOrEnter API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));               /* Return (Enter) */
+GAMECONTROLLER_EXTERN GCKeyCode const GCKeyCodeEscape API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));                      /* Escape */
+GAMECONTROLLER_EXTERN GCKeyCode const GCKeyCodeDeleteOrBackspace API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));           /* Delete (Backspace) */
+GAMECONTROLLER_EXTERN GCKeyCode const GCKeyCodeTab API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));                         /* Tab */
+GAMECONTROLLER_EXTERN GCKeyCode const GCKeyCodeSpacebar API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));                    /* Spacebar */
+GAMECONTROLLER_EXTERN GCKeyCode const GCKeyCodeHyphen API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));                      /* - or _ */
+GAMECONTROLLER_EXTERN GCKeyCode const GCKeyCodeEqualSign API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));                   /* = or + */
+GAMECONTROLLER_EXTERN GCKeyCode const GCKeyCodeOpenBracket API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));                 /* [ or { */
+GAMECONTROLLER_EXTERN GCKeyCode const GCKeyCodeCloseBracket API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));                /* ] or } */
+GAMECONTROLLER_EXTERN GCKeyCode const GCKeyCodeBackslash API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));                   /* \ or | */
+GAMECONTROLLER_EXTERN GCKeyCode const GCKeyCodeNonUSPound API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));                  /* Non-US # or _ */
+GAMECONTROLLER_EXTERN GCKeyCode const GCKeyCodeSemicolon API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));                   /* ; or : */
+GAMECONTROLLER_EXTERN GCKeyCode const GCKeyCodeQuote API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));                       /* ' or " */
+GAMECONTROLLER_EXTERN GCKeyCode const GCKeyCodeGraveAccentAndTilde API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));         /* Grave Accent and Tilde */
+GAMECONTROLLER_EXTERN GCKeyCode const GCKeyCodeComma API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));                       /* , or < */
+GAMECONTROLLER_EXTERN GCKeyCode const GCKeyCodePeriod API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));                      /* . or > */
+GAMECONTROLLER_EXTERN GCKeyCode const GCKeyCodeSlash API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));                       /* / or ? */
+GAMECONTROLLER_EXTERN GCKeyCode const GCKeyCodeCapsLock API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));                    /* Caps Lock */
 
 /* Function keys */
-GAMECONTROLLER_EXTERN GCKeyCode const GCKeyCodeF1 API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0));                          /* F1 */
-GAMECONTROLLER_EXTERN GCKeyCode const GCKeyCodeF2 API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0));                          /* F2 */
-GAMECONTROLLER_EXTERN GCKeyCode const GCKeyCodeF3 API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0));                          /* F3 */
-GAMECONTROLLER_EXTERN GCKeyCode const GCKeyCodeF4 API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0));                          /* F4 */
-GAMECONTROLLER_EXTERN GCKeyCode const GCKeyCodeF5 API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0));                          /* F5 */
-GAMECONTROLLER_EXTERN GCKeyCode const GCKeyCodeF6 API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0));                          /* F6 */
-GAMECONTROLLER_EXTERN GCKeyCode const GCKeyCodeF7 API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0));                          /* F7 */
-GAMECONTROLLER_EXTERN GCKeyCode const GCKeyCodeF8 API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0));                          /* F8 */
-GAMECONTROLLER_EXTERN GCKeyCode const GCKeyCodeF9 API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0));                          /* F9 */
-GAMECONTROLLER_EXTERN GCKeyCode const GCKeyCodeF10 API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0));                         /* F10 */
-GAMECONTROLLER_EXTERN GCKeyCode const GCKeyCodeF11 API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0));                         /* F11 */
-GAMECONTROLLER_EXTERN GCKeyCode const GCKeyCodeF12 API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0));                         /* F12 */
-
-GAMECONTROLLER_EXTERN GCKeyCode const GCKeyCodePrintScreen API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0));                 /* Print Screen */
-GAMECONTROLLER_EXTERN GCKeyCode const GCKeyCodeScrollLock API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0));                  /* Scroll Lock */
-GAMECONTROLLER_EXTERN GCKeyCode const GCKeyCodePause API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0));                       /* Pause */
-GAMECONTROLLER_EXTERN GCKeyCode const GCKeyCodeInsert API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0));                      /* Insert */
-GAMECONTROLLER_EXTERN GCKeyCode const GCKeyCodeHome API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0));                        /* Home */
-GAMECONTROLLER_EXTERN GCKeyCode const GCKeyCodePageUp API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0));                      /* Page Up */
-GAMECONTROLLER_EXTERN GCKeyCode const GCKeyCodeDeleteForward API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0));               /* Delete Forward */
-GAMECONTROLLER_EXTERN GCKeyCode const GCKeyCodeEnd API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0));                         /* End */
-GAMECONTROLLER_EXTERN GCKeyCode const GCKeyCodePageDown API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0));                    /* Page Down */
-GAMECONTROLLER_EXTERN GCKeyCode const GCKeyCodeRightArrow API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0));                  /* Right Arrow */
-GAMECONTROLLER_EXTERN GCKeyCode const GCKeyCodeLeftArrow API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0));                   /* Left Arrow */
-GAMECONTROLLER_EXTERN GCKeyCode const GCKeyCodeDownArrow API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0));                   /* Down Arrow */
-GAMECONTROLLER_EXTERN GCKeyCode const GCKeyCodeUpArrow API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0));                     /* Up Arrow */
+GAMECONTROLLER_EXTERN GCKeyCode const GCKeyCodeF1 API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));                          /* F1 */
+GAMECONTROLLER_EXTERN GCKeyCode const GCKeyCodeF2 API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));                          /* F2 */
+GAMECONTROLLER_EXTERN GCKeyCode const GCKeyCodeF3 API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));                          /* F3 */
+GAMECONTROLLER_EXTERN GCKeyCode const GCKeyCodeF4 API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));                          /* F4 */
+GAMECONTROLLER_EXTERN GCKeyCode const GCKeyCodeF5 API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));                          /* F5 */
+GAMECONTROLLER_EXTERN GCKeyCode const GCKeyCodeF6 API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));                          /* F6 */
+GAMECONTROLLER_EXTERN GCKeyCode const GCKeyCodeF7 API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));                          /* F7 */
+GAMECONTROLLER_EXTERN GCKeyCode const GCKeyCodeF8 API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));                          /* F8 */
+GAMECONTROLLER_EXTERN GCKeyCode const GCKeyCodeF9 API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));                          /* F9 */
+GAMECONTROLLER_EXTERN GCKeyCode const GCKeyCodeF10 API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));                         /* F10 */
+GAMECONTROLLER_EXTERN GCKeyCode const GCKeyCodeF11 API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));                         /* F11 */
+GAMECONTROLLER_EXTERN GCKeyCode const GCKeyCodeF12 API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));                         /* F12 */
+
+GAMECONTROLLER_EXTERN GCKeyCode const GCKeyCodePrintScreen API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));                 /* Print Screen */
+GAMECONTROLLER_EXTERN GCKeyCode const GCKeyCodeScrollLock API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));                  /* Scroll Lock */
+GAMECONTROLLER_EXTERN GCKeyCode const GCKeyCodePause API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));                       /* Pause */
+GAMECONTROLLER_EXTERN GCKeyCode const GCKeyCodeInsert API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));                      /* Insert */
+GAMECONTROLLER_EXTERN GCKeyCode const GCKeyCodeHome API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));                        /* Home */
+GAMECONTROLLER_EXTERN GCKeyCode const GCKeyCodePageUp API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));                      /* Page Up */
+GAMECONTROLLER_EXTERN GCKeyCode const GCKeyCodeDeleteForward API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));               /* Delete Forward */
+GAMECONTROLLER_EXTERN GCKeyCode const GCKeyCodeEnd API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));                         /* End */
+GAMECONTROLLER_EXTERN GCKeyCode const GCKeyCodePageDown API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));                    /* Page Down */
+GAMECONTROLLER_EXTERN GCKeyCode const GCKeyCodeRightArrow API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));                  /* Right Arrow */
+GAMECONTROLLER_EXTERN GCKeyCode const GCKeyCodeLeftArrow API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));                   /* Left Arrow */
+GAMECONTROLLER_EXTERN GCKeyCode const GCKeyCodeDownArrow API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));                   /* Down Arrow */
+GAMECONTROLLER_EXTERN GCKeyCode const GCKeyCodeUpArrow API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));                     /* Up Arrow */
 
 /* Keypad (numpad) keys */
-GAMECONTROLLER_EXTERN GCKeyCode const GCKeyCodeKeypadNumLock API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0));               /* Keypad NumLock or Clear */
-GAMECONTROLLER_EXTERN GCKeyCode const GCKeyCodeKeypadSlash API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0));                 /* Keypad / */
-GAMECONTROLLER_EXTERN GCKeyCode const GCKeyCodeKeypadAsterisk API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0));              /* Keypad * */
-GAMECONTROLLER_EXTERN GCKeyCode const GCKeyCodeKeypadHyphen API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0));                /* Keypad - */
-GAMECONTROLLER_EXTERN GCKeyCode const GCKeyCodeKeypadPlus API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0));                  /* Keypad + */
-GAMECONTROLLER_EXTERN GCKeyCode const GCKeyCodeKeypadEnter API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0));                 /* Keypad Enter */
-GAMECONTROLLER_EXTERN GCKeyCode const GCKeyCodeKeypad1 API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0));                     /* Keypad 1 or End */
-GAMECONTROLLER_EXTERN GCKeyCode const GCKeyCodeKeypad2 API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0));                     /* Keypad 2 or Down Arrow */
-GAMECONTROLLER_EXTERN GCKeyCode const GCKeyCodeKeypad3 API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0));                     /* Keypad 3 or Page Down */
-GAMECONTROLLER_EXTERN GCKeyCode const GCKeyCodeKeypad4 API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0));                     /* Keypad 4 or Left Arrow */
-GAMECONTROLLER_EXTERN GCKeyCode const GCKeyCodeKeypad5 API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0));                     /* Keypad 5 */
-GAMECONTROLLER_EXTERN GCKeyCode const GCKeyCodeKeypad6 API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0));                     /* Keypad 6 or Right Arrow */
-GAMECONTROLLER_EXTERN GCKeyCode const GCKeyCodeKeypad7 API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0));                     /* Keypad 7 or Home */
-GAMECONTROLLER_EXTERN GCKeyCode const GCKeyCodeKeypad8 API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0));                     /* Keypad 8 or Up Arrow */
-GAMECONTROLLER_EXTERN GCKeyCode const GCKeyCodeKeypad9 API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0));                     /* Keypad 9 or Page Up */
-GAMECONTROLLER_EXTERN GCKeyCode const GCKeyCodeKeypad0 API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0));                     /* Keypad 0 or Insert */
-GAMECONTROLLER_EXTERN GCKeyCode const GCKeyCodeKeypadPeriod API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0));                /* Keypad . or Delete */
-GAMECONTROLLER_EXTERN GCKeyCode const GCKeyCodeKeypadEqualSign API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0));             /* Keypad = */
-GAMECONTROLLER_EXTERN GCKeyCode const GCKeyCodeNonUSBackslash API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0));              /* Non-US \ or | */
-
-GAMECONTROLLER_EXTERN GCKeyCode const GCKeyCodeApplication API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0));                 /* Application */
-GAMECONTROLLER_EXTERN GCKeyCode const GCKeyCodePower API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0));                       /* Power */
-
-GAMECONTROLLER_EXTERN GCKeyCode const GCKeyCodeInternational1 API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0));              /* International1 */
-GAMECONTROLLER_EXTERN GCKeyCode const GCKeyCodeInternational2 API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0));              /* International2 */
-GAMECONTROLLER_EXTERN GCKeyCode const GCKeyCodeInternational3 API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0));              /* International3 */
-GAMECONTROLLER_EXTERN GCKeyCode const GCKeyCodeInternational4 API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0));              /* International4 */
-GAMECONTROLLER_EXTERN GCKeyCode const GCKeyCodeInternational5 API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0));              /* International5 */
-GAMECONTROLLER_EXTERN GCKeyCode const GCKeyCodeInternational6 API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0));              /* International6 */
-GAMECONTROLLER_EXTERN GCKeyCode const GCKeyCodeInternational7 API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0));              /* International7 */
-GAMECONTROLLER_EXTERN GCKeyCode const GCKeyCodeInternational8 API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0));              /* International8 */
-GAMECONTROLLER_EXTERN GCKeyCode const GCKeyCodeInternational9 API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0));              /* International9 */
+GAMECONTROLLER_EXTERN GCKeyCode const GCKeyCodeKeypadNumLock API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));               /* Keypad NumLock or Clear */
+GAMECONTROLLER_EXTERN GCKeyCode const GCKeyCodeKeypadSlash API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));                 /* Keypad / */
+GAMECONTROLLER_EXTERN GCKeyCode const GCKeyCodeKeypadAsterisk API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));              /* Keypad * */
+GAMECONTROLLER_EXTERN GCKeyCode const GCKeyCodeKeypadHyphen API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));                /* Keypad - */
+GAMECONTROLLER_EXTERN GCKeyCode const GCKeyCodeKeypadPlus API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));                  /* Keypad + */
+GAMECONTROLLER_EXTERN GCKeyCode const GCKeyCodeKeypadEnter API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));                 /* Keypad Enter */
+GAMECONTROLLER_EXTERN GCKeyCode const GCKeyCodeKeypad1 API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));                     /* Keypad 1 or End */
+GAMECONTROLLER_EXTERN GCKeyCode const GCKeyCodeKeypad2 API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));                     /* Keypad 2 or Down Arrow */
+GAMECONTROLLER_EXTERN GCKeyCode const GCKeyCodeKeypad3 API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));                     /* Keypad 3 or Page Down */
+GAMECONTROLLER_EXTERN GCKeyCode const GCKeyCodeKeypad4 API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));                     /* Keypad 4 or Left Arrow */
+GAMECONTROLLER_EXTERN GCKeyCode const GCKeyCodeKeypad5 API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));                     /* Keypad 5 */
+GAMECONTROLLER_EXTERN GCKeyCode const GCKeyCodeKeypad6 API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));                     /* Keypad 6 or Right Arrow */
+GAMECONTROLLER_EXTERN GCKeyCode const GCKeyCodeKeypad7 API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));                     /* Keypad 7 or Home */
+GAMECONTROLLER_EXTERN GCKeyCode const GCKeyCodeKeypad8 API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));                     /* Keypad 8 or Up Arrow */
+GAMECONTROLLER_EXTERN GCKeyCode const GCKeyCodeKeypad9 API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));                     /* Keypad 9 or Page Up */
+GAMECONTROLLER_EXTERN GCKeyCode const GCKeyCodeKeypad0 API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));                     /* Keypad 0 or Insert */
+GAMECONTROLLER_EXTERN GCKeyCode const GCKeyCodeKeypadPeriod API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));                /* Keypad . or Delete */
+GAMECONTROLLER_EXTERN GCKeyCode const GCKeyCodeKeypadEqualSign API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));             /* Keypad = */
+GAMECONTROLLER_EXTERN GCKeyCode const GCKeyCodeNonUSBackslash API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));              /* Non-US \ or | */
+
+GAMECONTROLLER_EXTERN GCKeyCode const GCKeyCodeApplication API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));                 /* Application */
+GAMECONTROLLER_EXTERN GCKeyCode const GCKeyCodePower API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));                       /* Power */
+
+GAMECONTROLLER_EXTERN GCKeyCode const GCKeyCodeInternational1 API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));              /* International1 */
+GAMECONTROLLER_EXTERN GCKeyCode const GCKeyCodeInternational2 API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));              /* International2 */
+GAMECONTROLLER_EXTERN GCKeyCode const GCKeyCodeInternational3 API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));              /* International3 */
+GAMECONTROLLER_EXTERN GCKeyCode const GCKeyCodeInternational4 API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));              /* International4 */
+GAMECONTROLLER_EXTERN GCKeyCode const GCKeyCodeInternational5 API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));              /* International5 */
+GAMECONTROLLER_EXTERN GCKeyCode const GCKeyCodeInternational6 API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));              /* International6 */
+GAMECONTROLLER_EXTERN GCKeyCode const GCKeyCodeInternational7 API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));              /* International7 */
+GAMECONTROLLER_EXTERN GCKeyCode const GCKeyCodeInternational8 API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));              /* International8 */
+GAMECONTROLLER_EXTERN GCKeyCode const GCKeyCodeInternational9 API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));              /* International9 */
 
 /* LANG1: On Apple keyboard for Japanese, this is the kana switch (かな) key */
 /* On Korean keyboards, this is the Hangul/English toggle key. */
-GAMECONTROLLER_EXTERN GCKeyCode const GCKeyCodeLANG1 API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0));                       /* LANG1 */
+GAMECONTROLLER_EXTERN GCKeyCode const GCKeyCodeLANG1 API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));                       /* LANG1 */
 
 /* LANG2: On Apple keyboards for Japanese, this is the alphanumeric (英数) key */
 /* On Korean keyboards, this is the Hanja conversion key. */
-GAMECONTROLLER_EXTERN GCKeyCode const GCKeyCodeLANG2 API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0));                       /* LANG2 */
+GAMECONTROLLER_EXTERN GCKeyCode const GCKeyCodeLANG2 API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));                       /* LANG2 */
 
 /* LANG3: Defines the Katakana key for Japanese USB word-processing keyboards. */
-GAMECONTROLLER_EXTERN GCKeyCode const GCKeyCodeLANG3 API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0));                       /* LANG3 */
+GAMECONTROLLER_EXTERN GCKeyCode const GCKeyCodeLANG3 API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));                       /* LANG3 */
 
 /* LANG4: Defines the Hiragana key for Japanese USB word-processing keyboards. */
-GAMECONTROLLER_EXTERN GCKeyCode const GCKeyCodeLANG4 API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0));                       /* LANG4 */
+GAMECONTROLLER_EXTERN GCKeyCode const GCKeyCodeLANG4 API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));                       /* LANG4 */
 
 /* LANG5: Defines the Zenkaku/Hankaku key for Japanese USB word-processing keyboards. */
-GAMECONTROLLER_EXTERN GCKeyCode const GCKeyCodeLANG5 API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0));                       /* LANG5 */
+GAMECONTROLLER_EXTERN GCKeyCode const GCKeyCodeLANG5 API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));                       /* LANG5 */
 
 /* LANG6-9: Reserved for language-specific functions, such as Front End Processors and Input Method Editors. */
-GAMECONTROLLER_EXTERN GCKeyCode const GCKeyCodeLANG6 API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0));                       /* LANG6 */
-GAMECONTROLLER_EXTERN GCKeyCode const GCKeyCodeLANG7 API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0));                       /* LANG7 */
-GAMECONTROLLER_EXTERN GCKeyCode const GCKeyCodeLANG8 API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0));                       /* LANG8 */
-GAMECONTROLLER_EXTERN GCKeyCode const GCKeyCodeLANG9 API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0));                       /* LANG9 */
-
-GAMECONTROLLER_EXTERN GCKeyCode const GCKeyCodeLeftControl API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0));                 /* Left Control */
-GAMECONTROLLER_EXTERN GCKeyCode const GCKeyCodeLeftShift API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0));                   /* Left Shift */
-GAMECONTROLLER_EXTERN GCKeyCode const GCKeyCodeLeftAlt API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0));                     /* Left Alt */
-GAMECONTROLLER_EXTERN GCKeyCode const GCKeyCodeLeftGUI API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0));                     /* Left GUI */
-GAMECONTROLLER_EXTERN GCKeyCode const GCKeyCodeRightControl API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0));                /* Right Control */
-GAMECONTROLLER_EXTERN GCKeyCode const GCKeyCodeRightShift API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0));                  /* Right Shift */
-GAMECONTROLLER_EXTERN GCKeyCode const GCKeyCodeRightAlt API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0));                    /* Right Alt */
-GAMECONTROLLER_EXTERN GCKeyCode const GCKeyCodeRightGUI API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0));                    /* Right GUI */
+GAMECONTROLLER_EXTERN GCKeyCode const GCKeyCodeLANG6 API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));                       /* LANG6 */
+GAMECONTROLLER_EXTERN GCKeyCode const GCKeyCodeLANG7 API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));                       /* LANG7 */
+GAMECONTROLLER_EXTERN GCKeyCode const GCKeyCodeLANG8 API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));                       /* LANG8 */
+GAMECONTROLLER_EXTERN GCKeyCode const GCKeyCodeLANG9 API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));                       /* LANG9 */
+
+GAMECONTROLLER_EXTERN GCKeyCode const GCKeyCodeLeftControl API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));                 /* Left Control */
+GAMECONTROLLER_EXTERN GCKeyCode const GCKeyCodeLeftShift API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));                   /* Left Shift */
+GAMECONTROLLER_EXTERN GCKeyCode const GCKeyCodeLeftAlt API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));                     /* Left Alt */
+GAMECONTROLLER_EXTERN GCKeyCode const GCKeyCodeLeftGUI API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));                     /* Left GUI */
+GAMECONTROLLER_EXTERN GCKeyCode const GCKeyCodeRightControl API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));                /* Right Control */
+GAMECONTROLLER_EXTERN GCKeyCode const GCKeyCodeRightShift API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));                  /* Right Shift */
+GAMECONTROLLER_EXTERN GCKeyCode const GCKeyCodeRightAlt API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));                    /* Right Alt */
+GAMECONTROLLER_EXTERN GCKeyCode const GCKeyCodeRightGUI API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));                    /* Right GUI */
 
 NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/GameController.framework/Headers/GCKeyNames.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/GameController.framework/Headers/GCKeyNames.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/GameController.framework/Headers/GCKeyNames.h	2020-07-01 15:13:40.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/GameController.framework/Headers/GCKeyNames.h	2020-07-16 19:35:43.000000000 -0400
@@ -18,152 +18,152 @@
 @see GCPhysicalInputProfile.h
 */
 
-GAMECONTROLLER_EXTERN NSString *const GCKeyA API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0));                           /* a or A */
-GAMECONTROLLER_EXTERN NSString *const GCKeyB API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0));                           /* b or B */
-GAMECONTROLLER_EXTERN NSString *const GCKeyC API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0));                           /* c or C */
-GAMECONTROLLER_EXTERN NSString *const GCKeyD API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0));                           /* d or D */
-GAMECONTROLLER_EXTERN NSString *const GCKeyE API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0));                           /* e or E */
-GAMECONTROLLER_EXTERN NSString *const GCKeyF API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0));                           /* f or F */
-GAMECONTROLLER_EXTERN NSString *const GCKeyG API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0));                           /* g or G */
-GAMECONTROLLER_EXTERN NSString *const GCKeyH API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0));                           /* h or H */
-GAMECONTROLLER_EXTERN NSString *const GCKeyI API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0));                           /* i or I */
-GAMECONTROLLER_EXTERN NSString *const GCKeyJ API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0));                           /* j or J */
-GAMECONTROLLER_EXTERN NSString *const GCKeyK API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0));                           /* k or K */
-GAMECONTROLLER_EXTERN NSString *const GCKeyL API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0));                           /* l or L */
-GAMECONTROLLER_EXTERN NSString *const GCKeyM API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0));                           /* m or M */
-GAMECONTROLLER_EXTERN NSString *const GCKeyN API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0));                           /* n or N */
-GAMECONTROLLER_EXTERN NSString *const GCKeyO API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0));                           /* o or O */
-GAMECONTROLLER_EXTERN NSString *const GCKeyP API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0));                           /* p or P */
-GAMECONTROLLER_EXTERN NSString *const GCKeyQ API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0));                           /* q or Q */
-GAMECONTROLLER_EXTERN NSString *const GCKeyR API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0));                           /* r or R */
-GAMECONTROLLER_EXTERN NSString *const GCKeyS API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0));                           /* s or S */
-GAMECONTROLLER_EXTERN NSString *const GCKeyT API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0));                           /* t or T */
-GAMECONTROLLER_EXTERN NSString *const GCKeyU API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0));                           /* u or U */
-GAMECONTROLLER_EXTERN NSString *const GCKeyV API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0));                           /* v or V */
-GAMECONTROLLER_EXTERN NSString *const GCKeyW API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0));                           /* w or W */
-GAMECONTROLLER_EXTERN NSString *const GCKeyX API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0));                           /* x or X */
-GAMECONTROLLER_EXTERN NSString *const GCKeyY API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0));                           /* y or Y */
-GAMECONTROLLER_EXTERN NSString *const GCKeyZ API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0));                           /* z or Z */
-GAMECONTROLLER_EXTERN NSString *const GCKeyOne API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0));                         /* 1 or ! */
-GAMECONTROLLER_EXTERN NSString *const GCKeyTwo API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0));                         /* 2 or @ */
-GAMECONTROLLER_EXTERN NSString *const GCKeyThree API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0));                       /* 3 or # */
-GAMECONTROLLER_EXTERN NSString *const GCKeyFour API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0));                        /* 4 or $ */
-GAMECONTROLLER_EXTERN NSString *const GCKeyFive API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0));                        /* 5 or % */
-GAMECONTROLLER_EXTERN NSString *const GCKeySix API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0));                         /* 6 or ^ */
-GAMECONTROLLER_EXTERN NSString *const GCKeySeven API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0));                       /* 7 or & */
-GAMECONTROLLER_EXTERN NSString *const GCKeyEight API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0));                       /* 8 or * */
-GAMECONTROLLER_EXTERN NSString *const GCKeyNine API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0));                        /* 9 or ( */
-GAMECONTROLLER_EXTERN NSString *const GCKeyZero API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0));                        /* 0 or ) */
-GAMECONTROLLER_EXTERN NSString *const GCKeyReturnOrEnter API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0));               /* Return (Enter) */
-GAMECONTROLLER_EXTERN NSString *const GCKeyEscape API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0));                      /* Escape */
-GAMECONTROLLER_EXTERN NSString *const GCKeyDeleteOrBackspace API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0));           /* Delete (Backspace) */
-GAMECONTROLLER_EXTERN NSString *const GCKeyTab API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0));                         /* Tab */
-GAMECONTROLLER_EXTERN NSString *const GCKeySpacebar API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0));                    /* Spacebar */
-GAMECONTROLLER_EXTERN NSString *const GCKeyHyphen API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0));                      /* - or _ */
-GAMECONTROLLER_EXTERN NSString *const GCKeyEqualSign API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0));                   /* = or + */
-GAMECONTROLLER_EXTERN NSString *const GCKeyOpenBracket API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0));                 /* [ or { */
-GAMECONTROLLER_EXTERN NSString *const GCKeyCloseBracket API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0));                /* ] or } */
-GAMECONTROLLER_EXTERN NSString *const GCKeyBackslash API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0));                   /* \ or | */
-GAMECONTROLLER_EXTERN NSString *const GCKeyNonUSPound API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0));                  /* Non-US # or _ */
-GAMECONTROLLER_EXTERN NSString *const GCKeySemicolon API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0));                   /* ; or : */
-GAMECONTROLLER_EXTERN NSString *const GCKeyQuote API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0));                       /* ' or " */
-GAMECONTROLLER_EXTERN NSString *const GCKeyGraveAccentAndTilde API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0));         /* Grave Accent and Tilde */
-GAMECONTROLLER_EXTERN NSString *const GCKeyComma API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0));                       /* , or < */
-GAMECONTROLLER_EXTERN NSString *const GCKeyPeriod API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0));                      /* . or > */
-GAMECONTROLLER_EXTERN NSString *const GCKeySlash API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0));                       /* / or ? */
-GAMECONTROLLER_EXTERN NSString *const GCKeyCapsLock API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0));                    /* Caps Lock */
+GAMECONTROLLER_EXTERN NSString *const GCKeyA API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));                           /* a or A */
+GAMECONTROLLER_EXTERN NSString *const GCKeyB API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));                           /* b or B */
+GAMECONTROLLER_EXTERN NSString *const GCKeyC API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));                           /* c or C */
+GAMECONTROLLER_EXTERN NSString *const GCKeyD API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));                           /* d or D */
+GAMECONTROLLER_EXTERN NSString *const GCKeyE API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));                           /* e or E */
+GAMECONTROLLER_EXTERN NSString *const GCKeyF API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));                           /* f or F */
+GAMECONTROLLER_EXTERN NSString *const GCKeyG API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));                           /* g or G */
+GAMECONTROLLER_EXTERN NSString *const GCKeyH API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));                           /* h or H */
+GAMECONTROLLER_EXTERN NSString *const GCKeyI API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));                           /* i or I */
+GAMECONTROLLER_EXTERN NSString *const GCKeyJ API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));                           /* j or J */
+GAMECONTROLLER_EXTERN NSString *const GCKeyK API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));                           /* k or K */
+GAMECONTROLLER_EXTERN NSString *const GCKeyL API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));                           /* l or L */
+GAMECONTROLLER_EXTERN NSString *const GCKeyM API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));                           /* m or M */
+GAMECONTROLLER_EXTERN NSString *const GCKeyN API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));                           /* n or N */
+GAMECONTROLLER_EXTERN NSString *const GCKeyO API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));                           /* o or O */
+GAMECONTROLLER_EXTERN NSString *const GCKeyP API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));                           /* p or P */
+GAMECONTROLLER_EXTERN NSString *const GCKeyQ API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));                           /* q or Q */
+GAMECONTROLLER_EXTERN NSString *const GCKeyR API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));                           /* r or R */
+GAMECONTROLLER_EXTERN NSString *const GCKeyS API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));                           /* s or S */
+GAMECONTROLLER_EXTERN NSString *const GCKeyT API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));                           /* t or T */
+GAMECONTROLLER_EXTERN NSString *const GCKeyU API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));                           /* u or U */
+GAMECONTROLLER_EXTERN NSString *const GCKeyV API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));                           /* v or V */
+GAMECONTROLLER_EXTERN NSString *const GCKeyW API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));                           /* w or W */
+GAMECONTROLLER_EXTERN NSString *const GCKeyX API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));                           /* x or X */
+GAMECONTROLLER_EXTERN NSString *const GCKeyY API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));                           /* y or Y */
+GAMECONTROLLER_EXTERN NSString *const GCKeyZ API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));                           /* z or Z */
+GAMECONTROLLER_EXTERN NSString *const GCKeyOne API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));                         /* 1 or ! */
+GAMECONTROLLER_EXTERN NSString *const GCKeyTwo API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));                         /* 2 or @ */
+GAMECONTROLLER_EXTERN NSString *const GCKeyThree API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));                       /* 3 or # */
+GAMECONTROLLER_EXTERN NSString *const GCKeyFour API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));                        /* 4 or $ */
+GAMECONTROLLER_EXTERN NSString *const GCKeyFive API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));                        /* 5 or % */
+GAMECONTROLLER_EXTERN NSString *const GCKeySix API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));                         /* 6 or ^ */
+GAMECONTROLLER_EXTERN NSString *const GCKeySeven API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));                       /* 7 or & */
+GAMECONTROLLER_EXTERN NSString *const GCKeyEight API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));                       /* 8 or * */
+GAMECONTROLLER_EXTERN NSString *const GCKeyNine API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));                        /* 9 or ( */
+GAMECONTROLLER_EXTERN NSString *const GCKeyZero API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));                        /* 0 or ) */
+GAMECONTROLLER_EXTERN NSString *const GCKeyReturnOrEnter API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));               /* Return (Enter) */
+GAMECONTROLLER_EXTERN NSString *const GCKeyEscape API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));                      /* Escape */
+GAMECONTROLLER_EXTERN NSString *const GCKeyDeleteOrBackspace API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));           /* Delete (Backspace) */
+GAMECONTROLLER_EXTERN NSString *const GCKeyTab API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));                         /* Tab */
+GAMECONTROLLER_EXTERN NSString *const GCKeySpacebar API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));                    /* Spacebar */
+GAMECONTROLLER_EXTERN NSString *const GCKeyHyphen API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));                      /* - or _ */
+GAMECONTROLLER_EXTERN NSString *const GCKeyEqualSign API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));                   /* = or + */
+GAMECONTROLLER_EXTERN NSString *const GCKeyOpenBracket API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));                 /* [ or { */
+GAMECONTROLLER_EXTERN NSString *const GCKeyCloseBracket API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));                /* ] or } */
+GAMECONTROLLER_EXTERN NSString *const GCKeyBackslash API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));                   /* \ or | */
+GAMECONTROLLER_EXTERN NSString *const GCKeyNonUSPound API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));                  /* Non-US # or _ */
+GAMECONTROLLER_EXTERN NSString *const GCKeySemicolon API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));                   /* ; or : */
+GAMECONTROLLER_EXTERN NSString *const GCKeyQuote API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));                       /* ' or " */
+GAMECONTROLLER_EXTERN NSString *const GCKeyGraveAccentAndTilde API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));         /* Grave Accent and Tilde */
+GAMECONTROLLER_EXTERN NSString *const GCKeyComma API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));                       /* , or < */
+GAMECONTROLLER_EXTERN NSString *const GCKeyPeriod API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));                      /* . or > */
+GAMECONTROLLER_EXTERN NSString *const GCKeySlash API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));                       /* / or ? */
+GAMECONTROLLER_EXTERN NSString *const GCKeyCapsLock API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));                    /* Caps Lock */
 
 /* Function keys */
-GAMECONTROLLER_EXTERN NSString *const GCKeyF1 API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0));                          /* F1 */
-GAMECONTROLLER_EXTERN NSString *const GCKeyF2 API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0));                          /* F2 */
-GAMECONTROLLER_EXTERN NSString *const GCKeyF3 API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0));                          /* F3 */
-GAMECONTROLLER_EXTERN NSString *const GCKeyF4 API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0));                          /* F4 */
-GAMECONTROLLER_EXTERN NSString *const GCKeyF5 API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0));                          /* F5 */
-GAMECONTROLLER_EXTERN NSString *const GCKeyF6 API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0));                          /* F6 */
-GAMECONTROLLER_EXTERN NSString *const GCKeyF7 API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0));                          /* F7 */
-GAMECONTROLLER_EXTERN NSString *const GCKeyF8 API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0));                          /* F8 */
-GAMECONTROLLER_EXTERN NSString *const GCKeyF9 API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0));                          /* F9 */
-GAMECONTROLLER_EXTERN NSString *const GCKeyF10 API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0));                         /* F10 */
-GAMECONTROLLER_EXTERN NSString *const GCKeyF11 API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0));                         /* F11 */
-GAMECONTROLLER_EXTERN NSString *const GCKeyF12 API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0));                         /* F12 */
-GAMECONTROLLER_EXTERN NSString *const GCKeyPrintScreen API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0));                 /* Print Screen */
-GAMECONTROLLER_EXTERN NSString *const GCKeyScrollLock API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0));                  /* Scroll Lock */
-GAMECONTROLLER_EXTERN NSString *const GCKeyPause API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0));                       /* Pause */
-GAMECONTROLLER_EXTERN NSString *const GCKeyInsert API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0));                      /* Insert */
-GAMECONTROLLER_EXTERN NSString *const GCKeyHome API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0));                        /* Home */
-GAMECONTROLLER_EXTERN NSString *const GCKeyPageUp API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0));                      /* Page Up */
-GAMECONTROLLER_EXTERN NSString *const GCKeyDeleteForward API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0));               /* Delete Forward */
-GAMECONTROLLER_EXTERN NSString *const GCKeyEnd API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0));                         /* End */
-GAMECONTROLLER_EXTERN NSString *const GCKeyPageDown API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0));                    /* Page Down */
-GAMECONTROLLER_EXTERN NSString *const GCKeyRightArrow API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0));                  /* Right Arrow */
-GAMECONTROLLER_EXTERN NSString *const GCKeyLeftArrow API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0));                   /* Left Arrow */
-GAMECONTROLLER_EXTERN NSString *const GCKeyDownArrow API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0));                   /* Down Arrow */
-GAMECONTROLLER_EXTERN NSString *const GCKeyUpArrow API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0));                     /* Up Arrow */
+GAMECONTROLLER_EXTERN NSString *const GCKeyF1 API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));                          /* F1 */
+GAMECONTROLLER_EXTERN NSString *const GCKeyF2 API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));                          /* F2 */
+GAMECONTROLLER_EXTERN NSString *const GCKeyF3 API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));                          /* F3 */
+GAMECONTROLLER_EXTERN NSString *const GCKeyF4 API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));                          /* F4 */
+GAMECONTROLLER_EXTERN NSString *const GCKeyF5 API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));                          /* F5 */
+GAMECONTROLLER_EXTERN NSString *const GCKeyF6 API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));                          /* F6 */
+GAMECONTROLLER_EXTERN NSString *const GCKeyF7 API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));                          /* F7 */
+GAMECONTROLLER_EXTERN NSString *const GCKeyF8 API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));                          /* F8 */
+GAMECONTROLLER_EXTERN NSString *const GCKeyF9 API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));                          /* F9 */
+GAMECONTROLLER_EXTERN NSString *const GCKeyF10 API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));                         /* F10 */
+GAMECONTROLLER_EXTERN NSString *const GCKeyF11 API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));                         /* F11 */
+GAMECONTROLLER_EXTERN NSString *const GCKeyF12 API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));                         /* F12 */
+GAMECONTROLLER_EXTERN NSString *const GCKeyPrintScreen API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));                 /* Print Screen */
+GAMECONTROLLER_EXTERN NSString *const GCKeyScrollLock API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));                  /* Scroll Lock */
+GAMECONTROLLER_EXTERN NSString *const GCKeyPause API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));                       /* Pause */
+GAMECONTROLLER_EXTERN NSString *const GCKeyInsert API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));                      /* Insert */
+GAMECONTROLLER_EXTERN NSString *const GCKeyHome API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));                        /* Home */
+GAMECONTROLLER_EXTERN NSString *const GCKeyPageUp API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));                      /* Page Up */
+GAMECONTROLLER_EXTERN NSString *const GCKeyDeleteForward API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));               /* Delete Forward */
+GAMECONTROLLER_EXTERN NSString *const GCKeyEnd API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));                         /* End */
+GAMECONTROLLER_EXTERN NSString *const GCKeyPageDown API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));                    /* Page Down */
+GAMECONTROLLER_EXTERN NSString *const GCKeyRightArrow API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));                  /* Right Arrow */
+GAMECONTROLLER_EXTERN NSString *const GCKeyLeftArrow API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));                   /* Left Arrow */
+GAMECONTROLLER_EXTERN NSString *const GCKeyDownArrow API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));                   /* Down Arrow */
+GAMECONTROLLER_EXTERN NSString *const GCKeyUpArrow API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));                     /* Up Arrow */
 
 /* Keypad (numpad) keys */
-GAMECONTROLLER_EXTERN NSString *const GCKeyKeypadNumLock API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0));               /* Keypad NumLock or Clear */
-GAMECONTROLLER_EXTERN NSString *const GCKeyKeypadSlash API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0));                 /* Keypad / */
-GAMECONTROLLER_EXTERN NSString *const GCKeyKeypadAsterisk API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0));              /* Keypad * */
-GAMECONTROLLER_EXTERN NSString *const GCKeyKeypadHyphen API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0));                /* Keypad - */
-GAMECONTROLLER_EXTERN NSString *const GCKeyKeypadPlus API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0));                  /* Keypad + */
-GAMECONTROLLER_EXTERN NSString *const GCKeyKeypadEnter API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0));                 /* Keypad Enter */
-GAMECONTROLLER_EXTERN NSString *const GCKeyKeypad1 API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0));                     /* Keypad 1 or End */
-GAMECONTROLLER_EXTERN NSString *const GCKeyKeypad2 API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0));                     /* Keypad 2 or Down Arrow */
-GAMECONTROLLER_EXTERN NSString *const GCKeyKeypad3 API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0));                     /* Keypad 3 or Page Down */
-GAMECONTROLLER_EXTERN NSString *const GCKeyKeypad4 API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0));                     /* Keypad 4 or Left Arrow */
-GAMECONTROLLER_EXTERN NSString *const GCKeyKeypad5 API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0));                     /* Keypad 5 */
-GAMECONTROLLER_EXTERN NSString *const GCKeyKeypad6 API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0));                     /* Keypad 6 or Right Arrow */
-GAMECONTROLLER_EXTERN NSString *const GCKeyKeypad7 API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0));                     /* Keypad 7 or Home */
-GAMECONTROLLER_EXTERN NSString *const GCKeyKeypad8 API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0));                     /* Keypad 8 or Up Arrow */
-GAMECONTROLLER_EXTERN NSString *const GCKeyKeypad9 API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0));                     /* Keypad 9 or Page Up */
-GAMECONTROLLER_EXTERN NSString *const GCKeyKeypad0 API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0));                     /* Keypad 0 or Insert */
-GAMECONTROLLER_EXTERN NSString *const GCKeyKeypadPeriod API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0));                /* Keypad . or Delete */
-GAMECONTROLLER_EXTERN NSString *const GCKeyKeypadEqualSign API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0));             /* Keypad = */
-GAMECONTROLLER_EXTERN NSString *const GCKeyNonUSBackslash API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0));              /* Non-US \ or | */
-
-GAMECONTROLLER_EXTERN NSString *const GCKeyApplication API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0));                 /* Application */
-GAMECONTROLLER_EXTERN NSString *const GCKeyPower API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0));                       /* Power */
-
-GAMECONTROLLER_EXTERN NSString *const GCKeyInternational1 API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0));              /* International1 */
-GAMECONTROLLER_EXTERN NSString *const GCKeyInternational2 API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0));              /* International2 */
-GAMECONTROLLER_EXTERN NSString *const GCKeyInternational3 API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0));              /* International3 */
-GAMECONTROLLER_EXTERN NSString *const GCKeyInternational4 API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0));              /* International4 */
-GAMECONTROLLER_EXTERN NSString *const GCKeyInternational5 API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0));              /* International5 */
-GAMECONTROLLER_EXTERN NSString *const GCKeyInternational6 API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0));              /* International6 */
-GAMECONTROLLER_EXTERN NSString *const GCKeyInternational7 API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0));              /* International7 */
-GAMECONTROLLER_EXTERN NSString *const GCKeyInternational8 API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0));              /* International8 */
-GAMECONTROLLER_EXTERN NSString *const GCKeyInternational9 API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0));              /* International9 */
+GAMECONTROLLER_EXTERN NSString *const GCKeyKeypadNumLock API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));               /* Keypad NumLock or Clear */
+GAMECONTROLLER_EXTERN NSString *const GCKeyKeypadSlash API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));                 /* Keypad / */
+GAMECONTROLLER_EXTERN NSString *const GCKeyKeypadAsterisk API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));              /* Keypad * */
+GAMECONTROLLER_EXTERN NSString *const GCKeyKeypadHyphen API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));                /* Keypad - */
+GAMECONTROLLER_EXTERN NSString *const GCKeyKeypadPlus API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));                  /* Keypad + */
+GAMECONTROLLER_EXTERN NSString *const GCKeyKeypadEnter API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));                 /* Keypad Enter */
+GAMECONTROLLER_EXTERN NSString *const GCKeyKeypad1 API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));                     /* Keypad 1 or End */
+GAMECONTROLLER_EXTERN NSString *const GCKeyKeypad2 API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));                     /* Keypad 2 or Down Arrow */
+GAMECONTROLLER_EXTERN NSString *const GCKeyKeypad3 API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));                     /* Keypad 3 or Page Down */
+GAMECONTROLLER_EXTERN NSString *const GCKeyKeypad4 API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));                     /* Keypad 4 or Left Arrow */
+GAMECONTROLLER_EXTERN NSString *const GCKeyKeypad5 API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));                     /* Keypad 5 */
+GAMECONTROLLER_EXTERN NSString *const GCKeyKeypad6 API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));                     /* Keypad 6 or Right Arrow */
+GAMECONTROLLER_EXTERN NSString *const GCKeyKeypad7 API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));                     /* Keypad 7 or Home */
+GAMECONTROLLER_EXTERN NSString *const GCKeyKeypad8 API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));                     /* Keypad 8 or Up Arrow */
+GAMECONTROLLER_EXTERN NSString *const GCKeyKeypad9 API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));                     /* Keypad 9 or Page Up */
+GAMECONTROLLER_EXTERN NSString *const GCKeyKeypad0 API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));                     /* Keypad 0 or Insert */
+GAMECONTROLLER_EXTERN NSString *const GCKeyKeypadPeriod API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));                /* Keypad . or Delete */
+GAMECONTROLLER_EXTERN NSString *const GCKeyKeypadEqualSign API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));             /* Keypad = */
+GAMECONTROLLER_EXTERN NSString *const GCKeyNonUSBackslash API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));              /* Non-US \ or | */
+
+GAMECONTROLLER_EXTERN NSString *const GCKeyApplication API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));                 /* Application */
+GAMECONTROLLER_EXTERN NSString *const GCKeyPower API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));                       /* Power */
+
+GAMECONTROLLER_EXTERN NSString *const GCKeyInternational1 API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));              /* International1 */
+GAMECONTROLLER_EXTERN NSString *const GCKeyInternational2 API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));              /* International2 */
+GAMECONTROLLER_EXTERN NSString *const GCKeyInternational3 API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));              /* International3 */
+GAMECONTROLLER_EXTERN NSString *const GCKeyInternational4 API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));              /* International4 */
+GAMECONTROLLER_EXTERN NSString *const GCKeyInternational5 API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));              /* International5 */
+GAMECONTROLLER_EXTERN NSString *const GCKeyInternational6 API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));              /* International6 */
+GAMECONTROLLER_EXTERN NSString *const GCKeyInternational7 API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));              /* International7 */
+GAMECONTROLLER_EXTERN NSString *const GCKeyInternational8 API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));              /* International8 */
+GAMECONTROLLER_EXTERN NSString *const GCKeyInternational9 API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));              /* International9 */
 
 /* LANG1: On Apple keyboard for Japanese, this is the kana switch (かな) key */
 /* On Korean keyboards, this is the Hangul/English toggle key. */
-GAMECONTROLLER_EXTERN NSString *const GCKeyLANG1 API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0));                       /* LANG1 */
+GAMECONTROLLER_EXTERN NSString *const GCKeyLANG1 API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));                       /* LANG1 */
 
 /* LANG2: On Apple keyboards for Japanese, this is the alphanumeric (英数) key */
 /* On Korean keyboards, this is the Hanja conversion key. */
-GAMECONTROLLER_EXTERN NSString *const GCKeyLANG2 API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0));                       /* LANG2 */
+GAMECONTROLLER_EXTERN NSString *const GCKeyLANG2 API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));                       /* LANG2 */
 
 /* LANG3: Defines the Katakana key for Japanese USB word-processing keyboards. */
-GAMECONTROLLER_EXTERN NSString *const GCKeyLANG3 API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0));                       /* LANG3 */
+GAMECONTROLLER_EXTERN NSString *const GCKeyLANG3 API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));                       /* LANG3 */
 
 /* LANG4: Defines the Hiragana key for Japanese USB word-processing keyboards. */
-GAMECONTROLLER_EXTERN NSString *const GCKeyLANG4 API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0));                       /* LANG4 */
+GAMECONTROLLER_EXTERN NSString *const GCKeyLANG4 API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));                       /* LANG4 */
 
 /* LANG5: Defines the Zenkaku/Hankaku key for Japanese USB word-processing keyboards. */
-GAMECONTROLLER_EXTERN NSString *const GCKeyLANG5 API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0));                       /* LANG5 */
+GAMECONTROLLER_EXTERN NSString *const GCKeyLANG5 API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));                       /* LANG5 */
 
 /* LANG6-9: Reserved for language-specific functions, such as Front End Processors and Input Method Editors. */
-GAMECONTROLLER_EXTERN NSString *const GCKeyLANG6 API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0));                       /* LANG6 */
-GAMECONTROLLER_EXTERN NSString *const GCKeyLANG7 API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0));                       /* LANG7 */
-GAMECONTROLLER_EXTERN NSString *const GCKeyLANG8 API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0));                       /* LANG8 */
-GAMECONTROLLER_EXTERN NSString *const GCKeyLANG9 API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0));                       /* LANG9 */
-
-GAMECONTROLLER_EXTERN NSString *const GCKeyLeftControl API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0));                 /* Left Control */
-GAMECONTROLLER_EXTERN NSString *const GCKeyLeftShift API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0));                   /* Left Shift */
-GAMECONTROLLER_EXTERN NSString *const GCKeyLeftAlt API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0));                     /* Left Alt */
-GAMECONTROLLER_EXTERN NSString *const GCKeyLeftGUI API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0));                     /* Left GUI */
-GAMECONTROLLER_EXTERN NSString *const GCKeyRightControl API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0));                /* Right Control */
-GAMECONTROLLER_EXTERN NSString *const GCKeyRightShift API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0));                  /* Right Shift */
-GAMECONTROLLER_EXTERN NSString *const GCKeyRightAlt API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0));                    /* Right Alt */
-GAMECONTROLLER_EXTERN NSString *const GCKeyRightGUI API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0));                    /* Right GUI */
+GAMECONTROLLER_EXTERN NSString *const GCKeyLANG6 API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));                       /* LANG6 */
+GAMECONTROLLER_EXTERN NSString *const GCKeyLANG7 API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));                       /* LANG7 */
+GAMECONTROLLER_EXTERN NSString *const GCKeyLANG8 API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));                       /* LANG8 */
+GAMECONTROLLER_EXTERN NSString *const GCKeyLANG9 API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));                       /* LANG9 */
+
+GAMECONTROLLER_EXTERN NSString *const GCKeyLeftControl API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));                 /* Left Control */
+GAMECONTROLLER_EXTERN NSString *const GCKeyLeftShift API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));                   /* Left Shift */
+GAMECONTROLLER_EXTERN NSString *const GCKeyLeftAlt API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));                     /* Left Alt */
+GAMECONTROLLER_EXTERN NSString *const GCKeyLeftGUI API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));                     /* Left GUI */
+GAMECONTROLLER_EXTERN NSString *const GCKeyRightControl API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));                /* Right Control */
+GAMECONTROLLER_EXTERN NSString *const GCKeyRightShift API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));                  /* Right Shift */
+GAMECONTROLLER_EXTERN NSString *const GCKeyRightAlt API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));                    /* Right Alt */
+GAMECONTROLLER_EXTERN NSString *const GCKeyRightGUI API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));                    /* Right GUI */
 
 NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/GameController.framework/Headers/GCKeyboard.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/GameController.framework/Headers/GCKeyboard.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/GameController.framework/Headers/GCKeyboard.h	2020-06-13 21:00:21.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/GameController.framework/Headers/GCKeyboard.h	2020-07-17 06:23:09.000000000 -0400
@@ -23,8 +23,8 @@
  @see NSNotificationCetner
  @note All connected keyboards are coalesced into one keyboard object, so notification about connection/disconnection will only be delivered once until last keyboard disconnects.
  */
-GAMECONTROLLER_EXTERN NSString *const GCKeyboardDidConnectNotification API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0));
-GAMECONTROLLER_EXTERN NSString *const GCKeyboardDidDisconnectNotification API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0));
+GAMECONTROLLER_EXTERN NSString *const GCKeyboardDidConnectNotification API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));
+GAMECONTROLLER_EXTERN NSString *const GCKeyboardDidDisconnectNotification API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));
 
 /**
  GCKeyboard is available to an application that links to GameController.framework
@@ -34,7 +34,7 @@
  
  @note All connected keyboards are coalesced into one keyboard object, so notification about connection/disconnection will only be delivered once.
  */
-API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0))
+API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0))
 @interface GCKeyboard : NSObject<GCDevice>
 
 /**
@@ -42,13 +42,13 @@
  
  This profile allows you to query buttons and button state
  */
-@property (nonatomic, strong, readonly, nullable) GCKeyboardInput *keyboardInput API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0));
+@property (nonatomic, strong, readonly, nullable) GCKeyboardInput *keyboardInput API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));
 
 /**
  Keyboard object that represents all keyboards connected to the device
  Should be used to query key states every time input needs to be handled
  */
-@property (class, atomic, strong, readonly, nullable) GCKeyboard *coalescedKeyboard API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0));
+@property (class, atomic, strong, readonly, nullable) GCKeyboard *coalescedKeyboard API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));
 
 @end
 
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/GameController.framework/Headers/GCKeyboardInput.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/GameController.framework/Headers/GCKeyboardInput.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/GameController.framework/Headers/GCKeyboardInput.h	2020-06-13 21:00:21.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/GameController.framework/Headers/GCKeyboardInput.h	2020-07-17 06:23:09.000000000 -0400
@@ -16,7 +16,7 @@
         
  GCKeyboardInput is designed primarly for input polling. For the best text input experience, UIKit/AppKit usage is recommended.
  */
-API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0))
+API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0))
 @interface GCKeyboardInput : GCPhysicalInputProfile
 
 /**
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/GameController.framework/Headers/GCMicroGamepad.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/GameController.framework/Headers/GCMicroGamepad.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/GameController.framework/Headers/GCMicroGamepad.h	2020-06-08 01:15:27.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/GameController.framework/Headers/GCMicroGamepad.h	2020-07-17 21:39:52.000000000 -0400
@@ -26,7 +26,19 @@
  and depend on, no matter the underlying hardware.
  */
 API_AVAILABLE(macos(10.11), ios(9.0), tvos(9.0))
+#pragma clang diagnostic push
+#pragma clang diagnostic ignored "-Wunguarded-availability"
 @interface GCMicroGamepad : GCPhysicalInputProfile
+#pragma clang diagnostic pop
+
+/**
+ A profile keeps a reference to the controller that this profile is mapping input from.
+ */
+#if !__has_feature(objc_arc)
+@property (nonatomic, readonly, assign) GCController *controller;
+#else
+@property (nonatomic, readonly, weak) GCController *controller;
+#endif
 
 /**
  Set this block if you want to be notified when a value on a element changed. If multiple elements have changed this block will be called
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/GameController.framework/Headers/GCMotion.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/GameController.framework/Headers/GCMotion.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/GameController.framework/Headers/GCMotion.h	2020-06-08 01:15:27.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/GameController.framework/Headers/GCMotion.h	2020-07-16 19:34:08.000000000 -0400
@@ -122,7 +122,7 @@
  
  @see sensorsActive
  */
-@property (nonatomic, readonly) BOOL sensorsRequireManualActivation API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0));
+@property (nonatomic, readonly) BOOL sensorsRequireManualActivation API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));
 
 /**
  Set this property to YES when you wish to receive motion data from the controller. When you set this property to NO, the motion sensors
@@ -133,7 +133,17 @@
  
  @see sensorsRequireManualActivation
 */
-@property (nonatomic) BOOL sensorsActive API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0));
+@property (nonatomic) BOOL sensorsActive API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));
+
+/**
+ Returns YES if the controller is capable of reporting gravity and user acceleration separately.
+ 
+ @note Some controllers do not separate gravity from user acceleration, and only report the total acceleration of the controller.
+ Query whether the connected controller has the ability to separate gravity and user acceleration, and it doesn’t, use acceleration instead.
+ 
+ @see acceleration
+*/
+@property (nonatomic, readonly) BOOL hasGravityAndUserAcceleration API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));
 
 /**
  The gravity vector expressed in the controller's reference frame.
@@ -141,6 +151,7 @@
  Note that the total acceleration of the controller is equal to gravity plus userAcceleration.
  
  @see userAcceleration
+ @see acceleration
  */
 @property (nonatomic, readonly) GCAcceleration gravity;
 
@@ -149,24 +160,33 @@
  
  Note that the total acceleration of the controller is equal to gravity plus userAcceleration.
  
- @see userAcceleration
+ @see gravity
+ @see acceleration
  */
 @property (nonatomic, readonly) GCAcceleration userAcceleration;
 
 /**
+ The total acceleration of the controller.
+
+ @see gravity
+ @see userAcceleration
+ */
+@property (nonatomic, readonly) GCAcceleration acceleration API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));
+
+/**
  The controller generating the motion data has sensors that can accurately determine the current attitude and rotation rate. If this is enabled the motion data for attitude and rotation rate are usable for inputs.
  */
-@property (nonatomic, readonly) BOOL hasAttitudeAndRotationRate API_DEPRECATED("hasAttitudeAndRotationRate has been deprecated, use -hasAttitude and -hasRotationRate instead", macos(10.13, 10.16), ios(11.0, 14.0), tvos(11.0, 14.0));
+@property (nonatomic, readonly) BOOL hasAttitudeAndRotationRate API_DEPRECATED("hasAttitudeAndRotationRate has been deprecated, use -hasAttitude and -hasRotationRate instead", macos(10.13, 11.0), ios(11.0, 14.0), tvos(11.0, 14.0));
 
 /**
  The controller generating the motion data has sensors that can accurately determine the current attitude. If this is enabled the motion data for attitude is usable for inputs.
  */
-@property (nonatomic, readonly) BOOL hasAttitude API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0));
+@property (nonatomic, readonly) BOOL hasAttitude API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));
 
 /**
  The controller generating the motion data has sensors that can accurately determine the current rotation rate. If this is enabled the motion data for rotation rate is usable for inputs.
  */
-@property (nonatomic, readonly) BOOL hasRotationRate API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0));
+@property (nonatomic, readonly) BOOL hasRotationRate API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));
 
 /**
  The current attitude of the controller.
@@ -203,6 +223,14 @@
 - (void)setUserAcceleration:(GCAcceleration)userAcceleration API_AVAILABLE(macos(10.15), ios(13.0), tvos(13.0));
 
 /**
+ Sets the acceleration that the user is giving to the controller.
+ 
+ @note If the controller's snapshot flag is set to NO, this method has no effect.
+ @see userAcceleration
+ */
+- (void)setAcceleration:(GCAcceleration)acceleration API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));
+
+/**
  Sets the current rotation rate of the controller.
  
  @note If the controller's snapshot flag is set to NO, this method has no effect.
@@ -224,7 +252,7 @@
  @note If the controller's snapshot flag is set to NO, this method has no effect.
  @see GCController.snapshot
  */
-- (void) setStateFromMotion:(GCMotion *)motion API_AVAILABLE(macos(10.15), ios(13.0), tvos(13.0));
+- (void)setStateFromMotion:(GCMotion *)motion API_AVAILABLE(macos(10.15), ios(13.0), tvos(13.0));
 
 @end
 
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/GameController.framework/Headers/GCMouse.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/GameController.framework/Headers/GCMouse.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/GameController.framework/Headers/GCMouse.h	2020-06-13 21:00:21.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/GameController.framework/Headers/GCMouse.h	2020-07-17 06:23:09.000000000 -0400
@@ -34,8 +34,8 @@
  @see NSNotificationCenter
  @see GCMouse.mice
  */
-GAMECONTROLLER_EXTERN NSString *const GCMouseDidConnectNotification API_AVAILABLE(macos(10.16), ios(14.0));
-GAMECONTROLLER_EXTERN NSString *const GCMouseDidDisconnectNotification API_AVAILABLE(macos(10.16), ios(14.0));
+GAMECONTROLLER_EXTERN NSString *const GCMouseDidConnectNotification API_AVAILABLE(macos(11.0), ios(14.0));
+GAMECONTROLLER_EXTERN NSString *const GCMouseDidDisconnectNotification API_AVAILABLE(macos(11.0), ios(14.0));
 
 /**
 Use these constants with NSNotificationCenter to listen to a controller becoming the most recently used mouse.
@@ -56,8 +56,8 @@
 @see GCMouse.mice
 @see GCMouse.current
 */
-GAMECONTROLLER_EXTERN NSString *const GCMouseDidBecomeCurrentNotification API_AVAILABLE(macos(10.16), ios(14.0));
-GAMECONTROLLER_EXTERN NSString *const GCMouseDidStopBeingCurrentNotification API_AVAILABLE(macos(10.16), ios(14.0));
+GAMECONTROLLER_EXTERN NSString *const GCMouseDidBecomeCurrentNotification API_AVAILABLE(macos(11.0), ios(14.0));
+GAMECONTROLLER_EXTERN NSString *const GCMouseDidStopBeingCurrentNotification API_AVAILABLE(macos(11.0), ios(14.0));
 
 /**
  Mice are available to an application that links to GameController.framework. There are 2 ways to access mice
@@ -66,7 +66,7 @@
  1: Querying for the current array of mice using [GCMouse mice]
  2: Registering for Connection/Disconnection notifications from NSNotificationCenter.
  */
-API_AVAILABLE(macos(10.16), ios(14.0))
+API_AVAILABLE(macos(11.0), ios(14.0))
 @interface GCMouse : NSObject<GCDevice>
 
 /**
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/GameController.framework/Headers/GCMouseInput.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/GameController.framework/Headers/GCMouseInput.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/GameController.framework/Headers/GCMouseInput.h	2020-06-13 21:00:21.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/GameController.framework/Headers/GCMouseInput.h	2020-07-17 06:23:09.000000000 -0400
@@ -20,7 +20,7 @@
  It only provides information about raw mouse movement deltas. For the valid cursor position
  at given point in time, use UIHoverGestureRecognizer and NSEvent.mouseLocation.
  */
-API_AVAILABLE(macos(10.16), ios(14.0))
+API_AVAILABLE(macos(11.0), ios(14.0))
 @interface GCMouseInput : GCPhysicalInputProfile
 
 /**
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/GameController.framework/Headers/GCPhysicalInputProfile.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/GameController.framework/Headers/GCPhysicalInputProfile.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/GameController.framework/Headers/GCPhysicalInputProfile.h	2020-06-08 01:15:28.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/GameController.framework/Headers/GCPhysicalInputProfile.h	2020-07-16 19:34:08.000000000 -0400
@@ -29,18 +29,18 @@
 A profile maps the hardware notion of a controller into a logical controller. One that a developer can design for
 and depend on, no matter the underlying hardware.
 */
-API_AVAILABLE(macos(10.9), ios(7.0), tvos(7.0))
+API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0))
 @interface GCPhysicalInputProfile : NSObject
 
 /**
  A profile keeps a reference to the device that this profile is mapping input from
  */
-@property (nonatomic, readonly, weak) id<GCDevice> device;
+@property (nonatomic, readonly, weak) id<GCDevice> device API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));
 
 /**
  The last time elements of this profile were updated.
  */
-@property (atomic, readonly) NSTimeInterval lastEventTimestamp API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0));
+@property (atomic, readonly) NSTimeInterval lastEventTimestamp API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));
 
 /**
  The following properties allow for runtime lookup of any input element on a profile, when provided with a valid alias.
@@ -49,18 +49,18 @@
  @example extendedGamepad.dpads["Left Thumbstick"] == extendedGamepad.leftThumbstick // YES
  @example extendedGamepad.dpads["Button B"] // returns nil, "Button B" is not a GCControllerDirectionPad
 */
-@property (nonatomic, readonly, strong) NSDictionary<NSString *, GCDeviceElement *> *elements API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0));
-@property (nonatomic, readonly, strong) NSDictionary<NSString *, GCDeviceButtonInput *> *buttons API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0));
-@property (nonatomic, readonly, strong) NSDictionary<NSString *, GCDeviceAxisInput *> *axes API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0));
-@property (nonatomic, readonly, strong) NSDictionary<NSString *, GCDeviceDirectionPad *> *dpads API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0));
+@property (nonatomic, readonly, strong) NSDictionary<NSString *, GCDeviceElement *> *elements API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));
+@property (nonatomic, readonly, strong) NSDictionary<NSString *, GCDeviceButtonInput *> *buttons API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));
+@property (nonatomic, readonly, strong) NSDictionary<NSString *, GCDeviceAxisInput *> *axes API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));
+@property (nonatomic, readonly, strong) NSDictionary<NSString *, GCDeviceDirectionPad *> *dpads API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));
 
 /**
  The following properties allow for dynamic querying of the input elements available on a profile.
 */
-@property (nonatomic, readonly, strong) NSSet<GCDeviceElement *> *allElements API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0));
-@property (nonatomic, readonly, strong) NSSet<GCDeviceButtonInput *> *allButtons API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0));
-@property (nonatomic, readonly, strong) NSSet<GCDeviceAxisInput *> *allAxes API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0));
-@property (nonatomic, readonly, strong) NSSet<GCDeviceDirectionPad *> *allDpads API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0));
+@property (nonatomic, readonly, strong) NSSet<GCDeviceElement *> *allElements API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));
+@property (nonatomic, readonly, strong) NSSet<GCDeviceButtonInput *> *allButtons API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));
+@property (nonatomic, readonly, strong) NSSet<GCDeviceAxisInput *> *allAxes API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));
+@property (nonatomic, readonly, strong) NSSet<GCDeviceDirectionPad *> *allDpads API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));
 
 /**
  Profile elements can be accessed using keyed subscript notation, with a valid alias of its inputs.
@@ -69,7 +69,7 @@
  @example microGamepad["Button X"] == microGamepad.buttonX // YES
  @note Equivalent to -elements
  */
-- (__kindof GCDeviceElement * _Nullable)objectForKeyedSubscript:(NSString *)key API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0));
+- (__kindof GCDeviceElement * _Nullable)objectForKeyedSubscript:(NSString *)key API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));
 
 /**
  Polls the state vector of the physical input input and saves it to a new and writable instance of GCPhysicalInputProfile.
@@ -80,7 +80,7 @@
  @see snapshot
  @return A new physical input profile with the duplicated state vector of the current physical input
  */
-- (instancetype)capture API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0));
+- (instancetype)capture API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));
 
 /**
  Sets the state vector of the physical input profile to a copy of the passed in physical input profile's state vector.
@@ -88,7 +88,7 @@
  @note If the controller's snapshot flag is set to NO, this method has no effect.
  @see GCController.snapshot
  */
-- (void)setStateFromPhysicalInput:(GCPhysicalInputProfile *)physicalInput;
+- (void)setStateFromPhysicalInput:(GCPhysicalInputProfile *)physicalInput API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0));
 
 @end
 
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/GameController.framework/Headers/GCXboxGamepad.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/GameController.framework/Headers/GCXboxGamepad.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/GameController.framework/Headers/GCXboxGamepad.h	2020-06-13 21:00:21.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/GameController.framework/Headers/GCXboxGamepad.h	2020-07-17 06:23:09.000000000 -0400
@@ -12,7 +12,7 @@
 
  @see GCExtendedGamepad
 */
-API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0))
+API_AVAILABLE(macos(11.0), ios(14.0), tvos(14.0))
 @interface GCXboxGamepad : GCExtendedGamepad
 
 /**

```