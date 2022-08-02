#AudioToolbox.framework

``` diff
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AUAudioUnit.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AUAudioUnit.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AUAudioUnit.h	2020-08-21 13:05:42.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AUAudioUnit.h	2020-08-10 13:39:32.000000000 -0400
@@ -1,4 +1,4 @@
-#if (defined(__USE_PUBLIC_HEADERS__) && __USE_PUBLIC_HEADERS__) || (defined(USE_AUDIOTOOLBOX_PUBLIC_HEADERS) && USE_AUDIOTOOLBOX_PUBLIC_HEADERS) || !__has_include(<AudioToolboxCore/AUAudioUnit.h>)
+#if (defined(USE_AUDIOTOOLBOX_PUBLIC_HEADERS) && USE_AUDIOTOOLBOX_PUBLIC_HEADERS) || !__has_include(<AudioToolboxCore/AUAudioUnit.h>)
 /*!
 	@file		AUAudioUnit.h
  	@framework	AudioToolbox.framework
@@ -247,7 +247,7 @@
 */
 typedef void (^AUMIDICIProfileChangedBlock)(uint8_t cable, MIDIChannelNumber channel, MIDICIProfile *profile, BOOL enabled);
 
-/*!	@enum		AUHostTransportStateFlags
+/*!	@enum		AUHostTransportState
 	@brief		Flags describing the host's transport state.
 	@constant	AUHostTransportStateChanged
 		True if, since the callback was last called, there was a change to the state of, or
@@ -303,10 +303,10 @@
 		
 		These are the ways in which audio unit components can be registered:
 		
-		- (v2) Packaged into a component bundle containing an `AudioComponents` Info.plist entry,
-		referring to an `AudioComponentFactoryFunction`. See AudioComponent.h.
+		- (v2) Packaged into a component bundle containing an AudioComponents Info.plist entry,
+		referring to an AudioComponentFactoryFunction. See AudioComponent.h.
 		
-		- (v2) AudioComponentRegister(). Associates a component description with an
+		- (v2) AudioComponentRegister. Associates a component description with an
 		AudioComponentFactoryFunction. See AudioComponent.h.
 		
 		- (v3) Packaged into an app extension containing an AudioComponents Info.plist entry.
@@ -700,7 +700,7 @@
 */
 @property (NS_NONATOMIC_IOSONLY, readonly, copy) NSArray<AUAudioUnitPreset *> *userPresets API_AVAILABLE(macos(10.15), ios(13.0), watchos(6.0), tvos(13.0));
 
-/*!	@method		saveUserPreset:error
+/*!	@method		saveUserPreset:userPreset:error
 	@brief		Persistently save the current state of the audio unit into a userPreset
 	@discussion
 		The new preset will be added to userPresets and will become selectable by assigning it
@@ -730,9 +730,9 @@
 		YES for success. NO in the event of a failure, in which case the error is returned in
 		outError.
  */
-- (BOOL)saveUserPreset:(AUAudioUnitPreset *)userPreset error:(NSError **)outError API_AVAILABLE(macos(10.15), ios(13.0), watchos(6.0), tvos(13.0));
+- (BOOL)saveUserPreset:(AUAudioUnitPreset *)userPreset error:(NSError **) outError API_AVAILABLE(macos(10.15), ios(13.0), watchos(6.0), tvos(13.0));
 
-/*!	@method		deleteUserPreset:error
+/*!	@method		deleteUserPreset:userPreset:error
 	@brief		Remove a user preset.
 	@discussion
 		The user preset will be removed from userPresets and will be permanently deleted.
@@ -755,9 +755,9 @@
 		YES for success. NO in the event of a failure, in which case the error is returned in
 		outError.
 */
-- (BOOL)deleteUserPreset:(AUAudioUnitPreset *)userPreset error:(NSError **)outError API_AVAILABLE(macos(10.15), ios(13.0), watchos(6.0), tvos(13.0));
+- (BOOL)deleteUserPreset:(AUAudioUnitPreset *)userPreset error:(NSError **) outError API_AVAILABLE(macos(10.15), ios(13.0), watchos(6.0), tvos(13.0));
 
-/*! @method		presetStateFor:error
+/*! @method		presetStateFor:userPreset:error
 	@brief		Retrieve the state stored in a user preset
  	@discussion
 		This method allows access to the contents of a preset without having to set that preset as
@@ -797,7 +797,7 @@
  													@kAUPresetNumberKey: NSNumber,
 													@kAUPresetDataKey : NSData
 */
-- (nullable NSDictionary<NSString *, id> *)presetStateFor:(AUAudioUnitPreset *)userPreset error:(NSError **)outError API_AVAILABLE(macos(10.15), ios(13.0), watchos(6.0), tvos(13.0));
+- (nullable NSDictionary<NSString *, id> *)presetStateFor:(AUAudioUnitPreset *)userPreset error:(NSError **) outError API_AVAILABLE(macos(10.15), ios(13.0), watchos(6.0), tvos(13.0));
 
 /*!	@property	supportsUserPresets
 	@brief		Specifies whether an audio unit supports loading and saving user presets
@@ -1012,7 +1012,7 @@
 */
 - (MIDICIProfileState *)profileStateForCable:(uint8_t)cable channel:(MIDIChannelNumber)channel API_AVAILABLE(macos(10.14), ios(12.0)) __WATCHOS_PROHIBITED __TVOS_PROHIBITED;
 
-/*!	@method		enableProfile:cable:onChannel:error:
+/*!	@method		enableProfile:profile:cable:onChannel:error
 	@brief		Enable a MIDI-CI Profile on the specified cable/channel.
 	@param	profile
 		The MIDI-CI profile to be enabled.
@@ -1031,7 +1031,7 @@
             onChannel:(MIDIChannelNumber)channel
                 error:(NSError **)outError API_AVAILABLE(macos(10.14), ios(12.0)) __WATCHOS_PROHIBITED __TVOS_PROHIBITED;
 
-/*!	@method		disableProfile:cable:onChannel:error:
+/*!	@method		disableProfile:profile:cable:onChannel:error
 	@brief		Disable a MIDI-CI Profile on the specified cable/channel.
 	@param	profile
 		The MIDI-CI profile to be disabled.
@@ -1171,17 +1171,6 @@
 */
 - (void)stopHardware;
 
-/*!	@property	osWorkgroup
-	@brief		The os_workgroup_t to which the input/output audio unit belongs.
-	@discussion
-		For further background, see <AudioToolbox/AudioWorkInterval.h>.
-
-		Bridged to the v2 property kAudioOutputUnitProperty_OSWorkgroup.
-*/
-@property (NS_NONATOMIC_IOSONLY, readonly) os_workgroup_t osWorkgroup
-	API_AVAILABLE(macos(11.0), ios(14.0), watchos(7.0), tvos(14.0))
-	__SWIFT_UNAVAILABLE_MSG("Swift is not supported for use with audio realtime threads");
-
 @end
 
 // =================================================================================================
@@ -1329,7 +1318,7 @@
 @property (NS_NONATOMIC_IOSONLY, readonly) AUAudioUnitBusType busType;
 
 /*! @property   ownerAudioUnit
-	@brief      The audio unit that owns the bus.
+ @brief         The audio unit that owns the bus.
 */
 @property (NS_NONATOMIC_IOSONLY, readonly, assign) AUAudioUnit *ownerAudioUnit;
 
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AUAudioUnitImplementation.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AUAudioUnitImplementation.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AUAudioUnitImplementation.h	2020-08-21 13:03:28.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AUAudioUnitImplementation.h	2020-08-10 13:39:32.000000000 -0400
@@ -1,4 +1,4 @@
-#if (defined(__USE_PUBLIC_HEADERS__) && __USE_PUBLIC_HEADERS__) || (defined(USE_AUDIOTOOLBOX_PUBLIC_HEADERS) && USE_AUDIOTOOLBOX_PUBLIC_HEADERS) || !__has_include(<AudioToolboxCore/AUAudioUnitImplementation.h>)
+#if (defined(USE_AUDIOTOOLBOX_PUBLIC_HEADERS) && USE_AUDIOTOOLBOX_PUBLIC_HEADERS) || !__has_include(<AudioToolboxCore/AUAudioUnitImplementation.h>)
 /*!
 	@file		AUAudioUnitImplementation.h
  	@framework	AudioToolbox.framework
@@ -12,7 +12,7 @@
 @page AUExtensionPackaging Audio Unit Extension Packaging
 @discussion
 
-Audio Unit app extensions are available beginning with macOS 10.11 and iOS 9.0.
+Audio Unit app extensions are available beginning with Mac OS X 10.11 and iOS 9.0.
 For background on app extensions, see "App Extension Programming Guide."
 
 There are two types of audio unit extensions: UI, and non-UI. The principal class of an
@@ -27,7 +27,7 @@
 It also contains an AudioComponents array (see AudioComponent.h), and an optional
 AudioComponentBundle entry, for example:
 
-```
+@textblock
 	<key>NSExtension</key>
 	<dict>
 		<key>NSExtensionAttributes</key>
@@ -67,7 +67,7 @@
 		<key>NSExtensionPrincipalClass</key>
 		<string>____</string>
 	</dict>
-```
+@/textblock
 
 NSExtensionPointIdentifier
 : `com.apple.AudioUnit` or `com.apple.AudioUnit-UI`.
@@ -89,7 +89,7 @@
 	if the AU is implemented using AUAudioUnitV2Bridge.
 	See AudioComponent.h.
 
-Note that as of macOS version 10.12, the system has special support for installing both version 2
+Note that as of OS X version 10.12, the system has special support for installing both version 2
 (bundle-based) and version 3 (extension) implementations of the same audio unit. When two components
 are registered with the same type/subtype/manufacturer and version, normally the first one found
 is used. But if one is an audio unit extension and the other is not, then the audio unit extension's
@@ -181,13 +181,13 @@
 		cycles.
 */
 typedef AUAudioUnitStatus (^AUInternalRenderBlock)(
-	AudioUnitRenderActionFlags *							actionFlags,
-	const AudioTimeStamp *									timestamp,
-	AUAudioFrameCount										frameCount,
-	NSInteger												outputBusNumber,
-	AudioBufferList *										outputData,
-	const AURenderEvent *__nullable 						realtimeEventListHead,
-	AURenderPullInputBlock __nullable __unsafe_unretained	pullInputBlock);
+	AudioUnitRenderActionFlags *		actionFlags,
+	const AudioTimeStamp *				timestamp,
+	AUAudioFrameCount					frameCount,
+	NSInteger							outputBusNumber,
+	AudioBufferList *					outputData,
+	const AURenderEvent *__nullable 	realtimeEventListHead,
+	AURenderPullInputBlock __nullable	pullInputBlock);
 
 // =================================================================================================
 
@@ -208,18 +208,6 @@
 /// Block which subclassers must provide (via a getter) to implement rendering.
 @property (nonatomic, readonly) AUInternalRenderBlock internalRenderBlock;
 
-/*!	@property	renderContextObserver
-	@brief		Block called by the OS when the rendering context changes.
-	
-	Audio Units which create auxiliary realtime rendering threads should implement this property to
-	return a block which will be called by the OS when the render context changes. Audio Unit hosts
-	must not attempt to interact with the AudioUnit through this block; it is for the exclusive use
-	of the OS. See <AudioToolbox/AudioWorkInterval.h> for more information.
-*/
-@property (nonatomic, readonly) AURenderContextObserver renderContextObserver
-	API_AVAILABLE(macos(11.0), ios(14.0), watchos(7.0), tvos(14.0))
-	__SWIFT_UNAVAILABLE_MSG("Swift is not supported for use with audio realtime threads");
-
 /*! @property	MIDIOutputBufferSizeHint
 	@brief		Hint to control the size of the allocated buffer for outgoing MIDI events.
 	@discussion
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AUCocoaUIView.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AUCocoaUIView.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AUCocoaUIView.h	2020-08-13 13:16:38.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AUCocoaUIView.h	2020-08-10 13:39:33.000000000 -0400
@@ -1,4 +1,4 @@
-#if (defined(__USE_PUBLIC_HEADERS__) && __USE_PUBLIC_HEADERS__) || (defined(USE_AUDIOTOOLBOX_PUBLIC_HEADERS) && USE_AUDIOTOOLBOX_PUBLIC_HEADERS) || !__has_include(<AudioToolboxCore/AUCocoaUIView.h>)
+#if (defined(USE_AUDIOTOOLBOX_PUBLIC_HEADERS) && USE_AUDIOTOOLBOX_PUBLIC_HEADERS) || !__has_include(<AudioToolboxCore/AUCocoaUIView.h>)
 /*!
 	@file		AUCocoaUIView.h
  	@framework	AudioToolbox.framework
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AUComponent.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AUComponent.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AUComponent.h	2020-08-21 12:56:02.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AUComponent.h	2020-08-10 13:39:33.000000000 -0400
@@ -1,8 +1,8 @@
-#if (defined(__USE_PUBLIC_HEADERS__) && __USE_PUBLIC_HEADERS__) || (defined(USE_AUDIOTOOLBOX_PUBLIC_HEADERS) && USE_AUDIOTOOLBOX_PUBLIC_HEADERS) || !__has_include(<AudioToolboxCore/AUComponent.h>)
+#if (defined(USE_AUDIOTOOLBOX_PUBLIC_HEADERS) && USE_AUDIOTOOLBOX_PUBLIC_HEADERS) || !__has_include(<AudioToolboxCore/AUComponent.h>)
 /*!
 	@file		AUComponent.h
  	@framework	AudioUnit.framework
- 	@copyright	(c) 2002-2020 Apple Inc. All rights reserved.
+ 	@copyright	(c) 2002-2015 Apple, Inc. All rights reserved.
 	@brief		C interfaces for working with Audio Units.
 
 	@discussion
@@ -17,7 +17,7 @@
 	Apple, the Manufacturer ID should be specified by an unique identifier
 	(as registered with apple). See AudioComponentDescription.
 
-	Audio unit types are of the following types (see below for more information)
+	Audio unit types are of the following (see below for more information)
 
 		kAudioUnitType_Output					= 'auou',
 		kAudioUnitType_MusicDevice				= 'aumu',
@@ -66,9 +66,9 @@
 
 CF_ASSUME_NONNULL_BEGIN
 
-#define AU_SUPPORT_INTERAPP_AUDIO 1
+#define AU_SUPPORT_INTERAPP_AUDIO (TARGET_OS_IPHONE && !TARGET_OS_MACCATALYST)
 
-#define INTERAPP_AUDIO_DEPRECATED API_DEPRECATED("Inter-App Audio API is deprecated in favor of Audio Units", ios(7.0, 13.0), watchos(2.0, 6.0), tvos(9.0, 13.0), macCatalyst(14.0, 14.0))
+#define INTERAPP_AUDIO_DEPRECATED API_DEPRECATED("Inter-App Audio API is deprecated in favor of Audio Units", ios(7.0, 13.0), watchos(2.0, 6.0), tvos(9.0, 13.0))
 
 
 #ifdef __cplusplus
@@ -88,101 +88,102 @@
 
 /*!
     @enum           Audio Unit Types
-    @abstract		Different types of audio units
-
-	Audio units are classified into different types, where those types perform different roles and
-	functions.
-
-	There are some general categories of functionality that apply across different types of audio
-	units:
-
-	1. Real-time usage.
-		The audio unit will complete its operations in less time than is represented by the render
-		buffer. All audio units with the exception of the OfflineEffect should meet this criteria.
-		
-	2. Real-time I/O.
-		Will request the same amount of audio input as it is being asked to produce for output.
-		Effects, Panners, Mixers and MusicDevices are required to adhere to this restriction.
-		FormatConverter's can with some constraints be used in this situation (for instance, sample
-		rate conversion, float-int), but the host of the audio unit is responsible for insuring
-		this.
-
-	3. UI versus Programmatic usage.
-		UI usage covers the case of using an audio unit in a Digital Audio Workstation (DAW) with
-		appropriate UI (for example a filter in Garage Band or Logic). Effects, Panners,
-		MusicDevices are all expected to be usable within this context. 
-
-		Programmatic usage is where an audio unit is used by a host app as part of a general signal
-		processing chain.
-
-		For instance, a mixer audio unit can be used to take several different audio sources in a
-		game and mix them together. Mixers, Output units are for programmatic usage. FormatConverter
-		and Generator types are generally programmatic audio units, but if they can be used in a UI
-		situation, they specify a custom view. The app can then use that to decide that, with
-		appropriate constraints, the audio unit could be presented in a DAW type application. For
-		instance, the AUConverter audio unit from apple can do sample rate conversion, etc, but has
-		not general utility for a user in a DAW app. Apple's Varispeed or AUTimePitch audio units
-		can be used to change the playback rate and pitch and so could be used to good affect by a
-		user in a DAW type environment, as well as just providing this general functionality to any
-		program.
+    @abstract		different types of audio units
+	@discussion		Audio units are classified into different types, where those types perform 
+					different roles and functions.
+					There are some general categories of functionality that apply across different 
+					types of audio units:
+					(1) Real-time usage
+						The audio unit will complete its operations in less time than is 
+						represented by the render buffer. All audio units with the exception of 
+						the OfflineEffect should meet this criteria
+					(2) Real-time I/O
+						Will request the same amount of audio input as it is being asked to 
+						produce for output. Effects, Panners, Mixers and MusicDevices are required 
+						to adhere to this restriction. FormatConverter's can with some constraints
+						be used in this situation (for instance, sample rate conversion, float-int),
+						but the host of the audio unit is responsible for insuring this.
+					(3) UI versus Programmatic usage
+						UI usage covers the case of using an audio unit in a Digital Audio 
+						Workstation (DAW) with appropriate UI (for example a filter in Garage Band 
+						or Logic). Effects, Panners, MusicDevices are all expected to be usable 
+						within this context. 
+						Programmatic usage is where an audio unit is used by a host app as part of
+						a general signal processing chain.
+						For instance, a mixer audio unit can be used to take several different 
+						audio sources in a game and mix them together. Mixers, Output units are 
+						for programmatic usage. FormatConverter and Generator types are generally
+						programmatic audio units, but if they can be used in a UI situation, they 
+						specify a custom view. The app can then use that to decide that, with 
+						appropriate constraints, the audio unit could be presented in a DAW type 
+						application. For instance, the AUConverter audio unit from apple can do 
+						sample rate conversion, etc, but has not general utility for a user in a 
+						DAW app. Apple's Varispeed or AUTimePitch audio units can be used to change
+						the playback rate and pitch and so could be used to good affect by a user 
+						in a DAW type environment, as well as just providing this general 
+						functionality to any program.
 					
 	@constant		kAudioUnitType_Output
-		An output unit can be used standalone or as part of an AUGraph or AVAudioEngine. Apple
-		provides a number of output units that interface directly with an audio device.
+					An output unit can be used as the head of an AUGraph. Apple provides a number 
+					of output units that interface directly with an audio device
 					
 	@constant		kAudioUnitType_MusicDevice
-		A software musical instrument such as a sampler or synthesizer. They respond to MIDI and
-		create notes, which are then controlled through parameters or MIDI control messages. See
-		<AudioToolbox/MusicDevice.h>
+					Used to describe software musical instruments such as samplers and 
+					synthesisers. They respond to MIDI and create notes, which are then controlled
+					through parameters or MIDI control messages. See <AudioToolbox/MusicDevice.h>
 										
 	@constant		kAudioUnitType_MusicEffect
-		An effect that is also able to respond directly to MIDI control messages, typically
-		through the mapping of these MIDI messages to different parameters of the effect's DSP
-		algorithm.
+					Is an effect that is also able to respond directly to MIDI control messages, 
+					typically through the mapping of these MIDI messages to different parameters 
+					of the effect's DSP algorithm.
 					
 	@constant		kAudioUnitType_FormatConverter
-		A format converter is a general category for audio units that can change the format (for
-		instance, sample rate conversion) from an input to an output, as well as other, non-I/O type
-		manipulations (like a deferred render or varispeed type of operation). As such, a format
-		converter can ask for as much or as little audio input to produce a given output. They are
-		still expected to complete their rendering within the time represented by the output buffer.
-		For format converters that have some utility as an "audio effect or processor", it is quite
-		common to provide an offline version of this audio unit as well. For instance, Apple ships a
-		format converter (for use in a "real-time" like situation) and an offline version (for
-		processing audio files) of the Time Pitch and Varispeed audio units.
+					A format converter is a general category for audio units that can change the 
+					format (for instance, sample rate conversion) from an input to an output, as 
+					well as other, non-I/O type manipulations (like a deferred render or varispeed 
+					type of operation). As such, a format converter can ask for as much or as 
+					little audio input to produce a given output. They are still expected to
+					complete their rendering within the time represented by the output buffer. 
+					For format converters that have some utility as an "audio effect or processor", 
+					it is quite common to provide an offline version of this audio unit as well. 
+					For instance, Apple ships a format converter (for use in a "real-time" like 
+					situation) and an offline version (for processing audio files) of the Time 
+					Pitch and Varispeed audio units.
 					
 	@constant		kAudioUnitType_Effect
-		An audio unit that will process some x number of audio input samples to produce x number of
-		audio output samples. The common case for an effect is to have a single input to a single
-		output, though some effects take side-chain inputs as well. Effects can be run in "offline"
-		contexts (such as processing a file), but they are expected to run in real-time. A delay
-		unit or reverb is a good example of this.
+					An audio unit that will process some x number of audio input samples to produce 
+					x number of audio output samples. The common case for an effect is to have a 
+					single input to a single output, though some effects take side-chain inputs as 
+					well. Effects can be run in "offline" contexts (such as processing a file), but 
+					they are expected to run in real-time. A delay unit or reverb is a good 
+					example of this.
 					
 	@constant		kAudioUnitType_Mixer
-		An audio unit that takes some number of inputs, mixing them to provide 1 or more audio
-		outputs. A stere mixer (mono and stereo inputs to produce one stereo output) is an example
-		of this.
+					An audio unit that takes some number of inputs, mixing them to provide 1 or 
+					more audio outputs. A stere mixer (mono and stereo inputs to produce one 
+					stereo output) is an example of this.
 					
 	@constant		kAudioUnitType_Panner
-		A panner is a specialised effect that will pan a single audio input to a single output.
-		Panner units are required to support a collection of standardised parameters that specify
-		the panning coordinates (aside from whatever custom parameters the panner may provide). A
-		surround panner is an example of this
+					A panner is a specialised effect that will pan a single audio input to a single
+					output. Panner units are required to support a collection of standardised 
+					parameters that specify the panning coordinates (aside from whatever custom 
+					parameters the panner may provide). A surround panner is an example of this
 					
 	@constant		kAudioUnitType_Generator
-		A generator will have no audio input, but will just produce audio output. In some ways it is
-		similar to a MusicDevice, except that a generator provides no MIDI input, or notion of
-		"notes". A tone generator is a good example of this.
+					A generator will have no audio input, but will just produce audio output. In 
+					some ways it is similar to a MusicDevice, except that a generator provides no 
+					MIDI input, or notion of "notes". A tone generator is a good example of this.
 					
 	@constant		kAudioUnitType_OfflineEffect
-		An offline effect is used to process data from a file and is also used to publish a
-		capability that cannot be run in real-time. For instance, the process of normalization
-		requires seeing the entire audio input before the scalar to apply in the normalization
-		process can be estimated. As such, offline effects also have a notion of a priming stage
-		that can be performed before the actual rendering/processing phase is executed.
+					An offline effect is used to process data from a file and is also used to 
+					publish a capability that cannot be run in real-time. For instance, the process
+					of normalisation requires seeing the entire audio input before the scalar to 
+					apply in the normalisation process can be estimated. As such, offline effects 
+					also have a notion of a priming stage that can be performed before the actual 
+					rendering/processing phase is executed.
 
-	@constant		kAudioUnitType_MIDIProcessor
-		Plugins of this type process MIDI input and produce MIDI output. They do not produce audio.
+    @constant		kAudioUnitType_MIDIProcessor
+                    Plugins of this type process midi input and produce midi output. They do not produce audio.
 
 */
 CF_ENUM(UInt32) {
@@ -201,7 +202,7 @@
 #if AU_SUPPORT_INTERAPP_AUDIO
 /*!
     @enum           Audio Unit Types (for inter-app audio)
-    @abstract		Types of inter-app audio units.
+    @abstract		types of inter-app audio units
 
     @constant       kAudioUnitType_RemoteEffect
     @constant       kAudioUnitType_RemoteGenerator
@@ -243,7 +244,7 @@
 #pragma mark Apple Audio Units
 /*!
     @enum           Apple audio unit manufacturer ID.
-    @abstract		The unique ID used to identifier audio units provided by Apple Inc.
+    @discussion		the unique ID used to identifier audio units provided by Apple, Inc.
 */
 CF_ENUM(UInt32) {
 	kAudioUnitManufacturer_Apple			= 'appl'
@@ -251,16 +252,16 @@
 	
 /*!
 	@enum			Apple input/output audio unit sub types
-	@abstract		Subtypes for the various input/output units that Apple ships.
-	@discussion		Input/output units add an additional notion of Start and Stop.
-					See <AudioToolbox/AudioOutputUnit.h>
+	@discussion		These are the subtypes for the various input/output units that Apple ships. Input/output
+					units add an additional notion of Start and Stop.
+					see <AudioToolbox/AudioOutputUnit.h>
 
 	@constant		kAudioUnitSubType_GenericOutput
 					A generic output unit provides the start/stop API, and provides the basic 
 					services to convert Linear PCM formats.
 
 	@constant		kAudioUnitSubType_VoiceProcessingIO
-						- Available on macOS and with iOS 3.0 or greater
+						- Available on OS X and with iOS 3.0 or greater
 					This audio unit can do input as well as output. Bus 0 is used for the output 
 					side, bus 1 is used to get audio input (thus, on the iPhone, it works in a 
 					very similar way to the Remote I/O). This audio unit does signal processing on 
@@ -274,19 +275,25 @@
 
 #if !TARGET_OS_IPHONE
 /*!
-	@enum			Apple input/output audio unit sub types (macOS)
+	@enum			Apple input/output audio unit sub types (OS X)
 	@constant		kAudioUnitSubType_HALOutput			
-		(a.k.a. "AUHAL")  The audio unit that interfaces to any audio device. The user specifies
-		which audio device to track. Bus 0 is used to send audio output to the device; bus 1 is used
-		to receive audio input from the device. Available on macOS only.
+						- desktop only (a.k.a. "AUHAL")
+					The audio unit that interfaces to any audio device. The user specifies which 
+					audio device to track. The audio unit can do input from the device as well as 
+					output to the device. Bus 0 is used for the output side, bus 1 is used
+					to get audio input from the device.
 					
 	@constant		kAudioUnitSubType_DefaultOutput		
-		A specialization of AUHAL that is used to track the user's selection of the default device
-		as set in the Sound Prefs. Available on macOS only.
+						- desktop only
+					A specialisation of AUHAL that is used to track the user's selection of the 
+					default device as set in the Sound Prefs
 					
 	@constant		kAudioUnitSubType_SystemOutput		
-		A specialization of AUHAL that is used to track the user's selection of the device to use
-		for sound effects, alerts and other UI sounds. Available on macOS only.
+						- desktop only
+					A specialisation of AUHAL that is used to track the user's selection of the 
+					device to use for sound effects, alerts
+					and other UI sounds.
+
 */
 CF_ENUM(UInt32) {
 	kAudioUnitSubType_HALOutput				= 'ahal',
@@ -297,8 +304,9 @@
 /*!
 	@enum			Apple input/output audio unit sub types (iOS)
 	@constant		kAudioUnitSubType_RemoteIO			
-		The audio unit that interfaces to the iOS audio system. Bus 0 is used to send audio output;
-		bus 1 is used to receive audio input.
+					The audio unit that interfaces to the iOS audio system. The
+					audio unit can do input as well as output. Bus 0 is used for the output side, 
+					bus 1 is used to get audio input.
 */
 CF_ENUM(UInt32) {
 	kAudioUnitSubType_RemoteIO				= 'rioc',
@@ -386,7 +394,7 @@
 
 #if !TARGET_OS_IPHONE
 /*!
-	@enum			Apple converter audio unit sub types (macOS only)
+	@enum			Apple converter audio unit sub types (OS X only)
 	@constant		kAudioUnitSubType_TimePitch
 					An audio unit that can be used to have independent control of both playback
 					rate and pitch. It provides a generic view, so can be used in both a UI and 
@@ -411,7 +419,7 @@
 
 /*!
 	@enum			Apple effect audio unit sub types 
-	@brief			These are the subtypes for the various effect units that apple ships
+	@discussion		These are the subtypes for the various effect units that apple ships
 
 	@constant		kAudioUnitSubType_Delay					
 						- desktop only
@@ -474,7 +482,7 @@
 
 #if !TARGET_OS_IPHONE
 /*!
-	@enum			Apple effect audio unit sub types (macOS only)
+	@enum			Apple effect audio unit sub types (OS X only)
 	@constant		kAudioUnitSubType_GraphicEQ				
 					A 10 or 31 band Graphic EQ
 	@constant		kAudioUnitSubType_MultiBandCompressor	
@@ -545,7 +553,7 @@
 
 #if !TARGET_OS_IPHONE
 /*!
-	@enum			Apple mixer audio unit sub types (macOS only)
+	@enum			Apple mixer audio unit sub types (OS X only)
 	@constant		kAudioUnitSubType_StereoMixer
 					Inputs can be mono or stereo. Single stereo output
 					
@@ -671,7 +679,7 @@
 					offline rendering actions are performed. It is used for those cases where the 
 					offline process needs it (for example, with an offline unit that normalises an 
 					audio file, it needs to see all of the audio data first before it can perform 
-					its normalization)
+					its normalisation)
 					
 	@constant		kAudioOfflineUnitRenderAction_Render
 					Once an offline unit has been successfully preflighted, it is then put into 
@@ -707,7 +715,7 @@
 
 /*!
 	@enum			Audio unit errors
-	@discussion		These are the various errors that can be returned by AudioUnit API calls
+	@discussion		These are the various errors that can be returned by AudioUnit... API calls
 
 	@constant		kAudioUnitErr_InvalidProperty
 					The property is not supported
@@ -1095,8 +1103,8 @@
 	@constant kAudioComponentRegistrationsChangedNotification
 	@abstract Notification generated when the set of available AudioComponents changes.
 	@discussion
-		Register for this notification name with `[NSNotificationCenter defaultCenter]` or
-		`CFNotificationCenterGetLocalCenter()`, using an object of NULL.
+		Register for this notification name with [NSNotificationCenter defaultCenter] or
+		CFNotificationCenterGetLocalCenter(), using an object of NULL.
 */
 extern const CFStringRef kAudioComponentRegistrationsChangedNotification
 												API_AVAILABLE(macos(10.11), ios(7.0), watchos(2.0), tvos(9.0));
@@ -1105,21 +1113,19 @@
 	@constant kAudioComponentInstanceInvalidationNotification
 	@abstract Notification generated when an audio unit extension process exits abnormally.
 	@discussion
-		Register for this notification name with `[NSNotificationCenter defaultCenter]` or
-		`CFNotificationCenterGetLocalCenter()`. The "object" refers to an AUAudioUnit instance to
+		Register for this notification name with [NSNotificationCenter defaultCenter] or
+		CFNotificationCenterGetLocalCenter(). The "object" refers to an AUAudioUnit instance to
 		be observed, or can be nil to observe all instances. The notification's userInfo
 		dictionary contains a key, "audioUnit", an NSValue whose pointerValue is the
 		AudioUnit or AudioComponentInstance which is wrapping the AUAudioUnit communicating with the
 		extension process. (This may be null if there is no such component instance.) For example:
 
-	```
 	[[NSNotificationCenter defaultCenter] addObserverForName:(NSString *)kAudioComponentInstanceInvalidationNotification object:nil queue:nil usingBlock:^(NSNotification *note) {
 		AUAudioUnit *auAudioUnit = (AUAudioUnit *)note.object;
 		NSValue *val = note.userInfo[@"audioUnit"];
 		AudioUnit audioUnit = (AudioUnit)val.pointerValue;
 		NSLog(@"Received kAudioComponentInstanceInvalidationNotification: auAudioUnit %@, audioUnit %p", auAudioUnit, audioUnit);
 	}];
-	```
 */
 extern const CFStringRef kAudioComponentInstanceInvalidationNotification
 												API_AVAILABLE(macos(10.11), ios(9.0), watchos(2.0), tvos(9.0));
@@ -1595,22 +1601,17 @@
                                                 API_UNAVAILABLE(macos) INTERAPP_AUDIO_DEPRECATED;
 
 
-#if defined(__OBJC__) && TARGET_OS_IPHONE
+#if defined(__OBJC__)
 @class UIImage;
 
 extern UIImage * __nullable
 AudioOutputUnitGetHostIcon(AudioUnit au, float desiredPointSize)
                                                 API_UNAVAILABLE(macos) INTERAPP_AUDIO_DEPRECATED;
-#if TARGET_OS_MACCATALYST
-CF_INLINE UIImage * __nullable AudioComponentGetIcon(AudioComponent comp, float desiredPointSize)
-												API_DEPRECATED_WITH_REPLACEMENT("AudioComponentCopyIcon", ios(7.0, 14.0), watchos(2.0, 7.0), tvos(9.0, 14.0), macCatalyst(14.0, 14.0)) { return nil; }
-#else
 extern UIImage * __nullable
 AudioComponentGetIcon(AudioComponent comp, float desiredPointSize)
-												API_UNAVAILABLE(macos)
-												API_DEPRECATED_WITH_REPLACEMENT("AudioComponentCopyIcon", ios(7.0, 14.0), watchos(2.0, 7.0), tvos(9.0, 14.0), macCatalyst(14.0, 14.0));
-#endif
-#endif // __OBJC__ && TARGET_OS_IPHONE
+                                                API_UNAVAILABLE(macos) INTERAPP_AUDIO_DEPRECATED;
+
+#endif // __OBJC__
 
 
 /*!
@@ -1629,49 +1630,6 @@
                                                 API_UNAVAILABLE(macos) INTERAPP_AUDIO_DEPRECATED;
 #endif // AU_SUPPORT_INTERAPP_AUDIO
 
-#if defined(__OBJC__)
-#if TARGET_OS_IPHONE
-/*!
-	@function       AudioComponentCopyIcon
-	@abstract       Fetches an icon representing the component.
-	@param          comp
-		The component whose icon data is to be retrieved.
-	@result
-		A retained UIImage object.
-	@discussion
-		For a component originating in an app extension, the returned icon will be that of the
-		application containing the extension.
-
-		For components loaded from bundles, the icon will be that of the bundle.
-
-		The caller is responsible to release this value when done with it.
-*/
-extern UIImage * __nullable
-AudioComponentCopyIcon(AudioComponent comp) __attribute((ns_returns_retained))
-												API_AVAILABLE(ios(14.0), watchos(7.0), tvos(14.0)) API_UNAVAILABLE(macos);
-#else
-@class NSImage;
-/*!
-	@function       AudioComponentCopyIcon
-	@abstract       Fetches an icon representing the component.
-	@param          comp
-		The component whose icon data is to be retrieved.
-	@result
-		A retained NSImage object.
-	@discussion
-		For a component originating in an app extension, the returned icon will be that of the
-		application containing the extension.
-
-		For components loaded from bundles, the icon will be that of the bundle.
-
-		The caller is responsible to release this value when done with it.
- */
-extern NSImage * __nullable
-AudioComponentCopyIcon(AudioComponent comp) __attribute((ns_returns_retained))
-                                                API_AVAILABLE(macos(11.0)) API_UNAVAILABLE(ios, watchos, tvos);
-#endif
-#endif
-
 #if defined(__LP64__) || TARGET_OS_IPHONE
 /*!
 	@function		AudioUnitExtensionSetComponentList
@@ -1709,7 +1667,7 @@
 
 
 /*!
-	enum			AudioUnitRange
+	@enum			AudioUnitRange
 	@discussion		the range of selectors that are used to dispatch through to the various audio 
 					unit API
 
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AUGraph.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AUGraph.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AUGraph.h	2020-08-21 12:58:12.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AUGraph.h	2020-08-10 13:39:33.000000000 -0400
@@ -4,24 +4,25 @@
 	@copyright	(c) 2000-2015 by Apple, Inc., all rights reserved.
 	@abstract	API's to manage graphs of AudioUnits.
 
-	An AUGraph is a complete description of an audio signal processing network. The AUGraph
-	API's maintain a set of AudioUnits, audio connections between their inputs and outputs, and
-	any callbacks used to provide inputs. It also allows the embedding of sub-graphs within
-	parent graphs to allow for a logical organization of parts of an overall signal chain. The
-	graph's AudioUnits do the actual audio processing.
-
-	The AUGraph may be introspected, in order to get complete information about all of the
-	AudioUnits in the graph.  The various nodes (AUNode) in the AUGraph representing AudioUnits
-	or sub graphs may be added or removed, and the interactions between them modified.
-
-	An AUGraph's state can be manipulated in both the rendering thread and in other threads.
-	Consequently, any activities that affect the state of the graph are guarded with locks and a
-	messaging model between any calling thread and the thread upon which the AUGraph's output
-	unit is called (the render thread).
-
-	An AUGraph will have a single head node - what is referred to below as its output unit. The
-	output unit is used to both start and stop the rendering operations of a graph, and as the
-	dispatch point for the safe manipulation of the state of the graph while it is running.
+	@discussion
+		An AUGraph is a complete description of an audio signal processing network. The AUGraph
+		API's maintain a set of AudioUnits, audio connections between their inputs and outputs, and
+		any callbacks used to provide inputs. It also allows the embedding of sub-graphs within
+		parent graphs to allow for a logical organization of parts of an overall signal chain. The
+		graph's AudioUnits do the actual audio processing.
+
+		The AUGraph may be introspected, in order to get complete information about all of the
+		AudioUnits in the graph.  The various nodes (AUNode) in the AUGraph representing AudioUnits
+		or sub graphs may be added or removed, and the interactions between them modified.
+
+		An AUGraph's state can be manipulated in both the rendering thread and in other threads.
+		Consequently, any activities that affect the state of the graph are guarded with locks and a
+		messaging model between any calling thread and the thread upon which the AUGraph's output
+		unit is called (the render thread).
+
+		An AUGraph will have a single head node - what is referred to below as its output unit. The
+		output unit is used to both start and stop the rendering operations of a graph, and as the
+		dispatch point for the safe manipulation of the state of the graph while it is running.
 */
 
 #ifndef AudioToolbox_AUGraph_h
@@ -85,8 +86,8 @@
 #pragma mark -
 /*!
     @function	NewAUGraph
-    @abstract   Create a new AUGraph
-
+    @abstract   creates a new AUGraph
+    @discussion	creates a new AUGraph
     @param		outGraph		the new AUGraph object
 */
 extern OSStatus
@@ -94,10 +95,8 @@
 
 /*!
     @function	DisposeAUGraph
-    @abstract   Dispose an AUGraph
-
-	Deallocates the AUGraph along with its nodes and their resources.
-
+    @abstract   dispose an AUGraph
+    @discussion	deallocates the AUGraph along with its nodes and their resources.
     @param		inGraph		the AUGraph object to be disposed
 */
 extern OSStatus
@@ -106,17 +105,15 @@
 
 #pragma mark -
 #pragma mark Node State
-
-/// @name AU Node management
-/// @{
+/*! 
+	@functiongroup AU Node management
+*/
 
 /*!
     @function	AUGraphAddNode
     @abstract   Add a node to an AUGraph
-
-	Creates a node in the graph that is an AudioUnit, using the supplied
-	AudioComponentDescription to find and open that unit.
-
+    @discussion	This creates a node in the graph that is an AudioUnit, using the supplied
+				AudioComponentDescription to find and open that unit.
     @param		inGraph			the AUGraph object
     @param		inDescription	the AudioComponentDescription used to find and open the AudioUnit
     @param		outNode			the newly added node
@@ -129,10 +126,8 @@
 /*!
     @function	AUGraphRemoveNode
     @abstract   Remove a node from an AUGraph
-    
-	Nodes can be removed from any thread context. The output node of
-	the AUGraph cannot be removed while the graph is running.
-
+    @discussion	Nodes can be removed from any thread context. The output node of
+				the AUGraph cannot be removed while the graph is running.
     @param		inGraph			the AUGraph object
     @param		inNode			the node to be removed
 */
@@ -143,7 +138,7 @@
 /*!
     @function	AUGraphGetNodeCount
     @abstract   The number of nodes in an AUGraph
-
+    @discussion	The number of nodes in an AUGraph
     @param		inGraph				the AUGraph object
     @param		outNumberOfNodes	the number of nodes
 */
@@ -154,10 +149,8 @@
 /*!
     @function	AUGraphGetIndNode
     @abstract   Returns the node at a given index
-	
-	By using AUGraphGetNodeCount in conjunction with this call, you can
-	iterate through the nodes of an AUGraph.
-	
+    @discussion	By using AUGraphGetNodeCount in conjunction with this call, you can
+				iterate through the nodes of an AUGraph.
     @param		inGraph				the AUGraph object
     @param		inIndex				the index of the node to retrieve
 	@param		outNode				the node at that index
@@ -170,10 +163,8 @@
 /*!
     @function	AUGraphNodeInfo
     @abstract   Returns information about a particular AUNode
-
-	You can pass in NULL for any of the out parameters if you're not interested
-	in that value.
-
+    @discussion	You can pass in NULL for any of the out parameters if you're not interested
+				in that value.
     @param		inGraph				the AUGraph object
 	@param		inNode				the node to query
     @param		outDescription		the component description that would describe the AudioUnit of this node
@@ -184,27 +175,23 @@
 					AUNode									inNode,
 					AudioComponentDescription * __nullable	outDescription,
 					AudioUnit __nullable * __nullable		outAudioUnit)		AUGRAPH_DEPRECATED(10.5);
-
-/// @}
+			
 
 #if !TARGET_OS_IPHONE
 #pragma mark -
 #pragma mark Sub Graphs
-
-/// @name Sub Graph Nodes
-/// @{
-
+/*! 
+	@functiongroup Sub Graph Nodes
+*/
 /*!
     @function	AUGraphNewNodeSubGraph
     @abstract   Create a node that will represent a sub graph
-
-	This will create a node that represents a contained or member AUGraph.
-	The AUGraph can be retrieved through the GetNodeInfoSubGraph call.
-	The member AUGraph is owned by the parent graph and will be disposed when
-	either:
-	1. The parent graph is disposed
-	2. The node is removed from the parent AUGraph
-
+	@discussion	This will create a node that represents a contained or member AUGraph.
+				The AUGraph can be retrieved through the GetNodeInfoSubGraph call.
+				The member AUGraph is owned by the parent graph and will be disposed when
+				either:
+				(1) The parent graph is disposed
+				(2) The node is removed from the parent AUGraph
     @param		inGraph				the AUGraph object
 	@param		outNode				the node that is used to refer to the sub-graph
 */
@@ -215,9 +202,7 @@
 /*!
     @function	AUGraphGetNodeInfoSubGraph
     @abstract   Return an AUGraph represented by this node
-	
-	This will return the sub graph represented by this AUNode.
-	
+	@discussion	This will return the sub graph represented by this AUNode.
     @param		inGraph				the AUGraph object
 	@param		inNode				the node to query
 	@param		outSubGraph			the sub-graph
@@ -229,10 +214,8 @@
 								
 /*!
     @function	AUGraphIsNodeSubGraph
-    @abstract   Determine whether the node represents a sub graph
-
-	This will return true if the specified node represents a subgraph, false if not.
-	
+    @abstract   Does the node represent a sub graph
+	@discussion	This will return true if the specified node represents a subgraph, false if not.
     @param		inGraph				the AUGraph object
 	@param		inNode				the node to query
 	@param		outFlag				true if the node is a subgraph, false if not
@@ -244,20 +227,17 @@
 
 #endif // !TARGET_OS_IPHONE
 
-/// @}
-
 #pragma mark -
 #pragma mark Node Interactions
-/// @name Node Interactions
-/// @{
-
 /*! 
+	@functiongroup Node Interactions
+*/
+/*! 
+	@enum
 	@abstract	The different types of node interactions
-	
-	We use the term interaction as a general term to describe some interaction 
-	of a node. Currently, the interactions of a node that the graph manages are
-	described below.
-
+	@discussion We use the term interaction as a general term to describe some interaction 
+				of a node. Currently, the interactions of a node that the graph manages are
+				described below.
 	@constant	kAUNodeInteraction_Connection
 				connections between 2 audio units, 
 	@constant	kAUNodeInteraction_InputCallback
@@ -289,10 +269,8 @@
 /*! 
 	@struct		AUNodeRenderCallback
 	@abstract	A callback used to provide input to an audio unit
-	
-	Used to contain information when a callback is used
-	to provide input to the specific node's specified input
-
+	@discussion	Used to contain information when a callback is used
+				to provide input to the specific node's specified input
 	@var  		destNode
 	@var  		destInputNumber
 	@var  		cback
@@ -308,20 +286,19 @@
 /*! 
 	@struct		AUNodeInteraction
 	@abstract	Used to describe the interaction between/with a node
-	
-	This structure contains information about the interaction between
-	two nodes (in the case of a connection), or the input to a node
-	(in the case of a callback). 
-
-	The type of the interaction is used to determine how to interpret the contents 
-	of the following union.
-
-	There may be other nodal interactions in the future, so NO ASSUMPTIONS should be made
-	that these are the only 2 nodal interaction types; you must always check the 
-	nodeInteractionType and only act on those types you understand
+	@discussion	This structure contains information about the interaction between
+				two nodes (in the case of a connection), or the input to a node
+				(in the case of a callback). 
+				
+				The type of the interaction is used to determine how to interpret the contents 
+				of the following union.
 
-	Arrays of these structs can be returned, the addition of new members to the
-	nodeInteraction union will NOT change the size of this structure
+				There may be other nodal interactions in the future, so NO ASSUMPTIONS should be made
+				that these are the only 2 nodal interaction types; you must always check the 
+				nodeInteractionType and only act on those types you understand
+	
+				Arrays of these structs can be returned, the addition of new members to the
+				nodeInteraction union will NOT change the size of this structure
 				
 	@var  		nodeInteractionType		the interaction type
 	@var  		nodeInteraction			a union providing information about the specified interaction
@@ -365,9 +342,8 @@
 /*! 
 	@function	AUGraphDisconnectNodeInput
 	@abstract	disconnect a node's input
-	
-	This can be used to disconnect either a connection or callback interaction
-	to the specified node input
+	@discussion	This can be used to disconnect either a connection or callback interaction
+				to the specified node input
 */
 extern OSStatus
 AUGraphDisconnectNodeInput(	AUGraph			inGraph,
@@ -377,8 +353,7 @@
 /*! 
 	@function	AUGraphClearConnections
 	@abstract	clear all of the interactions in a graph
-	
-	This will clear all connections and callback interactions of the nodes of a graph
+	@discussion	This will clear all connections and callback interactions of the nodes of a graph
 */
 extern OSStatus
 AUGraphClearConnections(	AUGraph			inGraph)				AUGRAPH_DEPRECATED(10.0);
@@ -386,8 +361,7 @@
 /*! 
 	@function	AUGraphGetNumberOfInteractions
 	@abstract	Retrieve the number of interactions of a graph
-
-	The number of node interactions currently being managed by the graph
+	@discussion	The number of node interactions currently being managed by the graph
 */
 extern OSStatus
 AUGraphGetNumberOfInteractions(	AUGraph				inGraph,
@@ -396,14 +370,12 @@
 /*! 
 	@function	AUGraphGetInteractionInfo
 	@abstract	Retrieve information about a particular interaction in a graph
-
-	Returns information about a particular interaction. 
-	inInteractionIndex is based on the outNumInteractions value and is only valid if no 
-	edits to the graph's state have been made.
-
-	An app can iterate through the interactions (as with the nodes) of a graph by retrieving
-	the number of interactions, and then iterating an index from 0 < numInteractions
-
+	@discussion	Returns information about a particular interaction. 
+				inInteractionIndex is based on the outNumInteractions value and is only valid if no 
+				edits to the graph's state have been made.
+				
+				An app can iterate through the interactions (as with the nodes) of a graph by retrieving
+				the number of interactions, and then iterating an index from 0 < numInteractions
 	@param		outInteraction		the interaction information at the specified index
 */
 extern OSStatus
@@ -414,8 +386,7 @@
 /*! 
 	@function	AUGraphCountNodeInteractions
 	@abstract	Retrieve the number of interactions of a graph's node
-
-The number of node interactions currently being managed by the graph for the specified node.
+	@discussion	The number of node interactions currently being managed by the graph for the specified node
 */
 extern OSStatus
 AUGraphCountNodeInteractions(	AUGraph				inGraph,
@@ -425,7 +396,7 @@
 /*! 
 	@function	AUGraphGetNodeInteractions
 	@abstract	Retrieve information about the interactions in a graph for a given node
-
+	@discussion	Retrieve information about the interactions in a graph for a given node 
 	@param		ioNumInteractions	
 					on input, specifies the number of interactions that can be returned
 					on output, specifies the number of interactions returned.
@@ -437,16 +408,17 @@
 							UInt32 *				ioNumInteractions,
 							AUNodeInteraction *		outInteractions)	AUGRAPH_DEPRECATED(10.5);
 
-/// @}
 
-#pragma mark -
-/// @name Updating an AUGraph
-/// @{
 
+#pragma mark -
+/*! 
+	@functiongroup Updating an AUGraph
+*/
 /*! 
 	@function	AUGraphUpdate
 	@abstract	Updates the state of a running AUGraph
 	
+	@discussion
 	Call this after performing a series of "edits" on the AUGraph with calls 
 	such as AUGraphConnectNodeInput() to finalize those edits.
 	The call will be synchronous if outIsUpdated is NULL, 
@@ -486,18 +458,15 @@
 AUGraphUpdate(		AUGraph					inGraph,
 					Boolean	 * __nullable	outIsUpdated)			AUGRAPH_DEPRECATED(10.0);
 
-/// @}
-
 #pragma mark -
 #pragma mark State Management
-/// @name AUGraph state management
-/// @{
-
+/*! 
+	@functiongroup AUGraph state management
+*/
 /*!
 	@function	AUGraphOpen
 	@abstract	Open a graph
-
-	AudioUnits are open but not initialized (no resource allocation occurs here)
+	@discussion AudioUnits are open but not initialized (no resource allocation occurs here)
 */
 extern OSStatus
 AUGraphOpen(			AUGraph		inGraph)						AUGRAPH_DEPRECATED(10.0);
@@ -505,8 +474,7 @@
 /*!
 	@function	AUGraphClose
 	@abstract	Close a graph
-	
-	All AudioUnits are closed - leaving only its nodal representation
+	@discussion all AudioUnits are closed - leaving only its nodal representation
 */
 extern OSStatus
 AUGraphClose(			AUGraph		inGraph)						AUGRAPH_DEPRECATED(10.0);
@@ -514,13 +482,12 @@
 /*!
 	@function	AUGraphInitialize
 	@abstract	Initialise a graph
-
-	AudioUnitInitialize() is called on each opened node/AudioUnit
-	(get ready to render) and SubGraph that are involved in a
-	interaction. If the node is not involved, it is initialised
-	after it becomes involved in an interaction.
-
-	A graph must be opened before it can be initialised.
+	@discussion AudioUnitInitialize() is called on each opened node/AudioUnit
+				(get ready to render) and SubGraph that are involved in a
+				interaction. If the node is not involved, it is initialised
+				after it becomes involved in an interaction.
+				
+				A graph must be opened before it can be initialised.
 */
 extern OSStatus
 AUGraphInitialize(		AUGraph		inGraph)						AUGRAPH_DEPRECATED(10.0);
@@ -528,8 +495,7 @@
 /*!
 	@function	AUGraphUninitialize
 	@abstract	Uninitialise a graph
-
-	The member of the graph are uninitialised 
+	@discussion The member of the graph are uninitialised 
 */
 extern OSStatus
 AUGraphUninitialize(	AUGraph		inGraph)						AUGRAPH_DEPRECATED(10.0);
@@ -537,10 +503,9 @@
 /*!
 	@function	AUGraphStart
 	@abstract	Start a graph
-	
-	Start() is called on the "head" node(s) of the AUGraph (now rendering starts) 
+	@discussion Start() is called on the "head" node(s) of the AUGraph	(now rendering starts) 
 				
-	The graph must be initialised before it can be started.
+				The graph must be initialised before it can be started
 */
 extern OSStatus
 AUGraphStart(			AUGraph		inGraph)						AUGRAPH_DEPRECATED(10.0);
@@ -548,8 +513,7 @@
 /*!
 	@function	AUGraphStop
 	@abstract	Stop a graph
-	
-	Stop() is called on the "head" node(s) of the AUGraph	(rendering is stopped)
+	@discussion Stop() is called on the "head" node(s) of the AUGraph	(rendering is stopped)
 */
 extern OSStatus
 AUGraphStop(			AUGraph		inGraph)						AUGRAPH_DEPRECATED(10.0);
@@ -578,19 +542,17 @@
 extern OSStatus
 AUGraphIsRunning(		AUGraph		inGraph,
 						Boolean		*outIsRunning)					AUGRAPH_DEPRECATED(10.0);
-
-/// @}
-
+						
 #pragma mark -
 #pragma mark Utilities
-/// @name AUGraph utilities
-/// @{
-
+/*! 
+	@functiongroup AUGraph utilities
+*/
 /*!
 	@function	AUGraphGetCPULoad
 	@abstract	The CPU load of the graph
-	
-	Returns a short-term running average of the current CPU load of the graph.		
+	@discussion	Returns a short-term running average of the current CPU load
+				of the graph.		
 */
 extern OSStatus
 AUGraphGetCPULoad(		AUGraph		inGraph,
@@ -599,9 +561,8 @@
 /*!
 	@function	AUGraphGetMaxCPULoad
 	@abstract	The Maximum CPU load of the graph
-	
-	Returns the max CPU load of the graph since this call was last made or the graph was last
-	started.
+	@discussion	Returns the max CPU load of the graph since this call was last made 
+				or the graph was last started.
 */
 extern OSStatus
 AUGraphGetMaxCPULoad(	AUGraph		inGraph,
@@ -610,10 +571,9 @@
 /*!
 	@function	AUGraphAddRenderNotify
 	@abstract	Add a notification callback
-
-	Add a callback that the graph will call every time the graph renders. The callback will be
-	called once before the graph's render operation, and once after the render operation is
-	complete.
+	@discussion	Add a callback that the graph will call every time the
+				graph renders. The callback will be called once before the graph's render
+				operation, and once after the render operation is complete.
 */
 extern OSStatus
 AUGraphAddRenderNotify(			AUGraph					inGraph,
@@ -623,46 +583,35 @@
 /*!
 	@function	AUGraphRemoveRenderNotify
 	@abstract	Remove a notification callback
-	
-	Remove a previously added callback. You must provide both the callback and the refCon that was
-	used previously to add the callback.
+	@discussion	Remove a previously added callback. You must provide both the callback
+				and the refCon that was used previously to add the callback.
 */
 extern OSStatus
 AUGraphRemoveRenderNotify(		AUGraph					inGraph,
 								AURenderCallback 		inCallback,
 								void * __nullable		inRefCon)		AUGRAPH_DEPRECATED(10.2);
-
-/// @}
-
+	
 #pragma mark -
 #pragma mark Deprecated
 
 #if !TARGET_OS_IPHONE
 struct ComponentDescription;
-
 /*!
 	@function			AUGraphNewNode
-	
-	ClassInfo data should not be used with new nodes
-	
-	@param inClassData
-		must be null
-	
+	@discussion		ClassInfo data should not be used with new nodes
 	@deprecated	in 10.5, see AUGraphAddNode
 */
 extern OSStatus
 AUGraphNewNode(	AUGraph								inGraph,
 				const struct ComponentDescription	*inDescription,
-				UInt32								inClassDataSize,
+				UInt32								inClassDataSize,	// reserved: must be zero
 				const void							*inClassData,
 				AUNode								*outNode)			API_DEPRECATED("no longer supported", macos(10.0, 10.5)) API_UNAVAILABLE(ios, watchos, tvos);
 
 
 /*!
 	@function	AUGraphGetNodeInfo
-	
-	ClassInfo data should not be used with new nodes
-	
+	@discussion		ClassInfo data should not be used with new nodes
 	@deprecated	in 10.5, see AUGraphNodeInfo
 */
 extern OSStatus
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AUParameters.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AUParameters.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AUParameters.h	2020-08-21 13:05:42.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AUParameters.h	2020-08-10 13:39:33.000000000 -0400
@@ -1,4 +1,4 @@
-#if (defined(__USE_PUBLIC_HEADERS__) && __USE_PUBLIC_HEADERS__) || (defined(USE_AUDIOTOOLBOX_PUBLIC_HEADERS) && USE_AUDIOTOOLBOX_PUBLIC_HEADERS) || !__has_include(<AudioToolboxCore/AUParameters.h>)
+#if (defined(USE_AUDIOTOOLBOX_PUBLIC_HEADERS) && USE_AUDIOTOOLBOX_PUBLIC_HEADERS) || !__has_include(<AudioToolboxCore/AUParameters.h>)
 /*!
 	@file		AUParameters.h
  	@framework	AudioToolbox.framework
@@ -11,6 +11,7 @@
 #define AudioToolbox_AUParameters_h
 #ifdef __OBJC2__
 
+#import <AudioToolbox/AUComponent.h>
 #import <AudioToolbox/AudioUnitProperties.h>
 #import <Foundation/Foundation.h>
 
@@ -174,11 +175,6 @@
 		
 		An audio unit's implementation should interact with the parameter object via
 		implementorValueObserver and implementorValueProvider.
-
-		Parameter observers are bound to a specific parameter instance. If this parameter is
-		destroyed, e.g. if the parameter tree is re-constructed, the previously set parameter
-		observers will no longer be valid. Clients can observe changes to the parameter tree
-		via KVO. See the discussion of -[AUAudioUnit parameterTree].
 	@param observer
 		A block to call after the value of a parameter has changed.
 	@return
@@ -332,17 +328,10 @@
 /// The parameter's current value.
 @property (NS_NONATOMIC_IOSONLY) AUValue value;
 
-///
-/*!	@brief	Set the parameter's value, avoiding redundant notifications to the originator.
-	@discussion
-			Bridged to the v2 function AudioUnitSetParameter.
-*/
+/// Set the parameter's value, avoiding redundant notifications to the originator.
 - (void)setValue:(AUValue)value originator:(AUParameterObserverToken __nullable)originator;
 
-/*!	@brief	Convenience for setValue:originator:atHostTime:eventType:
-	@discussion
-			Bridged to the v2 function AudioUnitSetParameter.
-*/
+/// Convenience for setValue:originator:atHostTime:eventType:
 - (void)setValue:(AUValue)value originator:(AUParameterObserverToken __nullable)originator atHostTime:(uint64_t)hostTime;
 
 /*!	@brief	Set the parameter's value, preserving the host time of the gesture that initiated the
@@ -355,8 +344,6 @@
 
 		From an audio playback engine, a host should schedule automated parameter changes through
 		AUAudioUnit's scheduleParameterBlock.
- 
-		Bridged to the v2 function AudioUnitSetParameter.
 */
 - (void)setValue:(AUValue)value originator:(AUParameterObserverToken __nullable)originator atHostTime:(uint64_t)hostTime eventType:(AUParameterAutomationEventType)eventType API_AVAILABLE(macos(10.12), ios(10.0), watchos(3.0), tvos(10.0));
 
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AudioCodec.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AudioCodec.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AudioCodec.h	2020-08-21 12:56:02.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AudioCodec.h	2020-08-10 13:39:33.000000000 -0400
@@ -1,4 +1,4 @@
-#if (defined(__USE_PUBLIC_HEADERS__) && __USE_PUBLIC_HEADERS__) || (defined(USE_AUDIOTOOLBOX_PUBLIC_HEADERS) && USE_AUDIOTOOLBOX_PUBLIC_HEADERS) || !__has_include(<AudioToolboxCore/AudioCodec.h>)
+#if (defined(USE_AUDIOTOOLBOX_PUBLIC_HEADERS) && USE_AUDIOTOOLBOX_PUBLIC_HEADERS) || !__has_include(<AudioToolboxCore/AudioCodec.h>)
 /*==================================================================================================
      File:       AudioToolbox/AudioCodec.h
 
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AudioComponent.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AudioComponent.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AudioComponent.h	2020-08-21 12:58:12.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AudioComponent.h	2020-08-10 13:39:33.000000000 -0400
@@ -1,38 +1,38 @@
-#if (defined(__USE_PUBLIC_HEADERS__) && __USE_PUBLIC_HEADERS__) || (defined(USE_AUDIOTOOLBOX_PUBLIC_HEADERS) && USE_AUDIOTOOLBOX_PUBLIC_HEADERS) || !__has_include(<AudioToolboxCore/AudioComponent.h>)
+#if (defined(USE_AUDIOTOOLBOX_PUBLIC_HEADERS) && USE_AUDIOTOOLBOX_PUBLIC_HEADERS) || !__has_include(<AudioToolboxCore/AudioComponent.h>)
 /*!
 	@file		AudioComponent.h
  	@framework	AudioToolbox.framework
- 	@copyright	(c) 2007-2020 Apple Inc. All rights reserved.
+ 	@copyright	(c) 2007-2015 Apple, Inc. All rights reserved.
 	@brief		API's to locate, get information about, and open audio components.
 
 	@discussion
 
-	This header file defines a collection of APIs to find, get information about, and open
+	This file defines a collection of APIs to find, get information about, and open
 	audio components (such as audio units, audio codecs, and audio file components).
 
 	Originally, CoreServices' Component Manager was used for the registration, discovery, and
 	packaging of these loadable code modules. However, in order to provide an API that will be
-	supported going forward from macOS 10.6 and iOS 2.0, it is advised that applications use the
+	supported going forward from Mac OS X 10.6 and iOS 2.0, it is advised that applications use the
 	Audio Component APIs to find and load (open) audio components such as audio units.
 
 	The type "AudioComponent" or "AudioComponentInstance" should be seen and used as a distinct type
 	from the Component Manager types of "Component" and "ComponentInstance". It is never safe to
 	assume a direct cast is compatible between this type and the other.
 
-	Beginning with macOS 10.7, AudioComponents can be registered and used directly without
+	Beginning with Mac OS X 10.7, AudioComponents can be registered and used directly without
 	involving the Component Manager. The system scans certain directories for bundles with names
 	ending in ".audiocomp" or ".component" (the latter permits registering plug-ins in a single
 	bundle with both the Component Manager and the Audio Component system). These directories are
 	scanned non-recursively:
 
-	- ~/Library/Audio/Plug-Ins/Components
-	- /Library/Audio/Plug-Ins/Components
-	- /System/Library/Components
+		~/Library/Audio/Plug-Ins/Components
+		/Library/Audio/Plug-Ins/Components
+		/System/Library/Components
 
 	Bundles' Info.plist dictionaries should contain an "AudioComponents" item whose value
 	is an array of dictionaries, e.g.
 
-	```
+	@textblock
 		<key>AudioComponents</key>
 		<array>
 			<dict>
@@ -83,7 +83,7 @@
 				</array>
 			</dict>
 		</array>
-	```
+	@/textblock
 
 	The type, subtype and manufacturer keys correspond to the OSType fields of the
 	AudioComponentDescription structure. They can be strings if they are 4 ASCII characters;
@@ -92,8 +92,7 @@
 	The "factoryFunction" is the name of a AudioComponentFactoryFunction in the bundle's binary.
 
 
-	Sandbox-Safety
-	--------------
+	SANDBOX-SAFETY
 
 	The "sandboxSafe" key is used to indicate whether or not an AudioComponent can be loaded
 	directly into a sandboxed process. This key is reflected in the componentFlags field of the the
@@ -140,8 +139,7 @@
 	the unsafe AudioComponent to be opened and used.
 
 
-	Tags
-	----
+	TAGS
 
 	The "tags" key is an array of tags associated with the defined AudioComponent. The following are
 	the set of predefined standard tags that are localized and can be used in the audio unit
@@ -175,9 +173,6 @@
 #pragma mark Constants
 
 /*!
-	@enum		AudioComponentFlags
-	@brief		Flags found in AudioComponentDescription.componentFlags.
-	
 	@constant	kAudioComponentFlag_Unsearchable
 
 	When this bit in AudioComponentDescription's componentFlags is set, AudioComponentFindNext
@@ -225,7 +220,7 @@
         extension, since an extension's main binary cannot be dynamically loaded into another
         process.
         
-        A macOS host may request in-process loading of such audio units using
+        An OS X host may request in-process loading of such audio units using
         kAudioComponentInstantiation_LoadInProcess.
 
         kAudioComponentFlag_IsV3AudioUnit specifies whether an audio unit is implemented using API
@@ -236,7 +231,7 @@
     @constant kAudioComponentInstantiation_LoadOutOfProcess
         Attempt to load the component into a separate extension process.
     @constant kAudioComponentInstantiation_LoadInProcess
-        Attempt to load the component into the current process. Only available on macOS.
+        Attempt to load the component into the current process. Only available on OS X.
 */
 typedef CF_OPTIONS(UInt32, AudioComponentInstantiationOptions) {
     kAudioComponentInstantiation_LoadOutOfProcess   CF_ENUM_AVAILABLE(10_11,  9_0) = 1,
@@ -249,18 +244,17 @@
 
 /*!
     @struct         AudioComponentDescription
-    @discussion     A structure describing the unique and identifying IDs of an audio component
+    @discussion     A structure used to describe the unique and identifying IDs of an audio component 
     @var            componentType
-                        A 4-char code identifying the generic type of an audio component.
+                        A unique 4-byte code identifying the generic type of an audio component
     @var            componentSubType
-                        A 4-char code identifying the a specific individual component. type/
-                        subtype/manufacturer triples must be globally unique.
+                        the particular flavor of this instance
     @var            componentManufacturer
-                        Vendor identification.
+                        vendor identification
     @var            componentFlags
-                        Must be set to zero unless a known specific value is requested.
+                        must be set to zero unless a known specific value is requested
     @var            componentFlagsMask
-                        Must be set to zero unless a known specific value is requested.
+                        must be set to zero unless a known specific value is requested
 */
 #pragma pack(push, 4)
 typedef struct AudioComponentDescription {
@@ -336,13 +330,12 @@
     @var            reserved
                         must be NULL
 */
-struct AudioComponentPlugInInterface {
+typedef struct AudioComponentPlugInInterface {
 	OSStatus						(*Open)(void *self, AudioComponentInstance mInstance);
 	OSStatus						(*Close)(void *self);
 	AudioComponentMethod __nullable	(* __nonnull Lookup)(SInt16 selector);
 	void * __nullable				reserved;
-};
-typedef struct AudioComponentPlugInInterface AudioComponentPlugInInterface;
+} AudioComponentPlugInInterface;
 
 /*!
     @typedef        AudioComponentFactoryFunction
@@ -469,7 +462,8 @@
         For components loaded from bundles, the icon will be that of the bundle.
 */
 extern NSImage * __nullable
-AudioComponentGetIcon(AudioComponent comp) API_DEPRECATED_WITH_REPLACEMENT("AudioComponentCopyIcon", macos(10.11, 11.0)) API_UNAVAILABLE(ios, watchos, tvos);
+AudioComponentGetIcon(AudioComponent comp)
+                                                                            API_AVAILABLE(macos(10.11)) API_UNAVAILABLE(ios, watchos, tvos);
 #endif
 
 /*!
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AudioConverter.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AudioConverter.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AudioConverter.h	2020-08-13 13:16:38.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AudioConverter.h	2020-08-10 13:39:33.000000000 -0400
@@ -1,21 +1,22 @@
-#if (defined(__USE_PUBLIC_HEADERS__) && __USE_PUBLIC_HEADERS__) || (defined(USE_AUDIOTOOLBOX_PUBLIC_HEADERS) && USE_AUDIOTOOLBOX_PUBLIC_HEADERS) || !__has_include(<AudioToolboxCore/AudioConverter.h>)
+#if (defined(USE_AUDIOTOOLBOX_PUBLIC_HEADERS) && USE_AUDIOTOOLBOX_PUBLIC_HEADERS) || !__has_include(<AudioToolboxCore/AudioConverter.h>)
 /*!
 	@file		AudioConverter.h
 	@framework	AudioToolbox.framework
 	@copyright	(c) 1985-2015 by Apple, Inc., all rights reserved.
     @abstract   API's to perform audio format conversions.
     
-	AudioConverters convert between various linear PCM and compressed
-	audio formats. Supported transformations include:
+    @discussion
+		AudioConverters convert between various linear PCM and compressed
+		audio formats. Supported transformations include:
+
+		- PCM float/integer/bit depth conversions
+		- PCM sample rate conversion
+		- PCM interleaving and deinterleaving
+		- encoding PCM to compressed formats
+		- decoding compressed formats to PCM
 
-	- PCM float/integer/bit depth conversions
-	- PCM sample rate conversion
-	- PCM interleaving and deinterleaving
-	- encoding PCM to compressed formats
-	- decoding compressed formats to PCM
-
-	A single AudioConverter may perform more than one
-	of the above transformations.
+		A single AudioConverter may perform more than one
+		of the above transformations.
 */
 
 #ifndef AudioToolbox_AudioConverter_h
@@ -56,7 +57,7 @@
 //=============================================================================
 
 /*!
-    @enum       AudioConverter Property IDs
+    @enum       AudioConverterPropertyID
     @abstract   The properties of an AudioConverter, accessible via AudioConverterGetProperty()
                 and AudioConverterSetProperty().
     
@@ -64,17 +65,14 @@
                     a UInt32 that indicates the size in bytes of the smallest buffer of input
                     data that can be supplied via the AudioConverterInputProc or as the input to
                     AudioConverterConvertBuffer
-
     @constant   kAudioConverterPropertyMinimumOutputBufferSize
                     a UInt32 that indicates the size in bytes of the smallest buffer of output
                     data that can be supplied to AudioConverterFillComplexBuffer or as the output to
                     AudioConverterConvertBuffer
-
     @constant   kAudioConverterPropertyMaximumInputPacketSize
                     a UInt32 that indicates the size in bytes of the largest single packet of
                     data in the input format. This is mostly useful for variable bit rate
                     compressed data (decoders).
-
     @constant   kAudioConverterPropertyMaximumOutputPacketSize
                     a UInt32 that indicates the size in bytes of the largest single packet of
                     data in the output format. This is mostly useful for variable bit rate
@@ -127,13 +125,12 @@
                     A simple example for splitting mono input to stereo output (instead of routing
                     the input to only the first output channel):
                     
-	```
-	// this should be as large as the number of output channels:
-	SInt32 channelMap[2] = { 0, 0 };
-	AudioConverterSetProperty(theConverter, kAudioConverterChannelMap,
-	sizeof(channelMap), channelMap);
-	```
-
+<pre>
+   // this should be as large as the number of output channels:
+  SInt32 channelMap[2] = { 0, 0 };
+  AudioConverterSetProperty(theConverter, kAudioConverterChannelMap, 
+    sizeof(channelMap), channelMap);
+</pre>
     @constant   kAudioConverterDecompressionMagicCookie
                     A void * pointing to memory set up by the caller. Required by some formats
                     in order to decompress the input data.
@@ -232,13 +229,13 @@
 //=============================================================================
 
 /*!
-    @enum       macOS AudioConverter Properties
+    @enum       Mac OS X AudioConverter Properties
 
     @constant   kAudioConverterPropertyDithering
 					A UInt32. Set to a value from the enum of dithering algorithms below. 
-					Zero means no dithering and is the default. (macOS only.)
+					Zero means no dithering and is the default. (Mac OS X only.)
     @constant   kAudioConverterPropertyDitherBitDepth
-					A UInt32. Dither is applied at this bit depth.  (macOS only.)
+					A UInt32. Dither is applied at this bit depth.  (Mac OS X only.)
 
 */
 CF_ENUM(AudioConverterPropertyID)
@@ -267,16 +264,11 @@
 
     @abstract   Constants to be used with kAudioConverterSampleRateConverterQuality.
 
-    @constant   kAudioConverterQuality_Max
-    				maximum quality
-    @constant   kAudioConverterQuality_High
-    				high quality
-    @constant   kAudioConverterQuality_Medium
-    				medium quality
-    @constant   kAudioConverterQuality_Low
-    				low quality
-    @constant   kAudioConverterQuality_Min
-    				minimum quality
+    @constant   kAudioConverterQuality_Max          maximum quality
+    @constant   kAudioConverterQuality_High         high quality
+    @constant   kAudioConverterQuality_Medium       medium quality
+    @constant   kAudioConverterQuality_Low          low quality
+    @constant   kAudioConverterQuality_Min          minimum quality
 */
 CF_ENUM(UInt32)
 {
@@ -346,38 +338,6 @@
     @struct     AudioConverterPrimeInfo
     @abstract   Specifies priming information.
     
-	When using AudioConverterFillComplexBuffer() (either a single call or a series of calls), some
-	conversions, particularly involving sample-rate conversion, ideally require a certain
-	number of input frames previous to the normal start input frame and beyond the end of
-	the last expected input frame in order to yield high-quality results.
-	
-	These are expressed in the leadingFrames and trailingFrames members of the structure.
-	
-	The very first call to AudioConverterFillComplexBuffer(), or first call after
-	AudioConverterReset(), will request additional input frames beyond those normally
-	expected in the input proc callback to fulfill this first AudioConverterFillComplexBuffer()
-	request. The number of additional frames requested, depending on the prime method, will
-	be approximately:
-
-	Prime method                  | Additional frames
-	------------------------------|----------------------
-	kConverterPrimeMethod_Pre     | leadingFrames + trailingFrames
-	kConverterPrimeMethod_Normal  | trailingFrames
-	kConverterPrimeMethod_None    | 0
-
-	Thus, in effect, the first input proc callback(s) may provide not only the leading
-	frames, but also may "read ahead" by an additional number of trailing frames depending
-	on the prime method.
-
-	kConverterPrimeMethod_None is useful in a real-time application processing live input,
-	in which case trailingFrames (relative to input sample rate) of through latency will be
-	seen at the beginning of the output of the AudioConverter.  In other real-time
-	applications such as DAW systems, it may be possible to provide these initial extra
-	audio frames since they are stored on disk or in memory somewhere and
-	kConverterPrimeMethod_Pre may be preferable.  The default method is
-	kConverterPrimeMethod_Normal, which requires no pre-seeking of the input stream and
-	generates no latency at the output.
-
     @var        leadingFrames
         Specifies the number of leading (previous) input frames, relative to the normal/desired
         start input frame, required by the converter to perform a high quality conversion. If
@@ -395,6 +355,39 @@
         kConverterPrimeMethod_None. If no more frames of input are available in the input stream
         (because, for example, the desired end frame is at the end of an audio file), then zero
         (silent) trailing frames will be synthesized for the client.
+            
+    @discussion
+        When using AudioConverterFillComplexBuffer() (either a single call or a series of calls), some
+        conversions, particularly involving sample-rate conversion, ideally require a certain
+        number of input frames previous to the normal start input frame and beyond the end of
+        the last expected input frame in order to yield high-quality results.
+        
+        These are expressed in the leadingFrames and trailingFrames members of the structure.
+        
+        The very first call to AudioConverterFillComplexBuffer(), or first call after
+        AudioConverterReset(), will request additional input frames beyond those normally
+        expected in the input proc callback to fulfill this first AudioConverterFillComplexBuffer()
+        request. The number of additional frames requested, depending on the prime method, will
+        be approximately:
+
+        <pre>
+            kConverterPrimeMethod_Pre       leadingFrames + trailingFrames
+            kConverterPrimeMethod_Normal    trailingFrames
+            kConverterPrimeMethod_None      0
+        </pre>
+
+        Thus, in effect, the first input proc callback(s) may provide not only the leading
+        frames, but also may "read ahead" by an additional number of trailing frames depending
+        on the prime method.
+
+        kConverterPrimeMethod_None is useful in a real-time application processing live input,
+        in which case trailingFrames (relative to input sample rate) of through latency will be
+        seen at the beginning of the output of the AudioConverter.  In other real-time
+        applications such as DAW systems, it may be possible to provide these initial extra
+        audio frames since they are stored on disk or in memory somewhere and
+        kConverterPrimeMethod_Pre may be preferable.  The default method is
+        kConverterPrimeMethod_Normal, which requires no pre-seeking of the input stream and
+        generates no latency at the output.
 */
 struct AudioConverterPrimeInfo {
     UInt32      leadingFrames;
@@ -406,9 +399,6 @@
 //  Errors
 //=============================================================================
 
-/*!
-	@enum AudioConverter errors
-*/
 CF_ENUM(OSStatus)
 {
     kAudioConverterErr_FormatNotSupported       = 'fmt?',
@@ -464,30 +454,31 @@
                     On successful return, points to a new AudioConverter instance.
     @result     An OSStatus result code.
     
-	For a pair of linear PCM formats, the following conversions
-	are supported:
-	
-	<ul>
-	<li>addition and removal of channels, when the stream descriptions'
-	mChannelsPerFrame does not match. Channels may also be reordered and removed
-	using the kAudioConverterChannelMap property.</li>
-	<li>sample rate conversion</li>
-	<li>interleaving/deinterleaving, when the stream descriptions' (mFormatFlags &
-	kAudioFormatFlagIsNonInterleaved) does not match.</li>
-	<li>conversion between any pair of the following formats:</li>
-		<ul>
-		<li>8 bit integer, signed or unsigned</li>
-		<li>16, 24, or 32-bit integer, big- or little-endian. Other integral
-		bit depths, if high-aligned and non-packed, are also supported</li>
-		<li>32 and 64-bit float, big- or little-endian.</li>
-		</ul>
-	</ul>
-	
-	Also, encoding and decoding between linear PCM and compressed formats is
-	supported. Functions in AudioToolbox/AudioFormat.h return information about the
-	supported formats. When using a codec, you can use any supported PCM format (as
-	above); the converter will perform any necessary additional conversion between
-	your PCM format and the one created or consumed by the codec.
+    @discussion
+                For a pair of linear PCM formats, the following conversions
+                are supported:
+                
+                <ul>
+                <li>addition and removal of channels, when the stream descriptions'
+                mChannelsPerFrame does not match. Channels may also be reordered and removed
+                using the kAudioConverterChannelMap property.</li>
+                <li>sample rate conversion</li>
+                <li>interleaving/deinterleaving, when the stream descriptions' (mFormatFlags &
+                kAudioFormatFlagIsNonInterleaved) does not match.</li>
+                <li>conversion between any pair of the following formats:</li>
+                    <ul>
+                    <li>8 bit integer, signed or unsigned</li>
+                    <li>16, 24, or 32-bit integer, big- or little-endian. Other integral
+                    bit depths, if high-aligned and non-packed, are also supported</li>
+                    <li>32 and 64-bit float, big- or little-endian.</li>
+                    </ul>
+                </ul>
+                
+                Also, encoding and decoding between linear PCM and compressed formats is
+                supported. Functions in AudioToolbox/AudioFormat.h return information about the
+                supported formats. When using a codec, you can use any supported PCM format (as
+                above); the converter will perform any necessary additional conversion between
+                your PCM format and the one created or consumed by the codec.
 */
 extern OSStatus
 AudioConverterNew(      const AudioStreamBasicDescription * inSourceFormat,
@@ -512,8 +503,9 @@
                     On successful return, points to a new AudioConverter instance.
     @result     An OSStatus result code.
     
-	This function is identical to AudioConverterNew(), except that the client may
-	explicitly choose which codec to instantiate if there is more than one choice.
+    @discussion
+                This function is identical to AudioConverterNew(), except that the client may
+                explicitly choose which codec to instantiate if there is more than one choice.
 */
 extern OSStatus
 AudioConverterNewSpecific(  const AudioStreamBasicDescription * inSourceFormat,
@@ -544,9 +536,10 @@
                     The AudioConverter to reset.
     @result     An OSStatus result code.
     
-	Should be called whenever there is a discontinuity in the source audio stream
-	being provided to the converter. This will flush any internal buffers in the
-	converter.
+    @discussion
+                Should be called whenever there is a discontinuity in the source audio stream
+                being provided to the converter. This will flush any internal buffers in the
+                converter.
 */
 
 extern OSStatus
@@ -635,12 +628,12 @@
     @result
                 Produces a buffer of output data from an AudioConverter, using the supplied
                 input buffer.
-
-	WARNING: this function will fail for any conversion where there is a
-	variable relationship between the input and output data buffer sizes. This
-	includes sample rate conversions and most compressed formats. In these cases,
-	use AudioConverterFillComplexBuffer. Generally this function is only appropriate for
-	PCM-to-PCM conversions where there is no sample rate conversion.
+    @discussion
+                <b>WARNING:</b> this function will fail for any conversion where there is a
+                variable relationship between the input and output data buffer sizes. This
+                includes sample rate conversions and most compressed formats. In these cases,
+                use AudioConverterFillComplexBuffer. Generally this function is only appropriate for
+                PCM-to-PCM conversions where there is no sample rate conversion.
 */
 extern OSStatus
 AudioConverterConvertBuffer(    AudioConverterRef               inAudioConverter,
@@ -671,22 +664,23 @@
                     The inInputDataProcUserData parameter passed to AudioConverterFillComplexBuffer().
     @result     An OSStatus result code.
     
-	This callback function supplies input to AudioConverterFillComplexBuffer.
-	
-	The AudioConverter requests a minimum number of packets (*ioNumberDataPackets).
-	The callback may return one or more packets. If this is less than the minimum,
-	the callback will simply be called again in the near future.
-
-	The callback manipulates the members of ioData to point to one or more buffers
-	of audio data (multiple buffers are used with non-interleaved PCM data). The
-	callback is responsible for not freeing or altering this buffer until it is
-	called again.
-
-	If the callback returns an error, it must return zero packets of data.
-	AudioConverterFillComplexBuffer will stop producing output and return whatever
-	output has already been produced to its caller, along with the error code. This
-	mechanism can be used when an input proc has temporarily run out of data, but
-	has not yet reached end of stream.
+    @discussion
+                This callback function supplies input to AudioConverterFillComplexBuffer.
+                
+                The AudioConverter requests a minimum number of packets (*ioNumberDataPackets).
+                The callback may return one or more packets. If this is less than the minimum,
+                the callback will simply be called again in the near future.
+
+                The callback manipulates the members of ioData to point to one or more buffers
+                of audio data (multiple buffers are used with non-interleaved PCM data). The
+                callback is responsible for not freeing or altering this buffer until it is
+                called again.
+
+                If the callback returns an error, it must return zero packets of data.
+                AudioConverterFillComplexBuffer will stop producing output and return whatever
+                output has already been produced to its caller, along with the error code. This
+                mechanism can be used when an input proc has temporarily run out of data, but
+                has not yet reached end of stream.
 */
 typedef OSStatus
 (*AudioConverterComplexInputDataProc)(  AudioConverterRef               inAudioConverter,
@@ -721,8 +715,9 @@
                     uses packet descriptions).
     @result     An OSStatus result code.
 
-	Produces a buffer list of output data from an AudioConverter. The supplied input
-	callback function is called whenever necessary.
+    @discussion
+                Produces a buffer list of output data from an AudioConverter. The supplied input
+                callback function is called whenever necessary.
 */
 extern OSStatus
 AudioConverterFillComplexBuffer(    AudioConverterRef                   inAudioConverter,
@@ -748,12 +743,12 @@
     @param      outOutputData
                     The converted output data is written to this buffer list.
     @result     An OSStatus result code.
-
-	@warning	This function will fail for any conversion where there is a
-	variable relationship between the input and output data buffer sizes. This
-	includes sample rate conversions and most compressed formats. In these cases,
-	use AudioConverterFillComplexBuffer. Generally this function is only appropriate for
-	PCM-to-PCM conversions where there is no sample rate conversion.
+    @discussion
+                <b>WARNING:</b> this function will fail for any conversion where there is a
+                variable relationship between the input and output data buffer sizes. This
+                includes sample rate conversions and most compressed formats. In these cases,
+                use AudioConverterFillComplexBuffer. Generally this function is only appropriate for
+                PCM-to-PCM conversions where there is no sample rate conversion.
 */
 extern OSStatus
 AudioConverterConvertComplexBuffer( AudioConverterRef               inAudioConverter,
@@ -824,22 +819,24 @@
                     The inInputDataProcUserData parameter passed to AudioConverterFillBuffer().
     @result     An OSStatus result code.
     
-	This callback function supplies input to AudioConverterFillBuffer.
-	
-	The AudioConverter requests a minimum amount of data (*ioDataSize). The callback
-	may return any amount of data. If it is less than than the minimum, the callback
-	will simply be called again in the near future.
-
-	The callback supplies a pointer to a buffer of audio data. The callback is
-	responsible for not freeing or altering this buffer until it is called again.
-	
-	If the callback returns an error, it must return zero bytes of data.
-	AudioConverterFillBuffer will stop producing output and return whatever output
-	has already been produced to its caller, along with the error code. This
-	mechanism can be used when an input proc has temporarily run out of data, but
-	has not yet reached end of stream.
-
-	@deprecated This API is now deprecated,  use AudioConverterFillComplexBuffer instead.
+    @discussion
+                <b>NOTE:</b> This API is now deprecated, 
+                use AudioConverterFillComplexBuffer instead.
+
+                This callback function supplies input to AudioConverterFillBuffer.
+                
+                The AudioConverter requests a minimum amount of data (*ioDataSize). The callback
+                may return any amount of data. If it is less than than the minimum, the callback
+                will simply be called again in the near future.
+
+                The callback supplies a pointer to a buffer of audio data. The callback is
+                responsible for not freeing or altering this buffer until it is called again.
+                
+                If the callback returns an error, it must return zero bytes of data.
+                AudioConverterFillBuffer will stop producing output and return whatever output
+                has already been produced to its caller, along with the error code. This
+                mechanism can be used when an input proc has temporarily run out of data, but
+                has not yet reached end of stream.
 */
 typedef OSStatus
 (*AudioConverterInputDataProc)( AudioConverterRef           inAudioConverter,
@@ -865,10 +862,12 @@
                     The buffer into which the converted data is written.
     @result     An OSStatus result code.
     
-	Produces a buffer of output data from an AudioConverter. The supplied input
-	callback function is called whenever necessary.             
+    @discussion
+                <b>NOTE:</b> This API is now deprecated, 
+                use AudioConverterFillComplexBuffer instead.
 
-	@deprecated This API is now deprecated,  use AudioConverterFillComplexBuffer instead.
+                Produces a buffer of output data from an AudioConverter. The supplied input
+                callback function is called whenever necessary.             
 */
 #if !TARGET_OS_IPHONE
 extern OSStatus
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AudioFile.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AudioFile.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AudioFile.h	2020-08-21 12:58:12.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AudioFile.h	2020-08-10 13:39:33.000000000 -0400
@@ -1,4 +1,4 @@
-#if (defined(__USE_PUBLIC_HEADERS__) && __USE_PUBLIC_HEADERS__) || (defined(USE_AUDIOTOOLBOX_PUBLIC_HEADERS) && USE_AUDIOTOOLBOX_PUBLIC_HEADERS) || !__has_include(<AudioToolboxCore/AudioFile.h>)
+#if (defined(USE_AUDIOTOOLBOX_PUBLIC_HEADERS) && USE_AUDIOTOOLBOX_PUBLIC_HEADERS) || !__has_include(<AudioToolboxCore/AudioFile.h>)
 /*!
 	@file		AudioFile.h
 	@framework	AudioToolbox.framework
@@ -31,7 +31,7 @@
 typedef UInt32 AudioFileTypeID;
 
 /*!
-    Audio File Types
+    @enum Audio File Types
     @abstract   Constants for the built-in audio file types.
     @discussion These constants are used to indicate the type of file to be written, or as a hint to
 					what type of file to expect from data provided.
@@ -43,10 +43,6 @@
 					Microsoft WAVE
     @constant   kAudioFileRF64Type
                     File Format specified in EBU Tech 3306
-    @constant   kAudioFileBW64Type
-                    File Format specified in ITU-R BS.2088
-    @constant   kAudioFileWave64Type
-                    Sony Pictures Digital Wave 64
     @constant   kAudioFileSoundDesigner2Type
 					Sound Designer II
     @constant   kAudioFileNextType
@@ -80,8 +76,6 @@
         kAudioFileAIFCType				= 'AIFC',
         kAudioFileWAVEType				= 'WAVE',
         kAudioFileRF64Type              = 'RF64',
-        kAudioFileBW64Type              = 'BW64',
-        kAudioFileWave64Type            = 'W64f',
         kAudioFileSoundDesigner2Type	= 'Sd2f',
         kAudioFileNextType				= 'NeXT',
         kAudioFileMP3Type				= 'MPG3',	// mpeg layer 3
@@ -101,7 +95,7 @@
 };
 
 /*!
-    AudioFile error codes
+    @enum AudioFile error codes
     @abstract   These are the error codes returned from the AudioFile API.
     @constant   kAudioFileUnspecifiedError 
 		An unspecified error has occurred.
@@ -202,7 +196,7 @@
 typedef UInt32			AudioFilePropertyID;
 
 /*!
-    enum		AudioFileLoopDirection
+    @enum		AudioFileLoopDirection
     @abstract   These constants describe the playback direction of a looped segment of a file.
     @constant   kAudioFileLoopDirection_NoLooping
 					The segment is not looped.
@@ -246,10 +240,9 @@
 
 
 /*!
-    enum		AudioFileMarkerType
+    @enum		AudioFileMarkerType
     @abstract   constants for types of markers within a file. Used in the mType field of AudioFileMarker.
-    @constant   kAudioFileMarkerType_Generic
-    				A generic marker. See CAFFile.h for marker types specific to CAF files.
+    @constant   kAudioFileMarkerType_Generic		A generic marker. See CAFFile.h for marker types specific to CAF files.
 */
 CF_ENUM(UInt32) {
 	kAudioFileMarkerType_Generic			= 0,
@@ -1132,11 +1125,8 @@
 					Returns the bit rate for the audio data as a UInt32. For some formats this will be approximate.
 	@constant	kAudioFilePropertyID3Tag
 					A void * pointing to memory set up by the caller to contain a fully formatted ID3 tag (get/set v2.2, v2.3, or v2.4, v1 get only).
-					The ID3 tag is not manipulated in any way either for read or write.
+					The ID3 tag is not manipulated in anyway either for read or write. 
 					When setting, this property must be called before calling AudioFileWritePackets.
-	@constant	kAudioFilePropertyID3TagOffset
-					Returns the offset of a leading ID3v2 tag, if present, and otherwise the offset of a trailing ID3v1 tag, if present, as an SInt64. (get property only)
-					Note that for some file formats the offset of a leading ID3v2 tag when present may not be 0.
 	@constant	kAudioFilePropertySourceBitDepth
 					For encoded data this property returns the bit depth of the source as an SInt32, if known.
 					The bit depth is expressed as a negative number if the source was floating point, e.g. -32 for float, -64 for double.
@@ -1183,7 +1173,6 @@
 	kAudioFilePropertyEstimatedDuration		=	'edur',
 	kAudioFilePropertyBitRate				=	'brat',
 	kAudioFilePropertyID3Tag				=	'id3t',
-	kAudioFilePropertyID3TagOffset			=	'id3o',
 	kAudioFilePropertySourceBitDepth		=	'sbtd',
 	kAudioFilePropertyAlbumArtwork			=	'aart',
     kAudioFilePropertyAudioTrackCount       =   'atct',
@@ -1427,7 +1416,7 @@
     @param outNewFileRef	if successful, the FSRef of the newly created file.
     @param outAudioFile		if successful, an AudioFileID that can be used for subsequent AudioFile calls.
     @result					returns noErr if successful.
-	@deprecated				in macOS 10.6, see AudioFileCreateWithURL
+	@deprecated				in Mac OS X 10.6, see AudioFileCreateWithURL
 */
 extern OSStatus	
 AudioFileCreate (	const struct FSRef					*inParentRef, 
@@ -1451,7 +1440,7 @@
     @param outAudioFile		upon success, an AudioFileID that can be used for subsequent
 							AudioFile calls.
     @result					returns noErr if successful.
-	@deprecated				in macOS 10.6, see AudioFileCreateWithURL
+	@deprecated				in Mac OS X 10.6, see AudioFileCreateWithURL
 */
 extern OSStatus	
 AudioFileInitialize (	const struct FSRef					*inFileRef,
@@ -1473,7 +1462,7 @@
     @param outAudioFile		upon success, an AudioFileID that can be used for subsequent
 							AudioFile calls.
     @result					returns noErr if successful.
-	@deprecated				in macOS 10.6, see AudioFileOpenURL
+	@deprecated				in Mac OS X 10.6, see AudioFileOpenURL
 */
 extern OSStatus	
 AudioFileOpen (	const struct FSRef		*inFileRef,
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AudioFileComponent.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AudioFileComponent.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AudioFileComponent.h	2020-08-13 13:16:38.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AudioFileComponent.h	2020-08-10 13:39:33.000000000 -0400
@@ -1,4 +1,4 @@
-#if (defined(__USE_PUBLIC_HEADERS__) && __USE_PUBLIC_HEADERS__) || (defined(USE_AUDIOTOOLBOX_PUBLIC_HEADERS) && USE_AUDIOTOOLBOX_PUBLIC_HEADERS) || !__has_include(<AudioToolboxCore/AudioFileComponent.h>)
+#if (defined(USE_AUDIOTOOLBOX_PUBLIC_HEADERS) && USE_AUDIOTOOLBOX_PUBLIC_HEADERS) || !__has_include(<AudioToolboxCore/AudioFileComponent.h>)
 /*!
 	@file		AudioFileComponent.h
 	@framework	AudioToolbox.framework
@@ -25,6 +25,9 @@
 //	Includes
 //==================================================================================================
 
+#include <Availability.h>
+#include <TargetConditionals.h>
+
 #include <AudioToolbox/AudioComponent.h>
 #include <AudioToolbox/AudioFile.h>
 
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AudioFileStream.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AudioFileStream.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AudioFileStream.h	2020-08-21 12:56:01.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AudioFileStream.h	2020-08-10 13:39:32.000000000 -0400
@@ -1,4 +1,4 @@
-#if (defined(__USE_PUBLIC_HEADERS__) && __USE_PUBLIC_HEADERS__) || (defined(USE_AUDIOTOOLBOX_PUBLIC_HEADERS) && USE_AUDIOTOOLBOX_PUBLIC_HEADERS) || !__has_include(<AudioToolboxCore/AudioFileStream.h>)
+#if (defined(USE_AUDIOTOOLBOX_PUBLIC_HEADERS) && USE_AUDIOTOOLBOX_PUBLIC_HEADERS) || !__has_include(<AudioToolboxCore/AudioFileStream.h>)
 /*!
 	@file		AudioFileStream.h
 	@framework	AudioToolbox.framework
@@ -33,6 +33,8 @@
 //	Includes
 //=============================================================================
 
+#include <Availability.h>
+#include <CoreAudioTypes/CoreAudioTypes.h>
 #include <AudioToolbox/AudioFile.h>
 
 CF_ASSUME_NONNULL_BEGIN
@@ -97,11 +99,11 @@
 											AudioFileStreamPropertyFlags *	ioFlags);
 
 typedef void (*AudioFileStream_PacketsProc)(
-											void *										inClientData,
-											UInt32										inNumberBytes,
-											UInt32										inNumberPackets,
-											const void *								inInputData,
-											AudioStreamPacketDescription * __nullable	inPacketDescriptions);
+											void *							inClientData,
+											UInt32							inNumberBytes,
+											UInt32							inNumberPackets,
+											const void *					inInputData,
+											AudioStreamPacketDescription	*inPacketDescriptions);
 
 //=============================================================================
 //	AudioFileStream error codes
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AudioFormat.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AudioFormat.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AudioFormat.h	2020-08-13 13:16:37.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AudioFormat.h	2020-08-10 13:39:32.000000000 -0400
@@ -1,4 +1,4 @@
-#if (defined(__USE_PUBLIC_HEADERS__) && __USE_PUBLIC_HEADERS__) || (defined(USE_AUDIOTOOLBOX_PUBLIC_HEADERS) && USE_AUDIOTOOLBOX_PUBLIC_HEADERS) || !__has_include(<AudioToolboxCore/AudioFormat.h>)
+#if (defined(USE_AUDIOTOOLBOX_PUBLIC_HEADERS) && USE_AUDIOTOOLBOX_PUBLIC_HEADERS) || !__has_include(<AudioToolboxCore/AudioFormat.h>)
 /*!
 	@file		AudioFormat.h
 	@framework	AudioToolbox.framework
@@ -35,7 +35,7 @@
 typedef UInt32	AudioFormatPropertyID;
 
 /*!
-    @enum		AudioPanningMode
+    @enum		PanningMode
     @abstract   Different panning algorithms.
     @constant   kPanningMode_SoundField
 					Sound field panning algorithm
@@ -210,14 +210,11 @@
 					and mChannelsPerFrame fields set.
 					The property value is an array of AudioChannelLayoutTags for the format and number of
 					channels specified. If mChannelsPerFrame is zero, then all layouts supported by
-					the format are returned.
+					the format are returned.	
     @constant   kAudioFormatProperty_AvailableEncodeNumberChannels
 					The specifier is an AudioStreamBasicDescription with at least the mFormatID field set.
 					The property value is an array of UInt32 indicating the number of channels that can be encoded.
 					A value of 0xFFFFFFFF indicates that any number of channels may be encoded. 
-    @constant   kAudioFormatProperty_AvailableDecodeNumberChannels
-					The specifier is an AudioStreamBasicDescription with at least the mFormatID field set.
-					The property value is an array of UInt32 indicating the number of channels that can be decoded.
     @constant   kAudioFormatProperty_FormatName
 					Returns a name for a given format. The specifier is an
 					AudioStreamBasicDescription describing the format to ask about.
@@ -391,7 +388,6 @@
 	kAudioFormatProperty_AvailableEncodeSampleRates		= 'aesr',
 	kAudioFormatProperty_AvailableEncodeChannelLayoutTags = 'aecl',
 	kAudioFormatProperty_AvailableEncodeNumberChannels		= 'avnc',
-	kAudioFormatProperty_AvailableDecodeNumberChannels		= 'adnc',
 	kAudioFormatProperty_ASBDFromMPEGPacket				= 'admp',
 
 
@@ -435,7 +431,7 @@
 	@enum           AudioCodecComponentType
  
 	@discussion     Collection of audio codec component types.
-					(On macOS these declarations are in AudioToolbox/AudioCodec.h).
+					(On Mac OS X these declarations are in AudioToolbox/AudioCodec.h).
  
 	@constant		kAudioDecoderComponentType
 					A codec that translates data in some other format into linear PCM.
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AudioOutputUnit.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AudioOutputUnit.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AudioOutputUnit.h	2020-08-13 13:16:37.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AudioOutputUnit.h	2020-08-10 13:39:33.000000000 -0400
@@ -1,4 +1,4 @@
-#if (defined(__USE_PUBLIC_HEADERS__) && __USE_PUBLIC_HEADERS__) || (defined(USE_AUDIOTOOLBOX_PUBLIC_HEADERS) && USE_AUDIOTOOLBOX_PUBLIC_HEADERS) || !__has_include(<AudioToolboxCore/AudioOutputUnit.h>)
+#if (defined(USE_AUDIOTOOLBOX_PUBLIC_HEADERS) && USE_AUDIOTOOLBOX_PUBLIC_HEADERS) || !__has_include(<AudioToolboxCore/AudioOutputUnit.h>)
 /*!
 	@file		AudioOutputUnit.h
  	@framework	AudioToolbox.framework
@@ -9,6 +9,7 @@
 #ifndef AudioUnit_AudioOutputUnit_h
 #define AudioUnit_AudioOutputUnit_h
 
+#include <Availability.h>
 #include <AudioToolbox/AUComponent.h>
 
 CF_ASSUME_NONNULL_BEGIN
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AudioQueue.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AudioQueue.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AudioQueue.h	2020-08-21 12:58:11.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AudioQueue.h	2020-08-10 13:39:32.000000000 -0400
@@ -4,13 +4,15 @@
 	@copyright	(c) 2006-2015 by Apple, Inc., all rights reserved.
     @abstract   API's to record and play audio buffers.
 
-	Audio queues are software objects you use for recording or playing audio. Audio
+    @discussion
+    
+	Audio queues are software objects you use for recording or playing audio in Mac OS X. Audio
 	queues perform the following tasks:
 
-	- Connect to audio hardware
-	- Manage audio data buffers
-	- Employ codecs, as necessary, for compressed audio formats
-	- Mediate playback or recording
+		- Connect to audio hardware
+		- Manage audio data buffers
+		- Employ codecs, as necessary, for compressed audio formats
+		- Mediate playback or recording
 
 	Audio queues can record and play audio in linear PCM, in compressed formats (such as Apple
 	Lossless, AAC, and MP3), and in other formats for which users have installed codecs. The API set
@@ -62,29 +64,29 @@
 typedef UInt32      AudioQueueParameterID;
 
 /*!
-    @typedef    AudioQueueParameterValue
+    @typedef    AudioQueueParameterID
     @abstract   A value for an audio queue parameter.
 */
 typedef Float32     AudioQueueParameterValue;
 
 /*!
     @typedef    AudioQueueRef
-    @abstract   An opaque data type that represents an audio queue.
+    @abstract   Defines an opaque data type that represents an audio queue.
 */
 typedef struct OpaqueAudioQueue *   AudioQueueRef;
 
 /*!
     @typedef    AudioQueueTimelineRef
-    @abstract   An opaque data type that represents an audio queue timeline.
-
-	You can use this object to observe any overloads in the audio device associated with the
-	audio queue. A timeline object receives notifications of discontinuities in the audio
-	hardware's sample timeline--for instance, a period of silence when sound was expected.
-	Causes of discontinuities include changes in the device state or processing overloads.
-	See Technical Q & A: QA 1467 for a discussion of Core Audio overload warnings. These
-	warnings indicate you are taking too long to process audio data and the system has cut
-	you off. You query a timeline object by passing it as a parameter to
-	AudioQueueGetCurrentTime, which means a discontinuity has occurred.
+    @abstract   Defines an opaque data type that represents an audio queue timeline.
+    @discussion
+        You can use this object to observe any overloads in the audio device associated with the
+        audio queue. A timeline object receives notifications of discontinuities in the audio
+        hardware's sample timeline--for instance, a period of silence when sound was expected.
+        Causes of discontinuities include changes in the device state or processing overloads.
+        See Technical Q & A: QA 1467 for a discussion of Core Audio overload warnings. These
+        warnings indicate you are taking too long to process audio data and the system has cut
+        you off. You query a timeline object by passing it as a parameter to
+        AudioQueueGetCurrentTime, which means a discontinuity has occurred.
 */
 typedef struct OpaqueAudioQueueTimeline *   AudioQueueTimelineRef;
 
@@ -96,69 +98,58 @@
     @enum Result Codes
     @abstract   The OSStatus result codes returned by Audio Queue functions.
 
-    @constant   kAudioQueueErr_InvalidBuffer
-    				The specified buffer does not belong to the audio queue.
-    @constant   kAudioQueueErr_BufferEmpty
-    				The buffer is empty (that is, the mAudioDataByteSize field = 0).
-    @constant   kAudioQueueErr_DisposalPending
-    				The function cannot act on the audio queue because it is being asynchronously
-    				disposed of.
-    @constant   kAudioQueueErr_InvalidProperty
-    				The specified property ID is invalid.
-    @constant   kAudioQueueErr_InvalidPropertySize
-    				The size of the specified property is invalid.
-    @constant   kAudioQueueErr_InvalidParameter
-    				The specified parameter ID is invalid.
-    @constant   kAudioQueueErr_CannotStart
-    				The audio queue has encountered a problem and cannot start.
-    @constant   kAudioQueueErr_InvalidDevice
-    				The device assigned to the queue could not be located, or is not properly
-    				configured.
-    @constant   kAudioQueueErr_BufferInQueue
-    				The buffer cannot be disposed of when it is enqueued.
-    @constant   kAudioQueueErr_InvalidRunState
-    				The queue is running but the function can only operate on the queue when it is
-    				stopped, or vice versa.
-    @constant   kAudioQueueErr_InvalidQueueType
-    				The queue is an input queue but the function can only operate on an output
-    				queue, or vice versa.
-    @constant   kAudioQueueErr_Permissions
-    				You do not have the required permissions to call the function
-    @constant   kAudioQueueErr_InvalidPropertyValue
-    				The specified property value is invalid.
-    @constant   kAudioQueueErr_PrimeTimedOut
-    				During Prime, the queue's AudioConverter failed to convert the requested number
-    				of sample frames.
-    @constant   kAudioQueueErr_CodecNotFound
-    				The required audio codec was not found.
-    @constant   kAudioQueueErr_InvalidCodecAccess
-    				Access to the required codec is not permitted (possibly due to incompatible
-    				AudioSession settings on iOS).
-    @constant   kAudioQueueErr_QueueInvalidated
-    				On iOS, the audio server has exited, causing this audio queue to have become
-    				invalid.
-    @constant   kAudioQueueErr_TooManyTaps
-    				There can only be one processing tap per audio queue.
-    @constant   kAudioQueueErr_InvalidTapContext
-    				GetTapSourceAudio can only be called from the tap's callback.
-    @constant   kAudioQueueErr_InvalidTapType
-    				GetTapQueueTime can only be called on an output queue's tap.
-    @constant   kAudioQueueErr_RecordUnderrun
-    				During recording, data was lost because there was no enqueued buffer into which
-    				to store it.
-    @constant   kAudioQueueErr_BufferEnqueuedTwice
-    				A buffer was enqueued twice on an input queue (before being returned as a result
-    				of being filled or from Reset).
-    @constant   kAudioQueueErr_CannotStartYet
-    				Starting the audio queue failed because an internal reconfiguration (typically
-    				initiated by a hardware stream format or sample rate change) was in progress.
-    				Sleeping briefly and retrying is recommended.
-    @constant   kAudioQueueErr_EnqueueDuringReset
-    				During Reset, Stop, or Dispose, it is not permitted to enqueue buffers.
-    @constant   kAudioQueueErr_InvalidOfflineMode
-    				The operation requires the queue to be in offline mode but it isn't, or vice
-    				versa. (Offline mode is entered and exited via
-    				AudioQueueSetOfflineRenderFormat).
+    @constant   kAudioQueueErr_InvalidBuffer        The specified buffer does not belong to the
+                                                    audio queue.
+    @constant   kAudioQueueErr_BufferEmpty          The buffer is empty (that is, the
+                                                    mAudioDataByteSize field = 0).
+    @constant   kAudioQueueErr_DisposalPending      The function cannot act on the audio queue
+                                                    because it is being asynchronously disposed of.
+    @constant   kAudioQueueErr_InvalidProperty      The specified property ID is invalid.
+    @constant   kAudioQueueErr_InvalidPropertySize  The size of the specified property is invalid.
+    @constant   kAudioQueueErr_InvalidParameter     The specified parameter ID is invalid.
+    @constant   kAudioQueueErr_CannotStart          The audio queue has encountered a problem and
+                                                    cannot start.
+    @constant   kAudioQueueErr_InvalidDevice        The device assigned to the queue could not
+                                                    be located, or is not properly configured.
+    @constant   kAudioQueueErr_BufferInQueue        The buffer cannot be disposed of when it is
+                                                    enqueued.
+    @constant   kAudioQueueErr_InvalidRunState      The queue is running but the function can
+                                                    only operate on the queue when it is stopped,
+                                                    or vice versa.
+    @constant   kAudioQueueErr_InvalidQueueType     The queue is an input queue but the function can
+                                                    only operate on an output queue, or vice versa.
+    @constant   kAudioQueueErr_Permissions          You do not have the required permissions to call 
+                                                    the function
+    @constant   kAudioQueueErr_InvalidPropertyValue The specified property value is invalid.
+    @constant   kAudioQueueErr_PrimeTimedOut        During Prime, the queue's AudioConverter failed to
+                                                    convert the requested number of sample frames.
+    @constant   kAudioQueueErr_CodecNotFound        The required audio codec was not found.
+    @constant   kAudioQueueErr_InvalidCodecAccess   Access to the required codec is not permitted
+                                                    (possibly due to incompatible AudioSession
+                                                    settings on iPhoneOS).
+    @constant   kAudioQueueErr_QueueInvalidated     On iPhoneOS, the audio server has exited, causing
+                                                    this audio queue to have become invalid.
+    @constant   kAudioQueueErr_TooManyTaps          There can only be one processing tap per
+                                                    audio queue.
+    @constant   kAudioQueueErr_InvalidTapContext    GetTapSourceAudio can only be called from the
+                                                    tap's callback.
+    @constant   kAudioQueueErr_InvalidTapType       GetTapQueueTime can only be called on an output queue's
+                                                    tap.
+    @constant   kAudioQueueErr_RecordUnderrun       During recording, data was lost because there
+                                                    was no enqueued buffer into which to store it.
+    @constant   kAudioQueueErr_BufferEnqueuedTwice  A buffer was enqueued twice on an input queue
+                                                    (before being returned as a result of being filled
+                                                    or from Reset).
+    @constant   kAudioQueueErr_CannotStartYet       Starting the audio queue failed because an internal
+                                                    reconfiguration (typically initiated by a hardware
+                                                    stream format or sample rate change) was in progress.
+                                                    Sleeping briefly and retrying is recommended.
+    @constant   kAudioQueueErr_EnqueueDuringReset   During Reset, Stop, or Dispose, it is not
+                                                    permitted to enqueue buffers.
+    @constant   kAudioQueueErr_InvalidOfflineMode   The operation requires the queue to be in
+                                                    offline mode but it isn't, or vice versa.
+                                                    (Offline mode is entered and exited via
+                                                    AudioQueueSetOfflineRenderFormat).
 */
 CF_ENUM(OSStatus) {
     kAudioQueueErr_InvalidBuffer        = -66687,
@@ -192,7 +183,7 @@
 /*!
     @enum Audio Queue Property IDs
     @abstract   Constants that identify properties for audio queues.
-
+    @discussion
     @constant   kAudioQueueProperty_IsRunning
         A read-only property whose value is a UInt32 that indicates whether or not the queue is
         running. A notification is sent when the audio device starts or stops, which is not
@@ -258,7 +249,7 @@
         has been bypassed (1=bypassed, 0=not bypassed).
 */
 CF_ENUM(AudioQueuePropertyID) {
-    kAudioQueueProperty_IsRunning               = 'aqrn',       //!< value is UInt32
+    kAudioQueueProperty_IsRunning               = 'aqrn',       // value is UInt32
 
     kAudioQueueDeviceProperty_SampleRate        = 'aqsr',       // value is Float64
     kAudioQueueDeviceProperty_NumberChannels    = 'aqdc',       // value is UInt32
@@ -287,7 +278,7 @@
 
     @constant kAudioQueueTimePitchAlgorithm_Spectral
         Highest quality, most computationally expensive. Suitable for music.
-        Default algorithm on macOS.
+        Default algorithm on OS X.
     @constant kAudioQueueTimePitchAlgorithm_TimeDomain
         Modest quality, less expensive. Suitable for voice.
     @constant kAudioQueueTimePitchAlgorithm_Varispeed
@@ -383,18 +374,20 @@
 } API_AVAILABLE(ios(9.0), watchos(2.0), tvos(9.0), macos(10.15));
 
 /*!
-    @enum       AudioQueue parameter IDs
+    @enum       AudioQueueParameterID
     @abstract   Constants that identify the parameters for audio queues.
-
-	You can set a parameter in one of two ways:
-	
-	- Assign a parameter value to an audio queue to take effect immediately using
-			AudioQueueSetParameter.
-	- Schedule a parameter to take effect when a buffer is enqueued. You supply the
-			parameter when you queue a buffer, and the new value of the parameter is applied
-			when that buffer is rendered.
-	
-	AudioQueueGetParameter always returns the current value of the parameter
+    @discussion
+        You can set a parameter in one of two ways:
+        
+        <ul>
+        <li>    Assign a parameter value to an audio queue to take effect immediately using
+                AudioQueueSetParameter.</li>
+        <li>    Schedule a parameter to take effect when a buffer is enqueued. You supply the
+                parameter when you queue a buffer, and the new value of the parameter is applied
+                when that buffer is rendered.
+        </ul>
+        
+        AudioQueueGetParameter always returns the current value of the parameter
 
     @constant   kAudioQueueParam_Volume
         A value from 0.0 to 1.0 indicating the linearly scaled gain for the queue. A value of
@@ -402,11 +395,11 @@
     @constant   kAudioQueueParam_PlayRate
         A value from 0.5 to 2.0 indicating the rate at which the queue is to play. A value of
         1.0 (the default) indicates that the queue should play at its normal rate. Only
-        applicable when the time/pitch processor has been enabled and on macOS 10.6 and higher.
+        applicable when the time/pitch processor has been enabled and on Mac OS X 10.6 and higher.
     @constant   kAudioQueueParam_Pitch
         A value from -2400 to 2400 indicating the number of cents to pitch-shift the queue's
         playback. (1200 cents is one octave.) Only applicable when the time/pitch processor has 
-        been enabled with the spectral algorithm, and on macOS 10.6 and higher.
+        been enabled with the spectral algorithm, and on Mac OS X 10.6 and higher.
     @constant   kAudioQueueParam_VolumeRampTime
         A value indicating the number of seconds over which subsequent volume changes will be
         ramped. For example, to fade out from full unity gain to silence over the course of 1
@@ -426,11 +419,12 @@
 };
 
 /*!
-    @enum       AudioQueueProcessingTapFlags
+    @enum       AudioQueueProcessingTap flags
     @abstract   Flags used in conjunction with processing taps
 
-	In the flags passed to AudioQueueProcessingTapNew, either the PreEffects
-	or PostEffects flag must be set, but not both. 
+    @discussion
+        In the flags passed to AudioQueueProcessingTapNew, either the PreEffects
+        or PostEffects flag must be set, but not both. 
 
     @constant   kAudioQueueProcessingTap_PreEffects
         Signifies that the processing tap is inserted before any effects.
@@ -472,16 +466,16 @@
 /*!
     @struct     AudioQueueBuffer
     @abstract   Defines a buffer of audio data to be managed by an audio queue.
-
-	Each audio queue has an associated set of audio queue buffers. You can request that a
-	queue allocate buffers using the AudioQueueAllocateBuffer function and dispose of them
-	using the AudioQueueFreeBuffer function.
-	
-	You may also use AudioQueueAllocateBufferWithPacketDescriptions to allocate buffers
-	with space for AudioPacketDescriptions, as used in VBR formats. The 
-	mPacketDescriptionCapacity, mmPacketDescriptions, and mPacketDescriptionCount
-	fields may only be used with buffers allocated with this function.
-	
+    @discussion 
+        Each audio queue has an associated set of audio queue buffers. You can request that a
+        queue allocate buffers using the AudioQueueAllocateBuffer function and dispose of them
+        using the AudioQueueFreeBuffer function.
+        
+        You may also use AudioQueueAllocateBufferWithPacketDescriptions to allocate buffers
+        with space for AudioPacketDescriptions, as used in VBR formats. The 
+        mPacketDescriptionCapacity, mmPacketDescriptions, and mPacketDescriptionCount
+        fields may only be used with buffers allocated with this function.
+        
     @var        mAudioDataBytesCapacity
         The size of the buffer, in bytes. This size is set when the buffer is allocated and
         cannot be changed.
@@ -528,22 +522,23 @@
 /*!
     @struct     AudioQueueParameterEvent
     @abstract   Specifies a value for an audio queue parameter.
+    @discussion
+        Two ways are available to supply an audio queue with parameters:
+        
+        <ul>
+        <li>    Provide one or more parameters by calling the
+                AudioQueueEnqueueBufferWithParameters function. In this case, the parameters are
+                applied to the specified buffer when it is played.</li>
+        <li>    Assign a parameter value immediately to an audio queue by calling the
+                AudioQueueSetParameter function.</li>
+        </ul>
+        
+        Note that the AudioQueueGetParameter function always returns the actual value of the
+        parameter.
 
-	Two ways are available to supply an audio queue with parameters:
-
-	- Provide one or more parameters by calling the AudioQueueEnqueueBufferWithParameters
-	function. In this case, the parameters are applied to the specified buffer when it is
-	played.
-
-	- Assign a parameter value immediately to an audio queue by calling the
-	AudioQueueSetParameter function.
-	
-	Note that the AudioQueueGetParameter function always returns the actual value of the
-	parameter.
-
-	In macOS v10.5, audio queues have one parameter available: kAudioQueueParam_Volume,
-	which controls the queue's playback volume.
-	
+        In Mac OS X v10.5, audio queues have one parameter available: kAudioQueueParam_Volume,
+        which controls the queue's playback volume.
+        
     @var        mID
         The parameter.
     @var        mValue
@@ -580,7 +575,7 @@
     @abstract   Specifies an audio device channel to which the queue will play or from which
                 it will record.
     @var        mDeviceUID
-        On iOS, this is a port UID obtained from AVAudioSession. On macOS, this is the UID
+        On iOS, this is a port UID obtained from AVAudioSession. On OS X, this is the UID
         obtained from an AudioDeviceID.
     @var        mChannelNumber
         The 1-based index of the channel.
@@ -602,10 +597,10 @@
     @abstract   Defines a pointer to a block that is called when a playback audio
                 queue has finished taking data from a buffer.
 
-	A playback buffer callback is invoked when the audio queue has finished with the data to
-	be played and the buffer is available to your application for reuse. Your application
-	might want to immediately refill and re-enqueue the completed buffer at this time.
-
+    @discussion
+        A playback buffer callback is invoked when the audio queue has finished with the data to
+        be played and the buffer is available to your application for reuse. Your application
+        might want to immediately refill and re-enqueue the completed buffer at this time.
     @param      inAQ
         The audio queue that invoked the callback.
     @param      inBuffer
@@ -619,11 +614,11 @@
     @typedef    AudioQueueInputCallbackBlock
     @abstract   Defines a pointer to a block that is called when a recording audio
                 queue has finished filling a buffer.
-
-	You specify a recording buffer callback when calling AudioQueueNewInput. Your callback
-	is invoked each time the recording audio queue has filled a buffer with input data.
-	Typically, your callback should write the audio queue buffer's data to a file or other
-	buffer, and then re-queue the audio queue buffer to receive more data.
+    @discussion
+        You specify a recording buffer callback when calling AudioQueueNewInput. Your callback
+        is invoked each time the recording audio queue has filled a buffer with input data.
+        Typically, your callback should write the audio queue buffer's data to a file or other
+        buffer, and then re-queue the audio queue buffer to receive more data.
         
     @param      inAQ
         The audio queue that invoked the callback.
@@ -652,10 +647,10 @@
     @abstract   Defines a pointer to a callback function that is called when a playback audio
                 queue has finished taking data from a buffer.
 
-	A playback buffer callback is invoked when the audio queue has finished with the data to
-	be played and the buffer is available to your application for reuse. Your application
-	might want to immediately refill and re-enqueue the completed buffer at this time.
-
+    @discussion
+        A playback buffer callback is invoked when the audio queue has finished with the data to
+        be played and the buffer is available to your application for reuse. Your application
+        might want to immediately refill and re-enqueue the completed buffer at this time.
     @param      inUserData
         The value specified by the inUserData parameter of the AudioQueueNewOutput function.
     @param      inAQ
@@ -672,11 +667,11 @@
     @typedef    AudioQueueInputCallback
     @abstract   Defines a pointer to a callback function that is called when a recording audio
                 queue has finished filling a buffer.
-
-	You specify a recording buffer callback when calling AudioQueueNewInput. Your callback
-	is invoked each time the recording audio queue has filled a buffer with input data.
-	Typically, your callback should write the audio queue buffer's data to a file or other
-	buffer, and then re-queue the audio queue buffer to receive more data.
+    @discussion
+        You specify a recording buffer callback when calling AudioQueueNewInput. Your callback
+        is invoked each time the recording audio queue has filled a buffer with input data.
+        Typically, your callback should write the audio queue buffer's data to a file or other
+        buffer, and then re-queue the audio queue buffer to receive more data.
         
     @param      inUserData
         The value you've specified in the inUserData parameter of the AudioQueueNewInput
@@ -708,8 +703,8 @@
     @typedef    AudioQueuePropertyListenerProc
     @abstract   Defines a pointer to a callback function that is called when a specified
                 property changes value.
-
-	You assign a property listener callback when calling AudioQueueAddPropertyListener.
+    @discussion
+        You assign a property listener callback when calling AudioQueueAddPropertyListener.
         
     @param      inUserData
         A pointer to the data specified by the inUserData parameter of the
@@ -725,9 +720,10 @@
                                     AudioQueuePropertyID    inID);
 
 /*!
-	@typedef    AudioQueueProcessingTapCallback
-	@abstract   A function called when an audio queue has data to be processed by its tap
+@typedef    AudioQueueProcessingTapCallback
+@abstract   A function called when an audio queue has data to be processed by its tap
 
+@discussion
     A processing callback is invoked when the audio queue has data that can be processed by a given
     tap.
 
@@ -839,11 +835,11 @@
 /*!
     @function   AudioQueueNewOutput
     @abstract   Creates a new audio queue for playing audio data.
-
-	To create an playback audio queue, you allocate buffers, then queue buffers (using
-	AudioQueueEnqueueBuffer). The callback receives buffers and typically queues them again.
-	To schedule a buffer for playback, providing parameter and start time information, call
-	AudioQueueEnqueueBufferWithParameters.
+    @discussion
+        To create an playback audio queue, you allocate buffers, then queue buffers (using
+        AudioQueueEnqueueBuffer). The callback receives buffers and typically queues them again.
+        To schedule a buffer for playback, providing parameter and start time information, call
+        AudioQueueEnqueueBufferWithParameters.
        
     @param      inFormat
         A pointer to a structure describing the format of the audio data to be played. For
@@ -882,14 +878,14 @@
 /*!
     @function   AudioQueueNewInput
     @abstract   Creates a new audio queue for recording audio data.
-
-	Outline of how to use the queue for input:
-	
-	- create input queue
-	- allocate buffers
-	- enqueue buffers (AudioQueueEnqueueBuffer, not with parameters, no packet descriptions)
-	- the callback receives buffers and re-enqueues them
-	
+    @discussion
+        Outline of how to use the queue for input:
+        
+        - create input queue
+        - allocate buffers
+        - enqueue buffers (AudioQueueEnqueueBuffer, not with parameters, no packet descriptions)
+        - the callback receives buffers and re-enqueues them
+        
     @param      inFormat
         A pointer to a structure describing the format of the audio data to be recorded. For
         linear PCM, only interleaved formats are supported. Compressed formats are supported.
@@ -927,11 +923,11 @@
 /*!
     @function   AudioQueueNewOutputWithDispatchQueue
     @abstract   Creates a new audio queue for playing audio data.
-
-	To create an playback audio queue, you allocate buffers, then queue buffers (using
-	AudioQueueEnqueueBuffer). The callback receives buffers and typically queues them again.
-	To schedule a buffer for playback, providing parameter and start time information, call
-	AudioQueueEnqueueBufferWithParameters.
+    @discussion
+        To create an playback audio queue, you allocate buffers, then queue buffers (using
+        AudioQueueEnqueueBuffer). The callback receives buffers and typically queues them again.
+        To schedule a buffer for playback, providing parameter and start time information, call
+        AudioQueueEnqueueBufferWithParameters.
        
     @param      outAQ
         On return, this variable contains a pointer to the newly created playback audio queue
@@ -959,13 +955,13 @@
 /*!
     @function   AudioQueueNewInputWithDispatchQueue
     @abstract   Creates a new audio queue for recording audio data.
-
-	Outline of how to use the queue for input:
-	
-	- create input queue
-	- allocate buffers
-	- enqueue buffers (AudioQueueEnqueueBuffer, not with parameters, no packet descriptions)
-	- the callback receives buffers and re-enqueues them
+    @discussion
+        Outline of how to use the queue for input:
+        
+        - create input queue
+        - allocate buffers
+        - enqueue buffers (AudioQueueEnqueueBuffer, not with parameters, no packet descriptions)
+        - the callback receives buffers and re-enqueues them
         
     @param      outAQ
         On return, this variable contains a pointer to the newly created recording audio queue
@@ -994,9 +990,8 @@
 /*!
     @function   AudioQueueDispose
     @abstract   Disposes an existing audio queue.
-
-	Disposing of the audio queue also disposes of all its resources, including its buffers.
-
+    @discussion
+        Disposing of the audio queue also disposes of all its resources, including its buffers.
     @param      inAQ
         The audio queue you want to dispose of
     @param      inImmediate
@@ -1023,10 +1018,10 @@
 /*!
     @function   AudioQueueAllocateBuffer
     @abstract   Asks an audio queue to allocate a buffer.
-
-	Once allocated, the pointer to the buffer and the buffer's size are fixed and cannot be
-	changed. The mAudioDataByteSize field in the audio queue buffer structure,
-	AudioQueueBuffer, is initially set to 0.
+    @discussion
+        Once allocated, the pointer to the buffer and the buffer's size are fixed and cannot be
+        changed. The mAudioDataByteSize field in the audio queue buffer structure,
+        AudioQueueBuffer, is initially set to 0.
         
     @param      inAQ
         The audio queue you want to allocate a buffer.
@@ -1046,10 +1041,10 @@
 /*!
     @function   AudioQueueAllocateBufferWithPacketDescriptions
     @abstract   Asks an audio queue to allocate a buffer with space for packet descriptions.
-
-	Once allocated, the pointer to the buffer and the buffer's size are fixed and cannot be
-	changed. The mAudioDataByteSize field in the audio queue buffer structure,
-	AudioQueueBuffer, is initially set to 0.
+    @discussion
+        Once allocated, the pointer to the buffer and the buffer's size are fixed and cannot be
+        changed. The mAudioDataByteSize field in the audio queue buffer structure,
+        AudioQueueBuffer, is initially set to 0.
         
     @param      inAQ
         The audio queue you want to allocate a buffer.
@@ -1073,13 +1068,12 @@
 /*!
     @function   AudioQueueFreeBuffer
     @abstract   Disposes of an audio queue buffer.
-
-	This function disposes of the buffer allocated by AudioQueueAllocateBuffer. Disposing of
-	an audio queue also automatically disposes of any associated buffers and timeline
-	objects. Call this function only if you want to dispose of a particular buffer while
-	continuing to use an audio queue. You can dispose of buffers only when the associated
-	queue is stopped (that is, not processing audio data).
-
+    @discussion
+        This function disposes of the buffer allocated by AudioQueueAllocateBuffer. Disposing of
+        an audio queue also automatically disposes of any associated buffers and timeline
+        objects. Call this function only if you want to dispose of a particular buffer while
+        continuing to use an audio queue. You can dispose of buffers only when the associated
+        queue is stopped (that is, not processing audio data).
     @param      inAQ
         The queue from which the buffer was allocated.
     @param      inBuffer
@@ -1095,14 +1089,14 @@
 /*!
     @function   AudioQueueEnqueueBuffer
     @abstract   Assigns a buffer to an audio queue for recording or playback.
-
-	If the buffer was allocated with AudioQueueAllocateBufferWithPacketDescriptions,
-	the client should provide packet descriptions in the buffer's mPacketDescriptions
-	and mPacketDescriptionCount fields rather than in inPacketDescs and
-	inNumPacketDescs, which should be NULL and 0, respectively, in this case.
-	
-	For an input queue, pass 0 and NULL for inNumPacketDescs and inPacketDescs,
-	respectively. Your callback will receive packet descriptions owned by the audio queue.
+    @discussion
+        If the buffer was allocated with AudioQueueAllocateBufferWithPacketDescriptions,
+        the client should provide packet descriptions in the buffer's mPacketDescriptions
+        and mPacketDescriptionCount fields rather than in inPacketDescs and
+        inNumPacketDescs, which should be NULL and 0, respectively, in this case.
+        
+        For an input queue, pass 0 and NULL for inNumPacketDescs and inPacketDescs,
+        respectively. Your callback will receive packet descriptions owned by the audio queue.
 
     @param      inAQ
         The audio queue you are assigning the buffer to.
@@ -1128,22 +1122,21 @@
     @function   AudioQueueEnqueueBufferWithParameters
     @abstract   Assigns a buffer to an audio queue for playback, providing parameters
                 and start time information.
-
-	You can exert some control of the buffer queue by using this function. You can assign
-	audio queue settings that are in effect carried by an audio queue buffer as you enqueue
-	it. Hence, these changes only take effect when an audio queue buffer begins playing.
-	
-	This function queues a buffer for playback only, not for recording. Audio queues for
-	recording have no parameters, do not support variable-bit-rate (VBR) formats (which
-	might require trimming), and have a different way to handle timing. When queued for
-	playback, the buffer must contain the audio data to be played back. See
-	AudioQueueEnqueueBuffer for details on queuing a buffer for recording.
-
-	If the buffer was allocated with AudioQueueAllocateBufferWithPacketDescriptions,
-	the client should provide packet descriptions in the buffer's mPacketDescriptions
-	and mPacketDescriptionCount fields rather than in inPacketDescs and
-	inNumPacketDescs, which should be NULL and 0, respectively, in this case.
-
+    @discussion
+        You can exert some control of the buffer queue by using this function. You can assign
+        audio queue settings that are in effect carried by an audio queue buffer as you enqueue
+        it. Hence, these changes only take effect when an audio queue buffer begins playing.
+        
+        This function queues a buffer for playback only, not for recording. Audio queues for
+        recording have no parameters, do not support variable-bit-rate (VBR) formats (which
+        might require trimming), and have a different way to handle timing. When queued for
+        playback, the buffer must contain the audio data to be played back. See
+        AudioQueueEnqueueBuffer for details on queuing a buffer for recording.
+
+        If the buffer was allocated with AudioQueueAllocateBufferWithPacketDescriptions,
+        the client should provide packet descriptions in the buffer's mPacketDescriptions
+        and mPacketDescriptionCount fields rather than in inPacketDescs and
+        inNumPacketDescs, which should be NULL and 0, respectively, in this case.
     @param      inAQ
         The audio queue associated with the buffer.
     @param      inBuffer
@@ -1162,7 +1155,7 @@
     @param      inNumParamValues
         The number of parameter values pointed to by the inParamValues parameter.
     @param      inParamValues
-        An array of parameter values. (In macOS v10.5, there is only one parameter,
+        An array of parameter values. (In Mac OS X v10.5, there is only one parameter,
         kAudioQueueParam_Volume.) These values are set before buffer playback and cannot be
         changed while the buffer is playing. How accurately changes in parameters can be
         scheduled depends on the size of the buffer. If there are no parameters to set
@@ -1207,9 +1200,8 @@
 /*!
     @function   AudioQueueStart
     @abstract   Begins playing or recording audio.
-
-	If the audio hardware is not already running, this function starts it.
-
+    @discussion
+        If the audio hardware is not already running, this function starts it.
     @param      inAQ
         The audio queue to start.
     @param      inStartTime
@@ -1225,21 +1217,19 @@
 /*!
     @function   AudioQueuePrime
     @abstract   Begins decoding buffers in preparation for playback.
-
-	This function begins decoding buffers in preparation for playback. It returns when at
-	least the number of audio sample frames are decoded and ready to play or when all
-	enqueued buffers have been completely decoded. To ensure that a buffer has been decoded
-	and is completely ready for playback, before playback:
-
-	1.  Call AudioQueueEnqueueBuffer.
-	2.  Call AudioQueuePrime, which waits if you pass 0 to have a default number of
-		frames decoded.
-	3.  Call AudioQueueStart.
-
-	Calls to AudioQueuePrime following AudioQueueStart/AudioQueuePrime, and before
-	AudioQueueReset/AudioQueueStop, will have no useful effect. In this situation,
-	outNumberOfFramesPrepared will not have a useful return value.
-
+    @discussion
+        This function begins decoding buffers in preparation for playback. It returns when at
+        least the number of audio sample frames are decoded and ready to play or when all
+        enqueued buffers have been completely decoded. To ensure that a buffer has been decoded
+        and is completely ready for playback, before playback:
+            1.  Call AudioQueueEnqueueBuffer.
+            2.  Call AudioQueuePrime, which waits if you pass 0 to have a default number of
+                frames decoded.
+            3.  Call AudioQueueStart.
+
+        Calls to AudioQueuePrime following AudioQueueStart/AudioQueuePrime, and before
+        AudioQueueReset/AudioQueueStop, will have no useful effect. In this situation,
+        outNumberOfFramesPrepared will not have a useful return value.
     @param      inAQ
         The audio queue to be primed.
     @param      inNumberOfFramesToPrepare
@@ -1257,12 +1247,11 @@
 /*!
     @function   AudioQueueStop
     @abstract   Stops playing or recording audio.
-
-	This function resets the audio queue and stops the audio hardware associated with the
-	queue if it is not in use by other audio services. Synchronous stops occur immediately,
-	regardless of previously buffered audio data. Asynchronous stops occur after all queued
-	buffers have been played or recorded.
-
+    @discussion
+        This function resets the audio queue and stops the audio hardware associated with the
+        queue if it is not in use by other audio services. Synchronous stops occur immediately,
+        regardless of previously buffered audio data. Asynchronous stops occur after all queued
+        buffers have been played or recorded.
     @param      inAQ
         The audio queue to stop.
     @param      inImmediate
@@ -1287,10 +1276,9 @@
 /*!
     @function   AudioQueuePause
     @abstract   Pauses audio playback or recording.
-
-	Pausing the queue does not affect buffers or reset the audio queue. To resume playback
-	or recording using the audio queue, call AudioQueueStart.
-
+    @discussion
+        Pausing the queue does not affect buffers or reset the audio queue. To resume playback
+        or recording using the audio queue, call AudioQueueStart.
     @param      inAQ
         The queue to be paused.
     @result     An OSStatus result code.
@@ -1301,17 +1289,17 @@
 /*!
     @function   AudioQueueFlush
     @abstract   Resets the audio queue's decoder state.
-
-	After all queued buffers have been played, the function cleans up all decoder state
-	information. You must call this function following a sequence of buffers of encoded
-	audio; otherwise, some of the audio might not play in the next set of queued buffers.
-	The only time it is not necessary to call AudioQueueFlush is following AudioQueueStop
-	with inImmediate=false. (This action internally calls AudioQueueFlush.)
-	
-	Also, you might wish to call this function before calling AudioQueueStop depending on
-	whether you want to stop immediately regardless of what has played or whether you want
-	to ensure that all buffered data and all data that is in the middle of processing gets
-	recorded or played before stopping.
+    @discussion
+        After all queued buffers have been played, the function cleans up all decoder state
+        information. You must call this function following a sequence of buffers of encoded
+        audio; otherwise, some of the audio might not play in the next set of queued buffers.
+        The only time it is not necessary to call AudioQueueFlush is following AudioQueueStop
+        with inImmediate=false. (This action internally calls AudioQueueFlush.)
+        
+        Also, you might wish to call this function before calling AudioQueueStop depending on
+        whether you want to stop immediately regardless of what has played or whether you want
+        to ensure that all buffered data and all data that is in the middle of processing gets
+        recorded or played before stopping.
         
     @param      inAQ
         The audio queue to be flushed.
@@ -1324,19 +1312,18 @@
 /*!
     @function   AudioQueueReset
     @abstract   Resets an audio queue.
+    @discussion
+        This function immediately resets an audio queue, flushes any queued buffer, removes all
+        buffers from previously scheduled use, and resets any decoder and digital signal
+        processing (DSP) state information. It also invokes callbacks for any flushed buffers.
+        If you queue any buffers after calling this function, processing does not occur until
+        the decoder and DSP state information is reset. Hence, a discontinuity (that is, a
+        "glitch") might occur.
 
-	This function immediately resets an audio queue, flushes any queued buffer, removes all
-	buffers from previously scheduled use, and resets any decoder and digital signal
-	processing (DSP) state information. It also invokes callbacks for any flushed buffers.
-	If you queue any buffers after calling this function, processing does not occur until
-	the decoder and DSP state information is reset. Hence, a discontinuity (that is, a
-	"glitch") might occur.
-
-	Note that when resetting, all pending buffer callbacks are normally invoked
-	during the process of resetting. But if the calling thread is responding to a buffer
-	callback, then it is possible for additional buffer callbacks to occur after
-	AudioQueueReset returns.
-
+        Note that when resetting, all pending buffer callbacks are normally invoked
+        during the process of resetting. But if the calling thread is responding to a buffer
+        callback, then it is possible for additional buffer callbacks to occur after
+        AudioQueueReset returns.
     @param      inAQ
         The audio queue to reset.
 
@@ -1354,14 +1341,13 @@
 /*!
     @function   AudioQueueGetParameter
     @abstract   Obtains an audio queue parameter value.
-
-	You can access the current parameter values for an audio queue at any time with this
-	function.
-
+    @discussion
+        You can access the current parameter values for an audio queue at any time with this
+        function.
     @param      inAQ
         The audio queue whose parameter value you want to obtain.
     @param      inParamID
-        The ID of the parameter you want to obtain. In macOS v10.5, audio queues have one
+        The ID of the parameter you want to obtain. In Mac OS X v10.5, audio queues have one
         parameter available: kAudioQueueParam_Volume, which controls the queue's playback
         volume.
     @param      outValue
@@ -1462,12 +1448,11 @@
 /*!
     @function   AudioQueueAddPropertyListener
     @abstract   Adds a listener callback for a property.
-
-	This callback is used to act upon a change in an audio queue property such as
-	kAudioQueueProperty_IsRunning. For instance, if your application has a user interface
-	with a Play/Stop button, and kAudioQueueProperty_IsRunning changes, you need to update
-	your button.
-
+    @discussion 
+        This callback is used to act upon a change in an audio queue property such as
+        kAudioQueueProperty_IsRunning. For instance, if your application has a user interface
+        with a Play/Stop button, and kAudioQueueProperty_IsRunning changes, you need to update
+        your button.
     @param      inAQ
         The audio queue that owns the property you want to assign the listener callback to.
     @param      inID
@@ -1516,10 +1501,9 @@
 /*!
     @function   AudioQueueCreateTimeline
     @abstract   Creates a timeline object.
-
-	You need to instantiate a timeline object if you want to know about any timeline
-	discontinuities. See AudioQueueGetCurrentTime for more details.
-
+    @discussion
+        You need to instantiate a timeline object if you want to know about any timeline
+        discontinuities. See AudioQueueGetCurrentTime for more details.
     @param      inAQ
         The audio queue to associate with the new timeline object.
     @param      outTimeline
@@ -1534,11 +1518,10 @@
 /*!
     @function   AudioQueueDisposeTimeline
     @abstract   Disposes of a timeline object.
-
-	Disposing of an audio queue automatically disposes of any associated timeline objects.
-	Call this function only if you want to dispose of a timeline object and not the audio
-	queue associated with it.
-
+    @discussion
+        Disposing of an audio queue automatically disposes of any associated timeline objects.
+        Call this function only if you want to dispose of a timeline object and not the audio
+        queue associated with it.
     @param      inAQ
         The audio queue associated with the timeline object you want to dispose of.
     @param      inTimeline
@@ -1553,11 +1536,10 @@
 /*!
     @function   AudioQueueGetCurrentTime
     @abstract   Obtains the current audio queue time.
-
-	You must specify a timeline object if you want to be notified about any timeline
-	discontinuities in the outTimelineDiscontinuity parameter. If you don't care about
-	discontinuities, pass NULL in the inTimeLine and outTimelineDiscontinuity parameters.
-
+    @discussion
+        You must specify a timeline object if you want to be notified about any timeline
+        discontinuities in the outTimelineDiscontinuity parameter. If you don't care about
+        discontinuities, pass NULL in the inTimeLine and outTimelineDiscontinuity parameters.
     @param      inAQ
         The audio queue whose current time you want to obtain.
     @param      inTimeline
@@ -1585,12 +1567,11 @@
 /*!
     @function   AudioQueueDeviceGetCurrentTime
     @abstract   Obtains the current time of the audio device associated with an audio queue.
-
-	If the audio device associated with the audio queue is not running, the only valid field
-	in the audio timestamp structure is mHostTime. This result differentiates the action of
-	this function from that of the AudioDeviceGetCurrentTime function, (declared in
-	AudioHardware.h) which returns an error if the audio device is not running.
-
+    @discussion
+        If the audio device associated with the audio queue is not running, the only valid field
+        in the audio timestamp structure is mHostTime. This result differentiates the action of
+        this function from that of the AudioDeviceGetCurrentTime function, (declared in
+        AudioHardware.h) which returns an error if the audio device is not running.
     @param      inAQ
         The audio queue whose audio device is to be queried.
     @param      outTimeStamp
@@ -1607,19 +1588,21 @@
     @function   AudioQueueDeviceTranslateTime
     @abstract   Converts the time in the time base of the associated audio device from one
                 representation to another.
-
-	This function converts from one time representation to another (for example, from sample
-	time to host time or vice versa):
-	
-	- Sample time is the absolute sample frame time. Sample numbers are the count of the samples
-		on the audio device.
-	- Host time is the time base of the host machine such as the time of the bus clock on the CPU.
-
-	The mSampleTime field in the AudioTimestamp structure (described in Core Audio Data
-	Types Reference) is always in device time, not in audio queue time. Audio queue time is
-	relative to the audio queue's start time. The associated audio device has to be running
-	for the AudioQueueDeviceTranslateTime function to provide a result.
-
+    @discussion
+        This function converts from one time representation to another (for example, from sample
+        time to host time or vice versa):
+        
+        <ul>
+        <li>    Sample time is the absolute sample frame time.
+        Sample numbers are the count of the samples on the audio device.</li>
+        <li>    Host time is the
+        time base of the host machine such as the time of the bus clock on the CPU.</li>
+        </ul>
+
+        The mSampleTime field in the AudioTimestamp structure (described in Core Audio Data
+        Types Reference) is always in device time, not in audio queue time. Audio queue time is
+        relative to the audio queue's start time. The associated audio device has to be running
+        for the AudioQueueDeviceTranslateTime function to provide a result.
     @param      inAQ
         The queue whose audio device is to perform the requested time translation.
     @param      inTime
@@ -1661,11 +1644,10 @@
     @function   AudioQueueSetOfflineRenderFormat
     @abstract   Specify an audio format to which the queue will perform subsequent offline rendering,
                 or disable offline rendering.
-
-	An output queue's audio playback can be redirected for capture to an audio file,
-	to support an export function, for example. AudioQueueSetOfflineRenderFormat switches
-	a queue between normal and offline rendering modes.
-
+    @discussion
+                An output queue's audio playback can be redirected for capture to an audio file,
+                to support an export function, for example. AudioQueueSetOfflineRenderFormat switches
+                a queue between normal and offline rendering modes.
     @param      inAQ
         The output queue whose offline rendering mode is to be changed.
     @param      inFormat
@@ -1715,16 +1697,16 @@
 /*!
     @function   AudioQueueProcessingTapNew
     @abstract   Create a new processing tap
+    @discussion
+                This function creates a processing tap on a given audio queue. A
+                processing tap can only be established (or removed) on an audio queue that is
+                stopped (paused is not sufficient). The processing tap will then be used to
+                process either decoded data in the case of an output queue, or input data
+                (before it is encoded) in the case of an input queue.
 
-	This function creates a processing tap on a given audio queue. A
-	processing tap can only be established (or removed) on an audio queue that is
-	stopped (paused is not sufficient). The processing tap will then be used to
-	process either decoded data in the case of an output queue, or input data
-	(before it is encoded) in the case of an input queue.
-
-	The processing is performed on audio either before or after any effects or other
-	processing (varispeed, etc) is applied by the audio queue, depending on inFlags.
-
+                The processing is performed on audio either before or after any effects or other
+                processing (varispeed, etc) is applied by the audio queue, depending on inFlags.
+    
     @param      inAQ    
                     The audio queue from which to create the processing tap
     @param      inCallback
@@ -1776,9 +1758,9 @@
 /*!
     @function   AudioQueueProcessingTapDispose
     @abstract   Dispose a processing tap object
-
-	As with AudioQueueProcessingTapNew(), this call can only be made on an
-	audio queue that is stopped (paused is not sufficient)
+    @discussion 
+                As with AudioQueueProcessingTapNew, this call can only be made on an
+                audio queue that is stopped (paused is not sufficient)
     
     @param      inAQTap
                     The processing tap to dispose.
@@ -1792,8 +1774,8 @@
 /*!
     @function   AudioQueueProcessingTapGetSourceAudio
     @abstract   Used by a processing tap to retrieve source audio.
-
-	This function may only be called from the processing tap's callback.
+    @discussion 
+        This function may only be called from the processing tap's callback.
     
     @param      inAQTap
                     the processing tap
@@ -1832,10 +1814,10 @@
 /*!
     @function   AudioQueueProcessingTapGetQueueTime
     @abstract   Used by a processing tap to retrieve the queue's current time.
-
-	This function may only be called from the processing tap's callback, and only
-	for audio output queues. It must be called after calling
-	AudioQueueProcessingTapGetSourceAudio().
+    @discussion 
+        This function may only be called from the processing tap's callback, and only
+        for audio output queues. It must be called after calling
+        AudioQueueProcessingTapGetSourceAudio.
     
     @param      inAQTap
                     the processing tap
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AudioServices.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AudioServices.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AudioServices.h	2020-08-21 12:56:01.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AudioServices.h	2020-08-10 13:39:32.000000000 -0400
@@ -17,10 +17,11 @@
 
 #include <TargetConditionals.h>
 #include <Availability.h>
-#if TARGET_OS_OSX
+#if !TARGET_OS_IPHONE
     #include <CoreAudio/AudioHardware.h>
     #include <AudioToolbox/AudioHardwareService.h>
 #elif TARGET_OS_IOS && !TARGET_OS_MACCATALYST
+    // AudioSession.h is deprecated and unavailable in MACCATALYST.
     #include <AudioToolbox/AudioSession.h>
 #endif
 #include <CoreFoundation/CoreFoundation.h>
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AudioSession.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AudioSession.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AudioSession.h	2020-08-21 12:56:02.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AudioSession.h	1969-12-31 19:00:00.000000000 -0500
@@ -1,863 +0,0 @@
-/*==================================================================================================
- File:       AudioToolbox/AudioSession.h
- 
- Contains:   API for audio session services.
- 
- Copyright:  (c) 2006 - 2013 by Apple, Inc., all rights reserved.
- 
- Bugs?:      For bug reports, consult the following page on
- the World Wide Web:
- 
- http://developer.apple.com/bugreporter/
- 
- ==================================================================================================*/
-#if !defined(__AudioSession_h__)
-#define __AudioSession_h__
-
-//==================================================================================================
-
-/*!
- @header AudioSession
- This header describes the API for audio session services.
- Note: As of iOS 7, this entire API has been deprecated in favor of AVAudioSession, part of the AVFoundation framework.
- */
-
-//==================================================================================================
-#pragma mark    Includes
-
-#include <TargetConditionals.h>
-#include <Availability.h>
-#if !defined(__COREAUDIO_USE_FLAT_INCLUDES__)
-#if !TARGET_OS_IPHONE
-#include <CoreAudio/AudioHardware.h>
-#endif
-#include <CoreFoundation/CoreFoundation.h>
-#else
-#include <AudioHardware.h>
-#include <CFRunLoop.h>
-#include <CFString.h>
-#include <CFURL.h>
-#endif
-
-//==================================================================================================
-
-#if defined(__cplusplus)
-extern "C"
-{
-#endif
-
-	//==================================================================================================
-#pragma mark -
-#pragma mark    AudioSession Error Constants
-	
-	/*!
-	 @enum           AudioSession error codes
-	 @abstract       Error codes returned from the AudioSession portion of the API.
-	 @constant       kAudioSessionNoError
-	 No error has occurred
-	 @constant       kAudioSessionNotInitialized 
-	 This error is returned when the AudioSessionInitialize function
-	 was not called prior to calling any other AudioSession function.
-	 @constant       kAudioSessionAlreadyInitialized 
-	 This error is returned when you call AudioSessionInitialize more than once.
-	 @constant       kAudioSessionInitializationError 
-	 This error indicates an AudioSession initialization error.
-	 @constant       kAudioSessionUnsupportedPropertyError 
-	 The property is not supported.  This error code can also be used to 
-	 indicate that a bad property value was passed in a SetProperty call,
-	 an attempt was made to set a read-only property, an attempt was made to
-	 read a write-only property, an attempt was made to read a property that
-	 is only available by way of a property listener, or an attempt was made 
-	 to set a listener on a property for which listeners are not supported.
-	 @constant       kAudioSessionBadPropertySizeError 
-	 The size of the property data was not correct.
-	 @constant       kAudioSessionNotActiveError 
-	 The operation failed because the AudioSession is not active.
-	 Calling AudioSessionSetActive(true) first will fix this error in most cases.
-	 @constant       kAudioSessionNoCategorySet
-	 The requested operation failed because it requires that the session have had an
-	 audio category explicitly set, and none was set.
-	 @constant       kAudioSessionIncompatibleCategory
-	 The requested operation failed because the AudioSession has an incompatible
-	 category (e.g. attempting to play or record when the category is AudioProcessing) or
-	 the session is not active.
-	 @constant       kAudioSessionUnspecifiedError
-	 An audio session unspecified error has occurred.
-	 */
-	enum
-	{
-		kAudioSessionNoError                                =  0,
-		kAudioSessionNotInitialized                         = '!ini',
-		kAudioSessionAlreadyInitialized                     = 'init',
-		kAudioSessionInitializationError                    = 'ini?',
-		kAudioSessionUnsupportedPropertyError               = 'pty?',
-		kAudioSessionBadPropertySizeError                   = '!siz',
-		kAudioSessionNotActiveError                         = '!act',
-		kAudioServicesNoHardwareError                       = 'nohw',
-		kAudioSessionNoCategorySet                          = '?cat',
-		kAudioSessionIncompatibleCategory                   = '!cat',
-		kAudioSessionUnspecifiedError                       = 'what'
-	};
-	
-	//==================================================================================================
-#pragma mark -
-#pragma mark    AudioSession Types
-	
-	/*!
-	 @typedef        AudioSessionPropertyID
-	 @abstract       Type used for specifying an AudioSession property.
-	 */
-	typedef UInt32      AudioSessionPropertyID;
-	
-	//==================================================================================================
-#pragma mark -
-#pragma mark    AudioSession Interruption States
-	
-	/*!
-	 @enum           AudioSession interruptions states
-	 @abstract       These are used with the AudioSessionInterruptionListener to indicate
-	 if an interruption begins or ends.
-	 @constant       kAudioSessionBeginInterruption
-	 Indicates that this AudioSession has just been interrupted.
-	 @constant       kAudioSessionEndInterruption 
-	 Indicates the end of an interruption.
-	 */
-	enum {
-		kAudioSessionBeginInterruption  = 1,
-		kAudioSessionEndInterruption    = 0
-	};
-	
-	//==================================================================================================
-#pragma mark -
-#pragma mark    AudioSession Audio Categories
-	
-	/*!
-	 @enum           AudioSession audio categories states
-	 @abstract       These are used with as values for the kAudioSessionProperty_AudioCategory property
-	 to indicate the audio category of the AudioSession.
-	 @constant       kAudioSessionCategory_AmbientSound 
-	 Use this category for background sounds such as rain, car engine noise, etc.  
-	 Mixes with other music.
-	 @constant       kAudioSessionCategory_SoloAmbientSound 
-	 Use this category for background sounds.  Other music will stop playing.
-	 @constant       kAudioSessionCategory_MediaPlayback 
-	 Use this category for music tracks.
-	 @constant       kAudioSessionCategory_RecordAudio 
-	 Use this category when recording audio.
-	 @constant       kAudioSessionCategory_PlayAndRecord 
-	 Use this category when recording and playing back audio.
-	 @constant       kAudioSessionCategory_AudioProcessing
-	 Use this category when using a hardware codec or signal processor while
-	 not playing or recording audio.
-	 */
-	enum {
-		kAudioSessionCategory_AmbientSound               = 'ambi',
-		kAudioSessionCategory_SoloAmbientSound           = 'solo',
-		kAudioSessionCategory_MediaPlayback              = 'medi',
-		kAudioSessionCategory_RecordAudio                = 'reca',
-		kAudioSessionCategory_PlayAndRecord              = 'plar',
-		kAudioSessionCategory_AudioProcessing            = 'proc'
-	};
-	
-#pragma mark    AudioSession Audio Category Routing Overrides
-	
-	/*!
-	 @enum           AudioSession audio category routing overrides
-	 @abstract       These are used with as values for the kAudioSessionProperty_OverrideAudioRoute property.
-	 @constant       kAudioSessionOverrideAudioRoute_None
-	 No override.  Return audio routing to the default state for the current audio category.
-	 @constant       kAudioSessionOverrideAudioRoute_Speaker 
-	 Route audio output to speaker.  Use this override with the kAudioSessionCategory_PlayAndRecord
-	 category, which by default routes the output to the receiver.
-	 */
-	enum {
-		kAudioSessionOverrideAudioRoute_None    = 0,
-		kAudioSessionOverrideAudioRoute_Speaker = 'spkr'
-	};
-	
-	//==================================================================================================
-#pragma mark    AudioSession reason codes for route change
-	
-	/*!
-	 @enum           AudioSession reason codes for route change
-	 @abstract       These are codes used when the kAudioSessionProperty_AudioRoute property changes
-	 @constant       kAudioSessionRouteChangeReason_Unknown
-	 The reason is unknown.
-	 @constant       kAudioSessionRouteChangeReason_NewDeviceAvailable
-	 A new device became available (e.g. headphones have been plugged in).
-	 @constant       kAudioSessionRouteChangeReason_OldDeviceUnavailable
-	 The old device became unavailable (e.g. headphones have been unplugged).
-	 @constant       kAudioSessionRouteChangeReason_CategoryChange
-	 The audio category has changed (e.g. kAudioSessionCategory_MediaPlayback
-	 has been changed to kAudioSessionCategory_PlayAndRecord).
-	 @constant       kAudioSessionRouteChangeReason_Override
-	 The route has been overridden (e.g. category is kAudioSessionCategory_PlayAndRecord
-	 and the output has been changed from the receiver, which is the default, to the speaker).
-	 @constant       kAudioSessionRouteChangeReason_WakeFromSleep
-	 The device woke from sleep.
-	 @constant       kAudioSessionRouteChangeReason_NoSuitableRouteForCategory
-	 Returned when there is no route for the current category (for instance RecordCategory 
-	 but no input device)
-	 @constant		 kAudioSessionRouteChangeReason_RouteConfigurationChange
-	 Indicates that the set of input and/our output ports has not changed, but some aspect of their 
-	 configuration has changed.  For example, a port's selected data source has changed.
-	 */
-	enum {
-		kAudioSessionRouteChangeReason_Unknown = 0,
-		kAudioSessionRouteChangeReason_NewDeviceAvailable = 1,
-		kAudioSessionRouteChangeReason_OldDeviceUnavailable = 2,
-		kAudioSessionRouteChangeReason_CategoryChange = 3,
-		kAudioSessionRouteChangeReason_Override = 4,
-		kAudioSessionRouteChangeReason_WakeFromSleep = 6,
-		kAudioSessionRouteChangeReason_NoSuitableRouteForCategory = 7,
-		kAudioSessionRouteChangeReason_RouteConfigurationChange = 8
-	};
-	
-	// see documentation for kAudioSessionProperty_AudioRouteChange
-	// Note: the string refers to "OutputDevice" for historical reasons.  Audio routes may contain zero or more inputs and 
-	//      zero or more outputs.
-#define kAudioSession_AudioRouteChangeKey_Reason    "OutputDeviceDidChange_Reason"
-    
-	// CFString version of kAudioSession_AudioRouteChangeKey_Reason.  This is more convenient to use than the raw string version.
-	// Available in iOS 5.0 or greater
-	extern const CFStringRef kAudioSession_RouteChangeKey_Reason                API_DEPRECATED("no longer supported", ios(5.0, 7.0), macCatalyst(14.0, 14.0)) API_UNAVAILABLE(macos)  __WATCHOS_PROHIBITED __TVOS_PROHIBITED;
-	
-	// CFDictionary keys for kAudioSessionProperty_AudioRouteChange
-	// Available in iOS 5.0 or greater      
-	extern const CFStringRef   kAudioSession_AudioRouteChangeKey_PreviousRouteDescription  API_DEPRECATED("no longer supported", ios(5.0, 7.0), macCatalyst(14.0, 14.0)) API_UNAVAILABLE(macos)  __WATCHOS_PROHIBITED __TVOS_PROHIBITED;
-	extern const CFStringRef   kAudioSession_AudioRouteChangeKey_CurrentRouteDescription   API_DEPRECATED("no longer supported", ios(5.0, 7.0), macCatalyst(14.0, 14.0)) API_UNAVAILABLE(macos)  __WATCHOS_PROHIBITED __TVOS_PROHIBITED;
-	
-	// CFDictionary keys for kAudioSessionProperty_AudioRouteDescription    
-	// Available in iOS 5.0 or greater    
-	extern const CFStringRef   kAudioSession_AudioRouteKey_Inputs   API_DEPRECATED("no longer supported", ios(5.0, 7.0), macCatalyst(14.0, 14.0)) API_UNAVAILABLE(macos)  __WATCHOS_PROHIBITED __TVOS_PROHIBITED;
-	extern const CFStringRef   kAudioSession_AudioRouteKey_Outputs  API_DEPRECATED("no longer supported", ios(5.0, 7.0), macCatalyst(14.0, 14.0)) API_UNAVAILABLE(macos)  __WATCHOS_PROHIBITED __TVOS_PROHIBITED;
-	
-	// key(s) for the CFDictionary associated with each entry of the CFArrays returned by kAudioSession_AudioRouteKey_Inputs
-	// and kAudioSession_AudioRouteKey_Outputs.  
-	// Available in iOS 5.0 or greater
-	extern const CFStringRef   kAudioSession_AudioRouteKey_Type     API_DEPRECATED("no longer supported", ios(5.0, 7.0), macCatalyst(14.0, 14.0)) API_UNAVAILABLE(macos)  __WATCHOS_PROHIBITED __TVOS_PROHIBITED;
-    
-    
-	/*!
-	 @enum           AudioSession route input types
-	 @abstract       These are the strings used with the kAudioSession_AudioRouteKey_Type key for the CFDictionary associated 
-	 with kAudioSession_AudioRouteKey_Inputs.
-	 Available in iOS 5.0 or greater      
-	 @constant       kAudioSessionInputRoute_LineIn
-	 A line in input 
-	 @constant       kAudioSessionInputRoute_BuiltInMic
-	 A built-in microphone input.  (Note that some devices like early iPods do not have this input)
-	 @constant       kAudioSessionInputRoute_HeadsetMic
-	 A microphone that is part of a headset (combined microphone and headphones)
-	 @constant       kAudioSessionInputRoute_BluetoothHFP
-	 A microphone that is part of a Bluetooth Hands-Free Profile device
-	 @constant       kAudioSessionInputRoute_USBAudio
-	 A Universal Serial Bus input
-	 */
-	extern const CFStringRef   kAudioSessionInputRoute_LineIn       API_DEPRECATED("no longer supported", ios(5.0, 7.0), macCatalyst(14.0, 14.0)) API_UNAVAILABLE(macos)  __WATCHOS_PROHIBITED __TVOS_PROHIBITED;
-	extern const CFStringRef   kAudioSessionInputRoute_BuiltInMic   API_DEPRECATED("no longer supported", ios(5.0, 7.0), macCatalyst(14.0, 14.0)) API_UNAVAILABLE(macos)  __WATCHOS_PROHIBITED __TVOS_PROHIBITED;
-	extern const CFStringRef   kAudioSessionInputRoute_HeadsetMic   API_DEPRECATED("no longer supported", ios(5.0, 7.0), macCatalyst(14.0, 14.0)) API_UNAVAILABLE(macos)  __WATCHOS_PROHIBITED __TVOS_PROHIBITED;
-	extern const CFStringRef   kAudioSessionInputRoute_BluetoothHFP API_DEPRECATED("no longer supported", ios(5.0, 7.0), macCatalyst(14.0, 14.0)) API_UNAVAILABLE(macos)  __WATCHOS_PROHIBITED __TVOS_PROHIBITED;
-	extern const CFStringRef   kAudioSessionInputRoute_USBAudio     API_DEPRECATED("no longer supported", ios(5.0, 7.0), macCatalyst(14.0, 14.0)) API_UNAVAILABLE(macos)  __WATCHOS_PROHIBITED __TVOS_PROHIBITED;
-
-    
-	/*!
-	 @enum           AudioSession route output types
-	 @abstract       These are strings used with the kAudioSession_AudioRouteKey_Type key for the CFDictionary associated 
-	 with kAudioSession_AudioRouteKey_Outputs. 
-	 Available in iOS 5.0 or greater       
-	 @constant       kAudioSessionOutputRoute_LineOut
-	 A line out output
-	 @constant       kAudioSessionOutputRoute_Headphones
-	 Speakers in a headset (mic and headphones) or simple headphones
-	 @constant       kAudioSessionOutputRoute_BluetoothHFP
-	 Speakers that are part of a Bluetooth Hands-Free Profile device
-	 @constant       kAudioSessionOutputRoute_BluetoothA2DP
-	 Speakers in a Bluetooth A2DP device
-	 @constant       kAudioSessionOutputRoute_BuiltInReceiver
-	 The speaker you hold to your ear when on a phone call
-	 @constant       kAudioSessionOutputRoute_BuiltInSpeaker
-	 The built-in speaker
-	 @constant       kAudioSessionOutputRoute_USBAudio
-	 Speaker(s) in a Universal Serial Bus device
-	 @constant       kAudioSessionOutputRoute_HDMI
-	 Output via High-Definition Multimedia Interface
-	 @constant       kAudioSessionOutputRoute_AirPlay
-	 Output on a remote Air Play device
-	 */
-	extern const CFStringRef kAudioSessionOutputRoute_LineOut           API_DEPRECATED("no longer supported", ios(5.0, 7.0), macCatalyst(14.0, 14.0)) API_UNAVAILABLE(macos)  __WATCHOS_PROHIBITED __TVOS_PROHIBITED;
-	extern const CFStringRef kAudioSessionOutputRoute_Headphones        API_DEPRECATED("no longer supported", ios(5.0, 7.0), macCatalyst(14.0, 14.0)) API_UNAVAILABLE(macos)  __WATCHOS_PROHIBITED __TVOS_PROHIBITED;
-	extern const CFStringRef kAudioSessionOutputRoute_BluetoothHFP      API_DEPRECATED("no longer supported", ios(5.0, 7.0), macCatalyst(14.0, 14.0)) API_UNAVAILABLE(macos)  __WATCHOS_PROHIBITED __TVOS_PROHIBITED;
-	extern const CFStringRef kAudioSessionOutputRoute_BluetoothA2DP     API_DEPRECATED("no longer supported", ios(5.0, 7.0), macCatalyst(14.0, 14.0)) API_UNAVAILABLE(macos)  __WATCHOS_PROHIBITED __TVOS_PROHIBITED;
-	extern const CFStringRef kAudioSessionOutputRoute_BuiltInReceiver   API_DEPRECATED("no longer supported", ios(5.0, 7.0), macCatalyst(14.0, 14.0)) API_UNAVAILABLE(macos)  __WATCHOS_PROHIBITED __TVOS_PROHIBITED;
-	extern const CFStringRef kAudioSessionOutputRoute_BuiltInSpeaker    API_DEPRECATED("no longer supported", ios(5.0, 7.0), macCatalyst(14.0, 14.0)) API_UNAVAILABLE(macos)  __WATCHOS_PROHIBITED __TVOS_PROHIBITED;
-	extern const CFStringRef kAudioSessionOutputRoute_USBAudio          API_DEPRECATED("no longer supported", ios(5.0, 7.0), macCatalyst(14.0, 14.0)) API_UNAVAILABLE(macos)  __WATCHOS_PROHIBITED __TVOS_PROHIBITED;
-	extern const CFStringRef kAudioSessionOutputRoute_HDMI              API_DEPRECATED("no longer supported", ios(5.0, 7.0), macCatalyst(14.0, 14.0)) API_UNAVAILABLE(macos)  __WATCHOS_PROHIBITED __TVOS_PROHIBITED;
-	extern const CFStringRef kAudioSessionOutputRoute_AirPlay           API_DEPRECATED("no longer supported", ios(5.0, 7.0), macCatalyst(14.0, 14.0)) API_UNAVAILABLE(macos)  __WATCHOS_PROHIBITED __TVOS_PROHIBITED;
-	
-    
-	// CFDictionary keys for kAudioSessionProperty_InputSources
-	extern const CFStringRef   kAudioSession_InputSourceKey_ID            API_DEPRECATED("no longer supported", ios(5.0, 7.0), macCatalyst(14.0, 14.0)) API_UNAVAILABLE(macos)  __WATCHOS_PROHIBITED __TVOS_PROHIBITED;
-	extern const CFStringRef   kAudioSession_InputSourceKey_Description   API_DEPRECATED("no longer supported", ios(5.0, 7.0), macCatalyst(14.0, 14.0)) API_UNAVAILABLE(macos)  __WATCHOS_PROHIBITED __TVOS_PROHIBITED;
-	
-	// CFDictionary keys for kAudioSessionProperty_OutputDestinations
-	extern const CFStringRef   kAudioSession_OutputDestinationKey_ID            API_DEPRECATED("no longer supported", ios(5.0, 7.0), macCatalyst(14.0, 14.0)) API_UNAVAILABLE(macos)  __WATCHOS_PROHIBITED __TVOS_PROHIBITED;
-	extern const CFStringRef   kAudioSession_OutputDestinationKey_Description   API_DEPRECATED("no longer supported", ios(5.0, 7.0), macCatalyst(14.0, 14.0)) API_UNAVAILABLE(macos)  __WATCHOS_PROHIBITED __TVOS_PROHIBITED;
-    
-    
-	//==================================================================================================
-#pragma mark    AudioSession interruption types for end interruption events
-	
-	/*!
-     @enum          AudioSession Interruption types
-     @abstract      When an app's AudioSessionInterruptionListener is called at the end of an interruption event,
-	 the app may query to see if it should resume audio or not.  The interruption type can be 
-	 obtained through the kAudioSessionProperty_InterruptionType, available in iOS 4.0 and
-	 greater.
-     @constant      kAudioSessionInterruptionType_ShouldResume 
-	 Indicates that the interruption was one where it is appropriate to resume playback
-	 at the conclusion of the interruption.  (e.g.: a phone call was rejected)
-     @constant      kAudioSessionInterruptionType_ShouldNotResume
-	 Indicates that the interruption was one where it is not appropriate to resume playback
-	 at the conclusion of the interruption.  (e.g.: interruption due to iPod playback)
-	 */
-	enum {  // typedef UInt32 AudioSessionInterruptionType
-		kAudioSessionInterruptionType_ShouldResume                      = 'irsm',
-		kAudioSessionInterruptionType_ShouldNotResume                   = '!rsm'
-	};
-	typedef UInt32 AudioSessionInterruptionType;	    
-	
-	//==================================================================================================
-#pragma mark    AudioSession mode values
-	/*!
-     @enum          AudioSession Modes
-     @abstract      Modes modify the audio category in order to introduce behavior that is tailored to the specific
-	 use of audio within an application.  Available in iOS 5.0 and greater.
-     @constant      kAudioSessionMode_Default 
-	 The default mode.
-     @constant      kAudioSessionMode_VoiceChat
-	 Only valid with kAudioSessionCategory_PlayAndRecord.  Appropriate for Voice Over IP
-	 (VOIP) applications.  Reduces the number of allowable audio routes to be only those
-	 that are appropriate for VOIP applications and may engage appropriate system-supplied
-	 signal processing.  Has the side effect of setting 
-	 kAudioSessionProperty_OverrideCategoryEnableBluetoothInput to true.
-     @constant      kAudioSessionMode_VideoRecording     
-	 Only valid with kAudioSessionCategory_PlayAndRecord or kAudioSessionCategory_RecordAudio.
-	 Modifies the audio routing options and may engage appropriate system-supplied signal processing.
-     @constant      kAudioSessionMode_Measurement
-	 Appropriate for applications that wish to minimize the effect of system-supplied signal
-	 processing for input and/or output audio signals.
-     @constant      kAudioSessionMode_GameChat
-	 Set by Game Kit on behalf of an application that uses a GKVoiceChat object; valid 
-	 only with the kAudioSessionCategory_PlayAndRecord category.
-	 Do not set this mode directly. If you need similar behavior and are not using
-	 a GKVoiceChat object, use the kAudioSessionMode_VoiceChat mode.
-	 */
-	enum { 
-		kAudioSessionMode_Default               = 'dflt',
-		kAudioSessionMode_VoiceChat             = 'vcct',
-		kAudioSessionMode_VideoRecording        = 'vrcd',
-		kAudioSessionMode_Measurement           = 'msmt',
-		kAudioSessionMode_GameChat              = 'gmct'
-	};
-	
-	//==================================================================================================
-#pragma mark    AudioSession Properties
-	
-	/*!
-	 @enum           AudioSession property codes
-	 @abstract       These are the property codes used with the AudioSession API.
-	 @constant       kAudioSessionProperty_PreferredHardwareSampleRate
-	 A Float64 indicating the preferred hardware sample rate for the AudioSession.
-	 The actual sample rate may be different
-	 @constant       kAudioSessionProperty_PreferredHardwareIOBufferDuration 
-	 A Float32 indicating the preferred hardware IO buffer duration in seconds.
-	 The actual IO buffer duration may be different
-	 @constant       kAudioSessionProperty_AudioCategory 
-	 A UInt32 value indicating the audio category for the AudioSession (see constants above).
-	 @constant       kAudioSessionProperty_AudioRouteChange 
-	 The value for this property is ONLY provided with the property changed callback. You 
-	 cannot get the value of this property (or set it).
-	 The property changed callback provides a CFDictionaryRef with keyed values:
-	 Key = kAudioSession_AudioRouteChangeKey_Reason; value is a CFNumberRef with one of the 
-	 reasons listed above.
-	 Key = kAudioSession_AudioRouteChangeKey_PreviousRouteDescription; value is a CFDictionaryRef containing
-	 information about the previous route.  This dictionary is of exactly the same format as the 
-	 dictionary associated with kAudioSessionProperty_AudioRouteDescription.  Available in iOS 5.0 or 
-	 greater.
-	 Key = kAudioSession_AudioRouteChangeKey_CurrentRouteDescription; value is a CFDictionaryRef containing
-	 information about the new route.  This dictionary is of exactly the same format as the 
-	 dictionary associated with kAudioSessionProperty_AudioRouteDescription.  Available in iOS 5.0 or 
-	 greater.
-	 @constant       kAudioSessionProperty_CurrentHardwareSampleRate 
-	 A Float64 indicating the current hardware sample rate
-	 @constant       kAudioSessionProperty_CurrentHardwareInputNumberChannels 
-	 A UInt32 indicating the current number of hardware input channels
-	 @constant       kAudioSessionProperty_CurrentHardwareOutputNumberChannels 
-	 A UInt32 indicating the current number of hardware output channels
-	 @constant       kAudioSessionProperty_CurrentHardwareOutputVolume 
-	 A Float32 indicating the current output volume
-	 @constant       kAudioSessionProperty_CurrentHardwareInputLatency 
-	 A Float32 indicating the current hardware input latency in seconds.
-	 @constant       kAudioSessionProperty_CurrentHardwareOutputLatency 
-	 A Float32 indicating the current hardware output latency in seconds.
-	 @constant       kAudioSessionProperty_CurrentHardwareIOBufferDuration 
-	 A Float32 indicating the current hardware IO buffer duration in seconds.
-	 @constant       kAudioSessionProperty_OtherAudioIsPlaying 
-	 A UInt32 with a value other than zero when someone else, typically the iPod application, 
-	 is playing audio
-	 @constant       kAudioSessionProperty_OverrideAudioRoute 
-	 A UInt32 with one of two values: kAudioSessionOverrideAudioRoute_None or 
-	 kAudioSessionOverrideAudioRoute_Speaker
-	 @constant       kAudioSessionProperty_AudioInputAvailable 
-	 A UInt32 with a value other than zero when audio input is available.
-	 Use this property, rather than the device model, to determine if audio input is available.
-	 A listener will notify you when audio input becomes available.  For instance, when a headset 
-	 is attached to the second generation iPod Touch, audio input becomes available via the wired 
-	 microphone. 
-	 @constant       kAudioSessionProperty_ServerDied
-	 Available with iOS 3.0 or greater
-	 The value for this property is ONLY provided with the property changed callback. You cannot get the 
-	 value of this property (or set it). The property changed callback notifies you that
-	 the audio server has died.
-	 @constant       kAudioSessionProperty_OtherMixableAudioShouldDuck
-	 Available with iOS 3.0 or greater
-	 If the current session category of an application allows mixing (iPod playback in the background 
-	 for example), then that other audio will be ducked when the current application makes any sound. 
-	 An example of this is the Nike app that does this as it provides periodic updates to its user (it 
-	 ducks any iPod music currently being played while it provides its status).
-	 This defaults to off (0). Note that the other audio will be ducked for as long as the current 
-	 session is active. 
-	 You will need to deactivate your audio session when you want full volume playback of the other audio.
-	 If your category is the Playback category and you have this set to its default (non-mixable), setting
-	 this value to on, will also make your category mixable with others
-	 (kAudioSessionProperty_OverrideCategoryMixWithOthers will be set to true)
-	 @constant       kAudioSessionProperty_OverrideCategoryMixWithOthers
-	 Available with iOS 3.0 or greater
-	 This allows an application to change the default behavior of some audio session categories with regards to 
-	 whether other applications can play while your session is active. The two typical cases are:
-	 (1) PlayAndRecord category
-	 this will default to false, but can be set to true. This would allow iPod to play in the background 
-	 while an app had both audio input and output enabled
-	 (2) MediaPlayback category
-	 this will default to false, but can be set to true. This would allow iPod to play in the background, 
-	 but an app will still be able to play regardless of the setting of the ringer switch 
-	 (3) Other categories
-	 this defaults to false and cannot be changed (that is, the mix with others setting of these categories 
-	 cannot be overridden 
-	 An application must be prepared for setting this property to fail as behaviour may change in future releases. 
-	 If an application changes their category, they should reassert the override (it is not sticky across 
-	 category changes)
-	 @constant       kAudioSessionProperty_OverrideCategoryDefaultToSpeaker
-	 Available with iOS 3.1 or greater
-	 This allows an application to change the default behaviour of some audio session categories with regards to 
-	 the audio route. The current category behavior is:
-	 (1) PlayAndRecord category
-	 this will default to false, but can be set to true. this will route to Speaker (instead of Receiver) 
-	 when no other audio route is connected.
-	 (2) Other categories
-	 this defaults to false and cannot be changed (that is, the default to speaker setting of these 
-	 categories cannot be overridden 
-	 An application must be prepared for setting this property to fail as behaviour may change in future releases. 
-	 If an application changes their category, they should reassert the override (it is not sticky across category changes)
-	 @constant       kAudioSessionProperty_OverrideCategoryEnableBluetoothInput
-	 Available with iOS 3.1 or greater
-	 This allows an application to change the default behaviour of some audio session categories with regards to showing 
-	 bluetooth devices as available routes. The current category behavior is:
-	 (1) PlayAndRecord category
-	 this will default to false, but can be set to true. This will allow a paired bluetooth device to show up as 
-	 an available route for input, while playing through the category-appropriate output
-	 (2) Record category
-	 this will default to false, but can be set to true. This will allow a paired bluetooth device to show up 
-	 as an available route for input 
-	 (3) Other categories
-	 this defaults to false and cannot be changed (that is, enabling bluetooth for input in these categories is 
-	 not allowed) 
-	 An application must be prepared for setting this property to fail as behaviour may change in future releases. 
-	 If an application changes their category, they should reassert the override (it is not sticky across category changes)
-     @constant       kAudioSessionProperty_InterruptionType
-	 Available with iOS 4.0 or greater
-	 This is a read-only property that gives the type of the end interruption event.  Media playback apps (i.e., 
-	 those apps that have a "play" button), may use this property as a guideline for when to resume playing after an 
-	 interruption ends.  Apps without a "play" button, (e.g., games) should always resume audio playback when the 
-	 interruption ends.  This property is only valid within the scope of the client app's AudioSessionInterruptionListener 
-	 callback and only valid for the AudioSessionEndInterruption event.  Attempting to read the property at any other 
-	 time is invalid.  
-	 @constant       kAudioSessionProperty_Mode
-	 Available with iOS 5.0 or greater
-	 A UInt32 value that specifies the mode to be combined with the Audio Category.  See AudioSession mode 
-	 values defined above.
-	 @constant       kAudioSessionProperty_InputSources
-	 Available with iOS 5.0 or greater
-	 For use with certain accessories, such as some USB audio devices, that support input source selection.  
-	 If the attached accessory supports source selection, provides a description of the available sources.
-	 Not to be confused with kAudioSessionProperty_AudioRouteDescription, which provides a description
-	 of the current audio route.  
-	 A CFArray of CFDictionaries with the keys listed below.  If no input sources are 
-	 available, a valid CFArray with 0 entries will be returned by a get operation.
-	 Key = kAudioSession_InputSourceKey_ID; value is a CFNumberRef representing a system-defined identifier
-	 for the input source.  This is the identifier to be used when setting the input source.  
-	 Key = kAudioSession_InputSourceKey_Description; value is a CFStringRef description of the input source 
-	 suitable for displaying in a user interface.  Examples: "Internal Mic", "External Mic", 
-	 "Ext 48V Mic", "Instrument", "External Line Connector"
-	 @constant       kAudioSessionProperty_OutputDestinations
-	 Available with iOS 5.0 or greater
-	 For use with certain accessories, such as some USB audio devices, that support output destination selection.  
-	 If the attached accessory supports destination selection, provides a description of the available destinations.
-	 Not to be confused with kAudioSessionProperty_AudioRouteDescription, which provides a description
-	 of the current audio route. 
-	 A CFArray of CFDictionaries with the keys listed below.  If no output destinations are 
-	 available, a valid CFArray with 0 entries will be returned by a get operation.
-	 Key = kAudioSession_OutputDestinationKey_ID; value is a CFNumberRef representing a system-defined identifier
-	 for the output destination.  This is the identifier to be used when setting the destination.
-	 Key = kAudioSession_OutputDestinationKey_Description; value is a CFStringRef description of the output 
-	 destination suitable for displaying in a user interface. 
-	 @constant       kAudioSessionProperty_InputSource
-	 Available with iOS 5.0 or greater
-	 For use with certain accessories, such as some USB audio devices, that support input source selection. 
-	 A CFNumberRef value that specifies the input source to be selected.  The value must be one of the 
-	 IDs provided by the kAudioSession_InputSourceKey_ID as part of the data associated with 
-	 kAudioSessionProperty_InputSources.
-	 @constant       kAudioSessionProperty_OutputDestination
-	 Available with iOS 5.0 or greater
-	 For use with certain accessories, such as some USB audio devices, that support output destination selection.
-	 A CFNumberRef value that specifies the output destination to be selected.  The value must be one 
-	 of the IDs provided by the kAudioSession_OutputDestinationKey_ID as part of the data associated with
-	 kAudioSessionProperty_OutputDestinations.
-	 @constant       kAudioSessionProperty_InputGainAvailable
-	 Available with iOS 5.0 or greater
-	 A UInt32 with a value other than zero when audio input gain is available.  Some inputs may not 
-	 provide the ability to set the input gain, so check this value before attempting to set input gain.
-	 @constant       kAudioSessionProperty_InputGainScalar
-	 Available with iOS 5.0 or greater
-	 A Float32 value defined over the range [0.0, 1.0], with 0.0 corresponding to the lowest analog 
-	 gain setting and 1.0 corresponding to the highest analog gain setting.  Attempting to set values
-	 outside of the defined range will result in the value being "clamped" to a valid input.  This is 
-	 a global input gain setting that applies to the current input source for the entire system.  
-	 When no applications are using the input gain control, the system will restore the default input
-	 gain setting for the input source.  Note that some audio accessories, such as USB devices, may 
-	 not have a default value.  This property is only valid if kAudioSessionProperty_InputGainAvailable
-	 is true.  Note that route change events represent substantive changes to the audio system. Input 
-	 gain settings are not guaranteed to persist across route changes. Application code should be aware
-	 that route change events can (and likely will) cause a change to input gain settings, and so should
-	 be prepared to reassess the state of input gain after the new route is established.
-	 @constant       kAudioSessionProperty_AudioRouteDescription 
-	 Available with iOS 5.0 or greater
-	 A CFDictionaryRef with information about the current audio route; keyed values:
-	 Key = kAudioSession_AudioRouteKey_Inputs; value is a CFArray of CFDictionaries with information about the 
-	 inputs utilitized in the current audio route.  
-	 Key = kAudioSession_AudioRouteKey_Outputs; value is a CFArray of CFDictionaries with information about the 
-	 outputs utilitized in the current audio route.
-	 Both kAudioSession_AudioRouteKey_Inputs and kAudioSession_AudioRouteKey_Outputs return a CFArray of
-	 CFDictionaries with Key = kAudioSession_AudioRouteKey_Type; value is a CFString corresponding
-	 to the input or output types documented above.
-	 */
-	enum { // typedef UInt32 AudioSessionPropertyID
-		kAudioSessionProperty_PreferredHardwareSampleRate           = 'hwsr',   // Float64          (get/set)
-		kAudioSessionProperty_PreferredHardwareIOBufferDuration     = 'iobd',   // Float32          (get/set)
-		kAudioSessionProperty_AudioCategory                         = 'acat',   // UInt32           (get/set)
-		kAudioSessionProperty_AudioRouteChange                      = 'roch',   // CFDictionaryRef  (property listener)
-		kAudioSessionProperty_CurrentHardwareSampleRate             = 'chsr',   // Float64          (get only)
-		kAudioSessionProperty_CurrentHardwareInputNumberChannels    = 'chic',   // UInt32           (get only/property listener)
-		kAudioSessionProperty_CurrentHardwareOutputNumberChannels   = 'choc',   // UInt32           (get only/property listener)
-		kAudioSessionProperty_CurrentHardwareOutputVolume           = 'chov',   // Float32          (get only/property listener)
-		kAudioSessionProperty_CurrentHardwareInputLatency           = 'cilt',   // Float32          (get only)
-		kAudioSessionProperty_CurrentHardwareOutputLatency          = 'colt',   // Float32          (get only)
-		kAudioSessionProperty_CurrentHardwareIOBufferDuration       = 'chbd',   // Float32          (get only)
-		kAudioSessionProperty_OtherAudioIsPlaying                   = 'othr',   // UInt32           (get only)
-		kAudioSessionProperty_OverrideAudioRoute                    = 'ovrd',   // UInt32           (set only)
-		kAudioSessionProperty_AudioInputAvailable                   = 'aiav',   // UInt32           (get only/property listener)
-		kAudioSessionProperty_ServerDied                            = 'died',   // UInt32           (property listener)
-		kAudioSessionProperty_OtherMixableAudioShouldDuck           = 'duck',   // UInt32           (get/set)
-		kAudioSessionProperty_OverrideCategoryMixWithOthers         = 'cmix',   // UInt32           (get, some set)
-		kAudioSessionProperty_OverrideCategoryDefaultToSpeaker      = 'cspk',   // UInt32           (get, some set)
-		kAudioSessionProperty_OverrideCategoryEnableBluetoothInput  = 'cblu',   // UInt32           (get, some set)
-		kAudioSessionProperty_InterruptionType                      = 'type',   // UInt32           (get only)
-		kAudioSessionProperty_Mode                                  = 'mode',   // UInt32           (get/set)
-		kAudioSessionProperty_InputSources                          = 'srcs',   // CFArrayRef       (get only/property listener)
-		kAudioSessionProperty_OutputDestinations                    = 'dsts',   // CFArrayRef       (get only/property listener)
-		kAudioSessionProperty_InputSource                           = 'isrc',   // CFNumberRef      (get/set)
-		kAudioSessionProperty_OutputDestination                     = 'odst',   // CFNumberRef      (get/set)
-		kAudioSessionProperty_InputGainAvailable                    = 'igav',   // UInt32           (get only/property listener)
-		kAudioSessionProperty_InputGainScalar                       = 'igsc',   // Float32          (get/set/property listener)
-		kAudioSessionProperty_AudioRouteDescription                 = 'crar'   // CFDictionaryRef  (get only)
-	};
-    
-	//==================================================================================================
-#pragma mark -
-#pragma mark Callbacks
-	/*!
-	 @typedef        AudioSessionInterruptionListener
-	 @abstract       A function to be called when an interruption begins or ends.
-	 @discussion     AudioSessionInterruptionListener has to be provided by client applications in the
-	 AudioSessionInitialize function.  It will be called when an interruption begins or ends.
-	 @param          inClientData
-	 The client user data to use when calling the listener.
-	 @param          inInterruptionState
-	 Indicates if the interruption begins (kAudioSessionBeginInterruption)
-	 or ends (kAudioSessionEndInterruption)
-	 */
-	typedef void (*AudioSessionInterruptionListener)(
-													 void *                  inClientData,
-													 UInt32                  inInterruptionState);
-	
-	/*!
-	 @typedef        AudioSessionPropertyListener
-	 @abstract       A function to be executed when a property changes.
-	 @discussion     AudioSessionPropertyListener may be provided by client application to be
-	 called when a property changes.
-	 @param          inClientData
-	 The client user data to use when calling the listener.
-	 @param          inID
-	 The AudioSession property that changed
-	 @param          inDataSize
-	 The size of the payload
-	 @param          inData
-	 The payload of the property that changed (see data type for each property)
-	 */
-	typedef void (*AudioSessionPropertyListener)(
-												 void *                  inClientData,
-												 AudioSessionPropertyID	inID,
-												 UInt32                  inDataSize,
-												 const void *            inData);
-	
-	//==================================================================================================
-#pragma mark -
-#pragma mark    AudioSession Functions
-	
-	/*!
-	 @functiongroup  AudioSession
-	 */
-	
-	/*!
-	 @function       AudioSessionInitialize
-	 @abstract       Initialize the AudioSession.
-	 @discussion     This function has to be called once before calling any other
-	 AudioSession functions.
-	 @param          inRunLoop
-	 A CFRunLoopRef indicating the desired run loop the interruption routine should
-	 be run on. Pass NULL to use the main run loop.
-	 @param          inRunLoopMode
-	 A CFStringRef indicating the run loop mode for the runloop where the
-	 completion routine will be executed. Pass NULL to use kCFRunLoopDefaultMode.
-	 @param          inInterruptionListener
-	 An AudioSessionInterruptionListener to be called when the AudioSession
-	 is interrupted.
-	 @param          inClientData
-	 The client user data to use when calling the interruption listener.
-	 */
-	extern OSStatus
-	AudioSessionInitialize(             CFRunLoopRef                        inRunLoop, 
-						   CFStringRef                         inRunLoopMode, 
-						   AudioSessionInterruptionListener    inInterruptionListener, 
-						   void                                *inClientData)              
-	API_DEPRECATED("no longer supported", ios(2.0, 7.0), macCatalyst(14.0, 14.0)) API_UNAVAILABLE(macos) __WATCHOS_PROHIBITED __TVOS_PROHIBITED;
-	
-	/*!
-	 @function       AudioSessionSetActive
-	 @abstract       Activate or deactivate the AudioSession.
-	 @discussion     Call this function with active set to true to activate this AudioSession (interrupt
-	 the currently active AudioSession).
-	 Call this function with active set to false to deactivate this AudioSession (allow
-	 another interrupted AudioSession to resume).
-	 When active is true this call may fail if the currently active AudioSession has a higher priority.
-	 @param          active
-	 A Boolean indicating if you want to make this AudioSession active or inactive.
-	 */
-	extern OSStatus
-	AudioSessionSetActive(              Boolean                             active)                     
-	API_DEPRECATED("no longer supported", ios(2.0, 7.0), macCatalyst(14.0, 14.0)) API_UNAVAILABLE(macos) __WATCHOS_PROHIBITED __TVOS_PROHIBITED;
-	
-	//==================================================================================================
-#pragma mark    AudioSessionActivationFlags for AudioSessionSetActiveWithFlags
-    
-	/*!
-	 @enum           Flags for AudioSessionSetActiveWithFlags
-	 @abstract       These are valid bitmap flags that may be combined and passed to AudioSessionSetActiveWithFlags
-	 to refine this routine's behavior.
-	 @constant       kAudioSessionSetActiveFlag_NotifyOthersOnDeactivation
-	 Notify an interrupted app that the interruption has ended and it may resume playback. Only
-	 valid on session deactivation.
-	 */
-	enum {
-		kAudioSessionSetActiveFlag_NotifyOthersOnDeactivation       = (1 << 0)  //  0x01
-	};
-    
-	/*!
-	 @function       AudioSessionSetActiveWithFlags
-	 @abstract       Same functionality as AudioSessionSetActive, with an additional flags parameter for 
-	 refining behavior.
-	 @discussion     Call this function with active set to true to activate this AudioSession (interrupt
-	 the currently active AudioSession).
-	 Call this function with active set to false to deactivate this AudioSession (allow
-	 another interrupted AudioSession to resume).
-	 Pass in one or more flags to refine the behavior during activation or deactivation.
-	 When active is true this call may fail if the currently active AudioSession has a 
-	 higher priority.
-	 @param          active
-	 A Boolean indicating if you want to make this AudioSession active or inactive.
-	 @param          inFlags
-	 A bitmap containing one or more flags from the AudioSessionActivationFlags enum.
-	 */
-	extern OSStatus
-	AudioSessionSetActiveWithFlags(     Boolean                             active,
-								   UInt32                              inFlags)                    
-	API_DEPRECATED("no longer supported", ios(4.0, 7.0), macCatalyst(14.0, 14.0)) API_UNAVAILABLE(macos) __WATCHOS_PROHIBITED __TVOS_PROHIBITED;
-	
-	/*!
-	 @function       AudioSessionGetProperty
-	 @abstract       Get the value of a property.
-	 @discussion     This function can be called to get the value for a property of the AudioSession.
-	 Valid properties are listed in an enum above.
-	 @param          inID
-	 The AudioSessionPropertyID for which we want to get the value.
-	 @param          ioDataSize
-	 The size of the data payload.
-	 On entry it should contain the size of the memory pointed to by outData.
-	 On exit it will contain the actual size of the data.
-	 @param          outData
-	 The data for the property will be copied here.
-	 @return         kAudioSessionNoError if the operation was successful.  If the property is a
-	 write-only property or only available by way of property listeners, 
-	 kAudioSessionUnsupportedPropertyError will be returned.  Other error codes 
-	 listed under AudioSession Error Constants also apply to this function.
-	 */
-	extern OSStatus
-	AudioSessionGetProperty(            AudioSessionPropertyID              inID,
-							UInt32                              *ioDataSize,
-							void                                *outData)                   
-	API_DEPRECATED("no longer supported", ios(2.0, 7.0), macCatalyst(14.0, 14.0)) API_UNAVAILABLE(macos) __WATCHOS_PROHIBITED __TVOS_PROHIBITED;
-	
-	/*!
-	 @function       AudioSessionSetProperty
-	 @abstract       Set the value of a property.
-	 @discussion     This function can be called to set the value for a property of the AudioSession.
-	 Valid properties are listed in an enum above.
-	 @param          inID
-	 The AudioSessionPropertyID for which we want to set the value.
-	 @param          inDataSize
-	 The size of the data payload.
-	 @param          inData
-	 The data for the property we want to set.
-	 @return         kAudioSessionNoError if the operation was successful.  If the property is a
-	 read-only property or an invalid property value is passed in, 
-	 kAudioSessionUnsupportedPropertyError will be returned.  Other error codes 
-	 listed under AudioSession Error Constants also apply to 
-	 this function.
-	 */
-	extern OSStatus
-	AudioSessionSetProperty(            AudioSessionPropertyID              inID,
-							UInt32                              inDataSize,
-							const void                          *inData)                    
-	API_DEPRECATED("no longer supported", ios(2.0, 7.0), macCatalyst(14.0, 14.0)) API_UNAVAILABLE(macos) __WATCHOS_PROHIBITED __TVOS_PROHIBITED;
-	
-	/*!
-	 @function       AudioSessionGetPropertySize
-	 @abstract       Get the size of the payload for a property.
-	 @discussion     This function can be called to get the size for the payload of a property.
-	 Valid properties are listed in an enum above.
-	 @param          inID
-	 The AudioSessionPropertyID for which we want to get the size of the payload.
-	 @param          outDataSize
-	 The size of the data payload will be copied here.
-	 */
-	extern OSStatus
-	AudioSessionGetPropertySize(        AudioSessionPropertyID              inID,
-								UInt32                              *outDataSize)               
-	API_DEPRECATED("no longer supported", ios(2.0, 7.0), macCatalyst(14.0, 14.0)) API_UNAVAILABLE(macos) __WATCHOS_PROHIBITED __TVOS_PROHIBITED;
-	
-	/*!
-	 @function       AudioSessionAddPropertyListener
-	 @abstract       Add a property listener.
-	 @discussion     This function can be used to add a listener to be called when a property changes.
-	 If a listener and user data already exist for this property, they will be replaced.
-	 Valid properties are listed above.
-	 @param          inID
-	 The AudioSessionPropertyID for which we want to set a listener.
-	 @param          inProc
-	 The listener to be called when the property changes.
-	 @param          inClientData
-	 The client user data to use when calling the listener.
-	 @return         kAudioSessionNoError if the operation was successful.  If the property does
-	 not support listeners, kAudioSessionUnsupportedPropertyError will be returned.  
-	 Other error codes listed under AudioSession Error Constants also apply to 
-	 this function.
-	 */
-	extern OSStatus
-	AudioSessionAddPropertyListener(    AudioSessionPropertyID              inID,
-                                    AudioSessionPropertyListener        inProc,
-                                    void                                *inClientData)              
-	API_DEPRECATED("no longer supported", ios(2.0, 7.0), macCatalyst(14.0, 14.0)) API_UNAVAILABLE(macos) __WATCHOS_PROHIBITED __TVOS_PROHIBITED;
-	
-	/*!
-	 @function       AudioSessionRemovePropertyListener
-	 @abstract       see AudioSessionRemovePropertyListenerWithUserData
-	 @discussion     see AudioSessionRemovePropertyListenerWithUserData
-	 */
-	extern OSStatus
-	AudioSessionRemovePropertyListener(	AudioSessionPropertyID          inID)                           
-	API_DEPRECATED("no longer supported", ios(2.0, 2.0), macCatalyst(14.0, 14.0)) API_UNAVAILABLE(macos) __WATCHOS_PROHIBITED __TVOS_PROHIBITED;
-	
-	/*!
-	 @function       AudioSessionRemovePropertyListener
-	 @abstract       Remove a property listener.
-	 @discussion     This function can be called to remove the listener for a property. The caller
-	 provides the same proc and user data that was used to add the listener. This ensures
-	 that there can be more than one listener established for a given property ID,
-	 and each listener can be removed as requested.
-	 Valid properties are listed above.
-	 @param          inID
-	 The AudioSessionPropertyID for which we want to remove the listener.
-	 @param          inProc
-	 The proc that was used to add the listener that needs to be removed.
-	 @param          inClientData
-	 The client data that was used to add the listener that needs to be removed.
-	 @return         kAudioSessionNoError if the operation was successful.  If the property does
-	 not support listeners, kAudioSessionUnsupportedPropertyError will be returned.  
-	 Other error codes listed under AudioSession Error Constants also apply to 
-	 this function.
-	 */
-	extern OSStatus
-	AudioSessionRemovePropertyListenerWithUserData(	AudioSessionPropertyID          inID,
-												   AudioSessionPropertyListener    inProc,
-												   void                            *inClientData)              
-	API_DEPRECATED("no longer supported", ios(2.1, 7.0), macCatalyst(14.0, 14.0)) API_UNAVAILABLE(macos) __WATCHOS_PROHIBITED __TVOS_PROHIBITED;
-	
-#pragma mark -
-#pragma mark Deprecated
-	
-	/*!
-	 @enum           AudioSession audio categories states
-	 @abstract       These two session categories are deprecated in iOS 3.0 or later
-	 @constant       kAudioSessionCategory_UserInterfaceSoundEffects
-	 use kAudioSessionCategory_AmbientSound
-	 @constant       kAudioSessionCategory_LiveAudio 
-	 use kAudioSessionCategory_MediaPlayback
-	 */
-	enum {
-		kAudioSessionCategory_UserInterfaceSoundEffects  = 'uifx',
-		kAudioSessionCategory_LiveAudio                  = 'live'
-	};
-	
-	/*!
-	 @enum           AudioSession audio categories states
-	 @abstract       Deprecated AudioSession properties
-	 @constant       kAudioSessionProperty_AudioRoute 
-	 Deprecated in iOS 5.0; Use kAudioSessionProperty_AudioRouteDescription 
-	 */
-	enum {
-		kAudioSessionProperty_AudioRoute                            = 'rout',   // CFStringRef      (get only)        
-	};
-	
-	// deprecated dictionary keys
-    
-	// Deprecated in iOS 5.0; Use kAudioSession_AudioRouteChangeKey_PreviousRouteDescription instead    
-#define kAudioSession_AudioRouteChangeKey_OldRoute  "OutputDeviceDidChange_OldRoute"
-	//==================================================================================================
-
-#ifdef __cplusplus
-}
-#endif
-
-#endif /* __AudioSession_h__ */
-
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AudioToolbox.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AudioToolbox.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AudioToolbox.h	2020-08-21 12:58:12.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AudioToolbox.h	2020-08-10 13:39:33.000000000 -0400
@@ -27,7 +27,6 @@
 #include <AudioToolbox/AudioServices.h>
 #include <AudioToolbox/AudioUnitParameters.h>
 #include <AudioToolbox/AudioUnitProperties.h>
-#include <AudioToolbox/AudioWorkInterval.h>
 #include <AudioToolbox/CAFFile.h>
 #include <AudioToolbox/CAShow.h>
 #include <AudioToolbox/ExtendedAudioFile.h>
@@ -35,7 +34,7 @@
 #include <AudioToolbox/MusicPlayer.h>
 
 #if !TARGET_OS_IPHONE
-	// macOS only
+	// OS X only
 	#include <AudioToolbox/AudioFileComponent.h>
 	#include <AudioToolbox/AudioUnitUtilities.h>
 	#include <AudioToolbox/AUMIDIController.h>
@@ -43,16 +42,12 @@
 #endif
 
 #ifdef __OBJC2__
-	// iOS (all architectures), macOS 64-bit only
+	// iOS (all architectures), OS X 64-bit only
 	#import <AudioToolbox/AUAudioUnit.h>
 	#import <AudioToolbox/AUAudioUnitImplementation.h>
 	#import <AudioToolbox/AUParameters.h>
 #endif
 
-#if TARGET_OS_OSX || TARGET_OS_IOS
-	#include <AudioToolbox/AudioSession.h>
-#endif
-
 /*!	@mainpage
 
 	@section section_intro			Introduction
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AudioUnit.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AudioUnit.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AudioUnit.h	2020-08-13 09:32:58.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AudioUnit.h	2020-06-15 22:37:36.000000000 -0400
@@ -1,4 +1,4 @@
-#if (defined(__USE_PUBLIC_HEADERS__) && __USE_PUBLIC_HEADERS__) || (defined(USE_AUDIOTOOLBOX_PUBLIC_HEADERS) && USE_AUDIOTOOLBOX_PUBLIC_HEADERS) || !__has_include(<AudioToolboxCore/AudioUnit.h>)
+#if (defined(USE_AUDIOTOOLBOX_PUBLIC_HEADERS) && USE_AUDIOTOOLBOX_PUBLIC_HEADERS) || !__has_include(<AudioToolboxCore/AudioUnit.h>)
 /*!
 	@file		AudioUnit.h
  	@framework	AudioToolbox.framework
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AudioUnitCarbonView.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AudioUnitCarbonView.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AudioUnitCarbonView.h	2020-08-13 13:16:37.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AudioUnitCarbonView.h	2020-08-10 13:39:32.000000000 -0400
@@ -138,7 +138,7 @@
 /*!
 	@function	AudioUnitCarbonViewSetEventListener
 	@abstract	Add an event listener to the carbon view.
-	@deprecated	in macOS version 10.4
+	@deprecated	in Mac OS X version 10.4
 	@discussion	Use the AUEventListener functions in <AudioToolbox/AudioUnitUtilities.h> instead.
 	
 	@param		inView
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AudioUnitParameters.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AudioUnitParameters.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AudioUnitParameters.h	2020-08-13 13:16:37.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AudioUnitParameters.h	2020-08-10 13:39:32.000000000 -0400
@@ -1,4 +1,4 @@
-#if (defined(__USE_PUBLIC_HEADERS__) && __USE_PUBLIC_HEADERS__) || (defined(USE_AUDIOTOOLBOX_PUBLIC_HEADERS) && USE_AUDIOTOOLBOX_PUBLIC_HEADERS) || !__has_include(<AudioToolboxCore/AudioUnitParameters.h>)
+#if (defined(USE_AUDIOTOOLBOX_PUBLIC_HEADERS) && USE_AUDIOTOOLBOX_PUBLIC_HEADERS) || !__has_include(<AudioToolboxCore/AudioUnitParameters.h>)
 /*!
 	@file		AudioUnitParameters.h
  	@framework	AudioToolbox.framework
@@ -59,7 +59,7 @@
 ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~ */
 
 /* ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
-The following sections specify the parameter IDs for the audio units included in macOS.
+The following sections specify the parameter IDs for the audio units included in Mac OS X.
 Host applications can use these IDs to directly address these parameters without first discovering 
 them through the AUParameterInfo mechanism (see the AudioUnitProperties.h header file)
 
@@ -103,7 +103,7 @@
     kSpatialMixerParam_Azimuth		= 0,
     
     // Input, Degrees, -90->90, 0
-    kSpatialMixerParam_Elevation	= 1,
+    kSpatialMixerParam_Elevation		= 1,
     
     // Input, Metres, 0->10000, 0
     kSpatialMixerParam_Distance		= 2,
@@ -137,16 +137,7 @@
     // Input, Lowpass filter attenuation at 5KHz :		decibels -100.0dB -> 0.0dB, 0.0dB
     // smaller values make direct sound more muffled; a value of 0.0 indicates no filtering
     // Obstruction is a filter applied to the "direct" part of the sound (so is post reverb send)
-    kSpatialMixerParam_ObstructionAttenuation = 11,
-    
-    // Global, Degrees, -180->180, 0
-    kSpatialMixerParam_HeadYaw        = 19,
-    
-    // Global, Degrees, -90->90, 0
-    kSpatialMixerParam_HeadPitch      = 20,
-    
-    // Global, Degrees, -180->180, 0
-    kSpatialMixerParam_HeadRoll       = 21
+    kSpatialMixerParam_ObstructionAttenuation = 11
 };
     
 // Reverb parameters applicable to AUSpatialMixer
@@ -549,12 +540,6 @@
 	kDelayParam_LopassCutoff	 		= 3
 };
 
-// Parameters for the AUSampleDelay unit
-CF_ENUM(AudioUnitParameterID) {
-		// Global, Samples, 0->(SampleRate), 0
-	kSampleDelayParam_DelayFrames 		= 0
-};
-
 // Parameters for the AUNBandEQ unit
 // Note that the parameter IDs listed correspond to band 0 (zero) of the unit. The parameter IDs for
 // higher bands can be obtained by adding the zero-indexed band number to the corresponding band 0
@@ -583,8 +568,8 @@
 };
 
 /*!
- @enum		AUNBandEQ filter types
- @brief		Constants available as values for the kAUNBandEQParam_FilterType parameter defined above
+ @enum			AUNBandEQ filter types
+ @discussion		Constants available as values for the kAUNBandEQParam_FilterType parameter defined above
  
  @constant		kAUNBandEQFilterType_Parametric
  Parametric filter based on Butterworth analog prototype. Uses parameterization where
@@ -656,7 +641,8 @@
  - kAUNBandEQParam_Frequency (center frequency)
  - kAUNBandEQParam_Gain (shelf gain)
  - kAUNBandEQParam_Bandwidth
-*/
+ 
+ */
 CF_ENUM(long) {
 	kAUNBandEQFilterType_Parametric 						= 0,
 	kAUNBandEQFilterType_2ndOrderButterworthLowPass			= 1,
@@ -934,7 +920,7 @@
 		// Global, dB, -120->40, 0
 	kMusicDeviceParam_ReverbVolume	= 2
 };
-// In macOS v10.5, the DLSMusicDevice audio unit does not report parameters in the Group scope.
+// In Mac OS X v10.5, the DLSMusicDevice audio unit does not report parameters in the Group scope.
 // However, parameter values can be set in Group scope that correspond to controller values defined  
 // by the MIDI specification. This includes the standard MIDI Controller values (such as Volume and
 // Mod Wheel) as well as MIDI status messages (such as Pitch Bend and Channel Pressure) and the 
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AudioUnitProperties.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AudioUnitProperties.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AudioUnitProperties.h	2020-08-21 12:58:11.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AudioUnitProperties.h	2020-08-10 13:39:32.000000000 -0400
@@ -1,4 +1,4 @@
-#if (defined(__USE_PUBLIC_HEADERS__) && __USE_PUBLIC_HEADERS__) || (defined(USE_AUDIOTOOLBOX_PUBLIC_HEADERS) && USE_AUDIOTOOLBOX_PUBLIC_HEADERS) || !__has_include(<AudioToolboxCore/AudioUnitProperties.h>)
+#if (defined(USE_AUDIOTOOLBOX_PUBLIC_HEADERS) && USE_AUDIOTOOLBOX_PUBLIC_HEADERS) || !__has_include(<AudioToolboxCore/AudioUnitProperties.h>)
 /*!
 	@file		AudioUnitProperties.h
  	@framework	AudioToolbox.framework
@@ -52,7 +52,6 @@
 #define AudioToolbox_AudioUnitProperties_h
 
 #include <AudioToolbox/AUComponent.h>
-#include <os/workgroup.h>
 
 CF_ASSUME_NONNULL_BEGIN
 
@@ -65,36 +64,26 @@
 
 /*!
     @enum           Audio Unit scope types
-    @abstract       The scope IDs for audio units define basic roles and contexts for an audio
-				    unit's state.
+    @abstract       The scope IDs for audio units define basic roles and contexts for an audio unit's state.
     @discussion		Each scope is a discrete context. Apple reserves scope IDs from 0 through 1024.
 
-	@constant		kAudioUnitScope_Global
-						The context for audio unit characteristics that apply to the audio unit as a
-						whole.
-	@constant		kAudioUnitScope_Input
-						The context for audio data coming into an audio unit.
-	@constant		kAudioUnitScope_Output
-						The context for audio data leaving an audio unit.
-	@constant		kAudioUnitScope_Group
-						A context specific to the control scope of parameters (for instance, MIDI
-						Channels is an example of this scope)
-	@constant		kAudioUnitScope_Part
-						A distinct rendering context. For instance a single timbre in a
-						multi-timbral instrument, a single loop in a multi looping capable looper
-						unit, etc.
-	@constant		kAudioUnitScope_Note
-						A scope that can be used to apply changes to an individual note. The
-						elementID used with this scope is the unique note ID returned from a started
-						note (see MusicDeviceStartNote)
-	@constant		kAudioUnitScope_Layer
-						A context which functions as a layer within a part and allows grouped
-						control of LayerItem-scope parameters. An example is the percussive attack
-						layer for an electric organ instrument.
-	@constant		kAudioUnitScope_LayerItem
-						A scope which represents an individual element within a particular Layer
-						scope. The individual sample zones, envelope generators, and filters within
-						a synth are examples of this.
+	@constant		kAudioUnitScope_Global	The context for audio unit characteristics that apply to the audio unit as a 
+											whole
+	@constant		kAudioUnitScope_Input	The context for audio data coming into an audio unit
+	@constant		kAudioUnitScope_Output	The context for audio data leaving an audio unit
+	@constant		kAudioUnitScope_Group	A context specific to the control scope of parameters (for instance, 
+											MIDI Channels is an example of this scope)
+	@constant		kAudioUnitScope_Part	A distinct rendering context. For instance a single timbre in a multi-timbral 
+											instrument, a single loop in a multi looping capable looper unit, etc.
+	@constant		kAudioUnitScope_Note	A scope that can be used to apply changes to an individual note. The 
+											elementID used with this scope is the unique note ID returned from
+											a started note (see MusicDeviceStartNote)
+	@constant		kAudioUnitScope_Layer	A context which functions as a layer within a part and allows
+											grouped control of LayerItem-scope parameters.
+											An example is the percussive attack layer for an electric organ instrument
+	@constant		kAudioUnitScope_LayerItem	A scope which represents an individual element within a particular Layer scope.
+											The individual sample zones, envelope generators, and filters within a synth are
+											examples of this.
 */
 CF_ENUM(AudioUnitScope) {
 	kAudioUnitScope_Global		= 0,
@@ -757,24 +746,12 @@
 						parameters, via this property. The size of the array passed to
 						AudioUnitGetProperty controls the number of AudioUnitParameter values
 						returned.
-
     @constant       kAudioUnitProperty_SupportsMPE
                         Scope:          Global
                         Value Type:     UInt32
                         Access:         read
                         
                         Indicates whether an audio unit supports Multi-dimensional Polyphonic Expression.
-
-	@constant		kAudioUnitProperty_RenderContextObserver
-						Scope:			Global
-						Value Type:		AURenderContextObserver
-						Access:			read-only
-						
-						Audio Units which create auxiliary realtime rendering threads should
-						implement this property to return a block which will be called by the OS
-						when the render context changes. Audio Unit hosts must not attempt to
-						interact with the AudioUnit through this block; it is for the exclusive use
-						of the OS.
 */
 CF_ENUM(AudioUnitPropertyID)
 {
@@ -820,9 +797,7 @@
 	kAudioUnitProperty_RequestViewController		= 56,
 	kAudioUnitProperty_ParametersForOverview		= 57,
 	kAudioUnitProperty_SupportsMPE					= 58,
-	kAudioUnitProperty_RenderContextObserver
-		__SWIFT_UNAVAILABLE_MSG("Swift is not supported for use with audio realtime threads")
-													= 60,
+
 #if !TARGET_OS_IPHONE
 	kAudioUnitProperty_FastDispatch					= 5,
 	kAudioUnitProperty_SetExternalBuffer			= 15,
@@ -927,42 +902,38 @@
     @var            destInputNumber
 						The destination audio unit's input element to be used in the connection						
 */
-struct AudioUnitConnection {
+typedef struct AudioUnitConnection {
 	AudioUnit __nullable	sourceAudioUnit;
 	UInt32					sourceOutputNumber;
 	UInt32					destInputNumber;
-};
-typedef struct AudioUnitConnection AudioUnitConnection;
+} AudioUnitConnection;
 
 /*!
 	@struct			AUChannelInfo
 	@abstract		Define an audio unit's channel handling capabilities
 */
-struct AUChannelInfo {
+typedef struct AUChannelInfo {
 	SInt16		inChannels;
 	SInt16		outChannels;
-};
-typedef struct AUChannelInfo AUChannelInfo;
+} AUChannelInfo;
 
 /*!
 	@struct			AudioUnitExternalBuffer
 	@abstract		Allow a host to tell an audio unit to use the provided memory for its input callback
 */
-struct AudioUnitExternalBuffer {
+typedef struct AudioUnitExternalBuffer {
 	Byte *		buffer;
 	UInt32		size;
-};
-typedef struct AudioUnitExternalBuffer AudioUnitExternalBuffer;
+} AudioUnitExternalBuffer;
 
 /*!
 	@struct			AURenderCallbackStruct
 	@abstract		Used by a host when registering a callback with the audio unit to provide input
 */
-struct AURenderCallbackStruct {
+typedef struct AURenderCallbackStruct {
 	AURenderCallback __nullable	inputProc;
 	void * __nullable			inputProcRefCon;
-};
-typedef struct AURenderCallbackStruct AURenderCallbackStruct;
+} AURenderCallbackStruct;
 
 /*!
 	@struct			AUPreset
@@ -973,11 +944,10 @@
 	@var  			presetName
 						If a factory preset, the name of the specified factory preset
 */
-struct AUPreset {
+typedef struct AUPreset {
 	SInt32					presetNumber;
 	CFStringRef	__nullable	presetName;
-};
-typedef struct AUPreset AUPreset;
+} AUPreset;
 
 /*!
 	@enum			RenderQuality
@@ -1014,11 +984,11 @@
 					If fewer than kNumberOfResponseFrequencies are needed, then the first unused bin should be marked with 
 					a negative frequency.
 */
-struct AudioUnitFrequencyResponseBin {
+typedef struct AudioUnitFrequencyResponseBin
+{
 	Float64		mFrequency;
 	Float64		mMagnitude;
-};
-typedef struct AudioUnitFrequencyResponseBin AudioUnitFrequencyResponseBin;
+} AudioUnitFrequencyResponseBin;
 
 /*!
 	@typedef		HostCallback_GetBeatAndTempo
@@ -1139,25 +1109,23 @@
 	@discussion
 		Any callback can be NULL.
 */
-struct HostCallbackInfo {
+typedef struct HostCallbackInfo {
 	void * __nullable									hostUserData;
 	HostCallback_GetBeatAndTempo __nullable				beatAndTempoProc;
     HostCallback_GetMusicalTimeLocation __nullable		musicalTimeLocationProc;
 	HostCallback_GetTransportState __nullable			transportStateProc;
 	HostCallback_GetTransportState2 __nullable			transportStateProc2;
-};
-typedef struct HostCallbackInfo HostCallbackInfo;
+} HostCallbackInfo;
 
 /*!
 	@struct			AUDependentParameter
 	@abstract		Used to represent a dependent parameter that can change as a result of its parent meta-parameter
 					changing
 */
-struct AUDependentParameter {
+typedef struct AUDependentParameter {
 	AudioUnitScope			mScope;
 	AudioUnitParameterID	mParameterID;
-};
-typedef struct AUDependentParameter AUDependentParameter;
+} AUDependentParameter;
 
 
 #if !TARGET_OS_IPHONE
@@ -1169,21 +1137,19 @@
 	@var  			mCocoaAUViewClass
 						Contains the names of the classes that implements the required protocol (AUCocoaUIBase). This class is a view factory that creates the NSView object that is the AudioUnit view.
 */
-struct AudioUnitCocoaViewInfo {
+typedef struct AudioUnitCocoaViewInfo {
 	CFURLRef	mCocoaAUViewBundleLocation;
 	CFStringRef	__nonnull mCocoaAUViewClass[1];
-};
-typedef struct AudioUnitCocoaViewInfo AudioUnitCocoaViewInfo;
+} AudioUnitCocoaViewInfo;
 
 /*!
 	@struct			AUHostVersionIdentifier
 	@abstract		Used to describe the name and version of the audio unit's host
 */
-struct AUHostVersionIdentifier {
+typedef struct AUHostVersionIdentifier {
 	CFStringRef 		hostName;	
 	UInt32				hostVersion;
-};
-typedef struct AUHostVersionIdentifier AUHostVersionIdentifier;
+} AUHostVersionIdentifier;
 #endif //!TARGET_OS_IPHONE
 
 /*!
@@ -1207,22 +1173,20 @@
 	@abstract		Set by host application to provide the callback and user data for an audio 
 					unit that provides MIDI output
 */
-struct AUMIDIOutputCallbackStruct {
+typedef struct AUMIDIOutputCallbackStruct {
 	AUMIDIOutputCallback	midiOutputCallback;
 	void * __nullable		userData;
-};
-typedef struct AUMIDIOutputCallbackStruct AUMIDIOutputCallbackStruct;
+} AUMIDIOutputCallbackStruct;
 
 /*!
 	@struct			AUInputSamplesInOutputCallbackStruct
 	@abstract		Used by a host when registering a callback with an audio unit, to provide 
 					input-to-output samples mapping
 */
-struct AUInputSamplesInOutputCallbackStruct {
+typedef struct AUInputSamplesInOutputCallbackStruct {
 	AUInputSamplesInOutputCallback		inputToOutputCallback;
 	void * __nullable					userData;
-};
-typedef struct AUInputSamplesInOutputCallbackStruct AUInputSamplesInOutputCallbackStruct;
+} AUInputSamplesInOutputCallbackStruct;
 
 
 /*!
@@ -1234,50 +1198,12 @@
 	@var  			historyDurationInSeconds
 						This is the duration in seconds of history that should be plotted.
 */
-struct AudioUnitParameterHistoryInfo {
+typedef struct AudioUnitParameterHistoryInfo
+{
 	Float32		updatesPerSecond;
 	Float32		historyDurationInSeconds;
-};
-typedef struct AudioUnitParameterHistoryInfo AudioUnitParameterHistoryInfo;
-
-/*!
-	@struct			AudioUnitRenderContext
-	@abstract		Informs an AudioUnit of the thread context in which it is about to be rendered.
-	
-	See AURenderContextObserver.
-*/
-struct AudioUnitRenderContext {
-	os_workgroup_t __nullable		workgroup;
-	uint32_t						reserved[6]; // must be zero
-} __SWIFT_UNAVAILABLE_MSG("Swift is not supported for use with audio realtime threads");
-
-typedef struct AudioUnitRenderContext AudioUnitRenderContext
-	__SWIFT_UNAVAILABLE_MSG("Swift is not supported for use with audio realtime threads");
-
-/*!
-	@typedef	AURenderContextObserver
-	@brief		Block which is called to inform an audio unit of the next render cycle's thread
-				context.
-
-	If an Audio Unit auxiliary rendering thread has realtime priority, and it operates in parallel
-	with the thread calling AudioUnitRender (v2) or AUAudioUnit.internalRenderBlock (v3), then the
-	plug-in should implement kAudioUnitProperty_RenderContextObserver (v2) or
-	AUAudioUnit.renderContextObserver (v3), to return a block with this signature.
-
-	The system will fetch and cache this block (if implemented) when the Audio Unit is opened. It
-	will call the block from the render thread, immediately before any render request which is in a
-	context (workgroup) differing from the previous one.
-	
-	In this block, the plug-in should prepare any realtime auxiliary rendering threads operating in
-	parallel with the render request to leave the workgroup they previously joined, if any, and join
-	the new workgroup, if non-null. The new workgroup may be null in the case of a non-realtime
-	render context, or a realtime thread which is not part of any workgroup. See
-	os_workgroup_join() and os_workgroup_leave() 
+} AudioUnitParameterHistoryInfo;
 
-	For further background, see <AudioToolbox/AudioWorkInterval.h>.
-*/
-typedef void (^AURenderContextObserver)(const AudioUnitRenderContext *context)
-	__SWIFT_UNAVAILABLE_MSG("Swift is not supported for use with audio realtime threads");
 
 //=====================================================================================================================
 #pragma mark - Parameter Definitions
@@ -1451,34 +1377,31 @@
 	@var  			name
 						UNUSED - set to zero - UTF8 encoded C string (originally). 
 	@var  			unitName
-						Only valid if kAudioUnitParameterUnit_CustomUnit is set. If kAudioUnitParameterUnit_CustomUnit
+						only valid if kAudioUnitParameterUnit_CustomUnit is set. If kAudioUnitParameterUnit_CustomUnit
 						is set, this field must contain a valid CFString.
 	@var  			clumpID
-						Only valid if kAudioUnitParameterFlag_HasClump is set.
+						only valid if kAudioUnitParameterFlag_HasClump
 	@var  			cfNameString
-						Only valid if kAudioUnitParameterFlag_HasCFNameString i set.
+						only valid if kAudioUnitParameterFlag_HasCFNameString
 	@var  			unit				
-						If the "unit" field contains a value not in the enum above, then assume 
+						if the "unit" field contains a value not in the enum above, then assume 
 						kAudioUnitParameterUnit_Generic
 	@var  			minValue
-						The parameter's minimum value.
 	@var  			maxValue
-						The parameter's maximum value.
 	@var  			defaultValue
-						The parameter's default value.
 	@var  			flags
-						Due to some vagaries about the ways in which Parameter's CFNames have been
-						described, it was necessary to add a flag:
-						kAudioUnitParameterFlag_CFNameRelease. In normal usage a parameter name is
-						essentially a static object, but sometimes an audio unit will generate
-						parameter names dynamically.. As these are expected to be CFStrings, in that
-						case the host should release those names when it is finished with them, but
-						there was no way to communicate this distinction in behavior. Thus, if an
-						audio unit will (or could) generate a name dynamically, it should set this
-						flag in the parameter's info. The host should check for this flag, and if
-						present, release the parameter name when it is finished with it.
+						Due to some vagaries about the ways in which Parameter's CFNames have been described, it was
+						necessary to add a flag: kAudioUnitParameterFlag_CFNameRelease
+						In normal usage a parameter name is essentially a static object, but sometimes an audio unit will 
+						generate parameter names dynamically.. As these are expected to be CFStrings, in that case
+						the host should release those names when it is finished with them, but there was no way
+						to communicate this distinction in behavior.
+						Thus, if an audio unit will (or could) generate a name dynamically, it should set this flag in 
+						the parameter's info. The host should check for this flag, and if present, release the parameter
+						name when it is finished with it.
 */
-struct AudioUnitParameterInfo {
+typedef struct AudioUnitParameterInfo
+{
 	char						name[52];
 	CFStringRef __nullable		unitName;
 	UInt32						clumpID;
@@ -1488,8 +1411,7 @@
 	AudioUnitParameterValue		maxValue;
 	AudioUnitParameterValue		defaultValue;
 	AudioUnitParameterOptions	flags;
-};
-typedef struct AudioUnitParameterInfo AudioUnitParameterInfo;
+} AudioUnitParameterInfo;
 
 /*!
 	@enum			Audio Unit Clump ID
@@ -1561,38 +1483,34 @@
 };
 
 /*!
-	@struct			AudioUnitParameterNameInfo
+	@struct			AudioUnitParameterIDName
 	@abstract		Used to provide shorter names for a specified parameter
 */
-struct AudioUnitParameterNameInfo {
+typedef struct AudioUnitParameterNameInfo {
 	AudioUnitParameterID	inID;
 	SInt32					inDesiredLength;
 	CFStringRef __nullable	outName;
-};
-typedef struct AudioUnitParameterNameInfo AudioUnitParameterNameInfo;
-typedef struct AudioUnitParameterNameInfo AudioUnitParameterIDName;
+} AudioUnitParameterIDName;
 
 /*!
 	@struct			AudioUnitParameterStringFromValue
 	@abstract		Provide a string representation of a parameter's value
 */
-struct AudioUnitParameterStringFromValue {
+typedef struct AudioUnitParameterStringFromValue {
 	AudioUnitParameterID				inParamID;
 	const AudioUnitParameterValue *		inValue;	
 	CFStringRef __nullable				outString;
-};
-typedef struct AudioUnitParameterStringFromValue AudioUnitParameterStringFromValue;
+} AudioUnitParameterStringFromValue;
 
 /*!
 	@struct			AudioUnitParameterValueFromString
 	@abstract		Provide the parameter's value for a given string representation of it
 */
-struct AudioUnitParameterValueFromString {
+typedef struct AudioUnitParameterValueFromString {
 	AudioUnitParameterID		inParamID;
 	CFStringRef					inString;
 	AudioUnitParameterValue		outValue;
-};
-typedef struct AudioUnitParameterValueFromString AudioUnitParameterValueFromString;
+} AudioUnitParameterValueFromString;
 
 
 #if AU_SUPPORT_INTERAPP_AUDIO
@@ -1675,6 +1593,21 @@
 
 #define kAudioUnitConfigurationInfo_SupportedChannelLayoutTags	"SupportedChannelLayoutTags"
 
+//=====================================================================================================================
+#pragma mark - Output Unit
+/*!
+    @enum           Output Unit Properties
+    @abstract       The collection of properties for output units
+	@constant		kAudioOutputUnitProperty_IsRunning
+	@discussion			Scope:
+						Value Type:
+						Access:
+*/
+CF_ENUM(AudioUnitPropertyID) {
+// range  (2000 -> 2999)
+	kAudioOutputUnitProperty_IsRunning				= 2001
+};
+
 #pragma mark -
 #pragma mark OS X Availability
 
@@ -1865,7 +1798,8 @@
 					they help align the structure to 64 bit size. Do not use the names of these fields in a 
 					host application. They are subject to change.
 */
-struct AUParameterMIDIMapping {
+typedef struct AUParameterMIDIMapping
+{
 	AudioUnitScope				mScope;
 	AudioUnitElement			mElement;
 	AudioUnitParameterID		mParameterID;
@@ -1877,8 +1811,8 @@
 	UInt8						reserved1; // MUST be set to zero
 	UInt8						reserved2; // MUST be set to zero
 	UInt32						reserved3; // MUST be set to zero
-};
-typedef struct AUParameterMIDIMapping AUParameterMIDIMapping;
+} AUParameterMIDIMapping;
+
 
 
 //=====================================================================================================================
@@ -1941,13 +1875,13 @@
 						Value Type:			UInt32
 						Access:				read
 						
-						The MusicDeviceStartNote and MusicDeviceStopNote APIs have been available since macOS 10.0.
+						The MusicDeviceStartNote and MusicDeviceStopNote APIs have been available since Mac OS X v10.0. 
 						However, many third-party audio units do not implement these calls. This property can
 						be used to determine if an audio unit does provide a compliant implementation. A compliant
 						audio unit will both implement the property and return !0 as the value for the property. 
 						Apple's DLSMusicDevice unit has implemented MusicDeviceStartNote and MusicDeviceStopNote
-						since macOS 10.0. The kMusicDeviceProperty_SupportsStartStopNote property was introduced
-						with macOS 10.5, so the DLSMusicDevice unit will not return an appropriate value for
+						since Mac OS X v10.0. The kMusicDeviceProperty_SupportsStartStopNote property was introduced
+						with Mac OS X v10.5, so the DLSMusicDevice unit will not return an appropriate value for
 						this property on a pre-10.5 system.
 						
 */	
@@ -2075,7 +2009,11 @@
 	kAudioUnitProperty_DistanceAttenuationData      = 3600
 } API_DEPRECATED("no longer supported", macos(10.5, 10.11)) API_UNAVAILABLE(ios, watchos, tvos);
 
-typedef struct AUDistanceAttenuationData {
+/*!
+	@struct			AUDistanceAttenuationData
+*/
+typedef struct AUDistanceAttenuationData
+{
 	UInt32	 inNumberOfPairs;
 	struct {
 		Float32	inDistance;	// 0-1000
@@ -2083,6 +2021,7 @@
 	} pairs[1]; // this is a variable length array of inNumberOfPairs elements
 } AUDistanceAttenuationData API_DEPRECATED("no longer supported", macos(10.5, 10.11)) API_UNAVAILABLE(ios, watchos, tvos);
 
+
 //=====================================================================================================================
 #pragma mark - Translation Service
 /*!
@@ -2150,52 +2089,52 @@
 							mManufacturer is a registered code to identify all plugins from the same manufacturer
 
 */
-struct AudioUnitOtherPluginDesc {
+typedef struct  AudioUnitOtherPluginDesc
+{
 	UInt32 						format;
 	AudioClassDescription		plugin;
-};
-typedef struct AudioUnitOtherPluginDesc AudioUnitOtherPluginDesc;
+} AudioUnitOtherPluginDesc;
 
 /*!
 	@struct			AudioUnitParameterValueTranslation
 	@abstract		Used to translate another plug-in's parameter values to  audio unit parameter 
 					values
 */
-struct AudioUnitParameterValueTranslation {
+typedef struct AudioUnitParameterValueTranslation 
+{
 	AudioUnitOtherPluginDesc	otherDesc;
 	UInt32						otherParamID;
 	Float32						otherValue;
 	AudioUnitParameterID		auParamID;
 	AudioUnitParameterValue		auValue;
-};
-typedef struct AudioUnitParameterValueTranslation AudioUnitParameterValueTranslation;
+} AudioUnitParameterValueTranslation;
 
 /*!
 	@struct			AudioUnitPresetMAS_SettingData
 	@discussion		AU-MAS specific structs for the data contained in the "masdata" key of an audio 
 					unit preset dictionary
 */
-struct AudioUnitPresetMAS_SettingData {
+typedef struct AudioUnitPresetMAS_SettingData
+{
 	UInt32 				isStockSetting; // zero or 1  i.e., "long bool"
 	UInt32 				settingID;
 	UInt32 				dataLen; //length of following data
 	UInt8 				data[1];
-};
-typedef struct AudioUnitPresetMAS_SettingData AudioUnitPresetMAS_SettingData;
+} AudioUnitPresetMAS_SettingData;
 
 /*!
 	@struct			AudioUnitPresetMAS_Settings
 	@discussion		See MAS documentation
 */
-struct AudioUnitPresetMAS_Settings {
+typedef struct AudioUnitPresetMAS_Settings
+{
 	UInt32 							manufacturerID;
 	UInt32 							effectID;
 	UInt32 							variantID;
 	UInt32 							settingsVersion;
 	UInt32 							numberOfSettings;
 	AudioUnitPresetMAS_SettingData 	settings[1];
-};
-typedef struct AudioUnitPresetMAS_Settings AudioUnitPresetMAS_Settings;
+} AudioUnitPresetMAS_Settings;
 
 #endif // !TARGET_OS_IPHONE
 
@@ -2233,11 +2172,10 @@
 };
 
 //=====================================================================================================================
-#pragma mark - Input/output (AUHAL / device) units
-
+#pragma mark - AUHAL and device units
 /*!
     @enum           Apple Output Property IDs
-    @abstract       The collection of property IDs for Apple input/output units.
+    @abstract       The collection of property IDs for Apple output units
 	
 	@constant		kAudioOutputUnitProperty_CurrentDevice
 	@discussion			Scope:			Global
@@ -2246,11 +2184,6 @@
 						
 						The audio device being used (or to be used) by and output device unit
 						
-	@constant		kAudioOutputUnitProperty_IsRunning
-	@discussion			Scope:			Global
-						Value Type:		UInt32
-						Access:			read-only
-
 	@constant		kAudioOutputUnitProperty_ChannelMap
 	@discussion			Scope:			Input/Output
 						Value Type:		Array of SInt32
@@ -2309,34 +2242,15 @@
 							
 							This property also applies to AUConverter. Its value defaults to 1 for AUHAL;
 							1 for other AUs.
-
-    @constant       kAudioOutputUnitProperty_OSWorkgroup
-                        Scope:          Global
-                        Value Type:     os_workgroup_t
-                        Access:         read-only
-                        					
-						Only applicable to input/output units.
-                        				
-                        For background, see <AudioToolbox/AudioWorkInterval.h>.
-                        
-                        Note that as an os_object subclass, workgroup objects are reference-counted,
-                        and that AudioUnitGetProperty returns a +1 reference, which the client
-                        is responsible for releasing when it is finished with it.
 */
 CF_ENUM(AudioUnitPropertyID) {
-// range  (2000 -> 2999)
 	kAudioOutputUnitProperty_CurrentDevice			= 2000,
-	kAudioOutputUnitProperty_IsRunning				= 2001,
 	kAudioOutputUnitProperty_ChannelMap				= 2002, // this will also work with AUConverter
 	kAudioOutputUnitProperty_EnableIO				= 2003,
 	kAudioOutputUnitProperty_StartTime				= 2004,
 	kAudioOutputUnitProperty_SetInputCallback		= 2005,
 	kAudioOutputUnitProperty_HasIO					= 2006,
-	kAudioOutputUnitProperty_StartTimestampsAtZero  = 2007,	// this will also work with AUConverter
-
-	kAudioOutputUnitProperty_OSWorkgroup
-		__SWIFT_UNAVAILABLE_MSG("Swift is not supported for use with audio realtime threads")
-													= 2015,
+	kAudioOutputUnitProperty_StartTimestampsAtZero  = 2007	// this will also work with AUConverter
 };
 
 #if AU_SUPPORT_INTERAPP_AUDIO
@@ -2399,25 +2313,23 @@
 		The supplied callback functions are called from the realtime rendering thread, before each
 		render cycle, to provide any incoming MIDI messages.
 */
-struct AudioOutputUnitMIDICallbacks {
+typedef struct {
 	void * __nullable userData;
 	
 	// see MusicDeviceMIDIEvent, MusicDeviceSysEx
 	void (*MIDIEventProc)(void * __nullable userData, UInt32 inStatus, UInt32 inData1, UInt32 inData2, UInt32 inOffsetSampleFrame);
 	void (*MIDISysExProc)(void * __nullable userData, const UInt8 *inData, UInt32 inLength);
-};
-typedef struct AudioOutputUnitMIDICallbacks AudioOutputUnitMIDICallbacks;
+} AudioOutputUnitMIDICallbacks;
 #endif // AU_SUPPORT_INTERAPP_AUDIO
 
 /*!
 	@struct			AudioOutputUnitStartAtTimeParams
 */
-struct AudioOutputUnitStartAtTimeParams {
+typedef struct AudioOutputUnitStartAtTimeParams {
 	// see AudioDeviceStartAtTime
 	AudioTimeStamp			mTimestamp;
 	UInt32					mFlags;
-};
-typedef struct AudioOutputUnitStartAtTimeParams AudioOutputUnitStartAtTimeParams;
+} AudioOutputUnitStartAtTimeParams;
 
 //=====================================================================================================================
 #pragma mark - AUVoiceProcessing unit
@@ -2630,12 +2542,12 @@
 	@var  			sawNotANumber
 						TRUE if there was a floating point Not-A-Number value on this channel.
 */
-struct AudioUnitMeterClipping {
+typedef struct AudioUnitMeterClipping
+{
 	Float32 peakValueSinceLastCall; 
 	Boolean sawInfinity;
 	Boolean sawNotANumber;
-};
-typedef struct AudioUnitMeterClipping AudioUnitMeterClipping;
+} AudioUnitMeterClipping;
 
 //=====================================================================================================================
 #pragma mark - _SpatialMixer
@@ -2667,55 +2579,27 @@
 
 						Used to enable various rendering operations on a given input for the 3DMixer. See k3DMixerRenderingFlags_
 						
-	@constant		kAudioUnitProperty_SpatialMixerSourceMode
+	@constant		kAudioUnitProperty_SpatialMixerAttenuationCurve
 						Scope:			Input
 						Value Type:		UInt32
 						Access:			Read / Write
-						
-						Sets how individual channels of an input bus are rendered. See kSpatialMixerSourceMode_
 
 	@constant		kAudioUnitProperty_SpatialMixerDistanceParams
 						Scope:			Input
 						Value Type:		MixerDistanceParams
 						Access:			Read / Write
-
-	@constant		kAudioUnitProperty_SpatialMixerAttenuationCurve
-						Scope:			Input
-						Value Type:		UInt32
-						Access:			Read / Write
-						
-	@constant		kAudioUnitProperty_SpatialMixerOutputType
-						Scope:			Global
-						Value Type:		UInt32
-						Access:			Read / Write
-						
-						Sets the type of output hardware used with kSpatializationAlgorithm_UseOutputType.
-						See kSpatialMixerOutputType_
-						
-	@constant		kAudioUnitProperty_SpatialMixerPointSourceInHeadMode
-						Scope:			Input
-						Value Type:		UInt32
-						Access:			Read / Write
-						
-						Sets in-head rendering mode when using kSpatializationAlgorithm_UseOutputType and
-						kSpatialMixerSourceMode_PointSource. See kSpatialMixerPointSourceInHeadMode_
 */
 CF_ENUM(AudioUnitPropertyID) {
-	kAudioUnitProperty_ReverbRoomType						= 10,
-	kAudioUnitProperty_UsesInternalReverb					= 1005,
-	kAudioUnitProperty_SpatializationAlgorithm				= 3000,
-	kAudioUnitProperty_SpatialMixerRenderingFlags			= 3003,
-	kAudioUnitProperty_SpatialMixerSourceMode				= 3005,
-	kAudioUnitProperty_SpatialMixerDistanceParams			= 3010,
-	kAudioUnitProperty_SpatialMixerAttenuationCurve			= 3013,
-	kAudioUnitProperty_SpatialMixerOutputType				= 3100,
-	kAudioUnitProperty_SpatialMixerPointSourceInHeadMode	= 3103
+	kAudioUnitProperty_ReverbRoomType				= 10,
+	kAudioUnitProperty_UsesInternalReverb			= 1005,
+	kAudioUnitProperty_SpatializationAlgorithm		= 3000,
+	kAudioUnitProperty_SpatialMixerDistanceParams	= 3010,
+	kAudioUnitProperty_SpatialMixerAttenuationCurve	= 3013,
+	kAudioUnitProperty_SpatialMixerRenderingFlags	= 3003,
 };
 
 /*!
-	@enum 		Spatialization Algorithms
-	@discussion	Use kSpatializationAlgorithm_UseOutputType with appropriate kAudioUnitProperty_SpatialMixerOutputType
-				for highest-quality spatial rendering across different hardware.
+	@enum 	Spatialization Algorithms
 */
 typedef CF_ENUM(UInt32, AUSpatializationAlgorithm) {
 	kSpatializationAlgorithm_EqualPowerPanning 		= 0,
@@ -2724,42 +2608,7 @@
 	kSpatializationAlgorithm_SoundField		 		= 3,
 	kSpatializationAlgorithm_VectorBasedPanning		= 4,
 	kSpatializationAlgorithm_StereoPassThrough		= 5,
-	kSpatializationAlgorithm_HRTFHQ					= 6,
-	kSpatializationAlgorithm_UseOutputType			= 7
-};
-
-/*!
-	@enum			Property values for kAudioUnitProperty_SpatialMixerSourceMode
- 
- 	@constant		kSpatialMixerSourceMode_SpatializeIfMono
-	@discussion		Mono input is spatialized using kAudioUnitProperty_SpatializationAlgorithm.
-					Any input with more than one channel is passed through without spatialization. This is
- 					the default mode and corresponds to legacy behavior. The rendering is equivalent to
-					kSpatialMixerSourceMode_PointSource for mono input and
-					kSpatialMixerSourceMode_Bypass for input with more than one channel.
- 
-	@constant		kSpatialMixerSourceMode_Bypass
-	@discussion		No spatial rendering. If input and output AudioChannelLayouts are equivalent, all
-					input channels are copied to corresponding output channels. If the input and
-					output AudioChannelLayouts differ, mixing is done according to the
-					kAudioFormatProperty_MatrixMixMap property of the layouts. No occlusion, obstruction,
-					or reverb is applied in this mode.
-
-	@constant		kSpatialMixerSourceMode_PointSource
-	@discussion		All channels of the input signal are rendered as a single source except if rendering
-					in-head with kSpatialMixerPointSourceInHeadMode_Bypass.
-
-	@constant		kSpatialMixerSourceMode_AmbienceBed
-	@discussion		The input channels are spatialized around the listener as far-field sources.
-					The relative directions of the individual channels are specified by the
-					AudioChannelLayout of the bus. The rotation of the whole bed in the global space is
-					controlled by azimuth and elevation parameters.
-*/
-typedef CF_ENUM(UInt32, AUSpatialMixerSourceMode) {
-	kSpatialMixerSourceMode_SpatializeIfMono	= 0,
-	kSpatialMixerSourceMode_Bypass				= 1,
-	kSpatialMixerSourceMode_PointSource			= 2,
-	kSpatialMixerSourceMode_AmbienceBed			= 3
+    kSpatializationAlgorithm_HRTFHQ                 = 6
 };
 
 /*!
@@ -2796,12 +2645,11 @@
 /*!
 	@struct			MixerDistanceParams
 */
-struct MixerDistanceParams {
+typedef struct MixerDistanceParams {
 	Float32					mReferenceDistance;
 	Float32					mMaxDistance;
 	Float32					mMaxAttenuation;	// in decibels
-};
-typedef struct MixerDistanceParams MixerDistanceParams;
+} MixerDistanceParams;
 
 /*!
 	@enum	AUSpatial Mixer Rendering Flags
@@ -2811,47 +2659,6 @@
 	kSpatialMixerRenderingFlags_DistanceAttenuation		= (1L << 2),
 };
 
-/*!
-	@enum			Property values for kAudioUnitProperty_SpatialMixerOutputType
-
-	@constant		kSpatialMixerOutputType_Headphones
-	@discussion		Render for headphones.
-
-	@constant		kSpatialMixerOutputType_BuiltInSpeakers
-	@discussion		Render for built-in speakers. The spatialization is optimized for current hardware and
-					will not be suitable for playback on other hardware. On iOS devices, the rendering may
-					be specific to device orientation. Non-realtime rendering may not provide intended results
-					if the orientation changes between rendering the audio and playing it back.
-
-	@constant		kSpatialMixerOutputType_ExternalSpeakers
-	@discussion		Render for external speakers based on the mixer's output channel layout.
-*/
-typedef CF_ENUM(UInt32, AUSpatialMixerOutputType) {
-	kSpatialMixerOutputType_Headphones			= 1,
-	kSpatialMixerOutputType_BuiltInSpeakers		= 2,
-	kSpatialMixerOutputType_ExternalSpeakers	= 3
-};
-
-/*!
-	@enum			Property values for kAudioUnitProperty_SpatialMixerPointSourceInHeadMode
-	@abstract		This setting only affects spatialization when using kSpatializationAlgorithm_UseOutputType
-					with kSpatialMixerSourceMode_PointSource.
-
-	@constant		kSpatialMixerPointSourceInHeadMode_Mono
-	@discussion		A point source remains a single mono source inside the listener's head regardless
-					of the channels it consists of.
-
-	@constant		kSpatialMixerPointSourceInHeadMode_Bypass
-	@discussion		A point source splits into bypass inside the listener's head. This enables transitions
-					between traditional, non-spatialized rendering and spatialized sources outside the
-					listener's head.
-*/
-typedef CF_ENUM(UInt32, AUSpatialMixerPointSourceInHeadMode) {
-	kSpatialMixerPointSourceInHeadMode_Mono		= 0,
-	kSpatialMixerPointSourceInHeadMode_Bypass	= 1
-};
-
-
 //=====================================================================================================================
 #pragma mark - _3DMixer (Deprecated)
 /*!
@@ -3459,14 +3266,14 @@
 						For the preset instruments, the numeric ID of a particular preset within that bank to load.
  						Range is 0 to 127.
  */
-struct AUSamplerInstrumentData {
+
+typedef struct AUSamplerInstrumentData {
 	CFURLRef				fileURL;
 	UInt8					instrumentType;
 	UInt8					bankMSB;
 	UInt8					bankLSB;
 	UInt8					presetID;
-};
-typedef struct AUSamplerInstrumentData AUSamplerInstrumentData;
+} AUSamplerInstrumentData;
 
 /*
 	@enum			InstrumentTypes
@@ -3732,11 +3539,10 @@
 	@struct			AUHostIdentifier
 	@abstract		Used to describe the name and version of the audio unit's host
 */
-struct AUHostIdentifier {
+typedef struct AUHostIdentifier {
 	CFStringRef 		hostName;	
 	AUNumVersion		hostVersion;
-};
-typedef struct AUHostIdentifier AUHostIdentifier;
+} AUHostIdentifier;
 
 //=====================================================================================================================
 // GENERIC
@@ -3770,7 +3576,7 @@
 };
 
 
-// Deprecated in macOS v10.2. See AUParameterMIDIMapping.
+// Deprecated in Mac OS X v10.2. See AUParameterMIDIMapping.
 typedef struct AudioUnitMIDIControlMapping
 {
 	UInt16					midiNRPN;
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AudioUnitUtilities.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AudioUnitUtilities.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AudioUnitUtilities.h	2020-08-13 13:16:38.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AudioUnitUtilities.h	2020-08-10 13:39:33.000000000 -0400
@@ -1,4 +1,4 @@
-#if (defined(__USE_PUBLIC_HEADERS__) && __USE_PUBLIC_HEADERS__) || (defined(USE_AUDIOTOOLBOX_PUBLIC_HEADERS) && USE_AUDIOTOOLBOX_PUBLIC_HEADERS) || !__has_include(<AudioToolboxCore/AudioUnitUtilities.h>)
+#if (defined(USE_AUDIOTOOLBOX_PUBLIC_HEADERS) && USE_AUDIOTOOLBOX_PUBLIC_HEADERS) || !__has_include(<AudioToolboxCore/AudioUnitUtilities.h>)
 /*!
 	@file		AudioUnitUtilities.h
 	@framework	AudioToolbox.framework
@@ -43,6 +43,7 @@
 /* ============================================================================= */
 
 /*!
+    @enum       
     @constant   kAUParameterListener_AnyParameter
                     A wildcard value for an AudioUnitParameterID. Note that this is
                     only valid when sending a notification (with AUParameterListenerNotify),
@@ -453,8 +454,8 @@
                                     void * __nullable                         inUserData,
                                     CFRunLoopRef __nullable                   inRunLoop,
                                     CFStringRef __nullable                    inRunLoopMode,
-                                    Float32                                   inNotificationInterval,
-                                    Float32                                   inValueChangeGranularity,
+                                    Float32                                   inNotificationInterval,     // seconds
+                                    Float32                                   inValueChangeGranularity,   // seconds
                                     AUEventListenerRef __nullable * __nonnull outListener)        API_AVAILABLE(macos(10.3), ios(6.0), watchos(2.0), tvos(9.0));
 
 /*!
@@ -534,7 +535,7 @@
                 The converted parameter value, in the parameter's natural units.
 */
 extern AudioUnitParameterValue
-AUParameterValueFromLinear(         Float32                     inLinearValue,
+AUParameterValueFromLinear(         Float32                     inLinearValue,      // 0-1
                                     const AudioUnitParameter *  inParameter)    API_AVAILABLE(macos(10.2), ios(6.0), watchos(2.0), tvos(9.0));
 
 /*!
@@ -568,8 +569,7 @@
     @param      inDigits
                     The resolution of the string (see example above).
     @result
-                `inTextBuffer`
-
+                <tt>inTextBuffer</tt>
     @discussion 
         Formats a floating point value into a string.  Computes a power of 10 to which the value
         will be rounded and displayed as follows:  if the the parameter is logarithmic (Hertz),
@@ -577,16 +577,15 @@
         it is inDigits - pow10(maxValue - minValue) + 1.
 
         Example for inDigits=3:
-
-        pow10 | range        |  digits after decimal place display
-        ------|--------------|------------------------------------
-        -2    | .0100-.0999  |  4
-        -1    | .100-.999    |  3
-        0     | 1.00-9.99    |  2
-        1     | 10.0-99.9    |  1
-        2     | 100-999      |  0
-        3     | 1000-9990    |  -1
-        4     | 10000-99900  |  -2
+<pre>
+        pow10   range           digits after decimal place display
+        -2      .0100-.0999     4
+        -1      .100-.999       3
+        0       1.00-9.99       2
+        1       10.0-99.9       1
+        2       100-999         0
+        3       1000-9990       -1
+        4       10000-99900     -2</pre>
 */                              
 extern char *
 AUParameterFormatValue(             Float64                     inParameterValue,
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AudioWorkInterval.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AudioWorkInterval.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AudioWorkInterval.h	2020-08-21 13:05:42.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AudioWorkInterval.h	1969-12-31 19:00:00.000000000 -0500
@@ -1,102 +0,0 @@
-#if (defined(__USE_PUBLIC_HEADERS__) && __USE_PUBLIC_HEADERS__) || (defined(USE_AUDIOTOOLBOX_PUBLIC_HEADERS) && USE_AUDIOTOOLBOX_PUBLIC_HEADERS) || !__has_include(<AudioToolboxCore/AudioWorkInterval.h>)
-/*!
-	@file		AudioWorkInterval.h
-	@framework	AudioToolbox.framework
-	@copyright	(c) 2020 by Apple Inc., all rights reserved.
-	@abstract   API to create workgroups.
-
-	Workgroups express that a collection of realtime threads are working in tandem to produce audio
-	for a common deadline. Such threads span multiple processes including the audio server and
-	client applications. The system uses workgroups to observe the CPU usage of audio realtime
-	threads and dynamically balance the competing considerations of power consumption vs. rendering
-	capacity.
-	
-	Workgroups have "work intervals", or "workgroup intervals", which express the duty cycle of the
-	main thread in the workgroup. We sometimes use these terms interchangeably with "workgroup".
-
-	Core Audio devices own a workgroup whose lifetime is the same as that of the device. This
-	`os_workgroup_t` can be obtained via `kAudioDevicePropertyIOThreadOSWorkgroup`.
-
-	For Audio I/O units which are associated with an audio device, that device-owned workgroup is
-	readable as an Audio Unit property. With the C API (AudioUnitGetProperty()), use
-	`kAudioOutputUnitProperty_OSWorkgroup`. With the ObjC API (AUAudioUnit), use the osWorkgroup
-	property. If an I/O unit's device assignment changes, as a side effect, its workgroup will also
-	change.
-
-	An audio app or plug-in may create auxiliary rendering threads. When such a thread has realtime
-	priority, it should be associated with a workgroup, as follows:
-
-	1. If an auxiliary realtime thread operates with the same cadence as the Core Audio
-	realtime I/O thread, that is, it is triggered by code known to be running on the device's
-	I/O thread and has a deadline within the current I/O cycle, that auxiliary thread should be
-	joined to the device thread's workgroup, using the join/leave APIs in
-	<os/workgroup_object.h>.
-	
-	2. If an Audio Unit's auxiliary realtime thread operates with the same cadence as the
-	requests to render the plug-in, that is, it is triggered by the rendering thread and is
-	expected to finish rendering before that render request completes, the plug-in should
-	implement a render context observer, and join its auxiliary thread(s) to any workgroup
-	passed to that observer. See the Audio Unit properties
-	`kAudioUnitProperty_RenderContextObserver` (v2) and `AUAudioUnit.renderContextObserver` (v3).
-
-	3. If an app or plug-in creates realtime threads that operate asynchronously, i.e. at a
-	cadence independent of any audio hardware or Audio Unit rendering cycle, then that app or
-	plug-in should create its own workgroup interval, using AudioWorkIntervalCreate(). All
-	threads processing to this work interval's deadline should join its workgroup, using
-	the join/leave APIs in <os/workgroup_object.h>. The "master" thread, the one coordinating
-	the activities of all of the threads in the workgroup (if there are multiple), should
-	signify the beginning and ending of each work cycle using `os_workgroup_interval_start()` and
-	`os_workgroup_interval_finish()`.
-
-	The properties and API described here are available beginning in macOS 10.16 and iOS 14.0.
-	Note that they are unavailable from Swift, because these API's pertain exclusively to realtime
-	threads, while the Swift runtime is unsafe for use on realtime threads.
-
-	See also: <os/workgroup_object.h>, <os/workgroup_interval.h>.
-*/
-
-#ifndef AudioToolbox_AudioWorkInterval_h
-#define AudioToolbox_AudioWorkInterval_h
-
-#include <CoreFoundation/CFBase.h>
-#include <os/workgroup.h>
-
-#ifdef __cplusplus
-extern "C" {
-#endif
-
-CF_ASSUME_NONNULL_BEGIN
-
-/*!
-	@fn		AudioWorkIntervalCreate
-	@brief	Create an OS workgroup interval for use with audio realtime threads.
-	
-	@param name
-		A name for the created work interval.
-	@param clock
-		The clockid in which interval timestamps are specified, e.g. `OS_CLOCK_MACH_ABSOLUTE_TIME`
-		from <os/clock.h>.
-	@param attr
-		This field is currently not used and should be NULL.
-	@return
-		A new os_workgroup_interval_t. The client should call `os_workgroup_interval_start()`
-		and `os_workgroup_interval_finish()` to notify the system of the beginning and ending
-		of each work duty cycle. The caller is responsible for releasing this object when finished
-		with it (if not using automatic reference counting).
-*/
-OS_WORKGROUP_RETURNS_RETAINED
-os_workgroup_interval_t AudioWorkIntervalCreate(
-	const char* name, os_clockid_t clock, os_workgroup_attr_t _Nullable attr)
-	API_AVAILABLE(macos(11.0), ios(14.0), watchos(7.0), tvos(14.0))
-	__SWIFT_UNAVAILABLE_MSG("Swift is not supported for use with audio realtime threads");
-
-CF_ASSUME_NONNULL_END
-
-#ifdef __cplusplus
-}
-#endif
-
-#endif /* AudioToolbox_AudioWorkInterval_h */
-#else
-#include <AudioToolboxCore/AudioWorkInterval.h>
-#endif
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/CAFFile.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/CAFFile.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/CAFFile.h	2020-08-21 12:52:45.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/CAFFile.h	2020-06-15 22:37:35.000000000 -0400
@@ -1,4 +1,4 @@
-#if (defined(__USE_PUBLIC_HEADERS__) && __USE_PUBLIC_HEADERS__) || (defined(USE_AUDIOTOOLBOX_PUBLIC_HEADERS) && USE_AUDIOTOOLBOX_PUBLIC_HEADERS) || !__has_include(<AudioToolboxCore/CAFFile.h>)
+#if (defined(USE_AUDIOTOOLBOX_PUBLIC_HEADERS) && USE_AUDIOTOOLBOX_PUBLIC_HEADERS) || !__has_include(<AudioToolboxCore/CAFFile.h>)
 /*!
 	@file		CAFFile.h
 	@framework	AudioToolbox.framework
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/CAShow.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/CAShow.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/CAShow.h	2020-08-13 13:16:37.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/CAShow.h	2020-08-10 13:39:32.000000000 -0400
@@ -1,4 +1,4 @@
-#if (defined(__USE_PUBLIC_HEADERS__) && __USE_PUBLIC_HEADERS__) || (defined(USE_AUDIOTOOLBOX_PUBLIC_HEADERS) && USE_AUDIOTOOLBOX_PUBLIC_HEADERS) || !__has_include(<AudioToolboxCore/CAShow.h>)
+#if (defined(USE_AUDIOTOOLBOX_PUBLIC_HEADERS) && USE_AUDIOTOOLBOX_PUBLIC_HEADERS) || !__has_include(<AudioToolboxCore/CAShow.h>)
 /*!
 	@file		CAShow.h
 	@framework	AudioToolbox.framework
@@ -12,7 +12,6 @@
 #include <Availability.h>
 #include <CoreFoundation/CFBase.h>
 #include <os/base.h>
-#include <stdio.h>
 
 CF_ASSUME_NONNULL_BEGIN
 
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/CoreAudioClock.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/CoreAudioClock.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/CoreAudioClock.h	2020-08-13 13:16:37.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/CoreAudioClock.h	2020-08-10 13:39:32.000000000 -0400
@@ -49,11 +49,11 @@
 					00:00:00:00, corresponding to a timeline position of 0 seconds.
 	@constant	kCAClockProperty_MIDIClockDestinations
 					Type: array of MIDIEndpointRef. When non-empty, the clock will transmit
-					MIDI beat clock to the MIDI endpoints in this list. (As of macOS 10.6,
+					MIDI beat clock to the MIDI endpoints in this list. (As of MacOS X 10.6,
 					the endpoints may be virtual sources. Previously, they had to be destinations.)
 	@constant	kCAClockProperty_MTCDestinations
 					Type: array of MIDIEndpointRef. When non-empty, the clock will transmit
-					MIDI Time Code to the MIDI endpoints in this list. (As of macOS 10.6,
+					MIDI Time Code to the MIDI endpoints in this list. (As of MacOS X 10.6,
 					the endpoints may be virtual sources. Previously, they had to be destinations.)
 	@constant	kCAClockProperty_MTCFreewheelTime
 					Type: CAClockSeconds. When the sync mode is MIDI Time Code, this controls
@@ -76,7 +76,7 @@
 	@constant	kCAClockProperty_SendMIDISPP
 					Type: UInt32. Specifies whether MIDI Song Position Pointer messages are
 					sent to the clock's MIDI clock destinations (if any). Available starting
-					in macOS 10.6.
+					in MacOS X 10.6.
 */
 typedef CF_ENUM(UInt32, CAClockPropertyID) {
 	kCAClockProperty_InternalTimebase   = 'intb',
@@ -157,10 +157,11 @@
 	@typedef		CAClockSMPTEFormat
 	@abstract		A SMPTE format, specifying the frames per second (fps) and
 					whether it is drop frame.
-
-	The possible values of a CAClockSMPTEFormat are found in <CoreAudioTypes/CoreAudioTypes.h>.
-	Values include kSMPTETimeType30, kSMPTETimeType30Drop, etc. Note that formats with more than 30
-	fps are not usable with MIDI Time Code.
+	@discussion		
+					The possible values of a CAClockSMPTEFormat are found in
+					<code>&lt;CoreAudioTypes/CoreAudioTypes.h&gt;</code>. Values include
+					kSMPTETimeType30, kSMPTETimeType30Drop, etc. Note that formats with more
+					than 30 fps are not usable with MIDI Time Code.
 */
 typedef SMPTETimeType		CAClockSMPTEFormat;
 
@@ -321,13 +322,14 @@
 	@struct 	CATempoMapEntry
 	@abstract	A tempo change event.
 	
-	The clock's tempo map defines the correspondence between seconds and musical
-	beats, and is used in conversions between the two.
-
 	@var  	beats
 				The beat time at which the tempo changes.
 	@var  	tempoBPM
 				The new tempo as of that time.
+	
+	@discussion
+				The clock's tempo map defines the correspondence between seconds and musical
+				beats, and is used in conversions between the two.
 */
 struct CATempoMapEntry {
 	CAClockBeats		beats;
@@ -339,9 +341,6 @@
 	@struct		CAMeterTrackEntry
 	@abstract	A time signature change event.
 	
-	The meter track is used for converting between beats as floating-point
-	numbers (CAClockBeats) and their display representations (CABarBeatTime).
-
 	@var  	beats
 				The beat time at which the time signature (meter) changes.
 	@var  	meterNumer
@@ -349,6 +348,9 @@
 	@var  	meterDenom
 				The denominator of the new time signature (1, 2, 4, 8, etc.).
 
+	@discussion
+				The meter track is used for converting between beats as floating-point
+				numbers (CAClockBeats) and their display representations (CABarBeatTime).
 */
 struct CAMeterTrackEntry {
 	CAClockBeats		beats;
@@ -537,9 +539,10 @@
 
 	@abstract		Sets the clock's current position on the media timeline.
 
-	Call this to specify where on the media timeline playback will begin. The
-	supplied time must be in seconds, beats, or SMPTE (not host time or audio
-	samples). Must only be called when stopped.					
+	@discussion		
+					Call this to specify where on the media timeline playback will begin. The
+					supplied time must be in seconds, beats, or SMPTE (not host time or audio
+					samples). Must only be called when stopped.					
 	
 	@param			inCAClock
 						The clock object.
@@ -659,12 +662,13 @@
 
 	@abstract		Allow received sync messages to start the clock.
 
-	If a clock is following and being controlled by an external transport
-	(e.g. MIDI Time Code), call this to indicate that the client is ready to
-	start its transport in response to the external transport having started.
-
-	The external time source will set the clock's start position and start
-	the clock.
+	@discussion		
+					If a clock is slaved to an external transport (e.g. MIDI Time Code), 
+					call this to indicate that the client is ready to start its transport in response
+					to the external transport having started.
+					
+					The external time source will set the clock's start position and start
+					the clock.
 						
 	@param			inCAClock
 						The clock object.
@@ -694,8 +698,9 @@
 
 	@abstract		Alter the clock's playback rate.
 
-	Adjusts the ratio between the timebase and media time; e.g. at 0.5, the 
-	media time will move half as quickly as timebase time.
+	@discussion		
+					Adjusts the ratio between the timebase and media time; e.g. at 0.5, the 
+					media time will move half as quickly as timebase time.
 						
 	@param			inCAClock
 						The clock object.
@@ -715,11 +720,12 @@
 
 	@abstract		Obtain the clock's playback rate.
 
-	Returns the clock's current play rate. If the clock is internally synced,
-	this will be the last rate set by CAClockSetPlayRate. If the clock is
-	externally synced, it will be the rate of the external sync source, where
-	1.0 means that it is running at exactly the same rate as the clock's
-	timebase. (2.0 means twice as fast).
+	@discussion		
+					Returns the clock's current play rate. If the clock is internally synced,
+					this will be the last rate set by CAClockSetPlayRate. If the clock is
+					externally synced, it will be the rate of the external sync source, where
+					1.0 means that it is running at exactly the same rate as the clock's
+					timebase. (2.0 means twice as fast).
 	
 	@param			inCAClock
 						The clock object.
@@ -739,13 +745,14 @@
 	
 	@abstract		Obtain the clock's current musical tempo.
 
-	Returns the current instantaneous tempo and a timestamp indicating where on the
-	timeline the tempo most recently changed.
-
-	If the clock is externally synced, the returned tempo will not reflect the
-	effective tempo; this routine always reflects the client-specified tempo. To
-	obtain the effective tempo, multiply the current tempo by the current play
-	rate.
+	@discussion		
+					Returns the current instantaneous tempo and a timestamp indicating where on the
+					timeline the tempo most recently changed.
+
+					If the clock is externally synced, the returned tempo will not reflect the
+					effective tempo; this routine always reflects the client-specified tempo. To
+					obtain the effective tempo, multiply the current tempo by the current play
+					rate.
 	
 	@param			inCAClock
 						The clock object.
@@ -769,8 +776,9 @@
 	
 	@abstract		Manually override the clock's musical tempo during playback.
 
-	Effects a manual override of the tempo map while running. After stopping and
-	restarting, the original tempo map will be used again.
+	@discussion		
+					Effects a manual override of the tempo map while running. After stopping and
+					restarting, the original tempo map will be used again.
 						
 	@param			inCAClock
 						The clock object.
@@ -797,9 +805,10 @@
 	
 	@abstract		Converts seconds to a SMPTE time representation.
 
-	Converts seconds on the media timeline to a SMPTE time. The clock's current
-	SMPTE format and offset must be set appropriately.
-
+	@discussion		
+					Converts seconds on the media timeline to a SMPTE time. The clock's current
+					SMPTE format and offset must be set appropriately.
+		
 	@param			inCAClock
 						The clock object.
 	
@@ -826,9 +835,10 @@
 	
 	@abstract		Converts a SMPTE time representation to seconds.
 
-	Converts SMPTE time to seconds on the media timeline. The clock's current
-	SMPTE format and offset must be set appropriately.
-
+	@discussion		
+					Converts SMPTE time to seconds on the media timeline. The clock's current
+					SMPTE format and offset must be set appropriately.
+	
 	@param			inCAClock
 						The clock object.
 	
@@ -851,16 +861,20 @@
 	
 	@abstract		Converts a number of beats to a CABarBeatTime structure.
 
-	Converts a beat position on the media timeline to a CABarBeatTime, using the
-	clock's meter track. Examples using 4/4 time and a subbeat divisor of 480:
-
-	inBeats | outBarBeatTime: bars . beats . units
-	--------|-------------------------------------
-	0		| 1.1.0
-	1		| 1.2.0
-	4		| 2.1.0
-	4.5		| 2.1.240
-
+	@discussion		
+					Converts a beat position on the media timeline to a CABarBeatTime, using the
+					clock's meter track. Examples using 4/4 time and a subbeat divisor of 480:
+					<table border="1">
+					<tr>
+						<th>inBeats</th>
+						<th>outBarBeatTime: bars . beats . units</th>
+					</tr>
+					<tr><td align="center">0</td>		<td align="center">1.1.0</td></tr>
+					<tr><td align="center">1</td>		<td align="center">1.2.0</td></tr>
+					<tr><td align="center">4</td>		<td align="center">2.1.0</td></tr>
+					<tr><td align="center">4.5</td>		<td align="center">2.1.240</td></tr>
+					</table>
+	
 	@param			inCAClock
 						The clock object.
 	
@@ -887,8 +901,9 @@
 	
 	@abstract		Converts a CABarBeatTime structure to a number of beats.
 
-	Converts a CABarBeatTime structure (bars/beats/subbeats) to a beat
-	position, using the clock's meter track.
+	@discussion		
+					Converts a CABarBeatTime structure (bars/beats/subbeats) to a beat
+					position, using the clock's meter track.
 	
 	@param			inCAClock
 						The clock object.
@@ -912,10 +927,11 @@
 	
 	@abstract		Provides MIDI messages to a clock without using CoreMIDI
 
-	In some situations, a client may wish to drive a clock using MIDI Time Code or
-	beat clock obtained from a source other than Core MIDI. To do so,
-	construct MIDIPacketLists containing the timecode or beat clock messages,
-	and pass them to this function.
+	@discussion		
+					In some situations, a client may wish to drive a clock using MIDI Time Code or
+					beat clock obtained from a source other than Core MIDI. To do so,
+					construct MIDIPacketLists containing the timecode or beat clock messages,
+					and pass them to this function.
 	
 	@param			inCAClock
 						The clock object.
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/DefaultAudioOutput.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/DefaultAudioOutput.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/DefaultAudioOutput.h	2020-08-13 13:16:38.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/DefaultAudioOutput.h	2020-08-10 13:39:33.000000000 -0400
@@ -2,7 +2,7 @@
 	@file		DefaultAudioOutput.h
 	@framework	AudioToolbox.framework
 	@copyright	(c) 2000-2015 by Apple, Inc., all rights reserved.
-	@deprecated	Contains deprecated API's.
+	@abstract	Deprecated.
 */
 
 #ifndef AudioToolbox_DefaultAudioOutput_h
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/ExtendedAudioFile.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/ExtendedAudioFile.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/ExtendedAudioFile.h	2020-08-21 13:05:42.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/ExtendedAudioFile.h	2020-08-10 13:39:33.000000000 -0400
@@ -1,4 +1,4 @@
-#if (defined(__USE_PUBLIC_HEADERS__) && __USE_PUBLIC_HEADERS__) || (defined(USE_AUDIOTOOLBOX_PUBLIC_HEADERS) && USE_AUDIOTOOLBOX_PUBLIC_HEADERS) || !__has_include(<AudioToolboxCore/ExtendedAudioFile.h>)
+#if (defined(USE_AUDIOTOOLBOX_PUBLIC_HEADERS) && USE_AUDIOTOOLBOX_PUBLIC_HEADERS) || !__has_include(<AudioToolboxCore/ExtendedAudioFile.h>)
 /*!
 	@file		ExtendedAudioFile.h
 	@framework	AudioToolbox.framework
@@ -15,6 +15,8 @@
 #ifndef AudioToolbox_ExtendedAudioFile_h
 #define AudioToolbox_ExtendedAudioFile_h
 
+#include <Availability.h>
+#include <CoreFoundation/CoreFoundation.h>
 #include <AudioToolbox/AudioFile.h>
 
 #ifdef __cplusplus
@@ -33,19 +35,12 @@
 typedef struct OpaqueExtAudioFile *	ExtAudioFileRef;
 
 
-typedef SInt32 ExtAudioFilePacketTableInfoOverride;
-
-CF_ENUM(ExtAudioFilePacketTableInfoOverride) {
-	kExtAudioFilePacketTableInfoOverride_UseFileValue			= -1,
-	kExtAudioFilePacketTableInfoOverride_UseFileValueIfValid	= -2
-};
-
 //==================================================================================================
 //	Properties
 
 typedef UInt32						ExtAudioFilePropertyID;
 /*!
-    enum            ExtAudioFilePropertyID
+    @enum           ExtAudioFilePropertyID
     @constant       kExtAudioFileProperty_FileDataFormat
                         An AudioStreamBasicDescription. Represents the file's actual
 						data format. Read-only.
@@ -84,7 +79,7 @@
 						to choose between a hardware or software encoder, by specifying 
 						kAppleHardwareAudioCodecManufacturer or kAppleSoftwareAudioCodecManufacturer.
 						
-						Available starting on macOS version 10.7 and iOS version 4.0.
+						Available starting on Mac OS X version 10.7 and iOS version 4.0.
 	@constant		kExtAudioFileProperty_AudioConverter
 						AudioConverterRef. The underlying AudioConverterRef, if any. Read-only.
 						
@@ -94,11 +89,11 @@
 						sufficient. This will ensure that the output file's data format is consistent
 						with the format being produced by the converter.
 						
-						```
-						CFArrayRef config = NULL;
-						err = ExtAudioFileSetProperty(myExtAF, kExtAudioFileProperty_ConverterConfig,
-						  sizeof(config), &config);
-						```
+						<pre>
+							CFArrayRef config = NULL;
+							err = ExtAudioFileSetProperty(myExtAF, kExtAudioFileProperty_ConverterConfig, 
+							  sizeof(config), &config);
+						</pre>
 	@constant		kExtAudioFileProperty_AudioFile
 						The underlying AudioFileID. Read-only.
 	@constant		kExtAudioFileProperty_FileMaxPacketSize
@@ -128,28 +123,25 @@
 						subsequently set the kExtAudioFileProperty_IOBufferSizeBytes property. Note
 						that a pointer to a pointer should be passed to ExtAudioFileSetProperty.
 	@constant		kExtAudioFileProperty_PacketTable
-						This AudioFilePacketTableInfo can be used both to override the priming and
+						This AudioFilePacketTableInfo can be used to both override the priming and
 						remainder information in an audio file and to retrieve the current priming
 						and remainder frames information for a given ExtAudioFile object. If the
 						underlying file type does not provide packet table info, the Get call will
 						return an error.
 						
 						If you set this, then you can override the setting for these values in the
-						file to ones that you want to use. When setting this, you can use
-						kExtAudioFilePacketTableInfoOverride_UseFileValue (-1) for either the
-						priming or remainder frames to signal that the value currently stored in
-						the file should be used. If you set this to a non-negative number (or zero)
-						then that value will override whatever value is stored in the file that
-						you are reading. Retrieving the value of the property will always retrieve
-						the value the ExtAudioFile object is using (whether this is derived from
-						the file, or from your override). If you want to determine what the value
-						is in the file, you should use the AudioFile property:
+						file to ones that you want to use. When setting this, you can use a value of
+						-1 for either the priming or remainder frames to use the value that is
+						currently stored in the file. If you set this to a non-negative number (or
+						zero) then that value will override whatever value is stored in the file
+						that you are reading. Retrieving the value of the property will always
+						retrieve the value the ExtAudioFile object is using (whether this is derived
+						from the file, or from your override). If you want to determine what the
+						value is in the file, you should use the AudioFile property:
 						kAudioFilePropertyPacketTableInfo
 
-						If the value of mNumberValidFrames is positive, it will be used to override
-						the count of valid frames stored in the file. If you wish to override only
-						the priming and remainder frame values, you should set mNumberValidFrames
-						to zero.
+						When the property is set, only the remaining and priming values are used.
+						You should set the mNumberValidFrames to zero.
 
 						For example, a file encoded using AAC may have 2112 samples of priming at
 						the start of the file and a remainder of 823 samples at the end. When
@@ -160,15 +152,6 @@
 						you would retrieve an additional 2112 samples of silence from the start of
 						the file and 823 samples of silence at the end of the file (silence, because
 						the encoders use silence to pad out these priming and remainder samples)
-
-						A value of kExtAudioFilePacketTableInfoOverride_UseFileValueIfValid (-2)
-						for priming, remainder, or valid frames will cause the corresponding value
-						stored in the file to be used if the total number of frames produced by the
-						file matches the total frames accounted for by the packet table info stored
-						in the file. If these do not match, for priming or remainder frames a value
-						of 0 will be used instead, and for valid frames a value will be calculated
-						that causes the total frames accounted for by the overriding packet table
-						info to match the count of frames produced by the file.
 */
 CF_ENUM(ExtAudioFilePropertyID) {
 	kExtAudioFileProperty_FileDataFormat		= 'ffmt',   // AudioStreamBasicDescription
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/MusicDevice.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/MusicDevice.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/MusicDevice.h	2020-08-21 12:58:12.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/MusicDevice.h	2020-08-10 13:39:33.000000000 -0400
@@ -1,4 +1,4 @@
-#if (defined(__USE_PUBLIC_HEADERS__) && __USE_PUBLIC_HEADERS__) || (defined(USE_AUDIOTOOLBOX_PUBLIC_HEADERS) && USE_AUDIOTOOLBOX_PUBLIC_HEADERS) || !__has_include(<AudioToolboxCore/MusicDevice.h>)
+#if (defined(USE_AUDIOTOOLBOX_PUBLIC_HEADERS) && USE_AUDIOTOOLBOX_PUBLIC_HEADERS) || !__has_include(<AudioToolboxCore/MusicDevice.h>)
 /*!
 	@file		MusicDevice.h
 	@framework	AudioToolbox.framework
@@ -63,7 +63,7 @@
 typedef UInt32                          MusicDeviceInstrumentID;
 
 /*!
-	@struct MusicDeviceStdNoteParams
+	@typedef MusicDeviceStdNoteParams
 	@abstract convenience struct for specifying a note and velocity
 	
 	@discussion This struct is the common usage for MusicDeviceStartNote, as most synths that implement this functionality 
@@ -86,7 +86,7 @@
 typedef struct MusicDeviceStdNoteParams		MusicDeviceStdNoteParams;
 
 /*!
-	@struct NoteParamsControlValue
+	@typedef NoteParamsControlValue
 	@abstract used to describe a control and value
 	
 	@discussion This struct is used to describe a parameterID (a control in MIDI terminology, though it is not limited to 
@@ -105,7 +105,7 @@
 typedef struct NoteParamsControlValue		NoteParamsControlValue;
 
 /*!
-	@struct MusicDeviceNoteParams
+	@typedef MusicDeviceNoteParams
 	@abstract Used to hold the value of the inParams parameter for the MusicDeviceStartNote function.
 	
 	@discussion The generic version of this structure describes an arg count (which is the number of mControls values 
@@ -133,7 +133,7 @@
 typedef struct MusicDeviceNoteParams    MusicDeviceNoteParams;
 
 /*!
-	enum	MusicNoteEvent
+	@enum	MusicNoteEvent
 	@discussion This is used to signify that the patch used to start a note (its sound) is defined by the current 
 					selection for the group ID; this is the normal usage in MIDI as any notes started on a given channel 
 					(group ID) use the sound (patch) defined for that channel. See MusicDeviceStartNote
diff -ruN /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/MusicPlayer.h /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/MusicPlayer.h
--- /Applications/Xcode_12.0.0-beta6.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/MusicPlayer.h	2020-08-21 13:05:43.000000000 -0400
+++ /Applications/Xcode_12.0.0-GM.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/MusicPlayer.h	2020-08-10 13:39:33.000000000 -0400
@@ -58,29 +58,18 @@
 #endif
 
 /*!
-	enum MusicEventType
-	@abstract Music event types, including both MIDI and "extended" protocol
-	
-	@constant kMusicEventType_NULL
-		
-	@constant kMusicEventType_ExtendedNote
-		Note with variable number of arguments (non-MIDI).
-	@constant kMusicEventType_ExtendedTempo
-		Tempo change in BPM.
-	@constant kMusicEventType_User
-		User defined data.
-	@constant kMusicEventType_Meta
-		Standard MIDI File meta-event.
-	@constant kMusicEventType_MIDINoteMessage
-		MIDI note-on with duration (for note-off).
-	@constant kMusicEventType_MIDIChannelMessage
-		MIDI channel message (other than note-on/off).
-	@constant kMusicEventType_MIDIRawData
-		For MIDI system exclusive data.
-	@constant kMusicEventType_Parameter
-		General purpose AudioUnit parameter, added in macOS 10.2.
-	@constant kMusicEventType_AUPreset
-		An AudioUnit's user preset CFDictionaryRef (the ClassInfo property), added 10.3.
+	@enum MusicEventType
+	@abstract music event types, including both MIDI and "extended" protocol
+	@constant kMusicEventType_NULL	
+	@constant kMusicEventType_ExtendedNote	note with variable number of arguments (non-MIDI)
+	@constant kMusicEventType_ExtendedTempo	tempo change in BPM
+	@constant kMusicEventType_User			user defined data
+	@constant kMusicEventType_Meta			standard MIDI file meta event
+	@constant kMusicEventType_MIDINoteMessage		MIDI note-on with duration (for note-off)
+	@constant kMusicEventType_MIDIChannelMessage	MIDI channel messages (other than note-on/off)
+	@constant kMusicEventType_MIDIRawData			for MIDI system exclusive data
+	@constant kMusicEventType_Parameter		general purpose AudioUnit parameter, added in 10.2
+	@constant kMusicEventType_AUPreset		the AU's user preset CFDictionaryRef (the ClassInfo property), added 10.3
 */
 CF_ENUM(UInt32)
 {
@@ -301,15 +290,6 @@
 	@struct		CABarBeatTime
 	@abstract	A display representation of a musical time in beats.
 	
-	A clock's internal representation of musical time is in beats based on the
-	beginning of the timeline. Normally, such times should be displayed to the user
-	in terms of bars, beats, and subbeats (sometimes called "units" or "parts per
-	quarter" [PPQ]). This data structure is such a display representation.
-
-	By convention, bar 1 is the beginning of the sequence. Beat 1 is the first beat
-	of the measure. In 4/4 time, beat will have a value from 1 to 4. Music
-	applications often use beat divisions such as 480 and 960.
-
 	@var  	bar
 				A measure number.
 	@var  	beat
@@ -320,6 +300,15 @@
 				The denominator of the fractional number of beats.
 	@var  	reserved
 				Must be 0.
+	@discussion
+				A clock's internal representation of musical time is in beats based on the
+				beginning of the timeline. Normally, such times should be displayed to the user
+				in terms of bars, beats, and subbeats (sometimes called "units" or "parts per
+				quarter" [PPQ]). This data structure is such a display representation.
+
+				By convention, bar 1 is the beginning of the sequence. Beat 1 is the first beat
+				of the measure. In 4/4 time, beat will have a value from 1 to 4. Music
+				applications often use beat divisions such as 480 and 960.
 */
 struct CABarBeatTime {
 	SInt32				bar;
@@ -348,7 +337,7 @@
 											MusicTimeStamp				inEndSliceBeat);
 
 /*!
-	enum MusicPlayerErrors
+	@enum MusicPlayerErrors
 	@constant	kAudioToolboxErr_InvalidSequenceType
 	@constant	kAudioToolboxErr_TrackIndexError
 	@constant	kAudioToolboxErr_TrackNotFound
@@ -376,7 +365,7 @@
 };
 
 /*!
-	enum MusicTrackProperties
+	@enum MusicTrackProperties
 	@discussion Property values are always get and set by reference
 	
 	@constant	kSequenceTrackProperty_LoopInfo
@@ -761,7 +750,7 @@
 	@abstract	Gets the graph currently associated with a sequence
 	@discussion	By default if no graph is assigned to a sequence then the sequence will create a default graph. 
 				This default graph contains a MusicDevice and a DynamicsProcessor and all tracks will be targeted
-				to the MusicDevice.  On macOS, this MusicDevice is an instance of a software synthesizer that is 
+				to the MusicDevice.  On Mac OS X, this MusicDevice is an instance of a software synthesizer that is 
 				compatible with the GM and GS MIDI standards.  On iOS, it is an instance of a monotimbral software 
 				synthesizer designed to render events from a single MIDI channel.  To render multi-track GM MIDI
  				sequences on iOS, create a custom graph with a MIDISynth audio unit as the MusicDevice.
@@ -834,14 +823,14 @@
 	@discussion	This function will parse the file referenced by the URL and add the events to the sequence.
 	@param		inSequence		the sequence
 	@param		inFileRef		a file:// URL that references a file
-	@param		inFileTypeHint	provides a hint to the sequence on the file type being imported. Can be zero in many cases.
+	@param		inFileTypeHint	provides a hint to the sequence on the file type being imported
 	@param		inFlags			flags that can control how the data is parsed in the file and laid out in the tracks
 								that will be created and added to the sequence in this operation
 */
 extern OSStatus
-MusicSequenceFileLoad(MusicSequence					inSequence,
+MusicSequenceFileLoad (MusicSequence				inSequence,
 						CFURLRef					inFileRef,
-						MusicSequenceFileTypeID		inFileTypeHint,
+						MusicSequenceFileTypeID		inFileTypeHint, // can be zero in many cases
 						MusicSequenceLoadFlags		inFlags)					API_AVAILABLE(macos(10.5), ios(5.0), watchos(2.0), tvos(9.0));
 
 /*!
@@ -851,14 +840,14 @@
 				be of a particular file type as specified by the fileTypeHint.
 	@param		inSequence		the sequence
 	@param		inData			the contents of a valid file loaded into a CFData object
-	@param		inFileTypeHint	provides a hint to the sequence on the file type being imported. Can be zero in many cases.
+	@param		inFileTypeHint	provides a hint to the sequence on the file type being imported
 	@param		inFlags			flags that can control how the data is parsed in the file and laid out in the tracks
 								that will be created and added to the sequence in this operation
 */
 extern OSStatus
-MusicSequenceFileLoadData(MusicSequence				inSequence,
+MusicSequenceFileLoadData (MusicSequence			inSequence,
 						CFDataRef					inData,
-						MusicSequenceFileTypeID		inFileTypeHint,
+						MusicSequenceFileTypeID		inFileTypeHint, // can be zero in many cases
 						MusicSequenceLoadFlags		inFlags)					API_AVAILABLE(macos(10.5), ios(5.0), watchos(2.0), tvos(9.0));
 
 /*!

```