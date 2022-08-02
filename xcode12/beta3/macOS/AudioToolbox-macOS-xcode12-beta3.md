#AudioToolbox.framework
https://github.com/xamarin/xamarin-macios/pull/9603

``` diff
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AUAudioUnit.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AUAudioUnit.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AUAudioUnit.h	2020-06-12 00:02:48.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AUAudioUnit.h	2020-07-16 19:35:21.000000000 -0400
@@ -1,4 +1,4 @@
-#if (defined(USE_AUDIOTOOLBOX_PUBLIC_HEADERS) && USE_AUDIOTOOLBOX_PUBLIC_HEADERS) || !__has_include(<AudioToolboxCore/AUAudioUnit.h>)
+#if (defined(__USE_PUBLIC_HEADERS__) && __USE_PUBLIC_HEADERS__) || (defined(USE_AUDIOTOOLBOX_PUBLIC_HEADERS) && USE_AUDIOTOOLBOX_PUBLIC_HEADERS) || !__has_include(<AudioToolboxCore/AUAudioUnit.h>)
 /*!
 	@file		AUAudioUnit.h
  	@framework	AudioToolbox.framework
@@ -13,7 +13,6 @@
 
 #import <AudioToolbox/AUParameters.h>
 #import <Foundation/NSExtensionRequestHandling.h>
-#import <os/workgroup.h>
 
 #if !TARGET_OS_IPHONE
 typedef UInt32 AUAudioObjectID; // AudioObjectID
@@ -248,7 +247,7 @@
 */
 typedef void (^AUMIDICIProfileChangedBlock)(uint8_t cable, MIDIChannelNumber channel, MIDICIProfile *profile, BOOL enabled);
 
-/*!	@enum		AUHostTransportState
+/*!	@enum		AUHostTransportStateFlags
 	@brief		Flags describing the host's transport state.
 	@constant	AUHostTransportStateChanged
 		True if, since the callback was last called, there was a change to the state of, or
@@ -304,10 +303,10 @@
 		
 		These are the ways in which audio unit components can be registered:
 		
-		- (v2) Packaged into a component bundle containing an AudioComponents Info.plist entry,
-		referring to an AudioComponentFactoryFunction. See AudioComponent.h.
+		- (v2) Packaged into a component bundle containing an `AudioComponents` Info.plist entry,
+		referring to an `AudioComponentFactoryFunction`. See AudioComponent.h.
 		
-		- (v2) AudioComponentRegister. Associates a component description with an
+		- (v2) AudioComponentRegister(). Associates a component description with an
 		AudioComponentFactoryFunction. See AudioComponent.h.
 		
 		- (v3) Packaged into an app extension containing an AudioComponents Info.plist entry.
@@ -701,7 +700,7 @@
 */
 @property (NS_NONATOMIC_IOSONLY, readonly, copy) NSArray<AUAudioUnitPreset *> *userPresets API_AVAILABLE(macos(10.15), ios(13.0), watchos(6.0), tvos(13.0));
 
-/*!	@method		saveUserPreset:userPreset:error
+/*!	@method		saveUserPreset:error
 	@brief		Persistently save the current state of the audio unit into a userPreset
 	@discussion
 		The new preset will be added to userPresets and will become selectable by assigning it
@@ -731,9 +730,9 @@
 		YES for success. NO in the event of a failure, in which case the error is returned in
 		outError.
  */
-- (BOOL)saveUserPreset:(AUAudioUnitPreset *)userPreset error:(NSError **) outError API_AVAILABLE(macos(10.15), ios(13.0), watchos(6.0), tvos(13.0));
+- (BOOL)saveUserPreset:(AUAudioUnitPreset *)userPreset error:(NSError **)outError API_AVAILABLE(macos(10.15), ios(13.0), watchos(6.0), tvos(13.0));
 
-/*!	@method		deleteUserPreset:userPreset:error
+/*!	@method		deleteUserPreset:error
 	@brief		Remove a user preset.
 	@discussion
 		The user preset will be removed from userPresets and will be permanently deleted.
@@ -756,9 +755,9 @@
 		YES for success. NO in the event of a failure, in which case the error is returned in
 		outError.
 */
-- (BOOL)deleteUserPreset:(AUAudioUnitPreset *)userPreset error:(NSError **) outError API_AVAILABLE(macos(10.15), ios(13.0), watchos(6.0), tvos(13.0));
+- (BOOL)deleteUserPreset:(AUAudioUnitPreset *)userPreset error:(NSError **)outError API_AVAILABLE(macos(10.15), ios(13.0), watchos(6.0), tvos(13.0));
 
-/*! @method		presetStateFor:userPreset:error
+/*! @method		presetStateFor:error
 	@brief		Retrieve the state stored in a user preset
  	@discussion
 		This method allows access to the contents of a preset without having to set that preset as
@@ -798,7 +797,7 @@
  													@kAUPresetNumberKey: NSNumber,
 													@kAUPresetDataKey : NSData
 */
-- (nullable NSDictionary<NSString *, id> *)presetStateFor:(AUAudioUnitPreset *)userPreset error:(NSError **) outError API_AVAILABLE(macos(10.15), ios(13.0), watchos(6.0), tvos(13.0));
+- (nullable NSDictionary<NSString *, id> *)presetStateFor:(AUAudioUnitPreset *)userPreset error:(NSError **)outError API_AVAILABLE(macos(10.15), ios(13.0), watchos(6.0), tvos(13.0));
 
 /*!	@property	supportsUserPresets
 	@brief		Specifies whether an audio unit supports loading and saving user presets
@@ -1013,7 +1012,7 @@
 */
 - (MIDICIProfileState *)profileStateForCable:(uint8_t)cable channel:(MIDIChannelNumber)channel API_AVAILABLE(macos(10.14), ios(12.0)) __WATCHOS_PROHIBITED __TVOS_PROHIBITED;
 
-/*!	@method		enableProfile:profile:cable:onChannel:error
+/*!	@method		enableProfile:cable:onChannel:error:
 	@brief		Enable a MIDI-CI Profile on the specified cable/channel.
 	@param	profile
 		The MIDI-CI profile to be enabled.
@@ -1032,7 +1031,7 @@
             onChannel:(MIDIChannelNumber)channel
                 error:(NSError **)outError API_AVAILABLE(macos(10.14), ios(12.0)) __WATCHOS_PROHIBITED __TVOS_PROHIBITED;
 
-/*!	@method		disableProfile:profile:cable:onChannel:error
+/*!	@method		disableProfile:cable:onChannel:error:
 	@brief		Disable a MIDI-CI Profile on the specified cable/channel.
 	@param	profile
 		The MIDI-CI profile to be disabled.
@@ -1180,7 +1179,7 @@
 		Bridged to the v2 property kAudioOutputUnitProperty_OSWorkgroup.
 */
 @property (NS_NONATOMIC_IOSONLY, readonly) os_workgroup_t osWorkgroup
-	API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0))
+	API_AVAILABLE(macos(11.0), ios(14.0), watchos(7.0), tvos(14.0))
 	__SWIFT_UNAVAILABLE_MSG("Swift is not supported for use with audio realtime threads");
 
 @end
@@ -1330,7 +1329,7 @@
 @property (NS_NONATOMIC_IOSONLY, readonly) AUAudioUnitBusType busType;
 
 /*! @property   ownerAudioUnit
- @brief         The audio unit that owns the bus.
+	@brief      The audio unit that owns the bus.
 */
 @property (NS_NONATOMIC_IOSONLY, readonly, assign) AUAudioUnit *ownerAudioUnit;
 
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AUAudioUnitImplementation.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AUAudioUnitImplementation.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AUAudioUnitImplementation.h	2020-06-12 00:02:48.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AUAudioUnitImplementation.h	2020-07-17 21:39:28.000000000 -0400
@@ -1,4 +1,4 @@
-#if (defined(USE_AUDIOTOOLBOX_PUBLIC_HEADERS) && USE_AUDIOTOOLBOX_PUBLIC_HEADERS) || !__has_include(<AudioToolboxCore/AUAudioUnitImplementation.h>)
+#if (defined(__USE_PUBLIC_HEADERS__) && __USE_PUBLIC_HEADERS__) || (defined(USE_AUDIOTOOLBOX_PUBLIC_HEADERS) && USE_AUDIOTOOLBOX_PUBLIC_HEADERS) || !__has_include(<AudioToolboxCore/AUAudioUnitImplementation.h>)
 /*!
 	@file		AUAudioUnitImplementation.h
  	@framework	AudioToolbox.framework
@@ -12,7 +12,7 @@
 @page AUExtensionPackaging Audio Unit Extension Packaging
 @discussion
 
-Audio Unit app extensions are available beginning with Mac OS X 10.11 and iOS 9.0.
+Audio Unit app extensions are available beginning with macOS 10.11 and iOS 9.0.
 For background on app extensions, see "App Extension Programming Guide."
 
 There are two types of audio unit extensions: UI, and non-UI. The principal class of an
@@ -27,7 +27,7 @@
 It also contains an AudioComponents array (see AudioComponent.h), and an optional
 AudioComponentBundle entry, for example:
 
-@textblock
+```
 	<key>NSExtension</key>
 	<dict>
 		<key>NSExtensionAttributes</key>
@@ -67,7 +67,7 @@
 		<key>NSExtensionPrincipalClass</key>
 		<string>____</string>
 	</dict>
-@/textblock
+```
 
 NSExtensionPointIdentifier
 : `com.apple.AudioUnit` or `com.apple.AudioUnit-UI`.
@@ -89,7 +89,7 @@
 	if the AU is implemented using AUAudioUnitV2Bridge.
 	See AudioComponent.h.
 
-Note that as of OS X version 10.12, the system has special support for installing both version 2
+Note that as of macOS version 10.12, the system has special support for installing both version 2
 (bundle-based) and version 3 (extension) implementations of the same audio unit. When two components
 are registered with the same type/subtype/manufacturer and version, normally the first one found
 is used. But if one is an audio unit extension and the other is not, then the audio unit extension's
@@ -217,7 +217,7 @@
 	of the OS. See <AudioToolbox/AudioWorkInterval.h> for more information.
 */
 @property (nonatomic, readonly) AURenderContextObserver renderContextObserver
-	API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0))
+	API_AVAILABLE(macos(11.0), ios(14.0), watchos(7.0), tvos(14.0))
 	__SWIFT_UNAVAILABLE_MSG("Swift is not supported for use with audio realtime threads");
 
 /*! @property	MIDIOutputBufferSizeHint
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AUCocoaUIView.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AUCocoaUIView.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AUCocoaUIView.h	2020-06-12 00:02:48.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AUCocoaUIView.h	2020-07-17 06:22:44.000000000 -0400
@@ -1,4 +1,4 @@
-#if (defined(USE_AUDIOTOOLBOX_PUBLIC_HEADERS) && USE_AUDIOTOOLBOX_PUBLIC_HEADERS) || !__has_include(<AudioToolboxCore/AUCocoaUIView.h>)
+#if (defined(__USE_PUBLIC_HEADERS__) && __USE_PUBLIC_HEADERS__) || (defined(USE_AUDIOTOOLBOX_PUBLIC_HEADERS) && USE_AUDIOTOOLBOX_PUBLIC_HEADERS) || !__has_include(<AudioToolboxCore/AUCocoaUIView.h>)
 /*!
 	@file		AUCocoaUIView.h
  	@framework	AudioToolbox.framework
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AUComponent.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AUComponent.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AUComponent.h	2020-07-01 15:09:27.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AUComponent.h	2020-07-17 21:41:29.000000000 -0400
@@ -1,8 +1,8 @@
-#if (defined(USE_AUDIOTOOLBOX_PUBLIC_HEADERS) && USE_AUDIOTOOLBOX_PUBLIC_HEADERS) || !__has_include(<AudioToolboxCore/AUComponent.h>)
+#if (defined(__USE_PUBLIC_HEADERS__) && __USE_PUBLIC_HEADERS__) || (defined(USE_AUDIOTOOLBOX_PUBLIC_HEADERS) && USE_AUDIOTOOLBOX_PUBLIC_HEADERS) || !__has_include(<AudioToolboxCore/AUComponent.h>)
 /*!
 	@file		AUComponent.h
  	@framework	AudioUnit.framework
- 	@copyright	(c) 2002-2015 Apple, Inc. All rights reserved.
+ 	@copyright	(c) 2002-2020 Apple Inc. All rights reserved.
 	@brief		C interfaces for working with Audio Units.
 
 	@discussion
@@ -17,7 +17,7 @@
 	Apple, the Manufacturer ID should be specified by an unique identifier
 	(as registered with apple). See AudioComponentDescription.
 
-	Audio unit types are of the following (see below for more information)
+	Audio unit types are of the following types (see below for more information)
 
 		kAudioUnitType_Output					= 'auou',
 		kAudioUnitType_MusicDevice				= 'aumu',
@@ -88,102 +88,101 @@
 
 /*!
     @enum           Audio Unit Types
-    @abstract		different types of audio units
-	@discussion		Audio units are classified into different types, where those types perform 
-					different roles and functions.
-					There are some general categories of functionality that apply across different 
-					types of audio units:
-					(1) Real-time usage
-						The audio unit will complete its operations in less time than is 
-						represented by the render buffer. All audio units with the exception of 
-						the OfflineEffect should meet this criteria
-					(2) Real-time I/O
-						Will request the same amount of audio input as it is being asked to 
-						produce for output. Effects, Panners, Mixers and MusicDevices are required 
-						to adhere to this restriction. FormatConverter's can with some constraints
-						be used in this situation (for instance, sample rate conversion, float-int),
-						but the host of the audio unit is responsible for insuring this.
-					(3) UI versus Programmatic usage
-						UI usage covers the case of using an audio unit in a Digital Audio 
-						Workstation (DAW) with appropriate UI (for example a filter in Garage Band 
-						or Logic). Effects, Panners, MusicDevices are all expected to be usable 
-						within this context. 
-						Programmatic usage is where an audio unit is used by a host app as part of
-						a general signal processing chain.
-						For instance, a mixer audio unit can be used to take several different 
-						audio sources in a game and mix them together. Mixers, Output units are 
-						for programmatic usage. FormatConverter and Generator types are generally
-						programmatic audio units, but if they can be used in a UI situation, they 
-						specify a custom view. The app can then use that to decide that, with 
-						appropriate constraints, the audio unit could be presented in a DAW type 
-						application. For instance, the AUConverter audio unit from apple can do 
-						sample rate conversion, etc, but has not general utility for a user in a 
-						DAW app. Apple's Varispeed or AUTimePitch audio units can be used to change
-						the playback rate and pitch and so could be used to good affect by a user 
-						in a DAW type environment, as well as just providing this general 
-						functionality to any program.
+    @abstract		Different types of audio units
+
+	Audio units are classified into different types, where those types perform different roles and
+	functions.
+
+	There are some general categories of functionality that apply across different types of audio
+	units:
+
+	1. Real-time usage.
+		The audio unit will complete its operations in less time than is represented by the render
+		buffer. All audio units with the exception of the OfflineEffect should meet this criteria.
+		
+	2. Real-time I/O.
+		Will request the same amount of audio input as it is being asked to produce for output.
+		Effects, Panners, Mixers and MusicDevices are required to adhere to this restriction.
+		FormatConverter's can with some constraints be used in this situation (for instance, sample
+		rate conversion, float-int), but the host of the audio unit is responsible for insuring
+		this.
+
+	3. UI versus Programmatic usage.
+		UI usage covers the case of using an audio unit in a Digital Audio Workstation (DAW) with
+		appropriate UI (for example a filter in Garage Band or Logic). Effects, Panners,
+		MusicDevices are all expected to be usable within this context. 
+
+		Programmatic usage is where an audio unit is used by a host app as part of a general signal
+		processing chain.
+
+		For instance, a mixer audio unit can be used to take several different audio sources in a
+		game and mix them together. Mixers, Output units are for programmatic usage. FormatConverter
+		and Generator types are generally programmatic audio units, but if they can be used in a UI
+		situation, they specify a custom view. The app can then use that to decide that, with
+		appropriate constraints, the audio unit could be presented in a DAW type application. For
+		instance, the AUConverter audio unit from apple can do sample rate conversion, etc, but has
+		not general utility for a user in a DAW app. Apple's Varispeed or AUTimePitch audio units
+		can be used to change the playback rate and pitch and so could be used to good affect by a
+		user in a DAW type environment, as well as just providing this general functionality to any
+		program.
 					
 	@constant		kAudioUnitType_Output
-					An output unit can be used as the head of an AUGraph. Apple provides a number 
-					of output units that interface directly with an audio device
+		An output unit can be used standalone or as part of an AUGraph or AVAudioEngine. Apple
+		provides a number of output units that interface directly with an audio device.
 					
 	@constant		kAudioUnitType_MusicDevice
-					Used to describe software musical instruments such as samplers and 
-					synthesisers. They respond to MIDI and create notes, which are then controlled
-					through parameters or MIDI control messages. See <AudioToolbox/MusicDevice.h>
+		A software musical instrument such as a sampler or synthesizer. They respond to MIDI and
+		create notes, which are then controlled through parameters or MIDI control messages. See
+		<AudioToolbox/MusicDevice.h>
 										
 	@constant		kAudioUnitType_MusicEffect
-					Is an effect that is also able to respond directly to MIDI control messages, 
-					typically through the mapping of these MIDI messages to different parameters 
-					of the effect's DSP algorithm.
+		An effect that is also able to respond directly to MIDI control messages, typically
+		through the mapping of these MIDI messages to different parameters of the effect's DSP
+		algorithm.
 					
 	@constant		kAudioUnitType_FormatConverter
-					A format converter is a general category for audio units that can change the 
-					format (for instance, sample rate conversion) from an input to an output, as 
-					well as other, non-I/O type manipulations (like a deferred render or varispeed 
-					type of operation). As such, a format converter can ask for as much or as 
-					little audio input to produce a given output. They are still expected to
-					complete their rendering within the time represented by the output buffer. 
-					For format converters that have some utility as an "audio effect or processor", 
-					it is quite common to provide an offline version of this audio unit as well. 
-					For instance, Apple ships a format converter (for use in a "real-time" like 
-					situation) and an offline version (for processing audio files) of the Time 
-					Pitch and Varispeed audio units.
+		A format converter is a general category for audio units that can change the format (for
+		instance, sample rate conversion) from an input to an output, as well as other, non-I/O type
+		manipulations (like a deferred render or varispeed type of operation). As such, a format
+		converter can ask for as much or as little audio input to produce a given output. They are
+		still expected to complete their rendering within the time represented by the output buffer.
+		For format converters that have some utility as an "audio effect or processor", it is quite
+		common to provide an offline version of this audio unit as well. For instance, Apple ships a
+		format converter (for use in a "real-time" like situation) and an offline version (for
+		processing audio files) of the Time Pitch and Varispeed audio units.
 					
 	@constant		kAudioUnitType_Effect
-					An audio unit that will process some x number of audio input samples to produce 
-					x number of audio output samples. The common case for an effect is to have a 
-					single input to a single output, though some effects take side-chain inputs as 
-					well. Effects can be run in "offline" contexts (such as processing a file), but 
-					they are expected to run in real-time. A delay unit or reverb is a good 
-					example of this.
+		An audio unit that will process some x number of audio input samples to produce x number of
+		audio output samples. The common case for an effect is to have a single input to a single
+		output, though some effects take side-chain inputs as well. Effects can be run in "offline"
+		contexts (such as processing a file), but they are expected to run in real-time. A delay
+		unit or reverb is a good example of this.
 					
 	@constant		kAudioUnitType_Mixer
-					An audio unit that takes some number of inputs, mixing them to provide 1 or 
-					more audio outputs. A stere mixer (mono and stereo inputs to produce one 
-					stereo output) is an example of this.
+		An audio unit that takes some number of inputs, mixing them to provide 1 or more audio
+		outputs. A stere mixer (mono and stereo inputs to produce one stereo output) is an example
+		of this.
 					
 	@constant		kAudioUnitType_Panner
-					A panner is a specialised effect that will pan a single audio input to a single
-					output. Panner units are required to support a collection of standardised 
-					parameters that specify the panning coordinates (aside from whatever custom 
-					parameters the panner may provide). A surround panner is an example of this
+		A panner is a specialised effect that will pan a single audio input to a single output.
+		Panner units are required to support a collection of standardised parameters that specify
+		the panning coordinates (aside from whatever custom parameters the panner may provide). A
+		surround panner is an example of this
 					
 	@constant		kAudioUnitType_Generator
-					A generator will have no audio input, but will just produce audio output. In 
-					some ways it is similar to a MusicDevice, except that a generator provides no 
-					MIDI input, or notion of "notes". A tone generator is a good example of this.
+		A generator will have no audio input, but will just produce audio output. In some ways it is
+		similar to a MusicDevice, except that a generator provides no MIDI input, or notion of
+		"notes". A tone generator is a good example of this.
 					
 	@constant		kAudioUnitType_OfflineEffect
-					An offline effect is used to process data from a file and is also used to 
-					publish a capability that cannot be run in real-time. For instance, the process
-					of normalisation requires seeing the entire audio input before the scalar to 
-					apply in the normalisation process can be estimated. As such, offline effects 
-					also have a notion of a priming stage that can be performed before the actual 
-					rendering/processing phase is executed.
+		An offline effect is used to process data from a file and is also used to publish a
+		capability that cannot be run in real-time. For instance, the process of normalization
+		requires seeing the entire audio input before the scalar to apply in the normalization
+		process can be estimated. As such, offline effects also have a notion of a priming stage
+		that can be performed before the actual rendering/processing phase is executed.
 
 	@constant		kAudioUnitType_MIDIProcessor
-					Plugins of this type process midi input and produce midi output. They do not produce audio.
+		Plugins of this type process MIDI input and produce MIDI output. They do not produce audio.
 
 */
 CF_ENUM(UInt32) {
@@ -202,7 +201,7 @@
 #if AU_SUPPORT_INTERAPP_AUDIO
 /*!
     @enum           Audio Unit Types (for inter-app audio)
-    @abstract		types of inter-app audio units
+    @abstract		Types of inter-app audio units.
 
     @constant       kAudioUnitType_RemoteEffect
     @constant       kAudioUnitType_RemoteGenerator
@@ -244,7 +243,7 @@
 #pragma mark Apple Audio Units
 /*!
     @enum           Apple audio unit manufacturer ID.
-    @discussion		the unique ID used to identifier audio units provided by Apple, Inc.
+    @abstract		The unique ID used to identifier audio units provided by Apple Inc.
 */
 CF_ENUM(UInt32) {
 	kAudioUnitManufacturer_Apple			= 'appl'
@@ -252,16 +251,16 @@
 	
 /*!
 	@enum			Apple input/output audio unit sub types
-	@discussion		These are the subtypes for the various input/output units that Apple ships. Input/output
-					units add an additional notion of Start and Stop.
-					see <AudioToolbox/AudioOutputUnit.h>
+	@abstract		Subtypes for the various input/output units that Apple ships.
+	@discussion		Input/output units add an additional notion of Start and Stop.
+					See <AudioToolbox/AudioOutputUnit.h>
 
 	@constant		kAudioUnitSubType_GenericOutput
 					A generic output unit provides the start/stop API, and provides the basic 
 					services to convert Linear PCM formats.
 
 	@constant		kAudioUnitSubType_VoiceProcessingIO
-						- Available on OS X and with iOS 3.0 or greater
+						- Available on macOS and with iOS 3.0 or greater
 					This audio unit can do input as well as output. Bus 0 is used for the output 
 					side, bus 1 is used to get audio input (thus, on the iPhone, it works in a 
 					very similar way to the Remote I/O). This audio unit does signal processing on 
@@ -275,25 +274,19 @@
 
 #if !TARGET_OS_IPHONE
 /*!
-	@enum			Apple input/output audio unit sub types (OS X)
+	@enum			Apple input/output audio unit sub types (macOS)
 	@constant		kAudioUnitSubType_HALOutput			
-						- desktop only (a.k.a. "AUHAL")
-					The audio unit that interfaces to any audio device. The user specifies which 
-					audio device to track. The audio unit can do input from the device as well as 
-					output to the device. Bus 0 is used for the output side, bus 1 is used
-					to get audio input from the device.
+		(a.k.a. "AUHAL")  The audio unit that interfaces to any audio device. The user specifies
+		which audio device to track. Bus 0 is used to send audio output to the device; bus 1 is used
+		to receive audio input from the device. Available on macOS only.
 					
 	@constant		kAudioUnitSubType_DefaultOutput		
-						- desktop only
-					A specialisation of AUHAL that is used to track the user's selection of the 
-					default device as set in the Sound Prefs
+		A specialization of AUHAL that is used to track the user's selection of the default device
+		as set in the Sound Prefs. Available on macOS only.
 					
 	@constant		kAudioUnitSubType_SystemOutput		
-						- desktop only
-					A specialisation of AUHAL that is used to track the user's selection of the 
-					device to use for sound effects, alerts
-					and other UI sounds.
-
+		A specialization of AUHAL that is used to track the user's selection of the device to use
+		for sound effects, alerts and other UI sounds. Available on macOS only.
 */
 CF_ENUM(UInt32) {
 	kAudioUnitSubType_HALOutput				= 'ahal',
@@ -304,9 +297,8 @@
 /*!
 	@enum			Apple input/output audio unit sub types (iOS)
 	@constant		kAudioUnitSubType_RemoteIO			
-					The audio unit that interfaces to the iOS audio system. The
-					audio unit can do input as well as output. Bus 0 is used for the output side, 
-					bus 1 is used to get audio input.
+		The audio unit that interfaces to the iOS audio system. Bus 0 is used to send audio output;
+		bus 1 is used to receive audio input.
 */
 CF_ENUM(UInt32) {
 	kAudioUnitSubType_RemoteIO				= 'rioc',
@@ -394,7 +386,7 @@
 
 #if !TARGET_OS_IPHONE
 /*!
-	@enum			Apple converter audio unit sub types (OS X only)
+	@enum			Apple converter audio unit sub types (macOS only)
 	@constant		kAudioUnitSubType_TimePitch
 					An audio unit that can be used to have independent control of both playback
 					rate and pitch. It provides a generic view, so can be used in both a UI and 
@@ -419,7 +411,7 @@
 
 /*!
 	@enum			Apple effect audio unit sub types 
-	@discussion		These are the subtypes for the various effect units that apple ships
+	@brief			These are the subtypes for the various effect units that apple ships
 
 	@constant		kAudioUnitSubType_Delay					
 						- desktop only
@@ -482,7 +474,7 @@
 
 #if !TARGET_OS_IPHONE
 /*!
-	@enum			Apple effect audio unit sub types (OS X only)
+	@enum			Apple effect audio unit sub types (macOS only)
 	@constant		kAudioUnitSubType_GraphicEQ				
 					A 10 or 31 band Graphic EQ
 	@constant		kAudioUnitSubType_MultiBandCompressor	
@@ -553,7 +545,7 @@
 
 #if !TARGET_OS_IPHONE
 /*!
-	@enum			Apple mixer audio unit sub types (OS X only)
+	@enum			Apple mixer audio unit sub types (macOS only)
 	@constant		kAudioUnitSubType_StereoMixer
 					Inputs can be mono or stereo. Single stereo output
 					
@@ -679,7 +671,7 @@
 					offline rendering actions are performed. It is used for those cases where the 
 					offline process needs it (for example, with an offline unit that normalises an 
 					audio file, it needs to see all of the audio data first before it can perform 
-					its normalisation)
+					its normalization)
 					
 	@constant		kAudioOfflineUnitRenderAction_Render
 					Once an offline unit has been successfully preflighted, it is then put into 
@@ -715,7 +707,7 @@
 
 /*!
 	@enum			Audio unit errors
-	@discussion		These are the various errors that can be returned by AudioUnit... API calls
+	@discussion		These are the various errors that can be returned by AudioUnit API calls
 
 	@constant		kAudioUnitErr_InvalidProperty
 					The property is not supported
@@ -1103,8 +1095,8 @@
 	@constant kAudioComponentRegistrationsChangedNotification
 	@abstract Notification generated when the set of available AudioComponents changes.
 	@discussion
-		Register for this notification name with [NSNotificationCenter defaultCenter] or
-		CFNotificationCenterGetLocalCenter(), using an object of NULL.
+		Register for this notification name with `[NSNotificationCenter defaultCenter]` or
+		`CFNotificationCenterGetLocalCenter()`, using an object of NULL.
 */
 extern const CFStringRef kAudioComponentRegistrationsChangedNotification
 												API_AVAILABLE(macos(10.11), ios(7.0), watchos(2.0), tvos(9.0));
@@ -1113,19 +1105,21 @@
 	@constant kAudioComponentInstanceInvalidationNotification
 	@abstract Notification generated when an audio unit extension process exits abnormally.
 	@discussion
-		Register for this notification name with [NSNotificationCenter defaultCenter] or
-		CFNotificationCenterGetLocalCenter(). The "object" refers to an AUAudioUnit instance to
+		Register for this notification name with `[NSNotificationCenter defaultCenter]` or
+		`CFNotificationCenterGetLocalCenter()`. The "object" refers to an AUAudioUnit instance to
 		be observed, or can be nil to observe all instances. The notification's userInfo
 		dictionary contains a key, "audioUnit", an NSValue whose pointerValue is the
 		AudioUnit or AudioComponentInstance which is wrapping the AUAudioUnit communicating with the
 		extension process. (This may be null if there is no such component instance.) For example:
 
+	```
 	[[NSNotificationCenter defaultCenter] addObserverForName:(NSString *)kAudioComponentInstanceInvalidationNotification object:nil queue:nil usingBlock:^(NSNotification *note) {
 		AUAudioUnit *auAudioUnit = (AUAudioUnit *)note.object;
 		NSValue *val = note.userInfo[@"audioUnit"];
 		AudioUnit audioUnit = (AudioUnit)val.pointerValue;
 		NSLog(@"Received kAudioComponentInstanceInvalidationNotification: auAudioUnit %@, audioUnit %p", auAudioUnit, audioUnit);
 	}];
+	```
 */
 extern const CFStringRef kAudioComponentInstanceInvalidationNotification
 												API_AVAILABLE(macos(10.11), ios(9.0), watchos(2.0), tvos(9.0));
@@ -1674,7 +1668,7 @@
  */
 extern NSImage * __nullable
 AudioComponentCopyIcon(AudioComponent comp) __attribute((ns_returns_retained))
-                                                API_AVAILABLE(macos(10.16)) API_UNAVAILABLE(ios, watchos, tvos);
+                                                API_AVAILABLE(macos(11.0)) API_UNAVAILABLE(ios, watchos, tvos);
 #endif
 #endif
 
@@ -1715,7 +1709,7 @@
 
 
 /*!
-	@enum			AudioUnitRange
+	enum			AudioUnitRange
 	@discussion		the range of selectors that are used to dispatch through to the various audio 
 					unit API
 
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AUGraph.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AUGraph.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AUGraph.h	2020-06-12 00:02:48.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AUGraph.h	2020-07-17 21:39:29.000000000 -0400
@@ -4,25 +4,24 @@
 	@copyright	(c) 2000-2015 by Apple, Inc., all rights reserved.
 	@abstract	API's to manage graphs of AudioUnits.
 
-	@discussion
-		An AUGraph is a complete description of an audio signal processing network. The AUGraph
-		API's maintain a set of AudioUnits, audio connections between their inputs and outputs, and
-		any callbacks used to provide inputs. It also allows the embedding of sub-graphs within
-		parent graphs to allow for a logical organization of parts of an overall signal chain. The
-		graph's AudioUnits do the actual audio processing.
-
-		The AUGraph may be introspected, in order to get complete information about all of the
-		AudioUnits in the graph.  The various nodes (AUNode) in the AUGraph representing AudioUnits
-		or sub graphs may be added or removed, and the interactions between them modified.
-
-		An AUGraph's state can be manipulated in both the rendering thread and in other threads.
-		Consequently, any activities that affect the state of the graph are guarded with locks and a
-		messaging model between any calling thread and the thread upon which the AUGraph's output
-		unit is called (the render thread).
-
-		An AUGraph will have a single head node - what is referred to below as its output unit. The
-		output unit is used to both start and stop the rendering operations of a graph, and as the
-		dispatch point for the safe manipulation of the state of the graph while it is running.
+	An AUGraph is a complete description of an audio signal processing network. The AUGraph
+	API's maintain a set of AudioUnits, audio connections between their inputs and outputs, and
+	any callbacks used to provide inputs. It also allows the embedding of sub-graphs within
+	parent graphs to allow for a logical organization of parts of an overall signal chain. The
+	graph's AudioUnits do the actual audio processing.
+
+	The AUGraph may be introspected, in order to get complete information about all of the
+	AudioUnits in the graph.  The various nodes (AUNode) in the AUGraph representing AudioUnits
+	or sub graphs may be added or removed, and the interactions between them modified.
+
+	An AUGraph's state can be manipulated in both the rendering thread and in other threads.
+	Consequently, any activities that affect the state of the graph are guarded with locks and a
+	messaging model between any calling thread and the thread upon which the AUGraph's output
+	unit is called (the render thread).
+
+	An AUGraph will have a single head node - what is referred to below as its output unit. The
+	output unit is used to both start and stop the rendering operations of a graph, and as the
+	dispatch point for the safe manipulation of the state of the graph while it is running.
 */
 
 #ifndef AudioToolbox_AUGraph_h
@@ -86,8 +85,8 @@
 #pragma mark -
 /*!
     @function	NewAUGraph
-    @abstract   creates a new AUGraph
-    @discussion	creates a new AUGraph
+    @abstract   Create a new AUGraph
+
     @param		outGraph		the new AUGraph object
 */
 extern OSStatus
@@ -95,8 +94,10 @@
 
 /*!
     @function	DisposeAUGraph
-    @abstract   dispose an AUGraph
-    @discussion	deallocates the AUGraph along with its nodes and their resources.
+    @abstract   Dispose an AUGraph
+
+	Deallocates the AUGraph along with its nodes and their resources.
+
     @param		inGraph		the AUGraph object to be disposed
 */
 extern OSStatus
@@ -105,15 +106,17 @@
 
 #pragma mark -
 #pragma mark Node State
-/*! 
-	@functiongroup AU Node management
-*/
+
+/// @name AU Node management
+/// @{
 
 /*!
     @function	AUGraphAddNode
     @abstract   Add a node to an AUGraph
-    @discussion	This creates a node in the graph that is an AudioUnit, using the supplied
-				AudioComponentDescription to find and open that unit.
+
+	Creates a node in the graph that is an AudioUnit, using the supplied
+	AudioComponentDescription to find and open that unit.
+
     @param		inGraph			the AUGraph object
     @param		inDescription	the AudioComponentDescription used to find and open the AudioUnit
     @param		outNode			the newly added node
@@ -126,8 +129,10 @@
 /*!
     @function	AUGraphRemoveNode
     @abstract   Remove a node from an AUGraph
-    @discussion	Nodes can be removed from any thread context. The output node of
-				the AUGraph cannot be removed while the graph is running.
+    
+	Nodes can be removed from any thread context. The output node of
+	the AUGraph cannot be removed while the graph is running.
+
     @param		inGraph			the AUGraph object
     @param		inNode			the node to be removed
 */
@@ -138,7 +143,7 @@
 /*!
     @function	AUGraphGetNodeCount
     @abstract   The number of nodes in an AUGraph
-    @discussion	The number of nodes in an AUGraph
+
     @param		inGraph				the AUGraph object
     @param		outNumberOfNodes	the number of nodes
 */
@@ -149,8 +154,10 @@
 /*!
     @function	AUGraphGetIndNode
     @abstract   Returns the node at a given index
-    @discussion	By using AUGraphGetNodeCount in conjunction with this call, you can
-				iterate through the nodes of an AUGraph.
+	
+	By using AUGraphGetNodeCount in conjunction with this call, you can
+	iterate through the nodes of an AUGraph.
+	
     @param		inGraph				the AUGraph object
     @param		inIndex				the index of the node to retrieve
 	@param		outNode				the node at that index
@@ -163,8 +170,10 @@
 /*!
     @function	AUGraphNodeInfo
     @abstract   Returns information about a particular AUNode
-    @discussion	You can pass in NULL for any of the out parameters if you're not interested
-				in that value.
+
+	You can pass in NULL for any of the out parameters if you're not interested
+	in that value.
+
     @param		inGraph				the AUGraph object
 	@param		inNode				the node to query
     @param		outDescription		the component description that would describe the AudioUnit of this node
@@ -175,23 +184,27 @@
 					AUNode									inNode,
 					AudioComponentDescription * __nullable	outDescription,
 					AudioUnit __nullable * __nullable		outAudioUnit)		AUGRAPH_DEPRECATED(10.5);
-			
+
+/// @}
 
 #if !TARGET_OS_IPHONE
 #pragma mark -
 #pragma mark Sub Graphs
-/*! 
-	@functiongroup Sub Graph Nodes
-*/
+
+/// @name Sub Graph Nodes
+/// @{
+
 /*!
     @function	AUGraphNewNodeSubGraph
     @abstract   Create a node that will represent a sub graph
-	@discussion	This will create a node that represents a contained or member AUGraph.
-				The AUGraph can be retrieved through the GetNodeInfoSubGraph call.
-				The member AUGraph is owned by the parent graph and will be disposed when
-				either:
-				(1) The parent graph is disposed
-				(2) The node is removed from the parent AUGraph
+
+	This will create a node that represents a contained or member AUGraph.
+	The AUGraph can be retrieved through the GetNodeInfoSubGraph call.
+	The member AUGraph is owned by the parent graph and will be disposed when
+	either:
+	1. The parent graph is disposed
+	2. The node is removed from the parent AUGraph
+
     @param		inGraph				the AUGraph object
 	@param		outNode				the node that is used to refer to the sub-graph
 */
@@ -202,7 +215,9 @@
 /*!
     @function	AUGraphGetNodeInfoSubGraph
     @abstract   Return an AUGraph represented by this node
-	@discussion	This will return the sub graph represented by this AUNode.
+	
+	This will return the sub graph represented by this AUNode.
+	
     @param		inGraph				the AUGraph object
 	@param		inNode				the node to query
 	@param		outSubGraph			the sub-graph
@@ -214,8 +229,10 @@
 								
 /*!
     @function	AUGraphIsNodeSubGraph
-    @abstract   Does the node represent a sub graph
-	@discussion	This will return true if the specified node represents a subgraph, false if not.
+    @abstract   Determine whether the node represents a sub graph
+
+	This will return true if the specified node represents a subgraph, false if not.
+	
     @param		inGraph				the AUGraph object
 	@param		inNode				the node to query
 	@param		outFlag				true if the node is a subgraph, false if not
@@ -227,17 +244,20 @@
 
 #endif // !TARGET_OS_IPHONE
 
+/// @}
+
 #pragma mark -
 #pragma mark Node Interactions
+/// @name Node Interactions
+/// @{
+
 /*! 
-	@functiongroup Node Interactions
-*/
-/*! 
-	@enum
 	@abstract	The different types of node interactions
-	@discussion We use the term interaction as a general term to describe some interaction 
-				of a node. Currently, the interactions of a node that the graph manages are
-				described below.
+	
+	We use the term interaction as a general term to describe some interaction 
+	of a node. Currently, the interactions of a node that the graph manages are
+	described below.
+
 	@constant	kAUNodeInteraction_Connection
 				connections between 2 audio units, 
 	@constant	kAUNodeInteraction_InputCallback
@@ -269,8 +289,10 @@
 /*! 
 	@struct		AUNodeRenderCallback
 	@abstract	A callback used to provide input to an audio unit
-	@discussion	Used to contain information when a callback is used
-				to provide input to the specific node's specified input
+	
+	Used to contain information when a callback is used
+	to provide input to the specific node's specified input
+
 	@var  		destNode
 	@var  		destInputNumber
 	@var  		cback
@@ -286,19 +308,20 @@
 /*! 
 	@struct		AUNodeInteraction
 	@abstract	Used to describe the interaction between/with a node
-	@discussion	This structure contains information about the interaction between
-				two nodes (in the case of a connection), or the input to a node
-				(in the case of a callback). 
-				
-				The type of the interaction is used to determine how to interpret the contents 
-				of the following union.
-
-				There may be other nodal interactions in the future, so NO ASSUMPTIONS should be made
-				that these are the only 2 nodal interaction types; you must always check the 
-				nodeInteractionType and only act on those types you understand
 	
-				Arrays of these structs can be returned, the addition of new members to the
-				nodeInteraction union will NOT change the size of this structure
+	This structure contains information about the interaction between
+	two nodes (in the case of a connection), or the input to a node
+	(in the case of a callback). 
+
+	The type of the interaction is used to determine how to interpret the contents 
+	of the following union.
+
+	There may be other nodal interactions in the future, so NO ASSUMPTIONS should be made
+	that these are the only 2 nodal interaction types; you must always check the 
+	nodeInteractionType and only act on those types you understand
+
+	Arrays of these structs can be returned, the addition of new members to the
+	nodeInteraction union will NOT change the size of this structure
 				
 	@var  		nodeInteractionType		the interaction type
 	@var  		nodeInteraction			a union providing information about the specified interaction
@@ -342,8 +365,9 @@
 /*! 
 	@function	AUGraphDisconnectNodeInput
 	@abstract	disconnect a node's input
-	@discussion	This can be used to disconnect either a connection or callback interaction
-				to the specified node input
+	
+	This can be used to disconnect either a connection or callback interaction
+	to the specified node input
 */
 extern OSStatus
 AUGraphDisconnectNodeInput(	AUGraph			inGraph,
@@ -353,7 +377,8 @@
 /*! 
 	@function	AUGraphClearConnections
 	@abstract	clear all of the interactions in a graph
-	@discussion	This will clear all connections and callback interactions of the nodes of a graph
+	
+	This will clear all connections and callback interactions of the nodes of a graph
 */
 extern OSStatus
 AUGraphClearConnections(	AUGraph			inGraph)				AUGRAPH_DEPRECATED(10.0);
@@ -361,7 +386,8 @@
 /*! 
 	@function	AUGraphGetNumberOfInteractions
 	@abstract	Retrieve the number of interactions of a graph
-	@discussion	The number of node interactions currently being managed by the graph
+
+	The number of node interactions currently being managed by the graph
 */
 extern OSStatus
 AUGraphGetNumberOfInteractions(	AUGraph				inGraph,
@@ -370,12 +396,14 @@
 /*! 
 	@function	AUGraphGetInteractionInfo
 	@abstract	Retrieve information about a particular interaction in a graph
-	@discussion	Returns information about a particular interaction. 
-				inInteractionIndex is based on the outNumInteractions value and is only valid if no 
-				edits to the graph's state have been made.
-				
-				An app can iterate through the interactions (as with the nodes) of a graph by retrieving
-				the number of interactions, and then iterating an index from 0 < numInteractions
+
+	Returns information about a particular interaction. 
+	inInteractionIndex is based on the outNumInteractions value and is only valid if no 
+	edits to the graph's state have been made.
+
+	An app can iterate through the interactions (as with the nodes) of a graph by retrieving
+	the number of interactions, and then iterating an index from 0 < numInteractions
+
 	@param		outInteraction		the interaction information at the specified index
 */
 extern OSStatus
@@ -386,7 +414,8 @@
 /*! 
 	@function	AUGraphCountNodeInteractions
 	@abstract	Retrieve the number of interactions of a graph's node
-	@discussion	The number of node interactions currently being managed by the graph for the specified node
+
+The number of node interactions currently being managed by the graph for the specified node.
 */
 extern OSStatus
 AUGraphCountNodeInteractions(	AUGraph				inGraph,
@@ -396,7 +425,7 @@
 /*! 
 	@function	AUGraphGetNodeInteractions
 	@abstract	Retrieve information about the interactions in a graph for a given node
-	@discussion	Retrieve information about the interactions in a graph for a given node 
+
 	@param		ioNumInteractions	
 					on input, specifies the number of interactions that can be returned
 					on output, specifies the number of interactions returned.
@@ -408,17 +437,16 @@
 							UInt32 *				ioNumInteractions,
 							AUNodeInteraction *		outInteractions)	AUGRAPH_DEPRECATED(10.5);
 
-
+/// @}
 
 #pragma mark -
-/*! 
-	@functiongroup Updating an AUGraph
-*/
+/// @name Updating an AUGraph
+/// @{
+
 /*! 
 	@function	AUGraphUpdate
 	@abstract	Updates the state of a running AUGraph
 	
-	@discussion
 	Call this after performing a series of "edits" on the AUGraph with calls 
 	such as AUGraphConnectNodeInput() to finalize those edits.
 	The call will be synchronous if outIsUpdated is NULL, 
@@ -458,15 +486,18 @@
 AUGraphUpdate(		AUGraph					inGraph,
 					Boolean	 * __nullable	outIsUpdated)			AUGRAPH_DEPRECATED(10.0);
 
+/// @}
+
 #pragma mark -
 #pragma mark State Management
-/*! 
-	@functiongroup AUGraph state management
-*/
+/// @name AUGraph state management
+/// @{
+
 /*!
 	@function	AUGraphOpen
 	@abstract	Open a graph
-	@discussion AudioUnits are open but not initialized (no resource allocation occurs here)
+
+	AudioUnits are open but not initialized (no resource allocation occurs here)
 */
 extern OSStatus
 AUGraphOpen(			AUGraph		inGraph)						AUGRAPH_DEPRECATED(10.0);
@@ -474,7 +505,8 @@
 /*!
 	@function	AUGraphClose
 	@abstract	Close a graph
-	@discussion all AudioUnits are closed - leaving only its nodal representation
+	
+	All AudioUnits are closed - leaving only its nodal representation
 */
 extern OSStatus
 AUGraphClose(			AUGraph		inGraph)						AUGRAPH_DEPRECATED(10.0);
@@ -482,12 +514,13 @@
 /*!
 	@function	AUGraphInitialize
 	@abstract	Initialise a graph
-	@discussion AudioUnitInitialize() is called on each opened node/AudioUnit
-				(get ready to render) and SubGraph that are involved in a
-				interaction. If the node is not involved, it is initialised
-				after it becomes involved in an interaction.
-				
-				A graph must be opened before it can be initialised.
+
+	AudioUnitInitialize() is called on each opened node/AudioUnit
+	(get ready to render) and SubGraph that are involved in a
+	interaction. If the node is not involved, it is initialised
+	after it becomes involved in an interaction.
+
+	A graph must be opened before it can be initialised.
 */
 extern OSStatus
 AUGraphInitialize(		AUGraph		inGraph)						AUGRAPH_DEPRECATED(10.0);
@@ -495,7 +528,8 @@
 /*!
 	@function	AUGraphUninitialize
 	@abstract	Uninitialise a graph
-	@discussion The member of the graph are uninitialised 
+
+	The member of the graph are uninitialised 
 */
 extern OSStatus
 AUGraphUninitialize(	AUGraph		inGraph)						AUGRAPH_DEPRECATED(10.0);
@@ -503,9 +537,10 @@
 /*!
 	@function	AUGraphStart
 	@abstract	Start a graph
-	@discussion Start() is called on the "head" node(s) of the AUGraph	(now rendering starts) 
+	
+	Start() is called on the "head" node(s) of the AUGraph (now rendering starts) 
 				
-				The graph must be initialised before it can be started
+	The graph must be initialised before it can be started.
 */
 extern OSStatus
 AUGraphStart(			AUGraph		inGraph)						AUGRAPH_DEPRECATED(10.0);
@@ -513,7 +548,8 @@
 /*!
 	@function	AUGraphStop
 	@abstract	Stop a graph
-	@discussion Stop() is called on the "head" node(s) of the AUGraph	(rendering is stopped)
+	
+	Stop() is called on the "head" node(s) of the AUGraph	(rendering is stopped)
 */
 extern OSStatus
 AUGraphStop(			AUGraph		inGraph)						AUGRAPH_DEPRECATED(10.0);
@@ -542,17 +578,19 @@
 extern OSStatus
 AUGraphIsRunning(		AUGraph		inGraph,
 						Boolean		*outIsRunning)					AUGRAPH_DEPRECATED(10.0);
-						
+
+/// @}
+
 #pragma mark -
 #pragma mark Utilities
-/*! 
-	@functiongroup AUGraph utilities
-*/
+/// @name AUGraph utilities
+/// @{
+
 /*!
 	@function	AUGraphGetCPULoad
 	@abstract	The CPU load of the graph
-	@discussion	Returns a short-term running average of the current CPU load
-				of the graph.		
+	
+	Returns a short-term running average of the current CPU load of the graph.		
 */
 extern OSStatus
 AUGraphGetCPULoad(		AUGraph		inGraph,
@@ -561,8 +599,9 @@
 /*!
 	@function	AUGraphGetMaxCPULoad
 	@abstract	The Maximum CPU load of the graph
-	@discussion	Returns the max CPU load of the graph since this call was last made 
-				or the graph was last started.
+	
+	Returns the max CPU load of the graph since this call was last made or the graph was last
+	started.
 */
 extern OSStatus
 AUGraphGetMaxCPULoad(	AUGraph		inGraph,
@@ -571,9 +610,10 @@
 /*!
 	@function	AUGraphAddRenderNotify
 	@abstract	Add a notification callback
-	@discussion	Add a callback that the graph will call every time the
-				graph renders. The callback will be called once before the graph's render
-				operation, and once after the render operation is complete.
+
+	Add a callback that the graph will call every time the graph renders. The callback will be
+	called once before the graph's render operation, and once after the render operation is
+	complete.
 */
 extern OSStatus
 AUGraphAddRenderNotify(			AUGraph					inGraph,
@@ -583,35 +623,46 @@
 /*!
 	@function	AUGraphRemoveRenderNotify
 	@abstract	Remove a notification callback
-	@discussion	Remove a previously added callback. You must provide both the callback
-				and the refCon that was used previously to add the callback.
+	
+	Remove a previously added callback. You must provide both the callback and the refCon that was
+	used previously to add the callback.
 */
 extern OSStatus
 AUGraphRemoveRenderNotify(		AUGraph					inGraph,
 								AURenderCallback 		inCallback,
 								void * __nullable		inRefCon)		AUGRAPH_DEPRECATED(10.2);
-	
+
+/// @}
+
 #pragma mark -
 #pragma mark Deprecated
 
 #if !TARGET_OS_IPHONE
 struct ComponentDescription;
+
 /*!
 	@function			AUGraphNewNode
-	@discussion		ClassInfo data should not be used with new nodes
+	
+	ClassInfo data should not be used with new nodes
+	
+	@param inClassData
+		must be null
+	
 	@deprecated	in 10.5, see AUGraphAddNode
 */
 extern OSStatus
 AUGraphNewNode(	AUGraph								inGraph,
 				const struct ComponentDescription	*inDescription,
-				UInt32								inClassDataSize,	// reserved: must be zero
+				UInt32								inClassDataSize,
 				const void							*inClassData,
 				AUNode								*outNode)			API_DEPRECATED("no longer supported", macos(10.0, 10.5)) API_UNAVAILABLE(ios, watchos, tvos);
 
 
 /*!
 	@function	AUGraphGetNodeInfo
-	@discussion		ClassInfo data should not be used with new nodes
+	
+	ClassInfo data should not be used with new nodes
+	
 	@deprecated	in 10.5, see AUGraphNodeInfo
 */
 extern OSStatus
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AUParameters.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AUParameters.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AUParameters.h	2020-07-01 15:09:27.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AUParameters.h	2020-07-17 06:22:44.000000000 -0400
@@ -1,4 +1,4 @@
-#if (defined(USE_AUDIOTOOLBOX_PUBLIC_HEADERS) && USE_AUDIOTOOLBOX_PUBLIC_HEADERS) || !__has_include(<AudioToolboxCore/AUParameters.h>)
+#if (defined(__USE_PUBLIC_HEADERS__) && __USE_PUBLIC_HEADERS__) || (defined(USE_AUDIOTOOLBOX_PUBLIC_HEADERS) && USE_AUDIOTOOLBOX_PUBLIC_HEADERS) || !__has_include(<AudioToolboxCore/AUParameters.h>)
 /*!
 	@file		AUParameters.h
  	@framework	AudioToolbox.framework
@@ -11,7 +11,6 @@
 #define AudioToolbox_AUParameters_h
 #ifdef __OBJC2__
 
-#import <AudioToolbox/AUComponent.h>
 #import <AudioToolbox/AudioUnitProperties.h>
 #import <Foundation/Foundation.h>
 
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AudioCodec.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AudioCodec.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AudioCodec.h	2020-07-01 15:08:16.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AudioCodec.h	2020-07-17 06:22:44.000000000 -0400
@@ -1,4 +1,4 @@
-#if (defined(USE_AUDIOTOOLBOX_PUBLIC_HEADERS) && USE_AUDIOTOOLBOX_PUBLIC_HEADERS) || !__has_include(<AudioToolboxCore/AudioCodec.h>)
+#if (defined(__USE_PUBLIC_HEADERS__) && __USE_PUBLIC_HEADERS__) || (defined(USE_AUDIOTOOLBOX_PUBLIC_HEADERS) && USE_AUDIOTOOLBOX_PUBLIC_HEADERS) || !__has_include(<AudioToolboxCore/AudioCodec.h>)
 /*==================================================================================================
      File:       AudioToolbox/AudioCodec.h
 
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AudioComponent.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AudioComponent.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AudioComponent.h	2020-06-12 00:02:48.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AudioComponent.h	2020-07-17 21:41:29.000000000 -0400
@@ -1,38 +1,38 @@
-#if (defined(USE_AUDIOTOOLBOX_PUBLIC_HEADERS) && USE_AUDIOTOOLBOX_PUBLIC_HEADERS) || !__has_include(<AudioToolboxCore/AudioComponent.h>)
+#if (defined(__USE_PUBLIC_HEADERS__) && __USE_PUBLIC_HEADERS__) || (defined(USE_AUDIOTOOLBOX_PUBLIC_HEADERS) && USE_AUDIOTOOLBOX_PUBLIC_HEADERS) || !__has_include(<AudioToolboxCore/AudioComponent.h>)
 /*!
 	@file		AudioComponent.h
  	@framework	AudioToolbox.framework
- 	@copyright	(c) 2007-2015 Apple, Inc. All rights reserved.
+ 	@copyright	(c) 2007-2020 Apple Inc. All rights reserved.
 	@brief		API's to locate, get information about, and open audio components.
 
 	@discussion
 
-	This file defines a collection of APIs to find, get information about, and open
+	This header file defines a collection of APIs to find, get information about, and open
 	audio components (such as audio units, audio codecs, and audio file components).
 
 	Originally, CoreServices' Component Manager was used for the registration, discovery, and
 	packaging of these loadable code modules. However, in order to provide an API that will be
-	supported going forward from Mac OS X 10.6 and iOS 2.0, it is advised that applications use the
+	supported going forward from macOS 10.6 and iOS 2.0, it is advised that applications use the
 	Audio Component APIs to find and load (open) audio components such as audio units.
 
 	The type "AudioComponent" or "AudioComponentInstance" should be seen and used as a distinct type
 	from the Component Manager types of "Component" and "ComponentInstance". It is never safe to
 	assume a direct cast is compatible between this type and the other.
 
-	Beginning with Mac OS X 10.7, AudioComponents can be registered and used directly without
+	Beginning with macOS 10.7, AudioComponents can be registered and used directly without
 	involving the Component Manager. The system scans certain directories for bundles with names
 	ending in ".audiocomp" or ".component" (the latter permits registering plug-ins in a single
 	bundle with both the Component Manager and the Audio Component system). These directories are
 	scanned non-recursively:
 
-		~/Library/Audio/Plug-Ins/Components
-		/Library/Audio/Plug-Ins/Components
-		/System/Library/Components
+	- ~/Library/Audio/Plug-Ins/Components
+	- /Library/Audio/Plug-Ins/Components
+	- /System/Library/Components
 
 	Bundles' Info.plist dictionaries should contain an "AudioComponents" item whose value
 	is an array of dictionaries, e.g.
 
-	@textblock
+	```
 		<key>AudioComponents</key>
 		<array>
 			<dict>
@@ -83,7 +83,7 @@
 				</array>
 			</dict>
 		</array>
-	@/textblock
+	```
 
 	The type, subtype and manufacturer keys correspond to the OSType fields of the
 	AudioComponentDescription structure. They can be strings if they are 4 ASCII characters;
@@ -92,7 +92,8 @@
 	The "factoryFunction" is the name of a AudioComponentFactoryFunction in the bundle's binary.
 
 
-	SANDBOX-SAFETY
+	Sandbox-Safety
+	--------------
 
 	The "sandboxSafe" key is used to indicate whether or not an AudioComponent can be loaded
 	directly into a sandboxed process. This key is reflected in the componentFlags field of the the
@@ -139,7 +140,8 @@
 	the unsafe AudioComponent to be opened and used.
 
 
-	TAGS
+	Tags
+	----
 
 	The "tags" key is an array of tags associated with the defined AudioComponent. The following are
 	the set of predefined standard tags that are localized and can be used in the audio unit
@@ -173,6 +175,9 @@
 #pragma mark Constants
 
 /*!
+	@enum		AudioComponentFlags
+	@brief		Flags found in AudioComponentDescription.componentFlags.
+	
 	@constant	kAudioComponentFlag_Unsearchable
 
 	When this bit in AudioComponentDescription's componentFlags is set, AudioComponentFindNext
@@ -220,7 +225,7 @@
         extension, since an extension's main binary cannot be dynamically loaded into another
         process.
         
-        An OS X host may request in-process loading of such audio units using
+        A macOS host may request in-process loading of such audio units using
         kAudioComponentInstantiation_LoadInProcess.
 
         kAudioComponentFlag_IsV3AudioUnit specifies whether an audio unit is implemented using API
@@ -231,7 +236,7 @@
     @constant kAudioComponentInstantiation_LoadOutOfProcess
         Attempt to load the component into a separate extension process.
     @constant kAudioComponentInstantiation_LoadInProcess
-        Attempt to load the component into the current process. Only available on OS X.
+        Attempt to load the component into the current process. Only available on macOS.
 */
 typedef CF_OPTIONS(UInt32, AudioComponentInstantiationOptions) {
     kAudioComponentInstantiation_LoadOutOfProcess   CF_ENUM_AVAILABLE(10_11,  9_0) = 1,
@@ -244,17 +249,18 @@
 
 /*!
     @struct         AudioComponentDescription
-    @discussion     A structure used to describe the unique and identifying IDs of an audio component 
+    @discussion     A structure describing the unique and identifying IDs of an audio component
     @var            componentType
-                        A unique 4-byte code identifying the generic type of an audio component
+                        A 4-char code identifying the generic type of an audio component.
     @var            componentSubType
-                        the particular flavor of this instance
+                        A 4-char code identifying the a specific individual component. type/
+                        subtype/manufacturer triples must be globally unique.
     @var            componentManufacturer
-                        vendor identification
+                        Vendor identification.
     @var            componentFlags
-                        must be set to zero unless a known specific value is requested
+                        Must be set to zero unless a known specific value is requested.
     @var            componentFlagsMask
-                        must be set to zero unless a known specific value is requested
+                        Must be set to zero unless a known specific value is requested.
 */
 #pragma pack(push, 4)
 typedef struct AudioComponentDescription {
@@ -463,7 +469,7 @@
         For components loaded from bundles, the icon will be that of the bundle.
 */
 extern NSImage * __nullable
-AudioComponentGetIcon(AudioComponent comp) API_DEPRECATED_WITH_REPLACEMENT("AudioComponentCopyIcon", macos(10.11, 10.16)) API_UNAVAILABLE(ios, watchos, tvos);
+AudioComponentGetIcon(AudioComponent comp) API_DEPRECATED_WITH_REPLACEMENT("AudioComponentCopyIcon", macos(10.11, 11.0)) API_UNAVAILABLE(ios, watchos, tvos);
 #endif
 
 /*!
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AudioConverter.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AudioConverter.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AudioConverter.h	2020-06-12 00:02:48.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AudioConverter.h	2020-07-17 21:39:28.000000000 -0400
@@ -1,22 +1,21 @@
-#if (defined(USE_AUDIOTOOLBOX_PUBLIC_HEADERS) && USE_AUDIOTOOLBOX_PUBLIC_HEADERS) || !__has_include(<AudioToolboxCore/AudioConverter.h>)
+#if (defined(__USE_PUBLIC_HEADERS__) && __USE_PUBLIC_HEADERS__) || (defined(USE_AUDIOTOOLBOX_PUBLIC_HEADERS) && USE_AUDIOTOOLBOX_PUBLIC_HEADERS) || !__has_include(<AudioToolboxCore/AudioConverter.h>)
 /*!
 	@file		AudioConverter.h
 	@framework	AudioToolbox.framework
 	@copyright	(c) 1985-2015 by Apple, Inc., all rights reserved.
     @abstract   API's to perform audio format conversions.
     
-    @discussion
-		AudioConverters convert between various linear PCM and compressed
-		audio formats. Supported transformations include:
-
-		- PCM float/integer/bit depth conversions
-		- PCM sample rate conversion
-		- PCM interleaving and deinterleaving
-		- encoding PCM to compressed formats
-		- decoding compressed formats to PCM
+	AudioConverters convert between various linear PCM and compressed
+	audio formats. Supported transformations include:
 
-		A single AudioConverter may perform more than one
-		of the above transformations.
+	- PCM float/integer/bit depth conversions
+	- PCM sample rate conversion
+	- PCM interleaving and deinterleaving
+	- encoding PCM to compressed formats
+	- decoding compressed formats to PCM
+
+	A single AudioConverter may perform more than one
+	of the above transformations.
 */
 
 #ifndef AudioToolbox_AudioConverter_h
@@ -57,7 +56,7 @@
 //=============================================================================
 
 /*!
-    @enum       AudioConverterPropertyID
+    @enum       AudioConverter Property IDs
     @abstract   The properties of an AudioConverter, accessible via AudioConverterGetProperty()
                 and AudioConverterSetProperty().
     
@@ -65,14 +64,17 @@
                     a UInt32 that indicates the size in bytes of the smallest buffer of input
                     data that can be supplied via the AudioConverterInputProc or as the input to
                     AudioConverterConvertBuffer
+
     @constant   kAudioConverterPropertyMinimumOutputBufferSize
                     a UInt32 that indicates the size in bytes of the smallest buffer of output
                     data that can be supplied to AudioConverterFillComplexBuffer or as the output to
                     AudioConverterConvertBuffer
+
     @constant   kAudioConverterPropertyMaximumInputPacketSize
                     a UInt32 that indicates the size in bytes of the largest single packet of
                     data in the input format. This is mostly useful for variable bit rate
                     compressed data (decoders).
+
     @constant   kAudioConverterPropertyMaximumOutputPacketSize
                     a UInt32 that indicates the size in bytes of the largest single packet of
                     data in the output format. This is mostly useful for variable bit rate
@@ -125,12 +127,13 @@
                     A simple example for splitting mono input to stereo output (instead of routing
                     the input to only the first output channel):
                     
-<pre>
-   // this should be as large as the number of output channels:
-  SInt32 channelMap[2] = { 0, 0 };
-  AudioConverterSetProperty(theConverter, kAudioConverterChannelMap, 
-    sizeof(channelMap), channelMap);
-</pre>
+	```
+	// this should be as large as the number of output channels:
+	SInt32 channelMap[2] = { 0, 0 };
+	AudioConverterSetProperty(theConverter, kAudioConverterChannelMap,
+	sizeof(channelMap), channelMap);
+	```
+
     @constant   kAudioConverterDecompressionMagicCookie
                     A void * pointing to memory set up by the caller. Required by some formats
                     in order to decompress the input data.
@@ -229,13 +232,13 @@
 //=============================================================================
 
 /*!
-    @enum       Mac OS X AudioConverter Properties
+    @enum       macOS AudioConverter Properties
 
     @constant   kAudioConverterPropertyDithering
 					A UInt32. Set to a value from the enum of dithering algorithms below. 
-					Zero means no dithering and is the default. (Mac OS X only.)
+					Zero means no dithering and is the default. (macOS only.)
     @constant   kAudioConverterPropertyDitherBitDepth
-					A UInt32. Dither is applied at this bit depth.  (Mac OS X only.)
+					A UInt32. Dither is applied at this bit depth.  (macOS only.)
 
 */
 CF_ENUM(AudioConverterPropertyID)
@@ -264,11 +267,16 @@
 
     @abstract   Constants to be used with kAudioConverterSampleRateConverterQuality.
 
-    @constant   kAudioConverterQuality_Max          maximum quality
-    @constant   kAudioConverterQuality_High         high quality
-    @constant   kAudioConverterQuality_Medium       medium quality
-    @constant   kAudioConverterQuality_Low          low quality
-    @constant   kAudioConverterQuality_Min          minimum quality
+    @constant   kAudioConverterQuality_Max
+    				maximum quality
+    @constant   kAudioConverterQuality_High
+    				high quality
+    @constant   kAudioConverterQuality_Medium
+    				medium quality
+    @constant   kAudioConverterQuality_Low
+    				low quality
+    @constant   kAudioConverterQuality_Min
+    				minimum quality
 */
 CF_ENUM(UInt32)
 {
@@ -338,6 +346,38 @@
     @struct     AudioConverterPrimeInfo
     @abstract   Specifies priming information.
     
+	When using AudioConverterFillComplexBuffer() (either a single call or a series of calls), some
+	conversions, particularly involving sample-rate conversion, ideally require a certain
+	number of input frames previous to the normal start input frame and beyond the end of
+	the last expected input frame in order to yield high-quality results.
+	
+	These are expressed in the leadingFrames and trailingFrames members of the structure.
+	
+	The very first call to AudioConverterFillComplexBuffer(), or first call after
+	AudioConverterReset(), will request additional input frames beyond those normally
+	expected in the input proc callback to fulfill this first AudioConverterFillComplexBuffer()
+	request. The number of additional frames requested, depending on the prime method, will
+	be approximately:
+
+	Prime method                  | Additional frames
+	------------------------------|----------------------
+	kConverterPrimeMethod_Pre     | leadingFrames + trailingFrames
+	kConverterPrimeMethod_Normal  | trailingFrames
+	kConverterPrimeMethod_None    | 0
+
+	Thus, in effect, the first input proc callback(s) may provide not only the leading
+	frames, but also may "read ahead" by an additional number of trailing frames depending
+	on the prime method.
+
+	kConverterPrimeMethod_None is useful in a real-time application processing live input,
+	in which case trailingFrames (relative to input sample rate) of through latency will be
+	seen at the beginning of the output of the AudioConverter.  In other real-time
+	applications such as DAW systems, it may be possible to provide these initial extra
+	audio frames since they are stored on disk or in memory somewhere and
+	kConverterPrimeMethod_Pre may be preferable.  The default method is
+	kConverterPrimeMethod_Normal, which requires no pre-seeking of the input stream and
+	generates no latency at the output.
+
     @var        leadingFrames
         Specifies the number of leading (previous) input frames, relative to the normal/desired
         start input frame, required by the converter to perform a high quality conversion. If
@@ -355,39 +395,6 @@
         kConverterPrimeMethod_None. If no more frames of input are available in the input stream
         (because, for example, the desired end frame is at the end of an audio file), then zero
         (silent) trailing frames will be synthesized for the client.
-            
-    @discussion
-        When using AudioConverterFillComplexBuffer() (either a single call or a series of calls), some
-        conversions, particularly involving sample-rate conversion, ideally require a certain
-        number of input frames previous to the normal start input frame and beyond the end of
-        the last expected input frame in order to yield high-quality results.
-        
-        These are expressed in the leadingFrames and trailingFrames members of the structure.
-        
-        The very first call to AudioConverterFillComplexBuffer(), or first call after
-        AudioConverterReset(), will request additional input frames beyond those normally
-        expected in the input proc callback to fulfill this first AudioConverterFillComplexBuffer()
-        request. The number of additional frames requested, depending on the prime method, will
-        be approximately:
-
-        <pre>
-            kConverterPrimeMethod_Pre       leadingFrames + trailingFrames
-            kConverterPrimeMethod_Normal    trailingFrames
-            kConverterPrimeMethod_None      0
-        </pre>
-
-        Thus, in effect, the first input proc callback(s) may provide not only the leading
-        frames, but also may "read ahead" by an additional number of trailing frames depending
-        on the prime method.
-
-        kConverterPrimeMethod_None is useful in a real-time application processing live input,
-        in which case trailingFrames (relative to input sample rate) of through latency will be
-        seen at the beginning of the output of the AudioConverter.  In other real-time
-        applications such as DAW systems, it may be possible to provide these initial extra
-        audio frames since they are stored on disk or in memory somewhere and
-        kConverterPrimeMethod_Pre may be preferable.  The default method is
-        kConverterPrimeMethod_Normal, which requires no pre-seeking of the input stream and
-        generates no latency at the output.
 */
 struct AudioConverterPrimeInfo {
     UInt32      leadingFrames;
@@ -399,6 +406,9 @@
 //  Errors
 //=============================================================================
 
+/*!
+	@enum AudioConverter errors
+*/
 CF_ENUM(OSStatus)
 {
     kAudioConverterErr_FormatNotSupported       = 'fmt?',
@@ -454,31 +464,30 @@
                     On successful return, points to a new AudioConverter instance.
     @result     An OSStatus result code.
     
-    @discussion
-                For a pair of linear PCM formats, the following conversions
-                are supported:
-                
-                <ul>
-                <li>addition and removal of channels, when the stream descriptions'
-                mChannelsPerFrame does not match. Channels may also be reordered and removed
-                using the kAudioConverterChannelMap property.</li>
-                <li>sample rate conversion</li>
-                <li>interleaving/deinterleaving, when the stream descriptions' (mFormatFlags &
-                kAudioFormatFlagIsNonInterleaved) does not match.</li>
-                <li>conversion between any pair of the following formats:</li>
-                    <ul>
-                    <li>8 bit integer, signed or unsigned</li>
-                    <li>16, 24, or 32-bit integer, big- or little-endian. Other integral
-                    bit depths, if high-aligned and non-packed, are also supported</li>
-                    <li>32 and 64-bit float, big- or little-endian.</li>
-                    </ul>
-                </ul>
-                
-                Also, encoding and decoding between linear PCM and compressed formats is
-                supported. Functions in AudioToolbox/AudioFormat.h return information about the
-                supported formats. When using a codec, you can use any supported PCM format (as
-                above); the converter will perform any necessary additional conversion between
-                your PCM format and the one created or consumed by the codec.
+	For a pair of linear PCM formats, the following conversions
+	are supported:
+	
+	<ul>
+	<li>addition and removal of channels, when the stream descriptions'
+	mChannelsPerFrame does not match. Channels may also be reordered and removed
+	using the kAudioConverterChannelMap property.</li>
+	<li>sample rate conversion</li>
+	<li>interleaving/deinterleaving, when the stream descriptions' (mFormatFlags &
+	kAudioFormatFlagIsNonInterleaved) does not match.</li>
+	<li>conversion between any pair of the following formats:</li>
+		<ul>
+		<li>8 bit integer, signed or unsigned</li>
+		<li>16, 24, or 32-bit integer, big- or little-endian. Other integral
+		bit depths, if high-aligned and non-packed, are also supported</li>
+		<li>32 and 64-bit float, big- or little-endian.</li>
+		</ul>
+	</ul>
+	
+	Also, encoding and decoding between linear PCM and compressed formats is
+	supported. Functions in AudioToolbox/AudioFormat.h return information about the
+	supported formats. When using a codec, you can use any supported PCM format (as
+	above); the converter will perform any necessary additional conversion between
+	your PCM format and the one created or consumed by the codec.
 */
 extern OSStatus
 AudioConverterNew(      const AudioStreamBasicDescription * inSourceFormat,
@@ -503,9 +512,8 @@
                     On successful return, points to a new AudioConverter instance.
     @result     An OSStatus result code.
     
-    @discussion
-                This function is identical to AudioConverterNew(), except that the client may
-                explicitly choose which codec to instantiate if there is more than one choice.
+	This function is identical to AudioConverterNew(), except that the client may
+	explicitly choose which codec to instantiate if there is more than one choice.
 */
 extern OSStatus
 AudioConverterNewSpecific(  const AudioStreamBasicDescription * inSourceFormat,
@@ -536,10 +544,9 @@
                     The AudioConverter to reset.
     @result     An OSStatus result code.
     
-    @discussion
-                Should be called whenever there is a discontinuity in the source audio stream
-                being provided to the converter. This will flush any internal buffers in the
-                converter.
+	Should be called whenever there is a discontinuity in the source audio stream
+	being provided to the converter. This will flush any internal buffers in the
+	converter.
 */
 
 extern OSStatus
@@ -628,12 +635,12 @@
     @result
                 Produces a buffer of output data from an AudioConverter, using the supplied
                 input buffer.
-    @discussion
-                <b>WARNING:</b> this function will fail for any conversion where there is a
-                variable relationship between the input and output data buffer sizes. This
-                includes sample rate conversions and most compressed formats. In these cases,
-                use AudioConverterFillComplexBuffer. Generally this function is only appropriate for
-                PCM-to-PCM conversions where there is no sample rate conversion.
+
+	WARNING: this function will fail for any conversion where there is a
+	variable relationship between the input and output data buffer sizes. This
+	includes sample rate conversions and most compressed formats. In these cases,
+	use AudioConverterFillComplexBuffer. Generally this function is only appropriate for
+	PCM-to-PCM conversions where there is no sample rate conversion.
 */
 extern OSStatus
 AudioConverterConvertBuffer(    AudioConverterRef               inAudioConverter,
@@ -664,23 +671,22 @@
                     The inInputDataProcUserData parameter passed to AudioConverterFillComplexBuffer().
     @result     An OSStatus result code.
     
-    @discussion
-                This callback function supplies input to AudioConverterFillComplexBuffer.
-                
-                The AudioConverter requests a minimum number of packets (*ioNumberDataPackets).
-                The callback may return one or more packets. If this is less than the minimum,
-                the callback will simply be called again in the near future.
-
-                The callback manipulates the members of ioData to point to one or more buffers
-                of audio data (multiple buffers are used with non-interleaved PCM data). The
-                callback is responsible for not freeing or altering this buffer until it is
-                called again.
-
-                If the callback returns an error, it must return zero packets of data.
-                AudioConverterFillComplexBuffer will stop producing output and return whatever
-                output has already been produced to its caller, along with the error code. This
-                mechanism can be used when an input proc has temporarily run out of data, but
-                has not yet reached end of stream.
+	This callback function supplies input to AudioConverterFillComplexBuffer.
+	
+	The AudioConverter requests a minimum number of packets (*ioNumberDataPackets).
+	The callback may return one or more packets. If this is less than the minimum,
+	the callback will simply be called again in the near future.
+
+	The callback manipulates the members of ioData to point to one or more buffers
+	of audio data (multiple buffers are used with non-interleaved PCM data). The
+	callback is responsible for not freeing or altering this buffer until it is
+	called again.
+
+	If the callback returns an error, it must return zero packets of data.
+	AudioConverterFillComplexBuffer will stop producing output and return whatever
+	output has already been produced to its caller, along with the error code. This
+	mechanism can be used when an input proc has temporarily run out of data, but
+	has not yet reached end of stream.
 */
 typedef OSStatus
 (*AudioConverterComplexInputDataProc)(  AudioConverterRef               inAudioConverter,
@@ -715,9 +721,8 @@
                     uses packet descriptions).
     @result     An OSStatus result code.
 
-    @discussion
-                Produces a buffer list of output data from an AudioConverter. The supplied input
-                callback function is called whenever necessary.
+	Produces a buffer list of output data from an AudioConverter. The supplied input
+	callback function is called whenever necessary.
 */
 extern OSStatus
 AudioConverterFillComplexBuffer(    AudioConverterRef                   inAudioConverter,
@@ -743,12 +748,12 @@
     @param      outOutputData
                     The converted output data is written to this buffer list.
     @result     An OSStatus result code.
-    @discussion
-                <b>WARNING:</b> this function will fail for any conversion where there is a
-                variable relationship between the input and output data buffer sizes. This
-                includes sample rate conversions and most compressed formats. In these cases,
-                use AudioConverterFillComplexBuffer. Generally this function is only appropriate for
-                PCM-to-PCM conversions where there is no sample rate conversion.
+
+	@warning	This function will fail for any conversion where there is a
+	variable relationship between the input and output data buffer sizes. This
+	includes sample rate conversions and most compressed formats. In these cases,
+	use AudioConverterFillComplexBuffer. Generally this function is only appropriate for
+	PCM-to-PCM conversions where there is no sample rate conversion.
 */
 extern OSStatus
 AudioConverterConvertComplexBuffer( AudioConverterRef               inAudioConverter,
@@ -819,24 +824,22 @@
                     The inInputDataProcUserData parameter passed to AudioConverterFillBuffer().
     @result     An OSStatus result code.
     
-    @discussion
-                <b>NOTE:</b> This API is now deprecated, 
-                use AudioConverterFillComplexBuffer instead.
-
-                This callback function supplies input to AudioConverterFillBuffer.
-                
-                The AudioConverter requests a minimum amount of data (*ioDataSize). The callback
-                may return any amount of data. If it is less than than the minimum, the callback
-                will simply be called again in the near future.
-
-                The callback supplies a pointer to a buffer of audio data. The callback is
-                responsible for not freeing or altering this buffer until it is called again.
-                
-                If the callback returns an error, it must return zero bytes of data.
-                AudioConverterFillBuffer will stop producing output and return whatever output
-                has already been produced to its caller, along with the error code. This
-                mechanism can be used when an input proc has temporarily run out of data, but
-                has not yet reached end of stream.
+	This callback function supplies input to AudioConverterFillBuffer.
+	
+	The AudioConverter requests a minimum amount of data (*ioDataSize). The callback
+	may return any amount of data. If it is less than than the minimum, the callback
+	will simply be called again in the near future.
+
+	The callback supplies a pointer to a buffer of audio data. The callback is
+	responsible for not freeing or altering this buffer until it is called again.
+	
+	If the callback returns an error, it must return zero bytes of data.
+	AudioConverterFillBuffer will stop producing output and return whatever output
+	has already been produced to its caller, along with the error code. This
+	mechanism can be used when an input proc has temporarily run out of data, but
+	has not yet reached end of stream.
+
+	@deprecated This API is now deprecated,  use AudioConverterFillComplexBuffer instead.
 */
 typedef OSStatus
 (*AudioConverterInputDataProc)( AudioConverterRef           inAudioConverter,
@@ -862,12 +865,10 @@
                     The buffer into which the converted data is written.
     @result     An OSStatus result code.
     
-    @discussion
-                <b>NOTE:</b> This API is now deprecated, 
-                use AudioConverterFillComplexBuffer instead.
+	Produces a buffer of output data from an AudioConverter. The supplied input
+	callback function is called whenever necessary.             
 
-                Produces a buffer of output data from an AudioConverter. The supplied input
-                callback function is called whenever necessary.             
+	@deprecated This API is now deprecated,  use AudioConverterFillComplexBuffer instead.
 */
 #if !TARGET_OS_IPHONE
 extern OSStatus
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AudioFile.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AudioFile.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AudioFile.h	2020-07-01 15:08:16.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AudioFile.h	2020-07-17 21:39:29.000000000 -0400
@@ -1,4 +1,4 @@
-#if (defined(USE_AUDIOTOOLBOX_PUBLIC_HEADERS) && USE_AUDIOTOOLBOX_PUBLIC_HEADERS) || !__has_include(<AudioToolboxCore/AudioFile.h>)
+#if (defined(__USE_PUBLIC_HEADERS__) && __USE_PUBLIC_HEADERS__) || (defined(USE_AUDIOTOOLBOX_PUBLIC_HEADERS) && USE_AUDIOTOOLBOX_PUBLIC_HEADERS) || !__has_include(<AudioToolboxCore/AudioFile.h>)
 /*!
 	@file		AudioFile.h
 	@framework	AudioToolbox.framework
@@ -31,7 +31,7 @@
 typedef UInt32 AudioFileTypeID;
 
 /*!
-    @enum Audio File Types
+    Audio File Types
     @abstract   Constants for the built-in audio file types.
     @discussion These constants are used to indicate the type of file to be written, or as a hint to
 					what type of file to expect from data provided.
@@ -101,7 +101,7 @@
 };
 
 /*!
-    @enum AudioFile error codes
+    AudioFile error codes
     @abstract   These are the error codes returned from the AudioFile API.
     @constant   kAudioFileUnspecifiedError 
 		An unspecified error has occurred.
@@ -202,7 +202,7 @@
 typedef UInt32			AudioFilePropertyID;
 
 /*!
-    @enum		AudioFileLoopDirection
+    enum		AudioFileLoopDirection
     @abstract   These constants describe the playback direction of a looped segment of a file.
     @constant   kAudioFileLoopDirection_NoLooping
 					The segment is not looped.
@@ -246,9 +246,10 @@
 
 
 /*!
-    @enum		AudioFileMarkerType
+    enum		AudioFileMarkerType
     @abstract   constants for types of markers within a file. Used in the mType field of AudioFileMarker.
-    @constant   kAudioFileMarkerType_Generic		A generic marker. See CAFFile.h for marker types specific to CAF files.
+    @constant   kAudioFileMarkerType_Generic
+    				A generic marker. See CAFFile.h for marker types specific to CAF files.
 */
 CF_ENUM(UInt32) {
 	kAudioFileMarkerType_Generic			= 0,
@@ -1426,7 +1427,7 @@
     @param outNewFileRef	if successful, the FSRef of the newly created file.
     @param outAudioFile		if successful, an AudioFileID that can be used for subsequent AudioFile calls.
     @result					returns noErr if successful.
-	@deprecated				in Mac OS X 10.6, see AudioFileCreateWithURL
+	@deprecated				in macOS 10.6, see AudioFileCreateWithURL
 */
 extern OSStatus	
 AudioFileCreate (	const struct FSRef					*inParentRef, 
@@ -1450,7 +1451,7 @@
     @param outAudioFile		upon success, an AudioFileID that can be used for subsequent
 							AudioFile calls.
     @result					returns noErr if successful.
-	@deprecated				in Mac OS X 10.6, see AudioFileCreateWithURL
+	@deprecated				in macOS 10.6, see AudioFileCreateWithURL
 */
 extern OSStatus	
 AudioFileInitialize (	const struct FSRef					*inFileRef,
@@ -1472,7 +1473,7 @@
     @param outAudioFile		upon success, an AudioFileID that can be used for subsequent
 							AudioFile calls.
     @result					returns noErr if successful.
-	@deprecated				in Mac OS X 10.6, see AudioFileOpenURL
+	@deprecated				in macOS 10.6, see AudioFileOpenURL
 */
 extern OSStatus	
 AudioFileOpen (	const struct FSRef		*inFileRef,
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AudioFileComponent.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AudioFileComponent.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AudioFileComponent.h	2020-06-12 00:02:48.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AudioFileComponent.h	2020-07-17 06:22:44.000000000 -0400
@@ -1,4 +1,4 @@
-#if (defined(USE_AUDIOTOOLBOX_PUBLIC_HEADERS) && USE_AUDIOTOOLBOX_PUBLIC_HEADERS) || !__has_include(<AudioToolboxCore/AudioFileComponent.h>)
+#if (defined(__USE_PUBLIC_HEADERS__) && __USE_PUBLIC_HEADERS__) || (defined(USE_AUDIOTOOLBOX_PUBLIC_HEADERS) && USE_AUDIOTOOLBOX_PUBLIC_HEADERS) || !__has_include(<AudioToolboxCore/AudioFileComponent.h>)
 /*!
 	@file		AudioFileComponent.h
 	@framework	AudioToolbox.framework
@@ -25,9 +25,6 @@
 //	Includes
 //==================================================================================================
 
-#include <Availability.h>
-#include <TargetConditionals.h>
-
 #include <AudioToolbox/AudioComponent.h>
 #include <AudioToolbox/AudioFile.h>
 
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AudioFileStream.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AudioFileStream.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AudioFileStream.h	2020-07-01 15:08:15.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AudioFileStream.h	2020-07-17 21:41:28.000000000 -0400
@@ -1,4 +1,4 @@
-#if (defined(USE_AUDIOTOOLBOX_PUBLIC_HEADERS) && USE_AUDIOTOOLBOX_PUBLIC_HEADERS) || !__has_include(<AudioToolboxCore/AudioFileStream.h>)
+#if (defined(__USE_PUBLIC_HEADERS__) && __USE_PUBLIC_HEADERS__) || (defined(USE_AUDIOTOOLBOX_PUBLIC_HEADERS) && USE_AUDIOTOOLBOX_PUBLIC_HEADERS) || !__has_include(<AudioToolboxCore/AudioFileStream.h>)
 /*!
 	@file		AudioFileStream.h
 	@framework	AudioToolbox.framework
@@ -33,8 +33,6 @@
 //	Includes
 //=============================================================================
 
-#include <Availability.h>
-#include <CoreAudioTypes/CoreAudioTypes.h>
 #include <AudioToolbox/AudioFile.h>
 
 CF_ASSUME_NONNULL_BEGIN
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AudioFormat.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AudioFormat.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AudioFormat.h	2020-07-01 15:08:15.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AudioFormat.h	2020-07-17 21:41:28.000000000 -0400
@@ -1,4 +1,4 @@
-#if (defined(USE_AUDIOTOOLBOX_PUBLIC_HEADERS) && USE_AUDIOTOOLBOX_PUBLIC_HEADERS) || !__has_include(<AudioToolboxCore/AudioFormat.h>)
+#if (defined(__USE_PUBLIC_HEADERS__) && __USE_PUBLIC_HEADERS__) || (defined(USE_AUDIOTOOLBOX_PUBLIC_HEADERS) && USE_AUDIOTOOLBOX_PUBLIC_HEADERS) || !__has_include(<AudioToolboxCore/AudioFormat.h>)
 /*!
 	@file		AudioFormat.h
 	@framework	AudioToolbox.framework
@@ -35,7 +35,7 @@
 typedef UInt32	AudioFormatPropertyID;
 
 /*!
-    @enum		PanningMode
+    @enum		AudioPanningMode
     @abstract   Different panning algorithms.
     @constant   kPanningMode_SoundField
 					Sound field panning algorithm
@@ -435,7 +435,7 @@
 	@enum           AudioCodecComponentType
  
 	@discussion     Collection of audio codec component types.
-					(On Mac OS X these declarations are in AudioToolbox/AudioCodec.h).
+					(On macOS these declarations are in AudioToolbox/AudioCodec.h).
  
 	@constant		kAudioDecoderComponentType
 					A codec that translates data in some other format into linear PCM.
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AudioOutputUnit.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AudioOutputUnit.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AudioOutputUnit.h	2020-06-12 00:02:48.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AudioOutputUnit.h	2020-07-17 06:22:44.000000000 -0400
@@ -1,4 +1,4 @@
-#if (defined(USE_AUDIOTOOLBOX_PUBLIC_HEADERS) && USE_AUDIOTOOLBOX_PUBLIC_HEADERS) || !__has_include(<AudioToolboxCore/AudioOutputUnit.h>)
+#if (defined(__USE_PUBLIC_HEADERS__) && __USE_PUBLIC_HEADERS__) || (defined(USE_AUDIOTOOLBOX_PUBLIC_HEADERS) && USE_AUDIOTOOLBOX_PUBLIC_HEADERS) || !__has_include(<AudioToolboxCore/AudioOutputUnit.h>)
 /*!
 	@file		AudioOutputUnit.h
  	@framework	AudioToolbox.framework
@@ -9,7 +9,6 @@
 #ifndef AudioUnit_AudioOutputUnit_h
 #define AudioUnit_AudioOutputUnit_h
 
-#include <Availability.h>
 #include <AudioToolbox/AUComponent.h>
 
 CF_ASSUME_NONNULL_BEGIN
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AudioQueue.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AudioQueue.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AudioQueue.h	2020-07-01 15:08:15.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AudioQueue.h	2020-07-17 21:41:28.000000000 -0400
@@ -4,15 +4,13 @@
 	@copyright	(c) 2006-2015 by Apple, Inc., all rights reserved.
     @abstract   API's to record and play audio buffers.
 
-    @discussion
-    
-	Audio queues are software objects you use for recording or playing audio in Mac OS X. Audio
+	Audio queues are software objects you use for recording or playing audio. Audio
 	queues perform the following tasks:
 
-		- Connect to audio hardware
-		- Manage audio data buffers
-		- Employ codecs, as necessary, for compressed audio formats
-		- Mediate playback or recording
+	- Connect to audio hardware
+	- Manage audio data buffers
+	- Employ codecs, as necessary, for compressed audio formats
+	- Mediate playback or recording
 
 	Audio queues can record and play audio in linear PCM, in compressed formats (such as Apple
 	Lossless, AAC, and MP3), and in other formats for which users have installed codecs. The API set
@@ -64,29 +62,29 @@
 typedef UInt32      AudioQueueParameterID;
 
 /*!
-    @typedef    AudioQueueParameterID
+    @typedef    AudioQueueParameterValue
     @abstract   A value for an audio queue parameter.
 */
 typedef Float32     AudioQueueParameterValue;
 
 /*!
     @typedef    AudioQueueRef
-    @abstract   Defines an opaque data type that represents an audio queue.
+    @abstract   An opaque data type that represents an audio queue.
 */
 typedef struct OpaqueAudioQueue *   AudioQueueRef;
 
 /*!
     @typedef    AudioQueueTimelineRef
-    @abstract   Defines an opaque data type that represents an audio queue timeline.
-    @discussion
-        You can use this object to observe any overloads in the audio device associated with the
-        audio queue. A timeline object receives notifications of discontinuities in the audio
-        hardware's sample timeline--for instance, a period of silence when sound was expected.
-        Causes of discontinuities include changes in the device state or processing overloads.
-        See Technical Q & A: QA 1467 for a discussion of Core Audio overload warnings. These
-        warnings indicate you are taking too long to process audio data and the system has cut
-        you off. You query a timeline object by passing it as a parameter to
-        AudioQueueGetCurrentTime, which means a discontinuity has occurred.
+    @abstract   An opaque data type that represents an audio queue timeline.
+
+	You can use this object to observe any overloads in the audio device associated with the
+	audio queue. A timeline object receives notifications of discontinuities in the audio
+	hardware's sample timeline--for instance, a period of silence when sound was expected.
+	Causes of discontinuities include changes in the device state or processing overloads.
+	See Technical Q & A: QA 1467 for a discussion of Core Audio overload warnings. These
+	warnings indicate you are taking too long to process audio data and the system has cut
+	you off. You query a timeline object by passing it as a parameter to
+	AudioQueueGetCurrentTime, which means a discontinuity has occurred.
 */
 typedef struct OpaqueAudioQueueTimeline *   AudioQueueTimelineRef;
 
@@ -98,58 +96,69 @@
     @enum Result Codes
     @abstract   The OSStatus result codes returned by Audio Queue functions.
 
-    @constant   kAudioQueueErr_InvalidBuffer        The specified buffer does not belong to the
-                                                    audio queue.
-    @constant   kAudioQueueErr_BufferEmpty          The buffer is empty (that is, the
-                                                    mAudioDataByteSize field = 0).
-    @constant   kAudioQueueErr_DisposalPending      The function cannot act on the audio queue
-                                                    because it is being asynchronously disposed of.
-    @constant   kAudioQueueErr_InvalidProperty      The specified property ID is invalid.
-    @constant   kAudioQueueErr_InvalidPropertySize  The size of the specified property is invalid.
-    @constant   kAudioQueueErr_InvalidParameter     The specified parameter ID is invalid.
-    @constant   kAudioQueueErr_CannotStart          The audio queue has encountered a problem and
-                                                    cannot start.
-    @constant   kAudioQueueErr_InvalidDevice        The device assigned to the queue could not
-                                                    be located, or is not properly configured.
-    @constant   kAudioQueueErr_BufferInQueue        The buffer cannot be disposed of when it is
-                                                    enqueued.
-    @constant   kAudioQueueErr_InvalidRunState      The queue is running but the function can
-                                                    only operate on the queue when it is stopped,
-                                                    or vice versa.
-    @constant   kAudioQueueErr_InvalidQueueType     The queue is an input queue but the function can
-                                                    only operate on an output queue, or vice versa.
-    @constant   kAudioQueueErr_Permissions          You do not have the required permissions to call 
-                                                    the function
-    @constant   kAudioQueueErr_InvalidPropertyValue The specified property value is invalid.
-    @constant   kAudioQueueErr_PrimeTimedOut        During Prime, the queue's AudioConverter failed to
-                                                    convert the requested number of sample frames.
-    @constant   kAudioQueueErr_CodecNotFound        The required audio codec was not found.
-    @constant   kAudioQueueErr_InvalidCodecAccess   Access to the required codec is not permitted
-                                                    (possibly due to incompatible AudioSession
-                                                    settings on iPhoneOS).
-    @constant   kAudioQueueErr_QueueInvalidated     On iPhoneOS, the audio server has exited, causing
-                                                    this audio queue to have become invalid.
-    @constant   kAudioQueueErr_TooManyTaps          There can only be one processing tap per
-                                                    audio queue.
-    @constant   kAudioQueueErr_InvalidTapContext    GetTapSourceAudio can only be called from the
-                                                    tap's callback.
-    @constant   kAudioQueueErr_InvalidTapType       GetTapQueueTime can only be called on an output queue's
-                                                    tap.
-    @constant   kAudioQueueErr_RecordUnderrun       During recording, data was lost because there
-                                                    was no enqueued buffer into which to store it.
-    @constant   kAudioQueueErr_BufferEnqueuedTwice  A buffer was enqueued twice on an input queue
-                                                    (before being returned as a result of being filled
-                                                    or from Reset).
-    @constant   kAudioQueueErr_CannotStartYet       Starting the audio queue failed because an internal
-                                                    reconfiguration (typically initiated by a hardware
-                                                    stream format or sample rate change) was in progress.
-                                                    Sleeping briefly and retrying is recommended.
-    @constant   kAudioQueueErr_EnqueueDuringReset   During Reset, Stop, or Dispose, it is not
-                                                    permitted to enqueue buffers.
-    @constant   kAudioQueueErr_InvalidOfflineMode   The operation requires the queue to be in
-                                                    offline mode but it isn't, or vice versa.
-                                                    (Offline mode is entered and exited via
-                                                    AudioQueueSetOfflineRenderFormat).
+    @constant   kAudioQueueErr_InvalidBuffer
+    				The specified buffer does not belong to the audio queue.
+    @constant   kAudioQueueErr_BufferEmpty
+    				The buffer is empty (that is, the mAudioDataByteSize field = 0).
+    @constant   kAudioQueueErr_DisposalPending
+    				The function cannot act on the audio queue because it is being asynchronously
+    				disposed of.
+    @constant   kAudioQueueErr_InvalidProperty
+    				The specified property ID is invalid.
+    @constant   kAudioQueueErr_InvalidPropertySize
+    				The size of the specified property is invalid.
+    @constant   kAudioQueueErr_InvalidParameter
+    				The specified parameter ID is invalid.
+    @constant   kAudioQueueErr_CannotStart
+    				The audio queue has encountered a problem and cannot start.
+    @constant   kAudioQueueErr_InvalidDevice
+    				The device assigned to the queue could not be located, or is not properly
+    				configured.
+    @constant   kAudioQueueErr_BufferInQueue
+    				The buffer cannot be disposed of when it is enqueued.
+    @constant   kAudioQueueErr_InvalidRunState
+    				The queue is running but the function can only operate on the queue when it is
+    				stopped, or vice versa.
+    @constant   kAudioQueueErr_InvalidQueueType
+    				The queue is an input queue but the function can only operate on an output
+    				queue, or vice versa.
+    @constant   kAudioQueueErr_Permissions
+    				You do not have the required permissions to call the function
+    @constant   kAudioQueueErr_InvalidPropertyValue
+    				The specified property value is invalid.
+    @constant   kAudioQueueErr_PrimeTimedOut
+    				During Prime, the queue's AudioConverter failed to convert the requested number
+    				of sample frames.
+    @constant   kAudioQueueErr_CodecNotFound
+    				The required audio codec was not found.
+    @constant   kAudioQueueErr_InvalidCodecAccess
+    				Access to the required codec is not permitted (possibly due to incompatible
+    				AudioSession settings on iOS).
+    @constant   kAudioQueueErr_QueueInvalidated
+    				On iOS, the audio server has exited, causing this audio queue to have become
+    				invalid.
+    @constant   kAudioQueueErr_TooManyTaps
+    				There can only be one processing tap per audio queue.
+    @constant   kAudioQueueErr_InvalidTapContext
+    				GetTapSourceAudio can only be called from the tap's callback.
+    @constant   kAudioQueueErr_InvalidTapType
+    				GetTapQueueTime can only be called on an output queue's tap.
+    @constant   kAudioQueueErr_RecordUnderrun
+    				During recording, data was lost because there was no enqueued buffer into which
+    				to store it.
+    @constant   kAudioQueueErr_BufferEnqueuedTwice
+    				A buffer was enqueued twice on an input queue (before being returned as a result
+    				of being filled or from Reset).
+    @constant   kAudioQueueErr_CannotStartYet
+    				Starting the audio queue failed because an internal reconfiguration (typically
+    				initiated by a hardware stream format or sample rate change) was in progress.
+    				Sleeping briefly and retrying is recommended.
+    @constant   kAudioQueueErr_EnqueueDuringReset
+    				During Reset, Stop, or Dispose, it is not permitted to enqueue buffers.
+    @constant   kAudioQueueErr_InvalidOfflineMode
+    				The operation requires the queue to be in offline mode but it isn't, or vice
+    				versa. (Offline mode is entered and exited via
+    				AudioQueueSetOfflineRenderFormat).
 */
 CF_ENUM(OSStatus) {
     kAudioQueueErr_InvalidBuffer        = -66687,
@@ -183,7 +192,7 @@
 /*!
     @enum Audio Queue Property IDs
     @abstract   Constants that identify properties for audio queues.
-    @discussion
+
     @constant   kAudioQueueProperty_IsRunning
         A read-only property whose value is a UInt32 that indicates whether or not the queue is
         running. A notification is sent when the audio device starts or stops, which is not
@@ -249,7 +258,7 @@
         has been bypassed (1=bypassed, 0=not bypassed).
 */
 CF_ENUM(AudioQueuePropertyID) {
-    kAudioQueueProperty_IsRunning               = 'aqrn',       // value is UInt32
+    kAudioQueueProperty_IsRunning               = 'aqrn',       //!< value is UInt32
 
     kAudioQueueDeviceProperty_SampleRate        = 'aqsr',       // value is Float64
     kAudioQueueDeviceProperty_NumberChannels    = 'aqdc',       // value is UInt32
@@ -278,7 +287,7 @@
 
     @constant kAudioQueueTimePitchAlgorithm_Spectral
         Highest quality, most computationally expensive. Suitable for music.
-        Default algorithm on OS X.
+        Default algorithm on macOS.
     @constant kAudioQueueTimePitchAlgorithm_TimeDomain
         Modest quality, less expensive. Suitable for voice.
     @constant kAudioQueueTimePitchAlgorithm_Varispeed
@@ -374,20 +383,18 @@
 } API_AVAILABLE(ios(9.0), watchos(2.0), tvos(9.0), macos(10.15));
 
 /*!
-    @enum       AudioQueueParameterID
+    @enum       AudioQueue parameter IDs
     @abstract   Constants that identify the parameters for audio queues.
-    @discussion
-        You can set a parameter in one of two ways:
-        
-        <ul>
-        <li>    Assign a parameter value to an audio queue to take effect immediately using
-                AudioQueueSetParameter.</li>
-        <li>    Schedule a parameter to take effect when a buffer is enqueued. You supply the
-                parameter when you queue a buffer, and the new value of the parameter is applied
-                when that buffer is rendered.
-        </ul>
-        
-        AudioQueueGetParameter always returns the current value of the parameter
+
+	You can set a parameter in one of two ways:
+	
+	- Assign a parameter value to an audio queue to take effect immediately using
+			AudioQueueSetParameter.
+	- Schedule a parameter to take effect when a buffer is enqueued. You supply the
+			parameter when you queue a buffer, and the new value of the parameter is applied
+			when that buffer is rendered.
+	
+	AudioQueueGetParameter always returns the current value of the parameter
 
     @constant   kAudioQueueParam_Volume
         A value from 0.0 to 1.0 indicating the linearly scaled gain for the queue. A value of
@@ -395,11 +402,11 @@
     @constant   kAudioQueueParam_PlayRate
         A value from 0.5 to 2.0 indicating the rate at which the queue is to play. A value of
         1.0 (the default) indicates that the queue should play at its normal rate. Only
-        applicable when the time/pitch processor has been enabled and on Mac OS X 10.6 and higher.
+        applicable when the time/pitch processor has been enabled and on macOS 10.6 and higher.
     @constant   kAudioQueueParam_Pitch
         A value from -2400 to 2400 indicating the number of cents to pitch-shift the queue's
         playback. (1200 cents is one octave.) Only applicable when the time/pitch processor has 
-        been enabled with the spectral algorithm, and on Mac OS X 10.6 and higher.
+        been enabled with the spectral algorithm, and on macOS 10.6 and higher.
     @constant   kAudioQueueParam_VolumeRampTime
         A value indicating the number of seconds over which subsequent volume changes will be
         ramped. For example, to fade out from full unity gain to silence over the course of 1
@@ -419,12 +426,11 @@
 };
 
 /*!
-    @enum       AudioQueueProcessingTap flags
+    @enum       AudioQueueProcessingTapFlags
     @abstract   Flags used in conjunction with processing taps
 
-    @discussion
-        In the flags passed to AudioQueueProcessingTapNew, either the PreEffects
-        or PostEffects flag must be set, but not both. 
+	In the flags passed to AudioQueueProcessingTapNew, either the PreEffects
+	or PostEffects flag must be set, but not both. 
 
     @constant   kAudioQueueProcessingTap_PreEffects
         Signifies that the processing tap is inserted before any effects.
@@ -466,16 +472,16 @@
 /*!
     @struct     AudioQueueBuffer
     @abstract   Defines a buffer of audio data to be managed by an audio queue.
-    @discussion 
-        Each audio queue has an associated set of audio queue buffers. You can request that a
-        queue allocate buffers using the AudioQueueAllocateBuffer function and dispose of them
-        using the AudioQueueFreeBuffer function.
-        
-        You may also use AudioQueueAllocateBufferWithPacketDescriptions to allocate buffers
-        with space for AudioPacketDescriptions, as used in VBR formats. The 
-        mPacketDescriptionCapacity, mmPacketDescriptions, and mPacketDescriptionCount
-        fields may only be used with buffers allocated with this function.
-        
+
+	Each audio queue has an associated set of audio queue buffers. You can request that a
+	queue allocate buffers using the AudioQueueAllocateBuffer function and dispose of them
+	using the AudioQueueFreeBuffer function.
+	
+	You may also use AudioQueueAllocateBufferWithPacketDescriptions to allocate buffers
+	with space for AudioPacketDescriptions, as used in VBR formats. The 
+	mPacketDescriptionCapacity, mmPacketDescriptions, and mPacketDescriptionCount
+	fields may only be used with buffers allocated with this function.
+	
     @var        mAudioDataBytesCapacity
         The size of the buffer, in bytes. This size is set when the buffer is allocated and
         cannot be changed.
@@ -522,23 +528,22 @@
 /*!
     @struct     AudioQueueParameterEvent
     @abstract   Specifies a value for an audio queue parameter.
-    @discussion
-        Two ways are available to supply an audio queue with parameters:
-        
-        <ul>
-        <li>    Provide one or more parameters by calling the
-                AudioQueueEnqueueBufferWithParameters function. In this case, the parameters are
-                applied to the specified buffer when it is played.</li>
-        <li>    Assign a parameter value immediately to an audio queue by calling the
-                AudioQueueSetParameter function.</li>
-        </ul>
-        
-        Note that the AudioQueueGetParameter function always returns the actual value of the
-        parameter.
 
-        In Mac OS X v10.5, audio queues have one parameter available: kAudioQueueParam_Volume,
-        which controls the queue's playback volume.
-        
+	Two ways are available to supply an audio queue with parameters:
+
+	- Provide one or more parameters by calling the AudioQueueEnqueueBufferWithParameters
+	function. In this case, the parameters are applied to the specified buffer when it is
+	played.
+
+	- Assign a parameter value immediately to an audio queue by calling the
+	AudioQueueSetParameter function.
+	
+	Note that the AudioQueueGetParameter function always returns the actual value of the
+	parameter.
+
+	In macOS v10.5, audio queues have one parameter available: kAudioQueueParam_Volume,
+	which controls the queue's playback volume.
+	
     @var        mID
         The parameter.
     @var        mValue
@@ -575,7 +580,7 @@
     @abstract   Specifies an audio device channel to which the queue will play or from which
                 it will record.
     @var        mDeviceUID
-        On iOS, this is a port UID obtained from AVAudioSession. On OS X, this is the UID
+        On iOS, this is a port UID obtained from AVAudioSession. On macOS, this is the UID
         obtained from an AudioDeviceID.
     @var        mChannelNumber
         The 1-based index of the channel.
@@ -597,10 +602,10 @@
     @abstract   Defines a pointer to a block that is called when a playback audio
                 queue has finished taking data from a buffer.
 
-    @discussion
-        A playback buffer callback is invoked when the audio queue has finished with the data to
-        be played and the buffer is available to your application for reuse. Your application
-        might want to immediately refill and re-enqueue the completed buffer at this time.
+	A playback buffer callback is invoked when the audio queue has finished with the data to
+	be played and the buffer is available to your application for reuse. Your application
+	might want to immediately refill and re-enqueue the completed buffer at this time.
+
     @param      inAQ
         The audio queue that invoked the callback.
     @param      inBuffer
@@ -614,11 +619,11 @@
     @typedef    AudioQueueInputCallbackBlock
     @abstract   Defines a pointer to a block that is called when a recording audio
                 queue has finished filling a buffer.
-    @discussion
-        You specify a recording buffer callback when calling AudioQueueNewInput. Your callback
-        is invoked each time the recording audio queue has filled a buffer with input data.
-        Typically, your callback should write the audio queue buffer's data to a file or other
-        buffer, and then re-queue the audio queue buffer to receive more data.
+
+	You specify a recording buffer callback when calling AudioQueueNewInput. Your callback
+	is invoked each time the recording audio queue has filled a buffer with input data.
+	Typically, your callback should write the audio queue buffer's data to a file or other
+	buffer, and then re-queue the audio queue buffer to receive more data.
         
     @param      inAQ
         The audio queue that invoked the callback.
@@ -647,10 +652,10 @@
     @abstract   Defines a pointer to a callback function that is called when a playback audio
                 queue has finished taking data from a buffer.
 
-    @discussion
-        A playback buffer callback is invoked when the audio queue has finished with the data to
-        be played and the buffer is available to your application for reuse. Your application
-        might want to immediately refill and re-enqueue the completed buffer at this time.
+	A playback buffer callback is invoked when the audio queue has finished with the data to
+	be played and the buffer is available to your application for reuse. Your application
+	might want to immediately refill and re-enqueue the completed buffer at this time.
+
     @param      inUserData
         The value specified by the inUserData parameter of the AudioQueueNewOutput function.
     @param      inAQ
@@ -667,11 +672,11 @@
     @typedef    AudioQueueInputCallback
     @abstract   Defines a pointer to a callback function that is called when a recording audio
                 queue has finished filling a buffer.
-    @discussion
-        You specify a recording buffer callback when calling AudioQueueNewInput. Your callback
-        is invoked each time the recording audio queue has filled a buffer with input data.
-        Typically, your callback should write the audio queue buffer's data to a file or other
-        buffer, and then re-queue the audio queue buffer to receive more data.
+
+	You specify a recording buffer callback when calling AudioQueueNewInput. Your callback
+	is invoked each time the recording audio queue has filled a buffer with input data.
+	Typically, your callback should write the audio queue buffer's data to a file or other
+	buffer, and then re-queue the audio queue buffer to receive more data.
         
     @param      inUserData
         The value you've specified in the inUserData parameter of the AudioQueueNewInput
@@ -703,8 +708,8 @@
     @typedef    AudioQueuePropertyListenerProc
     @abstract   Defines a pointer to a callback function that is called when a specified
                 property changes value.
-    @discussion
-        You assign a property listener callback when calling AudioQueueAddPropertyListener.
+
+	You assign a property listener callback when calling AudioQueueAddPropertyListener.
         
     @param      inUserData
         A pointer to the data specified by the inUserData parameter of the
@@ -720,10 +725,9 @@
                                     AudioQueuePropertyID    inID);
 
 /*!
-@typedef    AudioQueueProcessingTapCallback
-@abstract   A function called when an audio queue has data to be processed by its tap
+	@typedef    AudioQueueProcessingTapCallback
+	@abstract   A function called when an audio queue has data to be processed by its tap
 
-@discussion
     A processing callback is invoked when the audio queue has data that can be processed by a given
     tap.
 
@@ -835,11 +839,11 @@
 /*!
     @function   AudioQueueNewOutput
     @abstract   Creates a new audio queue for playing audio data.
-    @discussion
-        To create an playback audio queue, you allocate buffers, then queue buffers (using
-        AudioQueueEnqueueBuffer). The callback receives buffers and typically queues them again.
-        To schedule a buffer for playback, providing parameter and start time information, call
-        AudioQueueEnqueueBufferWithParameters.
+
+	To create an playback audio queue, you allocate buffers, then queue buffers (using
+	AudioQueueEnqueueBuffer). The callback receives buffers and typically queues them again.
+	To schedule a buffer for playback, providing parameter and start time information, call
+	AudioQueueEnqueueBufferWithParameters.
        
     @param      inFormat
         A pointer to a structure describing the format of the audio data to be played. For
@@ -878,14 +882,14 @@
 /*!
     @function   AudioQueueNewInput
     @abstract   Creates a new audio queue for recording audio data.
-    @discussion
-        Outline of how to use the queue for input:
-        
-        - create input queue
-        - allocate buffers
-        - enqueue buffers (AudioQueueEnqueueBuffer, not with parameters, no packet descriptions)
-        - the callback receives buffers and re-enqueues them
-        
+
+	Outline of how to use the queue for input:
+	
+	- create input queue
+	- allocate buffers
+	- enqueue buffers (AudioQueueEnqueueBuffer, not with parameters, no packet descriptions)
+	- the callback receives buffers and re-enqueues them
+	
     @param      inFormat
         A pointer to a structure describing the format of the audio data to be recorded. For
         linear PCM, only interleaved formats are supported. Compressed formats are supported.
@@ -923,11 +927,11 @@
 /*!
     @function   AudioQueueNewOutputWithDispatchQueue
     @abstract   Creates a new audio queue for playing audio data.
-    @discussion
-        To create an playback audio queue, you allocate buffers, then queue buffers (using
-        AudioQueueEnqueueBuffer). The callback receives buffers and typically queues them again.
-        To schedule a buffer for playback, providing parameter and start time information, call
-        AudioQueueEnqueueBufferWithParameters.
+
+	To create an playback audio queue, you allocate buffers, then queue buffers (using
+	AudioQueueEnqueueBuffer). The callback receives buffers and typically queues them again.
+	To schedule a buffer for playback, providing parameter and start time information, call
+	AudioQueueEnqueueBufferWithParameters.
        
     @param      outAQ
         On return, this variable contains a pointer to the newly created playback audio queue
@@ -955,13 +959,13 @@
 /*!
     @function   AudioQueueNewInputWithDispatchQueue
     @abstract   Creates a new audio queue for recording audio data.
-    @discussion
-        Outline of how to use the queue for input:
-        
-        - create input queue
-        - allocate buffers
-        - enqueue buffers (AudioQueueEnqueueBuffer, not with parameters, no packet descriptions)
-        - the callback receives buffers and re-enqueues them
+
+	Outline of how to use the queue for input:
+	
+	- create input queue
+	- allocate buffers
+	- enqueue buffers (AudioQueueEnqueueBuffer, not with parameters, no packet descriptions)
+	- the callback receives buffers and re-enqueues them
         
     @param      outAQ
         On return, this variable contains a pointer to the newly created recording audio queue
@@ -990,8 +994,9 @@
 /*!
     @function   AudioQueueDispose
     @abstract   Disposes an existing audio queue.
-    @discussion
-        Disposing of the audio queue also disposes of all its resources, including its buffers.
+
+	Disposing of the audio queue also disposes of all its resources, including its buffers.
+
     @param      inAQ
         The audio queue you want to dispose of
     @param      inImmediate
@@ -1018,10 +1023,10 @@
 /*!
     @function   AudioQueueAllocateBuffer
     @abstract   Asks an audio queue to allocate a buffer.
-    @discussion
-        Once allocated, the pointer to the buffer and the buffer's size are fixed and cannot be
-        changed. The mAudioDataByteSize field in the audio queue buffer structure,
-        AudioQueueBuffer, is initially set to 0.
+
+	Once allocated, the pointer to the buffer and the buffer's size are fixed and cannot be
+	changed. The mAudioDataByteSize field in the audio queue buffer structure,
+	AudioQueueBuffer, is initially set to 0.
         
     @param      inAQ
         The audio queue you want to allocate a buffer.
@@ -1041,10 +1046,10 @@
 /*!
     @function   AudioQueueAllocateBufferWithPacketDescriptions
     @abstract   Asks an audio queue to allocate a buffer with space for packet descriptions.
-    @discussion
-        Once allocated, the pointer to the buffer and the buffer's size are fixed and cannot be
-        changed. The mAudioDataByteSize field in the audio queue buffer structure,
-        AudioQueueBuffer, is initially set to 0.
+
+	Once allocated, the pointer to the buffer and the buffer's size are fixed and cannot be
+	changed. The mAudioDataByteSize field in the audio queue buffer structure,
+	AudioQueueBuffer, is initially set to 0.
         
     @param      inAQ
         The audio queue you want to allocate a buffer.
@@ -1068,12 +1073,13 @@
 /*!
     @function   AudioQueueFreeBuffer
     @abstract   Disposes of an audio queue buffer.
-    @discussion
-        This function disposes of the buffer allocated by AudioQueueAllocateBuffer. Disposing of
-        an audio queue also automatically disposes of any associated buffers and timeline
-        objects. Call this function only if you want to dispose of a particular buffer while
-        continuing to use an audio queue. You can dispose of buffers only when the associated
-        queue is stopped (that is, not processing audio data).
+
+	This function disposes of the buffer allocated by AudioQueueAllocateBuffer. Disposing of
+	an audio queue also automatically disposes of any associated buffers and timeline
+	objects. Call this function only if you want to dispose of a particular buffer while
+	continuing to use an audio queue. You can dispose of buffers only when the associated
+	queue is stopped (that is, not processing audio data).
+
     @param      inAQ
         The queue from which the buffer was allocated.
     @param      inBuffer
@@ -1089,14 +1095,14 @@
 /*!
     @function   AudioQueueEnqueueBuffer
     @abstract   Assigns a buffer to an audio queue for recording or playback.
-    @discussion
-        If the buffer was allocated with AudioQueueAllocateBufferWithPacketDescriptions,
-        the client should provide packet descriptions in the buffer's mPacketDescriptions
-        and mPacketDescriptionCount fields rather than in inPacketDescs and
-        inNumPacketDescs, which should be NULL and 0, respectively, in this case.
-        
-        For an input queue, pass 0 and NULL for inNumPacketDescs and inPacketDescs,
-        respectively. Your callback will receive packet descriptions owned by the audio queue.
+
+	If the buffer was allocated with AudioQueueAllocateBufferWithPacketDescriptions,
+	the client should provide packet descriptions in the buffer's mPacketDescriptions
+	and mPacketDescriptionCount fields rather than in inPacketDescs and
+	inNumPacketDescs, which should be NULL and 0, respectively, in this case.
+	
+	For an input queue, pass 0 and NULL for inNumPacketDescs and inPacketDescs,
+	respectively. Your callback will receive packet descriptions owned by the audio queue.
 
     @param      inAQ
         The audio queue you are assigning the buffer to.
@@ -1122,21 +1128,22 @@
     @function   AudioQueueEnqueueBufferWithParameters
     @abstract   Assigns a buffer to an audio queue for playback, providing parameters
                 and start time information.
-    @discussion
-        You can exert some control of the buffer queue by using this function. You can assign
-        audio queue settings that are in effect carried by an audio queue buffer as you enqueue
-        it. Hence, these changes only take effect when an audio queue buffer begins playing.
-        
-        This function queues a buffer for playback only, not for recording. Audio queues for
-        recording have no parameters, do not support variable-bit-rate (VBR) formats (which
-        might require trimming), and have a different way to handle timing. When queued for
-        playback, the buffer must contain the audio data to be played back. See
-        AudioQueueEnqueueBuffer for details on queuing a buffer for recording.
-
-        If the buffer was allocated with AudioQueueAllocateBufferWithPacketDescriptions,
-        the client should provide packet descriptions in the buffer's mPacketDescriptions
-        and mPacketDescriptionCount fields rather than in inPacketDescs and
-        inNumPacketDescs, which should be NULL and 0, respectively, in this case.
+
+	You can exert some control of the buffer queue by using this function. You can assign
+	audio queue settings that are in effect carried by an audio queue buffer as you enqueue
+	it. Hence, these changes only take effect when an audio queue buffer begins playing.
+	
+	This function queues a buffer for playback only, not for recording. Audio queues for
+	recording have no parameters, do not support variable-bit-rate (VBR) formats (which
+	might require trimming), and have a different way to handle timing. When queued for
+	playback, the buffer must contain the audio data to be played back. See
+	AudioQueueEnqueueBuffer for details on queuing a buffer for recording.
+
+	If the buffer was allocated with AudioQueueAllocateBufferWithPacketDescriptions,
+	the client should provide packet descriptions in the buffer's mPacketDescriptions
+	and mPacketDescriptionCount fields rather than in inPacketDescs and
+	inNumPacketDescs, which should be NULL and 0, respectively, in this case.
+
     @param      inAQ
         The audio queue associated with the buffer.
     @param      inBuffer
@@ -1155,7 +1162,7 @@
     @param      inNumParamValues
         The number of parameter values pointed to by the inParamValues parameter.
     @param      inParamValues
-        An array of parameter values. (In Mac OS X v10.5, there is only one parameter,
+        An array of parameter values. (In macOS v10.5, there is only one parameter,
         kAudioQueueParam_Volume.) These values are set before buffer playback and cannot be
         changed while the buffer is playing. How accurately changes in parameters can be
         scheduled depends on the size of the buffer. If there are no parameters to set
@@ -1200,8 +1207,9 @@
 /*!
     @function   AudioQueueStart
     @abstract   Begins playing or recording audio.
-    @discussion
-        If the audio hardware is not already running, this function starts it.
+
+	If the audio hardware is not already running, this function starts it.
+
     @param      inAQ
         The audio queue to start.
     @param      inStartTime
@@ -1217,19 +1225,21 @@
 /*!
     @function   AudioQueuePrime
     @abstract   Begins decoding buffers in preparation for playback.
-    @discussion
-        This function begins decoding buffers in preparation for playback. It returns when at
-        least the number of audio sample frames are decoded and ready to play or when all
-        enqueued buffers have been completely decoded. To ensure that a buffer has been decoded
-        and is completely ready for playback, before playback:
-            1.  Call AudioQueueEnqueueBuffer.
-            2.  Call AudioQueuePrime, which waits if you pass 0 to have a default number of
-                frames decoded.
-            3.  Call AudioQueueStart.
-
-        Calls to AudioQueuePrime following AudioQueueStart/AudioQueuePrime, and before
-        AudioQueueReset/AudioQueueStop, will have no useful effect. In this situation,
-        outNumberOfFramesPrepared will not have a useful return value.
+
+	This function begins decoding buffers in preparation for playback. It returns when at
+	least the number of audio sample frames are decoded and ready to play or when all
+	enqueued buffers have been completely decoded. To ensure that a buffer has been decoded
+	and is completely ready for playback, before playback:
+
+	1.  Call AudioQueueEnqueueBuffer.
+	2.  Call AudioQueuePrime, which waits if you pass 0 to have a default number of
+		frames decoded.
+	3.  Call AudioQueueStart.
+
+	Calls to AudioQueuePrime following AudioQueueStart/AudioQueuePrime, and before
+	AudioQueueReset/AudioQueueStop, will have no useful effect. In this situation,
+	outNumberOfFramesPrepared will not have a useful return value.
+
     @param      inAQ
         The audio queue to be primed.
     @param      inNumberOfFramesToPrepare
@@ -1247,11 +1257,12 @@
 /*!
     @function   AudioQueueStop
     @abstract   Stops playing or recording audio.
-    @discussion
-        This function resets the audio queue and stops the audio hardware associated with the
-        queue if it is not in use by other audio services. Synchronous stops occur immediately,
-        regardless of previously buffered audio data. Asynchronous stops occur after all queued
-        buffers have been played or recorded.
+
+	This function resets the audio queue and stops the audio hardware associated with the
+	queue if it is not in use by other audio services. Synchronous stops occur immediately,
+	regardless of previously buffered audio data. Asynchronous stops occur after all queued
+	buffers have been played or recorded.
+
     @param      inAQ
         The audio queue to stop.
     @param      inImmediate
@@ -1276,9 +1287,10 @@
 /*!
     @function   AudioQueuePause
     @abstract   Pauses audio playback or recording.
-    @discussion
-        Pausing the queue does not affect buffers or reset the audio queue. To resume playback
-        or recording using the audio queue, call AudioQueueStart.
+
+	Pausing the queue does not affect buffers or reset the audio queue. To resume playback
+	or recording using the audio queue, call AudioQueueStart.
+
     @param      inAQ
         The queue to be paused.
     @result     An OSStatus result code.
@@ -1289,17 +1301,17 @@
 /*!
     @function   AudioQueueFlush
     @abstract   Resets the audio queue's decoder state.
-    @discussion
-        After all queued buffers have been played, the function cleans up all decoder state
-        information. You must call this function following a sequence of buffers of encoded
-        audio; otherwise, some of the audio might not play in the next set of queued buffers.
-        The only time it is not necessary to call AudioQueueFlush is following AudioQueueStop
-        with inImmediate=false. (This action internally calls AudioQueueFlush.)
-        
-        Also, you might wish to call this function before calling AudioQueueStop depending on
-        whether you want to stop immediately regardless of what has played or whether you want
-        to ensure that all buffered data and all data that is in the middle of processing gets
-        recorded or played before stopping.
+
+	After all queued buffers have been played, the function cleans up all decoder state
+	information. You must call this function following a sequence of buffers of encoded
+	audio; otherwise, some of the audio might not play in the next set of queued buffers.
+	The only time it is not necessary to call AudioQueueFlush is following AudioQueueStop
+	with inImmediate=false. (This action internally calls AudioQueueFlush.)
+	
+	Also, you might wish to call this function before calling AudioQueueStop depending on
+	whether you want to stop immediately regardless of what has played or whether you want
+	to ensure that all buffered data and all data that is in the middle of processing gets
+	recorded or played before stopping.
         
     @param      inAQ
         The audio queue to be flushed.
@@ -1312,18 +1324,19 @@
 /*!
     @function   AudioQueueReset
     @abstract   Resets an audio queue.
-    @discussion
-        This function immediately resets an audio queue, flushes any queued buffer, removes all
-        buffers from previously scheduled use, and resets any decoder and digital signal
-        processing (DSP) state information. It also invokes callbacks for any flushed buffers.
-        If you queue any buffers after calling this function, processing does not occur until
-        the decoder and DSP state information is reset. Hence, a discontinuity (that is, a
-        "glitch") might occur.
 
-        Note that when resetting, all pending buffer callbacks are normally invoked
-        during the process of resetting. But if the calling thread is responding to a buffer
-        callback, then it is possible for additional buffer callbacks to occur after
-        AudioQueueReset returns.
+	This function immediately resets an audio queue, flushes any queued buffer, removes all
+	buffers from previously scheduled use, and resets any decoder and digital signal
+	processing (DSP) state information. It also invokes callbacks for any flushed buffers.
+	If you queue any buffers after calling this function, processing does not occur until
+	the decoder and DSP state information is reset. Hence, a discontinuity (that is, a
+	"glitch") might occur.
+
+	Note that when resetting, all pending buffer callbacks are normally invoked
+	during the process of resetting. But if the calling thread is responding to a buffer
+	callback, then it is possible for additional buffer callbacks to occur after
+	AudioQueueReset returns.
+
     @param      inAQ
         The audio queue to reset.
 
@@ -1341,13 +1354,14 @@
 /*!
     @function   AudioQueueGetParameter
     @abstract   Obtains an audio queue parameter value.
-    @discussion
-        You can access the current parameter values for an audio queue at any time with this
-        function.
+
+	You can access the current parameter values for an audio queue at any time with this
+	function.
+
     @param      inAQ
         The audio queue whose parameter value you want to obtain.
     @param      inParamID
-        The ID of the parameter you want to obtain. In Mac OS X v10.5, audio queues have one
+        The ID of the parameter you want to obtain. In macOS v10.5, audio queues have one
         parameter available: kAudioQueueParam_Volume, which controls the queue's playback
         volume.
     @param      outValue
@@ -1448,11 +1462,12 @@
 /*!
     @function   AudioQueueAddPropertyListener
     @abstract   Adds a listener callback for a property.
-    @discussion 
-        This callback is used to act upon a change in an audio queue property such as
-        kAudioQueueProperty_IsRunning. For instance, if your application has a user interface
-        with a Play/Stop button, and kAudioQueueProperty_IsRunning changes, you need to update
-        your button.
+
+	This callback is used to act upon a change in an audio queue property such as
+	kAudioQueueProperty_IsRunning. For instance, if your application has a user interface
+	with a Play/Stop button, and kAudioQueueProperty_IsRunning changes, you need to update
+	your button.
+
     @param      inAQ
         The audio queue that owns the property you want to assign the listener callback to.
     @param      inID
@@ -1501,9 +1516,10 @@
 /*!
     @function   AudioQueueCreateTimeline
     @abstract   Creates a timeline object.
-    @discussion
-        You need to instantiate a timeline object if you want to know about any timeline
-        discontinuities. See AudioQueueGetCurrentTime for more details.
+
+	You need to instantiate a timeline object if you want to know about any timeline
+	discontinuities. See AudioQueueGetCurrentTime for more details.
+
     @param      inAQ
         The audio queue to associate with the new timeline object.
     @param      outTimeline
@@ -1518,10 +1534,11 @@
 /*!
     @function   AudioQueueDisposeTimeline
     @abstract   Disposes of a timeline object.
-    @discussion
-        Disposing of an audio queue automatically disposes of any associated timeline objects.
-        Call this function only if you want to dispose of a timeline object and not the audio
-        queue associated with it.
+
+	Disposing of an audio queue automatically disposes of any associated timeline objects.
+	Call this function only if you want to dispose of a timeline object and not the audio
+	queue associated with it.
+
     @param      inAQ
         The audio queue associated with the timeline object you want to dispose of.
     @param      inTimeline
@@ -1536,10 +1553,11 @@
 /*!
     @function   AudioQueueGetCurrentTime
     @abstract   Obtains the current audio queue time.
-    @discussion
-        You must specify a timeline object if you want to be notified about any timeline
-        discontinuities in the outTimelineDiscontinuity parameter. If you don't care about
-        discontinuities, pass NULL in the inTimeLine and outTimelineDiscontinuity parameters.
+
+	You must specify a timeline object if you want to be notified about any timeline
+	discontinuities in the outTimelineDiscontinuity parameter. If you don't care about
+	discontinuities, pass NULL in the inTimeLine and outTimelineDiscontinuity parameters.
+
     @param      inAQ
         The audio queue whose current time you want to obtain.
     @param      inTimeline
@@ -1567,11 +1585,12 @@
 /*!
     @function   AudioQueueDeviceGetCurrentTime
     @abstract   Obtains the current time of the audio device associated with an audio queue.
-    @discussion
-        If the audio device associated with the audio queue is not running, the only valid field
-        in the audio timestamp structure is mHostTime. This result differentiates the action of
-        this function from that of the AudioDeviceGetCurrentTime function, (declared in
-        AudioHardware.h) which returns an error if the audio device is not running.
+
+	If the audio device associated with the audio queue is not running, the only valid field
+	in the audio timestamp structure is mHostTime. This result differentiates the action of
+	this function from that of the AudioDeviceGetCurrentTime function, (declared in
+	AudioHardware.h) which returns an error if the audio device is not running.
+
     @param      inAQ
         The audio queue whose audio device is to be queried.
     @param      outTimeStamp
@@ -1588,21 +1607,19 @@
     @function   AudioQueueDeviceTranslateTime
     @abstract   Converts the time in the time base of the associated audio device from one
                 representation to another.
-    @discussion
-        This function converts from one time representation to another (for example, from sample
-        time to host time or vice versa):
-        
-        <ul>
-        <li>    Sample time is the absolute sample frame time.
-        Sample numbers are the count of the samples on the audio device.</li>
-        <li>    Host time is the
-        time base of the host machine such as the time of the bus clock on the CPU.</li>
-        </ul>
-
-        The mSampleTime field in the AudioTimestamp structure (described in Core Audio Data
-        Types Reference) is always in device time, not in audio queue time. Audio queue time is
-        relative to the audio queue's start time. The associated audio device has to be running
-        for the AudioQueueDeviceTranslateTime function to provide a result.
+
+	This function converts from one time representation to another (for example, from sample
+	time to host time or vice versa):
+	
+	- Sample time is the absolute sample frame time. Sample numbers are the count of the samples
+		on the audio device.
+	- Host time is the time base of the host machine such as the time of the bus clock on the CPU.
+
+	The mSampleTime field in the AudioTimestamp structure (described in Core Audio Data
+	Types Reference) is always in device time, not in audio queue time. Audio queue time is
+	relative to the audio queue's start time. The associated audio device has to be running
+	for the AudioQueueDeviceTranslateTime function to provide a result.
+
     @param      inAQ
         The queue whose audio device is to perform the requested time translation.
     @param      inTime
@@ -1644,10 +1661,11 @@
     @function   AudioQueueSetOfflineRenderFormat
     @abstract   Specify an audio format to which the queue will perform subsequent offline rendering,
                 or disable offline rendering.
-    @discussion
-                An output queue's audio playback can be redirected for capture to an audio file,
-                to support an export function, for example. AudioQueueSetOfflineRenderFormat switches
-                a queue between normal and offline rendering modes.
+
+	An output queue's audio playback can be redirected for capture to an audio file,
+	to support an export function, for example. AudioQueueSetOfflineRenderFormat switches
+	a queue between normal and offline rendering modes.
+
     @param      inAQ
         The output queue whose offline rendering mode is to be changed.
     @param      inFormat
@@ -1697,16 +1715,16 @@
 /*!
     @function   AudioQueueProcessingTapNew
     @abstract   Create a new processing tap
-    @discussion
-                This function creates a processing tap on a given audio queue. A
-                processing tap can only be established (or removed) on an audio queue that is
-                stopped (paused is not sufficient). The processing tap will then be used to
-                process either decoded data in the case of an output queue, or input data
-                (before it is encoded) in the case of an input queue.
 
-                The processing is performed on audio either before or after any effects or other
-                processing (varispeed, etc) is applied by the audio queue, depending on inFlags.
-    
+	This function creates a processing tap on a given audio queue. A
+	processing tap can only be established (or removed) on an audio queue that is
+	stopped (paused is not sufficient). The processing tap will then be used to
+	process either decoded data in the case of an output queue, or input data
+	(before it is encoded) in the case of an input queue.
+
+	The processing is performed on audio either before or after any effects or other
+	processing (varispeed, etc) is applied by the audio queue, depending on inFlags.
+
     @param      inAQ    
                     The audio queue from which to create the processing tap
     @param      inCallback
@@ -1758,9 +1776,9 @@
 /*!
     @function   AudioQueueProcessingTapDispose
     @abstract   Dispose a processing tap object
-    @discussion 
-                As with AudioQueueProcessingTapNew, this call can only be made on an
-                audio queue that is stopped (paused is not sufficient)
+
+	As with AudioQueueProcessingTapNew(), this call can only be made on an
+	audio queue that is stopped (paused is not sufficient)
     
     @param      inAQTap
                     The processing tap to dispose.
@@ -1774,8 +1792,8 @@
 /*!
     @function   AudioQueueProcessingTapGetSourceAudio
     @abstract   Used by a processing tap to retrieve source audio.
-    @discussion 
-        This function may only be called from the processing tap's callback.
+
+	This function may only be called from the processing tap's callback.
     
     @param      inAQTap
                     the processing tap
@@ -1814,10 +1832,10 @@
 /*!
     @function   AudioQueueProcessingTapGetQueueTime
     @abstract   Used by a processing tap to retrieve the queue's current time.
-    @discussion 
-        This function may only be called from the processing tap's callback, and only
-        for audio output queues. It must be called after calling
-        AudioQueueProcessingTapGetSourceAudio.
+
+	This function may only be called from the processing tap's callback, and only
+	for audio output queues. It must be called after calling
+	AudioQueueProcessingTapGetSourceAudio().
     
     @param      inAQTap
                     the processing tap
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AudioToolbox.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AudioToolbox.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AudioToolbox.h	2020-07-01 15:08:16.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AudioToolbox.h	2020-07-17 21:39:29.000000000 -0400
@@ -35,7 +35,7 @@
 #include <AudioToolbox/MusicPlayer.h>
 
 #if !TARGET_OS_IPHONE
-	// OS X only
+	// macOS only
 	#include <AudioToolbox/AudioFileComponent.h>
 	#include <AudioToolbox/AudioUnitUtilities.h>
 	#include <AudioToolbox/AUMIDIController.h>
@@ -43,7 +43,7 @@
 #endif
 
 #ifdef __OBJC2__
-	// iOS (all architectures), OS X 64-bit only
+	// iOS (all architectures), macOS 64-bit only
 	#import <AudioToolbox/AUAudioUnit.h>
 	#import <AudioToolbox/AUAudioUnitImplementation.h>
 	#import <AudioToolbox/AUParameters.h>
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AudioUnit.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AudioUnit.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AudioUnit.h	2020-06-12 00:02:48.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AudioUnit.h	2020-07-17 02:24:39.000000000 -0400
@@ -1,4 +1,4 @@
-#if (defined(USE_AUDIOTOOLBOX_PUBLIC_HEADERS) && USE_AUDIOTOOLBOX_PUBLIC_HEADERS) || !__has_include(<AudioToolboxCore/AudioUnit.h>)
+#if (defined(__USE_PUBLIC_HEADERS__) && __USE_PUBLIC_HEADERS__) || (defined(USE_AUDIOTOOLBOX_PUBLIC_HEADERS) && USE_AUDIOTOOLBOX_PUBLIC_HEADERS) || !__has_include(<AudioToolboxCore/AudioUnit.h>)
 /*!
 	@file		AudioUnit.h
  	@framework	AudioToolbox.framework
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AudioUnitCarbonView.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AudioUnitCarbonView.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AudioUnitCarbonView.h	2020-06-12 00:02:48.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AudioUnitCarbonView.h	2020-07-17 06:22:43.000000000 -0400
@@ -138,7 +138,7 @@
 /*!
 	@function	AudioUnitCarbonViewSetEventListener
 	@abstract	Add an event listener to the carbon view.
-	@deprecated	in Mac OS X version 10.4
+	@deprecated	in macOS version 10.4
 	@discussion	Use the AUEventListener functions in <AudioToolbox/AudioUnitUtilities.h> instead.
 	
 	@param		inView
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AudioUnitParameters.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AudioUnitParameters.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AudioUnitParameters.h	2020-07-01 15:09:26.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AudioUnitParameters.h	2020-07-17 06:22:43.000000000 -0400
@@ -1,4 +1,4 @@
-#if (defined(USE_AUDIOTOOLBOX_PUBLIC_HEADERS) && USE_AUDIOTOOLBOX_PUBLIC_HEADERS) || !__has_include(<AudioToolboxCore/AudioUnitParameters.h>)
+#if (defined(__USE_PUBLIC_HEADERS__) && __USE_PUBLIC_HEADERS__) || (defined(USE_AUDIOTOOLBOX_PUBLIC_HEADERS) && USE_AUDIOTOOLBOX_PUBLIC_HEADERS) || !__has_include(<AudioToolboxCore/AudioUnitParameters.h>)
 /*!
 	@file		AudioUnitParameters.h
  	@framework	AudioToolbox.framework
@@ -59,7 +59,7 @@
 ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~ */
 
 /* ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
-The following sections specify the parameter IDs for the audio units included in Mac OS X.
+The following sections specify the parameter IDs for the audio units included in macOS.
 Host applications can use these IDs to directly address these parameters without first discovering 
 them through the AUParameterInfo mechanism (see the AudioUnitProperties.h header file)
 
@@ -583,8 +583,8 @@
 };
 
 /*!
- @enum			AUNBandEQ filter types
- @discussion		Constants available as values for the kAUNBandEQParam_FilterType parameter defined above
+ @enum		AUNBandEQ filter types
+ @brief		Constants available as values for the kAUNBandEQParam_FilterType parameter defined above
  
  @constant		kAUNBandEQFilterType_Parametric
  Parametric filter based on Butterworth analog prototype. Uses parameterization where
@@ -656,8 +656,7 @@
  - kAUNBandEQParam_Frequency (center frequency)
  - kAUNBandEQParam_Gain (shelf gain)
  - kAUNBandEQParam_Bandwidth
- 
- */
+*/
 CF_ENUM(long) {
 	kAUNBandEQFilterType_Parametric 						= 0,
 	kAUNBandEQFilterType_2ndOrderButterworthLowPass			= 1,
@@ -935,7 +934,7 @@
 		// Global, dB, -120->40, 0
 	kMusicDeviceParam_ReverbVolume	= 2
 };
-// In Mac OS X v10.5, the DLSMusicDevice audio unit does not report parameters in the Group scope.
+// In macOS v10.5, the DLSMusicDevice audio unit does not report parameters in the Group scope.
 // However, parameter values can be set in Group scope that correspond to controller values defined  
 // by the MIDI specification. This includes the standard MIDI Controller values (such as Volume and
 // Mod Wheel) as well as MIDI status messages (such as Pitch Bend and Channel Pressure) and the 
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AudioUnitProperties.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AudioUnitProperties.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AudioUnitProperties.h	2020-07-01 15:08:15.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AudioUnitProperties.h	2020-07-17 21:39:28.000000000 -0400
@@ -1,4 +1,4 @@
-#if (defined(USE_AUDIOTOOLBOX_PUBLIC_HEADERS) && USE_AUDIOTOOLBOX_PUBLIC_HEADERS) || !__has_include(<AudioToolboxCore/AudioUnitProperties.h>)
+#if (defined(__USE_PUBLIC_HEADERS__) && __USE_PUBLIC_HEADERS__) || (defined(USE_AUDIOTOOLBOX_PUBLIC_HEADERS) && USE_AUDIOTOOLBOX_PUBLIC_HEADERS) || !__has_include(<AudioToolboxCore/AudioUnitProperties.h>)
 /*!
 	@file		AudioUnitProperties.h
  	@framework	AudioToolbox.framework
@@ -65,26 +65,36 @@
 
 /*!
     @enum           Audio Unit scope types
-    @abstract       The scope IDs for audio units define basic roles and contexts for an audio unit's state.
+    @abstract       The scope IDs for audio units define basic roles and contexts for an audio
+				    unit's state.
     @discussion		Each scope is a discrete context. Apple reserves scope IDs from 0 through 1024.
 
-	@constant		kAudioUnitScope_Global	The context for audio unit characteristics that apply to the audio unit as a 
-											whole
-	@constant		kAudioUnitScope_Input	The context for audio data coming into an audio unit
-	@constant		kAudioUnitScope_Output	The context for audio data leaving an audio unit
-	@constant		kAudioUnitScope_Group	A context specific to the control scope of parameters (for instance, 
-											MIDI Channels is an example of this scope)
-	@constant		kAudioUnitScope_Part	A distinct rendering context. For instance a single timbre in a multi-timbral 
-											instrument, a single loop in a multi looping capable looper unit, etc.
-	@constant		kAudioUnitScope_Note	A scope that can be used to apply changes to an individual note. The 
-											elementID used with this scope is the unique note ID returned from
-											a started note (see MusicDeviceStartNote)
-	@constant		kAudioUnitScope_Layer	A context which functions as a layer within a part and allows
-											grouped control of LayerItem-scope parameters.
-											An example is the percussive attack layer for an electric organ instrument
-	@constant		kAudioUnitScope_LayerItem	A scope which represents an individual element within a particular Layer scope.
-											The individual sample zones, envelope generators, and filters within a synth are
-											examples of this.
+	@constant		kAudioUnitScope_Global
+						The context for audio unit characteristics that apply to the audio unit as a
+						whole.
+	@constant		kAudioUnitScope_Input
+						The context for audio data coming into an audio unit.
+	@constant		kAudioUnitScope_Output
+						The context for audio data leaving an audio unit.
+	@constant		kAudioUnitScope_Group
+						A context specific to the control scope of parameters (for instance, MIDI
+						Channels is an example of this scope)
+	@constant		kAudioUnitScope_Part
+						A distinct rendering context. For instance a single timbre in a
+						multi-timbral instrument, a single loop in a multi looping capable looper
+						unit, etc.
+	@constant		kAudioUnitScope_Note
+						A scope that can be used to apply changes to an individual note. The
+						elementID used with this scope is the unique note ID returned from a started
+						note (see MusicDeviceStartNote)
+	@constant		kAudioUnitScope_Layer
+						A context which functions as a layer within a part and allows grouped
+						control of LayerItem-scope parameters. An example is the percussive attack
+						layer for an electric organ instrument.
+	@constant		kAudioUnitScope_LayerItem
+						A scope which represents an individual element within a particular Layer
+						scope. The individual sample zones, envelope generators, and filters within
+						a synth are examples of this.
 */
 CF_ENUM(AudioUnitScope) {
 	kAudioUnitScope_Global		= 0,
@@ -1441,28 +1451,32 @@
 	@var  			name
 						UNUSED - set to zero - UTF8 encoded C string (originally). 
 	@var  			unitName
-						only valid if kAudioUnitParameterUnit_CustomUnit is set. If kAudioUnitParameterUnit_CustomUnit
+						Only valid if kAudioUnitParameterUnit_CustomUnit is set. If kAudioUnitParameterUnit_CustomUnit
 						is set, this field must contain a valid CFString.
 	@var  			clumpID
-						only valid if kAudioUnitParameterFlag_HasClump
+						Only valid if kAudioUnitParameterFlag_HasClump is set.
 	@var  			cfNameString
-						only valid if kAudioUnitParameterFlag_HasCFNameString
+						Only valid if kAudioUnitParameterFlag_HasCFNameString i set.
 	@var  			unit				
-						if the "unit" field contains a value not in the enum above, then assume 
+						If the "unit" field contains a value not in the enum above, then assume 
 						kAudioUnitParameterUnit_Generic
 	@var  			minValue
+						The parameter's minimum value.
 	@var  			maxValue
+						The parameter's maximum value.
 	@var  			defaultValue
+						The parameter's default value.
 	@var  			flags
-						Due to some vagaries about the ways in which Parameter's CFNames have been described, it was
-						necessary to add a flag: kAudioUnitParameterFlag_CFNameRelease
-						In normal usage a parameter name is essentially a static object, but sometimes an audio unit will 
-						generate parameter names dynamically.. As these are expected to be CFStrings, in that case
-						the host should release those names when it is finished with them, but there was no way
-						to communicate this distinction in behavior.
-						Thus, if an audio unit will (or could) generate a name dynamically, it should set this flag in 
-						the parameter's info. The host should check for this flag, and if present, release the parameter
-						name when it is finished with it.
+						Due to some vagaries about the ways in which Parameter's CFNames have been
+						described, it was necessary to add a flag:
+						kAudioUnitParameterFlag_CFNameRelease. In normal usage a parameter name is
+						essentially a static object, but sometimes an audio unit will generate
+						parameter names dynamically.. As these are expected to be CFStrings, in that
+						case the host should release those names when it is finished with them, but
+						there was no way to communicate this distinction in behavior. Thus, if an
+						audio unit will (or could) generate a name dynamically, it should set this
+						flag in the parameter's info. The host should check for this flag, and if
+						present, release the parameter name when it is finished with it.
 */
 struct AudioUnitParameterInfo {
 	char						name[52];
@@ -1927,13 +1941,13 @@
 						Value Type:			UInt32
 						Access:				read
 						
-						The MusicDeviceStartNote and MusicDeviceStopNote APIs have been available since Mac OS X v10.0. 
+						The MusicDeviceStartNote and MusicDeviceStopNote APIs have been available since macOS 10.0.
 						However, many third-party audio units do not implement these calls. This property can
 						be used to determine if an audio unit does provide a compliant implementation. A compliant
 						audio unit will both implement the property and return !0 as the value for the property. 
 						Apple's DLSMusicDevice unit has implemented MusicDeviceStartNote and MusicDeviceStopNote
-						since Mac OS X v10.0. The kMusicDeviceProperty_SupportsStartStopNote property was introduced
-						with Mac OS X v10.5, so the DLSMusicDevice unit will not return an appropriate value for
+						since macOS 10.0. The kMusicDeviceProperty_SupportsStartStopNote property was introduced
+						with macOS 10.5, so the DLSMusicDevice unit will not return an appropriate value for
 						this property on a pre-10.5 system.
 						
 */	
@@ -3756,7 +3770,7 @@
 };
 
 
-// Deprecated in Mac OS X v10.2. See AUParameterMIDIMapping.
+// Deprecated in macOS v10.2. See AUParameterMIDIMapping.
 typedef struct AudioUnitMIDIControlMapping
 {
 	UInt16					midiNRPN;
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AudioUnitUtilities.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AudioUnitUtilities.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AudioUnitUtilities.h	2020-06-12 00:02:48.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AudioUnitUtilities.h	2020-07-17 06:22:44.000000000 -0400
@@ -1,4 +1,4 @@
-#if (defined(USE_AUDIOTOOLBOX_PUBLIC_HEADERS) && USE_AUDIOTOOLBOX_PUBLIC_HEADERS) || !__has_include(<AudioToolboxCore/AudioUnitUtilities.h>)
+#if (defined(__USE_PUBLIC_HEADERS__) && __USE_PUBLIC_HEADERS__) || (defined(USE_AUDIOTOOLBOX_PUBLIC_HEADERS) && USE_AUDIOTOOLBOX_PUBLIC_HEADERS) || !__has_include(<AudioToolboxCore/AudioUnitUtilities.h>)
 /*!
 	@file		AudioUnitUtilities.h
 	@framework	AudioToolbox.framework
@@ -43,7 +43,6 @@
 /* ============================================================================= */
 
 /*!
-    @enum       
     @constant   kAUParameterListener_AnyParameter
                     A wildcard value for an AudioUnitParameterID. Note that this is
                     only valid when sending a notification (with AUParameterListenerNotify),
@@ -454,8 +453,8 @@
                                     void * __nullable                         inUserData,
                                     CFRunLoopRef __nullable                   inRunLoop,
                                     CFStringRef __nullable                    inRunLoopMode,
-                                    Float32                                   inNotificationInterval,     // seconds
-                                    Float32                                   inValueChangeGranularity,   // seconds
+                                    Float32                                   inNotificationInterval,
+                                    Float32                                   inValueChangeGranularity,
                                     AUEventListenerRef __nullable * __nonnull outListener)        API_AVAILABLE(macos(10.3), ios(6.0), watchos(2.0), tvos(9.0));
 
 /*!
@@ -535,7 +534,7 @@
                 The converted parameter value, in the parameter's natural units.
 */
 extern AudioUnitParameterValue
-AUParameterValueFromLinear(         Float32                     inLinearValue,      // 0-1
+AUParameterValueFromLinear(         Float32                     inLinearValue,
                                     const AudioUnitParameter *  inParameter)    API_AVAILABLE(macos(10.2), ios(6.0), watchos(2.0), tvos(9.0));
 
 /*!
@@ -569,7 +568,8 @@
     @param      inDigits
                     The resolution of the string (see example above).
     @result
-                <tt>inTextBuffer</tt>
+                `inTextBuffer`
+
     @discussion 
         Formats a floating point value into a string.  Computes a power of 10 to which the value
         will be rounded and displayed as follows:  if the the parameter is logarithmic (Hertz),
@@ -577,15 +577,16 @@
         it is inDigits - pow10(maxValue - minValue) + 1.
 
         Example for inDigits=3:
-<pre>
-        pow10   range           digits after decimal place display
-        -2      .0100-.0999     4
-        -1      .100-.999       3
-        0       1.00-9.99       2
-        1       10.0-99.9       1
-        2       100-999         0
-        3       1000-9990       -1
-        4       10000-99900     -2</pre>
+
+        pow10 | range        |  digits after decimal place display
+        ------|--------------|------------------------------------
+        -2    | .0100-.0999  |  4
+        -1    | .100-.999    |  3
+        0     | 1.00-9.99    |  2
+        1     | 10.0-99.9    |  1
+        2     | 100-999      |  0
+        3     | 1000-9990    |  -1
+        4     | 10000-99900  |  -2
 */                              
 extern char *
 AUParameterFormatValue(             Float64                     inParameterValue,
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AudioWorkInterval.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AudioWorkInterval.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AudioWorkInterval.h	2020-06-12 00:02:48.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AudioWorkInterval.h	2020-07-16 19:35:21.000000000 -0400
@@ -1,4 +1,4 @@
-#if (defined(USE_AUDIOTOOLBOX_PUBLIC_HEADERS) && USE_AUDIOTOOLBOX_PUBLIC_HEADERS) || !__has_include(<AudioToolboxCore/AudioWorkInterval.h>)
+#if (defined(__USE_PUBLIC_HEADERS__) && __USE_PUBLIC_HEADERS__) || (defined(USE_AUDIOTOOLBOX_PUBLIC_HEADERS) && USE_AUDIOTOOLBOX_PUBLIC_HEADERS) || !__has_include(<AudioToolboxCore/AudioWorkInterval.h>)
 /*!
 	@file		AudioWorkInterval.h
 	@framework	AudioToolbox.framework
@@ -15,37 +15,38 @@
 	main thread in the workgroup. We sometimes use these terms interchangeably with "workgroup".
 
 	Core Audio devices own a workgroup whose lifetime is the same as that of the device. This
-	os_workgroup_t can be obtained via kAudioDevicePropertyIOThreadOSWorkgroup.
+	`os_workgroup_t` can be obtained via `kAudioDevicePropertyIOThreadOSWorkgroup`.
 
 	For Audio I/O units which are associated with an audio device, that device-owned workgroup is
-	readable as an Audio Unit property. With the C API (AudioUnitGetProperty), use
-	kAudioOutputUnitProperty_OSWorkgroup. With the ObjC API (AUAudioUnit), use the osWorkgroup property.
-	If an I/O unit's device assignment changes, as a side effect, its workgroup will also change.
+	readable as an Audio Unit property. With the C API (AudioUnitGetProperty()), use
+	`kAudioOutputUnitProperty_OSWorkgroup`. With the ObjC API (AUAudioUnit), use the osWorkgroup
+	property. If an I/O unit's device assignment changes, as a side effect, its workgroup will also
+	change.
 
 	An audio app or plug-in may create auxiliary rendering threads. When such a thread has realtime
 	priority, it should be associated with a workgroup, as follows:
 
-		1. If an auxiliary realtime thread operates with the same cadence as the Core Audio
-		realtime I/O thread, that is, it is triggered by code known to be running on the device's
-		I/O thread and has a deadline within the current I/O cycle, that auxiliary thread should be
-		joined to the device thread's workgroup, using the join/leave APIs in
-		<os/workgroup_object.h>.
-		
-		2. If an Audio Unit's auxiliary realtime thread operates with the same cadence as the
-		requests to render the plug-in, that is, it is triggered by the rendering thread and is
-		expected to finish rendering before that render request completes, the plug-in should
-		implement a render context observer, and join its auxiliary thread(s) to any workgroup
-		passed to that observer. See the Audio Unit properties
-		kAudioUnitProperty_RenderContextObserver (v2) and AUAudioUnit.renderContextObserver (v3).
-
-		3. If an app or plug-in creates realtime threads that operate asynchronously, i.e. at a
-		cadence independent of any audio hardware or Audio Unit rendering cycle, then that app or
-		plug-in should create its own workgroup interval, using AudioWorkIntervalCreate(). All
-		threads processing to this work interval's deadline should join its workgroup, using
-		the join/leave APIs in <os/workgroup_object.h>. The "master" thread, the one coordinating
-		the activities of all of the threads in the workgroup (if there are multiple), should
-		signify the beginning and ending of each work cycle using os_workgroup_interval_start() and
-		os_workgroup_interval_finish().
+	1. If an auxiliary realtime thread operates with the same cadence as the Core Audio
+	realtime I/O thread, that is, it is triggered by code known to be running on the device's
+	I/O thread and has a deadline within the current I/O cycle, that auxiliary thread should be
+	joined to the device thread's workgroup, using the join/leave APIs in
+	<os/workgroup_object.h>.
+	
+	2. If an Audio Unit's auxiliary realtime thread operates with the same cadence as the
+	requests to render the plug-in, that is, it is triggered by the rendering thread and is
+	expected to finish rendering before that render request completes, the plug-in should
+	implement a render context observer, and join its auxiliary thread(s) to any workgroup
+	passed to that observer. See the Audio Unit properties
+	`kAudioUnitProperty_RenderContextObserver` (v2) and `AUAudioUnit.renderContextObserver` (v3).
+
+	3. If an app or plug-in creates realtime threads that operate asynchronously, i.e. at a
+	cadence independent of any audio hardware or Audio Unit rendering cycle, then that app or
+	plug-in should create its own workgroup interval, using AudioWorkIntervalCreate(). All
+	threads processing to this work interval's deadline should join its workgroup, using
+	the join/leave APIs in <os/workgroup_object.h>. The "master" thread, the one coordinating
+	the activities of all of the threads in the workgroup (if there are multiple), should
+	signify the beginning and ending of each work cycle using `os_workgroup_interval_start()` and
+	`os_workgroup_interval_finish()`.
 
 	The properties and API described here are available beginning in macOS 10.16 and iOS 14.0.
 	Note that they are unavailable from Swift, because these API's pertain exclusively to realtime
@@ -86,7 +87,7 @@
 OS_WORKGROUP_RETURNS_RETAINED
 os_workgroup_interval_t AudioWorkIntervalCreate(
 	const char* name, os_clockid_t clock, os_workgroup_attr_t _Nullable attr)
-	API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0))
+	API_AVAILABLE(macos(11.0), ios(14.0), watchos(7.0), tvos(14.0))
 	__SWIFT_UNAVAILABLE_MSG("Swift is not supported for use with audio realtime threads");
 
 CF_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/CAFFile.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/CAFFile.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/CAFFile.h	2020-06-12 00:02:48.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/CAFFile.h	2020-07-17 21:35:51.000000000 -0400
@@ -1,4 +1,4 @@
-#if (defined(USE_AUDIOTOOLBOX_PUBLIC_HEADERS) && USE_AUDIOTOOLBOX_PUBLIC_HEADERS) || !__has_include(<AudioToolboxCore/CAFFile.h>)
+#if (defined(__USE_PUBLIC_HEADERS__) && __USE_PUBLIC_HEADERS__) || (defined(USE_AUDIOTOOLBOX_PUBLIC_HEADERS) && USE_AUDIOTOOLBOX_PUBLIC_HEADERS) || !__has_include(<AudioToolboxCore/CAFFile.h>)
 /*!
 	@file		CAFFile.h
 	@framework	AudioToolbox.framework
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/CAShow.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/CAShow.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/CAShow.h	2020-06-12 00:02:48.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/CAShow.h	2020-07-17 06:22:43.000000000 -0400
@@ -1,4 +1,4 @@
-#if (defined(USE_AUDIOTOOLBOX_PUBLIC_HEADERS) && USE_AUDIOTOOLBOX_PUBLIC_HEADERS) || !__has_include(<AudioToolboxCore/CAShow.h>)
+#if (defined(__USE_PUBLIC_HEADERS__) && __USE_PUBLIC_HEADERS__) || (defined(USE_AUDIOTOOLBOX_PUBLIC_HEADERS) && USE_AUDIOTOOLBOX_PUBLIC_HEADERS) || !__has_include(<AudioToolboxCore/CAShow.h>)
 /*!
 	@file		CAShow.h
 	@framework	AudioToolbox.framework
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/CoreAudioClock.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/CoreAudioClock.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/CoreAudioClock.h	2020-06-12 00:02:48.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/CoreAudioClock.h	2020-07-17 06:22:43.000000000 -0400
@@ -49,11 +49,11 @@
 					00:00:00:00, corresponding to a timeline position of 0 seconds.
 	@constant	kCAClockProperty_MIDIClockDestinations
 					Type: array of MIDIEndpointRef. When non-empty, the clock will transmit
-					MIDI beat clock to the MIDI endpoints in this list. (As of MacOS X 10.6,
+					MIDI beat clock to the MIDI endpoints in this list. (As of macOS 10.6,
 					the endpoints may be virtual sources. Previously, they had to be destinations.)
 	@constant	kCAClockProperty_MTCDestinations
 					Type: array of MIDIEndpointRef. When non-empty, the clock will transmit
-					MIDI Time Code to the MIDI endpoints in this list. (As of MacOS X 10.6,
+					MIDI Time Code to the MIDI endpoints in this list. (As of macOS 10.6,
 					the endpoints may be virtual sources. Previously, they had to be destinations.)
 	@constant	kCAClockProperty_MTCFreewheelTime
 					Type: CAClockSeconds. When the sync mode is MIDI Time Code, this controls
@@ -76,7 +76,7 @@
 	@constant	kCAClockProperty_SendMIDISPP
 					Type: UInt32. Specifies whether MIDI Song Position Pointer messages are
 					sent to the clock's MIDI clock destinations (if any). Available starting
-					in MacOS X 10.6.
+					in macOS 10.6.
 */
 typedef CF_ENUM(UInt32, CAClockPropertyID) {
 	kCAClockProperty_InternalTimebase   = 'intb',
@@ -157,11 +157,10 @@
 	@typedef		CAClockSMPTEFormat
 	@abstract		A SMPTE format, specifying the frames per second (fps) and
 					whether it is drop frame.
-	@discussion		
-					The possible values of a CAClockSMPTEFormat are found in
-					<code>&lt;CoreAudioTypes/CoreAudioTypes.h&gt;</code>. Values include
-					kSMPTETimeType30, kSMPTETimeType30Drop, etc. Note that formats with more
-					than 30 fps are not usable with MIDI Time Code.
+
+	The possible values of a CAClockSMPTEFormat are found in <CoreAudioTypes/CoreAudioTypes.h>.
+	Values include kSMPTETimeType30, kSMPTETimeType30Drop, etc. Note that formats with more than 30
+	fps are not usable with MIDI Time Code.
 */
 typedef SMPTETimeType		CAClockSMPTEFormat;
 
@@ -322,14 +321,13 @@
 	@struct 	CATempoMapEntry
 	@abstract	A tempo change event.
 	
+	The clock's tempo map defines the correspondence between seconds and musical
+	beats, and is used in conversions between the two.
+
 	@var  	beats
 				The beat time at which the tempo changes.
 	@var  	tempoBPM
 				The new tempo as of that time.
-	
-	@discussion
-				The clock's tempo map defines the correspondence between seconds and musical
-				beats, and is used in conversions between the two.
 */
 struct CATempoMapEntry {
 	CAClockBeats		beats;
@@ -341,6 +339,9 @@
 	@struct		CAMeterTrackEntry
 	@abstract	A time signature change event.
 	
+	The meter track is used for converting between beats as floating-point
+	numbers (CAClockBeats) and their display representations (CABarBeatTime).
+
 	@var  	beats
 				The beat time at which the time signature (meter) changes.
 	@var  	meterNumer
@@ -348,9 +349,6 @@
 	@var  	meterDenom
 				The denominator of the new time signature (1, 2, 4, 8, etc.).
 
-	@discussion
-				The meter track is used for converting between beats as floating-point
-				numbers (CAClockBeats) and their display representations (CABarBeatTime).
 */
 struct CAMeterTrackEntry {
 	CAClockBeats		beats;
@@ -539,10 +537,9 @@
 
 	@abstract		Sets the clock's current position on the media timeline.
 
-	@discussion		
-					Call this to specify where on the media timeline playback will begin. The
-					supplied time must be in seconds, beats, or SMPTE (not host time or audio
-					samples). Must only be called when stopped.					
+	Call this to specify where on the media timeline playback will begin. The
+	supplied time must be in seconds, beats, or SMPTE (not host time or audio
+	samples). Must only be called when stopped.					
 	
 	@param			inCAClock
 						The clock object.
@@ -662,13 +659,12 @@
 
 	@abstract		Allow received sync messages to start the clock.
 
-	@discussion		
-					If a clock is slaved to an external transport (e.g. MIDI Time Code), 
-					call this to indicate that the client is ready to start its transport in response
-					to the external transport having started.
-					
-					The external time source will set the clock's start position and start
-					the clock.
+	If a clock is slaved to an external transport (e.g. MIDI Time Code), 
+	call this to indicate that the client is ready to start its transport in response
+	to the external transport having started.
+	
+	The external time source will set the clock's start position and start
+	the clock.
 						
 	@param			inCAClock
 						The clock object.
@@ -698,9 +694,8 @@
 
 	@abstract		Alter the clock's playback rate.
 
-	@discussion		
-					Adjusts the ratio between the timebase and media time; e.g. at 0.5, the 
-					media time will move half as quickly as timebase time.
+	Adjusts the ratio between the timebase and media time; e.g. at 0.5, the 
+	media time will move half as quickly as timebase time.
 						
 	@param			inCAClock
 						The clock object.
@@ -720,12 +715,11 @@
 
 	@abstract		Obtain the clock's playback rate.
 
-	@discussion		
-					Returns the clock's current play rate. If the clock is internally synced,
-					this will be the last rate set by CAClockSetPlayRate. If the clock is
-					externally synced, it will be the rate of the external sync source, where
-					1.0 means that it is running at exactly the same rate as the clock's
-					timebase. (2.0 means twice as fast).
+	Returns the clock's current play rate. If the clock is internally synced,
+	this will be the last rate set by CAClockSetPlayRate. If the clock is
+	externally synced, it will be the rate of the external sync source, where
+	1.0 means that it is running at exactly the same rate as the clock's
+	timebase. (2.0 means twice as fast).
 	
 	@param			inCAClock
 						The clock object.
@@ -745,14 +739,13 @@
 	
 	@abstract		Obtain the clock's current musical tempo.
 
-	@discussion		
-					Returns the current instantaneous tempo and a timestamp indicating where on the
-					timeline the tempo most recently changed.
-
-					If the clock is externally synced, the returned tempo will not reflect the
-					effective tempo; this routine always reflects the client-specified tempo. To
-					obtain the effective tempo, multiply the current tempo by the current play
-					rate.
+	Returns the current instantaneous tempo and a timestamp indicating where on the
+	timeline the tempo most recently changed.
+
+	If the clock is externally synced, the returned tempo will not reflect the
+	effective tempo; this routine always reflects the client-specified tempo. To
+	obtain the effective tempo, multiply the current tempo by the current play
+	rate.
 	
 	@param			inCAClock
 						The clock object.
@@ -776,9 +769,8 @@
 	
 	@abstract		Manually override the clock's musical tempo during playback.
 
-	@discussion		
-					Effects a manual override of the tempo map while running. After stopping and
-					restarting, the original tempo map will be used again.
+	Effects a manual override of the tempo map while running. After stopping and
+	restarting, the original tempo map will be used again.
 						
 	@param			inCAClock
 						The clock object.
@@ -805,10 +797,9 @@
 	
 	@abstract		Converts seconds to a SMPTE time representation.
 
-	@discussion		
-					Converts seconds on the media timeline to a SMPTE time. The clock's current
-					SMPTE format and offset must be set appropriately.
-		
+	Converts seconds on the media timeline to a SMPTE time. The clock's current
+	SMPTE format and offset must be set appropriately.
+
 	@param			inCAClock
 						The clock object.
 	
@@ -835,10 +826,9 @@
 	
 	@abstract		Converts a SMPTE time representation to seconds.
 
-	@discussion		
-					Converts SMPTE time to seconds on the media timeline. The clock's current
-					SMPTE format and offset must be set appropriately.
-	
+	Converts SMPTE time to seconds on the media timeline. The clock's current
+	SMPTE format and offset must be set appropriately.
+
 	@param			inCAClock
 						The clock object.
 	
@@ -861,20 +851,16 @@
 	
 	@abstract		Converts a number of beats to a CABarBeatTime structure.
 
-	@discussion		
-					Converts a beat position on the media timeline to a CABarBeatTime, using the
-					clock's meter track. Examples using 4/4 time and a subbeat divisor of 480:
-					<table border="1">
-					<tr>
-						<th>inBeats</th>
-						<th>outBarBeatTime: bars . beats . units</th>
-					</tr>
-					<tr><td align="center">0</td>		<td align="center">1.1.0</td></tr>
-					<tr><td align="center">1</td>		<td align="center">1.2.0</td></tr>
-					<tr><td align="center">4</td>		<td align="center">2.1.0</td></tr>
-					<tr><td align="center">4.5</td>		<td align="center">2.1.240</td></tr>
-					</table>
-	
+	Converts a beat position on the media timeline to a CABarBeatTime, using the
+	clock's meter track. Examples using 4/4 time and a subbeat divisor of 480:
+
+	inBeats | outBarBeatTime: bars . beats . units
+	--------|-------------------------------------
+	0		| 1.1.0
+	1		| 1.2.0
+	4		| 2.1.0
+	4.5		| 2.1.240
+
 	@param			inCAClock
 						The clock object.
 	
@@ -901,9 +887,8 @@
 	
 	@abstract		Converts a CABarBeatTime structure to a number of beats.
 
-	@discussion		
-					Converts a CABarBeatTime structure (bars/beats/subbeats) to a beat
-					position, using the clock's meter track.
+	Converts a CABarBeatTime structure (bars/beats/subbeats) to a beat
+	position, using the clock's meter track.
 	
 	@param			inCAClock
 						The clock object.
@@ -927,11 +912,10 @@
 	
 	@abstract		Provides MIDI messages to a clock without using CoreMIDI
 
-	@discussion		
-					In some situations, a client may wish to drive a clock using MIDI Time Code or
-					beat clock obtained from a source other than Core MIDI. To do so,
-					construct MIDIPacketLists containing the timecode or beat clock messages,
-					and pass them to this function.
+	In some situations, a client may wish to drive a clock using MIDI Time Code or
+	beat clock obtained from a source other than Core MIDI. To do so,
+	construct MIDIPacketLists containing the timecode or beat clock messages,
+	and pass them to this function.
 	
 	@param			inCAClock
 						The clock object.
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/DefaultAudioOutput.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/DefaultAudioOutput.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/DefaultAudioOutput.h	2020-06-12 00:02:48.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/DefaultAudioOutput.h	2020-07-17 06:22:44.000000000 -0400
@@ -2,7 +2,7 @@
 	@file		DefaultAudioOutput.h
 	@framework	AudioToolbox.framework
 	@copyright	(c) 2000-2015 by Apple, Inc., all rights reserved.
-	@abstract	Deprecated.
+	@deprecated	Contains deprecated API's.
 */
 
 #ifndef AudioToolbox_DefaultAudioOutput_h
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/ExtendedAudioFile.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/ExtendedAudioFile.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/ExtendedAudioFile.h	2020-07-01 15:09:27.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/ExtendedAudioFile.h	2020-07-16 19:33:47.000000000 -0400
@@ -1,4 +1,4 @@
-#if (defined(USE_AUDIOTOOLBOX_PUBLIC_HEADERS) && USE_AUDIOTOOLBOX_PUBLIC_HEADERS) || !__has_include(<AudioToolboxCore/ExtendedAudioFile.h>)
+#if (defined(__USE_PUBLIC_HEADERS__) && __USE_PUBLIC_HEADERS__) || (defined(USE_AUDIOTOOLBOX_PUBLIC_HEADERS) && USE_AUDIOTOOLBOX_PUBLIC_HEADERS) || !__has_include(<AudioToolboxCore/ExtendedAudioFile.h>)
 /*!
 	@file		ExtendedAudioFile.h
 	@framework	AudioToolbox.framework
@@ -15,8 +15,6 @@
 #ifndef AudioToolbox_ExtendedAudioFile_h
 #define AudioToolbox_ExtendedAudioFile_h
 
-#include <Availability.h>
-#include <CoreFoundation/CoreFoundation.h>
 #include <AudioToolbox/AudioFile.h>
 
 #ifdef __cplusplus
@@ -47,7 +45,7 @@
 
 typedef UInt32						ExtAudioFilePropertyID;
 /*!
-    @enum           ExtAudioFilePropertyID
+    enum            ExtAudioFilePropertyID
     @constant       kExtAudioFileProperty_FileDataFormat
                         An AudioStreamBasicDescription. Represents the file's actual
 						data format. Read-only.
@@ -86,7 +84,7 @@
 						to choose between a hardware or software encoder, by specifying 
 						kAppleHardwareAudioCodecManufacturer or kAppleSoftwareAudioCodecManufacturer.
 						
-						Available starting on Mac OS X version 10.7 and iOS version 4.0.
+						Available starting on macOS version 10.7 and iOS version 4.0.
 	@constant		kExtAudioFileProperty_AudioConverter
 						AudioConverterRef. The underlying AudioConverterRef, if any. Read-only.
 						
@@ -96,11 +94,11 @@
 						sufficient. This will ensure that the output file's data format is consistent
 						with the format being produced by the converter.
 						
-						<pre>
-							CFArrayRef config = NULL;
-							err = ExtAudioFileSetProperty(myExtAF, kExtAudioFileProperty_ConverterConfig, 
-							  sizeof(config), &config);
-						</pre>
+						```
+						CFArrayRef config = NULL;
+						err = ExtAudioFileSetProperty(myExtAF, kExtAudioFileProperty_ConverterConfig,
+						  sizeof(config), &config);
+						```
 	@constant		kExtAudioFileProperty_AudioFile
 						The underlying AudioFileID. Read-only.
 	@constant		kExtAudioFileProperty_FileMaxPacketSize
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/MusicDevice.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/MusicDevice.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/MusicDevice.h	2020-07-01 15:09:27.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/MusicDevice.h	2020-07-16 19:33:47.000000000 -0400
@@ -1,4 +1,4 @@
-#if (defined(USE_AUDIOTOOLBOX_PUBLIC_HEADERS) && USE_AUDIOTOOLBOX_PUBLIC_HEADERS) || !__has_include(<AudioToolboxCore/MusicDevice.h>)
+#if (defined(__USE_PUBLIC_HEADERS__) && __USE_PUBLIC_HEADERS__) || (defined(USE_AUDIOTOOLBOX_PUBLIC_HEADERS) && USE_AUDIOTOOLBOX_PUBLIC_HEADERS) || !__has_include(<AudioToolboxCore/MusicDevice.h>)
 /*!
 	@file		MusicDevice.h
 	@framework	AudioToolbox.framework
@@ -63,7 +63,7 @@
 typedef UInt32                          MusicDeviceInstrumentID;
 
 /*!
-	@typedef MusicDeviceStdNoteParams
+	@struct MusicDeviceStdNoteParams
 	@abstract convenience struct for specifying a note and velocity
 	
 	@discussion This struct is the common usage for MusicDeviceStartNote, as most synths that implement this functionality 
@@ -86,7 +86,7 @@
 typedef struct MusicDeviceStdNoteParams		MusicDeviceStdNoteParams;
 
 /*!
-	@typedef NoteParamsControlValue
+	@struct NoteParamsControlValue
 	@abstract used to describe a control and value
 	
 	@discussion This struct is used to describe a parameterID (a control in MIDI terminology, though it is not limited to 
@@ -105,7 +105,7 @@
 typedef struct NoteParamsControlValue		NoteParamsControlValue;
 
 /*!
-	@typedef MusicDeviceNoteParams
+	@struct MusicDeviceNoteParams
 	@abstract Used to hold the value of the inParams parameter for the MusicDeviceStartNote function.
 	
 	@discussion The generic version of this structure describes an arg count (which is the number of mControls values 
@@ -133,7 +133,7 @@
 typedef struct MusicDeviceNoteParams    MusicDeviceNoteParams;
 
 /*!
-	@enum	MusicNoteEvent
+	enum	MusicNoteEvent
 	@discussion This is used to signify that the patch used to start a note (its sound) is defined by the current 
 					selection for the group ID; this is the normal usage in MIDI as any notes started on a given channel 
 					(group ID) use the sound (patch) defined for that channel. See MusicDeviceStartNote
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/MusicPlayer.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/MusicPlayer.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/MusicPlayer.h	2020-07-01 15:09:27.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/MusicPlayer.h	2020-07-17 06:22:44.000000000 -0400
@@ -58,18 +58,29 @@
 #endif
 
 /*!
-	@enum MusicEventType
-	@abstract music event types, including both MIDI and "extended" protocol
-	@constant kMusicEventType_NULL	
-	@constant kMusicEventType_ExtendedNote	note with variable number of arguments (non-MIDI)
-	@constant kMusicEventType_ExtendedTempo	tempo change in BPM
-	@constant kMusicEventType_User			user defined data
-	@constant kMusicEventType_Meta			standard MIDI file meta event
-	@constant kMusicEventType_MIDINoteMessage		MIDI note-on with duration (for note-off)
-	@constant kMusicEventType_MIDIChannelMessage	MIDI channel messages (other than note-on/off)
-	@constant kMusicEventType_MIDIRawData			for MIDI system exclusive data
-	@constant kMusicEventType_Parameter		general purpose AudioUnit parameter, added in 10.2
-	@constant kMusicEventType_AUPreset		the AU's user preset CFDictionaryRef (the ClassInfo property), added 10.3
+	enum MusicEventType
+	@abstract Music event types, including both MIDI and "extended" protocol
+	
+	@constant kMusicEventType_NULL
+		
+	@constant kMusicEventType_ExtendedNote
+		Note with variable number of arguments (non-MIDI).
+	@constant kMusicEventType_ExtendedTempo
+		Tempo change in BPM.
+	@constant kMusicEventType_User
+		User defined data.
+	@constant kMusicEventType_Meta
+		Standard MIDI File meta-event.
+	@constant kMusicEventType_MIDINoteMessage
+		MIDI note-on with duration (for note-off).
+	@constant kMusicEventType_MIDIChannelMessage
+		MIDI channel message (other than note-on/off).
+	@constant kMusicEventType_MIDIRawData
+		For MIDI system exclusive data.
+	@constant kMusicEventType_Parameter
+		General purpose AudioUnit parameter, added in macOS 10.2.
+	@constant kMusicEventType_AUPreset
+		An AudioUnit's user preset CFDictionaryRef (the ClassInfo property), added 10.3.
 */
 CF_ENUM(UInt32)
 {
@@ -290,6 +301,15 @@
 	@struct		CABarBeatTime
 	@abstract	A display representation of a musical time in beats.
 	
+	A clock's internal representation of musical time is in beats based on the
+	beginning of the timeline. Normally, such times should be displayed to the user
+	in terms of bars, beats, and subbeats (sometimes called "units" or "parts per
+	quarter" [PPQ]). This data structure is such a display representation.
+
+	By convention, bar 1 is the beginning of the sequence. Beat 1 is the first beat
+	of the measure. In 4/4 time, beat will have a value from 1 to 4. Music
+	applications often use beat divisions such as 480 and 960.
+
 	@var  	bar
 				A measure number.
 	@var  	beat
@@ -300,15 +320,6 @@
 				The denominator of the fractional number of beats.
 	@var  	reserved
 				Must be 0.
-	@discussion
-				A clock's internal representation of musical time is in beats based on the
-				beginning of the timeline. Normally, such times should be displayed to the user
-				in terms of bars, beats, and subbeats (sometimes called "units" or "parts per
-				quarter" [PPQ]). This data structure is such a display representation.
-
-				By convention, bar 1 is the beginning of the sequence. Beat 1 is the first beat
-				of the measure. In 4/4 time, beat will have a value from 1 to 4. Music
-				applications often use beat divisions such as 480 and 960.
 */
 struct CABarBeatTime {
 	SInt32				bar;
@@ -337,7 +348,7 @@
 											MusicTimeStamp				inEndSliceBeat);
 
 /*!
-	@enum MusicPlayerErrors
+	enum MusicPlayerErrors
 	@constant	kAudioToolboxErr_InvalidSequenceType
 	@constant	kAudioToolboxErr_TrackIndexError
 	@constant	kAudioToolboxErr_TrackNotFound
@@ -365,7 +376,7 @@
 };
 
 /*!
-	@enum MusicTrackProperties
+	enum MusicTrackProperties
 	@discussion Property values are always get and set by reference
 	
 	@constant	kSequenceTrackProperty_LoopInfo
@@ -750,7 +761,7 @@
 	@abstract	Gets the graph currently associated with a sequence
 	@discussion	By default if no graph is assigned to a sequence then the sequence will create a default graph. 
 				This default graph contains a MusicDevice and a DynamicsProcessor and all tracks will be targeted
-				to the MusicDevice.  On Mac OS X, this MusicDevice is an instance of a software synthesizer that is 
+				to the MusicDevice.  On macOS, this MusicDevice is an instance of a software synthesizer that is 
 				compatible with the GM and GS MIDI standards.  On iOS, it is an instance of a monotimbral software 
 				synthesizer designed to render events from a single MIDI channel.  To render multi-track GM MIDI
  				sequences on iOS, create a custom graph with a MIDISynth audio unit as the MusicDevice.
@@ -823,14 +834,14 @@
 	@discussion	This function will parse the file referenced by the URL and add the events to the sequence.
 	@param		inSequence		the sequence
 	@param		inFileRef		a file:// URL that references a file
-	@param		inFileTypeHint	provides a hint to the sequence on the file type being imported
+	@param		inFileTypeHint	provides a hint to the sequence on the file type being imported. Can be zero in many cases.
 	@param		inFlags			flags that can control how the data is parsed in the file and laid out in the tracks
 								that will be created and added to the sequence in this operation
 */
 extern OSStatus
-MusicSequenceFileLoad (MusicSequence				inSequence,
+MusicSequenceFileLoad(MusicSequence					inSequence,
 						CFURLRef					inFileRef,
-						MusicSequenceFileTypeID		inFileTypeHint, // can be zero in many cases
+						MusicSequenceFileTypeID		inFileTypeHint,
 						MusicSequenceLoadFlags		inFlags)					API_AVAILABLE(macos(10.5), ios(5.0), watchos(2.0), tvos(9.0));
 
 /*!
@@ -840,14 +851,14 @@
 				be of a particular file type as specified by the fileTypeHint.
 	@param		inSequence		the sequence
 	@param		inData			the contents of a valid file loaded into a CFData object
-	@param		inFileTypeHint	provides a hint to the sequence on the file type being imported
+	@param		inFileTypeHint	provides a hint to the sequence on the file type being imported. Can be zero in many cases.
 	@param		inFlags			flags that can control how the data is parsed in the file and laid out in the tracks
 								that will be created and added to the sequence in this operation
 */
 extern OSStatus
-MusicSequenceFileLoadData (MusicSequence			inSequence,
+MusicSequenceFileLoadData(MusicSequence				inSequence,
 						CFDataRef					inData,
-						MusicSequenceFileTypeID		inFileTypeHint, // can be zero in many cases
+						MusicSequenceFileTypeID		inFileTypeHint,
 						MusicSequenceLoadFlags		inFlags)					API_AVAILABLE(macos(10.5), ios(5.0), watchos(2.0), tvos(9.0));
 
 /*!

```