#AudioToolbox.framework
https://github.com/xamarin/xamarin-macios/pull/9603

``` diff
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AUAudioUnit.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AUAudioUnit.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AUAudioUnit.h	2020-05-02 22:36:29.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AUAudioUnit.h	2020-06-18 10:41:25.000000000 -0400
@@ -13,6 +13,7 @@
 
 #import <AudioToolbox/AUParameters.h>
 #import <Foundation/NSExtensionRequestHandling.h>
+#import <os/workgroup.h>
 
 #if !TARGET_OS_IPHONE
 typedef UInt32 AUAudioObjectID; // AudioObjectID
@@ -1171,6 +1172,17 @@
 */
 - (void)stopHardware;
 
+/*!	@property	osWorkgroup
+	@brief		The os_workgroup_t to which the input/output audio unit belongs.
+	@discussion
+		For further background, see <AudioToolbox/AudioWorkInterval.h>.
+
+		Bridged to the v2 property kAudioOutputUnitProperty_OSWorkgroup.
+*/
+@property (NS_NONATOMIC_IOSONLY, readonly) os_workgroup_t osWorkgroup
+	API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0))
+	__SWIFT_UNAVAILABLE_MSG("Swift is not supported for use with audio realtime threads");
+
 @end
 
 // =================================================================================================
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AUAudioUnitImplementation.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AUAudioUnitImplementation.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AUAudioUnitImplementation.h	2020-02-29 03:31:20.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AUAudioUnitImplementation.h	2020-06-18 10:48:07.000000000 -0400
@@ -181,13 +181,13 @@
 		cycles.
 */
 typedef AUAudioUnitStatus (^AUInternalRenderBlock)(
-	AudioUnitRenderActionFlags *		actionFlags,
-	const AudioTimeStamp *				timestamp,
-	AUAudioFrameCount					frameCount,
-	NSInteger							outputBusNumber,
-	AudioBufferList *					outputData,
-	const AURenderEvent *__nullable 	realtimeEventListHead,
-	AURenderPullInputBlock __nullable	pullInputBlock);
+	AudioUnitRenderActionFlags *							actionFlags,
+	const AudioTimeStamp *									timestamp,
+	AUAudioFrameCount										frameCount,
+	NSInteger												outputBusNumber,
+	AudioBufferList *										outputData,
+	const AURenderEvent *__nullable 						realtimeEventListHead,
+	AURenderPullInputBlock __nullable __unsafe_unretained	pullInputBlock);
 
 // =================================================================================================
 
@@ -208,6 +208,18 @@
 /// Block which subclassers must provide (via a getter) to implement rendering.
 @property (nonatomic, readonly) AUInternalRenderBlock internalRenderBlock;
 
+/*!	@property	renderContextObserver
+	@brief		Block called by the OS when the rendering context changes.
+	
+	Audio Units which create auxiliary realtime rendering threads should implement this property to
+	return a block which will be called by the OS when the render context changes. Audio Unit hosts
+	must not attempt to interact with the AudioUnit through this block; it is for the exclusive use
+	of the OS. See <AudioToolbox/AudioWorkInterval.h> for more information.
+*/
+@property (nonatomic, readonly) AURenderContextObserver renderContextObserver
+	API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0))
+	__SWIFT_UNAVAILABLE_MSG("Swift is not supported for use with audio realtime threads");
+
 /*! @property	MIDIOutputBufferSizeHint
 	@brief		Hint to control the size of the allocated buffer for outgoing MIDI events.
 	@discussion
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AUComponent.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AUComponent.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AUComponent.h	2020-05-02 22:41:48.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AUComponent.h	2020-06-18 10:42:45.000000000 -0400
@@ -66,9 +66,9 @@
 
 CF_ASSUME_NONNULL_BEGIN
 
-#define AU_SUPPORT_INTERAPP_AUDIO (TARGET_OS_IPHONE && !TARGET_OS_MACCATALYST)
+#define AU_SUPPORT_INTERAPP_AUDIO 1
 
-#define INTERAPP_AUDIO_DEPRECATED API_DEPRECATED("Inter-App Audio API is deprecated in favor of Audio Units", ios(7.0, 13.0), watchos(2.0, 6.0), tvos(9.0, 13.0))
+#define INTERAPP_AUDIO_DEPRECATED API_DEPRECATED("Inter-App Audio API is deprecated in favor of Audio Units", ios(7.0, 13.0), watchos(2.0, 6.0), tvos(9.0, 13.0), macCatalyst(14.0, 14.0))
 
 
 #ifdef __cplusplus
@@ -182,8 +182,8 @@
 					also have a notion of a priming stage that can be performed before the actual 
 					rendering/processing phase is executed.
 
-    @constant		kAudioUnitType_MIDIProcessor
-                    Plugins of this type process midi input and produce midi output. They do not produce audio.
+	@constant		kAudioUnitType_MIDIProcessor
+					Plugins of this type process midi input and produce midi output. They do not produce audio.
 
 */
 CF_ENUM(UInt32) {
@@ -1601,17 +1601,22 @@
                                                 API_UNAVAILABLE(macos) INTERAPP_AUDIO_DEPRECATED;
 
 
-#if defined(__OBJC__)
+#if defined(__OBJC__) && TARGET_OS_IPHONE
 @class UIImage;
 
 extern UIImage * __nullable
 AudioOutputUnitGetHostIcon(AudioUnit au, float desiredPointSize)
                                                 API_UNAVAILABLE(macos) INTERAPP_AUDIO_DEPRECATED;
+#if TARGET_OS_MACCATALYST
+CF_INLINE UIImage * __nullable AudioComponentGetIcon(AudioComponent comp, float desiredPointSize)
+												API_DEPRECATED_WITH_REPLACEMENT("AudioComponentCopyIcon", ios(7.0, 14.0), watchos(2.0, 7.0), tvos(9.0, 14.0), macCatalyst(14.0, 14.0)) { return nil; }
+#else
 extern UIImage * __nullable
 AudioComponentGetIcon(AudioComponent comp, float desiredPointSize)
-                                                API_UNAVAILABLE(macos) INTERAPP_AUDIO_DEPRECATED;
-
-#endif // __OBJC__
+												API_UNAVAILABLE(macos)
+												API_DEPRECATED_WITH_REPLACEMENT("AudioComponentCopyIcon", ios(7.0, 14.0), watchos(2.0, 7.0), tvos(9.0, 14.0), macCatalyst(14.0, 14.0));
+#endif
+#endif // __OBJC__ && TARGET_OS_IPHONE
 
 
 /*!
@@ -1630,6 +1635,49 @@
                                                 API_UNAVAILABLE(macos) INTERAPP_AUDIO_DEPRECATED;
 #endif // AU_SUPPORT_INTERAPP_AUDIO
 
+#if defined(__OBJC__)
+#if TARGET_OS_IPHONE
+/*!
+	@function       AudioComponentCopyIcon
+	@abstract       Fetches an icon representing the component.
+	@param          comp
+		The component whose icon data is to be retrieved.
+	@result
+		A retained UIImage object.
+	@discussion
+		For a component originating in an app extension, the returned icon will be that of the
+		application containing the extension.
+
+		For components loaded from bundles, the icon will be that of the bundle.
+
+		The caller is responsible to release this value when done with it.
+*/
+extern UIImage * __nullable
+AudioComponentCopyIcon(AudioComponent comp) __attribute((ns_returns_retained))
+												API_AVAILABLE(ios(14.0), watchos(7.0), tvos(14.0)) API_UNAVAILABLE(macos);
+#else
+@class NSImage;
+/*!
+	@function       AudioComponentCopyIcon
+	@abstract       Fetches an icon representing the component.
+	@param          comp
+		The component whose icon data is to be retrieved.
+	@result
+		A retained NSImage object.
+	@discussion
+		For a component originating in an app extension, the returned icon will be that of the
+		application containing the extension.
+
+		For components loaded from bundles, the icon will be that of the bundle.
+
+		The caller is responsible to release this value when done with it.
+ */
+extern NSImage * __nullable
+AudioComponentCopyIcon(AudioComponent comp) __attribute((ns_returns_retained))
+                                                API_AVAILABLE(macos(10.16)) API_UNAVAILABLE(ios, watchos, tvos);
+#endif
+#endif
+
 #if defined(__LP64__) || TARGET_OS_IPHONE
 /*!
 	@function		AudioUnitExtensionSetComponentList
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AUParameters.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AUParameters.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AUParameters.h	2020-05-02 22:36:29.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AUParameters.h	2020-06-18 10:42:45.000000000 -0400
@@ -175,6 +175,11 @@
 		
 		An audio unit's implementation should interact with the parameter object via
 		implementorValueObserver and implementorValueProvider.
+
+		Parameter observers are bound to a specific parameter instance. If this parameter is
+		destroyed, e.g. if the parameter tree is re-constructed, the previously set parameter
+		observers will no longer be valid. Clients can observe changes to the parameter tree
+		via KVO. See the discussion of -[AUAudioUnit parameterTree].
 	@param observer
 		A block to call after the value of a parameter has changed.
 	@return
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AudioComponent.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AudioComponent.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AudioComponent.h	2020-03-06 13:47:44.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AudioComponent.h	2020-06-18 10:42:45.000000000 -0400
@@ -330,12 +330,13 @@
     @var            reserved
                         must be NULL
 */
-typedef struct AudioComponentPlugInInterface {
+struct AudioComponentPlugInInterface {
 	OSStatus						(*Open)(void *self, AudioComponentInstance mInstance);
 	OSStatus						(*Close)(void *self);
 	AudioComponentMethod __nullable	(* __nonnull Lookup)(SInt16 selector);
 	void * __nullable				reserved;
-} AudioComponentPlugInInterface;
+};
+typedef struct AudioComponentPlugInInterface AudioComponentPlugInInterface;
 
 /*!
     @typedef        AudioComponentFactoryFunction
@@ -462,8 +463,7 @@
         For components loaded from bundles, the icon will be that of the bundle.
 */
 extern NSImage * __nullable
-AudioComponentGetIcon(AudioComponent comp)
-                                                                            API_AVAILABLE(macos(10.11)) API_UNAVAILABLE(ios, watchos, tvos);
+AudioComponentGetIcon(AudioComponent comp) API_DEPRECATED_WITH_REPLACEMENT("AudioComponentCopyIcon", macos(10.11, 10.16)) API_UNAVAILABLE(ios, watchos, tvos);
 #endif
 
 /*!
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AudioFile.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AudioFile.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AudioFile.h	2020-03-06 13:49:11.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AudioFile.h	2020-06-12 00:02:48.000000000 -0400
@@ -43,6 +43,10 @@
 					Microsoft WAVE
     @constant   kAudioFileRF64Type
                     File Format specified in EBU Tech 3306
+    @constant   kAudioFileBW64Type
+                    File Format specified in ITU-R BS.2088
+    @constant   kAudioFileWave64Type
+                    Sony Pictures Digital Wave 64
     @constant   kAudioFileSoundDesigner2Type
 					Sound Designer II
     @constant   kAudioFileNextType
@@ -76,6 +80,8 @@
         kAudioFileAIFCType				= 'AIFC',
         kAudioFileWAVEType				= 'WAVE',
         kAudioFileRF64Type              = 'RF64',
+        kAudioFileBW64Type              = 'BW64',
+        kAudioFileWave64Type            = 'W64f',
         kAudioFileSoundDesigner2Type	= 'Sd2f',
         kAudioFileNextType				= 'NeXT',
         kAudioFileMP3Type				= 'MPG3',	// mpeg layer 3
@@ -1125,8 +1131,11 @@
 					Returns the bit rate for the audio data as a UInt32. For some formats this will be approximate.
 	@constant	kAudioFilePropertyID3Tag
 					A void * pointing to memory set up by the caller to contain a fully formatted ID3 tag (get/set v2.2, v2.3, or v2.4, v1 get only).
-					The ID3 tag is not manipulated in anyway either for read or write. 
+					The ID3 tag is not manipulated in any way either for read or write.
 					When setting, this property must be called before calling AudioFileWritePackets.
+	@constant	kAudioFilePropertyID3TagOffset
+					Returns the offset of a leading ID3v2 tag, if present, and otherwise the offset of a trailing ID3v1 tag, if present, as an SInt64. (get property only)
+					Note that for some file formats the offset of a leading ID3v2 tag when present may not be 0.
 	@constant	kAudioFilePropertySourceBitDepth
 					For encoded data this property returns the bit depth of the source as an SInt32, if known.
 					The bit depth is expressed as a negative number if the source was floating point, e.g. -32 for float, -64 for double.
@@ -1173,6 +1182,7 @@
 	kAudioFilePropertyEstimatedDuration		=	'edur',
 	kAudioFilePropertyBitRate				=	'brat',
 	kAudioFilePropertyID3Tag				=	'id3t',
+	kAudioFilePropertyID3TagOffset			=	'id3o',
 	kAudioFilePropertySourceBitDepth		=	'sbtd',
 	kAudioFilePropertyAlbumArtwork			=	'aart',
     kAudioFilePropertyAudioTrackCount       =   'atct',
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AudioFileStream.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AudioFileStream.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AudioFileStream.h	2020-03-06 13:49:11.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AudioFileStream.h	2020-06-18 10:41:25.000000000 -0400
@@ -99,11 +99,11 @@
 											AudioFileStreamPropertyFlags *	ioFlags);
 
 typedef void (*AudioFileStream_PacketsProc)(
-											void *							inClientData,
-											UInt32							inNumberBytes,
-											UInt32							inNumberPackets,
-											const void *					inInputData,
-											AudioStreamPacketDescription	*inPacketDescriptions);
+											void *										inClientData,
+											UInt32										inNumberBytes,
+											UInt32										inNumberPackets,
+											const void *								inInputData,
+											AudioStreamPacketDescription * __nullable	inPacketDescriptions);
 
 //=============================================================================
 //	AudioFileStream error codes
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AudioFormat.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AudioFormat.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AudioFormat.h	2020-05-02 22:36:28.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AudioFormat.h	2020-06-18 10:41:25.000000000 -0400
@@ -210,11 +210,14 @@
 					and mChannelsPerFrame fields set.
 					The property value is an array of AudioChannelLayoutTags for the format and number of
 					channels specified. If mChannelsPerFrame is zero, then all layouts supported by
-					the format are returned.	
+					the format are returned.
     @constant   kAudioFormatProperty_AvailableEncodeNumberChannels
 					The specifier is an AudioStreamBasicDescription with at least the mFormatID field set.
 					The property value is an array of UInt32 indicating the number of channels that can be encoded.
 					A value of 0xFFFFFFFF indicates that any number of channels may be encoded. 
+    @constant   kAudioFormatProperty_AvailableDecodeNumberChannels
+					The specifier is an AudioStreamBasicDescription with at least the mFormatID field set.
+					The property value is an array of UInt32 indicating the number of channels that can be decoded.
     @constant   kAudioFormatProperty_FormatName
 					Returns a name for a given format. The specifier is an
 					AudioStreamBasicDescription describing the format to ask about.
@@ -388,6 +391,7 @@
 	kAudioFormatProperty_AvailableEncodeSampleRates		= 'aesr',
 	kAudioFormatProperty_AvailableEncodeChannelLayoutTags = 'aecl',
 	kAudioFormatProperty_AvailableEncodeNumberChannels		= 'avnc',
+	kAudioFormatProperty_AvailableDecodeNumberChannels		= 'adnc',
 	kAudioFormatProperty_ASBDFromMPEGPacket				= 'admp',
 
 
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AudioServices.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AudioServices.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AudioServices.h	2020-05-02 22:41:48.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AudioServices.h	2020-06-18 10:41:25.000000000 -0400
@@ -17,11 +17,10 @@
 
 #include <TargetConditionals.h>
 #include <Availability.h>
-#if !TARGET_OS_IPHONE
+#if TARGET_OS_OSX
     #include <CoreAudio/AudioHardware.h>
     #include <AudioToolbox/AudioHardwareService.h>
 #elif TARGET_OS_IOS && !TARGET_OS_MACCATALYST
-    // AudioSession.h is deprecated and unavailable in MACCATALYST.
     #include <AudioToolbox/AudioSession.h>
 #endif
 #include <CoreFoundation/CoreFoundation.h>
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AudioSession.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AudioSession.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AudioSession.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AudioSession.h	2020-06-12 00:02:48.000000000 -0400
@@ -0,0 +1,863 @@
+/*==================================================================================================
+ File:       AudioToolbox/AudioSession.h
+ 
+ Contains:   API for audio session services.
+ 
+ Copyright:  (c) 2006 - 2013 by Apple, Inc., all rights reserved.
+ 
+ Bugs?:      For bug reports, consult the following page on
+ the World Wide Web:
+ 
+ http://developer.apple.com/bugreporter/
+ 
+ ==================================================================================================*/
+#if !defined(__AudioSession_h__)
+#define __AudioSession_h__
+
+//==================================================================================================
+
+/*!
+ @header AudioSession
+ This header describes the API for audio session services.
+ Note: As of iOS 7, this entire API has been deprecated in favor of AVAudioSession, part of the AVFoundation framework.
+ */
+
+//==================================================================================================
+#pragma mark    Includes
+
+#include <TargetConditionals.h>
+#include <Availability.h>
+#if !defined(__COREAUDIO_USE_FLAT_INCLUDES__)
+#if !TARGET_OS_IPHONE
+#include <CoreAudio/AudioHardware.h>
+#endif
+#include <CoreFoundation/CoreFoundation.h>
+#else
+#include <AudioHardware.h>
+#include <CFRunLoop.h>
+#include <CFString.h>
+#include <CFURL.h>
+#endif
+
+//==================================================================================================
+
+#if defined(__cplusplus)
+extern "C"
+{
+#endif
+
+	//==================================================================================================
+#pragma mark -
+#pragma mark    AudioSession Error Constants
+	
+	/*!
+	 @enum           AudioSession error codes
+	 @abstract       Error codes returned from the AudioSession portion of the API.
+	 @constant       kAudioSessionNoError
+	 No error has occurred
+	 @constant       kAudioSessionNotInitialized 
+	 This error is returned when the AudioSessionInitialize function
+	 was not called prior to calling any other AudioSession function.
+	 @constant       kAudioSessionAlreadyInitialized 
+	 This error is returned when you call AudioSessionInitialize more than once.
+	 @constant       kAudioSessionInitializationError 
+	 This error indicates an AudioSession initialization error.
+	 @constant       kAudioSessionUnsupportedPropertyError 
+	 The property is not supported.  This error code can also be used to 
+	 indicate that a bad property value was passed in a SetProperty call,
+	 an attempt was made to set a read-only property, an attempt was made to
+	 read a write-only property, an attempt was made to read a property that
+	 is only available by way of a property listener, or an attempt was made 
+	 to set a listener on a property for which listeners are not supported.
+	 @constant       kAudioSessionBadPropertySizeError 
+	 The size of the property data was not correct.
+	 @constant       kAudioSessionNotActiveError 
+	 The operation failed because the AudioSession is not active.
+	 Calling AudioSessionSetActive(true) first will fix this error in most cases.
+	 @constant       kAudioSessionNoCategorySet
+	 The requested operation failed because it requires that the session have had an
+	 audio category explicitly set, and none was set.
+	 @constant       kAudioSessionIncompatibleCategory
+	 The requested operation failed because the AudioSession has an incompatible
+	 category (e.g. attempting to play or record when the category is AudioProcessing) or
+	 the session is not active.
+	 @constant       kAudioSessionUnspecifiedError
+	 An audio session unspecified error has occurred.
+	 */
+	enum
+	{
+		kAudioSessionNoError                                =  0,
+		kAudioSessionNotInitialized                         = '!ini',
+		kAudioSessionAlreadyInitialized                     = 'init',
+		kAudioSessionInitializationError                    = 'ini?',
+		kAudioSessionUnsupportedPropertyError               = 'pty?',
+		kAudioSessionBadPropertySizeError                   = '!siz',
+		kAudioSessionNotActiveError                         = '!act',
+		kAudioServicesNoHardwareError                       = 'nohw',
+		kAudioSessionNoCategorySet                          = '?cat',
+		kAudioSessionIncompatibleCategory                   = '!cat',
+		kAudioSessionUnspecifiedError                       = 'what'
+	};
+	
+	//==================================================================================================
+#pragma mark -
+#pragma mark    AudioSession Types
+	
+	/*!
+	 @typedef        AudioSessionPropertyID
+	 @abstract       Type used for specifying an AudioSession property.
+	 */
+	typedef UInt32      AudioSessionPropertyID;
+	
+	//==================================================================================================
+#pragma mark -
+#pragma mark    AudioSession Interruption States
+	
+	/*!
+	 @enum           AudioSession interruptions states
+	 @abstract       These are used with the AudioSessionInterruptionListener to indicate
+	 if an interruption begins or ends.
+	 @constant       kAudioSessionBeginInterruption
+	 Indicates that this AudioSession has just been interrupted.
+	 @constant       kAudioSessionEndInterruption 
+	 Indicates the end of an interruption.
+	 */
+	enum {
+		kAudioSessionBeginInterruption  = 1,
+		kAudioSessionEndInterruption    = 0
+	};
+	
+	//==================================================================================================
+#pragma mark -
+#pragma mark    AudioSession Audio Categories
+	
+	/*!
+	 @enum           AudioSession audio categories states
+	 @abstract       These are used with as values for the kAudioSessionProperty_AudioCategory property
+	 to indicate the audio category of the AudioSession.
+	 @constant       kAudioSessionCategory_AmbientSound 
+	 Use this category for background sounds such as rain, car engine noise, etc.  
+	 Mixes with other music.
+	 @constant       kAudioSessionCategory_SoloAmbientSound 
+	 Use this category for background sounds.  Other music will stop playing.
+	 @constant       kAudioSessionCategory_MediaPlayback 
+	 Use this category for music tracks.
+	 @constant       kAudioSessionCategory_RecordAudio 
+	 Use this category when recording audio.
+	 @constant       kAudioSessionCategory_PlayAndRecord 
+	 Use this category when recording and playing back audio.
+	 @constant       kAudioSessionCategory_AudioProcessing
+	 Use this category when using a hardware codec or signal processor while
+	 not playing or recording audio.
+	 */
+	enum {
+		kAudioSessionCategory_AmbientSound               = 'ambi',
+		kAudioSessionCategory_SoloAmbientSound           = 'solo',
+		kAudioSessionCategory_MediaPlayback              = 'medi',
+		kAudioSessionCategory_RecordAudio                = 'reca',
+		kAudioSessionCategory_PlayAndRecord              = 'plar',
+		kAudioSessionCategory_AudioProcessing            = 'proc'
+	};
+	
+#pragma mark    AudioSession Audio Category Routing Overrides
+	
+	/*!
+	 @enum           AudioSession audio category routing overrides
+	 @abstract       These are used with as values for the kAudioSessionProperty_OverrideAudioRoute property.
+	 @constant       kAudioSessionOverrideAudioRoute_None
+	 No override.  Return audio routing to the default state for the current audio category.
+	 @constant       kAudioSessionOverrideAudioRoute_Speaker 
+	 Route audio output to speaker.  Use this override with the kAudioSessionCategory_PlayAndRecord
+	 category, which by default routes the output to the receiver.
+	 */
+	enum {
+		kAudioSessionOverrideAudioRoute_None    = 0,
+		kAudioSessionOverrideAudioRoute_Speaker = 'spkr'
+	};
+	
+	//==================================================================================================
+#pragma mark    AudioSession reason codes for route change
+	
+	/*!
+	 @enum           AudioSession reason codes for route change
+	 @abstract       These are codes used when the kAudioSessionProperty_AudioRoute property changes
+	 @constant       kAudioSessionRouteChangeReason_Unknown
+	 The reason is unknown.
+	 @constant       kAudioSessionRouteChangeReason_NewDeviceAvailable
+	 A new device became available (e.g. headphones have been plugged in).
+	 @constant       kAudioSessionRouteChangeReason_OldDeviceUnavailable
+	 The old device became unavailable (e.g. headphones have been unplugged).
+	 @constant       kAudioSessionRouteChangeReason_CategoryChange
+	 The audio category has changed (e.g. kAudioSessionCategory_MediaPlayback
+	 has been changed to kAudioSessionCategory_PlayAndRecord).
+	 @constant       kAudioSessionRouteChangeReason_Override
+	 The route has been overridden (e.g. category is kAudioSessionCategory_PlayAndRecord
+	 and the output has been changed from the receiver, which is the default, to the speaker).
+	 @constant       kAudioSessionRouteChangeReason_WakeFromSleep
+	 The device woke from sleep.
+	 @constant       kAudioSessionRouteChangeReason_NoSuitableRouteForCategory
+	 Returned when there is no route for the current category (for instance RecordCategory 
+	 but no input device)
+	 @constant		 kAudioSessionRouteChangeReason_RouteConfigurationChange
+	 Indicates that the set of input and/our output ports has not changed, but some aspect of their 
+	 configuration has changed.  For example, a port's selected data source has changed.
+	 */
+	enum {
+		kAudioSessionRouteChangeReason_Unknown = 0,
+		kAudioSessionRouteChangeReason_NewDeviceAvailable = 1,
+		kAudioSessionRouteChangeReason_OldDeviceUnavailable = 2,
+		kAudioSessionRouteChangeReason_CategoryChange = 3,
+		kAudioSessionRouteChangeReason_Override = 4,
+		kAudioSessionRouteChangeReason_WakeFromSleep = 6,
+		kAudioSessionRouteChangeReason_NoSuitableRouteForCategory = 7,
+		kAudioSessionRouteChangeReason_RouteConfigurationChange = 8
+	};
+	
+	// see documentation for kAudioSessionProperty_AudioRouteChange
+	// Note: the string refers to "OutputDevice" for historical reasons.  Audio routes may contain zero or more inputs and 
+	//      zero or more outputs.
+#define kAudioSession_AudioRouteChangeKey_Reason    "OutputDeviceDidChange_Reason"
+    
+	// CFString version of kAudioSession_AudioRouteChangeKey_Reason.  This is more convenient to use than the raw string version.
+	// Available in iOS 5.0 or greater
+	extern const CFStringRef kAudioSession_RouteChangeKey_Reason                API_DEPRECATED("no longer supported", ios(5.0, 7.0), macCatalyst(14.0, 14.0)) API_UNAVAILABLE(macos)  __WATCHOS_PROHIBITED __TVOS_PROHIBITED;
+	
+	// CFDictionary keys for kAudioSessionProperty_AudioRouteChange
+	// Available in iOS 5.0 or greater      
+	extern const CFStringRef   kAudioSession_AudioRouteChangeKey_PreviousRouteDescription  API_DEPRECATED("no longer supported", ios(5.0, 7.0), macCatalyst(14.0, 14.0)) API_UNAVAILABLE(macos)  __WATCHOS_PROHIBITED __TVOS_PROHIBITED;
+	extern const CFStringRef   kAudioSession_AudioRouteChangeKey_CurrentRouteDescription   API_DEPRECATED("no longer supported", ios(5.0, 7.0), macCatalyst(14.0, 14.0)) API_UNAVAILABLE(macos)  __WATCHOS_PROHIBITED __TVOS_PROHIBITED;
+	
+	// CFDictionary keys for kAudioSessionProperty_AudioRouteDescription    
+	// Available in iOS 5.0 or greater    
+	extern const CFStringRef   kAudioSession_AudioRouteKey_Inputs   API_DEPRECATED("no longer supported", ios(5.0, 7.0), macCatalyst(14.0, 14.0)) API_UNAVAILABLE(macos)  __WATCHOS_PROHIBITED __TVOS_PROHIBITED;
+	extern const CFStringRef   kAudioSession_AudioRouteKey_Outputs  API_DEPRECATED("no longer supported", ios(5.0, 7.0), macCatalyst(14.0, 14.0)) API_UNAVAILABLE(macos)  __WATCHOS_PROHIBITED __TVOS_PROHIBITED;
+	
+	// key(s) for the CFDictionary associated with each entry of the CFArrays returned by kAudioSession_AudioRouteKey_Inputs
+	// and kAudioSession_AudioRouteKey_Outputs.  
+	// Available in iOS 5.0 or greater
+	extern const CFStringRef   kAudioSession_AudioRouteKey_Type     API_DEPRECATED("no longer supported", ios(5.0, 7.0), macCatalyst(14.0, 14.0)) API_UNAVAILABLE(macos)  __WATCHOS_PROHIBITED __TVOS_PROHIBITED;
+    
+    
+	/*!
+	 @enum           AudioSession route input types
+	 @abstract       These are the strings used with the kAudioSession_AudioRouteKey_Type key for the CFDictionary associated 
+	 with kAudioSession_AudioRouteKey_Inputs.
+	 Available in iOS 5.0 or greater      
+	 @constant       kAudioSessionInputRoute_LineIn
+	 A line in input 
+	 @constant       kAudioSessionInputRoute_BuiltInMic
+	 A built-in microphone input.  (Note that some devices like early iPods do not have this input)
+	 @constant       kAudioSessionInputRoute_HeadsetMic
+	 A microphone that is part of a headset (combined microphone and headphones)
+	 @constant       kAudioSessionInputRoute_BluetoothHFP
+	 A microphone that is part of a Bluetooth Hands-Free Profile device
+	 @constant       kAudioSessionInputRoute_USBAudio
+	 A Universal Serial Bus input
+	 */
+	extern const CFStringRef   kAudioSessionInputRoute_LineIn       API_DEPRECATED("no longer supported", ios(5.0, 7.0), macCatalyst(14.0, 14.0)) API_UNAVAILABLE(macos)  __WATCHOS_PROHIBITED __TVOS_PROHIBITED;
+	extern const CFStringRef   kAudioSessionInputRoute_BuiltInMic   API_DEPRECATED("no longer supported", ios(5.0, 7.0), macCatalyst(14.0, 14.0)) API_UNAVAILABLE(macos)  __WATCHOS_PROHIBITED __TVOS_PROHIBITED;
+	extern const CFStringRef   kAudioSessionInputRoute_HeadsetMic   API_DEPRECATED("no longer supported", ios(5.0, 7.0), macCatalyst(14.0, 14.0)) API_UNAVAILABLE(macos)  __WATCHOS_PROHIBITED __TVOS_PROHIBITED;
+	extern const CFStringRef   kAudioSessionInputRoute_BluetoothHFP API_DEPRECATED("no longer supported", ios(5.0, 7.0), macCatalyst(14.0, 14.0)) API_UNAVAILABLE(macos)  __WATCHOS_PROHIBITED __TVOS_PROHIBITED;
+	extern const CFStringRef   kAudioSessionInputRoute_USBAudio     API_DEPRECATED("no longer supported", ios(5.0, 7.0), macCatalyst(14.0, 14.0)) API_UNAVAILABLE(macos)  __WATCHOS_PROHIBITED __TVOS_PROHIBITED;
+
+    
+	/*!
+	 @enum           AudioSession route output types
+	 @abstract       These are strings used with the kAudioSession_AudioRouteKey_Type key for the CFDictionary associated 
+	 with kAudioSession_AudioRouteKey_Outputs. 
+	 Available in iOS 5.0 or greater       
+	 @constant       kAudioSessionOutputRoute_LineOut
+	 A line out output
+	 @constant       kAudioSessionOutputRoute_Headphones
+	 Speakers in a headset (mic and headphones) or simple headphones
+	 @constant       kAudioSessionOutputRoute_BluetoothHFP
+	 Speakers that are part of a Bluetooth Hands-Free Profile device
+	 @constant       kAudioSessionOutputRoute_BluetoothA2DP
+	 Speakers in a Bluetooth A2DP device
+	 @constant       kAudioSessionOutputRoute_BuiltInReceiver
+	 The speaker you hold to your ear when on a phone call
+	 @constant       kAudioSessionOutputRoute_BuiltInSpeaker
+	 The built-in speaker
+	 @constant       kAudioSessionOutputRoute_USBAudio
+	 Speaker(s) in a Universal Serial Bus device
+	 @constant       kAudioSessionOutputRoute_HDMI
+	 Output via High-Definition Multimedia Interface
+	 @constant       kAudioSessionOutputRoute_AirPlay
+	 Output on a remote Air Play device
+	 */
+	extern const CFStringRef kAudioSessionOutputRoute_LineOut           API_DEPRECATED("no longer supported", ios(5.0, 7.0), macCatalyst(14.0, 14.0)) API_UNAVAILABLE(macos)  __WATCHOS_PROHIBITED __TVOS_PROHIBITED;
+	extern const CFStringRef kAudioSessionOutputRoute_Headphones        API_DEPRECATED("no longer supported", ios(5.0, 7.0), macCatalyst(14.0, 14.0)) API_UNAVAILABLE(macos)  __WATCHOS_PROHIBITED __TVOS_PROHIBITED;
+	extern const CFStringRef kAudioSessionOutputRoute_BluetoothHFP      API_DEPRECATED("no longer supported", ios(5.0, 7.0), macCatalyst(14.0, 14.0)) API_UNAVAILABLE(macos)  __WATCHOS_PROHIBITED __TVOS_PROHIBITED;
+	extern const CFStringRef kAudioSessionOutputRoute_BluetoothA2DP     API_DEPRECATED("no longer supported", ios(5.0, 7.0), macCatalyst(14.0, 14.0)) API_UNAVAILABLE(macos)  __WATCHOS_PROHIBITED __TVOS_PROHIBITED;
+	extern const CFStringRef kAudioSessionOutputRoute_BuiltInReceiver   API_DEPRECATED("no longer supported", ios(5.0, 7.0), macCatalyst(14.0, 14.0)) API_UNAVAILABLE(macos)  __WATCHOS_PROHIBITED __TVOS_PROHIBITED;
+	extern const CFStringRef kAudioSessionOutputRoute_BuiltInSpeaker    API_DEPRECATED("no longer supported", ios(5.0, 7.0), macCatalyst(14.0, 14.0)) API_UNAVAILABLE(macos)  __WATCHOS_PROHIBITED __TVOS_PROHIBITED;
+	extern const CFStringRef kAudioSessionOutputRoute_USBAudio          API_DEPRECATED("no longer supported", ios(5.0, 7.0), macCatalyst(14.0, 14.0)) API_UNAVAILABLE(macos)  __WATCHOS_PROHIBITED __TVOS_PROHIBITED;
+	extern const CFStringRef kAudioSessionOutputRoute_HDMI              API_DEPRECATED("no longer supported", ios(5.0, 7.0), macCatalyst(14.0, 14.0)) API_UNAVAILABLE(macos)  __WATCHOS_PROHIBITED __TVOS_PROHIBITED;
+	extern const CFStringRef kAudioSessionOutputRoute_AirPlay           API_DEPRECATED("no longer supported", ios(5.0, 7.0), macCatalyst(14.0, 14.0)) API_UNAVAILABLE(macos)  __WATCHOS_PROHIBITED __TVOS_PROHIBITED;
+	
+    
+	// CFDictionary keys for kAudioSessionProperty_InputSources
+	extern const CFStringRef   kAudioSession_InputSourceKey_ID            API_DEPRECATED("no longer supported", ios(5.0, 7.0), macCatalyst(14.0, 14.0)) API_UNAVAILABLE(macos)  __WATCHOS_PROHIBITED __TVOS_PROHIBITED;
+	extern const CFStringRef   kAudioSession_InputSourceKey_Description   API_DEPRECATED("no longer supported", ios(5.0, 7.0), macCatalyst(14.0, 14.0)) API_UNAVAILABLE(macos)  __WATCHOS_PROHIBITED __TVOS_PROHIBITED;
+	
+	// CFDictionary keys for kAudioSessionProperty_OutputDestinations
+	extern const CFStringRef   kAudioSession_OutputDestinationKey_ID            API_DEPRECATED("no longer supported", ios(5.0, 7.0), macCatalyst(14.0, 14.0)) API_UNAVAILABLE(macos)  __WATCHOS_PROHIBITED __TVOS_PROHIBITED;
+	extern const CFStringRef   kAudioSession_OutputDestinationKey_Description   API_DEPRECATED("no longer supported", ios(5.0, 7.0), macCatalyst(14.0, 14.0)) API_UNAVAILABLE(macos)  __WATCHOS_PROHIBITED __TVOS_PROHIBITED;
+    
+    
+	//==================================================================================================
+#pragma mark    AudioSession interruption types for end interruption events
+	
+	/*!
+     @enum          AudioSession Interruption types
+     @abstract      When an app's AudioSessionInterruptionListener is called at the end of an interruption event,
+	 the app may query to see if it should resume audio or not.  The interruption type can be 
+	 obtained through the kAudioSessionProperty_InterruptionType, available in iOS 4.0 and
+	 greater.
+     @constant      kAudioSessionInterruptionType_ShouldResume 
+	 Indicates that the interruption was one where it is appropriate to resume playback
+	 at the conclusion of the interruption.  (e.g.: a phone call was rejected)
+     @constant      kAudioSessionInterruptionType_ShouldNotResume
+	 Indicates that the interruption was one where it is not appropriate to resume playback
+	 at the conclusion of the interruption.  (e.g.: interruption due to iPod playback)
+	 */
+	enum {  // typedef UInt32 AudioSessionInterruptionType
+		kAudioSessionInterruptionType_ShouldResume                      = 'irsm',
+		kAudioSessionInterruptionType_ShouldNotResume                   = '!rsm'
+	};
+	typedef UInt32 AudioSessionInterruptionType;	    
+	
+	//==================================================================================================
+#pragma mark    AudioSession mode values
+	/*!
+     @enum          AudioSession Modes
+     @abstract      Modes modify the audio category in order to introduce behavior that is tailored to the specific
+	 use of audio within an application.  Available in iOS 5.0 and greater.
+     @constant      kAudioSessionMode_Default 
+	 The default mode.
+     @constant      kAudioSessionMode_VoiceChat
+	 Only valid with kAudioSessionCategory_PlayAndRecord.  Appropriate for Voice Over IP
+	 (VOIP) applications.  Reduces the number of allowable audio routes to be only those
+	 that are appropriate for VOIP applications and may engage appropriate system-supplied
+	 signal processing.  Has the side effect of setting 
+	 kAudioSessionProperty_OverrideCategoryEnableBluetoothInput to true.
+     @constant      kAudioSessionMode_VideoRecording     
+	 Only valid with kAudioSessionCategory_PlayAndRecord or kAudioSessionCategory_RecordAudio.
+	 Modifies the audio routing options and may engage appropriate system-supplied signal processing.
+     @constant      kAudioSessionMode_Measurement
+	 Appropriate for applications that wish to minimize the effect of system-supplied signal
+	 processing for input and/or output audio signals.
+     @constant      kAudioSessionMode_GameChat
+	 Set by Game Kit on behalf of an application that uses a GKVoiceChat object; valid 
+	 only with the kAudioSessionCategory_PlayAndRecord category.
+	 Do not set this mode directly. If you need similar behavior and are not using
+	 a GKVoiceChat object, use the kAudioSessionMode_VoiceChat mode.
+	 */
+	enum { 
+		kAudioSessionMode_Default               = 'dflt',
+		kAudioSessionMode_VoiceChat             = 'vcct',
+		kAudioSessionMode_VideoRecording        = 'vrcd',
+		kAudioSessionMode_Measurement           = 'msmt',
+		kAudioSessionMode_GameChat              = 'gmct'
+	};
+	
+	//==================================================================================================
+#pragma mark    AudioSession Properties
+	
+	/*!
+	 @enum           AudioSession property codes
+	 @abstract       These are the property codes used with the AudioSession API.
+	 @constant       kAudioSessionProperty_PreferredHardwareSampleRate
+	 A Float64 indicating the preferred hardware sample rate for the AudioSession.
+	 The actual sample rate may be different
+	 @constant       kAudioSessionProperty_PreferredHardwareIOBufferDuration 
+	 A Float32 indicating the preferred hardware IO buffer duration in seconds.
+	 The actual IO buffer duration may be different
+	 @constant       kAudioSessionProperty_AudioCategory 
+	 A UInt32 value indicating the audio category for the AudioSession (see constants above).
+	 @constant       kAudioSessionProperty_AudioRouteChange 
+	 The value for this property is ONLY provided with the property changed callback. You 
+	 cannot get the value of this property (or set it).
+	 The property changed callback provides a CFDictionaryRef with keyed values:
+	 Key = kAudioSession_AudioRouteChangeKey_Reason; value is a CFNumberRef with one of the 
+	 reasons listed above.
+	 Key = kAudioSession_AudioRouteChangeKey_PreviousRouteDescription; value is a CFDictionaryRef containing
+	 information about the previous route.  This dictionary is of exactly the same format as the 
+	 dictionary associated with kAudioSessionProperty_AudioRouteDescription.  Available in iOS 5.0 or 
+	 greater.
+	 Key = kAudioSession_AudioRouteChangeKey_CurrentRouteDescription; value is a CFDictionaryRef containing
+	 information about the new route.  This dictionary is of exactly the same format as the 
+	 dictionary associated with kAudioSessionProperty_AudioRouteDescription.  Available in iOS 5.0 or 
+	 greater.
+	 @constant       kAudioSessionProperty_CurrentHardwareSampleRate 
+	 A Float64 indicating the current hardware sample rate
+	 @constant       kAudioSessionProperty_CurrentHardwareInputNumberChannels 
+	 A UInt32 indicating the current number of hardware input channels
+	 @constant       kAudioSessionProperty_CurrentHardwareOutputNumberChannels 
+	 A UInt32 indicating the current number of hardware output channels
+	 @constant       kAudioSessionProperty_CurrentHardwareOutputVolume 
+	 A Float32 indicating the current output volume
+	 @constant       kAudioSessionProperty_CurrentHardwareInputLatency 
+	 A Float32 indicating the current hardware input latency in seconds.
+	 @constant       kAudioSessionProperty_CurrentHardwareOutputLatency 
+	 A Float32 indicating the current hardware output latency in seconds.
+	 @constant       kAudioSessionProperty_CurrentHardwareIOBufferDuration 
+	 A Float32 indicating the current hardware IO buffer duration in seconds.
+	 @constant       kAudioSessionProperty_OtherAudioIsPlaying 
+	 A UInt32 with a value other than zero when someone else, typically the iPod application, 
+	 is playing audio
+	 @constant       kAudioSessionProperty_OverrideAudioRoute 
+	 A UInt32 with one of two values: kAudioSessionOverrideAudioRoute_None or 
+	 kAudioSessionOverrideAudioRoute_Speaker
+	 @constant       kAudioSessionProperty_AudioInputAvailable 
+	 A UInt32 with a value other than zero when audio input is available.
+	 Use this property, rather than the device model, to determine if audio input is available.
+	 A listener will notify you when audio input becomes available.  For instance, when a headset 
+	 is attached to the second generation iPod Touch, audio input becomes available via the wired 
+	 microphone. 
+	 @constant       kAudioSessionProperty_ServerDied
+	 Available with iOS 3.0 or greater
+	 The value for this property is ONLY provided with the property changed callback. You cannot get the 
+	 value of this property (or set it). The property changed callback notifies you that
+	 the audio server has died.
+	 @constant       kAudioSessionProperty_OtherMixableAudioShouldDuck
+	 Available with iOS 3.0 or greater
+	 If the current session category of an application allows mixing (iPod playback in the background 
+	 for example), then that other audio will be ducked when the current application makes any sound. 
+	 An example of this is the Nike app that does this as it provides periodic updates to its user (it 
+	 ducks any iPod music currently being played while it provides its status).
+	 This defaults to off (0). Note that the other audio will be ducked for as long as the current 
+	 session is active. 
+	 You will need to deactivate your audio session when you want full volume playback of the other audio.
+	 If your category is the Playback category and you have this set to its default (non-mixable), setting
+	 this value to on, will also make your category mixable with others
+	 (kAudioSessionProperty_OverrideCategoryMixWithOthers will be set to true)
+	 @constant       kAudioSessionProperty_OverrideCategoryMixWithOthers
+	 Available with iOS 3.0 or greater
+	 This allows an application to change the default behavior of some audio session categories with regards to 
+	 whether other applications can play while your session is active. The two typical cases are:
+	 (1) PlayAndRecord category
+	 this will default to false, but can be set to true. This would allow iPod to play in the background 
+	 while an app had both audio input and output enabled
+	 (2) MediaPlayback category
+	 this will default to false, but can be set to true. This would allow iPod to play in the background, 
+	 but an app will still be able to play regardless of the setting of the ringer switch 
+	 (3) Other categories
+	 this defaults to false and cannot be changed (that is, the mix with others setting of these categories 
+	 cannot be overridden 
+	 An application must be prepared for setting this property to fail as behaviour may change in future releases. 
+	 If an application changes their category, they should reassert the override (it is not sticky across 
+	 category changes)
+	 @constant       kAudioSessionProperty_OverrideCategoryDefaultToSpeaker
+	 Available with iOS 3.1 or greater
+	 This allows an application to change the default behaviour of some audio session categories with regards to 
+	 the audio route. The current category behavior is:
+	 (1) PlayAndRecord category
+	 this will default to false, but can be set to true. this will route to Speaker (instead of Receiver) 
+	 when no other audio route is connected.
+	 (2) Other categories
+	 this defaults to false and cannot be changed (that is, the default to speaker setting of these 
+	 categories cannot be overridden 
+	 An application must be prepared for setting this property to fail as behaviour may change in future releases. 
+	 If an application changes their category, they should reassert the override (it is not sticky across category changes)
+	 @constant       kAudioSessionProperty_OverrideCategoryEnableBluetoothInput
+	 Available with iOS 3.1 or greater
+	 This allows an application to change the default behaviour of some audio session categories with regards to showing 
+	 bluetooth devices as available routes. The current category behavior is:
+	 (1) PlayAndRecord category
+	 this will default to false, but can be set to true. This will allow a paired bluetooth device to show up as 
+	 an available route for input, while playing through the category-appropriate output
+	 (2) Record category
+	 this will default to false, but can be set to true. This will allow a paired bluetooth device to show up 
+	 as an available route for input 
+	 (3) Other categories
+	 this defaults to false and cannot be changed (that is, enabling bluetooth for input in these categories is 
+	 not allowed) 
+	 An application must be prepared for setting this property to fail as behaviour may change in future releases. 
+	 If an application changes their category, they should reassert the override (it is not sticky across category changes)
+     @constant       kAudioSessionProperty_InterruptionType
+	 Available with iOS 4.0 or greater
+	 This is a read-only property that gives the type of the end interruption event.  Media playback apps (i.e., 
+	 those apps that have a "play" button), may use this property as a guideline for when to resume playing after an 
+	 interruption ends.  Apps without a "play" button, (e.g., games) should always resume audio playback when the 
+	 interruption ends.  This property is only valid within the scope of the client app's AudioSessionInterruptionListener 
+	 callback and only valid for the AudioSessionEndInterruption event.  Attempting to read the property at any other 
+	 time is invalid.  
+	 @constant       kAudioSessionProperty_Mode
+	 Available with iOS 5.0 or greater
+	 A UInt32 value that specifies the mode to be combined with the Audio Category.  See AudioSession mode 
+	 values defined above.
+	 @constant       kAudioSessionProperty_InputSources
+	 Available with iOS 5.0 or greater
+	 For use with certain accessories, such as some USB audio devices, that support input source selection.  
+	 If the attached accessory supports source selection, provides a description of the available sources.
+	 Not to be confused with kAudioSessionProperty_AudioRouteDescription, which provides a description
+	 of the current audio route.  
+	 A CFArray of CFDictionaries with the keys listed below.  If no input sources are 
+	 available, a valid CFArray with 0 entries will be returned by a get operation.
+	 Key = kAudioSession_InputSourceKey_ID; value is a CFNumberRef representing a system-defined identifier
+	 for the input source.  This is the identifier to be used when setting the input source.  
+	 Key = kAudioSession_InputSourceKey_Description; value is a CFStringRef description of the input source 
+	 suitable for displaying in a user interface.  Examples: "Internal Mic", "External Mic", 
+	 "Ext 48V Mic", "Instrument", "External Line Connector"
+	 @constant       kAudioSessionProperty_OutputDestinations
+	 Available with iOS 5.0 or greater
+	 For use with certain accessories, such as some USB audio devices, that support output destination selection.  
+	 If the attached accessory supports destination selection, provides a description of the available destinations.
+	 Not to be confused with kAudioSessionProperty_AudioRouteDescription, which provides a description
+	 of the current audio route. 
+	 A CFArray of CFDictionaries with the keys listed below.  If no output destinations are 
+	 available, a valid CFArray with 0 entries will be returned by a get operation.
+	 Key = kAudioSession_OutputDestinationKey_ID; value is a CFNumberRef representing a system-defined identifier
+	 for the output destination.  This is the identifier to be used when setting the destination.
+	 Key = kAudioSession_OutputDestinationKey_Description; value is a CFStringRef description of the output 
+	 destination suitable for displaying in a user interface. 
+	 @constant       kAudioSessionProperty_InputSource
+	 Available with iOS 5.0 or greater
+	 For use with certain accessories, such as some USB audio devices, that support input source selection. 
+	 A CFNumberRef value that specifies the input source to be selected.  The value must be one of the 
+	 IDs provided by the kAudioSession_InputSourceKey_ID as part of the data associated with 
+	 kAudioSessionProperty_InputSources.
+	 @constant       kAudioSessionProperty_OutputDestination
+	 Available with iOS 5.0 or greater
+	 For use with certain accessories, such as some USB audio devices, that support output destination selection.
+	 A CFNumberRef value that specifies the output destination to be selected.  The value must be one 
+	 of the IDs provided by the kAudioSession_OutputDestinationKey_ID as part of the data associated with
+	 kAudioSessionProperty_OutputDestinations.
+	 @constant       kAudioSessionProperty_InputGainAvailable
+	 Available with iOS 5.0 or greater
+	 A UInt32 with a value other than zero when audio input gain is available.  Some inputs may not 
+	 provide the ability to set the input gain, so check this value before attempting to set input gain.
+	 @constant       kAudioSessionProperty_InputGainScalar
+	 Available with iOS 5.0 or greater
+	 A Float32 value defined over the range [0.0, 1.0], with 0.0 corresponding to the lowest analog 
+	 gain setting and 1.0 corresponding to the highest analog gain setting.  Attempting to set values
+	 outside of the defined range will result in the value being "clamped" to a valid input.  This is 
+	 a global input gain setting that applies to the current input source for the entire system.  
+	 When no applications are using the input gain control, the system will restore the default input
+	 gain setting for the input source.  Note that some audio accessories, such as USB devices, may 
+	 not have a default value.  This property is only valid if kAudioSessionProperty_InputGainAvailable
+	 is true.  Note that route change events represent substantive changes to the audio system. Input 
+	 gain settings are not guaranteed to persist across route changes. Application code should be aware
+	 that route change events can (and likely will) cause a change to input gain settings, and so should
+	 be prepared to reassess the state of input gain after the new route is established.
+	 @constant       kAudioSessionProperty_AudioRouteDescription 
+	 Available with iOS 5.0 or greater
+	 A CFDictionaryRef with information about the current audio route; keyed values:
+	 Key = kAudioSession_AudioRouteKey_Inputs; value is a CFArray of CFDictionaries with information about the 
+	 inputs utilitized in the current audio route.  
+	 Key = kAudioSession_AudioRouteKey_Outputs; value is a CFArray of CFDictionaries with information about the 
+	 outputs utilitized in the current audio route.
+	 Both kAudioSession_AudioRouteKey_Inputs and kAudioSession_AudioRouteKey_Outputs return a CFArray of
+	 CFDictionaries with Key = kAudioSession_AudioRouteKey_Type; value is a CFString corresponding
+	 to the input or output types documented above.
+	 */
+	enum { // typedef UInt32 AudioSessionPropertyID
+		kAudioSessionProperty_PreferredHardwareSampleRate           = 'hwsr',   // Float64          (get/set)
+		kAudioSessionProperty_PreferredHardwareIOBufferDuration     = 'iobd',   // Float32          (get/set)
+		kAudioSessionProperty_AudioCategory                         = 'acat',   // UInt32           (get/set)
+		kAudioSessionProperty_AudioRouteChange                      = 'roch',   // CFDictionaryRef  (property listener)
+		kAudioSessionProperty_CurrentHardwareSampleRate             = 'chsr',   // Float64          (get only)
+		kAudioSessionProperty_CurrentHardwareInputNumberChannels    = 'chic',   // UInt32           (get only/property listener)
+		kAudioSessionProperty_CurrentHardwareOutputNumberChannels   = 'choc',   // UInt32           (get only/property listener)
+		kAudioSessionProperty_CurrentHardwareOutputVolume           = 'chov',   // Float32          (get only/property listener)
+		kAudioSessionProperty_CurrentHardwareInputLatency           = 'cilt',   // Float32          (get only)
+		kAudioSessionProperty_CurrentHardwareOutputLatency          = 'colt',   // Float32          (get only)
+		kAudioSessionProperty_CurrentHardwareIOBufferDuration       = 'chbd',   // Float32          (get only)
+		kAudioSessionProperty_OtherAudioIsPlaying                   = 'othr',   // UInt32           (get only)
+		kAudioSessionProperty_OverrideAudioRoute                    = 'ovrd',   // UInt32           (set only)
+		kAudioSessionProperty_AudioInputAvailable                   = 'aiav',   // UInt32           (get only/property listener)
+		kAudioSessionProperty_ServerDied                            = 'died',   // UInt32           (property listener)
+		kAudioSessionProperty_OtherMixableAudioShouldDuck           = 'duck',   // UInt32           (get/set)
+		kAudioSessionProperty_OverrideCategoryMixWithOthers         = 'cmix',   // UInt32           (get, some set)
+		kAudioSessionProperty_OverrideCategoryDefaultToSpeaker      = 'cspk',   // UInt32           (get, some set)
+		kAudioSessionProperty_OverrideCategoryEnableBluetoothInput  = 'cblu',   // UInt32           (get, some set)
+		kAudioSessionProperty_InterruptionType                      = 'type',   // UInt32           (get only)
+		kAudioSessionProperty_Mode                                  = 'mode',   // UInt32           (get/set)
+		kAudioSessionProperty_InputSources                          = 'srcs',   // CFArrayRef       (get only/property listener)
+		kAudioSessionProperty_OutputDestinations                    = 'dsts',   // CFArrayRef       (get only/property listener)
+		kAudioSessionProperty_InputSource                           = 'isrc',   // CFNumberRef      (get/set)
+		kAudioSessionProperty_OutputDestination                     = 'odst',   // CFNumberRef      (get/set)
+		kAudioSessionProperty_InputGainAvailable                    = 'igav',   // UInt32           (get only/property listener)
+		kAudioSessionProperty_InputGainScalar                       = 'igsc',   // Float32          (get/set/property listener)
+		kAudioSessionProperty_AudioRouteDescription                 = 'crar'   // CFDictionaryRef  (get only)
+	};
+    
+	//==================================================================================================
+#pragma mark -
+#pragma mark Callbacks
+	/*!
+	 @typedef        AudioSessionInterruptionListener
+	 @abstract       A function to be called when an interruption begins or ends.
+	 @discussion     AudioSessionInterruptionListener has to be provided by client applications in the
+	 AudioSessionInitialize function.  It will be called when an interruption begins or ends.
+	 @param          inClientData
+	 The client user data to use when calling the listener.
+	 @param          inInterruptionState
+	 Indicates if the interruption begins (kAudioSessionBeginInterruption)
+	 or ends (kAudioSessionEndInterruption)
+	 */
+	typedef void (*AudioSessionInterruptionListener)(
+													 void *                  inClientData,
+													 UInt32                  inInterruptionState);
+	
+	/*!
+	 @typedef        AudioSessionPropertyListener
+	 @abstract       A function to be executed when a property changes.
+	 @discussion     AudioSessionPropertyListener may be provided by client application to be
+	 called when a property changes.
+	 @param          inClientData
+	 The client user data to use when calling the listener.
+	 @param          inID
+	 The AudioSession property that changed
+	 @param          inDataSize
+	 The size of the payload
+	 @param          inData
+	 The payload of the property that changed (see data type for each property)
+	 */
+	typedef void (*AudioSessionPropertyListener)(
+												 void *                  inClientData,
+												 AudioSessionPropertyID	inID,
+												 UInt32                  inDataSize,
+												 const void *            inData);
+	
+	//==================================================================================================
+#pragma mark -
+#pragma mark    AudioSession Functions
+	
+	/*!
+	 @functiongroup  AudioSession
+	 */
+	
+	/*!
+	 @function       AudioSessionInitialize
+	 @abstract       Initialize the AudioSession.
+	 @discussion     This function has to be called once before calling any other
+	 AudioSession functions.
+	 @param          inRunLoop
+	 A CFRunLoopRef indicating the desired run loop the interruption routine should
+	 be run on. Pass NULL to use the main run loop.
+	 @param          inRunLoopMode
+	 A CFStringRef indicating the run loop mode for the runloop where the
+	 completion routine will be executed. Pass NULL to use kCFRunLoopDefaultMode.
+	 @param          inInterruptionListener
+	 An AudioSessionInterruptionListener to be called when the AudioSession
+	 is interrupted.
+	 @param          inClientData
+	 The client user data to use when calling the interruption listener.
+	 */
+	extern OSStatus
+	AudioSessionInitialize(             CFRunLoopRef                        inRunLoop, 
+						   CFStringRef                         inRunLoopMode, 
+						   AudioSessionInterruptionListener    inInterruptionListener, 
+						   void                                *inClientData)              
+	API_DEPRECATED("no longer supported", ios(2.0, 7.0), macCatalyst(14.0, 14.0)) API_UNAVAILABLE(macos) __WATCHOS_PROHIBITED __TVOS_PROHIBITED;
+	
+	/*!
+	 @function       AudioSessionSetActive
+	 @abstract       Activate or deactivate the AudioSession.
+	 @discussion     Call this function with active set to true to activate this AudioSession (interrupt
+	 the currently active AudioSession).
+	 Call this function with active set to false to deactivate this AudioSession (allow
+	 another interrupted AudioSession to resume).
+	 When active is true this call may fail if the currently active AudioSession has a higher priority.
+	 @param          active
+	 A Boolean indicating if you want to make this AudioSession active or inactive.
+	 */
+	extern OSStatus
+	AudioSessionSetActive(              Boolean                             active)                     
+	API_DEPRECATED("no longer supported", ios(2.0, 7.0), macCatalyst(14.0, 14.0)) API_UNAVAILABLE(macos) __WATCHOS_PROHIBITED __TVOS_PROHIBITED;
+	
+	//==================================================================================================
+#pragma mark    AudioSessionActivationFlags for AudioSessionSetActiveWithFlags
+    
+	/*!
+	 @enum           Flags for AudioSessionSetActiveWithFlags
+	 @abstract       These are valid bitmap flags that may be combined and passed to AudioSessionSetActiveWithFlags
+	 to refine this routine's behavior.
+	 @constant       kAudioSessionSetActiveFlag_NotifyOthersOnDeactivation
+	 Notify an interrupted app that the interruption has ended and it may resume playback. Only
+	 valid on session deactivation.
+	 */
+	enum {
+		kAudioSessionSetActiveFlag_NotifyOthersOnDeactivation       = (1 << 0)  //  0x01
+	};
+    
+	/*!
+	 @function       AudioSessionSetActiveWithFlags
+	 @abstract       Same functionality as AudioSessionSetActive, with an additional flags parameter for 
+	 refining behavior.
+	 @discussion     Call this function with active set to true to activate this AudioSession (interrupt
+	 the currently active AudioSession).
+	 Call this function with active set to false to deactivate this AudioSession (allow
+	 another interrupted AudioSession to resume).
+	 Pass in one or more flags to refine the behavior during activation or deactivation.
+	 When active is true this call may fail if the currently active AudioSession has a 
+	 higher priority.
+	 @param          active
+	 A Boolean indicating if you want to make this AudioSession active or inactive.
+	 @param          inFlags
+	 A bitmap containing one or more flags from the AudioSessionActivationFlags enum.
+	 */
+	extern OSStatus
+	AudioSessionSetActiveWithFlags(     Boolean                             active,
+								   UInt32                              inFlags)                    
+	API_DEPRECATED("no longer supported", ios(4.0, 7.0), macCatalyst(14.0, 14.0)) API_UNAVAILABLE(macos) __WATCHOS_PROHIBITED __TVOS_PROHIBITED;
+	
+	/*!
+	 @function       AudioSessionGetProperty
+	 @abstract       Get the value of a property.
+	 @discussion     This function can be called to get the value for a property of the AudioSession.
+	 Valid properties are listed in an enum above.
+	 @param          inID
+	 The AudioSessionPropertyID for which we want to get the value.
+	 @param          ioDataSize
+	 The size of the data payload.
+	 On entry it should contain the size of the memory pointed to by outData.
+	 On exit it will contain the actual size of the data.
+	 @param          outData
+	 The data for the property will be copied here.
+	 @return         kAudioSessionNoError if the operation was successful.  If the property is a
+	 write-only property or only available by way of property listeners, 
+	 kAudioSessionUnsupportedPropertyError will be returned.  Other error codes 
+	 listed under AudioSession Error Constants also apply to this function.
+	 */
+	extern OSStatus
+	AudioSessionGetProperty(            AudioSessionPropertyID              inID,
+							UInt32                              *ioDataSize,
+							void                                *outData)                   
+	API_DEPRECATED("no longer supported", ios(2.0, 7.0), macCatalyst(14.0, 14.0)) API_UNAVAILABLE(macos) __WATCHOS_PROHIBITED __TVOS_PROHIBITED;
+	
+	/*!
+	 @function       AudioSessionSetProperty
+	 @abstract       Set the value of a property.
+	 @discussion     This function can be called to set the value for a property of the AudioSession.
+	 Valid properties are listed in an enum above.
+	 @param          inID
+	 The AudioSessionPropertyID for which we want to set the value.
+	 @param          inDataSize
+	 The size of the data payload.
+	 @param          inData
+	 The data for the property we want to set.
+	 @return         kAudioSessionNoError if the operation was successful.  If the property is a
+	 read-only property or an invalid property value is passed in, 
+	 kAudioSessionUnsupportedPropertyError will be returned.  Other error codes 
+	 listed under AudioSession Error Constants also apply to 
+	 this function.
+	 */
+	extern OSStatus
+	AudioSessionSetProperty(            AudioSessionPropertyID              inID,
+							UInt32                              inDataSize,
+							const void                          *inData)                    
+	API_DEPRECATED("no longer supported", ios(2.0, 7.0), macCatalyst(14.0, 14.0)) API_UNAVAILABLE(macos) __WATCHOS_PROHIBITED __TVOS_PROHIBITED;
+	
+	/*!
+	 @function       AudioSessionGetPropertySize
+	 @abstract       Get the size of the payload for a property.
+	 @discussion     This function can be called to get the size for the payload of a property.
+	 Valid properties are listed in an enum above.
+	 @param          inID
+	 The AudioSessionPropertyID for which we want to get the size of the payload.
+	 @param          outDataSize
+	 The size of the data payload will be copied here.
+	 */
+	extern OSStatus
+	AudioSessionGetPropertySize(        AudioSessionPropertyID              inID,
+								UInt32                              *outDataSize)               
+	API_DEPRECATED("no longer supported", ios(2.0, 7.0), macCatalyst(14.0, 14.0)) API_UNAVAILABLE(macos) __WATCHOS_PROHIBITED __TVOS_PROHIBITED;
+	
+	/*!
+	 @function       AudioSessionAddPropertyListener
+	 @abstract       Add a property listener.
+	 @discussion     This function can be used to add a listener to be called when a property changes.
+	 If a listener and user data already exist for this property, they will be replaced.
+	 Valid properties are listed above.
+	 @param          inID
+	 The AudioSessionPropertyID for which we want to set a listener.
+	 @param          inProc
+	 The listener to be called when the property changes.
+	 @param          inClientData
+	 The client user data to use when calling the listener.
+	 @return         kAudioSessionNoError if the operation was successful.  If the property does
+	 not support listeners, kAudioSessionUnsupportedPropertyError will be returned.  
+	 Other error codes listed under AudioSession Error Constants also apply to 
+	 this function.
+	 */
+	extern OSStatus
+	AudioSessionAddPropertyListener(    AudioSessionPropertyID              inID,
+                                    AudioSessionPropertyListener        inProc,
+                                    void                                *inClientData)              
+	API_DEPRECATED("no longer supported", ios(2.0, 7.0), macCatalyst(14.0, 14.0)) API_UNAVAILABLE(macos) __WATCHOS_PROHIBITED __TVOS_PROHIBITED;
+	
+	/*!
+	 @function       AudioSessionRemovePropertyListener
+	 @abstract       see AudioSessionRemovePropertyListenerWithUserData
+	 @discussion     see AudioSessionRemovePropertyListenerWithUserData
+	 */
+	extern OSStatus
+	AudioSessionRemovePropertyListener(	AudioSessionPropertyID          inID)                           
+	API_DEPRECATED("no longer supported", ios(2.0, 2.0), macCatalyst(14.0, 14.0)) API_UNAVAILABLE(macos) __WATCHOS_PROHIBITED __TVOS_PROHIBITED;
+	
+	/*!
+	 @function       AudioSessionRemovePropertyListener
+	 @abstract       Remove a property listener.
+	 @discussion     This function can be called to remove the listener for a property. The caller
+	 provides the same proc and user data that was used to add the listener. This ensures
+	 that there can be more than one listener established for a given property ID,
+	 and each listener can be removed as requested.
+	 Valid properties are listed above.
+	 @param          inID
+	 The AudioSessionPropertyID for which we want to remove the listener.
+	 @param          inProc
+	 The proc that was used to add the listener that needs to be removed.
+	 @param          inClientData
+	 The client data that was used to add the listener that needs to be removed.
+	 @return         kAudioSessionNoError if the operation was successful.  If the property does
+	 not support listeners, kAudioSessionUnsupportedPropertyError will be returned.  
+	 Other error codes listed under AudioSession Error Constants also apply to 
+	 this function.
+	 */
+	extern OSStatus
+	AudioSessionRemovePropertyListenerWithUserData(	AudioSessionPropertyID          inID,
+												   AudioSessionPropertyListener    inProc,
+												   void                            *inClientData)              
+	API_DEPRECATED("no longer supported", ios(2.1, 7.0), macCatalyst(14.0, 14.0)) API_UNAVAILABLE(macos) __WATCHOS_PROHIBITED __TVOS_PROHIBITED;
+	
+#pragma mark -
+#pragma mark Deprecated
+	
+	/*!
+	 @enum           AudioSession audio categories states
+	 @abstract       These two session categories are deprecated in iOS 3.0 or later
+	 @constant       kAudioSessionCategory_UserInterfaceSoundEffects
+	 use kAudioSessionCategory_AmbientSound
+	 @constant       kAudioSessionCategory_LiveAudio 
+	 use kAudioSessionCategory_MediaPlayback
+	 */
+	enum {
+		kAudioSessionCategory_UserInterfaceSoundEffects  = 'uifx',
+		kAudioSessionCategory_LiveAudio                  = 'live'
+	};
+	
+	/*!
+	 @enum           AudioSession audio categories states
+	 @abstract       Deprecated AudioSession properties
+	 @constant       kAudioSessionProperty_AudioRoute 
+	 Deprecated in iOS 5.0; Use kAudioSessionProperty_AudioRouteDescription 
+	 */
+	enum {
+		kAudioSessionProperty_AudioRoute                            = 'rout',   // CFStringRef      (get only)        
+	};
+	
+	// deprecated dictionary keys
+    
+	// Deprecated in iOS 5.0; Use kAudioSession_AudioRouteChangeKey_PreviousRouteDescription instead    
+#define kAudioSession_AudioRouteChangeKey_OldRoute  "OutputDeviceDidChange_OldRoute"
+	//==================================================================================================
+
+#ifdef __cplusplus
+}
+#endif
+
+#endif /* __AudioSession_h__ */
+
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AudioToolbox.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AudioToolbox.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AudioToolbox.h	2020-03-06 13:49:11.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AudioToolbox.h	2020-06-18 10:48:07.000000000 -0400
@@ -27,6 +27,7 @@
 #include <AudioToolbox/AudioServices.h>
 #include <AudioToolbox/AudioUnitParameters.h>
 #include <AudioToolbox/AudioUnitProperties.h>
+#include <AudioToolbox/AudioWorkInterval.h>
 #include <AudioToolbox/CAFFile.h>
 #include <AudioToolbox/CAShow.h>
 #include <AudioToolbox/ExtendedAudioFile.h>
@@ -48,6 +49,10 @@
 	#import <AudioToolbox/AUParameters.h>
 #endif
 
+#if TARGET_OS_OSX || TARGET_OS_IOS
+	#include <AudioToolbox/AudioSession.h>
+#endif
+
 /*!	@mainpage
 
 	@section section_intro			Introduction
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AudioUnitParameters.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AudioUnitParameters.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AudioUnitParameters.h	2020-03-06 13:50:48.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AudioUnitParameters.h	2020-06-18 10:46:36.000000000 -0400
@@ -103,7 +103,7 @@
     kSpatialMixerParam_Azimuth		= 0,
     
     // Input, Degrees, -90->90, 0
-    kSpatialMixerParam_Elevation		= 1,
+    kSpatialMixerParam_Elevation	= 1,
     
     // Input, Metres, 0->10000, 0
     kSpatialMixerParam_Distance		= 2,
@@ -137,7 +137,16 @@
     // Input, Lowpass filter attenuation at 5KHz :		decibels -100.0dB -> 0.0dB, 0.0dB
     // smaller values make direct sound more muffled; a value of 0.0 indicates no filtering
     // Obstruction is a filter applied to the "direct" part of the sound (so is post reverb send)
-    kSpatialMixerParam_ObstructionAttenuation = 11
+    kSpatialMixerParam_ObstructionAttenuation = 11,
+    
+    // Global, Degrees, -180->180, 0
+    kSpatialMixerParam_HeadYaw        = 19,
+    
+    // Global, Degrees, -90->90, 0
+    kSpatialMixerParam_HeadPitch      = 20,
+    
+    // Global, Degrees, -180->180, 0
+    kSpatialMixerParam_HeadRoll       = 21
 };
     
 // Reverb parameters applicable to AUSpatialMixer
@@ -540,6 +549,12 @@
 	kDelayParam_LopassCutoff	 		= 3
 };
 
+// Parameters for the AUSampleDelay unit
+CF_ENUM(AudioUnitParameterID) {
+		// Global, Samples, 0->(SampleRate), 0
+	kSampleDelayParam_DelayFrames 		= 0
+};
+
 // Parameters for the AUNBandEQ unit
 // Note that the parameter IDs listed correspond to band 0 (zero) of the unit. The parameter IDs for
 // higher bands can be obtained by adding the zero-indexed band number to the corresponding band 0
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AudioUnitProperties.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AudioUnitProperties.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AudioUnitProperties.h	2020-05-02 22:39:08.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AudioUnitProperties.h	2020-06-18 10:42:45.000000000 -0400
@@ -52,6 +52,7 @@
 #define AudioToolbox_AudioUnitProperties_h
 
 #include <AudioToolbox/AUComponent.h>
+#include <os/workgroup.h>
 
 CF_ASSUME_NONNULL_BEGIN
 
@@ -746,12 +747,24 @@
 						parameters, via this property. The size of the array passed to
 						AudioUnitGetProperty controls the number of AudioUnitParameter values
 						returned.
+
     @constant       kAudioUnitProperty_SupportsMPE
                         Scope:          Global
                         Value Type:     UInt32
                         Access:         read
                         
                         Indicates whether an audio unit supports Multi-dimensional Polyphonic Expression.
+
+	@constant		kAudioUnitProperty_RenderContextObserver
+						Scope:			Global
+						Value Type:		AURenderContextObserver
+						Access:			read-only
+						
+						Audio Units which create auxiliary realtime rendering threads should
+						implement this property to return a block which will be called by the OS
+						when the render context changes. Audio Unit hosts must not attempt to
+						interact with the AudioUnit through this block; it is for the exclusive use
+						of the OS.
 */
 CF_ENUM(AudioUnitPropertyID)
 {
@@ -797,7 +810,9 @@
 	kAudioUnitProperty_RequestViewController		= 56,
 	kAudioUnitProperty_ParametersForOverview		= 57,
 	kAudioUnitProperty_SupportsMPE					= 58,
-
+	kAudioUnitProperty_RenderContextObserver
+		__SWIFT_UNAVAILABLE_MSG("Swift is not supported for use with audio realtime threads")
+													= 60,
 #if !TARGET_OS_IPHONE
 	kAudioUnitProperty_FastDispatch					= 5,
 	kAudioUnitProperty_SetExternalBuffer			= 15,
@@ -902,38 +917,42 @@
     @var            destInputNumber
 						The destination audio unit's input element to be used in the connection						
 */
-typedef struct AudioUnitConnection {
+struct AudioUnitConnection {
 	AudioUnit __nullable	sourceAudioUnit;
 	UInt32					sourceOutputNumber;
 	UInt32					destInputNumber;
-} AudioUnitConnection;
+};
+typedef struct AudioUnitConnection AudioUnitConnection;
 
 /*!
 	@struct			AUChannelInfo
 	@abstract		Define an audio unit's channel handling capabilities
 */
-typedef struct AUChannelInfo {
+struct AUChannelInfo {
 	SInt16		inChannels;
 	SInt16		outChannels;
-} AUChannelInfo;
+};
+typedef struct AUChannelInfo AUChannelInfo;
 
 /*!
 	@struct			AudioUnitExternalBuffer
 	@abstract		Allow a host to tell an audio unit to use the provided memory for its input callback
 */
-typedef struct AudioUnitExternalBuffer {
+struct AudioUnitExternalBuffer {
 	Byte *		buffer;
 	UInt32		size;
-} AudioUnitExternalBuffer;
+};
+typedef struct AudioUnitExternalBuffer AudioUnitExternalBuffer;
 
 /*!
 	@struct			AURenderCallbackStruct
 	@abstract		Used by a host when registering a callback with the audio unit to provide input
 */
-typedef struct AURenderCallbackStruct {
+struct AURenderCallbackStruct {
 	AURenderCallback __nullable	inputProc;
 	void * __nullable			inputProcRefCon;
-} AURenderCallbackStruct;
+};
+typedef struct AURenderCallbackStruct AURenderCallbackStruct;
 
 /*!
 	@struct			AUPreset
@@ -944,10 +963,11 @@
 	@var  			presetName
 						If a factory preset, the name of the specified factory preset
 */
-typedef struct AUPreset {
+struct AUPreset {
 	SInt32					presetNumber;
 	CFStringRef	__nullable	presetName;
-} AUPreset;
+};
+typedef struct AUPreset AUPreset;
 
 /*!
 	@enum			RenderQuality
@@ -984,11 +1004,11 @@
 					If fewer than kNumberOfResponseFrequencies are needed, then the first unused bin should be marked with 
 					a negative frequency.
 */
-typedef struct AudioUnitFrequencyResponseBin
-{
+struct AudioUnitFrequencyResponseBin {
 	Float64		mFrequency;
 	Float64		mMagnitude;
-} AudioUnitFrequencyResponseBin;
+};
+typedef struct AudioUnitFrequencyResponseBin AudioUnitFrequencyResponseBin;
 
 /*!
 	@typedef		HostCallback_GetBeatAndTempo
@@ -1109,23 +1129,25 @@
 	@discussion
 		Any callback can be NULL.
 */
-typedef struct HostCallbackInfo {
+struct HostCallbackInfo {
 	void * __nullable									hostUserData;
 	HostCallback_GetBeatAndTempo __nullable				beatAndTempoProc;
     HostCallback_GetMusicalTimeLocation __nullable		musicalTimeLocationProc;
 	HostCallback_GetTransportState __nullable			transportStateProc;
 	HostCallback_GetTransportState2 __nullable			transportStateProc2;
-} HostCallbackInfo;
+};
+typedef struct HostCallbackInfo HostCallbackInfo;
 
 /*!
 	@struct			AUDependentParameter
 	@abstract		Used to represent a dependent parameter that can change as a result of its parent meta-parameter
 					changing
 */
-typedef struct AUDependentParameter {
+struct AUDependentParameter {
 	AudioUnitScope			mScope;
 	AudioUnitParameterID	mParameterID;
-} AUDependentParameter;
+};
+typedef struct AUDependentParameter AUDependentParameter;
 
 
 #if !TARGET_OS_IPHONE
@@ -1137,19 +1159,21 @@
 	@var  			mCocoaAUViewClass
 						Contains the names of the classes that implements the required protocol (AUCocoaUIBase). This class is a view factory that creates the NSView object that is the AudioUnit view.
 */
-typedef struct AudioUnitCocoaViewInfo {
+struct AudioUnitCocoaViewInfo {
 	CFURLRef	mCocoaAUViewBundleLocation;
 	CFStringRef	__nonnull mCocoaAUViewClass[1];
-} AudioUnitCocoaViewInfo;
+};
+typedef struct AudioUnitCocoaViewInfo AudioUnitCocoaViewInfo;
 
 /*!
 	@struct			AUHostVersionIdentifier
 	@abstract		Used to describe the name and version of the audio unit's host
 */
-typedef struct AUHostVersionIdentifier {
+struct AUHostVersionIdentifier {
 	CFStringRef 		hostName;	
 	UInt32				hostVersion;
-} AUHostVersionIdentifier;
+};
+typedef struct AUHostVersionIdentifier AUHostVersionIdentifier;
 #endif //!TARGET_OS_IPHONE
 
 /*!
@@ -1173,20 +1197,22 @@
 	@abstract		Set by host application to provide the callback and user data for an audio 
 					unit that provides MIDI output
 */
-typedef struct AUMIDIOutputCallbackStruct {
+struct AUMIDIOutputCallbackStruct {
 	AUMIDIOutputCallback	midiOutputCallback;
 	void * __nullable		userData;
-} AUMIDIOutputCallbackStruct;
+};
+typedef struct AUMIDIOutputCallbackStruct AUMIDIOutputCallbackStruct;
 
 /*!
 	@struct			AUInputSamplesInOutputCallbackStruct
 	@abstract		Used by a host when registering a callback with an audio unit, to provide 
 					input-to-output samples mapping
 */
-typedef struct AUInputSamplesInOutputCallbackStruct {
+struct AUInputSamplesInOutputCallbackStruct {
 	AUInputSamplesInOutputCallback		inputToOutputCallback;
 	void * __nullable					userData;
-} AUInputSamplesInOutputCallbackStruct;
+};
+typedef struct AUInputSamplesInOutputCallbackStruct AUInputSamplesInOutputCallbackStruct;
 
 
 /*!
@@ -1198,12 +1224,50 @@
 	@var  			historyDurationInSeconds
 						This is the duration in seconds of history that should be plotted.
 */
-typedef struct AudioUnitParameterHistoryInfo
-{
+struct AudioUnitParameterHistoryInfo {
 	Float32		updatesPerSecond;
 	Float32		historyDurationInSeconds;
-} AudioUnitParameterHistoryInfo;
+};
+typedef struct AudioUnitParameterHistoryInfo AudioUnitParameterHistoryInfo;
+
+/*!
+	@struct			AudioUnitRenderContext
+	@abstract		Informs an AudioUnit of the thread context in which it is about to be rendered.
+	
+	See AURenderContextObserver.
+*/
+struct AudioUnitRenderContext {
+	os_workgroup_t __nullable		workgroup;
+	uint32_t						reserved[6]; // must be zero
+} __SWIFT_UNAVAILABLE_MSG("Swift is not supported for use with audio realtime threads");
+
+typedef struct AudioUnitRenderContext AudioUnitRenderContext
+	__SWIFT_UNAVAILABLE_MSG("Swift is not supported for use with audio realtime threads");
+
+/*!
+	@typedef	AURenderContextObserver
+	@brief		Block which is called to inform an audio unit of the next render cycle's thread
+				context.
+
+	If an Audio Unit auxiliary rendering thread has realtime priority, and it operates in parallel
+	with the thread calling AudioUnitRender (v2) or AUAudioUnit.internalRenderBlock (v3), then the
+	plug-in should implement kAudioUnitProperty_RenderContextObserver (v2) or
+	AUAudioUnit.renderContextObserver (v3), to return a block with this signature.
+
+	The system will fetch and cache this block (if implemented) when the Audio Unit is opened. It
+	will call the block from the render thread, immediately before any render request which is in a
+	context (workgroup) differing from the previous one.
+	
+	In this block, the plug-in should prepare any realtime auxiliary rendering threads operating in
+	parallel with the render request to leave the workgroup they previously joined, if any, and join
+	the new workgroup, if non-null. The new workgroup may be null in the case of a non-realtime
+	render context, or a realtime thread which is not part of any workgroup. See
+	os_workgroup_join() and os_workgroup_leave() 
 
+	For further background, see <AudioToolbox/AudioWorkInterval.h>.
+*/
+typedef void (^AURenderContextObserver)(const AudioUnitRenderContext *context)
+	__SWIFT_UNAVAILABLE_MSG("Swift is not supported for use with audio realtime threads");
 
 //=====================================================================================================================
 #pragma mark - Parameter Definitions
@@ -1400,8 +1464,7 @@
 						the parameter's info. The host should check for this flag, and if present, release the parameter
 						name when it is finished with it.
 */
-typedef struct AudioUnitParameterInfo
-{
+struct AudioUnitParameterInfo {
 	char						name[52];
 	CFStringRef __nullable		unitName;
 	UInt32						clumpID;
@@ -1411,7 +1474,8 @@
 	AudioUnitParameterValue		maxValue;
 	AudioUnitParameterValue		defaultValue;
 	AudioUnitParameterOptions	flags;
-} AudioUnitParameterInfo;
+};
+typedef struct AudioUnitParameterInfo AudioUnitParameterInfo;
 
 /*!
 	@enum			Audio Unit Clump ID
@@ -1483,34 +1547,38 @@
 };
 
 /*!
-	@struct			AudioUnitParameterIDName
+	@struct			AudioUnitParameterNameInfo
 	@abstract		Used to provide shorter names for a specified parameter
 */
-typedef struct AudioUnitParameterNameInfo {
+struct AudioUnitParameterNameInfo {
 	AudioUnitParameterID	inID;
 	SInt32					inDesiredLength;
 	CFStringRef __nullable	outName;
-} AudioUnitParameterIDName;
+};
+typedef struct AudioUnitParameterNameInfo AudioUnitParameterNameInfo;
+typedef struct AudioUnitParameterNameInfo AudioUnitParameterIDName;
 
 /*!
 	@struct			AudioUnitParameterStringFromValue
 	@abstract		Provide a string representation of a parameter's value
 */
-typedef struct AudioUnitParameterStringFromValue {
+struct AudioUnitParameterStringFromValue {
 	AudioUnitParameterID				inParamID;
 	const AudioUnitParameterValue *		inValue;	
 	CFStringRef __nullable				outString;
-} AudioUnitParameterStringFromValue;
+};
+typedef struct AudioUnitParameterStringFromValue AudioUnitParameterStringFromValue;
 
 /*!
 	@struct			AudioUnitParameterValueFromString
 	@abstract		Provide the parameter's value for a given string representation of it
 */
-typedef struct AudioUnitParameterValueFromString {
+struct AudioUnitParameterValueFromString {
 	AudioUnitParameterID		inParamID;
 	CFStringRef					inString;
 	AudioUnitParameterValue		outValue;
-} AudioUnitParameterValueFromString;
+};
+typedef struct AudioUnitParameterValueFromString AudioUnitParameterValueFromString;
 
 
 #if AU_SUPPORT_INTERAPP_AUDIO
@@ -1593,21 +1661,6 @@
 
 #define kAudioUnitConfigurationInfo_SupportedChannelLayoutTags	"SupportedChannelLayoutTags"
 
-//=====================================================================================================================
-#pragma mark - Output Unit
-/*!
-    @enum           Output Unit Properties
-    @abstract       The collection of properties for output units
-	@constant		kAudioOutputUnitProperty_IsRunning
-	@discussion			Scope:
-						Value Type:
-						Access:
-*/
-CF_ENUM(AudioUnitPropertyID) {
-// range  (2000 -> 2999)
-	kAudioOutputUnitProperty_IsRunning				= 2001
-};
-
 #pragma mark -
 #pragma mark OS X Availability
 
@@ -1798,8 +1851,7 @@
 					they help align the structure to 64 bit size. Do not use the names of these fields in a 
 					host application. They are subject to change.
 */
-typedef struct AUParameterMIDIMapping
-{
+struct AUParameterMIDIMapping {
 	AudioUnitScope				mScope;
 	AudioUnitElement			mElement;
 	AudioUnitParameterID		mParameterID;
@@ -1811,8 +1863,8 @@
 	UInt8						reserved1; // MUST be set to zero
 	UInt8						reserved2; // MUST be set to zero
 	UInt32						reserved3; // MUST be set to zero
-} AUParameterMIDIMapping;
-
+};
+typedef struct AUParameterMIDIMapping AUParameterMIDIMapping;
 
 
 //=====================================================================================================================
@@ -2009,11 +2061,7 @@
 	kAudioUnitProperty_DistanceAttenuationData      = 3600
 } API_DEPRECATED("no longer supported", macos(10.5, 10.11)) API_UNAVAILABLE(ios, watchos, tvos);
 
-/*!
-	@struct			AUDistanceAttenuationData
-*/
-typedef struct AUDistanceAttenuationData
-{
+typedef struct AUDistanceAttenuationData {
 	UInt32	 inNumberOfPairs;
 	struct {
 		Float32	inDistance;	// 0-1000
@@ -2021,7 +2069,6 @@
 	} pairs[1]; // this is a variable length array of inNumberOfPairs elements
 } AUDistanceAttenuationData API_DEPRECATED("no longer supported", macos(10.5, 10.11)) API_UNAVAILABLE(ios, watchos, tvos);
 
-
 //=====================================================================================================================
 #pragma mark - Translation Service
 /*!
@@ -2089,52 +2136,52 @@
 							mManufacturer is a registered code to identify all plugins from the same manufacturer
 
 */
-typedef struct  AudioUnitOtherPluginDesc
-{
+struct AudioUnitOtherPluginDesc {
 	UInt32 						format;
 	AudioClassDescription		plugin;
-} AudioUnitOtherPluginDesc;
+};
+typedef struct AudioUnitOtherPluginDesc AudioUnitOtherPluginDesc;
 
 /*!
 	@struct			AudioUnitParameterValueTranslation
 	@abstract		Used to translate another plug-in's parameter values to  audio unit parameter 
 					values
 */
-typedef struct AudioUnitParameterValueTranslation 
-{
+struct AudioUnitParameterValueTranslation {
 	AudioUnitOtherPluginDesc	otherDesc;
 	UInt32						otherParamID;
 	Float32						otherValue;
 	AudioUnitParameterID		auParamID;
 	AudioUnitParameterValue		auValue;
-} AudioUnitParameterValueTranslation;
+};
+typedef struct AudioUnitParameterValueTranslation AudioUnitParameterValueTranslation;
 
 /*!
 	@struct			AudioUnitPresetMAS_SettingData
 	@discussion		AU-MAS specific structs for the data contained in the "masdata" key of an audio 
 					unit preset dictionary
 */
-typedef struct AudioUnitPresetMAS_SettingData
-{
+struct AudioUnitPresetMAS_SettingData {
 	UInt32 				isStockSetting; // zero or 1  i.e., "long bool"
 	UInt32 				settingID;
 	UInt32 				dataLen; //length of following data
 	UInt8 				data[1];
-} AudioUnitPresetMAS_SettingData;
+};
+typedef struct AudioUnitPresetMAS_SettingData AudioUnitPresetMAS_SettingData;
 
 /*!
 	@struct			AudioUnitPresetMAS_Settings
 	@discussion		See MAS documentation
 */
-typedef struct AudioUnitPresetMAS_Settings
-{
+struct AudioUnitPresetMAS_Settings {
 	UInt32 							manufacturerID;
 	UInt32 							effectID;
 	UInt32 							variantID;
 	UInt32 							settingsVersion;
 	UInt32 							numberOfSettings;
 	AudioUnitPresetMAS_SettingData 	settings[1];
-} AudioUnitPresetMAS_Settings;
+};
+typedef struct AudioUnitPresetMAS_Settings AudioUnitPresetMAS_Settings;
 
 #endif // !TARGET_OS_IPHONE
 
@@ -2172,10 +2219,11 @@
 };
 
 //=====================================================================================================================
-#pragma mark - AUHAL and device units
+#pragma mark - Input/output (AUHAL / device) units
+
 /*!
     @enum           Apple Output Property IDs
-    @abstract       The collection of property IDs for Apple output units
+    @abstract       The collection of property IDs for Apple input/output units.
 	
 	@constant		kAudioOutputUnitProperty_CurrentDevice
 	@discussion			Scope:			Global
@@ -2184,6 +2232,11 @@
 						
 						The audio device being used (or to be used) by and output device unit
 						
+	@constant		kAudioOutputUnitProperty_IsRunning
+	@discussion			Scope:			Global
+						Value Type:		UInt32
+						Access:			read-only
+
 	@constant		kAudioOutputUnitProperty_ChannelMap
 	@discussion			Scope:			Input/Output
 						Value Type:		Array of SInt32
@@ -2242,15 +2295,34 @@
 							
 							This property also applies to AUConverter. Its value defaults to 1 for AUHAL;
 							1 for other AUs.
+
+    @constant       kAudioOutputUnitProperty_OSWorkgroup
+                        Scope:          Global
+                        Value Type:     os_workgroup_t
+                        Access:         read-only
+                        					
+						Only applicable to input/output units.
+                        				
+                        For background, see <AudioToolbox/AudioWorkInterval.h>.
+                        
+                        Note that as an os_object subclass, workgroup objects are reference-counted,
+                        and that AudioUnitGetProperty returns a +1 reference, which the client
+                        is responsible for releasing when it is finished with it.
 */
 CF_ENUM(AudioUnitPropertyID) {
+// range  (2000 -> 2999)
 	kAudioOutputUnitProperty_CurrentDevice			= 2000,
+	kAudioOutputUnitProperty_IsRunning				= 2001,
 	kAudioOutputUnitProperty_ChannelMap				= 2002, // this will also work with AUConverter
 	kAudioOutputUnitProperty_EnableIO				= 2003,
 	kAudioOutputUnitProperty_StartTime				= 2004,
 	kAudioOutputUnitProperty_SetInputCallback		= 2005,
 	kAudioOutputUnitProperty_HasIO					= 2006,
-	kAudioOutputUnitProperty_StartTimestampsAtZero  = 2007	// this will also work with AUConverter
+	kAudioOutputUnitProperty_StartTimestampsAtZero  = 2007,	// this will also work with AUConverter
+
+	kAudioOutputUnitProperty_OSWorkgroup
+		__SWIFT_UNAVAILABLE_MSG("Swift is not supported for use with audio realtime threads")
+													= 2015,
 };
 
 #if AU_SUPPORT_INTERAPP_AUDIO
@@ -2313,23 +2385,25 @@
 		The supplied callback functions are called from the realtime rendering thread, before each
 		render cycle, to provide any incoming MIDI messages.
 */
-typedef struct {
+struct AudioOutputUnitMIDICallbacks {
 	void * __nullable userData;
 	
 	// see MusicDeviceMIDIEvent, MusicDeviceSysEx
 	void (*MIDIEventProc)(void * __nullable userData, UInt32 inStatus, UInt32 inData1, UInt32 inData2, UInt32 inOffsetSampleFrame);
 	void (*MIDISysExProc)(void * __nullable userData, const UInt8 *inData, UInt32 inLength);
-} AudioOutputUnitMIDICallbacks;
+};
+typedef struct AudioOutputUnitMIDICallbacks AudioOutputUnitMIDICallbacks;
 #endif // AU_SUPPORT_INTERAPP_AUDIO
 
 /*!
 	@struct			AudioOutputUnitStartAtTimeParams
 */
-typedef struct AudioOutputUnitStartAtTimeParams {
+struct AudioOutputUnitStartAtTimeParams {
 	// see AudioDeviceStartAtTime
 	AudioTimeStamp			mTimestamp;
 	UInt32					mFlags;
-} AudioOutputUnitStartAtTimeParams;
+};
+typedef struct AudioOutputUnitStartAtTimeParams AudioOutputUnitStartAtTimeParams;
 
 //=====================================================================================================================
 #pragma mark - AUVoiceProcessing unit
@@ -2542,12 +2616,12 @@
 	@var  			sawNotANumber
 						TRUE if there was a floating point Not-A-Number value on this channel.
 */
-typedef struct AudioUnitMeterClipping
-{
+struct AudioUnitMeterClipping {
 	Float32 peakValueSinceLastCall; 
 	Boolean sawInfinity;
 	Boolean sawNotANumber;
-} AudioUnitMeterClipping;
+};
+typedef struct AudioUnitMeterClipping AudioUnitMeterClipping;
 
 //=====================================================================================================================
 #pragma mark - _SpatialMixer
@@ -2579,27 +2653,55 @@
 
 						Used to enable various rendering operations on a given input for the 3DMixer. See k3DMixerRenderingFlags_
 						
-	@constant		kAudioUnitProperty_SpatialMixerAttenuationCurve
+	@constant		kAudioUnitProperty_SpatialMixerSourceMode
 						Scope:			Input
 						Value Type:		UInt32
 						Access:			Read / Write
+						
+						Sets how individual channels of an input bus are rendered. See kSpatialMixerSourceMode_
 
 	@constant		kAudioUnitProperty_SpatialMixerDistanceParams
 						Scope:			Input
 						Value Type:		MixerDistanceParams
 						Access:			Read / Write
+
+	@constant		kAudioUnitProperty_SpatialMixerAttenuationCurve
+						Scope:			Input
+						Value Type:		UInt32
+						Access:			Read / Write
+						
+	@constant		kAudioUnitProperty_SpatialMixerOutputType
+						Scope:			Global
+						Value Type:		UInt32
+						Access:			Read / Write
+						
+						Sets the type of output hardware used with kSpatializationAlgorithm_UseOutputType.
+						See kSpatialMixerOutputType_
+						
+	@constant		kAudioUnitProperty_SpatialMixerPointSourceInHeadMode
+						Scope:			Input
+						Value Type:		UInt32
+						Access:			Read / Write
+						
+						Sets in-head rendering mode when using kSpatializationAlgorithm_UseOutputType and
+						kSpatialMixerSourceMode_PointSource. See kSpatialMixerPointSourceInHeadMode_
 */
 CF_ENUM(AudioUnitPropertyID) {
-	kAudioUnitProperty_ReverbRoomType				= 10,
-	kAudioUnitProperty_UsesInternalReverb			= 1005,
-	kAudioUnitProperty_SpatializationAlgorithm		= 3000,
-	kAudioUnitProperty_SpatialMixerDistanceParams	= 3010,
-	kAudioUnitProperty_SpatialMixerAttenuationCurve	= 3013,
-	kAudioUnitProperty_SpatialMixerRenderingFlags	= 3003,
+	kAudioUnitProperty_ReverbRoomType						= 10,
+	kAudioUnitProperty_UsesInternalReverb					= 1005,
+	kAudioUnitProperty_SpatializationAlgorithm				= 3000,
+	kAudioUnitProperty_SpatialMixerRenderingFlags			= 3003,
+	kAudioUnitProperty_SpatialMixerSourceMode				= 3005,
+	kAudioUnitProperty_SpatialMixerDistanceParams			= 3010,
+	kAudioUnitProperty_SpatialMixerAttenuationCurve			= 3013,
+	kAudioUnitProperty_SpatialMixerOutputType				= 3100,
+	kAudioUnitProperty_SpatialMixerPointSourceInHeadMode	= 3103
 };
 
 /*!
-	@enum 	Spatialization Algorithms
+	@enum 		Spatialization Algorithms
+	@discussion	Use kSpatializationAlgorithm_UseOutputType with appropriate kAudioUnitProperty_SpatialMixerOutputType
+				for highest-quality spatial rendering across different hardware.
 */
 typedef CF_ENUM(UInt32, AUSpatializationAlgorithm) {
 	kSpatializationAlgorithm_EqualPowerPanning 		= 0,
@@ -2608,7 +2710,42 @@
 	kSpatializationAlgorithm_SoundField		 		= 3,
 	kSpatializationAlgorithm_VectorBasedPanning		= 4,
 	kSpatializationAlgorithm_StereoPassThrough		= 5,
-    kSpatializationAlgorithm_HRTFHQ                 = 6
+	kSpatializationAlgorithm_HRTFHQ					= 6,
+	kSpatializationAlgorithm_UseOutputType			= 7
+};
+
+/*!
+	@enum			Property values for kAudioUnitProperty_SpatialMixerSourceMode
+ 
+ 	@constant		kSpatialMixerSourceMode_SpatializeIfMono
+	@discussion		Mono input is spatialized using kAudioUnitProperty_SpatializationAlgorithm.
+					Any input with more than one channel is passed through without spatialization. This is
+ 					the default mode and corresponds to legacy behavior. The rendering is equivalent to
+					kSpatialMixerSourceMode_PointSource for mono input and
+					kSpatialMixerSourceMode_Bypass for input with more than one channel.
+ 
+	@constant		kSpatialMixerSourceMode_Bypass
+	@discussion		No spatial rendering. If input and output AudioChannelLayouts are equivalent, all
+					input channels are copied to corresponding output channels. If the input and
+					output AudioChannelLayouts differ, mixing is done according to the
+					kAudioFormatProperty_MatrixMixMap property of the layouts. No occlusion, obstruction,
+					or reverb is applied in this mode.
+
+	@constant		kSpatialMixerSourceMode_PointSource
+	@discussion		All channels of the input signal are rendered as a single source except if rendering
+					in-head with kSpatialMixerPointSourceInHeadMode_Bypass.
+
+	@constant		kSpatialMixerSourceMode_AmbienceBed
+	@discussion		The input channels are spatialized around the listener as far-field sources.
+					The relative directions of the individual channels are specified by the
+					AudioChannelLayout of the bus. The rotation of the whole bed in the global space is
+					controlled by azimuth and elevation parameters.
+*/
+typedef CF_ENUM(UInt32, AUSpatialMixerSourceMode) {
+	kSpatialMixerSourceMode_SpatializeIfMono	= 0,
+	kSpatialMixerSourceMode_Bypass				= 1,
+	kSpatialMixerSourceMode_PointSource			= 2,
+	kSpatialMixerSourceMode_AmbienceBed			= 3
 };
 
 /*!
@@ -2645,11 +2782,12 @@
 /*!
 	@struct			MixerDistanceParams
 */
-typedef struct MixerDistanceParams {
+struct MixerDistanceParams {
 	Float32					mReferenceDistance;
 	Float32					mMaxDistance;
 	Float32					mMaxAttenuation;	// in decibels
-} MixerDistanceParams;
+};
+typedef struct MixerDistanceParams MixerDistanceParams;
 
 /*!
 	@enum	AUSpatial Mixer Rendering Flags
@@ -2659,6 +2797,47 @@
 	kSpatialMixerRenderingFlags_DistanceAttenuation		= (1L << 2),
 };
 
+/*!
+	@enum			Property values for kAudioUnitProperty_SpatialMixerOutputType
+
+	@constant		kSpatialMixerOutputType_Headphones
+	@discussion		Render for headphones.
+
+	@constant		kSpatialMixerOutputType_BuiltInSpeakers
+	@discussion		Render for built-in speakers. The spatialization is optimized for current hardware and
+					will not be suitable for playback on other hardware. On iOS devices, the rendering may
+					be specific to device orientation. Non-realtime rendering may not provide intended results
+					if the orientation changes between rendering the audio and playing it back.
+
+	@constant		kSpatialMixerOutputType_ExternalSpeakers
+	@discussion		Render for external speakers based on the mixer's output channel layout.
+*/
+typedef CF_ENUM(UInt32, AUSpatialMixerOutputType) {
+	kSpatialMixerOutputType_Headphones			= 1,
+	kSpatialMixerOutputType_BuiltInSpeakers		= 2,
+	kSpatialMixerOutputType_ExternalSpeakers	= 3
+};
+
+/*!
+	@enum			Property values for kAudioUnitProperty_SpatialMixerPointSourceInHeadMode
+	@abstract		This setting only affects spatialization when using kSpatializationAlgorithm_UseOutputType
+					with kSpatialMixerSourceMode_PointSource.
+
+	@constant		kSpatialMixerPointSourceInHeadMode_Mono
+	@discussion		A point source remains a single mono source inside the listener's head regardless
+					of the channels it consists of.
+
+	@constant		kSpatialMixerPointSourceInHeadMode_Bypass
+	@discussion		A point source splits into bypass inside the listener's head. This enables transitions
+					between traditional, non-spatialized rendering and spatialized sources outside the
+					listener's head.
+*/
+typedef CF_ENUM(UInt32, AUSpatialMixerPointSourceInHeadMode) {
+	kSpatialMixerPointSourceInHeadMode_Mono		= 0,
+	kSpatialMixerPointSourceInHeadMode_Bypass	= 1
+};
+
+
 //=====================================================================================================================
 #pragma mark - _3DMixer (Deprecated)
 /*!
@@ -3266,14 +3445,14 @@
 						For the preset instruments, the numeric ID of a particular preset within that bank to load.
  						Range is 0 to 127.
  */
-
-typedef struct AUSamplerInstrumentData {
+struct AUSamplerInstrumentData {
 	CFURLRef				fileURL;
 	UInt8					instrumentType;
 	UInt8					bankMSB;
 	UInt8					bankLSB;
 	UInt8					presetID;
-} AUSamplerInstrumentData;
+};
+typedef struct AUSamplerInstrumentData AUSamplerInstrumentData;
 
 /*
 	@enum			InstrumentTypes
@@ -3539,10 +3718,11 @@
 	@struct			AUHostIdentifier
 	@abstract		Used to describe the name and version of the audio unit's host
 */
-typedef struct AUHostIdentifier {
+struct AUHostIdentifier {
 	CFStringRef 		hostName;	
 	AUNumVersion		hostVersion;
-} AUHostIdentifier;
+};
+typedef struct AUHostIdentifier AUHostIdentifier;
 
 //=====================================================================================================================
 // GENERIC
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AudioWorkInterval.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AudioWorkInterval.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AudioWorkInterval.h	1969-12-31 19:00:00.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/AudioWorkInterval.h	2020-06-18 10:42:45.000000000 -0400
@@ -0,0 +1,101 @@
+#if (defined(USE_AUDIOTOOLBOX_PUBLIC_HEADERS) && USE_AUDIOTOOLBOX_PUBLIC_HEADERS) || !__has_include(<AudioToolboxCore/AudioWorkInterval.h>)
+/*!
+	@file		AudioWorkInterval.h
+	@framework	AudioToolbox.framework
+	@copyright	(c) 2020 by Apple Inc., all rights reserved.
+	@abstract   API to create workgroups.
+
+	Workgroups express that a collection of realtime threads are working in tandem to produce audio
+	for a common deadline. Such threads span multiple processes including the audio server and
+	client applications. The system uses workgroups to observe the CPU usage of audio realtime
+	threads and dynamically balance the competing considerations of power consumption vs. rendering
+	capacity.
+	
+	Workgroups have "work intervals", or "workgroup intervals", which express the duty cycle of the
+	main thread in the workgroup. We sometimes use these terms interchangeably with "workgroup".
+
+	Core Audio devices own a workgroup whose lifetime is the same as that of the device. This
+	os_workgroup_t can be obtained via kAudioDevicePropertyIOThreadOSWorkgroup.
+
+	For Audio I/O units which are associated with an audio device, that device-owned workgroup is
+	readable as an Audio Unit property. With the C API (AudioUnitGetProperty), use
+	kAudioOutputUnitProperty_OSWorkgroup. With the ObjC API (AUAudioUnit), use the osWorkgroup property.
+	If an I/O unit's device assignment changes, as a side effect, its workgroup will also change.
+
+	An audio app or plug-in may create auxiliary rendering threads. When such a thread has realtime
+	priority, it should be associated with a workgroup, as follows:
+
+		1. If an auxiliary realtime thread operates with the same cadence as the Core Audio
+		realtime I/O thread, that is, it is triggered by code known to be running on the device's
+		I/O thread and has a deadline within the current I/O cycle, that auxiliary thread should be
+		joined to the device thread's workgroup, using the join/leave APIs in
+		<os/workgroup_object.h>.
+		
+		2. If an Audio Unit's auxiliary realtime thread operates with the same cadence as the
+		requests to render the plug-in, that is, it is triggered by the rendering thread and is
+		expected to finish rendering before that render request completes, the plug-in should
+		implement a render context observer, and join its auxiliary thread(s) to any workgroup
+		passed to that observer. See the Audio Unit properties
+		kAudioUnitProperty_RenderContextObserver (v2) and AUAudioUnit.renderContextObserver (v3).
+
+		3. If an app or plug-in creates realtime threads that operate asynchronously, i.e. at a
+		cadence independent of any audio hardware or Audio Unit rendering cycle, then that app or
+		plug-in should create its own workgroup interval, using AudioWorkIntervalCreate(). All
+		threads processing to this work interval's deadline should join its workgroup, using
+		the join/leave APIs in <os/workgroup_object.h>. The "master" thread, the one coordinating
+		the activities of all of the threads in the workgroup (if there are multiple), should
+		signify the beginning and ending of each work cycle using os_workgroup_interval_start() and
+		os_workgroup_interval_finish().
+
+	The properties and API described here are available beginning in macOS 10.16 and iOS 14.0.
+	Note that they are unavailable from Swift, because these API's pertain exclusively to realtime
+	threads, while the Swift runtime is unsafe for use on realtime threads.
+
+	See also: <os/workgroup_object.h>, <os/workgroup_interval.h>.
+*/
+
+#ifndef AudioToolbox_AudioWorkInterval_h
+#define AudioToolbox_AudioWorkInterval_h
+
+#include <CoreFoundation/CFBase.h>
+#include <os/workgroup.h>
+
+#ifdef __cplusplus
+extern "C" {
+#endif
+
+CF_ASSUME_NONNULL_BEGIN
+
+/*!
+	@fn		AudioWorkIntervalCreate
+	@brief	Create an OS workgroup interval for use with audio realtime threads.
+	
+	@param name
+		A name for the created work interval.
+	@param clock
+		The clockid in which interval timestamps are specified, e.g. `OS_CLOCK_MACH_ABSOLUTE_TIME`
+		from <os/clock.h>.
+	@param attr
+		This field is currently not used and should be NULL.
+	@return
+		A new os_workgroup_interval_t. The client should call `os_workgroup_interval_start()`
+		and `os_workgroup_interval_finish()` to notify the system of the beginning and ending
+		of each work duty cycle. The caller is responsible for releasing this object when finished
+		with it (if not using automatic reference counting).
+*/
+OS_WORKGROUP_RETURNS_RETAINED
+os_workgroup_interval_t AudioWorkIntervalCreate(
+	const char* name, os_clockid_t clock, os_workgroup_attr_t _Nullable attr)
+	API_AVAILABLE(macos(10.16), ios(14.0), watchos(7.0), tvos(14.0))
+	__SWIFT_UNAVAILABLE_MSG("Swift is not supported for use with audio realtime threads");
+
+CF_ASSUME_NONNULL_END
+
+#ifdef __cplusplus
+}
+#endif
+
+#endif /* AudioToolbox_AudioWorkInterval_h */
+#else
+#include <AudioToolboxCore/AudioWorkInterval.h>
+#endif
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/CAShow.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/CAShow.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/CAShow.h	2020-02-29 03:31:20.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/CAShow.h	2020-06-12 00:02:48.000000000 -0400
@@ -12,6 +12,7 @@
 #include <Availability.h>
 #include <CoreFoundation/CFBase.h>
 #include <os/base.h>
+#include <stdio.h>
 
 CF_ASSUME_NONNULL_BEGIN
 
diff -ruN /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/ExtendedAudioFile.h /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/ExtendedAudioFile.h
--- /Applications/Xcode_11.5.0.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/ExtendedAudioFile.h	2020-02-29 03:31:20.000000000 -0500
+++ /Applications/Xcode_12.0.0-beta1.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AudioToolbox.framework/Headers/ExtendedAudioFile.h	2020-06-18 10:42:45.000000000 -0400
@@ -35,6 +35,13 @@
 typedef struct OpaqueExtAudioFile *	ExtAudioFileRef;
 
 
+typedef SInt32 ExtAudioFilePacketTableInfoOverride;
+
+CF_ENUM(ExtAudioFilePacketTableInfoOverride) {
+	kExtAudioFilePacketTableInfoOverride_UseFileValue			= -1,
+	kExtAudioFilePacketTableInfoOverride_UseFileValueIfValid	= -2
+};
+
 //==================================================================================================
 //	Properties
 
@@ -123,25 +130,28 @@
 						subsequently set the kExtAudioFileProperty_IOBufferSizeBytes property. Note
 						that a pointer to a pointer should be passed to ExtAudioFileSetProperty.
 	@constant		kExtAudioFileProperty_PacketTable
-						This AudioFilePacketTableInfo can be used to both override the priming and
+						This AudioFilePacketTableInfo can be used both to override the priming and
 						remainder information in an audio file and to retrieve the current priming
 						and remainder frames information for a given ExtAudioFile object. If the
 						underlying file type does not provide packet table info, the Get call will
 						return an error.
 						
 						If you set this, then you can override the setting for these values in the
-						file to ones that you want to use. When setting this, you can use a value of
-						-1 for either the priming or remainder frames to use the value that is
-						currently stored in the file. If you set this to a non-negative number (or
-						zero) then that value will override whatever value is stored in the file
-						that you are reading. Retrieving the value of the property will always
-						retrieve the value the ExtAudioFile object is using (whether this is derived
-						from the file, or from your override). If you want to determine what the
-						value is in the file, you should use the AudioFile property:
+						file to ones that you want to use. When setting this, you can use
+						kExtAudioFilePacketTableInfoOverride_UseFileValue (-1) for either the
+						priming or remainder frames to signal that the value currently stored in
+						the file should be used. If you set this to a non-negative number (or zero)
+						then that value will override whatever value is stored in the file that
+						you are reading. Retrieving the value of the property will always retrieve
+						the value the ExtAudioFile object is using (whether this is derived from
+						the file, or from your override). If you want to determine what the value
+						is in the file, you should use the AudioFile property:
 						kAudioFilePropertyPacketTableInfo
 
-						When the property is set, only the remaining and priming values are used.
-						You should set the mNumberValidFrames to zero.
+						If the value of mNumberValidFrames is positive, it will be used to override
+						the count of valid frames stored in the file. If you wish to override only
+						the priming and remainder frame values, you should set mNumberValidFrames
+						to zero.
 
 						For example, a file encoded using AAC may have 2112 samples of priming at
 						the start of the file and a remainder of 823 samples at the end. When
@@ -152,6 +162,15 @@
 						you would retrieve an additional 2112 samples of silence from the start of
 						the file and 823 samples of silence at the end of the file (silence, because
 						the encoders use silence to pad out these priming and remainder samples)
+
+						A value of kExtAudioFilePacketTableInfoOverride_UseFileValueIfValid (-2)
+						for priming, remainder, or valid frames will cause the corresponding value
+						stored in the file to be used if the total number of frames produced by the
+						file matches the total frames accounted for by the packet table info stored
+						in the file. If these do not match, for priming or remainder frames a value
+						of 0 will be used instead, and for valid frames a value will be calculated
+						that causes the total frames accounted for by the overriding packet table
+						info to match the count of frames produced by the file.
 */
 CF_ENUM(ExtAudioFilePropertyID) {
 	kExtAudioFileProperty_FileDataFormat		= 'ffmt',   // AudioStreamBasicDescription

```