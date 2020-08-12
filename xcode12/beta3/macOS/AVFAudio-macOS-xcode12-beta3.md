#AVFAudio.framework
https://github.com/xamarin/xamarin-macios/pull/9354

``` diff
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVAudioChannelLayout.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVAudioChannelLayout.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVAudioChannelLayout.h	2020-06-11 00:06:39.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVAudioChannelLayout.h	2020-07-17 06:24:07.000000000 -0400
@@ -6,7 +6,6 @@
 */
 
 #import <AVFAudio/AVAudioTypes.h>
-#import <CoreAudio/CoreAudioTypes.h>
 
 NS_ASSUME_NONNULL_BEGIN
 
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVAudioConverter.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVAudioConverter.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVAudioConverter.h	2020-06-11 00:06:39.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVAudioConverter.h	2020-07-16 19:36:10.000000000 -0400
@@ -2,10 +2,9 @@
 	File:		AVAudioConverter.h
 	Framework:	AVFoundation
 	
-	Copyright (c) 2014-2015 Apple Inc. All Rights Reserved.
+	Copyright (c) 2014-2020 Apple Inc. All Rights Reserved.
 */
 
-#import <AVFAudio/AVAudioTypes.h>
 #import <AVFAudio/AVAudioFormat.h>
 #import <AVFAudio/AVAudioBuffer.h>
 
@@ -13,19 +12,15 @@
 
 /*! @enum AVAudioConverterPrimeMethod
     @abstract values for the primeMethod property. See further discussion under AVAudioConverterPrimeInfo.
-     
-        AVAudioConverterPrimeMethod_Pre
-            Primes with leading + trailing input frames.
-     
-        AVAudioConverterPrimeMethod_Normal
-			Only primes with trailing (zero latency). Leading frames are assumed to be silence.
-     
-        AVAudioConverterPrimeMethod_None
-			Acts in "latency" mode. Both leading and trailing frames assumed to be silence.
 */
 typedef NS_ENUM(NSInteger, AVAudioConverterPrimeMethod) {
+	/// Primes with leading + trailing input frames.
     AVAudioConverterPrimeMethod_Pre       = 0,
+    
+    /// Only primes with trailing (zero latency). Leading frames are assumed to be silence.
     AVAudioConverterPrimeMethod_Normal    = 1,
+    
+    /// Acts in "latency" mode. Both leading and trailing frames assumed to be silence.
     AVAudioConverterPrimeMethod_None      = 2
 };
 
@@ -33,6 +28,38 @@
     @struct     AVAudioConverterPrimeInfo
     @abstract   This struct is the value of the primeInfo property and specifies priming information.
     
+	When using convertToBuffer:error:withInputFromBlock: (either a single call or a series of calls), some
+	conversions, particularly involving sample-rate conversion, ideally require a certain
+	number of input frames previous to the normal start input frame and beyond the end of
+	the last expected input frame in order to yield high-quality results.
+	
+	These are expressed in the leadingFrames and trailingFrames members of the structure.
+	
+	The very first call to convertToBuffer:error:withInputFromBlock:, or first call after
+	reset, will request additional input frames beyond those normally
+	expected in the input proc callback to fulfill this first AudioConverterFillComplexBuffer()
+	request. The number of additional frames requested, depending on the prime method, will
+	be approximately:
+
+	Prime method						| Additional frames
+	------------------------------------|----------------------
+	AVAudioConverterPrimeMethod_Pre     | leadingFrames + trailingFrames
+	AVAudioConverterPrimeMethod_Normal  | trailingFrames
+	AVAudioConverterPrimeMethod_None    | 0
+
+	Thus, in effect, the first input proc callback(s) may provide not only the leading
+	frames, but also may "read ahead" by an additional number of trailing frames depending
+	on the prime method.
+
+	AVAudioConverterPrimeMethod_None is useful in a real-time application processing live input,
+	in which case trailingFrames (relative to input sample rate) of through latency will be
+	seen at the beginning of the output of the AudioConverter.  In other real-time
+	applications such as DAW systems, it may be possible to provide these initial extra
+	audio frames since they are stored on disk or in memory somewhere and
+	AVAudioConverterPrimeMethod_Pre may be preferable.  The default method is
+	AVAudioConverterPrimeMethod_Normal, which requires no pre-seeking of the input stream and
+	generates no latency at the output.
+
     @field      leadingFrames
         Specifies the number of leading (previous) input frames, relative to the normal/desired
         start input frame, required by the converter to perform a high quality conversion. If
@@ -50,39 +77,6 @@
         AVAudioConverterPrimeMethod_None. If no more frames of input are available in the input stream
         (because, for example, the desired end frame is at the end of an audio file), then zero
         (silent) trailing frames will be synthesized for the client.
-            
-    @discussion
-        When using convertToBuffer:error:withInputFromBlock: (either a single call or a series of calls), some
-        conversions, particularly involving sample-rate conversion, ideally require a certain
-        number of input frames previous to the normal start input frame and beyond the end of
-        the last expected input frame in order to yield high-quality results.
-        
-        These are expressed in the leadingFrames and trailingFrames members of the structure.
-        
-        The very first call to convertToBuffer:error:withInputFromBlock:, or first call after
-        reset, will request additional input frames beyond those normally
-        expected in the input proc callback to fulfill this first AudioConverterFillComplexBuffer()
-        request. The number of additional frames requested, depending on the prime method, will
-        be approximately:
-
-        <pre>
-            AVAudioConverterPrimeMethod_Pre       leadingFrames + trailingFrames
-            AVAudioConverterPrimeMethod_Normal    trailingFrames
-            AVAudioConverterPrimeMethod_None      0
-        </pre>
-
-        Thus, in effect, the first input proc callback(s) may provide not only the leading
-        frames, but also may "read ahead" by an additional number of trailing frames depending
-        on the prime method.
-
-        AVAudioConverterPrimeMethod_None is useful in a real-time application processing live input,
-        in which case trailingFrames (relative to input sample rate) of through latency will be
-        seen at the beginning of the output of the AudioConverter.  In other real-time
-        applications such as DAW systems, it may be possible to provide these initial extra
-        audio frames since they are stored on disk or in memory somewhere and
-        AVAudioConverterPrimeMethod_Pre may be preferable.  The default method is
-        AVAudioConverterPrimeMethod_Normal, which requires no pre-seeking of the input stream and
-        generates no latency at the output.
 */
 typedef struct AVAudioConverterPrimeInfo {
     AVAudioFrameCount      leadingFrames;
@@ -90,70 +84,75 @@
 } AVAudioConverterPrimeInfo;
 
 
-/*! @enum AVAudioConverterInputStatus
-    @abstract You must return one of these codes from your AVAudioConverterInputBlock.
-     
-        AVAudioConverterInputStatus_HaveData
-            This is the normal case where you supply data to the converter.
-     
-        AVAudioConverterInputStatus_NoDataNow
-			If you are out of data for now, set *ioNumberOfPackets = 0 and return AVAudioConverterInputStatus_NoDataNow and the 
-			conversion routine will return as much output as could be converted with the input already supplied.
-     
-        AVAudioConverterInputStatus_EndOfStream
-			If you are at the end of stream, set *ioNumberOfPackets = 0 and return AVAudioConverterInputStatus_EndOfStream.
+/*! @enum		AVAudioConverterInputStatus
+    @abstract	You must return one of these codes from your AVAudioConverterInputBlock.
 */
 typedef NS_ENUM(NSInteger, AVAudioConverterInputStatus) {
+	/// This is the normal case where you supply data to the converter.
 	AVAudioConverterInputStatus_HaveData    = 0,
+	
+	/// If you are out of data for now, set *ioNumberOfPackets = 0 and return
+	// AVAudioConverterInputStatus_NoDataNow; the  conversion routine will return as much output as
+	// could be converted with the input already supplied.
 	AVAudioConverterInputStatus_NoDataNow   = 1,
+	
+	/// If you are at the end of stream, set *ioNumberOfPackets = 0 and return
+	/// AVAudioConverterInputStatus_EndOfStream.
 	AVAudioConverterInputStatus_EndOfStream = 2
 }  NS_ENUM_AVAILABLE(10_11, 9_0);
 
 /*! @enum AVAudioConverterOutputStatus
     @abstract These values are returned from convertToBuffer:error:withInputFromBlock:
-
-		AVAudioConverterOutputStatus_HaveData
-			All of the requested data was returned.
-
-		AVAudioConverterOutputStatus_InputRanDry
-			Not enough input was available to satisfy the request at the current time. The output buffer contains as much as could be converted.
-			
-		AVAudioConverterOutputStatus_EndOfStream
-			The end of stream has been reached. No data was returned.
-		
-		AVAudioConverterOutputStatus_Error
-			An error occurred.
 */
 typedef NS_ENUM(NSInteger, AVAudioConverterOutputStatus) {
+	/// All of the requested data was returned.
 	AVAudioConverterOutputStatus_HaveData          = 0,
+	
+	/// Not enough input was available to satisfy the request at the current time. The output buffer
+	/// contains as much as could be converted.
 	AVAudioConverterOutputStatus_InputRanDry       = 1,
+	
+	/// The end of stream has been reached. No data was returned.
 	AVAudioConverterOutputStatus_EndOfStream       = 2,
+	
+	/// An error occurred.
 	AVAudioConverterOutputStatus_Error             = 3
 }  NS_ENUM_AVAILABLE(10_11, 9_0);
 
 /*! @typedef AVAudioConverterInputBlock
     @abstract A block which will be called by convertToBuffer:error:withInputFromBlock: to get input data as needed. 
+
 	@param  inNumberOfPackets
-		This will be the number of packets required to complete the request.
-		You may supply more or less that this amount. If less, then the input block will get called again.
+		This will be the number of packets required to complete the request. You may supply more or
+		less that this amount. If less, then the input block will get called again.
+
 	@param outStatus
 		The block must set the appropriate AVAudioConverterInputStatus enum value.
-		If you have supplied data, set outStatus to AVAudioConverterInputStatus_HaveData and return an AVAudioBuffer.
-		If you are out of data for now, set outStatus to AVAudioConverterInputStatus_NoDataNow and return nil, and the
-		conversion routine will return as much output as could be converted with the input already supplied.
-		If you are at the end of stream, set outStatus to AVAudioConverterInputStatus_EndOfStream, and return nil.
+		
+		If you have supplied data, set outStatus to AVAudioConverterInputStatus_HaveData and return
+		an AVAudioBuffer.
+		
+		If you are out of data for now, set outStatus to AVAudioConverterInputStatus_NoDataNow and
+		return nil, and the conversion routine will return as much output as could be converted with
+		the input already supplied.
+		
+		If you are at the end of stream, set outStatus to AVAudioConverterInputStatus_EndOfStream,
+		and return nil.
+		
 	@return
-		An AVAudioBuffer containing data to be converted, or nil if at end of stream or no data is available.
-		The data in the returned buffer must not be cleared or re-filled until the input block is called again or the conversion has finished.
+		An AVAudioBuffer containing data to be converted, or nil if at end of stream or no data is
+		available. The data in the returned buffer must not be cleared or re-filled until the input
+		block is called again or the conversion has finished.
 	@discussion
-		convertToBuffer:error:withInputFromBlock: will return as much output as could be converted with the input already supplied.
+		convertToBuffer:error:withInputFromBlock: will return as much output as could be converted
+		with the input already supplied.
 */
 typedef AVAudioBuffer * __nullable (^AVAudioConverterInputBlock)(AVAudioPacketCount inNumberOfPackets, AVAudioConverterInputStatus* outStatus);
 
 /*!
 	@class AVAudioConverter
 	@abstract
-		AVAudioConverter converts streams of audio between various formats.
+		Converts streams of audio between various formats.
 */
 API_AVAILABLE(macos(10.11), ios(9.0), watchos(2.0), tvos(9.0))
 @interface AVAudioConverter : NSObject {
@@ -191,45 +190,49 @@
 /*! @property channelMap
     @abstract An array of integers indicating from which input to derive each output.
 	@discussion 
-		The array has size equal to the number of output channels. Each element's value is
-		the input channel number, starting with zero, that is to be copied to that output. A negative value means 
-		that the output channel will have no source and will be silent.
-		Setting a channel map overrides channel mapping due to any channel layouts in the input and output formats that may have been supplied.
+		The array has size equal to the number of output channels. Each element's value is the input
+		channel number, starting with zero, that is to be copied to that output. A negative value
+		means that the output channel will have no source and will be silent. Setting a channel map
+		overrides channel mapping due to any channel layouts in the input and output formats that
+		may have been supplied.
 */
 @property (nonatomic, retain) NSArray<NSNumber *> *channelMap;
 
-/*! @property magicCookie
-    @abstract Decoders require some data in the form of a magicCookie in order to decode properly. Encoders will produce a magicCookie.
+/*! @property	magicCookie
+	@abstract	Decoders require some data in the form of a magicCookie in order to decode properly.
+				Encoders will produce a magicCookie.
 */
 @property (nonatomic, retain, nullable) NSData *magicCookie;
 
-/*! @property downmix
-    @abstract If YES and channel remapping is necessary, then channels will be mixed as appropriate instead of remapped. Default value is NO.
+/*! @property	downmix
+    @abstract	If YES and channel remapping is necessary, then channels will be mixed as
+    			appropriate instead of remapped. Default value is NO.
 */
 @property (nonatomic) BOOL downmix;
 
-/*! @property dither
-    @abstract Setting YES will turn on dither, if dither makes sense in given the current formats and settings. Default value is NO.
+/*! @property	dither
+    @abstract	Setting YES will turn on dither, if dither makes sense in given the current formats
+    			and settings. Default value is NO.
 */
 @property (nonatomic) BOOL dither;
 
-/*! @property sampleRateConverterQuality
-    @abstract An AVAudioQuality value as defined in AVAudioSettings.h.
+/*! @property	sampleRateConverterQuality
+    @abstract	An AVAudioQuality value as defined in AVAudioSettings.h.
 */
 @property (nonatomic) NSInteger sampleRateConverterQuality;
 
-/*! @property sampleRateConverterAlgorithm
-    @abstract An AVSampleRateConverterAlgorithmKey value as defined in AVAudioSettings.h.
+/*! @property	sampleRateConverterAlgorithm
+    @abstract	An AVSampleRateConverterAlgorithmKey value as defined in AVAudioSettings.h.
 */
 @property (nonatomic, retain, nullable) NSString *sampleRateConverterAlgorithm;
 
-/*! @property primeMethod
-    @abstract Indicates the priming method to be used by the sample rate converter or decoder.
+/*! @property	primeMethod
+    @abstract	Indicates the priming method to be used by the sample rate converter or decoder.
 */
 @property (nonatomic) AVAudioConverterPrimeMethod primeMethod;
 
-/*! @property primeInfo
-    @abstract Indicates the the number of priming frames .
+/*! @property	primeInfo
+    @abstract	Indicates the the number of priming frames.
 */
 @property (nonatomic) AVAudioConverterPrimeInfo primeInfo;
 
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVAudioEngine.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVAudioEngine.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVAudioEngine.h	2020-06-11 00:06:39.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVAudioEngine.h	2020-07-17 15:49:26.000000000 -0400
@@ -5,7 +5,6 @@
 	Copyright (c) 2014-2015 Apple Inc. All Rights Reserved.
 */
 
-#import <AVFAudio/AVAudioTypes.h>
 #import <AVFAudio/AVAudioBuffer.h>
 #import <AVFAudio/AVAudioConnectionPoint.h>
 #import <AVFAudio/AVAudioIONode.h>
@@ -120,43 +119,43 @@
 		returned status code, on exit, the output buffer's mDataByteSize 
 		(outBuffer->mBuffers[x].mDataByteSize) will indicate the number of PCM data bytes rendered by
 		the engine.
- 	@discussion
-		Use this if you want to render the engine from a realtime context when it is operating in
-		the manual rendering mode. See `AVAudioEngine(manualRenderingBlock)` for details.
-
-		Note that when using AVAudioEngine manual rendering with
-		`AVAudioEngineManualRenderingModeRealtime`, calling into the engine or related classes
-		from a non-realtime thread (e.g. for setting or getting node properties), can cause
-		`AVAudioEngineManualRenderingBlock` on the IO thread to return
-		`AVAudioEngineManualRenderingStatusCannotDoInCurrentContext`.
 
-		This is because interacting with some of these properties requires synchronization between
-		the realtime and calling threads.
+	Use this if you want to render the engine from a realtime context when it is operating in
+	the manual rendering mode. See `AVAudioEngine(manualRenderingBlock)` for details.
 
-		In such a case, the client could implement their own synchronization between their realtime
-		and non-realtime threads and retry calling `AVAudioEngineManualRenderingBlock`.
+	Note that when using AVAudioEngine manual rendering with
+	`AVAudioEngineManualRenderingModeRealtime`, calling into the engine or related classes
+	from a non-realtime thread (e.g. for setting or getting node properties), can cause
+	`AVAudioEngineManualRenderingBlock` on the IO thread to return
+	`AVAudioEngineManualRenderingStatusCannotDoInCurrentContext`.
+
+	This is because interacting with some of these properties requires synchronization between
+	the realtime and calling threads.
+
+	In such a case, the client could implement their own synchronization between their realtime
+	and non-realtime threads and retry calling `AVAudioEngineManualRenderingBlock`.
 */
 typedef AVAudioEngineManualRenderingStatus (^AVAudioEngineManualRenderingBlock)(AVAudioFrameCount numberOfFrames, AudioBufferList *outBuffer, OSStatus * __nullable outError) API_AVAILABLE(macos(10.13), ios(11.0), watchos(4.0), tvos(11.0));
 
 /*!
 	@class AVAudioEngine
-	@discussion
-		An AVAudioEngine contains a group of connected AVAudioNodes ("nodes"), each of which performs
-		an audio signal generation, processing, or input/output task.
-		
-		Nodes are created separately and attached to the engine.
-
-		The engine supports dynamic connection, disconnection and removal of nodes while running,
-		with only minor limitations:
-		- all dynamic reconnections must occur upstream of a mixer
-		- while removals of effects will normally result in the automatic connection of the adjacent
-			nodes, removal of a node which has differing input vs. output channel counts, or which
-			is a mixer, is likely to result in a broken graph.
- 
-		By default, the engine is connected to an audio device and automatically renders in realtime. 
-		It can also be configured to operate in manual rendering mode, i.e. not connected to an
-		audio device and rendering in response to requests from the client, normally at or
-		faster than realtime rate.
+
+	An AVAudioEngine contains a group of connected AVAudioNodes ("nodes"), each of which performs
+	an audio signal generation, processing, or input/output task.
+	
+	Nodes are created separately and attached to the engine.
+
+	The engine supports dynamic connection, disconnection and removal of nodes while running,
+	with only minor limitations:
+	- all dynamic reconnections must occur upstream of a mixer
+	- while removals of effects will normally result in the automatic connection of the adjacent
+		nodes, removal of a node which has differing input vs. output channel counts, or which
+		is a mixer, is likely to result in a broken graph.
+
+	By default, the engine is connected to an audio device and automatically renders in realtime. 
+	It can also be configured to operate in manual rendering mode, i.e. not connected to an
+	audio device and rendering in response to requests from the client, normally at or
+	faster than realtime rate.
 */
 API_AVAILABLE(macos(10.10), ios(8.0), watchos(2.0), tvos(9.0))
 @interface AVAudioEngine : NSObject {
@@ -167,10 +166,10 @@
 /*! @method init
 	@abstract
 		Initialize a new engine.
-	@discussion
-		On creation, the engine is by default connected to an audio device and automatically renders 
-		in realtime. It can be configured to operate in manual rendering mode through 
-		`enableManualRenderingMode:format:maximumFrameCount:error:`.
+
+	On creation, the engine is by default connected to an audio device and automatically renders 
+	in realtime. It can be configured to operate in manual rendering mode through 
+	`enableManualRenderingMode:format:maximumFrameCount:error:`.
 */
 - (instancetype)init;
 
@@ -179,29 +178,29 @@
 		Take ownership of a new node.
 	@param node
 		The node to be attached to the engine.
-	@discussion
-		To support the instantiation of arbitrary AVAudioNode subclasses, instances are created
-		externally to the engine, but are not usable until they are attached to the engine via
-		this method. Thus the idiom, without ARC, is:
-
-<pre>
-// when building engine:
-AVAudioNode *_player;	// member of controller class (for example)
-...
-_player = [[AVAudioPlayerNode alloc] init];
-[engine attachNode: _player];
-...
-// when destroying engine (without ARC)
-[_player release];
-</pre>
+
+	To support the instantiation of arbitrary AVAudioNode subclasses, instances are created
+	externally to the engine, but are not usable until they are attached to the engine via
+	this method. Thus the idiom, without ARC, is:
+
+	```
+	// when building engine:
+	AVAudioNode *_player;	// member of controller class (for example)
+	...
+	_player = [[AVAudioPlayerNode alloc] init];
+	[engine attachNode: _player];
+	...
+	// when destroying engine (without ARC)
+	[_player release];
+	```
 */
 - (void)attachNode:(AVAudioNode *)node;
 
 /*!	@method detachNode:
 	@abstract
 		Detach a node previously attached to the engine.
-	@discussion
-		If necessary, the engine will safely disconnect the node before detaching it.
+
+	If necessary, the engine will safely disconnect the node before detaching it.
 */
 - (void)detachNode:(AVAudioNode *)node;
 
@@ -220,23 +219,23 @@
 		If non-nil, the format of the source node's output bus is set to this
 		format. In all cases, the format of the destination node's input bus is set to
 		match that of the source node's output bus.
-	@discussion
-		Nodes have input and output buses (AVAudioNodeBus). Use this method to establish
-		one-to-one connections betweeen nodes. Connections made using this method are always
-		one-to-one, never one-to-many or many-to-one.
-	
-		Note that any pre-existing connection(s) involving the source's output bus or the
-		destination's input bus will be broken.
+
+	Nodes have input and output buses (AVAudioNodeBus). Use this method to establish
+	one-to-one connections betweeen nodes. Connections made using this method are always
+	one-to-one, never one-to-many or many-to-one.
+
+	Note that any pre-existing connection(s) involving the source's output bus or the
+	destination's input bus will be broken.
 */
 - (void)connect:(AVAudioNode *)node1 to:(AVAudioNode *)node2 fromBus:(AVAudioNodeBus)bus1 toBus:(AVAudioNodeBus)bus2 format:(AVAudioFormat * __nullable)format;
 
 /*!	@method connect:to:format:
 	@abstract
 		Establish a connection between two nodes
-	@discussion
-		This calls connect:to:fromBus:toBus:format: using bus 0 on the source node,
-		and bus 0 on the destination node, except in the case of a destination which is a mixer,
-		in which case the destination is the mixer's nextAvailableInputBus.
+
+	This calls connect:to:fromBus:toBus:format: using bus 0 on the source node,
+	and bus 0 on the destination node, except in the case of a destination which is a mixer,
+	in which case the destination is the mixer's nextAvailableInputBus.
 */
 - (void)connect:(AVAudioNode *)node1 to:(AVAudioNode *)node2 format:(AVAudioFormat * __nullable)format;
 
@@ -254,26 +253,26 @@
 		If non-nil, the format of the source node's output bus is set to this
 		format. In all cases, the format of the destination nodes' input bus is set to
 		match that of the source node's output bus
-	@discussion
-		Use this method to establish connections from a source node to multiple destination nodes.
-		Connections made using this method are either one-to-one (when a single destination
-		connection is specified) or one-to-many (when multiple connections are specified), but 
-		never many-to-one.
-
-		To incrementally add a new connection to a source node, use this method with an array
-		of AVAudioConnectionPoint objects comprising of pre-existing connections (obtained from
-		`outputConnectionPointsForNode:outputBus:`) and the new connection.
- 
-		Note that any pre-existing connection involving the destination's input bus will be 
-		broken. And, any pre-existing connection on source node which is not a part of the
-		specified destination connection array will also be broken.
-
-		Also note that when the output of a node is split into multiple paths, all the paths
-		must render at the same rate until they reach a common mixer.
-		In other words, starting from the split node until the common mixer node where all split 
-		paths terminate, you cannot have:
-			- any AVAudioUnitTimeEffect
-			- any sample rate conversion
+
+	Use this method to establish connections from a source node to multiple destination nodes.
+	Connections made using this method are either one-to-one (when a single destination
+	connection is specified) or one-to-many (when multiple connections are specified), but 
+	never many-to-one.
+
+	To incrementally add a new connection to a source node, use this method with an array
+	of AVAudioConnectionPoint objects comprising of pre-existing connections (obtained from
+	`outputConnectionPointsForNode:outputBus:`) and the new connection.
+
+	Note that any pre-existing connection involving the destination's input bus will be 
+	broken. And, any pre-existing connection on source node which is not a part of the
+	specified destination connection array will also be broken.
+
+	Also note that when the output of a node is split into multiple paths, all the paths
+	must render at the same rate until they reach a common mixer.
+	In other words, starting from the split node until the common mixer node where all split 
+	paths terminate, you cannot have:
+		- any AVAudioUnitTimeEffect
+		- any sample rate conversion
 */
 - (void)connect:(AVAudioNode *)sourceNode toConnectionPoints:(NSArray<AVAudioConnectionPoint *> *)destNodes fromBus:(AVAudioNodeBus)sourceBus format:(AVAudioFormat * __nullable)format API_AVAILABLE(macos(10.11), ios(9.0), watchos(2.0), tvos(9.0));
 
@@ -292,8 +291,8 @@
 		Remove a connection between two nodes.
 	@param node 
 		The node whose inputs are to be disconnected
-	@discussion
-		Connections are broken on each of the node's input busses.
+
+	Connections are broken on each of the node's input busses.
 */
 - (void)disconnectNodeInput:(AVAudioNode *)node;
 
@@ -312,17 +311,17 @@
 		Remove a connection between two nodes.
 	@param node 
 		The node whose outputs are to be disconnected
-	@discussion
-		Connections are broken on each of the node's output busses.
+
+	Connections are broken on each of the node's output busses.
 */
 - (void)disconnectNodeOutput:(AVAudioNode *)node;
 
 /*!	@method prepare
 	@abstract
 		Prepare the engine for starting.
-	@discussion
-		This method preallocates many of the resources the engine requires in order to start.
-		It can be used to be able to start more responsively.
+
+	This method preallocates many of the resources the engine requires in order to start.
+	It can be used to be able to start more responsively.
 */
 - (void)prepare;
 
@@ -331,43 +330,43 @@
 		Start the engine.
 	@return
 		YES for success
-	@discussion
-		Calls prepare if it has not already been called since stop.
-	
-		When the engine is rendering to/from an audio device, starts the audio hardware via the
-		AVAudioInputNode and/or AVAudioOutputNode instances in the engine. Audio begins to flow 
-		through the engine.
-		Reasons for potential failure to start in this mode include:
-		1. There is problem in the structure of the graph. Input can't be routed to output or to a
-			recording tap through converter type nodes.
-		2. An AVAudioSession error.
-		3. The driver failed to start the hardware.
- 
-		In manual rendering mode, prepares the engine to render when requested by the client.
+
+	Calls prepare if it has not already been called since stop.
+
+	When the engine is rendering to/from an audio device, starts the audio hardware via the
+	AVAudioInputNode and/or AVAudioOutputNode instances in the engine. Audio begins to flow 
+	through the engine.
+	Reasons for potential failure to start in this mode include:
+	1. There is problem in the structure of the graph. Input can't be routed to output or to a
+		recording tap through converter type nodes.
+	2. An AVAudioSession error.
+	3. The driver failed to start the hardware.
+
+	In manual rendering mode, prepares the engine to render when requested by the client.
 */
 - (BOOL)startAndReturnError:(NSError **)outError;
 
 /*!	@method pause
 	@abstract
 		Pause the engine.
-	@discussion
-		When the engine is rendering to/from an audio device, stops the audio hardware and the flow
-		of audio through the engine. When operating in this mode, it is recommended that the engine
-		be paused or stopped (as applicable) when not in use, to minimize power consumption.
 
-		Pausing the engine does not deallocate the resources allocated by prepare. Resume the
-		engine by invoking start again.
+	When the engine is rendering to/from an audio device, stops the audio hardware and the flow
+	of audio through the engine. When operating in this mode, it is recommended that the engine
+	be paused or stopped (as applicable) when not in use, to minimize power consumption.
+
+	Pausing the engine does not deallocate the resources allocated by prepare. Resume the
+	engine by invoking start again.
 */
 - (void)pause;
 
 /*!	@method reset
 	@abstract reset
 		Reset all of the nodes in the engine.
-	@discussion
-		This will reset all of the nodes in the engine. This is useful, for example, for silencing
-		reverb and delay tails.
- 
-		In manual rendering mode, the render timeline is reset to a sample time of zero.
+
+	This will reset all of the nodes in the engine. This is useful, for example, for silencing
+	reverb and delay tails.
+
+	In manual rendering mode, the render timeline is reset to a sample time of zero.
 */
 - (void)reset;
 
@@ -391,10 +390,10 @@
 	@return	
 		An AVAudioConnectionPoint object with connection information on the node's
 		specified input bus.
-	@discussion
-		Connections are always one-to-one or one-to-many, never many-to-one.
- 
-		Returns nil if there is no connection on the node's specified input bus.
+
+	Connections are always one-to-one or one-to-many, never many-to-one.
+
+	Returns nil if there is no connection on the node's specified input bus.
 */
 - (AVAudioConnectionPoint * __nullable)inputConnectionPointForNode:(AVAudioNode *)node inputBus:(AVAudioNodeBus)bus API_AVAILABLE(macos(10.11), ios(9.0), watchos(2.0), tvos(9.0));
 
@@ -408,10 +407,10 @@
 	@return
 		An array of AVAudioConnectionPoint objects with connection information on the node's
 		specified output bus.
-	@discussion
-		Connections are always one-to-one or one-to-many, never many-to-one.
- 
-		Returns an empty array if there are no connections on the node's specified output bus.
+
+	Connections are always one-to-one or one-to-many, never many-to-one.
+
+	Returns an empty array if there are no connections on the node's specified output bus.
 */
 - (NSArray<AVAudioConnectionPoint *> *)outputConnectionPointsForNode:(AVAudioNode *)node outputBus:(AVAudioNodeBus)bus API_AVAILABLE(macos(10.11), ios(9.0), watchos(2.0), tvos(9.0));
 
@@ -426,42 +425,42 @@
 /*! @property outputNode
 	@abstract
 		The engine's singleton output node.
-	@discussion
-		Audio output is performed via an output node. The engine creates a singleton on demand when
-		this property is first accessed. Connect another node to the input of the output node, or
-		obtain a mixer that is connected there by default, using the "mainMixerNode" property.
- 
-		When the engine is rendering to/from an audio device, the AVAudioSesssion category and/or
-		availability of hardware determine whether an app can perform output. Check the output
-		format of output node (i.e. hardware format) for non-zero sample rate and channel count to
-		see if output is enabled. 
-		Trying to perform output through the output node when it is not enabled or available will 
-		cause the engine to throw an error (when possible) or an exception.
- 
-		In manual rendering mode, the output format of the output node will determine the
-		render format of the engine. It can be changed through
-		`enableManualRenderingMode:format:maximumFrameCount:error:`.
+
+	Audio output is performed via an output node. The engine creates a singleton on demand when
+	this property is first accessed. Connect another node to the input of the output node, or
+	obtain a mixer that is connected there by default, using the "mainMixerNode" property.
+
+	When the engine is rendering to/from an audio device, the AVAudioSesssion category and/or
+	availability of hardware determine whether an app can perform output. Check the output
+	format of output node (i.e. hardware format) for non-zero sample rate and channel count to
+	see if output is enabled. 
+	Trying to perform output through the output node when it is not enabled or available will 
+	cause the engine to throw an error (when possible) or an exception.
+
+	In manual rendering mode, the output format of the output node will determine the
+	render format of the engine. It can be changed through
+	`enableManualRenderingMode:format:maximumFrameCount:error:`.
 */
 @property (readonly, nonatomic) AVAudioOutputNode *outputNode;
 
 /*! @property inputNode
 	@abstract
 		The engine's singleton input node.
-	@discussion
-		Audio input is performed via an input node. The engine creates a singleton on demand when
-		this property is first accessed. To receive input, connect another node from the output of 
-		the input node, or create a recording tap on it.
- 
-		When the engine is rendering to/from an audio device, the AVAudioSesssion category and/or
-		availability of hardware determine whether an app can perform input (e.g. input hardware is
-		not available on tvos). Check for the input node's input format (i.e. hardware format) for
-		non-zero sample rate and channel count to see if input is enabled.
-		Trying to perform input through the input node when it is not enabled or available will 
-		cause the engine to throw an error (when possible) or an exception.
-
-		In manual rendering mode, the input node can be used to synchronously supply data to
-		the engine while it is rendering (see 
-		`AVAudioInputNode(setManualRenderingInputPCMFormat:inputBlock:)`.
+
+	Audio input is performed via an input node. The engine creates a singleton on demand when
+	this property is first accessed. To receive input, connect another node from the output of 
+	the input node, or create a recording tap on it.
+
+	When the engine is rendering to/from an audio device, the AVAudioSesssion category and/or
+	availability of hardware determine whether an app can perform input (e.g. input hardware is
+	not available on tvos). Check for the input node's input format (i.e. hardware format) for
+	non-zero sample rate and channel count to see if input is enabled.
+	Trying to perform input through the input node when it is not enabled or available will 
+	cause the engine to throw an error (when possible) or an exception.
+
+	In manual rendering mode, the input node can be used to synchronously supply data to
+	the engine while it is rendering (see 
+	`AVAudioInputNode(setManualRenderingInputPCMFormat:inputBlock:)`.
 */
 @property (readonly, nonatomic) AVAudioInputNode *inputNode  API_AVAILABLE(macos(10.10), ios(8.0), watchos(4.0), tvos(11.0));
 
@@ -469,18 +468,18 @@
 /*! @property mainMixerNode
 	@abstract
 		The engine's optional singleton main mixer node.
-	@discussion
-		The engine will construct a singleton main mixer and connect it to the outputNode on demand,
-		when this property is first accessed. You can then connect additional nodes to the mixer.
-
-		If the client has never explicitly set the connection format between the mainMixerNode and
-		the outputNode, the engine will always set/update the format to track the format of the outputNode
-		on (re)start, even after an AVAudioEngineConfigurationChangeNotification.
-		Otherwise, it's the client's responsibility to set/update this connection format after an
-		AVAudioEngineConfigurationChangeNotification.
- 
-		By default, the mixer's output format (sample rate and channel count) will track the format 
-		of the output node. You may however make the connection explicitly with a different format.
+
+	The engine will construct a singleton main mixer and connect it to the outputNode on demand,
+	when this property is first accessed. You can then connect additional nodes to the mixer.
+
+	If the client has never explicitly set the connection format between the mainMixerNode and
+	the outputNode, the engine will always set/update the format to track the format of the outputNode
+	on (re)start, even after an AVAudioEngineConfigurationChangeNotification.
+	Otherwise, it's the client's responsibility to set/update this connection format after an
+	AVAudioEngineConfigurationChangeNotification.
+
+	By default, the mixer's output format (sample rate and channel count) will track the format 
+	of the output node. You may however make the connection explicitly with a different format.
 */
 @property (readonly, nonatomic) AVAudioMixerNode *mainMixerNode;
 
@@ -495,19 +494,19 @@
 		When auto shutdown is enabled, the engine can start and stop the audio hardware dynamically,
 		to conserve power. This is the enforced behavior on watchOS and can be optionally enabled on
 		other platforms.
-	@discussion
-		To conserve power, it is advised that the client pause/stop the engine when not in use.
-		But when auto shutdown is enabled, the engine will stop the audio hardware if it was running 
-		idle for a certain duration, and restart it later when required.
-		Note that, because this operation is dynamic, it may affect the start times of the source 
-		nodes (e.g. `AVAudioPlayerNode`), if the engine has to resume from its shutdown state.
- 
-		On watchOS, auto shutdown is always enabled. On other platforms, it is disabled by
-		default, but the client can enable it if needed.
- 
-		This property is applicable only when the engine is rendering to/from an audio device. If
-		the value is changed when the engine is in manual rendering mode, it will take effect
-		whenever the engine is switched to render to/from the audio device.
+
+	To conserve power, it is advised that the client pause/stop the engine when not in use.
+	But when auto shutdown is enabled, the engine will stop the audio hardware if it was running 
+	idle for a certain duration, and restart it later when required.
+	Note that, because this operation is dynamic, it may affect the start times of the source 
+	nodes (e.g. `AVAudioPlayerNode`), if the engine has to resume from its shutdown state.
+
+	On watchOS, auto shutdown is always enabled. On other platforms, it is disabled by
+	default, but the client can enable it if needed.
+
+	This property is applicable only when the engine is rendering to/from an audio device. If
+	the value is changed when the engine is in manual rendering mode, it will take effect
+	whenever the engine is switched to render to/from the audio device.
 */
 @property (nonatomic, getter=isAutoShutdownEnabled) BOOL autoShutdownEnabled API_AVAILABLE(macos(10.13), ios(11.0), tvos(11.0)) API_UNAVAILABLE(watchos);
 
@@ -522,52 +521,60 @@
 
 /*!	@method enableManualRenderingMode:format:maximumFrameCount:error:
 	@abstract
-		Set the engine to operate in manual rendering mode with the specified render format and
+		Set the engine to operate in a manual rendering mode with the specified render format and
 		maximum frame count.
+	@param mode
+		The manual rendering mode to use.
 	@param pcmFormat
-		The format of the output PCM audio data from the engine
+		The format of the output PCM audio data from the engine.
 	@param maximumFrameCount
 		The maximum number of PCM sample frames the engine will be asked to produce in any single
-		render call
+		render call.
  	@param outError
 		On exit, if the engine cannot switch to the manual rendering mode, a description of the
-		error (see `AVAudioEngineManualRenderingError` for the possible errors)
+		error (see `AVAudioEngineManualRenderingError` for the possible errors).
 	@return
-		YES for success
-	@discussion
-		Use this method to configure the engine to render in response to requests from the client.
- 
-		The engine must be in a stopped state before calling this method.
-		The render format must be a PCM format and match the format of the buffer to which
-		the engine is asked to render (see `renderOffline:toBuffer:error:`).
- 
-		The input data in manual rendering mode can be supplied through the source nodes, e.g.
-		`AVAudioPlayerNode`, `AVAudioInputNode` etc.
- 
- 		When switching to manual rendering mode, the engine:
-		1. Switches the input and output nodes to manual rendering mode. Their input and output
-		   formats may change.
-		2. Removes any taps previously installed on the input and output nodes.
-		3. Maintains all the engine connections as is.
+		YES for success.
+
+	Use this method to configure the engine to render in response to requests from the client.
 
-		Reasons for potential failure when switching to manual rendering mode include:
-		- Engine is not in a stopped state.
+	The engine must be in a stopped state before calling this method.
+	The render format must be a PCM format and match the format of the buffer to which
+	the engine is asked to render (see `renderOffline:toBuffer:error:`).
+
+	It is advised to enable manual rendering mode soon after the engine is created, and
+	before accessing any of mainMixerNode, inputNode or outputNode of the engine.
+	Otherwise, accessing or interacting with the engine before enabling manual rendering
+	mode could have the unintended side-effect of configuring the hardware for device-rendering
+	mode.
+
+	The input data in manual rendering mode can be supplied through the source nodes, e.g.
+	`AVAudioPlayerNode`, `AVAudioInputNode` etc.
+
+	When switching to manual rendering mode, the engine:
+	1. Switches the input and output nodes to manual rendering mode. Their input and output
+	   formats may change.
+	2. Removes any taps previously installed on the input and output nodes.
+	3. Maintains all the engine connections as is.
+
+	Reasons for potential failure when switching to manual rendering mode include:
+	- Engine is not in a stopped state.
 */
 - (BOOL)enableManualRenderingMode:(AVAudioEngineManualRenderingMode)mode format:(AVAudioFormat *)pcmFormat maximumFrameCount:(AVAudioFrameCount)maximumFrameCount error:(NSError **)outError API_AVAILABLE(macos(10.13), ios(11.0), watchos(4.0), tvos(11.0));
 
 /*!	@method disableManualRenderingMode
 	@abstract
 		Set the engine to render to/from an audio device.
-	@discussion
- 		When disabling the manual rendering mode, the engine:
-		1. Stops and resets itself (see `stop` and `reset`).
-		2. Switches the output/input nodes to render to/from an audio device. Their input and
-		   output formats may change.
-		3. Removes any taps previously installed on the input and output nodes.
-		4. Maintains all the engine connections as is.
- 
-		Calling this method when the engine is already rendering to/from an audio device has no 
-		effect.
+
+	When disabling the manual rendering mode, the engine:
+	1. Stops and resets itself (see `stop` and `reset`).
+	2. Switches the output/input nodes to render to/from an audio device. Their input and
+	   output formats may change.
+	3. Removes any taps previously installed on the input and output nodes.
+	4. Maintains all the engine connections as is.
+
+	Calling this method when the engine is already rendering to/from an audio device has no 
+	effect.
 */
 - (void)disableManualRenderingMode API_AVAILABLE(macos(10.13), ios(11.0), watchos(4.0), tvos(11.0));
 
@@ -585,42 +592,42 @@
 		One of the status codes from `AVAudioEngineManualRenderingStatus`. Irrespective of the
 		returned status code, on exit, the output buffer's frameLength will indicate the number of
 		PCM samples rendered by the engine
-	@discussion
-		The engine must be in the offline manual rendering mode 
-		(`AVAudioEngineManualRenderingModeOffline`) and started before calling this method.
- 
-		The format of the buffer must match the render format set through 
-		`enableManualRenderingMode:format:maximumFrameCount:error:`. The buffer capacity must be
-		greater than or equal to the number of samples asked to render.
-		On exit, the buffer's frameLength will indicate the number of PCM samples rendered by the 
-		engine.
- 
- 		The engine's timeline in manual rendering mode starts at a sample time of zero, and is in
-		terms of the render format's sample rate. Resetting the engine (see `reset`) will reset the
-		timeline back to zero.
+
+	The engine must be in the offline manual rendering mode 
+	(`AVAudioEngineManualRenderingModeOffline`) and started before calling this method.
  
- 		When rendering in `AVAudioEngineManualRenderingModeRealtime`, this ObjC render method 
-		must not be used, an error is returned otherwise. Use the block based render call
-		(`manualRenderingBlock`) in that mode instead.
+	The format of the buffer must match the render format set through 
+	`enableManualRenderingMode:format:maximumFrameCount:error:`. The buffer capacity must be
+	greater than or equal to the number of samples asked to render.
+	On exit, the buffer's frameLength will indicate the number of PCM samples rendered by the 
+	engine.
+
+	The engine's timeline in manual rendering mode starts at a sample time of zero, and is in
+	terms of the render format's sample rate. Resetting the engine (see `reset`) will reset the
+	timeline back to zero.
+
+	When rendering in `AVAudioEngineManualRenderingModeRealtime`, this ObjC render method 
+	must not be used, an error is returned otherwise. Use the block based render call
+	(`manualRenderingBlock`) in that mode instead.
 */
 - (AVAudioEngineManualRenderingStatus)renderOffline:(AVAudioFrameCount)numberOfFrames toBuffer:(AVAudioPCMBuffer *)buffer error:(NSError **)outError API_AVAILABLE(macos(10.13), ios(11.0), watchos(4.0), tvos(11.0)) __attribute__((swift_error(nonnull_error)));
 
 /*!	@property manualRenderingBlock
 	@abstract
 		Block to render the engine operating in manual rendering mode
-	@discussion
-		This block based render call must be used to render the engine when operating in
-		`AVAudioEngineManualRenderingModeRealtime`. In this mode, the engine operates under
-		realtime constraints and will not make any blocking call (e.g. calling libdispatch, blocking 
-		on a mutex, allocating memory etc.) while rendering. 
- 
-		Before invoking the rendering functionality, client must fetch this block and cache the
-		result. The block can then be called from a realtime context, without any possibility of 
-		blocking.
- 
-		When rendering in `AVAudioEngineManualRenderingModeOffline`, either this block based render
-		call or	`renderOffline:toBuffer:error:` ObjC method can be used.
-		All the rules outlined in `renderOffline:toBuffer:error:` are applicable here as well.
+
+	This block based render call must be used to render the engine when operating in
+	`AVAudioEngineManualRenderingModeRealtime`. In this mode, the engine operates under
+	realtime constraints and will not make any blocking call (e.g. calling libdispatch, blocking 
+	on a mutex, allocating memory etc.) while rendering. 
+
+	Before invoking the rendering functionality, client must fetch this block and cache the
+	result. The block can then be called from a realtime context, without any possibility of 
+	blocking.
+
+	When rendering in `AVAudioEngineManualRenderingModeOffline`, either this block based render
+	call or	`renderOffline:toBuffer:error:` ObjC method can be used.
+	All the rules outlined in `renderOffline:toBuffer:error:` are applicable here as well.
 */
 @property (readonly, nonatomic) AVAudioEngineManualRenderingBlock manualRenderingBlock API_AVAILABLE(macos(10.13), ios(11.0), watchos(4.0), tvos(11.0));
 
@@ -634,18 +641,18 @@
 /*! @property manualRenderingMode
 	@abstract
 		The manual rendering mode configured on the engine
-	@discussion
-		This property is meaningful only when the engine is operating in manual rendering mode,
-		i.e. when `isInManualRenderingMode` returns true.
+
+	This property is meaningful only when the engine is operating in manual rendering mode,
+	i.e. when `isInManualRenderingMode` returns true.
 */
 @property (readonly, nonatomic) AVAudioEngineManualRenderingMode manualRenderingMode API_AVAILABLE(macos(10.13), ios(11.0), watchos(4.0), tvos(11.0));
 
 /*! @property manualRenderingFormat
 	@abstract
 		The render format of the engine in manual rendering mode.
-	@discussion
-		Querying this property when the engine is not in manual rendering mode will return an
-		invalid format, with zero sample rate and channel count.
+
+	Querying this property when the engine is not in manual rendering mode will return an
+	invalid format, with zero sample rate and channel count.
 */
 @property (readonly, nonatomic) AVAudioFormat *manualRenderingFormat API_AVAILABLE(macos(10.13), ios(11.0), watchos(4.0), tvos(11.0));
 
@@ -653,18 +660,18 @@
 	@abstract
 		The maximum number of PCM sample frames the engine can produce in any single render call in 
 		the manual rendering mode.
-	@discussion
-		Querying this property when the engine is not in manual rendering mode will return zero.
+
+	Querying this property when the engine is not in manual rendering mode will return zero.
 */
 @property (readonly, nonatomic) AVAudioFrameCount manualRenderingMaximumFrameCount API_AVAILABLE(macos(10.13), ios(11.0), watchos(4.0), tvos(11.0));
 
 /*! @property manualRenderingSampleTime
 	@abstract
 		Indicates where the engine is on its render timeline in manual rendering mode.
-	@discussion
-		The timeline in manual rendering mode starts at a sample time of zero, and is in terms
-		of the render format's sample rate. Resetting the engine (see `reset`) will reset the
-		timeline back to zero.
+
+	The timeline in manual rendering mode starts at a sample time of zero, and is in terms
+	of the render format's sample rate. Resetting the engine (see `reset`) will reset the
+	timeline back to zero.
 */
 @property (readonly, nonatomic) AVAudioFramePosition manualRenderingSampleTime API_AVAILABLE(macos(10.13), ios(11.0), watchos(4.0), tvos(11.0));
 
@@ -686,18 +693,18 @@
         If non-nil, this block is called from the source node's `AUMIDIOutputEventBlock`
         on the realtime thread. The host can tap the MIDI data of the source node through
         this block. May be nil.
-    @discussion
-        Use this method to establish a MIDI only connection between a source node and a
-        destination node that has MIDI input capability.
-
-        The source node can only be a AVAudioUnit node of type `kAudioUnitType_MIDIProcessor`.
-        The destination node types can be `kAudioUnitType_MusicDevice`,
-        `kAudioUnitType_MusicEffect` or `kAudioUnitType_MIDIProcessor`.
 
-        Note that any pre-existing MIDI connection involving the destination will be broken.
+	Use this method to establish a MIDI only connection between a source node and a
+	destination node that has MIDI input capability.
+
+	The source node can only be a AVAudioUnit node of type `kAudioUnitType_MIDIProcessor`.
+	The destination node types can be `kAudioUnitType_MusicDevice`,
+	`kAudioUnitType_MusicEffect` or `kAudioUnitType_MIDIProcessor`.
 
-        Any client installed block on the source node's audio unit `AUMIDIOutputEventBlock`
-        will be overwritten when making the MIDI connection.
+	Note that any pre-existing MIDI connection involving the destination will be broken.
+
+	Any client installed block on the source node's audio unit `AUMIDIOutputEventBlock`
+	will be overwritten when making the MIDI connection.
  */
 - (void)connectMIDI:(AVAudioNode *)sourceNode to:(AVAudioNode *)destinationNode format:(AVAudioFormat * __nullable)format block:(AUMIDIOutputEventBlock __nullable)tapBlock API_AVAILABLE(macos(10.14), ios(12.0), watchos(5.0), tvos(12.0));
 
@@ -718,22 +725,22 @@
         If non-nil, this block is called from the source node's `AUMIDIOutputEventBlock`
         on the realtime thread. The host can tap the MIDI data of the source node through
         this block. May be nil.
-    @discussion
-        Use this method to establish a MIDI only connection between a source node and
-        multiple destination nodes.
-
-        The source node can only be a AVAudioUnit node of type `kAudioUnitType_MIDIProcessor`.
-        The destination node types can be `kAudioUnitType_MusicDevice`,
-        `kAudioUnitType_MusicEffect` or `kAudioUnitType_MIDIProcessor`.
-
-        MIDI connections made using this method are either one-to-one (when a single
-        destination connection is specified) or one-to-many (when multiple connections are
-        specified), but never many-to-one.
 
-        Note that any pre-existing connection involving the destination will be broken.
+	Use this method to establish a MIDI only connection between a source node and
+	multiple destination nodes.
+
+	The source node can only be a AVAudioUnit node of type `kAudioUnitType_MIDIProcessor`.
+	The destination node types can be `kAudioUnitType_MusicDevice`,
+	`kAudioUnitType_MusicEffect` or `kAudioUnitType_MIDIProcessor`.
+
+	MIDI connections made using this method are either one-to-one (when a single
+	destination connection is specified) or one-to-many (when multiple connections are
+	specified), but never many-to-one.
 
-        Any client installed block on the source node's audio unit `AUMIDIOutputEventBlock`
-        will be overwritten when making the MIDI connection.
+	Note that any pre-existing connection involving the destination will be broken.
+
+	Any client installed block on the source node's audio unit `AUMIDIOutputEventBlock`
+	will be overwritten when making the MIDI connection.
  */
 - (void)connectMIDI:(AVAudioNode *)sourceNode toNodes:(NSArray<AVAudioNode *> *)destinationNodes format:(AVAudioFormat * __nullable)format block:(AUMIDIOutputEventBlock __nullable)tapBlock API_AVAILABLE(macos(10.14), ios(12.0), watchos(5.0), tvos(12.0));
 
@@ -744,9 +751,9 @@
         The node whose MIDI output is to be disconnected.
     @param destinationNode
         The node whose MIDI input is to be disconnected.
-    @discussion
-        If a tap block is installed on the source node, it will be removed when the last
-        connection from the source node is removed.
+
+	If a tap block is installed on the source node, it will be removed when the last
+	connection from the source node is removed.
  */
 - (void)disconnectMIDI:(AVAudioNode *)sourceNode from:(AVAudioNode *)destinationNode API_AVAILABLE(macos(10.14), ios(12.0), watchos(5.0), tvos(12.0));
 
@@ -757,9 +764,9 @@
         The node whose MIDI output is to be disconnected.
     @param destinationNodes
         An array of AVAudioNodes specifying nodes whose MIDI input is to be disconnected.
-    @discussion
-        If a tap block is installed on the source node, it will be removed when the last
-        connection from the source node is removed.
+
+	If a tap block is installed on the source node, it will be removed when the last
+	connection from the source node is removed.
  */
 - (void)disconnectMIDI:(AVAudioNode *)sourceNode fromNodes:(NSArray<AVAudioNode *> *)destinationNodes API_AVAILABLE(macos(10.14), ios(12.0), watchos(5.0), tvos(12.0));
 
@@ -787,25 +794,27 @@
 	@abstract
 		A notification generated on engine configuration changes when rendering to/from an audio
 		device.
-	@discussion
-		Register for this notification on your engine instances, as follows:
-		
-		[[NSNotificationCenter defaultCenter] addObserver: myObject 
-			 selector:    @selector(handleInterruption:)
-			 name:        AVAudioEngineConfigurationChangeNotification
-			 object:      engine];
-
-		When the engine's I/O unit observes a change to the audio input or output hardware's
-		channel count or sample rate, the engine stops itself (see `AVAudioEngine(stop)`), and
-		issues this notification.
-		The nodes remain attached and connected with previously set formats. However, the app 
-		must reestablish connections if the connection formats need to change (e.g. in an 
-		input node chain, connections must follow the hardware sample rate, while in an output only
-		chain, the output node supports rate conversion).
- 
-		Note that the engine must not be deallocated from within the client's notification handler
-		because the callback happens on an internal dispatch queue and can deadlock while trying to 
-		synchronously teardown the engine.
+
+	Register for this notification on your engine instances, as follows:
+	
+	```
+	[[NSNotificationCenter defaultCenter] addObserver: myObject
+		 selector:    @selector(handleInterruption:)
+		 name:        AVAudioEngineConfigurationChangeNotification
+		 object:      engine];
+	```
+
+	When the engine's I/O unit observes a change to the audio input or output hardware's
+	channel count or sample rate, the engine stops itself (see `AVAudioEngine(stop)`), and
+	issues this notification.
+	The nodes remain attached and connected with previously set formats. However, the app
+	must reestablish connections if the connection formats need to change (e.g. in an
+	input node chain, connections must follow the hardware sample rate, while in an output only
+	chain, the output node supports rate conversion).
+
+	Note that the engine must not be deallocated from within the client's notification handler
+	because the callback happens on an internal dispatch queue and can deadlock while trying to
+	synchronously teardown the engine.
 */
 extern NSString *const AVAudioEngineConfigurationChangeNotification API_AVAILABLE(macos(10.10), ios(8.0), watchos(2.0), tvos(9.0));
 
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVAudioFile.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVAudioFile.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVAudioFile.h	2020-06-11 00:06:39.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVAudioFile.h	2020-07-17 21:42:31.000000000 -0400
@@ -5,7 +5,6 @@
 	Copyright (c) 2014-2015 Apple Inc. All Rights Reserved.
 */
 
-#import <AVFAudio/AVAudioTypes.h>
 #import <AVFAudio/AVAudioFormat.h>
 
 NS_ASSUME_NONNULL_BEGIN
@@ -16,7 +15,7 @@
 /*!
 	@class AVAudioFile
 	@abstract
-		AVAudioFile represents an audio file opened for reading or writing.
+		An audio file opened for reading or writing.
 	@discussion
 		Regardless of the file's actual format, reading and writing the file is done via 
 		`AVAudioPCMBuffer` objects, containing samples in an `AVAudioCommonFormat`,
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVAudioFormat.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVAudioFormat.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVAudioFormat.h	2020-06-11 00:06:39.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVAudioFormat.h	2020-07-17 15:49:26.000000000 -0400
@@ -5,7 +5,6 @@
 	Copyright (c) 2014-2015 Apple Inc. All Rights Reserved.
 */
 
-#import <AVFAudio/AVAudioTypes.h>
 #import <AVFAudio/AVAudioChannelLayout.h>
 
 #if __has_include(<CoreMedia/CMFormatDescription.h>)
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVAudioIONode.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVAudioIONode.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVAudioIONode.h	2020-06-11 00:06:39.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVAudioIONode.h	2020-07-17 21:40:31.000000000 -0400
@@ -86,6 +86,8 @@
 /*! @method setVoiceProcessingEnabled:error:
     @abstract
         Enable or disable voice processing on the IO node.
+	@param enabled
+		Whether voice processing is to be enabled.
     @param outError
         On exit, if the IO node cannot enable or diable voice processing, a description of the error
     @return
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVAudioMixing.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVAudioMixing.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVAudioMixing.h	2020-06-11 00:06:39.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVAudioMixing.h	2020-07-17 21:42:31.000000000 -0400
@@ -16,57 +16,57 @@
 /*! @protocol   AVAudioMixing
     @abstract   Protocol that defines properties applicable to the input bus of a mixer
                 node
-    @discussion
-        Nodes that conforms to the AVAudioMixing protocol can talk to a mixer node downstream,
-        specifically of type AVAudioMixerNode or AVAudioEnvironmentNode. The properties defined 
-        by this protocol apply to the respective input bus of the mixer node that the source node is 
-        connected to. Note that effect nodes cannot talk to their downstream mixer.
-
-		Properties can be set either on the source node, or directly on individual mixer connections.
-		Source node properties are:
-		- applied to all existing mixer connections when set
-		- applied to new mixer connections
-		- preserved upon disconnection from mixers
-		- not affected by connections/disconnections to/from mixers
-		- not affected by any direct changes to properties on individual mixer connections
-
-		Individual mixer connection properties, when set, will override any values previously derived 
-		from the corresponding source node properties. However, if a source node property is 
-		subsequently set, it will override the corresponding property value of all individual mixer 
-		connections.
-		Unlike source node properties, individual mixer connection properties are not preserved upon
-		disconnection (see `AVAudioMixing(destinationForMixer:bus:)` and `AVAudioMixingDestination`).
-
-		Source nodes that are connected to a mixer downstream can be disconnected from
-		one mixer and connected to another mixer with source node's mixing settings intact.
-		For example, an AVAudioPlayerNode that is being used in a gaming scenario can set up its 
-		3D mixing settings and then move from one environment to another.
+
+	Nodes that conform to the AVAudioMixing protocol can talk to a mixer node downstream,
+	specifically of type AVAudioMixerNode or AVAudioEnvironmentNode. The properties defined
+	by this protocol apply to the respective input bus of the mixer node that the source node is
+	connected to. Note that effect nodes cannot talk to their downstream mixer.
+
+	Properties can be set either on the source node, or directly on individual mixer connections.
+	Source node properties are:
+	- applied to all existing mixer connections when set
+	- applied to new mixer connections
+	- preserved upon disconnection from mixers
+	- not affected by connections/disconnections to/from mixers
+	- not affected by any direct changes to properties on individual mixer connections
+
+	Individual mixer connection properties, when set, will override any values previously derived
+	from the corresponding source node properties. However, if a source node property is
+	subsequently set, it will override the corresponding property value of all individual mixer
+	connections.
+	Unlike source node properties, individual mixer connection properties are not preserved upon
+	disconnection (see `AVAudioMixing(destinationForMixer:bus:)` and `AVAudioMixingDestination`).
+
+	Source nodes that are connected to a mixer downstream can be disconnected from
+	one mixer and connected to another mixer with source node's mixing settings intact.
+	For example, an AVAudioPlayerNode that is being used in a gaming scenario can set up its
+	3D mixing settings and then move from one environment to another.
 */
 API_AVAILABLE(macos(10.10), ios(8.0), watchos(2.0), tvos(9.0))
 @protocol AVAudioMixing <AVAudioStereoMixing, AVAudio3DMixing>
 
-/*! @method destinationForMixer:bus:
-	@abstract Returns the AVAudioMixingDestination object corresponding to specified mixer node and
+/*! @abstract Returns the AVAudioMixingDestination object corresponding to specified mixer node and
 		its input bus
-	@discussion
-		When a source node is connected to multiple mixers downstream, setting AVAudioMixing 
-		properties directly on the source node will apply the change to all the mixers downstream. 
-		If you want to set/get properties on a specific mixer, use this method to get the 
-		corresponding AVAudioMixingDestination and set/get properties on it. 
- 
-		Note:
-		- Properties set on individual AVAudioMixingDestination instances will not reflect at the
-			source node level.
-
-		- AVAudioMixingDestination reference returned by this method could become invalid when
-			there is any disconnection between the source and the mixer node. Hence this reference
-			should not be retained and should be fetched every time you want to set/get properties 
-			on a specific mixer.
- 
-		If the source node is not connected to the specified mixer/input bus, this method
-		returns nil.
-		Calling this on an AVAudioMixingDestination instance returns self if the specified
-		mixer/input bus match its connection point, otherwise returns nil.
+
+	When a source node is connected to multiple mixers downstream, setting AVAudioMixing
+	properties directly on the source node will apply the change to all the mixers downstream.
+	If you want to set/get properties on a specific mixer, use this method to get the
+	corresponding AVAudioMixingDestination and set/get properties on it.
+
+	Note:
+	- Properties set on individual AVAudioMixingDestination instances will not reflect at the
+		source node level.
+
+	- AVAudioMixingDestination reference returned by this method could become invalid when
+		there is any disconnection between the source and the mixer node. Hence this reference
+		should not be retained and should be fetched every time you want to set/get properties
+		on a specific mixer.
+
+	If the source node is not connected to the specified mixer/input bus, this method
+	returns nil.
+	
+	Calling this on an AVAudioMixingDestination instance returns self if the specified
+	mixer/input bus matches its connection point, otherwise, it returns nil.
 */
 - (nullable AVAudioMixingDestination *)destinationForMixer:(AVAudioNode *)mixer bus:(AVAudioNodeBus)bus API_AVAILABLE(macos(10.11), ios(9.0), watchos(2.0), tvos(9.0));
 
@@ -102,54 +102,53 @@
 
 /*! @enum AVAudio3DMixingRenderingAlgorithm
     @abstract   Types of rendering algorithms available per input bus of the environment node
-    @discussion
-        The rendering algorithms differ in terms of quality and cpu cost. 
-        AVAudio3DMixingRenderingAlgorithmEqualPowerPanning is the simplest panning algorithm and also 
-        the least expensive computationally.
- 
-        When rendering to multi-channel hardware, audio data will only be rendered to channels 1 & 2
-        with all rendering algorithms except AVAudio3DMixingRenderingAlgorithmSoundField and
-        AVAudio3DMixingRenderingAlgorithmAuto.
- 
-        AVAudio3DMixingRenderingAlgorithmEqualPowerPanning
-            EqualPowerPanning merely pans the data of the mixer bus into a stereo field. This 
-            algorithm is analogous to the pan knob found on a mixing board channel strip. 
- 
-        AVAudio3DMixingRenderingAlgorithmSphericalHead
-            SphericalHead is designed to emulate 3 dimensional space in headphones by simulating 
-            inter-aural time delays and other spatial cues. SphericalHead is slightly less CPU 
-            intensive than the HRTF algorithm.
- 
-        AVAudio3DMixingRenderingAlgorithmHRTF
-            HRTF (Head Related Transfer Function) is a high quality algorithm using filtering to 
-            emulate 3 dimensional space in headphones. HRTF is a cpu intensive algorithm.
- 
-        AVAudio3DMixingRenderingAlgorithmHRTFHQ
-            Higher quality HRTF rendering algorithm compared to AVAudio3DMixingRenderingAlgorithmHRTF.
-            Improvements have been made to the overall frequency response and localization of
-            sources in a 3D space.
- 
-        AVAudio3DMixingRenderingAlgorithmSoundField
-            SoundField is designed for rendering to multi channel hardware. The mixer takes data 
-            being rendered with SoundField and distributes it amongst all the output channels with 
-            a weighting toward the location in which the sound derives. It is very effective for 
-            ambient sounds, which may derive from a specific location in space, yet should be heard 
-            through the listener's entire space.
- 
-        AVAudio3DMixingRenderingAlgorithmStereoPassThrough
-            StereoPassThrough should be used when no localization is desired for the source data. 
-            Setting this algorithm tells the mixer to pass the input channels to output without
-            localization. If the input and output AudioChannelLayouts differ, mixing is done
-            according to the kAudioFormatProperty_MatrixMixMap property of the layouts.
- 
-        AVAudio3DMixingRenderingAlgorithmAuto
-            Automatically pick the highest-quality rendering algorithm available for current playback
-            hardware. The algorithm may not be identical to other existing algorithms and may change
-            in the future as new algorithms are developed. When using Manual Rendering modes or
-            wired output, it may be necessary to manually set the AVAudioEnvironmentNode's output
-            type. Multi-channel rendering requires setting a channel layout on the
-            AVAudioEnvironmentNode's output.
- 
+
+	The rendering algorithms differ in terms of quality and cpu cost.
+	AVAudio3DMixingRenderingAlgorithmEqualPowerPanning is the simplest panning algorithm and also
+	the least expensive computationally.
+
+	When rendering to multi-channel hardware, audio data will only be rendered to channels 1 & 2
+	with all rendering algorithms except AVAudio3DMixingRenderingAlgorithmSoundField and
+	AVAudio3DMixingRenderingAlgorithmAuto.
+
+	AVAudio3DMixingRenderingAlgorithmEqualPowerPanning
+		EqualPowerPanning merely pans the data of the mixer bus into a stereo field. This
+		algorithm is analogous to the pan knob found on a mixing board channel strip.
+
+	AVAudio3DMixingRenderingAlgorithmSphericalHead
+		SphericalHead is designed to emulate 3 dimensional space in headphones by simulating
+		inter-aural time delays and other spatial cues. SphericalHead is slightly less CPU
+		intensive than the HRTF algorithm.
+
+	AVAudio3DMixingRenderingAlgorithmHRTF
+		HRTF (Head Related Transfer Function) is a high quality algorithm using filtering to
+		emulate 3 dimensional space in headphones. HRTF is a cpu intensive algorithm.
+
+	AVAudio3DMixingRenderingAlgorithmHRTFHQ
+		Higher quality HRTF rendering algorithm compared to AVAudio3DMixingRenderingAlgorithmHRTF.
+		Improvements have been made to the overall frequency response and localization of
+		sources in a 3D space.
+
+	AVAudio3DMixingRenderingAlgorithmSoundField
+		SoundField is designed for rendering to multi channel hardware. The mixer takes data
+		being rendered with SoundField and distributes it amongst all the output channels with
+		a weighting toward the location in which the sound derives. It is very effective for
+		ambient sounds, which may derive from a specific location in space, yet should be heard
+		through the listener's entire space.
+
+	AVAudio3DMixingRenderingAlgorithmStereoPassThrough
+		StereoPassThrough should be used when no localization is desired for the source data.
+		Setting this algorithm tells the mixer to pass the input channels to output without
+		localization. If the input and output AudioChannelLayouts differ, mixing is done
+		according to the kAudioFormatProperty_MatrixMixMap property of the layouts.
+
+	AVAudio3DMixingRenderingAlgorithmAuto
+		Automatically pick the highest-quality rendering algorithm available for current playback
+		hardware. The algorithm may not be identical to other existing algorithms and may change
+		in the future as new algorithms are developed. When using Manual Rendering modes or
+		wired output, it may be necessary to manually set the AVAudioEnvironmentNode's output
+		type. Multi-channel rendering requires setting a channel layout on the
+		AVAudioEnvironmentNode's output.
 */
 typedef NS_ENUM(NSInteger, AVAudio3DMixingRenderingAlgorithm) {
     AVAudio3DMixingRenderingAlgorithmEqualPowerPanning      = 0,
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVAudioPlayer.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVAudioPlayer.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVAudioPlayer.h	2020-06-11 00:06:39.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVAudioPlayer.h	2020-07-17 06:24:09.000000000 -0400
@@ -6,7 +6,6 @@
 	Copyright 2008-2016 Apple Inc. All rights reserved.
 */
 
-#import <Foundation/Foundation.h>
 #import <AVFAudio/AVAudioFormat.h>
 #import <AVFAudio/AVAudioSettings.h>
 #if __has_include(<AVFAudio/AVAudioSession.h>)
@@ -38,13 +37,24 @@
 - (nullable instancetype)initWithContentsOfURL:(NSURL *)url fileTypeHint:(NSString * __nullable)utiString error:(NSError **)outError API_AVAILABLE(macos(10.9), ios(7.0), watchos(2.0), tvos(9.0));
 - (nullable instancetype)initWithData:(NSData *)data fileTypeHint:(NSString * __nullable)utiString error:(NSError **)outError API_AVAILABLE(macos(10.9), ios(7.0), watchos(2.0), tvos(9.0));
 
-/* transport control */
-/* methods that return BOOL return YES on success and NO on failure. */
-- (BOOL)prepareToPlay;	/* get ready to play the sound. happens automatically on play. */
-- (BOOL)play;			/* sound is played asynchronously. */
-- (BOOL)playAtTime:(NSTimeInterval)time API_AVAILABLE(macos(10.7), ios(4.0), watchos(2.0), tvos(9.0)); /* play a sound some time in the future. time is an absolute time based on and greater than deviceCurrentTime. */
-- (void)pause;			/* pauses playback, but remains ready to play. */
-- (void)stop;			/* stops playback. no longer ready to play. */
+/* Transport control */
+/* Methods that return BOOL return YES on success and NO on failure. */
+/* Get ready to play the sound. This happens automatically on play. */
+- (BOOL)prepareToPlay;
+
+/* This method starts the audio hardware synchronously (if not already running), and triggers the sound playback which is streamed asynchronously. */
+- (BOOL)play;
+
+/* This method starts the audio hardware synchronously (if not already running), and triggers the sound playback which is streamed asynchronously at the specified time in the future.
+ Time is an absolute time based on and greater than deviceCurrentTime. */
+- (BOOL)playAtTime:(NSTimeInterval)time API_AVAILABLE(macos(10.7), ios(4.0), watchos(2.0), tvos(9.0));
+
+/* Pauses playback, but remains ready to play. */
+- (void)pause;
+
+/* Synchronously stops playback, no longer ready to play.
+ NOTE: - This will block while releasing the audio hardware that was acquired upon calling play() or prepareToPlay() */
+- (void)stop;
 
 /* properties */
 
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVAudioRecorder.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVAudioRecorder.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVAudioRecorder.h	2020-06-11 00:06:39.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVAudioRecorder.h	2020-07-17 06:24:08.000000000 -0400
@@ -6,7 +6,6 @@
 	Copyright 2008-2016 Apple Inc. All rights reserved.
 */
 
-#import <Foundation/Foundation.h>
 #import <AVFAudio/AVAudioFormat.h>
 #import <AVFAudio/AVAudioSettings.h>
 #import <AVFAudio/AVAudioSession.h>
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVAudioRoutingArbiter.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVAudioRoutingArbiter.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVAudioRoutingArbiter.h	2020-06-11 00:06:39.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVAudioRoutingArbiter.h	2020-07-17 06:24:08.000000000 -0400
@@ -2,7 +2,7 @@
 /*!
     @file       AVAudioRoutingArbiter.h
     @framework  AudioSession.framework
-    @copyright  (c) 2020 by Apple, Inc., all rights reserved.
+    @copyright  (c) 2020 by Apple Inc. All rights reserved.
     @abstract   API's to allow macOS apps to participate in audio routing arbitration.
 
     @discussion
@@ -55,7 +55,7 @@
     @class      AVAudioRoutingArbiter
     @brief      The interface to participate in audio routing arbitration.
 */
-API_AVAILABLE(macos(10.16)) API_UNAVAILABLE(ios, watchos, tvos)
+API_AVAILABLE(macos(11.0)) API_UNAVAILABLE(ios, watchos, tvos)
 @interface AVAudioRoutingArbiter : NSObject
 
 - (instancetype)init NS_UNAVAILABLE;
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVAudioSequencer.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVAudioSequencer.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVAudioSequencer.h	2020-07-06 00:32:05.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVAudioSequencer.h	2020-07-17 06:24:08.000000000 -0400
@@ -289,9 +289,7 @@
 		events to the MIDI Endpoint.  See also MIDIDestinationCreate.  The endpoint cannot be
 		changed while the track's sequence is playing.
 */
-#if TARGET_OS_OSX || TARGET_OS_IOS
-@property (nonatomic) MIDIEndpointRef destinationMIDIEndpoint;
-#endif
+@property (nonatomic) MIDIEndpointRef destinationMIDIEndpoint __WATCHOS_UNAVAILABLE __TVOS_UNAVAILABLE;
 
 /*!	@property loopRange
 	@abstract The timestamp range in beats for the loop
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVAudioSession.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVAudioSession.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVAudioSession.h	2020-06-11 00:06:39.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVAudioSession.h	2020-07-17 15:48:19.000000000 -0400
@@ -2,7 +2,7 @@
 /*!
 	@file		AVAudioSession.h
 	@framework	AudioSession.framework
-	@copyright	© 2009-2019 Apple, Inc., all rights reserved.
+	@copyright	(c) 2009-2020 Apple Inc. All rights reserved.
 */
 
 #ifndef AudioSession_AVAudioSession_h
@@ -13,11 +13,7 @@
 // declared in AVAudioSession.h. They must be imported here to preserve backwards compatibility.
 #import <AVFAudio/AVAudioSessionRoute.h>
 #import <AVFAudio/AVAudioSessionTypes.h>
-#import <CoreAudio/CoreAudioTypes.h>
 #import <CoreAudioTypes/AudioSessionTypes.h>
-#import <Foundation/NSArray.h>
-#import <Foundation/NSDate.h> // for NSTimeInterval
-#import <Foundation/NSObject.h>
 
 NS_ASSUME_NONNULL_BEGIN
 
@@ -114,12 +110,15 @@
 /// Set allowHapticsAndSystemSoundsDuringRecording to YES in order to allow system sounds and haptics to play while the session is actively using audio input.
 /// Default value is NO.
 - (BOOL)setAllowHapticsAndSystemSoundsDuringRecording:(BOOL)inValue error:(NSError **)outError API_AVAILABLE(ios(13.0), watchos(6.0), tvos(13.0)) API_UNAVAILABLE(macos);
+
+/// Whether system sounds and haptics can play while the session is actively using audio input.
 @property(readonly) BOOL allowHapticsAndSystemSoundsDuringRecording API_AVAILABLE(ios(13.0), watchos(6.0), tvos(13.0)) API_UNAVAILABLE(macos);
 
 /// Returns an enum indicating whether the user has granted or denied permission to record, or has
 /// not been asked
 @property (readonly) AVAudioSessionRecordPermission recordPermission API_AVAILABLE(ios(8.0), watchos(4.0)) API_UNAVAILABLE(macos, tvos);
 
+
 /*!
  	@brief Checks to see if calling process has permission to record audio.
  
@@ -128,9 +127,7 @@
 	the block once the UI has been dismissed.  'granted' indicates whether permission has been
 	granted. Note that the block may be called in a different thread context.
 */
-typedef void (^PermissionBlock)(BOOL granted);
-
-- (void)requestRecordPermission:(PermissionBlock)response API_AVAILABLE(ios(7.0), watchos(4.0)) API_UNAVAILABLE(macos, tvos);
+- (void)requestRecordPermission:(void (^)(BOOL granted))response API_AVAILABLE(ios(7.0), watchos(4.0)) API_UNAVAILABLE(macos, tvos);
 
 /*!
     @brief Use this method to temporarily override the output to built-in speaker.
@@ -173,10 +170,10 @@
 	Therefore, we recommend that applications not activate their session from a thread where a long
 	blocking operation will be problematic. When deactivating a session, the caller is required to
 	first stop or pause all running I/Os (e.g. audio queues, players, recorders, converters,
-	remote I/Os, etc.). Starting in iOS 8, if the session has running IOs at the time that
+	remote I/Os, etc.). Starting in iOS 8, if the session has running I/Os at the time that
 	deactivation is requested, the session will be deactivated, but the method will return NO and
 	populate the NSError with the code property set to AVAudioSessionErrorCodeIsBusy to indicate the
-	misuse of the API. Prior to iOS 8, the session would have remained active if it had running IOs
+	misuse of the API. Prior to iOS 8, the session would have remained active if it had running I/Os
 	at the time of the deactivation request.
 */
 - (BOOL)setActive:(BOOL)active error:(NSError **)outError API_AVAILABLE(ios(3.0), watchos(2.0), tvos(9.0)) API_UNAVAILABLE(macos);
@@ -185,7 +182,7 @@
 /*!
     @brief Asynchronously activate the session.
  
-	This is relatively time consuming operation. The completion handler will be called when the
+	This is a relatively time consuming operation. The completion handler will be called when the
 	activation completes or if an error occurs while attempting to activate the session. If the
 	session is configured to use AVAudioSessionRouteSharingPolicyLongFormAudio on watchOS, this
 	method will also cause a route picker to be presented to the user in cases where an appropriate
@@ -225,7 +222,8 @@
 - (BOOL)setPreferredOutputNumberOfChannels:(NSInteger)count error:(NSError **)outError API_AVAILABLE(ios(7.0), tvos(9.0)) API_UNAVAILABLE(watchos, macos);
 @property (readonly) NSInteger preferredOutputNumberOfChannels API_AVAILABLE(ios(7.0), tvos(9.0)) API_UNAVAILABLE(watchos, macos);
 
-/* Sets the preferred input orientation. The input orientation determines which directions will be left and right
+/*! Sets the preferred input orientation.
+ The input orientation determines which directions will be left and right
  when a built-in mic data source with the AVAudioSessionPolarPatternStereo polar pattern is selected.
  Typically, this orientation should match how the user is holding the device while recording, which will match
  the application's interface orientation when a single app is on the screen.
@@ -234,7 +232,7 @@
 - (BOOL)setPreferredInputOrientation:(AVAudioStereoOrientation)orientation error:(NSError **)outError API_AVAILABLE(ios(14.0)) API_UNAVAILABLE(watchos, tvos, macos);
 @property (readonly) AVAudioStereoOrientation preferredInputOrientation API_AVAILABLE(ios(14.0)) API_UNAVAILABLE(watchos, tvos, macos);
 
-/* Describes the orientation of the input data source (valid for the built-in mic input data source when a stereo polar pattern is selected). */
+/// Describes the orientation of the input data source (valid for the built-in mic input data source when a stereo polar pattern is selected).
 @property (readonly) AVAudioStereoOrientation inputOrientation API_AVAILABLE(ios(14.0)) API_UNAVAILABLE(watchos, tvos, macos);
 
 /// Returns the largest number of audio input channels available for the current route
@@ -274,22 +272,24 @@
 	properties and methods for data source selection below are equivalent to the properties and
 	methods on AVAudioSessionPortDescription. The methods below only apply to the currently routed
 	ports.
+	
+	Key-value observable.
 */
-
-/// Key-value observable.
 @property (readonly, nullable) NSArray<AVAudioSessionDataSourceDescription *> *inputDataSources API_AVAILABLE(ios(6.0), watchos(2.0), tvos(9.0)) API_UNAVAILABLE(macos);
 
-/// Get and set the currently selected data source.  Will be nil if no data sources are available.
-/// Setting a nil value will clear the data source preference.
+/// Obtain the currently selected input data source.  Will be nil if no data sources are available.
 @property (readonly, nullable) AVAudioSessionDataSourceDescription *inputDataSource API_AVAILABLE(ios(6.0), watchos(2.0), tvos(9.0)) API_UNAVAILABLE(macos);
+
+/// Select a new input data source. Setting a nil value will clear the data source preference.
 - (BOOL)setInputDataSource:(nullable AVAudioSessionDataSourceDescription *)dataSource error:(NSError **)outError API_AVAILABLE(ios(6.0), tvos(9.0)) API_UNAVAILABLE(watchos, macos);
 
-/// Key-value observable.
+/// See inputDataSources for background. Key-value observable.
 @property (readonly, nullable) NSArray<AVAudioSessionDataSourceDescription *> *outputDataSources API_AVAILABLE(ios(6.0), watchos(2.0), tvos(9.0)) API_UNAVAILABLE(macos);
 
-/// Get and set currently selected data source.  Will be nil if no data sources are available.
-/// Setting a nil value will clear the data source preference.
+/// Obtain the currently selected output data source.  Will be nil if no data sources are available.
 @property (readonly, nullable) AVAudioSessionDataSourceDescription *outputDataSource API_AVAILABLE(ios(6.0), watchos(2.0), tvos(9.0)) API_UNAVAILABLE(macos);
+
+/// Select a new output data source. Setting a nil value will clear the data source preference.
 - (BOOL)setOutputDataSource:(nullable AVAudioSessionDataSourceDescription *)dataSource error:(NSError **)outError API_AVAILABLE(ios(6.0), tvos(9.0)) API_UNAVAILABLE(watchos, macos);
 
 /*!
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVAudioSessionDeprecated.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVAudioSessionDeprecated.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVAudioSessionDeprecated.h	2020-06-11 00:06:39.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVAudioSessionDeprecated.h	2020-07-16 19:36:09.000000000 -0400
@@ -2,13 +2,12 @@
 /*!
 	@file		AVAudioSessionDeprecated.h
 	@framework	AudioSession.framework
-	@copyright	© 2009-2019 Apple, Inc., all rights reserved.
+	@copyright	(c) 2009-2020 Apple Inc. All rights reserved.
 */
 
 #ifndef AudioSession_AVAudioSession_Deprecated_h
 #define AudioSession_AVAudioSession_Deprecated_h
 
-#import <AVFAudio/AVAudioSession.h>
 #import <AVFAudio/AVAudioSessionRoute.h>
 
 NS_ASSUME_NONNULL_BEGIN
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVAudioSessionRoute.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVAudioSessionRoute.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVAudioSessionRoute.h	2020-06-11 00:06:39.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVAudioSessionRoute.h	2020-07-17 21:42:31.000000000 -0400
@@ -2,74 +2,82 @@
 /*!
 	@file		AVAudioSessionRoute.h
 	@framework	AudioSession.framework
-	@copyright	© 2017-2018 Apple, Inc., all rights reserved.
+	@copyright	(c) 2017-2020 Apple Inc. All rights reserved.
 */
 
 #ifndef AudioSession_AVAudioSessionRoute_h
 #define AudioSession_AVAudioSessionRoute_h
 
 #import <AVFAudio/AVAudioSessionTypes.h>
-#import <CoreAudio/CoreAudioTypes.h>
-#import <Foundation/Foundation.h>
 
 
 NS_ASSUME_NONNULL_BEGIN
 
 #pragma mark-- constants for data source locations, orientations, polar patterns, and channel roles --
 
-/* The following represent the location of a data source on an iOS device. */
+/// The location of a data source on an iOS device.
 typedef NSString *AVAudioSessionLocation NS_STRING_ENUM;
 OS_EXPORT AVAudioSessionLocation const AVAudioSessionLocationUpper					API_AVAILABLE(ios(7.0), watchos(2.0), tvos(9.0));
 OS_EXPORT AVAudioSessionLocation const AVAudioSessionLocationLower					API_AVAILABLE(ios(7.0), watchos(2.0), tvos(9.0));
 
-/* The following represent the orientation or directionality of a data source on an iOS device. */
+/// The orientation or directionality of a data source on an iOS device.
 typedef NSString *AVAudioSessionOrientation NS_STRING_ENUM;
-OS_EXPORT AVAudioSessionLocation const AVAudioSessionOrientationTop				API_AVAILABLE(ios(7.0), watchos(2.0), tvos(9.0));
-OS_EXPORT AVAudioSessionLocation const AVAudioSessionOrientationBottom			API_AVAILABLE(ios(7.0), watchos(2.0), tvos(9.0));
-OS_EXPORT AVAudioSessionLocation const AVAudioSessionOrientationFront				API_AVAILABLE(ios(7.0), watchos(2.0), tvos(9.0));
-OS_EXPORT AVAudioSessionLocation const AVAudioSessionOrientationBack				API_AVAILABLE(ios(7.0), watchos(2.0), tvos(9.0));
-OS_EXPORT AVAudioSessionLocation const AVAudioSessionOrientationLeft				API_AVAILABLE(ios(8.0), watchos(2.0), tvos(9.0));
-OS_EXPORT AVAudioSessionLocation const AVAudioSessionOrientationRight				API_AVAILABLE(ios(8.0), watchos(2.0), tvos(9.0));
+OS_EXPORT AVAudioSessionOrientation const AVAudioSessionOrientationTop				API_AVAILABLE(ios(7.0), watchos(2.0), tvos(9.0));
+OS_EXPORT AVAudioSessionOrientation const AVAudioSessionOrientationBottom			API_AVAILABLE(ios(7.0), watchos(2.0), tvos(9.0));
+OS_EXPORT AVAudioSessionOrientation const AVAudioSessionOrientationFront			API_AVAILABLE(ios(7.0), watchos(2.0), tvos(9.0));
+OS_EXPORT AVAudioSessionOrientation const AVAudioSessionOrientationBack				API_AVAILABLE(ios(7.0), watchos(2.0), tvos(9.0));
+OS_EXPORT AVAudioSessionOrientation const AVAudioSessionOrientationLeft				API_AVAILABLE(ios(8.0), watchos(2.0), tvos(9.0));
+OS_EXPORT AVAudioSessionOrientation const AVAudioSessionOrientationRight			API_AVAILABLE(ios(8.0), watchos(2.0), tvos(9.0));
 
-/* The following represent the possible polar patterns for a data source on an iOS device. */
+/// The possible polar patterns for a data source on an iOS device.
 typedef NSString *AVAudioSessionPolarPattern NS_STRING_ENUM;
-OS_EXPORT AVAudioSessionLocation const AVAudioSessionPolarPatternOmnidirectional	API_AVAILABLE(ios(7.0), watchos(2.0), tvos(9.0));
-OS_EXPORT AVAudioSessionLocation const AVAudioSessionPolarPatternCardioid			API_AVAILABLE(ios(7.0), watchos(2.0), tvos(9.0));
-OS_EXPORT AVAudioSessionLocation const AVAudioSessionPolarPatternSubcardioid		API_AVAILABLE(ios(7.0), watchos(2.0), tvos(9.0));
+OS_EXPORT AVAudioSessionPolarPattern const AVAudioSessionPolarPatternOmnidirectional	API_AVAILABLE(ios(7.0), watchos(2.0), tvos(9.0));
+OS_EXPORT AVAudioSessionPolarPattern const AVAudioSessionPolarPatternCardioid			API_AVAILABLE(ios(7.0), watchos(2.0), tvos(9.0));
+OS_EXPORT AVAudioSessionPolarPattern const AVAudioSessionPolarPatternSubcardioid		API_AVAILABLE(ios(7.0), watchos(2.0), tvos(9.0));
 
-/* If you select a data source with AVAudioSessionPolarPatternStereo, then you must call setPreferredInputOrientation:error: on your Audio Session so that left and right are presented from the correct directions. */
-OS_EXPORT AVAudioSessionPolarPattern const AVAudioSessionPolarPatternStereo            API_AVAILABLE(ios(14.0)) API_UNAVAILABLE(watchos, tvos, macos);
+/*! If you select a data source with AVAudioSessionPolarPatternStereo, then you must call setPreferredInputOrientation:error: on your Audio Session so that left and right are presented from the correct directions. */
+OS_EXPORT AVAudioSessionPolarPattern const AVAudioSessionPolarPatternStereo			API_AVAILABLE(ios(14.0)) API_UNAVAILABLE(watchos, tvos, macos);
 
 #pragma mark-- class interfaces --
 
-/*
- AVAudioSessionChannelDescription objects provide information about a port's audio channels.
- AudioQueues, AURemoteIO and AUVoiceIO instances can be assigned to communicate with specific
- hardware channels by setting an array of <port UID, channel index> pairs.
- */
+/*!
+	@class	AVAudioSessionChannelDescription
+	@brief	Information about a port's audio channels.
+	
+	AudioQueue, AURemoteIO and AUVoiceIO instances can be assigned to communicate with specific
+	hardware channels by setting an array of <port UID, channel index> pairs.
+*/
 API_AVAILABLE(ios(6.0), watchos(2.0), tvos(9.0)) API_UNAVAILABLE(macos) 
 @interface AVAudioSessionChannelDescription : NSObject {
 @private
 	void *_impl;
 }
 
+/// A human-readable name for the channel.
 @property (nonatomic, readonly) NSString *			channelName API_AVAILABLE(ios(6.0), watchos(2.0), tvos(9.0)) API_UNAVAILABLE(macos);
-@property (nonatomic, readonly) NSString *			owningPortUID API_AVAILABLE(ios(6.0), watchos(2.0), tvos(9.0)) API_UNAVAILABLE(macos);  /* the unique identifier (UID) for the channel's owning port */
-@property (nonatomic, readonly) NSUInteger			channelNumber API_AVAILABLE(ios(6.0), watchos(2.0), tvos(9.0)) API_UNAVAILABLE(macos);  /* the index of this channel in its owning port's array of channels */
-@property (nonatomic, readonly) AudioChannelLabel	channelLabel API_AVAILABLE(ios(6.0), watchos(2.0), tvos(9.0)) API_UNAVAILABLE(macos);	/* description of the physical location of this channel.   */
+
+/// The UID (unique identifier) of the port owning the channel.
+@property (nonatomic, readonly) NSString *			owningPortUID API_AVAILABLE(ios(6.0), watchos(2.0), tvos(9.0)) API_UNAVAILABLE(macos);
+
+/// The index of this channel in its owning port's array of channels.
+@property (nonatomic, readonly) NSUInteger			channelNumber API_AVAILABLE(ios(6.0), watchos(2.0), tvos(9.0)) API_UNAVAILABLE(macos);
+
+/// Description of the physical location of this channel.
+@property (nonatomic, readonly) AudioChannelLabel	channelLabel API_AVAILABLE(ios(6.0), watchos(2.0), tvos(9.0)) API_UNAVAILABLE(macos);
 
 @end
 
+/// Information about one of potentially multiple data sources associated with a port.
 API_AVAILABLE(ios(6.0), watchos(2.0), tvos(9.0)) API_UNAVAILABLE(macos) 
 @interface AVAudioSessionDataSourceDescription : NSObject {
 @private
 	void *_impl;
 }
 
-/// system-assigned ID for the data source
+/// System-assigned ID for the data source.
 @property (readonly) NSNumber *dataSourceID API_AVAILABLE(ios(6.0), watchos(2.0), tvos(9.0)) API_UNAVAILABLE(macos);
 
-/// human-readable name for the data source
+/// Human-readable name for the data source.
 @property (readonly) NSString *dataSourceName API_AVAILABLE(ios(6.0), watchos(2.0), tvos(9.0)) API_UNAVAILABLE(macos);
 
 /*
@@ -103,7 +111,7 @@
 	@brief Select the desired polar pattern from the set of available patterns. Setting a nil value
 	will clear the preference.
  
-	Note: if the owning port and data source are part of the active audio route, changing the polar
+	@note If the owning port and data source are part of the active audio route, changing the polar
 	pattern will likely result in a route reconfiguration. If the owning port and data source are
 	not part of the active route, selecting a polar pattern will not result in an immediate route
 	reconfiguration.  Use AVAudioSession's setPreferredInput:error: method to activate the port. Use
@@ -115,6 +123,7 @@
 
 @end // AVAudioSessionDataSourceDescription
 
+/// Information about a port, a physical connector or audio device.
 API_AVAILABLE(ios(6.0), watchos(2.0), tvos(9.0)) API_UNAVAILABLE(macos) 
 @interface AVAudioSessionPortDescription : NSObject {
 @private
@@ -166,15 +175,17 @@
 
 @end // AVAudioSessionPortDescription
 
-
+/// A description of the input and output ports which comprise a route.
 API_AVAILABLE(ios(6.0), watchos(2.0), tvos(9.0)) API_UNAVAILABLE(macos) 
 @interface AVAudioSessionRouteDescription : NSObject {
 @private
 	void *_impl;
 }
 
-/* flattened list of all input or output ports descriptions associated with all the streams as part of the route */
+/// Flattened list of all input port descriptions associated with all the streams as part of the route.
 @property (readonly, nonatomic) NSArray<AVAudioSessionPortDescription *> *inputs API_AVAILABLE(ios(6.0), watchos(2.0), tvos(9.0)) API_UNAVAILABLE(macos);
+
+/// Flattened list of all output port descriptions associated with all the streams as part of the route.
 @property (readonly, nonatomic) NSArray<AVAudioSessionPortDescription *> *outputs API_AVAILABLE(ios(6.0), watchos(2.0), tvos(9.0)) API_UNAVAILABLE(macos);
 
 @end // AVAudioSessionRouteDescription
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVAudioSessionTypes.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVAudioSessionTypes.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVAudioSessionTypes.h	2020-06-11 00:06:39.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVAudioSessionTypes.h	2020-07-17 21:40:30.000000000 -0400
@@ -2,83 +2,84 @@
 /*!
 	@file		AVAudioSessionTypes.h
 	@framework	AudioSession.framework
-	@copyright	© 2009-2018 Apple, Inc., all rights reserved.
+	@copyright	(c) 2009-2020 Apple Inc. All rights reserved.
 */
 
 #ifndef AudioSession_AVAudioSessionTypes_h
 #define AudioSession_AVAudioSessionTypes_h
 
-#import <Foundation/NSError.h>
-#import <Foundation/NSString.h>
+#import <CoreAudioTypes/CoreAudioTypes.h>
+#import <Foundation/Foundation.h>
 #import <os/base.h>
 
 
 #pragma mark -- constants for endpoint and port types --
 
+/// A port describes a specific type of audio input or output device or connector.
 typedef NSString *AVAudioSessionPort NS_STRING_ENUM;
 
 /* input port types */
-// Line level input on a dock connector
+/// Line level input on a dock connector
 OS_EXPORT AVAudioSessionPort const AVAudioSessionPortLineIn      		API_AVAILABLE(ios(6.0), watchos(2.0), tvos(9.0)) API_UNAVAILABLE(macos);
-// Built-in microphone on an iOS device
+/// Built-in microphone on an iOS device
 OS_EXPORT AVAudioSessionPort const AVAudioSessionPortBuiltInMic  		API_AVAILABLE(ios(6.0), watchos(2.0), tvos(9.0)) API_UNAVAILABLE(macos);
-// Microphone on a wired headset.  Headset refers to an accessory that has headphone outputs paired with a
-// microphone.
+/// Microphone on a wired headset.  Headset refers to an accessory that has headphone outputs paired with a
+/// microphone.
 OS_EXPORT AVAudioSessionPort const AVAudioSessionPortHeadsetMic		API_AVAILABLE(ios(6.0), watchos(2.0), tvos(9.0)) API_UNAVAILABLE(macos);
 
 /* output port types */
 
-// Line level output on a dock connector
+/// Line level output on a dock connector
 OS_EXPORT AVAudioSessionPort const AVAudioSessionPortLineOut          	API_AVAILABLE(ios(6.0), watchos(2.0), tvos(9.0)) API_UNAVAILABLE(macos);
 
-// Headphone or headset output
+/// Headphone or headset output
 OS_EXPORT AVAudioSessionPort const AVAudioSessionPortHeadphones       	API_AVAILABLE(ios(6.0), watchos(2.0), tvos(9.0)) API_UNAVAILABLE(macos);
 
-// Output on a Bluetooth A2DP device
+/// Output on a Bluetooth A2DP device
 OS_EXPORT AVAudioSessionPort const AVAudioSessionPortBluetoothA2DP    	API_AVAILABLE(ios(6.0), watchos(2.0), tvos(9.0)) API_UNAVAILABLE(macos);
 
-// The speaker you hold to your ear when on a phone call
+/// The speaker you hold to your ear when on a phone call
 OS_EXPORT AVAudioSessionPort const AVAudioSessionPortBuiltInReceiver  	API_AVAILABLE(ios(6.0), watchos(2.0), tvos(9.0)) API_UNAVAILABLE(macos);
 
-// Built-in speaker on an iOS device
+/// Built-in speaker on an iOS device
 OS_EXPORT AVAudioSessionPort const AVAudioSessionPortBuiltInSpeaker   	API_AVAILABLE(ios(6.0), watchos(2.0), tvos(9.0)) API_UNAVAILABLE(macos);
 
-// Output via High-Definition Multimedia Interface
+/// Output via High-Definition Multimedia Interface
 OS_EXPORT AVAudioSessionPort const AVAudioSessionPortHDMI             	API_AVAILABLE(ios(6.0), watchos(2.0), tvos(9.0)) API_UNAVAILABLE(macos);
 
-// Output on a remote Air Play device
+/// Output on a remote Air Play device
 OS_EXPORT AVAudioSessionPort const AVAudioSessionPortAirPlay          	API_AVAILABLE(ios(6.0), watchos(2.0), tvos(9.0)) API_UNAVAILABLE(macos);
 
-// Output on a Bluetooth Low Energy device
+/// Output on a Bluetooth Low Energy device
 OS_EXPORT AVAudioSessionPort const AVAudioSessionPortBluetoothLE	   	API_AVAILABLE(ios(7.0), watchos(2.0), tvos(9.0)) API_UNAVAILABLE(macos);
 
 /* port types that refer to either input or output */
 
-// Input or output on a Bluetooth Hands-Free Profile device
+/// Input or output on a Bluetooth Hands-Free Profile device
 OS_EXPORT AVAudioSessionPort const AVAudioSessionPortBluetoothHFP 		API_AVAILABLE(ios(6.0), watchos(2.0), tvos(9.0)) API_UNAVAILABLE(macos);
 
-// Input or output on a Universal Serial Bus device
+/// Input or output on a Universal Serial Bus device
 OS_EXPORT AVAudioSessionPort const AVAudioSessionPortUSBAudio     		API_AVAILABLE(ios(6.0), watchos(2.0), tvos(9.0)) API_UNAVAILABLE(macos);
 
-// Input or output via Car Audio
+/// Input or output via Car Audio
 OS_EXPORT AVAudioSessionPort const AVAudioSessionPortCarAudio     		API_AVAILABLE(ios(7.0), watchos(2.0), tvos(9.0)) API_UNAVAILABLE(macos);
 
-// Input or output that does not correspond to real audio hardware
+/// Input or output that does not correspond to real audio hardware
 OS_EXPORT AVAudioSessionPort const AVAudioSessionPortVirtual            API_AVAILABLE(ios(14.0), watchos(7.0), tvos(14.0)) API_UNAVAILABLE(macos);
 
-// Input or output connected via the PCI (Peripheral Component Interconnect) bus
+/// Input or output connected via the PCI (Peripheral Component Interconnect) bus
 OS_EXPORT AVAudioSessionPort const AVAudioSessionPortPCI                API_AVAILABLE(ios(14.0), watchos(7.0), tvos(14.0)) API_UNAVAILABLE(macos);
 
-// Input or output connected via FireWire
+/// Input or output connected via FireWire
 OS_EXPORT AVAudioSessionPort const AVAudioSessionPortFireWire           API_AVAILABLE(ios(14.0), watchos(7.0), tvos(14.0)) API_UNAVAILABLE(macos);
 
-// Input or output connected via DisplayPort
+/// Input or output connected via DisplayPort
 OS_EXPORT AVAudioSessionPort const AVAudioSessionPortDisplayPort        API_AVAILABLE(ios(14.0), watchos(7.0), tvos(14.0)) API_UNAVAILABLE(macos);
 
-// Input or output connected via AVB (Audio Video Bridging)
+/// Input or output connected via AVB (Audio Video Bridging)
 OS_EXPORT AVAudioSessionPort const AVAudioSessionPortAVB                API_AVAILABLE(ios(14.0), watchos(7.0), tvos(14.0)) API_UNAVAILABLE(macos);
 
-// Input or output connected via Thunderbolt
+/// Input or output connected via Thunderbolt
 OS_EXPORT AVAudioSessionPort const AVAudioSessionPortThunderbolt        API_AVAILABLE(ios(14.0), watchos(7.0), tvos(14.0)) API_UNAVAILABLE(macos);
 
 #pragma mark -- audio session categories --
@@ -86,27 +87,27 @@
 /// A category defines a broad set of behaviors for a session.
 typedef NSString *AVAudioSessionCategory NS_STRING_ENUM;
 
-/*  Use this category for background sounds such as rain, car engine noise, etc.
+/*! Use this category for background sounds such as rain, car engine noise, etc.
  Mixes with other music. */
 OS_EXPORT AVAudioSessionCategory const AVAudioSessionCategoryAmbient			API_AVAILABLE(ios(3.0), watchos(2.0), tvos(9.0)) API_UNAVAILABLE(macos);
 
-/*  Use this category for background sounds.  Other music will stop playing. */
+/*! Use this category for background sounds.  Other music will stop playing. */
 OS_EXPORT AVAudioSessionCategory const AVAudioSessionCategorySoloAmbient		API_AVAILABLE(ios(3.0), watchos(2.0), tvos(9.0)) API_UNAVAILABLE(macos);
 
-/* Use this category for music tracks.*/
+/*! Use this category for music tracks.*/
 OS_EXPORT AVAudioSessionCategory const AVAudioSessionCategoryPlayback			API_AVAILABLE(ios(3.0), watchos(2.0), tvos(9.0)) API_UNAVAILABLE(macos);
 
-/*  Use this category when recording audio. */
+/*! Use this category when recording audio. */
 OS_EXPORT AVAudioSessionCategory const AVAudioSessionCategoryRecord				API_AVAILABLE(ios(3.0), watchos(2.0), tvos(9.0)) API_UNAVAILABLE(macos);
 
-/*  Use this category when recording and playing back audio. */
+/*! Use this category when recording and playing back audio. */
 OS_EXPORT AVAudioSessionCategory const AVAudioSessionCategoryPlayAndRecord		API_AVAILABLE(ios(3.0), watchos(2.0), tvos(9.0)) API_UNAVAILABLE(macos);
 
-/*  Use this category when using a hardware codec or signal processor while
+/*! Use this category when using a hardware codec or signal processor while
  not playing or recording audio. */
 OS_EXPORT AVAudioSessionCategory const AVAudioSessionCategoryAudioProcessing API_DEPRECATED("No longer supported", ios(3.0, 10.0)) API_UNAVAILABLE(watchos, tvos) API_UNAVAILABLE(macos);
 
-/*  Use this category to customize the usage of available audio accessories and built-in audio hardware.
+/*! Use this category to customize the usage of available audio accessories and built-in audio hardware.
  For example, this category provides an application with the ability to use an available USB output
  and headphone output simultaneously for separate, distinct streams of audio data. Use of
  this category by an application requires a more detailed knowledge of, and interaction with,
@@ -126,48 +127,48 @@
 /*!
  @brief      Modes modify the audio category in order to introduce behavior that is tailored to the specific
  use of audio within an application.  Available in iOS 5.0 and greater.
- */
+*/
 typedef NSString *AVAudioSessionMode NS_STRING_ENUM;
 
-/* The default mode */
+/*! The default mode */
 OS_EXPORT AVAudioSessionMode const AVAudioSessionModeDefault API_AVAILABLE(ios(5.0), watchos(2.0), tvos(9.0)) API_UNAVAILABLE(macos);
 
-/* Only valid with AVAudioSessionCategoryPlayAndRecord.  Appropriate for Voice over IP
+/*! Only valid with AVAudioSessionCategoryPlayAndRecord.  Appropriate for Voice over IP
  (VoIP) applications.  Reduces the number of allowable audio routes to be only those
  that are appropriate for VoIP applications and may engage appropriate system-supplied
  signal processing.  Has the side effect of setting AVAudioSessionCategoryOptionAllowBluetooth */
 OS_EXPORT AVAudioSessionMode const AVAudioSessionModeVoiceChat API_AVAILABLE(ios(5.0), watchos(2.0), tvos(9.0)) API_UNAVAILABLE(macos);
 
-/* Set by Game Kit on behalf of an application that uses a GKVoiceChat object; valid
+/*! Set by Game Kit on behalf of an application that uses a GKVoiceChat object; valid
  only with the AVAudioSessionCategoryPlayAndRecord category.
  Do not set this mode directly. If you need similar behavior and are not using
  a GKVoiceChat object, use AVAudioSessionModeVoiceChat instead. */
 OS_EXPORT AVAudioSessionMode const AVAudioSessionModeGameChat API_AVAILABLE(ios(5.0), watchos(2.0), tvos(9.0)) API_UNAVAILABLE(macos);
 
-/* Only valid with AVAudioSessionCategoryPlayAndRecord or AVAudioSessionCategoryRecord.
+/*! Only valid with AVAudioSessionCategoryPlayAndRecord or AVAudioSessionCategoryRecord.
  Modifies the audio routing options and may engage appropriate system-supplied signal processing. */
 OS_EXPORT AVAudioSessionMode const AVAudioSessionModeVideoRecording API_AVAILABLE(ios(5.0), watchos(2.0), tvos(9.0)) API_UNAVAILABLE(macos);
 
-/* Appropriate for applications that wish to minimize the effect of system-supplied signal
+/*! Appropriate for applications that wish to minimize the effect of system-supplied signal
  processing for input and/or output audio signals. */
 OS_EXPORT AVAudioSessionMode const AVAudioSessionModeMeasurement API_AVAILABLE(ios(5.0), watchos(2.0), tvos(9.0)) API_UNAVAILABLE(macos);
 
-/* Engages appropriate output signal processing for movie playback scenarios.  Currently
+/*! Engages appropriate output signal processing for movie playback scenarios.  Currently
  only applied during playback over built-in speaker. */
 OS_EXPORT AVAudioSessionMode const AVAudioSessionModeMoviePlayback API_AVAILABLE(ios(6.0), watchos(2.0), tvos(9.0)) API_UNAVAILABLE(macos);
 
-/* Only valid with kAudioSessionCategory_PlayAndRecord. Reduces the number of allowable audio
+/*! Only valid with kAudioSessionCategory_PlayAndRecord. Reduces the number of allowable audio
  routes to be only those that are appropriate for video chat applications. May engage appropriate
  system-supplied signal processing.  Has the side effect of setting
  AVAudioSessionCategoryOptionAllowBluetooth and AVAudioSessionCategoryOptionDefaultToSpeaker. */
 OS_EXPORT AVAudioSessionMode const AVAudioSessionModeVideoChat API_AVAILABLE(ios(7.0), watchos(2.0), tvos(9.0)) API_UNAVAILABLE(macos);
 
-/* Appropriate for applications which play spoken audio and wish to be paused (via audio session interruption) rather than ducked
+/*! Appropriate for applications which play spoken audio and wish to be paused (via audio session interruption) rather than ducked
  if another app (such as a navigation app) plays a spoken audio prompt.  Examples of apps that would use this are podcast players and
  audio books.  For more information, see the related category option AVAudioSessionCategoryOptionInterruptSpokenAudioAndMixWithOthers. */
 OS_EXPORT AVAudioSessionMode const AVAudioSessionModeSpokenAudio API_AVAILABLE(ios(9.0), watchos(2.0), tvos(9.0)) API_UNAVAILABLE(macos);
 
-/* Appropriate for applications which play audio using text to speech. Setting this mode allows for different routing behaviors when
+/*! Appropriate for applications which play audio using text to speech. Setting this mode allows for different routing behaviors when
  connected to certain audio devices such as CarPlay. An example of an app that would use this mode is a turn by turn navigation app that
  plays short prompts to the user. Typically, these same types of applications would also configure their session to use
  AVAudioSessionCategoryOptionDuckOthers and AVAudioSessionCategoryOptionInterruptSpokenAudioAndMixWithOthers */
@@ -177,7 +178,7 @@
 
 /*!
     @enum AVAudioSessionActivationOptions
-    @brief   For use with -activateWithOptions:completionHandler:.
+    @brief   For use with activateWithOptions:completionHandler:
     
     Reserved for future use. Added in watchOS 5.0.
 */
@@ -185,13 +186,14 @@
     AVAudioSessionActivationOptionNone    = 0
 };
 
-/// For use with overrideOutputAudioPort:error:.
+/// For use with overrideOutputAudioPort:error:
 typedef NS_ENUM(NSUInteger, AVAudioSessionPortOverride) {
     /// No override.  Return audio routing to the default state for the current audio category.
     AVAudioSessionPortOverrideNone = 0,
     /// Route audio output to speaker.  Use this override with AVAudioSessionCategoryPlayAndRecord,
     /// which by default routes the output to the receiver.
-    AVAudioSessionPortOverrideSpeaker API_UNAVAILABLE(tvos, watchos, macos) = 'spkr'
+    /// SPI_AVAILABLE(tvos(9.0), watchos(2.0), macos(10.14))
+    AVAudioSessionPortOverrideSpeaker = 'spkr'
 };
 
 /// Values for AVAudioSessionRouteChangeReasonKey in AVAudioSessionRouteChangeNotification's
@@ -290,6 +292,8 @@
         Other categories:
             AllowBluetooth defaults to false and cannot be changed. Enabling Bluetooth for input in
             these categories is not allowed.
+		
+		SPI_AVAILABLE(tvos(9.0), watchos(2.0), macos(10.14))
 
     @var AVAudioSessionCategoryOptionDefaultToSpeaker
         Allows an application to change the default behavior of some audio session categories with
@@ -301,6 +305,8 @@
 
         Other categories:
             DefaultToSpeaker is always false and cannot be changed.
+		
+		SPI_AVAILABLE(tvos(9.0), watchos(2.0), macos(10.14))
 
     @var AVAudioSessionCategoryOptionInterruptSpokenAudioAndMixWithOthers
         When a session with InterruptSpokenAudioAndMixWithOthers set goes active, then if there is
@@ -318,7 +324,7 @@
 
         Only valid with AVAudioSessionCategoryPlayAndRecord, AVAudioSessionCategoryPlayback, and
         AVAudioSessionCategoryMultiRoute. Introduced in iOS 9.0 / watchOS 2.0 / tvOS 9.0.
-
+        
     @var AVAudioSessionCategoryOptionAllowBluetoothA2DP
         Allows an application to change the default behavior of some audio session categories with
         regard to whether Bluetooth Advanced Audio Distribution Profile (A2DP) devices are
@@ -355,18 +361,18 @@
 typedef NS_OPTIONS(NSUInteger, AVAudioSessionCategoryOptions) {
     AVAudioSessionCategoryOptionMixWithOthers            = 0x1,
     AVAudioSessionCategoryOptionDuckOthers               = 0x2,
-    AVAudioSessionCategoryOptionAllowBluetooth    API_UNAVAILABLE(tvos, watchos, macos) = 0x4,
-    AVAudioSessionCategoryOptionDefaultToSpeaker API_UNAVAILABLE(tvos, watchos, macos) = 0x8,
-    AVAudioSessionCategoryOptionInterruptSpokenAudioAndMixWithOthers API_AVAILABLE(ios(9.0), watchos(2.0), tvos(9.0)) API_UNAVAILABLE(macos)  = 0x11,
-    AVAudioSessionCategoryOptionAllowBluetoothA2DP API_AVAILABLE(ios(10.0), watchos(3.0), tvos(10.0)) API_UNAVAILABLE(macos) = 0x20,
-    AVAudioSessionCategoryOptionAllowAirPlay API_AVAILABLE(ios(10.0), tvos(10.0)) API_UNAVAILABLE(watchos, macos) = 0x40,
+    AVAudioSessionCategoryOptionAllowBluetooth           = 0x4,
+    AVAudioSessionCategoryOptionDefaultToSpeaker         = 0x8,
+    AVAudioSessionCategoryOptionInterruptSpokenAudioAndMixWithOthers = 0x11,
+    AVAudioSessionCategoryOptionAllowBluetoothA2DP       = 0x20,
+    AVAudioSessionCategoryOptionAllowAirPlay             = 0x40,
 };
 
 /// Values for AVAudioSessionInterruptionTypeKey in AVAudioSessionInterruptionNotification's
 /// userInfo dictionary.
 typedef NS_ENUM(NSUInteger, AVAudioSessionInterruptionType) {
-    AVAudioSessionInterruptionTypeBegan = 1, // the system has interrupted your audio session
-    AVAudioSessionInterruptionTypeEnded = 0, // the interruption has ended
+    AVAudioSessionInterruptionTypeBegan = 1, ///< the system has interrupted your audio session
+    AVAudioSessionInterruptionTypeEnded = 0, ///< the interruption has ended
 };
 
 /// Values for AVAudioSessionInterruptionOptionKey in AVAudioSessionInterruptionNotification's
@@ -399,21 +405,21 @@
 	@enum AVAudioSessionIOType
     @brief   Values to be used by setAggregatedIOPreference:error: method.
     
-    	Starting in iOS 10, applications that use AVCaptureSession on iPads and iPhones that
-        support taking Live Photos, will have non-aggregated audio I/O unless the app opts out by
-        setting its AVAudioSessionIOType to Aggregated. Non-aggregated audio I/O means that separate
-        threads will be used to service audio I/O for input and output directions.
-
-        Note that in cases where the I/O is not aggregated, the sample rate and IO buffer duration
-        properties will map to the output audio device. In this scenario, the input and
-        output audio hardware may be running at different sample rates and with different IO buffer
-        durations. If your app requires input and output audio to be presented in the same realtime
-        I/O callback, or requires that input and output audio have the same sample rate or IO buffer
-        duration, or if your app requires the ability to set a preferred sample rate or IO buffer duration
-        for audio input, set the AVAudioSessionIOType to Aggregated.
+	Starting in iOS 10, applications that use AVCaptureSession on iPads and iPhones that
+	support taking Live Photos, will have non-aggregated audio I/O unless the app opts out by
+	setting its AVAudioSessionIOType to Aggregated. Non-aggregated audio I/O means that separate
+	threads will be used to service audio I/O for input and output directions.
+
+	Note that in cases where the I/O is not aggregated, the sample rate and IO buffer duration
+	properties will map to the output audio device. In this scenario, the input and
+	output audio hardware may be running at different sample rates and with different IO buffer
+	durations. If your app requires input and output audio to be presented in the same realtime
+	I/O callback, or requires that input and output audio have the same sample rate or IO buffer
+	duration, or if your app requires the ability to set a preferred sample rate or IO buffer duration
+	for audio input, set the AVAudioSessionIOType to Aggregated.
 
-        Apps that don't use AVCaptureSession and use AVAudioSessionCategoryPlayAndRecord will continue
-        to have aggregated audio I/O, as in previous versions of iOS.
+	Apps that don't use AVCaptureSession and use AVAudioSessionCategoryPlayAndRecord will continue
+	to have aggregated audio I/O, as in previous versions of iOS.
 
     @var   AVAudioSessionIOTypeNotSpecified
         The default value.  If your app does not use AVCaptureSession or does not have any specific
@@ -475,14 +481,16 @@
         route sharing policy will have their audio and video routed to the same location (e.g. AppleTV when
         an AirPlay route is selected). Video content not using this route sharing policy will remain local
         to the playback device even when long form video content is being routed to AirPlay.
+        API_AVAILABLE(ios(13.0)) SPI_AVAILABLE(watchos(6.0), tvos(13.0), macos(10.15))
 */
 typedef NS_ENUM(NSUInteger, AVAudioSessionRouteSharingPolicy) {
     AVAudioSessionRouteSharingPolicyDefault = 0,
     AVAudioSessionRouteSharingPolicyLongFormAudio = 1,
     AVAudioSessionRouteSharingPolicyLongForm API_DEPRECATED_WITH_REPLACEMENT("AVAudioSessionRouteSharingPolicyLongFormAudio", ios(11.0, 13.0), watchos(4.0, 6.0), tvos(11.0, 13.0)) API_UNAVAILABLE(macos) = AVAudioSessionRouteSharingPolicyLongFormAudio,
     AVAudioSessionRouteSharingPolicyIndependent = 2,
-    AVAudioSessionRouteSharingPolicyLongFormVideo API_AVAILABLE(ios(13.0)) API_UNAVAILABLE(watchos, tvos, macos) = 3,
+    AVAudioSessionRouteSharingPolicyLongFormVideo = 3,
 };
+
 /*!
      @enum     AVAudioSessionPromptStyle
      @brief
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVAudioTypes.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVAudioTypes.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVAudioTypes.h	2020-06-11 00:06:39.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVAudioTypes.h	2020-07-17 21:35:08.000000000 -0400
@@ -9,7 +9,7 @@
 #define __AVAudioTypes_h__
 
 #import <Foundation/Foundation.h>
-#import <CoreAudio/CoreAudioTypes.h>
+#import <CoreAudioTypes/CoreAudioTypes.h>
 
 /*! @typedef AVAudioFramePosition
 	@abstract A position in an audio file or stream.
@@ -81,8 +81,8 @@
 /*!	@typedef AVAudio3DVector
     @abstract Struct representing a vector in 3D space
     @discussion
-        This struct is used by classes dealing with 3D audio such as @link AVAudioMixing @/link
-        and @link AVAudioEnvironmentNode @/link and represents a vector in 3D space.
+        This struct is used by classes dealing with 3D audio such as `AVAudioMixing`
+        and `AVAudioEnvironmentNode`.
 */
 typedef struct AVAudio3DPoint AVAudio3DVector;
 
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVAudioUnitComponent.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVAudioUnitComponent.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVAudioUnitComponent.h	2020-06-11 00:06:39.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVAudioUnitComponent.h	2020-07-16 19:36:10.000000000 -0400
@@ -3,7 +3,7 @@
  Framework:	AVFoundation
  
  Copyright (c) 2014-2015 Apple Inc. All Rights Reserved.
- */
+*/
 
 #import <AVFAudio/AVAudioTypes.h>
 
@@ -34,12 +34,10 @@
 
 /*!
  @class AVAudioUnitComponent
- @discussion
-	 AVAudioUnitComponent provides details about an audio unit such as type, subtype, manufacturer, 
-	 location etc. User tags can be added to the AVAudioUnitComponent which can be queried later
- 	 for display.
- */
-
+ @brief
+	 Provides details about an audio unit such as type, subtype, manufacturer, location etc. User
+	 tags can be added to the AVAudioUnitComponent which can be queried later for display.
+*/
 API_AVAILABLE(macos(10.10), ios(9.0), tvos(9.0)) API_UNAVAILABLE(watchos)
 @interface AVAudioUnitComponent : NSObject
 {
@@ -47,88 +45,88 @@
 }
 /*! @property name
 	@abstract the name of an audio component
- */
+*/
 @property (nonatomic, readonly) NSString		*name;
 
 /*! @property typeName
 	@abstract standard audio component types returned as strings
- */
+*/
 @property (nonatomic, readonly) NSString		*typeName;
 
-/*! @property typeName
+/*! @property localizedTypeName
 	@abstract localized string of typeName for display
- */
+*/
 @property (nonatomic, readonly) NSString		*localizedTypeName;
 
 /*! @property manufacturerName
 	@abstract the manufacturer name, extracted from the manufacturer key defined in Info.plist dictionary
- */
+*/
 @property (nonatomic, readonly) NSString		*manufacturerName;
 
 /*! @property version
 	@abstract version number comprised of a hexadecimal number with major, minor, dot-release format: 0xMMMMmmDD
- */
+*/
 @property (nonatomic, readonly) NSUInteger	version;
 
 /*! @property versionString
 	@abstract version number as string
- */
+*/
 @property (nonatomic, readonly) NSString		*versionString;
 
 /*! @property componentURL
 	@abstract URL representing location of component
- */
+*/
 @property (nonatomic, readonly, nullable) NSURL		*componentURL NS_DEPRECATED(10_10, 10_11, NA, NA);
 
 /*! @property availableArchitectures
 	@abstract NSArray of NSNumbers each of which corresponds to one of the constants in Mach-O Architecture in NSBundle Class Reference
- */
+*/
 @property (nonatomic, readonly) NSArray<NSNumber *>		*availableArchitectures API_AVAILABLE(macos(10.10)) API_UNAVAILABLE(ios, watchos, tvos);
 
 /*! @property sandboxSafe
 	@abstract On OSX, YES if the AudioComponent can be loaded into a sandboxed process otherwise NO.
 			  On iOS, this is always YES.
- */
+*/
 @property (nonatomic, readonly, getter=isSandboxSafe) BOOL		sandboxSafe;
 
 /*! @property hasMIDIInput
 	@abstract YES if AudioComponent has midi input, otherwise NO
- */
+*/
 @property (nonatomic, readonly) BOOL		hasMIDIInput;
 
 /*! @property hasMIDIOutput
 	@abstract YES if AudioComponent has midi output, otherwise NO
- */
+*/
 @property (nonatomic, readonly) BOOL		hasMIDIOutput;
 
 #if AVAUDIOUNITCOMPONENT_HAVE_AUDIOCOMPONENT
 /*! @property audioComponent
 	@abstract the audioComponent that can be used in AudioComponent APIs.
- */
+*/
 @property (nonatomic, readonly) AudioComponent	audioComponent;
 #endif
 
 /*! @property userTagNames
 	@abstract User tags represent the tags from the current user.
- */
+*/
 @property (copy) NSArray<NSString *>		*userTagNames API_AVAILABLE(macos(10.10)) API_UNAVAILABLE(ios, watchos, tvos);
 
 /*! @property allTagNames
 	@abstract represent the tags from the current user and the system tags defined by AudioComponent.
- */
+*/
 @property (nonatomic, readonly) NSArray<NSString *>		*allTagNames;
 
 #if AVAUDIOUNITCOMPONENT_HAVE_AUDIOCOMPONENT
 /*! @property audioComponentDescription
 	@abstract description of the audio component that can be used in AudioComponent APIs.
- */
+*/
 @property (nonatomic, readonly) AudioComponentDescription	audioComponentDescription;
 #endif
 
 /*! @property iconURL
 	@abstract A URL that will specify the location of an icon file that can be used when presenting UI
  for this audio component.
- */
+*/
 @property (nonatomic, readonly, nullable) NSURL		*iconURL API_AVAILABLE(macos(10.10)) API_UNAVAILABLE(ios, watchos, tvos);
 
 #if TARGET_OS_OSX
@@ -139,29 +137,29 @@
         application containing the extension.
         
         For components loaded from bundles, the icon will be that of the bundle.
- */
+*/
 @property (nonatomic, readonly, nullable) NSImage *icon API_AVAILABLE(macos(10.11)) API_UNAVAILABLE(ios, watchos, tvos);
 #endif
 
 /*! @property passesAUVal
 	@abstract YES if the AudioComponent has passed the AU validation tests, otherwise NO
- */
+*/
 @property (nonatomic, readonly) BOOL		passesAUVal API_AVAILABLE(macos(10.10)) API_UNAVAILABLE(ios, watchos, tvos);
 
 /*! @property hasCustomView
 	@abstract YES if the AudioComponent provides custom view, otherwise NO
- */
+*/
 @property (nonatomic, readonly) BOOL		hasCustomView API_AVAILABLE(macos(10.10)) API_UNAVAILABLE(ios, watchos, tvos);
 
 /*! @property configurationDictionary
 	@abstract A NSDictionary that contains information describing the capabilities of the AudioComponent.
 	The specific information depends on the type and the keys are defined in AudioUnitProperties.h
- */
+*/
 @property (nonatomic, readonly) NSDictionary<NSString *, id>		*configurationDictionary API_AVAILABLE(macos(10.10)) API_UNAVAILABLE(ios, watchos, tvos);
 
-/*! @property supportsNumberInputChannels: outputChannels:
+/*! @method supportsNumberInputChannels:outputChannels:
 	@abstract returns YES if the AudioComponent supports the input/output channel configuration
- */
+*/
 - (BOOL)supportsNumberInputChannels:(NSInteger)numInputChannels outputChannels:(NSInteger)numOutputChannels API_AVAILABLE(macos(10.10)) API_UNAVAILABLE(ios, watchos, tvos);
 
 @end
@@ -173,23 +171,24 @@
 extern NSString * const AVAudioUnitComponentTagsDidChangeNotification API_AVAILABLE(macos(10.10), ios(9.0), tvos(9.0)) API_UNAVAILABLE(watchos);
 
 /*!
- @class AVAudioUnitComponentManager
- @discussion 
- 		AVAudioUnitComponentManager is a singleton object that provides an easy way to find
- 		audio components that are registered with the system. It provides methods to search and
- 		query various information about the audio components without opening them.
- 
- 		Currently audio components that are audio units can only be searched.
- 
- 		The class also supports predefined system tags and arbitrary user tags. Each audio unit can be 
- 		tagged as part of its definition. Refer to AudioComponent.h for more details. AudioUnit Hosts
- 		such as Logic or GarageBand can present groupings of audio units based on the tags.
- 
- 		Searching for audio units can be done in various ways
- 			- using a NSPredicate that contains search strings for tags or descriptions
- 			- using a block to match on custom criteria 
-			- using an AudioComponentDescription
- */
+	@class	AVAudioUnitComponentManager
+	@brief	A singleton object that provides an easy way to find audio components that are
+			registered with the system.
+
+	AVAudioUnitComponentManager provides methods to search and query various information about the
+	audio components without opening them.
+
+	Currently audio components that are audio units can only be searched.
+
+	The class also supports predefined system tags and arbitrary user tags. Each audio unit can be
+	tagged as part of its definition. Refer to AudioComponent.h for more details. AudioUnit Hosts
+	such as Logic or GarageBand can present groupings of audio units based on the tags.
+
+	Searching for audio units can be done in various ways
+		- using a NSPredicate that contains search strings for tags or descriptions
+		- using a block to match on custom criteria
+		- using an AudioComponentDescription
+*/
 
 API_AVAILABLE(macos(10.10), ios(9.0), tvos(9.0)) API_UNAVAILABLE(watchos)
 @interface AVAudioUnitComponentManager : NSObject
@@ -200,12 +199,12 @@
 /*! @discussion 
  		returns all tags associated with the current user as well as all system tags defined by 
 		the audio unit(s).
- */
+*/
 @property (nonatomic, readonly) NSArray<NSString *>		*tagNames;
 
 /*! @discussion
 		returns the localized standard system tags defined by the audio unit(s).
- */
+*/
 
 @property (nonatomic, readonly) NSArray<NSString *>		*standardLocalizedTagNames;
 
@@ -218,7 +217,7 @@
  @discussion
  		AudioComponent's information or tags can be used to build a search criteria. 
  		For example, "typeName CONTAINS 'Effect'" or tags IN {'Sampler', 'MIDI'}"
- */
+*/
 - (NSArray<AVAudioUnitComponent *> *)componentsMatchingPredicate:(NSPredicate *)predicate;
 
 /*!
@@ -228,7 +227,7 @@
 		For each AudioComponent found by the manager, the block method will be called. If the return
  		value is YES then the AudioComponent is added to the resulting array else it will excluded. 
  		This gives more control to the block provider to filter out the components returned.
- */
+*/
 - (NSArray<AVAudioUnitComponent *> *)componentsPassingTest:(BOOL(^)(AVAudioUnitComponent *comp, BOOL *stop))testHandler;
 
 #if AVAUDIOUNITCOMPONENT_HAVE_AUDIOCOMPONENT
@@ -239,7 +238,7 @@
  		This method provides a mechanism to search for AudioComponents using AudioComponentDescription
 		structure. The type, subtype and manufacturer fields are used to search for audio units. A 
  		value of 0 for any of these fields is a wildcard and returns the first match found.
- */
+*/
 - (NSArray<AVAudioUnitComponent *> *)componentsMatchingDescription:(AudioComponentDescription)desc;
 #endif
 
@@ -252,11 +251,13 @@
 		Register for this notification on the shared AVAudioUnitComponentManager instance,
 		as follows:
 
-		[[NSNotificationCenter defaultCenter] addObserver: myObject
-			selector:    @selector(registrationsChanged:)
-			name:        AVAudioUnitComponentManagerRegistrationsChangedNotification
-			object:      [AVAudioUnitComponentManager sharedAudioUnitComponentManager]];
- */
+	```
+	[[NSNotificationCenter defaultCenter] addObserver: myObject
+		selector:    @selector(registrationsChanged:)
+		name:        AVAudioUnitComponentManagerRegistrationsChangedNotification
+		object:      [AVAudioUnitComponentManager sharedAudioUnitComponentManager]];
+	```
+*/
 extern NSNotificationName const AVAudioUnitComponentManagerRegistrationsChangedNotification NS_SWIFT_NAME(AVAudioUnitComponentManager.registrationsChangedNotification) API_AVAILABLE(macos(10.15), ios(13.0), tvos(13.0)) API_UNAVAILABLE(watchos);
 
 NS_ASSUME_NONNULL_END
diff -ruN /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVSpeechSynthesis.h /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVSpeechSynthesis.h
--- /Applications/Xcode_12.0.0-beta2.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVSpeechSynthesis.h	2020-07-01 15:14:07.000000000 -0400
+++ /Applications/Xcode_12.0.0-beta3.app/Contents/Developer/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/System/Library/Frameworks/AVFoundation.framework/Frameworks/AVFAudio.framework/Headers/AVSpeechSynthesis.h	2020-07-16 19:36:11.000000000 -0400
@@ -131,7 +131,7 @@
 /* If an assistive technology is on, like VoiceOver, the user's selected voice, rate and other settings will be used for this speech utterance instead of the default values.
    If no assistive technologies are on, then the values of the properties on AVSpeechUtterance will be used.
    Note that querying the properties will not refect the user's settings. */
-@property(nonatomic) BOOL prefersAssistiveTechnologySettings API_AVAILABLE(ios(14.0), watchos(7.0), tvos(14.0), macos(10.16));
+@property(nonatomic) BOOL prefersAssistiveTechnologySettings API_AVAILABLE(ios(14.0), watchos(7.0), tvos(14.0), macos(11.0));
 
 @property(nonatomic) NSTimeInterval preUtteranceDelay;    // Default is 0.0
 @property(nonatomic) NSTimeInterval postUtteranceDelay;   // Default is 0.0

```