#AudioToolbox.framework
https://github.com/xamarin/xamarin-macios/pull/4559

``` diff
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AUAudioUnit.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AUAudioUnit.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AUAudioUnit.h	2018-02-26 20:52:23.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AUAudioUnit.h	2018-05-15 12:40:04.000000000 -0700
@@ -14,6 +14,12 @@
 // for AudioObjectID for setDeviceID:error:
 #import <CoreAudio/AudioHardwareBase.h>
 
+#if __has_include(<CoreMIDI/MIDICapabilityInquiry.h>)
+  #import <CoreMIDI/MIDICapabilityInquiry.h>
+#else
+    typedef uint8_t MIDIChannelNumber;
+#endif // __has_include(<CoreMIDI/MIDICapabilityInquiry.h>)
+
 NS_ASSUME_NONNULL_BEGIN
 
 // forward declarations
@@ -21,6 +27,9 @@
 @class AUAudioUnitBusArray;
 @class AUAudioUnitBus;
 @class AUAudioUnitPreset;
+@class MIDICIProfile;
+@class MIDICIProfileState;
+
 @protocol AUAudioUnitFactory;
 
 // =================================================================================================
@@ -225,6 +234,20 @@
 */
 typedef BOOL (^AUHostMusicalContextBlock)(double * __nullable currentTempo, double * __nullable timeSignatureNumerator, NSInteger * __nullable timeSignatureDenominator, double * __nullable currentBeatPosition, NSInteger * __nullable sampleOffsetToNextBeat, double * __nullable currentMeasureDownbeatPosition);
 
+/*!	@typedef	AUMIDICIProfileChangedBlock
+	@brief		Block by which hosts are informed of an audio unit having enabled or disabled a
+				MIDI-CI profile.
+	@param cable
+		The virtual MIDI cable on which the event occured.
+	@param channel
+		The MIDI channel on which the profile was enabled or disabled.
+	@param profile
+		The MIDI-CI profile.
+	@param enabled
+		YES if the profile was enabled, NO if the profile was disabled.
+*/
+typedef void (^AUMIDICIProfileChangedBlock)(uint8_t cable, MIDIChannelNumber channel, MIDICIProfile *profile, BOOL enabled);
+
 /*!	@enum		AUHostTransportState
 	@brief		Flags describing the host's transport state.
 	@constant	AUHostTransportStateChanged
@@ -301,7 +324,7 @@
 		with a v3 audio unit, all major pieces of functionality are bridged between the
 		two API's. This header describes, for each v3 method or property, the v2 equivalent.
 */
-NS_CLASS_AVAILABLE(10_11, 9_0)
+OS_EXPORT API_AVAILABLE(macos(10.11), ios(9.0), watchos(2.0), tvos(9.0))
 @interface AUAudioUnit : NSObject
 
 - (instancetype)init NS_UNAVAILABLE;
@@ -826,6 +849,66 @@
 */
 @property (NS_NONATOMIC_IOSONLY, copy, nullable) NSArray<NSNumber *> *channelMap API_AVAILABLE(macos(10.12), ios(10.0), watchos(3.0), tvos(10.0));
 
+/*!	@method		profileStateForCable:channel:
+	@brief		Given a MIDI cable and channel number, return the supported MIDI-CI Profiles.
+	@param cable
+		The virtual MIDI cable for which the profiles are requested.
+	@param channel
+		The MIDI channel for which the profiles are requested.
+	@return
+		A MIDICIProfileState object containing all the supported MIDI-CI profiles for this channel
+		on this cable.
+*/
+- (MIDICIProfileState *)profileStateForCable:(uint8_t)cable channel:(MIDIChannelNumber)channel API_AVAILABLE(macos(10.14), ios(12.0)) API_PROHIBITED(watchos, tvos);
+
+/*!	@method		enableProfile:profile:cable:onChannel:error
+	@brief		Enable a MIDI-CI Profile on the specified cable/channel.
+	@param	profile
+		The MIDI-CI profile to be enabled.
+	@param cable
+		The virtual MIDI cable.
+	@param channel
+		The MIDI channel.
+	@param outError
+		Returned in the event of failure.
+	@return
+		YES for success. NO in the event of a failure, in which case the error is returned
+		in outError.
+*/
+- (BOOL)enableProfile:(MIDICIProfile *)profile
+                cable:(uint8_t)cable
+            onChannel:(MIDIChannelNumber)channel
+                error:(NSError **)outError API_AVAILABLE(macos(10.14), ios(12.0)) API_PROHIBITED(watchos, tvos);
+
+/*!	@method		disableProfile:profile:cable:onChannel:error
+	@brief		Disable a MIDI-CI Profile on the specified cable/channel.
+	@param	profile
+		The MIDI-CI profile to be disabled.
+	@param cable
+		The virtual MIDI cable.
+	@param channel
+		The MIDI channel.
+	@param outError
+		Returned in the event of failure.
+	@return
+		YES for success. NO in the event of a failure, in which case the error is returned
+		in outError.
+*/
+- (BOOL)disableProfile:(MIDICIProfile *)profile
+                 cable:(uint8_t)cable
+             onChannel:(MIDIChannelNumber)channel
+                 error:(NSError **)outError API_AVAILABLE(macos(10.14), ios(12.0)) API_PROHIBITED(watchos, tvos);
+
+/*!	@property	profileChangedBlock
+	@brief		A block called when a device notifies that a MIDI-CI profile has been enabled or 
+				disabled.
+	@discussion
+		Since enabling / disabling MIDI-CI profiles is an asynchronous operation, the host can set 
+		this block and the audio unit is expected to call it every time the state of a MIDI-CI 
+		profile has changed.
+*/
+@property (nonatomic, nullable) AUMIDICIProfileChangedBlock profileChangedBlock API_AVAILABLE(macos(10.14), ios(12.0)) API_PROHIBITED(watchos, tvos);
+
 @end
 
 // =================================================================================================
@@ -957,7 +1040,7 @@
 		
 		The bus array is bridged to the v2 property kAudioUnitProperty_ElementCount.
 */
-NS_CLASS_AVAILABLE(10_11, 9_0)
+OS_EXPORT API_AVAILABLE(macos(10.11), ios(9.0), watchos(2.0), tvos(9.0))
 @interface AUAudioUnitBusArray : NSObject <NSFastEnumeration>
 
 - (instancetype)init NS_UNAVAILABLE;
@@ -1015,7 +1098,7 @@
 /*!	@class	AUAudioUnitBus
 	@brief	An input or output connection point on an audio unit.
 */
-NS_CLASS_AVAILABLE(10_11, 9_0)
+OS_EXPORT API_AVAILABLE(macos(10.11), ios(9.0), watchos(2.0), tvos(9.0))
 @interface AUAudioUnitBus : NSObject
 
 /*!	@property	format
@@ -1140,7 +1223,7 @@
 	@brief	A collection of parameter settings provided by the audio unit implementor, producing a
 			useful sound or starting point.
 */
-NS_CLASS_AVAILABLE(10_11, 9_0)
+OS_EXPORT API_AVAILABLE(macos(10.11), ios(9.0), watchos(2.0), tvos(9.0))
 @interface AUAudioUnitPreset : NSObject <NSSecureCoding>
 
 /*!	@property	number
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AUAudioUnitImplementation.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AUAudioUnitImplementation.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AUAudioUnitImplementation.h	2018-04-25 16:47:57.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AUAudioUnitImplementation.h	2018-05-31 01:40:20.000000000 -0700
@@ -396,7 +396,7 @@
 		Hosts should not access this class; it will be instantiated when needed when creating an
 		AUAudioUnit.
 */
-NS_CLASS_AVAILABLE(10_11, 9_0)
+OS_EXPORT API_AVAILABLE(macos(10.11), ios(9.0), watchos(2.0), tvos(9.0))
 @interface AUAudioUnitV2Bridge : AUAudioUnit
 @end
 
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AUCocoaUIView.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AUCocoaUIView.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AUCocoaUIView.h	2018-02-26 20:50:54.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AUCocoaUIView.h	2018-05-15 12:40:04.000000000 -0700
@@ -8,7 +8,8 @@
 	Audio unit hosts can call these methods to retrieve views for audio units.
 */
 
-#if __OBJC__
+#include <TargetConditionals.h>
+#if defined(__OBJC__) && TARGET_OS_OSX
 
 #import <Cocoa/Cocoa.h>
 #import <AudioToolbox/AUComponent.h>
@@ -53,4 +54,4 @@
 
 NS_ASSUME_NONNULL_END
 
-#endif
+#endif // defined(__OBJC__) && TARGET_OS_OSX
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AUComponent.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AUComponent.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AUComponent.h	2018-02-26 20:52:23.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AUComponent.h	2018-05-15 12:40:04.000000000 -0700
@@ -74,6 +74,8 @@
 
 CF_ASSUME_NONNULL_BEGIN
 
+#define AU_SUPPORT_INTERAPP_AUDIO (TARGET_OS_IPHONE && !(0 && !TARGET_OS_SIMULATOR && !TARGET_OS_EMBEDDED))
+
 #ifdef __cplusplus
 extern "C" {
 #endif
@@ -202,6 +204,45 @@
 	kAudioUnitType_MIDIProcessor			= 'aumi'
 };
 
+#if AU_SUPPORT_INTERAPP_AUDIO
+/*!
+    @enum           Audio Unit Types (for inter-app audio)
+    @abstract		types of inter-app audio units
+
+    @constant       kAudioUnitType_RemoteEffect
+    @constant       kAudioUnitType_RemoteGenerator
+    @constant       kAudioUnitType_RemoteInstrument
+    @constant       kAudioUnitType_RemoteMusicEffect
+	
+	@discussion
+        These Audio Unit types are identical to the corresponding "non-remote" types (e.g.
+        kAudioUnitType_Effect, etc.), with the exception that they are the types that must be
+        used for AudioUnits defined by applications calling AudioOutputUnitPublish.
+
+		When Audio Components of these types are instantiated via AudioComponentInstanceNew,
+		a connection is made to the process which published the component via AudioOutputUnitPublish.
+
+		When using Audio Units which are instances of these components, one must take care to
+		initialize the unit only immediately before beginning a series of render operations, and
+		uninitialize it immediately afterwards, since while initialized, the Audio Unit's background
+		process is being kept awake and is consuming system resources.
+		
+		When using AudioUnitGetProperty and AudioUnitSetProperty, only Apple-defined properties
+		are supported.
+
+		For kAudioUnitProperty_HostCallbacks, hosts can set this property on any remote audio unit.
+		This will cause the host callbacks to be called on each render cycle and the results 
+		communicated to the remote AU's process. The owner of the published AU ("node") can *get*
+		this property on its output units, obtaining the structure of function pointers, and call
+		the host callbacks during the render cycle.
+*/
+CF_ENUM(UInt32) {
+    kAudioUnitType_RemoteEffect         = 'aurx',
+    kAudioUnitType_RemoteGenerator      = 'aurg',
+    kAudioUnitType_RemoteInstrument     = 'auri',
+    kAudioUnitType_RemoteMusicEffect    = 'aurm'
+};
+#endif
 
 //================================================================================================
 #pragma mark -
@@ -488,7 +529,7 @@
 */
 CF_ENUM(UInt32) {
 	kAudioUnitSubType_StereoMixer			= 'smxr',
-	kAudioUnitSubType_3DMixer __OSX_AVAILABLE_BUT_DEPRECATED(__MAC_10_3, __MAC_10_10, __IPHONE_NA, __IPHONE_NA)
+	kAudioUnitSubType_3DMixer API_DEPRECATED("no longer supported", macos(10.3, 10.10)) API_UNAVAILABLE(ios, watchos, tvos)
 											= '3dmx',
 											// use kAudioUnitSubType_SpatialMixer instead
 };
@@ -715,6 +756,33 @@
 };
 
 
+#if AU_SUPPORT_INTERAPP_AUDIO
+/*!
+    @enum       AudioComponent errors for inter-app audio
+    
+    @constant   kAudioComponentErr_DuplicateDescription
+        a non-unique component description was provided to AudioOutputUnitPublish
+    @constant   kAudioComponentErr_UnsupportedType
+        an unsupported component type was provided to AudioOutputUnitPublish
+    @constant   kAudioComponentErr_TooManyInstances
+        components published via AudioOutputUnitPublish may only have one instance
+    @constant   kAudioComponentErr_NotPermitted
+		app needs "inter-app-audio" entitlement or host app needs "audio" in its UIBackgroundModes.
+		Or app is trying to register a component not declared in its Info.plist.
+    @constant   kAudioComponentErr_InitializationTimedOut
+        host did not render in a timely manner; must uninitialize and reinitialize.
+	@constant	kAudioComponentErr_InvalidFormat
+		inter-app AU element formats must have sample rates matching the hardware.
+*/
+CF_ENUM(OSStatus) {
+    kAudioComponentErr_DuplicateDescription     = -66752,
+    kAudioComponentErr_UnsupportedType          = -66751,
+    kAudioComponentErr_TooManyInstances         = -66750,
+    kAudioComponentErr_NotPermitted             = -66748,
+	kAudioComponentErr_InitializationTimedOut	= -66747,
+	kAudioComponentErr_InvalidFormat			= -66746
+};
+#endif
 
 /*!
 	@typedef			AudioUnitPropertyID
@@ -971,7 +1039,7 @@
 		CFNotificationCenterGetLocalCenter(), using an object of NULL.
 */
 extern const CFStringRef kAudioComponentRegistrationsChangedNotification
-												__OSX_AVAILABLE_STARTING(__MAC_10_11, __IPHONE_7_0);
+												API_AVAILABLE(macos(10.11), ios(7.0), watchos(2.0), tvos(9.0));
 
 /*!
 	@constant kAudioComponentInstanceInvalidationNotification
@@ -992,7 +1060,7 @@
 	}];
 */
 extern const CFStringRef kAudioComponentInstanceInvalidationNotification
-												__OSX_AVAILABLE_STARTING(__MAC_10_11, __IPHONE_9_0);
+												API_AVAILABLE(macos(10.11), ios(9.0), watchos(2.0), tvos(9.0));
 
 
 //================================================================================================
@@ -1018,7 +1086,7 @@
 */
 extern OSStatus
 AudioUnitInitialize(				AudioUnit				inUnit)						
-												__OSX_AVAILABLE_STARTING(__MAC_10_0,__IPHONE_2_0);
+												API_AVAILABLE(macos(10.0), ios(2.0), watchos(2.0), tvos(9.0));
 
 /*!
 	@function		AudioUnitUninitialize
@@ -1038,7 +1106,7 @@
 */
 extern OSStatus
 AudioUnitUninitialize(				AudioUnit				inUnit)						
-												__OSX_AVAILABLE_STARTING(__MAC_10_0,__IPHONE_2_0);
+												API_AVAILABLE(macos(10.0), ios(2.0), watchos(2.0), tvos(9.0));
 
 
 /*!
@@ -1074,7 +1142,7 @@
 									AudioUnitElement		inElement,
 									UInt32 * __nullable		outDataSize,
 									Boolean * __nullable	outWritable)			
-												__OSX_AVAILABLE_STARTING(__MAC_10_0,__IPHONE_2_0);
+												API_AVAILABLE(macos(10.0), ios(2.0), watchos(2.0), tvos(9.0));
 
 /*!
 	@function		AudioUnitGetProperty
@@ -1106,7 +1174,7 @@
 									AudioUnitElement		inElement,
 									void *					outData,
 									UInt32 *				ioDataSize)				
-												__OSX_AVAILABLE_STARTING(__MAC_10_0,__IPHONE_2_0);
+												API_AVAILABLE(macos(10.0), ios(2.0), watchos(2.0), tvos(9.0));
 
 /*!
 	@function		AudioUnitSetProperty
@@ -1140,7 +1208,7 @@
 									AudioUnitElement		inElement,
 									const void * __nullable	inData,
 									UInt32					inDataSize)				
-												__OSX_AVAILABLE_STARTING(__MAC_10_0,__IPHONE_2_0);
+												API_AVAILABLE(macos(10.0), ios(2.0), watchos(2.0), tvos(9.0));
 
 /*!
 	@function		AudioUnitAddPropertyListener
@@ -1169,7 +1237,7 @@
 									AudioUnitPropertyID				inID,
 									AudioUnitPropertyListenerProc	inProc,
 									void * __nullable				inProcUserData)
-												__OSX_AVAILABLE_STARTING(__MAC_10_0,__IPHONE_2_0);
+												API_AVAILABLE(macos(10.0), ios(2.0), watchos(2.0), tvos(9.0));
 
 /*!
 	@function		AudioUnitRemovePropertyListenerWithUserData
@@ -1194,7 +1262,7 @@
 									AudioUnitPropertyID				inID,
 									AudioUnitPropertyListenerProc	inProc,
 									void * __nullable				inProcUserData)
-												__OSX_AVAILABLE_STARTING(__MAC_10_5,__IPHONE_2_0);
+												API_AVAILABLE(macos(10.5), ios(2.0), watchos(2.0), tvos(9.0));
 
 /*!
 	@function		AudioUnitAddRenderNotify
@@ -1222,7 +1290,7 @@
 AudioUnitAddRenderNotify(			AudioUnit				inUnit,
 									AURenderCallback		inProc,
 									void * __nullable		inProcUserData)
-												__OSX_AVAILABLE_STARTING(__MAC_10_2,__IPHONE_2_0);
+												API_AVAILABLE(macos(10.2), ios(2.0), watchos(2.0), tvos(9.0));
 
 /*!
 	@function		AudioUnitRemoveRenderNotify
@@ -1242,7 +1310,7 @@
 AudioUnitRemoveRenderNotify(		AudioUnit				inUnit,
 									AURenderCallback		inProc,
 									void * __nullable		inProcUserData)
-												__OSX_AVAILABLE_STARTING(__MAC_10_2,__IPHONE_2_0);
+												API_AVAILABLE(macos(10.2), ios(2.0), watchos(2.0), tvos(9.0));
 
 /*!
 	@function		AudioUnitGetParameter
@@ -1269,7 +1337,7 @@
 									AudioUnitScope				inScope,
 									AudioUnitElement			inElement,
 									AudioUnitParameterValue *	outValue)			
-												__OSX_AVAILABLE_STARTING(__MAC_10_0,__IPHONE_2_0);
+												API_AVAILABLE(macos(10.0), ios(2.0), watchos(2.0), tvos(9.0));
 
 /*!
 	@function		AudioUnitSetParameter
@@ -1301,7 +1369,7 @@
 									AudioUnitElement			inElement,
 									AudioUnitParameterValue		inValue,
 									UInt32						inBufferOffsetInFrames) 
-												__OSX_AVAILABLE_STARTING(__MAC_10_0,__IPHONE_2_0);
+												API_AVAILABLE(macos(10.0), ios(2.0), watchos(2.0), tvos(9.0));
 
 /*!
 	@function		AudioUnitScheduleParameters
@@ -1338,7 +1406,7 @@
 AudioUnitScheduleParameters(		AudioUnit						inUnit,
 									const AudioUnitParameterEvent *	inParameterEvent,
 									UInt32							inNumParamEvents) 
-												__OSX_AVAILABLE_STARTING(__MAC_10_2,__IPHONE_2_0);
+												API_AVAILABLE(macos(10.2), ios(2.0), watchos(2.0), tvos(9.0));
 
 /*!
 	@function		AudioUnitRender
@@ -1387,7 +1455,7 @@
 									UInt32							inOutputBusNumber,
 									UInt32							inNumberFrames,
 									AudioBufferList *				ioData)			
-												__OSX_AVAILABLE_STARTING(__MAC_10_2,__IPHONE_2_0);
+												API_AVAILABLE(macos(10.2), ios(2.0), watchos(2.0), tvos(9.0));
 
 extern OSStatus
 AudioUnitProcess (					AudioUnit						inUnit, 
@@ -1395,7 +1463,7 @@
 									const AudioTimeStamp *			inTimeStamp, 
 									UInt32							inNumberFrames, 
 									AudioBufferList *				ioData)
-												__OSX_AVAILABLE_STARTING(__MAC_10_7,__IPHONE_6_0);
+												API_AVAILABLE(macos(10.7), ios(6.0), watchos(2.0), tvos(9.0));
 
 extern OSStatus
 AudioUnitProcessMultiple(			AudioUnit						inUnit, 
@@ -1406,7 +1474,7 @@
 									const AudioBufferList * __nonnull * __nonnull inInputBufferLists,
 									UInt32							inNumberOutputBufferLists,
 									AudioBufferList * __nonnull * __nonnull ioOutputBufferLists)
-												__OSX_AVAILABLE_STARTING(__MAC_10_7,__IPHONE_6_0);
+												API_AVAILABLE(macos(10.7), ios(6.0), watchos(2.0), tvos(9.0));
 	
 /*!
 	@function		AudioUnitReset
@@ -1435,8 +1503,64 @@
 AudioUnitReset(						AudioUnit			inUnit,
 									AudioUnitScope		inScope,
 									AudioUnitElement	inElement)					
-												__OSX_AVAILABLE_STARTING(__MAC_10_0,__IPHONE_2_0);
+												API_AVAILABLE(macos(10.0), ios(2.0), watchos(2.0), tvos(9.0));
 
+#if AU_SUPPORT_INTERAPP_AUDIO
+/*!
+    @function       AudioOutputUnitPublish
+
+    @abstract       Register an audio output unit as available to be used as an audio unit by
+                    other applications.
+
+    @param          inOutputUnit
+                        The audio output unit to be published.
+    @param          inDesc
+                        The AudioComponentDescription under which to register the application.
+    @param          inName  
+                        The application or component name.
+    @result         An OSStatus result code.
+    
+    @discussion
+        This allows a publishing application to register its audio (input/)output unit as being able
+        to be redirected and repurposed as an audio unit effect, generator, music device or music
+        effect by another host application.
+*/
+extern OSStatus
+AudioOutputUnitPublish(         const AudioComponentDescription *   inDesc,
+                                CFStringRef                         inName,
+                                UInt32                              inVersion,
+								AudioUnit                           inOutputUnit)
+                                                API_AVAILABLE(ios(7.0), watchos(2.0), tvos(9.0)) API_UNAVAILABLE(macos);
+
+
+#if defined(__OBJC__)
+@class UIImage;
+
+extern UIImage * __nullable
+AudioOutputUnitGetHostIcon(AudioUnit au, float desiredPointSize)
+                                                API_AVAILABLE(ios(7.0), watchos(2.0), tvos(9.0)) API_UNAVAILABLE(macos);
+extern UIImage * __nullable
+AudioComponentGetIcon(AudioComponent comp, float desiredPointSize)
+                                                API_AVAILABLE(ios(7.0), watchos(2.0), tvos(9.0)) API_UNAVAILABLE(macos);
+
+#endif // __OBJC__
+
+
+/*!
+    @function       AudioComponentGetLastActiveTime
+    @abstract       Fetches the time at which the application publishing the component was last active.
+	@discussion
+		Inter-app audio hosts can use this to sort the list of available nodes by how recently
+		the user interacted with them.
+	
+    @param          inComponent
+                        The AudioComponent being queried.
+    @result         The CFAbsoluteTime at which the node was last active (0 if never).
+*/
+extern CFAbsoluteTime
+AudioComponentGetLastActiveTime(AudioComponent comp)
+                                                API_AVAILABLE(ios(7.0), watchos(2.0), tvos(9.0)) API_UNAVAILABLE(macos);
+#endif // AU_SUPPORT_INTERAPP_AUDIO
 
 #if defined(__LP64__) || TARGET_OS_IPHONE
 /*!
@@ -1681,7 +1805,7 @@
 AudioUnitRemovePropertyListener(	AudioUnit						inUnit,
 									AudioUnitPropertyID				inID,
 									AudioUnitPropertyListenerProc	inProc)			
-				__OSX_AVAILABLE_BUT_DEPRECATED(__MAC_10_0,__MAC_10_5, __IPHONE_NA, __IPHONE_NA);
+				API_DEPRECATED("no longer supported", macos(10.0, 10.5)) API_UNAVAILABLE(ios, watchos, tvos);
 #endif
 
 #ifdef __cplusplus
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AUGraph.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AUGraph.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AUGraph.h	2018-02-26 20:52:23.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AUGraph.h	2018-05-15 12:40:04.000000000 -0700
@@ -96,7 +96,7 @@
     @param		outGraph		the new AUGraph object
 */
 extern OSStatus
-NewAUGraph(			AUGraph	__nullable * __nonnull outGraph)		__OSX_AVAILABLE_STARTING(__MAC_10_0,__IPHONE_2_0);
+NewAUGraph(			AUGraph	__nullable * __nonnull outGraph)		API_AVAILABLE(macos(10.0), ios(2.0), watchos(2.0), tvos(9.0));
 
 /*!
     @function	DisposeAUGraph
@@ -105,7 +105,7 @@
     @param		inGraph		the AUGraph object to be disposed
 */
 extern OSStatus
-DisposeAUGraph(		AUGraph			inGraph)						__OSX_AVAILABLE_STARTING(__MAC_10_0,__IPHONE_2_0);
+DisposeAUGraph(		AUGraph			inGraph)						API_AVAILABLE(macos(10.0), ios(2.0), watchos(2.0), tvos(9.0));
 
 
 #pragma mark -
@@ -126,7 +126,7 @@
 extern OSStatus
 AUGraphAddNode(		AUGraph								inGraph,
 					const AudioComponentDescription	*	inDescription,
-					AUNode *	  						outNode)	__OSX_AVAILABLE_STARTING(__MAC_10_5,__IPHONE_2_0);
+					AUNode *	  						outNode)	API_AVAILABLE(macos(10.5), ios(2.0), watchos(2.0), tvos(9.0));
 
 /*!
     @function	AUGraphRemoveNode
@@ -138,7 +138,7 @@
 */
 extern OSStatus
 AUGraphRemoveNode(  AUGraph			inGraph,
-					AUNode			inNode)							__OSX_AVAILABLE_STARTING(__MAC_10_0,__IPHONE_2_0);
+					AUNode			inNode)							API_AVAILABLE(macos(10.0), ios(2.0), watchos(2.0), tvos(9.0));
 
 /*!
     @function	AUGraphGetNodeCount
@@ -149,7 +149,7 @@
 */
 extern OSStatus
 AUGraphGetNodeCount(AUGraph			inGraph,
-					UInt32 			*outNumberOfNodes)				__OSX_AVAILABLE_STARTING(__MAC_10_0,__IPHONE_2_0);
+					UInt32 			*outNumberOfNodes)				API_AVAILABLE(macos(10.0), ios(2.0), watchos(2.0), tvos(9.0));
 
 /*!
     @function	AUGraphGetIndNode
@@ -163,7 +163,7 @@
 extern OSStatus
 AUGraphGetIndNode(  AUGraph			inGraph,
 					UInt32 			inIndex,
-					AUNode			*outNode)						__OSX_AVAILABLE_STARTING(__MAC_10_0,__IPHONE_2_0);
+					AUNode			*outNode)						API_AVAILABLE(macos(10.0), ios(2.0), watchos(2.0), tvos(9.0));
 
 /*!
     @function	AUGraphNodeInfo
@@ -179,7 +179,7 @@
 AUGraphNodeInfo(	AUGraph									inGraph,
 					AUNode									inNode,
 					AudioComponentDescription * __nullable	outDescription,
-					AudioUnit __nullable * __nullable		outAudioUnit)		__OSX_AVAILABLE_STARTING(__MAC_10_5,__IPHONE_2_0);
+					AudioUnit __nullable * __nullable		outAudioUnit)		API_AVAILABLE(macos(10.5), ios(2.0), watchos(2.0), tvos(9.0));
 			
 
 #pragma mark -
@@ -201,7 +201,7 @@
 */
 extern OSStatus
 AUGraphNewNodeSubGraph( AUGraph				inGraph,
-						AUNode				*outNode)			__OSX_AVAILABLE_STARTING(__MAC_10_2,__IPHONE_NA);
+						AUNode				*outNode)			API_AVAILABLE(macos(10.2)) API_UNAVAILABLE(ios, watchos, tvos);
 
 /*!
     @function	AUGraphGetNodeInfoSubGraph
@@ -214,7 +214,7 @@
 extern OSStatus
 AUGraphGetNodeInfoSubGraph(	const AUGraph		inGraph,
 							AUNode				inNode,
-							AUGraph	__nullable * __nonnull outSubGraph)	__OSX_AVAILABLE_STARTING(__MAC_10_2,__IPHONE_NA);
+							AUGraph	__nullable * __nonnull outSubGraph)	API_AVAILABLE(macos(10.2)) API_UNAVAILABLE(ios, watchos, tvos);
 								
 /*!
     @function	AUGraphIsNodeSubGraph
@@ -227,7 +227,7 @@
 extern OSStatus
 AUGraphIsNodeSubGraph(		const AUGraph		inGraph,
 							AUNode				inNode,
-							Boolean *			outFlag)		__OSX_AVAILABLE_STARTING(__MAC_10_2,__IPHONE_NA);
+							Boolean *			outFlag)		API_AVAILABLE(macos(10.2)) API_UNAVAILABLE(ios, watchos, tvos);
 
 
 #pragma mark -
@@ -328,7 +328,7 @@
 							AUNode			inSourceNode,
 							UInt32			inSourceOutputNumber,
 							AUNode			inDestNode,
-							UInt32			inDestInputNumber)		__OSX_AVAILABLE_STARTING(__MAC_10_0,__IPHONE_2_0);
+							UInt32			inDestInputNumber)		API_AVAILABLE(macos(10.0), ios(2.0), watchos(2.0), tvos(9.0));
 
 /*! 
 	@function	AUGraphSetNodeInputCallback
@@ -343,7 +343,7 @@
 							AUNode							inDestNode,
 							UInt32							inDestInputNumber,
 							const AURenderCallbackStruct *	inInputCallback) 
-																	__OSX_AVAILABLE_STARTING(__MAC_10_5,__IPHONE_2_0);
+																	API_AVAILABLE(macos(10.5), ios(2.0), watchos(2.0), tvos(9.0));
 
 /*! 
 	@function	AUGraphDisconnectNodeInput
@@ -357,7 +357,7 @@
 extern OSStatus
 AUGraphDisconnectNodeInput(	AUGraph			inGraph,
 							AUNode			inDestNode,
-							UInt32			inDestInputNumber)		__OSX_AVAILABLE_STARTING(__MAC_10_0,__IPHONE_2_0);
+							UInt32			inDestInputNumber)		API_AVAILABLE(macos(10.0), ios(2.0), watchos(2.0), tvos(9.0));
 
 /*! 
 	@function	AUGraphClearConnections
@@ -366,7 +366,7 @@
 	@param		inGraph
 */
 extern OSStatus
-AUGraphClearConnections(	AUGraph			inGraph)				__OSX_AVAILABLE_STARTING(__MAC_10_0,__IPHONE_2_0);
+AUGraphClearConnections(	AUGraph			inGraph)				API_AVAILABLE(macos(10.0), ios(2.0), watchos(2.0), tvos(9.0));
 
 /*! 
 	@function	AUGraphGetNumberOfInteractions
@@ -377,7 +377,7 @@
 */
 extern OSStatus
 AUGraphGetNumberOfInteractions(	AUGraph				inGraph,
-								UInt32 *			outNumInteractions)	__OSX_AVAILABLE_STARTING(__MAC_10_5,__IPHONE_2_0);
+								UInt32 *			outNumInteractions)	API_AVAILABLE(macos(10.5), ios(2.0), watchos(2.0), tvos(9.0));
 
 /*! 
 	@function	AUGraphGetInteractionInfo
@@ -395,7 +395,7 @@
 extern OSStatus
 AUGraphGetInteractionInfo(	AUGraph					inGraph,
 							UInt32					inInteractionIndex,
-							AUNodeInteraction *		outInteraction)		__OSX_AVAILABLE_STARTING(__MAC_10_5,__IPHONE_2_0);
+							AUNodeInteraction *		outInteraction)		API_AVAILABLE(macos(10.5), ios(2.0), watchos(2.0), tvos(9.0));
 
 /*! 
 	@function	AUGraphCountNodeInteractions
@@ -408,7 +408,7 @@
 extern OSStatus
 AUGraphCountNodeInteractions(	AUGraph				inGraph,
 								AUNode				inNode,
-								UInt32 *			outNumInteractions)	__OSX_AVAILABLE_STARTING(__MAC_10_5,__IPHONE_2_0);
+								UInt32 *			outNumInteractions)	API_AVAILABLE(macos(10.5), ios(2.0), watchos(2.0), tvos(9.0));
 
 /*! 
 	@function	AUGraphGetNodeInteractions
@@ -425,7 +425,7 @@
 AUGraphGetNodeInteractions(	AUGraph					inGraph,
 							AUNode					inNode,
 							UInt32 *				ioNumInteractions,
-							AUNodeInteraction *		outInteractions)	__OSX_AVAILABLE_STARTING(__MAC_10_5,__IPHONE_2_0);
+							AUNodeInteraction *		outInteractions)	API_AVAILABLE(macos(10.5), ios(2.0), watchos(2.0), tvos(9.0));
 
 
 
@@ -476,7 +476,7 @@
 */
 extern OSStatus
 AUGraphUpdate(		AUGraph					inGraph,
-					Boolean	 * __nullable	outIsUpdated)			__OSX_AVAILABLE_STARTING(__MAC_10_0,__IPHONE_2_0);
+					Boolean	 * __nullable	outIsUpdated)			API_AVAILABLE(macos(10.0), ios(2.0), watchos(2.0), tvos(9.0));
 
 #pragma mark -
 #pragma mark State Management
@@ -490,7 +490,7 @@
 	@param		inGraph
 */
 extern OSStatus
-AUGraphOpen(			AUGraph		inGraph)						__OSX_AVAILABLE_STARTING(__MAC_10_0,__IPHONE_2_0);
+AUGraphOpen(			AUGraph		inGraph)						API_AVAILABLE(macos(10.0), ios(2.0), watchos(2.0), tvos(9.0));
 
 /*!
 	@function	AUGraphClose
@@ -499,7 +499,7 @@
 	@param		inGraph
 */
 extern OSStatus
-AUGraphClose(			AUGraph		inGraph)						__OSX_AVAILABLE_STARTING(__MAC_10_0,__IPHONE_2_0);
+AUGraphClose(			AUGraph		inGraph)						API_AVAILABLE(macos(10.0), ios(2.0), watchos(2.0), tvos(9.0));
 
 /*!
 	@function	AUGraphInitialize
@@ -513,7 +513,7 @@
 	@param		inGraph
 */
 extern OSStatus
-AUGraphInitialize(		AUGraph		inGraph)						__OSX_AVAILABLE_STARTING(__MAC_10_0,__IPHONE_2_0);
+AUGraphInitialize(		AUGraph		inGraph)						API_AVAILABLE(macos(10.0), ios(2.0), watchos(2.0), tvos(9.0));
 
 /*!
 	@function	AUGraphUninitialize
@@ -522,7 +522,7 @@
 	@param		inGraph
 */
 extern OSStatus
-AUGraphUninitialize(	AUGraph		inGraph)						__OSX_AVAILABLE_STARTING(__MAC_10_0,__IPHONE_2_0);
+AUGraphUninitialize(	AUGraph		inGraph)						API_AVAILABLE(macos(10.0), ios(2.0), watchos(2.0), tvos(9.0));
 
 /*!
 	@function	AUGraphStart
@@ -533,7 +533,7 @@
 	@param		inGraph
 */
 extern OSStatus
-AUGraphStart(			AUGraph		inGraph)						__OSX_AVAILABLE_STARTING(__MAC_10_0,__IPHONE_2_0);
+AUGraphStart(			AUGraph		inGraph)						API_AVAILABLE(macos(10.0), ios(2.0), watchos(2.0), tvos(9.0));
 
 /*!
 	@function	AUGraphStop
@@ -541,7 +541,7 @@
 	@discussion Stop() is called on the "head" node(s) of the AUGraph	(rendering is stopped)
 */
 extern OSStatus
-AUGraphStop(			AUGraph		inGraph)						__OSX_AVAILABLE_STARTING(__MAC_10_0,__IPHONE_2_0);
+AUGraphStop(			AUGraph		inGraph)						API_AVAILABLE(macos(10.0), ios(2.0), watchos(2.0), tvos(9.0));
 
 
 /*!
@@ -550,7 +550,7 @@
 */
 extern OSStatus
 AUGraphIsOpen(			AUGraph		inGraph,
-						Boolean		*outIsOpen)						__OSX_AVAILABLE_STARTING(__MAC_10_0,__IPHONE_2_0);
+						Boolean		*outIsOpen)						API_AVAILABLE(macos(10.0), ios(2.0), watchos(2.0), tvos(9.0));
 							
 /*!
 	@function	AUGraphIsInitialized
@@ -558,7 +558,7 @@
 */
 extern OSStatus
 AUGraphIsInitialized(	AUGraph		inGraph,
-						Boolean		*outIsInitialized)				__OSX_AVAILABLE_STARTING(__MAC_10_0,__IPHONE_2_0);
+						Boolean		*outIsInitialized)				API_AVAILABLE(macos(10.0), ios(2.0), watchos(2.0), tvos(9.0));
 							
 /*!
 	@function	AUGraphIsRunning
@@ -566,7 +566,7 @@
 */
 extern OSStatus
 AUGraphIsRunning(		AUGraph		inGraph,
-						Boolean		*outIsRunning)					__OSX_AVAILABLE_STARTING(__MAC_10_0,__IPHONE_2_0);
+						Boolean		*outIsRunning)					API_AVAILABLE(macos(10.0), ios(2.0), watchos(2.0), tvos(9.0));
 						
 #pragma mark -
 #pragma mark Utilities
@@ -581,7 +581,7 @@
 */
 extern OSStatus
 AUGraphGetCPULoad(		AUGraph		inGraph,
-						Float32		*outAverageCPULoad)				__OSX_AVAILABLE_STARTING(__MAC_10_1,__IPHONE_2_0);
+						Float32		*outAverageCPULoad)				API_AVAILABLE(macos(10.1), ios(2.0), watchos(2.0), tvos(9.0));
 
 /*!
 	@function	AUGraphGetMaxCPULoad
@@ -591,7 +591,7 @@
 */
 extern OSStatus
 AUGraphGetMaxCPULoad(	AUGraph		inGraph,
-						Float32		*outMaxLoad)					__OSX_AVAILABLE_STARTING(__MAC_10_3,__IPHONE_2_0);
+						Float32		*outMaxLoad)					API_AVAILABLE(macos(10.3), ios(2.0), watchos(2.0), tvos(9.0));
 
 /*!
 	@function	AUGraphAddRenderNotify
@@ -603,7 +603,7 @@
 extern OSStatus
 AUGraphAddRenderNotify(			AUGraph					inGraph,
 								AURenderCallback 		inCallback,
-								void * __nullable		inRefCon)		__OSX_AVAILABLE_STARTING(__MAC_10_2,__IPHONE_2_0);
+								void * __nullable		inRefCon)		API_AVAILABLE(macos(10.2), ios(2.0), watchos(2.0), tvos(9.0));
 
 /*!
 	@function	AUGraphRemoveRenderNotify
@@ -614,7 +614,7 @@
 extern OSStatus
 AUGraphRemoveRenderNotify(		AUGraph					inGraph,
 								AURenderCallback 		inCallback,
-								void * __nullable		inRefCon)		__OSX_AVAILABLE_STARTING(__MAC_10_2,__IPHONE_2_0);
+								void * __nullable		inRefCon)		API_AVAILABLE(macos(10.2), ios(2.0), watchos(2.0), tvos(9.0));
 	
 #pragma mark -
 #pragma mark Deprecated
@@ -630,7 +630,7 @@
 				const struct ComponentDescription	*inDescription,
 				UInt32								inClassDataSize,	// reserved: must be zero
 				const void							*inClassData,
-				AUNode								*outNode)				__OSX_AVAILABLE_BUT_DEPRECATED(__MAC_10_0,__MAC_10_5, __IPHONE_NA, __IPHONE_NA);
+				AUNode								*outNode)			API_DEPRECATED("no longer supported", macos(10.0, 10.5)) API_UNAVAILABLE(ios, watchos, tvos);
 
 
 /*!
@@ -644,7 +644,7 @@
 					struct ComponentDescription *outDescription,
 					UInt32						*outClassDataSize,
 					void * __nullable * __nullable outClassData,
-					AudioUnit __nullable * __nullable outAudioUnit)				__OSX_AVAILABLE_BUT_DEPRECATED(__MAC_10_0,__MAC_10_5, __IPHONE_NA, __IPHONE_NA);
+					AudioUnit __nullable * __nullable outAudioUnit)		API_DEPRECATED("no longer supported", macos(10.0, 10.5)) API_UNAVAILABLE(ios, watchos, tvos);
 
 /*!
 	@function			AUGraphGetNumberOfConnections
@@ -652,7 +652,7 @@
 */
 extern OSStatus
 AUGraphGetNumberOfConnections(	AUGraph		inGraph,
-								UInt32		*outNumConnections)		__OSX_AVAILABLE_BUT_DEPRECATED(__MAC_10_1,__MAC_10_5, __IPHONE_NA, __IPHONE_NA);
+								UInt32		*outNumConnections)		API_DEPRECATED("no longer supported", macos(10.1, 10.5)) API_UNAVAILABLE(ios, watchos, tvos);
 
 /*!
 	@function			AUGraphGetConnectionInfo
@@ -664,7 +664,7 @@
 							AUNode		*outSourceNode,
 							UInt32		*outSourceOutputNumber,
 							AUNode		*outDestNode,
-							UInt32		*outDestInputNumber)		__OSX_AVAILABLE_BUT_DEPRECATED(__MAC_10_1,__MAC_10_5, __IPHONE_NA, __IPHONE_NA);
+							UInt32		*outDestInputNumber)		API_DEPRECATED("no longer supported", macos(10.1, 10.5)) API_UNAVAILABLE(ios, watchos, tvos);
 
 /*!
 	@function			AUGraphCountNodeConnections
@@ -673,7 +673,7 @@
 extern OSStatus
 AUGraphCountNodeConnections(	AUGraph 	inGraph,
 								AUNode 		inNode,
-								UInt32 		*outNumConnections)		__OSX_AVAILABLE_BUT_DEPRECATED(__MAC_10_3,__MAC_10_5, __IPHONE_NA, __IPHONE_NA);
+								UInt32 		*outNumConnections)		API_DEPRECATED("no longer supported", macos(10.3, 10.5)) API_UNAVAILABLE(ios, watchos, tvos);
 
 /*!
 	@function			AUGraphGetNodeConnections
@@ -684,7 +684,7 @@
 								AUNode						inNode,
 								AudioUnitNodeConnection		*outConnections,
 								UInt32						*ioNumConnections)	
-																	__OSX_AVAILABLE_BUT_DEPRECATED(__MAC_10_3,__MAC_10_5, __IPHONE_NA, __IPHONE_NA);
+																	API_DEPRECATED("no longer supported", macos(10.3, 10.5)) API_UNAVAILABLE(ios, watchos, tvos);
 
 	
 #if defined(__cplusplus)
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AUMIDIController.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AUMIDIController.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AUMIDIController.h	2018-02-26 20:50:54.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AUMIDIController.h	2018-05-15 12:40:04.000000000 -0700
@@ -31,11 +31,11 @@
 extern OSStatus
 AUMIDIControllerCreate(			CFStringRef				inVirtualDestinationName,
 								AUMIDIControllerRef *	outController)				
-	__OSX_AVAILABLE_BUT_DEPRECATED(__MAC_10_2,__MAC_10_5, __IPHONE_NA, __IPHONE_NA);
+	API_DEPRECATED("no longer supported", macos(10.2, 10.5)) API_UNAVAILABLE(ios, watchos, tvos);
 
 extern OSStatus
 AUMIDIControllerDispose(		AUMIDIControllerRef		inController)			
-	__OSX_AVAILABLE_BUT_DEPRECATED(__MAC_10_2,__MAC_10_5, __IPHONE_NA, __IPHONE_NA);
+	API_DEPRECATED("no longer supported", macos(10.2, 10.5)) API_UNAVAILABLE(ios, watchos, tvos);
 
 extern OSStatus
 AUMIDIControllerMapChannelToAU(	AUMIDIControllerRef		inController,
@@ -43,7 +43,7 @@
 								AudioUnit				inAudioUnit,
 								SInt32					inDestMIDIChannel,
 								Boolean					inCreateDefaultControlMappings)
-	__OSX_AVAILABLE_BUT_DEPRECATED(__MAC_10_2,__MAC_10_5, __IPHONE_NA, __IPHONE_NA);
+	API_DEPRECATED("no longer supported", macos(10.2, 10.5)) API_UNAVAILABLE(ios, watchos, tvos);
 
 
 extern OSStatus
@@ -51,7 +51,7 @@
 										UInt8					inMIDIStatusByte,
 										UInt16					inMIDIControl,
 										const AudioUnitParameter *inParameter)	
-	__OSX_AVAILABLE_BUT_DEPRECATED(__MAC_10_2,__MAC_10_5, __IPHONE_NA, __IPHONE_NA);
+	API_DEPRECATED("no longer supported", macos(10.2, 10.5)) API_UNAVAILABLE(ios, watchos, tvos);
 
 // this will remove any mapping held by this controller
 // to the specified audio unit - whether those are:
@@ -63,7 +63,7 @@
 extern OSStatus
 AUMIDIControllerUnmapAudioUnit(		AUMIDIControllerRef		inController,
 									AudioUnit				inAudioUnit)		
-	__OSX_AVAILABLE_BUT_DEPRECATED(__MAC_10_2,__MAC_10_5, __IPHONE_NA, __IPHONE_NA);
+	API_DEPRECATED("no longer supported", macos(10.2, 10.5)) API_UNAVAILABLE(ios, watchos, tvos);
 										
 /*
 	$$$ need description of timestamps in the packets (if any) are treated -- needs
@@ -72,18 +72,18 @@
 extern OSStatus
 AUMIDIControllerHandleMIDI(			AUMIDIControllerRef		inController,
 									const MIDIPacketList *	inMIDIPacketList)	
-	__OSX_AVAILABLE_BUT_DEPRECATED(__MAC_10_2,__MAC_10_5, __IPHONE_NA, __IPHONE_NA);
+	API_DEPRECATED("no longer supported", macos(10.2, 10.5)) API_UNAVAILABLE(ios, watchos, tvos);
 
 
 extern OSStatus
 AUMIDIControllerConnectSource(		AUMIDIControllerRef		inController,
 									MIDIEndpointRef			inSource)			
-	__OSX_AVAILABLE_BUT_DEPRECATED(__MAC_10_2,__MAC_10_5, __IPHONE_NA, __IPHONE_NA);
+	API_DEPRECATED("no longer supported", macos(10.2, 10.5)) API_UNAVAILABLE(ios, watchos, tvos);
 
 extern OSStatus
 AUMIDIControllerDisconnectSource(	AUMIDIControllerRef		inController,
 									MIDIEndpointRef			inSource)			
-	__OSX_AVAILABLE_BUT_DEPRECATED(__MAC_10_2,__MAC_10_5, __IPHONE_NA, __IPHONE_NA);
+	API_DEPRECATED("no longer supported", macos(10.2, 10.5)) API_UNAVAILABLE(ios, watchos, tvos);
 
 /*
 	Tells an AUMIDIController to generate an XML description of the control/NRPN 
@@ -95,7 +95,7 @@
 extern OSStatus
 AUMIDIControllerExportXMLNames(		AUMIDIControllerRef		inController,
 									CFURLRef *				outXMLFileURL)		
-	__OSX_AVAILABLE_BUT_DEPRECATED(__MAC_10_2,__MAC_10_5, __IPHONE_NA, __IPHONE_NA);
+	API_DEPRECATED("no longer supported", macos(10.2, 10.5)) API_UNAVAILABLE(ios, watchos, tvos);
 
 
 #ifdef __cplusplus
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AUParameters.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AUParameters.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AUParameters.h	2018-02-26 20:50:54.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AUParameters.h	2018-05-15 12:40:04.000000000 -0700
@@ -121,7 +121,7 @@
 	@discussion
 		Nodes are instances of either AUParameterGroup or AUParameter.
 */
-NS_CLASS_AVAILABLE(10_11, 9_0)
+OS_EXPORT API_AVAILABLE(macos(10.11), ios(9.0), watchos(2.0), tvos(9.0))
 @interface AUParameterNode : NSObject
 
 /*!	@property	identifier
@@ -232,7 +232,7 @@
 		A parameter group is KVC-compliant for its children; e.g. valueForKey:@"volume" will
 		return a child parameter whose identifier is "volume".
 */
-NS_CLASS_AVAILABLE(10_11, 9_0)
+OS_EXPORT API_AVAILABLE(macos(10.11), ios(9.0), watchos(2.0), tvos(9.0))
 @interface AUParameterGroup : AUParameterNode <NSSecureCoding>
 
 /// The group's child nodes (AUParameterGroupNode).
@@ -260,7 +260,7 @@
 		mostly immutable (except for values and implementor hooks); the only way to modify them
 		is to publish a new tree.
 */
-NS_CLASS_AVAILABLE(10_11, 9_0)
+OS_EXPORT API_AVAILABLE(macos(10.11), ios(9.0), watchos(2.0), tvos(9.0))
 @interface AUParameterTree : AUParameterGroup <NSSecureCoding>
 
 /*!	@method	parameterWithAddress:
@@ -290,7 +290,7 @@
 /*!	@class	AUParameter
 	@brief	A node representing a single parameter.
 */
-NS_CLASS_AVAILABLE(10_11, 9_0)
+OS_EXPORT API_AVAILABLE(macos(10.11), ios(9.0), watchos(2.0), tvos(9.0))
 @interface AUParameter : AUParameterNode <NSSecureCoding>
 
 /// The parameter's minimum value.
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AudioCodec.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AudioCodec.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AudioCodec.h	2018-02-26 20:52:23.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AudioCodec.h	2018-05-15 12:40:04.000000000 -0700
@@ -797,6 +797,7 @@
 	@constant		kAudioCodecUnsupportedFormatError
 	@constant		kAudioCodecStateError
 	@constant		kAudioCodecNotEnoughBufferSpaceError
+	@constant		kAudioCodecBadDataError
 */
 CF_ENUM(OSStatus)
 {
@@ -807,7 +808,8 @@
 	kAudioCodecIllegalOperationError				= 'nope',
 	kAudioCodecUnsupportedFormatError				= '!dat',
 	kAudioCodecStateError							= '!stt',
-	kAudioCodecNotEnoughBufferSpaceError			= '!buf'
+	kAudioCodecNotEnoughBufferSpaceError			= '!buf',
+	kAudioCodecBadDataError							= 'bada'
 };
 
 
@@ -839,7 +841,7 @@
 AudioCodecGetPropertyInfo(	AudioCodec				inCodec,
 							AudioCodecPropertyID	inPropertyID,
 							UInt32* __nullable		outSize,
-							Boolean* __nullable		outWritable)		__OSX_AVAILABLE_STARTING(__MAC_10_2,__IPHONE_2_0);
+							Boolean* __nullable		outWritable)		API_AVAILABLE(macos(10.2), ios(2.0), watchos(2.0), tvos(9.0));
 
 
 /*!
@@ -864,7 +866,7 @@
 AudioCodecGetProperty(	AudioCodec				inCodec,
 						AudioCodecPropertyID	inPropertyID,
 						UInt32*					ioPropertyDataSize,
-						void*					outPropertyData)		__OSX_AVAILABLE_STARTING(__MAC_10_2,__IPHONE_2_0);
+						void*					outPropertyData)		API_AVAILABLE(macos(10.2), ios(2.0), watchos(2.0), tvos(9.0));
 
 
 /*!
@@ -887,7 +889,7 @@
 AudioCodecSetProperty(	AudioCodec				inCodec,
 						AudioCodecPropertyID	inPropertyID,
 						UInt32					inPropertyDataSize,
-						const void*				inPropertyData)			__OSX_AVAILABLE_STARTING(__MAC_10_2,__IPHONE_2_0);
+						const void*				inPropertyData)			API_AVAILABLE(macos(10.2), ios(2.0), watchos(2.0), tvos(9.0));
 
 
 //=============================================================================
@@ -922,7 +924,7 @@
 						const AudioStreamBasicDescription* __nullable	inOutputFormat,
 						const void*	__nullable							inMagicCookie,
 						UInt32											inMagicCookieByteSize)
-																		__OSX_AVAILABLE_STARTING(__MAC_10_2,__IPHONE_2_0);
+																		API_AVAILABLE(macos(10.2), ios(2.0), watchos(2.0), tvos(9.0));
 
 
 /*!
@@ -938,7 +940,7 @@
 	@result			The OSStatus value
 */
 extern OSStatus
-AudioCodecUninitialize(AudioCodec inCodec)								__OSX_AVAILABLE_STARTING(__MAC_10_2,__IPHONE_2_0);
+AudioCodecUninitialize(AudioCodec inCodec)								API_AVAILABLE(macos(10.2), ios(2.0), watchos(2.0), tvos(9.0));
 
 
 /*!
@@ -975,7 +977,7 @@
 							UInt32*											ioInputDataByteSize,
 							UInt32*											ioNumberPackets,
 							const AudioStreamPacketDescription*	__nullable	inPacketDescription)
-																		__OSX_AVAILABLE_STARTING(__MAC_10_2,__IPHONE_2_0);
+																		API_AVAILABLE(macos(10.2), ios(2.0), watchos(2.0), tvos(9.0));
 
 
 /*!
@@ -1014,7 +1016,7 @@
 								UInt32*										ioNumberPackets,
 								AudioStreamPacketDescription* __nullable	outPacketDescription,
 								UInt32*										outStatus)
-																		__OSX_AVAILABLE_STARTING(__MAC_10_2,__IPHONE_2_0);
+																		API_AVAILABLE(macos(10.2), ios(2.0), watchos(2.0), tvos(9.0));
 
 extern OSStatus
 AudioCodecAppendInputBufferList(	AudioCodec							inCodec,
@@ -1022,7 +1024,7 @@
 									UInt32*								ioNumberPackets,
 									const AudioStreamPacketDescription*	__nullable	inPacketDescription,
 									UInt32*								outBytesConsumed)
-																		__OSX_AVAILABLE_STARTING(__MAC_10_7,__IPHONE_4_0);
+																		API_AVAILABLE(macos(10.7), ios(4.0), watchos(2.0), tvos(9.0));
 
 extern OSStatus
 AudioCodecProduceOutputBufferList(	AudioCodec									inCodec,
@@ -1030,7 +1032,7 @@
 									UInt32*										ioNumberPackets,
 									AudioStreamPacketDescription* __nullable	outPacketDescription,
 									UInt32*										outStatus)
-																		__OSX_AVAILABLE_STARTING(__MAC_10_7,__IPHONE_4_0);
+																		API_AVAILABLE(macos(10.7), ios(4.0), watchos(2.0), tvos(9.0));
 
 /*!
 	@function		AudioCodecReset
@@ -1044,7 +1046,7 @@
 	@result			the OSStatus value
 */
 extern OSStatus
-AudioCodecReset(AudioCodec inCodec)										__OSX_AVAILABLE_STARTING(__MAC_10_2,__IPHONE_2_0);
+AudioCodecReset(AudioCodec inCodec)										API_AVAILABLE(macos(10.2), ios(2.0), watchos(2.0), tvos(9.0));
 
 //=====================================================================================================================
 typedef OSStatus
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AudioComponent.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AudioComponent.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AudioComponent.h	2018-02-26 20:52:23.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AudioComponent.h	2018-05-15 12:40:04.000000000 -0700
@@ -381,7 +381,7 @@
 extern AudioComponent __nullable
 AudioComponentFindNext (    AudioComponent __nullable           inComponent,
                             const AudioComponentDescription *   inDesc) 
-                                                                            __OSX_AVAILABLE_STARTING(__MAC_10_6,__IPHONE_2_0);
+                                                                            API_AVAILABLE(macos(10.6), ios(2.0), watchos(2.0), tvos(9.0));
 
 /*!
     @function       AudioComponentCount
@@ -397,7 +397,7 @@
 */
 extern UInt32
 AudioComponentCount (   const AudioComponentDescription *       inDesc)
-                                                                            __OSX_AVAILABLE_STARTING(__MAC_10_6,__IPHONE_2_0);
+                                                                            API_AVAILABLE(macos(10.6), ios(2.0), watchos(2.0), tvos(9.0));
 
 /*!
     @function       AudioComponentCopyName
@@ -413,7 +413,7 @@
 extern OSStatus 
 AudioComponentCopyName (    AudioComponent                      inComponent, 
                             CFStringRef __nullable * __nonnull  outName)
-                                                                            __OSX_AVAILABLE_STARTING(__MAC_10_6,__IPHONE_2_0);
+                                                                            API_AVAILABLE(macos(10.6), ios(2.0), watchos(2.0), tvos(9.0));
 
 /*!
     @function       AudioComponentGetDescription
@@ -429,7 +429,7 @@
 extern OSStatus 
 AudioComponentGetDescription(   AudioComponent                  inComponent,
                                 AudioComponentDescription *     outDesc)
-                                                                            __OSX_AVAILABLE_STARTING(__MAC_10_6,__IPHONE_2_0);
+                                                                            API_AVAILABLE(macos(10.6), ios(2.0), watchos(2.0), tvos(9.0));
 
 /*!
     @function       AudioComponentGetVersion
@@ -444,7 +444,7 @@
 extern OSStatus 
 AudioComponentGetVersion(   AudioComponent                      inComponent, 
                             UInt32 *                            outVersion)
-                                                                            __OSX_AVAILABLE_STARTING(__MAC_10_6,__IPHONE_2_0);
+                                                                            API_AVAILABLE(macos(10.6), ios(2.0), watchos(2.0), tvos(9.0));
 
 #if defined(__OBJC__) && !TARGET_OS_IPHONE
 @class NSImage;
@@ -464,7 +464,7 @@
 */
 extern NSImage * __nullable
 AudioComponentGetIcon(AudioComponent comp)
-                                                                            __OSX_AVAILABLE_STARTING(__MAC_10_11, __IPHONE_NA);
+                                                                            API_AVAILABLE(macos(10.11)) API_UNAVAILABLE(ios, watchos, tvos);
 #endif
 
 /*!
@@ -487,7 +487,7 @@
 extern OSStatus 
 AudioComponentInstanceNew(      AudioComponent                                inComponent,
                                 AudioComponentInstance __nullable * __nonnull outInstance)
-                                                                            __OSX_AVAILABLE_STARTING(__MAC_10_6,__IPHONE_2_0);
+                                                                            API_AVAILABLE(macos(10.6), ios(2.0), watchos(2.0), tvos(9.0));
 /*!
     @function       AudioComponentInstantiate
     @abstract       Creates an audio component instance, asynchronously.
@@ -508,7 +508,7 @@
 AudioComponentInstantiate(      AudioComponent                      inComponent,
                                 AudioComponentInstantiationOptions  inOptions,
                                 void (^inCompletionHandler)(AudioComponentInstance __nullable, OSStatus))
-                                                                            __OSX_AVAILABLE_STARTING(__MAC_10_11,__IPHONE_9_0);
+                                                                            API_AVAILABLE(macos(10.11), ios(9.0), watchos(2.0), tvos(9.0));
 
 /*!
     @function       AudioComponentInstanceDispose
@@ -521,7 +521,7 @@
 */
 extern OSStatus 
 AudioComponentInstanceDispose(  AudioComponentInstance          inInstance)
-                                                                            __OSX_AVAILABLE_STARTING(__MAC_10_6,__IPHONE_2_0);
+                                                                            API_AVAILABLE(macos(10.6), ios(2.0), watchos(2.0), tvos(9.0));
 
 /*!
     @function       AudioComponentInstanceGetComponent
@@ -538,7 +538,7 @@
 */
 extern AudioComponent 
 AudioComponentInstanceGetComponent (    AudioComponentInstance      inInstance)
-                                                                            __OSX_AVAILABLE_STARTING(__MAC_10_6,__IPHONE_2_0);
+                                                                            API_AVAILABLE(macos(10.6), ios(2.0), watchos(2.0), tvos(9.0));
 
 /*!
     @function       AudioComponentInstanceCanDo
@@ -553,7 +553,7 @@
 extern Boolean 
 AudioComponentInstanceCanDo (   AudioComponentInstance              inInstance, 
                                 SInt16                              inSelectorID)
-                                                                            __OSX_AVAILABLE_STARTING(__MAC_10_6,__IPHONE_3_0);
+                                                                            API_AVAILABLE(macos(10.6), ios(3.0), watchos(2.0), tvos(9.0));
 
 /*!
     @function       AudioComponentRegister
@@ -582,7 +582,7 @@
                             CFStringRef                         inName,
                             UInt32                              inVersion,
                             AudioComponentFactoryFunction       inFactory)
-                                                    __OSX_AVAILABLE_STARTING(__MAC_10_7,__IPHONE_5_0);
+                                                    API_AVAILABLE(macos(10.7), ios(5.0), watchos(2.0), tvos(9.0));
 
 /*!
     @function       AudioComponentCopyConfigurationInfo
@@ -600,7 +600,7 @@
 extern OSStatus
 AudioComponentCopyConfigurationInfo(    AudioComponent      inComponent,
                                         CFDictionaryRef __nullable * __nonnull outConfigurationInfo)
-                                                    __OSX_AVAILABLE_STARTING(__MAC_10_7,__IPHONE_NA);
+                                                    API_AVAILABLE(macos(10.7)) API_UNAVAILABLE(ios, watchos, tvos);
 
 /*!
 	 @enum		 AudioComponentValidationResult
@@ -652,7 +652,7 @@
 AudioComponentValidate( AudioComponent					inComponent,
 						CFDictionaryRef __nullable		inValidationParameters,
 						AudioComponentValidationResult *outValidationResult)
-													__OSX_AVAILABLE_STARTING(__MAC_10_7,__IPHONE_NA);
+                                                    API_AVAILABLE(macos(10.7)) API_UNAVAILABLE(ios, watchos, tvos);
 	
 /*!
 	@define		kAudioComponentValidationParameter_TimeOut
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AudioConverter.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AudioConverter.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AudioConverter.h	2018-02-26 20:52:23.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AudioConverter.h	2018-05-15 12:40:04.000000000 -0700
@@ -479,7 +479,7 @@
 extern OSStatus
 AudioConverterNew(      const AudioStreamBasicDescription * inSourceFormat,
                         const AudioStreamBasicDescription * inDestinationFormat,
-                        AudioConverterRef __nullable * __nonnull outAudioConverter)      __OSX_AVAILABLE_STARTING(__MAC_10_1,__IPHONE_2_0);
+                        AudioConverterRef __nullable * __nonnull outAudioConverter)      API_AVAILABLE(macos(10.1), ios(2.0), watchos(2.0), tvos(9.0));
 
 
 //-----------------------------------------------------------------------------
@@ -509,7 +509,7 @@
                             UInt32                              inNumberClassDescriptions,
                             const AudioClassDescription *       inClassDescriptions,
                             AudioConverterRef __nullable * __nonnull outAudioConverter)
-                                                                                __OSX_AVAILABLE_STARTING(__MAC_10_4,__IPHONE_2_0);
+                                                                                API_AVAILABLE(macos(10.4), ios(2.0), watchos(2.0), tvos(9.0));
 
 //-----------------------------------------------------------------------------
 /*!
@@ -521,7 +521,7 @@
     @result     An OSStatus result code.
 */
 extern OSStatus
-AudioConverterDispose(  AudioConverterRef   inAudioConverter)                   __OSX_AVAILABLE_STARTING(__MAC_10_1,__IPHONE_2_0);
+AudioConverterDispose(  AudioConverterRef   inAudioConverter)                   API_AVAILABLE(macos(10.1), ios(2.0), watchos(2.0), tvos(9.0));
 
 //-----------------------------------------------------------------------------
 /*!
@@ -539,7 +539,7 @@
 */
 
 extern OSStatus
-AudioConverterReset(    AudioConverterRef   inAudioConverter)                   __OSX_AVAILABLE_STARTING(__MAC_10_1,__IPHONE_2_0);
+AudioConverterReset(    AudioConverterRef   inAudioConverter)                   API_AVAILABLE(macos(10.1), ios(2.0), watchos(2.0), tvos(9.0));
 
 //-----------------------------------------------------------------------------
 /*!
@@ -560,7 +560,7 @@
 AudioConverterGetPropertyInfo(  AudioConverterRef           inAudioConverter,
                                 AudioConverterPropertyID    inPropertyID,
                                 UInt32 * __nullable         outSize,
-                                Boolean * __nullable        outWritable)        __OSX_AVAILABLE_STARTING(__MAC_10_1,__IPHONE_2_0);
+                                Boolean * __nullable        outWritable)        API_AVAILABLE(macos(10.1), ios(2.0), watchos(2.0), tvos(9.0));
 
 //-----------------------------------------------------------------------------
 /*!
@@ -582,7 +582,7 @@
 AudioConverterGetProperty(  AudioConverterRef           inAudioConverter,
                             AudioConverterPropertyID    inPropertyID,
                             UInt32 *                    ioPropertyDataSize,
-                            void *                      outPropertyData)        __OSX_AVAILABLE_STARTING(__MAC_10_1,__IPHONE_2_0);
+                            void *                      outPropertyData)        API_AVAILABLE(macos(10.1), ios(2.0), watchos(2.0), tvos(9.0));
 
 //-----------------------------------------------------------------------------
 /*!
@@ -603,7 +603,7 @@
 AudioConverterSetProperty(  AudioConverterRef           inAudioConverter,
                             AudioConverterPropertyID    inPropertyID,
                             UInt32                      inPropertyDataSize,
-                            const void *                inPropertyData)         __OSX_AVAILABLE_STARTING(__MAC_10_1,__IPHONE_2_0);
+                            const void *                inPropertyData)         API_AVAILABLE(macos(10.1), ios(2.0), watchos(2.0), tvos(9.0));
 
 //-----------------------------------------------------------------------------
 /*!
@@ -681,7 +681,7 @@
                             UInt32 *                        ioOutputDataSize,
                             void *                          outOutputData)
                             
-                                __OSX_AVAILABLE_BUT_DEPRECATED(__MAC_10_1,__MAC_10_5, __IPHONE_NA, __IPHONE_NA);
+                                API_DEPRECATED("no longer supported", macos(10.1, 10.5)) API_UNAVAILABLE(ios, watchos, tvos);
 
 //-----------------------------------------------------------------------------
 /*!
@@ -714,7 +714,7 @@
                                 UInt32                          inInputDataSize,
                                 const void *                    inInputData,
                                 UInt32 *                        ioOutputDataSize,
-                                void *                          outOutputData)  __OSX_AVAILABLE_STARTING(__MAC_10_1,__IPHONE_2_0);
+                                void *                          outOutputData)  API_AVAILABLE(macos(10.1), ios(2.0), watchos(2.0), tvos(9.0));
 
 //-----------------------------------------------------------------------------
 /*!
@@ -800,7 +800,7 @@
                                     UInt32 *                            ioOutputDataPacketSize,
                                     AudioBufferList *                   outOutputData,
                                     AudioStreamPacketDescription * __nullable outPacketDescription)
-                                                                                __OSX_AVAILABLE_STARTING(__MAC_10_2,__IPHONE_2_0);
+                                                                                API_AVAILABLE(macos(10.2), ios(2.0), watchos(2.0), tvos(9.0));
 
 
 //-----------------------------------------------------------------------------
@@ -829,7 +829,7 @@
                                     UInt32                          inNumberPCMFrames,
                                     const AudioBufferList *         inInputData,
                                     AudioBufferList *               outOutputData)
-                                                                                __OSX_AVAILABLE_STARTING(__MAC_10_7,__IPHONE_5_0);
+                                                                                API_AVAILABLE(macos(10.7), ios(5.0), watchos(2.0), tvos(9.0));
 
 #if defined(__cplusplus)
 }
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AudioFile.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AudioFile.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AudioFile.h	2018-02-26 20:52:23.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AudioFile.h	2018-05-15 12:40:04.000000000 -0700
@@ -538,7 +538,7 @@
                     AudioFileTypeID						inFileType,
                     const AudioStreamBasicDescription	*inFormat,
                     AudioFileFlags						inFlags,
-                    AudioFileID	__nullable * __nonnull	outAudioFile)		__OSX_AVAILABLE_STARTING(__MAC_10_5,__IPHONE_2_0);
+                    AudioFileID	__nullable * __nonnull	outAudioFile)		API_AVAILABLE(macos(10.5), ios(2.0), watchos(2.0), tvos(9.0));
 
 /*!
     @function				AudioFileOpenURL
@@ -558,7 +558,7 @@
 AudioFileOpenURL (	CFURLRef							inFileRef,
 					AudioFilePermissions				inPermissions,
 					AudioFileTypeID						inFileTypeHint,
-					AudioFileID	__nullable * __nonnull	outAudioFile)					__OSX_AVAILABLE_STARTING(__MAC_10_5,__IPHONE_2_0);
+					AudioFileID	__nullable * __nonnull	outAudioFile)					API_AVAILABLE(macos(10.5), ios(2.0), watchos(2.0), tvos(9.0));
 
 /*!
     @typedef	AudioFile_ReadProc
@@ -647,7 +647,7 @@
                         AudioFileTypeID						inFileType,
                         const AudioStreamBasicDescription	*inFormat,
                         AudioFileFlags						inFlags,
-                        AudioFileID	__nullable * __nonnull	outAudioFile)	__OSX_AVAILABLE_STARTING(__MAC_10_3,__IPHONE_2_0);
+                        AudioFileID	__nullable * __nonnull	outAudioFile)	API_AVAILABLE(macos(10.3), ios(2.0), watchos(2.0), tvos(9.0));
 
 
 /*!
@@ -676,7 +676,7 @@
 				AudioFile_GetSizeProc				inGetSizeFunc,
 				AudioFile_SetSizeProc __nullable	inSetSizeFunc,
                 AudioFileTypeID						inFileTypeHint,
-                AudioFileID	__nullable * __nonnull	outAudioFile)				__OSX_AVAILABLE_STARTING(__MAC_10_3,__IPHONE_2_0);
+                AudioFileID	__nullable * __nonnull	outAudioFile)				API_AVAILABLE(macos(10.3), ios(2.0), watchos(2.0), tvos(9.0));
 				
 
 /*!
@@ -686,7 +686,7 @@
     @result						returns noErr if successful.
 */
 extern OSStatus
-AudioFileClose	(AudioFileID		inAudioFile)							__OSX_AVAILABLE_STARTING(__MAC_10_2,__IPHONE_2_0);
+AudioFileClose	(AudioFileID		inAudioFile)							API_AVAILABLE(macos(10.2), ios(2.0), watchos(2.0), tvos(9.0));
 
 /*!
     @function	AudioFileOptimize
@@ -702,7 +702,7 @@
     @result						returns noErr if successful.
 */
 extern OSStatus	
-AudioFileOptimize (AudioFileID  	inAudioFile)							__OSX_AVAILABLE_STARTING(__MAC_10_2,__IPHONE_2_0);
+AudioFileOptimize (AudioFileID  	inAudioFile)							API_AVAILABLE(macos(10.2), ios(2.0), watchos(2.0), tvos(9.0));
 
 /*!
     @function	AudioFileReadBytes
@@ -722,7 +722,7 @@
                         Boolean			inUseCache,
                         SInt64			inStartingByte, 
                         UInt32			*ioNumBytes, 
-                        void			*outBuffer)							__OSX_AVAILABLE_STARTING(__MAC_10_2,__IPHONE_2_0);
+                        void			*outBuffer)							API_AVAILABLE(macos(10.2), ios(2.0), watchos(2.0), tvos(9.0));
 
 /*!
     @function				AudioFileWriteBytes
@@ -740,7 +740,7 @@
                         Boolean			inUseCache,
                         SInt64			inStartingByte, 
                         UInt32			*ioNumBytes, 
-                        const void		*inBuffer)							__OSX_AVAILABLE_STARTING(__MAC_10_2,__IPHONE_2_0);
+                        const void		*inBuffer)							API_AVAILABLE(macos(10.2), ios(2.0), watchos(2.0), tvos(9.0));
 
 /*!
     @function	AudioFileReadPacketData
@@ -777,7 +777,7 @@
                        		AudioStreamPacketDescription * __nullable outPacketDescriptions,
                        		SInt64							inStartingPacket, 
                        		UInt32 * 						ioNumPackets,
-                       		void * __nullable				outBuffer)			__OSX_AVAILABLE_STARTING(__MAC_10_6,__IPHONE_2_2);
+                       		void * __nullable				outBuffer)			API_AVAILABLE(macos(10.6), ios(2.2), watchos(2.0), tvos(9.0));
 
 /*!
     @function	AudioFileReadPackets
@@ -810,7 +810,7 @@
                         AudioStreamPacketDescription * __nullable outPacketDescriptions,
                         SInt64							inStartingPacket, 
                         UInt32 * 						ioNumPackets,
-                        void * __nullable				outBuffer)			__OSX_AVAILABLE_BUT_DEPRECATED(__MAC_10_2,__MAC_10_10, __IPHONE_2_0,__IPHONE_8_0);
+                        void * __nullable				outBuffer)			API_DEPRECATED("no longer supported", macos(10.2, 10.10), ios(2.0, 8.0)) API_PROHIBITED(watchos, tvos);
 
 
 /*!
@@ -836,7 +836,7 @@
                         const AudioStreamPacketDescription * __nullable inPacketDescriptions,
                         SInt64								inStartingPacket, 
                         UInt32								*ioNumPackets, 
-                        const void							*inBuffer)			__OSX_AVAILABLE_STARTING(__MAC_10_2,__IPHONE_2_0);
+                        const void							*inBuffer)			API_AVAILABLE(macos(10.2), ios(2.0), watchos(2.0), tvos(9.0));
 
 
 /*!
@@ -853,7 +853,7 @@
 extern OSStatus	
 AudioFileCountUserData (	AudioFileID			inAudioFile, 
 							UInt32				inUserDataID, 
-							UInt32				*outNumberItems)			__OSX_AVAILABLE_STARTING(__MAC_10_4,__IPHONE_2_0);
+							UInt32				*outNumberItems)			API_AVAILABLE(macos(10.4), ios(2.0), watchos(2.0), tvos(9.0));
 
 /*!
     @function	AudioFileGetUserDataSize
@@ -868,7 +868,7 @@
 AudioFileGetUserDataSize (	AudioFileID			inAudioFile, 
 							UInt32				inUserDataID, 
 							UInt32				inIndex, 
-							UInt32				*outUserDataSize)			__OSX_AVAILABLE_STARTING(__MAC_10_4,__IPHONE_2_0);
+							UInt32				*outUserDataSize)			API_AVAILABLE(macos(10.4), ios(2.0), watchos(2.0), tvos(9.0));
 
 /*!
     @function	AudioFileGetUserData
@@ -885,7 +885,7 @@
 						UInt32				inUserDataID, 
 						UInt32				inIndex, 
 						UInt32				*ioUserDataSize, 
-						void				*outUserData)					__OSX_AVAILABLE_STARTING(__MAC_10_4,__IPHONE_2_0);
+						void				*outUserData)					API_AVAILABLE(macos(10.4), ios(2.0), watchos(2.0), tvos(9.0));
 
 /*!
     @function	AudioFileSetUserData
@@ -903,7 +903,7 @@
 						UInt32				inUserDataID, 
 						UInt32				inIndex, 
 						UInt32				inUserDataSize, 
-						const void			*inUserData)					__OSX_AVAILABLE_STARTING(__MAC_10_4,__IPHONE_2_0);
+						const void			*inUserData)					API_AVAILABLE(macos(10.4), ios(2.0), watchos(2.0), tvos(9.0));
 
 
 /*!
@@ -918,7 +918,7 @@
 extern OSStatus	
 AudioFileRemoveUserData ( AudioFileID		inAudioFile, 
 						UInt32				inUserDataID, 
-						UInt32				inIndex)						__OSX_AVAILABLE_STARTING(__MAC_10_5,__IPHONE_2_0);
+						UInt32				inIndex)						API_AVAILABLE(macos(10.5), ios(2.0), watchos(2.0), tvos(9.0));
 
 
 //=============================================================================
@@ -1019,8 +1019,9 @@
 					For encoded data this property returns the bit depth of the source as an SInt32, if known.
 					The bit depth is expressed as a negative number if the source was floating point, e.g. -32 for float, -64 for double.
 	@constant	kAudioFilePropertyAlbumArtwork
-					returns a CFDataRef filled with the Album Art. Data will formatted as either JFIF (JPEG) or PNG (PNG) 
-					The caller is responsible for releasing the CFObject.
+					returns a CFDataRef filled with the Album Art or NULL. 
+					The caller is responsible for releasing a non-NULL CFDataRef.
+					In order to parse the contents of the data, CGImageSourceCreateWithData may be used.
     @constant	kAudioFilePropertyAudioTrackCount
                     a UInt32 that indicates the number of audio tracks contained in the file. (get property only)
     @constant	kAudioFilePropertyUseAudioTrack
@@ -1075,7 +1076,7 @@
 AudioFileGetPropertyInfo(		AudioFileID				inAudioFile,
                                 AudioFilePropertyID		inPropertyID,
                                 UInt32 * __nullable		outDataSize,
-                                UInt32 * __nullable		isWritable)			__OSX_AVAILABLE_STARTING(__MAC_10_2,__IPHONE_2_0);
+                                UInt32 * __nullable		isWritable)			API_AVAILABLE(macos(10.2), ios(2.0), watchos(2.0), tvos(9.0));
                                 
 /*!
     @function	AudioFileGetProperty
@@ -1090,7 +1091,7 @@
 AudioFileGetProperty(	AudioFileID				inAudioFile,
                         AudioFilePropertyID		inPropertyID,
                         UInt32					*ioDataSize,
-                        void					*outPropertyData)			__OSX_AVAILABLE_STARTING(__MAC_10_2,__IPHONE_2_0);
+                        void					*outPropertyData)			API_AVAILABLE(macos(10.2), ios(2.0), watchos(2.0), tvos(9.0));
                         
 /*!
     @function	AudioFileSetProperty
@@ -1105,7 +1106,7 @@
 AudioFileSetProperty(	AudioFileID				inAudioFile,
                         AudioFilePropertyID		inPropertyID,
                         UInt32					inDataSize,
-                        const void				*inPropertyData)			__OSX_AVAILABLE_STARTING(__MAC_10_2,__IPHONE_2_0);
+                        const void				*inPropertyData)			API_AVAILABLE(macos(10.2), ios(2.0), watchos(2.0), tvos(9.0));
 
 
 
@@ -1259,7 +1260,7 @@
 AudioFileGetGlobalInfoSize(		AudioFilePropertyID		inPropertyID,
                                 UInt32					inSpecifierSize,
                                 void * __nullable		inSpecifier,
-                                UInt32					*outDataSize)		__OSX_AVAILABLE_STARTING(__MAC_10_3,__IPHONE_2_0);
+                                UInt32					*outDataSize)		API_AVAILABLE(macos(10.3), ios(2.0), watchos(2.0), tvos(9.0));
                                 
 /*!
     @function	AudioFileGetGlobalInfo
@@ -1276,7 +1277,7 @@
 								UInt32					inSpecifierSize,
                                 void * __nullable		inSpecifier,
                     		    UInt32					*ioDataSize,
-                    		    void					*outPropertyData)	__OSX_AVAILABLE_STARTING(__MAC_10_3,__IPHONE_2_0);
+                    		    void					*outPropertyData)	API_AVAILABLE(macos(10.3), ios(2.0), watchos(2.0), tvos(9.0));
 
 #pragma mark - Deprecated
 	
@@ -1305,7 +1306,7 @@
                     const AudioStreamBasicDescription	*inFormat,
                     AudioFileFlags						inFlags,
                     struct FSRef						*outNewFileRef,
-                    AudioFileID	__nullable * __nonnull	outAudioFile)		__OSX_AVAILABLE_BUT_DEPRECATED(__MAC_10_2,__MAC_10_6,__IPHONE_NA,__IPHONE_NA);
+                    AudioFileID	__nullable * __nonnull	outAudioFile)		API_DEPRECATED("no longer supported", macos(10.2, 10.6)) API_UNAVAILABLE(ios, watchos, tvos);
 
 /*!
     @function				AudioFileInitialize
@@ -1327,7 +1328,7 @@
                         AudioFileTypeID						inFileType,
                         const AudioStreamBasicDescription	*inFormat,
                         AudioFileFlags						inFlags,
-                        AudioFileID	__nullable * __nonnull	outAudioFile)	__OSX_AVAILABLE_BUT_DEPRECATED(__MAC_10_2,__MAC_10_6,__IPHONE_NA,__IPHONE_NA);
+                        AudioFileID	__nullable * __nonnull	outAudioFile)	API_DEPRECATED("no longer supported", macos(10.2, 10.6)) API_UNAVAILABLE(ios, watchos, tvos);
 
 /*!
     @function				AudioFileOpen
@@ -1348,7 +1349,7 @@
 AudioFileOpen (	const struct FSRef		*inFileRef,
                 AudioFilePermissions	inPermissions,
                 AudioFileTypeID			inFileTypeHint,
-                AudioFileID	__nullable * __nonnull	outAudioFile)			__OSX_AVAILABLE_BUT_DEPRECATED(__MAC_10_2,__MAC_10_6,__IPHONE_NA,__IPHONE_NA);
+                AudioFileID	__nullable * __nonnull	outAudioFile)			API_DEPRECATED("no longer supported", macos(10.2, 10.6)) API_UNAVAILABLE(ios, watchos, tvos);
 
 	
 #if defined(__cplusplus)
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AudioFileComponent.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AudioFileComponent.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AudioFileComponent.h	2018-02-26 20:52:23.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AudioFileComponent.h	2018-05-15 12:40:04.000000000 -0700
@@ -73,7 +73,7 @@
 							AudioFileComponent					inComponent,
 							CFURLRef							inFileRef,
 							const AudioStreamBasicDescription	*inFormat,
-							UInt32								inFlags)		__OSX_AVAILABLE_STARTING(__MAC_10_5,__IPHONE_NA);
+							UInt32								inFlags)		API_AVAILABLE(macos(10.5)) API_UNAVAILABLE(ios, watchos, tvos);
 
 /*!
     @function				AudioFileComponentOpenURL
@@ -90,7 +90,7 @@
 					AudioFileComponent			inComponent,
 					CFURLRef					inFileRef, 
 					SInt8						inPermissions, 
-					int							inFileDescriptor)				__OSX_AVAILABLE_STARTING(__MAC_10_5,__IPHONE_NA);
+					int							inFileDescriptor)				API_AVAILABLE(macos(10.5)) API_UNAVAILABLE(ios, watchos, tvos);
 
 /*!
     @function	AudioFileComponentOpenWithCallbacks
@@ -110,7 +110,7 @@
 								AudioFile_ReadProc					inReadFunc, 
 								AudioFile_WriteProc					inWriteFunc, 
 								AudioFile_GetSizeProc				inGetSizeFunc,
-								AudioFile_SetSizeProc				inSetSizeFunc)	__OSX_AVAILABLE_STARTING(__MAC_10_4,__IPHONE_NA);
+								AudioFile_SetSizeProc				inSetSizeFunc)	API_AVAILABLE(macos(10.4)) API_UNAVAILABLE(ios, watchos, tvos);
 
 /*!
     @function	AudioFileComponentInitializeWithCallbacks
@@ -137,7 +137,7 @@
 								AudioFile_SetSizeProc				inSetSizeFunc,
 								UInt32								inFileType,
 								const AudioStreamBasicDescription	*inFormat,
-								UInt32								inFlags)		__OSX_AVAILABLE_STARTING(__MAC_10_4,__IPHONE_NA);
+								UInt32								inFlags)		API_AVAILABLE(macos(10.4)) API_UNAVAILABLE(ios, watchos, tvos);
 
 
 /*!
@@ -148,7 +148,7 @@
 */
 extern OSStatus 
 AudioFileComponentCloseFile(
-								AudioFileComponent					inComponent)	__OSX_AVAILABLE_STARTING(__MAC_10_4,__IPHONE_NA);
+								AudioFileComponent					inComponent)	API_AVAILABLE(macos(10.4)) API_UNAVAILABLE(ios, watchos, tvos);
 				
 /*!
     @function	AudioFileComponentOptimize
@@ -158,7 +158,7 @@
 */
 extern OSStatus 
 AudioFileComponentOptimize(
-								AudioFileComponent					inComponent)	__OSX_AVAILABLE_STARTING(__MAC_10_4,__IPHONE_NA);
+								AudioFileComponent					inComponent)	API_AVAILABLE(macos(10.4)) API_UNAVAILABLE(ios, watchos, tvos);
 				
 /*!
     @function	AudioFileComponentReadBytes
@@ -179,7 +179,7 @@
 								Boolean							inUseCache,
 								SInt64							inStartingByte, 
 								UInt32							*ioNumBytes, 
-								void							*outBuffer)		__OSX_AVAILABLE_STARTING(__MAC_10_4,__IPHONE_NA);
+								void							*outBuffer)		API_AVAILABLE(macos(10.4)) API_UNAVAILABLE(ios, watchos, tvos);
 						
 /*!
     @function				AudioFileComponentWriteBytes
@@ -198,7 +198,7 @@
 								Boolean							inUseCache,
 								SInt64							inStartingByte, 
 								UInt32							*ioNumBytes, 
-								const void						*inBuffer)		__OSX_AVAILABLE_STARTING(__MAC_10_4,__IPHONE_NA);
+								const void						*inBuffer)		API_AVAILABLE(macos(10.4)) API_UNAVAILABLE(ios, watchos, tvos);
 						
 /*!
     @function	AudioFileComponentReadPackets
@@ -228,7 +228,7 @@
 								AudioStreamPacketDescription * __nullable outPacketDescriptions,
 								SInt64							inStartingPacket, 
 								UInt32  						*ioNumPackets, 
-								void							*outBuffer)		__OSX_AVAILABLE_STARTING(__MAC_10_4,__IPHONE_NA);
+								void							*outBuffer)		API_AVAILABLE(macos(10.4)) API_UNAVAILABLE(ios, watchos, tvos);
 									
 
 /*!
@@ -263,7 +263,7 @@
 								AudioStreamPacketDescription * __nullable outPacketDescriptions,
 								SInt64							inStartingPacket, 
 								UInt32  						*ioNumPackets, 
-								void							*outBuffer)		__OSX_AVAILABLE_STARTING(__MAC_10_4,__IPHONE_NA);
+								void							*outBuffer)		API_AVAILABLE(macos(10.4)) API_UNAVAILABLE(ios, watchos, tvos);
 									
 /*!
     @function	AudioFileComponentWritePackets
@@ -289,7 +289,7 @@
 								const AudioStreamPacketDescription * __nullable inPacketDescriptions,
 								SInt64								inStartingPacket, 
 								UInt32								*ioNumPackets, 
-								const void							*inBuffer)	__OSX_AVAILABLE_STARTING(__MAC_10_4,__IPHONE_NA);
+								const void							*inBuffer)	API_AVAILABLE(macos(10.4)) API_UNAVAILABLE(ios, watchos, tvos);
 
 
 /*!
@@ -307,7 +307,7 @@
 								AudioFileComponent				inComponent,
 								AudioFileComponentPropertyID	inPropertyID,
 								UInt32 * __nullable				outPropertySize,
-								UInt32 * __nullable				outWritable)	__OSX_AVAILABLE_STARTING(__MAC_10_4,__IPHONE_NA);
+								UInt32 * __nullable				outWritable)	API_AVAILABLE(macos(10.4)) API_UNAVAILABLE(ios, watchos, tvos);
 
 
 /*!
@@ -324,7 +324,7 @@
 								AudioFileComponent				inComponent,
 								AudioFileComponentPropertyID	inPropertyID,
 								UInt32							*ioPropertyDataSize,
-								void							*outPropertyData)	__OSX_AVAILABLE_STARTING(__MAC_10_4,__IPHONE_NA);
+								void							*outPropertyData)	API_AVAILABLE(macos(10.4)) API_UNAVAILABLE(ios, watchos, tvos);
 
 /*!
     @function	AudioFileComponentSetProperty
@@ -340,7 +340,7 @@
 								AudioFileComponent				inComponent,
 								AudioFileComponentPropertyID	inPropertyID,
 								UInt32							inPropertyDataSize,
-								const void						*inPropertyData)	__OSX_AVAILABLE_STARTING(__MAC_10_4,__IPHONE_NA);
+								const void						*inPropertyData)	API_AVAILABLE(macos(10.4)) API_UNAVAILABLE(ios, watchos, tvos);
 
 
 /*!
@@ -358,7 +358,7 @@
 AudioFileComponentCountUserData(	
 								AudioFileComponent				inComponent,
 								UInt32							inUserDataID,
-								UInt32							*outNumberItems)	__OSX_AVAILABLE_STARTING(__MAC_10_4,__IPHONE_NA);
+								UInt32							*outNumberItems)	API_AVAILABLE(macos(10.4)) API_UNAVAILABLE(ios, watchos, tvos);
 
 /*!
     @function	AudioFileComponentGetUserDataSize
@@ -374,7 +374,7 @@
 								AudioFileComponent				inComponent,
 								UInt32							inUserDataID,
 								UInt32							inIndex,
-								UInt32							*outUserDataSize)	__OSX_AVAILABLE_STARTING(__MAC_10_4,__IPHONE_NA);
+								UInt32							*outUserDataSize)	API_AVAILABLE(macos(10.4)) API_UNAVAILABLE(ios, watchos, tvos);
 
 /*!
     @function	AudioFileGetUserData
@@ -392,7 +392,7 @@
 								UInt32							inUserDataID,
 								UInt32							inIndex,
 								UInt32							*ioUserDataSize,
-								void							*outUserData)	__OSX_AVAILABLE_STARTING(__MAC_10_4,__IPHONE_NA);
+								void							*outUserData)	API_AVAILABLE(macos(10.4)) API_UNAVAILABLE(ios, watchos, tvos);
 
 /*!
     @function	AudioFileComponentSetUserData
@@ -411,7 +411,7 @@
 								UInt32							inUserDataID,
 								UInt32							inIndex,
 								UInt32							inUserDataSize,
-								const void						*inUserData)	__OSX_AVAILABLE_STARTING(__MAC_10_4,__IPHONE_NA);
+								const void						*inUserData)	API_AVAILABLE(macos(10.4)) API_UNAVAILABLE(ios, watchos, tvos);
 
 
 /*!
@@ -426,7 +426,7 @@
 AudioFileComponentRemoveUserData(	
 								AudioFileComponent				inComponent,
 								UInt32							inUserDataID,
-								UInt32							inIndex)		__OSX_AVAILABLE_STARTING(__MAC_10_5,__IPHONE_NA);
+								UInt32							inIndex)		API_AVAILABLE(macos(10.5)) API_UNAVAILABLE(ios, watchos, tvos);
 
 //=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-
 //	The following calls are not made on AudioFile instances.
@@ -444,7 +444,7 @@
 AudioFileComponentExtensionIsThisFormat(	
 								AudioFileComponent				inComponent,
 								CFStringRef 					inExtension,
-								UInt32							*outResult)		__OSX_AVAILABLE_STARTING(__MAC_10_4,__IPHONE_NA);
+								UInt32							*outResult)		API_AVAILABLE(macos(10.4)) API_UNAVAILABLE(ios, watchos, tvos);
 
 
 /*!
@@ -461,7 +461,7 @@
 								AudioFileComponent				inComponent,
 								UInt32							inDataByteSize,
 								const void*						inData,
-								UInt32							*outResult)		__OSX_AVAILABLE_STARTING(__MAC_10_4,__IPHONE_NA);
+								UInt32							*outResult)		API_AVAILABLE(macos(10.4)) API_UNAVAILABLE(ios, watchos, tvos);
 
 
 //=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-
@@ -480,7 +480,7 @@
 AudioFileComponentFileIsThisFormat(	
 								AudioFileComponent				inComponent,
 								SInt16							inFileRefNum,
-								UInt32							*outResult)		__OSX_AVAILABLE_BUT_DEPRECATED(__MAC_10_4,__MAC_10_5, __IPHONE_NA, __IPHONE_NA); 
+								UInt32							*outResult)		API_DEPRECATED("no longer supported", macos(10.4, 10.5)) API_UNAVAILABLE(ios, watchos, tvos); 
 	
 /*!
     @function	AudioFileComponentDataIsThisFormat
@@ -502,7 +502,7 @@
 								AudioFile_WriteProc	__nullable	inWriteFunc,
 								AudioFile_GetSizeProc __nullable inGetSizeFunc,
 								AudioFile_SetSizeProc __nullable inSetSizeFunc,
-								UInt32							*outResult)		__OSX_AVAILABLE_BUT_DEPRECATED(__MAC_10_4,__MAC_10_5, __IPHONE_NA, __IPHONE_NA); 
+								UInt32							*outResult)		API_DEPRECATED("no longer supported", macos(10.4, 10.5)) API_UNAVAILABLE(ios, watchos, tvos); 
 
 
 //=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-=-
@@ -527,7 +527,7 @@
 								AudioFileComponentPropertyID	inPropertyID,
 								UInt32							inSpecifierSize,
 								const void * __nullable			inSpecifier,
-								UInt32							*outPropertySize)	__OSX_AVAILABLE_STARTING(__MAC_10_4,__IPHONE_NA);
+								UInt32							*outPropertySize)	API_AVAILABLE(macos(10.4)) API_UNAVAILABLE(ios, watchos, tvos);
 
 /*!
     @function	AudioFileComponentGetGlobalInfo
@@ -547,7 +547,7 @@
 								UInt32							inSpecifierSize,
 								const void * __nullable			inSpecifier,
 								UInt32							*ioPropertyDataSize,
-								void							*outPropertyData)	__OSX_AVAILABLE_STARTING(__MAC_10_4,__IPHONE_NA);
+								void							*outPropertyData)	API_AVAILABLE(macos(10.4)) API_UNAVAILABLE(ios, watchos, tvos);
 
 //==================================================================================================
 //	Properties for AudioFileComponentGetGlobalInfo. 
@@ -741,7 +741,7 @@
 	GetUserDataSizeFDF  mGetUserDataSizeFDF;
 	GetUserDataFDF		mGetUserDataFDF;
 	SetUserDataFDF		mSetUserDataFDF;
-} AudioFileFDFTable __OSX_AVAILABLE_BUT_DEPRECATED(__MAC_10_4,__MAC_10_7,__IPHONE_NA,__IPHONE_NA);
+} AudioFileFDFTable API_DEPRECATED("no longer supported", macos(10.4, 10.7)) API_UNAVAILABLE(ios, watchos, tvos);
 
 typedef struct AudioFileFDFTableExtended
 {
@@ -761,7 +761,7 @@
 	SetUserDataFDF		mSetUserDataFDF;
 
 	ReadPacketDataFDF	mReadPacketDataFDF;
-} AudioFileFDFTableExtended __OSX_AVAILABLE_BUT_DEPRECATED(__MAC_10_4,__MAC_10_7,__IPHONE_NA,__IPHONE_NA);
+} AudioFileFDFTableExtended API_DEPRECATED("no longer supported", macos(10.4, 10.7)) API_UNAVAILABLE(ios, watchos, tvos);
 
 /*!
 	@functiongroup Deprecated AFComponent
@@ -789,7 +789,7 @@
 								CFStringRef							inFileName,
 								const AudioStreamBasicDescription	*inFormat,
 								UInt32								inFlags,
-								struct FSRef						*outNewFileRef)		__OSX_AVAILABLE_BUT_DEPRECATED(__MAC_10_4,__MAC_10_6,__IPHONE_NA,__IPHONE_NA);
+								struct FSRef						*outNewFileRef)		API_DEPRECATED("no longer supported", macos(10.4, 10.6)) API_UNAVAILABLE(ios, watchos, tvos);
                                 
 
 /*!
@@ -807,7 +807,7 @@
 								AudioFileComponent					inComponent,
 								const struct FSRef					*inFileRef,
 								const AudioStreamBasicDescription	*inFormat,
-								UInt32								inFlags)		__OSX_AVAILABLE_BUT_DEPRECATED(__MAC_10_4,__MAC_10_6,__IPHONE_NA,__IPHONE_NA);
+								UInt32								inFlags)		API_DEPRECATED("no longer supported", macos(10.4, 10.6)) API_UNAVAILABLE(ios, watchos, tvos);
 							
 /*!
     @function	AudioFileComponentOpenFile
@@ -824,7 +824,7 @@
 								AudioFileComponent					inComponent,
 								const struct FSRef					*inFileRef, 
 								SInt8  								inPermissions,
-								SInt16								inRefNum)		__OSX_AVAILABLE_BUT_DEPRECATED(__MAC_10_4,__MAC_10_6,__IPHONE_NA,__IPHONE_NA);
+								SInt16								inRefNum)		API_DEPRECATED("no longer supported", macos(10.4, 10.6)) API_UNAVAILABLE(ios, watchos, tvos);
 
 #if defined(__cplusplus)
 }
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AudioFileStream.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AudioFileStream.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AudioFileStream.h	2018-04-25 16:35:52.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AudioFileStream.h	2018-05-31 01:40:57.000000000 -0700
@@ -298,7 +298,7 @@
 							AudioFileStream_PacketsProc				inPacketsProc,
                 			AudioFileTypeID							inFileTypeHint,
                 			AudioFileStreamID __nullable * __nonnull outAudioFileStream)
-																		__OSX_AVAILABLE_STARTING(__MAC_10_5,__IPHONE_2_0);
+																		API_AVAILABLE(macos(10.5), ios(2.0), watchos(2.0), tvos(9.0));
 
 
 /*!
@@ -325,7 +325,7 @@
 								UInt32							inDataByteSize,
 								const void * __nullable			inData,
 								AudioFileStreamParseFlags		inFlags)
-																		__OSX_AVAILABLE_STARTING(__MAC_10_5,__IPHONE_2_0);
+																		API_AVAILABLE(macos(10.5), ios(2.0), watchos(2.0), tvos(9.0));
 
 /*!
 	@function		AudioFileStreamSeek
@@ -354,7 +354,7 @@
 								SInt64							inPacketOffset,
 								SInt64 *						outDataByteOffset,
 								AudioFileStreamSeekFlags *		ioFlags)
-																		__OSX_AVAILABLE_STARTING(__MAC_10_5,__IPHONE_2_0);
+																		API_AVAILABLE(macos(10.5), ios(2.0), watchos(2.0), tvos(9.0));
 
 /*!
 	@function		AudioFileStreamGetPropertyInfo
@@ -379,7 +379,7 @@
 								AudioFileStreamPropertyID		inPropertyID,
 								UInt32 * __nullable				outPropertyDataSize,
 								Boolean * __nullable			outWritable)
-																		__OSX_AVAILABLE_STARTING(__MAC_10_5,__IPHONE_2_0);
+																		API_AVAILABLE(macos(10.5), ios(2.0), watchos(2.0), tvos(9.0));
 
 
 /*!
@@ -405,7 +405,7 @@
 							AudioFileStreamPropertyID			inPropertyID,
 							UInt32 *							ioPropertyDataSize,
 							void *								outPropertyData)		
-																		__OSX_AVAILABLE_STARTING(__MAC_10_5,__IPHONE_2_0);
+																		API_AVAILABLE(macos(10.5), ios(2.0), watchos(2.0), tvos(9.0));
 
 /*!
 	@function		AudioFileStreamSetProperty
@@ -429,7 +429,7 @@
 							AudioFileStreamPropertyID			inPropertyID,
 							UInt32								inPropertyDataSize,
 							const void *						inPropertyData)		
-																		__OSX_AVAILABLE_STARTING(__MAC_10_5,__IPHONE_2_0);
+																		API_AVAILABLE(macos(10.5), ios(2.0), watchos(2.0), tvos(9.0));
 
 /*!
 	@function		AudioFileStreamClose
@@ -441,7 +441,7 @@
 */
 extern OSStatus
 AudioFileStreamClose(			AudioFileStreamID				inAudioFileStream)										
-																		__OSX_AVAILABLE_STARTING(__MAC_10_5,__IPHONE_2_0);
+																		API_AVAILABLE(macos(10.5), ios(2.0), watchos(2.0), tvos(9.0));
 
 
 #if defined(__cplusplus)
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AudioFormat.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AudioFormat.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AudioFormat.h	2018-02-26 20:52:23.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AudioFormat.h	2018-05-15 12:40:04.000000000 -0700
@@ -451,7 +451,7 @@
 AudioFormatGetPropertyInfo(	AudioFormatPropertyID	inPropertyID,
 							UInt32					inSpecifierSize,
 							const void * __nullable	inSpecifier,
-							UInt32 *				outPropertyDataSize)	__OSX_AVAILABLE_STARTING(__MAC_10_3,__IPHONE_2_0);
+							UInt32 *				outPropertyDataSize)	API_AVAILABLE(macos(10.3), ios(2.0), watchos(2.0), tvos(9.0));
 
 /*!
     @function	AudioFormatGetProperty
@@ -469,7 +469,7 @@
 						UInt32					inSpecifierSize,
 						const void * __nullable	inSpecifier,
 						UInt32 * __nullable		ioPropertyDataSize,
-						void * __nullable		outPropertyData)			__OSX_AVAILABLE_STARTING(__MAC_10_3,__IPHONE_2_0);
+						void * __nullable		outPropertyData)			API_AVAILABLE(macos(10.3), ios(2.0), watchos(2.0), tvos(9.0));
 
 
 //-----------------------------------------------------------------------------
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AudioHardwareService.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AudioHardwareService.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AudioHardwareService.h	2018-02-26 20:52:23.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AudioHardwareService.h	2018-05-15 12:40:04.000000000 -0700
@@ -86,7 +86,7 @@
 extern Boolean
 AudioHardwareServiceHasProperty(    AudioObjectID                       inObjectID,
                                     const AudioObjectPropertyAddress*   inAddress)                  
-                                                            __OSX_AVAILABLE_BUT_DEPRECATED(__MAC_10_5,__MAC_10_11, __IPHONE_NA, __IPHONE_NA);
+                                                            API_DEPRECATED("no longer supported", macos(10.5, 10.11)) API_UNAVAILABLE(ios, watchos, tvos);
 
 /*!
     @function       AudioHardwareServiceIsPropertySettable
@@ -104,7 +104,7 @@
 AudioHardwareServiceIsPropertySettable( AudioObjectID                       inObjectID,
                                         const AudioObjectPropertyAddress*   inAddress,
                                         Boolean*                            outIsSettable)          
-                                                            __OSX_AVAILABLE_BUT_DEPRECATED(__MAC_10_5,__MAC_10_11, __IPHONE_NA, __IPHONE_NA);
+                                                            API_DEPRECATED("no longer supported", macos(10.5, 10.11)) API_UNAVAILABLE(ios, watchos, tvos);
 
 /*!
     @function       AudioHardwareServiceGetPropertyDataSize
@@ -131,7 +131,7 @@
                                             UInt32                              inQualifierDataSize,
                                             const void*                         inQualifierData,
                                             UInt32*                             outDataSize)        
-                                                            __OSX_AVAILABLE_BUT_DEPRECATED(__MAC_10_5,__MAC_10_11, __IPHONE_NA, __IPHONE_NA);
+                                                            API_DEPRECATED("no longer supported", macos(10.5, 10.11)) API_UNAVAILABLE(ios, watchos, tvos);
 
 /*!
     @function       AudioHardwareServiceGetPropertyData
@@ -164,7 +164,7 @@
                                         const void*                         inQualifierData,
                                         UInt32*                             ioDataSize,
                                         void*                               outData)                
-                                                        __OSX_AVAILABLE_BUT_DEPRECATED(__MAC_10_5,__MAC_10_11, __IPHONE_NA, __IPHONE_NA);
+                                                        API_DEPRECATED("no longer supported", macos(10.5, 10.11)) API_UNAVAILABLE(ios, watchos, tvos);
 
 /*!
     @function       AudioHardwareServiceSetPropertyData
@@ -198,7 +198,7 @@
                                         const void*                         inQualifierData,
                                         UInt32                              inDataSize,
                                         const void*                         inData)                 
-                                                        __OSX_AVAILABLE_BUT_DEPRECATED(__MAC_10_5,__MAC_10_11, __IPHONE_NA, __IPHONE_NA);
+                                                        API_DEPRECATED("no longer supported", macos(10.5, 10.11)) API_UNAVAILABLE(ios, watchos, tvos);
 
 /*!
     @function       AudioHardwareServiceAddPropertyListener
@@ -220,7 +220,7 @@
                                             const AudioObjectPropertyAddress*   inAddress,
                                             AudioObjectPropertyListenerProc     inListener,
                                             void*                               inClientData)       
-                                                        __OSX_AVAILABLE_BUT_DEPRECATED(__MAC_10_5,__MAC_10_11, __IPHONE_NA, __IPHONE_NA);
+                                                        API_DEPRECATED("no longer supported", macos(10.5, 10.11)) API_UNAVAILABLE(ios, watchos, tvos);
 
 /*!
     @function       AudioHardwareServiceRemovePropertyListener
@@ -242,7 +242,7 @@
                                             const AudioObjectPropertyAddress*   inAddress,
                                             AudioObjectPropertyListenerProc     inListener,
                                             void*                               inClientData)       
-                                                        __OSX_AVAILABLE_BUT_DEPRECATED(__MAC_10_5,__MAC_10_11, __IPHONE_NA, __IPHONE_NA);
+                                                        API_DEPRECATED("no longer supported", macos(10.5, 10.11)) API_UNAVAILABLE(ios, watchos, tvos);
 
 #if defined(__cplusplus)
 }
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AudioOutputUnit.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AudioOutputUnit.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AudioOutputUnit.h	2018-02-26 20:50:54.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AudioOutputUnit.h	2018-05-15 12:40:04.000000000 -0700
@@ -25,10 +25,10 @@
 //	Start/stop methods for output units
 //-----------------------------------------------------------------------------
 extern OSStatus
-AudioOutputUnitStart(	AudioUnit	ci)											__OSX_AVAILABLE_STARTING(__MAC_10_0,__IPHONE_2_0);
+AudioOutputUnitStart(	AudioUnit	ci)											API_AVAILABLE(macos(10.0), ios(2.0), watchos(2.0), tvos(9.0));
 
 extern OSStatus
-AudioOutputUnitStop(	AudioUnit	ci)											__OSX_AVAILABLE_STARTING(__MAC_10_0,__IPHONE_2_0);
+AudioOutputUnitStop(	AudioUnit	ci)											API_AVAILABLE(macos(10.0), ios(2.0), watchos(2.0), tvos(9.0));
 
 //-----------------------------------------------------------------------------
 //	Selectors for component and audio plugin calls
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AudioQueue.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AudioQueue.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AudioQueue.h	2018-02-26 20:52:23.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AudioQueue.h	2018-05-15 12:40:05.000000000 -0700
@@ -785,7 +785,7 @@
                                     CFRunLoopRef __nullable         inCallbackRunLoop,
                                     CFStringRef __nullable          inCallbackRunLoopMode,
                                     UInt32                          inFlags,
-                                    AudioQueueRef __nullable * __nonnull outAQ)          __OSX_AVAILABLE_STARTING(__MAC_10_5,__IPHONE_2_0);
+                                    AudioQueueRef __nullable * __nonnull outAQ)          API_AVAILABLE(macos(10.5), ios(2.0), watchos(2.0), tvos(9.0));
 
 
 /*!
@@ -831,7 +831,7 @@
                                     CFRunLoopRef __nullable         inCallbackRunLoop,
                                     CFStringRef __nullable          inCallbackRunLoopMode,
                                     UInt32                          inFlags,
-                                    AudioQueueRef __nullable * __nonnull outAQ)          __OSX_AVAILABLE_STARTING(__MAC_10_5,__IPHONE_2_0);
+                                    AudioQueueRef __nullable * __nonnull outAQ)          API_AVAILABLE(macos(10.5), ios(2.0), watchos(2.0), tvos(9.0));
 
 #if defined(__BLOCKS__)
 /*!
@@ -922,7 +922,7 @@
 */
 extern OSStatus
 AudioQueueDispose(                  AudioQueueRef           inAQ, 
-                                    Boolean                 inImmediate)            __OSX_AVAILABLE_STARTING(__MAC_10_5,__IPHONE_2_0);
+                                    Boolean                 inImmediate)            API_AVAILABLE(macos(10.5), ios(2.0), watchos(2.0), tvos(9.0));
 
 #pragma mark -
 #pragma mark Buffer Management
@@ -951,7 +951,7 @@
 extern OSStatus
 AudioQueueAllocateBuffer(           AudioQueueRef           inAQ,
                                     UInt32                  inBufferByteSize,
-                                    AudioQueueBufferRef __nullable * __nonnull outBuffer)              __OSX_AVAILABLE_STARTING(__MAC_10_5,__IPHONE_2_0);
+                                    AudioQueueBufferRef __nullable * __nonnull outBuffer)              API_AVAILABLE(macos(10.5), ios(2.0), watchos(2.0), tvos(9.0));
 
 /*!
     @function   AudioQueueAllocateBufferWithPacketDescriptions
@@ -978,7 +978,7 @@
                                     AudioQueueRef           inAQ,
                                     UInt32                  inBufferByteSize,
                                     UInt32                  inNumberPacketDescriptions,
-                                    AudioQueueBufferRef __nullable * __nonnull outBuffer)              __OSX_AVAILABLE_STARTING(__MAC_10_6,__IPHONE_2_0);
+                                    AudioQueueBufferRef __nullable * __nonnull outBuffer)              API_AVAILABLE(macos(10.6), ios(2.0), watchos(2.0), tvos(9.0));
 
 /*!
     @function   AudioQueueFreeBuffer
@@ -997,7 +997,7 @@
 */
 extern OSStatus
 AudioQueueFreeBuffer(               AudioQueueRef           inAQ,
-                                    AudioQueueBufferRef     inBuffer)           __OSX_AVAILABLE_STARTING(__MAC_10_5,__IPHONE_2_0);
+                                    AudioQueueBufferRef     inBuffer)           API_AVAILABLE(macos(10.5), ios(2.0), watchos(2.0), tvos(9.0));
 
 
 
@@ -1031,7 +1031,7 @@
 AudioQueueEnqueueBuffer(            AudioQueueRef                       inAQ,
                                     AudioQueueBufferRef                 inBuffer,
                                     UInt32                              inNumPacketDescs,
-                                    const AudioStreamPacketDescription * __nullable inPacketDescs)      __OSX_AVAILABLE_STARTING(__MAC_10_5,__IPHONE_2_0);
+                                    const AudioStreamPacketDescription * __nullable inPacketDescs)      API_AVAILABLE(macos(10.5), ios(2.0), watchos(2.0), tvos(9.0));
 
 /*!
     @function   AudioQueueEnqueueBufferWithParameters
@@ -1104,7 +1104,7 @@
                                     UInt32                                       inNumParamValues,
                                     const AudioQueueParameterEvent * __nullable  inParamValues,
                                     const AudioTimeStamp * __nullable            inStartTime,
-                                    AudioTimeStamp * __nullable                  outActualStartTime)     __OSX_AVAILABLE_STARTING(__MAC_10_5,__IPHONE_2_0);
+                                    AudioTimeStamp * __nullable                  outActualStartTime)     API_AVAILABLE(macos(10.5), ios(2.0), watchos(2.0), tvos(9.0));
 
 #pragma mark -
 #pragma mark Queue Control
@@ -1127,7 +1127,7 @@
 */
 extern OSStatus
 AudioQueueStart(                    AudioQueueRef                     inAQ,
-                                    const AudioTimeStamp * __nullable inStartTime)        __OSX_AVAILABLE_STARTING(__MAC_10_5,__IPHONE_2_0);
+                                    const AudioTimeStamp * __nullable inStartTime)        API_AVAILABLE(macos(10.5), ios(2.0), watchos(2.0), tvos(9.0));
 
 /*!
     @function   AudioQueuePrime
@@ -1157,7 +1157,7 @@
 extern OSStatus
 AudioQueuePrime(                    AudioQueueRef           inAQ,
                                     UInt32                  inNumberOfFramesToPrepare,
-                                    UInt32 * __nullable     outNumberOfFramesPrepared)  __OSX_AVAILABLE_STARTING(__MAC_10_5,__IPHONE_2_0);
+                                    UInt32 * __nullable     outNumberOfFramesPrepared)  API_AVAILABLE(macos(10.5), ios(2.0), watchos(2.0), tvos(9.0));
 
 /*!
     @function   AudioQueueStop
@@ -1186,7 +1186,7 @@
 */
 extern OSStatus
 AudioQueueStop(                     AudioQueueRef           inAQ,
-                                    Boolean                 inImmediate)            __OSX_AVAILABLE_STARTING(__MAC_10_5,__IPHONE_2_0);
+                                    Boolean                 inImmediate)            API_AVAILABLE(macos(10.5), ios(2.0), watchos(2.0), tvos(9.0));
 
 /*!
     @function   AudioQueuePause
@@ -1199,7 +1199,7 @@
     @result     An OSStatus result code.
 */
 extern OSStatus
-AudioQueuePause(                    AudioQueueRef           inAQ)       __OSX_AVAILABLE_STARTING(__MAC_10_5,__IPHONE_2_0);
+AudioQueuePause(                    AudioQueueRef           inAQ)       API_AVAILABLE(macos(10.5), ios(2.0), watchos(2.0), tvos(9.0));
 
 /*!
     @function   AudioQueueFlush
@@ -1222,7 +1222,7 @@
     @result     An OSStatus result code.
 */
 extern OSStatus
-AudioQueueFlush(                    AudioQueueRef           inAQ)            __OSX_AVAILABLE_STARTING(__MAC_10_5,__IPHONE_2_0);
+AudioQueueFlush(                    AudioQueueRef           inAQ)            API_AVAILABLE(macos(10.5), ios(2.0), watchos(2.0), tvos(9.0));
 
 /*!
     @function   AudioQueueReset
@@ -1245,7 +1245,7 @@
     @result     An OSStatus result code.
 */
 extern OSStatus
-AudioQueueReset(                    AudioQueueRef           inAQ)            __OSX_AVAILABLE_STARTING(__MAC_10_5,__IPHONE_2_0);
+AudioQueueReset(                    AudioQueueRef           inAQ)            API_AVAILABLE(macos(10.5), ios(2.0), watchos(2.0), tvos(9.0));
 
 #pragma mark -
 #pragma mark Parameter Management
@@ -1273,7 +1273,7 @@
 extern OSStatus
 AudioQueueGetParameter(             AudioQueueRef               inAQ,
                                     AudioQueueParameterID       inParamID,
-                                    AudioQueueParameterValue *  outValue)       __OSX_AVAILABLE_STARTING(__MAC_10_5,__IPHONE_2_0);
+                                    AudioQueueParameterValue *  outValue)       API_AVAILABLE(macos(10.5), ios(2.0), watchos(2.0), tvos(9.0));
 
 /*!
     @function   AudioQueueSetParameter
@@ -1291,7 +1291,7 @@
 extern OSStatus
 AudioQueueSetParameter(             AudioQueueRef               inAQ,
                                     AudioQueueParameterID       inParamID,
-                                    AudioQueueParameterValue    inValue)        __OSX_AVAILABLE_STARTING(__MAC_10_5,__IPHONE_2_0);
+                                    AudioQueueParameterValue    inValue)        API_AVAILABLE(macos(10.5), ios(2.0), watchos(2.0), tvos(9.0));
 
                                                                         
 #pragma mark -
@@ -1320,7 +1320,7 @@
 AudioQueueGetProperty(              AudioQueueRef           inAQ,
                                     AudioQueuePropertyID    inID,
                                     void *                  outData,
-                                    UInt32 *                ioDataSize)             __OSX_AVAILABLE_STARTING(__MAC_10_5,__IPHONE_2_0);
+                                    UInt32 *                ioDataSize)             API_AVAILABLE(macos(10.5), ios(2.0), watchos(2.0), tvos(9.0));
 
 /*!
     @function   AudioQueueSetProperty
@@ -1342,7 +1342,7 @@
 AudioQueueSetProperty(              AudioQueueRef           inAQ,
                                     AudioQueuePropertyID    inID,
                                     const void *            inData,
-                                    UInt32                  inDataSize)             __OSX_AVAILABLE_STARTING(__MAC_10_5,__IPHONE_2_0);
+                                    UInt32                  inDataSize)             API_AVAILABLE(macos(10.5), ios(2.0), watchos(2.0), tvos(9.0));
 
 
 /*!
@@ -1362,7 +1362,7 @@
 extern OSStatus
 AudioQueueGetPropertySize(          AudioQueueRef           inAQ,
                                     AudioQueuePropertyID    inID,
-                                    UInt32 *                outDataSize)            __OSX_AVAILABLE_STARTING(__MAC_10_5,__IPHONE_2_0);
+                                    UInt32 *                outDataSize)            API_AVAILABLE(macos(10.5), ios(2.0), watchos(2.0), tvos(9.0));
 
 /*!
     @function   AudioQueueAddPropertyListener
@@ -1387,7 +1387,7 @@
 AudioQueueAddPropertyListener(      AudioQueueRef                   inAQ,
                                     AudioQueuePropertyID            inID,
                                     AudioQueuePropertyListenerProc  inProc,
-                                    void * __nullable               inUserData)     __OSX_AVAILABLE_STARTING(__MAC_10_5,__IPHONE_2_0);
+                                    void * __nullable               inUserData)     API_AVAILABLE(macos(10.5), ios(2.0), watchos(2.0), tvos(9.0));
 
 /*!
     @function   AudioQueueRemovePropertyListener
@@ -1408,7 +1408,7 @@
 AudioQueueRemovePropertyListener(   AudioQueueRef                   inAQ,
                                     AudioQueuePropertyID            inID,
                                     AudioQueuePropertyListenerProc  inProc,
-                                    void * __nullable               inUserData)     __OSX_AVAILABLE_STARTING(__MAC_10_5,__IPHONE_2_0);
+                                    void * __nullable               inUserData)     API_AVAILABLE(macos(10.5), ios(2.0), watchos(2.0), tvos(9.0));
 
                                     
 
@@ -1433,7 +1433,7 @@
 */
 extern OSStatus
 AudioQueueCreateTimeline(           AudioQueueRef           inAQ,
-                                    AudioQueueTimelineRef __nullable * __nonnull outTimeline)            __OSX_AVAILABLE_STARTING(__MAC_10_5,__IPHONE_2_0);
+                                    AudioQueueTimelineRef __nullable * __nonnull outTimeline)            API_AVAILABLE(macos(10.5), ios(2.0), watchos(2.0), tvos(9.0));
 
 /*!
     @function   AudioQueueDisposeTimeline
@@ -1451,7 +1451,7 @@
 */
 extern OSStatus
 AudioQueueDisposeTimeline(          AudioQueueRef           inAQ,
-                                    AudioQueueTimelineRef   inTimeline)             __OSX_AVAILABLE_STARTING(__MAC_10_5,__IPHONE_2_0);
+                                    AudioQueueTimelineRef   inTimeline)             API_AVAILABLE(macos(10.5), ios(2.0), watchos(2.0), tvos(9.0));
 
 /*!
     @function   AudioQueueGetCurrentTime
@@ -1482,7 +1482,7 @@
 AudioQueueGetCurrentTime(           AudioQueueRef                    inAQ,
                                     AudioQueueTimelineRef __nullable inTimeline,
                                     AudioTimeStamp * __nullable      outTimeStamp,
-                                    Boolean * __nullable             outTimelineDiscontinuity)       __OSX_AVAILABLE_STARTING(__MAC_10_5,__IPHONE_2_0);
+                                    Boolean * __nullable             outTimelineDiscontinuity)       API_AVAILABLE(macos(10.5), ios(2.0), watchos(2.0), tvos(9.0));
 
 /*!
     @function   AudioQueueDeviceGetCurrentTime
@@ -1502,7 +1502,7 @@
 */
 extern OSStatus
 AudioQueueDeviceGetCurrentTime(     AudioQueueRef           inAQ,
-                                    AudioTimeStamp *        outTimeStamp)      __OSX_AVAILABLE_STARTING(__MAC_10_5,__IPHONE_2_0);
+                                    AudioTimeStamp *        outTimeStamp)      API_AVAILABLE(macos(10.5), ios(2.0), watchos(2.0), tvos(9.0));
 
 /*!
     @function   AudioQueueDeviceTranslateTime
@@ -1535,7 +1535,7 @@
 extern OSStatus
 AudioQueueDeviceTranslateTime(      AudioQueueRef           inAQ,
                                     const AudioTimeStamp *  inTime,
-                                    AudioTimeStamp *        outTime)        __OSX_AVAILABLE_STARTING(__MAC_10_5,__IPHONE_2_0);
+                                    AudioTimeStamp *        outTime)        API_AVAILABLE(macos(10.5), ios(2.0), watchos(2.0), tvos(9.0));
 
 /*!
     @function   AudioQueueDeviceGetNearestStartTime
@@ -1553,7 +1553,7 @@
 extern OSStatus
 AudioQueueDeviceGetNearestStartTime(AudioQueueRef           inAQ,
                                     AudioTimeStamp *        ioRequestedStartTime,
-                                    UInt32                  inFlags)        __OSX_AVAILABLE_STARTING(__MAC_10_5,__IPHONE_2_0);
+                                    UInt32                  inFlags)        API_AVAILABLE(macos(10.5), ios(2.0), watchos(2.0), tvos(9.0));
 
 #pragma mark -
 #pragma mark Offline Rendering
@@ -1584,7 +1584,7 @@
 AudioQueueSetOfflineRenderFormat(   AudioQueueRef                                  inAQ,
                                     const AudioStreamBasicDescription * __nullable inFormat,
                                     const AudioChannelLayout * __nullable          inLayout)
-																		__OSX_AVAILABLE_STARTING(__MAC_10_5,__IPHONE_2_0);
+																		API_AVAILABLE(macos(10.5), ios(2.0), watchos(2.0), tvos(9.0));
 
 /*!
     @function   AudioQueueOfflineRender
@@ -1607,7 +1607,7 @@
 AudioQueueOfflineRender(            AudioQueueRef           inAQ,
                                     const AudioTimeStamp *  inTimestamp,
                                     AudioQueueBufferRef     ioBuffer,
-                                    UInt32                  inNumberFrames)     __OSX_AVAILABLE_STARTING(__MAC_10_5,__IPHONE_2_0);
+                                    UInt32                  inNumberFrames)     API_AVAILABLE(macos(10.5), ios(2.0), watchos(2.0), tvos(9.0));
 
 #pragma mark -
 #pragma mark Processing Taps
@@ -1675,7 +1675,7 @@
                                     UInt32 *                        outMaxFrames,
                                     AudioStreamBasicDescription *   outProcessingFormat,
                                     AudioQueueProcessingTapRef __nullable * __nonnull outAQTap)
-                                        __OSX_AVAILABLE_STARTING(__MAC_10_7,__IPHONE_6_0);
+                                        API_AVAILABLE(macos(10.7), ios(6.0), watchos(2.0), tvos(9.0));
 
 /*!
     @function   AudioQueueProcessingTapDispose
@@ -1691,7 +1691,7 @@
 */
 extern OSStatus 
 AudioQueueProcessingTapDispose(     AudioQueueProcessingTapRef      inAQTap)
-                                        __OSX_AVAILABLE_STARTING(__MAC_10_7,__IPHONE_6_0);
+                                        API_AVAILABLE(macos(10.7), ios(6.0), watchos(2.0), tvos(9.0));
 
 /*!
     @function   AudioQueueProcessingTapGetSourceAudio
@@ -1731,7 +1731,7 @@
                                     AudioQueueProcessingTapFlags *  outFlags,
                                     UInt32 *                        outNumberFrames,
                                     AudioBufferList *               ioData)
-                                        __OSX_AVAILABLE_STARTING(__MAC_10_7,__IPHONE_6_0);
+                                        API_AVAILABLE(macos(10.7), ios(6.0), watchos(2.0), tvos(9.0));
 
 /*!
     @function   AudioQueueProcessingTapGetQueueTime
@@ -1759,7 +1759,7 @@
 AudioQueueProcessingTapGetQueueTime(    AudioQueueProcessingTapRef  inAQTap,
                                         Float64 *                   outQueueSampleTime,
                                         UInt32 *                    outQueueFrameCount)
-                                        __OSX_AVAILABLE_STARTING(__MAC_10_8,__IPHONE_6_0);
+                                        API_AVAILABLE(macos(10.8), ios(6.0), watchos(2.0), tvos(9.0));
 
 #ifdef __cplusplus
 }
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AudioServices.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AudioServices.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AudioServices.h	2018-02-26 20:52:23.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AudioServices.h	2018-05-15 12:40:05.000000000 -0700
@@ -165,7 +165,7 @@
 extern OSStatus 
 AudioServicesCreateSystemSoundID(   CFURLRef                    inFileURL,
                                     SystemSoundID*              outSystemSoundID)
-                                                                __OSX_AVAILABLE_STARTING(__MAC_10_5,__IPHONE_2_0);
+                                                                API_AVAILABLE(macos(10.5), ios(2.0), watchos(2.0), tvos(9.0));
 	
 /*!
     @function       AudioServicesDisposeSystemSoundID
@@ -178,7 +178,7 @@
 */
 extern OSStatus 
 AudioServicesDisposeSystemSoundID(SystemSoundID inSystemSoundID)                                    
-                                                                __OSX_AVAILABLE_STARTING(__MAC_10_5,__IPHONE_2_0);
+                                                                API_AVAILABLE(macos(10.5), ios(2.0), watchos(2.0), tvos(9.0));
 
 /*!
     @function       AudioServicesPlayAlertSoundWithCompletion
@@ -196,7 +196,7 @@
 extern void
 AudioServicesPlayAlertSoundWithCompletion(  SystemSoundID inSystemSoundID,
                                             void (^__nullable inCompletionBlock)(void))
-                                                                    __OSX_AVAILABLE_STARTING(__MAC_10_11, __IPHONE_9_0);
+                                                                    API_AVAILABLE(macos(10.11), ios(9.0), watchos(2.0), tvos(9.0));
                                                                 
 /*!
     @function       AudioServicesPlaySystemSoundWithCompletion
@@ -212,7 +212,7 @@
 extern void
 AudioServicesPlaySystemSoundWithCompletion(     SystemSoundID inSystemSoundID,
                                                 void (^__nullable inCompletionBlock)(void))
-                                                                        __OSX_AVAILABLE_STARTING(__MAC_10_11, __IPHONE_9_0);
+                                                                        API_AVAILABLE(macos(10.11), ios(9.0), watchos(2.0), tvos(9.0));
                                                                 
 /*!
     @function       AudioServicesGetPropertyInfo
@@ -238,7 +238,7 @@
                               const void * __nullable   inSpecifier,
                               UInt32 * __nullable       outPropertyDataSize,
                               Boolean * __nullable      outWritable)
-                                                                    __OSX_AVAILABLE_STARTING(__MAC_10_5,__IPHONE_2_0);
+                                                                    API_AVAILABLE(macos(10.5), ios(2.0), watchos(2.0), tvos(9.0));
 
 /*!
     @function       AudioServicesGetProperty
@@ -265,7 +265,7 @@
                             const void * __nullable         inSpecifier,
                             UInt32 *                        ioPropertyDataSize,
                             void * __nullable               outPropertyData)
-                                                                __OSX_AVAILABLE_STARTING(__MAC_10_5,__IPHONE_2_0);
+                                                                API_AVAILABLE(macos(10.5), ios(2.0), watchos(2.0), tvos(9.0));
 
 /*!
     @function       AudioServicesSetProperty
@@ -289,7 +289,7 @@
                             const void * __nullable             inSpecifier,
                             UInt32                              inPropertyDataSize,
                             const void *                        inPropertyData)
-                                                                __OSX_AVAILABLE_STARTING(__MAC_10_5,__IPHONE_2_0);
+                                                                API_AVAILABLE(macos(10.5), ios(2.0), watchos(2.0), tvos(9.0));
                                                                 
 /*!
     This function will be deprecated in a future release. Use AudioServicesPlayAlertSoundWithCompletion instead.
@@ -304,7 +304,7 @@
 */
 extern void 
 AudioServicesPlayAlertSound(SystemSoundID inSystemSoundID)                                          
-                                                                __OSX_AVAILABLE_STARTING(__MAC_10_5,__IPHONE_2_0);
+                                                                API_AVAILABLE(macos(10.5), ios(2.0), watchos(2.0), tvos(9.0));
                                                                 
 /*!
     This function will be deprecated in a future release. Use AudioServicesPlaySystemSoundWithCompletion instead.
@@ -317,7 +317,7 @@
 */
 extern void 
 AudioServicesPlaySystemSound(SystemSoundID inSystemSoundID)                                         
-                                                                __OSX_AVAILABLE_STARTING(__MAC_10_5,__IPHONE_2_0);
+                                                                API_AVAILABLE(macos(10.5), ios(2.0), watchos(2.0), tvos(9.0));
                                                                 
 /*!
     This function will be deprecated in a future release. Use AudioServicesPlayAlertSoundWithCompletion 
@@ -349,7 +349,7 @@
                                     	CFStringRef __nullable                              inRunLoopMode,
                                     	AudioServicesSystemSoundCompletionProc              inCompletionRoutine,
                                     	void * __nullable                                   inClientData)
-                                                                    __OSX_AVAILABLE_STARTING(__MAC_10_5,__IPHONE_2_0);
+                                                                    API_AVAILABLE(macos(10.5), ios(2.0), watchos(2.0), tvos(9.0));
 
 /*!
     This function will be deprecated in a future release. Use AudioServicesPlayAlertSoundWithCompletion
@@ -365,7 +365,7 @@
 */
 extern void 
 AudioServicesRemoveSystemSoundCompletion(SystemSoundID inSystemSoundID)                             
-                                                                    __OSX_AVAILABLE_STARTING(__MAC_10_5,__IPHONE_2_0);
+                                                                    API_AVAILABLE(macos(10.5), ios(2.0), watchos(2.0), tvos(9.0));
 
 CF_ASSUME_NONNULL_END
     
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AudioToolbox.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AudioToolbox.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AudioToolbox.h	2018-02-26 20:52:23.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AudioToolbox.h	2018-05-15 12:40:05.000000000 -0700
@@ -105,17 +105,17 @@
 
 // prints out the internal state of an object to stdio
 extern void CAShow (void* inObject) 
-											__OSX_AVAILABLE_STARTING(__MAC_10_2,__IPHONE_2_0);
+											API_AVAILABLE(macos(10.2), ios(2.0), watchos(2.0), tvos(9.0));
 
 // prints out the internal state of an object to the supplied FILE
 extern void CAShowFile (void* inObject, FILE* inFile) 
-											__OSX_AVAILABLE_STARTING(__MAC_10_2,__IPHONE_2_0);
+											API_AVAILABLE(macos(10.2), ios(2.0), watchos(2.0), tvos(9.0));
 	
 // this will return the name of a sound bank from a sound bank file
 // the name should be released by the caller
 struct FSRef;
 extern OSStatus GetNameFromSoundBank (const struct FSRef *inSoundBankRef, CFStringRef __nullable * __nonnull outName)
-											__OSX_AVAILABLE_BUT_DEPRECATED(__MAC_10_2,__MAC_10_5, __IPHONE_NA, __IPHONE_NA);
+											API_DEPRECATED("no longer supported", macos(10.2, 10.5)) API_UNAVAILABLE(ios, watchos, tvos);
 
 /*!
     @function		CopyNameFromSoundBank
@@ -132,7 +132,7 @@
 
 extern OSStatus
 CopyNameFromSoundBank (CFURLRef inURL, CFStringRef __nullable * __nonnull outName)
-											__OSX_AVAILABLE_STARTING(__MAC_10_5,__IPHONE_7_0);
+											API_AVAILABLE(macos(10.5), ios(7.0), watchos(2.0), tvos(9.0));
 
 /*!
     @function		CopyInstrumentInfoFromSoundBank
@@ -159,7 +159,7 @@
 */
 
 extern OSStatus CopyInstrumentInfoFromSoundBank (CFURLRef inURL, CFArrayRef __nullable * __nonnull outInstrumentInfo)
-														__OSX_AVAILABLE_STARTING(__MAC_10_8,__IPHONE_7_0);
+														API_AVAILABLE(macos(10.8), ios(7.0), watchos(2.0), tvos(9.0));
 	
 #define kInstrumentInfoKey_Name		"name"
 #define kInstrumentInfoKey_MSB		"MSB"
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AudioUnitCarbonView.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AudioUnitCarbonView.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AudioUnitCarbonView.h	2018-02-26 20:50:54.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AudioUnitCarbonView.h	2018-05-15 12:40:05.000000000 -0700
@@ -8,6 +8,9 @@
 #ifndef AudioUnit_AudioUnitCarbonView_h
 #define AudioUnit_AudioUnitCarbonView_h
 
+#include <TargetConditionals.h>
+#if TARGET_OS_OSX
+
 #if !defined(__COREAUDIO_USE_FLAT_INCLUDES__)
 	#include <Carbon/Carbon.h>
 	#include <AudioToolbox/AUComponent.h>
@@ -130,7 +133,7 @@
 							  ControlRef            inParentControl,
 							  const Float32Point *  inLocation,
 							  const Float32Point *  inSize,
-							  ControlRef *          outControl)				__OSX_AVAILABLE_BUT_DEPRECATED(__MAC_10_2, __MAC_10_11, __IPHONE_NA, __IPHONE_NA);
+							  ControlRef *          outControl)				API_DEPRECATED("no longer supported", macos(10.2, 10.11)) API_UNAVAILABLE(ios, watchos, tvos);
 
 /*!
 	@function	AudioUnitCarbonViewSetEventListener
@@ -149,7 +152,7 @@
 AudioUnitCarbonViewSetEventListener(	AudioUnitCarbonView                inView,
 										AudioUnitCarbonViewEventListener   inCallback,
 										void *                             inUserData)
-																			__OSX_AVAILABLE_BUT_DEPRECATED(__MAC_10_2,__MAC_10_4, __IPHONE_NA, __IPHONE_NA);
+																			API_DEPRECATED("no longer supported", macos(10.2, 10.4)) API_UNAVAILABLE(ios, watchos, tvos);
 #endif
 
 /*!
@@ -181,5 +184,6 @@
 }
 #endif
 
-#endif /* AudioUnit_AudioUnitCarbonView_h */
+#endif // TARGET_OS_OSX
 
+#endif /* AudioUnit_AudioUnitCarbonView_h */
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AudioUnitProperties.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AudioUnitProperties.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AudioUnitProperties.h	2018-02-26 20:52:23.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AudioUnitProperties.h	2018-05-15 12:40:05.000000000 -0700
@@ -47,8 +47,8 @@
 			- these properties are available on only available on OS X
 */
 
-#ifndef AudioUnit_AudioUnitProperties_h
-#define AudioUnit_AudioUnitProperties_h
+#ifndef AudioToolbox_AudioUnitProperties_h
+#define AudioToolbox_AudioUnitProperties_h
 
 #if !defined(__COREAUDIO_USE_FLAT_INCLUDES__)
 	#include <AudioToolbox/AUComponent.h>
@@ -1934,7 +1934,7 @@
 CF_ENUM(AudioUnitPropertyID) {
 // range (3060->3999)
 	kAudioUnitProperty_DistanceAttenuationData      = 3600
-} __OSX_AVAILABLE_BUT_DEPRECATED(__MAC_10_5,__MAC_10_11, __IPHONE_NA, __IPHONE_NA);
+} API_DEPRECATED("no longer supported", macos(10.5, 10.11)) API_UNAVAILABLE(ios, watchos, tvos);
 
 /*!
 	@struct			AUDistanceAttenuationData
@@ -1946,7 +1946,7 @@
 		Float32	inDistance;	// 0-1000
 		Float32 outGain;	// 0-1
 	} pairs[1]; // this is a variable length array of inNumberOfPairs elements
-} AUDistanceAttenuationData __OSX_AVAILABLE_BUT_DEPRECATED(__MAC_10_5,__MAC_10_11, __IPHONE_NA, __IPHONE_NA);
+} AUDistanceAttenuationData API_DEPRECATED("no longer supported", macos(10.5, 10.11)) API_UNAVAILABLE(ios, watchos, tvos);
 
 
 //=====================================================================================================================
@@ -3468,4 +3468,4 @@
 
 CF_ASSUME_NONNULL_END
 
-#endif // AudioUnit_AudioUnitProperties_h
+#endif // AudioToolbox_AudioUnitProperties_h
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AudioUnitUtilities.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AudioUnitUtilities.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AudioUnitUtilities.h	2018-02-26 20:50:54.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AudioUnitUtilities.h	2018-05-15 12:40:05.000000000 -0700
@@ -219,7 +219,7 @@
 AUListenerCreateWithDispatchQueue(  AUParameterListenerRef __nullable * __nonnull outListener,
                                     Float32                                       inNotificationInterval,
                                     dispatch_queue_t                              inDispatchQueue,
-                                    AUParameterListenerBlock                      inBlock)        __OSX_AVAILABLE_STARTING(__MAC_10_6,__IPHONE_6_0);
+                                    AUParameterListenerBlock                      inBlock)        API_AVAILABLE(macos(10.6), ios(6.0), watchos(2.0), tvos(9.0));
 #endif
 
 /*!
@@ -255,7 +255,7 @@
                                     CFRunLoopRef __nullable         inRunLoop,
                                     CFStringRef __nullable          inRunLoopMode,
                                     Float32                         inNotificationInterval,
-                                    AUParameterListenerRef __nullable * __nonnull outListener)    __OSX_AVAILABLE_STARTING(__MAC_10_2, __IPHONE_6_0);
+                                    AUParameterListenerRef __nullable * __nonnull outListener)    API_AVAILABLE(macos(10.2), ios(6.0), watchos(2.0), tvos(9.0));
 
 /*!
     @function   AUListenerDispose
@@ -265,7 +265,7 @@
     @discussion 
 */
 extern OSStatus
-AUListenerDispose(                  AUParameterListenerRef          inListener)     __OSX_AVAILABLE_STARTING(__MAC_10_2,__IPHONE_6_0);
+AUListenerDispose(                  AUParameterListenerRef          inListener)     API_AVAILABLE(macos(10.2), ios(6.0), watchos(2.0), tvos(9.0));
 
 /*!
     @function   AUListenerAddParameter
@@ -286,7 +286,7 @@
 extern OSStatus
 AUListenerAddParameter(             AUParameterListenerRef          inListener, 
                                     void * __nullable               inObject,
-                                    const AudioUnitParameter *      inParameter)    __OSX_AVAILABLE_STARTING(__MAC_10_2,__IPHONE_6_0);
+                                    const AudioUnitParameter *      inParameter)    API_AVAILABLE(macos(10.2), ios(6.0), watchos(2.0), tvos(9.0));
 
 /*!
     @function   AUListenerRemoveParameter
@@ -302,7 +302,7 @@
 extern OSStatus
 AUListenerRemoveParameter(          AUParameterListenerRef          inListener, 
                                     void * __nullable               inObject,
-                                    const AudioUnitParameter *      inParameter)    __OSX_AVAILABLE_STARTING(__MAC_10_2,__IPHONE_6_0);
+                                    const AudioUnitParameter *      inParameter)    API_AVAILABLE(macos(10.2), ios(6.0), watchos(2.0), tvos(9.0));
 
 
 
@@ -335,7 +335,7 @@
                                     const AudioUnitParameter *        inParameter,
                                     AudioUnitParameterValue           inValue,
                                     UInt32                            inBufferOffsetInFrames)
-                                                                                    __OSX_AVAILABLE_STARTING(__MAC_10_2,__IPHONE_6_0);
+                                                                                    API_AVAILABLE(macos(10.2), ios(6.0), watchos(2.0), tvos(9.0));
 
 /*!
     @function   AUParameterListenerNotify
@@ -366,7 +366,7 @@
 extern OSStatus
 AUParameterListenerNotify(          AUParameterListenerRef __nullable inSendingListener,
                                     void * __nullable                 inSendingObject,
-                                    const AudioUnitParameter *        inParameter)    __OSX_AVAILABLE_STARTING(__MAC_10_2,__IPHONE_6_0);
+                                    const AudioUnitParameter *        inParameter)    API_AVAILABLE(macos(10.2), ios(6.0), watchos(2.0), tvos(9.0));
 
 /* ============================================================================= */
 
@@ -426,7 +426,7 @@
                                     Float32                                   inNotificationInterval,     // seconds
                                     Float32                                   inValueChangeGranularity,   // seconds
                                     dispatch_queue_t                          inDispatchQueue,
-                                    AUEventListenerBlock                      inBlock)            __OSX_AVAILABLE_STARTING(__MAC_10_6,__IPHONE_6_0);
+                                    AUEventListenerBlock                      inBlock)            API_AVAILABLE(macos(10.6), ios(6.0), watchos(2.0), tvos(9.0));
 #endif
 
 /*!
@@ -462,7 +462,7 @@
                                     CFStringRef __nullable                    inRunLoopMode,
                                     Float32                                   inNotificationInterval,     // seconds
                                     Float32                                   inValueChangeGranularity,   // seconds
-                                    AUEventListenerRef __nullable * __nonnull outListener)        __OSX_AVAILABLE_STARTING(__MAC_10_3, __IPHONE_6_0);
+                                    AUEventListenerRef __nullable * __nonnull outListener)        API_AVAILABLE(macos(10.3), ios(6.0), watchos(2.0), tvos(9.0));
 
 /*!
     @function   AUEventListenerAddEventType
@@ -480,7 +480,7 @@
 extern OSStatus
 AUEventListenerAddEventType(        AUEventListenerRef          inListener,
                                     void * __nullable           inObject,
-                                    const AudioUnitEvent *      inEvent)        __OSX_AVAILABLE_STARTING(__MAC_10_3,__IPHONE_6_0);
+                                    const AudioUnitEvent *      inEvent)        API_AVAILABLE(macos(10.3), ios(6.0), watchos(2.0), tvos(9.0));
     
 /*!
     @function   AUEventListenerRemoveEventType
@@ -496,7 +496,7 @@
 extern OSStatus
 AUEventListenerRemoveEventType(     AUEventListenerRef          inListener,
                                     void * __nullable           inObject,
-                                    const AudioUnitEvent *      inEvent)        __OSX_AVAILABLE_STARTING(__MAC_10_3,__IPHONE_6_0);           
+                                    const AudioUnitEvent *      inEvent)        API_AVAILABLE(macos(10.3), ios(6.0), watchos(2.0), tvos(9.0));           
 
 /*!
     @function   AUEventListenerNotify
@@ -519,7 +519,7 @@
 extern OSStatus
 AUEventListenerNotify(              AUEventListenerRef __nullable  inSendingListener,
                                     void * __nullable              inSendingObject,
-                                    const AudioUnitEvent *         inEvent)        __OSX_AVAILABLE_STARTING(__MAC_10_3,__IPHONE_6_0);
+                                    const AudioUnitEvent *         inEvent)        API_AVAILABLE(macos(10.3), ios(6.0), watchos(2.0), tvos(9.0));
                                     
 /* ============================================================================= */
 
@@ -543,7 +543,7 @@
 */
 extern AudioUnitParameterValue
 AUParameterValueFromLinear(         Float32                     inLinearValue,      // 0-1
-                                    const AudioUnitParameter *  inParameter)    __OSX_AVAILABLE_STARTING(__MAC_10_2,__IPHONE_6_0);
+                                    const AudioUnitParameter *  inParameter)    API_AVAILABLE(macos(10.2), ios(6.0), watchos(2.0), tvos(9.0));
 
 /*!
     @function   AUParameterValueToLinear
@@ -561,7 +561,7 @@
 */
 extern Float32
 AUParameterValueToLinear(           AudioUnitParameterValue     inParameterValue,
-                                    const AudioUnitParameter *  inParameter)    __OSX_AVAILABLE_STARTING(__MAC_10_2,__IPHONE_6_0);
+                                    const AudioUnitParameter *  inParameter)    API_AVAILABLE(macos(10.2), ios(6.0), watchos(2.0), tvos(9.0));
                                         // returns 0-1
 
 /*!
@@ -599,7 +599,7 @@
 AUParameterFormatValue(             Float64                     inParameterValue,
                                     const AudioUnitParameter *  inParameter,
                                     char *                      inTextBuffer,
-                                    UInt32                      inDigits)       __OSX_AVAILABLE_STARTING(__MAC_10_2,__IPHONE_6_0);
+                                    UInt32                      inDigits)       API_AVAILABLE(macos(10.2), ios(6.0), watchos(2.0), tvos(9.0));
 
 #ifdef __cplusplus
 }
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/CoreAudioClock.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/CoreAudioClock.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/CoreAudioClock.h	2018-02-26 20:50:54.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/CoreAudioClock.h	2018-05-15 12:40:05.000000000 -0700
@@ -11,8 +11,11 @@
 
 //==================================================================================================
 
+#include <TargetConditionals.h>
+#if TARGET_OS_OSX
 #include <Availability.h>
 #include <CoreAudio/CoreAudioTypes.h>
+#include <AudioToolbox/MusicPlayer.h>
 
 CF_ASSUME_NONNULL_BEGIN
 
@@ -316,39 +319,6 @@
 typedef struct CAClockTime CAClockTime;
 
 /*!
-	@struct		CABarBeatTime
-	@abstract	A display representation of a musical time in beats.
-	
-	@field	bar
-				A measure number.
-	@field	beat
-				A beat number (1..n).
-	@field	subbeat
-				The numerator of the fractional number of beats.
-	@field	subbeatDivisor
-				The denominator of the fractional number of beats.
-	@field	reserved
-				Must be 0.
-	@discussion
-				A clock's internal representation of musical time is in beats based on the
-				beginning of the timeline. Normally, such times should be displayed to the user
-				in terms of bars, beats, and subbeats (sometimes called "units" or "parts per
-				quarter" [PPQ]). This data structure is such a display representation.
-
-				By convention, bar 1 is the beginning of the sequence. Beat 1 is the first beat
-				of the measure. In 4/4 time, beat will have a value from 1 to 4. Music
-				applications often use beat divisions such as 480 and 960.
-*/
-struct CABarBeatTime {
-	SInt32				bar;
-	UInt16				beat;
-	UInt16				subbeat;
-	UInt16				subbeatDivisor;
-	UInt16				reserved;
-};
-typedef struct CABarBeatTime CABarBeatTime;
-
-/*!
 	@struct 	CATempoMapEntry
 	@abstract	A tempo change event.
 	
@@ -413,7 +383,7 @@
 */
 extern OSStatus
 CAClockNew(	UInt32					 				inReservedFlags,
-			CAClockRef __nullable * __nonnull		outCAClock)					__OSX_AVAILABLE_STARTING(__MAC_10_4,__IPHONE_NA);
+			CAClockRef __nullable * __nonnull		outCAClock)					API_AVAILABLE(macos(10.4)) API_UNAVAILABLE(ios, watchos, tvos);
 
 //  -----------------------------------------------------------------------------
 /*!
@@ -429,7 +399,7 @@
 	@result			An OSStatus error code.
 */
 extern OSStatus
-CAClockDispose(				CAClockRef 			inCAClock)					__OSX_AVAILABLE_STARTING(__MAC_10_4,__IPHONE_NA);
+CAClockDispose(				CAClockRef 			inCAClock)					API_AVAILABLE(macos(10.4)) API_UNAVAILABLE(ios, watchos, tvos);
 
 //  -----------------------------------------------------------------------------
 /*!
@@ -459,7 +429,7 @@
 CAClockGetPropertyInfo(		CAClockRef				inCAClock,
 							CAClockPropertyID		inPropertyID,
 							UInt32 * __nullable		outSize,
-							Boolean * __nullable	outWritable)				__OSX_AVAILABLE_STARTING(__MAC_10_4,__IPHONE_NA);
+							Boolean * __nullable	outWritable)				API_AVAILABLE(macos(10.4)) API_UNAVAILABLE(ios, watchos, tvos);
 
 //  -----------------------------------------------------------------------------
 /*!
@@ -491,7 +461,7 @@
 CAClockGetProperty(			CAClockRef			inCAClock,
 							CAClockPropertyID	inPropertyID,
 							UInt32 *			ioPropertyDataSize,
-							void *				outPropertyData)			__OSX_AVAILABLE_STARTING(__MAC_10_4,__IPHONE_NA);
+							void *				outPropertyData)			API_AVAILABLE(macos(10.4)) API_UNAVAILABLE(ios, watchos, tvos);
 
 //  -----------------------------------------------------------------------------
 /*!
@@ -519,7 +489,7 @@
 CAClockSetProperty(			CAClockRef			inCAClock,
 							CAClockPropertyID	inPropertyID,
 							UInt32				inPropertyDataSize,
-							const void *		inPropertyData)				__OSX_AVAILABLE_STARTING(__MAC_10_4,__IPHONE_NA);
+							const void *		inPropertyData)				API_AVAILABLE(macos(10.4)) API_UNAVAILABLE(ios, watchos, tvos);
 
 //  -----------------------------------------------------------------------------
 /*!
@@ -547,7 +517,7 @@
 extern OSStatus
 CAClockAddListener(			CAClockRef			inCAClock,
 							CAClockListenerProc inListenerProc,
-							void *				inUserData)					__OSX_AVAILABLE_STARTING(__MAC_10_4,__IPHONE_NA);
+							void *				inUserData)					API_AVAILABLE(macos(10.4)) API_UNAVAILABLE(ios, watchos, tvos);
 	
 //  -----------------------------------------------------------------------------
 /*!
@@ -574,7 +544,7 @@
 extern OSStatus
 CAClockRemoveListener(		CAClockRef			inCAClock,
 							CAClockListenerProc inListenerProc,
-							void *				inUserData)					__OSX_AVAILABLE_STARTING(__MAC_10_4,__IPHONE_NA);
+							void *				inUserData)					API_AVAILABLE(macos(10.4)) API_UNAVAILABLE(ios, watchos, tvos);
 
 //  -----------------------------------------------------------------------------
 /*!
@@ -597,7 +567,7 @@
 */
 extern OSStatus
 CAClockSetCurrentTime(		CAClockRef			inCAClock,
-							const CAClockTime *	inTime)						__OSX_AVAILABLE_STARTING(__MAC_10_4,__IPHONE_NA);
+							const CAClockTime *	inTime)						API_AVAILABLE(macos(10.4)) API_UNAVAILABLE(ios, watchos, tvos);
 
 //  -----------------------------------------------------------------------------
 /*!
@@ -621,7 +591,7 @@
 extern OSStatus
 CAClockGetCurrentTime(		CAClockRef			inCAClock,
 							CAClockTimeFormat	inTimeFormat,
-							CAClockTime *		outTime)					__OSX_AVAILABLE_STARTING(__MAC_10_4,__IPHONE_NA);
+							CAClockTime *		outTime)					API_AVAILABLE(macos(10.4)) API_UNAVAILABLE(ios, watchos, tvos);
 
 //  -----------------------------------------------------------------------------
 /*!
@@ -646,7 +616,7 @@
 extern OSStatus
 CAClockGetStartTime(		CAClockRef			inCAClock,
 							CAClockTimeFormat	inTimeFormat,
-							CAClockTime *		outTime)					__OSX_AVAILABLE_STARTING(__MAC_10_4,__IPHONE_NA);
+							CAClockTime *		outTime)					API_AVAILABLE(macos(10.4)) API_UNAVAILABLE(ios, watchos, tvos);
 
 //  -----------------------------------------------------------------------------
 /*!
@@ -675,7 +645,7 @@
 CAClockTranslateTime(		CAClockRef			inCAClock,
 							const CAClockTime *	inTime,
 							CAClockTimeFormat	inOutputTimeFormat,
-							CAClockTime *		outTime)					__OSX_AVAILABLE_STARTING(__MAC_10_4,__IPHONE_NA);
+							CAClockTime *		outTime)					API_AVAILABLE(macos(10.4)) API_UNAVAILABLE(ios, watchos, tvos);
 
 //  -----------------------------------------------------------------------------
 /*!
@@ -691,7 +661,7 @@
 	@result			An OSStatus error code.
 */
 extern OSStatus
-CAClockStart(				CAClockRef			inCAClock)					__OSX_AVAILABLE_STARTING(__MAC_10_4,__IPHONE_NA);
+CAClockStart(				CAClockRef			inCAClock)					API_AVAILABLE(macos(10.4)) API_UNAVAILABLE(ios, watchos, tvos);
 
 //  -----------------------------------------------------------------------------
 /*!
@@ -707,7 +677,7 @@
 	@result			An OSStatus error code.
 */
 extern OSStatus
-CAClockStop(				CAClockRef			inCAClock)					__OSX_AVAILABLE_STARTING(__MAC_10_4,__IPHONE_NA);
+CAClockStop(				CAClockRef			inCAClock)					API_AVAILABLE(macos(10.4)) API_UNAVAILABLE(ios, watchos, tvos);
 
 //  -----------------------------------------------------------------------------
 /*!
@@ -729,7 +699,7 @@
 	@result			An OSStatus error code.
 */
 extern OSStatus
-CAClockArm(					CAClockRef			inCAClock)					__OSX_AVAILABLE_STARTING(__MAC_10_4,__IPHONE_NA);
+CAClockArm(					CAClockRef			inCAClock)					API_AVAILABLE(macos(10.4)) API_UNAVAILABLE(ios, watchos, tvos);
 
 //  -----------------------------------------------------------------------------
 /*!
@@ -745,7 +715,7 @@
 	@result			An OSStatus error code.
 */
 extern OSStatus
-CAClockDisarm(				CAClockRef			inCAClock)					__OSX_AVAILABLE_STARTING(__MAC_10_4,__IPHONE_NA);
+CAClockDisarm(				CAClockRef			inCAClock)					API_AVAILABLE(macos(10.4)) API_UNAVAILABLE(ios, watchos, tvos);
 
 //  -----------------------------------------------------------------------------
 /*!
@@ -767,7 +737,7 @@
 */
 extern OSStatus
 CAClockSetPlayRate(			CAClockRef			inCAClock,
-							Float64				inPlayRate)					__OSX_AVAILABLE_STARTING(__MAC_10_4,__IPHONE_NA);
+							Float64				inPlayRate)					API_AVAILABLE(macos(10.4)) API_UNAVAILABLE(ios, watchos, tvos);
 
 //  -----------------------------------------------------------------------------
 /*!
@@ -792,7 +762,7 @@
 */
 extern OSStatus
 CAClockGetPlayRate(			CAClockRef			inCAClock,
-							Float64 *			outPlayRate)				__OSX_AVAILABLE_STARTING(__MAC_10_4,__IPHONE_NA);
+							Float64 *			outPlayRate)				API_AVAILABLE(macos(10.4)) API_UNAVAILABLE(ios, watchos, tvos);
 
 //  -----------------------------------------------------------------------------
 /*!
@@ -823,7 +793,7 @@
 extern OSStatus
 CAClockGetCurrentTempo(		CAClockRef					inCAClock,
 							CAClockTempo *				outTempo,
-							CAClockTime * __nullable	outTimestamp)				__OSX_AVAILABLE_STARTING(__MAC_10_4,__IPHONE_NA);
+							CAClockTime * __nullable	outTimestamp)				API_AVAILABLE(macos(10.4)) API_UNAVAILABLE(ios, watchos, tvos);
 
 //  -----------------------------------------------------------------------------
 /*!
@@ -852,7 +822,7 @@
 extern OSStatus
 CAClockSetCurrentTempo(		CAClockRef						inCAClock,
 							CAClockTempo					inTempo,
-							const CAClockTime * __nullable	inTimestamp)			__OSX_AVAILABLE_STARTING(__MAC_10_4,__IPHONE_NA);
+							const CAClockTime * __nullable	inTimestamp)			API_AVAILABLE(macos(10.4)) API_UNAVAILABLE(ios, watchos, tvos);
 
 //  -----------------------------------------------------------------------------
 /*!
@@ -882,7 +852,7 @@
 CAClockSecondsToSMPTETime(	CAClockRef			inCAClock,
 							CAClockSeconds		inSeconds,
 							UInt16				inSubframeDivisor,
-							SMPTETime *			outSMPTETime)				__OSX_AVAILABLE_STARTING(__MAC_10_4,__IPHONE_NA);
+							SMPTETime *			outSMPTETime)				API_AVAILABLE(macos(10.4)) API_UNAVAILABLE(ios, watchos, tvos);
 
 //  -----------------------------------------------------------------------------
 /*!
@@ -908,7 +878,7 @@
 extern OSStatus
 CAClockSMPTETimeToSeconds(	CAClockRef			inCAClock,
 							const SMPTETime *   inSMPTETime,
-							CAClockSeconds *	outSeconds)					__OSX_AVAILABLE_STARTING(__MAC_10_4,__IPHONE_NA);
+							CAClockSeconds *	outSeconds)					API_AVAILABLE(macos(10.4)) API_UNAVAILABLE(ios, watchos, tvos);
 
 //  -----------------------------------------------------------------------------
 /*!
@@ -948,7 +918,7 @@
 CAClockBeatsToBarBeatTime(	CAClockRef			inCAClock,
 							CAClockBeats		inBeats,
 							UInt16				inSubbeatDivisor,
-							CABarBeatTime *		outBarBeatTime)				__OSX_AVAILABLE_STARTING(__MAC_10_4,__IPHONE_NA);
+							CABarBeatTime *		outBarBeatTime)				API_AVAILABLE(macos(10.4)) API_UNAVAILABLE(ios, watchos, tvos);
 
 //  -----------------------------------------------------------------------------
 /*!
@@ -974,7 +944,7 @@
 extern OSStatus
 CAClockBarBeatTimeToBeats(	CAClockRef			inCAClock,
 							const CABarBeatTime *inBarBeatTime,
-							CAClockBeats *		outBeats)					__OSX_AVAILABLE_STARTING(__MAC_10_4,__IPHONE_NA);
+							CAClockBeats *		outBeats)					API_AVAILABLE(macos(10.4)) API_UNAVAILABLE(ios, watchos, tvos);
 
 //  -----------------------------------------------------------------------------
 /*!
@@ -998,7 +968,7 @@
 */
 extern OSStatus
 CAClockParseMIDI(			CAClockRef			inCAClock,
-							const struct MIDIPacketList *inMIDIPacketList)	__OSX_AVAILABLE_STARTING(__MAC_10_5,__IPHONE_NA);
+							const struct MIDIPacketList *inMIDIPacketList)	API_AVAILABLE(macos(10.5)) API_UNAVAILABLE(ios, watchos, tvos);
 
 #ifdef __cplusplus
 }
@@ -1006,4 +976,6 @@
 
 CF_ASSUME_NONNULL_END
 
+#endif // TARGET_OS_OSX
+
 #endif // AudioToolbox_CoreAudioClock_h
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/DefaultAudioOutput.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/DefaultAudioOutput.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/DefaultAudioOutput.h	2018-02-26 20:50:54.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/DefaultAudioOutput.h	2018-05-15 12:40:05.000000000 -0700
@@ -22,9 +22,9 @@
 #endif
 
 // Open an instance of the default audio output unit (it can be closed with CloseComponent).
-extern OSStatus	OpenDefaultAudioOutput(AudioUnit *outUnit)		__OSX_AVAILABLE_BUT_DEPRECATED(__MAC_10_0,__MAC_10_3, __IPHONE_NA, __IPHONE_NA);
+extern OSStatus	OpenDefaultAudioOutput(AudioUnit *outUnit)		API_DEPRECATED("no longer supported", macos(10.0, 10.3)) API_UNAVAILABLE(ios, watchos, tvos);
 
-extern OSStatus	OpenSystemSoundAudioOutput(AudioUnit *outUnit)	__OSX_AVAILABLE_BUT_DEPRECATED(__MAC_10_1,__MAC_10_5, __IPHONE_NA, __IPHONE_NA);
+extern OSStatus	OpenSystemSoundAudioOutput(AudioUnit *outUnit)	API_DEPRECATED("no longer supported", macos(10.1, 10.5)) API_UNAVAILABLE(ios, watchos, tvos);
 				// for system sounds like alerts, modems, etc.
 
 #ifdef __cplusplus
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/ExtendedAudioFile.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/ExtendedAudioFile.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/ExtendedAudioFile.h	2018-02-26 20:52:23.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/ExtendedAudioFile.h	2018-05-15 12:40:05.000000000 -0700
@@ -214,7 +214,7 @@
 */
 extern OSStatus
 ExtAudioFileOpenURL(		CFURLRef 					inURL,
-							ExtAudioFileRef __nullable * __nonnull outExtAudioFile)	__OSX_AVAILABLE_STARTING(__MAC_10_5,__IPHONE_2_1);
+							ExtAudioFileRef __nullable * __nonnull outExtAudioFile)	API_AVAILABLE(macos(10.5), ios(2.1), watchos(2.0), tvos(9.0));
 
 /*!
 	@function   ExtAudioFileWrapAudioFileID
@@ -239,7 +239,7 @@
 ExtAudioFileWrapAudioFileID(AudioFileID					inFileID,
 							Boolean						inForWriting,
 							ExtAudioFileRef __nullable * __nonnull outExtAudioFile)
-																			__OSX_AVAILABLE_STARTING(__MAC_10_4,__IPHONE_2_1);
+																			API_AVAILABLE(macos(10.4), ios(2.1), watchos(2.0), tvos(9.0));
 
 /*!
 	@function   ExtAudioFileCreateWithURL
@@ -277,7 +277,7 @@
 							const AudioChannelLayout * __nullable inChannelLayout,
                     		UInt32								inFlags,
 							ExtAudioFileRef __nullable * __nonnull outExtAudioFile)
-																			__OSX_AVAILABLE_STARTING(__MAC_10_5,__IPHONE_2_1);
+																			API_AVAILABLE(macos(10.5), ios(2.1), watchos(2.0), tvos(9.0));
 																			
 /*!
 	@function   ExtAudioFileOpen
@@ -296,7 +296,7 @@
 */
 extern OSStatus
 ExtAudioFileOpen(			const struct FSRef *		inFSRef,
-							ExtAudioFileRef __nullable * __nonnull outExtAudioFile)	__OSX_AVAILABLE_BUT_DEPRECATED(__MAC_10_4,__MAC_10_6,__IPHONE_NA,__IPHONE_NA);
+							ExtAudioFileRef __nullable * __nonnull outExtAudioFile)	API_DEPRECATED("no longer supported", macos(10.4, 10.6)) API_UNAVAILABLE(ios, watchos, tvos);
 
 /*!
 	@function   ExtAudioFileCreateNew
@@ -333,7 +333,7 @@
 							const AudioStreamBasicDescription * inStreamDesc,
 							const AudioChannelLayout * __nullable inChannelLayout,
 							ExtAudioFileRef __nullable * __nonnull outExtAudioFile)
-																			__OSX_AVAILABLE_BUT_DEPRECATED(__MAC_10_4,__MAC_10_6,__IPHONE_NA,__IPHONE_NA);
+																			API_DEPRECATED("no longer supported", macos(10.4, 10.6)) API_UNAVAILABLE(ios, watchos, tvos);
 
 /*!
 	@function   ExtAudioFileDispose
@@ -348,7 +348,7 @@
 */
 extern OSStatus
 ExtAudioFileDispose(		ExtAudioFileRef				inExtAudioFile)		
-																			__OSX_AVAILABLE_STARTING(__MAC_10_4,__IPHONE_2_1);
+																			API_AVAILABLE(macos(10.4), ios(2.1), watchos(2.0), tvos(9.0));
 
 
 //==================================================================================================
@@ -387,7 +387,7 @@
 ExtAudioFileRead(			ExtAudioFileRef			inExtAudioFile,
 							UInt32 *				ioNumberFrames,
 							AudioBufferList *		ioData)					
-																			__OSX_AVAILABLE_STARTING(__MAC_10_4,__IPHONE_2_1);
+																			API_AVAILABLE(macos(10.4), ios(2.1), watchos(2.0), tvos(9.0));
 
 /*!
 	@function   ExtAudioFileWrite
@@ -411,7 +411,7 @@
 ExtAudioFileWrite(			ExtAudioFileRef			inExtAudioFile,
 							UInt32					inNumberFrames,
 							const AudioBufferList * ioData)					
-																			__OSX_AVAILABLE_STARTING(__MAC_10_4,__IPHONE_2_1);
+																			API_AVAILABLE(macos(10.4), ios(2.1), watchos(2.0), tvos(9.0));
 
 /*!
 	@function   ExtAudioFileWriteAsync
@@ -446,7 +446,7 @@
 ExtAudioFileWriteAsync(		ExtAudioFileRef			inExtAudioFile,
 							UInt32					inNumberFrames,
 							const AudioBufferList * __nullable ioData)
-																			__OSX_AVAILABLE_STARTING(__MAC_10_4,__IPHONE_2_1);
+																			API_AVAILABLE(macos(10.4), ios(2.1), watchos(2.0), tvos(9.0));
 
 /*!
 	@function   ExtAudioFileSeek
@@ -471,7 +471,7 @@
 extern OSStatus
 ExtAudioFileSeek(			ExtAudioFileRef			inExtAudioFile,
 							SInt64					inFrameOffset)			
-																			__OSX_AVAILABLE_STARTING(__MAC_10_4,__IPHONE_2_1);
+																			API_AVAILABLE(macos(10.4), ios(2.1), watchos(2.0), tvos(9.0));
 
 /*!
 	@function   ExtAudioFileTell
@@ -490,7 +490,7 @@
 extern OSStatus
 ExtAudioFileTell(			ExtAudioFileRef			inExtAudioFile,
 							SInt64 *				outFrameOffset)			
-																			__OSX_AVAILABLE_STARTING(__MAC_10_4,__IPHONE_2_1);
+																			API_AVAILABLE(macos(10.4), ios(2.1), watchos(2.0), tvos(9.0));
 
 //==================================================================================================
 //	Property Access
@@ -519,7 +519,7 @@
 							ExtAudioFilePropertyID	inPropertyID,
 							UInt32 * __nullable		outSize,
 							Boolean * __nullable	outWritable)
-																			__OSX_AVAILABLE_STARTING(__MAC_10_4,__IPHONE_2_1);
+																			API_AVAILABLE(macos(10.4), ios(2.1), watchos(2.0), tvos(9.0));
 
 /*!
 	@function   ExtAudioFileGetProperty
@@ -543,7 +543,7 @@
 							ExtAudioFilePropertyID	inPropertyID,
 							UInt32 *				ioPropertyDataSize,
 							void *					outPropertyData)
-																			__OSX_AVAILABLE_STARTING(__MAC_10_4,__IPHONE_2_1);
+																			API_AVAILABLE(macos(10.4), ios(2.1), watchos(2.0), tvos(9.0));
 
 /*!
 	@function   ExtAudioFileSetProperty
@@ -566,7 +566,7 @@
 							ExtAudioFilePropertyID	inPropertyID,
 							UInt32					inPropertyDataSize,
 							const void *			inPropertyData)			
-																			__OSX_AVAILABLE_STARTING(__MAC_10_4,__IPHONE_2_1);
+																			API_AVAILABLE(macos(10.4), ios(2.1), watchos(2.0), tvos(9.0));
 
 CF_ASSUME_NONNULL_END
 
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/MusicDevice.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/MusicDevice.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/MusicDevice.h	2018-04-25 16:47:57.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/MusicDevice.h	2018-05-30 21:10:53.000000000 -0700
@@ -212,7 +212,7 @@
 						UInt32					inStatus,
 						UInt32					inData1,
 						UInt32					inData2,
-						UInt32					inOffsetSampleFrame)				__OSX_AVAILABLE_STARTING(__MAC_10_0,__IPHONE_5_0);
+						UInt32					inOffsetSampleFrame)				API_AVAILABLE(macos(10.0), ios(5.0), watchos(2.0), tvos(9.0));
 
 /*!
 	@function	MusicDeviceSysEx
@@ -233,7 +233,7 @@
 extern OSStatus
 MusicDeviceSysEx(		MusicDeviceComponent	inUnit,
 						const UInt8 *			inData,
-						UInt32					inLength)							__OSX_AVAILABLE_STARTING(__MAC_10_0,__IPHONE_5_0);
+						UInt32					inLength)							API_AVAILABLE(macos(10.0), ios(5.0), watchos(2.0), tvos(9.0));
 
 
 /*!
@@ -281,7 +281,7 @@
 						MusicDeviceGroupID					inGroupID,
 						NoteInstanceID *					outNoteInstanceID,
 						UInt32								inOffsetSampleFrame,
-						const MusicDeviceNoteParams *	 	inParams)				__OSX_AVAILABLE_STARTING(__MAC_10_0,__IPHONE_5_0);
+						const MusicDeviceNoteParams *	 	inParams)				API_AVAILABLE(macos(10.0), ios(5.0), watchos(2.0), tvos(9.0));
 
 /*!
 	@function	MusicDeviceStopNote
@@ -305,7 +305,7 @@
 MusicDeviceStopNote(	MusicDeviceComponent	inUnit,
 						MusicDeviceGroupID		inGroupID,
 						NoteInstanceID			inNoteInstanceID,
-						UInt32					inOffsetSampleFrame)				__OSX_AVAILABLE_STARTING(__MAC_10_0,__IPHONE_5_0);
+						UInt32					inOffsetSampleFrame)				API_AVAILABLE(macos(10.0), ios(5.0), watchos(2.0), tvos(9.0));
 
 
 /*!
@@ -438,13 +438,13 @@
 extern OSStatus
 MusicDevicePrepareInstrument(	MusicDeviceComponent		inUnit,
 								MusicDeviceInstrumentID		inInstrument)		
-										__OSX_AVAILABLE_BUT_DEPRECATED(__MAC_10_0,__MAC_10_5, __IPHONE_NA, __IPHONE_NA);
+										API_DEPRECATED("no longer supported", macos(10.0, 10.5)) API_UNAVAILABLE(ios, watchos, tvos);
 
 
 extern OSStatus
 MusicDeviceReleaseInstrument(	MusicDeviceComponent		inUnit,
 								MusicDeviceInstrumentID		inInstrument)		
-										__OSX_AVAILABLE_BUT_DEPRECATED(__MAC_10_0,__MAC_10_5, __IPHONE_NA, __IPHONE_NA);
+										API_DEPRECATED("no longer supported", macos(10.0, 10.5)) API_UNAVAILABLE(ios, watchos, tvos);
 
 	
 #ifdef __cplusplus
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/MusicPlayer.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/MusicPlayer.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.13.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/MusicPlayer.h	2018-02-26 20:52:24.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX10.14.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/MusicPlayer.h	2018-05-15 12:40:05.000000000 -0700
@@ -283,9 +283,38 @@
 } AUPresetEvent;
 
 
-	CF_ASSUME_NONNULL_END
-	#include <AudioToolbox/CoreAudioClock.h>
-	CF_ASSUME_NONNULL_BEGIN
+/*!
+	@struct		CABarBeatTime
+	@abstract	A display representation of a musical time in beats.
+	
+	@field	bar
+				A measure number.
+	@field	beat
+				A beat number (1..n).
+	@field	subbeat
+				The numerator of the fractional number of beats.
+	@field	subbeatDivisor
+				The denominator of the fractional number of beats.
+	@field	reserved
+				Must be 0.
+	@discussion
+				A clock's internal representation of musical time is in beats based on the
+				beginning of the timeline. Normally, such times should be displayed to the user
+				in terms of bars, beats, and subbeats (sometimes called "units" or "parts per
+				quarter" [PPQ]). This data structure is such a display representation.
+
+				By convention, bar 1 is the beginning of the sequence. Beat 1 is the first beat
+				of the measure. In 4/4 time, beat will have a value from 1 to 4. Music
+				applications often use beat divisions such as 480 and 960.
+*/
+struct CABarBeatTime {
+	SInt32				bar;
+	UInt16				beat;
+	UInt16				subbeat;
+	UInt16				subbeatDivisor;
+	UInt16				reserved;
+};
+typedef struct CABarBeatTime CABarBeatTime;
 
 typedef struct OpaqueMusicPlayer		*MusicPlayer;
 typedef struct OpaqueMusicSequence		*MusicSequence;
@@ -429,7 +458,7 @@
 	@param		outPlayer	the newly created player
 */
 extern OSStatus
-NewMusicPlayer(			MusicPlayer	__nullable * __nonnull outPlayer)			__OSX_AVAILABLE_STARTING(__MAC_10_0,__IPHONE_5_0);
+NewMusicPlayer(			MusicPlayer	__nullable * __nonnull outPlayer)			API_AVAILABLE(macos(10.0), ios(5.0), watchos(2.0), tvos(9.0));
 
 /*!
 	@function	DisposeMusicPlayer
@@ -437,7 +466,7 @@
 	@param		inPlayer	the player to dispose
 */
 extern OSStatus
-DisposeMusicPlayer(		MusicPlayer		inPlayer)								__OSX_AVAILABLE_STARTING(__MAC_10_0,__IPHONE_5_0);
+DisposeMusicPlayer(		MusicPlayer		inPlayer)								API_AVAILABLE(macos(10.0), ios(5.0), watchos(2.0), tvos(9.0));
 
 
 /*!
@@ -450,7 +479,7 @@
 */
 extern OSStatus
 MusicPlayerSetSequence(	MusicPlayer 	inPlayer,
-						MusicSequence __nullable inSequence)					__OSX_AVAILABLE_STARTING(__MAC_10_0,__IPHONE_5_0);
+						MusicSequence __nullable inSequence)					API_AVAILABLE(macos(10.0), ios(5.0), watchos(2.0), tvos(9.0));
 
 /*!
 	@function	MusicPlayerGetSequence
@@ -462,7 +491,7 @@
 */
 extern OSStatus
 MusicPlayerGetSequence(	MusicPlayer 	inPlayer,
-						MusicSequence __nullable * __nonnull outSequence)		__OSX_AVAILABLE_STARTING(__MAC_10_3,__IPHONE_5_0);
+						MusicSequence __nullable * __nonnull outSequence)		API_AVAILABLE(macos(10.3), ios(5.0), watchos(2.0), tvos(9.0));
 								
 /*!
 	@function	MusicPlayerSetTime
@@ -476,7 +505,7 @@
 */
 extern OSStatus
 MusicPlayerSetTime(		MusicPlayer 	inPlayer,
-						MusicTimeStamp 	inTime)									__OSX_AVAILABLE_STARTING(__MAC_10_0,__IPHONE_5_0);
+						MusicTimeStamp 	inTime)									API_AVAILABLE(macos(10.0), ios(5.0), watchos(2.0), tvos(9.0));
 
 /*!
 	@function	MusicPlayerGetTime
@@ -488,7 +517,7 @@
 */
 extern OSStatus
 MusicPlayerGetTime(		MusicPlayer 	inPlayer,
-						MusicTimeStamp	*outTime)								__OSX_AVAILABLE_STARTING(__MAC_10_0,__IPHONE_5_0);
+						MusicTimeStamp	*outTime)								API_AVAILABLE(macos(10.0), ios(5.0), watchos(2.0), tvos(9.0));
 
 /*!
 	@function	MusicPlayerGetHostTimeForBeats
@@ -506,7 +535,7 @@
 extern OSStatus
 MusicPlayerGetHostTimeForBeats(	MusicPlayer 	inPlayer,
 								MusicTimeStamp	inBeats,
-								UInt64 *		outHostTime)					__OSX_AVAILABLE_STARTING(__MAC_10_2,__IPHONE_5_0);
+								UInt64 *		outHostTime)					API_AVAILABLE(macos(10.2), ios(5.0), watchos(2.0), tvos(9.0));
 
 /*!
 	@function	MusicPlayerGetBeatsForHostTime
@@ -524,7 +553,7 @@
 extern OSStatus
 MusicPlayerGetBeatsForHostTime(	MusicPlayer 	inPlayer,
 								UInt64			inHostTime,
-								MusicTimeStamp *outBeats)						__OSX_AVAILABLE_STARTING(__MAC_10_2,__IPHONE_5_0);
+								MusicTimeStamp *outBeats)						API_AVAILABLE(macos(10.2), ios(5.0), watchos(2.0), tvos(9.0));
 
 /*!
 	@function	MusicPlayerPreroll
@@ -534,7 +563,7 @@
 	@param		inPlayer	the player
 */
 extern OSStatus
-MusicPlayerPreroll(		MusicPlayer 	inPlayer)								__OSX_AVAILABLE_STARTING(__MAC_10_0,__IPHONE_5_0);
+MusicPlayerPreroll(		MusicPlayer 	inPlayer)								API_AVAILABLE(macos(10.0), ios(5.0), watchos(2.0), tvos(9.0));
 
 /*!
 	@function	MusicPlayerStart
@@ -543,7 +572,7 @@
 	@param		inPlayer	the player
 */
 extern OSStatus
-MusicPlayerStart(		MusicPlayer 	inPlayer)								__OSX_AVAILABLE_STARTING(__MAC_10_0,__IPHONE_5_0);
+MusicPlayerStart(		MusicPlayer 	inPlayer)								API_AVAILABLE(macos(10.0), ios(5.0), watchos(2.0), tvos(9.0));
 
 /*!
 	@function	MusicPlayerStop
@@ -551,7 +580,7 @@
 	@param		inPlayer	the player
 */
 extern OSStatus
-MusicPlayerStop(		MusicPlayer 	inPlayer)								__OSX_AVAILABLE_STARTING(__MAC_10_0,__IPHONE_5_0);
+MusicPlayerStop(		MusicPlayer 	inPlayer)								API_AVAILABLE(macos(10.0), ios(5.0), watchos(2.0), tvos(9.0));
 
 // 
 /*!
@@ -566,7 +595,7 @@
 */
 extern OSStatus
 MusicPlayerIsPlaying(	MusicPlayer 	inPlayer,
-						Boolean *		outIsPlaying)							__OSX_AVAILABLE_STARTING(__MAC_10_2,__IPHONE_5_0);
+						Boolean *		outIsPlaying)							API_AVAILABLE(macos(10.2), ios(5.0), watchos(2.0), tvos(9.0));
 
 /*!
 	@function	MusicPlayerSetPlayRateScalar
@@ -577,7 +606,7 @@
 */
 extern OSStatus
 MusicPlayerSetPlayRateScalar(	MusicPlayer		inPlayer,
-								Float64			inScaleRate)					__OSX_AVAILABLE_STARTING(__MAC_10_3,__IPHONE_5_0);
+								Float64			inScaleRate)					API_AVAILABLE(macos(10.3), ios(5.0), watchos(2.0), tvos(9.0));
 
 /*!
 	@function	MusicPlayerGetPlayRateScalar
@@ -587,7 +616,7 @@
 */
 extern OSStatus
 MusicPlayerGetPlayRateScalar(	MusicPlayer		inPlayer,
-								Float64 *		outScaleRate)					__OSX_AVAILABLE_STARTING(__MAC_10_3,__IPHONE_5_0);
+								Float64 *		outScaleRate)					API_AVAILABLE(macos(10.3), ios(5.0), watchos(2.0), tvos(9.0));
 
 
 //=====================================================================================================================
@@ -612,7 +641,7 @@
 	@param		outSequence		the new sequence
 */
 extern OSStatus
-NewMusicSequence(	MusicSequence __nullable * __nonnull outSequence)			__OSX_AVAILABLE_STARTING(__MAC_10_0,__IPHONE_5_0);
+NewMusicSequence(	MusicSequence __nullable * __nonnull outSequence)			API_AVAILABLE(macos(10.0), ios(5.0), watchos(2.0), tvos(9.0));
 
 /*!
 	@function	DisposeMusicSequence
@@ -621,7 +650,7 @@
 	@param		inSequence		the sequence
 */
 extern OSStatus
-DisposeMusicSequence(		MusicSequence		inSequence)						__OSX_AVAILABLE_STARTING(__MAC_10_0,__IPHONE_5_0);
+DisposeMusicSequence(		MusicSequence		inSequence)						API_AVAILABLE(macos(10.0), ios(5.0), watchos(2.0), tvos(9.0));
 
 /*!
 	@function	MusicSequenceNewTrack
@@ -631,7 +660,7 @@
 */
 extern OSStatus
 MusicSequenceNewTrack(		MusicSequence 		inSequence,
-							MusicTrack __nullable * __nonnull outTrack)			__OSX_AVAILABLE_STARTING(__MAC_10_0,__IPHONE_5_0);
+							MusicTrack __nullable * __nonnull outTrack)			API_AVAILABLE(macos(10.0), ios(5.0), watchos(2.0), tvos(9.0));
 													
 /*!
 	@function	MusicSequenceDisposeTrack
@@ -641,7 +670,7 @@
 */
 extern OSStatus
 MusicSequenceDisposeTrack(	MusicSequence 		inSequence,
-							MusicTrack 			inTrack)						__OSX_AVAILABLE_STARTING(__MAC_10_0,__IPHONE_5_0);
+							MusicTrack 			inTrack)						API_AVAILABLE(macos(10.0), ios(5.0), watchos(2.0), tvos(9.0));
 
 /*!
 	@function	MusicSequenceGetTrackCount
@@ -652,7 +681,7 @@
 */
 extern OSStatus
 MusicSequenceGetTrackCount(	MusicSequence 		inSequence,
-							UInt32 				*outNumberOfTracks)				__OSX_AVAILABLE_STARTING(__MAC_10_0,__IPHONE_5_0);
+							UInt32 				*outNumberOfTracks)				API_AVAILABLE(macos(10.0), ios(5.0), watchos(2.0), tvos(9.0));
 										
 /*!
 	@function	MusicSequenceGetIndTrack
@@ -666,7 +695,7 @@
 extern OSStatus
 MusicSequenceGetIndTrack(	MusicSequence 						inSequence,
 							UInt32 								inTrackIndex,
-							MusicTrack __nullable * __nonnull	outTrack)		__OSX_AVAILABLE_STARTING(__MAC_10_0,__IPHONE_5_0);
+							MusicTrack __nullable * __nonnull	outTrack)		API_AVAILABLE(macos(10.0), ios(5.0), watchos(2.0), tvos(9.0));
 
 /*!
 	@function	MusicSequenceGetTrackIndex
@@ -680,7 +709,7 @@
 extern OSStatus
 MusicSequenceGetTrackIndex(	MusicSequence 		inSequence,
 							MusicTrack 			inTrack,
-							UInt32				*outTrackIndex)					__OSX_AVAILABLE_STARTING(__MAC_10_0,__IPHONE_5_0);
+							UInt32				*outTrackIndex)					API_AVAILABLE(macos(10.0), ios(5.0), watchos(2.0), tvos(9.0));
 
 /*!
 	@function	MusicSequenceGetTempoTrack
@@ -693,7 +722,7 @@
 */
 extern OSStatus
 MusicSequenceGetTempoTrack(	MusicSequence						inSequence,
-							MusicTrack __nullable * __nonnull	outTrack)		__OSX_AVAILABLE_STARTING(__MAC_10_1,__IPHONE_5_0);
+							MusicTrack __nullable * __nonnull	outTrack)		API_AVAILABLE(macos(10.1), ios(5.0), watchos(2.0), tvos(9.0));
 
 
 /*!
@@ -710,7 +739,7 @@
 */
 extern OSStatus
 MusicSequenceSetAUGraph(	MusicSequence 	   inSequence,
-							AUGraph __nullable inGraph)							__OSX_AVAILABLE_STARTING(__MAC_10_0,__IPHONE_5_0);
+							AUGraph __nullable inGraph)							API_AVAILABLE(macos(10.0), ios(5.0), watchos(2.0), tvos(9.0));
 
 
 /*!
@@ -729,7 +758,7 @@
 */
 extern OSStatus
 MusicSequenceGetAUGraph(	MusicSequence 					inSequence,
-							AUGraph __nullable * __nonnull	outGraph)			__OSX_AVAILABLE_STARTING(__MAC_10_0,__IPHONE_5_0);
+							AUGraph __nullable * __nonnull	outGraph)			API_AVAILABLE(macos(10.0), ios(5.0), watchos(2.0), tvos(9.0));
 
 /*!
 	@function	MusicSequenceSetMIDIEndpoint
@@ -742,7 +771,7 @@
 */
 extern OSStatus
 MusicSequenceSetMIDIEndpoint(	MusicSequence 	inSequence,
-								MIDIEndpointRef	inEndpoint)						__OSX_AVAILABLE_STARTING(__MAC_10_1,__IPHONE_5_0) __WATCHOS_PROHIBITED __TVOS_PROHIBITED;
+								MIDIEndpointRef	inEndpoint)						API_AVAILABLE(macos(10.1), ios(5.0)) API_PROHIBITED(watchos, tvos);
 	
 /*!
 	@function	MusicSequenceSetSequenceType
@@ -771,7 +800,7 @@
 */
 extern OSStatus
 MusicSequenceSetSequenceType(	MusicSequence		inSequence,
-							MusicSequenceType		inType)						__OSX_AVAILABLE_STARTING(__MAC_10_5,__IPHONE_5_0);
+							MusicSequenceType		inType)						API_AVAILABLE(macos(10.5), ios(5.0), watchos(2.0), tvos(9.0));
 
 /*!
 	@function	MusicSequenceGetSequenceType
@@ -782,7 +811,7 @@
 */
 extern OSStatus
 MusicSequenceGetSequenceType(	MusicSequence		inSequence,
-							MusicSequenceType * 	outType)					__OSX_AVAILABLE_STARTING(__MAC_10_5,__IPHONE_5_0);
+							MusicSequenceType * 	outType)					API_AVAILABLE(macos(10.5), ios(5.0), watchos(2.0), tvos(9.0));
 
 
 /*!
@@ -799,7 +828,7 @@
 MusicSequenceFileLoad (MusicSequence				inSequence,
 						CFURLRef					inFileRef,
 						MusicSequenceFileTypeID		inFileTypeHint, // can be zero in many cases
-						MusicSequenceLoadFlags		inFlags)					__OSX_AVAILABLE_STARTING(__MAC_10_5,__IPHONE_5_0);
+						MusicSequenceLoadFlags		inFlags)					API_AVAILABLE(macos(10.5), ios(5.0), watchos(2.0), tvos(9.0));
 
 /*!
 	@function	MusicSequenceFileLoadData
@@ -816,7 +845,7 @@
 MusicSequenceFileLoadData (MusicSequence			inSequence,
 						CFDataRef					inData,
 						MusicSequenceFileTypeID		inFileTypeHint, // can be zero in many cases
-						MusicSequenceLoadFlags		inFlags)					__OSX_AVAILABLE_STARTING(__MAC_10_5,__IPHONE_5_0);
+						MusicSequenceLoadFlags		inFlags)					API_AVAILABLE(macos(10.5), ios(5.0), watchos(2.0), tvos(9.0));
 
 /*!
 	@function	MusicSequenceSetSMPTEResolution
@@ -902,7 +931,7 @@
 						CFURLRef					inFileRef,
 						MusicSequenceFileTypeID		inFileType,
 						MusicSequenceFileFlags		inFlags,
-						SInt16						inResolution)				__OSX_AVAILABLE_STARTING(__MAC_10_5,__IPHONE_5_0);
+						SInt16						inResolution)				API_AVAILABLE(macos(10.5), ios(5.0), watchos(2.0), tvos(9.0));
 
 /*!
 	@function	MusicSequenceFileCreateData
@@ -921,7 +950,7 @@
 						MusicSequenceFileTypeID				inFileType,
 						MusicSequenceFileFlags				inFlags,
 						SInt16								inResolution,
-						CFDataRef __nullable * __nonnull	outData)			__OSX_AVAILABLE_STARTING(__MAC_10_5,__IPHONE_5_0);
+						CFDataRef __nullable * __nonnull	outData)			API_AVAILABLE(macos(10.5), ios(5.0), watchos(2.0), tvos(9.0));
 
 
 /*!
@@ -930,7 +959,7 @@
 	@param		inSequence		the sequence
 */
 extern OSStatus
-MusicSequenceReverse(		MusicSequence	inSequence)							__OSX_AVAILABLE_STARTING(__MAC_10_0,__IPHONE_5_0);
+MusicSequenceReverse(		MusicSequence	inSequence)							API_AVAILABLE(macos(10.0), ios(5.0), watchos(2.0), tvos(9.0));
 
 /*!
 	@function	MusicSequenceGetSecondsForBeats
@@ -943,7 +972,7 @@
 extern OSStatus
 MusicSequenceGetSecondsForBeats(	MusicSequence		inSequence,
 									MusicTimeStamp		inBeats,
-									Float64 *			outSeconds)				__OSX_AVAILABLE_STARTING(__MAC_10_2,__IPHONE_5_0);
+									Float64 *			outSeconds)				API_AVAILABLE(macos(10.2), ios(5.0), watchos(2.0), tvos(9.0));
 
 /*!
 	@function	MusicSequenceGetBeatsForSeconds
@@ -956,7 +985,7 @@
 extern OSStatus
 MusicSequenceGetBeatsForSeconds(	MusicSequence		inSequence,
 									Float64				inSeconds,
-									MusicTimeStamp *	outBeats)				__OSX_AVAILABLE_STARTING(__MAC_10_2,__IPHONE_5_0);
+									MusicTimeStamp *	outBeats)				API_AVAILABLE(macos(10.2), ios(5.0), watchos(2.0), tvos(9.0));
 
 /*!
 	@function	MusicSequenceSetUserCallback
@@ -984,12 +1013,12 @@
 extern OSStatus
 MusicSequenceSetUserCallback(	MusicSequence							inSequence,
 								MusicSequenceUserCallback __nullable	inCallback,
-								void * __nullable						inClientData)		__OSX_AVAILABLE_STARTING(__MAC_10_3,__IPHONE_5_0);
+								void * __nullable						inClientData)		API_AVAILABLE(macos(10.3), ios(5.0), watchos(2.0), tvos(9.0));
 
 /*!
 	@function	MusicSequenceBeatsToBarBeatTime
 	@abstract	Convenience function to format a sequence's beat time to its bar-beat time
-	@discussion	see <AudioToolbox/CAClock.h>. The sequence's tempo track Time Sig events are used to 
+	@discussion	The sequence's tempo track Time Sig events are used to
 				to calculate the bar-beat representation. If there are no Time Sig events added to the sequence
 				4/4 is assumed. A Time Sig event is a MIDI Meta Event as specified for MIDI files.
 	@param		inSequence		the sequence
@@ -1001,12 +1030,12 @@
 MusicSequenceBeatsToBarBeatTime(MusicSequence				inSequence,
 								MusicTimeStamp				inBeats,
 								UInt32						inSubbeatDivisor,
-								CABarBeatTime *				outBarBeatTime)		__OSX_AVAILABLE_STARTING(__MAC_10_5,__IPHONE_5_0);
+								CABarBeatTime *				outBarBeatTime)		API_AVAILABLE(macos(10.5), ios(5.0), watchos(2.0), tvos(9.0));
 
 /*!
 	@function	MusicSequenceBarBeatTimeToBeats
 	@abstract	Convenience function to format a bar-beat time to a sequence's beat time
-	@discussion	see <AudioToolbox/CAClock.h>. The sequence's tempo track Time Sig events are used to 
+	@discussion	The sequence's tempo track Time Sig events are used to
 				to calculate the bar-beat representation. If there are no Time Sig events added to the sequence
 				4/4 is assumed. A Time Sig event is a MIDI Meta Event as specified for MIDI files.
 	@param		inSequence		the sequence
@@ -1016,7 +1045,7 @@
 extern OSStatus
 MusicSequenceBarBeatTimeToBeats(MusicSequence				inSequence,
 								const CABarBeatTime *		inBarBeatTime,
-								MusicTimeStamp *			outBeats)			__OSX_AVAILABLE_STARTING(__MAC_10_5,__IPHONE_5_0);
+								MusicTimeStamp *			outBeats)			API_AVAILABLE(macos(10.5), ios(5.0), watchos(2.0), tvos(9.0));
 
 /*!
 	@function	MusicSequenceGetInfoDictionary
@@ -1033,7 +1062,7 @@
 CF_IMPLICIT_BRIDGING_ENABLED
 
 extern CFDictionaryRef
-MusicSequenceGetInfoDictionary(	MusicSequence				inSequence)			__OSX_AVAILABLE_STARTING(__MAC_10_5,__IPHONE_5_0);
+MusicSequenceGetInfoDictionary(	MusicSequence				inSequence)			API_AVAILABLE(macos(10.5), ios(5.0), watchos(2.0), tvos(9.0));
 
 CF_IMPLICIT_BRIDGING_DISABLED
 
@@ -1054,7 +1083,7 @@
 */
 extern OSStatus
 MusicTrackGetSequence(	MusicTrack 			inTrack,
-						MusicSequence __nullable * __nonnull outSequence)		__OSX_AVAILABLE_STARTING(__MAC_10_0,__IPHONE_5_0);
+						MusicSequence __nullable * __nonnull outSequence)		API_AVAILABLE(macos(10.0), ios(5.0), watchos(2.0), tvos(9.0));
 
 /*!
 	@function	MusicTrackSetDestNode
@@ -1066,7 +1095,7 @@
 */
 extern OSStatus
 MusicTrackSetDestNode(	MusicTrack 			inTrack,
-						AUNode				inNode)								__OSX_AVAILABLE_STARTING(__MAC_10_0,__IPHONE_5_0);
+						AUNode				inNode)								API_AVAILABLE(macos(10.0), ios(5.0), watchos(2.0), tvos(9.0));
 
 /*!
 	@function	MusicTrackSetDestMIDIEndpoint
@@ -1077,7 +1106,7 @@
 */
 extern OSStatus
 MusicTrackSetDestMIDIEndpoint(	MusicTrack			inTrack,
-								MIDIEndpointRef		inEndpoint)					__OSX_AVAILABLE_STARTING(__MAC_10_1,__IPHONE_5_0) __WATCHOS_PROHIBITED __TVOS_PROHIBITED;
+								MIDIEndpointRef		inEndpoint)					API_AVAILABLE(macos(10.1), ios(5.0)) API_PROHIBITED(watchos, tvos);
 	
 /*!
 	@function	MusicTrackGetDestNode
@@ -1089,7 +1118,7 @@
 */
 extern OSStatus
 MusicTrackGetDestNode(			MusicTrack 			inTrack,
-								AUNode *			outNode)					__OSX_AVAILABLE_STARTING(__MAC_10_1,__IPHONE_5_0);
+								AUNode *			outNode)					API_AVAILABLE(macos(10.1), ios(5.0), watchos(2.0), tvos(9.0));
 
 /*!
 	@function	MusicTrackGetDestMIDIEndpoint
@@ -1101,7 +1130,7 @@
 */
 extern OSStatus
 MusicTrackGetDestMIDIEndpoint(	MusicTrack			inTrack,
-								MIDIEndpointRef	*	outEndpoint)				__OSX_AVAILABLE_STARTING(__MAC_10_1,__IPHONE_5_0) __WATCHOS_PROHIBITED __TVOS_PROHIBITED;
+								MIDIEndpointRef	*	outEndpoint)				API_AVAILABLE(macos(10.1), ios(5.0)) API_PROHIBITED(watchos, tvos);
 	
 /*!
 	@function	MusicTrackSetProperty
@@ -1116,7 +1145,7 @@
 MusicTrackSetProperty(	MusicTrack 			inTrack,
 						UInt32 				inPropertyID,
 						void				*inData,
-						UInt32				inLength)							__OSX_AVAILABLE_STARTING(__MAC_10_0,__IPHONE_5_0);
+						UInt32				inLength)							API_AVAILABLE(macos(10.0), ios(5.0), watchos(2.0), tvos(9.0));
 
 /*!
 	@function	MusicTrackGetProperty
@@ -1135,7 +1164,7 @@
 MusicTrackGetProperty(	MusicTrack 			inTrack,
 						UInt32 				inPropertyID,
 						void				*outData,
-						UInt32				*ioLength)							__OSX_AVAILABLE_STARTING(__MAC_10_0,__IPHONE_5_0);
+						UInt32				*ioLength)							API_AVAILABLE(macos(10.0), ios(5.0), watchos(2.0), tvos(9.0));
 
 
 //~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
@@ -1158,7 +1187,7 @@
 MusicTrackMoveEvents(	MusicTrack 			inTrack,
 						MusicTimeStamp		inStartTime,
 						MusicTimeStamp		inEndTime,
-						MusicTimeStamp		inMoveTime)							__OSX_AVAILABLE_STARTING(__MAC_10_0,__IPHONE_5_0);
+						MusicTimeStamp		inMoveTime)							API_AVAILABLE(macos(10.0), ios(5.0), watchos(2.0), tvos(9.0));
 
 /*!
 	@function	MusicTrackClear
@@ -1171,7 +1200,7 @@
 extern OSStatus
 MusicTrackClear(		MusicTrack 			inTrack,
 						MusicTimeStamp		inStartTime,
-						MusicTimeStamp		inEndTime)							__OSX_AVAILABLE_STARTING(__MAC_10_0,__IPHONE_5_0);
+						MusicTimeStamp		inEndTime)							API_AVAILABLE(macos(10.0), ios(5.0), watchos(2.0), tvos(9.0));
 
 /*!
 	@function	MusicTrackCut
@@ -1187,7 +1216,7 @@
 extern OSStatus
 MusicTrackCut(			MusicTrack 			inTrack,
 						MusicTimeStamp		inStartTime,
-						MusicTimeStamp		inEndTime)							__OSX_AVAILABLE_STARTING(__MAC_10_0,__IPHONE_5_0);
+						MusicTimeStamp		inEndTime)							API_AVAILABLE(macos(10.0), ios(5.0), watchos(2.0), tvos(9.0));
 
 /*!
 	@function	MusicTrackCopyInsert
@@ -1209,7 +1238,7 @@
 						MusicTimeStamp		inSourceStartTime,
 						MusicTimeStamp		inSourceEndTime,
 						MusicTrack 			inDestTrack,
-						MusicTimeStamp		inDestInsertTime)					__OSX_AVAILABLE_STARTING(__MAC_10_0,__IPHONE_5_0);
+						MusicTimeStamp		inDestInsertTime)					API_AVAILABLE(macos(10.0), ios(5.0), watchos(2.0), tvos(9.0));
 
 /*!
 	@function	MusicTrackMerge
@@ -1230,7 +1259,7 @@
 						MusicTimeStamp		inSourceStartTime,
 						MusicTimeStamp		inSourceEndTime,
 						MusicTrack 			inDestTrack,
-						MusicTimeStamp		inDestInsertTime)					__OSX_AVAILABLE_STARTING(__MAC_10_0,__IPHONE_5_0);
+						MusicTimeStamp		inDestInsertTime)					API_AVAILABLE(macos(10.0), ios(5.0), watchos(2.0), tvos(9.0));
 
 
 //=====================================================================================================================
@@ -1255,7 +1284,7 @@
 extern OSStatus
 MusicTrackNewMIDINoteEvent(			MusicTrack 					inTrack,
 									MusicTimeStamp				inTimeStamp,
-									const MIDINoteMessage *		inMessage)		__OSX_AVAILABLE_STARTING(__MAC_10_0,__IPHONE_5_0);
+									const MIDINoteMessage *		inMessage)		API_AVAILABLE(macos(10.0), ios(5.0), watchos(2.0), tvos(9.0));
 
 /*!
 	@function	MusicTrackNewMIDIChannelEvent
@@ -1268,7 +1297,7 @@
 extern OSStatus
 MusicTrackNewMIDIChannelEvent(		MusicTrack 					inTrack,
 									MusicTimeStamp				inTimeStamp,
-									const MIDIChannelMessage *	inMessage)		__OSX_AVAILABLE_STARTING(__MAC_10_0,__IPHONE_5_0);
+									const MIDIChannelMessage *	inMessage)		API_AVAILABLE(macos(10.0), ios(5.0), watchos(2.0), tvos(9.0));
 
 /*!
 	@function	MusicTrackNewMIDIRawDataEvent
@@ -1281,7 +1310,7 @@
 extern OSStatus
 MusicTrackNewMIDIRawDataEvent(		MusicTrack 					inTrack,
 									MusicTimeStamp				inTimeStamp,
-									const MIDIRawData *			inRawData)		__OSX_AVAILABLE_STARTING(__MAC_10_0,__IPHONE_5_0);
+									const MIDIRawData *			inRawData)		API_AVAILABLE(macos(10.0), ios(5.0), watchos(2.0), tvos(9.0));
 
 /*!
 	@function	MusicTrackNewExtendedNoteEvent
@@ -1294,7 +1323,7 @@
 extern OSStatus
 MusicTrackNewExtendedNoteEvent(		MusicTrack 					inTrack,
 									MusicTimeStamp				inTimeStamp,
-									const ExtendedNoteOnEvent	*inInfo)		__OSX_AVAILABLE_STARTING(__MAC_10_0,__IPHONE_5_0);
+									const ExtendedNoteOnEvent	*inInfo)		API_AVAILABLE(macos(10.0), ios(5.0), watchos(2.0), tvos(9.0));
 										
 /*!
 	@function	MusicTrackNewParameterEvent
@@ -1307,7 +1336,7 @@
 extern OSStatus
 MusicTrackNewParameterEvent(		MusicTrack 					inTrack,
 									MusicTimeStamp				inTimeStamp,
-									const ParameterEvent *		inInfo)			__OSX_AVAILABLE_STARTING(__MAC_10_2,__IPHONE_5_0);
+									const ParameterEvent *		inInfo)			API_AVAILABLE(macos(10.2), ios(5.0), watchos(2.0), tvos(9.0));
 										
 /*!
 	@function	MusicTrackNewExtendedTempoEvent
@@ -1320,7 +1349,7 @@
 extern OSStatus
 MusicTrackNewExtendedTempoEvent(	MusicTrack 					inTrack,
 									MusicTimeStamp				inTimeStamp,
-									Float64						inBPM)			__OSX_AVAILABLE_STARTING(__MAC_10_0,__IPHONE_5_0);
+									Float64						inBPM)			API_AVAILABLE(macos(10.0), ios(5.0), watchos(2.0), tvos(9.0));
 										
 /*!
 	@function	MusicTrackNewMetaEvent
@@ -1333,7 +1362,7 @@
 extern OSStatus
 MusicTrackNewMetaEvent(				MusicTrack 					inTrack,
 									MusicTimeStamp				inTimeStamp,
-									const MIDIMetaEvent *		inMetaEvent)	__OSX_AVAILABLE_STARTING(__MAC_10_0,__IPHONE_5_0);
+									const MIDIMetaEvent *		inMetaEvent)	API_AVAILABLE(macos(10.0), ios(5.0), watchos(2.0), tvos(9.0));
 										
 /*!
 	@function	MusicEventUserData
@@ -1346,7 +1375,7 @@
 extern OSStatus
 MusicTrackNewUserEvent(				MusicTrack 					inTrack,
 									MusicTimeStamp				inTimeStamp,
-									const MusicEventUserData *	inUserData)		__OSX_AVAILABLE_STARTING(__MAC_10_0,__IPHONE_5_0);
+									const MusicEventUserData *	inUserData)		API_AVAILABLE(macos(10.0), ios(5.0), watchos(2.0), tvos(9.0));
 
 /*!
 	@function	MusicTrackNewAUPresetEvent
@@ -1359,7 +1388,7 @@
 extern OSStatus
 MusicTrackNewAUPresetEvent(			MusicTrack 					inTrack,
 									MusicTimeStamp			 	inTimeStamp,
-									const AUPresetEvent *		inPresetEvent)	__OSX_AVAILABLE_STARTING(__MAC_10_3,__IPHONE_5_0);
+									const AUPresetEvent *		inPresetEvent)	API_AVAILABLE(macos(10.3), ios(5.0), watchos(2.0), tvos(9.0));
 
 
 
@@ -1394,7 +1423,7 @@
 */
 extern OSStatus
 NewMusicEventIterator(		MusicTrack 									inTrack,
-							MusicEventIterator __nullable * __nonnull	outIterator)	__OSX_AVAILABLE_STARTING(__MAC_10_0,__IPHONE_5_0);
+							MusicEventIterator __nullable * __nonnull	outIterator)	API_AVAILABLE(macos(10.0), ios(5.0), watchos(2.0), tvos(9.0));
 													
 /*!
 	@function	DisposeMusicEventIterator
@@ -1402,7 +1431,7 @@
 	@param		inIterator		the iterator
 */
 extern OSStatus
-DisposeMusicEventIterator(			MusicEventIterator	inIterator)				__OSX_AVAILABLE_STARTING(__MAC_10_0,__IPHONE_5_0);
+DisposeMusicEventIterator(			MusicEventIterator	inIterator)				API_AVAILABLE(macos(10.0), ios(5.0), watchos(2.0), tvos(9.0));
 
 /*!
 	@function	MusicEventIteratorSeek
@@ -1418,7 +1447,7 @@
 */
 extern OSStatus
 MusicEventIteratorSeek(				MusicEventIterator 	inIterator,
-									MusicTimeStamp 		inTimeStamp)			__OSX_AVAILABLE_STARTING(__MAC_10_0,__IPHONE_5_0);
+									MusicTimeStamp 		inTimeStamp)			API_AVAILABLE(macos(10.0), ios(5.0), watchos(2.0), tvos(9.0));
 
 /*!
 	@function	MusicEventIteratorNextEvent
@@ -1431,7 +1460,7 @@
 	@param		inIterator		the iterator
 */
 extern OSStatus
-MusicEventIteratorNextEvent(		MusicEventIterator 	inIterator)				__OSX_AVAILABLE_STARTING(__MAC_10_0,__IPHONE_5_0);
+MusicEventIteratorNextEvent(		MusicEventIterator 	inIterator)				API_AVAILABLE(macos(10.0), ios(5.0), watchos(2.0), tvos(9.0));
 
 /*!
 	@function	MusicEventIteratorPreviousEvent
@@ -1443,7 +1472,7 @@
 	@param		inIterator		the iterator
 */
 extern OSStatus
-MusicEventIteratorPreviousEvent(	MusicEventIterator 	inIterator)				__OSX_AVAILABLE_STARTING(__MAC_10_0,__IPHONE_5_0);
+MusicEventIteratorPreviousEvent(	MusicEventIterator 	inIterator)				API_AVAILABLE(macos(10.0), ios(5.0), watchos(2.0), tvos(9.0));
 
 /*!
 	@function	MusicEventIteratorGetEventInfo
@@ -1465,7 +1494,7 @@
 									MusicTimeStamp *		outTimeStamp,
 									MusicEventType *		outEventType,
 									const void * __nullable * __nonnull outEventData,
-									UInt32 *				outEventDataSize)	__OSX_AVAILABLE_STARTING(__MAC_10_0,__IPHONE_5_0);
+									UInt32 *				outEventDataSize)	API_AVAILABLE(macos(10.0), ios(5.0), watchos(2.0), tvos(9.0));
 	
 /*!
 	@function	MusicEventIteratorSetEventInfo
@@ -1481,7 +1510,7 @@
 extern OSStatus
 MusicEventIteratorSetEventInfo(		MusicEventIterator 		inIterator,
 									MusicEventType			inEventType,
-									const void *			inEventData)		__OSX_AVAILABLE_STARTING(__MAC_10_2,__IPHONE_5_0);
+									const void *			inEventData)		API_AVAILABLE(macos(10.2), ios(5.0), watchos(2.0), tvos(9.0));
 
 /*!
 	@function	MusicEventIteratorSetEventTime
@@ -1495,7 +1524,7 @@
 */
 extern OSStatus
 MusicEventIteratorSetEventTime(		MusicEventIterator 		inIterator,
-									MusicTimeStamp			inTimeStamp)		__OSX_AVAILABLE_STARTING(__MAC_10_0,__IPHONE_5_0);
+									MusicTimeStamp			inTimeStamp)		API_AVAILABLE(macos(10.0), ios(5.0), watchos(2.0), tvos(9.0));
 
 /*!
 	@function	MusicEventIteratorDeleteEvent
@@ -1505,7 +1534,7 @@
 	@param		inIterator		the iterator
 */
 extern OSStatus
-MusicEventIteratorDeleteEvent(		MusicEventIterator	 	inIterator)			__OSX_AVAILABLE_STARTING(__MAC_10_0,__IPHONE_5_0);
+MusicEventIteratorDeleteEvent(		MusicEventIterator	 	inIterator)			API_AVAILABLE(macos(10.0), ios(5.0), watchos(2.0), tvos(9.0));
 
 /*!
 	@function	MusicEventIteratorHasPreviousEvent
@@ -1526,7 +1555,7 @@
 */
 extern OSStatus
 MusicEventIteratorHasPreviousEvent(	MusicEventIterator 	inIterator,
-									Boolean	*			outHasPrevEvent)		__OSX_AVAILABLE_STARTING(__MAC_10_0,__IPHONE_5_0);
+									Boolean	*			outHasPrevEvent)		API_AVAILABLE(macos(10.0), ios(5.0), watchos(2.0), tvos(9.0));
 
 /*!
 	@function	MusicEventIteratorHasNextEvent
@@ -1547,7 +1576,7 @@
 */
 extern OSStatus
 MusicEventIteratorHasNextEvent(		MusicEventIterator	inIterator,
-									Boolean	*			outHasNextEvent)		__OSX_AVAILABLE_STARTING(__MAC_10_0,__IPHONE_5_0);
+									Boolean	*			outHasNextEvent)		API_AVAILABLE(macos(10.0), ios(5.0), watchos(2.0), tvos(9.0));
 
 /*!
 	@function	MusicEventIteratorHasCurrentEvent
@@ -1557,7 +1586,7 @@
 */
 extern OSStatus
 MusicEventIteratorHasCurrentEvent(	MusicEventIterator	inIterator,
-									Boolean	*			outHasCurEvent)			__OSX_AVAILABLE_STARTING(__MAC_10_2,__IPHONE_5_0);
+									Boolean	*			outHasCurEvent)			API_AVAILABLE(macos(10.2), ios(5.0), watchos(2.0), tvos(9.0));
 
 
 
@@ -1571,7 +1600,7 @@
 #if !TARGET_RT_64_BIT
 extern OSStatus
 MusicSequenceLoadSMFData(	MusicSequence	inSequence,
-							CFDataRef		inData)					__OSX_AVAILABLE_BUT_DEPRECATED(__MAC_10_2,__MAC_10_5, __IPHONE_NA, __IPHONE_NA);
+							CFDataRef		inData)					API_DEPRECATED("no longer supported", macos(10.2, 10.5)) API_UNAVAILABLE(ios, watchos, tvos);
 #endif // !TARGET_RT_64_BIT
 
 
@@ -1583,30 +1612,30 @@
 extern OSStatus
 MusicSequenceLoadSMFWithFlags(		MusicSequence			inSequence,
 									const struct FSRef *			inFileRef,
-									MusicSequenceLoadFlags	inFlags)	__OSX_AVAILABLE_BUT_DEPRECATED(__MAC_10_3,__MAC_10_5, __IPHONE_NA, __IPHONE_NA);
+									MusicSequenceLoadFlags	inFlags)	API_DEPRECATED("no longer supported", macos(10.3, 10.5)) API_UNAVAILABLE(ios, watchos, tvos);
 
 extern OSStatus
 MusicSequenceLoadSMFDataWithFlags(	MusicSequence	inSequence,
 									CFDataRef				inData,
-									MusicSequenceLoadFlags	inFlags)	__OSX_AVAILABLE_BUT_DEPRECATED(__MAC_10_3,__MAC_10_5, __IPHONE_NA, __IPHONE_NA);
+									MusicSequenceLoadFlags	inFlags)	API_DEPRECATED("no longer supported", macos(10.3, 10.5)) API_UNAVAILABLE(ios, watchos, tvos);
 // inFlags must be zero
 extern OSStatus
 MusicSequenceSaveMIDIFile(	MusicSequence	inSequence,
 							const struct FSRef *inParentDirectory,
 							CFStringRef		inFileName,
 							UInt16			inResolution,
-							UInt32			inFlags)				__OSX_AVAILABLE_BUT_DEPRECATED(__MAC_10_4,__MAC_10_5, __IPHONE_NA, __IPHONE_NA);
+							UInt32			inFlags)				API_DEPRECATED("no longer supported", macos(10.4, 10.5)) API_UNAVAILABLE(ios, watchos, tvos);
 
 extern OSStatus
 MusicSequenceSaveSMFData(	MusicSequence	inSequence,
 							CFDataRef __nullable * __nonnull outData,
-							UInt16			inResolution)			__OSX_AVAILABLE_BUT_DEPRECATED(__MAC_10_2,__MAC_10_5, __IPHONE_NA, __IPHONE_NA);
+							UInt16			inResolution)			API_DEPRECATED("no longer supported", macos(10.2, 10.5)) API_UNAVAILABLE(ios, watchos, tvos);
 
 extern OSStatus
 NewMusicTrackFrom(		MusicTrack			inSourceTrack,
 						MusicTimeStamp		inSourceStartTime,
 						MusicTimeStamp		inSourceEndTime,
-						MusicTrack __nullable * __nonnull outNewTrack)	__OSX_AVAILABLE_BUT_DEPRECATED(__MAC_10_0,__MAC_10_6, __IPHONE_NA, __IPHONE_NA);
+						MusicTrack __nullable * __nonnull outNewTrack)	API_DEPRECATED("no longer supported", macos(10.0, 10.6)) API_UNAVAILABLE(ios, watchos, tvos);
 
 enum {
 	kMusicEventType_ExtendedControl			= 2
@@ -1623,7 +1652,7 @@
 MusicTrackNewExtendedControlEvent(	MusicTrack 					inTrack,
 									MusicTimeStamp				inTimeStamp,
 									const ExtendedControlEvent	*inInfo)		
-																	__OSX_AVAILABLE_BUT_DEPRECATED(__MAC_10_0,__MAC_10_7, __IPHONE_NA, __IPHONE_NA);
+																	API_DEPRECATED("no longer supported", macos(10.0, 10.7)) API_UNAVAILABLE(ios, watchos, tvos);
 
 #if defined(__cplusplus)
 }

```