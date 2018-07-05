#HealthKit.framework
https://github.com/xamarin/xamarin-macios/pull/4405

``` diff
diff -ruN /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/HealthKit.framework/Headers/HKWorkoutSession.h /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/HealthKit.framework/Headers/HKWorkoutSession.h
--- /Applications/Xcode10-beta2.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/HealthKit.framework/Headers/HKWorkoutSession.h	2018-06-14 08:49:32.000000000 -0400
+++ /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/HealthKit.framework/Headers/HKWorkoutSession.h	2018-06-29 10:30:43.000000000 -0400
@@ -135,23 +135,26 @@
 - (void)prepare API_AVAILABLE(watchos(5.0));
 
 /*!
- @method        startActivity
+ @method        startActivityWithDate:
+
+ @param         date                Start date for the workout session activity
  @abstract      Starts the workout session activity.
  @discussion    This method will asynchronously begin the workout session activity. The state of the workout session will
                 transition to HKWorkoutSessionStateRunning. Once a session activity is started the system will be in session
                 mode and sensor algorithms will be applied to generate data for the workout activity.
  */
-- (void)startActivity API_AVAILABLE(watchos(5.0));
+- (void)startActivityWithDate:(nullable NSDate *)date API_AVAILABLE(watchos(5.0));
 
 /*!
- @method        stopActivity
+ @method        stopActivityWithDate:
+ @param         date                Stop date for the workout session activity
  @abstract      Stops the workout session activity.
  @discussion    This method will asynchronously stop the session activity if it is currently running. The state of the workout
                 session will transition to HKWorkoutSessionStateStopped. Once a workout session is stopped, it cannot be reused to
                 start a new workout session. Sensor algorithms will be stopped and no new data will be generated for this session.
                 However, the system will remain in session mode.
  */
-- (void)stopActivity API_AVAILABLE(watchos(5.0));
+- (void)stopActivityWithDate:(nullable NSDate *)date API_AVAILABLE(watchos(5.0));
 
 /*!
  @method        end

```