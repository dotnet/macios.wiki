#AudioToolbox.framework
https://github.com/xamarin/xamarin-macios/pull/4559

``` diff
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AUAudioUnit.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AUAudioUnit.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AUAudioUnit.h	2018-04-27 19:22:07.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AUAudioUnit.h	2018-05-30 21:11:19.000000000 -0700
@@ -16,6 +16,12 @@
 #import <CoreAudio/AudioHardwareBase.h>
 #endif
 
+#if __has_include(<CoreMIDI/MIDICapabilityInquiry.h>)
+  #import <CoreMIDI/MIDICapabilityInquiry.h>
+#else
+    typedef uint8_t MIDIChannelNumber;
+#endif // __has_include(<CoreMIDI/MIDICapabilityInquiry.h>)
+
 NS_ASSUME_NONNULL_BEGIN
 
 // forward declarations
@@ -23,6 +29,9 @@
 @class AUAudioUnitBusArray;
 @class AUAudioUnitBus;
 @class AUAudioUnitPreset;
+@class MIDICIProfile;
+@class MIDICIProfileState;
+
 @protocol AUAudioUnitFactory;
 
 // =================================================================================================
@@ -227,6 +236,20 @@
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
@@ -303,7 +326,7 @@
 		with a v3 audio unit, all major pieces of functionality are bridged between the
 		two API's. This header describes, for each v3 method or property, the v2 equivalent.
 */
-NS_CLASS_AVAILABLE(10_11, 9_0)
+OS_EXPORT API_AVAILABLE(macos(10.11), ios(9.0), watchos(2.0), tvos(9.0))
 @interface AUAudioUnit : NSObject
 
 - (instancetype)init NS_UNAVAILABLE;
@@ -828,6 +851,66 @@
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
@@ -961,7 +1044,7 @@
 		
 		The bus array is bridged to the v2 property kAudioUnitProperty_ElementCount.
 */
-NS_CLASS_AVAILABLE(10_11, 9_0)
+OS_EXPORT API_AVAILABLE(macos(10.11), ios(9.0), watchos(2.0), tvos(9.0))
 @interface AUAudioUnitBusArray : NSObject <NSFastEnumeration>
 
 - (instancetype)init NS_UNAVAILABLE;
@@ -1019,7 +1102,7 @@
 /*!	@class	AUAudioUnitBus
 	@brief	An input or output connection point on an audio unit.
 */
-NS_CLASS_AVAILABLE(10_11, 9_0)
+OS_EXPORT API_AVAILABLE(macos(10.11), ios(9.0), watchos(2.0), tvos(9.0))
 @interface AUAudioUnitBus : NSObject
 
 /*!	@property	format
@@ -1144,7 +1227,7 @@
 	@brief	A collection of parameter settings provided by the audio unit implementor, producing a
 			useful sound or starting point.
 */
-NS_CLASS_AVAILABLE(10_11, 9_0)
+OS_EXPORT API_AVAILABLE(macos(10.11), ios(9.0), watchos(2.0), tvos(9.0))
 @interface AUAudioUnitPreset : NSObject <NSSecureCoding>
 
 /*!	@property	number
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AUAudioUnitImplementation.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AUAudioUnitImplementation.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AUAudioUnitImplementation.h	2018-04-25 16:47:57.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AUAudioUnitImplementation.h	2018-05-31 01:40:20.000000000 -0700
@@ -396,7 +396,7 @@
 		Hosts should not access this class; it will be instantiated when needed when creating an
 		AUAudioUnit.
 */
-NS_CLASS_AVAILABLE(10_11, 9_0)
+OS_EXPORT API_AVAILABLE(macos(10.11), ios(9.0), watchos(2.0), tvos(9.0))
 @interface AUAudioUnitV2Bridge : AUAudioUnit
 @end
 
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AUComponent.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AUComponent.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AUComponent.h	2018-04-27 19:22:07.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AUComponent.h	2018-05-30 21:11:19.000000000 -0700
@@ -74,6 +74,8 @@
 
 CF_ASSUME_NONNULL_BEGIN
 
+#define AU_SUPPORT_INTERAPP_AUDIO (TARGET_OS_IPHONE && !(0 && !TARGET_OS_SIMULATOR && !TARGET_OS_EMBEDDED))
+
 #ifdef __cplusplus
 extern "C" {
 #endif
@@ -202,7 +204,7 @@
 	kAudioUnitType_MIDIProcessor			= 'aumi'
 };
 
-#if TARGET_OS_IPHONE
+#if AU_SUPPORT_INTERAPP_AUDIO
 /*!
     @enum           Audio Unit Types (for inter-app audio)
     @abstract		types of inter-app audio units
@@ -569,7 +571,7 @@
 */
 CF_ENUM(UInt32) {
 	kAudioUnitSubType_StereoMixer			= 'smxr',
-	kAudioUnitSubType_3DMixer __OSX_AVAILABLE_BUT_DEPRECATED(__MAC_10_3, __MAC_10_10, __IPHONE_NA, __IPHONE_NA)
+	kAudioUnitSubType_3DMixer API_DEPRECATED("no longer supported", macos(10.3, 10.10)) API_UNAVAILABLE(ios, watchos, tvos)
 											= '3dmx',
 											// use kAudioUnitSubType_SpatialMixer instead
 };
@@ -813,7 +815,7 @@
 };
 
 
-#if TARGET_OS_IPHONE
+#if AU_SUPPORT_INTERAPP_AUDIO
 /*!
     @enum       AudioComponent errors for inter-app audio
     
@@ -1096,7 +1098,7 @@
 		CFNotificationCenterGetLocalCenter(), using an object of NULL.
 */
 extern const CFStringRef kAudioComponentRegistrationsChangedNotification
-												__OSX_AVAILABLE_STARTING(__MAC_10_11, __IPHONE_7_0);
+												API_AVAILABLE(macos(10.11), ios(7.0), watchos(2.0), tvos(9.0));
 
 /*!
 	@constant kAudioComponentInstanceInvalidationNotification
@@ -1117,7 +1119,7 @@
 	}];
 */
 extern const CFStringRef kAudioComponentInstanceInvalidationNotification
-												__OSX_AVAILABLE_STARTING(__MAC_10_11, __IPHONE_9_0);
+												API_AVAILABLE(macos(10.11), ios(9.0), watchos(2.0), tvos(9.0));
 
 
 //================================================================================================
@@ -1143,7 +1145,7 @@
 */
 extern OSStatus
 AudioUnitInitialize(				AudioUnit				inUnit)						
-												__OSX_AVAILABLE_STARTING(__MAC_10_0,__IPHONE_2_0);
+												API_AVAILABLE(macos(10.0), ios(2.0), watchos(2.0), tvos(9.0));
 
 /*!
 	@function		AudioUnitUninitialize
@@ -1163,7 +1165,7 @@
 */
 extern OSStatus
 AudioUnitUninitialize(				AudioUnit				inUnit)						
-												__OSX_AVAILABLE_STARTING(__MAC_10_0,__IPHONE_2_0);
+												API_AVAILABLE(macos(10.0), ios(2.0), watchos(2.0), tvos(9.0));
 
 
 /*!
@@ -1199,7 +1201,7 @@
 									AudioUnitElement		inElement,
 									UInt32 * __nullable		outDataSize,
 									Boolean * __nullable	outWritable)			
-												__OSX_AVAILABLE_STARTING(__MAC_10_0,__IPHONE_2_0);
+												API_AVAILABLE(macos(10.0), ios(2.0), watchos(2.0), tvos(9.0));
 
 /*!
 	@function		AudioUnitGetProperty
@@ -1231,7 +1233,7 @@
 									AudioUnitElement		inElement,
 									void *					outData,
 									UInt32 *				ioDataSize)				
-												__OSX_AVAILABLE_STARTING(__MAC_10_0,__IPHONE_2_0);
+												API_AVAILABLE(macos(10.0), ios(2.0), watchos(2.0), tvos(9.0));
 
 /*!
 	@function		AudioUnitSetProperty
@@ -1265,7 +1267,7 @@
 									AudioUnitElement		inElement,
 									const void * __nullable	inData,
 									UInt32					inDataSize)				
-												__OSX_AVAILABLE_STARTING(__MAC_10_0,__IPHONE_2_0);
+												API_AVAILABLE(macos(10.0), ios(2.0), watchos(2.0), tvos(9.0));
 
 /*!
 	@function		AudioUnitAddPropertyListener
@@ -1294,7 +1296,7 @@
 									AudioUnitPropertyID				inID,
 									AudioUnitPropertyListenerProc	inProc,
 									void * __nullable				inProcUserData)
-												__OSX_AVAILABLE_STARTING(__MAC_10_0,__IPHONE_2_0);
+												API_AVAILABLE(macos(10.0), ios(2.0), watchos(2.0), tvos(9.0));
 
 /*!
 	@function		AudioUnitRemovePropertyListenerWithUserData
@@ -1319,7 +1321,7 @@
 									AudioUnitPropertyID				inID,
 									AudioUnitPropertyListenerProc	inProc,
 									void * __nullable				inProcUserData)
-												__OSX_AVAILABLE_STARTING(__MAC_10_5,__IPHONE_2_0);
+												API_AVAILABLE(macos(10.5), ios(2.0), watchos(2.0), tvos(9.0));
 
 /*!
 	@function		AudioUnitAddRenderNotify
@@ -1347,7 +1349,7 @@
 AudioUnitAddRenderNotify(			AudioUnit				inUnit,
 									AURenderCallback		inProc,
 									void * __nullable		inProcUserData)
-												__OSX_AVAILABLE_STARTING(__MAC_10_2,__IPHONE_2_0);
+												API_AVAILABLE(macos(10.2), ios(2.0), watchos(2.0), tvos(9.0));
 
 /*!
 	@function		AudioUnitRemoveRenderNotify
@@ -1367,7 +1369,7 @@
 AudioUnitRemoveRenderNotify(		AudioUnit				inUnit,
 									AURenderCallback		inProc,
 									void * __nullable		inProcUserData)
-												__OSX_AVAILABLE_STARTING(__MAC_10_2,__IPHONE_2_0);
+												API_AVAILABLE(macos(10.2), ios(2.0), watchos(2.0), tvos(9.0));
 
 /*!
 	@function		AudioUnitGetParameter
@@ -1394,7 +1396,7 @@
 									AudioUnitScope				inScope,
 									AudioUnitElement			inElement,
 									AudioUnitParameterValue *	outValue)			
-												__OSX_AVAILABLE_STARTING(__MAC_10_0,__IPHONE_2_0);
+												API_AVAILABLE(macos(10.0), ios(2.0), watchos(2.0), tvos(9.0));
 
 /*!
 	@function		AudioUnitSetParameter
@@ -1426,7 +1428,7 @@
 									AudioUnitElement			inElement,
 									AudioUnitParameterValue		inValue,
 									UInt32						inBufferOffsetInFrames) 
-												__OSX_AVAILABLE_STARTING(__MAC_10_0,__IPHONE_2_0);
+												API_AVAILABLE(macos(10.0), ios(2.0), watchos(2.0), tvos(9.0));
 
 /*!
 	@function		AudioUnitScheduleParameters
@@ -1463,7 +1465,7 @@
 AudioUnitScheduleParameters(		AudioUnit						inUnit,
 									const AudioUnitParameterEvent *	inParameterEvent,
 									UInt32							inNumParamEvents) 
-												__OSX_AVAILABLE_STARTING(__MAC_10_2,__IPHONE_2_0);
+												API_AVAILABLE(macos(10.2), ios(2.0), watchos(2.0), tvos(9.0));
 
 /*!
 	@function		AudioUnitRender
@@ -1512,7 +1514,7 @@
 									UInt32							inOutputBusNumber,
 									UInt32							inNumberFrames,
 									AudioBufferList *				ioData)			
-												__OSX_AVAILABLE_STARTING(__MAC_10_2,__IPHONE_2_0);
+												API_AVAILABLE(macos(10.2), ios(2.0), watchos(2.0), tvos(9.0));
 
 extern OSStatus
 AudioUnitProcess (					AudioUnit						inUnit, 
@@ -1520,7 +1522,7 @@
 									const AudioTimeStamp *			inTimeStamp, 
 									UInt32							inNumberFrames, 
 									AudioBufferList *				ioData)
-												__OSX_AVAILABLE_STARTING(__MAC_10_7,__IPHONE_6_0);
+												API_AVAILABLE(macos(10.7), ios(6.0), watchos(2.0), tvos(9.0));
 
 extern OSStatus
 AudioUnitProcessMultiple(			AudioUnit						inUnit, 
@@ -1531,7 +1533,7 @@
 									const AudioBufferList * __nonnull * __nonnull inInputBufferLists,
 									UInt32							inNumberOutputBufferLists,
 									AudioBufferList * __nonnull * __nonnull ioOutputBufferLists)
-												__OSX_AVAILABLE_STARTING(__MAC_10_7,__IPHONE_6_0);
+												API_AVAILABLE(macos(10.7), ios(6.0), watchos(2.0), tvos(9.0));
 	
 /*!
 	@function		AudioUnitReset
@@ -1560,9 +1562,9 @@
 AudioUnitReset(						AudioUnit			inUnit,
 									AudioUnitScope		inScope,
 									AudioUnitElement	inElement)					
-												__OSX_AVAILABLE_STARTING(__MAC_10_0,__IPHONE_2_0);
+												API_AVAILABLE(macos(10.0), ios(2.0), watchos(2.0), tvos(9.0));
 
-#if TARGET_OS_IPHONE
+#if AU_SUPPORT_INTERAPP_AUDIO
 /*!
     @function       AudioOutputUnitPublish
 
@@ -1587,7 +1589,7 @@
                                 CFStringRef                         inName,
                                 UInt32                              inVersion,
 								AudioUnit                           inOutputUnit)
-                                                __OSX_AVAILABLE_STARTING(__MAC_NA, __IPHONE_7_0);
+                                                API_AVAILABLE(ios(7.0), watchos(2.0), tvos(9.0)) API_UNAVAILABLE(macos);
 
 
 #if defined(__OBJC__)
@@ -1595,10 +1597,10 @@
 
 extern UIImage * __nullable
 AudioOutputUnitGetHostIcon(AudioUnit au, float desiredPointSize)
-                                                __OSX_AVAILABLE_STARTING(__MAC_NA, __IPHONE_7_0);
+                                                API_AVAILABLE(ios(7.0), watchos(2.0), tvos(9.0)) API_UNAVAILABLE(macos);
 extern UIImage * __nullable
 AudioComponentGetIcon(AudioComponent comp, float desiredPointSize)
-                                                __OSX_AVAILABLE_STARTING(__MAC_NA, __IPHONE_7_0);
+                                                API_AVAILABLE(ios(7.0), watchos(2.0), tvos(9.0)) API_UNAVAILABLE(macos);
 
 #endif // __OBJC__
 
@@ -1616,8 +1618,8 @@
 */
 extern CFAbsoluteTime
 AudioComponentGetLastActiveTime(AudioComponent comp)
-                                                __OSX_AVAILABLE_STARTING(__MAC_NA, __IPHONE_7_0);
-#endif // TARGET_OS_IPHONE
+                                                API_AVAILABLE(ios(7.0), watchos(2.0), tvos(9.0)) API_UNAVAILABLE(macos);
+#endif // AU_SUPPORT_INTERAPP_AUDIO
 
 #if defined(__LP64__) || TARGET_OS_IPHONE
 /*!
@@ -1862,7 +1864,7 @@
 AudioUnitRemovePropertyListener(	AudioUnit						inUnit,
 									AudioUnitPropertyID				inID,
 									AudioUnitPropertyListenerProc	inProc)			
-				__OSX_AVAILABLE_BUT_DEPRECATED(__MAC_10_0,__MAC_10_5, __IPHONE_NA, __IPHONE_NA);
+				API_DEPRECATED("no longer supported", macos(10.0, 10.5)) API_UNAVAILABLE(ios, watchos, tvos);
 #endif
 
 #ifdef __cplusplus
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AUGraph.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AUGraph.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AUGraph.h	2018-04-27 19:22:07.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AUGraph.h	2018-05-31 01:40:57.000000000 -0700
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
 			
 
 #if !TARGET_OS_IPHONE
@@ -202,7 +202,7 @@
 */
 extern OSStatus
 AUGraphNewNodeSubGraph( AUGraph				inGraph,
-						AUNode				*outNode)			__OSX_AVAILABLE_STARTING(__MAC_10_2,__IPHONE_NA);
+						AUNode				*outNode)			API_AVAILABLE(macos(10.2)) API_UNAVAILABLE(ios, watchos, tvos);
 
 /*!
     @function	AUGraphGetNodeInfoSubGraph
@@ -215,7 +215,7 @@
 extern OSStatus
 AUGraphGetNodeInfoSubGraph(	const AUGraph		inGraph,
 							AUNode				inNode,
-							AUGraph	__nullable * __nonnull outSubGraph)	__OSX_AVAILABLE_STARTING(__MAC_10_2,__IPHONE_NA);
+							AUGraph	__nullable * __nonnull outSubGraph)	API_AVAILABLE(macos(10.2)) API_UNAVAILABLE(ios, watchos, tvos);
 								
 /*!
     @function	AUGraphIsNodeSubGraph
@@ -228,7 +228,7 @@
 extern OSStatus
 AUGraphIsNodeSubGraph(		const AUGraph		inGraph,
 							AUNode				inNode,
-							Boolean *			outFlag)		__OSX_AVAILABLE_STARTING(__MAC_10_2,__IPHONE_NA);
+							Boolean *			outFlag)		API_AVAILABLE(macos(10.2)) API_UNAVAILABLE(ios, watchos, tvos);
 
 #endif // !TARGET_OS_IPHONE
 
@@ -330,7 +330,7 @@
 							AUNode			inSourceNode,
 							UInt32			inSourceOutputNumber,
 							AUNode			inDestNode,
-							UInt32			inDestInputNumber)		__OSX_AVAILABLE_STARTING(__MAC_10_0,__IPHONE_2_0);
+							UInt32			inDestInputNumber)		API_AVAILABLE(macos(10.0), ios(2.0), watchos(2.0), tvos(9.0));
 
 /*! 
 	@function	AUGraphSetNodeInputCallback
@@ -345,7 +345,7 @@
 							AUNode							inDestNode,
 							UInt32							inDestInputNumber,
 							const AURenderCallbackStruct *	inInputCallback) 
-																	__OSX_AVAILABLE_STARTING(__MAC_10_5,__IPHONE_2_0);
+																	API_AVAILABLE(macos(10.5), ios(2.0), watchos(2.0), tvos(9.0));
 
 /*! 
 	@function	AUGraphDisconnectNodeInput
@@ -359,7 +359,7 @@
 extern OSStatus
 AUGraphDisconnectNodeInput(	AUGraph			inGraph,
 							AUNode			inDestNode,
-							UInt32			inDestInputNumber)		__OSX_AVAILABLE_STARTING(__MAC_10_0,__IPHONE_2_0);
+							UInt32			inDestInputNumber)		API_AVAILABLE(macos(10.0), ios(2.0), watchos(2.0), tvos(9.0));
 
 /*! 
 	@function	AUGraphClearConnections
@@ -368,7 +368,7 @@
 	@param		inGraph
 */
 extern OSStatus
-AUGraphClearConnections(	AUGraph			inGraph)				__OSX_AVAILABLE_STARTING(__MAC_10_0,__IPHONE_2_0);
+AUGraphClearConnections(	AUGraph			inGraph)				API_AVAILABLE(macos(10.0), ios(2.0), watchos(2.0), tvos(9.0));
 
 /*! 
 	@function	AUGraphGetNumberOfInteractions
@@ -379,7 +379,7 @@
 */
 extern OSStatus
 AUGraphGetNumberOfInteractions(	AUGraph				inGraph,
-								UInt32 *			outNumInteractions)	__OSX_AVAILABLE_STARTING(__MAC_10_5,__IPHONE_2_0);
+								UInt32 *			outNumInteractions)	API_AVAILABLE(macos(10.5), ios(2.0), watchos(2.0), tvos(9.0));
 
 /*! 
 	@function	AUGraphGetInteractionInfo
@@ -397,7 +397,7 @@
 extern OSStatus
 AUGraphGetInteractionInfo(	AUGraph					inGraph,
 							UInt32					inInteractionIndex,
-							AUNodeInteraction *		outInteraction)		__OSX_AVAILABLE_STARTING(__MAC_10_5,__IPHONE_2_0);
+							AUNodeInteraction *		outInteraction)		API_AVAILABLE(macos(10.5), ios(2.0), watchos(2.0), tvos(9.0));
 
 /*! 
 	@function	AUGraphCountNodeInteractions
@@ -410,7 +410,7 @@
 extern OSStatus
 AUGraphCountNodeInteractions(	AUGraph				inGraph,
 								AUNode				inNode,
-								UInt32 *			outNumInteractions)	__OSX_AVAILABLE_STARTING(__MAC_10_5,__IPHONE_2_0);
+								UInt32 *			outNumInteractions)	API_AVAILABLE(macos(10.5), ios(2.0), watchos(2.0), tvos(9.0));
 
 /*! 
 	@function	AUGraphGetNodeInteractions
@@ -427,7 +427,7 @@
 AUGraphGetNodeInteractions(	AUGraph					inGraph,
 							AUNode					inNode,
 							UInt32 *				ioNumInteractions,
-							AUNodeInteraction *		outInteractions)	__OSX_AVAILABLE_STARTING(__MAC_10_5,__IPHONE_2_0);
+							AUNodeInteraction *		outInteractions)	API_AVAILABLE(macos(10.5), ios(2.0), watchos(2.0), tvos(9.0));
 
 
 
@@ -478,7 +478,7 @@
 */
 extern OSStatus
 AUGraphUpdate(		AUGraph					inGraph,
-					Boolean	 * __nullable	outIsUpdated)			__OSX_AVAILABLE_STARTING(__MAC_10_0,__IPHONE_2_0);
+					Boolean	 * __nullable	outIsUpdated)			API_AVAILABLE(macos(10.0), ios(2.0), watchos(2.0), tvos(9.0));
 
 #pragma mark -
 #pragma mark State Management
@@ -492,7 +492,7 @@
 	@param		inGraph
 */
 extern OSStatus
-AUGraphOpen(			AUGraph		inGraph)						__OSX_AVAILABLE_STARTING(__MAC_10_0,__IPHONE_2_0);
+AUGraphOpen(			AUGraph		inGraph)						API_AVAILABLE(macos(10.0), ios(2.0), watchos(2.0), tvos(9.0));
 
 /*!
 	@function	AUGraphClose
@@ -501,7 +501,7 @@
 	@param		inGraph
 */
 extern OSStatus
-AUGraphClose(			AUGraph		inGraph)						__OSX_AVAILABLE_STARTING(__MAC_10_0,__IPHONE_2_0);
+AUGraphClose(			AUGraph		inGraph)						API_AVAILABLE(macos(10.0), ios(2.0), watchos(2.0), tvos(9.0));
 
 /*!
 	@function	AUGraphInitialize
@@ -515,7 +515,7 @@
 	@param		inGraph
 */
 extern OSStatus
-AUGraphInitialize(		AUGraph		inGraph)						__OSX_AVAILABLE_STARTING(__MAC_10_0,__IPHONE_2_0);
+AUGraphInitialize(		AUGraph		inGraph)						API_AVAILABLE(macos(10.0), ios(2.0), watchos(2.0), tvos(9.0));
 
 /*!
 	@function	AUGraphUninitialize
@@ -524,7 +524,7 @@
 	@param		inGraph
 */
 extern OSStatus
-AUGraphUninitialize(	AUGraph		inGraph)						__OSX_AVAILABLE_STARTING(__MAC_10_0,__IPHONE_2_0);
+AUGraphUninitialize(	AUGraph		inGraph)						API_AVAILABLE(macos(10.0), ios(2.0), watchos(2.0), tvos(9.0));
 
 /*!
 	@function	AUGraphStart
@@ -535,7 +535,7 @@
 	@param		inGraph
 */
 extern OSStatus
-AUGraphStart(			AUGraph		inGraph)						__OSX_AVAILABLE_STARTING(__MAC_10_0,__IPHONE_2_0);
+AUGraphStart(			AUGraph		inGraph)						API_AVAILABLE(macos(10.0), ios(2.0), watchos(2.0), tvos(9.0));
 
 /*!
 	@function	AUGraphStop
@@ -543,7 +543,7 @@
 	@discussion Stop() is called on the "head" node(s) of the AUGraph	(rendering is stopped)
 */
 extern OSStatus
-AUGraphStop(			AUGraph		inGraph)						__OSX_AVAILABLE_STARTING(__MAC_10_0,__IPHONE_2_0);
+AUGraphStop(			AUGraph		inGraph)						API_AVAILABLE(macos(10.0), ios(2.0), watchos(2.0), tvos(9.0));
 
 
 /*!
@@ -552,7 +552,7 @@
 */
 extern OSStatus
 AUGraphIsOpen(			AUGraph		inGraph,
-						Boolean		*outIsOpen)						__OSX_AVAILABLE_STARTING(__MAC_10_0,__IPHONE_2_0);
+						Boolean		*outIsOpen)						API_AVAILABLE(macos(10.0), ios(2.0), watchos(2.0), tvos(9.0));
 							
 /*!
 	@function	AUGraphIsInitialized
@@ -560,7 +560,7 @@
 */
 extern OSStatus
 AUGraphIsInitialized(	AUGraph		inGraph,
-						Boolean		*outIsInitialized)				__OSX_AVAILABLE_STARTING(__MAC_10_0,__IPHONE_2_0);
+						Boolean		*outIsInitialized)				API_AVAILABLE(macos(10.0), ios(2.0), watchos(2.0), tvos(9.0));
 							
 /*!
 	@function	AUGraphIsRunning
@@ -568,7 +568,7 @@
 */
 extern OSStatus
 AUGraphIsRunning(		AUGraph		inGraph,
-						Boolean		*outIsRunning)					__OSX_AVAILABLE_STARTING(__MAC_10_0,__IPHONE_2_0);
+						Boolean		*outIsRunning)					API_AVAILABLE(macos(10.0), ios(2.0), watchos(2.0), tvos(9.0));
 						
 #pragma mark -
 #pragma mark Utilities
@@ -583,7 +583,7 @@
 */
 extern OSStatus
 AUGraphGetCPULoad(		AUGraph		inGraph,
-						Float32		*outAverageCPULoad)				__OSX_AVAILABLE_STARTING(__MAC_10_1,__IPHONE_2_0);
+						Float32		*outAverageCPULoad)				API_AVAILABLE(macos(10.1), ios(2.0), watchos(2.0), tvos(9.0));
 
 /*!
 	@function	AUGraphGetMaxCPULoad
@@ -593,7 +593,7 @@
 */
 extern OSStatus
 AUGraphGetMaxCPULoad(	AUGraph		inGraph,
-						Float32		*outMaxLoad)					__OSX_AVAILABLE_STARTING(__MAC_10_3,__IPHONE_2_0);
+						Float32		*outMaxLoad)					API_AVAILABLE(macos(10.3), ios(2.0), watchos(2.0), tvos(9.0));
 
 /*!
 	@function	AUGraphAddRenderNotify
@@ -605,7 +605,7 @@
 extern OSStatus
 AUGraphAddRenderNotify(			AUGraph					inGraph,
 								AURenderCallback 		inCallback,
-								void * __nullable		inRefCon)		__OSX_AVAILABLE_STARTING(__MAC_10_2,__IPHONE_2_0);
+								void * __nullable		inRefCon)		API_AVAILABLE(macos(10.2), ios(2.0), watchos(2.0), tvos(9.0));
 
 /*!
 	@function	AUGraphRemoveRenderNotify
@@ -616,7 +616,7 @@
 extern OSStatus
 AUGraphRemoveRenderNotify(		AUGraph					inGraph,
 								AURenderCallback 		inCallback,
-								void * __nullable		inRefCon)		__OSX_AVAILABLE_STARTING(__MAC_10_2,__IPHONE_2_0);
+								void * __nullable		inRefCon)		API_AVAILABLE(macos(10.2), ios(2.0), watchos(2.0), tvos(9.0));
 	
 #pragma mark -
 #pragma mark Deprecated
@@ -633,7 +633,7 @@
 				const struct ComponentDescription	*inDescription,
 				UInt32								inClassDataSize,	// reserved: must be zero
 				const void							*inClassData,
-				AUNode								*outNode)				__OSX_AVAILABLE_BUT_DEPRECATED(__MAC_10_0,__MAC_10_5, __IPHONE_NA, __IPHONE_NA);
+				AUNode								*outNode)			API_DEPRECATED("no longer supported", macos(10.0, 10.5)) API_UNAVAILABLE(ios, watchos, tvos);
 
 
 /*!
@@ -647,7 +647,7 @@
 					struct ComponentDescription *outDescription,
 					UInt32						*outClassDataSize,
 					void * __nullable * __nullable outClassData,
-					AudioUnit __nullable * __nullable outAudioUnit)				__OSX_AVAILABLE_BUT_DEPRECATED(__MAC_10_0,__MAC_10_5, __IPHONE_NA, __IPHONE_NA);
+					AudioUnit __nullable * __nullable outAudioUnit)		API_DEPRECATED("no longer supported", macos(10.0, 10.5)) API_UNAVAILABLE(ios, watchos, tvos);
 
 /*!
 	@function			AUGraphGetNumberOfConnections
@@ -655,7 +655,7 @@
 */
 extern OSStatus
 AUGraphGetNumberOfConnections(	AUGraph		inGraph,
-								UInt32		*outNumConnections)		__OSX_AVAILABLE_BUT_DEPRECATED(__MAC_10_1,__MAC_10_5, __IPHONE_NA, __IPHONE_NA);
+								UInt32		*outNumConnections)		API_DEPRECATED("no longer supported", macos(10.1, 10.5)) API_UNAVAILABLE(ios, watchos, tvos);
 
 /*!
 	@function			AUGraphGetConnectionInfo
@@ -667,7 +667,7 @@
 							AUNode		*outSourceNode,
 							UInt32		*outSourceOutputNumber,
 							AUNode		*outDestNode,
-							UInt32		*outDestInputNumber)		__OSX_AVAILABLE_BUT_DEPRECATED(__MAC_10_1,__MAC_10_5, __IPHONE_NA, __IPHONE_NA);
+							UInt32		*outDestInputNumber)		API_DEPRECATED("no longer supported", macos(10.1, 10.5)) API_UNAVAILABLE(ios, watchos, tvos);
 
 /*!
 	@function			AUGraphCountNodeConnections
@@ -676,7 +676,7 @@
 extern OSStatus
 AUGraphCountNodeConnections(	AUGraph 	inGraph,
 								AUNode 		inNode,
-								UInt32 		*outNumConnections)		__OSX_AVAILABLE_BUT_DEPRECATED(__MAC_10_3,__MAC_10_5, __IPHONE_NA, __IPHONE_NA);
+								UInt32 		*outNumConnections)		API_DEPRECATED("no longer supported", macos(10.3, 10.5)) API_UNAVAILABLE(ios, watchos, tvos);
 
 /*!
 	@function			AUGraphGetNodeConnections
@@ -687,7 +687,7 @@
 								AUNode						inNode,
 								AudioUnitNodeConnection		*outConnections,
 								UInt32						*ioNumConnections)	
-																	__OSX_AVAILABLE_BUT_DEPRECATED(__MAC_10_3,__MAC_10_5, __IPHONE_NA, __IPHONE_NA);
+																	API_DEPRECATED("no longer supported", macos(10.3, 10.5)) API_UNAVAILABLE(ios, watchos, tvos);
 
 #endif //!TARGET_OS_IPHONE
 	
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AUParameters.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AUParameters.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AUParameters.h	2018-02-26 20:50:54.000000000 -0800
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AUParameters.h	2018-05-15 12:40:04.000000000 -0700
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
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AudioCodec.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AudioCodec.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AudioCodec.h	2018-04-27 19:22:07.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AudioCodec.h	2018-05-30 21:11:19.000000000 -0700
@@ -799,6 +799,7 @@
 	@constant		kAudioCodecUnsupportedFormatError
 	@constant		kAudioCodecStateError
 	@constant		kAudioCodecNotEnoughBufferSpaceError
+	@constant		kAudioCodecBadDataError
 */
 CF_ENUM(OSStatus)
 {
@@ -809,7 +810,8 @@
 	kAudioCodecIllegalOperationError				= 'nope',
 	kAudioCodecUnsupportedFormatError				= '!dat',
 	kAudioCodecStateError							= '!stt',
-	kAudioCodecNotEnoughBufferSpaceError			= '!buf'
+	kAudioCodecNotEnoughBufferSpaceError			= '!buf',
+	kAudioCodecBadDataError							= 'bada'
 };
 
 
@@ -841,7 +843,7 @@
 AudioCodecGetPropertyInfo(	AudioCodec				inCodec,
 							AudioCodecPropertyID	inPropertyID,
 							UInt32* __nullable		outSize,
-							Boolean* __nullable		outWritable)		__OSX_AVAILABLE_STARTING(__MAC_10_2,__IPHONE_2_0);
+							Boolean* __nullable		outWritable)		API_AVAILABLE(macos(10.2), ios(2.0), watchos(2.0), tvos(9.0));
 
 
 /*!
@@ -866,7 +868,7 @@
 AudioCodecGetProperty(	AudioCodec				inCodec,
 						AudioCodecPropertyID	inPropertyID,
 						UInt32*					ioPropertyDataSize,
-						void*					outPropertyData)		__OSX_AVAILABLE_STARTING(__MAC_10_2,__IPHONE_2_0);
+						void*					outPropertyData)		API_AVAILABLE(macos(10.2), ios(2.0), watchos(2.0), tvos(9.0));
 
 
 /*!
@@ -889,7 +891,7 @@
 AudioCodecSetProperty(	AudioCodec				inCodec,
 						AudioCodecPropertyID	inPropertyID,
 						UInt32					inPropertyDataSize,
-						const void*				inPropertyData)			__OSX_AVAILABLE_STARTING(__MAC_10_2,__IPHONE_2_0);
+						const void*				inPropertyData)			API_AVAILABLE(macos(10.2), ios(2.0), watchos(2.0), tvos(9.0));
 
 
 //=============================================================================
@@ -924,7 +926,7 @@
 						const AudioStreamBasicDescription* __nullable	inOutputFormat,
 						const void*	__nullable							inMagicCookie,
 						UInt32											inMagicCookieByteSize)
-																		__OSX_AVAILABLE_STARTING(__MAC_10_2,__IPHONE_2_0);
+																		API_AVAILABLE(macos(10.2), ios(2.0), watchos(2.0), tvos(9.0));
 
 
 /*!
@@ -940,7 +942,7 @@
 	@result			The OSStatus value
 */
 extern OSStatus
-AudioCodecUninitialize(AudioCodec inCodec)								__OSX_AVAILABLE_STARTING(__MAC_10_2,__IPHONE_2_0);
+AudioCodecUninitialize(AudioCodec inCodec)								API_AVAILABLE(macos(10.2), ios(2.0), watchos(2.0), tvos(9.0));
 
 
 /*!
@@ -977,7 +979,7 @@
 							UInt32*											ioInputDataByteSize,
 							UInt32*											ioNumberPackets,
 							const AudioStreamPacketDescription*	__nullable	inPacketDescription)
-																		__OSX_AVAILABLE_STARTING(__MAC_10_2,__IPHONE_2_0);
+																		API_AVAILABLE(macos(10.2), ios(2.0), watchos(2.0), tvos(9.0));
 
 
 /*!
@@ -1016,7 +1018,7 @@
 								UInt32*										ioNumberPackets,
 								AudioStreamPacketDescription* __nullable	outPacketDescription,
 								UInt32*										outStatus)
-																		__OSX_AVAILABLE_STARTING(__MAC_10_2,__IPHONE_2_0);
+																		API_AVAILABLE(macos(10.2), ios(2.0), watchos(2.0), tvos(9.0));
 
 extern OSStatus
 AudioCodecAppendInputBufferList(	AudioCodec							inCodec,
@@ -1024,7 +1026,7 @@
 									UInt32*								ioNumberPackets,
 									const AudioStreamPacketDescription*	__nullable	inPacketDescription,
 									UInt32*								outBytesConsumed)
-																		__OSX_AVAILABLE_STARTING(__MAC_10_7,__IPHONE_4_0);
+																		API_AVAILABLE(macos(10.7), ios(4.0), watchos(2.0), tvos(9.0));
 
 extern OSStatus
 AudioCodecProduceOutputBufferList(	AudioCodec									inCodec,
@@ -1032,7 +1034,7 @@
 									UInt32*										ioNumberPackets,
 									AudioStreamPacketDescription* __nullable	outPacketDescription,
 									UInt32*										outStatus)
-																		__OSX_AVAILABLE_STARTING(__MAC_10_7,__IPHONE_4_0);
+																		API_AVAILABLE(macos(10.7), ios(4.0), watchos(2.0), tvos(9.0));
 
 /*!
 	@function		AudioCodecReset
@@ -1046,7 +1048,7 @@
 	@result			the OSStatus value
 */
 extern OSStatus
-AudioCodecReset(AudioCodec inCodec)										__OSX_AVAILABLE_STARTING(__MAC_10_2,__IPHONE_2_0);
+AudioCodecReset(AudioCodec inCodec)										API_AVAILABLE(macos(10.2), ios(2.0), watchos(2.0), tvos(9.0));
 
 //=====================================================================================================================
 typedef OSStatus
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AudioComponent.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AudioComponent.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AudioComponent.h	2018-04-25 16:47:57.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AudioComponent.h	2018-05-31 01:40:21.000000000 -0700
@@ -385,7 +385,7 @@
 extern AudioComponent __nullable
 AudioComponentFindNext (    AudioComponent __nullable           inComponent,
                             const AudioComponentDescription *   inDesc) 
-                                                                            __OSX_AVAILABLE_STARTING(__MAC_10_6,__IPHONE_2_0);
+                                                                            API_AVAILABLE(macos(10.6), ios(2.0), watchos(2.0), tvos(9.0));
 
 /*!
     @function       AudioComponentCount
@@ -401,7 +401,7 @@
 */
 extern UInt32
 AudioComponentCount (   const AudioComponentDescription *       inDesc)
-                                                                            __OSX_AVAILABLE_STARTING(__MAC_10_6,__IPHONE_2_0);
+                                                                            API_AVAILABLE(macos(10.6), ios(2.0), watchos(2.0), tvos(9.0));
 
 /*!
     @function       AudioComponentCopyName
@@ -417,7 +417,7 @@
 extern OSStatus 
 AudioComponentCopyName (    AudioComponent                      inComponent, 
                             CFStringRef __nullable * __nonnull  outName)
-                                                                            __OSX_AVAILABLE_STARTING(__MAC_10_6,__IPHONE_2_0);
+                                                                            API_AVAILABLE(macos(10.6), ios(2.0), watchos(2.0), tvos(9.0));
 
 /*!
     @function       AudioComponentGetDescription
@@ -433,7 +433,7 @@
 extern OSStatus 
 AudioComponentGetDescription(   AudioComponent                  inComponent,
                                 AudioComponentDescription *     outDesc)
-                                                                            __OSX_AVAILABLE_STARTING(__MAC_10_6,__IPHONE_2_0);
+                                                                            API_AVAILABLE(macos(10.6), ios(2.0), watchos(2.0), tvos(9.0));
 
 /*!
     @function       AudioComponentGetVersion
@@ -448,7 +448,7 @@
 extern OSStatus 
 AudioComponentGetVersion(   AudioComponent                      inComponent, 
                             UInt32 *                            outVersion)
-                                                                            __OSX_AVAILABLE_STARTING(__MAC_10_6,__IPHONE_2_0);
+                                                                            API_AVAILABLE(macos(10.6), ios(2.0), watchos(2.0), tvos(9.0));
 
 #if defined(__OBJC__) && !TARGET_OS_IPHONE
 @class NSImage;
@@ -468,7 +468,7 @@
 */
 extern NSImage * __nullable
 AudioComponentGetIcon(AudioComponent comp)
-                                                                            __OSX_AVAILABLE_STARTING(__MAC_10_11, __IPHONE_NA);
+                                                                            API_AVAILABLE(macos(10.11)) API_UNAVAILABLE(ios, watchos, tvos);
 #endif
 
 /*!
@@ -491,7 +491,7 @@
 extern OSStatus 
 AudioComponentInstanceNew(      AudioComponent                                inComponent,
                                 AudioComponentInstance __nullable * __nonnull outInstance)
-                                                                            __OSX_AVAILABLE_STARTING(__MAC_10_6,__IPHONE_2_0);
+                                                                            API_AVAILABLE(macos(10.6), ios(2.0), watchos(2.0), tvos(9.0));
 /*!
     @function       AudioComponentInstantiate
     @abstract       Creates an audio component instance, asynchronously.
@@ -512,7 +512,7 @@
 AudioComponentInstantiate(      AudioComponent                      inComponent,
                                 AudioComponentInstantiationOptions  inOptions,
                                 void (^inCompletionHandler)(AudioComponentInstance __nullable, OSStatus))
-                                                                            __OSX_AVAILABLE_STARTING(__MAC_10_11,__IPHONE_9_0);
+                                                                            API_AVAILABLE(macos(10.11), ios(9.0), watchos(2.0), tvos(9.0));
 
 /*!
     @function       AudioComponentInstanceDispose
@@ -525,7 +525,7 @@
 */
 extern OSStatus 
 AudioComponentInstanceDispose(  AudioComponentInstance          inInstance)
-                                                                            __OSX_AVAILABLE_STARTING(__MAC_10_6,__IPHONE_2_0);
+                                                                            API_AVAILABLE(macos(10.6), ios(2.0), watchos(2.0), tvos(9.0));
 
 /*!
     @function       AudioComponentInstanceGetComponent
@@ -542,7 +542,7 @@
 */
 extern AudioComponent 
 AudioComponentInstanceGetComponent (    AudioComponentInstance      inInstance)
-                                                                            __OSX_AVAILABLE_STARTING(__MAC_10_6,__IPHONE_2_0);
+                                                                            API_AVAILABLE(macos(10.6), ios(2.0), watchos(2.0), tvos(9.0));
 
 /*!
     @function       AudioComponentInstanceCanDo
@@ -557,7 +557,7 @@
 extern Boolean 
 AudioComponentInstanceCanDo (   AudioComponentInstance              inInstance, 
                                 SInt16                              inSelectorID)
-                                                                            __OSX_AVAILABLE_STARTING(__MAC_10_6,__IPHONE_3_0);
+                                                                            API_AVAILABLE(macos(10.6), ios(3.0), watchos(2.0), tvos(9.0));
 
 /*!
     @function       AudioComponentRegister
@@ -586,7 +586,7 @@
                             CFStringRef                         inName,
                             UInt32                              inVersion,
                             AudioComponentFactoryFunction       inFactory)
-                                                    __OSX_AVAILABLE_STARTING(__MAC_10_7,__IPHONE_5_0);
+                                                    API_AVAILABLE(macos(10.7), ios(5.0), watchos(2.0), tvos(9.0));
 
 /*!
     @function       AudioComponentCopyConfigurationInfo
@@ -604,7 +604,7 @@
 extern OSStatus
 AudioComponentCopyConfigurationInfo(    AudioComponent      inComponent,
                                         CFDictionaryRef __nullable * __nonnull outConfigurationInfo)
-                                                    __OSX_AVAILABLE_STARTING(__MAC_10_7,__IPHONE_NA);
+                                                    API_AVAILABLE(macos(10.7)) API_UNAVAILABLE(ios, watchos, tvos);
 
 /*!
 	 @enum		 AudioComponentValidationResult
@@ -656,7 +656,7 @@
 AudioComponentValidate( AudioComponent					inComponent,
 						CFDictionaryRef __nullable		inValidationParameters,
 						AudioComponentValidationResult *outValidationResult)
-													__OSX_AVAILABLE_STARTING(__MAC_10_7,__IPHONE_NA);
+                                                    API_AVAILABLE(macos(10.7)) API_UNAVAILABLE(ios, watchos, tvos);
 	
 /*!
 	@define		kAudioComponentValidationParameter_TimeOut
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AudioConverter.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AudioConverter.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AudioConverter.h	2018-04-25 16:35:52.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AudioConverter.h	2018-05-30 21:10:53.000000000 -0700
@@ -521,7 +521,7 @@
 extern OSStatus
 AudioConverterNew(      const AudioStreamBasicDescription * inSourceFormat,
                         const AudioStreamBasicDescription * inDestinationFormat,
-                        AudioConverterRef __nullable * __nonnull outAudioConverter)      __OSX_AVAILABLE_STARTING(__MAC_10_1,__IPHONE_2_0);
+                        AudioConverterRef __nullable * __nonnull outAudioConverter)      API_AVAILABLE(macos(10.1), ios(2.0), watchos(2.0), tvos(9.0));
 
 
 //-----------------------------------------------------------------------------
@@ -551,7 +551,7 @@
                             UInt32                              inNumberClassDescriptions,
                             const AudioClassDescription *       inClassDescriptions,
                             AudioConverterRef __nullable * __nonnull outAudioConverter)
-                                                                                __OSX_AVAILABLE_STARTING(__MAC_10_4,__IPHONE_2_0);
+                                                                                API_AVAILABLE(macos(10.4), ios(2.0), watchos(2.0), tvos(9.0));
 
 //-----------------------------------------------------------------------------
 /*!
@@ -563,7 +563,7 @@
     @result     An OSStatus result code.
 */
 extern OSStatus
-AudioConverterDispose(  AudioConverterRef   inAudioConverter)                   __OSX_AVAILABLE_STARTING(__MAC_10_1,__IPHONE_2_0);
+AudioConverterDispose(  AudioConverterRef   inAudioConverter)                   API_AVAILABLE(macos(10.1), ios(2.0), watchos(2.0), tvos(9.0));
 
 //-----------------------------------------------------------------------------
 /*!
@@ -581,7 +581,7 @@
 */
 
 extern OSStatus
-AudioConverterReset(    AudioConverterRef   inAudioConverter)                   __OSX_AVAILABLE_STARTING(__MAC_10_1,__IPHONE_2_0);
+AudioConverterReset(    AudioConverterRef   inAudioConverter)                   API_AVAILABLE(macos(10.1), ios(2.0), watchos(2.0), tvos(9.0));
 
 //-----------------------------------------------------------------------------
 /*!
@@ -602,7 +602,7 @@
 AudioConverterGetPropertyInfo(  AudioConverterRef           inAudioConverter,
                                 AudioConverterPropertyID    inPropertyID,
                                 UInt32 * __nullable         outSize,
-                                Boolean * __nullable        outWritable)        __OSX_AVAILABLE_STARTING(__MAC_10_1,__IPHONE_2_0);
+                                Boolean * __nullable        outWritable)        API_AVAILABLE(macos(10.1), ios(2.0), watchos(2.0), tvos(9.0));
 
 //-----------------------------------------------------------------------------
 /*!
@@ -624,7 +624,7 @@
 AudioConverterGetProperty(  AudioConverterRef           inAudioConverter,
                             AudioConverterPropertyID    inPropertyID,
                             UInt32 *                    ioPropertyDataSize,
-                            void *                      outPropertyData)        __OSX_AVAILABLE_STARTING(__MAC_10_1,__IPHONE_2_0);
+                            void *                      outPropertyData)        API_AVAILABLE(macos(10.1), ios(2.0), watchos(2.0), tvos(9.0));
 
 //-----------------------------------------------------------------------------
 /*!
@@ -645,7 +645,7 @@
 AudioConverterSetProperty(  AudioConverterRef           inAudioConverter,
                             AudioConverterPropertyID    inPropertyID,
                             UInt32                      inPropertyDataSize,
-                            const void *                inPropertyData)         __OSX_AVAILABLE_STARTING(__MAC_10_1,__IPHONE_2_0);
+                            const void *                inPropertyData)         API_AVAILABLE(macos(10.1), ios(2.0), watchos(2.0), tvos(9.0));
 
 //-----------------------------------------------------------------------------
 /*!
@@ -724,7 +724,7 @@
                             UInt32 *                        ioOutputDataSize,
                             void *                          outOutputData)
                             
-                                __OSX_AVAILABLE_BUT_DEPRECATED(__MAC_10_1,__MAC_10_5, __IPHONE_NA, __IPHONE_NA);
+                                API_DEPRECATED("no longer supported", macos(10.1, 10.5)) API_UNAVAILABLE(ios, watchos, tvos);
 #endif // !TARGET_OS_IPHONE
 
 //-----------------------------------------------------------------------------
@@ -758,7 +758,7 @@
                                 UInt32                          inInputDataSize,
                                 const void *                    inInputData,
                                 UInt32 *                        ioOutputDataSize,
-                                void *                          outOutputData)  __OSX_AVAILABLE_STARTING(__MAC_10_1,__IPHONE_2_0);
+                                void *                          outOutputData)  API_AVAILABLE(macos(10.1), ios(2.0), watchos(2.0), tvos(9.0));
 
 //-----------------------------------------------------------------------------
 /*!
@@ -844,7 +844,7 @@
                                     UInt32 *                            ioOutputDataPacketSize,
                                     AudioBufferList *                   outOutputData,
                                     AudioStreamPacketDescription * __nullable outPacketDescription)
-                                                                                __OSX_AVAILABLE_STARTING(__MAC_10_2,__IPHONE_2_0);
+                                                                                API_AVAILABLE(macos(10.2), ios(2.0), watchos(2.0), tvos(9.0));
 
 
 //-----------------------------------------------------------------------------
@@ -873,7 +873,7 @@
                                     UInt32                          inNumberPCMFrames,
                                     const AudioBufferList *         inInputData,
                                     AudioBufferList *               outOutputData)
-                                                                                __OSX_AVAILABLE_STARTING(__MAC_10_7,__IPHONE_5_0);
+                                                                                API_AVAILABLE(macos(10.7), ios(5.0), watchos(2.0), tvos(9.0));
 
 #if defined(__cplusplus)
 }
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AudioFile.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AudioFile.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AudioFile.h	2018-04-27 19:22:07.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AudioFile.h	2018-05-30 21:11:19.000000000 -0700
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
 	
@@ -1306,7 +1307,7 @@
                     const AudioStreamBasicDescription	*inFormat,
                     AudioFileFlags						inFlags,
                     struct FSRef						*outNewFileRef,
-                    AudioFileID	__nullable * __nonnull	outAudioFile)		__OSX_AVAILABLE_BUT_DEPRECATED(__MAC_10_2,__MAC_10_6,__IPHONE_NA,__IPHONE_NA);
+                    AudioFileID	__nullable * __nonnull	outAudioFile)		API_DEPRECATED("no longer supported", macos(10.2, 10.6)) API_UNAVAILABLE(ios, watchos, tvos);
 
 /*!
     @function				AudioFileInitialize
@@ -1328,7 +1329,7 @@
                         AudioFileTypeID						inFileType,
                         const AudioStreamBasicDescription	*inFormat,
                         AudioFileFlags						inFlags,
-                        AudioFileID	__nullable * __nonnull	outAudioFile)	__OSX_AVAILABLE_BUT_DEPRECATED(__MAC_10_2,__MAC_10_6,__IPHONE_NA,__IPHONE_NA);
+                        AudioFileID	__nullable * __nonnull	outAudioFile)	API_DEPRECATED("no longer supported", macos(10.2, 10.6)) API_UNAVAILABLE(ios, watchos, tvos);
 
 /*!
     @function				AudioFileOpen
@@ -1349,7 +1350,7 @@
 AudioFileOpen (	const struct FSRef		*inFileRef,
                 AudioFilePermissions	inPermissions,
                 AudioFileTypeID			inFileTypeHint,
-                AudioFileID	__nullable * __nonnull	outAudioFile)			__OSX_AVAILABLE_BUT_DEPRECATED(__MAC_10_2,__MAC_10_6,__IPHONE_NA,__IPHONE_NA);
+                AudioFileID	__nullable * __nonnull	outAudioFile)			API_DEPRECATED("no longer supported", macos(10.2, 10.6)) API_UNAVAILABLE(ios, watchos, tvos);
 
 #endif
 	
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AudioFileStream.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AudioFileStream.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AudioFileStream.h	2018-04-25 16:35:52.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AudioFileStream.h	2018-05-31 01:40:57.000000000 -0700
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
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AudioFormat.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AudioFormat.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AudioFormat.h	2018-04-25 16:47:57.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AudioFormat.h	2018-05-30 21:10:53.000000000 -0700
@@ -495,7 +495,7 @@
 AudioFormatGetPropertyInfo(	AudioFormatPropertyID	inPropertyID,
 							UInt32					inSpecifierSize,
 							const void * __nullable	inSpecifier,
-							UInt32 *				outPropertyDataSize)	__OSX_AVAILABLE_STARTING(__MAC_10_3,__IPHONE_2_0);
+							UInt32 *				outPropertyDataSize)	API_AVAILABLE(macos(10.3), ios(2.0), watchos(2.0), tvos(9.0));
 
 /*!
     @function	AudioFormatGetProperty
@@ -513,7 +513,7 @@
 						UInt32					inSpecifierSize,
 						const void * __nullable	inSpecifier,
 						UInt32 * __nullable		ioPropertyDataSize,
-						void * __nullable		outPropertyData)			__OSX_AVAILABLE_STARTING(__MAC_10_3,__IPHONE_2_0);
+						void * __nullable		outPropertyData)			API_AVAILABLE(macos(10.3), ios(2.0), watchos(2.0), tvos(9.0));
 
 
 //-----------------------------------------------------------------------------
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AudioOutputUnit.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AudioOutputUnit.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AudioOutputUnit.h	2018-04-27 19:22:07.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AudioOutputUnit.h	2018-05-31 01:40:21.000000000 -0700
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
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AudioQueue.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AudioQueue.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AudioQueue.h	2018-04-27 19:25:21.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AudioQueue.h	2018-05-31 01:40:21.000000000 -0700
@@ -371,7 +371,7 @@
 */
 CF_ENUM(AudioQueuePropertyID) {
     kAudioQueueProperty_ChannelAssignments      = 'aqca'
-} __OSX_AVAILABLE_STARTING(__MAC_NA,__IPHONE_6_0);
+} API_AVAILABLE(ios(9.0), watchos(2.0), tvos(9.0)) API_UNAVAILABLE(macos);
 #endif // TARGET_OS_IPHONE
 
 /*!
@@ -879,7 +879,7 @@
                                     CFRunLoopRef __nullable         inCallbackRunLoop,
                                     CFStringRef __nullable          inCallbackRunLoopMode,
                                     UInt32                          inFlags,
-                                    AudioQueueRef __nullable * __nonnull outAQ)          __OSX_AVAILABLE_STARTING(__MAC_10_5,__IPHONE_2_0);
+                                    AudioQueueRef __nullable * __nonnull outAQ)          API_AVAILABLE(macos(10.5), ios(2.0), watchos(2.0), tvos(9.0));
 
 
 /*!
@@ -925,7 +925,7 @@
                                     CFRunLoopRef __nullable         inCallbackRunLoop,
                                     CFStringRef __nullable          inCallbackRunLoopMode,
                                     UInt32                          inFlags,
-                                    AudioQueueRef __nullable * __nonnull outAQ)          __OSX_AVAILABLE_STARTING(__MAC_10_5,__IPHONE_2_0);
+                                    AudioQueueRef __nullable * __nonnull outAQ)          API_AVAILABLE(macos(10.5), ios(2.0), watchos(2.0), tvos(9.0));
 
 #if defined(__BLOCKS__)
 /*!
@@ -1016,7 +1016,7 @@
 */
 extern OSStatus
 AudioQueueDispose(                  AudioQueueRef           inAQ, 
-                                    Boolean                 inImmediate)            __OSX_AVAILABLE_STARTING(__MAC_10_5,__IPHONE_2_0);
+                                    Boolean                 inImmediate)            API_AVAILABLE(macos(10.5), ios(2.0), watchos(2.0), tvos(9.0));
 
 #pragma mark -
 #pragma mark Buffer Management
@@ -1045,7 +1045,7 @@
 extern OSStatus
 AudioQueueAllocateBuffer(           AudioQueueRef           inAQ,
                                     UInt32                  inBufferByteSize,
-                                    AudioQueueBufferRef __nullable * __nonnull outBuffer)              __OSX_AVAILABLE_STARTING(__MAC_10_5,__IPHONE_2_0);
+                                    AudioQueueBufferRef __nullable * __nonnull outBuffer)              API_AVAILABLE(macos(10.5), ios(2.0), watchos(2.0), tvos(9.0));
 
 /*!
     @function   AudioQueueAllocateBufferWithPacketDescriptions
@@ -1072,7 +1072,7 @@
                                     AudioQueueRef           inAQ,
                                     UInt32                  inBufferByteSize,
                                     UInt32                  inNumberPacketDescriptions,
-                                    AudioQueueBufferRef __nullable * __nonnull outBuffer)              __OSX_AVAILABLE_STARTING(__MAC_10_6,__IPHONE_2_0);
+                                    AudioQueueBufferRef __nullable * __nonnull outBuffer)              API_AVAILABLE(macos(10.6), ios(2.0), watchos(2.0), tvos(9.0));
 
 /*!
     @function   AudioQueueFreeBuffer
@@ -1091,7 +1091,7 @@
 */
 extern OSStatus
 AudioQueueFreeBuffer(               AudioQueueRef           inAQ,
-                                    AudioQueueBufferRef     inBuffer)           __OSX_AVAILABLE_STARTING(__MAC_10_5,__IPHONE_2_0);
+                                    AudioQueueBufferRef     inBuffer)           API_AVAILABLE(macos(10.5), ios(2.0), watchos(2.0), tvos(9.0));
 
 
 
@@ -1125,7 +1125,7 @@
 AudioQueueEnqueueBuffer(            AudioQueueRef                       inAQ,
                                     AudioQueueBufferRef                 inBuffer,
                                     UInt32                              inNumPacketDescs,
-                                    const AudioStreamPacketDescription * __nullable inPacketDescs)      __OSX_AVAILABLE_STARTING(__MAC_10_5,__IPHONE_2_0);
+                                    const AudioStreamPacketDescription * __nullable inPacketDescs)      API_AVAILABLE(macos(10.5), ios(2.0), watchos(2.0), tvos(9.0));
 
 /*!
     @function   AudioQueueEnqueueBufferWithParameters
@@ -1198,7 +1198,7 @@
                                     UInt32                                       inNumParamValues,
                                     const AudioQueueParameterEvent * __nullable  inParamValues,
                                     const AudioTimeStamp * __nullable            inStartTime,
-                                    AudioTimeStamp * __nullable                  outActualStartTime)     __OSX_AVAILABLE_STARTING(__MAC_10_5,__IPHONE_2_0);
+                                    AudioTimeStamp * __nullable                  outActualStartTime)     API_AVAILABLE(macos(10.5), ios(2.0), watchos(2.0), tvos(9.0));
 
 #pragma mark -
 #pragma mark Queue Control
@@ -1221,7 +1221,7 @@
 */
 extern OSStatus
 AudioQueueStart(                    AudioQueueRef                     inAQ,
-                                    const AudioTimeStamp * __nullable inStartTime)        __OSX_AVAILABLE_STARTING(__MAC_10_5,__IPHONE_2_0);
+                                    const AudioTimeStamp * __nullable inStartTime)        API_AVAILABLE(macos(10.5), ios(2.0), watchos(2.0), tvos(9.0));
 
 /*!
     @function   AudioQueuePrime
@@ -1251,7 +1251,7 @@
 extern OSStatus
 AudioQueuePrime(                    AudioQueueRef           inAQ,
                                     UInt32                  inNumberOfFramesToPrepare,
-                                    UInt32 * __nullable     outNumberOfFramesPrepared)  __OSX_AVAILABLE_STARTING(__MAC_10_5,__IPHONE_2_0);
+                                    UInt32 * __nullable     outNumberOfFramesPrepared)  API_AVAILABLE(macos(10.5), ios(2.0), watchos(2.0), tvos(9.0));
 
 /*!
     @function   AudioQueueStop
@@ -1280,7 +1280,7 @@
 */
 extern OSStatus
 AudioQueueStop(                     AudioQueueRef           inAQ,
-                                    Boolean                 inImmediate)            __OSX_AVAILABLE_STARTING(__MAC_10_5,__IPHONE_2_0);
+                                    Boolean                 inImmediate)            API_AVAILABLE(macos(10.5), ios(2.0), watchos(2.0), tvos(9.0));
 
 /*!
     @function   AudioQueuePause
@@ -1293,7 +1293,7 @@
     @result     An OSStatus result code.
 */
 extern OSStatus
-AudioQueuePause(                    AudioQueueRef           inAQ)       __OSX_AVAILABLE_STARTING(__MAC_10_5,__IPHONE_2_0);
+AudioQueuePause(                    AudioQueueRef           inAQ)       API_AVAILABLE(macos(10.5), ios(2.0), watchos(2.0), tvos(9.0));
 
 /*!
     @function   AudioQueueFlush
@@ -1316,7 +1316,7 @@
     @result     An OSStatus result code.
 */
 extern OSStatus
-AudioQueueFlush(                    AudioQueueRef           inAQ)            __OSX_AVAILABLE_STARTING(__MAC_10_5,__IPHONE_2_0);
+AudioQueueFlush(                    AudioQueueRef           inAQ)            API_AVAILABLE(macos(10.5), ios(2.0), watchos(2.0), tvos(9.0));
 
 /*!
     @function   AudioQueueReset
@@ -1339,7 +1339,7 @@
     @result     An OSStatus result code.
 */
 extern OSStatus
-AudioQueueReset(                    AudioQueueRef           inAQ)            __OSX_AVAILABLE_STARTING(__MAC_10_5,__IPHONE_2_0);
+AudioQueueReset(                    AudioQueueRef           inAQ)            API_AVAILABLE(macos(10.5), ios(2.0), watchos(2.0), tvos(9.0));
 
 #pragma mark -
 #pragma mark Parameter Management
@@ -1367,7 +1367,7 @@
 extern OSStatus
 AudioQueueGetParameter(             AudioQueueRef               inAQ,
                                     AudioQueueParameterID       inParamID,
-                                    AudioQueueParameterValue *  outValue)       __OSX_AVAILABLE_STARTING(__MAC_10_5,__IPHONE_2_0);
+                                    AudioQueueParameterValue *  outValue)       API_AVAILABLE(macos(10.5), ios(2.0), watchos(2.0), tvos(9.0));
 
 /*!
     @function   AudioQueueSetParameter
@@ -1385,7 +1385,7 @@
 extern OSStatus
 AudioQueueSetParameter(             AudioQueueRef               inAQ,
                                     AudioQueueParameterID       inParamID,
-                                    AudioQueueParameterValue    inValue)        __OSX_AVAILABLE_STARTING(__MAC_10_5,__IPHONE_2_0);
+                                    AudioQueueParameterValue    inValue)        API_AVAILABLE(macos(10.5), ios(2.0), watchos(2.0), tvos(9.0));
 
                                                                         
 #pragma mark -
@@ -1414,7 +1414,7 @@
 AudioQueueGetProperty(              AudioQueueRef           inAQ,
                                     AudioQueuePropertyID    inID,
                                     void *                  outData,
-                                    UInt32 *                ioDataSize)             __OSX_AVAILABLE_STARTING(__MAC_10_5,__IPHONE_2_0);
+                                    UInt32 *                ioDataSize)             API_AVAILABLE(macos(10.5), ios(2.0), watchos(2.0), tvos(9.0));
 
 /*!
     @function   AudioQueueSetProperty
@@ -1436,7 +1436,7 @@
 AudioQueueSetProperty(              AudioQueueRef           inAQ,
                                     AudioQueuePropertyID    inID,
                                     const void *            inData,
-                                    UInt32                  inDataSize)             __OSX_AVAILABLE_STARTING(__MAC_10_5,__IPHONE_2_0);
+                                    UInt32                  inDataSize)             API_AVAILABLE(macos(10.5), ios(2.0), watchos(2.0), tvos(9.0));
 
 
 /*!
@@ -1456,7 +1456,7 @@
 extern OSStatus
 AudioQueueGetPropertySize(          AudioQueueRef           inAQ,
                                     AudioQueuePropertyID    inID,
-                                    UInt32 *                outDataSize)            __OSX_AVAILABLE_STARTING(__MAC_10_5,__IPHONE_2_0);
+                                    UInt32 *                outDataSize)            API_AVAILABLE(macos(10.5), ios(2.0), watchos(2.0), tvos(9.0));
 
 /*!
     @function   AudioQueueAddPropertyListener
@@ -1481,7 +1481,7 @@
 AudioQueueAddPropertyListener(      AudioQueueRef                   inAQ,
                                     AudioQueuePropertyID            inID,
                                     AudioQueuePropertyListenerProc  inProc,
-                                    void * __nullable               inUserData)     __OSX_AVAILABLE_STARTING(__MAC_10_5,__IPHONE_2_0);
+                                    void * __nullable               inUserData)     API_AVAILABLE(macos(10.5), ios(2.0), watchos(2.0), tvos(9.0));
 
 /*!
     @function   AudioQueueRemovePropertyListener
@@ -1502,7 +1502,7 @@
 AudioQueueRemovePropertyListener(   AudioQueueRef                   inAQ,
                                     AudioQueuePropertyID            inID,
                                     AudioQueuePropertyListenerProc  inProc,
-                                    void * __nullable               inUserData)     __OSX_AVAILABLE_STARTING(__MAC_10_5,__IPHONE_2_0);
+                                    void * __nullable               inUserData)     API_AVAILABLE(macos(10.5), ios(2.0), watchos(2.0), tvos(9.0));
 
                                     
 
@@ -1527,7 +1527,7 @@
 */
 extern OSStatus
 AudioQueueCreateTimeline(           AudioQueueRef           inAQ,
-                                    AudioQueueTimelineRef __nullable * __nonnull outTimeline)            __OSX_AVAILABLE_STARTING(__MAC_10_5,__IPHONE_2_0);
+                                    AudioQueueTimelineRef __nullable * __nonnull outTimeline)            API_AVAILABLE(macos(10.5), ios(2.0), watchos(2.0), tvos(9.0));
 
 /*!
     @function   AudioQueueDisposeTimeline
@@ -1545,7 +1545,7 @@
 */
 extern OSStatus
 AudioQueueDisposeTimeline(          AudioQueueRef           inAQ,
-                                    AudioQueueTimelineRef   inTimeline)             __OSX_AVAILABLE_STARTING(__MAC_10_5,__IPHONE_2_0);
+                                    AudioQueueTimelineRef   inTimeline)             API_AVAILABLE(macos(10.5), ios(2.0), watchos(2.0), tvos(9.0));
 
 /*!
     @function   AudioQueueGetCurrentTime
@@ -1576,7 +1576,7 @@
 AudioQueueGetCurrentTime(           AudioQueueRef                    inAQ,
                                     AudioQueueTimelineRef __nullable inTimeline,
                                     AudioTimeStamp * __nullable      outTimeStamp,
-                                    Boolean * __nullable             outTimelineDiscontinuity)       __OSX_AVAILABLE_STARTING(__MAC_10_5,__IPHONE_2_0);
+                                    Boolean * __nullable             outTimelineDiscontinuity)       API_AVAILABLE(macos(10.5), ios(2.0), watchos(2.0), tvos(9.0));
 
 /*!
     @function   AudioQueueDeviceGetCurrentTime
@@ -1596,7 +1596,7 @@
 */
 extern OSStatus
 AudioQueueDeviceGetCurrentTime(     AudioQueueRef           inAQ,
-                                    AudioTimeStamp *        outTimeStamp)      __OSX_AVAILABLE_STARTING(__MAC_10_5,__IPHONE_2_0);
+                                    AudioTimeStamp *        outTimeStamp)      API_AVAILABLE(macos(10.5), ios(2.0), watchos(2.0), tvos(9.0));
 
 /*!
     @function   AudioQueueDeviceTranslateTime
@@ -1629,7 +1629,7 @@
 extern OSStatus
 AudioQueueDeviceTranslateTime(      AudioQueueRef           inAQ,
                                     const AudioTimeStamp *  inTime,
-                                    AudioTimeStamp *        outTime)        __OSX_AVAILABLE_STARTING(__MAC_10_5,__IPHONE_2_0);
+                                    AudioTimeStamp *        outTime)        API_AVAILABLE(macos(10.5), ios(2.0), watchos(2.0), tvos(9.0));
 
 /*!
     @function   AudioQueueDeviceGetNearestStartTime
@@ -1647,7 +1647,7 @@
 extern OSStatus
 AudioQueueDeviceGetNearestStartTime(AudioQueueRef           inAQ,
                                     AudioTimeStamp *        ioRequestedStartTime,
-                                    UInt32                  inFlags)        __OSX_AVAILABLE_STARTING(__MAC_10_5,__IPHONE_2_0);
+                                    UInt32                  inFlags)        API_AVAILABLE(macos(10.5), ios(2.0), watchos(2.0), tvos(9.0));
 
 #pragma mark -
 #pragma mark Offline Rendering
@@ -1678,7 +1678,7 @@
 AudioQueueSetOfflineRenderFormat(   AudioQueueRef                                  inAQ,
                                     const AudioStreamBasicDescription * __nullable inFormat,
                                     const AudioChannelLayout * __nullable          inLayout)
-																		__OSX_AVAILABLE_STARTING(__MAC_10_5,__IPHONE_2_0);
+																		API_AVAILABLE(macos(10.5), ios(2.0), watchos(2.0), tvos(9.0));
 
 /*!
     @function   AudioQueueOfflineRender
@@ -1701,7 +1701,7 @@
 AudioQueueOfflineRender(            AudioQueueRef           inAQ,
                                     const AudioTimeStamp *  inTimestamp,
                                     AudioQueueBufferRef     ioBuffer,
-                                    UInt32                  inNumberFrames)     __OSX_AVAILABLE_STARTING(__MAC_10_5,__IPHONE_2_0);
+                                    UInt32                  inNumberFrames)     API_AVAILABLE(macos(10.5), ios(2.0), watchos(2.0), tvos(9.0));
 
 #pragma mark -
 #pragma mark Processing Taps
@@ -1769,7 +1769,7 @@
                                     UInt32 *                        outMaxFrames,
                                     AudioStreamBasicDescription *   outProcessingFormat,
                                     AudioQueueProcessingTapRef __nullable * __nonnull outAQTap)
-                                        __OSX_AVAILABLE_STARTING(__MAC_10_7,__IPHONE_6_0);
+                                        API_AVAILABLE(macos(10.7), ios(6.0), watchos(2.0), tvos(9.0));
 
 /*!
     @function   AudioQueueProcessingTapDispose
@@ -1785,7 +1785,7 @@
 */
 extern OSStatus 
 AudioQueueProcessingTapDispose(     AudioQueueProcessingTapRef      inAQTap)
-                                        __OSX_AVAILABLE_STARTING(__MAC_10_7,__IPHONE_6_0);
+                                        API_AVAILABLE(macos(10.7), ios(6.0), watchos(2.0), tvos(9.0));
 
 /*!
     @function   AudioQueueProcessingTapGetSourceAudio
@@ -1825,7 +1825,7 @@
                                     AudioQueueProcessingTapFlags *  outFlags,
                                     UInt32 *                        outNumberFrames,
                                     AudioBufferList *               ioData)
-                                        __OSX_AVAILABLE_STARTING(__MAC_10_7,__IPHONE_6_0);
+                                        API_AVAILABLE(macos(10.7), ios(6.0), watchos(2.0), tvos(9.0));
 
 /*!
     @function   AudioQueueProcessingTapGetQueueTime
@@ -1853,7 +1853,7 @@
 AudioQueueProcessingTapGetQueueTime(    AudioQueueProcessingTapRef  inAQTap,
                                         Float64 *                   outQueueSampleTime,
                                         UInt32 *                    outQueueFrameCount)
-                                        __OSX_AVAILABLE_STARTING(__MAC_10_8,__IPHONE_6_0);
+                                        API_AVAILABLE(macos(10.8), ios(6.0), watchos(2.0), tvos(9.0));
 
 #ifdef __cplusplus
 }
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AudioServices.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AudioServices.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AudioServices.h	2018-04-25 16:35:52.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AudioServices.h	2018-05-31 01:40:57.000000000 -0700
@@ -21,7 +21,8 @@
     #if !TARGET_OS_IPHONE
         #include <CoreAudio/AudioHardware.h>
         #include <AudioToolbox/AudioHardwareService.h>
-    #elif TARGET_OS_IOS
+    #elif TARGET_OS_IOS && !(0 && !TARGET_OS_SIMULATOR && !TARGET_OS_EMBEDDED)
+    	
         #include <AudioToolbox/AudioSession.h>
     #endif
     #include <CoreFoundation/CoreFoundation.h>
@@ -184,7 +185,7 @@
 extern OSStatus 
 AudioServicesCreateSystemSoundID(   CFURLRef                    inFileURL,
                                     SystemSoundID*              outSystemSoundID)
-                                                                __OSX_AVAILABLE_STARTING(__MAC_10_5,__IPHONE_2_0);
+                                                                API_AVAILABLE(macos(10.5), ios(2.0), watchos(2.0), tvos(9.0));
 	
 /*!
     @function       AudioServicesDisposeSystemSoundID
@@ -197,7 +198,7 @@
 */
 extern OSStatus 
 AudioServicesDisposeSystemSoundID(SystemSoundID inSystemSoundID)                                    
-                                                                __OSX_AVAILABLE_STARTING(__MAC_10_5,__IPHONE_2_0);
+                                                                API_AVAILABLE(macos(10.5), ios(2.0), watchos(2.0), tvos(9.0));
 
 /*!
     @function       AudioServicesPlayAlertSoundWithCompletion
@@ -215,7 +216,7 @@
 extern void
 AudioServicesPlayAlertSoundWithCompletion(  SystemSoundID inSystemSoundID,
                                             void (^__nullable inCompletionBlock)(void))
-                                                                    __OSX_AVAILABLE_STARTING(__MAC_10_11, __IPHONE_9_0);
+                                                                    API_AVAILABLE(macos(10.11), ios(9.0), watchos(2.0), tvos(9.0));
                                                                 
 /*!
     @function       AudioServicesPlaySystemSoundWithCompletion
@@ -231,7 +232,7 @@
 extern void
 AudioServicesPlaySystemSoundWithCompletion(     SystemSoundID inSystemSoundID,
                                                 void (^__nullable inCompletionBlock)(void))
-                                                                        __OSX_AVAILABLE_STARTING(__MAC_10_11, __IPHONE_9_0);
+                                                                        API_AVAILABLE(macos(10.11), ios(9.0), watchos(2.0), tvos(9.0));
                                                                 
 /*!
     @function       AudioServicesGetPropertyInfo
@@ -257,7 +258,7 @@
                               const void * __nullable   inSpecifier,
                               UInt32 * __nullable       outPropertyDataSize,
                               Boolean * __nullable      outWritable)
-                                                                    __OSX_AVAILABLE_STARTING(__MAC_10_5,__IPHONE_2_0);
+                                                                    API_AVAILABLE(macos(10.5), ios(2.0), watchos(2.0), tvos(9.0));
 
 /*!
     @function       AudioServicesGetProperty
@@ -284,7 +285,7 @@
                             const void * __nullable         inSpecifier,
                             UInt32 *                        ioPropertyDataSize,
                             void * __nullable               outPropertyData)
-                                                                __OSX_AVAILABLE_STARTING(__MAC_10_5,__IPHONE_2_0);
+                                                                API_AVAILABLE(macos(10.5), ios(2.0), watchos(2.0), tvos(9.0));
 
 /*!
     @function       AudioServicesSetProperty
@@ -308,7 +309,7 @@
                             const void * __nullable             inSpecifier,
                             UInt32                              inPropertyDataSize,
                             const void *                        inPropertyData)
-                                                                __OSX_AVAILABLE_STARTING(__MAC_10_5,__IPHONE_2_0);
+                                                                API_AVAILABLE(macos(10.5), ios(2.0), watchos(2.0), tvos(9.0));
                                                                 
 /*!
     This function will be deprecated in a future release. Use AudioServicesPlayAlertSoundWithCompletion instead.
@@ -323,7 +324,7 @@
 */
 extern void 
 AudioServicesPlayAlertSound(SystemSoundID inSystemSoundID)                                          
-                                                                __OSX_AVAILABLE_STARTING(__MAC_10_5,__IPHONE_2_0);
+                                                                API_AVAILABLE(macos(10.5), ios(2.0), watchos(2.0), tvos(9.0));
                                                                 
 /*!
     This function will be deprecated in a future release. Use AudioServicesPlaySystemSoundWithCompletion instead.
@@ -336,7 +337,7 @@
 */
 extern void 
 AudioServicesPlaySystemSound(SystemSoundID inSystemSoundID)                                         
-                                                                __OSX_AVAILABLE_STARTING(__MAC_10_5,__IPHONE_2_0);
+                                                                API_AVAILABLE(macos(10.5), ios(2.0), watchos(2.0), tvos(9.0));
                                                                 
 /*!
     This function will be deprecated in a future release. Use AudioServicesPlayAlertSoundWithCompletion 
@@ -368,7 +369,7 @@
                                     	CFStringRef __nullable                              inRunLoopMode,
                                     	AudioServicesSystemSoundCompletionProc              inCompletionRoutine,
                                     	void * __nullable                                   inClientData)
-                                                                    __OSX_AVAILABLE_STARTING(__MAC_10_5,__IPHONE_2_0);
+                                                                    API_AVAILABLE(macos(10.5), ios(2.0), watchos(2.0), tvos(9.0));
 
 /*!
     This function will be deprecated in a future release. Use AudioServicesPlayAlertSoundWithCompletion
@@ -384,7 +385,7 @@
 */
 extern void 
 AudioServicesRemoveSystemSoundCompletion(SystemSoundID inSystemSoundID)                             
-                                                                    __OSX_AVAILABLE_STARTING(__MAC_10_5,__IPHONE_2_0);
+                                                                    API_AVAILABLE(macos(10.5), ios(2.0), watchos(2.0), tvos(9.0));
 
 CF_ASSUME_NONNULL_END
     
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AudioSession.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AudioSession.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AudioSession.h	2018-04-19 16:48:06.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AudioSession.h	2018-05-31 01:40:21.000000000 -0700
@@ -220,22 +220,22 @@
     
 	// CFString version of kAudioSession_AudioRouteChangeKey_Reason.  This is more convenient to use than the raw string version.
 	// Available in iOS 5.0 or greater          
-	extern const CFStringRef kAudioSession_RouteChangeKey_Reason                __OSX_AVAILABLE_BUT_DEPRECATED(__MAC_NA,__MAC_NA,__IPHONE_5_0,__IPHONE_7_0);
+	extern const CFStringRef kAudioSession_RouteChangeKey_Reason                API_DEPRECATED("no longer supported", ios(5.0, 7.0)) API_UNAVAILABLE(macos) API_PROHIBITED(watchos, tvos);
 	
 	// CFDictionary keys for kAudioSessionProperty_AudioRouteChange
 	// Available in iOS 5.0 or greater      
-	extern const CFStringRef   kAudioSession_AudioRouteChangeKey_PreviousRouteDescription  __OSX_AVAILABLE_BUT_DEPRECATED(__MAC_NA,__MAC_NA,__IPHONE_5_0,__IPHONE_7_0);
-	extern const CFStringRef   kAudioSession_AudioRouteChangeKey_CurrentRouteDescription   __OSX_AVAILABLE_BUT_DEPRECATED(__MAC_NA,__MAC_NA,__IPHONE_5_0,__IPHONE_7_0);
+	extern const CFStringRef   kAudioSession_AudioRouteChangeKey_PreviousRouteDescription  API_DEPRECATED("no longer supported", ios(5.0, 7.0)) API_UNAVAILABLE(macos) API_PROHIBITED(watchos, tvos);
+	extern const CFStringRef   kAudioSession_AudioRouteChangeKey_CurrentRouteDescription   API_DEPRECATED("no longer supported", ios(5.0, 7.0)) API_UNAVAILABLE(macos) API_PROHIBITED(watchos, tvos);
 	
 	// CFDictionary keys for kAudioSessionProperty_AudioRouteDescription    
 	// Available in iOS 5.0 or greater    
-	extern const CFStringRef   kAudioSession_AudioRouteKey_Inputs   __OSX_AVAILABLE_BUT_DEPRECATED(__MAC_NA,__MAC_NA,__IPHONE_5_0,__IPHONE_7_0);
-	extern const CFStringRef   kAudioSession_AudioRouteKey_Outputs  __OSX_AVAILABLE_BUT_DEPRECATED(__MAC_NA,__MAC_NA,__IPHONE_5_0,__IPHONE_7_0);
+	extern const CFStringRef   kAudioSession_AudioRouteKey_Inputs   API_DEPRECATED("no longer supported", ios(5.0, 7.0)) API_UNAVAILABLE(macos) API_PROHIBITED(watchos, tvos);
+	extern const CFStringRef   kAudioSession_AudioRouteKey_Outputs  API_DEPRECATED("no longer supported", ios(5.0, 7.0)) API_UNAVAILABLE(macos) API_PROHIBITED(watchos, tvos);
 	
 	// key(s) for the CFDictionary associated with each entry of the CFArrays returned by kAudioSession_AudioRouteKey_Inputs
 	// and kAudioSession_AudioRouteKey_Outputs.  
 	// Available in iOS 5.0 or greater        
-	extern const CFStringRef   kAudioSession_AudioRouteKey_Type     __OSX_AVAILABLE_BUT_DEPRECATED(__MAC_NA,__MAC_NA,__IPHONE_5_0,__IPHONE_7_0);
+	extern const CFStringRef   kAudioSession_AudioRouteKey_Type     API_DEPRECATED("no longer supported", ios(5.0, 7.0)) API_UNAVAILABLE(macos) API_PROHIBITED(watchos, tvos);
     
     
 	/*!
@@ -254,11 +254,11 @@
 	 @constant       kAudioSessionInputRoute_USBAudio
 	 A Universal Serial Bus input
 	 */    
-	extern const CFStringRef   kAudioSessionInputRoute_LineIn       __OSX_AVAILABLE_BUT_DEPRECATED(__MAC_NA,__MAC_NA,__IPHONE_5_0,__IPHONE_7_0);
-	extern const CFStringRef   kAudioSessionInputRoute_BuiltInMic   __OSX_AVAILABLE_BUT_DEPRECATED(__MAC_NA,__MAC_NA,__IPHONE_5_0,__IPHONE_7_0);
-	extern const CFStringRef   kAudioSessionInputRoute_HeadsetMic   __OSX_AVAILABLE_BUT_DEPRECATED(__MAC_NA,__MAC_NA,__IPHONE_5_0,__IPHONE_7_0);
-	extern const CFStringRef   kAudioSessionInputRoute_BluetoothHFP __OSX_AVAILABLE_BUT_DEPRECATED(__MAC_NA,__MAC_NA,__IPHONE_5_0,__IPHONE_7_0);
-	extern const CFStringRef   kAudioSessionInputRoute_USBAudio     __OSX_AVAILABLE_BUT_DEPRECATED(__MAC_NA,__MAC_NA,__IPHONE_5_0,__IPHONE_7_0);
+	extern const CFStringRef   kAudioSessionInputRoute_LineIn       API_DEPRECATED("no longer supported", ios(5.0, 7.0)) API_UNAVAILABLE(macos) API_PROHIBITED(watchos, tvos);
+	extern const CFStringRef   kAudioSessionInputRoute_BuiltInMic   API_DEPRECATED("no longer supported", ios(5.0, 7.0)) API_UNAVAILABLE(macos) API_PROHIBITED(watchos, tvos);
+	extern const CFStringRef   kAudioSessionInputRoute_HeadsetMic   API_DEPRECATED("no longer supported", ios(5.0, 7.0)) API_UNAVAILABLE(macos) API_PROHIBITED(watchos, tvos);
+	extern const CFStringRef   kAudioSessionInputRoute_BluetoothHFP API_DEPRECATED("no longer supported", ios(5.0, 7.0)) API_UNAVAILABLE(macos) API_PROHIBITED(watchos, tvos);
+	extern const CFStringRef   kAudioSessionInputRoute_USBAudio     API_DEPRECATED("no longer supported", ios(5.0, 7.0)) API_UNAVAILABLE(macos) API_PROHIBITED(watchos, tvos);
     
 	/*!
 	 @enum           AudioSession route output types
@@ -284,24 +284,24 @@
 	 @constant       kAudioSessionOutputRoute_AirPlay
 	 Output on a remote Air Play device
 	 */
-	extern const CFStringRef kAudioSessionOutputRoute_LineOut           __OSX_AVAILABLE_BUT_DEPRECATED(__MAC_NA,__MAC_NA,__IPHONE_5_0,__IPHONE_7_0);        
-	extern const CFStringRef kAudioSessionOutputRoute_Headphones        __OSX_AVAILABLE_BUT_DEPRECATED(__MAC_NA,__MAC_NA,__IPHONE_5_0,__IPHONE_7_0);     
-	extern const CFStringRef kAudioSessionOutputRoute_BluetoothHFP      __OSX_AVAILABLE_BUT_DEPRECATED(__MAC_NA,__MAC_NA,__IPHONE_5_0,__IPHONE_7_0);   
-	extern const CFStringRef kAudioSessionOutputRoute_BluetoothA2DP     __OSX_AVAILABLE_BUT_DEPRECATED(__MAC_NA,__MAC_NA,__IPHONE_5_0,__IPHONE_7_0);  
-	extern const CFStringRef kAudioSessionOutputRoute_BuiltInReceiver   __OSX_AVAILABLE_BUT_DEPRECATED(__MAC_NA,__MAC_NA,__IPHONE_5_0,__IPHONE_7_0);
-	extern const CFStringRef kAudioSessionOutputRoute_BuiltInSpeaker    __OSX_AVAILABLE_BUT_DEPRECATED(__MAC_NA,__MAC_NA,__IPHONE_5_0,__IPHONE_7_0);
-	extern const CFStringRef kAudioSessionOutputRoute_USBAudio          __OSX_AVAILABLE_BUT_DEPRECATED(__MAC_NA,__MAC_NA,__IPHONE_5_0,__IPHONE_7_0);   
-	extern const CFStringRef kAudioSessionOutputRoute_HDMI              __OSX_AVAILABLE_BUT_DEPRECATED(__MAC_NA,__MAC_NA,__IPHONE_5_0,__IPHONE_7_0);
-	extern const CFStringRef kAudioSessionOutputRoute_AirPlay           __OSX_AVAILABLE_BUT_DEPRECATED(__MAC_NA,__MAC_NA,__IPHONE_5_0,__IPHONE_7_0);    
+	extern const CFStringRef kAudioSessionOutputRoute_LineOut           API_DEPRECATED("no longer supported", ios(5.0, 7.0)) API_UNAVAILABLE(macos) API_PROHIBITED(watchos, tvos);
+	extern const CFStringRef kAudioSessionOutputRoute_Headphones        API_DEPRECATED("no longer supported", ios(5.0, 7.0)) API_UNAVAILABLE(macos) API_PROHIBITED(watchos, tvos);
+	extern const CFStringRef kAudioSessionOutputRoute_BluetoothHFP      API_DEPRECATED("no longer supported", ios(5.0, 7.0)) API_UNAVAILABLE(macos) API_PROHIBITED(watchos, tvos);
+	extern const CFStringRef kAudioSessionOutputRoute_BluetoothA2DP     API_DEPRECATED("no longer supported", ios(5.0, 7.0)) API_UNAVAILABLE(macos) API_PROHIBITED(watchos, tvos);
+	extern const CFStringRef kAudioSessionOutputRoute_BuiltInReceiver   API_DEPRECATED("no longer supported", ios(5.0, 7.0)) API_UNAVAILABLE(macos) API_PROHIBITED(watchos, tvos);
+	extern const CFStringRef kAudioSessionOutputRoute_BuiltInSpeaker    API_DEPRECATED("no longer supported", ios(5.0, 7.0)) API_UNAVAILABLE(macos) API_PROHIBITED(watchos, tvos);
+	extern const CFStringRef kAudioSessionOutputRoute_USBAudio          API_DEPRECATED("no longer supported", ios(5.0, 7.0)) API_UNAVAILABLE(macos) API_PROHIBITED(watchos, tvos);
+	extern const CFStringRef kAudioSessionOutputRoute_HDMI              API_DEPRECATED("no longer supported", ios(5.0, 7.0)) API_UNAVAILABLE(macos) API_PROHIBITED(watchos, tvos);
+	extern const CFStringRef kAudioSessionOutputRoute_AirPlay           API_DEPRECATED("no longer supported", ios(5.0, 7.0)) API_UNAVAILABLE(macos) API_PROHIBITED(watchos, tvos);
 	
     
 	// CFDictionary keys for kAudioSessionProperty_InputSources
-	extern const CFStringRef   kAudioSession_InputSourceKey_ID            __OSX_AVAILABLE_BUT_DEPRECATED(__MAC_NA,__MAC_NA,__IPHONE_5_0,__IPHONE_7_0);
-	extern const CFStringRef   kAudioSession_InputSourceKey_Description   __OSX_AVAILABLE_BUT_DEPRECATED(__MAC_NA,__MAC_NA,__IPHONE_5_0,__IPHONE_7_0);
+	extern const CFStringRef   kAudioSession_InputSourceKey_ID            API_DEPRECATED("no longer supported", ios(5.0, 7.0)) API_UNAVAILABLE(macos) API_PROHIBITED(watchos, tvos);
+	extern const CFStringRef   kAudioSession_InputSourceKey_Description   API_DEPRECATED("no longer supported", ios(5.0, 7.0)) API_UNAVAILABLE(macos) API_PROHIBITED(watchos, tvos);
 	
 	// CFDictionary keys for kAudioSessionProperty_OutputDestinations
-	extern const CFStringRef   kAudioSession_OutputDestinationKey_ID            __OSX_AVAILABLE_BUT_DEPRECATED(__MAC_NA,__MAC_NA,__IPHONE_5_0,__IPHONE_7_0);
-	extern const CFStringRef   kAudioSession_OutputDestinationKey_Description   __OSX_AVAILABLE_BUT_DEPRECATED(__MAC_NA,__MAC_NA,__IPHONE_5_0,__IPHONE_7_0);
+	extern const CFStringRef   kAudioSession_OutputDestinationKey_ID            API_DEPRECATED("no longer supported", ios(5.0, 7.0)) API_UNAVAILABLE(macos) API_PROHIBITED(watchos, tvos);
+	extern const CFStringRef   kAudioSession_OutputDestinationKey_Description   API_DEPRECATED("no longer supported", ios(5.0, 7.0)) API_UNAVAILABLE(macos) API_PROHIBITED(watchos, tvos);
     
     
 	//==================================================================================================
@@ -650,7 +650,7 @@
 						   CFStringRef                         inRunLoopMode, 
 						   AudioSessionInterruptionListener    inInterruptionListener, 
 						   void                                *inClientData)              
-	__OSX_AVAILABLE_BUT_DEPRECATED(__MAC_NA,__MAC_NA,__IPHONE_2_0,__IPHONE_7_0);
+	API_DEPRECATED("no longer supported", ios(2.0, 7.0)) API_UNAVAILABLE(macos) API_PROHIBITED(watchos, tvos);
 	
 	/*!
 	 @function       AudioSessionSetActive
@@ -665,7 +665,7 @@
 	 */
 	extern OSStatus
 	AudioSessionSetActive(              Boolean                             active)                     
-	__OSX_AVAILABLE_BUT_DEPRECATED(__MAC_NA,__MAC_NA,__IPHONE_2_0,__IPHONE_7_0);
+	API_DEPRECATED("no longer supported", ios(2.0, 7.0)) API_UNAVAILABLE(macos) API_PROHIBITED(watchos, tvos);
 	
 	//==================================================================================================
 #pragma mark    AudioSessionActivationFlags for AudioSessionSetActiveWithFlags
@@ -701,7 +701,7 @@
 	extern OSStatus
 	AudioSessionSetActiveWithFlags(     Boolean                             active,
 								   UInt32                              inFlags)                    
-	__OSX_AVAILABLE_BUT_DEPRECATED(__MAC_NA,__MAC_NA,__IPHONE_4_0,__IPHONE_7_0);
+	API_DEPRECATED("no longer supported", ios(4.0, 7.0)) API_UNAVAILABLE(macos) API_PROHIBITED(watchos, tvos);
 	
 	/*!
 	 @function       AudioSessionGetProperty
@@ -725,7 +725,7 @@
 	AudioSessionGetProperty(            AudioSessionPropertyID              inID,
 							UInt32                              *ioDataSize,
 							void                                *outData)                   
-	__OSX_AVAILABLE_BUT_DEPRECATED(__MAC_NA,__MAC_NA,__IPHONE_2_0,__IPHONE_7_0);
+	API_DEPRECATED("no longer supported", ios(2.0, 7.0)) API_UNAVAILABLE(macos) API_PROHIBITED(watchos, tvos);
 	
 	/*!
 	 @function       AudioSessionSetProperty
@@ -748,7 +748,7 @@
 	AudioSessionSetProperty(            AudioSessionPropertyID              inID,
 							UInt32                              inDataSize,
 							const void                          *inData)                    
-	__OSX_AVAILABLE_BUT_DEPRECATED(__MAC_NA,__MAC_NA,__IPHONE_2_0,__IPHONE_7_0);
+	API_DEPRECATED("no longer supported", ios(2.0, 7.0)) API_UNAVAILABLE(macos) API_PROHIBITED(watchos, tvos);
 	
 	/*!
 	 @function       AudioSessionGetPropertySize
@@ -763,7 +763,7 @@
 	extern OSStatus
 	AudioSessionGetPropertySize(        AudioSessionPropertyID              inID,
 								UInt32                              *outDataSize)               
-	__OSX_AVAILABLE_BUT_DEPRECATED(__MAC_NA,__MAC_NA,__IPHONE_2_0,__IPHONE_7_0);
+	API_DEPRECATED("no longer supported", ios(2.0, 7.0)) API_UNAVAILABLE(macos) API_PROHIBITED(watchos, tvos);
 	
 	/*!
 	 @function       AudioSessionAddPropertyListener
@@ -786,7 +786,7 @@
 	AudioSessionAddPropertyListener(    AudioSessionPropertyID              inID,
                                     AudioSessionPropertyListener        inProc,
                                     void                                *inClientData)              
-	__OSX_AVAILABLE_BUT_DEPRECATED(__MAC_NA,__MAC_NA,__IPHONE_2_0,__IPHONE_7_0);
+	API_DEPRECATED("no longer supported", ios(2.0, 7.0)) API_UNAVAILABLE(macos) API_PROHIBITED(watchos, tvos);
 	
 	/*!
 	 @function       AudioSessionRemovePropertyListener
@@ -795,7 +795,7 @@
 	 */
 	extern OSStatus
 	AudioSessionRemovePropertyListener(	AudioSessionPropertyID          inID)                           
-	__OSX_AVAILABLE_BUT_DEPRECATED(__MAC_NA,__MAC_NA,__IPHONE_2_0,__IPHONE_2_0);
+	API_DEPRECATED("no longer supported", ios(2.0, 2.0)) API_UNAVAILABLE(macos) API_PROHIBITED(watchos, tvos);
 	
 	/*!
 	 @function       AudioSessionRemovePropertyListener
@@ -820,7 +820,7 @@
 	AudioSessionRemovePropertyListenerWithUserData(	AudioSessionPropertyID          inID,
 												   AudioSessionPropertyListener    inProc,
 												   void                            *inClientData)              
-	__OSX_AVAILABLE_BUT_DEPRECATED(__MAC_NA,__MAC_NA,__IPHONE_2_1,__IPHONE_7_0);
+	API_DEPRECATED("no longer supported", ios(2.1, 7.0)) API_UNAVAILABLE(macos) API_PROHIBITED(watchos, tvos);
 	
 #pragma mark -
 #pragma mark Deprecated
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AudioToolbox.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AudioToolbox.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AudioToolbox.h	2018-04-25 16:35:52.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AudioToolbox.h	2018-05-30 21:10:53.000000000 -0700
@@ -107,18 +107,18 @@
 
 // prints out the internal state of an object to stdio
 extern void CAShow (void* inObject) 
-											__OSX_AVAILABLE_STARTING(__MAC_10_2,__IPHONE_2_0);
+											API_AVAILABLE(macos(10.2), ios(2.0), watchos(2.0), tvos(9.0));
 
 // prints out the internal state of an object to the supplied FILE
 extern void CAShowFile (void* inObject, FILE* inFile) 
-											__OSX_AVAILABLE_STARTING(__MAC_10_2,__IPHONE_2_0);
+											API_AVAILABLE(macos(10.2), ios(2.0), watchos(2.0), tvos(9.0));
 	
 #if !TARGET_OS_IPHONE
 // this will return the name of a sound bank from a sound bank file
 // the name should be released by the caller
 struct FSRef;
 extern OSStatus GetNameFromSoundBank (const struct FSRef *inSoundBankRef, CFStringRef __nullable * __nonnull outName)
-											__OSX_AVAILABLE_BUT_DEPRECATED(__MAC_10_2,__MAC_10_5, __IPHONE_NA, __IPHONE_NA);
+											API_DEPRECATED("no longer supported", macos(10.2, 10.5)) API_UNAVAILABLE(ios, watchos, tvos);
 #endif
 
 /*!
@@ -136,7 +136,7 @@
 
 extern OSStatus
 CopyNameFromSoundBank (CFURLRef inURL, CFStringRef __nullable * __nonnull outName)
-											__OSX_AVAILABLE_STARTING(__MAC_10_5,__IPHONE_7_0);
+											API_AVAILABLE(macos(10.5), ios(7.0), watchos(2.0), tvos(9.0));
 
 /*!
     @function		CopyInstrumentInfoFromSoundBank
@@ -163,7 +163,7 @@
 */
 
 extern OSStatus CopyInstrumentInfoFromSoundBank (CFURLRef inURL, CFArrayRef __nullable * __nonnull outInstrumentInfo)
-														__OSX_AVAILABLE_STARTING(__MAC_10_8,__IPHONE_7_0);
+														API_AVAILABLE(macos(10.8), ios(7.0), watchos(2.0), tvos(9.0));
 	
 #define kInstrumentInfoKey_Name		"name"
 #define kInstrumentInfoKey_MSB		"MSB"
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AudioUnitProperties.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AudioUnitProperties.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AudioUnitProperties.h	2018-04-27 19:25:21.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AudioUnitProperties.h	2018-05-31 01:40:21.000000000 -0700
@@ -47,8 +47,8 @@
 			- these properties are available on only available on OS X
 */
 
-#ifndef AudioUnit_AudioUnitProperties_h
-#define AudioUnit_AudioUnitProperties_h
+#ifndef AudioToolbox_AudioUnitProperties_h
+#define AudioToolbox_AudioUnitProperties_h
 
 #if !defined(__COREAUDIO_USE_FLAT_INCLUDES__)
 	#include <AudioToolbox/AUComponent.h>
@@ -1996,7 +1996,7 @@
 CF_ENUM(AudioUnitPropertyID) {
 // range (3060->3999)
 	kAudioUnitProperty_DistanceAttenuationData      = 3600
-} __OSX_AVAILABLE_BUT_DEPRECATED(__MAC_10_5,__MAC_10_11, __IPHONE_NA, __IPHONE_NA);
+} API_DEPRECATED("no longer supported", macos(10.5, 10.11)) API_UNAVAILABLE(ios, watchos, tvos);
 
 /*!
 	@struct			AUDistanceAttenuationData
@@ -2008,7 +2008,7 @@
 		Float32	inDistance;	// 0-1000
 		Float32 outGain;	// 0-1
 	} pairs[1]; // this is a variable length array of inNumberOfPairs elements
-} AUDistanceAttenuationData __OSX_AVAILABLE_BUT_DEPRECATED(__MAC_10_5,__MAC_10_11, __IPHONE_NA, __IPHONE_NA);
+} AUDistanceAttenuationData API_DEPRECATED("no longer supported", macos(10.5, 10.11)) API_UNAVAILABLE(ios, watchos, tvos);
 
 
 //=====================================================================================================================
@@ -2375,7 +2375,7 @@
 */
 CF_ENUM(AudioUnitPropertyID) {
 	kAUVoiceIOProperty_DuckNonVoiceAudio			= 2102
-} __OSX_AVAILABLE_BUT_DEPRECATED(__MAC_NA, __MAC_NA, __IPHONE_3_0, __IPHONE_7_0);
+} API_DEPRECATED("not longer supported", ios(3.0, 7.0)) API_UNAVAILABLE(macos) API_PROHIBITED(watchos, tvos);
 #endif
 
 /*!
@@ -3626,4 +3626,4 @@
 
 CF_ASSUME_NONNULL_END
 
-#endif // AudioUnit_AudioUnitProperties_h
+#endif // AudioToolbox_AudioUnitProperties_h
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/ExtendedAudioFile.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/ExtendedAudioFile.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/ExtendedAudioFile.h	2018-04-25 16:35:52.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/ExtendedAudioFile.h	2018-05-31 01:40:21.000000000 -0700
@@ -237,7 +237,7 @@
 */
 extern OSStatus
 ExtAudioFileOpenURL(		CFURLRef 					inURL,
-							ExtAudioFileRef __nullable * __nonnull outExtAudioFile)	__OSX_AVAILABLE_STARTING(__MAC_10_5,__IPHONE_2_1);
+							ExtAudioFileRef __nullable * __nonnull outExtAudioFile)	API_AVAILABLE(macos(10.5), ios(2.1), watchos(2.0), tvos(9.0));
 
 /*!
 	@function   ExtAudioFileWrapAudioFileID
@@ -262,7 +262,7 @@
 ExtAudioFileWrapAudioFileID(AudioFileID					inFileID,
 							Boolean						inForWriting,
 							ExtAudioFileRef __nullable * __nonnull outExtAudioFile)
-																			__OSX_AVAILABLE_STARTING(__MAC_10_4,__IPHONE_2_1);
+																			API_AVAILABLE(macos(10.4), ios(2.1), watchos(2.0), tvos(9.0));
 
 /*!
 	@function   ExtAudioFileCreateWithURL
@@ -300,7 +300,7 @@
 							const AudioChannelLayout * __nullable inChannelLayout,
                     		UInt32								inFlags,
 							ExtAudioFileRef __nullable * __nonnull outExtAudioFile)
-																			__OSX_AVAILABLE_STARTING(__MAC_10_5,__IPHONE_2_1);
+																			API_AVAILABLE(macos(10.5), ios(2.1), watchos(2.0), tvos(9.0));
 																			
 #if !TARGET_OS_IPHONE
 /*!
@@ -320,7 +320,7 @@
 */
 extern OSStatus
 ExtAudioFileOpen(			const struct FSRef *		inFSRef,
-							ExtAudioFileRef __nullable * __nonnull outExtAudioFile)	__OSX_AVAILABLE_BUT_DEPRECATED(__MAC_10_4,__MAC_10_6,__IPHONE_NA,__IPHONE_NA);
+							ExtAudioFileRef __nullable * __nonnull outExtAudioFile)	API_DEPRECATED("no longer supported", macos(10.4, 10.6)) API_UNAVAILABLE(ios, watchos, tvos);
 
 /*!
 	@function   ExtAudioFileCreateNew
@@ -357,7 +357,7 @@
 							const AudioStreamBasicDescription * inStreamDesc,
 							const AudioChannelLayout * __nullable inChannelLayout,
 							ExtAudioFileRef __nullable * __nonnull outExtAudioFile)
-																			__OSX_AVAILABLE_BUT_DEPRECATED(__MAC_10_4,__MAC_10_6,__IPHONE_NA,__IPHONE_NA);
+																			API_DEPRECATED("no longer supported", macos(10.4, 10.6)) API_UNAVAILABLE(ios, watchos, tvos);
 #endif
 
 /*!
@@ -373,7 +373,7 @@
 */
 extern OSStatus
 ExtAudioFileDispose(		ExtAudioFileRef				inExtAudioFile)		
-																			__OSX_AVAILABLE_STARTING(__MAC_10_4,__IPHONE_2_1);
+																			API_AVAILABLE(macos(10.4), ios(2.1), watchos(2.0), tvos(9.0));
 
 
 //==================================================================================================
@@ -412,7 +412,7 @@
 ExtAudioFileRead(			ExtAudioFileRef			inExtAudioFile,
 							UInt32 *				ioNumberFrames,
 							AudioBufferList *		ioData)					
-																			__OSX_AVAILABLE_STARTING(__MAC_10_4,__IPHONE_2_1);
+																			API_AVAILABLE(macos(10.4), ios(2.1), watchos(2.0), tvos(9.0));
 
 /*!
 	@function   ExtAudioFileWrite
@@ -436,7 +436,7 @@
 ExtAudioFileWrite(			ExtAudioFileRef			inExtAudioFile,
 							UInt32					inNumberFrames,
 							const AudioBufferList * ioData)					
-																			__OSX_AVAILABLE_STARTING(__MAC_10_4,__IPHONE_2_1);
+																			API_AVAILABLE(macos(10.4), ios(2.1), watchos(2.0), tvos(9.0));
 
 /*!
 	@function   ExtAudioFileWriteAsync
@@ -471,7 +471,7 @@
 ExtAudioFileWriteAsync(		ExtAudioFileRef			inExtAudioFile,
 							UInt32					inNumberFrames,
 							const AudioBufferList * __nullable ioData)
-																			__OSX_AVAILABLE_STARTING(__MAC_10_4,__IPHONE_2_1);
+																			API_AVAILABLE(macos(10.4), ios(2.1), watchos(2.0), tvos(9.0));
 
 /*!
 	@function   ExtAudioFileSeek
@@ -496,7 +496,7 @@
 extern OSStatus
 ExtAudioFileSeek(			ExtAudioFileRef			inExtAudioFile,
 							SInt64					inFrameOffset)			
-																			__OSX_AVAILABLE_STARTING(__MAC_10_4,__IPHONE_2_1);
+																			API_AVAILABLE(macos(10.4), ios(2.1), watchos(2.0), tvos(9.0));
 
 /*!
 	@function   ExtAudioFileTell
@@ -515,7 +515,7 @@
 extern OSStatus
 ExtAudioFileTell(			ExtAudioFileRef			inExtAudioFile,
 							SInt64 *				outFrameOffset)			
-																			__OSX_AVAILABLE_STARTING(__MAC_10_4,__IPHONE_2_1);
+																			API_AVAILABLE(macos(10.4), ios(2.1), watchos(2.0), tvos(9.0));
 
 //==================================================================================================
 //	Property Access
@@ -544,7 +544,7 @@
 							ExtAudioFilePropertyID	inPropertyID,
 							UInt32 * __nullable		outSize,
 							Boolean * __nullable	outWritable)
-																			__OSX_AVAILABLE_STARTING(__MAC_10_4,__IPHONE_2_1);
+																			API_AVAILABLE(macos(10.4), ios(2.1), watchos(2.0), tvos(9.0));
 
 /*!
 	@function   ExtAudioFileGetProperty
@@ -568,7 +568,7 @@
 							ExtAudioFilePropertyID	inPropertyID,
 							UInt32 *				ioPropertyDataSize,
 							void *					outPropertyData)
-																			__OSX_AVAILABLE_STARTING(__MAC_10_4,__IPHONE_2_1);
+																			API_AVAILABLE(macos(10.4), ios(2.1), watchos(2.0), tvos(9.0));
 
 /*!
 	@function   ExtAudioFileSetProperty
@@ -591,7 +591,7 @@
 							ExtAudioFilePropertyID	inPropertyID,
 							UInt32					inPropertyDataSize,
 							const void *			inPropertyData)			
-																			__OSX_AVAILABLE_STARTING(__MAC_10_4,__IPHONE_2_1);
+																			API_AVAILABLE(macos(10.4), ios(2.1), watchos(2.0), tvos(9.0));
 
 CF_ASSUME_NONNULL_END
 
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/MusicDevice.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/MusicDevice.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/MusicDevice.h	2018-04-25 16:47:57.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/MusicDevice.h	2018-05-30 21:10:53.000000000 -0700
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
diff -ruN /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/MusicPlayer.h /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/MusicPlayer.h
--- /Applications/Xcode94.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/MusicPlayer.h	2018-04-27 19:25:21.000000000 -0700
+++ /Applications/Xcode10-beta1.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/MusicPlayer.h	2018-05-31 01:40:21.000000000 -0700
@@ -283,9 +283,6 @@
 } AUPresetEvent;
 
 
-#if TARGET_OS_IPHONE
-// CAClock is currently not supported on iOS, so we include the definition of this structure here 
-// (otherwise we include the CAClock header
 /*!
 	@struct		CABarBeatTime
 	@abstract	A display representation of a musical time in beats.
@@ -318,11 +315,6 @@
 	UInt16				reserved;
 };
 typedef struct CABarBeatTime CABarBeatTime;
-#else
-	CF_ASSUME_NONNULL_END
-	#include <AudioToolbox/CoreAudioClock.h>
-	CF_ASSUME_NONNULL_BEGIN
-#endif
 
 typedef struct OpaqueMusicPlayer		*MusicPlayer;
 typedef struct OpaqueMusicSequence		*MusicSequence;
@@ -466,7 +458,7 @@
 	@param		outPlayer	the newly created player
 */
 extern OSStatus
-NewMusicPlayer(			MusicPlayer	__nullable * __nonnull outPlayer)			__OSX_AVAILABLE_STARTING(__MAC_10_0,__IPHONE_5_0);
+NewMusicPlayer(			MusicPlayer	__nullable * __nonnull outPlayer)			API_AVAILABLE(macos(10.0), ios(5.0), watchos(2.0), tvos(9.0));
 
 /*!
 	@function	DisposeMusicPlayer
@@ -474,7 +466,7 @@
 	@param		inPlayer	the player to dispose
 */
 extern OSStatus
-DisposeMusicPlayer(		MusicPlayer		inPlayer)								__OSX_AVAILABLE_STARTING(__MAC_10_0,__IPHONE_5_0);
+DisposeMusicPlayer(		MusicPlayer		inPlayer)								API_AVAILABLE(macos(10.0), ios(5.0), watchos(2.0), tvos(9.0));
 
 
 /*!
@@ -487,7 +479,7 @@
 */
 extern OSStatus
 MusicPlayerSetSequence(	MusicPlayer 	inPlayer,
-						MusicSequence __nullable inSequence)					__OSX_AVAILABLE_STARTING(__MAC_10_0,__IPHONE_5_0);
+						MusicSequence __nullable inSequence)					API_AVAILABLE(macos(10.0), ios(5.0), watchos(2.0), tvos(9.0));
 
 /*!
 	@function	MusicPlayerGetSequence
@@ -499,7 +491,7 @@
 */
 extern OSStatus
 MusicPlayerGetSequence(	MusicPlayer 	inPlayer,
-						MusicSequence __nullable * __nonnull outSequence)		__OSX_AVAILABLE_STARTING(__MAC_10_3,__IPHONE_5_0);
+						MusicSequence __nullable * __nonnull outSequence)		API_AVAILABLE(macos(10.3), ios(5.0), watchos(2.0), tvos(9.0));
 								
 /*!
 	@function	MusicPlayerSetTime
@@ -513,7 +505,7 @@
 */
 extern OSStatus
 MusicPlayerSetTime(		MusicPlayer 	inPlayer,
-						MusicTimeStamp 	inTime)									__OSX_AVAILABLE_STARTING(__MAC_10_0,__IPHONE_5_0);
+						MusicTimeStamp 	inTime)									API_AVAILABLE(macos(10.0), ios(5.0), watchos(2.0), tvos(9.0));
 
 /*!
 	@function	MusicPlayerGetTime
@@ -525,7 +517,7 @@
 */
 extern OSStatus
 MusicPlayerGetTime(		MusicPlayer 	inPlayer,
-						MusicTimeStamp	*outTime)								__OSX_AVAILABLE_STARTING(__MAC_10_0,__IPHONE_5_0);
+						MusicTimeStamp	*outTime)								API_AVAILABLE(macos(10.0), ios(5.0), watchos(2.0), tvos(9.0));
 
 /*!
 	@function	MusicPlayerGetHostTimeForBeats
@@ -543,7 +535,7 @@
 extern OSStatus
 MusicPlayerGetHostTimeForBeats(	MusicPlayer 	inPlayer,
 								MusicTimeStamp	inBeats,
-								UInt64 *		outHostTime)					__OSX_AVAILABLE_STARTING(__MAC_10_2,__IPHONE_5_0);
+								UInt64 *		outHostTime)					API_AVAILABLE(macos(10.2), ios(5.0), watchos(2.0), tvos(9.0));
 
 /*!
 	@function	MusicPlayerGetBeatsForHostTime
@@ -561,7 +553,7 @@
 extern OSStatus
 MusicPlayerGetBeatsForHostTime(	MusicPlayer 	inPlayer,
 								UInt64			inHostTime,
-								MusicTimeStamp *outBeats)						__OSX_AVAILABLE_STARTING(__MAC_10_2,__IPHONE_5_0);
+								MusicTimeStamp *outBeats)						API_AVAILABLE(macos(10.2), ios(5.0), watchos(2.0), tvos(9.0));
 
 /*!
 	@function	MusicPlayerPreroll
@@ -571,7 +563,7 @@
 	@param		inPlayer	the player
 */
 extern OSStatus
-MusicPlayerPreroll(		MusicPlayer 	inPlayer)								__OSX_AVAILABLE_STARTING(__MAC_10_0,__IPHONE_5_0);
+MusicPlayerPreroll(		MusicPlayer 	inPlayer)								API_AVAILABLE(macos(10.0), ios(5.0), watchos(2.0), tvos(9.0));
 
 /*!
 	@function	MusicPlayerStart
@@ -580,7 +572,7 @@
 	@param		inPlayer	the player
 */
 extern OSStatus
-MusicPlayerStart(		MusicPlayer 	inPlayer)								__OSX_AVAILABLE_STARTING(__MAC_10_0,__IPHONE_5_0);
+MusicPlayerStart(		MusicPlayer 	inPlayer)								API_AVAILABLE(macos(10.0), ios(5.0), watchos(2.0), tvos(9.0));
 
 /*!
 	@function	MusicPlayerStop
@@ -588,7 +580,7 @@
 	@param		inPlayer	the player
 */
 extern OSStatus
-MusicPlayerStop(		MusicPlayer 	inPlayer)								__OSX_AVAILABLE_STARTING(__MAC_10_0,__IPHONE_5_0);
+MusicPlayerStop(		MusicPlayer 	inPlayer)								API_AVAILABLE(macos(10.0), ios(5.0), watchos(2.0), tvos(9.0));
 
 // 
 /*!
@@ -603,7 +595,7 @@
 */
 extern OSStatus
 MusicPlayerIsPlaying(	MusicPlayer 	inPlayer,
-						Boolean *		outIsPlaying)							__OSX_AVAILABLE_STARTING(__MAC_10_2,__IPHONE_5_0);
+						Boolean *		outIsPlaying)							API_AVAILABLE(macos(10.2), ios(5.0), watchos(2.0), tvos(9.0));
 
 /*!
 	@function	MusicPlayerSetPlayRateScalar
@@ -614,7 +606,7 @@
 */
 extern OSStatus
 MusicPlayerSetPlayRateScalar(	MusicPlayer		inPlayer,
-								Float64			inScaleRate)					__OSX_AVAILABLE_STARTING(__MAC_10_3,__IPHONE_5_0);
+								Float64			inScaleRate)					API_AVAILABLE(macos(10.3), ios(5.0), watchos(2.0), tvos(9.0));
 
 /*!
 	@function	MusicPlayerGetPlayRateScalar
@@ -624,7 +616,7 @@
 */
 extern OSStatus
 MusicPlayerGetPlayRateScalar(	MusicPlayer		inPlayer,
-								Float64 *		outScaleRate)					__OSX_AVAILABLE_STARTING(__MAC_10_3,__IPHONE_5_0);
+								Float64 *		outScaleRate)					API_AVAILABLE(macos(10.3), ios(5.0), watchos(2.0), tvos(9.0));
 
 
 //=====================================================================================================================
@@ -649,7 +641,7 @@
 	@param		outSequence		the new sequence
 */
 extern OSStatus
-NewMusicSequence(	MusicSequence __nullable * __nonnull outSequence)			__OSX_AVAILABLE_STARTING(__MAC_10_0,__IPHONE_5_0);
+NewMusicSequence(	MusicSequence __nullable * __nonnull outSequence)			API_AVAILABLE(macos(10.0), ios(5.0), watchos(2.0), tvos(9.0));
 
 /*!
 	@function	DisposeMusicSequence
@@ -658,7 +650,7 @@
 	@param		inSequence		the sequence
 */
 extern OSStatus
-DisposeMusicSequence(		MusicSequence		inSequence)						__OSX_AVAILABLE_STARTING(__MAC_10_0,__IPHONE_5_0);
+DisposeMusicSequence(		MusicSequence		inSequence)						API_AVAILABLE(macos(10.0), ios(5.0), watchos(2.0), tvos(9.0));
 
 /*!
 	@function	MusicSequenceNewTrack
@@ -668,7 +660,7 @@
 */
 extern OSStatus
 MusicSequenceNewTrack(		MusicSequence 		inSequence,
-							MusicTrack __nullable * __nonnull outTrack)			__OSX_AVAILABLE_STARTING(__MAC_10_0,__IPHONE_5_0);
+							MusicTrack __nullable * __nonnull outTrack)			API_AVAILABLE(macos(10.0), ios(5.0), watchos(2.0), tvos(9.0));
 													
 /*!
 	@function	MusicSequenceDisposeTrack
@@ -678,7 +670,7 @@
 */
 extern OSStatus
 MusicSequenceDisposeTrack(	MusicSequence 		inSequence,
-							MusicTrack 			inTrack)						__OSX_AVAILABLE_STARTING(__MAC_10_0,__IPHONE_5_0);
+							MusicTrack 			inTrack)						API_AVAILABLE(macos(10.0), ios(5.0), watchos(2.0), tvos(9.0));
 
 /*!
 	@function	MusicSequenceGetTrackCount
@@ -689,7 +681,7 @@
 */
 extern OSStatus
 MusicSequenceGetTrackCount(	MusicSequence 		inSequence,
-							UInt32 				*outNumberOfTracks)				__OSX_AVAILABLE_STARTING(__MAC_10_0,__IPHONE_5_0);
+							UInt32 				*outNumberOfTracks)				API_AVAILABLE(macos(10.0), ios(5.0), watchos(2.0), tvos(9.0));
 										
 /*!
 	@function	MusicSequenceGetIndTrack
@@ -703,7 +695,7 @@
 extern OSStatus
 MusicSequenceGetIndTrack(	MusicSequence 						inSequence,
 							UInt32 								inTrackIndex,
-							MusicTrack __nullable * __nonnull	outTrack)		__OSX_AVAILABLE_STARTING(__MAC_10_0,__IPHONE_5_0);
+							MusicTrack __nullable * __nonnull	outTrack)		API_AVAILABLE(macos(10.0), ios(5.0), watchos(2.0), tvos(9.0));
 
 /*!
 	@function	MusicSequenceGetTrackIndex
@@ -717,7 +709,7 @@
 extern OSStatus
 MusicSequenceGetTrackIndex(	MusicSequence 		inSequence,
 							MusicTrack 			inTrack,
-							UInt32				*outTrackIndex)					__OSX_AVAILABLE_STARTING(__MAC_10_0,__IPHONE_5_0);
+							UInt32				*outTrackIndex)					API_AVAILABLE(macos(10.0), ios(5.0), watchos(2.0), tvos(9.0));
 
 /*!
 	@function	MusicSequenceGetTempoTrack
@@ -730,7 +722,7 @@
 */
 extern OSStatus
 MusicSequenceGetTempoTrack(	MusicSequence						inSequence,
-							MusicTrack __nullable * __nonnull	outTrack)		__OSX_AVAILABLE_STARTING(__MAC_10_1,__IPHONE_5_0);
+							MusicTrack __nullable * __nonnull	outTrack)		API_AVAILABLE(macos(10.1), ios(5.0), watchos(2.0), tvos(9.0));
 
 
 /*!
@@ -747,7 +739,7 @@
 */
 extern OSStatus
 MusicSequenceSetAUGraph(	MusicSequence 	   inSequence,
-							AUGraph __nullable inGraph)							__OSX_AVAILABLE_STARTING(__MAC_10_0,__IPHONE_5_0);
+							AUGraph __nullable inGraph)							API_AVAILABLE(macos(10.0), ios(5.0), watchos(2.0), tvos(9.0));
 
 
 /*!
@@ -766,7 +758,7 @@
 */
 extern OSStatus
 MusicSequenceGetAUGraph(	MusicSequence 					inSequence,
-							AUGraph __nullable * __nonnull	outGraph)			__OSX_AVAILABLE_STARTING(__MAC_10_0,__IPHONE_5_0);
+							AUGraph __nullable * __nonnull	outGraph)			API_AVAILABLE(macos(10.0), ios(5.0), watchos(2.0), tvos(9.0));
 
 /*!
 	@function	MusicSequenceSetMIDIEndpoint
@@ -779,7 +771,7 @@
 */
 extern OSStatus
 MusicSequenceSetMIDIEndpoint(	MusicSequence 	inSequence,
-								MIDIEndpointRef	inEndpoint)						__OSX_AVAILABLE_STARTING(__MAC_10_1,__IPHONE_5_0) __WATCHOS_PROHIBITED __TVOS_PROHIBITED;
+								MIDIEndpointRef	inEndpoint)						API_AVAILABLE(macos(10.1), ios(5.0)) API_PROHIBITED(watchos, tvos);
 	
 /*!
 	@function	MusicSequenceSetSequenceType
@@ -808,7 +800,7 @@
 */
 extern OSStatus
 MusicSequenceSetSequenceType(	MusicSequence		inSequence,
-							MusicSequenceType		inType)						__OSX_AVAILABLE_STARTING(__MAC_10_5,__IPHONE_5_0);
+							MusicSequenceType		inType)						API_AVAILABLE(macos(10.5), ios(5.0), watchos(2.0), tvos(9.0));
 
 /*!
 	@function	MusicSequenceGetSequenceType
@@ -819,7 +811,7 @@
 */
 extern OSStatus
 MusicSequenceGetSequenceType(	MusicSequence		inSequence,
-							MusicSequenceType * 	outType)					__OSX_AVAILABLE_STARTING(__MAC_10_5,__IPHONE_5_0);
+							MusicSequenceType * 	outType)					API_AVAILABLE(macos(10.5), ios(5.0), watchos(2.0), tvos(9.0));
 
 
 /*!
@@ -836,7 +828,7 @@
 MusicSequenceFileLoad (MusicSequence				inSequence,
 						CFURLRef					inFileRef,
 						MusicSequenceFileTypeID		inFileTypeHint, // can be zero in many cases
-						MusicSequenceLoadFlags		inFlags)					__OSX_AVAILABLE_STARTING(__MAC_10_5,__IPHONE_5_0);
+						MusicSequenceLoadFlags		inFlags)					API_AVAILABLE(macos(10.5), ios(5.0), watchos(2.0), tvos(9.0));
 
 /*!
 	@function	MusicSequenceFileLoadData
@@ -853,7 +845,7 @@
 MusicSequenceFileLoadData (MusicSequence			inSequence,
 						CFDataRef					inData,
 						MusicSequenceFileTypeID		inFileTypeHint, // can be zero in many cases
-						MusicSequenceLoadFlags		inFlags)					__OSX_AVAILABLE_STARTING(__MAC_10_5,__IPHONE_5_0);
+						MusicSequenceLoadFlags		inFlags)					API_AVAILABLE(macos(10.5), ios(5.0), watchos(2.0), tvos(9.0));
 
 /*!
 	@function	MusicSequenceSetSMPTEResolution
@@ -939,7 +931,7 @@
 						CFURLRef					inFileRef,
 						MusicSequenceFileTypeID		inFileType,
 						MusicSequenceFileFlags		inFlags,
-						SInt16						inResolution)				__OSX_AVAILABLE_STARTING(__MAC_10_5,__IPHONE_5_0);
+						SInt16						inResolution)				API_AVAILABLE(macos(10.5), ios(5.0), watchos(2.0), tvos(9.0));
 
 /*!
 	@function	MusicSequenceFileCreateData
@@ -958,7 +950,7 @@
 						MusicSequenceFileTypeID				inFileType,
 						MusicSequenceFileFlags				inFlags,
 						SInt16								inResolution,
-						CFDataRef __nullable * __nonnull	outData)			__OSX_AVAILABLE_STARTING(__MAC_10_5,__IPHONE_5_0);
+						CFDataRef __nullable * __nonnull	outData)			API_AVAILABLE(macos(10.5), ios(5.0), watchos(2.0), tvos(9.0));
 
 
 /*!
@@ -967,7 +959,7 @@
 	@param		inSequence		the sequence
 */
 extern OSStatus
-MusicSequenceReverse(		MusicSequence	inSequence)							__OSX_AVAILABLE_STARTING(__MAC_10_0,__IPHONE_5_0);
+MusicSequenceReverse(		MusicSequence	inSequence)							API_AVAILABLE(macos(10.0), ios(5.0), watchos(2.0), tvos(9.0));
 
 /*!
 	@function	MusicSequenceGetSecondsForBeats
@@ -980,7 +972,7 @@
 extern OSStatus
 MusicSequenceGetSecondsForBeats(	MusicSequence		inSequence,
 									MusicTimeStamp		inBeats,
-									Float64 *			outSeconds)				__OSX_AVAILABLE_STARTING(__MAC_10_2,__IPHONE_5_0);
+									Float64 *			outSeconds)				API_AVAILABLE(macos(10.2), ios(5.0), watchos(2.0), tvos(9.0));
 
 /*!
 	@function	MusicSequenceGetBeatsForSeconds
@@ -993,7 +985,7 @@
 extern OSStatus
 MusicSequenceGetBeatsForSeconds(	MusicSequence		inSequence,
 									Float64				inSeconds,
-									MusicTimeStamp *	outBeats)				__OSX_AVAILABLE_STARTING(__MAC_10_2,__IPHONE_5_0);
+									MusicTimeStamp *	outBeats)				API_AVAILABLE(macos(10.2), ios(5.0), watchos(2.0), tvos(9.0));
 
 /*!
 	@function	MusicSequenceSetUserCallback
@@ -1021,12 +1013,12 @@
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
@@ -1038,12 +1030,12 @@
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
@@ -1053,7 +1045,7 @@
 extern OSStatus
 MusicSequenceBarBeatTimeToBeats(MusicSequence				inSequence,
 								const CABarBeatTime *		inBarBeatTime,
-								MusicTimeStamp *			outBeats)			__OSX_AVAILABLE_STARTING(__MAC_10_5,__IPHONE_5_0);
+								MusicTimeStamp *			outBeats)			API_AVAILABLE(macos(10.5), ios(5.0), watchos(2.0), tvos(9.0));
 
 /*!
 	@function	MusicSequenceGetInfoDictionary
@@ -1070,7 +1062,7 @@
 CF_IMPLICIT_BRIDGING_ENABLED
 
 extern CFDictionaryRef
-MusicSequenceGetInfoDictionary(	MusicSequence				inSequence)			__OSX_AVAILABLE_STARTING(__MAC_10_5,__IPHONE_5_0);
+MusicSequenceGetInfoDictionary(	MusicSequence				inSequence)			API_AVAILABLE(macos(10.5), ios(5.0), watchos(2.0), tvos(9.0));
 
 CF_IMPLICIT_BRIDGING_DISABLED
 
@@ -1091,7 +1083,7 @@
 */
 extern OSStatus
 MusicTrackGetSequence(	MusicTrack 			inTrack,
-						MusicSequence __nullable * __nonnull outSequence)		__OSX_AVAILABLE_STARTING(__MAC_10_0,__IPHONE_5_0);
+						MusicSequence __nullable * __nonnull outSequence)		API_AVAILABLE(macos(10.0), ios(5.0), watchos(2.0), tvos(9.0));
 
 /*!
 	@function	MusicTrackSetDestNode
@@ -1103,7 +1095,7 @@
 */
 extern OSStatus
 MusicTrackSetDestNode(	MusicTrack 			inTrack,
-						AUNode				inNode)								__OSX_AVAILABLE_STARTING(__MAC_10_0,__IPHONE_5_0);
+						AUNode				inNode)								API_AVAILABLE(macos(10.0), ios(5.0), watchos(2.0), tvos(9.0));
 
 /*!
 	@function	MusicTrackSetDestMIDIEndpoint
@@ -1114,7 +1106,7 @@
 */
 extern OSStatus
 MusicTrackSetDestMIDIEndpoint(	MusicTrack			inTrack,
-								MIDIEndpointRef		inEndpoint)					__OSX_AVAILABLE_STARTING(__MAC_10_1,__IPHONE_5_0) __WATCHOS_PROHIBITED __TVOS_PROHIBITED;
+								MIDIEndpointRef		inEndpoint)					API_AVAILABLE(macos(10.1), ios(5.0)) API_PROHIBITED(watchos, tvos);
 	
 /*!
 	@function	MusicTrackGetDestNode
@@ -1126,7 +1118,7 @@
 */
 extern OSStatus
 MusicTrackGetDestNode(			MusicTrack 			inTrack,
-								AUNode *			outNode)					__OSX_AVAILABLE_STARTING(__MAC_10_1,__IPHONE_5_0);
+								AUNode *			outNode)					API_AVAILABLE(macos(10.1), ios(5.0), watchos(2.0), tvos(9.0));
 
 /*!
 	@function	MusicTrackGetDestMIDIEndpoint
@@ -1138,7 +1130,7 @@
 */
 extern OSStatus
 MusicTrackGetDestMIDIEndpoint(	MusicTrack			inTrack,
-								MIDIEndpointRef	*	outEndpoint)				__OSX_AVAILABLE_STARTING(__MAC_10_1,__IPHONE_5_0) __WATCHOS_PROHIBITED __TVOS_PROHIBITED;
+								MIDIEndpointRef	*	outEndpoint)				API_AVAILABLE(macos(10.1), ios(5.0)) API_PROHIBITED(watchos, tvos);
 	
 /*!
 	@function	MusicTrackSetProperty
@@ -1153,7 +1145,7 @@
 MusicTrackSetProperty(	MusicTrack 			inTrack,
 						UInt32 				inPropertyID,
 						void				*inData,
-						UInt32				inLength)							__OSX_AVAILABLE_STARTING(__MAC_10_0,__IPHONE_5_0);
+						UInt32				inLength)							API_AVAILABLE(macos(10.0), ios(5.0), watchos(2.0), tvos(9.0));
 
 /*!
 	@function	MusicTrackGetProperty
@@ -1172,7 +1164,7 @@
 MusicTrackGetProperty(	MusicTrack 			inTrack,
 						UInt32 				inPropertyID,
 						void				*outData,
-						UInt32				*ioLength)							__OSX_AVAILABLE_STARTING(__MAC_10_0,__IPHONE_5_0);
+						UInt32				*ioLength)							API_AVAILABLE(macos(10.0), ios(5.0), watchos(2.0), tvos(9.0));
 
 
 //~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
@@ -1195,7 +1187,7 @@
 MusicTrackMoveEvents(	MusicTrack 			inTrack,
 						MusicTimeStamp		inStartTime,
 						MusicTimeStamp		inEndTime,
-						MusicTimeStamp		inMoveTime)							__OSX_AVAILABLE_STARTING(__MAC_10_0,__IPHONE_5_0);
+						MusicTimeStamp		inMoveTime)							API_AVAILABLE(macos(10.0), ios(5.0), watchos(2.0), tvos(9.0));
 
 /*!
 	@function	MusicTrackClear
@@ -1208,7 +1200,7 @@
 extern OSStatus
 MusicTrackClear(		MusicTrack 			inTrack,
 						MusicTimeStamp		inStartTime,
-						MusicTimeStamp		inEndTime)							__OSX_AVAILABLE_STARTING(__MAC_10_0,__IPHONE_5_0);
+						MusicTimeStamp		inEndTime)							API_AVAILABLE(macos(10.0), ios(5.0), watchos(2.0), tvos(9.0));
 
 /*!
 	@function	MusicTrackCut
@@ -1224,7 +1216,7 @@
 extern OSStatus
 MusicTrackCut(			MusicTrack 			inTrack,
 						MusicTimeStamp		inStartTime,
-						MusicTimeStamp		inEndTime)							__OSX_AVAILABLE_STARTING(__MAC_10_0,__IPHONE_5_0);
+						MusicTimeStamp		inEndTime)							API_AVAILABLE(macos(10.0), ios(5.0), watchos(2.0), tvos(9.0));
 
 /*!
 	@function	MusicTrackCopyInsert
@@ -1246,7 +1238,7 @@
 						MusicTimeStamp		inSourceStartTime,
 						MusicTimeStamp		inSourceEndTime,
 						MusicTrack 			inDestTrack,
-						MusicTimeStamp		inDestInsertTime)					__OSX_AVAILABLE_STARTING(__MAC_10_0,__IPHONE_5_0);
+						MusicTimeStamp		inDestInsertTime)					API_AVAILABLE(macos(10.0), ios(5.0), watchos(2.0), tvos(9.0));
 
 /*!
 	@function	MusicTrackMerge
@@ -1267,7 +1259,7 @@
 						MusicTimeStamp		inSourceStartTime,
 						MusicTimeStamp		inSourceEndTime,
 						MusicTrack 			inDestTrack,
-						MusicTimeStamp		inDestInsertTime)					__OSX_AVAILABLE_STARTING(__MAC_10_0,__IPHONE_5_0);
+						MusicTimeStamp		inDestInsertTime)					API_AVAILABLE(macos(10.0), ios(5.0), watchos(2.0), tvos(9.0));
 
 
 //=====================================================================================================================
@@ -1292,7 +1284,7 @@
 extern OSStatus
 MusicTrackNewMIDINoteEvent(			MusicTrack 					inTrack,
 									MusicTimeStamp				inTimeStamp,
-									const MIDINoteMessage *		inMessage)		__OSX_AVAILABLE_STARTING(__MAC_10_0,__IPHONE_5_0);
+									const MIDINoteMessage *		inMessage)		API_AVAILABLE(macos(10.0), ios(5.0), watchos(2.0), tvos(9.0));
 
 /*!
 	@function	MusicTrackNewMIDIChannelEvent
@@ -1305,7 +1297,7 @@
 extern OSStatus
 MusicTrackNewMIDIChannelEvent(		MusicTrack 					inTrack,
 									MusicTimeStamp				inTimeStamp,
-									const MIDIChannelMessage *	inMessage)		__OSX_AVAILABLE_STARTING(__MAC_10_0,__IPHONE_5_0);
+									const MIDIChannelMessage *	inMessage)		API_AVAILABLE(macos(10.0), ios(5.0), watchos(2.0), tvos(9.0));
 
 /*!
 	@function	MusicTrackNewMIDIRawDataEvent
@@ -1318,7 +1310,7 @@
 extern OSStatus
 MusicTrackNewMIDIRawDataEvent(		MusicTrack 					inTrack,
 									MusicTimeStamp				inTimeStamp,
-									const MIDIRawData *			inRawData)		__OSX_AVAILABLE_STARTING(__MAC_10_0,__IPHONE_5_0);
+									const MIDIRawData *			inRawData)		API_AVAILABLE(macos(10.0), ios(5.0), watchos(2.0), tvos(9.0));
 
 /*!
 	@function	MusicTrackNewExtendedNoteEvent
@@ -1331,7 +1323,7 @@
 extern OSStatus
 MusicTrackNewExtendedNoteEvent(		MusicTrack 					inTrack,
 									MusicTimeStamp				inTimeStamp,
-									const ExtendedNoteOnEvent	*inInfo)		__OSX_AVAILABLE_STARTING(__MAC_10_0,__IPHONE_5_0);
+									const ExtendedNoteOnEvent	*inInfo)		API_AVAILABLE(macos(10.0), ios(5.0), watchos(2.0), tvos(9.0));
 										
 /*!
 	@function	MusicTrackNewParameterEvent
@@ -1344,7 +1336,7 @@
 extern OSStatus
 MusicTrackNewParameterEvent(		MusicTrack 					inTrack,
 									MusicTimeStamp				inTimeStamp,
-									const ParameterEvent *		inInfo)			__OSX_AVAILABLE_STARTING(__MAC_10_2,__IPHONE_5_0);
+									const ParameterEvent *		inInfo)			API_AVAILABLE(macos(10.2), ios(5.0), watchos(2.0), tvos(9.0));
 										
 /*!
 	@function	MusicTrackNewExtendedTempoEvent
@@ -1357,7 +1349,7 @@
 extern OSStatus
 MusicTrackNewExtendedTempoEvent(	MusicTrack 					inTrack,
 									MusicTimeStamp				inTimeStamp,
-									Float64						inBPM)			__OSX_AVAILABLE_STARTING(__MAC_10_0,__IPHONE_5_0);
+									Float64						inBPM)			API_AVAILABLE(macos(10.0), ios(5.0), watchos(2.0), tvos(9.0));
 										
 /*!
 	@function	MusicTrackNewMetaEvent
@@ -1370,7 +1362,7 @@
 extern OSStatus
 MusicTrackNewMetaEvent(				MusicTrack 					inTrack,
 									MusicTimeStamp				inTimeStamp,
-									const MIDIMetaEvent *		inMetaEvent)	__OSX_AVAILABLE_STARTING(__MAC_10_0,__IPHONE_5_0);
+									const MIDIMetaEvent *		inMetaEvent)	API_AVAILABLE(macos(10.0), ios(5.0), watchos(2.0), tvos(9.0));
 										
 /*!
 	@function	MusicEventUserData
@@ -1383,7 +1375,7 @@
 extern OSStatus
 MusicTrackNewUserEvent(				MusicTrack 					inTrack,
 									MusicTimeStamp				inTimeStamp,
-									const MusicEventUserData *	inUserData)		__OSX_AVAILABLE_STARTING(__MAC_10_0,__IPHONE_5_0);
+									const MusicEventUserData *	inUserData)		API_AVAILABLE(macos(10.0), ios(5.0), watchos(2.0), tvos(9.0));
 
 /*!
 	@function	MusicTrackNewAUPresetEvent
@@ -1396,7 +1388,7 @@
 extern OSStatus
 MusicTrackNewAUPresetEvent(			MusicTrack 					inTrack,
 									MusicTimeStamp			 	inTimeStamp,
-									const AUPresetEvent *		inPresetEvent)	__OSX_AVAILABLE_STARTING(__MAC_10_3,__IPHONE_5_0);
+									const AUPresetEvent *		inPresetEvent)	API_AVAILABLE(macos(10.3), ios(5.0), watchos(2.0), tvos(9.0));
 
 
 
@@ -1431,7 +1423,7 @@
 */
 extern OSStatus
 NewMusicEventIterator(		MusicTrack 									inTrack,
-							MusicEventIterator __nullable * __nonnull	outIterator)	__OSX_AVAILABLE_STARTING(__MAC_10_0,__IPHONE_5_0);
+							MusicEventIterator __nullable * __nonnull	outIterator)	API_AVAILABLE(macos(10.0), ios(5.0), watchos(2.0), tvos(9.0));
 													
 /*!
 	@function	DisposeMusicEventIterator
@@ -1439,7 +1431,7 @@
 	@param		inIterator		the iterator
 */
 extern OSStatus
-DisposeMusicEventIterator(			MusicEventIterator	inIterator)				__OSX_AVAILABLE_STARTING(__MAC_10_0,__IPHONE_5_0);
+DisposeMusicEventIterator(			MusicEventIterator	inIterator)				API_AVAILABLE(macos(10.0), ios(5.0), watchos(2.0), tvos(9.0));
 
 /*!
 	@function	MusicEventIteratorSeek
@@ -1455,7 +1447,7 @@
 */
 extern OSStatus
 MusicEventIteratorSeek(				MusicEventIterator 	inIterator,
-									MusicTimeStamp 		inTimeStamp)			__OSX_AVAILABLE_STARTING(__MAC_10_0,__IPHONE_5_0);
+									MusicTimeStamp 		inTimeStamp)			API_AVAILABLE(macos(10.0), ios(5.0), watchos(2.0), tvos(9.0));
 
 /*!
 	@function	MusicEventIteratorNextEvent
@@ -1468,7 +1460,7 @@
 	@param		inIterator		the iterator
 */
 extern OSStatus
-MusicEventIteratorNextEvent(		MusicEventIterator 	inIterator)				__OSX_AVAILABLE_STARTING(__MAC_10_0,__IPHONE_5_0);
+MusicEventIteratorNextEvent(		MusicEventIterator 	inIterator)				API_AVAILABLE(macos(10.0), ios(5.0), watchos(2.0), tvos(9.0));
 
 /*!
 	@function	MusicEventIteratorPreviousEvent
@@ -1480,7 +1472,7 @@
 	@param		inIterator		the iterator
 */
 extern OSStatus
-MusicEventIteratorPreviousEvent(	MusicEventIterator 	inIterator)				__OSX_AVAILABLE_STARTING(__MAC_10_0,__IPHONE_5_0);
+MusicEventIteratorPreviousEvent(	MusicEventIterator 	inIterator)				API_AVAILABLE(macos(10.0), ios(5.0), watchos(2.0), tvos(9.0));
 
 /*!
 	@function	MusicEventIteratorGetEventInfo
@@ -1502,7 +1494,7 @@
 									MusicTimeStamp *		outTimeStamp,
 									MusicEventType *		outEventType,
 									const void * __nullable * __nonnull outEventData,
-									UInt32 *				outEventDataSize)	__OSX_AVAILABLE_STARTING(__MAC_10_0,__IPHONE_5_0);
+									UInt32 *				outEventDataSize)	API_AVAILABLE(macos(10.0), ios(5.0), watchos(2.0), tvos(9.0));
 	
 /*!
 	@function	MusicEventIteratorSetEventInfo
@@ -1518,7 +1510,7 @@
 extern OSStatus
 MusicEventIteratorSetEventInfo(		MusicEventIterator 		inIterator,
 									MusicEventType			inEventType,
-									const void *			inEventData)		__OSX_AVAILABLE_STARTING(__MAC_10_2,__IPHONE_5_0);
+									const void *			inEventData)		API_AVAILABLE(macos(10.2), ios(5.0), watchos(2.0), tvos(9.0));
 
 /*!
 	@function	MusicEventIteratorSetEventTime
@@ -1532,7 +1524,7 @@
 */
 extern OSStatus
 MusicEventIteratorSetEventTime(		MusicEventIterator 		inIterator,
-									MusicTimeStamp			inTimeStamp)		__OSX_AVAILABLE_STARTING(__MAC_10_0,__IPHONE_5_0);
+									MusicTimeStamp			inTimeStamp)		API_AVAILABLE(macos(10.0), ios(5.0), watchos(2.0), tvos(9.0));
 
 /*!
 	@function	MusicEventIteratorDeleteEvent
@@ -1542,7 +1534,7 @@
 	@param		inIterator		the iterator
 */
 extern OSStatus
-MusicEventIteratorDeleteEvent(		MusicEventIterator	 	inIterator)			__OSX_AVAILABLE_STARTING(__MAC_10_0,__IPHONE_5_0);
+MusicEventIteratorDeleteEvent(		MusicEventIterator	 	inIterator)			API_AVAILABLE(macos(10.0), ios(5.0), watchos(2.0), tvos(9.0));
 
 /*!
 	@function	MusicEventIteratorHasPreviousEvent
@@ -1563,7 +1555,7 @@
 */
 extern OSStatus
 MusicEventIteratorHasPreviousEvent(	MusicEventIterator 	inIterator,
-									Boolean	*			outHasPrevEvent)		__OSX_AVAILABLE_STARTING(__MAC_10_0,__IPHONE_5_0);
+									Boolean	*			outHasPrevEvent)		API_AVAILABLE(macos(10.0), ios(5.0), watchos(2.0), tvos(9.0));
 
 /*!
 	@function	MusicEventIteratorHasNextEvent
@@ -1584,7 +1576,7 @@
 */
 extern OSStatus
 MusicEventIteratorHasNextEvent(		MusicEventIterator	inIterator,
-									Boolean	*			outHasNextEvent)		__OSX_AVAILABLE_STARTING(__MAC_10_0,__IPHONE_5_0);
+									Boolean	*			outHasNextEvent)		API_AVAILABLE(macos(10.0), ios(5.0), watchos(2.0), tvos(9.0));
 
 /*!
 	@function	MusicEventIteratorHasCurrentEvent
@@ -1594,7 +1586,7 @@
 */
 extern OSStatus
 MusicEventIteratorHasCurrentEvent(	MusicEventIterator	inIterator,
-									Boolean	*			outHasCurEvent)			__OSX_AVAILABLE_STARTING(__MAC_10_2,__IPHONE_5_0);
+									Boolean	*			outHasCurEvent)			API_AVAILABLE(macos(10.2), ios(5.0), watchos(2.0), tvos(9.0));
 
 
 
@@ -1608,7 +1600,7 @@
 #if !TARGET_RT_64_BIT
 extern OSStatus
 MusicSequenceLoadSMFData(	MusicSequence	inSequence,
-							CFDataRef		inData)					__OSX_AVAILABLE_BUT_DEPRECATED(__MAC_10_2,__MAC_10_5, __IPHONE_NA, __IPHONE_NA);
+							CFDataRef		inData)					API_DEPRECATED("no longer supported", macos(10.2, 10.5)) API_UNAVAILABLE(ios, watchos, tvos);
 #endif // !TARGET_RT_64_BIT
 
 
@@ -1620,30 +1612,30 @@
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
 
 #if !TARGET_OS_IPHONE
 enum {
@@ -1661,7 +1653,7 @@
 MusicTrackNewExtendedControlEvent(	MusicTrack 					inTrack,
 									MusicTimeStamp				inTimeStamp,
 									const ExtendedControlEvent	*inInfo)		
-																	__OSX_AVAILABLE_BUT_DEPRECATED(__MAC_10_0,__MAC_10_7, __IPHONE_NA, __IPHONE_NA);
+																	API_DEPRECATED("no longer supported", macos(10.0, 10.7)) API_UNAVAILABLE(ios, watchos, tvos);
 #endif
 
 #if defined(__cplusplus)

```