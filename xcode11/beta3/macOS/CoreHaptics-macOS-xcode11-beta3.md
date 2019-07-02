#CoreHaptics.framework

``` diff
diff -ruN /tmp/95550-21666/CoreHaptics.framework/Headers/CHHapticDeviceCapability.h /Applications/Xcode11-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreHaptics.framework/Headers/CHHapticDeviceCapability.h
--- /tmp/95550-21666/CoreHaptics.framework/Headers/CHHapticDeviceCapability.h	2019-07-02 15:22:08.000000000 -0400
+++ /Applications/Xcode11-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreHaptics.framework/Headers/CHHapticDeviceCapability.h	2019-06-24 22:59:06.000000000 -0400
@@ -13,6 +13,7 @@
  ==================================================================================================*/
 
 #import <CoreHaptics/CHHapticParameter.h>
+#import <CoreHaptics/CHHapticEvent.h>
 
 NS_ASSUME_NONNULL_BEGIN
 
@@ -65,15 +66,18 @@
 
 /*! @method attributesForEventParameter:
  	@abstract
- 		Return information about the given CHHapticEventParameter.
+ 		Return information about the given CHHapticEventParameter as it applies to the specified event type.
  	@param inParameter
  		A CHHapticEventParameter to be queried.
+ 	@param type
+ 		A CHHapticEventType to be queried.
  	@param outError
  		If the operation fails, this will be set to a valid NSError describing the error.
  	@discussion
  		These values may vary across different device types.
  */
 - (nullable id<CHHapticParameterAttributes>) attributesForEventParameter:(CHHapticEventParameterID)inParameter
+															   eventType:(CHHapticEventType)type
 																   error:(NSError**)outError;
 
 /*! @method attributesForEventParameter:
diff -ruN /tmp/95550-21666/CoreHaptics.framework/Headers/CHHapticEngine.h /Applications/Xcode11-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreHaptics.framework/Headers/CHHapticEngine.h
--- /tmp/95550-21666/CoreHaptics.framework/Headers/CHHapticEngine.h	2019-07-02 15:22:08.000000000 -0400
+++ /Applications/Xcode11-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreHaptics.framework/Headers/CHHapticEngine.h	2019-06-28 09:40:26.000000000 -0400
@@ -38,21 +38,35 @@
 	@param error
 		If the call fails, this is set to a valid NSError describing the error.
 	@discussion
-		In general, callbacks arrive on a non-main thread and it is the client's responsibility to handle them
-		in a thread-safe manner.
+		All callbacks are delivered on an internal queue which guarantees proper delivery order and allows reentrant calls to the API.
  */
 typedef void (^CHHapticCompletionHandler)(NSError *_Nullable error);
 
-/*!	@typedef CHHapticTimeoutHandler
+/*!	@enum CHHapticEngineFinishedAction
 	@abstract
-		A block which is called asynchronously when the engine detects that it has been idle for a period of time.
+		Constants indicating what the engine should do in response to the finished handler being called.
+
+	@constant	CHHapticEngineFinishedActionStopEngine
+ 		Stop the engine.  This is useful if the client knows that the client is about to go inactive.
+ 
+	@constant	CHHapticEngineFinishedActionLeaveEngineRunning
+ 		Do not stop the engine.  This is useful if the client expects more activity.
+ */
+typedef NS_ENUM(NSInteger, CHHapticEngineFinishedAction) {
+	CHHapticEngineFinishedActionStopEngine	= 1,
+	CHHapticEngineFinishedActionLeaveEngineRunning	= 2
+};
+
+/*!	@typedef CHHapticEngineFinishedHandler
+	@abstract
+		A block which is called asynchronously when the engine detects that all active pattern players have finished.  The
+ 		return value tells the system what action to take as a result of this (see `CHHapticEngineFinishedAction`).
 	@param error
-		If the engine times out due to an error, this is set to a valid NSError describing the error.
+		If the engine detects the players have stopped due to an error, this is set to a valid NSError describing the error.
 	@discussion
-		In general, callbacks arrive on a non-main thread and it is the client's responsibility to handle them
-		in a thread-safe manner.
+		All callbacks are delivered on an internal queue which guarantees proper delivery order and allows reentrant calls to the API.
  */
-typedef BOOL (^CHHapticTimeoutHandler)(NSError *_Nullable error);
+typedef CHHapticEngineFinishedAction (^CHHapticEngineFinishedHandler)(NSError *_Nullable error) CF_SWIFT_BRIDGED_TYPEDEF;
 
 /*!	@enum CHHapticEngineStoppedReason
  	@abstract
@@ -64,9 +78,11 @@
  	@constant	CHHapticEngineStoppedReasonApplicationSuspended
  		The application owning this engine has been suspended (i.e., put into the background).
  
- 	@constant	CHHapticEngineStoppedReasonIdleTimeout
- 		The engine has stopped due to an idle timeout, or the client has exceeded the number of
- 		timeout postponements and the engine has stopped for power considerations.  See `CHHapticTimeoutHandler`.
+	@constant	CHHapticEngineStoppedReasonIdleTimeout
+		The engine has stopped due to an idle timeout when the engine's `autoShutdownEnabled` property was set to YES.
+ 
+	@constant	CHHapticEngineStoppedReasonNotifyWhenFinished
+ 		The engine has stopped due to a call to a `CHHapticEngineFinishedHandler` returning `CHHapticEngineFinishedActionStopEngine`.
  
  	@constant	CHHapticEngineStoppedReasonSystemError
  		An error has occurred.
@@ -76,28 +92,29 @@
 	CHHapticEngineStoppedReasonAudioSessionInterrupt	= 1,
 	CHHapticEngineStoppedReasonApplicationSuspended		= 2,
 	CHHapticEngineStoppedReasonIdleTimeout				= 3,
+	CHHapticEngineStoppedReasonNotifyWhenFinished		= 4,
 	CHHapticEngineStoppedReasonSystemError				= -1
 };
 
 /*!	@typedef CHHapticEngineStoppedHandler
 	@abstract
-		A block which is called asynchronously when the engine has stopped due to external causes (such as
- 		an audio session interruption) or due to the client exceeding their timeout-postponement limit.
+		A block which is called asynchronously when the engine has stopped due to external causes such as
+ 		an audio session interruption or autoShutdown.
 	@param stoppedReason
 		This constant indicates the reason why the engine stopped.
 	@discussion
 		This handler is NOT called if the client directly calls stopWithCompletionHandler:.
-		In general, callbacks arrive on a non-main thread and it is the client's responsibility to handle them
-		in a thread-safe manner.
+		All callbacks are delivered on an internal queue which guarantees proper delivery order and allows reentrant calls to the API.
  */
 typedef void (^CHHapticEngineStoppedHandler)(CHHapticEngineStoppedReason stoppedReason);
 
 /*!	@typedef CHHapticEngineResetHandler
 	@abstract
-		A block which is called asynchronously if the haptic engine had to reset itself after a server failure.
+		A block which is called asynchronously if the haptic engine has reset itself due a server failure.
 	@discussion
-		In general, callbacks arrive on a non-main thread and it is the client's responsibility to handle them
-		in a thread-safe manner.
+		In response to this handler, the app must reload all custom audio resources and recreate all necessary
+		pattern players.  The engine must of course be restarted.  CHHapticPatterns do not need to be re-created.
+		All callbacks are delivered on an internal queue which guarantees proper delivery order and allows reentrant calls to the API.
  */
 typedef void (^CHHapticEngineResetHandler)(void);
 
@@ -108,34 +125,25 @@
 CH_EXPORT API_AVAILABLE(ios(13.0), macos(10.15))
 @interface CHHapticEngine : NSObject
 
+/*! @method capabilitiesForHardware
+ 	@abstract
+ 		Get the protocol that describes haptic and audio capabilities on this device.
+ 	@discussion
+ 		Detailed description on the capability protocol is in CHHapticDeviceCapability.h.
+ */
 + (id<CHHapticDeviceCapability>)capabilitiesForHardware;
 
-/*!
-	@property currentTime
+/*!	@property currentTime
 		The absolute time from which all current and future event times may be calculated.
 		The units are seconds.
  */
 @property (readonly) NSTimeInterval currentTime;
 
-/*!	@property timeoutHandler
-	@abstract
-		The engine will call this block when it has detected that it has been idle for a period of time.
- 		Idle in this context means that no haptic pattern is currently active.
-	@discussion
-		The client's handler block should return YES if no new haptic request is immediately pending, and NO if they need
- 		the engine to continue running.  If YES is returned, the client can restart the engine at any future time.
- 		Multiple requests to keep the engine running may eventually be denied due to power restrictions, in which case
- 		the client will need to restart the engine.
-		In general, callbacks arrive on a non-main thread and it is the client's responsibility to handle them
-		in a thread-safe manner.
- */
-@property (readwrite,atomic) CHHapticTimeoutHandler timeoutHandler;
-
 /*!	@property stoppedHandler
 	@abstract
 		The engine will call this block when it has stopped due to external causes (such as
-		an audio session interruption) or due to the client exceeding their timeout-postponement
- 		limit. This is NOT called if the client calls stopWithCompletionHandler:.  See `CHHapticTimeoutHandler`.
+		an audio session interruption or the app going into the background).  It will NOT be called
+ 		if the client calls stopWithCompletionHandler:.
 	@discussion
 		In general, callbacks arrive on a non-main thread and it is the client's responsibility to handle
 		it in a thread-safe manner.
@@ -154,39 +162,42 @@
  */
 @property (readwrite,atomic) CHHapticEngineResetHandler resetHandler;
 
-/*!
-	@property hapticsOnly
+/*!	@property playsHapticsOnly
 		If set to YES, the CHHapticEngine will ignore all events of type CHHapticEventTypeAudio and play only haptic events.
 	@discussion
 		This behavior change will only take effect after the engine is stopped and restarted.
 		The default is NO.
  */
-@property (readwrite,nonatomic) BOOL hapticsOnly;
-
-/*!
-	@property muteHapticsWhileRecordingAudio
-		When set to YES, the CHHapticEngine mutes all haptics when any system on the device enters audio record mode.
-	@discussion
-		Muting will stop when the device leaves record mode.
- 		Default is YES.
- */
-@property (readwrite,nonatomic) BOOL muteHapticsWhileRecordingAudio;
+@property (readwrite,nonatomic) BOOL playsHapticsOnly;
 
-/*!
- 	@property audioIsMuted
- 		When set to YES, the CHHapticEngine mutes all its audio events.
+/*!	@property isMutedForAudio
+ 		When set to YES, the CHHapticEngine mutes audio playback from its players.
  	@discussion
  		Default is NO.
  */
-@property (readwrite,nonatomic) BOOL audioIsMuted;
+@property (readwrite,nonatomic) BOOL isMutedForAudio;
 
-/*!
- 	@property hapticsIsMuted
- 		When set to YES, the CHHapticEngine mutes all its haptic events.
+/*!	@property isMutedForHaptics
+ 		When set to YES, the CHHapticEngine mutes haptic playback from its players.
  	@discussion
  		Default is NO.
  */
-@property (readwrite,nonatomic) BOOL hapticsIsMuted;
+@property (readwrite,nonatomic) BOOL isMutedForHaptics;
+
+/*! @property autoShutdownEnabled
+	@abstract
+		When auto shutdown is enabled, the haptic engine can start and stop the hardware dynamically,
+		to conserve power.
+	@discussion
+		To conserve power, it is advised that the client stop the haptic engine when not in use.
+		But when auto shutdown is enabled, the haptic engine will stop the hardware if it was running
+		idle for a certain duration, and restart it later when required.
+		Note that, because this operation is dynamic, it may affect the start times of the pattern players
+		(e.g. `CHHapticPatternplayer`), if the engine has to resume from its shutdown state.
+
+		This feature is disabled by default, but the client can enable it if needed.
+ */
+@property (nonatomic, getter=isAutoShutdownEnabled) BOOL autoShutdownEnabled;
 
 - (nullable instancetype)init NS_UNAVAILABLE;
 
@@ -210,7 +221,7 @@
 
 /*! @method startWithCompletionHandler:
 	@abstract
-		Asynchronously start the engine.
+		Asynchronously start the engine. The handler will be called when the operation completes.
  	@discussion
  		The handler is guaranteed to be called on either success or failure.
  */
@@ -224,14 +235,27 @@
  */
 - (BOOL)startAndReturnError:(NSError **)outError;
 
-/*! @method stop:
+/*! @method stopWithCompletionHandler:
 	@abstract
-		Asynchronously stop the engine.
+		Asynchronously stop the engine.  The handler will be called when the operation completes.
 	@discussion
 		The handler is guaranteed to be called on either success or failure.
  */
 - (void)stopWithCompletionHandler:(CHHapticCompletionHandler _Nullable)completionHandler;
 
+/*!	@method notifyWhenPlayersFinished:
+ 	@abstract
+ 		Tell the engine to asynchronously call the passed-in handler when all active pattern players associated
+ 		with this engine have stopped.
+ 	@param finishedHandler
+ 		The block that will be called asynchronously.  The return value of this block determines the action the
+ 		engine will take when the block finishes (see `CHHapticEngineFinishedHandler`).
+ 	@discussion
+ 		If additional players are started after this call is made, they will delay the callback.
+ 		If no players are active or the engine is stopped, the callback will happen immediately.
+ */
+- (void)notifyWhenPlayersFinished:(CHHapticEngineFinishedHandler)finishedHandler;
+
 /*! @method createPlayerWithPattern:error
 	@abstract
 		Factory method for creating a CHHapticPatternPlayer from a CHHapticPattern.
@@ -267,7 +291,7 @@
 /*!	@method unregisterAudioResource:error
  	@abstract
  		Unregister and remove a previously-registered audio resource.
- 	@param resourcedID
+ 	@param resourceID
  		The resource ID that was returned when the resource was registered.
  	@param outError
  		If the unregister operation fails, this will be set to a valid NSError describing the error.
diff -ruN /tmp/95550-21666/CoreHaptics.framework/Headers/CHHapticErrors.h /Applications/Xcode11-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreHaptics.framework/Headers/CHHapticErrors.h
--- /tmp/95550-21666/CoreHaptics.framework/Headers/CHHapticErrors.h	2019-07-02 15:22:08.000000000 -0400
+++ /Applications/Xcode11-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreHaptics.framework/Headers/CHHapticErrors.h	2019-06-28 09:38:35.000000000 -0400
@@ -25,12 +25,6 @@
 		return other error codes (e.g. see kAudioUnitErr_* in AudioToolbox/AUComponent.h) from these
 		methods as applicable.
  
-	@constant	CHHapticErrorCodeInvalidParameterType
-		An invalid CHHapticEventParameterID or CHHapticDynamicParameterID was used.
- 
-	@constant	CHHapticErrorCodeInvalidEventType
-		An invalid CHHapticEventType was used.
- 
 	@constant	CHHapticErrorCodeEngineNotRunning
 		Pattern playback was requested when the CHHapticEngine was not running.
  
@@ -49,7 +43,7 @@
 	@constant	CHHapticErrorCodeServerInterrupted
 		The connection to the haptic server was lost.
  
-	@constant	CHHapticErrorCodeInvalidPlayer
+	@constant	CHHapticErrorCodeInvalidPatternPlayer
 		The current pattern player is invalid due to a server error.
  
 	@constant	CHHapticErrorCodeInvalidPatternData
@@ -76,6 +70,18 @@
  	@constant	CHHapticErrorCodeInvalidAudioResource
  		A pattern dictionary or event array contained a reference to an invalid audio resource.
  
+ 	@constant	CHHapticErrorCodeResourceNotAvailable
+ 		The requested operation could not be completed due to a limit on available resources.
+ 
+ 	@constant	CHHapticErrorCodeBadEventEntry
+ 		A pattern dictionary or event array contained a reference to an invalid event entry.
+ 
+ 	@constant	CHHapticErrorCodeBadParameterEntry
+ 		A pattern dictionary or event array contained a reference to an invalid parameter or parameter curve entry.
+ 
+    @constant   CHHapticErrorCodeInvalidTime
+        An invalid (e.g., negative) time was passed to a method requiring an NSTimeInterval.
+ 
  	@constant	CHHapticErrorCodeUnknownError
  		An uncategorized error occurred.
 
@@ -102,10 +108,13 @@
     CHHapticErrorCodeInvalidEventTime           = -4822,
     CHHapticErrorCodeInvalidEventDuration       = -4823,
 	CHHapticErrorCodeInvalidAudioResource		= -4824,
+	CHHapticErrorCodeResourceNotAvailable		= -4825,
 
     CHHapticErrorCodeBadEventEntry              = -4830,
     CHHapticErrorCodeBadParameterEntry          = -4831,
     
+    CHHapticErrorCodeInvalidTime                = -4840,
+    
 	CHHapticErrorCodeUnknownError				= -4898,
 	CHHapticErrorCodeMemoryError				= -4899
 } API_AVAILABLE(ios(13.0), macos(10.15));
diff -ruN /tmp/95550-21666/CoreHaptics.framework/Headers/CHHapticEvent.h /Applications/Xcode11-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreHaptics.framework/Headers/CHHapticEvent.h
--- /tmp/95550-21666/CoreHaptics.framework/Headers/CHHapticEvent.h	2019-07-02 15:22:08.000000000 -0400
+++ /Applications/Xcode11-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreHaptics.framework/Headers/CHHapticEvent.h	2019-06-28 09:38:35.000000000 -0400
@@ -27,23 +27,23 @@
 	@abstract
 		Types of haptic and audio events.
  
- @constant   CHHapticEventTypeHapticTransient
+ 	@constant   CHHapticEventTypeHapticTransient
 		An event which generates a haptic with a fixed length, such as a tap.  Transient events will complete on their own.  If a duration longer than the
  		haptic is provided, the pattern containing the event will be "padded" out to the duration specified.
  
- @constant   CHHapticEventTypeHapticContinuous
+ 	@constant   CHHapticEventTypeHapticContinuous
 		An event which generates a haptic of arbitrary length.  The event can behave as either Transient or Continuous depending on the value
  		of the CHHapticEventParameterIDSustained parameter.  These events also include an AR or ADR gain envelope that may be controlled via Event or
  		Dynamic parameters.
 		See `CHHapticEventParameterIDAttackTime`, `CHHapticEventParameterIDDecayTime`, and `CHHapticEventParameterIDReleaseTime`.
 
- @constant   CHHapticEventTypeAudioContinuous
+ 	@constant   CHHapticEventTypeAudioContinuous
 		An event which generates an audio signal.  The event can behave as either Transient or Continuous depending on the value of the
 		CHHapticEventParameterIDSustained parameter.  These events also include an AR or ADR gain envelope that may be controlled via Event or
  		Dynamic parameters.
 		See `CHHapticEventParameterIDAttackTime`, `CHHapticEventParameterIDDecayTime`, and `CHHapticEventParameterIDReleaseTime`.
 
- @constant   CHHapticEventTypeAudioCustom
+ 	@constant   CHHapticEventTypeAudioCustom
 		An event which generates an audio signal using a client-supplied waveform (see `CHHapticEngine(registerAudioResource:options:error)`).
 		Currently, these behave as Transient events (i.e., no looping or enveloping).
  */
@@ -66,8 +66,7 @@
  */
 typedef NSUInteger	CHHapticAudioResourceID;
 
-/*!
- @class CHHapticEvent
+/*!	@class CHHapticEvent
 	@abstract
 		The description of a single haptic/audio event, plus optional Event parameters which modify the event.
 	@discussion
@@ -76,27 +75,23 @@
 CH_EXPORT API_AVAILABLE(ios(13.0), macos(10.15))
 @interface CHHapticEvent : NSObject
 
-/*!
-	@property type
+/*!	@property type
 		The type of event.
  */
 @property (readonly) CHHapticEventType type;
 
-/*!
-	@property eventParameters
+/*!	@property eventParameters
 		NSArray of Event parameters.  Can be empty.
  */
 @property (readonly) NSArray<CHHapticEventParameter *> *eventParameters;
 
-/*!
-	@property relativeTime
+/*!	@property relativeTime
 		The relative time for this event versus the start time of the pattern.  Units are seconds.
  */
 @property (readwrite) NSTimeInterval relativeTime;
 
-/*!
-	@property duration
-		The duration for this event.  Units are seconds.  Must be set for Continuous event types.
+/*!	@property duration
+		The duration for this event.  Units are seconds.  If unset (0.0), Continuous event types will have no fixed end.
  */
 @property (readwrite) NSTimeInterval duration;
 
diff -ruN /tmp/95550-21666/CoreHaptics.framework/Headers/CHHapticParameter.h /Applications/Xcode11-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreHaptics.framework/Headers/CHHapticParameter.h
--- /tmp/95550-21666/CoreHaptics.framework/Headers/CHHapticParameter.h	2019-07-02 15:22:08.000000000 -0400
+++ /Applications/Xcode11-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreHaptics.framework/Headers/CHHapticParameter.h	2019-06-28 09:38:35.000000000 -0400
@@ -200,8 +200,7 @@
 
 @end
 
-/*!
-	@class CHHapticDynamicParameter
+/*!	@class CHHapticDynamicParameter
 	@abstract
 		A CHHapticDynamicParameter contains a CHHapticDynamicParameterID/value pair which will modify (modulate) the ongoing character
 		of a haptic or audio event.
@@ -212,20 +211,17 @@
 CH_EXPORT API_AVAILABLE(ios(13.0), macos(10.15))
 @interface CHHapticDynamicParameter : NSObject
 
-/*!
-	@property parameterID
+/*!	@property parameterID
 		The ID of the dynamic parameter to use.
  */
 @property (readonly) CHHapticDynamicParameterID parameterID;
 
-/*!
-	@property value
+/*!	@property value
 		The value of the parameter.
  */
 @property (readwrite) float value;
 
-/*!
-	@property relativeTime
+/*!	@property relativeTime
 		The time at which the parameter should be applied, relative to the start time for the pattern.
  */
 @property (readwrite) NSTimeInterval relativeTime;
@@ -247,8 +243,7 @@
 					   relativeTime:(NSTimeInterval)time NS_DESIGNATED_INITIALIZER;
 @end
 
-/*!
- 	@class CHHapticParameterCurveControlPoint
+/*!	@class CHHapticParameterCurveControlPoint
  	@abstract
  		A CHHapticParameterCurveControlPoint contains a time/value pair for a single control point within a CHHapticParameterCurve.
  	@discussion
@@ -276,8 +271,7 @@
 @end
 
 
-/*!
- 	@class CHHapticParameterCurve
+/*!	@class CHHapticParameterCurve
  	@abstract
  		A CHHapticParameterCurve is a set of CHHapticParameterCurveControlPoints which describe the control (inflection) points
  		for the parameter values to be applied to the associated pattern.
diff -ruN /tmp/95550-21666/CoreHaptics.framework/Headers/CHHapticPattern.h /Applications/Xcode11-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreHaptics.framework/Headers/CHHapticPattern.h
--- /tmp/95550-21666/CoreHaptics.framework/Headers/CHHapticPattern.h	2019-07-02 15:22:08.000000000 -0400
+++ /Applications/Xcode11-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreHaptics.framework/Headers/CHHapticPattern.h	2019-06-24 22:59:06.000000000 -0400
@@ -121,8 +121,7 @@
 CH_EXPORT API_AVAILABLE(ios(13.0), macos(10.15))
 @interface CHHapticPattern : NSObject
 
-/*!
-	@property duration
+/*!	@property duration
 		Pattern duration is calculated as the start time of the pattern's last event or parameter, plus that event's duration if present.
  */
 @property (readonly,nonatomic) NSTimeInterval duration;
diff -ruN /tmp/95550-21666/CoreHaptics.framework/Headers/CHHapticPatternPlayer.h /Applications/Xcode11-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreHaptics.framework/Headers/CHHapticPatternPlayer.h
--- /tmp/95550-21666/CoreHaptics.framework/Headers/CHHapticPatternPlayer.h	2019-07-02 15:22:08.000000000 -0400
+++ /Applications/Xcode11-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreHaptics.framework/Headers/CHHapticPatternPlayer.h	2019-06-28 09:38:35.000000000 -0400
@@ -28,7 +28,8 @@
 	@abstract
 		A protocol which defines operations for starting, stopping, and sending parameters to a pattern player.
 	@discussion
-		Instances of these objects are created via the factory methods such as `CHHapticEngine(createPlayerWithPattern:error)`.
+		Instances of these objects are created via the factory methods such as
+        `CHHapticEngine(createPlayerWithPattern:error)`.
  */
 CH_EXPORT API_AVAILABLE(ios(13.0), macos(10.15))
 @protocol CHHapticPatternPlayer <NSObject>
@@ -36,21 +37,21 @@
 /*! @method startAtTime:error
 	@abstract
 		Start playing the pattern at the specified time (see `CHHapticEngine(currentTime)`).
-		If 'time' is set to 'CHHapticTimeImmediate', the pattern is started as soon as possible.
+		If 'time' is set to `CHHapticTimeImmediate`, the pattern is started as soon as possible.
  */
 - (BOOL)startAtTime:(NSTimeInterval)time error:(NSError **)outError;
 
 /*! @method stopAtTime:error
 	@abstract
 		Stop playing the pattern at the specified time (see `CHHapticEngine(currentTime)`).
-		If 'time' is set to 'CHHapticTimeImmediate', the pattern is stopped as soon as possible.
+		If 'time' is set to `CHHapticTimeImmediate`, the pattern is stopped as soon as possible.
  */
 - (BOOL)stopAtTime:(NSTimeInterval)time error:(NSError **)outError;
 
 /*! @method sendParameters:atTime:error
 	@abstract
 		Send an array of CHHapticDynamicParameters, starting at the specified time (see `CHHapticEngine(currentTime)`).
-		If 'time' is set to 'CHHapticTimeImmediate', the parameters are sent as soon as possible.
+		If 'time' is set to `CHHapticTimeImmediate`, the parameters are sent as soon as possible.
  */
 - (BOOL)sendParameters:(NSArray<CHHapticDynamicParameter *> *)parameters
 				atTime:(NSTimeInterval)time
@@ -59,10 +60,10 @@
 /*! @method scheduleParameterCurve:atTime:error
  	@abstract
  		Schedule a CHHapticParameterCurve, starting at the specified time (see `CHHapticEngine(currentTime)`).
- 		If 'time' is set to 'CHHapticTimeImmediate', the parameter curve is scheduled as soon as possible.
+ 		If 'time' is set to `CHHapticTimeImmediate`, the parameter curve is scheduled as soon as possible.
  	@discussion
  		This method overrides the relativeTime property of the passed-in CHHapticParameterCurve,
- 		setting it to the method's 'time' argument. All the curve's control point times will then be
+ 		setting it to this method's 'time' argument. All the curve's control point times will then be
  		calculated relative to that time.
  */
 
@@ -79,7 +80,7 @@
 
 /*! @property isMuted
 	@abstract
-		When set to YES, all audio and haptic output will be silenced.
+		When set to YES, the player's audio and haptic output will be silenced.
  */
 @property (readwrite) BOOL isMuted;
 
@@ -105,51 +106,57 @@
 CH_EXPORT API_AVAILABLE(ios(13.0), macos(10.15))
 @protocol CHHapticAdvancedPatternPlayer<CHHapticPatternPlayer>
 
-- (BOOL)prepareAndReturnError:(NSError **)outError;
-
 /*! @method pauseAtTime:error
 	@abstract
 		Pause playback of the pattern at the specified time (see `CHHapticEngine(currentTime)`).
-		If 'time' is set to 'CHHapticTimeImmediate', the pattern is paused immediately.
+    @discussion
+		If 'time' is set to `CHHapticTimeImmediate`, the pattern will be paused immediately.
  */
 - (BOOL)pauseAtTime:(NSTimeInterval)time error:(NSError **)outError;
 
 /*! @method resumeAtTime:error
 	@abstract
 		Resume playback on a previously-paused player at the specified time (see `CHHapticEngine(currentTime)`).
-		Playback will resume at the exact point in the pattern at which it was paused.
-		If 'time' is set to 'CHHapticTimeImmediate', the pattern is resumed as soon as possible.
+    @discussion
+        If 'time' is set to `CHHapticTimeImmediate`, the pattern is resumed as soon as possible.
+		Playback will resume at the time offset in the pattern at which it was paused.
  */
 - (BOOL)resumeAtTime:(NSTimeInterval)time error:(NSError **)outError;
 
 /*! @method seekToOffset:error
 	@abstract
 		Set the playback position on an active player to the specified offset time.
+    @discussion
 		If 'offsetTime' is set to 0.0, the pattern will start from the beginning.  If
-		set to >= the duration of the pattern, playback will terminate as soon as possible.
+		set to >= the duration of the pattern, playback will terminate as soon as possible
+        unless the player is looped, in which case playback will start at the beginning of
+        the loop.
  */
 - (BOOL)seekToOffset:(NSTimeInterval)offsetTime error:(NSError **)outError;
 
 /*! @property loopEnabled
 	@abstract
-		When set to YES, the player will loop back to the beginning of the pattern whenever it
-		reaches the loopEnd.
+		When set to YES, the player will loop back to the beginning of the pattern whenever playback
+		reaches the `loopEnd` time.
  */
 @property (readwrite) BOOL loopEnabled;
 
 /*! @property loopEnd
 	@abstract
- 		The time in seconds at which the pattern will loop back if looping is enabled.  If set to 0.0,
-        the length will be set to the end of the last event in the pattern.
+ 		The time in seconds at which the pattern will loop back if looping is enabled.
+    @discussion
+        If set to 0.0, the loop length will be set to the end of the last event in the pattern.
  */
 @property (readwrite) NSTimeInterval loopEnd;
 
 /*! @property playbackRate
 	@abstract
 		Allows a pattern to be played back at any multiple of its normal rate.  The rate can be adjusted
-		at any point before or during pattern playback.  Note that this rate factor scales the relative
-		times of all events and parameters as they are played, as well as the durations of Continuous events.
- 		It does not affect the pitches of the events.
+		at any point before or during pattern playback.
+    @discussion
+        This rate factor scales the relative times of all events and parameters as they are played, as well as the
+        durations of Continuous events.  It does not affect the pitches of the events.  Any value greater than
+        0.0 is valid; all others are ignored.
  */
 @property (readwrite) float playbackRate;
 
diff -ruN /tmp/95550-21666/CoreHaptics.framework/Headers/CoreHaptics.apinotes /Applications/Xcode11-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreHaptics.framework/Headers/CoreHaptics.apinotes
--- /tmp/95550-21666/CoreHaptics.framework/Headers/CoreHaptics.apinotes	2019-06-08 16:40:30.000000000 -0400
+++ /Applications/Xcode11-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/CoreHaptics.framework/Headers/CoreHaptics.apinotes	2019-06-24 22:57:58.000000000 -0400
@@ -1,6 +1,40 @@
 ---
 Name: CoreHaptics
 
+Tags:
+    - Name: CHHapticEngineStoppedReason
+      SwiftName: "CHHapticEngine.StoppedReason"
+    - Name: CHHapticEngineFinishedAction
+      SwiftName: "CHHapticEngine.FinishedAction"
+
+Typedefs:
+    - Name: CHHapticCompletionHandler
+      SwiftName: "CHHapticEngine.CompletionHandler"
+
+    - Name: CHHapticEngineFinishedHandler
+      SwiftName: "CHHapticEngine.FinishedHandler"
+
+    - Name: CHHapticTimeoutHandler
+      SwiftName: "CHHapticEngine.TimeoutHandler"
+
+    - Name: CHHapticEngineStoppedHandler
+      SwiftName: "CHHapticEngine.StoppedHandler"
+
+    - Name: CHHapticEngineResetHandler
+      SwiftName: "CHHapticEngine.ResetHandler"
+
+    - Name: CHHapticPatternKey
+      SwiftName: "CHHapticPattern.Key"
+
+    - Name: CHHapticEventType
+      SwiftName: "CHHapticEvent.EventType"
+
+    - Name: CHHapticEventParameterID
+      SwiftName: "CHHapticEvent.ParameterID"
+
+    - Name: CHHapticDynamicParameterID
+      SwiftName: "CHHapticDynamicParameter.ID"
+
 Classes:
     - Name: CHHapticEngine
       Methods:
@@ -8,6 +42,24 @@
           MethodKind: Instance
           SwiftName: "init()"
           DesignatedInit: true
+        - Selector: "notifyWhenPlayersFinished:"
+          MethodKind: Instance
+          SwiftName: "notifyWhenPlayersFinished(finishedHandler:)"
+        - Selector: "createPlayerWithPattern:error:"
+          MethodKind: Instance
+          SwiftName: "makePlayer(with:)"
+        - Selector: "createAdvancedPlayerWithPattern:error:"
+          MethodKind: Instance
+          SwiftName: "makeAdvancedPlayer(with:)"
+        - Selector: "attributesForEventParameter:eventType:type:error:"
+          MethodKind: Instance
+          SwiftName: "attributes(for:eventType:)"
+        - Selector: "attributesForDynamicParameter:error:"
+          MethodKind: Instance
+          SwiftName: "attributes(for:)"
+
+    - Name: CHHapticParameterCurveControlPoint
+      SwiftName: "CHHapticParameterCurve.ControlPoint"
 
 Protocols:
     - Name: CHHapticPatternPlayer

```