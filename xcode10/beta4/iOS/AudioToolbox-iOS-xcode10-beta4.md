#AudioToolbox.framework
https://github.com/xamarin/xamarin-macios/pull/4559

``` diff
diff -ruN /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AUAudioUnit.h /Applications/Xcode10-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AUAudioUnit.h
--- /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AUAudioUnit.h	2018-06-29 18:41:40.000000000 +0200
+++ /Applications/Xcode10-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AUAudioUnit.h	2018-07-12 11:48:30.000000000 +0200
@@ -856,7 +856,7 @@
 		A MIDICIProfileState object containing all the supported MIDI-CI profiles for this channel
 		on this cable.
 */
-- (MIDICIProfileState *)profileStateForCable:(uint8_t)cable channel:(MIDIChannelNumber)channel API_AVAILABLE(macos(10.14), ios(12.0)) API_PROHIBITED(watchos, tvos);
+- (MIDICIProfileState *)profileStateForCable:(uint8_t)cable channel:(MIDIChannelNumber)channel API_AVAILABLE(macos(10.14), ios(12.0)) __WATCHOS_PROHIBITED __TVOS_PROHIBITED;
 
 /*!	@method		enableProfile:profile:cable:onChannel:error
 	@brief		Enable a MIDI-CI Profile on the specified cable/channel.
@@ -875,7 +875,7 @@
 - (BOOL)enableProfile:(MIDICIProfile *)profile
                 cable:(uint8_t)cable
             onChannel:(MIDIChannelNumber)channel
-                error:(NSError **)outError API_AVAILABLE(macos(10.14), ios(12.0)) API_PROHIBITED(watchos, tvos);
+                error:(NSError **)outError API_AVAILABLE(macos(10.14), ios(12.0)) __WATCHOS_PROHIBITED __TVOS_PROHIBITED;
 
 /*!	@method		disableProfile:profile:cable:onChannel:error
 	@brief		Disable a MIDI-CI Profile on the specified cable/channel.
@@ -894,7 +894,7 @@
 - (BOOL)disableProfile:(MIDICIProfile *)profile
                  cable:(uint8_t)cable
              onChannel:(MIDIChannelNumber)channel
-                 error:(NSError **)outError API_AVAILABLE(macos(10.14), ios(12.0)) API_PROHIBITED(watchos, tvos);
+                 error:(NSError **)outError API_AVAILABLE(macos(10.14), ios(12.0)) __WATCHOS_PROHIBITED __TVOS_PROHIBITED;
 
 /*!	@property	profileChangedBlock
 	@brief		A block called when a device notifies that a MIDI-CI profile has been enabled or 
@@ -904,7 +904,7 @@
 		this block and the audio unit is expected to call it every time the state of a MIDI-CI 
 		profile has changed.
 */
-@property (nonatomic, nullable) AUMIDICIProfileChangedBlock profileChangedBlock API_AVAILABLE(macos(10.14), ios(12.0)) API_PROHIBITED(watchos, tvos);
+@property (nonatomic, nullable) AUMIDICIProfileChangedBlock profileChangedBlock API_AVAILABLE(macos(10.14), ios(12.0)) __WATCHOS_PROHIBITED __TVOS_PROHIBITED;
 
 @end
 
diff -ruN /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AUGraph.h /Applications/Xcode10-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AUGraph.h
--- /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AUGraph.h	2018-06-29 16:31:10.000000000 +0200
+++ /Applications/Xcode10-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AUGraph.h	2018-07-12 06:46:37.000000000 +0200
@@ -44,6 +44,8 @@
 {
 #endif
 
+#define AUGRAPH_DEPRECATED(macos_intro) API_DEPRECATED("AUGraph is deprecated in favor of AVAudioEngine", macos(macos_intro, API_TO_BE_DEPRECATED), ios(2.0, API_TO_BE_DEPRECATED), watchos(2.0, API_TO_BE_DEPRECATED), tvos(9.0, API_TO_BE_DEPRECATED))
+
 /*!
 	@typedef	AUGraph
 	@abstract	A reference to an AUGraph object.
@@ -96,7 +98,7 @@
     @param		outGraph		the new AUGraph object
 */
 extern OSStatus
-NewAUGraph(			AUGraph	__nullable * __nonnull outGraph)		API_AVAILABLE(macos(10.0), ios(2.0), watchos(2.0), tvos(9.0));
+NewAUGraph(			AUGraph	__nullable * __nonnull outGraph)		AUGRAPH_DEPRECATED(10.0);
 
 /*!
     @function	DisposeAUGraph
@@ -105,7 +107,7 @@
     @param		inGraph		the AUGraph object to be disposed
 */
 extern OSStatus
-DisposeAUGraph(		AUGraph			inGraph)						API_AVAILABLE(macos(10.0), ios(2.0), watchos(2.0), tvos(9.0));
+DisposeAUGraph(		AUGraph			inGraph)						AUGRAPH_DEPRECATED(10.0);
 
 
 #pragma mark -
@@ -126,7 +128,7 @@
 extern OSStatus
 AUGraphAddNode(		AUGraph								inGraph,
 					const AudioComponentDescription	*	inDescription,
-					AUNode *	  						outNode)	API_AVAILABLE(macos(10.5), ios(2.0), watchos(2.0), tvos(9.0));
+					AUNode *	  						outNode)	AUGRAPH_DEPRECATED(10.5);
 
 /*!
     @function	AUGraphRemoveNode
@@ -138,7 +140,7 @@
 */
 extern OSStatus
 AUGraphRemoveNode(  AUGraph			inGraph,
-					AUNode			inNode)							API_AVAILABLE(macos(10.0), ios(2.0), watchos(2.0), tvos(9.0));
+					AUNode			inNode)							AUGRAPH_DEPRECATED(10.0);
 
 /*!
     @function	AUGraphGetNodeCount
@@ -149,7 +151,7 @@
 */
 extern OSStatus
 AUGraphGetNodeCount(AUGraph			inGraph,
-					UInt32 			*outNumberOfNodes)				API_AVAILABLE(macos(10.0), ios(2.0), watchos(2.0), tvos(9.0));
+					UInt32 			*outNumberOfNodes)				AUGRAPH_DEPRECATED(10.0);
 
 /*!
     @function	AUGraphGetIndNode
@@ -163,7 +165,7 @@
 extern OSStatus
 AUGraphGetIndNode(  AUGraph			inGraph,
 					UInt32 			inIndex,
-					AUNode			*outNode)						API_AVAILABLE(macos(10.0), ios(2.0), watchos(2.0), tvos(9.0));
+					AUNode			*outNode)						AUGRAPH_DEPRECATED(10.0);
 
 /*!
     @function	AUGraphNodeInfo
@@ -179,7 +181,7 @@
 AUGraphNodeInfo(	AUGraph									inGraph,
 					AUNode									inNode,
 					AudioComponentDescription * __nullable	outDescription,
-					AudioUnit __nullable * __nullable		outAudioUnit)		API_AVAILABLE(macos(10.5), ios(2.0), watchos(2.0), tvos(9.0));
+					AudioUnit __nullable * __nullable		outAudioUnit)		AUGRAPH_DEPRECATED(10.5);
 			
 
 #if !TARGET_OS_IPHONE
@@ -202,7 +204,7 @@
 */
 extern OSStatus
 AUGraphNewNodeSubGraph( AUGraph				inGraph,
-						AUNode				*outNode)			API_AVAILABLE(macos(10.2)) API_UNAVAILABLE(ios, watchos, tvos);
+						AUNode				*outNode)			API_DEPRECATED("no longer supported", macos(10.2, API_TO_BE_DEPRECATED)) API_UNAVAILABLE(ios, watchos, tvos);
 
 /*!
     @function	AUGraphGetNodeInfoSubGraph
@@ -215,7 +217,7 @@
 extern OSStatus
 AUGraphGetNodeInfoSubGraph(	const AUGraph		inGraph,
 							AUNode				inNode,
-							AUGraph	__nullable * __nonnull outSubGraph)	API_AVAILABLE(macos(10.2)) API_UNAVAILABLE(ios, watchos, tvos);
+							AUGraph	__nullable * __nonnull outSubGraph)	API_DEPRECATED("no longer supported", macos(10.2, API_TO_BE_DEPRECATED)) API_UNAVAILABLE(ios, watchos, tvos);
 								
 /*!
     @function	AUGraphIsNodeSubGraph
@@ -228,7 +230,7 @@
 extern OSStatus
 AUGraphIsNodeSubGraph(		const AUGraph		inGraph,
 							AUNode				inNode,
-							Boolean *			outFlag)		API_AVAILABLE(macos(10.2)) API_UNAVAILABLE(ios, watchos, tvos);
+							Boolean *			outFlag)		API_DEPRECATED("no longer supported", macos(10.2, API_TO_BE_DEPRECATED)) API_UNAVAILABLE(ios, watchos, tvos);
 
 #endif // !TARGET_OS_IPHONE
 
@@ -330,7 +332,7 @@
 							AUNode			inSourceNode,
 							UInt32			inSourceOutputNumber,
 							AUNode			inDestNode,
-							UInt32			inDestInputNumber)		API_AVAILABLE(macos(10.0), ios(2.0), watchos(2.0), tvos(9.0));
+							UInt32			inDestInputNumber)		AUGRAPH_DEPRECATED(10.0);
 
 /*! 
 	@function	AUGraphSetNodeInputCallback
@@ -345,7 +347,7 @@
 							AUNode							inDestNode,
 							UInt32							inDestInputNumber,
 							const AURenderCallbackStruct *	inInputCallback) 
-																	API_AVAILABLE(macos(10.5), ios(2.0), watchos(2.0), tvos(9.0));
+																	AUGRAPH_DEPRECATED(10.5);
 
 /*! 
 	@function	AUGraphDisconnectNodeInput
@@ -359,7 +361,7 @@
 extern OSStatus
 AUGraphDisconnectNodeInput(	AUGraph			inGraph,
 							AUNode			inDestNode,
-							UInt32			inDestInputNumber)		API_AVAILABLE(macos(10.0), ios(2.0), watchos(2.0), tvos(9.0));
+							UInt32			inDestInputNumber)		AUGRAPH_DEPRECATED(10.0);
 
 /*! 
 	@function	AUGraphClearConnections
@@ -368,7 +370,7 @@
 	@param		inGraph
 */
 extern OSStatus
-AUGraphClearConnections(	AUGraph			inGraph)				API_AVAILABLE(macos(10.0), ios(2.0), watchos(2.0), tvos(9.0));
+AUGraphClearConnections(	AUGraph			inGraph)				AUGRAPH_DEPRECATED(10.0);
 
 /*! 
 	@function	AUGraphGetNumberOfInteractions
@@ -379,7 +381,7 @@
 */
 extern OSStatus
 AUGraphGetNumberOfInteractions(	AUGraph				inGraph,
-								UInt32 *			outNumInteractions)	API_AVAILABLE(macos(10.5), ios(2.0), watchos(2.0), tvos(9.0));
+								UInt32 *			outNumInteractions)	AUGRAPH_DEPRECATED(10.5);
 
 /*! 
 	@function	AUGraphGetInteractionInfo
@@ -397,7 +399,7 @@
 extern OSStatus
 AUGraphGetInteractionInfo(	AUGraph					inGraph,
 							UInt32					inInteractionIndex,
-							AUNodeInteraction *		outInteraction)		API_AVAILABLE(macos(10.5), ios(2.0), watchos(2.0), tvos(9.0));
+							AUNodeInteraction *		outInteraction)		AUGRAPH_DEPRECATED(10.5);
 
 /*! 
 	@function	AUGraphCountNodeInteractions
@@ -410,7 +412,7 @@
 extern OSStatus
 AUGraphCountNodeInteractions(	AUGraph				inGraph,
 								AUNode				inNode,
-								UInt32 *			outNumInteractions)	API_AVAILABLE(macos(10.5), ios(2.0), watchos(2.0), tvos(9.0));
+								UInt32 *			outNumInteractions)	AUGRAPH_DEPRECATED(10.5);
 
 /*! 
 	@function	AUGraphGetNodeInteractions
@@ -427,7 +429,7 @@
 AUGraphGetNodeInteractions(	AUGraph					inGraph,
 							AUNode					inNode,
 							UInt32 *				ioNumInteractions,
-							AUNodeInteraction *		outInteractions)	API_AVAILABLE(macos(10.5), ios(2.0), watchos(2.0), tvos(9.0));
+							AUNodeInteraction *		outInteractions)	AUGRAPH_DEPRECATED(10.5);
 
 
 
@@ -478,7 +480,7 @@
 */
 extern OSStatus
 AUGraphUpdate(		AUGraph					inGraph,
-					Boolean	 * __nullable	outIsUpdated)			API_AVAILABLE(macos(10.0), ios(2.0), watchos(2.0), tvos(9.0));
+					Boolean	 * __nullable	outIsUpdated)			AUGRAPH_DEPRECATED(10.0);
 
 #pragma mark -
 #pragma mark State Management
@@ -492,7 +494,7 @@
 	@param		inGraph
 */
 extern OSStatus
-AUGraphOpen(			AUGraph		inGraph)						API_AVAILABLE(macos(10.0), ios(2.0), watchos(2.0), tvos(9.0));
+AUGraphOpen(			AUGraph		inGraph)						AUGRAPH_DEPRECATED(10.0);
 
 /*!
 	@function	AUGraphClose
@@ -501,7 +503,7 @@
 	@param		inGraph
 */
 extern OSStatus
-AUGraphClose(			AUGraph		inGraph)						API_AVAILABLE(macos(10.0), ios(2.0), watchos(2.0), tvos(9.0));
+AUGraphClose(			AUGraph		inGraph)						AUGRAPH_DEPRECATED(10.0);
 
 /*!
 	@function	AUGraphInitialize
@@ -515,7 +517,7 @@
 	@param		inGraph
 */
 extern OSStatus
-AUGraphInitialize(		AUGraph		inGraph)						API_AVAILABLE(macos(10.0), ios(2.0), watchos(2.0), tvos(9.0));
+AUGraphInitialize(		AUGraph		inGraph)						AUGRAPH_DEPRECATED(10.0);
 
 /*!
 	@function	AUGraphUninitialize
@@ -524,7 +526,7 @@
 	@param		inGraph
 */
 extern OSStatus
-AUGraphUninitialize(	AUGraph		inGraph)						API_AVAILABLE(macos(10.0), ios(2.0), watchos(2.0), tvos(9.0));
+AUGraphUninitialize(	AUGraph		inGraph)						AUGRAPH_DEPRECATED(10.0);
 
 /*!
 	@function	AUGraphStart
@@ -535,7 +537,7 @@
 	@param		inGraph
 */
 extern OSStatus
-AUGraphStart(			AUGraph		inGraph)						API_AVAILABLE(macos(10.0), ios(2.0), watchos(2.0), tvos(9.0));
+AUGraphStart(			AUGraph		inGraph)						AUGRAPH_DEPRECATED(10.0);
 
 /*!
 	@function	AUGraphStop
@@ -543,7 +545,7 @@
 	@discussion Stop() is called on the "head" node(s) of the AUGraph	(rendering is stopped)
 */
 extern OSStatus
-AUGraphStop(			AUGraph		inGraph)						API_AVAILABLE(macos(10.0), ios(2.0), watchos(2.0), tvos(9.0));
+AUGraphStop(			AUGraph		inGraph)						AUGRAPH_DEPRECATED(10.0);
 
 
 /*!
@@ -552,7 +554,7 @@
 */
 extern OSStatus
 AUGraphIsOpen(			AUGraph		inGraph,
-						Boolean		*outIsOpen)						API_AVAILABLE(macos(10.0), ios(2.0), watchos(2.0), tvos(9.0));
+						Boolean		*outIsOpen)						AUGRAPH_DEPRECATED(10.0);
 							
 /*!
 	@function	AUGraphIsInitialized
@@ -560,7 +562,7 @@
 */
 extern OSStatus
 AUGraphIsInitialized(	AUGraph		inGraph,
-						Boolean		*outIsInitialized)				API_AVAILABLE(macos(10.0), ios(2.0), watchos(2.0), tvos(9.0));
+						Boolean		*outIsInitialized)				AUGRAPH_DEPRECATED(10.0);
 							
 /*!
 	@function	AUGraphIsRunning
@@ -568,7 +570,7 @@
 */
 extern OSStatus
 AUGraphIsRunning(		AUGraph		inGraph,
-						Boolean		*outIsRunning)					API_AVAILABLE(macos(10.0), ios(2.0), watchos(2.0), tvos(9.0));
+						Boolean		*outIsRunning)					AUGRAPH_DEPRECATED(10.0);
 						
 #pragma mark -
 #pragma mark Utilities
@@ -583,7 +585,7 @@
 */
 extern OSStatus
 AUGraphGetCPULoad(		AUGraph		inGraph,
-						Float32		*outAverageCPULoad)				API_AVAILABLE(macos(10.1), ios(2.0), watchos(2.0), tvos(9.0));
+						Float32		*outAverageCPULoad)				AUGRAPH_DEPRECATED(10.1);
 
 /*!
 	@function	AUGraphGetMaxCPULoad
@@ -593,7 +595,7 @@
 */
 extern OSStatus
 AUGraphGetMaxCPULoad(	AUGraph		inGraph,
-						Float32		*outMaxLoad)					API_AVAILABLE(macos(10.3), ios(2.0), watchos(2.0), tvos(9.0));
+						Float32		*outMaxLoad)					AUGRAPH_DEPRECATED(10.3);
 
 /*!
 	@function	AUGraphAddRenderNotify
@@ -605,7 +607,7 @@
 extern OSStatus
 AUGraphAddRenderNotify(			AUGraph					inGraph,
 								AURenderCallback 		inCallback,
-								void * __nullable		inRefCon)		API_AVAILABLE(macos(10.2), ios(2.0), watchos(2.0), tvos(9.0));
+								void * __nullable		inRefCon)		AUGRAPH_DEPRECATED(10.2);
 
 /*!
 	@function	AUGraphRemoveRenderNotify
@@ -616,7 +618,7 @@
 extern OSStatus
 AUGraphRemoveRenderNotify(		AUGraph					inGraph,
 								AURenderCallback 		inCallback,
-								void * __nullable		inRefCon)		API_AVAILABLE(macos(10.2), ios(2.0), watchos(2.0), tvos(9.0));
+								void * __nullable		inRefCon)		AUGRAPH_DEPRECATED(10.2);
 	
 #pragma mark -
 #pragma mark Deprecated
diff -ruN /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AudioFile.h /Applications/Xcode10-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AudioFile.h
--- /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AudioFile.h	2018-06-29 16:31:10.000000000 +0200
+++ /Applications/Xcode10-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AudioFile.h	2018-07-12 06:46:37.000000000 +0200
@@ -810,7 +810,7 @@
                         AudioStreamPacketDescription * __nullable outPacketDescriptions,
                         SInt64							inStartingPacket, 
                         UInt32 * 						ioNumPackets,
-                        void * __nullable				outBuffer)			API_DEPRECATED("no longer supported", macos(10.2, 10.10), ios(2.0, 8.0)) API_PROHIBITED(watchos, tvos);
+                        void * __nullable				outBuffer)			API_DEPRECATED("no longer supported", macos(10.2, 10.10), ios(2.0, 8.0)) __WATCHOS_PROHIBITED __TVOS_PROHIBITED;
 
 
 /*!
diff -ruN /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AudioSession.h /Applications/Xcode10-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AudioSession.h
--- /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AudioSession.h	2018-06-29 16:31:10.000000000 +0200
+++ /Applications/Xcode10-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AudioSession.h	2018-07-12 11:49:05.000000000 +0200
@@ -220,22 +220,22 @@
     
 	// CFString version of kAudioSession_AudioRouteChangeKey_Reason.  This is more convenient to use than the raw string version.
 	// Available in iOS 5.0 or greater          
-	extern const CFStringRef kAudioSession_RouteChangeKey_Reason                API_DEPRECATED("no longer supported", ios(5.0, 7.0)) API_UNAVAILABLE(macos) API_PROHIBITED(watchos, tvos);
+	extern const CFStringRef kAudioSession_RouteChangeKey_Reason                API_DEPRECATED("no longer supported", ios(5.0, 7.0)) API_UNAVAILABLE(macos) __WATCHOS_PROHIBITED __TVOS_PROHIBITED;
 	
 	// CFDictionary keys for kAudioSessionProperty_AudioRouteChange
 	// Available in iOS 5.0 or greater      
-	extern const CFStringRef   kAudioSession_AudioRouteChangeKey_PreviousRouteDescription  API_DEPRECATED("no longer supported", ios(5.0, 7.0)) API_UNAVAILABLE(macos) API_PROHIBITED(watchos, tvos);
-	extern const CFStringRef   kAudioSession_AudioRouteChangeKey_CurrentRouteDescription   API_DEPRECATED("no longer supported", ios(5.0, 7.0)) API_UNAVAILABLE(macos) API_PROHIBITED(watchos, tvos);
+	extern const CFStringRef   kAudioSession_AudioRouteChangeKey_PreviousRouteDescription  API_DEPRECATED("no longer supported", ios(5.0, 7.0)) API_UNAVAILABLE(macos) __WATCHOS_PROHIBITED __TVOS_PROHIBITED;
+	extern const CFStringRef   kAudioSession_AudioRouteChangeKey_CurrentRouteDescription   API_DEPRECATED("no longer supported", ios(5.0, 7.0)) API_UNAVAILABLE(macos) __WATCHOS_PROHIBITED __TVOS_PROHIBITED;
 	
 	// CFDictionary keys for kAudioSessionProperty_AudioRouteDescription    
 	// Available in iOS 5.0 or greater    
-	extern const CFStringRef   kAudioSession_AudioRouteKey_Inputs   API_DEPRECATED("no longer supported", ios(5.0, 7.0)) API_UNAVAILABLE(macos) API_PROHIBITED(watchos, tvos);
-	extern const CFStringRef   kAudioSession_AudioRouteKey_Outputs  API_DEPRECATED("no longer supported", ios(5.0, 7.0)) API_UNAVAILABLE(macos) API_PROHIBITED(watchos, tvos);
+	extern const CFStringRef   kAudioSession_AudioRouteKey_Inputs   API_DEPRECATED("no longer supported", ios(5.0, 7.0)) API_UNAVAILABLE(macos) __WATCHOS_PROHIBITED __TVOS_PROHIBITED;
+	extern const CFStringRef   kAudioSession_AudioRouteKey_Outputs  API_DEPRECATED("no longer supported", ios(5.0, 7.0)) API_UNAVAILABLE(macos) __WATCHOS_PROHIBITED __TVOS_PROHIBITED;
 	
 	// key(s) for the CFDictionary associated with each entry of the CFArrays returned by kAudioSession_AudioRouteKey_Inputs
 	// and kAudioSession_AudioRouteKey_Outputs.  
 	// Available in iOS 5.0 or greater        
-	extern const CFStringRef   kAudioSession_AudioRouteKey_Type     API_DEPRECATED("no longer supported", ios(5.0, 7.0)) API_UNAVAILABLE(macos) API_PROHIBITED(watchos, tvos);
+	extern const CFStringRef   kAudioSession_AudioRouteKey_Type     API_DEPRECATED("no longer supported", ios(5.0, 7.0)) API_UNAVAILABLE(macos) __WATCHOS_PROHIBITED __TVOS_PROHIBITED;
     
     
 	/*!
@@ -254,11 +254,11 @@
 	 @constant       kAudioSessionInputRoute_USBAudio
 	 A Universal Serial Bus input
 	 */    
-	extern const CFStringRef   kAudioSessionInputRoute_LineIn       API_DEPRECATED("no longer supported", ios(5.0, 7.0)) API_UNAVAILABLE(macos) API_PROHIBITED(watchos, tvos);
-	extern const CFStringRef   kAudioSessionInputRoute_BuiltInMic   API_DEPRECATED("no longer supported", ios(5.0, 7.0)) API_UNAVAILABLE(macos) API_PROHIBITED(watchos, tvos);
-	extern const CFStringRef   kAudioSessionInputRoute_HeadsetMic   API_DEPRECATED("no longer supported", ios(5.0, 7.0)) API_UNAVAILABLE(macos) API_PROHIBITED(watchos, tvos);
-	extern const CFStringRef   kAudioSessionInputRoute_BluetoothHFP API_DEPRECATED("no longer supported", ios(5.0, 7.0)) API_UNAVAILABLE(macos) API_PROHIBITED(watchos, tvos);
-	extern const CFStringRef   kAudioSessionInputRoute_USBAudio     API_DEPRECATED("no longer supported", ios(5.0, 7.0)) API_UNAVAILABLE(macos) API_PROHIBITED(watchos, tvos);
+	extern const CFStringRef   kAudioSessionInputRoute_LineIn       API_DEPRECATED("no longer supported", ios(5.0, 7.0)) API_UNAVAILABLE(macos) __WATCHOS_PROHIBITED __TVOS_PROHIBITED;
+	extern const CFStringRef   kAudioSessionInputRoute_BuiltInMic   API_DEPRECATED("no longer supported", ios(5.0, 7.0)) API_UNAVAILABLE(macos) __WATCHOS_PROHIBITED __TVOS_PROHIBITED;
+	extern const CFStringRef   kAudioSessionInputRoute_HeadsetMic   API_DEPRECATED("no longer supported", ios(5.0, 7.0)) API_UNAVAILABLE(macos) __WATCHOS_PROHIBITED __TVOS_PROHIBITED;
+	extern const CFStringRef   kAudioSessionInputRoute_BluetoothHFP API_DEPRECATED("no longer supported", ios(5.0, 7.0)) API_UNAVAILABLE(macos) __WATCHOS_PROHIBITED __TVOS_PROHIBITED;
+	extern const CFStringRef   kAudioSessionInputRoute_USBAudio     API_DEPRECATED("no longer supported", ios(5.0, 7.0)) API_UNAVAILABLE(macos) __WATCHOS_PROHIBITED __TVOS_PROHIBITED;
     
 	/*!
 	 @enum           AudioSession route output types
@@ -284,24 +284,24 @@
 	 @constant       kAudioSessionOutputRoute_AirPlay
 	 Output on a remote Air Play device
 	 */
-	extern const CFStringRef kAudioSessionOutputRoute_LineOut           API_DEPRECATED("no longer supported", ios(5.0, 7.0)) API_UNAVAILABLE(macos) API_PROHIBITED(watchos, tvos);
-	extern const CFStringRef kAudioSessionOutputRoute_Headphones        API_DEPRECATED("no longer supported", ios(5.0, 7.0)) API_UNAVAILABLE(macos) API_PROHIBITED(watchos, tvos);
-	extern const CFStringRef kAudioSessionOutputRoute_BluetoothHFP      API_DEPRECATED("no longer supported", ios(5.0, 7.0)) API_UNAVAILABLE(macos) API_PROHIBITED(watchos, tvos);
-	extern const CFStringRef kAudioSessionOutputRoute_BluetoothA2DP     API_DEPRECATED("no longer supported", ios(5.0, 7.0)) API_UNAVAILABLE(macos) API_PROHIBITED(watchos, tvos);
-	extern const CFStringRef kAudioSessionOutputRoute_BuiltInReceiver   API_DEPRECATED("no longer supported", ios(5.0, 7.0)) API_UNAVAILABLE(macos) API_PROHIBITED(watchos, tvos);
-	extern const CFStringRef kAudioSessionOutputRoute_BuiltInSpeaker    API_DEPRECATED("no longer supported", ios(5.0, 7.0)) API_UNAVAILABLE(macos) API_PROHIBITED(watchos, tvos);
-	extern const CFStringRef kAudioSessionOutputRoute_USBAudio          API_DEPRECATED("no longer supported", ios(5.0, 7.0)) API_UNAVAILABLE(macos) API_PROHIBITED(watchos, tvos);
-	extern const CFStringRef kAudioSessionOutputRoute_HDMI              API_DEPRECATED("no longer supported", ios(5.0, 7.0)) API_UNAVAILABLE(macos) API_PROHIBITED(watchos, tvos);
-	extern const CFStringRef kAudioSessionOutputRoute_AirPlay           API_DEPRECATED("no longer supported", ios(5.0, 7.0)) API_UNAVAILABLE(macos) API_PROHIBITED(watchos, tvos);
+	extern const CFStringRef kAudioSessionOutputRoute_LineOut           API_DEPRECATED("no longer supported", ios(5.0, 7.0)) API_UNAVAILABLE(macos) __WATCHOS_PROHIBITED __TVOS_PROHIBITED;
+	extern const CFStringRef kAudioSessionOutputRoute_Headphones        API_DEPRECATED("no longer supported", ios(5.0, 7.0)) API_UNAVAILABLE(macos) __WATCHOS_PROHIBITED __TVOS_PROHIBITED;
+	extern const CFStringRef kAudioSessionOutputRoute_BluetoothHFP      API_DEPRECATED("no longer supported", ios(5.0, 7.0)) API_UNAVAILABLE(macos) __WATCHOS_PROHIBITED __TVOS_PROHIBITED;
+	extern const CFStringRef kAudioSessionOutputRoute_BluetoothA2DP     API_DEPRECATED("no longer supported", ios(5.0, 7.0)) API_UNAVAILABLE(macos) __WATCHOS_PROHIBITED __TVOS_PROHIBITED;
+	extern const CFStringRef kAudioSessionOutputRoute_BuiltInReceiver   API_DEPRECATED("no longer supported", ios(5.0, 7.0)) API_UNAVAILABLE(macos) __WATCHOS_PROHIBITED __TVOS_PROHIBITED;
+	extern const CFStringRef kAudioSessionOutputRoute_BuiltInSpeaker    API_DEPRECATED("no longer supported", ios(5.0, 7.0)) API_UNAVAILABLE(macos) __WATCHOS_PROHIBITED __TVOS_PROHIBITED;
+	extern const CFStringRef kAudioSessionOutputRoute_USBAudio          API_DEPRECATED("no longer supported", ios(5.0, 7.0)) API_UNAVAILABLE(macos) __WATCHOS_PROHIBITED __TVOS_PROHIBITED;
+	extern const CFStringRef kAudioSessionOutputRoute_HDMI              API_DEPRECATED("no longer supported", ios(5.0, 7.0)) API_UNAVAILABLE(macos) __WATCHOS_PROHIBITED __TVOS_PROHIBITED;
+	extern const CFStringRef kAudioSessionOutputRoute_AirPlay           API_DEPRECATED("no longer supported", ios(5.0, 7.0)) API_UNAVAILABLE(macos) __WATCHOS_PROHIBITED __TVOS_PROHIBITED;
 	
     
 	// CFDictionary keys for kAudioSessionProperty_InputSources
-	extern const CFStringRef   kAudioSession_InputSourceKey_ID            API_DEPRECATED("no longer supported", ios(5.0, 7.0)) API_UNAVAILABLE(macos) API_PROHIBITED(watchos, tvos);
-	extern const CFStringRef   kAudioSession_InputSourceKey_Description   API_DEPRECATED("no longer supported", ios(5.0, 7.0)) API_UNAVAILABLE(macos) API_PROHIBITED(watchos, tvos);
+	extern const CFStringRef   kAudioSession_InputSourceKey_ID            API_DEPRECATED("no longer supported", ios(5.0, 7.0)) API_UNAVAILABLE(macos) __WATCHOS_PROHIBITED __TVOS_PROHIBITED;
+	extern const CFStringRef   kAudioSession_InputSourceKey_Description   API_DEPRECATED("no longer supported", ios(5.0, 7.0)) API_UNAVAILABLE(macos) __WATCHOS_PROHIBITED __TVOS_PROHIBITED;
 	
 	// CFDictionary keys for kAudioSessionProperty_OutputDestinations
-	extern const CFStringRef   kAudioSession_OutputDestinationKey_ID            API_DEPRECATED("no longer supported", ios(5.0, 7.0)) API_UNAVAILABLE(macos) API_PROHIBITED(watchos, tvos);
-	extern const CFStringRef   kAudioSession_OutputDestinationKey_Description   API_DEPRECATED("no longer supported", ios(5.0, 7.0)) API_UNAVAILABLE(macos) API_PROHIBITED(watchos, tvos);
+	extern const CFStringRef   kAudioSession_OutputDestinationKey_ID            API_DEPRECATED("no longer supported", ios(5.0, 7.0)) API_UNAVAILABLE(macos) __WATCHOS_PROHIBITED __TVOS_PROHIBITED;
+	extern const CFStringRef   kAudioSession_OutputDestinationKey_Description   API_DEPRECATED("no longer supported", ios(5.0, 7.0)) API_UNAVAILABLE(macos) __WATCHOS_PROHIBITED __TVOS_PROHIBITED;
     
     
 	//==================================================================================================
@@ -650,7 +650,7 @@
 						   CFStringRef                         inRunLoopMode, 
 						   AudioSessionInterruptionListener    inInterruptionListener, 
 						   void                                *inClientData)              
-	API_DEPRECATED("no longer supported", ios(2.0, 7.0)) API_UNAVAILABLE(macos) API_PROHIBITED(watchos, tvos);
+	API_DEPRECATED("no longer supported", ios(2.0, 7.0)) API_UNAVAILABLE(macos) __WATCHOS_PROHIBITED __TVOS_PROHIBITED;
 	
 	/*!
 	 @function       AudioSessionSetActive
@@ -665,7 +665,7 @@
 	 */
 	extern OSStatus
 	AudioSessionSetActive(              Boolean                             active)                     
-	API_DEPRECATED("no longer supported", ios(2.0, 7.0)) API_UNAVAILABLE(macos) API_PROHIBITED(watchos, tvos);
+	API_DEPRECATED("no longer supported", ios(2.0, 7.0)) API_UNAVAILABLE(macos) __WATCHOS_PROHIBITED __TVOS_PROHIBITED;
 	
 	//==================================================================================================
 #pragma mark    AudioSessionActivationFlags for AudioSessionSetActiveWithFlags
@@ -701,7 +701,7 @@
 	extern OSStatus
 	AudioSessionSetActiveWithFlags(     Boolean                             active,
 								   UInt32                              inFlags)                    
-	API_DEPRECATED("no longer supported", ios(4.0, 7.0)) API_UNAVAILABLE(macos) API_PROHIBITED(watchos, tvos);
+	API_DEPRECATED("no longer supported", ios(4.0, 7.0)) API_UNAVAILABLE(macos) __WATCHOS_PROHIBITED __TVOS_PROHIBITED;
 	
 	/*!
 	 @function       AudioSessionGetProperty
@@ -725,7 +725,7 @@
 	AudioSessionGetProperty(            AudioSessionPropertyID              inID,
 							UInt32                              *ioDataSize,
 							void                                *outData)                   
-	API_DEPRECATED("no longer supported", ios(2.0, 7.0)) API_UNAVAILABLE(macos) API_PROHIBITED(watchos, tvos);
+	API_DEPRECATED("no longer supported", ios(2.0, 7.0)) API_UNAVAILABLE(macos) __WATCHOS_PROHIBITED __TVOS_PROHIBITED;
 	
 	/*!
 	 @function       AudioSessionSetProperty
@@ -748,7 +748,7 @@
 	AudioSessionSetProperty(            AudioSessionPropertyID              inID,
 							UInt32                              inDataSize,
 							const void                          *inData)                    
-	API_DEPRECATED("no longer supported", ios(2.0, 7.0)) API_UNAVAILABLE(macos) API_PROHIBITED(watchos, tvos);
+	API_DEPRECATED("no longer supported", ios(2.0, 7.0)) API_UNAVAILABLE(macos) __WATCHOS_PROHIBITED __TVOS_PROHIBITED;
 	
 	/*!
 	 @function       AudioSessionGetPropertySize
@@ -763,7 +763,7 @@
 	extern OSStatus
 	AudioSessionGetPropertySize(        AudioSessionPropertyID              inID,
 								UInt32                              *outDataSize)               
-	API_DEPRECATED("no longer supported", ios(2.0, 7.0)) API_UNAVAILABLE(macos) API_PROHIBITED(watchos, tvos);
+	API_DEPRECATED("no longer supported", ios(2.0, 7.0)) API_UNAVAILABLE(macos) __WATCHOS_PROHIBITED __TVOS_PROHIBITED;
 	
 	/*!
 	 @function       AudioSessionAddPropertyListener
@@ -786,7 +786,7 @@
 	AudioSessionAddPropertyListener(    AudioSessionPropertyID              inID,
                                     AudioSessionPropertyListener        inProc,
                                     void                                *inClientData)              
-	API_DEPRECATED("no longer supported", ios(2.0, 7.0)) API_UNAVAILABLE(macos) API_PROHIBITED(watchos, tvos);
+	API_DEPRECATED("no longer supported", ios(2.0, 7.0)) API_UNAVAILABLE(macos) __WATCHOS_PROHIBITED __TVOS_PROHIBITED;
 	
 	/*!
 	 @function       AudioSessionRemovePropertyListener
@@ -795,7 +795,7 @@
 	 */
 	extern OSStatus
 	AudioSessionRemovePropertyListener(	AudioSessionPropertyID          inID)                           
-	API_DEPRECATED("no longer supported", ios(2.0, 2.0)) API_UNAVAILABLE(macos) API_PROHIBITED(watchos, tvos);
+	API_DEPRECATED("no longer supported", ios(2.0, 2.0)) API_UNAVAILABLE(macos) __WATCHOS_PROHIBITED __TVOS_PROHIBITED;
 	
 	/*!
 	 @function       AudioSessionRemovePropertyListener
@@ -820,7 +820,7 @@
 	AudioSessionRemovePropertyListenerWithUserData(	AudioSessionPropertyID          inID,
 												   AudioSessionPropertyListener    inProc,
 												   void                            *inClientData)              
-	API_DEPRECATED("no longer supported", ios(2.1, 7.0)) API_UNAVAILABLE(macos) API_PROHIBITED(watchos, tvos);
+	API_DEPRECATED("no longer supported", ios(2.1, 7.0)) API_UNAVAILABLE(macos) __WATCHOS_PROHIBITED __TVOS_PROHIBITED;
 	
 #pragma mark -
 #pragma mark Deprecated
diff -ruN /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AudioUnitProperties.h /Applications/Xcode10-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AudioUnitProperties.h
--- /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AudioUnitProperties.h	2018-06-29 16:31:10.000000000 +0200
+++ /Applications/Xcode10-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AudioUnitProperties.h	2018-07-12 11:48:30.000000000 +0200
@@ -2375,7 +2375,7 @@
 */
 CF_ENUM(AudioUnitPropertyID) {
 	kAUVoiceIOProperty_DuckNonVoiceAudio			= 2102
-} API_DEPRECATED("not longer supported", ios(3.0, 7.0)) API_UNAVAILABLE(macos) API_PROHIBITED(watchos, tvos);
+} API_DEPRECATED("not longer supported", ios(3.0, 7.0)) API_UNAVAILABLE(macos) __WATCHOS_PROHIBITED __TVOS_PROHIBITED;
 #endif
 
 /*!
diff -ruN /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/MusicPlayer.h /Applications/Xcode10-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/MusicPlayer.h
--- /Applications/Xcode10-beta3.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/MusicPlayer.h	2018-06-29 16:30:34.000000000 +0200
+++ /Applications/Xcode10-beta4.app/Contents/Developer/Platforms/iPhoneOS.platform/Developer/SDKs/iPhoneOS.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/MusicPlayer.h	2018-07-12 06:47:04.000000000 +0200
@@ -771,7 +771,7 @@
 */
 extern OSStatus
 MusicSequenceSetMIDIEndpoint(	MusicSequence 	inSequence,
-								MIDIEndpointRef	inEndpoint)						API_AVAILABLE(macos(10.1), ios(5.0)) API_PROHIBITED(watchos, tvos);
+								MIDIEndpointRef	inEndpoint)						API_AVAILABLE(macos(10.1), ios(5.0)) __WATCHOS_PROHIBITED __TVOS_PROHIBITED;
 	
 /*!
 	@function	MusicSequenceSetSequenceType
@@ -1106,7 +1106,7 @@
 */
 extern OSStatus
 MusicTrackSetDestMIDIEndpoint(	MusicTrack			inTrack,
-								MIDIEndpointRef		inEndpoint)					API_AVAILABLE(macos(10.1), ios(5.0)) API_PROHIBITED(watchos, tvos);
+								MIDIEndpointRef		inEndpoint)					API_AVAILABLE(macos(10.1), ios(5.0)) __WATCHOS_PROHIBITED __TVOS_PROHIBITED;
 	
 /*!
 	@function	MusicTrackGetDestNode
@@ -1130,7 +1130,7 @@
 */
 extern OSStatus
 MusicTrackGetDestMIDIEndpoint(	MusicTrack			inTrack,
-								MIDIEndpointRef	*	outEndpoint)				API_AVAILABLE(macos(10.1), ios(5.0)) API_PROHIBITED(watchos, tvos);
+								MIDIEndpointRef	*	outEndpoint)				API_AVAILABLE(macos(10.1), ios(5.0)) __WATCHOS_PROHIBITED __TVOS_PROHIBITED;
 	
 /*!
 	@function	MusicTrackSetProperty

```