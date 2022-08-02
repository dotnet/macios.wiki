#GameController.framework
https://github.com/xamarin/xamarin-macios/pull/9265

``` diff
diff -ruN /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameController.framework/Headers/GCColor.h /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameController.framework/Headers/GCColor.h
--- /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameController.framework/Headers/GCColor.h	2020-06-18 10:46:49.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameController.framework/Headers/GCColor.h	2020-07-01 15:08:28.000000000 -0400
@@ -10,9 +10,9 @@
 NS_ASSUME_NONNULL_BEGIN
 
 /**
- Represents a color used by a GCControllerLight.
+ Represents a color used by a GCDeviceLight.
  
- @see GCControllerLight
+ @see GCDeviceLight
 */
 API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0))
 @interface GCColor : NSObject<NSCopying, NSSecureCoding>
diff -ruN /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameController.framework/Headers/GCDevice.h /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameController.framework/Headers/GCDevice.h
--- /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameController.framework/Headers/GCDevice.h	2020-06-18 10:46:50.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameController.framework/Headers/GCDevice.h	2020-07-01 15:08:28.000000000 -0400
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
diff -ruN /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameController.framework/Headers/GCDeviceBattery.h /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameController.framework/Headers/GCDeviceBattery.h
--- /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameController.framework/Headers/GCDeviceBattery.h	2020-06-18 10:46:50.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameController.framework/Headers/GCDeviceBattery.h	2020-07-01 15:08:28.000000000 -0400
@@ -22,7 +22,7 @@
     GCDeviceBatteryStateDischarging,
     GCDeviceBatteryStateCharging,
     GCDeviceBatteryStateFull
-} NS_SWIFT_NAME(GCDevice.BatteryState);
+} NS_SWIFT_NAME(GCDeviceBattery.State);
 
 /**
  A controller battery is an abstract representation of the battery level and battery status of a GCController instance.
diff -ruN /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameController.framework/Headers/GCDeviceHaptics.h /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameController.framework/Headers/GCDeviceHaptics.h
--- /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameController.framework/Headers/GCDeviceHaptics.h	2020-06-18 10:46:49.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameController.framework/Headers/GCDeviceHaptics.h	2020-07-01 15:08:28.000000000 -0400
@@ -32,6 +32,8 @@
 GAMECONTROLLER_EXTERN GCHapticsLocality const GCHapticsLocalityLeftTrigger API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0));
 GAMECONTROLLER_EXTERN GCHapticsLocality const GCHapticsLocalityRightTrigger API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0));
 
+GAMECONTROLLER_EXTERN const float GCHapticDurationInfinite API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0));
+
 API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0))
 @interface GCDeviceHaptics : NSObject
 
diff -ruN /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameController.framework/Headers/GCExtendedGamepad.h /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameController.framework/Headers/GCExtendedGamepad.h
--- /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameController.framework/Headers/GCExtendedGamepad.h	2020-06-18 10:48:20.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameController.framework/Headers/GCExtendedGamepad.h	2020-07-01 15:09:40.000000000 -0400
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
diff -ruN /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameController.framework/Headers/GCGamepad.h /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameController.framework/Headers/GCGamepad.h
--- /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameController.framework/Headers/GCGamepad.h	2020-06-18 10:46:50.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameController.framework/Headers/GCGamepad.h	2020-07-01 15:08:28.000000000 -0400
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
diff -ruN /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameController.framework/Headers/GCMicroGamepad.h /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameController.framework/Headers/GCMicroGamepad.h
--- /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameController.framework/Headers/GCMicroGamepad.h	2020-06-18 10:48:20.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameController.framework/Headers/GCMicroGamepad.h	2020-07-01 15:12:15.000000000 -0400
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
diff -ruN /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameController.framework/Headers/GCMotion.h /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameController.framework/Headers/GCMotion.h
--- /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameController.framework/Headers/GCMotion.h	2020-06-18 10:41:38.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameController.framework/Headers/GCMotion.h	2020-07-01 15:08:28.000000000 -0400
@@ -136,11 +136,22 @@
 @property (nonatomic) BOOL sensorsActive API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0));
 
 /**
+ Returns YES if the controller is capable of reporting gravity and user acceleration separately.
+ 
+ @note Some controllers do not separate gravity from user acceleration, and only report the total acceleration of the controller.
+ Query whether the connected controller has the ability to separate gravity and user acceleration, and it doesn’t, use acceleration instead.
+ 
+ @see acceleration
+*/
+@property (nonatomic, readonly) BOOL hasGravityAndUserAcceleration API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0));
+
+/**
  The gravity vector expressed in the controller's reference frame.
  
  Note that the total acceleration of the controller is equal to gravity plus userAcceleration.
  
  @see userAcceleration
+ @see acceleration
  */
 @property (nonatomic, readonly) GCAcceleration gravity;
 
@@ -149,11 +160,20 @@
  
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
+@property (nonatomic, readonly) GCAcceleration acceleration API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0));
+
+/**
  The controller generating the motion data has sensors that can accurately determine the current attitude and rotation rate. If this is enabled the motion data for attitude and rotation rate are usable for inputs.
  */
 @property (nonatomic, readonly) BOOL hasAttitudeAndRotationRate API_DEPRECATED("hasAttitudeAndRotationRate has been deprecated, use -hasAttitude and -hasRotationRate instead", macos(10.13, 10.16), ios(11.0, 14.0), tvos(11.0, 14.0));
@@ -203,6 +223,14 @@
 - (void)setUserAcceleration:(GCAcceleration)userAcceleration API_AVAILABLE(macos(10.15), ios(13.0), tvos(13.0));
 
 /**
+ Sets the acceleration that the user is giving to the controller.
+ 
+ @note If the controller's snapshot flag is set to NO, this method has no effect.
+ @see userAcceleration
+ */
+- (void)setAcceleration:(GCAcceleration)acceleration API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0));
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
 
diff -ruN /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameController.framework/Headers/GCPhysicalInputProfile.h /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameController.framework/Headers/GCPhysicalInputProfile.h
--- /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameController.framework/Headers/GCPhysicalInputProfile.h	2020-06-08 01:15:28.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/AppleTVOS.platform/Developer/SDKs/AppleTVOS.sdk/System/Library/Frameworks/GameController.framework/Headers/GCPhysicalInputProfile.h	2020-07-01 15:08:28.000000000 -0400
@@ -29,13 +29,13 @@
 A profile maps the hardware notion of a controller into a logical controller. One that a developer can design for
 and depend on, no matter the underlying hardware.
 */
-API_AVAILABLE(macos(10.9), ios(7.0), tvos(7.0))
+API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0))
 @interface GCPhysicalInputProfile : NSObject
 
 /**
  A profile keeps a reference to the device that this profile is mapping input from
  */
-@property (nonatomic, readonly, weak) id<GCDevice> device;
+@property (nonatomic, readonly, weak) id<GCDevice> device API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0));
 
 /**
  The last time elements of this profile were updated.
@@ -88,7 +88,7 @@
  @note If the controller's snapshot flag is set to NO, this method has no effect.
  @see GCController.snapshot
  */
-- (void)setStateFromPhysicalInput:(GCPhysicalInputProfile *)physicalInput;
+- (void)setStateFromPhysicalInput:(GCPhysicalInputProfile *)physicalInput API_AVAILABLE(macos(10.16), ios(14.0), tvos(14.0));
 
 @end
 

```