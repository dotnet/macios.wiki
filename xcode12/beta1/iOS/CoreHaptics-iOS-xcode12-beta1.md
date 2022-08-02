#CoreHaptics.framework
https://github.com/xamarin/xamarin-macios/pull/9273

``` diff
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreHaptics.framework/Headers/CHHapticDeviceCapability.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreHaptics.framework/Headers/CHHapticDeviceCapability.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreHaptics.framework/Headers/CHHapticDeviceCapability.h	2020-05-02 22:39:42.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreHaptics.framework/Headers/CHHapticDeviceCapability.h	2020-06-18 10:42:57.000000000 -0400
@@ -21,7 +21,7 @@
  	@abstract
  		A protocol for querying mininum, maximum, and default values for a CHHapticEventParameter or CHHapticDynamicParameter.
  */
-CH_EXPORT API_AVAILABLE(ios(13.0), macos(10.15))
+CH_EXPORT API_AVAILABLE(ios(13.0), macos(10.16), tvos(14.0), macCatalyst(14.0)) API_UNAVAILABLE(watchos)
 @protocol CHHapticParameterAttributes <NSObject>
 
 /*! @property minValue
@@ -49,7 +49,7 @@
 		A protocol which defines properties describing haptics and audio capabilities for a particular device.
 		These properties include limitations and ranges of parameters.
  */
-CH_EXPORT API_AVAILABLE(ios(13.0))
+CH_EXPORT API_AVAILABLE(ios(13.0), macos(10.16), tvos(14.0), macCatalyst(14.0)) API_UNAVAILABLE(watchos)
 @protocol CHHapticDeviceCapability
 
 /*! @property supportsHaptics
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreHaptics.framework/Headers/CHHapticEngine.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreHaptics.framework/Headers/CHHapticEngine.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreHaptics.framework/Headers/CHHapticEngine.h	2020-05-02 22:39:42.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreHaptics.framework/Headers/CHHapticEngine.h	2020-06-18 10:41:38.000000000 -0400
@@ -84,6 +84,12 @@
 	@constant	CHHapticEngineStoppedReasonNotifyWhenFinished
  		The engine has stopped due to a call to a `CHHapticEngineFinishedHandler` returning `CHHapticEngineFinishedActionStopEngine`.
  
+    @constant    CHHapticEngineStoppedReasonEngineDestroyed
+        The engine has stopped because the CHHapticEngine instance was destroyed.
+
+    @constant    CHHapticEngineStoppedReasonGameControllerDisconnect
+        The engine has stopped because the Game Controller associated with this engine disconnected.
+
  	@constant	CHHapticEngineStoppedReasonSystemError
  		An error has occurred.
  */
@@ -93,6 +99,8 @@
 	CHHapticEngineStoppedReasonApplicationSuspended		= 2,
 	CHHapticEngineStoppedReasonIdleTimeout				= 3,
 	CHHapticEngineStoppedReasonNotifyWhenFinished		= 4,
+    CHHapticEngineStoppedReasonEngineDestroyed          = 5,
+    CHHapticEngineStoppedReasonGameControllerDisconnect = 6,
 	CHHapticEngineStoppedReasonSystemError				= -1
 };
 
@@ -122,7 +130,7 @@
 	@abstract
 		Represents the connection with the haptic server.
  */
-CH_EXPORT API_AVAILABLE(ios(13.0), macos(10.15))
+CH_EXPORT API_AVAILABLE(ios(13.0), macos(10.16), tvos(14.0), macCatalyst(14.0)) API_UNAVAILABLE(watchos)
 @interface CHHapticEngine : NSObject
 
 /*! @method capabilitiesForHardware
@@ -206,16 +214,24 @@
 		Create an instance of the CHHapticEngine.
 	@discussion
 		More than one instance may exist within a process.  Each will function independently of the others.
+ 		CHHapticEngines created using this method will be associated with the device's internal haptics hardware system,
+ 		if one exists.  For systems without internal haptics, this method will fail with the error `CHHapticErrorCodeNotSupported`.
+ 		To access engine instances associated with external game controllers, see the GameController framework documentation
+ 		for the `hapticEngines` property on the GCController class.
  */
 - (nullable instancetype)initAndReturnError:(NSError **)error NS_DESIGNATED_INITIALIZER;
 
 /*! @method initWithAudioSession:error
 	@abstract
-		Create an instance of the CHHapticEngine and associate it with an audio session.  If 'audioSession' is nil,
+		Create an instance of an CHHapticEngine and associate it with an audio session.  If 'audioSession' is nil,
  		the engine will create its own.
 	@discussion
 		More than one instance may exist within a process.  Each will function independently of the others, but all
  		CHHapticEngines which share an audio session will have identical audio behavior with regard to interruptions, etc.
+ 		CHHapticEngines created using this method will be associated with the device's internal haptics hardware system,
+ 		if one exists.  For systems without internal haptics, this method will fail with the error `CHHapticErrorCodeNotSupported`.
+ 		To access engine instances associated with external game controllers, see the GameController framework documentation
+ 		for the `hapticEngines` property on the GCController class.
  */
 - (nullable instancetype)initWithAudioSession:(nullable AVAudioSession *)audioSession error:(NSError **)error NS_DESIGNATED_INITIALIZER;
 
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreHaptics.framework/Headers/CHHapticErrors.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreHaptics.framework/Headers/CHHapticErrors.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreHaptics.framework/Headers/CHHapticErrors.h	2020-02-29 02:13:43.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreHaptics.framework/Headers/CHHapticErrors.h	2020-06-18 10:41:38.000000000 -0400
@@ -117,4 +117,4 @@
     
 	CHHapticErrorCodeUnknownError				= -4898,
 	CHHapticErrorCodeMemoryError				= -4899
-} API_AVAILABLE(ios(13.0), macos(10.15));
+} API_AVAILABLE(ios(13.0), macos(10.15),tvos(14.0));
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreHaptics.framework/Headers/CHHapticEvent.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreHaptics.framework/Headers/CHHapticEvent.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreHaptics.framework/Headers/CHHapticEvent.h	2020-02-29 02:13:43.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreHaptics.framework/Headers/CHHapticEvent.h	2020-06-18 10:48:20.000000000 -0400
@@ -51,13 +51,13 @@
 typedef NSString *CHHapticEventType NS_TYPED_ENUM;
 
 CH_EXPORT
-CHHapticEventType CHHapticEventTypeHapticTransient API_AVAILABLE(ios(13.0), macos(10.15));
+CHHapticEventType CHHapticEventTypeHapticTransient API_AVAILABLE(ios(13.0), macos(10.16), tvos(14.0), macCatalyst(14.0)) API_UNAVAILABLE(watchos);
 CH_EXPORT
-CHHapticEventType CHHapticEventTypeHapticContinuous API_AVAILABLE(ios(13.0), macos(10.15));
+CHHapticEventType CHHapticEventTypeHapticContinuous API_AVAILABLE(ios(13.0), macos(10.16), tvos(14.0), macCatalyst(14.0)) API_UNAVAILABLE(watchos);
 CH_EXPORT
-CHHapticEventType CHHapticEventTypeAudioContinuous API_AVAILABLE(ios(13.0), macos(10.15));
+CHHapticEventType CHHapticEventTypeAudioContinuous API_AVAILABLE(ios(13.0), macos(10.16), tvos(14.0), macCatalyst(14.0)) API_UNAVAILABLE(watchos);
 CH_EXPORT
-CHHapticEventType CHHapticEventTypeAudioCustom API_AVAILABLE(ios(13.0), macos(10.15));
+CHHapticEventType CHHapticEventTypeAudioCustom API_AVAILABLE(ios(13.0), macos(10.16), tvos(14.0), macCatalyst(14.0)) API_UNAVAILABLE(watchos);
 
 /*!	@typedef CHHapticAudioResourceID
 	@abstract
@@ -72,7 +72,7 @@
 	@discussion
 		CHHapticEvents have a relative time property to allow specifying the time relationship between events in a pattern.
  */
-CH_EXPORT API_AVAILABLE(ios(13.0), macos(10.15))
+CH_EXPORT API_AVAILABLE(ios(13.0), macos(10.16), tvos(14.0), macCatalyst(14.0)) API_UNAVAILABLE(watchos)
 @interface CHHapticEvent : NSObject
 
 /*!	@property type
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreHaptics.framework/Headers/CHHapticParameter.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreHaptics.framework/Headers/CHHapticParameter.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreHaptics.framework/Headers/CHHapticParameter.h	2020-05-02 22:36:53.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreHaptics.framework/Headers/CHHapticParameter.h	2020-06-06 06:02:54.000000000 -0400
@@ -77,18 +77,18 @@
 
 typedef NSString *CHHapticEventParameterID NS_TYPED_ENUM;
 
-CH_EXPORT CHHapticEventParameterID CHHapticEventParameterIDHapticIntensity API_AVAILABLE(ios(13.0), macos(10.15));
-CH_EXPORT CHHapticEventParameterID CHHapticEventParameterIDHapticSharpness API_AVAILABLE(ios(13.0), macos(10.15));
+CH_EXPORT CHHapticEventParameterID CHHapticEventParameterIDHapticIntensity API_AVAILABLE(ios(13.0), macos(10.16), tvos(14.0), macCatalyst(14.0)) API_UNAVAILABLE(watchos);
+CH_EXPORT CHHapticEventParameterID CHHapticEventParameterIDHapticSharpness API_AVAILABLE(ios(13.0), macos(10.16), tvos(14.0), macCatalyst(14.0)) API_UNAVAILABLE(watchos);
 
-CH_EXPORT CHHapticEventParameterID CHHapticEventParameterIDAttackTime API_AVAILABLE(ios(13.0), macos(10.15));
-CH_EXPORT CHHapticEventParameterID CHHapticEventParameterIDDecayTime API_AVAILABLE(ios(13.0), macos(10.15));
-CH_EXPORT CHHapticEventParameterID CHHapticEventParameterIDReleaseTime API_AVAILABLE(ios(13.0), macos(10.15));
-CH_EXPORT CHHapticEventParameterID CHHapticEventParameterIDSustained API_AVAILABLE(ios(13.0), macos(10.15));
-
-CH_EXPORT CHHapticEventParameterID CHHapticEventParameterIDAudioVolume API_AVAILABLE(ios(13.0), macos(10.15));
-CH_EXPORT CHHapticEventParameterID CHHapticEventParameterIDAudioPitch API_AVAILABLE(ios(13.0), macos(10.15));
-CH_EXPORT CHHapticEventParameterID CHHapticEventParameterIDAudioPan API_AVAILABLE(ios(13.0), macos(10.15));
-CH_EXPORT CHHapticEventParameterID CHHapticEventParameterIDAudioBrightness API_AVAILABLE(ios(13.0), macos(10.15));
+CH_EXPORT CHHapticEventParameterID CHHapticEventParameterIDAttackTime API_AVAILABLE(ios(13.0), macos(10.16), tvos(14.0), macCatalyst(14.0)) API_UNAVAILABLE(watchos);
+CH_EXPORT CHHapticEventParameterID CHHapticEventParameterIDDecayTime API_AVAILABLE(ios(13.0), macos(10.16), tvos(14.0), macCatalyst(14.0)) API_UNAVAILABLE(watchos);
+CH_EXPORT CHHapticEventParameterID CHHapticEventParameterIDReleaseTime API_AVAILABLE(ios(13.0), macos(10.16), tvos(14.0), macCatalyst(14.0)) API_UNAVAILABLE(watchos);
+CH_EXPORT CHHapticEventParameterID CHHapticEventParameterIDSustained API_AVAILABLE(ios(13.0), macos(10.16), tvos(14.0), macCatalyst(14.0)) API_UNAVAILABLE(watchos);
+
+CH_EXPORT CHHapticEventParameterID CHHapticEventParameterIDAudioVolume API_AVAILABLE(ios(13.0), macos(10.16), tvos(14.0), macCatalyst(14.0)) API_UNAVAILABLE(watchos);
+CH_EXPORT CHHapticEventParameterID CHHapticEventParameterIDAudioPitch API_AVAILABLE(ios(13.0), macos(10.16), tvos(14.0), macCatalyst(14.0)) API_UNAVAILABLE(watchos);
+CH_EXPORT CHHapticEventParameterID CHHapticEventParameterIDAudioPan API_AVAILABLE(ios(13.0), macos(10.16), tvos(14.0), macCatalyst(14.0)) API_UNAVAILABLE(watchos);
+CH_EXPORT CHHapticEventParameterID CHHapticEventParameterIDAudioBrightness API_AVAILABLE(ios(13.0), macos(10.16), tvos(14.0), macCatalyst(14.0)) API_UNAVAILABLE(watchos);
 
 /*!	@enum CHHapticDynamicParameterID
 	@abstract
@@ -160,19 +160,19 @@
 
 typedef NSString *CHHapticDynamicParameterID NS_TYPED_ENUM;
 
-CH_EXPORT CHHapticDynamicParameterID CHHapticDynamicParameterIDHapticIntensityControl API_AVAILABLE(ios(13.0), macos(10.15));
-CH_EXPORT CHHapticDynamicParameterID CHHapticDynamicParameterIDHapticSharpnessControl API_AVAILABLE(ios(13.0), macos(10.15));
-CH_EXPORT CHHapticDynamicParameterID CHHapticDynamicParameterIDHapticAttackTimeControl API_AVAILABLE(ios(13.0), macos(10.15));
-CH_EXPORT CHHapticDynamicParameterID CHHapticDynamicParameterIDHapticDecayTimeControl API_AVAILABLE(ios(13.0), macos(10.15));
-CH_EXPORT CHHapticDynamicParameterID CHHapticDynamicParameterIDHapticReleaseTimeControl API_AVAILABLE(ios(13.0), macos(10.15));
-
-CH_EXPORT CHHapticDynamicParameterID CHHapticDynamicParameterIDAudioVolumeControl API_AVAILABLE(ios(13.0), macos(10.15));
-CH_EXPORT CHHapticDynamicParameterID CHHapticDynamicParameterIDAudioPanControl API_AVAILABLE(ios(13.0), macos(10.15));
-CH_EXPORT CHHapticDynamicParameterID CHHapticDynamicParameterIDAudioBrightnessControl API_AVAILABLE(ios(13.0), macos(10.15));
-CH_EXPORT CHHapticDynamicParameterID CHHapticDynamicParameterIDAudioPitchControl API_AVAILABLE(ios(13.0), macos(10.15));
-CH_EXPORT CHHapticDynamicParameterID CHHapticDynamicParameterIDAudioAttackTimeControl API_AVAILABLE(ios(13.0), macos(10.15));
-CH_EXPORT CHHapticDynamicParameterID CHHapticDynamicParameterIDAudioDecayTimeControl API_AVAILABLE(ios(13.0), macos(10.15));
-CH_EXPORT CHHapticDynamicParameterID CHHapticDynamicParameterIDAudioReleaseTimeControl API_AVAILABLE(ios(13.0), macos(10.15));
+CH_EXPORT CHHapticDynamicParameterID CHHapticDynamicParameterIDHapticIntensityControl API_AVAILABLE(ios(13.0), macos(10.16), tvos(14.0), macCatalyst(14.0)) API_UNAVAILABLE(watchos);
+CH_EXPORT CHHapticDynamicParameterID CHHapticDynamicParameterIDHapticSharpnessControl API_AVAILABLE(ios(13.0), macos(10.16), tvos(14.0), macCatalyst(14.0)) API_UNAVAILABLE(watchos);
+CH_EXPORT CHHapticDynamicParameterID CHHapticDynamicParameterIDHapticAttackTimeControl API_AVAILABLE(ios(13.0), macos(10.16), tvos(14.0), macCatalyst(14.0)) API_UNAVAILABLE(watchos);
+CH_EXPORT CHHapticDynamicParameterID CHHapticDynamicParameterIDHapticDecayTimeControl API_AVAILABLE(ios(13.0), macos(10.16), tvos(14.0), macCatalyst(14.0)) API_UNAVAILABLE(watchos);
+CH_EXPORT CHHapticDynamicParameterID CHHapticDynamicParameterIDHapticReleaseTimeControl API_AVAILABLE(ios(13.0), macos(10.16), tvos(14.0), macCatalyst(14.0)) API_UNAVAILABLE(watchos);
+
+CH_EXPORT CHHapticDynamicParameterID CHHapticDynamicParameterIDAudioVolumeControl API_AVAILABLE(ios(13.0), macos(10.16), tvos(14.0), macCatalyst(14.0)) API_UNAVAILABLE(watchos);
+CH_EXPORT CHHapticDynamicParameterID CHHapticDynamicParameterIDAudioPanControl API_AVAILABLE(ios(13.0), macos(10.16), tvos(14.0), macCatalyst(14.0)) API_UNAVAILABLE(watchos);
+CH_EXPORT CHHapticDynamicParameterID CHHapticDynamicParameterIDAudioBrightnessControl API_AVAILABLE(ios(13.0), macos(10.16), tvos(14.0), macCatalyst(14.0)) API_UNAVAILABLE(watchos);
+CH_EXPORT CHHapticDynamicParameterID CHHapticDynamicParameterIDAudioPitchControl API_AVAILABLE(ios(13.0), macos(10.16), tvos(14.0), macCatalyst(14.0)) API_UNAVAILABLE(watchos);
+CH_EXPORT CHHapticDynamicParameterID CHHapticDynamicParameterIDAudioAttackTimeControl API_AVAILABLE(ios(13.0), macos(10.16), tvos(14.0), macCatalyst(14.0)) API_UNAVAILABLE(watchos);
+CH_EXPORT CHHapticDynamicParameterID CHHapticDynamicParameterIDAudioDecayTimeControl API_AVAILABLE(ios(13.0), macos(10.16), tvos(14.0), macCatalyst(14.0)) API_UNAVAILABLE(watchos);
+CH_EXPORT CHHapticDynamicParameterID CHHapticDynamicParameterIDAudioReleaseTimeControl API_AVAILABLE(ios(13.0), macos(10.16), tvos(14.0), macCatalyst(14.0)) API_UNAVAILABLE(watchos);
 
 /*!
 	@class CHHapticEventParameter
@@ -180,7 +180,7 @@
 		A CHHapticEventParameter contains a CHHapticEventParameterID/value pair which helps determine the initial character
 		of a haptic or audio event.
  */
-CH_EXPORT API_AVAILABLE(ios(13.0), macos(10.15))
+CH_EXPORT API_AVAILABLE(ios(13.0), macos(10.16), tvos(14.0), macCatalyst(14.0)) API_UNAVAILABLE(watchos)
 @interface CHHapticEventParameter : NSObject
 
 /*!
@@ -209,7 +209,7 @@
 		CHHapticDynamicParameters have a relative time property to allow specifying the time relationship between parameters in a pattern.
  */
 
-CH_EXPORT API_AVAILABLE(ios(13.0), macos(10.15))
+CH_EXPORT API_AVAILABLE(ios(13.0), macos(10.16), tvos(14.0), macCatalyst(14.0)) API_UNAVAILABLE(watchos)
 @interface CHHapticDynamicParameter : NSObject
 
 /*!	@property parameterID
@@ -251,7 +251,7 @@
  		The relativeTime property specifies the amount of time elapsed since the start of the CHHapticParameterCurve before the
  		value is reached.
  */
-CH_EXPORT API_AVAILABLE(ios(13.0), macos(10.15))
+CH_EXPORT API_AVAILABLE(ios(13.0), macos(10.16), tvos(14.0), macCatalyst(14.0)) API_UNAVAILABLE(watchos)
 @interface CHHapticParameterCurveControlPoint : NSObject
 
 @property (readwrite) NSTimeInterval	relativeTime;
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreHaptics.framework/Headers/CHHapticPattern.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreHaptics.framework/Headers/CHHapticPattern.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreHaptics.framework/Headers/CHHapticPattern.h	2020-05-02 22:36:54.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/CoreHaptics.framework/Headers/CHHapticPattern.h	2020-06-18 10:46:49.000000000 -0400
@@ -85,31 +85,31 @@
 typedef NSString *CHHapticPatternKey NS_TYPED_ENUM;
 
 CH_EXPORT
-CHHapticPatternKey CHHapticPatternKeyVersion API_AVAILABLE(ios(13.0), macos(10.15));
+CHHapticPatternKey CHHapticPatternKeyVersion API_AVAILABLE(ios(13.0), macos(10.16), tvos(14.0), macCatalyst(14.0)) API_UNAVAILABLE(watchos);
 CH_EXPORT
-CHHapticPatternKey CHHapticPatternKeyPattern API_AVAILABLE(ios(13.0), macos(10.15));
+CHHapticPatternKey CHHapticPatternKeyPattern API_AVAILABLE(ios(13.0), macos(10.16), tvos(14.0), macCatalyst(14.0)) API_UNAVAILABLE(watchos);
 CH_EXPORT
-CHHapticPatternKey CHHapticPatternKeyEvent  API_AVAILABLE(ios(13.0), macos(10.15));
+CHHapticPatternKey CHHapticPatternKeyEvent  API_AVAILABLE(ios(13.0), macos(10.16), tvos(14.0), macCatalyst(14.0)) API_UNAVAILABLE(watchos);
 CH_EXPORT
-CHHapticPatternKey CHHapticPatternKeyEventType API_AVAILABLE(ios(13.0), macos(10.15));
+CHHapticPatternKey CHHapticPatternKeyEventType API_AVAILABLE(ios(13.0), macos(10.16), tvos(14.0), macCatalyst(14.0)) API_UNAVAILABLE(watchos);
 CH_EXPORT
-CHHapticPatternKey CHHapticPatternKeyTime API_AVAILABLE(ios(13.0), macos(10.15));
+CHHapticPatternKey CHHapticPatternKeyTime API_AVAILABLE(ios(13.0), macos(10.16), tvos(14.0), macCatalyst(14.0)) API_UNAVAILABLE(watchos);
 CH_EXPORT
-CHHapticPatternKey CHHapticPatternKeyEventDuration API_AVAILABLE(ios(13.0), macos(10.15));
+CHHapticPatternKey CHHapticPatternKeyEventDuration API_AVAILABLE(ios(13.0), macos(10.16), tvos(14.0), macCatalyst(14.0)) API_UNAVAILABLE(watchos);
 CH_EXPORT
-CHHapticPatternKey CHHapticPatternKeyEventWaveformPath API_AVAILABLE(ios(13.0), macos(10.15));
+CHHapticPatternKey CHHapticPatternKeyEventWaveformPath API_AVAILABLE(ios(13.0), macos(10.16), tvos(14.0), macCatalyst(14.0)) API_UNAVAILABLE(watchos);
 CH_EXPORT
-CHHapticPatternKey CHHapticPatternKeyEventParameters API_AVAILABLE(ios(13.0), macos(10.15));
+CHHapticPatternKey CHHapticPatternKeyEventParameters API_AVAILABLE(ios(13.0), macos(10.16), tvos(14.0), macCatalyst(14.0)) API_UNAVAILABLE(watchos);
 CH_EXPORT
-CHHapticPatternKey CHHapticPatternKeyParameter API_AVAILABLE(ios(13.0), macos(10.15));
+CHHapticPatternKey CHHapticPatternKeyParameter API_AVAILABLE(ios(13.0), macos(10.16), tvos(14.0), macCatalyst(14.0)) API_UNAVAILABLE(watchos);
 CH_EXPORT
-CHHapticPatternKey CHHapticPatternKeyParameterID API_AVAILABLE(ios(13.0), macos(10.15));
+CHHapticPatternKey CHHapticPatternKeyParameterID API_AVAILABLE(ios(13.0), macos(10.16), tvos(14.0), macCatalyst(14.0)) API_UNAVAILABLE(watchos);
 CH_EXPORT
-CHHapticPatternKey CHHapticPatternKeyParameterValue API_AVAILABLE(ios(13.0), macos(10.15));
+CHHapticPatternKey CHHapticPatternKeyParameterValue API_AVAILABLE(ios(13.0), macos(10.16), tvos(14.0), macCatalyst(14.0)) API_UNAVAILABLE(watchos);
 CH_EXPORT
-CHHapticPatternKey CHHapticPatternKeyParameterCurve API_AVAILABLE(ios(13.0), macos(10.15));
+CHHapticPatternKey CHHapticPatternKeyParameterCurve API_AVAILABLE(ios(13.0), macos(10.16), tvos(14.0), macCatalyst(14.0)) API_UNAVAILABLE(watchos);
 CH_EXPORT
-CHHapticPatternKey CHHapticPatternKeyParameterCurveControlPoints API_AVAILABLE(ios(13.0), macos(10.15));
+CHHapticPatternKey CHHapticPatternKeyParameterCurveControlPoints API_AVAILABLE(ios(13.0), macos(10.16), tvos(14.0), macCatalyst(14.0)) API_UNAVAILABLE(watchos);
 
 /*!	@class CHHapticPattern
 	@abstract
@@ -118,7 +118,7 @@
 		The passed-in arrays' contents are not owned by the pattern object.  Changes made to those arrays
 		after a CHHapticPattern object is created have no effect on that object.
  */
-CH_EXPORT API_AVAILABLE(ios(13.0), macos(10.15))
+CH_EXPORT API_AVAILABLE(ios(13.0), macos(10.16), tvos(14.0), macCatalyst(14.0)) API_UNAVAILABLE(watchos)
 @interface CHHapticPattern : NSObject
 
 /*!	@property duration

```